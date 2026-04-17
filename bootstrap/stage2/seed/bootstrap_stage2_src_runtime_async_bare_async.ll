; ModuleID = 'bootstrap/stage2/src/runtime/async/bare_async.vl'
source_filename = "bootstrap/stage2/src/runtime/async/bare_async.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"interrupt_driven\00" }>
@.vstr.1 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"poll_loop\00" }>
@.vstr.2 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"idle\00" }>
@.vstr.3 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"ready\00" }>
@.vstr.4 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"running\00" }>
@.vstr.5 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"suspended\00" }>
@.vstr.6 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"completed\00" }>
@.vstr.7 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"failed\00" }>
@.vstr.8 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"critical\00" }>
@.vstr.9 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"high\00" }>
@.vstr.10 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"normal\00" }>
@.vstr.11 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"low\00" }>
@.vstr.12 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"background\00" }>
@.vstr.13 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"stopped\00" }>
@.vstr.14 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"running\00" }>
@.vstr.15 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"suspended\00" }>
@.vstr.16 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"shutting_down\00" }>
@.vstr.17 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"inactive\00" }>
@.vstr.18 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"armed\00" }>
@.vstr.19 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"expired\00" }>
@.vstr.20 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"cancelled\00" }>
@.vstr.21 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"idle\00" }>
@.vstr.22 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"suspended\00" }>
@.vstr.23 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"ready\00" }>
@.vstr.24 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"running\00" }>
@.vstr.25 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"running\00" }>
@.vstr.26 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"running\00" }>
@.vstr.27 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"completed\00" }>
@.vstr.28 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"failed\00" }>
@.vstr.29 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"stopped\00" }>
@.vstr.30 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"ready\00" }>
@.vstr.31 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"ready\00" }>
@.vstr.32 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"suspended\00" }>
@.vstr.33 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"ready\00" }>
@.vstr.34 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"running\00" }>
@.vstr.35 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"ready\00" }>
@.vstr.36 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"running\00" }>
@.vstr.37 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"inactive\00" }>
@.vstr.38 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"armed\00" }>
@.vstr.39 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"armed\00" }>
@.vstr.40 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"armed\00" }>
@.vstr.41 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"armed\00" }>

define i64 @BareAsyncMode.InterruptDriven() {
entry:
  ret i64 0
}

define i64 @BareAsyncMode.PollLoop() {
entry:
  ret i64 1
}

define i64 @BareTaskState.Idle() {
entry:
  ret i64 0
}

define i64 @BareTaskState.Ready() {
entry:
  ret i64 1
}

define i64 @BareTaskState.Running() {
entry:
  ret i64 2
}

define i64 @BareTaskState.Suspended() {
entry:
  ret i64 3
}

define i64 @BareTaskState.Completed() {
entry:
  ret i64 4
}

define i64 @BareTaskState.Failed() {
entry:
  ret i64 5
}

define i64 @BareTaskPriority.Critical() {
entry:
  ret i64 0
}

define i64 @BareTaskPriority.High() {
entry:
  ret i64 1
}

define i64 @BareTaskPriority.Normal() {
entry:
  ret i64 2
}

define i64 @BareTaskPriority.Low() {
entry:
  ret i64 3
}

define i64 @BareTaskPriority.Background() {
entry:
  ret i64 4
}

define i64 @BareSchedulerState.Stopped() {
entry:
  ret i64 0
}

define i64 @BareSchedulerState.Running() {
entry:
  ret i64 1
}

define i64 @BareSchedulerState.Suspended() {
entry:
  ret i64 2
}

define i64 @BareSchedulerState.ShuttingDown() {
entry:
  ret i64 3
}

define i64 @BareTimerState.Inactive() {
entry:
  ret i64 0
}

define i64 @BareTimerState.Armed() {
entry:
  ret i64 1
}

define i64 @BareTimerState.Expired() {
entry:
  ret i64 2
}

define i64 @BareTimerState.Cancelled() {
entry:
  ret i64 3
}

define i64 @BareTask.__field_get_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %id = load i64, ptr %f.ptr, align 8
  ret i64 %id
}

define i64 @BareTask.__field_set_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTask.__field_get_state(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %state = load i64, ptr %f.ptr, align 8
  ret i64 %state
}

define i64 @BareTask.__field_set_state(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTask.__field_get_priority(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %priority = load i64, ptr %f.ptr, align 8
  ret i64 %priority
}

define i64 @BareTask.__field_set_priority(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTask.__field_get_poll_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %poll_count = load i64, ptr %f.ptr, align 8
  ret i64 %poll_count
}

define i64 @BareTask.__field_set_poll_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTask.__field_get_max_polls(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %max_polls = load i64, ptr %f.ptr, align 8
  ret i64 %max_polls
}

define i64 @BareTask.__field_set_max_polls(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTask.__field_get_deadline_ns(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %deadline_ns = load i64, ptr %f.ptr, align 8
  ret i64 %deadline_ns
}

define i64 @BareTask.__field_set_deadline_ns(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTask.__field_get_has_deadline(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %has_deadline = load i64, ptr %f.ptr, align 8
  ret i64 %has_deadline
}

define i64 @BareTask.__field_set_has_deadline(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTask.__field_get_stack_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %stack_size = load i64, ptr %f.ptr, align 8
  ret i64 %stack_size
}

define i64 @BareTask.__field_set_stack_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTask.__field_get_last_poll_ns(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  %last_poll_ns = load i64, ptr %f.ptr, align 8
  ret i64 %last_poll_ns
}

define i64 @BareTask.__field_set_last_poll_ns(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTask.__field_get_wake_pending(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  %wake_pending = load i64, ptr %f.ptr, align 8
  ret i64 %wake_pending
}

define i64 @BareTask.__field_set_wake_pending(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareScheduler.__field_get_mode(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %mode = load i64, ptr %f.ptr, align 8
  ret i64 %mode
}

define i64 @BareScheduler.__field_set_mode(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareScheduler.__field_get_state(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %state = load i64, ptr %f.ptr, align 8
  ret i64 %state
}

define i64 @BareScheduler.__field_set_state(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareScheduler.__field_get_tasks(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %tasks = load i64, ptr %f.ptr, align 8
  ret i64 %tasks
}

define i64 @BareScheduler.__field_set_tasks(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareScheduler.__field_get_ready_queue(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %ready_queue = load i64, ptr %f.ptr, align 8
  ret i64 %ready_queue
}

define i64 @BareScheduler.__field_set_ready_queue(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareScheduler.__field_get_current_task_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %current_task_id = load i64, ptr %f.ptr, align 8
  ret i64 %current_task_id
}

define i64 @BareScheduler.__field_set_current_task_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareScheduler.__field_get_has_current(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %has_current = load i64, ptr %f.ptr, align 8
  ret i64 %has_current
}

define i64 @BareScheduler.__field_set_has_current(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareScheduler.__field_get_tick_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %tick_count = load i64, ptr %f.ptr, align 8
  ret i64 %tick_count
}

define i64 @BareScheduler.__field_set_tick_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareScheduler.__field_get_max_tasks(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %max_tasks = load i64, ptr %f.ptr, align 8
  ret i64 %max_tasks
}

define i64 @BareScheduler.__field_set_max_tasks(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareScheduler.__field_get_total_polls(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  %total_polls = load i64, ptr %f.ptr, align 8
  ret i64 %total_polls
}

define i64 @BareScheduler.__field_set_total_polls(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareScheduler.__field_get_idle_polls(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  %idle_polls = load i64, ptr %f.ptr, align 8
  ret i64 %idle_polls
}

define i64 @BareScheduler.__field_set_idle_polls(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareScheduler.__field_get_enable_watchdog(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  %enable_watchdog = load i64, ptr %f.ptr, align 8
  ret i64 %enable_watchdog
}

define i64 @BareScheduler.__field_set_enable_watchdog(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareScheduler.__field_get_watchdog_timeout_polls(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11
  %watchdog_timeout_polls = load i64, ptr %f.ptr, align 8
  ret i64 %watchdog_timeout_polls
}

define i64 @BareScheduler.__field_set_watchdog_timeout_polls(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTimer.__field_get_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %id = load i64, ptr %f.ptr, align 8
  ret i64 %id
}

define i64 @BareTimer.__field_set_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTimer.__field_get_state(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %state = load i64, ptr %f.ptr, align 8
  ret i64 %state
}

define i64 @BareTimer.__field_set_state(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTimer.__field_get_deadline_ns(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %deadline_ns = load i64, ptr %f.ptr, align 8
  ret i64 %deadline_ns
}

define i64 @BareTimer.__field_set_deadline_ns(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTimer.__field_get_period_ns(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %period_ns = load i64, ptr %f.ptr, align 8
  ret i64 %period_ns
}

define i64 @BareTimer.__field_set_period_ns(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTimer.__field_get_is_periodic(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %is_periodic = load i64, ptr %f.ptr, align 8
  ret i64 %is_periodic
}

define i64 @BareTimer.__field_set_is_periodic(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTimer.__field_get_callback_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %callback_id = load i64, ptr %f.ptr, align 8
  ret i64 %callback_id
}

define i64 @BareTimer.__field_set_callback_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTimerWheel.__field_get_timers(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %timers = load i64, ptr %f.ptr, align 8
  ret i64 %timers
}

define i64 @BareTimerWheel.__field_set_timers(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTimerWheel.__field_get_active_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %active_count = load i64, ptr %f.ptr, align 8
  ret i64 %active_count
}

define i64 @BareTimerWheel.__field_set_active_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTimerWheel.__field_get_current_ns(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %current_ns = load i64, ptr %f.ptr, align 8
  ret i64 %current_ns
}

define i64 @BareTimerWheel.__field_set_current_ns(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTimerWheel.__field_get_next_expiry_ns(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %next_expiry_ns = load i64, ptr %f.ptr, align 8
  ret i64 %next_expiry_ns
}

define i64 @BareTimerWheel.__field_set_next_expiry_ns(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTimerWheel.__field_get_has_pending(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %has_pending = load i64, ptr %f.ptr, align 8
  ret i64 %has_pending
}

define i64 @BareTimerWheel.__field_set_has_pending(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareAsyncConfig.__field_get_mode(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %mode = load i64, ptr %f.ptr, align 8
  ret i64 %mode
}

define i64 @BareAsyncConfig.__field_set_mode(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareAsyncConfig.__field_get_max_tasks(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %max_tasks = load i64, ptr %f.ptr, align 8
  ret i64 %max_tasks
}

define i64 @BareAsyncConfig.__field_set_max_tasks(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareAsyncConfig.__field_get_stack_size_default(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %stack_size_default = load i64, ptr %f.ptr, align 8
  ret i64 %stack_size_default
}

define i64 @BareAsyncConfig.__field_set_stack_size_default(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareAsyncConfig.__field_get_timer_resolution_ns(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %timer_resolution_ns = load i64, ptr %f.ptr, align 8
  ret i64 %timer_resolution_ns
}

define i64 @BareAsyncConfig.__field_set_timer_resolution_ns(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareAsyncConfig.__field_get_enable_priority(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %enable_priority = load i64, ptr %f.ptr, align 8
  ret i64 %enable_priority
}

define i64 @BareAsyncConfig.__field_set_enable_priority(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareAsyncConfig.__field_get_enable_deadlines(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %enable_deadlines = load i64, ptr %f.ptr, align 8
  ret i64 %enable_deadlines
}

define i64 @BareAsyncConfig.__field_set_enable_deadlines(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareAsyncConfig.__field_get_enable_watchdog(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %enable_watchdog = load i64, ptr %f.ptr, align 8
  ret i64 %enable_watchdog
}

define i64 @BareAsyncConfig.__field_set_enable_watchdog(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareAsyncConfig.__field_get_watchdog_timeout_ns(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %watchdog_timeout_ns = load i64, ptr %f.ptr, align 8
  ret i64 %watchdog_timeout_ns
}

define i64 @BareAsyncConfig.__field_set_watchdog_timeout_ns(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PickResult.__field_get_task_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %task_id = load i64, ptr %f.ptr, align 8
  ret i64 %task_id
}

define i64 @PickResult.__field_set_task_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PickResult.__field_get_found(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %found = load i64, ptr %f.ptr, align 8
  ret i64 %found
}

define i64 @PickResult.__field_set_found(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @bare_async_mode_name(i64 %0) !dbg !2 {
entry:
  %mode = alloca i64, align 8
  store i64 %0, ptr %mode, align 8
  %mode1 = load i64, ptr %mode, align 8
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %mode1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !5
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !6

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !6
  br i1 %match.cmp3, label %match.arm2, label %match.end, !dbg !6

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !5
}

define ptr @bare_task_state_name(i64 %0) !dbg !7 {
entry:
  %s = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %s, align 8, !dbg !5
  %s1 = load i64, ptr %s, align 8, !dbg !5
  %match.res = alloca i64, align 8, !dbg !5
  store i64 0, ptr %match.res, align 8, !dbg !5
  %tag = and i64 %s1, 255, !dbg !5
  %match.cmp = icmp eq i64 %tag, 0, !dbg !5
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !5

match.end:                                        ; preds = %match.next13
  %match.val = load i64, ptr %match.res, align 8, !dbg !8
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !8
  ret ptr %ret.ptr, !dbg !8

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !9

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !9
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !9

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !10

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !10
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !10

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !11

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !11
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !11

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !12

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !12
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !12

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !13

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !13
  br i1 %match.cmp15, label %match.arm14, label %match.end, !dbg !13

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !8
}

define ptr @bare_task_priority_name(i64 %0) !dbg !14 {
entry:
  %p = alloca i64, align 8, !dbg !8
  store i64 %0, ptr %p, align 8, !dbg !8
  %p1 = load i64, ptr %p, align 8, !dbg !8
  %match.res = alloca i64, align 8, !dbg !8
  store i64 0, ptr %match.res, align 8, !dbg !8
  %tag = and i64 %p1, 255, !dbg !8
  %match.cmp = icmp eq i64 %tag, 0, !dbg !8
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !8

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !15
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !15
  ret ptr %ret.ptr, !dbg !15

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !16

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !16
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !16

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !17

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !17
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !17

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !18

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !18
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !18

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !19

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !19
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !19

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !15
}

define i64 @bare_task_priority_rank(i64 %0) !dbg !20 {
entry:
  %p = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %p, align 8, !dbg !15
  %p1 = load i64, ptr %p, align 8, !dbg !15
  %match.res = alloca i64, align 8, !dbg !15
  store i64 0, ptr %match.res, align 8, !dbg !15
  %tag = and i64 %p1, 255, !dbg !15
  %match.cmp = icmp eq i64 %tag, 0, !dbg !15
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !15

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !21
  ret i64 %match.val, !dbg !21

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !22

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !22
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !22

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !23

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !23
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !23

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !24

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !24
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !24

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !25

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !25
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !25

match.arm11:                                      ; preds = %match.next10
  ret i64 4, !dbg !21
}

define ptr @bare_scheduler_state_name(i64 %0) !dbg !26 {
entry:
  %s = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %s, align 8, !dbg !21
  %s1 = load i64, ptr %s, align 8, !dbg !21
  %match.res = alloca i64, align 8, !dbg !21
  store i64 0, ptr %match.res, align 8, !dbg !21
  %tag = and i64 %s1, 255, !dbg !21
  %match.cmp = icmp eq i64 %tag, 0, !dbg !21
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !21

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !27
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !27
  ret ptr %ret.ptr, !dbg !27

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !28

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !28
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !28

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !29

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !29
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !29

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !30

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !30
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !30

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !27
}

define ptr @bare_timer_state_name(i64 %0) !dbg !31 {
entry:
  %s = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %s, align 8, !dbg !27
  %s1 = load i64, ptr %s, align 8, !dbg !27
  %match.res = alloca i64, align 8, !dbg !27
  store i64 0, ptr %match.res, align 8, !dbg !27
  %tag = and i64 %s1, 255, !dbg !27
  %match.cmp = icmp eq i64 %tag, 0, !dbg !27
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !27

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !32
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !32
  ret ptr %ret.ptr, !dbg !32

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !33

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !33
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !33

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !34

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !34
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !34

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !35

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !35
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !35

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), !dbg !32
}

define ptr @new_bare_task(i64 %0, i64 %1) !dbg !36 {
entry:
  %id = alloca i64, align 8, !dbg !32
  store i64 %0, ptr %id, align 8, !dbg !32
  %priority = alloca i64, align 8, !dbg !32
  store i64 %1, ptr %priority, align 8, !dbg !32
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !37
  %id1 = load i64, ptr %id, align 8, !dbg !37
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !37
  store i64 %id1, ptr %field, align 8, !dbg !37
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !37
  store i64 0, ptr %field2, align 8, !dbg !37
  %priority3 = load i64, ptr %priority, align 8, !dbg !37
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !37
  store i64 %priority3, ptr %field4, align 8, !dbg !37
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !37
  store i64 0, ptr %field5, align 8, !dbg !37
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !37
  store i64 0, ptr %field6, align 8, !dbg !37
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !37
  store i64 0, ptr %field7, align 8, !dbg !37
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !37
  store i64 0, ptr %field8, align 8, !dbg !37
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !37
  store i64 4096, ptr %field9, align 8, !dbg !37
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !37
  store i64 0, ptr %field10, align 8, !dbg !37
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !37
  store i64 0, ptr %field11, align 8, !dbg !37
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !37
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !37
  ret ptr %ret.ptr, !dbg !37
}

declare noalias ptr @malloc(i32)

define i1 @bare_task_make_ready(ptr %0) !dbg !38 {
entry:
  %task = alloca ptr, align 8, !dbg !37
  store ptr %0, ptr %task, align 8, !dbg !37
  %task1 = load ptr, ptr %task, align 8, !dbg !42
  %v.i64 = ptrtoint ptr %task1 to i64, !dbg !42
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !42
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !42
  %state = load i64, ptr %field, align 8, !dbg !42
  %a.ptr = inttoptr i64 %state to ptr, !dbg !42
  %call = call ptr @bare_task_state_name(ptr %a.ptr), !dbg !42
  %r.nat = ptrtoint ptr %call to i64, !dbg !42
  %name = alloca i64, align 8, !dbg !42
  store i64 %r.nat, ptr %name, align 8, !dbg !42
    #dbg_declare(ptr %name, !40, !DIExpression(), !43)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !42
  %cond = trunc i64 %streq to i1, !dbg !42
  br i1 %cond, label %then, label %else, !dbg !42

then:                                             ; preds = %entry
  %task2 = load ptr, ptr %task, align 8, !dbg !44
  %v.i643 = ptrtoint ptr %task2 to i64, !dbg !44
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !44
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !44
  store i64 1, ptr %field5, align 8, !dbg !44
  ret i1 true, !dbg !45

else:                                             ; preds = %entry
  br label %merge, !dbg !45

merge:                                            ; preds = %else
  %streq6 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !45
  %cond7 = trunc i64 %streq6 to i1, !dbg !45
  br i1 %cond7, label %then8, label %else9, !dbg !45

then8:                                            ; preds = %merge
  %task11 = load ptr, ptr %task, align 8, !dbg !46
  %v.i6412 = ptrtoint ptr %task11 to i64, !dbg !46
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !46
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !46
  store i64 1, ptr %field14, align 8, !dbg !46
  ret i1 true, !dbg !47

else9:                                            ; preds = %merge
  br label %merge10, !dbg !47

merge10:                                          ; preds = %else9
  ret i1 false, !dbg !48
}

declare i64 @str_eq(ptr, ptr)

define i1 @bare_task_start(ptr %0) !dbg !49 {
entry:
  %task = alloca ptr, align 8, !dbg !48
  store ptr %0, ptr %task, align 8, !dbg !48
  %task1 = load ptr, ptr %task, align 8, !dbg !52
  %v.i64 = ptrtoint ptr %task1 to i64, !dbg !52
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !52
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !52
  %state = load i64, ptr %field, align 8, !dbg !52
  %a.ptr = inttoptr i64 %state to ptr, !dbg !52
  %call = call ptr @bare_task_state_name(ptr %a.ptr), !dbg !52
  %r.nat = ptrtoint ptr %call to i64, !dbg !52
  %name = alloca i64, align 8, !dbg !52
  store i64 %r.nat, ptr %name, align 8, !dbg !52
    #dbg_declare(ptr %name, !51, !DIExpression(), !53)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !52
  %cond = trunc i64 %streq to i1, !dbg !52
  br i1 %cond, label %then, label %else, !dbg !52

then:                                             ; preds = %entry
  %task2 = load ptr, ptr %task, align 8, !dbg !54
  %v.i643 = ptrtoint ptr %task2 to i64, !dbg !54
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !54
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !54
  store i64 2, ptr %field5, align 8, !dbg !54
  %task6 = load ptr, ptr %task, align 8, !dbg !55
  %v.i647 = ptrtoint ptr %task6 to i64, !dbg !55
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !55
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 9, !dbg !55
  store i64 0, ptr %field9, align 8, !dbg !55
  ret i1 true, !dbg !56

else:                                             ; preds = %entry
  br label %merge, !dbg !56

merge:                                            ; preds = %else
  ret i1 false, !dbg !57
}

define i1 @bare_task_suspend(ptr %0) !dbg !58 {
entry:
  %task = alloca ptr, align 8, !dbg !57
  store ptr %0, ptr %task, align 8, !dbg !57
  %task1 = load ptr, ptr %task, align 8, !dbg !61
  %v.i64 = ptrtoint ptr %task1 to i64, !dbg !61
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !61
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !61
  %state = load i64, ptr %field, align 8, !dbg !61
  %a.ptr = inttoptr i64 %state to ptr, !dbg !61
  %call = call ptr @bare_task_state_name(ptr %a.ptr), !dbg !61
  %r.nat = ptrtoint ptr %call to i64, !dbg !61
  %name = alloca i64, align 8, !dbg !61
  store i64 %r.nat, ptr %name, align 8, !dbg !61
    #dbg_declare(ptr %name, !60, !DIExpression(), !62)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !61
  %cond = trunc i64 %streq to i1, !dbg !61
  br i1 %cond, label %then, label %else, !dbg !61

then:                                             ; preds = %entry
  %task2 = load ptr, ptr %task, align 8, !dbg !63
  %v.i643 = ptrtoint ptr %task2 to i64, !dbg !63
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !63
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !63
  store i64 3, ptr %field5, align 8, !dbg !63
  ret i1 true, !dbg !64

else:                                             ; preds = %entry
  br label %merge, !dbg !64

merge:                                            ; preds = %else
  ret i1 false, !dbg !65
}

define i1 @bare_task_complete(ptr %0) !dbg !66 {
entry:
  %task = alloca ptr, align 8, !dbg !65
  store ptr %0, ptr %task, align 8, !dbg !65
  %task1 = load ptr, ptr %task, align 8, !dbg !69
  %v.i64 = ptrtoint ptr %task1 to i64, !dbg !69
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !69
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !69
  %state = load i64, ptr %field, align 8, !dbg !69
  %a.ptr = inttoptr i64 %state to ptr, !dbg !69
  %call = call ptr @bare_task_state_name(ptr %a.ptr), !dbg !69
  %r.nat = ptrtoint ptr %call to i64, !dbg !69
  %name = alloca i64, align 8, !dbg !69
  store i64 %r.nat, ptr %name, align 8, !dbg !69
    #dbg_declare(ptr %name, !68, !DIExpression(), !70)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !69
  %cond = trunc i64 %streq to i1, !dbg !69
  br i1 %cond, label %then, label %else, !dbg !69

then:                                             ; preds = %entry
  %task2 = load ptr, ptr %task, align 8, !dbg !71
  %v.i643 = ptrtoint ptr %task2 to i64, !dbg !71
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !71
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !71
  store i64 4, ptr %field5, align 8, !dbg !71
  ret i1 true, !dbg !72

else:                                             ; preds = %entry
  br label %merge, !dbg !72

merge:                                            ; preds = %else
  ret i1 false, !dbg !73
}

define i1 @bare_task_fail(ptr %0) !dbg !74 {
entry:
  %task = alloca ptr, align 8, !dbg !73
  store ptr %0, ptr %task, align 8, !dbg !73
  %task1 = load ptr, ptr %task, align 8, !dbg !77
  %v.i64 = ptrtoint ptr %task1 to i64, !dbg !77
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !77
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !77
  %state = load i64, ptr %field, align 8, !dbg !77
  %a.ptr = inttoptr i64 %state to ptr, !dbg !77
  %call = call ptr @bare_task_state_name(ptr %a.ptr), !dbg !77
  %r.nat = ptrtoint ptr %call to i64, !dbg !77
  %name = alloca i64, align 8, !dbg !77
  store i64 %r.nat, ptr %name, align 8, !dbg !77
    #dbg_declare(ptr %name, !76, !DIExpression(), !78)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !77
  %cond = trunc i64 %streq to i1, !dbg !77
  br i1 %cond, label %then, label %else, !dbg !77

then:                                             ; preds = %entry
  %task2 = load ptr, ptr %task, align 8, !dbg !79
  %v.i643 = ptrtoint ptr %task2 to i64, !dbg !79
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !79
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !79
  store i64 5, ptr %field5, align 8, !dbg !79
  ret i1 true, !dbg !80

else:                                             ; preds = %entry
  br label %merge, !dbg !80

merge:                                            ; preds = %else
  ret i1 false, !dbg !81
}

define i1 @bare_task_is_terminal(ptr %0) !dbg !82 {
entry:
  %task = alloca ptr, align 8, !dbg !81
  store ptr %0, ptr %task, align 8, !dbg !81
  %task1 = load ptr, ptr %task, align 8, !dbg !85
  %v.i64 = ptrtoint ptr %task1 to i64, !dbg !85
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !85
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !85
  %state = load i64, ptr %field, align 8, !dbg !85
  %a.ptr = inttoptr i64 %state to ptr, !dbg !85
  %call = call ptr @bare_task_state_name(ptr %a.ptr), !dbg !85
  %r.nat = ptrtoint ptr %call to i64, !dbg !85
  %name = alloca i64, align 8, !dbg !85
  store i64 %r.nat, ptr %name, align 8, !dbg !85
    #dbg_declare(ptr %name, !84, !DIExpression(), !86)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !85
  %cond = trunc i64 %streq to i1, !dbg !85
  br i1 %cond, label %then, label %else, !dbg !85

then:                                             ; preds = %entry
  ret i1 true, !dbg !87

else:                                             ; preds = %entry
  br label %merge, !dbg !87

merge:                                            ; preds = %else
  %streq2 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !87
  %cond3 = trunc i64 %streq2 to i1, !dbg !87
  br i1 %cond3, label %then4, label %else5, !dbg !87

then4:                                            ; preds = %merge
  ret i1 true, !dbg !88

else5:                                            ; preds = %merge
  br label %merge6, !dbg !88

merge6:                                           ; preds = %else5
  ret i1 false, !dbg !89
}

define i64 @bare_task_state(ptr %0) !dbg !90 {
entry:
  %task = alloca ptr, align 8, !dbg !89
  store ptr %0, ptr %task, align 8, !dbg !89
  %task1 = load ptr, ptr %task, align 8, !dbg !91
  %v.i64 = ptrtoint ptr %task1 to i64, !dbg !91
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !91
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !91
  %state = load i64, ptr %field, align 8, !dbg !91
  ret i64 %state, !dbg !91
}

define i64 @bare_task_priority(ptr %0) !dbg !92 {
entry:
  %task = alloca ptr, align 8, !dbg !91
  store ptr %0, ptr %task, align 8, !dbg !91
  %task1 = load ptr, ptr %task, align 8, !dbg !93
  %v.i64 = ptrtoint ptr %task1 to i64, !dbg !93
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !93
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !93
  %priority = load i64, ptr %field, align 8, !dbg !93
  ret i64 %priority, !dbg !93
}

define i64 @bare_task_poll_count(ptr %0) !dbg !94 {
entry:
  %task = alloca ptr, align 8, !dbg !93
  store ptr %0, ptr %task, align 8, !dbg !93
  %task1 = load ptr, ptr %task, align 8, !dbg !95
  %v.i64 = ptrtoint ptr %task1 to i64, !dbg !95
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !95
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !95
  %poll_count = load i64, ptr %field, align 8, !dbg !95
  ret i64 %poll_count, !dbg !95
}

define i64 @bare_task_deadline_ns(ptr %0) !dbg !96 {
entry:
  %task = alloca ptr, align 8, !dbg !95
  store ptr %0, ptr %task, align 8, !dbg !95
  %task1 = load ptr, ptr %task, align 8, !dbg !97
  %v.i64 = ptrtoint ptr %task1 to i64, !dbg !97
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !97
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !97
  %deadline_ns = load i64, ptr %field, align 8, !dbg !97
  ret i64 %deadline_ns, !dbg !97
}

define i1 @bare_task_has_deadline(ptr %0) !dbg !98 {
entry:
  %task = alloca ptr, align 8, !dbg !97
  store ptr %0, ptr %task, align 8, !dbg !97
  %task1 = load ptr, ptr %task, align 8, !dbg !99
  %v.i64 = ptrtoint ptr %task1 to i64, !dbg !99
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !99
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !99
  %has_deadline = load i64, ptr %field, align 8, !dbg !99
  %r.i1 = trunc i64 %has_deadline to i1, !dbg !99
  ret i1 %r.i1, !dbg !99
}

define i1 @bare_task_wake_pending(ptr %0) !dbg !100 {
entry:
  %task = alloca ptr, align 8, !dbg !99
  store ptr %0, ptr %task, align 8, !dbg !99
  %task1 = load ptr, ptr %task, align 8, !dbg !101
  %v.i64 = ptrtoint ptr %task1 to i64, !dbg !101
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !101
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !101
  %wake_pending = load i64, ptr %field, align 8, !dbg !101
  %r.i1 = trunc i64 %wake_pending to i1, !dbg !101
  ret i1 %r.i1, !dbg !101
}

define void @bare_task_set_deadline(ptr %0, i64 %1) !dbg !102 {
entry:
  %task = alloca ptr, align 8, !dbg !101
  store ptr %0, ptr %task, align 8, !dbg !101
  %deadline_ns = alloca i64, align 8, !dbg !101
  store i64 %1, ptr %deadline_ns, align 8, !dbg !101
  %deadline_ns1 = load i64, ptr %deadline_ns, align 8, !dbg !103
  %task2 = load ptr, ptr %task, align 8, !dbg !103
  %v.i64 = ptrtoint ptr %task2 to i64, !dbg !103
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !103
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !103
  store i64 %deadline_ns1, ptr %field, align 8, !dbg !103
  %task3 = load ptr, ptr %task, align 8, !dbg !104
  %v.i644 = ptrtoint ptr %task3 to i64, !dbg !104
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !104
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 6, !dbg !104
  store i64 1, ptr %field6, align 8, !dbg !104
  ret void, !dbg !104
}

define i1 @bare_task_check_deadline(ptr %0, i64 %1) !dbg !105 {
entry:
  %task = alloca ptr, align 8, !dbg !104
  store ptr %0, ptr %task, align 8, !dbg !104
  %now_ns = alloca i64, align 8, !dbg !104
  store i64 %1, ptr %now_ns, align 8, !dbg !104
  %task1 = load ptr, ptr %task, align 8, !dbg !104
  %v.i64 = ptrtoint ptr %task1 to i64, !dbg !104
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !104
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !104
  %has_deadline = load i64, ptr %field, align 8, !dbg !104
  %not.cmp = icmp eq i64 %has_deadline, 0, !dbg !104
  %not = zext i1 %not.cmp to i64, !dbg !104
  %cond = trunc i64 %not to i1, !dbg !104
  br i1 %cond, label %then, label %else, !dbg !104

then:                                             ; preds = %entry
  ret i1 false, !dbg !106

else:                                             ; preds = %entry
  br label %merge, !dbg !106

merge:                                            ; preds = %else
  %now_ns2 = load i64, ptr %now_ns, align 8, !dbg !106
  %task3 = load ptr, ptr %task, align 8, !dbg !106
  %v.i644 = ptrtoint ptr %task3 to i64, !dbg !106
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !106
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 5, !dbg !106
  %deadline_ns = load i64, ptr %field6, align 8, !dbg !106
  %gt = icmp sgt i64 %now_ns2, %deadline_ns, !dbg !106
  %gt.i64 = zext i1 %gt to i64, !dbg !106
  %cond7 = trunc i64 %gt.i64 to i1, !dbg !106
  br i1 %cond7, label %then8, label %else9, !dbg !106

then8:                                            ; preds = %merge
  %task11 = load ptr, ptr %task, align 8, !dbg !106
  %v.i6412 = ptrtoint ptr %task11 to i64, !dbg !106
  %a.ptr = inttoptr i64 %v.i6412 to ptr, !dbg !106
  %call = call i1 @bare_task_is_terminal(ptr %a.ptr), !dbg !106
  %p.nat = zext i1 %call to i64, !dbg !106
  %not.cmp13 = icmp eq i64 %p.nat, 0, !dbg !106
  %not14 = zext i1 %not.cmp13 to i64, !dbg !106
  %cond15 = trunc i64 %not14 to i1, !dbg !106
  br i1 %cond15, label %then16, label %else17, !dbg !106

else9:                                            ; preds = %merge
  br label %merge10, !dbg !107

merge10:                                          ; preds = %else9
  ret i1 false, !dbg !108

then16:                                           ; preds = %then8
  %task19 = load ptr, ptr %task, align 8, !dbg !109
  %v.i6420 = ptrtoint ptr %task19 to i64, !dbg !109
  %s.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !109
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 1, !dbg !109
  store i64 5, ptr %field22, align 8, !dbg !109
  br label %merge18, !dbg !109

else17:                                           ; preds = %then8
  br label %merge18, !dbg !109

merge18:                                          ; preds = %else17, %then16
  %ifval = phi i64 [ 5, %then16 ], [ 0, %else17 ], !dbg !109
  ret i1 true, !dbg !107
}

define void @bare_task_wake(ptr %0) !dbg !110 {
entry:
  %task = alloca ptr, align 8, !dbg !108
  store ptr %0, ptr %task, align 8, !dbg !108
  %task1 = load ptr, ptr %task, align 8, !dbg !111
  %v.i64 = ptrtoint ptr %task1 to i64, !dbg !111
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !111
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !111
  store i64 1, ptr %field, align 8, !dbg !111
  ret void, !dbg !111
}

define ptr @new_bare_scheduler(ptr %0) !dbg !112 {
entry:
  %config = alloca ptr, align 8, !dbg !111
  store ptr %0, ptr %config, align 8, !dbg !111
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !113
  %config1 = load ptr, ptr %config, align 8, !dbg !113
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !113
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !113
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !113
  %mode = load i64, ptr %field, align 8, !dbg !113
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !113
  store i64 %mode, ptr %field2, align 8, !dbg !113
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !113
  store i64 0, ptr %field3, align 8, !dbg !113
  %call = call i64 @List.new(), !dbg !113
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !113
  store i64 %call, ptr %field4, align 8, !dbg !113
  %call5 = call i64 @List.new(), !dbg !113
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !113
  store i64 %call5, ptr %field6, align 8, !dbg !113
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !113
  store i64 0, ptr %field7, align 8, !dbg !113
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !113
  store i64 0, ptr %field8, align 8, !dbg !113
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !113
  store i64 0, ptr %field9, align 8, !dbg !113
  %config10 = load ptr, ptr %config, align 8, !dbg !113
  %v.i6411 = ptrtoint ptr %config10 to i64, !dbg !113
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !113
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !113
  %max_tasks = load i64, ptr %field13, align 8, !dbg !113
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !113
  store i64 %max_tasks, ptr %field14, align 8, !dbg !113
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !113
  store i64 0, ptr %field15, align 8, !dbg !113
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !113
  store i64 0, ptr %field16, align 8, !dbg !113
  %config17 = load ptr, ptr %config, align 8, !dbg !113
  %v.i6418 = ptrtoint ptr %config17 to i64, !dbg !113
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !113
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 6, !dbg !113
  %enable_watchdog = load i64, ptr %field20, align 8, !dbg !113
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !113
  store i64 %enable_watchdog, ptr %field21, align 8, !dbg !113
  %config22 = load ptr, ptr %config, align 8, !dbg !113
  %v.i6423 = ptrtoint ptr %config22 to i64, !dbg !113
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !113
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 7, !dbg !113
  %watchdog_timeout_ns = load i64, ptr %field25, align 8, !dbg !113
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !113
  store i64 %watchdog_timeout_ns, ptr %field26, align 8, !dbg !113
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !113
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !113
  ret ptr %ret.ptr, !dbg !113
}

declare i64 @List.new()

define i1 @bare_scheduler_start(ptr %0) !dbg !114 {
entry:
  %sched = alloca ptr, align 8, !dbg !113
  store ptr %0, ptr %sched, align 8, !dbg !113
  %sched1 = load ptr, ptr %sched, align 8, !dbg !117
  %v.i64 = ptrtoint ptr %sched1 to i64, !dbg !117
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !117
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !117
  %state = load i64, ptr %field, align 8, !dbg !117
  %a.ptr = inttoptr i64 %state to ptr, !dbg !117
  %call = call ptr @bare_scheduler_state_name(ptr %a.ptr), !dbg !117
  %r.nat = ptrtoint ptr %call to i64, !dbg !117
  %name = alloca i64, align 8, !dbg !117
  store i64 %r.nat, ptr %name, align 8, !dbg !117
    #dbg_declare(ptr %name, !116, !DIExpression(), !118)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !117
  %cond = trunc i64 %streq to i1, !dbg !117
  br i1 %cond, label %then, label %else, !dbg !117

then:                                             ; preds = %entry
  %sched2 = load ptr, ptr %sched, align 8, !dbg !119
  %v.i643 = ptrtoint ptr %sched2 to i64, !dbg !119
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !119
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !119
  store i64 1, ptr %field5, align 8, !dbg !119
  ret i1 true, !dbg !120

else:                                             ; preds = %entry
  br label %merge, !dbg !120

merge:                                            ; preds = %else
  ret i1 false, !dbg !121
}

define internal i64 @bare_task_count_u64(ptr %0) !dbg !122 {
entry:
  %sched = alloca ptr, align 8, !dbg !121
  store ptr %0, ptr %sched, align 8, !dbg !121
  %count = alloca i64, align 8, !dbg !127
  store i64 0, ptr %count, align 8, !dbg !127
    #dbg_declare(ptr %count, !124, !DIExpression(), !128)
  %i = alloca i64, align 8, !dbg !129
  store i64 0, ptr %i, align 8, !dbg !129
    #dbg_declare(ptr %i, !125, !DIExpression(), !130)
  %sched1 = load ptr, ptr %sched, align 8, !dbg !131
  %v.i64 = ptrtoint ptr %sched1 to i64, !dbg !131
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !131
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !131
  %tasks = load i64, ptr %field, align 8, !dbg !131
  %call = call i64 @List.len(i64 %tasks), !dbg !131
  %len = alloca i64, align 8, !dbg !131
  store i64 %call, ptr %len, align 8, !dbg !131
    #dbg_declare(ptr %len, !126, !DIExpression(), !132)
  br label %while.cond, !dbg !133

while.cond:                                       ; preds = %while.body, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !133
  %lt = icmp slt i64 %i2, %call, !dbg !133
  %lt.i64 = zext i1 %lt to i64, !dbg !133
  %cond = trunc i64 %lt.i64 to i1, !dbg !133
  br i1 %cond, label %while.body, label %while.end, !dbg !133

while.body:                                       ; preds = %while.cond
  %count3 = load i64, ptr %count, align 8, !dbg !134
  %add = add i64 %count3, 1, !dbg !134
  store i64 %add, ptr %count, align 8, !dbg !134
  %i4 = load i64, ptr %i, align 8, !dbg !135
  %add5 = add i64 %i4, 1, !dbg !135
  store i64 %add5, ptr %i, align 8, !dbg !135
  br label %while.cond, !dbg !135

while.end:                                        ; preds = %while.cond
  %count6 = load i64, ptr %count, align 8, !dbg !136
  ret i64 %count6, !dbg !136
}

declare i64 @List.len(i64)

define i1 @bare_scheduler_add_task(ptr %0, ptr %1) !dbg !137 {
entry:
  %sched = alloca ptr, align 8, !dbg !136
  store ptr %0, ptr %sched, align 8, !dbg !136
  %task = alloca ptr, align 8, !dbg !136
  store ptr %1, ptr %task, align 8, !dbg !136
  %sched1 = load ptr, ptr %sched, align 8, !dbg !140
  %v.i64 = ptrtoint ptr %sched1 to i64, !dbg !140
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !140
  %call = call i64 @bare_task_count_u64(ptr %a.ptr), !dbg !140
  %count = alloca i64, align 8, !dbg !140
  store i64 %call, ptr %count, align 8, !dbg !140
    #dbg_declare(ptr %count, !139, !DIExpression(), !141)
  %sched2 = load ptr, ptr %sched, align 8, !dbg !140
  %v.i643 = ptrtoint ptr %sched2 to i64, !dbg !140
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !140
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !140
  %max_tasks = load i64, ptr %field, align 8, !dbg !140
  %ge = icmp sge i64 %call, %max_tasks, !dbg !140
  %ge.i64 = zext i1 %ge to i64, !dbg !140
  %cond = trunc i64 %ge.i64 to i1, !dbg !140
  br i1 %cond, label %then, label %else, !dbg !140

then:                                             ; preds = %entry
  ret i1 false, !dbg !142

else:                                             ; preds = %entry
  br label %merge, !dbg !142

merge:                                            ; preds = %else
  %sched4 = load ptr, ptr %sched, align 8, !dbg !142
  %v.i645 = ptrtoint ptr %sched4 to i64, !dbg !142
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !142
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !142
  %tasks = load i64, ptr %field7, align 8, !dbg !142
  %task8 = load ptr, ptr %task, align 8, !dbg !142
  %v.i649 = ptrtoint ptr %task8 to i64, !dbg !142
  %call10 = call i64 @List.push(i64 %tasks, i64 %v.i649), !dbg !142
  ret i1 true, !dbg !143
}

declare i64 @List.push(i64, i64)

define i64 @bare_scheduler_task_count(ptr %0) !dbg !144 {
entry:
  %sched = alloca ptr, align 8, !dbg !143
  store ptr %0, ptr %sched, align 8, !dbg !143
  %sched1 = load ptr, ptr %sched, align 8, !dbg !145
  %v.i64 = ptrtoint ptr %sched1 to i64, !dbg !145
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !145
  %call = call i64 @bare_task_count_u64(ptr %a.ptr), !dbg !145
  ret i64 %call, !dbg !145
}

define void @bare_scheduler_remove_completed(ptr %0) !dbg !146 {
entry:
  %sched = alloca ptr, align 8, !dbg !145
  store ptr %0, ptr %sched, align 8, !dbg !145
  %new_tasks = alloca i64, align 8, !dbg !154
  %call = call i64 @List.new(), !dbg !154
  store i64 %call, ptr %new_tasks, align 8, !dbg !154
    #dbg_declare(ptr %new_tasks, !148, !DIExpression(), !155)
  %new_ready = alloca i64, align 8, !dbg !156
  %call1 = call i64 @List.new(), !dbg !156
  store i64 %call1, ptr %new_ready, align 8, !dbg !156
    #dbg_declare(ptr %new_ready, !149, !DIExpression(), !157)
  %sched2 = load ptr, ptr %sched, align 8, !dbg !158
  %v.i64 = ptrtoint ptr %sched2 to i64, !dbg !158
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !158
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !158
  %tasks = load i64, ptr %field, align 8, !dbg !158
  %call3 = call i64 @List.len(i64 %tasks), !dbg !158
  %len = alloca i64, align 8, !dbg !158
  store i64 %call3, ptr %len, align 8, !dbg !158
    #dbg_declare(ptr %len, !150, !DIExpression(), !159)
  %i = alloca i64, align 8, !dbg !160
  store i64 0, ptr %i, align 8, !dbg !160
    #dbg_declare(ptr %i, !151, !DIExpression(), !161)
  br label %while.cond, !dbg !162

while.cond:                                       ; preds = %merge, %entry
  %i4 = load i64, ptr %i, align 8, !dbg !162
  %lt = icmp slt i64 %i4, %call3, !dbg !162
  %lt.i64 = zext i1 %lt to i64, !dbg !162
  %cond = trunc i64 %lt.i64 to i1, !dbg !162
  br i1 %cond, label %while.body, label %while.end, !dbg !162

while.body:                                       ; preds = %while.cond
  %sched5 = load ptr, ptr %sched, align 8, !dbg !163
  %v.i646 = ptrtoint ptr %sched5 to i64, !dbg !163
  %s.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !163
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 2, !dbg !163
  %tasks9 = load i64, ptr %field8, align 8, !dbg !163
  %i10 = load i64, ptr %i, align 8, !dbg !163
  %idx = call i64 @List.__index(i64 %tasks9, i64 %i10), !dbg !163
  %task = alloca i64, align 8, !dbg !163
  store i64 %idx, ptr %task, align 8, !dbg !163
    #dbg_declare(ptr %task, !152, !DIExpression(), !164)
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !163
  %call11 = call i1 @bare_task_is_terminal(ptr %a.ptr), !dbg !163
  %p.nat = zext i1 %call11 to i64, !dbg !163
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !163
  %not = zext i1 %not.cmp to i64, !dbg !163
  %cond12 = trunc i64 %not to i1, !dbg !163
  br i1 %cond12, label %then, label %else, !dbg !163

while.end:                                        ; preds = %while.cond
  %new_tasks27 = load i64, ptr %new_tasks, align 8, !dbg !165
  %sched28 = load ptr, ptr %sched, align 8, !dbg !165
  %v.i6429 = ptrtoint ptr %sched28 to i64, !dbg !165
  %s.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !165
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 2, !dbg !165
  store i64 %new_tasks27, ptr %field31, align 8, !dbg !165
  %new_ready32 = load i64, ptr %new_ready, align 8, !dbg !166
  %sched33 = load ptr, ptr %sched, align 8, !dbg !166
  %v.i6434 = ptrtoint ptr %sched33 to i64, !dbg !166
  %s.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !166
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 3, !dbg !166
  store i64 %new_ready32, ptr %field36, align 8, !dbg !166
  ret void, !dbg !166

then:                                             ; preds = %while.body
  %new_tasks13 = load i64, ptr %new_tasks, align 8, !dbg !163
  %call14 = call i64 @List.push(i64 %new_tasks13, i64 %idx), !dbg !163
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !167
  %fget = call i64 @BareTimer.__field_get_state(ptr %f.ptr), !dbg !167
  %a.ptr15 = inttoptr i64 %fget to ptr, !dbg !167
  %call16 = call ptr @bare_task_state_name(ptr %a.ptr15), !dbg !167
  %r.nat = ptrtoint ptr %call16 to i64, !dbg !167
  %sname = alloca i64, align 8, !dbg !167
  store i64 %r.nat, ptr %sname, align 8, !dbg !167
    #dbg_declare(ptr %sname, !153, !DIExpression(), !168)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !167
  %cond17 = trunc i64 %streq to i1, !dbg !167
  br i1 %cond17, label %then18, label %else19, !dbg !167

else:                                             ; preds = %while.body
  br label %merge, !dbg !167

merge:                                            ; preds = %else, %merge20
  %ifval25 = phi i64 [ %ifval, %merge20 ], [ 0, %else ], !dbg !167
  %i26 = load i64, ptr %i, align 8, !dbg !169
  %add = add i64 %i26, 1, !dbg !169
  store i64 %add, ptr %i, align 8, !dbg !169
  br label %while.cond, !dbg !169

then18:                                           ; preds = %then
  %new_ready21 = load i64, ptr %new_ready, align 8, !dbg !167
  %f.ptr22 = inttoptr i64 %idx to ptr, !dbg !167
  %fget23 = call i64 @BareTimer.__field_get_id(ptr %f.ptr22), !dbg !167
  %call24 = call i64 @List.push(i64 %new_ready21, i64 %fget23), !dbg !167
  br label %merge20, !dbg !167

else19:                                           ; preds = %then
  br label %merge20, !dbg !167

merge20:                                          ; preds = %else19, %then18
  %ifval = phi i64 [ %call24, %then18 ], [ 0, %else19 ], !dbg !167
  br label %merge, !dbg !167
}

declare i64 @List.__index(i64, i64)

define ptr @bare_scheduler_pick_next(ptr %0) !dbg !170 {
entry:
  %sched = alloca ptr, align 8, !dbg !166
  store ptr %0, ptr %sched, align 8, !dbg !166
  %best_id = alloca i64, align 8, !dbg !180
  store i64 0, ptr %best_id, align 8, !dbg !180
    #dbg_declare(ptr %best_id, !172, !DIExpression(), !181)
  %best_rank = alloca i64, align 8, !dbg !182
  store i64 5, ptr %best_rank, align 8, !dbg !182
    #dbg_declare(ptr %best_rank, !173, !DIExpression(), !183)
  %found = alloca i64, align 8, !dbg !184
  store i64 0, ptr %found, align 8, !dbg !184
    #dbg_declare(ptr %found, !174, !DIExpression(), !185)
  %sched1 = load ptr, ptr %sched, align 8, !dbg !186
  %v.i64 = ptrtoint ptr %sched1 to i64, !dbg !186
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !186
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !186
  %tasks = load i64, ptr %field, align 8, !dbg !186
  %call = call i64 @List.len(i64 %tasks), !dbg !186
  %len = alloca i64, align 8, !dbg !186
  store i64 %call, ptr %len, align 8, !dbg !186
    #dbg_declare(ptr %len, !175, !DIExpression(), !187)
  %i = alloca i64, align 8, !dbg !188
  store i64 0, ptr %i, align 8, !dbg !188
    #dbg_declare(ptr %i, !176, !DIExpression(), !189)
  br label %while.cond, !dbg !190

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !190
  %lt = icmp slt i64 %i2, %call, !dbg !190
  %lt.i64 = zext i1 %lt to i64, !dbg !190
  %cond = trunc i64 %lt.i64 to i1, !dbg !190
  br i1 %cond, label %while.body, label %while.end, !dbg !190

while.body:                                       ; preds = %while.cond
  %sched3 = load ptr, ptr %sched, align 8, !dbg !191
  %v.i644 = ptrtoint ptr %sched3 to i64, !dbg !191
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !191
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !191
  %tasks7 = load i64, ptr %field6, align 8, !dbg !191
  %i8 = load i64, ptr %i, align 8, !dbg !191
  %idx = call i64 @List.__index(i64 %tasks7, i64 %i8), !dbg !191
  %task = alloca i64, align 8, !dbg !191
  store i64 %idx, ptr %task, align 8, !dbg !191
    #dbg_declare(ptr %task, !177, !DIExpression(), !192)
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !193
  %fget = call i64 @BareTimer.__field_get_state(ptr %f.ptr), !dbg !193
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !193
  %call9 = call ptr @bare_task_state_name(ptr %a.ptr), !dbg !193
  %r.nat = ptrtoint ptr %call9 to i64, !dbg !193
  %sname = alloca i64, align 8, !dbg !193
  store i64 %r.nat, ptr %sname, align 8, !dbg !193
    #dbg_declare(ptr %sname, !178, !DIExpression(), !194)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !193
  %cond10 = trunc i64 %streq to i1, !dbg !193
  br i1 %cond10, label %then, label %else, !dbg !193

while.end:                                        ; preds = %while.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !195
  %best_id26 = load i64, ptr %best_id, align 8, !dbg !195
  %field27 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !195
  store i64 %best_id26, ptr %field27, align 8, !dbg !195
  %found28 = load i64, ptr %found, align 8, !dbg !195
  %field29 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !195
  store i64 %found28, ptr %field29, align 8, !dbg !195
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !195
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !195
  ret ptr %ret.ptr, !dbg !195

then:                                             ; preds = %while.body
  %f.ptr11 = inttoptr i64 %idx to ptr, !dbg !196
  %fget12 = call i64 @BareTask.__field_get_priority(ptr %f.ptr11), !dbg !196
  %a.ptr13 = inttoptr i64 %fget12 to ptr, !dbg !196
  %call14 = call i64 @bare_task_priority_rank(ptr %a.ptr13), !dbg !196
  %rank = alloca i64, align 8, !dbg !196
  store i64 %call14, ptr %rank, align 8, !dbg !196
    #dbg_declare(ptr %rank, !179, !DIExpression(), !197)
  %best_rank15 = load i64, ptr %best_rank, align 8, !dbg !196
  %lt16 = icmp slt i64 %call14, %best_rank15, !dbg !196
  %lt.i6417 = zext i1 %lt16 to i64, !dbg !196
  %cond18 = trunc i64 %lt.i6417 to i1, !dbg !196
  br i1 %cond18, label %then19, label %else20, !dbg !196

else:                                             ; preds = %while.body
  br label %merge, !dbg !198

merge:                                            ; preds = %else, %merge21
  %ifval24 = phi i64 [ %ifval, %merge21 ], [ 0, %else ], !dbg !198
  %i25 = load i64, ptr %i, align 8, !dbg !199
  %add = add i64 %i25, 1, !dbg !199
  store i64 %add, ptr %i, align 8, !dbg !199
  br label %while.cond, !dbg !199

then19:                                           ; preds = %then
  %f.ptr22 = inttoptr i64 %idx to ptr, !dbg !200
  %fget23 = call i64 @BareTimer.__field_get_id(ptr %f.ptr22), !dbg !200
  store i64 %fget23, ptr %best_id, align 8, !dbg !200
  store i64 %call14, ptr %best_rank, align 8, !dbg !201
  store i64 1, ptr %found, align 8, !dbg !198
  br label %merge21, !dbg !198

else20:                                           ; preds = %then
  br label %merge21, !dbg !198

merge21:                                          ; preds = %else20, %then19
  %ifval = phi i64 [ 1, %then19 ], [ 0, %else20 ], !dbg !198
  br label %merge, !dbg !198
}

define i64 @bare_scheduler_pick_next_task_id(ptr %0) !dbg !202 {
entry:
  %sched = alloca ptr, align 8, !dbg !195
  store ptr %0, ptr %sched, align 8, !dbg !195
  %sched1 = load ptr, ptr %sched, align 8, !dbg !205
  %v.i64 = ptrtoint ptr %sched1 to i64, !dbg !205
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !205
  %call = call ptr @bare_scheduler_pick_next(ptr %a.ptr), !dbg !205
  %r.nat = ptrtoint ptr %call to i64, !dbg !205
  %result = alloca i64, align 8, !dbg !205
  store i64 %r.nat, ptr %result, align 8, !dbg !205
    #dbg_declare(ptr %result, !204, !DIExpression(), !206)
  %s.ptr = inttoptr i64 %r.nat to ptr, !dbg !207
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !207
  %task_id = load i64, ptr %field, align 8, !dbg !207
  ret i64 %task_id, !dbg !207
}

define i1 @bare_scheduler_has_ready_task(ptr %0) !dbg !208 {
entry:
  %sched = alloca ptr, align 8, !dbg !207
  store ptr %0, ptr %sched, align 8, !dbg !207
  %sched1 = load ptr, ptr %sched, align 8, !dbg !211
  %v.i64 = ptrtoint ptr %sched1 to i64, !dbg !211
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !211
  %call = call ptr @bare_scheduler_pick_next(ptr %a.ptr), !dbg !211
  %r.nat = ptrtoint ptr %call to i64, !dbg !211
  %result = alloca i64, align 8, !dbg !211
  store i64 %r.nat, ptr %result, align 8, !dbg !211
    #dbg_declare(ptr %result, !210, !DIExpression(), !212)
  %s.ptr = inttoptr i64 %r.nat to ptr, !dbg !213
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !213
  %found = load i64, ptr %field, align 8, !dbg !213
  %r.i1 = trunc i64 %found to i1, !dbg !213
  ret i1 %r.i1, !dbg !213
}

define void @bare_scheduler_tick(ptr %0, i64 %1) !dbg !214 {
entry:
  %sched = alloca ptr, align 8, !dbg !213
  store ptr %0, ptr %sched, align 8, !dbg !213
  %now_ns = alloca i64, align 8, !dbg !213
  store i64 %1, ptr %now_ns, align 8, !dbg !213
  %sched1 = load ptr, ptr %sched, align 8, !dbg !224
  %v.i64 = ptrtoint ptr %sched1 to i64, !dbg !224
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !224
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !224
  %tick_count = load i64, ptr %field, align 8, !dbg !224
  %add = add i64 %tick_count, 1, !dbg !224
  %sched2 = load ptr, ptr %sched, align 8, !dbg !224
  %v.i643 = ptrtoint ptr %sched2 to i64, !dbg !224
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !224
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 6, !dbg !224
  store i64 %add, ptr %field5, align 8, !dbg !224
  %sched6 = load ptr, ptr %sched, align 8, !dbg !225
  %v.i647 = ptrtoint ptr %sched6 to i64, !dbg !225
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !225
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 8, !dbg !225
  %total_polls = load i64, ptr %field9, align 8, !dbg !225
  %add10 = add i64 %total_polls, 1, !dbg !225
  %sched11 = load ptr, ptr %sched, align 8, !dbg !225
  %v.i6412 = ptrtoint ptr %sched11 to i64, !dbg !225
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !225
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 8, !dbg !225
  store i64 %add10, ptr %field14, align 8, !dbg !225
  %new_tasks = alloca i64, align 8, !dbg !226
  %call = call i64 @List.new(), !dbg !226
  store i64 %call, ptr %new_tasks, align 8, !dbg !226
    #dbg_declare(ptr %new_tasks, !216, !DIExpression(), !227)
  %new_ready = alloca i64, align 8, !dbg !228
  %call15 = call i64 @List.new(), !dbg !228
  store i64 %call15, ptr %new_ready, align 8, !dbg !228
    #dbg_declare(ptr %new_ready, !217, !DIExpression(), !229)
  %had_ready = alloca i64, align 8, !dbg !230
  store i64 0, ptr %had_ready, align 8, !dbg !230
    #dbg_declare(ptr %had_ready, !218, !DIExpression(), !231)
  %sched16 = load ptr, ptr %sched, align 8, !dbg !232
  %v.i6417 = ptrtoint ptr %sched16 to i64, !dbg !232
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !232
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 2, !dbg !232
  %tasks = load i64, ptr %field19, align 8, !dbg !232
  %call20 = call i64 @List.len(i64 %tasks), !dbg !232
  %len = alloca i64, align 8, !dbg !232
  store i64 %call20, ptr %len, align 8, !dbg !232
    #dbg_declare(ptr %len, !219, !DIExpression(), !233)
  %i = alloca i64, align 8, !dbg !234
  store i64 0, ptr %i, align 8, !dbg !234
    #dbg_declare(ptr %i, !220, !DIExpression(), !235)
  br label %while.cond, !dbg !236

while.cond:                                       ; preds = %merge, %entry
  %i21 = load i64, ptr %i, align 8, !dbg !236
  %lt = icmp slt i64 %i21, %call20, !dbg !236
  %lt.i64 = zext i1 %lt to i64, !dbg !236
  %cond = trunc i64 %lt.i64 to i1, !dbg !236
  br i1 %cond, label %while.body, label %while.end, !dbg !236

while.body:                                       ; preds = %while.cond
  %task = alloca i64, align 8, !dbg !237
  %sched22 = load ptr, ptr %sched, align 8, !dbg !237
  %v.i6423 = ptrtoint ptr %sched22 to i64, !dbg !237
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !237
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 2, !dbg !237
  %tasks26 = load i64, ptr %field25, align 8, !dbg !237
  %i27 = load i64, ptr %i, align 8, !dbg !237
  %idx = call i64 @List.__index(i64 %tasks26, i64 %i27), !dbg !237
  store i64 %idx, ptr %task, align 8, !dbg !237
    #dbg_declare(ptr %task, !221, !DIExpression(), !238)
  %task28 = load i64, ptr %task, align 8, !dbg !237
  %a.ptr = inttoptr i64 %task28 to ptr, !dbg !237
  %call29 = call i1 @bare_task_is_terminal(ptr %a.ptr), !dbg !237
  %p.nat = zext i1 %call29 to i64, !dbg !237
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !237
  %not = zext i1 %not.cmp to i64, !dbg !237
  %cond30 = trunc i64 %not to i1, !dbg !237
  br i1 %cond30, label %then, label %else, !dbg !237

while.end:                                        ; preds = %while.cond
  %new_tasks115 = load i64, ptr %new_tasks, align 8, !dbg !239
  %sched116 = load ptr, ptr %sched, align 8, !dbg !239
  %v.i64117 = ptrtoint ptr %sched116 to i64, !dbg !239
  %s.ptr118 = inttoptr i64 %v.i64117 to ptr, !dbg !239
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr118, i32 0, i32 2, !dbg !239
  store i64 %new_tasks115, ptr %field119, align 8, !dbg !239
  %new_ready120 = load i64, ptr %new_ready, align 8, !dbg !240
  %sched121 = load ptr, ptr %sched, align 8, !dbg !240
  %v.i64122 = ptrtoint ptr %sched121 to i64, !dbg !240
  %s.ptr123 = inttoptr i64 %v.i64122 to ptr, !dbg !240
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr123, i32 0, i32 3, !dbg !240
  store i64 %new_ready120, ptr %field124, align 8, !dbg !240
  %had_ready125 = load i64, ptr %had_ready, align 8, !dbg !240
  %cond126 = trunc i64 %had_ready125 to i1, !dbg !240
  br i1 %cond126, label %then127, label %else128, !dbg !240

then:                                             ; preds = %while.body
  %task31 = load i64, ptr %task, align 8, !dbg !237
  %f.ptr = inttoptr i64 %task31 to ptr, !dbg !237
  %fget = call i64 @BareTask.__field_get_has_deadline(ptr %f.ptr), !dbg !237
  %cond32 = trunc i64 %fget to i1, !dbg !237
  br i1 %cond32, label %then33, label %else34, !dbg !237

else:                                             ; preds = %while.body
  br label %merge, !dbg !241

merge:                                            ; preds = %else, %merge102
  %ifval109 = phi i64 [ %ifval108, %merge102 ], [ 0, %else ], !dbg !241
  %new_tasks110 = load i64, ptr %new_tasks, align 8, !dbg !241
  %task111 = load i64, ptr %task, align 8, !dbg !241
  %call112 = call i64 @List.push(i64 %new_tasks110, i64 %task111), !dbg !241
  %i113 = load i64, ptr %i, align 8, !dbg !242
  %add114 = add i64 %i113, 1, !dbg !242
  store i64 %add114, ptr %i, align 8, !dbg !242
  br label %while.cond, !dbg !242

then33:                                           ; preds = %then
  %task36 = load i64, ptr %task, align 8, !dbg !237
  %now_ns37 = load i64, ptr %now_ns, align 8, !dbg !237
  %a.ptr38 = inttoptr i64 %task36 to ptr, !dbg !237
  %call39 = call i1 @bare_task_check_deadline(ptr %a.ptr38, i64 %now_ns37), !dbg !237
  %p.nat40 = zext i1 %call39 to i64, !dbg !237
  br label %merge35, !dbg !237

else34:                                           ; preds = %then
  br label %merge35, !dbg !237

merge35:                                          ; preds = %else34, %then33
  %ifval = phi i64 [ %p.nat40, %then33 ], [ 0, %else34 ], !dbg !237
  %task41 = load i64, ptr %task, align 8, !dbg !237
  %f.ptr42 = inttoptr i64 %task41 to ptr, !dbg !237
  %fget43 = call i64 @BareTask.__field_get_wake_pending(ptr %f.ptr42), !dbg !237
  %cond44 = trunc i64 %fget43 to i1, !dbg !237
  br i1 %cond44, label %then45, label %else46, !dbg !237

then45:                                           ; preds = %merge35
  %task48 = load i64, ptr %task, align 8, !dbg !243
  %f.ptr49 = inttoptr i64 %task48 to ptr, !dbg !243
  %fget50 = call i64 @BareTimer.__field_get_state(ptr %f.ptr49), !dbg !243
  %a.ptr51 = inttoptr i64 %fget50 to ptr, !dbg !243
  %call52 = call ptr @bare_task_state_name(ptr %a.ptr51), !dbg !243
  %r.nat = ptrtoint ptr %call52 to i64, !dbg !243
  %sname = alloca i64, align 8, !dbg !243
  store i64 %r.nat, ptr %sname, align 8, !dbg !243
    #dbg_declare(ptr %sname, !222, !DIExpression(), !244)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !243
  %cond53 = trunc i64 %streq to i1, !dbg !243
  br i1 %cond53, label %then54, label %else55, !dbg !243

else46:                                           ; preds = %merge35
  br label %merge47, !dbg !245

merge47:                                          ; preds = %else46, %merge56
  %ifval69 = phi i64 [ %ifval68, %merge56 ], [ 0, %else46 ], !dbg !245
  %task70 = load i64, ptr %task, align 8, !dbg !246
  %f.ptr71 = inttoptr i64 %task70 to ptr, !dbg !246
  %fget72 = call i64 @BareTimer.__field_get_state(ptr %f.ptr71), !dbg !246
  %a.ptr73 = inttoptr i64 %fget72 to ptr, !dbg !246
  %call74 = call ptr @bare_task_state_name(ptr %a.ptr73), !dbg !246
  %r.nat75 = ptrtoint ptr %call74 to i64, !dbg !246
  %tname = alloca i64, align 8, !dbg !246
  store i64 %r.nat75, ptr %tname, align 8, !dbg !246
    #dbg_declare(ptr %tname, !223, !DIExpression(), !247)
  %streq76 = call i64 @str_eq(i64 %r.nat75, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !246
  %cond77 = trunc i64 %streq76 to i1, !dbg !246
  br i1 %cond77, label %then78, label %else79, !dbg !246

then54:                                           ; preds = %then45
  %task57 = load i64, ptr %task, align 8, !dbg !243
  %a.ptr58 = inttoptr i64 %task57 to ptr, !dbg !243
  %call59 = call i1 @bare_task_is_terminal(ptr %a.ptr58), !dbg !243
  %p.nat60 = zext i1 %call59 to i64, !dbg !243
  %not.cmp61 = icmp eq i64 %p.nat60, 0, !dbg !243
  %not62 = zext i1 %not.cmp61 to i64, !dbg !243
  %cond63 = trunc i64 %not62 to i1, !dbg !243
  br i1 %cond63, label %then64, label %else65, !dbg !243

else55:                                           ; preds = %then45
  br label %merge56, !dbg !245

merge56:                                          ; preds = %else55, %merge66
  %ifval68 = phi i64 [ %ifval67, %merge66 ], [ 0, %else55 ], !dbg !245
  br label %merge47, !dbg !245

then64:                                           ; preds = %then54
  br label %merge66, !dbg !245

else65:                                           ; preds = %then54
  br label %merge66, !dbg !245

merge66:                                          ; preds = %else65, %then64
  %ifval67 = phi i64 [ 0, %then64 ], [ 0, %else65 ], !dbg !245
  br label %merge56, !dbg !245

then78:                                           ; preds = %merge47
  %new_ready81 = load i64, ptr %new_ready, align 8, !dbg !246
  %task82 = load i64, ptr %task, align 8, !dbg !246
  %f.ptr83 = inttoptr i64 %task82 to ptr, !dbg !246
  %fget84 = call i64 @BareTimer.__field_get_id(ptr %f.ptr83), !dbg !246
  %call85 = call i64 @List.push(i64 %new_ready81, i64 %fget84), !dbg !246
  store i64 1, ptr %had_ready, align 8, !dbg !248
  br label %merge80, !dbg !248

else79:                                           ; preds = %merge47
  br label %merge80, !dbg !248

merge80:                                          ; preds = %else79, %then78
  %ifval86 = phi i64 [ 1, %then78 ], [ 0, %else79 ], !dbg !248
  %streq87 = call i64 @str_eq(i64 %r.nat75, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !248
  %cond88 = trunc i64 %streq87 to i1, !dbg !248
  br i1 %cond88, label %then89, label %else90, !dbg !248

then89:                                           ; preds = %merge80
  %now_ns92 = load i64, ptr %now_ns, align 8, !dbg !249
  %task93 = load i64, ptr %task, align 8, !dbg !250
  %f.ptr94 = inttoptr i64 %task93 to ptr, !dbg !250
  %fget95 = call i64 @BareTask.__field_get_poll_count(ptr %f.ptr94), !dbg !250
  %add96 = add i64 %fget95, 1, !dbg !250
  br label %merge91, !dbg !250

else90:                                           ; preds = %merge80
  br label %merge91, !dbg !250

merge91:                                          ; preds = %else90, %then89
  %ifval97 = phi i64 [ %add96, %then89 ], [ 0, %else90 ], !dbg !250
  %streq98 = call i64 @str_eq(i64 %r.nat75, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !250
  %cond99 = trunc i64 %streq98 to i1, !dbg !250
  br i1 %cond99, label %then100, label %else101, !dbg !250

then100:                                          ; preds = %merge91
  %now_ns103 = load i64, ptr %now_ns, align 8, !dbg !251
  %task104 = load i64, ptr %task, align 8, !dbg !241
  %f.ptr105 = inttoptr i64 %task104 to ptr, !dbg !241
  %fget106 = call i64 @BareTask.__field_get_poll_count(ptr %f.ptr105), !dbg !241
  %add107 = add i64 %fget106, 1, !dbg !241
  br label %merge102, !dbg !241

else101:                                          ; preds = %merge91
  br label %merge102, !dbg !241

merge102:                                         ; preds = %else101, %then100
  %ifval108 = phi i64 [ %add107, %then100 ], [ 0, %else101 ], !dbg !241
  br label %merge, !dbg !241

then127:                                          ; preds = %while.end
  %sched130 = load ptr, ptr %sched, align 8, !dbg !252
  %v.i64131 = ptrtoint ptr %sched130 to i64, !dbg !252
  %s.ptr132 = inttoptr i64 %v.i64131 to ptr, !dbg !252
  %field133 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr132, i32 0, i32 9, !dbg !252
  store i64 0, ptr %field133, align 8, !dbg !252
  br label %merge129, !dbg !252

else128:                                          ; preds = %while.end
  %sched134 = load ptr, ptr %sched, align 8, !dbg !253
  %v.i64135 = ptrtoint ptr %sched134 to i64, !dbg !253
  %s.ptr136 = inttoptr i64 %v.i64135 to ptr, !dbg !253
  %field137 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr136, i32 0, i32 9, !dbg !253
  %idle_polls = load i64, ptr %field137, align 8, !dbg !253
  %add138 = add i64 %idle_polls, 1, !dbg !253
  %sched139 = load ptr, ptr %sched, align 8, !dbg !253
  %v.i64140 = ptrtoint ptr %sched139 to i64, !dbg !253
  %s.ptr141 = inttoptr i64 %v.i64140 to ptr, !dbg !253
  %field142 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr141, i32 0, i32 9, !dbg !253
  store i64 %add138, ptr %field142, align 8, !dbg !253
  br label %merge129, !dbg !253

merge129:                                         ; preds = %else128, %then127
  %ifval143 = phi i64 [ 0, %then127 ], [ %add138, %else128 ], !dbg !253
  ret void, !dbg !253
}

define i64 @bare_scheduler_idle_count(ptr %0) !dbg !254 {
entry:
  %sched = alloca ptr, align 8, !dbg !253
  store ptr %0, ptr %sched, align 8, !dbg !253
  %sched1 = load ptr, ptr %sched, align 8, !dbg !255
  %v.i64 = ptrtoint ptr %sched1 to i64, !dbg !255
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !255
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !255
  %idle_polls = load i64, ptr %field, align 8, !dbg !255
  ret i64 %idle_polls, !dbg !255
}

define i64 @bare_scheduler_tick_count(ptr %0) !dbg !256 {
entry:
  %sched = alloca ptr, align 8, !dbg !255
  store ptr %0, ptr %sched, align 8, !dbg !255
  %sched1 = load ptr, ptr %sched, align 8, !dbg !257
  %v.i64 = ptrtoint ptr %sched1 to i64, !dbg !257
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !257
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !257
  %tick_count = load i64, ptr %field, align 8, !dbg !257
  ret i64 %tick_count, !dbg !257
}

define i64 @bare_scheduler_total_polls(ptr %0) !dbg !258 {
entry:
  %sched = alloca ptr, align 8, !dbg !257
  store ptr %0, ptr %sched, align 8, !dbg !257
  %sched1 = load ptr, ptr %sched, align 8, !dbg !259
  %v.i64 = ptrtoint ptr %sched1 to i64, !dbg !259
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !259
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !259
  %total_polls = load i64, ptr %field, align 8, !dbg !259
  ret i64 %total_polls, !dbg !259
}

define void @bare_scheduler_configure_watchdog(ptr %0, i1 %1, i64 %2) !dbg !260 {
entry:
  %sched = alloca ptr, align 8, !dbg !259
  store ptr %0, ptr %sched, align 8, !dbg !259
  %enable_watchdog = alloca i64, align 8, !dbg !259
  %p.nat = zext i1 %1 to i64, !dbg !259
  store i64 %p.nat, ptr %enable_watchdog, align 8, !dbg !259
  %timeout_polls = alloca i64, align 8, !dbg !259
  store i64 %2, ptr %timeout_polls, align 8, !dbg !259
  %enable_watchdog1 = load i64, ptr %enable_watchdog, align 8, !dbg !261
  %sched2 = load ptr, ptr %sched, align 8, !dbg !261
  %v.i64 = ptrtoint ptr %sched2 to i64, !dbg !261
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !261
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !261
  store i64 %enable_watchdog1, ptr %field, align 8, !dbg !261
  %timeout_polls3 = load i64, ptr %timeout_polls, align 8, !dbg !262
  %sched4 = load ptr, ptr %sched, align 8, !dbg !262
  %v.i645 = ptrtoint ptr %sched4 to i64, !dbg !262
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !262
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 11, !dbg !262
  store i64 %timeout_polls3, ptr %field7, align 8, !dbg !262
  ret void, !dbg !262
}

define i1 @bare_scheduler_watchdog_triggered(ptr %0) !dbg !263 {
entry:
  %sched = alloca ptr, align 8, !dbg !262
  store ptr %0, ptr %sched, align 8, !dbg !262
  %sched1 = load ptr, ptr %sched, align 8, !dbg !262
  %v.i64 = ptrtoint ptr %sched1 to i64, !dbg !262
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !262
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !262
  %enable_watchdog = load i64, ptr %field, align 8, !dbg !262
  %not.cmp = icmp eq i64 %enable_watchdog, 0, !dbg !262
  %not = zext i1 %not.cmp to i64, !dbg !262
  %cond = trunc i64 %not to i1, !dbg !262
  br i1 %cond, label %then, label %else, !dbg !262

then:                                             ; preds = %entry
  ret i1 false, !dbg !264

else:                                             ; preds = %entry
  br label %merge, !dbg !264

merge:                                            ; preds = %else
  %sched2 = load ptr, ptr %sched, align 8, !dbg !264
  %v.i643 = ptrtoint ptr %sched2 to i64, !dbg !264
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !264
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 11, !dbg !264
  %watchdog_timeout_polls = load i64, ptr %field5, align 8, !dbg !264
  %eq = icmp eq i64 %watchdog_timeout_polls, 0, !dbg !264
  %eq.i64 = zext i1 %eq to i64, !dbg !264
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !264
  br i1 %cond6, label %then7, label %else8, !dbg !264

then7:                                            ; preds = %merge
  ret i1 false, !dbg !265

else8:                                            ; preds = %merge
  br label %merge9, !dbg !265

merge9:                                           ; preds = %else8
  %sched10 = load ptr, ptr %sched, align 8, !dbg !266
  %v.i6411 = ptrtoint ptr %sched10 to i64, !dbg !266
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !266
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 9, !dbg !266
  %idle_polls = load i64, ptr %field13, align 8, !dbg !266
  %sched14 = load ptr, ptr %sched, align 8, !dbg !266
  %v.i6415 = ptrtoint ptr %sched14 to i64, !dbg !266
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !266
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 11, !dbg !266
  %watchdog_timeout_polls18 = load i64, ptr %field17, align 8, !dbg !266
  %gt = icmp sgt i64 %idle_polls, %watchdog_timeout_polls18, !dbg !266
  %gt.i64 = zext i1 %gt to i64, !dbg !266
  %r.i1 = trunc i64 %gt.i64 to i1, !dbg !266
  ret i1 %r.i1, !dbg !266
}

define void @bare_scheduler_suspend(ptr %0) !dbg !267 {
entry:
  %sched = alloca ptr, align 8, !dbg !266
  store ptr %0, ptr %sched, align 8, !dbg !266
  %sched1 = load ptr, ptr %sched, align 8, !dbg !270
  %v.i64 = ptrtoint ptr %sched1 to i64, !dbg !270
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !270
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !270
  %state = load i64, ptr %field, align 8, !dbg !270
  %a.ptr = inttoptr i64 %state to ptr, !dbg !270
  %call = call ptr @bare_scheduler_state_name(ptr %a.ptr), !dbg !270
  %r.nat = ptrtoint ptr %call to i64, !dbg !270
  %name = alloca i64, align 8, !dbg !270
  store i64 %r.nat, ptr %name, align 8, !dbg !270
    #dbg_declare(ptr %name, !269, !DIExpression(), !271)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !270
  %cond = trunc i64 %streq to i1, !dbg !270
  br i1 %cond, label %then, label %else, !dbg !270

then:                                             ; preds = %entry
  %sched2 = load ptr, ptr %sched, align 8, !dbg !272
  %v.i643 = ptrtoint ptr %sched2 to i64, !dbg !272
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !272
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !272
  store i64 2, ptr %field5, align 8, !dbg !272
  br label %merge, !dbg !272

else:                                             ; preds = %entry
  br label %merge, !dbg !272

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 2, %then ], [ 0, %else ], !dbg !272
  ret void, !dbg !272
}

define void @bare_scheduler_shutdown(ptr %0) !dbg !273 {
entry:
  %sched = alloca ptr, align 8, !dbg !272
  store ptr %0, ptr %sched, align 8, !dbg !272
  %sched1 = load ptr, ptr %sched, align 8, !dbg !274
  %v.i64 = ptrtoint ptr %sched1 to i64, !dbg !274
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !274
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !274
  store i64 3, ptr %field, align 8, !dbg !274
  ret void, !dbg !274
}

define ptr @new_bare_timer(i64 %0, i64 %1) !dbg !275 {
entry:
  %id = alloca i64, align 8, !dbg !274
  store i64 %0, ptr %id, align 8, !dbg !274
  %deadline_ns = alloca i64, align 8, !dbg !274
  store i64 %1, ptr %deadline_ns, align 8, !dbg !274
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !276
  %id1 = load i64, ptr %id, align 8, !dbg !276
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !276
  store i64 %id1, ptr %field, align 8, !dbg !276
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !276
  store i64 0, ptr %field2, align 8, !dbg !276
  %deadline_ns3 = load i64, ptr %deadline_ns, align 8, !dbg !276
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !276
  store i64 %deadline_ns3, ptr %field4, align 8, !dbg !276
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !276
  store i64 0, ptr %field5, align 8, !dbg !276
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !276
  store i64 0, ptr %field6, align 8, !dbg !276
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !276
  store i64 0, ptr %field7, align 8, !dbg !276
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !276
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !276
  ret ptr %ret.ptr, !dbg !276
}

define i1 @bare_timer_arm(ptr %0) !dbg !277 {
entry:
  %timer = alloca ptr, align 8, !dbg !276
  store ptr %0, ptr %timer, align 8, !dbg !276
  %timer1 = load ptr, ptr %timer, align 8, !dbg !280
  %v.i64 = ptrtoint ptr %timer1 to i64, !dbg !280
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !280
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !280
  %state = load i64, ptr %field, align 8, !dbg !280
  %a.ptr = inttoptr i64 %state to ptr, !dbg !280
  %call = call ptr @bare_timer_state_name(ptr %a.ptr), !dbg !280
  %r.nat = ptrtoint ptr %call to i64, !dbg !280
  %name = alloca i64, align 8, !dbg !280
  store i64 %r.nat, ptr %name, align 8, !dbg !280
    #dbg_declare(ptr %name, !279, !DIExpression(), !281)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !280
  %cond = trunc i64 %streq to i1, !dbg !280
  br i1 %cond, label %then, label %else, !dbg !280

then:                                             ; preds = %entry
  %timer2 = load ptr, ptr %timer, align 8, !dbg !282
  %v.i643 = ptrtoint ptr %timer2 to i64, !dbg !282
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !282
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !282
  store i64 1, ptr %field5, align 8, !dbg !282
  ret i1 true, !dbg !283

else:                                             ; preds = %entry
  br label %merge, !dbg !283

merge:                                            ; preds = %else
  ret i1 false, !dbg !284
}

define i1 @bare_timer_check(ptr %0, i64 %1) !dbg !285 {
entry:
  %timer = alloca ptr, align 8, !dbg !284
  store ptr %0, ptr %timer, align 8, !dbg !284
  %now_ns = alloca i64, align 8, !dbg !284
  store i64 %1, ptr %now_ns, align 8, !dbg !284
  %timer1 = load ptr, ptr %timer, align 8, !dbg !288
  %v.i64 = ptrtoint ptr %timer1 to i64, !dbg !288
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !288
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !288
  %state = load i64, ptr %field, align 8, !dbg !288
  %a.ptr = inttoptr i64 %state to ptr, !dbg !288
  %call = call ptr @bare_timer_state_name(ptr %a.ptr), !dbg !288
  %r.nat = ptrtoint ptr %call to i64, !dbg !288
  %name = alloca i64, align 8, !dbg !288
  store i64 %r.nat, ptr %name, align 8, !dbg !288
    #dbg_declare(ptr %name, !287, !DIExpression(), !289)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !288
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !288
  %strne = zext i1 %strne.cmp to i64, !dbg !288
  %cond = trunc i64 %strne to i1, !dbg !288
  br i1 %cond, label %then, label %else, !dbg !288

then:                                             ; preds = %entry
  ret i1 false, !dbg !290

else:                                             ; preds = %entry
  br label %merge, !dbg !290

merge:                                            ; preds = %else
  %now_ns2 = load i64, ptr %now_ns, align 8, !dbg !290
  %timer3 = load ptr, ptr %timer, align 8, !dbg !290
  %v.i644 = ptrtoint ptr %timer3 to i64, !dbg !290
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !290
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !290
  %deadline_ns = load i64, ptr %field6, align 8, !dbg !290
  %ge = icmp sge i64 %now_ns2, %deadline_ns, !dbg !290
  %ge.i64 = zext i1 %ge to i64, !dbg !290
  %cond7 = trunc i64 %ge.i64 to i1, !dbg !290
  br i1 %cond7, label %then8, label %else9, !dbg !290

then8:                                            ; preds = %merge
  %timer11 = load ptr, ptr %timer, align 8, !dbg !290
  %v.i6412 = ptrtoint ptr %timer11 to i64, !dbg !290
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !290
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 4, !dbg !290
  %is_periodic = load i64, ptr %field14, align 8, !dbg !290
  %cond15 = trunc i64 %is_periodic to i1, !dbg !290
  br i1 %cond15, label %then16, label %else17, !dbg !290

else9:                                            ; preds = %merge
  br label %merge10, !dbg !291

merge10:                                          ; preds = %else9
  ret i1 false, !dbg !292

then16:                                           ; preds = %then8
  %timer19 = load ptr, ptr %timer, align 8, !dbg !293
  %v.i6420 = ptrtoint ptr %timer19 to i64, !dbg !293
  %s.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !293
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !293
  %deadline_ns23 = load i64, ptr %field22, align 8, !dbg !293
  %timer24 = load ptr, ptr %timer, align 8, !dbg !293
  %v.i6425 = ptrtoint ptr %timer24 to i64, !dbg !293
  %s.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !293
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 3, !dbg !293
  %period_ns = load i64, ptr %field27, align 8, !dbg !293
  %add = add i64 %deadline_ns23, %period_ns, !dbg !293
  %timer28 = load ptr, ptr %timer, align 8, !dbg !293
  %v.i6429 = ptrtoint ptr %timer28 to i64, !dbg !293
  %s.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !293
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 2, !dbg !293
  store i64 %add, ptr %field31, align 8, !dbg !293
  br label %merge18, !dbg !293

else17:                                           ; preds = %then8
  %timer32 = load ptr, ptr %timer, align 8, !dbg !294
  %v.i6433 = ptrtoint ptr %timer32 to i64, !dbg !294
  %s.ptr34 = inttoptr i64 %v.i6433 to ptr, !dbg !294
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 1, !dbg !294
  store i64 2, ptr %field35, align 8, !dbg !294
  br label %merge18, !dbg !294

merge18:                                          ; preds = %else17, %then16
  %ifval = phi i64 [ %add, %then16 ], [ 2, %else17 ], !dbg !294
  ret i1 true, !dbg !291
}

define i1 @bare_timer_cancel(ptr %0) !dbg !295 {
entry:
  %timer = alloca ptr, align 8, !dbg !292
  store ptr %0, ptr %timer, align 8, !dbg !292
  %timer1 = load ptr, ptr %timer, align 8, !dbg !298
  %v.i64 = ptrtoint ptr %timer1 to i64, !dbg !298
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !298
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !298
  %state = load i64, ptr %field, align 8, !dbg !298
  %a.ptr = inttoptr i64 %state to ptr, !dbg !298
  %call = call ptr @bare_timer_state_name(ptr %a.ptr), !dbg !298
  %r.nat = ptrtoint ptr %call to i64, !dbg !298
  %name = alloca i64, align 8, !dbg !298
  store i64 %r.nat, ptr %name, align 8, !dbg !298
    #dbg_declare(ptr %name, !297, !DIExpression(), !299)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !298
  %cond = trunc i64 %streq to i1, !dbg !298
  br i1 %cond, label %then, label %else, !dbg !298

then:                                             ; preds = %entry
  %timer2 = load ptr, ptr %timer, align 8, !dbg !300
  %v.i643 = ptrtoint ptr %timer2 to i64, !dbg !300
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !300
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !300
  store i64 3, ptr %field5, align 8, !dbg !300
  ret i1 true, !dbg !301

else:                                             ; preds = %entry
  br label %merge, !dbg !301

merge:                                            ; preds = %else
  ret i1 false, !dbg !302
}

define i64 @bare_timer_state(ptr %0) !dbg !303 {
entry:
  %timer = alloca ptr, align 8, !dbg !302
  store ptr %0, ptr %timer, align 8, !dbg !302
  %timer1 = load ptr, ptr %timer, align 8, !dbg !304
  %v.i64 = ptrtoint ptr %timer1 to i64, !dbg !304
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !304
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !304
  %state = load i64, ptr %field, align 8, !dbg !304
  ret i64 %state, !dbg !304
}

define ptr @new_bare_timer_wheel() !dbg !305 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !306
  %call = call i64 @List.new(), !dbg !306
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !306
  store i64 %call, ptr %field, align 8, !dbg !306
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !306
  store i64 0, ptr %field1, align 8, !dbg !306
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !306
  store i64 0, ptr %field2, align 8, !dbg !306
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !306
  store i64 0, ptr %field3, align 8, !dbg !306
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !306
  store i64 0, ptr %field4, align 8, !dbg !306
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !306
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !306
  ret ptr %ret.ptr, !dbg !306
}

define void @bare_timer_wheel_add(ptr %0, ptr %1) !dbg !307 {
entry:
  %wheel = alloca ptr, align 8, !dbg !306
  store ptr %0, ptr %wheel, align 8, !dbg !306
  %timer = alloca ptr, align 8, !dbg !306
  store ptr %1, ptr %timer, align 8, !dbg !306
  %timer1 = load ptr, ptr %timer, align 8, !dbg !310
  %v.i64 = ptrtoint ptr %timer1 to i64, !dbg !310
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !310
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !310
  %state = load i64, ptr %field, align 8, !dbg !310
  %a.ptr = inttoptr i64 %state to ptr, !dbg !310
  %call = call ptr @bare_timer_state_name(ptr %a.ptr), !dbg !310
  %r.nat = ptrtoint ptr %call to i64, !dbg !310
  %name = alloca i64, align 8, !dbg !310
  store i64 %r.nat, ptr %name, align 8, !dbg !310
    #dbg_declare(ptr %name, !309, !DIExpression(), !311)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !310
  %cond = trunc i64 %streq to i1, !dbg !310
  br i1 %cond, label %then, label %else, !dbg !310

then:                                             ; preds = %entry
  %wheel2 = load ptr, ptr %wheel, align 8, !dbg !312
  %v.i643 = ptrtoint ptr %wheel2 to i64, !dbg !312
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !312
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !312
  %active_count = load i64, ptr %field5, align 8, !dbg !312
  %add = add i64 %active_count, 1, !dbg !312
  %wheel6 = load ptr, ptr %wheel, align 8, !dbg !312
  %v.i647 = ptrtoint ptr %wheel6 to i64, !dbg !312
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !312
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !312
  store i64 %add, ptr %field9, align 8, !dbg !312
  %wheel10 = load ptr, ptr %wheel, align 8, !dbg !312
  %v.i6411 = ptrtoint ptr %wheel10 to i64, !dbg !312
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !312
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 4, !dbg !312
  %has_pending = load i64, ptr %field13, align 8, !dbg !312
  %not.cmp = icmp eq i64 %has_pending, 0, !dbg !312
  %not = zext i1 %not.cmp to i64, !dbg !312
  %cond14 = trunc i64 %not to i1, !dbg !312
  br i1 %cond14, label %then15, label %else16, !dbg !312

else:                                             ; preds = %entry
  br label %merge, !dbg !313

merge:                                            ; preds = %else, %merge17
  %ifval53 = phi i64 [ %ifval52, %merge17 ], [ 0, %else ], !dbg !313
  %wheel54 = load ptr, ptr %wheel, align 8, !dbg !313
  %v.i6455 = ptrtoint ptr %wheel54 to i64, !dbg !313
  %s.ptr56 = inttoptr i64 %v.i6455 to ptr, !dbg !313
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 0, !dbg !313
  %timers = load i64, ptr %field57, align 8, !dbg !313
  %timer58 = load ptr, ptr %timer, align 8, !dbg !313
  %v.i6459 = ptrtoint ptr %timer58 to i64, !dbg !313
  %call60 = call i64 @List.push(i64 %timers, i64 %v.i6459), !dbg !313
  ret void, !dbg !313

then15:                                           ; preds = %then
  %timer18 = load ptr, ptr %timer, align 8, !dbg !314
  %v.i6419 = ptrtoint ptr %timer18 to i64, !dbg !314
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !314
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 2, !dbg !314
  %deadline_ns = load i64, ptr %field21, align 8, !dbg !314
  %wheel22 = load ptr, ptr %wheel, align 8, !dbg !314
  %v.i6423 = ptrtoint ptr %wheel22 to i64, !dbg !314
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !314
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 3, !dbg !314
  store i64 %deadline_ns, ptr %field25, align 8, !dbg !314
  %wheel26 = load ptr, ptr %wheel, align 8, !dbg !315
  %v.i6427 = ptrtoint ptr %wheel26 to i64, !dbg !315
  %s.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !315
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 4, !dbg !315
  store i64 1, ptr %field29, align 8, !dbg !315
  br label %merge17, !dbg !315

else16:                                           ; preds = %then
  %timer30 = load ptr, ptr %timer, align 8, !dbg !315
  %v.i6431 = ptrtoint ptr %timer30 to i64, !dbg !315
  %s.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !315
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 2, !dbg !315
  %deadline_ns34 = load i64, ptr %field33, align 8, !dbg !315
  %wheel35 = load ptr, ptr %wheel, align 8, !dbg !315
  %v.i6436 = ptrtoint ptr %wheel35 to i64, !dbg !315
  %s.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !315
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 3, !dbg !315
  %next_expiry_ns = load i64, ptr %field38, align 8, !dbg !315
  %lt = icmp slt i64 %deadline_ns34, %next_expiry_ns, !dbg !315
  %lt.i64 = zext i1 %lt to i64, !dbg !315
  %cond39 = trunc i64 %lt.i64 to i1, !dbg !315
  br i1 %cond39, label %then40, label %else41, !dbg !315

merge17:                                          ; preds = %merge42, %then15
  %ifval52 = phi i64 [ 1, %then15 ], [ %ifval, %merge42 ], !dbg !313
  br label %merge, !dbg !313

then40:                                           ; preds = %else16
  %timer43 = load ptr, ptr %timer, align 8, !dbg !313
  %v.i6444 = ptrtoint ptr %timer43 to i64, !dbg !313
  %s.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !313
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 2, !dbg !313
  %deadline_ns47 = load i64, ptr %field46, align 8, !dbg !313
  %wheel48 = load ptr, ptr %wheel, align 8, !dbg !313
  %v.i6449 = ptrtoint ptr %wheel48 to i64, !dbg !313
  %s.ptr50 = inttoptr i64 %v.i6449 to ptr, !dbg !313
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 3, !dbg !313
  store i64 %deadline_ns47, ptr %field51, align 8, !dbg !313
  br label %merge42, !dbg !313

else41:                                           ; preds = %else16
  br label %merge42, !dbg !313

merge42:                                          ; preds = %else41, %then40
  %ifval = phi i64 [ %deadline_ns47, %then40 ], [ 0, %else41 ], !dbg !313
  br label %merge17, !dbg !313
}

define i64 @bare_timer_wheel_tick(ptr %0, i64 %1) !dbg !316 {
entry:
  %wheel = alloca ptr, align 8, !dbg !313
  store ptr %0, ptr %wheel, align 8, !dbg !313
  %now_ns = alloca i64, align 8, !dbg !313
  store i64 %1, ptr %now_ns, align 8, !dbg !313
  %now_ns1 = load i64, ptr %now_ns, align 8, !dbg !328
  %wheel2 = load ptr, ptr %wheel, align 8, !dbg !328
  %v.i64 = ptrtoint ptr %wheel2 to i64, !dbg !328
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !328
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !328
  store i64 %now_ns1, ptr %field, align 8, !dbg !328
  %expired_count = alloca i64, align 8, !dbg !329
  store i64 0, ptr %expired_count, align 8, !dbg !329
    #dbg_declare(ptr %expired_count, !318, !DIExpression(), !330)
  %new_timers = alloca i64, align 8, !dbg !331
  %call = call i64 @List.new(), !dbg !331
  store i64 %call, ptr %new_timers, align 8, !dbg !331
    #dbg_declare(ptr %new_timers, !319, !DIExpression(), !332)
  %new_active = alloca i64, align 8, !dbg !333
  store i64 0, ptr %new_active, align 8, !dbg !333
    #dbg_declare(ptr %new_active, !320, !DIExpression(), !334)
  %new_next = alloca i64, align 8, !dbg !335
  store i64 0, ptr %new_next, align 8, !dbg !335
    #dbg_declare(ptr %new_next, !321, !DIExpression(), !336)
  %has_next = alloca i64, align 8, !dbg !337
  store i64 0, ptr %has_next, align 8, !dbg !337
    #dbg_declare(ptr %has_next, !322, !DIExpression(), !338)
  %wheel3 = load ptr, ptr %wheel, align 8, !dbg !339
  %v.i644 = ptrtoint ptr %wheel3 to i64, !dbg !339
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !339
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !339
  %timers = load i64, ptr %field6, align 8, !dbg !339
  %call7 = call i64 @List.len(i64 %timers), !dbg !339
  %len = alloca i64, align 8, !dbg !339
  store i64 %call7, ptr %len, align 8, !dbg !339
    #dbg_declare(ptr %len, !323, !DIExpression(), !340)
  %i = alloca i64, align 8, !dbg !341
  store i64 0, ptr %i, align 8, !dbg !341
    #dbg_declare(ptr %i, !324, !DIExpression(), !342)
  br label %while.cond, !dbg !343

while.cond:                                       ; preds = %merge26, %entry
  %i8 = load i64, ptr %i, align 8, !dbg !343
  %lt = icmp slt i64 %i8, %call7, !dbg !343
  %lt.i64 = zext i1 %lt to i64, !dbg !343
  %cond = trunc i64 %lt.i64 to i1, !dbg !343
  br i1 %cond, label %while.body, label %while.end, !dbg !343

while.body:                                       ; preds = %while.cond
  %timer = alloca i64, align 8, !dbg !344
  %wheel9 = load ptr, ptr %wheel, align 8, !dbg !344
  %v.i6410 = ptrtoint ptr %wheel9 to i64, !dbg !344
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !344
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !344
  %timers13 = load i64, ptr %field12, align 8, !dbg !344
  %i14 = load i64, ptr %i, align 8, !dbg !344
  %idx = call i64 @List.__index(i64 %timers13, i64 %i14), !dbg !344
  store i64 %idx, ptr %timer, align 8, !dbg !344
    #dbg_declare(ptr %timer, !325, !DIExpression(), !345)
  %timer15 = load i64, ptr %timer, align 8, !dbg !346
  %now_ns16 = load i64, ptr %now_ns, align 8, !dbg !346
  %a.ptr = inttoptr i64 %timer15 to ptr, !dbg !346
  %call17 = call i1 @bare_timer_check(ptr %a.ptr, i64 %now_ns16), !dbg !346
  %p.nat = zext i1 %call17 to i64, !dbg !346
  %checked = alloca i64, align 8, !dbg !346
  store i64 %p.nat, ptr %checked, align 8, !dbg !346
    #dbg_declare(ptr %checked, !326, !DIExpression(), !347)
  %cond18 = trunc i64 %p.nat to i1, !dbg !346
  br i1 %cond18, label %then, label %else, !dbg !346

while.end:                                        ; preds = %while.cond
  %new_timers58 = load i64, ptr %new_timers, align 8, !dbg !348
  %wheel59 = load ptr, ptr %wheel, align 8, !dbg !348
  %v.i6460 = ptrtoint ptr %wheel59 to i64, !dbg !348
  %s.ptr61 = inttoptr i64 %v.i6460 to ptr, !dbg !348
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 0, !dbg !348
  store i64 %new_timers58, ptr %field62, align 8, !dbg !348
  %new_active63 = load i64, ptr %new_active, align 8, !dbg !349
  %wheel64 = load ptr, ptr %wheel, align 8, !dbg !349
  %v.i6465 = ptrtoint ptr %wheel64 to i64, !dbg !349
  %s.ptr66 = inttoptr i64 %v.i6465 to ptr, !dbg !349
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 1, !dbg !349
  store i64 %new_active63, ptr %field67, align 8, !dbg !349
  %new_next68 = load i64, ptr %new_next, align 8, !dbg !350
  %wheel69 = load ptr, ptr %wheel, align 8, !dbg !350
  %v.i6470 = ptrtoint ptr %wheel69 to i64, !dbg !350
  %s.ptr71 = inttoptr i64 %v.i6470 to ptr, !dbg !350
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 3, !dbg !350
  store i64 %new_next68, ptr %field72, align 8, !dbg !350
  %has_next73 = load i64, ptr %has_next, align 8, !dbg !351
  %wheel74 = load ptr, ptr %wheel, align 8, !dbg !351
  %v.i6475 = ptrtoint ptr %wheel74 to i64, !dbg !351
  %s.ptr76 = inttoptr i64 %v.i6475 to ptr, !dbg !351
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 4, !dbg !351
  store i64 %has_next73, ptr %field77, align 8, !dbg !351
  %expired_count78 = load i64, ptr %expired_count, align 8, !dbg !352
  ret i64 %expired_count78, !dbg !352

then:                                             ; preds = %while.body
  %expired_count19 = load i64, ptr %expired_count, align 8, !dbg !353
  %add = add i64 %expired_count19, 1, !dbg !353
  store i64 %add, ptr %expired_count, align 8, !dbg !353
  br label %merge, !dbg !353

else:                                             ; preds = %while.body
  br label %merge, !dbg !353

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !353
  %timer20 = load i64, ptr %timer, align 8, !dbg !354
  %f.ptr = inttoptr i64 %timer20 to ptr, !dbg !354
  %fget = call i64 @BareTimer.__field_get_state(ptr %f.ptr), !dbg !354
  %a.ptr21 = inttoptr i64 %fget to ptr, !dbg !354
  %call22 = call ptr @bare_timer_state_name(ptr %a.ptr21), !dbg !354
  %r.nat = ptrtoint ptr %call22 to i64, !dbg !354
  %tname = alloca i64, align 8, !dbg !354
  store i64 %r.nat, ptr %tname, align 8, !dbg !354
    #dbg_declare(ptr %tname, !327, !DIExpression(), !355)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !354
  %cond23 = trunc i64 %streq to i1, !dbg !354
  br i1 %cond23, label %then24, label %else25, !dbg !354

then24:                                           ; preds = %merge
  %new_active27 = load i64, ptr %new_active, align 8, !dbg !356
  %add28 = add i64 %new_active27, 1, !dbg !356
  store i64 %add28, ptr %new_active, align 8, !dbg !356
  %has_next29 = load i64, ptr %has_next, align 8, !dbg !356
  %not.cmp = icmp eq i64 %has_next29, 0, !dbg !356
  %not = zext i1 %not.cmp to i64, !dbg !356
  %cond30 = trunc i64 %not to i1, !dbg !356
  br i1 %cond30, label %then31, label %else32, !dbg !356

else25:                                           ; preds = %merge
  br label %merge26, !dbg !357

merge26:                                          ; preds = %else25, %merge33
  %ifval52 = phi i64 [ %ifval51, %merge33 ], [ 0, %else25 ], !dbg !357
  %new_timers53 = load i64, ptr %new_timers, align 8, !dbg !357
  %timer54 = load i64, ptr %timer, align 8, !dbg !357
  %call55 = call i64 @List.push(i64 %new_timers53, i64 %timer54), !dbg !357
  %i56 = load i64, ptr %i, align 8, !dbg !358
  %add57 = add i64 %i56, 1, !dbg !358
  store i64 %add57, ptr %i, align 8, !dbg !358
  br label %while.cond, !dbg !358

then31:                                           ; preds = %then24
  %timer34 = load i64, ptr %timer, align 8, !dbg !359
  %f.ptr35 = inttoptr i64 %timer34 to ptr, !dbg !359
  %fget36 = call i64 @BareTimer.__field_get_deadline_ns(ptr %f.ptr35), !dbg !359
  store i64 %fget36, ptr %new_next, align 8, !dbg !359
  store i64 1, ptr %has_next, align 8, !dbg !360
  br label %merge33, !dbg !360

else32:                                           ; preds = %then24
  %timer37 = load i64, ptr %timer, align 8, !dbg !360
  %f.ptr38 = inttoptr i64 %timer37 to ptr, !dbg !360
  %fget39 = call i64 @BareTimer.__field_get_deadline_ns(ptr %f.ptr38), !dbg !360
  %new_next40 = load i64, ptr %new_next, align 8, !dbg !360
  %lt41 = icmp slt i64 %fget39, %new_next40, !dbg !360
  %lt.i6442 = zext i1 %lt41 to i64, !dbg !360
  %cond43 = trunc i64 %lt.i6442 to i1, !dbg !360
  br i1 %cond43, label %then44, label %else45, !dbg !360

merge33:                                          ; preds = %merge46, %then31
  %ifval51 = phi i64 [ 1, %then31 ], [ %ifval50, %merge46 ], !dbg !357
  br label %merge26, !dbg !357

then44:                                           ; preds = %else32
  %timer47 = load i64, ptr %timer, align 8, !dbg !357
  %f.ptr48 = inttoptr i64 %timer47 to ptr, !dbg !357
  %fget49 = call i64 @BareTimer.__field_get_deadline_ns(ptr %f.ptr48), !dbg !357
  store i64 %fget49, ptr %new_next, align 8, !dbg !357
  br label %merge46, !dbg !357

else45:                                           ; preds = %else32
  br label %merge46, !dbg !357

merge46:                                          ; preds = %else45, %then44
  %ifval50 = phi i64 [ %fget49, %then44 ], [ 0, %else45 ], !dbg !357
  br label %merge33, !dbg !357
}

define i64 @bare_timer_wheel_next_deadline(ptr %0) !dbg !361 {
entry:
  %wheel = alloca ptr, align 8, !dbg !352
  store ptr %0, ptr %wheel, align 8, !dbg !352
  %wheel1 = load ptr, ptr %wheel, align 8, !dbg !362
  %v.i64 = ptrtoint ptr %wheel1 to i64, !dbg !362
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !362
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !362
  %next_expiry_ns = load i64, ptr %field, align 8, !dbg !362
  ret i64 %next_expiry_ns, !dbg !362
}

define i64 @bare_timer_wheel_active_count(ptr %0) !dbg !363 {
entry:
  %wheel = alloca ptr, align 8, !dbg !362
  store ptr %0, ptr %wheel, align 8, !dbg !362
  %wheel1 = load ptr, ptr %wheel, align 8, !dbg !364
  %v.i64 = ptrtoint ptr %wheel1 to i64, !dbg !364
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !364
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !364
  %active_count = load i64, ptr %field, align 8, !dbg !364
  ret i64 %active_count, !dbg !364
}

define i1 @bare_timer_wheel_has_pending(ptr %0) !dbg !365 {
entry:
  %wheel = alloca ptr, align 8, !dbg !364
  store ptr %0, ptr %wheel, align 8, !dbg !364
  %wheel1 = load ptr, ptr %wheel, align 8, !dbg !366
  %v.i64 = ptrtoint ptr %wheel1 to i64, !dbg !366
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !366
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !366
  %has_pending = load i64, ptr %field, align 8, !dbg !366
  %r.i1 = trunc i64 %has_pending to i1, !dbg !366
  ret i1 %r.i1, !dbg !366
}

define ptr @new_bare_async_config(i64 %0) !dbg !367 {
entry:
  %mode = alloca i64, align 8, !dbg !366
  store i64 %0, ptr %mode, align 8, !dbg !366
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !368
  %mode1 = load i64, ptr %mode, align 8, !dbg !368
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !368
  store i64 %mode1, ptr %field, align 8, !dbg !368
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !368
  store i64 32, ptr %field2, align 8, !dbg !368
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !368
  store i64 4096, ptr %field3, align 8, !dbg !368
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !368
  store i64 1000000, ptr %field4, align 8, !dbg !368
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !368
  store i64 1, ptr %field5, align 8, !dbg !368
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !368
  store i64 0, ptr %field6, align 8, !dbg !368
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !368
  store i64 0, ptr %field7, align 8, !dbg !368
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !368
  store i64 0, ptr %field8, align 8, !dbg !368
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !368
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !368
  ret ptr %ret.ptr, !dbg !368
}

define ptr @default_interrupt_config() !dbg !369 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !370
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !370
  store i64 0, ptr %field, align 8, !dbg !370
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !370
  store i64 16, ptr %field1, align 8, !dbg !370
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !370
  store i64 2048, ptr %field2, align 8, !dbg !370
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !370
  store i64 1000000, ptr %field3, align 8, !dbg !370
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !370
  store i64 1, ptr %field4, align 8, !dbg !370
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !370
  store i64 1, ptr %field5, align 8, !dbg !370
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !370
  store i64 1, ptr %field6, align 8, !dbg !370
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !370
  store i64 5000000000, ptr %field7, align 8, !dbg !370
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !370
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !370
  ret ptr %ret.ptr, !dbg !370
}

define ptr @default_poll_loop_config() !dbg !371 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !372
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !372
  store i64 1, ptr %field, align 8, !dbg !372
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !372
  store i64 32, ptr %field1, align 8, !dbg !372
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !372
  store i64 4096, ptr %field2, align 8, !dbg !372
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !372
  store i64 10000000, ptr %field3, align 8, !dbg !372
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !372
  store i64 1, ptr %field4, align 8, !dbg !372
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !372
  store i64 0, ptr %field5, align 8, !dbg !372
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !372
  store i64 0, ptr %field6, align 8, !dbg !372
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !372
  store i64 0, ptr %field7, align 8, !dbg !372
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !372
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !372
  ret ptr %ret.ptr, !dbg !372
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/async/bare_async.vl", directory: ".")
!2 = distinct !DISubprogram(name: "bare_async_mode_name", linkageName: "bare_async_mode_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 106, column: 37, scope: !2)
!6 = !DILocation(line: 105, column: 44, scope: !2)
!7 = distinct !DISubprogram(name: "bare_task_state_name", linkageName: "bare_task_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!8 = !DILocation(line: 116, column: 35, scope: !7)
!9 = !DILocation(line: 111, column: 33, scope: !7)
!10 = !DILocation(line: 112, column: 34, scope: !7)
!11 = !DILocation(line: 113, column: 36, scope: !7)
!12 = !DILocation(line: 114, column: 38, scope: !7)
!13 = !DILocation(line: 115, column: 38, scope: !7)
!14 = distinct !DISubprogram(name: "bare_task_priority_name", linkageName: "bare_task_priority_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 125, column: 42, scope: !14)
!16 = !DILocation(line: 121, column: 40, scope: !14)
!17 = !DILocation(line: 122, column: 36, scope: !14)
!18 = !DILocation(line: 123, column: 38, scope: !14)
!19 = !DILocation(line: 124, column: 35, scope: !14)
!20 = distinct !DISubprogram(name: "bare_task_priority_rank", linkageName: "bare_task_priority_rank", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 134, column: 42, scope: !20)
!22 = !DILocation(line: 130, column: 40, scope: !20)
!23 = !DILocation(line: 131, column: 36, scope: !20)
!24 = !DILocation(line: 132, column: 38, scope: !20)
!25 = !DILocation(line: 133, column: 35, scope: !20)
!26 = distinct !DISubprogram(name: "bare_scheduler_state_name", linkageName: "bare_scheduler_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = !DILocation(line: 142, column: 46, scope: !26)
!28 = !DILocation(line: 139, column: 41, scope: !26)
!29 = !DILocation(line: 140, column: 41, scope: !26)
!30 = !DILocation(line: 141, column: 43, scope: !26)
!31 = distinct !DISubprogram(name: "bare_timer_state_name", linkageName: "bare_timer_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = !DILocation(line: 150, column: 39, scope: !31)
!33 = !DILocation(line: 147, column: 38, scope: !31)
!34 = !DILocation(line: 148, column: 35, scope: !31)
!35 = !DILocation(line: 149, column: 37, scope: !31)
!36 = distinct !DISubprogram(name: "new_bare_task", linkageName: "new_bare_task", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = !DILocation(line: 156, column: 5, scope: !36)
!38 = distinct !DISubprogram(name: "bare_task_make_ready", linkageName: "bare_task_make_ready", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !39)
!39 = !{!40}
!40 = !DILocalVariable(name: "name", scope: !38, file: !1, line: 170, type: !41)
!41 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!42 = !DILocation(line: 170, column: 5, scope: !38)
!43 = !DILocation(line: 170, scope: !38)
!44 = !DILocation(line: 172, column: 20, scope: !38)
!45 = !DILocation(line: 173, column: 9, scope: !38)
!46 = !DILocation(line: 176, column: 20, scope: !38)
!47 = !DILocation(line: 177, column: 9, scope: !38)
!48 = !DILocation(line: 179, column: 5, scope: !38)
!49 = distinct !DISubprogram(name: "bare_task_start", linkageName: "bare_task_start", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !50)
!50 = !{!51}
!51 = !DILocalVariable(name: "name", scope: !49, file: !1, line: 182, type: !41)
!52 = !DILocation(line: 182, column: 5, scope: !49)
!53 = !DILocation(line: 182, scope: !49)
!54 = !DILocation(line: 184, column: 20, scope: !49)
!55 = !DILocation(line: 185, column: 27, scope: !49)
!56 = !DILocation(line: 186, column: 9, scope: !49)
!57 = !DILocation(line: 188, column: 5, scope: !49)
!58 = distinct !DISubprogram(name: "bare_task_suspend", linkageName: "bare_task_suspend", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !59)
!59 = !{!60}
!60 = !DILocalVariable(name: "name", scope: !58, file: !1, line: 191, type: !41)
!61 = !DILocation(line: 191, column: 5, scope: !58)
!62 = !DILocation(line: 191, scope: !58)
!63 = !DILocation(line: 193, column: 20, scope: !58)
!64 = !DILocation(line: 194, column: 9, scope: !58)
!65 = !DILocation(line: 196, column: 5, scope: !58)
!66 = distinct !DISubprogram(name: "bare_task_complete", linkageName: "bare_task_complete", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !67)
!67 = !{!68}
!68 = !DILocalVariable(name: "name", scope: !66, file: !1, line: 199, type: !41)
!69 = !DILocation(line: 199, column: 5, scope: !66)
!70 = !DILocation(line: 199, scope: !66)
!71 = !DILocation(line: 201, column: 20, scope: !66)
!72 = !DILocation(line: 202, column: 9, scope: !66)
!73 = !DILocation(line: 204, column: 5, scope: !66)
!74 = distinct !DISubprogram(name: "bare_task_fail", linkageName: "bare_task_fail", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !75)
!75 = !{!76}
!76 = !DILocalVariable(name: "name", scope: !74, file: !1, line: 207, type: !41)
!77 = !DILocation(line: 207, column: 5, scope: !74)
!78 = !DILocation(line: 207, scope: !74)
!79 = !DILocation(line: 209, column: 20, scope: !74)
!80 = !DILocation(line: 210, column: 9, scope: !74)
!81 = !DILocation(line: 212, column: 5, scope: !74)
!82 = distinct !DISubprogram(name: "bare_task_is_terminal", linkageName: "bare_task_is_terminal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !83)
!83 = !{!84}
!84 = !DILocalVariable(name: "name", scope: !82, file: !1, line: 215, type: !41)
!85 = !DILocation(line: 215, column: 5, scope: !82)
!86 = !DILocation(line: 215, scope: !82)
!87 = !DILocation(line: 217, column: 9, scope: !82)
!88 = !DILocation(line: 220, column: 9, scope: !82)
!89 = !DILocation(line: 222, column: 5, scope: !82)
!90 = distinct !DISubprogram(name: "bare_task_state", linkageName: "bare_task_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!91 = !DILocation(line: 225, column: 5, scope: !90)
!92 = distinct !DISubprogram(name: "bare_task_priority", linkageName: "bare_task_priority", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!93 = !DILocation(line: 228, column: 5, scope: !92)
!94 = distinct !DISubprogram(name: "bare_task_poll_count", linkageName: "bare_task_poll_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!95 = !DILocation(line: 231, column: 5, scope: !94)
!96 = distinct !DISubprogram(name: "bare_task_deadline_ns", linkageName: "bare_task_deadline_ns", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!97 = !DILocation(line: 234, column: 5, scope: !96)
!98 = distinct !DISubprogram(name: "bare_task_has_deadline", linkageName: "bare_task_has_deadline", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!99 = !DILocation(line: 237, column: 5, scope: !98)
!100 = distinct !DISubprogram(name: "bare_task_wake_pending", linkageName: "bare_task_wake_pending", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!101 = !DILocation(line: 240, column: 5, scope: !100)
!102 = distinct !DISubprogram(name: "bare_task_set_deadline", linkageName: "bare_task_set_deadline", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!103 = !DILocation(line: 243, column: 22, scope: !102)
!104 = !DILocation(line: 244, column: 23, scope: !102)
!105 = distinct !DISubprogram(name: "bare_task_check_deadline", linkageName: "bare_task_check_deadline", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!106 = !DILocation(line: 248, column: 9, scope: !105)
!107 = !DILocation(line: 254, column: 9, scope: !105)
!108 = !DILocation(line: 256, column: 5, scope: !105)
!109 = !DILocation(line: 252, column: 24, scope: !105)
!110 = distinct !DISubprogram(name: "bare_task_wake", linkageName: "bare_task_wake", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!111 = !DILocation(line: 259, column: 23, scope: !110)
!112 = distinct !DISubprogram(name: "new_bare_scheduler", linkageName: "new_bare_scheduler", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!113 = !DILocation(line: 263, column: 5, scope: !112)
!114 = distinct !DISubprogram(name: "bare_scheduler_start", linkageName: "bare_scheduler_start", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !115)
!115 = !{!116}
!116 = !DILocalVariable(name: "name", scope: !114, file: !1, line: 279, type: !41)
!117 = !DILocation(line: 279, column: 5, scope: !114)
!118 = !DILocation(line: 279, scope: !114)
!119 = !DILocation(line: 281, column: 21, scope: !114)
!120 = !DILocation(line: 282, column: 9, scope: !114)
!121 = !DILocation(line: 284, column: 5, scope: !114)
!122 = distinct !DISubprogram(name: "bare_task_count_u64", linkageName: "bare_task_count_u64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !123)
!123 = !{!124, !125, !126}
!124 = !DILocalVariable(name: "count", scope: !122, file: !1, line: 287, type: !41)
!125 = !DILocalVariable(name: "i", scope: !122, file: !1, line: 288, type: !41)
!126 = !DILocalVariable(name: "len", scope: !122, file: !1, line: 289, type: !41)
!127 = !DILocation(line: 287, column: 5, scope: !122)
!128 = !DILocation(line: 287, scope: !122)
!129 = !DILocation(line: 288, column: 5, scope: !122)
!130 = !DILocation(line: 288, scope: !122)
!131 = !DILocation(line: 289, column: 5, scope: !122)
!132 = !DILocation(line: 289, scope: !122)
!133 = !DILocation(line: 290, column: 5, scope: !122)
!134 = !DILocation(line: 291, column: 15, scope: !122)
!135 = !DILocation(line: 292, column: 11, scope: !122)
!136 = !DILocation(line: 294, column: 5, scope: !122)
!137 = distinct !DISubprogram(name: "bare_scheduler_add_task", linkageName: "bare_scheduler_add_task", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !138)
!138 = !{!139}
!139 = !DILocalVariable(name: "count", scope: !137, file: !1, line: 297, type: !41)
!140 = !DILocation(line: 297, column: 5, scope: !137)
!141 = !DILocation(line: 297, scope: !137)
!142 = !DILocation(line: 299, column: 9, scope: !137)
!143 = !DILocation(line: 302, column: 5, scope: !137)
!144 = distinct !DISubprogram(name: "bare_scheduler_task_count", linkageName: "bare_scheduler_task_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!145 = !DILocation(line: 305, column: 5, scope: !144)
!146 = distinct !DISubprogram(name: "bare_scheduler_remove_completed", linkageName: "bare_scheduler_remove_completed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !147)
!147 = !{!148, !149, !150, !151, !152, !153}
!148 = !DILocalVariable(name: "new_tasks", scope: !146, file: !1, line: 308, type: !41)
!149 = !DILocalVariable(name: "new_ready", scope: !146, file: !1, line: 309, type: !41)
!150 = !DILocalVariable(name: "len", scope: !146, file: !1, line: 310, type: !41)
!151 = !DILocalVariable(name: "i", scope: !146, file: !1, line: 311, type: !41)
!152 = !DILocalVariable(name: "task", scope: !146, file: !1, line: 313, type: !41)
!153 = !DILocalVariable(name: "sname", scope: !146, file: !1, line: 316, type: !41)
!154 = !DILocation(line: 308, column: 5, scope: !146)
!155 = !DILocation(line: 308, scope: !146)
!156 = !DILocation(line: 309, column: 5, scope: !146)
!157 = !DILocation(line: 309, scope: !146)
!158 = !DILocation(line: 310, column: 5, scope: !146)
!159 = !DILocation(line: 310, scope: !146)
!160 = !DILocation(line: 311, column: 5, scope: !146)
!161 = !DILocation(line: 311, scope: !146)
!162 = !DILocation(line: 312, column: 5, scope: !146)
!163 = !DILocation(line: 313, column: 9, scope: !146)
!164 = !DILocation(line: 313, scope: !146)
!165 = !DILocation(line: 323, column: 17, scope: !146)
!166 = !DILocation(line: 324, column: 23, scope: !146)
!167 = !DILocation(line: 316, column: 13, scope: !146)
!168 = !DILocation(line: 316, scope: !146)
!169 = !DILocation(line: 321, column: 11, scope: !146)
!170 = distinct !DISubprogram(name: "bare_scheduler_pick_next", linkageName: "bare_scheduler_pick_next", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !171)
!171 = !{!172, !173, !174, !175, !176, !177, !178, !179}
!172 = !DILocalVariable(name: "best_id", scope: !170, file: !1, line: 327, type: !41)
!173 = !DILocalVariable(name: "best_rank", scope: !170, file: !1, line: 328, type: !41)
!174 = !DILocalVariable(name: "found", scope: !170, file: !1, line: 329, type: !41)
!175 = !DILocalVariable(name: "len", scope: !170, file: !1, line: 330, type: !41)
!176 = !DILocalVariable(name: "i", scope: !170, file: !1, line: 331, type: !41)
!177 = !DILocalVariable(name: "task", scope: !170, file: !1, line: 333, type: !41)
!178 = !DILocalVariable(name: "sname", scope: !170, file: !1, line: 334, type: !41)
!179 = !DILocalVariable(name: "rank", scope: !170, file: !1, line: 336, type: !41)
!180 = !DILocation(line: 327, column: 5, scope: !170)
!181 = !DILocation(line: 327, scope: !170)
!182 = !DILocation(line: 328, column: 5, scope: !170)
!183 = !DILocation(line: 328, scope: !170)
!184 = !DILocation(line: 329, column: 5, scope: !170)
!185 = !DILocation(line: 329, scope: !170)
!186 = !DILocation(line: 330, column: 5, scope: !170)
!187 = !DILocation(line: 330, scope: !170)
!188 = !DILocation(line: 331, column: 5, scope: !170)
!189 = !DILocation(line: 331, scope: !170)
!190 = !DILocation(line: 332, column: 5, scope: !170)
!191 = !DILocation(line: 333, column: 9, scope: !170)
!192 = !DILocation(line: 333, scope: !170)
!193 = !DILocation(line: 334, column: 9, scope: !170)
!194 = !DILocation(line: 334, scope: !170)
!195 = !DILocation(line: 345, column: 5, scope: !170)
!196 = !DILocation(line: 336, column: 13, scope: !170)
!197 = !DILocation(line: 336, scope: !170)
!198 = !DILocation(line: 340, column: 23, scope: !170)
!199 = !DILocation(line: 343, column: 11, scope: !170)
!200 = !DILocation(line: 338, column: 25, scope: !170)
!201 = !DILocation(line: 339, column: 27, scope: !170)
!202 = distinct !DISubprogram(name: "bare_scheduler_pick_next_task_id", linkageName: "bare_scheduler_pick_next_task_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !203)
!203 = !{!204}
!204 = !DILocalVariable(name: "result", scope: !202, file: !1, line: 348, type: !41)
!205 = !DILocation(line: 348, column: 5, scope: !202)
!206 = !DILocation(line: 348, scope: !202)
!207 = !DILocation(line: 349, column: 5, scope: !202)
!208 = distinct !DISubprogram(name: "bare_scheduler_has_ready_task", linkageName: "bare_scheduler_has_ready_task", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !209)
!209 = !{!210}
!210 = !DILocalVariable(name: "result", scope: !208, file: !1, line: 352, type: !41)
!211 = !DILocation(line: 352, column: 5, scope: !208)
!212 = !DILocation(line: 352, scope: !208)
!213 = !DILocation(line: 353, column: 5, scope: !208)
!214 = distinct !DISubprogram(name: "bare_scheduler_tick", linkageName: "bare_scheduler_tick", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !215)
!215 = !{!216, !217, !218, !219, !220, !221, !222, !223}
!216 = !DILocalVariable(name: "new_tasks", scope: !214, file: !1, line: 358, type: !41)
!217 = !DILocalVariable(name: "new_ready", scope: !214, file: !1, line: 359, type: !41)
!218 = !DILocalVariable(name: "had_ready", scope: !214, file: !1, line: 360, type: !41)
!219 = !DILocalVariable(name: "len", scope: !214, file: !1, line: 361, type: !41)
!220 = !DILocalVariable(name: "i", scope: !214, file: !1, line: 362, type: !41)
!221 = !DILocalVariable(name: "task", scope: !214, file: !1, line: 364, type: !41)
!222 = !DILocalVariable(name: "sname", scope: !214, file: !1, line: 370, type: !41)
!223 = !DILocalVariable(name: "tname", scope: !214, file: !1, line: 378, type: !41)
!224 = !DILocation(line: 356, column: 22, scope: !214)
!225 = !DILocation(line: 357, column: 23, scope: !214)
!226 = !DILocation(line: 358, column: 5, scope: !214)
!227 = !DILocation(line: 358, scope: !214)
!228 = !DILocation(line: 359, column: 5, scope: !214)
!229 = !DILocation(line: 359, scope: !214)
!230 = !DILocation(line: 360, column: 5, scope: !214)
!231 = !DILocation(line: 360, scope: !214)
!232 = !DILocation(line: 361, column: 5, scope: !214)
!233 = !DILocation(line: 361, scope: !214)
!234 = !DILocation(line: 362, column: 5, scope: !214)
!235 = !DILocation(line: 362, scope: !214)
!236 = !DILocation(line: 363, column: 5, scope: !214)
!237 = !DILocation(line: 364, column: 9, scope: !214)
!238 = !DILocation(line: 364, scope: !214)
!239 = !DILocation(line: 395, column: 17, scope: !214)
!240 = !DILocation(line: 396, column: 23, scope: !214)
!241 = !DILocation(line: 389, column: 33, scope: !214)
!242 = !DILocation(line: 393, column: 11, scope: !214)
!243 = !DILocation(line: 370, column: 17, scope: !214)
!244 = !DILocation(line: 370, scope: !214)
!245 = !DILocation(line: 374, column: 43, scope: !214)
!246 = !DILocation(line: 378, column: 13, scope: !214)
!247 = !DILocation(line: 378, scope: !214)
!248 = !DILocation(line: 381, column: 27, scope: !214)
!249 = !DILocation(line: 384, column: 35, scope: !214)
!250 = !DILocation(line: 385, column: 33, scope: !214)
!251 = !DILocation(line: 388, column: 35, scope: !214)
!252 = !DILocation(line: 398, column: 26, scope: !214)
!253 = !DILocation(line: 400, column: 26, scope: !214)
!254 = distinct !DISubprogram(name: "bare_scheduler_idle_count", linkageName: "bare_scheduler_idle_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!255 = !DILocation(line: 404, column: 5, scope: !254)
!256 = distinct !DISubprogram(name: "bare_scheduler_tick_count", linkageName: "bare_scheduler_tick_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!257 = !DILocation(line: 407, column: 5, scope: !256)
!258 = distinct !DISubprogram(name: "bare_scheduler_total_polls", linkageName: "bare_scheduler_total_polls", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!259 = !DILocation(line: 410, column: 5, scope: !258)
!260 = distinct !DISubprogram(name: "bare_scheduler_configure_watchdog", linkageName: "bare_scheduler_configure_watchdog", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!261 = !DILocation(line: 413, column: 27, scope: !260)
!262 = !DILocation(line: 414, column: 34, scope: !260)
!263 = distinct !DISubprogram(name: "bare_scheduler_watchdog_triggered", linkageName: "bare_scheduler_watchdog_triggered", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!264 = !DILocation(line: 420, column: 9, scope: !263)
!265 = !DILocation(line: 423, column: 9, scope: !263)
!266 = !DILocation(line: 425, column: 5, scope: !263)
!267 = distinct !DISubprogram(name: "bare_scheduler_suspend", linkageName: "bare_scheduler_suspend", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !268)
!268 = !{!269}
!269 = !DILocalVariable(name: "name", scope: !267, file: !1, line: 428, type: !41)
!270 = !DILocation(line: 428, column: 5, scope: !267)
!271 = !DILocation(line: 428, scope: !267)
!272 = !DILocation(line: 430, column: 21, scope: !267)
!273 = distinct !DISubprogram(name: "bare_scheduler_shutdown", linkageName: "bare_scheduler_shutdown", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!274 = !DILocation(line: 434, column: 17, scope: !273)
!275 = distinct !DISubprogram(name: "new_bare_timer", linkageName: "new_bare_timer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!276 = !DILocation(line: 439, column: 5, scope: !275)
!277 = distinct !DISubprogram(name: "bare_timer_arm", linkageName: "bare_timer_arm", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !278)
!278 = !{!279}
!279 = !DILocalVariable(name: "name", scope: !277, file: !1, line: 449, type: !41)
!280 = !DILocation(line: 449, column: 5, scope: !277)
!281 = !DILocation(line: 449, scope: !277)
!282 = !DILocation(line: 451, column: 21, scope: !277)
!283 = !DILocation(line: 452, column: 9, scope: !277)
!284 = !DILocation(line: 454, column: 5, scope: !277)
!285 = distinct !DISubprogram(name: "bare_timer_check", linkageName: "bare_timer_check", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !286)
!286 = !{!287}
!287 = !DILocalVariable(name: "name", scope: !285, file: !1, line: 457, type: !41)
!288 = !DILocation(line: 457, column: 5, scope: !285)
!289 = !DILocation(line: 457, scope: !285)
!290 = !DILocation(line: 459, column: 9, scope: !285)
!291 = !DILocation(line: 467, column: 9, scope: !285)
!292 = !DILocation(line: 469, column: 5, scope: !285)
!293 = !DILocation(line: 463, column: 31, scope: !285)
!294 = !DILocation(line: 465, column: 25, scope: !285)
!295 = distinct !DISubprogram(name: "bare_timer_cancel", linkageName: "bare_timer_cancel", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !296)
!296 = !{!297}
!297 = !DILocalVariable(name: "name", scope: !295, file: !1, line: 472, type: !41)
!298 = !DILocation(line: 472, column: 5, scope: !295)
!299 = !DILocation(line: 472, scope: !295)
!300 = !DILocation(line: 474, column: 21, scope: !295)
!301 = !DILocation(line: 475, column: 9, scope: !295)
!302 = !DILocation(line: 477, column: 5, scope: !295)
!303 = distinct !DISubprogram(name: "bare_timer_state", linkageName: "bare_timer_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!304 = !DILocation(line: 480, column: 5, scope: !303)
!305 = distinct !DISubprogram(name: "new_bare_timer_wheel", linkageName: "new_bare_timer_wheel", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!306 = !DILocation(line: 483, column: 5, scope: !305)
!307 = distinct !DISubprogram(name: "bare_timer_wheel_add", linkageName: "bare_timer_wheel_add", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !308)
!308 = !{!309}
!309 = !DILocalVariable(name: "name", scope: !307, file: !1, line: 492, type: !41)
!310 = !DILocation(line: 492, column: 5, scope: !307)
!311 = !DILocation(line: 492, scope: !307)
!312 = !DILocation(line: 494, column: 28, scope: !307)
!313 = !DILocation(line: 500, column: 38, scope: !307)
!314 = !DILocation(line: 496, column: 34, scope: !307)
!315 = !DILocation(line: 497, column: 31, scope: !307)
!316 = distinct !DISubprogram(name: "bare_timer_wheel_tick", linkageName: "bare_timer_wheel_tick", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !317)
!317 = !{!318, !319, !320, !321, !322, !323, !324, !325, !326, !327}
!318 = !DILocalVariable(name: "expired_count", scope: !316, file: !1, line: 508, type: !41)
!319 = !DILocalVariable(name: "new_timers", scope: !316, file: !1, line: 509, type: !41)
!320 = !DILocalVariable(name: "new_active", scope: !316, file: !1, line: 510, type: !41)
!321 = !DILocalVariable(name: "new_next", scope: !316, file: !1, line: 511, type: !41)
!322 = !DILocalVariable(name: "has_next", scope: !316, file: !1, line: 512, type: !41)
!323 = !DILocalVariable(name: "len", scope: !316, file: !1, line: 513, type: !41)
!324 = !DILocalVariable(name: "i", scope: !316, file: !1, line: 514, type: !41)
!325 = !DILocalVariable(name: "timer", scope: !316, file: !1, line: 516, type: !41)
!326 = !DILocalVariable(name: "checked", scope: !316, file: !1, line: 517, type: !41)
!327 = !DILocalVariable(name: "tname", scope: !316, file: !1, line: 521, type: !41)
!328 = !DILocation(line: 507, column: 22, scope: !316)
!329 = !DILocation(line: 508, column: 5, scope: !316)
!330 = !DILocation(line: 508, scope: !316)
!331 = !DILocation(line: 509, column: 5, scope: !316)
!332 = !DILocation(line: 509, scope: !316)
!333 = !DILocation(line: 510, column: 5, scope: !316)
!334 = !DILocation(line: 510, scope: !316)
!335 = !DILocation(line: 511, column: 5, scope: !316)
!336 = !DILocation(line: 511, scope: !316)
!337 = !DILocation(line: 512, column: 5, scope: !316)
!338 = !DILocation(line: 512, scope: !316)
!339 = !DILocation(line: 513, column: 5, scope: !316)
!340 = !DILocation(line: 513, scope: !316)
!341 = !DILocation(line: 514, column: 5, scope: !316)
!342 = !DILocation(line: 514, scope: !316)
!343 = !DILocation(line: 515, column: 5, scope: !316)
!344 = !DILocation(line: 516, column: 9, scope: !316)
!345 = !DILocation(line: 516, scope: !316)
!346 = !DILocation(line: 517, column: 9, scope: !316)
!347 = !DILocation(line: 517, scope: !316)
!348 = !DILocation(line: 536, column: 18, scope: !316)
!349 = !DILocation(line: 537, column: 24, scope: !316)
!350 = !DILocation(line: 538, column: 26, scope: !316)
!351 = !DILocation(line: 539, column: 23, scope: !316)
!352 = !DILocation(line: 540, column: 5, scope: !316)
!353 = !DILocation(line: 519, column: 27, scope: !316)
!354 = !DILocation(line: 521, column: 9, scope: !316)
!355 = !DILocation(line: 521, scope: !316)
!356 = !DILocation(line: 523, column: 24, scope: !316)
!357 = !DILocation(line: 529, column: 30, scope: !316)
!358 = !DILocation(line: 534, column: 11, scope: !316)
!359 = !DILocation(line: 525, column: 26, scope: !316)
!360 = !DILocation(line: 526, column: 26, scope: !316)
!361 = distinct !DISubprogram(name: "bare_timer_wheel_next_deadline", linkageName: "bare_timer_wheel_next_deadline", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!362 = !DILocation(line: 543, column: 5, scope: !361)
!363 = distinct !DISubprogram(name: "bare_timer_wheel_active_count", linkageName: "bare_timer_wheel_active_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!364 = !DILocation(line: 546, column: 5, scope: !363)
!365 = distinct !DISubprogram(name: "bare_timer_wheel_has_pending", linkageName: "bare_timer_wheel_has_pending", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!366 = !DILocation(line: 549, column: 5, scope: !365)
!367 = distinct !DISubprogram(name: "new_bare_async_config", linkageName: "new_bare_async_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!368 = !DILocation(line: 554, column: 5, scope: !367)
!369 = distinct !DISubprogram(name: "default_interrupt_config", linkageName: "default_interrupt_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!370 = !DILocation(line: 566, column: 5, scope: !369)
!371 = distinct !DISubprogram(name: "default_poll_loop_config", linkageName: "default_poll_loop_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!372 = !DILocation(line: 578, column: 5, scope: !371)
