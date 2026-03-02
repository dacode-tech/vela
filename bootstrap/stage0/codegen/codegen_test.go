package codegen

import (
	"strings"
	"testing"

	"github.com/vela-lang/vela/bootstrap/stage0/parser"
	"github.com/vela-lang/vela/bootstrap/stage0/types"
)

func emitSrc(t *testing.T, src string) string {
	t.Helper()
	p := parser.New(src, "test.vl")
	file, errs := p.ParseFile("test.vl")
	if len(errs) > 0 {
		t.Fatalf("parse errors: %v", errs)
	}
	checker := types.NewChecker()
	tyErrs := checker.Check(file)
	if len(tyErrs) > 0 {
		t.Fatalf("type errors: %v", tyErrs)
	}
	e := New(checker)
	return e.EmitFile(file)
}

func TestEmitSimpleFunction(t *testing.T) {
	ir := emitSrc(t, "fn add(a: i32, b: i32) i32 {\nreturn a + b\n}")
	if !strings.Contains(ir, "define internal i32 @add") {
		t.Error("missing define internal i32 @add")
	}
	if !strings.Contains(ir, "ret i32") {
		t.Error("missing ret")
	}
}

func TestEmitVoidFunction(t *testing.T) {
	ir := emitSrc(t, "fn noop() void {}")
	if !strings.Contains(ir, "define internal void @noop") {
		t.Error("missing define internal void @noop")
	}
	if !strings.Contains(ir, "ret void") {
		t.Error("missing ret void")
	}
}

func TestEmitForRange(t *testing.T) {
	ir := emitSrc(t, "fn foo() void {\nvar total: i64 = 0\nfor i in 0..10 {\ntotal += i\n}\n}")
	if !strings.Contains(ir, "range.cond") {
		t.Error("missing range.cond")
	}
	if !strings.Contains(ir, "icmp slt") {
		t.Error("missing icmp slt")
	}
}

func TestEmitModuleHeader(t *testing.T) {
	ir := emitSrc(t, "fn test() void {}")
	if !strings.Contains(ir, "ModuleID") {
		t.Error("missing ModuleID")
	}
	if !strings.Contains(ir, "target triple") {
		t.Error("missing target triple")
	}
}

func TestEmitIfBranch(t *testing.T) {
	ir := emitSrc(t, "fn check(x: i64) i64 {\nif x > 0 {\nreturn 1\n}\nreturn 0\n}")
	if !strings.Contains(ir, "br i1") {
		t.Error("missing conditional branch")
	}
	if !strings.Contains(ir, "if.then") {
		t.Error("missing if.then label")
	}
}
