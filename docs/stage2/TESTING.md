# Stage 2 — Testing Strategy

---

## 1. Test Categories

### Category A: Compiler Tests

Tests for the compiler itself — does it correctly compile Vela source code?

| Subcategory | What It Tests | Format |
|-------------|--------------|--------|
| **Lexer** | Token stream from source | Input `.vl` → expected token list |
| **Parser** | AST structure | Input `.vl` → expected AST (or parse error) |
| **Checker** | Type checking accept/reject | Input `.vl` → expected diagnostics |
| **Codegen** | Generated IR correctness | Input `.vl` → expected IR patterns |
| **Error messages** | Diagnostic formatting | Input `.vl` → snapshot of error output |
| **End-to-end** | Compile + run + check output | `// EXPECT: <line>` comments |

### Category B: Runtime Tests

Tests for the runtime and standard library.

| Subcategory | What It Tests | Format |
|-------------|--------------|--------|
| **Unit** | Individual stdlib functions | Inline `test` blocks |
| **Integration** | Cross-module interactions | `*_test.vl` files |
| **Fixtures** | Reusable test helpers | `*.test.vl` files |
| **Platform** | Platform-specific behavior | `@platform` guarded tests |

### Category C: Cross-Compilation Tests

Tests that verify correct code generation for non-host targets.

| Subcategory | Method | Targets |
|-------------|--------|---------|
| **Smoke** | Cross-compile + link (no run) | All tier 2–3 targets |
| **QEMU** | Cross-compile + run in emulator | ARM, RISC-V |
| **WASM** | Cross-compile + run in wasmtime | WASM targets |
| **Hardware** | Flash + run on real device | CI with connected hardware |

### Category D: Regression Tests

One file per bug, named after the issue. Never deleted.

```
tests/regression/
├── issue_001_string_concat_crash.vl
├── issue_002_generic_bounds_ice.vl
└── ...
```

### Category E: Fuzz Tests

Compiler-guided fuzzing (DEC-014) for both the compiler and stdlib.

```
tests/fuzz/
├── lexer/corpus/           # Known interesting inputs
├── parser/corpus/
├── codegen/corpus/
└── stdlib/json/corpus/     # JSON parsing fuzz inputs
```

---

## 2. Test Format

### End-to-End Tests (Inherited from Stage0/Stage1)

```vela
// EXPECT: Hello, World!
// EXPECT: 42
// EXPECT: true

fn main() {
    std.io.println("Hello, World!")
    std.io.println("{40 + 2}")
    std.io.println("{true}")
}
```

### Inline Test Blocks (DEC-006)

```vela
fn fibonacci(n: i32) -> i32 {
    if n <= 1 { return n }
    return fibonacci(n - 1) + fibonacci(n - 2)
}

test "fibonacci base cases" {
    assert_eq(fibonacci(0), 0)
    assert_eq(fibonacci(1), 1)
}

test "fibonacci sequence" {
    assert_eq(fibonacci(10), 55)
    assert_eq(fibonacci(20), 6765)
}
```

### Table-Driven Tests (DEC-013)

```vela
test "integer parsing" for [input, expected] in [
    ["0",      ok(0)],
    ["42",     ok(42)],
    ["-1",     ok(-1)],
    ["0xff",   ok(255)],
    ["0b1010", ok(10)],
    ["",       err(ParseError.empty())],
    ["abc",    err(ParseError.invalid_digit('a'))],
    ["999999999999999999999", err(ParseError.overflow())],
] {
    assert_eq(parse_int(input), expected)
}
```

### Error Message Snapshots

For compiler error tests, we verify the exact diagnostic output:

```vela
// ERROR: type mismatch: expected `i32`, found `string`
// ERROR-LINE: 5
fn bad() -> i32 {
    return "hello"   // line 5
}
```

### Platform-Conditional Tests

```vela
@platform(os: "linux")
test "seccomp filter generation" {
    // Linux-specific test
}

@platform(arch: "aarch64")
test "NEON intrinsics" {
    // ARM-specific test
}
```

---

## 3. Corner Cases by Feature

### 3.1 Integer Arithmetic (DEC-029)

| Test | Input | Expected |
|------|-------|----------|
| i32 max + 1 (debug) | `2147483647 + 1` | panic |
| i32 max + 1 (release) | `2147483647 + 1` | trap |
| i32 wrapping | `2147483647 +% 1` | `-2147483648` |
| i32 checked | `2147483647 +? 1` | `Err(OverflowError)` |
| i32 saturating | `2147483647 +\| 1` | `2147483647` |
| u8 underflow | `0u8 - 1u8` | panic (debug) |
| i64 on 8-bit target | `(1i64 << 32) + 1` | correct multi-byte result |
| Division by zero | `42 / 0` | panic (always) |
| Shift by >= width | `1i32 << 32` | panic (always) |
| Negation of MIN | `-(i32.MIN)` | panic (overflow) |
| Multiply overflow | `i32.MAX * 2` | panic |
| Chained wrapping | `(a +% b) *% c` | wrapping at each step |

### 3.2 Bounds Checking (DEC-028)

| Test | Input | Expected |
|------|-------|----------|
| Empty slice access | `empty[0]` | panic |
| Negative-like index | `arr[u64.MAX]` | panic (out of bounds) |
| Last valid index | `arr[arr.len() - 1]` | success |
| One past end | `arr[arr.len()]` | panic |
| Compile-time constant | `arr[999]` on `[4]i32` | compile error |
| Elision in for loop | `for i in 0..arr.len() { arr[i] }` | no runtime check |
| Slice of slice | `arr[2..5]` where `arr.len() == 4` | panic |
| Zero-length slice | `arr[3..3]` | success (empty) |
| Fallible access | `arr.get(999)` | `None` |
| Fallible with default | `arr.get(999) or 0` | `0` |

### 3.3 String and Unicode (DEC-110, DEC-127)

| Test | Input | Expected |
|------|-------|----------|
| Empty string | `""` | valid, len 0 |
| ASCII only | `"hello"` | valid, len 5 |
| Multi-byte UTF-8 | `"héllo"` | valid, byte_len 6 |
| 4-byte UTF-8 | `"🦀"` | valid, byte_len 4 |
| Invalid UTF-8 | `from_utf8([0xFF])` | `Err(Utf8Error)` |
| Overlong encoding | `from_utf8([0xC0, 0x80])` | `Err(Utf8Error)` |
| Truncated multi-byte | `from_utf8([0xC3])` | `Err(Utf8Error)` |
| Surrogate half | `from_utf8([0xED, 0xA0, 0x80])` | `Err(Utf8Error)` |
| String interpolation | `"{1 + 2}"` | `"3"` |
| Nested interpolation | `"{"a{1}b"}"` | `"a1b"` |
| Raw string | `r"\n"` | literal `\n` (2 chars) |
| Multi-line dedent | `"""..."""` | correctly dedented |
| Null byte in string | `"a\0b"` | valid string with embedded null |
| String concat | `"a" + "b"` (if supported) | or via builder |
| Empty interpolation | `"{}"` | compile error or empty |

### 3.4 Arena and Memory (DEC-049)

| Test | Input | Expected |
|------|-------|----------|
| Arena create/destroy | Basic lifecycle | no leak |
| Arena alloc after destroy | Use after destroy | panic or compile error |
| Arena reset | Reset + reuse | old pointers invalid |
| Nested arenas | Arena A → Arena B → destroy B | A still valid |
| Zero-size alloc | `arena.alloc([0]u8)` | valid empty slice |
| Large alloc | Multi-MB allocation | success (OS), fail (embedded) |
| Arena exhaustion | Static pool overflow | `Err(AllocError)` |
| Alignment | Alloc with 16-byte alignment | correctly aligned |
| Escape analysis | Local-only arena alloc | optimized to stack |
| Secret<T> zeroing | Create + drop Secret | memory zeroed (verify via asm) |
| Secret<T> format | `"{secret}"` | compile error |

### 3.5 Error Handling (DEC-002, DEC-003, DEC-128)

| Test | Input | Expected |
|------|-------|----------|
| `??` propagation | Error in callee | propagated to caller |
| `??` with value | `result ?? 0` | fallback value on error |
| `??` with transform | `result ?? \|e\| wrap(e)` | transformed error |
| `or` on None | `None or "default"` | `"default"` |
| `or` chaining | `a or b or c` | first non-None |
| Error chain | `e.wrap("ctx")` | chain preserved |
| Error root cause | `chain.root_cause()` | original error |
| Unused Result | `fallible_fn()` | compile error |
| `errdefer` on error | Error after errdefer | errdefer runs |
| `errdefer` on success | Success after errdefer | errdefer skipped |
| `errdefer` capture | `errdefer \|e\| log(e)` | error value captured |
| Defer ordering | Multiple defers | LIFO order |

### 3.6 Generics and Traits (DEC-009, DEC-012)

| Test | Input | Expected |
|------|-------|----------|
| Simple generic fn | `max<i32>(1, 2)` | `2` |
| Generic struct | `List<string>` | works correctly |
| Trait constraint | `fn f<T: Eq>(a: T)` | enforced |
| Multiple constraints | `<T: Hash + Eq>` | both required |
| Monomorphization | `max<i32>` and `max<f64>` | two copies |
| Recursive generic | `List<List<i32>>` | works |
| Generic with arena | `List<T>.new(arena)` | arena-backed |
| Operator overloading | `impl Add for Point` | `+` works |
| Trait method call | `value.format(f)` | dispatches correctly |
| Exhaustive match | Missing variant | compile error |
| Non-exhaustive match | Wildcard `_` | accepted |

### 3.7 Async and Concurrency (DEC-020–024)

| Test | Input | Expected |
|------|-------|----------|
| Simple coroutine | `async fn → await` | correct result |
| Taskgroup all complete | 10 tasks spawn + join | all results collected |
| Taskgroup cancellation | Cancel at await point | cooperative cancel |
| Channel send/recv | `send → recv` | correct value |
| Channel bounded full | Send to full channel | blocks until space |
| Channel closed | Recv on closed channel | `None` or error |
| Select timeout | No channel ready | timeout fires |
| Select priority | Multiple ready | first arm wins |
| Data race | Shared mutable without sync | compile error |
| Mutex lock/unlock | Concurrent increment | correct count |
| Empty taskgroup | No tasks spawned | immediately completes |
| Single channel | Capacity 1, send+recv | works correctly |

### 3.8 FFI (DEC-037)

| Test | Input | Expected |
|------|-------|----------|
| Basic C call | `strlen("hello")` | `5` |
| Null pointer to C | `*const byte = null` | defined behavior |
| C callback | C calls Vela function | works |
| Arena isolation | FFI can't corrupt arena | verified |
| Type mismatch | Wrong FFI type | compile error |
| Missing library | `lib: "nonexistent"` | link error |
| Trust tier violation | Call FFI without `@trust` | compile error |

### 3.9 Cross-Platform (DEC-050)

| Test | Input | Expected |
|------|-------|----------|
| Pointer size | `sizeof(*T)` on 32-bit | 4 |
| Pointer size | `sizeof(*T)` on 64-bit | 8 |
| Endianness | `#big` struct layout | big-endian bytes |
| Packed struct | `#packed` no padding | sizeof = sum of fields |
| Alignment | `#align(16)` | 16-byte aligned |
| WASM memory.grow | Allocate > initial | grows correctly |
| WASM memory.grow fail | Allocate > max | `Err(AllocError)` |
| AVR 16-bit pointer | Pointer arithmetic | correct wrapping |
| i32 on 8-bit | Multi-byte addition | correct carry propagation |

### 3.10 Debug Info and Unwinding (DEC-129, DEC-130)

| Test | Input | Expected |
|------|-------|----------|
| Debug line tables | Compile with `debug_info = "line-only"` | DWARF `.debug_line` present |
| Full debug info | Compile with `debug_info = "full"` | All DWARF sections present |
| No debug info | Compile with `debug_info = "none"` | No DWARF sections |
| Split debug | Compile with `-split-debug` | Separate `.dSYM`/`.debug` file |
| Struct in debugger | Inspect Vela struct in lldb | Fields visible with correct types |
| Enum in debugger | Inspect Vela sum type in lldb | Variant tag + payload visible |
| Option in debugger | `Option<i32>` in lldb | Shows `Some(42)` or `None` |
| String in debugger | `string` in lldb | Shows UTF-8 content, not {ptr,len} |
| Panic backtrace (unwind) | Panic in nested calls, `panic = "unwind"` | Full stack trace with file:line |
| Panic backtrace (abort) | Panic, `panic = "abort"` | Trace printed, then abort |
| Panic halt (bare-metal) | Panic, `panic = "halt"` | Minimal msg, CPU halt, no defer |
| Defer on unwind | `defer` + panic in callee | Defer runs during unwind |
| Nested defer unwind | Multiple defers + panic | All defers run in LIFO order |
| errdefer on unwind | `errdefer` + panic | errdefer runs |
| Programmatic backtrace | `capture_backtrace()` | Returns valid Frame structs |
| Inlined function trace | Inlined fn in backtrace | Shows original source location |
| Release line-only trace | Panic in release build | File:line shown (no var names) |
| WASM panic | Panic in WASM target | Message via fd_write/console.error |
| Bare-metal panic handler | Custom `@panic_handler` | Handler called with PanicInfo |

---

## 4. Test Infrastructure

### Test Runner Architecture

```
vela test
  ├── Discover: scan for test blocks, *_test.vl, *.test.vl
  ├── Compile: build test binary (or interpret in-memory)
  ├── Execute: run tests in isolated environments
  ├── Report: collect results, format output
  └── Fuzz: if --fuzz, run fuzz targets with generated inputs
```

### CI Matrix

| Platform | Tests Run | Method |
|----------|-----------|--------|
| Linux x86-64 | Full suite | Native |
| Linux aarch64 | Full suite | Native or QEMU |
| macOS x86-64 | Full suite | Native |
| macOS aarch64 | Full suite | Native |
| WASM | Tier 0 + 0.5 + 1 (partial) | wasmtime |
| ARM Cortex-M | Smoke + embedded tests | QEMU arm |
| RISC-V 32 | Smoke + embedded tests | QEMU riscv |
| AVR | Smoke only | simavr |
| MSP430 | Smoke only | mspdebug |

### Test Expectations for Each Milestone

| Milestone | Tests Required |
|-----------|---------------|
| M0 | All stage1 tests + self-compilation |
| M1 | Core language (500+ tests) |
| M2 | Memory safety (200+ tests, including all corner cases above) |
| M3 | HIR/MIR correctness (100+ tests) |
| M4 | LLVM C API parity with text IR (all existing tests) |
| M5 | Concurrency (200+ tests, stress tests) |
| M6 | FFI + security (100+ tests) |
| M7 | Cross-platform (50+ tests per target tier) |
| M8 | Tool tests (200+ tests) |
| M9 | Stdlib tests (500+ tests, fuzz targets) |
| M10 | Triple build verification, all tests green |

**Estimated total: 2,000+ tests at completion**

---

## 5. Fuzz Testing Methodology (DEC-014)

### Compiler Fuzzing

```vela
// In the compiler test suite:
fuzz "lexer handles arbitrary input" (input: string) {
    // Must not crash — may return errors
    const tokens = lexer.tokenize(input)
    // tokens is valid (either Ok or Err, not undefined)
}

fuzz "parser handles valid tokens" (tokens: &[Token]) {
    const ast = parser.parse(tokens)
    // Must not crash
}
```

### Stdlib Fuzzing

```vela
fuzz "json roundtrip" (value: JsonValue) {
    const encoded = json.encode(arena, &value)??
    const decoded = json.decode<JsonValue>(arena, encoded)??
    assert_eq(value, decoded)
}

fuzz "utf8 encoding roundtrip" (codepoints: &[u32]) {
    // Filter to valid codepoints
    const valid = codepoints.iter().filter(|cp| is_valid_unicode(cp)).collect(arena)
    const encoded = string.from_codepoints(arena, &valid)??
    const decoded = encoded.codepoints().collect(arena)
    assert_eq(valid, decoded)
}
```

### Adversarial Fuzzing

```vela
fuzz "arena allocator cannot be corrupted" (ops: &[AllocOp]) adversarial {
    var arena = Arena.create()
    defer arena.destroy()
    for op in ops {
        match op {
            AllocOp.Alloc(size) => { const _ = arena.alloc_slice<u8>(size) }
            AllocOp.Reset => arena.reset()
        }
    }
    // Arena internal state must still be consistent
    assert(arena.is_consistent())
}
```
