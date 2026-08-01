# Stage2 Self-Host Completion Roadmap

> Created: 2026-03-18
> Last updated: 2026-07-21 (seedless bootstrap — frozen seed removed)
> Base tag: stage2-d4-mir-fix (96dfb31)
>
> **Current status:** The seedless bootstrap is complete. `compiler_ll` and
> `stdlib_ll_raw` are compiled by `velac2_bootstrap` (bridge codegen,
> velac1-compiled) — no frozen seed. The `seed/` directory and `velac2_frozen`
> target are deleted (commit `d8b5e5f`). See [`STATUS.md`](STATUS.md) for
> current state. The chain diagrams below referencing `velac2_frozen` and
> `seed/*.ll` are historical; the live chain is
> `velac0 → velac1 → velac2_bootstrap → velac2 → velac2_self`.

## Current State

| Metric | Value |
|--------|-------|
| Source files | 153 .vl, 9 .ll runtime |
| Source LOC | ~67K (.vl only) |
| Test files | 118 (velac2/) |
| Test count | 233 all pass (macOS), 208/215 Docker (7 pre-existing platform) |
| Pitfalls total | 43 (P-LIVE-001–043) |
| Pitfalls resolved | 29 |
| Pitfalls open | 1 (seed/bridge ABI layout sensitivity class) |
| P-LINUX issues | 0 open (P-LINUX-002 resolved by typed ABI default) |
| Self-host | ✅ velac2 compiles itself (typed ABI default) |
| Triple build | ✅ 153/153 .ll identical |
| HIR validation | ✅ 153/153 files pass `--hir` |
| MIR analysis | ✅ 153/153 files pass `--mir` (macOS) |
| MIR analysis | ✅ 153/153 files pass `--mir` (Linux ARM64) |

### Bootstrap Chain

```
Default build (post Stage 2.1):
velac2_frozen (seed/*.ll) → velac2 → velac2_self
                              ↑ typed ABI default (00d1105)

bootstrap_chain test (full boot verification):
velac0 (Go) → velac1 → velac2_seed → velac2 → velac2_self
```

---

## Tier 1 — Bootstrap Critical Path

These tasks are **required** for a production-ready self-hosted compiler.
Must be done sequentially (each depends on the previous).

### T.4: Triple Build Verification ✅
- [x] Add `velac2_v3` Bazel target (velac2_self compiles itself again)
- [x] Verify `velac2_self == velac2_v3` (byte-identical fixed point)
- [x] 151/151 .ll files identical — fixed point proven
- [x] Run on Docker Linux ARM64 (cross-platform verification)
  - velac2 + velac2_self build ✅, bootstrap_chain 5/5 compilers ✅
  - stage0+stage1: 40/40 tests pass ✅
  - velac2/stage2 test binaries: blocked by pre-existing linker issue
    (debug_shims.ll references LLVM-C debug APIs unresolvable on Linux;
    macOS masks this with `-Wl,-undefined,dynamic_lookup`)
- [x] Document any non-determinism sources and fix them
- **Commit**: 16d636d
- **Depends on**: T.3 ✅ (typed ABI self-host)
- **Blocks**: T.7
- **Risk**: ~~MEDIUM~~ RESOLVED

### T.6: Seed Refresh ✅
- [x] Freeze current typed-ABI `src/` into `seed/` snapshot (103/138 files)
- [x] Verify velac1 can compile the refreshed seed
- [x] Run full test suite with refreshed seed (210/211 pass, 1 pre-existing MIR)
- [x] Bootstrap chain verified (velac2_seed → velac2 → velac2_self)
- [x] velac2_seed MD5 changed: f59517d → 15adfc3
- **Depends on**: nothing
- **Risk**: ~~HIGH~~ RESOLVED (incremental approach)
- **Note**: 13 files could NOT be updated (6 depend on type_helpers.vl, 4 codegen
  core files crash from layout shift, 1 types.vl, 1 mir/builder.vl, main.vl).
  15 new files in src/ not added to seed. Full refresh blocked on typed ABI pipeline.
  **See S2.28 below** — resolved all but 9 codegen/main files.
- **Commit**: 7a69b9e

### S2.28: Seed Unification ✅ (partial — 9 files remaining)
- [x] P1: Fix velac0 cross-module constant handling (21f6f34)
- [x] P2: Rebuild velac1 with const fix
- [x] P2b: Port UseDecl const handling to velac1 codegen + parser (2c9259a)
  - `__is_screaming_case()`, module_const_names, Pass 1b UseDecl+Fn processing
  - Parser: `pub const NAME = EXPR` → synthesized Decl.Fn with ret_type i64
- [x] P3: Add 11 missing files to seed/ (0c8872f)
  - checker/type_helpers.vl, mir/gen_kill.vl, mir/passes.vl, stdlib/, tools/
- [x] P4 Batch 1+2: Sync 8 files — mir/mir.vl, mir/builder_expr.vl, 6 checker files (9119c1b)
  - Enabled by P1+P2b cross-module constant fix (TYPE_VOID, TYPE_I64, etc.)
- [x] P4 Batch 3a: Sync mir/builder.vl — CFG analysis + pass wiring (cb95551)
- [ ] P4 Batch 3b: Sync codegen/*.vl + main.vl (9 files) — **BLOCKED**
- **Results**: 149/153 files identical (was 103/138 at T.6)
- **Remaining**: 4 divergent codegen files, 4 missing codegen files, 1 main.vl
- **Blocker**: velac1 string `==` semantics (D5 investigation, 2026-03-24).
  Root cause is NOT struct layout sensitivity (P-LIVE-039) or null LLVM Values.
  The actual issue: **velac1 compiles `a == b` for strings as `icmp eq i64`**
  (pointer comparison — always false for different string instances). The src/
  codegen files use `==` for all 300+ string comparisons in `lookup_sym`,
  `lookup_struct_llvm_type`, symbol scoping, etc. When compiled by velac1,
  these comparisons silently fail (always false), causing codegen_ident to
  return 0 (symbol not found), which propagates as null LLVM Value* to
  LLVMBuild* functions → segfault.

  **D5 fix attempt**: Modified velac1 to emit `str_eq()` calls for string `==`.
  The fix is semantically correct — `d5_const.vl` (const x=10; print_i64(x))
  produces correct output (`i64 10`) instead of broken output (`i64 0`). However,
  the fix simultaneously changes behavior of ~90 seed files synced in S2.28
  Batches 1-3 (checker files that also use `==` for strings). These files had
  silently broken `==` comparisons under old velac1 (always false → checker
  logic skipped); under new velac1, these comparisons now work (content
  comparison) → checker logic executes → changes velac2_seed's parser behavior
  → `for COND {}` loops parsed as `for ... in` → parse failures on src/ files.

  **Conclusion**: The velac1 string `==` fix is correct but introduces too many
  simultaneous behavioral changes. Fixing this requires either:
  1. Replacing `==` with `str_eq()` in ALL synced seed files (re-introduces
     divergence), or
  2. Fixing velac1 + fixing ALL resulting behavioral regressions (too complex),
     or
  3. Waiting for typed seed (velac2 compiles seed instead of velac1).

  **Decision**: Accept 9 divergent files. Defer to Phase 3 (typed seed).
- **Unblock path**: Typed seed — velac2 compiles seed instead of velac1.
  This eliminates the string `==` semantics gap entirely.
- **Commits**: 21f6f34, 2c9259a, 0c8872f, 9119c1b, cb95551
- **Depends on**: T.6 ✅
- **Blocks**: Nothing (remaining 9 files are nice-to-have; velac2 works without them)

### P-LIVE-042: Replace type_name Workarounds ✅
- [x] Replace `type_name()` with `types_equal()` in checker/expr.vl (9 sites)
  - [x] Return statement type checking
  - [x] VarDecl type annotation
  - [x] ConstDecl type annotation
  - [x] Logical AND operands
  - [x] Logical OR operands
  - [x] Binary operator operands
  - [x] Unary NOT, If condition, For condition (3 additional sites)
- [x] Verify 209/210 tests pass + self-compile
- **Commit**: 96d16a1
- **Depends on**: W3.4 ✅ (types_equal fix)

### P-LIVE-043: Wire Up Checker Functions ✅
- [x] Wire `check_narrowing_conversion()` into VarDecl/ConstDecl/Return
- [x] Wire `check_secret_method_call()` into Call expression dispatch
- [x] Remove unused `compatible()` import (dead code)
- [x] Update test expectations for simplified error messages
- [x] 210/210 tests pass, self-compile succeeds
- **Commit**: 0270a3d
- **Known future work**: Secret.new() type-level dispatch; int→f64 codegen (sitofp)

### T.8: Unblock Analysis Passes (B.3a-c) — ✅ DONE
- [x] Create passes.vl stub orchestrator (43 lines, getter API)
- [x] Wire mir_run_passes() into main.vl MIR phase
- [x] Remove dead code from builder.vl (MirBuilder.new, build_fn — 56 lines)
- [x] Implement gen/kill helpers (gen_kill.vl, 158 lines, by-value params)
- [x] Implement liveness fixed-point + dead block counting (passes.vl rewrite)
- [x] Add cfg_analyze_full() with reachable/RPO output params (cfg.vl)
- [x] Wire builder.vl → cfg_analyze_full → mir_run_passes_with_data
- [x] Verify passes run without crashing on velac2 source files
- [x] Add integration tests (t423, t424)
- [x] Wire borrow analysis (B.3a — ed84c84)
- [x] Wire escape analysis (B.3b — ed84c84)
- [x] Wire lifetime analysis (B.3c — ed84c84)
- **Commits**: ec77bcf (stub wiring), 83e84d9 (liveness + DCE), ed84c84 (B.3a-c diagnostics)
- **Note**: D4 MIR fix (95b1ec1) resolved the crash blocker. Analysis passes
  run on all 153 source files (macOS + Linux ARM64). P-LINUX-002 resolved by typed ABI.
- **Blocks**: None — B.3a-c COMPLETE

### B.4: Self-Host with HIR+MIR Enabled ✅
- [x] Fix cross-module for-loop struct field access in HIR lowerer
  - Root cause: `codegen_for_iter` registers loop vars without type
  - Fix: explicit getter calls + str_eq fallback scan
  - Result: 153/153 files pass `--hir` (was 52/153)
- [x] Fix checker/init.vl for-loop field access (same bug class)
- [x] HIR validation: 153/153 files pass with velac2 `--hir`
- [x] HIR validation: 153/153 files pass with velac2_self `--hir` (self-hosted)
- [x] MIR analysis verified on test files (12 MIR tests pass: t374-t380, t395-t396, t417, t423-t424)
- [x] Run full test suite: 215/215 pass
- [x] Triple build verification: selfcompile_ll == v3_ll (153/153 identical)
- [x] Bootstrap chain: PASSED
- [x] Tag `stage2-b4`
- [x] **MIR on source files: 153/153 pass** (macOS, was 17/153)
  - Fix 1: Enum tag reorder — safe variants at tag 0 (Constant, Unreachable, Deref)
  - Fix 2: Skip projection copy in build_field_access (i64 ABI struct return corruption)
  - Commit: 95b1ec1
- **Commits**: f67e44e (HIR fix), 7102840 (P-LIVE-040 workaround), 95b1ec1 (MIR null-tag fix)
- **P-LIVE-040 (CLI multi-flag crash)**: RESOLVED — `--hir --mir` stable (20/20, velac2 + velac2_self).
  P-LINUX-002 resolved by typed ABI default (00d1105) — 153/153 MIR on Docker.
  Remaining instability belongs to seed/bridge layout-sensitivity class (tracked separately).

### T.7: Production `vela` Binary ✅
- [x] Create `//bootstrap/stage2:vela` Bazel target (genrule copying velac2_self)
- [x] Add version string (`vela --version` → reports velac2 0.10.0)
- [x] Add install script (`scripts/install.sh` with workspace-root resolution)
- [x] Verify on macOS ARM64: 214/214 tests pass, toolchain_vela PASSED
- [x] Verify on Linux ARM64 (Docker): 203/214 pass
  - 4 build failures: 3 AVR (no toolchain), 1 --mir (P-LIVE-040, now resolved)
  - 7 runtime failures: i64 ABI, cross-compile, networking, repro (pre-existing)
  - Fix: debug_stubs.ll + platform-conditional linker flags
- **Commits**: 847d937 (vela binary), b922bbc (Linux linker fix)
- **Note**: Binary internally reports as "velac2" — will rename when typed seed
  eliminates i64 ABI risk of changing 50+ string literals in main.vl

---

## Tier 2 — Feature Tracks (parallelizable)

These are independent feature implementations. Can start after Tier 1
is stable, or in parallel if resources allow. Each track has its own
verification gate and git tag.

**Status key**: 🟢 Source = real implementation exists, 🟡 Tests = smoke tests
only (enum names / basic output), 🔴 Tests = no meaningful coverage,
⬜ Integration = not wired into compiler pipeline.

### S2.21: JSON + Encoding (std.encoding) — Source ✅, Tests 🟡
- [x] `s221-json-parse` — JSON parser (string, number, bool, type detection) — json.vl (459 LOC)
- [x] `s221-json-emit` — Formatters (string, number, bool, null, kv, object, array)
- [ ] `s221-json-serde` — Struct ↔ JSON via traits — **NOT IMPLEMENTED** (no trait-based serde)
- [ ] `s221-json-nested` — Nested object/array parsing — **NOT IMPLEMENTED** (flat values only)
- [x] `s221-encoding-base64` — RFC 4648 base64 encode/decode — base64.vl (344 LOC)
- [x] `s221-encoding-hex` — Hex encode/decode with dump — hex.vl (334 LOC)
- [x] `s221-encoding-toml` — TOML parsing/formatting — toml.vl (500 LOC)
- [x] `s221-encoding-protobuf` — Protobuf varint/zigzag/fixed — protobuf.vl (478 LOC)
- [x] `s221-inline-tests` — 30+ inline `test` blocks in json.vl — **REAL tests, good coverage**
- [🟡] `s221-test-json` — t213_json: smoke test only (validate_string + detect_type)
- [ ] `s221-test-deep` — Missing: roundtrip, edge cases, RFC conformance, nested parsing
- [ ] `s221-verify` — Pending deep test coverage
- [ ] `s221-tag` — Tag stage2-s221
- **Commit**: 5efc031 (M9 batch 3-4)
- **DECs**: DEC-052 (serialization)
- **Gap**: No streaming parser, no nested object/array support, no serde traits.
  Inline tests are good but t213_json is a minimal smoke test.

### S2.22: Crypto (std.crypto) — Source ✅, Tests 🟡
- [x] `s222-hash` — FNV-1a 4-lane hash (64-char hex) — crypto.vl (494 LOC)
- [ ] `s222-sha256` — SHA-256 — **NOT IMPLEMENTED** (uses FNV-1a, NOT cryptographic)
- [x] `s222-hmac` — Hash-MAC (FNV-1a based, NOT HMAC-SHA-256)
- [x] `s222-prng` — LCG PRNG (NOT CSPRNG — uses linear congruential generator)
- [x] `s222-constant-time` — Constant-time compare + branchless select (real)
- [x] `s222-hex` — Hex encode/decode
- [x] `s222-kdf` — Key derivation (FNV-1a based)
- [🟡] `s222-test-crypto` — t219_crypto: smoke test (hash output + basic ops)
- [ ] `s222-test-vectors` — Missing: NIST test vectors, edge cases
- [ ] `s222-verify` — Pending real crypto implementation
- [ ] `s222-tag` — Tag stage2-s222
- **Commit**: 5efc031 (M9 batch 3-4)
- **DECs**: DEC-030 (Secret<T>), DEC-036 (hardening)
- **Gap**: NO real cryptography. All hash functions use FNV-1a (non-cryptographic).
  PRNG is LCG (predictable). Constant-time ops are real but untested at IR level.
  Comments say "NOT cryptographic — use for fingerprinting only."

### S2.25: Security (FFI + Trust + Sandbox) — Source ✅, Tests 🔴
- [x] `s225-trust-src` — Trust checker with state machine — checker/trust.vl (518 LOC)
  - Real: TrustChecker with enter/exit function/block, check_call, check_ffi_call,
    check_syscall, check_internal_op, violation tracking
- [x] `s225-ffi-src` — FFI infrastructure — ffi/*.vl (5 files, 2283 LOC)
  - Real: calling conventions (9 types), C type layout, boundary checks, capability validation
  - Scaffold: llvm_bind.vl (363 LOC) is just declaration constants
- [x] `s225-sandbox-src` — Sandbox tool — tools/codegen/sandbox.vl (525 LOC)
  - Real: profile management, JSON config, path matching, validation
- [x] `s225-process-iso-src` — Process isolation — runtime/security/process_ffi.vl (526 LOC)
  - Real: worker pool init, idle worker search, mark busy/crashed, crash recovery
  - Missing: actual fork/exec, SIGCHLD, IPC buffer creation
- [x] `s225-hardening-src` — Binary hardening — codegen/hardening.vl (507 LOC)
  - Real: platform-aware flag selection, PIE/CFI/canary feature set
  - Missing: actual LLVM IR emission (no stack canary codegen, no CFI metadata)
- [x] `s225-seccomp-src` — Seccomp filtering — runtime/security/seccomp.vl (529 LOC)
  - Real: syscall number lookup (x86_64/aarch64/riscv), rule validation
  - Missing: BPF bytecode generation, runtime installation
- [🔴] `s225-test-ffi` — Tests are enum-name-only:
  - t223_trust: trust_level_name(0..3), trust_level_allows(ctx,req) — **DOES test allows logic**
  - t225_hardening: hardening_feature_name(0..8) — enum names only
  - t226_seccomp: syscall_action_name(0..4), platform_syscall_num — enum names + syscall nums
  - t227_process_ffi: transport_kind_name, worker_state_name — enum names only
  - t206_sandbox: sandbox_profile_name, sandbox_result_ok — enum names + result check
- [ ] `s225-test-trust-enforce` — Missing: test that safe code CANNOT call ffi code
- [ ] `s225-test-trust-escalation` — Missing: test enter_function/exit_function state machine
- [ ] `s225-test-ffi-boundary` — Missing: test boundary check computation
- [ ] `s225-test-process-pool` — Missing: test pool init, idle find, mark busy/crash/recover
- [ ] `s225-test-hardening-flags` — Missing: test platform-specific flag selection
- [ ] `s225-test-seccomp-rules` — Missing: test rule validation, profile matching
- [ ] `s225-verify` — Pending test coverage for actual logic
- [ ] `s225-tag` — Tag stage2-s225
- ⬜ `s225-integration` — Trust checker NOT wired into main type checker
- ⬜ `s225-codegen-integration` — Hardening flags NOT emitted in LLVM IR
- **Model**: claude-opus-4.7 (security-critical)

### S2.26: Runtime + Embedded (multi-platform) — Source ✅, Tests 🟡
- [x] `s226-runtime-os` — OS runtime profiles — runtime/platform/profile.vl (525 LOC)
- [x] `s226-runtime-bare` — Bare-metal startup — runtime/platform/bare_metal.vl (529 LOC)
  - Real: 7 ARM/RISC-V/AVR presets, boot sequence configs, clock/interrupt setup
- [x] `s226-runtime-wasm` — WASM runtime — runtime/platform/wasm.vl (496 LOC)
  - Real: 3 WASM targets (browser, WASI, WasmEdge), memory model validation
- [x] `s226-allocator` — Allocator architecture — runtime/alloc/{alloc,multicore}.vl (1018 LOC)
  - Real: 3-layer hierarchy validation, chip profiles, DMA validation
- [x] `s226-inline-asm` — Inline assembly — codegen/inline_asm.vl (518 LOC)
  - Real: per-arch register validation, alias detection, LLVM constraint formatting
- [x] `s226-mmio` — Interrupt/vector table — codegen/interrupt.vl (527 LOC)
  - Real: multi-arch vector validation, ISR effect checking, Cortex-M/AArch64 rules
- [x] `s226-mmu-less` — MMU-less safety — runtime/safety/mmuless.vl
  - Real: region validation, safety tier logic
- [🟡] `s226-test-runtime` — t222_embedded: smoke test only
- [ ] `s226-test-deep` — Missing: arch-specific validation, register constraints, vector tables
- [ ] `s226-verify` — Pending deeper tests
- [ ] `s226-tag` — Tag stage2-s226
- **Model**: claude-opus-4.7 (low-level, hardware-critical)

### S2.27: Performance + Final Verification
- [x] `s227-self-compile` — velac2 compiles itself (153/153 .ll identical)
- [x] `s227-triple-build` — A→B, B→C; B==C verified (T.4 ✅)
- [ ] `s227-binary-size` — Binary size per target platform
- [ ] `s227-perf-test` — Compilation speed benchmarks
- [ ] `s227-verify` — All metrics documented
- [ ] `s227-tag` — Tag stage2-s227
- **Note**: Self-compile and triple build already done in Tier 1

---

## Tier 3 — Currently Blocked

These tasks have unresolved dependencies. They will be unblocked as
Tier 1/2 work progresses.

| Task | Title | Blocked By | Unblock Path |
|------|-------|-----------|-------------|
| s216-lifetime | Lifetime analysis | s216-borrow | After borrow analysis |
| s219-mvs | MVS resolver | i64 ABI | Typed ABI default fixes this |
| s219-mod-tidy | vela mod tidy | resolver | Needs import analysis |
| s219-mod-vendor | vela mod vendor | network | Needs net + fs integration |
| s28-multi-file | Multi-file input | Bazel inject | Single-file CLI sufficient |

### Newly Unblocked (by D4 MIR fix, 95b1ec1)

| Task | Title | Was Blocked By | Now |
|------|-------|---------------|-----|
| b3-borrow-activate | Activate borrow check | MIR crashes | ✅ Ready (macOS) |
| b3-escape-activate | Activate escape analysis | MIR crashes | ✅ Ready (macOS) |
| b3-lifetime-activate | Activate lifetime analysis | MIR crashes | ✅ Ready (after borrow) |
| s216-borrow | Borrow analysis pass | s216-mir-cfg | ✅ Ready |
| s216-dce | Dead code elimination | s216-mir-cfg | ✅ Ready |
| s216-escape | Escape analysis pass | s216-mir-cfg | ✅ Ready |
| s213-trait-bound | Trait bounds checking | s213-trait-check | ✅ Ready |
| s214-secret | Secret\<T\> enforcement | s213-tag | ✅ Ready |

---

## Open Pitfalls (Still Affecting Compiler)

Current open pitfall class: seed/bridge ABI layout sensitivity during bridge elimination
(tracked separately from the resolved CLI P-LIVE-040 crash class).

### Resolved This Sprint (W-series + Tier 1)

| Pitfall | Fix | Commit |
|---------|-----|--------|
| P-LINUX-002 | Typed ABI default eliminates shift/or encoding | 00d1105 (typed ABI default) — verified 153/153 MIR on Linux ARM64 |
|---------|-----|--------|
| P-LIVE-011 | Module constants | c3df5f8 |
| P-LIVE-013 | Struct field types | edc529c |
| P-LIVE-015 | string[i] indexing | c265a2f |
| P-LIVE-016 | 5+ arg drops | 6ae4f12 |
| P-LIVE-019 | Enum payload heuristic | eef9799 |
| P-LIVE-020 | Cross-module constants | 4abe8df |
| P-LIVE-021 | List.len wrong ptr | eef9799 |
| P-LIVE-023 | types_equal crashes | c13f456 |
| P-LIVE-027 | type_name + concat | 171ce45 |
| P-LIVE-030 | string + = add i64 | dbbad0d |
| P-LIVE-031 | No escape sequences | 2c50454 |
| P-LIVE-032 | .len() → List.len | 501ecc8 |
| P-LIVE-033 | No hex literals | dbbad0d |
| P-LIVE-034 | open() mode_t | 6ae4f12 |
| P-LIVE-036 | { triggers interp | c265a2f |
| P-LIVE-038 | slice.len() → List.len | 501ecc8 |
| P-LIVE-040 | --hir --mir crash | RESOLVED (20/20 stability with null-guard fix) |
| P-LIVE-042 | type_name workarounds | 96d16a1 |
| P-LIVE-043 | Unwired checker fns | 0270a3d |

---

## Recommended Execution Order

```
Phase 1 (bootstrap hardening) — ✅ COMPLETE:
  T.4 ✅ ──────────────────────────→ T.7 ✅
  T.6 ✅ → P-042 ✅ → P-043 ✅ → T.8 ✅ → B.4 ✅
  D1-D5 ✅ (typed ABI, str_eq)
  D4 MIR fix ✅ (153/153 macOS)

Phase 1b ✅ (COMPLETE):
  P-LINUX-002 ──→ RESOLVED by typed ABI default (153/153 MIR on Linux ARM64)
  B.3a-c ────────→ DONE (borrow/escape/lifetime diagnostics activated, ed84c84)
  S2.28 (Seed Unification) → 149/153 files synced; 9 codegen/main blocked (typed ABI paths crash under velac1)

Phase 2 (feature tracks — SOURCE EXISTS, TESTS NEEDED):
  S2.21 (JSON)     ── src ✅, inline tests ✅, integration test 🟡 → deep tests needed
  S2.22 (Crypto)   ── src ✅ (FNV-1a, NOT real SHA-256), test 🟡   → real crypto needed
  S2.25 (Security) ── src ✅ (4888 LOC), tests 🔴 (enum names only) → logic tests needed
  S2.26 (Runtime)  ── src ✅ (3633 LOC), test 🟡                    → deep tests needed

Phase 3 (final gate):
  S2.27 (Perf + triple build) → PRODUCTION READY
```

**Phase 1 + 1b are complete.** All bootstrap targets achieved:
- Self-host ✅, triple build ✅, HIR 153/153 ✅, MIR 153/153 ✅ (macOS + Linux)
- 233 tests pass (macOS), 208/215 (Docker, 7 pre-existing platform issues)
- Typed ABI default, str_eq content comparison, B.3 diagnostics active
- P-LINUX-002 resolved, P-LIVE-040 resolved (CLI multi-flag crash class)

**Phase 2 status (2026-03-24):** Source implementations exist for all tracks
(~12,000 LOC across 24 files). However:
- Tests are shallow — most only verify enum names and basic constructors
- No integration tests for trust enforcement, FFI boundary validation,
  process isolation pool management, or hardening codegen
- Crypto uses FNV-1a (non-cryptographic), not SHA-256
- JSON has no nested object/array parsing or serde traits
- Security features are NOT wired into the main compiler pipeline
