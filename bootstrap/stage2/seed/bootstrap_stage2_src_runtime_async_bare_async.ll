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
  %new_tasks29 = load i64, ptr %new_tasks, align 8, !dbg !165
  %sched30 = load ptr, ptr %sched, align 8, !dbg !165
  %v.i6431 = ptrtoint ptr %sched30 to i64, !dbg !165
  %s.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !165
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 2, !dbg !165
  store i64 %new_tasks29, ptr %field33, align 8, !dbg !165
  %new_ready34 = load i64, ptr %new_ready, align 8, !dbg !166
  %sched35 = load ptr, ptr %sched, align 8, !dbg !166
  %v.i6436 = ptrtoint ptr %sched35 to i64, !dbg !166
  %s.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !166
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 3, !dbg !166
  store i64 %new_ready34, ptr %field38, align 8, !dbg !166
  ret void, !dbg !166

then:                                             ; preds = %while.body
  %new_tasks13 = load i64, ptr %new_tasks, align 8, !dbg !163
  %call14 = call i64 @List.push(i64 %new_tasks13, i64 %idx), !dbg !163
  %s.ptr15 = inttoptr i64 %idx to ptr, !dbg !167
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 1, !dbg !167
  %state = load i64, ptr %field16, align 8, !dbg !167
  %a.ptr17 = inttoptr i64 %state to ptr, !dbg !167
  %call18 = call ptr @bare_task_state_name(ptr %a.ptr17), !dbg !167
  %r.nat = ptrtoint ptr %call18 to i64, !dbg !167
  %sname = alloca i64, align 8, !dbg !167
  store i64 %r.nat, ptr %sname, align 8, !dbg !167
    #dbg_declare(ptr %sname, !153, !DIExpression(), !168)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !167
  %cond19 = trunc i64 %streq to i1, !dbg !167
  br i1 %cond19, label %then20, label %else21, !dbg !167

else:                                             ; preds = %while.body
  br label %merge, !dbg !167

merge:                                            ; preds = %else, %merge22
  %ifval27 = phi i64 [ %ifval, %merge22 ], [ 0, %else ], !dbg !167
  %i28 = load i64, ptr %i, align 8, !dbg !169
  %add = add i64 %i28, 1, !dbg !169
  store i64 %add, ptr %i, align 8, !dbg !169
  br label %while.cond, !dbg !169

then20:                                           ; preds = %then
  %new_ready23 = load i64, ptr %new_ready, align 8, !dbg !167
  %s.ptr24 = inttoptr i64 %idx to ptr, !dbg !167
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 0, !dbg !167
  %id = load i64, ptr %field25, align 8, !dbg !167
  %call26 = call i64 @List.push(i64 %new_ready23, i64 %id), !dbg !167
  br label %merge22, !dbg !167

else21:                                           ; preds = %then
  br label %merge22, !dbg !167

merge22:                                          ; preds = %else21, %then20
  %ifval = phi i64 [ %call26, %then20 ], [ 0, %else21 ], !dbg !167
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
  %s.ptr9 = inttoptr i64 %idx to ptr, !dbg !193
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !193
  %state = load i64, ptr %field10, align 8, !dbg !193
  %a.ptr = inttoptr i64 %state to ptr, !dbg !193
  %call11 = call ptr @bare_task_state_name(ptr %a.ptr), !dbg !193
  %r.nat = ptrtoint ptr %call11 to i64, !dbg !193
  %sname = alloca i64, align 8, !dbg !193
  store i64 %r.nat, ptr %sname, align 8, !dbg !193
    #dbg_declare(ptr %sname, !178, !DIExpression(), !194)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !193
  %cond12 = trunc i64 %streq to i1, !dbg !193
  br i1 %cond12, label %then, label %else, !dbg !193

while.end:                                        ; preds = %while.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !195
  %best_id28 = load i64, ptr %best_id, align 8, !dbg !195
  %field29 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !195
  store i64 %best_id28, ptr %field29, align 8, !dbg !195
  %found30 = load i64, ptr %found, align 8, !dbg !195
  %field31 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !195
  store i64 %found30, ptr %field31, align 8, !dbg !195
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !195
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !195
  ret ptr %ret.ptr, !dbg !195

then:                                             ; preds = %while.body
  %s.ptr13 = inttoptr i64 %idx to ptr, !dbg !196
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !196
  %priority = load i64, ptr %field14, align 8, !dbg !196
  %a.ptr15 = inttoptr i64 %priority to ptr, !dbg !196
  %call16 = call i64 @bare_task_priority_rank(ptr %a.ptr15), !dbg !196
  %rank = alloca i64, align 8, !dbg !196
  store i64 %call16, ptr %rank, align 8, !dbg !196
    #dbg_declare(ptr %rank, !179, !DIExpression(), !197)
  %best_rank17 = load i64, ptr %best_rank, align 8, !dbg !196
  %lt18 = icmp slt i64 %call16, %best_rank17, !dbg !196
  %lt.i6419 = zext i1 %lt18 to i64, !dbg !196
  %cond20 = trunc i64 %lt.i6419 to i1, !dbg !196
  br i1 %cond20, label %then21, label %else22, !dbg !196

else:                                             ; preds = %while.body
  br label %merge, !dbg !198

merge:                                            ; preds = %else, %merge23
  %ifval26 = phi i64 [ %ifval, %merge23 ], [ 0, %else ], !dbg !198
  %i27 = load i64, ptr %i, align 8, !dbg !199
  %add = add i64 %i27, 1, !dbg !199
  store i64 %add, ptr %i, align 8, !dbg !199
  br label %while.cond, !dbg !199

then21:                                           ; preds = %then
  %s.ptr24 = inttoptr i64 %idx to ptr, !dbg !200
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 0, !dbg !200
  %id = load i64, ptr %field25, align 8, !dbg !200
  store i64 %id, ptr %best_id, align 8, !dbg !200
  store i64 %call16, ptr %best_rank, align 8, !dbg !201
  store i64 1, ptr %found, align 8, !dbg !198
  br label %merge23, !dbg !198

else22:                                           ; preds = %then
  br label %merge23, !dbg !198

merge23:                                          ; preds = %else22, %then21
  %ifval = phi i64 [ 1, %then21 ], [ 0, %else22 ], !dbg !198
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
  %task = alloca ptr, align 8, !dbg !237
  %sched22 = load ptr, ptr %sched, align 8, !dbg !237
  %v.i6423 = ptrtoint ptr %sched22 to i64, !dbg !237
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !237
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 2, !dbg !237
  %tasks26 = load i64, ptr %field25, align 8, !dbg !237
  %i27 = load i64, ptr %i, align 8, !dbg !237
  %idx = call i64 @List.__index(i64 %tasks26, i64 %i27), !dbg !237
  store i64 %idx, ptr %task, align 8, !dbg !237
    #dbg_declare(ptr %task, !221, !DIExpression(), !238)
  %task28 = load ptr, ptr %task, align 8, !dbg !237
  %v.i6429 = ptrtoint ptr %task28 to i64, !dbg !237
  %a.ptr = inttoptr i64 %v.i6429 to ptr, !dbg !237
  %call30 = call i1 @bare_task_is_terminal(ptr %a.ptr), !dbg !237
  %p.nat = zext i1 %call30 to i64, !dbg !237
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !237
  %not = zext i1 %not.cmp to i64, !dbg !237
  %cond31 = trunc i64 %not to i1, !dbg !237
  br i1 %cond31, label %then, label %else, !dbg !237

while.end:                                        ; preds = %while.cond
  %new_tasks154 = load i64, ptr %new_tasks, align 8, !dbg !239
  %sched155 = load ptr, ptr %sched, align 8, !dbg !239
  %v.i64156 = ptrtoint ptr %sched155 to i64, !dbg !239
  %s.ptr157 = inttoptr i64 %v.i64156 to ptr, !dbg !239
  %field158 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr157, i32 0, i32 2, !dbg !239
  store i64 %new_tasks154, ptr %field158, align 8, !dbg !239
  %new_ready159 = load i64, ptr %new_ready, align 8, !dbg !240
  %sched160 = load ptr, ptr %sched, align 8, !dbg !240
  %v.i64161 = ptrtoint ptr %sched160 to i64, !dbg !240
  %s.ptr162 = inttoptr i64 %v.i64161 to ptr, !dbg !240
  %field163 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr162, i32 0, i32 3, !dbg !240
  store i64 %new_ready159, ptr %field163, align 8, !dbg !240
  %had_ready164 = load i64, ptr %had_ready, align 8, !dbg !240
  %cond165 = trunc i64 %had_ready164 to i1, !dbg !240
  br i1 %cond165, label %then166, label %else167, !dbg !240

then:                                             ; preds = %while.body
  %task32 = load ptr, ptr %task, align 8, !dbg !237
  %v.i6433 = ptrtoint ptr %task32 to i64, !dbg !237
  %s.ptr34 = inttoptr i64 %v.i6433 to ptr, !dbg !237
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 6, !dbg !237
  %has_deadline = load i64, ptr %field35, align 8, !dbg !237
  %cond36 = trunc i64 %has_deadline to i1, !dbg !237
  br i1 %cond36, label %then37, label %else38, !dbg !237

else:                                             ; preds = %while.body
  br label %merge, !dbg !241

merge:                                            ; preds = %else, %merge130
  %ifval147 = phi i64 [ %ifval146, %merge130 ], [ 0, %else ], !dbg !241
  %new_tasks148 = load i64, ptr %new_tasks, align 8, !dbg !241
  %task149 = load ptr, ptr %task, align 8, !dbg !241
  %v.i64150 = ptrtoint ptr %task149 to i64, !dbg !241
  %call151 = call i64 @List.push(i64 %new_tasks148, i64 %v.i64150), !dbg !241
  %i152 = load i64, ptr %i, align 8, !dbg !242
  %add153 = add i64 %i152, 1, !dbg !242
  store i64 %add153, ptr %i, align 8, !dbg !242
  br label %while.cond, !dbg !242

then37:                                           ; preds = %then
  %task40 = load ptr, ptr %task, align 8, !dbg !237
  %v.i6441 = ptrtoint ptr %task40 to i64, !dbg !237
  %now_ns42 = load i64, ptr %now_ns, align 8, !dbg !237
  %a.ptr43 = inttoptr i64 %v.i6441 to ptr, !dbg !237
  %call44 = call i1 @bare_task_check_deadline(ptr %a.ptr43, i64 %now_ns42), !dbg !237
  %p.nat45 = zext i1 %call44 to i64, !dbg !237
  br label %merge39, !dbg !237

else38:                                           ; preds = %then
  br label %merge39, !dbg !237

merge39:                                          ; preds = %else38, %then37
  %ifval = phi i64 [ %p.nat45, %then37 ], [ 0, %else38 ], !dbg !237
  %task46 = load ptr, ptr %task, align 8, !dbg !237
  %v.i6447 = ptrtoint ptr %task46 to i64, !dbg !237
  %s.ptr48 = inttoptr i64 %v.i6447 to ptr, !dbg !237
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 9, !dbg !237
  %wake_pending = load i64, ptr %field49, align 8, !dbg !237
  %cond50 = trunc i64 %wake_pending to i1, !dbg !237
  br i1 %cond50, label %then51, label %else52, !dbg !237

then51:                                           ; preds = %merge39
  %task54 = load ptr, ptr %task, align 8, !dbg !243
  %v.i6455 = ptrtoint ptr %task54 to i64, !dbg !243
  %s.ptr56 = inttoptr i64 %v.i6455 to ptr, !dbg !243
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 1, !dbg !243
  %state = load i64, ptr %field57, align 8, !dbg !243
  %a.ptr58 = inttoptr i64 %state to ptr, !dbg !243
  %call59 = call ptr @bare_task_state_name(ptr %a.ptr58), !dbg !243
  %r.nat = ptrtoint ptr %call59 to i64, !dbg !243
  %sname = alloca i64, align 8, !dbg !243
  store i64 %r.nat, ptr %sname, align 8, !dbg !243
    #dbg_declare(ptr %sname, !222, !DIExpression(), !244)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !243
  %cond60 = trunc i64 %streq to i1, !dbg !243
  br i1 %cond60, label %then61, label %else62, !dbg !243

else52:                                           ; preds = %merge39
  br label %merge53, !dbg !245

merge53:                                          ; preds = %else52, %merge63
  %ifval85 = phi i64 [ %ifval84, %merge63 ], [ 0, %else52 ], !dbg !245
  %task86 = load ptr, ptr %task, align 8, !dbg !246
  %v.i6487 = ptrtoint ptr %task86 to i64, !dbg !246
  %s.ptr88 = inttoptr i64 %v.i6487 to ptr, !dbg !246
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr88, i32 0, i32 1, !dbg !246
  %state90 = load i64, ptr %field89, align 8, !dbg !246
  %a.ptr91 = inttoptr i64 %state90 to ptr, !dbg !246
  %call92 = call ptr @bare_task_state_name(ptr %a.ptr91), !dbg !246
  %r.nat93 = ptrtoint ptr %call92 to i64, !dbg !246
  %tname = alloca i64, align 8, !dbg !246
  store i64 %r.nat93, ptr %tname, align 8, !dbg !246
    #dbg_declare(ptr %tname, !223, !DIExpression(), !247)
  %streq94 = call i64 @str_eq(i64 %r.nat93, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !246
  %cond95 = trunc i64 %streq94 to i1, !dbg !246
  br i1 %cond95, label %then96, label %else97, !dbg !246

then61:                                           ; preds = %then51
  %task64 = load ptr, ptr %task, align 8, !dbg !243
  %v.i6465 = ptrtoint ptr %task64 to i64, !dbg !243
  %a.ptr66 = inttoptr i64 %v.i6465 to ptr, !dbg !243
  %call67 = call i1 @bare_task_is_terminal(ptr %a.ptr66), !dbg !243
  %p.nat68 = zext i1 %call67 to i64, !dbg !243
  %not.cmp69 = icmp eq i64 %p.nat68, 0, !dbg !243
  %not70 = zext i1 %not.cmp69 to i64, !dbg !243
  %cond71 = trunc i64 %not70 to i1, !dbg !243
  br i1 %cond71, label %then72, label %else73, !dbg !243

else62:                                           ; preds = %then51
  br label %merge63, !dbg !245

merge63:                                          ; preds = %else62, %merge74
  %ifval84 = phi i64 [ %ifval83, %merge74 ], [ 0, %else62 ], !dbg !245
  br label %merge53, !dbg !245

then72:                                           ; preds = %then61
  %task75 = load ptr, ptr %task, align 8, !dbg !248
  %v.i6476 = ptrtoint ptr %task75 to i64, !dbg !248
  %s.ptr77 = inttoptr i64 %v.i6476 to ptr, !dbg !248
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr77, i32 0, i32 1, !dbg !248
  store i64 1, ptr %field78, align 8, !dbg !248
  %task79 = load ptr, ptr %task, align 8, !dbg !245
  %v.i6480 = ptrtoint ptr %task79 to i64, !dbg !245
  %s.ptr81 = inttoptr i64 %v.i6480 to ptr, !dbg !245
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 9, !dbg !245
  store i64 0, ptr %field82, align 8, !dbg !245
  br label %merge74, !dbg !245

else73:                                           ; preds = %then61
  br label %merge74, !dbg !245

merge74:                                          ; preds = %else73, %then72
  %ifval83 = phi i64 [ 0, %then72 ], [ 0, %else73 ], !dbg !245
  br label %merge63, !dbg !245

then96:                                           ; preds = %merge53
  %new_ready99 = load i64, ptr %new_ready, align 8, !dbg !246
  %task100 = load ptr, ptr %task, align 8, !dbg !246
  %v.i64101 = ptrtoint ptr %task100 to i64, !dbg !246
  %s.ptr102 = inttoptr i64 %v.i64101 to ptr, !dbg !246
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr102, i32 0, i32 0, !dbg !246
  %id = load i64, ptr %field103, align 8, !dbg !246
  %call104 = call i64 @List.push(i64 %new_ready99, i64 %id), !dbg !246
  store i64 1, ptr %had_ready, align 8, !dbg !249
  br label %merge98, !dbg !249

else97:                                           ; preds = %merge53
  br label %merge98, !dbg !249

merge98:                                          ; preds = %else97, %then96
  %ifval105 = phi i64 [ 1, %then96 ], [ 0, %else97 ], !dbg !249
  %streq106 = call i64 @str_eq(i64 %r.nat93, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !249
  %cond107 = trunc i64 %streq106 to i1, !dbg !249
  br i1 %cond107, label %then108, label %else109, !dbg !249

then108:                                          ; preds = %merge98
  %now_ns111 = load i64, ptr %now_ns, align 8, !dbg !250
  %task112 = load ptr, ptr %task, align 8, !dbg !250
  %v.i64113 = ptrtoint ptr %task112 to i64, !dbg !250
  %s.ptr114 = inttoptr i64 %v.i64113 to ptr, !dbg !250
  %field115 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr114, i32 0, i32 8, !dbg !250
  store i64 %now_ns111, ptr %field115, align 8, !dbg !250
  %task116 = load ptr, ptr %task, align 8, !dbg !251
  %v.i64117 = ptrtoint ptr %task116 to i64, !dbg !251
  %s.ptr118 = inttoptr i64 %v.i64117 to ptr, !dbg !251
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr118, i32 0, i32 3, !dbg !251
  %poll_count = load i64, ptr %field119, align 8, !dbg !251
  %add120 = add i64 %poll_count, 1, !dbg !251
  %task121 = load ptr, ptr %task, align 8, !dbg !251
  %v.i64122 = ptrtoint ptr %task121 to i64, !dbg !251
  %s.ptr123 = inttoptr i64 %v.i64122 to ptr, !dbg !251
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr123, i32 0, i32 3, !dbg !251
  store i64 %add120, ptr %field124, align 8, !dbg !251
  br label %merge110, !dbg !251

else109:                                          ; preds = %merge98
  br label %merge110, !dbg !251

merge110:                                         ; preds = %else109, %then108
  %ifval125 = phi i64 [ %add120, %then108 ], [ 0, %else109 ], !dbg !251
  %streq126 = call i64 @str_eq(i64 %r.nat93, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !251
  %cond127 = trunc i64 %streq126 to i1, !dbg !251
  br i1 %cond127, label %then128, label %else129, !dbg !251

then128:                                          ; preds = %merge110
  %now_ns131 = load i64, ptr %now_ns, align 8, !dbg !252
  %task132 = load ptr, ptr %task, align 8, !dbg !252
  %v.i64133 = ptrtoint ptr %task132 to i64, !dbg !252
  %s.ptr134 = inttoptr i64 %v.i64133 to ptr, !dbg !252
  %field135 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr134, i32 0, i32 8, !dbg !252
  store i64 %now_ns131, ptr %field135, align 8, !dbg !252
  %task136 = load ptr, ptr %task, align 8, !dbg !241
  %v.i64137 = ptrtoint ptr %task136 to i64, !dbg !241
  %s.ptr138 = inttoptr i64 %v.i64137 to ptr, !dbg !241
  %field139 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr138, i32 0, i32 3, !dbg !241
  %poll_count140 = load i64, ptr %field139, align 8, !dbg !241
  %add141 = add i64 %poll_count140, 1, !dbg !241
  %task142 = load ptr, ptr %task, align 8, !dbg !241
  %v.i64143 = ptrtoint ptr %task142 to i64, !dbg !241
  %s.ptr144 = inttoptr i64 %v.i64143 to ptr, !dbg !241
  %field145 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr144, i32 0, i32 3, !dbg !241
  store i64 %add141, ptr %field145, align 8, !dbg !241
  br label %merge130, !dbg !241

else129:                                          ; preds = %merge110
  br label %merge130, !dbg !241

merge130:                                         ; preds = %else129, %then128
  %ifval146 = phi i64 [ %add141, %then128 ], [ 0, %else129 ], !dbg !241
  br label %merge, !dbg !241

then166:                                          ; preds = %while.end
  %sched169 = load ptr, ptr %sched, align 8, !dbg !253
  %v.i64170 = ptrtoint ptr %sched169 to i64, !dbg !253
  %s.ptr171 = inttoptr i64 %v.i64170 to ptr, !dbg !253
  %field172 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr171, i32 0, i32 9, !dbg !253
  store i64 0, ptr %field172, align 8, !dbg !253
  br label %merge168, !dbg !253

else167:                                          ; preds = %while.end
  %sched173 = load ptr, ptr %sched, align 8, !dbg !254
  %v.i64174 = ptrtoint ptr %sched173 to i64, !dbg !254
  %s.ptr175 = inttoptr i64 %v.i64174 to ptr, !dbg !254
  %field176 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr175, i32 0, i32 9, !dbg !254
  %idle_polls = load i64, ptr %field176, align 8, !dbg !254
  %add177 = add i64 %idle_polls, 1, !dbg !254
  %sched178 = load ptr, ptr %sched, align 8, !dbg !254
  %v.i64179 = ptrtoint ptr %sched178 to i64, !dbg !254
  %s.ptr180 = inttoptr i64 %v.i64179 to ptr, !dbg !254
  %field181 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr180, i32 0, i32 9, !dbg !254
  store i64 %add177, ptr %field181, align 8, !dbg !254
  br label %merge168, !dbg !254

merge168:                                         ; preds = %else167, %then166
  %ifval182 = phi i64 [ 0, %then166 ], [ %add177, %else167 ], !dbg !254
  ret void, !dbg !254
}

define i64 @bare_scheduler_idle_count(ptr %0) !dbg !255 {
entry:
  %sched = alloca ptr, align 8, !dbg !254
  store ptr %0, ptr %sched, align 8, !dbg !254
  %sched1 = load ptr, ptr %sched, align 8, !dbg !256
  %v.i64 = ptrtoint ptr %sched1 to i64, !dbg !256
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !256
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !256
  %idle_polls = load i64, ptr %field, align 8, !dbg !256
  ret i64 %idle_polls, !dbg !256
}

define i64 @bare_scheduler_tick_count(ptr %0) !dbg !257 {
entry:
  %sched = alloca ptr, align 8, !dbg !256
  store ptr %0, ptr %sched, align 8, !dbg !256
  %sched1 = load ptr, ptr %sched, align 8, !dbg !258
  %v.i64 = ptrtoint ptr %sched1 to i64, !dbg !258
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !258
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !258
  %tick_count = load i64, ptr %field, align 8, !dbg !258
  ret i64 %tick_count, !dbg !258
}

define i64 @bare_scheduler_total_polls(ptr %0) !dbg !259 {
entry:
  %sched = alloca ptr, align 8, !dbg !258
  store ptr %0, ptr %sched, align 8, !dbg !258
  %sched1 = load ptr, ptr %sched, align 8, !dbg !260
  %v.i64 = ptrtoint ptr %sched1 to i64, !dbg !260
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !260
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !260
  %total_polls = load i64, ptr %field, align 8, !dbg !260
  ret i64 %total_polls, !dbg !260
}

define void @bare_scheduler_configure_watchdog(ptr %0, i1 %1, i64 %2) !dbg !261 {
entry:
  %sched = alloca ptr, align 8, !dbg !260
  store ptr %0, ptr %sched, align 8, !dbg !260
  %enable_watchdog = alloca i64, align 8, !dbg !260
  %p.nat = zext i1 %1 to i64, !dbg !260
  store i64 %p.nat, ptr %enable_watchdog, align 8, !dbg !260
  %timeout_polls = alloca i64, align 8, !dbg !260
  store i64 %2, ptr %timeout_polls, align 8, !dbg !260
  %enable_watchdog1 = load i64, ptr %enable_watchdog, align 8, !dbg !262
  %sched2 = load ptr, ptr %sched, align 8, !dbg !262
  %v.i64 = ptrtoint ptr %sched2 to i64, !dbg !262
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !262
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !262
  store i64 %enable_watchdog1, ptr %field, align 8, !dbg !262
  %timeout_polls3 = load i64, ptr %timeout_polls, align 8, !dbg !263
  %sched4 = load ptr, ptr %sched, align 8, !dbg !263
  %v.i645 = ptrtoint ptr %sched4 to i64, !dbg !263
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !263
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 11, !dbg !263
  store i64 %timeout_polls3, ptr %field7, align 8, !dbg !263
  ret void, !dbg !263
}

define i1 @bare_scheduler_watchdog_triggered(ptr %0) !dbg !264 {
entry:
  %sched = alloca ptr, align 8, !dbg !263
  store ptr %0, ptr %sched, align 8, !dbg !263
  %sched1 = load ptr, ptr %sched, align 8, !dbg !263
  %v.i64 = ptrtoint ptr %sched1 to i64, !dbg !263
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !263
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !263
  %enable_watchdog = load i64, ptr %field, align 8, !dbg !263
  %not.cmp = icmp eq i64 %enable_watchdog, 0, !dbg !263
  %not = zext i1 %not.cmp to i64, !dbg !263
  %cond = trunc i64 %not to i1, !dbg !263
  br i1 %cond, label %then, label %else, !dbg !263

then:                                             ; preds = %entry
  ret i1 false, !dbg !265

else:                                             ; preds = %entry
  br label %merge, !dbg !265

merge:                                            ; preds = %else
  %sched2 = load ptr, ptr %sched, align 8, !dbg !265
  %v.i643 = ptrtoint ptr %sched2 to i64, !dbg !265
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !265
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 11, !dbg !265
  %watchdog_timeout_polls = load i64, ptr %field5, align 8, !dbg !265
  %eq = icmp eq i64 %watchdog_timeout_polls, 0, !dbg !265
  %eq.i64 = zext i1 %eq to i64, !dbg !265
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !265
  br i1 %cond6, label %then7, label %else8, !dbg !265

then7:                                            ; preds = %merge
  ret i1 false, !dbg !266

else8:                                            ; preds = %merge
  br label %merge9, !dbg !266

merge9:                                           ; preds = %else8
  %sched10 = load ptr, ptr %sched, align 8, !dbg !267
  %v.i6411 = ptrtoint ptr %sched10 to i64, !dbg !267
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !267
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 9, !dbg !267
  %idle_polls = load i64, ptr %field13, align 8, !dbg !267
  %sched14 = load ptr, ptr %sched, align 8, !dbg !267
  %v.i6415 = ptrtoint ptr %sched14 to i64, !dbg !267
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !267
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 11, !dbg !267
  %watchdog_timeout_polls18 = load i64, ptr %field17, align 8, !dbg !267
  %gt = icmp sgt i64 %idle_polls, %watchdog_timeout_polls18, !dbg !267
  %gt.i64 = zext i1 %gt to i64, !dbg !267
  %r.i1 = trunc i64 %gt.i64 to i1, !dbg !267
  ret i1 %r.i1, !dbg !267
}

define void @bare_scheduler_suspend(ptr %0) !dbg !268 {
entry:
  %sched = alloca ptr, align 8, !dbg !267
  store ptr %0, ptr %sched, align 8, !dbg !267
  %sched1 = load ptr, ptr %sched, align 8, !dbg !271
  %v.i64 = ptrtoint ptr %sched1 to i64, !dbg !271
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !271
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !271
  %state = load i64, ptr %field, align 8, !dbg !271
  %a.ptr = inttoptr i64 %state to ptr, !dbg !271
  %call = call ptr @bare_scheduler_state_name(ptr %a.ptr), !dbg !271
  %r.nat = ptrtoint ptr %call to i64, !dbg !271
  %name = alloca i64, align 8, !dbg !271
  store i64 %r.nat, ptr %name, align 8, !dbg !271
    #dbg_declare(ptr %name, !270, !DIExpression(), !272)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !271
  %cond = trunc i64 %streq to i1, !dbg !271
  br i1 %cond, label %then, label %else, !dbg !271

then:                                             ; preds = %entry
  %sched2 = load ptr, ptr %sched, align 8, !dbg !273
  %v.i643 = ptrtoint ptr %sched2 to i64, !dbg !273
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !273
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !273
  store i64 2, ptr %field5, align 8, !dbg !273
  br label %merge, !dbg !273

else:                                             ; preds = %entry
  br label %merge, !dbg !273

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 2, %then ], [ 0, %else ], !dbg !273
  ret void, !dbg !273
}

define void @bare_scheduler_shutdown(ptr %0) !dbg !274 {
entry:
  %sched = alloca ptr, align 8, !dbg !273
  store ptr %0, ptr %sched, align 8, !dbg !273
  %sched1 = load ptr, ptr %sched, align 8, !dbg !275
  %v.i64 = ptrtoint ptr %sched1 to i64, !dbg !275
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !275
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !275
  store i64 3, ptr %field, align 8, !dbg !275
  ret void, !dbg !275
}

define ptr @new_bare_timer(i64 %0, i64 %1) !dbg !276 {
entry:
  %id = alloca i64, align 8, !dbg !275
  store i64 %0, ptr %id, align 8, !dbg !275
  %deadline_ns = alloca i64, align 8, !dbg !275
  store i64 %1, ptr %deadline_ns, align 8, !dbg !275
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !277
  %id1 = load i64, ptr %id, align 8, !dbg !277
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !277
  store i64 %id1, ptr %field, align 8, !dbg !277
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !277
  store i64 0, ptr %field2, align 8, !dbg !277
  %deadline_ns3 = load i64, ptr %deadline_ns, align 8, !dbg !277
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !277
  store i64 %deadline_ns3, ptr %field4, align 8, !dbg !277
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !277
  store i64 0, ptr %field5, align 8, !dbg !277
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !277
  store i64 0, ptr %field6, align 8, !dbg !277
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !277
  store i64 0, ptr %field7, align 8, !dbg !277
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !277
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !277
  ret ptr %ret.ptr, !dbg !277
}

define i1 @bare_timer_arm(ptr %0) !dbg !278 {
entry:
  %timer = alloca ptr, align 8, !dbg !277
  store ptr %0, ptr %timer, align 8, !dbg !277
  %timer1 = load ptr, ptr %timer, align 8, !dbg !281
  %v.i64 = ptrtoint ptr %timer1 to i64, !dbg !281
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !281
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !281
  %state = load i64, ptr %field, align 8, !dbg !281
  %a.ptr = inttoptr i64 %state to ptr, !dbg !281
  %call = call ptr @bare_timer_state_name(ptr %a.ptr), !dbg !281
  %r.nat = ptrtoint ptr %call to i64, !dbg !281
  %name = alloca i64, align 8, !dbg !281
  store i64 %r.nat, ptr %name, align 8, !dbg !281
    #dbg_declare(ptr %name, !280, !DIExpression(), !282)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !281
  %cond = trunc i64 %streq to i1, !dbg !281
  br i1 %cond, label %then, label %else, !dbg !281

then:                                             ; preds = %entry
  %timer2 = load ptr, ptr %timer, align 8, !dbg !283
  %v.i643 = ptrtoint ptr %timer2 to i64, !dbg !283
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !283
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !283
  store i64 1, ptr %field5, align 8, !dbg !283
  ret i1 true, !dbg !284

else:                                             ; preds = %entry
  br label %merge, !dbg !284

merge:                                            ; preds = %else
  ret i1 false, !dbg !285
}

define i1 @bare_timer_check(ptr %0, i64 %1) !dbg !286 {
entry:
  %timer = alloca ptr, align 8, !dbg !285
  store ptr %0, ptr %timer, align 8, !dbg !285
  %now_ns = alloca i64, align 8, !dbg !285
  store i64 %1, ptr %now_ns, align 8, !dbg !285
  %timer1 = load ptr, ptr %timer, align 8, !dbg !289
  %v.i64 = ptrtoint ptr %timer1 to i64, !dbg !289
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !289
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !289
  %state = load i64, ptr %field, align 8, !dbg !289
  %a.ptr = inttoptr i64 %state to ptr, !dbg !289
  %call = call ptr @bare_timer_state_name(ptr %a.ptr), !dbg !289
  %r.nat = ptrtoint ptr %call to i64, !dbg !289
  %name = alloca i64, align 8, !dbg !289
  store i64 %r.nat, ptr %name, align 8, !dbg !289
    #dbg_declare(ptr %name, !288, !DIExpression(), !290)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !289
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !289
  %strne = zext i1 %strne.cmp to i64, !dbg !289
  %cond = trunc i64 %strne to i1, !dbg !289
  br i1 %cond, label %then, label %else, !dbg !289

then:                                             ; preds = %entry
  ret i1 false, !dbg !291

else:                                             ; preds = %entry
  br label %merge, !dbg !291

merge:                                            ; preds = %else
  %now_ns2 = load i64, ptr %now_ns, align 8, !dbg !291
  %timer3 = load ptr, ptr %timer, align 8, !dbg !291
  %v.i644 = ptrtoint ptr %timer3 to i64, !dbg !291
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !291
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !291
  %deadline_ns = load i64, ptr %field6, align 8, !dbg !291
  %ge = icmp sge i64 %now_ns2, %deadline_ns, !dbg !291
  %ge.i64 = zext i1 %ge to i64, !dbg !291
  %cond7 = trunc i64 %ge.i64 to i1, !dbg !291
  br i1 %cond7, label %then8, label %else9, !dbg !291

then8:                                            ; preds = %merge
  %timer11 = load ptr, ptr %timer, align 8, !dbg !291
  %v.i6412 = ptrtoint ptr %timer11 to i64, !dbg !291
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !291
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 4, !dbg !291
  %is_periodic = load i64, ptr %field14, align 8, !dbg !291
  %cond15 = trunc i64 %is_periodic to i1, !dbg !291
  br i1 %cond15, label %then16, label %else17, !dbg !291

else9:                                            ; preds = %merge
  br label %merge10, !dbg !292

merge10:                                          ; preds = %else9
  ret i1 false, !dbg !293

then16:                                           ; preds = %then8
  %timer19 = load ptr, ptr %timer, align 8, !dbg !294
  %v.i6420 = ptrtoint ptr %timer19 to i64, !dbg !294
  %s.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !294
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !294
  %deadline_ns23 = load i64, ptr %field22, align 8, !dbg !294
  %timer24 = load ptr, ptr %timer, align 8, !dbg !294
  %v.i6425 = ptrtoint ptr %timer24 to i64, !dbg !294
  %s.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !294
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 3, !dbg !294
  %period_ns = load i64, ptr %field27, align 8, !dbg !294
  %add = add i64 %deadline_ns23, %period_ns, !dbg !294
  %timer28 = load ptr, ptr %timer, align 8, !dbg !294
  %v.i6429 = ptrtoint ptr %timer28 to i64, !dbg !294
  %s.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !294
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 2, !dbg !294
  store i64 %add, ptr %field31, align 8, !dbg !294
  br label %merge18, !dbg !294

else17:                                           ; preds = %then8
  %timer32 = load ptr, ptr %timer, align 8, !dbg !295
  %v.i6433 = ptrtoint ptr %timer32 to i64, !dbg !295
  %s.ptr34 = inttoptr i64 %v.i6433 to ptr, !dbg !295
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 1, !dbg !295
  store i64 2, ptr %field35, align 8, !dbg !295
  br label %merge18, !dbg !295

merge18:                                          ; preds = %else17, %then16
  %ifval = phi i64 [ %add, %then16 ], [ 2, %else17 ], !dbg !295
  ret i1 true, !dbg !292
}

define i1 @bare_timer_cancel(ptr %0) !dbg !296 {
entry:
  %timer = alloca ptr, align 8, !dbg !293
  store ptr %0, ptr %timer, align 8, !dbg !293
  %timer1 = load ptr, ptr %timer, align 8, !dbg !299
  %v.i64 = ptrtoint ptr %timer1 to i64, !dbg !299
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !299
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !299
  %state = load i64, ptr %field, align 8, !dbg !299
  %a.ptr = inttoptr i64 %state to ptr, !dbg !299
  %call = call ptr @bare_timer_state_name(ptr %a.ptr), !dbg !299
  %r.nat = ptrtoint ptr %call to i64, !dbg !299
  %name = alloca i64, align 8, !dbg !299
  store i64 %r.nat, ptr %name, align 8, !dbg !299
    #dbg_declare(ptr %name, !298, !DIExpression(), !300)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !299
  %cond = trunc i64 %streq to i1, !dbg !299
  br i1 %cond, label %then, label %else, !dbg !299

then:                                             ; preds = %entry
  %timer2 = load ptr, ptr %timer, align 8, !dbg !301
  %v.i643 = ptrtoint ptr %timer2 to i64, !dbg !301
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !301
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !301
  store i64 3, ptr %field5, align 8, !dbg !301
  ret i1 true, !dbg !302

else:                                             ; preds = %entry
  br label %merge, !dbg !302

merge:                                            ; preds = %else
  ret i1 false, !dbg !303
}

define i64 @bare_timer_state(ptr %0) !dbg !304 {
entry:
  %timer = alloca ptr, align 8, !dbg !303
  store ptr %0, ptr %timer, align 8, !dbg !303
  %timer1 = load ptr, ptr %timer, align 8, !dbg !305
  %v.i64 = ptrtoint ptr %timer1 to i64, !dbg !305
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !305
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !305
  %state = load i64, ptr %field, align 8, !dbg !305
  ret i64 %state, !dbg !305
}

define ptr @new_bare_timer_wheel() !dbg !306 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !307
  %call = call i64 @List.new(), !dbg !307
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !307
  store i64 %call, ptr %field, align 8, !dbg !307
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !307
  store i64 0, ptr %field1, align 8, !dbg !307
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !307
  store i64 0, ptr %field2, align 8, !dbg !307
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !307
  store i64 0, ptr %field3, align 8, !dbg !307
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !307
  store i64 0, ptr %field4, align 8, !dbg !307
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !307
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !307
  ret ptr %ret.ptr, !dbg !307
}

define void @bare_timer_wheel_add(ptr %0, ptr %1) !dbg !308 {
entry:
  %wheel = alloca ptr, align 8, !dbg !307
  store ptr %0, ptr %wheel, align 8, !dbg !307
  %timer = alloca ptr, align 8, !dbg !307
  store ptr %1, ptr %timer, align 8, !dbg !307
  %timer1 = load ptr, ptr %timer, align 8, !dbg !311
  %v.i64 = ptrtoint ptr %timer1 to i64, !dbg !311
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !311
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !311
  %state = load i64, ptr %field, align 8, !dbg !311
  %a.ptr = inttoptr i64 %state to ptr, !dbg !311
  %call = call ptr @bare_timer_state_name(ptr %a.ptr), !dbg !311
  %r.nat = ptrtoint ptr %call to i64, !dbg !311
  %name = alloca i64, align 8, !dbg !311
  store i64 %r.nat, ptr %name, align 8, !dbg !311
    #dbg_declare(ptr %name, !310, !DIExpression(), !312)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !311
  %cond = trunc i64 %streq to i1, !dbg !311
  br i1 %cond, label %then, label %else, !dbg !311

then:                                             ; preds = %entry
  %wheel2 = load ptr, ptr %wheel, align 8, !dbg !313
  %v.i643 = ptrtoint ptr %wheel2 to i64, !dbg !313
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !313
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !313
  %active_count = load i64, ptr %field5, align 8, !dbg !313
  %add = add i64 %active_count, 1, !dbg !313
  %wheel6 = load ptr, ptr %wheel, align 8, !dbg !313
  %v.i647 = ptrtoint ptr %wheel6 to i64, !dbg !313
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !313
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !313
  store i64 %add, ptr %field9, align 8, !dbg !313
  %wheel10 = load ptr, ptr %wheel, align 8, !dbg !313
  %v.i6411 = ptrtoint ptr %wheel10 to i64, !dbg !313
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !313
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 4, !dbg !313
  %has_pending = load i64, ptr %field13, align 8, !dbg !313
  %not.cmp = icmp eq i64 %has_pending, 0, !dbg !313
  %not = zext i1 %not.cmp to i64, !dbg !313
  %cond14 = trunc i64 %not to i1, !dbg !313
  br i1 %cond14, label %then15, label %else16, !dbg !313

else:                                             ; preds = %entry
  br label %merge, !dbg !314

merge:                                            ; preds = %else, %merge17
  %ifval53 = phi i64 [ %ifval52, %merge17 ], [ 0, %else ], !dbg !314
  %wheel54 = load ptr, ptr %wheel, align 8, !dbg !314
  %v.i6455 = ptrtoint ptr %wheel54 to i64, !dbg !314
  %s.ptr56 = inttoptr i64 %v.i6455 to ptr, !dbg !314
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 0, !dbg !314
  %timers = load i64, ptr %field57, align 8, !dbg !314
  %timer58 = load ptr, ptr %timer, align 8, !dbg !314
  %v.i6459 = ptrtoint ptr %timer58 to i64, !dbg !314
  %call60 = call i64 @List.push(i64 %timers, i64 %v.i6459), !dbg !314
  ret void, !dbg !314

then15:                                           ; preds = %then
  %timer18 = load ptr, ptr %timer, align 8, !dbg !315
  %v.i6419 = ptrtoint ptr %timer18 to i64, !dbg !315
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !315
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 2, !dbg !315
  %deadline_ns = load i64, ptr %field21, align 8, !dbg !315
  %wheel22 = load ptr, ptr %wheel, align 8, !dbg !315
  %v.i6423 = ptrtoint ptr %wheel22 to i64, !dbg !315
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !315
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 3, !dbg !315
  store i64 %deadline_ns, ptr %field25, align 8, !dbg !315
  %wheel26 = load ptr, ptr %wheel, align 8, !dbg !316
  %v.i6427 = ptrtoint ptr %wheel26 to i64, !dbg !316
  %s.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !316
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 4, !dbg !316
  store i64 1, ptr %field29, align 8, !dbg !316
  br label %merge17, !dbg !316

else16:                                           ; preds = %then
  %timer30 = load ptr, ptr %timer, align 8, !dbg !316
  %v.i6431 = ptrtoint ptr %timer30 to i64, !dbg !316
  %s.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !316
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 2, !dbg !316
  %deadline_ns34 = load i64, ptr %field33, align 8, !dbg !316
  %wheel35 = load ptr, ptr %wheel, align 8, !dbg !316
  %v.i6436 = ptrtoint ptr %wheel35 to i64, !dbg !316
  %s.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !316
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 3, !dbg !316
  %next_expiry_ns = load i64, ptr %field38, align 8, !dbg !316
  %lt = icmp slt i64 %deadline_ns34, %next_expiry_ns, !dbg !316
  %lt.i64 = zext i1 %lt to i64, !dbg !316
  %cond39 = trunc i64 %lt.i64 to i1, !dbg !316
  br i1 %cond39, label %then40, label %else41, !dbg !316

merge17:                                          ; preds = %merge42, %then15
  %ifval52 = phi i64 [ 1, %then15 ], [ %ifval, %merge42 ], !dbg !314
  br label %merge, !dbg !314

then40:                                           ; preds = %else16
  %timer43 = load ptr, ptr %timer, align 8, !dbg !314
  %v.i6444 = ptrtoint ptr %timer43 to i64, !dbg !314
  %s.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !314
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 2, !dbg !314
  %deadline_ns47 = load i64, ptr %field46, align 8, !dbg !314
  %wheel48 = load ptr, ptr %wheel, align 8, !dbg !314
  %v.i6449 = ptrtoint ptr %wheel48 to i64, !dbg !314
  %s.ptr50 = inttoptr i64 %v.i6449 to ptr, !dbg !314
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 3, !dbg !314
  store i64 %deadline_ns47, ptr %field51, align 8, !dbg !314
  br label %merge42, !dbg !314

else41:                                           ; preds = %else16
  br label %merge42, !dbg !314

merge42:                                          ; preds = %else41, %then40
  %ifval = phi i64 [ %deadline_ns47, %then40 ], [ 0, %else41 ], !dbg !314
  br label %merge17, !dbg !314
}

define i64 @bare_timer_wheel_tick(ptr %0, i64 %1) !dbg !317 {
entry:
  %wheel = alloca ptr, align 8, !dbg !314
  store ptr %0, ptr %wheel, align 8, !dbg !314
  %now_ns = alloca i64, align 8, !dbg !314
  store i64 %1, ptr %now_ns, align 8, !dbg !314
  %now_ns1 = load i64, ptr %now_ns, align 8, !dbg !329
  %wheel2 = load ptr, ptr %wheel, align 8, !dbg !329
  %v.i64 = ptrtoint ptr %wheel2 to i64, !dbg !329
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !329
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !329
  store i64 %now_ns1, ptr %field, align 8, !dbg !329
  %expired_count = alloca i64, align 8, !dbg !330
  store i64 0, ptr %expired_count, align 8, !dbg !330
    #dbg_declare(ptr %expired_count, !319, !DIExpression(), !331)
  %new_timers = alloca i64, align 8, !dbg !332
  %call = call i64 @List.new(), !dbg !332
  store i64 %call, ptr %new_timers, align 8, !dbg !332
    #dbg_declare(ptr %new_timers, !320, !DIExpression(), !333)
  %new_active = alloca i64, align 8, !dbg !334
  store i64 0, ptr %new_active, align 8, !dbg !334
    #dbg_declare(ptr %new_active, !321, !DIExpression(), !335)
  %new_next = alloca i64, align 8, !dbg !336
  store i64 0, ptr %new_next, align 8, !dbg !336
    #dbg_declare(ptr %new_next, !322, !DIExpression(), !337)
  %has_next = alloca i64, align 8, !dbg !338
  store i64 0, ptr %has_next, align 8, !dbg !338
    #dbg_declare(ptr %has_next, !323, !DIExpression(), !339)
  %wheel3 = load ptr, ptr %wheel, align 8, !dbg !340
  %v.i644 = ptrtoint ptr %wheel3 to i64, !dbg !340
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !340
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !340
  %timers = load i64, ptr %field6, align 8, !dbg !340
  %call7 = call i64 @List.len(i64 %timers), !dbg !340
  %len = alloca i64, align 8, !dbg !340
  store i64 %call7, ptr %len, align 8, !dbg !340
    #dbg_declare(ptr %len, !324, !DIExpression(), !341)
  %i = alloca i64, align 8, !dbg !342
  store i64 0, ptr %i, align 8, !dbg !342
    #dbg_declare(ptr %i, !325, !DIExpression(), !343)
  br label %while.cond, !dbg !344

while.cond:                                       ; preds = %merge30, %entry
  %i8 = load i64, ptr %i, align 8, !dbg !344
  %lt = icmp slt i64 %i8, %call7, !dbg !344
  %lt.i64 = zext i1 %lt to i64, !dbg !344
  %cond = trunc i64 %lt.i64 to i1, !dbg !344
  br i1 %cond, label %while.body, label %while.end, !dbg !344

while.body:                                       ; preds = %while.cond
  %timer = alloca ptr, align 8, !dbg !345
  %wheel9 = load ptr, ptr %wheel, align 8, !dbg !345
  %v.i6410 = ptrtoint ptr %wheel9 to i64, !dbg !345
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !345
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !345
  %timers13 = load i64, ptr %field12, align 8, !dbg !345
  %i14 = load i64, ptr %i, align 8, !dbg !345
  %idx = call i64 @List.__index(i64 %timers13, i64 %i14), !dbg !345
  store i64 %idx, ptr %timer, align 8, !dbg !345
    #dbg_declare(ptr %timer, !326, !DIExpression(), !346)
  %timer15 = load ptr, ptr %timer, align 8, !dbg !347
  %v.i6416 = ptrtoint ptr %timer15 to i64, !dbg !347
  %now_ns17 = load i64, ptr %now_ns, align 8, !dbg !347
  %a.ptr = inttoptr i64 %v.i6416 to ptr, !dbg !347
  %call18 = call i1 @bare_timer_check(ptr %a.ptr, i64 %now_ns17), !dbg !347
  %p.nat = zext i1 %call18 to i64, !dbg !347
  %checked = alloca i64, align 8, !dbg !347
  store i64 %p.nat, ptr %checked, align 8, !dbg !347
    #dbg_declare(ptr %checked, !327, !DIExpression(), !348)
  %cond19 = trunc i64 %p.nat to i1, !dbg !347
  br i1 %cond19, label %then, label %else, !dbg !347

while.end:                                        ; preds = %while.cond
  %new_timers68 = load i64, ptr %new_timers, align 8, !dbg !349
  %wheel69 = load ptr, ptr %wheel, align 8, !dbg !349
  %v.i6470 = ptrtoint ptr %wheel69 to i64, !dbg !349
  %s.ptr71 = inttoptr i64 %v.i6470 to ptr, !dbg !349
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 0, !dbg !349
  store i64 %new_timers68, ptr %field72, align 8, !dbg !349
  %new_active73 = load i64, ptr %new_active, align 8, !dbg !350
  %wheel74 = load ptr, ptr %wheel, align 8, !dbg !350
  %v.i6475 = ptrtoint ptr %wheel74 to i64, !dbg !350
  %s.ptr76 = inttoptr i64 %v.i6475 to ptr, !dbg !350
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 1, !dbg !350
  store i64 %new_active73, ptr %field77, align 8, !dbg !350
  %new_next78 = load i64, ptr %new_next, align 8, !dbg !351
  %wheel79 = load ptr, ptr %wheel, align 8, !dbg !351
  %v.i6480 = ptrtoint ptr %wheel79 to i64, !dbg !351
  %s.ptr81 = inttoptr i64 %v.i6480 to ptr, !dbg !351
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 3, !dbg !351
  store i64 %new_next78, ptr %field82, align 8, !dbg !351
  %has_next83 = load i64, ptr %has_next, align 8, !dbg !352
  %wheel84 = load ptr, ptr %wheel, align 8, !dbg !352
  %v.i6485 = ptrtoint ptr %wheel84 to i64, !dbg !352
  %s.ptr86 = inttoptr i64 %v.i6485 to ptr, !dbg !352
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr86, i32 0, i32 4, !dbg !352
  store i64 %has_next83, ptr %field87, align 8, !dbg !352
  %expired_count88 = load i64, ptr %expired_count, align 8, !dbg !353
  ret i64 %expired_count88, !dbg !353

then:                                             ; preds = %while.body
  %expired_count20 = load i64, ptr %expired_count, align 8, !dbg !354
  %add = add i64 %expired_count20, 1, !dbg !354
  store i64 %add, ptr %expired_count, align 8, !dbg !354
  br label %merge, !dbg !354

else:                                             ; preds = %while.body
  br label %merge, !dbg !354

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !354
  %timer21 = load ptr, ptr %timer, align 8, !dbg !355
  %v.i6422 = ptrtoint ptr %timer21 to i64, !dbg !355
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !355
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 1, !dbg !355
  %state = load i64, ptr %field24, align 8, !dbg !355
  %a.ptr25 = inttoptr i64 %state to ptr, !dbg !355
  %call26 = call ptr @bare_timer_state_name(ptr %a.ptr25), !dbg !355
  %r.nat = ptrtoint ptr %call26 to i64, !dbg !355
  %tname = alloca i64, align 8, !dbg !355
  store i64 %r.nat, ptr %tname, align 8, !dbg !355
    #dbg_declare(ptr %tname, !328, !DIExpression(), !356)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !355
  %cond27 = trunc i64 %streq to i1, !dbg !355
  br i1 %cond27, label %then28, label %else29, !dbg !355

then28:                                           ; preds = %merge
  %new_active31 = load i64, ptr %new_active, align 8, !dbg !357
  %add32 = add i64 %new_active31, 1, !dbg !357
  store i64 %add32, ptr %new_active, align 8, !dbg !357
  %has_next33 = load i64, ptr %has_next, align 8, !dbg !357
  %not.cmp = icmp eq i64 %has_next33, 0, !dbg !357
  %not = zext i1 %not.cmp to i64, !dbg !357
  %cond34 = trunc i64 %not to i1, !dbg !357
  br i1 %cond34, label %then35, label %else36, !dbg !357

else29:                                           ; preds = %merge
  br label %merge30, !dbg !358

merge30:                                          ; preds = %else29, %merge37
  %ifval61 = phi i64 [ %ifval60, %merge37 ], [ 0, %else29 ], !dbg !358
  %new_timers62 = load i64, ptr %new_timers, align 8, !dbg !358
  %timer63 = load ptr, ptr %timer, align 8, !dbg !358
  %v.i6464 = ptrtoint ptr %timer63 to i64, !dbg !358
  %call65 = call i64 @List.push(i64 %new_timers62, i64 %v.i6464), !dbg !358
  %i66 = load i64, ptr %i, align 8, !dbg !359
  %add67 = add i64 %i66, 1, !dbg !359
  store i64 %add67, ptr %i, align 8, !dbg !359
  br label %while.cond, !dbg !359

then35:                                           ; preds = %then28
  %timer38 = load ptr, ptr %timer, align 8, !dbg !360
  %v.i6439 = ptrtoint ptr %timer38 to i64, !dbg !360
  %s.ptr40 = inttoptr i64 %v.i6439 to ptr, !dbg !360
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 2, !dbg !360
  %deadline_ns = load i64, ptr %field41, align 8, !dbg !360
  store i64 %deadline_ns, ptr %new_next, align 8, !dbg !360
  store i64 1, ptr %has_next, align 8, !dbg !361
  br label %merge37, !dbg !361

else36:                                           ; preds = %then28
  %timer42 = load ptr, ptr %timer, align 8, !dbg !361
  %v.i6443 = ptrtoint ptr %timer42 to i64, !dbg !361
  %s.ptr44 = inttoptr i64 %v.i6443 to ptr, !dbg !361
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 2, !dbg !361
  %deadline_ns46 = load i64, ptr %field45, align 8, !dbg !361
  %new_next47 = load i64, ptr %new_next, align 8, !dbg !361
  %lt48 = icmp slt i64 %deadline_ns46, %new_next47, !dbg !361
  %lt.i6449 = zext i1 %lt48 to i64, !dbg !361
  %cond50 = trunc i64 %lt.i6449 to i1, !dbg !361
  br i1 %cond50, label %then51, label %else52, !dbg !361

merge37:                                          ; preds = %merge53, %then35
  %ifval60 = phi i64 [ 1, %then35 ], [ %ifval59, %merge53 ], !dbg !358
  br label %merge30, !dbg !358

then51:                                           ; preds = %else36
  %timer54 = load ptr, ptr %timer, align 8, !dbg !358
  %v.i6455 = ptrtoint ptr %timer54 to i64, !dbg !358
  %s.ptr56 = inttoptr i64 %v.i6455 to ptr, !dbg !358
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 2, !dbg !358
  %deadline_ns58 = load i64, ptr %field57, align 8, !dbg !358
  store i64 %deadline_ns58, ptr %new_next, align 8, !dbg !358
  br label %merge53, !dbg !358

else52:                                           ; preds = %else36
  br label %merge53, !dbg !358

merge53:                                          ; preds = %else52, %then51
  %ifval59 = phi i64 [ %deadline_ns58, %then51 ], [ 0, %else52 ], !dbg !358
  br label %merge37, !dbg !358
}

define i64 @bare_timer_wheel_next_deadline(ptr %0) !dbg !362 {
entry:
  %wheel = alloca ptr, align 8, !dbg !353
  store ptr %0, ptr %wheel, align 8, !dbg !353
  %wheel1 = load ptr, ptr %wheel, align 8, !dbg !363
  %v.i64 = ptrtoint ptr %wheel1 to i64, !dbg !363
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !363
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !363
  %next_expiry_ns = load i64, ptr %field, align 8, !dbg !363
  ret i64 %next_expiry_ns, !dbg !363
}

define i64 @bare_timer_wheel_active_count(ptr %0) !dbg !364 {
entry:
  %wheel = alloca ptr, align 8, !dbg !363
  store ptr %0, ptr %wheel, align 8, !dbg !363
  %wheel1 = load ptr, ptr %wheel, align 8, !dbg !365
  %v.i64 = ptrtoint ptr %wheel1 to i64, !dbg !365
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !365
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !365
  %active_count = load i64, ptr %field, align 8, !dbg !365
  ret i64 %active_count, !dbg !365
}

define i1 @bare_timer_wheel_has_pending(ptr %0) !dbg !366 {
entry:
  %wheel = alloca ptr, align 8, !dbg !365
  store ptr %0, ptr %wheel, align 8, !dbg !365
  %wheel1 = load ptr, ptr %wheel, align 8, !dbg !367
  %v.i64 = ptrtoint ptr %wheel1 to i64, !dbg !367
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !367
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !367
  %has_pending = load i64, ptr %field, align 8, !dbg !367
  %r.i1 = trunc i64 %has_pending to i1, !dbg !367
  ret i1 %r.i1, !dbg !367
}

define ptr @new_bare_async_config(i64 %0) !dbg !368 {
entry:
  %mode = alloca i64, align 8, !dbg !367
  store i64 %0, ptr %mode, align 8, !dbg !367
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !369
  %mode1 = load i64, ptr %mode, align 8, !dbg !369
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !369
  store i64 %mode1, ptr %field, align 8, !dbg !369
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !369
  store i64 32, ptr %field2, align 8, !dbg !369
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !369
  store i64 4096, ptr %field3, align 8, !dbg !369
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !369
  store i64 1000000, ptr %field4, align 8, !dbg !369
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !369
  store i64 1, ptr %field5, align 8, !dbg !369
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !369
  store i64 0, ptr %field6, align 8, !dbg !369
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !369
  store i64 0, ptr %field7, align 8, !dbg !369
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !369
  store i64 0, ptr %field8, align 8, !dbg !369
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !369
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !369
  ret ptr %ret.ptr, !dbg !369
}

define ptr @default_interrupt_config() !dbg !370 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !371
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !371
  store i64 0, ptr %field, align 8, !dbg !371
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !371
  store i64 16, ptr %field1, align 8, !dbg !371
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !371
  store i64 2048, ptr %field2, align 8, !dbg !371
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !371
  store i64 1000000, ptr %field3, align 8, !dbg !371
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !371
  store i64 1, ptr %field4, align 8, !dbg !371
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !371
  store i64 1, ptr %field5, align 8, !dbg !371
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !371
  store i64 1, ptr %field6, align 8, !dbg !371
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !371
  store i64 5000000000, ptr %field7, align 8, !dbg !371
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !371
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !371
  ret ptr %ret.ptr, !dbg !371
}

define ptr @default_poll_loop_config() !dbg !372 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !373
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !373
  store i64 1, ptr %field, align 8, !dbg !373
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !373
  store i64 32, ptr %field1, align 8, !dbg !373
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !373
  store i64 4096, ptr %field2, align 8, !dbg !373
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !373
  store i64 10000000, ptr %field3, align 8, !dbg !373
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !373
  store i64 1, ptr %field4, align 8, !dbg !373
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !373
  store i64 0, ptr %field5, align 8, !dbg !373
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !373
  store i64 0, ptr %field6, align 8, !dbg !373
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !373
  store i64 0, ptr %field7, align 8, !dbg !373
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !373
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !373
  ret ptr %ret.ptr, !dbg !373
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
!248 = !DILocation(line: 373, column: 36, scope: !214)
!249 = !DILocation(line: 381, column: 27, scope: !214)
!250 = !DILocation(line: 384, column: 35, scope: !214)
!251 = !DILocation(line: 385, column: 33, scope: !214)
!252 = !DILocation(line: 388, column: 35, scope: !214)
!253 = !DILocation(line: 398, column: 26, scope: !214)
!254 = !DILocation(line: 400, column: 26, scope: !214)
!255 = distinct !DISubprogram(name: "bare_scheduler_idle_count", linkageName: "bare_scheduler_idle_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!256 = !DILocation(line: 404, column: 5, scope: !255)
!257 = distinct !DISubprogram(name: "bare_scheduler_tick_count", linkageName: "bare_scheduler_tick_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!258 = !DILocation(line: 407, column: 5, scope: !257)
!259 = distinct !DISubprogram(name: "bare_scheduler_total_polls", linkageName: "bare_scheduler_total_polls", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!260 = !DILocation(line: 410, column: 5, scope: !259)
!261 = distinct !DISubprogram(name: "bare_scheduler_configure_watchdog", linkageName: "bare_scheduler_configure_watchdog", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!262 = !DILocation(line: 413, column: 27, scope: !261)
!263 = !DILocation(line: 414, column: 34, scope: !261)
!264 = distinct !DISubprogram(name: "bare_scheduler_watchdog_triggered", linkageName: "bare_scheduler_watchdog_triggered", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!265 = !DILocation(line: 420, column: 9, scope: !264)
!266 = !DILocation(line: 423, column: 9, scope: !264)
!267 = !DILocation(line: 425, column: 5, scope: !264)
!268 = distinct !DISubprogram(name: "bare_scheduler_suspend", linkageName: "bare_scheduler_suspend", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !269)
!269 = !{!270}
!270 = !DILocalVariable(name: "name", scope: !268, file: !1, line: 428, type: !41)
!271 = !DILocation(line: 428, column: 5, scope: !268)
!272 = !DILocation(line: 428, scope: !268)
!273 = !DILocation(line: 430, column: 21, scope: !268)
!274 = distinct !DISubprogram(name: "bare_scheduler_shutdown", linkageName: "bare_scheduler_shutdown", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!275 = !DILocation(line: 434, column: 17, scope: !274)
!276 = distinct !DISubprogram(name: "new_bare_timer", linkageName: "new_bare_timer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!277 = !DILocation(line: 439, column: 5, scope: !276)
!278 = distinct !DISubprogram(name: "bare_timer_arm", linkageName: "bare_timer_arm", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !279)
!279 = !{!280}
!280 = !DILocalVariable(name: "name", scope: !278, file: !1, line: 449, type: !41)
!281 = !DILocation(line: 449, column: 5, scope: !278)
!282 = !DILocation(line: 449, scope: !278)
!283 = !DILocation(line: 451, column: 21, scope: !278)
!284 = !DILocation(line: 452, column: 9, scope: !278)
!285 = !DILocation(line: 454, column: 5, scope: !278)
!286 = distinct !DISubprogram(name: "bare_timer_check", linkageName: "bare_timer_check", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !287)
!287 = !{!288}
!288 = !DILocalVariable(name: "name", scope: !286, file: !1, line: 457, type: !41)
!289 = !DILocation(line: 457, column: 5, scope: !286)
!290 = !DILocation(line: 457, scope: !286)
!291 = !DILocation(line: 459, column: 9, scope: !286)
!292 = !DILocation(line: 467, column: 9, scope: !286)
!293 = !DILocation(line: 469, column: 5, scope: !286)
!294 = !DILocation(line: 463, column: 31, scope: !286)
!295 = !DILocation(line: 465, column: 25, scope: !286)
!296 = distinct !DISubprogram(name: "bare_timer_cancel", linkageName: "bare_timer_cancel", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !297)
!297 = !{!298}
!298 = !DILocalVariable(name: "name", scope: !296, file: !1, line: 472, type: !41)
!299 = !DILocation(line: 472, column: 5, scope: !296)
!300 = !DILocation(line: 472, scope: !296)
!301 = !DILocation(line: 474, column: 21, scope: !296)
!302 = !DILocation(line: 475, column: 9, scope: !296)
!303 = !DILocation(line: 477, column: 5, scope: !296)
!304 = distinct !DISubprogram(name: "bare_timer_state", linkageName: "bare_timer_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!305 = !DILocation(line: 480, column: 5, scope: !304)
!306 = distinct !DISubprogram(name: "new_bare_timer_wheel", linkageName: "new_bare_timer_wheel", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!307 = !DILocation(line: 483, column: 5, scope: !306)
!308 = distinct !DISubprogram(name: "bare_timer_wheel_add", linkageName: "bare_timer_wheel_add", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !309)
!309 = !{!310}
!310 = !DILocalVariable(name: "name", scope: !308, file: !1, line: 492, type: !41)
!311 = !DILocation(line: 492, column: 5, scope: !308)
!312 = !DILocation(line: 492, scope: !308)
!313 = !DILocation(line: 494, column: 28, scope: !308)
!314 = !DILocation(line: 500, column: 38, scope: !308)
!315 = !DILocation(line: 496, column: 34, scope: !308)
!316 = !DILocation(line: 497, column: 31, scope: !308)
!317 = distinct !DISubprogram(name: "bare_timer_wheel_tick", linkageName: "bare_timer_wheel_tick", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !318)
!318 = !{!319, !320, !321, !322, !323, !324, !325, !326, !327, !328}
!319 = !DILocalVariable(name: "expired_count", scope: !317, file: !1, line: 508, type: !41)
!320 = !DILocalVariable(name: "new_timers", scope: !317, file: !1, line: 509, type: !41)
!321 = !DILocalVariable(name: "new_active", scope: !317, file: !1, line: 510, type: !41)
!322 = !DILocalVariable(name: "new_next", scope: !317, file: !1, line: 511, type: !41)
!323 = !DILocalVariable(name: "has_next", scope: !317, file: !1, line: 512, type: !41)
!324 = !DILocalVariable(name: "len", scope: !317, file: !1, line: 513, type: !41)
!325 = !DILocalVariable(name: "i", scope: !317, file: !1, line: 514, type: !41)
!326 = !DILocalVariable(name: "timer", scope: !317, file: !1, line: 516, type: !41)
!327 = !DILocalVariable(name: "checked", scope: !317, file: !1, line: 517, type: !41)
!328 = !DILocalVariable(name: "tname", scope: !317, file: !1, line: 521, type: !41)
!329 = !DILocation(line: 507, column: 22, scope: !317)
!330 = !DILocation(line: 508, column: 5, scope: !317)
!331 = !DILocation(line: 508, scope: !317)
!332 = !DILocation(line: 509, column: 5, scope: !317)
!333 = !DILocation(line: 509, scope: !317)
!334 = !DILocation(line: 510, column: 5, scope: !317)
!335 = !DILocation(line: 510, scope: !317)
!336 = !DILocation(line: 511, column: 5, scope: !317)
!337 = !DILocation(line: 511, scope: !317)
!338 = !DILocation(line: 512, column: 5, scope: !317)
!339 = !DILocation(line: 512, scope: !317)
!340 = !DILocation(line: 513, column: 5, scope: !317)
!341 = !DILocation(line: 513, scope: !317)
!342 = !DILocation(line: 514, column: 5, scope: !317)
!343 = !DILocation(line: 514, scope: !317)
!344 = !DILocation(line: 515, column: 5, scope: !317)
!345 = !DILocation(line: 516, column: 9, scope: !317)
!346 = !DILocation(line: 516, scope: !317)
!347 = !DILocation(line: 517, column: 9, scope: !317)
!348 = !DILocation(line: 517, scope: !317)
!349 = !DILocation(line: 536, column: 18, scope: !317)
!350 = !DILocation(line: 537, column: 24, scope: !317)
!351 = !DILocation(line: 538, column: 26, scope: !317)
!352 = !DILocation(line: 539, column: 23, scope: !317)
!353 = !DILocation(line: 540, column: 5, scope: !317)
!354 = !DILocation(line: 519, column: 27, scope: !317)
!355 = !DILocation(line: 521, column: 9, scope: !317)
!356 = !DILocation(line: 521, scope: !317)
!357 = !DILocation(line: 523, column: 24, scope: !317)
!358 = !DILocation(line: 529, column: 30, scope: !317)
!359 = !DILocation(line: 534, column: 11, scope: !317)
!360 = !DILocation(line: 525, column: 26, scope: !317)
!361 = !DILocation(line: 526, column: 26, scope: !317)
!362 = distinct !DISubprogram(name: "bare_timer_wheel_next_deadline", linkageName: "bare_timer_wheel_next_deadline", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!363 = !DILocation(line: 543, column: 5, scope: !362)
!364 = distinct !DISubprogram(name: "bare_timer_wheel_active_count", linkageName: "bare_timer_wheel_active_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!365 = !DILocation(line: 546, column: 5, scope: !364)
!366 = distinct !DISubprogram(name: "bare_timer_wheel_has_pending", linkageName: "bare_timer_wheel_has_pending", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!367 = !DILocation(line: 549, column: 5, scope: !366)
!368 = distinct !DISubprogram(name: "new_bare_async_config", linkageName: "new_bare_async_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!369 = !DILocation(line: 554, column: 5, scope: !368)
!370 = distinct !DISubprogram(name: "default_interrupt_config", linkageName: "default_interrupt_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!371 = !DILocation(line: 566, column: 5, scope: !370)
!372 = distinct !DISubprogram(name: "default_poll_loop_config", linkageName: "default_poll_loop_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!373 = !DILocation(line: 578, column: 5, scope: !372)
