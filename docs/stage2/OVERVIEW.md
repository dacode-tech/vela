# Stage 2 — Architecture Overview

> **Updated 2026-07-21:** The default build path is now **seedless** —
> `velac2_bootstrap` (built by velac1 via the bridge) compiles `src/`
> directly. The frozen seed (`seed/` directory, `velac2_frozen` target) is
> deleted (commit `d8b5e5f`). For current status, see
> [`STATUS.md`](STATUS.md). The frozen-seed references below are historical.

**Status:** Seedless bootstrap complete (Phase A–E of `SEEDLESS_BOOTSTRAP_PLAN.md`)
**Compiled by (default path):** `velac2_bootstrap` (bridge codegen, velac1-compiled)
**Compiled by (bootstrap_chain test):** velac0 → velac1 → velac2_bootstrap → velac2 → velac2_self
**Self-hosts:** Yes — fixed-point proven; see `SEEDLESS_BOOTSTRAP_PLAN.md`
**Binary name:** `vela` (production compiler; see `bootstrap/stage2/BUILD.bazel`)

> **Note on terminology.** This doc's original "Phase 2.1 / Phase 3" bootstrap
> sequence below is pre-Stage-2.1 design-phase planning. The _currently live_
> "Stage 2.1" is the frozen-seed swap described in `STAGE21_PLAN.md`, which
> replaced `velac1 → velac2_seed` with `velac2_frozen` on the default path.
> The LLVM C API backend migration referenced in §2 is tracked separately
> and is unrelated to the Stage 2.1 seed swap.

---

## 1. Goals

1. **Near-production compiler** — full Vela language support (minus stage3 deferred features)
2. **Direct LLVM library integration** — no intermediate `.ll` files by default; call
   LLVM C API through FFI to build IR in-memory, optimize, and emit machine code
3. **Cross-compilation** — single binary targets 8-bit through 64-bit architectures
4. **Extensible architecture** — clean module boundaries so stage3 adds backends
   (GPU, JS transpilation) and analysis passes (safety-critical profiles) without
   restructuring the codebase
5. **Self-hosting** — stage2 compiles itself; verified via triple-build test
6. **Toolchain completeness** — `vela build`, `vela test`, `vela fmt`, `vela mod`,
   `vela audit`, `vela bind` — not just a compiler but a complete development tool

---

## 2. Bootstrap Sequence

```
Phase 1:   stage1 compiles stage2 (text IR emission, like stage1)
Phase 2:   stage2 self-hosts using text IR emission
Phase 2.1: stage2 recompiles itself with workarounds removed (compat layer swap)
Phase 3:   stage2.1 enables LLVM C API backend (FFI to libLLVM)
Phase 4:   stage2.1 self-hosts via LLVM C API (production mode)
Phase 5:   triple-build verification (A/B binary identity)
```

### Why Phase 2.1?

Stage2 compiled by velac1 inherits 18 workarounds (see WORKAROUNDS.md):
broken string comparison, no index assignment, no module system, etc.
Phase 2.1 uses a **compatibility layer** so stage2 and stage2.1 share
~90% of source files. Only the compat module is swapped between builds.
See BOOTSTRAP_STAGES.md for the full migration plan.

### Why Separate IR Phases?

Stage2 needs FFI (DEC-037) to call `libLLVM`, but FFI is itself a stage2 feature.
We break the chicken-and-egg problem by bootstrapping in two IR emission modes:

| Phase | IR Strategy | Compiler Binary |
|-------|------------|-----------------|
| 1–2 | Text `.ll` emission (inherited from stage1) | `velac-text` |
| 3–4 | In-memory LLVM C API via FFI | `velac` (production) |

The text IR path remains available via `-emit-llvm` flag (like `gcc -S`).
Once the LLVM C API path works, it becomes the default. Text emission
is retained for debugging, inspection, and targets without `libLLVM`.

---

## 3. Compilation Pipeline

```
Source (.vl)
    │
    ▼
┌─────────┐
│  Lexer   │   Token stream
└────┬─────┘
     ▼
┌─────────┐
│  Parser  │   AST (concrete syntax tree)
└────┬─────┘
     ▼
┌──────────┐
│ Resolver │   Name resolution, import resolution
└────┬─────┘
     ▼
┌──────────┐
│ Checker  │   Type checking, trait resolution, generics monomorphization
└────┬─────┘
     ▼
┌─────────┐
│   HIR   │   High-level IR: desugared, fully typed, arena annotations resolved
└────┬─────┘
     ▼
┌─────────┐
│   MIR   │   Mid-level IR: CFG, borrow/arena analysis, escape analysis
└────┬─────┘
     ▼
┌──────────────┐
│   Codegen    │   Two backends:
│              │   (a) Text IR emission (.ll) — bootstrap/debug
│              │   (b) LLVM C API — production
└────┬─────────┘
     ▼
┌──────────────┐
│ LLVM Backend │   Optimization passes → machine code / object files
└────┬─────────┘
     ▼
┌──────────┐
│  Linker  │   Platform linker (ld, lld, wasm-ld)
└────┬─────┘
     ▼
  Native Binary / WASM / Firmware Image
```

### New Phases vs Stage1

| Phase | Stage1 | Stage2 |
|-------|--------|--------|
| Resolver | Inline in checker | Separate pass — supports incremental |
| HIR | Not present | Full desugaring pass |
| MIR | Not present | CFG + analysis (escape, borrow, arena) |
| Codegen | Text IR only | Text IR + LLVM C API |
| Linker | External `clang` | Invoke `lld` via LLVM library when available |

---

## 4. Stage2 vs Stage3 Boundary

### Stage2 Scope (This Document)

- Full Vela language (DEC-001 through DEC-128, excluding deferred)
- All compiler phases: lexer → parser → resolver → checker → HIR → MIR → codegen
- Two codegen backends: text IR + LLVM C API
- Cross-compilation for all LLVM-supported targets (8-bit to 64-bit)
- Runtime profiles: OS, bare-metal, RTOS, WASM
- Allocator tiers: arena, system, static pool, WASM linear memory
- FFI with trust tiers, syscall sandboxing, process isolation
- IPC, channels, structured concurrency, async/await
- Full stdlib (tiers 0–2)
- Toolchain: build, test, fmt, mod, audit, bind
- Incremental compilation, compilation caching
- LSP server (basic: diagnostics, hover, go-to-definition)
- Linter integration (velalint)

### Stage3 Scope (Deferred — see STAGE3_DEFERRED.md)

- GPU kernel compilation (DEC-098–104)
- JavaScript transpilation backend (DEC-105–109)
- Safety-critical profiles and certification (DEC-077–088)
- UEFI/firmware boot support (DEC-089–093)
- Android JVM interop via WASM bridge (DEC-056)
- Advanced LSP features (refactoring, code actions)
- Custom LLVM passes as plugins (DEC-053)
- PGO and advanced profiling (DEC-054)

### Extension Points for Stage3

Stage2 architecture provides these hooks:

```
codegen/
├── backend.vl          # Backend trait — stage3 adds GPUBackend, JSBackend
├── llvm.vl             # LLVM C API backend (stage2)
├── text_ir.vl          # Text IR backend (bootstrap/debug)
└── [gpu.vl]            # stage3: GPU kernel emission
└── [js.vl]             # stage3: JS transpilation

checker/
├── effects.vl          # Effect system — stage3 extends with gpu, safety effects
├── [safety.vl]         # stage3: safety profile enforcement
└── [contracts.vl]      # stage3: contract verification (DEC-080)

analysis/
├── escape.vl           # Escape analysis (stage2)
├── [wcet.vl]           # stage3: worst-case execution time
└── [taint.vl]          # stage3: taint analysis (OQ-003)
```

---

## 5. Language Subset Constraints

Stage2 source code must compile with stage1 (Vela Subset 1). Once stage2
self-hosts, it can use full Vela features in its own source. This creates
two phases of the codebase:

### Phase A: Written in Subset 1 (Stage1-compilable)

Available:
- `const`, `var`, `fn`, `struct`, `enum`, `pub`
- User-defined generics (`<T: Constraint>`)
- Multi-line strings (`"""..."""`)
- `errdefer`
- Non-escaping closures
- Struct embedding, field defaults, spread operator
- Effect annotations (enforcement)
- Operator overloading (via traits)
- Unused result is error
- Inline test blocks
- Wrapped/checked/saturating arithmetic (`+%`, `+?`, `+|`)

Not available until self-hosting:
- Async/await, taskgroup, channels
- Trust tiers (`@trust`)
- Annotation system (`#[...]`)
- Contracts (`requires`, `ensures`)
- FFI (`@extern`) — bootstrapped via text IR intrinsics
- Range types
- Pattern matching guards

### Phase B: Full Vela (After Self-Hosting)

Once stage2 compiles itself, subsequent development uses full Vela.
Phase A source files are gradually migrated to use new features.

---

## 6. Design Constraints

### From Stage1

- Stage1 emits i64-typed IR (not LLVM `ptr`); stage2 must handle this
  during bootstrap but can switch to proper pointer types when self-hosting
- Stage1's stdlib0 must remain compatible — stage2 stdlib extends, not replaces

### From DECs

- **LOC < 500 per source file** (DEC-126, hard limit 800)
- **Shallow directory structure** — `src/phase/file.vl`, max one level deep
- **No undefined behavior** — every operation has defined semantics
- **Explicit costs** — allocation, I/O, mutation visible in signatures
- **No intermediate .ll files** in production mode (LLVM library integration)
- **Deterministic builds** — reproducible by default

### From Target Matrix

- Compiler host: 64-bit only (Linux amd64/arm64, macOS amd64/arm64, Windows amd64)
- Compiler output: 8-bit through 64-bit targets
- Single compiler binary for all targets (like `rustc`, not like GCC's per-target builds)
- Runtime must be tierable — bare minimum for 8-bit, full-featured for 64-bit OS
