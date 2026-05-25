; test_channel_provider.ll — Provider for t927_channel_v2.vl
;
; Provides a mock exec_v2_wake that records which tasks were woken.
; The test can query wake_count and last_woken_task.

@wake_count = global i64 0
@last_woken_task = global i64 0

; Mock exec_v2_wake: increments counter and records task_id
define void @exec_v2_wake(i64 %exec, i64 %task_id) {
entry:
  %count_ptr = ptrtoint ptr @wake_count to i64
  %old_count = load i64, ptr @wake_count, align 8
  %new_count = add i64 %old_count, 1
  store i64 %new_count, ptr @wake_count, align 8
  store i64 %task_id, ptr @last_woken_task, align 8
  ret void
}

; Getter: how many times was exec_v2_wake called?
define i64 @get_wake_count() {
entry:
  %v = load i64, ptr @wake_count, align 8
  ret i64 %v
}

; Getter: last task_id that was woken
define i64 @get_last_woken_task() {
entry:
  %v = load i64, ptr @last_woken_task, align 8
  ret i64 %v
}

; Reset wake tracking
define void @reset_wake_tracking() {
entry:
  store i64 0, ptr @wake_count, align 8
  store i64 0, ptr @last_woken_task, align 8
  ret void
}
