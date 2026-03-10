package types

import (
	"strings"
	"testing"

	"github.com/vela-lang/vela/bootstrap/stage0/parser"
)

func checkSrc(t *testing.T, src string) []error {
	t.Helper()
	p := parser.New(src, "test.vl")
	file, errs := p.ParseFile("test.vl")
	if len(errs) > 0 {
		t.Fatalf("parse errors: %v", errs)
	}
	c := NewChecker()
	return c.Check(file)
}

func TestValidFunction(t *testing.T) {
	errs := checkSrc(t, "fn add(a: i32, b: i32) i32 {\nreturn a + b\n}")
	if len(errs) > 0 {
		t.Errorf("unexpected errors: %v", errs)
	}
}

func TestUndefinedVariable(t *testing.T) {
	errs := checkSrc(t, "fn foo() void {\nreturn x\n}")
	if len(errs) == 0 {
		t.Fatal("expected error for undefined variable")
	}
	found := false
	for _, e := range errs {
		if strings.Contains(e.Error(), "undefined variable") {
			found = true
		}
	}
	if !found {
		t.Errorf("expected undefined variable error, got: %v", errs)
	}
}

func TestVarDeclInference(t *testing.T) {
	errs := checkSrc(t, "fn foo() void {\nvar x: i64 = 10\nx = 20\n}")
	if len(errs) > 0 {
		t.Errorf("unexpected errors: %v", errs)
	}
}

func TestImmutableAssign(t *testing.T) {
	errs := checkSrc(t, "fn foo() void {\nconst x = 10\nx = 20\n}")
	if len(errs) == 0 {
		t.Fatal("expected error for assigning to const")
	}
	found := false
	for _, e := range errs {
		if strings.Contains(e.Error(), "immutable") {
			found = true
		}
	}
	if !found {
		t.Errorf("expected immutability error, got: %v", errs)
	}
}

func TestStructDeclCheck(t *testing.T) {
	errs := checkSrc(t, "struct Point {\nx: f64\ny: f64\n}\nfn make() void {\nconst p = Point { x: 1.0, y: 2.0 }\n}")
	if len(errs) > 0 {
		t.Errorf("unexpected errors: %v", errs)
	}
}

func TestUnknownType(t *testing.T) {
	// Lowercase type names cannot be auto-registered as cross-module structs,
	// so they correctly trigger "unknown type" errors.
	errs := checkSrc(t, "fn foo(x: nonexistent) void {}")
	if len(errs) == 0 {
		t.Fatal("expected error for unknown type")
	}
}

func TestForRangeCheck(t *testing.T) {
	errs := checkSrc(t, "fn foo() void {\nvar sum: i64 = 0\nfor i in 0..10 {\nsum += i\n}\n}")
	if len(errs) > 0 {
		t.Errorf("unexpected errors: %v", errs)
	}
}

func TestMultipleFunctions(t *testing.T) {
	errs := checkSrc(t, "fn add(a: i32, b: i32) i32 {\nreturn a + b\n}\nfn main() void {\nconst r = add(1, 2)\n}")
	if len(errs) > 0 {
		t.Errorf("unexpected errors: %v", errs)
	}
}
