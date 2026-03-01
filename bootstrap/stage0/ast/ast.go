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

// ============================================================
// Statements
// ============================================================

type ExprStmt struct{ X Expr }

type ReturnStmt struct {
	ReturnPos token.Pos
	Value     Expr
}

type AssignStmt struct {
	Target Expr
	Op     token.Type
	OpPos  token.Pos
	Value  Expr
}

type VarDecl struct {
	Pub    bool
	VarPos token.Pos
	Name   string
	Type   TypeExpr
	Value  Expr
}

type ConstDecl struct {
	Pub      bool
	ConstPos token.Pos
	Name     string
	Type     TypeExpr
	Value    Expr
}

type ForStmt struct {
	ForPos token.Pos
	Iter   *ForIter
	Range  *ForRange
	Cond   Expr
	Body   *Block
}

type ForIter struct {
	Name    string
	NamePos token.Pos
	Expr    Expr
}

type ForRange struct {
	Name      string
	NamePos   token.Pos
	Start     Expr
	End       Expr
	Inclusive bool
}

type BreakStmt struct{ BreakPos token.Pos }
type ContinueStmt struct{ ContinuePos token.Pos }

type DeferStmt struct {
	DeferPos token.Pos
	Call     Expr
}

type ErrdeferStmt struct {
	ErrdeferPos token.Pos
	Call        Expr
}

func (n *ExprStmt) Pos() token.Pos     { return n.X.Pos() }
func (n *ReturnStmt) Pos() token.Pos   { return n.ReturnPos }
func (n *AssignStmt) Pos() token.Pos   { return n.Target.Pos() }
func (n *VarDecl) Pos() token.Pos      { return n.VarPos }
func (n *ConstDecl) Pos() token.Pos    { return n.ConstPos }
func (n *ForStmt) Pos() token.Pos      { return n.ForPos }
func (n *BreakStmt) Pos() token.Pos    { return n.BreakPos }
func (n *ContinueStmt) Pos() token.Pos { return n.ContinuePos }
func (n *DeferStmt) Pos() token.Pos    { return n.DeferPos }
func (n *ErrdeferStmt) Pos() token.Pos { return n.ErrdeferPos }

func (*ExprStmt) nodeTag()     {}
func (*ReturnStmt) nodeTag()   {}
func (*AssignStmt) nodeTag()   {}
func (*VarDecl) nodeTag()      {}
func (*ConstDecl) nodeTag()    {}
func (*ForStmt) nodeTag()      {}
func (*BreakStmt) nodeTag()    {}
func (*ContinueStmt) nodeTag() {}
func (*DeferStmt) nodeTag()    {}
func (*ErrdeferStmt) nodeTag() {}

func (*ExprStmt) stmtTag()     {}
func (*ReturnStmt) stmtTag()   {}
func (*AssignStmt) stmtTag()   {}
func (*VarDecl) stmtTag()      {}
func (*ConstDecl) stmtTag()    {}
func (*ForStmt) stmtTag()      {}
func (*BreakStmt) stmtTag()    {}
func (*ContinueStmt) stmtTag() {}
func (*DeferStmt) stmtTag()    {}
func (*ErrdeferStmt) stmtTag() {}

// ============================================================
// Declarations
// ============================================================

type FnDecl struct {
	Pub          bool
	FnPos        token.Pos
	Name         string
	TypeParams   []TypeParam
	Params       []Param
	RetType      TypeExpr
	WhereClauses []WhereClause
	Body         *Block
}

type Param struct {
	Name    string
	NamePos token.Pos
	Type    TypeExpr
	Default Expr
}

type StructDecl struct {
	Pub        bool
	StructPos  token.Pos
	Name       string
	TypeParams []TypeParam
	Fields     []Field
	Methods    []*FnDecl
	Embeds     []TypeExpr
}

type Field struct {
	Name    string
	NamePos token.Pos
	Type    TypeExpr
	Default Expr
}

type EnumDecl struct {
	Pub        bool
	EnumPos    token.Pos
	Name       string
	TypeParams []TypeParam
	Variants   []Variant
}

type Variant struct {
	Name    string
	NamePos token.Pos
	Types   []TypeExpr
}

type ImplDecl struct {
	ImplPos      token.Pos
	TypeParams   []TypeParam
	TraitName    string
	TypeName     string
	WhereClauses []WhereClause
	Methods      []*FnDecl
}

type TraitDecl struct {
	Pub          bool
	TraitPos     token.Pos
	Name         string
	TypeParams   []TypeParam
	Methods      []*FnDecl
	WhereClauses []WhereClause
}

type TestDecl struct {
	TestPos     token.Pos
	Description string
	Body        *Block
}

type TypeAliasDecl struct {
	Pub        bool
	TypePos    token.Pos
	Name       string
	TypeParams []TypeParam
	Alias      TypeExpr
}

type UseDecl struct {
	UsePos token.Pos
	Path   []string
	Names  []string
}

func (n *FnDecl) Pos() token.Pos        { return n.FnPos }
func (n *StructDecl) Pos() token.Pos    { return n.StructPos }
func (n *EnumDecl) Pos() token.Pos      { return n.EnumPos }
func (n *ImplDecl) Pos() token.Pos      { return n.ImplPos }
func (n *TraitDecl) Pos() token.Pos     { return n.TraitPos }
func (n *TestDecl) Pos() token.Pos      { return n.TestPos }
func (n *TypeAliasDecl) Pos() token.Pos { return n.TypePos }
func (n *UseDecl) Pos() token.Pos       { return n.UsePos }

func (*FnDecl) nodeTag()        {}
func (*StructDecl) nodeTag()    {}
func (*EnumDecl) nodeTag()      {}
func (*ImplDecl) nodeTag()      {}
func (*TraitDecl) nodeTag()     {}
func (*TestDecl) nodeTag()      {}
func (*TypeAliasDecl) nodeTag() {}
func (*UseDecl) nodeTag()       {}

func (*FnDecl) declTag()        {}
func (*StructDecl) declTag()    {}
func (*EnumDecl) declTag()      {}
func (*ImplDecl) declTag()      {}
func (*TraitDecl) declTag()     {}
func (*TestDecl) declTag()      {}
func (*TypeAliasDecl) declTag() {}
func (*UseDecl) declTag()       {}
func (*ConstDecl) declTag()     {}
func (*VarDecl) declTag()       {}

// ============================================================
// File (top-level)
// ============================================================

type File struct {
	Filename string
	Decls    []Decl
}
