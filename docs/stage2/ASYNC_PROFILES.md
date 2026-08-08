# Async Runtime Profiles: Throughput vs. Footprint

> **Status**: DESIGN — not implemented
> **Date**: 2026-08-08
> **Motivation**: `docs/stage2/ASYNC_PERF_ANALYSIS.md` §4
> **Related DECs**: DEC-020 (stackless coroutines), DEC-024 (pluggable
> executor), DEC-049 (allocator architecture), DEC-051 (stdlib tiers),
> DEC-052 (runtime profiles), DEC-075 (feature flags), DEC-122 (runtime
> lifecycle), DEC-125 (interrupt-driven bare-metal executor)

---

## 1. Problem

Vela's async runtime is tuned for one point on the design space — a
multi-core OS host with libc — and does not reach the other end.

**Measured on the current runtime** (`executor_v2.vl:121,180,185,186`):

```
exec header        56 B
run queue        2080 B   fixed, independent of task count
task slots         40 B × max_tasks
cancel flags        8 B × max_tasks
─────────────────────────────────────
                 2136 + 48 × max_tasks   — all via calloc()
```

| Device | SRAM | Runtime cost (32 tasks) | Fits? |
|---|---|---|---|
| ATmega328P | 2 KB | 3 672 B | **No** — 8 tasks (2 520 B) also fails |
| STM32F030 (M0) | 4 KB | 3 672 B | 90% of SRAM |
| ATmega2560 | 8 KB | 3 672 B | 45% of SRAM |
| STM32F407 (M4) | 128 KB | 3 672 B | Yes |
| Linux server | GBs | 82 KB (`executor_mt`, 4 workers) | Yes |

Four independent blockers for MCU targets:

1. **Fixed 2 080-byte run queue** — exceeds an ATmega328P's entire SRAM.
2. **Heap-only** — `calloc` appears 19× across `runtime/async/*.vl`; bare-metal
   has no libc allocator.
3. **`bare_async.vl` is not heap-free** — the nominal bare-metal scheduler uses
   `List<BareTask>` / `List<u64>` / `List<BareTimer>`
   (`bare_async.vl:62-63,82,266-267`), which allocate and grow.
4. **64-bit-everything** — `SLOT_SIZE = 40` is 5 × i64. On AVR, i64 arithmetic
   costs 5–6× code size; `BENCHMARKS.md:231-244` measured **14 140 B → 1 620 B
   (8.7×)** from switching to i16/i8.

Meanwhile the server end was *also* unserved: velac2 never ran the LLVM
middle-end optimizer at all (`ASYNC_PERF_ANALYSIS.md` §2.1), leaving ~5× on the
table. **Fixed in R2** — `-O0..-Oz` now exist and are wired end to end,
including for cross-compilation targets. They are opt-in and EXPERIMENTAL
(blocked from becoming the default by hazard H-S2-009).

The two ends pull in opposite directions — inlining and unrolling buy speed but
cost flash; static preallocation bounds RAM but wastes it when idle. A single
fixed runtime cannot serve both.

---

## 2. Design Principle: One Knob, Not Twenty

Independent flags (`--enable-work-stealing`, `--runq-size=…`,
`--no-heap`, …) produce a combinatorial space that cannot be tested and that
users cannot reason about. Instead: **three named profiles**, each a coherent
set of decisions, defaulted from the target triple and overridable as a whole.

Individual knobs remain available for expert override, but the profile is the
supported interface.

```
                 ┌──────────────────────────────────────────┐
   target triple │  aarch64-linux  →  async.throughput       │
        ─────────┤  wasm32-wasi    →  async.balanced         │
                 │  avr-*, *-none  →  async.compact          │
                 └──────────────────────────────────────────┘
                                    │
                    override: .velaconfig / --choice
                                    │
                                    ▼
                    ┌───────────────────────────────┐
                    │  resolved AsyncProfile        │
                    │  → executor impl              │
                    │  → queue sizing               │
                    │  → allocation strategy        │
                    │  → opt level                  │
                    └───────────────────────────────┘
```

---

## 3. The Three Profiles

| | `async.throughput` | `async.balanced` *(default)* | `async.compact` |
|---|---|---|---|
| **Target class** | multi-core OS | single-core OS, WASM | MCU / bare-metal |
| **Executor** | `executor_mt` work-stealing | `executor_v2` | static poll-loop **or** interrupt-driven (DEC-125) |
| **Threads** | N workers (≤64) | 1 | 1 |
| **Allocation** | `calloc` at startup | `calloc` at startup | **none** — `.bss` |
| **Run queue** | 256/worker + 4096 global | 256 | `N` entries, `N` = max_tasks |
| **Slot width** | i64 fields (40 B) | i64 fields (40 B) | target-width, packed (~16 B on 32-bit, ~10 B on AVR) |
| **Task id** | u64 | u64 | u8 (≤255 tasks) |
| **Waker** | atomic per-slot | atomic per-slot | `u32` bitmap (≤32 tasks) |
| **Idle** | park/unpark | spin-yield | `WFI` / `SLEEP` |
| **Atomics** | full | full | **none** — interrupt masking on single core |
| **Timers** | heap timer wheel | heap timer wheel | static array, HW timer |
| **Cancellation** | per-task flag array | per-task flag array | bit in state field |
| **Opt level** | `-O3` + shim LTO | `-O2` + shim LTO | `-Oz` + shim LTO |
| **Footprint (8 tasks)** | ~82 KB | ~2 520 B | **~154 B** |
| **Footprint (32 tasks)** | ~82 KB | ~3 672 B | **~586 B** |

### 3.1 `async.compact` layout (8 tasks, 32-bit MCU)

```
struct CompactSlot {          // 16 B packed
    poll_fn:   u32            // function pointer
    task_data: u32            // frame pointer
    result:    u32
    id:        u8
    state:     u8             // + cancel bit
    _pad:      u16
}

static SLOTS:  [CompactSlot; 8]  = ...   // 128 B  .bss
static RUNQ:   [u8; 8]           = ...   //   8 B  .bss
static HEAD:   u8                        //   1 B
static TAIL:   u8                        //   1 B
static WAKERS: u32                       //   4 B  bitmap (DEC-125)
static HDR:    CompactHeader             //  12 B  next_id, active, completed
─────────────────────────────────────────────────
total                                     ≈ 154 B, zero heap
```

**≈24× smaller than the 3 672 B `async.balanced` equivalent.** On AVR with
16-bit pointers the slot shrinks to ~10 B, giving ~106 B total.

### 3.2 `async.compact` scheduler loop (DEC-125)

```
loop {
    let ready = atomic_swap(&WAKERS, 0)       // or: mask interrupts, read, clear
    if ready == 0 { WFI(); continue }         // sleep until an ISR wakes us
    for i in bits_set(ready) {
        poll(SLOTS[i])                        // direct call where devirtualizable
    }
}
```

No heap, no locks, no work stealing, no thread handles. ISRs wake tasks with a
single `WAKERS |= 1 << id`.

---

## 4. Selection Mechanism

All three layers below already exist in some form; the work is wiring, not
invention.

### 4.1 Default from target triple

`runtime/platform/profile.vl:329-390` **already computes** an `executor_kind`
per target (AVR → `4` = `BareMetalPollLoop`; bare ARM/RISC-V → `3` =
`BareMetalInterrupt`). It is currently consumed only by `--show-profile`
(`main.vl:730-743`).

**Change**: feed `runtime_profile_for_target()` into codegen instead of
discarding it.

### 4.2 Explicit override

Reuse the existing DEC-075 `choice` machinery, which already parses and
evaluates at parse time (`parser/parser.vl:518-543`, `.velaconfig` at
`parser/parser.vl:663+`):

```toml
# .velaconfig
[choice]
async_profile = "compact"

[async.compact]
max_tasks = 8          # sizes SLOTS/RUNQ/WAKERS at compile time
timers    = 4
```

```vela
when choice("async_profile") == "compact" {
    // compact executor declarations
}
```

Gap: the `--choice k=v` CLI flag specified by DEC-075 (`docs/DEC/22.md:867`) is
**not implemented** — only `--enable`/`--disable`/`--config` exist
(`parser/parser.vl:793-822`).

### 4.3 Per-declaration override

DEC-024's `@executor(...)` annotation (`docs/DEC/03.md:352-378`). **Not
implemented** — absent from the known-annotation list
(`parser/decl_annotations.vl:41-66`), so `@executor(bare_metal.interrupt)`
currently fails as "unknown annotation".

```vela
@executor(bare_metal.interrupt, max_tasks: 8)
static EXECUTOR: InterruptExecutor = InterruptExecutor.new()
```

### 4.4 Precedence

```
@executor(...)  >  .velaconfig [choice]  >  --choice CLI  >  target-triple default
```

---

## 5. Guardrails

Profile choice must be **enforced**, not merely suggested, or MCU builds will
silently pull in the heap.

Vela already enforces an analogous rule: `checker/tier_gate.vl:91-122` restricts
bare-metal targets to stdlib tier 0 and disables FFI, called from
`checker/checker.vl:707`. Extend the same mechanism:

| Rule | Enforcement |
|---|---|
| `async.compact` forbids `calloc`/`malloc` in reachable async code | checker error, like tier gating |
| `async.compact` forbids `List<T>` in runtime paths | checker error — closes the `bare_async.vl` gap |
| `async.compact` requires `max_tasks ≤ 32` (bitmap width) | checker error with explicit message |
| `async.throughput` on a bare-metal triple | checker error — incompatible profile |
| Task count exceeds compiled `max_tasks` | compile-time error where statically known; `spawn` returns `0` otherwise |

Note that today `exec_v2_spawn` **silently discards** the `runq_push` failure
(`ASYNC_PERF_ANALYSIS.md` §0.2). Whatever the profile, spawn failure must be
surfaced, not swallowed.

---

## 6. Implementation Plan

Ordered by dependency. Effort is engineer-days for one worker.

| Step | Work | Effort | Blocks | Notes |
|---|---|---|---|---|
| ~~**P1**~~ | ~~Wire `OptPipeline` into velac2; add `-O{0,1,2,3,s,z}` CLI flag~~ **DONE (R2)** | 3–5 d | everything | Landed. `-Oz` verified end to end for `thumbv7em-none-eabi` and `avr-none-none` (`--emit obj` produces real objects). Opt-in; EXPERIMENTAL until H-S2-009 is fixed |
| **P2** | Link runtime shim IR (`atomic_shims`, `call_shims`) into the module by default | 3–5 d | — | measured additional ~4.3× (`ASYNC_PERF_ANALYSIS.md` §1.2) |
| **P3** | Implement `when target(os=…, arch=…)` | 3–5 d | P5, P6 | currently "unsupported when condition" (`parser/parser.vl:548-550`); DEC-075 specifies it |
| **P4** | Target-width, packed task slots | 5–8 d | P7 | mirror the TD-AVR-01 migration (341 `ty_i64` sites → `codegen_target_ty_size`). Expect ~8.7× AVR code-size win by analogy with `BENCHMARKS.md:231-244` |
| **P5** | Make `RUNQ_SIZE`, `max_tasks`, timer count **build parameters** | 3–5 d | P7 | today hard-coded (`executor_v2.vl:56`, `executor_mt.vl:86,134,141`) |
| **P6** | Feed `runtime_profile_for_target()` into codegen; add `--choice` CLI flag | 3–5 d | P8 | profile is computed already, just discarded |
| **P7** | `async.compact` executor: `.bss` statics, waker bitmap, WFI loop (DEC-125) | 8–13 d | — | supersedes `bare_async.vl`'s `List`-based scheduler |
| **P8** | `@executor(...)` annotation (DEC-024) | 3–5 d | — | parser + checker + codegen selection |
| **P9** | Extend tier-gate checker with profile guardrails (§5) | 3–5 d | — | reuse `checker/tier_gate.vl` pattern |
| **P10** | Size + footprint regression tests per profile in CI | 3–5 d | — | assert AVR `.bss` ≤ budget; see §7 |

**Total: roughly 40–60 engineer-days.**

P1+P2 (~1–2 weeks) deliver the entire desktop throughput win *and* unlock every
subsequent embedded step. They should be done first regardless of embedded
priority.

---

## 7. Acceptance Criteria

Profiles are unfalsifiable without enforced budgets. Proposed CI gates,
extending the existing binary-size targets at `BENCHMARKS.md:308-315` (AVR
bare-metal < 8 KB; Cortex-M < 32 KB):

| Gate | Profile | Threshold |
|---|---|---|
| `.bss` + `.data` for an 8-task async program | `async.compact` | **≤ 512 B** |
| `.text` for the same program on AVR | `async.compact` | **≤ 4 KB** |
| Zero `calloc`/`malloc` symbols in the linked ELF | `async.compact` | **0** |
| Per-task spawn+poll, 100 K tasks, verified `completed == N` | `async.balanced` | **≤ 25 ns** (currently ~20 ns min) |
| W2 scaling at 4 workers | `async.throughput` | **≥ 2.0×** (currently **0.28×** — a bug, `results.md:31`) |

The async benchmarks were fixed in task R1: `bench_async` and
`bench_async_lto` now self-verify `completed == n` and `sum == n(n+1)/2`,
exit non-zero on failure, and run in the `velac2_all` suite. Numbers
predating that fix (which completed 256 of 100 000 tasks) must not be
reused — see `ASYNC_PERF_ANALYSIS.md` §0.2.

---

## 8. Open Questions

1. **Profile granularity** — is `async.*` a standalone knob, or a facet of a
   whole-program profile (`profile = "embedded"`) that also selects allocator,
   panic strategy, and stdlib tier? DEC-052 already defines `RuntimeProfile`
   with `alloc_layer_zero`, `panic_strategy`, `io_backend` fields — `async` may
   belong inside it rather than beside it.
2. **`max_tasks > 32` on compact** — the `u32` waker bitmap caps at 32. Options:
   multi-word bitmap (costs RAM + a scan loop), or hard-cap at 32 and require
   `async.balanced` above that. **Recommend: hard-cap, with a clear diagnostic.**
3. **Atomics on single-core MCUs** — `async.compact` proposes interrupt masking
   instead of atomics. That is correct for single-core Cortex-M/AVR but wrong
   for multi-core MCUs (RP2040, ESP32). Does `async.compact` need a
   `smp: true` sub-flag?
4. **WASM** — currently mapped to `async.balanced`, but WASM has no threads and
   a 64 KB page granularity. A fourth `async.wasm` profile may be warranted;
   `executor_variants.vl:53` already defines `WASM_MAX_TASKS = 256`.
5. **Does `async.compact` need channels at all?** `channel_v2.vl` allocates per
   send (`channel_v2.vl:73,98-99`). A static bounded channel
   (`Channel<u8>.static_bounded<32>()`, DEC-024 `03.md:413-417`) is a separate
   design item.
6. **Migration** — `bare_async.vl` (588 LOC) and `executor_variants.vl`
   (492 LOC) are `List`-based models with no wiring to codegen. Are they
   refactored into `async.compact`, or deleted and replaced?

---

## 9. Relationship to Existing Work

This design **adds no new mechanism categories**. Everything below already
exists; the work is connecting it:

| Needed | Already exists as | State |
|---|---|---|
| Conditional compilation | `when feature(...)`, `when choice(...)` | works (decl-level) |
| Build configuration | `.velaconfig`, `--enable/--disable/--config` | works |
| Target-conditional selection | `when target(...)` | **missing** (P3) |
| Per-target profile computation | `runtime_profile_for_target()` | computed, **discarded** (P6) |
| Per-target memory profiles (AVR: 8 KB pool, 256 B pages) | `runtime/alloc/alloc.vl:255-346` | **dead code** |
| Size-optimized codegen | `OptPipeline` `default<Os>` / `default<Oz>` | **works** — `-Os`/`-Oz` wired in R2 |
| Target-width types | `codegen_target_ty_size(ctx)` | works — used for 341 sites in TD-AVR-01, **not** for task slots (P4) |
| Profile enforcement | `checker/tier_gate.vl` | works for stdlib tiers; extend to async (P9) |
| Bare-metal executor spec | DEC-125 | **PROPOSED**, unimplemented (P7) |
| Executor selection syntax | DEC-024 `@executor(...)` | **PROPOSED**, unimplemented (P8) |

The gap between Vela's design documents and its implementation is the real
finding here: DEC-024, DEC-052, DEC-075, and DEC-125 collectively describe most
of this profile system, and substantial supporting code has been written — but
almost none of it is connected to the compile pipeline.
