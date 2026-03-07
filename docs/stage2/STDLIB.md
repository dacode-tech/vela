# Stage 2 — Standard Library Design

---

## 1. Tier System (DEC-051)

The stdlib is organized in tiers based on platform requirements.
Higher tiers depend on lower tiers. The compiler gates features
at compile time based on the target's runtime profile.

```
Tier 0: Portable          No OS, no allocator required
Tier 0.5: Allocator       Requires an allocator (arena or system)
Tier 1: OS-Hosted         Requires OS services (threads, files, network)
Tier 2: Platform-Specific Requires specific hardware or OS (embedded, Linux, WASM)
```

### Tier Availability by Runtime Profile

| Module | Tier | OS | Bare-Metal | RTOS | WASM | Minimal |
|--------|:----:|:--:|:----------:|:----:|:----:|:-------:|
| `core.*` | 0 | ✅ | ✅ | ✅ | ✅ | ✅ |
| `mem.*` | 0 | ✅ | ✅ | ✅ | ✅ | ⚠️ static only |
| `string.*` | 0.5 | ✅ | ✅ | ✅ | ✅ | ❌ |
| `bytes.*` | 0 | ✅ | ✅ | ✅ | ✅ | ✅ |
| `hash.*` | 0 | ✅ | ✅ | ✅ | ✅ | ✅ |
| `collections.*` | 0.5 | ✅ | ✅ | ✅ | ✅ | ❌ |
| `unicode.*` | 0.5 | ✅ | ✅ | ✅ | ✅ | ❌ |
| `sync.*` | 1 | ✅ | ⚠️ IRQ | ✅ RTOS | ⚠️ | ❌ |
| `thread.*` | 1 | ✅ | ❌ | ✅ RTOS | ⚠️ | ❌ |
| `async.*` | 1 | ✅ | ✅ interrupt | ✅ | ✅ event | ❌ |
| `io.*` | 1 | ✅ | ❌ | ❌ | ✅ WASI | ❌ |
| `fs.*` | 1 | ✅ | ❌ | ❌ | ✅ WASI | ❌ |
| `os.*` | 1 | ✅ | ❌ | ❌ | ✅ WASI | ❌ |
| `net.*` | 1 | ✅ | ❌ | ❌ | ✅ host | ❌ |
| `time.*` | 1 | ✅ | ✅ HW timer | ✅ | ✅ | ⚠️ |
| `ipc.*` | 1 | ✅ | ❌ | ❌ | ❌ | ❌ |
| `crypto.*` | 1 | ✅ | ✅ | ✅ | ✅ | ⚠️ |
| `encoding.*` | 1 | ✅ | ✅ | ✅ | ✅ | ❌ |
| `proto.*` | 1 | ✅ | ✅ | ✅ | ✅ | ❌ |
| `embedded.*` | 2 | ❌ | ✅ | ✅ | ❌ | ✅ |
| `platform.linux.*` | 2 | ✅ Linux | ❌ | ❌ | ❌ | ❌ |
| `platform.macos.*` | 2 | ✅ macOS | ❌ | ❌ | ❌ | ❌ |
| `platform.wasm.*` | 2 | ❌ | ❌ | ❌ | ✅ | ❌ |

---

## 2. Module Specifications

### Tier 0: Core (`stdlib/core/`)

**No OS, no allocator, no I/O.** Pure computation and type definitions.

#### `core.types` — Primitive Type Traits
```vela
pub trait Copy {}           // Bitwise copyable (i32, f64, bool, etc.)
pub trait Clone {
    fn clone(self: &Self) -> Self
}
pub trait Default {
    fn default() -> Self
}
pub trait Drop {
    fn drop(self: &mut Self)
}
```

#### `core.option` — Option<T>
```vela
pub enum Option<T> {
    Some(T)
    None
}
// Methods: is_some, is_none, unwrap, unwrap_or, map, and_then, or_else
```

#### `core.result` — Result<T, E>
```vela
pub enum Result<T, E> {
    Ok(T)
    Err(E)
}
// Methods: is_ok, is_err, unwrap, unwrap_or, map, map_err, and_then
// Operator: ?? (propagate), ?? value (fallback), ?? |e| transform(e)
```

#### `core.error` — Error Trait (DEC-128)
```vela
pub trait Error: Format {
    fn message(self: &Self) -> string
    fn source(self: &Self) -> Option<&dyn Error>
}
// .wrap(context), chain(), root_cause(), locations()
```

#### `core.traits` — Eq, Ord, Hash, Format (DEC-112)
```vela
pub trait Eq {
    fn eq(self: &Self, other: &Self) -> bool
}
pub trait Ord: Eq {
    fn cmp(self: &Self, other: &Self) -> Ordering
}
pub trait Hash {
    fn hash(self: &Self, hasher: &mut Hasher)
}
pub trait Format {
    fn format(self: &Self, f: &mut Formatter) -> Result<(), FormatError>
}
```

#### `core.ops` — Operator Traits (DEC-096)
```vela
pub trait Add<Rhs = Self> { type Output; fn add(self, rhs: Rhs) -> Self.Output }
pub trait Sub<Rhs = Self> { type Output; fn sub(self, rhs: Rhs) -> Self.Output }
pub trait Mul<Rhs = Self> { type Output; fn mul(self, rhs: Rhs) -> Self.Output }
pub trait Div<Rhs = Self> { type Output; fn div(self, rhs: Rhs) -> Self.Output }
pub trait Index<Idx>      { type Output; fn index(self: &Self, idx: Idx) -> &Self.Output }
```

#### `core.iter` — Iterator (DEC-112)
```vela
pub trait Iterator {
    type Item
    fn next(self: &mut Self) -> Option<Self.Item>
}
// Adaptors: map, filter, fold, collect, enumerate, zip, take, skip, chain
```

### Tier 0: Memory (`stdlib/mem/`)

#### `mem.arena` — Arena Allocator
```vela
pub struct Arena { ... }

impl Arena {
    pub alloc fn create() -> Arena
    pub fn destroy(self: &mut Arena)
    pub alloc fn alloc<T>(self: &Arena, value: T) -> &T
    pub alloc fn alloc_slice<T>(self: &Arena, len: u64) -> &mut [T]
    pub fn reset(self: &mut Arena)        // Reset without freeing backing memory
    pub fn bytes_used(self: &Arena) -> u64
}
```

#### `mem.secret` — Secret<T> (DEC-030)
```vela
pub struct Secret<T> { ... }

impl<T> Secret<T> {
    pub fn new(value: T) -> Secret<T>
    pub fn expose<R>(self: &Self, f: fn(&T) -> R) -> R
    pub fn redacted(self: &Self) -> string    // Returns "[REDACTED]"
}
// Cannot be formatted, printed, or logged
// Volatile zeroing on drop
// mlock by default (OS targets)
```

### Tier 0.5: Collections (`stdlib/collections/`)

#### `collections.list` — Dynamic Array (DEC-111)
```vela
pub struct List<T> { ... }

impl<T> List<T> {
    pub alloc fn new(arena: &Arena) -> List<T>
    pub alloc fn with_capacity(arena: &Arena, cap: u64) -> List<T>
    pub alloc fn push(self: &mut Self, value: T)
    pub fn pop(self: &mut Self) -> Option<T>
    pub fn get(self: &Self, index: u64) -> Option<&T>
    pub fn len(self: &Self) -> u64
    pub fn as_slice(self: &Self) -> &[T]
}
```

#### `collections.map` — Hash Map (DEC-111)
```vela
pub struct Map<K: Hash + Eq, V> { ... }

impl<K: Hash + Eq, V> Map<K, V> {
    pub alloc fn new(arena: &Arena) -> Map<K, V>
    pub alloc fn insert(self: &mut Self, key: K, value: V) -> Option<V>
    pub fn get(self: &Self, key: &K) -> Option<&V>
    pub fn remove(self: &mut Self, key: &K) -> Option<V>
    pub fn contains(self: &Self, key: &K) -> bool
    pub fn len(self: &Self) -> u64
}
```

### Tier 0: Hash (`stdlib/hash/`)

```vela
pub trait Hasher {
    fn write(self: &mut Self, bytes: &[u8])
    fn finish(self: &Self) -> u64
}

pub struct FxHasher { ... }    // Fast, non-cryptographic (DEC-116)
pub struct SipHasher { ... }   // DOS-resistant default
```

### Tier 1: Encoding (`stdlib/encoding/`)

#### `encoding.json` — JSON (Reference: Go `encoding/json`)

**Implementation plan:**
- Separate parser (SAX-style) and tree builder
- Annotation-driven serialization: `#[json{ name: "field_name" }]`
- Streaming support for large documents
- Reference: Go `encoding/json` for API design, correctness, and perf target

```vela
pub io fn encode<T: JsonEncode>(arena: &Arena, value: &T) -> Result<string, JsonError>
pub fn decode<T: JsonDecode>(arena: &Arena, data: string) -> Result<T, JsonError>

// Streaming
pub struct JsonParser { ... }
pub struct JsonEmitter { ... }
```

**Files (each < 500 LOC):**
- `json.vl` — Public API, JsonEncode/JsonDecode traits
- `json_parse.vl` — Recursive descent JSON parser
- `json_emit.vl` — JSON emitter (pretty/compact)

**Test requirements:**
- RFC 8259 full conformance
- Roundtrip fuzz: `decode(encode(x)) == x` for all types
- Edge cases: deeply nested (1000 levels), empty objects/arrays,
  Unicode escapes, numbers at precision limits, duplicate keys,
  trailing commas (reject), NaN/Inf (reject)

#### `encoding.toml` — TOML (Required for `vela.mod`)

```vela
pub fn decode<T: TomlDecode>(arena: &Arena, data: string) -> Result<T, TomlError>
pub io fn encode<T: TomlEncode>(arena: &Arena, value: &T) -> Result<string, TomlError>
```

**Files:**
- `toml.vl` — Public API
- `toml_parse.vl` — TOML lexer/parser (spec v1.0)

#### `encoding.base64` / `encoding.hex`

Small, standalone encoders. One file each.

### Tier 1: Protobuf (`stdlib/proto/`)

**Reference: Go `google.golang.org/protobuf`**

```vela
pub fn encode<T: ProtoMessage>(arena: &Arena, msg: &T) -> Result<&[u8], ProtoError>
pub fn decode<T: ProtoMessage>(arena: &Arena, data: &[u8]) -> Result<T, ProtoError>
```

**Files:**
- `proto.vl` — Public API, ProtoMessage trait
- `encode.vl` — Wire format encoder (varint, zigzag, length-delimited)
- `decode.vl` — Wire format decoder
- `any.vl` — Proto Any support (DEC-044)

**Test requirements:**
- Wire format compatibility with Go protobuf implementation
- Unknown field preservation
- Varint edge cases (max u64, negative i32 as u64)
- Nested message depth limits

### Tier 1: Crypto (`stdlib/crypto/`)

**All implementations use C reference code (FIPS/RFC) as optimization targets.**

| Module | Reference | Key Test Vectors |
|--------|-----------|-----------------|
| `sha256.vl` | FIPS 180-4 | NIST CAVP vectors |
| `sha512.vl` | FIPS 180-4 | NIST CAVP vectors |
| `hmac.vl` | RFC 2104 | RFC 4231 test vectors |
| `aes.vl` | FIPS 197 | NIST Known Answer Tests |
| `random.vl` | OS CSPRNG | Statistical tests |
| `constant_time.vl` | — | Timing analysis |

**AES implementation strategy:**
- Software fallback (always available)
- Hardware AES-NI intrinsics (x86-64 with `@platform` guard)
- Hardware ARMv8 crypto extensions (AArch64 with `@platform` guard)

---

## 3. Stdlib Implementation Strategy

### Phase 1: Bootstrap Stdlib (M0–M1)

Port and extend stage1's stdlib0:

| stdlib0 Module | Stage2 Mapping | Action |
|---------------|----------------|--------|
| `runtime/*` | `runtime/common/*` | Refactor, split per profile |
| `mem/arena` | `stdlib/mem/arena.vl` | Extend with reset, stats |
| `string/*` | `stdlib/string/*` | Rewrite with Format trait |
| `collections/*` | `stdlib/collections/*` | Add generics, iterators |
| `fmt/*` | `stdlib/core/format.vl` | Rewrite per DEC-113 |
| `fs/*` | `stdlib/fs/*` | Extend, add temp files |
| `io/*` | `stdlib/io/*` | Add buffered I/O |
| `os/*` | `stdlib/os/*` | Add signal, args parsing |
| `math/*` | `stdlib/core/math.vl` | Pure math in core |
| `hash/*` | `stdlib/hash/*` | Add SipHash, CRC |
| `ascii/*` | `stdlib/core/ascii.vl` | Move to core |
| `intern/*` | `stdlib/string/intern.vl` | Integrate with arena |
| `path/*` | `stdlib/fs/path.vl` | Merge into fs |

### Phase 2: Encoding and Crypto (M9)

Implement using C/Go reference code as exact optimization targets:

1. **JSON** — Goal: match Go `encoding/json` output byte-for-byte
2. **TOML** — Required for `vela.mod` parsing; conformance with TOML v1.0
3. **Protobuf** — Goal: wire-compatible with Go protobuf
4. **SHA-256** — Goal: match C reference performance (within 2×)
5. **AES** — Goal: use hardware intrinsics where available

### Phase 3: Platform Extensions (M7/M9)

Networking, IPC, embedded HAL — implemented per-platform with
`@platform(...)` guards.

---

## 4. Reference Implementation Methodology

For JSON, protobuf, and crypto, we follow this workflow:

```
1. Port exact C/Go reference test vectors into Vela test blocks
2. Implement Vela version guided by reference code structure
3. Verify byte-for-byte output compatibility
4. Profile against reference: measure cycles, allocations
5. Optimize Vela version, keeping tests green
6. Document any performance gap with explanation
```

This serves dual purposes:
- **Validates correctness** — any deviation from reference is a bug
- **Validates codegen quality** — if Vela is 10× slower than C, the compiler
  has an optimization gap worth investigating

---

## 5. Size Impact by Target

| Target | Expected stdlib footprint | Notes |
|--------|--------------------------|-------|
| x86-64 OS | ~2 MB (full stdlib) | Everything available |
| ARM Cortex-M4 | ~50–200 KB | Tier 0 + 0.5 + embedded |
| WASM | ~100–500 KB | Tier 0 + 0.5 + 1 (partial) |
| AVR | ~2–10 KB | Tier 0 core only |
| MSP430 | ~5–20 KB | Tier 0 core + limited mem |

The compiler performs dead code elimination — only used functions are linked.
Unicode tables (~125 KB) are only included if unicode profile is selected
(DEC-127). Embedded targets default to `ascii` profile.
