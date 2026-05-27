# Secure Memory Erasure — Implementation Design

## Status

| Layer | Implementation | Status |
|-------|---------------|--------|
| LLVM intrinsic: volatile byte wipe | `__vela_crypto_wipe` | ✅ Done (crypto_intrinsics.ll) |
| LLVM intrinsic: CT compare | `__vela_crypto_ct_compare` | ✅ Done |
| LLVM intrinsic: CT select | `__vela_crypto_ct_select` | ✅ Done |
| Vela-level `secure_wipe()` function | `std.crypto.internal.wipe` | ✅ Done (t937) |
| Compiler-enforced `Secret<T>` | DEC-030 | 🔲 Requires compiler support |
| SecureAllocator + mlock | DEC-030 | 🔲 Requires runtime support |
| Assembly-level verification | `--verify-secrets` | 🔲 Future |

---

## The Problem

When a crypto operation finishes, key material (AES round keys, ChaCha state,
HMAC internal buffers, DH private scalars) must be **reliably erased**. Three
threats must be addressed:

1. **Dead Store Elimination (DSE)** — optimizer removes memset if buffer isn't
   read afterward (CWE-14, 20 years of CVEs)
2. **Stack copies from moves** — Rust/C++ move semantics may copy data to new
   stack frame while old frame retains it
3. **Swap to disk** — OS may page out secret memory to swap partition

---

## State of the Art (2024–2025)

| Approach | Mechanism | Weakness |
|----------|-----------|----------|
| `memset_explicit` (C23) | Standard function | Some implementations buggy (emit non-volatile IR) |
| `explicit_bzero` (glibc 2.25+) | Compiler-opaque call | Not portable; LTO can still see through it |
| `SecureZeroMemory` (Windows) | Volatile write loop | Windows-only |
| Volatile pointer loop | `volatile char *p` | Byte-by-byte (no vectorization); still fragile |
| `asm volatile("" ::: "memory")` | Compiler barrier | LLVM Bug #15495: DSE sometimes ignores asm barriers |
| Rust `zeroize` crate | `write_volatile` + `compiler_fence` | Library-level; stack copy problem on moves |
| **Vela approach** | **Volatile store in IR + acq_rel fence** | **Cannot be elided; single-instruction branchless** |

### Why Vela's approach is superior

Our `__vela_crypto_wipe` emits:
```llvm
store volatile i8 0, ptr %addr    ; per-byte volatile store
fence acq_rel                     ; prevents reordering past wipe
```

LLVM's DSE pass explicitly checks `isVolatile()` and skips volatile stores.
The `fence acq_rel` prevents code motion past the wipe point. Together, these
provide a **double guarantee** that no optimization pass can remove the zeroing.

Unlike C's `explicit_bzero` (which is compiler-opaque but LTO-transparent),
our volatile stores are semantically preserved through ALL optimization levels
including LTO — LLVM treats volatile as an I/O-visible side effect that must
be preserved in the final binary.

---

## Current Implementation: `crypto_intrinsics.ll`

### Primitives Available Now

```vela
// Declarations for velac2 code:
fn __vela_crypto_wipe(ptr: i64, count: i64) void
fn __vela_crypto_ct_compare(a: i64, b: i64, len: i64) i64
fn __vela_crypto_ct_select(cond: i64, a: i64, b: i64) i64
```

### Usage Pattern in Phase 2+ Crypto

```vela
fn aes_encrypt(key: i64, pt: i64, ct: i64) void {
    // Expand key into round_keys buffer
    const round_keys = calloc(11, 128)  // 11 round keys × 16 bytes
    aes_key_expand(key, round_keys)

    // Encrypt using round keys
    aes_encrypt_block(round_keys, pt, ct)

    // CRITICAL: wipe expanded key material before freeing
    __vela_crypto_wipe(round_keys, 1408)  // 11 * 128 bytes
    free(round_keys)
}
```

### Bitwise Operations (Also in `crypto_intrinsics.ll`)

| Function | LLVM Instruction | Purpose |
|----------|-----------------|---------|
| `__vela_crypto_lshr(x, n)` | `lshr i64` | Logical (zero-filling) right shift |
| `__vela_crypto_rotr32(v, n)` | shift+or, masked | SHA-256, AES MixColumns |
| `__vela_crypto_rotr64(v, n)` | `@llvm.fshr.i64` | SHA-512 |
| `__vela_crypto_rotl64(v, n)` | `@llvm.fshl.i64` | xoshiro PRNG, SipHash |
| `__vela_crypto_bswap64(x)` | `@llvm.bswap.i64` | Endian conversion |
| `__vela_crypto_clz(x)` | `@llvm.ctlz.i64` | Bigint normalization |
| `__vela_crypto_lshr32(v, n)` | `and` + `lshr` | SHA-256 σ functions |

These are **all branchless** — critical for constant-time crypto. The previous
workaround (`if x >= 0 { ... } else { ... }`) leaked the sign bit through
timing, which is a real side-channel in GF(2^128) multiplication.

---

## Path to Full `Secret<T>` (DEC-030)

### Phase A: Immediate (What We Have Now)

Manual wipe discipline using `__vela_crypto_wipe()`:
- Caller is responsible for wiping sensitive buffers
- No compiler enforcement
- Works correctly but relies on programmer discipline

### Phase B: RAII Wipe Pattern (Library-Level)

Once the compiler supports defer + arena:
```vela
fn with_key(key_data: &[u8], arena: &Arena) {
    const expanded = arena.alloc(176)
    defer __vela_crypto_wipe(expanded, 176)

    aes_key_expand(key_data, expanded)
    // ... use expanded ...
}  // defer fires: wipe guaranteed even on early return
```

### Phase C: `Secret<T>` Compiler Integration

Full DEC-030 implementation requires:
1. Type system: `Secret<T>` wrapper known to compiler
2. Drop glue: compiler auto-inserts volatile wipe on scope exit
3. Move semantics: source location zeroed after move
4. `expose()` block: borrow-checked access
5. `SecureAllocator`: mlock + guard pages

### Phase D: Assembly Verification

Automated CI checks that volatile stores survive at all `-O` levels:
```bash
vela build --emit=asm -O3 --lto secret_test.vl
grep -q 'strb wzr' secret_test.s  # ARM64: byte store of zero
# Verify the store is NOT eliminated
```

---

## Design Decisions for Phase 3 Crypto

For the upcoming ECC/RSA implementations, sensitive data includes:
- **Private scalar `d`** (32 bytes for P-256, 32 bytes for Curve25519)
- **Nonce `k`** for ECDSA (32 bytes — catastrophic if leaked)
- **RSA private exponents** (256+ bytes)
- **Intermediate Montgomery form values** during scalar multiplication

### Wipe Points

Every crypto function that handles key material must wipe before return:
1. After key expansion (AES round keys)
2. After scalar multiplication intermediates (ECC point operations)
3. After ECDSA nonce `k` is used
4. After RSA-CRT intermediate values (dp, dq, qinv results)
5. After HKDF/HMAC internal state

### Pattern for Phase 3 Code

```vela
fn ecdsa_sign(priv_key: i64, msg_hash: i64, sig_out: i64) i64 {
    // Allocate scratch for sensitive intermediates
    const scratch = calloc(16, 8)  // 128 bytes for k, kinv, r, s intermediates

    // Generate nonce k (deterministic per RFC 6979)
    ecdsa_gen_k(priv_key, msg_hash, scratch)

    // Compute signature
    const result = ecdsa_compute_rs(scratch, msg_hash, priv_key, sig_out)

    // MANDATORY: wipe all intermediates including k
    __vela_crypto_wipe(scratch, 128)
    free(scratch)
    return result
}
```

---

## Platform Considerations

| Platform | mlock | Volatile stores | Fence |
|----------|-------|----------------|-------|
| Linux (glibc) | ✅ mlock2() | ✅ preserved | ✅ MFENCE/DMB |
| macOS | ✅ mlock() | ✅ preserved | ✅ DMB ISH |
| WASM | ❌ N/A (no swap) | ✅ preserved | ⚠️ single-threaded (fence is no-op) |
| Bare-metal ARM | ❌ N/A (no OS) | ✅ preserved | ✅ DMB |
| RISC-V embedded | ❌ N/A | ✅ preserved | ✅ FENCE |

For embedded targets without an OS, swap-to-disk is not a concern.
Volatile stores still prevent DSE regardless of platform.

---

## Comparison with Other Languages

| Feature | Go | Rust (zeroize) | Vela (current) | Vela (DEC-030) |
|---------|-----|---------------|----------------|----------------|
| Anti-DSE wipe | ❌ No guarantee | ✅ write_volatile | ✅ volatile store | ✅ compiler-enforced |
| Constant-time ops | ❌ Manual | ✅ subtle crate | ✅ intrinsics | ✅ intrinsics |
| No-leak formatting | ❌ Manual | ✅ secrecy crate | ❌ Manual | ✅ Secret<T> |
| Move-zeroing | N/A (GC) | ⚠️ Stack copy bug | ❌ Manual | ✅ Ptr-stable alloc |
| mlock | ❌ Manual | ✅ memsec crate | ❌ Future | ✅ SecureAllocator |
| Swap protection | ❌ | ✅ Optional | ❌ | ✅ Default for Secret |

---

## Summary

**For Phase 3 crypto work**, we use the manual pattern:
- Allocate scratch buffers with `calloc`
- Call `__vela_crypto_wipe(ptr, byte_count)` before `free()`
- Use `__vela_crypto_ct_compare` for MAC verification
- Use `__vela_crypto_ct_select` for branchless conditionals on secret data
- All bitwise operations via `__vela_crypto_lshr` etc. (branchless, constant-time)

This gives us **correct, secure crypto** today. Full `Secret<T>` ergonomics
come later when the compiler is ready (DEC-030, Phase C).
