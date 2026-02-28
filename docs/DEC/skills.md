# SKILLS.md — Vela Language Specification Summary

> This document serves as a quick-reference spec for the Vela programming language.
> It is designed to be used as **project knowledge** so that every conversation in this project starts with full context.

---

## Language Identity

- **Name:** Vela
- **Paradigm:** Compiled, statically typed, imperative with functional influences
- **Target:** LLVM IR → native code
- **Design goal:** Optimized for LLM code generation and analysis while remaining productive for humans
- **Positioning:** Simpler than Rust, safer than Go, more analyzable than Python

---

## Syntax Principles

- **Unambiguous, context-free grammar** — no parsing requires type information
- **One canonical formatting** — built-in formatter, no style debates
- **Keyword-rich, symbol-light** — prefer readable keywords over cryptic sigils where possible
- **No semicolons** (newline-terminated statements)
- **Block scoping** with braces `{}`

---

## Type System

- **Static, strong typing** with type inference where unambiguous
- **No null** — use `Option<T>` for optional values
- **Sum types** (tagged unions) for variant data
- **Generics** with explicit constraints
- **Explicit trait implementation** — a type implements a trait only with a visible `impl` block
- **No subtyping / inheritance** — composition only

### Primitive Types
- Integers: `i8`, `i16`, `i32`, `i64`, `u8`, `u16`, `u32`, `u64`
- Floats: `f32`, `f64`
- `bool`, `string`, `byte`

---

## Structs and Traits

```
struct Point {
    x: f64
    y: f64
}

trait Drawable {
    fn draw(self, canvas: &Canvas)
}

impl Drawable for Point {
    fn draw(self, canvas: &Canvas) {
        canvas.pixel(self.x, self.y)
    }
}
```

- No inheritance, no `extends`
- Struct embedding for composition
- All trait implementations are explicit and searchable

---

## Memory Model

### Arena Allocation
- **No garbage collector**
- Primary allocation strategy: **arenas** (bump-pointer allocators)
- Arenas are explicit, scoped, and visible in signatures

```
fn process(arena: &Arena) -> Result<Data> {
    let items = arena.alloc(List<Item>.new())
    // items live as long as the arena
}
```

### Stack vs. Arena
- Compiler performs escape analysis
- Values that don't escape are stack-allocated automatically
- Arena annotation is the "default heap" — explicit but lightweight

---

## Error Handling

### Errors Are Values
- No exceptions, no panics (except for true program bugs)
- Functions that can fail return `Result<T, E>`

### The `??` Operator Family
- `??` — propagate error to caller (like Rust's `?` but more composable)
- `?? default` — provide a fallback value on error
- `?? |err| transform(err)` — transform the error before propagating

```
fn load_config(path: string) -> Result<Config, Error> {
    let text = read_file(path)??
    let parsed = parse_toml(text) ?? |e| ConfigError.from(e)
    return Ok(parsed)
}
```

---

## Visible Costs

Side effects and costs are **syntactically marked**:

- `mut` — mutable bindings / references
- `io` — functions performing I/O
- `alloc` — functions that allocate on an arena/heap
- `async` / `blocking` — concurrency annotations

```
io fn save(data: &Data, path: string) -> Result<(), IoError> {
    // Caller knows this does I/O just from the signature
}
```

---

## Hints System

Hints are **advisory annotations** that don't affect correctness:

```
@hint(inline)
fn add(a: i32, b: i32) -> i32 {
    return a + b
}

@hint(likely)
if condition {
    // fast path
}
```

- Removing all hints produces identical program behavior
- Hints map to LLVM metadata/attributes
- Provide a clean channel for optimization intent

---

## Concurrency

- **Structured concurrency** — no orphaned tasks
- Concurrency primitives visible in the type system
- `async` / `await` for non-blocking operations
- `blocking` keyword for operations that may block
- Channel-based communication between concurrent tasks

---

## Module System

- Explicit imports, no header files
- One file = one module (or explicit module declarations)
- Visibility is explicit: `pub` for public, private by default
- No circular dependencies

---

## Key Non-Features (Intentionally Omitted)

| Omitted Feature | Reason |
|---|---|
| Garbage collection | Non-deterministic; hides costs |
| Inheritance / subclassing | Action-at-a-distance; hierarchy tracing |
| Implicit conversions | Invisible semantics |
| Exceptions | Non-local control flow; hard to reason about |
| Null | Billion-dollar mistake; use `Option<T>` |
| Macros (initially) | Adds a second language to learn; defer to later |
| Operator overloading (initially) | Hides costs; `+` might allocate |
| Undefined behavior | Unanalyzable; compiler can "optimize" away safety |

---

## Compilation Quick Facts

- **Backend:** LLVM IR
- **Build speed target:** Go-competitive cold builds, sub-second incremental
- **Output:** Native binaries, WASM, or library artifacts
- **Formatter:** Built-in, canonical (like `gofmt`)
- **Error output:** Structured JSON mode for LLM consumption + human-readable mode
- **LSP:** First-class support for IDE and LLM tool-use integration
