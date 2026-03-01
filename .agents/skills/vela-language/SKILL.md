---
name: vela-language
description: Vela programming language specification, syntax, semantics, and code generation reference. Use when writing, reviewing, analyzing, or generating Vela (.vl) source code — including types, functions, structs, traits, error handling, concurrency, memory management, annotations, testing, and build configuration.
---

# Vela Language — Complete Reference for Code Generation

## Language Identity

- **Name:** Vela
- **File extension:** `.vl`
- **Paradigm:** Compiled, statically typed, imperative with functional influences
- **Backend:** LLVM IR → native code, WASM, bare-metal
- **Design goal:** Optimized for LLM code generation and analysis while remaining productive for humans
- **Positioning:** Simpler than Rust, safer than Go, more analyzable than Python

### Core Principles

1. **Local reasoning** — any block is understandable without global context
2. **Explicit over implicit** — no implicit conversions, constructors, or interface satisfaction
3. **Flat composition** — structs + traits only, no inheritance
4. **Visible costs** — allocation, I/O, blocking, mutation are syntactically marked
5. **No undefined behavior** — every operation has defined semantics

---

## Syntax Fundamentals

- **Newline-terminated statements** — no semicolons (DEC-010)
- **Block scoping** with braces `{}`
- **One canonical formatting** — built-in formatter (`vela fmt`)
- **Keyword-rich, symbol-light** — readable keywords over sigils

### Comments

```
// Single-line comment (preferred)

/* Multi-line comment — nestable */
/*
    Outer
    /* Inner nests correctly */
    Still outer
*/
```

### String Literals

```
// Normal string — escapes and interpolation
const greeting = "Hello, {name}!"

// Multi-line string — triple-quoted, auto-dedent
const query = """
    SELECT name, age
    FROM users
    WHERE active = true
    """

// Raw string — no escapes, no interpolation
const pattern = r"\d{3}-\d{4}"
const path = r"C:\Users\admin"

// Multi-line raw string
const block = r"""
    No \escapes \here.
    No {interpolation} either.
    """
```

---

## Variable Declarations (DEC-001)

Use `const` for immutable bindings, `var` for mutable bindings. `mut` is reserved for mutable *references* only.

```
const name = "Vela"                // immutable binding, type inferred
const pi: f64 = 3.14159           // immutable with explicit type

var counter: i32 = 0              // mutable binding
counter = counter + 1             // reassignment OK

// References
fn read(data: &Config) { ... }              // shared, read-only reference
fn update(data: &mut Config) { ... }        // exclusive, mutable reference
```

---

## Type System

### Primitive Types

| Category | Types |
|----------|-------|
| Signed integers | `i8`, `i16`, `i32`, `i64` |
| Unsigned integers | `u8`, `u16`, `u32`, `u64` |
| Floats | `f32`, `f64` |
| Other | `bool`, `string`, `byte` |

### No Null — `Option<T>` and `Result<T, E>` (DEC-008)

```
fn parse(input: string) -> Result<Config, ParseError> { ... }
fn find(haystack: string, needle: string) -> Option<u64> { ... }
```

### Generics with Constraints (DEC-009)

```
fn max<T: Comparable>(a: T, b: T) -> T {
    return if a > b { a } else { b }
}

struct HashMap<K: Hashable + Eq, V> {
    // ...
}
```

### Explicit Uninitialized — `undefined` (DEC-007)

```
var buffer: [1024]u8 = undefined      // deliberately uninitialized
// Debug builds: reads trigger runtime error (memory poisoned with 0xAA)
```

---

## Structs and Methods (DEC-005, DEC-016)

Inherent methods live inside the struct body. Trait implementations use separate `impl` blocks.

```
pub struct Point {
    x: f64
    y: f64

    pub fn new(x: f64, y: f64) -> Point {
        return Point { x: x, y: y }
    }

    pub fn distance(self, other: Point) -> f64 {
        const dx = self.x - other.x
        const dy = self.y - other.y
        return math.sqrt(dx * dx + dy * dy)
    }
}
```

### Struct Literals — Defaults, Spread, Shorthand

```
pub struct Config {
    host: str = "localhost"       // field default
    port: u16 = 5432
    max_conn: u32 = 10
    tls: bool = false
}

const c = Config{ tls: true }             // other fields use defaults
const c2 = Config{ ...c, port: 5433 }    // spread operator
const host = "db.prod.internal"
const c3 = Config{ host, tls: true }     // shorthand: host: host
```

---

## Traits

```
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
- All trait implementations are explicit and searchable
- Struct embedding for composition

---

## Error Handling

### The `??` Operator Family (DEC-002) — for `Result<T, E>`

```
// Propagate error to caller
const text = read_file(path)??

// Provide fallback on error
const text = read_file(path) ?? "default content"

// Transform error before propagating
const parsed = parse_toml(text) ?? |e| ConfigError.from(e)
```

### The `or` Keyword (DEC-003) — for `Option<T>`

```
const name: Option<string> = get_nickname(user)

const display = name or "Anonymous"                              // fallback
const color = theme.primary or theme.secondary or Color.black()  // chain

match name {
    Some(n) => greet(n)
    None => greet("stranger")
}
```

### `defer` and `errdefer` (DEC-004)

```
fn process(arena: &Arena, path: string) -> Result<Data> {
    var file = open(path)??
    defer file.close()                 // runs at scope exit (any reason)

    var conn = connect(host)??
    errdefer conn.abort()              // runs ONLY if scope exits with Err(...)
    errdefer |e| log_error(e)          // can capture the error

    const data = read_all(file)??
    conn.send(data)??
    return Ok(conn.result())
}
// Defers run in reverse declaration order (LIFO)
```

---

## Effect Annotations (DEC-011)

Side effects are syntactically marked on function signatures.

```
io fn save(data: &Data, path: string) -> Result<()>
alloc fn create_buffer(arena: &Arena, size: u64) -> Result<Buffer>
async fn fetch(url: string) -> Result<Response>
blocking fn read_stdin() -> Result<string>
no_panic fn calculate_pid(setpoint: f64, measured: f64) -> f64
```

- Compiler enforces: a non-`io` function cannot call an `io` function
- Callers see costs from the signature alone

---

## Memory Model — Arena Allocation, No GC

### Arena-Based Allocation

```
fn process(arena: &Arena) -> Result<Data> {
    const items = arena.alloc(List<Item>.new())
    // items live as long as the arena
}
```

### Four-Layer Architecture

```
Layer 3: User Code       — arena.alloc(T), bump pointer, O(1)
Layer 2: Arena Impl      — requests chunks (64KB–2MB) from Layer 1
Layer 1: System Allocator — VelaAlloc (default, pure Vela) or extern mimalloc/jemalloc
Layer 0: OS / Platform   — mmap (OS), static pool (bare-metal), memory.grow (WASM)
```

- No garbage collector — deterministic performance
- Compiler performs escape analysis: values that don't escape are stack-allocated
- Arena annotation is the "default heap" — explicit but lightweight

### `Secret<T>` — Sensitive Data (DEC-030)

```
const password = Secret<string>.new(read_password())

// Must enter explicit expose block to read:
const hash = password.expose(|plaintext| {
    return hash_password(plaintext)
})

// Cannot be printed or logged:
// print("{password}")       — COMPILE ERROR
log.info("pw: {password.redacted()}")  // prints "[REDACTED]"
```

- Compiler emits volatile zeroing on drop (survives -O3, LTO)
- Moves zero the source location
- `mlock` by default to prevent swapping to disk

---

## Integer Arithmetic (DEC-029)

Default `+` is always safe (panics in debug, traps in release). Explicit operators for other behaviors:

| Operator | Behavior | Example |
|----------|----------|---------|
| `+` `-` `*` | Default — panic/trap on overflow | `a + b` |
| `+%` `-%` `*%` | Wrapping (two's complement) | `a +% b` |
| `+?` `-?` `*?` | Checked — returns `Result<T, OverflowError>` | `(a +? b)??` |
| `+\|` `-\|` `*\|` | Saturating — clamps to min/max | `a +\| b` |

```
const wrapped = a +% b                    // wrapping add
const checked = (a +? b)??                // propagate overflow as error
const safe = (a +? b) ?? 0               // fallback to 0 on overflow
const sat = a +| b                        // saturating add
```

Division by zero always panics. Shift by >= bit width always panics.

---

## Bounds Checking (DEC-028)

All array/slice indexing is bounds-checked by default. Compiler elides checks when provably safe.

```
const arr: [4]i32 = [10, 20, 30, 40]
const first = arr[0]                     // constant index — compile-time check, no runtime cost
const boom = arr[4]                      // COMPILE ERROR: index 4 out of bounds

fn get(arr: &[i32], i: u64) -> i32 {
    return arr[i]                         // runtime bounds check inserted
}

// Fallible access:
const maybe = arr.get(i)                 // returns Option<&i32>
const val = arr.get(i) or 0             // with fallback

// Compiler elides checks in safe patterns:
for i in 0..arr.len() { arr[i] }        // i < len proven → no check
for val in arr { process(val) }          // iterator — always valid

// Advisory skip for hot loops (debug builds still check):
@hint(unchecked)
sum = sum + data[i * cols + j]
```

---

## Hints System

Advisory annotations that don't affect correctness — removing all hints produces identical behavior.

```
@hint(inline)
fn add(a: i32, b: i32) -> i32 {
    return a + b
}

@hint(likely)
if condition {
    // fast path
}

@hint(unchecked)      // advisory: skip bounds check in fast-release builds
data[index]
```

---

## Concurrency

### Async/Await — Stackless Coroutines (DEC-020, DEC-021)

```
async fn fetch_data(url: string) -> Result<Data, NetError> {
    const response = http.get(url) await??          // postfix await
    const body = response.read_body() await??
    return Ok(parse(body)??)
}

// Chained: reads left-to-right
const data = client.get(url) await??.json() await??

// Calling without await returns Task<T>
const task = fetch(url)              // Task<Response>, not yet executed
const response = fetch(url) await    // suspends, gets Response
```

### Structured Concurrency — `taskgroup` (DEC-022)

All tasks are scoped — no orphaned tasks, no leaked goroutines.

```
async fn fetch_all(urls: &List<string>) -> Result<List<Response>> {
    const responses = taskgroup |group| {
        for url in urls {
            group.spawn(async {
                return fetch(url) await
            })
        }
    } await

    return Ok(responses)
}

// Race pattern — first to complete wins:
const result = taskgroup |group| {
    group.spawn(fetch(url))
    group.spawn(async {
        sleep(Duration.ms(500)) await
        return Err(Error.timeout())
    })
    group.race()
} await
```

- `spawn` requires a `taskgroup` scope — no free-floating spawn
- Cancellation is cooperative (checked at `await` points)
- `defer` blocks still run on cancellation

### Typed Channels with `select` (DEC-023)

```
const ch = Channel<Message>.bounded(arena, 32)

// Send/receive
ch.send(msg) await??
const msg = ch.recv() await??

// Select multiplexing
select {
    msg from priority => handle_priority(msg) await??
    msg from input => handle_normal(msg) await??
    _ from done => return Ok(())
    timeout Duration.secs(30) => return Err(Error.timeout())
}
```

### Variable Capture in Closures (DEC-017)

- **Borrow by default** when closure doesn't outlive captured data
- **Copy** automatic for `Copy` types (`i32`, `f64`, `bool`, etc.)
- **Move** explicit with `move { ... }` or selective `move(var1, var2) { ... }`

```
// Scoped tasks borrow safely — taskgroup guarantees parent outlives children
taskgroup |group| {
    for url in urls {
        group.spawn(async {
            fetch(url, config) await??    // url, config borrowed — safe
        })
    }
} await??

// Explicit move when ownership transfer is needed
const handler = move |request: &Request| -> Response {
    return process(request, &config)   // config owned by closure
}

// Selective move
const task = move(config, name) async {
    // config, name — moved in; logger — still borrowed
    logger.log("Starting {name}")
}
```

### Pluggable Executor (DEC-024)

```
@executor(native.multi_thread, workers: 4)
io async fn main() -> Result<()> { ... }

@executor(wasm.event_loop)
io async fn main() -> Result<()> { ... }

@executor(bare_metal.interrupt)
io async fn main() -> Result<()> { ... }
```

---

## Annotation System (DEC-012)

Typed, compile-time-validated metadata on fields, structs, enums, and functions.

```
// Library defines the annotation schema
pub annotation json {
    name: str = ""
    omit_empty: bool = false
    skip: bool = false
}

pub annotation json for struct {
    rename_all: str = ""
    deny_unknown: bool = false
}

// User applies annotations
#[json for struct { rename_all: "camelCase" }]
pub struct User {
    #[json{ name: "id" }, db{ column: "user_id", primary: true }]
    id: u64

    #[json{ omit_empty: true }]
    display_name: str
}
```

- Validated at parse time against the schema — typos are compile errors
- Zero runtime cost — all processing at compile time
- No proc macros or separate crates needed

---

## Testing (DEC-006, DEC-013)

### Three-Tier Test Architecture

| File pattern | Scope | Importable by other packages' tests |
|---|---|---|
| `test` blocks in `*.vl` | File-private | No |
| `*.test.vl` | Exportable test fixtures | Yes |
| `*_test.vl` | Same-package tests | No |

### Test Syntax

```
// Inline test block
fn add(a: i32, b: i32) -> i32 {
    return a + b
}

test "basic addition" {
    assert_eq(add(2, 3), 5)
    assert_eq(add(-1, 1), 0)
}

// Table-driven tests
test "parse_int" for [input, expected] in [
    ["42",    ok(42)],
    ["0xff",  ok(255)],
    ["abc",   err(ParseError)],
] {
    assert_eq(parse_int(input), expected)
}

// Setup/teardown via context blocks
test "db query" with setup_db() -> ctx {
    const rows = ctx.query("SELECT 1")
    assert rows.is_ok()
}   // ctx.drop() called automatically

// Async tests
test "fetch" async {
    const r = await fetch("/api/health")
    assert_eq(r.status, 200)
}

// Benchmarks
bench "serialize_user" {
    const _ = json.encode(&sample_user)
}
```

### Compiler-Guided Fuzzing (DEC-014)

```
fuzz "json roundtrip" (user: User) {
    const encoded = json.encode(&user)
    const decoded = json.decode<User>(encoded)??
    assert_eq(user, decoded)
}

// Adversarial fuzzing — deliberately violates constraints
fuzz "validation rejects bad input" (req: CreateUserRequest) adversarial {
    const result = create_user(req)
    match result {
        ok(_) => {}
        err(ValidationError) => {}
        err(other) => fail(f"unexpected error: {other}")
    }
}
```

---

## Trust Tiers and Safety (DEC-025)

Tiered `@trust` with mandatory reason strings — replaces binary `unsafe`.

```
// Level 0: Safe Vela (default — no annotation)

// Level 1: internal — stdlib building blocks
@trust(internal)
unsafe("constructing Bytes from arena pointer with known length") {
    Bytes.from_raw_parts(ptr, len)
}

// Level 2: syscall — OS kernel calls
@trust(syscall)
unsafe("linux read() on validated fd") {
    syscall3(SYS_READ, fd.raw(), buf.ptr() as u64, buf.len() as u64)
}

// Level 3: ffi — foreign native code
@trust(ffi)
unsafe("libpng: png_decode reads from bounded input buffer") {
    png_decode(src.ptr(), src.len(), &mut out_ptr, &mut out_len)
}
```

Auditable with `vela audit --security` and `vela audit --unsafe-reasons`.

---

## FFI — Foreign Function Interface (DEC-037)

```
@extern("C", lib: "sqlite3")
fn sqlite3_open(filename: *const byte, db: *mut *Sqlite3) -> i32

// Safe wrapper with arena integration
pub io fn open_db(arena: &Arena, path: string) -> Result<DB, DbError> {
    const c_path = arena.alloc_cstr(path)
    @trust(ffi)
    unsafe("sqlite3_open writes to db pointer") {
        sqlite3_open(c_path, &mut db_ptr)
    }
    return Ok(DB.from_raw(db_ptr, arena))
}
```

Type mapping: `i32` ↔ `int32_t`, `*const T` ↔ `const T*`, `*mut T` ↔ `T*`, `*opaque` ↔ `void*`.

Binding generator: `vela bind sqlite3.h --lib sqlite3 --out ext/sqlite3.vl`

---

## Module System

```
// One file = one module (or explicit module declarations)
// Visibility: pub for public, private by default
// No circular dependencies

pub fn public_api() { ... }
fn internal_helper() { ... }

// Imports
use std.collections { HashMap, HashSet }
use db.mock { mock_db_with_users }
```

### Platform-Specific Code

```
@platform(os: "linux", arch: "amd64 | arm64")
module std.os.file_impl
```

---

## Safety-Critical Features (DEC-077–088)

### Panic Freedom

```
no_panic fn calculate_pid(setpoint: f64, measured: f64, kp: f64) -> f64 {
    const error = setpoint - measured
    return kp * error              // no panicking operations
}

// Compiler rejects:
no_panic fn bad(data: &[u8]) -> u8 {
    return data[0]   // ERROR: index operation can panic
    // Fix: data.get(0) or 0
}
```

### Contracts (DEC-080)

```
fn sqrt(x: f64) -> f64
    requires x >= 0.0
    ensures result >= 0.0
{
    // ...
}
```

### Range Types (DEC-079)

```
type Pressure = u16 in 0..4095
type Temperature = i16 in -40..125
```

### Safety Profiles (DEC-078)

```
@safety(sil4)          // auto-enforces: no_panic, bounded loops, etc.
module flight_controller
```

---

## Match — Exhaustive Pattern Matching (DEC-034)

```
match value {
    Some(n) => process(n)
    None => handle_missing()
}

// All variants must be covered — compiler error otherwise
// Unused Result is a compile error (DEC-035)
```

---

## Build & Project Structure

### File Conventions (DEC-015)

| Pattern | Purpose |
|---------|---------|
| `*.vl` | Source files |
| `*_test.vl` | Local test files |
| `*.test.vl` | Exportable test fixtures |
| `vela.mod` | Module manifest (TOML) |
| `vela.lock` | Lockfile |
| `.velaconfig` | Build configuration |

### Build Commands

```sh
vela build                     # build for native target
vela build -t linux_arm64      # cross-compile
vela test                      # run tests + short fuzz (1000 iters)
vela test --fuzz -t 60         # fuzz for 60 seconds per target
vela fmt                       # format all code (canonical style)
vela audit --security          # audit trust tiers and unsafe blocks
vela bind header.h --lib name  # generate FFI bindings
```

### Build Profiles

```
build {
    profile "debug" {
        overflow: "panic"
        bounds_violation: "panic"
    }
    profile "release" {
        overflow: "trap"
        bounds_violation: "panic"
    }
    profile "fast" {
        overflow: "wrap"
        bounds_violation: "panic"
    }
}
```

---

## Key Non-Features (Intentionally Omitted)

| Omitted | Reason |
|---------|--------|
| Garbage collection | Non-deterministic; hides costs |
| Inheritance / subclassing | Action-at-a-distance |
| Implicit conversions | Invisible semantics |
| Exceptions | Non-local control flow |
| Null | Use `Option<T>` |
| Macros (initially) | Adds a second language |
| Operator overloading (initially) | Hides costs |
| Undefined behavior | Unanalyzable |
| Semicolons | Unnecessary token overhead |
| Unscoped spawn | Leads to leaked tasks |

---

## Complete Example: HTTP Server Handler

```
pub struct User {
    #[json{ name: "id" }, db{ column: "user_id", primary: true }]
    id: u64

    #[json{ omit_empty: true }]
    name: str

    #[json{ omit_empty: true }]
    email: str
}

io async fn handle_get_user(
    arena: &Arena,
    db: &Database,
    request: &Request,
) -> Result<Response, ApiError> {
    const user_id = request.param("id") or return Err(ApiError.bad_request("missing id"))
    const parsed_id = parse_u64(user_id) ?? |e| ApiError.bad_request(e.message())

    const user = db.query_one<User>(
        "SELECT * FROM users WHERE id = ?",
        [parsed_id],
    ) await ?? |e| ApiError.from_db(e)

    const body = json.encode(arena, &user)??
    return Ok(Response.json(200, body))
}

test "handle_get_user returns user" async with test_server() -> ctx {
    const resp = ctx.get("/users/42") await??
    assert_eq(resp.status, 200)
    const user = json.decode<User>(resp.body)??
    assert_eq(user.id, 42)
}
```

---

## Design Decision Reference

All decisions are documented in the `docs/DEC/` directory as numbered DECs (DEC-001 through DEC-126).
See `docs/DEC/INDEX.md` for the full index with status (ACCEPTED / PROPOSED).
See `docs/DEC/skills.md` for a condensed quick-reference.
See `docs/DEC/overview.md` for the language vision and design rationale.

### Compiler Source Organization (DEC-126)

When writing or modifying **compiler** source code (stage1/stage2), follow these conventions:

- **200–500 LOC per file** — the sweet spot for agent `read_file` calls; hard limit 800 LOC
- **One subdirectory per compiler phase** — `lexer/`, `parser/`, `checker/`, `codegen/`, `ast/`, `types/`, `diagnostic/`
- **Consistent split by AST node category** — `decl.vl`, `stmt.vl`, `expr.vl` appear in parser/, checker/, and codegen/
- **Max depth: `src/phase/file.vl`** — one level of subdirectories, no deeper nesting
- **Directory = namespace** — use `parser/expr.vl` not `parser/parser_expr.vl`
- **Module mapping** — `src/parser/expr.vl` → `use parser.expr { parse_expression }`

Reference layout for stage 2:

```
src/
├── main.vl                 # CLI driver
├── token/token.vl          # Token types, keyword table
├── lexer/                  # lexer.vl, string.vl, number.vl
├── ast/                    # decl.vl, stmt.vl, expr.vl, type_expr.vl
├── parser/                 # parser.vl, decl.vl, stmt.vl, expr.vl, type_expr.vl, pattern.vl
├── types/                  # types.vl, display.vl, builtin.vl
├── checker/                # checker.vl, decl.vl, stmt.vl, expr.vl, resolve.vl, generics.vl
├── codegen/                # codegen.vl, decl.vl, stmt.vl, expr.vl, intrinsics.vl
├── mir/                    # mir.vl, builder.vl, analysis.vl
├── optimize/               # passes.vl, dead_code.vl, inline.vl
├── driver/                 # incremental.vl, cache.vl, parallel.vl
├── diagnostic/             # diagnostic.vl, report.vl, span.vl
└── lsp/                    # server.vl, completion.vl, diagnostics.vl, hover.vl
```

See `docs/DEC/31.md` for full rationale, alternatives considered, and migration path.