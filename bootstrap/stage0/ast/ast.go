package ast

import "github.com/vela-lang/vela/bootstrap/stage0/token"

// Node is the base interface for all AST nodes.
type Node interface {
	Pos() token.Pos
	nodeTag()
}

// Expr is the interface for expression nodes.
type Expr interface {
	Node
	exprTag()
}

// Stmt is the interface for statement nodes.
type Stmt interface {
	Node
	stmtTag()
}

// Decl is the interface for declaration nodes.
type Decl interface {
	Node
	declTag()
}

// TypeExpr is the interface for type expression nodes.
type TypeExpr interface {
	Node
	typeExprTag()
}

// ============================================================
// Type Expressions
// ============================================================

type NamedType struct {
	Name    string
	NamePos token.Pos
}

type GenericType struct {
	Name     string
	NamePos  token.Pos
	TypeArgs []TypeExpr
}

type RefType struct {
	RefPos  token.Pos
	Mutable bool
	Elem    TypeExpr
}

type SliceType struct {
	BracketPos token.Pos
	Elem       TypeExpr
}

type ArrayType struct {
	BracketPos token.Pos
	Size       Expr
	Elem       TypeExpr
}

type FuncTypeExpr struct {
	FnPos  token.Pos
	Params []TypeExpr
	Ret    TypeExpr
}

func (n *NamedType) Pos() token.Pos    { return n.NamePos }
func (n *GenericType) Pos() token.Pos  { return n.NamePos }
func (n *RefType) Pos() token.Pos      { return n.RefPos }
func (n *SliceType) Pos() token.Pos    { return n.BracketPos }
func (n *ArrayType) Pos() token.Pos    { return n.BracketPos }
func (n *FuncTypeExpr) Pos() token.Pos { return n.FnPos }

func (*NamedType) nodeTag()        {}
func (*GenericType) nodeTag()      {}
func (*RefType) nodeTag()          {}
func (*SliceType) nodeTag()        {}
func (*ArrayType) nodeTag()        {}
func (*FuncTypeExpr) nodeTag()     {}
func (*NamedType) typeExprTag()    {}
func (*GenericType) typeExprTag()  {}
func (*RefType) typeExprTag()      {}
func (*SliceType) typeExprTag()    {}
func (*ArrayType) typeExprTag()    {}
func (*FuncTypeExpr) typeExprTag() {}

// ============================================================
// Helper types for generics
// ============================================================

type TypeParam struct {
	Name    string
	NamePos token.Pos
	Bounds  []TypeExpr
}

type WhereClause struct {
	TypeName string
	NamePos  token.Pos
	Bounds   []TypeExpr
}
