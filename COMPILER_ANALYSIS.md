# Vela Compiler Bootstrap Implementation Analysis

## Executive Summary

The Vela project implements a **three-stage compiler bootstrap** strategy:
- **Stage 0**: Go bootstrap compiler (velac0) compiling Vela Subset 0 → LLVM IR
- **Stage 1**: Self-hosting compiler (velac1) written in Vela Subset 0, compiling Vela Subset 1 → LLVM IR
- **Stage 2**: Production compiler (velac) written in Vela Subset 1, compiling full Vela

Current status: **Stage 0 and Stage 1 are implemented**. Stage 2 is planned.

---

# STAGE 0 — Go Bootstrap Compiler (velac0)

## Location
```
/Users/mouse/RPM/vela/bootstrap/stage0/
```

## Architecture Overview

```
Vela Subset 0 Source (.vl)
    │
    ▼
┌──────────────────────────────────────────────────────────┐
│ LEXER (lexer.go, scan.go)                                │
│ • Tokenizes Vela source code                             │
│ • Tracks line/column positions                           │
│ • Handles string literals, comments, keywords            │
└──────────────────────────────────────────────────────────┘
    │
    ▼
┌──────────────────────────────────────────────────────────┐
│ PARSER (parser.go, decl.go, stmt.go, expr.go, type_expr.go)│
│ • Recursive descent parser                               │
│ • Parses declarations, statements, expressions           │
│ • Builds Abstract Syntax Tree (AST)                      │
└──────────────────────────────────────────────────────────┘
    │
    ▼
┌──────────────────────────────────────────────────────────┐
│ TYPE CHECKER (types.go, checker.go)                      │
│ • Single-pass type checking                              │
│ • Symbol table management                                │
│ • Type inference and validation                          │
└──────────────────────────────────────────────────────────┘
    │
    ▼
┌──────────────────────────────────────────────────────────┐
│ CODE GENERATOR (codegen.go, collect.go, decl.go,         │
│                 expr.go, expr_compound.go, stmt.go, util.go)│
│ • Emits LLVM IR as plain text                            │
│ • Handles function declarations, statements, expressions │
│ • Manages register allocation and scope                  │
└──────────────────────────────────────────────────────────┘
    │
    ▼
LLVM IR text (.ll file)
    │
    ▼
    [system llc + clang/ld]
    │
    ▼
Native binary
```

## File Structure

```
stage0/
├── cmd/
│   ├── velac0/main.go          # CLI entry point, ~93 lines
│   └── parsetest/main.go        # Parser testing utility
├── lexer/
│   ├── lexer.go                 # Lexer implementation, ~434 lines
│   ├── scan.go                  # Token scanning utilities, ~212 lines
│   └── lexer_test.go            # Lexer tests, ~439 lines
├── token/
│   └── token.go                 # Token types + keyword table, ~301 lines
├── parser/
│   ├── parser.go                # Parser base, ~143 lines
│   ├── decl.go                  # Declaration parsing, ~515 lines
│   ├── stmt.go                  # Statement parsing, ~172 lines
│   ├── expr.go                  # Expression parsing, ~501 lines
│   ├── type_expr.go             # Type expression parsing, ~88 lines
│   └── parser_test.go           # Parser tests, ~846 lines
├── ast/
│   ├── ast.go                   # AST interfaces, ~... lines
│   ├── expr.go                  # Expression AST nodes
│   └── stmt_decl.go             # Statement & declaration AST nodes
├── types/
│   ├── types.go                 # Type definitions, ~121 lines
│   ├── checker.go               # Type checker implementation, ~620 lines
│   └── types_test.go            # Type checker tests, ~93 lines
├── codegen/
│   ├── codegen.go               # Main emitter + structure, ~... lines
│   ├── collect.go               # Pre-collection phase, ~388 lines
│   ├── decl.go                  # Declaration codegen, ~234 lines
│   ├── expr.go                  # Expression codegen, ~551 lines
│   ├── expr_compound.go         # Complex expressions, ~735 lines
│   ├── stmt.go                  # Statement codegen, ~500 lines
│   ├── util.go                  # Utilities, ~643 lines
│   └── codegen_test.go          # Codegen tests
├── testdata/
│   └── hello.vl                 # Simple test program
├── velac0                        # Compiled binary (~3.3 MB)
└── go.mod                        # Go module definition
```

### Total Code Size: **~8,784 lines of Go**

## Compiler Phases Implemented

### 1. Lexer (lexer.go + scan.go)
- **Tokenizes** Vela Subset 0 source code
- **Tracks** file position (line, column, offset)
- **Handles**:
  - Keywords: `fn`, `const`, `var`, `struct`, `enum`, `pub`, `return`, `if`, `else`, `match`, `for`, `in`, `break`, `continue`, `defer`, `use`, `and`, `or`, `not`, `true`, `false`, `undefined`, `mut`, `impl`
  - Operators: arithmetic, comparison, bitwise, assignment, compound assignment
  - Literals: integers (dec, hex, octal, binary), floats, strings (single & raw)
  - Delimiters: parentheses, braces, brackets, dots, arrows

### 2. Parser (parser.go + decl.go + stmt.go + expr.go + type_expr.go)
- **Recursive descent parser** for Vela Subset 0
- **Parses**:
  - **Declarations**: function definitions, structs, enums, impl blocks
  - **Statements**: if/else, match, for loops (range-based and while), break, continue, defer, return
  - **Expressions**: identifiers, literals, binary/unary ops, function calls, field access, indexing, slicing, propagation operator (?), fallback operator (??)
  - **Type expressions**: named types, generics, references (&, &mut), slices, arrays, function types
- **Error recovery** with error collection (no early exit)
- **Test coverage**: ~846 lines of parser tests

### 3. Type Checker (types.go + checker.go)
- **Single-pass type checking** with symbol table scoping
- **Type system**:
  - Primitives: `i8`, `i16`, `i32`, `i64`, `u8`, `u16`, `u32`, `u64`, `f64`, `bool`, `string`, `byte`, `void`
  - Composite: structs, enums, arrays, slices, references, function types
  - Generics: placeholder support (basic)
- **Features**:
  - Symbol table with scope hierarchy (block, function, global)
  - Type inference for function returns
  - Mutability checking (var vs const)
  - Cross-module type information via TSV file (`--func-types`)
- **Test coverage**: ~93 lines of type checker tests

### 4. Code Generator (codegen/* files, 4,000+ lines)
- **Emits LLVM IR as plain text** (not using LLVM C++ bindings)
- **Phases**:
  1. **Collection** (collect.go): Pre-scan declarations to build symbol table
  2. **Declaration emission** (decl.go): Functions, structs, enums
  3. **Expression emission** (expr.go, expr_compound.go): Binary/unary ops, calls, field/index access, complex structures
  4. **Statement emission** (stmt.go): Control flow, assignments, returns
  5. **Utilities** (util.go): Register allocation, type inference, scope management

- **Key capabilities**:
  - Register allocation with automatic naming (`%t0`, `%t1`, ...)
  - String constant deduplication via global `@.str.*` identifiers
  - String interpolation compilation (`{expr}` → `sprintf`)
  - Struct layout calculation with GEP (Get Element Pointer)
  - Enum variant tag dispatch (discriminant-based)
  - Cross-module function call resolution
  - UFCS (Uniform Function Call Syntax) support for methods
  - List/Map type handling with special operators
  - Break/continue label stacks for nested loops
  - Memory management (arena allocation via stdlib0 runtime)

## Vela Subset 0 — Supported Features

### Types
- **Primitives**: integers (i8, i16, i32, i64, u8, u16, u32, u64), floats (f64), bool, string, byte, void
- **Aggregates**: structs with fields, enums with variants
- **Collections**: slices `[T]`, arrays `[N]T`, lists (stdlib)
- **Pointers**: references `&T`, mutable references `&mut T`
- **Functions**: first-class, closures (non-escaping), UFCS methods

### Statements
- Variable binding: `const x: T = expr` and `var x: T = expr`
- Assignment: `x = expr`, compound assignment (`+=`, `-=`, `*=`, etc.)
- Control flow: `if/else`, `match` (pattern matching with guards), `for` (range & while), `break`, `continue`
- Function calls and expressions
- `defer` blocks (cleanup on scope exit)
- `return` with optional value

### Expressions
- **Literals**: integers (0x, 0o, 0b prefixes), floats, strings (with `{var}` interpolation), booleans
- **Operators**: 
  - Arithmetic: `+`, `-`, `*`, `/`, `%`
  - Comparison: `==`, `!=`, `<`, `>`, `<=`, `>=`
  - Logical: `and`, `or`, `not`
  - Bitwise: `&`, `|`, `^`, `~`, `<<`, `>>`
  - Assignment: `=`, `+=`, `-=`, `*=`, `/=`, `%=`, `&=`, `|=`, `^=`, `<<=`, `>>=`
- **Field access**: `struct.field` → struct getter calls
- **Indexing**: `array[i]` → array element access
- **Slicing**: `slice[low:high]` → slice extraction
- **Function calls**: positional and type arguments
- **Propagation**: `expr?` → optional chaining
- **Fallback**: `expr ?? default` → null coalescing
- **Method calls** (via UFCS): `value.method(args)` → `Module.method(value, args)`

### Declarations
- **Functions**: `fn name(param: Type, ...) RetType { ... }`
  - Generic parameters: `fn map<T, U>(...)` (basic)
  - Receivers: `fn (s: &Struct) method(args) RetType`
  - Pub visibility: `pub fn ...`
- **Structs**: `struct Name { field: Type, ... }` with public fields
- **Enums**: `enum Name { Variant(Type, ...), ... }` with payloads
- **Impl blocks**: `impl TraitName for StructName { ... }` (basic)
- **Use statements**: `use module { Symbol }`

### Standard Library Linkage
- External function declarations: `fn __libc_*(...) Type`
- Calls to stdlib0 runtime functions
- String/IO operations via stdlib0
- Arena-based memory management via `__vela_page_alloc`

## Key Implementation Details

### String Handling
- Strings are `{ptr: &u8, len: u64}` fat pointers
- String literals create global LLVM constants
- Interpolation via `sprintf`-like string concatenation
- Deduplication: identical string values reuse globals

### Memory Model
- **Structs**: Laid out sequentially in memory (tight packing)
- **Slices**: Fat pointers `{ptr: *T, len: u64}`
- **References**: Pointers to stack/heap values
- **Arena allocation**: Via stdlib0 `__vela_page_alloc` + bump allocator

### Method Resolution
- **UFCS mapping**: `receiver.method(args)` → `Module.method(receiver, args)`
- **Cross-module lookup**: Via pre-loaded TSV file of function signatures
- **Receiver handling**: Implicit first parameter in function encoding

### LLVM IR Emission Strategy
- **No LLVM C++ bindings** — all IR is generated as text
- **Targets LLVM 17+**
- **Global structure** (no full module IR construction):
  - Global type definitions
  - Function declarations (with cross-module hints)
  - String constants
  - Function implementations (per function)
- **Line-by-line emission** to buffer, then written to `.ll` file

## Target Support

### Architectures (via LLVM)
- **x86-64** (Intel 64-bit)
- **ARM64** (Apple Silicon, Linux ARM64)
- **Others**: Any LLVM-supported target (via `--target=triple`)

### Operating Systems
- **macOS** (Mach-O binary format, libc-linked)
- **Linux** (ELF binary format, libc-linked, glibc/musl)
- **Others**: Via LLVM target triple configuration

### Build Requirements
- **Go 1.21+** (for velac0 itself)
- **LLVM 17+** (for `llc` IR→object, `clang`/`ld` linking)
- **C toolchain** (clang, ld, or system C compiler)

## Entry Point (cmd/velac0/main.go)

```go
func main() {
    emit := flag.String("emit", "llvm-ir", "Output format: llvm-ir, ast")
    output := flag.String("o", "", "Output file (default: stdout)")
    funcTypesFile := flag.String("func-types", "", "TSV of funcName\\treturnType")
    flag.Parse()
    
    // 1. Parse all input files and merge declarations
    for filename := range flag.Args() {
        p := parser.New(source, filename)
        file, errs := p.ParseFile(filename)
        merged.Decls = append(merged.Decls, file.Decls...)
    }
    
    // 2. Type check
    checker := types.NewChecker()
    tyErrs := checker.Check(merged)
    
    // 3. Emit LLVM IR (or AST for debugging)
    emitter := codegen.New(checker)
    if funcTypesFile != "" {
        emitter.PreloadFuncTypes(funcTypesFile)
    }
    out := emitter.EmitFile(merged)
    
    // 4. Write output
    if output != "" {
        os.WriteFile(*output, []byte(out), 0644)
    } else {
        fmt.Print(out)
    }
}
```

## Test Coverage

### Test Files
- `lexer/lexer_test.go`: ~439 lines (lexer unit tests)
- `parser/parser_test.go`: ~846 lines (parser unit tests)
- `types/types_test.go`: ~93 lines (type checker unit tests)
- `codegen/codegen_test.go`: Codegen tests

### Test Programs (stage0)
```
tests/stage0/
├── t001_int_arith.vl           # Arithmetic operators
├── t002_bool_ops.vl            # Boolean logic
├── t003_string_lit.vl          # String literals
├── t004_variables.vl           # Variable binding
├── t005_if_else.vl             # If/else control flow
├── t006_for_range.vl           # For-in loops
├── t007_for_while.vl           # While loops
├── t008_functions.vl           # Function definitions & calls
├── t009_comparison.vl          # Comparison operators
├── t010_string_interp.vl       # String interpolation
├── t011_nested_calls.vl        # Nested function calls
├── t012_compound_assign.vl     # Compound assignment (+=, etc.)
├── t013_early_return.vl        # Early returns from functions
├── t014_recursion.vl           # Recursive functions
└── t015_unary_ops.vl           # Unary operators (-, !, ~, ++)
```

### Example: t001_int_arith.vl
```vela
fn println(s: string) void
fn print_i64(v: i64) void

fn main() void {
    println("=== t001_int_arith ===")
    const a: i64 = 11
    const b: i64 = 4
    print_i64(a + b)
    println(" add: 15")
    // ... more tests ...
}
```

---

# STAGE 1 — Self-Hosting Compiler (velac1)

## Location
```
/Users/mouse/RPM/vela/bootstrap/stage1/
```

## Overview

velac1 is the **self-hosting** stage of the bootstrap. It is:
- **Written in**: Vela Subset 0 (compiled by velac0)
- **Compiles**: Vela Subset 1 → LLVM IR text
- **Purpose**: Compile velac2 (the production compiler in full Vela)

The compiler architecture mirrors stage0 but runs **much faster** (not bottlenecked by Go GC).

## Architecture

```
Vela Subset 1 Source (.vl)
    │
    ▼
┌────────────────────────────────────────────────────────┐
│ LEXER (src/lexer/lexer.vl, string.vl)                  │
│ • Subset 1: multiline strings """, multiline comments  │
│ • Subset 0: all token types                            │
│ • Wrapping/saturating arithmetic operators             │
└────────────────────────────────────────────────────────┘
    │
    ▼
┌────────────────────────────────────────────────────────┐
│ PARSER (src/parser/*.vl)                               │
│ • Recursive descent for Subset 1 constructs            │
│ • Generics, traits, test blocks, struct embedding      │
│ • Spread operator, field defaults                      │
└────────────────────────────────────────────────────────┘
    │
    ▼
┌────────────────────────────────────────────────────────┐
│ TYPE CHECKER (src/checker/*.vl) — OPTIONAL IN BOOTSTRAP│
│ • Two-pass type checking with generics + traits        │
│ • Effect annotations, trait bounds checking            │
│ • Currently: skipped in bootstrap mode (todo)          │
└────────────────────────────────────────────────────────┘
    │
    ▼
┌────────────────────────────────────────────────────────┐
│ CODE GENERATOR (src/codegen/*.vl)                      │
│ • Emits LLVM IR (same as stage0 architecture)          │
│ • Handles Subset 1 features (generics, traits)         │
│ • Produces .ll files                                   │
└────────────────────────────────────────────────────────┘
    │
    ▼
LLVM IR text (.ll file)
    │
    ▼
    [system llc + clang/ld]
    │
    ▼
Native binary
```

## File Structure

```
stage1/
├── README.md                    # Stage 1 documentation
├── build.sh                     # ~500 line build script
├── examples/
│   └── hello.vl                 # Simple example
├── src/                         # Vela Subset 0 source code
│   ├── main.vl                  # CLI driver (~115 lines)
│   ├── main.vl.bak              # Backup
│   ├── token/
│   │   └── token.vl             # Token types (~248 lines)
│   ├── lexer/
│   │   ├── lexer.vl             # Lexer implementation (~656 lines)
│   │   └── string.vl            # String literal parsing (~94 lines)
│   ├── parser/
│   │   ├── parser.vl            # Parser base (~464 lines)
│   │   ├── decl.vl              # Declaration parsing (~482 lines)
│   │   ├── stmt.vl              # Statement parsing (~269 lines)
│   │   ├── expr.vl              # Expression parsing (~648 lines)
│   │   └── type_expr.vl         # Type expression parsing (~101 lines)
│   ├── ast/
│   │   └── ast.vl               # AST node definitions (~450 lines)
│   ├── types/
│   │   └── types.vl             # Type system (~260 lines)
│   ├── checker/
│   │   ├── checker.vl           # Type checker (~344 lines)
│   │   ├── decl.vl              # Declaration checking (~106 lines)
│   │   ├── expr.vl              # Expression checking (~271 lines)
│   │   └── stmt.vl              # Statement checking (~159 lines)
│   └── codegen/
│       ├── codegen.vl           # Emitter base (~1,632 lines)
│       ├── decl.vl              # Declaration codegen (~178 lines)
│       ├── expr.vl              # Expression codegen (~1,409 lines)
│       └── stmt.vl              # Statement codegen (~547 lines)
├── stdlib0/                     # Minimal standard library
│   ├── STDLIB0.md               # Stdlib design document
│   ├── runtime/                 # Runtime startup, platform glue
│   ├── mem/                     # Memory allocation
│   ├── string/                  # String utilities
│   ├── collections/             # List, Map
│   ├── hash/                    # Hashing
│   ├── intern/                  # String interning
│   ├── fmt/                     # Formatting
│   ├── io/                      # Console I/O
│   ├── fs/                      # File system
│   ├── os/                      # OS interface
│   ├── path/                    # Path utilities
│   ├── math/                    # Math functions
│   └── ascii/                   # ASCII classification
├── build/                       # Build artifacts (compiled objects, IR)
│   ├── *.o                      # Object files (~100s)
│   ├── *.ll                     # LLVM IR files
│   └── .module_decls.tsv        # Function signature table
├── velac1                        # Final compiled binary (~291 KB)
├── velac1_stage0built           # Alternative builds for testing
├── velac1_stage0built_v2
├── velac1_stage1built
├── velac1_stage0good
├── velac1A_debug
├── velac1A_good
├── scripts/
│   └── gen_func_types.py        # Generate TSV signature table
└── seed_ir/                     # Pre-generated LLVM IR (if used)
```

### Total Source Code Size: **~8,318 lines of Vela**

## Vela Subset 1 — New Features Over Subset 0

| Feature | DEC | Description |
|---|---|---|
| **User-defined generics** | DEC-009 | `fn map<T, U>(list: &[T], f: fn(T) U) List<U>` |
| **Traits** | DEC-009 | `trait Reader { fn read(...) ... }` + `impl Reader for ...` |
| **Multi-line strings** | DEC-041 | `"""..."""` with auto-dedent |
| **Multi-line comments** | DEC-041 | `/* ... */` with nesting |
| **errdefer** | DEC-019 | Deferred cleanup on error paths only |
| **Non-escaping closures** | DEC-017 | `\|x\| x + 1` |
| **Struct embedding** | DEC-094 | `struct Foo { ...Bar, extra: i32 }` |
| **Struct field defaults** | DEC-016 | `struct Config { timeout: u32 = 30 }` |
| **Spread operator** | DEC-016 | `Config{ ...base, timeout: 60 }` |
| **Effect annotations** | DEC-011 | `fn read() io Result<...>` |
| **Operator overloading** | DEC-096 | `impl Add for Vec2 { ... }` |
| **Test blocks** | DEC-006 | `test "name" { assert_eq(...) }` |
| **Wrapping arithmetic** | DEC-029 | `+%`, `-%`, `*%` (wrapping), `+\|`, `-\|`, `*\|` (saturating) |
| **Type aliases** | — | `type NodeId = u32` |

### Subset 1 Token Types (token.vl)
```vela
pub enum TokenKind {
    // Special
    Illegal, EOF, Newline
    
    // Literals
    Ident, IntLit, FloatLit, StringLit, RawStringLit,
    MultiLineStringLit, MultiLineRawStringLit
    
    // Keywords — Subset 0
    KwFn, KwConst, KwVar, KwStruct, KwEnum, KwPub, KwReturn,
    KwIf, KwElse, KwMatch, KwFor, KwIn, KwBreak, KwContinue,
    KwDefer, KwUse, KwAnd, KwOr, KwNot, KwTrue, KwFalse,
    KwUndefined, KwMut, KwImpl
    
    // Keywords — Subset 1 additions
    KwErrdefer, KwTest, KwTrait, KwSelf, KwType, KwWhere
    
    // Delimiters + Operators (as in Subset 0)
    // ...
    
    // Subset 1 operators
    PlusPercent, MinusPercent, StarPercent,  // wrapping
    PlusPipe, MinusPipe, StarPipe             // saturating
}
```

## Main Entry Point (src/main.vl)

velac1's CLI is designed for **low-level bootstrap** (no complex slice/iterator code that velac0 can't compile):

```vela
fn main() void {
    // 1. Read arguments and load input file using libc
    const argc = __vela_get_argc()
    const path_cstr = __vela_get_arg_cstr(1)
    const fd = __libc_open(path_cstr, 0, 0)
    const size = __libc_lseek(fd, 0, 2)
    const buf = __vela_page_alloc(u64(size + 1))
    const bytes_read = __libc_read(fd, buf, u64(size))
    __libc_close(fd)
    const source = string{ ptr: buf, len: u64(bytes_read) }
    
    // 2. Phase 1: Parse
    var parser = Parser.new(source, path)
    var decls = List<Decl>.new()
    parser.parse_file(path, &mut decls)
    
    // 3. Phase 2: Emit LLVM IR (checker skipped in bootstrap)
    var emitter = Emitter.new(false)
    const ir = emitter.emit_file(parser.filename_ref(), &decls)
}
```

## Build System (build.sh)

The 500-line bash build script:

1. **Determines bootstrap compiler**: stage0 (velac0) or stage1 (velac1)
2. **Sets target triple**: Autodetects via `clang -print-target-triple` or accepts `VELA_TARGET_TRIPLE`
3. **Compiles each module** to LLVM IR:
   ```bash
   $BOOTSTRAP_COMPILER src/token.vl -o build/token.ll
   $BOOTSTRAP_COMPILER src/lexer/lexer.vl -o build/lexer.ll
   # ... for each .vl file ...
   ```
4. **Assembles LLVM IR to objects**:
   ```bash
   llc -filetype=obj -relocation-model=pic build/token.ll -o build/token.o
   # ... for each .ll file ...
   ```
5. **Compiles stdlib0 modules** similarly
6. **Links all objects** into final binary:
   ```bash
   clang build/*.o -o velac1 -lc
   ```

### Build Modes
```bash
# Default: use velac0
./build.sh

# Use stage1 (self-hosted)
VELA_BOOTSTRAP_STAGE=stage1 ./build.sh

# Explicit compiler path
VELA_BOOTSTRAP_COMPILER=/path/to/velac1 ./build.sh

# Override target
VELA_TARGET_TRIPLE=aarch64-unknown-linux-gnu ./build.sh
```

## Standard Library (stdlib0)

A minimal, **tier-0** standard library designed for the bootstrap compiler.

### Modules

#### Runtime (`stdlib0/runtime/`)
- `entry.ll`: Process entry point (macOS/Linux glue)
- `runtime.vl`: Runtime initialization, global arena
- `platform.ll`: OS-specific mmap/munmap wrappers
- `panic.ll`: Panic handler (print message + abort)
- `intrinsics.ll`: Compiler intrinsics (LLVM IR)
- `libc.vl`: libc extern declarations
- Various shim files for enums, option/result, string ops

#### Memory (`stdlib0/mem/`)
- `arena.vl`: Bump-pointer arena allocator (primary)
- `alloc.vl`: Page allocator (mmap wrapper)
- `arena_test.vl`: Arena tests

#### String (`stdlib0/string/`)
- `string.vl`: String type + core methods
- `builder.vl`: StringBuilder for concatenation
- `conv.vl`: Integer↔string conversion
- `string_test.vl`: String tests

#### Collections (`stdlib0/collections/`)
- `list.vl`: `List<T>` — dynamic array
- `map.vl`: `Map<K,V>` — hash map (open addressing)
- Tests for both

#### I/O (`stdlib0/io/`)
- `io.ll`: Low-level file descriptor I/O
- `io.vl`: High-level file/console I/O
- `writer.vl`: Writer trait

#### Other Modules
- `stdlib0/hash/`: FNV-1a hasher + Hash trait
- `stdlib0/intern/`: String interning table
- `stdlib0/fmt/`: Formatting (sprintf-like)
- `stdlib0/os/`: Command-line args, env, exit
- `stdlib0/fs/`: File I/O abstractions
- `stdlib0/path/`: Path manipulation
- `stdlib0/math/`: Math functions
- `stdlib0/ascii/`: ASCII character classification

### Design Constraints (per DEC-126)
- **200–500 LOC per file**, hard limit 800
- **One directory level only**: `stdlib0/<module>/<file>.vl`
- **ASCII-only strings**: Full UTF-8 deferred to Stage 2
- **No GC, no refcounting**: Arena-scoped + leak-acceptable
- **libc-linked**: File I/O, memory, process spawning via libc
- **Host-only**: Single OS/arch per build

## Test Coverage (Stage 1)

### Test Programs
```
tests/stage1/
├── t101_string_concat.vl       # String concatenation
├── t102_string_interp_ext.vl   # Extended string interpolation
├── t103_multi_func.vl          # Multiple functions
├── t104_complex_flow.vl        # Complex control flow
├── t105_string_building.vl     # StringBuilder usage
├── t106_interp_and_concat.vl   # Combined operations
├── t107_func_patterns.vl       # Function patterns
├── t108_var_scoping.vl         # Variable scoping
├── t109_bitwise.vl             # Bitwise operations
└── t110_algorithm.vl           # Algorithm implementation
```

### Example: t101_string_concat.vl
```vela
fn println(s: string) void

fn main() void {
    println("=== t101_string_concat ===")
    const greeting = "Hello, " + "World!"
    println(greeting)
    
    const a = "a" + "b" + "c"
    println(a)
    
    // Concat with variables
    const prefix = "prefix"
    const middle = "_middle_"
    const suffix = "suffix"
    println(prefix + middle + suffix)
    
    println("PASS")
}
```

## Compilation Pipeline Details

### Phase 1: Lexing (lexer/lexer.vl + lexer/string.vl)
- **656 + 94 = 750 lines** of Vela code
- Tokenizes Subset 1 source (multiline strings, multiline comments)
- Returns `List<Token>`

### Phase 2: Parsing (parser/*.vl)
- **464 + 482 + 269 + 648 + 101 = 1,964 lines**
- Recursive descent for:
  - Declarations (functions, structs, enums, traits, impl, type aliases)
  - Statements (if/else, match, for, while, break, continue, defer, errdefer)
  - Expressions (all Subset 1 features)
  - Type expressions (generics, references, arrays, slices)
  - Generic parameters and where clauses
- Returns `List<Decl>`

### Phase 3: Type Checking (checker/*.vl) — *OPTIONAL IN BOOTSTRAP*
- **344 + 106 + 271 + 159 = 880 lines**
- Two-pass checking (declaration pass, then usage)
- Trait resolution and bounds checking
- Effect annotations validation
- Currently: **skipped in bootstrap mode** (todo: full implementation)

### Phase 4: Code Generation (codegen/*.vl)
- **1,632 + 178 + 1,409 + 547 = 3,766 lines**
- Emits LLVM IR text (same strategy as stage0)
- Handles Subset 1 features (generics, traits, test blocks)
- Scope/register management
- Returns IR as string

## Target Support (Stage 1)

### Architectures
- **x86-64** (Intel 64-bit), via `llc -march=x86-64`
- **ARM64** (Apple Silicon, Linux ARM64), via `llc -march=aarch64`
- **Others**: Any LLVM-supported target

### Operating Systems
- **macOS** (Mach-O, libc-linked)
  - `entry.ll` implements `_main` → `__vela_bootstrap_main`
  - Data layout: `e-m:o-i64:64-i128:128-n32:64-S128` (Mach-O)
- **Linux** (ELF, libc-linked)
  - Separate `entry_linux.ll` (to be implemented)
  - Data layout: `e-m:e-i64:64-n32:64` (ELF x86-64)

### Build Requirements
- **velac0** (stage0 compiler binary)
- **LLVM 17+** (`llc`, `clang`)
- **C toolchain** (libc, ld)

---

# CROSS-STAGE PATTERNS & ARCHITECTURE

## Bootstrap Chain Verification

Once Stage 2 (velac) is complete, the **triple build test** verifies correctness:

```
1. velac0 compiles velac1 → produces executable A
2. velac1 compiles velac2 → produces executable A'
3. velac2 compiles velac2 → produces executable A''
4. A' binary output MUST BE BIT-IDENTICAL to A''
```

If A' and A'' differ, there's a miscompilation bug in velac1 or velac.

## Shared Patterns

### AST Representation
- Both stages use **interface-based** AST (Node, Expr, Stmt, Decl, TypeExpr)
- Stage 0: Go types implementing interfaces
- Stage 1: Vela sum types (enums) with discriminant + payload
- **Same semantic structure** allows code generation to be consistent

### Type System
- **Primitives**: i8, i16, i32, i64, u8, u16, u32, u64, f64, bool, string, byte, void
- **Composites**: structs, enums, generics, functions, references
- **Stage 1 extends** with traits and effect annotations

### LLVM IR Generation
- **Both stages**: Emit plain-text LLVM IR (no C++ bindings)
- **Same register allocation strategy**: auto-increment counters
- **Same scope/symbol table management**
- **String deduplication** via global constants

### Memory Model
- **Structs**: Sequential layout, tight packing
- **Slices**: Fat pointers `{ptr, len}`
- **References**: Pointers with mutability tracking
- **Arena allocation**: Page-backed bump allocator (stdlib0)

### Error Handling
- **Parse errors**: Collected and reported with source position
- **Type errors**: Collected and reported by checker
- **No exceptions**: Exit codes + stderr output

---

# TEST EXECUTION & VALIDATION

## Test Infrastructure

### Stage 0 Tests (15 programs)
Tests cover core Vela Subset 0 features:
- Integer arithmetic, boolean logic, strings
- Variable binding, if/else, loops
- Functions, recursion, unary operators
- String interpolation, compound assignment

**Run tests**:
```bash
cd bootstrap/stage0
go test ./...  # Unit tests
go run cmd/velac0/main.go testdata/hello.vl  # Manual compilation
```

### Stage 1 Tests (10 programs)
Tests cover Vela Subset 1 + codegen correctness:
- String concatenation, extended interpolation
- Multiple functions, complex flow control
- StringBuilder usage, variable scoping
- Bitwise operations, algorithm implementation

**Run tests**:
```bash
cd bootstrap/stage1
./build.sh                              # Build velac1
./velac1 tests/stage1/t101_string_concat.vl -o /tmp/t101.ll  # Compile test
llc -filetype=obj /tmp/t101.ll -o /tmp/t101.o
clang /tmp/t101.o -o /tmp/t101 -lc
/tmp/t101                               # Run test
```

## Test Harness

Each test program:
1. **Includes expected output** as comments:
   ```vela
   // EXPECT: === t001_int_arith ===
   // EXPECT: 15 add: 15
   ```
2. **Prints test output** via `println()` and other I/O functions
3. **Exit code 0** = all tests passed (implicit if `PASS` line reached)

---

# PERFORMANCE & IMPLEMENTATION NOTES

## Stage 0 Performance (Go)
- **Fast parsing**: Recursive descent, no backtracking
- **Single-pass type checking**: No complex unification
- **String IR emission**: Direct to string buffer
- **Memory overhead**: Go GC may pause (not ideal for large compiles)

## Stage 1 Performance (Vela)
- **Faster than stage0**: No GC pauses
- **Same architecture**: Parsing, type checking, codegen
- **Memory-safe**: Arena allocation, no pointer bugs (in Vela semantics)
- **Self-contained**: Single binary, no external Go runtime

## Subset 0 Design Rationale
- **Minimal**: Just enough to write a compiler
- **Parseable by hand**: Simple grammar, recursive descent
- **Typeable**: No advanced generics/trait complexity
- **Compilable to LLVM**: Direct IR generation, no IRBuilder dependency

## Subset 1 Design Rationale
- **Extends Subset 0** with compiler-friendly features:
  - **Generics**: Required for `List<T>`, `Map<K,V>`
  - **Traits**: Essential for polymorphism (Iterator, Writer, Hash)
  - **Multi-line strings/comments**: Quality-of-life for complex code
  - **Struct embedding**: DRY for complex types
- **Still bootstrap-friendly**: No async, no GC, no reflection

---

# KNOWN LIMITATIONS & TODO

## Stage 0
- ✅ Core compilation pipeline complete
- ✅ Subset 0 fully implemented
- ⚠️ Limited error recovery (but sufficient for valid code)
- ⚠️ No optimization passes (direct to LLVM IR)

## Stage 1
- ✅ Lexer implemented (including multiline strings)
- ✅ Parser implemented (all Subset 1 syntax)
- ✅ Code generator implemented
- ⚠️ **Type checker: partially implemented, currently skipped in bootstrap**
- ⚠️ Generic instantiation not fully working
- ⚠️ Trait bounds checking incomplete
- ⚠️ Test blocks collected but not executed

## stdlib0
- ✅ Core runtime (arena, string, I/O) implemented
- ✅ Collections (List, Map) working
- ⚠️ Limited error handling (Result/Option codegen)
- ⚠️ No UTF-8 (ASCII only for bootstrap)
- ⚠️ Simple allocator (sufficient for single-threaded compiler)

## Stage 2 (Not Yet Started)
- Full Vela language support
- Comprehensive trait system
- Effect system (I/O, panic safety)
- Async/await
- Full UTF-8 string support
- Optimization passes
- Self-hosting proof

---

# SUMMARY TABLE

| Aspect | Stage 0 | Stage 1 | Stage 2 |
|---|---|---|---|
| **Language** | Go | Vela Subset 0 | Vela Subset 1+ |
| **Compiles** | Subset 0 | Subset 1 | Full Vela |
| **Output** | LLVM IR | LLVM IR | LLVM IR + native |
| **LOC (Compiler)** | ~8,784 | ~8,318 | TBD |
| **LOC (Stdlib)** | — | ~3,500+ | — |
| **Status** | ✅ Complete | ✅ Mostly Complete | ❌ Not started |
| **Lexer** | ✅ | ✅ | — |
| **Parser** | ✅ | ✅ | — |
| **Type Checker** | ✅ | ⚠️ Partial | — |
| **Codegen** | ✅ | ✅ | — |
| **Test Coverage** | 15 programs | 10 programs | — |

---

# CONCLUSION

The Vela bootstrap is a **well-structured three-stage compiler** implementation:

1. **Stage 0** (Go) provides a **solid foundation**, implementing all core compiler phases in a familiar language (~9k LOC).

2. **Stage 1** (Vela) **demonstrates self-hosting**, compiling a richer language feature set while maintaining the same architecture (~8k+ LOC source + ~3.5k stdlib).

3. **Stage 2** (planned) will be the **production compiler**, written in full Vela and compiling complete Vela programs.

The design emphasizes **correctness via triple-build verification**, **simplicity via text-based LLVM IR emission**, and **portability via LLVM's target support**. Both stages compile to **platform-independent LLVM IR**, allowing the same source to target x86-64, ARM64, and other architectures.

