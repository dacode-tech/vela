# std.json — Vela JSON Library Design

## Overview

Dual-backend JSON library with a unified public API:
- **Naive backend** (default): Pure Vela, RFC 8259 compliant, no dependencies
- **SIMD backend** (`@feature("json_simd")`): Port of simdjson algorithms for 2-4 GB/s throughput

Switchable at build time via `.velaconfig`:
```toml
[features]
json_simd = true    # Enable SIMD-accelerated JSON parsing
```

## Public API Design

### Tier 1: Dynamic JSON (JsonValue tree)

```vela
use std.json { json_parse, json_stringify, JsonValue, JsonObject, JsonArray }

// Parse JSON string into dynamic value tree
const val = json_parse(data) ??

// Access fields — returns Result
const name = val.get_string("name") ??
const age = val.get_int("age") ??
const items = val.get_array("items") ??

// Iterate arrays
for item in items.elements() {
    const id = item.get_int("id") ??
    println("item: {id}")
}

// Build JSON programmatically
var obj = JsonObject.new()
obj.set("name", JsonValue.String("Alice"))
obj.set("age", JsonValue.Int(30))
obj.set("tags", JsonValue.Array(
    JsonArray.from_strings(["admin", "user"])
))
const output = json_stringify(&JsonValue.Object(obj))
// → {"name":"Alice","age":30,"tags":["admin","user"]}

// Pretty print
const pretty = json_stringify_pretty(&JsonValue.Object(obj), 2)
```

### Tier 2: Typed Serialization (JsonSerializable trait)

```vela
use std.json { JsonSerializable, JsonValue, JsonObject, json_parse_typed,
               json_stringify }

struct User {
    name: string
    age: i32
    active: bool
}

impl JsonSerializable for User {
    fn to_json(self: &User) JsonValue {
        var obj = JsonObject.new()
        obj.set("name", JsonValue.String(self.name))
        obj.set("age", JsonValue.Int(self.age))
        obj.set("active", JsonValue.Bool(self.active))
        return JsonValue.Object(obj)
    }

    fn from_json(val: &JsonValue) Result<User, JsonError> {
        const obj = val.as_object() ??
        return User {
            name: obj.get_string("name") or "",
            age: obj.get_int("age") or 0,
            active: obj.get_bool("active") or false,
        }
    }
}

// Usage
const user = json_parse_typed<User>(data) ??
const json_str = json_stringify(&user.to_json())
```

### Core Types

```vela
// JSON value — tagged union covering all JSON types
pub enum JsonValue {
    Null
    Bool(bool)
    Int(i64)
    Float(f64)
    String(string)
    Array(JsonArray)
    Object(JsonObject)
}

// JSON object — ordered key-value pairs
pub struct JsonObject {
    keys: List<string>
    values: List<JsonValue>
}

// JSON array — ordered values
pub struct JsonArray {
    elements: List<JsonValue>
}

// JSON error types
pub enum JsonErrorKind {
    UnexpectedToken
    UnexpectedEOF
    InvalidNumber
    InvalidEscape
    InvalidUtf8
    DuplicateKey
    DepthExceeded
    TypeMismatch
    MissingField
}

pub struct JsonError {
    kind: JsonErrorKind
    message: string
    line: i64
    column: i64
}

// Serialization trait
pub trait JsonSerializable {
    fn to_json(self: &Self) JsonValue
    fn from_json(val: &JsonValue) Result<Self, JsonError>
}
```

### JsonValue Methods

```vela
impl JsonValue {
    // Type checking
    pub fn is_null(self: &JsonValue) bool
    pub fn is_bool(self: &JsonValue) bool
    pub fn is_int(self: &JsonValue) bool
    pub fn is_float(self: &JsonValue) bool
    pub fn is_string(self: &JsonValue) bool
    pub fn is_array(self: &JsonValue) bool
    pub fn is_object(self: &JsonValue) bool

    // Extraction (returns Result)
    pub fn as_bool(self: &JsonValue) Result<bool, JsonError>
    pub fn as_int(self: &JsonValue) Result<i64, JsonError>
    pub fn as_float(self: &JsonValue) Result<f64, JsonError>
    pub fn as_string(self: &JsonValue) Result<string, JsonError>
    pub fn as_array(self: &JsonValue) Result<&JsonArray, JsonError>
    pub fn as_object(self: &JsonValue) Result<&JsonObject, JsonError>

    // Object field access (shorthand)
    pub fn get_string(self: &JsonValue, key: string) Result<string, JsonError>
    pub fn get_int(self: &JsonValue, key: string) Result<i64, JsonError>
    pub fn get_bool(self: &JsonValue, key: string) Result<bool, JsonError>
    pub fn get_array(self: &JsonValue, key: string) Result<&JsonArray, JsonError>
    pub fn get_object(self: &JsonValue, key: string) Result<&JsonObject, JsonError>
}
```

### JsonObject Methods

```vela
impl JsonObject {
    pub fn new() JsonObject
    pub fn set(self: &mut JsonObject, key: string, value: JsonValue)
    pub fn get(self: &JsonObject, key: string) Result<&JsonValue, JsonError>
    pub fn has(self: &JsonObject, key: string) bool
    pub fn remove(self: &mut JsonObject, key: string) bool
    pub fn len(self: &JsonObject) i64
    pub fn keys(self: &JsonObject) &List<string>
}
```

### Top-Level Functions

```vela
// Parse JSON string → JsonValue tree
pub fn json_parse(input: string) Result<JsonValue, JsonError>

// Parse with typed deserialization
pub fn json_parse_typed<T: JsonSerializable>(input: string) Result<T, JsonError>

// Stringify — compact output
pub fn json_stringify(val: &JsonValue) string

// Stringify — pretty output with indentation
pub fn json_stringify_pretty(val: &JsonValue, indent: i64) string

// Validate JSON without parsing
pub fn json_validate(input: string) Result<void, JsonError>
```

---

## Architecture: Dual Backend

```
                    Public API (std.json)
                    json_parse / json_stringify / JsonValue
                           │
                    ┌──────┴──────┐
                    │             │
          when feature("json_simd")
                    │             │
              ┌─────┴─────┐  ┌───┴───────┐
              │  Naive     │  │  SIMD     │
              │  Parser    │  │  Parser   │
              │            │  │           │
              │ Pure Vela  │  │ simdjson  │
              │ RFC 8259   │  │ port      │
              │ ~200 MB/s  │  │ ~2 GB/s   │
              └────────────┘  └───────────┘
```

### File Layout

```
bootstrap/stage2/src/stdlib/json/
├── json.vl              # Public API, types, JsonValue enum
├── json_error.vl        # JsonError, JsonErrorKind
├── json_object.vl       # JsonObject, JsonArray implementations
├── json_trait.vl        # JsonSerializable trait
├── json_naive.vl        # Naive parser (RFC 8259, always compiled)
├── json_emit.vl         # JSON stringifier (compact + pretty)
├── json_simd.vl         # SIMD parser entry (when json_simd)
├── json_simd_stage1.vl  # SIMD structural indexer
├── json_simd_stage2.vl  # SIMD value extractor
├── json_simd_utf8.vl    # SIMD UTF-8 validator
├── json_number.vl       # Number parsing (shared)
├── json_string.vl       # String parsing + escape handling (shared)
└── ATTRIBUTION.md       # simdjson license + authors
```

### Backend Selection

```vela
// In json.vl
@feature("json_simd", default = false,
    desc = "SIMD-accelerated JSON parsing (simdjson port)")

pub fn json_parse(input: string) Result<JsonValue, JsonError> {
    when feature("json_simd") {
        return json_simd_parse(input)
    }
    return json_naive_parse(input)
}
```

---

## simdjson Analysis Summary

### License
- **Apache-2.0 + MIT dual license** (compatible with Vela's Apache-2.0 + MIT)
- Authors: Daniel Lemire, Geoff Langdale, John Keiser
- 40+ contributors
- Must include attribution in ATTRIBUTION.md

### Architecture (Two-Stage Pipeline)
1. **Stage 1** (SIMD): Structural character indexing
   - Processes 128-byte blocks via SIMD
   - Creates bitmask of structural chars ({, }, [, ], :, ,)
   - Validates UTF-8 in parallel
   - ~500M chars/sec per core
2. **Stage 2** (On-Demand): Value extraction
   - Walks structural index lazily
   - Parses numbers/strings only when accessed
   - Minimal memory allocation

### SIMD Backends (relevant to Vela targets)
| Backend | ISA | Vela Target |
|---------|-----|-------------|
| arm64 | NEON | macOS ARM64, Linux ARM64 |
| haswell | AVX2 | Linux x86-64 |
| icelake | AVX-512 | Server x86-64 |
| fallback | Scalar C++ | All platforms |

### Key Algorithms to Port
1. **Structural indexer**: SIMD classify + bit extraction
2. **String scanner**: Quote pairing + escape tracking
3. **UTF-8 validator**: Lookup-4 algorithm (Keiser & Lemire 2021)
4. **Number parser**: Fast integer + Grisu2 for doubles
5. **Bit indexer**: Count trailing zeros for structural iteration

### What NOT to Port
- DOM API (use On-Demand patterns only)
- C++ template metaprogramming (use Vela generics)
- Runtime CPU detection (use compile-time @feature)
- Streaming multi-document parsing (defer)

---

## Implementation Plan

### Phase 1: Foundation (s221-json-types)
- `json.vl` — JsonValue enum, type methods
- `json_error.vl` — JsonError, JsonErrorKind
- `json_object.vl` — JsonObject, JsonArray with List-based storage
- Tests: type construction, field access, error creation

### Phase 2: Naive Parser (s221-json-parse)
- `json_naive.vl` — Recursive descent parser
  - Lexer: tokenize JSON (string, number, bool, null, structural)
  - Parser: consume tokens → build JsonValue tree
  - Error reporting with line/column
- `json_string.vl` — String unescape (\n, \t, \uXXXX, \\, \")
- `json_number.vl` — Integer + float parsing
- Tests: RFC 8259 conformance, edge cases, error messages

### Phase 3: Emitter (s221-json-emit)
- `json_emit.vl` — json_stringify + json_stringify_pretty
  - Compact: no whitespace
  - Pretty: configurable indent
  - Proper string escaping on output
- Tests: roundtrip (parse → stringify → parse), special chars

### Phase 4: Typed Serialization (s221-json-serde)
- `json_trait.vl` — JsonSerializable trait
- `json_parse_typed` — Parse + from_json dispatch
- Tests: struct roundtrip, missing fields, type mismatches

### Phase 5: SIMD Backend (s221-json-simd) — separate track
- `json_simd.vl` — Entry point, delegates to stage1/stage2
- `json_simd_stage1.vl` — NEON/AVX2 structural indexer
- `json_simd_stage2.vl` — On-demand value extraction
- `json_simd_utf8.vl` — SIMD UTF-8 validation
- `ATTRIBUTION.md` — simdjson license, authors, algorithm references
- Tests: identical test suite as naive, plus performance benchmarks

### Phase 6: Verification (s221-verify)
- Roundtrip test: parse → stringify → parse for all test inputs
- Cross-backend: naive vs SIMD produce identical JsonValue trees
- RFC 8259 test suite (JSONTestSuite)
