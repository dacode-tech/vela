# Copilot Todo — Tech Debt & ABI Migration

> Source: `docs/stage2/TECH_DEBT.md`, `docs/stage2/ROADMAP.md` §1, §5
> Last reviewed: 2026-07-01 (reconciled against codebase)
> Status: Phases A–C complete; Phase D partial; Stage 2.1 complete (tag `stage2.1`); ty_i64 migration complete.

---

## §1 — ty_i64 ABI Migration — ✅ COMPLETE

All waves 3b-1 through 3b-6 are done. Verified 2026-07-01 by counting
`ctx.ty_i64` vs `codegen_target_ty_size` call sites in each file:

| Wave | Files | `codegen_target_ty_size` sites | `ctx.ty_i64` residual | Status |
|------|-------|-------------------------------|----------------------|--------|
| 3b-5 | `expr_calls.vl` | 49 | 4 (legit — see note) | ✅ Done |
| 3b-5 | `expr_match.vl` | 23 | 0 | ✅ Done |
| 3b-5 | `expr_error.vl` | 43 | 0 | ✅ Done |
| 3b-5 | `expr_intrinsics.vl` | 25 | 0 | ✅ Done |
| 3b-6 | `codegen.vl` | 1 | 0 | ✅ Done |
| 3b-6 | `test_gen.vl` | 24 | 0 | ✅ Done |

**Note on the 4 residual `ctx.ty_i64` in `expr_calls.vl` (lines 651, 728,
832, 887):** These are NOT unfinished migration sites. All four are arguments
to `i64_to_typed_arg(...)`, a typed-ABI marshalling helper whose signature
takes every LLVM integer/float/ptr type as a parameter. `ctx.ty_i64` here is
the genuine i64 type being passed as one of several type arguments, not a
hardcoded "use i64 for pointer-width" site. No further action needed.

**Definition:** `codegen_target_ty_size(ctx)` is defined at
`bootstrap/stage2/src/codegen/codegen_helpers.vl:57` — returns `ty_i16` /
`ty_i32` / `ty_i64` based on `ctx.target_flags % 256`.

---

## §2 — Stage 2.1 — ✅ COMPLETE (tagged `stage2.1`)

All four phases landed. Annotated tag `stage2.1` (commit `283cc928`,
2026-04-17) marks the completion.

| Phase | What | Status |
|------|------|--------|
| P1–P2 | Frozen seed `.ll` files checked in | ✅ Done |
| P3 | Flip `compiler_ll` to `velac2_frozen` (commit `e3b9020`, 2026-04-17) | ✅ Done |
| P4.0 | Refresh drifted seed `.ll` (`7a1a64c`) | ✅ Done |
| P4.x | Remove dead ptr-ABI fallback arms from t520 (`9258eec`) | ✅ Done |
| P4.x | Flip `stdlib_ll_raw` from `velac2_seed` → `velac2_frozen` (`58a6db0`) | ✅ Done |
| P4.1 | Tag `bridge/` + `velac2_seed` as `["manual"]` in BUILD.bazel | ✅ Done |
| P4.2 | Update BUILD.bazel header comments | ✅ Done |
| P4.3–P4.5 | Docs sweep (`pitfalls-live.md`, `TECH_DEBT.md`, `BOOTSTRAP.md`, `OVERVIEW.md`, `SELFHOST_ROADMAP.md`) (`283cc928`) | ✅ Done |
| P4.6 | Tag `stage2.1` | ✅ Done (2026-04-17) |

**`bridge/` is off the default path:** located at `bootstrap/stage2/bridge/`
(`main.vl` + `codegen/` with 10 `.vl` files). Consumed only via `_BRIDGE_SRCS`
feeding the legacy targets `seed_ll_pass1`, `seed_func_types`, `seed_ll`,
`seed_injected`, `velac2_seed` — all tagged `["manual"]`
(`bootstrap/stage2/BUILD.bazel:243,250,260,267,275`).

> ⚠️ **Stale narrative:** `docs/stage2/STAGE21_PLAN.md` header still says
> "PHASE 4 IN PROGRESS" even though every Phase 4 checkbox is `[x]`. The
> header text should be updated to "PHASE 4 COMPLETE".

---

## §3 — Unblocked Tech Debt (post Stage 2.1)

These were blocked by velac1 limitations. Stage 2.1 broke the default build's
dependency on velac1, so each is unblocked for follow-up at its own cadence.

| ID | Description | Status | Notes |
|----|-------------|--------|-------|
| `p3` | Split `codegen.vl` (1056 LOC, exceeds 800 LOC DEC-126 limit) | ⬜ Unblocked | Phase 5 follow-up. **Top remaining debt.** |
| `p4` | Audit/rewrite runtime `.ll` files | ⬜ Unblocked | Binary layout sensitivity gone with ptr ABI. |
| `p0c`/`p0e` | Stage1 `.ll` → `.vl` conversion (4/18 done) | ⬜ Low priority | Stage1 is test-only now; remaining conversions low priority. |
| `s6` | Compile string/io `.vl` with `--runtime-abi` | ⬜ Unblocked | — |
| `p0d` | Platform `.ll` → C conversion | ❌ CANCELLED | User vetoed C code approach. Options: keep as `.ll`, or rewrite in Vela with FFI when velac2 self-hosts. |

---

## §4 — Codegen ZExt Default (partially fixed)

`bootstrap/stage2/src/codegen/expr_calls.vl` `call_with_actual_fn_type`
unconditionally `LLVMBuildZExt`s narrow C return values to i64. Incorrect for
signed C returns (e.g. an i32 -1 surfaces as i64 `0x00000000FFFFFFFF` instead
of `0xFFFFFFFFFFFFFFFF`).

- **Fixed (2026-04-22, commit `c1eaa88`)**: `@capabilities(trap)` FFI path
  applies a Trunc+SExt fixup based on the registered inner T name.
- **Still latent**: 4 other `call_with_actual_fn_type` callers in
  `expr_calls.vl` (typed-ABI fallback paths) still ZExt unconditionally.
  No test triggers the bug today because typed registration normally
  succeeds before falling through.

**Future fix:** Thread an optional `fn_name` parameter and consult
`lookup_fn_ret_type` for signedness; or add a name-aware variant.

---

## §5 — Active Tech Debt (accepted)

| ID | Description | Priority | Status |
|----|-------------|----------|--------|
| `codegen.vl` 1056 LOC | `CodegenCtx` struct atomic in Subset 0 | LOW | Accepted DEC-126 exception (also tracked as `p3`) |
| `td-avr-06` | Cross-linker integration (`velac2 --link`) | LOW | ⬜ Not started |

---

## §6 — Testing Gaps

### TD-INLINE-01: Latent inline-test failures

Discovered 2026-04-22 during H-S2-006 follow-up audit. When wiring
`stage2/src/runtime/*.vl` and `stage2/src/tools/*.vl` inline `test` blocks
into Bazel via `vela_inline_test`, four files surface latent failures unrelated
to H-S2-006. These tests were never run before (no Bazel target referenced
them), so the bugs went undetected. Wiring is **excluded** from
`//bootstrap/tests:stage2_runtime_inline_tests` until each is investigated.
Fix-then-wire each as a separate task.

| File | Failure | Notes |
|------|---------|-------|
| `runtime/security/bpf_filter.vl` | Segfault on test 1 (`bpf_encode_profile`) | Likely pointer/list issue in encoder |
| `runtime/security/process_ffi.vl` | Segfault on test 2 (`pool init and worker states`) | Worker state struct |
| `tools/build/kconfig.vl` | Segfault on test 3 (`add and query features`) | Feature list manipulation |
| `tools/build/rbe.vl` | Assertion fail on `rbe_format_cluster_text contents` (line 477) | Worker `address` field not appearing in formatted output |

> **Blocks security wiring:** Two of these (`bpf_filter.vl`,
> `process_ffi.vl`) must be fixed before the security runtime can be
> activated (see `copilot-todo-features.md`).

### Checker Tests Are Self-Contained

`vela_check_test` rules run `velac2 --check` on a single file — they cannot
import multi-module stdlib. Checker tests reimplement type stubs locally
rather than validating the actual stdlib API surface. Runtime behavior is
validated by velac1 compilation (`stdlib_lib` target).

**Resolution:** When velac2 gains multi-file `--check` support, migrate checker
tests to import real stdlib modules instead of reimplementing types inline.

---

## §7 — Pre-existing Test Failures

| Test | Issue | Status | Path |
|------|-------|--------|------|
| `t201_version` | Pre-existing failure — test written for old velac1 i64 ABI (all FFI sigs use `i64` params/returns) | ⬜ Not investigated | `bootstrap/tests/stage2/t201_version.vl` (tests `tools/mod/version.vl` SemVer) |
| `t386_net_basic` | Pre-existing timeout — requires loopback network; sandboxed CI denies network | ⬜ Not investigated | `bootstrap/tests/BUILD.bazel:3953` (`vela_net_test` rule running `velac2 net-test`, no `.vl` source) |

---

## §8 — AVR Cross-Compilation

| ID | Description | Priority | Status |
|----|-------------|----------|--------|
| `TD-AVR-01` | Pointer-width-aware codegen | HIGH | ✅ Done |
| `TD-AVR-02` | Harvard architecture address spaces | HIGH | ✅ Done |
| `TD-AVR-03` | Compact string representation | MEDIUM | ✅ Done |
| `TD-AVR-04` | Bare-metal entry point (crt0) | MEDIUM | ✅ Done |
| `TD-AVR-05` | Platform-conditional runtime | MEDIUM | ✅ Done |
| `TD-AVR-06` | Cross-linker integration | LOW | ⬜ Not started |
| `TD-AVR-07` | Integer width semantics (bidirectional) | MEDIUM | ✅ Done |

---

## §9 — Deferred Infrastructure

| Task ID | Description | Status |
|---------|-------------|--------|
| `m8-bzl-ci` | GitHub Actions CI workflow | ⬜ Deferred (not blocking) |
