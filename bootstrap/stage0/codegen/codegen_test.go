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

func TestEmitIndexRead(t *testing.T) {
	src := "pub struct Buf {\ndata: &u8\nlen: u64\n}\n" +
		"fn read(b: &Buf) i64 {\nreturn b.data[0]\n}"
	ir := emitSrc(t, src)
	if !strings.Contains(ir, "getelementptr i64, ptr") {
		t.Errorf("missing element-level GEP for index read\n%s", ir)
	}
	if !strings.Contains(ir, "load i64, ptr") {
		t.Errorf("missing i64 load for index read\n%s", ir)
	}
}

func TestEmitIndexWrite(t *testing.T) {
	src := "pub struct Buf {\ndata: &u8\nlen: u64\n}\n" +
		"fn write(b: &mut Buf, val: i64) void {\nb.data[0] = val\n}"
	ir := emitSrc(t, src)
	if !strings.Contains(ir, "getelementptr i64, ptr") {
		t.Errorf("missing element-level GEP for index write\n%s", ir)
	}
	if !strings.Contains(ir, "store i64") {
		t.Errorf("missing i64 store for index write\n%s", ir)
	}
}

func TestEmitIndexCompoundAssign(t *testing.T) {
	src := "pub struct Buf {\ndata: &u8\nlen: u64\n}\n" +
		"fn inc(b: &mut Buf) void {\nb.data[0] += 5\n}"
	ir := emitSrc(t, src)
	if !strings.Contains(ir, "getelementptr i64, ptr") {
		t.Errorf("missing element-level GEP for compound index assign\n%s", ir)
	}
	// Should load current, add, then store back
	if !strings.Contains(ir, "add i64") {
		t.Errorf("missing add for compound index assign\n%s", ir)
	}
}

func TestEmitIfThenDerefStore(t *testing.T) {
	// Regression: if-block followed by *(ptr) = val was silently dropped
	src := "pub struct Buf {\ndata: &u8\nlen: u64\ncap: u64\n}\n" +
		"fn push(b: &mut Buf, val: i64) void {\nif b.len >= b.cap {\nb.len = 0\n}\n*(b.data) = val\nb.len += 1\n}"
	ir := emitSrc(t, src)
	if !strings.Contains(ir, "if.then") {
		t.Errorf("if-block was dropped when followed by deref-store\n%s", ir)
	}
	if !strings.Contains(ir, "store i64") {
		t.Errorf("deref-store was dropped after if-block\n%s", ir)
	}
}
