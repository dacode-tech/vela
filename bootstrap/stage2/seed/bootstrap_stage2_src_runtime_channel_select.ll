; ModuleID = 'bootstrap/stage2/src/runtime/channel/select.vl'
source_filename = "bootstrap/stage2/src/runtime/channel/select.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@SELECT_NO_CHANNEL = constant i64 0
@SELECT_DEFAULT_PRIORITY = constant i64 1000
@SELECT_UNLIMITED_POLLS = constant i64 0
@.vstr = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"Recv\00" }>
@.vstr.1 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"Send\00" }>
@.vstr.2 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"Timeout\00" }>
@.vstr.3 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"Default\00" }>
@.vstr.4 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"Pending\00" }>
@.vstr.5 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"Ready\00" }>
@.vstr.6 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Completed\00" }>
@.vstr.7 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"Skipped\00" }>
@.vstr.8 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"Building\00" }>
@.vstr.9 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"Polling\00" }>
@.vstr.10 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"Resolved\00" }>
@.vstr.11 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Cancelled\00" }>
@.vstr.12 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"SelectCase(invalid)\00" }>
@.vstr.13 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"SelectResult(case=\00" }>
@.vstr.14 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c", kind=\00" }>
@.vstr.15 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c", timed_out=true)\00" }>
@.vstr.16 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"SelectResult(case=\00" }>
@.vstr.17 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c", kind=\00" }>
@.vstr.18 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", value=\00" }>
@.vstr.19 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.20 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"SelectResult(case=\00" }>
@.vstr.21 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c", kind=\00" }>
@.vstr.22 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.23 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"SelectCase(kind=\00" }>
@.vstr.24 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c", ch=\00" }>
@.vstr.25 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", state=\00" }>
@.vstr.26 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c", prio=\00" }>
@.vstr.27 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.28 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"SelectSet(state=\00" }>
@.vstr.29 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", cases=\00" }>
@.vstr.30 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", ready=\00" }>
@.vstr.31 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", polls=\00" }>
@.vstr.32 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>

define i64 @SelectCaseKind.Recv() {
entry:
  ret i64 0
}

define i64 @SelectCaseKind.Send() {
entry:
  ret i64 1
}

define i64 @SelectCaseKind.Timeout() {
entry:
  ret i64 2
}

define i64 @SelectCaseKind.Default() {
entry:
  ret i64 3
}

define i64 @SelectCaseState.Pending() {
entry:
  ret i64 0
}

define i64 @SelectCaseState.Ready() {
entry:
  ret i64 1
}

define i64 @SelectCaseState.Completed() {
entry:
  ret i64 2
}

define i64 @SelectCaseState.Skipped() {
entry:
  ret i64 3
}

define i64 @SelectState.Building() {
entry:
  ret i64 0
}

define i64 @SelectState.Polling() {
entry:
  ret i64 1
}

define i64 @SelectState.Resolved() {
entry:
  ret i64 2
}

define i64 @SelectState.Cancelled() {
entry:
  ret i64 3
}

define i64 @SelectCase.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @SelectCase.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SelectCase.__field_get_channel_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %channel_id = load i64, ptr %f.ptr, align 8
  ret i64 %channel_id
}

define i64 @SelectCase.__field_set_channel_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SelectCase.__field_get_state(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %state = load i64, ptr %f.ptr, align 8
  ret i64 %state
}

define i64 @SelectCase.__field_set_state(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SelectCase.__field_get_priority(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %priority = load i64, ptr %f.ptr, align 8
  ret i64 %priority
}

define i64 @SelectCase.__field_set_priority(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SelectCase.__field_get_timeout_ns(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %timeout_ns = load i64, ptr %f.ptr, align 8
  ret i64 %timeout_ns
}

define i64 @SelectCase.__field_set_timeout_ns(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SelectCase.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @SelectCase.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SelectCase.__field_get_has_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %has_value = load i64, ptr %f.ptr, align 8
  ret i64 %has_value
}

define i64 @SelectCase.__field_set_has_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SelectResult.__field_get_case_index(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %case_index = load i64, ptr %f.ptr, align 8
  ret i64 %case_index
}

define i64 @SelectResult.__field_set_case_index(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SelectResult.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @SelectResult.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SelectResult.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @SelectResult.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SelectResult.__field_get_has_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %has_value = load i64, ptr %f.ptr, align 8
  ret i64 %has_value
}

define i64 @SelectResult.__field_set_has_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SelectResult.__field_get_timed_out(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %timed_out = load i64, ptr %f.ptr, align 8
  ret i64 %timed_out
}

define i64 @SelectResult.__field_set_timed_out(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SelectSet.__field_get_cases(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %cases = load i64, ptr %f.ptr, align 8
  ret i64 %cases
}

define i64 @SelectSet.__field_set_cases(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SelectSet.__field_get_state(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %state = load i64, ptr %f.ptr, align 8
  ret i64 %state
}

define i64 @SelectSet.__field_set_state(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SelectSet.__field_get_resolved_index(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %resolved_index = load i64, ptr %f.ptr, align 8
  ret i64 %resolved_index
}

define i64 @SelectSet.__field_set_resolved_index(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SelectSet.__field_get_has_resolved(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %has_resolved = load i64, ptr %f.ptr, align 8
  ret i64 %has_resolved
}

define i64 @SelectSet.__field_set_has_resolved(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SelectSet.__field_get_poll_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %poll_count = load i64, ptr %f.ptr, align 8
  ret i64 %poll_count
}

define i64 @SelectSet.__field_set_poll_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SelectSet.__field_get_max_polls(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %max_polls = load i64, ptr %f.ptr, align 8
  ret i64 %max_polls
}

define i64 @SelectSet.__field_set_max_polls(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SelectSet.__field_get_randomize_order(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %randomize_order = load i64, ptr %f.ptr, align 8
  ret i64 %randomize_order
}

define i64 @SelectSet.__field_set_randomize_order(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @select_case_kind_name(i64 %0) !dbg !2 {
entry:
  %kind = alloca i64, align 8
  store i64 %0, ptr %kind, align 8
  %kind1 = load i64, ptr %kind, align 8
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %kind1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !5
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !6

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !6
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !6

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !7

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !7
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !7

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !8

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !8
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !8

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !5
}

define ptr @select_case_state_name(i64 %0) !dbg !9 {
entry:
  %st = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %st, align 8, !dbg !5
  %st1 = load i64, ptr %st, align 8, !dbg !5
  %match.res = alloca i64, align 8, !dbg !5
  store i64 0, ptr %match.res, align 8, !dbg !5
  %tag = and i64 %st1, 255, !dbg !5
  %match.cmp = icmp eq i64 %tag, 0, !dbg !5
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !5

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !10
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !10
  ret ptr %ret.ptr, !dbg !10

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !11

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !11
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !11

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !12

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !12
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !12

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !13

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !13
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !13

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !10
}

define ptr @select_state_name(i64 %0) !dbg !14 {
entry:
  %st = alloca i64, align 8, !dbg !10
  store i64 %0, ptr %st, align 8, !dbg !10
  %st1 = load i64, ptr %st, align 8, !dbg !10
  %match.res = alloca i64, align 8, !dbg !10
  store i64 0, ptr %match.res, align 8, !dbg !10
  %tag = and i64 %st1, 255, !dbg !10
  %match.cmp = icmp eq i64 %tag, 0, !dbg !10
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !10

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !15
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !15
  ret ptr %ret.ptr, !dbg !15

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !16

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !16
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !16

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !17

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !17
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !17

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !18

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !18
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !18

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !15
}

define ptr @new_select_case(i64 %0, i64 %1) !dbg !19 {
entry:
  %kind = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %kind, align 8, !dbg !15
  %channel_id = alloca i64, align 8, !dbg !15
  store i64 %1, ptr %channel_id, align 8, !dbg !15
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !20
  %kind1 = load i64, ptr %kind, align 8, !dbg !20
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !20
  store i64 %kind1, ptr %field, align 8, !dbg !20
  %channel_id2 = load i64, ptr %channel_id, align 8, !dbg !20
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !20
  store i64 %channel_id2, ptr %field3, align 8, !dbg !20
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !20
  store i64 0, ptr %field4, align 8, !dbg !20
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !20
  store i64 1000, ptr %field5, align 8, !dbg !20
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !20
  store i64 0, ptr %field6, align 8, !dbg !20
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !20
  store i64 0, ptr %field7, align 8, !dbg !20
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !20
  store i64 0, ptr %field8, align 8, !dbg !20
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !20
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !20
  ret ptr %ret.ptr, !dbg !20
}

declare noalias ptr @malloc(i32)

define ptr @select_case_set_timeout(ptr %0, i64 %1) !dbg !21 {
entry:
  %c = alloca ptr, align 8, !dbg !20
  store ptr %0, ptr %c, align 8, !dbg !20
  %ns = alloca i64, align 8, !dbg !20
  store i64 %1, ptr %ns, align 8, !dbg !20
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !22
  %c1 = load ptr, ptr %c, align 8, !dbg !22
  %v.i64 = ptrtoint ptr %c1 to i64, !dbg !22
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !22
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !22
  %kind = load i64, ptr %field, align 8, !dbg !22
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !22
  store i64 %kind, ptr %field2, align 8, !dbg !22
  %c3 = load ptr, ptr %c, align 8, !dbg !22
  %v.i644 = ptrtoint ptr %c3 to i64, !dbg !22
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !22
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !22
  %channel_id = load i64, ptr %field6, align 8, !dbg !22
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !22
  store i64 %channel_id, ptr %field7, align 8, !dbg !22
  %c8 = load ptr, ptr %c, align 8, !dbg !22
  %v.i649 = ptrtoint ptr %c8 to i64, !dbg !22
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !22
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !22
  %state = load i64, ptr %field11, align 8, !dbg !22
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !22
  store i64 %state, ptr %field12, align 8, !dbg !22
  %c13 = load ptr, ptr %c, align 8, !dbg !22
  %v.i6414 = ptrtoint ptr %c13 to i64, !dbg !22
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !22
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 3, !dbg !22
  %priority = load i64, ptr %field16, align 8, !dbg !22
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !22
  store i64 %priority, ptr %field17, align 8, !dbg !22
  %ns18 = load i64, ptr %ns, align 8, !dbg !22
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !22
  store i64 %ns18, ptr %field19, align 8, !dbg !22
  %c20 = load ptr, ptr %c, align 8, !dbg !22
  %v.i6421 = ptrtoint ptr %c20 to i64, !dbg !22
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !22
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 5, !dbg !22
  %value = load i64, ptr %field23, align 8, !dbg !22
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !22
  store i64 %value, ptr %field24, align 8, !dbg !22
  %c25 = load ptr, ptr %c, align 8, !dbg !22
  %v.i6426 = ptrtoint ptr %c25 to i64, !dbg !22
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !22
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 6, !dbg !22
  %has_value = load i64, ptr %field28, align 8, !dbg !22
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !22
  store i64 %has_value, ptr %field29, align 8, !dbg !22
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !22
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !22
  ret ptr %ret.ptr, !dbg !22
}

define ptr @select_case_set_value(ptr %0, i64 %1) !dbg !23 {
entry:
  %c = alloca ptr, align 8, !dbg !22
  store ptr %0, ptr %c, align 8, !dbg !22
  %val = alloca i64, align 8, !dbg !22
  store i64 %1, ptr %val, align 8, !dbg !22
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !24
  %c1 = load ptr, ptr %c, align 8, !dbg !24
  %v.i64 = ptrtoint ptr %c1 to i64, !dbg !24
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !24
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !24
  %kind = load i64, ptr %field, align 8, !dbg !24
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !24
  store i64 %kind, ptr %field2, align 8, !dbg !24
  %c3 = load ptr, ptr %c, align 8, !dbg !24
  %v.i644 = ptrtoint ptr %c3 to i64, !dbg !24
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !24
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !24
  %channel_id = load i64, ptr %field6, align 8, !dbg !24
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !24
  store i64 %channel_id, ptr %field7, align 8, !dbg !24
  %c8 = load ptr, ptr %c, align 8, !dbg !24
  %v.i649 = ptrtoint ptr %c8 to i64, !dbg !24
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !24
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !24
  %state = load i64, ptr %field11, align 8, !dbg !24
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !24
  store i64 %state, ptr %field12, align 8, !dbg !24
  %c13 = load ptr, ptr %c, align 8, !dbg !24
  %v.i6414 = ptrtoint ptr %c13 to i64, !dbg !24
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !24
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 3, !dbg !24
  %priority = load i64, ptr %field16, align 8, !dbg !24
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !24
  store i64 %priority, ptr %field17, align 8, !dbg !24
  %c18 = load ptr, ptr %c, align 8, !dbg !24
  %v.i6419 = ptrtoint ptr %c18 to i64, !dbg !24
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !24
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 4, !dbg !24
  %timeout_ns = load i64, ptr %field21, align 8, !dbg !24
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !24
  store i64 %timeout_ns, ptr %field22, align 8, !dbg !24
  %val23 = load i64, ptr %val, align 8, !dbg !24
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !24
  store i64 %val23, ptr %field24, align 8, !dbg !24
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !24
  store i64 1, ptr %field25, align 8, !dbg !24
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !24
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !24
  ret ptr %ret.ptr, !dbg !24
}

define internal ptr @case_with_state(ptr %0, i64 %1) !dbg !25 {
entry:
  %c = alloca ptr, align 8, !dbg !24
  store ptr %0, ptr %c, align 8, !dbg !24
  %new_state = alloca i64, align 8, !dbg !24
  store i64 %1, ptr %new_state, align 8, !dbg !24
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !26
  %c1 = load ptr, ptr %c, align 8, !dbg !26
  %v.i64 = ptrtoint ptr %c1 to i64, !dbg !26
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !26
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !26
  %kind = load i64, ptr %field, align 8, !dbg !26
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !26
  store i64 %kind, ptr %field2, align 8, !dbg !26
  %c3 = load ptr, ptr %c, align 8, !dbg !26
  %v.i644 = ptrtoint ptr %c3 to i64, !dbg !26
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !26
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !26
  %channel_id = load i64, ptr %field6, align 8, !dbg !26
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !26
  store i64 %channel_id, ptr %field7, align 8, !dbg !26
  %new_state8 = load i64, ptr %new_state, align 8, !dbg !26
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !26
  store i64 %new_state8, ptr %field9, align 8, !dbg !26
  %c10 = load ptr, ptr %c, align 8, !dbg !26
  %v.i6411 = ptrtoint ptr %c10 to i64, !dbg !26
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !26
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !26
  %priority = load i64, ptr %field13, align 8, !dbg !26
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !26
  store i64 %priority, ptr %field14, align 8, !dbg !26
  %c15 = load ptr, ptr %c, align 8, !dbg !26
  %v.i6416 = ptrtoint ptr %c15 to i64, !dbg !26
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !26
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 4, !dbg !26
  %timeout_ns = load i64, ptr %field18, align 8, !dbg !26
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !26
  store i64 %timeout_ns, ptr %field19, align 8, !dbg !26
  %c20 = load ptr, ptr %c, align 8, !dbg !26
  %v.i6421 = ptrtoint ptr %c20 to i64, !dbg !26
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !26
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 5, !dbg !26
  %value = load i64, ptr %field23, align 8, !dbg !26
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !26
  store i64 %value, ptr %field24, align 8, !dbg !26
  %c25 = load ptr, ptr %c, align 8, !dbg !26
  %v.i6426 = ptrtoint ptr %c25 to i64, !dbg !26
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !26
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 6, !dbg !26
  %has_value = load i64, ptr %field28, align 8, !dbg !26
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !26
  store i64 %has_value, ptr %field29, align 8, !dbg !26
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !26
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !26
  ret ptr %ret.ptr, !dbg !26
}

define i1 @select_case_is_terminal(ptr %0) !dbg !27 {
entry:
  %c = alloca ptr, align 8, !dbg !26
  store ptr %0, ptr %c, align 8, !dbg !26
  %c1 = load ptr, ptr %c, align 8, !dbg !26
  %v.i64 = ptrtoint ptr %c1 to i64, !dbg !26
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !26
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !26
  %state = load i64, ptr %field, align 8, !dbg !26
  %match.res = alloca i64, align 8, !dbg !26
  store i64 0, ptr %match.res, align 8, !dbg !26
  %tag = and i64 %state, 255, !dbg !26
  %match.cmp = icmp eq i64 %tag, 2, !dbg !26
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !26

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !28
  %r.i1 = trunc i64 %match.val to i1, !dbg !28
  ret i1 %r.i1, !dbg !28

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !29

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 3, !dbg !29
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !29

match.arm2:                                       ; preds = %match.next
  ret i1 true, !dbg !30

match.next4:                                      ; preds = %match.next
  br label %match.arm5, !dbg !30

match.arm5:                                       ; preds = %match.next4
  ret i1 false, !dbg !28
}

define ptr @select_case_mark_ready(ptr %0) !dbg !31 {
entry:
  %c = alloca ptr, align 8, !dbg !28
  store ptr %0, ptr %c, align 8, !dbg !28
  %c1 = load ptr, ptr %c, align 8, !dbg !28
  %v.i64 = ptrtoint ptr %c1 to i64, !dbg !28
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !28
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !28
  %state = load i64, ptr %field, align 8, !dbg !28
  %match.res = alloca i64, align 8, !dbg !28
  store i64 0, ptr %match.res, align 8, !dbg !28
  %tag = and i64 %state, 255, !dbg !28
  %match.cmp = icmp eq i64 %tag, 0, !dbg !28
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !28

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !32
  %ret.ptr8 = inttoptr i64 %match.val to ptr, !dbg !32
  ret ptr %ret.ptr8, !dbg !32

match.arm:                                        ; preds = %entry
  %c2 = load ptr, ptr %c, align 8, !dbg !33
  %v.i643 = ptrtoint ptr %c2 to i64, !dbg !33
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !33
  %call = call ptr @case_with_state(ptr %a.ptr, ptr inttoptr (i64 1 to ptr)), !dbg !33
  %r.nat = ptrtoint ptr %call to i64, !dbg !33
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !33
  ret ptr %ret.ptr, !dbg !33

match.next:                                       ; preds = %entry
  br label %match.arm4, !dbg !33

match.arm4:                                       ; preds = %match.next
  %c5 = load ptr, ptr %c, align 8, !dbg !32
  %v.i646 = ptrtoint ptr %c5 to i64, !dbg !32
  %ret.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !32
  ret ptr %ret.ptr7, !dbg !32
}

define ptr @select_case_mark_completed(ptr %0) !dbg !34 {
entry:
  %c = alloca ptr, align 8, !dbg !32
  store ptr %0, ptr %c, align 8, !dbg !32
  %c1 = load ptr, ptr %c, align 8, !dbg !32
  %v.i64 = ptrtoint ptr %c1 to i64, !dbg !32
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !32
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !32
  %state = load i64, ptr %field, align 8, !dbg !32
  %match.res = alloca i64, align 8, !dbg !32
  store i64 0, ptr %match.res, align 8, !dbg !32
  %tag = and i64 %state, 255, !dbg !32
  %match.cmp = icmp eq i64 %tag, 1, !dbg !32
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !32

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !35
  %ret.ptr8 = inttoptr i64 %match.val to ptr, !dbg !35
  ret ptr %ret.ptr8, !dbg !35

match.arm:                                        ; preds = %entry
  %c2 = load ptr, ptr %c, align 8, !dbg !36
  %v.i643 = ptrtoint ptr %c2 to i64, !dbg !36
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !36
  %call = call ptr @case_with_state(ptr %a.ptr, ptr inttoptr (i64 2 to ptr)), !dbg !36
  %r.nat = ptrtoint ptr %call to i64, !dbg !36
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !36
  ret ptr %ret.ptr, !dbg !36

match.next:                                       ; preds = %entry
  br label %match.arm4, !dbg !36

match.arm4:                                       ; preds = %match.next
  %c5 = load ptr, ptr %c, align 8, !dbg !35
  %v.i646 = ptrtoint ptr %c5 to i64, !dbg !35
  %ret.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !35
  ret ptr %ret.ptr7, !dbg !35
}

define ptr @select_case_mark_skipped(ptr %0) !dbg !37 {
entry:
  %c = alloca ptr, align 8, !dbg !35
  store ptr %0, ptr %c, align 8, !dbg !35
  %c1 = load ptr, ptr %c, align 8, !dbg !35
  %v.i64 = ptrtoint ptr %c1 to i64, !dbg !35
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !35
  %call = call i1 @select_case_is_terminal(ptr %a.ptr), !dbg !35
  %p.nat = zext i1 %call to i64, !dbg !35
  %cond = trunc i64 %p.nat to i1, !dbg !35
  br i1 %cond, label %then, label %else, !dbg !35

then:                                             ; preds = %entry
  %c2 = load ptr, ptr %c, align 8, !dbg !38
  %v.i643 = ptrtoint ptr %c2 to i64, !dbg !38
  %ret.ptr = inttoptr i64 %v.i643 to ptr, !dbg !38
  ret ptr %ret.ptr, !dbg !38

else:                                             ; preds = %entry
  br label %merge, !dbg !38

merge:                                            ; preds = %else
  %c4 = load ptr, ptr %c, align 8, !dbg !39
  %v.i645 = ptrtoint ptr %c4 to i64, !dbg !39
  %a.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !39
  %call7 = call ptr @case_with_state(ptr %a.ptr6, ptr inttoptr (i64 3 to ptr)), !dbg !39
  %r.nat = ptrtoint ptr %call7 to i64, !dbg !39
  %ret.ptr8 = inttoptr i64 %r.nat to ptr, !dbg !39
  ret ptr %ret.ptr8, !dbg !39
}

define internal void @rebuild_case_at(ptr %0, i64 %1, ptr %2) !dbg !40 {
entry:
  %set = alloca ptr, align 8, !dbg !39
  store ptr %0, ptr %set, align 8, !dbg !39
  %index = alloca i64, align 8, !dbg !39
  store i64 %1, ptr %index, align 8, !dbg !39
  %new_case = alloca ptr, align 8, !dbg !39
  store ptr %2, ptr %new_case, align 8, !dbg !39
  %result = alloca i64, align 8, !dbg !46
  %call = call i64 @List.new(), !dbg !46
  store i64 %call, ptr %result, align 8, !dbg !46
    #dbg_declare(ptr %result, !42, !DIExpression(), !47)
  %i = alloca i64, align 8, !dbg !48
  store i64 0, ptr %i, align 8, !dbg !48
    #dbg_declare(ptr %i, !44, !DIExpression(), !49)
  %set1 = load ptr, ptr %set, align 8, !dbg !50
  %v.i64 = ptrtoint ptr %set1 to i64, !dbg !50
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !50
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !50
  %cases = load i64, ptr %field, align 8, !dbg !50
  %call2 = call i64 @List.len(i64 %cases), !dbg !50
  %len = alloca i64, align 8, !dbg !50
  store i64 %call2, ptr %len, align 8, !dbg !50
    #dbg_declare(ptr %len, !45, !DIExpression(), !51)
  br label %while.cond, !dbg !52

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !52
  %lt = icmp slt i64 %i3, %call2, !dbg !52
  %lt.i64 = zext i1 %lt to i64, !dbg !52
  %cond = trunc i64 %lt.i64 to i1, !dbg !52
  br i1 %cond, label %while.body, label %while.end, !dbg !52

while.body:                                       ; preds = %while.cond
  %i4 = load i64, ptr %i, align 8, !dbg !52
  %index5 = load i64, ptr %index, align 8, !dbg !52
  %eq = icmp eq i64 %i4, %index5, !dbg !52
  %eq.i64 = zext i1 %eq to i64, !dbg !52
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !52
  br i1 %cond6, label %then, label %else, !dbg !52

while.end:                                        ; preds = %while.cond
  %result20 = load i64, ptr %result, align 8, !dbg !53
  %set21 = load ptr, ptr %set, align 8, !dbg !53
  %v.i6422 = ptrtoint ptr %set21 to i64, !dbg !53
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !53
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 0, !dbg !53
  store i64 %result20, ptr %field24, align 8, !dbg !53
  ret void, !dbg !53

then:                                             ; preds = %while.body
  %result7 = load i64, ptr %result, align 8, !dbg !52
  %new_case8 = load ptr, ptr %new_case, align 8, !dbg !52
  %v.i649 = ptrtoint ptr %new_case8 to i64, !dbg !52
  %call10 = call i64 @List.push(i64 %result7, i64 %v.i649), !dbg !52
  br label %merge, !dbg !52

else:                                             ; preds = %while.body
  %result11 = load i64, ptr %result, align 8, !dbg !52
  %set12 = load ptr, ptr %set, align 8, !dbg !52
  %v.i6413 = ptrtoint ptr %set12 to i64, !dbg !52
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !52
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 0, !dbg !52
  %cases16 = load i64, ptr %field15, align 8, !dbg !52
  %i17 = load i64, ptr %i, align 8, !dbg !52
  %idx = call i64 @List.__index(i64 %cases16, i64 %i17), !dbg !52
  %call18 = call i64 @List.push(i64 %result11, i64 %idx), !dbg !52
  br label %merge, !dbg !52

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call10, %then ], [ %call18, %else ], !dbg !52
  %i19 = load i64, ptr %i, align 8, !dbg !54
  %add = add i64 %i19, 1, !dbg !54
  store i64 %add, ptr %i, align 8, !dbg !54
  br label %while.cond, !dbg !54
}

declare i64 @List.new()

declare i64 @List.len(i64)

declare i64 @List.push(i64, i64)

declare i64 @List.__index(i64, i64)

define ptr @new_select_set() !dbg !55 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !56
  %call = call i64 @List.new(), !dbg !56
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !56
  store i64 %call, ptr %field, align 8, !dbg !56
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !56
  store i64 0, ptr %field1, align 8, !dbg !56
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !56
  store i64 0, ptr %field2, align 8, !dbg !56
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !56
  store i64 0, ptr %field3, align 8, !dbg !56
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !56
  store i64 0, ptr %field4, align 8, !dbg !56
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !56
  store i64 0, ptr %field5, align 8, !dbg !56
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !56
  store i64 0, ptr %field6, align 8, !dbg !56
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !56
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !56
  ret ptr %ret.ptr, !dbg !56
}

define void @select_set_add_case(ptr %0, ptr %1) !dbg !57 {
entry:
  %set = alloca ptr, align 8, !dbg !56
  store ptr %0, ptr %set, align 8, !dbg !56
  %c = alloca ptr, align 8, !dbg !56
  store ptr %1, ptr %c, align 8, !dbg !56
  %set1 = load ptr, ptr %set, align 8, !dbg !56
  %v.i64 = ptrtoint ptr %set1 to i64, !dbg !56
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !56
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !56
  %state = load i64, ptr %field, align 8, !dbg !56
  %match.res = alloca i64, align 8, !dbg !56
  store i64 0, ptr %match.res, align 8, !dbg !56
  %tag = and i64 %state, 255, !dbg !56
  %match.cmp = icmp eq i64 %tag, 0, !dbg !56
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !56

match.end:                                        ; preds = %match.arm8, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !56
  ret void, !dbg !56

match.arm:                                        ; preds = %entry
  %set2 = load ptr, ptr %set, align 8, !dbg !56
  %v.i643 = ptrtoint ptr %set2 to i64, !dbg !56
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !56
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !56
  %cases = load i64, ptr %field5, align 8, !dbg !56
  %c6 = load ptr, ptr %c, align 8, !dbg !56
  %v.i647 = ptrtoint ptr %c6 to i64, !dbg !56
  %call = call i64 @List.push(i64 %cases, i64 %v.i647), !dbg !56
  store i64 %call, ptr %match.res, align 8, !dbg !56
  br label %match.end, !dbg !56

match.next:                                       ; preds = %entry
  br label %match.arm8, !dbg !56

match.arm8:                                       ; preds = %match.next
  br label %match.end, !dbg !56
}

define void @select_set_add_new_case(ptr %0, i64 %1, i64 %2) !dbg !58 {
entry:
  %set = alloca ptr, align 8, !dbg !56
  store ptr %0, ptr %set, align 8, !dbg !56
  %kind = alloca i64, align 8, !dbg !56
  store i64 %1, ptr %kind, align 8, !dbg !56
  %channel_id = alloca i64, align 8, !dbg !56
  store i64 %2, ptr %channel_id, align 8, !dbg !56
  %set1 = load ptr, ptr %set, align 8, !dbg !56
  %v.i64 = ptrtoint ptr %set1 to i64, !dbg !56
  %kind2 = load i64, ptr %kind, align 8, !dbg !56
  %channel_id3 = load i64, ptr %channel_id, align 8, !dbg !56
  %a.ptr = inttoptr i64 %kind2 to ptr, !dbg !56
  %call = call ptr @new_select_case(ptr %a.ptr, i64 %channel_id3), !dbg !56
  %r.nat = ptrtoint ptr %call to i64, !dbg !56
  %a.ptr4 = inttoptr i64 %v.i64 to ptr, !dbg !56
  %a.ptr5 = inttoptr i64 %r.nat to ptr, !dbg !56
  call void @select_set_add_case(ptr %a.ptr4, ptr %a.ptr5), !dbg !56
  ret void, !dbg !56
}

define internal i1 @select_set_has_index(ptr %0, i64 %1) !dbg !59 {
entry:
  %set = alloca ptr, align 8, !dbg !56
  store ptr %0, ptr %set, align 8, !dbg !56
  %index = alloca i64, align 8, !dbg !56
  store i64 %1, ptr %index, align 8, !dbg !56
  %index1 = load i64, ptr %index, align 8, !dbg !56
  %lt = icmp slt i64 %index1, 0, !dbg !56
  %lt.i64 = zext i1 %lt to i64, !dbg !56
  %cond = trunc i64 %lt.i64 to i1, !dbg !56
  br i1 %cond, label %then, label %else, !dbg !56

then:                                             ; preds = %entry
  ret i1 false, !dbg !62

else:                                             ; preds = %entry
  br label %merge, !dbg !62

merge:                                            ; preds = %else
  %set2 = load ptr, ptr %set, align 8, !dbg !63
  %v.i64 = ptrtoint ptr %set2 to i64, !dbg !63
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !63
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !63
  %cases = load i64, ptr %field, align 8, !dbg !63
  %call = call i64 @List.len(i64 %cases), !dbg !63
  %len = alloca i64, align 8, !dbg !63
  store i64 %call, ptr %len, align 8, !dbg !63
    #dbg_declare(ptr %len, !61, !DIExpression(), !64)
  %index3 = load i64, ptr %index, align 8, !dbg !63
  %ge = icmp sge i64 %index3, %call, !dbg !63
  %ge.i64 = zext i1 %ge to i64, !dbg !63
  %cond4 = trunc i64 %ge.i64 to i1, !dbg !63
  br i1 %cond4, label %then5, label %else6, !dbg !63

then5:                                            ; preds = %merge
  ret i1 false, !dbg !65

else6:                                            ; preds = %merge
  br label %merge7, !dbg !65

merge7:                                           ; preds = %else6
  ret i1 true, !dbg !66
}

define i1 @select_set_case_set_timeout(ptr %0, i64 %1, i64 %2) !dbg !67 {
entry:
  %set = alloca ptr, align 8, !dbg !66
  store ptr %0, ptr %set, align 8, !dbg !66
  %index = alloca i64, align 8, !dbg !66
  store i64 %1, ptr %index, align 8, !dbg !66
  %ns = alloca i64, align 8, !dbg !66
  store i64 %2, ptr %ns, align 8, !dbg !66
  %set1 = load ptr, ptr %set, align 8, !dbg !66
  %v.i64 = ptrtoint ptr %set1 to i64, !dbg !66
  %index2 = load i64, ptr %index, align 8, !dbg !66
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !66
  %call = call i1 @select_set_has_index(ptr %a.ptr, i64 %index2), !dbg !66
  %p.nat = zext i1 %call to i64, !dbg !66
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !66
  %not = zext i1 %not.cmp to i64, !dbg !66
  %cond = trunc i64 %not to i1, !dbg !66
  br i1 %cond, label %then, label %else, !dbg !66

then:                                             ; preds = %entry
  ret i1 false, !dbg !70

else:                                             ; preds = %entry
  br label %merge, !dbg !70

merge:                                            ; preds = %else
  %set3 = load ptr, ptr %set, align 8, !dbg !71
  %v.i644 = ptrtoint ptr %set3 to i64, !dbg !71
  %s.ptr = inttoptr i64 %v.i644 to ptr, !dbg !71
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !71
  %cases = load i64, ptr %field, align 8, !dbg !71
  %index5 = load i64, ptr %index, align 8, !dbg !71
  %idx = call i64 @List.__index(i64 %cases, i64 %index5), !dbg !71
  %ns6 = load i64, ptr %ns, align 8, !dbg !71
  %a.ptr7 = inttoptr i64 %idx to ptr, !dbg !71
  %call8 = call ptr @select_case_set_timeout(ptr %a.ptr7, i64 %ns6), !dbg !71
  %r.nat = ptrtoint ptr %call8 to i64, !dbg !71
  %updated = alloca i64, align 8, !dbg !71
  store i64 %r.nat, ptr %updated, align 8, !dbg !71
    #dbg_declare(ptr %updated, !69, !DIExpression(), !72)
  %set9 = load ptr, ptr %set, align 8, !dbg !71
  %v.i6410 = ptrtoint ptr %set9 to i64, !dbg !71
  %index11 = load i64, ptr %index, align 8, !dbg !71
  %a.ptr12 = inttoptr i64 %v.i6410 to ptr, !dbg !71
  %a.ptr13 = inttoptr i64 %r.nat to ptr, !dbg !71
  call void @rebuild_case_at(ptr %a.ptr12, i64 %index11, ptr %a.ptr13), !dbg !71
  ret i1 true, !dbg !73
}

define i1 @select_set_case_set_value(ptr %0, i64 %1, i64 %2) !dbg !74 {
entry:
  %set = alloca ptr, align 8, !dbg !73
  store ptr %0, ptr %set, align 8, !dbg !73
  %index = alloca i64, align 8, !dbg !73
  store i64 %1, ptr %index, align 8, !dbg !73
  %val = alloca i64, align 8, !dbg !73
  store i64 %2, ptr %val, align 8, !dbg !73
  %set1 = load ptr, ptr %set, align 8, !dbg !73
  %v.i64 = ptrtoint ptr %set1 to i64, !dbg !73
  %index2 = load i64, ptr %index, align 8, !dbg !73
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !73
  %call = call i1 @select_set_has_index(ptr %a.ptr, i64 %index2), !dbg !73
  %p.nat = zext i1 %call to i64, !dbg !73
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !73
  %not = zext i1 %not.cmp to i64, !dbg !73
  %cond = trunc i64 %not to i1, !dbg !73
  br i1 %cond, label %then, label %else, !dbg !73

then:                                             ; preds = %entry
  ret i1 false, !dbg !77

else:                                             ; preds = %entry
  br label %merge, !dbg !77

merge:                                            ; preds = %else
  %set3 = load ptr, ptr %set, align 8, !dbg !78
  %v.i644 = ptrtoint ptr %set3 to i64, !dbg !78
  %s.ptr = inttoptr i64 %v.i644 to ptr, !dbg !78
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !78
  %cases = load i64, ptr %field, align 8, !dbg !78
  %index5 = load i64, ptr %index, align 8, !dbg !78
  %idx = call i64 @List.__index(i64 %cases, i64 %index5), !dbg !78
  %val6 = load i64, ptr %val, align 8, !dbg !78
  %a.ptr7 = inttoptr i64 %idx to ptr, !dbg !78
  %call8 = call ptr @select_case_set_value(ptr %a.ptr7, i64 %val6), !dbg !78
  %r.nat = ptrtoint ptr %call8 to i64, !dbg !78
  %updated = alloca i64, align 8, !dbg !78
  store i64 %r.nat, ptr %updated, align 8, !dbg !78
    #dbg_declare(ptr %updated, !76, !DIExpression(), !79)
  %set9 = load ptr, ptr %set, align 8, !dbg !78
  %v.i6410 = ptrtoint ptr %set9 to i64, !dbg !78
  %index11 = load i64, ptr %index, align 8, !dbg !78
  %a.ptr12 = inttoptr i64 %v.i6410 to ptr, !dbg !78
  %a.ptr13 = inttoptr i64 %r.nat to ptr, !dbg !78
  call void @rebuild_case_at(ptr %a.ptr12, i64 %index11, ptr %a.ptr13), !dbg !78
  ret i1 true, !dbg !80
}

define i1 @select_set_case_mark_ready(ptr %0, i64 %1) !dbg !81 {
entry:
  %set = alloca ptr, align 8, !dbg !80
  store ptr %0, ptr %set, align 8, !dbg !80
  %index = alloca i64, align 8, !dbg !80
  store i64 %1, ptr %index, align 8, !dbg !80
  %set1 = load ptr, ptr %set, align 8, !dbg !80
  %v.i64 = ptrtoint ptr %set1 to i64, !dbg !80
  %index2 = load i64, ptr %index, align 8, !dbg !80
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !80
  %call = call i1 @select_set_has_index(ptr %a.ptr, i64 %index2), !dbg !80
  %p.nat = zext i1 %call to i64, !dbg !80
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !80
  %not = zext i1 %not.cmp to i64, !dbg !80
  %cond = trunc i64 %not to i1, !dbg !80
  br i1 %cond, label %then, label %else, !dbg !80

then:                                             ; preds = %entry
  ret i1 false, !dbg !84

else:                                             ; preds = %entry
  br label %merge, !dbg !84

merge:                                            ; preds = %else
  %set3 = load ptr, ptr %set, align 8, !dbg !85
  %v.i644 = ptrtoint ptr %set3 to i64, !dbg !85
  %s.ptr = inttoptr i64 %v.i644 to ptr, !dbg !85
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !85
  %cases = load i64, ptr %field, align 8, !dbg !85
  %index5 = load i64, ptr %index, align 8, !dbg !85
  %idx = call i64 @List.__index(i64 %cases, i64 %index5), !dbg !85
  %a.ptr6 = inttoptr i64 %idx to ptr, !dbg !85
  %call7 = call ptr @select_case_mark_ready(ptr %a.ptr6), !dbg !85
  %r.nat = ptrtoint ptr %call7 to i64, !dbg !85
  %updated = alloca i64, align 8, !dbg !85
  store i64 %r.nat, ptr %updated, align 8, !dbg !85
    #dbg_declare(ptr %updated, !83, !DIExpression(), !86)
  %set8 = load ptr, ptr %set, align 8, !dbg !85
  %v.i649 = ptrtoint ptr %set8 to i64, !dbg !85
  %index10 = load i64, ptr %index, align 8, !dbg !85
  %a.ptr11 = inttoptr i64 %v.i649 to ptr, !dbg !85
  %a.ptr12 = inttoptr i64 %r.nat to ptr, !dbg !85
  call void @rebuild_case_at(ptr %a.ptr11, i64 %index10, ptr %a.ptr12), !dbg !85
  ret i1 true, !dbg !87
}

define ptr @select_set_case_summary_at(ptr %0, i64 %1) !dbg !88 {
entry:
  %set = alloca ptr, align 8, !dbg !87
  store ptr %0, ptr %set, align 8, !dbg !87
  %index = alloca i64, align 8, !dbg !87
  store i64 %1, ptr %index, align 8, !dbg !87
  %set1 = load ptr, ptr %set, align 8, !dbg !87
  %v.i64 = ptrtoint ptr %set1 to i64, !dbg !87
  %index2 = load i64, ptr %index, align 8, !dbg !87
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !87
  %call = call i1 @select_set_has_index(ptr %a.ptr, i64 %index2), !dbg !87
  %p.nat = zext i1 %call to i64, !dbg !87
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !87
  %not = zext i1 %not.cmp to i64, !dbg !87
  %cond = trunc i64 %not to i1, !dbg !87
  br i1 %cond, label %then, label %else, !dbg !87

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !89

else:                                             ; preds = %entry
  br label %merge, !dbg !89

merge:                                            ; preds = %else
  %set3 = load ptr, ptr %set, align 8, !dbg !90
  %v.i644 = ptrtoint ptr %set3 to i64, !dbg !90
  %s.ptr = inttoptr i64 %v.i644 to ptr, !dbg !90
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !90
  %cases = load i64, ptr %field, align 8, !dbg !90
  %index5 = load i64, ptr %index, align 8, !dbg !90
  %idx = call i64 @List.__index(i64 %cases, i64 %index5), !dbg !90
  %a.ptr6 = inttoptr i64 %idx to ptr, !dbg !90
  %call7 = call ptr @select_case_summary(ptr %a.ptr6), !dbg !90
  %r.nat = ptrtoint ptr %call7 to i64, !dbg !90
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !90
  ret ptr %ret.ptr, !dbg !90
}

define ptr @select_case_summary(ptr %0) !dbg !91 {
entry:
  %c = alloca ptr, align 8, !dbg !95
  store ptr %0, ptr %c, align 8, !dbg !95
  %c1 = load ptr, ptr %c, align 8, !dbg !99
  %v.i64 = ptrtoint ptr %c1 to i64, !dbg !99
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !99
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !99
  %kind = load i64, ptr %field, align 8, !dbg !99
  %a.ptr = inttoptr i64 %kind to ptr, !dbg !99
  %call = call ptr @select_case_kind_name(ptr %a.ptr), !dbg !99
  %r.nat = ptrtoint ptr %call to i64, !dbg !99
  %kname = alloca i64, align 8, !dbg !99
  store i64 %r.nat, ptr %kname, align 8, !dbg !99
    #dbg_declare(ptr %kname, !93, !DIExpression(), !100)
  %c2 = load ptr, ptr %c, align 8, !dbg !101
  %v.i643 = ptrtoint ptr %c2 to i64, !dbg !101
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !101
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !101
  %state = load i64, ptr %field5, align 8, !dbg !101
  %a.ptr6 = inttoptr i64 %state to ptr, !dbg !101
  %call7 = call ptr @select_case_state_name(ptr %a.ptr6), !dbg !101
  %r.nat8 = ptrtoint ptr %call7 to i64, !dbg !101
  %sname = alloca i64, align 8, !dbg !101
  store i64 %r.nat8, ptr %sname, align 8, !dbg !101
    #dbg_declare(ptr %sname, !94, !DIExpression(), !102)
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), i64 %r.nat), !dbg !103
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !103
  %concat9 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !103
  %concat.i6410 = ptrtoint ptr %concat9 to i64, !dbg !103
  %c11 = load ptr, ptr %c, align 8, !dbg !103
  %field12 = call i64 @SelectCase.__field_get_channel_id(ptr %c11), !dbg !103
  %istr = call ptr @__vela_i64_to_string(i64 %field12), !dbg !103
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !103
  %concat13 = call ptr @__vela_string_concat(i64 %concat.i6410, i64 %istr.i64), !dbg !103
  %concat.i6414 = ptrtoint ptr %concat13 to i64, !dbg !103
  %concat15 = call ptr @__vela_string_concat(i64 %concat.i6414, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !103
  %concat.i6416 = ptrtoint ptr %concat15 to i64, !dbg !103
  %concat17 = call ptr @__vela_string_concat(i64 %concat.i6416, i64 %r.nat8), !dbg !103
  %concat.i6418 = ptrtoint ptr %concat17 to i64, !dbg !103
  %concat19 = call ptr @__vela_string_concat(i64 %concat.i6418, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !103
  %concat.i6420 = ptrtoint ptr %concat19 to i64, !dbg !103
  %c21 = load ptr, ptr %c, align 8, !dbg !103
  %field22 = call i64 @SelectCase.__field_get_priority(ptr %c21), !dbg !103
  %istr23 = call ptr @__vela_i64_to_string(i64 %field22), !dbg !103
  %istr.i6424 = ptrtoint ptr %istr23 to i64, !dbg !103
  %concat25 = call ptr @__vela_string_concat(i64 %concat.i6420, i64 %istr.i6424), !dbg !103
  %concat.i6426 = ptrtoint ptr %concat25 to i64, !dbg !103
  %concat27 = call ptr @__vela_string_concat(i64 %concat.i6426, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !103
  %concat.i6428 = ptrtoint ptr %concat27 to i64, !dbg !103
  %ret.ptr = inttoptr i64 %concat.i6428 to ptr, !dbg !103
  ret ptr %ret.ptr, !dbg !103
}

define i1 @select_set_begin_poll(ptr %0) !dbg !104 {
entry:
  %set = alloca ptr, align 8, !dbg !90
  store ptr %0, ptr %set, align 8, !dbg !90
  %set1 = load ptr, ptr %set, align 8, !dbg !90
  %v.i64 = ptrtoint ptr %set1 to i64, !dbg !90
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !90
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !90
  %state = load i64, ptr %field, align 8, !dbg !90
  %match.res = alloca i64, align 8, !dbg !90
  store i64 0, ptr %match.res, align 8, !dbg !90
  %tag = and i64 %state, 255, !dbg !90
  %match.cmp = icmp eq i64 %tag, 0, !dbg !90
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !90

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !105
  %r.i1 = trunc i64 %match.val to i1, !dbg !105
  ret i1 %r.i1, !dbg !105

match.arm:                                        ; preds = %entry
  %set2 = load ptr, ptr %set, align 8, !dbg !106
  %v.i643 = ptrtoint ptr %set2 to i64, !dbg !106
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !106
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !106
  store i64 1, ptr %field5, align 8, !dbg !106
  ret i1 true, !dbg !107

match.next:                                       ; preds = %entry
  br label %match.arm6, !dbg !107

match.arm6:                                       ; preds = %match.next
  ret i1 false, !dbg !105
}

define void @select_set_check_timeout(ptr %0, i64 %1) !dbg !108 {
entry:
  %set = alloca ptr, align 8, !dbg !105
  store ptr %0, ptr %set, align 8, !dbg !105
  %current_ns = alloca i64, align 8, !dbg !105
  store i64 %1, ptr %current_ns, align 8, !dbg !105
  %i = alloca i64, align 8, !dbg !114
  store i64 0, ptr %i, align 8, !dbg !114
    #dbg_declare(ptr %i, !110, !DIExpression(), !115)
  %set1 = load ptr, ptr %set, align 8, !dbg !116
  %v.i64 = ptrtoint ptr %set1 to i64, !dbg !116
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !116
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !116
  %cases = load i64, ptr %field, align 8, !dbg !116
  %call = call i64 @List.len(i64 %cases), !dbg !116
  %len = alloca i64, align 8, !dbg !116
  store i64 %call, ptr %len, align 8, !dbg !116
    #dbg_declare(ptr %len, !111, !DIExpression(), !117)
  br label %while.cond, !dbg !118

while.cond:                                       ; preds = %match.end, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !118
  %lt = icmp slt i64 %i2, %call, !dbg !118
  %lt.i64 = zext i1 %lt to i64, !dbg !118
  %cond = trunc i64 %lt.i64 to i1, !dbg !118
  br i1 %cond, label %while.body, label %while.end, !dbg !118

while.body:                                       ; preds = %while.cond
  %set3 = load ptr, ptr %set, align 8, !dbg !119
  %v.i644 = ptrtoint ptr %set3 to i64, !dbg !119
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !119
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !119
  %cases7 = load i64, ptr %field6, align 8, !dbg !119
  %i8 = load i64, ptr %i, align 8, !dbg !119
  %idx = call i64 @List.__index(i64 %cases7, i64 %i8), !dbg !119
  %c = alloca i64, align 8, !dbg !119
  store i64 %idx, ptr %c, align 8, !dbg !119
    #dbg_declare(ptr %c, !112, !DIExpression(), !120)
  %s.ptr9 = inttoptr i64 %idx to ptr, !dbg !119
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !119
  %kind = load i64, ptr %field10, align 8, !dbg !119
  %match.res = alloca i64, align 8, !dbg !119
  store i64 0, ptr %match.res, align 8, !dbg !119
  %tag = and i64 %kind, 255, !dbg !119
  %match.cmp = icmp eq i64 %tag, 2, !dbg !119
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !119

while.end:                                        ; preds = %while.cond
  ret void, !dbg !121

match.end:                                        ; preds = %match.arm30, %match.end15
  %match.val31 = load i64, ptr %match.res, align 8, !dbg !122
  %i32 = load i64, ptr %i, align 8, !dbg !121
  %add = add i64 %i32, 1, !dbg !121
  store i64 %add, ptr %i, align 8, !dbg !121
  br label %while.cond, !dbg !121

match.arm:                                        ; preds = %while.body
  %s.ptr11 = inttoptr i64 %idx to ptr, !dbg !119
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !119
  %state = load i64, ptr %field12, align 8, !dbg !119
  %match.res13 = alloca i64, align 8, !dbg !119
  store i64 0, ptr %match.res13, align 8, !dbg !119
  %tag14 = and i64 %state, 255, !dbg !119
  %match.cmp17 = icmp eq i64 %tag14, 0, !dbg !119
  br i1 %match.cmp17, label %match.arm16, label %match.next18, !dbg !119

match.next:                                       ; preds = %while.body
  br label %match.arm30, !dbg !122

match.end15:                                      ; preds = %match.arm29, %merge
  %match.val = load i64, ptr %match.res13, align 8, !dbg !122
  store i64 %match.val, ptr %match.res, align 8, !dbg !122
  br label %match.end, !dbg !122

match.arm16:                                      ; preds = %match.arm
  %current_ns19 = load i64, ptr %current_ns, align 8, !dbg !119
  %s.ptr20 = inttoptr i64 %idx to ptr, !dbg !119
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 4, !dbg !119
  %timeout_ns = load i64, ptr %field21, align 8, !dbg !119
  %ge = icmp sge i64 %current_ns19, %timeout_ns, !dbg !119
  %ge.i64 = zext i1 %ge to i64, !dbg !119
  %cond22 = trunc i64 %ge.i64 to i1, !dbg !119
  br i1 %cond22, label %then, label %else, !dbg !119

match.next18:                                     ; preds = %match.arm
  br label %match.arm29, !dbg !122

then:                                             ; preds = %match.arm16
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !122
  %call23 = call ptr @select_case_mark_ready(ptr %a.ptr), !dbg !122
  %r.nat = ptrtoint ptr %call23 to i64, !dbg !122
  %updated = alloca i64, align 8, !dbg !122
  store i64 %r.nat, ptr %updated, align 8, !dbg !122
    #dbg_declare(ptr %updated, !113, !DIExpression(), !123)
  %set24 = load ptr, ptr %set, align 8, !dbg !122
  %v.i6425 = ptrtoint ptr %set24 to i64, !dbg !122
  %i26 = load i64, ptr %i, align 8, !dbg !122
  %a.ptr27 = inttoptr i64 %v.i6425 to ptr, !dbg !122
  %a.ptr28 = inttoptr i64 %r.nat to ptr, !dbg !122
  call void @rebuild_case_at(ptr %a.ptr27, i64 %i26, ptr %a.ptr28), !dbg !122
  br label %merge, !dbg !122

else:                                             ; preds = %match.arm16
  br label %merge, !dbg !122

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !122
  store i64 %ifval, ptr %match.res13, align 8, !dbg !122
  br label %match.end15, !dbg !122

match.arm29:                                      ; preds = %match.next18
  br label %match.end15, !dbg !122

match.arm30:                                      ; preds = %match.next
  br label %match.end, !dbg !122
}

define i64 @select_set_ready_count(ptr %0) !dbg !124 {
entry:
  %set = alloca ptr, align 8, !dbg !121
  store ptr %0, ptr %set, align 8, !dbg !121
  %count = alloca i64, align 8, !dbg !129
  store i64 0, ptr %count, align 8, !dbg !129
    #dbg_declare(ptr %count, !126, !DIExpression(), !130)
  %i = alloca i64, align 8, !dbg !131
  store i64 0, ptr %i, align 8, !dbg !131
    #dbg_declare(ptr %i, !127, !DIExpression(), !132)
  %set1 = load ptr, ptr %set, align 8, !dbg !133
  %v.i64 = ptrtoint ptr %set1 to i64, !dbg !133
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !133
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !133
  %cases = load i64, ptr %field, align 8, !dbg !133
  %call = call i64 @List.len(i64 %cases), !dbg !133
  %len = alloca i64, align 8, !dbg !133
  store i64 %call, ptr %len, align 8, !dbg !133
    #dbg_declare(ptr %len, !128, !DIExpression(), !134)
  br label %while.cond, !dbg !135

while.cond:                                       ; preds = %match.end, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !135
  %lt = icmp slt i64 %i2, %call, !dbg !135
  %lt.i64 = zext i1 %lt to i64, !dbg !135
  %cond = trunc i64 %lt.i64 to i1, !dbg !135
  br i1 %cond, label %while.body, label %while.end, !dbg !135

while.body:                                       ; preds = %while.cond
  %set3 = load ptr, ptr %set, align 8, !dbg !135
  %v.i644 = ptrtoint ptr %set3 to i64, !dbg !135
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !135
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !135
  %cases7 = load i64, ptr %field6, align 8, !dbg !135
  %i8 = load i64, ptr %i, align 8, !dbg !135
  %idx = call i64 @List.__index(i64 %cases7, i64 %i8), !dbg !135
  %s.ptr9 = inttoptr i64 %idx to ptr, !dbg !135
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !135
  %state = load i64, ptr %field10, align 8, !dbg !135
  %match.res = alloca i64, align 8, !dbg !135
  store i64 0, ptr %match.res, align 8, !dbg !135
  %tag = and i64 %state, 255, !dbg !135
  %match.cmp = icmp eq i64 %tag, 1, !dbg !135
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !135

while.end:                                        ; preds = %while.cond
  %count15 = load i64, ptr %count, align 8, !dbg !136
  ret i64 %count15, !dbg !136

match.end:                                        ; preds = %match.arm12, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !137
  %i13 = load i64, ptr %i, align 8, !dbg !138
  %add14 = add i64 %i13, 1, !dbg !138
  store i64 %add14, ptr %i, align 8, !dbg !138
  br label %while.cond, !dbg !138

match.arm:                                        ; preds = %while.body
  %count11 = load i64, ptr %count, align 8, !dbg !137
  %add = add i64 %count11, 1, !dbg !137
  store i64 %add, ptr %count, align 8, !dbg !137
  store i64 %add, ptr %match.res, align 8, !dbg !137
  br label %match.end, !dbg !137

match.next:                                       ; preds = %while.body
  br label %match.arm12, !dbg !137

match.arm12:                                      ; preds = %match.next
  br label %match.end, !dbg !137
}

define internal void @activate_default_if_needed(ptr %0) !dbg !139 {
entry:
  %set = alloca ptr, align 8, !dbg !136
  store ptr %0, ptr %set, align 8, !dbg !136
  %set1 = load ptr, ptr %set, align 8, !dbg !136
  %v.i64 = ptrtoint ptr %set1 to i64, !dbg !136
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !136
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !136
  %poll_count = load i64, ptr %field, align 8, !dbg !136
  %eq = icmp eq i64 %poll_count, 0, !dbg !136
  %eq.i64 = zext i1 %eq to i64, !dbg !136
  %cond = trunc i64 %eq.i64 to i1, !dbg !136
  br i1 %cond, label %then, label %else, !dbg !136

then:                                             ; preds = %entry
  ret void, !dbg !148

else:                                             ; preds = %entry
  br label %merge, !dbg !148

merge:                                            ; preds = %else
  %has_non_default_ready = alloca i64, align 8, !dbg !149
  store i64 0, ptr %has_non_default_ready, align 8, !dbg !149
    #dbg_declare(ptr %has_non_default_ready, !141, !DIExpression(), !150)
  %i = alloca i64, align 8, !dbg !151
  store i64 0, ptr %i, align 8, !dbg !151
    #dbg_declare(ptr %i, !142, !DIExpression(), !152)
  %set2 = load ptr, ptr %set, align 8, !dbg !153
  %v.i643 = ptrtoint ptr %set2 to i64, !dbg !153
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !153
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !153
  %cases = load i64, ptr %field5, align 8, !dbg !153
  %call = call i64 @List.len(i64 %cases), !dbg !153
  %len = alloca i64, align 8, !dbg !153
  store i64 %call, ptr %len, align 8, !dbg !153
    #dbg_declare(ptr %len, !143, !DIExpression(), !154)
  br label %while.cond, !dbg !155

while.cond:                                       ; preds = %match.end, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !155
  %lt = icmp slt i64 %i6, %call, !dbg !155
  %lt.i64 = zext i1 %lt to i64, !dbg !155
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !155
  br i1 %cond7, label %while.body, label %while.end, !dbg !155

while.body:                                       ; preds = %while.cond
  %set8 = load ptr, ptr %set, align 8, !dbg !156
  %v.i649 = ptrtoint ptr %set8 to i64, !dbg !156
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !156
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !156
  %cases12 = load i64, ptr %field11, align 8, !dbg !156
  %i13 = load i64, ptr %i, align 8, !dbg !156
  %idx = call i64 @List.__index(i64 %cases12, i64 %i13), !dbg !156
  %c = alloca i64, align 8, !dbg !156
  store i64 %idx, ptr %c, align 8, !dbg !156
    #dbg_declare(ptr %c, !144, !DIExpression(), !157)
  %s.ptr14 = inttoptr i64 %idx to ptr, !dbg !156
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 2, !dbg !156
  %state = load i64, ptr %field15, align 8, !dbg !156
  %match.res = alloca i64, align 8, !dbg !156
  store i64 0, ptr %match.res, align 8, !dbg !156
  %tag = and i64 %state, 255, !dbg !156
  %match.cmp = icmp eq i64 %tag, 1, !dbg !156
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !156

while.end:                                        ; preds = %while.cond
  %has_non_default_ready28 = load i64, ptr %has_non_default_ready, align 8, !dbg !158
  %cond29 = trunc i64 %has_non_default_ready28 to i1, !dbg !158
  br i1 %cond29, label %then30, label %else31, !dbg !158

match.end:                                        ; preds = %match.arm25, %match.end20
  %match.val26 = load i64, ptr %match.res, align 8, !dbg !159
  %i27 = load i64, ptr %i, align 8, !dbg !158
  %add = add i64 %i27, 1, !dbg !158
  store i64 %add, ptr %i, align 8, !dbg !158
  br label %while.cond, !dbg !158

match.arm:                                        ; preds = %while.body
  %s.ptr16 = inttoptr i64 %idx to ptr, !dbg !156
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 0, !dbg !156
  %kind = load i64, ptr %field17, align 8, !dbg !156
  %match.res18 = alloca i64, align 8, !dbg !156
  store i64 0, ptr %match.res18, align 8, !dbg !156
  %tag19 = and i64 %kind, 255, !dbg !156
  %match.cmp22 = icmp eq i64 %tag19, 3, !dbg !156
  br i1 %match.cmp22, label %match.arm21, label %match.next23, !dbg !156

match.next:                                       ; preds = %while.body
  br label %match.arm25, !dbg !159

match.end20:                                      ; preds = %match.arm24, %match.arm21
  %match.val = load i64, ptr %match.res18, align 8, !dbg !159
  store i64 %match.val, ptr %match.res, align 8, !dbg !159
  br label %match.end, !dbg !159

match.arm21:                                      ; preds = %match.arm
  br label %match.end20, !dbg !156

match.next23:                                     ; preds = %match.arm
  br label %match.arm24, !dbg !156

match.arm24:                                      ; preds = %match.next23
  store i64 1, ptr %has_non_default_ready, align 8, !dbg !159
  store i64 1, ptr %match.res18, align 8, !dbg !159
  br label %match.end20, !dbg !159

match.arm25:                                      ; preds = %match.next
  br label %match.end, !dbg !159

then30:                                           ; preds = %while.end
  ret void, !dbg !160

else31:                                           ; preds = %while.end
  br label %merge32, !dbg !160

merge32:                                          ; preds = %else31
  %j = alloca i64, align 8, !dbg !161
  store i64 0, ptr %j, align 8, !dbg !161
    #dbg_declare(ptr %j, !145, !DIExpression(), !162)
  br label %while.cond33, !dbg !163

while.cond33:                                     ; preds = %match.end53, %merge32
  %j36 = load i64, ptr %j, align 8, !dbg !163
  %lt37 = icmp slt i64 %j36, %call, !dbg !163
  %lt.i6438 = zext i1 %lt37 to i64, !dbg !163
  %cond39 = trunc i64 %lt.i6438 to i1, !dbg !163
  br i1 %cond39, label %while.body34, label %while.end35, !dbg !163

while.body34:                                     ; preds = %while.cond33
  %set40 = load ptr, ptr %set, align 8, !dbg !164
  %v.i6441 = ptrtoint ptr %set40 to i64, !dbg !164
  %s.ptr42 = inttoptr i64 %v.i6441 to ptr, !dbg !164
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 0, !dbg !164
  %cases44 = load i64, ptr %field43, align 8, !dbg !164
  %j45 = load i64, ptr %j, align 8, !dbg !164
  %idx46 = call i64 @List.__index(i64 %cases44, i64 %j45), !dbg !164
  %c47 = alloca i64, align 8, !dbg !164
  store i64 %idx46, ptr %c47, align 8, !dbg !164
    #dbg_declare(ptr %c47, !146, !DIExpression(), !165)
  %s.ptr48 = inttoptr i64 %idx46 to ptr, !dbg !164
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 0, !dbg !164
  %kind50 = load i64, ptr %field49, align 8, !dbg !164
  %match.res51 = alloca i64, align 8, !dbg !164
  store i64 0, ptr %match.res51, align 8, !dbg !164
  %tag52 = and i64 %kind50, 255, !dbg !164
  %match.cmp55 = icmp eq i64 %tag52, 3, !dbg !164
  br i1 %match.cmp55, label %match.arm54, label %match.next56, !dbg !164

while.end35:                                      ; preds = %while.cond33
  ret void, !dbg !166

match.end53:                                      ; preds = %match.arm74, %match.end62
  %match.val75 = load i64, ptr %match.res51, align 8, !dbg !167
  %j76 = load i64, ptr %j, align 8, !dbg !166
  %add77 = add i64 %j76, 1, !dbg !166
  store i64 %add77, ptr %j, align 8, !dbg !166
  br label %while.cond33, !dbg !166

match.arm54:                                      ; preds = %while.body34
  %s.ptr57 = inttoptr i64 %idx46 to ptr, !dbg !164
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 2, !dbg !164
  %state59 = load i64, ptr %field58, align 8, !dbg !164
  %match.res60 = alloca i64, align 8, !dbg !164
  store i64 0, ptr %match.res60, align 8, !dbg !164
  %tag61 = and i64 %state59, 255, !dbg !164
  %match.cmp64 = icmp eq i64 %tag61, 0, !dbg !164
  br i1 %match.cmp64, label %match.arm63, label %match.next65, !dbg !164

match.next56:                                     ; preds = %while.body34
  br label %match.arm74, !dbg !167

match.end62:                                      ; preds = %match.arm72
  %match.val73 = load i64, ptr %match.res60, align 8, !dbg !167
  store i64 %match.val73, ptr %match.res51, align 8, !dbg !167
  br label %match.end53, !dbg !167

match.arm63:                                      ; preds = %match.arm54
  %a.ptr = inttoptr i64 %idx46 to ptr, !dbg !168
  %call66 = call ptr @select_case_mark_ready(ptr %a.ptr), !dbg !168
  %r.nat = ptrtoint ptr %call66 to i64, !dbg !168
  %updated = alloca i64, align 8, !dbg !168
  store i64 %r.nat, ptr %updated, align 8, !dbg !168
    #dbg_declare(ptr %updated, !147, !DIExpression(), !169)
  %set67 = load ptr, ptr %set, align 8, !dbg !168
  %v.i6468 = ptrtoint ptr %set67 to i64, !dbg !168
  %j69 = load i64, ptr %j, align 8, !dbg !168
  %a.ptr70 = inttoptr i64 %v.i6468 to ptr, !dbg !168
  %a.ptr71 = inttoptr i64 %r.nat to ptr, !dbg !168
  call void @rebuild_case_at(ptr %a.ptr70, i64 %j69, ptr %a.ptr71), !dbg !168
  ret void, !dbg !167

match.next65:                                     ; preds = %match.arm54
  br label %match.arm72, !dbg !167

match.arm72:                                      ; preds = %match.next65
  br label %match.end62, !dbg !167

match.arm74:                                      ; preds = %match.next56
  br label %match.end53, !dbg !167
}

define i1 @select_set_resolve(ptr %0, i64 %1) !dbg !170 {
entry:
  %set = alloca ptr, align 8, !dbg !166
  store ptr %0, ptr %set, align 8, !dbg !166
  %index = alloca i64, align 8, !dbg !166
  store i64 %1, ptr %index, align 8, !dbg !166
  %set1 = load ptr, ptr %set, align 8, !dbg !166
  %v.i64 = ptrtoint ptr %set1 to i64, !dbg !166
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !166
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !166
  %state = load i64, ptr %field, align 8, !dbg !166
  %match.res = alloca i64, align 8, !dbg !166
  store i64 0, ptr %match.res, align 8, !dbg !166
  %tag = and i64 %state, 255, !dbg !166
  %match.cmp = icmp eq i64 %tag, 1, !dbg !166
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !166

match.end:                                        ; preds = %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !178
  %set3 = load ptr, ptr %set, align 8, !dbg !179
  %v.i644 = ptrtoint ptr %set3 to i64, !dbg !179
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !179
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !179
  %cases = load i64, ptr %field6, align 8, !dbg !179
  %call = call i64 @List.len(i64 %cases), !dbg !179
  %len = alloca i64, align 8, !dbg !179
  store i64 %call, ptr %len, align 8, !dbg !179
    #dbg_declare(ptr %len, !172, !DIExpression(), !180)
  %index7 = load i64, ptr %index, align 8, !dbg !179
  %lt = icmp slt i64 %index7, 0, !dbg !179
  %lt.i64 = zext i1 %lt to i64, !dbg !179
  %cond = trunc i64 %lt.i64 to i1, !dbg !179
  br i1 %cond, label %then, label %else, !dbg !179

match.arm:                                        ; preds = %entry
  br label %match.end, !dbg !166

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !166

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !178

then:                                             ; preds = %match.end
  ret i1 false, !dbg !181

else:                                             ; preds = %match.end
  br label %merge, !dbg !181

merge:                                            ; preds = %else
  %index8 = load i64, ptr %index, align 8, !dbg !181
  %ge = icmp sge i64 %index8, %call, !dbg !181
  %ge.i64 = zext i1 %ge to i64, !dbg !181
  %cond9 = trunc i64 %ge.i64 to i1, !dbg !181
  br i1 %cond9, label %then10, label %else11, !dbg !181

then10:                                           ; preds = %merge
  ret i1 false, !dbg !182

else11:                                           ; preds = %merge
  br label %merge12, !dbg !182

merge12:                                          ; preds = %else11
  %set13 = load ptr, ptr %set, align 8, !dbg !183
  %v.i6414 = ptrtoint ptr %set13 to i64, !dbg !183
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !183
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 0, !dbg !183
  %cases17 = load i64, ptr %field16, align 8, !dbg !183
  %index18 = load i64, ptr %index, align 8, !dbg !183
  %idx = call i64 @List.__index(i64 %cases17, i64 %index18), !dbg !183
  %target = alloca i64, align 8, !dbg !183
  store i64 %idx, ptr %target, align 8, !dbg !183
    #dbg_declare(ptr %target, !173, !DIExpression(), !184)
  %s.ptr19 = inttoptr i64 %idx to ptr, !dbg !183
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 2, !dbg !183
  %state21 = load i64, ptr %field20, align 8, !dbg !183
  %match.res22 = alloca i64, align 8, !dbg !183
  store i64 0, ptr %match.res22, align 8, !dbg !183
  %tag23 = and i64 %state21, 255, !dbg !183
  %match.cmp26 = icmp eq i64 %tag23, 1, !dbg !183
  br i1 %match.cmp26, label %match.arm25, label %match.next27, !dbg !183

match.end24:                                      ; preds = %match.arm25
  %match.val29 = load i64, ptr %match.res22, align 8, !dbg !185
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !186
  %call30 = call ptr @select_case_mark_completed(ptr %a.ptr), !dbg !186
  %r.nat = ptrtoint ptr %call30 to i64, !dbg !186
  %winner = alloca i64, align 8, !dbg !186
  store i64 %r.nat, ptr %winner, align 8, !dbg !186
    #dbg_declare(ptr %winner, !174, !DIExpression(), !187)
  %set31 = load ptr, ptr %set, align 8, !dbg !186
  %v.i6432 = ptrtoint ptr %set31 to i64, !dbg !186
  %index33 = load i64, ptr %index, align 8, !dbg !186
  %a.ptr34 = inttoptr i64 %v.i6432 to ptr, !dbg !186
  %a.ptr35 = inttoptr i64 %r.nat to ptr, !dbg !186
  call void @rebuild_case_at(ptr %a.ptr34, i64 %index33, ptr %a.ptr35), !dbg !186
  %i = alloca i64, align 8, !dbg !188
  store i64 0, ptr %i, align 8, !dbg !188
    #dbg_declare(ptr %i, !175, !DIExpression(), !189)
  br label %while.cond, !dbg !190

match.arm25:                                      ; preds = %merge12
  br label %match.end24, !dbg !183

match.next27:                                     ; preds = %merge12
  br label %match.arm28, !dbg !183

match.arm28:                                      ; preds = %match.next27
  ret i1 false, !dbg !185

while.cond:                                       ; preds = %merge45, %match.end24
  %i36 = load i64, ptr %i, align 8, !dbg !190
  %lt37 = icmp slt i64 %i36, %call, !dbg !190
  %lt.i6438 = zext i1 %lt37 to i64, !dbg !190
  %cond39 = trunc i64 %lt.i6438 to i1, !dbg !190
  br i1 %cond39, label %while.body, label %while.end, !dbg !190

while.body:                                       ; preds = %while.cond
  %i40 = load i64, ptr %i, align 8, !dbg !190
  %index41 = load i64, ptr %index, align 8, !dbg !190
  %ne = icmp ne i64 %i40, %index41, !dbg !190
  %ne.i64 = zext i1 %ne to i64, !dbg !190
  %cond42 = trunc i64 %ne.i64 to i1, !dbg !190
  br i1 %cond42, label %then43, label %else44, !dbg !190

while.end:                                        ; preds = %while.cond
  %set69 = load ptr, ptr %set, align 8, !dbg !191
  %v.i6470 = ptrtoint ptr %set69 to i64, !dbg !191
  %s.ptr71 = inttoptr i64 %v.i6470 to ptr, !dbg !191
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 1, !dbg !191
  store i64 2, ptr %field72, align 8, !dbg !191
  %index73 = load i64, ptr %index, align 8, !dbg !192
  %set74 = load ptr, ptr %set, align 8, !dbg !192
  %v.i6475 = ptrtoint ptr %set74 to i64, !dbg !192
  %s.ptr76 = inttoptr i64 %v.i6475 to ptr, !dbg !192
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 2, !dbg !192
  store i64 %index73, ptr %field77, align 8, !dbg !192
  %set78 = load ptr, ptr %set, align 8, !dbg !193
  %v.i6479 = ptrtoint ptr %set78 to i64, !dbg !193
  %s.ptr80 = inttoptr i64 %v.i6479 to ptr, !dbg !193
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr80, i32 0, i32 3, !dbg !193
  store i64 1, ptr %field81, align 8, !dbg !193
  ret i1 true, !dbg !194

then43:                                           ; preds = %while.body
  %set46 = load ptr, ptr %set, align 8, !dbg !195
  %v.i6447 = ptrtoint ptr %set46 to i64, !dbg !195
  %s.ptr48 = inttoptr i64 %v.i6447 to ptr, !dbg !195
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 0, !dbg !195
  %cases50 = load i64, ptr %field49, align 8, !dbg !195
  %i51 = load i64, ptr %i, align 8, !dbg !195
  %idx52 = call i64 @List.__index(i64 %cases50, i64 %i51), !dbg !195
  %c = alloca i64, align 8, !dbg !195
  store i64 %idx52, ptr %c, align 8, !dbg !195
    #dbg_declare(ptr %c, !176, !DIExpression(), !196)
  %a.ptr53 = inttoptr i64 %idx52 to ptr, !dbg !195
  %call54 = call i1 @select_case_is_terminal(ptr %a.ptr53), !dbg !195
  %p.nat = zext i1 %call54 to i64, !dbg !195
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !195
  %not = zext i1 %not.cmp to i64, !dbg !195
  %cond55 = trunc i64 %not to i1, !dbg !195
  br i1 %cond55, label %then56, label %else57, !dbg !195

else44:                                           ; preds = %while.body
  br label %merge45, !dbg !197

merge45:                                          ; preds = %else44, %merge58
  %ifval67 = phi i64 [ %ifval, %merge58 ], [ 0, %else44 ], !dbg !197
  %i68 = load i64, ptr %i, align 8, !dbg !198
  %add = add i64 %i68, 1, !dbg !198
  store i64 %add, ptr %i, align 8, !dbg !198
  br label %while.cond, !dbg !198

then56:                                           ; preds = %then43
  %a.ptr59 = inttoptr i64 %idx52 to ptr, !dbg !197
  %call60 = call ptr @select_case_mark_skipped(ptr %a.ptr59), !dbg !197
  %r.nat61 = ptrtoint ptr %call60 to i64, !dbg !197
  %skipped = alloca i64, align 8, !dbg !197
  store i64 %r.nat61, ptr %skipped, align 8, !dbg !197
    #dbg_declare(ptr %skipped, !177, !DIExpression(), !199)
  %set62 = load ptr, ptr %set, align 8, !dbg !197
  %v.i6463 = ptrtoint ptr %set62 to i64, !dbg !197
  %i64 = load i64, ptr %i, align 8, !dbg !197
  %a.ptr65 = inttoptr i64 %v.i6463 to ptr, !dbg !197
  %a.ptr66 = inttoptr i64 %r.nat61 to ptr, !dbg !197
  call void @rebuild_case_at(ptr %a.ptr65, i64 %i64, ptr %a.ptr66), !dbg !197
  br label %merge58, !dbg !197

else57:                                           ; preds = %then43
  br label %merge58, !dbg !197

merge58:                                          ; preds = %else57, %then56
  %ifval = phi i64 [ 0, %then56 ], [ 0, %else57 ], !dbg !197
  br label %merge45, !dbg !197
}

define internal ptr @make_result(i64 %0, ptr %1) !dbg !200 {
entry:
  %index = alloca i64, align 8, !dbg !194
  store i64 %0, ptr %index, align 8, !dbg !194
  %c = alloca ptr, align 8, !dbg !194
  store ptr %1, ptr %c, align 8, !dbg !194
  %timed_out = alloca i64, align 8, !dbg !203
  store i64 0, ptr %timed_out, align 8, !dbg !203
    #dbg_declare(ptr %timed_out, !202, !DIExpression(), !204)
  %c1 = load ptr, ptr %c, align 8, !dbg !203
  %v.i64 = ptrtoint ptr %c1 to i64, !dbg !203
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !203
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !203
  %kind = load i64, ptr %field, align 8, !dbg !203
  %match.res = alloca i64, align 8, !dbg !203
  store i64 0, ptr %match.res, align 8, !dbg !203
  %tag = and i64 %kind, 255, !dbg !203
  %match.cmp = icmp eq i64 %tag, 2, !dbg !203
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !203

match.end:                                        ; preds = %match.arm2, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !205
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !206
  %index3 = load i64, ptr %index, align 8, !dbg !206
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !206
  store i64 %index3, ptr %field4, align 8, !dbg !206
  %c5 = load ptr, ptr %c, align 8, !dbg !206
  %v.i646 = ptrtoint ptr %c5 to i64, !dbg !206
  %s.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !206
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !206
  %kind9 = load i64, ptr %field8, align 8, !dbg !206
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !206
  store i64 %kind9, ptr %field10, align 8, !dbg !206
  %c11 = load ptr, ptr %c, align 8, !dbg !206
  %v.i6412 = ptrtoint ptr %c11 to i64, !dbg !206
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !206
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 5, !dbg !206
  %value = load i64, ptr %field14, align 8, !dbg !206
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !206
  store i64 %value, ptr %field15, align 8, !dbg !206
  %c16 = load ptr, ptr %c, align 8, !dbg !206
  %v.i6417 = ptrtoint ptr %c16 to i64, !dbg !206
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !206
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 6, !dbg !206
  %has_value = load i64, ptr %field19, align 8, !dbg !206
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !206
  store i64 %has_value, ptr %field20, align 8, !dbg !206
  %timed_out21 = load i64, ptr %timed_out, align 8, !dbg !206
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !206
  store i64 %timed_out21, ptr %field22, align 8, !dbg !206
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !206
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !206
  ret ptr %ret.ptr, !dbg !206

match.arm:                                        ; preds = %entry
  store i64 1, ptr %timed_out, align 8, !dbg !205
  store i64 1, ptr %match.res, align 8, !dbg !205
  br label %match.end, !dbg !205

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !205

match.arm2:                                       ; preds = %match.next
  br label %match.end, !dbg !205
}

define internal ptr @empty_result() !dbg !207 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !208
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !208
  store i64 0, ptr %field, align 8, !dbg !208
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !208
  store i64 3, ptr %field1, align 8, !dbg !208
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !208
  store i64 0, ptr %field2, align 8, !dbg !208
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !208
  store i64 0, ptr %field3, align 8, !dbg !208
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !208
  store i64 0, ptr %field4, align 8, !dbg !208
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !208
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !208
  ret ptr %ret.ptr, !dbg !208
}

define ptr @select_set_try_poll(ptr %0) !dbg !209 {
entry:
  %set = alloca ptr, align 8, !dbg !208
  store ptr %0, ptr %set, align 8, !dbg !208
  %set1 = load ptr, ptr %set, align 8, !dbg !208
  %v.i64 = ptrtoint ptr %set1 to i64, !dbg !208
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !208
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !208
  %state = load i64, ptr %field, align 8, !dbg !208
  %match.res = alloca i64, align 8, !dbg !208
  store i64 0, ptr %match.res, align 8, !dbg !208
  %tag = and i64 %state, 255, !dbg !208
  %match.cmp = icmp eq i64 %tag, 1, !dbg !208
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !208

match.end:                                        ; preds = %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !219
  %set3 = load ptr, ptr %set, align 8, !dbg !219
  %v.i644 = ptrtoint ptr %set3 to i64, !dbg !219
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !219
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 5, !dbg !219
  %max_polls = load i64, ptr %field6, align 8, !dbg !219
  %gt = icmp sgt i64 %max_polls, 0, !dbg !219
  %gt.i64 = zext i1 %gt to i64, !dbg !219
  %cond = trunc i64 %gt.i64 to i1, !dbg !219
  br i1 %cond, label %then, label %else, !dbg !219

match.arm:                                        ; preds = %entry
  br label %match.end, !dbg !208

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !208

match.arm2:                                       ; preds = %match.next
  %call = call ptr @empty_result(), !dbg !219
  %r.nat = ptrtoint ptr %call to i64, !dbg !219
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !219
  ret ptr %ret.ptr, !dbg !219

then:                                             ; preds = %match.end
  %set7 = load ptr, ptr %set, align 8, !dbg !219
  %v.i648 = ptrtoint ptr %set7 to i64, !dbg !219
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !219
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 4, !dbg !219
  %poll_count = load i64, ptr %field10, align 8, !dbg !219
  %set11 = load ptr, ptr %set, align 8, !dbg !219
  %v.i6412 = ptrtoint ptr %set11 to i64, !dbg !219
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !219
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 5, !dbg !219
  %max_polls15 = load i64, ptr %field14, align 8, !dbg !219
  %ge = icmp sge i64 %poll_count, %max_polls15, !dbg !219
  %ge.i64 = zext i1 %ge to i64, !dbg !219
  %cond16 = trunc i64 %ge.i64 to i1, !dbg !219
  br i1 %cond16, label %then17, label %else18, !dbg !219

else:                                             ; preds = %match.end
  br label %merge, !dbg !220

merge:                                            ; preds = %else, %merge19
  %ifval = phi i64 [ 0, %merge19 ], [ 0, %else ], !dbg !220
  %set23 = load ptr, ptr %set, align 8, !dbg !220
  %v.i6424 = ptrtoint ptr %set23 to i64, !dbg !220
  %a.ptr = inttoptr i64 %v.i6424 to ptr, !dbg !220
  call void @activate_default_if_needed(ptr %a.ptr), !dbg !220
  %set25 = load ptr, ptr %set, align 8, !dbg !221
  %v.i6426 = ptrtoint ptr %set25 to i64, !dbg !221
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !221
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 0, !dbg !221
  %cases = load i64, ptr %field28, align 8, !dbg !221
  %call29 = call i64 @List.len(i64 %cases), !dbg !221
  %len = alloca i64, align 8, !dbg !221
  store i64 %call29, ptr %len, align 8, !dbg !221
    #dbg_declare(ptr %len, !211, !DIExpression(), !222)
  %best_index = alloca i64, align 8, !dbg !223
  store i64 0, ptr %best_index, align 8, !dbg !223
    #dbg_declare(ptr %best_index, !212, !DIExpression(), !224)
  %best_priority = alloca i64, align 8, !dbg !225
  store i64 0, ptr %best_priority, align 8, !dbg !225
    #dbg_declare(ptr %best_priority, !213, !DIExpression(), !226)
  %found = alloca i64, align 8, !dbg !227
  store i64 0, ptr %found, align 8, !dbg !227
    #dbg_declare(ptr %found, !214, !DIExpression(), !228)
  %i = alloca i64, align 8, !dbg !229
  store i64 0, ptr %i, align 8, !dbg !229
    #dbg_declare(ptr %i, !215, !DIExpression(), !230)
  br label %while.cond, !dbg !231

then17:                                           ; preds = %then
  %call20 = call ptr @empty_result(), !dbg !220
  %r.nat21 = ptrtoint ptr %call20 to i64, !dbg !220
  %ret.ptr22 = inttoptr i64 %r.nat21 to ptr, !dbg !220
  ret ptr %ret.ptr22, !dbg !220

else18:                                           ; preds = %then
  br label %merge19, !dbg !220

merge19:                                          ; preds = %else18
  br label %merge, !dbg !220

while.cond:                                       ; preds = %match.end43, %merge
  %i30 = load i64, ptr %i, align 8, !dbg !231
  %lt = icmp slt i64 %i30, %call29, !dbg !231
  %lt.i64 = zext i1 %lt to i64, !dbg !231
  %cond31 = trunc i64 %lt.i64 to i1, !dbg !231
  br i1 %cond31, label %while.body, label %while.end, !dbg !231

while.body:                                       ; preds = %while.cond
  %set32 = load ptr, ptr %set, align 8, !dbg !232
  %v.i6433 = ptrtoint ptr %set32 to i64, !dbg !232
  %s.ptr34 = inttoptr i64 %v.i6433 to ptr, !dbg !232
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 0, !dbg !232
  %cases36 = load i64, ptr %field35, align 8, !dbg !232
  %i37 = load i64, ptr %i, align 8, !dbg !232
  %idx = call i64 @List.__index(i64 %cases36, i64 %i37), !dbg !232
  %c = alloca i64, align 8, !dbg !232
  store i64 %idx, ptr %c, align 8, !dbg !232
    #dbg_declare(ptr %c, !216, !DIExpression(), !233)
  %s.ptr38 = inttoptr i64 %idx to ptr, !dbg !232
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 2, !dbg !232
  %state40 = load i64, ptr %field39, align 8, !dbg !232
  %match.res41 = alloca i64, align 8, !dbg !232
  store i64 0, ptr %match.res41, align 8, !dbg !232
  %tag42 = and i64 %state40, 255, !dbg !232
  %match.cmp45 = icmp eq i64 %tag42, 1, !dbg !232
  br i1 %match.cmp45, label %match.arm44, label %match.next46, !dbg !232

while.end:                                        ; preds = %while.cond
  %set98 = load ptr, ptr %set, align 8, !dbg !234
  %v.i6499 = ptrtoint ptr %set98 to i64, !dbg !234
  %s.ptr100 = inttoptr i64 %v.i6499 to ptr, !dbg !234
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr100, i32 0, i32 4, !dbg !234
  %poll_count102 = load i64, ptr %field101, align 8, !dbg !234
  %add103 = add i64 %poll_count102, 1, !dbg !234
  %set104 = load ptr, ptr %set, align 8, !dbg !234
  %v.i64105 = ptrtoint ptr %set104 to i64, !dbg !234
  %s.ptr106 = inttoptr i64 %v.i64105 to ptr, !dbg !234
  %field107 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr106, i32 0, i32 4, !dbg !234
  store i64 %add103, ptr %field107, align 8, !dbg !234
  %found108 = load i64, ptr %found, align 8, !dbg !234
  %not.cmp109 = icmp eq i64 %found108, 0, !dbg !234
  %not110 = zext i1 %not.cmp109 to i64, !dbg !234
  %cond111 = trunc i64 %not110 to i1, !dbg !234
  br i1 %cond111, label %then112, label %else113, !dbg !234

match.end43:                                      ; preds = %match.arm95, %merge51
  %match.val96 = load i64, ptr %match.res41, align 8, !dbg !235
  %i97 = load i64, ptr %i, align 8, !dbg !236
  %add = add i64 %i97, 1, !dbg !236
  store i64 %add, ptr %i, align 8, !dbg !236
  br label %while.cond, !dbg !236

match.arm44:                                      ; preds = %while.body
  %found47 = load i64, ptr %found, align 8, !dbg !232
  %not.cmp = icmp eq i64 %found47, 0, !dbg !232
  %not = zext i1 %not.cmp to i64, !dbg !232
  %cond48 = trunc i64 %not to i1, !dbg !232
  br i1 %cond48, label %then49, label %else50, !dbg !232

match.next46:                                     ; preds = %while.body
  br label %match.arm95, !dbg !235

then49:                                           ; preds = %match.arm44
  %i52 = load i64, ptr %i, align 8, !dbg !237
  store i64 %i52, ptr %best_index, align 8, !dbg !237
  %s.ptr53 = inttoptr i64 %idx to ptr, !dbg !238
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 3, !dbg !238
  %priority = load i64, ptr %field54, align 8, !dbg !238
  store i64 %priority, ptr %best_priority, align 8, !dbg !238
  store i64 1, ptr %found, align 8, !dbg !239
  br label %merge51, !dbg !239

else50:                                           ; preds = %match.arm44
  %replace = alloca i64, align 8, !dbg !240
  store i64 0, ptr %replace, align 8, !dbg !240
    #dbg_declare(ptr %replace, !217, !DIExpression(), !241)
  %s.ptr55 = inttoptr i64 %idx to ptr, !dbg !240
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 3, !dbg !240
  %priority57 = load i64, ptr %field56, align 8, !dbg !240
  %best_priority58 = load i64, ptr %best_priority, align 8, !dbg !240
  %lt59 = icmp slt i64 %priority57, %best_priority58, !dbg !240
  %lt.i6460 = zext i1 %lt59 to i64, !dbg !240
  %cond61 = trunc i64 %lt.i6460 to i1, !dbg !240
  br i1 %cond61, label %then62, label %else63, !dbg !240

merge51:                                          ; preds = %merge88, %then49
  %ifval94 = phi i64 [ 1, %then49 ], [ %ifval93, %merge88 ], !dbg !235
  store i64 %ifval94, ptr %match.res41, align 8, !dbg !235
  br label %match.end43, !dbg !235

then62:                                           ; preds = %else50
  store i64 1, ptr %replace, align 8, !dbg !242
  br label %merge64, !dbg !242

else63:                                           ; preds = %else50
  br label %merge64, !dbg !242

merge64:                                          ; preds = %else63, %then62
  %ifval65 = phi i64 [ 1, %then62 ], [ 0, %else63 ], !dbg !242
  %s.ptr66 = inttoptr i64 %idx to ptr, !dbg !242
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 3, !dbg !242
  %priority68 = load i64, ptr %field67, align 8, !dbg !242
  %best_priority69 = load i64, ptr %best_priority, align 8, !dbg !242
  %eq = icmp eq i64 %priority68, %best_priority69, !dbg !242
  %eq.i64 = zext i1 %eq to i64, !dbg !242
  %cond70 = trunc i64 %eq.i64 to i1, !dbg !242
  br i1 %cond70, label %then71, label %else72, !dbg !242

then71:                                           ; preds = %merge64
  %set74 = load ptr, ptr %set, align 8, !dbg !242
  %v.i6475 = ptrtoint ptr %set74 to i64, !dbg !242
  %s.ptr76 = inttoptr i64 %v.i6475 to ptr, !dbg !242
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 6, !dbg !242
  %randomize_order = load i64, ptr %field77, align 8, !dbg !242
  %cond78 = trunc i64 %randomize_order to i1, !dbg !242
  br i1 %cond78, label %then79, label %else80, !dbg !242

else72:                                           ; preds = %merge64
  br label %merge73, !dbg !243

merge73:                                          ; preds = %else72, %merge81
  %ifval83 = phi i64 [ %ifval82, %merge81 ], [ 0, %else72 ], !dbg !243
  %replace84 = load i64, ptr %replace, align 8, !dbg !243
  %cond85 = trunc i64 %replace84 to i1, !dbg !243
  br i1 %cond85, label %then86, label %else87, !dbg !243

then79:                                           ; preds = %then71
  store i64 1, ptr %replace, align 8, !dbg !243
  br label %merge81, !dbg !243

else80:                                           ; preds = %then71
  br label %merge81, !dbg !243

merge81:                                          ; preds = %else80, %then79
  %ifval82 = phi i64 [ 1, %then79 ], [ 0, %else80 ], !dbg !243
  br label %merge73, !dbg !243

then86:                                           ; preds = %merge73
  %i89 = load i64, ptr %i, align 8, !dbg !244
  store i64 %i89, ptr %best_index, align 8, !dbg !244
  %s.ptr90 = inttoptr i64 %idx to ptr, !dbg !235
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr90, i32 0, i32 3, !dbg !235
  %priority92 = load i64, ptr %field91, align 8, !dbg !235
  store i64 %priority92, ptr %best_priority, align 8, !dbg !235
  br label %merge88, !dbg !235

else87:                                           ; preds = %merge73
  br label %merge88, !dbg !235

merge88:                                          ; preds = %else87, %then86
  %ifval93 = phi i64 [ %priority92, %then86 ], [ 0, %else87 ], !dbg !235
  br label %merge51, !dbg !235

match.arm95:                                      ; preds = %match.next46
  br label %match.end43, !dbg !235

then112:                                          ; preds = %while.end
  %call115 = call ptr @empty_result(), !dbg !245
  %r.nat116 = ptrtoint ptr %call115 to i64, !dbg !245
  %ret.ptr117 = inttoptr i64 %r.nat116 to ptr, !dbg !245
  ret ptr %ret.ptr117, !dbg !245

else113:                                          ; preds = %while.end
  br label %merge114, !dbg !245

merge114:                                         ; preds = %else113
  %set118 = load ptr, ptr %set, align 8, !dbg !246
  %v.i64119 = ptrtoint ptr %set118 to i64, !dbg !246
  %s.ptr120 = inttoptr i64 %v.i64119 to ptr, !dbg !246
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr120, i32 0, i32 0, !dbg !246
  %cases122 = load i64, ptr %field121, align 8, !dbg !246
  %best_index123 = load i64, ptr %best_index, align 8, !dbg !246
  %idx124 = call i64 @List.__index(i64 %cases122, i64 %best_index123), !dbg !246
  %winning_case = alloca i64, align 8, !dbg !246
  store i64 %idx124, ptr %winning_case, align 8, !dbg !246
    #dbg_declare(ptr %winning_case, !218, !DIExpression(), !247)
  %set125 = load ptr, ptr %set, align 8, !dbg !246
  %v.i64126 = ptrtoint ptr %set125 to i64, !dbg !246
  %best_index127 = load i64, ptr %best_index, align 8, !dbg !246
  %a.ptr128 = inttoptr i64 %v.i64126 to ptr, !dbg !246
  %call129 = call i1 @select_set_resolve(ptr %a.ptr128, i64 %best_index127), !dbg !246
  %p.nat = zext i1 %call129 to i64, !dbg !246
  %best_index130 = load i64, ptr %best_index, align 8, !dbg !248
  %a.ptr131 = inttoptr i64 %idx124 to ptr, !dbg !248
  %call132 = call ptr @make_result(i64 %best_index130, ptr %a.ptr131), !dbg !248
  %r.nat133 = ptrtoint ptr %call132 to i64, !dbg !248
  %ret.ptr134 = inttoptr i64 %r.nat133 to ptr, !dbg !248
  ret ptr %ret.ptr134, !dbg !248
}

define i1 @select_set_cancel(ptr %0) !dbg !249 {
entry:
  %set = alloca ptr, align 8, !dbg !248
  store ptr %0, ptr %set, align 8, !dbg !248
  %set1 = load ptr, ptr %set, align 8, !dbg !248
  %v.i64 = ptrtoint ptr %set1 to i64, !dbg !248
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !248
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !248
  %state = load i64, ptr %field, align 8, !dbg !248
  %match.res = alloca i64, align 8, !dbg !248
  store i64 0, ptr %match.res, align 8, !dbg !248
  %tag = and i64 %state, 255, !dbg !248
  %match.cmp = icmp eq i64 %tag, 1, !dbg !248
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !248

match.end:                                        ; preds = %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !255
  %i = alloca i64, align 8, !dbg !256
  store i64 0, ptr %i, align 8, !dbg !256
    #dbg_declare(ptr %i, !251, !DIExpression(), !257)
  %set3 = load ptr, ptr %set, align 8, !dbg !258
  %v.i644 = ptrtoint ptr %set3 to i64, !dbg !258
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !258
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !258
  %cases = load i64, ptr %field6, align 8, !dbg !258
  %call = call i64 @List.len(i64 %cases), !dbg !258
  %len = alloca i64, align 8, !dbg !258
  store i64 %call, ptr %len, align 8, !dbg !258
    #dbg_declare(ptr %len, !252, !DIExpression(), !259)
  br label %while.cond, !dbg !260

match.arm:                                        ; preds = %entry
  br label %match.end, !dbg !248

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !248

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !255

while.cond:                                       ; preds = %merge, %match.end
  %i7 = load i64, ptr %i, align 8, !dbg !260
  %lt = icmp slt i64 %i7, %call, !dbg !260
  %lt.i64 = zext i1 %lt to i64, !dbg !260
  %cond = trunc i64 %lt.i64 to i1, !dbg !260
  br i1 %cond, label %while.body, label %while.end, !dbg !260

while.body:                                       ; preds = %while.cond
  %set8 = load ptr, ptr %set, align 8, !dbg !261
  %v.i649 = ptrtoint ptr %set8 to i64, !dbg !261
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !261
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !261
  %cases12 = load i64, ptr %field11, align 8, !dbg !261
  %i13 = load i64, ptr %i, align 8, !dbg !261
  %idx = call i64 @List.__index(i64 %cases12, i64 %i13), !dbg !261
  %c = alloca i64, align 8, !dbg !261
  store i64 %idx, ptr %c, align 8, !dbg !261
    #dbg_declare(ptr %c, !253, !DIExpression(), !262)
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !261
  %call14 = call i1 @select_case_is_terminal(ptr %a.ptr), !dbg !261
  %p.nat = zext i1 %call14 to i64, !dbg !261
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !261
  %not = zext i1 %not.cmp to i64, !dbg !261
  %cond15 = trunc i64 %not to i1, !dbg !261
  br i1 %cond15, label %then, label %else, !dbg !261

while.end:                                        ; preds = %while.cond
  %set24 = load ptr, ptr %set, align 8, !dbg !263
  %v.i6425 = ptrtoint ptr %set24 to i64, !dbg !263
  %s.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !263
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 1, !dbg !263
  store i64 3, ptr %field27, align 8, !dbg !263
  ret i1 true, !dbg !264

then:                                             ; preds = %while.body
  %a.ptr16 = inttoptr i64 %idx to ptr, !dbg !265
  %call17 = call ptr @select_case_mark_skipped(ptr %a.ptr16), !dbg !265
  %r.nat = ptrtoint ptr %call17 to i64, !dbg !265
  %skipped = alloca i64, align 8, !dbg !265
  store i64 %r.nat, ptr %skipped, align 8, !dbg !265
    #dbg_declare(ptr %skipped, !254, !DIExpression(), !266)
  %set18 = load ptr, ptr %set, align 8, !dbg !265
  %v.i6419 = ptrtoint ptr %set18 to i64, !dbg !265
  %i20 = load i64, ptr %i, align 8, !dbg !265
  %a.ptr21 = inttoptr i64 %v.i6419 to ptr, !dbg !265
  %a.ptr22 = inttoptr i64 %r.nat to ptr, !dbg !265
  call void @rebuild_case_at(ptr %a.ptr21, i64 %i20, ptr %a.ptr22), !dbg !265
  br label %merge, !dbg !265

else:                                             ; preds = %while.body
  br label %merge, !dbg !265

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !265
  %i23 = load i64, ptr %i, align 8, !dbg !267
  %add = add i64 %i23, 1, !dbg !267
  store i64 %add, ptr %i, align 8, !dbg !267
  br label %while.cond, !dbg !267
}

define i1 @select_set_is_done(ptr %0) !dbg !268 {
entry:
  %set = alloca ptr, align 8, !dbg !264
  store ptr %0, ptr %set, align 8, !dbg !264
  %set1 = load ptr, ptr %set, align 8, !dbg !264
  %v.i64 = ptrtoint ptr %set1 to i64, !dbg !264
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !264
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !264
  %state = load i64, ptr %field, align 8, !dbg !264
  %match.res = alloca i64, align 8, !dbg !264
  store i64 0, ptr %match.res, align 8, !dbg !264
  %tag = and i64 %state, 255, !dbg !264
  %match.cmp = icmp eq i64 %tag, 2, !dbg !264
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !264

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !269
  %r.i1 = trunc i64 %match.val to i1, !dbg !269
  ret i1 %r.i1, !dbg !269

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !270

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 3, !dbg !270
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !270

match.arm2:                                       ; preds = %match.next
  ret i1 true, !dbg !271

match.next4:                                      ; preds = %match.next
  br label %match.arm5, !dbg !271

match.arm5:                                       ; preds = %match.next4
  ret i1 false, !dbg !269
}

define ptr @select_set_format_result(ptr %0) !dbg !96 {
entry:
  %result = alloca ptr, align 8, !dbg !269
  store ptr %0, ptr %result, align 8, !dbg !269
  %result1 = load ptr, ptr %result, align 8, !dbg !272
  %v.i64 = ptrtoint ptr %result1 to i64, !dbg !272
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !272
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !272
  %kind = load i64, ptr %field, align 8, !dbg !272
  %a.ptr = inttoptr i64 %kind to ptr, !dbg !272
  %call = call ptr @select_case_kind_name(ptr %a.ptr), !dbg !272
  %r.nat = ptrtoint ptr %call to i64, !dbg !272
  %kname = alloca i64, align 8, !dbg !272
  store i64 %r.nat, ptr %kname, align 8, !dbg !272
    #dbg_declare(ptr %kname, !98, !DIExpression(), !273)
  %result2 = load ptr, ptr %result, align 8, !dbg !272
  %v.i643 = ptrtoint ptr %result2 to i64, !dbg !272
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !272
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !272
  %timed_out = load i64, ptr %field5, align 8, !dbg !272
  %cond = trunc i64 %timed_out to i1, !dbg !272
  br i1 %cond, label %then, label %else, !dbg !272

then:                                             ; preds = %entry
  %result6 = load ptr, ptr %result, align 8, !dbg !274
  %field7 = call i64 @SelectResult.__field_get_case_index(ptr %result6), !dbg !274
  %istr = call ptr @__vela_i64_to_string(i64 %field7), !dbg !274
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !274
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !274
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !274
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !274
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !274
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i649, i64 %r.nat), !dbg !274
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !274
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !274
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !274
  %ret.ptr = inttoptr i64 %concat.i6413 to ptr, !dbg !274
  ret ptr %ret.ptr, !dbg !274

else:                                             ; preds = %entry
  br label %merge, !dbg !274

merge:                                            ; preds = %else
  %result14 = load ptr, ptr %result, align 8, !dbg !274
  %v.i6415 = ptrtoint ptr %result14 to i64, !dbg !274
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !274
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 3, !dbg !274
  %has_value = load i64, ptr %field17, align 8, !dbg !274
  %cond18 = trunc i64 %has_value to i1, !dbg !274
  br i1 %cond18, label %then19, label %else20, !dbg !274

then19:                                           ; preds = %merge
  %result22 = load ptr, ptr %result, align 8, !dbg !275
  %field23 = call i64 @SelectResult.__field_get_case_index(ptr %result22), !dbg !275
  %istr24 = call ptr @__vela_i64_to_string(i64 %field23), !dbg !275
  %istr.i6425 = ptrtoint ptr %istr24 to i64, !dbg !275
  %concat26 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 %istr.i6425), !dbg !275
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !275
  %concat28 = call ptr @__vela_string_concat(i64 %concat.i6427, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !275
  %concat.i6429 = ptrtoint ptr %concat28 to i64, !dbg !275
  %concat30 = call ptr @__vela_string_concat(i64 %concat.i6429, i64 %r.nat), !dbg !275
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !275
  %concat32 = call ptr @__vela_string_concat(i64 %concat.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !275
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !275
  %result34 = load ptr, ptr %result, align 8, !dbg !275
  %field35 = call i64 @SelectResult.__field_get_value(ptr %result34), !dbg !275
  %concat36 = call ptr @__vela_string_concat(i64 %concat.i6433, i64 %field35), !dbg !275
  %concat.i6437 = ptrtoint ptr %concat36 to i64, !dbg !275
  %concat38 = call ptr @__vela_string_concat(i64 %concat.i6437, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !275
  %concat.i6439 = ptrtoint ptr %concat38 to i64, !dbg !275
  %ret.ptr40 = inttoptr i64 %concat.i6439 to ptr, !dbg !275
  ret ptr %ret.ptr40, !dbg !275

else20:                                           ; preds = %merge
  br label %merge21, !dbg !275

merge21:                                          ; preds = %else20
  %result41 = load ptr, ptr %result, align 8, !dbg !95
  %field42 = call i64 @SelectResult.__field_get_case_index(ptr %result41), !dbg !95
  %istr43 = call ptr @__vela_i64_to_string(i64 %field42), !dbg !95
  %istr.i6444 = ptrtoint ptr %istr43 to i64, !dbg !95
  %concat45 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), i64 %istr.i6444), !dbg !95
  %concat.i6446 = ptrtoint ptr %concat45 to i64, !dbg !95
  %concat47 = call ptr @__vela_string_concat(i64 %concat.i6446, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !95
  %concat.i6448 = ptrtoint ptr %concat47 to i64, !dbg !95
  %concat49 = call ptr @__vela_string_concat(i64 %concat.i6448, i64 %r.nat), !dbg !95
  %concat.i6450 = ptrtoint ptr %concat49 to i64, !dbg !95
  %concat51 = call ptr @__vela_string_concat(i64 %concat.i6450, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !95
  %concat.i6452 = ptrtoint ptr %concat51 to i64, !dbg !95
  %ret.ptr53 = inttoptr i64 %concat.i6452 to ptr, !dbg !95
  ret ptr %ret.ptr53, !dbg !95
}

declare ptr @__vela_i64_to_string(i64)

declare ptr @__vela_string_concat(ptr, ptr)

define ptr @select_set_summary(ptr %0) !dbg !276 {
entry:
  %set = alloca ptr, align 8, !dbg !103
  store ptr %0, ptr %set, align 8, !dbg !103
  %set1 = load ptr, ptr %set, align 8, !dbg !281
  %v.i64 = ptrtoint ptr %set1 to i64, !dbg !281
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !281
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !281
  %state = load i64, ptr %field, align 8, !dbg !281
  %a.ptr = inttoptr i64 %state to ptr, !dbg !281
  %call = call ptr @select_state_name(ptr %a.ptr), !dbg !281
  %r.nat = ptrtoint ptr %call to i64, !dbg !281
  %sname = alloca i64, align 8, !dbg !281
  store i64 %r.nat, ptr %sname, align 8, !dbg !281
    #dbg_declare(ptr %sname, !278, !DIExpression(), !282)
  %set2 = load ptr, ptr %set, align 8, !dbg !283
  %v.i643 = ptrtoint ptr %set2 to i64, !dbg !283
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !283
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !283
  %cases = load i64, ptr %field5, align 8, !dbg !283
  %call6 = call i64 @List.len(i64 %cases), !dbg !283
  %count = alloca i64, align 8, !dbg !283
  store i64 %call6, ptr %count, align 8, !dbg !283
    #dbg_declare(ptr %count, !279, !DIExpression(), !284)
  %set7 = load ptr, ptr %set, align 8, !dbg !285
  %v.i648 = ptrtoint ptr %set7 to i64, !dbg !285
  %a.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !285
  %call10 = call i64 @select_set_ready_count(ptr %a.ptr9), !dbg !285
  %ready = alloca i64, align 8, !dbg !285
  store i64 %call10, ptr %ready, align 8, !dbg !285
    #dbg_declare(ptr %ready, !280, !DIExpression(), !286)
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), i64 %r.nat), !dbg !287
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !287
  %concat11 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !287
  %concat.i6412 = ptrtoint ptr %concat11 to i64, !dbg !287
  %istr = call ptr @__vela_i64_to_string(i64 %call6), !dbg !287
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !287
  %concat13 = call ptr @__vela_string_concat(i64 %concat.i6412, i64 %istr.i64), !dbg !287
  %concat.i6414 = ptrtoint ptr %concat13 to i64, !dbg !287
  %concat15 = call ptr @__vela_string_concat(i64 %concat.i6414, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !287
  %concat.i6416 = ptrtoint ptr %concat15 to i64, !dbg !287
  %istr17 = call ptr @__vela_i64_to_string(i64 %call10), !dbg !287
  %istr.i6418 = ptrtoint ptr %istr17 to i64, !dbg !287
  %concat19 = call ptr @__vela_string_concat(i64 %concat.i6416, i64 %istr.i6418), !dbg !287
  %concat.i6420 = ptrtoint ptr %concat19 to i64, !dbg !287
  %concat21 = call ptr @__vela_string_concat(i64 %concat.i6420, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !287
  %concat.i6422 = ptrtoint ptr %concat21 to i64, !dbg !287
  %set23 = load ptr, ptr %set, align 8, !dbg !287
  %field24 = call i64 @SelectSet.__field_get_poll_count(ptr %set23), !dbg !287
  %istr25 = call ptr @__vela_i64_to_string(i64 %field24), !dbg !287
  %istr.i6426 = ptrtoint ptr %istr25 to i64, !dbg !287
  %concat27 = call ptr @__vela_string_concat(i64 %concat.i6422, i64 %istr.i6426), !dbg !287
  %concat.i6428 = ptrtoint ptr %concat27 to i64, !dbg !287
  %concat29 = call ptr @__vela_string_concat(i64 %concat.i6428, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !287
  %concat.i6430 = ptrtoint ptr %concat29 to i64, !dbg !287
  %ret.ptr = inttoptr i64 %concat.i6430 to ptr, !dbg !287
  ret ptr %ret.ptr, !dbg !287
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/channel/select.vl", directory: ".")
!2 = distinct !DISubprogram(name: "select_case_kind_name", linkageName: "select_case_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 81, column: 37, scope: !2)
!6 = !DILocation(line: 78, column: 34, scope: !2)
!7 = !DILocation(line: 79, column: 34, scope: !2)
!8 = !DILocation(line: 80, column: 37, scope: !2)
!9 = distinct !DISubprogram(name: "select_case_state_name", linkageName: "select_case_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!10 = !DILocation(line: 90, column: 38, scope: !9)
!11 = !DILocation(line: 87, column: 38, scope: !9)
!12 = !DILocation(line: 88, column: 36, scope: !9)
!13 = !DILocation(line: 89, column: 40, scope: !9)
!14 = distinct !DISubprogram(name: "select_state_name", linkageName: "select_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 99, column: 36, scope: !14)
!16 = !DILocation(line: 96, column: 35, scope: !14)
!17 = !DILocation(line: 97, column: 34, scope: !14)
!18 = !DILocation(line: 98, column: 35, scope: !14)
!19 = distinct !DISubprogram(name: "new_select_case", linkageName: "new_select_case", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!20 = !DILocation(line: 106, column: 5, scope: !19)
!21 = distinct !DISubprogram(name: "select_case_set_timeout", linkageName: "select_case_set_timeout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!22 = !DILocation(line: 119, column: 5, scope: !21)
!23 = distinct !DISubprogram(name: "select_case_set_value", linkageName: "select_case_set_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!24 = !DILocation(line: 131, column: 5, scope: !23)
!25 = distinct !DISubprogram(name: "case_with_state", linkageName: "case_with_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 145, column: 5, scope: !25)
!27 = distinct !DISubprogram(name: "select_case_is_terminal", linkageName: "select_case_is_terminal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!28 = !DILocation(line: 160, column: 16, scope: !27)
!29 = !DILocation(line: 158, column: 40, scope: !27)
!30 = !DILocation(line: 159, column: 38, scope: !27)
!31 = distinct !DISubprogram(name: "select_case_mark_ready", linkageName: "select_case_mark_ready", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = !DILocation(line: 170, column: 16, scope: !31)
!33 = !DILocation(line: 168, column: 13, scope: !31)
!34 = distinct !DISubprogram(name: "select_case_mark_completed", linkageName: "select_case_mark_completed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!35 = !DILocation(line: 180, column: 16, scope: !34)
!36 = !DILocation(line: 178, column: 13, scope: !34)
!37 = distinct !DISubprogram(name: "select_case_mark_skipped", linkageName: "select_case_mark_skipped", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!38 = !DILocation(line: 187, column: 9, scope: !37)
!39 = !DILocation(line: 189, column: 5, scope: !37)
!40 = distinct !DISubprogram(name: "rebuild_case_at", linkageName: "rebuild_case_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !41)
!41 = !{!42, !44, !45}
!42 = !DILocalVariable(name: "result", scope: !40, file: !1, line: 197, type: !43)
!43 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!44 = !DILocalVariable(name: "i", scope: !40, file: !1, line: 198, type: !43)
!45 = !DILocalVariable(name: "len", scope: !40, file: !1, line: 199, type: !43)
!46 = !DILocation(line: 197, column: 5, scope: !40)
!47 = !DILocation(line: 197, scope: !40)
!48 = !DILocation(line: 198, column: 5, scope: !40)
!49 = !DILocation(line: 198, scope: !40)
!50 = !DILocation(line: 199, column: 5, scope: !40)
!51 = !DILocation(line: 199, scope: !40)
!52 = !DILocation(line: 200, column: 5, scope: !40)
!53 = !DILocation(line: 208, column: 15, scope: !40)
!54 = !DILocation(line: 206, column: 11, scope: !40)
!55 = distinct !DISubprogram(name: "new_select_set", linkageName: "new_select_set", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!56 = !DILocation(line: 214, column: 5, scope: !55)
!57 = distinct !DISubprogram(name: "select_set_add_case", linkageName: "select_set_add_case", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!58 = distinct !DISubprogram(name: "select_set_add_new_case", linkageName: "select_set_add_new_case", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!59 = distinct !DISubprogram(name: "select_set_has_index", linkageName: "select_set_has_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !60)
!60 = !{!61}
!61 = !DILocalVariable(name: "len", scope: !59, file: !1, line: 246, type: !43)
!62 = !DILocation(line: 244, column: 9, scope: !59)
!63 = !DILocation(line: 246, column: 5, scope: !59)
!64 = !DILocation(line: 246, scope: !59)
!65 = !DILocation(line: 248, column: 9, scope: !59)
!66 = !DILocation(line: 250, column: 5, scope: !59)
!67 = distinct !DISubprogram(name: "select_set_case_set_timeout", linkageName: "select_set_case_set_timeout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !68)
!68 = !{!69}
!69 = !DILocalVariable(name: "updated", scope: !67, file: !1, line: 257, type: !43)
!70 = !DILocation(line: 255, column: 9, scope: !67)
!71 = !DILocation(line: 257, column: 5, scope: !67)
!72 = !DILocation(line: 257, scope: !67)
!73 = !DILocation(line: 259, column: 5, scope: !67)
!74 = distinct !DISubprogram(name: "select_set_case_set_value", linkageName: "select_set_case_set_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !75)
!75 = !{!76}
!76 = !DILocalVariable(name: "updated", scope: !74, file: !1, line: 266, type: !43)
!77 = !DILocation(line: 264, column: 9, scope: !74)
!78 = !DILocation(line: 266, column: 5, scope: !74)
!79 = !DILocation(line: 266, scope: !74)
!80 = !DILocation(line: 268, column: 5, scope: !74)
!81 = distinct !DISubprogram(name: "select_set_case_mark_ready", linkageName: "select_set_case_mark_ready", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !82)
!82 = !{!83}
!83 = !DILocalVariable(name: "updated", scope: !81, file: !1, line: 275, type: !43)
!84 = !DILocation(line: 273, column: 9, scope: !81)
!85 = !DILocation(line: 275, column: 5, scope: !81)
!86 = !DILocation(line: 275, scope: !81)
!87 = !DILocation(line: 277, column: 5, scope: !81)
!88 = distinct !DISubprogram(name: "select_set_case_summary_at", linkageName: "select_set_case_summary_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!89 = !DILocation(line: 282, column: 9, scope: !88)
!90 = !DILocation(line: 284, column: 5, scope: !88)
!91 = distinct !DISubprogram(name: "select_case_summary", linkageName: "select_case_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !92)
!92 = !{!93, !94}
!93 = !DILocalVariable(name: "kname", scope: !91, file: !1, line: 558, type: !43)
!94 = !DILocalVariable(name: "sname", scope: !91, file: !1, line: 559, type: !43)
!95 = !DILocation(line: 554, column: 5, scope: !96)
!96 = distinct !DISubprogram(name: "select_set_format_result", linkageName: "select_set_format_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !97)
!97 = !{!98}
!98 = !DILocalVariable(name: "kname", scope: !96, file: !1, line: 547, type: !43)
!99 = !DILocation(line: 558, column: 5, scope: !91)
!100 = !DILocation(line: 558, scope: !91)
!101 = !DILocation(line: 559, column: 5, scope: !91)
!102 = !DILocation(line: 559, scope: !91)
!103 = !DILocation(line: 560, column: 5, scope: !91)
!104 = distinct !DISubprogram(name: "select_set_begin_poll", linkageName: "select_set_begin_poll", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!105 = !DILocation(line: 295, column: 16, scope: !104)
!106 = !DILocation(line: 292, column: 23, scope: !104)
!107 = !DILocation(line: 293, column: 13, scope: !104)
!108 = distinct !DISubprogram(name: "select_set_check_timeout", linkageName: "select_set_check_timeout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !109)
!109 = !{!110, !111, !112, !113}
!110 = !DILocalVariable(name: "i", scope: !108, file: !1, line: 301, type: !43)
!111 = !DILocalVariable(name: "len", scope: !108, file: !1, line: 302, type: !43)
!112 = !DILocalVariable(name: "c", scope: !108, file: !1, line: 304, type: !43)
!113 = !DILocalVariable(name: "updated", scope: !108, file: !1, line: 310, type: !43)
!114 = !DILocation(line: 301, column: 5, scope: !108)
!115 = !DILocation(line: 301, scope: !108)
!116 = !DILocation(line: 302, column: 5, scope: !108)
!117 = !DILocation(line: 302, scope: !108)
!118 = !DILocation(line: 303, column: 5, scope: !108)
!119 = !DILocation(line: 304, column: 9, scope: !108)
!120 = !DILocation(line: 304, scope: !108)
!121 = !DILocation(line: 319, column: 11, scope: !108)
!122 = !DILocation(line: 310, column: 29, scope: !108)
!123 = !DILocation(line: 310, scope: !108)
!124 = distinct !DISubprogram(name: "select_set_ready_count", linkageName: "select_set_ready_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !125)
!125 = !{!126, !127, !128}
!126 = !DILocalVariable(name: "count", scope: !124, file: !1, line: 324, type: !43)
!127 = !DILocalVariable(name: "i", scope: !124, file: !1, line: 325, type: !43)
!128 = !DILocalVariable(name: "len", scope: !124, file: !1, line: 326, type: !43)
!129 = !DILocation(line: 324, column: 5, scope: !124)
!130 = !DILocation(line: 324, scope: !124)
!131 = !DILocation(line: 325, column: 5, scope: !124)
!132 = !DILocation(line: 325, scope: !124)
!133 = !DILocation(line: 326, column: 5, scope: !124)
!134 = !DILocation(line: 326, scope: !124)
!135 = !DILocation(line: 327, column: 5, scope: !124)
!136 = !DILocation(line: 334, column: 5, scope: !124)
!137 = !DILocation(line: 329, column: 46, scope: !124)
!138 = !DILocation(line: 332, column: 11, scope: !124)
!139 = distinct !DISubprogram(name: "activate_default_if_needed", linkageName: "activate_default_if_needed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !140)
!140 = !{!141, !142, !143, !144, !145, !146, !147}
!141 = !DILocalVariable(name: "has_non_default_ready", scope: !139, file: !1, line: 345, type: !43)
!142 = !DILocalVariable(name: "i", scope: !139, file: !1, line: 346, type: !43)
!143 = !DILocalVariable(name: "len", scope: !139, file: !1, line: 347, type: !43)
!144 = !DILocalVariable(name: "c", scope: !139, file: !1, line: 349, type: !43)
!145 = !DILocalVariable(name: "j", scope: !139, file: !1, line: 365, type: !43)
!146 = !DILocalVariable(name: "c", scope: !139, file: !1, line: 367, type: !43)
!147 = !DILocalVariable(name: "updated", scope: !139, file: !1, line: 372, type: !43)
!148 = !DILocation(line: 343, column: 9, scope: !139)
!149 = !DILocation(line: 345, column: 5, scope: !139)
!150 = !DILocation(line: 345, scope: !139)
!151 = !DILocation(line: 346, column: 5, scope: !139)
!152 = !DILocation(line: 346, scope: !139)
!153 = !DILocation(line: 347, column: 5, scope: !139)
!154 = !DILocation(line: 347, scope: !139)
!155 = !DILocation(line: 348, column: 5, scope: !139)
!156 = !DILocation(line: 349, column: 9, scope: !139)
!157 = !DILocation(line: 349, scope: !139)
!158 = !DILocation(line: 359, column: 11, scope: !139)
!159 = !DILocation(line: 354, column: 50, scope: !139)
!160 = !DILocation(line: 362, column: 9, scope: !139)
!161 = !DILocation(line: 365, column: 5, scope: !139)
!162 = !DILocation(line: 365, scope: !139)
!163 = !DILocation(line: 366, column: 5, scope: !139)
!164 = !DILocation(line: 367, column: 9, scope: !139)
!165 = !DILocation(line: 367, scope: !139)
!166 = !DILocation(line: 381, column: 11, scope: !139)
!167 = !DILocation(line: 374, column: 25, scope: !139)
!168 = !DILocation(line: 372, column: 25, scope: !139)
!169 = !DILocation(line: 372, scope: !139)
!170 = distinct !DISubprogram(name: "select_set_resolve", linkageName: "select_set_resolve", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !171)
!171 = !{!172, !173, !174, !175, !176, !177}
!172 = !DILocalVariable(name: "len", scope: !170, file: !1, line: 395, type: !43)
!173 = !DILocalVariable(name: "target", scope: !170, file: !1, line: 402, type: !43)
!174 = !DILocalVariable(name: "winner", scope: !170, file: !1, line: 407, type: !43)
!175 = !DILocalVariable(name: "i", scope: !170, file: !1, line: 409, type: !43)
!176 = !DILocalVariable(name: "c", scope: !170, file: !1, line: 412, type: !43)
!177 = !DILocalVariable(name: "skipped", scope: !170, file: !1, line: 414, type: !43)
!178 = !DILocation(line: 393, column: 16, scope: !170)
!179 = !DILocation(line: 395, column: 5, scope: !170)
!180 = !DILocation(line: 395, scope: !170)
!181 = !DILocation(line: 397, column: 9, scope: !170)
!182 = !DILocation(line: 400, column: 9, scope: !170)
!183 = !DILocation(line: 402, column: 5, scope: !170)
!184 = !DILocation(line: 402, scope: !170)
!185 = !DILocation(line: 405, column: 16, scope: !170)
!186 = !DILocation(line: 407, column: 5, scope: !170)
!187 = !DILocation(line: 407, scope: !170)
!188 = !DILocation(line: 409, column: 5, scope: !170)
!189 = !DILocation(line: 409, scope: !170)
!190 = !DILocation(line: 410, column: 5, scope: !170)
!191 = !DILocation(line: 420, column: 15, scope: !170)
!192 = !DILocation(line: 421, column: 24, scope: !170)
!193 = !DILocation(line: 422, column: 22, scope: !170)
!194 = !DILocation(line: 423, column: 5, scope: !170)
!195 = !DILocation(line: 412, column: 13, scope: !170)
!196 = !DILocation(line: 412, scope: !170)
!197 = !DILocation(line: 414, column: 17, scope: !170)
!198 = !DILocation(line: 418, column: 11, scope: !170)
!199 = !DILocation(line: 414, scope: !170)
!200 = distinct !DISubprogram(name: "make_result", linkageName: "make_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !201)
!201 = !{!202}
!202 = !DILocalVariable(name: "timed_out", scope: !200, file: !1, line: 429, type: !43)
!203 = !DILocation(line: 429, column: 5, scope: !200)
!204 = !DILocation(line: 429, scope: !200)
!205 = !DILocation(line: 431, column: 47, scope: !200)
!206 = !DILocation(line: 434, column: 5, scope: !200)
!207 = distinct !DISubprogram(name: "empty_result", linkageName: "empty_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!208 = !DILocation(line: 444, column: 5, scope: !207)
!209 = distinct !DISubprogram(name: "select_set_try_poll", linkageName: "select_set_try_poll", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !210)
!210 = !{!211, !212, !213, !214, !215, !216, !217, !218}
!211 = !DILocalVariable(name: "len", scope: !209, file: !1, line: 469, type: !43)
!212 = !DILocalVariable(name: "best_index", scope: !209, file: !1, line: 470, type: !43)
!213 = !DILocalVariable(name: "best_priority", scope: !209, file: !1, line: 471, type: !43)
!214 = !DILocalVariable(name: "found", scope: !209, file: !1, line: 472, type: !43)
!215 = !DILocalVariable(name: "i", scope: !209, file: !1, line: 473, type: !43)
!216 = !DILocalVariable(name: "c", scope: !209, file: !1, line: 475, type: !43)
!217 = !DILocalVariable(name: "replace", scope: !209, file: !1, line: 483, type: !43)
!218 = !DILocalVariable(name: "winning_case", scope: !209, file: !1, line: 506, type: !43)
!219 = !DILocation(line: 461, column: 16, scope: !209)
!220 = !DILocation(line: 465, column: 13, scope: !209)
!221 = !DILocation(line: 469, column: 5, scope: !209)
!222 = !DILocation(line: 469, scope: !209)
!223 = !DILocation(line: 470, column: 5, scope: !209)
!224 = !DILocation(line: 470, scope: !209)
!225 = !DILocation(line: 471, column: 5, scope: !209)
!226 = !DILocation(line: 471, scope: !209)
!227 = !DILocation(line: 472, column: 5, scope: !209)
!228 = !DILocation(line: 472, scope: !209)
!229 = !DILocation(line: 473, column: 5, scope: !209)
!230 = !DILocation(line: 473, scope: !209)
!231 = !DILocation(line: 474, column: 5, scope: !209)
!232 = !DILocation(line: 475, column: 9, scope: !209)
!233 = !DILocation(line: 475, scope: !209)
!234 = !DILocation(line: 502, column: 20, scope: !209)
!235 = !DILocation(line: 494, column: 39, scope: !209)
!236 = !DILocation(line: 500, column: 11, scope: !209)
!237 = !DILocation(line: 479, column: 32, scope: !209)
!238 = !DILocation(line: 480, column: 35, scope: !209)
!239 = !DILocation(line: 481, column: 27, scope: !209)
!240 = !DILocation(line: 483, column: 21, scope: !209)
!241 = !DILocation(line: 483, scope: !209)
!242 = !DILocation(line: 485, column: 33, scope: !209)
!243 = !DILocation(line: 489, column: 37, scope: !209)
!244 = !DILocation(line: 493, column: 36, scope: !209)
!245 = !DILocation(line: 504, column: 9, scope: !209)
!246 = !DILocation(line: 506, column: 5, scope: !209)
!247 = !DILocation(line: 506, scope: !209)
!248 = !DILocation(line: 508, column: 5, scope: !209)
!249 = distinct !DISubprogram(name: "select_set_cancel", linkageName: "select_set_cancel", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !250)
!250 = !{!251, !252, !253, !254}
!251 = !DILocalVariable(name: "i", scope: !249, file: !1, line: 520, type: !43)
!252 = !DILocalVariable(name: "len", scope: !249, file: !1, line: 521, type: !43)
!253 = !DILocalVariable(name: "c", scope: !249, file: !1, line: 523, type: !43)
!254 = !DILocalVariable(name: "skipped", scope: !249, file: !1, line: 525, type: !43)
!255 = !DILocation(line: 518, column: 16, scope: !249)
!256 = !DILocation(line: 520, column: 5, scope: !249)
!257 = !DILocation(line: 520, scope: !249)
!258 = !DILocation(line: 521, column: 5, scope: !249)
!259 = !DILocation(line: 521, scope: !249)
!260 = !DILocation(line: 522, column: 5, scope: !249)
!261 = !DILocation(line: 523, column: 9, scope: !249)
!262 = !DILocation(line: 523, scope: !249)
!263 = !DILocation(line: 530, column: 15, scope: !249)
!264 = !DILocation(line: 531, column: 5, scope: !249)
!265 = !DILocation(line: 525, column: 13, scope: !249)
!266 = !DILocation(line: 525, scope: !249)
!267 = !DILocation(line: 528, column: 11, scope: !249)
!268 = distinct !DISubprogram(name: "select_set_is_done", linkageName: "select_set_is_done", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!269 = !DILocation(line: 540, column: 16, scope: !268)
!270 = !DILocation(line: 538, column: 35, scope: !268)
!271 = !DILocation(line: 539, column: 36, scope: !268)
!272 = !DILocation(line: 547, column: 5, scope: !96)
!273 = !DILocation(line: 547, scope: !96)
!274 = !DILocation(line: 549, column: 9, scope: !96)
!275 = !DILocation(line: 552, column: 9, scope: !96)
!276 = distinct !DISubprogram(name: "select_set_summary", linkageName: "select_set_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !277)
!277 = !{!278, !279, !280}
!278 = !DILocalVariable(name: "sname", scope: !276, file: !1, line: 564, type: !43)
!279 = !DILocalVariable(name: "count", scope: !276, file: !1, line: 565, type: !43)
!280 = !DILocalVariable(name: "ready", scope: !276, file: !1, line: 566, type: !43)
!281 = !DILocation(line: 564, column: 5, scope: !276)
!282 = !DILocation(line: 564, scope: !276)
!283 = !DILocation(line: 565, column: 5, scope: !276)
!284 = !DILocation(line: 565, scope: !276)
!285 = !DILocation(line: 566, column: 5, scope: !276)
!286 = !DILocation(line: 566, scope: !276)
!287 = !DILocation(line: 567, column: 5, scope: !276)
