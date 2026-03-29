# P-LIVE-028 Resolution Plan — MIR Analysis Pass Activation

## Background

P-LIVE-028 blocked 4 s216 tasks (borrow, escape, lifetime, DCE) because velac1's
i64 ABI couldn't pass large structs (MirBody, CfgInfo, BorrowResult, etc.) across
module boundaries. Only the first i64 word was transmitted; remaining data was garbage.

**Workaround (current):** `passes.vl` re-implements all analysis inline using flat
Lists and packed i64 results. This runs correctly but lacks:
- Per-error source positions (BorrowError, EscapeError, LifetimeError structs)
- Rich diagnostic output beyond summary counts
- Struct-based results usable by codegen (escape→stack promotion, borrows→alias info)

**Resolution:** Typed ABI (T.1–T.7, now default) fixes multi-field struct returns
and cross-module struct parameters. The standalone analysis modules can now be activated.

## Current Architecture

```
main.vl → mir_build_and_cfg(&f)
             ↓
           builder.vl: builds MIR, extracts flat Lists
             ↓
           mir_run_passes_with_data(flat_stmts, flat_terms, ...)
             ↓
           passes.vl: inline analysis → packed i64 module vars
             ↓
main.vl ← pass_borrow_errors(), pass_escape_promotable(), ...
```

**Standalone modules (written but not called):**
- `borrow.vl` (207 LOC) — `check_borrows(&MirBody, &CfgInfo) → BorrowResult`
- `escape.vl` (682 LOC) — `analyze_escapes(&MirBody, &CfgInfo, &LifetimeResult) → EscapeResult`
- `lifetime.vl` (245 LOC) — `check_lifetimes(&MirBody, &CfgInfo) → LifetimeResult`
- `dce.vl` (139 LOC) — `eliminate_dead_code(&MirBody, &CfgInfo, &LivenessInfo) → DceResult`

## Target Architecture

```
main.vl → mir_build_and_cfg(&f)
             ↓
           builder.vl: builds MIR + MirBody + CfgInfo
             ↓
           calls standalone modules with struct references:
             check_borrows(&body, &cfg) → BorrowResult
             check_lifetimes(&body, &cfg) → LifetimeResult
             analyze_escapes(&body, &cfg, &lifetimes) → EscapeResult
             eliminate_dead_code(&body, &cfg, &liveness) → DceResult
             ↓
           Stores rich results in module-level state
             ↓
main.vl ← reads results (error counts, diagnostics, struct fields)
```

## Status Update (2026-03-28)

**mb.finish() CRASHES under typed ABI.** MirBody construction copies nested
List<MirLocal> containing Type enums, triggering segfault in memmove. This means
the struct-based analysis modules (borrow.vl, escape.vl, lifetime.vl, dce.vl)
cannot be activated via the original plan. The flat analysis in passes.vl remains
the working implementation and provides correct borrow/escape/lifetime/DCE counts.

**P-LIVE-028 is PARTIALLY RESOLVED:** Typed ABI fixed the original cross-module
struct parameter issue, but large nested struct CONSTRUCTION (not just return)
is still fragile. The flat passes.vl workaround is now the permanent implementation
until velac2 gets native struct copy support (likely requires codegen improvements
for deep struct copy with enum fields).

### Remaining Blocker

The root cause is velac1's codegen for struct construction with nested enum fields.
When `MirBuilder.finish()` copies `List<MirLocal>` (where MirLocal contains a Type
field, which is a tagged union), the generated memmove operates on incorrect sizes.
This is a velac1 codegen limitation, not an ABI issue.

**Path forward:** Either:
1. Fix velac1's struct copy codegen for nested enum fields (hard, stage1 change)
2. Restructure analysis modules to use flat data (like passes.vl already does)
3. Wait for velac2 to self-host with proper struct copy support

Option 2 is the practical choice — passes.vl already works.

## Phased Implementation (REVISED)

### Phase 1: ~~Construct MirBody in builder.vl~~ BLOCKED

~~The builder already has all the data but passes it flat.~~

**BLOCKED:** `mb.finish()` crashes. MirBody construction with nested Type enums
triggers segfault in memmove under current velac1 codegen.

### Phase 2: Call standalone borrow + lifetime (MEDIUM risk)

Wire the two simplest standalone modules:
- `check_borrows(&body, &cfg)` — returns BorrowResult
- `check_lifetimes(&body, &cfg)` — returns LifetimeResult

**Changes:**
- Import check_borrows, check_lifetimes into builder.vl
- Call after CFG analysis, store results in module-level state
- Add getter functions for error counts
- Compare results against flat passes.vl (validation)

### Phase 3: Call standalone escape analysis (MEDIUM risk)

Wire escape analysis (depends on lifetime results):
- `analyze_escapes(&body, &cfg, &lifetimes)` — returns EscapeResult

**Changes:**
- Import analyze_escapes into builder.vl
- Call after Phase 2 lifetime analysis
- Store EscapeResult, add getters

### Phase 4: Call standalone DCE (LOW risk)

Wire dead code elimination:
- `eliminate_dead_code(&body, &cfg, &liveness)` — returns DceResult

**Changes:**
- Requires LivenessInfo from analysis.vl (compute_liveness)
- Call after Phase 3, store DceResult

### Phase 5: Diagnostic wiring + tests (LOW risk)

- Wire BorrowError/EscapeError/LifetimeError to error output pipeline
- Add tests that verify per-error source positions
- Add tests for edge cases (multiple borrows, nested arenas, complex escape paths)
- Update existing t425-t428 tests if output format changes

### Phase 6: Remove flat passes.vl workaround (cleanup)

Once standalone modules are verified:
- Remove inline analysis code from passes.vl
- Remove packed i64 result getters
- Simplify passes.vl to just orchestrate module calls
- Update P-LIVE-040 comment (constraint no longer applies)

## Tasks

- [ ] `p028-body-construct` — Construct MirBody in mir_build_and_cfg via finish()
- [ ] `p028-cfg-construct` — Construct CfgInfo struct from flat reachable/rpo data
- [ ] `p028-borrow-wire` — Call check_borrows() from builder, store BorrowResult
- [ ] `p028-lifetime-wire` — Call check_lifetimes() from builder, store LifetimeResult
- [ ] `p028-escape-wire` — Call analyze_escapes() with lifetime results
- [ ] `p028-dce-wire` — Call eliminate_dead_code() with liveness data
- [ ] `p028-diagnostics` — Wire per-error diagnostics to stderr output
- [ ] `p028-test-borrow` — Test: borrow conflict with source position
- [ ] `p028-test-escape` — Test: escape via return with diagnostic
- [ ] `p028-test-lifetime` — Test: arena lifetime violation
- [ ] `p028-test-dce` — Test: dead code removed count
- [ ] `p028-validate` — Cross-validate flat vs struct results (temporary)
- [ ] `p028-cleanup` — Remove flat passes.vl inline analysis

## Risks & Mitigations

| Risk | Severity | Mitigation |
|------|----------|-----------|
| MirBody too large for struct return | MEDIUM | Under typed ABI, returns via ptr. Test with simple fn first. |
| CfgInfo construction fails | LOW | Data already exists in flat form; just wrap in struct |
| builder.vl exceeds 700 LOC | LOW | Extract struct construction into helper (mir_analysis.vl) |
| Regression in existing MIR tests | MEDIUM | Run t374-t380, t395-t396, t425-t428 after each phase |
| Self-host breakage | MEDIUM | Verify velac2_self builds after each phase |

## Files Affected

| File | Change |
|------|--------|
| `bootstrap/stage2/src/mir/builder.vl` (665 LOC) | Add MirBody/CfgInfo construction + analysis calls |
| `bootstrap/stage2/src/mir/passes.vl` (368 LOC) | Eventually simplify; Phase 6 cleanup |
| `bootstrap/stage2/src/main.vl` (872 LOC) | Update result reading to use rich structs |
| `bootstrap/tests/BUILD.bazel` | New test rules |
| `bootstrap/tests/velac2/t459_*.vl` | New analysis tests |

## Success Criteria

- [ ] All 4 standalone modules called and producing results
- [ ] BorrowResult/EscapeResult/LifetimeResult/DceResult returned correctly
- [ ] Per-error diagnostics include source positions
- [ ] All 259+ tests pass
- [ ] Self-host builds (velac2_self)
- [ ] s216-borrow, s216-escape, s216-lifetime, s216-dce marked done
