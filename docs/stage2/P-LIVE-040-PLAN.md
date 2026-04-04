# P-LIVE-040: Multi-Flag CLI + MIR Crash

**Status**: RESOLVED (2026-03-28), re-validated (2026-04-04)  
**Current behavior**: `--hir --mir` is stable on both `velac2` and `velac2_self`  
**Remaining blocker**: bridge elimination layout sensitivity (tracked separately)

## Summary

Historical failure: many multi-flag combinations with `--mir` crashed in
`mir_build_and_cfg+236` (NULL deref in successor-edge loop). The root cause was enum
match codegen dereferencing null/0 payload variants without a guard.

This specific crash class is now fixed by match null-guard codegen. Current retest:
- `velac2 --hir --mir ...` : 20/20 pass
- `velac2_self --hir --mir ...` : 20/20 pass

## Historical Crash Details (resolved)

- **Location**: `mir_build_and_cfg + 236` → `ldr x1, [x8]` with x8=0
- **Cause**: `block_terminators[bid]` could return payload values encoded as null/0
  (`TYPE_VOID`) that were dereferenced as heap pointers without a null guard
- **Trigger**: Multiple CLI arguments cause enough stack/register state variation to
  corrupt MIR builder data during successor-edge extraction

## Historical Flag Matrix (pre-fix reference)

| Combination | Stability | Notes |
|------------|-----------|-------|
| `--mir` alone | 20/20 ✓ | Stable — the workaround |
| `--dump-mir --mir` | 20/20 ✓ | Only 2-flag combo that works |
| `--hir --mir` | 2/20 ✗ | 90% crash rate (pre-fix) |
| `--check --mir` | 0/5 ✗ | |
| `--typed-abi --mir` | 0/5 ✗ | |
| `--dump-hir --mir` | 1/10 ✗ | |
| `--no-hir --mir` | 0/10 ✗ | |
| `--test --mir` | 1/10 ✗ | |
| `-o /dev/null --mir` | 0/5 ✗ | |
| `--emit llvm-ir --mir` | 0/5 ✗ | |
| `--mir --mir` | 1/5 ✗ | Same flag twice! |
| `--dump-mir --dump-mir --mir` | 1/20 ✗ | argc=5, warmup doesn't help |
| `--dump-mir --hir --mir` | 0/20 ✗ | argc=5, dump-mir doesn't protect |

## Historical Attempted Fixes (pre-null-guard)

1. **Module-level variable** instead of struct field — still crashes
2. **Code path unification** (identical paths for --mir and --hir --mir) — still crashes
3. **Flag order changes** — no effect
4. **Struct field reorganization** — shifts crash to different location

## Why `--dump-mir --mir` Worked Historically

Unknown. Hypotheses:
- Field 11 (`dump_mir`) memory offset happens to not interfere with MIR stack layout
- The specific code path activated by `dump_mir=true` at line 598 creates a separate
  Lowerer that "warms up" heap state (but adding `--dump-mir` to 3-flag combos doesn't help)
- Coincidental alignment — fragile, would break with any code change

## Resolution

The fix that resolved P-LIVE-040 was the same null-guard strategy as P-LIVE-041:
- In enum match codegen, detect null/0 subject values before GEP-based tag extraction
- Use a safe tag path for no-payload variants
- Merge with phi to avoid null dereference

Retest evidence:
- `docs/stage2/TYPED_ABI_ACTIVATION.md` records 20/20 stability post-fix
- `.agents/stage2/pitfalls-live.md` marks P-LIVE-040 resolved
- `bootstrap/tests:t417_hir_mir_combined` now explicitly runs `--hir --mir`

## Not This Pitfall

Bridge elimination failures caused by minor `.o` size shifts are a different problem
class (layout sensitivity in the seed bridge path). Keep those under bridge/seed ABI
tracking (P-LIVE-039 + bridge elimination docs), not under this resolved CLI crash item.
