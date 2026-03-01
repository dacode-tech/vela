package lexer

import (
	"testing"

	"github.com/vela-lang/vela/bootstrap/stage0/token"
)

func lexAll(t *testing.T, input string) []token.Token {
	t.Helper()
	l := New(input, "test.vl")
	tokens, errs := l.Tokenize()
	for _, err := range errs {
		t.Errorf("lexer error: %v", err)
	}
	var result []token.Token
	for _, tok := range tokens {
		if tok.Type != token.Newline && tok.Type != token.EOF {
			result = append(result, tok)
		}
	}
	return result
}

func TestKeywords(t *testing.T) {
	input := "fn const var struct enum pub return if else match for in break continue defer use and or not true false undefined mut impl"
	expected := []token.Type{
		token.Fn, token.Const, token.Var, token.Struct, token.Enum, token.Pub,
		token.Return, token.If, token.Else, token.Match, token.For, token.In,
		token.Break, token.Continue, token.Defer, token.Use, token.And, token.Or,
		token.Not, token.True, token.False, token.Undefined, token.Mut, token.Impl,
	}
	tokens := lexAll(t, input)
	if len(tokens) != len(expected) {
		t.Fatalf("expected %d tokens, got %d", len(expected), len(tokens))
	}
	for i, exp := range expected {
		if tokens[i].Type != exp {
			t.Errorf("[%d] expected %s, got %s(%q)", i, exp, tokens[i].Type, tokens[i].Literal)
		}
	}
}

func TestIdentifiers(t *testing.T) {
	input := "foo bar _private myVar x123 PascalCase"
	tokens := lexAll(t, input)
	expected := []string{"foo", "bar", "_private", "myVar", "x123", "PascalCase"}
	if len(tokens) != len(expected) {
		t.Fatalf("expected %d tokens, got %d", len(expected), len(tokens))
	}
	for i, exp := range expected {
		if tokens[i].Type != token.Ident {
			t.Errorf("[%d] expected Ident, got %s", i, tokens[i].Type)
		}
		if tokens[i].Literal != exp {
			t.Errorf("[%d] expected %q, got %q", i, exp, tokens[i].Literal)
		}
	}
}

func TestIntegerLiterals(t *testing.T) {
	tests := []struct {
		input string
		lit   string
	}{
		{"42", "42"},
		{"0", "0"},
		{"1_000_000", "1_000_000"},
		{"0xFF", "0xFF"},
		{"0xDEAD_BEEF", "0xDEAD_BEEF"},
		{"0b1010", "0b1010"},
		{"0b1111_0000", "0b1111_0000"},
	}
	for _, tt := range tests {
		t.Run(tt.input, func(t *testing.T) {
			tokens := lexAll(t, tt.input)
			if len(tokens) != 1 {
				t.Fatalf("expected 1 token, got %d", len(tokens))
			}
			if tokens[0].Type != token.Int {
				t.Errorf("expected Int, got %s", tokens[0].Type)
			}
			if tokens[0].Literal != tt.lit {
				t.Errorf("expected %q, got %q", tt.lit, tokens[0].Literal)
			}
		})
	}
}

func TestFloatLiterals(t *testing.T) {
	tests := []struct {
		input string
		lit   string
	}{
		{"3.14", "3.14"},
		{"0.5", "0.5"},
		{"1_000.5", "1_000.5"},
		{"1e10", "1e10"},
		{"2.5e-3", "2.5e-3"},
		{"1E+5", "1E+5"},
	}
	for _, tt := range tests {
		t.Run(tt.input, func(t *testing.T) {
			tokens := lexAll(t, tt.input)
			if len(tokens) != 1 {
				t.Fatalf("expected 1 token, got %d", len(tokens))
			}
			if tokens[0].Type != token.Float {
				t.Errorf("expected Float, got %s", tokens[0].Type)
			}
			if tokens[0].Literal != tt.lit {
				t.Errorf("expected %q, got %q", tt.lit, tokens[0].Literal)
			}
		})
	}
}

func TestStringLiterals(t *testing.T) {
	tests := []struct {
		input string
		lit   string
	}{
		{`"hello"`, "hello"},
		{`"hello world"`, "hello world"},
		{`"escape\nnewline"`, `escape\nnewline`},
		{`"tab\there"`, `tab\there`},
		{`"quote\""`, `quote\"`},
		{`""`, ""},
	}
	for _, tt := range tests {
		t.Run(tt.input, func(t *testing.T) {
			tokens := lexAll(t, tt.input)
			if len(tokens) != 1 {
				t.Fatalf("expected 1 token, got %d: %v", len(tokens), tokens)
			}
			if tokens[0].Type != token.String {
				t.Errorf("expected String, got %s", tokens[0].Type)
			}
			if tokens[0].Literal != tt.lit {
				t.Errorf("expected %q, got %q", tt.lit, tokens[0].Literal)
			}
		})
	}
}

func TestRawStringLiterals(t *testing.T) {
	tests := []struct {
		input string
		lit   string
	}{
		{`r"no\escapes"`, `no\escapes`},
		{`r"plain"`, "plain"},
	}
	for _, tt := range tests {
		t.Run(tt.input, func(t *testing.T) {
			tokens := lexAll(t, tt.input)
			if len(tokens) != 1 {
				t.Fatalf("expected 1 token, got %d", len(tokens))
			}
			if tokens[0].Type != token.RawString {
				t.Errorf("expected RawString, got %s", tokens[0].Type)
			}
			if tokens[0].Literal != tt.lit {
				t.Errorf("expected %q, got %q", tt.lit, tokens[0].Literal)
			}
		})
	}
}

func TestOperators(t *testing.T) {
	tests := []struct {
		input string
		typ   token.Type
	}{
		{"=", token.Assign},
		{"==", token.Eq},
		{"!=", token.NotEq},
		{"<", token.Lt},
		{">", token.Gt},
		{"<=", token.LtEq},
		{">=", token.GtEq},
		{"+", token.Plus},
		{"-", token.Minus},
		{"*", token.Star},
		{"/", token.Slash},
		{"%", token.Percent},
		{"&", token.Amp},
		{"|", token.Pipe},
		{"^", token.Caret},
		{"~", token.Tilde},
		{"<<", token.Shl},
		{">>", token.Shr},
		{"+=", token.PlusEq},
		{"-=", token.MinusEq},
		{"*=", token.StarEq},
		{"/=", token.SlashEq},
		{"??", token.Question2},
		{"..", token.DotDot},
		{"..=", token.DotDotEq},
		{"->", token.Arrow},
		{"=>", token.FatArrow},
	}
	for _, tt := range tests {
		t.Run(tt.input, func(t *testing.T) {
			tokens := lexAll(t, tt.input)
			if len(tokens) < 1 {
				t.Fatalf("expected at least 1 token, got 0")
			}
			if tokens[0].Type != tt.typ {
				t.Errorf("expected %s, got %s(%q)", tt.typ, tokens[0].Type, tokens[0].Literal)
			}
		})
	}
}

func TestDelimiters(t *testing.T) {
	input := "( ) { } [ ] , . : ;"
	expected := []token.Type{
		token.LParen, token.RParen, token.LBrace, token.RBrace,
		token.LBracket, token.RBracket, token.Comma, token.Dot,
		token.Colon, token.Semicolon,
	}
	tokens := lexAll(t, input)
	if len(tokens) != len(expected) {
		t.Fatalf("expected %d tokens, got %d: %v", len(expected), len(tokens), tokens)
	}
	for i, exp := range expected {
		if tokens[i].Type != exp {
			t.Errorf("[%d] expected %s, got %s", i, exp, tokens[i].Type)
		}
	}
}

func TestComments(t *testing.T) {
	input := "foo // this is a comment\nbar"
	tokens := lexAll(t, input)
	if len(tokens) != 2 {
		t.Fatalf("expected 2 tokens, got %d: %v", len(tokens), tokens)
	}
	if tokens[0].Literal != "foo" {
		t.Errorf("expected foo, got %q", tokens[0].Literal)
	}
	if tokens[1].Literal != "bar" {
		t.Errorf("expected bar, got %q", tokens[1].Literal)
	}
}

func TestNewlineInsertion(t *testing.T) {
	input := "foo\nbar"
	l := New(input, "test.vl")
	tokens, _ := l.Tokenize()

	expected := []token.Type{token.Ident, token.Newline, token.Ident, token.Newline, token.EOF}
	if len(tokens) != len(expected) {
		t.Fatalf("expected %d tokens, got %d: %v", len(expected), len(tokens), tokens)
	}
	for i, exp := range expected {
		if tokens[i].Type != exp {
			t.Errorf("[%d] expected %s, got %s", i, exp, tokens[i].Type)
		}
	}
}

func TestNewlineNotInsertedAfterOp(t *testing.T) {
	// Input: "a +\nb" — the newline is after +, not after a.
	// + does not end a statement, so the newline is skipped.
	input := "a +\nb"
	l := New(input, "test.vl")
	tokens, _ := l.Tokenize()

	// Ident(a), Plus(+), Ident(b), Newline(synthetic), EOF
	expected := []token.Type{token.Ident, token.Plus, token.Ident, token.Newline, token.EOF}
	if len(tokens) != len(expected) {
		t.Fatalf("expected %d tokens, got %d: %v", len(expected), len(tokens), tokens)
	}
	for i, exp := range expected {
		if tokens[i].Type != exp {
			t.Errorf("[%d] expected %s, got %s(%q)", i, exp, tokens[i].Type, tokens[i].Literal)
		}
	}
}

func TestPositionTracking(t *testing.T) {
	input := "foo\nbar baz"
	tokens := lexAll(t, input)

	var foo, bar, baz token.Token
	for _, tok := range tokens {
		switch tok.Literal {
		case "foo":
			foo = tok
		case "bar":
			bar = tok
		case "baz":
			baz = tok
		}
	}

	if foo.Pos.Line != 1 || foo.Pos.Col != 1 {
		t.Errorf("foo: expected 1:1, got %d:%d", foo.Pos.Line, foo.Pos.Col)
	}
	if bar.Pos.Line != 2 || bar.Pos.Col != 1 {
		t.Errorf("bar: expected 2:1, got %d:%d", bar.Pos.Line, bar.Pos.Col)
	}
	if baz.Pos.Line != 2 || baz.Pos.Col != 5 {
		t.Errorf("baz: expected 2:5, got %d:%d", baz.Pos.Line, baz.Pos.Col)
	}
}

func TestFullFunctionLex(t *testing.T) {
	input := "fn add(a: i32, b: i32) i32 {\n    return a + b\n}"
	tokens := lexAll(t, input)

	expected := []token.Type{
		token.Fn, token.Ident, token.LParen,
		token.Ident, token.Colon, token.Ident, token.Comma,
		token.Ident, token.Colon, token.Ident, token.RParen,
		token.Ident, token.LBrace,
		token.Return, token.Ident, token.Plus, token.Ident,
		token.RBrace,
	}

	if len(tokens) != len(expected) {
		t.Fatalf("expected %d tokens, got %d", len(expected), len(tokens))
	}
	for i, exp := range expected {
		if tokens[i].Type != exp {
			t.Errorf("[%d] expected %s, got %s(%q)", i, exp, tokens[i].Type, tokens[i].Literal)
		}
	}
}

func TestStructLex(t *testing.T) {
	input := "pub struct Token {\n    kind: TokenKind\n    lexeme: string\n    line: u32\n}"
	tokens := lexAll(t, input)

	expected := []token.Type{
		token.Pub, token.Struct, token.Ident, token.LBrace,
		token.Ident, token.Colon, token.Ident,
		token.Ident, token.Colon, token.Ident,
		token.Ident, token.Colon, token.Ident,
		token.RBrace,
	}

	if len(tokens) != len(expected) {
		t.Fatalf("expected %d tokens, got %d", len(expected), len(tokens))
	}
	for i, exp := range expected {
		if tokens[i].Type != exp {
			t.Errorf("[%d] expected %s, got %s(%q)", i, exp, tokens[i].Type, tokens[i].Literal)
		}
	}
}

func TestErrorPropagation(t *testing.T) {
	input := "const file = fs.read_file(path)??"
	tokens := lexAll(t, input)

	expected := []token.Type{
		token.Const, token.Ident, token.Assign,
		token.Ident, token.Dot, token.Ident, token.LParen, token.Ident, token.RParen,
		token.Question2,
	}

	if len(tokens) != len(expected) {
		t.Fatalf("expected %d tokens, got %d", len(expected), len(tokens))
	}
	for i, exp := range expected {
		if tokens[i].Type != exp {
			t.Errorf("[%d] expected %s, got %s(%q)", i, exp, tokens[i].Type, tokens[i].Literal)
		}
	}
}

func TestUnterminatedString(t *testing.T) {
	l := New(`"unterminated`, "test.vl")
	_, errs := l.Tokenize()
	if len(errs) == 0 {
		t.Error("expected error for unterminated string")
	}
}

func TestEmptyInput(t *testing.T) {
	l := New("", "test.vl")
	tokens, errs := l.Tokenize()
	if len(errs) != 0 {
		t.Errorf("unexpected errors: %v", errs)
	}
	if len(tokens) != 1 || tokens[0].Type != token.EOF {
		t.Errorf("expected only EOF, got %v", tokens)
	}
}

func TestMatchExpression(t *testing.T) {
	input := "match kind {\n    TokenKind.EOF => break\n}"
	tokens := lexAll(t, input)
	if tokens[0].Type != token.Match {
		t.Errorf("expected Match, got %s", tokens[0].Type)
	}
	// Find =>
	found := false
	for _, tok := range tokens {
		if tok.Type == token.FatArrow {
			found = true
			break
		}
	}
	if !found {
		t.Error("expected => (FatArrow) in match expression")
	}
}

func TestEnumDecl(t *testing.T) {
	input := "pub enum TokenKind {\n    LeftParen\n    RightParen\n    Keyword(string)\n    EOF\n}"
	tokens := lexAll(t, input)
	if tokens[0].Type != token.Pub {
		t.Errorf("expected Pub, got %s", tokens[0].Type)
	}
	if tokens[1].Type != token.Enum {
		t.Errorf("expected Enum, got %s", tokens[1].Type)
	}
}

func TestRangeOperator(t *testing.T) {
	input := "0..10"
	tokens := lexAll(t, input)
	if len(tokens) != 3 {
		t.Fatalf("expected 3 tokens, got %d: %v", len(tokens), tokens)
	}
	if tokens[0].Type != token.Int || tokens[0].Literal != "0" {
		t.Errorf("[0] expected Int(0), got %s(%q)", tokens[0].Type, tokens[0].Literal)
	}
	if tokens[1].Type != token.DotDot {
		t.Errorf("[1] expected .., got %s", tokens[1].Type)
	}
	if tokens[2].Type != token.Int || tokens[2].Literal != "10" {
		t.Errorf("[2] expected Int(10), got %s(%q)", tokens[2].Type, tokens[2].Literal)
	}
}
