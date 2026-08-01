# Vela Compiler — Unified Roadmap

> Single source of truth for all remaining work: tech debt, live pitfalls,
> cross-compilation, ABI migration, stdlib, and deferred features.
>
> **Updated:** 2026-07-21 (seedless bootstrap — frozen seed removed)
> **For current status, see [`STATUS.md`](STATUS.md)** — this roadmap's
> §3 "Stage 2.1: Frozen Seed Bootstrap" phase table is stale; the frozen
> seed has been superseded by the seedless bootstrap (`SEEDLESS_BOOTSTRAP_PLAN.md`).

**Updated:** 2026-07-21
**Current state:** 154 source files, ~67K LOC, 223/231 `stage2_all` tests passing,
self-hosted, triple-build fixed-point verified, seedless bootstrap (no frozen seed),
all milestones M0–M10 complete.

---

## Status at a Glance

| Area | Done | Remaining | Blocked By |
|------|------|-----------|------------|
| Milestones M0–M10 | ✅ 11/11 | — | — |
| TASKS.md tasks | 415/433 | 18 deferred | See §2 below |
| DECs implemented | 16 ACCEPTED, 116 PROPOSED | 116 deferred to Stage 3 | Design choice |
| Self-hosting | ✅ fixed-point proven | — | — |
| Typed ABI | ✅ active + bidirectional | ty_i64 migration waves 3b-5/6 | File splits done |
| Live pitfalls | 25 resolved, 9 by-design | 3 LOW + 5 unconfirmed | See §4 |
| AVR cross-compilation | 6/7 done | TD-AVR-06 (linker) | LOW priority |
| Stage 2.1 (seed swap) | ✅ Phase 3 done (compiler_ll uses frozen) | Phase 4 cleanup | — |
| Tech debt | Phases A–C done | Phase D partial + 4 blocked | velac1 limitations |
| Tests | 368/370 passing | t201_version, t386_net_basic | Pre-existing |

---

## §1 — Immediate: ty_i64 ABI Migration (Waves 3b-5, 3b-6)

File splits completed (commit 22d1002). These are unblocked and ready:

| Wave | Files | ABI Sites | Status |
|------|-------|-----------|--------|
| 3b-5 | expr_calls.vl, expr_match.vl, expr_error.vl, expr_intrinsics.vl | ~90 | **READY** |
| 3b-6 | codegen.vl, test_gen.vl | ~26 | **READY** |

**What:** Replace hardcoded `ctx.ty_i64` with `codegen_target_ty_size(ctx)`
for pointer-width-aware codegen (AVR 16-bit, ARM32 32-bit, host 64-bit).

**Why:** Completes the target-width migration started in waves 3b-1 through 3b-4.

---

## §2 — Deferred Tasks (from TASKS.md)

### Stdlib (not yet started)

| Task ID | Description | Model |
|---------|-------------|-------|
| s221-json-emit | JSON emitter (compact + pretty) | — |
| s221-json-serde | Struct ↔ JSON (needs generics) | — |
| s221-json-simd | SIMD JSON backend (NEON/AVX2) | — |
| s221-verify | Full roundtrip verification | — |
| s222-sha256 | SHA-256 (FIPS 180-4) | opus |
| s222-hmac | HMAC-SHA-256 (RFC 2104) | opus |
| s222-random | CSPRNG (getrandom/arc4random) | opus |
| s222-test-crypto | Tests: NIST vectors | opus |
| s222-verify | Passes NIST test vectors | — |
| s222-tag | Tagged stage2-s222 | — |
| s223-tcp | TCP listener + connection | gpt-5.4 |
| s223-udp | UDP socket | gpt-5.4 |
| s223-test-net | Tests: echo server | gpt-5.4 |
| s223-verify | TCP echo test passes | — |
| s223-tag | Tagged stage2-s223 | — |
| s225-ffi-c | C FFI binding generator (DEC-036) | — |
| s225-hardening | Binary hardening defaults (DEC-040) | — |

### Infrastructure

| Task ID | Description | Status |
|---------|-------------|--------|
| m8-bzl-ci | GitHub Actions CI workflow | Deferred (not blocking) |

---

## §3 — Stage 2.1: Frozen Seed Bootstrap

**Goal:** Replace velac1→velac2_seed with velac2_frozen as default build path.
Eliminates 18+ velac1 workarounds from the default path.

| Phase | Description | Status |
|-------|-------------|--------|
| P1 — Freeze | Snapshot velac2_self .ll → seed/ | ✅ Done (177 files) |
| P2 — Build target | velac2_frozen vela_ll_binary target | ✅ Done |
| P3 — Swap | Replace compiler_ll with velac2_frozen | ✅ Done (e3b9020) |
| P4 — Cleanup | Tag bridge/ as manual, update docs | 🟡 In progress |

**P3 resolution:** The 9 ptr-ABI secondary-path bugs were fixed via the
p30-hir and p30-catB task series. compiler_ll now uses velac2_frozen;
stdlib_ll_raw followed in 58a6db0. All velac1 tech debt (p3, p4, s6)
is now unblocked on the default path.

---

## §4 — Live Pitfalls (pitfalls-live.md)

### Open (3 LOW severity — workarounds exist)

| ID | Issue | Workaround |
|----|-------|------------|
| P-LIVE-003 | Trailing comma parse error | Omit trailing commas |
| P-LIVE-004 | Missing comma confusing error | Check commas carefully |
| P-LIVE-045 | guess_receiver_type ambiguity | Explicit type annotations |

### Unconfirmed (5 — may resolve with typed ABI or stage 2.1)

| ID | Issue | Notes |
|----|-------|-------|
| P-LIVE-006 | List.clone() missing | Not implemented |
| P-LIVE-014 | Cannot construct C arrays | No test coverage |
| P-LIVE-026 | Nested generics parse error | No test coverage |
| P-LIVE-034 | open() mode_t corrupted | No filesystem test |
| P-LIVE-035 | String literal read-only memory | No mutability test |

### Resolved: 25 issues — Verified with passing tests
### By Design: 9 issues — Not bugs, documented limitations

---

## §5 — Tech Debt (TECH_DEBT.md)

### Active Tech Debt

| ID | Description | Priority | Status |
|----|-------------|----------|--------|
| codegen.vl 1056 LOC | CodegenCtx struct atomic in Subset 0 | LOW | Accepted DEC-126 exception |
| td-avr-06 | Cross-linker integration (velac2 --link) | LOW | Not started |

### Blocked by velac1 (resolve at Stage 2.1)

| ID | Description | Resolves When |
|----|-------------|---------------|
| p3 | Split codegen.vl further | velac2 self-host (struct methods across files) |
| p4 | Audit/rewrite runtime .ll files | velac2 self-host (binary layout stability) |
| p0c/p0e | Stage1 .ll → .vl conversion | velac2 self-host (no more velac1 dependency) |
| s6 | Compile string/io .vl with --runtime-abi | velac2 self-host |

### Completed Tech Debt Phases

- ✅ **Phase A** — Typed ABI infrastructure + activation
- ✅ **Phase B** — Pipeline (HIR/MIR/checker integration)
- ✅ **Phase C** — Compiler polish
- 🔄 **Phase D** — Enhancements (JSON parse ✅, emit/serde/simd deferred; crypto stubs)

---

## §6 — AVR Cross-Compilation (AVR_CROSS_COMPILATION.md)

| ID | Description | Priority | Status |
|----|-------------|----------|--------|
| TD-AVR-01 | Pointer-width-aware codegen | HIGH | ✅ Done |
| TD-AVR-02 | Harvard architecture address spaces | HIGH | ✅ Done |
| TD-AVR-03 | Compact string representation | MEDIUM | ✅ Done |
| TD-AVR-04 | Bare-metal entry point (crt0) | MEDIUM | ✅ Done |
| TD-AVR-05 | Platform-conditional runtime | MEDIUM | ✅ Done |
| TD-AVR-06 | Cross-linker integration | LOW | ⏳ Not started |
| TD-AVR-07 | Integer width semantics (bidirectional) | MEDIUM | ✅ Done |

---

## §7 — Production Features (After Stage 2.1)

These have scaffolding but aren't wired to production codepaths.

### FFI User Syntax (S2.25)

- ✅ Trust tier checker, safety enforcement, capability checker, C binding generator
- ❌ Parser: no `foreign` block syntax
- ❌ Codegen: no user-level FFI call emission

### Async/Concurrency Activation (S2.24)

- ✅ Executor, state machine transform, channels, taskgroup, threads, sync primitives
- ❌ Parser: `async fn` not wired
- ❌ HIR/codegen: async lowering to state machines

### Security Runtime Activation (S2.25–S2.26)

- ✅ Seccomp BPF, process FFI pools, IPC transports
- ❌ Not wired to runtime — diagnostic-only via `--mir`

### SVD Integration (DEC-048)

- ✅ MMIO types, access mode validation, bitfield checks
- ❌ SVD XML parser, code generation, `.velachip` cache

---

## §8 — Additional Stdlib (No blockers — can start anytime)

| Module | Priority | Status |
|--------|----------|--------|
| `std.encoding.json` (parse) | HIGH | ✅ Done (t507) |
| `std.encoding.json` (emit) | MEDIUM | ⏳ Deferred |
| `std.encoding.base64` | MEDIUM | Not started |
| `std.encoding.hex` | MEDIUM | Not started |
| `std.encoding.toml` (full) | MEDIUM | Not started |
| `std.encoding.protobuf` | LOW | Deferred (DEC-044) |
| `std.crypto.sha256` | HIGH | Stubs exist |
| `std.crypto.hmac` | HIGH | Stubs exist |
| `std.crypto.random` | HIGH | Stubs exist |
| `std.net.tcp` | MEDIUM | Stubs exist |
| `std.net.udp` | MEDIUM | Stubs exist |
| `std.time` (full) | MEDIUM | Not started |
| `std.os.signal` | MEDIUM | Not started |
| `std.regex` | LOW | Deferred |

---

## §9 — Stage 3 Deferred Features

Explicitly deferred per `STAGE3_DEFERRED.md`. Require production-ready stage2.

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

## §10 — Execution Priority

```
NOW (no blockers)
├── §1  ty_i64 waves 3b-5, 3b-6 ──────── completes AVR target-width
├── §8  Stdlib: crypto, base64, hex ────── pure algorithmic, no ABI deps
│
NEXT (sequential, critical path)
├── §3  Stage 2.1 P4: cleanup + tag (batches 1-3 landed; tag pending)
│   └── Auto-unblocks: p3, p4, p0c/p0e, s6 tech debt
│
AFTER STAGE 2.1
├── §7  Wire FFI user syntax ──────────── infrastructure 100% ready
├── §7  Wire async/concurrency ────────── infrastructure 100% ready
├── §7  Wire security runtime ─────────── infrastructure 100% ready
├── §6  TD-AVR-06 linker integration ──── low priority
│
PARALLEL (anytime)
├── §8  Additional stdlib ─────────────── no blockers
├── §7  SVD integration ───────────────── no blockers
│
STAGE 3
└── §9  GPU, JS, safety-critical, etc.
```

### Critical Path

```
ty_i64 3b-5/6 → Stage 2.1 P3 (9 bugs) → P4 (swap) → Wire FFI/Async/Security
```

---

## Platform Support Matrix

| Platform | Compilation | Runtime | Stdlib Tier | Notes |
|----------|-------------|---------|-------------|-------|
| Linux x86-64 | ✅ | ✅ Full | 2 (full) | Primary target |
| Linux ARM64 | ✅ | ✅ Full | 2 (full) | Docker verified |
| macOS ARM64 | ✅ | ✅ Full | 2 (full) | Development host |
| macOS x86-64 | ✅ | ✅ Full | 2 (full) | Via Rosetta |
| WASM32 | ✅ | ⚠️ Limited | 1 (no OS) | No filesystem, no threads |
| RISC-V 64 | ✅ | ⚠️ Bare-metal | 0 (core only) | QEMU tested |
| RISC-V 32 | ✅ | ⚠️ Bare-metal | 0 (core only) | Embedded targets |
| AVR 8-bit | ✅ | ⚠️ Bare-metal | 0 (core only) | Arduino-class MCUs, 4 tests |
| ARM Cortex-M | ✅ | ⚠️ Bare-metal | 0 (core only) | QEMU tested, MPU/TrustZone designed |

**Stdlib Tiers:**
- **Tier 0 (core):** Types, math, bitwise — no OS, no allocator
- **Tier 1 (embedded):** Arena allocator, basic I/O, no threads
- **Tier 2 (full):** Threads, filesystem, networking, full stdlib

---

## Cross-References

| Document | What It Tracks |
|----------|---------------|
| `TASKS.md` | Per-task checkbox tracker (415/433 done) |
| `TECH_DEBT.md` | Detailed tech debt with phases A–D |
| `AVR_CROSS_COMPILATION.md` | TD-AVR-01 through TD-AVR-07 |
| `STAGE21_PLAN.md` | Stage 2.1 frozen seed plan (phases 1–4) |
| `STAGE3_DEFERRED.md` | Features deferred beyond stage2 |
| `.agents/stage2/pitfalls-live.md` | Live pitfalls with status |
| `FEATURES.md` | All 132 DECs mapped to milestones |
| `EXECUTION_PLAN.md` | Model assignments and verification gates |
