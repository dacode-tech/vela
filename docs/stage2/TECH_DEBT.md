# Vela Stage2 — Tech Debt & Bootstrap Completion Plan

> Created: 2025-03-15
> Status: Active
> Last tag: stage2-s223 (176/176 tests pass)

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

## Priority 3 — Blocked Safety Features

These are **written and compiled** into velac2 but cannot be activated due to ABI.

| Task | Feature | Blocked By | Impact |
|------|---------|-----------|--------|
| s216-borrow | Borrow analysis | P-LIVE-028, P2.2 | Memory safety |
| s216-escape | Escape analysis | P-LIVE-028, P2.2 | Stack vs heap optimization |
| s216-lifetime | Lifetime analysis | P-LIVE-028, P2.2 | Reference validity |
| s216-dce | Dead code elimination | P-LIVE-028, P2.2 | Code quality |
| s213-trait-bound | Trait bounds checking | P-LIVE-025 | Type safety |
| s214-secret | Secret\<T\> enforcement | P-LIVE-027 | Security |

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
- [ ] S2.21 JSON parser/emitter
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
  B.3  Activate analysis passes ⚠️ PARTIAL
       B.3a Borrow checking — BLOCKED (returns multi-field struct; needs typed ABI)
       B.3b Escape analysis — BLOCKED (returns multi-field struct; needs typed ABI)
       B.3c Lifetime analysis — BLOCKED (returns multi-field struct; needs typed ABI)
       B.3d ✅ Dead block detection via CFG reachability
            Computes dead = total_blocks - reachable per function.
            Reports total dead count in MIR summary. 20/20 stable.
            Test: t396_mir_dead_blocks.
  B.4  Self-host verification with HIR+MIR enabled

Phase B.5: Linux ARM64 Portability (NEW — see P-LINUX below)
  B.5a ⬜ GDB crash investigation in Docker — get exact backtrace
  B.5b ⬜ Fix default_target_triple() — use LLVMGetDefaultTargetTriple()
  B.5c ⬜ Fix string_ops.ll heuristic for Linux address ranges (if needed)
  B.5d ⬜ Verify velac2 compiles complex files on Linux ARM64
  B.5e ⬜ Docker test suite: velac2_all passing on Linux ARM64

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
> Status: Investigation needed
> Context: T.3 Docker cross-platform verification revealed velac2 segfaults
> on complex files when running on Linux ARM64 (simple files work fine).

### Symptoms

- velac2 binary builds and links correctly on Linux ARM64 ✅
- Simple programs (hello world, basic structs) compile fine ✅
- Complex files (types.vl, most test .vl files) cause SIGSEGV ❌
- velac2_self build crashes during codegen of types/types.vl ❌
- Affects: velac2_all test suite, velac2_self build

### Root Causes Identified

#### P-LINUX-001: Hardcoded macOS default triple (CONFIRMED)
- **File**: `bootstrap/stage2/src/main.vl:231-233`
- **Issue**: `default_target_triple()` returns `"arm64-apple-macosx14.0.0"` always
- **Impact**: On Linux, velac2 creates LLVM target machine for macOS. Applies
  Mach-O data layout (`e-m:o-`). While LLC `-mtriple` override fixes the
  .ll→.o step, the LLVM module inside velac2 uses wrong layout for GEP offsets,
  struct sizing, and symbol mangling during codegen.
- **Fix**: Use `LLVMGetDefaultTargetTriple()` (already wrapped as
  `get_default_triple()` in llvm_api.vl:375-377) instead of hardcoded string.
  Fallback to compile-time constant via Bazel `select()` if LLVM API unavailable.
- **Severity**: CRITICAL

#### P-LINUX-002: string_ops.ll heuristic fragility (SUSPECTED)
- **File**: `bootstrap/stage1/stdlib0/runtime/string_ops.ll:115-193`
- **Issue**: `__vela_raw_cstr()` tries to interpret raw i64 values as pointers.
  The heuristic loads bytes at the address to check if they're printable ASCII.
  Under i64 ABI, non-pointer values (enum tags, type IDs, integers) that pass
  the 48-bit range check (0x1000..0xFFFFFFFFFFFF) get dereferenced. On macOS
  ASLR, these typically miss (return empty string). On Linux ASLR with different
  address distribution, some values may land in valid-but-wrong memory, causing
  `strlen()` to scan into unmapped pages → SIGSEGV.
- **Impact**: Crashes in any codegen path that generates many string operations
  (type name resolution, IR emission, error formatting).
- **Fix**: Requires investigation (B.5a). If confirmed, tighten the heuristic
  or add Linux-specific address range validation.
- **Severity**: HIGH (suspected, needs confirmation via GDB)

#### P-LINUX-003: Mach-O data layout in generated IR (CONFIRMED)
- **File**: `bootstrap/stage2/src/codegen/target_init.vl:187-192`
- **Issue**: `target_apply_to_module()` applies data layout from target machine
  which is created from the hardcoded macOS triple. Generated IR has
  `target datalayout = "e-m:o-..."` (Mach-O mangling). LLC `-mtriple` override
  fixes the object code, but any LLVM analysis during codegen uses wrong layout.
- **Impact**: Downstream of P-LINUX-001. Fix P-LINUX-001 fixes this.
- **Severity**: HIGH (fixed by P-LINUX-001)

### Investigation Plan (B.5a)

```bash
# Step 1: Build velac2 in Docker
docker run --rm -it --memory=8g --cpus=4 \
  -v "$PWD":/workspace -w /workspace \
  vela-builder:arm64 bash

# Inside container:
bazel build //bootstrap/stage2:velac2 --disk_cache=/tmp/cache --jobs=2 \
  --action_env=VELA_ULIMIT_VMEM=0

# Step 2: Get crash backtrace with GDB
apt-get install -y gdb
gdb -batch -ex run -ex bt -ex 'info registers' \
  --args ./bazel-bin/bootstrap/stage2/velac2 \
  bootstrap/stage2/src/types/types.vl

# Step 3: If crash is in __vela_raw_cstr, check which caller
gdb -batch -ex 'break __vela_raw_cstr' -ex run -ex bt \
  --args ./bazel-bin/bootstrap/stage2/velac2 \
  bootstrap/stage2/src/types/types.vl

# Step 4: Compare LLVM module data layout
./bazel-bin/bootstrap/stage2/velac2 bootstrap/tests/src/t001_hello.vl 2>/dev/null | \
  head -3  # Check target triple and datalayout
```

### Fix Priority

| Fix | Effort | Impact | Priority |
|-----|--------|--------|----------|
| P-LINUX-001: Use LLVMGetDefaultTargetTriple() | LOW (1 line in main.vl) | Fixes triple + datalayout | P0 |
| B.5a: GDB investigation | MEDIUM (30 min Docker) | Identifies root cause | P0 |
| P-LINUX-002: string_ops heuristic | MEDIUM (if needed) | Fixes crashes | P1 |
| P-LINUX-003: datalayout | NONE (fixed by 001) | N/A | N/A |

### Relationship to Typed ABI

The i64 ABI amplifies Linux portability issues because:
1. All values are i64 → pointer/integer confusion
2. `__vela_raw_cstr` must guess if a value is a pointer → heuristic-dependent
3. Different ASLR ranges on Linux cause different heuristic outcomes

**Typed ABI will largely eliminate these issues** because:
- Strings are `ptr` type → no heuristic needed
- Integers are `i64` type → never treated as pointers
- Struct fields have correct LLVM types → no GEP offset confusion

However, P-LINUX-001 (default triple) must be fixed regardless of ABI mode,
as it affects the compiler's target machine and data layout even with typed ABI.

---

## Metrics

| Metric | Value |
|--------|-------|
| Total source files | 150 .vl + 8 .ll |
| Total LOC | ~65,000 |
| Core compiler LOC | ~43,000 (66%) |
| Enhancement LOC | ~22,000 (34%) |
| Tests passing | 185/185 (macOS native) |
| Known pitfalls | 38 (16 ABI-root, 19 compiler, 3 patterns) |
| Linux portability | 3 issues (1 CRITICAL, 1 HIGH suspected, 1 derived) |
| Blocked tasks | 11 |
| ABI-blocked tasks | 8 (all safety-critical) |
