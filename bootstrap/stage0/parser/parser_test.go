package parser

import (
	"testing"

	"github.com/vela-lang/vela/bootstrap/stage0/ast"
	"github.com/vela-lang/vela/bootstrap/stage0/token"
)

func parseExpr(t *testing.T, src string) ast.Expr {
	t.Helper()
	// Wrap in a function body so the parser can produce a decl
	full := "fn _test_() void {\n" + src + "\n}"
	p := New(full, "test.vl")
	file, errs := p.ParseFile("test.vl")
	if len(errs) > 0 {
		t.Fatalf("parse errors: %v", errs)
	}
	if len(file.Decls) != 1 {
		t.Fatalf("expected 1 decl, got %d", len(file.Decls))
	}
	fn := file.Decls[0].(*ast.FnDecl)
	if len(fn.Body.Stmts) != 1 {
		t.Fatalf("expected 1 stmt, got %d", len(fn.Body.Stmts))
	}
	es, ok := fn.Body.Stmts[0].(*ast.ExprStmt)
	if !ok {
		t.Fatalf("expected ExprStmt, got %T", fn.Body.Stmts[0])
	}
	return es.X
}

func parseStmts(t *testing.T, src string) []ast.Stmt {
	t.Helper()
	full := "fn _test_() void {\n" + src + "\n}"
	p := New(full, "test.vl")
	file, errs := p.ParseFile("test.vl")
	if len(errs) > 0 {
		t.Fatalf("parse errors: %v", errs)
	}
	fn := file.Decls[0].(*ast.FnDecl)
	return fn.Body.Stmts
}

func parseFile(t *testing.T, src string) *ast.File {
	t.Helper()
	p := New(src, "test.vl")
	file, errs := p.ParseFile("test.vl")
	if len(errs) > 0 {
		t.Fatalf("parse errors: %v", errs)
	}
	return file
}

// ---- Expression Tests ----

func TestIntLiteral(t *testing.T) {
	e := parseExpr(t, "42")
	lit, ok := e.(*ast.IntLit)
	if !ok {
		t.Fatalf("expected IntLit, got %T", e)
	}
	if lit.Value != "42" {
		t.Errorf("expected 42, got %s", lit.Value)
	}
}

func TestFloatLiteral(t *testing.T) {
	e := parseExpr(t, "3.14")
	lit, ok := e.(*ast.FloatLit)
	if !ok {
		t.Fatalf("expected FloatLit, got %T", e)
	}
	if lit.Value != "3.14" {
		t.Errorf("expected 3.14, got %s", lit.Value)
	}
}

func TestStringLiteral(t *testing.T) {
	e := parseExpr(t, `"hello"`)
	lit, ok := e.(*ast.StringLit)
	if !ok {
		t.Fatalf("expected StringLit, got %T", e)
	}
	if lit.Value != "hello" {
		t.Errorf("expected hello, got %s", lit.Value)
	}
}

func TestBoolLiterals(t *testing.T) {
	for _, tc := range []struct {
		src string
		val bool
	}{
		{"true", true},
		{"false", false},
	} {
		e := parseExpr(t, tc.src)
		lit, ok := e.(*ast.BoolLit)
		if !ok {
			t.Fatalf("expected BoolLit for %s, got %T", tc.src, e)
		}
		if lit.Value != tc.val {
			t.Errorf("expected %v, got %v", tc.val, lit.Value)
		}
	}
}

func TestBinaryExprPrecedence(t *testing.T) {
	// 1 + 2 * 3 should parse as 1 + (2 * 3)
	e := parseExpr(t, "1 + 2 * 3")
	bin, ok := e.(*ast.BinaryExpr)
	if !ok {
		t.Fatalf("expected BinaryExpr, got %T", e)
	}
	if bin.Op != token.Plus {
		t.Errorf("expected +, got %s", bin.Op)
	}
	left, ok := bin.Left.(*ast.IntLit)
	if !ok {
		t.Fatalf("expected IntLit left, got %T", bin.Left)
	}
	if left.Value != "1" {
		t.Errorf("expected 1, got %s", left.Value)
	}
	right, ok := bin.Right.(*ast.BinaryExpr)
	if !ok {
		t.Fatalf("expected BinaryExpr right, got %T", bin.Right)
	}
	if right.Op != token.Star {
		t.Errorf("expected *, got %s", right.Op)
	}
}

func TestUnaryExpr(t *testing.T) {
	e := parseExpr(t, "-42")
	un, ok := e.(*ast.UnaryExpr)
	if !ok {
		t.Fatalf("expected UnaryExpr, got %T", e)
	}
	if un.Op != token.Minus {
		t.Errorf("expected -, got %s", un.Op)
	}
	lit, ok := un.X.(*ast.IntLit)
	if !ok {
		t.Fatalf("expected IntLit, got %T", un.X)
	}
	if lit.Value != "42" {
		t.Errorf("expected 42, got %s", lit.Value)
	}
}

func TestCallExpr(t *testing.T) {
	e := parseExpr(t, "foo(1, 2)")
	call, ok := e.(*ast.CallExpr)
	if !ok {
		t.Fatalf("expected CallExpr, got %T", e)
	}
	fn, ok := call.Func.(*ast.Ident)
	if !ok {
		t.Fatalf("expected Ident func, got %T", call.Func)
	}
	if fn.Name != "foo" {
		t.Errorf("expected foo, got %s", fn.Name)
	}
	if len(call.Args) != 2 {
		t.Fatalf("expected 2 args, got %d", len(call.Args))
	}
}

func TestFieldAccess(t *testing.T) {
	e := parseExpr(t, "obj.field")
	fe, ok := e.(*ast.FieldExpr)
	if !ok {
		t.Fatalf("expected FieldExpr, got %T", e)
	}
	if fe.Field != "field" {
		t.Errorf("expected field, got %s", fe.Field)
	}
}

func TestChainedFieldAndCall(t *testing.T) {
	e := parseExpr(t, "a.b.c(1)")
	call, ok := e.(*ast.CallExpr)
	if !ok {
		t.Fatalf("expected CallExpr, got %T", e)
	}
	fe, ok := call.Func.(*ast.FieldExpr)
	if !ok {
		t.Fatalf("expected FieldExpr, got %T", call.Func)
	}
	if fe.Field != "c" {
		t.Errorf("expected c, got %s", fe.Field)
	}
}

func TestIndexExpr(t *testing.T) {
	e := parseExpr(t, "arr[0]")
	idx, ok := e.(*ast.IndexExpr)
	if !ok {
		t.Fatalf("expected IndexExpr, got %T", e)
	}
	ident, ok := idx.X.(*ast.Ident)
	if !ok {
		t.Fatalf("expected Ident, got %T", idx.X)
	}
	if ident.Name != "arr" {
		t.Errorf("expected arr, got %s", ident.Name)
	}
}

func TestPropagateExpr(t *testing.T) {
	// x?? on its own line
	stmts := parseStmts(t, "x??")
	if len(stmts) != 1 {
		t.Fatalf("expected 1 stmt, got %d", len(stmts))
	}
	es, ok := stmts[0].(*ast.ExprStmt)
	if !ok {
		t.Fatalf("expected ExprStmt, got %T", stmts[0])
	}
	prop, ok := es.X.(*ast.PropagateExpr)
	if !ok {
		t.Fatalf("expected PropagateExpr, got %T", es.X)
	}
	ident, ok := prop.X.(*ast.Ident)
	if !ok {
		t.Fatalf("expected Ident, got %T", prop.X)
	}
	if ident.Name != "x" {
		t.Errorf("expected x, got %s", ident.Name)
	}
}

func TestArrayLiteral(t *testing.T) {
	e := parseExpr(t, "[1, 2, 3]")
	arr, ok := e.(*ast.ArrayLiteral)
	if !ok {
		t.Fatalf("expected ArrayLiteral, got %T", e)
	}
	if len(arr.Elems) != 3 {
		t.Fatalf("expected 3 elements, got %d", len(arr.Elems))
	}
}

func TestParenExpr(t *testing.T) {
	e := parseExpr(t, "(1 + 2) * 3")
	bin, ok := e.(*ast.BinaryExpr)
	if !ok {
		t.Fatalf("expected BinaryExpr, got %T", e)
	}
	if bin.Op != token.Star {
		t.Errorf("expected *, got %s (parens should override precedence)", bin.Op)
	}
}

func TestForeignDecl(t *testing.T) {
	src := `foreign "C" link("png") {
    fn png_decode(src: &u8, len: u64, out: &u8) i32
    fn png_free(p: &u8) void
}
`

	file := parseFile(t, src)
	if len(file.Decls) != 1 {
		t.Fatalf("expected 1 decl, got %d", len(file.Decls))
	}

	fr, ok := file.Decls[0].(*ast.ForeignDecl)
	if !ok {
		t.Fatalf("expected ForeignDecl, got %T", file.Decls[0])
	}
	if fr.ABI != "C" {
		t.Fatalf("expected ABI C, got %q", fr.ABI)
	}
	if fr.LinkName != "png" {
		t.Fatalf("expected link png, got %q", fr.LinkName)
	}
	if len(fr.Funcs) != 2 {
		t.Fatalf("expected 2 foreign funcs, got %d", len(fr.Funcs))
	}
	if fr.Funcs[0].Name != "png_decode" {
		t.Fatalf("expected first foreign fn png_decode, got %q", fr.Funcs[0].Name)
	}
	if fr.Funcs[1].Name != "png_free" {
		t.Fatalf("expected second foreign fn png_free, got %q", fr.Funcs[1].Name)
	}
}

func TestComparisonExpr(t *testing.T) {
	e := parseExpr(t, "x > 5")
	bin, ok := e.(*ast.BinaryExpr)
	if !ok {
		t.Fatalf("expected BinaryExpr, got %T", e)
	}
	if bin.Op != token.Gt {
		t.Errorf("expected >, got %s", bin.Op)
	}
}

func TestLogicalAndOr(t *testing.T) {
	e := parseExpr(t, "a and b or c")
	// or binds less tightly than and: (a and b) or c
	bin, ok := e.(*ast.BinaryExpr)
	if !ok {
		t.Fatalf("expected BinaryExpr, got %T", e)
	}
	if bin.Op != token.Or {
		t.Errorf("expected or, got %s", bin.Op)
	}
	left, ok := bin.Left.(*ast.BinaryExpr)
	if !ok {
		t.Fatalf("expected BinaryExpr left, got %T", bin.Left)
	}
	if left.Op != token.And {
		t.Errorf("expected and, got %s", left.Op)
	}
}

func TestRangeExpr(t *testing.T) {
	e := parseExpr(t, "0..10")
	r, ok := e.(*ast.RangeExpr)
	if !ok {
		t.Fatalf("expected RangeExpr, got %T", e)
	}
	if r.Inclusive {
		t.Error("expected exclusive range")
	}
	start, ok := r.Start.(*ast.IntLit)
	if !ok {
		t.Fatalf("expected IntLit start, got %T", r.Start)
	}
	if start.Value != "0" {
		t.Errorf("expected 0, got %s", start.Value)
	}
}

func TestRangeInclusiveExpr(t *testing.T) {
	e := parseExpr(t, "0..=10")
	r, ok := e.(*ast.RangeExpr)
	if !ok {
		t.Fatalf("expected RangeExpr, got %T", e)
	}
	if !r.Inclusive {
		t.Error("expected inclusive range")
	}
}

// ---- Statement Tests ----

func TestReturnStmt(t *testing.T) {
	stmts := parseStmts(t, "return 42")
	if len(stmts) != 1 {
		t.Fatalf("expected 1 stmt, got %d", len(stmts))
	}
	ret, ok := stmts[0].(*ast.ReturnStmt)
	if !ok {
		t.Fatalf("expected ReturnStmt, got %T", stmts[0])
	}
	lit, ok := ret.Value.(*ast.IntLit)
	if !ok {
		t.Fatalf("expected IntLit, got %T", ret.Value)
	}
	if lit.Value != "42" {
		t.Errorf("expected 42, got %s", lit.Value)
	}
}

func TestVarDecl(t *testing.T) {
	stmts := parseStmts(t, "var x: i32 = 10")
	if len(stmts) != 1 {
		t.Fatalf("expected 1 stmt, got %d", len(stmts))
	}
	vd, ok := stmts[0].(*ast.VarDecl)
	if !ok {
		t.Fatalf("expected VarDecl, got %T", stmts[0])
	}
	if vd.Name != "x" {
		t.Errorf("expected x, got %s", vd.Name)
	}
	named, ok := vd.Type.(*ast.NamedType)
	if !ok {
		t.Fatalf("expected NamedType, got %T", vd.Type)
	}
	if named.Name != "i32" {
		t.Errorf("expected i32, got %s", named.Name)
	}
}

func TestConstDecl(t *testing.T) {
	stmts := parseStmts(t, "const y = 99")
	if len(stmts) != 1 {
		t.Fatalf("expected 1 stmt, got %d", len(stmts))
	}
	cd, ok := stmts[0].(*ast.ConstDecl)
	if !ok {
		t.Fatalf("expected ConstDecl, got %T", stmts[0])
	}
	if cd.Name != "y" {
		t.Errorf("expected y, got %s", cd.Name)
	}
}

func TestAssignStmt(t *testing.T) {
	stmts := parseStmts(t, "x = 10")
	if len(stmts) != 1 {
		t.Fatalf("expected 1 stmt, got %d", len(stmts))
	}
	as, ok := stmts[0].(*ast.AssignStmt)
	if !ok {
		t.Fatalf("expected AssignStmt, got %T", stmts[0])
	}
	if as.Op != token.Assign {
		t.Errorf("expected =, got %s", as.Op)
	}
}

func TestCompoundAssign(t *testing.T) {
	stmts := parseStmts(t, "x += 1")
	if len(stmts) != 1 {
		t.Fatalf("expected 1 stmt, got %d", len(stmts))
	}
	as, ok := stmts[0].(*ast.AssignStmt)
	if !ok {
		t.Fatalf("expected AssignStmt, got %T", stmts[0])
	}
	if as.Op != token.PlusEq {
		t.Errorf("expected +=, got %s", as.Op)
	}
}

func TestForIterStmt(t *testing.T) {
	stmts := parseStmts(t, "for item in items {\nuse_item(item)\n}")
	if len(stmts) != 1 {
		t.Fatalf("expected 1 stmt, got %d", len(stmts))
	}
	fs, ok := stmts[0].(*ast.ForStmt)
	if !ok {
		t.Fatalf("expected ForStmt, got %T", stmts[0])
	}
	if fs.Iter == nil {
		t.Fatal("expected ForIter")
	}
	if fs.Iter.Name != "item" {
		t.Errorf("expected item, got %s", fs.Iter.Name)
	}
}

func TestForRangeStmt(t *testing.T) {
	stmts := parseStmts(t, "for i in 0..10 {\nfoo(i)\n}")
	if len(stmts) != 1 {
		t.Fatalf("expected 1 stmt, got %d", len(stmts))
	}
	fs, ok := stmts[0].(*ast.ForStmt)
	if !ok {
		t.Fatalf("expected ForStmt, got %T", stmts[0])
	}
	if fs.Range == nil {
		t.Fatal("expected ForRange")
	}
	if fs.Range.Name != "i" {
		t.Errorf("expected i, got %s", fs.Range.Name)
	}
}

func TestForCondStmt(t *testing.T) {
	stmts := parseStmts(t, "for x > 0 {\nx = x - 1\n}")
	if len(stmts) != 1 {
		t.Fatalf("expected 1 stmt, got %d", len(stmts))
	}
	fs, ok := stmts[0].(*ast.ForStmt)
	if !ok {
		t.Fatalf("expected ForStmt, got %T", stmts[0])
	}
	if fs.Cond == nil {
		t.Fatal("expected condition")
	}
}

func TestBreakContinue(t *testing.T) {
	stmts := parseStmts(t, "break\ncontinue")
	if len(stmts) < 2 {
		t.Fatalf("expected 2 stmts, got %d", len(stmts))
	}
	if _, ok := stmts[0].(*ast.BreakStmt); !ok {
		t.Errorf("expected BreakStmt, got %T", stmts[0])
	}
	if _, ok := stmts[1].(*ast.ContinueStmt); !ok {
		t.Errorf("expected ContinueStmt, got %T", stmts[1])
	}
}

func TestDeferStmt(t *testing.T) {
	stmts := parseStmts(t, "defer cleanup()")
	if len(stmts) != 1 {
		t.Fatalf("expected 1 stmt, got %d", len(stmts))
	}
	ds, ok := stmts[0].(*ast.DeferStmt)
	if !ok {
		t.Fatalf("expected DeferStmt, got %T", stmts[0])
	}
	call, ok := ds.Call.(*ast.CallExpr)
	if !ok {
		t.Fatalf("expected CallExpr, got %T", ds.Call)
	}
	ident, ok := call.Func.(*ast.Ident)
	if !ok {
		t.Fatalf("expected Ident, got %T", call.Func)
	}
	if ident.Name != "cleanup" {
		t.Errorf("expected cleanup, got %s", ident.Name)
	}
}

// ---- Declaration Tests ----

func TestFnDecl(t *testing.T) {
	src := `fn add(a: i32, b: i32) i32 {
	return a + b
}`
	file := parseFile(t, src)
	if len(file.Decls) != 1 {
		t.Fatalf("expected 1 decl, got %d", len(file.Decls))
	}
	fn, ok := file.Decls[0].(*ast.FnDecl)
	if !ok {
		t.Fatalf("expected FnDecl, got %T", file.Decls[0])
	}
	if fn.Name != "add" {
		t.Errorf("expected add, got %s", fn.Name)
	}
	if len(fn.Params) != 2 {
		t.Fatalf("expected 2 params, got %d", len(fn.Params))
	}
	if fn.Params[0].Name != "a" {
		t.Errorf("expected a, got %s", fn.Params[0].Name)
	}
	ret, ok := fn.RetType.(*ast.NamedType)
	if !ok {
		t.Fatalf("expected NamedType return, got %T", fn.RetType)
	}
	if ret.Name != "i32" {
		t.Errorf("expected i32, got %s", ret.Name)
	}
}

func TestPubFnDecl(t *testing.T) {
	src := `pub fn greet() void {}`
	file := parseFile(t, src)
	fn := file.Decls[0].(*ast.FnDecl)
	if !fn.Pub {
		t.Error("expected pub function")
	}
}

func TestStructDecl(t *testing.T) {
	src := `struct Point {
	x: f64
	y: f64
}`
	file := parseFile(t, src)
	if len(file.Decls) != 1 {
		t.Fatalf("expected 1 decl, got %d", len(file.Decls))
	}
	sd, ok := file.Decls[0].(*ast.StructDecl)
	if !ok {
		t.Fatalf("expected StructDecl, got %T", file.Decls[0])
	}
	if sd.Name != "Point" {
		t.Errorf("expected Point, got %s", sd.Name)
	}
	if len(sd.Fields) != 2 {
		t.Fatalf("expected 2 fields, got %d", len(sd.Fields))
	}
	if sd.Fields[0].Name != "x" {
		t.Errorf("expected x, got %s", sd.Fields[0].Name)
	}
}

func TestEnumDecl(t *testing.T) {
	src := `enum Color {
	Red
	Green
	Blue
}`
	file := parseFile(t, src)
	ed, ok := file.Decls[0].(*ast.EnumDecl)
	if !ok {
		t.Fatalf("expected EnumDecl, got %T", file.Decls[0])
	}
	if ed.Name != "Color" {
		t.Errorf("expected Color, got %s", ed.Name)
	}
	if len(ed.Variants) != 3 {
		t.Fatalf("expected 3 variants, got %d", len(ed.Variants))
	}
}

func TestEnumWithPayload(t *testing.T) {
	src := `enum Shape {
	Circle(f64)
	Rect(f64, f64)
}`
	file := parseFile(t, src)
	ed := file.Decls[0].(*ast.EnumDecl)
	if len(ed.Variants) != 2 {
		t.Fatalf("expected 2 variants, got %d", len(ed.Variants))
	}
	if ed.Variants[0].Name != "Circle" {
		t.Errorf("expected Circle, got %s", ed.Variants[0].Name)
	}
	if len(ed.Variants[0].Types) != 1 {
		t.Fatalf("expected 1 type for Circle, got %d", len(ed.Variants[0].Types))
	}
	if len(ed.Variants[1].Types) != 2 {
		t.Fatalf("expected 2 types for Rect, got %d", len(ed.Variants[1].Types))
	}
}

func TestUseDecl(t *testing.T) {
	src := `use std.io`
	file := parseFile(t, src)
	ud, ok := file.Decls[0].(*ast.UseDecl)
	if !ok {
		t.Fatalf("expected UseDecl, got %T", file.Decls[0])
	}
	if len(ud.Path) != 2 {
		t.Fatalf("expected path len 2, got %d", len(ud.Path))
	}
	if ud.Path[0] != "std" || ud.Path[1] != "io" {
		t.Errorf("expected [std, io], got %v", ud.Path)
	}
}

func TestImplDecl(t *testing.T) {
	src := `impl Point {
	fn distance(self: &Point) f64 {
		return 0.0
	}
}`
	file := parseFile(t, src)
	id, ok := file.Decls[0].(*ast.ImplDecl)
	if !ok {
		t.Fatalf("expected ImplDecl, got %T", file.Decls[0])
	}
	if id.TypeName != "Point" {
		t.Errorf("expected Point, got %s", id.TypeName)
	}
	if id.TraitName != "" {
		t.Errorf("expected empty trait, got %s", id.TraitName)
	}
	if len(id.Methods) != 1 {
		t.Fatalf("expected 1 method, got %d", len(id.Methods))
	}
}

func TestImplTraitForType(t *testing.T) {
	src := `impl Display for Point {
	fn to_string(self: &Point) string {
		return "point"
	}
}`
	file := parseFile(t, src)
	id := file.Decls[0].(*ast.ImplDecl)
	if id.TraitName != "Display" {
		t.Errorf("expected Display, got %s", id.TraitName)
	}
	if id.TypeName != "Point" {
		t.Errorf("expected Point, got %s", id.TypeName)
	}
}

// ---- Type Expression Tests ----

func TestRefType(t *testing.T) {
	src := `fn take(x: &i32) void {}`
	file := parseFile(t, src)
	fn := file.Decls[0].(*ast.FnDecl)
	ref, ok := fn.Params[0].Type.(*ast.RefType)
	if !ok {
		t.Fatalf("expected RefType, got %T", fn.Params[0].Type)
	}
	if ref.Mutable {
		t.Error("expected immutable ref")
	}
	named, ok := ref.Elem.(*ast.NamedType)
	if !ok {
		t.Fatalf("expected NamedType elem, got %T", ref.Elem)
	}
	if named.Name != "i32" {
		t.Errorf("expected i32, got %s", named.Name)
	}
}

func TestMutRefType(t *testing.T) {
	src := `fn take(x: &mut i32) void {}`
	file := parseFile(t, src)
	fn := file.Decls[0].(*ast.FnDecl)
	ref, ok := fn.Params[0].Type.(*ast.RefType)
	if !ok {
		t.Fatalf("expected RefType, got %T", fn.Params[0].Type)
	}
	if !ref.Mutable {
		t.Error("expected mutable ref")
	}
}

func TestGenericType(t *testing.T) {
	src := `fn take(x: List<i32>) void {}`
	file := parseFile(t, src)
	fn := file.Decls[0].(*ast.FnDecl)
	gen, ok := fn.Params[0].Type.(*ast.GenericType)
	if !ok {
		t.Fatalf("expected GenericType, got %T", fn.Params[0].Type)
	}
	if gen.Name != "List" {
		t.Errorf("expected List, got %s", gen.Name)
	}
	if len(gen.TypeArgs) != 1 {
		t.Fatalf("expected 1 type arg, got %d", len(gen.TypeArgs))
	}
}

// ---- If/Match Expression Tests ----

func TestIfExpr(t *testing.T) {
	e := parseExpr(t, "if x > 0 { 1 } else { 2 }")
	ie, ok := e.(*ast.IfExpr)
	if !ok {
		t.Fatalf("expected IfExpr, got %T", e)
	}
	if ie.Cond == nil {
		t.Fatal("expected condition")
	}
	if ie.Then == nil {
		t.Fatal("expected then block")
	}
	if ie.Else == nil {
		t.Fatal("expected else block")
	}
}

func TestIfElseIfExpr(t *testing.T) {
	e := parseExpr(t, "if x > 0 { 1 } else if x < 0 { -1 } else { 0 }")
	ie, ok := e.(*ast.IfExpr)
	if !ok {
		t.Fatalf("expected IfExpr, got %T", e)
	}
	elseIf, ok := ie.Else.(*ast.IfExpr)
	if !ok {
		t.Fatalf("expected IfExpr in else, got %T", ie.Else)
	}
	if elseIf.Else == nil {
		t.Fatal("expected final else")
	}
}

func TestMatchExpr(t *testing.T) {
	src := `fn test() i32 {
	const r = match x {
		1 => 10
		2 => 20
	}
	return r
}`
	file := parseFile(t, src)
	fn := file.Decls[0].(*ast.FnDecl)
	cd := fn.Body.Stmts[0].(*ast.ConstDecl)
	me, ok := cd.Value.(*ast.MatchExpr)
	if !ok {
		t.Fatalf("expected MatchExpr, got %T", cd.Value)
	}
	if len(me.Arms) != 2 {
		t.Fatalf("expected 2 arms, got %d", len(me.Arms))
	}
}

// ---- Struct Literal Tests ----

func TestStructLiteral(t *testing.T) {
	e := parseExpr(t, "Point { x: 1, y: 2 }")
	sl, ok := e.(*ast.StructLiteral)
	if !ok {
		t.Fatalf("expected StructLiteral, got %T", e)
	}
	if sl.TypeName != "Point" {
		t.Errorf("expected Point, got %s", sl.TypeName)
	}
	if len(sl.Fields) != 2 {
		t.Fatalf("expected 2 fields, got %d", len(sl.Fields))
	}
	if sl.Fields[0].Name != "x" {
		t.Errorf("expected x, got %s", sl.Fields[0].Name)
	}
}

// ---- Integration Test: Complete Program ----

func TestCompleteProgram(t *testing.T) {
	src := `use std.io

struct Point {
	x: f64
	y: f64
}

impl Point {
	fn new(x: f64, y: f64) Point {
		return Point { x: x, y: y }
	}
}

fn main() void {
	const p = Point.new(1.0, 2.0)
	var sum: f64 = p.x + p.y
	if sum > 0.0 {
		io.println("positive")
	}
}`
	file := parseFile(t, src)
	if len(file.Decls) != 4 {
		t.Fatalf("expected 4 decls (use, struct, impl, fn), got %d", len(file.Decls))
	}
	if _, ok := file.Decls[0].(*ast.UseDecl); !ok {
		t.Errorf("decl[0]: expected UseDecl, got %T", file.Decls[0])
	}
	if _, ok := file.Decls[1].(*ast.StructDecl); !ok {
		t.Errorf("decl[1]: expected StructDecl, got %T", file.Decls[1])
	}
	if _, ok := file.Decls[2].(*ast.ImplDecl); !ok {
		t.Errorf("decl[2]: expected ImplDecl, got %T", file.Decls[2])
	}
	if _, ok := file.Decls[3].(*ast.FnDecl); !ok {
		t.Errorf("decl[3]: expected FnDecl, got %T", file.Decls[3])
	}
}

func TestMultipleDecls(t *testing.T) {
	src := `fn foo() void {}
fn bar() void {}
fn baz() void {}`
	file := parseFile(t, src)
	if len(file.Decls) != 3 {
		t.Fatalf("expected 3 decls, got %d", len(file.Decls))
	}
}
