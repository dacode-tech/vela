# S2.16 — Activate MIR Structured Analysis Passes

## Problem
Four analysis passes (borrow, escape, lifetime, dce) are blocked because:
1. ~~MirBody construction crashes~~ → FIXED (commit a1e6303)
2. Chained field.method calls on intermediate variables (from List.__index)
   skip field access under i64 ABI — the codegen doesn't track element types

## Approach
Fix each analysis pass file to use explicit cross-module getter calls for
struct field access on intermediate variables. Pattern:
- `blk.stmts` → `MirBlock.__field_get_stmts(blk)`
- `stmt.kind` → `MirStmt.__field_get_kind(stmt)`
- `a.dest.local_id` → `MirPlace.__field_get_local_id(MirAssign.__field_get_dest(a))`

Phased activation — fix files then wire pipeline:
1. Fix cfg.vl (1 issue: blk.terminator)
2. Fix borrow.vl (~8 issues)
3. Fix lifetime.vl (~8 issues)
4. Fix escape.vl (~20 issues, depends on lifetime)
5. Fix dce.vl (~8 issues)
6. Wire pipeline: builder.vl calls analyze_cfg → passes → report errors
7. Tests and verification

## Todos
- [ ] s216-fix-cfg — Fix blk.terminator in cfg.vl analyze_cfg
- [ ] s216-fix-borrow — Fix chained accesses in borrow.vl
- [ ] s216-fix-lifetime — Fix chained accesses in lifetime.vl
- [ ] s216-fix-escape — Fix chained accesses in escape.vl
- [ ] s216-fix-dce — Fix chained accesses in dce.vl
- [ ] s216-wire-pipeline — Wire structured passes into mir_build_and_cfg
- [ ] s216-test — Add tests for structured analysis pass output
- [ ] s216-commit — Dual-model review + commit
