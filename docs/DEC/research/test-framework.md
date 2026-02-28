# Vela Design Proposal: Test Framework & Struct Encoding

## Part 1: Test Framework

### Problem Analysis

| Approach | Pros | Cons |
|----------|------|------|
| Go `_test.go` | Clear separation, same-package access | Test helpers not exportable, duplicated mocks across repos |
| Rust `#[cfg(test)]` inline | Tests live next to code, good locality | Clutters source, mocks still not reusable cross-crate |
| Rust `tests/` dir | Integration test separation | No access to private internals |

**Key insight**: Neither Go nor Rust solves the *mock reusability* problem well. Go resorts to `testutil` packages or `_test.go` helpers that can't be imported. Rust uses `dev-dependencies` but has no convention for exporting fixtures.

### Proposed Design: Dual-Mode Testing with Exportable Fixtures

Vela introduces **three test contexts** with a single, clean mechanism:

```
// ── file: db/connection.vl ──

pub struct Pool {
    host: str
    port: u16
    max_conn: u32
}

pub fn connect(cfg: Pool) -> Result<Conn, Error> {
    // production logic
}

// Inline unit tests — compiled only under `vela test`
// Have access to private items in this file (like Rust)
test "connect validates port range" {
    let p = Pool{ host: "localhost", port: 0, max_conn: 5 }
    assert connect(p).is_err()
}
```

```
// ── file: db/mock.test.vl ──
// The `.test.vl` extension means:
//   • stripped from production builds (like Go _test.go)
//   • BUT importable by downstream test code (unlike Go)

pub struct MockPool {
    calls: vec<str>
}

pub fn mock_pool() -> MockPool {
    MockPool{ calls: vec[] }
}

// Can also hold test helpers, builders, fakers
pub fn seed_users(pool: &MockPool, n: u32) -> vec<User> {
    (0..n).map(|i| User{ id: i, name: f"user_{i}" }).collect()
}
```

```
// ── file: api/handler_test.vl ──  (consumer in another library)
// This is a test-only file in the `api` package

use db.mock { mock_pool, seed_users }  // ✅ imports from db's .test.vl

test "list_users returns seeded data" {
    let pool = mock_pool()
    let users = seed_users(&pool, 3)
    let resp = handle_list_users(&pool)
    assert resp.status == 200
    assert resp.body.len() == 3
}
```

### File Convention Summary

| Pattern | Visibility | Shipped in binary | Can import from other pkgs |
|---------|-----------|-------------------|---------------------------|
| `*.vl` inline `test` blocks | file-private access | ❌ | ❌ (local only) |
| `*.test.vl` | pub items importable by tests | ❌ | ✅ by other `*.test.vl` or `*_test.vl` |
| `*_test.vl` | same-package test files | ❌ | ❌ (local only, like Go) |

### Resolution Rules

```
vela build   → ignores all test blocks, .test.vl, _test.vl
vela test    → includes everything
```

When a dependency is pulled in:
- Production code sees only `*.vl` pub items
- Test code additionally sees `*.test.vl` pub items from dependencies

This is implemented via a **test export graph** — a parallel dependency resolution that
only activates during `vela test`. No runtime cost, no binary bloat.

### Test Syntax Details

```
// Simple test
test "name" { ... }

// Table-driven (Go-style, very LLM-friendly — minimal boilerplate)
test "parse_int" for [input, expected] in [
    ["42",  ok(42)],
    ["abc", err(ParseError)],
    ["",    err(ParseError)],
] {
    assert parse_int(input) == expected
}

// Setup/teardown via blocks
test "db operations" with setup() -> ctx {
    // ctx is available here
    assert ctx.query("SELECT 1").is_ok()
}  // ctx.drop() called automatically

// Async test
test "fetch data" async {
    let r = await fetch("/api/data")
    assert r.status == 200
}

// Benchmark (replaces separate bench frameworks)
bench "connect" {
    let _ = connect(default_cfg())
}
```

---

## Part 2: Struct Literals & Encoding Annotations

### Problem Analysis

Go's struct tags are powerful but stringly-typed:
```go
type User struct {
    Name  string `json:"name" xml:"userName" db:"user_name,not_null"`
}
```
- ✅ Multiple formats at once, inline with field
- ❌ No compile-time validation, typos silently ignored
- ❌ Awkward raw string syntax, hard to read at scale

### Proposed Design: Annotation Blocks

Vela uses **typed annotations** that are:
- Defined by external libraries (not hardcoded in the language)
- Checked at compile time (library provides the annotation schema)
- Token-efficient and scannable

```
// ── Library defines annotation schemas ──
// (in a `json` library somewhere)

pub annotation json {
    name: str = ""        // "" means "use field name as-is"
    omit_empty: bool = false
    skip: bool = false
}

// (in an `sql` library)
pub annotation db {
    column: str = ""
    primary: bool = false
    nullable: bool = false
    default: str = ""
}
```

```
// ── User code: annotate structs ──

use json
use db

pub struct User {
    #[json{ name: "id" }, db{ column: "user_id", primary: true }]
    id: u64

    #[json{ omit_empty: true }, db{ column: "user_name" }]
    name: str

    #[json{ skip: true }, db{ nullable: true }]
    password_hash: str

    #[db{ default: "now()" }]
    created_at: Time
}
```

### Struct Literal Population (Go-like ease)

```
// Full literal — fields in any order, all required unless defaulted
let u = User{
    id: 1,
    name: "alice",
    password_hash: "abc123",
    created_at: Time.now(),
}

// Partial with defaults (struct must declare defaults)
pub struct Config {
    host: str = "localhost"
    port: u16 = 5432
    max_conn: u32 = 10
    tls: bool = false
}

let c = Config{ tls: true }  // rest use defaults

// Spread/update syntax (like Rust's `..` but cleaner)
let c2 = Config{ ...c, port: 5433 }

// Nested inline (no separate constructor needed)
let req = Request{
    url: "https://api.example.com",
    headers: Headers{
        content_type: "application/json",
        auth: f"Bearer {token}",
    },
    body: json.encode(payload),
}
```

### How Encoding Works at Runtime

The `annotation` keyword generates compile-time metadata accessible via a
standard trait. Libraries implement encoding against this trait:

```
// The json library provides:
pub fn encode<T: json.Annotated>(val: &T) -> str { ... }
pub fn decode<T: json.Annotated>(raw: str) -> Result<T, Error> { ... }

// Usage is trivial
let s = json.encode(&user)
let u = json.decode<User>(raw_json)?
```

The compiler generates the `json.Annotated` impl automatically when `#[json{...}]`
annotations are present — zero boilerplate for the user.

### Why This Is LLM-Friendly

1. **Annotations are structured, not strings** — an LLM can generate `#[json{ name: "x" }]`
   far more reliably than `\`json:"x"\`` with correct escaping
2. **Compile-time checking** — if an LLM generates `#[json{ nme: "x" }]`, the compiler
   catches the typo immediately; Go silently ignores it
3. **Consistent syntax** — every annotation follows the same `#[lib{ key: val }]` pattern,
   easy for an LLM to learn once and apply everywhere
4. **Token-efficient** — `#[json{name:"id"}]` is 8 tokens vs Go's backtick-wrapped
   tag string which tokenizes poorly

---

## Summary of Decisions

| Feature | Decision | Rationale |
|---------|----------|-----------|
| Inline tests | `test "name" { }` blocks in `.vl` files | Locality, minimal syntax |
| Exportable mocks | `*.test.vl` files — pub in test graph | Solves the mock-reuse problem |
| Local-only tests | `*_test.vl` files | Go-style separation when preferred |
| Table tests | `test for [..] in [..]` | Eliminates boilerplate, very LLM-friendly |
| Struct literals | Go-like `Type{ field: val }` + defaults + spread | Familiarity, ease of use |
| Encoding annotations | `#[lib{ key: val }]` — defined by libraries | Type-safe, extensible, token-efficient |
| Encoding impls | Auto-generated trait impls from annotations | Zero boilerplate for users |
