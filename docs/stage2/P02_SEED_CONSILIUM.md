# P0.2 Seed Refresh — Multi-Model Consilium

> **📦 ARCHIVED 2026-07-21:** This consilium analyzed the seed-refresh
> avalanche risk in March 2026. The frozen seed has since been **deleted**
> entirely (seedless bootstrap, commit `d8b5e5f`). The analysis below is
> retained as a historical record of the decision process that led to the
> seedless approach. See [`SEEDLESS_BOOTSTRAP_PLAN.md`](SEEDLESS_BOOTSTRAP_PLAN.md)
> and [`STATUS.md`](STATUS.md) for the current state.
>
> **Date**: 2026-03-25  
> **Models consulted**: GPT-5.4 (OpenAI), GPT-5.3-Codex (OpenAI), Claude Opus 4.6 (Anthropic)  
> **Context**: P0.1 (string content equality) committed as `4a29fd3`. Seed refresh has
> historically caused avalanche crashes. This document captures independent analyses and
> a synthesized recommendation.

---

## Executive Summary

All models converge on the same diagnosis: the avalanche effect is a **bootstrap contract
mismatch**, not a generic i64 ABI limitation. The 5 divergent codegen files assume runtime
LLVM type metadata that velac1 cannot provide, producing NULL values that poison downstream
IR generation. The recommended path is a **minimal velac1.5 compatibility bridge** followed
by **gated wave-based seed sync**.

---

## 1. Root Cause Diagnosis (Consensus)

### The Problem is NOT "i64 ABI is Bad"

The i64 ABI is the background constraint, but the immediate failure mode is specific:

1. **Semantic contract mismatch**: `src/` codegen files call `lookup_struct_llvm_type()`,
   `lookup_enum_llvm_type()`, `lookup_sym_type()` — these return NULL when compiled by
   velac1 because velac1 doesn't maintain LLVM type metadata at runtime.

2. **NULL propagation**: NULL LLVM Value* pointers flow into `LLVMBuildAnd`,
   `LLVMBuildAShr`, `LLVMBuildShl` → crash. Adding null guards is whack-a-mole.

3. **Cross-module signature drift**: `--typed-abi` + `--func-types` improve boundary
   typing, but the internal pipeline is still i64. One module assuming typed contracts
   while another is i64-shaped causes failures far from the changed file.

4. **Layout sensitivity amplifier**: The system has latent memory unsafety. Tiny source
   changes (even adding a `use` import) reposition objects in memory, exposing pre-existing
   ABI mismatches as crashes in unrelated code. This is not the bug — it's the **symptom**.

5. **P0.1 unmasking effect**: String `==` was silently failing (pointer comparison), so
   many code paths never executed. With P0.1 fixed, those branches now run, potentially
   exposing deeper incompatibilities that were previously hidden.

### The 5 Divergent Files Are the Core Blocker

| File | Diff LOC | Key Incompatibility |
|------|----------|---------------------|
| `codegen/codegen.vl` | 241 | Typed ABI declarations, debug changes |
| `codegen/decl.vl` | 385 | `lookup_struct_llvm_type()`, `resolve_vela_to_llvm_type()` |
| `codegen/expr.vl` | 993 | Core typed ABI GEP extraction for enums |
| `codegen/stmt.vl` | 322 | Typed ABI statement codegen |
| `main.vl` | 722 | CLI subcommands (fmt, mod, lint, test, audit), LSP |

Plus 4 src-only files with no seed counterparts (1,106 LOC).

---

## 2. Strategies Evaluated

### A. Incremental File-by-File Sync

**Verdict: Insufficient alone**

Evidence shows this doesn't work as a primary strategy:
- Full rsync → crashes ALL 91 files
- Single-file sync (types.vl, 4-line diff) → crashes checker/decl.vl
- Layout sensitivity means each sync can trigger unrelated failures

Useful only as a supporting tactic within a larger strategy.

### B. Bridge/Compatibility Layer in Seed

**Verdict: Short-term viable, long-term debt**

Create wrapper APIs so seed uses velac1-safe representations while src/ stays modern.
Risk: permanent forked bootstrap dialect, semantic drift between seed/ and src/.

### C. Modify velac1 Directly

**Verdict: High risk, scope explosion**

Changing velac1 changes the compiler that builds the seed. Every velac1 change can
trigger layout shifts and new failures. Easy to turn a surgical fix into an unbounded
compiler project.

### D. Rewrite Divergent Files for velac1 Constraints

**Verdict: High churn, fragile**

Rewriting 5 core codegen files to avoid typed lookups is error-prone and creates
a shadow implementation nobody wants to maintain.

### E. velac1.5 — Minimal Type-Tracking Bridge (Recommended)

**Verdict: Best balance of correctness, risk, and maintainability**

A deliberately limited intermediate step: still basically velac1, but with the minimum
enhancements needed to compile refreshed seed reliably. Not a new long-lived product —
a bounded compatibility release.

---

## 3. Recommended Path: velac1.5 + Gated Wave Sync

### Phase 1: Stabilize Bootstrap Mechanics

Before touching seed files:

- [ ] Make func-types manifest deterministic (stable ordering)
- [ ] Add hard-fail diagnostics for missing type lookup (no silent NULL flow)
- [ ] Raise or remove string list capacity limit (~5000 entries)
- [ ] Verify P0.1 string fix propagates correctly through seed compilation

### Phase 2: Minimal Type Registry in velac1

Add just enough type tracking to support the 5 divergent files:

- [ ] Track struct LLVM types sufficient for `lookup_struct_llvm_type()`
- [ ] Track enum LLVM types sufficient for `lookup_enum_llvm_type()`
- [ ] Wire into existing `--typed-abi` flag path
- [ ] Keep i64 internal pipeline unchanged — only metadata layer added
- [ ] Self-host verification: velac1_self must still build

**Scope**: ~8-15 files in stage1, ~300-900 LOC of meaningful change.

**Key constraint**: This is NOT a full typed-internal refactor. Only the metadata map
needed by stage2 codegen files. The i64 representation continues to flow through
velac1's own code.

### Phase 3: Gated Wave Sync

Sync seed/ from src/ in dependency-ordered waves, with full corpus testing after each:

#### Wave A: Non-Codegen Remaining Files
- Files that don't touch codegen/LLVM APIs
- Expected: ~35-40 files, mostly parser/checker/types/hir/mir
- Gate: rebuild velac2_seed, compile all 91 input files

#### Wave B: Src-Only Files (with stubs if needed)
- `stdlib_registry.vl`, `target_init.vl`, `test_gen.vl`, `typed_abi.vl`
- May need seed-compatible guards if they reference unavailable APIs
- Gate: full corpus test

#### Wave C: Divergent Codegen Files (Atomic)
- `codegen.vl`, `decl.vl`, `expr.vl`, `stmt.vl`, `main.vl` — synced together
- These are tightly coupled; partial sync would be worse than all-at-once
- Gate: full corpus test + self-host verification

#### Wave D: Validation & Freeze
- Reproducibility check (build twice, compare)
- Layout stability check (add harmless import, verify no crash)
- Lock seed snapshot, produce manifest artifact

### Acceptance Criteria

A seed refresh is only complete when:

1. Refreshed velac2_seed builds reproducibly on Darwin + Linux ARM64
2. It compiles all current src/ files
3. Resulting velac2 can compile the full test corpus
4. Failures do NOT move under irrelevant layout changes (stability test)
5. Self-host chain (velac0 → velac1 → velac2_seed → velac2) works end-to-end

---

## 4. Risk Assessment

| Risk | Likelihood | Impact | Mitigation |
|------|-----------|--------|------------|
| velac1.5 changes trigger new layout crashes | Medium | High | Minimal scope, test after each change |
| Func-types manifest exceeds capacity | Medium | Medium | Filter + raise limit before sync |
| P0.1 unmasks hidden bugs in seed logic | Medium | Medium | Expected; fix as discovered |
| Wave C (codegen sync) avalanches | High | High | Only attempt after Phase 2 confirmed |
| velac1.5 scope creep | Medium | High | Hard boundary: only metadata map, no internal refactor |
| New cross-module ABI mismatches | Medium | Medium | --func-types manifest validation |

---

## 5. Complexity Estimates

| Component | Files | LOC | Effort |
|-----------|-------|-----|--------|
| velac1.5 type registry | 8-15 | 300-900 | Specification + implementation |
| Manifest/diagnostics fixes | 3-5 | 100-200 | Quick wins |
| Wave A sync (non-codegen) | ~35-40 | Copy + verify | Mechanical |
| Wave B sync (src-only) | 4-6 | 50-150 stubs | Moderate |
| Wave C sync (codegen) | 5 | Atomic copy | High-risk |
| Validation/gating | — | — | Dominant cost |

**Total estimated scope**: ~60-75 files touched, ~15-25 with substantive logic edits.

---

## 6. Individual Model Analyses

### GPT-5.4 Analysis

**Key insight**: The avalanche is a "bootstrap compatibility crisis centered on stage2
codegen/runtime assumptions." The system needs a slightly stronger bootstrap compiler
contract before the remaining seed sync can succeed.

**Recommendation**: Build minimal velac1.5 compatibility bridge, then refresh seed in
controlled waves. Estimated 3-5 engineer-weeks.

**Unique contributions**:
- Emphasized layout sensitivity as a symptom amplifier, not the root cause
- Noted P0.1 "unmasking effect" — previously hidden branches now execute
- Proposed explicit acceptance criterion for layout stability
- Most conservative effort estimate (3-5 weeks)

### GPT-5.3-Codex Analysis

**Key insight**: The blocker is a "systemic compatibility failure at the seed/src
interface." Phase (c) of the build (`--func-types`) amplifies mismatches through
partial manifest + ordering/capacity limits.

**Recommendation**: velac1.5 minimal type tracking + gated incremental sync.
Estimated 1-2 focused engineering weeks.

**Unique contributions**:
- Emphasized manifest determinism as a pre-requisite
- Proposed hard-fail diagnostics for NULL type lookup (instead of silent flow)
- Noted that Wave C (5 divergent files) must be atomic due to tight coupling
- More aggressive effort estimate (1-2 weeks)

### Gemini 3 Pro Analysis

Did not produce output in this consilium round. To be re-consulted if needed.

---

## 7. Decision: Seedless Bootstrap

### Revised Strategy (2026-03-25)

After consilium review, the **human decision** supersedes the wave-based seed sync:

> **Goal: Eliminate `seed/` entirely. Make velac1 compile `src/` directly.**

The `seed/` directory exists only because velac1 couldn't handle `src/`. Rather than
maintaining a frozen snapshot and doing painful wave syncs, the correct fix is to enhance
velac1 until it can compile `src/` directly. Then `seed/` is deleted from git.

### New Bootstrap Chain (Target)

```
velac0 (Go, in git)
  ↓ compiles
velac1 (Vela, in git)
  ↓ compiles src/ directly (no seed/)
velac2 (Bazel intermediate artifact, NOT in git)
  ↓ compiles src/ again (self-host verification)
velac2_self (verification artifact)
```

### Why This Is Better

1. **Single source of truth** — `src/` is the only stage2 code, no divergence possible
2. **Eliminates 149 duplicated files** (6,914 LOC) from version control
3. **Kills seed sync permanently** — no more avalanche crashes from partial syncs
4. **Bazel-native** — intermediate artifacts are build outputs, properly cached
5. **Simpler CI** — one chain to verify, not two codebases to keep in sync

### Safety: Pre-Commit Bootstrap Validation

To prevent breaking the chain when `src/` changes:

1. **CI gate**: Every PR must pass `velac1 → compile src/ → velac2 → compile corpus`
2. **Git tags**: Mark known-good bootstrap points (e.g., `bootstrap-ok-YYYY-MM-DD`)
3. **Bazel caching**: Last-known-good velac2 binary cached as hermetic artifact
4. **Rollback**: If a `src/` change breaks velac1 compatibility, revert before merge

### Implementation Plan

#### Phase 1: Make velac1 Capable of Compiling src/

This is the velac1.5 work, but reframed — the goal is NOT "fix seed sync" but
"make velac1 handle all of src/":

- [ ] Add minimal LLVM type registry (struct/enum type tracking)
- [ ] Hard-fail diagnostics for missing type lookup (no silent NULL)
- [ ] Raise func-types manifest capacity limit
- [ ] Ensure func-types manifest is deterministic
- [ ] Verify all 153 src/ files compile under enhanced velac1
- [ ] Self-host verification: velac1_self still builds

#### Phase 2: Migrate Build Rules

- [ ] Update `bootstrap/stage2/BUILD.bazel` to compile from `src/` not `seed/`
- [ ] Remove 3-phase seed build (velac1 compiles src/ in one pass with flags)
- [ ] Update declaration injection to work with src/ directly
- [ ] Verify full chain: velac0 → velac1 → velac2 → velac2_self
- [ ] Run full test corpus (all 91+ input files)

#### Phase 3: Delete seed/ and Clean Up

- [ ] Remove `bootstrap/stage2/seed/` directory from git
- [ ] Update all docs referencing seed (BOOTSTRAP.md, PRODUCTION_ROADMAP.md, etc.)
- [ ] Update `.agents/stage2/` instructions (no more seed sync rules)
- [ ] Update pitfalls-live.md (many seed-related entries become historical)
- [ ] Tag: `seedless-bootstrap-v1`

### Acceptance Criteria

1. `bazel build //bootstrap/stage2:velac2` works without any `seed/` directory
2. `velac2` compiles the full test corpus on Darwin + Linux ARM64
3. Self-host chain completes end-to-end
4. No `seed/` directory exists in the repository
5. Adding a harmless change to any `src/` file does not break the chain
6. CI can detect and block breaking changes before merge

### Estimated Complexity

| Component | Files | LOC Change |
|-----------|-------|------------|
| velac1 type registry | 8-15 | 300-900 new |
| Manifest/diagnostics | 3-5 | 100-200 |
| BUILD.bazel migration | 2-3 | ~200 modified |
| seed/ deletion | 149 | -6,914 deleted |
| Doc updates | 5-8 | ~200 modified |
| **Net effect** | | **~5,500 LOC removed** |
