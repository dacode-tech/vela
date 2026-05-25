; call_shims.ll - Indirect function call dispatch for Vela async runtime
;
; Vela stores function pointers as i64 values (velac2 i64 ABI). These shims
; convert i64 back to function pointers and invoke them with the appropriate
; calling convention. This enables real indirect function call dispatch for
; the async poll/wake mechanism without requiring velac2 to emit indirect
; calls from Vela source.
;
; Used by: waker_v2.vl (poll dispatch, wake dispatch)
; See also: atomic_shims.ll (same directory, same ABI pattern)

; ===========================================================================
; Poll dispatch: fn(task_data: i64, waker_ptr: i64) -> i64
; ===========================================================================
; Calls a task's poll function. The poll function receives the task's opaque
; data pointer and a pointer to the Waker struct (both as i64). Returns the
; PollResult encoded as i64 (enum tag in low bits, payload in high bits,
; depending on velac2's enum layout).
define i64 @__vela_call_poll_fn(i64 %fn_ptr, i64 %task_data, i64 %waker_ptr) {
entry:
  %fptr = inttoptr i64 %fn_ptr to ptr
  %result = call i64 %fptr(i64 %task_data, i64 %waker_ptr)
  ret i64 %result
}

; ===========================================================================
; Wake dispatch: fn(executor_ptr: i64, task_id: i64) -> void
; ===========================================================================
; Calls a waker's wake function. The wake function signals the executor that
; the specified task should be re-enqueued for polling.
define void @__vela_call_wake_fn(i64 %fn_ptr, i64 %executor_ptr, i64 %task_id) {
entry:
  %fptr = inttoptr i64 %fn_ptr to ptr
  call void %fptr(i64 %executor_ptr, i64 %task_id)
  ret void
}

; ===========================================================================
; Generic 1-arg call: fn(arg: i64) -> i64
; ===========================================================================
; General-purpose indirect call with one i64 argument returning i64.
; Useful for callbacks, continuations, or single-argument closures.
define i64 @__vela_call_fn1(i64 %fn_ptr, i64 %arg) {
entry:
  %fptr = inttoptr i64 %fn_ptr to ptr
  %result = call i64 %fptr(i64 %arg)
  ret i64 %result
}

; ===========================================================================
; Generic 0-arg call: fn() -> i64
; ===========================================================================
; General-purpose indirect call with no arguments returning i64.
; Useful for thunks, lazy initializers, or zero-arg callbacks.
define i64 @__vela_call_fn0(i64 %fn_ptr) {
entry:
  %fptr = inttoptr i64 %fn_ptr to ptr
  %result = call i64 %fptr()
  ret i64 %result
}

; ===========================================================================
; Generic 2-arg call: fn(arg1: i64, arg2: i64) -> i64
; ===========================================================================
; General-purpose indirect call with two i64 arguments returning i64.
; Useful for binary operations, comparators, or two-argument callbacks.
define i64 @__vela_call_fn2(i64 %fn_ptr, i64 %arg1, i64 %arg2) {
entry:
  %fptr = inttoptr i64 %fn_ptr to ptr
  %result = call i64 %fptr(i64 %arg1, i64 %arg2)
  ret i64 %result
}

; ===========================================================================
; Generic void 1-arg call: fn(arg: i64) -> void
; ===========================================================================
; General-purpose indirect call with one i64 argument returning void.
; Useful for side-effecting callbacks (logging, notification, cleanup).
define void @__vela_call_void_fn1(i64 %fn_ptr, i64 %arg) {
entry:
  %fptr = inttoptr i64 %fn_ptr to ptr
  call void %fptr(i64 %arg)
  ret void
}
