package ast

import "github.com/vela-lang/vela/bootstrap/stage0/token"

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

type ForeignDecl struct {
	ForeignPos token.Pos
	ABI        string
	LinkName   string
	Funcs      []*FnDecl
}

func (n *FnDecl) Pos() token.Pos        { return n.FnPos }
func (n *StructDecl) Pos() token.Pos    { return n.StructPos }
func (n *EnumDecl) Pos() token.Pos      { return n.EnumPos }
func (n *ImplDecl) Pos() token.Pos      { return n.ImplPos }
func (n *TraitDecl) Pos() token.Pos     { return n.TraitPos }
func (n *TestDecl) Pos() token.Pos      { return n.TestPos }
func (n *TypeAliasDecl) Pos() token.Pos { return n.TypePos }
func (n *UseDecl) Pos() token.Pos       { return n.UsePos }
func (n *ForeignDecl) Pos() token.Pos   { return n.ForeignPos }

func (*FnDecl) nodeTag()        {}
func (*StructDecl) nodeTag()    {}
func (*EnumDecl) nodeTag()      {}
func (*ImplDecl) nodeTag()      {}
func (*TraitDecl) nodeTag()     {}
func (*TestDecl) nodeTag()      {}
func (*TypeAliasDecl) nodeTag() {}
func (*UseDecl) nodeTag()       {}
func (*ForeignDecl) nodeTag()   {}

func (*FnDecl) declTag()        {}
func (*StructDecl) declTag()    {}
func (*EnumDecl) declTag()      {}
func (*ImplDecl) declTag()      {}
func (*TraitDecl) declTag()     {}
func (*TestDecl) declTag()      {}
func (*TypeAliasDecl) declTag() {}
func (*UseDecl) declTag()       {}
func (*ForeignDecl) declTag()   {}
func (*ConstDecl) declTag()     {}
func (*VarDecl) declTag()       {}

// ============================================================
// File (top-level)
// ============================================================

type File struct {
	Filename string
	Decls    []Decl
}
