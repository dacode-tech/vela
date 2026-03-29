# S2.17 Test Infrastructure — Evolution Plan

## Overview

Evolve Vela's test infrastructure from its current working-but-minimal state
toward the Go-inspired, DEC-013 three-tier architecture. The inline test runner
works (assert_eq, assert_ne, assert, expect, --test-filter), but assertion
messages are basic, there's no diffing, no source locations in failures, and
the three-tier test file architecture (.test.vl) isn't implemented yet.

## Current State

### What Works
- `test "name" { ... }` blocks compiled via `--test` flag
- `assert_eq(a, b)` for i64 and string (separate codegen paths)
- `assert_ne(a, b)` for i64 and string
- `assert(condition)` — boolean assertion
- `expect(condition)` — non-failing warning
- `--test-filter <substring>` — compile-time test filtering
- TAP-ish output: "ok: name" / "FAILED: name" + summary
- test_assert.ll (172 LOC) — runtime with global state
- test_gen.vl (392 LOC) — harness codegen

### What's Missing
- **String diff in assert_eq_str** — only prints "strings differ", not WHAT differs
- **No assert_contains** — can't test substring presence
- **No assert_gt/lt/ge/le** — can't test ordering
- **No fail(msg)** — can't explicitly fail with custom message
- **No source locations** — assertion failures don't show file:line
- **No test duration** — no timing information per test
- **No .test.vl** — sharable test fixtures not implemented (DEC-013)
- **No table-driven tests** — `test "x" for [...] in [...]` not parsed
- **No bench blocks** — DEC-055 benchmarks not implemented
- **No fuzz blocks** — DEC-014 fuzzing not implemented

## Phase 1: Enhanced Assertion Runtime (IMMEDIATE)

Improve test_assert.ll with better diagnostic output.

### 1a. String diff in assert_eq_str
Show actual vs expected when strings differ:
```
    FAIL: assert_eq_str at test.vl:15
      expected: "hello world"
      got:      "hello worl"
```
Requires: printf with %s for both strings (already have ptr args).

### 1b. New assertion functions
| Function | Signature | Purpose |
|----------|-----------|---------|
| `assert_contains(haystack, needle)` | `(ptr, ptr) -> i64` | String containment |
| `assert_gt(a, b)` | `(i64, i64) -> i64` | Greater-than |
| `assert_lt(a, b)` | `(i64, i64) -> i64` | Less-than |
| `assert_ge(a, b)` | `(i64, i64) -> i64` | Greater-or-equal |
| `assert_le(a, b)` | `(i64, i64) -> i64` | Less-or-equal |
| `fail(msg)` | `(ptr) -> i64` | Explicit failure with message |

### 1c. Source locations in failures
Compiler passes file:line as extra args to assertion runtime functions.
New signatures (backward-compatible — old callers still work via overloads):
```
@__vela_test_assert_eq_loc(i64 %a, i64 %b, ptr %file, i64 %line)
```
The codegen (test_gen.vl + expr.vl) emits the source Pos for each assertion call.

## Phase 2: Enhanced Codegen (IMMEDIATE)

Update test_gen.vl and expr.vl to emit new assertion calls.

### 2a. Assertion call detection in expr.vl
Currently, expr.vl recognizes `assert_eq`, `assert_ne`, `assert`, `expect` by name
and rewrites them to `__vela_test_*` runtime calls. Extend to also detect:
- `assert_contains` → `__vela_test_assert_contains`
- `assert_gt/lt/ge/le` → `__vela_test_assert_gt/lt/ge/le`
- `fail` → `__vela_test_fail`

### 2b. Source location passing
When inside a test block (ctx.in_test_block == true), emit Pos data as extra
arguments to assertion runtime calls. The Pos is available from the CallExpr AST node.

### 2c. Test count in harness header
Change "running tests..." to "running N tests" where N is actual filtered count.

## Phase 3: Test Runner Output Quality (MEDIUM)

### 3a. Duration per test
Add timing via platform clock:
```
test add ... ok (0.001s)
test parse ... FAILED (0.023s)
```
Requires: clock_gettime or mach_absolute_time runtime call.

### 3b. Structured output mode
`--test-output=json` for CI integration:
```json
{"test": "add", "status": "pass", "duration_ms": 1}
{"test": "parse", "status": "fail", "duration_ms": 23, "message": "assert_eq at test.vl:15"}
```

### 3c. Summary improvements
```
test result: FAILED. 3 passed; 1 failed; 0 filtered out
```

## Phase 4: Three-Tier Architecture Design (DEC-013)

### Design (requires multi-file compilation)

| File Pattern | Access | Stripped | Cross-module Import |
|---|---|---|---|
| `test` blocks in `*.vl` | File-private | ✅ | ❌ |
| `*.test.vl` | `pub` test exports | ✅ | ✅ |
| `*_test.vl` | Package-private | ✅ | ❌ |

### Build integration
```
vela build  →  ignores *.test.vl and *_test.vl
vela test   →  includes *.test.vl pub exports + *_test.vl
```

### Implementation requirements
1. Multi-file compilation pipeline (velac2 currently single-file)
2. Module system with `use` imports resolving test files
3. Linker-level stripping of test symbols from release builds

**Status:** DESIGN ONLY — implementation blocked on multi-file compilation.

## Phase 5: Future — Table-Driven, Bench, Fuzz (DEC-013/014/055)

### Table-driven tests (DEC-013)
```vela
test "parse_int" for [input, expected] in [
    ["42",    42],
    ["0xff",  255],
] {
    assert_eq(parse_int(input), expected)
}
```
Requires: parser changes for `for [...] in [...]` in test blocks.

### Benchmarks (DEC-055)
```vela
bench "serialize" {
    const _ = json.encode(&user)
}
```
Requires: benchmark harness with iteration counting and statistical analysis.

### Fuzzing (DEC-014)
```vela
fuzz "roundtrip" (data: &[u8]) {
    const decoded = decode(data) or return
    assert_eq(encode(&decoded), data)
}
```
Requires: corpus management, coverage-guided mutation, type-driven generation.

## Task Breakdown

### P0: Core improvements (this session)
- [ ] `s217-assert-diff` — assert_eq_str shows actual vs expected strings
- [ ] `s217-assert-contains` — assert_contains(haystack, needle)
- [ ] `s217-assert-cmp` — assert_gt, assert_lt, assert_ge, assert_le
- [ ] `s217-fail-msg` — fail(msg) explicit failure with custom message
- [ ] `s217-source-loc` — Source file:line in assertion failure messages
- [ ] `s217-test-count` — Show "running N tests" in harness header

### P1: Tests for the test infra
- [ ] `s217-test-diff` — Test: assert_eq_str shows both strings on failure
- [ ] `s217-test-contains` — Test: assert_contains positive and negative
- [ ] `s217-test-cmp` — Test: assert_gt/lt/ge/le pass and fail cases
- [ ] `s217-test-fail` — Test: fail("msg") produces failure output
- [ ] `s217-test-loc` — Test: source location appears in failure output

### P2: Output quality
- [ ] `s217-test-duration` — Duration per test (clock_gettime)
- [ ] `s217-json-output` — --test-output=json for CI

### Gate
- [ ] `s217-verify` — All tests pass, new assertions work
- [ ] `s217-tag` — Tagged `stage2-s217`

## Files Affected

| File | Change |
|------|--------|
| `runtime/test_assert.ll` | New assertion fns, string diff, source loc |
| `codegen/test_gen.vl` | Harness header, duration, declare new fns |
| `codegen/expr.vl` | Detect assert_contains/gt/lt/ge/le/fail calls |
| `main.vl` | --test-output flag (P2) |
| `tests/BUILD.bazel` | New test rules |
| `tests/velac2/t463-t470*.vl` | New tests |

## Go Patterns Adopted

| Go Feature | Vela Equivalent | Status |
|------------|----------------|--------|
| `t.Run("subtest", ...)` | Table-driven `for [...] in [...]` | Future (Phase 5) |
| `t.Helper()` | Not needed (assertions are builtins) | N/A |
| `t.Cleanup(func)` | `defer` in test blocks | ✅ Works |
| `t.Fatal(msg)` | `fail(msg)` | Phase 1 |
| `t.Error(msg)` | `expect(false)` + message | Phase 1 |
| `t.Parallel()` | Future (structured concurrency) | Future |
| `testing.B` | `bench "name" { ... }` | Future (Phase 5) |
| Sharable test utils | `.test.vl` exports (DEC-013) | Future (Phase 4) |
