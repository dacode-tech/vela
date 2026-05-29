package types

import (
	"fmt"
	"unicode"

	"github.com/vela-lang/vela/bootstrap/stage0/ast"
	"github.com/vela-lang/vela/bootstrap/stage0/token"
)

// Checker performs type checking on a Vela AST.
type Checker struct {
	errors  []error
	scope   *Scope
	types   map[string]Type // named type definitions (struct, enum)
	funcs   map[string]*FuncType
	retType Type // current function return type
}

// NewChecker creates a new type checker.
func NewChecker() *Checker {
	top := NewScope(nil)
	c := &Checker{
		scope: top,
		types: make(map[string]Type),
		funcs: make(map[string]*FuncType),
	}
	c.defineBuiltins()
	return c
}

func (c *Checker) defineBuiltins() {
	// Register primitive type names
	for _, name := range []string{"i8", "i16", "i32", "i64", "u8", "u16", "u32", "u64", "f64", "bool", "string", "byte", "usize", "isize", "void"} {
		c.types[name] = c.resolveBuiltinType(name)
	}
}

func (c *Checker) resolveBuiltinType(name string) Type {
	switch name {
	case "i8":
		return I8
	case "i16":
		return I16
	case "i32":
		return I32
	case "i64":
		return I64
	case "u8":
		return U8
	case "u16":
		return U16
	case "u32":
		return U32
	case "u64":
		return U64
	case "f64":
		return F64
	case "bool":
		return Bool
	case "string":
		return String_
	case "byte":
		return Byte
	case "usize":
		return Usize
	case "isize":
		return Isize
	case "void":
		return Void
	default:
		return nil
	}
}

// Check type-checks a file and returns errors.
func (c *Checker) Check(file *ast.File) []error {
	// Pass 0: shallow-register all struct/enum/trait names so resolveType
	// can find forward references (e.g., struct field types declared later).
	for _, d := range file.Decls {
		switch d := d.(type) {
		case *ast.StructDecl:
			if _, ok := c.types[d.Name]; !ok {
				c.types[d.Name] = &StructType{Name: d.Name}
			}
		case *ast.EnumDecl:
			if _, ok := c.types[d.Name]; !ok {
				c.types[d.Name] = &EnumType{Name: d.Name}
			}
		case *ast.TraitDecl:
			if _, ok := c.types[d.Name]; !ok {
				c.types[d.Name] = &StructType{Name: d.Name}
			}
		}
	}

	// First pass: register all type and function declarations (with field types)
	for _, d := range file.Decls {
		switch d := d.(type) {
		case *ast.UseDecl:
			c.registerUse(d)
		case *ast.StructDecl:
			c.registerStruct(d)
		case *ast.EnumDecl:
			c.registerEnum(d)
		case *ast.FnDecl:
			c.registerFunc(d)
		case *ast.ForeignDecl:
			for _, fn := range d.Funcs {
				c.registerFunc(fn)
			}
		case *ast.TraitDecl:
			// Register trait as a type
			c.types[d.Name] = &StructType{Name: d.Name}
		case *ast.TypeAliasDecl:
			if d.Alias != nil {
				c.types[d.Name] = c.resolveType(d.Alias)
			}
		case *ast.ConstDecl:
			// Top-level const
			var t Type = Void
			if d.Type != nil {
				t = c.resolveType(d.Type)
			}
			c.scope.Define(d.Name, Symbol{Name: d.Name, Type: t, Mutable: false})
		case *ast.VarDecl:
			// Top-level var
			var t Type = Void
			if d.Type != nil {
				t = c.resolveType(d.Type)
			}
			c.scope.Define(d.Name, Symbol{Name: d.Name, Type: t, Mutable: true})
		}
	}

	// Second pass: check function bodies
	for _, d := range file.Decls {
		switch d := d.(type) {
		case *ast.FnDecl:
			c.checkFnDecl(d)
		case *ast.ImplDecl:
			c.checkImplDecl(d)
		case *ast.TraitDecl:
			for _, m := range d.Methods {
				if m.Body != nil {
					c.checkFnDecl(m)
				}
			}
		}
	}

	return c.errors
}

func isUpperIdent(name string) bool {
	if name == "" {
		return false
	}
	for _, r := range name {
		return unicode.IsUpper(r)
	}
	return false
}

func isPrimNamed(t Type, names ...string) bool {
	p, ok := t.(*PrimType)
	if !ok {
		return false
	}
	for _, name := range names {
		if p.Name == name {
			return true
		}
	}
	return false
}

func isNumericType(t Type) bool {
	return isPrimNamed(t,
		"i8", "i16", "i32", "i64",
		"u8", "u16", "u32", "u64",
		"usize", "isize",
		"f64", "byte",
	)
}

func isPointerLikeType(t Type) bool {
	switch t.(type) {
	case *RefType, *SliceType:
		return true
	default:
		return false
	}
}

func (c *Checker) registerUse(d *ast.UseDecl) {
	if len(d.Names) > 0 {
		for _, name := range d.Names {
			if _, found := c.scope.Lookup(name); !found {
				c.scope.Define(name, Symbol{Name: name, Type: Void, Mutable: false})
			}
			if isUpperIdent(name) {
				if _, ok := c.types[name]; !ok {
					c.types[name] = &StructType{Name: name}
				}
			}
		}
		return
	}

	if len(d.Path) > 0 {
		alias := d.Path[len(d.Path)-1]
		if _, found := c.scope.Lookup(alias); !found {
			c.scope.Define(alias, Symbol{Name: alias, Type: Void, Mutable: false})
		}
	}
}

func (c *Checker) errorf(pos token.Pos, format string, args ...interface{}) {
	c.errors = append(c.errors, fmt.Errorf("%s: %s", pos, fmt.Sprintf(format, args...)))
}

// --- Type Registration ---

func (c *Checker) registerStruct(d *ast.StructDecl) {
	st := &StructType{Name: d.Name}
	for _, f := range d.Fields {
		ft := c.resolveType(f.Type)
		st.Fields = append(st.Fields, FieldInfo{Name: f.Name, Type: ft})
	}
	c.types[d.Name] = st
}

func (c *Checker) registerEnum(d *ast.EnumDecl) {
	et := &EnumType{Name: d.Name}
	for _, v := range d.Variants {
		vi := VariantInfo{Name: v.Name}
		for _, t := range v.Types {
			vi.Types = append(vi.Types, c.resolveType(t))
		}
		et.Variants = append(et.Variants, vi)
	}
	c.types[d.Name] = et
}

func (c *Checker) registerFunc(d *ast.FnDecl) {
	ft := &FuncType{}
	for _, p := range d.Params {
		ft.Params = append(ft.Params, c.resolveType(p.Type))
	}
	if d.RetType != nil {
		ft.Ret = c.resolveType(d.RetType)
	} else {
		ft.Ret = Void
	}
	c.funcs[d.Name] = ft
	c.scope.Define(d.Name, Symbol{Name: d.Name, Type: ft, Mutable: false})
}

// --- Type Resolution ---

func (c *Checker) resolveType(te ast.TypeExpr) Type {
	if te == nil {
		return Void
	}
	switch te := te.(type) {
	case *ast.NamedType:
		if t := c.resolveBuiltinType(te.Name); t != nil {
			return t
		}
		if t, ok := c.types[te.Name]; ok {
			return t
		}
		// Auto-register uppercase identifiers as forward-declared struct types.
		// Required because velac0 compiles each .vl file independently —
		// cross-module types (e.g., Pos from token.vl used in parser.vl)
		// won't be in this file's declarations.
		if isUpperIdent(te.Name) {
			t := &StructType{Name: te.Name}
			c.types[te.Name] = t
			return t
		}
		c.errorf(te.NamePos, "unknown type %q", te.Name)
		return Void
	case *ast.GenericType:
		var args []Type
		for _, a := range te.TypeArgs {
			args = append(args, c.resolveType(a))
		}
		return &GenericInst{Name: te.Name, Args: args}
	case *ast.RefType:
		return &RefType{Mutable: te.Mutable, Elem: c.resolveType(te.Elem)}
	case *ast.SliceType:
		return &SliceType{Elem: c.resolveType(te.Elem)}
	case *ast.ArrayType:
		return &ArrayType{Elem: c.resolveType(te.Elem)}
	case *ast.FuncTypeExpr:
		ft := &FuncType{}
		for _, p := range te.Params {
			ft.Params = append(ft.Params, c.resolveType(p))
		}
		if te.Ret != nil {
			ft.Ret = c.resolveType(te.Ret)
		} else {
			ft.Ret = Void
		}
		return ft
	default:
		return Void
	}
}

// --- Declaration Checking ---

func (c *Checker) checkFnDecl(d *ast.FnDecl) {
	child := NewScope(c.scope)
	for _, p := range d.Params {
		pt := c.resolveType(p.Type)
		child.Define(p.Name, Symbol{Name: p.Name, Type: pt, Mutable: false})
	}

	var retType Type
	if d.RetType != nil {
		retType = c.resolveType(d.RetType)
	} else {
		retType = Void
	}

	saved := c.scope
	savedRet := c.retType
	c.scope = child
	c.retType = retType
	c.checkBlock(d.Body)
	c.scope = saved
	c.retType = savedRet
}

func (c *Checker) checkImplDecl(d *ast.ImplDecl) {
	_, ok := c.types[d.TypeName]
	if !ok {
		if isUpperIdent(d.TypeName) {
			c.types[d.TypeName] = &StructType{Name: d.TypeName}
		} else {
			c.errorf(d.ImplPos, "unknown type %q in impl", d.TypeName)
			return
		}
	}
	for _, m := range d.Methods {
		c.checkFnDecl(m)
	}
}

func (c *Checker) bindPatternVars(scope *Scope, e ast.Expr) {
	if e == nil {
		return
	}
	switch e := e.(type) {
	case *ast.Ident:
		if e.Name == "_" || isUpperIdent(e.Name) {
			return
		}
		if _, exists := scope.Lookup(e.Name); !exists {
			scope.Define(e.Name, Symbol{Name: e.Name, Type: Void, Mutable: false})
		}
	case *ast.CallExpr:
		c.bindPatternVars(scope, e.Func)
		for _, a := range e.Args {
			c.bindPatternVars(scope, a)
		}
	case *ast.FieldExpr:
		c.bindPatternVars(scope, e.X)
	case *ast.StructLiteral:
		for _, f := range e.Fields {
			c.bindPatternVars(scope, f.Value)
		}
		if e.Spread != nil {
			c.bindPatternVars(scope, e.Spread)
		}
	case *ast.ArrayLiteral:
		for _, el := range e.Elems {
			c.bindPatternVars(scope, el)
		}
	case *ast.UnaryExpr:
		c.bindPatternVars(scope, e.X)
	case *ast.BinaryExpr:
		c.bindPatternVars(scope, e.Left)
		c.bindPatternVars(scope, e.Right)
	}
}

// --- Statement Checking ---

func (c *Checker) checkBlock(b *ast.Block) {
	if b == nil {
		return
	}
	for _, s := range b.Stmts {
		c.checkStmt(s)
	}
}

func (c *Checker) checkStmt(s ast.Stmt) {
	switch s := s.(type) {
	case *ast.ExprStmt:
		c.checkExpr(s.X)
	case *ast.ReturnStmt:
		if s.Value != nil {
			c.checkExpr(s.Value)
		}
	case *ast.VarDecl:
		var declType Type
		if s.Type != nil {
			declType = c.resolveType(s.Type)
		}
		if s.Value != nil {
			valType := c.checkExpr(s.Value)
			if declType != nil && !c.compatible(declType, valType) {
				c.errorf(s.VarPos, "type mismatch in var declaration: %s vs %s", declType, valType)
			}
			if declType == nil {
				declType = valType
			}
		}
		if declType == nil {
			declType = Void
		}
		c.scope.Define(s.Name, Symbol{Name: s.Name, Type: declType, Mutable: true})
	case *ast.ConstDecl:
		var declType Type
		if s.Type != nil {
			declType = c.resolveType(s.Type)
		}
		valType := c.checkExpr(s.Value)
		if declType != nil && !c.compatible(declType, valType) {
			c.errorf(s.ConstPos, "type mismatch in const declaration: %s vs %s", declType, valType)
		}
		if declType == nil {
			declType = valType
		}
		c.scope.Define(s.Name, Symbol{Name: s.Name, Type: declType, Mutable: false})
	case *ast.AssignStmt:
		c.checkExpr(s.Target)
		c.checkExpr(s.Value)
		// Check mutability
		if ident, ok := s.Target.(*ast.Ident); ok {
			sym, found := c.scope.Lookup(ident.Name)
			if found && !sym.Mutable {
				c.errorf(s.OpPos, "cannot assign to immutable variable %q", ident.Name)
			}
		}
	case *ast.ForStmt:
		child := NewScope(c.scope)
		saved := c.scope
		c.scope = child
		if s.Iter != nil {
			// Infer element type as void for now (proper inference needs collection type awareness)
			child.Define(s.Iter.Name, Symbol{Name: s.Iter.Name, Type: Void, Mutable: false})
			c.checkExpr(s.Iter.Expr)
		}
		if s.Range != nil {
			child.Define(s.Range.Name, Symbol{Name: s.Range.Name, Type: I64, Mutable: false})
			c.checkExpr(s.Range.Start)
			c.checkExpr(s.Range.End)
		}
		if s.Cond != nil {
			c.checkExpr(s.Cond)
		}
		c.checkBlock(s.Body)
		c.scope = saved
	case *ast.BreakStmt, *ast.ContinueStmt:
		// Valid in loop context (not checked here for simplicity)
	case *ast.DeferStmt:
		c.checkExpr(s.Call)
	case *ast.ErrdeferStmt:
		c.checkExpr(s.Call)
	}
}

// --- Expression Checking ---

func (c *Checker) checkExpr(e ast.Expr) Type {
	if e == nil {
		return Void
	}
	switch e := e.(type) {
	case *ast.IntLit:
		return I64 // default int type
	case *ast.FloatLit:
		return F64
	case *ast.StringLit:
		return String_
	case *ast.BoolLit:
		return Bool
	case *ast.Ident:
		// "_" is the wildcard/discard identifier — always valid, no lookup needed.
		if e.Name == "_" {
			return Void
		}
		if e.Name == "undefined" || e.Name == "null" {
			return Void
		}
		sym, ok := c.scope.Lookup(e.Name)
		if !ok {
			// Check if it's a type name (for enum variant access, etc.)
			if _, ok := c.types[e.Name]; ok {
				return Void // type namespace, not a value
			}
			if isUpperIdent(e.Name) {
				if _, ok := c.types[e.Name]; !ok {
					c.types[e.Name] = &StructType{Name: e.Name}
				}
				return Void
			}
			c.errorf(e.NamePos, "undefined variable %q", e.Name)
			return Void
		}
		return sym.Type
	case *ast.BinaryExpr:
		lt := c.checkExpr(e.Left)
		rt := c.checkExpr(e.Right)
		switch e.Op {
		case token.And, token.Or:
			return Bool
		case token.Eq, token.NotEq, token.Lt, token.Gt, token.LtEq, token.GtEq:
			return Bool
		case token.Plus, token.Minus, token.PlusPercent, token.MinusPercent, token.PlusPipe, token.MinusPipe:
			if isPointerLikeType(lt) && isNumericType(rt) {
				return lt
			}
			if isNumericType(lt) && isPointerLikeType(rt) {
				return rt
			}
			if !c.compatible(lt, rt) {
				c.errorf(e.OpPos, "type mismatch in binary op: %s vs %s", lt, rt)
			}
			return lt
		default:
			if !c.compatible(lt, rt) {
				c.errorf(e.OpPos, "type mismatch in binary op: %s vs %s", lt, rt)
			}
			return lt
		}
	case *ast.UnaryExpr:
		xt := c.checkExpr(e.X)
		if e.Op == token.Not {
			return Bool
		}
		return xt
	case *ast.CallExpr:
		c.checkExpr(e.Func)
		for _, a := range e.Args {
			c.checkExpr(a)
		}
		// Try to resolve return type
		if ident, ok := e.Func.(*ast.Ident); ok {
			if ft, ok := c.funcs[ident.Name]; ok {
				return ft.Ret
			}
		}
		return Void
	case *ast.FieldExpr:
		c.checkExpr(e.X)
		return Void // field type resolution requires full struct awareness
	case *ast.IndexExpr:
		c.checkExpr(e.X)
		c.checkExpr(e.Index)
		return Void
	case *ast.PropagateExpr:
		return c.checkExpr(e.X)
	case *ast.FallbackExpr:
		c.checkExpr(e.X)
		return c.checkExpr(e.Default)
	case *ast.StructLiteral:
		for _, f := range e.Fields {
			c.checkExpr(f.Value)
		}
		if t, ok := c.types[e.TypeName]; ok {
			return t
		}
		c.errorf(e.TypePos, "unknown struct type %q", e.TypeName)
		return Void
	case *ast.ArrayLiteral:
		for _, el := range e.Elems {
			c.checkExpr(el)
		}
		return Void
	case *ast.IfExpr:
		c.checkExpr(e.Cond)
		c.checkBlock(e.Then)
		if e.Else != nil {
			switch el := e.Else.(type) {
			case *ast.Block:
				c.checkBlock(el)
			case *ast.IfExpr:
				c.checkExpr(el)
			}
		}
		return Void
	case *ast.MatchExpr:
		c.checkExpr(e.Subject)
		for _, arm := range e.Arms {
			armScope := NewScope(c.scope)
			saved := c.scope
			c.scope = armScope
			c.bindPatternVars(armScope, arm.Pattern)
			c.checkExpr(arm.Pattern)
			switch b := arm.Body.(type) {
			case *ast.Block:
				c.checkBlock(b)
			case ast.Expr:
				c.checkExpr(b)
			case ast.Stmt:
				c.checkStmt(b)
			}
			c.scope = saved
		}
		return Void
	case *ast.Block:
		c.checkBlock(e)
		return Void
	case *ast.RangeExpr:
		c.checkExpr(e.Start)
		c.checkExpr(e.End)
		return Void
	case *ast.ClosureExpr:
		c.checkExpr(e.Body)
		return Void
	case *ast.SpreadExpr:
		c.checkExpr(e.X)
		return Void
	default:
		return Void
	}
}

// compatible checks basic type compatibility.
func (c *Checker) compatible(a, b Type) bool {
	if a == nil || b == nil {
		return true
	}
	if a == Void || b == Void {
		return true // Void is compatible with anything (for unresolved types)
	}
	if isNumericType(a) && isNumericType(b) {
		return true
	}
	return a.String() == b.String()
}
