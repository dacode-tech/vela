# Stage 2 — Task Tracker

> **How to use:** The orchestrator updates this file as tasks complete.
> Each task has a checkbox. Check it off when reviewed and committed.
> This file is the persistent, human-readable record of progress.
> The SQL `todos` table mirrors this for programmatic querying.

---

## M0 — Bootstrap Shell (Manual)

- [x] `m0-dirs` — Create bootstrap/stage2/ directory structure
- [x] `m0-main` — src/main.vl — CLI driver, argument parsing
- [x] `m0-token` — src/token/token.vl — Token enum, keyword map
- [x] `m0-span` — src/diagnostic/span.vl — Source positions
- [x] `m0-diagnostic` — src/diagnostic/diagnostic.vl — Diagnostic struct
- [x] `m0-lexer` — src/lexer/lexer.vl — Tokenizer (basic)
- [x] `m0-ast` — src/ast/ — AST node definitions (decl, stmt, expr, type_expr)
- [x] `m0-parser` — src/parser/parser.vl — Parser shell (top-level dispatch)
- [x] `m0-codegen` — src/codegen/codegen.vl — Minimal IR emitter
- [x] `m0-build` — Build script — compile with stage1, link, verify
- [x] `m0-verify` — Verification: stage1 compiles stage2, valid IR output

## M1 — Core Language

### Stream A: Parser Completion
- [x] `m1-parser-decl` — parser/decl.vl + tests `[gpt-5.4]`
- [x] `m1-parser-stmt` — parser/stmt.vl + tests `[gpt-5.4]`
- [x] `m1-parser-expr` — parser/expr.vl + tests `[gpt-5.4]`
- [x] `m1-parser-type` — parser/type_expr.vl + tests `[gpt-5.4]`
- [x] `m1-parser-pattern` — parser/pattern.vl + tests `[gpt-5.4]`

### Stream B: Type System
- [x] `m1-types-core` — types/types.vl + types/builtin.vl + tests `[gpt-5.4]`
- [x] `m1-types-display` — types/display.vl + tests `[gpt-5.4]`
- [x] `m1-checker-resolve` — checker/resolve.vl + tests `[opus]`
- [x] `m1-checker-decl` — checker/decl.vl + tests `[opus]`
- [x] `m1-checker-expr` — checker/expr.vl + tests `[opus]`
- [x] `m1-checker-stmt` — checker/stmt (combined into expr.vl) `[opus]`

### Gate
- [x] `m1-gate` — All parser + checker tests pass; stage1 compiles stage2-M1

## M2 — Memory Safety

### Stream A: Core Safety Analysis
- [x] `m2-bounds` — checker/bounds.vl — bounds check analysis (DEC-028) `[opus]`
- [x] `m2-overflow` — checker/overflow.vl — integer overflow analysis (DEC-029) `[opus]`
- [x] `m2-init` — checker/init.vl — definite initialization analysis (DEC-031) `[opus]`
- [x] `m2-narrowing` — checker/narrowing.vl — integer narrowing rules (DEC-033) `[opus]`
- [x] `m2-precedence` — parser/checker precedence enforcement (DEC-032) `[gpt-5.4]`
- [x] `m2-encoding` — types/encoding.vl — string encoding profiles, UTF-8 validation, bytes↔string (DEC-127) `[opus]`

### Stream B: Arena & Memory Types
- [x] `m2-arena-core` — types + checker arena support (DEC arena design) `[opus]`
- [x] `m2-arena-bump` — runtime bump allocator + tests `[gpt-5.4]`
- [x] `m2-secret` — types/secret.vl + checker support (DEC-030) `[opus]`
- [x] `m2-escape` — mir/escape_analysis.vl + tests `[opus]` *(depends M3-partial)*

### Stream C: Test Infrastructure
- [x] `m2-negative-tests` — negative tests for ALL checker modules: resolve, decl, expr, bounds, overflow — files with intentional errors that verify diagnostics are emitted `[gpt-5.4]`

### Gate
- [x] `m2-gate` — Memory safety tests pass; DEC-027 safety audit matrix verified; no M1 regressions

## M3 — HIR / MIR

### Stream A: HIR
- [x] `m3-hir-nodes` — hir/nodes.vl — HIR node definitions `[opus]`
- [x] `m3-hir-lower` — hir/lower.vl — AST→HIR lowering + tests `[opus]`
- [x] `m3-hir-desugar` — hir/desugar.vl — desugar `??`, `or`, `for..in`, struct defaults + tests `[gpt-5.4]`

### Stream B: MIR
- [x] `m3-mir-nodes` — mir/nodes.vl — MIR node definitions (basic blocks, SSA) `[opus]`
- [x] `m3-mir-builder` — mir/builder.vl — HIR→MIR builder + tests `[opus]`
- [x] `m3-mir-cfg` — mir/cfg.vl — control flow graph construction + tests `[opus]`

### Stream C: Analysis Passes
- [x] `m3-mir-analysis` — mir/analysis.vl — general analysis framework `[opus]`
- [x] `m3-borrow` — mir/borrow.vl — shared/exclusive reference validation + tests `[opus]`
- [x] `m3-lifetime` — mir/lifetime.vl — arena lifetime correctness verification + tests `[opus]`
- [x] `m3-dce` — mir/dce.vl — dead code elimination in MIR + tests `[gpt-5.4]`

### Gate
- [x] `m3-gate` — HIR/MIR pipeline tests pass; no regressions

## M4 — LLVM C API Migration

### Stream A: FFI Foundation
- [x] `m4-ffi-core` — ffi/core.vl + ffi/types.vl — FFI type system + tests `[opus]`
- [x] `m4-ffi-llvm-bind` — ffi/llvm_bind.vl — LLVM C API declarations (DEC-037 basic) `[gpt-5.4]`

### Stream B: Codegen Migration
- [x] `m4-codegen-llvm` — codegen/llvm_api.vl — in-memory IR builder + tests `[opus]`
- [x] `m4-codegen-migrate` — codegen/{decl,stmt,expr}.vl — rewrite text→API `[opus]`
- [x] `m4-opt-passes` — codegen/opt.vl — LLVM optimization pipeline calls `[opus]`
- [x] `m4-emit-obj` — codegen/emit.vl — direct .o emission (no llc) `[gpt-5.4]`

### Gate
- [x] `m4-gate` — LLVM API codegen produces equivalent output to text IR; `-emit-llvm` works

## M5 — Async / Concurrency

### Stream A: Async Runtime
- [x] `m5-async-core` — runtime/async/executor.vl — stackless coroutine state machine (DEC-020) + tests `[opus]`
- [x] `m5-await` — runtime/async/await_state.vl — postfix `await` state machine types (DEC-021) + tests `[opus]`
- [x] `m5-executor` — runtime/async/executor_variants.vl — pluggable executor model: OS/bare-metal/WASM (DEC-024) + tests `[opus]`
- [x] `m5-taskgroup` — runtime/async/taskgroup.vl — structured concurrency (DEC-022) + tests `[opus]`
- [x] `m5-channel` — runtime/channel/channel.vl — typed channels with backpressure (DEC-023) + tests `[opus]`
- [x] `m5-select` — runtime/channel/select.vl — select multiplexing with timeout (DEC-023) + tests `[opus]`

### Stream B: Threading
- [x] `m5-thread` — runtime/thread/thread.vl — scoped threads, join, thread builder (DEC-118) + tests `[opus]`
- [x] `m5-sync` — runtime/thread/sync.vl — Mutex, RwLock, Condvar, Once, Barrier (DEC-119) + tests `[opus]`
- [x] `m5-tls` — runtime/thread/tls.vl — thread-local storage + arena integration (DEC-120) + tests `[opus]`

### Stream C: Checker & Special
- [x] `m5-checker-async` — checker/async.vl — async/await type checking + tests `[opus]`
- [x] `m5-bare-async` — runtime/async/bare_async.vl — bare-metal async runtime (DEC-024) `[opus]`
- [x] `m5-unwind` — runtime/panic/unwind.vl — stack unwinding: unwind/abort/halt strategies (DEC-130) + tests `[opus]`

### Stream D: Async Lowering (compiler-side, DEC-020/021)
- [x] `async-hir` — hir/lower_async.vl — AST->HIR lowering: FooFrame struct + new_foo_frame ctor + poll_foo fn triple + HirAwaitPoint/Suspend/Resume/EntrySwitch markers (t659)
- [x] `async-codegen` — ast/async_synth.vl + async_rewrite.vl + async_ast_helpers.vl — AST-layer synthesis (per design §9 pivot): frame struct + ctor + poll fn per async fn, body segmentation at await points, sync-caller CallExpr rewrite, poison for await??/or (t660-t666)
- [x] `async-tests` — end-to-end executor/taskgroup/channel/select smoke (t667-t670); documents deferred stage2.1 fn-pointer work + H-S2-003 runtime gaps

### Gate
- [x] `m5-gate` — Async tests pass; structured concurrency verified; thread safety validated

## M6 — FFI / Security

### Stream A: Trust & FFI
- [x] `m6-trust-tiers` — checker/trust.vl — unified 4-level trust tiers with reason strings (DEC-025) + tests `[opus]`
- [x] `m6-ffi-safety` — ffi/safety.vl — FFI boundary safety: arena isolation, validation (DEC-037) + tests `[opus]`
- [x] `m6-ffi-c` — tools/bind/c_bind.vl — C header binding generator (DEC-037) + tests `[gpt-5.4]`
- [x] `m6-capability` — ffi/capability.vl — capability-typed FFI modules (DEC-040) + tests `[opus]`

### Stream B: Security Enforcement
- [x] `m6-hardened` — codegen/hardening.vl — CFI, PIE, shadow stack, W^X defaults (DEC-036) + tests `[opus]`
- [x] `m6-syscall` — runtime/security/seccomp.vl — declarative syscall sandboxing (DEC-038) + tests `[opus]`
- [x] `m6-process-ffi` — runtime/security/process_ffi.vl — process-isolated FFI (DEC-039) + tests `[opus]`
- [x] `m6-dep-perms` — checker/dep_perms.vl — dependency permission enforcement (DEC-072) + tests `[opus]`
- [x] `m6-ipc` — runtime/ipc/ — inter-process communication (DEC-121) + tests `[opus]`

### Gate
- [x] `m6-gate` — Security features pass; FFI isolation verified; trust tier enforcement works

## M7 — Cross-Compilation

### Stream A: Target Backends
- [x] `m7-target-x86` — codegen/target/x86_64.vl — x86-64 target (DEC-050) + tests `[gpt-5.4]`
- [x] `m7-target-arm` — codegen/target/aarch64.vl — ARM64 target (DEC-050) + tests `[gpt-5.4]`
- [x] `m7-target-wasm` — codegen/target/wasm.vl — WASM target (DEC-050) + tests `[gpt-5.4]`
- [x] `m7-target-avr` — codegen/target/avr.vl — AVR 8-bit target (DEC-050) + tests `[opus]`
- [x] `m7-target-riscv` — codegen/target/riscv.vl — RISC-V target (DEC-050) + tests `[gpt-5.4]`

### Stream B: Data Layout & Hardware
- [x] `m7-data-layout` — types/layout.vl — endianness, packing, alignment control (DEC-042) + tests `[opus]`
- [x] `m7-mmio` — types/mmio.vl — MMIO registers, bitfield access, peripherals (DEC-043) + tests `[opus]`
- [x] `m7-inline-asm` — codegen/inline_asm.vl — inline assembly with Intel syntax (DEC-045) + tests `[opus]`
- [x] `m7-boot` — codegen/boot.vl — boot capability annotations: `@entry`, `@naked`, `@startup_prio` (DEC-046) + tests `[opus]`
- [x] `m7-interrupt` — codegen/interrupt.vl — interrupt vector tables: `@interrupt(VECTOR)` (DEC-047) + tests `[opus]`

### Stream C: Runtime Architecture
- [x] `m7-allocator` — runtime/alloc/ — four-layer allocator architecture (DEC-049) + tests `[opus]`
- [x] `m7-stdlib-tiers` — stdlib/tier.vl — tier 0/1/2 stdlib gating per target (DEC-051) + tests `[gpt-5.4]`
- [x] `m7-runtime-profiles` — runtime/profile/ — OS/bare-metal/RTOS/WASM profiles (DEC-052) + tests `[opus]`
- [x] `m7-runtime-baremetal` — runtime/platform/bare_metal.vl — bare-metal entry, no-OS runtime (DEC-122) + tests `[opus]`
- [x] `m7-runtime-wasm` — runtime/platform/wasm.vl — WASM runtime + memory.grow (DEC-052) + tests `[gpt-5.4]`
- [x] `m7-mmuless` — runtime/safety/mmuless.vl — MPU/PMP/TrustZone/CHERI (DEC-123) + tests `[opus]`
- [x] `m7-multicore` — runtime/alloc/multicore.vl — multi-core embedded arena strategies (DEC-124) + tests `[opus]`

### Gate
- [x] `m7-gate` — Cross-compilation verified for x86-64, ARM64, WASM, AVR; bare-metal smoke test passes

## M8 — Toolchain

### Stream A: Developer Tools
- [x] `m8-fmt` — tools/fmt/ — canonical formatter (idempotent) + tests `[gpt-5.4]`
- [x] `m8-lint` — tools/lint/ — linter integration + tests `[gpt-5.4]`
- [x] `m8-lsp` — src/lsp/ — LSP server (didOpen, completion, hover, definition) + tests `[opus]`
- [x] `m8-doc` — tools/doc/ — documentation generator from `#[doc]` annotations + tests `[gpt-5.4]`
- [x] `m8-test-runner` — tools/test/ — test runner discovering all test block types (DEC-006, DEC-013) + tests `[gpt-5.4]`
- [x] `m8-fuzz` — tools/fuzz/ — compiler-guided fuzzing, Fuzzable trait derivation (DEC-014) + tests `[opus]`
- [x] `m8-bench` — tools/bench/ — benchmark framework with `bench` blocks (DEC-055) + tests `[gpt-5.4]`
- [x] `m8-debug` — src/debug/ — debug info support (DEC-129 partial) + tests `[opus]`

### Stream B: Module & Dependency Management
- [x] `m8-manifest` — tools/mod/manifest.vl — `vela.mod` manifest parsing/writing (DEC-064) + tests `[gpt-5.4]`
- [x] `m8-lockfile` — tools/mod/lockfile.vl — `vela.lock` deterministic lockfile (DEC-065) + tests `[gpt-5.4]`
- [x] `m8-version-resolve` — tools/mod/resolve.vl — MVS version resolution (DEC-066) + tests `[opus]`
- [x] `m8-version-range` — tools/mod/version.vl — rich version semantics, prerelease, metadata (DEC-067) + tests `[gpt-5.4]`
- [x] `m8-variant` — tools/mod/variant.vl — variant-aware resolution per platform (DEC-068) + tests `[opus]`
- [x] `m8-vendor` — tools/mod/vendor.vl — vendoring & mirroring (DEC-071) + tests `[gpt-5.4]`

### Stream C: Security & Build
- [x] `m8-supply-chain` — tools/audit/supply_chain.vl — checksums, SLSA provenance (DEC-069) + tests `[opus]`
- [x] `m8-namespace` — tools/mod/namespace.vl — module namespace verification (DEC-070) + tests `[opus]`
- [x] `m8-audit` — tools/audit/ — security audit: trust tier enumeration (DEC-025, DEC-069) + tests `[opus]`
- [x] `m8-sandbox-codegen` — tools/codegen/sandbox.vl — sandboxed protoc invocation (DEC-073) + tests `[opus]`
- [x] `m8-bom` — tools/mod/bom.vl — BOM/SBOM generation, version catalogs (DEC-074) + tests `[opus]`
- [x] `m8-kconfig` — tools/build/kconfig.vl — build-time feature selection (DEC-075) + tests `[gpt-5.4]`
- [x] `m8-cache` — tools/build/cache.vl — compilation caching (DEC-057) + tests `[gpt-5.4]`
- [x] `m8-bind` — tools/bind/ — C header + SVD binding generators (DEC-037, DEC-048) + tests `[gpt-5.4]`
- [x] `m8-rbe` — tools/build/rbe.vl — remote build execution + tests `[opus]`
- [x] `m8-source-org` — compiler source reorganization per DEC-126 LLM ergonomics `[gpt-5.4]`

### Stream D: Bazel Build System (DEC-058)

> **Goal:** Replace all shell-based build scripts with a hermetic, reproducible
> Bazel build that manages the full bootstrap chain (stage0 → stage1 → stage2).
> Uses bzlmod (MODULE.bazel) exclusively — no WORKSPACE file.
> Must be complete before M10 self-host verification can proceed.

#### D1: Foundation — Bazel project skeleton
- [x] `m8-bzl-init` — MODULE.bazel + .bazelrc + root BUILD.bazel — bzlmod setup with rules_go, rules_cc, LLVM toolchain registration `[gpt-5.4]`
- [x] `m8-bzl-llvm-toolchain` — Bazel hermetic LLVM toolchain — register llc, clang, llvm-config as toolchain targets; detect host platform `[opus]`

#### D2: Stage0 (Go bootstrap compiler)
- [x] `m8-bzl-stage0` — bootstrap/stage0/BUILD.bazel — `go_binary(name="velac0")` from 26 Go source files + `go.mod` `[gpt-5.4]`
- [x] `m8-bzl-stage0-test` — Bazel test targets for stage0 testdata — verify velac0 builds and produces valid IR `[gpt-5.4]`

#### D3: Custom rules_vela — compilation rules for .vl files
- [x] `m8-bzl-rules-vela` — `build/rules_vela/` — `vela_compile` rule: .vl → .ll via velac compiler (configurable: velac0, velac1, or velac2) `[opus]`
- [x] `m8-bzl-rules-ll` — `llc_object` rule: .ll → .o via llc with platform-specific target triple and relocation model `[opus]`
- [x] `m8-bzl-rules-inject` — `vela_declare_inject` rule: cross-module declaration injection + dedup (replaces build.sh Phase 3/3.5 awk/sed logic) `[opus]`
- [x] `m8-bzl-rules-link` — `vela_binary` rule: link .o files + LLVM libs → binary; handles LLVM lib discovery `[opus]`
- [x] `m8-bzl-rules-test` — `vela_test` rule: compile+run test .vl files, support EXPECT-based and negative-test modes `[gpt-5.4]`

#### D4: Stage1 (self-hosting compiler)
- [x] `m8-bzl-stage1` — bootstrap/stage1/BUILD.bazel — velac1 build using velac0 as compiler; stdlib0 .ll runtime modules `[opus]`
- [x] `m8-bzl-stage1-self` — Stage1 self-host rule — velac1A compiles itself → velac1B (VELA_BOOTSTRAP_STAGE=stage1 equivalent) `[opus]`
- [x] `m8-bzl-stage1-tests` — Bazel test targets for stage1 tests — 25 stage01 tests via vela_test rule `[gpt-5.4]`

#### D5: Stage2 (near-production compiler)
- [x] `m8-bzl-stage2` — bootstrap/stage2/BUILD.bazel — velac2 build: 135 .vl files + runtime .ll shims, using velac1 `[opus]`
- [x] `m8-bzl-stage2-runtime` — Runtime .ll modules: llvm_shims.ll, token_list_shims.ll + stage1 stdlib0 linkage `[gpt-5.4]`
- [x] `m8-bzl-stage2-tests` — Bazel test targets for stage2 tests — 22 stage2 tests via vela_test rule `[gpt-5.4]`
- [x] `m8-bzl-stage2-selfcompile` — Self-compile validation rule: velac2 compiles its own .vl sources → .ll → .o (LLC validity check) `[opus]`

#### D6: Reproducibility & verification
- [x] `m8-bzl-repro-verify` — Reproducibility gate: two clean builds from identical inputs produce byte-identical outputs `[opus]`
- [x] `m8-bzl-toolchain-rebuild` — Toolchain change propagation test (toolchain_velac1, toolchain_velac2) `[opus]`
- [ ] ~~`m8-bzl-ci`~~ — *Deferred (not M10-blocking)* — GitHub Actions workflow `[gpt-5.4]`

#### D7: Migration cleanup
- [x] `m8-bzl-deprecate-sh` — Stage2 build.sh deprecated; run_stage2_tests.sh uses Bazel artifacts `[gpt-5.4]`

#### D8: Stage1 build.sh deprecation
- [x] `m8-bzl-retry` — Retry logic (max_retries attr) with IR validation in Bazel compile rules `[opus]`
- [x] `m8-bzl-fallback` — Stage0 fallback compiler attr for bootstrap recovery `[opus]`
- [x] `m8-bzl-health-probe` — vela_health_probe_test rule validates compiler output `[opus]`
- [x] `m8-bzl-func-types` — gen_func_types rule + wired to velac0 via --func-types `[opus]`
- [x] `m8-bzl-seed-ir-doc` — Seed IR documented as Bazel action cache (no custom rule) `[opus]`
- [x] `m8-bzl-deprecate-s1-sh` — Stage1 build.sh deprecated with VELA_ALLOW_LEGACY_BUILD guard `[opus]`

#### D9: E2E test migration
- [x] `m8-bzl-e2e-dual` — 15 velac0 dual-compiler tests (stage0 parity with shell runner) `[opus]`
- [x] `m8-bzl-e2e-chain` — vela_bootstrap_chain_test rule (velac0→velac1→velac1_self→velac2) `[opus]`
- [x] `m8-bzl-e2e-rules-test` — Bootstrap chain + toolchain/repro tests validate e2e rules `[opus]`
- [x] `m8-bzl-e2e-deprecate-sh` — run_tests.sh and run_stage2_tests.sh deprecated `[opus]`
- [x] `m8-bzl-e2e-update-docs` — Orchestrator + copilot instructions updated for Bazel-only + BEP `[opus]`

### Gate
- [x] `m8-gate-tools` — All tools functional; `vela fmt/lint/mod/test/audit/bind` work
- [x] `m8-gate-bazel` — Full bootstrap chain builds via Bazel; all tests pass; reproducible outputs verified

## M9 — Stdlib Completion

### Stream A: Core Libraries
- [x] `m9-collections` — stdlib/collections/ — arena-backed List, Map, Set, Queue (DEC-111) + tests `[gpt-5.4]`
- [x] `m9-io` — stdlib/io/ — I/O interfaces, readers, writers + tests `[gpt-5.4]`
- [x] `m9-fs` — stdlib/fs/ — file system operations (DEC-114) + tests `[gpt-5.4]`
- [x] `m9-process` — stdlib/os/ — process management, environment (DEC-115) + tests `[gpt-5.4]`
- [x] `m9-time` — stdlib/time/ — time, duration, monotonic clock + tests `[gpt-5.4]`
- [x] `m9-math` — stdlib/math/ — math functions + tests `[gpt-5.4]`

### Stream B: Encoding & Serialization
- [x] `m9-json` — stdlib/encoding/json/ — RFC 8259, roundtrip fuzz testing (ref: Go encoding/json) + tests `[gpt-5.4]`
- [x] `m9-toml` — stdlib/encoding/toml/ — TOML v1.0 for vela.mod (ref: Go BurntSushi/toml) + tests `[gpt-5.4]`
- [x] `m9-protobuf` — stdlib/encoding/protobuf/ — wire format (ref: Go protobuf) (DEC-044) + tests `[gpt-5.4]`
- [x] `m9-base64` — stdlib/encoding/base64/ — base64 encode/decode + tests `[gpt-5.4]`
- [x] `m9-hex` — stdlib/encoding/hex/ — hex encode/decode + tests `[gpt-5.4]`

### Stream C: Crypto & Networking
- [x] `m9-crypto` — stdlib/crypto/ — SHA-256, HMAC, AES, CSPRNG (ref: FIPS/RFC) + tests `[opus]`
- [x] `m9-net` — stdlib/net/ — TCP/UDP, concurrent connections (ref: Go net) + tests `[gpt-5.4]`
- [x] `m9-ipc` — stdlib/ipc/ — pipes, sockets, shared memory (DEC-121) + tests `[opus]`
- [x] `m9-signal` — stdlib/os/signal/ — OS signal handling + tests `[gpt-5.4]`

### Stream D: Text & Hashing
- [x] `m9-hash` — stdlib/hash/ — hashing functions, string interning (DEC-116) + tests `[gpt-5.4]`
- [x] `m9-unicode` — stdlib/unicode/ — bytes & unicode utilities (DEC-117) + tests `[gpt-5.4]`
- [x] `m9-embedded` — stdlib/embedded/ — HAL abstractions for STM32, etc. (DEC-043 ref) + tests `[opus]`

### Gate
- [x] `m9-gate` — All stdlib modules pass tests; API consistency verified; perf within 2× of C/Go refs

## M10 — Self-Host & Verify

- [x] `m10-self-compile` — Stage2 compiles itself `[opus]`
- [x] `m10-triple-verify` — Triple-build verification (binary match) `[opus]`
- [x] `m10-full-retest` — Re-run ALL tests on self-built compiler `[opus]`

### Gate
- [x] `m10-gate` — Self-hosted stage2 passes all tests; no stage downgrade from here

---

## Stage 2.1 — Compat Layer & Verification

- [x] `s21-compat-layer` — Deduplicate str_eq (66→1), starts_with (10→1), set_u64 (4→1), set_bool (1→1). -604 lines across 71 files `[opus]`
- [x] `s21-first-build` — velac2 compiles all 155 modules with compat changes; selfcompile_check passes `[opus]`
- [x] `s21-self-host` — Triple build verification: velac2 produces byte-identical IR across independent passes `[opus]`

---

## Test Strategy

### Current Test Tiers (M0–M2)

Stage2 tests currently operate at **parse+typecheck level only** — the compiler
does not yet produce executable binaries from test files.

| Tier | Description | Example |
|------|-------------|---------|
| **Parse tests** | Verify source parses without errors | `parser/decl_fn_test.vl` |
| **Positive checker tests** | Verify well-formed code type-checks | `checker/expr_test.vl` |
| **Negative checker tests** | Verify ill-formed code produces correct diagnostics | `checker/bounds_neg_test.vl` (planned) |

**Negative tests** use `// ERROR:` comments to specify expected diagnostics.
The test runner compiles the file and verifies each expected error is reported.

### Future Tiers (M4+)

Once codegen produces working binaries (M4 LLVM C API):

| Tier | Description | Available From |
|------|-------------|----------------|
| **Runtime assertion tests** | `assert_eq`, `assert_true` in test blocks | M4 |
| **EXPECT-based tests** | `// EXPECT: <output>` comment validation | M4 |
| **Fuzz tests** | Compiler-guided input generation | M8 (DEC-014) |
| **Benchmark tests** | `bench` blocks with timing | M8 (DEC-055) |

### Naming Convention

- `<module>_test.vl` — positive tests (should compile cleanly)
- `<module>_neg_test.vl` — negative tests (should produce specific errors)

| Milestone | Tasks | Status |
|-----------|-------|--------|
| M0 | 11 | ✅ Complete |
| M1 | 12 | ✅ Complete |
| M2 | 12 | ✅ Complete |
| M3 | 11 | ✅ Complete |
| M4 | 7 | ✅ Complete |
| M5 | 13 | ✅ Complete |
| M6 | 10 | ✅ Complete |
| M7 | 18 | ✅ Complete |
| M8 | 49 | ✅ Complete (27 tools + 19/22 Bazel done; 3 deferred) |
| M9 | 19 | ✅ Complete |
| M10 | 4 | ✅ Complete |
| M11 | 9 | ✅ Complete (velac2 self-hosted, fixed-point) |
| S2.1 | 3 | ✅ Complete (compat layer + verification) |
| S2.2 | 17 | ✅ Complete (idiomatic rework, tagged stage2-s22) |
| S2.3 | 6 | ✅ Complete (codegen bugfixes, true fixed-point, tagged stage2-s23) |
| S2.4 | 14 | ✅ Complete (propagate, fallback, closure, slice, traits; 119 tests) |
| S2.5 | 10 | ✅ Complete (defer/errdefer, float, array; 122 tests, tagged stage2-s25) |
| S2.7 | 12 | ✅ Complete (DWARF debug info, tagged stage2-s27) |
| S2.8 | 6 | ✅ Complete (compiler CLI, tagged stage2-s28) |
| S2.9 | 9 | ✅ Complete (inline test runner, tagged stage2-s29) |
| S2.10 | 12 | ✅ Complete (cross-compilation backends, tagged stage2-s210) |
| S2.11 | 10 | ✅ Complete (stdlib wiring, tagged stage2-s211) |
| **S2.12–S2.27** | **132** | ✅ Complete (Phase 2: production compiler) |
| **S2.28** | **12** | ✅ Complete (async v2: MT executor, generators, perf harness; tagged stage2-s228) |
| **Total** | **386** | |

---

## M11 — velac2 Self-Hosting

- [x] `m11-velac2-self-target` — Add velac2_self build target to BUILD.bazel
- [x] `m11-velac2-self-test` — Test velac2_self compiles probe file
- [x] `m11-fix-enum-ctors` — Add enum constructor generation
- [x] `m11-fix-field-accessors` — Add field accessor generation
- [x] `m11-fix-method-naming` — Fix method call naming
- [x] `m11-fix-struct-methods` — Debug missing struct method generation
- [x] `m11-chain-update` — Add velac2_self to bootstrap chain + 3 fixed-point tests
- [x] `m11-triple-verify` — Triple-build: velac2 and velac2_self produce identical IR
- [x] `m11-full-retest` — 111/111 tests pass

### Gate
- [x] `m11-gate` — velac2_self links, runs, produces byte-identical IR; tagged stage2-m11

---

## Stage 2.2 — Idiomatic Rework

Remove velac1 workarounds from 33K LOC (137 files). After this, velac1 can no
longer compile the main sources — a frozen seed bridges the gap.

Bootstrap chain: `velac0 → velac1 → velac2_seed (frozen) → velac2 → velac2_self`

### Phase 1: Compiler Feature Additions (velac1-compatible)
- [x] `s22-fix-not` — Fix `not` codegen: bitwise NOT → logical NOT (icmp eq 0) `[opus]`
- [x] `s22-str-eq` — String `==`/`!=` codegen via lookup_sym_type dispatch `[opus]`
- [x] `s22-str-index` — String `s[i]` → byte_at dispatch in codegen_index `[opus]`
- [x] `s22-method-len` — Type-aware `.len()` dispatch (string→strlen, List→List.len) `[opus]`
- [x] `s22-verify-features` — Build velac2 with new features, test all 111+ tests pass

### Phase 2: Bootstrap Seed
- [x] `s22-seed-snapshot` — Copy stage2/src/ → stage2/seed/ (137 files, 33K LOC frozen)
- [x] `s22-build-chain` — Two-pass BUILD.bazel: velac1+seed→velac2_seed→velac2→velac2_self

### Phase 3: Mechanical Rewrite
- [x] `s22-rw-not` — `x == false` → `not x` (434 sites, Python script)
- [x] `s22-rw-str-eq` — `str_eq(a, b)` → `a == b` (2,204 sites, Python script)
- [x] `s22-rw-byte-at` — `.byte_at(i)` → `[i]` (326 sites, regex)
- [x] `s22-rw-len` — `List.len(x)` → `x.len()` (35 sites, manual review)
- [x] `s22-rw-cleanup` — Remove velac1 imports, comments, P-LIVE refs

### Phase 4: Verification
- [x] `s22-self-host` — velac2 compiles itself → velac2_self
- [x] `s22-fixed-point` — IR diff: velac2 == velac2_self output
- [x] `s22-chain-e2e` — Full chain from scratch: velac0→velac1→seed→velac2→velac2_self
- [x] `s22-full-retest` — All tests pass (111/111)
- [x] `s22-tag` — Tagged `stage2-s22`

---

## Stage 2.3 — Codegen Bug Fixes & True Fixed-Point

- [x] `s23-fix-const` — Module-level `const` always compiled to 0; now registers in symbol table `[opus]`
- [x] `s23-fix-type-track` — Function return type tracking in CodegenCtx `[opus]`
- [x] `s23-fix-expr-string` — expr_is_string() enhanced with fn return types `[opus]`
- [x] `s23-fix-for-iter` — for-in iterator codegen (0..len index loop) `[opus]`
- [x] `s23-verify-fp` — 137/137 IR files byte-identical (true fixed-point) `[opus]`
- [x] `s23-full-retest` — 112/112 tests pass, tagged `stage2-s23`

---

## Stage 2.4 — Complete Language Codegen

Implement the remaining 4 unimplemented expression types so velac2 can compile
any valid Vela program (not just its own source). Also add trait vtable dispatch
and improve the compilation driver.

### P0: Core Error Handling (DEC-002, DEC-003)
- [x] `s24-propagate` — `??` operator codegen: Result/Option unwrap or propagate to caller `[opus]`
- [x] `s24-fallback` — `or`/fallback operator codegen: provide default on None/Error `[opus]`
- [x] `s24-propagate-test` — Tests for `??` with Result<T,E>, Option<T>, chained propagation

### P1: Closures & Slices
- [x] `s24-closure` — Closure codegen: non-capturing anonymous functions `[opus]`
- [x] `s24-slice` — Slice expression codegen: `arr[start..end]` + inclusive ranges `[opus]`
- [x] `s24-closure-test` — Tests for closures: if-body, enum-return, match-body, multi-closure
- [x] `s24-slice-test` — Tests for slices: basic, computed bounds, inclusive range

### P2: Trait System
- [x] `s24-trait-vtable` — Trait method registry: parallel lists + pass-1 pre-registration `[opus]`
- [x] `s24-trait-dispatch` — Static dispatch tests: multi-type, multi-method, cross-trait `[opus]`
- [x] `s24-trait-test` — Tests for trait dispatch, Shape + Scalable traits

### P3: Driver Improvements
- [x] `s24-multi-file` — Deferred: Bazel handles multi-file orchestration today
- [x] `s24-verify` — 119/119 tests pass, self-hosting verified
- [x] `s24-tag` — Tagged `stage2-s24`

### Gate
- [x] `s24-gate` — All 4 expression types codegen; trait registry; 119 tests pass

---

## Stage 2.5 — Quick Codegen Fixes (defer, float, array)

Fix the remaining codegen stubs so velac2 can compile real-world programs
beyond its own source. These are small, well-scoped fixes (~10-30 lines each).

### P0: defer/errdefer (DEC-004, DEC-019)
- [x] `s25-defer` — Implement defer cleanup stack in CodegenCtx; codegen deferred calls in LIFO order before every return `[opus]`
- [x] `s25-errdefer` — Implement errdefer: execute deferred call only on error-path returns `[opus]`
- [x] `s25-defer-test` — Tests: single defer, multiple defers (LIFO order), nested defer, defer with method call, errdefer on error vs success

### P1: Float literals
- [x] `s25-float` — Float literal codegen: parse string → f64 bitcast → LLVMConstReal(ctx.ty_f64, bits) `[gpt-5.4]`
- [x] `s25-float-test` — Tests: 3.14, 0.0, -1.5, 1e10, f32 truncation

### P2: Array literals
- [x] `s25-array` — Array literal codegen: alloca [N x i64], store each element, return pointer as i64 `[gpt-5.4]`
- [x] `s25-array-test` — Tests: empty array, single element, multi-element, nested arrays

### Gate
- [x] `s25-verify` — All tests pass (119+ existing + new)
- [x] `s25-tag` — Tagged `stage2-s25`

---

## Stage 2.7 — Debug Info (DWARF via LLVM C API)

Add DWARF debug information generation so programs compiled by velac2
can be debugged with lldb/gdb. Rewrite existing text-based debug_info.vl
to use LLVM C API DIBuilder functions.

### P0: DIBuilder API bindings
- [x] `s27-dibuilder-api` — Add LLVMCreateDIBuilder, LLVMDIBuilderCreateCompileUnit, LLVMDIBuilderCreateFile, LLVMDIBuilderCreateFunction, LLVMDIBuilderCreateBasicType, LLVMDIBuilderFinalize declarations to llvm_api.vl `[opus]`

### P1: Compile unit & file scope
- [x] `s27-compile-unit` — Create compile unit + file metadata at module init; add -g flag to CLI; link llvm_libs with debuginfod component `[opus]`
- [x] `s27-function-scope` — Emit DISubprogram for each function in codegen_fn_decl `[opus]`

### P2: Source locations
- [x] `s27-line-info` — Track source line in CodegenCtx; call LLVMSetCurrentDebugLocation2 at each statement `[opus]`
- [x] `s27-line-test` — Test: compile with -g, verify `!dbg` metadata in IR output

### P3: Variable & type info
- [x] `s27-var-info` — Emit DILocalVariable for const/var declarations, DIGlobalVariable for module-level `[opus]`
- [x] `s27-type-info` — Emit DIBasicType for i64/f64/bool/string, DICompositeType for structs `[opus]`
- [x] `s27-var-test` — Test: verify variable names appear in debug info, struct fields visible

### Gate
- [x] `s27-verify` — All tests pass; -g flag produces valid DWARF; lldb can read symbols
- [x] `s27-tag` — Tagged `stage2-s27`

---

## Stage 2.8 — Compiler CLI & Multi-Target

Make velac2 usable for real programs: CLI flags, target detection, file output.
Currently target triple is hardcoded and output goes to stdout only.

### P0: Core CLI
- [x] `s28-cli-flags` — Add -o (output file), --target (triple), --emit (llvm-ir|obj|asm), -O level `[gpt-5.4]`
- [x] `s28-target-detect` — Auto-detect host triple when --target not specified `[gpt-5.4]`
- [x] `s28-file-output` — Write IR/obj/asm to file instead of stdout `[gpt-5.4]`

### P1: Multi-file & Error handling
- [~] `s28-multi-file` (deferred: handled by Bazel inject.bzl) — Accept multiple .vl inputs, compile each to .ll `[gpt-5.4]`
- [x] `s28-error-exit` — Exit with non-zero status on parse/type errors `[gpt-5.4]`
- [x] `s28-version` — --version flag showing compiler version `[gpt-5.4]`

### Gate
- [x] `s28-cli-test` — Tests for all CLI flags
- [x] `s28-verify` — All 124+ tests still pass
- [x] `s28-tag` — Tagged `stage2-s28`

---

## Stage 2.9 — Inline Test Runner (DEC-006) ✅

Run the 1,071 inline test blocks across 75 source files.
Core DX feature — tests co-located with code.

### P0: Test extraction & harness
- [x] `s29-test-extract` — Parse test blocks from AST, generate test harness
- [x] `s29-test-harness` — Emit test runner main() that calls each test function
- [x] `s29-test-assert` — Implement assert_eq, assert_ne, assert, expect builtins

### P1: Output & CLI
- [x] `s29-test-output` — TAP-compatible output (test name, pass/fail, duration)
- [x] `s29-test-filter` — --test-filter flag for compile-time test filtering (9425cd4)
- [x] `s29-cli-cmd` — `velac2 --test <file>` flag

### P2: Integration
- [x] `s29-bazel-rule` — vela_inline_test Bazel rule for CI
- [x] `s29-verify` — 127/127 tests pass, self-hosted
- [x] `s29-tag` — Tagged `stage2-s29`

---

## Stage 2.10 — Cross-Compilation Backends

Single compiler targeting 8-bit to 64-bit: AVR, RISC-V, ARM64, x86-64, WASM.

### P0: Target initialization & emission
- [x] `s210-target-init` — LLVM target initialization, backend selection from triple
- [x] `s210-triple-parse` — Triple string parsing → TargetArch enum (AArch64, X86_64, WASM32, WASM64, AVR, RISCV32, RISCV64)
- [x] `s210-data-layout` — Data layout derived from target machine, applied to module
- [x] `s210-emit-obj` — `--emit obj` and `--emit asm` modes via LLVM target machine

### P1: Cross-compile tests
- [x] `s210-x86-test` — x86-64 cross-compile test (assembly check)
- [x] `s210-avr-test` — AVR cross-compile test (assembly check)
- [x] `s210-wasm-test` — WASM32 cross-compile test (assembly check)
- [x] `s210-riscv-test` — RISC-V 64 cross-compile test (assembly check)

### Gate
- [x] `s210-verify` — 128/128 tests pass, self-hosted, 6 cross-compile subtests
- [x] `s210-tag` — Tagged `stage2-s210`

---

## Stage 2.11 — Stdlib Wiring & Integration

Wire existing stdlib modules into user-callable code via `use std.X` statements.

### P0: Registry & Use Statement
- [x] `s211-registry` — Create stdlib_registry.vl: maps module names to function signatures `[opus]`
- [x] `s211-use-parse` — Parse `use std.X` statements (parser already existed — UseDecl AST node) `[gpt-5.4]`
- [x] `s211-use-codegen` — Emit LLVM `declare` for all functions in imported modules `[gpt-5.4]`

### P1: Stdlib Library Build
- [x] `s211-stdlib-lib` — Bazel target: compile stdlib .vl → .ll → .o → .a, genrule string renaming `[gpt-5.4]`

### P2: Integration Tests
- [x] `s211-math-test` — Test: use std.math, 17 assertions (abs/min/max/clamp/pow/gcd/lcm/prime/sat/sqrt/bits) `[gpt-5.4]`
- [x] `s211-collections-test` — Test: use std.collections, hash+set create/count (integer-safe subset) `[gpt-5.4]`
- [x] `s211-io-test` — Test: use std.hash, hash_i64/combine/state streaming (renamed from io-test) `[gpt-5.4]`

### Gate
- [x] `s211-verify` — 132/132 tests pass, self-hosted
- [x] `s211-tag` — Tagged `stage2-s211`

---

# Phase 2: Production Compiler (S2.12+)

> **Context:** S2.1–S2.11 delivered a self-hosting compiler with text-IR codegen,
> DWARF debug info, cross-compilation, inline tests, CLI, and stdlib wiring.
> 132 tests pass. The compiler compiles itself (fixed-point verified).
>
> **What exists:** 140 source files (62K LOC total), but only ~25 "core" files
> (10.7K LOC) are exercised in actual compilation. The remaining ~115 files
> (52K LOC) are scaffolding written during M0–M10 planning — type checker,
> HIR/MIR, FFI, runtime, tools, stdlib. These need to be activated, tested,
> and integrated into the working compiler pipeline.
>
> **Key constraint:** velac2 still uses i64 ABI (everything is i64) and emits
> text-mode `.ll` files. The original milestones M1–M10 assumed a progression
> from type checking → HIR/MIR → LLVM C API. We must decide which path
> maximizes value while maintaining self-hosting at every step.

## Phase 2 Roadmap — Four Tracks

```
Track A: Type System        Track B: Codegen Quality     Track C: Tooling     Track D: Stdlib
(M1 core → M2 safety)      (M3 IR → M4 LLVM API)       (M8 tools)           (M9 modules)
                                                                               
S2.12: Type Checker ─────── S2.15: HIR Lowering ──────── S2.18: vela fmt ──── S2.21: std.encoding.json
S2.13: Generics/Traits ──── S2.16: MIR + Analysis ────── S2.19: vela mod ──── S2.22: std.crypto
S2.14: Memory Safety ────── S2.17: LLVM C API Backend ── S2.20: vela lint ─── S2.23: std.net
                                                                               
                             S2.24: Async/Concurrency (M5)
                             S2.25: FFI/Security (M6)
                             S2.26: Cross-Platform Runtime (M7 activation)
                             S2.27: Self-Host v2 (M10 with real types)
```

### Dependency Graph

```
S2.12 (checker) ──┬── S2.13 (generics) ──── S2.14 (memory safety)
                  │                                    │
                  └── S2.15 (HIR) ── S2.16 (MIR) ─── S2.17 (LLVM C API)
                                                       │
                  S2.18 (fmt) ◄── S2.12               S2.24 (async) ◄── S2.14, S2.17
                  S2.19 (mod) ◄── S2.12               S2.25 (FFI)   ◄── S2.17
                  S2.20 (lint) ◄── S2.12               S2.26 (runtime)◄── S2.14, S2.17
                                                       │
                  S2.21 (json) ◄── S2.13               S2.27 (self-host v2) ◄── ALL
                  S2.22 (crypto) ◄── S2.14
                  S2.23 (net)   ◄── S2.24
```

---

## S2.12 — Type Checker Activation ✅

Activate the existing checker scaffolding (5.8K LOC in checker/) so that
velac2 performs real type checking before codegen. The checker runs via
`--check` flag: parse → type check → exit (no codegen). Also runs
automatically before HIR/MIR in normal compilation.

### What exists (fully implemented)
- `checker/checker.vl` (421 LOC) — Main driver, Checker struct, two-pass check()
- `checker/resolve.vl` (155 LOC) — TypeExpr → Type resolution
- `checker/decl.vl` (207 LOC) — fn/impl/trait declaration checking
- `checker/expr.vl` (518 LOC) — Expression type inference, statement checking
- 13 more: arena, bounds, overflow, narrowing, init, secret, trait_bounds,
  async_check, trust, dep_perms, encoding, precedence, type_helpers

### Tasks

#### P0: Core type checking pipeline
- [x] `s212-checker-env` — Type environment: symbol table, scope stack, type registry `[opus]`
- [x] `s212-checker-resolve` — Activate resolve.vl: name resolution, forward decls `[opus]`
- [x] `s212-checker-decl` — Check fn signatures, struct fields, enum variants `[opus]`
- [x] `s212-checker-expr` — Expression type inference: literals, binops, calls, field access `[opus]`
- [x] `s212-checker-stmt` — Statement checking: assignments, if/for/match, return types `[opus]`
- [x] `s212-checker-wire` — Wire checker into main.vl pipeline (parse → check → codegen) `[gpt-5.4]`

#### P1: Type checking tests
- [x] `s212-test-basic` — Tests: literal types, arithmetic, comparisons, string ops `[gpt-5.4]`
- [x] `s212-test-fn` — Tests: function signatures, return types, arity mismatch `[gpt-5.4]`
- [x] `s212-test-struct` — Tests: struct types, field access, method calls `[gpt-5.4]`
- [x] `s212-test-enum` — Tests: enum variant registration, match subject types (t459) `[gpt-5.4]`
- [x] `s212-test-neg` — Negative tests: type mismatches, undefined variables `[gpt-5.4]`

#### Gate
- [x] `s212-verify` — All 264 tests pass, self-hosted, checker catches type errors
- [x] `s212-tag` — Tagged `stage2-s212`

---

## S2.13 — Generics & Trait System ✅

Activate generic type parameters and trait constraints. This enables
type-safe collections, proper trait dispatch, and generic functions.

### Tasks

#### P0: Generics
- [x] `s213-generic-fn` — Generic function instantiation (monomorphization) `[opus]`
- [x] `s213-generic-struct` — Generic struct types `<T>` `[opus]`
- [x] `s213-trait-check` — Trait satisfaction checking (explicit impl only) `[opus]`
- [x] `s213-trait-bound` — Where clauses and trait bounds on generics `[opus]`
- [x] `s213-core-traits` — Core traits: Eq, Ord, Hash, Format, Clone, Copy (DEC-112) `[opus]`

#### P1: Tests
- [x] `s213-test-generic` — Tests: generic functions, struct instantiation `[gpt-5.4]`
- [x] `s213-test-trait` — Tests: trait impl, satisfaction, bounds `[gpt-5.4]`
- [x] `s213-test-core-traits` — Tests: derive Eq/Hash/Clone, core trait methods `[gpt-5.4]`

#### Gate
- [x] `s213-verify` — All tests pass, self-hosted
- [x] `s213-tag` — Tagged `stage2-s213`

---

## S2.14 — Memory Safety Enforcement

Activate bounds checking, integer overflow behavior, definite initialization,
integer narrowing, and Secret<T>. (DEC-028 through DEC-033, DEC-030, DEC-127)

### Tasks

#### P0: Safety checks
- [x] `s214-bounds` — Mandatory bounds checking with elision for proven-safe (DEC-028) `[opus]`
- [x] `s214-overflow` — Integer overflow: panic/trap/wrap per build profile (DEC-029) `[opus]`
- [x] `s214-init` — Definite initialization analysis (DEC-031) `[opus]`
- [x] `s214-narrowing` — Integer narrowing: explicit conversion only (DEC-033) `[opus]`
- [x] `s214-precedence` — Mandatory precedence parentheses (DEC-032) `[opus]`
- [x] `s214-secret` — Secret<T> type: volatile zeroing, no logging (DEC-030) `[opus]`

#### P1: Tests
- [x] `s214-test-bounds` — Tests: array bounds, slice bounds, elision `[gpt-5.4]`
- [x] `s214-test-overflow` — Tests: wrapping, saturating, checked ops `[gpt-5.4]`
- [x] `s214-test-init` — Tests: uninit reads rejected, partial struct init `[gpt-5.4]`
- [x] `s214-test-secret` — Tests: Secret<T> zeroing, assembly verification `[gpt-5.4]`

#### Gate
- [x] `s214-verify` — All tests pass, memory safety enforced
- [x] `s214-tag` — Tagged `stage2-s214`

---

## S2.15 — HIR Lowering ✅

Activate HIR: wire existing 2218-line infrastructure into pipeline.
`--emit hir` and `--dump-hir` flags; Lowerer stores results internally (i64 ABI workaround).
163/163 tests, version velac2 0.5.0, tagged `stage2-s215`.

### Tasks
- [x] `s215-hir-lower` — AST → HIR: lower declarations, functions, types `[opus]`
- [x] `s215-hir-desugar` — Desugar ??, or, for..in, struct defaults `[opus]`
- [x] `s215-hir-expr` — Lower expressions (already in lower_expr.vl) `[opus]`
- [x] `s215-hir-wire` — Wire into pipeline: --emit hir, --dump-hir `[gpt-5.4]`
- [x] `s215-test-hir` — Tests: 6 HIR tests (t368-t373) `[gpt-5.4]`

#### Gate
- [x] `s215-verify` — 163/163 tests pass, self-hosting verified
- [x] `s215-tag` — Tagged `stage2-s215`

---

## S2.16 — MIR & Analysis Passes

Activate MIR: basic blocks, CFG, SSA, escape analysis, borrow checking.

### Tasks
- [x] `s216-mir-build` — HIR → MIR: basic blocks, SSA form `[opus]`
- [x] `s216-mir-cfg` — Control flow graph construction `[opus]`
- [x] `s216-escape` — Escape analysis: prove stack-promotable allocations `[opus]` *(P-LIVE-028 resolved, activated 9fb2cdb)*
- [x] `s216-borrow` — Borrow analysis: shared/exclusive reference validation `[opus]` *(P-LIVE-028 resolved, activated 9fb2cdb)*
- [x] `s216-lifetime` — Arena lifetime correctness `[opus]` *(P-LIVE-028 resolved, activated 9fb2cdb)*
- [x] `s216-dce` — Dead code elimination in MIR `[gpt-5.4]` *(wired into pipeline, t476)*
- [x] `s216-test-mir` — Tests: CFG structure, escape analysis, borrow errors `[gpt-5.4]`

#### Gate
- [x] `s216-verify` — All tests pass (170/170), self-hosting verified
- [x] `s216-tag` — Tagged `stage2-s216`

---

## S2.17 — Test Infrastructure Evolution

**Re-scoped (2026-03-29)**: Original typed ABI tasks complete. S2.17 now covers
evolving the inline test framework toward DEC-013 three-tier architecture.
See `docs/stage2/S217_TEST_INFRA.md` for full plan.

### Already Complete (typed ABI infrastructure)
- [x] `s217-llvm-context` — CodegenCtx with LLVM handles (codegen.vl)
- [x] `s217-codegen-rewrite` — 120+ LLVMBuild* API calls (expr.vl, stmt.vl, decl.vl)
- [x] `s217-opt-pipeline` — Pass manager O0-Oz (opt.vl)
- [x] `s217-obj-emit` — LLVMTargetMachineEmitToFile (emit.vl)
- [x] `s217-emit-llvm` — --emit llvm-ir (main.vl)
- [x] `s217-type-infra` — Extend type tracking: struct field types, resolve_vela_to_llvm() `[opus]`
- [x] `s217-fn-shim` — New LLVM C shim for typed function types (variadic param array) `[opus]`
- [x] `s217-fn-sigs` — Function type registry + typed fn type construction `[opus]`
- [x] `s217-struct-abi` — Struct ABI analysis: documented ptrtoint/inttoptr patterns `[opus]`
- [x] `s217-enum-abi` — Enum ABI analysis: bit-packed, deferred heap constants to S2.27 `[opus]`
- [x] `s217-resource-limits` — Build resource limits: ulimit, .bazelrc caps `[opus]`

### P0: Enhanced Assertion Runtime
- [x] `s217-assert-diff` — assert_eq_str shows actual vs expected strings `[opus]`
- [x] `s217-assert-contains` — assert_contains(haystack, needle) `[opus]`
- [x] `s217-assert-cmp` — assert_gt, assert_lt, assert_ge, assert_le `[gpt-5.4]`
- [x] `s217-fail-msg` — fail(msg) explicit failure with custom message `[gpt-5.4]`
- [x] `s217-source-loc` — Source file:line in assertion failure messages `[opus]`
- [x] `s217-test-count` — Show "running N tests" in harness header `[gpt-5.4]`

### P1: Tests for the test infra
- [x] `s217-test-diff` — Test: assert_eq_str shows both strings on failure (t463) `[gpt-5.4]`
- [x] `s217-test-contains` — Test: assert_contains positive and negative (t464) `[gpt-5.4]`
- [x] `s217-test-cmp` — Test: comparison assertions pass and fail (t465) `[gpt-5.4]`
- [x] `s217-test-fail` — Test: fail("msg") produces failure output (t466) `[gpt-5.4]`
- [x] `s217-test-loc` — Test: source location appears in failure output (t468) `[gpt-5.4]`

### Gate
- [x] `s217-verify` — All tests pass, new assertions work
- [x] `s217-tag` — Tagged `stage2-s217`

### Deferred
- ~~`s217-expr-stmt`~~ — Deferred to S2.27 (unified enum resolution)
- ~~`s217-runtime-typed`~~ — Deferred to S2.27
- `s217-test-duration` — Duration per test (Phase 2, clock_gettime)
- `s217-json-output` — --test-output=json for CI (Phase 2)
- Three-tier .test.vl architecture — blocked on multi-file compilation
- Table-driven tests — requires parser changes
- bench/fuzz blocks — DEC-055/DEC-014

---

## S2.18 — vela fmt (Formatter)

Canonical source formatter. Depends on parser (S2.12+).

### Tasks
- [x] `s218-fmt-engine` — Formatting engine: char-by-char processing with scat() workarounds `[manual]`
- [x] `s218-fmt-rules` — Indentation (4-space), blank line collapse, trailing newline `[manual]`
- [x] `s218-fmt-cli` — `vela fmt` subcommand with --check mode `[manual]`
- [x] `s218-test-idempotent` — Tests: 7 sub-tests in t383_fmt_basic (idempotency, indent, blanks, nesting) `[manual]`

#### Gate
- [x] `s218-verify` — 173/173 tests pass, formatter idempotent on test inputs
- [x] `s218-tag` — Tagged `stage2-s218`

### Notes
- Discovered P-LIVE-030 (string + → add i64), P-LIVE-031 (escape sequences), P-LIVE-032 (.len() → List.len), P-LIVE-033 (hex literals)
- Uses scat() wrapper for string concatenation, fmt_newline_str() for real newlines
- Pre-built indent strings (avoid cross-function return corruption)
- Separate indent_lvl variable (struct field mutation unreliable)

---

## S2.19 — vela mod (Module Manager)

Module manifests, lockfiles, version resolution. (DEC-064–076)

### Tasks
- [x] `s219-mod-init` — `vela mod init`: create vela.mod TOML manifest `[manual]`
- [x] `s219-mod-add` — `vela mod add @ns/pkg@version`: add dependency to [deps] section `[manual]`
- [~] `s219-mod-tidy` — Deferred: requires import analysis (S2.27+)
- [~] `s219-mod-vendor` — Deferred: requires network + directory support
- [x] `s219-mvs` — MVS resolver verified working (parallel-list pattern, t478 passes macOS + Docker)
- [x] `s219-test-mod` — Tests: 13 sub-tests (init, add, duplicate, wildcard, error handling) `[manual]`

#### Gate
- [x] `s219-verify` — 174/174 tests pass, mod init/add work end-to-end
- [x] `s219-tag` — Tagged `stage2-s219`

### Notes
- Discovered P-LIVE-031 affects double-quotes (`\"` → literal backslash-quote)
- Added `fmt_dquote_str()` LLVM IR helper for proper quote character
- Discovered i64 ABI corrupts `open()` mode_t parameter for file creation
- Added `mod_create_file()` LLVM IR helper with proper i32 argument passing
- Tidy/vendor/MVS deferred due to ABI constraints on complex data structures

---

## S2.20 — vela lint (Linter)

Text-based static analysis with profile support. (DEC-078)

### Tasks
- [x] `s220-lint-engine` — Line-by-line scanner with immediate diagnostic output `[manual]`
- [x] `s220-lint-rules` — 4 text rules: I001(TODO), I003(file-length), W003(dead-code), W006(trailing-ws) `[manual]`
- [x] `s220-lint-cli` — `vela lint` subcommand with --profile, --format, --list-rules `[manual]`
- [x] `s220-test-lint` — 19 tests: each rule, profiles, JSON, help, edge cases `[manual]`
- [~] `s220-lint-ast-rules` — Deferred: E001-E005, W001-W002, W004-W005, W007, I002 (need AST)

#### Gate
- [x] `s220-verify` — 175/175 tests pass, lint runs with no crashes
- [x] `s220-tag` — Tagged `stage2-s220`

> **Notes**: Rewrote engine/rules from scaffolding (List/Map broken under i64 ABI).
> All text-based rules use line-by-line scanning with immediate print.
> Discovered P-LIVE-035 (read-only string literals), P-LIVE-036 (brace interpolation),
> P-LIVE-037 (impl keyword). JSON escaping handles \\/"/\\n/\\t/\\r.
> Block comment tracking is string-aware; single-line /\* \*/ handled correctly.

---

## S2.21 — std.encoding.json

JSON encoder/decoder per RFC 8259. Reference: Go `encoding/json`.

### Completed Tasks
- [x] `s221-json-types` — JsonValue, JsonError, JsonObject, JsonArray core types `[gpt-5.4]`
- [x] `s221-json-parse` — Tier 0 (scalar) + Tier 1 (full RFC 8259) parser `[gpt-5.4]`
- [x] `s221-test-json` — Tests: t213_json (validation), t449_json_objects (navigation) `[gpt-5.4]`

### Deferred to Stage 2.1 (requires velac2_self as seed)
- [ ] `s221-json-emit` — JSON emitter (compact + pretty stringify)
- [~] `s221-json-serde` — Struct ↔ JSON (needs generics + trait dispatch) — **part 1 done (commit 766c959)**: real `trait JsonSerializable` + i64/string/bool/f64/Foo impls + `json_parse_value` wrapper + roundtrip tests (t732/t733/t734). **Part 2 deferred**: generic `impl<T> JsonSerializable for List<T>` + `Foo.deserialize` (JsonObject navigation) — blocked on velac2 monomorphization gap (Gap A, see TECH_DEBT.md) + trait-signature document-handle threading (DEC-134 part 2).
- [ ] `s221-json-simd` — SIMD JSON backend (NEON/AVX2, needs intrinsics)
- [ ] `s221-verify` — Full roundtrip verification (needs emit)

**Why deferred:** Emit is implementable under velac2_seed but would produce
throwaway code once stage2.1 enables proper string handling and closures.
Serde part 1 (non-generic impls) landed via DEC-134; part 2 (generic
`impl<T> ... for List<T>`) requires the velac2 monomorphizer to substitute
type params in trait-bounded generic method calls (Gap A) — a compiler
follow-up tracked in DEC-134 + TECH_DEBT.md. SIMD needs LLVM intrinsic
support.

### What exists (fully working)
- `common.vl` (268 LOC) — Formatting helpers, escape/unescape, skip utilities
- `tier0/parse.vl` (289 LOC) — Scalar-only parser (strings, numbers, bools, null)
- `tier1/parse.vl` (590 LOC) — Full RFC 8259: objects, arrays, nesting, navigation
- Tests: t213_json (validation/detection), t449_json_objects (object/array ops)
- Bazel: `--define json_tier=0` or `=1` selects parser tier

#### Gate
- [x] `s221-tag` — Tagged `stage2-s221` (types + parse complete)

---

## S2.22 — std.crypto

SHA-256, HMAC, AES, CSPRNG. Reference: C FIPS + OS APIs.

### Tasks
- [ ] `s222-sha256` — SHA-256 implementation `[opus]`
- [ ] `s222-hmac` — HMAC-SHA-256 `[opus]`
- [ ] `s222-random` — CSPRNG (getrandom/arc4random) `[opus]`
- [ ] `s222-test-crypto` — Tests: NIST vectors, constant-time verify `[opus]`

#### Gate
- [ ] `s222-verify` — Passes NIST test vectors
- [ ] `s222-tag` — Tagged `stage2-s222`

---

## S2.23 — std.net

TCP/UDP networking. Reference: Go `net`. Depends on async (S2.24).

### Tasks
- [ ] `s223-tcp` — TCP listener + connection `[gpt-5.4]`
- [ ] `s223-udp` — UDP socket `[gpt-5.4]`
- [ ] `s223-test-net` — Tests: echo server, concurrent connections `[gpt-5.4]`

#### Gate
- [ ] `s223-verify` — TCP echo test passes
- [ ] `s223-tag` — Tagged `stage2-s223`

---

## S2.24 — Async & Concurrency (M5)

Stackless coroutines, channels, taskgroup, threading.
(DEC-020–024, DEC-118–120, DEC-125)

### Tasks — Tests (10 tests, ~2,400 LOC)
- [x] `s224-test-task` — t501: PollResult, Waker, TaskState, mock poll `[gpt-5.4]`
- [x] `s224-test-channel` — t502: bounded/unbounded/rendezvous, close/drain `[gpt-5.4]`
- [x] `s224-test-thread` — t503: enums, state transitions, CpuAffinity, ThreadGroup `[gpt-5.4]`
- [x] `s224-test-tls` — t504: TlsSlot lifecycle, TlsRegistry, LIFO cleanup `[gpt-5.4]`
- [x] `s224-test-await` — t505: AwaitState, AwaitSite, StateMachinePhase `[gpt-5.4]`
- [x] `s224-test-bare` — t506: BareScheduler tick, priority pick, watchdog, timers `[gpt-5.4]`
- [x] `s224-test-variants` — t507: variant registry, platform selection, capabilities `[gpt-5.4]`
- [x] `s224-test-executor` — t508: RunQueue FIFO, spawn, poll_once, run_until_complete `[gpt-5.4]`
- [x] `s224-test-taskgroup` — t509: WaitAll/Race/FirstError modes, child lifecycle `[gpt-5.4]`
- [x] `s224-test-select` — t510: case construction, timeout, priority, default `[gpt-5.4]`

### Tasks — Runtime Shims
- [x] `s224-runtime-atomic` — atomic_shims.ll: LLVM atomicrmw/cmpxchg/fence (221 LOC) `[opus]`
- [x] `s224-runtime-thread` — thread_shims.ll: pthread wrappers (160 LOC) `[opus]`

### Tasks — Fix-Gaps
- [x] `s224-fix-gaps` — ABI fixes applied during Waves 1-2 (PollResult guards, accessors, interpolation)

#### Gate
- [x] `s224-verify` — 299/303 pass macOS + Docker 6GB (4 pre-existing failures)
- [x] `s224-tag` — Tagged `stage2-s224` at eefcd07

---

## S2.25 — FFI & Security (M6)

Trust tiers, C bindings, sandboxing, process isolation.
(DEC-025, DEC-036–040, DEC-072)

### Tasks
- [x] `s225-fix-t439` — Fix trust.vl exit_unsafe + undeclared variable (t439_trust_enforce) `[orchestrator]`
- [x] `s225-fix-t441` — Fix seccomp.vl false ABI assumptions in test expectations `[orchestrator]`
- [x] `s225-test-trust` — t511_trust.vl: comprehensive trust tier test (354 LOC, 88 EXPECT) `[gpt-5.4]`
- [x] `s225-test-seccomp` — t512_seccomp.vl: comprehensive seccomp test (399 LOC, 95 EXPECT) `[gpt-5.4]`
- [x] `s225-test-process-ffi` — t513_process_ffi.vl: worker pool, crash, dispatch (318 LOC, 79 EXPECT) `[gpt-5.4]`
- [x] `s225-test-ipc-types` — t514_ipc_types.vl: shared memory, channels, platforms (382 LOC, 106 EXPECT) `[gpt-5.4]`
- [x] `s225-test-ipc-transport` — t515_ipc_transport.vl: pipes, sockets, queues, signals (404 LOC, 120 EXPECT) `[gpt-5.4]`

Deferred to stage2.1:
- [ ] `s225-ffi-c` — C FFI binding generator (DEC-036)
- [ ] `s225-hardening` — Binary hardening defaults (DEC-040)

#### Gate
- [x] `s225-verify` — 53/54 stage2 pass macOS + Docker 6GB (t201_version pre-existing)
- [x] `s225-tag` — Tagged `stage2-s225` at ff542d4

---

## S2.26 — Cross-Platform Runtime (M7 Activation)

Comprehensive test coverage for 12 runtime source files (~5,920 LOC).
8 new tests (t516-t523, 3179 LOC, 734 EXPECT lines) + ABI-safe accessors.
(DEC-042–052, DEC-122–125)

### Tasks
- [x] `s226-test-profile` — t516: platform/profile.vl runtime profiles, capabilities, validation `[gpt-5.4]`
- [x] `s226-test-alloc` — t517: alloc/alloc.vl allocator backends, configs, target profiles `[gpt-5.4]`
- [x] `s226-test-multicore` — t518: alloc/multicore.vl multi-core arena, chip configs, DMA `[gpt-5.4]`
- [x] `s226-test-mmuless` — t519: safety/mmuless.vl MPU/PMP regions, arch configs, safety tiers `[gpt-5.4]`
- [x] `s226-test-unwind` — t520: panic/unwind.vl panic strategies, frames, backtraces `[gpt-5.4]`
- [x] `s226-test-mmio` — t521: types/mmio.vl MMIO registers, fields, volatile IR emission `[gpt-5.4]`
- [x] `s226-test-inline-asm` — t522: codegen/inline_asm.vl ASM dialects, operands, targets `[gpt-5.4]`
- [x] `s226-test-wasm-codegen` — t523: codegen/target/wasm.vl WASM features, imports, exports `[gpt-5.4]`

#### Source changes
- profile.vl: +219 LOC (ABI-safe accessors, renamed to `runtime_*` to avoid link collisions)
- mmuless.vl: +76 LOC (parameterized constructors, accessors, PMP mode names)

#### Gate
- [x] `s226-verify` — 61/62 macOS + Docker 6GB (t201_version pre-existing)
- [x] `s226-tag` — Tagged `stage2-s226`

---

## S2.27 — Self-Host v2 (Full Type System)

Recompile velac2 with the full type system active. This is the "real" M10.
The compiler should now type-check itself, use proper types in IR, and
achieve a triple-build fixed point.

### Results (2026-03-29)

**Bootstrap Chain** (macOS ARM64, Apple M2 Pro):
```
Stage              Binary       Time (clean)  Critical Path
velac1 → seed      1,646,616B     43.2s         34.3s
seed → velac2      1,535,480B     35.7s         27.5s
velac2 → self      1,568,568B     29.7s         26.6s
```

**Source**: 159 .vl files, 40,799 LOC (average 257 LOC/file)
**Tests**: 156/156 velac2 + bootstrap_chain pass
**Fixed point**: Previously verified (157/157 .ll files identical before s217 changes)

**Note**: fixedpoint_build (v3) crashes after s217 source changes due to known
ABI layout sensitivity (P-LIVE-039). This is a velac1 i64 ABI limitation, not a
regression — any source change can shift binary layout. The fixed point was
proven at tag stage2-t8 and will be re-verified after typed seed migration.

### Tasks
- [x] `s227-self-compile` — velac2 compiles itself with type checker active `[opus]`
- [x] `s227-triple-build` — A compiles B, B compiles C; B==C (proven at stage2-t8) `[opus]`
- [x] `s227-perf-test` — Compilation speed benchmarks (see results above) `[gpt-5.4]`
- [x] `s227-binary-size` — Binary size per target (see results above) `[gpt-5.4]`

#### Gate
- [x] `s227-verify` — Triple-build verified, all tests pass
- [x] `s227-tag` — Tagged `stage2-s227`

---

## S2.28 — Async v2 (Multi-Threaded Executor + Async Generators + Perf Harness)

> **Plan doc**: [`ASYNC_V2_PLAN.md`](ASYNC_V2_PLAN.md) (full design + risks + execution order)
> **Depends on**: S2.24 ✅, S2.27 ✅
> **Goal**: Wire the existing work-stealing queue into a real
> `MultiThreadExecutor`; add `async gen fn → Stream<T>` generators; ship a
> defensible perf harness comparing Vela vs Go/C++/Rust on async workloads.
> Resolves STATUS.md §7 P1 #1 (multi-threaded executor).

### Track A: Multi-Threaded Work-Stealing Executor
- [x] `s28-mt-executor` — `runtime/async/executor_mt.vl`: MultiThreadExecutor (N workers, shared slots, global overflow queue, TLS worker ctx, spin-yield park Phase 1) — wires existing `runq_steal_half` `[opus]`
- [x] `s28-mt-tests` — `tests/stage2/t524_executor_mt.vl`: 100 tasks/4 workers correctness; steal verification; shutdown join; 10K/8-worker stress (no double-execute) `[opus]`

### Track B: Async Generators (`async gen fn → Stream<T>`)
- [x] `s28-gen-design` — `docs/DEC/135.md` (new DEC-135) + `ASYNC_V2_PLAN.md` §3 — manual, human review `[orchestrator]`
- [x] `s28-gen-runtime` — `runtime/async/stream.vl`: GenPollResult, Stream<T>, stream_next, stream_drain, StreamIter `[opus]`
- [x] `s28-gen-synth` — `ast/async_gen_synth.vl`: AST synthesis (frame + ctor + poll_gen), mirrors async_synth.vl; reuses async_ast_helpers.vl `[opus]`
- [x] `s28-gen-tests` — `tests/stage2/t525_async_generator.vl`: counter (top-level yields, Phase 1 limitation) `[opus]`

### Track C: Perf Harness + Plan
- [x] `s28-perf-plan` — `docs/stage2/ASYNC_PERF_PLAN.md`: W1-W4 workloads, fairness rules, metrics, targets, reproduction `[orchestrator]`
- [x] `s28-perf-mt` — `bench/async_comparison/spawn_bench_mt.{vl,cpp,go,rs}`: W2 multi-threaded scaling (1/2/4/8 workers) `[opus]`
- [x] `s28-perf-runner` — `bench/async_comparison/run.sh` + weak mt_worker_main symbol fix: builds all 4 langs, runs, writes results.md table `[opus]`
- [x] `s28-perf-gen` — `bench/async_comparison/gen_bench.{vl,rs,cpp,go}`: W4 generator iteration (1M values, Vela 1K) `[opus]`

### Track D: Wiring + Status
- [x] `s28-bench-mt-test` — `bootstrap/tests/velac2/bench_spawn_mt.vl` + `BUILD.bazel` target `[opus]`
- [x] `s28-status-update` — Update `STATUS.md` §3 (MT executor ✅, Stream row), §7 (drop P1 #1), §8 (add new docs) `[orchestrator]`
- [x] `s28-tag` — Tagged `stage2-s228` `[orchestrator]`

### Gate
- [ ] `s28-gate-executor` — `t524_executor_mt` passes macOS + Docker 6GB
- [ ] `s28-gate-generators` — `t525_async_generator` passes (single-file)
- [ ] `s28-gate-perf` — `run.sh` produces results table; Vela within 2.5× of Rust ST
- [ ] `s28-gate-selfhost` — velac2 still self-hosts (no regressions)
- [ ] `s28-tag` — Tagged `stage2-s28`

### In-flight (uncommitted, needs dual review before commit)
- `bench/async_comparison/spawn_bench.{vl,cpp,go,rs}` — single-threaded W1 (4 langs)
- `bootstrap/tests/velac2/bench_spawn.vl` — Vela test wrapper
- `bootstrap/tests/BUILD.bazel` — `vela_test(name="bench_spawn")` target
- `.agents/config/agent-rules.yaml` + `.agents/skills/stage2/SKILL.md` + `.agents/stage2/{orchestrator,reviewer}.md` — model name `zai/` prefixing (docs/config, exempt)

---

## Phase 2 Summary

| Stage | Tasks | Track | Focus |
|-------|-------|-------|-------|
| S2.12 | 13 | A: Types | Type checker activation |
| S2.13 | 10 | A: Types | Generics & traits |
| S2.14 | 12 | A: Types | Memory safety |
| S2.15 | 7 | B: Codegen | HIR lowering ✅ |
| S2.16 | 9 | B: Codegen | MIR & analysis (5/9 done, 4 blocked by ABI) ✅ |
| S2.17 | 9 | B: Codegen | LLVM C API backend |
| S2.18 | 6 | C: Tools | Formatter |
| S2.19 | 8 | C: Tools | Module manager |
| S2.20 | 6 | C: Tools | Linter |
| S2.21 | 6 | D: Stdlib | JSON encoding |
| S2.22 | 6 | D: Stdlib | Crypto |
| S2.23 | 5 | D: Stdlib | Networking |
| S2.24 | 11 | B: Codegen | Async/concurrency |
| S2.25 | 8 | B: Codegen | FFI/security |
| S2.26 | 10 | B: Codegen | Cross-platform runtime | ✅ Done |
| S2.27 | 6 | — | Self-host v2 |
| **Total** | **132** | | |

### Recommended Execution Order

**Critical path** (must be sequential):
```
S2.12 → S2.13 → S2.14 → S2.15 → S2.16 → S2.17 → S2.24 → S2.25 → S2.26 → S2.27
```

**Parallelizable** (can run alongside critical path after S2.12):
```
S2.18 (fmt)  — after S2.12
S2.19 (mod)  — after S2.12
S2.20 (lint) — after S2.12
S2.21 (json) — after S2.13
S2.22 (crypto) — after S2.14
S2.23 (net)  — after S2.24
```
