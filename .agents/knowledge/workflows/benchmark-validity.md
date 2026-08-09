# Benchmark Validity Checklist

## When to Use

Before publishing, citing, or acting on **any** performance number in this
repo — especially cross-language comparisons (`bench/async_comparison/`) and
optimization-flag comparisons (LTO vs. non-LTO).

Written after `docs/stage2/ASYNC_PERF_ANALYSIS.md` had to be substantially
retracted (2026-08-08). Every defect listed below was present in a document
that had already passed dual-model review.

## Procedure

### 1. Verify the two binaries you are comparing are the same program

The retracted analysis compared "50 ns without LTO" against "6 ns with LTO".
The two figures came from **different source files**:

```bash
# ALWAYS check the src attribute before comparing two targets
rg -A6 'name = "bench_async_lto"' bootstrap/tests/BUILD.bazel   # src = bench_async.vl
rg -A6 'name = "bench_spawn"'     bootstrap/tests/BUILD.bazel   # src = bench_spawn.vl
```

If the `src` differs, the comparison is invalid. Full stop.

Cheap confirmation that two targets share a source:

```bash
shasum bazel-bin/bootstrap/tests/{bench_async,bench_async_lto}.ll
# identical hash => same generated IR => same program
```

### 2. Verify the benchmark actually did the work it claims

`bench_spawn_poll` reported `N=100000` while completing **256** tasks. The
256-entry ring buffer overflowed; `runq_push` returned `false`; `exec_v2_spawn`
discarded that return value and incremented `active` anyway; the drain loop
exited as soon as the queue emptied. Nothing checked.

**Every benchmark must assert its own completion**, and the assertion must be
outside the timed region:

```vela
const completed = exec_v2_run_until_complete(exec)
if completed != n {
    println(cat("FAIL: completed=", i2s(completed)))
    return 1
}
```

`bench_spawn.vl:194-203` does this correctly (checks `completed == N` **and**
`total_sum == N(N-1)/2`). Use it as the template.

Red flags that the work is not being done:
- A fixed-capacity queue smaller than `N`, with no batched draining
- A push/enqueue whose return value is discarded
- `elapsed_ns` scaling sub-linearly with `N`
- Suspiciously round speedups on a single microbenchmark

### 3. Never benchmark under parallel `bazel test`

Bazel runs test targets concurrently. Measured on the same binary:

| Method | Observed range |
|---|---|
| `bazel test` (3 bench targets in parallel) | **5 – 104 ns/op** |
| Direct execution, interleaved, min-of-15 | 39 – 45 ns/op |

A 20× spread makes any conclusion meaningless. Correct procedure:

```bash
bazel build //bootstrap/tests:bench_async //bootstrap/tests:bench_async_lto
cd bazel-bin/bootstrap/tests
for i in $(seq 15); do
  ./bench_async_bin     2>/dev/null | grep spawn_poll | sed 's/.*ns\/op=/A /'
  ./bench_async_lto_bin 2>/dev/null | grep spawn_poll | sed 's/.*ns\/op=/B /'
done | awk '{v[$1]=($1 in v && v[$1]<$2)?v[$1]:$2; s[$1]+=$2; n[$1]++}
            END{for(k in v) printf "%s min=%d mean=%.1f\n", k, v[k], s[k]/n[k]}'
```

Report **min-of-N and mean-of-N**, interleaved (not all of A then all of B —
that bakes in thermal/load drift). Report both; a large min/mean gap is itself
a signal that the host was noisy.

### 4. Match N across languages

`bench_gen.vl:40` uses `N = 1000`. `gen_bench.rs:12`, `gen_bench.go:17`, and
`gen_bench.cpp:16` all use `1_000_000`. A 1000× difference in working-set size
changes cache behaviour entirely; the numbers are not comparable.

If Vela cannot reach the same `N` because of a codegen limitation, that is a
**finding to report**, not a footnote to a comparison table.

### 5. Apply optimization flags symmetrically

`docs/stage2/ASYNC_PERF_PLAN.md` **R8**: if LTO is used for Vela, it must be
used for C++/Rust too. Default is no LTO for any language.

Comparing LTO'd Vela against stock Rust/Go/C++ is not a result.

### 6. Check that the optimization you credit actually happened

The retracted doc asserted "the indirect call is inlined". It was not:

```bash
grep -n 'call i64 %fptr' bazel-bin/bootstrap/tests/bench_async_lto_opt.ll
# :277  %result.i.i.i.i = call i64 %fptr.i.i.i.i(...)   <-- still indirect
```

The poll-fn provider was outside `lto_sources`, so it stayed a `declare` and
could never be devirtualized. **Read the generated IR before attributing a
speedup to a specific mechanism.**

### 7. Attribute speedups to a single variable at a time

"LTO" in `bazel/rules_vela/test.bzl:45-93` is really two changes: `llvm-link`
of runtime shims **and** `opt -O2`. Isolating them (build a variant with
`opt -O2` only) showed:

| Configuration | min-15 | Attribution |
|---|---|---|
| velac2 default | 39 ns | — |
| `opt -O2` only | 24 ns | 1.6–1.8× — middle-end optimizer |
| `llvm-link` + `opt -O2` | 5 ns | further ~4.3× — cross-module shim inlining |

Without the isolating build, "7.8× from LTO" would have been attributed
entirely to the wrong mechanism.

## Pitfalls

- **Stale `bazel-testlogs/`** — logs persist from previous runs and previous
  machine states. The retracted doc quoted a log file whose numbers did not
  reproduce (logged 51 ns; re-measured 79–110 ns). Always re-run; always use
  `--nocache_test_results` if going through Bazel at all.
- **Cherry-picked log subsets** — the retracted doc quoted 4 of 6 benchmark
  lines, omitting the two worst. Quote the full output or state the elision.
- **`bench_*.vl` files inline private copies of the runtime.** `bench_spawn.vl`
  and `bench_async.vl` each contain their own `exec_*`/`runq_*` implementations
  and do **not** link `executor_v2.vl`. Labelling those results "Vela
  executor_v2" is wrong. Check the `runtime` attr for `stage2_lib` before
  claiming a benchmark exercises real runtime code.
- **`-Wl,-undefined,dynamic_lookup` hides link errors on macOS.** A hand-rolled
  link with zero object files will build successfully and segfault at runtime.
  Always assert the object count when replicating a Bazel link:
  ```bash
  bazel aquery 'mnemonic("VelaTestLink", //bootstrap/tests:bench_async)' 2>/dev/null \
    | tr ' ' '\n' | grep -E 'bazel-out.*\.(o|a)$' > objs.txt
  wc -l < objs.txt    # expect ~65, not 0
  ```
  Note `grep -E` is required — `(o|a)` is not valid BRE. And run a **control**
  (unoptimized, same harness) to prove the harness works before interpreting
  the experimental arm.

## References

- `docs/stage2/ASYNC_PERF_ANALYSIS.md` §0 — the full retraction and evidence
- `docs/stage2/ASYNC_PERF_PLAN.md` §3 — fairness rules R1–R8
- `bootstrap/tests/velac2/bench_spawn.vl:194-203` — correct self-verification
- `bench_async.vl:147-149,228-230,281` **as of commit `989f1d4`** — the drop
  bug. Fixed in the following commit; the current file self-verifies.
- `bazel/rules_vela/test.bzl:45-93` — what `optimize = True` actually does

---

## Appendix: running parallel workers on one tree (added 2026-08-09)

Two implementation agents were run concurrently on the same working tree.
Both succeeded, but the session produced two near-misses worth recording:

1. **One worker used `git stash` to capture a before/after baseline.** That
   stashes the *other* worker's in-flight edits too. It popped cleanly here,
   but any write during the ~90-second window would have been lost silently.
2. **The orchestrator ran `git checkout HEAD -- <file>` to undo its own edit**
   and clobbered a worker's uncommitted changes to that file. Recovery was
   possible only because an earlier `git add -A` had left the blob in the
   object store; it was found with
   `git fsck --lost-found | grep blob` + `git cat-file -p <sha>`.

**Rules going forward:**
- Give each parallel worker its own `git worktree`, or run them sequentially.
- Never `git stash` on a shared tree. To capture a baseline, build the
  comparison binary from a separate worktree at the base commit.
- Never `git checkout HEAD -- <path>` while uncommitted work from another
  agent is in the tree. Use `git add -A` checkpoints so blobs are recoverable.
- Tell every worker explicitly which files are off-limits, and that other
  edits are in flight.

---

## Appendix 2: a Bazel analysis error silently disables the whole suite

Found 2026-08-10. `bazel test //bootstrap/...` — the canonical command in
`.agents/config/agent-rules.yaml` — had been **executing 0 tests**. One
`llc_object` list comprehension in `bootstrap/stage2/BUILD.bazel` was missing
the `visibility` attribute its sibling comprehensions carry, so a single test
target failed *analysis*, and Bazel aborts the entire build rather than
skipping that target.

Consequences: a broken `velac2_self` (self-hosting!) went unnoticed across
several commits, and a backlog of failures accumulated unchallenged.

**Always check the count, not just the exit status:**

```bash
bazel test //bootstrap/... --keep_going 2>&1 | grep -E "^Executed|^ERROR"
# want: "Executed N out of M tests" with M in the hundreds
# alarm: "Executed 0 out of 11 tests", or any "Analysis of target ... failed"
```

`--keep_going` does **not** rescue an analysis error — it only keeps going past
*build* and *test* failures. Analysis is earlier and fatal.

Related trap: a `test_suite` that nothing references is silently dead.
`repro_all` (which carried every self-host guard) was an orphan for a long
time. Check with:
```bash
bazel query 'tests(//bootstrap/tests:all)' | grep -c fixedpoint
```
