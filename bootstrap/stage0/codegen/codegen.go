package codegen

import (
	"fmt"
	"runtime"
	"strings"

	"github.com/vela-lang/vela/bootstrap/stage0/ast"
	"github.com/vela-lang/vela/bootstrap/stage0/token"
	"github.com/vela-lang/vela/bootstrap/stage0/types"
)

// Emitter generates LLVM IR text from a type-checked AST.
type Emitter struct {
	buf        strings.Builder
	regCount   int
	labelCount int
	checker    *types.Checker
	localVars  map[string]string // var name -> LLVM register
	scope      *emitScope
	funcTypes  map[string]string // function name -> LLVM return type
	curRetType string            // return type of the function currently being emitted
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
		checker:   checker,
		localVars: make(map[string]string),
		scope:     newScope(nil),
		funcTypes: make(map[string]string),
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
	for _, d := range file.Decls {
		switch d := d.(type) {
		case *ast.FnDecl:
			e.funcTypes[d.Name] = velaTypeExprToLLVM(d.RetType)
		case *ast.ImplDecl:
			for _, m := range d.Methods {
				e.funcTypes[d.TypeName+"."+m.Name] = velaTypeExprToLLVM(m.RetType)
			}
		case *ast.StructDecl:
			for _, m := range d.Methods {
				e.funcTypes[d.Name+"."+m.Name] = velaTypeExprToLLVM(m.RetType)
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
			// Emit a generic extern declaration (i64 return, variadic)
			e.emit("declare i64 @%s(...)", name)
		}
	}
	e.emitRaw("")

	// Emit functions (including impl methods)
	for _, d := range file.Decls {
		switch d := d.(type) {
		case *ast.FnDecl:
			e.emitFnDecl(d)
			e.emitRaw("")
		case *ast.ImplDecl:
			for _, m := range d.Methods {
				mangledName := d.TypeName + "." + m.Name
				e.emitFnDeclAs(m, mangledName)
				e.emitRaw("")
			}
		case *ast.StructDecl:
			for _, m := range d.Methods {
				mangledName := d.Name + "." + m.Name
				e.emitFnDeclAs(m, mangledName)
				e.emitRaw("")
			}
		}
		// TraitDecl, TestDecl, TypeAliasDecl, UseDecl → no codegen needed
	}

	return e.buf.String()
}

type stringConst struct {
	name  string
	value string
}

func (e *Emitter) collectStrings(file *ast.File, out *[]stringConst) {
	// Simple pass: collect string literals for global constants
	// For bootstrap, we inline strings directly
}

// collectCalledFuncs walks the AST to collect all function names referenced in call expressions.
func (e *Emitter) collectCalledFuncs(file *ast.File, out map[string]bool) {
	for _, d := range file.Decls {
		switch d := d.(type) {
		case *ast.FnDecl:
			e.collectCallsInBlock(d.Body, out)
		case *ast.ImplDecl:
			for _, m := range d.Methods {
				e.collectCallsInBlock(m.Body, out)
			}
		case *ast.StructDecl:
			for _, m := range d.Methods {
				e.collectCallsInBlock(m.Body, out)
			}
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
	case *ast.ConstDecl:
		if s.Value != nil {
			e.collectCallsInExpr(s.Value, out)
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
				out[ident.Name+"."+fn.Field] = true
			} else {
				out[fn.Field] = true
			}
		}
		for _, a := range expr.Args {
			e.collectCallsInExpr(a, out)
		}
		e.collectCallsInExpr(expr.Func, out)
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
	for _, f := range d.Fields {
		fieldTypes = append(fieldTypes, velaTypeExprToLLVM(f.Type))
	}
	if len(fieldTypes) == 0 {
		fieldTypes = append(fieldTypes, "i8") // empty struct placeholder
	}
	e.emit("%%%s = type { %s }", d.Name, strings.Join(fieldTypes, ", "))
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
		e.emit("@%s = private constant %s %s", d.Name, llType, intLit.Value)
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

	e.emit("define %s @%s(%s) {", retType, d.Name, paramStr)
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

	case *ast.AssignStmt:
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
			_ = endLabel
			e.emit("  br label %%%s", loopLabel)
			e.emit("%s:", loopLabel)
			e.emitBlock(s.Body, retType)
			e.emit("  br label %%%s", loopLabel)
		}

	case *ast.BreakStmt:
		// Handled by loop emitter via labels

	case *ast.DeferStmt:
		// For bootstrap, emit as a regular call at point of defer (simplified)
		e.emitExpr(s.Call)

	case *ast.ErrdeferStmt:
		// For bootstrap, emit as a regular call (simplified errdefer)
		e.emitExpr(s.Call)

	case *ast.ContinueStmt:
		// Handled by loop emitter via labels
	}
}

func (e *Emitter) emitWhileLoop(s *ast.ForStmt, retType string) {
	condLabel := e.nextLabel("loop.cond")
	bodyLabel := e.nextLabel("loop.body")
	endLabel := e.nextLabel("loop.end")

	e.emit("  br label %%%s", condLabel)
	e.emit("%s:", condLabel)
	cond := e.emitExpr(s.Cond)
	cond = e.ensureBool(cond, s.Cond)
	e.emit("  br i1 %s, label %%%s, label %%%s", cond, bodyLabel, endLabel)
	e.emit("%s:", bodyLabel)
	e.emitBlock(s.Body, retType)
	e.emit("  br label %%%s", condLabel)
	e.emit("%s:", endLabel)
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

	e.scope = saved
}

// --- Expression Emission ---

func (e *Emitter) emitExpr(expr ast.Expr) string {
	switch expr := expr.(type) {
	case *ast.IntLit:
		return expr.Value

	case *ast.FloatLit:
		return expr.Value

	case *ast.BoolLit:
		if expr.Value {
			return "1"
		}
		return "0"

	case *ast.StringLit:
		return `null` // Placeholder for string handling (ptr type)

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
			rType := "i64"
			if rt, ok := e.funcTypes[fn.Name]; ok {
				rType = rt
			}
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
			if ident, ok := fn.X.(*ast.Ident); ok {
				mangledName = ident.Name + "." + fn.Field
			} else {
				e.emitExpr(fn.X)
				mangledName = fn.Field
			}
			rType := "i64"
			if rt, ok := e.funcTypes[mangledName]; ok {
				rType = rt
			}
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
		// For field access, load the struct then GEP
		// Simplified: just emit the sub-expression
		e.emitExpr(expr.X)
		return "0"

	case *ast.IndexExpr:
		e.emitExpr(expr.X)
		e.emitExpr(expr.Index)
		return "0"

	case *ast.IfExpr:
		return e.emitIfExpr(expr)

	case *ast.PropagateExpr:
		return e.emitExpr(expr.X)

	case *ast.FallbackExpr:
		return e.emitExpr(expr.Default)

	case *ast.StructLiteral:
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
				if rt, ok := e.funcTypes[ident.Name+"."+fn.Field]; ok {
					return rt
				}
			}
		}
		return "i64"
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
