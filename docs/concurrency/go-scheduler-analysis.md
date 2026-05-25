# Go Runtime Scheduler Analysis — Lessons for Vela's Async Model

**Source:** `3py/go/src/runtime/` (Go tip, 2025)
**Purpose:** Extract implementation patterns for Vela's M5 (Async/Concurrency) milestone
**Related DECs:** DEC-020 (Stackless Coroutines), DEC-022 (taskgroup), DEC-023 (Channels),
DEC-024 (Pluggable Executor), DEC-118 (Threading)

---

## 1. Go's GMP Model — Architecture Overview

Go's scheduler uses three core abstractions (`proc.go:25-35`):

| Entity | Role | Vela Equivalent |
|--------|------|-----------------|
| **G** (goroutine) | Unit of work; has own stack (2KB initial, growable) | `Task<T>` — but stackless (state machine) |
| **M** (machine) | OS thread; executes goroutines; can block in syscalls | Worker thread (in `native.multi_thread` executor) |
| **P** (processor) | Logical CPU; owns local run queue + allocator cache | `Processor` — the key abstraction to adopt |

**Key insight: P decouples parallelism from thread management.**
- Exactly `GOMAXPROCS` P's exist (default = CPU cores)
- M's can be more than P's (blocked in syscalls)
- A P holds the "right to run Go code" — not an OS thread itself

### Why P Matters for Vela

Even with stackless coroutines, Vela's `native.multi_thread` executor needs per-core
scheduling state. The P concept gives us:
- Cache-local task queues (avoid false sharing)
- Per-core arena caches (fast allocation without contention)
- Per-core timer heaps (avoid global lock on timer operations)
- Bounded parallelism without tracking OS threads directly

---

## 2. Data Structures

### 2.1 The `g` Struct (runtime2.go:471-596)

Essential fields for scheduling:
```
g {
    stack       stack          // [lo, hi) — Vela doesn't need this (stackless)
    sched       gobuf          // saved SP, PC, BP — Vela stores state machine enum
    atomicstatus uint32        // state machine: idle/runnable/running/waiting/dead
    schedlink   guintptr       // intrusive linked list for run queues
    waitreason  waitReason     // why blocked (channel, IO, sleep, etc.)
    preempt     bool           // preemption requested
    stackguard0 uintptr        // overloaded for preemption signal
}
```

**Vela mapping:** Our `Task<T>` needs:
- `state: TaskState` (enum: Idle, Ready, Running, Waiting, Done, Cancelled)
- `state_machine: *mut FnState` (the compiler-generated state machine)
- `wait_reason: WaitReason` (for diagnostics/profiling)
- `next: *Task` (intrusive list link for queues)
- `waker: Waker` (how to resume this task)
- `cancel_flag: AtomicBool` (cooperative cancellation)
- `group: *TaskGroup` (back-pointer to owning taskgroup)

### 2.2 The `p` Struct (runtime2.go:774-930)

Essential fields:
```
p {
    id          int32
    status      uint32         // idle/running/gcstop/dead
    m           muintptr       // back-link to running thread (nil if idle)
    mcache      *mcache        // memory allocator cache
    
    // Local run queue — LOCK-FREE ring buffer
    runqhead    uint32
    runqtail    uint32
    runq        [256]guintptr  // fixed-size circular buffer
    runnext     guintptr       // priority slot: next G to run
    
    // Per-P resources
    timers      timers         // timer heap
    gFree       gList          // recycled goroutine pool
    sudogcache  []*sudog       // channel wait node cache
}
```

**Critical design: the 256-slot ring buffer.**
- Lock-free between owner (push/pop tail) and stealers (pop head)
- `runqhead` uses load-acquire, `runqtail` uses store-release
- When full → spill half to global queue (`runqputslow`)
- `runnext` is a priority shortcut for just-readied goroutines (reduces latency for communicate-and-wait patterns)

**Vela mapping:** Our `Processor` needs:
```vela
struct Processor {
    id: u32
    status: ProcessorStatus
    thread: *Thread                    // back-link
    
    // Task queue (lock-free ring buffer)
    queue_head: AtomicU32              // consumer side (stealers)
    queue_tail: u32                    // producer side (owner only)
    queue: [QUEUE_SIZE]*Task           // ring buffer (256 or 128 slots)
    next_task: AtomicPtr<Task>         // priority shortcut
    
    // Per-processor resources
    arena_cache: ArenaCache            // fast arena allocation
    timer_heap: TimerHeap              // per-P timers
    task_pool: TaskPool                // recycled task objects
    rng: Rng                           // per-P random for work stealing
}
```

### 2.3 The `schedt` Struct (Global Scheduler State)

```
schedt {
    lock        mutex
    
    // Idle resource pools
    midle       listHeadManual    // idle threads
    pidle       puintptr          // idle processors
    npidle      atomic.Int32
    nmspinning  atomic.Int32      // threads actively looking for work
    
    // Global run queue (overflow + fairness)
    runq        gQueue            // linked list with size counter
    
    // Coordination
    gcwaiting   atomic.Bool
    lastpoll    atomic.Int64      // for network poll throttling
}
```

---

## 3. Scheduling Algorithm — `findRunnable()` (proc.go:3397-3806)

The core scheduling loop, executed when a P needs new work:

```
1. Check GC stop-the-world request → park if needed
2. Check per-P timers → fire expired timers
3. Check trace reader → schedule if pending
4. Check GC mark workers → schedule if needed
5. [Fairness] Every 61st tick: try global queue first
6. LOCAL: try local run queue (runqget)
7. GLOBAL: try global run queue (grab half, bounded)
8. NET POLL: non-blocking poll for ready I/O
9. STEAL: try to steal from other P's (4 attempts, random order)
   - Also steal timers on last attempt
10. GC: idle-time mark work if available
11. PARK: release P, become idle, block on netpoll or note
```

### Key Implementation Details

**Fairness:** `pp.schedtick%61 == 0` check ensures global queue isn't starved
by local work. The prime number 61 prevents phase-locking with other patterns.

**Work stealing (stealWork, proc.go:3836-3903):**
```go
const stealTries = 4
for i := 0; i < stealTries; i++ {
    for enum := stealOrder.start(cheaprand()); !enum.done(); enum.next() {
        p2 := allp[enum.position()]
        // On last try: also steal timers
        // Skip idle P's (no work to steal)
        gp := runqsteal(pp, p2, stealTimersOrRunNextG)
    }
}
```

- Random starting position prevents convoy effects
- 4 tries with random permutation across all P's
- Timer stealing only on last attempt (expensive)
- `runqsteal` grabs half of victim's queue (amortizes steal overhead)

**Spinning thread management:**
- At most `GOMAXPROCS/2` spinning threads
- Spinning = actively looking for work (not parked)
- When last spinner finds work → must unpark another spinner
- Memory barriers between work submission and spinner check
- See "Delicate dance" comment (proc.go:3630-3662)

**Additional fairness concerns for Vela:**
- `runnext` can starve the main queue: bound how many times a single task gets priority
- For `select`: randomize case ordering to prevent first-case bias (Go does this)
- TaskGroup cancellation: siblings should get equitable CPU time before cancel check
- Loop-based inline poll: cap at N iterations (e.g., 3) to prevent call-chain growth

---

## 3.1 Syscall/Blocking Handling — P Handoff

**Go's mechanism** (critical for FFI-heavy workloads):
- `entersyscall()`: goroutine marks itself Gsyscall, releases P
- If syscall takes >10ms: sysmon "retakes" the P and assigns it to an idle M
- `exitsyscall()`: goroutine wakes, tries to reacquire its old P → if taken, goes to global queue
- Separate M pool for blocking (M count can exceed GOMAXPROCS)

**For Vela:**
- `spawn_blocking(fn)`: runs closure on a separate thread pool (like `tokio::spawn_blocking`)
- When entering FFI with `@blocking` annotation: release Processor, hand to idle worker
- Processor handoff: current task yields, P is assigned to another ready worker thread
- On return from blocking: task is re-enqueued (may get different Processor)
- Monitor thread detects slow syscalls and force-retakes P after timeout (like sysmon retake)

```vela
// Blocking FFI gets explicit annotation (DEC-011 effect)
@blocking
fn read_file(path: &str) Result<&[u8], IOError> {
    // Compiler inserts: release_processor() before FFI call
    // Compiler inserts: reacquire_or_enqueue() after return
    ffi.posix_read(fd, buf, len)
}
```

---

## 4. Preemption — Two Mechanisms

### 4.1 Cooperative (Synchronous) Preemption

Every function call checks stack bounds:
```
if SP < g.stackguard0 → call morestack
```

To preempt: set `g.stackguard0 = stackPreempt` (a sentinel value).
Next function call detects this and yields to scheduler.

**For Vela:** Every `await` point is a natural yield point. No additional
preemption mechanism needed for cooperative async code. But for CPU-bound
tasks that don't await, we need either:
- Compiler-inserted yield points (like Go's function prologues)
- Signal-based preemption (like Go's async preemption)
- Voluntary yield at loop back-edges (lightweight check)

### 4.2 Asynchronous (Signal-Based) Preemption (preempt.go)

For goroutines that don't call functions (tight loops):
1. `sysmon` detects goroutine running >10ms
2. Sends signal (SIGURG on Unix) to the M
3. Signal handler checks if at safe point
4. If safe: adjusts PC to call `asyncPreempt` (saves all registers)
5. `asyncPreempt` enters scheduler

**For Vela (native executor):** Adopt cautiously:
- Cooperative yield at `await` points is the primary mechanism (free, always safe)
- Loop back-edge yield budget check for CPU-bound tasks (compiler-inserted counter)
- Signal preemption (SIGURG) as optional last resort for `threadgroup` CPU-bound work
- **Caution:** Signal preemption is complex with LLVM safe points, FFI boundaries,
  bare-metal/WASM incompatibility. Defer to Phase 6 or later.
- For embedded: cooperative only (no signals)
- For WASM: cooperative only (no signals)

### 4.3 sysmon — Background Monitor (proc.go:6530-6661)

Runs on dedicated M (no P required):
```
sleep: 20μs initially, doubles up to 10ms when idle
Every iteration:
  1. Network poll (if not polled in >10ms)
  2. retake: preempt goroutines running >10ms
  3. retake: steal P's from syscall-blocked M's
  4. Force GC if needed
  5. Update GOMAXPROCS if changed
```

**For Vela:** A monitor thread is valuable for:
- Timer deadline enforcement
- Detecting deadlocked taskgroups
- Preempting runaway tasks
- I/O readiness polling (when all executors are busy)
- Statistics collection for profiling

---

## 5. Go's `coro.go` — Ultra-Lightweight Coroutine Switching

Added in Go 1.23, `coro.go` provides **direct coroutine transfer** that
bypasses the full scheduler. This is the most relevant pattern for Vela.

### The Fast Path (coroswitch_m, coro.go:109-260)

```
coroswitch(c):
  1. CAS current G: _Grunning → _Gwaiting (1 atomic op)
  2. CAS c.gp: swap self with blocked G (1 atomic op)
  3. CAS next G: _Gwaiting → _Grunning (1 atomic op)
  4. gogo(&gnext.sched)  // direct context switch, no scheduler
```

**Conceptually: ~3 atomic operations in the fast path** (actual implementation has
additional invariant checks and edge cases for GC, preemption, and tracing).

No lock, no scheduler lock, no global state touched in the happy path.
The goroutines trade places — one sleeps, the other wakes.

### Why This Matters for Vela

Vela's `taskgroup` with `select` / `from` patterns often involve two tasks
ping-ponging: producer sends to channel → consumer wakes, processes, replies.

For this pattern, Go's coro insight applies directly:
- **Don't go through the full scheduler for known-pair transfers**
- When a channel send wakes exactly one known receiver, do a direct switch
- When `taskgroup.race()` completes, the winner directly resumes the waiter

### Vela's Coroutine Switch (Proposed)

Since Vela uses stackless coroutines (state machines), "switching" is simpler:
- No register save/restore needed (state is in the struct)
- No stack pointer manipulation
- Just: update task status + resume the state machine on current thread

```
fast_switch(from: &mut Task, to: &mut Task):
  from.status = Waiting          // no CAS needed if single-threaded executor
  to.status = Running
  // For multi-threaded: CAS on status, then run to's state machine
  resume(to.state_machine)       // tail-call into state machine's next state
```

This is even cheaper than Go's 3-CAS path because:
1. No stack pointer swap (stackless = no stack)
2. No gobuf save/restore
3. State lives in executor-owned struct (arena, static, or pool), not thread stack

**Caveat:** Direct switch must be bounded. Inline-resuming another task can cause
deep call chains and unfairness. Use a bounded "inline poll budget" (e.g., 3 direct
switches) then enqueue to local queue as a fallback.

---

## 6. Channel Implementation Insights (chan.go)

### Structure
```go
hchan {
    qcount   uint           // elements in buffer
    dataqsiz uint           // buffer capacity
    buf      unsafe.Pointer // ring buffer
    elemsize uint16
    sendx    uint           // send index
    recvx    uint           // receive index
    recvq    waitq          // blocked receivers (linked list of sudog)
    sendq    waitq          // blocked senders
    lock     mutex
}
```

### Key Patterns for Vela

**Direct send optimization:** When a receiver is already waiting, Go copies
the value directly to the receiver's stack — bypasses the buffer entirely.
This is a ~2× speedup for rendezvous channels.

**sudog (wait node):** Each blocked goroutine gets a `sudog` that sits in
the channel's wait queue. Contains the data element pointer + goroutine back-pointer.
- sudogs are pooled per-P (amortized allocation)
- A goroutine can be on multiple wait queues simultaneously (select)

**For Vela channels (DEC-023):**
- Arena-allocate the ring buffer (matches our design)
- Pool wait nodes per-Processor (avoid per-channel allocation)
- Implement direct send/recv for rendezvous channels
- For bounded channels: wake sender when consumer creates space (standard ring buffer)

### Select Implementation (select.go)

Go's select:
1. Lock all channels (sorted by address to avoid deadlock)
2. Check each case for immediate completion
3. If none ready: enqueue current goroutine on ALL channels' wait queues
4. Park (gopark)
5. When woken: dequeue from all other channels, process winner

**For Vela's `select` statement:**
- Same lock-ordering strategy (address-sorted)
- Compiler generates the multi-channel wait
- `timeout` case uses per-P timer (no channel needed)
- Stackless: save "which arm" in state machine state
- Randomize case evaluation order for fairness (like Go)

---

## 6.1 Waker Contract (New for Vela)

Go doesn't have an explicit Waker — goroutines are woken via `goready()`. Vela needs
a formal `Waker` trait contract since tasks can be woken from arbitrary contexts.

### Required Properties

| Property | Rule |
|----------|------|
| **Idempotent** | Multiple `wake()` calls are safe; only first enqueues |
| **Thread-safe** | May be called from any thread, ISR, or signal handler |
| **Wake-after-complete** | Calling `wake()` on a completed task is a no-op (not UB) |
| **No inline poll** | `wake()` MUST NOT poll the task inline (prevents reentrancy) |
| **Memory ordering** | `wake()` uses Release store; executor uses Acquire load before polling |

### Design

```vela
trait Waker {
    /// Enqueue the associated task for polling. Idempotent and thread-safe.
    fn wake(self: &Waker)
    
    /// Clone this waker (for multi-wait scenarios like select).
    fn clone(self: &Waker) Waker
}

// Concrete implementation stores a reference to the task + processor
struct TaskWaker {
    task: *Task
    processor_id: u32  // hint: which P's queue to push to
}
```

### Cross-Thread Wake Protocol

```
Waker.wake() {
    old = task.status.compare_exchange(Waiting, Ready, Release, Relaxed)
    if old != Waiting: return  // idempotent: already ready/running/done
    
    // Enqueue to target processor's queue (or global if cross-processor)
    if current_processor_id == self.processor_id {
        local_push(task)
    } else {
        global_push(task)
        maybe_unpark_spinner()  // ensure someone will poll it
    }
}
```

---

## 6.2 Cancellation Safety

Go uses context cancellation (passed via `Context` argument). Vela needs stronger
guarantees since we have arena lifetimes and deterministic cleanup.

### Rules

1. **Cancellation is cooperative** — checked at `await` points only
2. **`defer` blocks always run** — even when task is cancelled
3. **Arena lifetime is preserved** — task's arena freed AFTER all defer blocks complete
4. **Channel wait nodes are dequeued** — on cancel, remove from all wait queues
5. **TaskGroup propagation** — cancelling a group cancels all children depth-first

### Cancellation Flow

```
TaskGroup.cancel():
  for child in children (depth-first):
    child.cancel_flag.store(true, Release)
    if child.status == Waiting:
      child.wake()  // wake so it can observe cancellation

Task.poll() (generated by compiler):
  if cancel_flag.load(Acquire):
    run_defers()           // always
    dequeue_from_waits()   // channel/select cleanup
    return Poll.Ready(Err(Cancelled))
```

### Arena Safety

```vela
taskgroup(arena: &Arena) {
    // All tasks in this group can allocate from `arena`
    spawn read_file(arena, path1)
    spawn read_file(arena, path2)
}
// Arena freed HERE — after all tasks complete/cancel AND all defers run
```

---

## 6.3 I/O Poller Abstraction

Go's `netpoll` is tightly integrated with the scheduler. Vela needs a clean
`Poller` trait that platform backends implement.

### Trait Design

```vela
trait Poller {
    /// Register a file descriptor for readiness events
    fn register(self: &mut Poller, fd: i32, interest: Interest, waker: Waker) Result<Token, IOError>
    
    /// Deregister (cleanup on close/cancel)
    fn deregister(self: &mut Poller, token: Token) Result<(), IOError>
    
    /// Poll for ready events, timeout in nanoseconds (0 = non-blocking, -1 = block)
    fn poll(self: &mut Poller, events: &mut [Event], timeout_ns: i64) Result<usize, IOError>
}

enum Interest {
    Read,
    Write,
    ReadWrite,
}
```

### Platform Backends

| Platform | Backend | Notes |
|----------|---------|-------|
| Linux | `epoll` | Default; edge-triggered (EPOLLET) |
| Linux (high-perf) | `io_uring` | Optional; submission queue batching |
| macOS/BSD | `kqueue` | Edge-triggered (EV_CLEAR) |
| WASM/browser | JS event callback | setTimeout/fetch/WebSocket via extern |
| WASI | `poll_oneoff` | Component model evolution |
| Bare-metal | Interrupt flag register | No poller trait — direct ISR → ready bit |

### Integration with Executor

```
executor_poll_cycle():
  // ... run ready tasks ...
  if no_ready_tasks:
    // Calculate deadline from nearest timer
    timeout = timer_heap.peek_deadline() - now()
    n = poller.poll(&events, timeout)
    for event in events[0..n]:
      event.waker.wake()  // enqueue I/O-ready tasks
```

---

## 7. Mapping to Vela's Target Profiles

### native.multi_thread (DEC-024 default)

Adopt Go's full model, adapted for stackless:

| Go Concept | Vela Adaptation |
|------------|-----------------|
| G (goroutine) | Task<T> — executor-owned state machine (arena/static/pool) |
| M (thread) | Worker thread (OS thread) |
| P (processor) | Processor — per-core state + task queue |
| Global runq | Global task queue (overflow + fairness) |
| Work stealing | Same algorithm (4 tries, random, steal half) |
| sysmon | Monitor thread (preemption, timers, polling) |
| `runnext` slot | `next_task` — priority shortcut for just-readied tasks |
| `coro.go` fast path | Direct switch for channel-paired tasks |
| Spinning threads | Same strategy (max N/2 spinning) |
| Timer heap (per-P) | Per-Processor timer heap |
| netpoll (epoll/kqueue) | I/O readiness integrated with executor |

### native.single_thread (light workloads)

Simpler variant:
- 1 Processor, 1 Worker thread
- No work stealing (only 1 queue)
- No spinning (nothing to steal from)
- No sysmon (timer checked at each iteration)
- Event loop: epoll/kqueue drives wakers
- Direct switch is the primary scheduling mechanism

### bare_metal.interrupt (MCU)

Minimal footprint:
- No Processor abstraction (single-threaded, interrupt-driven)
- Static task array (no dynamic allocation)
- Ready bitmap (one bit per task)
- Interrupt sets ready bit → main loop polls
- No work stealing, no threads, no monitor
- Timer: hardware timer interrupt
- Deterministic: tasks run in priority order from ready bitmap

### bare_metal.poll_loop (ultra-constrained)

Simplest possible:
- Single polling loop checks each task
- Round-robin or priority-based
- No interrupts needed (polled I/O)
- State machines live in `.bss` (static allocation)
- Zero heap/arena usage possible

### wasm.event_loop

Browser/WASM adaptation:
- Single thread (WASM limitation without SharedArrayBuffer)
- Integrate with JS event loop (requestAnimationFrame, setTimeout)
- `await` suspends via state machine return → JS glue resumes via callback
- **ABI note:** Plain WASM cannot "suspend into JS" magically. Requires one of:
  - State-machine callbacks (Vela's default: `poll()` returns `Pending`, JS calls back)
  - WASI async (component model, still evolving)
  - Asyncify (stack transform — incompatible with Vela's stackless model)
- Channel: in-memory ring buffer (same as native single-threaded)
- No preemption (cooperative only)
- Timer: JS `setTimeout` drives waker callbacks

---

## 8. Implementation Plan for Vela (Revised)

**Key insight from review:** Codegen must come first — runtime features depend on
`async fn`, `await`, and state machine transformation being available in the compiler.

### Phase 1: Async ABI + Compiler MVP (M5-A)

```
src/codegen/
├── async_transform.vl  — async fn → state machine transformation
├── await_lower.vl      — await suspension point codegen
└── poll_type.vl        — Poll<T> enum layout and codegen
```

**Deliverables:**
- Define `Poll<T>` enum (Ready(T) / Pending) in type system
- `async fn` → state machine struct codegen (DEC-020)
- `await` suspension/resumption point codegen
- State machine layout: enum discriminant + per-state fields
- Basic `Task<T>` ABI: function pointer to `poll()` + opaque state
- Tests: simple async fn compiles, state machine has correct states

### Phase 2: Single-Thread Executor + Timers (M5-B)

```
src/stdlib/async/
├── task.vl          — Task<T> struct, Poll<T>, state machine interface
├── waker.vl         — Waker trait (idempotent, thread-safe contract)
├── executor.vl      — Executor trait (DEC-024)
├── single.vl        — Single-threaded executor (event loop)
├── timer.vl         — Timer wheel/heap integration
└── blocking.vl      — spawn_blocking() for FFI/syscall offload
```

**Deliverables:**
- `Task<T>` — executor-owned state machine wrapper (arena, static, or pool allocated)
- `Waker` — trait with formal contract (§6.1)
- `Executor` — trait per DEC-024
- `SingleThreadExecutor` — event loop + timer + cancellation flag
- `spawn_blocking()` — offload blocking work to thread pool
- Tests: task lifecycle, timer accuracy, cancellation, spawn_blocking

### Phase 3: Structured Concurrency (M5-C)

```
src/stdlib/async/
├── taskgroup.vl     — taskgroup block semantics (DEC-022)
├── cancel.vl        — Cooperative cancellation (§6.2 rules)
├── race.vl          — taskgroup.race() first-wins
└── scope.vl         — Scope lifetime + arena integration
```

**Deliverables:**
- `taskgroup` runtime support (DEC-022)
- Cancellation propagation (cooperative at await points)
- `race()` — first completion cancels siblings
- Arena integration — group-scoped arena freed after all defers run
- Tests: error propagation, cancellation, race patterns, arena safety

### Phase 4: Channels & Select (M5-D)

```
src/stdlib/async/
├── channel.vl       — Bounded/rendezvous channels (DEC-023)
├── channel_wait.vl  — Wait node pooling, select support
├── select.vl        — select statement runtime
└── direct_send.vl   — Direct send + bounded inline poll
```

**Deliverables:**
- `Channel<T>` — ring buffer with wait queues
- `select` statement runtime (randomized case order for fairness)
- Direct send/recv optimization (with bounded inline poll, max 3 switches)
- Wait node pooling (per-Processor, dequeued on cancellation)
- Close semantics: closed channel returns `Err(Closed)` to senders
- Tests: bounded/unbounded, select fairness, timeout, close, cancel cleanup

### Phase 5: Native I/O Backend (M5-E)

```
src/stdlib/async/platform/
├── poller.vl        — Poller trait (§6.3)
├── io_epoll.vl      — Linux epoll (edge-triggered)
├── io_kqueue.vl     — macOS/BSD kqueue (EV_CLEAR)
├── io_uring.vl      — Linux io_uring (optional, high-perf)
└── readiness.vl     — ReadinessFuture integration with executor
```

**Deliverables:**
- `Poller` trait with platform backends
- Readiness futures (await on fd becoming readable/writable)
- Timer integration: poller timeout = nearest timer deadline
- Integration with executor idle path (poll when no tasks ready)
- Tests: TCP echo async, timer + I/O combo, concurrent connections

### Phase 6: Multi-Threaded Executor (M5-F)

```
src/stdlib/async/
├── multi.vl         — Multi-threaded work-stealing executor
├── queue.vl         — Lock-free ring buffer (256-slot)
├── steal.vl         — Work stealing algorithm
├── monitor.vl       — Monitor thread (timers, deadlock detection)
├── parking.vl       — Thread park/unpark (futex/pthread_cond)
└── processor.vl     — Per-core Processor state
```

**Deliverables:**
- `MultiThreadExecutor` — full work-stealing scheduler
- Lock-free task queue (Go's ring buffer design)
- Work stealing (random permutation, 4 tries, steal half)
- Monitor thread (timer enforcement, deadlock detection, I/O poll)
- Spinning thread management (max N/2)
- P-handoff for `@blocking` FFI calls
- Tests: work distribution, stealing correctness, fairness, blocking handoff

### Phase 7: Embedded/WASM Backends (M5-G)

```
src/stdlib/async/platform/
├── bare_metal.vl    — Interrupt-driven executor (static tasks)
├── bare_poll.vl     — Poll-loop executor (no interrupts)
└── wasm.vl          — JS event loop bridge (callback-based)
```

**Deliverables:**
- Bare-metal executor: static task array + ready bitmap + WFI
- ISR-safe wakers (atomic bit-set from interrupt context)
- WASM executor: `poll()` returns Pending → JS callback resumes
- No-CAS fallback for targets without atomics (interrupt-disable critical section)
- Tests: simulated interrupt, WASM host mock

### Phase Order Rationale

```
Phase 1 (ABI/Codegen) ─────► Phase 2 (Single Executor) ─────► Phase 3 (TaskGroup)
                                       │                              │
                                       ▼                              ▼
                              Phase 5 (I/O Backend)         Phase 4 (Channels)
                                       │                              │
                                       └──────────┬───────────────────┘
                                                  ▼
                                       Phase 6 (Multi-Thread)
                                                  │
                                                  ▼
                                       Phase 7 (Embedded/WASM)
```

- Codegen MUST come first (everything else uses `async fn`/`await`)
- Single-thread executor enables testing all subsequent features
- Structured concurrency before channels (taskgroup is simpler, channels need cancel cleanup)
- I/O can be developed in parallel with channels
- Multi-thread executor comes late (needs all other features stable first)
- Embedded/WASM are separate profiles with minimal dependencies

---

## 9. Key Design Decisions (Learnings from Go)

### Adopt

| Pattern | Rationale |
|---------|-----------|
| Per-core Processor with local queue | Eliminates contention; cache-friendly |
| 256-slot lock-free ring buffer | Bounded, simple, proven in Go for 15 years |
| `runnext` priority slot | Reduces latency for communicate-and-wait pairs |
| Work stealing (4 tries, random, half) | Good balance of fairness and locality |
| Spinning thread cap (N/2) | Prevents CPU waste when work is scarce |
| sysmon monitor thread | Essential for preemption and timer accuracy |
| Global queue fairness (every Nth tick) | Prevents starvation |
| coro.go direct switch | Critical optimization for channel-paired tasks |
| Timer heap per-Processor | Avoids global timer lock contention |
| sudog pooling (wait node cache per-P) | Reduces allocation in channel-heavy code |

### Reject

| Pattern | Rationale |
|---------|-----------|
| Growable stacks | Vela uses stackless — no stacks to grow |
| G recycling pool | Task<T> has different sizes per state machine |
| Stack copying | Not applicable (stackless) |
| Thread parking via notes | Use futex/pthread_cond directly |
| `gobuf` save/restore | Stackless = state is in struct, not registers |
| `mcall`/`systemstack` switching | No goroutine↔system stack switch needed (note: worker OS threads still have OS stacks; FFI/blocking uses real stacks) |

### Adapt

| Go Pattern | Vela Adaptation |
|------------|-----------------|
| `g.atomicstatus` (state machine) | `Task.status: AtomicU8` (fewer states needed) |
| `gopark` / `goready` | `task_park` / `task_wake` (set waiting/ready + enqueue) |
| `newproc1` (goroutine creation) | `task_spawn` (allocate state machine in arena) |
| `schedule()` loop | `executor_poll()` (same algorithm, stackless dispatch) |
| `gogo(&gp.sched)` (context switch) | `resume(task.state_machine)` (call into state machine) |
| netpoll integration | `io_poll` integrated with executor's idle path |
| Preemption signal | Cooperative (yield budget) first; SIGURG only as optional last resort for threadgroup CPU-bound work |

---

## 10. Embedded Target Considerations

### Memory Budget

| Target | G overhead (Go) | Task overhead (Vela) |
|--------|-----------------|----------------------|
| Native (64-bit) | ~2KB initial stack + 440B g struct | ~64-256B state machine + 48B Task header |
| MCU (32-bit) | N/A (Go doesn't target MCUs) | ~32-128B state machine + 24B Task header |
| WASM | ~1KB | ~64B (same as native, smaller pointers) |

Vela's stackless approach is **10-30× more memory-efficient** per concurrent task.

**Realistic capacity estimate:** On a 64KB-RAM MCU with 32KB available for tasks:
- At ~56B per task (minimum: 24B header + 32B state machine): ~570 tasks max
- At ~128B per task (typical with buffers/channels): ~250 tasks max
- Real apps also need channel buffers, wait nodes, and application data
- **Practical target: 16-64 concurrent tasks on 64KB MCU** (generous for embedded)
- For >100 tasks: target 256KB+ RAM MCUs

### Static Allocation on Bare-Metal

```vela
// All tasks allocated at compile time — zero runtime allocation
static TASKS: [Task<SensorState>; 4] = [
    Task.static_new(read_temperature),
    Task.static_new(read_pressure),
    Task.static_new(send_telemetry),
    Task.static_new(watchdog_pet),
]

@executor(bare_metal.poll_loop)
fn main() {
    var ready_bits: u8 = 0x0F  // all 4 tasks initially ready
    loop {
        // Priority-based polling
        for i in 0..4 {
            if ready_bits & (1 << i) != 0 {
                ready_bits &= !(1 << i)
                const result = TASKS[i].poll()
                match result {
                    Poll.Ready(()) => {}      // task completed
                    Poll.Pending => {}         // awaiting interrupt
                }
            }
        }
        wfi()  // Wait For Interrupt — sleep until hardware event
    }
}
```

### Interrupt-Driven Wakers (ARM Cortex-M)

```vela
// Hardware interrupt wakes specific tasks
@interrupt(UART0_RX)
fn uart0_handler() {
    // Set ready bit atomically (can be called from ISR)
    READY_BITS.fetch_or(TASK_UART_BIT, Ordering.Release)
}

@interrupt(TIM2)
fn timer_handler() {
    READY_BITS.fetch_or(TASK_TIMER_BIT, Ordering.Release)
}
```

---

## 11. Performance Expectations

Based on Go's measured performance and our architectural differences:

| Operation | Go | Vela (projected) | Why |
|-----------|-----|-------------------|-----|
| Task spawn | ~300ns (goroutine) | ~50-100ns | No stack alloc, just state machine init |
| Context switch (full scheduler) | ~200ns | ~80-150ns | No register save/restore, simpler state |
| Direct switch (coro-style) | ~50ns (3 CAS) | ~20-40ns | No stack swap, just status + call |
| Channel send (buffered) | ~100ns | ~80ns | Similar ring buffer, less bookkeeping |
| Channel send (rendezvous) | ~200ns | ~60-100ns | Direct transfer + direct switch |
| Work steal | ~500ns | ~400ns | Same algorithm, slightly smaller structs |

---

## 12. References

- `3py/go/src/runtime/proc.go` — Main scheduler (7800+ lines)
- `3py/go/src/runtime/runtime2.go` — Core structs (g, m, p, schedt)
- `3py/go/src/runtime/coro.go` — Coroutine fast-switch (261 lines)
- `3py/go/src/runtime/chan.go` — Channel implementation
- `3py/go/src/runtime/select.go` — Select statement
- `3py/go/src/runtime/preempt.go` — Preemption mechanisms
- `3py/go/src/runtime/stack.go` — Stack management (not needed for Vela)
- `3py/go/src/runtime/HACKING.md` — Runtime development guide
- Go scheduler design doc: https://golang.org/s/go11sched
- DEC-020–024: `docs/DEC/03.md` — Vela's async design
- DEC-118: `docs/DEC/29.md` — Vela's threading model
