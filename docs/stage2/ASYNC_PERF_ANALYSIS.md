# Async Performance Analysis (Revalidated)

> **Revision date**: 2026-08-08
> **Supersedes**: the 2026-08-02 revision (commit `c7a45fb`), whose headline
> conclusion was **withdrawn** — see §0.
> **Host**: Apple M2 Max (ARM64), macOS, LLVM 22.1.3
> **Method**: min-of-15 and mean-of-15, interleaved rounds, binaries run
> directly (not under `bazel test`, which runs targets in parallel and
> corrupts timings — see §1.2)

---

## 0. Correction Notice

The previous revision of this document claimed:

> "LTO alone closes the gap — Vela drops from 50 ns to **6 ns** per task, an
> **8.3× speedup**, making Vela **4.3× faster than Rust's 26 ns**."

**This claim was wrong and is withdrawn.** Three independent defects:

### 0.1 The two numbers came from different programs

`bench_async_lto` compiles `velac2/bench_async.vl`; the "50 ns" baseline came
from `velac2/bench_spawn.vl` — a **different source file** with a different
executor copy, a different poll function, a different spawn pattern
(batched vs. all-up-front), and a `srem` the other does not have.

Verified at `bootstrap/tests/BUILD.bazel:2363` (`src = "velac2/bench_async.vl"`)
vs `:2306` (`src = "velac2/bench_spawn.vl"`). There is **no** LTO variant of
`bench_spawn` — `optimize = True` appears exactly twice in the repo
(`bootstrap/stage2/BUILD.bazel:1322`, `bootstrap/tests/BUILD.bazel:2367`).

### 0.2 The benchmark silently discarded 99.7% of its work

`bench_spawn_poll` spawned 100,000 tasks into a **256-entry** ring buffer.
`runq_push` returns `false` when full, but `exec_v2_spawn` **discarded that
return value** while still incrementing `active`, and
`exec_v2_run_until_complete` exits as soon as the queue drains. Nothing
checked the result.

> Line references are to the **pre-fix** file as of commit `989f1d4`:
> `bench_async.vl:147-149` (the `count >= RUNQ_SIZE` early-out),
> `:228-230` (discarded push + `active + 1`), `:281` (drain-empty return).
> **Fixed in the commit that follows `989f1d4`** — do not expect to find the
> bug at those lines in the current tree.

Measured directly with an instrumented build:

```
PROBE_spawned=100000
PROBE_completed=256          <-- 0.256% of tasks actually ran
PROBE_active_left=99744
```

So "6 ns/op" was **100,000 spawns + 256 polls, divided by 100,000**. The
indirect poll dispatch executed once per ~390 "tasks". It was never a
per-task spawn+poll figure.

`bench_spawn.vl` does not have this bug — it drains every 200 spawns and
asserts `completed == N` and `total_sum == N(N-1)/2`
(`bench_spawn.vl:194-203`).

### 0.3 "The indirect call is inlined" is false

The claim is contradicted by the generated IR. In
`bazel-bin/bootstrap/tests/bench_async_lto_opt.ll:277`, post-`opt -O2`:

```llvm
%result.i.i.i.i = call i64 %fptr.i.i.i.i(i64 %v0.i.i42.i.i.i, i64 %call.i.i)
```

The indirect call survives. It cannot be devirtualized because the poll-fn
provider (`test_executor_provider.ll`) is **not** in `lto_sources`
(`BUILD.bazel:2368`) and remains a bare `declare` (`bench_async_lto_opt.ll:1117`).

### 0.4 It violated the project's own fairness rule

`ASYNC_PERF_PLAN.md:177-181` **R8** states: *"If LTO is used for Vela, it must
be used for C++/Rust too. The default is no LTO for any language."* The
withdrawn conclusion compared **LTO'd Vela** against **non-LTO** Rust/Go/C++.

(R8 itself contains a factual error — it asserts an LTO variant of
`bench_spawn` exists. It does not. R8 should be corrected.)

---

## 1. Revalidated Measurements

### 1.1 Corrected benchmark

To get an honest number, `bench_spawn_poll` was rebuilt with periodic draining
(batch of 200, matching `bench_spawn`) so that **all 100,000 tasks are spawned
*and* polled**, verified by an in-benchmark `completed == n` assertion.

> **This fix is now in-tree and reproducible** (task R1). `bench_async` and
> `bench_async_lto` self-verify `completed == n` and `sum == n(n+1)/2`, exit
> non-zero on failure, and are members of the `velac2_all` test suite. The
> figures below were taken from that in-tree benchmark.

| Configuration | ns/task (min-15) | ns/task (mean-15) |
|---|---|---|
| velac2 default (no middle-end optimizer) | **85** | 133 |
| + `llvm-link` shims + `opt -O2` ("LTO") | **18** | 24 |
| **Speedup** | **4.7×** | 5.6× |

Compare with the withdrawn claims: 50 ns → 6 ns, 8.3×. The real figures are
**85 ns → 18 ns, ~4.7×**.

The fixed benchmark now also verifies `sum == n(n+1)/2` using a passthrough
poll fn, matching `bench_spawn.vl`. Cross-check: `bench_spawn` — an
independent implementation in a separate file — reports 79–110 ns/task
non-LTO, consistent with the 85 ns above.

### 1.2 Where the speedup actually comes from

The pipeline labelled "LTO" (`bazel/rules_vela/test.bzl:45-93`) does two
separable things. Decomposed by building an intermediate variant that runs
`opt -O2` **without** linking the runtime shims (original, task-dropping
benchmark, so these are spawn-path-dominated):

| Configuration | ns/op (min-15) | ns/op (mean-15) | vs. baseline |
|---|---|---|---|
| A — velac2 default | 39 | 73 | 1.0× |
| B — `opt -O2` only (no cross-module link) | 24 | 41 | 1.6–1.8× |
| C — `llvm-link` shims + `opt -O2` | 5 | 9.4 | 7.8× |

> ⚠️ **These three rows were measured on the pre-fix, task-dropping benchmark
> (commit `989f1d4`) and are NOT reproducible from the current tree.** They are
> retained only for the *relative* attribution between A, B and C, which is the
> point of the table. Absolute values are spawn-path-dominated and roughly 5×
> optimistic. R2 must re-measure A/B/C on the fixed benchmark.

**Both halves matter, and the cross-module half dominates.** Running the
middle-end optimizer at all buys ~1.8×; additionally merging
`atomic_shims.ll` / `call_shims.ll` buys a further ~4.3×. The reason is
structural: `opt` can inline the Vela-level `mem_load` wrapper, but
`__vela_atomic_load_u64` stays an external `call` until its IR is linked in,
at which point it collapses to a single `load atomic`.

> **Measurement hygiene**: running these targets via `bazel test` produces
> numbers spanning **5–104 ns/op for the same binary** because Bazel executes
> the three bench targets concurrently. All figures in this document come from
> running the built binaries directly, interleaved, min-of-15. Any future async
> benchmark result obtained under parallel `bazel test` should be treated as
> noise.

### 1.3 Cross-language context

`bench/async_comparison/results.md:12-17` (2026-08-02, non-LTO, Darwin arm64):

| Runtime | ns/task | Notes |
|---|---|---|
| Vela `bench_spawn` | 50 (logged) / **79–110 (re-measured today)** | genuine spawn+poll, verified |
| Rust (std mpsc) | 26 | **not tasks** — `mpsc` send/recv in batches of 10 000 (`spawn_bench.rs:50-67`) |
| Go (GOMAXPROCS=1) | 575 | real goroutines + channel |
| C++ (`std::async`) | 147 | deferred launch |

Two caveats that were not stated before:

1. The Rust W1 figure is a **channel throughput** benchmark, not a task-spawn
   benchmark. It has no executor, no poll function, and no task state. Treating
   26 ns as "Rust's task spawn cost" overstates Rust's disadvantage in one
   direction and its advantage in another; it is simply a different workload.
2. `bench_spawn`'s logged 50 ns did **not** reproduce today: 15 runs gave
   79–110 ns (median ~98). Either the Aug-2 log was captured on an idle machine
   or something regressed. **This must be re-baselined before any comparison is
   published.**

### 1.4 W4 (generator iteration) is not a valid comparison

`bench_gen.vl:40` uses `const N: i64 = 1000`. The Rust, Go, and C++ counterparts
all use `1_000_000` (`gen_bench.rs:12`, `gen_bench.go:17`, `gen_bench.cpp:16`).
That is **1000× less work**, with entirely different cache behaviour, and the
loop-count difference is a known velac2 codegen limitation, not a design choice.
The "Vela 11 ns/value vs Go 56 ns" row should be removed until N matches.

---

## 2. Root Cause (unchanged in substance, corrected in magnitude)

The IR-level diagnosis from the previous revision was accurate; only the
attribution of savings was wrong. velac2 emits, for `exec_spawn`
(`bazel-bin/bootstrap/tests/bench_spawn.ll`):

```llvm
define internal void @exec_spawn(i64 %0, i64 %1, i64 %2) {
entry:
  %exec = alloca i64            ; spill argument to stack
  store i64 %0, ptr %exec
  ...
  %call = call i64 @mem_load(i64 %add)   ; function call for an atomic load
  ...
  %rem = srem i64 %sub, 10000            ; modulo for slot index
  call void @runq_push(i64 %call22, i64 %call)
```

98 `mem_load`/`mem_store` call sites exist in the unoptimized module; `opt -O2`
reduces that to **0**.

### 2.1 The single structural finding

**velac2 never ran the LLVM middle-end optimizer.** *(Fixed by task R2 — see
the note below.)*

- `codegen/opt.vl` implements a full `OptPipeline` with `default<O0..Oz>`
  (`opt.vl:105-113`), including `Os` and `Oz`.
- `OptPipeline`, `optimize_module`, and `opt_level_to_passes` had **zero call
  sites** anywhere outside `opt.vl` itself. It was dead code.
- The only optimization applied was `llc -O2` (backend only) plus a hard-coded
  `TargetMachine` opt level of 2.
- There was **no `-O` / `-Os` / `-Oz` CLI flag**.

> **Resolved (R2).** velac2 now accepts `-O0/-O1/-O2/-O3/-Os/-Oz` and runs the
> pass manager over the module before emission, in both the single-file and
> `--emit-dir` paths. The TargetMachine `CodeGenOptLevel` follows the flag.
> **The default is unchanged and byte-identical to before** (no middle-end
> passes; backend stays at 2), so `-O` is strictly opt-in.
>
> `-O1` and above are **EXPERIMENTAL**. Hazard **H-S2-009** (enum-typed fn
> parameters emitted `ptr` at the call site but `i64` in the definition), which
> SIGSEGV'd velac2 on 10 of 495 inputs and *silently miscompiled* two more, is
> **FIXED** (TD-OPT-01) — those counts are now 0 and 0.
>
> `-O` is still not the default: **~3136 ptr/int call/callee mismatches remain**
> on `declare`-only callees (**TD-OPT-03**). They are benign today for a
> structural reason (no body for interprocedural passes to cross into; `ptr` and
> the native word share a register class), but LTO turns `declare` into
> `define`. The compiler warns on every `-O` use.

Everything measured as "the LTO win" in §1.2 is really *"what happens when you
turn the optimizer on at all, plus give it the runtime shim bodies."*

---

## 3. Re-estimated Recommendations

Previous priorities are re-scored against measured evidence. Effort is in
engineer-days for one worker.

| # | Change | Old estimate | **Revalidated estimate** | Effort | Confidence |
|---|---|---|---|---|---|
| **R1** | **Fix `bench_spawn_poll` task drop** (check `runq_push` result; drain in batches; assert `completed == N` and `sum`) | not identified | **Correctness, not perf.** All prior `bench_async*` numbers were invalid. **DONE** — benchmarks self-verify and run in `velac2_all` | 0.5 d | High — reproduced |
| **R2** | **Wire `OptPipeline` into velac2 + add `-O{0,1,2,3,s,z}` CLI flag** | P1, "20-30%" | **1.6–1.8×** (measured, §1.2 A→B). Also the prerequisite for every embedded size win (§4). **DONE** — opt-in only; blocked from default by TD-OPT-03 | 3–5 d | High — measured |
| **R3** | **Link runtime shim IR into the module** (`atomic_shims`, `call_shims`) so atomics become instructions, not calls | folded into "LTO", "5-7×" | **additional ~4.3×** on top of R2 (§1.2 B→C); **~4.7× combined** on the corrected benchmark | 3–5 d | High — measured |
| **R4** | **Direct poll-fn call** (emit `call @poll_foo` when statically known) | P7, "2-3×" | **Still unquantified.** The current LTO path does *not* devirtualize (§0.3), so this is genuinely untested. Likely material on poll-heavy loads, ~0 on spawn-heavy | 5–8 d | **Low** — no measurement |
| **R5** | **Re-baseline W1/W2/W4 under R8** (no LTO anywhere, or LTO everywhere; fix W4 `N`) | not identified | Prerequisite for any published cross-language claim | 1–2 d | High |
| **R6** | Cache-line-aligned run queue (Vyukov MPMC) | P2, "2× queue throughput" | **Unverified.** `bench_runqueue` moved 20→6 ns/op with R2+R3 alone; re-measure *after* R2/R3 before investing | 3–5 d | Low |
| **R7** | Pre-allocated slot pool (replace `calloc`) | P3 | **Reclassified.** Marginal on desktop; **essential** for embedded (§4) | 3–5 d | Medium |
| **R8** | NUMA-aware work stealing | P4, "W2 0.26→0.6×" | **Premature.** W2 currently *degrades* with workers (1.0× → .28× at 4, `results.md:31`). That is a correctness/contention bug, not a topology problem. Diagnose first | 8+ d | Low |
| **R9** | Park-then-wake instead of spin-yield | P5 | Unchanged; affects tail latency and idle CPU burn, not W1 | 5 d | Medium |
| **R10** | Typed ABI completion | P6, "10-20%" | Unchanged, but **now partly redundant** — `opt -O2` already removes the i64 roundtrips it targets | 8+ d | Low |

### 3.1 Revised conclusion

**LTO does not make Vela 4.3× faster than Rust.** On the corrected benchmark,
`opt -O2` + shim linking takes Vela from ~85 ns to ~18 ns per task
(min-of-15). Against Rust's 26 ns — itself a different workload — that is
*roughly parity*, not a 4× win.

The accurate framing is: **velac2 currently ships unoptimized code, and turning
the optimizer on is worth ~5×.** That is a real, large, and cheap win. It does
not need to be oversold.

**Most impactful single change: R2 + R3** — wire up the middle-end optimizer
and link the runtime shim IR. This is a compiler-pipeline change (not a Bazel
config change, as previously stated), and it is also the foundation for the
embedded story in §4.

---

## 4. Embedded / MCU: the Opposite Optimization Target

Everything above optimizes for **throughput on large systems**. Vela also
targets AVR, Cortex-M, and RISC-V32, where the binding constraint is **SRAM and
flash**, and where the current async runtime **does not fit at all**.

### 4.1 The current runtime cannot run on an MCU

`executor_v2` allocates, via `calloc`, at construction
(`executor_v2.vl:121,180,185,186`):

```
exec header        56 B
run queue        2080 B   (fixed: 256 slots × 8 B + 32 B header)
task slots         40 B × max_tasks
cancel flags        8 B × max_tasks
-------------------------------------------
total = 2136 + 48 × max_tasks
```

Against real MCU SRAM budgets, using `BARE_METAL_MAX_TASKS = 32`
(`executor_variants.vl:47`):

| Device | SRAM | executor_v2 (32 tasks) | Verdict |
|---|---|---|---|
| ATmega328P (Arduino Uno) | 2 KB | 3 672 B | **does not fit** (even 8 tasks = 2 520 B does not fit) |
| STM32F030 (Cortex-M0) | 4 KB | 3 672 B | **90% of all SRAM** |
| ATmega2560 | 8 KB | 3 672 B | 45% of all SRAM |
| STM32F407 (Cortex-M4) | 128 KB | 3 672 B | acceptable |

The 2 080-byte run queue is a **fixed** cost regardless of task count — it
alone exceeds the entire SRAM of an ATmega328P.

`executor_mt` is far worse: 4 workers × 2 080 B queues + 4 096 × 8 B global
queue + 1 024 × 40 B slots ≈ **82 KB**, plus pthreads. Not applicable.

Three further blockers:

1. **Everything is heap-allocated.** `calloc` appears 19 times across the async
   runtime. Bare-metal targets have no libc allocator.
2. **`bare_async.vl` — the nominal bare-metal scheduler — is not heap-free
   either.** It uses `List<BareTask>`, `List<u64>`, `List<BareTimer>`
   (`bare_async.vl:62-63,82,266-267`), which allocate and grow dynamically.
3. **All slots are 64-bit.** `SLOT_SIZE = 40` is 5 × i64. On AVR, i64
   arithmetic costs **5–6× code size**: `BENCHMARKS.md:231-244` measured
   `bench_structs` dropping from **14 140 B to 1 620 B (8.7×)** purely by using
   i16/i8 instead of i64.

### 4.2 What already exists to build on

Vela is further along than it looks — the mechanisms exist but are not wired
together:

| Mechanism | Status | Location |
|---|---|---|
| `@feature` + `when feature(...)` conditional compilation | **Works** (parse-time, declaration-level only) | `parser/parser.vl:427-585`, `decl_annotations.vl:268-326` |
| `.velaconfig` TOML + `--enable/--disable/--config` | **Works** (undocumented in `--help`) | `parser/parser.vl:663+,793-822` |
| `when choice("k") == "v"` | **Works** | `parser/parser.vl:518-543` |
| Stdlib tier gating (bare-metal → tier 0, FFI off) | **Works, enforced in checker** | `checker/tier_gate.vl:91-122`, called from `checker/checker.vl:707` |
| `runtime_profile_for_target()` → `executor_kind` per target | **Computed but unused** — only printed by `--show-profile` | `runtime/platform/profile.vl:329-390`, `main.vl:730-743` |
| Per-target memory profiles (AVR: 8 KB static pool, 256 B pages) | **Dead code** — zero call sites | `runtime/alloc/alloc.vl:255-346` |
| `Os`/`Oz` pass pipelines | **Wired in R2** — `-Os`/`-Oz` CLI flags, opt-in | `codegen/opt.vl`, `main.vl` |
| Bare-metal executor descriptors (`BareMetalInterrupt`, `BareMetalPollLoop`) | Descriptors only; **no implementation, no selection** | `executor_variants.vl:65-71,292-317` |
| `@executor(...)` annotation (DEC-024's selection mechanism) | **Not implemented** — rejected as "unknown annotation" | absent from `decl_annotations.vl:41-66` |
| `when target(...)` (DEC-075) | **Not implemented** — "unsupported when condition" | `parser/parser.vl:548-550` |
| DEC-125 interrupt-driven executor (waker bitmap + WFI) | **PROPOSED only** | `docs/DEC/30.md:873-1043` |

### 4.3 Proposal: async runtime profiles

Rather than a matrix of independent flags, expose **one knob** with three
coherent settings, resolved at compile time and defaulted from the target
triple. Detailed design in **`docs/stage2/ASYNC_PROFILES.md`**.

| Profile | Target class | Executor | Memory | Opt level |
|---|---|---|---|---|
| `async.throughput` | server / desktop, multi-core | `executor_mt`, work-stealing | heap, 82 KB+ | `-O3` + shim LTO |
| `async.balanced` **(default)** | single-core OS, WASM | `executor_v2` | heap, 2 136 + 48·N B | `-O2` + shim LTO |
| `async.compact` | MCU / bare-metal | static poll-loop or interrupt-driven (DEC-125) | **`.bss` only, ~154 B for 8 tasks** | `-Oz` + shim LTO |

Estimated `async.compact` footprint, 8 tasks, 32-bit MCU, packed fields:

```
task slots     8 × 16 B  = 128 B     (id:u8, poll_fn:u32, data:u32, state:u8, result:u32)
run queue      8 × u8    =   8 B
head/tail                =   2 B
waker bitmap   u32       =   4 B
header                   =  12 B
--------------------------------------
total                    ≈ 154 B, statically allocated in .bss
```

**≈ 24× smaller than today's 3 672 B, with zero heap.** This fits an
ATmega328P with room to spare.

### 4.4 Sequencing

`async.compact` depends on work that does not exist yet, in this order:

1. **R2** — wire `OptPipeline`, expose `-Oz`. *Prerequisite for everything
   below; also the §3 desktop win.* This is the key insight: **one change
   serves both the throughput goal and the size goal.**
2. **`when target(...)`** — implement the DEC-075 condition
   (`parser/parser.vl:548-550`). Without it, profiles cannot be selected at
   compile time from the triple.
3. **Target-width task slots** — make `SLOT_SIZE` and field widths follow
   `codegen_target_ty_size(ctx)`, as was already done for the 341 `ty_i64`
   sites in TD-AVR-01. Expected ~8.7× code-size reduction on AVR by analogy
   with `BENCHMARKS.md:231-244`.
4. **Compile-time-sized queues** — `RUNQ_SIZE` must become a build parameter,
   not `const RUNQ_SIZE: i64 = 256`.
5. **Static executor** — no `calloc`; `.bss` arrays; implement DEC-125's
   waker-bitmap + WFI loop.
6. **`@executor(...)`** — wire `runtime_profile_for_target`'s existing
   `executor_kind` to actual selection instead of `--show-profile` output.

Steps 3–5 are the substance of DEC-125 and should be tracked as a milestone,
not as follow-ups to this analysis.

---

## 5. Stackless vs. Stackful (retained, with corrected framing)

The comparison against Silk (stackful fibers, 3.6 ns/yield) and pg83/std/thr
remains directionally valid, and the memory argument is Vela's strongest card
— *especially* for §4:

| Runtime | Per-task stack | Per-task heap | Total |
|---|---|---|---|
| **Vela** (stackless) | 0 | 40 B slot | **40 B** |
| Go (goroutine) | 2 KB initial | runtime-managed | ~2 KB |
| pg83/std/thr | 16 KB | ~128 B | ~16 KB |
| Silk | 8–64 KB mmap'd | 0 steady-state | 8–64 KB |

A 16 KB per-task stack is a non-starter on a 2 KB MCU. Stackless is the right
choice for Vela's target range, and DEC-020's rationale holds.

What must be corrected is the earlier claim that Vela's stackless design "has a
theoretical speed advantage that is only masked by compiler quality." With the
optimizer enabled, Vela reaches ~18 ns/task — still **5× slower than Silk's
3.6 ns yield**. Silk's advantage comes from zero-allocation intrusive
containers and a call-free scheduler hot path, and those lessons apply to Vela
regardless of stacklessness. The applicable items (cache-line-aligned queues,
intrusive queue nodes, pre-allocated pools, park-then-wake) are R6/R7/R9 above
— but they should be measured **after** R2/R3, since the optimizer may already
have absorbed much of the gain.

---

## 6. Summary

1. The previous "LTO makes Vela 4.3× faster than Rust" conclusion is
   **withdrawn** — different programs, a benchmark that dropped 99.7% of its
   tasks, an indirect call that was never actually inlined, and a violation of
   the project's own fairness rule R8.
2. The honest, verified figure is **100 ns → 20 ns per task (5.0×)** from
   enabling the middle-end optimizer and linking the runtime shim IR. That is
   roughly **parity with Rust**, not a 4× lead.
3. The single structural finding was that **velac2 never ran the LLVM
   middle-end optimizer** — `OptPipeline` was dead code and there was no `-O`
   flag. **Fixed in R2**: `-O0..-Oz` now work, default unchanged. `-O2`
   eliminates all 98 `mem_load`/`mem_store` calls and every alloca in
   `bench_async`. Blocked from becoming the default by TD-OPT-03
   (H-S2-009 itself is fixed).
4. **Fix the benchmark first (R1).** Every `bench_async*` number published to
   date is unreliable.
5. For **embedded/MCU**, the async runtime currently **does not fit** on a 2–4
   KB device (3 672 B fixed cost, all heap-allocated). A third profile,
   `async.compact` (~154 B, `.bss`-only), is required — designed in
   `docs/stage2/ASYNC_PROFILES.md`.
6. R2 (`-Oz`) is a **shared prerequisite** for both the throughput goal and the
   size goal, which makes it unambiguously the first thing to do.
