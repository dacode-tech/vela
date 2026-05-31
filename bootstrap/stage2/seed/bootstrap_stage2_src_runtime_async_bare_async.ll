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

define i64 @BareTask.__field_get_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %id = load i64, ptr %f.ptr, align 8
  ret i64 %id
}

define i64 @BareTask.__field_set_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTask.__field_get_state(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %state = load i64, ptr %f.ptr, align 8
  ret i64 %state
}

define i64 @BareTask.__field_set_state(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTask.__field_get_priority(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %priority = load i64, ptr %f.ptr, align 8
  ret i64 %priority
}

define i64 @BareTask.__field_set_priority(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTask.__field_get_poll_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %poll_count = load i64, ptr %f.ptr, align 8
  ret i64 %poll_count
}

define i64 @BareTask.__field_set_poll_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTask.__field_get_max_polls(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %max_polls = load i64, ptr %f.ptr, align 8
  ret i64 %max_polls
}

define i64 @BareTask.__field_set_max_polls(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTask.__field_get_deadline_ns(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %deadline_ns = load i64, ptr %f.ptr, align 8
  ret i64 %deadline_ns
}

define i64 @BareTask.__field_set_deadline_ns(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTask.__field_get_has_deadline(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %has_deadline = load i64, ptr %f.ptr, align 8
  ret i64 %has_deadline
}

define i64 @BareTask.__field_set_has_deadline(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTask.__field_get_stack_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %stack_size = load i64, ptr %f.ptr, align 8
  ret i64 %stack_size
}

define i64 @BareTask.__field_set_stack_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTask.__field_get_last_poll_ns(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  %last_poll_ns = load i64, ptr %f.ptr, align 8
  ret i64 %last_poll_ns
}

define i64 @BareTask.__field_set_last_poll_ns(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTask.__field_get_wake_pending(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  %wake_pending = load i64, ptr %f.ptr, align 8
  ret i64 %wake_pending
}

define i64 @BareTask.__field_set_wake_pending(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareScheduler.__field_get_mode(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %mode = load i64, ptr %f.ptr, align 8
  ret i64 %mode
}

define i64 @BareScheduler.__field_set_mode(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareScheduler.__field_get_state(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %state = load i64, ptr %f.ptr, align 8
  ret i64 %state
}

define i64 @BareScheduler.__field_set_state(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareScheduler.__field_get_tasks(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %tasks = load i64, ptr %f.ptr, align 8
  ret i64 %tasks
}

define i64 @BareScheduler.__field_set_tasks(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareScheduler.__field_get_ready_queue(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %ready_queue = load i64, ptr %f.ptr, align 8
  ret i64 %ready_queue
}

define i64 @BareScheduler.__field_set_ready_queue(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareScheduler.__field_get_current_task_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %current_task_id = load i64, ptr %f.ptr, align 8
  ret i64 %current_task_id
}

define i64 @BareScheduler.__field_set_current_task_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareScheduler.__field_get_has_current(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %has_current = load i64, ptr %f.ptr, align 8
  ret i64 %has_current
}

define i64 @BareScheduler.__field_set_has_current(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareScheduler.__field_get_tick_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %tick_count = load i64, ptr %f.ptr, align 8
  ret i64 %tick_count
}

define i64 @BareScheduler.__field_set_tick_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareScheduler.__field_get_max_tasks(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %max_tasks = load i64, ptr %f.ptr, align 8
  ret i64 %max_tasks
}

define i64 @BareScheduler.__field_set_max_tasks(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareScheduler.__field_get_total_polls(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  %total_polls = load i64, ptr %f.ptr, align 8
  ret i64 %total_polls
}

define i64 @BareScheduler.__field_set_total_polls(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareScheduler.__field_get_idle_polls(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  %idle_polls = load i64, ptr %f.ptr, align 8
  ret i64 %idle_polls
}

define i64 @BareScheduler.__field_set_idle_polls(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareScheduler.__field_get_enable_watchdog(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  %enable_watchdog = load i64, ptr %f.ptr, align 8
  ret i64 %enable_watchdog
}

define i64 @BareScheduler.__field_set_enable_watchdog(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareScheduler.__field_get_watchdog_timeout_polls(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11
  %watchdog_timeout_polls = load i64, ptr %f.ptr, align 8
  ret i64 %watchdog_timeout_polls
}

define i64 @BareScheduler.__field_set_watchdog_timeout_polls(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTimer.__field_get_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %id = load i64, ptr %f.ptr, align 8
  ret i64 %id
}

define i64 @BareTimer.__field_set_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTimer.__field_get_state(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %state = load i64, ptr %f.ptr, align 8
  ret i64 %state
}

define i64 @BareTimer.__field_set_state(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTimer.__field_get_deadline_ns(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %deadline_ns = load i64, ptr %f.ptr, align 8
  ret i64 %deadline_ns
}

define i64 @BareTimer.__field_set_deadline_ns(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTimer.__field_get_period_ns(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %period_ns = load i64, ptr %f.ptr, align 8
  ret i64 %period_ns
}

define i64 @BareTimer.__field_set_period_ns(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTimer.__field_get_is_periodic(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %is_periodic = load i64, ptr %f.ptr, align 8
  ret i64 %is_periodic
}

define i64 @BareTimer.__field_set_is_periodic(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTimer.__field_get_callback_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %callback_id = load i64, ptr %f.ptr, align 8
  ret i64 %callback_id
}

define i64 @BareTimer.__field_set_callback_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTimerWheel.__field_get_timers(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %timers = load i64, ptr %f.ptr, align 8
  ret i64 %timers
}

define i64 @BareTimerWheel.__field_set_timers(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTimerWheel.__field_get_active_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %active_count = load i64, ptr %f.ptr, align 8
  ret i64 %active_count
}

define i64 @BareTimerWheel.__field_set_active_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTimerWheel.__field_get_current_ns(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %current_ns = load i64, ptr %f.ptr, align 8
  ret i64 %current_ns
}

define i64 @BareTimerWheel.__field_set_current_ns(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTimerWheel.__field_get_next_expiry_ns(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %next_expiry_ns = load i64, ptr %f.ptr, align 8
  ret i64 %next_expiry_ns
}

define i64 @BareTimerWheel.__field_set_next_expiry_ns(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareTimerWheel.__field_get_has_pending(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %has_pending = load i64, ptr %f.ptr, align 8
  ret i64 %has_pending
}

define i64 @BareTimerWheel.__field_set_has_pending(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareAsyncConfig.__field_get_mode(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %mode = load i64, ptr %f.ptr, align 8
  ret i64 %mode
}

define i64 @BareAsyncConfig.__field_set_mode(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareAsyncConfig.__field_get_max_tasks(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %max_tasks = load i64, ptr %f.ptr, align 8
  ret i64 %max_tasks
}

define i64 @BareAsyncConfig.__field_set_max_tasks(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareAsyncConfig.__field_get_stack_size_default(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %stack_size_default = load i64, ptr %f.ptr, align 8
  ret i64 %stack_size_default
}

define i64 @BareAsyncConfig.__field_set_stack_size_default(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareAsyncConfig.__field_get_timer_resolution_ns(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %timer_resolution_ns = load i64, ptr %f.ptr, align 8
  ret i64 %timer_resolution_ns
}

define i64 @BareAsyncConfig.__field_set_timer_resolution_ns(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareAsyncConfig.__field_get_enable_priority(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %enable_priority = load i64, ptr %f.ptr, align 8
  ret i64 %enable_priority
}

define i64 @BareAsyncConfig.__field_set_enable_priority(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareAsyncConfig.__field_get_enable_deadlines(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %enable_deadlines = load i64, ptr %f.ptr, align 8
  ret i64 %enable_deadlines
}

define i64 @BareAsyncConfig.__field_set_enable_deadlines(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareAsyncConfig.__field_get_enable_watchdog(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %enable_watchdog = load i64, ptr %f.ptr, align 8
  ret i64 %enable_watchdog
}

define i64 @BareAsyncConfig.__field_set_enable_watchdog(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BareAsyncConfig.__field_get_watchdog_timeout_ns(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %watchdog_timeout_ns = load i64, ptr %f.ptr, align 8
  ret i64 %watchdog_timeout_ns
}

define i64 @BareAsyncConfig.__field_set_watchdog_timeout_ns(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PickResult.__field_get_task_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %task_id = load i64, ptr %f.ptr, align 8
  ret i64 %task_id
}

define i64 @PickResult.__field_set_task_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PickResult.__field_get_found(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %found = load i64, ptr %f.ptr, align 8
  ret i64 %found
}

define i64 @PickResult.__field_set_found(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @bare_async_mode_name(i64 %0) !dbg !2 {
entry:
  %mode = alloca i64, align 8
  store i64 %0, ptr %mode, align 8
  %mode1 = load i64, ptr %mode, align 8, !tbaa !5
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %mode1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !9
  ret i64 %match.val, !dbg !9

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !10

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !10
  br i1 %match.cmp3, label %match.arm2, label %match.end, !dbg !10

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !9
}

define i64 @bare_task_state_name(i64 %0) !dbg !11 {
entry:
  %s = alloca i64, align 8, !dbg !9
  store i64 %0, ptr %s, align 8, !dbg !9
  %s1 = load i64, ptr %s, align 8, !dbg !9, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !9
  store i64 0, ptr %match.res, align 8, !dbg !9
  %tag = and i64 %s1, 255, !dbg !9
  %match.cmp = icmp eq i64 %tag, 0, !dbg !9
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !9

match.end:                                        ; preds = %match.next13
  %match.val = load i64, ptr %match.res, align 8, !dbg !12
  ret i64 %match.val, !dbg !12

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !13

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !13
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !13

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !14

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !14
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !14

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !15

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !15
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !15

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !16

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !16
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !16

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !17

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !17
  br i1 %match.cmp15, label %match.arm14, label %match.end, !dbg !17

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !12
}

define i64 @bare_task_priority_name(i64 %0) !dbg !18 {
entry:
  %p = alloca i64, align 8, !dbg !12
  store i64 %0, ptr %p, align 8, !dbg !12
  %p1 = load i64, ptr %p, align 8, !dbg !12, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !12
  store i64 0, ptr %match.res, align 8, !dbg !12
  %tag = and i64 %p1, 255, !dbg !12
  %match.cmp = icmp eq i64 %tag, 0, !dbg !12
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !12

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !19
  ret i64 %match.val, !dbg !19

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !20

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !20
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !20

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !21

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !21
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !21

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !22

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !22
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !22

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !23

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !23
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !23

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !19
}

define i64 @bare_task_priority_rank(i64 %0) !dbg !24 {
entry:
  %p = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %p, align 8, !dbg !19
  %p1 = load i64, ptr %p, align 8, !dbg !19, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !19
  store i64 0, ptr %match.res, align 8, !dbg !19
  %tag = and i64 %p1, 255, !dbg !19
  %match.cmp = icmp eq i64 %tag, 0, !dbg !19
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !19

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !25
  ret i64 %match.val, !dbg !25

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !26

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !26
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !26

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !27

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !27
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !27

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !28

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !28
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !28

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !29

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !29
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !29

match.arm11:                                      ; preds = %match.next10
  ret i64 4, !dbg !25
}

define i64 @bare_scheduler_state_name(i64 %0) !dbg !30 {
entry:
  %s = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %s, align 8, !dbg !25
  %s1 = load i64, ptr %s, align 8, !dbg !25, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !25
  store i64 0, ptr %match.res, align 8, !dbg !25
  %tag = and i64 %s1, 255, !dbg !25
  %match.cmp = icmp eq i64 %tag, 0, !dbg !25
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !25

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !31
  ret i64 %match.val, !dbg !31

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !32

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !32
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !32

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !33

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !33
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !33

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !34

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !34
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !34

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !31
}

define i64 @bare_timer_state_name(i64 %0) !dbg !35 {
entry:
  %s = alloca i64, align 8, !dbg !31
  store i64 %0, ptr %s, align 8, !dbg !31
  %s1 = load i64, ptr %s, align 8, !dbg !31, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !31
  store i64 0, ptr %match.res, align 8, !dbg !31
  %tag = and i64 %s1, 255, !dbg !31
  %match.cmp = icmp eq i64 %tag, 0, !dbg !31
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !31

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !36
  ret i64 %match.val, !dbg !36

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !37

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !37
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !37

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !38

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !38
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !38

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !39

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !39
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !39

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), !dbg !36
}

define i64 @new_bare_task(i64 %0, i64 %1) !dbg !40 {
entry:
  %id = alloca i64, align 8, !dbg !36
  store i64 %0, ptr %id, align 8, !dbg !36
  %priority = alloca i64, align 8, !dbg !36
  store i64 %1, ptr %priority, align 8, !dbg !36
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !41
  %id1 = load i64, ptr %id, align 8, !dbg !41, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !41
  store i64 %id1, ptr %field, align 8, !dbg !41
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !41
  store i64 0, ptr %field2, align 8, !dbg !41
  %priority3 = load i64, ptr %priority, align 8, !dbg !41, !tbaa !5
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !41
  store i64 %priority3, ptr %field4, align 8, !dbg !41
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !41
  store i64 0, ptr %field5, align 8, !dbg !41
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !41
  store i64 0, ptr %field6, align 8, !dbg !41
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !41
  store i64 0, ptr %field7, align 8, !dbg !41
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !41
  store i64 0, ptr %field8, align 8, !dbg !41
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !41
  store i64 4096, ptr %field9, align 8, !dbg !41
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !41
  store i64 0, ptr %field10, align 8, !dbg !41
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !41
  store i64 0, ptr %field11, align 8, !dbg !41
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !41
  ret i64 %struct.i64, !dbg !41
}

declare noalias ptr @malloc(i32)

define i64 @bare_task_make_ready(i64 %0) !dbg !42 {
entry:
  %task = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %task, align 8, !dbg !41
  %task1 = load i64, ptr %task, align 8, !dbg !46, !tbaa !5
  %s.ptr = inttoptr i64 %task1 to ptr, !dbg !46
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !46
  %state = load i64, ptr %field, align 8, !dbg !46
  %call = call i64 @bare_task_state_name(i64 %state), !dbg !46
  %name = alloca i64, align 8, !dbg !46
  store i64 %call, ptr %name, align 8, !dbg !46
    #dbg_declare(ptr %name, !44, !DIExpression(), !47)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !46
  %cond = trunc i64 %streq to i1, !dbg !46
  br i1 %cond, label %then, label %else, !dbg !46

then:                                             ; preds = %entry
  %task2 = load i64, ptr %task, align 8, !dbg !48, !tbaa !5
  %s.ptr3 = inttoptr i64 %task2 to ptr, !dbg !48
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !48
  store i64 1, ptr %field4, align 8, !dbg !48
  ret i64 1, !dbg !49

else:                                             ; preds = %entry
  br label %merge, !dbg !49

merge:                                            ; preds = %else
  %streq5 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !49
  %cond6 = trunc i64 %streq5 to i1, !dbg !49
  br i1 %cond6, label %then7, label %else8, !dbg !49

then7:                                            ; preds = %merge
  %task10 = load i64, ptr %task, align 8, !dbg !50, !tbaa !5
  %s.ptr11 = inttoptr i64 %task10 to ptr, !dbg !50
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !50
  store i64 1, ptr %field12, align 8, !dbg !50
  ret i64 1, !dbg !51

else8:                                            ; preds = %merge
  br label %merge9, !dbg !51

merge9:                                           ; preds = %else8
  ret i64 0, !dbg !52
}

declare i64 @str_eq(i64, i64)

define i64 @bare_task_start(i64 %0) !dbg !53 {
entry:
  %task = alloca i64, align 8, !dbg !52
  store i64 %0, ptr %task, align 8, !dbg !52
  %task1 = load i64, ptr %task, align 8, !dbg !56, !tbaa !5
  %s.ptr = inttoptr i64 %task1 to ptr, !dbg !56
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !56
  %state = load i64, ptr %field, align 8, !dbg !56
  %call = call i64 @bare_task_state_name(i64 %state), !dbg !56
  %name = alloca i64, align 8, !dbg !56
  store i64 %call, ptr %name, align 8, !dbg !56
    #dbg_declare(ptr %name, !55, !DIExpression(), !57)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !56
  %cond = trunc i64 %streq to i1, !dbg !56
  br i1 %cond, label %then, label %else, !dbg !56

then:                                             ; preds = %entry
  %task2 = load i64, ptr %task, align 8, !dbg !58, !tbaa !5
  %s.ptr3 = inttoptr i64 %task2 to ptr, !dbg !58
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !58
  store i64 2, ptr %field4, align 8, !dbg !58
  %task5 = load i64, ptr %task, align 8, !dbg !59, !tbaa !5
  %s.ptr6 = inttoptr i64 %task5 to ptr, !dbg !59
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 9, !dbg !59
  store i64 0, ptr %field7, align 8, !dbg !59
  ret i64 1, !dbg !60

else:                                             ; preds = %entry
  br label %merge, !dbg !60

merge:                                            ; preds = %else
  ret i64 0, !dbg !61
}

define i64 @bare_task_suspend(i64 %0) !dbg !62 {
entry:
  %task = alloca i64, align 8, !dbg !61
  store i64 %0, ptr %task, align 8, !dbg !61
  %task1 = load i64, ptr %task, align 8, !dbg !65, !tbaa !5
  %s.ptr = inttoptr i64 %task1 to ptr, !dbg !65
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !65
  %state = load i64, ptr %field, align 8, !dbg !65
  %call = call i64 @bare_task_state_name(i64 %state), !dbg !65
  %name = alloca i64, align 8, !dbg !65
  store i64 %call, ptr %name, align 8, !dbg !65
    #dbg_declare(ptr %name, !64, !DIExpression(), !66)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !65
  %cond = trunc i64 %streq to i1, !dbg !65
  br i1 %cond, label %then, label %else, !dbg !65

then:                                             ; preds = %entry
  %task2 = load i64, ptr %task, align 8, !dbg !67, !tbaa !5
  %s.ptr3 = inttoptr i64 %task2 to ptr, !dbg !67
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !67
  store i64 3, ptr %field4, align 8, !dbg !67
  ret i64 1, !dbg !68

else:                                             ; preds = %entry
  br label %merge, !dbg !68

merge:                                            ; preds = %else
  ret i64 0, !dbg !69
}

define i64 @bare_task_complete(i64 %0) !dbg !70 {
entry:
  %task = alloca i64, align 8, !dbg !69
  store i64 %0, ptr %task, align 8, !dbg !69
  %task1 = load i64, ptr %task, align 8, !dbg !73, !tbaa !5
  %s.ptr = inttoptr i64 %task1 to ptr, !dbg !73
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !73
  %state = load i64, ptr %field, align 8, !dbg !73
  %call = call i64 @bare_task_state_name(i64 %state), !dbg !73
  %name = alloca i64, align 8, !dbg !73
  store i64 %call, ptr %name, align 8, !dbg !73
    #dbg_declare(ptr %name, !72, !DIExpression(), !74)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !73
  %cond = trunc i64 %streq to i1, !dbg !73
  br i1 %cond, label %then, label %else, !dbg !73

then:                                             ; preds = %entry
  %task2 = load i64, ptr %task, align 8, !dbg !75, !tbaa !5
  %s.ptr3 = inttoptr i64 %task2 to ptr, !dbg !75
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !75
  store i64 4, ptr %field4, align 8, !dbg !75
  ret i64 1, !dbg !76

else:                                             ; preds = %entry
  br label %merge, !dbg !76

merge:                                            ; preds = %else
  ret i64 0, !dbg !77
}

define i64 @bare_task_fail(i64 %0) !dbg !78 {
entry:
  %task = alloca i64, align 8, !dbg !77
  store i64 %0, ptr %task, align 8, !dbg !77
  %task1 = load i64, ptr %task, align 8, !dbg !81, !tbaa !5
  %s.ptr = inttoptr i64 %task1 to ptr, !dbg !81
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !81
  %state = load i64, ptr %field, align 8, !dbg !81
  %call = call i64 @bare_task_state_name(i64 %state), !dbg !81
  %name = alloca i64, align 8, !dbg !81
  store i64 %call, ptr %name, align 8, !dbg !81
    #dbg_declare(ptr %name, !80, !DIExpression(), !82)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !81
  %cond = trunc i64 %streq to i1, !dbg !81
  br i1 %cond, label %then, label %else, !dbg !81

then:                                             ; preds = %entry
  %task2 = load i64, ptr %task, align 8, !dbg !83, !tbaa !5
  %s.ptr3 = inttoptr i64 %task2 to ptr, !dbg !83
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !83
  store i64 5, ptr %field4, align 8, !dbg !83
  ret i64 1, !dbg !84

else:                                             ; preds = %entry
  br label %merge, !dbg !84

merge:                                            ; preds = %else
  ret i64 0, !dbg !85
}

define i64 @bare_task_is_terminal(i64 %0) !dbg !86 {
entry:
  %task = alloca i64, align 8, !dbg !85
  store i64 %0, ptr %task, align 8, !dbg !85
  %task1 = load i64, ptr %task, align 8, !dbg !89, !tbaa !5
  %s.ptr = inttoptr i64 %task1 to ptr, !dbg !89
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !89
  %state = load i64, ptr %field, align 8, !dbg !89
  %call = call i64 @bare_task_state_name(i64 %state), !dbg !89
  %name = alloca i64, align 8, !dbg !89
  store i64 %call, ptr %name, align 8, !dbg !89
    #dbg_declare(ptr %name, !88, !DIExpression(), !90)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !89
  %cond = trunc i64 %streq to i1, !dbg !89
  br i1 %cond, label %then, label %else, !dbg !89

then:                                             ; preds = %entry
  ret i64 1, !dbg !91

else:                                             ; preds = %entry
  br label %merge, !dbg !91

merge:                                            ; preds = %else
  %streq2 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !91
  %cond3 = trunc i64 %streq2 to i1, !dbg !91
  br i1 %cond3, label %then4, label %else5, !dbg !91

then4:                                            ; preds = %merge
  ret i64 1, !dbg !92

else5:                                            ; preds = %merge
  br label %merge6, !dbg !92

merge6:                                           ; preds = %else5
  ret i64 0, !dbg !93
}

define i64 @bare_task_state(i64 %0) !dbg !94 {
entry:
  %task = alloca i64, align 8, !dbg !93
  store i64 %0, ptr %task, align 8, !dbg !93
  %task1 = load i64, ptr %task, align 8, !dbg !95, !tbaa !5
  %s.ptr = inttoptr i64 %task1 to ptr, !dbg !95
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !95
  %state = load i64, ptr %field, align 8, !dbg !95
  ret i64 %state, !dbg !95
}

define i64 @bare_task_priority(i64 %0) !dbg !96 {
entry:
  %task = alloca i64, align 8, !dbg !95
  store i64 %0, ptr %task, align 8, !dbg !95
  %task1 = load i64, ptr %task, align 8, !dbg !97, !tbaa !5
  %s.ptr = inttoptr i64 %task1 to ptr, !dbg !97
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !97
  %priority = load i64, ptr %field, align 8, !dbg !97
  ret i64 %priority, !dbg !97
}

define i64 @bare_task_poll_count(i64 %0) !dbg !98 {
entry:
  %task = alloca i64, align 8, !dbg !97
  store i64 %0, ptr %task, align 8, !dbg !97
  %task1 = load i64, ptr %task, align 8, !dbg !99, !tbaa !5
  %s.ptr = inttoptr i64 %task1 to ptr, !dbg !99
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !99
  %poll_count = load i64, ptr %field, align 8, !dbg !99
  ret i64 %poll_count, !dbg !99
}

define i64 @bare_task_deadline_ns(i64 %0) !dbg !100 {
entry:
  %task = alloca i64, align 8, !dbg !99
  store i64 %0, ptr %task, align 8, !dbg !99
  %task1 = load i64, ptr %task, align 8, !dbg !101, !tbaa !5
  %s.ptr = inttoptr i64 %task1 to ptr, !dbg !101
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !101
  %deadline_ns = load i64, ptr %field, align 8, !dbg !101
  ret i64 %deadline_ns, !dbg !101
}

define i64 @bare_task_has_deadline(i64 %0) !dbg !102 {
entry:
  %task = alloca i64, align 8, !dbg !101
  store i64 %0, ptr %task, align 8, !dbg !101
  %task1 = load i64, ptr %task, align 8, !dbg !103, !tbaa !5
  %s.ptr = inttoptr i64 %task1 to ptr, !dbg !103
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !103
  %has_deadline = load i64, ptr %field, align 8, !dbg !103
  ret i64 %has_deadline, !dbg !103
}

define i64 @bare_task_wake_pending(i64 %0) !dbg !104 {
entry:
  %task = alloca i64, align 8, !dbg !103
  store i64 %0, ptr %task, align 8, !dbg !103
  %task1 = load i64, ptr %task, align 8, !dbg !105, !tbaa !5
  %s.ptr = inttoptr i64 %task1 to ptr, !dbg !105
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !105
  %wake_pending = load i64, ptr %field, align 8, !dbg !105
  ret i64 %wake_pending, !dbg !105
}

define i64 @bare_task_set_deadline(i64 %0, i64 %1) !dbg !106 {
entry:
  %task = alloca i64, align 8, !dbg !105
  store i64 %0, ptr %task, align 8, !dbg !105
  %deadline_ns = alloca i64, align 8, !dbg !105
  store i64 %1, ptr %deadline_ns, align 8, !dbg !105
  %deadline_ns1 = load i64, ptr %deadline_ns, align 8, !dbg !107, !tbaa !5
  %task2 = load i64, ptr %task, align 8, !dbg !107, !tbaa !5
  %s.ptr = inttoptr i64 %task2 to ptr, !dbg !107
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !107
  store i64 %deadline_ns1, ptr %field, align 8, !dbg !107
  %task3 = load i64, ptr %task, align 8, !dbg !108, !tbaa !5
  %s.ptr4 = inttoptr i64 %task3 to ptr, !dbg !108
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 6, !dbg !108
  store i64 1, ptr %field5, align 8, !dbg !108
  ret i64 1, !dbg !108
}

define i64 @bare_task_check_deadline(i64 %0, i64 %1) !dbg !109 {
entry:
  %task = alloca i64, align 8, !dbg !108
  store i64 %0, ptr %task, align 8, !dbg !108
  %now_ns = alloca i64, align 8, !dbg !108
  store i64 %1, ptr %now_ns, align 8, !dbg !108
  %task1 = load i64, ptr %task, align 8, !dbg !108, !tbaa !5
  %s.ptr = inttoptr i64 %task1 to ptr, !dbg !108
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !108
  %has_deadline = load i64, ptr %field, align 8, !dbg !108
  %not.cmp = icmp eq i64 %has_deadline, 0, !dbg !108
  %not = zext i1 %not.cmp to i64, !dbg !108
  %cond = trunc i64 %not to i1, !dbg !108
  br i1 %cond, label %then, label %else, !dbg !108

then:                                             ; preds = %entry
  ret i64 0, !dbg !110

else:                                             ; preds = %entry
  br label %merge, !dbg !110

merge:                                            ; preds = %else
  %now_ns2 = load i64, ptr %now_ns, align 8, !dbg !110, !tbaa !5
  %task3 = load i64, ptr %task, align 8, !dbg !110, !tbaa !5
  %s.ptr4 = inttoptr i64 %task3 to ptr, !dbg !110
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 5, !dbg !110
  %deadline_ns = load i64, ptr %field5, align 8, !dbg !110
  %gt = icmp sgt i64 %now_ns2, %deadline_ns, !dbg !110
  %gt.i64 = zext i1 %gt to i64, !dbg !110
  %cond6 = trunc i64 %gt.i64 to i1, !dbg !110
  br i1 %cond6, label %then7, label %else8, !dbg !110

then7:                                            ; preds = %merge
  %task10 = load i64, ptr %task, align 8, !dbg !110, !tbaa !5
  %call = call i64 @bare_task_is_terminal(i64 %task10), !dbg !110
  %not.cmp11 = icmp eq i64 %call, 0, !dbg !110
  %not12 = zext i1 %not.cmp11 to i64, !dbg !110
  %cond13 = trunc i64 %not12 to i1, !dbg !110
  br i1 %cond13, label %then14, label %else15, !dbg !110

else8:                                            ; preds = %merge
  br label %merge9, !dbg !111

merge9:                                           ; preds = %else8
  ret i64 0, !dbg !112

then14:                                           ; preds = %then7
  %task17 = load i64, ptr %task, align 8, !dbg !113, !tbaa !5
  %s.ptr18 = inttoptr i64 %task17 to ptr, !dbg !113
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 1, !dbg !113
  store i64 5, ptr %field19, align 8, !dbg !113
  br label %merge16, !dbg !113

else15:                                           ; preds = %then7
  br label %merge16, !dbg !113

merge16:                                          ; preds = %else15, %then14
  %ifval = phi i64 [ 5, %then14 ], [ 0, %else15 ], !dbg !113
  ret i64 1, !dbg !111
}

define i64 @bare_task_wake(i64 %0) !dbg !114 {
entry:
  %task = alloca i64, align 8, !dbg !112
  store i64 %0, ptr %task, align 8, !dbg !112
  %task1 = load i64, ptr %task, align 8, !dbg !115, !tbaa !5
  %s.ptr = inttoptr i64 %task1 to ptr, !dbg !115
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !115
  store i64 1, ptr %field, align 8, !dbg !115
  ret i64 1, !dbg !115
}

define i64 @new_bare_scheduler(i64 %0) !dbg !116 {
entry:
  %config = alloca i64, align 8, !dbg !115
  store i64 %0, ptr %config, align 8, !dbg !115
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !117
  %config1 = load i64, ptr %config, align 8, !dbg !117, !tbaa !5
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !117
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !117
  %mode = load i64, ptr %field, align 8, !dbg !117
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !117
  store i64 %mode, ptr %field2, align 8, !dbg !117
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !117
  store i64 0, ptr %field3, align 8, !dbg !117
  %call = call i64 @List.new(), !dbg !117
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !117
  store i64 %call, ptr %field4, align 8, !dbg !117
  %call5 = call i64 @List.new(), !dbg !117
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !117
  store i64 %call5, ptr %field6, align 8, !dbg !117
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !117
  store i64 0, ptr %field7, align 8, !dbg !117
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !117
  store i64 0, ptr %field8, align 8, !dbg !117
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !117
  store i64 0, ptr %field9, align 8, !dbg !117
  %config10 = load i64, ptr %config, align 8, !dbg !117, !tbaa !5
  %s.ptr11 = inttoptr i64 %config10 to ptr, !dbg !117
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !117
  %max_tasks = load i64, ptr %field12, align 8, !dbg !117
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !117
  store i64 %max_tasks, ptr %field13, align 8, !dbg !117
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !117
  store i64 0, ptr %field14, align 8, !dbg !117
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !117
  store i64 0, ptr %field15, align 8, !dbg !117
  %config16 = load i64, ptr %config, align 8, !dbg !117, !tbaa !5
  %s.ptr17 = inttoptr i64 %config16 to ptr, !dbg !117
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 6, !dbg !117
  %enable_watchdog = load i64, ptr %field18, align 8, !dbg !117
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !117
  store i64 %enable_watchdog, ptr %field19, align 8, !dbg !117
  %config20 = load i64, ptr %config, align 8, !dbg !117, !tbaa !5
  %s.ptr21 = inttoptr i64 %config20 to ptr, !dbg !117
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 7, !dbg !117
  %watchdog_timeout_ns = load i64, ptr %field22, align 8, !dbg !117
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !117
  store i64 %watchdog_timeout_ns, ptr %field23, align 8, !dbg !117
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !117
  ret i64 %struct.i64, !dbg !117
}

declare i64 @List.new()

define i64 @bare_scheduler_start(i64 %0) !dbg !118 {
entry:
  %sched = alloca i64, align 8, !dbg !117
  store i64 %0, ptr %sched, align 8, !dbg !117
  %sched1 = load i64, ptr %sched, align 8, !dbg !121, !tbaa !5
  %s.ptr = inttoptr i64 %sched1 to ptr, !dbg !121
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !121
  %state = load i64, ptr %field, align 8, !dbg !121
  %call = call i64 @bare_scheduler_state_name(i64 %state), !dbg !121
  %name = alloca i64, align 8, !dbg !121
  store i64 %call, ptr %name, align 8, !dbg !121
    #dbg_declare(ptr %name, !120, !DIExpression(), !122)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !121
  %cond = trunc i64 %streq to i1, !dbg !121
  br i1 %cond, label %then, label %else, !dbg !121

then:                                             ; preds = %entry
  %sched2 = load i64, ptr %sched, align 8, !dbg !123, !tbaa !5
  %s.ptr3 = inttoptr i64 %sched2 to ptr, !dbg !123
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !123
  store i64 1, ptr %field4, align 8, !dbg !123
  ret i64 1, !dbg !124

else:                                             ; preds = %entry
  br label %merge, !dbg !124

merge:                                            ; preds = %else
  ret i64 0, !dbg !125
}

define internal i64 @bare_task_count_u64(i64 %0) !dbg !126 {
entry:
  %sched = alloca i64, align 8, !dbg !125
  store i64 %0, ptr %sched, align 8, !dbg !125
  %count = alloca i64, align 8, !dbg !131
  store i64 0, ptr %count, align 8, !dbg !131, !tbaa !5
    #dbg_declare(ptr %count, !128, !DIExpression(), !132)
  %i = alloca i64, align 8, !dbg !133
  store i64 0, ptr %i, align 8, !dbg !133, !tbaa !5
    #dbg_declare(ptr %i, !129, !DIExpression(), !134)
  %sched1 = load i64, ptr %sched, align 8, !dbg !135, !tbaa !5
  %s.ptr = inttoptr i64 %sched1 to ptr, !dbg !135
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !135
  %tasks = load i64, ptr %field, align 8, !dbg !135
  %call = call i64 @List.len(i64 %tasks), !dbg !135
  %len = alloca i64, align 8, !dbg !135
  store i64 %call, ptr %len, align 8, !dbg !135
    #dbg_declare(ptr %len, !130, !DIExpression(), !136)
  br label %while.cond, !dbg !137

while.cond:                                       ; preds = %while.body, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !137, !tbaa !5
  %lt = icmp slt i64 %i2, %call, !dbg !137
  %lt.i64 = zext i1 %lt to i64, !dbg !137
  %cond = trunc i64 %lt.i64 to i1, !dbg !137
  br i1 %cond, label %while.body, label %while.end, !dbg !137

while.body:                                       ; preds = %while.cond
  %count3 = load i64, ptr %count, align 8, !dbg !138, !tbaa !5
  %add = add i64 %count3, 1, !dbg !138
  store i64 %add, ptr %count, align 8, !dbg !138, !tbaa !5
  %i4 = load i64, ptr %i, align 8, !dbg !139, !tbaa !5
  %add5 = add i64 %i4, 1, !dbg !139
  store i64 %add5, ptr %i, align 8, !dbg !139, !tbaa !5
  br label %while.cond, !dbg !139

while.end:                                        ; preds = %while.cond
  %count6 = load i64, ptr %count, align 8, !dbg !140, !tbaa !5
  ret i64 %count6, !dbg !140
}

declare i64 @List.len(i64)

define i64 @bare_scheduler_add_task(i64 %0, i64 %1) !dbg !141 {
entry:
  %sched = alloca i64, align 8, !dbg !140
  store i64 %0, ptr %sched, align 8, !dbg !140
  %task = alloca i64, align 8, !dbg !140
  store i64 %1, ptr %task, align 8, !dbg !140
  %sched1 = load i64, ptr %sched, align 8, !dbg !144, !tbaa !5
  %call = call i64 @bare_task_count_u64(i64 %sched1), !dbg !144
  %count = alloca i64, align 8, !dbg !144
  store i64 %call, ptr %count, align 8, !dbg !144
    #dbg_declare(ptr %count, !143, !DIExpression(), !145)
  %sched2 = load i64, ptr %sched, align 8, !dbg !144, !tbaa !5
  %s.ptr = inttoptr i64 %sched2 to ptr, !dbg !144
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !144
  %max_tasks = load i64, ptr %field, align 8, !dbg !144
  %ge = icmp sge i64 %call, %max_tasks, !dbg !144
  %ge.i64 = zext i1 %ge to i64, !dbg !144
  %cond = trunc i64 %ge.i64 to i1, !dbg !144
  br i1 %cond, label %then, label %else, !dbg !144

then:                                             ; preds = %entry
  ret i64 0, !dbg !146

else:                                             ; preds = %entry
  br label %merge, !dbg !146

merge:                                            ; preds = %else
  %sched3 = load i64, ptr %sched, align 8, !dbg !146, !tbaa !5
  %s.ptr4 = inttoptr i64 %sched3 to ptr, !dbg !146
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !146
  %tasks = load i64, ptr %field5, align 8, !dbg !146
  %task6 = load i64, ptr %task, align 8, !dbg !146, !tbaa !5
  %call7 = call i64 @List.push(i64 %tasks, i64 %task6), !dbg !146
  ret i64 1, !dbg !147
}

declare i64 @List.push(i64, i64)

define i64 @bare_scheduler_task_count(i64 %0) !dbg !148 {
entry:
  %sched = alloca i64, align 8, !dbg !147
  store i64 %0, ptr %sched, align 8, !dbg !147
  %sched1 = load i64, ptr %sched, align 8, !dbg !149, !tbaa !5
  %call = call i64 @bare_task_count_u64(i64 %sched1), !dbg !149
  ret i64 %call, !dbg !149
}

define i64 @bare_scheduler_remove_completed(i64 %0) !dbg !150 {
entry:
  %sched = alloca i64, align 8, !dbg !149
  store i64 %0, ptr %sched, align 8, !dbg !149
  %new_tasks = alloca i64, align 8, !dbg !158
  %call = call i64 @List.new(), !dbg !158
  store i64 %call, ptr %new_tasks, align 8, !dbg !158, !tbaa !5
    #dbg_declare(ptr %new_tasks, !152, !DIExpression(), !159)
  %new_ready = alloca i64, align 8, !dbg !160
  %call1 = call i64 @List.new(), !dbg !160
  store i64 %call1, ptr %new_ready, align 8, !dbg !160, !tbaa !5
    #dbg_declare(ptr %new_ready, !153, !DIExpression(), !161)
  %sched2 = load i64, ptr %sched, align 8, !dbg !162, !tbaa !5
  %s.ptr = inttoptr i64 %sched2 to ptr, !dbg !162
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !162
  %tasks = load i64, ptr %field, align 8, !dbg !162
  %call3 = call i64 @List.len(i64 %tasks), !dbg !162
  %len = alloca i64, align 8, !dbg !162
  store i64 %call3, ptr %len, align 8, !dbg !162
    #dbg_declare(ptr %len, !154, !DIExpression(), !163)
  %i = alloca i64, align 8, !dbg !164
  store i64 0, ptr %i, align 8, !dbg !164, !tbaa !5
    #dbg_declare(ptr %i, !155, !DIExpression(), !165)
  br label %while.cond, !dbg !166

while.cond:                                       ; preds = %merge, %entry
  %i4 = load i64, ptr %i, align 8, !dbg !166, !tbaa !5
  %lt = icmp slt i64 %i4, %call3, !dbg !166
  %lt.i64 = zext i1 %lt to i64, !dbg !166
  %cond = trunc i64 %lt.i64 to i1, !dbg !166
  br i1 %cond, label %while.body, label %while.end, !dbg !166

while.body:                                       ; preds = %while.cond
  %sched5 = load i64, ptr %sched, align 8, !dbg !167, !tbaa !5
  %s.ptr6 = inttoptr i64 %sched5 to ptr, !dbg !167
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !167
  %tasks8 = load i64, ptr %field7, align 8, !dbg !167
  %i9 = load i64, ptr %i, align 8, !dbg !167, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %tasks8, i64 %i9), !dbg !167
  %task = alloca i64, align 8, !dbg !167
  store i64 %tget, ptr %task, align 8, !dbg !167
    #dbg_declare(ptr %task, !156, !DIExpression(), !168)
  %call10 = call i64 @bare_task_is_terminal(i64 %tget), !dbg !167
  %not.cmp = icmp eq i64 %call10, 0, !dbg !167
  %not = zext i1 %not.cmp to i64, !dbg !167
  %cond11 = trunc i64 %not to i1, !dbg !167
  br i1 %cond11, label %then, label %else, !dbg !167

while.end:                                        ; preds = %while.cond
  %new_tasks27 = load i64, ptr %new_tasks, align 8, !dbg !169, !tbaa !5
  %sched28 = load i64, ptr %sched, align 8, !dbg !169, !tbaa !5
  %s.ptr29 = inttoptr i64 %sched28 to ptr, !dbg !169
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 2, !dbg !169
  store i64 %new_tasks27, ptr %field30, align 8, !dbg !169
  %new_ready31 = load i64, ptr %new_ready, align 8, !dbg !170, !tbaa !5
  %sched32 = load i64, ptr %sched, align 8, !dbg !170, !tbaa !5
  %s.ptr33 = inttoptr i64 %sched32 to ptr, !dbg !170
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 3, !dbg !170
  store i64 %new_ready31, ptr %field34, align 8, !dbg !170
  ret i64 %new_ready31, !dbg !170

then:                                             ; preds = %while.body
  %new_tasks12 = load i64, ptr %new_tasks, align 8, !dbg !167, !tbaa !5
  %call13 = call i64 @List.push(i64 %new_tasks12, i64 %tget), !dbg !167
  %s.ptr14 = inttoptr i64 %tget to ptr, !dbg !171
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 1, !dbg !171
  %state = load i64, ptr %field15, align 8, !dbg !171
  %call16 = call i64 @bare_task_state_name(i64 %state), !dbg !171
  %sname = alloca i64, align 8, !dbg !171
  store i64 %call16, ptr %sname, align 8, !dbg !171
    #dbg_declare(ptr %sname, !157, !DIExpression(), !172)
  %streq = call i64 @str_eq(i64 %call16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !171
  %cond17 = trunc i64 %streq to i1, !dbg !171
  br i1 %cond17, label %then18, label %else19, !dbg !171

else:                                             ; preds = %while.body
  br label %merge, !dbg !171

merge:                                            ; preds = %else, %merge20
  %ifval25 = phi i64 [ %ifval, %merge20 ], [ 0, %else ], !dbg !171
  %i26 = load i64, ptr %i, align 8, !dbg !173, !tbaa !5
  %add = add i64 %i26, 1, !dbg !173
  store i64 %add, ptr %i, align 8, !dbg !173, !tbaa !5
  br label %while.cond, !dbg !173

then18:                                           ; preds = %then
  %new_ready21 = load i64, ptr %new_ready, align 8, !dbg !171, !tbaa !5
  %s.ptr22 = inttoptr i64 %tget to ptr, !dbg !171
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 0, !dbg !171
  %id = load i64, ptr %field23, align 8, !dbg !171
  %call24 = call i64 @List.push(i64 %new_ready21, i64 %id), !dbg !171
  br label %merge20, !dbg !171

else19:                                           ; preds = %then
  br label %merge20, !dbg !171

merge20:                                          ; preds = %else19, %then18
  %ifval = phi i64 [ %call24, %then18 ], [ 0, %else19 ], !dbg !171
  br label %merge, !dbg !171
}

declare i64 @__typed_list_get_8(i64, i64)

define i64 @bare_scheduler_pick_next(i64 %0) !dbg !174 {
entry:
  %sched = alloca i64, align 8, !dbg !170
  store i64 %0, ptr %sched, align 8, !dbg !170
  %best_id = alloca i64, align 8, !dbg !184
  store i64 0, ptr %best_id, align 8, !dbg !184, !tbaa !5
    #dbg_declare(ptr %best_id, !176, !DIExpression(), !185)
  %best_rank = alloca i64, align 8, !dbg !186
  store i64 5, ptr %best_rank, align 8, !dbg !186, !tbaa !5
    #dbg_declare(ptr %best_rank, !177, !DIExpression(), !187)
  %found = alloca i64, align 8, !dbg !188
  store i64 0, ptr %found, align 8, !dbg !188, !tbaa !5
    #dbg_declare(ptr %found, !178, !DIExpression(), !189)
  %sched1 = load i64, ptr %sched, align 8, !dbg !190, !tbaa !5
  %s.ptr = inttoptr i64 %sched1 to ptr, !dbg !190
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !190
  %tasks = load i64, ptr %field, align 8, !dbg !190
  %call = call i64 @List.len(i64 %tasks), !dbg !190
  %len = alloca i64, align 8, !dbg !190
  store i64 %call, ptr %len, align 8, !dbg !190
    #dbg_declare(ptr %len, !179, !DIExpression(), !191)
  %i = alloca i64, align 8, !dbg !192
  store i64 0, ptr %i, align 8, !dbg !192, !tbaa !5
    #dbg_declare(ptr %i, !180, !DIExpression(), !193)
  br label %while.cond, !dbg !194

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !194, !tbaa !5
  %lt = icmp slt i64 %i2, %call, !dbg !194
  %lt.i64 = zext i1 %lt to i64, !dbg !194
  %cond = trunc i64 %lt.i64 to i1, !dbg !194
  br i1 %cond, label %while.body, label %while.end, !dbg !194

while.body:                                       ; preds = %while.cond
  %sched3 = load i64, ptr %sched, align 8, !dbg !195, !tbaa !5
  %s.ptr4 = inttoptr i64 %sched3 to ptr, !dbg !195
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !195
  %tasks6 = load i64, ptr %field5, align 8, !dbg !195
  %i7 = load i64, ptr %i, align 8, !dbg !195, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %tasks6, i64 %i7), !dbg !195
  %task = alloca i64, align 8, !dbg !195
  store i64 %tget, ptr %task, align 8, !dbg !195
    #dbg_declare(ptr %task, !181, !DIExpression(), !196)
  %s.ptr8 = inttoptr i64 %tget to ptr, !dbg !197
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !197
  %state = load i64, ptr %field9, align 8, !dbg !197
  %call10 = call i64 @bare_task_state_name(i64 %state), !dbg !197
  %sname = alloca i64, align 8, !dbg !197
  store i64 %call10, ptr %sname, align 8, !dbg !197
    #dbg_declare(ptr %sname, !182, !DIExpression(), !198)
  %streq = call i64 @str_eq(i64 %call10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !197
  %cond11 = trunc i64 %streq to i1, !dbg !197
  br i1 %cond11, label %then, label %else, !dbg !197

while.end:                                        ; preds = %while.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !199
  %best_id26 = load i64, ptr %best_id, align 8, !dbg !199, !tbaa !5
  %field27 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !199
  store i64 %best_id26, ptr %field27, align 8, !dbg !199
  %found28 = load i64, ptr %found, align 8, !dbg !199, !tbaa !5
  %field29 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !199
  store i64 %found28, ptr %field29, align 8, !dbg !199
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !199
  ret i64 %struct.i64, !dbg !199

then:                                             ; preds = %while.body
  %s.ptr12 = inttoptr i64 %tget to ptr, !dbg !200
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !200
  %priority = load i64, ptr %field13, align 8, !dbg !200
  %call14 = call i64 @bare_task_priority_rank(i64 %priority), !dbg !200
  %rank = alloca i64, align 8, !dbg !200
  store i64 %call14, ptr %rank, align 8, !dbg !200
    #dbg_declare(ptr %rank, !183, !DIExpression(), !201)
  %best_rank15 = load i64, ptr %best_rank, align 8, !dbg !200, !tbaa !5
  %lt16 = icmp slt i64 %call14, %best_rank15, !dbg !200
  %lt.i6417 = zext i1 %lt16 to i64, !dbg !200
  %cond18 = trunc i64 %lt.i6417 to i1, !dbg !200
  br i1 %cond18, label %then19, label %else20, !dbg !200

else:                                             ; preds = %while.body
  br label %merge, !dbg !202

merge:                                            ; preds = %else, %merge21
  %ifval24 = phi i64 [ %ifval, %merge21 ], [ 0, %else ], !dbg !202
  %i25 = load i64, ptr %i, align 8, !dbg !203, !tbaa !5
  %add = add i64 %i25, 1, !dbg !203
  store i64 %add, ptr %i, align 8, !dbg !203, !tbaa !5
  br label %while.cond, !dbg !203

then19:                                           ; preds = %then
  %s.ptr22 = inttoptr i64 %tget to ptr, !dbg !204
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 0, !dbg !204
  %id = load i64, ptr %field23, align 8, !dbg !204
  store i64 %id, ptr %best_id, align 8, !dbg !204, !tbaa !5
  store i64 %call14, ptr %best_rank, align 8, !dbg !205, !tbaa !5
  store i64 1, ptr %found, align 8, !dbg !202, !tbaa !5
  br label %merge21, !dbg !202

else20:                                           ; preds = %then
  br label %merge21, !dbg !202

merge21:                                          ; preds = %else20, %then19
  %ifval = phi i64 [ 1, %then19 ], [ 0, %else20 ], !dbg !202
  br label %merge, !dbg !202
}

define i64 @bare_scheduler_pick_next_task_id(i64 %0) !dbg !206 {
entry:
  %sched = alloca i64, align 8, !dbg !199
  store i64 %0, ptr %sched, align 8, !dbg !199
  %sched1 = load i64, ptr %sched, align 8, !dbg !209, !tbaa !5
  %call = call i64 @bare_scheduler_pick_next(i64 %sched1), !dbg !209
  %result = alloca i64, align 8, !dbg !209
  store i64 %call, ptr %result, align 8, !dbg !209
    #dbg_declare(ptr %result, !208, !DIExpression(), !210)
  %s.ptr = inttoptr i64 %call to ptr, !dbg !211
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !211
  %task_id = load i64, ptr %field, align 8, !dbg !211
  ret i64 %task_id, !dbg !211
}

define i64 @bare_scheduler_has_ready_task(i64 %0) !dbg !212 {
entry:
  %sched = alloca i64, align 8, !dbg !211
  store i64 %0, ptr %sched, align 8, !dbg !211
  %sched1 = load i64, ptr %sched, align 8, !dbg !215, !tbaa !5
  %call = call i64 @bare_scheduler_pick_next(i64 %sched1), !dbg !215
  %result = alloca i64, align 8, !dbg !215
  store i64 %call, ptr %result, align 8, !dbg !215
    #dbg_declare(ptr %result, !214, !DIExpression(), !216)
  %s.ptr = inttoptr i64 %call to ptr, !dbg !217
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !217
  %found = load i64, ptr %field, align 8, !dbg !217
  ret i64 %found, !dbg !217
}

define i64 @bare_scheduler_tick(i64 %0, i64 %1) !dbg !218 {
entry:
  %sched = alloca i64, align 8, !dbg !217
  store i64 %0, ptr %sched, align 8, !dbg !217
  %now_ns = alloca i64, align 8, !dbg !217
  store i64 %1, ptr %now_ns, align 8, !dbg !217
  %sched1 = load i64, ptr %sched, align 8, !dbg !228, !tbaa !5
  %s.ptr = inttoptr i64 %sched1 to ptr, !dbg !228
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !228
  %tick_count = load i64, ptr %field, align 8, !dbg !228
  %add = add i64 %tick_count, 1, !dbg !228
  %sched2 = load i64, ptr %sched, align 8, !dbg !228, !tbaa !5
  %s.ptr3 = inttoptr i64 %sched2 to ptr, !dbg !228
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 6, !dbg !228
  store i64 %add, ptr %field4, align 8, !dbg !228
  %sched5 = load i64, ptr %sched, align 8, !dbg !229, !tbaa !5
  %s.ptr6 = inttoptr i64 %sched5 to ptr, !dbg !229
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 8, !dbg !229
  %total_polls = load i64, ptr %field7, align 8, !dbg !229
  %add8 = add i64 %total_polls, 1, !dbg !229
  %sched9 = load i64, ptr %sched, align 8, !dbg !229, !tbaa !5
  %s.ptr10 = inttoptr i64 %sched9 to ptr, !dbg !229
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 8, !dbg !229
  store i64 %add8, ptr %field11, align 8, !dbg !229
  %new_tasks = alloca i64, align 8, !dbg !230
  %call = call i64 @List.new(), !dbg !230
  store i64 %call, ptr %new_tasks, align 8, !dbg !230, !tbaa !5
    #dbg_declare(ptr %new_tasks, !220, !DIExpression(), !231)
  %new_ready = alloca i64, align 8, !dbg !232
  %call12 = call i64 @List.new(), !dbg !232
  store i64 %call12, ptr %new_ready, align 8, !dbg !232, !tbaa !5
    #dbg_declare(ptr %new_ready, !221, !DIExpression(), !233)
  %had_ready = alloca i64, align 8, !dbg !234
  store i64 0, ptr %had_ready, align 8, !dbg !234, !tbaa !5
    #dbg_declare(ptr %had_ready, !222, !DIExpression(), !235)
  %sched13 = load i64, ptr %sched, align 8, !dbg !236, !tbaa !5
  %s.ptr14 = inttoptr i64 %sched13 to ptr, !dbg !236
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 2, !dbg !236
  %tasks = load i64, ptr %field15, align 8, !dbg !236
  %call16 = call i64 @List.len(i64 %tasks), !dbg !236
  %len = alloca i64, align 8, !dbg !236
  store i64 %call16, ptr %len, align 8, !dbg !236
    #dbg_declare(ptr %len, !223, !DIExpression(), !237)
  %i = alloca i64, align 8, !dbg !238
  store i64 0, ptr %i, align 8, !dbg !238, !tbaa !5
    #dbg_declare(ptr %i, !224, !DIExpression(), !239)
  br label %while.cond, !dbg !240

while.cond:                                       ; preds = %merge, %entry
  %i17 = load i64, ptr %i, align 8, !dbg !240, !tbaa !5
  %lt = icmp slt i64 %i17, %call16, !dbg !240
  %lt.i64 = zext i1 %lt to i64, !dbg !240
  %cond = trunc i64 %lt.i64 to i1, !dbg !240
  br i1 %cond, label %while.body, label %while.end, !dbg !240

while.body:                                       ; preds = %while.cond
  %task = alloca i64, align 8, !dbg !241
  %sched18 = load i64, ptr %sched, align 8, !dbg !241, !tbaa !5
  %s.ptr19 = inttoptr i64 %sched18 to ptr, !dbg !241
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 2, !dbg !241
  %tasks21 = load i64, ptr %field20, align 8, !dbg !241
  %i22 = load i64, ptr %i, align 8, !dbg !241, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %tasks21, i64 %i22), !dbg !241
  store i64 %tget, ptr %task, align 8, !dbg !241, !tbaa !5
    #dbg_declare(ptr %task, !225, !DIExpression(), !242)
  %task23 = load i64, ptr %task, align 8, !dbg !241, !tbaa !5
  %ref = load ptr, ptr %task, align 8, !dbg !241, !tbaa !243
  %call24 = call i64 @bare_task_is_terminal(ptr %ref), !dbg !241
  %not.cmp = icmp eq i64 %call24, 0, !dbg !241
  %not = zext i1 %not.cmp to i64, !dbg !241
  %cond25 = trunc i64 %not to i1, !dbg !241
  br i1 %cond25, label %then, label %else, !dbg !241

while.end:                                        ; preds = %while.cond
  %new_tasks127 = load i64, ptr %new_tasks, align 8, !dbg !245, !tbaa !5
  %sched128 = load i64, ptr %sched, align 8, !dbg !245, !tbaa !5
  %s.ptr129 = inttoptr i64 %sched128 to ptr, !dbg !245
  %field130 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr129, i32 0, i32 2, !dbg !245
  store i64 %new_tasks127, ptr %field130, align 8, !dbg !245
  %new_ready131 = load i64, ptr %new_ready, align 8, !dbg !246, !tbaa !5
  %sched132 = load i64, ptr %sched, align 8, !dbg !246, !tbaa !5
  %s.ptr133 = inttoptr i64 %sched132 to ptr, !dbg !246
  %field134 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr133, i32 0, i32 3, !dbg !246
  store i64 %new_ready131, ptr %field134, align 8, !dbg !246
  %had_ready135 = load i64, ptr %had_ready, align 8, !dbg !246, !tbaa !5
  %cond136 = trunc i64 %had_ready135 to i1, !dbg !246
  br i1 %cond136, label %then137, label %else138, !dbg !246

then:                                             ; preds = %while.body
  %task26 = load i64, ptr %task, align 8, !dbg !241, !tbaa !5
  %s.ptr27 = inttoptr i64 %task26 to ptr, !dbg !241
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 6, !dbg !241
  %has_deadline = load i64, ptr %field28, align 8, !dbg !241
  %cond29 = trunc i64 %has_deadline to i1, !dbg !241
  br i1 %cond29, label %then30, label %else31, !dbg !241

else:                                             ; preds = %while.body
  br label %merge, !dbg !247

merge:                                            ; preds = %else, %merge107
  %ifval121 = phi i64 [ %ifval120, %merge107 ], [ 0, %else ], !dbg !247
  %new_tasks122 = load i64, ptr %new_tasks, align 8, !dbg !247, !tbaa !5
  %task123 = load i64, ptr %task, align 8, !dbg !247, !tbaa !5
  %call124 = call i64 @List.push(i64 %new_tasks122, i64 %task123), !dbg !247
  %i125 = load i64, ptr %i, align 8, !dbg !248, !tbaa !5
  %add126 = add i64 %i125, 1, !dbg !248
  store i64 %add126, ptr %i, align 8, !dbg !248, !tbaa !5
  br label %while.cond, !dbg !248

then30:                                           ; preds = %then
  %task33 = load i64, ptr %task, align 8, !dbg !241, !tbaa !5
  %ref34 = load ptr, ptr %task, align 8, !dbg !241, !tbaa !243
  %now_ns35 = load i64, ptr %now_ns, align 8, !dbg !241, !tbaa !5
  %call36 = call i64 @bare_task_check_deadline(ptr %ref34, i64 %now_ns35), !dbg !241
  br label %merge32, !dbg !241

else31:                                           ; preds = %then
  br label %merge32, !dbg !241

merge32:                                          ; preds = %else31, %then30
  %ifval = phi i64 [ %call36, %then30 ], [ 0, %else31 ], !dbg !241
  %task37 = load i64, ptr %task, align 8, !dbg !241, !tbaa !5
  %s.ptr38 = inttoptr i64 %task37 to ptr, !dbg !241
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 9, !dbg !241
  %wake_pending = load i64, ptr %field39, align 8, !dbg !241
  %cond40 = trunc i64 %wake_pending to i1, !dbg !241
  br i1 %cond40, label %then41, label %else42, !dbg !241

then41:                                           ; preds = %merge32
  %task44 = load i64, ptr %task, align 8, !dbg !249, !tbaa !5
  %s.ptr45 = inttoptr i64 %task44 to ptr, !dbg !249
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 1, !dbg !249
  %state = load i64, ptr %field46, align 8, !dbg !249
  %call47 = call i64 @bare_task_state_name(i64 %state), !dbg !249
  %sname = alloca i64, align 8, !dbg !249
  store i64 %call47, ptr %sname, align 8, !dbg !249
    #dbg_declare(ptr %sname, !226, !DIExpression(), !250)
  %streq = call i64 @str_eq(i64 %call47, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !249
  %cond48 = trunc i64 %streq to i1, !dbg !249
  br i1 %cond48, label %then49, label %else50, !dbg !249

else42:                                           ; preds = %merge32
  br label %merge43, !dbg !251

merge43:                                          ; preds = %else42, %merge51
  %ifval69 = phi i64 [ %ifval68, %merge51 ], [ 0, %else42 ], !dbg !251
  %task70 = load i64, ptr %task, align 8, !dbg !252, !tbaa !5
  %s.ptr71 = inttoptr i64 %task70 to ptr, !dbg !252
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 1, !dbg !252
  %state73 = load i64, ptr %field72, align 8, !dbg !252
  %call74 = call i64 @bare_task_state_name(i64 %state73), !dbg !252
  %tname = alloca i64, align 8, !dbg !252
  store i64 %call74, ptr %tname, align 8, !dbg !252
    #dbg_declare(ptr %tname, !227, !DIExpression(), !253)
  %streq75 = call i64 @str_eq(i64 %call74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !252
  %cond76 = trunc i64 %streq75 to i1, !dbg !252
  br i1 %cond76, label %then77, label %else78, !dbg !252

then49:                                           ; preds = %then41
  %task52 = load i64, ptr %task, align 8, !dbg !249, !tbaa !5
  %ref53 = load ptr, ptr %task, align 8, !dbg !249, !tbaa !243
  %call54 = call i64 @bare_task_is_terminal(ptr %ref53), !dbg !249
  %not.cmp55 = icmp eq i64 %call54, 0, !dbg !249
  %not56 = zext i1 %not.cmp55 to i64, !dbg !249
  %cond57 = trunc i64 %not56 to i1, !dbg !249
  br i1 %cond57, label %then58, label %else59, !dbg !249

else50:                                           ; preds = %then41
  br label %merge51, !dbg !251

merge51:                                          ; preds = %else50, %merge60
  %ifval68 = phi i64 [ %ifval67, %merge60 ], [ 0, %else50 ], !dbg !251
  br label %merge43, !dbg !251

then58:                                           ; preds = %then49
  %task61 = load i64, ptr %task, align 8, !dbg !254, !tbaa !5
  %s.ptr62 = inttoptr i64 %task61 to ptr, !dbg !254
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 1, !dbg !254
  store i64 1, ptr %field63, align 8, !dbg !254
  %task64 = load i64, ptr %task, align 8, !dbg !251, !tbaa !5
  %s.ptr65 = inttoptr i64 %task64 to ptr, !dbg !251
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 9, !dbg !251
  store i64 0, ptr %field66, align 8, !dbg !251
  br label %merge60, !dbg !251

else59:                                           ; preds = %then49
  br label %merge60, !dbg !251

merge60:                                          ; preds = %else59, %then58
  %ifval67 = phi i64 [ 0, %then58 ], [ 0, %else59 ], !dbg !251
  br label %merge51, !dbg !251

then77:                                           ; preds = %merge43
  %new_ready80 = load i64, ptr %new_ready, align 8, !dbg !252, !tbaa !5
  %task81 = load i64, ptr %task, align 8, !dbg !252, !tbaa !5
  %s.ptr82 = inttoptr i64 %task81 to ptr, !dbg !252
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr82, i32 0, i32 0, !dbg !252
  %id = load i64, ptr %field83, align 8, !dbg !252
  %call84 = call i64 @List.push(i64 %new_ready80, i64 %id), !dbg !252
  store i64 1, ptr %had_ready, align 8, !dbg !255, !tbaa !5
  br label %merge79, !dbg !255

else78:                                           ; preds = %merge43
  br label %merge79, !dbg !255

merge79:                                          ; preds = %else78, %then77
  %ifval85 = phi i64 [ 1, %then77 ], [ 0, %else78 ], !dbg !255
  %streq86 = call i64 @str_eq(i64 %call74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !255
  %cond87 = trunc i64 %streq86 to i1, !dbg !255
  br i1 %cond87, label %then88, label %else89, !dbg !255

then88:                                           ; preds = %merge79
  %now_ns91 = load i64, ptr %now_ns, align 8, !dbg !256, !tbaa !5
  %task92 = load i64, ptr %task, align 8, !dbg !256, !tbaa !5
  %s.ptr93 = inttoptr i64 %task92 to ptr, !dbg !256
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr93, i32 0, i32 8, !dbg !256
  store i64 %now_ns91, ptr %field94, align 8, !dbg !256
  %task95 = load i64, ptr %task, align 8, !dbg !257, !tbaa !5
  %s.ptr96 = inttoptr i64 %task95 to ptr, !dbg !257
  %field97 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr96, i32 0, i32 3, !dbg !257
  %poll_count = load i64, ptr %field97, align 8, !dbg !257
  %add98 = add i64 %poll_count, 1, !dbg !257
  %task99 = load i64, ptr %task, align 8, !dbg !257, !tbaa !5
  %s.ptr100 = inttoptr i64 %task99 to ptr, !dbg !257
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr100, i32 0, i32 3, !dbg !257
  store i64 %add98, ptr %field101, align 8, !dbg !257
  br label %merge90, !dbg !257

else89:                                           ; preds = %merge79
  br label %merge90, !dbg !257

merge90:                                          ; preds = %else89, %then88
  %ifval102 = phi i64 [ %add98, %then88 ], [ 0, %else89 ], !dbg !257
  %streq103 = call i64 @str_eq(i64 %call74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !257
  %cond104 = trunc i64 %streq103 to i1, !dbg !257
  br i1 %cond104, label %then105, label %else106, !dbg !257

then105:                                          ; preds = %merge90
  %now_ns108 = load i64, ptr %now_ns, align 8, !dbg !258, !tbaa !5
  %task109 = load i64, ptr %task, align 8, !dbg !258, !tbaa !5
  %s.ptr110 = inttoptr i64 %task109 to ptr, !dbg !258
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr110, i32 0, i32 8, !dbg !258
  store i64 %now_ns108, ptr %field111, align 8, !dbg !258
  %task112 = load i64, ptr %task, align 8, !dbg !247, !tbaa !5
  %s.ptr113 = inttoptr i64 %task112 to ptr, !dbg !247
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr113, i32 0, i32 3, !dbg !247
  %poll_count115 = load i64, ptr %field114, align 8, !dbg !247
  %add116 = add i64 %poll_count115, 1, !dbg !247
  %task117 = load i64, ptr %task, align 8, !dbg !247, !tbaa !5
  %s.ptr118 = inttoptr i64 %task117 to ptr, !dbg !247
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr118, i32 0, i32 3, !dbg !247
  store i64 %add116, ptr %field119, align 8, !dbg !247
  br label %merge107, !dbg !247

else106:                                          ; preds = %merge90
  br label %merge107, !dbg !247

merge107:                                         ; preds = %else106, %then105
  %ifval120 = phi i64 [ %add116, %then105 ], [ 0, %else106 ], !dbg !247
  br label %merge, !dbg !247

then137:                                          ; preds = %while.end
  %sched140 = load i64, ptr %sched, align 8, !dbg !259, !tbaa !5
  %s.ptr141 = inttoptr i64 %sched140 to ptr, !dbg !259
  %field142 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr141, i32 0, i32 9, !dbg !259
  store i64 0, ptr %field142, align 8, !dbg !259
  br label %merge139, !dbg !259

else138:                                          ; preds = %while.end
  %sched143 = load i64, ptr %sched, align 8, !dbg !260, !tbaa !5
  %s.ptr144 = inttoptr i64 %sched143 to ptr, !dbg !260
  %field145 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr144, i32 0, i32 9, !dbg !260
  %idle_polls = load i64, ptr %field145, align 8, !dbg !260
  %add146 = add i64 %idle_polls, 1, !dbg !260
  %sched147 = load i64, ptr %sched, align 8, !dbg !260, !tbaa !5
  %s.ptr148 = inttoptr i64 %sched147 to ptr, !dbg !260
  %field149 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr148, i32 0, i32 9, !dbg !260
  store i64 %add146, ptr %field149, align 8, !dbg !260
  br label %merge139, !dbg !260

merge139:                                         ; preds = %else138, %then137
  %ifval150 = phi i64 [ 0, %then137 ], [ %add146, %else138 ], !dbg !260
  ret i64 %ifval150, !dbg !260
}

define i64 @bare_scheduler_idle_count(i64 %0) !dbg !261 {
entry:
  %sched = alloca i64, align 8, !dbg !260
  store i64 %0, ptr %sched, align 8, !dbg !260
  %sched1 = load i64, ptr %sched, align 8, !dbg !262, !tbaa !5
  %s.ptr = inttoptr i64 %sched1 to ptr, !dbg !262
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !262
  %idle_polls = load i64, ptr %field, align 8, !dbg !262
  ret i64 %idle_polls, !dbg !262
}

define i64 @bare_scheduler_tick_count(i64 %0) !dbg !263 {
entry:
  %sched = alloca i64, align 8, !dbg !262
  store i64 %0, ptr %sched, align 8, !dbg !262
  %sched1 = load i64, ptr %sched, align 8, !dbg !264, !tbaa !5
  %s.ptr = inttoptr i64 %sched1 to ptr, !dbg !264
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !264
  %tick_count = load i64, ptr %field, align 8, !dbg !264
  ret i64 %tick_count, !dbg !264
}

define i64 @bare_scheduler_total_polls(i64 %0) !dbg !265 {
entry:
  %sched = alloca i64, align 8, !dbg !264
  store i64 %0, ptr %sched, align 8, !dbg !264
  %sched1 = load i64, ptr %sched, align 8, !dbg !266, !tbaa !5
  %s.ptr = inttoptr i64 %sched1 to ptr, !dbg !266
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !266
  %total_polls = load i64, ptr %field, align 8, !dbg !266
  ret i64 %total_polls, !dbg !266
}

define i64 @bare_scheduler_configure_watchdog(i64 %0, i64 %1, i64 %2) !dbg !267 {
entry:
  %sched = alloca i64, align 8, !dbg !266
  store i64 %0, ptr %sched, align 8, !dbg !266
  %enable_watchdog = alloca i64, align 8, !dbg !266
  store i64 %1, ptr %enable_watchdog, align 8, !dbg !266
  %timeout_polls = alloca i64, align 8, !dbg !266
  store i64 %2, ptr %timeout_polls, align 8, !dbg !266
  %enable_watchdog1 = load i64, ptr %enable_watchdog, align 8, !dbg !268, !tbaa !5
  %sched2 = load i64, ptr %sched, align 8, !dbg !268, !tbaa !5
  %s.ptr = inttoptr i64 %sched2 to ptr, !dbg !268
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !268
  store i64 %enable_watchdog1, ptr %field, align 8, !dbg !268
  %timeout_polls3 = load i64, ptr %timeout_polls, align 8, !dbg !269, !tbaa !5
  %sched4 = load i64, ptr %sched, align 8, !dbg !269, !tbaa !5
  %s.ptr5 = inttoptr i64 %sched4 to ptr, !dbg !269
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 11, !dbg !269
  store i64 %timeout_polls3, ptr %field6, align 8, !dbg !269
  ret i64 %timeout_polls3, !dbg !269
}

define i64 @bare_scheduler_watchdog_triggered(i64 %0) !dbg !270 {
entry:
  %sched = alloca i64, align 8, !dbg !269
  store i64 %0, ptr %sched, align 8, !dbg !269
  %sched1 = load i64, ptr %sched, align 8, !dbg !269, !tbaa !5
  %s.ptr = inttoptr i64 %sched1 to ptr, !dbg !269
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !269
  %enable_watchdog = load i64, ptr %field, align 8, !dbg !269
  %not.cmp = icmp eq i64 %enable_watchdog, 0, !dbg !269
  %not = zext i1 %not.cmp to i64, !dbg !269
  %cond = trunc i64 %not to i1, !dbg !269
  br i1 %cond, label %then, label %else, !dbg !269

then:                                             ; preds = %entry
  ret i64 0, !dbg !271

else:                                             ; preds = %entry
  br label %merge, !dbg !271

merge:                                            ; preds = %else
  %sched2 = load i64, ptr %sched, align 8, !dbg !271, !tbaa !5
  %s.ptr3 = inttoptr i64 %sched2 to ptr, !dbg !271
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 11, !dbg !271
  %watchdog_timeout_polls = load i64, ptr %field4, align 8, !dbg !271
  %eq = icmp eq i64 %watchdog_timeout_polls, 0, !dbg !271
  %eq.i64 = zext i1 %eq to i64, !dbg !271
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !271
  br i1 %cond5, label %then6, label %else7, !dbg !271

then6:                                            ; preds = %merge
  ret i64 0, !dbg !272

else7:                                            ; preds = %merge
  br label %merge8, !dbg !272

merge8:                                           ; preds = %else7
  %sched9 = load i64, ptr %sched, align 8, !dbg !273, !tbaa !5
  %s.ptr10 = inttoptr i64 %sched9 to ptr, !dbg !273
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 9, !dbg !273
  %idle_polls = load i64, ptr %field11, align 8, !dbg !273
  %sched12 = load i64, ptr %sched, align 8, !dbg !273, !tbaa !5
  %s.ptr13 = inttoptr i64 %sched12 to ptr, !dbg !273
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 11, !dbg !273
  %watchdog_timeout_polls15 = load i64, ptr %field14, align 8, !dbg !273
  %gt = icmp sgt i64 %idle_polls, %watchdog_timeout_polls15, !dbg !273
  %gt.i64 = zext i1 %gt to i64, !dbg !273
  ret i64 %gt.i64, !dbg !273
}

define i64 @bare_scheduler_suspend(i64 %0) !dbg !274 {
entry:
  %sched = alloca i64, align 8, !dbg !273
  store i64 %0, ptr %sched, align 8, !dbg !273
  %sched1 = load i64, ptr %sched, align 8, !dbg !277, !tbaa !5
  %s.ptr = inttoptr i64 %sched1 to ptr, !dbg !277
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !277
  %state = load i64, ptr %field, align 8, !dbg !277
  %call = call i64 @bare_scheduler_state_name(i64 %state), !dbg !277
  %name = alloca i64, align 8, !dbg !277
  store i64 %call, ptr %name, align 8, !dbg !277
    #dbg_declare(ptr %name, !276, !DIExpression(), !278)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !277
  %cond = trunc i64 %streq to i1, !dbg !277
  br i1 %cond, label %then, label %else, !dbg !277

then:                                             ; preds = %entry
  %sched2 = load i64, ptr %sched, align 8, !dbg !279, !tbaa !5
  %s.ptr3 = inttoptr i64 %sched2 to ptr, !dbg !279
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !279
  store i64 2, ptr %field4, align 8, !dbg !279
  br label %merge, !dbg !279

else:                                             ; preds = %entry
  br label %merge, !dbg !279

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 2, %then ], [ 0, %else ], !dbg !279
  ret i64 %ifval, !dbg !279
}

define i64 @bare_scheduler_shutdown(i64 %0) !dbg !280 {
entry:
  %sched = alloca i64, align 8, !dbg !279
  store i64 %0, ptr %sched, align 8, !dbg !279
  %sched1 = load i64, ptr %sched, align 8, !dbg !281, !tbaa !5
  %s.ptr = inttoptr i64 %sched1 to ptr, !dbg !281
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !281
  store i64 3, ptr %field, align 8, !dbg !281
  ret i64 3, !dbg !281
}

define i64 @new_bare_timer(i64 %0, i64 %1) !dbg !282 {
entry:
  %id = alloca i64, align 8, !dbg !281
  store i64 %0, ptr %id, align 8, !dbg !281
  %deadline_ns = alloca i64, align 8, !dbg !281
  store i64 %1, ptr %deadline_ns, align 8, !dbg !281
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !283
  %id1 = load i64, ptr %id, align 8, !dbg !283, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !283
  store i64 %id1, ptr %field, align 8, !dbg !283
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !283
  store i64 0, ptr %field2, align 8, !dbg !283
  %deadline_ns3 = load i64, ptr %deadline_ns, align 8, !dbg !283, !tbaa !5
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !283
  store i64 %deadline_ns3, ptr %field4, align 8, !dbg !283
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !283
  store i64 0, ptr %field5, align 8, !dbg !283
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !283
  store i64 0, ptr %field6, align 8, !dbg !283
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !283
  store i64 0, ptr %field7, align 8, !dbg !283
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !283
  ret i64 %struct.i64, !dbg !283
}

define i64 @bare_timer_arm(i64 %0) !dbg !284 {
entry:
  %timer = alloca i64, align 8, !dbg !283
  store i64 %0, ptr %timer, align 8, !dbg !283
  %timer1 = load i64, ptr %timer, align 8, !dbg !287, !tbaa !5
  %s.ptr = inttoptr i64 %timer1 to ptr, !dbg !287
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !287
  %state = load i64, ptr %field, align 8, !dbg !287
  %call = call i64 @bare_timer_state_name(i64 %state), !dbg !287
  %name = alloca i64, align 8, !dbg !287
  store i64 %call, ptr %name, align 8, !dbg !287
    #dbg_declare(ptr %name, !286, !DIExpression(), !288)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !287
  %cond = trunc i64 %streq to i1, !dbg !287
  br i1 %cond, label %then, label %else, !dbg !287

then:                                             ; preds = %entry
  %timer2 = load i64, ptr %timer, align 8, !dbg !289, !tbaa !5
  %s.ptr3 = inttoptr i64 %timer2 to ptr, !dbg !289
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !289
  store i64 1, ptr %field4, align 8, !dbg !289
  ret i64 1, !dbg !290

else:                                             ; preds = %entry
  br label %merge, !dbg !290

merge:                                            ; preds = %else
  ret i64 0, !dbg !291
}

define i64 @bare_timer_check(i64 %0, i64 %1) !dbg !292 {
entry:
  %timer = alloca i64, align 8, !dbg !291
  store i64 %0, ptr %timer, align 8, !dbg !291
  %now_ns = alloca i64, align 8, !dbg !291
  store i64 %1, ptr %now_ns, align 8, !dbg !291
  %timer1 = load i64, ptr %timer, align 8, !dbg !295, !tbaa !5
  %s.ptr = inttoptr i64 %timer1 to ptr, !dbg !295
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !295
  %state = load i64, ptr %field, align 8, !dbg !295
  %call = call i64 @bare_timer_state_name(i64 %state), !dbg !295
  %name = alloca i64, align 8, !dbg !295
  store i64 %call, ptr %name, align 8, !dbg !295
    #dbg_declare(ptr %name, !294, !DIExpression(), !296)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !295
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !295
  %strne = zext i1 %strne.cmp to i64, !dbg !295
  %cond = trunc i64 %strne to i1, !dbg !295
  br i1 %cond, label %then, label %else, !dbg !295

then:                                             ; preds = %entry
  ret i64 0, !dbg !297

else:                                             ; preds = %entry
  br label %merge, !dbg !297

merge:                                            ; preds = %else
  %now_ns2 = load i64, ptr %now_ns, align 8, !dbg !297, !tbaa !5
  %timer3 = load i64, ptr %timer, align 8, !dbg !297, !tbaa !5
  %s.ptr4 = inttoptr i64 %timer3 to ptr, !dbg !297
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !297
  %deadline_ns = load i64, ptr %field5, align 8, !dbg !297
  %ge = icmp sge i64 %now_ns2, %deadline_ns, !dbg !297
  %ge.i64 = zext i1 %ge to i64, !dbg !297
  %cond6 = trunc i64 %ge.i64 to i1, !dbg !297
  br i1 %cond6, label %then7, label %else8, !dbg !297

then7:                                            ; preds = %merge
  %timer10 = load i64, ptr %timer, align 8, !dbg !297, !tbaa !5
  %s.ptr11 = inttoptr i64 %timer10 to ptr, !dbg !297
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 4, !dbg !297
  %is_periodic = load i64, ptr %field12, align 8, !dbg !297
  %cond13 = trunc i64 %is_periodic to i1, !dbg !297
  br i1 %cond13, label %then14, label %else15, !dbg !297

else8:                                            ; preds = %merge
  br label %merge9, !dbg !298

merge9:                                           ; preds = %else8
  ret i64 0, !dbg !299

then14:                                           ; preds = %then7
  %timer17 = load i64, ptr %timer, align 8, !dbg !300, !tbaa !5
  %s.ptr18 = inttoptr i64 %timer17 to ptr, !dbg !300
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 2, !dbg !300
  %deadline_ns20 = load i64, ptr %field19, align 8, !dbg !300
  %timer21 = load i64, ptr %timer, align 8, !dbg !300, !tbaa !5
  %s.ptr22 = inttoptr i64 %timer21 to ptr, !dbg !300
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 3, !dbg !300
  %period_ns = load i64, ptr %field23, align 8, !dbg !300
  %add = add i64 %deadline_ns20, %period_ns, !dbg !300
  %timer24 = load i64, ptr %timer, align 8, !dbg !300, !tbaa !5
  %s.ptr25 = inttoptr i64 %timer24 to ptr, !dbg !300
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 2, !dbg !300
  store i64 %add, ptr %field26, align 8, !dbg !300
  br label %merge16, !dbg !300

else15:                                           ; preds = %then7
  %timer27 = load i64, ptr %timer, align 8, !dbg !301, !tbaa !5
  %s.ptr28 = inttoptr i64 %timer27 to ptr, !dbg !301
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 1, !dbg !301
  store i64 2, ptr %field29, align 8, !dbg !301
  br label %merge16, !dbg !301

merge16:                                          ; preds = %else15, %then14
  %ifval = phi i64 [ %add, %then14 ], [ 2, %else15 ], !dbg !301
  ret i64 1, !dbg !298
}

define i64 @bare_timer_cancel(i64 %0) !dbg !302 {
entry:
  %timer = alloca i64, align 8, !dbg !299
  store i64 %0, ptr %timer, align 8, !dbg !299
  %timer1 = load i64, ptr %timer, align 8, !dbg !305, !tbaa !5
  %s.ptr = inttoptr i64 %timer1 to ptr, !dbg !305
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !305
  %state = load i64, ptr %field, align 8, !dbg !305
  %call = call i64 @bare_timer_state_name(i64 %state), !dbg !305
  %name = alloca i64, align 8, !dbg !305
  store i64 %call, ptr %name, align 8, !dbg !305
    #dbg_declare(ptr %name, !304, !DIExpression(), !306)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !305
  %cond = trunc i64 %streq to i1, !dbg !305
  br i1 %cond, label %then, label %else, !dbg !305

then:                                             ; preds = %entry
  %timer2 = load i64, ptr %timer, align 8, !dbg !307, !tbaa !5
  %s.ptr3 = inttoptr i64 %timer2 to ptr, !dbg !307
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !307
  store i64 3, ptr %field4, align 8, !dbg !307
  ret i64 1, !dbg !308

else:                                             ; preds = %entry
  br label %merge, !dbg !308

merge:                                            ; preds = %else
  ret i64 0, !dbg !309
}

define i64 @bare_timer_state(i64 %0) !dbg !310 {
entry:
  %timer = alloca i64, align 8, !dbg !309
  store i64 %0, ptr %timer, align 8, !dbg !309
  %timer1 = load i64, ptr %timer, align 8, !dbg !311, !tbaa !5
  %s.ptr = inttoptr i64 %timer1 to ptr, !dbg !311
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !311
  %state = load i64, ptr %field, align 8, !dbg !311
  ret i64 %state, !dbg !311
}

define i64 @new_bare_timer_wheel() !dbg !312 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !313
  %call = call i64 @List.new(), !dbg !313
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !313
  store i64 %call, ptr %field, align 8, !dbg !313
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !313
  store i64 0, ptr %field1, align 8, !dbg !313
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !313
  store i64 0, ptr %field2, align 8, !dbg !313
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !313
  store i64 0, ptr %field3, align 8, !dbg !313
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !313
  store i64 0, ptr %field4, align 8, !dbg !313
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !313
  ret i64 %struct.i64, !dbg !313
}

define i64 @bare_timer_wheel_add(i64 %0, i64 %1) !dbg !314 {
entry:
  %wheel = alloca i64, align 8, !dbg !313
  store i64 %0, ptr %wheel, align 8, !dbg !313
  %timer = alloca i64, align 8, !dbg !313
  store i64 %1, ptr %timer, align 8, !dbg !313
  %timer1 = load i64, ptr %timer, align 8, !dbg !317, !tbaa !5
  %s.ptr = inttoptr i64 %timer1 to ptr, !dbg !317
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !317
  %state = load i64, ptr %field, align 8, !dbg !317
  %call = call i64 @bare_timer_state_name(i64 %state), !dbg !317
  %name = alloca i64, align 8, !dbg !317
  store i64 %call, ptr %name, align 8, !dbg !317
    #dbg_declare(ptr %name, !316, !DIExpression(), !318)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !317
  %cond = trunc i64 %streq to i1, !dbg !317
  br i1 %cond, label %then, label %else, !dbg !317

then:                                             ; preds = %entry
  %wheel2 = load i64, ptr %wheel, align 8, !dbg !319, !tbaa !5
  %s.ptr3 = inttoptr i64 %wheel2 to ptr, !dbg !319
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !319
  %active_count = load i64, ptr %field4, align 8, !dbg !319
  %add = add i64 %active_count, 1, !dbg !319
  %wheel5 = load i64, ptr %wheel, align 8, !dbg !319, !tbaa !5
  %s.ptr6 = inttoptr i64 %wheel5 to ptr, !dbg !319
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !319
  store i64 %add, ptr %field7, align 8, !dbg !319
  %wheel8 = load i64, ptr %wheel, align 8, !dbg !319, !tbaa !5
  %s.ptr9 = inttoptr i64 %wheel8 to ptr, !dbg !319
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 4, !dbg !319
  %has_pending = load i64, ptr %field10, align 8, !dbg !319
  %not.cmp = icmp eq i64 %has_pending, 0, !dbg !319
  %not = zext i1 %not.cmp to i64, !dbg !319
  %cond11 = trunc i64 %not to i1, !dbg !319
  br i1 %cond11, label %then12, label %else13, !dbg !319

else:                                             ; preds = %entry
  br label %merge, !dbg !320

merge:                                            ; preds = %else, %merge14
  %ifval43 = phi i64 [ %ifval42, %merge14 ], [ 0, %else ], !dbg !320
  %wheel44 = load i64, ptr %wheel, align 8, !dbg !320, !tbaa !5
  %s.ptr45 = inttoptr i64 %wheel44 to ptr, !dbg !320
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 0, !dbg !320
  %timers = load i64, ptr %field46, align 8, !dbg !320
  %timer47 = load i64, ptr %timer, align 8, !dbg !320, !tbaa !5
  %call48 = call i64 @List.push(i64 %timers, i64 %timer47), !dbg !320
  ret i64 %call48, !dbg !320

then12:                                           ; preds = %then
  %timer15 = load i64, ptr %timer, align 8, !dbg !321, !tbaa !5
  %s.ptr16 = inttoptr i64 %timer15 to ptr, !dbg !321
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 2, !dbg !321
  %deadline_ns = load i64, ptr %field17, align 8, !dbg !321
  %wheel18 = load i64, ptr %wheel, align 8, !dbg !321, !tbaa !5
  %s.ptr19 = inttoptr i64 %wheel18 to ptr, !dbg !321
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 3, !dbg !321
  store i64 %deadline_ns, ptr %field20, align 8, !dbg !321
  %wheel21 = load i64, ptr %wheel, align 8, !dbg !322, !tbaa !5
  %s.ptr22 = inttoptr i64 %wheel21 to ptr, !dbg !322
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 4, !dbg !322
  store i64 1, ptr %field23, align 8, !dbg !322
  br label %merge14, !dbg !322

else13:                                           ; preds = %then
  %timer24 = load i64, ptr %timer, align 8, !dbg !322, !tbaa !5
  %s.ptr25 = inttoptr i64 %timer24 to ptr, !dbg !322
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 2, !dbg !322
  %deadline_ns27 = load i64, ptr %field26, align 8, !dbg !322
  %wheel28 = load i64, ptr %wheel, align 8, !dbg !322, !tbaa !5
  %s.ptr29 = inttoptr i64 %wheel28 to ptr, !dbg !322
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 3, !dbg !322
  %next_expiry_ns = load i64, ptr %field30, align 8, !dbg !322
  %lt = icmp slt i64 %deadline_ns27, %next_expiry_ns, !dbg !322
  %lt.i64 = zext i1 %lt to i64, !dbg !322
  %cond31 = trunc i64 %lt.i64 to i1, !dbg !322
  br i1 %cond31, label %then32, label %else33, !dbg !322

merge14:                                          ; preds = %merge34, %then12
  %ifval42 = phi i64 [ 1, %then12 ], [ %ifval, %merge34 ], !dbg !320
  br label %merge, !dbg !320

then32:                                           ; preds = %else13
  %timer35 = load i64, ptr %timer, align 8, !dbg !320, !tbaa !5
  %s.ptr36 = inttoptr i64 %timer35 to ptr, !dbg !320
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 2, !dbg !320
  %deadline_ns38 = load i64, ptr %field37, align 8, !dbg !320
  %wheel39 = load i64, ptr %wheel, align 8, !dbg !320, !tbaa !5
  %s.ptr40 = inttoptr i64 %wheel39 to ptr, !dbg !320
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 3, !dbg !320
  store i64 %deadline_ns38, ptr %field41, align 8, !dbg !320
  br label %merge34, !dbg !320

else33:                                           ; preds = %else13
  br label %merge34, !dbg !320

merge34:                                          ; preds = %else33, %then32
  %ifval = phi i64 [ %deadline_ns38, %then32 ], [ 0, %else33 ], !dbg !320
  br label %merge14, !dbg !320
}

define i64 @bare_timer_wheel_tick(i64 %0, i64 %1) !dbg !323 {
entry:
  %wheel = alloca i64, align 8, !dbg !320
  store i64 %0, ptr %wheel, align 8, !dbg !320
  %now_ns = alloca i64, align 8, !dbg !320
  store i64 %1, ptr %now_ns, align 8, !dbg !320
  %now_ns1 = load i64, ptr %now_ns, align 8, !dbg !335, !tbaa !5
  %wheel2 = load i64, ptr %wheel, align 8, !dbg !335, !tbaa !5
  %s.ptr = inttoptr i64 %wheel2 to ptr, !dbg !335
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !335
  store i64 %now_ns1, ptr %field, align 8, !dbg !335
  %expired_count = alloca i64, align 8, !dbg !336
  store i64 0, ptr %expired_count, align 8, !dbg !336, !tbaa !5
    #dbg_declare(ptr %expired_count, !325, !DIExpression(), !337)
  %new_timers = alloca i64, align 8, !dbg !338
  %call = call i64 @List.new(), !dbg !338
  store i64 %call, ptr %new_timers, align 8, !dbg !338, !tbaa !5
    #dbg_declare(ptr %new_timers, !326, !DIExpression(), !339)
  %new_active = alloca i64, align 8, !dbg !340
  store i64 0, ptr %new_active, align 8, !dbg !340, !tbaa !5
    #dbg_declare(ptr %new_active, !327, !DIExpression(), !341)
  %new_next = alloca i64, align 8, !dbg !342
  store i64 0, ptr %new_next, align 8, !dbg !342, !tbaa !5
    #dbg_declare(ptr %new_next, !328, !DIExpression(), !343)
  %has_next = alloca i64, align 8, !dbg !344
  store i64 0, ptr %has_next, align 8, !dbg !344, !tbaa !5
    #dbg_declare(ptr %has_next, !329, !DIExpression(), !345)
  %wheel3 = load i64, ptr %wheel, align 8, !dbg !346, !tbaa !5
  %s.ptr4 = inttoptr i64 %wheel3 to ptr, !dbg !346
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !346
  %timers = load i64, ptr %field5, align 8, !dbg !346
  %call6 = call i64 @List.len(i64 %timers), !dbg !346
  %len = alloca i64, align 8, !dbg !346
  store i64 %call6, ptr %len, align 8, !dbg !346
    #dbg_declare(ptr %len, !330, !DIExpression(), !347)
  %i = alloca i64, align 8, !dbg !348
  store i64 0, ptr %i, align 8, !dbg !348, !tbaa !5
    #dbg_declare(ptr %i, !331, !DIExpression(), !349)
  br label %while.cond, !dbg !350

while.cond:                                       ; preds = %merge25, %entry
  %i7 = load i64, ptr %i, align 8, !dbg !350, !tbaa !5
  %lt = icmp slt i64 %i7, %call6, !dbg !350
  %lt.i64 = zext i1 %lt to i64, !dbg !350
  %cond = trunc i64 %lt.i64 to i1, !dbg !350
  br i1 %cond, label %while.body, label %while.end, !dbg !350

while.body:                                       ; preds = %while.cond
  %timer = alloca i64, align 8, !dbg !351
  %wheel8 = load i64, ptr %wheel, align 8, !dbg !351, !tbaa !5
  %s.ptr9 = inttoptr i64 %wheel8 to ptr, !dbg !351
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !351
  %timers11 = load i64, ptr %field10, align 8, !dbg !351
  %i12 = load i64, ptr %i, align 8, !dbg !351, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %timers11, i64 %i12), !dbg !351
  store i64 %tget, ptr %timer, align 8, !dbg !351, !tbaa !5
    #dbg_declare(ptr %timer, !332, !DIExpression(), !352)
  %timer13 = load i64, ptr %timer, align 8, !dbg !353, !tbaa !5
  %ref = load ptr, ptr %timer, align 8, !dbg !353, !tbaa !243
  %now_ns14 = load i64, ptr %now_ns, align 8, !dbg !353, !tbaa !5
  %call15 = call i64 @bare_timer_check(ptr %ref, i64 %now_ns14), !dbg !353
  %checked = alloca i64, align 8, !dbg !353
  store i64 %call15, ptr %checked, align 8, !dbg !353
    #dbg_declare(ptr %checked, !333, !DIExpression(), !354)
  %cond16 = trunc i64 %call15 to i1, !dbg !353
  br i1 %cond16, label %then, label %else, !dbg !353

while.end:                                        ; preds = %while.cond
  %new_timers59 = load i64, ptr %new_timers, align 8, !dbg !355, !tbaa !5
  %wheel60 = load i64, ptr %wheel, align 8, !dbg !355, !tbaa !5
  %s.ptr61 = inttoptr i64 %wheel60 to ptr, !dbg !355
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 0, !dbg !355
  store i64 %new_timers59, ptr %field62, align 8, !dbg !355
  %new_active63 = load i64, ptr %new_active, align 8, !dbg !356, !tbaa !5
  %wheel64 = load i64, ptr %wheel, align 8, !dbg !356, !tbaa !5
  %s.ptr65 = inttoptr i64 %wheel64 to ptr, !dbg !356
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 1, !dbg !356
  store i64 %new_active63, ptr %field66, align 8, !dbg !356
  %new_next67 = load i64, ptr %new_next, align 8, !dbg !357, !tbaa !5
  %wheel68 = load i64, ptr %wheel, align 8, !dbg !357, !tbaa !5
  %s.ptr69 = inttoptr i64 %wheel68 to ptr, !dbg !357
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 3, !dbg !357
  store i64 %new_next67, ptr %field70, align 8, !dbg !357
  %has_next71 = load i64, ptr %has_next, align 8, !dbg !358, !tbaa !5
  %wheel72 = load i64, ptr %wheel, align 8, !dbg !358, !tbaa !5
  %s.ptr73 = inttoptr i64 %wheel72 to ptr, !dbg !358
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 4, !dbg !358
  store i64 %has_next71, ptr %field74, align 8, !dbg !358
  %expired_count75 = load i64, ptr %expired_count, align 8, !dbg !359, !tbaa !5
  ret i64 %expired_count75, !dbg !359

then:                                             ; preds = %while.body
  %expired_count17 = load i64, ptr %expired_count, align 8, !dbg !360, !tbaa !5
  %add = add i64 %expired_count17, 1, !dbg !360
  store i64 %add, ptr %expired_count, align 8, !dbg !360, !tbaa !5
  br label %merge, !dbg !360

else:                                             ; preds = %while.body
  br label %merge, !dbg !360

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !360
  %timer18 = load i64, ptr %timer, align 8, !dbg !361, !tbaa !5
  %s.ptr19 = inttoptr i64 %timer18 to ptr, !dbg !361
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 1, !dbg !361
  %state = load i64, ptr %field20, align 8, !dbg !361
  %call21 = call i64 @bare_timer_state_name(i64 %state), !dbg !361
  %tname = alloca i64, align 8, !dbg !361
  store i64 %call21, ptr %tname, align 8, !dbg !361
    #dbg_declare(ptr %tname, !334, !DIExpression(), !362)
  %streq = call i64 @str_eq(i64 %call21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !361
  %cond22 = trunc i64 %streq to i1, !dbg !361
  br i1 %cond22, label %then23, label %else24, !dbg !361

then23:                                           ; preds = %merge
  %new_active26 = load i64, ptr %new_active, align 8, !dbg !363, !tbaa !5
  %add27 = add i64 %new_active26, 1, !dbg !363
  store i64 %add27, ptr %new_active, align 8, !dbg !363, !tbaa !5
  %has_next28 = load i64, ptr %has_next, align 8, !dbg !363, !tbaa !5
  %not.cmp = icmp eq i64 %has_next28, 0, !dbg !363
  %not = zext i1 %not.cmp to i64, !dbg !363
  %cond29 = trunc i64 %not to i1, !dbg !363
  br i1 %cond29, label %then30, label %else31, !dbg !363

else24:                                           ; preds = %merge
  br label %merge25, !dbg !364

merge25:                                          ; preds = %else24, %merge32
  %ifval53 = phi i64 [ %ifval52, %merge32 ], [ 0, %else24 ], !dbg !364
  %new_timers54 = load i64, ptr %new_timers, align 8, !dbg !364, !tbaa !5
  %timer55 = load i64, ptr %timer, align 8, !dbg !364, !tbaa !5
  %call56 = call i64 @List.push(i64 %new_timers54, i64 %timer55), !dbg !364
  %i57 = load i64, ptr %i, align 8, !dbg !365, !tbaa !5
  %add58 = add i64 %i57, 1, !dbg !365
  store i64 %add58, ptr %i, align 8, !dbg !365, !tbaa !5
  br label %while.cond, !dbg !365

then30:                                           ; preds = %then23
  %timer33 = load i64, ptr %timer, align 8, !dbg !366, !tbaa !5
  %s.ptr34 = inttoptr i64 %timer33 to ptr, !dbg !366
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 2, !dbg !366
  %deadline_ns = load i64, ptr %field35, align 8, !dbg !366
  store i64 %deadline_ns, ptr %new_next, align 8, !dbg !366, !tbaa !5
  store i64 1, ptr %has_next, align 8, !dbg !367, !tbaa !5
  br label %merge32, !dbg !367

else31:                                           ; preds = %then23
  %timer36 = load i64, ptr %timer, align 8, !dbg !367, !tbaa !5
  %s.ptr37 = inttoptr i64 %timer36 to ptr, !dbg !367
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 2, !dbg !367
  %deadline_ns39 = load i64, ptr %field38, align 8, !dbg !367
  %new_next40 = load i64, ptr %new_next, align 8, !dbg !367, !tbaa !5
  %lt41 = icmp slt i64 %deadline_ns39, %new_next40, !dbg !367
  %lt.i6442 = zext i1 %lt41 to i64, !dbg !367
  %cond43 = trunc i64 %lt.i6442 to i1, !dbg !367
  br i1 %cond43, label %then44, label %else45, !dbg !367

merge32:                                          ; preds = %merge46, %then30
  %ifval52 = phi i64 [ 1, %then30 ], [ %ifval51, %merge46 ], !dbg !364
  br label %merge25, !dbg !364

then44:                                           ; preds = %else31
  %timer47 = load i64, ptr %timer, align 8, !dbg !364, !tbaa !5
  %s.ptr48 = inttoptr i64 %timer47 to ptr, !dbg !364
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 2, !dbg !364
  %deadline_ns50 = load i64, ptr %field49, align 8, !dbg !364
  store i64 %deadline_ns50, ptr %new_next, align 8, !dbg !364, !tbaa !5
  br label %merge46, !dbg !364

else45:                                           ; preds = %else31
  br label %merge46, !dbg !364

merge46:                                          ; preds = %else45, %then44
  %ifval51 = phi i64 [ %deadline_ns50, %then44 ], [ 0, %else45 ], !dbg !364
  br label %merge32, !dbg !364
}

define i64 @bare_timer_wheel_next_deadline(i64 %0) !dbg !368 {
entry:
  %wheel = alloca i64, align 8, !dbg !359
  store i64 %0, ptr %wheel, align 8, !dbg !359
  %wheel1 = load i64, ptr %wheel, align 8, !dbg !369, !tbaa !5
  %s.ptr = inttoptr i64 %wheel1 to ptr, !dbg !369
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !369
  %next_expiry_ns = load i64, ptr %field, align 8, !dbg !369
  ret i64 %next_expiry_ns, !dbg !369
}

define i64 @bare_timer_wheel_active_count(i64 %0) !dbg !370 {
entry:
  %wheel = alloca i64, align 8, !dbg !369
  store i64 %0, ptr %wheel, align 8, !dbg !369
  %wheel1 = load i64, ptr %wheel, align 8, !dbg !371, !tbaa !5
  %s.ptr = inttoptr i64 %wheel1 to ptr, !dbg !371
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !371
  %active_count = load i64, ptr %field, align 8, !dbg !371
  ret i64 %active_count, !dbg !371
}

define i64 @bare_timer_wheel_has_pending(i64 %0) !dbg !372 {
entry:
  %wheel = alloca i64, align 8, !dbg !371
  store i64 %0, ptr %wheel, align 8, !dbg !371
  %wheel1 = load i64, ptr %wheel, align 8, !dbg !373, !tbaa !5
  %s.ptr = inttoptr i64 %wheel1 to ptr, !dbg !373
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !373
  %has_pending = load i64, ptr %field, align 8, !dbg !373
  ret i64 %has_pending, !dbg !373
}

define i64 @new_bare_async_config(i64 %0) !dbg !374 {
entry:
  %mode = alloca i64, align 8, !dbg !373
  store i64 %0, ptr %mode, align 8, !dbg !373
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !375
  %mode1 = load i64, ptr %mode, align 8, !dbg !375, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !375
  store i64 %mode1, ptr %field, align 8, !dbg !375
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !375
  store i64 32, ptr %field2, align 8, !dbg !375
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !375
  store i64 4096, ptr %field3, align 8, !dbg !375
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !375
  store i64 1000000, ptr %field4, align 8, !dbg !375
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !375
  store i64 1, ptr %field5, align 8, !dbg !375
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !375
  store i64 0, ptr %field6, align 8, !dbg !375
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !375
  store i64 0, ptr %field7, align 8, !dbg !375
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !375
  store i64 0, ptr %field8, align 8, !dbg !375
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !375
  ret i64 %struct.i64, !dbg !375
}

define i64 @default_interrupt_config() !dbg !376 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !377
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !377
  store i64 0, ptr %field, align 8, !dbg !377
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !377
  store i64 16, ptr %field1, align 8, !dbg !377
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !377
  store i64 2048, ptr %field2, align 8, !dbg !377
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !377
  store i64 1000000, ptr %field3, align 8, !dbg !377
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !377
  store i64 1, ptr %field4, align 8, !dbg !377
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !377
  store i64 1, ptr %field5, align 8, !dbg !377
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !377
  store i64 1, ptr %field6, align 8, !dbg !377
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !377
  store i64 5000000000, ptr %field7, align 8, !dbg !377
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !377
  ret i64 %struct.i64, !dbg !377
}

define i64 @default_poll_loop_config() !dbg !378 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !379
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !379
  store i64 1, ptr %field, align 8, !dbg !379
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !379
  store i64 32, ptr %field1, align 8, !dbg !379
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !379
  store i64 4096, ptr %field2, align 8, !dbg !379
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !379
  store i64 10000000, ptr %field3, align 8, !dbg !379
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !379
  store i64 1, ptr %field4, align 8, !dbg !379
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !379
  store i64 0, ptr %field5, align 8, !dbg !379
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !379
  store i64 0, ptr %field6, align 8, !dbg !379
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !379
  store i64 0, ptr %field7, align 8, !dbg !379
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !379
  ret i64 %struct.i64, !dbg !379
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/async/bare_async.vl", directory: ".")
!2 = distinct !DISubprogram(name: "bare_async_mode_name", linkageName: "bare_async_mode_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 106, column: 37, scope: !2)
!10 = !DILocation(line: 105, column: 44, scope: !2)
!11 = distinct !DISubprogram(name: "bare_task_state_name", linkageName: "bare_task_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!12 = !DILocation(line: 116, column: 35, scope: !11)
!13 = !DILocation(line: 111, column: 33, scope: !11)
!14 = !DILocation(line: 112, column: 34, scope: !11)
!15 = !DILocation(line: 113, column: 36, scope: !11)
!16 = !DILocation(line: 114, column: 38, scope: !11)
!17 = !DILocation(line: 115, column: 38, scope: !11)
!18 = distinct !DISubprogram(name: "bare_task_priority_name", linkageName: "bare_task_priority_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 125, column: 42, scope: !18)
!20 = !DILocation(line: 121, column: 40, scope: !18)
!21 = !DILocation(line: 122, column: 36, scope: !18)
!22 = !DILocation(line: 123, column: 38, scope: !18)
!23 = !DILocation(line: 124, column: 35, scope: !18)
!24 = distinct !DISubprogram(name: "bare_task_priority_rank", linkageName: "bare_task_priority_rank", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 134, column: 42, scope: !24)
!26 = !DILocation(line: 130, column: 40, scope: !24)
!27 = !DILocation(line: 131, column: 36, scope: !24)
!28 = !DILocation(line: 132, column: 38, scope: !24)
!29 = !DILocation(line: 133, column: 35, scope: !24)
!30 = distinct !DISubprogram(name: "bare_scheduler_state_name", linkageName: "bare_scheduler_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!31 = !DILocation(line: 142, column: 46, scope: !30)
!32 = !DILocation(line: 139, column: 41, scope: !30)
!33 = !DILocation(line: 140, column: 41, scope: !30)
!34 = !DILocation(line: 141, column: 43, scope: !30)
!35 = distinct !DISubprogram(name: "bare_timer_state_name", linkageName: "bare_timer_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = !DILocation(line: 150, column: 39, scope: !35)
!37 = !DILocation(line: 147, column: 38, scope: !35)
!38 = !DILocation(line: 148, column: 35, scope: !35)
!39 = !DILocation(line: 149, column: 37, scope: !35)
!40 = distinct !DISubprogram(name: "new_bare_task", linkageName: "new_bare_task", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 156, column: 5, scope: !40)
!42 = distinct !DISubprogram(name: "bare_task_make_ready", linkageName: "bare_task_make_ready", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !43)
!43 = !{!44}
!44 = !DILocalVariable(name: "name", scope: !42, file: !1, line: 170, type: !45)
!45 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!46 = !DILocation(line: 170, column: 5, scope: !42)
!47 = !DILocation(line: 170, scope: !42)
!48 = !DILocation(line: 172, column: 20, scope: !42)
!49 = !DILocation(line: 173, column: 9, scope: !42)
!50 = !DILocation(line: 176, column: 20, scope: !42)
!51 = !DILocation(line: 177, column: 9, scope: !42)
!52 = !DILocation(line: 179, column: 5, scope: !42)
!53 = distinct !DISubprogram(name: "bare_task_start", linkageName: "bare_task_start", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !54)
!54 = !{!55}
!55 = !DILocalVariable(name: "name", scope: !53, file: !1, line: 182, type: !45)
!56 = !DILocation(line: 182, column: 5, scope: !53)
!57 = !DILocation(line: 182, scope: !53)
!58 = !DILocation(line: 184, column: 20, scope: !53)
!59 = !DILocation(line: 185, column: 27, scope: !53)
!60 = !DILocation(line: 186, column: 9, scope: !53)
!61 = !DILocation(line: 188, column: 5, scope: !53)
!62 = distinct !DISubprogram(name: "bare_task_suspend", linkageName: "bare_task_suspend", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !63)
!63 = !{!64}
!64 = !DILocalVariable(name: "name", scope: !62, file: !1, line: 191, type: !45)
!65 = !DILocation(line: 191, column: 5, scope: !62)
!66 = !DILocation(line: 191, scope: !62)
!67 = !DILocation(line: 193, column: 20, scope: !62)
!68 = !DILocation(line: 194, column: 9, scope: !62)
!69 = !DILocation(line: 196, column: 5, scope: !62)
!70 = distinct !DISubprogram(name: "bare_task_complete", linkageName: "bare_task_complete", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !71)
!71 = !{!72}
!72 = !DILocalVariable(name: "name", scope: !70, file: !1, line: 199, type: !45)
!73 = !DILocation(line: 199, column: 5, scope: !70)
!74 = !DILocation(line: 199, scope: !70)
!75 = !DILocation(line: 201, column: 20, scope: !70)
!76 = !DILocation(line: 202, column: 9, scope: !70)
!77 = !DILocation(line: 204, column: 5, scope: !70)
!78 = distinct !DISubprogram(name: "bare_task_fail", linkageName: "bare_task_fail", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !79)
!79 = !{!80}
!80 = !DILocalVariable(name: "name", scope: !78, file: !1, line: 207, type: !45)
!81 = !DILocation(line: 207, column: 5, scope: !78)
!82 = !DILocation(line: 207, scope: !78)
!83 = !DILocation(line: 209, column: 20, scope: !78)
!84 = !DILocation(line: 210, column: 9, scope: !78)
!85 = !DILocation(line: 212, column: 5, scope: !78)
!86 = distinct !DISubprogram(name: "bare_task_is_terminal", linkageName: "bare_task_is_terminal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !87)
!87 = !{!88}
!88 = !DILocalVariable(name: "name", scope: !86, file: !1, line: 215, type: !45)
!89 = !DILocation(line: 215, column: 5, scope: !86)
!90 = !DILocation(line: 215, scope: !86)
!91 = !DILocation(line: 217, column: 9, scope: !86)
!92 = !DILocation(line: 220, column: 9, scope: !86)
!93 = !DILocation(line: 222, column: 5, scope: !86)
!94 = distinct !DISubprogram(name: "bare_task_state", linkageName: "bare_task_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!95 = !DILocation(line: 225, column: 5, scope: !94)
!96 = distinct !DISubprogram(name: "bare_task_priority", linkageName: "bare_task_priority", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!97 = !DILocation(line: 228, column: 5, scope: !96)
!98 = distinct !DISubprogram(name: "bare_task_poll_count", linkageName: "bare_task_poll_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!99 = !DILocation(line: 231, column: 5, scope: !98)
!100 = distinct !DISubprogram(name: "bare_task_deadline_ns", linkageName: "bare_task_deadline_ns", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!101 = !DILocation(line: 234, column: 5, scope: !100)
!102 = distinct !DISubprogram(name: "bare_task_has_deadline", linkageName: "bare_task_has_deadline", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!103 = !DILocation(line: 237, column: 5, scope: !102)
!104 = distinct !DISubprogram(name: "bare_task_wake_pending", linkageName: "bare_task_wake_pending", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!105 = !DILocation(line: 240, column: 5, scope: !104)
!106 = distinct !DISubprogram(name: "bare_task_set_deadline", linkageName: "bare_task_set_deadline", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!107 = !DILocation(line: 243, column: 22, scope: !106)
!108 = !DILocation(line: 244, column: 23, scope: !106)
!109 = distinct !DISubprogram(name: "bare_task_check_deadline", linkageName: "bare_task_check_deadline", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!110 = !DILocation(line: 248, column: 9, scope: !109)
!111 = !DILocation(line: 254, column: 9, scope: !109)
!112 = !DILocation(line: 256, column: 5, scope: !109)
!113 = !DILocation(line: 252, column: 24, scope: !109)
!114 = distinct !DISubprogram(name: "bare_task_wake", linkageName: "bare_task_wake", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!115 = !DILocation(line: 259, column: 23, scope: !114)
!116 = distinct !DISubprogram(name: "new_bare_scheduler", linkageName: "new_bare_scheduler", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!117 = !DILocation(line: 263, column: 5, scope: !116)
!118 = distinct !DISubprogram(name: "bare_scheduler_start", linkageName: "bare_scheduler_start", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !119)
!119 = !{!120}
!120 = !DILocalVariable(name: "name", scope: !118, file: !1, line: 279, type: !45)
!121 = !DILocation(line: 279, column: 5, scope: !118)
!122 = !DILocation(line: 279, scope: !118)
!123 = !DILocation(line: 281, column: 21, scope: !118)
!124 = !DILocation(line: 282, column: 9, scope: !118)
!125 = !DILocation(line: 284, column: 5, scope: !118)
!126 = distinct !DISubprogram(name: "bare_task_count_u64", linkageName: "bare_task_count_u64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !127)
!127 = !{!128, !129, !130}
!128 = !DILocalVariable(name: "count", scope: !126, file: !1, line: 287, type: !45)
!129 = !DILocalVariable(name: "i", scope: !126, file: !1, line: 288, type: !45)
!130 = !DILocalVariable(name: "len", scope: !126, file: !1, line: 289, type: !45)
!131 = !DILocation(line: 287, column: 5, scope: !126)
!132 = !DILocation(line: 287, scope: !126)
!133 = !DILocation(line: 288, column: 5, scope: !126)
!134 = !DILocation(line: 288, scope: !126)
!135 = !DILocation(line: 289, column: 5, scope: !126)
!136 = !DILocation(line: 289, scope: !126)
!137 = !DILocation(line: 290, column: 5, scope: !126)
!138 = !DILocation(line: 291, column: 15, scope: !126)
!139 = !DILocation(line: 292, column: 11, scope: !126)
!140 = !DILocation(line: 294, column: 5, scope: !126)
!141 = distinct !DISubprogram(name: "bare_scheduler_add_task", linkageName: "bare_scheduler_add_task", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !142)
!142 = !{!143}
!143 = !DILocalVariable(name: "count", scope: !141, file: !1, line: 297, type: !45)
!144 = !DILocation(line: 297, column: 5, scope: !141)
!145 = !DILocation(line: 297, scope: !141)
!146 = !DILocation(line: 299, column: 9, scope: !141)
!147 = !DILocation(line: 302, column: 5, scope: !141)
!148 = distinct !DISubprogram(name: "bare_scheduler_task_count", linkageName: "bare_scheduler_task_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!149 = !DILocation(line: 305, column: 5, scope: !148)
!150 = distinct !DISubprogram(name: "bare_scheduler_remove_completed", linkageName: "bare_scheduler_remove_completed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !151)
!151 = !{!152, !153, !154, !155, !156, !157}
!152 = !DILocalVariable(name: "new_tasks", scope: !150, file: !1, line: 308, type: !45)
!153 = !DILocalVariable(name: "new_ready", scope: !150, file: !1, line: 309, type: !45)
!154 = !DILocalVariable(name: "len", scope: !150, file: !1, line: 310, type: !45)
!155 = !DILocalVariable(name: "i", scope: !150, file: !1, line: 311, type: !45)
!156 = !DILocalVariable(name: "task", scope: !150, file: !1, line: 313, type: !45)
!157 = !DILocalVariable(name: "sname", scope: !150, file: !1, line: 316, type: !45)
!158 = !DILocation(line: 308, column: 5, scope: !150)
!159 = !DILocation(line: 308, scope: !150)
!160 = !DILocation(line: 309, column: 5, scope: !150)
!161 = !DILocation(line: 309, scope: !150)
!162 = !DILocation(line: 310, column: 5, scope: !150)
!163 = !DILocation(line: 310, scope: !150)
!164 = !DILocation(line: 311, column: 5, scope: !150)
!165 = !DILocation(line: 311, scope: !150)
!166 = !DILocation(line: 312, column: 5, scope: !150)
!167 = !DILocation(line: 313, column: 9, scope: !150)
!168 = !DILocation(line: 313, scope: !150)
!169 = !DILocation(line: 323, column: 17, scope: !150)
!170 = !DILocation(line: 324, column: 23, scope: !150)
!171 = !DILocation(line: 316, column: 13, scope: !150)
!172 = !DILocation(line: 316, scope: !150)
!173 = !DILocation(line: 321, column: 11, scope: !150)
!174 = distinct !DISubprogram(name: "bare_scheduler_pick_next", linkageName: "bare_scheduler_pick_next", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !175)
!175 = !{!176, !177, !178, !179, !180, !181, !182, !183}
!176 = !DILocalVariable(name: "best_id", scope: !174, file: !1, line: 327, type: !45)
!177 = !DILocalVariable(name: "best_rank", scope: !174, file: !1, line: 328, type: !45)
!178 = !DILocalVariable(name: "found", scope: !174, file: !1, line: 329, type: !45)
!179 = !DILocalVariable(name: "len", scope: !174, file: !1, line: 330, type: !45)
!180 = !DILocalVariable(name: "i", scope: !174, file: !1, line: 331, type: !45)
!181 = !DILocalVariable(name: "task", scope: !174, file: !1, line: 333, type: !45)
!182 = !DILocalVariable(name: "sname", scope: !174, file: !1, line: 334, type: !45)
!183 = !DILocalVariable(name: "rank", scope: !174, file: !1, line: 336, type: !45)
!184 = !DILocation(line: 327, column: 5, scope: !174)
!185 = !DILocation(line: 327, scope: !174)
!186 = !DILocation(line: 328, column: 5, scope: !174)
!187 = !DILocation(line: 328, scope: !174)
!188 = !DILocation(line: 329, column: 5, scope: !174)
!189 = !DILocation(line: 329, scope: !174)
!190 = !DILocation(line: 330, column: 5, scope: !174)
!191 = !DILocation(line: 330, scope: !174)
!192 = !DILocation(line: 331, column: 5, scope: !174)
!193 = !DILocation(line: 331, scope: !174)
!194 = !DILocation(line: 332, column: 5, scope: !174)
!195 = !DILocation(line: 333, column: 9, scope: !174)
!196 = !DILocation(line: 333, scope: !174)
!197 = !DILocation(line: 334, column: 9, scope: !174)
!198 = !DILocation(line: 334, scope: !174)
!199 = !DILocation(line: 345, column: 5, scope: !174)
!200 = !DILocation(line: 336, column: 13, scope: !174)
!201 = !DILocation(line: 336, scope: !174)
!202 = !DILocation(line: 340, column: 23, scope: !174)
!203 = !DILocation(line: 343, column: 11, scope: !174)
!204 = !DILocation(line: 338, column: 25, scope: !174)
!205 = !DILocation(line: 339, column: 27, scope: !174)
!206 = distinct !DISubprogram(name: "bare_scheduler_pick_next_task_id", linkageName: "bare_scheduler_pick_next_task_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !207)
!207 = !{!208}
!208 = !DILocalVariable(name: "result", scope: !206, file: !1, line: 348, type: !45)
!209 = !DILocation(line: 348, column: 5, scope: !206)
!210 = !DILocation(line: 348, scope: !206)
!211 = !DILocation(line: 349, column: 5, scope: !206)
!212 = distinct !DISubprogram(name: "bare_scheduler_has_ready_task", linkageName: "bare_scheduler_has_ready_task", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !213)
!213 = !{!214}
!214 = !DILocalVariable(name: "result", scope: !212, file: !1, line: 352, type: !45)
!215 = !DILocation(line: 352, column: 5, scope: !212)
!216 = !DILocation(line: 352, scope: !212)
!217 = !DILocation(line: 353, column: 5, scope: !212)
!218 = distinct !DISubprogram(name: "bare_scheduler_tick", linkageName: "bare_scheduler_tick", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !219)
!219 = !{!220, !221, !222, !223, !224, !225, !226, !227}
!220 = !DILocalVariable(name: "new_tasks", scope: !218, file: !1, line: 358, type: !45)
!221 = !DILocalVariable(name: "new_ready", scope: !218, file: !1, line: 359, type: !45)
!222 = !DILocalVariable(name: "had_ready", scope: !218, file: !1, line: 360, type: !45)
!223 = !DILocalVariable(name: "len", scope: !218, file: !1, line: 361, type: !45)
!224 = !DILocalVariable(name: "i", scope: !218, file: !1, line: 362, type: !45)
!225 = !DILocalVariable(name: "task", scope: !218, file: !1, line: 364, type: !45)
!226 = !DILocalVariable(name: "sname", scope: !218, file: !1, line: 370, type: !45)
!227 = !DILocalVariable(name: "tname", scope: !218, file: !1, line: 378, type: !45)
!228 = !DILocation(line: 356, column: 22, scope: !218)
!229 = !DILocation(line: 357, column: 23, scope: !218)
!230 = !DILocation(line: 358, column: 5, scope: !218)
!231 = !DILocation(line: 358, scope: !218)
!232 = !DILocation(line: 359, column: 5, scope: !218)
!233 = !DILocation(line: 359, scope: !218)
!234 = !DILocation(line: 360, column: 5, scope: !218)
!235 = !DILocation(line: 360, scope: !218)
!236 = !DILocation(line: 361, column: 5, scope: !218)
!237 = !DILocation(line: 361, scope: !218)
!238 = !DILocation(line: 362, column: 5, scope: !218)
!239 = !DILocation(line: 362, scope: !218)
!240 = !DILocation(line: 363, column: 5, scope: !218)
!241 = !DILocation(line: 364, column: 9, scope: !218)
!242 = !DILocation(line: 364, scope: !218)
!243 = !{!244, !244, i64 0}
!244 = !{!"vela_ptr", !7, i64 0}
!245 = !DILocation(line: 395, column: 17, scope: !218)
!246 = !DILocation(line: 396, column: 23, scope: !218)
!247 = !DILocation(line: 389, column: 33, scope: !218)
!248 = !DILocation(line: 393, column: 11, scope: !218)
!249 = !DILocation(line: 370, column: 17, scope: !218)
!250 = !DILocation(line: 370, scope: !218)
!251 = !DILocation(line: 374, column: 43, scope: !218)
!252 = !DILocation(line: 378, column: 13, scope: !218)
!253 = !DILocation(line: 378, scope: !218)
!254 = !DILocation(line: 373, column: 36, scope: !218)
!255 = !DILocation(line: 381, column: 27, scope: !218)
!256 = !DILocation(line: 384, column: 35, scope: !218)
!257 = !DILocation(line: 385, column: 33, scope: !218)
!258 = !DILocation(line: 388, column: 35, scope: !218)
!259 = !DILocation(line: 398, column: 26, scope: !218)
!260 = !DILocation(line: 400, column: 26, scope: !218)
!261 = distinct !DISubprogram(name: "bare_scheduler_idle_count", linkageName: "bare_scheduler_idle_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!262 = !DILocation(line: 404, column: 5, scope: !261)
!263 = distinct !DISubprogram(name: "bare_scheduler_tick_count", linkageName: "bare_scheduler_tick_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!264 = !DILocation(line: 407, column: 5, scope: !263)
!265 = distinct !DISubprogram(name: "bare_scheduler_total_polls", linkageName: "bare_scheduler_total_polls", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!266 = !DILocation(line: 410, column: 5, scope: !265)
!267 = distinct !DISubprogram(name: "bare_scheduler_configure_watchdog", linkageName: "bare_scheduler_configure_watchdog", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!268 = !DILocation(line: 413, column: 27, scope: !267)
!269 = !DILocation(line: 414, column: 34, scope: !267)
!270 = distinct !DISubprogram(name: "bare_scheduler_watchdog_triggered", linkageName: "bare_scheduler_watchdog_triggered", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!271 = !DILocation(line: 420, column: 9, scope: !270)
!272 = !DILocation(line: 423, column: 9, scope: !270)
!273 = !DILocation(line: 425, column: 5, scope: !270)
!274 = distinct !DISubprogram(name: "bare_scheduler_suspend", linkageName: "bare_scheduler_suspend", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !275)
!275 = !{!276}
!276 = !DILocalVariable(name: "name", scope: !274, file: !1, line: 428, type: !45)
!277 = !DILocation(line: 428, column: 5, scope: !274)
!278 = !DILocation(line: 428, scope: !274)
!279 = !DILocation(line: 430, column: 21, scope: !274)
!280 = distinct !DISubprogram(name: "bare_scheduler_shutdown", linkageName: "bare_scheduler_shutdown", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!281 = !DILocation(line: 434, column: 17, scope: !280)
!282 = distinct !DISubprogram(name: "new_bare_timer", linkageName: "new_bare_timer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!283 = !DILocation(line: 439, column: 5, scope: !282)
!284 = distinct !DISubprogram(name: "bare_timer_arm", linkageName: "bare_timer_arm", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !285)
!285 = !{!286}
!286 = !DILocalVariable(name: "name", scope: !284, file: !1, line: 449, type: !45)
!287 = !DILocation(line: 449, column: 5, scope: !284)
!288 = !DILocation(line: 449, scope: !284)
!289 = !DILocation(line: 451, column: 21, scope: !284)
!290 = !DILocation(line: 452, column: 9, scope: !284)
!291 = !DILocation(line: 454, column: 5, scope: !284)
!292 = distinct !DISubprogram(name: "bare_timer_check", linkageName: "bare_timer_check", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !293)
!293 = !{!294}
!294 = !DILocalVariable(name: "name", scope: !292, file: !1, line: 457, type: !45)
!295 = !DILocation(line: 457, column: 5, scope: !292)
!296 = !DILocation(line: 457, scope: !292)
!297 = !DILocation(line: 459, column: 9, scope: !292)
!298 = !DILocation(line: 467, column: 9, scope: !292)
!299 = !DILocation(line: 469, column: 5, scope: !292)
!300 = !DILocation(line: 463, column: 31, scope: !292)
!301 = !DILocation(line: 465, column: 25, scope: !292)
!302 = distinct !DISubprogram(name: "bare_timer_cancel", linkageName: "bare_timer_cancel", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !303)
!303 = !{!304}
!304 = !DILocalVariable(name: "name", scope: !302, file: !1, line: 472, type: !45)
!305 = !DILocation(line: 472, column: 5, scope: !302)
!306 = !DILocation(line: 472, scope: !302)
!307 = !DILocation(line: 474, column: 21, scope: !302)
!308 = !DILocation(line: 475, column: 9, scope: !302)
!309 = !DILocation(line: 477, column: 5, scope: !302)
!310 = distinct !DISubprogram(name: "bare_timer_state", linkageName: "bare_timer_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!311 = !DILocation(line: 480, column: 5, scope: !310)
!312 = distinct !DISubprogram(name: "new_bare_timer_wheel", linkageName: "new_bare_timer_wheel", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!313 = !DILocation(line: 483, column: 5, scope: !312)
!314 = distinct !DISubprogram(name: "bare_timer_wheel_add", linkageName: "bare_timer_wheel_add", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !315)
!315 = !{!316}
!316 = !DILocalVariable(name: "name", scope: !314, file: !1, line: 492, type: !45)
!317 = !DILocation(line: 492, column: 5, scope: !314)
!318 = !DILocation(line: 492, scope: !314)
!319 = !DILocation(line: 494, column: 28, scope: !314)
!320 = !DILocation(line: 500, column: 38, scope: !314)
!321 = !DILocation(line: 496, column: 34, scope: !314)
!322 = !DILocation(line: 497, column: 31, scope: !314)
!323 = distinct !DISubprogram(name: "bare_timer_wheel_tick", linkageName: "bare_timer_wheel_tick", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !324)
!324 = !{!325, !326, !327, !328, !329, !330, !331, !332, !333, !334}
!325 = !DILocalVariable(name: "expired_count", scope: !323, file: !1, line: 508, type: !45)
!326 = !DILocalVariable(name: "new_timers", scope: !323, file: !1, line: 509, type: !45)
!327 = !DILocalVariable(name: "new_active", scope: !323, file: !1, line: 510, type: !45)
!328 = !DILocalVariable(name: "new_next", scope: !323, file: !1, line: 511, type: !45)
!329 = !DILocalVariable(name: "has_next", scope: !323, file: !1, line: 512, type: !45)
!330 = !DILocalVariable(name: "len", scope: !323, file: !1, line: 513, type: !45)
!331 = !DILocalVariable(name: "i", scope: !323, file: !1, line: 514, type: !45)
!332 = !DILocalVariable(name: "timer", scope: !323, file: !1, line: 516, type: !45)
!333 = !DILocalVariable(name: "checked", scope: !323, file: !1, line: 517, type: !45)
!334 = !DILocalVariable(name: "tname", scope: !323, file: !1, line: 521, type: !45)
!335 = !DILocation(line: 507, column: 22, scope: !323)
!336 = !DILocation(line: 508, column: 5, scope: !323)
!337 = !DILocation(line: 508, scope: !323)
!338 = !DILocation(line: 509, column: 5, scope: !323)
!339 = !DILocation(line: 509, scope: !323)
!340 = !DILocation(line: 510, column: 5, scope: !323)
!341 = !DILocation(line: 510, scope: !323)
!342 = !DILocation(line: 511, column: 5, scope: !323)
!343 = !DILocation(line: 511, scope: !323)
!344 = !DILocation(line: 512, column: 5, scope: !323)
!345 = !DILocation(line: 512, scope: !323)
!346 = !DILocation(line: 513, column: 5, scope: !323)
!347 = !DILocation(line: 513, scope: !323)
!348 = !DILocation(line: 514, column: 5, scope: !323)
!349 = !DILocation(line: 514, scope: !323)
!350 = !DILocation(line: 515, column: 5, scope: !323)
!351 = !DILocation(line: 516, column: 9, scope: !323)
!352 = !DILocation(line: 516, scope: !323)
!353 = !DILocation(line: 517, column: 9, scope: !323)
!354 = !DILocation(line: 517, scope: !323)
!355 = !DILocation(line: 536, column: 18, scope: !323)
!356 = !DILocation(line: 537, column: 24, scope: !323)
!357 = !DILocation(line: 538, column: 26, scope: !323)
!358 = !DILocation(line: 539, column: 23, scope: !323)
!359 = !DILocation(line: 540, column: 5, scope: !323)
!360 = !DILocation(line: 519, column: 27, scope: !323)
!361 = !DILocation(line: 521, column: 9, scope: !323)
!362 = !DILocation(line: 521, scope: !323)
!363 = !DILocation(line: 523, column: 24, scope: !323)
!364 = !DILocation(line: 529, column: 30, scope: !323)
!365 = !DILocation(line: 534, column: 11, scope: !323)
!366 = !DILocation(line: 525, column: 26, scope: !323)
!367 = !DILocation(line: 526, column: 26, scope: !323)
!368 = distinct !DISubprogram(name: "bare_timer_wheel_next_deadline", linkageName: "bare_timer_wheel_next_deadline", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!369 = !DILocation(line: 543, column: 5, scope: !368)
!370 = distinct !DISubprogram(name: "bare_timer_wheel_active_count", linkageName: "bare_timer_wheel_active_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!371 = !DILocation(line: 546, column: 5, scope: !370)
!372 = distinct !DISubprogram(name: "bare_timer_wheel_has_pending", linkageName: "bare_timer_wheel_has_pending", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!373 = !DILocation(line: 549, column: 5, scope: !372)
!374 = distinct !DISubprogram(name: "new_bare_async_config", linkageName: "new_bare_async_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!375 = !DILocation(line: 554, column: 5, scope: !374)
!376 = distinct !DISubprogram(name: "default_interrupt_config", linkageName: "default_interrupt_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!377 = !DILocation(line: 566, column: 5, scope: !376)
!378 = distinct !DISubprogram(name: "default_poll_loop_config", linkageName: "default_poll_loop_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!379 = !DILocation(line: 578, column: 5, scope: !378)
