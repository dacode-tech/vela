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

define i64 @SelectCase.__field_get_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @SelectCase.__field_set_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SelectCase.__field_get_channel_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %channel_id = load i64, ptr %f.ptr, align 8
  ret i64 %channel_id
}

define i64 @SelectCase.__field_set_channel_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SelectCase.__field_get_state(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %state = load i64, ptr %f.ptr, align 8
  ret i64 %state
}

define i64 @SelectCase.__field_set_state(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SelectCase.__field_get_priority(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %priority = load i64, ptr %f.ptr, align 8
  ret i64 %priority
}

define i64 @SelectCase.__field_set_priority(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SelectCase.__field_get_timeout_ns(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %timeout_ns = load i64, ptr %f.ptr, align 8
  ret i64 %timeout_ns
}

define i64 @SelectCase.__field_set_timeout_ns(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SelectCase.__field_get_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @SelectCase.__field_set_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SelectCase.__field_get_has_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %has_value = load i64, ptr %f.ptr, align 8
  ret i64 %has_value
}

define i64 @SelectCase.__field_set_has_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SelectResult.__field_get_case_index(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %case_index = load i64, ptr %f.ptr, align 8
  ret i64 %case_index
}

define i64 @SelectResult.__field_set_case_index(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SelectResult.__field_get_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @SelectResult.__field_set_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SelectResult.__field_get_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @SelectResult.__field_set_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SelectResult.__field_get_has_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %has_value = load i64, ptr %f.ptr, align 8
  ret i64 %has_value
}

define i64 @SelectResult.__field_set_has_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SelectResult.__field_get_timed_out(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %timed_out = load i64, ptr %f.ptr, align 8
  ret i64 %timed_out
}

define i64 @SelectResult.__field_set_timed_out(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SelectSet.__field_get_cases(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %cases = load i64, ptr %f.ptr, align 8
  ret i64 %cases
}

define i64 @SelectSet.__field_set_cases(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SelectSet.__field_get_state(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %state = load i64, ptr %f.ptr, align 8
  ret i64 %state
}

define i64 @SelectSet.__field_set_state(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SelectSet.__field_get_resolved_index(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %resolved_index = load i64, ptr %f.ptr, align 8
  ret i64 %resolved_index
}

define i64 @SelectSet.__field_set_resolved_index(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SelectSet.__field_get_has_resolved(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %has_resolved = load i64, ptr %f.ptr, align 8
  ret i64 %has_resolved
}

define i64 @SelectSet.__field_set_has_resolved(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SelectSet.__field_get_poll_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %poll_count = load i64, ptr %f.ptr, align 8
  ret i64 %poll_count
}

define i64 @SelectSet.__field_set_poll_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SelectSet.__field_get_max_polls(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %max_polls = load i64, ptr %f.ptr, align 8
  ret i64 %max_polls
}

define i64 @SelectSet.__field_set_max_polls(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SelectSet.__field_get_randomize_order(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %randomize_order = load i64, ptr %f.ptr, align 8
  ret i64 %randomize_order
}

define i64 @SelectSet.__field_set_randomize_order(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @select_case_kind_name(i64 %0) !dbg !2 {
entry:
  %kind = alloca i64, align 8
  store i64 %0, ptr %kind, align 8
  %kind1 = load i64, ptr %kind, align 8, !tbaa !5
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %kind1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !9
  ret i64 %match.val, !dbg !9

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !10

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !10
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !10

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !11

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !11
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !11

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !12

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !12
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !12

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !9
}

define i64 @select_case_state_name(i64 %0) !dbg !13 {
entry:
  %st = alloca i64, align 8, !dbg !9
  store i64 %0, ptr %st, align 8, !dbg !9
  %st1 = load i64, ptr %st, align 8, !dbg !9, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !9
  store i64 0, ptr %match.res, align 8, !dbg !9
  %tag = and i64 %st1, 255, !dbg !9
  %match.cmp = icmp eq i64 %tag, 0, !dbg !9
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !9

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !14
  ret i64 %match.val, !dbg !14

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !15

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !15
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !15

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !16

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !16
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !16

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !17

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !17
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !17

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !14
}

define i64 @select_state_name(i64 %0) !dbg !18 {
entry:
  %st = alloca i64, align 8, !dbg !14
  store i64 %0, ptr %st, align 8, !dbg !14
  %st1 = load i64, ptr %st, align 8, !dbg !14, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !14
  store i64 0, ptr %match.res, align 8, !dbg !14
  %tag = and i64 %st1, 255, !dbg !14
  %match.cmp = icmp eq i64 %tag, 0, !dbg !14
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !14

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !19
  ret i64 %match.val, !dbg !19

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !20

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !20
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !20

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !21

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !21
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !21

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !22

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !22
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !22

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !19
}

define i64 @new_select_case(i64 %0, i64 %1) !dbg !23 {
entry:
  %kind = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %kind, align 8, !dbg !19
  %channel_id = alloca i64, align 8, !dbg !19
  store i64 %1, ptr %channel_id, align 8, !dbg !19
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !24
  %kind1 = load i64, ptr %kind, align 8, !dbg !24, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !24
  store i64 %kind1, ptr %field, align 8, !dbg !24
  %channel_id2 = load i64, ptr %channel_id, align 8, !dbg !24, !tbaa !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !24
  store i64 %channel_id2, ptr %field3, align 8, !dbg !24
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !24
  store i64 0, ptr %field4, align 8, !dbg !24
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !24
  store i64 1000, ptr %field5, align 8, !dbg !24
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !24
  store i64 0, ptr %field6, align 8, !dbg !24
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !24
  store i64 0, ptr %field7, align 8, !dbg !24
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !24
  store i64 0, ptr %field8, align 8, !dbg !24
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !24
  ret i64 %struct.i64, !dbg !24
}

declare noalias ptr @malloc(i32)

define i64 @select_case_set_timeout(i64 %0, i64 %1) !dbg !25 {
entry:
  %c = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %c, align 8, !dbg !24
  %ns = alloca i64, align 8, !dbg !24
  store i64 %1, ptr %ns, align 8, !dbg !24
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !26
  %c1 = load i64, ptr %c, align 8, !dbg !26, !tbaa !5
  %s.ptr = inttoptr i64 %c1 to ptr, !dbg !26
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !26
  %kind = load i64, ptr %field, align 8, !dbg !26
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !26
  store i64 %kind, ptr %field2, align 8, !dbg !26
  %c3 = load i64, ptr %c, align 8, !dbg !26, !tbaa !5
  %s.ptr4 = inttoptr i64 %c3 to ptr, !dbg !26
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !26
  %channel_id = load i64, ptr %field5, align 8, !dbg !26
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !26
  store i64 %channel_id, ptr %field6, align 8, !dbg !26
  %c7 = load i64, ptr %c, align 8, !dbg !26, !tbaa !5
  %s.ptr8 = inttoptr i64 %c7 to ptr, !dbg !26
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !26
  %state = load i64, ptr %field9, align 8, !dbg !26
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !26
  store i64 %state, ptr %field10, align 8, !dbg !26
  %c11 = load i64, ptr %c, align 8, !dbg !26, !tbaa !5
  %s.ptr12 = inttoptr i64 %c11 to ptr, !dbg !26
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !26
  %priority = load i64, ptr %field13, align 8, !dbg !26
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !26
  store i64 %priority, ptr %field14, align 8, !dbg !26
  %ns15 = load i64, ptr %ns, align 8, !dbg !26, !tbaa !5
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !26
  store i64 %ns15, ptr %field16, align 8, !dbg !26
  %c17 = load i64, ptr %c, align 8, !dbg !26, !tbaa !5
  %s.ptr18 = inttoptr i64 %c17 to ptr, !dbg !26
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 5, !dbg !26
  %value = load i64, ptr %field19, align 8, !dbg !26
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !26
  store i64 %value, ptr %field20, align 8, !dbg !26
  %c21 = load i64, ptr %c, align 8, !dbg !26, !tbaa !5
  %s.ptr22 = inttoptr i64 %c21 to ptr, !dbg !26
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 6, !dbg !26
  %has_value = load i64, ptr %field23, align 8, !dbg !26
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !26
  store i64 %has_value, ptr %field24, align 8, !dbg !26
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !26
  ret i64 %struct.i64, !dbg !26
}

define i64 @select_case_set_value(i64 %0, i64 %1) !dbg !27 {
entry:
  %c = alloca i64, align 8, !dbg !26
  store i64 %0, ptr %c, align 8, !dbg !26
  %val = alloca i64, align 8, !dbg !26
  store i64 %1, ptr %val, align 8, !dbg !26
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !28
  %c1 = load i64, ptr %c, align 8, !dbg !28, !tbaa !5
  %s.ptr = inttoptr i64 %c1 to ptr, !dbg !28
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !28
  %kind = load i64, ptr %field, align 8, !dbg !28
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !28
  store i64 %kind, ptr %field2, align 8, !dbg !28
  %c3 = load i64, ptr %c, align 8, !dbg !28, !tbaa !5
  %s.ptr4 = inttoptr i64 %c3 to ptr, !dbg !28
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !28
  %channel_id = load i64, ptr %field5, align 8, !dbg !28
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !28
  store i64 %channel_id, ptr %field6, align 8, !dbg !28
  %c7 = load i64, ptr %c, align 8, !dbg !28, !tbaa !5
  %s.ptr8 = inttoptr i64 %c7 to ptr, !dbg !28
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !28
  %state = load i64, ptr %field9, align 8, !dbg !28
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !28
  store i64 %state, ptr %field10, align 8, !dbg !28
  %c11 = load i64, ptr %c, align 8, !dbg !28, !tbaa !5
  %s.ptr12 = inttoptr i64 %c11 to ptr, !dbg !28
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !28
  %priority = load i64, ptr %field13, align 8, !dbg !28
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !28
  store i64 %priority, ptr %field14, align 8, !dbg !28
  %c15 = load i64, ptr %c, align 8, !dbg !28, !tbaa !5
  %s.ptr16 = inttoptr i64 %c15 to ptr, !dbg !28
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 4, !dbg !28
  %timeout_ns = load i64, ptr %field17, align 8, !dbg !28
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !28
  store i64 %timeout_ns, ptr %field18, align 8, !dbg !28
  %val19 = load i64, ptr %val, align 8, !dbg !28, !tbaa !5
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !28
  store i64 %val19, ptr %field20, align 8, !dbg !28
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !28
  store i64 1, ptr %field21, align 8, !dbg !28
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !28
  ret i64 %struct.i64, !dbg !28
}

define internal i64 @case_with_state(i64 %0, i64 %1) !dbg !29 {
entry:
  %c = alloca i64, align 8, !dbg !28
  store i64 %0, ptr %c, align 8, !dbg !28
  %new_state = alloca i64, align 8, !dbg !28
  store i64 %1, ptr %new_state, align 8, !dbg !28
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !30
  %c1 = load i64, ptr %c, align 8, !dbg !30, !tbaa !5
  %s.ptr = inttoptr i64 %c1 to ptr, !dbg !30
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !30
  %kind = load i64, ptr %field, align 8, !dbg !30
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !30
  store i64 %kind, ptr %field2, align 8, !dbg !30
  %c3 = load i64, ptr %c, align 8, !dbg !30, !tbaa !5
  %s.ptr4 = inttoptr i64 %c3 to ptr, !dbg !30
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !30
  %channel_id = load i64, ptr %field5, align 8, !dbg !30
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !30
  store i64 %channel_id, ptr %field6, align 8, !dbg !30
  %new_state7 = load i64, ptr %new_state, align 8, !dbg !30, !tbaa !5
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !30
  store i64 %new_state7, ptr %field8, align 8, !dbg !30
  %c9 = load i64, ptr %c, align 8, !dbg !30, !tbaa !5
  %s.ptr10 = inttoptr i64 %c9 to ptr, !dbg !30
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 3, !dbg !30
  %priority = load i64, ptr %field11, align 8, !dbg !30
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !30
  store i64 %priority, ptr %field12, align 8, !dbg !30
  %c13 = load i64, ptr %c, align 8, !dbg !30, !tbaa !5
  %s.ptr14 = inttoptr i64 %c13 to ptr, !dbg !30
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 4, !dbg !30
  %timeout_ns = load i64, ptr %field15, align 8, !dbg !30
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !30
  store i64 %timeout_ns, ptr %field16, align 8, !dbg !30
  %c17 = load i64, ptr %c, align 8, !dbg !30, !tbaa !5
  %s.ptr18 = inttoptr i64 %c17 to ptr, !dbg !30
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 5, !dbg !30
  %value = load i64, ptr %field19, align 8, !dbg !30
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !30
  store i64 %value, ptr %field20, align 8, !dbg !30
  %c21 = load i64, ptr %c, align 8, !dbg !30, !tbaa !5
  %s.ptr22 = inttoptr i64 %c21 to ptr, !dbg !30
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 6, !dbg !30
  %has_value = load i64, ptr %field23, align 8, !dbg !30
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !30
  store i64 %has_value, ptr %field24, align 8, !dbg !30
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !30
  ret i64 %struct.i64, !dbg !30
}

define i64 @select_case_is_terminal(i64 %0) !dbg !31 {
entry:
  %c = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %c, align 8, !dbg !30
  %c1 = load i64, ptr %c, align 8, !dbg !30, !tbaa !5
  %s.ptr = inttoptr i64 %c1 to ptr, !dbg !30
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !30
  %state = load i64, ptr %field, align 8, !dbg !30
  %match.res = alloca i64, align 8, !dbg !30
  store i64 0, ptr %match.res, align 8, !dbg !30
  %tag = and i64 %state, 255, !dbg !30
  %match.cmp = icmp eq i64 %tag, 2, !dbg !30
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !30

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !32
  ret i64 %match.val, !dbg !32

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !33

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 3, !dbg !33
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !33

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !34

match.next4:                                      ; preds = %match.next
  br label %match.arm5, !dbg !34

match.arm5:                                       ; preds = %match.next4
  ret i64 0, !dbg !32
}

define i64 @select_case_mark_ready(i64 %0) !dbg !35 {
entry:
  %c = alloca i64, align 8, !dbg !32
  store i64 %0, ptr %c, align 8, !dbg !32
  %c1 = load i64, ptr %c, align 8, !dbg !32, !tbaa !5
  %s.ptr = inttoptr i64 %c1 to ptr, !dbg !32
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !32
  %state = load i64, ptr %field, align 8, !dbg !32
  %match.res = alloca i64, align 8, !dbg !32
  store i64 0, ptr %match.res, align 8, !dbg !32
  %tag = and i64 %state, 255, !dbg !32
  %match.cmp = icmp eq i64 %tag, 0, !dbg !32
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !32

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !36
  ret i64 %match.val, !dbg !36

match.arm:                                        ; preds = %entry
  %c2 = load i64, ptr %c, align 8, !dbg !37, !tbaa !5
  %call = call i64 @case_with_state(i64 %c2, i64 1), !dbg !37
  ret i64 %call, !dbg !37

match.next:                                       ; preds = %entry
  br label %match.arm3, !dbg !37

match.arm3:                                       ; preds = %match.next
  %c4 = load i64, ptr %c, align 8, !dbg !36, !tbaa !5
  ret i64 %c4, !dbg !36
}

define i64 @select_case_mark_completed(i64 %0) !dbg !38 {
entry:
  %c = alloca i64, align 8, !dbg !36
  store i64 %0, ptr %c, align 8, !dbg !36
  %c1 = load i64, ptr %c, align 8, !dbg !36, !tbaa !5
  %s.ptr = inttoptr i64 %c1 to ptr, !dbg !36
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !36
  %state = load i64, ptr %field, align 8, !dbg !36
  %match.res = alloca i64, align 8, !dbg !36
  store i64 0, ptr %match.res, align 8, !dbg !36
  %tag = and i64 %state, 255, !dbg !36
  %match.cmp = icmp eq i64 %tag, 1, !dbg !36
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !36

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !39
  ret i64 %match.val, !dbg !39

match.arm:                                        ; preds = %entry
  %c2 = load i64, ptr %c, align 8, !dbg !40, !tbaa !5
  %call = call i64 @case_with_state(i64 %c2, i64 2), !dbg !40
  ret i64 %call, !dbg !40

match.next:                                       ; preds = %entry
  br label %match.arm3, !dbg !40

match.arm3:                                       ; preds = %match.next
  %c4 = load i64, ptr %c, align 8, !dbg !39, !tbaa !5
  ret i64 %c4, !dbg !39
}

define i64 @select_case_mark_skipped(i64 %0) !dbg !41 {
entry:
  %c = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %c, align 8, !dbg !39
  %c1 = load i64, ptr %c, align 8, !dbg !39, !tbaa !5
  %call = call i64 @select_case_is_terminal(i64 %c1), !dbg !39
  %cond = trunc i64 %call to i1, !dbg !39
  br i1 %cond, label %then, label %else, !dbg !39

then:                                             ; preds = %entry
  %c2 = load i64, ptr %c, align 8, !dbg !42, !tbaa !5
  ret i64 %c2, !dbg !42

else:                                             ; preds = %entry
  br label %merge, !dbg !42

merge:                                            ; preds = %else
  %c3 = load i64, ptr %c, align 8, !dbg !43, !tbaa !5
  %call4 = call i64 @case_with_state(i64 %c3, i64 3), !dbg !43
  ret i64 %call4, !dbg !43
}

define internal i64 @rebuild_case_at(i64 %0, i64 %1, i64 %2) !dbg !44 {
entry:
  %set = alloca i64, align 8, !dbg !43
  store i64 %0, ptr %set, align 8, !dbg !43
  %index = alloca i64, align 8, !dbg !43
  store i64 %1, ptr %index, align 8, !dbg !43
  %new_case = alloca i64, align 8, !dbg !43
  store i64 %2, ptr %new_case, align 8, !dbg !43
  %result = alloca i64, align 8, !dbg !50
  %call = call i64 @List.new(), !dbg !50
  store i64 %call, ptr %result, align 8, !dbg !50, !tbaa !5
    #dbg_declare(ptr %result, !46, !DIExpression(), !51)
  %i = alloca i64, align 8, !dbg !52
  store i64 0, ptr %i, align 8, !dbg !52, !tbaa !5
    #dbg_declare(ptr %i, !48, !DIExpression(), !53)
  %set1 = load i64, ptr %set, align 8, !dbg !54, !tbaa !5
  %s.ptr = inttoptr i64 %set1 to ptr, !dbg !54
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !54
  %cases = load i64, ptr %field, align 8, !dbg !54
  %call2 = call i64 @List.len(i64 %cases), !dbg !54
  %len = alloca i64, align 8, !dbg !54
  store i64 %call2, ptr %len, align 8, !dbg !54
    #dbg_declare(ptr %len, !49, !DIExpression(), !55)
  br label %while.cond, !dbg !56

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !56, !tbaa !5
  %lt = icmp slt i64 %i3, %call2, !dbg !56
  %lt.i64 = zext i1 %lt to i64, !dbg !56
  %cond = trunc i64 %lt.i64 to i1, !dbg !56
  br i1 %cond, label %while.body, label %while.end, !dbg !56

while.body:                                       ; preds = %while.cond
  %i4 = load i64, ptr %i, align 8, !dbg !56, !tbaa !5
  %index5 = load i64, ptr %index, align 8, !dbg !56, !tbaa !5
  %eq = icmp eq i64 %i4, %index5, !dbg !56
  %eq.i64 = zext i1 %eq to i64, !dbg !56
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !56
  br i1 %cond6, label %then, label %else, !dbg !56

while.end:                                        ; preds = %while.cond
  %result18 = load i64, ptr %result, align 8, !dbg !57, !tbaa !5
  %set19 = load i64, ptr %set, align 8, !dbg !57, !tbaa !5
  %s.ptr20 = inttoptr i64 %set19 to ptr, !dbg !57
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 0, !dbg !57
  store i64 %result18, ptr %field21, align 8, !dbg !57
  ret i64 %result18, !dbg !57

then:                                             ; preds = %while.body
  %result7 = load i64, ptr %result, align 8, !dbg !56, !tbaa !5
  %new_case8 = load i64, ptr %new_case, align 8, !dbg !56, !tbaa !5
  %call9 = call i64 @List.push(i64 %result7, i64 %new_case8), !dbg !56
  br label %merge, !dbg !56

else:                                             ; preds = %while.body
  %result10 = load i64, ptr %result, align 8, !dbg !56, !tbaa !5
  %set11 = load i64, ptr %set, align 8, !dbg !56, !tbaa !5
  %s.ptr12 = inttoptr i64 %set11 to ptr, !dbg !56
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !56
  %cases14 = load i64, ptr %field13, align 8, !dbg !56
  %i15 = load i64, ptr %i, align 8, !dbg !56, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %cases14, i64 %i15), !dbg !56
  %call16 = call i64 @List.push(i64 %result10, i64 %tget), !dbg !56
  br label %merge, !dbg !56

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call9, %then ], [ %call16, %else ], !dbg !56
  %i17 = load i64, ptr %i, align 8, !dbg !58, !tbaa !5
  %add = add i64 %i17, 1, !dbg !58
  store i64 %add, ptr %i, align 8, !dbg !58, !tbaa !5
  br label %while.cond, !dbg !58
}

declare i64 @List.new()

declare i64 @List.len(i64)

declare i64 @List.push(i64, i64)

declare i64 @__typed_list_get_8(i64, i64)

define i64 @new_select_set() !dbg !59 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !60
  %call = call i64 @List.new(), !dbg !60
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !60
  store i64 %call, ptr %field, align 8, !dbg !60
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !60
  store i64 0, ptr %field1, align 8, !dbg !60
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !60
  store i64 0, ptr %field2, align 8, !dbg !60
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !60
  store i64 0, ptr %field3, align 8, !dbg !60
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !60
  store i64 0, ptr %field4, align 8, !dbg !60
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !60
  store i64 0, ptr %field5, align 8, !dbg !60
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !60
  store i64 0, ptr %field6, align 8, !dbg !60
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !60
  ret i64 %struct.i64, !dbg !60
}

define i64 @select_set_add_case(i64 %0, i64 %1) !dbg !61 {
entry:
  %set = alloca i64, align 8, !dbg !60
  store i64 %0, ptr %set, align 8, !dbg !60
  %c = alloca i64, align 8, !dbg !60
  store i64 %1, ptr %c, align 8, !dbg !60
  %set1 = load i64, ptr %set, align 8, !dbg !60, !tbaa !5
  %s.ptr = inttoptr i64 %set1 to ptr, !dbg !60
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !60
  %state = load i64, ptr %field, align 8, !dbg !60
  %match.res = alloca i64, align 8, !dbg !60
  store i64 0, ptr %match.res, align 8, !dbg !60
  %tag = and i64 %state, 255, !dbg !60
  %match.cmp = icmp eq i64 %tag, 0, !dbg !60
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !60

match.end:                                        ; preds = %match.arm6, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !60
  ret i64 %match.val, !dbg !60

match.arm:                                        ; preds = %entry
  %set2 = load i64, ptr %set, align 8, !dbg !60, !tbaa !5
  %s.ptr3 = inttoptr i64 %set2 to ptr, !dbg !60
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !60
  %cases = load i64, ptr %field4, align 8, !dbg !60
  %c5 = load i64, ptr %c, align 8, !dbg !60, !tbaa !5
  %call = call i64 @List.push(i64 %cases, i64 %c5), !dbg !60
  store i64 %call, ptr %match.res, align 8, !dbg !60
  br label %match.end, !dbg !60

match.next:                                       ; preds = %entry
  br label %match.arm6, !dbg !60

match.arm6:                                       ; preds = %match.next
  br label %match.end, !dbg !60
}

define i64 @select_set_add_new_case(i64 %0, i64 %1, i64 %2) !dbg !62 {
entry:
  %set = alloca i64, align 8, !dbg !60
  store i64 %0, ptr %set, align 8, !dbg !60
  %kind = alloca i64, align 8, !dbg !60
  store i64 %1, ptr %kind, align 8, !dbg !60
  %channel_id = alloca i64, align 8, !dbg !60
  store i64 %2, ptr %channel_id, align 8, !dbg !60
  %set1 = load i64, ptr %set, align 8, !dbg !60, !tbaa !5
  %kind2 = load i64, ptr %kind, align 8, !dbg !60, !tbaa !5
  %channel_id3 = load i64, ptr %channel_id, align 8, !dbg !60, !tbaa !5
  %call = call i64 @new_select_case(i64 %kind2, i64 %channel_id3), !dbg !60
  %call4 = call i64 @select_set_add_case(i64 %set1, i64 %call), !dbg !60
  ret i64 %call4, !dbg !60
}

define internal i64 @select_set_has_index(i64 %0, i64 %1) !dbg !63 {
entry:
  %set = alloca i64, align 8, !dbg !60
  store i64 %0, ptr %set, align 8, !dbg !60
  %index = alloca i64, align 8, !dbg !60
  store i64 %1, ptr %index, align 8, !dbg !60
  %index1 = load i64, ptr %index, align 8, !dbg !60, !tbaa !5
  %lt = icmp slt i64 %index1, 0, !dbg !60
  %lt.i64 = zext i1 %lt to i64, !dbg !60
  %cond = trunc i64 %lt.i64 to i1, !dbg !60
  br i1 %cond, label %then, label %else, !dbg !60

then:                                             ; preds = %entry
  ret i64 0, !dbg !66

else:                                             ; preds = %entry
  br label %merge, !dbg !66

merge:                                            ; preds = %else
  %set2 = load i64, ptr %set, align 8, !dbg !67, !tbaa !5
  %s.ptr = inttoptr i64 %set2 to ptr, !dbg !67
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !67
  %cases = load i64, ptr %field, align 8, !dbg !67
  %call = call i64 @List.len(i64 %cases), !dbg !67
  %len = alloca i64, align 8, !dbg !67
  store i64 %call, ptr %len, align 8, !dbg !67
    #dbg_declare(ptr %len, !65, !DIExpression(), !68)
  %index3 = load i64, ptr %index, align 8, !dbg !67, !tbaa !5
  %ge = icmp sge i64 %index3, %call, !dbg !67
  %ge.i64 = zext i1 %ge to i64, !dbg !67
  %cond4 = trunc i64 %ge.i64 to i1, !dbg !67
  br i1 %cond4, label %then5, label %else6, !dbg !67

then5:                                            ; preds = %merge
  ret i64 0, !dbg !69

else6:                                            ; preds = %merge
  br label %merge7, !dbg !69

merge7:                                           ; preds = %else6
  ret i64 1, !dbg !70
}

define i64 @select_set_case_set_timeout(i64 %0, i64 %1, i64 %2) !dbg !71 {
entry:
  %set = alloca i64, align 8, !dbg !70
  store i64 %0, ptr %set, align 8, !dbg !70
  %index = alloca i64, align 8, !dbg !70
  store i64 %1, ptr %index, align 8, !dbg !70
  %ns = alloca i64, align 8, !dbg !70
  store i64 %2, ptr %ns, align 8, !dbg !70
  %set1 = load i64, ptr %set, align 8, !dbg !70, !tbaa !5
  %index2 = load i64, ptr %index, align 8, !dbg !70, !tbaa !5
  %call = call i64 @select_set_has_index(i64 %set1, i64 %index2), !dbg !70
  %not.cmp = icmp eq i64 %call, 0, !dbg !70
  %not = zext i1 %not.cmp to i64, !dbg !70
  %cond = trunc i64 %not to i1, !dbg !70
  br i1 %cond, label %then, label %else, !dbg !70

then:                                             ; preds = %entry
  ret i64 0, !dbg !74

else:                                             ; preds = %entry
  br label %merge, !dbg !74

merge:                                            ; preds = %else
  %set3 = load i64, ptr %set, align 8, !dbg !75, !tbaa !5
  %s.ptr = inttoptr i64 %set3 to ptr, !dbg !75
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !75
  %cases = load i64, ptr %field, align 8, !dbg !75
  %index4 = load i64, ptr %index, align 8, !dbg !75, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %cases, i64 %index4), !dbg !75
  %ns5 = load i64, ptr %ns, align 8, !dbg !75, !tbaa !5
  %call6 = call i64 @select_case_set_timeout(i64 %tget, i64 %ns5), !dbg !75
  %updated = alloca i64, align 8, !dbg !75
  store i64 %call6, ptr %updated, align 8, !dbg !75
    #dbg_declare(ptr %updated, !73, !DIExpression(), !76)
  %set7 = load i64, ptr %set, align 8, !dbg !75, !tbaa !5
  %index8 = load i64, ptr %index, align 8, !dbg !75, !tbaa !5
  %call9 = call i64 @rebuild_case_at(i64 %set7, i64 %index8, i64 %call6), !dbg !75
  ret i64 1, !dbg !77
}

define i64 @select_set_case_set_value(i64 %0, i64 %1, i64 %2) !dbg !78 {
entry:
  %set = alloca i64, align 8, !dbg !77
  store i64 %0, ptr %set, align 8, !dbg !77
  %index = alloca i64, align 8, !dbg !77
  store i64 %1, ptr %index, align 8, !dbg !77
  %val = alloca i64, align 8, !dbg !77
  store i64 %2, ptr %val, align 8, !dbg !77
  %set1 = load i64, ptr %set, align 8, !dbg !77, !tbaa !5
  %index2 = load i64, ptr %index, align 8, !dbg !77, !tbaa !5
  %call = call i64 @select_set_has_index(i64 %set1, i64 %index2), !dbg !77
  %not.cmp = icmp eq i64 %call, 0, !dbg !77
  %not = zext i1 %not.cmp to i64, !dbg !77
  %cond = trunc i64 %not to i1, !dbg !77
  br i1 %cond, label %then, label %else, !dbg !77

then:                                             ; preds = %entry
  ret i64 0, !dbg !81

else:                                             ; preds = %entry
  br label %merge, !dbg !81

merge:                                            ; preds = %else
  %set3 = load i64, ptr %set, align 8, !dbg !82, !tbaa !5
  %s.ptr = inttoptr i64 %set3 to ptr, !dbg !82
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !82
  %cases = load i64, ptr %field, align 8, !dbg !82
  %index4 = load i64, ptr %index, align 8, !dbg !82, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %cases, i64 %index4), !dbg !82
  %val5 = load i64, ptr %val, align 8, !dbg !82, !tbaa !5
  %call6 = call i64 @select_case_set_value(i64 %tget, i64 %val5), !dbg !82
  %updated = alloca i64, align 8, !dbg !82
  store i64 %call6, ptr %updated, align 8, !dbg !82
    #dbg_declare(ptr %updated, !80, !DIExpression(), !83)
  %set7 = load i64, ptr %set, align 8, !dbg !82, !tbaa !5
  %index8 = load i64, ptr %index, align 8, !dbg !82, !tbaa !5
  %call9 = call i64 @rebuild_case_at(i64 %set7, i64 %index8, i64 %call6), !dbg !82
  ret i64 1, !dbg !84
}

define i64 @select_set_case_mark_ready(i64 %0, i64 %1) !dbg !85 {
entry:
  %set = alloca i64, align 8, !dbg !84
  store i64 %0, ptr %set, align 8, !dbg !84
  %index = alloca i64, align 8, !dbg !84
  store i64 %1, ptr %index, align 8, !dbg !84
  %set1 = load i64, ptr %set, align 8, !dbg !84, !tbaa !5
  %index2 = load i64, ptr %index, align 8, !dbg !84, !tbaa !5
  %call = call i64 @select_set_has_index(i64 %set1, i64 %index2), !dbg !84
  %not.cmp = icmp eq i64 %call, 0, !dbg !84
  %not = zext i1 %not.cmp to i64, !dbg !84
  %cond = trunc i64 %not to i1, !dbg !84
  br i1 %cond, label %then, label %else, !dbg !84

then:                                             ; preds = %entry
  ret i64 0, !dbg !88

else:                                             ; preds = %entry
  br label %merge, !dbg !88

merge:                                            ; preds = %else
  %set3 = load i64, ptr %set, align 8, !dbg !89, !tbaa !5
  %s.ptr = inttoptr i64 %set3 to ptr, !dbg !89
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !89
  %cases = load i64, ptr %field, align 8, !dbg !89
  %index4 = load i64, ptr %index, align 8, !dbg !89, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %cases, i64 %index4), !dbg !89
  %call5 = call i64 @select_case_mark_ready(i64 %tget), !dbg !89
  %updated = alloca i64, align 8, !dbg !89
  store i64 %call5, ptr %updated, align 8, !dbg !89
    #dbg_declare(ptr %updated, !87, !DIExpression(), !90)
  %set6 = load i64, ptr %set, align 8, !dbg !89, !tbaa !5
  %index7 = load i64, ptr %index, align 8, !dbg !89, !tbaa !5
  %call8 = call i64 @rebuild_case_at(i64 %set6, i64 %index7, i64 %call5), !dbg !89
  ret i64 1, !dbg !91
}

define i64 @select_set_case_summary_at(i64 %0, i64 %1) !dbg !92 {
entry:
  %set = alloca i64, align 8, !dbg !91
  store i64 %0, ptr %set, align 8, !dbg !91
  %index = alloca i64, align 8, !dbg !91
  store i64 %1, ptr %index, align 8, !dbg !91
  %set1 = load i64, ptr %set, align 8, !dbg !91, !tbaa !5
  %index2 = load i64, ptr %index, align 8, !dbg !91, !tbaa !5
  %call = call i64 @select_set_has_index(i64 %set1, i64 %index2), !dbg !91
  %not.cmp = icmp eq i64 %call, 0, !dbg !91
  %not = zext i1 %not.cmp to i64, !dbg !91
  %cond = trunc i64 %not to i1, !dbg !91
  br i1 %cond, label %then, label %else, !dbg !91

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !93

else:                                             ; preds = %entry
  br label %merge, !dbg !93

merge:                                            ; preds = %else
  %set3 = load i64, ptr %set, align 8, !dbg !94, !tbaa !5
  %s.ptr = inttoptr i64 %set3 to ptr, !dbg !94
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !94
  %cases = load i64, ptr %field, align 8, !dbg !94
  %index4 = load i64, ptr %index, align 8, !dbg !94, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %cases, i64 %index4), !dbg !94
  %call5 = call i64 @select_case_summary(i64 %tget), !dbg !94
  ret i64 %call5, !dbg !94
}

define i64 @select_case_summary(i64 %0) !dbg !95 {
entry:
  %c = alloca i64, align 8, !dbg !99
  store i64 %0, ptr %c, align 8, !dbg !99
  %c1 = load i64, ptr %c, align 8, !dbg !103, !tbaa !5
  %s.ptr = inttoptr i64 %c1 to ptr, !dbg !103
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !103
  %kind = load i64, ptr %field, align 8, !dbg !103
  %call = call i64 @select_case_kind_name(i64 %kind), !dbg !103
  %kname = alloca i64, align 8, !dbg !103
  store i64 %call, ptr %kname, align 8, !dbg !103
    #dbg_declare(ptr %kname, !97, !DIExpression(), !104)
  %c2 = load i64, ptr %c, align 8, !dbg !105, !tbaa !5
  %s.ptr3 = inttoptr i64 %c2 to ptr, !dbg !105
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !105
  %state = load i64, ptr %field4, align 8, !dbg !105
  %call5 = call i64 @select_case_state_name(i64 %state), !dbg !105
  %sname = alloca i64, align 8, !dbg !105
  store i64 %call5, ptr %sname, align 8, !dbg !105
    #dbg_declare(ptr %sname, !98, !DIExpression(), !106)
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), i64 %call), !dbg !107
  %concat6 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !107
  %c7 = load i64, ptr %c, align 8, !dbg !107, !tbaa !5
  %s.ptr8 = inttoptr i64 %c7 to ptr, !dbg !107
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !107
  %channel_id = load i64, ptr %field9, align 8, !dbg !107
  %istr = call i64 @__vela_i64_to_string(i64 %channel_id), !dbg !107
  %concat10 = call i64 @__vela_string_concat(i64 %concat6, i64 %istr), !dbg !107
  %concat11 = call i64 @__vela_string_concat(i64 %concat10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !107
  %concat12 = call i64 @__vela_string_concat(i64 %concat11, i64 %call5), !dbg !107
  %concat13 = call i64 @__vela_string_concat(i64 %concat12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !107
  %c14 = load i64, ptr %c, align 8, !dbg !107, !tbaa !5
  %s.ptr15 = inttoptr i64 %c14 to ptr, !dbg !107
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 3, !dbg !107
  %priority = load i64, ptr %field16, align 8, !dbg !107
  %istr17 = call i64 @__vela_i64_to_string(i64 %priority), !dbg !107
  %concat18 = call i64 @__vela_string_concat(i64 %concat13, i64 %istr17), !dbg !107
  %concat19 = call i64 @__vela_string_concat(i64 %concat18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !107
  ret i64 %concat19, !dbg !107
}

define i64 @select_set_begin_poll(i64 %0) !dbg !108 {
entry:
  %set = alloca i64, align 8, !dbg !94
  store i64 %0, ptr %set, align 8, !dbg !94
  %set1 = load i64, ptr %set, align 8, !dbg !94, !tbaa !5
  %s.ptr = inttoptr i64 %set1 to ptr, !dbg !94
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !94
  %state = load i64, ptr %field, align 8, !dbg !94
  %match.res = alloca i64, align 8, !dbg !94
  store i64 0, ptr %match.res, align 8, !dbg !94
  %tag = and i64 %state, 255, !dbg !94
  %match.cmp = icmp eq i64 %tag, 0, !dbg !94
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !94

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !109
  ret i64 %match.val, !dbg !109

match.arm:                                        ; preds = %entry
  %set2 = load i64, ptr %set, align 8, !dbg !110, !tbaa !5
  %s.ptr3 = inttoptr i64 %set2 to ptr, !dbg !110
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !110
  store i64 1, ptr %field4, align 8, !dbg !110
  ret i64 1, !dbg !111

match.next:                                       ; preds = %entry
  br label %match.arm5, !dbg !111

match.arm5:                                       ; preds = %match.next
  ret i64 0, !dbg !109
}

define i64 @select_set_check_timeout(i64 %0, i64 %1) !dbg !112 {
entry:
  %set = alloca i64, align 8, !dbg !109
  store i64 %0, ptr %set, align 8, !dbg !109
  %current_ns = alloca i64, align 8, !dbg !109
  store i64 %1, ptr %current_ns, align 8, !dbg !109
  %i = alloca i64, align 8, !dbg !118
  store i64 0, ptr %i, align 8, !dbg !118, !tbaa !5
    #dbg_declare(ptr %i, !114, !DIExpression(), !119)
  %set1 = load i64, ptr %set, align 8, !dbg !120, !tbaa !5
  %s.ptr = inttoptr i64 %set1 to ptr, !dbg !120
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !120
  %cases = load i64, ptr %field, align 8, !dbg !120
  %call = call i64 @List.len(i64 %cases), !dbg !120
  %len = alloca i64, align 8, !dbg !120
  store i64 %call, ptr %len, align 8, !dbg !120
    #dbg_declare(ptr %len, !115, !DIExpression(), !121)
  br label %while.cond, !dbg !122

while.cond:                                       ; preds = %match.end, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !122, !tbaa !5
  %lt = icmp slt i64 %i2, %call, !dbg !122
  %lt.i64 = zext i1 %lt to i64, !dbg !122
  %cond = trunc i64 %lt.i64 to i1, !dbg !122
  br i1 %cond, label %while.body, label %while.end, !dbg !122

while.body:                                       ; preds = %while.cond
  %set3 = load i64, ptr %set, align 8, !dbg !123, !tbaa !5
  %s.ptr4 = inttoptr i64 %set3 to ptr, !dbg !123
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !123
  %cases6 = load i64, ptr %field5, align 8, !dbg !123
  %i7 = load i64, ptr %i, align 8, !dbg !123, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %cases6, i64 %i7), !dbg !123
  %c = alloca i64, align 8, !dbg !123
  store i64 %tget, ptr %c, align 8, !dbg !123
    #dbg_declare(ptr %c, !116, !DIExpression(), !124)
  %s.ptr8 = inttoptr i64 %tget to ptr, !dbg !123
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !123
  %kind = load i64, ptr %field9, align 8, !dbg !123
  %match.res = alloca i64, align 8, !dbg !123
  store i64 0, ptr %match.res, align 8, !dbg !123
  %tag = and i64 %kind, 255, !dbg !123
  %match.cmp = icmp eq i64 %tag, 2, !dbg !123
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !123

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !125

match.end:                                        ; preds = %match.arm27, %match.end14
  %match.val28 = load i64, ptr %match.res, align 8, !dbg !126
  %i29 = load i64, ptr %i, align 8, !dbg !125, !tbaa !5
  %add = add i64 %i29, 1, !dbg !125
  store i64 %add, ptr %i, align 8, !dbg !125, !tbaa !5
  br label %while.cond, !dbg !125

match.arm:                                        ; preds = %while.body
  %s.ptr10 = inttoptr i64 %tget to ptr, !dbg !123
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !123
  %state = load i64, ptr %field11, align 8, !dbg !123
  %match.res12 = alloca i64, align 8, !dbg !123
  store i64 0, ptr %match.res12, align 8, !dbg !123
  %tag13 = and i64 %state, 255, !dbg !123
  %match.cmp16 = icmp eq i64 %tag13, 0, !dbg !123
  br i1 %match.cmp16, label %match.arm15, label %match.next17, !dbg !123

match.next:                                       ; preds = %while.body
  br label %match.arm27, !dbg !126

match.end14:                                      ; preds = %match.arm26, %merge
  %match.val = load i64, ptr %match.res12, align 8, !dbg !126
  store i64 %match.val, ptr %match.res, align 8, !dbg !126
  br label %match.end, !dbg !126

match.arm15:                                      ; preds = %match.arm
  %current_ns18 = load i64, ptr %current_ns, align 8, !dbg !123, !tbaa !5
  %s.ptr19 = inttoptr i64 %tget to ptr, !dbg !123
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 4, !dbg !123
  %timeout_ns = load i64, ptr %field20, align 8, !dbg !123
  %ge = icmp sge i64 %current_ns18, %timeout_ns, !dbg !123
  %ge.i64 = zext i1 %ge to i64, !dbg !123
  %cond21 = trunc i64 %ge.i64 to i1, !dbg !123
  br i1 %cond21, label %then, label %else, !dbg !123

match.next17:                                     ; preds = %match.arm
  br label %match.arm26, !dbg !126

then:                                             ; preds = %match.arm15
  %call22 = call i64 @select_case_mark_ready(i64 %tget), !dbg !126
  %updated = alloca i64, align 8, !dbg !126
  store i64 %call22, ptr %updated, align 8, !dbg !126
    #dbg_declare(ptr %updated, !117, !DIExpression(), !127)
  %set23 = load i64, ptr %set, align 8, !dbg !126, !tbaa !5
  %i24 = load i64, ptr %i, align 8, !dbg !126, !tbaa !5
  %call25 = call i64 @rebuild_case_at(i64 %set23, i64 %i24, i64 %call22), !dbg !126
  br label %merge, !dbg !126

else:                                             ; preds = %match.arm15
  br label %merge, !dbg !126

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call25, %then ], [ 0, %else ], !dbg !126
  store i64 %ifval, ptr %match.res12, align 8, !dbg !126
  br label %match.end14, !dbg !126

match.arm26:                                      ; preds = %match.next17
  br label %match.end14, !dbg !126

match.arm27:                                      ; preds = %match.next
  br label %match.end, !dbg !126
}

define i64 @select_set_ready_count(i64 %0) !dbg !128 {
entry:
  %set = alloca i64, align 8, !dbg !125
  store i64 %0, ptr %set, align 8, !dbg !125
  %count = alloca i64, align 8, !dbg !133
  store i64 0, ptr %count, align 8, !dbg !133, !tbaa !5
    #dbg_declare(ptr %count, !130, !DIExpression(), !134)
  %i = alloca i64, align 8, !dbg !135
  store i64 0, ptr %i, align 8, !dbg !135, !tbaa !5
    #dbg_declare(ptr %i, !131, !DIExpression(), !136)
  %set1 = load i64, ptr %set, align 8, !dbg !137, !tbaa !5
  %s.ptr = inttoptr i64 %set1 to ptr, !dbg !137
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !137
  %cases = load i64, ptr %field, align 8, !dbg !137
  %call = call i64 @List.len(i64 %cases), !dbg !137
  %len = alloca i64, align 8, !dbg !137
  store i64 %call, ptr %len, align 8, !dbg !137
    #dbg_declare(ptr %len, !132, !DIExpression(), !138)
  br label %while.cond, !dbg !139

while.cond:                                       ; preds = %match.end, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !139, !tbaa !5
  %lt = icmp slt i64 %i2, %call, !dbg !139
  %lt.i64 = zext i1 %lt to i64, !dbg !139
  %cond = trunc i64 %lt.i64 to i1, !dbg !139
  br i1 %cond, label %while.body, label %while.end, !dbg !139

while.body:                                       ; preds = %while.cond
  %set3 = load i64, ptr %set, align 8, !dbg !139, !tbaa !5
  %s.ptr4 = inttoptr i64 %set3 to ptr, !dbg !139
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !139
  %cases6 = load i64, ptr %field5, align 8, !dbg !139
  %i7 = load i64, ptr %i, align 8, !dbg !139, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %cases6, i64 %i7), !dbg !139
  %s.ptr8 = inttoptr i64 %tget to ptr, !dbg !139
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !139
  %state = load i64, ptr %field9, align 8, !dbg !139
  %match.res = alloca i64, align 8, !dbg !139
  store i64 0, ptr %match.res, align 8, !dbg !139
  %tag = and i64 %state, 255, !dbg !139
  %match.cmp = icmp eq i64 %tag, 1, !dbg !139
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !139

while.end:                                        ; preds = %while.cond
  %count14 = load i64, ptr %count, align 8, !dbg !140, !tbaa !5
  ret i64 %count14, !dbg !140

match.end:                                        ; preds = %match.arm11, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !141
  %i12 = load i64, ptr %i, align 8, !dbg !142, !tbaa !5
  %add13 = add i64 %i12, 1, !dbg !142
  store i64 %add13, ptr %i, align 8, !dbg !142, !tbaa !5
  br label %while.cond, !dbg !142

match.arm:                                        ; preds = %while.body
  %count10 = load i64, ptr %count, align 8, !dbg !141, !tbaa !5
  %add = add i64 %count10, 1, !dbg !141
  store i64 %add, ptr %count, align 8, !dbg !141, !tbaa !5
  store i64 %add, ptr %match.res, align 8, !dbg !141
  br label %match.end, !dbg !141

match.next:                                       ; preds = %while.body
  br label %match.arm11, !dbg !141

match.arm11:                                      ; preds = %match.next
  br label %match.end, !dbg !141
}

define internal i64 @activate_default_if_needed(i64 %0) !dbg !143 {
entry:
  %set = alloca i64, align 8, !dbg !140
  store i64 %0, ptr %set, align 8, !dbg !140
  %set1 = load i64, ptr %set, align 8, !dbg !140, !tbaa !5
  %s.ptr = inttoptr i64 %set1 to ptr, !dbg !140
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !140
  %poll_count = load i64, ptr %field, align 8, !dbg !140
  %eq = icmp eq i64 %poll_count, 0, !dbg !140
  %eq.i64 = zext i1 %eq to i64, !dbg !140
  %cond = trunc i64 %eq.i64 to i1, !dbg !140
  br i1 %cond, label %then, label %else, !dbg !140

then:                                             ; preds = %entry
  ret i64 0, !dbg !152

else:                                             ; preds = %entry
  br label %merge, !dbg !152

merge:                                            ; preds = %else
  %has_non_default_ready = alloca i64, align 8, !dbg !153
  store i64 0, ptr %has_non_default_ready, align 8, !dbg !153, !tbaa !5
    #dbg_declare(ptr %has_non_default_ready, !145, !DIExpression(), !154)
  %i = alloca i64, align 8, !dbg !155
  store i64 0, ptr %i, align 8, !dbg !155, !tbaa !5
    #dbg_declare(ptr %i, !146, !DIExpression(), !156)
  %set2 = load i64, ptr %set, align 8, !dbg !157, !tbaa !5
  %s.ptr3 = inttoptr i64 %set2 to ptr, !dbg !157
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !157
  %cases = load i64, ptr %field4, align 8, !dbg !157
  %call = call i64 @List.len(i64 %cases), !dbg !157
  %len = alloca i64, align 8, !dbg !157
  store i64 %call, ptr %len, align 8, !dbg !157
    #dbg_declare(ptr %len, !147, !DIExpression(), !158)
  br label %while.cond, !dbg !159

while.cond:                                       ; preds = %match.end, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !159, !tbaa !5
  %lt = icmp slt i64 %i5, %call, !dbg !159
  %lt.i64 = zext i1 %lt to i64, !dbg !159
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !159
  br i1 %cond6, label %while.body, label %while.end, !dbg !159

while.body:                                       ; preds = %while.cond
  %set7 = load i64, ptr %set, align 8, !dbg !160, !tbaa !5
  %s.ptr8 = inttoptr i64 %set7 to ptr, !dbg !160
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !160
  %cases10 = load i64, ptr %field9, align 8, !dbg !160
  %i11 = load i64, ptr %i, align 8, !dbg !160, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %cases10, i64 %i11), !dbg !160
  %c = alloca i64, align 8, !dbg !160
  store i64 %tget, ptr %c, align 8, !dbg !160
    #dbg_declare(ptr %c, !148, !DIExpression(), !161)
  %s.ptr12 = inttoptr i64 %tget to ptr, !dbg !160
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !160
  %state = load i64, ptr %field13, align 8, !dbg !160
  %match.res = alloca i64, align 8, !dbg !160
  store i64 0, ptr %match.res, align 8, !dbg !160
  %tag = and i64 %state, 255, !dbg !160
  %match.cmp = icmp eq i64 %tag, 1, !dbg !160
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !160

while.end:                                        ; preds = %while.cond
  %has_non_default_ready26 = load i64, ptr %has_non_default_ready, align 8, !dbg !162, !tbaa !5
  %cond27 = trunc i64 %has_non_default_ready26 to i1, !dbg !162
  br i1 %cond27, label %then28, label %else29, !dbg !162

match.end:                                        ; preds = %match.arm23, %match.end18
  %match.val24 = load i64, ptr %match.res, align 8, !dbg !163
  %i25 = load i64, ptr %i, align 8, !dbg !162, !tbaa !5
  %add = add i64 %i25, 1, !dbg !162
  store i64 %add, ptr %i, align 8, !dbg !162, !tbaa !5
  br label %while.cond, !dbg !162

match.arm:                                        ; preds = %while.body
  %s.ptr14 = inttoptr i64 %tget to ptr, !dbg !160
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 0, !dbg !160
  %kind = load i64, ptr %field15, align 8, !dbg !160
  %match.res16 = alloca i64, align 8, !dbg !160
  store i64 0, ptr %match.res16, align 8, !dbg !160
  %tag17 = and i64 %kind, 255, !dbg !160
  %match.cmp20 = icmp eq i64 %tag17, 3, !dbg !160
  br i1 %match.cmp20, label %match.arm19, label %match.next21, !dbg !160

match.next:                                       ; preds = %while.body
  br label %match.arm23, !dbg !163

match.end18:                                      ; preds = %match.arm22, %match.arm19
  %match.val = load i64, ptr %match.res16, align 8, !dbg !163
  store i64 %match.val, ptr %match.res, align 8, !dbg !163
  br label %match.end, !dbg !163

match.arm19:                                      ; preds = %match.arm
  br label %match.end18, !dbg !160

match.next21:                                     ; preds = %match.arm
  br label %match.arm22, !dbg !160

match.arm22:                                      ; preds = %match.next21
  store i64 1, ptr %has_non_default_ready, align 8, !dbg !163, !tbaa !5
  store i64 1, ptr %match.res16, align 8, !dbg !163
  br label %match.end18, !dbg !163

match.arm23:                                      ; preds = %match.next
  br label %match.end, !dbg !163

then28:                                           ; preds = %while.end
  ret i64 0, !dbg !164

else29:                                           ; preds = %while.end
  br label %merge30, !dbg !164

merge30:                                          ; preds = %else29
  %j = alloca i64, align 8, !dbg !165
  store i64 0, ptr %j, align 8, !dbg !165, !tbaa !5
    #dbg_declare(ptr %j, !149, !DIExpression(), !166)
  br label %while.cond31, !dbg !167

while.cond31:                                     ; preds = %match.end50, %merge30
  %j34 = load i64, ptr %j, align 8, !dbg !167, !tbaa !5
  %lt35 = icmp slt i64 %j34, %call, !dbg !167
  %lt.i6436 = zext i1 %lt35 to i64, !dbg !167
  %cond37 = trunc i64 %lt.i6436 to i1, !dbg !167
  br i1 %cond37, label %while.body32, label %while.end33, !dbg !167

while.body32:                                     ; preds = %while.cond31
  %set38 = load i64, ptr %set, align 8, !dbg !168, !tbaa !5
  %s.ptr39 = inttoptr i64 %set38 to ptr, !dbg !168
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 0, !dbg !168
  %cases41 = load i64, ptr %field40, align 8, !dbg !168
  %j42 = load i64, ptr %j, align 8, !dbg !168, !tbaa !5
  %tget43 = call i64 @__typed_list_get_8(i64 %cases41, i64 %j42), !dbg !168
  %c44 = alloca i64, align 8, !dbg !168
  store i64 %tget43, ptr %c44, align 8, !dbg !168
    #dbg_declare(ptr %c44, !150, !DIExpression(), !169)
  %s.ptr45 = inttoptr i64 %tget43 to ptr, !dbg !168
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 0, !dbg !168
  %kind47 = load i64, ptr %field46, align 8, !dbg !168
  %match.res48 = alloca i64, align 8, !dbg !168
  store i64 0, ptr %match.res48, align 8, !dbg !168
  %tag49 = and i64 %kind47, 255, !dbg !168
  %match.cmp52 = icmp eq i64 %tag49, 3, !dbg !168
  br i1 %match.cmp52, label %match.arm51, label %match.next53, !dbg !168

while.end33:                                      ; preds = %while.cond31
  ret i64 0, !dbg !170

match.end50:                                      ; preds = %match.arm69, %match.end59
  %match.val70 = load i64, ptr %match.res48, align 8, !dbg !171
  %j71 = load i64, ptr %j, align 8, !dbg !170, !tbaa !5
  %add72 = add i64 %j71, 1, !dbg !170
  store i64 %add72, ptr %j, align 8, !dbg !170, !tbaa !5
  br label %while.cond31, !dbg !170

match.arm51:                                      ; preds = %while.body32
  %s.ptr54 = inttoptr i64 %tget43 to ptr, !dbg !168
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 2, !dbg !168
  %state56 = load i64, ptr %field55, align 8, !dbg !168
  %match.res57 = alloca i64, align 8, !dbg !168
  store i64 0, ptr %match.res57, align 8, !dbg !168
  %tag58 = and i64 %state56, 255, !dbg !168
  %match.cmp61 = icmp eq i64 %tag58, 0, !dbg !168
  br i1 %match.cmp61, label %match.arm60, label %match.next62, !dbg !168

match.next53:                                     ; preds = %while.body32
  br label %match.arm69, !dbg !171

match.end59:                                      ; preds = %match.arm67
  %match.val68 = load i64, ptr %match.res57, align 8, !dbg !171
  store i64 %match.val68, ptr %match.res48, align 8, !dbg !171
  br label %match.end50, !dbg !171

match.arm60:                                      ; preds = %match.arm51
  %call63 = call i64 @select_case_mark_ready(i64 %tget43), !dbg !172
  %updated = alloca i64, align 8, !dbg !172
  store i64 %call63, ptr %updated, align 8, !dbg !172
    #dbg_declare(ptr %updated, !151, !DIExpression(), !173)
  %set64 = load i64, ptr %set, align 8, !dbg !172, !tbaa !5
  %j65 = load i64, ptr %j, align 8, !dbg !172, !tbaa !5
  %call66 = call i64 @rebuild_case_at(i64 %set64, i64 %j65, i64 %call63), !dbg !172
  ret i64 0, !dbg !171

match.next62:                                     ; preds = %match.arm51
  br label %match.arm67, !dbg !171

match.arm67:                                      ; preds = %match.next62
  br label %match.end59, !dbg !171

match.arm69:                                      ; preds = %match.next53
  br label %match.end50, !dbg !171
}

define i64 @select_set_resolve(i64 %0, i64 %1) !dbg !174 {
entry:
  %set = alloca i64, align 8, !dbg !170
  store i64 %0, ptr %set, align 8, !dbg !170
  %index = alloca i64, align 8, !dbg !170
  store i64 %1, ptr %index, align 8, !dbg !170
  %set1 = load i64, ptr %set, align 8, !dbg !170, !tbaa !5
  %s.ptr = inttoptr i64 %set1 to ptr, !dbg !170
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !170
  %state = load i64, ptr %field, align 8, !dbg !170
  %match.res = alloca i64, align 8, !dbg !170
  store i64 0, ptr %match.res, align 8, !dbg !170
  %tag = and i64 %state, 255, !dbg !170
  %match.cmp = icmp eq i64 %tag, 1, !dbg !170
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !170

match.end:                                        ; preds = %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !182
  %set3 = load i64, ptr %set, align 8, !dbg !183, !tbaa !5
  %s.ptr4 = inttoptr i64 %set3 to ptr, !dbg !183
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !183
  %cases = load i64, ptr %field5, align 8, !dbg !183
  %call = call i64 @List.len(i64 %cases), !dbg !183
  %len = alloca i64, align 8, !dbg !183
  store i64 %call, ptr %len, align 8, !dbg !183
    #dbg_declare(ptr %len, !176, !DIExpression(), !184)
  %index6 = load i64, ptr %index, align 8, !dbg !183, !tbaa !5
  %lt = icmp slt i64 %index6, 0, !dbg !183
  %lt.i64 = zext i1 %lt to i64, !dbg !183
  %cond = trunc i64 %lt.i64 to i1, !dbg !183
  br i1 %cond, label %then, label %else, !dbg !183

match.arm:                                        ; preds = %entry
  br label %match.end, !dbg !170

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !170

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !182

then:                                             ; preds = %match.end
  ret i64 0, !dbg !185

else:                                             ; preds = %match.end
  br label %merge, !dbg !185

merge:                                            ; preds = %else
  %index7 = load i64, ptr %index, align 8, !dbg !185, !tbaa !5
  %ge = icmp sge i64 %index7, %call, !dbg !185
  %ge.i64 = zext i1 %ge to i64, !dbg !185
  %cond8 = trunc i64 %ge.i64 to i1, !dbg !185
  br i1 %cond8, label %then9, label %else10, !dbg !185

then9:                                            ; preds = %merge
  ret i64 0, !dbg !186

else10:                                           ; preds = %merge
  br label %merge11, !dbg !186

merge11:                                          ; preds = %else10
  %set12 = load i64, ptr %set, align 8, !dbg !187, !tbaa !5
  %s.ptr13 = inttoptr i64 %set12 to ptr, !dbg !187
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 0, !dbg !187
  %cases15 = load i64, ptr %field14, align 8, !dbg !187
  %index16 = load i64, ptr %index, align 8, !dbg !187, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %cases15, i64 %index16), !dbg !187
  %target = alloca i64, align 8, !dbg !187
  store i64 %tget, ptr %target, align 8, !dbg !187
    #dbg_declare(ptr %target, !177, !DIExpression(), !188)
  %s.ptr17 = inttoptr i64 %tget to ptr, !dbg !187
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 2, !dbg !187
  %state19 = load i64, ptr %field18, align 8, !dbg !187
  %match.res20 = alloca i64, align 8, !dbg !187
  store i64 0, ptr %match.res20, align 8, !dbg !187
  %tag21 = and i64 %state19, 255, !dbg !187
  %match.cmp24 = icmp eq i64 %tag21, 1, !dbg !187
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !187

match.end22:                                      ; preds = %match.arm23
  %match.val27 = load i64, ptr %match.res20, align 8, !dbg !189
  %call28 = call i64 @select_case_mark_completed(i64 %tget), !dbg !190
  %winner = alloca i64, align 8, !dbg !190
  store i64 %call28, ptr %winner, align 8, !dbg !190
    #dbg_declare(ptr %winner, !178, !DIExpression(), !191)
  %set29 = load i64, ptr %set, align 8, !dbg !190, !tbaa !5
  %index30 = load i64, ptr %index, align 8, !dbg !190, !tbaa !5
  %call31 = call i64 @rebuild_case_at(i64 %set29, i64 %index30, i64 %call28), !dbg !190
  %i = alloca i64, align 8, !dbg !192
  store i64 0, ptr %i, align 8, !dbg !192, !tbaa !5
    #dbg_declare(ptr %i, !179, !DIExpression(), !193)
  br label %while.cond, !dbg !194

match.arm23:                                      ; preds = %merge11
  br label %match.end22, !dbg !187

match.next25:                                     ; preds = %merge11
  br label %match.arm26, !dbg !187

match.arm26:                                      ; preds = %match.next25
  ret i64 0, !dbg !189

while.cond:                                       ; preds = %merge41, %match.end22
  %i32 = load i64, ptr %i, align 8, !dbg !194, !tbaa !5
  %lt33 = icmp slt i64 %i32, %call, !dbg !194
  %lt.i6434 = zext i1 %lt33 to i64, !dbg !194
  %cond35 = trunc i64 %lt.i6434 to i1, !dbg !194
  br i1 %cond35, label %while.body, label %while.end, !dbg !194

while.body:                                       ; preds = %while.cond
  %i36 = load i64, ptr %i, align 8, !dbg !194, !tbaa !5
  %index37 = load i64, ptr %index, align 8, !dbg !194, !tbaa !5
  %ne = icmp ne i64 %i36, %index37, !dbg !194
  %ne.i64 = zext i1 %ne to i64, !dbg !194
  %cond38 = trunc i64 %ne.i64 to i1, !dbg !194
  br i1 %cond38, label %then39, label %else40, !dbg !194

while.end:                                        ; preds = %while.cond
  %set59 = load i64, ptr %set, align 8, !dbg !195, !tbaa !5
  %s.ptr60 = inttoptr i64 %set59 to ptr, !dbg !195
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 1, !dbg !195
  store i64 2, ptr %field61, align 8, !dbg !195
  %index62 = load i64, ptr %index, align 8, !dbg !196, !tbaa !5
  %set63 = load i64, ptr %set, align 8, !dbg !196, !tbaa !5
  %s.ptr64 = inttoptr i64 %set63 to ptr, !dbg !196
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 2, !dbg !196
  store i64 %index62, ptr %field65, align 8, !dbg !196
  %set66 = load i64, ptr %set, align 8, !dbg !197, !tbaa !5
  %s.ptr67 = inttoptr i64 %set66 to ptr, !dbg !197
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr67, i32 0, i32 3, !dbg !197
  store i64 1, ptr %field68, align 8, !dbg !197
  ret i64 1, !dbg !198

then39:                                           ; preds = %while.body
  %set42 = load i64, ptr %set, align 8, !dbg !199, !tbaa !5
  %s.ptr43 = inttoptr i64 %set42 to ptr, !dbg !199
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 0, !dbg !199
  %cases45 = load i64, ptr %field44, align 8, !dbg !199
  %i46 = load i64, ptr %i, align 8, !dbg !199, !tbaa !5
  %tget47 = call i64 @__typed_list_get_8(i64 %cases45, i64 %i46), !dbg !199
  %c = alloca i64, align 8, !dbg !199
  store i64 %tget47, ptr %c, align 8, !dbg !199
    #dbg_declare(ptr %c, !180, !DIExpression(), !200)
  %call48 = call i64 @select_case_is_terminal(i64 %tget47), !dbg !199
  %not.cmp = icmp eq i64 %call48, 0, !dbg !199
  %not = zext i1 %not.cmp to i64, !dbg !199
  %cond49 = trunc i64 %not to i1, !dbg !199
  br i1 %cond49, label %then50, label %else51, !dbg !199

else40:                                           ; preds = %while.body
  br label %merge41, !dbg !201

merge41:                                          ; preds = %else40, %merge52
  %ifval57 = phi i64 [ %ifval, %merge52 ], [ 0, %else40 ], !dbg !201
  %i58 = load i64, ptr %i, align 8, !dbg !202, !tbaa !5
  %add = add i64 %i58, 1, !dbg !202
  store i64 %add, ptr %i, align 8, !dbg !202, !tbaa !5
  br label %while.cond, !dbg !202

then50:                                           ; preds = %then39
  %call53 = call i64 @select_case_mark_skipped(i64 %tget47), !dbg !201
  %skipped = alloca i64, align 8, !dbg !201
  store i64 %call53, ptr %skipped, align 8, !dbg !201
    #dbg_declare(ptr %skipped, !181, !DIExpression(), !203)
  %set54 = load i64, ptr %set, align 8, !dbg !201, !tbaa !5
  %i55 = load i64, ptr %i, align 8, !dbg !201, !tbaa !5
  %call56 = call i64 @rebuild_case_at(i64 %set54, i64 %i55, i64 %call53), !dbg !201
  br label %merge52, !dbg !201

else51:                                           ; preds = %then39
  br label %merge52, !dbg !201

merge52:                                          ; preds = %else51, %then50
  %ifval = phi i64 [ %call56, %then50 ], [ 0, %else51 ], !dbg !201
  br label %merge41, !dbg !201
}

define internal i64 @make_result(i64 %0, i64 %1) !dbg !204 {
entry:
  %index = alloca i64, align 8, !dbg !198
  store i64 %0, ptr %index, align 8, !dbg !198
  %c = alloca i64, align 8, !dbg !198
  store i64 %1, ptr %c, align 8, !dbg !198
  %timed_out = alloca i64, align 8, !dbg !207
  store i64 0, ptr %timed_out, align 8, !dbg !207, !tbaa !5
    #dbg_declare(ptr %timed_out, !206, !DIExpression(), !208)
  %c1 = load i64, ptr %c, align 8, !dbg !207, !tbaa !5
  %s.ptr = inttoptr i64 %c1 to ptr, !dbg !207
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !207
  %kind = load i64, ptr %field, align 8, !dbg !207
  %match.res = alloca i64, align 8, !dbg !207
  store i64 0, ptr %match.res, align 8, !dbg !207
  %tag = and i64 %kind, 255, !dbg !207
  %match.cmp = icmp eq i64 %tag, 2, !dbg !207
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !207

match.end:                                        ; preds = %match.arm2, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !209
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !210
  %index3 = load i64, ptr %index, align 8, !dbg !210, !tbaa !5
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !210
  store i64 %index3, ptr %field4, align 8, !dbg !210
  %c5 = load i64, ptr %c, align 8, !dbg !210, !tbaa !5
  %s.ptr6 = inttoptr i64 %c5 to ptr, !dbg !210
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !210
  %kind8 = load i64, ptr %field7, align 8, !dbg !210
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !210
  store i64 %kind8, ptr %field9, align 8, !dbg !210
  %c10 = load i64, ptr %c, align 8, !dbg !210, !tbaa !5
  %s.ptr11 = inttoptr i64 %c10 to ptr, !dbg !210
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 5, !dbg !210
  %value = load i64, ptr %field12, align 8, !dbg !210
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !210
  store i64 %value, ptr %field13, align 8, !dbg !210
  %c14 = load i64, ptr %c, align 8, !dbg !210, !tbaa !5
  %s.ptr15 = inttoptr i64 %c14 to ptr, !dbg !210
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 6, !dbg !210
  %has_value = load i64, ptr %field16, align 8, !dbg !210
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !210
  store i64 %has_value, ptr %field17, align 8, !dbg !210
  %timed_out18 = load i64, ptr %timed_out, align 8, !dbg !210, !tbaa !5
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !210
  store i64 %timed_out18, ptr %field19, align 8, !dbg !210
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !210
  ret i64 %struct.i64, !dbg !210

match.arm:                                        ; preds = %entry
  store i64 1, ptr %timed_out, align 8, !dbg !209, !tbaa !5
  store i64 1, ptr %match.res, align 8, !dbg !209
  br label %match.end, !dbg !209

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !209

match.arm2:                                       ; preds = %match.next
  br label %match.end, !dbg !209
}

define internal i64 @empty_result() !dbg !211 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !212
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !212
  store i64 0, ptr %field, align 8, !dbg !212
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !212
  store i64 3, ptr %field1, align 8, !dbg !212
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !212
  store i64 0, ptr %field2, align 8, !dbg !212
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !212
  store i64 0, ptr %field3, align 8, !dbg !212
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !212
  store i64 0, ptr %field4, align 8, !dbg !212
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !212
  ret i64 %struct.i64, !dbg !212
}

define i64 @select_set_try_poll(i64 %0) !dbg !213 {
entry:
  %set = alloca i64, align 8, !dbg !212
  store i64 %0, ptr %set, align 8, !dbg !212
  %set1 = load i64, ptr %set, align 8, !dbg !212, !tbaa !5
  %s.ptr = inttoptr i64 %set1 to ptr, !dbg !212
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !212
  %state = load i64, ptr %field, align 8, !dbg !212
  %match.res = alloca i64, align 8, !dbg !212
  store i64 0, ptr %match.res, align 8, !dbg !212
  %tag = and i64 %state, 255, !dbg !212
  %match.cmp = icmp eq i64 %tag, 1, !dbg !212
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !212

match.end:                                        ; preds = %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !223
  %set3 = load i64, ptr %set, align 8, !dbg !223, !tbaa !5
  %s.ptr4 = inttoptr i64 %set3 to ptr, !dbg !223
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 5, !dbg !223
  %max_polls = load i64, ptr %field5, align 8, !dbg !223
  %gt = icmp sgt i64 %max_polls, 0, !dbg !223
  %gt.i64 = zext i1 %gt to i64, !dbg !223
  %cond = trunc i64 %gt.i64 to i1, !dbg !223
  br i1 %cond, label %then, label %else, !dbg !223

match.arm:                                        ; preds = %entry
  br label %match.end, !dbg !212

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !212

match.arm2:                                       ; preds = %match.next
  %call = call i64 @empty_result(), !dbg !223
  ret i64 %call, !dbg !223

then:                                             ; preds = %match.end
  %set6 = load i64, ptr %set, align 8, !dbg !223, !tbaa !5
  %s.ptr7 = inttoptr i64 %set6 to ptr, !dbg !223
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 4, !dbg !223
  %poll_count = load i64, ptr %field8, align 8, !dbg !223
  %set9 = load i64, ptr %set, align 8, !dbg !223, !tbaa !5
  %s.ptr10 = inttoptr i64 %set9 to ptr, !dbg !223
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 5, !dbg !223
  %max_polls12 = load i64, ptr %field11, align 8, !dbg !223
  %ge = icmp sge i64 %poll_count, %max_polls12, !dbg !223
  %ge.i64 = zext i1 %ge to i64, !dbg !223
  %cond13 = trunc i64 %ge.i64 to i1, !dbg !223
  br i1 %cond13, label %then14, label %else15, !dbg !223

else:                                             ; preds = %match.end
  br label %merge, !dbg !224

merge:                                            ; preds = %else, %merge16
  %ifval = phi i64 [ 0, %merge16 ], [ 0, %else ], !dbg !224
  %set18 = load i64, ptr %set, align 8, !dbg !224, !tbaa !5
  %call19 = call i64 @activate_default_if_needed(i64 %set18), !dbg !224
  %set20 = load i64, ptr %set, align 8, !dbg !225, !tbaa !5
  %s.ptr21 = inttoptr i64 %set20 to ptr, !dbg !225
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 0, !dbg !225
  %cases = load i64, ptr %field22, align 8, !dbg !225
  %call23 = call i64 @List.len(i64 %cases), !dbg !225
  %len = alloca i64, align 8, !dbg !225
  store i64 %call23, ptr %len, align 8, !dbg !225
    #dbg_declare(ptr %len, !215, !DIExpression(), !226)
  %best_index = alloca i64, align 8, !dbg !227
  store i64 0, ptr %best_index, align 8, !dbg !227, !tbaa !5
    #dbg_declare(ptr %best_index, !216, !DIExpression(), !228)
  %best_priority = alloca i64, align 8, !dbg !229
  store i64 0, ptr %best_priority, align 8, !dbg !229, !tbaa !5
    #dbg_declare(ptr %best_priority, !217, !DIExpression(), !230)
  %found = alloca i64, align 8, !dbg !231
  store i64 0, ptr %found, align 8, !dbg !231, !tbaa !5
    #dbg_declare(ptr %found, !218, !DIExpression(), !232)
  %i = alloca i64, align 8, !dbg !233
  store i64 0, ptr %i, align 8, !dbg !233, !tbaa !5
    #dbg_declare(ptr %i, !219, !DIExpression(), !234)
  br label %while.cond, !dbg !235

then14:                                           ; preds = %then
  %call17 = call i64 @empty_result(), !dbg !224
  ret i64 %call17, !dbg !224

else15:                                           ; preds = %then
  br label %merge16, !dbg !224

merge16:                                          ; preds = %else15
  br label %merge, !dbg !224

while.cond:                                       ; preds = %match.end36, %merge
  %i24 = load i64, ptr %i, align 8, !dbg !235, !tbaa !5
  %lt = icmp slt i64 %i24, %call23, !dbg !235
  %lt.i64 = zext i1 %lt to i64, !dbg !235
  %cond25 = trunc i64 %lt.i64 to i1, !dbg !235
  br i1 %cond25, label %while.body, label %while.end, !dbg !235

while.body:                                       ; preds = %while.cond
  %set26 = load i64, ptr %set, align 8, !dbg !236, !tbaa !5
  %s.ptr27 = inttoptr i64 %set26 to ptr, !dbg !236
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 0, !dbg !236
  %cases29 = load i64, ptr %field28, align 8, !dbg !236
  %i30 = load i64, ptr %i, align 8, !dbg !236, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %cases29, i64 %i30), !dbg !236
  %c = alloca i64, align 8, !dbg !236
  store i64 %tget, ptr %c, align 8, !dbg !236
    #dbg_declare(ptr %c, !220, !DIExpression(), !237)
  %s.ptr31 = inttoptr i64 %tget to ptr, !dbg !236
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 2, !dbg !236
  %state33 = load i64, ptr %field32, align 8, !dbg !236
  %match.res34 = alloca i64, align 8, !dbg !236
  store i64 0, ptr %match.res34, align 8, !dbg !236
  %tag35 = and i64 %state33, 255, !dbg !236
  %match.cmp38 = icmp eq i64 %tag35, 1, !dbg !236
  br i1 %match.cmp38, label %match.arm37, label %match.next39, !dbg !236

while.end:                                        ; preds = %while.cond
  %set90 = load i64, ptr %set, align 8, !dbg !238, !tbaa !5
  %s.ptr91 = inttoptr i64 %set90 to ptr, !dbg !238
  %field92 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr91, i32 0, i32 4, !dbg !238
  %poll_count93 = load i64, ptr %field92, align 8, !dbg !238
  %add94 = add i64 %poll_count93, 1, !dbg !238
  %set95 = load i64, ptr %set, align 8, !dbg !238, !tbaa !5
  %s.ptr96 = inttoptr i64 %set95 to ptr, !dbg !238
  %field97 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr96, i32 0, i32 4, !dbg !238
  store i64 %add94, ptr %field97, align 8, !dbg !238
  %found98 = load i64, ptr %found, align 8, !dbg !238, !tbaa !5
  %not.cmp99 = icmp eq i64 %found98, 0, !dbg !238
  %not100 = zext i1 %not.cmp99 to i64, !dbg !238
  %cond101 = trunc i64 %not100 to i1, !dbg !238
  br i1 %cond101, label %then102, label %else103, !dbg !238

match.end36:                                      ; preds = %match.arm87, %merge44
  %match.val88 = load i64, ptr %match.res34, align 8, !dbg !239
  %i89 = load i64, ptr %i, align 8, !dbg !240, !tbaa !5
  %add = add i64 %i89, 1, !dbg !240
  store i64 %add, ptr %i, align 8, !dbg !240, !tbaa !5
  br label %while.cond, !dbg !240

match.arm37:                                      ; preds = %while.body
  %found40 = load i64, ptr %found, align 8, !dbg !236, !tbaa !5
  %not.cmp = icmp eq i64 %found40, 0, !dbg !236
  %not = zext i1 %not.cmp to i64, !dbg !236
  %cond41 = trunc i64 %not to i1, !dbg !236
  br i1 %cond41, label %then42, label %else43, !dbg !236

match.next39:                                     ; preds = %while.body
  br label %match.arm87, !dbg !239

then42:                                           ; preds = %match.arm37
  %i45 = load i64, ptr %i, align 8, !dbg !241, !tbaa !5
  store i64 %i45, ptr %best_index, align 8, !dbg !241, !tbaa !5
  %s.ptr46 = inttoptr i64 %tget to ptr, !dbg !242
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 3, !dbg !242
  %priority = load i64, ptr %field47, align 8, !dbg !242
  store i64 %priority, ptr %best_priority, align 8, !dbg !242, !tbaa !5
  store i64 1, ptr %found, align 8, !dbg !243, !tbaa !5
  br label %merge44, !dbg !243

else43:                                           ; preds = %match.arm37
  %replace = alloca i64, align 8, !dbg !244
  store i64 0, ptr %replace, align 8, !dbg !244, !tbaa !5
    #dbg_declare(ptr %replace, !221, !DIExpression(), !245)
  %s.ptr48 = inttoptr i64 %tget to ptr, !dbg !244
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 3, !dbg !244
  %priority50 = load i64, ptr %field49, align 8, !dbg !244
  %best_priority51 = load i64, ptr %best_priority, align 8, !dbg !244, !tbaa !5
  %lt52 = icmp slt i64 %priority50, %best_priority51, !dbg !244
  %lt.i6453 = zext i1 %lt52 to i64, !dbg !244
  %cond54 = trunc i64 %lt.i6453 to i1, !dbg !244
  br i1 %cond54, label %then55, label %else56, !dbg !244

merge44:                                          ; preds = %merge80, %then42
  %ifval86 = phi i64 [ 1, %then42 ], [ %ifval85, %merge80 ], !dbg !239
  store i64 %ifval86, ptr %match.res34, align 8, !dbg !239
  br label %match.end36, !dbg !239

then55:                                           ; preds = %else43
  store i64 1, ptr %replace, align 8, !dbg !246, !tbaa !5
  br label %merge57, !dbg !246

else56:                                           ; preds = %else43
  br label %merge57, !dbg !246

merge57:                                          ; preds = %else56, %then55
  %ifval58 = phi i64 [ 1, %then55 ], [ 0, %else56 ], !dbg !246
  %s.ptr59 = inttoptr i64 %tget to ptr, !dbg !246
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 3, !dbg !246
  %priority61 = load i64, ptr %field60, align 8, !dbg !246
  %best_priority62 = load i64, ptr %best_priority, align 8, !dbg !246, !tbaa !5
  %eq = icmp eq i64 %priority61, %best_priority62, !dbg !246
  %eq.i64 = zext i1 %eq to i64, !dbg !246
  %cond63 = trunc i64 %eq.i64 to i1, !dbg !246
  br i1 %cond63, label %then64, label %else65, !dbg !246

then64:                                           ; preds = %merge57
  %set67 = load i64, ptr %set, align 8, !dbg !246, !tbaa !5
  %s.ptr68 = inttoptr i64 %set67 to ptr, !dbg !246
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 6, !dbg !246
  %randomize_order = load i64, ptr %field69, align 8, !dbg !246
  %cond70 = trunc i64 %randomize_order to i1, !dbg !246
  br i1 %cond70, label %then71, label %else72, !dbg !246

else65:                                           ; preds = %merge57
  br label %merge66, !dbg !247

merge66:                                          ; preds = %else65, %merge73
  %ifval75 = phi i64 [ %ifval74, %merge73 ], [ 0, %else65 ], !dbg !247
  %replace76 = load i64, ptr %replace, align 8, !dbg !247, !tbaa !5
  %cond77 = trunc i64 %replace76 to i1, !dbg !247
  br i1 %cond77, label %then78, label %else79, !dbg !247

then71:                                           ; preds = %then64
  store i64 1, ptr %replace, align 8, !dbg !247, !tbaa !5
  br label %merge73, !dbg !247

else72:                                           ; preds = %then64
  br label %merge73, !dbg !247

merge73:                                          ; preds = %else72, %then71
  %ifval74 = phi i64 [ 1, %then71 ], [ 0, %else72 ], !dbg !247
  br label %merge66, !dbg !247

then78:                                           ; preds = %merge66
  %i81 = load i64, ptr %i, align 8, !dbg !248, !tbaa !5
  store i64 %i81, ptr %best_index, align 8, !dbg !248, !tbaa !5
  %s.ptr82 = inttoptr i64 %tget to ptr, !dbg !239
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr82, i32 0, i32 3, !dbg !239
  %priority84 = load i64, ptr %field83, align 8, !dbg !239
  store i64 %priority84, ptr %best_priority, align 8, !dbg !239, !tbaa !5
  br label %merge80, !dbg !239

else79:                                           ; preds = %merge66
  br label %merge80, !dbg !239

merge80:                                          ; preds = %else79, %then78
  %ifval85 = phi i64 [ %priority84, %then78 ], [ 0, %else79 ], !dbg !239
  br label %merge44, !dbg !239

match.arm87:                                      ; preds = %match.next39
  br label %match.end36, !dbg !239

then102:                                          ; preds = %while.end
  %call105 = call i64 @empty_result(), !dbg !249
  ret i64 %call105, !dbg !249

else103:                                          ; preds = %while.end
  br label %merge104, !dbg !249

merge104:                                         ; preds = %else103
  %set106 = load i64, ptr %set, align 8, !dbg !250, !tbaa !5
  %s.ptr107 = inttoptr i64 %set106 to ptr, !dbg !250
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr107, i32 0, i32 0, !dbg !250
  %cases109 = load i64, ptr %field108, align 8, !dbg !250
  %best_index110 = load i64, ptr %best_index, align 8, !dbg !250, !tbaa !5
  %tget111 = call i64 @__typed_list_get_8(i64 %cases109, i64 %best_index110), !dbg !250
  %winning_case = alloca i64, align 8, !dbg !250
  store i64 %tget111, ptr %winning_case, align 8, !dbg !250
    #dbg_declare(ptr %winning_case, !222, !DIExpression(), !251)
  %set112 = load i64, ptr %set, align 8, !dbg !250, !tbaa !5
  %best_index113 = load i64, ptr %best_index, align 8, !dbg !250, !tbaa !5
  %call114 = call i64 @select_set_resolve(i64 %set112, i64 %best_index113), !dbg !250
  %best_index115 = load i64, ptr %best_index, align 8, !dbg !252, !tbaa !5
  %call116 = call i64 @make_result(i64 %best_index115, i64 %tget111), !dbg !252
  ret i64 %call116, !dbg !252
}

define i64 @select_set_cancel(i64 %0) !dbg !253 {
entry:
  %set = alloca i64, align 8, !dbg !252
  store i64 %0, ptr %set, align 8, !dbg !252
  %set1 = load i64, ptr %set, align 8, !dbg !252, !tbaa !5
  %s.ptr = inttoptr i64 %set1 to ptr, !dbg !252
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !252
  %state = load i64, ptr %field, align 8, !dbg !252
  %match.res = alloca i64, align 8, !dbg !252
  store i64 0, ptr %match.res, align 8, !dbg !252
  %tag = and i64 %state, 255, !dbg !252
  %match.cmp = icmp eq i64 %tag, 1, !dbg !252
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !252

match.end:                                        ; preds = %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !259
  %i = alloca i64, align 8, !dbg !260
  store i64 0, ptr %i, align 8, !dbg !260, !tbaa !5
    #dbg_declare(ptr %i, !255, !DIExpression(), !261)
  %set3 = load i64, ptr %set, align 8, !dbg !262, !tbaa !5
  %s.ptr4 = inttoptr i64 %set3 to ptr, !dbg !262
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !262
  %cases = load i64, ptr %field5, align 8, !dbg !262
  %call = call i64 @List.len(i64 %cases), !dbg !262
  %len = alloca i64, align 8, !dbg !262
  store i64 %call, ptr %len, align 8, !dbg !262
    #dbg_declare(ptr %len, !256, !DIExpression(), !263)
  br label %while.cond, !dbg !264

match.arm:                                        ; preds = %entry
  br label %match.end, !dbg !252

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !252

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !259

while.cond:                                       ; preds = %merge, %match.end
  %i6 = load i64, ptr %i, align 8, !dbg !264, !tbaa !5
  %lt = icmp slt i64 %i6, %call, !dbg !264
  %lt.i64 = zext i1 %lt to i64, !dbg !264
  %cond = trunc i64 %lt.i64 to i1, !dbg !264
  br i1 %cond, label %while.body, label %while.end, !dbg !264

while.body:                                       ; preds = %while.cond
  %set7 = load i64, ptr %set, align 8, !dbg !265, !tbaa !5
  %s.ptr8 = inttoptr i64 %set7 to ptr, !dbg !265
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !265
  %cases10 = load i64, ptr %field9, align 8, !dbg !265
  %i11 = load i64, ptr %i, align 8, !dbg !265, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %cases10, i64 %i11), !dbg !265
  %c = alloca i64, align 8, !dbg !265
  store i64 %tget, ptr %c, align 8, !dbg !265
    #dbg_declare(ptr %c, !257, !DIExpression(), !266)
  %call12 = call i64 @select_case_is_terminal(i64 %tget), !dbg !265
  %not.cmp = icmp eq i64 %call12, 0, !dbg !265
  %not = zext i1 %not.cmp to i64, !dbg !265
  %cond13 = trunc i64 %not to i1, !dbg !265
  br i1 %cond13, label %then, label %else, !dbg !265

while.end:                                        ; preds = %while.cond
  %set19 = load i64, ptr %set, align 8, !dbg !267, !tbaa !5
  %s.ptr20 = inttoptr i64 %set19 to ptr, !dbg !267
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 1, !dbg !267
  store i64 3, ptr %field21, align 8, !dbg !267
  ret i64 1, !dbg !268

then:                                             ; preds = %while.body
  %call14 = call i64 @select_case_mark_skipped(i64 %tget), !dbg !269
  %skipped = alloca i64, align 8, !dbg !269
  store i64 %call14, ptr %skipped, align 8, !dbg !269
    #dbg_declare(ptr %skipped, !258, !DIExpression(), !270)
  %set15 = load i64, ptr %set, align 8, !dbg !269, !tbaa !5
  %i16 = load i64, ptr %i, align 8, !dbg !269, !tbaa !5
  %call17 = call i64 @rebuild_case_at(i64 %set15, i64 %i16, i64 %call14), !dbg !269
  br label %merge, !dbg !269

else:                                             ; preds = %while.body
  br label %merge, !dbg !269

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call17, %then ], [ 0, %else ], !dbg !269
  %i18 = load i64, ptr %i, align 8, !dbg !271, !tbaa !5
  %add = add i64 %i18, 1, !dbg !271
  store i64 %add, ptr %i, align 8, !dbg !271, !tbaa !5
  br label %while.cond, !dbg !271
}

define i64 @select_set_is_done(i64 %0) !dbg !272 {
entry:
  %set = alloca i64, align 8, !dbg !268
  store i64 %0, ptr %set, align 8, !dbg !268
  %set1 = load i64, ptr %set, align 8, !dbg !268, !tbaa !5
  %s.ptr = inttoptr i64 %set1 to ptr, !dbg !268
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !268
  %state = load i64, ptr %field, align 8, !dbg !268
  %match.res = alloca i64, align 8, !dbg !268
  store i64 0, ptr %match.res, align 8, !dbg !268
  %tag = and i64 %state, 255, !dbg !268
  %match.cmp = icmp eq i64 %tag, 2, !dbg !268
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !268

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !273
  ret i64 %match.val, !dbg !273

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !274

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 3, !dbg !274
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !274

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !275

match.next4:                                      ; preds = %match.next
  br label %match.arm5, !dbg !275

match.arm5:                                       ; preds = %match.next4
  ret i64 0, !dbg !273
}

define i64 @select_set_format_result(i64 %0) !dbg !100 {
entry:
  %result = alloca i64, align 8, !dbg !273
  store i64 %0, ptr %result, align 8, !dbg !273
  %result1 = load i64, ptr %result, align 8, !dbg !276, !tbaa !5
  %s.ptr = inttoptr i64 %result1 to ptr, !dbg !276
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !276
  %kind = load i64, ptr %field, align 8, !dbg !276
  %call = call i64 @select_case_kind_name(i64 %kind), !dbg !276
  %kname = alloca i64, align 8, !dbg !276
  store i64 %call, ptr %kname, align 8, !dbg !276
    #dbg_declare(ptr %kname, !102, !DIExpression(), !277)
  %result2 = load i64, ptr %result, align 8, !dbg !276, !tbaa !5
  %s.ptr3 = inttoptr i64 %result2 to ptr, !dbg !276
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 4, !dbg !276
  %timed_out = load i64, ptr %field4, align 8, !dbg !276
  %cond = trunc i64 %timed_out to i1, !dbg !276
  br i1 %cond, label %then, label %else, !dbg !276

then:                                             ; preds = %entry
  %result5 = load i64, ptr %result, align 8, !dbg !278, !tbaa !5
  %s.ptr6 = inttoptr i64 %result5 to ptr, !dbg !278
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !278
  %case_index = load i64, ptr %field7, align 8, !dbg !278
  %istr = call i64 @__vela_i64_to_string(i64 %case_index), !dbg !278
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), i64 %istr), !dbg !278
  %concat8 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !278
  %concat9 = call i64 @__vela_string_concat(i64 %concat8, i64 %call), !dbg !278
  %concat10 = call i64 @__vela_string_concat(i64 %concat9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !278
  ret i64 %concat10, !dbg !278

else:                                             ; preds = %entry
  br label %merge, !dbg !278

merge:                                            ; preds = %else
  %result11 = load i64, ptr %result, align 8, !dbg !278, !tbaa !5
  %s.ptr12 = inttoptr i64 %result11 to ptr, !dbg !278
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !278
  %has_value = load i64, ptr %field13, align 8, !dbg !278
  %cond14 = trunc i64 %has_value to i1, !dbg !278
  br i1 %cond14, label %then15, label %else16, !dbg !278

then15:                                           ; preds = %merge
  %result18 = load i64, ptr %result, align 8, !dbg !279, !tbaa !5
  %s.ptr19 = inttoptr i64 %result18 to ptr, !dbg !279
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 0, !dbg !279
  %case_index21 = load i64, ptr %field20, align 8, !dbg !279
  %istr22 = call i64 @__vela_i64_to_string(i64 %case_index21), !dbg !279
  %concat23 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 %istr22), !dbg !279
  %concat24 = call i64 @__vela_string_concat(i64 %concat23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !279
  %concat25 = call i64 @__vela_string_concat(i64 %concat24, i64 %call), !dbg !279
  %concat26 = call i64 @__vela_string_concat(i64 %concat25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !279
  %result27 = load i64, ptr %result, align 8, !dbg !279, !tbaa !5
  %s.ptr28 = inttoptr i64 %result27 to ptr, !dbg !279
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 2, !dbg !279
  %value = load i64, ptr %field29, align 8, !dbg !279
  %istr30 = call i64 @__vela_i64_to_string(i64 %value), !dbg !279
  %concat31 = call i64 @__vela_string_concat(i64 %concat26, i64 %istr30), !dbg !279
  %concat32 = call i64 @__vela_string_concat(i64 %concat31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !279
  ret i64 %concat32, !dbg !279

else16:                                           ; preds = %merge
  br label %merge17, !dbg !279

merge17:                                          ; preds = %else16
  %result33 = load i64, ptr %result, align 8, !dbg !99, !tbaa !5
  %s.ptr34 = inttoptr i64 %result33 to ptr, !dbg !99
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 0, !dbg !99
  %case_index36 = load i64, ptr %field35, align 8, !dbg !99
  %istr37 = call i64 @__vela_i64_to_string(i64 %case_index36), !dbg !99
  %concat38 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), i64 %istr37), !dbg !99
  %concat39 = call i64 @__vela_string_concat(i64 %concat38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !99
  %concat40 = call i64 @__vela_string_concat(i64 %concat39, i64 %call), !dbg !99
  %concat41 = call i64 @__vela_string_concat(i64 %concat40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !99
  ret i64 %concat41, !dbg !99
}

declare i64 @__vela_i64_to_string(i64)

declare i64 @__vela_string_concat(i64, i64)

define i64 @select_set_summary(i64 %0) !dbg !280 {
entry:
  %set = alloca i64, align 8, !dbg !107
  store i64 %0, ptr %set, align 8, !dbg !107
  %set1 = load i64, ptr %set, align 8, !dbg !285, !tbaa !5
  %s.ptr = inttoptr i64 %set1 to ptr, !dbg !285
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !285
  %state = load i64, ptr %field, align 8, !dbg !285
  %call = call i64 @select_state_name(i64 %state), !dbg !285
  %sname = alloca i64, align 8, !dbg !285
  store i64 %call, ptr %sname, align 8, !dbg !285
    #dbg_declare(ptr %sname, !282, !DIExpression(), !286)
  %set2 = load i64, ptr %set, align 8, !dbg !287, !tbaa !5
  %s.ptr3 = inttoptr i64 %set2 to ptr, !dbg !287
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !287
  %cases = load i64, ptr %field4, align 8, !dbg !287
  %call5 = call i64 @List.len(i64 %cases), !dbg !287
  %count = alloca i64, align 8, !dbg !287
  store i64 %call5, ptr %count, align 8, !dbg !287
    #dbg_declare(ptr %count, !283, !DIExpression(), !288)
  %set6 = load i64, ptr %set, align 8, !dbg !289, !tbaa !5
  %call7 = call i64 @select_set_ready_count(i64 %set6), !dbg !289
  %ready = alloca i64, align 8, !dbg !289
  store i64 %call7, ptr %ready, align 8, !dbg !289
    #dbg_declare(ptr %ready, !284, !DIExpression(), !290)
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), i64 %call), !dbg !291
  %concat8 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !291
  %istr = call i64 @__vela_i64_to_string(i64 %call5), !dbg !291
  %concat9 = call i64 @__vela_string_concat(i64 %concat8, i64 %istr), !dbg !291
  %concat10 = call i64 @__vela_string_concat(i64 %concat9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !291
  %istr11 = call i64 @__vela_i64_to_string(i64 %call7), !dbg !291
  %concat12 = call i64 @__vela_string_concat(i64 %concat10, i64 %istr11), !dbg !291
  %concat13 = call i64 @__vela_string_concat(i64 %concat12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !291
  %set14 = load i64, ptr %set, align 8, !dbg !291, !tbaa !5
  %s.ptr15 = inttoptr i64 %set14 to ptr, !dbg !291
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 4, !dbg !291
  %poll_count = load i64, ptr %field16, align 8, !dbg !291
  %istr17 = call i64 @__vela_i64_to_string(i64 %poll_count), !dbg !291
  %concat18 = call i64 @__vela_string_concat(i64 %concat13, i64 %istr17), !dbg !291
  %concat19 = call i64 @__vela_string_concat(i64 %concat18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !291
  ret i64 %concat19, !dbg !291
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/channel/select.vl", directory: ".")
!2 = distinct !DISubprogram(name: "select_case_kind_name", linkageName: "select_case_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 81, column: 37, scope: !2)
!10 = !DILocation(line: 78, column: 34, scope: !2)
!11 = !DILocation(line: 79, column: 34, scope: !2)
!12 = !DILocation(line: 80, column: 37, scope: !2)
!13 = distinct !DISubprogram(name: "select_case_state_name", linkageName: "select_case_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!14 = !DILocation(line: 90, column: 38, scope: !13)
!15 = !DILocation(line: 87, column: 38, scope: !13)
!16 = !DILocation(line: 88, column: 36, scope: !13)
!17 = !DILocation(line: 89, column: 40, scope: !13)
!18 = distinct !DISubprogram(name: "select_state_name", linkageName: "select_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 99, column: 36, scope: !18)
!20 = !DILocation(line: 96, column: 35, scope: !18)
!21 = !DILocation(line: 97, column: 34, scope: !18)
!22 = !DILocation(line: 98, column: 35, scope: !18)
!23 = distinct !DISubprogram(name: "new_select_case", linkageName: "new_select_case", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!24 = !DILocation(line: 106, column: 5, scope: !23)
!25 = distinct !DISubprogram(name: "select_case_set_timeout", linkageName: "select_case_set_timeout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 119, column: 5, scope: !25)
!27 = distinct !DISubprogram(name: "select_case_set_value", linkageName: "select_case_set_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!28 = !DILocation(line: 131, column: 5, scope: !27)
!29 = distinct !DISubprogram(name: "case_with_state", linkageName: "case_with_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 145, column: 5, scope: !29)
!31 = distinct !DISubprogram(name: "select_case_is_terminal", linkageName: "select_case_is_terminal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = !DILocation(line: 160, column: 16, scope: !31)
!33 = !DILocation(line: 158, column: 40, scope: !31)
!34 = !DILocation(line: 159, column: 38, scope: !31)
!35 = distinct !DISubprogram(name: "select_case_mark_ready", linkageName: "select_case_mark_ready", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = !DILocation(line: 170, column: 16, scope: !35)
!37 = !DILocation(line: 168, column: 13, scope: !35)
!38 = distinct !DISubprogram(name: "select_case_mark_completed", linkageName: "select_case_mark_completed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = !DILocation(line: 180, column: 16, scope: !38)
!40 = !DILocation(line: 178, column: 13, scope: !38)
!41 = distinct !DISubprogram(name: "select_case_mark_skipped", linkageName: "select_case_mark_skipped", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!42 = !DILocation(line: 187, column: 9, scope: !41)
!43 = !DILocation(line: 189, column: 5, scope: !41)
!44 = distinct !DISubprogram(name: "rebuild_case_at", linkageName: "rebuild_case_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !45)
!45 = !{!46, !48, !49}
!46 = !DILocalVariable(name: "result", scope: !44, file: !1, line: 197, type: !47)
!47 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!48 = !DILocalVariable(name: "i", scope: !44, file: !1, line: 198, type: !47)
!49 = !DILocalVariable(name: "len", scope: !44, file: !1, line: 199, type: !47)
!50 = !DILocation(line: 197, column: 5, scope: !44)
!51 = !DILocation(line: 197, scope: !44)
!52 = !DILocation(line: 198, column: 5, scope: !44)
!53 = !DILocation(line: 198, scope: !44)
!54 = !DILocation(line: 199, column: 5, scope: !44)
!55 = !DILocation(line: 199, scope: !44)
!56 = !DILocation(line: 200, column: 5, scope: !44)
!57 = !DILocation(line: 208, column: 15, scope: !44)
!58 = !DILocation(line: 206, column: 11, scope: !44)
!59 = distinct !DISubprogram(name: "new_select_set", linkageName: "new_select_set", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!60 = !DILocation(line: 214, column: 5, scope: !59)
!61 = distinct !DISubprogram(name: "select_set_add_case", linkageName: "select_set_add_case", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!62 = distinct !DISubprogram(name: "select_set_add_new_case", linkageName: "select_set_add_new_case", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!63 = distinct !DISubprogram(name: "select_set_has_index", linkageName: "select_set_has_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !64)
!64 = !{!65}
!65 = !DILocalVariable(name: "len", scope: !63, file: !1, line: 246, type: !47)
!66 = !DILocation(line: 244, column: 9, scope: !63)
!67 = !DILocation(line: 246, column: 5, scope: !63)
!68 = !DILocation(line: 246, scope: !63)
!69 = !DILocation(line: 248, column: 9, scope: !63)
!70 = !DILocation(line: 250, column: 5, scope: !63)
!71 = distinct !DISubprogram(name: "select_set_case_set_timeout", linkageName: "select_set_case_set_timeout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !72)
!72 = !{!73}
!73 = !DILocalVariable(name: "updated", scope: !71, file: !1, line: 257, type: !47)
!74 = !DILocation(line: 255, column: 9, scope: !71)
!75 = !DILocation(line: 257, column: 5, scope: !71)
!76 = !DILocation(line: 257, scope: !71)
!77 = !DILocation(line: 259, column: 5, scope: !71)
!78 = distinct !DISubprogram(name: "select_set_case_set_value", linkageName: "select_set_case_set_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !79)
!79 = !{!80}
!80 = !DILocalVariable(name: "updated", scope: !78, file: !1, line: 266, type: !47)
!81 = !DILocation(line: 264, column: 9, scope: !78)
!82 = !DILocation(line: 266, column: 5, scope: !78)
!83 = !DILocation(line: 266, scope: !78)
!84 = !DILocation(line: 268, column: 5, scope: !78)
!85 = distinct !DISubprogram(name: "select_set_case_mark_ready", linkageName: "select_set_case_mark_ready", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !86)
!86 = !{!87}
!87 = !DILocalVariable(name: "updated", scope: !85, file: !1, line: 275, type: !47)
!88 = !DILocation(line: 273, column: 9, scope: !85)
!89 = !DILocation(line: 275, column: 5, scope: !85)
!90 = !DILocation(line: 275, scope: !85)
!91 = !DILocation(line: 277, column: 5, scope: !85)
!92 = distinct !DISubprogram(name: "select_set_case_summary_at", linkageName: "select_set_case_summary_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!93 = !DILocation(line: 282, column: 9, scope: !92)
!94 = !DILocation(line: 284, column: 5, scope: !92)
!95 = distinct !DISubprogram(name: "select_case_summary", linkageName: "select_case_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !96)
!96 = !{!97, !98}
!97 = !DILocalVariable(name: "kname", scope: !95, file: !1, line: 558, type: !47)
!98 = !DILocalVariable(name: "sname", scope: !95, file: !1, line: 559, type: !47)
!99 = !DILocation(line: 554, column: 5, scope: !100)
!100 = distinct !DISubprogram(name: "select_set_format_result", linkageName: "select_set_format_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !101)
!101 = !{!102}
!102 = !DILocalVariable(name: "kname", scope: !100, file: !1, line: 547, type: !47)
!103 = !DILocation(line: 558, column: 5, scope: !95)
!104 = !DILocation(line: 558, scope: !95)
!105 = !DILocation(line: 559, column: 5, scope: !95)
!106 = !DILocation(line: 559, scope: !95)
!107 = !DILocation(line: 560, column: 5, scope: !95)
!108 = distinct !DISubprogram(name: "select_set_begin_poll", linkageName: "select_set_begin_poll", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!109 = !DILocation(line: 295, column: 16, scope: !108)
!110 = !DILocation(line: 292, column: 23, scope: !108)
!111 = !DILocation(line: 293, column: 13, scope: !108)
!112 = distinct !DISubprogram(name: "select_set_check_timeout", linkageName: "select_set_check_timeout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !113)
!113 = !{!114, !115, !116, !117}
!114 = !DILocalVariable(name: "i", scope: !112, file: !1, line: 301, type: !47)
!115 = !DILocalVariable(name: "len", scope: !112, file: !1, line: 302, type: !47)
!116 = !DILocalVariable(name: "c", scope: !112, file: !1, line: 304, type: !47)
!117 = !DILocalVariable(name: "updated", scope: !112, file: !1, line: 310, type: !47)
!118 = !DILocation(line: 301, column: 5, scope: !112)
!119 = !DILocation(line: 301, scope: !112)
!120 = !DILocation(line: 302, column: 5, scope: !112)
!121 = !DILocation(line: 302, scope: !112)
!122 = !DILocation(line: 303, column: 5, scope: !112)
!123 = !DILocation(line: 304, column: 9, scope: !112)
!124 = !DILocation(line: 304, scope: !112)
!125 = !DILocation(line: 319, column: 11, scope: !112)
!126 = !DILocation(line: 310, column: 29, scope: !112)
!127 = !DILocation(line: 310, scope: !112)
!128 = distinct !DISubprogram(name: "select_set_ready_count", linkageName: "select_set_ready_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !129)
!129 = !{!130, !131, !132}
!130 = !DILocalVariable(name: "count", scope: !128, file: !1, line: 324, type: !47)
!131 = !DILocalVariable(name: "i", scope: !128, file: !1, line: 325, type: !47)
!132 = !DILocalVariable(name: "len", scope: !128, file: !1, line: 326, type: !47)
!133 = !DILocation(line: 324, column: 5, scope: !128)
!134 = !DILocation(line: 324, scope: !128)
!135 = !DILocation(line: 325, column: 5, scope: !128)
!136 = !DILocation(line: 325, scope: !128)
!137 = !DILocation(line: 326, column: 5, scope: !128)
!138 = !DILocation(line: 326, scope: !128)
!139 = !DILocation(line: 327, column: 5, scope: !128)
!140 = !DILocation(line: 334, column: 5, scope: !128)
!141 = !DILocation(line: 329, column: 46, scope: !128)
!142 = !DILocation(line: 332, column: 11, scope: !128)
!143 = distinct !DISubprogram(name: "activate_default_if_needed", linkageName: "activate_default_if_needed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !144)
!144 = !{!145, !146, !147, !148, !149, !150, !151}
!145 = !DILocalVariable(name: "has_non_default_ready", scope: !143, file: !1, line: 345, type: !47)
!146 = !DILocalVariable(name: "i", scope: !143, file: !1, line: 346, type: !47)
!147 = !DILocalVariable(name: "len", scope: !143, file: !1, line: 347, type: !47)
!148 = !DILocalVariable(name: "c", scope: !143, file: !1, line: 349, type: !47)
!149 = !DILocalVariable(name: "j", scope: !143, file: !1, line: 365, type: !47)
!150 = !DILocalVariable(name: "c", scope: !143, file: !1, line: 367, type: !47)
!151 = !DILocalVariable(name: "updated", scope: !143, file: !1, line: 372, type: !47)
!152 = !DILocation(line: 343, column: 9, scope: !143)
!153 = !DILocation(line: 345, column: 5, scope: !143)
!154 = !DILocation(line: 345, scope: !143)
!155 = !DILocation(line: 346, column: 5, scope: !143)
!156 = !DILocation(line: 346, scope: !143)
!157 = !DILocation(line: 347, column: 5, scope: !143)
!158 = !DILocation(line: 347, scope: !143)
!159 = !DILocation(line: 348, column: 5, scope: !143)
!160 = !DILocation(line: 349, column: 9, scope: !143)
!161 = !DILocation(line: 349, scope: !143)
!162 = !DILocation(line: 359, column: 11, scope: !143)
!163 = !DILocation(line: 354, column: 50, scope: !143)
!164 = !DILocation(line: 362, column: 9, scope: !143)
!165 = !DILocation(line: 365, column: 5, scope: !143)
!166 = !DILocation(line: 365, scope: !143)
!167 = !DILocation(line: 366, column: 5, scope: !143)
!168 = !DILocation(line: 367, column: 9, scope: !143)
!169 = !DILocation(line: 367, scope: !143)
!170 = !DILocation(line: 381, column: 11, scope: !143)
!171 = !DILocation(line: 374, column: 25, scope: !143)
!172 = !DILocation(line: 372, column: 25, scope: !143)
!173 = !DILocation(line: 372, scope: !143)
!174 = distinct !DISubprogram(name: "select_set_resolve", linkageName: "select_set_resolve", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !175)
!175 = !{!176, !177, !178, !179, !180, !181}
!176 = !DILocalVariable(name: "len", scope: !174, file: !1, line: 395, type: !47)
!177 = !DILocalVariable(name: "target", scope: !174, file: !1, line: 402, type: !47)
!178 = !DILocalVariable(name: "winner", scope: !174, file: !1, line: 407, type: !47)
!179 = !DILocalVariable(name: "i", scope: !174, file: !1, line: 409, type: !47)
!180 = !DILocalVariable(name: "c", scope: !174, file: !1, line: 412, type: !47)
!181 = !DILocalVariable(name: "skipped", scope: !174, file: !1, line: 414, type: !47)
!182 = !DILocation(line: 393, column: 16, scope: !174)
!183 = !DILocation(line: 395, column: 5, scope: !174)
!184 = !DILocation(line: 395, scope: !174)
!185 = !DILocation(line: 397, column: 9, scope: !174)
!186 = !DILocation(line: 400, column: 9, scope: !174)
!187 = !DILocation(line: 402, column: 5, scope: !174)
!188 = !DILocation(line: 402, scope: !174)
!189 = !DILocation(line: 405, column: 16, scope: !174)
!190 = !DILocation(line: 407, column: 5, scope: !174)
!191 = !DILocation(line: 407, scope: !174)
!192 = !DILocation(line: 409, column: 5, scope: !174)
!193 = !DILocation(line: 409, scope: !174)
!194 = !DILocation(line: 410, column: 5, scope: !174)
!195 = !DILocation(line: 420, column: 15, scope: !174)
!196 = !DILocation(line: 421, column: 24, scope: !174)
!197 = !DILocation(line: 422, column: 22, scope: !174)
!198 = !DILocation(line: 423, column: 5, scope: !174)
!199 = !DILocation(line: 412, column: 13, scope: !174)
!200 = !DILocation(line: 412, scope: !174)
!201 = !DILocation(line: 414, column: 17, scope: !174)
!202 = !DILocation(line: 418, column: 11, scope: !174)
!203 = !DILocation(line: 414, scope: !174)
!204 = distinct !DISubprogram(name: "make_result", linkageName: "make_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !205)
!205 = !{!206}
!206 = !DILocalVariable(name: "timed_out", scope: !204, file: !1, line: 429, type: !47)
!207 = !DILocation(line: 429, column: 5, scope: !204)
!208 = !DILocation(line: 429, scope: !204)
!209 = !DILocation(line: 431, column: 47, scope: !204)
!210 = !DILocation(line: 434, column: 5, scope: !204)
!211 = distinct !DISubprogram(name: "empty_result", linkageName: "empty_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!212 = !DILocation(line: 444, column: 5, scope: !211)
!213 = distinct !DISubprogram(name: "select_set_try_poll", linkageName: "select_set_try_poll", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !214)
!214 = !{!215, !216, !217, !218, !219, !220, !221, !222}
!215 = !DILocalVariable(name: "len", scope: !213, file: !1, line: 469, type: !47)
!216 = !DILocalVariable(name: "best_index", scope: !213, file: !1, line: 470, type: !47)
!217 = !DILocalVariable(name: "best_priority", scope: !213, file: !1, line: 471, type: !47)
!218 = !DILocalVariable(name: "found", scope: !213, file: !1, line: 472, type: !47)
!219 = !DILocalVariable(name: "i", scope: !213, file: !1, line: 473, type: !47)
!220 = !DILocalVariable(name: "c", scope: !213, file: !1, line: 475, type: !47)
!221 = !DILocalVariable(name: "replace", scope: !213, file: !1, line: 483, type: !47)
!222 = !DILocalVariable(name: "winning_case", scope: !213, file: !1, line: 506, type: !47)
!223 = !DILocation(line: 461, column: 16, scope: !213)
!224 = !DILocation(line: 465, column: 13, scope: !213)
!225 = !DILocation(line: 469, column: 5, scope: !213)
!226 = !DILocation(line: 469, scope: !213)
!227 = !DILocation(line: 470, column: 5, scope: !213)
!228 = !DILocation(line: 470, scope: !213)
!229 = !DILocation(line: 471, column: 5, scope: !213)
!230 = !DILocation(line: 471, scope: !213)
!231 = !DILocation(line: 472, column: 5, scope: !213)
!232 = !DILocation(line: 472, scope: !213)
!233 = !DILocation(line: 473, column: 5, scope: !213)
!234 = !DILocation(line: 473, scope: !213)
!235 = !DILocation(line: 474, column: 5, scope: !213)
!236 = !DILocation(line: 475, column: 9, scope: !213)
!237 = !DILocation(line: 475, scope: !213)
!238 = !DILocation(line: 502, column: 20, scope: !213)
!239 = !DILocation(line: 494, column: 39, scope: !213)
!240 = !DILocation(line: 500, column: 11, scope: !213)
!241 = !DILocation(line: 479, column: 32, scope: !213)
!242 = !DILocation(line: 480, column: 35, scope: !213)
!243 = !DILocation(line: 481, column: 27, scope: !213)
!244 = !DILocation(line: 483, column: 21, scope: !213)
!245 = !DILocation(line: 483, scope: !213)
!246 = !DILocation(line: 485, column: 33, scope: !213)
!247 = !DILocation(line: 489, column: 37, scope: !213)
!248 = !DILocation(line: 493, column: 36, scope: !213)
!249 = !DILocation(line: 504, column: 9, scope: !213)
!250 = !DILocation(line: 506, column: 5, scope: !213)
!251 = !DILocation(line: 506, scope: !213)
!252 = !DILocation(line: 508, column: 5, scope: !213)
!253 = distinct !DISubprogram(name: "select_set_cancel", linkageName: "select_set_cancel", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !254)
!254 = !{!255, !256, !257, !258}
!255 = !DILocalVariable(name: "i", scope: !253, file: !1, line: 520, type: !47)
!256 = !DILocalVariable(name: "len", scope: !253, file: !1, line: 521, type: !47)
!257 = !DILocalVariable(name: "c", scope: !253, file: !1, line: 523, type: !47)
!258 = !DILocalVariable(name: "skipped", scope: !253, file: !1, line: 525, type: !47)
!259 = !DILocation(line: 518, column: 16, scope: !253)
!260 = !DILocation(line: 520, column: 5, scope: !253)
!261 = !DILocation(line: 520, scope: !253)
!262 = !DILocation(line: 521, column: 5, scope: !253)
!263 = !DILocation(line: 521, scope: !253)
!264 = !DILocation(line: 522, column: 5, scope: !253)
!265 = !DILocation(line: 523, column: 9, scope: !253)
!266 = !DILocation(line: 523, scope: !253)
!267 = !DILocation(line: 530, column: 15, scope: !253)
!268 = !DILocation(line: 531, column: 5, scope: !253)
!269 = !DILocation(line: 525, column: 13, scope: !253)
!270 = !DILocation(line: 525, scope: !253)
!271 = !DILocation(line: 528, column: 11, scope: !253)
!272 = distinct !DISubprogram(name: "select_set_is_done", linkageName: "select_set_is_done", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!273 = !DILocation(line: 540, column: 16, scope: !272)
!274 = !DILocation(line: 538, column: 35, scope: !272)
!275 = !DILocation(line: 539, column: 36, scope: !272)
!276 = !DILocation(line: 547, column: 5, scope: !100)
!277 = !DILocation(line: 547, scope: !100)
!278 = !DILocation(line: 549, column: 9, scope: !100)
!279 = !DILocation(line: 552, column: 9, scope: !100)
!280 = distinct !DISubprogram(name: "select_set_summary", linkageName: "select_set_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !281)
!281 = !{!282, !283, !284}
!282 = !DILocalVariable(name: "sname", scope: !280, file: !1, line: 564, type: !47)
!283 = !DILocalVariable(name: "count", scope: !280, file: !1, line: 565, type: !47)
!284 = !DILocalVariable(name: "ready", scope: !280, file: !1, line: 566, type: !47)
!285 = !DILocation(line: 564, column: 5, scope: !280)
!286 = !DILocation(line: 564, scope: !280)
!287 = !DILocation(line: 565, column: 5, scope: !280)
!288 = !DILocation(line: 565, scope: !280)
!289 = !DILocation(line: 566, column: 5, scope: !280)
!290 = !DILocation(line: 566, scope: !280)
!291 = !DILocation(line: 567, column: 5, scope: !280)
