# COMPILER.md — Vela Compiler Architecture

## Overview

The Vela compiler translates Vela source code to **LLVM IR**, leveraging the LLVM toolchain for optimization and native code generation. The architecture prioritizes **incremental compilation** and **fast feedback loops** — critical for LLM-driven development where code is generated, compiled, and tested in rapid iterations.

---

## Compilation Pipeline

```
Vela Source → Lexer → Parser → AST → Type Check → HIR → MIR → LLVM IR → Native Code
```

### Stages

1. **Lexing / Parsing** — Vela's syntax is designed to be unambiguous and context-free, making parsing straightforward (no C++-style "is it a type or a variable?" ambiguity)
2. **AST** — Direct representation of source structure
3. **Type Checking** — Full type inference and trait resolution; all errors reported with precise source locations
4. **HIR (High-level IR)** — Desugared, fully typed representation; arena annotations resolved
5. **MIR (Mid-level IR)** — Control flow graph; borrow/arena analysis; optimization-ready
6. **LLVM IR Generation** — Direct mapping from MIR to LLVM IR
7. **LLVM Backend** — Optimization passes + native code generation

---

## Incremental Compilation

### Strategy
- **Module-level granularity** — only recompile modules whose source or dependencies changed
- **Dependency graph tracking** — fine-grained tracking of which declarations depend on which
- **Stable symbol hashing** — detect when a module's interface hasn't actually changed even if source was modified (e.g., comment-only edits)

### Cache Integration
- **ccache-compatible** — object-level caching for repeated builds
- **RBE (Remote Build Execution) ready** — designed for distributed build systems from day one
- Build artifacts are content-addressed for cache-friendly storage

### Goals
- Cold build: competitive with Go
- Warm (incremental) build: sub-second for typical single-module changes
- This is critical for LLM workflows where the generate → compile → test loop runs hundreds of times

---

## LLVM IR Mapping

### Key Mappings

| Vela Concept | LLVM IR Representation |
|---|---|
| Structs | LLVM struct types |
| Traits / vtables | Function pointer tables (explicit) |
| Arena allocation | Bump-pointer allocator intrinsics |
| Sum types | Tagged unions (i8 tag + largest variant) |
| Error propagation (`??`) | Branch + phi nodes |
| Hints | LLVM metadata / attributes |
| Concurrency primitives | Platform-specific intrinsics + LLVM atomics |

### Optimization Opportunities
- Arena allocation enables aggressive escape analysis — many "heap" allocations can be proven arena-local and lowered to stack
- Explicit mutation markers allow LLVM's alias analysis to be more aggressive
- No UB contract means the compiler can insert checks without worrying about "optimization removes my safety check" class of bugs
- Hints map directly to LLVM's existing metadata system (e.g., `!prof` for branch weights, `inlinehint`)

---

## Bootstrapping Plan

### Phase 1 — Bootstrap Compiler (in Go or Rust)
- Implement a minimal Vela compiler in an existing language
- Covers core syntax, type checking, and LLVM IR generation
- Does not need to be fast or complete — just correct enough to compile Vela's own standard library

### Phase 2 — Self-Hosting
- Rewrite the compiler in Vela itself
- Use the bootstrap compiler to compile the self-hosted version
- Validate correctness by ensuring the self-hosted compiler produces identical output

### Phase 3 — Production Compiler
- Optimize the self-hosted compiler
- Add incremental compilation, caching, IDE support (LSP)
- Performance tuning and platform-specific optimizations

---

## Tooling Considerations

### LSP (Language Server Protocol)
- First-class LSP support from day one
- LLMs benefit from the same APIs as IDEs — type information, go-to-definition, diagnostics
- LSP responses must be fast enough for LLM tool-use loops

### Error Messages
- Errors should be **machine-parseable** (structured JSON output mode)
- Also human-readable with source spans and suggestions
- Error messages include enough context for an LLM to fix the issue without re-reading the entire file

### Formatter
- Canonical formatting (like `gofmt`) — one true style
- Eliminates formatting debates and reduces diff noise
- LLM-generated code is always correctly formatted by running the formatter

---

## Build System Integration
- Native module system with explicit imports (no header files)
- Build configuration in Vela itself (no separate build language)
- Reproducible builds by default
- Content-addressed artifact storage for CI/CD caching
