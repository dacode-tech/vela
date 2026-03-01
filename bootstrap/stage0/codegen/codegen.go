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

	// Declare external functions
	e.emit(`declare i32 @printf(i8* nocapture readonly, ...) nounwind`)
	e.emit(`declare i32 @puts(i8* nocapture readonly) nounwind`)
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
			return "i8*"
		default:
			return "i64"
		}
	case *types.VoidType:
		return "void"
	case *types.RefType:
		return velaTypeToLLVM(t.Elem) + "*"
	case *types.StructType:
		return "%" + t.Name + "*"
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
			return "i8*"
		case "void":
			return "void"
		default:
			return "i64" // struct or unknown → treat as i64 for now
		}
	case *ast.RefType:
		return velaTypeExprToLLVM(te.Elem) + "*"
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

	e.emit("define %s @%s(%s) {", retType, name, paramStr)
	e.emit("entry:")

	for _, p := range d.Params {
		pType := velaTypeExprToLLVM(p.Type)
		reg := "%" + p.Name + ".addr"
		e.emit("  %s = alloca %s", reg, pType)
		e.emit("  store %s %%%s, %s* %s", pType, p.Name, pType, reg)
		e.scope.vars[p.Name] = localVar{reg: reg, llType: pType, mutable: false}
	}

	e.emitBlock(d.Body, retType)

	if retType == "void" {
		e.emit("  ret void")
	} else {
		e.emit("  ret %s 0", retType)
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

	// Allocate parameter shadow copies
	for _, p := range d.Params {
		pType := velaTypeExprToLLVM(p.Type)
		reg := "%" + p.Name + ".addr"
		e.emit("  %s = alloca %s", reg, pType)
		e.emit("  store %s %%%s, %s* %s", pType, p.Name, pType, reg)
		e.scope.vars[p.Name] = localVar{reg: reg, llType: pType, mutable: false}
	}

	e.emitBlock(d.Body, retType)

	// Ensure function has a terminator
	if retType == "void" {
		e.emit("  ret void")
	} else {
		e.emit("  ret %s 0", retType)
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
			e.emit("  ret %s %s", retType, val)
		} else {
			e.emit("  ret void")
		}

	case *ast.VarDecl:
		llType := "i64"
		if s.Type != nil {
			llType = velaTypeExprToLLVM(s.Type)
		}
		reg := "%" + s.Name + ".addr"
		e.emit("  %s = alloca %s", reg, llType)
		if s.Value != nil {
			val := e.emitExpr(s.Value)
			e.emit("  store %s %s, %s* %s", llType, val, llType, reg)
		}
		e.scope.vars[s.Name] = localVar{reg: reg, llType: llType, mutable: true}

	case *ast.ConstDecl:
		llType := "i64"
		if s.Type != nil {
			llType = velaTypeExprToLLVM(s.Type)
		}
		val := e.emitExpr(s.Value)
		reg := "%" + s.Name + ".addr"
		e.emit("  %s = alloca %s", reg, llType)
		e.emit("  store %s %s, %s* %s", llType, val, llType, reg)
		e.scope.vars[s.Name] = localVar{reg: reg, llType: llType, mutable: false}

	case *ast.AssignStmt:
		v, ok := e.scope.lookup(e.exprName(s.Target))
		if !ok {
			return
		}
		val := e.emitExpr(s.Value)
		if s.Op == token.Assign {
			e.emit("  store %s %s, %s* %s", v.llType, val, v.llType, v.reg)
		} else {
			cur := e.nextReg()
			e.emit("  %s = load %s, %s* %s", cur, v.llType, v.llType, v.reg)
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
			e.emit("  store %s %s, %s* %s", v.llType, res, v.llType, v.reg)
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
	e.emit("  br i1 %s, label %%%s, label %%%s", cond, bodyLabel, endLabel)
	e.emit("%s:", bodyLabel)
	e.emitBlock(s.Body, retType)
	e.emit("  br label %%%s", condLabel)
	e.emit("%s:", endLabel)
}

func (e *Emitter) emitForRange(s *ast.ForStmt, retType string) {
	// Allocate loop variable
	iReg := "%" + s.Range.Name + ".addr"
	e.emit("  %s = alloca i64", iReg)
	startVal := e.emitExpr(s.Range.Start)
	e.emit("  store i64 %s, i64* %s", startVal, iReg)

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
	e.emit("  %s = load i64, i64* %s", cur, iReg)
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
	e.emit("  %s = load i64, i64* %s", curAgain, iReg)
	e.emit("  %s = add i64 %s, 1", next, curAgain)
	e.emit("  store i64 %s, i64* %s", next, iReg)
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
		return `zeroinitializer` // Placeholder for string handling

	case *ast.Ident:
		v, ok := e.scope.lookup(expr.Name)
		if ok {
			reg := e.nextReg()
			e.emit("  %s = load %s, %s* %s", reg, v.llType, v.llType, v.reg)
			return reg
		}
		return "0" // undefined

	case *ast.BinaryExpr:
		left := e.emitExpr(expr.Left)
		right := e.emitExpr(expr.Right)
		reg := e.nextReg()
		llType := "i64" // default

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
			e.emit("  %s = and i1 %s, %s", reg, left, right)
		case token.Or:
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
		reg := e.nextReg()
		switch expr.Op {
		case token.Minus:
			e.emit("  %s = sub i64 0, %s", reg, x)
		case token.Not:
			e.emit("  %s = xor i1 %s, 1", reg, x)
		case token.Tilde:
			e.emit("  %s = xor i64 %s, -1", reg, x)
		default:
			return x
		}
		return reg

	case *ast.CallExpr:
		var args []string
		for _, a := range expr.Args {
			val := e.emitExpr(a)
			args = append(args, "i64 "+val)
		}
		argStr := strings.Join(args, ", ")

		switch fn := expr.Func.(type) {
		case *ast.Ident:
			reg := e.nextReg()
			e.emit("  %s = call i64 @%s(%s)", reg, fn.Name, argStr)
			return reg
		case *ast.FieldExpr:
			// Method call: obj.method(args)
			reg := e.nextReg()
			if ident, ok := fn.X.(*ast.Ident); ok {
				mangledName := ident.Name + "." + fn.Field
				e.emit("  %s = call i64 @%s(%s)", reg, mangledName, argStr)
			} else {
				e.emitExpr(fn.X)
				e.emit("  %s = call i64 @%s(%s)", reg, fn.Field, argStr)
			}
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
		e.emitBlock(expr, "i64")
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
	thenLabel := e.nextLabel("if.then")
	elseLabel := e.nextLabel("if.else")
	endLabel := e.nextLabel("if.end")

	if expr.Else != nil {
		e.emit("  br i1 %s, label %%%s, label %%%s", cond, thenLabel, elseLabel)
	} else {
		e.emit("  br i1 %s, label %%%s, label %%%s", cond, thenLabel, endLabel)
	}

	e.emit("%s:", thenLabel)
	e.emitBlock(expr.Then, "i64")
	e.emit("  br label %%%s", endLabel)

	if expr.Else != nil {
		e.emit("%s:", elseLabel)
		switch el := expr.Else.(type) {
		case *ast.Block:
			e.emitBlock(el, "i64")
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
