package types

import "fmt"

// Type represents a Vela type.
type Type interface {
	String() string
	typeNode()
}

// Primitive types
type PrimType struct{ Name string }
type VoidType struct{}
type RefType struct {
	Mutable bool
	Elem    Type
}
type SliceType struct{ Elem Type }
type ArrayType struct {
	Size int
	Elem Type
}
type StructType struct {
	Name   string
	Fields []FieldInfo
}
type EnumType struct {
	Name     string
	Variants []VariantInfo
}
type FuncType struct {
	Params []Type
	Ret    Type
}
type GenericInst struct {
	Name string
	Args []Type
}

type FieldInfo struct {
	Name string
	Type Type
}
type VariantInfo struct {
	Name  string
	Types []Type
}

func (t *PrimType) String() string { return t.Name }
func (t *VoidType) String() string { return "void" }
func (t *RefType) String() string {
	if t.Mutable {
		return "&mut " + t.Elem.String()
	}
	return "&" + t.Elem.String()
}
func (t *SliceType) String() string   { return "[" + t.Elem.String() + "]" }
func (t *ArrayType) String() string   { return fmt.Sprintf("[%d]%s", t.Size, t.Elem.String()) }
func (t *StructType) String() string  { return t.Name }
func (t *EnumType) String() string    { return t.Name }
func (t *FuncType) String() string    { return "fn(...)" }
func (t *GenericInst) String() string { return t.Name + "<...>" }

func (*PrimType) typeNode()    {}
func (*VoidType) typeNode()    {}
func (*RefType) typeNode()     {}
func (*SliceType) typeNode()   {}
func (*ArrayType) typeNode()   {}
func (*StructType) typeNode()  {}
func (*EnumType) typeNode()    {}
func (*FuncType) typeNode()    {}
func (*GenericInst) typeNode() {}

// Predefined types
var (
	I8      = &PrimType{"i8"}
	I16     = &PrimType{"i16"}
	I32     = &PrimType{"i32"}
	I64     = &PrimType{"i64"}
	U8      = &PrimType{"u8"}
	U16     = &PrimType{"u16"}
	U32     = &PrimType{"u32"}
	U64     = &PrimType{"u64"}
	F64     = &PrimType{"f64"}
	Bool    = &PrimType{"bool"}
	String_ = &PrimType{"string"}
	Byte    = &PrimType{"byte"}
	Usize   = &PrimType{"usize"}
	Isize   = &PrimType{"isize"}
	Void    = &VoidType{}
)

// Scope is a symbol table scope.
type Scope struct {
	Parent  *Scope
	Symbols map[string]Symbol
}

// Symbol represents a named entity with a type.
type Symbol struct {
	Name    string
	Type    Type
	Mutable bool // true for var, false for const/fn/param
}

func NewScope(parent *Scope) *Scope {
	return &Scope{Parent: parent, Symbols: make(map[string]Symbol)}
}

func (s *Scope) Define(name string, sym Symbol) {
	s.Symbols[name] = sym
}

func (s *Scope) Lookup(name string) (Symbol, bool) {
	sym, ok := s.Symbols[name]
	if ok {
		return sym, true
	}
	if s.Parent != nil {
		return s.Parent.Lookup(name)
	}
	return Symbol{}, false
}
