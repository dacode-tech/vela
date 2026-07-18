# JSON Improvement Plan

> **Created:** 2026-07-16
> **Status:** Planning — tasks are ordered by dependency; execute sequentially.
> **Context:** This document captures the current state of the Vela JSON
> implementation, identifies performance and feature gaps, and defines
> executable sub-tasks with enough context for an LLM agent to implement
> each one without further clarification.

---

## Current State

### Architecture (4,085 LOC across 11 files)

```
Tier 0 (naive):      src/stdlib/json/json_naive.vl
                     Recursive descent → JsonValue/JsonObject/JsonArray heap objects.

Tier 1 (improved):   src/stdlib/encoding/json/tier1/parse.vl
                     Same API as tier 0, micro-optimised.

Tier 2 (SIMD):       src/stdlib/encoding/json/tier2/
  structural.vl        Scalar structural indexer (byte classifier)
  structural_simd.vl  SIMD structural indexer (64-byte chunk + bitmask ops)
  structural_pool.vl  Pool-acquire/release for structural handles
  tape.vl             Tape-based intermediate representation
  Tier 2 = structural scan only. Does NOT build a DOM tree.

Tier 3 (pool DOM):   src/stdlib/encoding/json/tier3/
  parse.vl            Pool-based DOM parser (yyjson-style flat arena)
  parse_indexed.vl    Optimised pool parser (i32 positions, branchless)
  parse_onepass.vl    One-pass parser (structural + DOM in single pass)
  Tier 3 = full DOM parse. Comparable to yyjson/simdjson.

Emit:                src/stdlib/encoding/json/emit_v2.vl
                     DualBuffer JSON builder (json_build2_* API).

Serde:               src/stdlib/encoding/json/serializable.vl
                     JsonSerializable trait + manual impls for i64/string/bool/f64/Foo.

Codegen:             src/codegen/json_serialize.vl
                     Auto-generates <Struct>_json_serialize and <Struct>_json_deserialize
                     for @json-annotated structs.

Runtime:             bootstrap/stage1/stdlib0/string/string_shims.ll
                     __vela_string_to_i64 (atoll), __vela_json_unquote (strip quotes).
                     bootstrap/stage2/runtime/f64_format.ll
                     __vela_strtod (strtod shim for i64 ABI).
```

### Performance (macOS ARM64, 2026-07-16)

#### Fair comparison — full DOM parse on 68B payload (t860)

| Parser     | Mean/parse | Throughput   | Speedup vs Vela |
|------------|-----------|-------------|-----------------|
| Vela DOM   | 5590 ns   | 12 MB/s     | 1×              |
| yyjson     | 104 ns    | 651 MB/s   | 54×             |
| simdjson   | 72 ns     | 936 MB/s   | 78×             |

#### 10 MB payload (t861)

| Implementation         | Throughput   | What it does            |
|------------------------|-------------|-------------------------|
| vela_struct_pooled     | 914 MB/s    | Structural scan only    |
| simdjson               | 860 MB/s    | Full DOM parse          |
| yyjson                 | 711 MB/s    | Full DOM parse          |
| vela_dom_ws            | 166 MB/s    | Full DOM parse (fair)   |
| vela_dom_fresh         | 146 MB/s    | Full DOM parse (fair)   |

**Key insight:** Vela's structural scan (914 MB/s) is competitive with
simdjson (860 MB/s) — the gap is entirely in DOM building (166 vs 860 MB/s).

### Struct-JSON Mapping (Go-style Marshal/Unmarshal)

| Feature                          | Status      | Commit      |
|----------------------------------|-------------|-------------|
| `@json` annotation detection     | ✅ Done      |             |
| Auto `serialize` (struct → JSON) | ✅ Done      |             |
| Auto `deserialize` (JSON → struct) | ✅ Done    | d363c4f     |
| Field renaming `#[json{ name }]` | ❌ Not done  | DEC-001     |
| `rename_all: "camelCase"`        | ❌ Not done  | DEC-001     |
| `omit_empty`                     | ❌ Not done  | DEC-001     |
| Generic `impl<T> for List<T>`    | ✅ Tracks 1 & 2 done (Track 3 seed refresh pending) | J7 plan |

### Runtime Helpers (already available)

| Function                 | Location              | Purpose                           |
|--------------------------|----------------------|-----------------------------------|
| `json_pool_parse_fast`   | tier3/parse_indexed  | Parse JSON → pool handle (i64)    |
| `json_pool_object_get`  | tier3/parse          | Get field value as raw JSON token |
| `json_pool_object_count`| tier3/parse          | Count object fields               |
| `json_pool_array_get`   | tier3/parse          | Get array element as raw token     |
| `json_pool_array_count` | tier3/parse          | Count array elements               |
| `json_buf_alloc`         | emit_v2              | Allocate JSON build buffer         |
| `json_build2_*`          | emit_v2              | Append JSON tokens to buffer       |
| `__vela_string_to_i64`   | string_shims.ll      | atoll wrapper                      |
| `__vela_json_unquote`    | string_shims.ll      | Strip JSON string quotes           |
| `__vela_strtod`          | f64_format.ll        | strtod wrapper (i64 ABI)           |
| `str_eq`                 | string_shims.ll      | String equality (content compare)   |

---

## Sub-Tasks

Each sub-task is self-contained: an LLM agent can read the task
description, the file paths, and the context section, then implement
the change without further clarification.

---

### Task J1: Add typed pool accessors (i64, bool, f64)

**Goal:** Add `json_pool_object_get_int`, `json_pool_object_get_bool`,
`json_pool_object_get_float` to the tier3 pool parser. These return
typed values directly (instead of raw JSON tokens that the caller must
parse).

**Why:** The auto-generated `emit_json_deserialize` currently calls
`json_pool_object_get` (returns raw string) then converts via
`__vela_string_to_i64` / `str_eq("true")` / `__vela_strtod`. This is
two function calls per field. A typed accessor does the conversion
inline in the parser, saving one function call and avoiding string
allocation.

**Files to modify:**
- `bootstrap/stage2/src/stdlib/encoding/json/tier3/parse.vl` — add the three functions

**Context — existing `json_pool_object_get` (line 541 of parse.vl):**
```vela
pub fn json_pool_object_get(input: string, pool: i64, key: string) string {
    const root_tag = pool_root_tag(pool)
    if tag_type(root_tag) != T_OBJECT() { return "" }
    const count = tag_aux(root_tag)
    const first = pool_payload(pool, __tui_buf_load(pool, 24))
    var i = 0
    var ci = first
    for i < count {
        const klen = tag_aux(pool_tag(pool, ci))
        const kpos = pool_payload(pool, ci)
        const k = input.slice(kpos, kpos + klen)
        if str_eq(k, key) == 1 { return pool_val_to_json(input, pool, ci + 1) }
        ci = pool_skip_subtree(pool, ci + 1)
        i = i + 1
    }
    return ""
}
```

**Implementation:** Copy the lookup loop from `json_pool_object_get`.
Instead of calling `pool_val_to_json` (which returns a string), check
the tag type and extract the payload directly:
- `T_NUMBER()` → `pool_payload(pool, ci + 1)` is the i64 value (stored as-is)
- `T_BOOL()` → `pool_payload(pool, ci + 1)` is 0 or 1
- `T_STRING()` → not applicable (string is already a string)

The pool stores values as i64 payloads. For numbers, the payload IS the
parsed i64 value. For bools, the payload IS 0 or 1. So the typed
accessors just return the payload after the lookup, no conversion needed.

**Verify:** Add a test case to t860_json_fair_bench.vl that uses the
typed accessors and verifies i64 and bool values.

---

### Task J2: Reduce per-call overhead for small JSON

**Goal:** Reduce the 5500+ ns per-parse overhead for small (<1 KB)
JSON payloads. The current bottleneck is 4 function calls per parse
(`pool_acquire`, `scan`, `count`, `pool_release`) plus 3 memory
allocations (`__vela_page_alloc` × 2, `json_pool_init`).

**Why:** yyjson parses 68B in 104 ns with one function call. Vela's
5590 ns is 54× slower — 98% of the time is overhead, not parsing.

**Approach — inline fast path for small inputs:**

Add a `json_parse_inline(input: string) i64` function in
`tier3/parse_indexed.vl` that:
1. Uses a stack-allocated buffer (not `__vela_page_alloc`) for inputs < 4 KB
2. Does structural scan + DOM build in a single pass (no intermediate
   positions buffer)
3. Returns the pool handle (also stack-allocated, with a fallback to
   heap if the DOM exceeds the stack buffer)

**Files to modify:**
- `bootstrap/stage2/src/stdlib/encoding/json/tier3/parse_indexed.vl` — add `json_parse_inline`

**Context — current `json_pool_parse_fast` (line 455 of parse_indexed.vl):**
The function does 3 allocations:
1. `si_handle = __vela_page_alloc(si_size)` — structural positions buffer
2. `dom_workspace = __vela_page_alloc(dom_total)` — DOM pool + ctx + depth
3. `__json_pool_init(pool, pool_cap, input_len)` — initialise pool header

Each `__vela_page_alloc` is an `mmap` syscall (12 KB page minimum).
For a 68B input, the mmap overhead alone is ~2000 ns.

The inline fast path should:
- Use `alloca` (stack) for the positions buffer (≤ 4 KB)
- Use `alloca` for the DOM pool (≤ 16 KB)
- Only fall back to `__vela_page_alloc` if the input is > 4 KB

**Verify:** Update t860 to benchmark `json_parse_inline` alongside
`json_pool_parse_fast` and compare the per-call overhead.

---

### Task J3: Inline DOM building via LTO

**Goal:** Enable cross-module inlining of the DOM builder functions
(`__json_pool_push`, `__json_pool_set_tag`, `__json_pool_set_payload`,
etc.) by linking them via LTO instead of as separate .o files.

**Why:** The 10 MB DOM parse shows Vela at 166 MB/s vs simdjson at 860
MB/s — a 5× gap. The benchmark note says: "Remaining gap: function call
overhead in DOM building (no inlining)." Each DOM node requires 3-4
function calls (`__json_pool_push` + `__json_pool_set_tag` +
`__json_pool_set_payload`). LTO would inline these into the parser loop.

**Files to modify:**
- `bootstrap/stage2/BUILD.bazel` — add a new `stage2_lib_json_tier3_opt` target
  that merges the parser + runtime shims via `llvm-link` + `opt -O2`
- `bootstrap/tests/BUILD.bazel` — add a new test variant using the LTO lib

**Context — existing LTO infrastructure:**
The BUILD.bazel already has `stage2_lib_json_tier3_opt` (line 1328)
that merges `injected_ll_json_tier3` + runtime helpers via
`vela_ll_optimize`. The test t862_json_tier3_bench uses this.
But it only merges the structural scanner + simd helpers, not the DOM
builder functions.

The DOM builder functions are in `runtime/json_pool.ll` (the C
shims for pool push/get/set). These need to be added to the LTO merge.

**Implementation:**
1. Add `runtime/json_pool.ll` to `stage2_lib_json_tier3_opt`'s srcs
2. Add `runtime/dual_buffer_helpers.ll` (for `DualBuffer` ops)
3. Build and benchmark — expect 2-3× improvement on DOM parse

**Verify:** Run t861_json_bench_10mb with the LTO lib and compare
`vela_dom_ws` throughput before/after.

---

### Task J4: Field renaming — `#[json{ name: "id" }]`

**Goal:** Support field-level JSON key renaming. When a struct field
has `#[json{ name: "id" }]`, the serialised JSON uses `"id"` as the
key (not the Vela field name). Deserialisation also looks up `"id"`.

**Why:** Go's `json:"id"` tag, Rust's `#[serde(rename = "id")]`, and
Python's `Field(alias="id")` all provide this. It's needed for
interoperability with external JSON APIs that use different naming
conventions (e.g., Vela `user_id` ↔ JSON `id`).

**Reference:** DEC-001 (docs/DEC/01.md, lines 84-107) defines the
annotation schema:
```
pub annotation json {
    name: str = ""           // "" means "use field name"
    omit_empty: bool = false
    skip: bool = false
    flatten: bool = false
}
```

**Files to modify:**
1. `bootstrap/stage2/src/codegen/json_serialize.vl` — in `emit_json_serialize`
   and `emit_json_deserialize`, check for field-level `json` annotations
   and use the renamed key instead of the field name.
2. `bootstrap/stage2/src/ast/ast.vl` — `FieldDecl` may need an
   `annotations: List<string>` field (if not already present).

**Context — current field key usage in `emit_json_serialize` (line 116):**
```vela
const fname = FieldDecl.__field_get_name(d.fields[fi])
const key_str = emit_raw_string(ctx, fname)
```

**Implementation:** If `FieldDecl` has annotations, check for a `json:name`
annotation. If found, use the annotation's value as the JSON key.
Otherwise, use the field name as before.

**Verify:** Add a test `t875_json_field_rename.vl` that:
1. Defines a struct with `#[json{ name: "id" }]` on one field
2. Serialises and verifies the JSON key is `"id"` (not the field name)
3. Deserialises JSON with `"id"` key and verifies the field is populated

---

### Task J5: Struct-level `rename_all: "camelCase"`

**Goal:** Support struct-level `#[json for struct { rename_all: "camelCase" }]`
that applies automatic name conversion to all fields.

**Why:** Most JSON APIs use camelCase, but Vela uses snake_case for
field names. Without `rename_all`, every field needs a manual `name`
annotation.

**Reference:** DEC-001 (docs/DEC/01.md, lines 94-97):
```
pub annotation json for struct {
    rename_all: str = ""     // "camelCase", "snake_case", etc.
    deny_unknown: bool = false
}
```

**Files to modify:**
1. `bootstrap/stage2/src/codegen/json_serialize.vl` — in
   `emit_json_serialize` and `emit_json_deserialize`, check for
   struct-level `rename_all` annotation and apply the transformation
   to each field name before using it as a JSON key.

**Implementation:** Add a `json_rename_field(name: string, mode: string) string`
helper that:
- `"camelCase"` → `user_id` becomes `userId`
- `"snake_case"` → already snake_case, no-op
- `""` (default) → use field name as-is

The helper is called in both serialize (emitting keys) and deserialize
(looking up keys) codegen.

**Verify:** Add a test `t876_json_rename_all.vl` with a struct using
`rename_all: "camelCase"` and verify roundtrip with camelCase JSON keys.

---

### Task J6: `omit_empty` support

**Goal:** Skip fields with zero values during serialisation when
`#[json{ omit_empty: true }]` is set.

**Why:** Go's `json:",omitempty"` and Rust's
`#[serde(skip_serializing_if = "Option::is_none")]` both provide this.
It reduces payload size for sparse objects.

**Files to modify:**
1. `bootstrap/stage2/src/codegen/json_serialize.vl` — in
   `emit_json_serialize`, before emitting each field, check if
   `omit_empty` is set. If so, compare the field value to its zero
   value (0 for i64, false for bool, "" for string). Skip the field
   if it equals the zero value.

**Implementation:** For each field with `omit_empty: true`:
1. Get the field value via `__field_get_*`
2. Compare with the zero value:
   - i64: `val == 0`
   - bool: `val == false` (i.e., `val == 0`)
   - string: `strlen(val) == 0`
3. If zero, skip the `json_build2_key` + `json_build2_*` calls for this field
4. Otherwise, emit as normal

This requires conditional branching in the generated IR:
```
%is_zero = icmp eq i64 %val, 0
br i1 %is_zero, label %skip_field, label %emit_field
emit_field:
  ; emit key + value
  br label %field_done
skip_field:
  br label %field_done
field_done:
```

**Verify:** Add a test `t877_json_omit_empty.vl` with a struct where
some fields have `omit_empty: true`. Serialise with zero and non-zero
values. Verify the JSON does/doesn't contain the fields as appropriate.

---

### Task J7: Generic `impl<T> JsonSerializable for List<T>`

**Goal:** Enable automatic JSON serialisation/deserialisation of
`List<T>` where `T` is itself `JsonSerializable`.

**Why:** Currently, only scalar types and manually-annotated structs
can be serialised. Lists (arrays in JSON) require manual code. Go and
Rust both handle slices/vecs automatically.

**Blocker:** DEC-134 Gap A — velac2's monomorphisation pass (Pass 3
in `codegen_helpers.vl`) can substitute `T→concrete` at the call site,
but the trait method dispatch (`v.serialize()` inside the generic body)
needs to resolve to `@<ConcreteType>.serialize`. This was partially
fixed (Gap A Part 1, commit 766c959) but full generic impl support is
still blocked.

**Prerequisite:** Verify that DEC-134 Gap A is fully resolved by
running `t737_generic_fn_trait_dispatch.vl`. If it passes, proceed.

**Files to modify:**
1. `bootstrap/stage2/src/stdlib/encoding/json/serializable.vl` — add
   `impl<T> JsonSerializable for List<T>` that iterates elements and
   calls `T.serialize()` on each.
2. `bootstrap/stage2/src/codegen/json_serialize.vl` — in
   `emit_json_deserialize`, handle `List<T>` fields by:
   - Parsing the JSON array
   - Iterating elements
   - Calling `<T>_json_deserialize` on each element
   - Pushing to a new `List<T>`

**Verify:** Add a test `t878_json_generic_list.vl` with a struct
containing a `List<string>` field. Serialise and deserialise, verify
all list elements are preserved.

---

### Task J8: Comprehensive JSON conformance test suite

**Goal:** Create a comprehensive test that runs a set of standard JSON
edge cases through both the Vela parser and yyjson, verifying they
produce identical results.

**Why:** The current tests only verify a few specific payloads. A
conformance suite catches parser bugs that only manifest on edge cases
(empty objects, deeply nested structures, unicode escapes, large
numbers, etc.).

**Files to create:**
- `bootstrap/tests/velac2/t879_json_conformance.vl` — test driver
- `bootstrap/tests/velac2/json_edge_cases.json` — edge case data (embedded as string literals)

**Implementation:**
1. Define 20+ edge case JSON strings (from json.org test suite + RFC 8259)
2. For each case:
   a. Parse with `json_pool_parse_fast`
   b. Parse with `bench_ffi_yyjson_parse` (just check it doesn't fail)
   c. Verify the Vela parse succeeds (or fails appropriately for invalid JSON)
   d. For valid JSON: extract field values and compare with expected
3. Report PASS/FAIL for each case

**Edge cases to cover:**
- Empty object `{}`, empty array `[]`
- Nested objects/arrays (depth 1-10)
- Unicode escapes `"\u0041"`, `"\uD83D\uDE00"`
- Large numbers (64-bit boundary)
- Leading zeros (should fail)
- Trailing commas (should fail)
- Strings with escaped quotes, backslashes, newlines
- `null`, `true`, `false` values
- Mixed-type arrays
- Very long strings (1 KB, 10 KB)
- Duplicate keys (last-wins or error?)

**Verify:** The test passes with all edge cases correctly handled.

---

## Execution Order

Tasks are ordered by dependency and impact:

1. **J1** (typed accessors) — no deps, immediate perf gain in deserialize
2. **J2** (inline fast path) — no deps, biggest perf gain for small JSON
3. **J3** (LTO DOM building) — no deps, biggest perf gain for large JSON
4. **J4** (field renaming) — no deps, most commonly requested feature
5. **J5** (rename_all) — depends on J4 (same codegen path)
6. **J6** (omit_empty) — depends on J4 (same codegen path)
7. **J7** (generic List<T>) — depends on DEC-134 Gap A resolution
8. **J8** (conformance suite) — depends on J1-J3 (uses improved parser)

Each task can be implemented, tested, and committed independently.
Estimated effort: 2-4 hours per task for an LLM agent.

---

## File Index

| File | LOC | Purpose |
|------|-----|---------|
| `src/stdlib/encoding/json/tier3/parse_indexed.vl` | 858 | Pool parser (json_pool_parse_fast) |
| `src/stdlib/encoding/json/tier3/parse.vl` | 792 | Pool DOM accessors (json_pool_object_get, etc.) |
| `src/stdlib/encoding/json/tier3/parse_onepass.vl` | 404 | One-pass parser |
| `src/stdlib/encoding/json/tier2/structural_simd.vl` | 454 | SIMD structural scanner |
| `src/stdlib/encoding/json/tier2/structural.vl` | 213 | Scalar structural scanner |
| `src/stdlib/encoding/json/tier2/structural_pool.vl` | 88 | Pool acquire/release |
| `src/stdlib/encoding/json/emit_v2.vl` | 221 | DualBuffer JSON builder |
| `src/stdlib/encoding/json/serializable.vl` | 184 | JsonSerializable trait + impls |
| `src/codegen/json_serialize.vl` | 422 | Auto-gen serialize + deserialize codegen |
| `src/stdlib/json/json.vl` | 186 | JsonValue struct + accessors |
| `src/stdlib/json/json_object.vl` | 216 | JsonObject/JsonArray + field accessors |
| `src/stdlib/encoding/json/common.vl` | 268 | Shared helpers (pool_val_to_json, etc.) |
| `bench/json_ffi_bridge.c` | 95 | C FFI bridge (yyjson/cJSON timing + accuracy) |
| `bench/json_ffi_bridge_simdjson.cpp` | 78 | C++ FFI bridge (simdjson timing + accuracy) |
| `bootstrap/stage1/stdlib0/string/string_shims.ll` | 167 | Runtime: str_eq, atoll, json_unquote |
| `bootstrap/stage2/runtime/f64_format.ll` | 62 | Runtime: f64_to_string, strtod shim |

All paths relative to `bootstrap/stage2/` unless noted otherwise.
