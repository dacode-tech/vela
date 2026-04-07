package parser

import (
	"github.com/vela-lang/vela/bootstrap/stage0/ast"
	"github.com/vela-lang/vela/bootstrap/stage0/token"
)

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
	// Save position before skipping newlines — if there's no 'else',
	// the newlines act as statement boundaries and must not be consumed.
	// Without this, `if cond { ... }\n*(ptr) = val` parses the `*` as
	// binary multiplication of the if-expression result.
	savedPos := p.pos
	p.skipNewlines()
	if p.check(token.Else) {
		p.advance()
		p.skipNewlines()
		if p.check(token.If) {
			elseNode = p.parseIfExpr().(*ast.IfExpr)
		} else {
			elseNode = p.parseBlock()
		}
	} else {
		p.pos = savedPos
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
