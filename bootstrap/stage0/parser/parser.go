package parser

import (
	"fmt"

	"github.com/vela-lang/vela/bootstrap/stage0/ast"
	"github.com/vela-lang/vela/bootstrap/stage0/lexer"
	"github.com/vela-lang/vela/bootstrap/stage0/token"
)

// Parser is a recursive descent parser for Vela.
type Parser struct {
	tokens []token.Token
	pos    int
	errors []error
}

// New creates a parser from source code.
func New(source, filename string) *Parser {
	l := lexer.New(source, filename)
	tokens, errs := l.Tokenize()
	p := &Parser{tokens: tokens, errors: errs}
	return p
}

// ParseFile parses a complete Vela source file.
func (p *Parser) ParseFile(filename string) (*ast.File, []error) {
	file := &ast.File{Filename: filename}
	for !p.atEnd() {
		startPos := p.pos
		p.skipNewlines()
		if p.atEnd() {
			break
		}
		d := p.parseDecl()
		if d != nil {
			file.Decls = append(file.Decls, d)
		}
		// Stuck detection
		if p.pos == startPos {
			p.advance()
		}
	}
	return file, p.errors
}

// Errors returns parse errors.
func (p *Parser) Errors() []error { return p.errors }

// --- Token access ---

func (p *Parser) cur() token.Token {
	if p.pos >= len(p.tokens) {
		return token.Token{Type: token.EOF}
	}
	return p.tokens[p.pos]
}

func (p *Parser) peek() token.Token {
	next := p.pos + 1
	for next < len(p.tokens) && p.tokens[next].Type == token.Newline {
		next++
	}
	if next >= len(p.tokens) {
		return token.Token{Type: token.EOF}
	}
	return p.tokens[next]
}

func (p *Parser) advance() token.Token {
	t := p.cur()
	if p.pos < len(p.tokens) {
		p.pos++
	}
	return t
}

func (p *Parser) expect(typ token.Type) token.Token {
	t := p.cur()
	if t.Type != typ {
		p.errorf(t.Pos, "expected %s, got %s", typ, t.Type)
		return t
	}
	return p.advance()
}

const maxErrors = 1000

func (p *Parser) check(typ token.Type) bool {
	return p.cur().Type == typ
}

func (p *Parser) match(types ...token.Type) bool {
	for _, t := range types {
		if p.cur().Type == t {
			return true
		}
	}
	return false
}

func (p *Parser) atEnd() bool {
	return p.cur().Type == token.EOF
}

func (p *Parser) skipNewlines() {
	for p.cur().Type == token.Newline {
		p.advance()
	}
}

func (p *Parser) expectNewline() {
	if p.check(token.Newline) || p.check(token.EOF) || p.check(token.RBrace) {
		if p.check(token.Newline) {
			p.advance()
		}
		return
	}
	p.errorf(p.cur().Pos, "expected newline or '}', got %s", p.cur().Type)
}

func (p *Parser) errorf(pos token.Pos, format string, args ...interface{}) {
	if len(p.errors) >= maxErrors {
		return
	}
	p.errors = append(p.errors, fmt.Errorf("%s: %s", pos, fmt.Sprintf(format, args...)))
}

// checkContextual checks if the current token is an identifier with the given name.
// Used for contextual keywords like "test" and "where" that can also be identifiers.
func (p *Parser) checkContextual(name string) bool {
	return p.cur().Type == token.Ident && p.cur().Literal == name
}

// expectIdent expects an identifier or a contextual keyword used as an identifier.
func (p *Parser) expectIdent() token.Token {
	t := p.cur()
	if t.Type == token.Ident {
		return p.advance()
	}
	p.errorf(t.Pos, "expected identifier, got %s", t.Type)
	return t
}

// ============================================================
// Declarations
// ============================================================

func (p *Parser) parseDecl() ast.Decl {
	pub := false
	if p.check(token.Pub) {
		pub = true
		p.advance()
	}

	switch p.cur().Type {
	case token.Fn:
		return p.parseFnDecl(pub)
	case token.Struct:
		return p.parseStructDecl(pub)
	case token.Enum:
		return p.parseEnumDecl(pub)
	case token.Use:
		return p.parseUseDecl()
	case token.Impl:
		return p.parseImplDecl()
	case token.Trait:
		return p.parseTraitDecl(pub)
	case token.TypeKw:
		return p.parseTypeAlias(pub)
	case token.Const:
		// Top-level const declaration (wrapped as FnDecl with init)
		return p.parseTopLevelConst(pub)
	case token.Var:
		// Top-level var declaration (wrapped as FnDecl with init)
		return p.parseTopLevelVar(pub)
	case token.Ident:
		// Handle contextual keyword "test"
		if p.cur().Literal == "test" {
			return p.parseTestDecl()
		}
		fallthrough
	default:
		p.errorf(p.cur().Pos, "expected declaration, got %s", p.cur().Type)
		p.advance()
		return nil
	}
}

func (p *Parser) parseFnDecl(pub bool) *ast.FnDecl {
	fnPos := p.expect(token.Fn).Pos
	name := p.expect(token.Ident).Literal

	// Optional type parameters <T, U: Trait>
	typeParams := p.parseTypeParams()

	p.expect(token.LParen)
	params := p.parseParams()
	p.expect(token.RParen)

	// Optional return type
	var retType ast.TypeExpr
	if !p.check(token.LBrace) && !p.check(token.Newline) && !p.check(token.EOF) && !p.checkContextual("where") {
		retType = p.parseType()
	}

	// Optional where clauses
	var whereClauses []ast.WhereClause
	if p.checkContextual("where") {
		whereClauses = p.parseWhereClauses()
	}

	// Optional body (trait method declarations may omit body)
	var body *ast.Block
	p.skipNewlines()
	if p.check(token.LBrace) {
		body = p.parseBlock()
	}

	return &ast.FnDecl{
		Pub: pub, FnPos: fnPos, Name: name,
		TypeParams: typeParams, Params: params, RetType: retType,
		WhereClauses: whereClauses, Body: body,
	}
}

func (p *Parser) parseTypeParams() []ast.TypeParam {
	if !p.check(token.Lt) {
		return nil
	}
	p.advance() // <
	var params []ast.TypeParam
	for !p.check(token.Gt) && !p.atEnd() {
		if len(params) > 0 {
			p.expect(token.Comma)
		}
		namePos := p.cur().Pos
		name := p.expect(token.Ident).Literal
		var bounds []ast.TypeExpr
		if p.check(token.Colon) {
			p.advance()
			bounds = append(bounds, p.parseType())
			for p.check(token.Plus) {
				p.advance()
				bounds = append(bounds, p.parseType())
			}
		}
		params = append(params, ast.TypeParam{Name: name, NamePos: namePos, Bounds: bounds})
	}
	p.expect(token.Gt)
	return params
}

func (p *Parser) parseWhereClauses() []ast.WhereClause {
	var clauses []ast.WhereClause
	if !p.checkContextual("where") {
		return nil
	}
	p.advance() // consume "where"
	for {
		namePos := p.cur().Pos
		tname := p.expect(token.Ident).Literal
		p.expect(token.Colon)
		var bounds []ast.TypeExpr
		bounds = append(bounds, p.parseType())
		for p.check(token.Plus) {
			p.advance()
			bounds = append(bounds, p.parseType())
		}
		clauses = append(clauses, ast.WhereClause{TypeName: tname, NamePos: namePos, Bounds: bounds})
		if !p.check(token.Comma) {
			break
		}
		p.advance()
	}
	return clauses
}

func (p *Parser) parseParams() []ast.Param {
	var params []ast.Param
	for !p.check(token.RParen) && !p.atEnd() {
		startPos := p.pos
		if len(params) > 0 {
			p.expect(token.Comma)
		}
		namePos := p.cur().Pos

		// Handle 'self' parameter
		if p.check(token.Self) {
			p.advance()
			var selfType ast.TypeExpr
			if p.check(token.Colon) {
				p.advance()
				selfType = p.parseType()
			} else {
				selfType = &ast.NamedType{Name: "Self", NamePos: namePos}
			}
			params = append(params, ast.Param{Name: "self", NamePos: namePos, Type: selfType})
			continue
		}

		name := p.expect(token.Ident).Literal
		p.expect(token.Colon)
		typ := p.parseType()

		// Optional default value
		var def ast.Expr
		if p.check(token.Assign) {
			p.advance()
			def = p.parseExpr()
		}

		params = append(params, ast.Param{Name: name, NamePos: namePos, Type: typ, Default: def})
		// Stuck detection
		if p.pos == startPos {
			p.advance()
		}
	}
	return params
}

func (p *Parser) parseStructDecl(pub bool) *ast.StructDecl {
	structPos := p.expect(token.Struct).Pos
	name := p.expect(token.Ident).Literal
	typeParams := p.parseTypeParams()
	p.skipNewlines()
	p.expect(token.LBrace)
	p.skipNewlines()

	decl := &ast.StructDecl{Pub: pub, StructPos: structPos, Name: name, TypeParams: typeParams}

	for !p.check(token.RBrace) && !p.atEnd() {
		startPos := p.pos
		p.skipNewlines()
		if p.check(token.RBrace) {
			break
		}
		isPub := false
		if p.check(token.Pub) {
			isPub = true
			p.advance()
		}
		if p.check(token.Fn) {
			m := p.parseFnDecl(isPub)
			decl.Methods = append(decl.Methods, m)
		} else if p.check(token.Const) || p.check(token.Var) {
			// Associated constant or variable in struct — parse like top-level const/var
			if p.check(token.Const) {
				s := p.parseConstDecl()
				if cd, ok := s.(*ast.ConstDecl); ok {
					// Store as a method with init (same as top-level const)
					_ = cd
				}
			} else {
				s := p.parseVarDecl()
				_ = s
			}
		} else {
			namePos := p.cur().Pos
			fName := p.expect(token.Ident).Literal
			p.expect(token.Colon)
			fType := p.parseType()
			// Optional default value
			var def ast.Expr
			if p.check(token.Assign) {
				p.advance()
				def = p.parseExpr()
			}
			decl.Fields = append(decl.Fields, ast.Field{Name: fName, NamePos: namePos, Type: fType, Default: def})
			p.expectNewline()
		}
		// Stuck detection
		if p.pos == startPos {
			p.advance()
		}
	}

	p.expect(token.RBrace)
	return decl
}

func (p *Parser) parseEnumDecl(pub bool) *ast.EnumDecl {
	enumPos := p.expect(token.Enum).Pos
	name := p.expect(token.Ident).Literal
	typeParams := p.parseTypeParams()
	p.skipNewlines()
	p.expect(token.LBrace)
	p.skipNewlines()

	decl := &ast.EnumDecl{Pub: pub, EnumPos: enumPos, Name: name, TypeParams: typeParams}

	for !p.check(token.RBrace) && !p.atEnd() {
		startPos := p.pos
		p.skipNewlines()
		if p.check(token.RBrace) {
			break
		}
		vPos := p.cur().Pos
		vName := p.expect(token.Ident).Literal
		var types []ast.TypeExpr
		if p.check(token.LParen) {
			p.advance()
			for !p.check(token.RParen) && !p.atEnd() {
				if len(types) > 0 {
					p.expect(token.Comma)
				}
				types = append(types, p.parseType())
			}
			p.expect(token.RParen)
		}
		decl.Variants = append(decl.Variants, ast.Variant{Name: vName, NamePos: vPos, Types: types})
		// Accept optional comma between variants
		if p.check(token.Comma) {
			p.advance()
		}
		p.skipNewlines()
		// Stuck detection: if we didn't advance, skip the current token
		if p.pos == startPos {
			p.advance()
		}
	}

	p.expect(token.RBrace)
	return decl
}

func (p *Parser) parseUseDecl() *ast.UseDecl {
	usePos := p.expect(token.Use).Pos
	var path []string
	path = append(path, p.expect(token.Ident).Literal)
	for p.check(token.Dot) {
		p.advance()
		path = append(path, p.expect(token.Ident).Literal)
	}

	var names []string
	if p.check(token.LBrace) {
		p.advance()
		p.skipNewlines()
		for !p.check(token.RBrace) && !p.atEnd() {
			p.skipNewlines()
			if p.check(token.RBrace) {
				break
			}
			names = append(names, p.expectIdent().Literal)
			if p.check(token.Comma) {
				p.advance()
			}
			p.skipNewlines()
		}
		p.expect(token.RBrace)
	}

	p.expectNewline()
	return &ast.UseDecl{UsePos: usePos, Path: path, Names: names}
}

func (p *Parser) parseImplDecl() *ast.ImplDecl {
	implPos := p.expect(token.Impl).Pos
	typeParams := p.parseTypeParams()
	firstName := p.expect(token.Ident).Literal

	decl := &ast.ImplDecl{ImplPos: implPos, TypeParams: typeParams}

	// impl Trait for Type OR impl Type
	if p.check(token.For) {
		p.advance()
		decl.TraitName = firstName
		decl.TypeName = p.expect(token.Ident).Literal
	} else {
		decl.TypeName = firstName
	}

	// Optional where clauses
	if p.checkContextual("where") {
		decl.WhereClauses = p.parseWhereClauses()
	}

	p.skipNewlines()
	p.expect(token.LBrace)
	p.skipNewlines()

	for !p.check(token.RBrace) && !p.atEnd() {
		p.skipNewlines()
		if p.check(token.RBrace) {
			break
		}
		mpub := false
		if p.check(token.Pub) {
			mpub = true
			p.advance()
		}
		m := p.parseFnDecl(mpub)
		decl.Methods = append(decl.Methods, m)
	}

	p.expect(token.RBrace)
	return decl
}

func (p *Parser) parseTraitDecl(pub bool) *ast.TraitDecl {
	traitPos := p.expect(token.Trait).Pos
	name := p.expect(token.Ident).Literal
	typeParams := p.parseTypeParams()

	var whereClauses []ast.WhereClause
	if p.checkContextual("where") {
		whereClauses = p.parseWhereClauses()
	}

	p.skipNewlines()
	p.expect(token.LBrace)
	p.skipNewlines()

	var methods []*ast.FnDecl
	for !p.check(token.RBrace) && !p.atEnd() {
		p.skipNewlines()
		if p.check(token.RBrace) {
			break
		}
		methods = append(methods, p.parseFnDecl(false))
	}

	p.expect(token.RBrace)
	return &ast.TraitDecl{
		Pub: pub, TraitPos: traitPos, Name: name,
		TypeParams: typeParams, Methods: methods, WhereClauses: whereClauses,
	}
}

func (p *Parser) parseTestDecl() *ast.TestDecl {
	testPos := p.advance().Pos // consume "test" identifier
	desc := p.expect(token.String).Literal
	p.skipNewlines()
	body := p.parseBlock()
	return &ast.TestDecl{TestPos: testPos, Description: desc, Body: body}
}

func (p *Parser) parseTypeAlias(pub bool) *ast.TypeAliasDecl {
	typePos := p.expect(token.TypeKw).Pos
	name := p.expect(token.Ident).Literal
	typeParams := p.parseTypeParams()
	p.expect(token.Assign)
	aliasType := p.parseType()
	p.expectNewline()
	return &ast.TypeAliasDecl{
		Pub: pub, TypePos: typePos, Name: name,
		TypeParams: typeParams, Alias: aliasType,
	}
}

func (p *Parser) parseTopLevelConst(pub bool) *ast.ConstDecl {
	pos := p.expect(token.Const).Pos
	name := p.expectIdent().Literal
	var typ ast.TypeExpr
	if p.check(token.Colon) {
		p.advance()
		typ = p.parseType()
	}
	p.expect(token.Assign)
	val := p.parseExpr()
	p.expectNewline()
	return &ast.ConstDecl{Pub: pub, ConstPos: pos, Name: name, Type: typ, Value: val}
}

func (p *Parser) parseTopLevelVar(pub bool) *ast.VarDecl {
	pos := p.expect(token.Var).Pos
	name := p.expectIdent().Literal
	var typ ast.TypeExpr
	if p.check(token.Colon) {
		p.advance()
		typ = p.parseType()
	}
	var val ast.Expr
	if p.check(token.Assign) {
		p.advance()
		val = p.parseExpr()
	}
	p.expectNewline()
	return &ast.VarDecl{Pub: pub, VarPos: pos, Name: name, Type: typ, Value: val}
}

// ============================================================
// Types
// ============================================================

func (p *Parser) parseType() ast.TypeExpr {
	if p.check(token.Amp) {
		return p.parseRefType()
	}
	if p.check(token.LBracket) {
		return p.parseArrayOrSliceType()
	}
	if p.check(token.Fn) {
		return p.parseFuncType()
	}
	return p.parseNamedType()
}

func (p *Parser) parseRefType() ast.TypeExpr {
	refPos := p.advance().Pos // &
	mut := false
	if p.check(token.Mut) {
		mut = true
		p.advance()
	}
	if p.check(token.LBracket) {
		bracketPos := p.advance().Pos // [
		elem := p.parseType()
		p.expect(token.RBracket)
		inner := &ast.SliceType{BracketPos: bracketPos, Elem: elem}
		return &ast.RefType{RefPos: refPos, Mutable: mut, Elem: inner}
	}
	elem := p.parseType()
	return &ast.RefType{RefPos: refPos, Mutable: mut, Elem: elem}
}

func (p *Parser) parseArrayOrSliceType() ast.TypeExpr {
	bracketPos := p.advance().Pos // [
	size := p.parseExpr()
	p.expect(token.RBracket)
	elem := p.parseType()
	return &ast.ArrayType{BracketPos: bracketPos, Size: size, Elem: elem}
}

func (p *Parser) parseFuncType() ast.TypeExpr {
	fnPos := p.expect(token.Fn).Pos
	p.expect(token.LParen)
	var params []ast.TypeExpr
	for !p.check(token.RParen) && !p.atEnd() {
		if len(params) > 0 {
			p.expect(token.Comma)
		}
		params = append(params, p.parseType())
	}
	p.expect(token.RParen)
	var ret ast.TypeExpr
	if !p.check(token.Newline) && !p.check(token.EOF) && !p.check(token.Comma) &&
		!p.check(token.RParen) && !p.check(token.Gt) && !p.check(token.LBrace) {
		ret = p.parseType()
	}
	return &ast.FuncTypeExpr{FnPos: fnPos, Params: params, Ret: ret}
}

func (p *Parser) parseNamedType() ast.TypeExpr {
	namePos := p.cur().Pos
	name := p.expect(token.Ident).Literal

	if p.check(token.Lt) {
		p.advance()
		var args []ast.TypeExpr
		for !p.check(token.Gt) && !p.atEnd() {
			if len(args) > 0 {
				p.expect(token.Comma)
			}
			args = append(args, p.parseType())
		}
		p.expect(token.Gt)
		return &ast.GenericType{Name: name, NamePos: namePos, TypeArgs: args}
	}

	return &ast.NamedType{Name: name, NamePos: namePos}
}

// ============================================================
// Statements
// ============================================================

func (p *Parser) parseStmt() ast.Stmt {
	switch p.cur().Type {
	case token.Return:
		return p.parseReturnStmt()
	case token.Var:
		return p.parseVarDecl()
	case token.Const:
		return p.parseConstDecl()
	case token.For:
		return p.parseForStmt()
	case token.Break:
		pos := p.advance().Pos
		p.expectNewline()
		return &ast.BreakStmt{BreakPos: pos}
	case token.Continue:
		pos := p.advance().Pos
		p.expectNewline()
		return &ast.ContinueStmt{ContinuePos: pos}
	case token.Defer:
		return p.parseDeferStmt()
	case token.Errdefer:
		return p.parseErrdeferStmt()
	default:
		return p.parseExprOrAssignStmt()
	}
}

func (p *Parser) parseReturnStmt() ast.Stmt {
	pos := p.expect(token.Return).Pos
	var val ast.Expr
	if !p.check(token.Newline) && !p.check(token.RBrace) && !p.check(token.EOF) {
		val = p.parseExpr()
	}
	p.expectNewline()
	return &ast.ReturnStmt{ReturnPos: pos, Value: val}
}

func (p *Parser) parseVarDecl() ast.Stmt {
	pos := p.expect(token.Var).Pos
	name := p.expect(token.Ident).Literal
	var typ ast.TypeExpr
	if p.check(token.Colon) {
		p.advance()
		typ = p.parseType()
	}
	var val ast.Expr
	if p.check(token.Assign) {
		p.advance()
		val = p.parseExpr()
	}
	p.expectNewline()
	return &ast.VarDecl{VarPos: pos, Name: name, Type: typ, Value: val}
}

func (p *Parser) parseConstDecl() ast.Stmt {
	pos := p.expect(token.Const).Pos
	name := p.expect(token.Ident).Literal
	var typ ast.TypeExpr
	if p.check(token.Colon) {
		p.advance()
		typ = p.parseType()
	}
	p.expect(token.Assign)
	val := p.parseExpr()
	p.expectNewline()
	return &ast.ConstDecl{ConstPos: pos, Name: name, Type: typ, Value: val}
}

func (p *Parser) parseForStmt() ast.Stmt {
	forPos := p.expect(token.For).Pos
	stmt := &ast.ForStmt{ForPos: forPos}

	// Detect form: for <ident> in <expr> OR for <cond>
	if p.check(token.Ident) && p.peek().Type == token.In {
		name := p.advance().Literal
		namePos := p.tokens[p.pos-1].Pos
		p.expect(token.In)
		iterExpr := p.parseExpr()
		// Check if iterExpr is a range
		if re, ok := iterExpr.(*ast.RangeExpr); ok {
			stmt.Range = &ast.ForRange{
				Name: name, NamePos: namePos,
				Start: re.Start, End: re.End, Inclusive: re.Inclusive,
			}
		} else {
			stmt.Iter = &ast.ForIter{Name: name, NamePos: namePos, Expr: iterExpr}
		}
	} else {
		stmt.Cond = p.parseExpr()
	}

	p.skipNewlines()
	stmt.Body = p.parseBlock()
	return stmt
}

func (p *Parser) parseDeferStmt() ast.Stmt {
	pos := p.expect(token.Defer).Pos
	call := p.parseExpr()
	p.expectNewline()
	return &ast.DeferStmt{DeferPos: pos, Call: call}
}

func (p *Parser) parseErrdeferStmt() ast.Stmt {
	pos := p.expect(token.Errdefer).Pos
	call := p.parseExpr()
	p.expectNewline()
	return &ast.ErrdeferStmt{ErrdeferPos: pos, Call: call}
}

func (p *Parser) parseExprOrAssignStmt() ast.Stmt {
	expr := p.parseExpr()

	// Check for assignment operators (including Subset 1 additions)
	switch p.cur().Type {
	case token.Assign, token.PlusEq, token.MinusEq, token.StarEq, token.SlashEq,
		token.PercentEq, token.AmpEq, token.PipeEq, token.CaretEq,
		token.ShlEq, token.ShrEq:
		op := p.cur().Type
		opPos := p.advance().Pos
		val := p.parseExpr()
		p.expectNewline()
		return &ast.AssignStmt{Target: expr, Op: op, OpPos: opPos, Value: val}
	}

	// Self-delimiting expressions (if, match, block) don't need newline terminator
	switch expr.(type) {
	case *ast.IfExpr, *ast.MatchExpr, *ast.Block:
		if p.check(token.Newline) {
			p.advance()
		}
	default:
		p.expectNewline()
	}
	return &ast.ExprStmt{X: expr}
}

func (p *Parser) parseBlock() *ast.Block {
	lbrace := p.expect(token.LBrace).Pos
	p.skipNewlines()

	block := &ast.Block{LBrace: lbrace}
	for !p.check(token.RBrace) && !p.atEnd() {
		startPos := p.pos
		p.skipNewlines()
		if p.check(token.RBrace) {
			break
		}
		s := p.parseStmt()
		if s != nil {
			block.Stmts = append(block.Stmts, s)
		}
		// Stuck detection
		if p.pos == startPos {
			p.advance()
		}
	}

	block.RBrace = p.expect(token.RBrace).Pos
	return block
}

// ============================================================
// Expressions (Pratt parser)
// ============================================================

func (p *Parser) parseExpr() ast.Expr {
	return p.parseOr()
}

func (p *Parser) parseOr() ast.Expr {
	left := p.parseAnd()
	for p.check(token.Or) {
		opPos := p.advance().Pos
		right := p.parseAnd()
		left = &ast.BinaryExpr{Left: left, Op: token.Or, OpPos: opPos, Right: right}
	}
	return left
}

func (p *Parser) parseAnd() ast.Expr {
	left := p.parseComparison()
	for p.check(token.And) {
		opPos := p.advance().Pos
		right := p.parseComparison()
		left = &ast.BinaryExpr{Left: left, Op: token.And, OpPos: opPos, Right: right}
	}
	return left
}

func (p *Parser) parseComparison() ast.Expr {
	left := p.parseBitOr()
	if p.match(token.Eq, token.NotEq, token.Lt, token.Gt, token.LtEq, token.GtEq) {
		op := p.cur().Type
		opPos := p.advance().Pos
		right := p.parseBitOr()
		left = &ast.BinaryExpr{Left: left, Op: op, OpPos: opPos, Right: right}
	}
	return left
}

func (p *Parser) parseBitOr() ast.Expr {
	left := p.parseBitXor()
	for p.check(token.Pipe) {
		opPos := p.advance().Pos
		right := p.parseBitXor()
		left = &ast.BinaryExpr{Left: left, Op: token.Pipe, OpPos: opPos, Right: right}
	}
	return left
}

func (p *Parser) parseBitXor() ast.Expr {
	left := p.parseBitAnd()
	for p.check(token.Caret) {
		opPos := p.advance().Pos
		right := p.parseBitAnd()
		left = &ast.BinaryExpr{Left: left, Op: token.Caret, OpPos: opPos, Right: right}
	}
	return left
}

func (p *Parser) parseBitAnd() ast.Expr {
	left := p.parseShift()
	for p.check(token.Amp) {
		opPos := p.advance().Pos
		right := p.parseShift()
		left = &ast.BinaryExpr{Left: left, Op: token.Amp, OpPos: opPos, Right: right}
	}
	return left
}

func (p *Parser) parseShift() ast.Expr {
	left := p.parseRange()
	for p.match(token.Shl, token.Shr) {
		op := p.cur().Type
		opPos := p.advance().Pos
		right := p.parseRange()
		left = &ast.BinaryExpr{Left: left, Op: op, OpPos: opPos, Right: right}
	}
	return left
}

func (p *Parser) parseRange() ast.Expr {
	left := p.parseAddSub()
	if p.match(token.DotDot, token.DotDotEq) {
		inclusive := p.cur().Type == token.DotDotEq
		dotPos := p.advance().Pos
		right := p.parseAddSub()
		return &ast.RangeExpr{Start: left, DotDotPos: dotPos, Inclusive: inclusive, End: right}
	}
	return left
}

func (p *Parser) parseAddSub() ast.Expr {
	left := p.parseMulDiv()
	for p.match(token.Plus, token.Minus, token.PlusPercent, token.MinusPercent,
		token.PlusPipe, token.MinusPipe) {
		op := p.cur().Type
		opPos := p.advance().Pos
		right := p.parseMulDiv()
		left = &ast.BinaryExpr{Left: left, Op: op, OpPos: opPos, Right: right}
	}
	return left
}

func (p *Parser) parseMulDiv() ast.Expr {
	left := p.parseUnary()
	for p.match(token.Star, token.Slash, token.Percent, token.StarPercent, token.StarPipe) {
		op := p.cur().Type
		opPos := p.advance().Pos
		right := p.parseUnary()
		left = &ast.BinaryExpr{Left: left, Op: op, OpPos: opPos, Right: right}
	}
	return left
}

func (p *Parser) parseUnary() ast.Expr {
	if p.check(token.Minus) {
		opPos := p.advance().Pos
		x := p.parseUnary()
		return &ast.UnaryExpr{Op: token.Minus, OpPos: opPos, X: x}
	}
	if p.check(token.Not) {
		opPos := p.advance().Pos
		x := p.parseUnary()
		return &ast.UnaryExpr{Op: token.Not, OpPos: opPos, X: x}
	}
	if p.check(token.Tilde) {
		opPos := p.advance().Pos
		x := p.parseUnary()
		return &ast.UnaryExpr{Op: token.Tilde, OpPos: opPos, X: x}
	}
	if p.check(token.Amp) {
		opPos := p.advance().Pos
		if p.check(token.Mut) {
			p.advance()
		}
		x := p.parseUnary()
		return &ast.UnaryExpr{Op: token.Amp, OpPos: opPos, X: x}
	}
	if p.check(token.Star) {
		opPos := p.advance().Pos
		x := p.parseUnary()
		return &ast.UnaryExpr{Op: token.Star, OpPos: opPos, X: x}
	}
	return p.parsePostfix()
}

func (p *Parser) parsePostfix() ast.Expr {
	expr := p.parsePrimary()

	for {
		switch {
		case p.check(token.Dot):
			dot := p.advance().Pos
			field := p.expectIdent().Literal
			expr = &ast.FieldExpr{X: expr, Field: field, Dot: dot}

		case p.check(token.Lt):
			// Possible generic args: Expr<Types>.method(...)
			// Only try if the expression is an identifier that looks like a type
			if ident, ok := expr.(*ast.Ident); ok && len(ident.Name) > 0 && ident.Name[0] >= 'A' && ident.Name[0] <= 'Z' {
				saved := p.pos
				typeArgs := p.tryParseGenericArgs()
				if typeArgs != nil {
					// Check for struct literal: Type<Args>{ field: value }
					if p.check(token.LBrace) && p.isStructLiteral() {
						return p.parseStructLiteral(ident.Name, ident.NamePos)
					}
					expr = &ast.CallExpr{Func: expr, TypeArgs: typeArgs}
					continue
				}
				p.pos = saved
			}
			return expr

		case p.check(token.LParen):
			lp := p.advance().Pos
			var args []ast.Expr
			for !p.check(token.RParen) && !p.atEnd() {
				if len(args) > 0 {
					p.expect(token.Comma)
				}
				args = append(args, p.parseExpr())
			}
			rp := p.expect(token.RParen).Pos
			expr = &ast.CallExpr{Func: expr, LParen: lp, Args: args, RParen: rp}

		case p.check(token.LBracket):
			lb := p.advance().Pos
			idx := p.parseExpr()
			rb := p.expect(token.RBracket).Pos
			expr = &ast.IndexExpr{X: expr, LBracket: lb, Index: idx, RBracket: rb}

		case p.check(token.Question2):
			qPos := p.advance().Pos
			// Check if followed by value (fallback) or nothing (propagate)
			if p.check(token.Newline) || p.check(token.RBrace) || p.check(token.RParen) || p.check(token.EOF) {
				expr = &ast.PropagateExpr{X: expr, QuesPos: qPos}
			} else if p.check(token.LBrace) {
				// ?? { block fallback }
				blk := p.parseBlock()
				expr = &ast.FallbackExpr{X: expr, OpPos: qPos, Default: blk}
			} else {
				def := p.parseExpr()
				expr = &ast.FallbackExpr{X: expr, OpPos: qPos, Default: def}
			}

		default:
			return expr
		}
	}
}

func (p *Parser) parsePrimary() ast.Expr {
	switch p.cur().Type {
	case token.Int:
		t := p.advance()
		return &ast.IntLit{Value: t.Literal, ValuePos: t.Pos}

	case token.Float:
		t := p.advance()
		return &ast.FloatLit{Value: t.Literal, ValuePos: t.Pos}

	case token.String:
		t := p.advance()
		return &ast.StringLit{Value: t.Literal, ValuePos: t.Pos}

	case token.RawString:
		t := p.advance()
		return &ast.StringLit{Value: t.Literal, ValuePos: t.Pos, Raw: true}

	case token.MultiLineString:
		t := p.advance()
		return &ast.StringLit{Value: t.Literal, ValuePos: t.Pos, MultiLine: true}

	case token.MultiLineRawString:
		t := p.advance()
		return &ast.StringLit{Value: t.Literal, ValuePos: t.Pos, Raw: true, MultiLine: true}

	case token.True:
		t := p.advance()
		return &ast.BoolLit{Value: true, ValuePos: t.Pos}

	case token.False:
		t := p.advance()
		return &ast.BoolLit{Value: false, ValuePos: t.Pos}

	case token.Undefined:
		t := p.advance()
		return &ast.Ident{Name: "undefined", NamePos: t.Pos}

	case token.Self:
		t := p.advance()
		return &ast.Ident{Name: "self", NamePos: t.Pos}

	case token.Ident:
		t := p.advance()
		// Check for struct literal: Ident { ... }
		if p.check(token.LBrace) && p.isStructLiteral() {
			return p.parseStructLiteral(t.Literal, t.Pos)
		}
		return &ast.Ident{Name: t.Literal, NamePos: t.Pos}

	case token.LParen:
		p.advance()
		expr := p.parseExpr()
		p.expect(token.RParen)
		return expr

	case token.LBracket:
		return p.parseArrayLiteral()

	case token.If:
		return p.parseIfExpr()

	case token.Match:
		return p.parseMatchExpr()

	case token.Pipe:
		return p.parseClosure()

	case token.DotDotDot:
		pos := p.advance().Pos
		x := p.parseExpr()
		return &ast.SpreadExpr{DotDotDotPos: pos, X: x}

	default:
		p.errorf(p.cur().Pos, "expected expression, got %s", p.cur().Type)
		p.advance()
		return &ast.Ident{Name: "<error>", NamePos: p.cur().Pos}
	}
}

// isStructLiteral uses a heuristic: if the next non-newline token
// after { is Ident followed by :, it's a struct literal.
func (p *Parser) isStructLiteral() bool {
	saved := p.pos
	p.advance() // skip {
	p.skipNewlines()
	result := false
	if p.check(token.Ident) {
		p.advance()
		if p.check(token.Colon) {
			result = true
		}
	}
	if p.check(token.RBrace) {
		result = true
	}
	if p.check(token.DotDotDot) {
		result = true
	}
	p.pos = saved
	return result
}

func (p *Parser) parseStructLiteral(name string, namePos token.Pos) ast.Expr {
	lb := p.expect(token.LBrace).Pos
	p.skipNewlines()

	var fields []ast.FieldInit
	var spread ast.Expr
	for !p.check(token.RBrace) && !p.atEnd() {
		p.skipNewlines()
		if p.check(token.RBrace) {
			break
		}
		// Spread: ...expr
		if p.check(token.DotDotDot) {
			p.advance()
			spread = p.parseExpr()
			if p.check(token.Comma) {
				p.advance()
			}
			p.skipNewlines()
			continue
		}
		fPos := p.cur().Pos
		fName := p.expect(token.Ident).Literal
		p.expect(token.Colon)
		fVal := p.parseExpr()
		fields = append(fields, ast.FieldInit{Name: fName, NamePos: fPos, Value: fVal})
		if !p.check(token.RBrace) {
			if p.check(token.Comma) {
				p.advance()
			}
			p.skipNewlines()
		}
	}

	rb := p.expect(token.RBrace).Pos
	return &ast.StructLiteral{
		TypeName: name, TypePos: namePos,
		LBrace: lb, Fields: fields, Spread: spread, RBrace: rb,
	}
}

func (p *Parser) parseArrayLiteral() ast.Expr {
	lb := p.expect(token.LBracket).Pos
	var elems []ast.Expr
	for !p.check(token.RBracket) && !p.atEnd() {
		if len(elems) > 0 {
			p.expect(token.Comma)
		}
		elems = append(elems, p.parseExpr())
	}
	rb := p.expect(token.RBracket).Pos
	return &ast.ArrayLiteral{LBracket: lb, Elems: elems, RBracket: rb}
}

func (p *Parser) parseIfExpr() ast.Expr {
	ifPos := p.expect(token.If).Pos
	cond := p.parseExpr()
	p.skipNewlines()
	then := p.parseBlock()

	var elseNode ast.Node
	p.skipNewlines()
	if p.check(token.Else) {
		p.advance()
		p.skipNewlines()
		if p.check(token.If) {
			elseNode = p.parseIfExpr().(*ast.IfExpr)
		} else {
			elseNode = p.parseBlock()
		}
	}

	return &ast.IfExpr{IfPos: ifPos, Cond: cond, Then: then, Else: elseNode}
}

func (p *Parser) parseMatchExpr() ast.Expr {
	matchPos := p.expect(token.Match).Pos
	subject := p.parseExpr()
	p.skipNewlines()
	p.expect(token.LBrace)
	p.skipNewlines()

	var arms []ast.MatchArm
	for !p.check(token.RBrace) && !p.atEnd() {
		p.skipNewlines()
		if p.check(token.RBrace) {
			break
		}
		pattern := p.parseExpr()
		arrowPos := p.expect(token.FatArrow).Pos
		var body ast.Node
		if p.check(token.LBrace) {
			body = p.parseBlock()
		} else if p.check(token.Return) {
			// return statement in match arm
			retPos := p.advance().Pos
			var val ast.Expr
			if !p.check(token.Newline) && !p.check(token.RBrace) && !p.check(token.EOF) {
				val = p.parseExpr()
			}
			body = &ast.ReturnStmt{ReturnPos: retPos, Value: val}
		} else {
			expr := p.parseExpr()
			// Check for assignment in match arm body
			switch p.cur().Type {
			case token.Assign, token.PlusEq, token.MinusEq, token.StarEq, token.SlashEq,
				token.PercentEq, token.AmpEq, token.PipeEq, token.CaretEq,
				token.ShlEq, token.ShrEq:
				op := p.cur().Type
				opPos := p.advance().Pos
				val := p.parseExpr()
				body = &ast.AssignStmt{Target: expr, Op: op, OpPos: opPos, Value: val}
			default:
				body = expr
			}
		}
		arms = append(arms, ast.MatchArm{Pattern: pattern, ArrowPos: arrowPos, Body: body})
		p.expectNewline()
	}

	p.expect(token.RBrace)
	return &ast.MatchExpr{MatchPos: matchPos, Subject: subject, Arms: arms}
}

func (p *Parser) parseClosure() ast.Expr {
	pipePos := p.expect(token.Pipe).Pos
	var params []ast.ClosureParam
	for !p.check(token.Pipe) && !p.atEnd() {
		if len(params) > 0 {
			p.expect(token.Comma)
		}
		namePos := p.cur().Pos
		name := p.expect(token.Ident).Literal
		var typ ast.TypeExpr
		if p.check(token.Colon) {
			p.advance()
			typ = p.parseType()
		}
		params = append(params, ast.ClosureParam{Name: name, NamePos: namePos, Type: typ})
	}
	p.expect(token.Pipe)

	body := p.parseExpr()
	return &ast.ClosureExpr{PipePos: pipePos, Params: params, Body: body}
}

// tryParseGenericArgs tries to parse <Type, Type, ...>.
// Returns the type args on success, nil on failure (restoring position).
func (p *Parser) tryParseGenericArgs() []ast.TypeExpr {
	if !p.check(token.Lt) {
		return nil
	}
	saved := p.pos
	savedErrors := len(p.errors)
	p.advance() // skip <

	var args []ast.TypeExpr
	for !p.check(token.Gt) && !p.atEnd() {
		if len(args) > 0 {
			if !p.check(token.Comma) {
				// Not a valid generic arg list
				p.pos = saved
				p.errors = p.errors[:savedErrors]
				return nil
			}
			p.advance()
		}
		args = append(args, p.parseType())
	}
	if !p.check(token.Gt) {
		p.pos = saved
		p.errors = p.errors[:savedErrors]
		return nil
	}
	p.advance() // skip >
	// Discard any errors that were generated during the trial parse
	p.errors = p.errors[:savedErrors]
	return args
}
