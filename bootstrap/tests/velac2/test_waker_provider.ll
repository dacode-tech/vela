; test_waker_provider.ll — Provider for t924_waker_indirect.vl
;
; Defines simple poll and wake functions whose addresses can be retrieved
; as i64 values by the Vela test. Also provides the call shims needed for
; indirect dispatch.

; ===========================================================================
; Global flag for wake callback verification
; ===========================================================================
@wake_flag = global i64 0, align 8
@wake_received_executor = global i64 0, align 8
@wake_received_task_id = global i64 0, align 8

; ===========================================================================
; Test poll function: always returns Ready(42)
; Signature: fn(task_data: i64, waker_ptr: i64) -> i64
; ===========================================================================
define i64 @test_poll_ready_42(i64 %task_data, i64 %waker_ptr) {
entry:
  ret i64 42
}

; ===========================================================================
; Test poll function: returns task_data + 100
; Signature: fn(task_data: i64, waker_ptr: i64) -> i64
; ===========================================================================
define i64 @test_poll_add_100(i64 %task_data, i64 %waker_ptr) {
entry:
  %result = add i64 %task_data, 100
  ret i64 %result
}

; ===========================================================================
; Test wake function: sets wake_flag to 1 and stores args
; Signature: fn(executor_ptr: i64, task_id: i64) -> void
; ===========================================================================
define void @test_wake_set_flag(i64 %executor_ptr, i64 %task_id) {
entry:
  store i64 1, ptr @wake_flag, align 8
  store i64 %executor_ptr, ptr @wake_received_executor, align 8
  store i64 %task_id, ptr @wake_received_task_id, align 8
  ret void
}

; ===========================================================================
; Address getters — return function pointers as i64
; ===========================================================================

define i64 @get_test_poll_ready_42_ptr() {
entry:
  %ptr = ptrtoint ptr @test_poll_ready_42 to i64
  ret i64 %ptr
}

define i64 @get_test_poll_add_100_ptr() {
entry:
  %ptr = ptrtoint ptr @test_poll_add_100 to i64
  ret i64 %ptr
}

define i64 @get_test_wake_set_flag_ptr() {
entry:
  %ptr = ptrtoint ptr @test_wake_set_flag to i64
  ret i64 %ptr
}

; ===========================================================================
; Flag accessors — read/reset the global wake flag
; ===========================================================================

define i64 @get_wake_flag() {
entry:
  %val = load i64, ptr @wake_flag, align 8
  ret i64 %val
}

define void @reset_wake_flag() {
entry:
  store i64 0, ptr @wake_flag, align 8
  store i64 0, ptr @wake_received_executor, align 8
  store i64 0, ptr @wake_received_task_id, align 8
  ret void
}

define i64 @get_wake_received_executor() {
entry:
  %val = load i64, ptr @wake_received_executor, align 8
  ret i64 %val
}

define i64 @get_wake_received_task_id() {
entry:
  %val = load i64, ptr @wake_received_task_id, align 8
  ret i64 %val
}

; Call shims (__vela_call_poll_fn, __vela_call_wake_fn) are provided by
; runtime/async/call_shims.ll via stage2_test_runtime_objs.
