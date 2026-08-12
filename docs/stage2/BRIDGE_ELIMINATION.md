# Bridge Elimination Analysis

> **Updated 2026-07-21:** The frozen seed is deleted (seedless bootstrap).
> The "BLOCKED on seed/bridge ABI" status below is partially stale — the
> seed is no longer a factor, but the bridge codegen gaps (async, escape
> sequences, for-iter `&element`) remain. See [`STATUS.md`](STATUS.md) §2
> and §7 (P2: Bridge codegen gaps). The bridge is still needed because
> velac1 can't compile all of `src/` directly.

## Status: Bridge still needed; seed/bridge ABI sensitivity class partially resolved

## Background

The bridge (`bootstrap/stage2/bridge/`) contains 5 files (~3,557 LOC) that override
`src/codegen/` files because velac1 cannot compile them correctly. The bridge files
use manual `str_eq()` calls instead of `==` for string comparison, stub closures/defer/debug,
and avoid patterns that trigger velac1 codegen bugs.

**Goal**: Eliminate the bridge so velac1 compiles all src/ files directly.

## Root Cause Analysis

### 1. String `==` is pointer comparison in velac1

velac1 compiles `string == string` as `icmp eq i64` (pointer comparison), not content
comparison. The `str_eq()` runtime function exists and works, but velac1 only emits it
when **both** sides are inferred as `"string"` by `infer_expr_value_kind()`.

**Key gap**: `infer_expr_value_kind()` returns `"i64"` (fallback) for:
- `Expr.Index` — list indexing (e.g., `self.sym_names[i]` returns "i64" not "string")
- Variables whose type couldn't be resolved
- Many cross-module function call returns

This means comparisons like `self.sym_names[i] == name` use pointer equality:
- Left: `self.sym_names[i]` → inferred as "i64" (Index not handled)
- Right: `name` → inferred as "string" (parameter type in scope)
- `"i64" and "string"` → false → `icmp eq` → pointer comparison → WRONG

### 2. The `or` fix: progress but blocked

**Change**: `and` → `or` on lines 718 and 734 of `bootstrap/stage1/src/codegen/expr.vl`

**Effect**: Use str_eq when EITHER side is inferred as "string".

**Results**:
| Metric | Before (and) | After (or) |
|--------|-------------|------------|
| Bridgeless seed compile | All pass | All pass |
| Bridgeless seed link | Success | Success |
| Bridgeless seed runtime | 28/95 pass, 67 segfault | 61/95 pass, 34 parse errors |
| Existing test suite (bridge) | 279/279 pass | 62/279, **217 broken** |

**Why `or` breaks existing tests**: The change adds 2 `str_eq` calls to checker.ll
(for `bname != ""` comparisons). This changes the .o file size by a few bytes, which
shifts the linked binary layout, which triggers seed/bridge ABI layout sensitivity — causing
the parser in the bridge-based velac2_seed to misparse `for i < x` patterns.

**Proof**: IR diff shows parser.vl, stmt.vl, expr.vl, lexer.vl, decl.vl are IDENTICAL
with and without the `or` change. Only checker.ll has 2 changed comparison instructions.
The parser failure is purely a binary layout artifact.

### 3. Remaining 34/95 failures (bridgeless + or)

All 34 fail with: `error: expected in, got <`

Pattern: Files containing `for i < expr {` (while-style for loop) misparse because
`self.check(TokenKind.Ident) and self.peek_kind() == TokenKind.KwIn` evaluates to TRUE
when `peek` is `<` (Lt), not `in` (KwIn).

This comparison uses `icmp eq i64` on enum tag values (22 vs 57), which SHOULD work.
The failure is caused by **binary layout corruption** in the bridgeless seed — struct
field offsets or token array data is read incorrectly due to ABI instability.

## Options

### Option A: Fix seed/bridge ABI layout sensitivity — RECOMMENDED

**Problem**: ANY change to ANY .o file's size shifts the linked binary layout, causing
unrelated code to malfunction. This is the fundamental blocker.

**Root cause**: velac1's i64 ABI stores everything as i64. Struct fields are accessed
by heap offset. When the binary layout shifts, heap allocations land at different
addresses relative to code, causing subtle data corruption.

**Fix strategy**:
1. Ensure struct field accessors use stable offsets (not position-dependent)
2. Add padding/alignment to critical data structures
3. Use typed ABI for the seed build (structs become LLVM struct types with stable layout)

**Dependency**: Typed seed (all struct fields typed, not just function parameters)

### Option B: Improve `infer_expr_value_kind` — PARTIAL FIX

Add cases for:
- `Expr.Index`: Infer element type from container (needs generic type tracking)
- Better function return type inference
- Cross-module type propagation

**Limitation**: Only fixes cases where inference can be improved. Doesn't fix all
string comparisons (e.g., variables assigned from complex expressions).

### Option C: Keep bridge, focus elsewhere — PRAGMATIC

The bridge works. It's 5 files of maintainable code. Focus on:
- stdlib/crypto/json (P1 from ROADMAP.md)
- FFI parser wiring
- Self-hosting improvements

Bridge elimination becomes natural once typed seed is complete.

## Key Files

| File | Role |
|------|------|
| `bootstrap/stage1/src/codegen/expr.vl:718,734` | str_eq gating (`and` vs `or`) |
| `bootstrap/stage1/src/codegen/expr.vl:316-515` | `infer_expr_value_kind()` |
| `bootstrap/stage2/bridge/codegen/` | 5 bridge override files |
| `bootstrap/stage2/BUILD.bazel:72-92` | Bridge overlay configuration |
| `bootstrap/stage2/src/token/token.vl:166` | Comment noting velac1 str_eq issue |

## Verified Facts

- velac0 already uses `str_eq` for all string `==` (Go codegen: `expr.go:181-191`)
- Bridge files use manual `str_eq()` calls — immune to velac1's pointer comparison
- `keyword_lookup()` in token.vl already uses `byte_at()` to avoid velac1 str_eq issue
- The `or` change is **semantically correct** — only breaks due to ABI sensitivity
- Parser IR is byte-identical with/without `or` change — failure is pure layout shift

## Infrastructure Fixes (commit 401e8bd)

While bridge elimination itself remains blocked, several infrastructure issues
were fixed to prevent LLVM UB from `linkonce_odr` symbol collisions:

### linkonce_odr str_eq Collision

**Problem**: Two conflicting `linkonce_odr` definitions of `@str_eq`:
- Runtime (`string_ops.ll`): `define linkonce_odr i64 @str_eq(ptr, ptr)` — returns i64
- Compiled (`types.vl`): `define linkonce_odr i1 @str_eq(ptr, ptr)` — returns i1

The linker picks one arbitrarily. Mismatched return types = LLVM undefined behavior.

**Fixes applied**:

1. **func-types manifest filter** (`defs.bzl`): Removes `str_eq`/`str_eq_impl` from
   the cross-module function types manifest. Cross-module callers default to i64
   return, matching the runtime definition.

2. **Runtime-priority manifest dedup** (`inject.bzl` Phase 3): When the same symbol
   exists in both runtime and compiled .ll files, the runtime version takes priority
   in the declaration manifest. Prevents wrong-signature injection.

3. **Phase 3.5b privatization** (`inject.bzl`): Compiled `linkonce_odr` functions that
   conflict with runtime definitions (different return type) are downgraded to
   `internal` linkage. This eliminates linker-level collisions while preserving
   the function for module-internal use.

### Remaining Collisions

Only 2 symbols are shared between runtime and compiled code:
- `__vela_user_main` — intentional (entry point)
- `str_eq` — now handled by Phase 3.5b privatization

**Re-measured 2026-08-12 (TD-OPT-05e phase 2c). Both lines are about the SEED
pipeline, and neither transfers to the velac2 one.** In `seed_injected` the claim
holds and the artifact shows it: `define internal i1 @str_eq(ptr, ptr)` beside
the runtime's `define linkonce_odr i64 @str_eq(ptr, ptr)`, which is why
`nm bazel-bin/bootstrap/stage2/velac2_bootstrap` has **two** `_str_eq`, one `t`
and one `T`. Three corrections:

1. **Phase 3.5b cannot fire in `injected_ll`.** It only downgrades a *compiled
   `linkonce_odr`* whose **return type** differs from the runtime one's. velac2
   emits `src/types/types.vl:85` as `define i64 @str_eq(i64, i64)` — `external`,
   not `linkonce_odr` — and the two return types **agree** (`i64`/`i64`) while
   the **parameters** differ (`i64,i64` vs `ptr,ptr`). A guard keyed on the
   return type is blind to a parameter disagreement.
2. **It does not need to fire.** The Vela body wins this link anyway, and every
   linked `call i64 @str_eq(i64, i64)` site matches it — which is why registering
   `str_eq` in the bridge's Pass 1c table is a **+3942-site regression** and is
   closed as a non-task. The linkage rule, the probes and the counterfactual are
   in **P-LIVE-077** (`.agents/stage2/pitfalls-live.md`), which is canonical;
   `TECH_DEBT.md` TD-OPT-05r is the debt record.
3. **"Only 2 symbols" is 3 in `injected_ll`**: `__vela_user_main`, `str_eq` and
   **`mt_worker_main`** (`src/runtime/async/executor_mt.vl`'s
   `define i64 @mt_worker_main(i64)` against
   `runtime/async/mt_shims.ll`'s `define weak i64 @mt_worker_main(i64)`). That
   one has an identical signature and the strong definition wins, so it is a
   deliberate shim override rather than a hazard — but it is a third shared
   symbol, and the count should not be quoted as two.
