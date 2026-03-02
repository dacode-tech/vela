package codegen

import (
	"fmt"
	"runtime"
	"strconv"
	"strings"

	"github.com/vela-lang/vela/bootstrap/stage0/ast"
	"github.com/vela-lang/vela/bootstrap/stage0/token"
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
	stringMap        map[string]string             // string value -> global name (for dedup)
	stringID         int                           // counter for generating unique string global names

	// Cross-module function declaration support.
	// On ARM64, variadic `(...)` declarations use a different ABI than
	// fixed-parameter definitions, causing crashes. We defer declaration
	// emission until call sites reveal the actual parameter types.
	crossModuleFuncs map[string]bool   // names needing extern declarations
	externSigs       map[string]string // name → param type list (e.g. "ptr, ptr")
	externRetTypes   map[string]string // name → return type (e.g. "i64")

	// Loop label stacks for break/continue.
	breakLabels    []string
	continueLabels []string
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
		checker:          checker,
		localVars:        make(map[string]string),
		scope:            newScope(nil),
		funcTypes:        make(map[string]string),
		knownStructs:     make(map[string]bool),
		structFieldList:  make(map[string][]structFieldEntry),
		crossModuleFuncs: make(map[string]bool),
		externSigs:       make(map[string]string),
		externRetTypes:   make(map[string]string),
	}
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
	e.emit("; ModuleID = '%s'", file.Filename)
	e.emit(`source_filename = "%s"`, file.Filename)
	datalayout, triple := llvmTarget()
	e.emit(`target datalayout = "%s"`, datalayout)
	e.emit(`target triple = "%s"`, triple)
	e.emitRaw("")

	// Declare external functions (opaque pointers for LLVM 15+)
	e.emit(`declare i32 @printf(ptr nocapture readonly, ...) nounwind`)
	e.emit(`declare i32 @puts(ptr nocapture readonly) nounwind`)
	e.emit(`declare i64 @strlen(ptr) nounwind`)
	e.emit(`declare ptr @malloc(i64) nounwind`)
	e.emitRaw("")

	// String constants
	var strConsts []stringConst
	e.collectStrings(file, &strConsts)
	for _, sc := range strConsts {
		e.emit(`@%s = private unnamed_addr constant [%d x i8] c"%s\00"`, sc.name, len(sc.value)+1, escapeIR(sc.value))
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
		case *ast.ImplDecl:
			for _, m := range d.Methods {
				e.funcTypes[d.TypeName+"."+m.Name] = velaTypeExprToLLVM(m.RetType)
			}
		case *ast.StructDecl:
			for _, m := range d.Methods {
				e.funcTypes[d.Name+"."+m.Name] = velaTypeExprToLLVM(m.RetType)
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
		}
	}

	// Collect bodyless FnDecl names (extern declarations with typed signatures)
	bodylessFns := make(map[string]bool)
	for _, d := range file.Decls {
		if fd, ok := d.(*ast.FnDecl); ok && fd.Body == nil {
			bodylessFns[fd.Name] = true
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
			case "u8", "u16", "u32", "u64", "i8", "i16", "i32", "i64", "usize",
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
		// TraitDecl, TestDecl, TypeAliasDecl, UseDecl → no codegen needed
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

	return e.buf.String()
}

type stringConst struct {
	name  string
	value string
}

func (e *Emitter) collectStrings(file *ast.File, out *[]stringConst) {
	e.stringMap = make(map[string]string)
	e.stringID = 0
	for _, d := range file.Decls {
		switch d := d.(type) {
		case *ast.FnDecl:
			if d.Body != nil {
				e.collectStringsInBlock(d.Body, out)
			}
		case *ast.ImplDecl:
			for _, m := range d.Methods {
				if m.Body != nil {
					e.collectStringsInBlock(m.Body, out)
				}
			}
		case *ast.StructDecl:
			for _, m := range d.Methods {
				if m.Body != nil {
					e.collectStringsInBlock(m.Body, out)
				}
			}
		}
	}
}

func (e *Emitter) collectStringsInBlock(b *ast.Block, out *[]stringConst) {
	if b == nil {
		return
	}
	for _, s := range b.Stmts {
		e.collectStringsInStmt(s, out)
	}
}

func (e *Emitter) collectStringsInStmt(s ast.Stmt, out *[]stringConst) {
	switch s := s.(type) {
	case *ast.ExprStmt:
		e.collectStringsInExpr(s.X, out)
	case *ast.ReturnStmt:
		if s.Value != nil {
			e.collectStringsInExpr(s.Value, out)
		}
	case *ast.VarDecl:
		if s.Value != nil {
			e.collectStringsInExpr(s.Value, out)
		}
	case *ast.ConstDecl:
		if s.Value != nil {
			e.collectStringsInExpr(s.Value, out)
		}
	case *ast.AssignStmt:
		e.collectStringsInExpr(s.Target, out)
		e.collectStringsInExpr(s.Value, out)
	case *ast.ForStmt:
		if s.Cond != nil {
			e.collectStringsInExpr(s.Cond, out)
		}
		if s.Range != nil {
			e.collectStringsInExpr(s.Range.Start, out)
			e.collectStringsInExpr(s.Range.End, out)
		}
		e.collectStringsInBlock(s.Body, out)
	case *ast.DeferStmt:
		e.collectStringsInExpr(s.Call, out)
	case *ast.ErrdeferStmt:
		e.collectStringsInExpr(s.Call, out)
	}
}

func (e *Emitter) collectStringsInExpr(expr ast.Expr, out *[]stringConst) {
	if expr == nil {
		return
	}
	switch expr := expr.(type) {
	case *ast.StringLit:
		val := expr.Value
		if _, exists := e.stringMap[val]; !exists {
			name := fmt.Sprintf(".str.%d", e.stringID)
			e.stringID++
			e.stringMap[val] = name
			*out = append(*out, stringConst{name: name, value: val})
		}
	case *ast.CallExpr:
		e.collectStringsInExpr(expr.Func, out)
		for _, a := range expr.Args {
			e.collectStringsInExpr(a, out)
		}
	case *ast.BinaryExpr:
		e.collectStringsInExpr(expr.Left, out)
		e.collectStringsInExpr(expr.Right, out)
	case *ast.UnaryExpr:
		e.collectStringsInExpr(expr.X, out)
	case *ast.IfExpr:
		e.collectStringsInExpr(expr.Cond, out)
		e.collectStringsInBlock(expr.Then, out)
		if expr.Else != nil {
			switch el := expr.Else.(type) {
			case *ast.Block:
				e.collectStringsInBlock(el, out)
			case *ast.IfExpr:
				e.collectStringsInExpr(el, out)
			}
		}
	case *ast.FallbackExpr:
		e.collectStringsInExpr(expr.X, out)
		e.collectStringsInExpr(expr.Default, out)
	case *ast.PropagateExpr:
		e.collectStringsInExpr(expr.X, out)
	case *ast.StructLiteral:
		for _, f := range expr.Fields {
			e.collectStringsInExpr(f.Value, out)
		}
	case *ast.ArrayLiteral:
		for _, el := range expr.Elems {
			e.collectStringsInExpr(el, out)
		}
	case *ast.FieldExpr:
		e.collectStringsInExpr(expr.X, out)
	case *ast.IndexExpr:
		e.collectStringsInExpr(expr.X, out)
		e.collectStringsInExpr(expr.Index, out)
	case *ast.MatchExpr:
		e.collectStringsInExpr(expr.Subject, out)
		for _, arm := range expr.Arms {
			e.collectStringsInExpr(arm.Pattern, out)
			switch b := arm.Body.(type) {
			case *ast.Block:
				e.collectStringsInBlock(b, out)
			case ast.Expr:
				e.collectStringsInExpr(b, out)
			}
		}
	case *ast.Block:
		e.collectStringsInBlock(expr, out)
	case *ast.SpreadExpr:
		e.collectStringsInExpr(expr.X, out)
	}
}

// collectCalledFuncs walks the AST to collect all function names referenced in call expressions.
func (e *Emitter) collectCalledFuncs(file *ast.File, out map[string]bool) {
	for _, d := range file.Decls {
		switch d := d.(type) {
		case *ast.FnDecl:
			e.currentStruct = ""
			e.populateVarTypes(d)
			e.collectCallsInBlock(d.Body, out)
		case *ast.ImplDecl:
			e.currentStruct = d.TypeName
			for _, m := range d.Methods {
				e.populateVarTypes(m)
				e.collectCallsInBlock(m.Body, out)
			}
			e.currentStruct = ""
		case *ast.StructDecl:
			e.currentStruct = d.Name
			for _, m := range d.Methods {
				e.populateVarTypes(m)
				e.collectCallsInBlock(m.Body, out)
			}
			e.currentStruct = ""
		}
	}
}

func (e *Emitter) collectCallsInBlock(b *ast.Block, out map[string]bool) {
	if b == nil {
		return
	}
	for _, s := range b.Stmts {
		e.collectCallsInStmt(s, out)
	}
}

func (e *Emitter) collectCallsInStmt(s ast.Stmt, out map[string]bool) {
	switch s := s.(type) {
	case *ast.ExprStmt:
		e.collectCallsInExpr(s.X, out)
	case *ast.ReturnStmt:
		if s.Value != nil {
			e.collectCallsInExpr(s.Value, out)
		}
	case *ast.VarDecl:
		if s.Value != nil {
			e.collectCallsInExpr(s.Value, out)
		}
		// Track variable type for UFCS resolution during collection
		if s.Type != nil {
			if tn := extractTypeName(s.Type); tn != "" {
				e.varTypes[s.Name] = tn
			}
		} else if s.Value != nil {
			if tn := extractInitTypeName(s.Value); tn != "" {
				e.varTypes[s.Name] = tn
			}
		}
	case *ast.ConstDecl:
		if s.Value != nil {
			e.collectCallsInExpr(s.Value, out)
		}
		// Track variable type for UFCS resolution during collection
		if s.Type != nil {
			if tn := extractTypeName(s.Type); tn != "" {
				e.varTypes[s.Name] = tn
			}
		} else if s.Value != nil {
			if tn := extractInitTypeName(s.Value); tn != "" {
				e.varTypes[s.Name] = tn
			}
		}
	case *ast.AssignStmt:
		e.collectCallsInExpr(s.Target, out)
		e.collectCallsInExpr(s.Value, out)
	case *ast.ForStmt:
		if s.Cond != nil {
			e.collectCallsInExpr(s.Cond, out)
		}
		if s.Range != nil {
			e.collectCallsInExpr(s.Range.Start, out)
			e.collectCallsInExpr(s.Range.End, out)
		}
		if s.Iter != nil {
			e.collectCallsInExpr(s.Iter.Expr, out)
		}
		e.collectCallsInBlock(s.Body, out)
	case *ast.DeferStmt:
		e.collectCallsInExpr(s.Call, out)
	case *ast.ErrdeferStmt:
		e.collectCallsInExpr(s.Call, out)
	}
}

func (e *Emitter) collectCallsInExpr(expr ast.Expr, out map[string]bool) {
	if expr == nil {
		return
	}
	switch expr := expr.(type) {
	case *ast.CallExpr:
		switch fn := expr.Func.(type) {
		case *ast.Ident:
			out[fn.Name] = true
		case *ast.FieldExpr:
			if ident, ok := fn.X.(*ast.Ident); ok {
				isLower := len(ident.Name) > 0 && ident.Name[0] >= 'a' && ident.Name[0] <= 'z'
				if ident.Name == "self" && e.currentStruct != "" {
					out[e.currentStruct+"."+fn.Field] = true
				} else if isLower {
					// Check if ident is a known variable (in varTypes = has param or tracked init)
					_, isKnownVar := e.varTypes[ident.Name]
					if !isKnownVar && ident.Name != "self" {
						// Not a known variable → module prefix: io.println → println
						out[fn.Field] = true
					} else if typeName, ok := e.varTypes[ident.Name]; ok && len(typeName) > 0 && typeName[0] >= 'A' && typeName[0] <= 'Z' {
						// Known struct type: Type.method
						out[typeName+"."+fn.Field] = true
					} else {
						// UFCS: lowercase type or self in free function
						out[fn.Field] = true
					}
				} else {
					out[ident.Name+"."+fn.Field] = true
				}
			} else if call, ok := fn.X.(*ast.CallExpr); ok {
				// Handle Type<Args>.Method() — extract the base type name
				if typeIdent, ok := call.Func.(*ast.Ident); ok {
					out[typeIdent.Name+"."+fn.Field] = true
				} else {
					// Chained call: expr().method() — e.g., self.find(needle).is_some()
					out[fn.Field] = true
				}
			} else if innerField, ok := fn.X.(*ast.FieldExpr); ok {
				// Handle expr.field.method() — e.g., self.arena.alloc()
				qualifiedName := fn.Field
				if innerIdent, ok := innerField.X.(*ast.Ident); ok {
					var structType string
					if innerIdent.Name == "self" && e.currentStruct != "" {
						structType = e.currentStruct
					} else if vt, ok := e.varTypes[innerIdent.Name]; ok {
						structType = vt
					}
					if structType != "" {
						if fields, ok := e.structFieldTypes[structType]; ok {
							if fieldType, ok := fields[innerField.Field]; ok && len(fieldType) > 0 && fieldType[0] >= 'A' && fieldType[0] <= 'Z' {
								qualifiedName = fieldType + "." + fn.Field
							}
						}
					}
				}
				// Fallback: guess type from method name
				if qualifiedName == fn.Field {
					if guessed := guessTypeFromMethod(fn.Field); guessed != "" {
						qualifiedName = guessed + "." + fn.Field
					}
				}
				out[qualifiedName] = true
			} else {
				out[fn.Field] = true
			}
		}
		for _, a := range expr.Args {
			e.collectCallsInExpr(a, out)
		}
		// Don't recurse into expr.Func for FieldExpr — we already collected the qualified name
		if _, isField := expr.Func.(*ast.FieldExpr); !isField {
			e.collectCallsInExpr(expr.Func, out)
		}
	case *ast.BinaryExpr:
		e.collectCallsInExpr(expr.Left, out)
		e.collectCallsInExpr(expr.Right, out)
	case *ast.UnaryExpr:
		e.collectCallsInExpr(expr.X, out)
	case *ast.IfExpr:
		e.collectCallsInExpr(expr.Cond, out)
		e.collectCallsInBlock(expr.Then, out)
		if expr.Else != nil {
			switch el := expr.Else.(type) {
			case *ast.Block:
				e.collectCallsInBlock(el, out)
			case *ast.IfExpr:
				e.collectCallsInExpr(el, out)
			}
		}
	case *ast.MatchExpr:
		e.collectCallsInExpr(expr.Subject, out)
		for _, arm := range expr.Arms {
			e.collectCallsInExpr(arm.Pattern, out)
			switch b := arm.Body.(type) {
			case *ast.Block:
				e.collectCallsInBlock(b, out)
			case ast.Expr:
				e.collectCallsInExpr(b, out)
			case ast.Stmt:
				e.collectCallsInStmt(b, out)
			}
		}
	case *ast.FieldExpr:
		e.collectCallsInExpr(expr.X, out)
	case *ast.IndexExpr:
		e.collectCallsInExpr(expr.X, out)
		e.collectCallsInExpr(expr.Index, out)
	case *ast.PropagateExpr:
		e.collectCallsInExpr(expr.X, out)
	case *ast.FallbackExpr:
		e.collectCallsInExpr(expr.X, out)
		e.collectCallsInExpr(expr.Default, out)
	case *ast.StructLiteral:
		for _, f := range expr.Fields {
			e.collectCallsInExpr(f.Value, out)
		}
	case *ast.ArrayLiteral:
		for _, el := range expr.Elems {
			e.collectCallsInExpr(el, out)
		}
	case *ast.Block:
		e.collectCallsInBlock(expr, out)
	case *ast.SpreadExpr:
		e.collectCallsInExpr(expr.X, out)
	case *ast.SliceExpr:
		e.collectCallsInExpr(expr.X, out)
		if expr.Low != nil {
			e.collectCallsInExpr(expr.Low, out)
		}
		if expr.High != nil {
			e.collectCallsInExpr(expr.High, out)
		}
	}
}

// --- Struct/Enum/Global Emission ---

func (e *Emitter) emitStructType(d *ast.StructDecl) {
	var fieldTypes []string
	var fieldList []structFieldEntry
	for i, f := range d.Fields {
		lt := velaTypeExprToLLVM(f.Type)
		fieldTypes = append(fieldTypes, lt)
		fieldList = append(fieldList, structFieldEntry{name: f.Name, llType: lt, index: i})
	}
	if len(fieldTypes) == 0 {
		fieldTypes = append(fieldTypes, "i8") // empty struct placeholder
	}
	e.emit("%%%s = type { %s }", d.Name, strings.Join(fieldTypes, ", "))
	e.knownStructs[d.Name] = true
	e.structFieldList[d.Name] = fieldList
}

func (e *Emitter) emitEnumType(d *ast.EnumDecl) {
	// Tagged union: i8 tag + largest payload
	maxPayload := 0
	for _, v := range d.Variants {
		sz := len(v.Types) * 8 // rough: 8 bytes per type
		if sz > maxPayload {
			maxPayload = sz
		}
	}
	if maxPayload == 0 {
		e.emit("%%%s = type { i8 }", d.Name) // simple enum
	} else {
		e.emit("%%%s = type { i8, [%d x i8] }", d.Name, maxPayload)
	}
}

func (e *Emitter) emitGlobalConst(d *ast.ConstDecl) {
	llType := "i64"
	if d.Type != nil {
		llType = velaTypeExprToLLVM(d.Type)
	}
	// For bootstrap, emit as global with initializer placeholder
	if intLit, ok := d.Value.(*ast.IntLit); ok {
		val := intLit.Value
		if strings.HasPrefix(val, "0x") || strings.HasPrefix(val, "0X") ||
			strings.HasPrefix(val, "0o") || strings.HasPrefix(val, "0O") ||
			strings.HasPrefix(val, "0b") || strings.HasPrefix(val, "0B") {
			cleaned := strings.ReplaceAll(val, "_", "")
			n, err := strconv.ParseInt(cleaned, 0, 64)
			if err == nil {
				val = fmt.Sprintf("%d", n)
			}
		} else {
			val = strings.ReplaceAll(val, "_", "")
		}
		e.emit("@%s = private constant %s %s", d.Name, llType, val)
	} else if strLit, ok := d.Value.(*ast.StringLit); ok {
		escaped := escapeIR(strLit.Value)
		e.emit(`@%s = private unnamed_addr constant [%d x i8] c"%s\00"`, d.Name, len(strLit.Value)+1, escaped)
	} else {
		e.emit("@%s = private constant %s 0", d.Name, llType)
	}
}

func (e *Emitter) emitGlobalVar(d *ast.VarDecl) {
	llType := "i64"
	if d.Type != nil {
		llType = velaTypeExprToLLVM(d.Type)
	}
	e.emit("@%s = global %s 0", d.Name, llType)
}

// --- LLVM Type Mapping ---

func velaTypeToLLVM(t types.Type) string {
	if t == nil {
		return "void"
	}
	switch t := t.(type) {
	case *types.PrimType:
		switch t.Name {
		case "i8", "u8", "byte":
			return "i8"
		case "i16", "u16":
			return "i16"
		case "i32", "u32":
			return "i32"
		case "i64", "u64":
			return "i64"
		case "f64":
			return "double"
		case "bool":
			return "i1"
		case "string":
			return "ptr"
		default:
			return "i64"
		}
	case *types.VoidType:
		return "void"
	case *types.RefType:
		return "ptr"
	case *types.StructType:
		return "ptr"
	default:
		return "i64"
	}
}

func velaTypeExprToLLVM(te ast.TypeExpr) string {
	if te == nil {
		return "void"
	}
	switch te := te.(type) {
	case *ast.NamedType:
		switch te.Name {
		case "i8", "u8", "byte":
			return "i8"
		case "i16", "u16":
			return "i16"
		case "i32", "u32":
			return "i32"
		case "i64", "u64":
			return "i64"
		case "f64":
			return "double"
		case "bool":
			return "i1"
		case "string":
			return "ptr"
		case "void":
			return "void"
		default:
			return "i64" // struct or unknown → treat as i64 for now
		}
	case *ast.RefType:
		return "ptr"
	default:
		return "i64"
	}
}

// --- Function Emission ---

func (e *Emitter) emitFnDeclAs(d *ast.FnDecl, name string) {
	e.populateVarTypes(d)
	retType := velaTypeExprToLLVM(d.RetType)
	var params []string
	for _, p := range d.Params {
		pType := velaTypeExprToLLVM(p.Type)
		params = append(params, fmt.Sprintf("%s %%%s", pType, p.Name))
	}
	paramStr := strings.Join(params, ", ")

	e.regCount = 0
	e.labelCount = 0
	e.scope = newScope(nil)

	e.curRetType = retType
	e.emit("define %s @%s(%s) {", retType, name, paramStr)
	e.emit("entry:")

	for _, p := range d.Params {
		pType := velaTypeExprToLLVM(p.Type)
		reg := "%" + p.Name + ".addr"
		e.emit("  %s = alloca %s", reg, pType)
		e.emit("  store %s %%%s, ptr %s", pType, p.Name, reg)
		e.scope.vars[p.Name] = localVar{reg: reg, llType: pType, mutable: false}
	}

	e.emitBlock(d.Body, retType)

	if retType == "void" {
		e.emit("  ret void")
	} else {
		e.emit("  ret %s %s", retType, llvmZero(retType))
	}
	e.emit("}")
}

func (e *Emitter) emitFnDecl(d *ast.FnDecl) {
	e.populateVarTypes(d)
	retType := velaTypeExprToLLVM(d.RetType)
	var params []string
	for _, p := range d.Params {
		pType := velaTypeExprToLLVM(p.Type)
		params = append(params, fmt.Sprintf("%s %%%s", pType, p.Name))
	}
	paramStr := strings.Join(params, ", ")

	e.regCount = 0
	e.labelCount = 0
	e.scope = newScope(nil)

	// Determine linkage and symbol name.
	// User's fn main() is emitted as @__vela_user_main so that
	// the runtime entry point (entry.ll) can own the @main symbol
	// and initialise the Vela runtime before calling user code.
	symbolName := d.Name
	if d.Name == "main" {
		symbolName = "__vela_user_main"
	}
	linkage := "define"
	if !d.Pub && d.Name != "main" {
		linkage = "define internal"
	}
	e.emit("%s %s @%s(%s) {", linkage, retType, symbolName, paramStr)
	e.emit("entry:")

	e.curRetType = retType
	// Allocate parameter shadow copies
	for _, p := range d.Params {
		pType := velaTypeExprToLLVM(p.Type)
		reg := "%" + p.Name + ".addr"
		e.emit("  %s = alloca %s", reg, pType)
		e.emit("  store %s %%%s, ptr %s", pType, p.Name, reg)
		e.scope.vars[p.Name] = localVar{reg: reg, llType: pType, mutable: false}
	}

	e.emitBlock(d.Body, retType)

	// Ensure function has a terminator
	if retType == "void" {
		e.emit("  ret void")
	} else {
		e.emit("  ret %s %s", retType, llvmZero(retType))
	}
	e.emit("}")
}

func (e *Emitter) emitBlock(b *ast.Block, retType string) {
	if b == nil {
		return
	}
	for _, s := range b.Stmts {
		e.emitStmt(s, retType)
	}
}

// --- Statement Emission ---

func (e *Emitter) emitStmt(s ast.Stmt, retType string) {
	switch s := s.(type) {
	case *ast.ReturnStmt:
		if s.Value != nil {
			val := e.emitExpr(s.Value)
			valType := e.inferExprType(s.Value)
			val = e.emitCoerce(val, valType, retType)
			e.emit("  ret %s %s", retType, val)
		} else {
			e.emit("  ret void")
		}

	case *ast.VarDecl:
		llType := "i64"
		if s.Type != nil {
			llType = velaTypeExprToLLVM(s.Type)
		} else if s.Value != nil {
			llType = e.inferExprType(s.Value)
		}
		reg := e.nextReg()
		e.emit("  %s = alloca %s", reg, llType)
		if s.Value != nil {
			val := e.emitExpr(s.Value)
			val = e.emitCoerce(val, e.inferExprType(s.Value), llType)
			e.emit("  store %s %s, ptr %s", llType, val, reg)
		}
		e.scope.vars[s.Name] = localVar{reg: reg, llType: llType, mutable: true}
		// Track variable type for UFCS resolution
		if s.Type != nil {
			if tn := extractTypeName(s.Type); tn != "" {
				e.varTypes[s.Name] = tn
			}
		} else if s.Value != nil {
			if tn := extractInitTypeName(s.Value); tn != "" {
				e.varTypes[s.Name] = tn
			}
		}

	case *ast.ConstDecl:
		llType := "i64"
		if s.Type != nil {
			llType = velaTypeExprToLLVM(s.Type)
		} else if s.Value != nil {
			llType = e.inferExprType(s.Value)
		}
		val := e.emitExpr(s.Value)
		val = e.emitCoerce(val, e.inferExprType(s.Value), llType)
		reg := e.nextReg()
		e.emit("  %s = alloca %s", reg, llType)
		e.emit("  store %s %s, ptr %s", llType, val, reg)
		e.scope.vars[s.Name] = localVar{reg: reg, llType: llType, mutable: false}
		// Track variable type for UFCS resolution
		if s.Type != nil {
			if tn := extractTypeName(s.Type); tn != "" {
				e.varTypes[s.Name] = tn
			}
		} else if s.Value != nil {
			if tn := extractInitTypeName(s.Value); tn != "" {
				e.varTypes[s.Name] = tn
			}
		}

	case *ast.AssignStmt:
		// Handle pointer dereference assignment: *(ptr + offset) = val
		if unary, ok := s.Target.(*ast.UnaryExpr); ok && unary.Op == token.Star {
			ptrVal := e.emitExpr(unary.X)
			ptrValType := e.inferExprType(unary.X)
			val := e.emitExpr(s.Value)
			valType := e.inferExprType(s.Value)
			// If inner expression is already ptr, use directly; otherwise inttoptr
			var ptrReg string
			if ptrValType == "ptr" {
				ptrReg = ptrVal
			} else {
				ptrReg = e.nextReg()
				e.emit("  %s = inttoptr i64 %s to ptr", ptrReg, ptrVal)
			}
			// Default to i8 store for byte-level access
			storeType := "i8"
			if valType != "i8" {
				val = e.emitCoerce(val, valType, storeType)
			}
			e.emit("  store %s %s, ptr %s", storeType, val, ptrReg)
			return
		}
		v, ok := e.scope.lookup(e.exprName(s.Target))
		if !ok {
			return
		}
		val := e.emitExpr(s.Value)
		if s.Op == token.Assign {
			valType := e.inferExprType(s.Value)
			val = e.emitCoerce(val, valType, v.llType)
			e.emit("  store %s %s, ptr %s", v.llType, val, v.reg)
		} else {
			cur := e.nextReg()
			e.emit("  %s = load %s, ptr %s", cur, v.llType, v.reg)
			// Coerce RHS value to the variable's type for compound ops
			valType := e.inferExprType(s.Value)
			val = e.emitCoerce(val, valType, v.llType)
			res := e.nextReg()
			switch s.Op {
			case token.PlusEq:
				e.emit("  %s = add %s %s, %s", res, v.llType, cur, val)
			case token.MinusEq:
				e.emit("  %s = sub %s %s, %s", res, v.llType, cur, val)
			case token.StarEq:
				e.emit("  %s = mul %s %s, %s", res, v.llType, cur, val)
			case token.SlashEq:
				e.emit("  %s = sdiv %s %s, %s", res, v.llType, cur, val)
			case token.PercentEq:
				e.emit("  %s = srem %s %s, %s", res, v.llType, cur, val)
			case token.AmpEq:
				e.emit("  %s = and %s %s, %s", res, v.llType, cur, val)
			case token.PipeEq:
				e.emit("  %s = or %s %s, %s", res, v.llType, cur, val)
			case token.CaretEq:
				e.emit("  %s = xor %s %s, %s", res, v.llType, cur, val)
			case token.ShlEq:
				e.emit("  %s = shl %s %s, %s", res, v.llType, cur, val)
			case token.ShrEq:
				e.emit("  %s = ashr %s %s, %s", res, v.llType, cur, val)
			default:
				e.emit("  %s = add %s %s, %s", res, v.llType, cur, val)
			}
			e.emit("  store %s %s, ptr %s", v.llType, res, v.reg)
		}

	case *ast.ExprStmt:
		e.emitExpr(s.X)

	case *ast.ForStmt:
		if s.Cond != nil {
			e.emitWhileLoop(s, retType)
		} else if s.Range != nil {
			e.emitForRange(s, retType)
		} else if s.Iter != nil {
			// for-in over iterator/collection — simplified: just emit body
			e.emitBlock(s.Body, retType)
		} else {
			// infinite loop
			loopLabel := e.nextLabel("loop")
			endLabel := e.nextLabel("loop.end")
			e.breakLabels = append(e.breakLabels, endLabel)
			e.continueLabels = append(e.continueLabels, loopLabel)
			e.emit("  br label %%%s", loopLabel)
			e.emit("%s:", loopLabel)
			e.emitBlock(s.Body, retType)
			e.emit("  br label %%%s", loopLabel)
			e.emit("%s:", endLabel)
			e.breakLabels = e.breakLabels[:len(e.breakLabels)-1]
			e.continueLabels = e.continueLabels[:len(e.continueLabels)-1]
		}

	case *ast.BreakStmt:
		if len(e.breakLabels) > 0 {
			e.emit("  br label %%%s", e.breakLabels[len(e.breakLabels)-1])
		}

	case *ast.DeferStmt:
		// For bootstrap, emit as a regular call at point of defer (simplified)
		e.emitExpr(s.Call)

	case *ast.ErrdeferStmt:
		// For bootstrap, emit as a regular call (simplified errdefer)
		e.emitExpr(s.Call)

	case *ast.ContinueStmt:
		if len(e.continueLabels) > 0 {
			e.emit("  br label %%%s", e.continueLabels[len(e.continueLabels)-1])
		}
	}
}

func (e *Emitter) emitWhileLoop(s *ast.ForStmt, retType string) {
	condLabel := e.nextLabel("loop.cond")
	bodyLabel := e.nextLabel("loop.body")
	endLabel := e.nextLabel("loop.end")
	e.breakLabels = append(e.breakLabels, endLabel)
	e.continueLabels = append(e.continueLabels, condLabel)

	e.emit("  br label %%%s", condLabel)
	e.emit("%s:", condLabel)
	cond := e.emitExpr(s.Cond)
	cond = e.ensureBool(cond, s.Cond)
	e.emit("  br i1 %s, label %%%s, label %%%s", cond, bodyLabel, endLabel)
	e.emit("%s:", bodyLabel)
	e.emitBlock(s.Body, retType)
	e.emit("  br label %%%s", condLabel)
	e.emit("%s:", endLabel)
	e.breakLabels = e.breakLabels[:len(e.breakLabels)-1]
	e.continueLabels = e.continueLabels[:len(e.continueLabels)-1]
}

func (e *Emitter) emitForRange(s *ast.ForStmt, retType string) {
	// Allocate loop variable
	iReg := e.nextReg()
	e.emit("  %s = alloca i64", iReg)
	startVal := e.emitExpr(s.Range.Start)
	e.emit("  store i64 %s, ptr %s", startVal, iReg)

	saved := e.scope
	e.scope = newScope(saved)
	e.scope.vars[s.Range.Name] = localVar{reg: iReg, llType: "i64", mutable: true}

	condLabel := e.nextLabel("range.cond")
	bodyLabel := e.nextLabel("range.body")
	endLabel := e.nextLabel("range.end")
	e.breakLabels = append(e.breakLabels, endLabel)
	e.continueLabels = append(e.continueLabels, condLabel)

	endVal := e.emitExpr(s.Range.End)

	e.emit("  br label %%%s", condLabel)
	e.emit("%s:", condLabel)
	cur := e.nextReg()
	e.emit("  %s = load i64, ptr %s", cur, iReg)
	cmp := e.nextReg()
	if s.Range.Inclusive {
		e.emit("  %s = icmp sle i64 %s, %s", cmp, cur, endVal)
	} else {
		e.emit("  %s = icmp slt i64 %s, %s", cmp, cur, endVal)
	}
	e.emit("  br i1 %s, label %%%s, label %%%s", cmp, bodyLabel, endLabel)
	e.emit("%s:", bodyLabel)

	e.emitBlock(s.Body, retType)

	// Increment
	next := e.nextReg()
	curAgain := e.nextReg()
	e.emit("  %s = load i64, ptr %s", curAgain, iReg)
	e.emit("  %s = add i64 %s, 1", next, curAgain)
	e.emit("  store i64 %s, ptr %s", next, iReg)
	e.emit("  br label %%%s", condLabel)
	e.emit("%s:", endLabel)
	e.breakLabels = e.breakLabels[:len(e.breakLabels)-1]
	e.continueLabels = e.continueLabels[:len(e.continueLabels)-1]

	e.scope = saved
}

// --- Expression Emission ---

func (e *Emitter) emitExpr(expr ast.Expr) string {
	switch expr := expr.(type) {
	case *ast.IntLit:
		// Convert hex/octal/binary literals to decimal for LLVM IR
		val := expr.Value
		if strings.HasPrefix(val, "0x") || strings.HasPrefix(val, "0X") ||
			strings.HasPrefix(val, "0o") || strings.HasPrefix(val, "0O") ||
			strings.HasPrefix(val, "0b") || strings.HasPrefix(val, "0B") {
			// Remove underscores (e.g. 1_000_000)
			cleaned := strings.ReplaceAll(val, "_", "")
			n, err := strconv.ParseInt(cleaned, 0, 64)
			if err == nil {
				return fmt.Sprintf("%d", n)
			}
		}
		return strings.ReplaceAll(val, "_", "")

	case *ast.FloatLit:
		return expr.Value

	case *ast.BoolLit:
		if expr.Value {
			return "1"
		}
		return "0"

	case *ast.StringLit:
		if name, ok := e.stringMap[expr.Value]; ok {
			return fmt.Sprintf("@%s", name)
		}
		return `null` // fallback if string not collected

	case *ast.Ident:
		v, ok := e.scope.lookup(expr.Name)
		if ok {
			reg := e.nextReg()
			e.emit("  %s = load %s, ptr %s", reg, v.llType, v.reg)
			return reg
		}
		return "0" // undefined

	case *ast.BinaryExpr:
		left := e.emitExpr(expr.Left)
		right := e.emitExpr(expr.Right)
		leftType := e.inferExprType(expr.Left)
		rightType := e.inferExprType(expr.Right)
		// Promote both operands to the wider integer type
		llType := e.widenType(leftType, rightType)
		left = e.emitCoerce(left, leftType, llType)
		right = e.emitCoerce(right, rightType, llType)

		// ptr cannot be used with integer arithmetic — lower to i64
		if llType == "ptr" {
			left = e.emitCoerce(left, "ptr", "i64")
			right = e.emitCoerce(right, "ptr", "i64")
			llType = "i64"
		}
		reg := e.nextReg()

		switch expr.Op {
		case token.Plus, token.PlusPercent, token.PlusPipe:
			e.emit("  %s = add %s %s, %s", reg, llType, left, right)
		case token.Minus, token.MinusPercent, token.MinusPipe:
			e.emit("  %s = sub %s %s, %s", reg, llType, left, right)
		case token.Star, token.StarPercent, token.StarPipe:
			e.emit("  %s = mul %s %s, %s", reg, llType, left, right)
		case token.Slash:
			e.emit("  %s = sdiv %s %s, %s", reg, llType, left, right)
		case token.Percent:
			e.emit("  %s = srem %s %s, %s", reg, llType, left, right)
		case token.Eq:
			e.emit("  %s = icmp eq %s %s, %s", reg, llType, left, right)
		case token.NotEq:
			e.emit("  %s = icmp ne %s %s, %s", reg, llType, left, right)
		case token.Lt:
			e.emit("  %s = icmp slt %s %s, %s", reg, llType, left, right)
		case token.Gt:
			e.emit("  %s = icmp sgt %s %s, %s", reg, llType, left, right)
		case token.LtEq:
			e.emit("  %s = icmp sle %s %s, %s", reg, llType, left, right)
		case token.GtEq:
			e.emit("  %s = icmp sge %s %s, %s", reg, llType, left, right)
		case token.And:
			left = e.emitCoerce(left, llType, "i1")
			right = e.emitCoerce(right, llType, "i1")
			e.emit("  %s = and i1 %s, %s", reg, left, right)
		case token.Or:
			left = e.emitCoerce(left, llType, "i1")
			right = e.emitCoerce(right, llType, "i1")
			e.emit("  %s = or i1 %s, %s", reg, left, right)
		case token.Amp:
			e.emit("  %s = and %s %s, %s", reg, llType, left, right)
		case token.Pipe:
			e.emit("  %s = or %s %s, %s", reg, llType, left, right)
		case token.Caret:
			e.emit("  %s = xor %s %s, %s", reg, llType, left, right)
		case token.Shl:
			e.emit("  %s = shl %s %s, %s", reg, llType, left, right)
		case token.Shr:
			e.emit("  %s = ashr %s %s, %s", reg, llType, left, right)
		default:
			e.emit("  %s = add %s %s, %s", reg, llType, left, right)
		}
		return reg

	case *ast.UnaryExpr:
		x := e.emitExpr(expr.X)
		xType := e.inferExprType(expr.X)
		reg := e.nextReg()
		switch expr.Op {
		case token.Minus:
			e.emit("  %s = sub %s 0, %s", reg, xType, x)
		case token.Not:
			x = e.emitCoerce(x, xType, "i1")
			e.emit("  %s = xor i1 %s, 1", reg, x)
		case token.Tilde:
			e.emit("  %s = xor %s %s, -1", reg, xType, x)
		case token.Star:
			// Pointer dereference: load byte from pointer, then zero-extend to i64.
			// If inner expression is already ptr type, use it directly; otherwise inttoptr.
			ptrReg := reg
			if xType == "ptr" {
				ptrReg = x
			} else {
				e.emit("  %s = inttoptr i64 %s to ptr", reg, x)
			}
			reg2 := e.nextReg()
			e.emit("  %s = load i8, ptr %s", reg2, ptrReg)
			reg3 := e.nextReg()
			e.emit("  %s = zext i8 %s to i64", reg3, reg2)
			return reg3
		default:
			return x
		}
		return reg

	case *ast.CallExpr:
		var args []string
		for _, a := range expr.Args {
			val := e.emitExpr(a)
			aType := e.inferExprType(a)
			args = append(args, aType+" "+val)
		}
		argStr := strings.Join(args, ", ")

		switch fn := expr.Func.(type) {
		case *ast.Ident:
			// Type conversion builtins: u64(val), u8(val), i32(val), etc.
			switch fn.Name {
			case "u8", "u16", "u32", "u64", "i8", "i16", "i32", "i64", "usize":
				if len(expr.Args) > 0 {
					val := e.emitExpr(expr.Args[0])
					srcType := e.inferExprType(expr.Args[0])
					// Coerce to i64 for the bootstrap's uniform representation
					return e.emitCoerce(val, srcType, "i64")
				}
				return "0"
			case "is_some":
				// is_some(val) → val != 0
				if len(expr.Args) > 0 {
					val := e.emitExpr(expr.Args[0])
					reg := e.nextReg()
					e.emit("  %s = icmp ne i64 %s, 0", reg, val)
					reg2 := e.nextReg()
					e.emit("  %s = zext i1 %s to i64", reg2, reg)
					return reg2
				}
				return "0"
			}
			rType := "i64"
			if rt, ok := e.funcTypes[fn.Name]; ok {
				rType = rt
			}
			e.recordExternSig(fn.Name, argStr, rType)
			if rType == "void" {
				e.emit("  call void @%s(%s)", fn.Name, argStr)
				return "0"
			}
			reg := e.nextReg()
			e.emit("  %s = call %s @%s(%s)", reg, rType, fn.Name, argStr)
			return reg
		case *ast.FieldExpr:
			// Method call: obj.method(args)
			var mangledName string
			prependReceiver := false // if true, prepend receiver as first arg (UFCS)
			if ident, ok := fn.X.(*ast.Ident); ok {
				isLower := len(ident.Name) > 0 && ident.Name[0] >= 'a' && ident.Name[0] <= 'z'
				if ident.Name == "self" && e.currentStruct != "" {
					// Inside impl/struct block: self.method() → CurrentStruct.method(self, ...)
					mangledName = e.currentStruct + "." + fn.Field
					prependReceiver = true
				} else if isLower {
					// Check if ident is a local variable in scope
					_, inScope := e.scope.lookup(ident.Name)
					if !inScope {
						// Not in scope → module prefix: io.println → println
						mangledName = fn.Field
					} else if typeName, ok := e.varTypes[ident.Name]; ok && len(typeName) > 0 && typeName[0] >= 'A' && typeName[0] <= 'Z' {
						// Known struct type: variable.method → Type.method(variable, args)
						mangledName = typeName + "." + fn.Field
						prependReceiver = true
					} else {
						// Lowercase type (string, etc.) or no tracked type → UFCS
						mangledName = fn.Field
						prependReceiver = true
					}
				} else {
					// Uppercase or other — Type.method() static call
					mangledName = ident.Name + "." + fn.Field
				}
			} else if callExpr, ok := fn.X.(*ast.CallExpr); ok {
				// Handle Type<Args>.Method() — extract the base type name
				if typeIdent, ok := callExpr.Func.(*ast.Ident); ok {
					mangledName = typeIdent.Name + "." + fn.Field
				} else {
					// Chained call: result_expr.method() — e.g., self.find(needle).is_some()
					chainedVal := e.emitExpr(fn.X)
					// Built-in methods on return values
					if fn.Field == "is_some" {
						reg := e.nextReg()
						e.emit("  %s = icmp ne i64 %s, 0", reg, chainedVal)
						reg2 := e.nextReg()
						e.emit("  %s = zext i1 %s to i64", reg2, reg)
						return reg2
					}
					mangledName = fn.Field
				}
			} else if innerField, ok := fn.X.(*ast.FieldExpr); ok {
				// Handle expr.field.method() — e.g., self.arena.alloc(), self.errors.push()
				// Try to resolve field type from struct definitions
				mangledName = fn.Field
				prependReceiver = true
				resolved := false
				if innerIdent, ok := innerField.X.(*ast.Ident); ok {
					// Determine the struct type of the inner identifier
					var structType string
					if innerIdent.Name == "self" && e.currentStruct != "" {
						structType = e.currentStruct
					} else if vt, ok := e.varTypes[innerIdent.Name]; ok {
						structType = vt
					}
					// Look up the field's type in struct definitions
					if structType != "" {
						if fields, ok := e.structFieldTypes[structType]; ok {
							if fieldType, ok := fields[innerField.Field]; ok && len(fieldType) > 0 && fieldType[0] >= 'A' && fieldType[0] <= 'Z' {
								mangledName = fieldType + "." + fn.Field
								resolved = true
							}
						}
					}
				}
				// Fallback: guess type from method name (bootstrap heuristic)
				if !resolved {
					if guessed := guessTypeFromMethod(fn.Field); guessed != "" {
						mangledName = guessed + "." + fn.Field
					}
				}
			} else {
				e.emitExpr(fn.X)
				mangledName = fn.Field
			}

			// If UFCS, prepend receiver value as first argument
			if prependReceiver {
				receiverVal := e.emitExpr(fn.X)
				receiverType := e.inferExprType(fn.X)
				rcvArg := receiverType + " " + receiverVal
				if argStr != "" {
					argStr = rcvArg + ", " + argStr
				} else {
					argStr = rcvArg
				}
			}

			rType := "i64"
			if rt, ok := e.funcTypes[mangledName]; ok {
				rType = rt
			}
			// Enum variant constructors: Ok(val), Err(val), Some(val) etc.
			// are identity wrappers — just return the argument directly.
			if isEnumConstructor(mangledName) {
				if len(expr.Args) > 0 {
					val := e.emitExpr(expr.Args[0])
					valType := e.inferExprType(expr.Args[0])
					// Coerce to i64 if needed (e.g., ptr → i64)
					if valType == "ptr" {
						coerced := e.nextReg()
						e.emit("  %s = ptrtoint ptr %s to i64", coerced, val)
						return coerced
					}
					return val
				}
				return "0"
			}
			e.recordExternSig(mangledName, argStr, rType)
			if rType == "void" {
				e.emit("  call void @%s(%s)", mangledName, argStr)
				return "0"
			}
			reg := e.nextReg()
			e.emit("  %s = call %s @%s(%s)", reg, rType, mangledName, argStr)
			return reg
		default:
			e.emitExpr(expr.Func)
			return "0"
		}

	case *ast.FieldExpr:
		// Field access: expr.field
		// Handle Option<T>.None, Result<T,E>.Err, etc. — enum variant without args
		if call, ok := expr.X.(*ast.CallExpr); ok {
			if _, ok := call.Func.(*ast.Ident); ok {
				// This is Type<Args>.Variant — return 0 for nullary variants like None
				return "0"
			}
		}

		// --- Struct field access via GEP ---
		if ident, ok := expr.X.(*ast.Ident); ok {
			// Determine the struct type of the receiver
			var structType string
			if ident.Name == "self" && e.currentStruct != "" {
				structType = e.currentStruct
			} else if vt, ok := e.varTypes[ident.Name]; ok {
				structType = vt
			}

			// Special case: string.ptr = identity (strings are ptrs)
			if expr.Field == "ptr" {
				v, ok := e.scope.lookup(ident.Name)
				if ok {
					reg := e.nextReg()
					e.emit("  %s = load %s, ptr %s", reg, v.llType, v.reg)
					return reg
				}
			}
			// Special case: string.len / slice.len = call strlen
			if expr.Field == "len" {
				v, ok := e.scope.lookup(ident.Name)
				if ok {
					ptrReg := e.nextReg()
					e.emit("  %s = load %s, ptr %s", ptrReg, v.llType, v.reg)
					if v.llType != "ptr" {
						tmp := e.nextReg()
						e.emit("  %s = inttoptr %s %s to ptr", tmp, v.llType, ptrReg)
						ptrReg = tmp
					}
					lenReg := e.nextReg()
					e.emit("  %s = call i64 @strlen(ptr %s)", lenReg, ptrReg)
					return lenReg
				}
			}

			// Struct field access with GEP
			if structType != "" {
				if fields, ok := e.structFieldList[structType]; ok {
					for _, f := range fields {
						if f.name == expr.Field {
							v, ok := e.scope.lookup(ident.Name)
							if ok {
								var structPtr string
								if v.llType == "ptr" {
									// Variable stores a pointer to the struct — load it
									structPtr = e.nextReg()
									e.emit("  %s = load ptr, ptr %s", structPtr, v.reg)
								} else if intBits(v.llType) > 0 {
									// Variable stores an int that's really a struct pointer (from ?? unwrap)
									tmp := e.nextReg()
									e.emit("  %s = load %s, ptr %s", tmp, v.llType, v.reg)
									structPtr = e.nextReg()
									e.emit("  %s = inttoptr %s %s to ptr", structPtr, v.llType, tmp)
								} else {
									// Direct alloca of struct type — use register directly
									structPtr = v.reg
								}
								gepReg := e.nextReg()
								e.emit("  %s = getelementptr %%%s, ptr %s, i32 0, i32 %d", gepReg, structType, structPtr, f.index)
								loadReg := e.nextReg()
								e.emit("  %s = load %s, ptr %s", loadReg, f.llType, gepReg)
								return loadReg
							}
						}
					}
				}
			}
		}

		// Non-Ident receiver: handle .ptr / .len on expression results
		// (e.g. parts[i].len, some_call().ptr, etc.)
		if _, isIdent := expr.X.(*ast.Ident); !isIdent {
			val := e.emitExpr(expr.X)
			valType := e.inferExprType(expr.X)
			if expr.Field == "ptr" {
				// .ptr on a value that's already a ptr → return as-is
				if valType == "ptr" {
					return val
				}
				// inttoptr if needed
				reg := e.nextReg()
				e.emit("  %s = inttoptr %s %s to ptr", reg, valType, val)
				return reg
			}
			if expr.Field == "len" {
				// .len → call strlen on ptr
				var ptrReg string
				if valType == "ptr" {
					ptrReg = val
				} else {
					ptrReg = e.nextReg()
					e.emit("  %s = inttoptr %s %s to ptr", ptrReg, valType, val)
				}
				lenReg := e.nextReg()
				e.emit("  %s = call i64 @strlen(ptr %s)", lenReg, ptrReg)
				return lenReg
			}
			// Unknown field on non-Ident receiver: coerce to i64 for consistency
			if valType == "ptr" {
				reg := e.nextReg()
				e.emit("  %s = ptrtoint ptr %s to i64", reg, val)
				return reg
			}
			return val
		}

		// Fallback: emit sub-expression (module-qualified identifiers, etc.)
		// Coerce to i64 for consistency with inferExprType default
		val := e.emitExpr(expr.X)
		valType := e.inferExprType(expr.X)
		if valType == "ptr" {
			reg := e.nextReg()
			e.emit("  %s = ptrtoint ptr %s to i64", reg, val)
			return reg
		}
		return val

	case *ast.IndexExpr:
		// Array/slice indexing: base[index]
		base := e.emitExpr(expr.X)
		baseType := e.inferExprType(expr.X)
		idx := e.emitExpr(expr.Index)
		idxType := e.inferExprType(expr.Index)

		// Coerce base to ptr
		var basePtr string
		if baseType == "ptr" {
			basePtr = base
		} else {
			basePtr = e.nextReg()
			e.emit("  %s = inttoptr %s %s to ptr", basePtr, baseType, base)
		}
		// Coerce index to i64
		idx = e.emitCoerce(idx, idxType, "i64")

		// GEP: assume elements are ptr-sized (for string/ptr arrays)
		// This handles &[string], argv arrays, etc.
		gepReg := e.nextReg()
		e.emit("  %s = getelementptr ptr, ptr %s, i64 %s", gepReg, basePtr, idx)
		loadReg := e.nextReg()
		e.emit("  %s = load ptr, ptr %s", loadReg, gepReg)
		return loadReg

	case *ast.IfExpr:
		return e.emitIfExpr(expr)

	case *ast.PropagateExpr:
		val := e.emitExpr(expr.X)
		// Bootstrap ?? : error-check + early return on error
		// In bootstrap codegen: Ok(struct) → 0, Err(string_ptr) → non-zero
		// So non-zero = error
		cmp := e.nextReg()
		okLabel := e.nextLabel("prop.ok")
		errLabel := e.nextLabel("prop.err")
		// Convert value to comparable form
		cmpVal := val
		if strings.HasPrefix(val, "ptr ") {
			tmp := e.nextReg()
			e.emit("  %s = ptrtoint %s to i64", tmp, val)
			cmpVal = tmp
		}
		e.emit("  %s = icmp ne i64 %s, 0", cmp, cmpVal)
		e.emit("  br i1 %s, label %%%s, label %%%s", cmp, errLabel, okLabel)
		e.emit("%s:", errLabel)
		if e.curRetType == "void" {
			e.emit("  ret void")
		} else {
			e.emit("  ret %s %s", e.curRetType, llvmZero(e.curRetType))
		}
		e.emit("%s:", okLabel)
		return val

	case *ast.FallbackExpr:
		val := e.emitExpr(expr.X)
		// Bootstrap ?? { block } : error-check, fallback block on error
		// In bootstrap codegen: Ok(struct) → 0, Err(string_ptr) → non-zero
		// So non-zero = error
		cmp := e.nextReg()
		okLabel := e.nextLabel("fb.ok")
		errLabel := e.nextLabel("fb.err")
		cmpVal := val
		if strings.HasPrefix(val, "ptr ") {
			tmp := e.nextReg()
			e.emit("  %s = ptrtoint %s to i64", tmp, val)
			cmpVal = tmp
		}
		e.emit("  %s = icmp ne i64 %s, 0", cmp, cmpVal)
		e.emit("  br i1 %s, label %%%s, label %%%s", cmp, errLabel, okLabel)
		e.emit("%s:", errLabel)
		// Emit the fallback block (typically contains eprintln + exit)
		if block, ok := expr.Default.(*ast.Block); ok {
			e.emitBlock(block, e.curRetType)
		} else {
			e.emitExpr(expr.Default)
		}
		// If fallback block doesn't terminate (no exit/return), branch to ok
		e.emit("  br label %%%s", okLabel)
		e.emit("%s:", okLabel)
		return val

	case *ast.StructLiteral:
		// Struct literal: Type { field: value, ... }
		if fields, ok := e.structFieldList[expr.TypeName]; ok {
			// Calculate struct size for heap allocation
			structSize := 0
			for _, f := range fields {
				switch f.llType {
				case "i1":
					structSize += 1
				case "i8":
					structSize += 1
				case "i16":
					structSize += 2
				case "i32":
					structSize += 4
				default:
					structSize += 8 // i64, ptr, double, etc.
				}
			}
			// Round up to 8-byte alignment, minimum 8
			structSize = (structSize + 7) & ^7
			if structSize < 8 {
				structSize = 8
			}
			// Heap-allocate the struct to prevent dangling stack pointers
			// when the struct's address is returned from a function.
			allocReg := e.nextReg()
			e.emit("  %s = call ptr @malloc(i64 %d)", allocReg, structSize)
			for _, init := range expr.Fields {
				for _, f := range fields {
					if f.name == init.Name {
						val := e.emitExpr(init.Value)
						valType := e.inferExprType(init.Value)
						val = e.emitCoerce(val, valType, f.llType)
						gepReg := e.nextReg()
						e.emit("  %s = getelementptr %%%s, ptr %s, i32 0, i32 %d", gepReg, expr.TypeName, allocReg, f.index)
						e.emit("  store %s %s, ptr %s", f.llType, val, gepReg)
						break
					}
				}
			}
			return allocReg
		}
		// Fallback for unknown struct types
		for _, f := range expr.Fields {
			e.emitExpr(f.Value)
		}
		return "zeroinitializer"

	case *ast.ArrayLiteral:
		for _, el := range expr.Elems {
			e.emitExpr(el)
		}
		return "zeroinitializer"

	case *ast.MatchExpr:
		// Simplified match: emit subject, use select chain
		e.emitExpr(expr.Subject)
		return "0"

	case *ast.RangeExpr:
		// Ranges are consumed by for loops, not standalone
		return "0"

	case *ast.Block:
		e.emitBlock(expr, e.curRetType)
		return "0"

	case *ast.ClosureExpr:
		// Closures become function pointers; simplified for bootstrap
		return "null"

	case *ast.SpreadExpr:
		return e.emitExpr(expr.X)

	case *ast.SliceExpr:
		e.emitExpr(expr.X)
		if expr.Low != nil {
			e.emitExpr(expr.Low)
		}
		if expr.High != nil {
			e.emitExpr(expr.High)
		}
		return "0"

	default:
		return "0"
	}
}

func (e *Emitter) emitIfExpr(expr *ast.IfExpr) string {
	cond := e.emitExpr(expr.Cond)
	cond = e.ensureBool(cond, expr.Cond)
	thenLabel := e.nextLabel("if.then")
	elseLabel := e.nextLabel("if.else")
	endLabel := e.nextLabel("if.end")

	if expr.Else != nil {
		e.emit("  br i1 %s, label %%%s, label %%%s", cond, thenLabel, elseLabel)
	} else {
		e.emit("  br i1 %s, label %%%s, label %%%s", cond, thenLabel, endLabel)
	}

	e.emit("%s:", thenLabel)
	e.emitBlock(expr.Then, e.curRetType)
	e.emit("  br label %%%s", endLabel)

	if expr.Else != nil {
		e.emit("%s:", elseLabel)
		switch el := expr.Else.(type) {
		case *ast.Block:
			e.emitBlock(el, e.curRetType)
		case *ast.IfExpr:
			e.emitIfExpr(el)
		}
		e.emit("  br label %%%s", endLabel)
	}

	e.emit("%s:", endLabel)
	return "0"
}

func (e *Emitter) exprName(expr ast.Expr) string {
	if id, ok := expr.(*ast.Ident); ok {
		return id.Name
	}
	return ""
}

// llvmTarget returns the LLVM datalayout and target triple matching the
// current Go build target (runtime.GOARCH / runtime.GOOS).
func llvmTarget() (datalayout, triple string) {
	arch := runtime.GOARCH
	os := runtime.GOOS

	switch os {
	case "darwin":
		switch arch {
		case "arm64":
			return "e-m:o-i64:64-i128:128-n32:64-S128",
				"arm64-apple-macosx14.0.0"
		case "amd64":
			return "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128",
				"x86_64-apple-macosx14.0.0"
		}
	case "linux":
		switch arch {
		case "amd64":
			return "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128",
				"x86_64-unknown-linux-gnu"
		case "arm64":
			return "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128",
				"aarch64-unknown-linux-gnu"
		case "386":
			return "e-m:e-p:32:32-p270:32:32-p271:32:32-p272:64:64-i128:128-f64:32:64-f80:32-n8:16:32-S128",
				"i386-unknown-linux-gnu"
		case "riscv64":
			return "e-m:e-p:64:64-i64:64-i128:128-n32:64-S128",
				"riscv64-unknown-linux-gnu"
		}
	case "windows":
		switch arch {
		case "amd64":
			return "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128",
				"x86_64-pc-windows-msvc"
		case "386":
			return "e-m:x-p:32:32-p270:32:32-p271:32:32-p272:64:64-i128:128-f64:32:64-f80:32-n8:16:32-S128",
				"i386-pc-windows-msvc"
		case "arm64":
			return "e-m:w-p:64:64-i32:32-i64:64-i128:128-n32:64-S128",
				"aarch64-pc-windows-msvc"
		}
	case "freebsd":
		switch arch {
		case "amd64":
			return "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128",
				"x86_64-unknown-freebsd"
		case "arm64":
			return "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128",
				"aarch64-unknown-freebsd"
		}
	}

	// Fallback: best-effort mapping for unknown combinations
	llArch := arch
	switch arch {
	case "amd64":
		llArch = "x86_64"
	case "arm64":
		llArch = "aarch64"
	case "386":
		llArch = "i386"
	}
	return "e-m:e-i64:64-n32:64-S128",
		fmt.Sprintf("%s-unknown-%s", llArch, os)
}

// isEnumConstructor returns true for Type.Variant patterns where both parts
// start with an uppercase letter, indicating an enum variant constructor.
// These are identity wrappers in bootstrap codegen.
func isEnumConstructor(name string) bool {
	parts := strings.SplitN(name, ".", 2)
	if len(parts) != 2 {
		return false
	}
	return len(parts[0]) > 0 && parts[0][0] >= 'A' && parts[0][0] <= 'Z' &&
		len(parts[1]) > 0 && parts[1][0] >= 'A' && parts[1][0] <= 'Z'
}

// guessTypeFromMethod returns the likely owner type for a method name.
// Bootstrap heuristic: each method in stdlib0 is unique to its type.
func guessTypeFromMethod(method string) string {
	switch method {
	case "push", "pop", "get", "is_empty", "clear", "last", "first",
		"contains", "reverse":
		return "List"
	case "set", "contains_key", "remove", "keys", "values", "entries", "rehash":
		return "Map"
	case "alloc", "alloc_zeroed", "destroy", "bytes_allocated",
		"chunk_count", "grow":
		return "Arena"
	case "write", "write_byte", "write_i64", "write_u64", "write_string",
		"to_string", "ensure_capacity":
		return "StringBuilder"
	case "define", "lookup":
		return "Scope"
	case "intern":
		return "Interner"
	default:
		return ""
	}
}

func escapeIR(s string) string {
	var b strings.Builder
	for _, c := range s {
		if c == '\\' {
			b.WriteString("\\5C")
		} else if c == '"' {
			b.WriteString("\\22")
		} else if c < 32 || c > 126 {
			b.WriteString(fmt.Sprintf("\\%02X", c))
		} else {
			b.WriteRune(c)
		}
	}
	return b.String()
}

// llvmZero returns the appropriate zero/null constant for an LLVM type.
func llvmZero(llType string) string {
	switch llType {
	case "ptr":
		return "null"
	case "double":
		return "0.0"
	case "void":
		return "" // should not be used
	default:
		return "0"
	}
}

// inferExprType returns the LLVM type for an expression based on its AST shape
// and scope info. Used for call argument typing.
func (e *Emitter) inferExprType(expr ast.Expr) string {
	switch expr := expr.(type) {
	case *ast.IntLit:
		return "i64"
	case *ast.FloatLit:
		return "double"
	case *ast.BoolLit:
		return "i1"
	case *ast.StringLit:
		return "ptr"
	case *ast.Ident:
		if v, ok := e.scope.lookup(expr.Name); ok {
			return v.llType
		}
		return "i64"
	case *ast.UnaryExpr:
		if expr.Op == token.Not {
			return "i1"
		}
		if expr.Op == token.Star {
			// Dereference always produces i64 (load i8 + zext to i64)
			return "i64"
		}
		return e.inferExprType(expr.X)
	case *ast.BinaryExpr:
		switch expr.Op {
		case token.Eq, token.NotEq, token.Lt, token.Gt, token.LtEq, token.GtEq,
			token.And, token.Or:
			return "i1"
		default:
			// Arithmetic: return the wider of the two operand types
			lt := e.inferExprType(expr.Left)
			rt := e.inferExprType(expr.Right)
			w := e.widenType(lt, rt)
			// ptr is lowered to i64 for arithmetic in emission
			if w == "ptr" {
				return "i64"
			}
			return w
		}
	case *ast.CallExpr:
		switch fn := expr.Func.(type) {
		case *ast.Ident:
			if rt, ok := e.funcTypes[fn.Name]; ok {
				return rt
			}
		case *ast.FieldExpr:
			if ident, ok := fn.X.(*ast.Ident); ok {
				isLower := len(ident.Name) > 0 && ident.Name[0] >= 'a' && ident.Name[0] <= 'z'
				if ident.Name == "self" && e.currentStruct != "" {
					if rt, ok := e.funcTypes[e.currentStruct+"."+fn.Field]; ok {
						return rt
					}
				} else if isLower {
					// UFCS: check same-file function first
					if rt, ok := e.funcTypes[fn.Field]; ok {
						return rt
					}
					// Then check type-qualified
					if typeName, ok := e.varTypes[ident.Name]; ok {
						if rt, ok := e.funcTypes[typeName+"."+fn.Field]; ok {
							return rt
						}
					}
				} else {
					if rt, ok := e.funcTypes[ident.Name+"."+fn.Field]; ok {
						return rt
					}
				}
			} else if call, ok := fn.X.(*ast.CallExpr); ok {
				if typeIdent, ok := call.Func.(*ast.Ident); ok {
					if rt, ok := e.funcTypes[typeIdent.Name+"."+fn.Field]; ok {
						return rt
					}
				}
			}
		}
		return "i64"
	case *ast.StructLiteral:
		return "ptr" // struct literals produce pointers to stack-allocated structs
	case *ast.FieldExpr:
		// Try to determine field type for struct field access
		if ident, ok := expr.X.(*ast.Ident); ok {
			var structType string
			if ident.Name == "self" && e.currentStruct != "" {
				structType = e.currentStruct
			} else if vt, ok := e.varTypes[ident.Name]; ok {
				structType = vt
			}
			if structType != "" {
				if fields, ok := e.structFieldList[structType]; ok {
					for _, f := range fields {
						if f.name == expr.Field {
							return f.llType
						}
					}
				}
			}
		}
		// .ptr on any expression returns ptr
		if expr.Field == "ptr" {
			return "ptr"
		}
		// .len on any expression returns i64
		if expr.Field == "len" {
			return "i64"
		}
		return "i64"
	case *ast.IndexExpr:
		return "ptr" // bootstrap: indexed elements are ptr-sized
	default:
		return "i64"
	}
}

// intBits returns the bit width if llType is an integer type, 0 otherwise.
func intBits(llType string) int {
	switch llType {
	case "i1":
		return 1
	case "i8":
		return 8
	case "i16":
		return 16
	case "i32":
		return 32
	case "i64":
		return 64
	default:
		return 0
	}
}

// emitCoerce inserts a type conversion instruction if needed to convert val
// from srcType to dstType. Returns the (possibly new) register name.
func (e *Emitter) emitCoerce(val, srcType, dstType string) string {
	if srcType == dstType {
		return val
	}
	srcBits := intBits(srcType)
	dstBits := intBits(dstType)
	if srcBits > 0 && dstBits > 0 {
		reg := e.nextReg()
		if srcBits > dstBits {
			e.emit("  %s = trunc %s %s to %s", reg, srcType, val, dstType)
		} else {
			e.emit("  %s = sext %s %s to %s", reg, srcType, val, dstType)
		}
		return reg
	}
	// ptr <-> int coercions
	if srcType == "ptr" && dstBits > 0 {
		reg := e.nextReg()
		e.emit("  %s = ptrtoint ptr %s to %s", reg, val, dstType)
		return reg
	}
	if dstType == "ptr" && srcBits > 0 {
		reg := e.nextReg()
		e.emit("  %s = inttoptr %s %s to ptr", reg, srcType, val)
		return reg
	}
	return val
}

// widenType returns the wider of two integer types, defaulting to i64 for
// non-integer or mismatched type kinds.
func (e *Emitter) widenType(a, b string) string {
	if a == b {
		return a
	}
	aBits := intBits(a)
	bBits := intBits(b)
	if aBits > 0 && bBits > 0 {
		if aBits >= bBits {
			return a
		}
		return b
	}
	// If either is ptr, use ptr
	if a == "ptr" || b == "ptr" {
		return "ptr"
	}
	// If either is double, use double
	if a == "double" || b == "double" {
		return "double"
	}
	return "i64"
}

// ensureBool coerces val to i1 if it isn't already. Used before br instructions.
func (e *Emitter) ensureBool(val string, expr ast.Expr) string {
	valType := e.inferExprType(expr)
	if valType == "i1" {
		return val
	}
	return e.emitCoerce(val, valType, "i1")
}
