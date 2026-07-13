# Pre-existing Test Failures — Investigation & Fix Plan

> **Created:** 2026-07-13
> **Context:** After fixing the async executor `&`-handler (4 async tests fixed),
> 7 pre-existing failures remain. This document captures the investigation results
> and planned next steps for a follow-up session.
>
> **Test results:** 217 pass, 7 fail (pre-existing), 0 regressions (macOS ARM64)

---

## Commits Made (5)

| Commit | Description | Status |
|--------|-------------|--------|
| `f92c25d` | velac1 codegen fixes: Bug 1 (emit_typed_load fallback), Bug 3 (==→__local_string_eq), Bug 4 (match arm double terminator) + stage2 &-handler | ✅ Working |
| `abea93e` | Async &-handler: inverted primitive check (primitives→alloca, else→load) | ✅ 4 async tests pass |
| `e8c9d43` | == OR fix (use str_eq when EITHER operand is string) | ❌ Reverted — caused bridge crash |
| `a50221a` | Revert == OR fix | ✅ Bridge stable |
| `3914803` | InterpStr fix in detect_expr_type | ✅ In velac2 codegen (needs seed refresh) |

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

## 7 Pre-existing Failures (macOS ARM64)

### t201_version — InterPStr type detection (FIXED in codegen, needs seed refresh)
- **Symptom:** `next_patch 1.2.3: 105553158734472+4374798664` (should be `1.2.4`)
- **Root cause:** `detect_expr_type` missing `Expr.InterpStr` → var typed as "i64"
  → `__vela_i64_to_string` called on string pointer → decimal address output
- **Fix applied:** InterpStr case added to `detect_expr_type` in `src/codegen/stmt.vl`
- **Remaining:** Frozen seed's `format_version` still has the bug.
  **Need to refresh seed** with fixed velac2.
- **How to refresh seed:**
  1. Build velac2 with the fix: `bazel build //bootstrap/stage2:velac2`
  2. Use velac2 to recompile src/tools/mod/version.vl → new .ll
  3. Replace `bootstrap/stage2/seed/bootstrap_stage2_src_tools_mod_version.ll`
  4. OR: refresh ALL seed files (see `seed_ll_pass1` rule in BUILD.bazel)

### t521_mmio — Missing implementation (validate_modify_op is a stub)
- **Symptom:** `modify duplicate rejected: no` (should be `yes`)
- **Root cause:** `validate_modify_op` is a forward declaration with no implementation.
  The linker uses a stub that returns "" (empty string). The duplicate check
  `str_eq(dup_err, "") == 0` → `str_eq("", "") == 0` → `1 == 0` → false → "no".
- **Fix needed:** Implement `validate_modify_op` in the stdlib0 runtime (`.ll` file)
  OR in a stage2 runtime shim. The function should check for duplicate field names
  in `TestMmioFieldAssign` list and return an error string if duplicates found.
- **File:** Look in `bootstrap/stage1/stdlib0/` for the runtime shim, or create one.

### t732_json_serde_primitives — f64 serialization
- **Symptom:** `FAIL f64_serialize` (all other cases pass: i64, string, bool, roundtrips)
- **Root cause:** `x.serialize()` produces a different string than
  `__vela_f64_to_string(3.14)`. Likely an f64 bitcast issue in the json serialize
  codegen or the `__vela_f64_to_string` runtime function.
- **Investigation needed:**
  1. Check `codegen_float_lit` (src/codegen/expr.vl:215) — uses `LLVMBuildBitCast`
  2. Check json serialize for f64 (src/codegen/json_serialize.vl)
  3. Check `__vela_f64_to_string` in stdlib0 runtime
  4. Compare actual vs expected output for the f64 case

### t623_marshal_encode_decode — Marshal encoding wrong values
- **Symptom:** Several cases produce wrong values:
  - `case_b bytes_encode: 210` (should be 0/ok)
  - `case_f decode_bytes: 605` (should be 0/ok)
  - `case_g i64_bits: 700` (should be 0/ok)
  - `case_h byte_len_overflow: 801` (should be 0/ok)
  - `case_j batch_mixed: 1009` (should be 0/ok)
- **Root cause:** Marshal encoding functions in stdlib0 runtime have bugs.
  The wrong values (210, 605, 700, 801, 1009) look like encoded error codes
  or garbage from mis-compiled runtime functions.
- **Investigation needed:**
  1. Find the marshal encoding functions in stdlib0 runtime
  2. Check if they use `==` for string comparison (same Bug 3)
  3. Check if the return values are error codes or garbage

### t509_taskgroup, t668_async_taskgroup_smoke, t669_async_channel_smoke — Non-deterministic
- **Symptom:** Tests show "PASS" in output but Bazel reports "FAILED".
  The output differs between runs (race conditions in async task groups/channels).
- **Root cause:** Likely race conditions in the async runtime. The tests produce
  different output on each run (timing-dependent).
- **Investigation needed:**
  1. Run each test multiple times to confirm non-determinism
  2. Check if the async runtime uses `==` for string comparison (Bug 3)
  3. Check if the race is from a codegen bug or a genuine timing issue
  4. These might be genuinely non-deterministic (hard to fix)

---

## Linux ARM64 Docker — Bridge segfault (pre-existing)

- **Symptom:** `velac2_bootstrap` segfaults when compiling ANY src/ file on Linux ARM64.
  Crash is during parsing ("velac2: [1/2] parsing...").
- **GDB backtrace:**
  ```
  #0  __GI_strcmp at ../sysdeps/aarch64/strcmp.S:136
  #1  str_eq()
  #2  Parser.parse_decl()    ← calls str_eq(ann, "feature") with garbage pointer
  #3  Parser.parse_file()
  #4  __vela_user_main()
  #5  __vela_bootstrap_main()
  #6  main()
  ```
- **Root cause:** velac1's field-access codegen returns a garbage pointer on Linux
  ARM64. The `parse_simple_annotation()` function returns a string (from a field
  access on the parser struct). The garbage pointer is valid on macOS (mapped memory)
  but invalid on Linux (unmapped) → `strcmp` crashes.
- **NOT from our changes:** The crash happens with and without our velac1 fixes.
- **Investigation needed:**
  1. Check velac1's codegen for struct field access (how `__field_get_*` generates GEP)
  2. Check if the struct layout is different on Linux vs macOS
  3. Check if `parse_simple_annotation` returns a field value that's garbage
  4. The `==` OR fix was an attempt to fix this but caused a different crash
     (str_eq called with i64 values from `+` concatenation)

## Linux AMD64 Docker — Linker error (pre-existing)
- **Symptom:** `clang: error: linker command failed with exit code 1`
- **Root cause:** The AMD64 Docker image runs under QEMU emulation on the ARM64
  host. QEMU emulation is slow and has issues with linking. This is NOT a code bug.
- **Fix needed:** Run on a native AMD64 host, or fix the QEMU emulation issue.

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
