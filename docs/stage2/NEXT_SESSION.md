# Next Session — Pick-Up Guide

> **Written:** 2026-08-10, end of the async-perf / embedded-memory session
> **Updated:** 2026-08-10, end of the TD-STRUCT-01 session (counts refreshed)
> **Tree state:** `0178b1b`, 11 commits ahead of `989f1d4^`, plus the
> TD-STRUCT-01 change uncommitted in the working tree
> **Read `STATUS.md` first** — it is the single source of truth. This file is
> the *resume* context: what just happened, what is safe to trust, and the
> concrete next tasks with enough detail to start without re-deriving anything.

---

## 0. Sixty-second orientation

```bash
bazel test //bootstrap/... --keep_going 2>&1 | grep -E "^Executed"
# EXPECT: "Executed N out of 780 tests: 735 tests pass, 2 fail to build,
#          36 fail locally, and 7 were skipped"
```

**Keep these two numbers current.** This section's whole purpose is "run this,
compare the Executed count", so a stale total is the costliest kind of rot here.
780/735 is after TD-STRUCT-01, which added 11 targets in three commits:
769/724 → 775/730 (6 `t931_*` regression tests) → 778/733 (3 static guard
targets) → 780/735 (2 checker self-tests).

**Read the `Executed` line, not the exit status.** Two things look similar and
are completely different:

| What you see | Meaning |
|---|---|
| `Executed N out of 780` + a few `ERROR: ... failed: (Exit 1)` lines | **Normal.** Those are the 2 known fail-to-build targets (`t507_json_parse`, `t759_cache_repro`). |
| `Executed 0 out of 11` and/or `ERROR: Analysis of target ... failed` | **Broken build graph.** Nothing ran. Fix this before anything else — this exact state hid a broken `velac2_self` for several commits. |

37 failures are expected and documented (`STATUS.md` §6). **Zero new failures**
is the bar for every change. To diff against the baseline:

```bash
bazel test //bootstrap/... --keep_going 2>&1 \
  | grep -E "^//.*(FAILED|NO STATUS)" | sed 's/ .*//' | sort > /tmp/after.txt
# compare with a run from before your change; the lists must be identical
```

Five invariants are now machine-guarded. Do not let any of them slip:

| Invariant | Guard |
|---|---|
| Self-hosting (velac2 compiles itself, fixed point) | `fixedpoint_{token,lexer,main}`, `repro_velac2_*`, `bootstrap_chain` — all in `:all` |
| Call/callee **parameter** ABI agreement = 0 | `//bootstrap/stage2:t921_call_abi_compiler_ll`, `//bootstrap/tests:t921_call_abi_{default,test_mode}` |
| No struct literal disagrees with the declared layout (TD-STRUCT-01) = 0 | `//bootstrap/stage2:struct_lit_layout_test`, `:struct_lit_layout_bridge_test` |
| No field read goes through another struct's accessor (H-S2-011) = 0 | `//bootstrap/stage2:t931_field_getter_compiler_ll` |
| Async benchmarks actually do their work | `bench_async`, `bench_async_lto` self-verify and are in `velac2_all` |

The two new ones (rows 3 and 4) are **threshold-0 gates over ordinary source**,
so a false positive in the checker breaks the build on innocent code (a
`/* */` block comment was enough, before this round). Both checkers therefore have
their own self-tests — `//bootstrap/tests:check_struct_lit_selftest` and
`:check_field_getter_selftest`. They live under `//bootstrap/tests` because
`bazel test //bootstrap/...` is the canonical command and there is no CI: a test
target in `//scripts` is an orphan that never runs. If you touch either checker,
run its self-test.

The field-getter gate compares ~2% of the tree's field reads (it prints the
breakdown). Treat a pass as evidence, not as a general invariant.

---

## 1. What happened this session

### Started as
"Re-validate `docs/stage2/ASYNC_PERF_ANALYSIS.md`, and think about embedded/MCU
size-vs-perf tradeoffs."

### Became
A retraction, four compiler fixes, two new language features, and the discovery
that the project's test command had not been running.

| Commit | What |
|---|---|
| `989f1d4` | **Retracted** the "LTO makes Vela 4.3× faster than Rust" claim. It compared two different programs, one of which silently dropped 99.7% of its tasks. Honest figure: 85 → 18 ns/task (~4.7×), i.e. roughly parity with Rust |
| `f6a765b` | **R1** — async benchmarks self-verify (`completed == n`, `sum == n(n+1)/2`), print timings only after verification, and run in CI |
| `5d27c23` | **R2** — wired the LLVM middle-end optimizer; `-O0..-Oz` now exist. Default unchanged and byte-identical. Exposed TD-OPT-01 and TD-OPT-02 |
| `5b0eb90`, `e43bf7b` | Embedded analysis: coroutine frames, arenas, containers |
| `5d1ddac` | **TD-OPT-01** (enum `ptr`/`i64` ABI) + **EM1** (`[N]T` fixed arrays) |
| `581618a` | **EM2** — `&[T]` fat-pointer slices |
| `fcdb7b0` | **TD-OPT-03** — call/callee ABI mismatches **6029 → 0**, permanently guarded |
| `7575c19` | **TD-VAR-01** + **the self-host CI gap** |

### Things worth knowing before you trust anything

1. **`bazel test //bootstrap/...` had been executing 0 tests** for an unknown
   length of time. A single missing `visibility` attribute made one target fail
   *analysis*, and Bazel aborts the whole build rather than skipping it.
   `--keep_going` does not rescue an analysis error. This is why a broken
   `velac2_self` survived several commits.
2. **`repro_all`** — the suite carrying every self-host guard — was an **orphan**
   referenced by nothing. Now in `:all`.
3. **Two workers correctly refused instructions I gave them.** Once on
   TD-OPT-03 (my triage was inverted; following it would have created 3331 new
   mismatches) and once on TD-VAR-01 (the general fix measured identical to the
   narrow one, but the narrow one is safer because `type_name` also drives
   method resolution). If a worker pushes back with cross-module evidence,
   take it seriously.
4. **Review caught memory-safety holes in both EM1 and EM2 first cuts** — five
   and seven respectively, including a silent wrong answer and a silently
   dropped store. Neither would have been caught by the test suite as written.
   Budget for review on anything touching codegen.

---

## 2. Recommended order for the next session

### ✅ Done: TD-STRUCT-01 — struct-literal layout truncation

**FIXED 2026-08-10.** All 7 truncating literals now name every declared field
at its declaration-order position, `codegen_struct_lit` raises a hard error
instead of silently dropping the store, and
`//bootstrap/stage2:struct_lit_layout_test` (plus the bridge variant) holds the
count at 0. `const a: &mut i64 = &mut x` type-checks again. Details, the
residual uniform-truncation gap, and the follow-on IDs are in
`docs/stage2/TECH_DEBT.md` → TD-STRUCT-01.

Two follow-ons were filed rather than folded in:

- **TD-TYPES-02** 🟠 — `&mut T` does not narrow to `&T` (nor `&mut [T]` to
  `&[T]`). Sound but over-strict; it only became reachable once `is_mut` was
  readable. Pinned by `:t931_check_ref_narrow_err` and `:t996_check_slice_mut`.
- **TD-FIELD-01** 🟠 — the bridge's `codegen_field` resolves a field by *name*
  when the receiver's type is unknown, and returns the receiver pointer when
  even that fails. Found via TD-STRUCT-01's new hard error; it was a live heap
  over-read in `mir/analysis.vl` and a permanently-false escape-analysis
  fixed point in `mir/escape.vl`. Nine mode-1 sites in four files, all fixed,
  and the wrong-getter half is guarded at 0 by
  `//bootstrap/stage2:t931_field_getter_compiler_ll` — over the ~2% of getter
  sites it can attribute to a call, which the run prints. The receiver-pointer
  half is not *reliably* detectable from IR; the `trunc <struct-returning call>
  to i1` subset is, and is a filed follow-up. Until then declare-above-use
  discipline is the protection — see H-S2-011, and H-S2-003 beside it.

The EM2 workaround noted below can now be revisited: slice mutability no longer
*has* to come from storage class, because the `mut` token is readable again
(`codegen/slice_fat.vl`, `sl_borrow_mut`).

### 🔴 First: TD-OPT-04 — return-type mismatches

The last blocker for making `-O` the default. Freshly measured over
`bazel-bin/bootstrap/tests/*.ll`: **260 intra-module** return-type mismatches
plus ~62 `declare`/`define` disagreements.

| callee | declared | called as | sites |
|---|---|---|---|
| `__vela_string_concat` | `ptr` | `i64` | 69 |
| `fs_path_join` | `i64` | `ptr` | 52 |
| `__vela_i64_to_string` | `ptr` | `i64` | 46 |
| `__vela_string_from_ptr_len` | `ptr` | `i64` | 34 |
| `malloc` | `i8*` | `ptr` | 15 |
| `User_json_serialize` | `i64` | `ptr` | 4 |

**Why this is harder than TD-OPT-03 was.** The parameter side had a single
chokepoint (`vela_build_call`) where coercion could be applied structurally.
The return side does not: adopting the callee's return type at the call would
retype every downstream value, and the rest of codegen assumes the native
integer. So each family must be fixed at its **declaration** together with its
consumers.

**Direction differs per family — resolve against the real `define`, cross-module,
before choosing.** The `json_*` group runs opposite to the rest (declared `ptr`
via `.vlmeta`, defined `i64`); there the *definition* needs typing, not the
declaration. This is exactly the trap my TD-OPT-03 triage fell into.

A measurement script for the return side is worth writing as the first step
(mirror `scripts/check_call_abi.py`, which already has the parsing machinery)
and adding as a fourth ratcheting guard.

### 🟠 Then, in rough value order

- **TD-ARR-01** — no bounds check on dynamic `[N]T` / `&[T]` **indices**.
  (Dynamic slice *ranges* are already clamped.) `codegen/bounds_check.vl`
  (DEC-123) exists with zero call sites and is the natural home. DEC-028 says
  bounds checking is mandatory, so this also closes a spec gap.
- **TD-ALLOCA-01** — allocas are emitted at the insert point, not the entry
  block, so any alloca in a loop leaks stack until return (SIGSEGV at ~524k
  iterations at `-O0`). Compiler-wide; EM2's slice header is currently the only
  exception. Fix = an entry-block alloca helper used by every site.
- **EM3** — consume the escape analysis that already runs. MIR reports ~479
  stack-promotable allocations per compile and `expr_compound.vl` ignores all of
  them, heap-allocating every struct literal. **Pure win on every target**, not
  just MCU — this is the highest-value item in the embedded track.
- **TD-DIAG-01** — `Checker.error` discards `pos`, so no diagnostic in velac2
  carries a source location. EM1+EM2 added ~35 diagnostics whose usability
  depends on it.

---

## 3. Embedded track (EM) state

`docs/stage2/EMBEDDED_MEMORY.md` is the design doc; the plan table is §4 there.

| | Status |
|---|---|
| **EM1** `[N]T` fixed arrays | ✅ Done. Local `var`/`const` bindings only |
| **EM2** `&[T]` fat-pointer slices | ✅ Done. Enables passing arrays across boundaries |
| **EM3** consume escape analysis | ⬜ **Highest value next** |
| **EM4** real bump arena | ⬜ Blocks the whole C1 tier |
| **EM5** allocator-capability gating | ⬜ Makes `List` on AVR a compile error rather than a link error |
| **EM6** target-width container headers | ⬜ `typed_list.ll` hardcodes `{ptr,i64,i64}` |
| **EM7** `Bitset<N>`, fixed ring buffer | ⬜ |
| **EM8** fix `std.collections` rebuild-per-mutation | ⬜ |

**Note the naming:** the embedded track is **EM1..EM8**. Do not write bare
`M1`/`M2` — `M1` already means the Core Language milestone (tagged
`stage2-m1`). This collision was introduced and then corrected this session.

**The honest headline for embedded:** the async runtime still does not fit on a
2–4 KB device (2136 B fixed + 48 B/task, all `calloc`'d), and there is **no
allocator on bare metal at all** — every struct literal `malloc`s and is never
freed, and no `malloc` exists in any `platform/*_crt0.ll`. EM3+EM4 are the
unblock.

---

## 4. Async performance — where it actually stands

`docs/stage2/ASYNC_PERF_ANALYSIS.md` is corrected and trustworthy as of
`989f1d4`+. Key numbers, all min-of-15 on Apple M2 Max, binaries run directly
(**not** under `bazel test` — that runs targets in parallel and produced a 20×
spread on identical binaries):

| Config | ns/task |
|---|---|
| velac2 default | 85 |
| + `opt -O2` + shim LTO | 18 |
| Rust (`std::mpsc`, *different workload*) | 26 |

`-O` is opt-in and warns on use. It cannot become the default until TD-OPT-04.

**Before publishing any performance number**, read
`.agents/knowledge/workflows/benchmark-validity.md`. It was written after the
retraction and encodes the specific ways this repo has produced false numbers.

---

## 5. Process notes that cost time this session

Both are recorded in `.agents/knowledge/workflows/benchmark-validity.md`
(appendices), but they are worth repeating:

1. **Do not run two workers on one working tree.** One used `git stash` (which
   stashes the *other* worker's in-flight edits) and I later used
   `git checkout HEAD -- <file>` and clobbered a worker's uncommitted work —
   recoverable only via `git fsck` on a stale `git add -A` blob. Use separate
   `git worktree`s, or run sequentially.
2. **Check the test *count*, not the exit status.** See §0.

Also: several files sit at **exactly 700 LOC**, the hard cap
(`array_fixed.vl` is now 697, `expr_compound.vl` is 700). Adding one line
breaks the build discipline. The natural seams are already identified —
`slice_guard.vl` was split out of `slice_fat.vl` for exactly this reason.

---

## 6. Useful commands

```bash
# Full suite (the canonical command — check the Executed count!)
bazel test //bootstrap/... --keep_going 2>&1 | grep -E "^Executed|^ERROR"

# Self-host guards
bazel test //bootstrap/tests:fixedpoint_lexer //bootstrap/tests:bootstrap_chain \
           //bootstrap/tests:repro_velac2_basic --nocache_test_results

# Call-ABI invariant (must stay 0)
python3 scripts/check_call_abi.py --glob 'bazel-bin/bootstrap/stage2/compiler_ll/*.ll' --max 0
python3 scripts/check_call_abi.py --glob 'bazel-bin/bootstrap/tests/*.ll' --max 0

# Struct-literal layout invariant (TD-STRUCT-01, must stay 0 — and every
# fail-closed counter must be 0 too, or the gate silently skipped real code).
# Prefer the bazel targets: they scan src/ and the _BRIDGE_SRCS set separately,
# which is what the compiler actually compiles. Scanning the union by hand
# invents a duplicate declaration for every bridge-overridden struct (it is 0
# today only because CodegenCtx is never constructed cross-file).
bazel test //bootstrap/stage2:struct_lit_layout_test \
           //bootstrap/stage2:struct_lit_layout_bridge_test --nocache_test_results
python3 scripts/check_struct_lit.py bootstrap/stage2/src   # src/ alone, ad hoc

# Wrong-getter field reads (H-S2-011, must stay 0). Prints its own coverage:
# ~2% of getter sites are actually compared, so a pass is evidence, not proof.
# The bazel target passes _COMPILER_LL_SRCS — exactly the unit whose IR it reads.
# The ad-hoc form below passes a superset, which weakens the check.
bazel test //bootstrap/stage2:t931_field_getter_compiler_ll --nocache_test_results
python3 scripts/check_field_getter.py \
  --glob 'bazel-bin/bootstrap/stage2/compiler_ll/*.ll' \
  --src bootstrap/stage2/src --max 0

# The two checkers' own self-tests. Run these if you touch either checker --
# both are threshold-0 gates, so a false positive breaks the build.
bazel test //bootstrap/tests:check_struct_lit_selftest \
           //bootstrap/tests:check_field_getter_selftest --nocache_test_results
# ...and prove they are still reachable from the canonical command:
bazel query 'tests(//bootstrap/...)' | grep selftest
bazel query 'rdeps(//bootstrap/..., //scripts:check_struct_lit.py)'

# -O2 crash sweep (must stay 0 signal exits)
V=bazel-bin/bootstrap/stage2/velac2
for f in bootstrap/tests/velac2/*.vl; do
  $V -O2 --emit llvm-ir -o /tmp/s.ll "$f" >/dev/null 2>&1
  [ $? -gt 128 ] && echo "CRASH: $f"
done

# Async benchmarks — run the BINARIES, never under parallel bazel test
bazel build //bootstrap/tests:bench_async //bootstrap/tests:bench_async_lto
cd bazel-bin/bootstrap/tests
for i in $(seq 15); do ./bench_async_bin | grep spawn_poll; done
```

---

## 7. Reading order for someone new to this work

1. `docs/stage2/STATUS.md` — §7 priority list, §6 known failures
2. `docs/stage2/TECH_DEBT.md` — TD-OPT-03's tail (TD-OPT-04), plus
   TD-FIELD-01 and TD-TYPES-02 (both filed out of TD-STRUCT-01)
3. `docs/stage2/EMBEDDED_MEMORY.md` — §2.3 (`[N]T`), §2.4 (`&[T]`), §4 (plan)
4. `docs/stage2/ASYNC_PERF_ANALYSIS.md` — §0 (the retraction) before any perf work
5. `.agents/knowledge/workflows/benchmark-validity.md` — before citing a number
6. `.agents/knowledge/patterns/velac2-source-hazards.md` — H-S2-009 and the
   correction blocks; several entries carry "this earlier claim was measured
   and is false" notes that will save you an afternoon
