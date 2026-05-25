; test_timer_provider.ll — Stub exec_v2_wake for timer heap tests.
;
; Provides a no-op exec_v2_wake so the timer can be tested in isolation
; without linking the full executor.

define void @exec_v2_wake(i64 %exec, i64 %task_id) {
entry:
    ret void
}
