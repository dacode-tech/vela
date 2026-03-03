package parser

import (
	"github.com/vela-lang/vela/bootstrap/stage0/ast"
	"github.com/vela-lang/vela/bootstrap/stage0/token"
)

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
		// Handle contextual keyword "foreign"
		if p.cur().Literal == "foreign" {
			return p.parseForeignDecl()
		}
		fallthrough
	default:
		p.errorf(p.cur().Pos, "expected declaration, got %s", p.cur().Type)
		p.advance()
		return nil
	}
}

func (p *Parser) parseForeignDecl() *ast.ForeignDecl {
	foreignPos := p.cur().Pos
	p.advance() // consume contextual "foreign"

	abiTok := p.cur()
	if !p.check(token.String) && !p.check(token.RawString) {
		p.errorf(p.cur().Pos, "expected ABI string after foreign")
		return &ast.ForeignDecl{ForeignPos: foreignPos}
	}
	abi := abiTok.Literal
	p.advance()

	linkName := ""
	if p.check(token.Ident) && p.cur().Literal == "link" {
		p.advance()
		p.expect(token.LParen)
		if p.check(token.String) || p.check(token.RawString) {
			linkName = p.cur().Literal
			p.advance()
		} else {
			p.errorf(p.cur().Pos, "expected string in link(...) clause")
		}
		p.expect(token.RParen)
	}

	p.skipNewlines()
	p.expect(token.LBrace)
	p.skipNewlines()

	decl := &ast.ForeignDecl{ForeignPos: foreignPos, ABI: abi, LinkName: linkName}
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

		if !p.check(token.Fn) {
			p.errorf(p.cur().Pos, "expected fn declaration inside foreign block")
			p.advance()
			continue
		}

		fd := p.parseFnDecl(isPub)
		if fd.Body != nil {
			p.errorf(fd.FnPos, "foreign function declarations cannot have bodies")
			fd.Body = nil
		}
		decl.Funcs = append(decl.Funcs, fd)

		p.skipNewlines()
		if p.pos == startPos {
			p.advance()
		}
	}

	p.expect(token.RBrace)
	p.expectNewline()
	return decl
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
