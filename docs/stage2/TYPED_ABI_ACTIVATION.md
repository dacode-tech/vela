# Typed ABI Default Activation Plan

> **Updated 2026-07-21:** T.6 (seed refresh) is superseded — the frozen seed
> is deleted (seedless bootstrap). Typed ABI is an opt-in flag, not yet
> default. See [`STATUS.md`](STATUS.md) §7 (P3: Typed ABI as default).

## Goal

Make `--typed-abi` the default codegen mode for velac2, eliminating the i64 ABI
and resolving all 16+ ABI-root pitfalls (P-LIVE-013 through P-LIVE-041).
After this, produce a production-ready `vela` binary via a clean Bazel rule.

## Current State (2026-03-28)

- **T.1–T.5**: ✅ ALL COMPLETE
- **Typed ABI**: Default (`typed_abi: true` in main.vl:111)
- **Self-host**: velac2_self builds, 20/20 stable with MIR
- **Triple build**: velac2_self == velac2_v3 (1,550,552 bytes, 157 files identical)
- **Tests**: 247/247 macOS, 171/174 Docker (3 pre-existing platform issues)
- **P-LIVE-040/041/044**: ALL RESOLVED by match null guard fix (85102e9)

## Bootstrap Chain (current)

```
velac1 --typed-abi → bridge/ + src/ → velac2_seed (1,644,536 bytes)
                                          ↓
                                      src/ → velac2 (1,517,480 bytes)
                                                ↓
                                            src/ → velac2_self (1,550,552 bytes)
                                                      ↓
                                                  src/ → velac2_v3 (1,550,552 bytes) ← fixed point
                                                            ↓
                                                        //vela:vela (production)
```

**Bridge overlay** (5 files, ~3,550 LOC): Provides velac1-compatible overrides for
codegen/codegen.vl, codegen/decl.vl, codegen/expr.vl, codegen/stmt.vl, main.vl.
Four src-only files excluded: stdlib_registry.vl, target_init.vl, test_gen.vl, typed_abi.vl.

## ⚠️ Docker Required

All builds MUST run in Docker with memory limits. The typed ABI activation
changes memory layout fundamentally — any codegen bug could cause unbounded
allocation before crashing. Previous incidents crashed macOS (OOM killer
couldn't act fast enough on OrbStack VM).

```bash
docker run --rm --memory=12g --cpus=8 \
  -v "$(pwd)":/workspace -w /workspace \
  vela-builder:arm64 \
  bazel test //bootstrap/... --disk_cache=
```

---

## Phase T: Typed ABI Default Activation

### T.1 — Flip the default ✅ COMPLETE

**Status**: Already active. `typed_abi: true` in main.vl:111. `--no-typed-abi` implemented.
247/247 tests pass without any flag changes.

### T.2 — Update test expectations ✅ COMPLETE (no changes needed)

**Status**: All existing tests already expect typed ABI output.
No pattern updates were needed — 247/247 pass on macOS, 171/174 Docker.

### T.3 — Self-host with typed ABI default ✅ COMPLETE

**Status**: velac2_self builds successfully. Produces identical IR to velac2
for all test inputs. 136+ source files compile without errors.

### T.4 — Triple build verification ✅ COMPLETE

**Status**: velac2_v3 == velac2_self (1,550,552 bytes both). 157/157 .ll files
byte-identical in fixedpoint_build test. Fixed point reached.
Existing Bazel targets: `velac2_self`, `velac2_v3`, `fixedpoint_build` test.

### T.5 — P-LIVE pitfall re-test ✅ COMPLETE

**Status**: All 16 ABI-root pitfalls resolved (commit 85102e9).

**Root cause found**: velac2's match codegen for payload enums directly dereferences
the subject as a heap pointer without checking for null/0 values. No-payload variants
like `Type.Void` are `constant i64 0` in module globals → NULL dereference crash.

**Fix**: Added null guard in `codegen_match()`, `codegen_propagate()`, `codegen_fallback()`
(expr.vl). Before GEP-based tag extraction: `icmp eq subject, 0` → if null, use AND-mask
for tag; if non-null, GEP. Merge via phi. Matches pattern velac1 already generates.

**Results** (20-run stability on velac2_self):
- P-LIVE-040 (--hir --mir crash): 20/20 stable ✅
- P-LIVE-041 (mir_multi flaky): 20/20 stable ✅
- P-LIVE-044 (chained field access): pass ✅

See `pitfalls-live.md` "T.5 Final Retest" section for full details.

### T.6 — Bootstrap verification ✅ COMPLETE

**Goal** (adapted): Verify bootstrap chain stability after T.5 null guard fix.

**Original plan** called for copying src/ → seed/ (frozen snapshot). This was
superseded by P0.2 (commit 0dd1fbe) which eliminated the 149-file seed/ directory
and replaced it with a 5-file bridge/ overlay. The bridge mechanism is simpler,
more maintainable, and doesn't require a separate frozen snapshot.

**Current bootstrap architecture**:
- **Bridge** (5 files): Provides velac1-compatible codegen overrides
- **src/ exclusions** (4 files): stdlib_registry, target_init, test_gen, typed_abi
- **Three-phase build**: pass1 (--typed-abi) → func_types manifest → pass2 (--typed-abi + func_types)

**Verification results** (2026-03-28):
- `bootstrap_chain` test: 5/5 compilers produce valid IR ✅
- `fixedpoint_build` test: 157/157 .ll files byte-identical ✅
- Full chain: velac1 → velac2_seed → velac2 → velac2_self → velac2_v3 ✅
- Fixed point: velac2_self == velac2_v3 (1,550,552 bytes) ✅

### T.7 — Production `vela` binary rule

**Status**: ✅ Already exists. `//bootstrap/stage2:vela` genrule copies velac2_self.
Top-level alias `//vela:vela` also exists (commit 48123bb). Tagged "manual".

**Remaining**:
- Remove `manual` tag to build by default
- Version string in binary (`vela --version`)
- Install script for PATH

### T.8 — Unblock B.3a-c analysis passes

**Goal**: With typed ABI default, multi-field struct returns work.
Activate borrow/escape/lifetime passes.

**Changes**:
- Wire `check_borrows()`, `analyze_escapes()`, `analyze_lifetimes()`
  into main.vl MIR block (similar to how B.3d added dead blocks)
- These return `BorrowResult`, `EscapeResult`, `LifetimeResult` structs
- Under typed ABI, multi-field struct returns should work correctly

**Verification**: Run full suite with `--mir` enabled by default.

---

## Execution Order & Dependencies

```
T.1 (flip default) ──→ T.2 (fix test patterns) ──→ T.3 (self-host)
                                                        │
                                                        ▼
                                                    T.4 (triple build)
                                                        │
                                                        ▼
                                              T.5 (pitfall re-test)
                                                        │
                                                        ▼
                                              T.6 (seed refresh)
                                                        │
                                                        ▼
                                              T.7 (vela binary rule)
                                                        │
                                                        ▼
                                              T.8 (unblock B.3a-c)
```

T.1 and T.2 are tightly coupled (flip → fix tests). Could be one task.
T.5 can partially overlap with T.3/T.4. T.8 is independent once T.3 passes.

## Docker Commands

```bash
# Build Docker image (if not already done)
docker build --platform linux/arm64 -t vela-builder:arm64 docker/

# T.1-T.2: Flip default + run tests
docker run --rm --memory=12g --cpus=8 \
  -v "$(pwd)":/workspace -w /workspace \
  vela-builder:arm64 \
  bazel test //bootstrap/... --disk_cache= --cache_test_results=no

# T.3: Self-host
docker run --rm --memory=12g --cpus=8 \
  -v "$(pwd)":/workspace -w /workspace \
  vela-builder:arm64 \
  bazel build //bootstrap/stage2:velac2_self --disk_cache=

# T.4: Triple build
docker run --rm --memory=12g --cpus=8 \
  -v "$(pwd)":/workspace -w /workspace \
  vela-builder:arm64 \
  bazel build //bootstrap/stage2:velac2_v3 --disk_cache=
```

## Success Criteria

- [ ] `--typed-abi` is default (no flag needed)
- [ ] `--no-typed-abi` provides fallback
- [ ] 185+ tests pass under typed ABI default
- [ ] velac2_self builds and works (self-host)
- [ ] Triple build: v2 == v3 (byte-identical)
- [ ] 12+ ABI-root pitfalls resolved
- [ ] `bazel build //bootstrap/stage2:vela` produces production binary
- [ ] B.3a-c analysis passes unblocked
