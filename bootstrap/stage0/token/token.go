package token

import "fmt"

// Type represents the type of a lexical token.
type Type int

const (
	// Special tokens
	Illegal Type = iota
	EOF
	Newline

	// Literals
	Ident
	Int
	Float
	String
	RawString

	// Keywords
	Fn
	Const
	Var
	Struct
	Enum
	Pub
	Return
	If
	Else
	Match
	For
	In
	Break
	Continue
	Defer
	Use
	And
	Or
	Not
	True
	False
	Undefined
	Mut
	Impl

	// Keywords — Subset 1 additions
	Errdefer
	Test
	Trait
	Self
	TypeKw
	Where

	// Delimiters
	LParen
	RParen
	LBrace
	RBrace
	LBracket
	RBracket
	Comma
	Dot
	Colon
	Arrow
	FatArrow
	DotDotDot
	Semicolon

	// Operators
	Assign
	Eq
	NotEq
	Lt
	Gt
	LtEq
	GtEq
	Plus
	Minus
	Star
	Slash
	Percent
	Amp
	Pipe
	Caret
	Tilde
	Shl
	Shr
	PlusEq
	MinusEq
	StarEq
	SlashEq
	PercentEq
	AmpEq
	PipeEq
	CaretEq
	ShlEq
	ShrEq
	Question2
	DotDot
	DotDotEq

	// Wrapping/Saturating arithmetic (Subset 1 — DEC-029)
	PlusPercent
	MinusPercent
	StarPercent
	PlusPipe
	MinusPipe
	StarPipe

	// Multiline string literals
	MultiLineString
	MultiLineRawString
)

var tokenNames = map[Type]string{
	Illegal: "Illegal",
	EOF:     "EOF",
	Newline: "Newline",

	Ident:              "Ident",
	Int:                "Int",
	Float:              "Float",
	String:             "String",
	RawString:          "RawString",
	MultiLineString:    "MultiLineString",
	MultiLineRawString: "MultiLineRawString",

	Fn:        "fn",
	Const:     "const",
	Var:       "var",
	Struct:    "struct",
	Enum:      "enum",
	Pub:       "pub",
	Return:    "return",
	If:        "if",
	Else:      "else",
	Match:     "match",
	For:       "for",
	In:        "in",
	Break:     "break",
	Continue:  "continue",
	Defer:     "defer",
	Use:       "use",
	And:       "and",
	Or:        "or",
	Not:       "not",
	True:      "true",
	False:     "false",
	Undefined: "undefined",
	Mut:       "mut",
	Impl:      "impl",
	Errdefer:  "errdefer",
	Test:      "test",
	Trait:     "trait",
	Self:      "self",
	TypeKw:    "type",
	Where:     "where",

	LParen:    "(",
	RParen:    ")",
	LBrace:    "{",
	RBrace:    "}",
	LBracket:  "[",
	RBracket:  "]",
	Comma:     ",",
	Dot:       ".",
	Colon:     ":",
	Arrow:     "->",
	FatArrow:  "=>",
	DotDotDot: "...",
	Semicolon: ";",

	Assign:       "=",
	Eq:           "==",
	NotEq:        "!=",
	Lt:           "<",
	Gt:           ">",
	LtEq:         "<=",
	GtEq:         ">=",
	Plus:         "+",
	Minus:        "-",
	Star:         "*",
	Slash:        "/",
	Percent:      "%",
	Amp:          "&",
	Pipe:         "|",
	Caret:        "^",
	Tilde:        "~",
	Shl:          "<<",
	Shr:          ">>",
	PlusEq:       "+=",
	MinusEq:      "-=",
	StarEq:       "*=",
	SlashEq:      "/=",
	PercentEq:    "%=",
	AmpEq:        "&=",
	PipeEq:       "|=",
	CaretEq:      "^=",
	ShlEq:        "<<=",
	ShrEq:        ">>=",
	Question2:    "??",
	DotDot:       "..",
	DotDotEq:     "..=",
	PlusPercent:  "+%",
	MinusPercent: "-%",
	StarPercent:  "*%",
	PlusPipe:     "+|",
	MinusPipe:    "-|",
	StarPipe:     "*|",
}

// String returns the name of the token type.
func (t Type) String() string {
	if name, ok := tokenNames[t]; ok {
		return name
	}
	return fmt.Sprintf("Token(%d)", int(t))
}

// Keywords maps keyword strings to their token types.
var Keywords = map[string]Type{
	"fn":        Fn,
	"const":     Const,
	"var":       Var,
	"struct":    Struct,
	"enum":      Enum,
	"pub":       Pub,
	"return":    Return,
	"if":        If,
	"else":      Else,
	"match":     Match,
	"for":       For,
	"while":     For,
	"in":        In,
	"break":     Break,
	"continue":  Continue,
	"defer":     Defer,
	"use":       Use,
	"and":       And,
	"or":        Or,
	"not":       Not,
	"true":      True,
	"false":     False,
	"undefined": Undefined,
	"mut":       Mut,
	"impl":      Impl,
	"errdefer":  Errdefer,
	"trait":     Trait,
	"self":      Self,
	"type":      TypeKw,
}

// LookupIdent checks if an identifier is a keyword.
func LookupIdent(ident string) Type {
	if tok, ok := Keywords[ident]; ok {
		return tok
	}
	return Ident
}

// Pos represents a source position.
type Pos struct {
	File   string
	Line   int
	Col    int
	Offset int
}

// String formats the position for error messages.
func (p Pos) String() string {
	if p.File != "" {
		return fmt.Sprintf("%s:%d:%d", p.File, p.Line, p.Col)
	}
	return fmt.Sprintf("%d:%d", p.Line, p.Col)
}

// Token represents a lexical token.
type Token struct {
	Type    Type
	Literal string
	Pos     Pos
}

// String formats the token for debugging.
func (t Token) String() string {
	return fmt.Sprintf("%s(%q at %s)", t.Type, t.Literal, t.Pos)
}

// IsIdent returns true if the token is an identifier or a contextual keyword
// that can be used as an identifier in some positions.
func (t Token) IsIdent() bool {
	return t.Type == Ident
}

// IsIdentOrKeyword returns true if the token is an Ident or a keyword that is
// contextual (test, where). Used where identifiers are expected but contextual
// keywords should also be accepted.
func (t Token) IsIdentOrKeyword() bool {
	return t.Type == Ident || t.Type == Test || t.Type == Where
}
