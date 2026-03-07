# Stage 3 — Deferred Features and Extension Points

Stage3 is **not a separate codebase** — it extends the stage2 compiler by adding
new modules, backends, and analysis passes. Stage2 provides clean extension points
for every deferred feature.

---

## 1. Deferred Feature Groups

### Group A: GPU and Accelerator Programming (DEC-098–104)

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

### Group B: JavaScript Transpilation (DEC-105–109)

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

### Group C: Safety-Critical Profiles (DEC-077–088)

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

**Stage2 extension points:**
- `checker/effects.vl` — effect system is extensible; `no_panic` adds a new effect
- `checker/checker.vl` — profile enforcement hooks in type checking
- `analysis/` directory — new analysis passes plug into MIR pipeline
- `tools/` directory — new tool commands extend `vela` binary

**Stage2 prerequisites:**
- MIR (M3) — analysis passes operate on MIR
- Effect system (M1) — `no_panic` is an effect
- Bare-metal runtime (M7) — safety-critical targets are embedded
- Inline test blocks (M1) — contract checking uses test infrastructure

### Group D: Firmware and UEFI (DEC-089–093)

| DEC | Feature | Extension Point |
|-----|---------|----------------|
| DEC-089 | Measured boot (PCR calculation) | `tools/measured_boot.vl` |
| DEC-090 | UEFI security (TrustZone) | `platform/uefi/` — new platform |
| DEC-091 | Cross-domain code loading | `runtime/cross_domain.vl` |
| DEC-092 | RIM & DICE integration | `tools/rim_dice.vl` |
| DEC-093 | Boot phase typestate | `checker/boot_typestate.vl` |

**Stage2 extension points:**
- `platform/` directory — new platform-specific modules
- `checker/` — typestate checking extends the type system
- `tools/` — boot tooling extends the `vela` command

**Stage2 prerequisites:**
- Cross-compilation (M7) — firmware targets
- Inline assembly (M7) — boot code requires assembly
- Trust tiers (M6) — TrustZone integration uses trust boundaries

### Group E: Android Platform (DEC-056)

| DEC | Feature | Extension Point |
|-----|---------|----------------|
| DEC-056 | JVM interop via WASM bridge | `platform/android/` |

**Stage2 extension points:**
- WASM codegen (M7) — JVM calls Vela via WASM
- FFI (M6) — JNI bindings

### Group F: Advanced Build System (DEC-058–063)

| DEC | Feature | Extension Point |
|-----|---------|----------------|
| DEC-058 | Bazel integration | `tools/bazel/` — Bazel rules |
| DEC-059 | Gazelle plugin | `tools/gazelle/` — Go plugin |
| DEC-060 | VelaOS package model | `tools/pkg/` — package manager |
| DEC-061 | Layer architecture | `tools/pkg/layers.vl` |
| DEC-062 | Kconfig distribution | `tools/kconfig/` |
| DEC-063 | End-to-end pipeline | Extends M8 pipeline |

### Group G: Advanced Compiler Features (DEC-053–054)

| DEC | Feature | Extension Point |
|-----|---------|----------------|
| DEC-053 | Custom LLVM passes (plugins) | `optimize/plugin.vl` |
| DEC-054 | Profiling & PGO | `tools/profile/` |

---

## 2. Extension Architecture

### How Stage3 Adds Features Without Restructuring

Stage2 is designed with explicit extension points:

#### Backend Extensions

```vela
// codegen/backend.vl (stage2)
pub trait Backend {
    fn emit_module(self: &mut Self, mir: &MirModule) -> Result<(), CodegenError>
    fn emit_function(self: &mut Self, func: &MirFunction) -> Result<(), CodegenError>
    fn finalize(self: &mut Self) -> Result<&[u8], CodegenError>
}

// Stage2 provides:
// - TextIRBackend (text .ll emission)
// - LLVMApiBackend (in-memory LLVM IR)

// Stage3 adds:
// - GPUBackend (CUDA PTX / ROCm GCN / Metal / SPIR-V)
// - JSBackend (JavaScript source emission)
```

#### Analysis Pass Extensions

```vela
// analysis/pass.vl (stage2)
pub trait AnalysisPass {
    fn name(self: &Self) -> string
    fn run(self: &mut Self, mir: &MirModule) -> Result<(), DiagnosticBag>
}

// Stage2 provides:
// - EscapeAnalysis, BorrowAnalysis, LifetimeAnalysis, DeadCodeElimination

// Stage3 adds:
// - WCETAnalysis (DEC-083)
// - TerminationAnalysis (DEC-081)
// - TaintAnalysis (OQ-003)
// - ContractVerification (DEC-080)
```

#### Effect Extensions

```vela
// checker/effects.vl (stage2)
pub enum Effect {
    Io
    Alloc
    Async
    Blocking
    // Stage3 adds:
    // Gpu       (DEC-098)
    // NoPanic   (DEC-077)
    // Safety(SafetyLevel)  (DEC-078)
}
```

The effect enum is extended at compile time. Stage3 features that add
new effects require recompiling the compiler — but this is expected since
stage3 IS the same codebase.

#### Tool Extensions

```vela
// main.vl (stage2)
fn dispatch_command(args: &Args) -> Result<(), Error> {
    match args.command {
        "build" => cmd_build(args)
        "test"  => cmd_test(args)
        "fmt"   => cmd_fmt(args)
        // ...
        // Stage3 adds:
        // "measured-boot" => cmd_measured_boot(args)
        // "traceability"  => cmd_traceability(args)
        // "profile"       => cmd_profile(args)
    }
}
```

---

## 3. Stage3 Prioritization

Within stage3, features should be implemented in this order:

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

## 4. Code Reuse Guarantee

Stage3 reuses stage2 code **directly**. No feature in stage3 requires:
- Restructuring the directory layout
- Changing the compilation pipeline order
- Modifying existing trait definitions (only extending enums or adding impls)
- Rewriting the frontend (lexer, parser, checker)

Stage3 features are **additive** — new files, new trait implementations,
new enum variants, new tool commands. The stage2 architecture guarantees this
by using traits and enums as extension points rather than concrete types.

---

## 5. Open Questions for Stage3

From `docs/DEC/OPEN_QUESTIONS.md`:

| OQ | Question | Affects |
|----|----------|---------|
| OQ-001 | DMA descriptor ownership model | Group D (firmware) |
| OQ-002 | Stable MIR interface for plugin passes | Group G (plugins) |
| OQ-003 | IFDS taint analysis performance | Group C (safety) |
| OQ-004 | Full closure capture model for GPU | Group A (GPU) |
| OQ-005 | Async sub-questions (GPU, cancellation) | Group A + C |

These should be resolved via prototype implementation early in stage3,
not via further design documents.
