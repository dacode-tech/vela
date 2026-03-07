# Vela Compiler Bootstrap — Quick Reference

## Three-Stage Architecture

```
velac0 (Go) → LLVM IR
    ↓ (compiles)
velac1 (Vela Subset 0) → LLVM IR
    ↓ (compiles)
velac (Vela Subset 1+) → production compiler
```

---

## STAGE 0: velac0 (Go Bootstrap)

**Location**: `/Users/mouse/RPM/vela/bootstrap/stage0/`

**Size**: ~8,784 lines of Go

**Entry Point**: `cmd/velac0/main.go` (93 lines)

### Compilation Pipeline
```
Source (.vl) → Lexer → Parser → Type Checker → Code Generator → LLVM IR (.ll)
              (434 LOC) (515 LOC)  (620 LOC)      (3000+ LOC)
```

### Compiler Phases

| Phase | File(s) | LOC | Purpose |
|---|---|---|---|
| **Lexer** | lexer.go, scan.go | 434+212 | Tokenizes source code |
| **Parser** | parser.go, decl.go, stmt.go, expr.go, type_expr.go | 515+501+172+88+143 | Builds AST |
| **Type Checker** | types.go, checker.go | 121+620 | Type validation |
| **Code Generator** | codegen.go, collect.go, decl.go, expr.go, expr_compound.go, stmt.go, util.go | 4000+ | Emits LLVM IR |

### Vela Subset 0 Features
- **Types**: i8, i16, i32, i64, u8, u16, u32, u64, f64, bool, string, byte, void
- **Structs & Enums**: Aggregate types with named fields/variants
- **Functions**: First-class, closures, UFCS methods
- **Control Flow**: if/else, match, for (range & while), break, continue, defer
- **Expressions**: Binary/unary ops, calls, field/index access, slicing
- **String Interpolation**: `"value: {expr}"`

### Usage
```bash
cd bootstrap/stage0

# Compile single file
./velac0 input.vl -o output.ll

# Multiple files (declarations merged)
./velac0 file1.vl file2.vl -o output.ll

# Debug modes
./velac0 input.vl --emit ast      # Print AST
./velac0 input.vl --func-types signatures.tsv  # Load cross-module type info
```

### Test Coverage
```
tests/stage0/
├── t001_int_arith.vl            (arithmetic: +, -, *, /, %)
├── t002_bool_ops.vl             (boolean: and, or, not)
├── t003_string_lit.vl           (string literals)
├── t004_variables.vl            (const/var binding)
├── t005_if_else.vl              (if/else)
├── t006_for_range.vl            (for-in loops)
├── t007_for_while.vl            (while loops)
├── t008_functions.vl            (function defs & calls)
├── t009_comparison.vl           (==, !=, <, >, <=, >=)
├── t010_string_interp.vl        (string {expr} interpolation)
├── t011_nested_calls.vl         (nested calls)
├── t012_compound_assign.vl      (+=, -=, *=, etc.)
├── t013_early_return.vl         (return from functions)
├── t014_recursion.vl            (recursive calls)
└── t015_unary_ops.vl            (-, !, ~, ++/--)
```

---

## STAGE 1: velac1 (Self-Hosting Compiler)

**Location**: `/Users/mouse/RPM/vela/bootstrap/stage1/`

**Size**: ~8,318 lines of Vela Subset 0 source + ~3,500+ lines of stdlib0

**Entry Point**: `src/main.vl` (115 lines)

### Compilation Pipeline
```
Source (.vl) → Lexer → Parser → Type Checker → Code Generator → LLVM IR (.ll)
              (750 LOC) (1964 LOC) (880 LOC)    (3766 LOC)
```

### Compiler Phases

| Phase | File(s) | LOC | Purpose |
|---|---|---|---|
| **Lexer** | lexer/lexer.vl, lexer/string.vl | 656+94 | Tokenizes (multiline support) |
| **Parser** | parser/*.vl | 464+482+269+648+101 | Builds AST (Subset 1 features) |
| **Type Checker** | checker/*.vl | 344+106+271+159 | ⚠️ Partial (skipped in bootstrap) |
| **Code Generator** | codegen/*.vl | 1632+178+1409+547 | Emits LLVM IR |

### Vela Subset 1 — New Features Over Subset 0

| Feature | Description | Example |
|---|---|---|
| **Generics** | Type parameters in functions/structs | `fn map<T, U>(list: &[T]) List<U>` |
| **Traits** | Interface definition + impl | `trait Reader { ... }` |
| **Multiline Strings** | `"""..."""` auto-dedent | `"""line1\nline2"""` |
| **Multiline Comments** | `/* ... */` nesting | `/* outer /* inner */ */` |
| **errdefer** | Error-path-only cleanup | `errdefer resource.close()` |
| **Closures** | Non-escaping lambdas | `\|x\| x + 1` |
| **Struct Embedding** | Field inheritance | `struct Foo { ...Bar, x: i32 }` |
| **Field Defaults** | Default field values | `struct Config { timeout: u32 = 30 }` |
| **Spread Operator** | Object merge | `Config{ ...base, timeout: 60 }` |
| **Effect Annotations** | Function effects | `fn read() io Result<Data>` |
| **Operator Overloading** | Trait-based ops | `impl Add for Vec2 { ... }` |
| **Test Blocks** | Inline tests | `test "name" { ... }` |
| **Wrapping/Saturating** | `+%`, `-%`, `*%`, `+\|`, `-\|`, `*\|` | Overflow handling |
| **Type Aliases** | Type renaming | `type NodeId = u32` |

### Build System (build.sh)

```bash
# Default: compile with velac0
./build.sh

# Use stage1 (self-hosted)
VELA_BOOTSTRAP_STAGE=stage1 ./build.sh

# Explicit compiler
VELA_BOOTSTRAP_COMPILER=/path/to/compiler ./build.sh

# Override target
VELA_TARGET_TRIPLE=aarch64-unknown-linux-gnu ./build.sh
```

### Build Steps
1. **Compile each .vl module to LLVM IR** (via bootstrap compiler)
2. **Assemble IR to objects** (`llc -filetype=obj`)
3. **Link objects** (`clang ... -lc`)

### Test Coverage
```
tests/stage1/
├── t101_string_concat.vl        (string concatenation)
├── t102_string_interp_ext.vl    (extended interpolation)
├── t103_multi_func.vl           (multiple functions)
├── t104_complex_flow.vl         (control flow)
├── t105_string_building.vl      (StringBuilder)
├── t106_interp_and_concat.vl    (combined ops)
├── t107_func_patterns.vl        (function patterns)
├── t108_var_scoping.vl          (scoping rules)
├── t109_bitwise.vl              (bitwise ops)
└── t110_algorithm.vl            (algorithms)
```

### stdlib0 — Bootstrap Standard Library

**Purpose**: Minimal library for velac1 to function as a binary

**Size**: ~3,500+ lines across multiple modules

**Modules**:
```
stdlib0/
├── runtime/          # Init, panic, platform glue
├── mem/              # Arena allocator
├── string/           # String type + operations
├── collections/      # List<T>, Map<K,V>
├── io/               # Console I/O
├── fs/               # File operations
├── fmt/              # Formatting
├── hash/             # Hashing + Hash trait
├── intern/           # String interning
├── math/             # Math functions
├── ascii/            # Character classification
├── os/               # OS interface (args, env)
└── path/             # Path utilities
```

**Design**:
- ASCII-only strings (UTF-8 in Stage 2)
- Bump-pointer arena allocator
- libc-linked (mmap, syscalls via libc)
- No GC, no async
- 200–500 LOC per file (max 800)

---

## Target Architecture Support

### Both Stages
- **x86-64** (Intel/AMD 64-bit)
- **ARM64** (Apple Silicon, Linux ARM)
- **Others**: Any LLVM-supported target

### Both Stages Support
- **macOS** (Mach-O binaries, libc-linked)
- **Linux** (ELF binaries, libc-linked)

### Auto-Detection
```bash
# Stage1 build script detects target automatically:
TARGET_TRIPLE=$(clang -print-target-triple)
# or set manually:
VELA_TARGET_TRIPLE=aarch64-apple-darwin
```

---

## Key File Mappings

### Stage 0 → Stage 1

| Stage 0 (Go) | Stage 1 (Vela) | Purpose |
|---|---|---|
| `lexer/lexer.go` | `src/lexer/lexer.vl` | Tokenization |
| `parser/parser.go` + `decl/stmt/expr.go` | `src/parser/*.vl` | Parsing |
| `types/types.go` + `checker.go` | `src/types/types.vl` + `checker/*.vl` | Type system |
| `codegen/codegen.go` + `*.go` | `src/codegen/*.vl` | Code generation |
| `cmd/velac0/main.go` | `src/main.vl` | CLI entry |

---

## Common Patterns

### LLVM IR Emission
Both stages emit **plain-text LLVM IR** (no C++ bindings):
```llvm
define i64 @main() {
entry:
  %t0 = add i64 1, 2
  %t1 = call i64 @foo(i64 %t0)
  ret i64 %t1
}
```

### String Handling
- **Strings**: `{ptr: &u8, len: u64}` fat pointers
- **Constants**: Global LLVM `@.str.*` variables
- **Interpolation**: Compiled to string concatenation

### Symbol Table
- Scope chain: global → function → block
- Mutable tracking: `const` (immutable) vs `var` (mutable)
- UFCS resolution: `receiver.method(args)` → `Module.method(receiver, args)`

### Memory Model
- **Structs**: Sequential layout, tight packing
- **Arena allocation**: Bump pointer from OS pages
- **References**: Pointers with mutability annotations

---

## Usage Examples

### Compile a Vela File with Stage 0
```bash
cd bootstrap/stage0
./velac0 /Users/mouse/RPM/vela/bootstrap/tests/stage0/t001_int_arith.vl -o /tmp/test.ll
llc -filetype=obj /tmp/test.ll -o /tmp/test.o
clang /tmp/test.o -o /tmp/test -lc
/tmp/test
```

### Build Stage 1
```bash
cd bootstrap/stage1
./build.sh          # Uses velac0 by default
# or
VELA_BOOTSTRAP_STAGE=stage1 ./build.sh  # Self-hosted
```

### Test Stage 1
```bash
cd bootstrap/stage1
./velac1 examples/hello.vl -o /tmp/hello.ll
llc -filetype=obj /tmp/hello.ll -o /tmp/hello.o
clang /tmp/hello.o -o /tmp/hello -lc
/tmp/hello
```

---

## Compiler Verification: Triple Build Test

Once Stage 2 (velac) is complete:

```bash
# Build 1: velac0 compiles velac1 → binary A
../stage0/velac0 src/main.vl ... → velac1_A

# Build 2: velac1_A compiles velac → binary B
./velac1_A src/main.vl ... → velac_B

# Build 3: velac_B compiles velac → binary C
./velac_B src/main.vl ... → velac_C

# Verify: B and C must be bit-identical
cmp velac_B velac_C
```

If identical: **compilers are correct**. If different: **miscompilation bug**.

---

## Status Checklist

| Component | Stage 0 | Stage 1 |
|---|---|---|
| Lexer | ✅ | ✅ |
| Parser | ✅ | ✅ |
| Type Checker | ✅ | ⚠️ Partial |
| Code Generator | ✅ | ✅ |
| stdlib0 | — | ✅ |
| Subset 0 Support | ✅ | ✅ |
| Subset 1 Support | ❌ | ✅ (codegen) |
| Tests | 15 programs | 10 programs |
| Cross-platform | ✅ | ✅ |

---

## Quick Build Instructions

### Rebuild Stage 0 (from Go source)
```bash
cd bootstrap/stage0
go build ./cmd/velac0
# Produces: ./velac0 binary
```

### Rebuild Stage 1 (from Vela + stdlib0)
```bash
cd bootstrap/stage1

# Prerequisites:
# - ../stage0/velac0 (or VELA_BOOTSTRAP_COMPILER=/path/to/compiler)
# - llvm tools (llc, clang)

./build.sh
# Produces: ./velac1 binary
```

### Run Tests
```bash
# Stage 0
cd bootstrap/stage0
go test ./...

# Stage 1 tests (compile and run)
cd bootstrap/stage1
for test in tests/stage1/t*.vl; do
    ./velac1 "$test" -o /tmp/test.ll
    llc -filetype=obj /tmp/test.ll -o /tmp/test.o
    clang /tmp/test.o -o /tmp/test -lc
    /tmp/test
done
```

---

## Development Hints

### Debugging Parser/Lexer
```bash
# Emit tokens (debug)
./velac1 input.vl --emit tokens

# Emit AST (debug)
./velac1 input.vl --emit ast
```

### LLVM IR Inspection
```bash
# View generated IR
llc -c /tmp/test.ll -o /tmp/test.s  # Emit assembly
cat /tmp/test.s
```

### Memory Profiling
Stage 0: `GODEBUG=gctrace=1 ./velac0 input.vl`
Stage 1: Built-in arena profiling (future)

---

## Documentation References

- **Full Analysis**: `/Users/mouse/RPM/vela/COMPILER_ANALYSIS.md`
- **Bootstrap Plan**: `/Users/mouse/RPM/vela/bootstrap/BOOTSTRAP.md`
- **Stage 1 README**: `/Users/mouse/RPM/vela/bootstrap/stage1/README.md`
- **stdlib0 Design**: `/Users/mouse/RPM/vela/bootstrap/stage1/stdlib0/STDLIB0.md`

