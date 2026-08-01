# S2.28 — Async v2: Multi-Threaded Executor, Async Generators, Perf Harness

> **Status**: DRAFT — pending human approval before worker dispatch.
> **Depends on**: S2.24 (Async/Concurrency) ✅, S2.27 (Self-Host v2) ✅
> **DECs**: 020 (stackless coroutines), 021 (postfix await), 024 (executor),
> 118–120 (thread/sync/tls), 125 (async generators — **new**, derived from this doc).
> **Estimated tasks**: 14 (4 tracks)
> **Maintained by**: stage2 orchestrator. Docs-only — exempt from dual review.

---

## 1. Motivation

`STATUS.md` §3 and §7 identify the single remaining P1 async feature gap:

> **Multi-threaded work-stealing executor** — queue infrastructure ready,
> no executor calls `runq_steal_half`. Blocks production async concurrency.

The runtime ships a single-threaded `executor_v2.vl` plus a complete lock-free
work-stealing run queue (`queue.vl`, 238 LOC, `runq_steal_half` ready) and
pthread/TLS shims (`thread_shims.ll`). No executor wires them together.

Simultaneously, `async fn` only produces single-value `Task<T>`. Real-world
async workloads — event streams, channel pipelines, range producers — need
**multi-value producers** (async generators yielding `Stream<T>`). This is
the missing composability primitive for `std.net` (S2.23) and the
`std.encoding.json` streaming parser.

Finally, the existing 100K-task benchmark table in `STATUS.md` §3 (Vela vs
Rust vs C++ vs Go, single-threaded) needs a **multi-threaded** companion and
a documented fairness methodology so the comparison is defensible.

This milestone delivers all three: **A.** multi-threaded executor,
**B.** async generators, **C.** perf harness + plan, **D.** wiring.

---

## 2. Track A — Multi-Threaded Work-Stealing Executor

### 2.1 What exists (do not re-implement)

| File | Provides |
|------|----------|
| `runtime/async/queue.vl` | `runq_new`, `runq_push`, `runq_pop`, `runq_set_next`, `runq_get_next`, `runq_steal_half(victim, thief)`, `runq_len`, `runq_is_empty`. Lock-free 256-slot ring buffer per-Processor (Go P-local design). |
| `runtime/async/executor_v2.vl` | Single-threaded `ExecutorV2` with indirect poll dispatch via `__vela_call_poll_fn`. Memory layout, TaskSlot schema, poll protocol. **Reference for slot management.** |
| `runtime/async/waker_v2.vl` | Real indirect wake dispatch. |
| `bootstrap/stage2/runtime/async/atomic_shims.ll` | `__vela_atomic_load_u64`, `_store`, `_cmpxchg`, `_fence` (orderings 0–4). |
| `bootstrap/stage2/runtime/async/thread_shims.ll` | `__vela_thread_create/join/detach/self`, `__vela_tls_key_create/delete/set/get`, `__vela_thread_yield`, `__vela_thread_sleep_ns`. |
| `bootstrap/stage2/runtime/async/call_shims.ll` | `__vela_call_poll_fn(fn_ptr, task_data, waker)` — indirect poll. |

### 2.2 What is missing

| Gap | Solution |
|-----|----------|
| `MultiThreadExecutor` struct + lifecycle | New file `runtime/async/executor_mt.vl` (~450 LOC). Owns N `RunQueue`s + shared `TaskSlot` pool + global overflow queue. |
| Worker thread loop | `worker_loop(own_idx)`: pop local → runnext → steal-half from a random victim → global queue → park. |
| Park/unpark | **Phase 1**: spin-then-`sched_yield` (no new shims). **Phase 2**: add `mutex_shims.ll` + `condvar_shims.ll` for true blocking park. Phase 1 is sufficient for ≤8 workers and avoids adding LLVM IR shims mid-milestone. |
| Global overflow queue | Lock-free MPSC: single `head` (atomic CAS) + per-producer `tail` cells. Reuses existing atomic shims. |
| TLS per-worker context | `__vela_tls_key_create` → store `worker_ctx_ptr` (executor ref + own_idx). |
| Shutdown protocol | Atomic `shutdown` flag; workers drain then exit; `join` all worker threads in `executor_mt_drop`. |

### 2.3 Memory layout (i64 ABI consistent with executor_v2)

```
MultiThreadExecutor header (96 bytes):
  [0]   n_workers      (i64)
  [8]   queues_ptr     (i64 — pointer to N * RunQueue pointers)
  [16]  slots_ptr      (i64 — pointer to TaskSlot array, shared)
  [24]  max_tasks      (i64)
  [32]  next_id        (i64 — atomic)
  [40]  completed      (i64 — atomic)
  [48]  active         (i64 — atomic)
  [56]  shutdown       (i64 — atomic, 0=run, 1=drain)
  [64]  global_q_head  (i64 — atomic)
  [72]  global_q_tail  (i64 — atomic)
  [80]  thread_handles (i64 — pointer to N pthread_t values)
  [88]  worker_ctx_arr (i64 — pointer to N WorkerCtx structs)
```

TaskSlot schema, poll protocol, and states (`UNUSED/READY/RUNNING/DONE/CANCELLED`)
are **identical to `executor_v2.vl`** — workers share the same slot pool, only
the dequeue side differs.

### 2.4 Tasks

| ID | Description | Model | LOC |
|----|-------------|-------|-----|
| `s28-mt-executor` | `runtime/async/executor_mt.vl`: `executor_mt_new(n_workers, max_slots)`, `executor_mt_spawn`, `executor_mt_run`, `executor_mt_drop`, `worker_loop`, global overflow queue, TLS worker context. Phase 1 spin-yield park. | zai/glm-5.2 | ~450 |
| `s28-mt-tests` | `tests/stage2/t524_executor_mt.vl`: (a) 100 tasks on 4 workers — all complete, sum correct; (b) work-stealing — pin all spawns to worker 0, verify worker 1..3 steal and complete; (c) shutdown — `executor_mt_drop` joins all threads; (d) stress — 10K tasks, 8 workers, no double-execute. | zai/glm-5.2 | ~350 |

### 2.5 Risks

| Risk | Mitigation |
|------|-----------|
| Double-execution from race in `runq_pop` vs `runq_steal_half` | CAS on victim head (already in `runq_steal_half`); test (d) explicitly asserts no double-execute via per-task atomic guard. |
| `__vela_call_poll_fn` thread-safety | Poll fn must be reentrant — Phase 1 restricts to stateless Ready-passthrough poll fns (matching `executor_v2` test pattern); document reentrancy requirement. |
| Park/yield burning CPU | Adaptive spin: spin 64 iterations, then `sched_yield`. Phase 2 condvar eliminates this. |
| velac2 struct field cap (~67) | Executor header is 12 fields; well under cap. |
| Cross-module `MultiThreadExecutor` ABI | Single-file Phase 1; cross-file via `.vlmeta` two-pass (P-LIVE-050 Phase 5 pattern, proven by async-codegen). |

---

## 3. Track B — Async Generators (`async gen fn` → `Stream<T>`)

### 3.1 Surface syntax (proposed)

```vela
async gen fn counter(start: i64, end: i64) Stream<i64> {
    var i = start
    for i < end {
        yield i          // suspends, produces one value
        i = i + 1
    }
}

async fn consumer() Result<()> {
    var stream = counter(0, 10) await
    for v in stream {     // Stream<T> is iterable in async context
        println(__vela_i64_to_string(v))
    }
    return ok(())
}
```

Markers:
- `async gen` is a two-token effect prefix (parser already accepts space-separated
  effect idents; `gen` lands as a second effect token).
- `yield <expr>` is `Expr.Yield(YieldExpr)` — new AST node, sibling to `Await`.
- `Stream<T>` is the return surface type; runtime type is a `GeneratorFrame`
  pointer erased to `i64` (consistent with `Task<T>` erasure).

### 3.2 Lowering (mirrors async_synth.vl, AST-layer synthesis)

Per `async gen fn foo(args) Stream<T>`, synthesise three AST decls:

1. **`FooGenFrame` struct** — same shape as `FooFrame` plus:
   - `yield_value: i64` — slot for the most recently yielded value.
   - `gen_done: bool` — set when the generator body returns (stream exhausted).
2. **`new_foo_gen_frame(args) FooGenFrame`** — constructor (identical pattern).
3. **`poll_gen_foo(frame, waker) GenPollResult`** — poll function with two
   outcomes:
   - `GenPollResult{ yielded: i64, done: false }` — produced a value, suspendable.
   - `GenPollResult{ yielded: 0, done: true }` — generator body completed.

Body segmentation: each `yield e` becomes:
1. Store `e` into `frame.yield_value`.
2. `state_machine_suspend(&mut frame.sm); frame.sm.resume_point = N; return gen_poll_yielded(e)`.
3. Resume block `N` continues the body after the yield.

This is exactly `async_synth.vl`'s segmentation algorithm with a different
return convention (yield-and-continue vs await-and-extract).

### 3.3 Runtime types

New file `runtime/async/stream.vl` (~250 LOC):

| Type | Layout | Purpose |
|------|--------|---------|
| `GenPollResult` | `{ value: i64, done: bool }` (16 bytes) | Return type of `poll_gen_*` fns |
| `Stream<T>` | Opaque `i64` ptr to `GenFrame` | User-facing handle |
| `stream_next(stream) Option<T>` | Calls `poll_gen_*`, returns `Some(v)` or `None` if done |
| `stream_drain(stream, sink: &mut List<T>)` | Convenience: poll until done |
| `StreamIter<T>` | Holds `stream` + `done` flag — enables `for v in stream` |

### 3.4 DEC

New DEC **DEC-125** (Async Generators) will be written in
`docs/DEC/125.md` before worker dispatch — covers syntax, semantics,
cancellation, lifetime, and the `Stream<T>` contract. Without a DEC, the
feature is unspecified; the DEC is a P0 dependency for Track B workers.

### 3.5 Tasks

| ID | Description | Model | LOC |
|----|-------------|-------|-----|
| `s28-gen-design` | `docs/DEC/125.md` + this doc §3 update. Manual, human review. | orchestrator | ~300 |
| `s28-gen-runtime` | `runtime/async/stream.vl`: `GenPollResult`, `Stream<T>`, `stream_next`, `stream_drain`, `StreamIter`. | zai/glm-5.2 | ~250 |
| `s28-gen-synth` | `ast/async_gen_synth.vl`: AST synthesis for `async gen fn` (frame + ctor + poll_gen). Mirrors `async_synth.vl` structure; reuses `async_ast_helpers.vl`. | zai/glm-5.2 | ~450 |
| `s28-gen-tests` | `tests/stage2/t525_async_generator.vl`: (a) counter 0..10 yields 0..9; (b) fibonacci generator; (c) range generator consumed via `for v in stream`; (d) nested generator (consumer yields from inner stream). | zai/glm-5.2 | ~300 |

### 3.6 Risks

| Risk | Mitigation |
|------|-----------|
| `yield` keyword collision (no `yield` in Vela today) | Grep confirms `yield` only appears in comments and DEC-029 prose; safe to reserve as `KwYield`. |
| `for v in stream` — parser already supports `for-in` over `Range`; need to accept `StreamIter` | Lower `for v in <expr>` to `var it = stream_iter(<expr>); while stream_iter_next(&it)` — pure AST rewrite, no parser change. |
| Cross-file generator ABI | Single-file Phase 1 (same constraint as async-codegen). |
| Stream cancellation | `stream_drop` calls `poll_gen` once with `sm.cancel_requested = 1` — generator body runs cleanup. Phase 1: leak on drop (documented). Phase 2: proper drop. |

---

## 4. Track C — Perf Harness + Plan vs Go/C++/Rust

### 4.1 Existing in-flight work (uncommitted, in working tree)

| File | Status |
|------|--------|
| `bench/async_comparison/spawn_bench.vl` | Single-threaded Vela spawn bench, 100K tasks, executor_v2 |
| `bench/async_comparison/spawn_bench.rs` | Rust: `--threads` (OS threads + mpsc) or single-thread (mpsc only) |
| `bench/async_comparison/spawn_bench.go` | Go goroutines + channels, `GOMAXPROCS` configurable |
| `bench/async_comparison/spawn_bench.cpp` | C++ `std::async` deferred (single-threaded fairness) |
| `bootstrap/tests/velac2/bench_spawn.vl` | Vela test wrapper invoking `bench_spawn` |
| `bootstrap/tests/BUILD.bazel` | `vela_test(name="bench_spawn", ...)` target added |

These mirror the existing single-threaded numbers in `STATUS.md` §3 (Vela
5ms/51ns/19.5M, Rust 2ms/21ns/46.2M, C++ 21ms/211ns/4.7M, Go 67ms/678ns/1.5M).
**Action**: dual-review and commit this scaffolding (it is code, not docs),
then extend with multi-threaded variants.

### 4.2 Plan doc

`s28-perf-plan` produces `docs/stage2/ASYNC_PERF_PLAN.md` covering:

1. **Workloads** — four canonical async micro-benchmarks:
   - **W1 Spawn throughput**: 100K Ready-only tasks (existing).
   - **W2 Multi-threaded scaling**: same 100K, N=1/2/4/8 workers.
   - **W3 Pipeline**: producer → N-stage channel → consumer (DEC-023 backpressure).
   - **W4 Generator iteration**: 1M values from `async gen counter(0, 1_000_000)`.
2. **Fairness rules**:
   - All languages use the same algorithm (no language-specific shortcuts).
   - Stdlib only (no tokio/boost.asio) — measures language+runtime, not 3rd-party schedulers.
   - Single-threaded benches pin to 1 worker; multi-threaded report a scaling curve, not a single number.
   - Each bench prints `*_tasks`, `*_time_ms`, `*_per_task_ns`, `*_tasks_per_sec`, plus `*_mem_kb` where the language exposes it.
3. **Metrics**: throughput (tasks/s), per-task latency (ns), peak RSS, scaling efficiency (speedup / ideal speedup).
4. **Target hardware**: macOS arm64 (Apple Silicon, native) + Linux ARM64 (Docker, LLVM 22). Same Docker image as `BENCHMARKS.md` §3.
5. **Reproduction**: `bench/async_comparison/run.sh` builds + runs all four language variants + tabulates.
6. **Goals** (from `STATUS.md` §3 baseline):
   - Vela single-threaded within 2.5× of Rust (currently 2.5× — met).
   - Vela multi-threaded scaling ≥ 0.6× of ideal at 4 workers (target; Phase 1 spin-yield may underperform).
   - Vela generator iteration within 3× of Rust iterator (no async overhead baseline).

### 4.3 Multi-threaded bench variants

| ID | Description | Model | LOC |
|----|-------------|-------|-----|
| `s28-perf-plan` | `docs/stage2/ASYNC_PERF_PLAN.md` (above). | orchestrator | ~250 |
| `s28-perf-mt` | `bench/async_comparison/spawn_bench_mt.{vl,cpp,go,rs}`: W2 workload. Vela uses `executor_mt`; Rust uses rayon-free `thread::scope + mpsc`; Go uses `GOMAXPROCS=N` + worker pool; C++ uses `std::thread` + `std::promise`. Each takes `--workers N` arg. | zai/glm-5.2 | ~400 total |
| `s28-perf-runner` | `bench/async_comparison/run.sh`: build all 4, run for N=1/2/4/8, write `bench/async_comparison/results.md` (table per workload). Bazel `genrule` wraps it. | zai/glm-5.2 | ~150 |

### 4.4 Generator perf (W4)

The generator bench lands **after Track B** (depends on `async gen fn`
compiling). Tracked as a follow-up:

| ID | Description | Model |
|----|-------------|-------|
| `s28-perf-gen` | `bench/async_comparison/gen_bench.{vl,rs,cpp,go}`: 1M-value iteration. Vela uses `async gen fn`; Rust uses `Iterator`; C++ uses coroutine `generator`; Go uses channel+close. | zai/glm-5.2 |

---

## 5. Track D — Wiring + Status

| ID | Description | Model |
|----|-------------|-------|
| `s28-bench-mt-test` | `bootstrap/tests/velac2/bench_spawn_mt.vl` + `BUILD.bazel` target — invokes `spawn_bench_mt` via `executor_mt`. | zai/glm-5.2 |
| `s28-status-update` | Update `STATUS.md` §3 (mark multi-threaded executor ✅, add Stream row), §7 (remove P1 #1), §8 (add this doc + ASYNC_PERF_PLAN.md). | orchestrator |
| `s28-tag` | `git tag stage2-s28` after gate passes. | orchestrator |

### 5.1 Gate

- [ ] `s28-gate-executor` — `t524_executor_mt` passes macOS + Docker 6GB
- [ ] `s28-gate-generators` — `t525_async_generator` passes (single-file only)
- [ ] `s28-gate-perf` — `run.sh` produces results table; Vela within 2.5× of Rust single-threaded
- [ ] `s28-gate-selfhost` — velac2 still self-hosts (no source regressions in compile path)
- [ ] `s28-tag` — Tagged `stage2-s28`

---

## 6. Execution Order (dependency-respecting)

```
Phase 1 (parallel, no inter-deps):
  s28-perf-plan       (orchestrator, docs-only)
  s28-gen-design      (orchestrator, DEC-125 + §3 of this doc)
  s28-mt-executor     (worker, zai/glm-5.2) ← spawn first

Phase 2 (after Phase 1):
  s28-mt-tests        (worker, depends on s28-mt-executor)
  s28-gen-runtime     (worker, depends on s28-gen-design)
  s28-perf-mt         (worker, depends on s28-mt-executor for Vela side)

Phase 3 (after Phase 2):
  s28-gen-synth       (worker, depends on s28-gen-runtime)
  s28-perf-runner     (worker, depends on s28-perf-mt)

Phase 4 (after Phase 3):
  s28-gen-tests       (worker, depends on s28-gen-synth)
  s28-bench-mt-test  (worker, depends on s28-perf-runner + s28-mt-tests)
  s28-perf-gen        (worker, depends on s28-gen-tests + s28-perf-runner)

Phase 5 (after Phase 4):
  s28-status-update   (orchestrator, docs-only)
  s28-tag             (orchestrator)
```

Max 2 parallel workers per orchestrator rule. Workers are stateless —
each prompt will include the full pitfall context, language spec, and
dependency signatures per `.agents/stage2/implement.md`.

---

## 7. Out of Scope (this milestone)

- **Async traits / `dyn Future`** — separate milestone, blocked on trait dispatch work
- **Real preemption** — cooperative yield only; preemptive signals (SIGURG-style) deferred
- **Async drop / cancel propagation** — Phase 2 of generators; documented leak in Phase 1
- **`await ??` error propagation in async context** — separate fix (STATUS.md §7 P1 #2)
- **`std.net` async I/O** — S2.23, depends on this milestone's executor
- **Streaming JSON parser** — depends on async generators; S2.21 follow-up
- **Phase 2 condvar park** — future enhancement to `executor_mt` after this milestone

---

## 8. Cross-references

- `STATUS.md` §3 (Async), §7 (P1 #1, #2)
- `ASYNC_LOWERING_DESIGN.md` — async fn lowering (precedent for Track B)
- `BENCHMARKS.md` §3 (cross-language sizes) — methodology precedent
- `DEC/20.md` (stackless coroutines), `DEC/21.md` (await), `DEC/24.md` (executor)
- `.agents/stage2/pitfalls-live.md` — P-LIVE-050 (.vlmeta two-pass), P-LIVE-055 (async_rewrite Option<T> bindings)
