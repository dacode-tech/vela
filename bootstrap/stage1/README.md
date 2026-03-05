# Stage 1 — velac1 (Vela Subset 0 → Subset 1 Compiler)

## Overview

velac1 is the **self-hosting** stage of the Vela bootstrap. It is written in
**Vela Subset 0** (compiled by velac0) and targets **Vela Subset 1**, a larger
feature set sufficient to write the production compiler (Stage 2).

## What Subset 1 Adds Over Subset 0

| Feature | DEC | Description |
|---|---|---|
| User-defined generics | DEC-009 | `fn map<T, U>(list: &[T], f: fn(T) U) List<U>` |
| Traits | DEC-009 | `trait Reader { fn read(...) ... }` + `impl Reader for ...` |
| Multi-line strings | DEC-041 | `"""..."""` with auto-dedent |
| Multi-line comments | DEC-041 | `/* ... */` with nesting |
| `errdefer` | DEC-019 | Deferred cleanup on error paths only |
| Non-escaping closures | DEC-017 | `\|x\| x + 1` |
| Struct embedding | DEC-094 | `struct Foo { ...Bar, extra: i32 }` |
| Struct field defaults | DEC-016 | `struct Config { timeout: u32 = 30 }` |
| Spread operator | DEC-016 | `Config{ ...base, timeout: 60 }` |
| Effect annotations | DEC-011 | `fn read() io Result<...>` |
| Operator overloading | DEC-096 | `impl Add for Vec2 { ... }` |
| Test blocks | DEC-006 | `test "name" { assert_eq(...) }` |
| Wrapping arithmetic | DEC-029 | `+%`, `-%`, `*%` (wrapping), `+\|`, `-\|`, `*\|` (saturating) |
| Type aliases | — | `type NodeId = u32` |

## Source Files

```
src/
├── token.vl      Token types and keyword table
├── lexer.vl      Lexer with multi-line string/comment support
├── ast.vl        AST node definitions for Subset 1
├── parser.vl     Recursive descent parser
├── types.vl      Internal type representation
├── checker.vl    Two-pass type checker with generics + traits
├── codegen.vl    LLVM IR text emitter
└── main.vl       CLI driver
```

## Building

### Prerequisites

- **velac0** binary at `../stage0/velac0` (default bootstrap compiler)
- **LLVM toolchain** (llc, clang) version 17+

### Build

```bash
./build.sh
```

This compiles each `.vl` source to LLVM IR using a bootstrap compiler, assembles
to object files with `llc`, and links with `clang` to produce `velac1`.

Use stage1 as bootstrap compiler:

```bash
VELA_BOOTSTRAP_STAGE=stage1 ./build.sh
```

Use an explicit compiler path:

```bash
VELA_BOOTSTRAP_COMPILER=/path/to/velac1 ./build.sh
```

When bootstrapping with stage1, stage0 fallback is disabled by default. You can
explicitly enable it for debugging with `VELA_BOOTSTRAP_ALLOW_STAGE0_FALLBACK=1`.

### Manual Build

```bash
# Compile
../stage0/velac0 src/token.vl -o build/token.ll
../stage0/velac0 src/lexer.vl -o build/lexer.ll
# ... repeat for each module ...

# Assemble
llc -filetype=obj -relocation-model=pic build/token.ll -o build/token.o
# ... repeat ...

# Link
clang build/*.o -o velac1 -lc
```

## Usage

```bash
# Compile a Vela Subset 1 source file to LLVM IR
./velac1 input.vl -o output.ll

# Emit tokens (debug)
./velac1 input.vl --emit tokens

# Emit AST (debug)
./velac1 input.vl --emit ast

# Include test blocks in output
./velac1 input.vl --test -o output.ll
```

## Architecture

```
Vela Source (.vl)
    │
    ▼
┌──────────┐    ┌──────────┐    ┌──────────────┐    ┌────────────┐
│  Lexer   │───▶│  Parser  │───▶│   Checker    │───▶│  Codegen   │
│          │    │          │    │ (type check) │    │ LLVM IR    │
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

## Bootstrap Chain

```
velac0 (Go) ──compiles──▶ velac1 (Vela Subset 0) ──compiles──▶ velac (Vela Subset 1)
                                                                      │
                                                                      ▼
                                                               Production compiler
                                                               (full Vela, self-hosting)
```

## Verification

Once Stage 2 exists, the **triple build test** verifies correctness:

1. Build velac with velac1 → `velac-A`
2. Build velac with velac-A → `velac-B`
3. `velac-A` and `velac-B` must produce **bit-identical output**

## Status

Stage 1 source files are written. Next steps:

1. Ensure velac0 can compile each `.vl` file correctly
2. Implement stdlib0 runtime support (arena, string ops, I/O)
3. Run integration tests
4. Write a small Subset 1 test program and compile it with velac1
