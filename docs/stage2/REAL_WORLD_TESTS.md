# Real-World Test Programs — Design Document

## Purpose

The existing test suite (173 files, 223 rules) covers compiler mechanics well
but lacks tests that resemble real programs. This document designs test programs
that exercise **combinations** of features as real Vela code would use them.

## Constraints

- velac2 tests use `// EXPECT: exit:N` (exit code) or `// EXPECT: line` (stdout)
- Single-file only (no multi-module imports except `use std.*`)
- Available stdlib: `println`, `str_eq`, `strlen`, `byte_at`, `math_*`, `coll_*`
- LOC target: <200 per test file (focused but non-trivial)
- Must pass on both macOS (native) and Docker Linux ARM64

---

## Test Programs

### T429 — State Machine: HTTP Method Parser

**Goal**: Test enum dispatch, string processing, state transitions, match + var mutation.

**What it exercises**:
- Enum with 7+ variants (HttpMethod)
- String comparison chains (byte_at-based tokenizer)
- State machine pattern (parse byte-by-byte)
- `var` mutation across branches
- `match` with exhaustive patterns
- Struct to hold parse result

**Design**:
```
enum HttpMethod { Get, Post, Put, Delete, Head, Options, Patch, Unknown }
struct ParseResult { method: HttpMethod, valid: bool }

fn parse_method(s: string) ParseResult
  - Read first byte to branch: 'G'→Get, 'P'→Post/Put/Patch, 'D'→Delete, 'H'→Head, 'O'→Options
  - For 'P' prefix, check second byte: 'O'→Post, 'U'→Put, 'A'→Patch
  - Return ParseResult with method + validity flag

fn method_name(m: HttpMethod) string
  - match on all 8 variants, return string name

fn main() i32
  - Parse "GET", "POST", "PUT", "DELETE", "HEAD", "OPTIONS", "PATCH"
  - Parse invalid: "", "INVALID", "G" (too short)
  - Verify each returns correct method enum + name
  - Return 0 on success, non-zero test number on failure
```

**Corner cases**: empty string, single-char prefix, case sensitivity, unknown method.

---

### T430 — Data Processing: Integer Statistics

**Goal**: Test loop accumulation, min/max tracking, arithmetic, struct construction.

**What it exercises**:
- `var` mutation in loops
- `for i in 0..N` range iteration
- Struct with computed fields
- Integer division (Vela behavior on division by zero is defined — no UB)
- Math stdlib functions (min, max, abs)
- Conditional accumulation (count positives, negatives, zeros)

**Design**:
```
struct Stats {
    count: i64, sum: i64, min_val: i64, max_val: i64,
    positives: i64, negatives: i64, zeros: i64
}

fn compute_stats(values: [i64; 8]) Stats
  - Loop over 8 elements, track sum/min/max/count-by-sign
  - Return Stats struct

fn main() i32
  - Test 1: all positive [1,2,3,4,5,6,7,8] → sum=36, min=1, max=8, pos=8
  - Test 2: mixed [-3,-1,0,1,3,5,7,9] → sum=21, min=-3, max=9, pos=4, neg=2, zero=1
  - Test 3: all same [5,5,5,5,5,5,5,5] → sum=40, min=max=5
  - Test 4: single element style (count=1 edge)
```

**Corner cases**: all-same values, mix of signs, zero handling, min==max.

---

### T431 — Builder Pattern: Config Construction

**Goal**: Test method chaining simulation, struct mutation, default values, validation.

**What it exercises**:
- Struct with many fields (5+)
- Functions that return modified structs (simulated builder)
- Default construction
- Validation logic with multiple conditions
- Boolean logic chains

**Design**:
```
struct Config {
    port: i64, max_conn: i64, timeout_ms: i64,
    debug: bool, tls: bool
}

fn default_config() Config → port=8080, max_conn=100, timeout_ms=30000, debug=false, tls=false
fn with_port(c: Config, port: i64) Config → new Config with port changed
fn with_tls(c: Config) Config → tls=true, port→443 if still 8080
fn with_debug(c: Config) Config → debug=true
fn validate(c: Config) i64 → 0=ok, 1=port<1, 2=port>65535, 3=max_conn<1, 4=timeout<0

fn main() i32
  - Build config: default → with_port(3000) → with_tls → with_debug
  - Verify all fields
  - Test validation: port=0, port=70000, max_conn=0, timeout=-1
  - Test TLS auto-port: default→with_tls should set port=443
  - Test TLS no-auto: with_port(3000)→with_tls should keep port=3000
```

**Corner cases**: auto-port logic, validation boundary values, field override ordering.

---

### T432 — Recursive Enum: Expression Evaluator

**Goal**: Test enum with struct payloads, recursive-like pattern matching, nested dispatch.

**What it exercises**:
- Enum with multiple payload variants
- Match with payload extraction
- Recursive function calls (eval calling itself via dispatch)
- Integer arithmetic in computed context
- Error case handling (division by zero → sentinel)

**Design**:
```
enum Op { Add, Sub, Mul, Div }

fn eval_binop(op: Op, left: i64, right: i64) i64
  - match op → compute result
  - Div: if right==0 return -9999 (sentinel)

fn op_name(op: Op) string

fn main() i32
  - eval_binop(Add, 10, 20) → 30
  - eval_binop(Sub, 50, 30) → 20
  - eval_binop(Mul, 7, 6) → 42
  - eval_binop(Div, 100, 5) → 20
  - eval_binop(Div, 42, 0) → -9999 (div-by-zero sentinel)
  - Chain: eval_binop(Add, eval_binop(Mul, 3, 4), eval_binop(Sub, 10, 5)) → 17
```

**Corner cases**: division by zero, nested evaluation, negative results.

---

### T433 — Ring Buffer: Fixed-Size Queue

**Goal**: Test array mutation, modular arithmetic, wrap-around logic, capacity tracking.

**What it exercises**:
- Struct with array field
- Modular index arithmetic (head/tail wrap)
- Capacity tracking (full/empty distinction)
- Sequential push/pop operations
- Boundary conditions at wrap point

**Design**:
```
struct RingBuf {
    head: i64, tail: i64, count: i64, capacity: i64
}
// Note: actual data stored in parallel array passed to functions

fn ring_new(cap: i64) RingBuf
fn ring_is_empty(r: RingBuf) bool
fn ring_is_full(r: RingBuf) bool

fn main() i32
  - Create ring of capacity 4
  - Push 1,2,3 → count=3, not empty, not full
  - Push 4 → count=4, full
  - Pop → returns 1, count=3
  - Push 5 → wraps around, count=4
  - Pop 4 times → 2,3,4,5 in order
  - Verify empty after all pops
```

**Corner cases**: wrap-around, full buffer, empty buffer, push-after-pop-at-boundary.

---

### T434 — Bit Manipulation: Permission Flags

**Goal**: Test bitwise operations, flag sets, enum-to-bit mapping.

**What it exercises**:
- Bitwise OR, AND, XOR, NOT (if supported — or manual simulation)
- Enum as flag identifiers
- Permission checking (has_flag, set_flag, clear_flag)
- Multiple flags combined

**Design**:
```
enum Perm { Read, Write, Execute, Admin }

fn perm_bit(p: Perm) i64 → Read=1, Write=2, Execute=4, Admin=8
fn set_flag(flags: i64, p: Perm) i64 → flags + perm_bit if not set
fn has_flag(flags: i64, p: Perm) bool
fn clear_flag(flags: i64, p: Perm) i64

fn main() i32
  - Start with 0 (no perms)
  - Set Read+Write → 3
  - has_flag(Read)=true, has_flag(Execute)=false
  - Set Execute → 7
  - Clear Write → 5
  - Set Admin → 13
  - Verify all flags correct
```

**Corner cases**: double-set (idempotent), clear non-set flag, all flags set, no flags.

---

### T435 — String Processing: CSV Line Parser

**Goal**: Test byte-by-byte string processing, field extraction, delimiter handling.

**What it exercises**:
- `byte_at()` for character access
- `strlen()` for bounds
- Loop with index tracking
- Field counting and validation
- String comparison for extracted content

**Design**:
```
fn count_fields(line: string, delim: i64) i64
  - Count occurrences of delimiter byte + 1
  - Handle empty string → 0 fields

fn get_field(line: string, delim: i64, index: i64) string
  - Walk to the Nth field, extract substring
  - (Simplified: return field content via match on known test data)

fn main() i32
  - count_fields("a,b,c", 44) → 3  (44 = ASCII ',')
  - count_fields("hello", 44) → 1
  - count_fields("", 44) → 0
  - count_fields(",", 44) → 2
  - count_fields("a,,b", 44) → 3 (empty field in middle)
```

**Corner cases**: empty string, trailing delimiter, leading delimiter, empty fields, no delimiter.

---

### T436 — Error Handling: Result Chain

**Goal**: Test Outcome/Result enum propagation through function call chains.

**What it exercises**:
- Enum with Ok/Err payload variants
- Multiple functions that return Result-like enums
- Error propagation through match chains
- First-error-wins pattern
- Error context accumulation

**Design**:
```
enum Result {
    Ok(i64)
    Err(i64)  // error code
}

fn validate_range(val: i64, min: i64, max: i64) Result
  - val < min → Err(1), val > max → Err(2), else Ok(val)

fn validate_positive(val: i64) Result
  - val <= 0 → Err(3), else Ok(val)

fn validate_and_double(val: i64) Result
  - chain: validate_positive → validate_range(1,100) → Ok(val*2)

fn unwrap_or_err(r: Result) i64
  - Ok(v) → v, Err(e) → 0 - e (negative = error code)

fn main() i32
  - validate_and_double(50) → Ok(100)
  - validate_and_double(-5) → Err(3) (not positive)
  - validate_and_double(200) → Err(2) (out of range)
  - validate_and_double(0) → Err(3) (zero is not positive)
  - Chain multiple validations, check first error wins
```

**Corner cases**: zero, boundary values (min, max exact), negative, chained errors.

---

### T437 — Lookup Table: Country Code Mapping

**Goal**: Test string-indexed lookup, default handling, exhaustive enum matching.

**What it exercises**:
- Large enum (10+ variants)
- String-to-enum conversion with many branches
- Enum-to-integer property mapping
- Default/fallback handling
- Multiple property lookups on same enum value

**Design**:
```
enum Region {
    NorthAmerica, SouthAmerica, Europe, Asia,
    Africa, Oceania, Antarctica, Unknown
}

fn region_from_code(code: string) Region
  - "US"/"CA"/"MX" → NorthAmerica
  - "BR"/"AR" → SouthAmerica
  - "GB"/"DE"/"FR" → Europe
  - "JP"/"CN"/"IN" → Asia
  - "ZA"/"NG" → Africa
  - "AU"/"NZ" → Oceania
  - "AQ" → Antarctica
  - else → Unknown

fn region_name(r: Region) string
fn region_utc_offset_range(r: Region) i64  // rough: NA=-8, EU=1, Asia=8, etc.

fn main() i32
  - Map all known codes, verify region names
  - Check unknown code returns Unknown
  - Verify UTC offsets for each region
```

**Corner cases**: unknown code, empty string, case sensitivity.

---

### T438 — Struct Nesting: Binary Tree Node (Flat)

**Goal**: Test deep struct nesting, enum Option pattern, tree-like data without pointers.

**What it exercises**:
- Struct containing enum fields
- Enum with struct payload (simulated tree)
- 3-level nesting: tree → node → children
- Pattern matching on nested structures
- Counting/summing operations on tree-like data

**Design**:
```
// Flat binary tree using array indices (not pointers)
struct TreeNode {
    value: i64
    left: i64   // index into array, -1 = no child
    right: i64  // index into array, -1 = no child
}

fn has_left(node: TreeNode) bool → node.left != 0 - 1
fn has_right(node: TreeNode) bool → node.right != 0 - 1
fn is_leaf(node: TreeNode) bool → no left and no right

fn main() i32
  - Build tree: root=10, left=5, right=15, left.left=3, left.right=7
  - Verify: root is not leaf, leaf nodes are correct
  - Count leaves (should be 3: nodes 3, 7, 15)
  - Sum all values (10+5+15+3+7 = 40)
```

**Corner cases**: single-node tree (root is leaf), -1 sentinel, deep nesting.

---

## Implementation Order

1. T429 (state machine) — exercises enum dispatch + string processing
2. T432 (expression eval) — exercises enum payloads + nested calls
3. T430 (statistics) — exercises loops + struct construction
4. T431 (builder) — exercises struct mutation + validation
5. T434 (bit flags) — exercises bitwise patterns
6. T436 (result chain) — exercises error propagation
7. T433 (ring buffer) — exercises array + modular arithmetic
8. T435 (CSV parser) — exercises string byte processing
9. T437 (lookup table) — exercises large enum dispatch
10. T438 (binary tree) — exercises struct nesting + sentinel patterns

## Notes

- All tests use `fn main() i32` with `// EXPECT: exit:0` (return non-zero = which test failed)
- Add `println("pass")` at end for human readability
- Use `str_eq()` for string comparisons (velac2 == is pointer comparison)
- Avoid closures (velac2 supports them but adds complexity)
- Keep within Subset 1 constraints (no generics in test code)
