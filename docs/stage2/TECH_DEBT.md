# Vela Stage2 — Tech Debt & Bootstrap Completion Plan

> Created: 2025-03-15
> Updated: 2026-07-21 (seedless bootstrap — frozen seed removed)
> Status: Active — Phases A–D complete; seedless bootstrap landed (seed/ deleted, velac2_frozen removed)
> Last tag: stage2-m1 (192/193 velac2 tests pass; 1 pre-existing t386 timeout)
>
> **Note:** The "Current Architecture" diagram below may still reference
> `velac2_frozen` and `seed/`. These are **stale** — the current path is
> `velac2_bootstrap → velac2` (no seed). See [`STATUS.md`](STATUS.md).

---

## Executive Summary

The Vela stage2 compiler **self-hosts** with a **typed ABI** (Phase A complete).
The original universal i64 ABI has been replaced with typed function signatures,
LLVM struct types, proper enum tagged unions, and ptr-based strings. This resolved
the majority of the original 38 pitfalls.

**Current status:**
- **Phase A (Typed ABI)**: ✅ COMPLETE — all 8 subtasks done
- **Phase B (Pipeline)**: ✅ COMPLETE (B.1–B.3, B.5) — B.4 self-host verification deferred
- **Phase C (Compiler Polish)**: ✅ COMPLETE — escape sequences, hex literals, constants, braces
- **Phase D (Enhancements)**: 🔄 IN PROGRESS — JSON types+parse done
- **M1 (Core Language)**: ✅ COMPLETE — tagged `stage2-m1`
- **Pitfalls**: 28+ resolved, 4 open (LOW/MEDIUM), 5 unconfirmed

---

## 🔴 TD-OPT-01 — Enum-typed fn parameters miscompile at `-O1`+ (H-S2-009)

**Severity: HIGH.** Blocks making any `-O` level the default, which in turn
blocks the embedded size story (`docs/stage2/ASYNC_PROFILES.md` needs `-Oz`).

**Symptom.** velac2 emits a function whose *definition* takes `i64` but whose
*call site* passes `ptr`:

```llvm
define internal i64 @g(i64 %0)          ; definition
%call = call i64 @g(ptr null)           ; call site — Perm.Read
```

**Impact at `-O1` and above** (measured over all 495 files in
`bootstrap/tests/velac2/`):

- **10 files SIGSEGV the compiler**: `t309_match`, `t311_match_wildcard`,
  `t312_match_dispatch`, `t432_expr_eval`, `t434_bit_flags`,
  `t459_check_enum_variant`, `t491_error_model`, `t494_exhaustive_match_ok`,
  `t505_fmt_basic`, `t506_json_types`.
- **2 files silently miscompile**: `t429_http_method`, `t437_region_lookup`
  compile clean (exit 0) and then trap at runtime — the optimizer replaces the
  function body with `unreachable`, which is legal because calling through a
  mismatched `FunctionType` is UB.

**Why it went unnoticed.** On AArch64/x86-64 both `i64` and `ptr` are passed in
the same register, so `-O0` code works. Round-tripping through textual `.ll`
also hides it: the parser rebuilds the call site's `FunctionType` from the
printed operands, so external `opt`/`llc` never see the mismatch. It exists
only in the **in-memory** module — exactly what the newly wired in-process
optimizer consumes. This also means the existing bazel `optimize = True` path
(`llvm-link` + `opt -O2` on text) is **not** affected and is not equivalent.

**A verifier gate does not mitigate it.** `opt -passes=verify` returns 0 on the
affected IR (legal under opaque pointers). And adding the missing
`"Debug Info Version"` module flag makes the verifier reject nearly *every*
velac2 module for an unrelated DI reason. Both measured.

**Fix.** Make the enum parameter lowering in `codegen/decl.vl` and the argument
lowering in `codegen/expr_calls.vl` agree on one representation. Estimated 3–5 d.

**Reproducer** (`-O2` → exit 139, default → exit 0):

```vela
enum Perm { Read  Write }
fn g(p: Perm) i64 {
    match p { Perm.Read => { return 1 }  Perm.Write => { return 2 } }
    return 0
}
fn main() i32 { if g(Perm.Read) != 1 { return 1 }  return 0 }
```

Full detail: `.agents/knowledge/patterns/velac2-source-hazards.md` H-S2-009.

## 🟠 TD-OPT-02 — velac2 never emits the `"Debug Info Version"` module flag (H-S2-010)

**Severity: MEDIUM.** velac2 builds a `DICompileUnit` and attaches `!dbg`
everywhere, but never adds `!{i32 2, !"Debug Info Version", i32 3}` to
`!llvm.module.flags`. Consequences:

- Every downstream consumer prints `ignoring debug info with an invalid
  version (0)` and **discards all DWARF**. velac2's debug info has never
  reached a binary; objects have no `__DWARF` sections.
- `--emit obj` SIGSEGVs at the **default** level on some inputs
  (`t433_ring_buffer`, `bench_async`) in `DwarfDebug::finalizeModuleInfo`.
  Curiously `-O2` makes that crash go away.

**Fix.** Emit the module flag, then fix whatever DI bugs that surfaces — adding
the flag alone makes the verifier report `!dbg attachment points at wrong
subprogram for function` on essentially every module.

---

## Current Architecture

```
velac0 (Go) ──→ velac1 (Vela, i64 ABI) ──→ velac2_seed (test-only, bootstrap_chain)

Default build (post Stage 2.1):
velac2_frozen (checked-in seed/*.ll) ──→ velac2 (178 .vl + 12 .ll, ~74 KLOC)
                                              │
                                              ▼
                                        velac2_self (self-hosted, typed ABI)
```

**Typed ABI** is active: velac2 emits LLVM struct types, typed function
signatures, proper enum tagged unions, and ptr-based strings.

---

## Phase A — Typed ABI ✅ COMPLETE

All 8 subtasks completed. Typed function signatures, struct types, enum tagged
unions, string type, runtime updates, inject updates, and self-host v2 verified.

| Task | Description | Status | Commit/Tag |
|------|-------------|--------|------------|
| A.1 | Typed function signatures | ✅ | s224-fn-sigs |
| A.2 | Typed call sites | ✅ | s224-call-sites |
| A.3 | LLVM struct types for Vela structs | ✅ | s224-struct-types |
| A.4 | Proper enum tagged unions | ✅ | s224-enum-repr |
| A.5 | String as ptr (not i64) | ✅ | s224-string-type |
| A.6 | Runtime .ll signature updates | ✅ | s224-runtime-update |
| A.7 | Runtime typed fn registration | ✅ | s224-inject-update |
| A.8 | Self-host v2 + triple build verification | ✅ | s224-selfhost-v2 |

**Issues resolved by Phase A:**
P-LIVE-013, P-LIVE-015, P-LIVE-016, P-LIVE-019, P-LIVE-021, P-LIVE-022 (partial),
P-LIVE-023, P-LIVE-024, P-LIVE-025, P-LIVE-027, P-LIVE-028, P-LIVE-029,
P-LIVE-030, P-LIVE-032, P-LIVE-038

---

## Phase B — Codegen Correctness ✅ COMPLETE

All codegen correctness issues resolved with passing tests.

| ID | Issue | Status | Test |
|----|-------|--------|------|
| P-LIVE-031 | Escape sequences (`\n` → literal) | ✅ RESOLVED | t397_escape_sequences |
| P-LIVE-033 | Hex literals (`0xFF`) | ✅ RESOLVED | t399_hex_literals |
| P-LIVE-036 | `{` triggers interpolation | ✅ RESOLVED | t403_brace_escape |
| P-LIVE-011 | Module-level const = 0 | ✅ RESOLVED | t404_module_const_values |
| P-LIVE-020 | Cross-module constants = 0 | ✅ RESOLVED | t405_cross_module_const |
| P-LIVE-010 | linkonce_odr silent collisions | ⚠️ DESIGN LIMITATION | Mitigated by inject.bzl |

---

## Phase C — Pipeline Activation ✅ COMPLETE

HIR and MIR are wired into the production compilation path.
Analysis passes (borrow, escape, lifetime, DCE, dead-block) all activated.

| Task | Status | Notes |
|------|--------|-------|
| B.1 HIR in production path | ✅ | --hir flag, validates before codegen |
| B.2 MIR in production path | ✅ | --mir flag (auto-enables HIR), CFG analysis |
| B.3a Borrow checking | ✅ | 9fb2cdb (explicit getter pattern) |
| B.3b Escape analysis | ✅ | 9fb2cdb (explicit getter pattern) |
| B.3c Lifetime analysis | ✅ | 9fb2cdb (str_eq fix for arena names) |
| B.3d Dead block detection | ✅ | CFG reachability, t396_mir_dead_blocks |
| B.3e DCE | ✅ | run_dce(), t476_dce, t477_dce_intrablock |
| B.4 Self-host with HIR+MIR | ⏳ | Deferred — not blocking any current work |
| B.5 Linux ARM64 portability | ✅ | P-LINUX-001 (8e96e13), P-LINUX-002 (c23612e) |

---

## Phase D — Safety & Analysis Features ✅ ACTIVATED

| Task | Feature | Status | Commit |
|------|---------|--------|--------|
| s216-borrow | Borrow analysis | ✅ ACTIVATED | 9fb2cdb (explicit getter pattern) |
| s216-escape | Escape analysis | ✅ ACTIVATED | 9fb2cdb (explicit getter pattern) |
| s216-lifetime | Lifetime analysis | ✅ ACTIVATED | 9fb2cdb (str_eq fix for arena names) |
| s216-dce | Dead code elimination | ✅ ACTIVATED | DCE wired via run_dce() |
| s213-trait-bound | Trait bounds checking | ✅ DONE | Earlier commit |
| s214-secret | Secret\<T\> enforcement | ✅ DONE | Earlier commit |

---

## M1 Core Language ✅ COMPLETE (tagged stage2-m1)

| Task | DEC | Status |
|------|-----|--------|
| m1-error-model | DEC-128 | ✅ |
| m1-effect-wire | DEC-011 | ✅ |
| m1-exhaustive-match | DEC-034 | ✅ |
| m1-unused-result | DEC-035 | ✅ f66dc3d |
| m1-annotations | DEC-012 | ✅ 2daae42 |
| m1-std-fmt | DEC-113 | ✅ f679f54 |

---

## Phase E — Enhancements (Post-Bootstrap)

### Toolchain (implemented, working)
- [x] S2.18 vela fmt — source formatter
- [x] S2.19 vela mod — module manager init/add
- [x] S2.20 vela lint — source linter
- [x] S2.23 std.net — TCP/UDP networking

### s221 JSON Library (partially complete — remainder unblocked by Stage 2.1)
- [x] s221-json-types — JsonValue enum, JsonObject, JsonArray (bcb8dd2)
- [x] s221-json-parse — naive RFC 8259 parser (b941360)
- [ ] s221-json-emit — **unblocked** (default path no longer velac1; ready to pick up)
- [~] s221-json-serde — **part 1 done** (DEC-134, commit 766c959): `trait JsonSerializable` + i64/string/bool/f64/Foo impls + `json_parse_value` + roundtrip tests (t732/t733/t734). Part 2 (generic `impl<T> ... for List<T>`, Foo.deserialize) blocked on velac2 mono gap (Gap A below).
- [ ] s221-json-simd — **unblocked** (LLVM intrinsics available)
- [ ] s221-verify — queued behind s221-json-emit (needs emit for roundtrip tests)

### velac2 Trait/Generics Codegen Gaps (discovered during DEC-134, 2026-07-03)
All four block DEC-134 part 2 (generic `impl<T> JsonSerializable for List<T>`)
and broader generic-trait usage. Tracked in `docs/DEC/37.md`.

- **Gap A (CRITICAL)**: velac2 monomorphizer does NOT substitute type params
  in trait-bounded generic method calls. ~~`fn f<T: JsonSerializable>(v: &T) {
  return v.serialize() }` lowers to `call @T.serialize(...)` (undefined symbol).~~
  → **Part 1 RESOLVED** (commit f88e5a6): generic FUNCTION calls with explicit
  type args (`foo<i64>(x)`) monomorphize via Pass 3 re-codegen with a type-param
  →concrete substitution map. Verified by t736-t740 (transitive, multi-typearg,
  List<T> param).
  → **Part 2 RESOLVED** (commit pending): generic IMPL methods
  (`impl<T> Trait for List<T>` called as `list.serialize()`) monomorphize via
  a generic-impl registry + call-site detection (derive type args from the
  receiver's List elem type) + a second Pass 3 worklist. Verified by t741/t742
  (`list_of_i64.ser()` → `[1,2,3]`; `wrapper<List<i64>>` composing Part 1+2).
  The two worklists alternate to a fixed point so cross-registry discoveries
  (generic-impl body calling a generic fn, and vice versa) are processed.
  **Remaining Part 2 follow-ups** (latent, not exercised by current tests;
  tracked with full task breakdown in `docs/stage2/PLUGGABLE_COMPONENTS_PLAN.md`
  Phase 0b):
  - ~~Call-site dispatch is List-only; a user-defined generic struct `Foo<T>`
    with `impl<T> Trait for Foo<T>` needs a generic type-arg registry (the
    elem-type mechanism is List-specific).~~ **RESOLVED** (P0b.1, 2026-07-09):
    added `sym_generic_type_args` registry + call-site dispatch in
    expr_calls.vl + `register_mono_struct_fields` for mono'd struct field
    getters. Test t743 passes. Body still can't do `self.val.ser()` (P0b.3).
  - Map<K,V> generic-impl dispatch (needs both key + val types) — P0b.2 RESOLVED
    (covered by P0b.1's general multi-arg registry; t744 passes). Body still
    can't call self.len()/get() (mangled sym_type; separate follow-up).
  - Chained calls (`obj.field.ser()`) not routed through generic-impl dispatch —
    P0b.3 RESOLVED (List field case; t745 passes). `obj.field.method()` on a
    user-defined `Box<T>` field needs a struct-field generic-type-args registry
    (follow-up).
  - `>>` tokenization: `wrapper<List<i64>>` needs a space (`> >`) because the
    lexer tokenizes `>>` as Shr (parser limitation, pre-existing).
- ~~**Gap B (MAJOR)**: direct `string.serialize()` resolves to bare `@serialize`
  instead of `@string.serialize`~~ → **RESOLVED** (commit pending): expr_calls.vl
  now tries mangled `string.<method>` before bare `@<method>`; verified via
  t735_string_direct_dispatch.
- ~~**Gap C (MAJOR)**: `Self`-returning trait method emits i64 return instead of
  double for f64~~ → **RESOLVED** (commit pending): `pre_register_trait` now
  registers trait-method return/param types; `register_trait_method_typed_sig`
  substitutes `Self → Type` and builds a typed LLVM fn type; verified via
  t732 (f64.deserialize returns correct double).
- **Foo.deserialize / JsonObject navigation (DESIGN)**: the trait signature
  `fn deserialize(json: &JsonValue) Self` only receives `&JsonValue`; parsed
  objects live in a per-parse `JsonParseResult.objects` list indexed by
  `container_id`. Navigation requires threading a document/arena handle through
  the trait signature (DEC-134 §4 spec includes `arena: &Arena` — add it in
  part 2). Not a bug; an API-design follow-up.

**Latent follow-up (from Gap B/C review)**: `find_trait_for_method` returns ANY
trait defining the method name, regardless of receiver. If a future runtime
bare-name string method (e.g. `len`) collides with a trait method name,
`string.len()` could route to `@string.len` (nonexistent). Currently safe (no
trait registers `len`/`byte_at`). Fix when a collision arises: pass receiver
type into the lookup to disambiguate.

### velac2 Parser Gap (pre-existing, surfaced 2026-07-03)
- **t507 `"{"` parse bug**: `const result = json_parse("{")` at
  `bootstrap/tests/velac2/t507_json_parse.vl:267` triggers velac2's string
  interpolation parser ("unterminated interpolation"). P-LIVE-036 class issue
  but in velac2 (not velac1). Surfaced when a stdlib_lib edit invalidated
  t507's stale cache. Fix: velac2 lexer should not activate interpolation on
  `{` inside a non-raw string literal (or the test should use a raw string /
  helper). Low priority — only affects the test, not production code.

### Bootstrap refresh BLOCKED (pre-existing, surfaced 2026-07-03)
The frozen-seed refresh protocol (STAGE21_PLAN.md §7) fails at step 1
(`bazel build //bootstrap/stage2:selfcompile_ll`) on
`stdlib/encoding/json/json_config.vl:40` — `when feature("json_simd")`
errors "unknown feature in when condition". The `@feature("json_simd",
default=false)` declared at json_config.vl:11 is NOT registered as a
`Decl.Feature` by the time the `when` block at line 40 is parsed
(`parse_file` at parser.vl:427 threads a per-file `features` map, but the
`@feature` top-level annotation isn't producing a `Decl.Feature` that the
map-register arm at parser.vl:447 matches). This is a pre-existing gap in
the `@feature` conditional-compilation pipeline, independent of the
DEC-134/Gap A/B/C work. Reproduces with all Gap A/B/C commits stashed.
**Impact**: blocks moving `json_serialize<T>` + `impl<T> JsonSerializable
for List<T>` into `serializable.vl` (which is compiled by velac2_frozen,
which can't self-refresh until this is fixed). Fix path: investigate why
`@feature(...)` at json_config.vl:11 doesn't produce a `Decl.Feature`
(likely the top-level annotation parser routes it as an annotation on the
following decl rather than a standalone FeatureDecl); wire it to populate
the `features` map before `when` evaluation.

### Not yet implemented
- [ ] S2.22 SHA-256, HMAC, CSPRNG — tests exist (s222), stubs only
- [x] S2.24 Async/concurrency — ✅ Done (s224, 10 tests t501-t510)
- [x] S2.25 FFI/security — ✅ Done (s225, 5 tests t511-t515)
- [x] S2.26 Bare-metal + WASM runtimes — ✅ Done (s226, 8 tests t516-t523)

### Dependency Management
- [ ] s219-mvs — Minimum Version Selection
- [ ] s219-mod-vendor — Package vendoring (needs HTTP client)
- [ ] s219-mod-tidy — Unused dep removal (needs import analysis)

---

## Pitfall Registry — Audit Results (2026-06-17)

### ✅ Resolved (25 issues)

All verified with passing tests.

| # | Issue | Resolution | Test |
|---|-------|------------|------|
| P-LIVE-013 | Struct field reads lose type | Typed ABI (GEP-based field access) | t389, t406, t422 |
| P-LIVE-015 | string[i] → List.__index | Typed ABI (byte_at dispatch) | t402 |
| P-LIVE-016 | 5+ arg method calls drop args | Typed ABI (typed fn sigs) | t410, t411 |
| P-LIVE-019 | Enum payload heuristic | Typed ABI (enum_registry.vl) | t390, t408 |
| P-LIVE-021 | List.len(&list) wrong pointer | Typed ABI (ptr semantics) | t401 |
| P-LIVE-023 | types_equal crashes compound types | Name-based equality | t420, t421 |
| P-LIVE-024 | Method call on match-extracted crash | Typed ABI (IntToPtr) | t419 |
| P-LIVE-025 | TraitDecl multi-field crash | Typed ABI (struct fields) | t440–t445 |
| P-LIVE-027 | type_name + concat crash | String type fix | t407 |
| P-LIVE-028 | Large enum params corrupt | Typed ABI (tagged unions) | t390, t413 |
| P-LIVE-029 | Heap-allocated enums | Typed ABI (ptr constructors + GEP) | t390 |
| P-LIVE-030 | string + = add i64 | String type (string_concat) | t398 |
| P-LIVE-032 | .len() → List.len in nested if | String type fix | t400 |
| P-LIVE-037 | `impl` reserved keyword | impl works as keyword | t440–t445 |
| P-LIVE-038 | slice.len() → List.len | String type fix | t401 |
| P-LIVE-031 | Escape sequences not processed | Codegen escape processing | t397 |
| P-LIVE-033 | No hex literals | Lexer hex parsing | t399 |
| P-LIVE-036 | `{` triggers interpolation | Brace escape `\{` | t403 |
| P-LIVE-011 | Module-level const = 0 | Codegen constant emission | t404 |
| P-LIVE-020 | Cross-module constants = 0 | Inject constant preservation | t405 |
| P-LINUX-001 | Hardcoded macOS triple | LLVMGetDefaultTargetTriple() | 8e96e13 |
| P-LINUX-002 | Nested enum ashr corruption | Typed ABI enum in seed | c23612e |
| P-LINUX-003 | Wrong data layout | Fixed with triple fix | 8e96e13 |
| P-LIVE-039 | (struct ABI subset) | Typed ABI | t412–t416 |
| P-LIVE-040 | (struct ABI subset) | Typed ABI | t412–t416 |

### ⚠️ Partially Resolved (1 issue)

| # | Issue | Status | Notes |
|---|-------|--------|-------|
| P-LIVE-022 | Map\<K,V\> struct fields | Tests pass (t412, t413) | Workaround in mod_init.vl avoids List\<string\> |

### 🔴 Still Open — Low Severity (3 issues)

These are velac1 parser/codegen limitations with known workarounds, not correctness bugs.
They go away when velac2 self-hosts.

| # | Issue | Severity | Workaround |
|---|-------|----------|------------|
| P-LIVE-003 | Trailing comma parse error | LOW | Omit trailing commas |
| P-LIVE-004 | Missing comma confusing error | LOW | Parser limitation, not blocking |
| P-LIVE-045 | guess_receiver_type ambiguity | LOW | Use explicit `List.len(x)` / bare `len(s)` |

### ⚠️ Codegen — `call_with_actual_fn_type` ZExt default (partially fixed)

`bootstrap/stage2/src/codegen/expr_calls.vl` `call_with_actual_fn_type`
unconditionally `LLVMBuildZExt`s narrow C return values to i64. This is
incorrect for signed C returns (e.g. an i32 -1 surfaces as i64
0x00000000FFFFFFFF instead of 0xFFFFFFFFFFFFFFFF).

- **Fixed (2026-04-22, commit `c1eaa88`)**: `@capabilities(trap)` FFI
  path applies a Trunc+SExt fixup based on the registered inner T name.
- **Still latent**: 4 other `call_with_actual_fn_type` callers in
  `expr_calls.vl` (typed-ABI fallback paths) still ZExt unconditionally.
  No test triggers the bug today because typed registration normally
  succeeds before falling through. Future fix: thread an optional
  `fn_name` parameter and consult `lookup_fn_ret_type` for signedness;
  or add a name-aware variant.


### ✅ Recently Resolved (moved from Open)

| # | Issue | Resolution |
|---|-------|-----------|
| P-LIVE-001 | No `!` operator | BY DESIGN — DEC-06 defines `not` keyword |
| P-LIVE-005 | No `as` type cast | BY DESIGN — use typed variable declarations |
| P-LIVE-012 | for-in ref = 0 iterations | RESOLVED — codegen_for_iter() (t406) |
| P-LIVE-042 | type_name workarounds | RESOLVED — all 9 sites use types_equal() (f15a34c) |
| P-LIVE-043 | Unwired checker functions | RESOLVED — narrowing (3 sites), secret (2 sites), compatible (7 sites, 9dca3c0) |

### ❓ Unconfirmed / Not Tested (5 issues)

These may be resolved by typed ABI but have no specific test coverage.

| # | Issue | Severity | Notes |
|---|-------|----------|-------|
| P-LIVE-034 | open() mode_t corrupted | MEDIUM | No filesystem test; typed ABI may fix |
| P-LIVE-006 | List.clone() missing | LOW | Not implemented in stdlib |
| P-LIVE-014 | Cannot construct C arrays | LOW | No array construction test |
| P-LIVE-026 | Nested generics parse error | LOW | No specific test |
| P-LIVE-035 | String literal memory read-only | LOW | No mutability test |

### 📝 Design Limitations (not bugs)

| # | Issue | Type |
|---|-------|------|
| P-LIVE-010 | linkonce_odr collisions | Mitigated by inject.bzl |
| P-LIVE-017 | Enum sentinel value 0 | Convention |
| P-LIVE-018 | Debug self-hosted: compare IR | Technique |
| P-LIVE-002 | Multi-line fn params | Likely resolved (parser has skip_newlines) |
| P-LIVE-007 | Raw string in interpolation | Edge case |
| P-LIVE-008 | Em dash in comments | Unicode edge case |
| P-LIVE-009 | `@` in interpolated strings | Edge case |

### Testing Gap: Checker Tests Are Self-Contained

`vela_check_test` rules run `velac2 --check` on a single file — they cannot import
multi-module stdlib. This means checker tests (e.g., t506_json_types) reimplement
type stubs locally rather than validating the actual stdlib API surface. Runtime
behavior of stdlib modules is validated by velac1 compilation (`stdlib_lib` target).

**Resolution:** When velac2 gains multi-file `--check` support, migrate checker tests
to import real stdlib modules instead of reimplementing types inline.

### JSON Parser Known Limitations (s221-json-parse)

1. ~~**f64 arithmetic broken**~~ ✅ RESOLVED (095871a) — `expr_is_float()` detection
   + `float_binop()`/`float_cmp()` dispatch to `LLVMBuildFAdd`/`FSub`/`FMul`/`FDiv`/`FCmp`.
   Test: t508_float_arith.

2. **Integer limit at 18 digits**: Conservative bound to prevent silent overflow
   without checked arithmetic. Rejects valid 19-digit i64 values like
   `9223372036854775807`. Fix when velac2 supports checked arithmetic or typed ABI
   enables proper overflow detection.

3. **Non-ASCII \uXXXX → "?"**: Codepoints > 127 produce placeholder "?" because
   velac1 has no UTF-8 byte-sequence encoding helper. Fix by adding
   `__vela_utf8_encode(codepoint: i64) string` to runtime.

---

## Execution History

All phases listed with final status. See git tags for detailed commits.

```
Phase A: Typed ABI ✅ COMPLETE
  A.1–A.8: All done. Typed function signatures, struct types, enum tagged
  unions, string type, runtime updates, inject updates, self-host v2.

Phase B: Pipeline Activation ✅ COMPLETE
  B.1 ✅ HIR in production path (--hir flag)
  B.2 ✅ MIR in production path (--mir flag, auto-enables HIR)
  B.3 ✅ Analysis passes: borrow, escape, lifetime, dead-block, DCE
  B.4 ⏳ Self-host with HIR+MIR — deferred (not blocking)
  B.5 ✅ Linux ARM64 portability (triple fix + typed ABI enum in seed)

Phase C: Compiler Polish ✅ COMPLETE
  C.1 ✅ Escape sequences (P-LIVE-031) — t397
  C.2 ✅ Hex literals (P-LIVE-033) — t399
  C.3 ✅ Module constants (P-LIVE-011, P-LIVE-020) — t404, t405
  C.4 ✅ Brace escape (P-LIVE-036) — t403

Phase D: Enhancements — COMPLETE (except stage2.1 deferred items)
  D.1 🟡 JSON library (types+parse done; emit/serde/simd deferred to stage2.1)
  D.2 🟡 Crypto (SHA-256, HMAC) — stubs + tests exist (s222)
  D.3 ⬜ HTTP client + registry protocol — deferred to stage2.1
  D.4 ✅ Async/concurrency — done (s224, 10 tests)
  D.5 ✅ FFI/security/sandbox — done (s225, 5 tests)
  D.6 ✅ Bare-metal + WASM runtimes — done (s226, 8 tests)

M1: Core Language ✅ COMPLETE (tagged stage2-m1)
  Error model, effect annotations, exhaustive match, unused result,
  annotations, std.fmt — all committed.
```

---

## P-LINUX: Linux ARM64 Portability ✅ RESOLVED

> Added: 2026-03-16
> Resolved: 2026-03-16 (B.5c seed refresh with typed ABI enum handling)

All three Linux issues resolved:
- **P-LINUX-001**: Hardcoded macOS triple → `LLVMGetDefaultTargetTriple()` (8e96e13)
- **P-LINUX-002**: Nested enum `ashr` corruption → typed ABI enum in seed (c23612e)
- **P-LINUX-003**: Wrong data layout → fixed with triple fix (8e96e13)

Docker test suite verified: HIR/MIR tests pass, bootstrap chain verified on Linux ARM64.

### Historical Context (P-LINUX-002 Root Cause)

The original i64 ABI encoded enum payloads via shift/or: `(value << 8) | tag`.
Nested enums double-shifted, pushing 48-bit Linux pointers into the sign position.
`ashr` extraction sign-extended, producing invalid kernel-space addresses.
Typed ABI eliminated this by using GEP-based extraction from tagged unions.
See commit c23612e for the seed refresh that fixed this.

---

## Known Limitations (Non-Pitfall)

### Testing Gap: Latent inline-test failures (TD-INLINE-01)

Discovered 2026-04-22 during H-S2-006 follow-up audit. When wiring
`stage2/src/runtime/*.vl` and `stage2/src/tools/*.vl` inline `test`
blocks into Bazel via `vela_inline_test`, four files surface latent
failures unrelated to H-S2-006:

| File | Failure | Notes |
|---|---|---|
| `runtime/security/bpf_filter.vl` | Segfault on test 1 (`bpf_encode_profile`) | Likely pointer/list issue in encoder |
| `runtime/security/process_ffi.vl` | Segfault on test 2 (`pool init and worker states`) | Worker state struct |
| `tools/build/kconfig.vl` | Segfault on test 3 (`add and query features`) | Feature list manipulation |
| `tools/build/rbe.vl` | Assertion fail on `rbe_format_cluster_text contents` (line 477) | Worker `address` field not appearing in formatted output |

These tests were never run before (no Bazel target referenced them),
so the bugs went undetected. Wiring is **excluded** from
`//bootstrap/tests:stage2_runtime_inline_tests` until each is
investigated. Fix-then-wire each as a separate task.

### Testing Gap: Checker Tests Are Self-Contained

`vela_check_test` rules run `velac2 --check` on a single file — they cannot import
multi-module stdlib. Checker tests reimplement type stubs locally rather than
validating the actual stdlib API surface. Runtime behavior is validated by velac1
compilation (`stdlib_lib` target).

**Resolution:** When velac2 gains multi-file `--check` support, migrate checker tests
to import real stdlib modules.

### JSON Parser Known Limitations (s221-json-parse)

1. ~~**f64 arithmetic wrong**~~ ✅ RESOLVED (095871a) — `expr_is_float()` + float
   LLVM instruction dispatch. Test: t508_float_arith.

2. **Integer limit at 18 digits**: Conservative bound to prevent silent overflow.
   Rejects valid 19-digit i64 values like `9223372036854775807`.

3. **Non-ASCII \uXXXX → "?"**: Codepoints > 127 produce placeholder "?" because
   no UTF-8 byte-sequence encoding helper exists. Fix by adding
   `__vela_utf8_encode(codepoint: i64) string` to runtime.

### Workaround Cleanup Opportunity

Now that escape sequences work (t397), the `fmt_newline_str()` / `fmt_tab_str()`
workaround pattern in ~15 files can be gradually replaced with direct `"\n"` /
`"\t"` string literals. Not urgent — workarounds still function correctly.

---

## Metrics (2026-04-11)

| Metric | Value |
|--------|-------|
| Source files (.vl) | 178 |
| Runtime files (.ll) | 12 |
| Total LOC | ~74,500 |
| velac2 tests passing | 61/62 (1 pre-existing t201_version) |
| Known pitfalls | 39 original — 30 resolved, 3 open (LOW), 5 unconfirmed, 3 design |
| Linux portability | ✅ All P-LINUX issues resolved |
| MIR passes active | 5 (borrow, lifetime, escape, DCE, dead-block) |
| Phase status | A ✅ B ✅ C ✅ D 🔄 M1 ✅ |
| Sprints complete | s210–s227 (all tagged) |

---

## Blocked Tech Debt — Root Cause Analysis

> **Status update (2026-04-17 — Stage 2.1 Phase 3 landed):** All items in this
> section are **UNBLOCKED on the default build path**. `compiler_ll` and
> `stdlib_ll_raw` are compiled by `velac2_frozen` (from checked-in seed .ll
> files), so velac1 is no longer in the default chain. The items remain listed
> here for historical context; pick-up of each is tracked separately as
> post-Stage-2.1 follow-up work (Phase 5 in `STAGE21_PLAN.md`).

Three tech debt items were permanently blocked by velac1 (stage1 compiler)
limitations. Per project rules, stage1 source is never modified.

### p0d: Platform .ll → C conversion — CANCELLED
User vetoed C code approach. Options: (a) keep as .ll, (b) rewrite in Vela
with FFI when velac2 self-hosts. Not actionable now.

### p3: Split codegen.vl (893 LOC) — ✅ UNBLOCKED (post Stage 2.1)
velac1 only generates struct field accessors in the struct-defining file.
Splitting codegen.vl across files would require workarounds for every field
access. With velac2_frozen on the default path this constraint is gone; the
split is queued as a Phase 5 follow-up.

### p4: Audit/rewrite runtime .ll files — ✅ UNBLOCKED (post Stage 2.1)
Converting .ll files to .vl previously broke the Docker (Linux ARM64) binary
layout, causing velac2 to segfault during codegen. That was the P-LIVE-040
class of issue — the self-hosted binary was sensitive to link-time object
ordering introduced by velac1's i64 ABI. With velac2_frozen (ptr ABI) on the
default path, this layout dependency is eliminated and the audit can proceed.

### p0c/p0e: Stage1 .ll → .vl conversion — STALLED (now obsolete on default path)
These were attempts to improve stage1's runtime by converting hand-written
.ll to compiled .vl. Progress: 4/18 files converted. Stalled because the
remaining files need velac0 features. **Default path no longer uses stage1**,
so the remaining conversions are low priority — stage1 is exercised only by
the `bootstrap_chain` test.

### Summary
All blocked items shared one root cause: **velac1's limitations**. Stage 2.1
broke the default build's dependency on velac1, unblocking each item for
follow-up work at its own cadence.

---

## Stage 2.1 — ✅ LANDED (Phase 3 in commit e3b9020, 2026-04-17)

### What it is
Replace `velac2_seed` (produced by velac1) with `velac2_frozen` (rebuilt from
checked-in .ll files under `bootstrap/stage2/seed/`) as the compiler used for
`compiler_ll` and `stdlib_ll_raw`. This breaks the default-path dependency
on velac1 entirely. `bootstrap_chain` still verifies full boot from
`velac0 → velac1 → velac2_seed`.

### Old default chain
```
velac1 → velac2_seed → velac2 → velac2_self (proof only, not used)
```

### New default chain (post Stage 2.1)
```
velac2_frozen (checked-in seed/*.ll) → velac2 (production)
```

### What it unblocked
| Item | Why blocked previously | Status after Stage 2.1 |
|------|----------------------|------------------------|
| s221-json-emit | Throwaway code under velac2_seed limits | ✅ unblocked; full string handling, closures available |
| s221-json-serde | Needed generics + trait dispatch | ✅ unblocked |
| s221-json-simd | Needed LLVM intrinsics | ✅ unblocked |
| p3 (split codegen) | velac1 field accessor limitation | ✅ unblocked |
| p4 (.ll audit) | Binary layout sensitivity | ✅ unblocked |
| p0c/p0e (stage1 .ll→.vl) | Stage1 improvements pointless | ✅ low priority (stage1 test-only) |
| All default-path tech debt | velac1 limitations propagated | ✅ clean break from velac1 on default path |

### Prerequisites (all met — historical record)
1. ✅ velac2_self produces byte-identical output to velac2 (fixed-point proven at tag stage2-t8)
2. ✅ velac2_frozen binary rebuilt from checked-in seed .ll files (`bootstrap/stage2/seed/`)
3. ✅ Build rules switched from `velac1 → seed` to `frozen_seed → velac2` in `e3b9020`
4. ✅ Full test suite passes with new chain on macOS + Docker

### Historical risk (now resolved)
The fixed-point was proven at tag stage2-t8 but broke after s217 source changes
(P-LIVE-039 ABI layout sensitivity). That was ultimately resolved via the
p30-hir and p30-catB task series before the Phase 3 swap.
