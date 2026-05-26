# Vela Crypto Library — Design Document

## Goals

Build a **pure-Vela, in-house crypto library** (`std.crypto`) that combines:
- **Go's completeness** — full algorithm coverage, pure implementation (no C deps)
- **mbedtls's configurability** — fine-grained feature selection via compile-time config
- **Rust's feature-gate ergonomics** — `features = ["tls", "aes-gcm"]` style opt-in
- **Vela's concurrency** — safe use from lightweight tasks and OS threads
- **Embedded suitability** — sub-10KB ROM footprint for minimal configs

---

## Reference Analysis

### mbedtls Configuration Model

mbedtls uses a **single header file** (`mbedtls_config.h`) with ~80 `#define` macros.
Each macro enables a module or feature. Dependencies are enforced by a separate
`check_config.h` that `#error`s on invalid combinations.

**Key design elements:**
- `MBEDTLS_CONFIG_FILE` — override the entire config
- `MBEDTLS_USER_CONFIG_FILE` — layer user overrides on top of defaults
- `PSA_WANT_ALG_*` / `PSA_WANT_KEY_TYPE_*` — algorithm-level granularity
- Preset configs: `config-symmetric-only.h` (no asymmetric), `config-thread.h` (ECC-only IoT), `config-suite-b.h` (TLS Suite B)
- `_ALT` suffix macros allow swapping implementations (HW accel, custom backends)
- Thread safety is opt-in: `MBEDTLS_THREADING_C` + `MBEDTLS_THREADING_PTHREAD`

**Minimal embedded subset** (Thread profile): ~12 PSA_WANT defines + 10 module defines.
Result: AES-CCM + SHA-256 + ECC P-256 + DTLS 1.2 in <30KB code.

**Strengths:** Extremely fine-grained, proven in production embedded (ARM Cortex-M).
**Weaknesses:** C preprocessor conditionals everywhere; hard to reason about valid combos.

### Go Crypto Organization

Go uses **packages as configuration units**. You import what you use:

```
crypto/aes     → AES block cipher
crypto/sha256  → SHA-256
crypto/tls     → full TLS (imports all needed crypto)
crypto/rand    → OS entropy + DRBG
```

**Key design elements:**
- Build tags (`//go:build !purego`) select assembly vs generic implementations
- `crypto/internal/fips140/` — separate namespace for FIPS-certified code paths
- `crypto/boring/` — BoringCrypto backend (alternative implementation)
- Each package is self-contained; no global config header
- Goroutine-safe by design: `crypto/rand.Reader` explicitly documented as concurrent-safe
- FIPS mode: `//go:build boringcrypto` or internal FIPS policy enforcers

**Strengths:** Clean package boundaries, no conditional compilation hell, easy to audit.
**Weaknesses:** No sub-package granularity (import `crypto/tls` → get everything); binary size not optimizable without linker dead-code elimination.

### Rust Feature Gates

Rust crates use `Cargo.toml` features:
```toml
[features]
default = ["aes", "sha2"]
tls = ["aes", "sha2", "hmac", "hkdf", "x25519"]
aes = []
sha2 = []
full = ["tls", "rsa", "ecdsa", "chacha20"]
```

**Strengths:** Declarative, composable, cargo resolves feature unification.
**Weaknesses:** Feature explosion in large crates; additive-only model (can't subtract).

---

## Vela Design: `std.crypto`

### Configuration via `vela.mod` (Kconfig-inspired)

```toml
[dependencies]
std.crypto = { version = "0.1", features = ["aes-gcm", "sha256", "ecdsa-p256"] }

# Or for TLS:
std.crypto = { version = "0.1", features = ["tls-1.3"] }

# Minimal embedded:
std.crypto = { version = "0.1", features = ["aes-ccm", "sha256"] }
```

The compiler reads features at build time and emits only the selected modules.
Unlike mbedtls's preprocessor approach, Vela uses **module-level conditional compilation**:

```vela
// std/crypto/aes/aes.vl
@feature("aes")
pub module std.crypto.aes

// Only compiled when "aes" feature is active
pub struct Block { ... }
pub fn encrypt(key: &Key, plaintext: &[u8]) &[u8] { ... }
```

### Feature Dependency Graph

```
tls-1.3
├── aes-gcm
│   ├── aes
│   └── ghash
├── chacha20-poly1305
│   ├── chacha20
│   └── poly1305
├── sha256
├── sha384 → sha512
├── hkdf → hmac → sha256|sha384
├── ecdsa-p256 → ecc-p256 → bigint
├── x25519 → curve25519
├── ed25519 → curve25519 + sha512
└── rand → os-entropy + ctr-drbg → aes

tls-1.2
├── (all of tls-1.3)
├── rsa → bigint + sha256
├── aes-cbc → aes
└── hmac-sha256 → hmac → sha256

embedded-minimal
├── aes-ccm → aes
├── sha256
└── ecc-p256 → bigint
```

### Module Layout

```
std/crypto/
├── crypto.vl           # Top-level re-exports, feature resolution
├── config.vl           # Feature definitions, dependency validation
│
├── hash/
│   ├── sha256.vl       # @feature("sha256")
│   ├── sha512.vl       # @feature("sha512")
│   ├── sha3.vl         # @feature("sha3")
│   ├── blake3.vl       # @feature("blake3")
│   └── md5.vl          # @feature("md5") — legacy only
│
├── cipher/
│   ├── aes.vl          # @feature("aes") — block cipher core
│   ├── aes_gcm.vl      # @feature("aes-gcm")
│   ├── aes_ccm.vl      # @feature("aes-ccm")
│   ├── aes_cbc.vl      # @feature("aes-cbc")
│   ├── chacha20.vl     # @feature("chacha20")
│   └── poly1305.vl     # @feature("poly1305")
│
├── mac/
│   ├── hmac.vl         # @feature("hmac")
│   └── cmac.vl         # @feature("cmac")
│
├── kdf/
│   ├── hkdf.vl         # @feature("hkdf")
│   ├── pbkdf2.vl       # @feature("pbkdf2")
│   └── argon2.vl       # @feature("argon2")
│
├── ecc/
│   ├── p256.vl         # @feature("ecc-p256")
│   ├── p384.vl         # @feature("ecc-p384")
│   ├── curve25519.vl   # @feature("curve25519")
│   ├── ecdsa.vl        # @feature("ecdsa-p256") or @feature("ecdsa-p384")
│   ├── ecdh.vl         # @feature("ecdh")
│   ├── x25519.vl       # @feature("x25519")
│   └── ed25519.vl      # @feature("ed25519")
│
├── rsa/
│   ├── rsa.vl          # @feature("rsa")
│   ├── pkcs1v15.vl     # @feature("rsa")
│   └── oaep.vl         # @feature("rsa")
│
├── pqc/                # Post-quantum (future)
│   ├── mlkem.vl        # @feature("mlkem")
│   └── mldsa.vl        # @feature("mldsa")
│
├── rand/
│   ├── rand.vl         # @feature("rand") — always available
│   ├── os_entropy.vl   # Platform-specific entropy source
│   └── ctr_drbg.vl     # @feature("ctr-drbg")
│
├── tls/
│   ├── tls.vl          # @feature("tls-1.3") or @feature("tls-1.2")
│   ├── handshake.vl
│   ├── record.vl
│   ├── cipher_suite.vl
│   └── x509.vl         # @feature("x509")
│
├── internal/
│   ├── bigint.vl       # Multi-precision arithmetic (used by RSA, ECC)
│   ├── constant_time.vl # Timing-safe comparisons
│   ├── endian.vl       # Byte-order conversions
│   └── wipe.vl         # Secure memory zeroing (Secret<T> support)
│
└── platform/
    ├── generic.vl      # Pure-Vela implementations (default)
    ├── arm64.vl        # @platform(arch: "arm64") — NEON/AES-NI intrinsics
    ├── x86_64.vl       # @platform(arch: "x86_64") — AES-NI, SHA-NI
    └── hw_accel.vl     # Hardware crypto engine abstraction
```

### Configuration Validation (Compile-Time)

Unlike mbedtls's runtime `check_config.h`, Vela validates features at build time:

```vela
// std/crypto/config.vl
@comptime
pub fn validate_features(features: &[Feature]) Result<(), ConfigError> {
    if features.contains("aes-gcm") and not features.contains("aes") {
        return Err(ConfigError.missing_dep("aes-gcm", "aes"))
    }
    if features.contains("tls-1.3") and not features.contains("sha256") {
        return Err(ConfigError.missing_dep("tls-1.3", "sha256"))
    }
    // Auto-resolve: if user requests "tls-1.3", add all required deps
    Ok(())
}
```

### Presets (Like mbedtls configs/)

```toml
# In std.crypto's vela.mod:
[feature-presets]
minimal = ["aes-ccm", "sha256"]                              # ~8KB code
iot-thread = ["aes-ccm", "sha256", "ecc-p256", "ctr-drbg"]  # ~25KB
suite-b = ["aes-gcm", "sha256", "sha384", "ecdsa-p256", "ecdsa-p384", "ecdh"]
tls-modern = ["tls-1.3", "chacha20-poly1305", "x25519", "ed25519"]
full = ["tls-1.3", "tls-1.2", "rsa", "ecdsa-p256", "ecdsa-p384", "x25519", "ed25519", "blake3"]
```

Usage:
```toml
[dependencies]
std.crypto = { version = "0.1", preset = "iot-thread" }
```

---

## Concurrency Design

### Thread Safety Model

The crypto library must work safely in three contexts:
1. **Single lightweight task** (most common)
2. **Multiple lightweight tasks on same OS thread** (cooperative scheduling)
3. **Multiple OS threads** (parallel execution)

**Design principle:** Crypto operations are **stateless functions** where possible.
State-bearing objects (TLS connections, DRBG instances) use Vela's ownership model:

```vela
// Stateless — inherently thread-safe (no shared mutable state)
pub fn sha256(data: &[u8]) [32]u8 { ... }
pub fn aes_gcm_encrypt(key: &Key, nonce: &[12]u8, plaintext: &[u8], aad: &[u8]) Vec<u8> { ... }

// Stateful — owned by one task, moved between tasks explicitly
pub struct TlsConn {
    // Internal state, not Send unless explicitly marked
}

// DRBG — per-task or per-thread, never shared
pub struct CtrDrbg {
    // Each task gets its own instance via Arena
}
```

### Interaction with Vela Async Runtime

```vela
// Crypto operations that might block (TLS handshake, key generation)
// are marked as async when they involve I/O:
io async fn tls_connect(arena: &Arena, addr: string) Result<TlsConn, TlsError> {
    const conn = tcp_connect(addr) await??
    const tls = TlsConn.new(arena, config)
    tls.handshake(&conn) await??  // Non-blocking handshake
    Ok(tls)
}

// Pure computation (hash, encrypt) is NOT async — runs to completion
fn sha256(data: &[u8]) [32]u8 { ... }  // Always fast, no await needed

// Key generation might be slow (RSA) — offer async variant for courtesy
async fn generate_rsa_key(arena: &Arena, bits: u32) Result<RsaKeyPair, CryptoError> {
    // Yields periodically during prime search
    ...
}
```

### Per-Task Entropy

Each lightweight task gets its own DRBG instance (forked from OS entropy at spawn):
```vela
// In task-local storage (like Go's per-goroutine fastrand)
pub fn crypto_rand(buf: &mut [u8]) {
    task_local_drbg().fill(buf)
}
```

This avoids mutex contention on `rand.Reader` that Go solves with atomics.

---

## Platform-Specific Acceleration

Like Go's build tags, Vela uses `@platform` annotations:

```vela
// std/crypto/cipher/aes.vl

@platform(arch: "arm64")
fn aes_encrypt_block(key: &AesKey, block: &mut [16]u8) {
    // Use AESE/AESMC instructions via intrinsics
    intrinsic.arm64.aese(block, key.round_keys[0])
    intrinsic.arm64.aesmc(block)
    // ...
}

@platform(arch: "x86_64")
fn aes_encrypt_block(key: &AesKey, block: &mut [16]u8) {
    // Use AES-NI via intrinsics
    intrinsic.x86.aesenc(block, key.round_keys[0])
    // ...
}

@platform(default)
fn aes_encrypt_block(key: &AesKey, block: &mut [16]u8) {
    // Pure Vela table-lookup implementation
    aes_encrypt_block_generic(key, block)
}
```

### Hardware Crypto Engine (Embedded)

For MCUs with dedicated crypto accelerators:
```vela
@feature("hw-accel")
@platform(target: "stm32h7")
fn aes_encrypt_block(key: &AesKey, block: &mut [16]u8) {
    hw_crypto.submit_aes(key, block)
}
```

---

## Secret Memory Integration (DEC-030)

All key material uses `Secret<T>`:
```vela
pub struct AesKey {
    round_keys: Secret<[16][u8; 16]>  // Zeroized on drop
}

pub struct TlsSession {
    master_secret: Secret<[48]u8>
    // Automatically mlock'd, volatile-zeroed on drop
}
```

---

## Size Budget (Estimates)

| Config | Code Size | RAM (static) |
|--------|-----------|-------------|
| minimal (AES-CCM + SHA-256) | ~8 KB | ~200 B |
| iot-thread (+ECC-P256 + DRBG) | ~25 KB | ~2 KB |
| suite-b (+AES-GCM + ECDSA) | ~40 KB | ~4 KB |
| tls-modern (full TLS 1.3) | ~80 KB | ~16 KB |
| full (TLS 1.2+1.3 + RSA) | ~150 KB | ~32 KB |

For comparison:
- mbedtls Thread config: ~30 KB code
- Go crypto/tls: ~2.8 MB binary (includes runtime)
- Rust rustls: ~400 KB (release, stripped)
- Vela target: between mbedtls and Go in capability, closer to mbedtls in size

---

## Implementation Phases

### Phase 1: Foundations (M9 prerequisite)
- `internal/bigint.vl` — multi-precision arithmetic
- `internal/constant_time.vl` — timing-safe operations
- `internal/wipe.vl` — secure zeroing
- `hash/sha256.vl` — reference hash implementation
- `rand/os_entropy.vl` + `rand/ctr_drbg.vl`

### Phase 2: Symmetric Crypto
- `cipher/aes.vl` — block cipher (generic + platform-specific)
- `cipher/aes_gcm.vl` — AEAD
- `cipher/aes_ccm.vl` — lightweight AEAD
- `cipher/chacha20.vl` + `poly1305.vl`
- `mac/hmac.vl`
- `kdf/hkdf.vl`

### Phase 3: Asymmetric Crypto
- `ecc/p256.vl` — NIST P-256 curve operations
- `ecc/curve25519.vl` — Curve25519
- `ecc/ecdsa.vl` — ECDSA signing/verification
- `ecc/x25519.vl` — ECDH key agreement
- `ecc/ed25519.vl` — EdDSA signatures
- `rsa/rsa.vl` — RSA (PKCS1v1.5 + OAEP)

### Phase 4: TLS
- `tls/record.vl` — TLS record layer
- `tls/handshake.vl` — TLS 1.3 handshake
- `tls/cipher_suite.vl` — negotiation
- `tls/x509.vl` — certificate parsing/validation

### Phase 5: Post-Quantum (Future)
- `pqc/mlkem.vl` — ML-KEM (Kyber successor)
- `pqc/mldsa.vl` — ML-DSA (Dilithium successor)

---

## Key Differences from Existing Libraries

| Aspect | mbedtls | Go crypto | Vela crypto |
|--------|---------|-----------|-------------|
| Config granularity | Macro-level (#define) | Package-level (import) | Feature-level (vela.mod) |
| Dependencies | check_config.h errors | Implicit via imports | Compile-time validation + auto-resolve |
| Thread safety | Opt-in (THREADING_C) | Built-in (goroutine-safe) | Built-in (task-safe + thread-safe) |
| Presets | Config header files | N/A | vela.mod presets |
| HW acceleration | _ALT macros + custom | Build tags + asm | @platform + intrinsics |
| Secret handling | Manual zeroize calls | N/A | Secret<T> (compiler-enforced) |
| Async I/O (TLS) | Callback-based BIO | goroutine + net.Conn | async fn + await |
| Embedded target | Primary use case | Not designed for it | First-class (minimal preset) |
| Binary impact | Only selected code | Dead-code elimination | Only selected modules compiled |
| FIPS compliance | External certification | BoringCrypto / fips140 | Trust tiers + audit tooling |
