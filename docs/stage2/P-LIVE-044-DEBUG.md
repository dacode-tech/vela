# P-LIVE-044: Chained Struct Field Access Crash — Debug & Fix Plan

> Created: 2026-03-19
> Status: **FIXED** — Commit 624bdf7
> Severity: CRITICAL — blocks T.8 full, B.3a-c, B.4
> ABI context: Typed ABI is DEFAULT (commit 00d1105), but gaps remain

## Resolution

**Root cause**: The codegen_field fallback path used string `==` (pointer
comparison under i64 ABI) to match field names in the struct registry.
Strings from different AST sources (FieldDecl vs FieldExpr) have different
pointers, so `o.inner.val` never matched Inner's "val" field.

**Fix**: Use `infer_field_expr_type()` to determine the sub-expression's
struct type before the fallback search, then use `lookup_struct_field_index`
+ direct GEP (same path as the Ident branch). Also fixed inttoptr gap in
`resolve_cross_module_getter` and fallback getter calls.

**Discovery**: Byte-by-byte comparison was attempted first but caused 45min
hangs during self-host compilation — nested var/for/if reassignment triggers
a seed codegen bug (tracked as P-LIVE-045).

**Test**: t422_struct_chain_field (14 cases). 210/211 full suite pass.

## Problem Statement

Under both i64 and typed ABI, the following patterns crash when compiling
velac2 with MIR analysis passes wired:

| Pattern | Example | Crash Location |
|---------|---------|----------------|
| Chained field access | `blk.stmts.push(x)` | Field getter call |
| Module-level struct field | `_body.params.push(x)` | GEP on global |
| Struct return from method | `mb.finish()` → MirBody | Return conversion |
| Wrapper function delegation | `wrap(f) { inner(f) }` | Stack corruption |

These are NOT random crashes — they have a single root cause in codegen.

## Root Cause Analysis

### The Core Problem

Velac2 uses i64 as its internal value representation. Struct pointers are
stored as i64 (via `PtrToInt`). When typed ABI is active, function signatures
use proper LLVM types (ptr, i32, etc.), but **three conversion gaps** exist
where i64 values are passed to functions expecting ptr without conversion.

### Gap 1: Field getter fallback path (CRITICAL)

**File**: `bootstrap/stage2/src/codegen/expr.vl:1676-1695`

```
codegen_field() general fallback:
  const obj = codegen_expr(ctx, &e.x)   // returns i64
  ...
  gargs.push(obj)                        // i64 value
  if abi_is_typed() != 0 {
      const gfn_ty = ... (ctx.ty_ptr, 1) // getter expects ptr param
      return vela_build_call(... gargs)   // PASSES i64 AS ptr ← BUG
  }
```

**Impact**: Any `a.b` where `a` is NOT a direct identifier (e.g., result of
another function call, or chained like `a.b.c`) hits this fallback. The i64
value from `codegen_expr` is passed to a getter expecting ptr without
`LLVMBuildIntToPtr`.

**Fix**: Insert `obj = LLVMBuildIntToPtr(ctx.builder, obj, ctx.ty_ptr, "f.ptr")`
before pushing to gargs in typed ABI mode.

### Gap 2: Module-level variables always i64

**File**: `bootstrap/stage2/src/codegen/decl.vl:918-923`

```
fn codegen_module_var(ctx, d) void {
    const global = LLVMAddGlobal(ctx.module, ctx.ty_i64, d.name)  // ALWAYS i64
    ...
}
```

**Impact**: Module-level struct variables (like `var _mir_stored_body: MirBody`)
are stored as i64 globals. When loaded and used for field access, the value is
i64 but typed-ABI getters expect ptr. This is the same as Gap 1 but at module
scope — the loaded i64 flows into the general fallback path.

**Fix**: This is automatically fixed by Gap 1's fix, since module vars flow
through `codegen_ident` → i64 → `codegen_field` fallback. No separate fix needed
IF Gap 1 is fixed. But a proper fix would make module vars typed (ptr for structs).

### Gap 3: Field getters always return i64

**File**: `bootstrap/stage2/src/codegen/decl.vl:598-633`

```
emit_field_getter_typed():
    // Loads field as i64, returns i64
    const val = LLVMBuildLoad2(ctx.builder, ctx.ty_i64, gep, fname)
    LLVMBuildRet(ctx.builder, val)
```

**Impact**: When a field IS a struct pointer (e.g., `body.blocks` is a
`List<MirBlock>`), the getter returns i64. If the caller chains `.len()` or
`.push()` on it, the i64 result hits Gap 1 again.

**Fix**: Not strictly needed if Gap 1 is fixed (the caller will convert
i64→ptr). But for completeness, field getters COULD return ptr for pointer-typed
fields. This is a Phase 2 optimization.

---

## Diagnosis Steps (ordered)

### Step 1: Create minimal reproduction tests

Create test files that isolate each gap. These should be velac2-compilable
`.vl` files under `bootstrap/stage2/tests/`.

```
Test A: Simple struct field access (BASELINE — should already work)
  struct Foo { x: i64 }
  fn get_x(f: &Foo) i64 { f.x }

Test B: Chained field access (Gap 1)
  struct Inner { val: i64 }
  struct Outer { inner: Inner }
  fn get_inner_val(o: &Outer) i64 { o.inner.val }

Test C: Function-returned struct field access (Gap 1)
  fn make_foo() Foo { Foo { x: 42 } }
  fn test() { const v = make_foo().x }

Test D: Method call on field result (Gap 1 + Gap 3)
  struct Container { items: List<i64> }
  fn count(c: &Container) i64 { c.items.len() }

Test E: Module-level struct var field access (Gap 2)
  var _state: Foo = Foo { x: 0 }
  fn get_state_x() i64 { _state.x }
```

### Step 2: Examine generated IR for each test

For each test, compile with `--emit-ir` (or equivalent) and inspect:

```bash
# Generate LLVM IR
./velac2 --typed-abi test_file.vl > test_file.ll 2>&1

# Check for inttoptr before getter calls
grep -A5 '__field_get_' test_file.ll

# Check module var types
grep '@_state' test_file.ll
```

**What to look for**:
- Is `inttoptr` present before each getter call with typed ABI?
- Are getter function signatures using `ptr` for self param?
- Does the caller convert i64→ptr before passing to typed getter?

### Step 3: Test in lldb with crash-triggering code

```bash
cd /Users/mouse/RPM/vela/bootstrap/stage1 && lldb -b -Q \
  -o 'run ../stage2/tests/t_plive044_chain.vl' \
  -o 'register read x0 x1 pc lr' \
  -o 'thread backtrace all' \
  -- ./velac1 </dev/null | cat
```

### Step 4: Verify the fix with IR diff

After applying the Gap 1 fix:
```bash
# Before fix
./velac2_old test_chain.vl > before.ll 2>&1
# After fix
./velac2_new test_chain.vl > after.ll 2>&1
diff before.ll after.ll
```

Expected diff: `inttoptr` instructions appear before `call @Type.__field_get_*`
in the generated IR.

---

## Fix Plan

### Phase 1: Gap 1 fix (minimum viable — unblocks T.8)

**File**: `bootstrap/stage2/src/codegen/expr.vl`
**Location**: Lines 1686-1692 (general field getter fallback)

**Change**:
```
// BEFORE (line 1688):
gargs.push(obj)

// AFTER:
if abi_is_typed() != 0 {
    const obj_ptr = LLVMBuildIntToPtr(ctx.builder, obj, ctx.ty_ptr, "f.ptr")
    gargs.push(obj_ptr)
} else {
    gargs.push(obj)
}
```

This is a ~5-line change in a single location.

**Risk**: LOW — only affects the typed-ABI path in the general fallback.
The direct struct field access path (lines 1646-1664) already does inttoptr.

### Phase 2: Validate and harden (after Phase 1 works)

1. **Typed module-level vars**: Change `codegen_module_var` to use `ctx.ty_ptr`
   when the variable type is a struct. This requires type tracking for module vars.
   - Lower priority: Gap 1 fix handles the symptom.

2. **Typed field getter returns**: Change `emit_field_getter_typed` to return
   `ptr` when the field is a pointer type. Requires field type tracking in the
   struct registry.
   - Lower priority: optimization only.

3. **Method call receiver conversion**: Verify `codegen_method_call` properly
   converts i64→ptr for the receiver in all cases.
   - Check: `expr.vl:1325` — `recv_val` from `codegen_ident` is i64.
   - The existing `i64_to_typed_arg` at line 1349 should handle this IF the
     method is registered. Verify registration coverage.

### Phase 3: Wire MIR analysis passes (after Phase 1+2 verified)

1. Re-attempt `finish()` → MirBody return
2. Pass `&MirBody` to analysis functions
3. Wire `mir_run_passes()` with actual pass calls
4. Remove stub getters, replace with real pass results

---

## Verification Plan

### Gate 1: Phase 1 fix (Gap 1)

- [ ] Test A-E all compile and run correctly
- [ ] velac2 self-compiles with fix applied
- [ ] 210/210 tests pass
- [ ] Self-host triple build still produces identical .ll

### Gate 2: MIR pass wiring

- [ ] `mir_run_passes()` calls `check_borrows()` without crash
- [ ] `mir_run_passes()` calls `check_lifetimes()` without crash
- [ ] `mir_run_passes()` calls `analyze_escapes()` without crash
- [ ] `mir_run_passes()` calls `compute_liveness()` + DCE without crash
- [ ] All analysis passes complete for all 151 source files
- [ ] No performance regression (< 10% compile time increase)

### Gate 3: B.4 self-host with analysis

- [ ] `velac2_self` built with `--hir --mir` active
- [ ] Full test suite passes
- [ ] Triple build verified
- [ ] Tag `stage2-b4`

---

## Test Files to Create

| Test ID | File | Tests | Gap |
|---------|------|-------|-----|
| t423 | `t423_struct_chain_field.vl` | `o.inner.val` chained access | Gap 1 |
| t424 | `t424_fn_return_field.vl` | `make_foo().x` access on return | Gap 1 |
| t425 | `t425_method_on_field.vl` | `c.items.len()` method on field | Gap 1+3 |
| t426 | `t426_module_struct_var.vl` | Module-level struct field access | Gap 2 |
| t427 | `t427_struct_return_body.vl` | Function returning struct, caller reads fields | Gap 1 |

---

## Dependencies

```
Phase 1 (Gap 1 fix)
  └── Gate 1 verification
       └── Phase 2 (harden)
            └── Phase 3 (MIR wiring)
                 └── Gate 2 verification
                      └── B.4 (self-host with analysis)
                           └── Gate 3 verification
```

## Related Pitfalls

| Pitfall | Relation |
|---------|----------|
| P-LIVE-039 | Same family: module-level struct field corruption |
| P-LIVE-040 | Adjacent: stack layout sensitivity (RESOLVED) |
| P-LIVE-031 | Adjacent: method dispatch type confusion |

## Notes

- The Gap 1 fix is intentionally minimal (~5 lines). The typed ABI already
  handles the direct-identifier path correctly (lines 1650-1658). Only the
  general fallback path (line 1676+) is missing the conversion.
- Phase 1 fix should be safe to apply immediately — it's an additive change
  that only activates in typed ABI mode on a path that currently crashes anyway.
- Module-level struct vars (Gap 2) work coincidentally when the only access is
  via `codegen_ident` → direct GEP path (lines 1646-1664), but fail when the
  access goes through the general fallback (e.g., cross-module access).
