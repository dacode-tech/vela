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
