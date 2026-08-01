# J7 Implementation Plan: Generic `impl<T> JsonSerializable for List<T>`

> **Created:** 2026-07-17  
> **Updated:** 2026-07-21  
> **Status:** Tracks 1 & 2 implemented (commit `769a47e`). Track 3 reframed —
> the "seed refresh" is obsolete (frozen seed deleted); the real blocker is
> the bridge codegen's lack of generic impl support. See [`STATUS.md`](STATUS.md).  
> **Parent:** `docs/stage2/JSON_IMPROVEMENT_PLAN.md` Task J7 (line 372)  
> **Supersedes:** The J7 blocker note in the improvement plan (Gap A is now  
> resolved in source; the real blocker is the bridge codegen, not the seed).

---

## Background

J7 enables automatic JSON serialisation/deserialisation of `List<T>` where
`T` is itself `JsonSerializable`. This is the Go `json.Marshal([]T)` / Rust
`#[serde] Vec<T>` equivalent.

### Why J7 was blocked (and what changed)

The original improvement plan (line 380) cited DEC-134 Gap A as the blocker.
**Gap A is now fully resolved in the source tree** (both Part 1 — generic
function calls — and Part 2 — generic impl methods). See `TECH_DEBT.md:179-187`
and commits `f88e5a6` (Part 1) and `b26206a` (Part 2).

The **real blocker** is that `serializable.vl` is compiled by `velac2_frozen`
(the frozen seed compiler), which predates the Gap A/B/C fixes. The production
compiler `velac2` (built from current source by `velac2_frozen`) has all fixes,
but `velac2_frozen` itself does not. Until the seed is refreshed, `velac2_frozen`
emits `@T.serialize` (undefined) instead of monomorphised
`@ConcreteType.serialize`.

### The proven pattern

`t741_generic_impl_method.vl` already implements exactly the J7 mechanism with
a minimal `Ser` trait and `impl<T: Ser> Ser for List<T>`. The impl iterates
elements with `for elem in self`, calls `elem.ser()`, and joins with commas.
This test **passes today** because the test file is compiled by `velac2`
(with all fixes), not `velac2_frozen`. The same pattern applies to
`t737_generic_fn_trait_dispatch.vl` and `t742_generic_impl_transitive.vl`.

---

## Key Infrastructure (already available)

### List runtime functions

**Untyped runtime** (`bootstrap/stage1/stdlib0/collections/list.ll`):
All elements stored as i64 (8 bytes). Layout: `{ ptr data, i64 len, i64 cap }`.

| Operation | Mangled name | Signature |
|-----------|-------------|-----------|
| Empty constructor | `List.new` | `() -> i64` |
| Push/append | `List.push` | `(i64 self, i64 item) -> i64` |
| Raw index get | `List.__index` | `(i64 self, i64 idx) -> i64` |
| Length | `List.len` | `(i64 self) -> i64` |
| is_empty | `List.is_empty` | `(i64 self) -> i1` |

**Typed runtime** (`bootstrap/stage2/runtime/typed_list.ll`):
Native element sizes (1/4/8 bytes). Same header layout.

| Operation | Mangled name | Signature |
|-----------|-------------|-----------|
| New | `__typed_list_new` | `(i64 elem_size, i64 cap) -> i64` |
| Push 8-byte | `__typed_list_push_8` | `(i64 list, i64 val) -> void` |
| Get 8-byte | `__typed_list_get_8` | `(i64 list, i64 idx) -> i64` |
| Length | `__typed_list_len` | `(i64 list) -> i64` |

### JSON build2 array API

In `bootstrap/stage2/src/stdlib/encoding/json/emit_v2.vl` (lines 102-114):

- `json_build2_array_open(buf)` — writes `[`, sets comma flag
- `json_build2_array_close(buf)` — writes `]`, pops depth

Called from codegen via `ensure_fn_declared_void(ctx, NAME, 1)`.

### Element type extraction

`bootstrap/stage2/src/codegen/list_elem_types.vl:30` provides
`extract_list_elem_type_from_te(te: &TypeExpr) string`. It matches
`TypeExpr.Generic(g)` where `g.name` is `List` and returns
`g.type_args[0]` base name (e.g. `string` for `List<string>`).

### AST type representation

`bootstrap/stage2/src/ast/ast.vl:36-40`: `GenericTypeExpr` has `name` (List),
`pos`, and `type_args: List<TypeExpr>` (e.g. `[Named(string)]`).

`resolve_param_type_name` (`codegen/decl.vl:545`) returns `List` for
`List<T>`. `is_json_struct_type` (`json_serialize.vl:282`) explicitly excludes
`List`.

### Current codegen dispatch (where List falls through)

In `emit_json_serialize` (`json_serialize.vl:160-204`): `List<T>` fields hit
the `else` branch at line 198, emitting `null`.

In `emit_json_deserialize` (`json_serialize.vl:576-588`): `List<T>` fields are
unsupported (no branch), left as 0 (default-initialised).

---

## Track 1: Test-file trait impl (works today, no seed refresh)

**Goal:** Define `impl<T: JsonSerializable> JsonSerializable for List<T>` in a
test file compiled by `velac2` (which has all Gap A/B/C fixes).

**Why this works:** Test files are compiled by `//bootstrap/stage2:velac2`
(BUILD.bazel `compiler = "//bootstrap/stage2:velac2"`), not `velac2_frozen`.
The production `velac2` has monomorphization (Gap A Part 2), string dispatch
(Gap B), and Self-return substitution (Gap C).

**Files:**
- `bootstrap/tests/velac2/t878_json_generic_list.vl` (new)
- `bootstrap/tests/BUILD.bazel` — add test target

**Implementation approach:**

Follow the t741 pattern — define a minimal trait (`JsonSer`) + primitive impls
+ `List<T>` impl, all in the test file. This avoids cross-module stdlib
complications.

Key code structure:
- Define `trait JsonSer { fn json_ser(self: &Self) string }`
- `impl JsonSer for i64` — calls `__vela_i64_to_string(self)`
- `impl JsonSer for string` — wraps in quotes via `__vela_string_concat`
- `impl<T: JsonSer> JsonSer for List<T>` — iterate with `for elem in self`,
  call `elem.json_ser()`, join with commas, wrap in brackets

Test cases to verify:
- `List<i64>` serialises to `[1,2,3]`
- `List<string>` serialises to quoted comma-separated values
- `List<List<i64>>` (nested) serialises to `[[1,2],[3,4]]`
- Empty list serialises to `[]`

**Risk:** Low. t741 proves this exact pattern works.

**Limitation:** The impl is only available in files that define it. It cannot
be used from `serializable.vl` or other stdlib modules until the seed is
refreshed (Track 3).

**Estimate:** 1-2 hours.

---

## Track 2: Codegen for @json struct List<T> fields

**Goal:** When a `@json`-annotated struct has a `List<T>` field, auto-generate
serialisation (struct to JSON array) and deserialisation (JSON array to struct)
code. This is the codegen-driven path that does NOT require the seed refresh
because `json_serialize.vl` is compiled by `velac2_frozen` but generates raw
LLVM IR (no Vela generic syntax needed).

**Why this works:** The codegen in `json_serialize.vl` uses `ensure_fn_declared`
and `vela_build_call` to generate LLVM IR directly. It does not use Vela
generic/trait syntax. The frozen compiler can compile this conservative codegen
style. The generated IR calls runtime functions (`List.len`, `List.__index`,
`List.push`, `List.new`, `json_build2_array_open/close`) which are linked at
test time.

**Files:**
- `bootstrap/stage2/src/codegen/json_serialize.vl` — add List dispatch
- `bootstrap/tests/velac2/t878_json_list_fields.vl` (new test)

### Serialize direction (emit_json_serialize)

Add a new branch before the `else` fallback (around line 198):

1. Detect `List<T>`: check `ftype == "List"` (via `json_type_eq`)
2. Extract element type: call `extract_list_elem_type_from_te(&fte)` to get
   the element type name (e.g. `string`, `i64`)
3. Declare runtime functions:
   - `List.len` (1 param, returns i64)
   - `List.__index` (2 params, returns i64)
   - `json_build2_array_open` (1 param, void)
   - `json_build2_array_close` (1 param, void)
4. Generate IR:
   a. `json_build2_array_open(buf)`
   b. `len = List.len(field_val)`
   c. Create loop: `for i in 0..len`:
      - `elem = List.__index(field_val, i)`
      - Dispatch by element type:
        - `string` -> `json_build2_string(buf, elem)`
        - `i64` -> `json_build2_number(buf, elem)`
        - `bool` -> `json_build2_bool(buf, elem)`
        - `f64` -> `json_build2_float(buf, elem)`
        - @json struct -> `<T>_json_serialize(elem)` then `json_build2_raw`
   d. `json_build2_array_close(buf)`

LLVM IR loop structure requires 3 basic blocks:
- `cond` block: check `i < len`, branch to `body` or `end`
- `body` block: get element, emit value, increment `i`, branch to `cond`
- `end` block: continue to next field

Key LLVM C API calls needed (already declared for J6 omit_empty):
- `LLVMAppendBasicBlockInContext` — create loop blocks
- `LLVMBuildCondBr` — conditional branch for loop
- `LLVMBuildBr` — unconditional branch
- `LLVMBuildICmp` — compare `i < len`
- `LLVMPositionBuilderAtEnd` — position builder at each block
- `LLVMBuildAdd` — increment loop counter
- `LLVMGetInsertBlock` — save/restore builder position
- `LLVMBuildPhi` — phi node for loop counter (if needed)

### Deserialize direction (emit_json_deserialize)

Add a new branch before the unsupported fallback (around line 588):

1. Detect `List<T>`: same as serialize
2. Extract element type
3. Declare runtime functions:
   - `List.new` (0 params, returns i64)
   - `List.push` (2 params, returns i64)
   - `json_pool_array_count` (1 param, returns i64)
   - `json_pool_array_get` (3 params, returns string)
4. Generate IR:
   a. `list = List.new()`
   b. `count = json_pool_array_count(pool)`
   c. Create loop: `for i in 0..count`:
      - `elem_json = json_pool_array_get(input, pool, i)`
      - Dispatch by element type:
        - `string` -> `__vela_json_unquote(elem_json)`
        - `i64` -> `__vela_string_to_i64(elem_json)`
        - `bool` -> `str_eq(elem_json, "true")`
        - `f64` -> `__vela_strtod(elem_json)`
        - @json struct -> `<T>_json_deserialize(elem_json)`
      - `List.push(list, val)`
   d. Store `list` in struct field via `vela_build_struct_gep` + `LLVMBuildStore`

### Loop codegen pattern (reference)

The loop IR generation follows the same pattern as J6 omit_empty conditional
branches, but with a loop instead of a skip. The key building blocks:

```
// Before loop:
  %len = call i64 @List.len(i64 %field_val)
  %i = alloca i64
  store i64 0, ptr %i
  br label %loop_cond

// loop_cond:
  %iv = load i64, ptr %i
  %cmp = icmp slt i64 %iv, %len
  br i1 %cmp, label %loop_body, label %loop_end

// loop_body:
  %elem = call i64 @List.__index(i64 %field_val, i64 %iv)
  // ... emit element value ...
  %iv_next = add i64 %iv, 1
  store i64 %iv_next, ptr %i
  br label %loop_cond

// loop_end:
  // continue to next field
```

Note: Vela codegen uses alloca for loop variables (not phi nodes) for
simplicity. This matches the existing codegen style in `stmt_control.vl`.

**Risk:** Medium. The loop IR generation is more complex than the J6
conditional branches. Need careful basic block management.

**No seed refresh needed:** The codegen generates raw IR. The frozen compiler
can compile the conservative codegen style.

**Estimate:** 2-4 hours.

---

## Track 3: Seed refresh (prerequisite for stdlib impl)

**Goal:** Refresh the frozen seed (`seed/*.ll`) so that `velac2_frozen` has
all Gap A/B/C fixes. This unblocks moving `impl<T> JsonSerializable for
List<T>` into `serializable.vl` (making it globally available).

**Why this is hard:** The seed refresh requires `velac2_self` (self-hosted
compiler) to build successfully. Currently `velac2_self` segfaults during MIR
analysis due to a bootstrap inconsistency.

### The blocker: P0.2 velac2_self segfault

Documented in `docs/stage2/PLUGGABLE_COMPONENTS_PLAN.md:73-81`:

> `velac2_self` segfaults during MIR analysis. Root cause is a bootstrap
> inconsistency: velac2 (built by velac2_frozen from current source) has
> different codegen than velac2_frozen (built from the old seed). This causes
> velac2_self (built by velac2) to produce null enum values in the HIR/MIR
> builder, leading to cascading null pointer segfaults.

**Partial fix applied:** Match codegen now guards payload extraction against
null subjects (sentinel tag + null-payload phi). Fixes simple files but
complex files still crash (null List pointers, etc.). Full fix requires
regenerating the seed from current source — a chicken-and-egg problem.

### Seed refresh protocol (STAGE21_PLAN.md section 7)

Once `velac2_self` builds successfully:

```
1. bazel build //bootstrap/stage2:velac2_self
2. Verify fixedpoint: bazel test //bootstrap/tests:fixedpoint_build
3. Copy selfcompile_ll/*.ll to seed/
4. Rebuild with new seed: bazel build //bootstrap/stage2:velac2
5. Re-verify: full test suite pass
6. Commit seed/ changes with "seed: refresh frozen IR"
```

### After seed refresh: P0.3 move serde to stdlib

Once `velac2_frozen` has all fixes:
1. Move `json_serialize<T>` from test file (t737) to `serializable.vl`
2. Add `impl<T: JsonSerializable> JsonSerializable for List<T>` to
   `serializable.vl`
3. Remove test-file copies (t737/t742 keep cross-cutting tests)
4. The impl is now globally available — no per-file definition needed

### Debugging the segfault

The segfault occurs during MIR analysis (`build_preds` in MIR CFG analysis).
The root cause is that `velac2` (built from current source) generates different
LLVM IR than `velac2_frozen` (built from old seed). When `velac2_self` (built
by `velac2`) compiles the same source, the IR differences cause null enum
payloads in pattern matching, leading to segfaults.

Potential debugging approaches:
1. **IR diff**: Compare the .ll output of `velac2` vs `velac2_frozen` on the
   same .vl file. The diff reveals where codegen diverged.
2. **Guard all enum access**: Add null checks to ALL enum payload extraction
   in the HIR/MIR builder. This is the brute-force approach.
3. **Fix the specific codegen divergence**: Identify which codegen change
   between the frozen seed and current source causes the null payloads, and
   fix that specific change.

**Risk:** High. Deep compiler debugging, potentially many iterations.
**Scope:** This is a bootstrap infrastructure project, not a JSON feature.
**Estimate:** Days to weeks.

---

## Dependency Graph

```
Track 1 (test-file impl)         -- no deps, works today
Track 2 (codegen List<T> fields) -- no deps, works with frozen compiler
Track 3 (seed refresh)           -- independent, but blocks stdlib impl
    |
    v
P0.3 (move impl to serializable.vl) -- requires Track 3
```

Tracks 1 and 2 are independent and can proceed in parallel. Track 3 is a
prerequisite for moving the impl into `serializable.vl` (making it globally
available without per-file definition).

## Recommended Execution Order

1. **Track 1** (1-2 hours) — immediate value, proves the pattern
2. **Track 2** (2-4 hours) — enables @json struct List<T> fields
3. **Track 3** (days/weeks) — separate project, unblocks stdlib impl

## Test Plan

### t878_json_generic_list.vl (Track 1)

- `List<i64>` serialize -> `[1,2,3]`
- `List<string>` serialize -> `["Alice","Bob"]`
- `List<List<i64>>` serialize -> `[[1,2],[3,4]]`
- Empty list serialize -> `[]`

### t878_json_list_fields.vl (Track 2)

- `@json struct` with `List<i64>` field: roundtrip serialize/deserialize
- `@json struct` with `List<string>` field: roundtrip serialize/deserialize
- `@json struct` with `List<@json struct>` field: roundtrip
- Empty list field: serialize -> `[]`, deserialize -> empty list

### Full regression (after Track 3)

- All existing JSON tests pass (t843, t845, t860-t877, t879)
- Fixedpoint build passes (velac2_self == velac2)
- Self-compile passes (136/136 files)

---

## File Index

| File | Purpose |
|------|---------|
| `bootstrap/stage2/src/codegen/json_serialize.vl` | Track 2: add List dispatch |
| `bootstrap/stage2/src/codegen/list_elem_types.vl` | Track 2: extract_list_elem_type_from_te (already exists) |
| `bootstrap/stage2/src/stdlib/encoding/json/serializable.vl` | Track 3: add impl<T> (after seed refresh) |
| `bootstrap/stage2/src/stdlib/encoding/json/emit_v2.vl` | json_build2_array_open/close (already exists) |
| `bootstrap/stage1/stdlib0/collections/list.ll` | List runtime (List.new, List.len, List.__index, List.push) |
| `bootstrap/stage2/runtime/typed_list.ll` | Typed list runtime (alternative) |
| `bootstrap/tests/velac2/t741_generic_impl_method.vl` | Reference: proven impl<T> Ser for List<T> |
| `bootstrap/tests/velac2/t878_json_generic_list.vl` | Track 1 test (new) |
| `bootstrap/tests/velac2/t878_json_list_fields.vl` | Track 2 test (new) |
| `docs/stage2/STAGE21_PLAN.md` | Track 3: seed refresh protocol (section 7) |
| `docs/stage2/PLUGGABLE_COMPONENTS_PLAN.md` | P0.2/P0.3 blocker and plan |
| `docs/stage2/TECH_DEBT.md` | Gap A/B/C resolution status |
