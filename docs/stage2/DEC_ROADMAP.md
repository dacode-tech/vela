# Stage2 DEC Implementation Roadmap

> Created: 2026-06-01
> Updated: 2026-06-02
> Status: Active — post-M1 feature completion
> Previous milestones: M0 ✅, M1 ✅ (core language)

---

## Executive Summary

This document tracks the remaining **Required/High-priority DECs** that are not yet
fully implemented in velac2. It provides implementation steps, dependencies, and
references for each feature.

### Current Test Coverage: 168/209 stage2 tests pass

### Already Implemented (confirmed with passing tests)

| DEC | Feature | Test(s) | Commit |
|-----|---------|---------|--------|
| DEC-001–005 | Core language (const/var, ??, or, defer, methods) | Inherited from stage1 | — |
| DEC-007 | `undefined` keyword (0xAA poison) | t984_undefined_poison | — |
| DEC-008–010 | Result/Option, Generics, Newline-terminated | Inherited | — |
| DEC-017 | Variable capture model (closures) | t989_closure_capture | 95900a1 |
| DEC-018 | Indirect function calls (Phase 1) | t990_fn_param_call | 07ddb01 |
| DEC-028 | Bounds checking | t913_bounds_check | — |
| DEC-029 | Wrapping/Saturating arithmetic | t979_dec029_arithmetic | — |
| DEC-031 | Definite initialization | t361, t362 | — |
| DEC-032 | Mandatory precedence parens | t359, t360 | — |
| DEC-033 | Integer narrowing | t363, t364 | — |
| DEC-034 | Exhaustive match | t494–t497 | — |
| DEC-035 | Unused Result is error | t498, t499, t502 | — |
| DEC-041 | Multi-line strings `"""..."""` | t985_multiline_string | — |
| DEC-094 | Struct embedding | t974_embed_fields | — |
| DEC-095 | Generic trait bounds (where/inline) | t986–t988 | 9e37015 |
| DEC-096 | Operator overloading | t976_operator_overload | — |
| DEC-112 | Core traits (Eq, Ord, Hash) | t980–t982 | — |
| DEC-113 | Formatting runtime (std.fmt + hex) | t505, t991_fmt_hex | f92f445 |
| DEC-127 | String encoding validation | t992_string_encoding | f92f445 |
| DEC-128 | Error trait | t983_error_trait | — |

---

## Phase 1: Type System Enhancements (M1 Completion)

### 1.1 DEC-095: Generic Trait Bounds on Methods

**Priority:** Required (M1)
**Difficulty:** High
**Spec:** `docs/DEC/25.md` lines 100–180
**Depends on:** DEC-009 (generics), DEC-094 (traits), DEC-096 (operator overloading)

**What it enables:**
- Conditional method availability based on type parameter constraints
- `fn serialize(self) where T: Serializable` pattern
- Foundation for derive-like auto-implementations

**Implementation Steps:**

1. **Parser: `where` clause recognition** (`src/parser/decl.vl`)
   - After parsing method return type, check for `where` keyword
   - Parse constraint list: `T: Trait1, U: Trait2 + Trait3`
   - Store constraints in method AST node
   - Reference: current method parsing at `parse_fn_decl`

2. **AST: Extend FnDecl with where_clauses field**
   - Add `where_clauses: List<WhereClause>` to FnDecl struct
   - `WhereClause { type_param: string, bounds: List<string> }`

3. **Checker: Validate bounds at call sites** (`src/checker/`)
   - During monomorphization, resolve concrete type for each type param
   - Check that concrete type implements all required traits
   - Error: "type X does not satisfy bound Y required by method Z"

4. **Codegen: No changes needed**
   - Monomorphization already generates specialized code
   - If bounds not satisfied → checker rejects → codegen never sees it

**Test plan:**
- `t986_generic_trait_bounds.vl`: Method with `where T: Eq` that only compiles when bound satisfied
- `t987_generic_bounds_err.vl`: Checker error test for unsatisfied bound

---

### 1.2 DEC-017: Variable Capture Model

**Priority:** Required (M1)
**Difficulty:** High
**Spec:** `docs/DEC/02.md` lines 67–230
**Depends on:** Closures (t325, t327 — basic closures work)

**What it enables:**
- Safe borrowing in closures without lifetime annotations
- `move` keyword for ownership transfer into closures
- Foundation for async/taskgroup safety

**Implementation Steps:**

1. **Capture analysis pass** (`src/checker/capture.vl` — NEW)
   - Walk closure bodies, identify free variables (not declared inside)
   - Classify each capture: read-only borrow, mutable borrow, move, copy
   - Small value types (i64, bool, f64) → auto-copy
   - Reference types → borrow (immutable by default)

2. **Parser: `move` keyword on blocks** (`src/parser/expr.vl`)
   - Recognize `move { ... }` and `move |args| { ... }` syntax
   - Set a `is_move: bool` flag on the closure AST node
   - When `is_move`: all captures become move (ownership transfer)

3. **Checker: Use-after-move detection** (`src/checker/flow.vl`)
   - After a variable is moved into a closure, mark it as "moved"
   - Any subsequent read of a moved variable → compile error
   - "value used after move: `x` was moved into closure at line N"

4. **Codegen: Capture struct generation** (`src/codegen/closure.vl`)
   - For each closure, generate a capture struct with all free variables
   - Borrow captures → store pointer to original
   - Move captures → copy value into struct, invalidate original
   - Copy captures → bitwise copy (small types)

**Test plan:**
- `t_capture_borrow.vl`: Closure reads outer variable (immutable borrow)
- `t_capture_move.vl`: `move { }` transfers ownership
- `t_capture_move_err.vl`: Use-after-move compile error
- `t_capture_mut.vl`: Mutable borrow in non-concurrent context

---

### 1.3 DEC-018: Arena-Compatible Closures

**Priority:** Required (M1)
**Difficulty:** High
**Spec:** `docs/DEC/02.md` lines 275–450
**Depends on:** DEC-017 (capture model)

**What it enables:**
- Closures allocated in arenas (not heap)
- Closures cannot outlive their arena
- Zero-GC closure patterns

**Implementation Steps:**

1. **Design: Closure representation in arenas**
   - Closure = function pointer + capture struct pointer
   - Capture struct allocated in the arena passed to the closure-creating context
   - Arena lifetime bounds closure lifetime

2. **Checker: Escape analysis for closures**
   - If closure is returned or stored in a longer-lived structure, verify arena compatibility
   - Error if closure would outlive its capture arena

3. **Codegen: Arena allocation of capture structs**
   - Replace stack-allocated capture struct with arena.alloc() call
   - Pass arena reference through closure creation API

**Test plan:**
- `t_closure_arena.vl`: Closure allocated in arena, used within scope
- `t_closure_escape_err.vl`: Compile error when closure escapes arena lifetime

---

## Phase 2: Standard Library & Formatting (M1/M2)

### 2.1 DEC-113: Formatting Runtime (`std.fmt`)

**Priority:** Required (M1)
**Difficulty:** Medium
**Spec:** `docs/DEC/28.md` lines 520–650
**Depends on:** DEC-112 (Format trait), DEC-041 (string interpolation)
**Current state:** Type-level test only (t505_fmt_basic)

**What it enables:**
- `Format` trait with mode parameter (Display/Debug/Compact)
- `StringBuilder` for efficient string building
- `fmt.sprintf` for programmatic formatting
- Foundation for compiler error messages

**Implementation Steps:**

1. **StringBuilder struct + runtime** (`src/stdlib/fmt.vl` + `runtime/fmt_helpers.ll`)
   - `struct StringBuilder { buf: &u8, len: i64, cap: i64 }`
   - Methods: `new(arena)`, `write(s: string)`, `write_i64(v: i64)`, `to_string()`
   - Runtime helper: `__vela_sb_write(sb: ptr, data: ptr, len: i64)`

2. **Format trait definition** (part of stdlib)
   - `trait Format { fn format(self, sb: &mut StringBuilder) void }`
   - Default impl for i64: write decimal representation
   - Default impl for string: write string bytes
   - Default impl for bool: write "true"/"false"

3. **String interpolation codegen enhancement**
   - Currently: `{expr}` in strings calls `__vela_i64_to_string` for integers
   - Enhancement: for struct types, call `Type.format(sb)` via Format trait
   - Requires: checking if type implements Format, dispatching accordingly

4. **fmt.sprintf function**
   - `fn sprintf(arena: &Arena, format: string, args...) string`
   - Parse format string for `{...}` placeholders
   - Call Format.format on each arg

**Test plan:**
- `t_fmt_stringbuilder.vl`: StringBuilder basic ops (write, to_string)
- `t_fmt_format_trait.vl`: Custom struct implementing Format
- `t_fmt_interp_struct.vl`: String interpolation with struct values

---

### 2.2 DEC-127: String Encoding & Bytes↔String Conversion

**Priority:** Required (M2)
**Difficulty:** Medium
**Spec:** `docs/DEC/32.md`
**Depends on:** DEC-110 (string type), DEC-113 (formatting)

**What it enables:**
- `from_utf8(&[u8]) -> Result<string, Utf8Error>`
- `from_ascii(&[u8]) -> Result<string, AsciiError>`
- `from_utf8_lossy(&[u8]) -> string` (replaces invalid with U+FFFD)
- Compile-time encoding profiles for embedded (ASCII-only mode)

**Implementation Steps:**

1. **UTF-8 validation function** (`runtime/string_encoding.ll`)
   - Implement state-machine UTF-8 validator (DFA approach)
   - Return: valid/invalid + position of first bad byte

2. **Conversion API** (`src/stdlib/string_encoding.vl`)
   - `from_utf8`: validate + wrap (zero-copy on success)
   - `from_ascii`: check all bytes < 128
   - `from_utf8_lossy`: scan + replace invalid sequences with 0xEF 0xBF 0xBD

3. **Build profiles** (`@platform` conditional)
   - `CONFIG_UNICODE=full`: all Unicode ops available
   - `CONFIG_UNICODE=basic`: no normalization, basic char classification
   - `CONFIG_UNICODE=none`: ASCII-only, string ops are byte ops

**Test plan:**
- `t_encoding_utf8_valid.vl`: Valid UTF-8 bytes → string
- `t_encoding_utf8_invalid.vl`: Invalid bytes → error
- `t_encoding_ascii.vl`: ASCII validation

---

## Phase 3: Memory Safety Completion (M2)

### 3.1 DEC-030: Secret<T> — Sensitive Data Type ✅

**Priority:** High (M2)
**Difficulty:** Medium
**Spec:** `docs/DEC/06.md` (search for DEC-030)
**Depends on:** DEC-029 (already done), runtime support
**Status:** Runtime API validated (7f7485e). Checker enforcement in t453-t458.

**What it enables:**
- Zeroization on drop (volatile write + compiler barrier)
- Prevention of leaking secrets into logs/format strings
- Memory locking (mlock) to prevent paging sensitive data

**Implementation Steps:**

1. **Secret<T> struct definition**
   - Generic wrapper: `struct Secret<T> { value: T }`
   - No Format trait impl (prevents accidental logging)
   - `expose()` method returns inner value (auditable call site)

2. **Zeroization runtime** (`runtime/secret_helpers.ll`)
   - `__vela_secret_zeroize(ptr: ptr, size: i64)`: volatile memset + barrier
   - Use `@llvm.memset.p0.i64` with volatile flag
   - Compiler barrier prevents dead-store elimination

3. **Checker: Prevent Secret in format strings**
   - If Secret<T> appears in string interpolation → compile error
   - "Secret values cannot be formatted; use .expose() explicitly"

**Test plan:**
- `t_secret_basic.vl`: Create, expose, verify zeroized after scope
- `t_secret_format_err.vl`: Compile error on formatting Secret

---

## Phase 4: Future Features (M3+)

### 4.1 DEC-019: Refined defer/errdefer Capture ✅

**Priority:** Required (M1)
**Difficulty:** Medium
**Depends on:** DEC-017 (capture model)
**Spec:** `docs/DEC/02.md` lines 450+
**Status:** LIFO + errdefer conditional validated (7f7485e). Eager capture (DEC-004).
TODO: Reference capture per DEC-019 spec (future).

### 4.2 DEC-097: Method Receivers (`&T`, `&mut T`, `T`) ✅

**Priority:** Required (M1)
**Difficulty:** Medium
**Depends on:** DEC-017 (ownership model)
**Spec:** `docs/DEC/25.md` (search for DEC-097)
**Status:** All three receiver forms validated at ABI level (7f7485e).
TODO: Dot-call syntax sugar (future).

### 4.3 DEC-011: Effect Annotations (Enforcement)

**Priority:** Required (M1)
**Difficulty:** Medium
**Current state:** Parsing + propagation tests pass (t492, t493)
**Remaining:** Enforcement (reject `io` call from non-`io` function)

---

## Dependency Graph

```
DEC-017 (Capture Model) ✅
  ├── DEC-018 (Arena Closures) — Phase 1 ✅, Phase 2+ pending
  ├── DEC-019 (Refined defer) ✅
  └── DEC-097 (Method Receivers) ✅

DEC-112 (Core Traits) ✅
  ├── DEC-113 (Formatting) ✅
  │     └── DEC-127 (String Encoding) ✅
  └── DEC-128 (Error Trait) ✅

DEC-009 (Generics) ✅
  └── DEC-095 (Generic Trait Bounds) ✅

DEC-029 (Arithmetic) ✅
  └── DEC-030 (Secret<T>) ✅
```

---

## Recommended Execution Order

| Priority | DEC | Status | Rationale |
|----------|-----|--------|-----------|
| ~~1~~ | ~~DEC-095~~ | ✅ Done (9e37015) | Generic trait bounds |
| ~~2~~ | ~~DEC-113~~ | ✅ Done (f92f445) | Formatting runtime + hex |
| ~~3~~ | ~~DEC-030~~ | ✅ Done (7f7485e) | Secret<T> runtime API shape |
| ~~4~~ | ~~DEC-017~~ | ✅ Done (95900a1) | Capture model |
| ~~5~~ | ~~DEC-018 P1~~ | ✅ Done (07ddb01) | Indirect calls |
| ~~6~~ | ~~DEC-127~~ | ✅ Done (f92f445) | String encoding validation |
| ~~7~~ | ~~DEC-097~~ | ✅ Done (7f7485e) | Method receivers ABI |
| ~~8~~ | ~~DEC-019~~ | ✅ Done (7f7485e) | Defer/errdefer LIFO + errdefer |
| 9 | DEC-018 P2 | **Next** | Closure struct (fat closures); depends on DEC-017 ✅ |

### Partially Implemented (need more work)

| DEC | What's Done | What Remains |
|-----|-------------|--------------|
| DEC-018 | Phase 1: indirect calls work | Phase 2: closure struct for capturing closures passed indirectly |
| DEC-127 | Validation API (utf8_validate, etc.) | `from_utf8(&[u8])` / `from_ascii(&[u8])` require slice type codegen |
| DEC-113 | StringBuilder, FormatMode, hex | sprintf/fprintf, Format trait dispatch for structs |
| DEC-030 | Checker enforcement + runtime API | Volatile zeroize runtime, mlock integration |
| DEC-019 | LIFO + errdefer conditional | Reference capture (currently eager/DEC-004 semantics) |
| DEC-097 | All receiver forms at ABI level | Dot-call syntax sugar (`self.method()`) |

---

## Stdlib Rework Opportunities (using latest DECs)

Now that DEC-017 (closures with captures), DEC-018 (indirect calls), DEC-095
(generic trait bounds), DEC-113 (hex formatting), and DEC-127 (encoding validation)
are implemented, the following stdlib modules can benefit from rework:

| Module | Current Pattern | Can Use | Benefit |
|--------|----------------|---------|---------|
| `encoding/hex.vl` | Manual byte-to-hex | `fmt_hex`/`fmt_byte_hex` from DEC-113 | Remove redundant conversion code |
| `json/*.vl` | Manual UTF-8 byte scanning | `utf8_validate`/`utf8_codepoint_at` from DEC-127 | Correct validation, share code |
| `encoding/toml*.vl` | Manual string building | `StringBuilder` from DEC-113 | Cleaner accumulation |
| `crypto.vl` | Hex output via custom loops | `fmt_byte_hex` from DEC-113 | Consistent formatting |
| `collections.vl` | No generic bounds | `where T: Eq` from DEC-095 | Type-safe `contains`, `find` |
| `hash.vl` | No Hash trait bounds | `where T: Hash` from DEC-095 | Generic hash map constraints |
| `errors.vl` | Simple string concat errors | `StringBuilder` + `fmt_kv` | Structured error messages |
| `io.vl` | Callbacks as direct fn names | Indirect calls (DEC-018) | Fn-param event handlers |
| `net*.vl` | Byte parsing without validation | `ascii_validate` from DEC-127 | Validate HTTP headers/protocols |

### Priority rework items (highest impact):

1. **`encoding/hex.vl`** — directly replaced by `fmt_byte_hex`; simplest rework
2. **`collections.vl`** — generic bounds make `List<T>.contains()` type-safe
3. **`json/*.vl`** — use `utf8_validate` before parsing (RFC 8259 requires UTF-8)
4. **`crypto.vl`** — hex output unification

---

## Notes

- **velac2 limitations**: No unsigned integer types yet (all i64). DECs requiring
  type-width awareness (DEC-033 narrowing codegen) are checker-only currently.
- **Dyn dispatch limitation**: 2-arg methods with both args as `&dyn Trait`
  now work (fixed in commit `324c313`), but `string_concat` inside dyn-dispatched
  methods accessing non-first struct fields still crashes (pre-existing issue).
- **Test numbering**: New tests should use t993+ (t989–t992 allocated this session).
- **UTF-8 in string literals**: velac2 correctly preserves multi-byte UTF-8 in string
  constants (verified: `"é"` → `\C3\A9`, `"€"` → `\E2\82\AC`, `"𝄞"` → `\F0\9D\84\9E`).
