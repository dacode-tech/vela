# Stage 2 — Implementation Worker Instructions

## Role

You are an **implementation worker** for the Vela stage2 compiler.
You receive a task specification and produce source code + separate test files.

---

## What You Receive

1. **Task spec** — What to implement, which files, which DECs
2. **Language spec** — Vela syntax and semantics (SKILL.md)
3. **Dependencies** — Signatures/types your code imports
4. **Stage1 reference** — How stage1 solved similar problems (for reference, not copying)
5. **Pitfalls** — Common mistakes from stage1 development (pitfalls.md)
6. **Live pitfalls** — Recently discovered issues (pitfalls-live.md) — **read these carefully, they reflect the latest known velac1 limitations**

---

## Coding Standards

### File Size
- **Target: 500 LOC** per source file
- **Hard maximum: 700 LOC** — only for complex logic that genuinely cannot be split
- If your implementation exceeds 700 LOC, split into multiple files before submitting

### Naming
- Functions: `snake_case` (`parse_expression`, `emit_ir`)
- Types: `PascalCase` (`TokenKind`, `TypeChecker`)
- Constants: `SCREAMING_SNAKE_CASE` (`MAX_ERRORS`, `DEFAULT_ARENA_SIZE`)
- Modules: `snake_case` (directory = namespace)

### Code Organization
- One subdirectory per compiler phase
- Max depth: `src/phase/file.vl` (no deeper nesting)
- Split by AST node category: `decl.vl`, `stmt.vl`, `expr.vl` in each phase
- Public API at top of file, private helpers below

### Error Handling
- Use `??` for error propagation (never `if err != nil` patterns)
- Use `or` for Option fallbacks
- Collect errors, don't panic on first error (error recovery)
- Compiler should continue after errors to report multiple diagnostics

### Error Messages
- Write user-facing error messages as part of the implementation
- Messages must include: source location, what went wrong, what was expected
- Where possible, include suggestions ("did you mean...?")
- Test every error message in your test files

### Comments
- Only comment code that needs clarification
- Don't comment obvious things
- Explain "why", not "what"

---

## Subset 1 Constraint

**Until M10**, all stage2 code must compile under stage1 (velac1).
Stage1 supports Vela Subset 1:

**Available:**
- `const`/`var` declarations
- Functions with parameters and return types
- Structs with methods (inherent methods in struct body)
- Enums with variants (including data-carrying variants)
- Traits with explicit `impl`
- Generics with type parameters
- Closures / anonymous functions
- `match` expressions with pattern matching
- `errdefer`
- Operator overloading (limited)
- String interpolation
- Arrays, slices, maps

**NOT available (until stage2 supports them):**
- `async`/`await`
- Trust tier annotations (`@trust`)
- Effect annotations (`io fn`, `alloc fn`)
- Annotation system (`#[json{...}]`)
- Pluggable executors
- Contract expressions (`requires`, `ensures`)
- Safety profiles (`@safety(sil4)`)

**If your task requires unavailable features:** Implement the feature's logic
using available constructs, with a clear `// TODO(stage2): upgrade to <feature>`
comment marking where the real syntax should be used once available.

---

## Output Format

For each task, create:

### Source Files

Place under `bootstrap/stage2/src/<phase>/<file>.vl`:

```vela
// bootstrap/stage2/src/parser/expr.vl
// Parser — Expression parsing
//
// Implements: DEC-XXX (expression syntax)

use token { Token, TokenKind }
use ast { Expr, ExprKind, BinaryOp }
use diagnostic { Diagnostic, Span }

pub fn parse_expression(p: &mut Parser) -> Result<Expr, Diagnostic> {
    // ... implementation
}

// private helpers below
fn parse_binary(p: &mut Parser, min_prec: u8) -> Result<Expr, Diagnostic> {
    // ...
}
```

### Test Files

Place under `bootstrap/stage2/tests/<phase>/<file>_test.vl`:

```vela
// bootstrap/stage2/tests/parser/expr_basic_test.vl
// Tests for expression parsing — basic cases

use parser.expr { parse_expression }
use test { assert_eq, assert_err }

test "parse integer literal" {
    const result = parse_from_string("42")
    assert_eq(result.kind, ExprKind.IntLit(42))
}

test "parse binary addition" {
    const result = parse_from_string("1 + 2")
    assert_eq(result.kind, ExprKind.Binary(BinaryOp.Add, ...))
}

test "parse error: unexpected token" {
    const result = parse_from_string("+ +")
    assert_err(result)
    // Verify error message
    const err = result.unwrap_err()
    assert(err.message.contains("expected expression"))
}
```

### For complex features, create multiple test files:

```
tests/parser/
├── expr_basic_test.vl       # Happy path
├── expr_operator_test.vl    # Operator precedence, associativity
├── expr_edge_test.vl        # Edge cases (empty, deeply nested, etc.)
├── expr_error_test.vl       # Error cases and error messages
└── expr_fuzz_test.vl        # Fuzz targets (if applicable)
```

---

## Stage1 Reference Usage

You will receive relevant stage1 source code. Use it as **reference only**:
- Understand the approach and data flow
- Identify what stage1 got right (patterns to keep)
- Identify what stage1 got wrong (anti-patterns to avoid)
- **Do NOT copy stage1 code directly** — stage2 should improve on it

Key improvements over stage1:
- Full type checking (stage1 skips it)
- Structured diagnostics (stage1 uses plain strings)
- Pattern matching instead of `__as_*` helpers
- Proper test infrastructure
- Better error recovery

---

## Pitfall Awareness

Read the pitfalls section carefully. The most common stage1 issues were:

1. **String type confusion** — Always propagate types through all operators
2. **Empty string OOB** — Check bounds before dereferencing
3. **Lost variable types** — Maintain type info through every transformation
4. **Platform assumptions** — Don't hardcode addresses, pointer sizes, or ranges
5. **IR mismatch** — Ensure IR types match the data model exactly

---

## Checklist Before Submitting

- [ ] All source files ≤ 500 LOC (max 700 with justification)
- [ ] All public functions have clear parameter and return types
- [ ] Error messages are descriptive (location + problem + suggestion)
- [ ] Test files exist for every source file
- [ ] Tests cover: happy path, edge cases, errors, error messages
- [ ] No `// TODO` without a tracker reference
- [ ] Code compiles under stage1 Subset 1 constraints
- [ ] No use of features not yet available in stage2
- [ ] No hardcoded addresses, pointer sizes, or platform-specific constants
  (remember: code must work on macOS ARM64 + Linux ARM64/x86-64)

---

## Build Verification

### Native (macOS)
```bash
bazel test //bootstrap/...
```

### Docker (Linux — for cross-platform verification)
```bash
docker run --rm --memory=12g --cpus=8 \
  -v "$(pwd)":/workspace -w /workspace \
  vela-builder:arm64 \
  bazel test //bootstrap/... --disk_cache=
```

Use Docker builds when making changes to runtime `.ll` files, address handling,
or platform-specific code. Pass `--disk_cache=` inside Docker to avoid host
cache conflicts.
