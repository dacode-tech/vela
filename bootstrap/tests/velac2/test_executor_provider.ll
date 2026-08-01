; test_executor_provider.ll — Provider for t926_executor_v2.vl
;
; Defines test poll functions for executor_v2 tests:
;   - test_poll_ready_42: always returns 42 (immediate completion)
;   - test_poll_passthrough: returns task_data unchanged (for sum-verified benches)
;   - test_poll_add_100: returns task_data + 100
;   - test_poll_countdown: reads counter at task_data ptr, decrements until 0, then returns 99

; ===========================================================================
; Test poll function: always returns Ready(42)
; Signature: fn(task_data: i64, waker_ptr: i64) -> i64
; ===========================================================================
define i64 @test_exec_poll_ready_42(i64 %task_data, i64 %waker_ptr) {
entry:
  ret i64 42
}

; ===========================================================================
; Test poll function: returns task_data + 100
; Signature: fn(task_data: i64, waker_ptr: i64) -> i64
; ===========================================================================
define i64 @test_exec_poll_add_100(i64 %task_data, i64 %waker_ptr) {
entry:
  %result = add i64 %task_data, 100
  ret i64 %result
}

; ===========================================================================
; Test poll function: returns task_data unchanged (passthrough)
; Used by spawn benchmarks that verify sum == N*(N-1)/2 for cross-language parity.
; Signature: fn(task_data: i64, waker_ptr: i64) -> i64
; ===========================================================================
define i64 @test_exec_poll_passthrough(i64 %task_data, i64 %waker_ptr) {
entry:
  ret i64 %task_data
}

; ===========================================================================
; Test poll function: countdown via pointer
; task_data is a pointer to an i64 counter.
; If counter > 0: decrement and return 0 (Pending)
; If counter == 0: return 99 (Ready)
; Signature: fn(task_data: i64, waker_ptr: i64) -> i64
; ===========================================================================
define i64 @test_exec_poll_countdown(i64 %task_data, i64 %waker_ptr) {
entry:
  %ptr = inttoptr i64 %task_data to ptr
  %val = load i64, ptr %ptr, align 8
  %done = icmp eq i64 %val, 0
  br i1 %done, label %ready, label %pending
pending:
  %dec = sub i64 %val, 1
  store i64 %dec, ptr %ptr, align 8
  ret i64 0
ready:
  ret i64 99
}

; ===========================================================================
; Address getters — return function pointers as i64
; ===========================================================================

define i64 @get_test_exec_poll_ready_42_ptr() {
entry:
  %ptr = ptrtoint ptr @test_exec_poll_ready_42 to i64
  ret i64 %ptr
}

define i64 @get_test_exec_poll_add_100_ptr() {
entry:
  %ptr = ptrtoint ptr @test_exec_poll_add_100 to i64
  ret i64 %ptr
}

define i64 @get_test_exec_poll_passthrough_ptr() {
entry:
  %ptr = ptrtoint ptr @test_exec_poll_passthrough to i64
  ret i64 %ptr
}

define i64 @get_test_exec_poll_countdown_ptr() {
entry:
  %ptr = ptrtoint ptr @test_exec_poll_countdown to i64
  ret i64 %ptr
}
