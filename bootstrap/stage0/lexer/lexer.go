package lexer

import (
	"fmt"
	"unicode"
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

func (l *Lexer) scanIdent(startPos token.Pos) token.Token {
	start := l.pos
	for isIdentCont(l.ch) {
		l.advance()
	}
	lit := l.source[start:l.pos]
	return l.tok(token.LookupIdent(lit), lit, startPos)
}

func (l *Lexer) scanNumber(startPos token.Pos) (token.Token, error) {
	start := l.pos
	isFloat := false

	if l.ch == '0' {
		next := l.peek()
		if next == 'x' || next == 'X' {
			l.advance()
			l.advance()
			if !isHexDigit(l.ch) {
				return l.tok(token.Illegal, l.source[start:l.pos], startPos),
					l.errf(startPos, "expected hex digit after '0x'")
			}
			for isHexDigit(l.ch) || l.ch == '_' {
				l.advance()
			}
			return l.tok(token.Int, l.source[start:l.pos], startPos), nil
		}
		if next == 'b' || next == 'B' {
			l.advance()
			l.advance()
			if l.ch != '0' && l.ch != '1' {
				return l.tok(token.Illegal, l.source[start:l.pos], startPos),
					l.errf(startPos, "expected binary digit after '0b'")
			}
			for l.ch == '0' || l.ch == '1' || l.ch == '_' {
				l.advance()
			}
			return l.tok(token.Int, l.source[start:l.pos], startPos), nil
		}
	}

	for isDigit(l.ch) || l.ch == '_' {
		l.advance()
	}

	if l.ch == '.' && l.peek() != '.' {
		isFloat = true
		l.advance()
		for isDigit(l.ch) || l.ch == '_' {
			l.advance()
		}
	}

	if l.ch == 'e' || l.ch == 'E' {
		isFloat = true
		l.advance()
		if l.ch == '+' || l.ch == '-' {
			l.advance()
		}
		if !isDigit(l.ch) {
			return l.tok(token.Illegal, l.source[start:l.pos], startPos),
				l.errf(startPos, "expected digit in exponent")
		}
		for isDigit(l.ch) || l.ch == '_' {
			l.advance()
		}
	}

	lit := l.source[start:l.pos]
	if isFloat {
		return l.tok(token.Float, lit, startPos), nil
	}
	return l.tok(token.Int, lit, startPos), nil
}

func (l *Lexer) scanString(startPos token.Pos) (token.Token, error) {
	l.advance() // opening "
	start := l.pos
	var badEsc bool

	for l.ch != '"' {
		if l.ch == -1 || l.ch == '\n' {
			return l.tok(token.Illegal, l.source[start:l.pos], startPos),
				l.errf(startPos, "unterminated string literal")
		}
		if l.ch == '\\' {
			l.advance()
			switch l.ch {
			case 'n', 't', 'r', '\\', '"', '0', '{', '}':
				// ok
			default:
				badEsc = true
			}
		}
		l.advance()
	}

	lit := l.source[start:l.pos]
	l.advance() // closing "

	if badEsc {
		return l.tok(token.String, lit, startPos),
			l.errf(startPos, "invalid escape sequence in string")
	}
	return l.tok(token.String, lit, startPos), nil
}

func (l *Lexer) scanRawString(startPos token.Pos) (token.Token, error) {
	// 'r' already consumed, we're at opening "
	l.advance() // opening "
	start := l.pos

	for l.ch != '"' {
		if l.ch == -1 || l.ch == '\n' {
			return l.tok(token.Illegal, l.source[start:l.pos], startPos),
				l.errf(startPos, "unterminated raw string literal")
		}
		l.advance()
	}

	lit := l.source[start:l.pos]
	l.advance() // closing "
	return l.tok(token.RawString, lit, startPos), nil
}

func (l *Lexer) scanMultiLineString(startPos token.Pos) (token.Token, error) {
	l.advance() // "
	l.advance() // "
	l.advance() // "
	start := l.pos

	for {
		if l.ch == -1 {
			return l.tok(token.Illegal, l.source[start:l.pos], startPos),
				l.errf(startPos, "unterminated multi-line string literal")
		}
		if l.ch == '"' && l.peek() == '"' && l.peek2() == '"' {
			lit := l.source[start:l.pos]
			l.advance() // "
			l.advance() // "
			l.advance() // "
			return l.tok(token.MultiLineString, lit, startPos), nil
		}
		if l.ch == '\n' {
			l.line++
			l.col = 0
		}
		l.advance()
	}
}

func (l *Lexer) scanMultiLineRawString(startPos token.Pos) (token.Token, error) {
	// 'r' already consumed, we're at """
	l.advance() // "
	l.advance() // "
	l.advance() // "
	start := l.pos

	for {
		if l.ch == -1 {
			return l.tok(token.Illegal, l.source[start:l.pos], startPos),
				l.errf(startPos, "unterminated multi-line raw string literal")
		}
		if l.ch == '"' && l.peek() == '"' && l.peek2() == '"' {
			lit := l.source[start:l.pos]
			l.advance() // "
			l.advance() // "
			l.advance() // "
			return l.tok(token.MultiLineRawString, lit, startPos), nil
		}
		if l.ch == '\n' {
			l.line++
			l.col = 0
		}
		l.advance()
	}
}

func endsStmt(t token.Type) bool {
	switch t {
	case token.Ident, token.Int, token.Float, token.String, token.RawString,
		token.MultiLineString, token.MultiLineRawString,
		token.True, token.False, token.Undefined, token.Self,
		token.Return, token.Break, token.Continue,
		token.RParen, token.RBrace, token.RBracket,
		token.Question2, token.Gt:
		return true
	}
	return false
}

func isDigit(ch rune) bool { return ch >= '0' && ch <= '9' }
func isHexDigit(ch rune) bool {
	return isDigit(ch) || (ch >= 'a' && ch <= 'f') || (ch >= 'A' && ch <= 'F')
}
func isIdentStart(ch rune) bool { return ch == '_' || unicode.IsLetter(ch) }
func isIdentCont(ch rune) bool  { return ch == '_' || unicode.IsLetter(ch) || unicode.IsDigit(ch) }

func (l *Lexer) errf(pos token.Pos, format string, args ...interface{}) error {
	return fmt.Errorf("%s: %s", pos, fmt.Sprintf(format, args...))
}
