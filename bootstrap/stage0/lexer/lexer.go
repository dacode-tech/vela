package lexer

import (
	"unicode/utf8"

	"github.com/vela-lang/vela/bootstrap/stage0/token"
)

// Lexer tokenizes Vela source code.
type Lexer struct {
	source   string
	filename string
	pos      int
	readPos  int
	ch       rune
	line     int
	col      int
	prevEnds bool // previous token can end a statement
}

// New creates a new Lexer for the given source.
func New(source, filename string) *Lexer {
	l := &Lexer{
		source:   source,
		filename: filename,
		line:     1,
		col:      0,
	}
	l.advance()
	return l
}

func (l *Lexer) advance() {
	if l.readPos >= len(l.source) {
		l.ch = -1
		l.pos = len(l.source)
		l.col++
		return
	}
	r, size := utf8.DecodeRuneInString(l.source[l.readPos:])
	l.pos = l.readPos
	l.readPos += size
	l.col++
	l.ch = r
}

func (l *Lexer) peek() rune {
	if l.readPos >= len(l.source) {
		return -1
	}
	r, _ := utf8.DecodeRuneInString(l.source[l.readPos:])
	return r
}

func (l *Lexer) peek2() rune {
	if l.readPos >= len(l.source) {
		return -1
	}
	_, size := utf8.DecodeRuneInString(l.source[l.readPos:])
	p2 := l.readPos + size
	if p2 >= len(l.source) {
		return -1
	}
	r, _ := utf8.DecodeRuneInString(l.source[p2:])
	return r
}

func (l *Lexer) curPos() token.Pos {
	return token.Pos{File: l.filename, Line: l.line, Col: l.col, Offset: l.pos}
}

func (l *Lexer) tok(typ token.Type, lit string, pos token.Pos) token.Token {
	return token.Token{Type: typ, Literal: lit, Pos: pos}
}

// Tokenize returns all tokens including EOF.
func (l *Lexer) Tokenize() ([]token.Token, []error) {
	var tokens []token.Token
	var errs []error
	for {
		t, err := l.NextToken()
		if err != nil {
			errs = append(errs, err)
		}
		tokens = append(tokens, t)
		if t.Type == token.EOF {
			break
		}
	}
	return tokens, errs
}

// NextToken scans the next token from source.
func (l *Lexer) NextToken() (token.Token, error) {
	l.skipSpaceAndComments()
	pos := l.curPos()

	if l.ch == '\n' {
		if l.prevEnds {
			l.prevEnds = false
			l.consumeNewline()
			return l.tok(token.Newline, "\n", pos), nil
		}
		l.consumeNewline()
		return l.NextToken()
	}

	if l.ch == -1 {
		if l.prevEnds {
			l.prevEnds = false
			return l.tok(token.Newline, "", pos), nil
		}
		return l.tok(token.EOF, "", pos), nil
	}

	var t token.Token
	var err error

	switch {
	case l.ch == '(':
		t = l.tok(token.LParen, "(", pos)
		l.advance()
	case l.ch == ')':
		t = l.tok(token.RParen, ")", pos)
		l.advance()
	case l.ch == '{':
		t = l.tok(token.LBrace, "{", pos)
		l.advance()
	case l.ch == '}':
		t = l.tok(token.RBrace, "}", pos)
		l.advance()
	case l.ch == '[':
		t = l.tok(token.LBracket, "[", pos)
		l.advance()
	case l.ch == ']':
		t = l.tok(token.RBracket, "]", pos)
		l.advance()
	case l.ch == ',':
		t = l.tok(token.Comma, ",", pos)
		l.advance()
	case l.ch == ':':
		t = l.tok(token.Colon, ":", pos)
		l.advance()
	case l.ch == ';':
		t = l.tok(token.Semicolon, ";", pos)
		l.advance()
	case l.ch == '~':
		t = l.tok(token.Tilde, "~", pos)
		l.advance()

	case l.ch == '%':
		if l.peek() == '=' {
			l.advance()
			t = l.tok(token.PercentEq, "%=", pos)
			l.advance()
		} else {
			t = l.tok(token.Percent, "%", pos)
			l.advance()
		}

	case l.ch == '^':
		if l.peek() == '=' {
			l.advance()
			t = l.tok(token.CaretEq, "^=", pos)
			l.advance()
		} else {
			t = l.tok(token.Caret, "^", pos)
			l.advance()
		}

	case l.ch == '&':
		if l.peek() == '=' {
			l.advance()
			t = l.tok(token.AmpEq, "&=", pos)
			l.advance()
		} else {
			t = l.tok(token.Amp, "&", pos)
			l.advance()
		}

	case l.ch == '|':
		if l.peek() == '=' {
			l.advance()
			t = l.tok(token.PipeEq, "|=", pos)
			l.advance()
		} else {
			t = l.tok(token.Pipe, "|", pos)
			l.advance()
		}

	case l.ch == '.':
		if l.peek() == '.' {
			l.advance()
			if l.peek() == '=' {
				l.advance()
				t = l.tok(token.DotDotEq, "..=", pos)
				l.advance()
			} else if l.peek() == '.' {
				l.advance()
				t = l.tok(token.DotDotDot, "...", pos)
				l.advance()
			} else {
				t = l.tok(token.DotDot, "..", pos)
				l.advance()
			}
		} else {
			t = l.tok(token.Dot, ".", pos)
			l.advance()
		}

	case l.ch == '=':
		if l.peek() == '=' {
			l.advance()
			t = l.tok(token.Eq, "==", pos)
			l.advance()
		} else if l.peek() == '>' {
			l.advance()
			t = l.tok(token.FatArrow, "=>", pos)
			l.advance()
		} else {
			t = l.tok(token.Assign, "=", pos)
			l.advance()
		}

	case l.ch == '!':
		if l.peek() == '=' {
			l.advance()
			t = l.tok(token.NotEq, "!=", pos)
			l.advance()
		} else {
			t = l.tok(token.Illegal, "!", pos)
			err = l.errf(pos, "unexpected character '!'")
			l.advance()
		}

	case l.ch == '<':
		if l.peek() == '=' {
			l.advance()
			t = l.tok(token.LtEq, "<=", pos)
			l.advance()
		} else if l.peek() == '<' {
			l.advance()
			if l.peek() == '=' {
				l.advance()
				t = l.tok(token.ShlEq, "<<=", pos)
				l.advance()
			} else {
				t = l.tok(token.Shl, "<<", pos)
				l.advance()
			}
		} else {
			t = l.tok(token.Lt, "<", pos)
			l.advance()
		}

	case l.ch == '>':
		if l.peek() == '=' {
			l.advance()
			t = l.tok(token.GtEq, ">=", pos)
			l.advance()
		} else if l.peek() == '>' {
			l.advance()
			if l.peek() == '=' {
				l.advance()
				t = l.tok(token.ShrEq, ">>=", pos)
				l.advance()
			} else {
				t = l.tok(token.Shr, ">>", pos)
				l.advance()
			}
		} else {
			t = l.tok(token.Gt, ">", pos)
			l.advance()
		}

	case l.ch == '+':
		if l.peek() == '=' {
			l.advance()
			t = l.tok(token.PlusEq, "+=", pos)
			l.advance()
		} else if l.peek() == '%' {
			l.advance()
			t = l.tok(token.PlusPercent, "+%", pos)
			l.advance()
		} else if l.peek() == '|' {
			l.advance()
			t = l.tok(token.PlusPipe, "+|", pos)
			l.advance()
		} else {
			t = l.tok(token.Plus, "+", pos)
			l.advance()
		}

	case l.ch == '-':
		if l.peek() == '>' {
			l.advance()
			t = l.tok(token.Arrow, "->", pos)
			l.advance()
		} else if l.peek() == '=' {
			l.advance()
			t = l.tok(token.MinusEq, "-=", pos)
			l.advance()
		} else if l.peek() == '%' {
			l.advance()
			t = l.tok(token.MinusPercent, "-%", pos)
			l.advance()
		} else if l.peek() == '|' {
			l.advance()
			t = l.tok(token.MinusPipe, "-|", pos)
			l.advance()
		} else {
			t = l.tok(token.Minus, "-", pos)
			l.advance()
		}

	case l.ch == '*':
		if l.peek() == '=' {
			l.advance()
			t = l.tok(token.StarEq, "*=", pos)
			l.advance()
		} else if l.peek() == '%' {
			l.advance()
			t = l.tok(token.StarPercent, "*%", pos)
			l.advance()
		} else if l.peek() == '|' {
			l.advance()
			t = l.tok(token.StarPipe, "*|", pos)
			l.advance()
		} else {
			t = l.tok(token.Star, "*", pos)
			l.advance()
		}

	case l.ch == '/':
		if l.peek() == '=' {
			l.advance()
			t = l.tok(token.SlashEq, "/=", pos)
			l.advance()
		} else {
			t = l.tok(token.Slash, "/", pos)
			l.advance()
		}

	case l.ch == '?':
		if l.peek() == '?' {
			l.advance()
			t = l.tok(token.Question2, "??", pos)
			l.advance()
		} else {
			t = l.tok(token.Illegal, "?", pos)
			err = l.errf(pos, "unexpected '?'; did you mean '??'?")
			l.advance()
		}

	case l.ch == '"':
		if l.peek() == '"' && l.peek2() == '"' {
			t, err = l.scanMultiLineString(pos)
		} else {
			t, err = l.scanString(pos)
		}

	case l.ch == 'r' && l.peek() == '"':
		if l.peek2() == '"' {
			// Could be r"""...""" — need more lookahead
			l.advance() // skip 'r'
			if l.peek() == '"' && l.peek2() == '"' {
				t, err = l.scanMultiLineRawString(pos)
			} else {
				t, err = l.scanRawString(pos)
			}
		} else {
			l.advance() // skip 'r'
			t, err = l.scanRawString(pos)
		}

	case isDigit(l.ch):
		t, err = l.scanNumber(pos)

	case isIdentStart(l.ch):
		t = l.scanIdent(pos)

	default:
		t = l.tok(token.Illegal, string(l.ch), pos)
		err = l.errf(pos, "unexpected character %q", l.ch)
		l.advance()
	}

	l.prevEnds = endsStmt(t.Type)
	return t, err
}

func (l *Lexer) consumeNewline() {
	l.advance()
	l.line++
	l.col = 1
}

func (l *Lexer) skipSpaceAndComments() {
	for {
		for l.ch == ' ' || l.ch == '\t' || l.ch == '\r' {
			l.advance()
		}
		// Single-line comment
		if l.ch == '/' && l.peek() == '/' {
			for l.ch != '\n' && l.ch != -1 {
				l.advance()
			}
			continue
		}
		// Multi-line nestable comment /* ... */
		if l.ch == '/' && l.peek() == '*' {
			l.advance() // /
			l.advance() // *
			depth := 1
			for depth > 0 && l.ch != -1 {
				if l.ch == '/' && l.peek() == '*' {
					l.advance()
					l.advance()
					depth++
				} else if l.ch == '*' && l.peek() == '/' {
					l.advance()
					l.advance()
					depth--
				} else if l.ch == '\n' {
					l.consumeNewline()
				} else {
					l.advance()
				}
			}
			continue
		}
		break
	}
}
