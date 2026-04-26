# Async Lowering Design (M5 — async-hir → async-codegen → async-tests)

**Status**: DRAFT — pending user approval before worker dispatch.
**DECs**: 020 (stackless coroutines), 021 (postfix `await`), 024 (executor),
011 (effect annotations).
**Runtime**: `bootstrap/stage2/src/runtime/async/{task,await_state,executor,
taskgroup,bare_async}.vl` already implements all primitive types
(Task, PollResult, Waker, AwaitSite, StateMachine, BasicExecutor) — totalling
~4700 LOC. The compiler must lower `async fn` / `await` to consume these.

## 1. Surface Source Form

```vela
async fn fetch(url: string) string {
    const conn = open(url) await
    const body = read(conn) await
    return body
}

fn main() void {
    var ex = new_executor(...)
    const task_id = ex.spawn(fetch_frame(fetch("http://...")))
    ex.run_until_complete()
}
```

Markers:
- `async` is a contextual `effect` ident (parser already lands it in
  `FnDecl.effect = Some("async")`).
- `await` is `KwAwait`, postfix; parser already lands `Expr.Await(AwaitExpr)`.

## 2. Lowering Scheme (per async fn)

For each `async fn foo(args...) R`, the compiler synthesises:

### 2a. Frame struct
```vela
pub struct FooFrame {
    sm: StateMachine          // runtime/async::StateMachine (resume_point lives here)
    // captured args (those that survive across await points)
    arg_url: string
    // captured locals (those that survive across await points)
    loc_conn: u64             // erased to u64 at frame layer; type recovered at use site
    loc_body: u64
    // intermediate Pollables for each await site (one slot per await)
    await0_pollable: u64      // ptr to inner Future for `open(url) await`
    await1_pollable: u64      // ptr to inner Future for `read(conn) await`
    // final return value (when sm.current_phase == Completed)
    ret: u64
}
```

Capture analysis (HIR pass):
- A local is captured iff it is **defined before** any await point and
  **used after** any await point. Locals that don't span an await stay on
  the C stack inside `poll_foo`.
- Args are always captured (uniform; over-capture is acceptable for simplicity).

### 2b. Constructor
```vela
pub fn new_foo_frame(url: string) FooFrame {
    return FooFrame {
        sm: new_state_machine(),     // resume_point = 0, phase = Start
        arg_url: url,
        loc_conn: 0, loc_body: 0,
        await0_pollable: 0, await1_pollable: 0,
        ret: 0,
    }
}
```

The original surface call `foo("http://...")` desugars in HIR to
`new_foo_frame("http://...")`. The result IS the future — no separate
constructor visible to the user.

### 2c. Poll function
```vela
pub fn poll_foo(frame: &mut FooFrame, waker: &Waker) PollResult {
    // Dispatch on resume_point
    var rp = frame.sm.resume_point
    if rp == 0 { goto entry }
    if rp == 1 { goto resume_after_await0 }
    if rp == 2 { goto resume_after_await1 }
    return poll_result_pending()  // unreachable

entry:
    // ----- before first await -----
    // Lower `open(frame.arg_url)` -> sets frame.await0_pollable
    frame.await0_pollable = new_open_frame(frame.arg_url)
    state_machine_begin_await(&mut frame.sm, 1, frame.await0_pollable)

resume_after_await0:
    {
        const inner_res = poll_open(&mut (*frame.await0_pollable), waker)
        if poll_result_is_pending(&inner_res) {
            state_machine_suspend(&mut frame.sm)
            frame.sm.resume_point = 1
            return poll_result_pending()
        }
        const v = poll_result_value(&inner_res)
        state_machine_complete_await(&mut frame.sm, v)
        frame.loc_conn = v
    }

    // ----- between awaits -----
    frame.await1_pollable = new_read_frame(frame.loc_conn)
    state_machine_begin_await(&mut frame.sm, 2, frame.await1_pollable)

resume_after_await1:
    {
        const inner_res = poll_read(&mut (*frame.await1_pollable), waker)
        if poll_result_is_pending(&inner_res) {
            state_machine_suspend(&mut frame.sm)
            frame.sm.resume_point = 2
            return poll_result_pending()
        }
        const v = poll_result_value(&inner_res)
        state_machine_complete_await(&mut frame.sm, v)
        frame.loc_body = v
    }

    // ----- final return -----
    state_machine_finish(&mut frame.sm, frame.loc_body)
    frame.ret = frame.loc_body
    return poll_result_ready(frame.loc_body)
}
```

Notes:
- velac1 has no `goto`. The HIR uses a synthetic CFG with state-block IDs;
  codegen emits LLVM basic blocks and a single switch-on-state at function
  entry. **No explicit `goto` in source-level Vela** — the lowering happens
  at HIR/CFG level only.
- Return-by-value of pollables is replaced by frame-pointer storage (always
  heap-allocate inner futures via the runtime arena, store the `u64` ptr in
  the parent frame).

### 2d. Recursive frame nesting
Inner futures are themselves frames. The poll function for `foo` polls the
inner frames by direct (statically known) call to `poll_open` / `poll_read`.
**No indirect calls required for the common case** — the polled function
is statically known per await site.

The Waker's `wake_fn` slot is reserved for true cross-coroutine wake
(timer / IO completion); this stays as a u64 placeholder and is exercised
only by the executor (which does have indirect call support via runtime
trampolines, see `executor.vl`).

## 3. HIR Changes (async-hir task)

New HIR nodes / fields in `bootstrap/stage2/src/hir/`:

| Node | Purpose |
|------|---------|
| `HirAsyncFn { frame_struct_id, poll_fn_id, ctor_fn_id, await_count }` | Replaces `HirFn` for async fns |
| `HirAwaitPoint { site_index, inner_pollable_field, inner_poll_fn, resume_block_id }` | Marks each await in the lowered CFG |
| `HirSuspend { resume_point }` | Synthetic statement: set sm.resume_point = N; return Pending |
| `HirResume { resume_point }` | Synthetic block label that the entry-switch jumps to |
| `FrameLayout { fields: List<FrameField> }` | Result of capture analysis |

Lowering pass (`hir/lower_async.vl`, new file ~400 LOC):
1. Detect `FnDecl.effect == Some("async")`.
2. Run capture analysis: liveness across await points → frame field set.
3. Synthesize `FooFrame` struct decl + register in symbol table.
4. Synthesize `new_foo_frame` constructor decl.
5. Synthesize `poll_foo` fn decl with body containing:
   - Entry switch (block 0) on `frame.sm.resume_point`.
   - One block per "between-awaits region" + one resume block per await.
   - Final return-Ready block.
6. Each `Expr.Await(inner)` in the original body becomes a HirAwaitPoint
   node embedded in the CFG.
7. Replace caller-side `foo(args)` call with `new_foo_frame(args)`.

## 4. Codegen Changes (async-codegen task)

In `bootstrap/stage2/src/codegen/`:

| File | Change |
|------|--------|
| `decl_types.vl` | Emit LLVM struct for synthesised FooFrame (uses `codegen_target_ty_size`) |
| `decl.vl` | Emit ctor + poll fn declarations + bodies |
| `codegen_async.vl` (new ~300 LOC) | Specialised emission for HirAsyncFn / HirAwaitPoint / HirSuspend / HirResume |
| `expr_calls.vl` | When call target is async fn, route to `new_foo_frame` |

LLVM emission per await site:
```llvm
resume.after.0:
  %inner_res = call %struct.PollResult @poll_open(ptr %inner_frame_ptr, ptr %waker)
  %is_pending = call i1 @poll_result_is_pending(ptr %inner_res)
  br i1 %is_pending, label %suspend.0, label %ready.0

suspend.0:
  call void @state_machine_suspend(ptr %sm)
  store i64 1, ptr %sm.resume_point
  ret %struct.PollResult %pending_singleton

ready.0:
  %v = call i64 @poll_result_value(ptr %inner_res)
  call void @state_machine_complete_await(ptr %sm, i64 %v)
  store i64 %v, ptr %frame.loc_conn
  br label %between.0
```

Entry-switch:
```llvm
entry:
  %rp = load i64, ptr %frame.sm.resume_point
  switch i64 %rp, label %unreachable [
    i64 0, label %first.entry
    i64 1, label %resume.after.0
    i64 2, label %resume.after.1
  ]
```

## 5. Tests (async-tests task)

`bootstrap/tests/velac2/`:
- `t660_async_noop.vl` — `async fn f() void { return }` — no awaits, frame has only `sm`, completes immediately.
- `t661_async_one_await.vl` — single `await` of a mock-Ready inner future; verify `poll_foo` returns Ready on first poll.
- `t662_async_pending_then_ready.vl` — uses `MOCK_POLL_COUNTDOWN` so first poll returns Pending, second returns Ready; verify resume_point round-trip.
- `t663_async_two_awaits.vl` — two sequential awaits, verify state flow `0 → 1 → 2 → done`.
- `t664_async_local_capture.vl` — local defined before await is read after; verify frame field correctly preserves it across suspension.
- `t665_async_with_executor.vl` — wire to `BasicExecutor.run_until_complete`, verify end-to-end task drives to completion.

(Channels, taskgroup, select are separate M5 tasks per EXECUTION_PLAN — out of scope for this chain.)

## 6. Risks & Decisions

| Risk | Mitigation |
|------|-----------|
| Frame field count > velac2 struct cap (~67) | Cap async fn complexity at 8 awaits + 32 captured locals initially; document as TD; revisit when struct cap lifted |
| `__vela_volatile_store` re-entry per await | Use helper-fn pattern (P-LIVE-046) — one helper per suspend site |
| Cross-file async fn ABI (frame layout) | Phase 1 lands single-file only; cross-file via `.vlmeta` two-pass pipeline (P-LIVE-050 Phase 5; legacy `--struct-types`/`--enum-types` flags retired in 5d.5) |
| Indirect call for executor wake | Out of scope for this chain; executor uses runtime trampoline |
| Subset 1: no closures | All capture is named-frame field, no env closures needed |
| 800 LOC cap | Split lowering into `lower_async.vl` (capture+CFG) and `lower_async_emit.vl` (HIR node emission); split codegen into `codegen_async.vl` and `codegen_async_emit.vl` |

## 7. Three-Commit Roadmap

1. **`async-hir`** — capture analysis, HIR node defs, lower pass producing
   FooFrame+poll_foo HIR shape (NO codegen yet). Tests: snapshot HIR shape
   for tiny async fn. Commit gate: `bazel build //bootstrap/stage2:velac2`
   green; HIR snapshot test passes.

2. **`async-codegen`** — emit LLVM IR per the scheme in §4. Existing pass-
   through `Expr.Await => self.lower_expr(&inner)` in `lower_expr.vl` is
   replaced with HirAwaitPoint emission. Commit gate: t660–t664 pass under
   `vela_test`.

3. **`async-tests`** — wire t665 to executor; add channels/taskgroup smoke
   if scope permits (otherwise defer to m5-channel/m5-taskgroup tasks).

## 8. Out of Scope (this chain)

- Real preemption / multi-thread executor (DEC-024 future)
- Async traits / dyn Future
- Channels (m5-channel)
- TaskGroup spawn (m5-taskgroup)
- Select (m5-select)
- Cross-module async fn (depends on `.vlmeta` cross-module pipeline, P-LIVE-050 Phase 5)
- Cancellation propagation (cancel_requested wired but not consumed by lowering)
- Async drop / cleanup on suspension

---

## 9. Implementation Layer: AST-level synthesis (pivot 2026-04-21)

**Architectural finding** (async-codegen-impl worker, verified 2026-04-21):
stage2 codegen consumes AST (`List<Decl>`) directly — HIR is produced only
for analysis (`--dump-hir`, MIR) and is never plumbed into `codegen_decls`.
See `bootstrap/stage2/src/main.vl:395-432`.

The HIR scaffolding landed in commit `0b1e2ce` (async-hir) is therefore
correct-but-orphaned for emission purposes. Making codegen consume HIR
would require ~18-21 worker iterations (Phase A+B+C + codegen migration)
per `docs/stage2/HIR_COVERAGE_AUDIT.md`.

**Pivot**: async lowering synthesis is implemented **a second time at the
AST layer**, running as a pre-codegen pass on `List<Decl>` in
`compile_file`. This lets the existing AST codegen consume the synthesised
triple unchanged. The HIR scaffold stays for future consumption by MIR
passes, optimisers, and eventual HIR-driven codegen.

### AST-layer pass location
- File: `bootstrap/stage2/src/ast/async_synth.vl` (new, ≤500 LOC)
- Call site: `compile_file` after parse, before `codegen_decls` (around
  `main.vl:432`) — takes `&mut List<Decl>`, rewrites in place.
- Consumes: AST `FnDecl` with `effect == Some("async")`.
- Produces: three new AST `Decl`s per async fn (frame struct, ctor fn,
  poll fn), plus caller-side rewrites of `CallExpr` to known-async names.

### AST synthesis schema (mirrors §2 but in AST terms)
- `FooFrame` → `StructDecl { name, fields: [sm, arg_*, loc_*, awaitN_pollable, ret] }`
- `new_foo_frame` → `FnDecl { name, params=original args, body=StructLit(...) }`
- `poll_foo` → `FnDecl { name, params=[frame: &mut FooFrame, waker: &Waker], body=<segmented+rewritten> }`

Body segmentation (AST-level): same algorithm as §3 but operating on
`Block`/`Stmt`/`Expr` instead of their HIR counterparts. Each `Expr.Await`
becomes an inline suspend/resume dispatch using the runtime API
(`state_machine_begin_await`, `state_machine_suspend`,
`state_machine_complete_await`, `poll_result_pending`, `poll_result_ready`).
Entry switch is a series of `if rp == N { ... }` chained blocks at the
top of the poll fn body — since AST has no `switch` stmt and codegen's
`stmt_control.vl` already handles `if`/`else if` chains efficiently.

### Why not modify the original FnDecl in place?
Two-stage replacement is necessary:
- The original `async fn foo` AST node is REMOVED from the decls list.
- Three new AST decls are inserted in its place.
- Any `CallExpr` anywhere in the program with callee `"foo"` becomes
  `CallExpr{ "new_foo_frame", ... }`.

### HIR scaffold from async-hir remains
`lower_async.vl` continues to produce the HIR triple for `--dump-hir`,
MIR analysis, and future codegen migration. Both paths coexist; they
don't interact at runtime.

### Test strategy
- t659 / t659b (HIR-dump) still pass — HIR synthesis unchanged.
- t660-t664 exercise real AST-synthesis runtime behaviour per §5.

### Deferred work
- Switching codegen to HIR (`async-codegen-arch-2/-3`) per
  `docs/stage2/HIR_COVERAGE_AUDIT.md` is a ~18-21 iteration quarterly
  initiative, blocked on unrelated M5+M6 priorities.
