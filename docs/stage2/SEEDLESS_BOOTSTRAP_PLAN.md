# Seedless Bootstrap — Design Plan

> **Goal:** Eliminate the frozen seed dependency. Build velac2 directly from
> velac1 without a pre-compiled seed, removing the chicken-and-egg problem
> that blocks P0.2 (bootstrap refresh).
>
> **Status:** Phase A-D COMPLETE. velac2 builds from velac2_bootstrap (no frozen seed).
> 6/7 feature tests pass (t815 blocked by velac2_frozen dependency).
> **Related:** STAGE21_PLAN.md (frozen seed design), PLUGGABLE_COMPONENTS_PLAN.md P0.2

## Problem

The frozen seed (`bootstrap/stage2/seed/*.ll`) is a shortcut that bypasses
velac1's compilation of the stage2 source. It creates:

1. **Staleness**: Source changes (new functions, renamed symbols) make the
   seed stale. The seed must be refreshed manually.
2. **Chicken-and-egg**: Refreshing the seed requires velac2_self (to produce
   self-compiled IR). But velac2_self requires velac2, which requires
   velac2_frozen, which requires the seed.
3. **Fragility**: `bazel clean` destroys the cached velac2_frozen binary,
   exposing the stale seed and breaking the build entirely.
4. **Maintenance burden**: 11 bridge/ override files (~4,013 LOC) exist to
   work around velac1 codegen limitations. The seed avoids them in the
   default path but they're still needed for the full bootstrap chain.

## Current Bootstrap Chain

```
velac0 (Go) → velac1 (stage1) → velac1_self (self-hosted stage1)
                                        ↓
                               velac2_bootstrap (bridge codegen + src)
                                        ↓
                               velac2_frozen (from frozen seed)  ← SHORTCUT
                                        ↓
                                    velac2 (production)
                                        ↓
                               velac2_self (self-hosted, proof only)
```

The **shortcut** is velac2_frozen: instead of velac1 compiling the stage2
source (slow, has bridge limitations), the seed provides pre-compiled IR.

## Proposed Seedless Bootstrap

```
velac0 (Go) → velac1 (stage1) → velac1_self (self-hosted)
                                        ↓
                               velac2_bootstrap (bridge codegen + src)
                                        ↓
                                    velac2 (production)
                                        ↓
                               velac2_self (self-hosted)
```

**No frozen seed.** velac2_bootstrap (built by velac1) compiles the full stage2
source to produce velac2. The build is slower (velac1 compiles ~317 files)
but has no chicken-and-egg problem.

## Challenges

### 1. velac1 parser limitations (P-LIVE issues)

velac1's parser (from stage1 source) can't handle:
- `when feature(...)` blocks (P0.1 feature — json_config.vl)
- Em-dashes `—` in comments (P-LIVE-008)
- Multi-line function signatures with first param on next line (P-LIVE-002)
- Multi-line function calls with first arg on next line (P-LIVE-002)

**Fix**: Source-level fixes (replace em-dashes, reformat signatures/calls).
For `when feature`: either fix velac1's parser (stage1 source) or exclude
json_config.vl from velac2_bootstrap and provide a stub.

### 2. Bridge codegen segfault on lexer.vl/parser.vl

The bridge codegen (simplified codegen in bridge/) segfaults during IR
generation for lexer.vl and parser.vl.

**Investigation findings:**
- Segfault is in `_platform_strlen` (strlen on null pointer, address 0x0)
- Occurs during IR generation phase (after MIR analysis, before any IR output)
- Zero bytes of IR output produced before crash
- Simple files (fn main, json_config) compile fine
- The crash is likely in the codegen setup (module init, struct registration,
  enum registration) where a string variable is null

**Next steps:**
- Get deeper backtrace (stack may be corrupted — try `register read lr`)
- Try binary search: compile minimal files with struct/enum/match to isolate
- Check bridge/codegen/decl_types.vl (struct/enum registration) for null strings
- Compare bridge/codegen/expr_match.vl null guard vs src version (7 vs 10 matches)

### 3. linkonce_odr weak symbol issue

velac1 generates `define linkonce_odr` for `pub fn`. The macOS linker
discards `linkonce_odr` (weak) symbols, causing undefined symbol errors.

**Fix**: Change `linkonce_odr` to `weak` in the vela_library rule output,
or use `llvm-link` to merge .ll files before compilation.

### 4. `__` prefix stripping

velac1 strips `__` from function definitions (e.g., `__json_pool_acquire`
→ `@json_pool_acquire`) but preserves `__` in calls. The names don't match.

**Fix**: Add alias stubs for `__`-prefixed functions, or fix velac1's
codegen to preserve `__` in definitions.

### 5. Method call interception on parameters

The bridge codegen intercepts `Map.has()` on local variables but not on
function parameters. This generates `@features.has(key)` (broken) instead
of `@Map.has(features, key)` (correct).

**Fix**: Copy parameters to local variables at function entry (already
implemented in parser.vl for P0.1).

## Implementation Steps

### Phase A: Fix velac1 compatibility (source-level)

- [ ] A.1: Fix em-dashes in all stage2 source files (sed `—` → `--`)
- [ ] A.2: Fix multi-line function signatures (put first param on `fn` line)
- [ ] A.3: Fix multi-line function calls (put first arg on same line)
- [ ] A.4: Exclude json_config.vl from velac2_bootstrap (or strip `when feature`)
- [ ] A.5: Add `Map.has` to stage1 runtime (for P0.1 parser fix)
- [ ] A.6: Add `UseDecl.len` stub to stage1 runtime
- [ ] A.7: Add `__`-prefix alias stubs for runtime functions

### Phase B: Fix bridge codegen segfault

- [ ] B.1: Get lldb backtrace for lexer.vl segfault
- [ ] B.2: Identify the broken bridge codegen function
- [ ] B.3: Fix the bridge source
- [ ] B.4: Verify velac2_bootstrap can compile lexer.vl and parser.vl

### Phase C: Fix linkonce_odr linking

- [ ] C.1: Add post-processing step to change `linkonce_odr` → `weak`
- [ ] C.2: Or modify vela_library rule to use `weak` instead of `linkonce_odr`
- [ ] C.3: Verify velac2_bootstrap links successfully

### Phase D: Build velac2 from velac2_bootstrap

- [ ] D.1: Build velac2_bootstrap (legacy bootstrap path)
- [ ] D.2: Use velac2_bootstrap to compile all stage2 source → velac2
- [ ] D.3: Verify velac2 works (compile simple files, json_config, etc.)
- [ ] D.4: Run feature tests (t482-t488, t815)

### Phase E: Self-hosting verification

- [ ] E.1: Build velac2_self (velac2 compiles itself)
- [ ] E.2: Verify fixedpoint (velac2 == velac2_self output)
- [ ] E.3: Run full test suite

### Phase F: Remove frozen seed

- [ ] F.1: Change `compiler_ll` to use `velac2_bootstrap` instead of `velac2_frozen`
- [ ] F.2: Remove `bootstrap/stage2/seed/` directory
- [ ] F.3: Remove `velac2_frozen` target
- [ ] F.4: Update STAGE21_PLAN.md
- [ ] F.5: Update BUILD.bazel (remove seed-related targets)

## Trade-offs

| | Frozen seed (current) | Seedless (proposed) |
|---|---|---|
| Build speed | Fast (pre-compiled IR) | Slow (velac1 compiles ~317 files) |
| Maintenance | High (must refresh seed) | Low (no seed to refresh) |
| Chicken-and-egg | Yes (seed refresh blocked) | No (direct bootstrap) |
| velac1 workarounds | Bypassed in default path | Always needed |
| `bazel clean` safety | Fragile (exposes stale seed) | Safe (rebuilds from velac1) |

The main trade-off is build speed: the seedless approach is slower because
velac1 must compile all stage2 source files. But the maintenance burden is
much lower, and the build is more robust.
