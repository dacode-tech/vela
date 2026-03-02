package parser

import (
	"github.com/vela-lang/vela/bootstrap/stage0/ast"
	"github.com/vela-lang/vela/bootstrap/stage0/token"
)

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
