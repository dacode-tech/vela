# Next Session — Pick-Up Guide

> **Written:** 2026-08-10, end of the async-perf / embedded-memory session
> **Tree state:** clean at `7575c19`, 10 commits ahead of `989f1d4^`
> **Read `STATUS.md` first** — it is the single source of truth. This file is
> the *resume* context: what just happened, what is safe to trust, and the
> concrete next tasks with enough detail to start without re-deriving anything.

---

## 0. Sixty-second orientation

```bash
bazel test //bootstrap/... --keep_going 2>&1 | grep -E "^Executed"
# EXPECT: "Executed N out of 769 tests: 724 tests pass, 2 fail to build,
#          36 fail locally, and 7 were skipped"
```

**Read the `Executed` line, not the exit status.** Two things look similar and
are completely different:

| What you see | Meaning |
|---|---|
| `Executed N out of 769` + a few `ERROR: ... failed: (Exit 1)` lines | **Normal.** Those are the 2 known fail-to-build targets (`t507_json_parse`, `t759_cache_repro`). |
| `Executed 0 out of 11` and/or `ERROR: Analysis of target ... failed` | **Broken build graph.** Nothing ran. Fix this before anything else — this exact state hid a broken `velac2_self` for several commits. |

37 failures are expected and documented (`STATUS.md` §6). **Zero new failures**
is the bar for every change. To diff against the baseline:

```bash
bazel test //bootstrap/... --keep_going 2>&1 \
  | grep -E "^//.*(FAILED|NO STATUS)" | sed 's/ .*//' | sort > /tmp/after.txt
# compare with a run from before your change; the lists must be identical
```

Three invariants are now machine-guarded. Do not let any of them slip:

| Invariant | Guard |
|---|---|
| Self-hosting (velac2 compiles itself, fixed point) | `fixedpoint_{token,lexer,main}`, `repro_velac2_*`, `bootstrap_chain` — all in `:all` |
| Call/callee **parameter** ABI agreement = 0 | `//bootstrap/stage2:t921_call_abi_compiler_ll`, `//bootstrap/tests:t921_call_abi_{default,test_mode}` |
| Async benchmarks actually do their work | `bench_async`, `bench_async_lto` self-verify and are in `velac2_all` |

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

### 🔴 First: TD-STRUCT-01 — struct-literal layout truncation

**`docs/stage2/TECH_DEBT.md` → TD-STRUCT-01.** I rank this above the `-O`
prize because it can **silently return the wrong field**.

`codegen_struct_lit` auto-registers a struct's layout from the *first literal it
sees* when the type is not registered in the current module (the normal
cross-module case, since `compiler_ll` ships `emit_meta = False`). If that
literal omits a field:
- `malloc` is undersized;
- field indices are assigned by **literal position**, so omitting a
  non-trailing field **shifts every later index**;
- the generated `__field_get_*` accessors GEP the *declared* index, so reads go
  past the allocation or return the wrong field.

Confirmed instances (survey of all 628 structs):

| struct | declared | first foreign literal | consequence |
|---|---|---|---|
| `UnaryExpr` (`ast/ast.vl:454`) | 4 | `parser/expr.vl:143` builds `{op, op_pos, x}` | `is_mut` dropped; the getter loads at offset 24 of a 24-byte malloc |
| `Pos` (`token/token.vl:9`) | 4 | `mir/escape.vl:628` builds `{line, col, offset}` | **`file` is field 0** — every later index shifts; benign only because the values are all `0` |
| `Pos` | 4 | `mir/lifetime.vl:151` | same |

**User-visible today:** `checker/expr.vl:361` reads `u.is_mut`, always gets
false, so `const a: &mut i64 = &mut x` **fails to type-check**. `&mut` is
unusable in an annotated binding. This is also why EM2 had to derive slice
mutability from storage class rather than the `mut` token
(`codegen/slice_fat.vl`, `sl_borrow_mut`) — that workaround can be removed once
this is fixed.

**Suggested approach, cheapest first:**
1. *Guard* — in `codegen_struct_lit`, cross-check the auto-registered count
   against `.vlmeta` when a record exists and `ctx.error` on mismatch. Turns a
   silent miscompile into a diagnostic.
2. *Source fix* — make every literal name every field (`is_mut: false` at
   `parser/expr.vl:143,147,151,164`; `file: ""` at `mir/escape.vl:628,651` and
   `mir/lifetime.vl:151`), plus a grep-able pre-commit check in the H-S2-001
   style.
3. *Real fix* — register layouts from `.vlmeta` for every module; make
   auto-registration error rather than guess. Blocked on `emit_meta = True` for
   `compiler_ll` (P-LIVE-055/056).

Do (1)+(2) first; (3) is its own project.

**Start by re-running the survey** to see whether more structs are affected —
the 628-struct scan found three, but it was a first pass.

### 🔴 Second: TD-OPT-04 — return-type mismatches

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
2. `docs/stage2/TECH_DEBT.md` — TD-STRUCT-01 and TD-OPT-03's tail (TD-OPT-04)
3. `docs/stage2/EMBEDDED_MEMORY.md` — §2.3 (`[N]T`), §2.4 (`&[T]`), §4 (plan)
4. `docs/stage2/ASYNC_PERF_ANALYSIS.md` — §0 (the retraction) before any perf work
5. `.agents/knowledge/workflows/benchmark-validity.md` — before citing a number
6. `.agents/knowledge/patterns/velac2-source-hazards.md` — H-S2-009 and the
   correction blocks; several entries carry "this earlier claim was measured
   and is false" notes that will save you an afternoon
