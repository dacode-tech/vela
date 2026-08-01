# P30 — Diagnosis of ptr-ABI Secondary Path Failures

> **📦 ARCHIVED 2026-07-21:** This diagnosis treated `velac2_frozen` and
> the ptr-ABI secondary path as the current build configuration. The frozen
> seed is now deleted (seedless bootstrap). The analysis below is retained
> as a historical record. See [`STATUS.md`](STATUS.md) for current state.
>
> Worker: **p30-diag**  
> Status: Diagnosis complete — no fixes applied (historical)

## 1. Scope

Stage 2.1 Phase 3 is blocked by 9 test failures that appear when
`compiler_ll` is built with `velac2_frozen` (ptr-ABI) instead of
`velac2_seed` (i64-ABI). The resulting `velac2` binary is functional for
most tests but fails in specific secondary code paths.

## 2. Reproduction

1. `bootstrap/stage2/BUILD.bazel:195` was temporarily changed
   `compiler = ":velac2_seed"` → `compiler = ":velac2_frozen"`.
2. `bazel build //bootstrap/stage2:velac2 --disk_cache=` — succeeds.
3. `bazel test //bootstrap/tests/... --keep_going --disk_cache=` —
   **9 test failures** (plus a pre-existing unrelated timeout in
   `t386_net_basic`). Revert committed before writing this report.

## 3. Failure Summary (9 failing tests)

| Test                       | Category | Symptom |
|----------------------------|----------|---------|
| `t368_hir_basic`           | A        | SIGSEGV in `try_fold_int_binary` during HIR desugar |
| `t369_hir_impl_trait`      | A        | SIGSEGV in same path |
| `t370_hir_dump_names`      | A        | SIGSEGV; never reaches `print_hir_decl_names` |
| `t371_hir_skips_use_test`  | A        | SIGSEGV in same path |
| `t373_hir_multiple_fns`    | A        | SIGSEGV in same path |
| `t224_ffi_core`            | B        | `ctype void/bool/i8/...` print heap addresses (`105553167565040`) instead of tags (`0,1,17,...`) |
| `t502_channel`             | B        | `recv_result` prints `Ok(0)` where `Empty` / `Closed` expected |
| `t520_unwind`              | B        | Several `*_exact`/`*_uses_location` bool comparisons flip (string format outputs differ) |
| `t521_mmio`                | B        | `has enum normal: no` where `yes` expected (enum tag mis-read) |

**Note:** Only **5 HIR tests fail**, not 6 — `t372_hir_empty` passes (empty
decl list, never triggers the crashing path). The task’s expected set
(t368–t373) should be revised to drop t372.

## 4. Root Cause — Category A (HIR crash)

### 4.1 Observation

The task hypothesised that the bug was in `Lowerer` struct field access
(`get_decl_count`, `get_decl`, `result_decls`). This is **incorrect**. The
crash occurs *before* those helpers are reached, inside
`hir/desugar.vl::try_fold_int_binary` during `HirDesugar.run()` (called
from `main.vl:505`, before `get_decl_count()`).

lldb backtrace (on `t368`, input `fn add(a,b){return a+b}`):

```
EXC_BAD_ACCESS (address = 0x006060_02537be730)
  frame #0  velac2`try_fold_int_binary + 40   ; ldrb w20, [x19]
```

x0 at entry = `0x006060_02537be730`. Top 16 bits `0x0060` are nonzero,
i.e. **not a canonical macOS userspace pointer** — the value carries a
garbage tag byte in the high byte.

### 4.2 Mechanism: two incompatible enum ABIs are being emitted

When velac2_frozen compiles source that **uses** an enum constructor
inside a match-arm re-wrap (e.g. `HirExpr.Ident(x) => { return HirExpr.Ident(x) }`
at `bootstrap/stage2/src/hir/desugar.vl:280`), it emits:

File: `bazel-out/.../compiler_ll/bootstrap_stage2_src_hir_desugar.ll`

```llvm
declare i64 @HirExpr.Ident()                      ; 0 args, i64 return
...
%payload210 = load i64, ptr %pay.ptr209, align 8   ; extracted x
%tag211     = call i64 @HirExpr.Ident()            ; 0-arg call used ONLY to get tag
%shl212     = shl i64 %payload210, 8
%enum213    = or  i64 %shl212, %tag211             ; ← bit-packed: (payload << 8) | tag
ret i64 %enum213
```

i.e. the return is the **bit-packed encoding** `(payload << 8) | tag_byte`.

But the **definition** of the same constructor, emitted when compiling
`bootstrap/stage2/src/hir/hir.vl`, is the **heap-allocated encoding**:

File: `bazel-out/.../compiler_ll/bootstrap_stage2_src_hir_hir.ll:1076`

```llvm
define ptr @HirExpr.Ident(i64 %0) {              ; 1 arg, ptr return
  %m  = tail call ptr @malloc(sizeof(%enum.HirExpr))
  store i8 0, ptr gep(%m, 0, 0)                  ; tag
  store i64 %0, ptr gep(%m, 0, 1)                ; payload
  ret ptr %m
}
```

At link time, both symbols resolve to the heap-allocated definition. The
caller’s `call i64 @HirExpr.Ident()` therefore:

1. Invokes the 1-arg heap constructor with **no argument** (x0 is
   whatever garbage is in the register).
2. Receives back a `malloc()` pointer (low byte ≈ `0x30`, upper bits a
   valid heap address).
3. Treats that pointer as the "tag byte" via `or (payload<<8), ptr_as_i64`.

The result is a **malformed value** whose high 56 bits are `payload`
(valid) **plus** random heap-address bits, and whose low 8 bits are the
low byte of a malloc address (not the intended variant tag `0`).

### 4.3 Why it crashes in `try_fold_int_binary`

`desugar.vl:280` (`HirExpr.Ident(x) => { return HirExpr.Ident(x) }`) is
invoked for each `Ident` expression. Its caller — `fold_binary` — then
passes this corrupted value as `&HirExpr` to `try_fold_int_binary`. The
match in `try_fold_int_binary`:

```
%v.i64    = ptrtoint ptr %0 to i64
%subj.ptr = inttoptr i64 %v.i64 to ptr
%tag.ptr  = gep %HirExpr, ptr %subj.ptr, 0, 0    ; offset 0
%tag.i8   = load i8, ptr %tag.ptr                ; ← FAULT here
```

`%0` carries the corrupted value (high 56 bits = `(payload << 8)` shifted
into address space `0x0060...`) — a non-canonical pointer. The `load i8`
traps.

### 4.4 Why velac2_seed doesn’t hit this

Under velac2_seed, **the same source code** emits:

```llvm
declare i64 @HirExpr.Ident(i64)                  ; 1 arg — correct
%enum.ptr181 = call ptr @HirExpr.Ident(i64 %payload180)
ret i64 (ptrtoint %enum.ptr181 to i64)
```

i.e. it calls the heap constructor **with the payload argument**, and
returns the allocated pointer as i64. Caller / callee agree on the
heap-allocated ABI, so the value is self-consistent.

### 4.5 Secondary observation: constructor call-expression inconsistency

velac2_frozen is **inconsistent across modules**: `hir/lower_expr.vl:82`
also writes `return HirExpr.Ident(IdentHirExpr{...})` and emits the
**correct** 1-arg call (`declare i64 @HirExpr.Ident(i64)` appears in
`seed/bootstrap_stage2_src_hir_lower_expr.ll:1789`). Only the
**match-arm re-wrap** pattern is broken. Candidate trigger:
the argument expression `x` is a variable **bound by the pattern**,
not a fresh struct literal.

### 4.6 Likely fix locus

`bootstrap/stage2/src/codegen/expr.vl` (or `expr_match.vl`) — the branch
that generates the `shl/or` bit-packed enum construction. The frozen
seed compiler contains dead/legacy code that encodes payload-bearing
enums inline as `(payload<<8)|tag` and calls the constructor with **zero
args** purely to materialise the tag byte. When the linked constructor
is heap-allocated, this shortcut is incoherent.

The fix worker (**p30-hir**) should:

1. Find the codegen that emits `shl ...,8` + `or` + `call ... @EnumType.Variant()`.
2. Replace it with a real call passing the bound payload value, as
   `hir/lower_expr.vl`-style call sites already do.
3. Remove the `declare i64 @EnumType.Variant()` 0-arg forward decl; use
   the real 1-arg signature.

Suggested entry points:

- `bootstrap/stage2/src/codegen/expr_match.vl` (re-wrap in arm bodies)
- `bootstrap/stage2/src/codegen/expr.vl` (constructor call-expression)
- `bootstrap/stage2/src/codegen/expr_ctor.vl` if it exists.

Confirm with: `grep -rn 'shl .*8\|"enum\\.i64"\|enum_encode_tag' bootstrap/stage2/src/codegen/`.

## 5. Root Cause — Category B (enum tag printing)

### 5.1 Observation

`t224_ffi_core` prints `ctype void: 105553167565040` instead of `0`.
`0x6000_2034_00F0` is a heap address returned by `malloc()`.

### 5.2 Mechanism — velac2_frozen drops a seed-era optimisation

For payload-bearing enums (enums with at least one variant that carries
data), **both** compilers emit heap-allocated constructors:

```llvm
define ptr @CType.Void() {
  %m  = tail call ptr @malloc(sizeof(%enum.CType))
  store i8 0, ptr gep(%m, 0, 0)
  ret ptr %m
}
```

For no-payload variants, velac2_seed performs an **inlining
optimisation** at the call site. In `vela_type_name_to_c` (from
`ffi/types.vl:348`), the branch `return CType.Void` is compiled to:

```llvm
; velac2_seed (works):
then:
  ret i64 0                           ; ← inline tag, no heap call
```

velac2_frozen does **not** inline; it emits:

```llvm
; velac2_frozen (broken):
then:
  %enum.ptr = call ptr @CType.Void()  ; heap allocation
  %enum.i64 = ptrtoint ptr %enum.ptr to i64
  ret i64 %enum.i64                   ; ← returns heap pointer, not tag
```

File: `bazel-out/.../compiler_ll/bootstrap_stage2_src_ffi_types.ll:2128`.

Downstream code (`println("{ct_void}")`) formats the returned i64 as a
decimal number; the user sees the pointer address.

### 5.3 Why ArenaPolicy works but CType breaks

`ArenaPolicy` has **no payload variants**; it is a pure-tag enum
represented uniformly as i64. Both compilers emit `ret i64 0/1/2`.

`CType` has payload variants (`Ptr`, `FuncPtr`, `Array`, `Struct`,
`Opaque`); its no-payload variants (`Void`, `Bool`, `I8`, …) are in the
"hybrid" ABI. velac2_seed treats the tag-only construction as a
pure-tag store; velac2_frozen does not.

### 5.4 Impact on t502, t520, t521

Same pattern applies:

- `t502_channel`: `ChannelRecv` result is an enum with both payload
  (`Ok(T)`) and no-payload (`Empty`, `Closed`) variants. When the code
  returns `Empty`, velac2_frozen heap-allocates; the caller’s match
  extracts low byte of the pointer as tag, which happens to match
  `Ok(0)`’s tag in many cases (heap addresses frequently end in 0).
- `t520_unwind`: format-helper string comparisons flip because enum
  equality is done via tag and the tag byte disagrees.
- `t521_mmio`: `has enum normal` reads an `Option<TypedEnum>` where
  `None` is a no-payload variant. `None` is heap-allocated, so
  downstream `is_some()` check (`tag != 0`) always succeeds, reversing
  the yes/no output.

### 5.5 Not in `vela_build_struct_gep`

The task hypothesised the bug was in
`codegen/expr_match.vl:69-204::vela_build_struct_gep`. That function
reads the tag byte correctly when given a valid heap pointer; inspecting
the emitted match IR confirms the GEP offset is 0 and load size is i8 —
identical to the seed compiler’s output. The bug is **upstream** — in
the **construction** of the enum, not its match.

### 5.6 Likely fix locus

`bootstrap/stage2/src/codegen/expr.vl` — the `EnumType.Variant` (no-arg)
call-expression path. It must recognise no-payload variants of
payload-bearing enums and emit `i64 <tag>` directly instead of calling
the heap constructor.

Search anchors:

- `grep -rn "enum_is_unit_variant\|no_payload_variant" bootstrap/stage2/src/codegen/`
- `grep -rn 'call ptr @.*\.Void\|ctor.*unit' bootstrap/stage2/src/codegen/`
- `bootstrap/stage2/src/codegen/ctor.vl` if present.

The **fix worker (p30-enum)** should:

1. Locate the code that decides heap-allocate vs inline-tag for
   constructor call expressions.
2. Ensure no-payload variants of payload-bearing enums inline the tag
   as `i64 <N>` in a context where the enum value is consumed as an
   integer / returned by value.
3. Keep the heap constructor definitions (they are still correct for
   payload variants).

## 6. Categories A and B share a single root class

Both bugs are instances of: **velac2_frozen emits enum constructor call
expressions with an encoding that disagrees with the linked
constructor-definition ABI**.

| Case | Frozen emits | Linked definition | Result |
|------|--------------|-------------------|--------|
| A    | `shl (payload<<8) \| call i64 @Ctor()` bit-pack, 0 arg | Heap-alloc 1-arg `ptr` | garbage hi bits → SIGSEGV in match |
| B    | `call ptr @Ctor()` (no payload var) | Heap-alloc 0-arg `ptr` | returned pointer printed / mis-matched |

A single codegen audit in `bootstrap/stage2/src/codegen/expr*.vl` can fix
both families.

## 7. Additional Findings

- The task’s claim that "both seed compilers produce byte-identical
  `.vl → .ll` output" is **not currently true**. Running
  `velac2_seed` vs `velac2_frozen` on `bootstrap/stage2/src/hir/desugar.vl`
  produces 3704 vs 4569 lines of IR respectively. velac2_frozen emits
  ptr-typed signatures, MIR diagnostics, debug info, and the broken
  enum-constructor encoding. A separate fixed-point sweep is needed
  after Phase 3.

- The 0-arg `declare i64 @HirExpr.<Variant>()` pattern appears in the
  frozen seed itself (`bootstrap/stage2/seed/bootstrap_stage2_src_hir_desugar.ll:3119`
  and sibling files). This means the bug is **present in the frozen
  seed** and will reappear on every self-host until the codegen is
  fixed. Refreshing the frozen seed without fixing codegen will NOT
  help.

- `t372_hir_empty` **passes** because an empty file produces an empty
  `decls` list; neither `desugar_decl` nor the crashing re-wrap path
  is ever entered. This test is a useful canary: it confirms that
  `main.vl:487-519`, `Lowerer.new()`, `get_decl_count()` and
  `print_hir_decl_names` (for zero decls) all work correctly under
  ptr-ABI. The task’s suspicion of the Lowerer struct layout can be
  **ruled out**.

- No other test beyond the 9 listed was found to regress under
  `velac2_frozen`. `t386_net_basic` timing out is unrelated (same
  behaviour under both seed configurations).

## 8. Next Steps

### For `p30-hir` (Category A — HIR crash)

1. Locate the IR-emitting code that produces
   `call i64 @EnumType.Variant()` + `shl ..,8` + `or` in
   `bootstrap/stage2/src/codegen/expr*.vl`. Most likely in the
   constructor-call expression path, not in `expr_match.vl`.
2. Replace with a normal 1-arg call that passes the payload value,
   matching the IR already generated by `hir/lower_expr.vl`-style
   direct constructions.
3. Ensure forward declarations of payload constructors use the correct
   `declare ptr @EnumType.Variant(i64)` signature, not the zero-arg
   `i64` form.
4. Rebuild `velac2` via `velac2_frozen`, rerun t368–t373.

### For `p30-enum` (Category B — enum tag printing)

1. In `bootstrap/stage2/src/codegen/expr.vl` (or wherever constructor
   call expressions are handled), add / restore the
   "no-payload-variant-of-payload-enum → inline i64 tag" path that
   velac2_seed performs.
2. Validate that the emitted IR for `return CType.Void` becomes
   `ret i64 0` instead of `call ptr @CType.Void()` + `ptrtoint`.
3. Rerun t224, t502, t520, t521.

### Ordering

Fixes A and B are **independent** and can land in parallel. Both
converge on the same file (`codegen/expr.vl`); coordinate via PR
review, or have one worker land first and rebase the second.

### Verification checklist after fixes

1. `bazel build //bootstrap/stage2:velac2 --disk_cache=` (with `compiler = ":velac2_frozen"`).
2. `bazel test //bootstrap/tests:{t368..t373,t224,t502,t520,t521}`.
3. Full sweep: `bazel test //bootstrap/tests/... --keep_going`.
4. Compare IR: `diff bazel-out/.../compiler_ll/bootstrap_stage2_src_hir_desugar.ll` between seed and frozen builds — should converge toward byte-identical (or at least functionally equivalent) output.
5. Revert `BUILD.bazel:195` to `:velac2_seed` before committing; the
   switch to `:velac2_frozen` is Stage 2.1 Phase 4.

## 9. Artefacts

- `tmp/ir_seed/desugar.ll`, `tmp/ir_frozen/desugar.ll` — side-by-side IR
  for the crashing function.
- `tmp/ir_seed/types.ll` — velac2_seed IR for `ffi/types.vl` (shows
  `ret i64 0` for `CType.Void`).
- `bazel-out/darwin_arm64-fastbuild/bin/bootstrap/stage2/compiler_ll/
  bootstrap_stage2_src_ffi_types.ll:2128` and
  `bootstrap_stage2_src_hir_desugar.ll:1434-1448` — broken frozen IR.
- `bootstrap/stage2/seed/bootstrap_stage2_src_hir_hir.ll:1076` — correct
  heap-allocated constructor definition.
- `bootstrap/stage2/seed/bootstrap_stage2_src_hir_desugar.ll:3119` —
  broken 0-arg declaration inside the frozen seed itself.

## 10. Addendum — Category B revision (post-p30-hir)

The p30-hir fix worker empirically tested the Category B prescription
("inline no-payload variants of payload enums as `ret i64 <tag>`") and
found it **regresses 4 other tests**: `t408`, `t419`, `t470`, `t471`.

Root cause of the regression: under typed ABI, internal callers that
receive a payload-enum value expect it to be a valid `ptr` they can
deref for tag + payload. Inlining `Shape.None` as `ret i64 0` yields
`null` when viewed as a pointer, so any downstream GEP on it segfaults.

Consequence: Category B is **not** a codegen fix as prescribed in §5.6.
It is either:
- A test-side ABI declaration mismatch (tests extern-declare stage2
  functions with `i64` return, but typed ABI returns `ptr`), or
- A representation-level ABI change that needs a distinct integer
  carrier for "tag-only observable" enum values at selected boundaries.

Follow-up is tracked as `p30-catB`. The initial 5-test fix
(Category A) landed under the `p30-hir` task despite the diagnosis
having merged both categories.

### 10.1 p30-catB Resolution (post-review)

The `p30-catB` test-side patch lands with the following behavior
under the currently-seeded compiler:

**Tests unblocked** (under `compiler = ":velac2_frozen"`): all 9
originally-failing tests (t368, t369, t370, t371, t373, t224, t502,
t520, t521) pass. Tests that regressed in the §10 original attempt
(t408, t419, t470, t471) remain passing.

**Known seed FP drift:** the following two files in `bootstrap/stage2/seed/`
no longer byte-match what `velac2_self` would produce from the updated
source, because of new comments/`fn strlen`/helper:
- `bootstrap_stage2_src_ffi_types.ll`
- `bootstrap_stage2_src_types_mmio.ll`

These are not re-frozen in this patch. Rationale: the imminent Stage 2.1
seed swap refreshes every `.ll` in `seed/`. `bazel test
//bootstrap/tests:repro_all` remains green (7/7) — none of the
fixed-point tests inspect these two files byte-for-byte.

**Newline-escape discrepancy between seed and frozen:** while writing
t520 assertions, empirical probing showed velac2_seed emits `\n` inside
interpolated template strings as 2 chars (`\`, `n`, i.e. `c"\\n"` in
LLVM IR), whereas velac2_frozen correctly emits a single `0x0A`. The
tests work around this with a triple-quoted-newline constant plus a
length-floor fallback; see
`bootstrap/tests/stage2/t520_unwind.vl:148-183` for the canonical
pattern and a `TODO(p30-catB-followup)` to drop the fallback after
seed refresh.
