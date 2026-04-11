# Stage 2.1 — Frozen Seed Bootstrap

> Created: 2026-04-11
> Status: PLANNING
> Goal: Replace velac1→velac2_seed as the **default build path** with a frozen seed

---

## 1. Problem Statement

The current **default build path** requires velac1:

```
velac1 → velac2_seed (bridge/ + src/) → velac2 (production)
                                            ↓
                                       velac2_self (proof only)
```

The **full bootstrap chain** (for verification) is:

```
velac0 → velac1 → velac1_self → velac2_seed → velac2 → velac2_self
```

**velac1** imposes 18+ workarounds on the default build path:
- String `==` compiles as pointer comparison (not content)
- No closures, debug info, or module system
- 11 bridge/ override files (~4,013 LOC) work around velac1 codegen bugs
- 4 src/ files excluded entirely (velac1 can't compile them at all)
- All tech debt (p3, p4, s221 JSON) is blocked by velac1 limitations

**Stage 2.1** replaces `velac2_seed` with a frozen copy of `velac2_self` as
the default seed compiler. After this:
- **Default build path**: `velac2_frozen → velac2` (no velac1 needed)
- **Full bootstrap chain**: unchanged — velac1 remains for verification
- All velac1 workarounds become removable in the default path

---

## 2. Key Discovery: Fixed-Point Proven (2026-06-22)

Before stage2.1 planning, we verified the current state:

| Check | Result |
|-------|--------|
| `velac2_self` builds | ✅ `bazel build //bootstrap/stage2:velac2_self` |
| `velac2_self` compiles simple files | ✅ |
| `velac2_self` compiles all 106 src/*.vl files | ✅ (with 32MB stack) |
| 3 per-file fixedpoint tests | ✅ All pass |
| **Full fixedpoint: 106/106 files byte-identical** | ✅ velac2 == velac2_self output |
| Stack overflow on token.vl (724 CFG blocks) | ⚠️ Default 8MB stack insufficient |

**The fixedpoint is proven.** `velac2` and `velac2_self` produce byte-identical
LLVM IR for all 106 source files. The only issue is `build_preds()` in MIR CFG
analysis overflows the default 8MB stack on files with 700+ basic blocks. This
is fixed by setting `ulimit -s 32768` (32MB stack).

### 2a. ABI Blocker Discovery (2026-06-23)

While Phase 2 (freeze seed) completed successfully, the Phase 3 swap revealed
a critical issue: **velac2_seed and velac2_frozen produce structurally different
LLVM IR** because they use different ABIs:

| Compiler | Compiled by | ABI style | Field accessor params |
|----------|-------------|-----------|----------------------|
| velac2_seed | velac1 (i64 ABI) | i64 + inttoptr | `(i64 %0)` |
| velac2_frozen | velac2 (ptr ABI) | native ptr | `(ptr %0)` |

**The fixedpoint holds for compilation output** — velac2_frozen compiles .vl → .ll
identically to the old velac2. But when velac2_frozen compiles src/ → compiler_ll,
the resulting .ll files use ptr-ABI style (not i64-ABI), producing a different
velac2 binary with **9 test failures in secondary code paths**:

- `--emit hir`: segfault or truncated output (t368–t373)
- Enum tag printing: pointer addresses instead of integer tags (t224_ffi_core)
- Channel/unwind/MMIO tests (t502, t520, t521)

**Root cause:** The ptr-ABI compiled velac2 binary has layout-sensitive bugs in
secondary code paths (HIR dump, enum value printing, etc.) that the i64-ABI
binary doesn't exhibit due to different struct/pointer layouts.

**Impact on Phase 3:** The seed swap is BLOCKED until these secondary path bugs
are fixed. The frozen seed and velac2_frozen target are ready and verified, but
compiler_ll must continue using velac2_seed until the ptr-ABI binary passes all
tests.

---

## 3. Target Chains

### Default build path (after stage2.1)

```
velac2_frozen (checked-in .ll files) → velac2 (production)
                                          ↓
                                     velac2_self (new frozen candidate)
```

### Full bootstrap verification (unchanged)

```
velac0 → velac1 → velac1_self → velac2_seed → velac2 → velac2_self
```

velac1, velac2_seed, and bridge/ remain as `["manual"]` targets for
bootstrap verification. They are not deleted — just no longer on the
default build path.

### Why .ll files, not a binary?

Checking in a compiled binary has problems:
- Platform-specific (macOS ARM64 ≠ Linux ARM64 ≠ x86-64)
- Large (~10MB+), not diffable
- Can't be audited

Instead, we check in the **LLVM IR** (.ll files) from `selfcompile_ll` and
link them at build time. This is:
- Platform-independent (LLVM IR → native via llc)
- Text-based, diffable, auditable
- Exactly what velac2_seed's `seed_injected` target already does

### Concrete plan

1. Copy `selfcompile_ll` output (106 .ll files + runtime .ll) into `bootstrap/stage2/seed/`
2. Create `velac2_frozen` target that links these .ll files (no compiler needed)
3. Point `compiler_ll` at `velac2_frozen` instead of `velac2_seed`
4. Verify full test suite passes
5. Bridge directory becomes dead code → remove in cleanup phase

---

## 4. Phases

### Phase 1: Stack Fix + Fixedpoint CI ✅

**Goal:** Make `fixedpoint_build` pass in CI (currently fails: stack overflow)

Status: COMPLETE (2026-06-22, committed f648e93)

Tasks:
- [x] P1.1: Add `ulimit -s 32768` to `_compile_command()` in `defs.bzl` when
  compiling with velac2_self (or unconditionally — 32MB is reasonable)
- [x] P1.2: Run `bazel test //bootstrap/tests:fixedpoint_build` → verify pass
- [x] P1.3: Verify fixedpoint passes in Docker 6GB

### Phase 2: Freeze Seed IR ✅

**Goal:** Check in the .ll IR files as the frozen seed

Status: COMPLETE (2026-06-23)
- 177 .ll files frozen in `bootstrap/stage2/seed/` (20MB)
- velac2_frozen target builds and links successfully
- velac2_frozen compiles .vl → .ll identically to velac2

Tasks:
- [x] P2.1: Create `bootstrap/stage2/seed/` directory
- [x] P2.2: Copy all .ll files from `selfcompile_ll` output into `seed/`
- [x] P2.3: Runtime uses existing `:runtime_ll` target (no copy needed)
- [x] P2.4: Create `velac2_frozen` target in BUILD.bazel that links seed/*.ll
- [x] P2.5: Verify `velac2_frozen` binary works: compiles test files correctly

### Phase 3: Swap the Seed ⛔ BLOCKED

**Goal:** Make `velac2_frozen` the seed compiler for production builds

**Blocked by:** ABI blocker (§2a) — ptr-ABI binary has 9 test failures in
secondary code paths. The swap requires fixing these bugs first:
1. Fix `--emit hir` crash/truncation in velac2_self binary
2. Fix enum tag value printing (pointer addresses instead of integers)
3. Fix channel/unwind/MMIO test failures

Tasks:
- [ ] P3.0: **NEW** Fix ptr-ABI secondary path bugs (9 failures)
- [ ] P3.1: Change `compiler_ll` target to use `velac2_frozen` as compiler
- [ ] P3.2: Run full stage2 test suite (62 tests) → verify all pass
- [ ] P3.3: Run full bootstrap test suite → verify pass
- [ ] P3.4: Verify Docker 6GB passes
- [ ] P3.5: Update `bootstrap_chain` test to include `velac2_frozen`

### Phase 4: Cleanup

**Goal:** Move velac1-dependent code off the default build path

Tasks:
- [ ] P4.1: Tag `bridge/` targets and `velac2_seed` as `["manual"]` in BUILD.bazel
- [ ] P4.2: Move `_BRIDGE_OVERRIDES`, `_SRC_ONLY_EXCLUDES`, `_BRIDGE_SRCS` into a
  `# Legacy bootstrap (manual)` section — keep for full bootstrap verification
- [ ] P4.3: Update `pitfalls-live.md` — mark velac1-specific pitfalls as
  OBSOLETE ON DEFAULT PATH (still relevant for full bootstrap verification)
- [ ] P4.4: Update TECH_DEBT.md — unblock p3, p4, s221 items
- [ ] P4.5: Update BOOTSTRAP.md, OVERVIEW.md, SELFHOST_ROADMAP.md
- [ ] P4.6: Tag `stage2.1`

Note: `bridge/`, `velac2_seed`, and velac1 build rules are **preserved**
for full bootstrap chain verification, not deleted.

### Phase 5: Unblocked Work (Post-Tag)

These items are currently blocked by velac1 limitations and become available:
- [ ] P5.1: Split codegen.vl (p3) — currently 893 LOC, needs field access patterns
- [ ] P5.2: JSON emit (s221) — full string handling, closures available
- [ ] P5.3: .ll audit (p4) — no more binary layout sensitivity
- [ ] P5.4: Version string update — read from build config, not hardcoded

---

## 5. Risk Assessment

| Risk | Likelihood | Impact | Mitigation |
|------|-----------|--------|------------|
| **ABI blocker: ptr-style binary bugs** | **ACTIVE** | **HIGH** | Fix secondary code paths before swap |
| Fixedpoint breaks after code changes | LOW | HIGH | Fixedpoint test in CI; frozen .ll files are stable |
| Stack overflow on new large files | LOW | LOW | 32MB stack limit is generous; real fix: iterative build_preds |
| Docker link differences | LOW | MEDIUM | Verified: IR is byte-identical across platforms |
| Frozen seed becomes stale | MEDIUM | LOW | Refresh cycle: tag → freeze → verify |
| velac2_frozen can't compile new features | NONE | - | velac2_frozen compiles the same src/ that velac2 does |

### Why Phase 3 is blocked

The fixedpoint proves velac2_frozen and velac2 produce **identical .ll output**.
However, when velac2_frozen's .ll output is injected + linked, it produces a
binary with **different struct/pointer layout** than the velac2_seed-compiled
binary. This different layout exposes latent ABI bugs in secondary code paths
(HIR dump, enum tag access, etc.) that work correctly under the i64-ABI layout.

The fix path is to diagnose and fix the 9 specific test failures, not to work
around the ABI difference.

---

## 6. Metrics

| Metric | Before (stage2) | After (stage2.1) |
|--------|-----------------|-------------------|
| Default build path | 4 stages (velac0→1→seed→2) | 2 stages (frozen→2) |
| Full bootstrap chain | 6 stages | 6 stages (unchanged) |
| Bridge in default path | 11 files (4,013 LOC) | Not used (preserved for verification) |
| Excluded src files | 4 | 0 |
| velac1 in default build | Required | Not needed |
| velac1 in full bootstrap | Required | Required (unchanged) |
| Blocked tech debt | 6 items | 0 |
| Seed refresh process | Rebuild velac1→seed (complex) | Copy .ll files (simple) |

---

## 7. Frozen Seed Refresh Protocol

When the compiler source changes significantly:

```
1. bazel build //bootstrap/stage2:velac2_self
2. Verify fixedpoint: bazel test //bootstrap/tests:fixedpoint_build
3. Copy selfcompile_ll/*.ll → seed/
4. Rebuild with new seed: bazel build //bootstrap/stage2:velac2
5. Re-verify: full test suite pass
6. Commit seed/ changes with "seed: refresh frozen IR"
```

This is similar to Go's `cmd/dist` bootstrap refresh process.
