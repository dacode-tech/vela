# Stage 2 — Module Interfaces

> **Updated after:** M0 parser split
> **Purpose:** Workers receive this instead of reading every file.

---

## token

```vela
pub struct Pos {
    file: string
    line: u32
    col: u32
    offset: u64

    pub fn unknown() Pos
    pub fn format(self: &Pos) string   // "file:line:col"
}

pub enum TokenKind {
    // Literals
    Ident, IntLit, FloatLit, StringLit, RawStringLit,
    MultilineStringLit, MultilineRawStringLit,
    // Keywords (29 total)
    KwFn, KwStruct, KwEnum, KwImpl, KwTrait, KwUse, KwTest,
    KwConst, KwVar, KwReturn, KwIf, KwElse, KwFor, KwIn,
    KwMatch, KwBreak, KwContinue, KwDefer, KwErrdefer,
    KwPub, KwMut, KwSelf, KwType, KwWhere, KwTrue, KwFalse,
    KwAnd, KwOr, KwNot,
    // Delimiters
    LParen, RParen, LBrace, RBrace, LBracket, RBracket,
    Comma, Dot, Colon, Semicolon, Arrow, FatArrow, Ellipsis,
    // Operators
    Assign, Eq, NotEq, Lt, Gt, LtEq, GtEq,
    Plus, Minus, Star, Slash, Percent, Amp, Pipe, Caret, Tilde,
    Shl, Shr, PlusEq, MinusEq, StarEq, SlashEq, PercentEq,
    AmpEq, PipeEq, CaretEq, ShlEq, ShrEq,
    Question, QuestionQuestion, DotDot, DotDotEq,
    PlusPercent, MinusPercent, StarPercent,
    PlusPipe, MinusPipe, StarPipe,
    // Control
    Newline, EOF
}

pub struct Token {
    kind: TokenKind
    lexeme: string
    pos: Pos

    pub fn eof(pos: Pos) Token
}

pub fn token_name(kind: TokenKind) string
pub fn keyword_lookup(name: string) TokenKind  // byte-level comparison
pub fn ends_stmt(kind: TokenKind) bool
pub fn is_keyword(kind: TokenKind) bool
```

## diagnostic

```vela
pub struct Span {
    file: string
    start_line: u32
    start_col: u32
    end_line: u32
    end_col: u32
}

pub enum DiagnosticLevel {
    Error, Warning, Info, Hint
}

pub struct Diagnostic {
    level: DiagnosticLevel
    message: string
    span: Span
}

pub struct DiagnosticList {
    diagnostics: List<Diagnostic>
    pub fn new() DiagnosticList
    pub fn add(self: &mut DiagnosticList, d: Diagnostic) void
    pub fn count(self: &DiagnosticList) u64
}
```

## ast

```vela
pub struct File { filename: string, decls: List<Decl> }

pub enum TypeExpr {
    Named(NamedTypeExpr), Generic(GenericTypeExpr), Ref(RefTypeExpr),
    Slice(SliceTypeExpr), Array(ArrayTypeExpr), Func(FuncTypeExpr), Infer
}
pub struct NamedTypeExpr { name: string, pos: Pos }
pub struct GenericTypeExpr { name: string, pos: Pos, type_args: List<TypeExpr> }
pub struct RefTypeExpr { pos: Pos, mutable: bool, elem: TypeExpr }
pub struct SliceTypeExpr { pos: Pos, elem: TypeExpr }
pub struct ArrayTypeExpr { pos: Pos, size: Expr, elem: TypeExpr }
pub struct FuncTypeExpr { pos: Pos, params: List<TypeExpr>, ret: TypeExpr }

pub enum Decl {
    Fn(FnDecl), Struct(StructDecl), Enum(EnumDecl), Impl(ImplDecl),
    Trait(TraitDecl), Use(UseDecl), Test(TestDecl), TypeAlias(TypeAliasDecl)
}
pub struct FnDecl {
    is_pub: bool, pos: Pos, name: string,
    type_params: List<TypeParam>, params: List<Param>,
    ret_type: Option<TypeExpr>, where_clauses: List<WhereClause>,
    has_body: bool, body_block: Block, body: Option<Block>,
    effect: Option<string>
}
pub struct TypeParam { name: string, pos: Pos, bounds: List<TypeExpr> }
pub struct WhereClause { type_name: string, pos: Pos, bounds: List<TypeExpr> }
pub struct Param { name: string, pos: Pos, type_expr: TypeExpr, default_value: Option<Expr> }
pub struct StructDecl {
    is_pub: bool, pos: Pos, name: string, type_params: List<TypeParam>,
    fields: List<FieldDecl>, methods: List<FnDecl>, embeds: List<TypeExpr>
}
pub struct FieldDecl { name: string, pos: Pos, type_expr: TypeExpr, default_value: Option<Expr> }
pub struct EnumDecl {
    is_pub: bool, pos: Pos, name: string, type_params: List<TypeParam>,
    variants: List<VariantDecl>
}
pub struct VariantDecl { name: string, pos: Pos, types: List<TypeExpr> }
pub struct ImplDecl {
    pos: Pos, trait_name: Option<string>, type_name: string,
    type_params: List<TypeParam>, where_clauses: List<WhereClause>,
    methods: List<FnDecl>
}
pub struct TraitDecl {
    is_pub: bool, pos: Pos, name: string, type_params: List<TypeParam>,
    methods: List<FnDecl>, where_clauses: List<WhereClause>
}
pub struct UseDecl { pos: Pos, path: List<string>, names: List<string> }
pub struct TestDecl { pos: Pos, description: string, body: Block }
pub struct TypeAliasDecl {
    is_pub: bool, pos: Pos, name: string, type_params: List<TypeParam>,
    type_expr: TypeExpr
}

pub enum Stmt {
    Expr(ExprStmt), Return(ReturnStmt), Assign(AssignStmt),
    VarDecl(VarDeclStmt), ConstDecl(ConstDeclStmt), For(ForStmt),
    Break(BreakStmt), Continue(ContinueStmt),
    Defer(DeferStmt), Errdefer(ErrdeferStmt)
}
// See ast.vl for all Stmt/Expr struct definitions

pub enum Expr {
    Ident(IdentExpr), IntLit(IntLitExpr), FloatLit(FloatLitExpr),
    StringLit(StringLitExpr), BoolLit(BoolLitExpr),
    Binary(BinaryExpr), Unary(UnaryExpr), Call(CallExpr),
    Field(FieldExpr), Index(IndexExpr), Slice(SliceExpr),
    Propagate(PropagateExpr), Fallback(FallbackExpr),
    StructLiteral(StructLitExpr), ArrayLiteral(ArrayLitExpr),
    If(IfExpr), Match(MatchExpr), Block(Block),
    Range(RangeExpr), Closure(ClosureExpr), Spread(SpreadExpr)
}

pub struct Block { lb_pos: Pos, stmts: List<Stmt>, rb_pos: Pos }
```

## lexer

```vela
pub struct Lexer {
    pub fn new(source: string, filename: string) Lexer
    pub fn tokenize(self: &mut Lexer) List<Token>
}
```

## parser

```vela
pub struct Parser {
    tokens: List<Token>
    pos: u64
    errors: List<string>
    num_errors: u32
    filename: string
    step_budget: u64
    steps: u64

    pub fn new(source: string, filename: string) Parser
    pub fn parse_file(self: &mut Parser, filename: string, decls: &mut List<Decl>) void
    pub fn error_count(self: &Parser) u32
    pub fn get_errors(self: &Parser) List<string>
    pub fn token_count(self: &Parser) u64
    pub fn pos_value(self: &Parser) u64
    pub fn filename_ref(self: &Parser) string

    // Internal utilities (available to impl Parser blocks in other files)
    fn cur(self: &Parser) Token
    fn cur_kind(self: &Parser) TokenKind
    fn cur_pos(self: &Parser) Pos
    fn peek(self: &Parser) Token
    fn advance(self: &mut Parser) Token
    fn advance_pos(self: &mut Parser) Pos
    fn advance_lexeme(self: &mut Parser) string
    fn check(self: &Parser, kind: TokenKind) bool
    fn expect(self: &mut Parser, kind: TokenKind) Token
    fn expect_pos(self: &mut Parser, kind: TokenKind) Pos
    fn expect_lexeme(self: &mut Parser, kind: TokenKind) string
    fn skip_newlines(self: &mut Parser) void
    fn expect_newline(self: &mut Parser) void
    fn at_end(self: &Parser) bool
    fn error(self: &mut Parser, pos: Pos, msg: string) void
    fn parse_block(self: &mut Parser) Block
    fn parse_params(self: &mut Parser) List<Param>
}

// In parser/decl.vl:
impl Parser {
    fn parse_decl(self: &mut Parser) Decl
    fn parse_fn_decl(self: &mut Parser, is_pub: bool) FnDecl
}

// In parser/stmt.vl:
impl Parser {
    fn parse_stmt(self: &mut Parser) Stmt
    fn parse_return_stmt(self: &mut Parser) Stmt
    fn parse_var_decl(self: &mut Parser) Stmt
    fn parse_const_decl(self: &mut Parser) Stmt
    fn parse_expr_or_assign(self: &mut Parser) Stmt
}

// In parser/expr.vl:
impl Parser {
    fn parse_expr(self: &mut Parser) Expr
    // ... precedence climbing chain ...
    fn parse_primary(self: &mut Parser) Expr
}

// In parser/type_expr.vl:
impl Parser {
    fn parse_type(self: &mut Parser) TypeExpr
}
```

## types

```vela
pub enum Type {
    Prim(PrimType), Void, Ref(RefTypeInfo), Slice(SliceTypeInfo),
    Array(ArrayTypeInfo), Struct(StructTypeInfo), Enum(EnumTypeInfo),
    Func(FuncTypeInfo), GenericInst(GenericInstInfo),
    TypeParam(TypeParamInfo), Trait(TraitTypeInfo), Error
}

pub struct PrimType { name: string }
pub struct RefTypeInfo { mutable: bool, elem: Type }
pub struct SliceTypeInfo { elem: Type }
pub struct ArrayTypeInfo { size: i64, elem: Type }
pub struct StructTypeInfo { name: string, fields: List<FieldInfo>, type_params: List<string> }
pub struct FieldInfo { name: string, typ: Type, has_default: bool }
pub struct EnumTypeInfo { name: string, variants: List<VariantInfo>, type_params: List<string> }
pub struct VariantInfo { name: string, types: List<Type> }
pub struct FuncTypeInfo {
    name: string, params: List<Type>, ret: Type,
    type_params: List<string>, effects: List<string>
}
pub struct GenericInstInfo { name: string, args: List<Type> }
pub struct TypeParamInfo { name: string, bounds: List<Type> }
pub struct TraitTypeInfo {
    name: string, methods: List<FuncTypeInfo>, type_params: List<string>
}

pub fn str_eq(a: string, b: string) bool
pub fn type_name(t: &Type) string
pub fn types_equal(a: &Type, b: &Type) bool
pub fn compatible(a: &Type, b: &Type) bool
pub fn is_numeric(t: &Type) bool
pub fn is_integer(t: &Type) bool
pub fn is_float(t: &Type) bool
pub fn is_signed(t: &Type) bool

pub const TYPE_I8: Type
pub const TYPE_I16: Type
pub const TYPE_I32: Type
pub const TYPE_I64: Type
pub const TYPE_U8: Type
pub const TYPE_U16: Type
pub const TYPE_U32: Type
pub const TYPE_U64: Type
pub const TYPE_F32: Type
pub const TYPE_F64: Type
pub const TYPE_BOOL: Type
pub const TYPE_STRING: Type
pub const TYPE_BYTE: Type
pub const TYPE_VOID: Type
```

## codegen

```vela
pub struct Emitter {
    pub fn new(filename: string) Emitter
    pub fn emit_file(self: &mut Emitter, decls: &List<Decl>) void
    pub fn output(self: &Emitter) string
}
```
