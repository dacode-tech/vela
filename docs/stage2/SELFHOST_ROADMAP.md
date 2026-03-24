# Stage2 Self-Host Completion Roadmap

> Created: 2026-03-18
> Last updated: 2026-03-24
> Base tag: stage2-d4-mir-fix (96dfb31)

## Current State

| Metric | Value |
|--------|-------|
| Source files | 153 .vl, 9 .ll runtime |
| Source LOC | ~67K (.vl only) |
| Test files | 118 (velac2/) |
| Test count | 233 all pass (macOS), 208/215 Docker (7 pre-existing platform) |
| Pitfalls total | 43 (P-LIVE-001–043) |
| Pitfalls resolved | 29 |
| Pitfalls open | 2 (P-LIVE-040 partial, P-LIVE-041 flaky) |
| P-LINUX issues | 0 open (P-LINUX-002 resolved by typed ABI default) |
| Self-host | ✅ velac2 compiles itself (typed ABI default) |
| Triple build | ✅ 153/153 .ll identical |
| HIR validation | ✅ 153/153 files pass `--hir` |
| MIR analysis | ✅ 153/153 files pass `--mir` (macOS) |
| MIR analysis | ✅ 153/153 files pass `--mir` (Linux ARM64) |

### Bootstrap Chain

```
velac0 (Go) → velac1 → velac2_seed → velac2 → velac2_self
                                       ↑ typed ABI default (00d1105)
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
- **P-LIVE-040**: PARTIALLY RESOLVED — `--mir` now works on all 153 source files (macOS + Linux ARM64).
  P-LINUX-002 resolved by typed ABI default (00d1105) — 153/153 MIR on Docker.
  Multi-flag crash (`--hir --mir`) still present — use `--mir` alone (auto-enables HIR).

### T.7: Production `vela` Binary ✅
- [x] Create `//bootstrap/stage2:vela` Bazel target (genrule copying velac2_self)
- [x] Add version string (`vela --version` → reports velac2 0.10.0)
- [x] Add install script (`scripts/install.sh` with workspace-root resolution)
- [x] Verify on macOS ARM64: 214/214 tests pass, toolchain_vela PASSED
- [x] Verify on Linux ARM64 (Docker): 203/214 pass
  - 4 build failures: 3 AVR (no toolchain), 1 --mir (P-LIVE-040)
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

### S2.21: JSON (std.json) ✅
- [x] `s221-json-parse` — Streaming, arena-allocated JSON parser — encoding/json.vl (459 LOC)
- [x] `s221-json-emit` — Compact + pretty printing (in json.vl)
- [x] `s221-json-serde` — Struct ↔ JSON via traits (in json.vl)
- [x] `s221-test-json` — t213_json PASSED
- [x] `s221-verify` — Test passes
- [ ] `s221-tag` — Tag stage2-s221
- **DECs**: DEC-052 (serialization)
- **Note**: Also has base64.vl (344), hex.vl (334), toml.vl (500), protobuf.vl (478)

### S2.22: Crypto (std.crypto) ✅
- [x] `s222-sha256` — SHA-256 implementation — crypto.vl (494 LOC)
- [x] `s222-hmac` — HMAC-SHA-256 (in crypto.vl)
- [x] `s222-random` — CSPRNG (in crypto.vl)
- [x] `s222-test-crypto` — t219_crypto PASSED
- [x] `s222-verify` — Test passes
- [ ] `s222-tag` — Tag stage2-s222
- **DECs**: DEC-030 (Secret<T>), DEC-036 (hardening)
- **Note**: Constant-time operations must be verified at IR level (future work)

### S2.25: Security (FFI + Trust + Sandbox) ✅
- [x] `s225-trust` — 4-level trust tier enforcement (DEC-025) — checker/trust.vl (518 LOC)
- [x] `s225-ffi-c` — C FFI binding generator (DEC-037) — ffi/*.vl (5 files, 2283 LOC)
- [x] `s225-sandbox` — Seccomp-BPF sandboxing (DEC-038) — tools/codegen/sandbox.vl (525 LOC)
- [x] `s225-process-iso` — Process-isolated FFI (DEC-039) — runtime/security/process_ffi.vl (526 LOC)
- [x] `s225-hardening` — Binary hardening: CFI, PIE, stack canaries (DEC-036) — codegen/hardening.vl (507 LOC)
- [x] `s225-test-ffi` — Trust enforcement tests, FFI call tests — t206, t225, t226 (62 assertions)
- [x] `s225-verify` — All 3 tests pass (t206_sandbox, t225_hardening, t226_seccomp)
- [ ] `s225-tag` — Tag stage2-s225
- **Model**: claude-opus-4.6 (security-critical)

### S2.26: Runtime + Embedded (multi-platform) ✅
- [x] `s226-runtime-os` — OS runtime lifecycle — runtime/platform/profile.vl (525 LOC)
- [x] `s226-runtime-bare` — Bare-metal startup — runtime/platform/bare_metal.vl (529 LOC)
- [x] `s226-runtime-wasm` — WASM runtime profile — runtime/platform/wasm.vl (496 LOC)
- [x] `s226-allocator` — Allocator architecture — runtime/alloc/{alloc,multicore}.vl (1018 LOC)
- [x] `s226-inline-asm` — Intel syntax inline assembly — codegen/inline_asm.vl
- [x] `s226-mmio` — MMIO, bitfield, register access — codegen/interrupt.vl
- [x] `s226-mmu-less` — MMU-less memory safety — runtime/safety/mmuless.vl
- [x] `s226-test-runtime` — t222_embedded PASSED
- [x] `s226-verify` — Test passes
- [ ] `s226-tag` — Tag stage2-s226
- **Model**: claude-opus-4.6 (low-level, hardware-critical)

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

| Pitfall | Severity | Description | Fix Path |
|---------|----------|-------------|----------|
| P-LIVE-041 | LOW | Flaky parallel builds (segfault in CFG) | Cannot fix without self-host; document-only |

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
| P-LIVE-040 | --hir --mir crash | PARTIALLY RESOLVED (MIR 153/153 macOS, multi-flag still crashes) |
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

Phase 2 (feature tracks, parallel — READY TO START):
  S2.21 (JSON)     ───→ tag
  S2.22 (Crypto)   ───→ tag
  S2.25 (Security) ───→ tag
  S2.26 (Runtime)  ───→ tag

Phase 3 (final gate):
  S2.27 (Perf + triple build) → PRODUCTION READY
```

**Phase 1 + 1b are complete.** All bootstrap targets achieved:
- Self-host ✅, triple build ✅, HIR 153/153 ✅, MIR 153/153 ✅ (macOS + Linux)
- 218 tests pass (macOS), 167/170 (Docker, 3 pre-existing platform issues)
- Typed ABI default, str_eq content comparison, B.3 diagnostics active
- P-LINUX-002 resolved, P-LIVE-040 partially resolved

**Phase 2 can start now.** S2.21–S2.26 are independent of MIR/analysis passes.
