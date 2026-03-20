# P-LIVE-040: Multi-Flag CLI + MIR Crash

**Status**: DEFERRED — i64 ABI instability, no source-level fix possible  
**Workaround**: Use `--mir` alone (auto-enables HIR validation)  
**Resolution**: Typed seed (eliminates i64 ABI)

## Summary

ANY two-flag combination with `--mir` causes a SIGSEGV in `mir_build_and_cfg+236`
(NULL deref in successor-edge loop). This is not a source-level bug — it's binary-level
sensitivity to CLI parsing iteration count and struct field value patterns under i64 ABI.

## Crash Details

- **Location**: `mir_build_and_cfg + 236` → `ldr x1, [x8]` with x8=0
- **Cause**: `block_terminators[bid]` returns a terminator whose payload pointer is NULL
- **Trigger**: Multiple CLI arguments cause enough stack/register state variation to
  corrupt MIR builder data during successor-edge extraction

## Exhaustive Flag Testing (20 runs each)

| Combination | Stability | Notes |
|------------|-----------|-------|
| `--mir` alone | 20/20 ✓ | Stable — the workaround |
| `--dump-mir --mir` | 20/20 ✓ | Only 2-flag combo that works |
| `--hir --mir` | 2/20 ✗ | 90% crash rate |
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

## Attempted Fixes (All Failed)

1. **Module-level variable** instead of struct field — still crashes
2. **Code path unification** (identical paths for --mir and --hir --mir) — still crashes
3. **Flag order changes** — no effect
4. **Struct field reorganization** — shifts crash to different location

## Why `--dump-mir --mir` Works

Unknown. Hypotheses:
- Field 11 (`dump_mir`) memory offset happens to not interfere with MIR stack layout
- The specific code path activated by `dump_mir=true` at line 598 creates a separate
  Lowerer that "warms up" heap state (but adding `--dump-mir` to 3-flag combos doesn't help)
- Coincidental alignment — fragile, would break with any code change

## Resolution Path

The typed seed (S2.24 Phase A) will eliminate i64 ABI by using proper LLVM types for
all struct fields, function parameters, and return values. This removes the binary-level
sensitivity that causes the crash.

Until then, `--mir` alone provides identical functionality (auto-enables HIR validation).
