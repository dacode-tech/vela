# Copilot Todo — Stage 3 Deferred Features

> Source: `docs/stage2/STAGE3_DEFERRED.md`, `docs/stage2/ROADMAP.md` §9
> Last reviewed: 2026-07-01 (reconciled against codebase)
> Status: ~38 DECs deferred to Stage 3 (not 116 — that figure conflated PROPOSED design status with Stage-3 deferral). All deferred until stage2 is production-ready.

> **Clarification on DEC counts:** `docs/DEC/INDEX.md` lists **133 DECs total**
> (16 ACCEPTED + 117 PROPOSED; the index header saying "126" is stale — DEC-133
> was added). Of the 117 PROPOSED: **~31 are already implemented** in stage2
> code with tests (8 partially), **~64 are Stage-2-planned but not yet
> implemented** (M1–M9 work), and **~38 are genuinely deferred to Stage 3**
> (Groups A–G below). "PROPOSED" is a *design* status, not a deferral marker.

Stage3 is **not a separate codebase** — it extends the stage2 compiler by adding
new modules, backends, and analysis passes. Stage2 provides clean extension
points (traits, enums) for every deferred feature. Stage3 work is **additive**:
new files, new trait implementations, new enum variants, new tool commands.

**Prerequisite:** Production-ready stage2 (all Stage 2.1 cleanup + feature
wiring in `copilot-todo-features.md` complete).

---

## Group A: GPU and Accelerator Programming (DEC-098–104)

| DEC | Feature | Extension Point |
|-----|---------|----------------|
| DEC-098 | `gpu fn` kernel declaration | `codegen/gpu.vl` — new backend |
| DEC-099 | GPU launch queues, device selection | `async/gpu_queue.vl` |
| DEC-100 | Thread/block coordinates | `codegen/gpu_intrinsics.vl` |
| DEC-101 | Memory tiers (global/shared/local) | `mem/gpu_mem.vl` |
| DEC-102 | Synchronization & barriers | `sync/gpu_barrier.vl` |
| DEC-103 | Host-device communication | `async/gpu_signal.vl` |
| DEC-104 | Platform-specific GPU optimization | `codegen/gpu_target.vl` |

**Stage2 extension point:** `codegen/backend.vl` defines the `Backend` trait.
Stage3 adds `GPUBackend` implementing this trait for CUDA/ROCm/Metal/Vulkan.

**Stage2 prerequisites:**
- LLVM C API backend (M4) — GPU backends emit LLVM IR or PTX
- Effect system (M1) — `gpu` effect annotation
- Inline assembly (M7) — for GPU-specific intrinsics

**Open question:** OQ-004 — Full closure capture model for GPU.

---

## Group B: JavaScript Transpilation (DEC-105–109)

| DEC | Feature | Extension Point |
|-----|---------|----------------|
| DEC-105 | JS transpilation architecture | `codegen/js.vl` — new backend |
| DEC-106 | Construct mapping (coroutines → async/await) | `codegen/js_constructs.vl` |
| DEC-107 | Arena semantics in JS | `codegen/js_arena.vl` |
| DEC-108 | FFI bridge via WASM | `codegen/js_wasm_bridge.vl` |
| DEC-109 | Stdlib JS shim layer | `stdlib_js/` — parallel stdlib |

**Stage2 extension point:** `codegen/backend.vl` — `JSBackend` trait implementation.
Unlike LLVM backends, this emits JavaScript source text.

**Stage2 prerequisites:**
- WASM target (M7) — JS↔WASM bridge requires WASM codegen
- Full type system (M1) — JS emitter needs complete type info

---

## Group C: Safety-Critical Profiles (DEC-077–088)

**Priority 1** within stage3 — high market value; extends existing checker.

| DEC | Feature | Extension Point |
|-----|---------|----------------|
| DEC-077 | `no_panic` effect | `checker/effects.vl` — extend effect set |
| DEC-078 | Safety profiles (SIL/ASIL/DAL) | `checker/safety.vl` — new file |
| DEC-079 | Range / constrained types | `types/range.vl` — extend type system |
| DEC-080 | Contracts (requires/ensures) | `checker/contracts.vl` — new file |
| DEC-081 | Bounded loops | `analysis/termination.vl` — new file |
| DEC-082 | Safe-state transitions | `checker/state_machine.vl` — new file |
| DEC-083 | WCET annotations | `analysis/wcet.vl` — new file |
| DEC-084 | Traceability annotations | `tools/traceability.vl` — new tool |
| DEC-085 | Fixed-point arithmetic | `core/fixed.vl` — already planned in stdlib |
| DEC-086 | Deterministic concurrency | `checker/det_concurrency.vl` — new file |
| DEC-087 | `std.safety` certified subset | `stdlib/safety/` — certified stdlib mirror |
| DEC-088 | Watchdog integration | `embedded/watchdog.vl` — already planned |

**Stage2 prerequisites:**
- MIR (M3) — analysis passes operate on MIR
- Effect system (M1) — `no_panic` is an effect
- Bare-metal runtime (M7) — safety-critical targets are embedded
- Inline test blocks (M1) — contract checking uses test infrastructure

**Open question:** OQ-003 — IFDS taint analysis performance.

---

## Group D: Firmware and UEFI (DEC-089–093)

**Priority 2** within stage3 — builds on safety-critical + bare-metal.

| DEC | Feature | Extension Point |
|-----|---------|----------------|
| DEC-089 | Measured boot (PCR calculation) | `tools/measured_boot.vl` |
| DEC-090 | UEFI security (TrustZone) | `platform/uefi/` — new platform |
| DEC-091 | Cross-domain code loading | `runtime/cross_domain.vl` |
| DEC-092 | RIM & DICE integration | `tools/rim_dice.vl` |
| DEC-093 | Boot phase typestate | `checker/boot_typestate.vl` |

**Stage2 prerequisites:**
- Cross-compilation (M7) — firmware targets
- Inline assembly (M7) — boot code requires assembly
- Trust tiers (M6) — TrustZone integration uses trust boundaries

**Open question:** OQ-001 — DMA descriptor ownership model.

---

## Group E: Android Platform (DEC-056)

| DEC | Feature | Extension Point |
|-----|---------|----------------|
| DEC-056 | JVM interop via WASM bridge | `platform/android/` |

**Stage2 extension points:**
- WASM codegen (M7) — JVM calls Vela via WASM
- FFI (M6) — JNI bindings

---

## Group F: Advanced Build System (DEC-058–063)

| DEC | Feature | Extension Point |
|-----|---------|----------------|
| DEC-058 | Bazel integration | `tools/bazel/` — Bazel rules |
| DEC-059 | Gazelle plugin | `tools/gazelle/` — Go plugin |
| DEC-060 | VelaOS package model | `tools/pkg/` — package manager |
| DEC-061 | Layer architecture | `tools/pkg/layers.vl` |
| DEC-062 | Kconfig distribution | `tools/kconfig/` |
| DEC-063 | End-to-end pipeline | Extends M8 pipeline |

---

## Group G: Advanced Compiler Features (DEC-053–054)

| DEC | Feature | Extension Point |
|-----|---------|----------------|
| DEC-053 | Custom LLVM passes (plugins) | `optimize/plugin.vl` |
| DEC-054 | Profiling & PGO | `tools/profile/` |

**Open question:** OQ-002 — Stable MIR interface for plugin passes.

---

## Additional Stage 3 Items (from ROADMAP §9)

| Group | DECs | Description |
|-------|------|-------------|
| C++/Rust FFI | DEC-131 (partial) | Multi-language binding (C done) |
| Platform Sandboxes | — | OpenBSD pledge/unveil, macOS sandbox |

---

## Stage 3 Prioritization

| Priority | Group | Rationale |
|----------|-------|-----------|
| 1 | Safety-Critical (C) | High market value; extends existing checker |
| 2 | Firmware/UEFI (D) | Builds on safety-critical + bare-metal |
| 3 | GPU (A) | New backend; independent of other stage3 work |
| 4 | Advanced Build (F) | Ecosystem maturity |
| 5 | JS Transpilation (B) | New backend; niche use case |
| 6 | Android (E) | Depends on WASM + FFI maturity |
| 7 | Advanced Compiler (G) | Optimization; lowest urgency |

---

## Code Reuse Guarantee

Stage3 reuses stage2 code **directly**. No feature in stage3 requires:
- Restructuring the directory layout
- Changing the compilation pipeline order
- Modifying existing trait definitions (only extending enums or adding impls)
- Rewriting the frontend (lexer, parser, checker)

Stage3 features are **additive** — new files, new trait implementations, new
enum variants, new tool commands. The stage2 architecture guarantees this by
using traits and enums as extension points rather than concrete types.
