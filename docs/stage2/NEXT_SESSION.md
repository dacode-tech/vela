# Next Session — Pick-Up Guide

> **Written:** 2026-08-10, end of the async-perf / embedded-memory session
> **Updated:** 2026-08-12, end of the TD-OPT-05e-phase-2b session
> **Tree state:** `9ae1e2a` (TD-OPT-05m landed), plus **TD-OPT-05e phase 2b
> uncommitted in the working tree**: `byte_at` registered in Pass 1c as
> `i64 (ptr, i64)` via the new `register_rt_i64_2`, the table's first `i64`
> return kind. **`t921_call_abi_linked` 2423 → 1387** (all 1036 `byte_at p0`
> sites), demonstrated tight at 1386; **`t941_return_abi_linked` unmoved at
> 286**, tight at 285, because `byte_at`'s real `define` returns `i64` — this is
> a **parameter-side entry only** and TD-OPT-05n bought it nothing. Digest
> `e73ca15f…` → **`a17dd8c965cce79e2a892f56bb8e208ef8423702932cff2cf3a3054670ce111d`**.
> `rt_typed_names_test` 50 → **51 names (20 ptr / 1 i64 / 30 void)**, 691
> declarations of which **397 are now criterion-(c)-checked** (the comparison
> covers every kind except `ptr`). 791 / 747 / 37 unchanged; 346 modules clean
> under `llvm-as`; all 17 cross/QEMU green.
>
> Three findings worth reading before touching this area again. **All three were
> sharpened by review, and in two cases the FIRST FIX WAS INCOMPLETE - read the
> pitfall entries, not this summary, before acting on them.**
> * **P-LIVE-074** - `byte_at`'s filed criterion-(c) blocker ("53 declarations,
>   45 `-> u64` / 8 `-> i64`") **was not a disagreement at all**;
>   `resolve_vela_to_llvm_type` maps both spellings to `ty_i64`, and review added
>   the stronger support that `build_and_register_typed_fn_type` - the one path
>   that *does* read the annotation - registers `i64 (ptr, i64)` for either.
>   Normalise before comparing. **`strlen` has since been re-measured (66 = 61/5,
>   0 definitions) and does not fail (c) either**; only `str_eq` does, on `bool` —
>   **and `str_eq` is now closed as a NON-TASK (TD-OPT-05r; P-LIVE-077 canonical):
>   it has 0 sites in either residual because its own definition wins the link, so
>   registering it is a +3942-site regression. Grep the residual for a candidate
>   name before planning anything.**
> * **P-LIVE-075** - the gate's `register_rt_(ptr|void)\w*` regex did not match
>   the new helper, so the entry was **invisible** to it, and `expect_names` does
>   *not* catch that. **The first fix closed only the `i64` instance**: it added
>   `i64` to the alternation and asserted the alternation against the spelling
>   policy - two INTERNAL lists, which is not where the hole is. Swap a kind
>   instead of adding one and the count does not move at all, so the pin is
>   silent and the author never sees a number to bump. The pattern now enumerates
>   nothing (`register_rt_(\w+)`) and an unrecognised kind is a hard failure.
> * **P-LIVE-076** - the "the bridge never compiles for a non-host target"
>   invariant that keeps the unguarded Pass 1c table safe is now an
>   **analysis-time `fail()`** (`bazel/rules_vela/bootstrap_target_isolation.bzl`),
>   not a paragraph. A `genquery` test cannot express it. **The first cut hooked
>   5 of 9 rules and stated two false absolutes**; `vela_ir_test` was the
>   uncovered one and is the exact intersection of both risks (the tree's only
>   `--target`-in-`compiler_flags` uses are six of them, and
>   `t942_bridge_pass1b_ir` is one with `compiler = velac2_bootstrap`). All 10
>   9 hooked now (6 rule files), with the census written down beside the guard.
>   Also filed
>   **TD-XTARGET-01**, a separate pre-existing bare-metal hazard found on the way.
>
> **`typed_abi_rt.vl` is 675 of 700 -- 25 lines of headroom** (127 code / 508
> comment / 40 blank), measured 2026-08-13 after TD-OPT-05p phase 1 added 23
> comment lines. Recipe: `wc -l bootstrap/stage2/bridge/codegen/typed_abi_rt.vl`.
> History: 05m's DE-DUPLICATION pass took it 686 -> 639, prescribed by both
> reviewers INSTEAD OF a second split on the grounds that the prose was
> duplicated so a split would yield two files with the same problem; phase 2c
> took it to 652. Phase 2c added the
> "`str_eq` IS A NON-TASK" block as a POINTER, not a derivation, after review
> measured its first cut re-deriving the same counterfactual in eight files at
> once; the canonical statement is P-LIVE-077, which is one of only two places
> the before/after pair is written down (the other is TD-OPT-05r's row). The next table entry is ~25 lines (helper ~7
> + entry 1 + evidence 10-15), so it now BARELY fits -- 25 lines of headroom
> against a ~25-line entry -- and the entry after that does not.
> **TD-OPT-05p phase 1 landed 2026-08-13 and did NOT relieve this; it went the
> other way (652 -> 675), because the per-group evidence prose was deliberately
> KEPT until phase 2 makes the artifact side checked.** What it did buy is
> criterion (b) machine-checked for the first time, against the hand-written
> `.ll`. So **TD-OPT-05q** -- the table-vs-mechanism code seam -- is NOT
> superseded and is now the live option; alternatively the per-group prose goes
> when TD-OPT-05p phase 2 lands.**
>
> **The paragraph below is the pre-phase-2b tree state, kept for the history.**
> `d581afa` (TD-OPT-05c, TD-OPT-05e phase 1, TD-OPT-05g/h,
> TD-OPT-05n and TD-OPT-05e phase 2a all LANDED), plus **TD-OPT-05m uncommitted
> in the working tree**: `bridge/codegen/typed_abi_rt.vl` split **700 → 551**,
> the call-side helpers (`rt_declared_ret_ty` / `rt_call_name` /
> `rt_result_to_native`) and their PRECONDITION block moved to the new
> **`bridge/codegen/typed_abi_call.vl`** (248 LOC). A **byte-for-byte zero IR
> change** — digest still `e73ca15f…`, ratchets unmoved at 286 / 2423,
> `rt_typed_names_test` still 50 names (51 since phase 2b) but now **389** scanned files (the glob
> grew by one bridge file), 791 / 747 / 37 unchanged. 551 is over the 500
> **target** and is said so, not claimed met; headroom is 149, which is what
> TD-OPT-05e **phase 2b** (`byte_at`) needed. Note also **P-LIVE-073**: a moved
> function that holds a string literal is not byte-identical in its new module,
> because `@.vstr.N` is a per-module counter — compare modulo that index.
>
> **The paragraph below is the 2026-08-12 pre-`d581afa` tree state, kept for the
> history — read "uncommitted" in it as "landed at `d581afa`".**
> `4284add` (TD-OPT-05c, TD-OPT-05e phase 1 and TD-OPT-05g/h all
> LANDED), plus **two stacked uncommitted changes** in the working tree:
> **TD-OPT-05n** — the bridge's method-call lowering path now adopts the callee's
> declared return type; a **byte-for-byte zero IR change** on its own (all 708
> modules `diff -rq` silent, digest still `a3299742…`, ratchets unmoved at
> 663 / 2800, `rt_typed_names_test` still 49 names) and independently
> committable — and, stacked on it, **TD-OPT-05e phase 2a** — `slice` registered
> in Pass 1c, which is **not** independently committable (alone it takes the
> threshold-0 `t941_return_abi_compiler_ll` from 0 to 366). Together:
> `t941_return_abi_linked` **663 → 286**, `t921_call_abi_linked` **2800 → 2423**,
> digest `a3299742…` → **`e73ca15f5ed035873b6e4162203496c3af6bbe106f00782662b890c624e22d97`**,
> `rt_typed_names_test` 49 → **50 names** (20 ptr / 30 void), and exactly ONE
> callee name changed its call signature in the IR. ~~**`typed_abi_rt.vl` is now at
> 700/700 — TD-OPT-05m must land before phase 2b (`byte_at`).**~~ **TD-OPT-05m
> has since landed; the file is 551 of 700.** See P-LIVE-072
> for why `slice` was misfiled twice.
>
> **The paragraph below is the 2026-08-11 tree state and is kept for the history
> — read "uncommitted" in it as "landed at `4284add`".**
> `1a0e97d` (TD-OPT-05c landed — the void half of Pass 1c:
> `t941_return_abi_linked` 1552 → 663, `t921_call_abi_linked` 3580 → 2800), plus
> the TD-OPT-05e **phase 1** change uncommitted in the working tree — the bridge's
> Pass 1b guard. Deliberately a **zero-byte IR change**: all 316 `compiler_ll`
> modules byte-identical at `a3299742…`, both ratchets unmoved at 663 / 2800, one
> new green target (`//bootstrap/tests:t942_bridge_pass1b_ir`), plus
> **TD-OPT-05g/h** on top of it, also uncommitted: `bridge/codegen/codegen.vl`
> 700 → 661 by splitting the pass sequence into the new
> `bridge/codegen/codegen_passes.vl`, and the dead `codegen_file` deleted. Also
> a zero-byte IR change, and **for this one read the seed-side evidence, not the
> `compiler_ll` digest** — the digest is corroboration and is structurally
> incapable of catching a bridge-side regression, because `_COMPILER_LL_SRCS` is
> `glob(["src/**/*.vl"])` and `compiler_ll` therefore contains **0 of 316** bridge
> modules (verified: `ls bazel-bin/bootstrap/stage2/compiler_ll/*.ll | grep -c
> bridge` = 0). The load-bearing check is that the two moved functions come out
> **byte-identical** when velac1 recompiles them from their new home with the same
> `seed_func_types.tsv` — `codegen_decls` 3373 bytes and
> `codegen_target_ty_size` 404 bytes, register numbering included — and that
> `codegen.ll`'s whole-module diff is **266 deleted / 0 added**, i.e. pure
> excision, with all 121 surviving `define`s byte-identical. `codegen_passes.vl`'s
> own header states this correctly and is the place to re-derive it from.
> Corroborating: same `compiler_ll` digest, `diff -rq` silent, 663 / 2800
> unmoved, **no new targets and no change to the 791 / 747 / 37 figures below**
> (`rt_typed_names_test` now reports 388 scanned files rather than 387, which is
> the glob growing by one bridge file, not a behaviour change; 389 since
> TD-OPT-05m, for the same reason). The digest is
> `a3299742736ab188c8e6772adb9da5e74407b08be47d19b0635bbeb392f7797e` and the
> **recipe is part of it** — `cd bazel-bin/bootstrap/stage2/compiler_ll &&
> shasum -a 256 *.ll | shasum -a 256`, i.e. per-file sha256 in basename-sorted
> order then a digest of that listing. The plausible "hashes only" variant gives
> `df0f6eb1…` and `cat *.ll | shasum -a 256` gives `15f3ad0b…`; neither is a
> regression, so check the recipe before believing one.
> A second review round on 2026-08-12 corrected TD-OPT-05h's *comments* only —
> including one fabricated velac1 rule — and moved no IR; see its TECH_DEBT row.
> **Read `STATUS.md` first** — it is the single source of truth. This file is
> the *resume* context: what just happened, what is safe to trust, and the
> concrete next tasks with enough detail to start without re-deriving anything.

---

## 0. Sixty-second orientation

```bash
bazel test //bootstrap/... --keep_going 2>&1 | grep -E "^Executed"
# EXPECT: "Executed N out of 791 tests: 747 tests pass, 2 fail to build,
#          35 fail locally, and 7 were skipped"
#   ...or any of the other THREE splits the two flakes produce on this same tree
#   (746/2/36/7, 747/2/34/8, 746/2/35/8). The four numbers always sum to 791 and
#   fail-to-build is always 2; everything else moves. See the table below and
#   compare the FAILURE LIST, not the split.
```

**Keep these two numbers current.** This section's whole purpose is "run this,
compare the Executed count", so a stale total is the costliest kind of rot here.
791/747 is after TD-OPT-05e phase 1, which added 1 target —
`//bootstrap/tests:t942_bridge_pass1b_ir`, the behavioural guard on the bridge's
new Pass 1b — green on its first run, so +1 total and +1 passing. Before it,
790/746 after TD-OPT-05c, which added 2 targets —
`//bootstrap/stage2:rt_typed_names_test` (the Pass 1c signature-table guard) and
`//bootstrap/tests:check_rt_typed_names_selftest` (that checker's own self-test,
the fourth) — both green on their first run, so +2 total and +2 passing. Before it, 788/744 after TD-OPT-05b/f, which added 2 targets
(`t921_call_abi_linked`, the whole-program parameter ratchet, and
`pub_fn_no_new_dupes_bridge_test`) **and turned `pub_fn_no_new_dupes_test`
green**, i.e. +2 total and +3 passing over TD-OPT-05's 786/741. That in turn was after TD-OPT-04, which added
6 targets: `t941_return_abi_compiler_ll`, `t941_return_abi_linked`,
`t941_return_abi_default`, `t941_return_abi_test_mode`,
`check_return_abi_selftest`, `enum_registry_regen_test`. Before it, 780/735
after TD-STRUCT-01 (769/724 → 775/730 → 778/733 → 780/735).

**Do not compare the split; compare the failure list.** What holds is
`pass + fail-to-build + local-fail + skipped = 791`, exactly, with
`fail-to-build` a fixed 2 — and the **37-entry failure list** is the invariant.
Two flakes move two *different* pairs of columns, so one unchanged tree has four
observed splits (canonical statement: `TECH_DEBT.md`'s header, "THE ENVELOPE"):

| `t524_executor_mt` | `t386_net_basic` | pass | build-fail | local-fail | skipped | list |
|---|---|---|---|---|---|---|
| PASSED | `FAILED`/`TIMEOUT` | 747 | 2 | 35 | 7 | **37** |
| FAILED | `FAILED`/`TIMEOUT` | 746 | 2 | 36 | 7 | 38 |
| PASSED | `NO STATUS` | 747 | 2 | 34 | 8 | **37** |
| FAILED | `NO STATUS` | 746 | 2 | 35 | 8 | 38 |

`t524_executor_mt` is ~47% flaky (P-LIVE-068; 2/5 and 4/5 in two five-run batches
at `5eceaed`) and moves between the **pass** and **local-fail** columns, adding a
38th entry. `t386_net_basic` is a real network test that is **already in the 37**;
it is reported `TIMEOUT` (300 s), `FAILED` or `NO STATUS`, and **the status
decides the column** — `FAILED`/`TIMEOUT` count in *fail locally* (34 `FAILED in`
+ 1 `TIMEOUT in` prints as `35 fail locally`), `NO STATUS` counts in *were
skipped* — so it moves `35/7` to `34/8` while staying in the list. All four rows
measured at `5eceaed`.
(Corrected 2026-08-12: this said the counts move "between 35 and 36" and "between
7 and 8" with the pass count fixed at 747, which allows the impossible `36/8` —
747+2+36+8 = 793. `36/8` needs 745 passing, i.e. two further flakes, and is
unobserved. See TD-DOC-01.) Check those two targets before assuming a regression.

**Read the `Executed` line, not the exit status.** Two things look similar and
are completely different:

| What you see | Meaning |
|---|---|
| `Executed N out of 791` + a few `ERROR: ... failed: (Exit 1)` lines | **Normal.** Those are the 2 known fail-to-build targets (`t507_json_parse`, `t759_cache_repro`). |
| `Executed 0 out of 11` and/or `ERROR: Analysis of target ... failed` | **Broken build graph.** Nothing ran. Fix this before anything else — this exact state hid a broken `velac2_self` for several commits. A `.bzl` edit is a very plausible cause. |

**37** entries are expected in the failure list below (35 local + the 2
fail-to-build), documented in `STATUS.md` §6. Unchanged by TD-OPT-05e phase 1
and by TD-OPT-05c before it — verified by list diff, not just by count. It was **38** through `cedcd0b`;
`//bootstrap/stage2:pub_fn_no_new_dupes_test` left the list when TD-OPT-05f gave
it `_COMPILER_LL_SRCS` instead of a union glob of `src/` — all 16 names it
reported were false positives, see P-LIVE-069. **Zero new failures**
is the bar for every change. To diff against the baseline:

```bash
# KEEP THE LOG, IN A DIRECTORY YOU OWN, and derive the list from it at diff time.
# /tmp/before.txt is a shared path that belongs to nobody: a concurrent run of
# this same recipe rewrote it mid-session once, and the diff then read as though
# the change had FIXED a test (P-LIVE-068). The log is the evidence; a derived
# file is a cache.
D=$(mktemp -d)
bazel test //bootstrap/... --keep_going > "$D/full.log" 2>&1
grep -E '^Executed' "$D/full.log"            # the four numbers, for the record
grep -E '^//.*(FAILED|NO STATUS|TIMEOUT)' "$D/full.log" \
  | sed 's/ .*//' | sort -u > "$D/list.txt"
# Diff against a list regenerated the same way from the BEFORE tree's log.
# Expected: identical, or differing by exactly t524_executor_mt / t386_net_basic
# with N re-runs of that target as the evidence.
```

**`TIMEOUT` is in that pattern deliberately.** It used to read
`(FAILED|NO STATUS)`, which silently *drops* a timing-out target — so a test
flipping `FAILED` → `TIMEOUT` came out looking like an improvement. `t386_net_basic`
does exactly that between runs. Keep `TIMEOUT`, and keep `sort -u`: without `-u`
a target that is retried appears twice and the diff is noise.

Twelve invariants are now machine-guarded. Do not let any of them slip:

| Invariant | Guard |
|---|---|
| Self-hosting (velac2 compiles itself, fixed point) | `fixedpoint_{token,lexer,main}`, `repro_velac2_*`, `bootstrap_chain` — all in `:all` |
| Call/callee **parameter** ABI agreement, per module = 0 | `//bootstrap/stage2:t921_call_abi_compiler_ll`, `//bootstrap/tests:t921_call_abi_{default,test_mode}` |
| The whole-program **parameter** ABI number cannot drift (TD-OPT-05b) | `//bootstrap/stage2:t921_call_abi_linked`, ratcheted at **1387** (was 11627 → 3580 → 2800 → 2423 → 1387; second-order effect of TD-OPT-05, then TD-OPT-05c, then TD-OPT-05e phase 2a's `slice p0` 377, then phase 2b's `byte_at p0` 1036) |
| No new cross-file `pub fn` collision (H-S2-001), in **either** compilation unit | `//bootstrap/stage2:pub_fn_no_new_dupes_test` (`_COMPILER_LL_SRCS`), `:pub_fn_no_new_dupes_bridge_test` (`_BRIDGE_SRCS`) — TD-OPT-05f |
| No struct literal disagrees with the declared layout (TD-STRUCT-01) = 0 | `//bootstrap/stage2:struct_lit_layout_test`, `:struct_lit_layout_bridge_test` |
| No field read goes through another struct's accessor (H-S2-011) = 0 | `//bootstrap/stage2:t931_field_getter_compiler_ll` |
| Async benchmarks actually do their work | `bench_async`, `bench_async_lto` self-verify and are in `velac2_all` |
| Call/callee **return** ABI, per module = 0 (TD-OPT-04) | `//bootstrap/stage2:t941_return_abi_compiler_ll` (also pins cross-module DECLARATION-WRONG at 5) |
| The whole-program return-ABI number cannot drift (TD-OPT-05) | `//bootstrap/stage2:t941_return_abi_linked`, ratcheted at **286** (was 6355 → 1552 → 663 → 286; TD-OPT-05 partial, TD-OPT-05c, then TD-OPT-05n + TD-OPT-05e phase 2a) |
| Nothing contradicts the bridge's Pass 1c signature table (TD-OPT-05c) | `//bootstrap/stage2:rt_typed_names_test` — no bodied definition of a registered name, and every declaration of a registered `void` name agrees |
| A local **definition** beats the bridge's Pass 1c table, and an extern **declaration** does not (TD-OPT-05e phase 1) | `//bootstrap/tests:t942_bridge_pass1b_ir` — the only *behavioural* guard in this table: it runs `velac2_bootstrap` on a fixture built to make Pass 1b's guard decide, in both directions. Needed because `rt_typed_names_test` above proves the table is safe *for today's tree*, not that the guard which makes it safe is wired up or placed correctly. Both failure modes are silent: miss a definition and you get `define void @f { ret i64 0 }` (P-LIVE-070 — `bazel build` green, `llvm-as` red); catch a declaration and Pass 1c stops overriding the 293 extern decls it exists for, regressing `t941_return_abi_linked` from 286 toward 1552. Its fixture's declaration ORDER is part of the assertion — see the comment there before touching it |
| `enum_registry.vl` matches its generator (TD-GEN-01) | `//bootstrap/stage2:enum_registry_regen_test` |

The struct-literal, field-getter, per-module return-ABI and Pass-1c-table rows
are **threshold-0 gates over ordinary source or IR** (they were "rows 3, 4 and
6" before this table grew — name them, do not number them), so a false
positive in the checker breaks the build on innocent code (a `/* */` block
comment was enough for one; a `;` comment, a `c"..."` string constant and a
`!"..."` metadata string each produced phantom mismatches in the return-ABI
scanner). A false **negative** is quieter and worse: `check_rt_typed_names`'s
first version classified `fn println(..) void` with the `{` on the next line as
a declaration, so a definition shadowing a Pass 1c name reported PASS. All four
checkers therefore have their own self-tests —
`//bootstrap/tests:check_struct_lit_selftest`, `:check_field_getter_selftest`,
`:check_return_abi_selftest` and `:check_rt_typed_names_selftest`. They live
under `//bootstrap/tests` because `bazel test //bootstrap/...` is the canonical
command and there is no CI: a test target in `//scripts` is an orphan that never
runs. If you touch any of the four checkers, run its self-test.

The Pass-1b row is the exception and deliberately **not** a fifth checker: the
invariant is about what the bridge compiler *emits* for a given input, which is
directly observable, so a scanner plus a self-test would only add a second thing
that can be wrong. It therefore has no self-test and needs none. Both it and
`:check_rt_typed_names_selftest` were enrolled in `//bootstrap/tests:velac2_all`
on 2026-08-11; the latter had been left out when TD-OPT-05c added it, which is the
same orphan-suite class as the `repro_all` incident recorded at `STATUS.md`:148.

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
| `481c706` | **TD-OPT-04** — return-type mismatches; `compiler_ll` 140 → 0 |
| `cedcd0b` | **TD-OPT-05 PARTIAL** — the bridge gained a Pass 1c (`bridge/codegen/typed_abi_rt.vl`, 19 ptr-returning runtime names, eagerly declared). Whole-program **return** mismatches **6355 → 1552**, ratcheted; whole-program **parameter** mismatches **11627 → 3580** as a second-order effect, which was unguarded at the time and is now ratcheted by `t921_call_abi_linked` (TD-OPT-05b, below). 4844 call sites over 17 symbols retyped, nothing else changed on the return side. Also corrected: the "velac1 cannot compile `src/codegen/typed_abi.vl`" claim was never established (P-LIVE-065), and `253 free declared=void called=i64` was an input-order artefact, not a family |
| `5887196` | **TD-OPT-05b + TD-OPT-05f** — pure guard/test infrastructure, **zero IR change**. `vela_call_abi_test` gained the `link` attribute ported from `return_abi_test.bzl`, and `//bootstrap/stage2:t921_call_abi_linked` ratchets the whole-program parameter count at **3580**. `pub_fn_no_new_dupes_test` was permanently RED on **16 false positives** because it globbed the union of `src/**` instead of `_COMPILER_LL_SRCS`; rescoped (now green, allowlist **19 → 7**) and given a `:pub_fn_no_new_dupes_bridge_test` twin over `_BRIDGE_SRCS`. See **P-LIVE-069**. The 7 surviving dupes are real and six are live/latent bugs (3 live-or-conditional, 3 latent; only `is_power_of_two` is benign) — filed as **TD-DUP-01**, not fixed here |
| *(uncommitted)* | **TD-OPT-05c** — the `void_vs_value` family. Two halves, and the filed task was only one of them: `rt_call_name` gives every void call an empty SSA name (naming a void call is invalid IR) at all six `rt_declared_ret_ty` call sites, in five functions and `void` joins `rt_declared_ret_ty`'s whitelist — but that alone is a **no-op**, because before this change the bridge emitted **0 `declare void`** over all 316 `compiler_ll` modules, so there was nothing to adopt. The other half is a **void set in Pass 1c**, 30 names in `register_runtime_void_fns`, each checked against its real `define`. Whole-program **return** mismatches **1552 → 663** (889 of 963 void sites), **parameter** **3580 → 2800**. New guard `//bootstrap/stage2:rt_typed_names_test` (globs `src/** + bridge/** + runtime/**` — the union of every `compiler = ":velac2_bootstrap"` input, six lists) plus its self-test `//bootstrap/tests:check_rt_typed_names_selftest`, the fourth, added after review found the checker's first version had **two false negatives** that hid a definition while reporting PASS. Follow-ups **TD-OPT-05l** (19 bare shim names, 59 sites) and **TD-OPT-05m** (LOC) filed |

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

### ✅ Done: TD-OPT-04 — return-type mismatches

**LARGELY FIXED 2026-08-10.** `compiler_ll` 140 → 0, default-mode test IR
142 → 56, `--test` 174 → 32, parameter invariant still 0. Four independent root
causes, none of which was what this file predicted — full write-up, the residual
table with a fix direction per family, and the corrections to the old numbers are
in `docs/stage2/TECH_DEBT.md` → TD-OPT-04.

Three things from that round worth carrying forward:

1. **`-O` is still not defaultable, and TD-OPT-04 was not the last blocker.**
   **TD-OPT-05** is: the *linked* program has **286** return mismatches (down
   from 6355 → 1552 → 663 → 286 — see §1). Per-module it is 0 — this is different
   modules disagreeing with each other, invisible to any per-module scan.
   Original root cause: `velac2`'s own IR comes from `velac2_bootstrap`, whose
   sources exclude `src/codegen/typed_abi.vl`, so the bridge never ran
   `register_runtime_typed_fns` — it had no Pass 1c at all. It now runs a
   restricted **bridge-local** Pass 1c (`bridge/codegen/typed_abi_rt.vl`, 20
   ptr-returning + 30 void-returning runtime names). Ratcheted at **286** by
   `t941_return_abi_linked`.
   **The `slice` lever is spent too, and its filed mechanism was wrong twice**
   (TD-OPT-05e phase 2a, 2026-08-12): `slice` was blocked neither by the missing
   Pass 1b, nor by bareness, nor by criterion (c) — which it *passes*, having one
   declaration — but by the **method lowering path**, since `s.slice(a, b)`
   lowers through `codegen_method_call` and that helper never consulted
   `rt_declared_ret_ty`. **TD-OPT-05n** fixed the path (zero IR delta); the table
   entry then closed all 377. Classify the next candidate by its lowering path.
   **The `void_vs_value` lever is spent**: 889 of its 963 closed by TD-OPT-05c,
   74 left. Note what that round corrected — "void-aware call naming" as filed
   was necessary but *not sufficient*, and on its own changes zero bytes of IR,
   because the bridge emitted no `declare void` for a call site to adopt. The
   two remaining levers are an **`int_width` whitelist entry with per-symbol
   signedness** (98 sites; `sext` for libc `int`, not a blanket `zext`) and
   ~~a **bridge Pass 1b** (377-site `slice`, and by far the biggest one)~~ —
   **SUPERSEDED 2026-08-12 (TD-OPT-05n + TD-OPT-05e phase 2a): `slice`'s 377 are
   CLOSED and a Pass 1b was never their blocker; the METHOD LOWERING PATH was
   (P-LIVE-072).** What remains on the parameter side is `byte_at` 1036 +
   `len` 818. ~~`byte_at` is blocked on TD-OPT-05m (`typed_abi_rt.vl` is at
   700/700)~~ — **TD-OPT-05m landed** — ~~but `byte_at` still needs a
   criterion-(c) answer it does not have (53 declarations, 45 `-> u64` /
   8 `-> i64`) and an `i64 (ptr, i64)` helper shape the table has no category
   for.~~ **SUPERSEDED 2026-08-12 (phase 2b): `byte_at` is CLOSED, parameters
   2423 → 1387. The criterion-(c) "answer" was that the 45/8 IS NOT A
   DISAGREEMENT (`u64` and `i64` are one LLVM type, P-LIVE-074) and the helper
   was 7 lines. `len p0` 818 is the whole remaining parameter lever.** Neither is
   **not** only the seedless bootstrap, as this file previously claimed.
   **PHASE 2C (2026-08-12) REGISTERED NOTHING AND THAT IS THE RESULT.** It was
   queued as `str_eq`, which has **0** sites in either residual in both link
   orders because its own definition wins the link — so an entry is a
   **+3942-site regression** (measured in-tree at `5eceaed` and reverted, both
   per-module gates still green). Closed as **TD-OPT-05r**; the real lever `len`
   (818, 59%) is filed on its own as **TD-OPT-05t**. **P-LIVE-077** is canonical,
   and its first rule is the cheap one: grep the residual for the name
   (`scripts/check_call_abi.py --top 0` over the linked module) *before* arguing
   about whether it can be registered.
2. **The chokepoint fix is a trap.** Making `vela_build_call` adopt the callee's
   return type would zero every per-module count while making `fs_path_join`
   *worse* — it would adopt the wrong local `declare`. Rejected deliberately;
   see TECH_DEBT for why.
3. **Two of the six families in the old table here were measurement artifacts.**
   `malloc` 15 never existed (LLVM 22 normalises `i8*` to `ptr`), and "260
   intra-module" was three corpora conflated. The families are largely disjoint
   per corpus, which is why there are now three per-module guards plus a linked
   one.

### 🟠 Next, in rough value order

- **TD-OPT-05** 🟠 **PARTIAL** — see above. Still blocks default `-O`, now at
  **286** rather than 1552. The second branch ("`register_runtime_typed_fns`
  made available to the bridge") is now largely done:
  `bridge/codegen/typed_abi_rt.vl` supplies a safe 50-name subset as a
  bridge-local Pass 1c (19 ptr from TD-OPT-05, 30 void from TD-OPT-05c,
  `slice` from TD-OPT-05e phase 2a),
  closing **6069** of the 6355. The rest needs a signedness-aware `int_width`
  entry or the seedless bootstrap. Follow-ups TD-OPT-05a…n are in
  `TECH_DEBT.md`; TD-OPT-05l is 59 more void sites for 19 lines of table.
  TD-OPT-05e **phase 1** — the Pass 1b guard itself — landed 2026-08-11 with a
  deliberate zero-byte IR delta, and refuted the filed premise that Pass 1b was
  `slice`'s blocker. **Phase 2a landed 2026-08-12 and refuted the replacement
  premise too**: `slice` was not gated on the declarations-agree criterion
  either — it has ONE declaration and PASSES criterion (c). Its blocker was the
  **method lowering path**, fixed by **TD-OPT-05n** (zero IR delta), after which
  the table entry closed all 377: **663 → 286**, parameters **2800 → 2423**.
  **Phase 2a is therefore spent as a lever**; what is left of phase 2 is
  ~~`byte_at`/~~`len` on the PARAMETER side only. ~~blocked on **TD-OPT-05m**
  (`typed_abi_rt.vl` is at 700/700, no headroom)~~ — **TD-OPT-05m is landed**;
  ~~for `byte_at` what remains is a real criterion-(c) disagreement
  (45 `-> u64` / 8 `-> i64`) and a missing `i64 (ptr, i64)` helper shape.~~
  **PHASE 2B LANDED 2026-08-12 and refuted the premise a THIRD time: the 45/8 is
  a source-spelling artefact, not a disagreement (P-LIVE-074). `byte_at`'s 1036
  are closed, parameters 2423 → 1387, return side unmoved at 286. `len` 818
  alone remains, and `typed_abi_rt.vl` is back to 686 of 700 — 14 lines of
  headroom, so phase 2c needs a de-duplication or split pass first.** (05m's
  de-duplication took it to 639; phase 2c took it to 652; it is **675** since TD-OPT-05p phase 1, **25** of headroom.) **PHASE 2C IS
  CLOSED AS A NON-TASK: it was `str_eq`, which is 0 in both residuals and whose
  registration is a +3942-site regression — TD-OPT-05r, P-LIVE-077. What is left of
  phase 2 is `len` alone, filed separately as TD-OPT-05t because it needs a
  receiver-type classification of its 818 sites first: the `define` that wins its
  link is a *string*-length read, so `ptr` on p0 is wrong for a `List`
  receiver.** Read the
  TD-OPT-05e and TD-OPT-05n rows, **P-LIVE-072** for why this name was misfiled
  twice, and **P-LIVE-074/075/076** for what phase 2b found, **P-LIVE-077 for
  what phase 2c found**.
- **TD-ENUM-02** — `MirConstKind` is constructed with two different
  representations (`define weak ptr` in its own module, 0-arg `i64` +
  `payload<<8|tag` everywhere else). Dormant; pinned at 5.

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

Also, on the 700-LOC cap — **all four figures in this paragraph were re-measured
2026-08-12 and two were stale**. It used to read "several files sit at *exactly*
700 LOC, the hard cap (`array_fixed.vl` is now 697, `expr_compound.vl` is 700)".
`array_fixed.vl` is 697 ✓, but `src/codegen/expr_compound.vl` is **678** — it was
700 at `e6e6778` and TD-OPT-04 (`481c706`) took it down; the same stale claim was
in `TECH_DEBT.md`'s **`## ✅ TD-STRUCT-01`** section (`:1292` today, `:1158` at
`04d9756`; cite the heading, not the line — the first draft of this pointer said
`:1172`, which matched neither tree, and `:1258` went stale within the same
session) and is corrected there too. The only file under `src/` +
`bridge/` at *exactly* 700 today is `src/tools/configure/configure_cli.vl` —
re-measured 2026-08-12 after TD-OPT-05m; between `d581afa` and that change
`bridge/codegen/typed_abi_rt.vl` was a second, and this sentence was wrong for
one commit. And
700 is a cap on new work, not a description of the tree: **23** of the **354**
files exceed it (353 before TD-OPT-05m added a bridge file; the 23 is unchanged
— the split created nothing over 700 and removed nothing that was),
`src/codegen/expr_calls.vl` by 2× (1404). Do not quote "the hard cap"
as though it were enforced.
The natural seams are already identified — `slice_guard.vl` was split out of
`slice_fat.vl` for exactly this reason. `bridge/codegen/codegen.vl` was a third;
TD-OPT-05h took it to **661**. `bridge/codegen/typed_abi_rt.vl` was the tight
one — this paragraph said **669 of 700**, which was stale by 31 in the
permissive direction: it reached **700/700** at `d581afa`. **TD-OPT-05m split it
2026-08-12: 551 of 700 (119 code / 394 comment / 38 blank), with the call-side
helpers in the new `bridge/codegen/typed_abi_call.vl` (248 = 43/199/6).** 551 is
still over the 500 **target** and that is stated rather than papered over; the
surviving file is 394 lines of comment against 119 of code, and the comment is
the per-name evidence that licenses the Pass 1c table, which belongs beside the
table. The seam that worked was NOT the one TD-OPT-05m proposed (the void half
of the table) — read that row before splitting anything else here.
**On the 500-LOC target in `bridge/codegen/codegen.vl`: `pub struct CodegenCtx`
and its 40 methods are 545 of the 661 lines, and moving them out is possible but
not mechanical — read P-LIVE-071 before trying.** It is not a velac1 limitation
(TD-OPT-05h's first draft said it was, and was wrong); it is a silent miscompile
with a measured cost and a closed escape hatch. P-LIVE-071 in
`.agents/stage2/pitfalls-live.md` is the only full statement of it; do not
re-derive it from the summaries in TD-OPT-05h's row or `codegen_passes.vl`.

---

## 6. Useful commands

```bash
# Full suite (the canonical command — check the Executed count!)
bazel test //bootstrap/... --keep_going 2>&1 | grep -E "^Executed|^ERROR"

# Self-host guards
bazel test //bootstrap/tests:fixedpoint_lexer //bootstrap/tests:bootstrap_chain \
           //bootstrap/tests:repro_velac2_basic --nocache_test_results

# Call-ABI invariant, PARAMETERS (per module -- must stay 0)
python3 scripts/check_call_abi.py --glob 'bazel-bin/bootstrap/stage2/compiler_ll/*.ll' --max 0
python3 scripts/check_call_abi.py --glob 'bazel-bin/bootstrap/tests/*.ll' --max 0

# ...and WHOLE-PROGRAM parameters (TD-OPT-05b/c/e-2a/2b), ratcheted at 1387. Per
# module is 0 on both compiler_ll (316) and injected_ll (362); that is not
# "clean", it is different modules disagreeing with each other. Name the ORDER as
# well as the set: bazel's declared order gives 1387, an alphabetical glob gives
# 3400 (re-measured 2026-08-12; was 2423 / 4436 and before that 2800 / 4813 --
# `slice p0`'s 377 and `byte_at p0`'s 1036 each came off BOTH, so the 2013-site
# malloc/free/strlen gap is unchanged).
bazel test //bootstrap/stage2:t921_call_abi_linked --nocache_test_results

# pub fn collisions (H-S2-001). TWO targets, one per compilation unit -- do NOT
# scan the union of src/: it invents 16 false positives from files that are
# never linked together (P-LIVE-069).
bazel test //bootstrap/stage2:pub_fn_no_new_dupes_test \
           //bootstrap/stage2:pub_fn_no_new_dupes_bridge_test --nocache_test_results

# Call-ABI invariant, RETURNS (TD-OPT-04). Three different questions -- read
# scripts/check_return_abi.py's docstring before trusting any single number.
#   --max               intra-module: does a module contradict itself
#   --max-declvsdef     same-module declare-vs-define only, NOT cross-module
#   --max-xmodule-wrong cross-module: which SIDE is wrong. The only one that
#                       can answer that, and the check whose absence made
#                       TD-OPT-03's first triage inverted.
python3 scripts/check_return_abi.py --glob 'bazel-bin/bootstrap/stage2/compiler_ll/*.ll' \
  --max 0 --max-declvsdef 0 --max-xmodule-wrong 5
bazel test //bootstrap/stage2:t941_return_abi_compiler_ll \
           //bootstrap/stage2:t941_return_abi_linked \
           //bootstrap/tests:t941_return_abi_default \
           //bootstrap/tests:t941_return_abi_test_mode --nocache_test_results

# A per-module 0 does NOT mean the program is clean -- linking is what an LTO
# build sees, and it reports 286 in bazel's declared order and 529 alphabetically
# (TD-OPT-05 + 05c + 05n/05e-2a; was 6355 before the bridge got a
# Pass 1c). Name the link set: injected_ll alone links; adding runtime_ll fails
# on a duplicate `main`. Name the ORDER too -- an ad-hoc glob is alphabetical and
# gives a different, equally valid number.
python3 scripts/check_return_abi.py --glob 'bazel-bin/bootstrap/stage2/injected_ll/injected/*.ll' \
  --max 99999 --xmodule --top 10   # per-module 0, xmodule shows the disagreements

# The bridge's Pass 1c signature table (TD-OPT-05, TD-OPT-05c). Nothing in the
# sources the bridge compiles may define a registered name, and every
# declaration of a registered VOID or I64 name must agree (every kind except
# `ptr`, against a per-kind set of allowed spellings). expect_names = 51 is a
# fail-closed pin -- bump it in the same commit that changes the table.
bazel test //bootstrap/stage2:rt_typed_names_test --nocache_test_results

# THE IR MUST BE PARSED, NOT JUST BUILT. A green `bazel build compiler_ll`
# proves very little: LLVM's C API is assertions-OFF here, so it will happily
# emit `%call = call void @f()` -- invalid IR that only llvm-as/llc rejects
# ("instructions returning void cannot have a name"). Measured, TD-OPT-05c.
# Any change to a lowering site's call NAME or RETURN TYPE needs this:
bazel build //bootstrap/stage2:compiler_ll //bootstrap/stage2:stdlib_ll_raw
# NOT on PATH on this machine -- name it explicitly. Bare `llvm-as` exits 127
# ("command not found") and the `||` then reports ALL 346 modules INVALID, which
# looks exactly like a catastrophic regression and is not one. Cost a scare
# during TD-OPT-05e phase 1; check `$LA --version` prints 22.1.3 before
# believing any failure this loop reports.
LA=/opt/homebrew/opt/llvm/bin/llvm-as
for f in bazel-bin/bootstrap/stage2/{compiler_ll,stdlib_ll_raw}/*.ll; do
  "$LA" "$f" -o /dev/null || echo "INVALID: $f"
done   # 346 modules; silence is the pass condition

# Struct-literal layout invariant (TD-STRUCT-01, must stay 0 — and every
# fail-closed counter must be 0 too, or the gate silently skipped real code).
# Prefer the bazel targets: they scan src/ and the _BRIDGE_SRCS set separately,
# which is what the compiler actually compiles. Scanning the union by hand
# invents a duplicate declaration for every bridge-overridden struct (it is 0
# today only because CodegenCtx is never constructed cross-file). The same rule
# cost pub_fn_no_new_dupes_test 16 false positives and left it permanently red
# until TD-OPT-05f -- see P-LIVE-069.
#
# But do NOT narrow every guard with a srcs glob. The rule applies to guards
# whose invariant is ONE LINK ("do two definitions collide?", pub_fn_dup_test)
# or that ATTRIBUTE EMITTED IR BACK TO SOURCE (vela_field_getter_test): those
# need the exact vela_library unit. A guard whose invariant is per-file
# self-consistency, or whose srcs mirror a GENERATOR's own inputs, correctly
# takes a superset -- struct_lit_layout_test (a literal must match the
# declaration it names in any unit) and enum_registry_regen_test (its glob must
# equal the generator's, or the test passes while the tree moves -- TD-GEN-01)
# both keep glob(["src/**/*.vl"]) deliberately. Narrowing either is a
# regression. The discriminator table is in P-LIVE-069.
#
# `srcs` is also not the only per-unit axis: the two targets pass DIFFERENT
# `same_file` premises (TD-GUARD-02). The bridge unit has no Pass 1g, so its
# target uses `--same-file=decl-above` -- a same-file literal above its
# declaration is checked there and exempt in the velac2 one. The ad-hoc form
# below inherits the DEFAULT, `exempt`, which is the UNSOUND setting if you are
# reasoning about the bridge unit; add `--same-file=decl-above` when you are.
bazel test //bootstrap/stage2:struct_lit_layout_test \
           //bootstrap/stage2:struct_lit_layout_bridge_test --nocache_test_results
python3 scripts/check_struct_lit.py bootstrap/stage2/src   # src/ alone, ad hoc,
                                                           # --same-file=exempt

# Wrong-getter field reads (H-S2-011, must stay 0). Prints its own coverage:
# ~2% of getter sites are actually compared, so a pass is evidence, not proof.
# The bazel target passes _COMPILER_LL_SRCS — exactly the unit whose IR it reads.
# The ad-hoc form below passes a superset, which weakens the check.
bazel test //bootstrap/stage2:t931_field_getter_compiler_ll --nocache_test_results
python3 scripts/check_field_getter.py \
  --glob 'bazel-bin/bootstrap/stage2/compiler_ll/*.ll' \
  --src bootstrap/stage2/src --max 0

# The three checkers' own self-tests. Run these if you touch any checker --
# all are threshold-0 gates, so a false positive breaks the build.
bazel test //bootstrap/tests:check_struct_lit_selftest \
           //bootstrap/tests:check_field_getter_selftest \
           //bootstrap/tests:check_return_abi_selftest --nocache_test_results
# ...and the generated-source rot guard (TD-GEN-01): enum_registry.vl is
# checked in AND generated, and was 13 entries stale.
bazel test //bootstrap/stage2:enum_registry_regen_test --nocache_test_results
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
