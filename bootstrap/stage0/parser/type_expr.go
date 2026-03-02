package parser

import (
	"github.com/vela-lang/vela/bootstrap/stage0/ast"
	"github.com/vela-lang/vela/bootstrap/stage0/token"
)

// ============================================================
// Type Expression Parsing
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
