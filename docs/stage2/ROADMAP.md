# Vela Compiler — Remaining Work Roadmap

> What needs to be done, in what order, and why.

**Created:** 2026-03-31
**Current state:** 159 source files, ~41K LOC, 279/280 tests passing (1 quarantined),
self-hosted, triple-build fixed-point verified, typed ABI infrastructure built.

---

## Status at a Glance

| Area | Done | Remaining | Blocked By |
|------|------|-----------|------------|
| Milestones M0–M11 | ✅ 11/11 | — | — |
| Phase 2 (S2.12–S2.27) | 113/132 tasks | 19 tasks | See below |
| DECs implemented | 92/132 | 40 deferred to Stage 3 | Design choice |
| Self-hosting | ✅ verified | — | — |
| i64 → Typed ABI | Infrastructure built | Activation (P0.1–P0.4) | Seed refresh |
| Stdlib (production) | Stubs/scaffolding | JSON, crypto, net, time | None (can start now) |
| FFI user syntax | Enforcement done | Parser wiring for `foreign` blocks | Typed ABI |
| SVD tooling | MMIO types done | SVD parser + code generation | None |
| Test count | 279 passing | t442 quarantined (ABI) | Typed ABI |

---

## Phase 1: Foundation Fixes (No External Dependencies)

These can be done NOW with the current compiler. No ABI changes needed.

### P1.1 — Stdlib: JSON (S2.21)

**Goal:** RFC 8259-compliant JSON parser and emitter.

**Why first:** JSON is needed by toolchain (test output, LSP messages, build
event protocol), module registry responses, and config files. Zero blockers —
pure algorithmic code that exercises string handling, lists, and recursion.

**Files:**
- `src/stdlib/encoding/json/parser.vl` — Recursive descent, arena-allocated AST
- `src/stdlib/encoding/json/emitter.vl` — Serialize JsonValue → string
- `src/stdlib/encoding/json/types.vl` — JsonValue enum (Null, Bool, Number, String, Array, Object)

**Tests:** Parse roundtrip, nested objects, Unicode escapes, number edge cases
(leading zeros, exponents), error recovery, large documents.

**Reference:** Use existing C/Go JSON implementations as optimization baselines.

### P1.2 — Stdlib: Crypto (S2.22)

**Goal:** SHA-256, HMAC-SHA256, CSPRNG — needed for module integrity verification.

**Files:**
- `src/stdlib/crypto/sha256.vl` — FIPS 180-4 reference implementation
- `src/stdlib/crypto/hmac.vl` — RFC 2104 HMAC using SHA-256
- `src/stdlib/crypto/random.vl` — `getrandom(2)` / `arc4random` wrapper

**Tests:** NIST test vectors (SHA-256), RFC 4231 test vectors (HMAC),
entropy quality checks (chi-squared on random output).

**Reference:** Use C reference implementations for correctness comparison.

### P1.3 — Lexer/Parser Fixes (Priority 1 Codegen)

Quick fixes that improve correctness without ABI changes:

| Issue | Fix | Effort |
|-------|-----|--------|
| P-LIVE-031: Escape sequences | Lexer: `\n` → 0x0A, `\"` → 0x22 | 0.5 day |
| P-LIVE-033: Hex/binary literals | Lexer: `0xFF`, `0b1010` parsing | 0.5 day |
| P-LIVE-011: Module-level const=0 | Codegen: default initializer | 0.5 day |
| P-LIVE-036: String interpolation | Codegen: escape in interpolated strings | 0.5 day |

---

## Phase 2: Typed ABI Activation (Critical Path)

The i64 ABI is the single largest technical debt. All values are `i64`, causing:
- Struct field access corruption for cross-module types
- 5+ argument drops on function calls
- Enum payload corruption for large variants
- String/pointer type confusion

Infrastructure is **already built** (commits s217, c23612e). Activation requires
a careful seed refresh.

### P2.1 — Typed Function Signatures (P0.4)

**What:** Activate `--typed-abi` as default. Functions emit typed LLVM params
(`i32`, `ptr`, `float`) instead of universal `i64`.

**Impact:** Fixes P-LIVE-016 (5+ arg calls), P-LIVE-034 (method arg drops),
P-LIVE-030 (string tracking).

**Risk:** Seed refresh required — velac1 must compile the new seed correctly.

### P2.2 — Typed Struct Layout (P0.1–P0.2)

**What:** Struct fields use LLVM struct types with GEP instead of `i64` offset
arithmetic. Cross-module struct access uses typed getters.

**Impact:** Fixes P-LIVE-013 (field access), P-LIVE-022 (nested structs),
P-LIVE-025 (cross-module structs). Unquarantines t442.

**Risk:** Binary layout changes — every test must be re-verified.

### P2.3 — Typed Enum Representation (P0.3)

**What:** Enums use LLVM tagged unions (`{ i8, [max_variant x i8] }`) instead
of shift/or encoding in `i64`.

**Impact:** Fixes P-LIVE-028 (large enum corruption), P-LIVE-029 (enum payloads).
Already partially done (c23612e for nested enums).

### P2.4 — Seed Refresh & Verification

**What:** Full seed sync (src/ → seed/) with typed ABI. Rebuild bootstrap chain.
Triple-build verification: velac2-A → velac2-B → velac2-C, B == C.

**Gate:** All 280 tests pass. Docker cross-platform verification.

---

## Phase 3: Production Features (After Typed ABI)

These features have scaffolding/data structures but aren't wired into the
production pipeline because they need typed ABI for correct struct passing.

### P3.1 — FFI User Syntax (S2.25)

**Goal:** Users can write `foreign "C" { fn malloc(size: usize) ptr }` and call
C functions with full safety enforcement.

**Current state:**
- ✅ Trust tier checker (4 levels: Safe, Internal, Syscall, FFI)
- ✅ FFI core types (calling conventions, arena policies, boundary checks)
- ✅ FFI safety enforcement (8 violation kinds, foreign block tracking)
- ✅ Capability checker (per-module declarations, audit trail)
- ✅ C header binding generator (`vela bind --c`)
- ❌ Parser: no `foreign` block syntax
- ❌ Codegen: no user-level FFI call emission (only compiler's own LLVM calls)

**Work:** Wire parser → checker → codegen for `foreign` blocks. The enforcement
infrastructure is 100% ready.

### P3.2 — Async/Concurrency Activation (S2.24)

**Goal:** `async fn`, `await`, `taskgroup`, channels, `select` work end-to-end.

**Current state:**
- ✅ Executor (OS/bare-metal/WASM variants)
- ✅ State machine coroutine transform
- ✅ Typed channels with backpressure
- ✅ Taskgroup structured concurrency
- ✅ Scoped threads, Mutex, RwLock, Condvar, Barrier
- ❌ Parser: `async fn` not wired
- ❌ HIR: async lowering to state machines
- ❌ Codegen: coroutine frame allocation

**Depends on:** Typed ABI (state machine frames are structs).

### P3.3 — Networking (S2.23)

**Goal:** `std.net` — TCP listener/stream, UDP socket, DNS resolution.

**Current state:** Stubs in `src/stdlib/net.vl`, `net_tcp.vl`, `net_udp.vl`.

**Depends on:** Async (S2.24) for non-blocking I/O. Can implement blocking
variants first.

### P3.4 — Security Runtime Activation (S2.25–S2.26)

**Goal:** Seccomp filters, process-isolated FFI, capability enforcement all
work at runtime, not just as compile-time diagnostics.

**Current state:**
- ✅ Seccomp BPF generation (Linux x86-64, ARM64, RISC-V)
- ✅ Process FFI worker pools with crash recovery
- ✅ IPC transports (shared memory, pipes)
- ❌ Not wired to runtime — currently diagnostic-only via `--mir`

**Depends on:** Typed ABI (worker pool uses structs for config/state).

---

## Phase 4: Tooling & Platform Polish

### P4.1 — SVD Integration (DEC-048)

**Goal:** `vela bind --svd STM32F407.svd` generates typed peripheral modules.

**Current state:**
- ✅ MMIO types (BitfieldDef, RegisterDef, PeripheralDef) in `types/mmio.vl`
- ✅ Access mode validation (read-only, write-only, read-write)
- ✅ Bitfield validation (overlap, range, width checks)
- ❌ SVD XML parser
- ❌ `.velachip` binary cache format
- ❌ Code generation (SVD → Vela peripheral struct)
- ❌ Patch system for vendor SVD corrections

**Work:**
1. XML parser (minimal recursive descent — SVD is well-structured)
2. Peripheral struct generator (register → method, bitfield → accessor)
3. Special pattern recognition (w1c, alternate registers, derivedFrom)
4. Enum generation from SVD enumeratedValues
5. Vector table integration (IRQ → slot mapping from DEC-047)
6. `vela chip import` command + cache format

**No blockers** — can be done in parallel with Phase 2/3.

### P4.2 — Module System Completion

| Task | Status | Blocker |
|------|--------|---------|
| `vela mod init` | ✅ Done | — |
| `vela mod add` | ✅ Done | — |
| `vela mod resolve` (MVS) | ✅ Done | — |
| `vela mod tidy` | ❌ Blocked | Needs import analysis |
| `vela mod vendor` | ❌ Blocked | Needs HTTP client (→ S2.23 networking) |

### P4.3 — Additional Stdlib

| Module | Priority | Depends On |
|--------|----------|------------|
| `std.encoding.base64` | Medium | Nothing |
| `std.encoding.hex` | Medium | Nothing |
| `std.encoding.toml` (full) | Medium | JSON types for shared value model |
| `std.encoding.protobuf` | Low | Complex; deferred (DEC-044) |
| `std.time` (full) | Medium | OS syscalls |
| `std.os.signal` | Medium | Platform FFI |
| `std.regex` | Low | Can defer |

### P4.4 — Build System Integration

| Feature | DEC | Priority | Notes |
|---------|-----|----------|-------|
| Bazel rules | DEC-058 | Medium | Stage 3 — Bazel manages builds today |
| Gazelle plugin | DEC-059 | Low | Auto-generate BUILD files |
| RBE support | DEC-063 | Medium | Remote Build Execution via Bazel |
| Kconfig | DEC-062 | Low | Kernel-style feature configuration |

### P4.5 — Dialog-like Configuration

**Goal:** `vela mod config` for interactive feature selection (like `make menuconfig`).

**Approach:** Text-only mode first (no ncurses dependency). Parse/display
Kconfig-style files, present choices via stdin/stdout. Optionally support
ncurses via FFI for TUI mode (after P3.1 FFI user syntax).

---

## Phase 5: Stage 3 Deferred Features

These are explicitly deferred per `STAGE3_DEFERRED.md`. They require the
stage2 compiler to be fully production-ready before starting.

| Group | DECs | Description |
|-------|------|-------------|
| GPU/Accelerators | DEC-098–104 | `gpu fn`, device memory, barriers |
| JavaScript Backend | DEC-105–109 | Transpilation, WASM bridge |
| Safety-Critical | DEC-077–088 | `no_panic`, SIL/ASIL/DAL, WCET |
| Firmware/UEFI | DEC-089–093 | Measured boot, UEFI, RIM/DICE |
| Advanced Build | DEC-058–063 | Bazel, Gazelle, VelaOS, layers |
| Advanced Compiler | DEC-053–054 | Custom LLVM passes, PGO |
| Android | DEC-056 | JVM interop via WASM bridge |
| C++/Rust FFI | DEC-131 (partial) | Multi-language binding (C done) |
| Platform Sandboxes | — | OpenBSD pledge/unveil, macOS sandbox |

---

## Recommended Execution Order

```
Phase 1 (parallel, no blockers)
├── P1.1 JSON ─────────────────────┐
├── P1.2 Crypto ───────────────────┤
└── P1.3 Lexer/parser fixes ───────┤
                                    │
Phase 2 (sequential, critical path) │
├── P2.1 Typed function sigs ──────┤
├── P2.2 Typed struct layout ──────┤  ← can overlap with P1
├── P2.3 Typed enum repr ─────────┤
└── P2.4 Seed refresh + verify ───┘
                                    │
Phase 3 (after typed ABI)           │
├── P3.1 FFI user syntax ──────────┤
├── P3.2 Async activation ─────────┤  ← P3.1 and P3.2 can be parallel
├── P3.3 Networking ────────────────┤  ← after P3.2
└── P3.4 Security runtime ─────────┘
                                    │
Phase 4 (parallel with Phase 3)     │
├── P4.1 SVD integration ──────────┤  ← no blockers
├── P4.2 Module completion ─────────┤  ← after P3.3 (vendor needs HTTP)
├── P4.3 Additional stdlib ─────────┤  ← no blockers
├── P4.4 Build system ──────────────┤  ← no blockers
└── P4.5 Config dialog ────────────┘
                                    │
Phase 5 (Stage 3 features)          │
└── GPU, JS, safety-critical, etc. ─┘
```

### Parallelism Opportunities

- **P1 + P2** fully overlap — JSON/crypto need no ABI changes
- **P3.1 + P3.2** can run in parallel (different subsystems)
- **P4.1 (SVD)** can run anytime — no dependency on ABI or async
- **P4.3 (base64, hex, time)** can run anytime

### Critical Path

```
P2.1 → P2.2 → P2.3 → P2.4 → P3.1 → P3.4
                              └───→ P3.2 → P3.3
```

The typed ABI activation (P2) is the single longest pole. Everything else
can be parallelized around it.

---

## Platform Support Matrix

| Platform | Compilation | Runtime | Stdlib Tier | Notes |
|----------|-------------|---------|-------------|-------|
| Linux x86-64 | ✅ | ✅ Full | 2 (full) | Primary target |
| Linux ARM64 | ✅ | ✅ Full | 2 (full) | Docker verified |
| macOS ARM64 | ✅ | ✅ Full | 2 (full) | Development host |
| macOS x86-64 | ✅ | ✅ Full | 2 (full) | Via Rosetta |
| WASM32 | ✅ | ⚠️ Limited | 1 (no OS) | No filesystem, no threads |
| RISC-V 64 | ✅ | ⚠️ Bare-metal | 0 (core only) | No OS runtime yet |
| RISC-V 32 | ✅ | ⚠️ Bare-metal | 0 (core only) | Embedded targets |
| AVR 8-bit | ✅ | ⚠️ Bare-metal | 0 (core only) | Arduino-class MCUs |
| ARM Cortex-M | ✅ | ⚠️ Bare-metal | 0 (core only) | MPU/TrustZone support designed |

**Stdlib Tiers:**
- **Tier 0 (core):** Types, math, bitwise — no OS, no allocator
- **Tier 1 (embedded):** Arena allocator, basic I/O, no threads
- **Tier 2 (full):** Threads, filesystem, networking, full stdlib

---

## Test Strategy

| Phase | New Tests | Focus |
|-------|-----------|-------|
| P1.1 JSON | ~10 tests | Parse/emit roundtrip, edge cases, errors |
| P1.2 Crypto | ~8 tests | NIST/RFC test vectors, entropy |
| P2.x ABI | Re-verify all 280 | Regression — nothing should break |
| P3.1 FFI | ~6 tests | foreign block parsing, trust enforcement |
| P3.2 Async | ~10 tests | Coroutine state machine, channel, select |
| P3.3 Net | ~4 tests | TCP echo, UDP, DNS |
| P4.1 SVD | ~8 tests | Parse, generate, validate peripherals |

**Total estimated new tests:** ~46
**Running total after all phases:** ~326 tests

---

## Known Risks

| Risk | Mitigation |
|------|------------|
| Typed ABI seed refresh crashes | Incremental activation; typed-abi flag exists for gradual rollout |
| Async state machine codegen complexity | Scaffolding exists; lower to LLVM coroutines if needed |
| SVD parser XML complexity | SVD is well-structured; minimal parser sufficient |
| Networking platform differences | Abstract behind `std.net` trait; platform-specific impls |
| i64 ABI quarantined tests accumulate | Track in TECH_DEBT.md; resolve all in P2.4 |
