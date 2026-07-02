# Copilot Todo — Stdlib Completion

> Source: `docs/stage2/ROADMAP.md` §8, `docs/stage2/TECH_DEBT.md` Phase D
> Last reviewed: 2026-07-01 (reconciled against codebase)
> Status: Most modules fully implemented and tested. Remaining: crypto promotion, `std.regex`, JSON naive-parser limits, dep mgmt.

> ⚠️ **`ROADMAP.md` §8 is stale.** It still lists JSON emit, TCP/UDP, base64,
> hex, toml, time, signal as stubs/not-started. All are **fully implemented
> with tests** per the 2026-07-01 audit. The tables below reflect reality.

These items have **no blockers** — they can be picked up at any time.

---

## JSON Library (s221) — ✅ FULLY COMPLETE

| Task ID | Description | Status | File(s) |
|---------|-------------|--------|---------|
| `s221-json-types` | `JsonValue` enum, `JsonObject`, `JsonArray` | ✅ Done (bcb8dd2) | `src/stdlib/json/json.vl` (186), `json_object.vl` (216), `json_error.vl` (77) |
| `s221-json-parse` | RFC 8259 parser (+ tier2/tier3 backends) | ✅ Done (b941360) | `json_naive.vl` (705) + `encoding/json/tier0..3/parse*.vl` (4113 total) |
| `s221-json-emit` | JSON emitter (compact + pretty + builder) | ✅ Done | `encoding/json/emit.vl` (362, `json_emit_pretty`/`json_emit_compact`), `emit_v2.vl` (221, DualBuffer builder). Tests: t817, t818, t872 |
| `s221-json-serde` | Struct ↔ JSON via generics + trait dispatch + codegen | ✅ Done (88dfd33) | `encoding/json/serde.vl` (419, `SerdeRegistry`), `src/codegen/json_serialize.vl` (262, `@json` codegen via LLVM C API). Tests: t825, t830, t873, t978 |
| `s221-json-simd` | SIMD JSON backend (simdjson-style) | ✅ Done | `encoding/json/tier2/structural_simd.vl` (454), `structural.vl` (213), `tape.vl` (320). Branchless + 2x-unrolled scanners. Tests: t859, t811, t813, t816 |
| `s221-verify` | Full roundtrip verification | ✅ Done | t818_json_roundtrip |

### JSON Parser Known Limitations (naive parser only — still open)

1. ~~f64 arithmetic broken~~ ✅ Resolved (095871a).
2. **Integer limit at 18 digits** — `src/stdlib/json/json_naive.vl:451-457`
   rejects valid 19-digit `i64` values like `9223372036854775807`.
   Conservative bound to prevent silent overflow without checked arithmetic.
   Fix when velac2 supports checked arithmetic. *(Note: tier2/tier3 parsers
   use different code paths and may not share this limit — unverified.)*
3. **Non-ASCII `\uXXXX` → "?"** — `src/stdlib/json/json_naive.vl:344-346`
   emits `?` for codepoints > 127. The helper `__vela_utf8_encode` does
   **not exist** anywhere in the codebase (only referenced in docs/comments).
   Fix by adding `__vela_utf8_encode(codepoint: i64) string` to runtime.

---

## Crypto (s222) — ✅ ALL ALGORITHMS PROMOTED into std.crypto

All requested algorithms are **fully implemented, NIST/RFC-test-vector
verified, AND promoted into the importable `std.crypto` module**
(`src/stdlib/crypto/*.vl`, ~5400 LOC). The non-cryptographic FNV/LCG
stubs were removed from `crypto.vl` (heavy development, no callers).

| Algorithm | File | Status |
|-----------|------|--------|
| SHA-256 (FIPS 180-4) | `crypto/sha256.vl` | ✅ PROMOTED (t998, vs shasum) |
| HMAC-SHA-256 (RFC 2104/4231) | `crypto/sha256.vl` | ✅ PROMOTED (t999, vs Python hmac) |
| SHA-512 (FIPS 180-4) | `crypto/sha512.vl` | ✅ PROMOTED (t960, vs shasum) |
| HKDF-SHA-256 (RFC 5869) | `crypto/hkdf.vl` | ✅ PROMOTED (t1006) |
| BigInt (32-limb) | `crypto/bigint.vl` | ✅ PROMOTED (t1000) |
| AES-128/256 | `crypto/aes.vl` | ✅ PROMOTED (t1001) |
| ChaCha20 (RFC 8439) | `crypto/chacha20.vl` | ✅ PROMOTED (t1002) |
| Poly1305 (RFC 8439) | `crypto/poly1305.vl` | ✅ PROMOTED (t1003) |
| AEAD: ChaCha20-Poly1305 + AES-GCM | `crypto/aead.vl` | ✅ PROMOTED (t1007) |
| fe25519 (Curve25519 field) | `crypto/fe25519.vl` | ✅ PROMOTED (t1004) |
| X25519 (RFC 7748) | `crypto/x25519.vl` | ✅ PROMOTED (t1008) |
| Ed25519 (RFC 8032) | `crypto/ed25519.vl` + `ed25519_point.vl` | ✅ PROMOTED (t1009) |
| P-256 field+point | `crypto/p256_field.vl` + `p256_point.vl` | ✅ PROMOTED (t1005) |
| ECDSA P-256 verify | (uses p256 + bigint) | ✅ PROMOTED (t1010) |
| RSA (PKCS#1 v1.5) | `crypto/rsa.vl` | ✅ PROMOTED (t1011) |

**Cross-file pub calls** confirmed working within stdlib_lib: p256_point→
p256_field, ed25519→ed25519_point→fe25519, aead→aes/chacha20/poly1305,
rsa→bigint, hkdf→sha256(HMAC), x25519→fe25519, ecdsa→p256+bigint.

**Remaining gaps:**
- ECDSA **sign** (s = k^-1(z+rd) mod n): requires a mod-n Montgomery domain
  (separate from the mod-p point-ops domain) — deferred. Verify + Fermat
  inverse (needed for sign) are proven.
- **CSPRNG** (`getrandom`/`arc4random` or CTR-DRBG/HMAC-DRBG): still not
  implemented. t938 has only xoshiro256** (non-crypto). This is the only
  genuinely-missing crypto piece.
- `s222-tag`: tag `stage2-s222` not yet created.

---

## Networking (s223) — ✅ FULLY COMPLETE

| Task ID | Description | Status | File(s) |
|---------|-------------|--------|---------|
| `s223-tcp` | TCP listener + connection | ✅ Done | `src/stdlib/net_tcp.vl` (143: `tcp_listen`/`tcp_accept`/`tcp_connect`/`tcp_send_str`/`tcp_recv_str`/`tcp_close`/`tcp_echo_*`) + `runtime/net_helpers.ll` (real `@net_tcp_listen`/`@net_tcp_accept`/`@net_tcp_connect`/send/recv/close/shutdown). Tests: `src/tools/net_test.vl` (526), t771, t773 |
| `s223-udp` | UDP socket | ✅ Done | `src/stdlib/net_udp.vl` (92: `udp_bind`/`udp_get_port`/`udp_send_str`/`udp_recv_str`/`udp_close`/`udp_recv_once`) + `runtime/net_helpers.ll` (`@net_udp_bind`/`@net_udp_sendto`/`@net_udp_recvfrom`). Tests: `net_test.vl` |
| `s223-test-net` | Tests: echo server | ✅ Done | fork-based TCP+UDP server/client in `net_test.vl` |
| `s223-verify` | TCP echo test passes | ✅ Done | — |
| `s223-tag` | Tagged `stage2-s223` | ⬜ Pending (tag not created) | — |

> **Discrepancy resolved:** `TECH_DEBT.md:133` marks `std.net` done —
> **correct**. `ROADMAP.md:204-205` marks TCP/UDP as stubs — **stale/wrong**.
> The `.ll` contains full bidirectional TCP (listen+connect+accept+send+recv)
> and full UDP (bind+sendto+recvfrom), not "listener scaffolding only."

---

## Additional Stdlib — mostly DONE

| Module | Status | File | Notes |
|--------|--------|------|-------|
| `std.encoding.json` (emit) | ✅ Done | see s221 above | — |
| `std.encoding.base64` | ✅ Done | `src/stdlib/encoding/base64.vl` (344) | RFC 4648 std + URL-safe, 20 inline tests |
| `std.encoding.hex` | ✅ Done | `src/stdlib/encoding/hex.vl` (334) | lower/upper encode, decode, `hex_dump`, 19 inline tests + t991 |
| `std.encoding.toml` (full) | ✅ Done | `encoding/toml.vl` (500), `toml_parse.vl` (686), `toml_lex.vl` (303) | `TomlValue`/`TomlDoc`/`toml_parse_into` + accessors. Tests: t752, t762 |
| `std.encoding.protobuf` | ✅ Done (wire fmt) | `encoding/protobuf.vl` (478) | Wire-format encode/decode (varint/64-bit/len-delimited/32-bit), 15 inline tests. Schema-based API may still be Stage 3 (DEC-044) |
| `std.crypto.*` | ⚠️ see s222 above | — | Algorithms exist in tests, not in module |
| `std.net.tcp` | ✅ Done | see s223 above | — |
| `std.net.udp` | ✅ Done | see s223 above | — |
| `std.time` (full) | ✅ Done | `src/stdlib/time.vl` (424) | `Duration` + arithmetic/formatting/calendar (DEC-116). 13 pub fns, 12 inline tests + t216 |
| `std.os.signal` | ✅ Done | `src/stdlib/signal.vl` (386) | POSIX signal name/number, signal-set ops (DEC-116). 13 pub fns, 10 inline tests + t218 |
| `std.regex` | ⬜ MISSING | — | No `.vl` regex stdlib exists. Deferred. |

---

## Dependency Management (s219) — partial

`vela mod` tool exists with init/add. These features are missing:

| Task ID | Description | Status |
|---------|-------------|--------|
| `s219-mvs` | Minimum Version Selection | ⬜ Not started |
| `s219-mod-vendor` | Package vendoring | ⬜ Blocked on HTTP client |
| `s219-mod-tidy` | Unused dep removal | ⬜ Blocked on import analysis |

---

## Workaround Cleanup (low priority)

Now that escape sequences work (`t397`), the `fmt_newline_str()` / `fmt_tab_str()`
workaround pattern in ~15 files can be gradually replaced with direct `"\n"` /
`"\t"` string literals. Not urgent — workarounds still function correctly.
