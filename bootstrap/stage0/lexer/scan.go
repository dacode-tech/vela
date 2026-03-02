package lexer

import (
	"fmt"
	"unicode"

	"github.com/vela-lang/vela/bootstrap/stage0/token"
)

// --- Scanners and helpers ---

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
