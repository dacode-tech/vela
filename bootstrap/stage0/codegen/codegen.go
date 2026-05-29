package codegen

import (
	"bufio"
	"fmt"
	"os"
	"strings"

	"github.com/vela-lang/vela/bootstrap/stage0/ast"
	"github.com/vela-lang/vela/bootstrap/stage0/types"
)

// structFieldEntry stores metadata for one field of a struct type.
type structFieldEntry struct {
	name   string
	llType string
	index  int
}

// Emitter generates LLVM IR text from a type-checked AST.
type Emitter struct {
	buf              strings.Builder
	regCount         int
	labelCount       int
	checker          *types.Checker
	localVars        map[string]string // var name -> LLVM register
	scope            *emitScope
	funcTypes        map[string]string             // function name -> LLVM return type
	curRetType       string                        // return type of the function currently being emitted
	currentStruct    string                        // struct name during method emission (for self.method → Struct.method)
	varTypes         map[string]string             // variable name -> Vela type name (for UFCS resolution)
	structFieldTypes map[string]map[string]string  // struct_name -> field_name -> field_type_name
	knownStructs     map[string]bool               // struct names declared in this module
	structFieldList  map[string][]structFieldEntry // struct_name -> ordered field list (for GEP)
	enumVariants     map[string]map[string]int     // enum_name -> variant_name -> ordinal index
	variantStructMap map[string]string             // variant_name -> payload struct name (e.g. "Named" → "NamedTypeExpr")
	funcRetTypeNames map[string]string             // mangled func name -> Vela return type name
	stringMap        map[string]string             // string value -> global name (for dedup)
	stringID         int                           // counter for generating unique string global names

	// Register type tracking: records the actual LLVM type of emitted registers.
	// Used to resolve discrepancies between emitExpr results and inferExprType.
	regTypes map[string]string // register name (e.g. "%t42") → LLVM type (e.g. "ptr", "i1")

	// Cross-module function declaration support.
	// On ARM64, variadic `(...)` declarations use a different ABI than
	// fixed-parameter definitions, causing crashes. We defer declaration
	// emission until call sites reveal the actual parameter types.
	crossModuleFuncs map[string]bool   // names needing extern declarations
	externSigs       map[string]string // name → param type list (e.g. "ptr, ptr")
	externRetTypes   map[string]string // name → return type (e.g. "i64")

	// Cross-module constant support: tracks SCREAMING_SNAKE_CASE constants
	// accessible via accessor function calls @NAME() → value.
	// Populated from UseDecl imports and local complex-value const declarations.
	moduleConsts map[string]bool

	// Parameter type tracking for typed function declarations (bodyless extern FFI).
	// Used to coerce call arguments to match declared parameter types.
	funcParamTypes map[string][]string // function name -> ordered LLVM param types

	// Runtime ABI mode: forces pub function signatures to use i64 params/return.
	// Enables compiled .vl files to be linked with velac1-compiled code (which uses i64 ABI).
	runtimeABI bool

	// Loop label stacks for break/continue.
	breakLabels    []string
	continueLabels []string

	// Deferred string constants (registered dynamically during interpolation).
	deferredStrConsts []stringConst

	// Current file AST (for cross-module type introspection).
	currentFile *ast.File
}

// resolveStructName maps a variant name or short struct name to the full struct
// name. Used for cross-module field getter calls where the match payload binding
// uses the variant name (e.g. "Named") but the struct is "NamedTypeExpr".
func (e *Emitter) resolveStructName(name string) string {
	// 1. Already in local structFieldList — use as-is
	if _, ok := e.structFieldList[name]; ok {
		return name
	}
	// 2. Check variantStructMap (populated from local enum declarations)
	if mapped, ok := e.variantStructMap[name]; ok {
		return mapped
	}
	// 3. Heuristic: try common AST naming suffixes
	for _, suffix := range []string{"Expr", "Stmt", "Decl", "TypeExpr"} {
		candidate := name + suffix
		if _, ok := e.structFieldList[candidate]; ok {
			return candidate
		}
	}
	// 4. Return original — will generate cross-module call with original name
	return name
}

// extractTypeName returns the base type name from a TypeExpr, unwrapping references and generics.
// For example: &mut List<T> → "List", &Arena → "Arena", string → "string".
func extractTypeName(t ast.TypeExpr) string {
	if t == nil {
		return ""
	}
	switch t := t.(type) {
	case *ast.NamedType:
		return t.Name
	case *ast.GenericType:
		return t.Name
	case *ast.RefType:
		return extractTypeName(t.Elem)
	case *ast.SliceType:
		return ""
	case *ast.ArrayType:
		return ""
	default:
		return ""
	}
}

// extractInitTypeName tries to extract the type name from an init expression.
// Handles: Type.method(), Type<Args>.method(), Type{...} struct literal patterns.
func extractInitTypeName(expr ast.Expr) string {
	// Unwrap ?? and or expressions to get the inner call
	if fb, ok := expr.(*ast.FallbackExpr); ok {
		return extractInitTypeName(fb.X)
	}
	if pp, ok := expr.(*ast.PropagateExpr); ok {
		return extractInitTypeName(pp.X)
	}
	// Unwrap & and &mut (address-of): &self.entries[idx] → recurse on inner
	if ue, ok := expr.(*ast.UnaryExpr); ok {
		return extractInitTypeName(ue.X)
	}
	// Struct literal: Type { fields... }
	if sl, ok := expr.(*ast.StructLiteral); ok {
		return sl.TypeName
	}
	call, ok := expr.(*ast.CallExpr)
	if !ok {
		return ""
	}
	field, ok := call.Func.(*ast.FieldExpr)
	if !ok {
		// Direct call: Type(args) — possibly a type constructor
		if ident, ok := call.Func.(*ast.Ident); ok {
			if len(ident.Name) > 0 && ident.Name[0] >= 'A' && ident.Name[0] <= 'Z' {
				return ident.Name
			}
		}
		return ""
	}
	// Type.method()
	if ident, ok := field.X.(*ast.Ident); ok {
		if len(ident.Name) > 0 && ident.Name[0] >= 'A' && ident.Name[0] <= 'Z' {
			return ident.Name
		}
	}
	// Type<Args>.method()
	if innerCall, ok := field.X.(*ast.CallExpr); ok {
		if typeIdent, ok := innerCall.Func.(*ast.Ident); ok {
			if len(typeIdent.Name) > 0 && typeIdent.Name[0] >= 'A' && typeIdent.Name[0] <= 'Z' {
				return typeIdent.Name
			}
		}
	}
	return ""
}

// resolveCallRetType attempts to record a variable's type from a method call's
// return type when extractInitTypeName couldn't determine it (e.g.,
// `const t = self.next_token()` where the receiver is lowercase).
func (e *Emitter) resolveCallRetType(varName string, initExpr ast.Expr) {
	call, ok := initExpr.(*ast.CallExpr)
	if !ok {
		return
	}
	field, ok := call.Func.(*ast.FieldExpr)
	if !ok {
		return
	}
	var mangledName string
	if ident, ok := field.X.(*ast.Ident); ok {
		if ident.Name == "self" && e.currentStruct != "" {
			mangledName = e.currentStruct + "." + field.Field
		} else if vt, ok := e.varTypes[ident.Name]; ok {
			mangledName = vt + "." + field.Field
		}
	}
	if mangledName != "" {
		if tn, ok := e.funcRetTypeNames[mangledName]; ok {
			e.varTypes[varName] = tn
		}
	}
}

// populateVarTypes extracts type info from function parameters.
func (e *Emitter) populateVarTypes(d *ast.FnDecl) {
	e.varTypes = make(map[string]string)
	for _, p := range d.Params {
		tn := extractTypeName(p.Type)
		if tn != "" {
			e.varTypes[p.Name] = tn
		}
	}
}

type emitScope struct {
	parent *emitScope
	vars   map[string]localVar
}

type localVar struct {
	reg     string // LLVM register (%name or %N)
	llType  string // LLVM type
	mutable bool
}

func newScope(parent *emitScope) *emitScope {
	return &emitScope{parent: parent, vars: make(map[string]localVar)}
}

func (s *emitScope) lookup(name string) (localVar, bool) {
	v, ok := s.vars[name]
	if ok {
		return v, true
	}
	if s.parent != nil {
		return s.parent.lookup(name)
	}
	return localVar{}, false
}

// New creates a new LLVM IR emitter.
func New(checker *types.Checker) *Emitter {
	return &Emitter{
		checker:         checker,
		localVars:       make(map[string]string),
		scope:           newScope(nil),
		funcTypes:       make(map[string]string),
		knownStructs:    make(map[string]bool),
		structFieldList: make(map[string][]structFieldEntry),
		enumVariants:    make(map[string]map[string]int),
		variantStructMap: map[string]string{
			// TypeExpr variants (qualified)
			"TypeExpr.Named": "NamedTypeExpr", "TypeExpr.Generic": "GenericTypeExpr",
			"TypeExpr.Ref": "RefTypeExpr", "TypeExpr.Slice": "SliceTypeExpr",
			"TypeExpr.Array": "ArrayTypeExpr", "TypeExpr.Func": "FuncTypeExpr",
			// Expr variants (qualified)
			"Expr.Ident": "IdentExpr", "Expr.IntLit": "IntLitExpr",
			"Expr.FloatLit": "FloatLitExpr", "Expr.StringLit": "StringLitExpr",
			"Expr.BoolLit": "BoolLitExpr", "Expr.Binary": "BinaryExpr",
			"Expr.Unary": "UnaryExpr", "Expr.Call": "CallExpr",
			"Expr.Field": "FieldExpr", "Expr.Index": "IndexExpr",
			"Expr.Slice":     "SliceExpr",
			"Expr.Propagate": "PropagateExpr", "Expr.Fallback": "FallbackExpr",
			"Expr.StructLiteral": "StructLitExpr", "Expr.ArrayLiteral": "ArrayLitExpr",
			"Expr.If": "IfExpr", "Expr.Match": "MatchExpr", "Expr.Range": "RangeExpr",
			"Expr.Closure": "ClosureExpr", "Expr.Spread": "SpreadExpr",
			// Stmt variants (qualified)
			"Stmt.Expr": "ExprStmt", "Stmt.Return": "ReturnStmt",
			"Stmt.Assign": "AssignStmt", "Stmt.VarDecl": "VarDeclStmt",
			"Stmt.ConstDecl": "ConstDeclStmt", "Stmt.For": "ForStmt",
			"Stmt.Break": "BreakStmt", "Stmt.Continue": "ContinueStmt",
			"Stmt.Defer": "DeferStmt", "Stmt.Errdefer": "ErrdeferStmt",
			// Decl variants (qualified)
			"Decl.Fn": "FnDecl", "Decl.Struct": "StructDecl",
			"Decl.Enum": "EnumDecl", "Decl.Impl": "ImplDecl",
			"Decl.Trait": "TraitDecl", "Decl.Use": "UseDecl",
			"Decl.Test": "TestDecl", "Decl.TypeAlias": "TypeAliasDecl",
			// Unqualified fallbacks for unique names
			"Named": "NamedTypeExpr", "Generic": "GenericTypeExpr",
			"Ref": "RefTypeExpr", "Array": "ArrayTypeExpr",
			"Ident": "IdentExpr", "IntLit": "IntLitExpr",
			"FloatLit": "FloatLitExpr", "StringLit": "StringLitExpr",
			"BoolLit": "BoolLitExpr", "Binary": "BinaryExpr",
			"Unary": "UnaryExpr", "Call": "CallExpr",
			"Field": "FieldExpr", "Index": "IndexExpr",
			"Propagate": "PropagateExpr", "Fallback": "FallbackExpr",
			"StructLiteral": "StructLitExpr", "ArrayLiteral": "ArrayLitExpr",
			"If": "IfExpr", "Match": "MatchExpr", "Range": "RangeExpr",
			"Closure": "ClosureExpr", "Spread": "SpreadExpr",
			"Return": "ReturnStmt", "Assign": "AssignStmt",
			"VarDecl": "VarDeclStmt", "ConstDecl": "ConstDeclStmt",
			"For": "ForStmt", "Break": "BreakStmt", "Continue": "ContinueStmt",
			"Defer": "DeferStmt", "Errdefer": "ErrdeferStmt",
			"Fn": "FnDecl", "Struct": "StructDecl",
			"Enum": "EnumDecl", "Impl": "ImplDecl",
			"Trait": "TraitDecl", "Use": "UseDecl",
			"Test": "TestDecl", "TypeAlias": "TypeAliasDecl",
		},
		funcRetTypeNames: make(map[string]string),
		crossModuleFuncs: make(map[string]bool),
		externSigs:       make(map[string]string),
		externRetTypes:   make(map[string]string),
		stringMap:        make(map[string]string),
		regTypes:         make(map[string]string),
		moduleConsts:     make(map[string]bool),
		funcParamTypes:   make(map[string][]string),
	}
}

// SetRuntimeABI enables i64 ABI mode for pub function signatures.
// When enabled, pub functions use i64 for all params and return values,
// with internal coercion to/from the declared types.
func (e *Emitter) SetRuntimeABI(enabled bool) {
	e.runtimeABI = enabled
}

// PreloadFuncTypes reads a TSV file of "funcName\treturnType" pairs and
// pre-populates funcTypes so cross-module calls use correct return types.
func (e *Emitter) PreloadFuncTypes(path string) error {
	f, err := os.Open(path)
	if err != nil {
		return err
	}
	defer f.Close()
	scanner := bufio.NewScanner(f)
	for scanner.Scan() {
		line := scanner.Text()
		parts := strings.SplitN(line, "\t", 2)
		if len(parts) != 2 {
			continue
		}
		name, retType := parts[0], parts[1]
		// Don't overwrite types already set by the current file's pre-pass
		if _, exists := e.funcTypes[name]; !exists {
			e.funcTypes[name] = retType
		}
	}
	return scanner.Err()
}

func (e *Emitter) nextReg() string {
	e.regCount++
	return fmt.Sprintf("%%t%d", e.regCount)
}

func (e *Emitter) nextLabel(prefix string) string {
	e.labelCount++
	return fmt.Sprintf("%s.%d", prefix, e.labelCount)
}

// recordExternSig captures the parameter types and return type for a
// cross-module function the first time it is actually called. This
// information is used later to emit a properly-typed declaration
// instead of a variadic (...) one, avoiding the ARM64 ABI mismatch.
func (e *Emitter) recordExternSig(name string, argStr string, retType string) {
	if !e.crossModuleFuncs[name] {
		return
	}
	if _, exists := e.externSigs[name]; exists {
		return // already recorded from an earlier call site
	}
	var types []string
	if argStr != "" {
		for _, part := range strings.Split(argStr, ", ") {
			spaceIdx := strings.Index(part, " ")
			if spaceIdx > 0 {
				types = append(types, part[:spaceIdx])
			}
		}
	}
	e.externSigs[name] = strings.Join(types, ", ")
	e.externRetTypes[name] = retType
}

func (e *Emitter) emit(format string, args ...interface{}) {
	fmt.Fprintf(&e.buf, format, args...)
	e.buf.WriteByte('\n')
}

func (e *Emitter) emitRaw(s string) {
	e.buf.WriteString(s)
	e.buf.WriteByte('\n')
}

// EmitFile generates LLVM IR for a complete file.
func (e *Emitter) EmitFile(file *ast.File) string {
	e.currentFile = file
	e.emit("; ModuleID = '%s'", file.Filename)
	e.emit(`source_filename = "%s"`, file.Filename)
	datalayout, triple := llvmTarget()
	e.emit(`target datalayout = "%s"`, datalayout)
	e.emit(`target triple = "%s"`, triple)
	e.emitRaw("")

	// VelaString uses length-prefix layout: <{ i64 len, [N x i8] data\00 }>
	// String values point to the DATA portion (offset +8), so they are C-string compatible.
	// Length is at (ptr - 8). No struct type needed — LLVM APIs receive valid char* directly.
	e.emitRaw("")

	// Quick pass: collect bodyless function names for duplicate suppression
	bodylessFnNames := make(map[string]bool)
	for _, d := range file.Decls {
		if fd, ok := d.(*ast.FnDecl); ok && fd.Body == nil {
			bodylessFnNames[fd.Name] = true
		}
		if fr, ok := d.(*ast.ForeignDecl); ok {
			for _, fd := range fr.Funcs {
				bodylessFnNames[fd.Name] = true
			}
		}
	}

	// Declare external functions (opaque pointers for LLVM 15+)
	// Skip builtins that have explicit bodyless declarations (avoids duplicate)
	if !bodylessFnNames["printf"] {
		e.emit(`declare i32 @printf(ptr nocapture readonly, ...) nounwind`)
	}
	if !bodylessFnNames["puts"] {
		e.emit(`declare i32 @puts(ptr nocapture readonly) nounwind`)
	}
	if !bodylessFnNames["strlen"] {
		e.emit(`declare i64 @strlen(ptr) nounwind`)
	}
	if !bodylessFnNames["malloc"] {
		e.emit(`declare ptr @malloc(i64) nounwind`)
	}
	if !bodylessFnNames["strcmp"] {
		e.emit(`declare i32 @strcmp(ptr, ptr) nounwind`)
	}
	if !bodylessFnNames["memcpy"] {
		e.emit(`declare ptr @memcpy(ptr, ptr, i64) nounwind`)
	}
	if !bodylessFnNames["__vela_string_concat"] {
		e.emit(`declare ptr @__vela_string_concat(ptr, ptr)`)
	}
	if !bodylessFnNames["__vela_i64_to_string"] {
		e.emit(`declare ptr @__vela_i64_to_string(i64)`)
	}
	if !bodylessFnNames["__vela_bool_to_string"] {
		e.emit(`declare ptr @__vela_bool_to_string(i1)`)
	}
	if !bodylessFnNames["__vela_string_from_ptr_len"] {
		e.emit(`declare ptr @__vela_string_from_ptr_len(ptr, i64)`)
	}
	e.emit(`declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1) nounwind`)
	e.emitRaw("")

	// String constants: length-prefixed layout <{ i64 len, [N x i8] data }>
	// String value = pointer to data portion (GEP offset 8), C-string compatible
	var strConsts []stringConst
	e.collectStrings(file, &strConsts)
	for _, sc := range strConsts {
		arrayLen := len(sc.value) + 1 // +1 for null terminator
		e.emit(`@%s = private unnamed_addr constant <{ i64, [%d x i8] }> <{ i64 %d, [%d x i8] c"%s\00" }>`, sc.name, arrayLen, len(sc.value), arrayLen, escapeIR(sc.value))
	}
	if len(strConsts) > 0 {
		e.emitRaw("")
	}

	// Emit struct type definitions
	for _, d := range file.Decls {
		if sd, ok := d.(*ast.StructDecl); ok {
			e.emitStructType(sd)
		}
	}

	// Emit enum type definitions
	for _, d := range file.Decls {
		if ed, ok := d.(*ast.EnumDecl); ok {
			e.emitEnumType(ed)
		}
	}

	// Process UseDecl — register imported SCREAMING_SNAKE_CASE constants.
	// These are accessed via cross-module accessor function calls: @NAME() → value.
	for _, d := range file.Decls {
		if ud, ok := d.(*ast.UseDecl); ok {
			for _, name := range ud.Names {
				if isScreamingCase(name) {
					e.moduleConsts[name] = true
					e.crossModuleFuncs[name] = true
				}
			}
		}
	}

	// Emit global constants and variables
	for _, d := range file.Decls {
		switch d := d.(type) {
		case *ast.ConstDecl:
			if d.Pub || true { // all top-level consts become globals
				e.emitGlobalConst(d)
			}
		case *ast.VarDecl:
			e.emitGlobalVar(d)
		}
	}
	e.emitRaw("")

	// Pre-pass: collect function signatures for return type inference
	// Also collect struct field types for self.field.method() resolution
	e.structFieldTypes = make(map[string]map[string]string)
	for _, d := range file.Decls {
		switch d := d.(type) {
		case *ast.FnDecl:
			// Record return type for ALL functions (including bodyless extern declarations)
			e.funcTypes[d.Name] = velaTypeExprToLLVM(d.RetType)
			// Record the Vela-level return type name for varTypes resolution
			if tn := extractTypeName(d.RetType); tn != "" {
				e.funcRetTypeNames[d.Name] = tn
			}
		case *ast.ImplDecl:
			for _, m := range d.Methods {
				mangledName := d.TypeName + "." + m.Name
				e.funcTypes[mangledName] = velaTypeExprToLLVM(m.RetType)
				if tn := extractTypeName(m.RetType); tn != "" {
					e.funcRetTypeNames[mangledName] = tn
				}
			}
		case *ast.StructDecl:
			for _, m := range d.Methods {
				mangledName := d.Name + "." + m.Name
				e.funcTypes[mangledName] = velaTypeExprToLLVM(m.RetType)
				if tn := extractTypeName(m.RetType); tn != "" {
					e.funcRetTypeNames[mangledName] = tn
				}
			}
			// Collect field types for this struct
			fields := make(map[string]string)
			for _, f := range d.Fields {
				tn := extractTypeName(f.Type)
				if tn != "" {
					fields[f.Name] = tn
				}
			}
			if len(fields) > 0 {
				e.structFieldTypes[d.Name] = fields
			}
		case *ast.ForeignDecl:
			for _, f := range d.Funcs {
				e.funcTypes[f.Name] = velaTypeExprToLLVM(f.RetType)
				if tn := extractTypeName(f.RetType); tn != "" {
					e.funcRetTypeNames[f.Name] = tn
				}
			}
		}
	}

	// Collect bodyless FnDecl names (extern declarations with typed signatures)
	// and their parameter types for argument coercion at call sites.
	bodylessFns := make(map[string]bool)
	for _, d := range file.Decls {
		if fd, ok := d.(*ast.FnDecl); ok && fd.Body == nil {
			bodylessFns[fd.Name] = true
			var ptypes []string
			for _, p := range fd.Params {
				ptypes = append(ptypes, velaTypeExprToLLVM(p.Type))
			}
			e.funcParamTypes[fd.Name] = ptypes
		}
		if fr, ok := d.(*ast.ForeignDecl); ok {
			for _, fd := range fr.Funcs {
				bodylessFns[fd.Name] = true
				var ptypes []string
				for _, p := range fd.Params {
					ptypes = append(ptypes, velaTypeExprToLLVM(p.Type))
				}
				e.funcParamTypes[fd.Name] = ptypes
			}
		}
	}

	// Pre-pass: collect all called function names and emit extern declarations
	// for any function not defined in this file (cross-module calls).
	calledFuncs := make(map[string]bool)
	e.collectCalledFuncs(file, calledFuncs)
	for name := range calledFuncs {
		if _, defined := e.funcTypes[name]; !defined {
			if name == "printf" || name == "puts" {
				continue
			}
			// Skip functions that have typed bodyless declarations
			if bodylessFns[name] {
				continue
			}
			// Skip built-in type conversions and functions
			switch name {
			case "u8", "u16", "u32", "u64", "i8", "i16", "i32", "i64", "usize", "isize",
				"bool", "f32", "f64", "string", "is_some",
				"Option", "Result", "Some", "None", "Ok", "Err":
				continue
			}
			// Record for deferred declaration — actual param types
			// will be captured at call sites to avoid ARM64 variadic ABI mismatch.
			e.crossModuleFuncs[name] = true
		}
	}
	e.emitRaw("")

	// Emit explicit declare for bodyless function declarations (extern FFI)
	for _, d := range file.Decls {
		if fd, ok := d.(*ast.FnDecl); ok && fd.Body == nil {
			retType := velaTypeExprToLLVM(fd.RetType)
			var params []string
			for _, p := range fd.Params {
				pType := velaTypeExprToLLVM(p.Type)
				params = append(params, pType)
			}
			paramStr := strings.Join(params, ", ")
			e.emit("declare %s @%s(%s)", retType, fd.Name, paramStr)
		}
		if fr, ok := d.(*ast.ForeignDecl); ok {
			for _, fd := range fr.Funcs {
				retType := velaTypeExprToLLVM(fd.RetType)
				var params []string
				for _, p := range fd.Params {
					pType := velaTypeExprToLLVM(p.Type)
					params = append(params, pType)
				}
				paramStr := strings.Join(params, ", ")
				e.emit("declare %s @%s(%s)", retType, fd.Name, paramStr)
			}
		}
	}

	// Emit functions (including impl methods)
	for _, d := range file.Decls {
		switch d := d.(type) {
		case *ast.FnDecl:
			if d.Body == nil {
				// Extern declaration (no body) — skip, already handled by declare
				continue
			}
			e.currentStruct = ""
			e.emitFnDecl(d)
			e.emitRaw("")
		case *ast.ImplDecl:
			for _, m := range d.Methods {
				mangledName := d.TypeName + "." + m.Name
				e.currentStruct = d.TypeName
				e.emitFnDeclAs(m, mangledName)
				e.emitRaw("")
			}
			e.currentStruct = ""
		case *ast.StructDecl:
			for _, m := range d.Methods {
				mangledName := d.Name + "." + m.Name
				e.currentStruct = d.Name
				e.emitFnDeclAs(m, mangledName)
				e.emitRaw("")
			}
			e.currentStruct = ""
		}
		// TraitDecl, TestDecl, TypeAliasDecl, ForeignDecl → no codegen needed
		// UseDecl → processed earlier (imported constants registered)
	}

	// Emit enum variant accessor functions (for cross-module enum resolution).
	// Other modules call @EnumName.Variant() to get the ordinal.
	for _, d := range file.Decls {
		if ed, ok := d.(*ast.EnumDecl); ok {
			e.emitEnumAccessors(ed)
		}
	}

	// Emit struct field accessor functions (for cross-module struct field access).
	for _, d := range file.Decls {
		if sd, ok := d.(*ast.StructDecl); ok {
			e.emitStructAccessors(sd)
		}
	}

	// Emit deferred cross-module extern declarations with proper types.
	// These are placed at the end of the module; LLVM allows declarations
	// after usage as long as they exist somewhere in the module.
	for name := range e.crossModuleFuncs {
		if sig, ok := e.externSigs[name]; ok {
			rt := e.externRetTypes[name]
			e.emit("declare %s @%s(%s)", rt, name, sig)
		} else {
			// Never actually called — emit a safe default
			e.emit("declare i64 @%s()", name)
		}
	}

	// Emit deferred string constants (registered dynamically during interpolation).
	// Length-prefixed format: <{ i64 len, [N x i8] data }>
	for _, sc := range e.deferredStrConsts {
		arrayLen := len(sc.value) + 1
		e.emit(`@%s = private unnamed_addr constant <{ i64, [%d x i8] }> <{ i64 %d, [%d x i8] c"%s\00" }>`, sc.name, arrayLen, len(sc.value), arrayLen, escapeIR(sc.value))
	}

	return e.buf.String()
}
