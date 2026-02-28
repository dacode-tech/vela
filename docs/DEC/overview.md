# DESIGN.md — Vela Language Design Decisions

## Vision

Vela is a compiled programming language designed to be **easily generated and analyzed by LLMs**, while remaining readable and productive for humans. It compiles to native code via **LLVM IR** and targets the space between Go's simplicity and Rust's safety — without the complexity overhead of either.

---

## Problem Statement: Why Existing Languages Fail LLMs

### Go (closest to the sweet spot, but...)
- Implicit interface satisfaction — you can't tell *why* a type satisfies an interface without tracing
- `nil` as a universal footgun
- Goroutine leaks are invisible in the type system
- Error handling is noisy and repetitive (`if err != nil` everywhere)

### Rust
- Semantically excellent, but syntactically hostile to generation
- Lifetime annotations, trait bounds, `where` clauses create enormous local context requirements
- LLMs hallucinate lifetime annotations constantly
- Borrow checker demands understanding of ownership flow across function boundaries

### Python
- Deceptively simple surface, enormous hidden complexity
- Duck typing prevents reasoning about code without runtime context
- Global state is everywhere
- "Simple" constructs like decorators and `__dunder__` methods have deep implicit semantics
- Scripting language — not a fit for compiled, performance-sensitive targets

### C++ / Java
- Deep inheritance hierarchies require tracing 5+ levels of overrides to understand any method
- Enormous boilerplate adds token noise without semantic signal
- C++ has pervasive undefined behavior; Java has excessive ceremony

---

## Core Design Principles

### 1. Local Reasoning Above All
Any block of code must be fully understandable **without needing global context**. Everything that affects semantics must be visible at the call site or declaration site.

### 2. Explicit Over Implicit, Always
- No implicit conversions
- No implicit constructors
- No implicit interface satisfaction
- If it affects behavior, it must be written down

### 3. Flat Composition, No Inheritance
- **Structs + Traits only**
- No `extends`, no virtual dispatch surprises
- Composition via embedding or delegation, never subclassing

### 4. Costs Are Syntactically Visible
- Heap allocation is marked
- I/O is marked
- Blocking operations are marked
- Mutation is marked
- An LLM (or human) scanning code can immediately see where expensive or side-effectful operations happen

### 5. No Undefined Behavior
Every operation has defined semantics. Integer overflow, null access, out-of-bounds — all have specified, predictable outcomes.

---

## Key Design Decisions

### Memory Model: Arena Allocation, No GC
- **No garbage collector** — deterministic performance, predictable resource usage
- **Arena-based allocation** as the primary memory management strategy
- Arenas are explicit, scoped, and visible in function signatures
- This avoids both GC pauses and Rust-style lifetime complexity
- Escape analysis can optimize stack vs. arena placement

### Error Handling: The `??` Operator Family
- Replaces Go's verbose `if err != nil` pattern
- Provides concise, composable error propagation
- Errors are values (like Go/Rust), not exceptions
- The operator family allows different error-handling strategies (propagate, default, transform) with minimal syntax

### Hints System
- A mechanism for annotating code with optimization/behavioral hints
- Hints are **advisory, not semantic** — removing all hints doesn't change program correctness
- Provides a clean channel for humans and LLMs to communicate intent to the compiler
- Examples: inlining hints, alignment hints, branch prediction hints

### Type System
- Static, strong typing
- Generics (to avoid code duplication without sacrificing type safety)
- Sum types / tagged unions for safe variant handling
- No null — use `Option<T>` or equivalent
- Explicit trait implementation (no implicit satisfaction)

### Concurrency Model
- Structured concurrency (no leaked goroutines)
- Concurrency primitives are visible in the type system
- Blocking vs. non-blocking distinguished syntactically

---

## Design Rationale Summary

| Decision | Rationale |
|---|---|
| No GC | Deterministic perf; avoids hidden runtime complexity |
| Arena allocation | Simpler than lifetimes; explicit but not burdensome |
| No inheritance | Eliminates the #1 source of "action at a distance" |
| Visible costs | LLMs can reason about performance without deep analysis |
| No UB | Every code path is analyzable; no "here be dragons" |
| `??` operators | Terse error handling without losing explicitness |
| Explicit traits | LLMs always know which types implement what |
| Hints system | Clean separation of "what it does" vs. "how to optimize it" |

---

## Target Platforms
- LLVM IR as the compilation target
- First-class support for: x86-64, ARM64 (Apple Silicon), WASM, RISC-V
- GPU compute as a stretch goal
