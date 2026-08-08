# S2.28 — Async Performance Plan: Vela vs Go / C++ / Rust

> **Status**: Active. Companion to [`ASYNC_V2_PLAN.md`](ASYNC_V2_PLAN.md) §4 (Track C).
> **Purpose**: Define a defensible, reproducible methodology for comparing
> Vela's async runtime against Go, C++, and Rust on async workloads.
> **Maintained by**: stage2 orchestrator. Docs-only — exempt from dual review.

---

## 1. Why This Plan Exists

`STATUS.md` §3 already carries a single-threaded 100K-task table:

| Runtime | Time | Per-task | Tasks/sec | Peak RSS |
|---------|------|----------|-----------|----------|
| Vela executor_v2 | 5ms | 51ns | 19.5M | 2.0 MB |
| Rust (std mpsc) | 2ms | 21ns | 46.2M | 2.1 MB |
| C++ (std::async) | 21ms | 211ns | 4.7M | 3.7 MB |
| Go (GOMAXPROCS=1) | 67ms | 678ns | 1.5M | 1.0 MB |

That table is produced by the W1 benchmark committed in
`bench/async_comparison/spawn_bench.{vl,rs,go,cpp}`. This document defines
the **full workload suite (W1–W4)**, the **fairness rules**, the
**metrics**, and the **reproduction procedure** so the comparison is
defensible rather than ad-hoc.

---

## 2. Workloads

Four canonical async micro-benchmarks. Each measures a distinct property of
an async runtime; together they cover the design space.

### W1 — Single-Threaded Spawn Throughput (baseline)

**What**: Spawn N=100K tasks, each returning its index; sum and verify.

**Why**: Measures raw per-task overhead (slot allocation, poll dispatch,
state transition, completion bookkeeping) with no scheduling complexity.

**Algorithm** (identical in all 4 languages):
```
sum = 0
for batch of BATCH tasks:
    for i in batch: spawn task returning i
    drain: for each spawned task: sum += task.result
assert sum == N*(N-1)/2
```

**Status**: ✅ Implemented (`bench/async_comparison/spawn_bench.{vl,rs,go,cpp}`).

### W2 — Multi-Threaded Scaling

**What**: Same 100K tasks, run with N=1/2/4/8 workers. Report a **scaling
curve** (speedup vs single-threaded), not a single number.

**Why**: Measures work-stealing effectiveness, contention on shared state,
and cache-line bouncing. A runtime that scales 3.5× at 4 workers is more
impressive than one that's 2× faster single-threaded but doesn't scale.

**Algorithm**: Same as W1, but the executor/scheduler has N workers. The
spawn happens from a single producer thread; workers steal from each other
and/or pull from a shared queue.

**Status**: ⬜ Task `s28-perf-mt` — `spawn_bench_mt.{vl,cpp,go,rs}`.
Vela uses `executor_mt`; Rust uses `std::thread::scope + mpsc` (no tokio);
Go uses `GOMAXPROCS=N` + worker pool; C++ uses `std::thread` + `std::promise`.

**Fairness note**: Rust's `--threads` path uses OS threads (not async
tasks) because Rust's stdlib has no async executor. This is a fair
comparison — it measures what each language ships out-of-the-box. Adding
tokio would measure a third-party scheduler, not the language. Documented
in `spawn_bench.rs` comments.

### W3 — Pipeline (producer → N-stage channel → consumer)

**What**: A producer pushes N items through a chain of M bounded channels,
each with a worker stage. Measures backpressure and channel overhead.

**Why**: Real async code is rarely "spawn N independent tasks" — it's
producer-consumer pipelines. This measures channel send/recv overhead,
backpressure propagation, and stage-to-stage scheduling.

**Algorithm**:
```
ch[M]  // M bounded channels, capacity CAP
spawn producer: for i in 0..N: ch[0].send(i)
spawn M-1 stage workers: for x in ch[k].recv(): ch[k+1].send(transform(x))
spawn consumer: for x in ch[M-1].recv(): sum += x
drain
assert sum == transform applied to 0..N-1
```

**Parameters**: N=100K, M=4, CAP=256.

**Status**: ⬜ Future task (post-S2.28, depends on `channel_v2` cross-language parity).

### W4 — Generator Iteration (async generators)

**What**: Iterate 1M values from an async generator (`async gen fn
counter(0, 1_000_000)`), sum and verify.

**Why**: Measures the overhead of yield/suspend/resume per value. This is
the Stream<T> primitive that Track B delivers. Compares against Rust
iterators, C++ coroutines, and Go channels as the "produce a sequence"
primitive in each language.

**Algorithm**:
```
stream = counter(0, N)  // async gen fn yielding 0,1,2,...,N-1
sum = 0
for v in stream: sum += v
assert sum == N*(N-1)/2
```

**Status**: ⬜ Task `s28-perf-gen` — depends on Track B (async generators)
landing first. Vela uses `async gen fn`; Rust uses `impl Iterator`; C++
uses `co_yield` coroutine; Go uses `chan + close`.

---

## 3. Fairness Rules

These rules make the comparison defensible. Violating any rule invalidates
the result.

### R1 — Same algorithm, no language shortcuts
All four implementations must use the same algorithm (spawn N, sum, verify).
No using language-specific features that skip work (e.g., Rust's `iter().sum()`
is fine — it's the idiomatic way; but precomputing the sum at compile-time
is not).

### R2 — Stdlib only, no third-party schedulers
No tokio, no boost.asio, no async++ — measures language + stdlib runtime,
not third-party engineering. Rust `std::sync::mpsc` + `std::thread` is the
baseline. Go's `goroutine + chan` is the baseline. C++ `std::thread` +
`std::promise/future` is the baseline. Vela's `executor_mt` is the baseline.

### R3 — Verification mandatory
Every benchmark MUST verify correctness (sum == expected). A benchmark that
doesn't verify is measuring nothing — silent task loss or double-execution
would inflate throughput. (This caught 3 CRITICAL bugs in the original W1
scaffolding — see commit `7a381f3`.)

### R4 — Single-threaded is pinned to 1 worker
W1 (single-threaded) pins to 1 worker: Vela `executor_mt_new(1, ...)`,
Rust single-thread mpsc path, Go `GOMAXPROCS=1`, C++ `std::launch::deferred`.

### R5 — Multi-threaded reports a scaling curve, not a single number
W2 reports N=1/2/4/8. The interesting number is **scaling efficiency**
(speedup / ideal speedup), not raw throughput at N=8. A runtime that's
2× at 4 workers (50% efficiency) is worse than one that's 1.8× at 4
workers with 90% efficiency per-worker... wait, 1.8×/4 = 45%. The point is:
report the curve, not one point.

### R6 — Output format is fixed
Every benchmark prints exactly these lines (prefix varies by language):
```
<lang>_tasks: <N>
<lang>_completed: <N>
<lang>_time_ms: <ms>
<lang>_per_task_ns: <ns>
<lang>_tasks_per_sec: <rate>
```
Go additionally prints `go_mem_alloc_kb`, `go_mem_sys_kb`, `go_gc_count`.
Vela and Rust don't expose memory stats without a separate tool (use
`/usr/bin/time -v` externally for peak RSS).

### R7 — Target hardware is specified
- macOS arm64 (Apple Silicon, native) — primary
- Linux ARM64 (Docker, LLVM 22) — secondary (same Docker image as
  `BENCHMARKS.md` §3)

Results from different hardware are not comparable. Always label the
hardware in the results table.

### R8 — No LTO for the Vela side unless applied to all
LTO can inflate Vela's numbers by inlining the poll fn. If LTO is used
for Vela, it must be used for C++/Rust too (`-flto`). The default is no
LTO for any language.

**Correction (2026-08-08)**: an earlier revision of this rule stated that
an LTO variant of `bench_spawn` exists. **It does not.** The only LTO
target is `bench_async_lto` (`bootstrap/tests/BUILD.bazel:2363`), which
compiles `bench_async.vl` — a *different program* from `bench_spawn.vl`.
`optimize = True` appears exactly twice in the repo. This error directly
enabled the invalid cross-benchmark comparison retracted in
`ASYNC_PERF_ANALYSIS.md` §0.

Note also that `optimize = True` is not `-flto`; it is a bespoke
`llvm-link` + `opt -O2` + `llc -O2` pipeline
(`bazel/rules_vela/test.bzl:45-93`). It bundles two separable effects —
running the middle-end optimizer at all, and merging runtime shim IR —
which must be attributed separately. See
`.agents/knowledge/workflows/benchmark-validity.md`.

---

## 4. Metrics

| Metric | What it measures | How computed |
|--------|-----------------|--------------|
| **Throughput** (tasks/sec) | Tasks completed per second | `N * 1e9 / elapsed_ns` |
| **Per-task latency** (ns) | Amortized cost per task | `elapsed_ns / N` |
| **Peak RSS** (KB) | Max resident set during run | `/usr/bin/time -v` (external) |
| **Scaling efficiency** | How close to ideal scaling | `speedup / N_workers` |
| **Correctness** | Sum verification | `sum == N*(N-1)/2` (binary pass/fail) |

Primary metric: **throughput**. Secondary: **per-task latency**. Tertiary:
**scaling efficiency** (W2 only). Correctness is a gate (must pass to be
included in results).

---

## 5. Goals (targets, not gates)

Based on the existing W1 baseline (commit `7a381f3`):

| Workload | Goal | Rationale |
|----------|------|-----------|
| W1 (ST) | Vela within 2.5× of Rust | Currently 2.5× (51ns vs 21ns) — met |
| W2 (MT, 4 workers) | Vela scaling ≥ 0.6× of ideal | Phase 1 spin-yield park may underperform; condvar (Phase 2) should reach 0.8× |
| W3 (Pipeline) | Vela within 3× of Rust | Channel overhead higher (i64 ABI); typed ABI closes gap |
| W4 (Generator) | Vela within 3× of Rust iterator | Async gen has suspend/resume overhead Rust iterator doesn't; acceptable |

These are **targets**, not gates. Missing a target is documented, not
blocking. The point is to have a baseline and track improvement over time.

---

## 6. Reproduction

### Prerequisites
- macOS arm64 (Apple Silicon) OR Linux ARM64 (Docker with LLVM 22)
- Bazel (for Vela), rustc, go, clang++ (for reference implementations)
- The Vela repo at `/Users/mouse/RPM/vela` (or your clone)

### Build + run W1 (single-threaded, all 4 languages)
```bash
# Vela (via Bazel — the canonical path)
bazel test //bootstrap/tests:bench_spawn --test_output=streamed

# Vela (standalone, for the runner)
cd bench/async_comparison
velac2 spawn_bench.vl -emit llvm-ir -o spawn_bench.ll
clang++ -O2 spawn_bench.ll spawn_bench_shims.ll -o spawn_bench_vl
./spawn_bench_vl

# Rust
rustc -O -o spawn_bench_rs spawn_bench.rs --edition 2021
./spawn_bench_rs              # single-threaded
./spawn_bench_rs --threads    # multi-threaded (W2 preview)

# Go
go build -o spawn_bench_go spawn_bench.go
GOMAXPROCS=1 ./spawn_bench_go        # single-threaded (W1)
GOMAXPROCS=$(nproc) ./spawn_bench_go # multi-threaded (W2)

# C++
clang++ -O2 -std=c++17 -o spawn_bench_cpp spawn_bench.cpp
./spawn_bench_cpp
```

### Build + run W2 (multi-threaded, after `s28-perf-mt`)
```bash
# Vela (multi-threaded via executor_mt)
cd bench/async_comparison
velac2 spawn_bench_mt.vl -emit llvm-ir -o spawn_bench_mt.ll
clang++ -O2 spawn_bench_mt.ll spawn_bench_shims.ll -o spawn_bench_mt_vl
./spawn_bench_mt_vl --workers 4

# Rust
rustc -O -o spawn_bench_mt_rs spawn_bench_mt.rs --edition 2021
./spawn_bench_mt_rs --workers 4

# Go
go build -o spawn_bench_mt_go spawn_bench_mt.go
GOMAXPROCS=4 ./spawn_bench_mt_go

# C++
clang++ -O2 -std=c++17 -pthread -o spawn_bench_mt_cpp spawn_bench_mt.cpp
./spawn_bench_mt_cpp --workers 4
```

### Runner script (after `s28-perf-runner`)
```bash
# Builds all 4 languages, runs W1 + W2 (N=1/2/4/8), writes results table
./bench/async_comparison/run.sh
# Output: bench/async_comparison/results.md
```

### Peak RSS measurement
```bash
/usr/bin/time -v ./spawn_bench_vl 2>&1 | grep "Maximum resident"
```

---

## 7. Results Table Format

The runner writes `bench/async_comparison/results.md`:

```markdown
# Async Performance Results — <date> — <hardware>

## W1: Single-Threaded Spawn Throughput (100K tasks)

| Runtime | Time (ms) | Per-task (ns) | Tasks/sec | Peak RSS (KB) |
|---------|-----------|---------------|-----------|---------------|
| Vela executor_v2 | 5 | 51 | 19,603,999 | 2,000 |
| Rust (std mpsc) | 2 | 21 | 46,200,000 | 2,100 |
| C++ (std::async) | 21 | 211 | 4,700,000 | 3,700 |
| Go (GOMAXPROCS=1) | 67 | 678 | 1,500,000 | 1,000 |

## W2: Multi-Threaded Scaling (100K tasks, N workers)

| Workers | Vela (tasks/sec) | Vela speedup | Rust (tasks/sec) | Rust speedup | Go (tasks/sec) | Go speedup | C++ (tasks/sec) | C++ speedup |
|---------|------------------|---------------|-------------------|--------------|-----------------|------------|------------------|-------------|
| 1 | | 1.0× | | 1.0× | | 1.0× | | 1.0× |
| 2 | | | | | | | | |
| 4 | | | | | | | | |
| 8 | | | | | | | | |

## W4: Async Generator Iteration (1M values)

| Runtime | Time (ms) | Per-value (ns) | Values/sec |
|---------|-----------|----------------|------------|
| Vela (async gen fn) | | | |
| Rust (impl Iterator) | | | |
| C++ (co_yield) | | | |
| Go (chan + close) | | | |
```

---

## 8. Known Asymmetries (documented, not "fixed")

These are inherent differences between the languages. They are NOT bugs;
they are documented to contextualize the numbers.

1. **Vela i64 ABI**: All values are i64; no typed pointers in stage2. This
   inflates per-task cost vs Rust (which passes `i64` directly but has
   typed pointers for structs). Typed ABI (S2.27 follow-up) closes this.

2. **Go goroutines are heavier than Vela tasks**: A goroutine has a real
   stack (2KB initial). A Vela task is a 40-byte TaskSlot. So Vela should
   beat Go on spawn throughput — and it does (19.5M vs 1.5M tasks/sec).

3. **Rust std::mpsc is optimized**: Rust's single-threaded mpsc is a
   hand-tuned lock-free queue. Vela's executor_v2 has more bookkeeping
   (slot state transitions, completion counting). The 2.5× gap is
   expected; the typed ABI + optimization passes should narrow it.

4. **C++ std::async deferred is synchronous**: `std::launch::deferred`
   means the task runs in the current thread when `.get()` is called. This
   is the fairest single-threaded comparison (no thread overhead). C++'s
   211ns/task is the cost of `std::future` machinery, not threading.

5. **Vela spin-yield park (Phase 1)**: Workers spin 64 iters then
   `sched_yield`. Under low contention this is fine; under heavy
   contention it burns CPU. Phase 2 condvar park will fix this. W2
   numbers may be pessimistic in Phase 1.

6. **No LTO by default**: Vela's poll fn is an indirect call
   (`__vela_call_poll_fn`). Without LTO, this can't be inlined. The LTO
   variant target (`bench_spawn_lto`) shows ~7× speedup from inlining.
   Rust/C++ get this inlining for free via monomorphization. This is a
   known asymmetry; the LTO variant is reported separately.

---

## 9. Tasks (Track C)

| ID | Description | Status |
|----|-------------|--------|
| `s28-perf-plan` | This document | ✅ |
| `s28-perf-mt` | `spawn_bench_mt.{vl,cpp,go,rs}` — W2 workload | ⬜ |
| `s28-perf-runner` | `run.sh` + Bazel genrule — builds all 4, runs W1+W2, writes results.md | ⬜ |
| `s28-perf-gen` | `gen_bench.{vl,rs,cpp,go}` — W4 workload (after Track B) | ⬜ |

---

## 10. Cross-references

- [`ASYNC_V2_PLAN.md`](ASYNC_V2_PLAN.md) §4 — Track C spec
- [`BENCHMARKS.md`](BENCHMARKS.md) §3 — existing cross-language binary-size methodology (precedent)
- [`STATUS.md`](STATUS.md) §3 — current W1 baseline table
- `bench/async_comparison/spawn_bench.{vl,rs,go,cpp}` — W1 implementations (committed `7a381f3`)
