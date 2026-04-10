# Vela Stage2 — Tech Debt & Bootstrap Completion Plan

> Created: 2025-03-15
> Status: Active
> Last tag: stage2-s216+ (275/276 tests pass, structured MIR passes activated)

---

## Executive Summary

The Vela stage2 compiler **self-hosts** (velac2 compiles itself), but uses a
universal **i64 ABI** inherited from velac1. This ABI treats all values as `i64`,
discarding type information at the LLVM IR level. While functional, this causes
**38 known pitfalls** and **blocks 11 tasks** including critical safety features
(borrow analysis, escape analysis, lifetime checking).

Recent work (S2.18–S2.23) added toolchain enhancements (fmt, mod, lint, net)
that are useful but **not required for bootstrap completion**. This plan
refocuses priorities on the core compiler path.

---

## Current Architecture

```
velac0 (Go) ──→ velac1 (Vela, i64 ABI) ──→ velac2_seed (frozen snapshot)
                                                    │
                                    ┌───────────────┘
                                    ▼
                              velac2 (150 .vl files, 65 KLOC)
                                    │
                                    ▼
                              velac2_self (self-hosted, same i64 ABI)
```

**Problem**: velac2_self inherits all i64 ABI bugs from velac1. The compiler
compiles itself but produces the same broken ABI. We need velac2 to emit
**typed IR** so that velac2_self becomes ABI-correct.

---

## Priority 0 — ABI-Critical Bugs (Root Cause of All Blocks)

These are the fundamental ABI issues. Fixing them in velac2's codegen is the
**single highest-value work** because it unblocks everything else.

### P0.1 — Typed Function Signatures

**Status**: Infrastructure exists (`vela_make_fn_type_typed()` in codegen.vl:651,
`resolve_vela_to_llvm_type()` in decl.vl:259) but NOT activated.

**Current**: `define i64 @foo(i64 %a, i64 %b)` for ALL functions
**Target**: `define i64 @foo(ptr %name, i64 %count)` — types match declarations

**Fixes**: P-LIVE-016 (5+ arg drops), P-LIVE-034 (mode_t corruption)
**Unblocks**: Correct calling conventions for all cross-module calls

### P0.2 — Struct Types as LLVM Structs

**Current**: `{ i64, i64, i64 }` — flat i64 arrays, field access by index
**Target**: `%struct.Point = type { i64, i64 }` — named struct types

**Fixes**: P-LIVE-013 (field type loss), P-LIVE-022 (Map struct corruption),
P-LIVE-025 (TraitDecl field access)
**Unblocks**: s213-trait-bound, s214-secret, complex data structures

### P0.3 — Enum Representation

**Current**: `(payload << 8) | tag` packed into single i64
**Target**: Tagged union — `{ i8 tag, [N x i8] payload }` or discriminated union

**Fixes**: P-LIVE-028 (large enum corruption), P-LIVE-019 (payload heuristic),
P-LIVE-029 (heap-allocated enums)
**Unblocks**: s216-borrow, s216-dce, s216-escape, s216-lifetime (ALL MIR passes)

### P0.4 — String Type

**Current**: `i64` (raw C-string pointer cast to integer)
**Target**: `ptr` (LLVM opaque pointer) or `{ ptr, i64 }` (ptr + length)

**Fixes**: P-LIVE-030 (string + = add i64), P-LIVE-032 (.len() → List.len),
P-LIVE-038 (slice.len() → List.len), P-LIVE-027 (type_name concat crash)

---

## Priority 1 — Codegen Correctness (No ABI Change Required)

These can be fixed in the current velac2 without changing the ABI.

| ID | Issue | Severity | Fix |
|----|-------|----------|-----|
| P-LIVE-031 | Escape sequences (`\n` → literal `\n`) | HIGH | Lexer: process escapes in string literals |
| P-LIVE-033 | No hex literals (`0x1F`) | MEDIUM | Lexer: parse `0x` prefix |
| P-LIVE-036 | `{` triggers interpolation always | MEDIUM | Parser: add `\{` escape or context |
| P-LIVE-011 | Module-level const = 0 for large i64 | HIGH | Codegen: emit correct constant values |
| P-LIVE-020 | Cross-module constants = 0 | HIGH | Codegen/inject: preserve constant values |
| P-LIVE-010 | linkonce_odr silent collisions | MEDIUM | inject.bzl: detect signature mismatches |

---

## Priority 2 — Pipeline Activation (HIR/MIR in Production Path)

HIR and MIR exist but are **diagnostic-only** (--emit hir, --emit mir). The
production compilation path is: **Parse → TypeCheck → Codegen from AST directly**.

### P2.1 — Wire HIR into production path

**Current**: AST → Codegen (HIR only used for --emit hir)
**Target**: AST → HIR → Codegen (codegen reads from HIR, not AST)

**Value**: Desugaring happens once in HIR; codegen is simpler and more correct.
HIR carries type annotations that codegen can use for typed IR.

### P2.2 — Wire MIR into production path

**Current**: AST → Codegen (MIR only used for --emit mir)
**Target**: AST → HIR → MIR → Codegen (codegen reads from MIR)

**Value**: Enables optimization passes (DCE, constant folding) and analysis
passes (borrow checking, escape analysis, lifetime analysis).

**Dependency**: P2.1 (HIR must be in path first), P0.3 (enum ABI must be
correct for MIR data structures to pass through function boundaries)

---

## Priority 3 — Safety Features (Status Update)

Previously blocked by P-LIVE-028 ABI issues. Now activated:

| Task | Feature | Status | Commit |
|------|---------|--------|--------|
| s216-borrow | Borrow analysis | ✅ ACTIVATED | 9fb2cdb (explicit getter pattern) |
| s216-escape | Escape analysis | ✅ ACTIVATED | 9fb2cdb (explicit getter pattern) |
| s216-lifetime | Lifetime analysis | ✅ ACTIVATED | 9fb2cdb (str_eq fix for arena names) |
| s216-dce | Dead code elimination | ✅ ACTIVATED | DCE wired via run_dce() |
| s213-trait-bound | Trait bounds checking | ✅ DONE | Earlier commit |
| s214-secret | Secret\<T\> enforcement | ✅ DONE | Earlier commit |

---

## Priority 4 — Self-Host v2 (Typed ABI Bootstrap)

Once P0.1–P0.4 are implemented, the bootstrap chain becomes:

```
velac2_seed (frozen, i64 ABI)
    │
    ▼ compiles
velac2 (typed ABI codegen, compiled by seed with i64 ABI)
    │
    ▼ compiles itself
velac2_self_v2 (typed ABI, compiled by typed velac2)
    │
    ▼ compiles itself
velac2_self_v3 (must be identical to v2 = fixed point)
```

### S2.27 — Self-Host v2 Gate

- [ ] velac2 emits typed function signatures
- [ ] velac2 emits LLVM struct types for Vela structs
- [ ] velac2 emits proper enum tagged unions
- [ ] velac2_self_v2 builds and passes all tests
- [ ] Triple build: v2 → v3, v2 == v3 (byte-identical)
- [ ] All P-LIVE pitfalls re-tested (many should auto-resolve)
- [ ] MIR analysis passes activated in production path (B.3d dead blocks ✅; B.3a-c BLOCKED on typed ABI)
- [ ] 176+ tests pass on self-hosted v2

---

## Priority 5 — Deferred Enhancements (Post-Bootstrap)

These are useful features that should wait until the ABI is correct.

### Toolchain (implemented, working under i64 ABI)
- [x] S2.18 vela fmt — source formatter *(working)*
- [x] S2.19 vela mod — module manager init/add *(working)*
- [x] S2.20 vela lint — source linter *(working)*
- [x] S2.23 std.net — TCP/UDP networking *(working)*

### Toolchain (not yet implemented)
- [ ] S2.21 JSON parser/emitter *(types done, parse/emit pending)*
- [ ] S2.22 SHA-256, HMAC, CSPRNG
- [ ] S2.24 Async/concurrency (coroutines, channels, executor)
- [ ] S2.25 FFI/security (trust tiers, C bindings, sandbox)
- [ ] S2.26 Bare-metal + WASM runtimes

### Dependency Management (blocked on ABI + network)
- [ ] s219-mvs — Minimum Version Selection (needs Map\<K, List\<V\>\>)
- [ ] s219-mod-vendor — Package vendoring (needs HTTP client)
- [ ] s219-mod-tidy — Unused dep removal (needs import analysis)
- [ ] HTTP/1.1 client over raw TCP
- [ ] Registry protocol (query, download, verify)

---

## Pitfall Registry (38 Known Issues)

### ABI-Root (will auto-resolve with typed ABI)
| # | Issue | Severity |
|---|-------|----------|
| P-LIVE-013 | Struct field reads lose type | HIGH |
| P-LIVE-015 | string[i] → List.__index | MEDIUM |
| P-LIVE-016 | 5+ arg method calls drop args | HIGH |
| P-LIVE-019 | Enum payload heuristic unreliable | HIGH |
| P-LIVE-021 | List.len(&list) wrong pointer | HIGH |
| P-LIVE-022 | Map\<K,V\> struct fields corrupted | HIGH |
| P-LIVE-023 | types_equal crashes compound types | HIGH |
| P-LIVE-024 | Method call on match-extracted crash | HIGH |
| P-LIVE-025 | TraitDecl multi-field crash | HIGH |
| P-LIVE-027 | type_name + concat crash | HIGH |
| P-LIVE-028 | Large enum params corrupt | CRITICAL |
| P-LIVE-029 | Heap-allocated enums blocked | HIGH |
| P-LIVE-030 | string + = add i64 | HIGH |
| P-LIVE-032 | .len() → List.len in nested if | HIGH |
| P-LIVE-034 | open() mode_t corrupted | HIGH |
| P-LIVE-038 | slice.len() → List.len | HIGH |

### Compiler Bugs (fixable independently)
| # | Issue | Severity |
|---|-------|----------|
| P-LIVE-001 | No `!` operator (use `not`) | LOW |
| P-LIVE-002 | Multi-line fn params | LOW |
| P-LIVE-003 | Trailing comma parse error | LOW |
| P-LIVE-004 | Missing comma confusing error | LOW |
| P-LIVE-005 | No `as` type cast | LOW |
| P-LIVE-006 | List.clone() missing | LOW |
| P-LIVE-007 | Raw string in interpolation | LOW |
| P-LIVE-008 | Em dash in comments | LOW |
| P-LIVE-009 | `@` in interpolated strings | LOW |
| P-LIVE-011 | Module const = 0 | HIGH |
| P-LIVE-012 | for x in ref = 0 iterations | MEDIUM |
| P-LIVE-014 | Cannot construct C arrays | MEDIUM |
| P-LIVE-020 | Cross-module constants = 0 | HIGH |
| P-LIVE-026 | Nested generics parse error | MEDIUM |
| P-LIVE-031 | Escape sequences not processed | HIGH |
| P-LIVE-033 | No hex literals (0x...) | MEDIUM |
| P-LIVE-035 | String literal memory read-only | MEDIUM |
| P-LIVE-036 | `{` always triggers interpolation | MEDIUM |
| P-LIVE-037 | `impl` reserved keyword | LOW |

### Workaround Patterns (documented, not bugs)
| # | Issue | Type |
|---|-------|------|
| P-LIVE-010 | linkonce_odr collisions | Design limitation |
| P-LIVE-017 | Enum sentinel value 0 | Convention |
| P-LIVE-018 | Debug self-hosted: compare IR | Technique |

### Testing Gap: Checker Tests Are Self-Contained

`vela_check_test` rules run `velac2 --check` on a single file — they cannot import
multi-module stdlib. This means checker tests (e.g., t506_json_types) reimplement
type stubs locally rather than validating the actual stdlib API surface. Runtime
behavior of stdlib modules is validated by velac1 compilation (`stdlib_lib` target).

**Resolution:** When velac2 gains multi-file `--check` support, migrate checker tests
to import real stdlib modules instead of reimplementing types inline.

### JSON Parser Known Limitations (s221-json-parse)

1. **f64 arithmetic broken under i64 codegen**: velac2 emits `sdiv`/`mul` instead of
   `fdiv`/`fmul`; float literals like `10.0` compile to integer `0`. Float kind
   detection works but parsed values are incorrect. Blocked on typed ABI (Phase A).

2. **Integer limit at 18 digits**: Conservative bound to prevent silent overflow
   without checked arithmetic. Rejects valid 19-digit i64 values like
   `9223372036854775807`. Fix when velac2 supports checked arithmetic or typed ABI
   enables proper overflow detection.

3. **Non-ASCII \uXXXX → "?"**: Codepoints > 127 produce placeholder "?" because
   velac1 has no UTF-8 byte-sequence encoding helper. Fix by adding
   `__vela_utf8_encode(codepoint: i64) string` to runtime.

---

## Recommended Execution Order

```
Phase A: Typed ABI (unblocks everything)
  A.1  ✅ Typed function signatures in codegen (s224-fn-sigs)
  A.2  ✅ Typed call sites (s224-call-sites)
  A.3  ✅ LLVM struct types for Vela structs (s224-struct-types)
  A.4  ✅ Proper enum tagged unions (s224-enum-repr)
  A.5  ✅ String as ptr (not i64) (s224-string-type)
  A.6  ✅ Runtime .ll signature updates (s224-runtime-update)
  A.7  ✅ Runtime typed fn registration — inject.bzl unchanged (s224-inject-update)
  A.8  ✅ Self-host v2 + triple build verification (s224-selfhost-v2)

Phase B: Pipeline Activation
  B.1  ✅ HIR in production path (opt-in via --hir; i64 ABI crashes on complex files)
       Parse → AST → HIR(validate) → Codegen(AST)
       HIR errors halt compilation. --hir flag to enable, --no-hir to disable.
       Default OFF until typed ABI becomes production default.
       Known limitation: HIR lowerer crashes on interleaved const/call patterns.
  B.2  MIR in production compilation path (b2-mir-wire, b2-mir-tests) ✅
       Parse → AST → HIR → MIR(CFG analyze) → Codegen(AST)
       --mir flag enables MIR (auto-enables HIR). Dynamic phase numbering [1/4→4/4].
       MIR iterates HIR Lowerer decls, builds MIR + CFG per function.
       Reports fn count, blocks, loops. Test: t395_mir_production.
  B.3  Activate analysis passes ✅ COMPLETE (9fb2cdb)
       B.3a ✅ Borrow checking — activated via explicit getter pattern
       B.3b ✅ Escape analysis — activated via explicit getter pattern
       B.3c ✅ Lifetime analysis — activated via explicit getter pattern, str_eq fix
       B.3d ✅ Dead block detection via CFG reachability
            Computes dead = total_blocks - reachable per function.
            Reports total dead count in MIR summary. 20/20 stable.
            Test: t396_mir_dead_blocks.
       B.3e ✅ DCE (dead code elimination) — wired via run_dce(), t476
  B.4  Self-host verification with HIR+MIR enabled

Phase B.5: Linux ARM64 Portability (see P-LINUX below)
  B.5a ✅ GDB crash investigation in Docker — exact backtrace obtained
  B.5b ✅ Fix default_target_triple() — use LLVMGetDefaultTargetTriple() (8e96e13)
  B.5c ✅ Typed ABI enum handling in seed — GEP extraction, fixes Linux ARM64 (c23612e)
  B.5d ✅ Verified velac2 compiles complex files on Linux ARM64 (Docker)
  B.5e ✅ Docker test suite: HIR/MIR tests pass, bootstrap chain verified

Phase C: Compiler Polish (fixable now, lower priority)
  C.1  Escape sequences in strings (P-LIVE-031)
  C.2  Hex literals (P-LIVE-033)
  C.3  Module-level constants (P-LIVE-011, P-LIVE-020)
  C.4  String interpolation escaping (P-LIVE-036)

Phase D: Enhancements (post-bootstrap)
  D.1  JSON parser/emitter
  D.2  Crypto (SHA-256, HMAC)
  D.3  HTTP client + registry protocol
  D.4  Async/concurrency
  D.5  FFI/security/sandbox
  D.6  Bare-metal + WASM runtimes
```

---

## P-LINUX: Linux ARM64 Portability Issues

> Added: 2026-03-16
> Updated: 2026-03-16 (B.5a GDB investigation complete)
> Status: Root cause identified — fix requires seed refresh with typed ABI
> Context: T.3 Docker cross-platform verification revealed velac2 segfaults
> on ALL files when running on Linux ARM64.

### Symptoms

- velac2 binary builds and links correctly on Linux ARM64 ✅
- P-LINUX-001 (hardcoded triple) FIXED — 8e96e13 ✅
- Even simple programs (hello world) crash on Linux ARM64 ❌
- Crash in `NamedTypeExpr.__field_get_name` (GDB confirmed) ❌
- velac2_self build crashes during codegen ❌

### Root Cause (GDB-Confirmed)

#### P-LINUX-001: Hardcoded macOS default triple — FIXED ✅
- **Commit**: 8e96e13
- Now uses `LLVMGetDefaultTargetTriple()` at runtime.

#### P-LINUX-002: Nested enum shift/or `ashr` corruption — ROOT CAUSE ❌
- **File**: `seed/codegen/expr.vl:1281`, `src/codegen/expr.vl:1979,2086,2147`
- **Mechanism**: i64 ABI encodes enum payloads via shift/or: `(value << 8) | tag`.
  Nested enums (e.g., `Option<TypeExpr>.Some(TypeExpr.Named(ptr))`) double-shift:
  `(ptr << 16) | (Named_tag << 8) | Some_tag`.
  For a 48-bit Linux pointer like `0x0000_AAAA_C4AC_DB20`, `ptr << 16` sets bit 63.
  Extraction uses `ashr i64 %v, 8` (arithmetic shift right), which sign-extends
  from bit 63, producing `0xFFFF_AAAA_...` (invalid kernel-space address).
  On macOS, pointers never have bit 47 set → `ashr` is harmless.
- **GDB backtrace** (confirmed 2026-03-16):
  ```
  #0  NamedTypeExpr.__field_get_name ()  ← ldr x0, [x0] with x0=0xFFFFAAAA...
  #1  ret_ty_name ()
  #2  build_and_register_typed_fn_type ()
  #3  pre_register_fn_types ()
  #4  codegen_decls ()
  ```
- **Disassembly**: `asr x19, x19, #8` (instruction `9348fe73`) at extraction site
  (confirmed in BOTH macOS and Linux binaries).
- **Why lshr alone fails**: Switching to `lshr` fixes pointers but breaks
  signed integer extraction. `Option<i64>.Some(-1)` decodes as
  `0x00FFFFFFFFFFFFFF` (positive) instead of `-1`. Confirmed by t366
  regression when `lshr` was attempted.
- **Severity**: CRITICAL — blocks all Linux ARM64 usage

#### P-LINUX-003: Wrong data layout — FIXED ✅ (derived from P-LINUX-001)
- **Commit**: 8e96e13 — fixed when triple was fixed.

### Fix Options for P-LINUX-002

| Option | Effort | Correctness | Recommendation |
|--------|--------|-------------|----------------|
| **Seed refresh with typed ABI** | HIGH | Perfect — GEP extraction, no shift/or | **RECOMMENDED** |
| Heap-allocate nested enum payloads | MEDIUM | Good — avoids double-shift | Partial fix |
| lshr + 56-bit sign-extension everywhere | MEDIUM | Fragile — every call site | Not recommended |
| Tag-in-high-bits encoding | HIGH | Good — avoids shift corruption | Breaking change |

**Recommended path**: Refresh `seed/` to include typed ABI support.
When `velac2_seed` generates typed ABI code (GEP-based extraction instead
of shift/or), the nested enum issue disappears. This is the same path
that already works for velac2's own output.

### Fix Priority (Updated)

| Fix | Status | Impact |
|-----|--------|--------|
| P-LINUX-001: LLVMGetDefaultTargetTriple() | ✅ DONE (8e96e13) | Correct triple + datalayout |
| B.5a: GDB investigation | ✅ DONE | Root cause identified |
| P-LINUX-002: Nested enum ashr | ⬜ B.5c (seed refresh) | Fixes ALL Linux crashes |
| P-LINUX-003: datalayout | ✅ DONE (via 001) | N/A |

### Relationship to Typed ABI

The i64 ABI's shift/or encoding is the **direct cause** of the Linux crash:
1. Nested enums require double-shift: `(ptr << 16) | tags`
2. 48-bit Linux pointers (bit 47 set) push bits into the sign position
3. `ashr` extraction sign-extends, corrupting the pointer
4. `lshr` alternative breaks signed integer payloads

**Typed ABI eliminates this entirely** because:
- Payload enums use heap-allocated `{i8, i64}` tagged unions
- Extraction uses `GEP` (struct field access), not shift/or
- No shift-based encoding → no sign extension issue
- Already working for velac2's own OUTPUT; need it for velac2's INPUT (seed)

P-LINUX-001 (default triple) was fixed regardless of ABI mode (8e96e13).
P-LINUX-002 (nested ashr) FIXED by B.5c typed ABI enum handling in seed (c23612e).

---

## T.5 — ABI Pitfall Retest Results (post B.5c)

> Date: 2026-03-16
> Context: B.5c added typed ABI enum handling to seed. Re-tested all 24 tracked pitfalls.

**Summary**: 2 resolved, 4 partially improved, 18 still open.

B.5c only fixed **enum ABI**. Most "ABI-root" pitfalls are actually rooted in:
- Struct field ABI (5 pitfalls)
- Method resolution bugs (3 pitfalls)
- String type tracking (2 pitfalls)
- Calling convention (2 pitfalls)

### Resolved
| # | Issue | Evidence |
|---|-------|---------|
| P-LIVE-028 | Large enum params | HIR/MIR tests pass cross-module enums |
| P-LIVE-029 | Heap-allocated enums | Seed + velac2 use ptr constructors + GEP |

### Partially Improved
| # | Issue | Evidence |
|---|-------|---------|
| P-LIVE-019 | Enum payload heuristic | Output correct; internal detection still heuristic |
| P-LIVE-023 | types_equal crashes | Enum comparisons improved; struct types fragile |
| P-LIVE-024 | Match-extracted crash | Enum match GEP works; struct post-match still i64 |
| P-LIVE-041 | mir_multi flaky | Failure rate: 60% → 29% (4/14 runs) |

### Still Open — Need Seed Struct/Fn ABI
| # | Issue |
|---|-------|
| P-LIVE-013, 022, 025, 039, 040 | Struct field ABI issues |
| P-LIVE-016, 034 | Function calling convention |
| P-LIVE-021 | List pointer semantics |
| P-LIVE-027 | String runtime (type_name) |

### Still Open — velac2 Codegen Bugs (not ABI)
| # | Issue | Verified |
|---|-------|----------|
| P-LIVE-030 | string + = add i64 | ✅ `add i64 ptrtoint(...)` |
| P-LIVE-032 | .len() → List.len | Context-specific (basic cases work) |
| P-LIVE-038 | slice.len() → List.len | ✅ `call @List.len` |
| P-LIVE-031 | No escape sequences | ✅ `\n` → `\\n` |
| P-LIVE-033 | No hex literals | ✅ `0xFF` → `0` |
| P-LIVE-036 | `{` triggers interp | ✅ `"{"` → empty |

### Updated Reclassification
The original "16 ABI-root" category was too broad. Refined:
- **2 enum ABI** → RESOLVED by B.5c
- **5 struct ABI** → needs typed struct ABI in seed
- **3 method resolution** → velac2 codegen bugs (fixable in src/)
- **2 calling convention** → needs typed fn sigs in seed
- **2 string type** → velac2 type inference bugs (fixable in src/)
- **2 partial** → mixed enum + struct interaction

---

## Metrics

| Metric | Value |
|--------|-------|
| Total source files | 150 .vl + 8 .ll |
| Total LOC | ~65,000 |
| Core compiler LOC | ~43,000 (66%) |
| Enhancement LOC | ~22,000 (34%) |
| Tests passing | 275/276 (macOS native; 1 pre-existing platform failure) |
| Known pitfalls | 38 total (5+ resolved, 4 partial, 16 still-open ABI, 13 compiler bugs) |
| Linux portability | P-LINUX-001 ✅, P-LINUX-002 ✅ (B.5c) |
| Blocked tasks | 4 (s219-mvs, s219-mod-tidy, s219-mod-vendor, s28-multi-file) |
| MIR passes active | 5 (borrow, lifetime, escape, DCE, dead-block detection) |
