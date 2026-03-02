package ast

import "github.com/vela-lang/vela/bootstrap/stage0/token"

// ============================================================
// Expressions
// ============================================================

type Ident struct {
	Name    string
	NamePos token.Pos
}

type IntLit struct {
	Value    string
	ValuePos token.Pos
}

type FloatLit struct {
	Value    string
	ValuePos token.Pos
}

type StringLit struct {
	Value     string
	ValuePos  token.Pos
	Raw       bool
	MultiLine bool
}

type BoolLit struct {
	Value    bool
	ValuePos token.Pos
}

type BinaryExpr struct {
	Left  Expr
	Op    token.Type
	OpPos token.Pos
	Right Expr
}

type UnaryExpr struct {
	Op    token.Type
	OpPos token.Pos
	X     Expr
}

type CallExpr struct {
	Func     Expr
	LParen   token.Pos
	Args     []Expr
	RParen   token.Pos
	TypeArgs []TypeExpr
}

type FieldExpr struct {
	X     Expr
	Field string
	Dot   token.Pos
}

type IndexExpr struct {
	X        Expr
	LBracket token.Pos
	Index    Expr
	RBracket token.Pos
}

type SliceExpr struct {
	X        Expr
	LBracket token.Pos
	Low      Expr
	High     Expr
	RBracket token.Pos
}

type PropagateExpr struct {
	X       Expr
	QuesPos token.Pos
}

type FallbackExpr struct {
	X       Expr
	OpPos   token.Pos
	IsOr    bool
	Default Expr
}

type StructLiteral struct {
	TypeName string
	TypePos  token.Pos
	LBrace   token.Pos
	Fields   []FieldInit
	Spread   Expr
	RBrace   token.Pos
}

type FieldInit struct {
	Name    string
	NamePos token.Pos
	Value   Expr
}

type ArrayLiteral struct {
	LBracket token.Pos
	Elems    []Expr
	RBracket token.Pos
}

type IfExpr struct {
	IfPos token.Pos
	Cond  Expr
	Then  *Block
	Else  Node // *Block or *IfExpr
}

type MatchExpr struct {
	MatchPos token.Pos
	Subject  Expr
	Arms     []MatchArm
}

type MatchArm struct {
	Pattern  Expr
	ArrowPos token.Pos
	Body     Node // Expr or *Block
}

type Block struct {
	LBrace token.Pos
	Stmts  []Stmt
	RBrace token.Pos
}

type RangeExpr struct {
	Start     Expr
	DotDotPos token.Pos
	Inclusive bool
	End       Expr
}

type ClosureExpr struct {
	PipePos token.Pos
	Params  []ClosureParam
	RetType TypeExpr
	Body    Expr
}

type ClosureParam struct {
	Name    string
	NamePos token.Pos
	Type    TypeExpr
}

type SpreadExpr struct {
	DotDotDotPos token.Pos
	X            Expr
}

// Pos methods
func (n *Ident) Pos() token.Pos         { return n.NamePos }
func (n *IntLit) Pos() token.Pos        { return n.ValuePos }
func (n *FloatLit) Pos() token.Pos      { return n.ValuePos }
func (n *StringLit) Pos() token.Pos     { return n.ValuePos }
func (n *BoolLit) Pos() token.Pos       { return n.ValuePos }
func (n *BinaryExpr) Pos() token.Pos    { return n.Left.Pos() }
func (n *UnaryExpr) Pos() token.Pos     { return n.OpPos }
func (n *CallExpr) Pos() token.Pos      { return n.Func.Pos() }
func (n *FieldExpr) Pos() token.Pos     { return n.X.Pos() }
func (n *IndexExpr) Pos() token.Pos     { return n.X.Pos() }
func (n *SliceExpr) Pos() token.Pos     { return n.X.Pos() }
func (n *PropagateExpr) Pos() token.Pos { return n.X.Pos() }
func (n *FallbackExpr) Pos() token.Pos  { return n.X.Pos() }
func (n *StructLiteral) Pos() token.Pos { return n.TypePos }
func (n *ArrayLiteral) Pos() token.Pos  { return n.LBracket }
func (n *IfExpr) Pos() token.Pos        { return n.IfPos }
func (n *MatchExpr) Pos() token.Pos     { return n.MatchPos }
func (n *Block) Pos() token.Pos         { return n.LBrace }
func (n *RangeExpr) Pos() token.Pos     { return n.Start.Pos() }
func (n *ClosureExpr) Pos() token.Pos   { return n.PipePos }
func (n *SpreadExpr) Pos() token.Pos    { return n.DotDotDotPos }

func (*Ident) nodeTag()         {}
func (*IntLit) nodeTag()        {}
func (*FloatLit) nodeTag()      {}
func (*StringLit) nodeTag()     {}
func (*BoolLit) nodeTag()       {}
func (*BinaryExpr) nodeTag()    {}
func (*UnaryExpr) nodeTag()     {}
func (*CallExpr) nodeTag()      {}
func (*FieldExpr) nodeTag()     {}
func (*IndexExpr) nodeTag()     {}
func (*SliceExpr) nodeTag()     {}
func (*PropagateExpr) nodeTag() {}
func (*FallbackExpr) nodeTag()  {}
func (*StructLiteral) nodeTag() {}
func (*ArrayLiteral) nodeTag()  {}
func (*IfExpr) nodeTag()        {}
func (*MatchExpr) nodeTag()     {}
func (*Block) nodeTag()         {}
func (*RangeExpr) nodeTag()     {}
func (*ClosureExpr) nodeTag()   {}
func (*SpreadExpr) nodeTag()    {}

func (*Ident) exprTag()         {}
func (*IntLit) exprTag()        {}
func (*FloatLit) exprTag()      {}
func (*StringLit) exprTag()     {}
func (*BoolLit) exprTag()       {}
func (*BinaryExpr) exprTag()    {}
func (*UnaryExpr) exprTag()     {}
func (*CallExpr) exprTag()      {}
func (*FieldExpr) exprTag()     {}
func (*IndexExpr) exprTag()     {}
func (*SliceExpr) exprTag()     {}
func (*PropagateExpr) exprTag() {}
func (*FallbackExpr) exprTag()  {}
func (*StructLiteral) exprTag() {}
func (*ArrayLiteral) exprTag()  {}
func (*IfExpr) exprTag()        {}
func (*MatchExpr) exprTag()     {}
func (*Block) exprTag()         {}
func (*RangeExpr) exprTag()     {}
func (*ClosureExpr) exprTag()   {}
func (*SpreadExpr) exprTag()    {}
