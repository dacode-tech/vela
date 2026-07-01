# Copilot Todo — Index

> Single entry point for all active todo lists.
> Last reviewed: 2026-07-01 (reconciled against actual codebase + git history)

This index consolidates the open work items tracked across the Vela stage2
docs. Each file below covers one category with status, blockers, and source
references. The underlying source-of-truth documents remain
`docs/stage2/TECH_DEBT.md`, `docs/stage2/ROADMAP.md`, `docs/stage2/TASKS.md`,
and `docs/stage2/STAGE3_DEFERRED.md`.

> ⚠️ **Doc-drift warning:** `ROADMAP.md` §8 and parts of `TECH_DEBT.md` are
> stale relative to the code. JSON emit/serde/SIMD, TCP/UDP, base64/hex/toml/
> time/signal, and the ty_i64 waves are all **done in code** but still marked
> open in those docs. The tables below reflect the **actual codebase state**,
> verified 2026-07-01. See `copilot-todo-NOW.md` for the actionable shortlist.

---

## At-a-Glance Status

| Area | Done | Remaining | Source |
|------|------|-----------|--------|
| Milestones M0–M11 | ✅ 12/12 | — | `TASKS.md` |
| TASKS.md tasks | 418 done `[x]` + 4 deferred `[~]` | 18 open `[ ]` (of 440) | `TASKS.md` |
| DECs (design status) | 16 ACCEPTED | 117 PROPOSED (133 total) | `docs/DEC/INDEX.md` |
| DECs (implementation) | ~31 with code+tests (8 partial) | ~64 Stage-2-planned + ~38 Stage-3-deferred | `DEC_ROADMAP.md` |
| Self-hosting | ✅ fixed-point proven (M11) | — | — |
| Typed ABI (ty_i64) | ✅ waves 3b-1..3b-6 complete | 4 legit type-arg sites in `expr_calls.vl` | `copilot-todo-techdebt.md` §1 |
| Stage 2.1 | ✅ Phase 4 done, tag `stage2.1` (2026-04-17) | — | `copilot-todo-techdebt.md` §2 |
| Live pitfalls | 25 resolved, 9 by-design | 3 LOW + 5 unconfirmed | `copilot-todo-pitfalls.md` |
| AVR cross-compilation | 6/7 done | TD-AVR-06 (linker) | `copilot-todo-techdebt.md` §8 |
| Tech debt | Phases A–C done, Phase D partial | codegen.vl split (p3), runtime .ll audit (p4), ZExt, TD-INLINE-01, AVR linker, CI | `copilot-todo-techdebt.md` |
| Stdlib (JSON) | ✅ types/parse/emit/serde/simd all done | naive-parser limits (18-digit int, `\uXXXX`→`?`) | `copilot-todo-stdlib.md` |
| Stdlib (crypto) | ✅ algorithms exist+verified in `tests/velac2/` | promote into importable `src/stdlib/crypto.vl` (still FNV/LCG stub) | `copilot-todo-stdlib.md` |
| Stdlib (net) | ✅ TCP+UDP full | — | `copilot-todo-stdlib.md` |
| Stdlib (other) | ✅ base64/hex/toml/time/signal done | `std.regex` missing | `copilot-todo-stdlib.md` |
| Feature wiring | infrastructure ready | FFI user syntax, async user syntax, security runtime activation, SVD | `copilot-todo-features.md` |
| Tests | 369/370 passing | `t201_version`, `t386_net_basic` | `copilot-todo-techdebt.md` §7 |

---

## Todo Files

| File | Category | Key Items |
|------|----------|-----------|
| [`copilot-todo-NOW.md`](copilot-todo-NOW.md) | **Actionable shortlist** | The genuinely-remaining work, prioritized — start here |
| [`copilot-todo-techdebt.md`](copilot-todo-techdebt.md) | Tech debt & ABI migration | codegen.vl split (p3), runtime .ll audit (p4), ZExt residual, TD-INLINE-01 latent tests, AVR linker, CI, t201/t386 |
| [`copilot-todo-stdlib.md`](copilot-todo-stdlib.md) | Stdlib completion | crypto promotion into `std.crypto`, `std.regex`, JSON naive-parser limits, dep mgmt (MVS/vendor/tidy) |
| [`copilot-todo-pitfalls.md`](copilot-todo-pitfalls.md) | Live pitfalls | 3 open LOW (trailing comma, missing comma, guess_receiver_type), 5 unconfirmed, ZExt residual |
| [`copilot-todo-features.md`](copilot-todo-features.md) | Production feature wiring | FFI user syntax, async user syntax, security runtime activation, SVD integration |
| [`copilot-todo-stage3.md`](copilot-todo-stage3.md) | Stage 3 deferred features | GPU (DEC-098–104), JS (DEC-105–109), safety-critical (DEC-077–088), firmware/UEFI (DEC-089–093), Android, advanced build, advanced compiler |

---

## Execution Priority

```
NOW (no blockers, high value)
├── Promote crypto algorithms into importable std.crypto module ── code exists in tests/, just refactor
├── Fix TD-INLINE-01 latent segfaults (4 files: bpf_filter, process_ffi, kconfig, rbe)
├── Wire FFI user syntax (foreign blocks) ── infrastructure 100% ready
├── Wire async user syntax (async fn) ── infrastructure 100% ready
├── Wire security runtime ── infrastructure 100% ready (blocked by TD-INLINE-01 for 2 files)
│
NEXT (cleanup / debt)
├── Split codegen.vl (p3) ── 1056 LOC, exceeds 800 LOC DEC-126 limit
├── Audit/rewrite runtime .ll files (p4)
├── ZExt residual: 4 call_with_actual_fn_type callers in expr_calls.vl
├── Investigate t201_version (written for old velac1 i64 ABI)
├── Investigate t386_net_basic (loopback network timeout in sandbox)
│
PARALLEL (anytime)
├── std.regex (missing)
├── SVD integration (DEC-048)
├── Dependency mgmt: MVS, vendor, tidy
├── TD-AVR-06 cross-linker integration (LOW)
├── m8-bzl-ci GitHub Actions (deferred)
│
DOCS (housekeeping)
├── Reconcile ROADMAP.md §8 with actual stdlib state (JSON/net no longer stubs)
├── Update TECH_DEBT.md stdlib section to match code
├── Refresh SOURCE_TREE.md (stale since 2026-03-07)
├── Fix DEC/INDEX.md header count (says 126, actually 133)
│
STAGE 3
└── GPU, JS, safety-critical, firmware/UEFI, etc. (~38 DECs)
```

### Critical Path

```
Crypto promotion + Feature wiring (FFI/Async/Security) → codegen.vl split (p3) → Stage 3
```

---

## Source Documents

| Document | What It Tracks | Drift? |
|----------|----------------|--------|
| `docs/stage2/TASKS.md` | Per-task checkbox tracker (418/440 done) | Summary table stale (says 374) |
| `docs/stage2/TECH_DEBT.md` | Detailed tech debt with phases A–D | §std.net marked done ✓; some rows stale |
| `docs/stage2/ROADMAP.md` | Unified roadmap (single source of truth) | **§8 stale**: JSON emit/net marked stubs — actually done |
| `docs/stage2/AVR_CROSS_COMPILATION.md` | TD-AVR-01 through TD-AVR-07 | Accurate |
| `docs/stage2/STAGE21_PLAN.md` | Stage 2.1 frozen seed plan (phases 1–4) | Header says "P4 IN PROGRESS" but all P4 boxes checked — stale narrative |
| `docs/stage2/STAGE3_DEFERRED.md` | Features deferred beyond stage2 (~38 DECs) | Accurate |
| `docs/stage2/FEATURES.md` | All 133 DECs mapped to milestones | Accurate |
| `docs/stage2/EXECUTION_PLAN.md` | Model assignments and verification gates | Accurate |
| `docs/stage2/DEC_ROADMAP.md` | DEC implementation status | Accurate, current |
| `docs/DEC/INDEX.md` | Master DEC inventory (133 total) | Header says "126" — stale |
| `.agents/stage2/pitfalls-live.md` | Live pitfalls with status | Accurate |

---

## How to Use These Files

1. **Start with `copilot-todo-NOW.md`** — it's the prioritized actionable shortlist.
2. **Read the category file** for status, blockers, and source references.
3. **Check the source document** (linked in each file) for full detail.
4. **Update the file** when a task completes or status changes — keep the
   "Last reviewed" date current.
5. **Update this index** if the at-a-glance status changes.
