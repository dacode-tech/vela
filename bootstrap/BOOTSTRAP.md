# BOOTSTRAP.md — Vela Compiler Bootstrap Plan

> **Status note (2026-07-18 — seedless bootstrap complete).** This document
> describes the original three-stage plan (`velac0 → velac1 → velac2`), which
> remains the conceptual reference and is still exercised end-to-end by the
> `bootstrap_chain` test. The **default build path** is now seedless:
> `velac2_bootstrap` (built by velac1 via the bridge codegen) compiles `src/`
> directly into `velac2` — no frozen seed. The `bootstrap/stage2/seed/`
> directory and `velac2_frozen` target have been removed. See
> `docs/stage2/SEEDLESS_BOOTSTRAP_PLAN.md` for details.

## Executive Summary

Bootstrap the Vela compiler in three stages using Go as the initial host language.
Go is chosen because it cross-compiles natively to every platform Vela targets,
has zero runtime dependencies for the resulting binary, and its simplicity matches
the bootstrap philosophy: just enough to get off the ground.

The Go compiler emits **LLVM IR as plain text** (`.ll` files), avoiding the need
for LLVM Go bindings entirely. The system `llc` + `clang`/`ld` toolchain converts
IR to native code. This keeps velac0 dependency-free beyond a standard LLVM install.

```
┌─────────────────────────────────────────────────────────────────┐
│ Stage 0 — velac0 (Go)                                           │
│ Compiles: Vela Subset 0 → LLVM IR text → native via llc+ld      │
│ Purpose:  Compile the Stage 1 compiler                          │
└──────────────┬──────────────────────────────────────────────────┘
               │ compiles
               ▼
┌─────────────────────────────────────────────────────────────────┐
│ Stage 1 — velac1 (Vela Subset 0)                                │
│ Compiles: Vela Subset 1 → LLVM IR text → native via llc+ld      │
│ Purpose:  Compile the Stage 2 production compiler               │
└──────────────┬──────────────────────────────────────────────────┘
               │ compiles
               ▼
┌─────────────────────────────────────────────────────────────────┐
│ Stage 2 — velac (Vela Subset 1)                                 │
│ Compiles: Full Vela → LLVM IR (via API) → native                │
│ Purpose:  Production compiler, self-hosting                     │
└─────────────────────────────────────────────────────────────────┘
```

### Verification: Triple Build Test

Once Stage 2 exists, correctness is verified by the **triple build**:

1. Build velac with velac1 → produces `velac-A`
2. Build velac with velac-A → produces `velac-B`
3. `velac-A` and `velac-B` must produce **bit-identical output**

If they don't, there's a miscompilation bug in velac1 or velac.

---

## Stage 0 — Go Bootstrap Compiler (velac0)

### Goal

A Go program that reads Vela Subset 0 source files and emits LLVM IR text.
It does not need to be fast, complete, or elegant. It needs to be **correct
enough** to compile the Stage 1 compiler source.

### Architecture

```
Vela Source (.vl)
    │
    ▼
┌──────────┐    ┌──────────┐    ┌──────────────┐    ┌────────────┐
│  Lexer   │───▶│  Parser  │───▶│ Type Checker │───▶│  Codegen   │
│ (Go)     │    │ (Go)     │    │ (Go)         │    │ LLVM IR    │
└──────────┘    └──────────┘    └──────────────┘    │ text emit  │
                                                    └─────┬──────┘
                                                          │ .ll file
                                                          ▼
                                                    ┌────────────┐
                                                    │ llc + ld   │
                                                    │ (system)   │
                                                    └─────┬──────┘
                                                          │
                                                          ▼
                                                     native binary
```

### External Dependencies

| Dependency | Version | Purpose |
|---|---|---|
| Go | 1.21+ | Build velac0 itself |
| LLVM toolchain | 17+ | `llc` for IR→object, `clang`/`ld` for linking |

No Go LLVM bindings. No cgo. Pure Go + string-based IR emission.

### Cross-Compilation

velac0 inherits Go's cross-compilation: `GOOS=linux GOARCH=arm64 go build`
produces an ARM64 Linux binary from any host. The emitted LLVM IR targets
are controlled by velac0 flags (e.g., `--target=aarch64-unknown-linux-gnu`),
independent of the host.

---

## Vela Subset 0 — Minimum Bootstrap Language

This is the subset of Vela that velac0 must implement. It's chosen to be
small enough for a single developer to implement in Go, while being
expressive enough to write a compiler (velac1).

### Design Criteria for Subset Selection

A compiler needs:
1. **Lexer**: String iteration, character classification, token construction
2. **Parser**: Recursive descent, AST node construction, error reporting
3. **Type Checker**: Symbol tables (hash maps), type comparison, scope tracking
4. **IR Generation**: String building, file output, tree traversal
5. **Driver**: File I/O, CLI argument parsing, error display

### Subset 0 — Included Features

#### Types

| Category | Types | Notes |
|---|---|---|
| Signed integers | `i8`, `i16`, `i32`, `i64` | Full set needed for LLVM IR widths |
| Unsigned integers | `u8`, `u16`, `u32`, `u64` | Array indexing, bit manipulation |
| Floats | `f64` | Only f64; f32 not needed for compiler |
| Boolean | `bool` | |
| String | `string` | UTF-8, immutable, reference-counted or arena |
| Byte | `byte` | Alias for u8, used in source byte access |
| Void | `void` | For functions returning nothing |

#### Variable Declarations (DEC-001 partial)

```
const name = "Vela"                 // immutable, type inferred
const pi: f64 = 3.14               // immutable, explicit type
var counter: i32 = 0               // mutable
var buffer: [1024]byte = undefined  // explicit uninitialized (DEC-007)
```

- `const` and `var` with type inference
- Explicit type annotations where needed
- `undefined` for explicit uninitialized memory

#### Functions

```
fn add(a: i32, b: i32) i32 {
    return a + b
}

pub fn parse(source: string) Result<AST, ParseError> {
    // ...
}
```

- Named parameters with types
- Return type after parameter list
- `pub` visibility modifier
- No effect annotations in Subset 0 (all functions assumed `io`)
- No generics — use concrete types

#### Structs (DEC-005 partial)

```
pub struct Token {
    kind: TokenKind
    lexeme: string
    line: u32
    col: u32

    pub fn new(kind: TokenKind, lexeme: string, line: u32, col: u32) Token {
        return Token{ kind: kind, lexeme: lexeme, line: line, col: col }
    }
}
```

- Fields with explicit types
- Inherent methods (declared inside struct body)
- Struct literal construction with named fields
- No field defaults, no spread operator in Subset 0

#### Enums / Sum Types (DEC-008 partial)

```
pub enum TokenKind {
    LeftParen
    RightParen
    Identifier
    IntLiteral
    StringLiteral
    Keyword(string)
    EOF
}

pub enum Option<T> {
    Some(T)
    None
}

pub enum Result<T, E> {
    Ok(T)
    Err(E)
}
```

- Variants with and without associated data
- `Option<T>` and `Result<T, E>` as built-in generic enum types
- **Limited generics**: Only `Option<T>` and `Result<T, E>` are generic in
  Subset 0 — the compiler monomorphizes them at known use sites. User-defined
  generics are deferred to Subset 1.

#### Control Flow

```
// if-else (expression)
const sign = if x > 0 { "positive" } else { "non-positive" }

// if-else (statement)
if token.kind == TokenKind.EOF {
    break
} else if token.kind == TokenKind.LeftParen {
    parse_group()
}

// match — exhaustive (DEC-034)
match node {
    ASTNode.BinaryOp(left, op, right) => emit_binary(left, op, right)
    ASTNode.Literal(value) => emit_literal(value)
    ASTNode.Identifier(name) => emit_load(name)
    ASTNode.Call(callee, args) => emit_call(callee, args)
}

// for — range iteration
for i in 0..tokens.len() {
    process(tokens[i])
}

// for — iterator
for token in tokens {
    process(token)
}

// for — while-style (condition loop)
for source.pos < source.len() {
    const ch = source.current()
    // ...
    source.advance()
}

// break, continue
```

- `if`/`else` as both expression and statement
- `match` with exhaustive pattern matching (required)
- `for` with range (`..`), iterator, and condition forms
- `break`, `continue`
- No `while` keyword — `for <condition>` covers it

#### Error Handling (DEC-002, DEC-003 partial)

```
// Propagate to caller
const file = fs.read_file(path)??

// With fallback value
const text = fs.read_file(path) ?? ""

// With block fallback
const file = fs.open(path) ?? {
    stderr.println("Cannot open: {path}")
    return Err(CompileError.io(path))
}

// Option fallback
const name = map.get(key) or "unknown"
```

- `??` operator for `Result<T, E>` propagation
- `??` with fallback value or block
- `or` keyword for `Option<T>` fallback
- Sufficient for compiler error handling without verbose `if err != nil`

#### References

```
fn inspect(token: &Token) { ... }        // shared read-only
fn update(list: &mut List) { ... }        // exclusive mutable
```

- `&T` shared reference (immutable borrow)
- `&mut T` exclusive mutable reference
- No lifetime annotations — compiler uses scope-based analysis
- No raw pointers in Subset 0

#### Strings

```
const greeting = "Hello, {name}!"         // interpolation
const escaped = "line1\nline2"            // escape sequences
const raw = r"no\escapes"                 // raw strings (no interpolation)
```

- Normal strings with escape sequences and `{}` interpolation
- Raw strings with `r"..."` prefix
- No multi-line strings in Subset 0 (use concatenation)

#### Arrays and Slices

```
const arr: [4]i32 = [10, 20, 30, 40]     // fixed-size array
const first = arr[0]                       // indexing (bounds-checked)
const len = arr.len()                      // length

// Slices — dynamic view into contiguous memory
fn process(data: &[Token]) { ... }         // slice parameter
const sub = tokens[1..5]                   // slice from array
```

- Fixed-size arrays `[N]T`
- Slices `&[T]` as fat pointers (ptr + len)
- Bounds-checked indexing (panic on out-of-bounds)
- Slice syntax `[start..end]`

#### Memory — Simplified Arena

```
fn main() {
    var arena = Arena.create()
    defer arena.destroy()

    const tokens = arena.alloc(List<Token>.new())
    const ast = parse(&arena, tokens)
    emit_ir(ast, output_path)
}
```

- `Arena.create()` / `arena.destroy()`
- `arena.alloc(T)` returns `&T` (arena-owned pointer)
- `defer` for cleanup (DEC-004 partial — `defer` only, no `errdefer`)
- No GC, no reference counting in user code
- Compiler can stack-allocate values that don't escape

#### Built-in Collections

These are compiler-provided types, not generic library code:

```
// Dynamic array (compiler built-in, arena-backed)
var tokens = List<Token>.new()
tokens.push(token)
const t = tokens[i]
const len = tokens.len()
for t in tokens { ... }

// Hash map (compiler built-in, arena-backed)
var symbols = Map<string, Symbol>.new()
symbols.set("x", sym)
const found = symbols.get("x")           // returns Option<&Symbol>
```

- `List<T>` — dynamic array (like Go's slice or Rust's Vec)
- `Map<K, V>` — hash map (like Go's map)
- Both are arena-backed when allocated via arena
- velac0 implements these specially (not via Vela generics)

#### I/O — Minimal

```
// File reading
const source = fs.read_file(path)??

// File writing
const out = fs.create_file(path)??
out.write(ir_text)??
defer out.close()

// Console output
stdout.println("Compiled {path} successfully")
stderr.println("Error: {message}")
```

- `fs.read_file` / `fs.create_file` — file operations
- `stdout` / `stderr` — console output
- These map to libc calls in the emitted LLVM IR

#### Module System (simplified)

```
// Import
use std.fs
use std.collections { List, Map }
use lexer { Lexer, Token, TokenKind }
use parser { Parser, AST }

// One file = one module
// pub for public declarations, private by default
```

- `use` for imports
- Package path resolution (relative to project root)
- `pub` visibility
- No circular dependencies

#### Comments

```
// Single-line comment only in Subset 0
```

- Multi-line `/* */` comments deferred to Subset 1

#### Operators

| Category | Operators |
|---|---|
| Arithmetic | `+`, `-`, `*`, `/`, `%` |
| Comparison | `==`, `!=`, `<`, `>`, `<=`, `>=` |
| Logical | `and`, `or`, `not` (keyword-based) |
| Bitwise | `&`, `\|`, `^`, `~`, `<<`, `>>` |
| Assignment | `=` (statement only, DEC-026) |
| Compound assign | `+=`, `-=`, `*=`, `/=` |
| Error | `??` (propagation) |
| Range | `..` (exclusive), `..=` (inclusive) |

- Assignments are **statements**, never expressions (DEC-026)
- No wrapping/checked/saturating variants in Subset 0 — default `+` panics on overflow
- No operator overloading

### Subset 0 — Excluded Features

| Feature | DEC | Reason for Exclusion |
|---|---|---|
| User-defined generics | DEC-009 | Subset 0 uses monomorphized built-in `List<T>`, `Map<K,V>`, `Option<T>`, `Result<T,E>` only |
| Effect annotations | DEC-011 | All functions assumed `io` in bootstrap; effects enforced from Stage 2 |
| Typed annotations | DEC-012 | Not needed for compiler logic; deferred |
| Closures / lambdas | DEC-017 | Use named functions + function pointers; closures require capture analysis |
| `errdefer` | DEC-019 | `defer` is sufficient for bootstrap; `errdefer` requires tracking error state |
| Async / await | DEC-020–024 | Compiler is synchronous; no concurrency needed |
| Trust tiers / unsafe | DEC-025 | Bootstrap trusts all code; safety tiers from Stage 2 |
| `Secret<T>` | DEC-030 | Not relevant for compiler bootstrap |
| Mandatory precedence parens | DEC-032 | Deferred — standard precedence rules apply |
| Unused result error | DEC-035 | Warning only in bootstrap; hard error from Stage 2 |
| FFI | DEC-037–040 | Not needed — stdlib0 covers all external calls |
| Multi-line strings | DEC-041 | Single-line + concatenation sufficient |
| Data layout / MMIO / bitfields | DEC-042–043 | Not needed for compiler |
| Inline assembly | DEC-045 | Not needed for compiler |
| Contracts / range types | DEC-079–080 | Safety features deferred to Stage 2 |
| Struct embedding | DEC-094 | Use explicit fields in bootstrap; embedding is sugar |
| Operator overloading | DEC-096 | Operators work on built-in types only |
| GPU features | DEC-098–104 | Not relevant for compiler |
| String interpolation (complex) | — | Simple `{expr}` only; no format specifiers |

### Subset 0 — Feature Count

| Category | Features | Count |
|---|---|---|
| Types | Primitives + string + bool + byte + void | 12 |
| Declarations | const, var, fn, struct, enum, pub | 6 |
| Control flow | if/else, match, for (3 forms), break, continue, return | 8 |
| Error handling | `??`, `or`, `Result<T,E>`, `Option<T>` | 4 |
| Memory | Arena, defer | 2 |
| Collections | `List<T>`, `Map<K,V>` (built-in) | 2 |
| Operators | ~20 operators | 20 |
| References | `&T`, `&mut T` | 2 |
| Modules | use, pub | 2 |
| Strings | Normal + raw + simple interpolation | 3 |
| **Total** | | **~61 features** |

This is roughly comparable to the feature count of early Go (pre-generics) or
Lua — well within a single-developer implementation scope.

---

## LLVM IR Emission Strategy (velac0)

velac0 emits LLVM IR as **text strings**, not via the LLVM C API.

### Why Text IR

1. **Zero dependency on LLVM Go bindings** — no cgo, no build complexity
2. **Debuggable** — `cat output.ll` shows exactly what was emitted
3. **Portable** — `.ll` files work with any matching LLVM version
4. **Sufficient for bootstrap** — performance of IR emission is not the bottleneck

### Compilation Flow

```bash
# velac0 emits .ll files
velac0 main.vl -o main.ll

# LLVM tools compile and link
llc -filetype=obj main.ll -o main.o
clang main.o runtime.o -o main          # or: ld with libc
```

### Key LLVM IR Mappings for Subset 0

#### Functions

```llvm
define i32 @add(i32 %a, i32 %b) {
entry:
    %result = add i32 %a, %b
    ret i32 %result
}
```

#### Structs

```llvm
; struct Token { kind: i32, line: u32, col: u32 }
%Token = type { i32, i32, i32 }

; Access token.line
%line_ptr = getelementptr %Token, ptr %token, i32 0, i32 1
%line = load i32, ptr %line_ptr
```

#### Enums (Tagged Unions)

```llvm
; enum Option<i32> { Some(i32), None }
; Tag: i8 (0 = Some, 1 = None), Payload: largest variant
%Option_i32 = type { i8, i32 }

; match on tag
%tag = extractvalue %Option_i32 %val, 0
switch i8 %tag, label %unreachable [
    i8 0, label %some_case
    i8 1, label %none_case
]
```

#### Strings

```llvm
; String as {ptr, len} fat pointer
%String = type { ptr, i64 }

; String literal
@.str.0 = private unnamed_addr constant [6 x i8] c"hello\00"
```

#### Arena Allocation

```llvm
; Bump-pointer arena: struct { base: ptr, offset: i64, capacity: i64 }
%Arena = type { ptr, i64, i64 }

; arena.alloc(size) → bump offset, return pointer
define ptr @arena_alloc(ptr %arena, i64 %size) {
entry:
    %offset_ptr = getelementptr %Arena, ptr %arena, i32 0, i32 1
    %offset = load i64, ptr %offset_ptr
    %base = load ptr, ptr %arena
    %result = getelementptr i8, ptr %base, i64 %offset
    %new_offset = add i64 %offset, %size
    store i64 %new_offset, ptr %offset_ptr
    ret ptr %result
}
```

#### Error Propagation (`??`)

```
const file = open(path)??
```

Desugars to:

```llvm
%result = call %Result_File_Err @open(%path)
%tag = extractvalue %Result_File_Err %result, 0
%is_err = icmp eq i8 %tag, 1           ; 1 = Err
br i1 %is_err, label %propagate, label %ok

propagate:
    %err = extractvalue %Result_File_Err %result, 1
    ; re-wrap in caller's Result type and return
    ret %Result_AST_Err { i8 1, ... %err }

ok:
    %file = extractvalue %Result_File_Err %result, 1
    ; continue with %file
```

---

## stdlib0 — Bootstrap Standard Library

A minimal set of types and functions needed to write a compiler.
Implemented as a mix of Vela source (compiled by velac0) and
pre-compiled LLVM IR fragments for OS interface.

### Module Inventory

| Module | Provides | Implementation |
|---|---|---|
| `std.mem` | `Arena`, `arena_alloc`, `arena_destroy` | LLVM IR (calls mmap/munmap or malloc/free) |
| `std.string` | String type, `len`, `slice`, `concat`, `eq`, `contains`, `starts_with`, `index_of` | Vela + LLVM IR intrinsics |
| `std.fmt` | `format`, string interpolation support, `int_to_string`, `char_to_string` | Vela |
| `std.fs` | `read_file`, `create_file`, `write` | LLVM IR (wraps libc read/write/open/close) |
| `std.io` | `stdout`, `stderr`, `println` | LLVM IR (wraps libc write to fd 1/2) |
| `std.os` | `args`, `exit`, `env_get` | LLVM IR (wraps libc) |
| `std.collections` | `List<T>`, `Map<K,V>` | Compiler built-in (monomorphized per use) |
| `std.math` | `min`, `max`, `abs` | Vela (pure functions) |
| `std.bytes` | Byte buffer operations, UTF-8 decode | Vela + LLVM IR |

### Platform Abstraction

stdlib0 has a **platform layer** — a thin set of LLVM IR files per target:

```
stdlib0/
├── core/                    # Pure Vela (platform-independent)
│   ├── string.vl
│   ├── fmt.vl
│   └── math.vl
├── platform/
│   ├── linux_amd64.ll       # Linux x86-64 syscall wrappers
│   ├── linux_arm64.ll       # Linux ARM64 syscall wrappers
│   ├── darwin_amd64.ll      # macOS x86-64 (libSystem)
│   └── darwin_arm64.ll      # macOS ARM64 (libSystem)
└── runtime/
    ├── arena.ll             # Arena allocator implementation
    ├── panic.ll             # Panic handler (print + abort)
    └── entry.ll             # _start / _main entry point glue
```

---

## Stage 1 — Self-Hosting Compiler (velac1)

### Goal

A compiler written in **Vela Subset 0** (compiled by velac0) that supports
**Vela Subset 1** — a larger feature set sufficient to write the production compiler.

### What Subset 1 Adds Over Subset 0

| Feature | DEC | Rationale |
|---|---|---|
| User-defined generics | DEC-009 | Needed for generic data structures in production compiler |
| Multi-line strings | DEC-041 | Useful for LLVM IR template strings |
| `errdefer` | DEC-019 | Proper cleanup on error paths |
| Closures (non-escaping) | DEC-017 | Iterator callbacks, visitor pattern |
| Struct embedding | DEC-094 | Reduces boilerplate in AST node types |
| Struct field defaults | DEC-016 | Cleaner construction of config/option structs |
| Spread operator | DEC-016 | Struct update syntax |
| Effect annotations | DEC-011 | Begin enforcing effect discipline |
| Multi-line comments | DEC-041 | Developer convenience |
| Operator overloading | DEC-096 | String concatenation via `+`, comparisons for custom types |
| Unused result error | DEC-035 | Enforce error handling discipline |
| Test blocks | DEC-006 | Inline tests for compiler modules |
| Wrapping/checked/saturating arithmetic | DEC-029 | Hash functions, bit manipulation |

### What Subset 1 Still Excludes

| Feature | Reason |
|---|---|
| Async / await / taskgroups | Production compiler is still synchronous; parallelism via OS processes if needed |
| Trust tiers / unsafe | Enforced from Stage 2 |
| Annotations system | Still not needed for compiler logic |
| Contracts / range types | Stage 2 feature |
| Safety profiles | Stage 2 feature |
| GPU features | Not compiler-relevant |
| Bare-metal / MMIO | Not compiler-relevant |
| UEFI features | Not compiler-relevant |

---

## Stage 2 — Production Compiler (velac)

Written in Vela Subset 1, compiled by velac1. Supports the **full Vela language**.

### Key Additions

- Full type system with all generics, trait bounds, constraints
- Effect annotation enforcement
- Trust tier system
- Contracts, range types, safety profiles
- Incremental compilation
- LLVM C API integration (via Vela FFI) for faster IR generation
- LSP server for IDE integration
- Built-in formatter (`vela fmt`)
- Full test framework with fuzzing
- All platform targets (WASM, bare-metal, GPU)

### Architecture Upgrade from velac1

| Component | velac1 | velac |
|---|---|---|
| IR emission | LLVM IR text | LLVM C API via FFI |
| Compilation | Whole-program | Incremental (module-level) |
| Error messages | Basic source spans | Rich diagnostics with suggestions |
| Optimization | Rely on LLVM `-O2` | Custom Vela passes + LLVM `-O2` |
| Concurrency | Single-threaded | Parallel compilation of independent modules |
| Caching | None | Content-addressed artifact cache |
| Source layout | 8 flat files | Subdirectory per phase (DEC-126) |

### Source Tree Structure (DEC-126)

Stage 2 adopts a **shallow subdirectory layout** optimized for LLM/agent workflows.
Each compiler phase gets its own directory; files within are split by AST node category
(declarations, statements, expressions). Target: **200–500 LOC per file**, hard limit 800.

```
stage2/src/
├── main.vl                     # CLI driver (~150 LOC)
├── diagnostic/                 # Error/warning reporting, source spans
├── token/                      # Token types, keyword table
├── lexer/                      # Scanner: core loop, strings, numbers
│   ├── lexer.vl
│   ├── string.vl
│   └── number.vl
├── ast/                        # AST node definitions
│   ├── decl.vl                 # fn, struct, enum, trait, impl, test
│   ├── stmt.vl                 # var, const, assign, for, defer, return
│   ├── expr.vl                 # binary, unary, call, field, index, literal
│   └── type_expr.vl            # named, generic, ref, slice, array, fn types
├── parser/                     # Recursive descent parser
│   ├── parser.vl               # Entry point, error recovery, utilities
│   ├── decl.vl                 # Parse declarations
│   ├── stmt.vl                 # Parse statements
│   ├── expr.vl                 # Parse expressions (precedence climbing)
│   ├── type_expr.vl            # Parse type expressions
│   └── pattern.vl              # Parse match patterns
├── types/                      # Internal type representation
│   ├── types.vl
│   ├── display.vl
│   └── builtin.vl
├── checker/                    # Type checker
│   ├── checker.vl              # Entry point, scope management
│   ├── decl.vl                 # Type-check declarations
│   ├── stmt.vl                 # Type-check statements
│   ├── expr.vl                 # Type-check expressions
│   ├── resolve.vl              # Name resolution, symbol tables
│   └── generics.vl             # Monomorphization, trait resolution
├── codegen/                    # LLVM IR emission
│   ├── codegen.vl              # Entry point, module emission
│   ├── decl.vl                 # Emit functions, structs, enums, vtables
│   ├── stmt.vl                 # Emit statements
│   ├── expr.vl                 # Emit expressions
│   └── intrinsics.vl           # Built-in functions, runtime helpers
├── mir/                        # Mid-level IR (stage2 addition)
│   ├── mir.vl
│   ├── builder.vl
│   └── analysis.vl
├── optimize/                   # Vela-level optimization passes
├── driver/                     # Incremental compilation, caching, parallelism
└── lsp/                        # Language Server Protocol implementation
```

**Rationale:** Agents navigate by file name, read files in single calls, and edit with
string-matching tools. Files over ~500 LOC require multiple reads and create edit ambiguity.
The `decl.vl/stmt.vl/expr.vl` split is consistent across parser/checker/codegen, so an
agent working on any feature knows exactly which 3–4 files to touch.

See [DEC-126](../docs/DEC/31.md) for full rationale, alternatives considered, and migration path.

---

## Implementation Milestones

### M0: Lexer (velac0)

**Input**: Vela source string
**Output**: `List<Token>`

Tokens to support:
```
Keywords:     fn, const, var, struct, enum, pub, return, if, else,
              match, for, in, break, continue, defer, use, and, or,
              not, true, false, undefined, mut

Symbols:      ( ) { } [ ] , . : = == != < > <= >= + - * / %
              & | ^ ~ << >> += -= *= /= ?? .. ..= ->

Literals:     integers (decimal, hex 0x, binary 0b)
              floats (with .)
              strings ("...", r"...")
              identifiers

Whitespace:   newlines are significant (statement terminators)
              other whitespace is ignored

Comments:     // to end of line
```

**Estimated effort**: 1–2 weeks

### M1: Parser (velac0)

**Input**: `List<Token>`
**Output**: `AST` (tree of typed nodes)

Recursive descent parser. No ambiguity in Vela's grammar means
no need for backtracking or precedence climbing beyond expressions.

AST node types:
```
Module          — top-level container
FnDecl          — function declaration
StructDecl      — struct with fields and methods
EnumDecl        — enum with variants
ConstDecl       — const binding
VarDecl         — var binding
UseDecl         — import statement

Block           — list of statements
IfExpr          — if/else (expression or statement)
MatchExpr       — match with arms
ForStmt         — for loops (all three forms)
ReturnStmt      — return expression
DeferStmt       — defer statement
AssignStmt      — variable assignment
ExprStmt        — expression as statement

BinaryExpr      — a + b, a == b, etc.
UnaryExpr       — -x, not x, &x, &mut x
CallExpr        — f(args)
FieldExpr       — x.field
IndexExpr       — x[i]
SliceExpr       — x[a..b]
PropagateExpr   — x??
FallbackExpr    — x ?? default, x or default
LiteralExpr     — integers, floats, strings, bools
IdentExpr       — variable reference
StructLiteral   — Type{ field: value }
ArrayLiteral    — [a, b, c]
```

**Estimated effort**: 2–3 weeks

### M2: Type Checker (velac0)

**Input**: Untyped `AST`
**Output**: Typed `AST` with resolved symbols

Key responsibilities:
- Resolve all identifiers to their declarations
- Infer types for `const`/`var` without explicit annotations
- Check that all types match at assignment, call, return sites
- Verify `match` exhaustiveness
- Monomorphize `List<T>`, `Map<K,V>`, `Option<T>`, `Result<T,E>` at use sites
- Verify struct field access and method resolution
- Check that `??` is used on `Result` types, `or` on `Option` types

**Estimated effort**: 3–4 weeks

### M3: LLVM IR Codegen (velac0)

**Input**: Typed `AST`
**Output**: `.ll` text files

Key mappings (see LLVM IR section above):
- Functions → LLVM `define`
- Structs → LLVM `type` + `getelementptr`
- Enums → Tagged unions + `switch`
- `??` → Branch + phi / early return
- Arena → Bump allocator calls
- Bounds checks → Compare + conditional branch to panic

**Estimated effort**: 3–4 weeks

### M4: stdlib0 + Runtime

Implement the minimal standard library and runtime support:
- Arena allocator (`.ll` file, ~100 lines)
- Panic handler (print message + abort)
- File I/O wrappers (open, read, write, close)
- Console I/O (stdout, stderr)
- String operations (in Vela, compiled by velac0)
- Entry point glue (`_start` → `main`)

**Estimated effort**: 2–3 weeks

### M5: Integration + First Compile

- Write a trivial Vela program and compile it end-to-end
- Debug the full pipeline: `.vl` → velac0 → `.ll` → llc → `.o` → binary
- Validate correct execution
- Create test suite for Subset 0 features

**Estimated effort**: 1–2 weeks

### M6: Write velac1 in Vela

- Implement the Stage 1 compiler using Subset 0
- This is a rewrite of velac0's logic in Vela
- Add Subset 1 features to the compiler
- Compile velac1 using velac0
- Validate: velac1 can compile itself (self-hosting check)

**Estimated effort**: 6–10 weeks

### Total Estimated Timeline

| Milestone | Duration | Cumulative |
|---|---|---|
| M0: Lexer | 1–2 weeks | 1–2 weeks |
| M1: Parser | 2–3 weeks | 3–5 weeks |
| M2: Type Checker | 3–4 weeks | 6–9 weeks |
| M3: Codegen | 3–4 weeks | 9–13 weeks |
| M4: stdlib0 | 2–3 weeks | 11–16 weeks |
| M5: Integration | 1–2 weeks | 12–18 weeks |
| M6: velac1 | 6–10 weeks | 18–28 weeks |

**Stage 0 complete: ~3–4.5 months**
**Stage 1 complete: ~4.5–7 months**

---

## Risks and Mitigations

| Risk | Impact | Mitigation |
|---|---|---|
| LLVM IR text format limits | Can't use some LLVM features via text | Only need basic features for bootstrap; switch to C API in Stage 2 |
| Subset 0 too small to write velac1 | Blocked at M6 | Iteratively expand Subset 0 as needed during M6; keep velac0 as simple as possible |
| Subset 0 too large for velac0 | velac0 takes too long to build | Start with M0–M3 on an even smaller subset; expand only when compiler writing demands it |
| Go LLVM IR emission bugs | Incorrect codegen hard to debug | Extensive test suite at M5; compare output against hand-written `.ll` files; use `lli` interpreter for validation |
| Type checker complexity | Monomorphization of built-in generics is tricky | Limit to 4 generic types; velac0 can use template expansion (go generate) |
| Platform differences | macOS vs Linux syscalls differ | stdlib0 platform layer isolates this; test on both early |

---

## Open Questions

1. **Should velac0 support string interpolation?** It's convenient for IR emission
   but adds parsing complexity. Alternative: `fmt.format("...", args...)` function.
   → **Decision: Yes, simple `{expr}` only.** The implementation cost is modest and
   it dramatically improves readability of IR emission code.

2. **Should `List<T>` and `Map<K,V>` be compiler built-ins or library code?**
   → **Decision: Compiler built-ins in Subset 0.** velac0 monomorphizes them at
   each use site. In Subset 1, they become generic library types.

3. **Should velac0 use LLVM's `lli` interpreter for testing?**
   → **Yes.** Running `lli output.ll` avoids the llc+ld step during development
   and gives faster feedback.

4. **What LLVM version to target?**
   → **LLVM 17+** (LTS). Text IR format is stable across minor versions. velac0
   should emit IR compatible with LLVM 17–19.

5. **Should velac0 do any optimization?**
   → **No.** Emit straightforward IR and let LLVM's optimization passes handle it.
   velac0 should be simple and correct, not clever.

---

## Debugging the Bootstrap Compilers

### Test Suite

The test suite lives in `bootstrap/tests/` with 25 test files and a bash runner:

```bash
cd bootstrap/tests
export PATH="/opt/homebrew/opt/llvm/bin:$PATH"
./run_tests.sh
```

- **stage0/** (t001–t015): Core language features — arithmetic, booleans, strings, control flow, functions, recursion
- **stage1/** (t101–t110): Extended features — string concat, interpolation, complex algorithms, bitwise ops

Each test uses `// EXPECT: <line>` comments to define expected stdout. The runner compiles, links with runtime objects, runs the binary, and diffs output.

### Two-Stage Build Verification

**Critical**: Always test with a two-stage build after codegen changes. The self-hosted binary can crash on inputs the stage0-built binary handles fine.

```bash
export PATH="/opt/homebrew/opt/llvm/bin:$PATH"
cd bootstrap/stage1

# Stage 1: velac0 → velac1 (compiled by Go bootstrap)
bash build.sh

# Stage 2: velac1 → velac1 (self-hosted — compiled by stage 1 output)
VELA_BOOTSTRAP_STAGE=stage1 VELA_STAGE1_FREEZE_CODEGEN=0 bash build.sh

# Run tests with the self-hosted binary
cd ../tests && ./run_tests.sh
```

**Why this matters**: velac0 emits `ptr`-typed LLVM IR; velac1 emits `i64`-typed IR with explicit casts. LLVM compiles these to different binary layouts. Runtime code that reads beyond allocation boundaries (e.g., probing whether a pointer is a C string or boxed object) may work in one layout and crash in another.

### Crash Diagnosis with lldb

```bash
cd bootstrap/stage1 && lldb -b -Q \
  -o 'run path/to/test.vl' \
  -o 'register read x0 x1 pc lr' \
  -o 'thread backtrace all' \
  -- ./velac1 </dev/null | cat
```

- `</dev/null` prevents stdin blocking
- `| cat` disables lldb's pager
- velac1 has no debug symbols, so backtraces may show only 1 frame

### Bisecting Self-Host Regressions

When velac1B (self-hosted) crashes but velac1A (stage0-compiled) works:

1. **Save both**: `cp velac1 tmp/velac1A` before the self-host build
2. **Minimal reproducer**: Strip the failing test to the smallest crashing input
3. **Compare IR**: Both compilers process the same source → diff the output
4. **Capture partial output**: `velac1B test.vl > partial.ll 2>/dev/null` — the last lines show where codegen stopped before the crash
5. **Decode crash addresses**: Large hex values in `strlen` crashes often mean an integer is being used as a pointer (type confusion)

### Known Pitfalls

| Issue | Description |
|-------|-------------|
| Empty string `""` | `__vela_raw_cstr` probes first byte; null byte must be treated as valid empty C string, not a boxed object indicator |
| `print_i64` has no newline | `print_i64(42)` outputs `42` with no trailing `\n`; test EXPECT lines must account for this |
| `{` in string literals | Triggers interpolation parsing; use string concat or raw strings to include literal braces |
| Expression interpolation in velac0 | `"{a + b}"` doesn't evaluate expressions — use a temp variable |
| Variable shadowing | velac1 alloca's at function level; inner-scope redeclaration causes LLVM "does not dominate" errors |
