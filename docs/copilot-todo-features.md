# Copilot Todo — Production Feature Wiring

> Source: `docs/stage2/ROADMAP.md` §7
> Last reviewed: 2026-07-01 (reconciled against codebase)
> Status: Infrastructure 100% ready; Stage 2.1 prerequisite DONE; user-facing syntax/codegen not wired.

These features have scaffolding (checker, runtime, types) but are **not wired
to production codepaths**. They are diagnostic-only via `--mir` or `--check`.

✅ **Prerequisite MET:** Stage 2.1 Phase 4 is complete (tag `stage2.1`,
2026-04-17). `bridge/` is off the default path, docs swept. All wiring work
below is **unblocked**.

---

## S2.25 — FFI User Syntax

**Infrastructure ready:**
- ✅ Trust tier checker (DEC-025)
- ✅ Safety enforcement (DEC-037)
- ✅ Capability checker (DEC-040)
- ✅ C binding generator (DEC-037)

**Missing (to implement):**
- ⬜ Parser: `foreign` block syntax
- ⬜ Codegen: user-level FFI call emission

**Related tasks (from ROADMAP §2):**
| Task ID | Description | Status |
|---------|-------------|--------|
| `s225-ffi-c` | C FFI binding generator (DEC-036) | ⬜ Not started |
| `s225-hardening` | Binary hardening defaults (DEC-040) | ⬜ Not started |

---

## S2.24 — Async/Concurrency Activation

**Infrastructure ready:**
- ✅ Executor, state machine transform
- ✅ Channels, taskgroup
- ✅ Threads, sync primitives (Mutex, RwLock, Condvar, Once, Barrier)
- ✅ TLS + arena integration
- ✅ Bare-metal async runtime
- ✅ Stack unwinding (unwind/abort/halt strategies)
- ✅ Async lowering (HIR + AST synthesis + codegen) — `t659`–`t670`

**Missing (to implement):**
- ⬜ Parser: `async fn` not wired to user syntax
- ⬜ HIR/codegen: async lowering to state machines (deferred stage2.1 fn-pointer work + H-S2-003 runtime gaps documented)

**Deferred follow-ups (documented in async-tests task):**
- Stage 2.1 fn-pointer work
- H-S2-003 runtime gaps

---

## S2.25–S2.26 — Security Runtime Activation

**Infrastructure ready:**
- ✅ Seccomp BPF filter (`runtime/security/bpf_filter.vl`)
- ✅ Process FFI pools (`runtime/security/process_ffi.vl`)
- ✅ IPC transports

**Missing (to implement):**
- ⬜ Not wired to runtime — diagnostic-only via `--mir`

**Note:** Two of the security runtime files have latent inline-test failures
(see `copilot-todo-techdebt.md` §6 TD-INLINE-01):
- `runtime/security/bpf_filter.vl` — Segfault on test 1
- `runtime/security/process_ffi.vl` — Segfault on test 2

These must be fixed before wiring.

---

## SVD Integration (DEC-048)

**Infrastructure ready:**
- ✅ MMIO types
- ✅ Access mode validation
- ✅ Bitfield checks

**Missing (to implement):**
- ⬜ SVD XML parser
- ⬜ Code generation from SVD files
- ⬜ `.velachip` cache

---

## Execution Priority (from ROADMAP §10)

```
NOW (no blockers, high value)
├── Promote crypto algorithms into importable std.crypto (see copilot-todo-stdlib.md)
├── Fix TD-INLINE-01 latent segfaults (4 files — see copilot-todo-techdebt.md §6)
├── Wire FFI user syntax (foreign blocks) ── infrastructure 100% ready, prereq MET
├── Wire async user syntax (async fn) ── infrastructure 100% ready, prereq MET
├── Wire security runtime ── infrastructure ready; 2 files blocked by TD-INLINE-01
│
NEXT (cleanup / debt)
├── Split codegen.vl (p3)
├── Audit/rewrite runtime .ll files (p4)
├── Investigate t201_version / t386_net_basic
│
PARALLEL (anytime)
├── std.regex (missing)
├── SVD integration (DEC-048)
├── Dependency mgmt: MVS, vendor, tidy
├── TD-AVR-06 cross-linker integration (LOW)
├── m8-bzl-ci GitHub Actions (deferred)
│
STAGE 3
└── GPU, JS, safety-critical, firmware/UEFI, etc. (~38 DECs — see copilot-todo-stage3.md)
```

### Critical Path

```
Crypto promotion + Feature wiring (FFI/Async/Security) → codegen.vl split (p3) → Stage 3
```
