; ModuleID = 'bootstrap/stage2/src/runtime/async/await_state.vl'
source_filename = "bootstrap/stage2/src/runtime/async/await_state.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@AWAIT_INDEX_NONE = constant i64 0
@RESUME_POINT_START = constant i64 0
@RESULT_NONE = constant i64 0
@.vstr = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"NotStarted\00" }>
@.vstr.1 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"Polling\00" }>
@.vstr.2 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Suspended\00" }>
@.vstr.3 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Completed\00" }>
@.vstr.4 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Failed\00" }>
@.vstr.5 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"AwaitSite(id=\00" }>
@.vstr.6 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", state=\00" }>
@.vstr.7 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", inner=\00" }>
@.vstr.8 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c", line=\00" }>
@.vstr.9 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.10 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.11 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"Start\00" }>
@.vstr.12 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"Running\00" }>
@.vstr.13 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Suspended\00" }>
@.vstr.14 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Completed\00" }>
@.vstr.15 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Cancelled\00" }>
@.vstr.16 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"StateMachine(phase=\00" }>
@.vstr.17 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", await=\00" }>
@.vstr.18 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", sites=\00" }>
@.vstr.19 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c", resume=\00" }>
@.vstr.20 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c", result=\00" }>
@.vstr.21 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>

define i64 @AwaitState.NotStarted() {
entry:
  ret i64 0
}

define i64 @AwaitState.Polling() {
entry:
  ret i64 1
}

define i64 @AwaitState.Suspended() {
entry:
  ret i64 2
}

define i64 @AwaitState.Completed() {
entry:
  ret i64 3
}

define i64 @AwaitState.Failed() {
entry:
  ret i64 4
}

define ptr @await_state_name(i64 %0) !dbg !2 {
entry:
  %state = alloca i64, align 8
  store i64 %0, ptr %state, align 8
  %state1 = load i64, ptr %state, align 8
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %state1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !5
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !6

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !6
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !6

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !7

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !7
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !7

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !8

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !8
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !8

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !9

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !9
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !9

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !5
}

define i1 @await_state_is_terminal(i64 %0) !dbg !10 {
entry:
  %state = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %state, align 8, !dbg !5
  %state1 = load i64, ptr %state, align 8, !dbg !5
  %match.res = alloca i64, align 8, !dbg !5
  store i64 0, ptr %match.res, align 8, !dbg !5
  %tag = and i64 %state1, 255, !dbg !5
  %match.cmp = icmp eq i64 %tag, 3, !dbg !5
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !5

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !11
  %r.i1 = trunc i64 %match.val to i1, !dbg !11
  ret i1 %r.i1, !dbg !11

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !12

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 4, !dbg !12
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !12

match.arm2:                                       ; preds = %match.next
  ret i1 true, !dbg !13

match.next4:                                      ; preds = %match.next
  br label %match.arm5, !dbg !13

match.arm5:                                       ; preds = %match.next4
  ret i1 false, !dbg !11
}

define i64 @AwaitSite.__field_get_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !11
  %id = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %id, !dbg !11
}

define i64 @AwaitSite.__field_set_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @AwaitSite.__field_get_state(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !11
  %state = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %state, !dbg !11
}

define i64 @AwaitSite.__field_set_state(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @AwaitSite.__field_get_inner_task_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !11
  %inner_task_id = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %inner_task_id, !dbg !11
}

define i64 @AwaitSite.__field_set_inner_task_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @AwaitSite.__field_get_result_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !11
  %result_value = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %result_value, !dbg !11
}

define i64 @AwaitSite.__field_set_result_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @AwaitSite.__field_get_source_line(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !11
  %source_line = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %source_line, !dbg !11
}

define i64 @AwaitSite.__field_set_source_line(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define i64 @AwaitSite.__field_get_source_col(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !11
  %source_col = load i64, ptr %f.ptr, align 8, !dbg !11
  ret i64 %source_col, !dbg !11
}

define i64 @AwaitSite.__field_set_source_col(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !11
  store i64 %1, ptr %f.ptr, align 8, !dbg !11
  ret i64 0, !dbg !11
}

define ptr @new_await_site(i64 %0, i64 %1, i64 %2) !dbg !14 {
entry:
  %id = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %id, align 8, !dbg !11
  %source_line = alloca i64, align 8, !dbg !11
  store i64 %1, ptr %source_line, align 8, !dbg !11
  %source_col = alloca i64, align 8, !dbg !11
  store i64 %2, ptr %source_col, align 8, !dbg !11
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !15
  %id1 = load i64, ptr %id, align 8, !dbg !15
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !15
  store i64 %id1, ptr %field, align 8, !dbg !15
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !15
  store i64 0, ptr %field2, align 8, !dbg !15
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !15
  store i64 0, ptr %field3, align 8, !dbg !15
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !15
  store i64 0, ptr %field4, align 8, !dbg !15
  %source_line5 = load i64, ptr %source_line, align 8, !dbg !15
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !15
  store i64 %source_line5, ptr %field6, align 8, !dbg !15
  %source_col7 = load i64, ptr %source_col, align 8, !dbg !15
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !15
  store i64 %source_col7, ptr %field8, align 8, !dbg !15
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !15
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !15
  ret ptr %ret.ptr, !dbg !15
}

declare noalias ptr @malloc(i32)

define i1 @await_site_begin_poll(ptr %0, i64 %1) !dbg !16 {
entry:
  %site = alloca ptr, align 8, !dbg !15
  store ptr %0, ptr %site, align 8, !dbg !15
  %inner_task_id = alloca i64, align 8, !dbg !15
  store i64 %1, ptr %inner_task_id, align 8, !dbg !15
  %site1 = load ptr, ptr %site, align 8, !dbg !15
  %v.i64 = ptrtoint ptr %site1 to i64, !dbg !15
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !15
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !15
  %state = load i64, ptr %field, align 8, !dbg !15
  %a.ptr = inttoptr i64 %state to ptr, !dbg !15
  %call = call i1 @await_state_is_terminal(ptr %a.ptr), !dbg !15
  %p.nat = zext i1 %call to i64, !dbg !15
  %cond = trunc i64 %p.nat to i1, !dbg !15
  br i1 %cond, label %then, label %else, !dbg !15

then:                                             ; preds = %entry
  ret i1 false, !dbg !17

else:                                             ; preds = %entry
  br label %merge, !dbg !17

merge:                                            ; preds = %else
  %site2 = load ptr, ptr %site, align 8, !dbg !17
  %v.i643 = ptrtoint ptr %site2 to i64, !dbg !17
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !17
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !17
  %state6 = load i64, ptr %field5, align 8, !dbg !17
  %match.res = alloca i64, align 8, !dbg !17
  store i64 0, ptr %match.res, align 8, !dbg !17
  %tag = and i64 %state6, 255, !dbg !17
  %match.cmp = icmp eq i64 %tag, 0, !dbg !17
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !17

match.end:                                        ; preds = %match.arm7, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !18
  %site11 = load ptr, ptr %site, align 8, !dbg !19
  %v.i6412 = ptrtoint ptr %site11 to i64, !dbg !19
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !19
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !19
  store i64 1, ptr %field14, align 8, !dbg !19
  %inner_task_id15 = load i64, ptr %inner_task_id, align 8, !dbg !20
  %site16 = load ptr, ptr %site, align 8, !dbg !20
  %v.i6417 = ptrtoint ptr %site16 to i64, !dbg !20
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !20
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 2, !dbg !20
  store i64 %inner_task_id15, ptr %field19, align 8, !dbg !20
  ret i1 true, !dbg !21

match.arm:                                        ; preds = %merge
  br label %match.end, !dbg !17

match.next:                                       ; preds = %merge
  %match.cmp8 = icmp eq i64 %tag, 2, !dbg !17
  br i1 %match.cmp8, label %match.arm7, label %match.next9, !dbg !17

match.arm7:                                       ; preds = %match.next
  br label %match.end, !dbg !17

match.next9:                                      ; preds = %match.next
  br label %match.arm10, !dbg !17

match.arm10:                                      ; preds = %match.next9
  ret i1 false, !dbg !18
}

define i1 @await_site_suspend(ptr %0) !dbg !22 {
entry:
  %site = alloca ptr, align 8, !dbg !21
  store ptr %0, ptr %site, align 8, !dbg !21
  %site1 = load ptr, ptr %site, align 8, !dbg !21
  %v.i64 = ptrtoint ptr %site1 to i64, !dbg !21
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !21
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !21
  %state = load i64, ptr %field, align 8, !dbg !21
  %match.res = alloca i64, align 8, !dbg !21
  store i64 0, ptr %match.res, align 8, !dbg !21
  %tag = and i64 %state, 255, !dbg !21
  %match.cmp = icmp eq i64 %tag, 1, !dbg !21
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !21

match.end:                                        ; preds = %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !23
  %site3 = load ptr, ptr %site, align 8, !dbg !24
  %v.i644 = ptrtoint ptr %site3 to i64, !dbg !24
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !24
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !24
  store i64 2, ptr %field6, align 8, !dbg !24
  ret i1 true, !dbg !25

match.arm:                                        ; preds = %entry
  br label %match.end, !dbg !21

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !21

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !23
}

define i1 @await_site_complete(ptr %0, i64 %1) !dbg !26 {
entry:
  %site = alloca ptr, align 8, !dbg !25
  store ptr %0, ptr %site, align 8, !dbg !25
  %value = alloca i64, align 8, !dbg !25
  store i64 %1, ptr %value, align 8, !dbg !25
  %site1 = load ptr, ptr %site, align 8, !dbg !25
  %v.i64 = ptrtoint ptr %site1 to i64, !dbg !25
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !25
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !25
  %state = load i64, ptr %field, align 8, !dbg !25
  %match.res = alloca i64, align 8, !dbg !25
  store i64 0, ptr %match.res, align 8, !dbg !25
  %tag = and i64 %state, 255, !dbg !25
  %match.cmp = icmp eq i64 %tag, 1, !dbg !25
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !25

match.end:                                        ; preds = %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !27
  %value3 = load i64, ptr %value, align 8, !dbg !28
  %site4 = load ptr, ptr %site, align 8, !dbg !28
  %v.i645 = ptrtoint ptr %site4 to i64, !dbg !28
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !28
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 3, !dbg !28
  store i64 %value3, ptr %field7, align 8, !dbg !28
  %site8 = load ptr, ptr %site, align 8, !dbg !29
  %v.i649 = ptrtoint ptr %site8 to i64, !dbg !29
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !29
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !29
  store i64 3, ptr %field11, align 8, !dbg !29
  ret i1 true, !dbg !30

match.arm:                                        ; preds = %entry
  br label %match.end, !dbg !25

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !25

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !27
}

define i1 @await_site_fail(ptr %0) !dbg !31 {
entry:
  %site = alloca ptr, align 8, !dbg !30
  store ptr %0, ptr %site, align 8, !dbg !30
  %site1 = load ptr, ptr %site, align 8, !dbg !30
  %v.i64 = ptrtoint ptr %site1 to i64, !dbg !30
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !30
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !30
  %state = load i64, ptr %field, align 8, !dbg !30
  %match.res = alloca i64, align 8, !dbg !30
  store i64 0, ptr %match.res, align 8, !dbg !30
  %tag = and i64 %state, 255, !dbg !30
  %match.cmp = icmp eq i64 %tag, 1, !dbg !30
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !30

match.end:                                        ; preds = %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !32
  %site3 = load ptr, ptr %site, align 8, !dbg !33
  %v.i644 = ptrtoint ptr %site3 to i64, !dbg !33
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !33
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !33
  store i64 4, ptr %field6, align 8, !dbg !33
  ret i1 true, !dbg !34

match.arm:                                        ; preds = %entry
  br label %match.end, !dbg !30

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !30

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !32
}

define i1 @await_site_is_active(ptr %0) !dbg !35 {
entry:
  %site = alloca ptr, align 8, !dbg !34
  store ptr %0, ptr %site, align 8, !dbg !34
  %site1 = load ptr, ptr %site, align 8, !dbg !34
  %v.i64 = ptrtoint ptr %site1 to i64, !dbg !34
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !34
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !34
  %state = load i64, ptr %field, align 8, !dbg !34
  %match.res = alloca i64, align 8, !dbg !34
  store i64 0, ptr %match.res, align 8, !dbg !34
  %tag = and i64 %state, 255, !dbg !34
  %match.cmp = icmp eq i64 %tag, 1, !dbg !34
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !34

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !36
  %r.i1 = trunc i64 %match.val to i1, !dbg !36
  ret i1 %r.i1, !dbg !36

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !37

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 2, !dbg !37
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !37

match.arm2:                                       ; preds = %match.next
  ret i1 true, !dbg !38

match.next4:                                      ; preds = %match.next
  br label %match.arm5, !dbg !38

match.arm5:                                       ; preds = %match.next4
  ret i1 false, !dbg !36
}

define i1 @await_site_has_result(ptr %0) !dbg !39 {
entry:
  %site = alloca ptr, align 8, !dbg !36
  store ptr %0, ptr %site, align 8, !dbg !36
  %site1 = load ptr, ptr %site, align 8, !dbg !36
  %v.i64 = ptrtoint ptr %site1 to i64, !dbg !36
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !36
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !36
  %state = load i64, ptr %field, align 8, !dbg !36
  %match.res = alloca i64, align 8, !dbg !36
  store i64 0, ptr %match.res, align 8, !dbg !36
  %tag = and i64 %state, 255, !dbg !36
  %match.cmp = icmp eq i64 %tag, 3, !dbg !36
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !36

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !40
  %r.i1 = trunc i64 %match.val to i1, !dbg !40
  ret i1 %r.i1, !dbg !40

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !41

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !41

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !40
}

define ptr @await_site_summary(ptr %0) !dbg !42 {
entry:
  %site = alloca ptr, align 8, !dbg !40
  store ptr %0, ptr %site, align 8, !dbg !40
  %site1 = load ptr, ptr %site, align 8, !dbg !46
  %v.i64 = ptrtoint ptr %site1 to i64, !dbg !46
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !46
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !46
  %state = load i64, ptr %field, align 8, !dbg !46
  %a.ptr = inttoptr i64 %state to ptr, !dbg !46
  %call = call ptr @await_state_name(ptr %a.ptr), !dbg !46
  %r.nat = ptrtoint ptr %call to i64, !dbg !46
  %sname = alloca i64, align 8, !dbg !46
  store i64 %r.nat, ptr %sname, align 8, !dbg !46
    #dbg_declare(ptr %sname, !44, !DIExpression(), !47)
  %site2 = load ptr, ptr %site, align 8, !dbg !48
  %field3 = call i64 @AwaitSite.__field_get_id(ptr %site2), !dbg !48
  %istr = call ptr @__vela_i64_to_string(i64 %field3), !dbg !48
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !48
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !48
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !48
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !48
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !48
  %concat6 = call ptr @__vela_string_concat(i64 %concat.i645, i64 %r.nat), !dbg !48
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !48
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i647, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !48
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !48
  %site10 = load ptr, ptr %site, align 8, !dbg !48
  %field11 = call i64 @AwaitSite.__field_get_inner_task_id(ptr %site10), !dbg !48
  %istr12 = call ptr @__vela_i64_to_string(i64 %field11), !dbg !48
  %istr.i6413 = ptrtoint ptr %istr12 to i64, !dbg !48
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i649, i64 %istr.i6413), !dbg !48
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !48
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !48
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !48
  %site18 = load ptr, ptr %site, align 8, !dbg !48
  %field19 = call i64 @AwaitSite.__field_get_source_line(ptr %site18), !dbg !48
  %istr20 = call ptr @__vela_i64_to_string(i64 %field19), !dbg !48
  %istr.i6421 = ptrtoint ptr %istr20 to i64, !dbg !48
  %concat22 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 %istr.i6421), !dbg !48
  %concat.i6423 = ptrtoint ptr %concat22 to i64, !dbg !48
  %concat24 = call ptr @__vela_string_concat(i64 %concat.i6423, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !48
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !48
  %site26 = load ptr, ptr %site, align 8, !dbg !48
  %field27 = call i64 @AwaitSite.__field_get_source_col(ptr %site26), !dbg !48
  %istr28 = call ptr @__vela_i64_to_string(i64 %field27), !dbg !48
  %istr.i6429 = ptrtoint ptr %istr28 to i64, !dbg !48
  %concat30 = call ptr @__vela_string_concat(i64 %concat.i6425, i64 %istr.i6429), !dbg !48
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !48
  %concat32 = call ptr @__vela_string_concat(i64 %concat.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !48
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !48
  %ret.ptr = inttoptr i64 %concat.i6433 to ptr, !dbg !48
  ret ptr %ret.ptr, !dbg !48
}

declare ptr @__vela_i64_to_string(i64)

declare ptr @__vela_string_concat(ptr, ptr)

define i64 @StateMachinePhase.Start() {
entry:
  ret i64 0, !dbg !48
}

define i64 @StateMachinePhase.Running() {
entry:
  ret i64 1, !dbg !48
}

define i64 @StateMachinePhase.Suspended() {
entry:
  ret i64 2, !dbg !48
}

define i64 @StateMachinePhase.Completed() {
entry:
  ret i64 3, !dbg !48
}

define i64 @StateMachinePhase.Cancelled() {
entry:
  ret i64 4, !dbg !48
}

define ptr @phase_name(i64 %0) !dbg !49 {
entry:
  %phase = alloca i64, align 8, !dbg !48
  store i64 %0, ptr %phase, align 8, !dbg !48
  %phase1 = load i64, ptr %phase, align 8, !dbg !48
  %match.res = alloca i64, align 8, !dbg !48
  store i64 0, ptr %match.res, align 8, !dbg !48
  %tag = and i64 %phase1, 255, !dbg !48
  %match.cmp = icmp eq i64 %tag, 0, !dbg !48
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !48

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !50
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !50
  ret ptr %ret.ptr, !dbg !50

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !51

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !51
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !51

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !52

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !52
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !52

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !53

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !53
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !53

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !54

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !54
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !54

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !50
}

define i1 @phase_is_terminal(i64 %0) !dbg !55 {
entry:
  %phase = alloca i64, align 8, !dbg !50
  store i64 %0, ptr %phase, align 8, !dbg !50
  %phase1 = load i64, ptr %phase, align 8, !dbg !50
  %match.res = alloca i64, align 8, !dbg !50
  store i64 0, ptr %match.res, align 8, !dbg !50
  %tag = and i64 %phase1, 255, !dbg !50
  %match.cmp = icmp eq i64 %tag, 3, !dbg !50
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !50

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !56
  %r.i1 = trunc i64 %match.val to i1, !dbg !56
  ret i1 %r.i1, !dbg !56

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !57

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 4, !dbg !57
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !57

match.arm2:                                       ; preds = %match.next
  ret i1 true, !dbg !58

match.next4:                                      ; preds = %match.next
  br label %match.arm5, !dbg !58

match.arm5:                                       ; preds = %match.next4
  ret i1 false, !dbg !56
}

define i1 @is_valid_phase_transition(i64 %0, i64 %1) !dbg !59 {
entry:
  %from = alloca i64, align 8, !dbg !56
  store i64 %0, ptr %from, align 8, !dbg !56
  %to = alloca i64, align 8, !dbg !56
  store i64 %1, ptr %to, align 8, !dbg !56
  %from1 = load i64, ptr %from, align 8, !dbg !56
  %match.res = alloca i64, align 8, !dbg !56
  store i64 0, ptr %match.res, align 8, !dbg !56
  %tag = and i64 %from1, 255, !dbg !56
  %match.cmp = icmp eq i64 %tag, 0, !dbg !56
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !56

match.end:                                        ; preds = %match.next48, %match.end37, %match.end19, %match.end5
  %match.val51 = load i64, ptr %match.res, align 8, !dbg !60
  %r.i1 = trunc i64 %match.val51 to i1, !dbg !60
  ret i1 %r.i1, !dbg !60

match.arm:                                        ; preds = %entry
  %to2 = load i64, ptr %to, align 8, !dbg !56
  %match.res3 = alloca i64, align 8, !dbg !56
  store i64 0, ptr %match.res3, align 8, !dbg !56
  %tag4 = and i64 %to2, 255, !dbg !56
  %match.cmp7 = icmp eq i64 %tag4, 1, !dbg !56
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !56

match.next:                                       ; preds = %entry
  %match.cmp14 = icmp eq i64 %tag, 1, !dbg !61
  br i1 %match.cmp14, label %match.arm13, label %match.next15, !dbg !61

match.end5:                                       ; No predecessors!
  %match.val = load i64, ptr %match.res3, align 8, !dbg !61
  store i64 %match.val, ptr %match.res, align 8, !dbg !61
  br label %match.end, !dbg !61

match.arm6:                                       ; preds = %match.arm
  ret i1 true, !dbg !62

match.next8:                                      ; preds = %match.arm
  %match.cmp10 = icmp eq i64 %tag4, 4, !dbg !62
  br i1 %match.cmp10, label %match.arm9, label %match.next11, !dbg !62

match.arm9:                                       ; preds = %match.next8
  ret i1 true, !dbg !63

match.next11:                                     ; preds = %match.next8
  br label %match.arm12, !dbg !63

match.arm12:                                      ; preds = %match.next11
  ret i1 false, !dbg !61

match.arm13:                                      ; preds = %match.next
  %to16 = load i64, ptr %to, align 8, !dbg !61
  %match.res17 = alloca i64, align 8, !dbg !61
  store i64 0, ptr %match.res17, align 8, !dbg !61
  %tag18 = and i64 %to16, 255, !dbg !61
  %match.cmp21 = icmp eq i64 %tag18, 2, !dbg !61
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !61

match.next15:                                     ; preds = %match.next
  %match.cmp32 = icmp eq i64 %tag, 2, !dbg !64
  br i1 %match.cmp32, label %match.arm31, label %match.next33, !dbg !64

match.end19:                                      ; No predecessors!
  %match.val30 = load i64, ptr %match.res17, align 8, !dbg !64
  store i64 %match.val30, ptr %match.res, align 8, !dbg !64
  br label %match.end, !dbg !64

match.arm20:                                      ; preds = %match.arm13
  ret i1 true, !dbg !65

match.next22:                                     ; preds = %match.arm13
  %match.cmp24 = icmp eq i64 %tag18, 3, !dbg !65
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !65

match.arm23:                                      ; preds = %match.next22
  ret i1 true, !dbg !66

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag18, 4, !dbg !66
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !66

match.arm26:                                      ; preds = %match.next25
  ret i1 true, !dbg !67

match.next28:                                     ; preds = %match.next25
  br label %match.arm29, !dbg !67

match.arm29:                                      ; preds = %match.next28
  ret i1 false, !dbg !64

match.arm31:                                      ; preds = %match.next15
  %to34 = load i64, ptr %to, align 8, !dbg !64
  %match.res35 = alloca i64, align 8, !dbg !64
  store i64 0, ptr %match.res35, align 8, !dbg !64
  %tag36 = and i64 %to34, 255, !dbg !64
  %match.cmp39 = icmp eq i64 %tag36, 1, !dbg !64
  br i1 %match.cmp39, label %match.arm38, label %match.next40, !dbg !64

match.next33:                                     ; preds = %match.next15
  %match.cmp47 = icmp eq i64 %tag, 3, !dbg !68
  br i1 %match.cmp47, label %match.arm46, label %match.next48, !dbg !68

match.end37:                                      ; No predecessors!
  %match.val45 = load i64, ptr %match.res35, align 8, !dbg !68
  store i64 %match.val45, ptr %match.res, align 8, !dbg !68
  br label %match.end, !dbg !68

match.arm38:                                      ; preds = %match.arm31
  ret i1 true, !dbg !69

match.next40:                                     ; preds = %match.arm31
  %match.cmp42 = icmp eq i64 %tag36, 4, !dbg !69
  br i1 %match.cmp42, label %match.arm41, label %match.next43, !dbg !69

match.arm41:                                      ; preds = %match.next40
  ret i1 true, !dbg !70

match.next43:                                     ; preds = %match.next40
  br label %match.arm44, !dbg !70

match.arm44:                                      ; preds = %match.next43
  ret i1 false, !dbg !68

match.arm46:                                      ; preds = %match.next33
  ret i1 false, !dbg !71

match.next48:                                     ; preds = %match.next33
  %match.cmp50 = icmp eq i64 %tag, 4, !dbg !71
  br i1 %match.cmp50, label %match.arm49, label %match.end, !dbg !71

match.arm49:                                      ; preds = %match.next48
  ret i1 false, !dbg !60
}

define i64 @StateMachine.__field_get_current_phase(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !60
  %current_phase = load i64, ptr %f.ptr, align 8, !dbg !60
  ret i64 %current_phase, !dbg !60
}

define i64 @StateMachine.__field_set_current_phase(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !60
  store i64 %1, ptr %f.ptr, align 8, !dbg !60
  ret i64 0, !dbg !60
}

define i64 @StateMachine.__field_get_current_await_index(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !60
  %current_await_index = load i64, ptr %f.ptr, align 8, !dbg !60
  ret i64 %current_await_index, !dbg !60
}

define i64 @StateMachine.__field_set_current_await_index(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !60
  store i64 %1, ptr %f.ptr, align 8, !dbg !60
  ret i64 0, !dbg !60
}

define i64 @StateMachine.__field_get_await_sites(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !60
  %await_sites = load i64, ptr %f.ptr, align 8, !dbg !60
  ret i64 %await_sites, !dbg !60
}

define i64 @StateMachine.__field_set_await_sites(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !60
  store i64 %1, ptr %f.ptr, align 8, !dbg !60
  ret i64 0, !dbg !60
}

define i64 @StateMachine.__field_get_local_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !60
  %local_count = load i64, ptr %f.ptr, align 8, !dbg !60
  ret i64 %local_count, !dbg !60
}

define i64 @StateMachine.__field_set_local_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !60
  store i64 %1, ptr %f.ptr, align 8, !dbg !60
  ret i64 0, !dbg !60
}

define i64 @StateMachine.__field_get_resume_point(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !60
  %resume_point = load i64, ptr %f.ptr, align 8, !dbg !60
  ret i64 %resume_point, !dbg !60
}

define i64 @StateMachine.__field_set_resume_point(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !60
  store i64 %1, ptr %f.ptr, align 8, !dbg !60
  ret i64 0, !dbg !60
}

define i64 @StateMachine.__field_get_result_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !60
  %result_value = load i64, ptr %f.ptr, align 8, !dbg !60
  ret i64 %result_value, !dbg !60
}

define i64 @StateMachine.__field_set_result_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !60
  store i64 %1, ptr %f.ptr, align 8, !dbg !60
  ret i64 0, !dbg !60
}

define i64 @StateMachine.__field_get_cancel_requested(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !60
  %cancel_requested = load i64, ptr %f.ptr, align 8, !dbg !60
  ret i64 %cancel_requested, !dbg !60
}

define i64 @StateMachine.__field_set_cancel_requested(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !60
  store i64 %1, ptr %f.ptr, align 8, !dbg !60
  ret i64 0, !dbg !60
}

define ptr @new_state_machine() !dbg !72 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !73
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !73
  store i64 0, ptr %field, align 8, !dbg !73
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !73
  store i64 0, ptr %field1, align 8, !dbg !73
  %call = call i64 @List.new(), !dbg !73
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !73
  store i64 %call, ptr %field2, align 8, !dbg !73
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !73
  store i64 0, ptr %field3, align 8, !dbg !73
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !73
  store i64 0, ptr %field4, align 8, !dbg !73
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !73
  store i64 0, ptr %field5, align 8, !dbg !73
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !73
  store i64 0, ptr %field6, align 8, !dbg !73
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !73
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !73
  ret ptr %ret.ptr, !dbg !73
}

declare i64 @List.new()

define i64 @state_machine_add_await(ptr %0, i64 %1, i64 %2) !dbg !74 {
entry:
  %sm = alloca ptr, align 8, !dbg !73
  store ptr %0, ptr %sm, align 8, !dbg !73
  %source_line = alloca i64, align 8, !dbg !73
  store i64 %1, ptr %source_line, align 8, !dbg !73
  %source_col = alloca i64, align 8, !dbg !73
  store i64 %2, ptr %source_col, align 8, !dbg !73
  %sm1 = load ptr, ptr %sm, align 8, !dbg !73
  %v.i64 = ptrtoint ptr %sm1 to i64, !dbg !73
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !73
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !73
  %current_phase = load i64, ptr %field, align 8, !dbg !73
  %match.res = alloca i64, align 8, !dbg !73
  store i64 0, ptr %match.res, align 8, !dbg !73
  %tag = and i64 %current_phase, 255, !dbg !73
  %match.cmp = icmp eq i64 %tag, 0, !dbg !73
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !73

match.end:                                        ; preds = %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !80
  %sm3 = load ptr, ptr %sm, align 8, !dbg !81
  %v.i644 = ptrtoint ptr %sm3 to i64, !dbg !81
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !81
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !81
  %await_sites = load i64, ptr %field6, align 8, !dbg !81
  %call = call i64 @List.len(i64 %await_sites), !dbg !81
  %len = alloca i64, align 8, !dbg !81
  store i64 %call, ptr %len, align 8, !dbg !81
    #dbg_declare(ptr %len, !76, !DIExpression(), !82)
  %add = add i64 %call, 1, !dbg !83
  %id_i64 = alloca i64, align 8, !dbg !83
  store i64 %add, ptr %id_i64, align 8, !dbg !83
    #dbg_declare(ptr %id_i64, !77, !DIExpression(), !84)
  %id = alloca i64, align 8, !dbg !85
  store i64 %add, ptr %id, align 8, !dbg !85
    #dbg_declare(ptr %id, !78, !DIExpression(), !86)
  %source_line7 = load i64, ptr %source_line, align 8, !dbg !87
  %source_col8 = load i64, ptr %source_col, align 8, !dbg !87
  %call9 = call ptr @new_await_site(i64 %add, i64 %source_line7, i64 %source_col8), !dbg !87
  %r.nat = ptrtoint ptr %call9 to i64, !dbg !87
  %site = alloca i64, align 8, !dbg !87
  store i64 %r.nat, ptr %site, align 8, !dbg !87
    #dbg_declare(ptr %site, !79, !DIExpression(), !88)
  %sm10 = load ptr, ptr %sm, align 8, !dbg !87
  %v.i6411 = ptrtoint ptr %sm10 to i64, !dbg !87
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !87
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !87
  %await_sites14 = load i64, ptr %field13, align 8, !dbg !87
  %call15 = call i64 @List.push(i64 %await_sites14, i64 %r.nat), !dbg !87
  ret i64 %add, !dbg !89

match.arm:                                        ; preds = %entry
  br label %match.end, !dbg !73

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !73

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !80
}

declare i64 @List.len(i64)

declare i64 @List.push(i64, i64)

define i1 @state_machine_begin_await(ptr %0, i64 %1, i64 %2) !dbg !90 {
entry:
  %sm = alloca ptr, align 8, !dbg !89
  store ptr %0, ptr %sm, align 8, !dbg !89
  %await_index = alloca i64, align 8, !dbg !89
  store i64 %1, ptr %await_index, align 8, !dbg !89
  %inner_task_id = alloca i64, align 8, !dbg !89
  store i64 %2, ptr %inner_task_id, align 8, !dbg !89
  %sm1 = load ptr, ptr %sm, align 8, !dbg !89
  %v.i64 = ptrtoint ptr %sm1 to i64, !dbg !89
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !89
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !89
  %current_phase = load i64, ptr %field, align 8, !dbg !89
  %a.ptr = inttoptr i64 %current_phase to ptr, !dbg !89
  %call = call i1 @phase_is_terminal(ptr %a.ptr), !dbg !89
  %p.nat = zext i1 %call to i64, !dbg !89
  %cond = trunc i64 %p.nat to i1, !dbg !89
  br i1 %cond, label %then, label %else, !dbg !89

then:                                             ; preds = %entry
  ret i1 false, !dbg !102

else:                                             ; preds = %entry
  br label %merge, !dbg !102

merge:                                            ; preds = %else
  %await_index2 = load i64, ptr %await_index, align 8, !dbg !102
  %eq = icmp eq i64 %await_index2, 0, !dbg !102
  %eq.i64 = zext i1 %eq to i64, !dbg !102
  %cond3 = trunc i64 %eq.i64 to i1, !dbg !102
  br i1 %cond3, label %then4, label %else5, !dbg !102

then4:                                            ; preds = %merge
  ret i1 false, !dbg !103

else5:                                            ; preds = %merge
  br label %merge6, !dbg !103

merge6:                                           ; preds = %else5
  %sm7 = load ptr, ptr %sm, align 8, !dbg !104
  %v.i648 = ptrtoint ptr %sm7 to i64, !dbg !104
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !104
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !104
  %await_sites = load i64, ptr %field10, align 8, !dbg !104
  %call11 = call i64 @List.len(i64 %await_sites), !dbg !104
  %len = alloca i64, align 8, !dbg !104
  store i64 %call11, ptr %len, align 8, !dbg !104
    #dbg_declare(ptr %len, !92, !DIExpression(), !105)
  %idx = alloca i64, align 8, !dbg !106
  store i64 %call11, ptr %idx, align 8, !dbg !106
    #dbg_declare(ptr %idx, !93, !DIExpression(), !107)
  %await_index12 = load i64, ptr %await_index, align 8, !dbg !106
  %gt = icmp sgt i64 %await_index12, %call11, !dbg !106
  %gt.i64 = zext i1 %gt to i64, !dbg !106
  %cond13 = trunc i64 %gt.i64 to i1, !dbg !106
  br i1 %cond13, label %then14, label %else15, !dbg !106

then14:                                           ; preds = %merge6
  ret i1 false, !dbg !108

else15:                                           ; preds = %merge6
  br label %merge16, !dbg !108

merge16:                                          ; preds = %else15
  %sm17 = load ptr, ptr %sm, align 8, !dbg !108
  %v.i6418 = ptrtoint ptr %sm17 to i64, !dbg !108
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !108
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 0, !dbg !108
  %current_phase21 = load i64, ptr %field20, align 8, !dbg !108
  %match.res = alloca i64, align 8, !dbg !108
  store i64 0, ptr %match.res, align 8, !dbg !108
  %tag = and i64 %current_phase21, 255, !dbg !108
  %match.cmp = icmp eq i64 %tag, 0, !dbg !108
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !108

match.end:                                        ; preds = %match.arm33, %match.arm26, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !109
  %await_index34 = load i64, ptr %await_index, align 8, !dbg !110
  %sm35 = load ptr, ptr %sm, align 8, !dbg !110
  %v.i6436 = ptrtoint ptr %sm35 to i64, !dbg !110
  %s.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !110
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 1, !dbg !110
  store i64 %await_index34, ptr %field38, align 8, !dbg !110
  %await_index39 = load i64, ptr %await_index, align 8, !dbg !111
  %sub = sub i64 %await_index39, 1, !dbg !111
  %list_idx = alloca i64, align 8, !dbg !111
  store i64 %sub, ptr %list_idx, align 8, !dbg !111
    #dbg_declare(ptr %list_idx, !94, !DIExpression(), !112)
  %site_idx = alloca i64, align 8, !dbg !113
  store i64 %sub, ptr %site_idx, align 8, !dbg !113
    #dbg_declare(ptr %site_idx, !95, !DIExpression(), !114)
  %sm40 = load ptr, ptr %sm, align 8, !dbg !115
  %v.i6441 = ptrtoint ptr %sm40 to i64, !dbg !115
  %s.ptr42 = inttoptr i64 %v.i6441 to ptr, !dbg !115
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 2, !dbg !115
  %await_sites44 = load i64, ptr %field43, align 8, !dbg !115
  %idx45 = call i64 @List.__index(i64 %await_sites44, i64 %sub), !dbg !115
  %target_site = alloca i64, align 8, !dbg !115
  store i64 %idx45, ptr %target_site, align 8, !dbg !115
    #dbg_declare(ptr %target_site, !96, !DIExpression(), !116)
  %s.ptr46 = inttoptr i64 %idx45 to ptr, !dbg !115
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 1, !dbg !115
  %state = load i64, ptr %field47, align 8, !dbg !115
  %a.ptr48 = inttoptr i64 %state to ptr, !dbg !115
  %call49 = call i1 @await_state_is_terminal(ptr %a.ptr48), !dbg !115
  %p.nat50 = zext i1 %call49 to i64, !dbg !115
  %cond51 = trunc i64 %p.nat50 to i1, !dbg !115
  br i1 %cond51, label %then52, label %else53, !dbg !115

match.arm:                                        ; preds = %merge16
  %sm22 = load ptr, ptr %sm, align 8, !dbg !117
  %v.i6423 = ptrtoint ptr %sm22 to i64, !dbg !117
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !117
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 0, !dbg !117
  store i64 1, ptr %field25, align 8, !dbg !117
  store i64 1, ptr %match.res, align 8, !dbg !117
  br label %match.end, !dbg !117

match.next:                                       ; preds = %merge16
  %match.cmp27 = icmp eq i64 %tag, 2, !dbg !117
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !117

match.arm26:                                      ; preds = %match.next
  %sm29 = load ptr, ptr %sm, align 8, !dbg !109
  %v.i6430 = ptrtoint ptr %sm29 to i64, !dbg !109
  %s.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !109
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 0, !dbg !109
  store i64 1, ptr %field32, align 8, !dbg !109
  store i64 1, ptr %match.res, align 8, !dbg !109
  br label %match.end, !dbg !109

match.next28:                                     ; preds = %match.next
  br label %match.arm33, !dbg !109

match.arm33:                                      ; preds = %match.next28
  br label %match.end, !dbg !109

then52:                                           ; preds = %match.end
  ret i1 false, !dbg !118

else53:                                           ; preds = %match.end
  br label %merge54, !dbg !118

merge54:                                          ; preds = %else53
  %new_sites = alloca i64, align 8, !dbg !119
  %call55 = call i64 @List.new(), !dbg !119
  store i64 %call55, ptr %new_sites, align 8, !dbg !119
    #dbg_declare(ptr %new_sites, !97, !DIExpression(), !120)
  %i = alloca i64, align 8, !dbg !121
  store i64 0, ptr %i, align 8, !dbg !121
    #dbg_declare(ptr %i, !98, !DIExpression(), !122)
  %sm56 = load ptr, ptr %sm, align 8, !dbg !123
  %v.i6457 = ptrtoint ptr %sm56 to i64, !dbg !123
  %s.ptr58 = inttoptr i64 %v.i6457 to ptr, !dbg !123
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 2, !dbg !123
  %await_sites60 = load i64, ptr %field59, align 8, !dbg !123
  %call61 = call i64 @List.len(i64 %await_sites60), !dbg !123
  %total = alloca i64, align 8, !dbg !123
  store i64 %call61, ptr %total, align 8, !dbg !123
    #dbg_declare(ptr %total, !99, !DIExpression(), !124)
  br label %while.cond, !dbg !125

while.cond:                                       ; preds = %merge70, %merge54
  %i62 = load i64, ptr %i, align 8, !dbg !125
  %lt = icmp slt i64 %i62, %call61, !dbg !125
  %lt.i64 = zext i1 %lt to i64, !dbg !125
  %cond63 = trunc i64 %lt.i64 to i1, !dbg !125
  br i1 %cond63, label %while.body, label %while.end, !dbg !125

while.body:                                       ; preds = %while.cond
  %i64 = load i64, ptr %i, align 8, !dbg !125
  %eq65 = icmp eq i64 %i64, %sub, !dbg !125
  %eq.i6466 = zext i1 %eq65 to i64, !dbg !125
  %cond67 = trunc i64 %eq.i6466 to i1, !dbg !125
  br i1 %cond67, label %then68, label %else69, !dbg !125

while.end:                                        ; preds = %while.cond
  %new_sites102 = load i64, ptr %new_sites, align 8, !dbg !126
  %sm103 = load ptr, ptr %sm, align 8, !dbg !126
  %v.i64104 = ptrtoint ptr %sm103 to i64, !dbg !126
  %s.ptr105 = inttoptr i64 %v.i64104 to ptr, !dbg !126
  %field106 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr105, i32 0, i32 2, !dbg !126
  store i64 %new_sites102, ptr %field106, align 8, !dbg !126
  ret i1 true, !dbg !127

then68:                                           ; preds = %while.body
  %site = alloca ptr, align 8, !dbg !128
  %sm71 = load ptr, ptr %sm, align 8, !dbg !128
  %v.i6472 = ptrtoint ptr %sm71 to i64, !dbg !128
  %s.ptr73 = inttoptr i64 %v.i6472 to ptr, !dbg !128
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 2, !dbg !128
  %await_sites75 = load i64, ptr %field74, align 8, !dbg !128
  %i76 = load i64, ptr %i, align 8, !dbg !128
  %idx77 = call i64 @List.__index(i64 %await_sites75, i64 %i76), !dbg !128
  store i64 %idx77, ptr %site, align 8, !dbg !128
    #dbg_declare(ptr %site, !100, !DIExpression(), !129)
  %site78 = load ptr, ptr %site, align 8, !dbg !130
  %v.i6479 = ptrtoint ptr %site78 to i64, !dbg !130
  %inner_task_id80 = load i64, ptr %inner_task_id, align 8, !dbg !130
  %a.ptr81 = inttoptr i64 %v.i6479 to ptr, !dbg !130
  %call82 = call i1 @await_site_begin_poll(ptr %a.ptr81, i64 %inner_task_id80), !dbg !130
  %p.nat83 = zext i1 %call82 to i64, !dbg !130
  %ok = alloca i64, align 8, !dbg !130
  store i64 %p.nat83, ptr %ok, align 8, !dbg !130
    #dbg_declare(ptr %ok, !101, !DIExpression(), !131)
  %not.cmp = icmp eq i64 %p.nat83, 0, !dbg !130
  %not = zext i1 %not.cmp to i64, !dbg !130
  %cond84 = trunc i64 %not to i1, !dbg !130
  br i1 %cond84, label %then85, label %else86, !dbg !130

else69:                                           ; preds = %while.body
  %new_sites92 = load i64, ptr %new_sites, align 8, !dbg !132
  %sm93 = load ptr, ptr %sm, align 8, !dbg !132
  %v.i6494 = ptrtoint ptr %sm93 to i64, !dbg !132
  %s.ptr95 = inttoptr i64 %v.i6494 to ptr, !dbg !132
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr95, i32 0, i32 2, !dbg !132
  %await_sites97 = load i64, ptr %field96, align 8, !dbg !132
  %i98 = load i64, ptr %i, align 8, !dbg !132
  %idx99 = call i64 @List.__index(i64 %await_sites97, i64 %i98), !dbg !132
  %call100 = call i64 @List.push(i64 %new_sites92, i64 %idx99), !dbg !132
  br label %merge70, !dbg !132

merge70:                                          ; preds = %else69, %merge87
  %ifval = phi i64 [ %call91, %merge87 ], [ %call100, %else69 ], !dbg !132
  %i101 = load i64, ptr %i, align 8, !dbg !133
  %add = add i64 %i101, 1, !dbg !133
  store i64 %add, ptr %i, align 8, !dbg !133
  br label %while.cond, !dbg !133

then85:                                           ; preds = %then68
  ret i1 false, !dbg !132

else86:                                           ; preds = %then68
  br label %merge87, !dbg !132

merge87:                                          ; preds = %else86
  %new_sites88 = load i64, ptr %new_sites, align 8, !dbg !132
  %site89 = load ptr, ptr %site, align 8, !dbg !132
  %v.i6490 = ptrtoint ptr %site89 to i64, !dbg !132
  %call91 = call i64 @List.push(i64 %new_sites88, i64 %v.i6490), !dbg !132
  br label %merge70, !dbg !132
}

declare i64 @List.__index(i64, i64)

define i1 @state_machine_suspend(ptr %0) !dbg !134 {
entry:
  %sm = alloca ptr, align 8, !dbg !127
  store ptr %0, ptr %sm, align 8, !dbg !127
  %sm1 = load ptr, ptr %sm, align 8, !dbg !127
  %v.i64 = ptrtoint ptr %sm1 to i64, !dbg !127
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !127
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !127
  %current_await_index = load i64, ptr %field, align 8, !dbg !127
  %eq = icmp eq i64 %current_await_index, 0, !dbg !127
  %eq.i64 = zext i1 %eq to i64, !dbg !127
  %cond = trunc i64 %eq.i64 to i1, !dbg !127
  br i1 %cond, label %then, label %else, !dbg !127

then:                                             ; preds = %entry
  ret i1 false, !dbg !142

else:                                             ; preds = %entry
  br label %merge, !dbg !142

merge:                                            ; preds = %else
  %sm2 = load ptr, ptr %sm, align 8, !dbg !142
  %v.i643 = ptrtoint ptr %sm2 to i64, !dbg !142
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !142
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !142
  %current_phase = load i64, ptr %field5, align 8, !dbg !142
  %a.ptr = inttoptr i64 %current_phase to ptr, !dbg !142
  %call = call i1 @phase_is_terminal(ptr %a.ptr), !dbg !142
  %p.nat = zext i1 %call to i64, !dbg !142
  %cond6 = trunc i64 %p.nat to i1, !dbg !142
  br i1 %cond6, label %then7, label %else8, !dbg !142

then7:                                            ; preds = %merge
  ret i1 false, !dbg !143

else8:                                            ; preds = %merge
  br label %merge9, !dbg !143

merge9:                                           ; preds = %else8
  %sm10 = load ptr, ptr %sm, align 8, !dbg !144
  %v.i6411 = ptrtoint ptr %sm10 to i64, !dbg !144
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !144
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !144
  store i64 2, ptr %field13, align 8, !dbg !144
  %sm14 = load ptr, ptr %sm, align 8, !dbg !145
  %v.i6415 = ptrtoint ptr %sm14 to i64, !dbg !145
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !145
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 1, !dbg !145
  %current_await_index18 = load i64, ptr %field17, align 8, !dbg !145
  %sub = sub i64 %current_await_index18, 1, !dbg !145
  %list_idx = alloca i64, align 8, !dbg !145
  store i64 %sub, ptr %list_idx, align 8, !dbg !145
    #dbg_declare(ptr %list_idx, !136, !DIExpression(), !146)
  %site_idx = alloca i64, align 8, !dbg !147
  store i64 %sub, ptr %site_idx, align 8, !dbg !147
    #dbg_declare(ptr %site_idx, !137, !DIExpression(), !148)
  %new_sites = alloca i64, align 8, !dbg !149
  %call19 = call i64 @List.new(), !dbg !149
  store i64 %call19, ptr %new_sites, align 8, !dbg !149
    #dbg_declare(ptr %new_sites, !138, !DIExpression(), !150)
  %i = alloca i64, align 8, !dbg !151
  store i64 0, ptr %i, align 8, !dbg !151
    #dbg_declare(ptr %i, !139, !DIExpression(), !152)
  %sm20 = load ptr, ptr %sm, align 8, !dbg !153
  %v.i6421 = ptrtoint ptr %sm20 to i64, !dbg !153
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !153
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 2, !dbg !153
  %await_sites = load i64, ptr %field23, align 8, !dbg !153
  %call24 = call i64 @List.len(i64 %await_sites), !dbg !153
  %total = alloca i64, align 8, !dbg !153
  store i64 %call24, ptr %total, align 8, !dbg !153
    #dbg_declare(ptr %total, !140, !DIExpression(), !154)
  br label %while.cond, !dbg !155

while.cond:                                       ; preds = %merge33, %merge9
  %i25 = load i64, ptr %i, align 8, !dbg !155
  %lt = icmp slt i64 %i25, %call24, !dbg !155
  %lt.i64 = zext i1 %lt to i64, !dbg !155
  %cond26 = trunc i64 %lt.i64 to i1, !dbg !155
  br i1 %cond26, label %while.body, label %while.end, !dbg !155

while.body:                                       ; preds = %while.cond
  %i27 = load i64, ptr %i, align 8, !dbg !155
  %eq28 = icmp eq i64 %i27, %sub, !dbg !155
  %eq.i6429 = zext i1 %eq28 to i64, !dbg !155
  %cond30 = trunc i64 %eq.i6429 to i1, !dbg !155
  br i1 %cond30, label %then31, label %else32, !dbg !155

while.end:                                        ; preds = %while.cond
  %new_sites59 = load i64, ptr %new_sites, align 8, !dbg !156
  %sm60 = load ptr, ptr %sm, align 8, !dbg !156
  %v.i6461 = ptrtoint ptr %sm60 to i64, !dbg !156
  %s.ptr62 = inttoptr i64 %v.i6461 to ptr, !dbg !156
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 2, !dbg !156
  store i64 %new_sites59, ptr %field63, align 8, !dbg !156
  ret i1 true, !dbg !157

then31:                                           ; preds = %while.body
  %site = alloca ptr, align 8, !dbg !158
  %sm34 = load ptr, ptr %sm, align 8, !dbg !158
  %v.i6435 = ptrtoint ptr %sm34 to i64, !dbg !158
  %s.ptr36 = inttoptr i64 %v.i6435 to ptr, !dbg !158
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 2, !dbg !158
  %await_sites38 = load i64, ptr %field37, align 8, !dbg !158
  %i39 = load i64, ptr %i, align 8, !dbg !158
  %idx = call i64 @List.__index(i64 %await_sites38, i64 %i39), !dbg !158
  store i64 %idx, ptr %site, align 8, !dbg !158
    #dbg_declare(ptr %site, !141, !DIExpression(), !159)
  %site40 = load ptr, ptr %site, align 8, !dbg !158
  %v.i6441 = ptrtoint ptr %site40 to i64, !dbg !158
  %a.ptr42 = inttoptr i64 %v.i6441 to ptr, !dbg !158
  %call43 = call i1 @await_site_suspend(ptr %a.ptr42), !dbg !158
  %p.nat44 = zext i1 %call43 to i64, !dbg !158
  %new_sites45 = load i64, ptr %new_sites, align 8, !dbg !158
  %site46 = load ptr, ptr %site, align 8, !dbg !158
  %v.i6447 = ptrtoint ptr %site46 to i64, !dbg !158
  %call48 = call i64 @List.push(i64 %new_sites45, i64 %v.i6447), !dbg !158
  br label %merge33, !dbg !158

else32:                                           ; preds = %while.body
  %new_sites49 = load i64, ptr %new_sites, align 8, !dbg !158
  %sm50 = load ptr, ptr %sm, align 8, !dbg !158
  %v.i6451 = ptrtoint ptr %sm50 to i64, !dbg !158
  %s.ptr52 = inttoptr i64 %v.i6451 to ptr, !dbg !158
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 2, !dbg !158
  %await_sites54 = load i64, ptr %field53, align 8, !dbg !158
  %i55 = load i64, ptr %i, align 8, !dbg !158
  %idx56 = call i64 @List.__index(i64 %await_sites54, i64 %i55), !dbg !158
  %call57 = call i64 @List.push(i64 %new_sites49, i64 %idx56), !dbg !158
  br label %merge33, !dbg !158

merge33:                                          ; preds = %else32, %then31
  %ifval = phi i64 [ %call48, %then31 ], [ %call57, %else32 ], !dbg !158
  %i58 = load i64, ptr %i, align 8, !dbg !160
  %add = add i64 %i58, 1, !dbg !160
  store i64 %add, ptr %i, align 8, !dbg !160
  br label %while.cond, !dbg !160
}

define i1 @state_machine_complete_await(ptr %0, i64 %1) !dbg !161 {
entry:
  %sm = alloca ptr, align 8, !dbg !157
  store ptr %0, ptr %sm, align 8, !dbg !157
  %value = alloca i64, align 8, !dbg !157
  store i64 %1, ptr %value, align 8, !dbg !157
  %sm1 = load ptr, ptr %sm, align 8, !dbg !157
  %v.i64 = ptrtoint ptr %sm1 to i64, !dbg !157
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !157
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !157
  %current_await_index = load i64, ptr %field, align 8, !dbg !157
  %eq = icmp eq i64 %current_await_index, 0, !dbg !157
  %eq.i64 = zext i1 %eq to i64, !dbg !157
  %cond = trunc i64 %eq.i64 to i1, !dbg !157
  br i1 %cond, label %then, label %else, !dbg !157

then:                                             ; preds = %entry
  ret i1 false, !dbg !169

else:                                             ; preds = %entry
  br label %merge, !dbg !169

merge:                                            ; preds = %else
  %sm2 = load ptr, ptr %sm, align 8, !dbg !169
  %v.i643 = ptrtoint ptr %sm2 to i64, !dbg !169
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !169
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !169
  %current_phase = load i64, ptr %field5, align 8, !dbg !169
  %a.ptr = inttoptr i64 %current_phase to ptr, !dbg !169
  %call = call i1 @phase_is_terminal(ptr %a.ptr), !dbg !169
  %p.nat = zext i1 %call to i64, !dbg !169
  %cond6 = trunc i64 %p.nat to i1, !dbg !169
  br i1 %cond6, label %then7, label %else8, !dbg !169

then7:                                            ; preds = %merge
  ret i1 false, !dbg !170

else8:                                            ; preds = %merge
  br label %merge9, !dbg !170

merge9:                                           ; preds = %else8
  %sm10 = load ptr, ptr %sm, align 8, !dbg !171
  %v.i6411 = ptrtoint ptr %sm10 to i64, !dbg !171
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !171
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !171
  store i64 1, ptr %field13, align 8, !dbg !171
  %sm14 = load ptr, ptr %sm, align 8, !dbg !172
  %v.i6415 = ptrtoint ptr %sm14 to i64, !dbg !172
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !172
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 1, !dbg !172
  %current_await_index18 = load i64, ptr %field17, align 8, !dbg !172
  %sub = sub i64 %current_await_index18, 1, !dbg !172
  %list_idx = alloca i64, align 8, !dbg !172
  store i64 %sub, ptr %list_idx, align 8, !dbg !172
    #dbg_declare(ptr %list_idx, !163, !DIExpression(), !173)
  %site_idx = alloca i64, align 8, !dbg !174
  store i64 %sub, ptr %site_idx, align 8, !dbg !174
    #dbg_declare(ptr %site_idx, !164, !DIExpression(), !175)
  %new_sites = alloca i64, align 8, !dbg !176
  %call19 = call i64 @List.new(), !dbg !176
  store i64 %call19, ptr %new_sites, align 8, !dbg !176
    #dbg_declare(ptr %new_sites, !165, !DIExpression(), !177)
  %i = alloca i64, align 8, !dbg !178
  store i64 0, ptr %i, align 8, !dbg !178
    #dbg_declare(ptr %i, !166, !DIExpression(), !179)
  %sm20 = load ptr, ptr %sm, align 8, !dbg !180
  %v.i6421 = ptrtoint ptr %sm20 to i64, !dbg !180
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !180
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 2, !dbg !180
  %await_sites = load i64, ptr %field23, align 8, !dbg !180
  %call24 = call i64 @List.len(i64 %await_sites), !dbg !180
  %total = alloca i64, align 8, !dbg !180
  store i64 %call24, ptr %total, align 8, !dbg !180
    #dbg_declare(ptr %total, !167, !DIExpression(), !181)
  br label %while.cond, !dbg !182

while.cond:                                       ; preds = %merge33, %merge9
  %i25 = load i64, ptr %i, align 8, !dbg !182
  %lt = icmp slt i64 %i25, %call24, !dbg !182
  %lt.i64 = zext i1 %lt to i64, !dbg !182
  %cond26 = trunc i64 %lt.i64 to i1, !dbg !182
  br i1 %cond26, label %while.body, label %while.end, !dbg !182

while.body:                                       ; preds = %while.cond
  %i27 = load i64, ptr %i, align 8, !dbg !182
  %eq28 = icmp eq i64 %i27, %sub, !dbg !182
  %eq.i6429 = zext i1 %eq28 to i64, !dbg !182
  %cond30 = trunc i64 %eq.i6429 to i1, !dbg !182
  br i1 %cond30, label %then31, label %else32, !dbg !182

while.end:                                        ; preds = %while.cond
  %new_sites60 = load i64, ptr %new_sites, align 8, !dbg !183
  %sm61 = load ptr, ptr %sm, align 8, !dbg !183
  %v.i6462 = ptrtoint ptr %sm61 to i64, !dbg !183
  %s.ptr63 = inttoptr i64 %v.i6462 to ptr, !dbg !183
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 2, !dbg !183
  store i64 %new_sites60, ptr %field64, align 8, !dbg !183
  %sm65 = load ptr, ptr %sm, align 8, !dbg !184
  %v.i6466 = ptrtoint ptr %sm65 to i64, !dbg !184
  %s.ptr67 = inttoptr i64 %v.i6466 to ptr, !dbg !184
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr67, i32 0, i32 1, !dbg !184
  %current_await_index69 = load i64, ptr %field68, align 8, !dbg !184
  %sm70 = load ptr, ptr %sm, align 8, !dbg !184
  %v.i6471 = ptrtoint ptr %sm70 to i64, !dbg !184
  %s.ptr72 = inttoptr i64 %v.i6471 to ptr, !dbg !184
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 4, !dbg !184
  store i64 %current_await_index69, ptr %field73, align 8, !dbg !184
  %sm74 = load ptr, ptr %sm, align 8, !dbg !185
  %v.i6475 = ptrtoint ptr %sm74 to i64, !dbg !185
  %s.ptr76 = inttoptr i64 %v.i6475 to ptr, !dbg !185
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 1, !dbg !185
  store i64 0, ptr %field77, align 8, !dbg !185
  ret i1 true, !dbg !186

then31:                                           ; preds = %while.body
  %site = alloca ptr, align 8, !dbg !187
  %sm34 = load ptr, ptr %sm, align 8, !dbg !187
  %v.i6435 = ptrtoint ptr %sm34 to i64, !dbg !187
  %s.ptr36 = inttoptr i64 %v.i6435 to ptr, !dbg !187
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 2, !dbg !187
  %await_sites38 = load i64, ptr %field37, align 8, !dbg !187
  %i39 = load i64, ptr %i, align 8, !dbg !187
  %idx = call i64 @List.__index(i64 %await_sites38, i64 %i39), !dbg !187
  store i64 %idx, ptr %site, align 8, !dbg !187
    #dbg_declare(ptr %site, !168, !DIExpression(), !188)
  %site40 = load ptr, ptr %site, align 8, !dbg !187
  %v.i6441 = ptrtoint ptr %site40 to i64, !dbg !187
  %value42 = load i64, ptr %value, align 8, !dbg !187
  %a.ptr43 = inttoptr i64 %v.i6441 to ptr, !dbg !187
  %call44 = call i1 @await_site_complete(ptr %a.ptr43, i64 %value42), !dbg !187
  %p.nat45 = zext i1 %call44 to i64, !dbg !187
  %new_sites46 = load i64, ptr %new_sites, align 8, !dbg !187
  %site47 = load ptr, ptr %site, align 8, !dbg !187
  %v.i6448 = ptrtoint ptr %site47 to i64, !dbg !187
  %call49 = call i64 @List.push(i64 %new_sites46, i64 %v.i6448), !dbg !187
  br label %merge33, !dbg !187

else32:                                           ; preds = %while.body
  %new_sites50 = load i64, ptr %new_sites, align 8, !dbg !187
  %sm51 = load ptr, ptr %sm, align 8, !dbg !187
  %v.i6452 = ptrtoint ptr %sm51 to i64, !dbg !187
  %s.ptr53 = inttoptr i64 %v.i6452 to ptr, !dbg !187
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 2, !dbg !187
  %await_sites55 = load i64, ptr %field54, align 8, !dbg !187
  %i56 = load i64, ptr %i, align 8, !dbg !187
  %idx57 = call i64 @List.__index(i64 %await_sites55, i64 %i56), !dbg !187
  %call58 = call i64 @List.push(i64 %new_sites50, i64 %idx57), !dbg !187
  br label %merge33, !dbg !187

merge33:                                          ; preds = %else32, %then31
  %ifval = phi i64 [ %call49, %then31 ], [ %call58, %else32 ], !dbg !187
  %i59 = load i64, ptr %i, align 8, !dbg !189
  %add = add i64 %i59, 1, !dbg !189
  store i64 %add, ptr %i, align 8, !dbg !189
  br label %while.cond, !dbg !189
}

define i1 @state_machine_finish(ptr %0, i64 %1) !dbg !190 {
entry:
  %sm = alloca ptr, align 8, !dbg !186
  store ptr %0, ptr %sm, align 8, !dbg !186
  %result = alloca i64, align 8, !dbg !186
  store i64 %1, ptr %result, align 8, !dbg !186
  %sm1 = load ptr, ptr %sm, align 8, !dbg !186
  %v.i64 = ptrtoint ptr %sm1 to i64, !dbg !186
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !186
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !186
  %current_phase = load i64, ptr %field, align 8, !dbg !186
  %a.ptr = inttoptr i64 %current_phase to ptr, !dbg !186
  %call = call i1 @phase_is_terminal(ptr %a.ptr), !dbg !186
  %p.nat = zext i1 %call to i64, !dbg !186
  %cond = trunc i64 %p.nat to i1, !dbg !186
  br i1 %cond, label %then, label %else, !dbg !186

then:                                             ; preds = %entry
  ret i1 false, !dbg !191

else:                                             ; preds = %entry
  br label %merge, !dbg !191

merge:                                            ; preds = %else
  %result2 = load i64, ptr %result, align 8, !dbg !192
  %sm3 = load ptr, ptr %sm, align 8, !dbg !192
  %v.i644 = ptrtoint ptr %sm3 to i64, !dbg !192
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !192
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 5, !dbg !192
  store i64 %result2, ptr %field6, align 8, !dbg !192
  %sm7 = load ptr, ptr %sm, align 8, !dbg !193
  %v.i648 = ptrtoint ptr %sm7 to i64, !dbg !193
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !193
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !193
  store i64 3, ptr %field10, align 8, !dbg !193
  %sm11 = load ptr, ptr %sm, align 8, !dbg !194
  %v.i6412 = ptrtoint ptr %sm11 to i64, !dbg !194
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !194
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !194
  store i64 0, ptr %field14, align 8, !dbg !194
  ret i1 true, !dbg !195
}

define i1 @state_machine_request_cancel(ptr %0) !dbg !196 {
entry:
  %sm = alloca ptr, align 8, !dbg !195
  store ptr %0, ptr %sm, align 8, !dbg !195
  %sm1 = load ptr, ptr %sm, align 8, !dbg !195
  %v.i64 = ptrtoint ptr %sm1 to i64, !dbg !195
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !195
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !195
  %current_phase = load i64, ptr %field, align 8, !dbg !195
  %a.ptr = inttoptr i64 %current_phase to ptr, !dbg !195
  %call = call i1 @phase_is_terminal(ptr %a.ptr), !dbg !195
  %p.nat = zext i1 %call to i64, !dbg !195
  %cond = trunc i64 %p.nat to i1, !dbg !195
  br i1 %cond, label %then, label %else, !dbg !195

then:                                             ; preds = %entry
  ret i1 false, !dbg !197

else:                                             ; preds = %entry
  br label %merge, !dbg !197

merge:                                            ; preds = %else
  %sm2 = load ptr, ptr %sm, align 8, !dbg !198
  %v.i643 = ptrtoint ptr %sm2 to i64, !dbg !198
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !198
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 6, !dbg !198
  store i64 1, ptr %field5, align 8, !dbg !198
  ret i1 true, !dbg !199
}

define i1 @state_machine_is_cancel_requested(ptr %0) !dbg !200 {
entry:
  %sm = alloca ptr, align 8, !dbg !199
  store ptr %0, ptr %sm, align 8, !dbg !199
  %sm1 = load ptr, ptr %sm, align 8, !dbg !201
  %v.i64 = ptrtoint ptr %sm1 to i64, !dbg !201
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !201
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !201
  %cancel_requested = load i64, ptr %field, align 8, !dbg !201
  %r.i1 = trunc i64 %cancel_requested to i1, !dbg !201
  ret i1 %r.i1, !dbg !201
}

define i1 @state_machine_accept_cancel(ptr %0) !dbg !202 {
entry:
  %sm = alloca ptr, align 8, !dbg !201
  store ptr %0, ptr %sm, align 8, !dbg !201
  %sm1 = load ptr, ptr %sm, align 8, !dbg !201
  %v.i64 = ptrtoint ptr %sm1 to i64, !dbg !201
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !201
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !201
  %current_phase = load i64, ptr %field, align 8, !dbg !201
  %a.ptr = inttoptr i64 %current_phase to ptr, !dbg !201
  %call = call i1 @phase_is_terminal(ptr %a.ptr), !dbg !201
  %p.nat = zext i1 %call to i64, !dbg !201
  %cond = trunc i64 %p.nat to i1, !dbg !201
  br i1 %cond, label %then, label %else, !dbg !201

then:                                             ; preds = %entry
  ret i1 false, !dbg !203

else:                                             ; preds = %entry
  br label %merge, !dbg !203

merge:                                            ; preds = %else
  %sm2 = load ptr, ptr %sm, align 8, !dbg !203
  %v.i643 = ptrtoint ptr %sm2 to i64, !dbg !203
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !203
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 6, !dbg !203
  %cancel_requested = load i64, ptr %field5, align 8, !dbg !203
  %not.cmp = icmp eq i64 %cancel_requested, 0, !dbg !203
  %not = zext i1 %not.cmp to i64, !dbg !203
  %cond6 = trunc i64 %not to i1, !dbg !203
  br i1 %cond6, label %then7, label %else8, !dbg !203

then7:                                            ; preds = %merge
  ret i1 false, !dbg !204

else8:                                            ; preds = %merge
  br label %merge9, !dbg !204

merge9:                                           ; preds = %else8
  %sm10 = load ptr, ptr %sm, align 8, !dbg !205
  %v.i6411 = ptrtoint ptr %sm10 to i64, !dbg !205
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !205
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !205
  store i64 4, ptr %field13, align 8, !dbg !205
  %sm14 = load ptr, ptr %sm, align 8, !dbg !206
  %v.i6415 = ptrtoint ptr %sm14 to i64, !dbg !206
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !206
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 1, !dbg !206
  store i64 0, ptr %field17, align 8, !dbg !206
  ret i1 true, !dbg !207
}

define ptr @state_machine_summary(ptr %0) !dbg !208 {
entry:
  %sm = alloca ptr, align 8, !dbg !207
  store ptr %0, ptr %sm, align 8, !dbg !207
  %sm1 = load ptr, ptr %sm, align 8, !dbg !212
  %v.i64 = ptrtoint ptr %sm1 to i64, !dbg !212
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !212
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !212
  %current_phase = load i64, ptr %field, align 8, !dbg !212
  %a.ptr = inttoptr i64 %current_phase to ptr, !dbg !212
  %call = call ptr @phase_name(ptr %a.ptr), !dbg !212
  %r.nat = ptrtoint ptr %call to i64, !dbg !212
  %pname = alloca i64, align 8, !dbg !212
  store i64 %r.nat, ptr %pname, align 8, !dbg !212
    #dbg_declare(ptr %pname, !210, !DIExpression(), !213)
  %sm2 = load ptr, ptr %sm, align 8, !dbg !214
  %v.i643 = ptrtoint ptr %sm2 to i64, !dbg !214
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !214
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !214
  %await_sites = load i64, ptr %field5, align 8, !dbg !214
  %call6 = call i64 @List.len(i64 %await_sites), !dbg !214
  %site_count = alloca i64, align 8, !dbg !214
  store i64 %call6, ptr %site_count, align 8, !dbg !214
    #dbg_declare(ptr %site_count, !211, !DIExpression(), !215)
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 %r.nat), !dbg !216
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !216
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !216
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !216
  %sm9 = load ptr, ptr %sm, align 8, !dbg !216
  %field10 = call i64 @StateMachine.__field_get_current_await_index(ptr %sm9), !dbg !216
  %istr = call ptr @__vela_i64_to_string(i64 %field10), !dbg !216
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !216
  %concat11 = call ptr @__vela_string_concat(i64 %concat.i648, i64 %istr.i64), !dbg !216
  %concat.i6412 = ptrtoint ptr %concat11 to i64, !dbg !216
  %concat13 = call ptr @__vela_string_concat(i64 %concat.i6412, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !216
  %concat.i6414 = ptrtoint ptr %concat13 to i64, !dbg !216
  %istr15 = call ptr @__vela_i64_to_string(i64 %call6), !dbg !216
  %istr.i6416 = ptrtoint ptr %istr15 to i64, !dbg !216
  %concat17 = call ptr @__vela_string_concat(i64 %concat.i6414, i64 %istr.i6416), !dbg !216
  %concat.i6418 = ptrtoint ptr %concat17 to i64, !dbg !216
  %concat19 = call ptr @__vela_string_concat(i64 %concat.i6418, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !216
  %concat.i6420 = ptrtoint ptr %concat19 to i64, !dbg !216
  %sm21 = load ptr, ptr %sm, align 8, !dbg !216
  %field22 = call i64 @StateMachine.__field_get_resume_point(ptr %sm21), !dbg !216
  %istr23 = call ptr @__vela_i64_to_string(i64 %field22), !dbg !216
  %istr.i6424 = ptrtoint ptr %istr23 to i64, !dbg !216
  %concat25 = call ptr @__vela_string_concat(i64 %concat.i6420, i64 %istr.i6424), !dbg !216
  %concat.i6426 = ptrtoint ptr %concat25 to i64, !dbg !216
  %concat27 = call ptr @__vela_string_concat(i64 %concat.i6426, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !216
  %concat.i6428 = ptrtoint ptr %concat27 to i64, !dbg !216
  %sm29 = load ptr, ptr %sm, align 8, !dbg !216
  %field30 = call i64 @StateMachine.__field_get_result_value(ptr %sm29), !dbg !216
  %istr31 = call ptr @__vela_i64_to_string(i64 %field30), !dbg !216
  %istr.i6432 = ptrtoint ptr %istr31 to i64, !dbg !216
  %concat33 = call ptr @__vela_string_concat(i64 %concat.i6428, i64 %istr.i6432), !dbg !216
  %concat.i6434 = ptrtoint ptr %concat33 to i64, !dbg !216
  %concat35 = call ptr @__vela_string_concat(i64 %concat.i6434, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !216
  %concat.i6436 = ptrtoint ptr %concat35 to i64, !dbg !216
  %ret.ptr = inttoptr i64 %concat.i6436 to ptr, !dbg !216
  ret ptr %ret.ptr, !dbg !216
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/async/await_state.vl", directory: ".")
!2 = distinct !DISubprogram(name: "await_state_name", linkageName: "await_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 64, column: 32, scope: !2)
!6 = !DILocation(line: 60, column: 36, scope: !2)
!7 = !DILocation(line: 61, column: 33, scope: !2)
!8 = !DILocation(line: 62, column: 35, scope: !2)
!9 = !DILocation(line: 63, column: 35, scope: !2)
!10 = distinct !DISubprogram(name: "await_state_is_terminal", linkageName: "await_state_is_terminal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 74, column: 16, scope: !10)
!12 = !DILocation(line: 72, column: 35, scope: !10)
!13 = !DILocation(line: 73, column: 32, scope: !10)
!14 = distinct !DISubprogram(name: "new_await_site", linkageName: "new_await_site", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 103, column: 5, scope: !14)
!16 = distinct !DISubprogram(name: "await_site_begin_poll", linkageName: "await_site_begin_poll", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 118, column: 9, scope: !16)
!18 = !DILocation(line: 123, column: 16, scope: !16)
!19 = !DILocation(line: 125, column: 16, scope: !16)
!20 = !DILocation(line: 126, column: 24, scope: !16)
!21 = !DILocation(line: 127, column: 5, scope: !16)
!22 = distinct !DISubprogram(name: "await_site_suspend", linkageName: "await_site_suspend", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 135, column: 16, scope: !22)
!24 = !DILocation(line: 137, column: 16, scope: !22)
!25 = !DILocation(line: 138, column: 5, scope: !22)
!26 = distinct !DISubprogram(name: "await_site_complete", linkageName: "await_site_complete", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = !DILocation(line: 146, column: 16, scope: !26)
!28 = !DILocation(line: 148, column: 23, scope: !26)
!29 = !DILocation(line: 149, column: 16, scope: !26)
!30 = !DILocation(line: 150, column: 5, scope: !26)
!31 = distinct !DISubprogram(name: "await_site_fail", linkageName: "await_site_fail", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = !DILocation(line: 158, column: 16, scope: !31)
!33 = !DILocation(line: 160, column: 16, scope: !31)
!34 = !DILocation(line: 161, column: 5, scope: !31)
!35 = distinct !DISubprogram(name: "await_site_is_active", linkageName: "await_site_is_active", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = !DILocation(line: 170, column: 16, scope: !35)
!37 = !DILocation(line: 168, column: 33, scope: !35)
!38 = !DILocation(line: 169, column: 35, scope: !35)
!39 = distinct !DISubprogram(name: "await_site_has_result", linkageName: "await_site_has_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!40 = !DILocation(line: 179, column: 16, scope: !39)
!41 = !DILocation(line: 178, column: 35, scope: !39)
!42 = distinct !DISubprogram(name: "await_site_summary", linkageName: "await_site_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !43)
!43 = !{!44}
!44 = !DILocalVariable(name: "sname", scope: !42, file: !1, line: 185, type: !45)
!45 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!46 = !DILocation(line: 185, column: 5, scope: !42)
!47 = !DILocation(line: 185, scope: !42)
!48 = !DILocation(line: 186, column: 5, scope: !42)
!49 = distinct !DISubprogram(name: "phase_name", linkageName: "phase_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!50 = !DILocation(line: 220, column: 42, scope: !49)
!51 = !DILocation(line: 216, column: 38, scope: !49)
!52 = !DILocation(line: 217, column: 40, scope: !49)
!53 = !DILocation(line: 218, column: 42, scope: !49)
!54 = !DILocation(line: 219, column: 42, scope: !49)
!55 = distinct !DISubprogram(name: "phase_is_terminal", linkageName: "phase_is_terminal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!56 = !DILocation(line: 229, column: 16, scope: !55)
!57 = !DILocation(line: 227, column: 42, scope: !55)
!58 = !DILocation(line: 228, column: 42, scope: !55)
!59 = distinct !DISubprogram(name: "is_valid_phase_transition", linkageName: "is_valid_phase_transition", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!60 = !DILocation(line: 263, column: 13, scope: !59)
!61 = !DILocation(line: 241, column: 24, scope: !59)
!62 = !DILocation(line: 239, column: 48, scope: !59)
!63 = !DILocation(line: 240, column: 50, scope: !59)
!64 = !DILocation(line: 249, column: 24, scope: !59)
!65 = !DILocation(line: 246, column: 50, scope: !59)
!66 = !DILocation(line: 247, column: 50, scope: !59)
!67 = !DILocation(line: 248, column: 50, scope: !59)
!68 = !DILocation(line: 256, column: 24, scope: !59)
!69 = !DILocation(line: 254, column: 48, scope: !59)
!70 = !DILocation(line: 255, column: 50, scope: !59)
!71 = !DILocation(line: 260, column: 13, scope: !59)
!72 = distinct !DISubprogram(name: "new_state_machine", linkageName: "new_state_machine", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!73 = !DILocation(line: 296, column: 5, scope: !72)
!74 = distinct !DISubprogram(name: "state_machine_add_await", linkageName: "state_machine_add_await", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !75)
!75 = !{!76, !77, !78, !79}
!76 = !DILocalVariable(name: "len", scope: !74, file: !1, line: 315, type: !45)
!77 = !DILocalVariable(name: "id_i64", scope: !74, file: !1, line: 316, type: !45)
!78 = !DILocalVariable(name: "id", scope: !74, file: !1, line: 317, type: !45)
!79 = !DILocalVariable(name: "site", scope: !74, file: !1, line: 318, type: !45)
!80 = !DILocation(line: 313, column: 16, scope: !74)
!81 = !DILocation(line: 315, column: 5, scope: !74)
!82 = !DILocation(line: 315, scope: !74)
!83 = !DILocation(line: 316, column: 5, scope: !74)
!84 = !DILocation(line: 316, scope: !74)
!85 = !DILocation(line: 317, column: 5, scope: !74)
!86 = !DILocation(line: 317, scope: !74)
!87 = !DILocation(line: 318, column: 5, scope: !74)
!88 = !DILocation(line: 318, scope: !74)
!89 = !DILocation(line: 320, column: 5, scope: !74)
!90 = distinct !DISubprogram(name: "state_machine_begin_await", linkageName: "state_machine_begin_await", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !91)
!91 = !{!92, !93, !94, !95, !96, !97, !98, !99, !100, !101}
!92 = !DILocalVariable(name: "len", scope: !90, file: !1, line: 335, type: !45)
!93 = !DILocalVariable(name: "idx", scope: !90, file: !1, line: 336, type: !45)
!94 = !DILocalVariable(name: "list_idx", scope: !90, file: !1, line: 352, type: !45)
!95 = !DILocalVariable(name: "site_idx", scope: !90, file: !1, line: 353, type: !45)
!96 = !DILocalVariable(name: "target_site", scope: !90, file: !1, line: 354, type: !45)
!97 = !DILocalVariable(name: "new_sites", scope: !90, file: !1, line: 359, type: !45)
!98 = !DILocalVariable(name: "i", scope: !90, file: !1, line: 360, type: !45)
!99 = !DILocalVariable(name: "total", scope: !90, file: !1, line: 361, type: !45)
!100 = !DILocalVariable(name: "site", scope: !90, file: !1, line: 364, type: !45)
!101 = !DILocalVariable(name: "ok", scope: !90, file: !1, line: 365, type: !45)
!102 = !DILocation(line: 329, column: 9, scope: !90)
!103 = !DILocation(line: 333, column: 9, scope: !90)
!104 = !DILocation(line: 335, column: 5, scope: !90)
!105 = !DILocation(line: 335, scope: !90)
!106 = !DILocation(line: 336, column: 5, scope: !90)
!107 = !DILocation(line: 336, scope: !90)
!108 = !DILocation(line: 338, column: 9, scope: !90)
!109 = !DILocation(line: 346, column: 30, scope: !90)
!110 = !DILocation(line: 350, column: 28, scope: !90)
!111 = !DILocation(line: 352, column: 5, scope: !90)
!112 = !DILocation(line: 352, scope: !90)
!113 = !DILocation(line: 353, column: 5, scope: !90)
!114 = !DILocation(line: 353, scope: !90)
!115 = !DILocation(line: 354, column: 5, scope: !90)
!116 = !DILocation(line: 354, scope: !90)
!117 = !DILocation(line: 343, column: 30, scope: !90)
!118 = !DILocation(line: 356, column: 9, scope: !90)
!119 = !DILocation(line: 359, column: 5, scope: !90)
!120 = !DILocation(line: 359, scope: !90)
!121 = !DILocation(line: 360, column: 5, scope: !90)
!122 = !DILocation(line: 360, scope: !90)
!123 = !DILocation(line: 361, column: 5, scope: !90)
!124 = !DILocation(line: 361, scope: !90)
!125 = !DILocation(line: 362, column: 5, scope: !90)
!126 = !DILocation(line: 375, column: 20, scope: !90)
!127 = !DILocation(line: 376, column: 5, scope: !90)
!128 = !DILocation(line: 364, column: 13, scope: !90)
!129 = !DILocation(line: 364, scope: !90)
!130 = !DILocation(line: 365, column: 13, scope: !90)
!131 = !DILocation(line: 365, scope: !90)
!132 = !DILocation(line: 367, column: 17, scope: !90)
!133 = !DILocation(line: 373, column: 11, scope: !90)
!134 = distinct !DISubprogram(name: "state_machine_suspend", linkageName: "state_machine_suspend", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !135)
!135 = !{!136, !137, !138, !139, !140, !141}
!136 = !DILocalVariable(name: "list_idx", scope: !134, file: !1, line: 391, type: !45)
!137 = !DILocalVariable(name: "site_idx", scope: !134, file: !1, line: 392, type: !45)
!138 = !DILocalVariable(name: "new_sites", scope: !134, file: !1, line: 393, type: !45)
!139 = !DILocalVariable(name: "i", scope: !134, file: !1, line: 394, type: !45)
!140 = !DILocalVariable(name: "total", scope: !134, file: !1, line: 395, type: !45)
!141 = !DILocalVariable(name: "site", scope: !134, file: !1, line: 398, type: !45)
!142 = !DILocation(line: 384, column: 9, scope: !134)
!143 = !DILocation(line: 387, column: 9, scope: !134)
!144 = !DILocation(line: 389, column: 22, scope: !134)
!145 = !DILocation(line: 391, column: 5, scope: !134)
!146 = !DILocation(line: 391, scope: !134)
!147 = !DILocation(line: 392, column: 5, scope: !134)
!148 = !DILocation(line: 392, scope: !134)
!149 = !DILocation(line: 393, column: 5, scope: !134)
!150 = !DILocation(line: 393, scope: !134)
!151 = !DILocation(line: 394, column: 5, scope: !134)
!152 = !DILocation(line: 394, scope: !134)
!153 = !DILocation(line: 395, column: 5, scope: !134)
!154 = !DILocation(line: 395, scope: !134)
!155 = !DILocation(line: 396, column: 5, scope: !134)
!156 = !DILocation(line: 406, column: 20, scope: !134)
!157 = !DILocation(line: 407, column: 5, scope: !134)
!158 = !DILocation(line: 398, column: 13, scope: !134)
!159 = !DILocation(line: 398, scope: !134)
!160 = !DILocation(line: 404, column: 11, scope: !134)
!161 = distinct !DISubprogram(name: "state_machine_complete_await", linkageName: "state_machine_complete_await", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !162)
!162 = !{!163, !164, !165, !166, !167, !168}
!163 = !DILocalVariable(name: "list_idx", scope: !161, file: !1, line: 422, type: !45)
!164 = !DILocalVariable(name: "site_idx", scope: !161, file: !1, line: 423, type: !45)
!165 = !DILocalVariable(name: "new_sites", scope: !161, file: !1, line: 424, type: !45)
!166 = !DILocalVariable(name: "i", scope: !161, file: !1, line: 425, type: !45)
!167 = !DILocalVariable(name: "total", scope: !161, file: !1, line: 426, type: !45)
!168 = !DILocalVariable(name: "site", scope: !161, file: !1, line: 429, type: !45)
!169 = !DILocation(line: 415, column: 9, scope: !161)
!170 = !DILocation(line: 418, column: 9, scope: !161)
!171 = !DILocation(line: 420, column: 22, scope: !161)
!172 = !DILocation(line: 422, column: 5, scope: !161)
!173 = !DILocation(line: 422, scope: !161)
!174 = !DILocation(line: 423, column: 5, scope: !161)
!175 = !DILocation(line: 423, scope: !161)
!176 = !DILocation(line: 424, column: 5, scope: !161)
!177 = !DILocation(line: 424, scope: !161)
!178 = !DILocation(line: 425, column: 5, scope: !161)
!179 = !DILocation(line: 425, scope: !161)
!180 = !DILocation(line: 426, column: 5, scope: !161)
!181 = !DILocation(line: 426, scope: !161)
!182 = !DILocation(line: 427, column: 5, scope: !161)
!183 = !DILocation(line: 437, column: 20, scope: !161)
!184 = !DILocation(line: 438, column: 21, scope: !161)
!185 = !DILocation(line: 439, column: 28, scope: !161)
!186 = !DILocation(line: 440, column: 5, scope: !161)
!187 = !DILocation(line: 429, column: 13, scope: !161)
!188 = !DILocation(line: 429, scope: !161)
!189 = !DILocation(line: 435, column: 11, scope: !161)
!190 = distinct !DISubprogram(name: "state_machine_finish", linkageName: "state_machine_finish", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!191 = !DILocation(line: 448, column: 9, scope: !190)
!192 = !DILocation(line: 450, column: 21, scope: !190)
!193 = !DILocation(line: 451, column: 22, scope: !190)
!194 = !DILocation(line: 452, column: 28, scope: !190)
!195 = !DILocation(line: 453, column: 5, scope: !190)
!196 = distinct !DISubprogram(name: "state_machine_request_cancel", linkageName: "state_machine_request_cancel", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!197 = !DILocation(line: 462, column: 9, scope: !196)
!198 = !DILocation(line: 464, column: 25, scope: !196)
!199 = !DILocation(line: 465, column: 5, scope: !196)
!200 = distinct !DISubprogram(name: "state_machine_is_cancel_requested", linkageName: "state_machine_is_cancel_requested", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!201 = !DILocation(line: 471, column: 5, scope: !200)
!202 = distinct !DISubprogram(name: "state_machine_accept_cancel", linkageName: "state_machine_accept_cancel", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!203 = !DILocation(line: 480, column: 9, scope: !202)
!204 = !DILocation(line: 483, column: 9, scope: !202)
!205 = !DILocation(line: 485, column: 22, scope: !202)
!206 = !DILocation(line: 486, column: 28, scope: !202)
!207 = !DILocation(line: 487, column: 5, scope: !202)
!208 = distinct !DISubprogram(name: "state_machine_summary", linkageName: "state_machine_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !209)
!209 = !{!210, !211}
!210 = !DILocalVariable(name: "pname", scope: !208, file: !1, line: 496, type: !45)
!211 = !DILocalVariable(name: "site_count", scope: !208, file: !1, line: 497, type: !45)
!212 = !DILocation(line: 496, column: 5, scope: !208)
!213 = !DILocation(line: 496, scope: !208)
!214 = !DILocation(line: 497, column: 5, scope: !208)
!215 = !DILocation(line: 497, scope: !208)
!216 = !DILocation(line: 498, column: 5, scope: !208)
