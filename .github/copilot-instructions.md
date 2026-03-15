---
description: AI agent instructions for Vela language compiler and ecosystem development
---

# Vela Copilot Instructions

## Project Identity

**Vela** is a compiled programming language designed to be **easily generated and analyzed by LLMs**, while remaining readable and productive for humans. It compiles to LLVM IR, targeting the design space between Go's simplicity and Rust's safety — without the complexity overhead of either.

- **File extension**: `.vl`
- **Status**: Design phase with language specification complete; compiler implementation underway
- **Primary backend**: LLVM IR → native code (x86-64, ARM64, WASM, RISC-V)
- **Target platforms**: Linux, macOS, ARM embedded systems, bare-metal; Android (JVM interop via FFI)

---

## Core Design Philosophy

Four principles distinguish Vela from existing languages:

1. **Local Reasoning Above All** — Any block of code must be fully understandable without needing global context. Everything that affects semantics must be visible at the call site or declaration.
   - *No implicit conversions, implicit constructors, or implicit interface satisfaction.*

2. **Explicit Over Implicit** — If it affects behavior, it must be written. This applies to allocation, I/O, blocking operations, and mutation.
   - *Costs are syntactically visible.* Heap allocation, I/O, mutation are all marked.

3. **Flat Composition, No Inheritance** — Structs + traits only.
   - *No virtual dispatch surprises. Composition via embedding or trait bounds, never subclassing.*

4. **No Undefined Behavior** — Every operation has defined, predictable semantics.
   - *Integer overflow, null access, out-of-bounds — all have specified outcomes. No "undefined" regions in code.*

### Why Vela Rejects Existing Solutions

- **Go**: Implicit interface satisfaction (can't tell *why* an interface is satisfied), `nil` as a footgun, goroutine leaks are invisible, repetitive error handling
- **Rust**: Syntactically hostile to generation; lifetime annotations + trait bounds create enormous local context requirements; borrow checker requires tracing ownership across boundaries
- **Python**: Duck typing prevents reasoning without runtime context; deceptively simple surface with enormous hidden complexity; not suitable as a compiled, performance-sensitive target
- **C++/Java**: Deep inheritance hierarchies require tracing 5+ override levels; excessive boilerplate; C++ has pervasive undefined behavior

---

## Key Language Features

### Memory Management: Arena Allocation, No GC

- No garbage collector — deterministic performance, predictable resource usage
- **Arena-based allocation** is the primary memory strategy (explicit, scoped, visible in function signatures)
- Avoids both GC pauses and Rust-style lifetime complexity via escape analysis optimization
- See [DEC-025](../docs/DEC/30.md) for unified trust tiers; [DEC-028–035](../docs/DEC/27.md) for memory safety gaps

### Error Handling: `??` Operator Family

- Replaces Go's verbose `if err != nil` pattern
- Provides concise, composable error propagation with different strategies (propagate, default, transform) via minimal syntax
- Errors are values (like Go/Rust), not exceptions
- See [DEC-002](../docs/DEC/00.md) for `??` operator; [DEC-003](../docs/DEC/00.md) for `or` fallback keyword

### Type System

- Static, strong typing with full type inference
- Generics with angle brackets (`<T>`) to avoid code duplication (see [DEC-009](../docs/DEC/00.md))
- **No `null`** — use `Option<T>` or `Result<T,E>` instead (see [DEC-008](../docs/DEC/00.md))
- Sum types / tagged unions for safe variant handling
- **Explicit trait implementation** — compiler verifies that only intended structs implement traits; no implicit satisfaction

### Testing: Inline Test Blocks

- Tests live in `test "description" { ... }` blocks co-located with source code
- LLM generates function + tests in a single pass — no separate test file coordination
- Compiler strips test blocks from release builds (zero cost)
- Test runner collects all `test` blocks across project; tests run in isolation
- Access to testing prelude: `assert_eq`, `assert_ne`, `assert`, `expect`
- See [DEC-006](../docs/DEC/00.md) for test block semantics

### Variables and Bindings

- `const name = "value"` — immutable binding, type inferred
- `const pi: f64 = 3.14159` — immutable with explicit type
- `var counter: i32 = 0` — mutable binding; reassignment OK
- `&Config` — shared read-only reference
- `&mut Config` — exclusive mutable reference; `mut` keyword is **only** for mutable references
- See [DEC-001](../docs/DEC/00.md) for variable declaration semantics

### Comments and Strings

**Comments:**
```
// Single-line (preferred)
/* Multi-line, nestable */
```

**Strings:**
```
const greeting = "Hello, {name}!"        // Normal string with escape + interpolation
const query = """                         // Multi-line, auto-dedent
    SELECT * FROM users
    WHERE active = true
    """
const pattern = r"\d{3}-\d{4}"           // Raw string — no escapes
const block = r"""                        // Multi-line raw
    C:\Windows\Path
    """
```

See [DEC-018](../docs/DEC/18.md) for multiline comment/string details.

---

## Compilation Pipeline & Architecture

### Compiler Stages

```
Vela Source
    ↓ Lexer/Parser
ASCII ↓ AST
    ↓ Type Check
    ↓ HIR (High-level IR — desugared, arena annotations resolved)
    ↓ MIR (Mid-level IR — control flow graph, borrow/arena analysis)
    ↓ LLVM IR Generation
    ↓ LLVM Backend (optimization + native code generation)
Native Code
```

**Key design notes:**
- Vela's syntax is context-free and unambiguous (no C++-style "is this a type or variable?" parsing nightmares)
- Type checking is complete by HIR stage; all errors reported with precise source locations
- Incremental compilation at **module-level granularity** — only recompile changed modules
- Symbol hashing detects when a module's interface hasn't changed (e.g., comment-only edits)

### LLVM IR Mapping

| Vela Concept | LLVM Representation |
|---|---|
| Structs | LLVM struct types |
| Traits / vtables | Explicit function pointer tables |
| Arena allocation | Bump-pointer allocator intrinsics |
| Sum types | Tagged unions (i8 tag + largest variant) |
| Error propagation (`??`) | Branch + phi nodes |
| Hints (see DEC-11 for effect annotations) | LLVM metadata / attributes |
| Concurrency | Platform intrinsics + LLVM atomics |

### Optimization Opportunities for Compiler Writers

- **Escape analysis** can prove many "arena" allocations are actually stack-local → lower to stack allocation
- **Explicit mutation markers** allow LLVM's alias analysis to be more aggressive
- **No UB contract** means compiler can insert safety checks without worrying about optimization removing them
- **Hints** map directly to LLVM metadata (e.g., `!prof` for branch weights, `inlinehint`)

### Debugging the Compiler

**Temporary files**: Use `/Users/mouse/RPM/vela/tmp` for scratch files, not `/tmp`.

**IMPORTANT: Never commit the `tmp/` directory.** It is for local scratch work only.
The `tmp/` directory is listed in `.gitignore` and must remain excluded from version control.

#### Quick crash diagnosis with lldb

```bash
cd /Users/mouse/RPM/vela/bootstrap/stage1 && lldb -b -Q \
  -o 'run path/to/test.vl' \
  -o 'register read x0 x1 pc lr' \
  -o 'thread backtrace all' \
  -- ./velac1 </dev/null | cat
```

The `</dev/null` prevents stdin blocking. The `| cat` disables lldb's pager.

#### Two-stage build verification

Always verify after codegen changes — the self-hosted binary can behave differently from the stage0-built one:

```bash
# Stage 1: velac0 (Go) → velac1
bazel build //bootstrap/stage1:velac1

# Stage 2: velac1 → velac1_self (self-host with retry + fallback)
bazel build //bootstrap/stage1:velac1_self

# Run full test suite (178+ tests: stage0 dual-compiler, stage1, stage2, velac2, chain, repro)
bazel test //bootstrap/...
```

**Why two stages matter**: velac0 generates `ptr`-typed IR, velac1 generates `i64`-typed IR. These compile to different binary layouts. Code that works in the velac0-built binary may crash in the self-hosted binary if it depends on memory layout (e.g., reading beyond allocation boundaries). A passing stage-1-only build does NOT guarantee correctness.

#### Docker builds (Linux verification)

Use Docker for cross-platform verification and resource-limited builds. This prevents
runaway allocations from crashing the host OS (macOS does not limit this).

```bash
# Build the image (one-time; supports ARM64 and x86-64)
docker build --platform linux/arm64 -t vela-builder:arm64 docker/

# Build + test inside Docker with memory limits
docker run --rm --memory=12g --cpus=8 \
  -v "$(pwd)":/workspace -w /workspace \
  vela-builder:arm64 \
  bazel test //bootstrap/... --disk_cache=

# Single target build
docker run --rm --memory=12g --cpus=8 \
  -v "$(pwd)":/workspace -w /workspace \
  vela-builder:arm64 \
  bazel build //bootstrap/stage1:velac1 --disk_cache=
```

**Important**: Always pass `--disk_cache=` (empty) inside Docker to avoid conflicts
with the host Bazel cache. Docker's `--memory` flag handles physical RAM limits;
do NOT set `VELA_ULIMIT_VMEM` when running Bazel (its JVM needs large virtual address space).

#### Bisecting regressions

When the self-hosted velac1B crashes but velac1A works:

1. **Save both binaries**: `cp velac1 /path/to/velac1A` before self-host build
2. **Minimal reproducer**: Progressively strip the test file until you find the minimal crashing input
3. **Compare generated IR**: Have both compilers process the same source, diff the IR
   ```bash
   velac0 -o out_s0.ll -emit llvm-ir src/codegen/expr.vl
   velac1A src/codegen/expr.vl > out_s1.ll
   diff <(grep -A20 'define.*function_name' out_s0.ll) \
        <(grep -A20 'define.*function_name' out_s1.ll)
   ```
4. **Crash address decode**: `0x302e30000000` = ASCII `"0.0\0..."` — often means an integer/string value is being used as a pointer. Look for type confusion in the codegen.

#### Common crash patterns

| Symptom | Likely cause |
|---------|-------------|
| Crash in `strlen` with large address | i64 value treated as string pointer — type mismatch in codegen |
| Crash in `strlen` with small address | Null or near-null pointer — uninitialized variable or failed lookup |
| Works in velac1A, crashes in velac1B | Binary layout difference — runtime code reads beyond allocation (e.g., `__vela_raw_cstr` reading 8 bytes from a 1-byte string constant) |
| Segfault after parsing, before IR output | Codegen crash — use lldb, or capture partial stdout to find last emitted IR line |
| `add i64` instead of `string_concat` | `infer_expr_value_kind` returns wrong type — check type propagation in Binary/Ident cases |

#### Test suite

```bash
# Full test suite (preferred — native macOS)
bazel test //bootstrap/...              # all 178+ tests

# Full test suite (Docker — Linux ARM64)
docker run --rm --memory=12g --cpus=8 \
  -v "$(pwd)":/workspace -w /workspace \
  vela-builder:arm64 \
  bazel test //bootstrap/... --disk_cache=

# Individual suites
bazel test //bootstrap/tests:stage0_all        # stage0 (velac1)
bazel test //bootstrap/tests:stage0_velac0_all # stage0 (velac0 dual-compiler)
bazel test //bootstrap/tests:stage1_all        # stage1
bazel test //bootstrap/tests:stage2_all        # stage2
bazel test //bootstrap/tests:velac2_all        # velac2 codegen
bazel test //bootstrap/tests:bootstrap_chain   # full bootstrap chain e2e
bazel test //bootstrap/tests:repro_all         # reproducibility
```

Tests use `// EXPECT: <line>` comments for expected output. The `vela_test` Bazel rule extracts these, compiles/links/runs, and diffs actual vs expected.

For machine-parseable results, use Bazel's Build Event Protocol (BEP):

```bash
bazel test //bootstrap/... --build_event_json_file=tmp/bep.json
# One JSON event per line — parse with jq or python for test label, status, duration
```


---

## Project Structure & Documentation

```
/Users/mouse/RPM/vela/
├── docs/DEC/                          # Design Decision documents (131 DECs total)
│   ├── overview.md                    # Language Vision & Core Principles (START HERE)
│   ├── INDEX.md                       # Master index of all DECs
│   ├── skills.md                      # Quick-reference language syntax
│   ├── compiler.md                    # Compiler architecture
│   ├── 00.md–31.md                    # Individual DEC documents (check INDEX for mapping)
│   ├── research/                      # Supporting analysis (dead-stores, measured-boot, etc.)
│   └── _REORGANIZATION_PLAN.md        # Current state of DECs + numbering conflicts
├── bootstrap/
│   ├── BOOTSTRAP.md                   # Three-stage bootstrap plan
│   ├── stage0/                        # Go bootstrap compiler (velac0)
│   ├── stage1/                        # Self-hosting compiler in Vela Subset 0
│   │   └── stdlib0/                   # Stage1 runtime (.ll files)
│   └── stage2/                        # Production compiler (velac2)
├── docker/                            # Docker build environment
│   ├── Dockerfile                     # LLVM 22, Go 1.25, Bazel 9 image
│   ├── docker-entrypoint.sh           # Resource limit entrypoint
│   └── buildbarn/                     # Remote Build Execution config
├── bazel/                             # Bazel rules and toolchains
│   ├── rules_vela/                    # Custom Vela build rules
│   └── toolchains/                    # LLVM toolchain definitions (macOS + Linux)
├── .agents/skills/
│   └── vela-language/SKILL.md         # Complete language specification for code generation
├── .github/
│   ├── instructions/vela.instructions.md  # Original design instructions
│   └── copilot-instructions.md        # THIS FILE — for AI agent productivity
├── linter/                            # Vela linter (Go)
├── tmp/                               # Scratch files (gitignored, NEVER commit)
└── [stage2 — production compiler, layout per DEC-126]
```

### Documentation Patterns

- **[overview.md](../docs/DEC/overview.md)** — Read first. Explains the "why" behind design choices; compares to Go/Rust/Python
- **[DEC-NNN.md](../docs/DEC/00.md)** — Narrow, self-contained design decisions with rationale, alternatives, implementation notes
- **[SKILL.md](../.agents/skills/vela-language/SKILL.md)** — Complete language reference; use for code generation specifics (types, syntax patterns, standard library)
- **[INDEX.md](../docs/DEC/INDEX.md)** — Master index showing all 126 DECs and their status (ACCEPTED / PROPOSED)

**When working on a feature:**
1. Check [INDEX.md](../docs/DEC/INDEX.md) for relevant DECs
2. Read the specific DEC document(s) for rationale and implementation notes
3. Cross-reference [SKILL.md](../.agents/skills/vela-language/SKILL.md) for syntax and standard library details
4. Check [compiler.md](../docs/DEC/compiler.md) for codegen implications

---

## Conventions for AI Code Generation

### Naming Conventions

- **Functions**: `snake_case` (`calculate_total`, `format_output`)
- **Types (structs, enums, traits)**: `PascalCase` (`UserBuffer`, `FileHandle`)
- **Constants**: `SCREAMING_SNAKE_CASE` (`MAX_BUFFER_SIZE`, `DEFAULT_TIMEOUT`)
- **Module/package names**: `snake_case` (`math_utils`, `io_helpers`)
- **Private symbols** — prefixed with `_` if needed for clarity; Vela's scoping rules handle visibility

### Error Handling Pattern

**Always use the `??` operator for error propagation:**

```vela
const file = std.fs.open(path) ?? {
    log_error("Could not open {path}")
    return default_value
}

// Shorthand: propagate to caller
const data = file.read() ??

// With fallback
const config = parse_json(raw) or Config.default()
```

**Do NOT** use exception-like control flow or nested if statements for error checks.

### Testing Pattern

**Write tests inline with the code using `test` blocks:**

```vela
fn calculate_total(items: &[Item]) i32 {
    var sum: i32 = 0
    for item in items {
        sum = sum + item.value
    }
    sum
}

test "calculate_total with valid items" {
    const items = [
        Item { value: 10 },
        Item { value: 20 },
    ]
    assert_eq(calculate_total(&items), 30)
}

test "calculate_total with empty items" {
    assert_eq(calculate_total(&[]), 0)
}
```

### Memory Pattern

**Arena allocation is explicit in function signatures:**

```vela
// Function takes an arena (visible cost)
fn allocate_buffer(arena: &Arena, size: usize) &[u8] {
    arena.alloc(size) ?? return &[]
}

// Caller decides where to allocate
fn main() {
    var scratch = Arena.create()
    defer scratch.destroy()
    
    const buffer = allocate_buffer(&scratch, 1024)
    // Buffer is freed when scratch is destroyed
}
```

### Trait Patterns

**Explicit trait implementation (no implicit satisfaction):**

```vela
struct MyReader {}

// Compiler knows exactly which types implement Reader
impl Reader for MyReader {
    fn read(self: &MyReader, buf: &mut [u8]) Result<usize, IOError> {
        // Implementation
    }
}
```

---

## Design Decisions Reference

### Frequently Referenced DECs

| DEC | Topic | When to Check |
|-----|-------|---|
| [DEC-001](../docs/DEC/00.md) | Variable declarations (`const`/`var`) | Using variables, mutable bindings |
| [DEC-002](../docs/DEC/00.md) | Error propagation (`??` operator) | Error handling, result types |
| [DEC-003](../docs/DEC/00.md) | Optional fallback (`or` keyword) | Default values, Option handling |
| [DEC-006](../docs/DEC/00.md) | Inline test blocks | Writing tests |
| [DEC-008](../docs/DEC/00.md) | Result<T,E>, Option<T> | Return types, error vs. absence |
| [DEC-009](../docs/DEC/00.md) | Generic types (`<T>`) | Parameterized code |
| [DEC-011](../docs/DEC/00.md) | Effect annotations | I/O, blocking, side effects |
| [DEC-012–016](../docs/DEC/01.md) | Testing framework, annotations, struct literals | Tests, struct construction |
| [DEC-017–019](../docs/DEC/02.md) | Variable capture, closures, defer | Cleanup, closures |
| [DEC-020–024](../docs/DEC/07.md) OR [31.md](../docs/DEC/31.md) | Security, FFI safety, sandboxing | FFI, unsafe operations |
| [DEC-028–035](../docs/DEC/27.md) | Memory safety, integer semantics, compiler enforcement | Memory bugs, integer overflow |
| [DEC-036–042](../docs/DEC/04.md) | Build system, RBE, VelaOS distribution | Build config, compilation |
| [DEC-040–052](../docs/DEC/05.md) OR [25.md](../docs/DEC/25.md) | Dependency management, supply-chain security | Package management, imports |
| [DEC-053–064](../docs/DEC/13.md) | Safety-critical profiles, panic freedom, contracts | Safety constraints, assertions |

| [DEC-126](../docs/DEC/31.md) | Compiler source tree organization | File sizes, directory layout, LLM ergonomics |

**Note on conflicts**: [_REORGANIZATION_PLAN.md](../docs/DEC/_REORGANIZATION_PLAN.md) lists duplicate DECs and numbering conflicts. When in doubt, prefer the later document (higher number or filename) as it likely contains corrections. Check INDEX.md for status (ACCEPTED vs. PROPOSED).

---

### Compiler Source Organization (DEC-126)

When writing or modifying compiler source code:

- **Target 200–500 LOC per file** — agents must read entire files in one call
- **One subdirectory per compiler phase** — `lexer/`, `parser/`, `checker/`, `codegen/`, etc.
- **Split by AST node category** — `decl.vl`, `stmt.vl`, `expr.vl` consistently across phases
- **Never deeper than `src/phase/file.vl`** — one level of subdirectories only
- **File name = directory provides namespace** — use `parser/expr.vl`, not `parser/parser_expr.vl`
- **Hard limit: 800 LOC per file** — split before reaching this

---

## What to Avoid

1. **Implicit Type Conversions** — `5 + 3.14` should fail; use explicit `f64(5) + 3.14`
2. **Null Values** — Use `Option<T>` instead of `null`; check DECs on Result/Option (DEC-008)
3. **Global Mutable State** — Breaks local reasoning; pass state explicitly as parameters
4. **Inheritance Hierarchies** — Use composition via embedding or trait bounds
5. **Resource Leaks** — Use `defer` (DEC-004) for cleanup; arenas make this easier
6. **Shadowing Globals with Local Concepts** — Stick to explicit parameter passing, visible in function signatures
7. **Undefined Behavior** — Every path must have defined semantics; check DEC-028–035 for safety guarantees

---

## When Instructions Apply

These instructions apply when working on:
- **Language design** (proposing new syntax or semantics)
- **Compiler implementation** (lexer, parser, type checker, IR generation)
- **Standard library** (types, functions, traits)
- **Documentation and DECs** (design rationale, examples)
- **Code generation** — any tool that produces Vela source

They apply **less directly** to infrastructure, build automation, or ecosystem tools (though understanding the architecture helps).

---

## Two Key Entry Points for AI Agents

1. **Understanding the language**: Read [overview.md](../docs/DEC/overview.md), then [SKILL.md](../.agents/skills/vela-language/SKILL.md)
2. **Implementing a feature**: Find relevant DEC(s) in [INDEX.md](../docs/DEC/INDEX.md), read the DEC, then check SKILL.md for syntax details, then generate code following patterns above

