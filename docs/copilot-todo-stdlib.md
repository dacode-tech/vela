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

## Crypto (s222) — algorithms DONE in tests, promotion IN PROGRESS

**Critical distinction:** All requested algorithms are **fully implemented
and NIST/RFC-test-vector verified** in `bootstrap/tests/velac2/t9XX_crypto_*.vl`
(27 files, ~14k lines). Promotion into the importable `std.crypto` module is
underway — SHA-256 + HMAC-SHA-256 are now in `src/stdlib/crypto/sha256.vl`.

| Task ID | Algorithm | Impl status (tests) | `std.crypto` module | Model |
|---------|-----------|---------------------|---------------------|-------|
| `s222-sha256` | SHA-256 (FIPS 180-4) | ✅ FULL — t934 | ✅ **PROMOTED** — `crypto/sha256.vl` `crypto_sha256` (verified t998, NIST vectors) | opus |
| `s222-hmac` | HMAC-SHA-256 (RFC 2104/4231) | ✅ FULL — t936 | ✅ **PROMOTED** — `crypto/sha256.vl` `crypto_hmac_sha256` + `crypto_hmac_sha256_buf` (verified t999, RFC 4231 TC1–TC4) | opus |
| — (bonus) | SHA-512 | ✅ FULL — t954 | ⬜ not exposed | opus |
| `s222-random` | CSPRNG (getrandom/arc4random) | ⚠️ t938 is xoshiro256** (non-crypto); CTR-DRBG/HMAC-DRBG deferred | ⬜ LCG stub | opus |
| — (bonus) | RSA (PKCS#1 v1.5) | ✅ FULL — t958 | ⬜ not exposed | opus |
| — (bonus) | Ed25519 (RFC 8032) | ✅ FULL — t955 | ⬜ not exposed | opus |
| — (bonus) | X25519 (RFC 7748) | ✅ FULL — t953 | ⬜ not exposed | opus |
| — (bonus) | ECDSA P-256 (sign+verify) | ✅ FULL — t950/t951 | ⬜ not exposed | opus |
| — (bonus) | AEAD (ChaCha20-Poly1305, AES-GCM) | ✅ FULL — t957 (constant-time tag verify) | ⬜ not exposed | opus |
| `s222-test-crypto` | Tests: NIST vectors | ✅ All wired in `tests/BUILD.bazel` | — | — |
| `s222-verify` | Passes NIST test vectors | ✅ Verified | — | — |
| `s222-tag` | Tagged `stage2-s222` | ⬜ Pending (partial promotion — SHA-256/HMAC done, others remain) | — | — |

**Promotion progress (2026-07-01):** SHA-256 + HMAC-SHA-256 promoted into
`src/stdlib/crypto/sha256.vl` (added to `_STDLIB_MODULES`). New tests
`t998_crypto_stdlib_sha256` (NIST vectors, verified vs `shasum`) and
`t999_crypto_stdlib_hmac` (RFC 4231 TC1–TC4, verified vs Python `hmac`).
Supporting intrinsics at `runtime/crypto_intrinsics.ll`. Remaining: promote
SHA-512, RSA, Ed25519, X25519, ECDSA, AEAD; implement CSPRNG.

**CSPRNG gap:** No `getrandom`/`arc4random` syscall shim exists in Vela
sources. t938 explicitly defers CTR-DRBG/HMAC-DRBG. This is the only
genuinely-not-implemented crypto piece.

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
