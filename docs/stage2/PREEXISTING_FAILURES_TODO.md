# Pre-existing Test Failures — Investigation & Fix Plan

> **Created:** 2026-07-13
> **Updated:** 2026-08-10 — `pub_fn_no_new_dupes_test` marked ✅ FIXED (TD-OPT-05f);
> its 16 "duplicates" were false positives and its rename advice was wrong (P-LIVE-069)
> **Previously:** 2026-07-21 — added t871/t972/s2rt; removed stale seed-refresh recipe
>
> **Current test results (post-seedless bootstrap, commit d8b5e5f):**
> - macOS ARM64: 223/231 `stage2_all` pass (1 pre-existing: t871 f64)
> - Linux ARM64 Docker: 105/231 pass (PLT reloc linking, Linux runtime)
> - Linux AMD64 Docker: 188/231 pass (1 real: t972 platform SIGSEGV, rest linking)
> - **No regressions from seed removal.** See [`STATUS.md`](STATUS.md) §6.
>
> **Note:** The "Refresh frozen seed" recipe previously in this doc is
> **obsolete** — the frozen seed is deleted (seedless bootstrap). Do not
> attempt seed refresh.

---

## Summary of Fixes (7 commits)

| Commit | Test(s) Fixed | Root Cause |
|--------|-------------|------------|
| `00fe68d` | t201_version | Bridge `detect_expr_type` missing InterpStr/FloatLit cases + string field method dispatch (`v.prerelease.len()` → `@len` not `@List.len`) |
| `6420500` | t521_mmio | Bridge `expr_is_string` missing `field_name`/`register_name`/`bitfield_name` → `==` on string fields fell through to pointer comparison |
| `0a7ca66` | t732_json_serde | f64 calling-convention mismatch: bridge declared `__vela_f64_to_string(i64)` but runtime defines `(double)` → added i64-ABI shim |
| `c7b2068` | t623_marshal | Bridge `parse_int_value` only parsed decimal digits — hex literals `0xFF` parsed as `0` → added hex parsing |
| `de531c3` | t509, t668, t669 | Field-access scan picked wrong struct (TaskGroup over ChildTask) → fewest-fields heuristic; match codegen dereferenced small enum tags as pointers → `< 256` check |

---

## Current Pre-Existing Failures (2026-07-21)

These failures exist on the current tree and are **not caused by the seed
removal**. They are tracked for future fix work.

### t871_json_build_float — f64 formatting (all platforms)

- **Symptom:** `json_build2_float` produces `5.21501946893318e-310` instead
  of a negative number for the "negative" test case.
- **Root cause:** `__vela_f64_to_string` codegen mishandles negative
  f64 values under the i64 ABI (the f64 is bit-cast to i64, but the sign
  bit / exponent extraction is wrong).
- **Fix path:** Audit `__vela_f64_to_string` in
  `bootstrap/stage2/runtime/f64_format.ll` — the i64→f64 bit-cast and
  sign extraction logic. Compare with the `dtoa` reference.
- **Blocks:** Nothing (cosmetic — JSON float output is wrong, but integer
  and string JSON are fine).

### t972_platform — @platform body skipped on mismatch (Linux)

- **Symptom:** SIGSEGV (exit 139) on Linux. The test calls
  `platform_native()` which is annotated `@platform(os: "darwin", arch: "aarch64")`.
  On Linux, `fn_platform_mismatch()` returns true → body is skipped (external
  declaration only) → calling the undefined function crashes.
- **Root cause:** Test design issue, not a codegen bug. `main()` calls
  platform-specific functions unconditionally.
- **Fix path:** Either (a) tag the test as `darwin_arm64`-only in
  `BUILD.bazel`, or (b) add conditional logic in `main()` that only calls
  matching platform functions.
- **Blocks:** Nothing.

### s2rt_isolated_dispatch_shims — broken filegroup refs (all platforms)

- **Symptom:** ~120 tests skipped with "NO STATUS" in Docker arm64.
- **Root cause:** The `s2rt_isolated_dispatch_shims` target was removed
  (DEC-039, `pf-4d-A`) but filegroup references in `BUILD.bazel` (lines
  ~1034, 1088, 1133, 1184) were never cleaned up.
- **Fix path:** Remove the dead `:s2rt_isolated_dispatch_shims` references
  from the filegroups in `bootstrap/stage2/BUILD.bazel`.
- **Blocks:** ~120 tests can't build/run in Docker until fixed.

### ~~pub_fn_no_new_dupes_test~~ — ✅ FIXED 2026-08-10 (TD-OPT-05f)

**This entry was wrong in every part and is kept only so it is not re-derived.**
It described the 16 reported names (`json_extract_string`,
`json_parse_value_at`, `json_skip_array`, `json_skip_object`, and 12 ×
`tui_backend_*`) as real duplicates, prescribed renaming one definition, and
claimed the failure cascade-skipped the rest of `//bootstrap/...`.

- **All 16 were false positives.** The rule globbed `glob(["src/**/*.vl"])` —
  the *union* of the source tree — while the compiler's actual compilation unit
  is `_COMPILER_LL_SRCS`. The 12 `tui_backend_*` come from
  `src/stdlib/tui/backend_ansi.vl` and `backend_ncurses.vl`, and
  `_COMPILER_LL_SRCS` excludes **both**, so neither file is compiled and there
  is not even one symbol. The 4 `json_*` come from the tier1/tier2/tier3
  parsers, of which `_JSON_TIER_EXCLUDE` drops all and `_JSON_TIER_SRCS` adds
  back **exactly one**. Two files that are never linked together cannot collide.
- **The prescribed remedy was the wrong one.** Renaming would have churned
  working code and left the actual defect — the wrong `srcs` — in place. See
  **P-LIVE-069**: *do not "fix" a union false positive by renaming source.*
- **The "Blocks" claim was never true.** A failing test does not cascade-skip
  the rest of the build; `bazel test //bootstrap/... --keep_going` is and
  remains the canonical command.
- **Actual fix:** `srcs = _COMPILER_LL_SRCS`, allowlist 19 → 7 (the 12 removed
  entries were all `json_*` tier artefacts), plus a new
  `//bootstrap/stage2:pub_fn_no_new_dupes_bridge_test` over `_BRIDGE_SRCS`.
  Both are green.
- **Note:** the 7 surviving allowlist entries are *real* cross-file collisions,
  and six of them are live or latent wrong-answer bugs (3 live-or-conditional,
  3 latent; only `is_power_of_two` is benign) — tracked separately as
  **TD-DUP-01** in [`TECH_DEBT.md`](TECH_DEBT.md). That is a code problem, not a
  guard problem; the guard is correct as it stands.

---

## velac1 Fixes Applied (bootstrap/stage1/src/codegen/)

### Bug 1 — emit_typed_load fallback (codegen.vl:1200)
- **Root cause:** Fallback returned `typed_reg` (a typed LLVM value) without converting to i64
- **Fix:** Added `ptrtoint ptr %r{typed_reg} to i64` conversion before returning
- **File:** `bootstrap/stage1/src/codegen/codegen.vl` line ~1200

### Bug 3 — type_expr_to_llvm uses == (codegen.vl:1989-2009)
- **Root cause:** velac0 (Go) compiles `==` on strings as pointer comparison, not content.
  `type_expr_to_llvm` used `n.name == "bool"` which always returned false → bool type
  fell through to `%bool*` (struct pointer) instead of `i1`.
- **Fix:** Replaced ALL `==` with `__local_string_eq` / `__expr_string_eq` / `__stmt_string_eq`
  across `codegen.vl`, `expr.vl`, `stmt.vl` (including `type_size`, `detect_expr_type`, etc.)
- **Files:** `codegen.vl`, `expr.vl`, `stmt.vl`

### Bug 4 — Match arm double terminator (expr.vl:1558+)
- **Root cause:** After `emit_match_arm_body(arm_body)`, an unconditional `br label %end`
  was emitted. If the arm body contained a `return`, `ret` was already emitted →
  invalid LLVM IR (two terminators in one basic block). LLVM optimized away the arm.
- **Fix:** Added `last_was_terminator: bool` field to `Emitter` struct.
  Set to `true` in `Stmt.Return`, `Stmt.Break`, `Stmt.Continue`.
  Reset to `false` after labels (`L{arm_label}:`, `L{then_label}:`, etc.).
  Guarded `br label %L{end_label}` with `if self.last_was_terminator == false`.
- **Files:** `codegen.vl` (struct + init), `expr.vl` (match arms, if-else), `stmt.vl` (return/break/continue)

### == OR fix — REVERTED
- **Attempted fix:** Changed `==` operator to use `str_eq` when EITHER operand is
  string (OR instead of AND).
- **Why reverted:** When `+` concatenation produces a "string" type
  (`infer_expr_value_kind` returns "string" for `a + b` if either is string),
  the `==` operator would call `str_eq` with an i64 value (not a string pointer).
  `str_eq` → `strcmp(i64_value, ...)` → segfault.
- **Lesson:** The `==` string detection must check if BOTH operands are strings
  (the original AND condition). The issue on Linux ARM64 is NOT from the `==`
  operator but from field-access codegen returning garbage pointers.

---

## Stage2 &-handler Fix (bootstrap/stage2/src/codegen/expr.vl:846)

### Root cause
`poll_outer(&mut frame, waker)` passed the **alloca** (holding the frame ptr)
instead of the **loaded frame ptr**. poll_outer GEPs on the 8-byte alloca → garbage.

### Fix: Inverted primitive check
```
// Before (broken): abi_is_typed() AND is_ptr_type(sym_type) AND str_eq(sym_type,"")
// After (working): if sym_needs_load AND NOT primitive → load
if str_eq(sym_type, "i64") or str_eq(sym_type, "i32") or ... {
    return alloca_ptr  // primitive → return address
}
// else → load the pointer value
const ld = LLVMBuildLoad2(b, ctx.ty_ptr, alloca_ptr, "ref")
return ld
```

### Why the original conditions failed
1. `abi_is_typed()` returns 0 in the bridge's non-typed ABI
2. `is_ptr_type(sym_type)` failed because `byte_at` returns 0 for empty strings
   (bounds check: `index >= length` → 0 >= 0 → true → out of bounds → returns 0)
3. `str_eq(sym_type, "")` failed for unknown reasons (likely string representation
   mismatch between data pointers and struct pointers in the i64 ABI)

The inverted check works because `str_eq` correctly identifies known primitive
type names ("i64", "i32", etc.) — these are string literals that match exactly.

---

## InterpStr Fix (bootstrap/stage2/src/codegen/stmt.vl:829)

- **Root cause:** `detect_expr_type` was missing `Expr.InterpStr` case.
  `var result = "{v.major}.{v.minor}.{v.patch}"` was typed as "i64" instead of "string".
  `interp_to_string` called `__vela_i64_to_string(string_pointer)` → decimal representation
  of the pointer address (e.g., "105553158734472").
- **Fix:** Added `Expr.InterpStr(_) => { return "string" }` to `detect_expr_type`.
- **Note:** Fix is in velac2's codegen. The frozen seed's `format_version` still has
  the bug. Need to refresh the seed to fix t201.

---

## 7 Pre-existing Failures — ALL FIXED (macOS ARM64)

### t201_version — FIXED (commit 00fe68d)
- **Symptom:** `next_patch 1.2.3: 105553158734472+4374798664` (should be `1.2.4`)
- **Root cause:** The bridge's `detect_expr_type` (bridge/codegen/stmt.vl) was
  missing the `Expr.InterpStr` case that src/codegen/stmt.vl already had. This
  caused `var result = "{v.major}..."` to be typed as i64 instead of string.
  Additionally, `v.prerelease.len()` resolved to `@List.len` (list length)
  instead of `@len` (string length) because the chained-field-call branch
  used `guess_receiver_type` (which defaults `.len()` to List) without
  checking if the receiver is a string.
- **Note:** The doc previously said this needed a "seed refresh" but commit
  `cff0bff` flipped `compiler_ll` from `velac2_frozen` to `velac2_bootstrap`
  (seedless bootstrap), so the frozen seed is no longer used for `stage2_lib`.
  The real fix belongs in the bridge codegen.

### t521_mmio — FIXED (commit 6420500)
- **Symptom:** `modify duplicate rejected: no` (should be `yes`)
- **Root cause:** `validate_modify_op` (src/types/mmio.vl:311) uses `==` on
  `.field_name` (a string). The bridge's `expr_is_string` didn't recognize
  `field_name` as a string field → `==` fell through to pointer comparison →
  duplicate field names not detected (different string objects have different
  pointers).
- **Fix:** Added `field_name`, `register_name`, `bitfield_name` to the bridge's
  known string field lists (`expr_is_string` and `interp_guess_field_type`).

### t732_json_serde_primitives — FIXED (commit 0a7ca66)
- **Symptom:** `FAIL f64_serialize` — `x.serialize()` != `__vela_f64_to_string(3.14)`
- **Root cause:** The bridge (velac2_bootstrap) uses the everything-is-i64 ABI:
  it declares `__vela_f64_to_string` as `i64(i64)` and passes the f64 value
  bitcast to i64 in a general-purpose register (x0). But the runtime function
  is defined as `ptr(double)` and reads the value from d0 (floating-point
  register). This calling-convention mismatch meant `f64.serialize()` produced
  garbage while the test's direct `__vela_f64_to_string(3.14)` call (velac2-
  compiled, typed ABI) was correct.
- **Fix:** Added `__vela_f64_to_string_i64(i64)` shim to the runtime (both
  stage1 and stage2 copies of f64_format.ll) that bitcasts i64→double, delegates
  to the real function, and ptrtoints the result back to i64. Updated
  serializable.vl, emit.vl, emit_v2.vl to call the i64 shim.

### t623_marshal_encode_decode — FIXED (commit c7b2068)
- **Symptom:** 5 cases (b,f,g,h,j) producing wrong values (210, 605, 700, 801, 1009)
- **Root cause:** The bridge's `parse_int_value` (bridge/codegen/expr_match.vl)
  only parsed decimal digits (0-9) and silently ignored all other characters
  including the `0x` prefix and hex digits A-F. This meant:
  - `0xFFFFFFFFFFFFFFFF` → 0 (not -1)
  - `0x8000000000000000` → 8000000000000000 (decimal, not hex 2^63)
  - `0xFF` → 0 (not 255)
  - `0xAB` → 0 (not 171)
- **Fix:** Detect `0x`/`0X` prefix and parse subsequent hex digits (0-9, a-f,
  A-F) with base-16 accumulation. LLVM mul wraps around so full 64-bit
  patterns like `0xFFFFFFFFFFFFFFFF` are produced correctly.

### t509_taskgroup, t668_async_taskgroup_smoke, t669_async_channel_smoke — FIXED (commit de531c3)
- **Symptoms:**
  - t509: `pending count: 1` (should be 3), state=Running (should be Done)
  - t668: wrong task group state transitions
  - t669: SIGSEGV (exit 139) after `channel_try_recv` on empty channel
- **Root causes (two bugs):**
  1. **Field-access struct scan** (expr_compound.vl): the general field-access
     fallback scanned the struct registry last-to-first, picking the LAST struct
     with a matching field name. When both ChildTask (5 fields) and TaskGroup
     (10 fields) have a "state" field, TaskGroup won → `child.state` read offset
     8 (index) instead of offset 16 (state). So child 0 looked Pending (index=0),
     children 1,2 looked Completed/Failed (index=1,2).
     **Fix:** Scan ALL matching structs and pick the one with the FEWEST fields
     — list elements are typically smaller than containers.
  2. **Match tag extraction** (expr_match.vl): the match codegen checked
     `is_null` (== 0) to decide between dereferencing (heap pointer) and masking
     (raw tag). No-payload enum variants like `RecvResult.Empty` return i64 1
     (the tag), which is non-null → dereferenced as pointer → SIGSEGV.
     **Fix:** Check `< 256` (unsigned) instead of `== 0` — raw tags are 0-255,
     heap pointers are > 4GB on macOS ARM64.

---

## Remaining Platform-Specific Issues

### Linux ARM64 Docker — FIXED (commit 9def483 + 847fbb8)
- **Symptom:** `velac2_bootstrap` segfaults when compiling ANY src/ file on Linux ARM64.
  Crash was during parsing ("velac2: [1/2] parsing...").
- **Root cause:** velac1 resolves `.len()` on untyped List locals to `@len` (string
  length, reads `ptr-8`) instead of `@List.len` (list length, reads `len` field).
  On macOS, `@len` returns 0 for empty lists (malloc metadata at `ptr-8` is zero).
  On Linux glibc, malloc metadata at `ptr-8` is the chunk size (non-zero) →
  `ann_count != 0` → `List.__index` on empty list → null data ptr → SIGSEGV
  in `Parser.inject_sandbox_installs`.
- **Fixes applied:**
  1. Replace `.len()` with explicit `List.len()` in parser source (decl_sandbox.vl,
     decl.vl) for List locals that may be empty.
  2. Change struct accessor linkage from `LLVMExternalWeakLinkage` (10) to
     `LLVMWeakAnyLinkage` (5 = `weak`) in bridge codegen (decl_types.vl).
  3. Add `-Wl,--gc-sections` to Linux test linker flags (test.bzl) to remove
     unused `llvm_shims.o` functions that reference LLVM C API symbols not
     linked into test binaries, eliminating `R_AARCH64_NONE` PLT entries.
- **Status:** ✅ FIXED. All 7 tests pass on Linux ARM64 Docker.

### Linux AMD64 Docker — FIXED with -no-pie (QEMU emulation, commit 7a05fb9)
- **Symptom:** `clang: error: linker command failed with exit code 1`
  Error: `relocation R_X86_64_32S against '.rodata' can not be used when making
  a PIE object; recompile with -fPIE`
- **Root cause:** Under QEMU x86-64 emulation on ARM64 host, Go/LLVM produce
  non-PIC object files. The linker tries to create a PIE executable, which
  requires PIC relocations.
- **Fix:** Added `-no-pie` to `vela_ll_binary` and `vela_test` linker flags
  when the target triple contains `x86_64`. Also added AMD64 cross-compilation
  packages (`gcc-x86-64-linux-gnu`, `libc6-dev-amd64-cross`) to the Dockerfile
  and `--config=x86_64` to `.bazelrc` for future native cross-compilation.
- **Status:** ✅ velac1-compiled tests (t201, t521, t509, t623) pass on AMD64
  Docker. velac2-compiled tests (t660, t732, etc.) crash in velac2 during IR
  generation — a separate x86-64 codegen issue, not a linking problem.

---

## How to Rebuild and Test

### Rebuild after code changes
```bash
# Force clean rebuild (Bazel action cache can be stale)
bazel shutdown
rm -rf /tmp/vela_cache && mkdir /tmp/vela_cache
bazel build //bootstrap/stage1:velac1 //bootstrap/stage2:velac2_bootstrap //bootstrap/stage2:velac2 \
  --disk_cache=/tmp/vela_cache
```

### Run tests
```bash
# Full stage2 suite
bazel test //bootstrap/tests:stage2_all --test_output=summary --disk_cache=/tmp/vela_cache

# Specific async tests
bazel test //bootstrap/tests:t661_async_countdown //bootstrap/tests:t660_async_simple_await \
  --test_output=errors --disk_cache=/tmp/vela_cache
```

### Docker ARM64 test
```bash
docker run --rm --memory=12g --cpus=8 \
  -v "$(pwd):/workspace" -w /workspace \
  vela-builder:arm64 \
  bazel test //bootstrap/tests:t661_async_countdown --test_output=errors
```

### Refresh frozen seed (for t201 fix)
```bash
# 1. Build velac2 with the InterpStr fix
bazel build //bootstrap/stage2:velac2

# 2. Use velac2 to recompile the version.vl source
bazel-bin/bootstrap/stage2/velac2 bootstrap/stage2/src/tools/mod/version.vl > /tmp/version.ll

# 3. Replace the frozen seed
cp /tmp/version.ll bootstrap/stage2/seed/bootstrap_stage2_src_tools_mod_version.ll

# 4. OR refresh ALL seed files (see seed_ll_pass1 rule in BUILD.bazel)
```

---

## Key Files

| File | Purpose |
|------|---------|
| `bootstrap/stage1/src/codegen/codegen.vl` | velac1 codegen (Emitter struct, emit, type_expr_to_llvm, etc.) |
| `bootstrap/stage1/src/codegen/expr.vl` | velac1 expression codegen (==, match, etc.) |
| `bootstrap/stage1/src/codegen/stmt.vl` | velac1 statement codegen (return, const decl, etc.) |
| `bootstrap/stage2/src/codegen/expr.vl` | velac2 expression codegen (&-handler, float_lit, etc.) |
| `bootstrap/stage2/src/codegen/stmt.vl` | velac2 statement codegen (var_decl, detect_expr_type, etc.) |
| `bootstrap/stage2/bridge/codegen/expr.vl` | Bridge override of expr.vl (Amp handler = `return operand`) |
| `bootstrap/stage2/bridge/codegen/stmt.vl` | Bridge override of stmt.vl (var_decl, detect_expr_type) |
| `bootstrap/stage2/seed/*.ll` | Frozen seed LLVM IR (pre-compiled by older velac2) |
| `bootstrap/stage2/BUILD.bazel` | Build rules (_BRIDGE_OVERRIDES, seed_ll_pass1, etc.) |
| `bootstrap/tests/stage2/t201_version.vl` | t201 test source |
| `bootstrap/tests/stage2/t521_mmio.vl` | t521 test source (validate_modify_op is a stub) |
| `bootstrap/tests/velac2/t732_json_serde_primitives.vl` | t732 test source |
| `bootstrap/stage1/stdlib0/runtime/string_ops.ll` | str_eq runtime implementation |
| `bootstrap/stage1/stdlib0/string/string_shims.ll` | byte_at runtime implementation |

---

## Architecture Notes

### Bootstrap chain
```
velac0 (Go) → velac1 (stage1) → velac2_bootstrap (bridge) → velac2 (production) → velac2_self
```

### Key ABI facts
- **velac1**: compiles bridge + stage2 tests. All LLVM handles are u64 (i64).
  Strings are i64 (pointer to byte data, with length at ptr-8).
  Uses `__local_string_eq` / `__expr_string_eq` / `__stmt_string_eq` for string comparison.
  velac0 (Go) compiles `==` on strings as pointer comparison (Bug 3).
- **Bridge (velac2_bootstrap)**: built by velac1 from bridge/ + src/ (with _BRIDGE_OVERRIDES).
  Overrides: `expr.vl`, `expr_calls.vl`, `stmt.vl`, `stmt_control.vl`, `expr_strings.vl`, etc.
  Uses non-typed ABI (`abi_is_typed()` returns 0).
- **velac2**: built by bridge from src/. Uses the REAL codegen (src/codegen/).
  velac2's codegen_unary has the inverted-primitive-check Amp handler.
- **Frozen seed**: pre-compiled .ll files in `bootstrap/stage2/seed/`.
  Generated by older velac2. Can be refreshed by recompiling with current velac2.
  Last refresh: commit `6138ae5` ("stage2: refresh seed after List<bool> fix").
