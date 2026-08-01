# Stage2 Cleanup Plan

> **Updated 2026-07-21:** Frozen seed removed (seedless bootstrap). The
> "velac2_seed" references below are stale. See [`STATUS.md`](STATUS.md).

Comprehensive cleanup plan for the Vela compiler codebase. Tracks .ll elimination,
match conversion, char literals, file splits, and stage2 runtime rewrites.

**Status**: Active — Phase 0 in progress, Phases 1–4 pending.

---

## Progress Summary

| Phase | Goal | Status |
|-------|------|--------|
| **Phase 0** | velac0 codegen improvements → eliminate .ll files | 4/18 .ll converted |
| **Phase 1** | Convert if-chains to match statements | Pending |
| **Phase 2** | Add char literals, replace ASCII decimals | Pending |
| **Phase 3** | Split large files (>800 LOC) per DEC-031 | Pending |
| **Phase 4** | Stage2 runtime .ll → Vela+FFI | Pending |

---

## Phase 0: velac0 Codegen Improvements

**Goal**: Fix velac0 (Go) codegen gaps so hand-written .ll files can become
proper .vl files compiled by velac0. velac0 is permanent bootstrap
infrastructure — investment here pays off forever.

### Completed

- [x] **0b: Argument type coercion** — velac0 now coerces call arguments to match
  declared parameter types (i64→ptr, i64→i32, etc.) at call sites.
  Commit: `947642b`

- [x] **`--runtime-abi` flag** — Forces pub function signatures to i64 ABI with
  internal coercion. Enables compiled .vl to link with velac1 code.
  Commit: `947642b`

- [x] **Builtin declaration dedup** — Skips emitting builtin declarations (strlen,
  printf, etc.) when user provides explicit bodyless declarations.
  Commit: `947642b`

- [x] **Converted 4 .ll files to .vl:**
  - `option_result.ll` → compiled `option_result.vl` (commit `7547617`)
  - `hash_shims.ll` → compiled `hash_shims.vl` (commit `7547617`)
  - `alloc_shims.ll` → compiled `alloc.vl` with `--runtime-abi` (commit `947642b`)
  - `libc_shims.ll` → compiled `libc.vl` with `--runtime-abi` (commit `947642b`)

### Remaining Sub-tasks

**0a: Fix velac0 string model** (C-str → `{ptr, len}` struct)
- Switch from C-strings (`ptr`) to Vela string struct `{ptr, len}`
- Requires pipeline-wide changes: velac0 codegen + inject.bzl + func-types manifest
- **Unlocks**: io.ll (163 LOC), string_ops.ll (423 LOC), string_shims.ll (112 LOC)
- See separate plan: `VELAC0_STRING_MODEL.md`

**0c: Add basic monomorphization**
- Specialize generic functions per type instantiation
- At minimum: concrete List\<T\> and Map\<K,V\>
- **Unlocks**: intrinsics.ll (102 LOC) → .vl

**0d: Convert platform .ll files** (BLOCKED — user vetoed C approach)
- platform_macos.ll, platform_linux.ll, entry.ll
- Consider Vela+FFI or keep as .ll
- These are genuinely low-level OS interface code

**0e: Convert remaining stage1 .ll files** (in progress)
- 4/18 done. Remaining 14 files, biggest: token_ctor_shims.ll (1258 LOC)
- Blocked on: 0a (string files), 0c (intrinsics), struct field access (token/enum)

### Remaining .ll files by LOC

| File | LOC | Blocker |
|------|-----|---------|
| token_ctor_shims.ll | 1258 | Struct construction + field access |
| enum_codec_shims.ll | 518 | Enum encoding/decoding |
| map.ll | 511 | Struct fields + cross-module |
| string_ops.ll | 423 | String model (p0a) |
| list.ll | 383 | Struct fields + cross-module |
| io.ll | 163 | String model (p0a) |
| platform_macos.ll / platform.ll | 114/112 | OS-specific (p0d) |
| string_shims.ll | 112 | String model (p0a) |
| intrinsics.ll | 102 | Monomorphization (p0c) |
| platform_linux.ll | 85 | OS-specific (p0d) |
| panic.ll | 81 | OS-specific (_exit) |
| arena_shims.ll | 80 | Struct fields |
| runtime_shims.ll | 57 | Mixed |
| args.ll | 37 | argc/argv access |
| panic_shims.ll | 33 | Simple wrapper |
| entry.ll | 25 | Main entry point |

---

## Phase 1: Match Conversion

**Goal**: Convert if-chains to match statements. Confirmed safe — tested
10-arm match through velac2_seed/velac2_self with all tests passing.

### Targets

| File | Function | If-checks | Type |
|------|----------|-----------|------|
| `src/token/token.vl` | `token_name` | 82 | TokenKind |
| `src/token/token.vl` | `is_keyword` | 31 | TokenKind |
| `src/token/token.vl` | `ends_stmt` | 20 | TokenKind |
| `src/checker/precedence.vl` | `op_name` | 25 | TokenKind |
| `src/checker/precedence.vl` | `operator_category` | 19 | TokenKind |
| `src/codegen/stmt.vl` | `apply_compound_op` | 10 | TokenKind |
| `src/codegen/codegen.vl` | `resolve_type_name` | 14 | string literals |

**Validation**: `bazel test //bootstrap/tests:velac2_all //bootstrap/tests:bootstrap_chain`

---

## Phase 2: Char Literal Support

### 2a: Language feature — char literals in velac2

- Add `CharLit` token to lexer (single-quoted byte: `'a'`, `'\n'`, `'\\'`, `'\0'`)
- Returns byte value as integer (i64 under current ABI)
- Escape sequences: `'\n'`=10, `'\t'`=9, `'\r'`=13, `'\\'`=92, `'\''`=39, `'\0'`=0
- Parser: treat as integer expression (like IntLit but from char syntax)
- Codegen: emit as LLVMConstInt with the byte value

### 2b: Replace decimal ASCII → char literals (28+ instances across 10 files)

```vela
// Before:
if byte_at(path, i) == 47 {    // '/'

// After:
if byte_at(path, i) == '/' {
```

Priority files: lsp/resolve.vl (11), lsp/symbols.vl (9), lexer/, parser/, codegen/

---

## Phase 3: Large File Splits

**Goal**: Split files exceeding ~800 LOC per DEC-031 conventions.

### DEC-031 rules:
- Max depth: `src/phase/file.vl` (one subdirectory level)
- Split into **sibling files**, not deeper subdirectories
- Consumers import: `use codegen.expr_call { codegen_call }`

### Split plan

| File | LOC | Split into |
|------|-----|------------|
| `codegen/expr.vl` | 2758 | expr.vl, expr_call.vl, expr_match.vl, expr_compound.vl |
| `codegen/stmt.vl` | 983 | stmt.vl, stmt_loop.vl |
| `codegen/decl.vl` | 924 | decl.vl, decl_type.vl |
| `codegen/codegen.vl` | 892 | codegen.vl, codegen_types.vl |
| `main.vl` | 882 | main.vl, pipeline.vl |
| `parser/decl.vl` | 811 | decl.vl, decl_trait.vl |

---

## Phase 4: Stage2 LL → Vela/FFI

**Goal**: Rewrite stage2 hand-written .ll files to Vela + FFI.
Independent of Phase 0 (stage2 runtime is separate from stage1).

| File | LOC | Approach |
|------|-----|----------|
| `test_assert.ll` | 295 | → Vela (string comparison logic) |
| `debug_stubs.ll` | 143 | → Vela (no-op stubs) |
| `fmt_helpers.ll` | 78 | → Vela (string formatting) |
| `abi_flags.ll` | 40 | → Vela (global flag variables) |
| `inline_test_stubs.ll` | 22 | → Vela (weak symbol stubs) |
| `token_list_shims.ll` | 18 | → Vela (token list helpers) |
| `test_entry.ll` | 15 | → Vela (entry trampoline) |
| `net_helpers.ll` | 489 | → Vela + FFI (BSD socket syscalls) |
| `debug_shims.ll` | 353 | → Keep .ll (LLVM DIBuilder C API) |
| `llvm_shims.ll` | 329 | → Keep .ll / partial FFI |
| `target_helper.ll` | 51 | → Keep .ll (LLVM target init) |

**7 files → Vela (~520 LOC), 4 files stay as .ll (~730 LOC)**

---

## Execution Order

```
Phase 0  (velac0 improvements)  — foundational, reduces .ll debt permanently
  ↕ (can run in parallel with Phases 1-2)
Phase 1  (match conversion)     — safe, mechanical, immediate benefit
  ↓
Phase 2a (char literal support) — new language feature, moderate effort
  ↓
Phase 2b (decimal → char)       — cleanup using new feature
  ↓
Phase 3  (file splits)          — structural, needs careful migration
  ↓
Phase 4  (stage2 LL → Vela)     — lowest priority, incremental
```

## Risks & Mitigations

- **velac0 string model change**: High risk — cascades through inject pipeline.
  Mitigate with incremental approach: pass string struct as `{i64, i64}` pair.
- **Match conversion**: Low risk — already tested 10+ arms.
- **File splits break imports**: grep for old module paths before/after.
- **LL rewrites change ABI**: Compare IR before/after with `--emit llvm-ir`.
- **Char literals**: Keep simple — syntactic sugar for integer constant.
