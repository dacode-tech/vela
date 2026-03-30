# DCE Intra-Block Liveness Fix — Analysis & Plan

> Created: 2026-03-30
> Context: Opus review of S2.16 DCE wiring identified soundness gap
> File: bootstrap/stage2/src/mir/dce.vl (is_dead_stmt, lines 95–119)
> Prerequisite: S2.16 DCE wiring (commit 9e20d85)

---

## Problem Statement

`is_dead_stmt()` marks a pure assignment as dead when the destination local
is not in `live_out[block_id]` — the block-level exit liveness. This misses
**intra-block uses**: a local can be read by a later statement in the same
block yet not be live at block exit.

### Concrete Example

```
bb0:
  _1 = 5              ← pure assign, _1 NOT in live_out → DCE marks DEAD ❌
  call foo(_1)         ← NOT pure → kept, but now reads garbage _1
  return
```

The gen/kill computation (analysis.vl:140–156) processes forward within a block.
After `_1 = 5`, `_1` enters the kill set. When `call foo(_1)` reads `_1`:

```
gen_new = gen | (stmt_gen ^ (stmt_gen & kill))
        = {} | ({_1} ^ ({_1} & {_1}))
        = {} | ({_1} ^ {_1})
        = {} | {}
        = {}  ← _1 never enters gen!
```

Since no successor block uses `_1`, `live_out[bb0]` has _1 = 0.
The assignment is incorrectly eliminated.

### Current Impact

**None.** The DCE body (`DceResult.body`) is discarded in `builder.vl:674-676`.
Only the counts (`blocks_removed`, `stmts_removed`) are stored as metrics.
But the counts are inflated (overestimate dead code).

### Why This Matters

The natural next step is feeding `dce_result.body` into the codegen path once
MIR-based codegen is implemented (TECH_DEBT.md P2.2). Without this fix, enabling
DCE output would silently introduce miscompilations.

---

## Root Cause Analysis

The gen/kill formula `gen = gen | (stmt_gen ^ (stmt_gen & kill))` in
`block_gen_kill` (analysis.vl:148) is correct for **block-level** liveness
(computing which locals are live at block *entry*). But `is_dead_stmt` queries
**block-level** `live_out` for a **per-statement** decision.

The fix is straightforward: before declaring an assignment dead, scan the
remaining statements (and terminator) in the same block for any read of the
destination local.

---

## Fix Design

### Option A: Intra-block forward scan in is_dead_stmt (Recommended)

Add a helper function that takes the block's statement list, the current
statement index, and the destination local. It scans statements `[si+1..end]`
plus the block terminator for any read of the local.

```
fn is_used_after(blk_stmts: &List<MirStmt>, si: u64, dest: u64,
                 term: &MirTerminator, num_locals: u64) bool
```

This is O(n²) in the worst case (n = stmts per block) but blocks are typically
small (10-30 stmts). The scan only runs for pure assignments that pass the
`live_out` check, so it's a rare code path.

**Pros**: Simple, local change, no new data structures
**Cons**: O(n²) per block in pathological cases

### Option B: Per-statement liveness array

Compute a `List<u64>` of liveness at each statement position within each block,
working backward from `live_out`. This is a single backward pass per block.

**Pros**: O(n) per block, reusable for other analyses
**Cons**: More memory, more complex, new data structure crosses module boundary

### Option C: UseDefInfo-based check

The existing `compute_use_def()` in analysis.vl already computes `use_count`
per local. Check if `use_count[dest] > 0` — if so, the local has uses somewhere,
don't eliminate.

**Pros**: Zero additional computation (UseDefInfo already exists)
**Cons**: Too conservative — would keep assignments where the use is in a
different definition chain (e.g., `_1 = 5; _1 = 10; foo(_1)` — the first
assignment to `_1` is truly dead but `use_count[_1]` would be >0).

### Recommendation: Option A

Option A is the right balance of correctness and simplicity. The intra-block
scan runs only for candidate dead statements (pure assigns with dest not in
live_out), keeping overhead minimal. It's also easy to test and verify.

---

## Implementation Plan

### T1. Add `is_used_after` helper to dce.vl

Scan remaining statements and terminator for reads of the destination local.
Reuse the existing `stmt_gen_kill` / `op_reads` from analysis.vl to extract
read sets, or implement a lightweight local-id-in-operand check.

Since `stmt_gen_kill` takes `&MirStmt` (same-module in analysis.vl), and we
need it from dce.vl (cross-module), we should use the already-imported
`analysis.is_pure_assign` pattern. We have two approaches:
- **A1**: Import `stmt_uses` from analysis.vl (add to pub exports)
- **A2**: Inline a simple operand scan in dce.vl

A1 is cleaner since analysis.vl already has the complete read extraction logic.

### T2. Wire into is_dead_stmt

After the `is_live_at_exit` check returns false (suggesting dead), call
`is_used_after()`. If any subsequent statement or the terminator reads the
local, return false (not dead).

```
fn is_dead_stmt(stmt: &MirStmt, block_id: u64, si: u64,
                blk_stmts: &List<MirStmt>, term: &MirTerminator,
                liveness: &LivenessInfo, num_locals: u64) bool
```

Note: `is_dead_stmt` signature needs to expand to include the block context
(statement list, current index, terminator). The caller in `eliminate_dead_code`
(line 52) already has all this data.

### T3. Add regression test

Create a test file that exercises the specific pattern:
1. Pure assignment followed by a call that reads the assigned local
2. The local is NOT live at block exit
3. Verify the program produces correct output (assignment must be kept)

### T4. Verify DCE counts are now accurate

Run the full test suite and compare DCE metrics before/after the fix.
Overestimated `stmts_removed` counts should decrease.

### T5. Update documentation

Remove the "KNOWN LIMITATION" comment from dce.vl and the "counts may
overestimate" caveat from builder.vl.

---

## Effort Estimate

- T1-T2: ~40 lines of new/changed code in dce.vl + analysis.vl
- T3: ~30 lines new test file
- T4-T5: Verification and comment cleanup
- Total: Small change, 1 session
