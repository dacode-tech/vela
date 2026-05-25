; test_integration_provider.ll — Provider for t930_async_integration.vl
;
; Provides poll functions for integration tests:
;   - test_integ_poll_flag: reads a flag from task_data ptr, returns Ready(flag) if non-zero, else Pending(0)
;   - Also re-exports executor poll fns (ready_42, add_100, countdown) for convenience

; ===========================================================================
; Test poll function: waits for a flag
; task_data = pointer to i64 flag. If flag != 0, return Ready(flag). Else Pending(0).
; Signature: fn(task_data: i64, waker_ptr: i64) -> i64
; ===========================================================================
define i64 @test_integ_poll_flag(i64 %task_data, i64 %waker_ptr) {
entry:
  %ptr = inttoptr i64 %task_data to ptr
  %val = load i64, ptr %ptr, align 8
  %done = icmp ne i64 %val, 0
  br i1 %done, label %ready, label %pending
pending:
  ret i64 0
ready:
  ret i64 %val
}

; ===========================================================================
; Test poll function: always returns Ready(42)
; ===========================================================================
define i64 @test_integ_poll_ready_42(i64 %task_data, i64 %waker_ptr) {
entry:
  ret i64 42
}

; ===========================================================================
; Test poll function: returns task_data + 100
; ===========================================================================
define i64 @test_integ_poll_add_100(i64 %task_data, i64 %waker_ptr) {
entry:
  %result = add i64 %task_data, 100
  ret i64 %result
}

; ===========================================================================
; Test poll function: countdown via pointer
; task_data = ptr to i64 counter. If counter > 0: decrement, return 0. If 0: return 99.
; ===========================================================================
define i64 @test_integ_poll_countdown(i64 %task_data, i64 %waker_ptr) {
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

define i64 @get_integ_poll_flag_ptr() {
entry:
  %ptr = ptrtoint ptr @test_integ_poll_flag to i64
  ret i64 %ptr
}

define i64 @get_integ_poll_ready_42_ptr() {
entry:
  %ptr = ptrtoint ptr @test_integ_poll_ready_42 to i64
  ret i64 %ptr
}

define i64 @get_integ_poll_add_100_ptr() {
entry:
  %ptr = ptrtoint ptr @test_integ_poll_add_100 to i64
  ret i64 %ptr
}

define i64 @get_integ_poll_countdown_ptr() {
entry:
  %ptr = ptrtoint ptr @test_integ_poll_countdown to i64
  ret i64 %ptr
}
