# DEC-026 through DEC-030 — Compiler Safety Guarantees & Security-Sensitive Memory

> Covers language-level elimination of bug classes identified by 20 years of dead store
> elimination failures (CWE-14), PVS-Studio's empirical findings across major codebases,
> and the correctness-security gap in compiler optimization.

---

## The Evidence Base

### Dead Store Elimination — A 20-Year Failure

GCC Bug #8537 was filed in **2002**: "Optimizer Removes Code Necessary for Security."
It took the C standards committee until **C23** to produce `memset_explicit`. In between:

```c
// What the programmer writes:
void process_password(const char *input) {
    char key[32];
    derive_key(input, key, sizeof(key));
    encrypt_with_key(key, data);
    memset(key, 0, sizeof(key));  // ← SECURITY: clear key material
}   // compiler: "key is never read after memset → dead store → REMOVE"
```

**Real-world impact:**
- **CVE-2016-0777 (OpenSSH):** Private SSH keys exposed — `buffer_free()` used `memset`/`bzero`, GCC 5 eliminated them
- **OpenSSL Issue #445:** Key material left in memory after "cleanup"
- **OpenVPN:** 8 scrubbing operations removed by compiler
- **NSS (Mozilla):** 15 removed scrubbing ops, 9 handling sensitive data
- **Linux kernel:** `dm-crypt.c`, `smbencrypt.c` — crypto material left on stack

Yang et al. (USENIX Security 2017) audited 11 crypto projects: **4 of 11 used fundamentally broken scrubbing.**

### PVS-Studio's Empirical Bug Taxonomy

PVS-Studio's decade of analyzing Chromium, LLVM, Linux kernel, Firefox, FreeBSD, Qt, and 
hundreds more reveals **which bugs actually occur in expert-written production code**:

| Diagnostic | Bug class | Frequency | Eliminable by language? |
|---|---|---|---|
| **V597** | `memset` removed by optimizer (CWE-14) | Pervasive in crypto code | ✅ `Secret<T>` type |
| **V595** | Pointer used before null check (CWE-476) | #1 most common finding | ✅ Non-nullable refs |
| **V501** | Identical sub-expressions (`a == a`) | Found in LLVM, Chromium, GCC | ✅ Compiler diagnostic |
| **V547** | Always-true/false condition | Unsigned compared < 0 | ✅ Stronger type system |
| **V510** | Format string mismatch (CWE-134) | Found in every C project | ✅ Type-safe formatting |
| **V557** | Array index out of bounds (CWE-787) | Common | ✅ Mandatory bounds checks |
| **V570** | Self-assignment (`C = std::move(C)`) | Found in LLVM 19 itself | ✅ Compiler warning |
| **V568** | `sizeof(pointer)` vs `sizeof(array)` | Extremely common | ✅ No C-style arrays |
| **V573/V670** | Use of uninitialized value (CWE-457) | Common | ✅ Definite initialization |

PVS-Studio identified `memset()` as the **#1 most dangerous function**: 329 of 9,055 bugs in their database.

---

## DEC-026: `Secret<T>` — Language-Primitive Sensitive Memory

**Status:** PROPOSED  
**Origin:** Dead store elimination research, CWE-14, Rust `zeroize` crate analysis  

### The Core Problem

No existing systems language guarantees that security-sensitive memory is cleared:

| Language | Approach | Failure mode |
|---|---|---|
| **C** | `memset()` / `memset_s` / `explicit_bzero` | Compiler removes `memset`; `memset_s` optional (Annex K); `explicit_bzero` not portable |
| **C23** | `memset_explicit()` | Clang has emitted non-volatile IR for it — buggy implementations already exist |
| **Rust** | `zeroize` crate (3rd party) | Works, but relies on `write_volatile` + `compiler_fence` trick; move semantics can leave copies |
| **Go** | No solution | GC may copy data; no way to force clearing |
| **Zig** | `@memset` with `@volatileCast` | Manual, easy to forget |

**Vela's position:** Security-sensitive memory clearing is a **semantic property of the type**, not a library convention that can be forgotten or optimized away.

### Design

```
// Secret<T> is a built-in generic type — compiler-aware, not a library wrapper

fn process_login(input: string) -> Result<Token> {
    // Secret<T> values are zeroed on drop — GUARANTEED by the compiler
    var key: Secret<[32]u8> = Secret.new([0; 32])
    derive_key(input, key.as_mut_secret())

    const token = encrypt(key.expose(), session_data)??

    return Ok(token)
    // key goes out of scope here:
    //   1. Compiler emits volatile zero-fill (cannot be removed by DSE)
    //   2. Compiler fence prevents reordering
    //   3. Debug mode: verifies memory is actually zeroed
}
```

### `Secret<T>` Semantics

```
// Construction: explicit opt-in
var password = Secret.new("hunter2".to_bytes())
var aes_key: Secret<[32]u8> = Secret.init(|buf| {
    crypto.random_bytes(buf)
})

// Access: must be explicitly exposed — creates audit trail
const hash = sha256(password.expose())  // expose() returns &T

// Mutable access for filling
derive_key(input, aes_key.as_mut_secret())  // as_mut_secret() returns &mut T

// ❌ COMPILE ERROR: Secret<T> does not implement Display or Debug
print("{password}")        // ERROR: Secret<[u8]> does not implement Display
log.info("{aes_key:?}")    // ERROR: Secret<[32]u8> does not implement Debug

// ❌ COMPILE ERROR: Secret<T> cannot be copied
const copy = password      // ERROR: Secret<T> is not Copy
var clone = password.clone()  // ERROR: Secret<T> is not Clone

// ✅ Secret<T> can be moved — with post-move source zeroing
var new_owner = move password
// `password` is now inaccessible AND its former stack location is zeroed
```

### Compiler IR Guarantees

When a `Secret<T>` goes out of scope, the compiler emits:

```
// What the compiler generates (LLVM IR, conceptual):

// 1. Volatile memset — DSE pass checks isVolatile and skips
call void @llvm.memset.p0.i64(
    ptr %secret_ptr, i8 0, i64 %secret_size, i1 true  // ← isVolatile = true
)

// 2. Compiler fence — prevents reordering past the zeroing
fence seq_cst

// 3. In debug/safe-release: verify the clear actually happened
call void @__vela_verify_zeroed(ptr %secret_ptr, i64 %secret_size)
```

**Why two mechanisms?** The Yang et al. paper showed that individual workarounds fail:
- Volatile stores alone: LLVM Bug #15495 showed DSE sometimes ignoring volatile
- Compiler fence alone: doesn't prevent DSE, only reordering
- Both together: belt-and-suspenders, matches `zeroize` crate's proven approach

### Post-Move Zeroing — Solving Rust's Blind Spot

Rust's `zeroize` has a known limitation: when a value is moved (memcpy'd to a new stack location), the old location retains the data. Vela solves this:

```
fn transfer_key() -> Secret<[32]u8> {
    var key = Secret.new([0; 32])
    fill_key(key.as_mut_secret())
    
    return key  // move semantics: key is returned to caller
    
    // Compiler inserts: zero the OLD stack location of `key`
    // Even though `key` has been "moved", the source bytes are cleared
}

// What the compiler generates for the return:
// 1. memcpy key → return slot (normal move)
// 2. volatile memset key's old location → 0 (Secret<T> post-move clear)
// 3. fence seq_cst
```

**This is novel.** No production language does post-move source zeroing today.

### `SecureArena` — Heap Allocation for Secrets

```
// SecureArena: mlock'd, guard-paged, zero-on-free
fn crypto_operation(arena: &Arena) -> Result<CipherText> {
    const secure = SecureArena.new(size: 64.kb())??
    defer secure.destroy()  // zeroes + munlock + unmap

    var key = secure.alloc(Secret<[32]u8>.init(|buf| {
        crypto.random_bytes(buf)
    }))

    var plaintext = secure.alloc(Secret<Bytes>.from(input))

    const result = aes_encrypt(key.expose(), plaintext.expose())??

    return Ok(arena.alloc(result))
    // secure.destroy(): all secrets zeroed, pages unlocked, memory returned
}
```

**`SecureArena` properties:**
- `mlock()` on allocation — prevents swapping to disk
- Guard pages on both sides — detects buffer overflow/underflow
- Zeroes all memory on `destroy()` — not just Secret<T> values
- Cannot be resized — prevents realloc leaving copies
- Optional: `madvise(MADV_DONTDUMP)` — excludes from core dumps

### Interaction with DEC-020 (Binary Hardening) and DEC-021 (FFI)

```
// Secret<T> across FFI boundaries requires explicit conversion
foreign "C" link("openssl") {
    fn EVP_EncryptInit(ctx: *mut EVPCtx, key: *const u8, iv: *const u8) -> i32
}

fn encrypt(key: &Secret<[32]u8>, data: &Bytes) -> Result<Bytes> {
    // expose_for_ffi() returns a raw pointer valid only within this scope
    // The pointer is invalidated when the scope exits
    const raw_key = key.expose_for_ffi()
    
    @trust(ffi)
    unsafe("EVP_EncryptInit: key pointer valid for 32 bytes") {
        EVP_EncryptInit(ctx, raw_key.ptr(), iv.ptr())
    }

    // raw_key automatically invalidated here
    return Ok(result)
}
```

### What `Secret<T>` Prevents — Mapped to Real CVEs

```
// CVE-2016-0777 (OpenSSH) — PREVENTED:
//   Secret<T> zeroing cannot be removed by DSE

// Chromium V597 findings — PREVENTED:
//   Passwords in socketadapters.cc/httpcommon.cc would use Secret<string>

// Linux kernel dm-crypt — PREVENTED:
//   Crypto keys on stack would be Secret<[N]u8>, zeroed on scope exit

// Rust zeroize move problem — PREVENTED:
//   Post-move source zeroing clears old stack locations
```

---

## DEC-027: Defined Integer Overflow — No Silent Wrapping, No UB

**Status:** PROPOSED  
**Origin:** PVS-Studio findings (V547, unsigned comparison bugs), Rust RFC 560, CWE-190  

### The C Disaster

In C, **signed integer overflow is undefined behavior.** Compilers exploit this aggressively:

```c
// C: compiler assumes signed overflow CANNOT happen
int check(int x) {
    if (x + 1 > x)     // compiler: "always true" (signed overflow is UB)
        return 1;       // so this is "optimized" to unconditional return 1
    return 0;           // DEAD CODE — even though INT_MAX + 1 wraps
}
```

PVS-Studio's V547 diagnostic catches hundreds of always-true/always-false conditions that result from incorrect assumptions about integer behavior. Their V595 also catches size-related bugs where unsigned arithmetic wraps to huge values, causing buffer over-allocation or under-allocation.

### Vela's Integer Model

```
// ┌─────────────────────────────────────────────────────────┐
// │  Debug builds: overflow PANICS (trap)                    │
// │  Release builds: overflow PANICS (trap) by default       │
// │  @hint(wrapping) release builds: two's complement wrap   │
// └─────────────────────────────────────────────────────────┘

// Default: panic on overflow in ALL builds
const a: i32 = i32.max
const b = a + 1  // 💥 PANIC: integer overflow in i32 addition

// Explicit wrapping — when you WANT two's complement behavior
const c = a.wrapping_add(1)    // -2147483648 (wraps, no panic)

// Checked — returns Result
const d = a.checked_add(1)     // Err(OverflowError)

// Saturating — clamps to min/max
const e = a.saturating_add(1)  // 2147483647 (stays at max)

// Widening — promotes to larger type, never overflows
const f: i64 = a.widening_add(1)  // 2147483648 as i64
```

### Why Vela Defaults to Panic Even in Release

Rust panics in debug but wraps in release. This means overflow bugs only manifest in debug builds and silently behave differently in production. Vela chooses consistency:

```
// Vela: same behavior in debug AND release by default
fn compute_offset(base: u64, count: u64, stride: u64) -> u64 {
    return base + count * stride  // panics on overflow in ALL builds
}

// Performance-sensitive code can opt into wrapping per-block:
@hint(wrapping)
fn hash_combine(seed: u64, value: u64) -> u64 {
    // Inside @hint(wrapping): overflow wraps (two's complement)
    // This is appropriate for hash functions, checksums, etc.
    return seed ^ (value + 0x9e3779b9 + (seed << 6) + (seed >> 2))
}
```

**Build profile override** for performance-critical applications:

```
// vela.build
build {
    profile "release" {
        overflow: "trap"          // default: panic on overflow
    }
    profile "release-perf" {
        overflow: "wrap"          // opt-in: Rust-like wrapping in release
        @warning("release-perf disables overflow trapping")
    }
}
```

### No Implicit Integer Conversions

PVS-Studio's V547 catches `if (unsigned_val < 0)` — always false. Vela prevents this:

```
// ❌ COMPILE ERROR: no implicit narrowing or sign conversion
const unsigned_val: u32 = 42
const signed_val: i32 = unsigned_val   // ERROR: u32 → i32 may lose data

// ✅ Explicit conversion with choice
const signed_val: i32 = unsigned_val.to_i32()??        // returns Result
const signed_val: i32 = unsigned_val.try_into_i32()??  // same, different name
const signed_val: i32 = unsigned_val.truncate_i32()    // explicit truncation (may lose data)

// ✅ Widening is always safe and implicit
const wide: u64 = unsigned_val    // u32 → u64 always safe, no annotation needed
const wide: i64 = signed_val      // i32 → i64 always safe

// ❌ COMPILE ERROR: comparing signed to unsigned
if signed_val > unsigned_val { ... }  
// ERROR: cannot compare i32 with u32
// help: convert explicitly — `signed_val > unsigned_val.to_i32()??`
// help: or use `signed_val.to_u32()?? > unsigned_val`
```

### Division and Modulo

```
// Division by zero: always panics (not UB)
const x = 10 / 0       // 💥 PANIC: division by zero

// i32.min / -1: panics (would overflow in two's complement)
const y = i32.min / -1  // 💥 PANIC: integer overflow in division

// If you need to handle it:
const safe = a.checked_div(b) ?? |_| fallback_value
```

### Shift Operations

```
// Shift amount >= bit width: panics (not UB)
const x: u32 = 1
const y = x << 32       // 💥 PANIC: shift amount 32 >= type width 32

// Explicit wrapping shift
const z = x.wrapping_shl(32)  // 0 (wraps shift amount)
```

---

## DEC-028: Mandatory Bounds Checking with `@unchecked` Escape

**Status:** PROPOSED  
**Origin:** PVS-Studio V557 (CWE-787), buffer overflow as #1 exploited vulnerability class  

### Default: Every Access Is Checked

```
fn process(data: &List<u8>, index: u64) -> Result<u8> {
    // Bounds check is automatic — no special syntax
    const value = data[index]  // panics if index >= data.len()
    return Ok(value)
}

// Slicing is also checked
const chunk = data[start..end]  // panics if start > end or end > data.len()
```

### Compiler Elision — Most Checks Are Free

The compiler eliminates redundant bounds checks through standard optimization:

```
fn sum(data: &List<i32>) -> i64 {
    var total: i64 = 0
    for i in 0..data.len() {
        total = total + data[i].to_i64()  // bounds check ELIDED
        // compiler proves: i < data.len() from loop range
    }
    return total
}

// Iterator form: zero bounds checks (preferred)
fn sum(data: &List<i32>) -> i64 {
    return data.iter().fold(0_i64, |acc, x| acc + x.to_i64())
}
```

### `@unchecked` Block — Explicit Escape Hatch

For performance-critical inner loops where the compiler cannot prove bounds:

```
fn matrix_multiply(
    a: &[N][M]f64, 
    b: &[M][P]f64, 
    out: &mut [N][P]f64
) {
    for i in 0..N {
        for j in 0..P {
            var sum: f64 = 0.0
            
            @unchecked("loop bounds: i < N, j < P, k < M — all within array dimensions")
            for k in 0..M {
                sum = sum + a[i][k] * b[k][j]
            }
            
            out[i][j] = sum
        }
    }
}
```

**`@unchecked` rules:**
- Requires a reason string (like `unsafe("reason")` — auditable)
- Suppresses bounds checks ONLY within the annotated block
- `vela audit` reports all `@unchecked` blocks
- Does NOT suppress other safety checks (overflow, null, etc.)
- Is NOT `unsafe` — it's a performance annotation, not a safety escape

### Distinct From `unsafe` — The Trust Hierarchy

```
// @unchecked: "I assert these indices are valid"
// - No raw pointers, no FFI, no memory corruption possible
// - Worst case: panic at a bounds check that SHOULD have caught a bug
// - Listed in audit report under "bounds check suppressions"

@unchecked("binary search invariant: lo <= mid < hi <= len")
const val = data[mid]

// @trust(internal) unsafe: "I'm doing raw pointer arithmetic"  
// - Raw pointers, potential memory corruption
// - Listed in audit report under "unsafe blocks"

@trust(internal)
unsafe("constructing slice from known-valid arena region") {
    Bytes.from_raw_parts(ptr, len)
}
```

### PVS-Studio Patterns Eliminated

```
// V557: buffer overrun — CAUGHT at runtime even if logic is wrong
var buf: [10]u8 = [0; 10]
buf[10] = 42       // 💥 PANIC: index 10 out of bounds (length 10)

// V557 variant: off-by-one in loop — CAUGHT
for i in 0..=data.len() {    // note: ..= is inclusive
    process(data[i])          // 💥 PANIC on last iteration: index == len
}

// C's sizeof(pointer) vs sizeof(array) — IMPOSSIBLE
// Vela has no C-style array decay. Slices carry their length.
fn process(data: &[u8]) {
    // data.len() is always correct — no sizeof ambiguity
}
```

---

## DEC-029: Definite Initialization — No Uninitialized Reads, No Silent Zero-Init

**Status:** PROPOSED  
**Origin:** PVS-Studio V573/V670 (CWE-457), Vela `undefined` design (DEC-007 revision)  

### The Two Bad Extremes

| Approach | Problem |
|---|---|
| **C: uninitialized is UB** | Compiler can assume any value; nasal demons; security nightmares |
| **Java/Go: implicit zero-init** | Masks bugs — `0` or `""` is often wrong, but code "works" silently |

**Vela's middle path:** The compiler performs **definite initialization analysis** (Swift-style). Every variable must be assigned before use on every code path. No implicit zeros. No UB.

### Basic Rules

```
// ✅ Initialized at declaration
const x: i32 = 42

// ✅ Initialized before use on all paths
var y: i32
if condition {
    y = 10
} else {
    y = 20
}
print(y)   // ✅ compiler proves y is initialized on both paths

// ❌ COMPILE ERROR: not initialized on all paths
var z: i32
if condition {
    z = 10
}
print(z)   // ERROR: `z` may not be initialized (false branch)
```

### Structs: All Fields Must Be Initialized

```
struct Config {
    host: string
    port: u16
    timeout: Duration
}

// ❌ COMPILE ERROR: partial initialization
var c = Config { host: "localhost", port: 8080 }
// ERROR: missing field `timeout` in Config initializer

// ✅ All fields
var c = Config { 
    host: "localhost", 
    port: 8080, 
    timeout: Duration.secs(30) 
}

// ✅ Default values declared in struct (opt-in per field)
struct Config {
    host: string
    port: u16 = 8080             // default
    timeout: Duration = Duration.secs(30)  // default
}

var c = Config { host: "localhost" }  // ✅ port and timeout use defaults
```

### Revising DEC-007: `undefined` Becomes `uninit` with Strict Rules

DEC-007 proposed `undefined` for uninitialized memory. We refine it with stricter guarantees:

```
// `uninit` is ONLY allowed for fixed-size buffers that will be filled externally
var buffer: [1024]u8 = uninit

// The compiler tracks `buffer` as UNINITIALIZED
// print(buffer[0])  // ❌ COMPILE ERROR: `buffer` is not initialized

// After filling, you must explicitly mark it initialized:
const bytes_read = file.read_into(&mut buffer)??
const filled = buffer.initialized(bytes_read)  // returns &[u8] of length bytes_read

// Alternative: fill and initialize in one operation
var buffer: [1024]u8 = uninit
const filled = io.read_into_uninit(&mut buffer, file)??  // returns initialized slice
```

**`uninit` safety guarantees:**

| Build mode | What happens on uninitialized read |
|---|---|
| Debug | Memory poisoned with `0xAA`; read triggers panic with location info |
| Safe-release | Same as debug (paranoid mode) |
| Release | Compiler error if it can't prove initialization; runtime trap if `@unchecked` |

```
// Debug mode: uninit memory is poisoned
var buffer: [1024]u8 = uninit
// Memory contains: [0xAA, 0xAA, 0xAA, ...] — obvious if leaked into output

// Pattern: fill-or-panic
var matrix: [4][4]f32 = uninit
init_identity_matrix(&mut matrix)    // fills all 16 cells
// Compiler: if init_identity_matrix's signature guarantees full init, 
// matrix is now considered initialized
```

### PVS-Studio V670: Member Init from Uninitialized Members

```
// PVS-Studio catches C++ constructors that init members from other uninit members:
// class Foo { Foo() : a(b), b(0) {} // a reads b before b is initialized };

// Vela: struct field initializers cannot reference other fields
struct Foo {
    a: i32
    b: i32
}

// ❌ COMPILE ERROR in any context:
var foo = Foo { a: foo.b, b: 42 }  // ERROR: `foo` used before initialization

// ✅ Correct:
const b_val = 42
var foo = Foo { a: b_val, b: b_val }
```

---

## DEC-030: Compiler-Enforced Bug Class Elimination

**Status:** PROPOSED  
**Origin:** PVS-Studio empirical findings (V501, V502, V510, V547, V570), "The Last Line Effect"  

### Principle

Vela's compiler includes **mandatory diagnostics** for bug patterns that PVS-Studio finds repeatedly in expert-written code. These are not optional lints — they are compile errors or mandatory warnings that cannot be silenced without explicit annotation.

### 030-A: Identical Sub-Expression Detection (PVS-Studio V501)

```
// V501: identical sub-expressions in binary operators
// Found in: LLVM, GCC, Chromium, Firefox, Unreal Engine

// ❌ COMPILE ERROR: identical operands in comparison
if x == x { ... }      // ERROR: comparison of identical expressions (always true)
                        // help: did you mean `x == y`?

// ❌ COMPILE ERROR: identical operands in bitwise ops  
const val = flags | flags   // ERROR: identical operands in bitwise OR (no-op)
                             // help: did you mean `flags | other_flags`?

// ✅ Explicit acknowledgment when intentional (rare)
@allow(identical_operands, "NaN check: x != x is the IEEE 754 NaN test")
if x != x { handle_nan() }
```

### 030-B: Suspicious Boolean Logic (PVS-Studio V547, V559)

```
// V547: conditions that are always true or always false

// ❌ COMPILE ERROR: unsigned value can never be negative
const len: u64 = compute_length()
if len < 0 { ... }     // ERROR: `u64` is always >= 0; condition is always false

// ❌ COMPILE WARNING: tautological comparison
const x: u8 = get_byte()
if x <= 255 { ... }     // WARNING: `u8` is always <= 255; condition is always true

// V559: suspicious ternary / conditional
// The classic C bug: precedence of + vs ternary
// C: rightLen + bAdd ? 1 : 0   →  (rightLen + bAdd) ? 1 : 0
// Vela: ternary-like expressions require explicit grouping

// Vela uses `if/else` as an expression, no ternary operator:
const adjusted = rightLen + if bAdd { 1 } else { 0 }  // unambiguous
```

### 030-C: Self-Assignment Detection (PVS-Studio V570)

```
// V570: variable assigned to itself
// Found in LLVM 19: C = std::move(C) — param assigned to itself instead of this->C

// ❌ COMPILE ERROR: self-assignment
var x = 42
x = x                   // ERROR: variable assigned to itself (no-op)

// ❌ COMPILE ERROR: parameter-member confusion
struct Server {
    port: u16
    
    pub fn new(port: u16) -> Server {
        // Vela requires `self.field` or struct literal — no ambiguity
        return Server { port: port }    // ✅ field: parameter — clear
    }
}

// Unlike C++ where `port = port` silently self-assigns,
// Vela's struct literal syntax makes the field vs parameter distinction explicit.
// Inside methods, fields are always `self.port` — never bare `port`.
```

### 030-D: Type-Safe String Formatting (PVS-Studio V510, CWE-134)

```
// V510: format string mismatches — IMPOSSIBLE in Vela

// ❌ This C bug category does not exist:
//    printf("%d", string_value)    // UB in C
//    printf("%s", integer_value)   // UB in C, potential crash

// Vela: format strings are checked at compile time
const name = "Vela"
const version: i32 = 1

print("Hello {name}, version {version}")     // ✅ types checked at compile time
print("Value: {name:>20}")                   // ✅ format spec validated for string
print("Hex: {version:#x}")                   // ✅ format spec validated for i32

// ❌ COMPILE ERROR: unknown variable in format string
print("Hello {username}")  // ERROR: `username` not found in scope

// ❌ COMPILE ERROR: invalid format spec for type
print("Hex: {name:#x}")   // ERROR: format spec `#x` not valid for `string`
                            // help: `#x` is for integer types

// Custom format implementations via trait
trait Formattable {
    fn format(self: &Self, spec: &FormatSpec) -> string
}
```

### 030-E: Suspicious Patterns in Loops (PVS-Studio V534, V535)

```
// V534: wrong variable in loop condition
// Classic: for (int i = 0; j < n; i++) — wrong variable in condition

// Vela: for-range loops eliminate this entire category
for i in 0..n {
    // `i` is immutable within the loop body — no accidental mutation
    // Loop variable, bound, and step are all in one place
}

// C-style indexed loops don't exist in Vela.
// When complex iteration is needed:
var i: u64 = 0
while i < n {
    // process
    i = i + stride
}
// The compiler warns if the loop variable isn't modified in the body.

// V535: wrong variable in nested loop
for i in 0..rows {
    for j in 0..cols {
        // i = j + 1   // ❌ WARNING: modifying outer loop variable `i` inside inner loop
                        //    help: did you mean `j = j + 1`?
    }
}
```

### 030-F: Copy-Paste / "Last Line" Detection

PVS-Studio's Andrey Karpov discovered "The Last Line Effect": errors in copy-pasted blocks occur **4× more often in the last line**:

```
// Pattern: repeated similar lines where last one has a bug
// Common in coordinate/vector code:

// C/C++ (the bug PVS-Studio catches):
// point.x = other.x;
// point.y = other.y;  
// point.z = other.y;   // ← BUG: should be other.z

// Vela mitigation 1: struct update syntax
const new_point = Point { ...other }           // copy all fields
const shifted = Point { x: other.x + 1, ...other }  // override one field

// Vela mitigation 2: compiler heuristic warning
// If 3+ consecutive assignments follow the same pattern and the last
// one breaks the pattern, emit a warning:

point.x = other.x
point.y = other.y
point.z = other.y       // ⚠ WARNING: pattern break in consecutive field assignments
                         //    lines 1-2: .field = other.field (matching names)
                         //    line 3: .z = other.y (name mismatch)
                         //    help: did you mean `other.z`?
```

### 030-G: Exhaustive `match` — No Missing Cases

```
// Sum types must be exhaustively matched — no default fallthrough

enum Shape {
    Circle(f64)
    Rectangle(f64, f64)
    Triangle(f64, f64, f64)
}

fn area(s: Shape) -> f64 {
    match s {
        Circle(r) => 3.14159 * r * r
        Rectangle(w, h) => w * h
        // ❌ COMPILE ERROR: non-exhaustive match
        // missing: Triangle(f64, f64, f64)
    }
}

// If a new variant is added to Shape, ALL match expressions
// across the codebase that don't handle it become compile errors.
// This is the #1 advantage of sum types over C enums + switch.

// When you truly want a default:
fn describe(s: Shape) -> string {
    match s {
        Circle(_) => "round"
        _ => "not round"         // ✅ explicit wildcard — intentional
    }
}
```

---

## Cross-Decision Interactions

### DEC-026 (`Secret<T>`) × DEC-020 (Binary Hardening)

```
// Secret<T> values get ADDITIONAL hardening:
build {
    profile "release" {
        // Standard hardening (DEC-020)
        hardening: full

        // Secret<T> specific:
        secret_on_stack: "mlock"        // mlock stack pages containing secrets
        secret_core_dump: "exclude"     // MADV_DONTDUMP for secret arenas
        secret_swap: "prevent"          // mlock prevents swapping
    }
}
```

### DEC-027 (Integer Overflow) × DEC-028 (Bounds Checking)

```
// These interact at array index calculation:
const index = base + offset    // DEC-027: panics on overflow
const value = data[index]      // DEC-028: panics on out-of-bounds

// With @unchecked, both can be suppressed for hot paths:
@unchecked("tight loop: indices pre-validated, offset < stride < len")
@hint(wrapping)
{
    const index = base.wrapping_add(offset)
    const value = data[index]  // no bounds check, no overflow check
}
```

### DEC-029 (Definite Init) × DEC-007 (Revision: `uninit`)

DEC-029 supersedes DEC-007. The `undefined` keyword becomes `uninit` with strict rules:

```
// DEC-007 (old): var buffer: [1024]u8 = undefined     // dangerous
// DEC-029 (new): var buffer: [1024]u8 = uninit        // tracked by compiler

// The compiler tracks initialization state as a type-level property.
// `uninit` memory cannot be read until provably initialized.
// Debug mode: poisoned with 0xAA for detection.
```

### DEC-030 (Bug Class Elimination) × Vela's Formatting Strings

DEC-030-D interacts with the module system:

```
// Format strings are validated at compile time in the module where they appear.
// No runtime format string construction (prevents format string injection):

const fmt_str = get_format_from_user()
print(fmt_str)          // ✅ This prints the STRING, not formatted output
print("{fmt_str}")       // ✅ This interpolates fmt_str as a string value
// There is no way to use a runtime string as a format template
// in the standard library — format specs are always compile-time literals.
```

---

## Summary: Bug Classes Eliminated by DEC-026 through DEC-030

```
┌─────────────────────────────────┬─────────┬──────────────────────────────────┐
│ Bug Class                       │ CWE     │ Eliminated by                    │
├─────────────────────────────────┼─────────┼──────────────────────────────────┤
│ Dead store of security memset   │ CWE-14  │ DEC-026: Secret<T> volatile drop │
│ Sensitive data in core dump     │ CWE-316 │ DEC-026: SecureArena + DONTDUMP  │
│ Sensitive data on swap          │ CWE-316 │ DEC-026: SecureArena + mlock     │
│ Integer overflow (signed UB)    │ CWE-190 │ DEC-027: defined overflow        │
│ Integer truncation              │ CWE-197 │ DEC-027: no implicit narrowing   │
│ Division by zero                │ CWE-369 │ DEC-027: always panics           │
│ Buffer overflow (read/write)    │ CWE-787 │ DEC-028: mandatory bounds checks │
│ Use of uninitialized memory     │ CWE-457 │ DEC-029: definite initialization │
│ Null pointer dereference        │ CWE-476 │ Existing: Option<T>, no null     │
│ Use-after-free                  │ CWE-416 │ Existing: arena + ownership      │
│ Format string injection         │ CWE-134 │ DEC-030-D: compile-time formats  │
│ Copy-paste / last-line bugs     │ —       │ DEC-030-F: pattern-break warning │
│ Unreachable enum variants       │ —       │ DEC-030-G: exhaustive match      │
│ Always-true/false conditions    │ CWE-570 │ DEC-030-B: type-aware analysis   │
│ Self-assignment                 │ —       │ DEC-030-C: self-assign detection  │
│ Wrong loop variable             │ —       │ DEC-030-E: loop variable analysis │
└─────────────────────────────────┴─────────┴──────────────────────────────────┘
```

---

## Decision Index Update

| ID | Topic | Status |
|----|-------|--------|
| DEC-007 | `undefined` marker | **SUPERSEDED by DEC-029** (`uninit` with tracking) |
| DEC-026 | `Secret<T>` — language-primitive sensitive memory | PROPOSED |
| DEC-027 | Defined integer overflow (trap by default, explicit wrapping) | PROPOSED |
| DEC-028 | Mandatory bounds checking with `@unchecked` escape | PROPOSED |
| DEC-029 | Definite initialization analysis (revises DEC-007) | PROPOSED |
| DEC-030 | Compiler-enforced bug class elimination (6 sub-decisions) | PROPOSED |
