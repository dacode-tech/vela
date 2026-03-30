# S2.16+ Analysis: Next Steps After MIR Pass Activation

> Created: 2026-03-30
> Context: S2.16 structured MIR analysis passes activated (commit 9fb2cdb)
> Prerequisite: P-LIVE-028 resolved, P-LIVE-040 resolved

---

## Current State Summary

### What's Working
- **163 velac2 tests** pass (275/276 full suite, 1 pre-existing platform failure)
- **Structured MIR passes wired**: `analyze_cfg → check_borrows → check_lifetimes → analyze_escapes`
- **Results stored**: `mir_result_struct_borrow_errors()`, `_lifetime_errors()`, `_escape_errors()`
- **HIR + MIR enabled by default** in production path (T.8)
- **Flat bitmask passes** (passes.vl) still run in parallel for comparison

### What's NOT Working / Missing

| Gap | Severity | Effort | Description |
|-----|----------|--------|-------------|
| **DCE not wired** | MEDIUM | Trivial (5 lines) | `eliminate_dead_code()` exists in dce.vl but not called in pipeline |
| **Analysis errors non-fatal** | LOW | Design decision | Borrow/lifetime/escape errors are stored but don't halt compilation |
| **Codegen ignores MIR** | MEDIUM | Large (future) | Codegen reads AST directly; MIR optimization results discarded |
| **TECH_DEBT.md stale** | LOW | 30 min | 15+ items need status updates |
| **TASKS.md stale** | LOW | 10 min | 4 S2.16 checkboxes unchecked but done |
| **Pitfalls-live.md stale** | LOW | 20 min | P-LIVE-028 resolved, others improved |

---

## Findings

### 1. DCE Pipeline Gap

`dce.vl` provides `run_dce(body, cfg)` which internally computes liveness via
`analysis.vl`'s `compute_liveness()`. The convenience wrapper handles everything —
just needs one call added to `mir_build_and_cfg` after the escape analysis.

```
Current:  finish → analyze_cfg → check_borrows → check_lifetimes → analyze_escapes → flat_passes
Missing:  ─────────────────────────────────────────────────────────── → run_dce ──→ flat_passes
```

### 2. TECH_DEBT.md Staleness (15 items)

| Section | Issue | Action |
|---------|-------|--------|
| Phase B.3a-c | Listed as "BLOCKED on typed ABI" | Update: ACTIVATED (commit 9fb2cdb) |
| P0.1-P0.4 | Listed as "not activated" | Update: DONE (s224 commits) |
| Priority 3 table | s216-* listed as blocked | Update: all DONE |
| s213-trait-bound | Listed as blocked by P-LIVE-025 | Update: DONE |
| s214-secret | Listed as blocked by P-LIVE-027 | Update: DONE |
| P-LIVE-028 | Listed as CRITICAL in pitfall table | Update: RESOLVED |
| Metrics section | "185/185 tests" | Update: 275/276 tests |
| Metrics section | "38 pitfalls, 2 resolved" | Update: 5+ resolved |
| Metrics section | "11 blocked tasks" | Update: 4 blocked |
| S2.27 gate | Checkboxes unchecked | Update: several now done |
| P-LINUX-002 | "ROOT CAUSE ❌" | Update: FIXED ✅ (B.5c) |

### 3. TASKS.md Checkbox Gaps

These S2.16 tasks are DONE but unchecked:
- `s216-escape` — Escape analysis (activated in pipeline)
- `s216-borrow` — Borrow analysis (activated in pipeline)  
- `s216-lifetime` — Arena lifetime correctness (activated in pipeline)
- `s216-dce` — Dead code elimination (code fixed, not yet wired)

### 4. Pitfalls Update

P-LIVE-028 is fully resolved. Several others improved per T.5 retest:
- P-LIVE-029 (heap enums): RESOLVED
- P-LIVE-019, 023, 024: Partially improved
- P-LIVE-041 (mir_multi flaky): Improved (60%→29% failure rate)

---

## Implementation Plan

### Phase 1: Wire DCE + Update Docs (this session)

**T1. Wire DCE into pipeline** (~5 lines in builder.vl)
- Import `dce { run_dce, dce_removed_count }`
- Call `run_dce(mir_body, cfg_info)` after escape analysis
- Add `_struct_dce_removed` module var + pub fn getter
- Test: existing t475 should still pass, add t476 for DCE verification

**T2. Update TASKS.md** (check S2.16 boxes)

**T3. Update TECH_DEBT.md** (refresh all 15 stale items)

**T4. Update pitfalls-live.md** (mark P-LIVE-028 resolved)

### Phase 2: Phase C Compiler Polish (future sessions)

With MIR passes activated, the next most impactful work is Phase C
from TECH_DEBT.md — compiler bugs fixable without ABI changes:

| Task | Issue | Impact |
|------|-------|--------|
| C.1 | P-LIVE-031: Escape sequences | HIGH — `\n` → literal `\n` |
| C.2 | P-LIVE-033: Hex literals | MEDIUM — `0xFF` → `0` |
| C.3 | P-LIVE-011/020: Module constants | HIGH — const values = 0 |
| C.4 | P-LIVE-036: String interpolation | MEDIUM — `{` always triggers |

### Phase 3: Stdlib Enhancement (parallel track)

JSON, crypto, networking improvements can proceed in parallel
since they don't touch the core compiler.
