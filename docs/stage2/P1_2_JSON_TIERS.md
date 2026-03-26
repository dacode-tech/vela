# P1.2 — Configurable JSON Parser Architecture

## Overview

Replace the flat `json.vl` (459 LOC, scalar-only) with a tiered directory
structure supporting multiple implementation levels, selectable at build time
via Bazel `config_setting` + `select()`.

**Primary reference**: RFC 8259 (JSON), Go `encoding/json` for API patterns.
**Conditional compilation**: Until DEC-075 (`when feature(...)`) is implemented in M8,
use Bazel `select()` as the build-time feature gate.

---

## Directory Structure

```
src/stdlib/encoding/json/
├── common.vl              # Shared: types, helpers, format fns (always compiled)
├── tier0/                 # Naive: scalar parse only (current implementation)
│   └── parse.vl           # json_parse_string/number/bool, json_detect_type
├── tier1/                 # Full: recursive descent, objects, arrays
│   ├── parse.vl           # Recursive descent parser (json_parse_value, etc.)
│   └── tree.vl            # JsonValue tagged union, tree accessors
├── tier2/                 # Stream: SAX-style event-driven parser
│   ├── parse.vl           # Streaming parser with callbacks
│   └── events.vl          # Event types, handler interface
└── tier3/                 # Fast: optimized, SIMD hints, branch-free
    ├── parse.vl           # High-performance parser core
    └── scanner.vl         # Branchless character classification, SIMD paths
```

Each tier directory may have 1–4 source files, each < 500 LOC.
Files in `common.vl` are always compiled; exactly one `tierN/` is selected.

---

## Tier Descriptions

### Tier 0 — Naive (current)

**Capability**: Scalar parsing (string, number, bool, null) + formatting + validation.
**No** object/array parsing, no tree, no nesting.

| Function | Description |
|----------|-------------|
| `json_parse_string(input) → string` | Extract string value from JSON |
| `json_parse_number(input) → i64` | Parse integer |
| `json_parse_bool(input) → bool` | Parse boolean |
| `json_detect_type(input) → string` | Detect value type |
| `json_validate_string(input) → bool` | Validate string syntax |

**Use case**: Minimal binary for embedded/constrained targets.
**LOC budget**: ~200 (parse) + ~260 (common) = ~460 total.

### Tier 1 — Recursive Descent (target for P1.2)

**Capability**: Full RFC 8259 parsing. Builds in-memory JSON value tree.
Objects, arrays, nesting, proper error positions. Arena-allocated.

| Function | Description |
|----------|-------------|
| `json_parse(input) → JsonResult` | Parse entire JSON document |
| `json_parse_value(input, pos) → JsonParseResult` | Parse single value at position |
| `json_parse_object(input, pos) → JsonParseResult` | Parse `{...}` |
| `json_parse_array(input, pos) → JsonParseResult` | Parse `[...]` |
| `json_value_type(val) → string` | Type of a JsonValue |
| `json_value_string(val) → string` | Extract string from value |
| `json_value_number(val) → i64` | Extract number from value |
| `json_value_bool(val) → bool` | Extract boolean from value |
| `json_value_count(val) → i64` | Count of array/object children |
| `json_value_at(val, idx) → JsonValue` | Get child by index |
| `json_value_get(val, key) → JsonValue` | Get object field by key |

**Use case**: LSP protocol, config files, general-purpose JSON processing.
**LOC budget**: ~300 (parse) + ~200 (tree) + ~260 (common) = ~760 total (3 files).

### Tier 2 — Streaming/SAX (deferred)

**Capability**: Event-driven parser. Doesn't build tree. Emits events
(ObjectStart, Key, String, Number, ObjectEnd, ArrayStart, ArrayEnd, etc.).
Processes arbitrarily large documents with constant memory.

**Use case**: Large JSON logs, data pipelines, memory-constrained systems.
**LOC budget**: ~350 (parse) + ~150 (events) + ~260 (common) = ~760 total.
**Deferred**: Design only, implement when streaming use cases arise.

### Tier 3 — High-Performance (deferred)

**Capability**: Optimized recursive descent with techniques from yyjson/simdjson:
- Branchless character classification (lookup tables)
- SIMD-hinted scanning for structural characters (`{`, `}`, `[`, `]`, `,`, `:`)
- Minimal allocation (pool-based value nodes)
- Vectorized whitespace skipping

**Reference implementations** (for algorithm study, not code copy):
- **yyjson**: Single-header C, ~2× faster than cJSON. Branchless number parsing,
  minimal-alloc value pool. Good model for Vela's arena-based approach.
- **simdjson**: SIMD-first design. Stage 1 = classify all bytes, Stage 2 = parse
  structure. 2+ GB/s throughput. Vela equivalent would use LLVM hint annotations.
- **jsmn**: Zero-alloc tokenizer (SAX-like). Shows what's achievable with no malloc.

**Use case**: Performance-critical paths, high-throughput JSON processing.
**LOC budget**: ~400 (parse) + ~200 (scanner) + ~260 (common) = ~860 total.
**Deferred**: Implement after LLVM C API (M4) enables SIMD intrinsics.

---

## Common Interface Contract

All tiers MUST export these pub fns with identical signatures (so consumers
don't need to know which tier is active):

```
// --- Formatting (in common.vl, always available) ---
pub fn json_format_string(val: string) string
pub fn json_format_number(val: i64) string
pub fn json_format_bool(val: bool) string
pub fn json_format_null() string
pub fn json_format_kv(key: string, val: string) string
pub fn json_format_object(pairs: string) string
pub fn json_format_array(items: string) string
pub fn json_escape_string(input: string) string
pub fn json_is_whitespace(ch: i64) bool
pub fn json_skip_whitespace(input: string, pos: i64) i64

// --- Parsing (tier-specific) ---
pub fn json_parse_string(input: string) string
pub fn json_parse_number(input: string) i64
pub fn json_parse_bool(input: string) bool
pub fn json_validate_string(input: string) bool
pub fn json_detect_type(input: string) string

// --- Tier 1+ only (stub returning defaults in Tier 0) ---
pub fn json_parse_value_at(input: string, pos: i64) string
pub fn json_parse_object_str(input: string) string
pub fn json_parse_array_str(input: string) string
pub fn json_parse_nested_count(input: string, pos: i64) i64
```

Tier 0 stubs for advanced functions return `""` / `0` / `"unknown"`.
Tier 1+ provides full implementations.

---

## Bazel Configuration

```python
# In bootstrap/stage2/BUILD.bazel

# Feature flag: json_tier (default: 1 for full recursive descent)
string_flag(
    name = "json_tier",
    build_setting_default = "1",
    values = ["0", "1", "2", "3"],
)

config_setting(name = "json_tier_0", flag_values = {":json_tier": "0"})
config_setting(name = "json_tier_1", flag_values = {":json_tier": "1"})
config_setting(name = "json_tier_2", flag_values = {":json_tier": "2"})
config_setting(name = "json_tier_3", flag_values = {":json_tier": "3"})

# JSON tier source selection
_JSON_TIER_SRCS = select({
    ":json_tier_0": glob(["src/stdlib/encoding/json/tier0/**/*.vl"]),
    ":json_tier_1": glob(["src/stdlib/encoding/json/tier1/**/*.vl"]),
    ":json_tier_2": glob(["src/stdlib/encoding/json/tier2/**/*.vl"]),
    ":json_tier_3": glob(["src/stdlib/encoding/json/tier3/**/*.vl"]),
    "//conditions:default": glob(["src/stdlib/encoding/json/tier1/**/*.vl"]),
})

# Exclude ALL tier dirs from main glob, add selected tier back
_JSON_TIER_EXCLUDE = [
    "src/stdlib/encoding/json/tier0/**",
    "src/stdlib/encoding/json/tier1/**",
    "src/stdlib/encoding/json/tier2/**",
    "src/stdlib/encoding/json/tier3/**",
]
```

**Usage**: `bazel build //bootstrap/stage2:velac2 --//bootstrap/stage2:json_tier=0`

Default (no flag) = Tier 1 (full recursive descent).

---

## Test Strategy

### Per-Tier Tests

Tests go in `bootstrap/tests/` as `.vl` files (not inline with source — per stage2 rules).

| Test File | Covers | Edge Cases |
|-----------|--------|------------|
| `t_json_format.vl` | Formatting (common) | Empty strings, special chars, large numbers |
| `t_json_parse_scalar.vl` | Scalar parsing (all tiers) | Whitespace, unterminated, invalid escapes |
| `t_json_parse_object.vl` | Object parsing (tier 1+) | Nested, empty, duplicate keys, trailing comma |
| `t_json_parse_array.vl` | Array parsing (tier 1+) | Nested, mixed types, deep nesting |
| `t_json_roundtrip.vl` | format→parse→format identity | All value types |
| `t_json_error.vl` | Error handling / invalid input | Truncated, malformed, depth limit |

### Corner Cases (RFC 8259 Compliance)

- Deeply nested (100+ levels) — must not stack overflow
- Empty object `{}`, empty array `[]`
- Unicode escapes `\uXXXX` — parse to correct byte sequence
- Numbers at i64 limits (overflow handling)
- Duplicate keys in objects (last-wins semantics per RFC)
- Trailing commas — must **reject** (strict RFC)
- `NaN` / `Infinity` — must **reject**
- Bare values: `true`, `42`, `"hello"` as complete documents
- Null bytes in strings — must handle or reject explicitly
- Very long strings (>4096 bytes) — verify no buffer issues
- Escaped solidus `\/` — must accept, round-trip

---

## Implementation Plan

### Phase A: Restructure (Tier 0 migration)

1. Create directory `src/stdlib/encoding/json/`
2. Extract common functions → `json/common.vl` (~260 LOC)
   - Helpers: `json_dq_char`, `json_bs_char`, `json_is_valid_escape`
   - Whitespace: `json_is_whitespace`, `json_skip_whitespace`
   - Format: `json_format_string`, `json_format_number`, `json_format_bool`,
     `json_format_null`, `json_format_kv`, `json_format_object`, `json_format_array`
   - Escape: `json_escape_string`
3. Move parse functions → `json/tier0/parse.vl` (~200 LOC)
   - `json_parse_string`, `json_parse_number`, `json_parse_bool`,
     `json_validate_string`, `json_detect_type`
   - Add stubs for tier 1+ functions (return defaults)
4. Remove old `json.vl`
5. Update BUILD.bazel with `select()` and tier exclusions
6. Update existing tests to use `EXPECT:` format (separate test files)
7. Verify: Docker + macOS — all existing json tests pass

### Phase B: Tier 1 Implementation

1. Create `json/tier1/tree.vl` (~200 LOC)
   - JsonValue representation (using i64 tag + string payload encoding)
   - Accessors: `json_value_type`, `json_value_string`, `json_value_number`, etc.
   - Note: No generic sum types available in velac2; use tagged i64 encoding

2. Create `json/tier1/parse.vl` (~300 LOC)
   - Recursive descent: `json_parse_value_at(input, pos) → string`
   - Object parsing: `json_parse_object_str(input) → string`
   - Array parsing: `json_parse_array_str(input) → string`
   - Nesting count: `json_parse_nested_count(input, pos) → i64`
   - Error positions: return error info via string encoding

3. Write tests:
   - `t_json_parse_object.vl` — object access, nested objects
   - `t_json_parse_array.vl` — array access, mixed types, nesting
   - `t_json_roundtrip.vl` — format → parse identity

4. Verify: Docker + macOS

### Phase C: Integration with LSP (deferred to P1.4)

Wire `json_parse_value_at` + `json_value_get` into LSP JSON-RPC parsing.
This is P1.4 work, not P1.2.

---

## LOC Budget Summary

| File | Est. LOC | Content |
|------|----------|---------|
| `json/common.vl` | ~260 | Format, escape, helpers |
| `json/tier0/parse.vl` | ~200 | Scalar parse + stubs |
| `json/tier1/parse.vl` | ~300 | Recursive descent parser |
| `json/tier1/tree.vl` | ~200 | JsonValue accessors |
| **Total (Tier 1 active)** | **~760** | 3 files compiled |
| **Total (Tier 0 active)** | **~460** | 2 files compiled |

All files under 500 LOC individually. ✓

---

## velac2 Constraints

Remember — velac2 has i64 ABI limitations:
- No struct literals, no generic types at runtime
- Use string-encoded values and i64 tags for JsonValue representation
- String comparison uses `==` (content equality via str_eq in compiled code)
- No arena allocator available yet — use string concatenation for tree building
- Functions must use `json_` prefix for all pub fns (symbol namespace)

### JsonValue Encoding (Tier 1)

Since velac2 can't create tagged unions, encode values as strings with a type prefix:

```
"s:hello"    → string value "hello"
"n:42"       → number value 42
"b:1"        → bool true
"b:0"        → bool false
"N:"         → null
"o:3"        → object with 3 key-value pairs (stored separately)
"a:5"        → array with 5 elements (stored separately)
"e:pos:msg"  → error at position pos with message msg
```

This is a pragmatic encoding for the current compiler. When typed ABI and sum types
are available, this will be replaced with proper tagged union values.
