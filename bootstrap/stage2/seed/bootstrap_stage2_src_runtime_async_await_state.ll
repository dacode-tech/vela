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

define i64 @await_state_name(i64 %0) !dbg !2 {
entry:
  %state = alloca i64, align 8
  store i64 %0, ptr %state, align 8
  %state1 = load i64, ptr %state, align 8, !tbaa !5
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %state1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !9
  ret i64 %match.val, !dbg !9

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !10

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !10
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !10

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !11

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !11
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !11

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !12

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !12
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !12

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !13

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !13
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !13

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !9
}

define i64 @await_state_is_terminal(i64 %0) !dbg !14 {
entry:
  %state = alloca i64, align 8, !dbg !9
  store i64 %0, ptr %state, align 8, !dbg !9
  %state1 = load i64, ptr %state, align 8, !dbg !9, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !9
  store i64 0, ptr %match.res, align 8, !dbg !9
  %tag = and i64 %state1, 255, !dbg !9
  %match.cmp = icmp eq i64 %tag, 3, !dbg !9
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !9

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !15
  ret i64 %match.val, !dbg !15

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !16

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 4, !dbg !16
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !16

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !17

match.next4:                                      ; preds = %match.next
  br label %match.arm5, !dbg !17

match.arm5:                                       ; preds = %match.next4
  ret i64 0, !dbg !15
}

define i64 @AwaitSite.__field_get_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !15
  %id = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %id, !dbg !15
}

define i64 @AwaitSite.__field_set_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @AwaitSite.__field_get_state(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !15
  %state = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %state, !dbg !15
}

define i64 @AwaitSite.__field_set_state(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @AwaitSite.__field_get_inner_task_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !15
  %inner_task_id = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %inner_task_id, !dbg !15
}

define i64 @AwaitSite.__field_set_inner_task_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @AwaitSite.__field_get_result_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !15
  %result_value = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %result_value, !dbg !15
}

define i64 @AwaitSite.__field_set_result_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @AwaitSite.__field_get_source_line(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !15
  %source_line = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %source_line, !dbg !15
}

define i64 @AwaitSite.__field_set_source_line(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @AwaitSite.__field_get_source_col(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !15
  %source_col = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %source_col, !dbg !15
}

define i64 @AwaitSite.__field_set_source_col(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !15
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define i64 @new_await_site(i64 %0, i64 %1, i64 %2) !dbg !18 {
entry:
  %id = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %id, align 8, !dbg !15
  %source_line = alloca i64, align 8, !dbg !15
  store i64 %1, ptr %source_line, align 8, !dbg !15
  %source_col = alloca i64, align 8, !dbg !15
  store i64 %2, ptr %source_col, align 8, !dbg !15
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !19
  %id1 = load i64, ptr %id, align 8, !dbg !19, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !19
  store i64 %id1, ptr %field, align 8, !dbg !19
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !19
  store i64 0, ptr %field2, align 8, !dbg !19
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !19
  store i64 0, ptr %field3, align 8, !dbg !19
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !19
  store i64 0, ptr %field4, align 8, !dbg !19
  %source_line5 = load i64, ptr %source_line, align 8, !dbg !19, !tbaa !5
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !19
  store i64 %source_line5, ptr %field6, align 8, !dbg !19
  %source_col7 = load i64, ptr %source_col, align 8, !dbg !19, !tbaa !5
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !19
  store i64 %source_col7, ptr %field8, align 8, !dbg !19
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !19
  ret i64 %struct.i64, !dbg !19
}

declare noalias ptr @malloc(i32)

define i64 @await_site_begin_poll(i64 %0, i64 %1) !dbg !20 {
entry:
  %site = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %site, align 8, !dbg !19
  %inner_task_id = alloca i64, align 8, !dbg !19
  store i64 %1, ptr %inner_task_id, align 8, !dbg !19
  %site1 = load i64, ptr %site, align 8, !dbg !19, !tbaa !5
  %s.ptr = inttoptr i64 %site1 to ptr, !dbg !19
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !19
  %state = load i64, ptr %field, align 8, !dbg !19
  %call = call i64 @await_state_is_terminal(i64 %state), !dbg !19
  %cond = trunc i64 %call to i1, !dbg !19
  br i1 %cond, label %then, label %else, !dbg !19

then:                                             ; preds = %entry
  ret i64 0, !dbg !21

else:                                             ; preds = %entry
  br label %merge, !dbg !21

merge:                                            ; preds = %else
  %site2 = load i64, ptr %site, align 8, !dbg !21, !tbaa !5
  %s.ptr3 = inttoptr i64 %site2 to ptr, !dbg !21
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !21
  %state5 = load i64, ptr %field4, align 8, !dbg !21
  %match.res = alloca i64, align 8, !dbg !21
  store i64 0, ptr %match.res, align 8, !dbg !21
  %tag = and i64 %state5, 255, !dbg !21
  %match.cmp = icmp eq i64 %tag, 0, !dbg !21
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !21

match.end:                                        ; preds = %match.arm6, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !22
  %site10 = load i64, ptr %site, align 8, !dbg !23, !tbaa !5
  %s.ptr11 = inttoptr i64 %site10 to ptr, !dbg !23
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !23
  store i64 1, ptr %field12, align 8, !dbg !23
  %inner_task_id13 = load i64, ptr %inner_task_id, align 8, !dbg !24, !tbaa !5
  %site14 = load i64, ptr %site, align 8, !dbg !24, !tbaa !5
  %s.ptr15 = inttoptr i64 %site14 to ptr, !dbg !24
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 2, !dbg !24
  store i64 %inner_task_id13, ptr %field16, align 8, !dbg !24
  ret i64 1, !dbg !25

match.arm:                                        ; preds = %merge
  br label %match.end, !dbg !21

match.next:                                       ; preds = %merge
  %match.cmp7 = icmp eq i64 %tag, 2, !dbg !21
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !21

match.arm6:                                       ; preds = %match.next
  br label %match.end, !dbg !21

match.next8:                                      ; preds = %match.next
  br label %match.arm9, !dbg !21

match.arm9:                                       ; preds = %match.next8
  ret i64 0, !dbg !22
}

define i64 @await_site_suspend(i64 %0) !dbg !26 {
entry:
  %site = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %site, align 8, !dbg !25
  %site1 = load i64, ptr %site, align 8, !dbg !25, !tbaa !5
  %s.ptr = inttoptr i64 %site1 to ptr, !dbg !25
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !25
  %state = load i64, ptr %field, align 8, !dbg !25
  %match.res = alloca i64, align 8, !dbg !25
  store i64 0, ptr %match.res, align 8, !dbg !25
  %tag = and i64 %state, 255, !dbg !25
  %match.cmp = icmp eq i64 %tag, 1, !dbg !25
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !25

match.end:                                        ; preds = %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !27
  %site3 = load i64, ptr %site, align 8, !dbg !28, !tbaa !5
  %s.ptr4 = inttoptr i64 %site3 to ptr, !dbg !28
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !28
  store i64 2, ptr %field5, align 8, !dbg !28
  ret i64 1, !dbg !29

match.arm:                                        ; preds = %entry
  br label %match.end, !dbg !25

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !25

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !27
}

define i64 @await_site_complete(i64 %0, i64 %1) !dbg !30 {
entry:
  %site = alloca i64, align 8, !dbg !29
  store i64 %0, ptr %site, align 8, !dbg !29
  %value = alloca i64, align 8, !dbg !29
  store i64 %1, ptr %value, align 8, !dbg !29
  %site1 = load i64, ptr %site, align 8, !dbg !29, !tbaa !5
  %s.ptr = inttoptr i64 %site1 to ptr, !dbg !29
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !29
  %state = load i64, ptr %field, align 8, !dbg !29
  %match.res = alloca i64, align 8, !dbg !29
  store i64 0, ptr %match.res, align 8, !dbg !29
  %tag = and i64 %state, 255, !dbg !29
  %match.cmp = icmp eq i64 %tag, 1, !dbg !29
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !29

match.end:                                        ; preds = %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !31
  %value3 = load i64, ptr %value, align 8, !dbg !32, !tbaa !5
  %site4 = load i64, ptr %site, align 8, !dbg !32, !tbaa !5
  %s.ptr5 = inttoptr i64 %site4 to ptr, !dbg !32
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 3, !dbg !32
  store i64 %value3, ptr %field6, align 8, !dbg !32
  %site7 = load i64, ptr %site, align 8, !dbg !33, !tbaa !5
  %s.ptr8 = inttoptr i64 %site7 to ptr, !dbg !33
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !33
  store i64 3, ptr %field9, align 8, !dbg !33
  ret i64 1, !dbg !34

match.arm:                                        ; preds = %entry
  br label %match.end, !dbg !29

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !29

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !31
}

define i64 @await_site_fail(i64 %0) !dbg !35 {
entry:
  %site = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %site, align 8, !dbg !34
  %site1 = load i64, ptr %site, align 8, !dbg !34, !tbaa !5
  %s.ptr = inttoptr i64 %site1 to ptr, !dbg !34
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !34
  %state = load i64, ptr %field, align 8, !dbg !34
  %match.res = alloca i64, align 8, !dbg !34
  store i64 0, ptr %match.res, align 8, !dbg !34
  %tag = and i64 %state, 255, !dbg !34
  %match.cmp = icmp eq i64 %tag, 1, !dbg !34
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !34

match.end:                                        ; preds = %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !36
  %site3 = load i64, ptr %site, align 8, !dbg !37, !tbaa !5
  %s.ptr4 = inttoptr i64 %site3 to ptr, !dbg !37
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !37
  store i64 4, ptr %field5, align 8, !dbg !37
  ret i64 1, !dbg !38

match.arm:                                        ; preds = %entry
  br label %match.end, !dbg !34

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !34

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !36
}

define i64 @await_site_is_active(i64 %0) !dbg !39 {
entry:
  %site = alloca i64, align 8, !dbg !38
  store i64 %0, ptr %site, align 8, !dbg !38
  %site1 = load i64, ptr %site, align 8, !dbg !38, !tbaa !5
  %s.ptr = inttoptr i64 %site1 to ptr, !dbg !38
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !38
  %state = load i64, ptr %field, align 8, !dbg !38
  %match.res = alloca i64, align 8, !dbg !38
  store i64 0, ptr %match.res, align 8, !dbg !38
  %tag = and i64 %state, 255, !dbg !38
  %match.cmp = icmp eq i64 %tag, 1, !dbg !38
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !38

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !40
  ret i64 %match.val, !dbg !40

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !41

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 2, !dbg !41
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !41

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !42

match.next4:                                      ; preds = %match.next
  br label %match.arm5, !dbg !42

match.arm5:                                       ; preds = %match.next4
  ret i64 0, !dbg !40
}

define i64 @await_site_has_result(i64 %0) !dbg !43 {
entry:
  %site = alloca i64, align 8, !dbg !40
  store i64 %0, ptr %site, align 8, !dbg !40
  %site1 = load i64, ptr %site, align 8, !dbg !40, !tbaa !5
  %s.ptr = inttoptr i64 %site1 to ptr, !dbg !40
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !40
  %state = load i64, ptr %field, align 8, !dbg !40
  %match.res = alloca i64, align 8, !dbg !40
  store i64 0, ptr %match.res, align 8, !dbg !40
  %tag = and i64 %state, 255, !dbg !40
  %match.cmp = icmp eq i64 %tag, 3, !dbg !40
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !40

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !44
  ret i64 %match.val, !dbg !44

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !45

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !45

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !44
}

define i64 @await_site_summary(i64 %0) !dbg !46 {
entry:
  %site = alloca i64, align 8, !dbg !44
  store i64 %0, ptr %site, align 8, !dbg !44
  %site1 = load i64, ptr %site, align 8, !dbg !50, !tbaa !5
  %s.ptr = inttoptr i64 %site1 to ptr, !dbg !50
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !50
  %state = load i64, ptr %field, align 8, !dbg !50
  %call = call i64 @await_state_name(i64 %state), !dbg !50
  %sname = alloca i64, align 8, !dbg !50
  store i64 %call, ptr %sname, align 8, !dbg !50
    #dbg_declare(ptr %sname, !48, !DIExpression(), !51)
  %site2 = load i64, ptr %site, align 8, !dbg !52, !tbaa !5
  %s.ptr3 = inttoptr i64 %site2 to ptr, !dbg !52
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !52
  %id = load i64, ptr %field4, align 8, !dbg !52
  %istr = call i64 @__vela_i64_to_string(i64 %id), !dbg !52
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %istr), !dbg !52
  %concat5 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !52
  %concat6 = call i64 @__vela_string_concat(i64 %concat5, i64 %call), !dbg !52
  %concat7 = call i64 @__vela_string_concat(i64 %concat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !52
  %site8 = load i64, ptr %site, align 8, !dbg !52, !tbaa !5
  %s.ptr9 = inttoptr i64 %site8 to ptr, !dbg !52
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !52
  %inner_task_id = load i64, ptr %field10, align 8, !dbg !52
  %istr11 = call i64 @__vela_i64_to_string(i64 %inner_task_id), !dbg !52
  %concat12 = call i64 @__vela_string_concat(i64 %concat7, i64 %istr11), !dbg !52
  %concat13 = call i64 @__vela_string_concat(i64 %concat12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !52
  %site14 = load i64, ptr %site, align 8, !dbg !52, !tbaa !5
  %s.ptr15 = inttoptr i64 %site14 to ptr, !dbg !52
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 4, !dbg !52
  %source_line = load i64, ptr %field16, align 8, !dbg !52
  %istr17 = call i64 @__vela_i64_to_string(i64 %source_line), !dbg !52
  %concat18 = call i64 @__vela_string_concat(i64 %concat13, i64 %istr17), !dbg !52
  %concat19 = call i64 @__vela_string_concat(i64 %concat18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !52
  %site20 = load i64, ptr %site, align 8, !dbg !52, !tbaa !5
  %s.ptr21 = inttoptr i64 %site20 to ptr, !dbg !52
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 5, !dbg !52
  %source_col = load i64, ptr %field22, align 8, !dbg !52
  %istr23 = call i64 @__vela_i64_to_string(i64 %source_col), !dbg !52
  %concat24 = call i64 @__vela_string_concat(i64 %concat19, i64 %istr23), !dbg !52
  %concat25 = call i64 @__vela_string_concat(i64 %concat24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !52
  ret i64 %concat25, !dbg !52
}

declare i64 @__vela_i64_to_string(i64)

declare i64 @__vela_string_concat(i64, i64)

define i64 @StateMachinePhase.Start() {
entry:
  ret i64 0, !dbg !52
}

define i64 @StateMachinePhase.Running() {
entry:
  ret i64 1, !dbg !52
}

define i64 @StateMachinePhase.Suspended() {
entry:
  ret i64 2, !dbg !52
}

define i64 @StateMachinePhase.Completed() {
entry:
  ret i64 3, !dbg !52
}

define i64 @StateMachinePhase.Cancelled() {
entry:
  ret i64 4, !dbg !52
}

define i64 @phase_name(i64 %0) !dbg !53 {
entry:
  %phase = alloca i64, align 8, !dbg !52
  store i64 %0, ptr %phase, align 8, !dbg !52
  %phase1 = load i64, ptr %phase, align 8, !dbg !52, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !52
  store i64 0, ptr %match.res, align 8, !dbg !52
  %tag = and i64 %phase1, 255, !dbg !52
  %match.cmp = icmp eq i64 %tag, 0, !dbg !52
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !52

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !54
  ret i64 %match.val, !dbg !54

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !55

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !55
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !55

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !56

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !56
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !56

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !57

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !57
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !57

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !58

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !58
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !58

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !54
}

define i64 @phase_is_terminal(i64 %0) !dbg !59 {
entry:
  %phase = alloca i64, align 8, !dbg !54
  store i64 %0, ptr %phase, align 8, !dbg !54
  %phase1 = load i64, ptr %phase, align 8, !dbg !54, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !54
  store i64 0, ptr %match.res, align 8, !dbg !54
  %tag = and i64 %phase1, 255, !dbg !54
  %match.cmp = icmp eq i64 %tag, 3, !dbg !54
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !54

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !60
  ret i64 %match.val, !dbg !60

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !61

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 4, !dbg !61
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !61

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !62

match.next4:                                      ; preds = %match.next
  br label %match.arm5, !dbg !62

match.arm5:                                       ; preds = %match.next4
  ret i64 0, !dbg !60
}

define i64 @is_valid_phase_transition(i64 %0, i64 %1) !dbg !63 {
entry:
  %from = alloca i64, align 8, !dbg !60
  store i64 %0, ptr %from, align 8, !dbg !60
  %to = alloca i64, align 8, !dbg !60
  store i64 %1, ptr %to, align 8, !dbg !60
  %from1 = load i64, ptr %from, align 8, !dbg !60, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !60
  store i64 0, ptr %match.res, align 8, !dbg !60
  %tag = and i64 %from1, 255, !dbg !60
  %match.cmp = icmp eq i64 %tag, 0, !dbg !60
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !60

match.end:                                        ; preds = %match.next48, %match.end37, %match.end19, %match.end5
  %match.val51 = load i64, ptr %match.res, align 8, !dbg !64
  ret i64 %match.val51, !dbg !64

match.arm:                                        ; preds = %entry
  %to2 = load i64, ptr %to, align 8, !dbg !60, !tbaa !5
  %match.res3 = alloca i64, align 8, !dbg !60
  store i64 0, ptr %match.res3, align 8, !dbg !60
  %tag4 = and i64 %to2, 255, !dbg !60
  %match.cmp7 = icmp eq i64 %tag4, 1, !dbg !60
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !60

match.next:                                       ; preds = %entry
  %match.cmp14 = icmp eq i64 %tag, 1, !dbg !65
  br i1 %match.cmp14, label %match.arm13, label %match.next15, !dbg !65

match.end5:                                       ; No predecessors!
  %match.val = load i64, ptr %match.res3, align 8, !dbg !65
  store i64 %match.val, ptr %match.res, align 8, !dbg !65
  br label %match.end, !dbg !65

match.arm6:                                       ; preds = %match.arm
  ret i64 1, !dbg !66

match.next8:                                      ; preds = %match.arm
  %match.cmp10 = icmp eq i64 %tag4, 4, !dbg !66
  br i1 %match.cmp10, label %match.arm9, label %match.next11, !dbg !66

match.arm9:                                       ; preds = %match.next8
  ret i64 1, !dbg !67

match.next11:                                     ; preds = %match.next8
  br label %match.arm12, !dbg !67

match.arm12:                                      ; preds = %match.next11
  ret i64 0, !dbg !65

match.arm13:                                      ; preds = %match.next
  %to16 = load i64, ptr %to, align 8, !dbg !65, !tbaa !5
  %match.res17 = alloca i64, align 8, !dbg !65
  store i64 0, ptr %match.res17, align 8, !dbg !65
  %tag18 = and i64 %to16, 255, !dbg !65
  %match.cmp21 = icmp eq i64 %tag18, 2, !dbg !65
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !65

match.next15:                                     ; preds = %match.next
  %match.cmp32 = icmp eq i64 %tag, 2, !dbg !68
  br i1 %match.cmp32, label %match.arm31, label %match.next33, !dbg !68

match.end19:                                      ; No predecessors!
  %match.val30 = load i64, ptr %match.res17, align 8, !dbg !68
  store i64 %match.val30, ptr %match.res, align 8, !dbg !68
  br label %match.end, !dbg !68

match.arm20:                                      ; preds = %match.arm13
  ret i64 1, !dbg !69

match.next22:                                     ; preds = %match.arm13
  %match.cmp24 = icmp eq i64 %tag18, 3, !dbg !69
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !69

match.arm23:                                      ; preds = %match.next22
  ret i64 1, !dbg !70

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag18, 4, !dbg !70
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !70

match.arm26:                                      ; preds = %match.next25
  ret i64 1, !dbg !71

match.next28:                                     ; preds = %match.next25
  br label %match.arm29, !dbg !71

match.arm29:                                      ; preds = %match.next28
  ret i64 0, !dbg !68

match.arm31:                                      ; preds = %match.next15
  %to34 = load i64, ptr %to, align 8, !dbg !68, !tbaa !5
  %match.res35 = alloca i64, align 8, !dbg !68
  store i64 0, ptr %match.res35, align 8, !dbg !68
  %tag36 = and i64 %to34, 255, !dbg !68
  %match.cmp39 = icmp eq i64 %tag36, 1, !dbg !68
  br i1 %match.cmp39, label %match.arm38, label %match.next40, !dbg !68

match.next33:                                     ; preds = %match.next15
  %match.cmp47 = icmp eq i64 %tag, 3, !dbg !72
  br i1 %match.cmp47, label %match.arm46, label %match.next48, !dbg !72

match.end37:                                      ; No predecessors!
  %match.val45 = load i64, ptr %match.res35, align 8, !dbg !72
  store i64 %match.val45, ptr %match.res, align 8, !dbg !72
  br label %match.end, !dbg !72

match.arm38:                                      ; preds = %match.arm31
  ret i64 1, !dbg !73

match.next40:                                     ; preds = %match.arm31
  %match.cmp42 = icmp eq i64 %tag36, 4, !dbg !73
  br i1 %match.cmp42, label %match.arm41, label %match.next43, !dbg !73

match.arm41:                                      ; preds = %match.next40
  ret i64 1, !dbg !74

match.next43:                                     ; preds = %match.next40
  br label %match.arm44, !dbg !74

match.arm44:                                      ; preds = %match.next43
  ret i64 0, !dbg !72

match.arm46:                                      ; preds = %match.next33
  ret i64 0, !dbg !75

match.next48:                                     ; preds = %match.next33
  %match.cmp50 = icmp eq i64 %tag, 4, !dbg !75
  br i1 %match.cmp50, label %match.arm49, label %match.end, !dbg !75

match.arm49:                                      ; preds = %match.next48
  ret i64 0, !dbg !64
}

define i64 @StateMachine.__field_get_current_phase(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !64
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !64
  %current_phase = load i64, ptr %f.ptr, align 8, !dbg !64
  ret i64 %current_phase, !dbg !64
}

define i64 @StateMachine.__field_set_current_phase(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !64
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !64
  store i64 %1, ptr %f.ptr, align 8, !dbg !64
  ret i64 0, !dbg !64
}

define i64 @StateMachine.__field_get_current_await_index(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !64
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !64
  %current_await_index = load i64, ptr %f.ptr, align 8, !dbg !64
  ret i64 %current_await_index, !dbg !64
}

define i64 @StateMachine.__field_set_current_await_index(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !64
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !64
  store i64 %1, ptr %f.ptr, align 8, !dbg !64
  ret i64 0, !dbg !64
}

define i64 @StateMachine.__field_get_await_sites(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !64
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !64
  %await_sites = load i64, ptr %f.ptr, align 8, !dbg !64
  ret i64 %await_sites, !dbg !64
}

define i64 @StateMachine.__field_set_await_sites(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !64
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !64
  store i64 %1, ptr %f.ptr, align 8, !dbg !64
  ret i64 0, !dbg !64
}

define i64 @StateMachine.__field_get_local_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !64
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !64
  %local_count = load i64, ptr %f.ptr, align 8, !dbg !64
  ret i64 %local_count, !dbg !64
}

define i64 @StateMachine.__field_set_local_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !64
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !64
  store i64 %1, ptr %f.ptr, align 8, !dbg !64
  ret i64 0, !dbg !64
}

define i64 @StateMachine.__field_get_resume_point(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !64
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !64
  %resume_point = load i64, ptr %f.ptr, align 8, !dbg !64
  ret i64 %resume_point, !dbg !64
}

define i64 @StateMachine.__field_set_resume_point(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !64
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !64
  store i64 %1, ptr %f.ptr, align 8, !dbg !64
  ret i64 0, !dbg !64
}

define i64 @StateMachine.__field_get_result_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !64
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !64
  %result_value = load i64, ptr %f.ptr, align 8, !dbg !64
  ret i64 %result_value, !dbg !64
}

define i64 @StateMachine.__field_set_result_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !64
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !64
  store i64 %1, ptr %f.ptr, align 8, !dbg !64
  ret i64 0, !dbg !64
}

define i64 @StateMachine.__field_get_cancel_requested(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !64
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !64
  %cancel_requested = load i64, ptr %f.ptr, align 8, !dbg !64
  ret i64 %cancel_requested, !dbg !64
}

define i64 @StateMachine.__field_set_cancel_requested(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !64
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !64
  store i64 %1, ptr %f.ptr, align 8, !dbg !64
  ret i64 0, !dbg !64
}

define i64 @new_state_machine() !dbg !76 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !77
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !77
  store i64 0, ptr %field, align 8, !dbg !77
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !77
  store i64 0, ptr %field1, align 8, !dbg !77
  %call = call i64 @List.new(), !dbg !77
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !77
  store i64 %call, ptr %field2, align 8, !dbg !77
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !77
  store i64 0, ptr %field3, align 8, !dbg !77
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !77
  store i64 0, ptr %field4, align 8, !dbg !77
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !77
  store i64 0, ptr %field5, align 8, !dbg !77
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !77
  store i64 0, ptr %field6, align 8, !dbg !77
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !77
  ret i64 %struct.i64, !dbg !77
}

declare i64 @List.new()

define i64 @state_machine_add_await(i64 %0, i64 %1, i64 %2) !dbg !78 {
entry:
  %sm = alloca i64, align 8, !dbg !77
  store i64 %0, ptr %sm, align 8, !dbg !77
  %source_line = alloca i64, align 8, !dbg !77
  store i64 %1, ptr %source_line, align 8, !dbg !77
  %source_col = alloca i64, align 8, !dbg !77
  store i64 %2, ptr %source_col, align 8, !dbg !77
  %sm1 = load i64, ptr %sm, align 8, !dbg !77, !tbaa !5
  %s.ptr = inttoptr i64 %sm1 to ptr, !dbg !77
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !77
  %current_phase = load i64, ptr %field, align 8, !dbg !77
  %match.res = alloca i64, align 8, !dbg !77
  store i64 0, ptr %match.res, align 8, !dbg !77
  %tag = and i64 %current_phase, 255, !dbg !77
  %match.cmp = icmp eq i64 %tag, 0, !dbg !77
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !77

match.end:                                        ; preds = %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !84
  %sm3 = load i64, ptr %sm, align 8, !dbg !85, !tbaa !5
  %s.ptr4 = inttoptr i64 %sm3 to ptr, !dbg !85
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !85
  %await_sites = load i64, ptr %field5, align 8, !dbg !85
  %call = call i64 @List.len(i64 %await_sites), !dbg !85
  %len = alloca i64, align 8, !dbg !85
  store i64 %call, ptr %len, align 8, !dbg !85
    #dbg_declare(ptr %len, !80, !DIExpression(), !86)
  %add = add i64 %call, 1, !dbg !87
  %id_i64 = alloca i64, align 8, !dbg !87
  store i64 %add, ptr %id_i64, align 8, !dbg !87
    #dbg_declare(ptr %id_i64, !81, !DIExpression(), !88)
  %id = alloca i64, align 8, !dbg !89
  store i64 %add, ptr %id, align 8, !dbg !89
    #dbg_declare(ptr %id, !82, !DIExpression(), !90)
  %source_line6 = load i64, ptr %source_line, align 8, !dbg !91, !tbaa !5
  %source_col7 = load i64, ptr %source_col, align 8, !dbg !91, !tbaa !5
  %call8 = call i64 @new_await_site(i64 %add, i64 %source_line6, i64 %source_col7), !dbg !91
  %site = alloca i64, align 8, !dbg !91
  store i64 %call8, ptr %site, align 8, !dbg !91
    #dbg_declare(ptr %site, !83, !DIExpression(), !92)
  %sm9 = load i64, ptr %sm, align 8, !dbg !91, !tbaa !5
  %s.ptr10 = inttoptr i64 %sm9 to ptr, !dbg !91
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !91
  %await_sites12 = load i64, ptr %field11, align 8, !dbg !91
  %call13 = call i64 @List.push(i64 %await_sites12, i64 %call8), !dbg !91
  ret i64 %add, !dbg !93

match.arm:                                        ; preds = %entry
  br label %match.end, !dbg !77

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !77

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !84
}

declare i64 @List.len(i64)

declare i64 @List.push(i64, i64)

define i64 @state_machine_begin_await(i64 %0, i64 %1, i64 %2) !dbg !94 {
entry:
  %sm = alloca i64, align 8, !dbg !93
  store i64 %0, ptr %sm, align 8, !dbg !93
  %await_index = alloca i64, align 8, !dbg !93
  store i64 %1, ptr %await_index, align 8, !dbg !93
  %inner_task_id = alloca i64, align 8, !dbg !93
  store i64 %2, ptr %inner_task_id, align 8, !dbg !93
  %sm1 = load i64, ptr %sm, align 8, !dbg !93, !tbaa !5
  %s.ptr = inttoptr i64 %sm1 to ptr, !dbg !93
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !93
  %current_phase = load i64, ptr %field, align 8, !dbg !93
  %call = call i64 @phase_is_terminal(i64 %current_phase), !dbg !93
  %cond = trunc i64 %call to i1, !dbg !93
  br i1 %cond, label %then, label %else, !dbg !93

then:                                             ; preds = %entry
  ret i64 0, !dbg !106

else:                                             ; preds = %entry
  br label %merge, !dbg !106

merge:                                            ; preds = %else
  %await_index2 = load i64, ptr %await_index, align 8, !dbg !106, !tbaa !5
  %eq = icmp eq i64 %await_index2, 0, !dbg !106
  %eq.i64 = zext i1 %eq to i64, !dbg !106
  %cond3 = trunc i64 %eq.i64 to i1, !dbg !106
  br i1 %cond3, label %then4, label %else5, !dbg !106

then4:                                            ; preds = %merge
  ret i64 0, !dbg !107

else5:                                            ; preds = %merge
  br label %merge6, !dbg !107

merge6:                                           ; preds = %else5
  %sm7 = load i64, ptr %sm, align 8, !dbg !108, !tbaa !5
  %s.ptr8 = inttoptr i64 %sm7 to ptr, !dbg !108
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !108
  %await_sites = load i64, ptr %field9, align 8, !dbg !108
  %call10 = call i64 @List.len(i64 %await_sites), !dbg !108
  %len = alloca i64, align 8, !dbg !108
  store i64 %call10, ptr %len, align 8, !dbg !108
    #dbg_declare(ptr %len, !96, !DIExpression(), !109)
  %idx = alloca i64, align 8, !dbg !110
  store i64 %call10, ptr %idx, align 8, !dbg !110
    #dbg_declare(ptr %idx, !97, !DIExpression(), !111)
  %await_index11 = load i64, ptr %await_index, align 8, !dbg !110, !tbaa !5
  %gt = icmp sgt i64 %await_index11, %call10, !dbg !110
  %gt.i64 = zext i1 %gt to i64, !dbg !110
  %cond12 = trunc i64 %gt.i64 to i1, !dbg !110
  br i1 %cond12, label %then13, label %else14, !dbg !110

then13:                                           ; preds = %merge6
  ret i64 0, !dbg !112

else14:                                           ; preds = %merge6
  br label %merge15, !dbg !112

merge15:                                          ; preds = %else14
  %sm16 = load i64, ptr %sm, align 8, !dbg !112, !tbaa !5
  %s.ptr17 = inttoptr i64 %sm16 to ptr, !dbg !112
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 0, !dbg !112
  %current_phase19 = load i64, ptr %field18, align 8, !dbg !112
  %match.res = alloca i64, align 8, !dbg !112
  store i64 0, ptr %match.res, align 8, !dbg !112
  %tag = and i64 %current_phase19, 255, !dbg !112
  %match.cmp = icmp eq i64 %tag, 0, !dbg !112
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !112

match.end:                                        ; preds = %match.arm29, %match.arm23, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !113
  %await_index30 = load i64, ptr %await_index, align 8, !dbg !114, !tbaa !5
  %sm31 = load i64, ptr %sm, align 8, !dbg !114, !tbaa !5
  %s.ptr32 = inttoptr i64 %sm31 to ptr, !dbg !114
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 1, !dbg !114
  store i64 %await_index30, ptr %field33, align 8, !dbg !114
  %await_index34 = load i64, ptr %await_index, align 8, !dbg !115, !tbaa !5
  %sub = sub i64 %await_index34, 1, !dbg !115
  %list_idx = alloca i64, align 8, !dbg !115
  store i64 %sub, ptr %list_idx, align 8, !dbg !115
    #dbg_declare(ptr %list_idx, !98, !DIExpression(), !116)
  %site_idx = alloca i64, align 8, !dbg !117
  store i64 %sub, ptr %site_idx, align 8, !dbg !117
    #dbg_declare(ptr %site_idx, !99, !DIExpression(), !118)
  %sm35 = load i64, ptr %sm, align 8, !dbg !119, !tbaa !5
  %s.ptr36 = inttoptr i64 %sm35 to ptr, !dbg !119
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 2, !dbg !119
  %await_sites38 = load i64, ptr %field37, align 8, !dbg !119
  %tget = call i64 @__typed_list_get_8(i64 %await_sites38, i64 %sub), !dbg !119
  %target_site = alloca i64, align 8, !dbg !119
  store i64 %tget, ptr %target_site, align 8, !dbg !119
    #dbg_declare(ptr %target_site, !100, !DIExpression(), !120)
  %s.ptr39 = inttoptr i64 %tget to ptr, !dbg !119
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 1, !dbg !119
  %state = load i64, ptr %field40, align 8, !dbg !119
  %call41 = call i64 @await_state_is_terminal(i64 %state), !dbg !119
  %cond42 = trunc i64 %call41 to i1, !dbg !119
  br i1 %cond42, label %then43, label %else44, !dbg !119

match.arm:                                        ; preds = %merge15
  %sm20 = load i64, ptr %sm, align 8, !dbg !121, !tbaa !5
  %s.ptr21 = inttoptr i64 %sm20 to ptr, !dbg !121
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 0, !dbg !121
  store i64 1, ptr %field22, align 8, !dbg !121
  store i64 1, ptr %match.res, align 8, !dbg !121
  br label %match.end, !dbg !121

match.next:                                       ; preds = %merge15
  %match.cmp24 = icmp eq i64 %tag, 2, !dbg !121
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !121

match.arm23:                                      ; preds = %match.next
  %sm26 = load i64, ptr %sm, align 8, !dbg !113, !tbaa !5
  %s.ptr27 = inttoptr i64 %sm26 to ptr, !dbg !113
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 0, !dbg !113
  store i64 1, ptr %field28, align 8, !dbg !113
  store i64 1, ptr %match.res, align 8, !dbg !113
  br label %match.end, !dbg !113

match.next25:                                     ; preds = %match.next
  br label %match.arm29, !dbg !113

match.arm29:                                      ; preds = %match.next25
  br label %match.end, !dbg !113

then43:                                           ; preds = %match.end
  ret i64 0, !dbg !122

else44:                                           ; preds = %match.end
  br label %merge45, !dbg !122

merge45:                                          ; preds = %else44
  %new_sites = alloca i64, align 8, !dbg !123
  %call46 = call i64 @List.new(), !dbg !123
  store i64 %call46, ptr %new_sites, align 8, !dbg !123, !tbaa !5
    #dbg_declare(ptr %new_sites, !101, !DIExpression(), !124)
  %i = alloca i64, align 8, !dbg !125
  store i64 0, ptr %i, align 8, !dbg !125, !tbaa !5
    #dbg_declare(ptr %i, !102, !DIExpression(), !126)
  %sm47 = load i64, ptr %sm, align 8, !dbg !127, !tbaa !5
  %s.ptr48 = inttoptr i64 %sm47 to ptr, !dbg !127
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 2, !dbg !127
  %await_sites50 = load i64, ptr %field49, align 8, !dbg !127
  %call51 = call i64 @List.len(i64 %await_sites50), !dbg !127
  %total = alloca i64, align 8, !dbg !127
  store i64 %call51, ptr %total, align 8, !dbg !127
    #dbg_declare(ptr %total, !103, !DIExpression(), !128)
  br label %while.cond, !dbg !129

while.cond:                                       ; preds = %merge60, %merge45
  %i52 = load i64, ptr %i, align 8, !dbg !129, !tbaa !5
  %lt = icmp slt i64 %i52, %call51, !dbg !129
  %lt.i64 = zext i1 %lt to i64, !dbg !129
  %cond53 = trunc i64 %lt.i64 to i1, !dbg !129
  br i1 %cond53, label %while.body, label %while.end, !dbg !129

while.body:                                       ; preds = %while.cond
  %i54 = load i64, ptr %i, align 8, !dbg !129, !tbaa !5
  %eq55 = icmp eq i64 %i54, %sub, !dbg !129
  %eq.i6456 = zext i1 %eq55 to i64, !dbg !129
  %cond57 = trunc i64 %eq.i6456 to i1, !dbg !129
  br i1 %cond57, label %then58, label %else59, !dbg !129

while.end:                                        ; preds = %while.cond
  %new_sites86 = load i64, ptr %new_sites, align 8, !dbg !130, !tbaa !5
  %sm87 = load i64, ptr %sm, align 8, !dbg !130, !tbaa !5
  %s.ptr88 = inttoptr i64 %sm87 to ptr, !dbg !130
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr88, i32 0, i32 2, !dbg !130
  store i64 %new_sites86, ptr %field89, align 8, !dbg !130
  ret i64 1, !dbg !131

then58:                                           ; preds = %while.body
  %site = alloca i64, align 8, !dbg !132
  %sm61 = load i64, ptr %sm, align 8, !dbg !132, !tbaa !5
  %s.ptr62 = inttoptr i64 %sm61 to ptr, !dbg !132
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 2, !dbg !132
  %await_sites64 = load i64, ptr %field63, align 8, !dbg !132
  %i65 = load i64, ptr %i, align 8, !dbg !132, !tbaa !5
  %tget66 = call i64 @__typed_list_get_8(i64 %await_sites64, i64 %i65), !dbg !132
  store i64 %tget66, ptr %site, align 8, !dbg !132, !tbaa !5
    #dbg_declare(ptr %site, !104, !DIExpression(), !133)
  %site67 = load i64, ptr %site, align 8, !dbg !134, !tbaa !5
  %ref = load ptr, ptr %site, align 8, !dbg !134, !tbaa !135
  %inner_task_id68 = load i64, ptr %inner_task_id, align 8, !dbg !134, !tbaa !5
  %call69 = call i64 @await_site_begin_poll(ptr %ref, i64 %inner_task_id68), !dbg !134
  %ok = alloca i64, align 8, !dbg !134
  store i64 %call69, ptr %ok, align 8, !dbg !134
    #dbg_declare(ptr %ok, !105, !DIExpression(), !137)
  %not.cmp = icmp eq i64 %call69, 0, !dbg !134
  %not = zext i1 %not.cmp to i64, !dbg !134
  %cond70 = trunc i64 %not to i1, !dbg !134
  br i1 %cond70, label %then71, label %else72, !dbg !134

else59:                                           ; preds = %while.body
  %new_sites77 = load i64, ptr %new_sites, align 8, !dbg !138, !tbaa !5
  %sm78 = load i64, ptr %sm, align 8, !dbg !138, !tbaa !5
  %s.ptr79 = inttoptr i64 %sm78 to ptr, !dbg !138
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr79, i32 0, i32 2, !dbg !138
  %await_sites81 = load i64, ptr %field80, align 8, !dbg !138
  %i82 = load i64, ptr %i, align 8, !dbg !138, !tbaa !5
  %tget83 = call i64 @__typed_list_get_8(i64 %await_sites81, i64 %i82), !dbg !138
  %call84 = call i64 @List.push(i64 %new_sites77, i64 %tget83), !dbg !138
  br label %merge60, !dbg !138

merge60:                                          ; preds = %else59, %merge73
  %ifval = phi i64 [ %call76, %merge73 ], [ %call84, %else59 ], !dbg !138
  %i85 = load i64, ptr %i, align 8, !dbg !139, !tbaa !5
  %add = add i64 %i85, 1, !dbg !139
  store i64 %add, ptr %i, align 8, !dbg !139, !tbaa !5
  br label %while.cond, !dbg !139

then71:                                           ; preds = %then58
  ret i64 0, !dbg !138

else72:                                           ; preds = %then58
  br label %merge73, !dbg !138

merge73:                                          ; preds = %else72
  %new_sites74 = load i64, ptr %new_sites, align 8, !dbg !138, !tbaa !5
  %site75 = load i64, ptr %site, align 8, !dbg !138, !tbaa !5
  %call76 = call i64 @List.push(i64 %new_sites74, i64 %site75), !dbg !138
  br label %merge60, !dbg !138
}

declare i64 @__typed_list_get_8(i64, i64)

define i64 @state_machine_suspend(i64 %0) !dbg !140 {
entry:
  %sm = alloca i64, align 8, !dbg !131
  store i64 %0, ptr %sm, align 8, !dbg !131
  %sm1 = load i64, ptr %sm, align 8, !dbg !131, !tbaa !5
  %s.ptr = inttoptr i64 %sm1 to ptr, !dbg !131
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !131
  %current_await_index = load i64, ptr %field, align 8, !dbg !131
  %eq = icmp eq i64 %current_await_index, 0, !dbg !131
  %eq.i64 = zext i1 %eq to i64, !dbg !131
  %cond = trunc i64 %eq.i64 to i1, !dbg !131
  br i1 %cond, label %then, label %else, !dbg !131

then:                                             ; preds = %entry
  ret i64 0, !dbg !148

else:                                             ; preds = %entry
  br label %merge, !dbg !148

merge:                                            ; preds = %else
  %sm2 = load i64, ptr %sm, align 8, !dbg !148, !tbaa !5
  %s.ptr3 = inttoptr i64 %sm2 to ptr, !dbg !148
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !148
  %current_phase = load i64, ptr %field4, align 8, !dbg !148
  %call = call i64 @phase_is_terminal(i64 %current_phase), !dbg !148
  %cond5 = trunc i64 %call to i1, !dbg !148
  br i1 %cond5, label %then6, label %else7, !dbg !148

then6:                                            ; preds = %merge
  ret i64 0, !dbg !149

else7:                                            ; preds = %merge
  br label %merge8, !dbg !149

merge8:                                           ; preds = %else7
  %sm9 = load i64, ptr %sm, align 8, !dbg !150, !tbaa !5
  %s.ptr10 = inttoptr i64 %sm9 to ptr, !dbg !150
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !150
  store i64 2, ptr %field11, align 8, !dbg !150
  %sm12 = load i64, ptr %sm, align 8, !dbg !151, !tbaa !5
  %s.ptr13 = inttoptr i64 %sm12 to ptr, !dbg !151
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !151
  %current_await_index15 = load i64, ptr %field14, align 8, !dbg !151
  %sub = sub i64 %current_await_index15, 1, !dbg !151
  %list_idx = alloca i64, align 8, !dbg !151
  store i64 %sub, ptr %list_idx, align 8, !dbg !151
    #dbg_declare(ptr %list_idx, !142, !DIExpression(), !152)
  %site_idx = alloca i64, align 8, !dbg !153
  store i64 %sub, ptr %site_idx, align 8, !dbg !153
    #dbg_declare(ptr %site_idx, !143, !DIExpression(), !154)
  %new_sites = alloca i64, align 8, !dbg !155
  %call16 = call i64 @List.new(), !dbg !155
  store i64 %call16, ptr %new_sites, align 8, !dbg !155, !tbaa !5
    #dbg_declare(ptr %new_sites, !144, !DIExpression(), !156)
  %i = alloca i64, align 8, !dbg !157
  store i64 0, ptr %i, align 8, !dbg !157, !tbaa !5
    #dbg_declare(ptr %i, !145, !DIExpression(), !158)
  %sm17 = load i64, ptr %sm, align 8, !dbg !159, !tbaa !5
  %s.ptr18 = inttoptr i64 %sm17 to ptr, !dbg !159
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 2, !dbg !159
  %await_sites = load i64, ptr %field19, align 8, !dbg !159
  %call20 = call i64 @List.len(i64 %await_sites), !dbg !159
  %total = alloca i64, align 8, !dbg !159
  store i64 %call20, ptr %total, align 8, !dbg !159
    #dbg_declare(ptr %total, !146, !DIExpression(), !160)
  br label %while.cond, !dbg !161

while.cond:                                       ; preds = %merge29, %merge8
  %i21 = load i64, ptr %i, align 8, !dbg !161, !tbaa !5
  %lt = icmp slt i64 %i21, %call20, !dbg !161
  %lt.i64 = zext i1 %lt to i64, !dbg !161
  %cond22 = trunc i64 %lt.i64 to i1, !dbg !161
  br i1 %cond22, label %while.body, label %while.end, !dbg !161

while.body:                                       ; preds = %while.cond
  %i23 = load i64, ptr %i, align 8, !dbg !161, !tbaa !5
  %eq24 = icmp eq i64 %i23, %sub, !dbg !161
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !161
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !161
  br i1 %cond26, label %then27, label %else28, !dbg !161

while.end:                                        ; preds = %while.cond
  %new_sites49 = load i64, ptr %new_sites, align 8, !dbg !162, !tbaa !5
  %sm50 = load i64, ptr %sm, align 8, !dbg !162, !tbaa !5
  %s.ptr51 = inttoptr i64 %sm50 to ptr, !dbg !162
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 2, !dbg !162
  store i64 %new_sites49, ptr %field52, align 8, !dbg !162
  ret i64 1, !dbg !163

then27:                                           ; preds = %while.body
  %site = alloca i64, align 8, !dbg !164
  %sm30 = load i64, ptr %sm, align 8, !dbg !164, !tbaa !5
  %s.ptr31 = inttoptr i64 %sm30 to ptr, !dbg !164
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 2, !dbg !164
  %await_sites33 = load i64, ptr %field32, align 8, !dbg !164
  %i34 = load i64, ptr %i, align 8, !dbg !164, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %await_sites33, i64 %i34), !dbg !164
  store i64 %tget, ptr %site, align 8, !dbg !164, !tbaa !5
    #dbg_declare(ptr %site, !147, !DIExpression(), !165)
  %site35 = load i64, ptr %site, align 8, !dbg !164, !tbaa !5
  %ref = load ptr, ptr %site, align 8, !dbg !164, !tbaa !135
  %call36 = call i64 @await_site_suspend(ptr %ref), !dbg !164
  %new_sites37 = load i64, ptr %new_sites, align 8, !dbg !164, !tbaa !5
  %site38 = load i64, ptr %site, align 8, !dbg !164, !tbaa !5
  %call39 = call i64 @List.push(i64 %new_sites37, i64 %site38), !dbg !164
  br label %merge29, !dbg !164

else28:                                           ; preds = %while.body
  %new_sites40 = load i64, ptr %new_sites, align 8, !dbg !164, !tbaa !5
  %sm41 = load i64, ptr %sm, align 8, !dbg !164, !tbaa !5
  %s.ptr42 = inttoptr i64 %sm41 to ptr, !dbg !164
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 2, !dbg !164
  %await_sites44 = load i64, ptr %field43, align 8, !dbg !164
  %i45 = load i64, ptr %i, align 8, !dbg !164, !tbaa !5
  %tget46 = call i64 @__typed_list_get_8(i64 %await_sites44, i64 %i45), !dbg !164
  %call47 = call i64 @List.push(i64 %new_sites40, i64 %tget46), !dbg !164
  br label %merge29, !dbg !164

merge29:                                          ; preds = %else28, %then27
  %ifval = phi i64 [ %call39, %then27 ], [ %call47, %else28 ], !dbg !164
  %i48 = load i64, ptr %i, align 8, !dbg !166, !tbaa !5
  %add = add i64 %i48, 1, !dbg !166
  store i64 %add, ptr %i, align 8, !dbg !166, !tbaa !5
  br label %while.cond, !dbg !166
}

define i64 @state_machine_complete_await(i64 %0, i64 %1) !dbg !167 {
entry:
  %sm = alloca i64, align 8, !dbg !163
  store i64 %0, ptr %sm, align 8, !dbg !163
  %value = alloca i64, align 8, !dbg !163
  store i64 %1, ptr %value, align 8, !dbg !163
  %sm1 = load i64, ptr %sm, align 8, !dbg !163, !tbaa !5
  %s.ptr = inttoptr i64 %sm1 to ptr, !dbg !163
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !163
  %current_await_index = load i64, ptr %field, align 8, !dbg !163
  %eq = icmp eq i64 %current_await_index, 0, !dbg !163
  %eq.i64 = zext i1 %eq to i64, !dbg !163
  %cond = trunc i64 %eq.i64 to i1, !dbg !163
  br i1 %cond, label %then, label %else, !dbg !163

then:                                             ; preds = %entry
  ret i64 0, !dbg !175

else:                                             ; preds = %entry
  br label %merge, !dbg !175

merge:                                            ; preds = %else
  %sm2 = load i64, ptr %sm, align 8, !dbg !175, !tbaa !5
  %s.ptr3 = inttoptr i64 %sm2 to ptr, !dbg !175
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !175
  %current_phase = load i64, ptr %field4, align 8, !dbg !175
  %call = call i64 @phase_is_terminal(i64 %current_phase), !dbg !175
  %cond5 = trunc i64 %call to i1, !dbg !175
  br i1 %cond5, label %then6, label %else7, !dbg !175

then6:                                            ; preds = %merge
  ret i64 0, !dbg !176

else7:                                            ; preds = %merge
  br label %merge8, !dbg !176

merge8:                                           ; preds = %else7
  %sm9 = load i64, ptr %sm, align 8, !dbg !177, !tbaa !5
  %s.ptr10 = inttoptr i64 %sm9 to ptr, !dbg !177
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !177
  store i64 1, ptr %field11, align 8, !dbg !177
  %sm12 = load i64, ptr %sm, align 8, !dbg !178, !tbaa !5
  %s.ptr13 = inttoptr i64 %sm12 to ptr, !dbg !178
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !178
  %current_await_index15 = load i64, ptr %field14, align 8, !dbg !178
  %sub = sub i64 %current_await_index15, 1, !dbg !178
  %list_idx = alloca i64, align 8, !dbg !178
  store i64 %sub, ptr %list_idx, align 8, !dbg !178
    #dbg_declare(ptr %list_idx, !169, !DIExpression(), !179)
  %site_idx = alloca i64, align 8, !dbg !180
  store i64 %sub, ptr %site_idx, align 8, !dbg !180
    #dbg_declare(ptr %site_idx, !170, !DIExpression(), !181)
  %new_sites = alloca i64, align 8, !dbg !182
  %call16 = call i64 @List.new(), !dbg !182
  store i64 %call16, ptr %new_sites, align 8, !dbg !182, !tbaa !5
    #dbg_declare(ptr %new_sites, !171, !DIExpression(), !183)
  %i = alloca i64, align 8, !dbg !184
  store i64 0, ptr %i, align 8, !dbg !184, !tbaa !5
    #dbg_declare(ptr %i, !172, !DIExpression(), !185)
  %sm17 = load i64, ptr %sm, align 8, !dbg !186, !tbaa !5
  %s.ptr18 = inttoptr i64 %sm17 to ptr, !dbg !186
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 2, !dbg !186
  %await_sites = load i64, ptr %field19, align 8, !dbg !186
  %call20 = call i64 @List.len(i64 %await_sites), !dbg !186
  %total = alloca i64, align 8, !dbg !186
  store i64 %call20, ptr %total, align 8, !dbg !186
    #dbg_declare(ptr %total, !173, !DIExpression(), !187)
  br label %while.cond, !dbg !188

while.cond:                                       ; preds = %merge29, %merge8
  %i21 = load i64, ptr %i, align 8, !dbg !188, !tbaa !5
  %lt = icmp slt i64 %i21, %call20, !dbg !188
  %lt.i64 = zext i1 %lt to i64, !dbg !188
  %cond22 = trunc i64 %lt.i64 to i1, !dbg !188
  br i1 %cond22, label %while.body, label %while.end, !dbg !188

while.body:                                       ; preds = %while.cond
  %i23 = load i64, ptr %i, align 8, !dbg !188, !tbaa !5
  %eq24 = icmp eq i64 %i23, %sub, !dbg !188
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !188
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !188
  br i1 %cond26, label %then27, label %else28, !dbg !188

while.end:                                        ; preds = %while.cond
  %new_sites50 = load i64, ptr %new_sites, align 8, !dbg !189, !tbaa !5
  %sm51 = load i64, ptr %sm, align 8, !dbg !189, !tbaa !5
  %s.ptr52 = inttoptr i64 %sm51 to ptr, !dbg !189
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 2, !dbg !189
  store i64 %new_sites50, ptr %field53, align 8, !dbg !189
  %sm54 = load i64, ptr %sm, align 8, !dbg !190, !tbaa !5
  %s.ptr55 = inttoptr i64 %sm54 to ptr, !dbg !190
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 1, !dbg !190
  %current_await_index57 = load i64, ptr %field56, align 8, !dbg !190
  %sm58 = load i64, ptr %sm, align 8, !dbg !190, !tbaa !5
  %s.ptr59 = inttoptr i64 %sm58 to ptr, !dbg !190
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 4, !dbg !190
  store i64 %current_await_index57, ptr %field60, align 8, !dbg !190
  %sm61 = load i64, ptr %sm, align 8, !dbg !191, !tbaa !5
  %s.ptr62 = inttoptr i64 %sm61 to ptr, !dbg !191
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 1, !dbg !191
  store i64 0, ptr %field63, align 8, !dbg !191
  ret i64 1, !dbg !192

then27:                                           ; preds = %while.body
  %site = alloca i64, align 8, !dbg !193
  %sm30 = load i64, ptr %sm, align 8, !dbg !193, !tbaa !5
  %s.ptr31 = inttoptr i64 %sm30 to ptr, !dbg !193
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 2, !dbg !193
  %await_sites33 = load i64, ptr %field32, align 8, !dbg !193
  %i34 = load i64, ptr %i, align 8, !dbg !193, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %await_sites33, i64 %i34), !dbg !193
  store i64 %tget, ptr %site, align 8, !dbg !193, !tbaa !5
    #dbg_declare(ptr %site, !174, !DIExpression(), !194)
  %site35 = load i64, ptr %site, align 8, !dbg !193, !tbaa !5
  %ref = load ptr, ptr %site, align 8, !dbg !193, !tbaa !135
  %value36 = load i64, ptr %value, align 8, !dbg !193, !tbaa !5
  %call37 = call i64 @await_site_complete(ptr %ref, i64 %value36), !dbg !193
  %new_sites38 = load i64, ptr %new_sites, align 8, !dbg !193, !tbaa !5
  %site39 = load i64, ptr %site, align 8, !dbg !193, !tbaa !5
  %call40 = call i64 @List.push(i64 %new_sites38, i64 %site39), !dbg !193
  br label %merge29, !dbg !193

else28:                                           ; preds = %while.body
  %new_sites41 = load i64, ptr %new_sites, align 8, !dbg !193, !tbaa !5
  %sm42 = load i64, ptr %sm, align 8, !dbg !193, !tbaa !5
  %s.ptr43 = inttoptr i64 %sm42 to ptr, !dbg !193
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 2, !dbg !193
  %await_sites45 = load i64, ptr %field44, align 8, !dbg !193
  %i46 = load i64, ptr %i, align 8, !dbg !193, !tbaa !5
  %tget47 = call i64 @__typed_list_get_8(i64 %await_sites45, i64 %i46), !dbg !193
  %call48 = call i64 @List.push(i64 %new_sites41, i64 %tget47), !dbg !193
  br label %merge29, !dbg !193

merge29:                                          ; preds = %else28, %then27
  %ifval = phi i64 [ %call40, %then27 ], [ %call48, %else28 ], !dbg !193
  %i49 = load i64, ptr %i, align 8, !dbg !195, !tbaa !5
  %add = add i64 %i49, 1, !dbg !195
  store i64 %add, ptr %i, align 8, !dbg !195, !tbaa !5
  br label %while.cond, !dbg !195
}

define i64 @state_machine_finish(i64 %0, i64 %1) !dbg !196 {
entry:
  %sm = alloca i64, align 8, !dbg !192
  store i64 %0, ptr %sm, align 8, !dbg !192
  %result = alloca i64, align 8, !dbg !192
  store i64 %1, ptr %result, align 8, !dbg !192
  %sm1 = load i64, ptr %sm, align 8, !dbg !192, !tbaa !5
  %s.ptr = inttoptr i64 %sm1 to ptr, !dbg !192
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !192
  %current_phase = load i64, ptr %field, align 8, !dbg !192
  %call = call i64 @phase_is_terminal(i64 %current_phase), !dbg !192
  %cond = trunc i64 %call to i1, !dbg !192
  br i1 %cond, label %then, label %else, !dbg !192

then:                                             ; preds = %entry
  ret i64 0, !dbg !197

else:                                             ; preds = %entry
  br label %merge, !dbg !197

merge:                                            ; preds = %else
  %result2 = load i64, ptr %result, align 8, !dbg !198, !tbaa !5
  %sm3 = load i64, ptr %sm, align 8, !dbg !198, !tbaa !5
  %s.ptr4 = inttoptr i64 %sm3 to ptr, !dbg !198
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 5, !dbg !198
  store i64 %result2, ptr %field5, align 8, !dbg !198
  %sm6 = load i64, ptr %sm, align 8, !dbg !199, !tbaa !5
  %s.ptr7 = inttoptr i64 %sm6 to ptr, !dbg !199
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !199
  store i64 3, ptr %field8, align 8, !dbg !199
  %sm9 = load i64, ptr %sm, align 8, !dbg !200, !tbaa !5
  %s.ptr10 = inttoptr i64 %sm9 to ptr, !dbg !200
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !200
  store i64 0, ptr %field11, align 8, !dbg !200
  ret i64 1, !dbg !201
}

define i64 @state_machine_request_cancel(i64 %0) !dbg !202 {
entry:
  %sm = alloca i64, align 8, !dbg !201
  store i64 %0, ptr %sm, align 8, !dbg !201
  %sm1 = load i64, ptr %sm, align 8, !dbg !201, !tbaa !5
  %s.ptr = inttoptr i64 %sm1 to ptr, !dbg !201
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !201
  %current_phase = load i64, ptr %field, align 8, !dbg !201
  %call = call i64 @phase_is_terminal(i64 %current_phase), !dbg !201
  %cond = trunc i64 %call to i1, !dbg !201
  br i1 %cond, label %then, label %else, !dbg !201

then:                                             ; preds = %entry
  ret i64 0, !dbg !203

else:                                             ; preds = %entry
  br label %merge, !dbg !203

merge:                                            ; preds = %else
  %sm2 = load i64, ptr %sm, align 8, !dbg !204, !tbaa !5
  %s.ptr3 = inttoptr i64 %sm2 to ptr, !dbg !204
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 6, !dbg !204
  store i64 1, ptr %field4, align 8, !dbg !204
  ret i64 1, !dbg !205
}

define i64 @state_machine_is_cancel_requested(i64 %0) !dbg !206 {
entry:
  %sm = alloca i64, align 8, !dbg !205
  store i64 %0, ptr %sm, align 8, !dbg !205
  %sm1 = load i64, ptr %sm, align 8, !dbg !207, !tbaa !5
  %s.ptr = inttoptr i64 %sm1 to ptr, !dbg !207
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !207
  %cancel_requested = load i64, ptr %field, align 8, !dbg !207
  ret i64 %cancel_requested, !dbg !207
}

define i64 @state_machine_accept_cancel(i64 %0) !dbg !208 {
entry:
  %sm = alloca i64, align 8, !dbg !207
  store i64 %0, ptr %sm, align 8, !dbg !207
  %sm1 = load i64, ptr %sm, align 8, !dbg !207, !tbaa !5
  %s.ptr = inttoptr i64 %sm1 to ptr, !dbg !207
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !207
  %current_phase = load i64, ptr %field, align 8, !dbg !207
  %call = call i64 @phase_is_terminal(i64 %current_phase), !dbg !207
  %cond = trunc i64 %call to i1, !dbg !207
  br i1 %cond, label %then, label %else, !dbg !207

then:                                             ; preds = %entry
  ret i64 0, !dbg !209

else:                                             ; preds = %entry
  br label %merge, !dbg !209

merge:                                            ; preds = %else
  %sm2 = load i64, ptr %sm, align 8, !dbg !209, !tbaa !5
  %s.ptr3 = inttoptr i64 %sm2 to ptr, !dbg !209
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 6, !dbg !209
  %cancel_requested = load i64, ptr %field4, align 8, !dbg !209
  %not.cmp = icmp eq i64 %cancel_requested, 0, !dbg !209
  %not = zext i1 %not.cmp to i64, !dbg !209
  %cond5 = trunc i64 %not to i1, !dbg !209
  br i1 %cond5, label %then6, label %else7, !dbg !209

then6:                                            ; preds = %merge
  ret i64 0, !dbg !210

else7:                                            ; preds = %merge
  br label %merge8, !dbg !210

merge8:                                           ; preds = %else7
  %sm9 = load i64, ptr %sm, align 8, !dbg !211, !tbaa !5
  %s.ptr10 = inttoptr i64 %sm9 to ptr, !dbg !211
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !211
  store i64 4, ptr %field11, align 8, !dbg !211
  %sm12 = load i64, ptr %sm, align 8, !dbg !212, !tbaa !5
  %s.ptr13 = inttoptr i64 %sm12 to ptr, !dbg !212
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !212
  store i64 0, ptr %field14, align 8, !dbg !212
  ret i64 1, !dbg !213
}

define i64 @state_machine_summary(i64 %0) !dbg !214 {
entry:
  %sm = alloca i64, align 8, !dbg !213
  store i64 %0, ptr %sm, align 8, !dbg !213
  %sm1 = load i64, ptr %sm, align 8, !dbg !218, !tbaa !5
  %s.ptr = inttoptr i64 %sm1 to ptr, !dbg !218
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !218
  %current_phase = load i64, ptr %field, align 8, !dbg !218
  %call = call i64 @phase_name(i64 %current_phase), !dbg !218
  %pname = alloca i64, align 8, !dbg !218
  store i64 %call, ptr %pname, align 8, !dbg !218
    #dbg_declare(ptr %pname, !216, !DIExpression(), !219)
  %sm2 = load i64, ptr %sm, align 8, !dbg !220, !tbaa !5
  %s.ptr3 = inttoptr i64 %sm2 to ptr, !dbg !220
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !220
  %await_sites = load i64, ptr %field4, align 8, !dbg !220
  %call5 = call i64 @List.len(i64 %await_sites), !dbg !220
  %site_count = alloca i64, align 8, !dbg !220
  store i64 %call5, ptr %site_count, align 8, !dbg !220
    #dbg_declare(ptr %site_count, !217, !DIExpression(), !221)
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 %call), !dbg !222
  %concat6 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !222
  %sm7 = load i64, ptr %sm, align 8, !dbg !222, !tbaa !5
  %s.ptr8 = inttoptr i64 %sm7 to ptr, !dbg !222
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !222
  %current_await_index = load i64, ptr %field9, align 8, !dbg !222
  %istr = call i64 @__vela_i64_to_string(i64 %current_await_index), !dbg !222
  %concat10 = call i64 @__vela_string_concat(i64 %concat6, i64 %istr), !dbg !222
  %concat11 = call i64 @__vela_string_concat(i64 %concat10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !222
  %istr12 = call i64 @__vela_i64_to_string(i64 %call5), !dbg !222
  %concat13 = call i64 @__vela_string_concat(i64 %concat11, i64 %istr12), !dbg !222
  %concat14 = call i64 @__vela_string_concat(i64 %concat13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !222
  %sm15 = load i64, ptr %sm, align 8, !dbg !222, !tbaa !5
  %s.ptr16 = inttoptr i64 %sm15 to ptr, !dbg !222
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 4, !dbg !222
  %resume_point = load i64, ptr %field17, align 8, !dbg !222
  %istr18 = call i64 @__vela_i64_to_string(i64 %resume_point), !dbg !222
  %concat19 = call i64 @__vela_string_concat(i64 %concat14, i64 %istr18), !dbg !222
  %concat20 = call i64 @__vela_string_concat(i64 %concat19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !222
  %sm21 = load i64, ptr %sm, align 8, !dbg !222, !tbaa !5
  %s.ptr22 = inttoptr i64 %sm21 to ptr, !dbg !222
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 5, !dbg !222
  %result_value = load i64, ptr %field23, align 8, !dbg !222
  %istr24 = call i64 @__vela_i64_to_string(i64 %result_value), !dbg !222
  %concat25 = call i64 @__vela_string_concat(i64 %concat20, i64 %istr24), !dbg !222
  %concat26 = call i64 @__vela_string_concat(i64 %concat25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !222
  ret i64 %concat26, !dbg !222
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/async/await_state.vl", directory: ".")
!2 = distinct !DISubprogram(name: "await_state_name", linkageName: "await_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 64, column: 32, scope: !2)
!10 = !DILocation(line: 60, column: 36, scope: !2)
!11 = !DILocation(line: 61, column: 33, scope: !2)
!12 = !DILocation(line: 62, column: 35, scope: !2)
!13 = !DILocation(line: 63, column: 35, scope: !2)
!14 = distinct !DISubprogram(name: "await_state_is_terminal", linkageName: "await_state_is_terminal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 74, column: 16, scope: !14)
!16 = !DILocation(line: 72, column: 35, scope: !14)
!17 = !DILocation(line: 73, column: 32, scope: !14)
!18 = distinct !DISubprogram(name: "new_await_site", linkageName: "new_await_site", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 103, column: 5, scope: !18)
!20 = distinct !DISubprogram(name: "await_site_begin_poll", linkageName: "await_site_begin_poll", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 118, column: 9, scope: !20)
!22 = !DILocation(line: 123, column: 16, scope: !20)
!23 = !DILocation(line: 125, column: 16, scope: !20)
!24 = !DILocation(line: 126, column: 24, scope: !20)
!25 = !DILocation(line: 127, column: 5, scope: !20)
!26 = distinct !DISubprogram(name: "await_site_suspend", linkageName: "await_site_suspend", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = !DILocation(line: 135, column: 16, scope: !26)
!28 = !DILocation(line: 137, column: 16, scope: !26)
!29 = !DILocation(line: 138, column: 5, scope: !26)
!30 = distinct !DISubprogram(name: "await_site_complete", linkageName: "await_site_complete", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!31 = !DILocation(line: 146, column: 16, scope: !30)
!32 = !DILocation(line: 148, column: 23, scope: !30)
!33 = !DILocation(line: 149, column: 16, scope: !30)
!34 = !DILocation(line: 150, column: 5, scope: !30)
!35 = distinct !DISubprogram(name: "await_site_fail", linkageName: "await_site_fail", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = !DILocation(line: 158, column: 16, scope: !35)
!37 = !DILocation(line: 160, column: 16, scope: !35)
!38 = !DILocation(line: 161, column: 5, scope: !35)
!39 = distinct !DISubprogram(name: "await_site_is_active", linkageName: "await_site_is_active", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!40 = !DILocation(line: 170, column: 16, scope: !39)
!41 = !DILocation(line: 168, column: 33, scope: !39)
!42 = !DILocation(line: 169, column: 35, scope: !39)
!43 = distinct !DISubprogram(name: "await_site_has_result", linkageName: "await_site_has_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!44 = !DILocation(line: 179, column: 16, scope: !43)
!45 = !DILocation(line: 178, column: 35, scope: !43)
!46 = distinct !DISubprogram(name: "await_site_summary", linkageName: "await_site_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !47)
!47 = !{!48}
!48 = !DILocalVariable(name: "sname", scope: !46, file: !1, line: 185, type: !49)
!49 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!50 = !DILocation(line: 185, column: 5, scope: !46)
!51 = !DILocation(line: 185, scope: !46)
!52 = !DILocation(line: 186, column: 5, scope: !46)
!53 = distinct !DISubprogram(name: "phase_name", linkageName: "phase_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!54 = !DILocation(line: 220, column: 42, scope: !53)
!55 = !DILocation(line: 216, column: 38, scope: !53)
!56 = !DILocation(line: 217, column: 40, scope: !53)
!57 = !DILocation(line: 218, column: 42, scope: !53)
!58 = !DILocation(line: 219, column: 42, scope: !53)
!59 = distinct !DISubprogram(name: "phase_is_terminal", linkageName: "phase_is_terminal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!60 = !DILocation(line: 229, column: 16, scope: !59)
!61 = !DILocation(line: 227, column: 42, scope: !59)
!62 = !DILocation(line: 228, column: 42, scope: !59)
!63 = distinct !DISubprogram(name: "is_valid_phase_transition", linkageName: "is_valid_phase_transition", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!64 = !DILocation(line: 263, column: 13, scope: !63)
!65 = !DILocation(line: 241, column: 24, scope: !63)
!66 = !DILocation(line: 239, column: 48, scope: !63)
!67 = !DILocation(line: 240, column: 50, scope: !63)
!68 = !DILocation(line: 249, column: 24, scope: !63)
!69 = !DILocation(line: 246, column: 50, scope: !63)
!70 = !DILocation(line: 247, column: 50, scope: !63)
!71 = !DILocation(line: 248, column: 50, scope: !63)
!72 = !DILocation(line: 256, column: 24, scope: !63)
!73 = !DILocation(line: 254, column: 48, scope: !63)
!74 = !DILocation(line: 255, column: 50, scope: !63)
!75 = !DILocation(line: 260, column: 13, scope: !63)
!76 = distinct !DISubprogram(name: "new_state_machine", linkageName: "new_state_machine", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!77 = !DILocation(line: 296, column: 5, scope: !76)
!78 = distinct !DISubprogram(name: "state_machine_add_await", linkageName: "state_machine_add_await", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !79)
!79 = !{!80, !81, !82, !83}
!80 = !DILocalVariable(name: "len", scope: !78, file: !1, line: 315, type: !49)
!81 = !DILocalVariable(name: "id_i64", scope: !78, file: !1, line: 316, type: !49)
!82 = !DILocalVariable(name: "id", scope: !78, file: !1, line: 317, type: !49)
!83 = !DILocalVariable(name: "site", scope: !78, file: !1, line: 318, type: !49)
!84 = !DILocation(line: 313, column: 16, scope: !78)
!85 = !DILocation(line: 315, column: 5, scope: !78)
!86 = !DILocation(line: 315, scope: !78)
!87 = !DILocation(line: 316, column: 5, scope: !78)
!88 = !DILocation(line: 316, scope: !78)
!89 = !DILocation(line: 317, column: 5, scope: !78)
!90 = !DILocation(line: 317, scope: !78)
!91 = !DILocation(line: 318, column: 5, scope: !78)
!92 = !DILocation(line: 318, scope: !78)
!93 = !DILocation(line: 320, column: 5, scope: !78)
!94 = distinct !DISubprogram(name: "state_machine_begin_await", linkageName: "state_machine_begin_await", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !95)
!95 = !{!96, !97, !98, !99, !100, !101, !102, !103, !104, !105}
!96 = !DILocalVariable(name: "len", scope: !94, file: !1, line: 335, type: !49)
!97 = !DILocalVariable(name: "idx", scope: !94, file: !1, line: 336, type: !49)
!98 = !DILocalVariable(name: "list_idx", scope: !94, file: !1, line: 352, type: !49)
!99 = !DILocalVariable(name: "site_idx", scope: !94, file: !1, line: 353, type: !49)
!100 = !DILocalVariable(name: "target_site", scope: !94, file: !1, line: 354, type: !49)
!101 = !DILocalVariable(name: "new_sites", scope: !94, file: !1, line: 359, type: !49)
!102 = !DILocalVariable(name: "i", scope: !94, file: !1, line: 360, type: !49)
!103 = !DILocalVariable(name: "total", scope: !94, file: !1, line: 361, type: !49)
!104 = !DILocalVariable(name: "site", scope: !94, file: !1, line: 364, type: !49)
!105 = !DILocalVariable(name: "ok", scope: !94, file: !1, line: 365, type: !49)
!106 = !DILocation(line: 329, column: 9, scope: !94)
!107 = !DILocation(line: 333, column: 9, scope: !94)
!108 = !DILocation(line: 335, column: 5, scope: !94)
!109 = !DILocation(line: 335, scope: !94)
!110 = !DILocation(line: 336, column: 5, scope: !94)
!111 = !DILocation(line: 336, scope: !94)
!112 = !DILocation(line: 338, column: 9, scope: !94)
!113 = !DILocation(line: 346, column: 30, scope: !94)
!114 = !DILocation(line: 350, column: 28, scope: !94)
!115 = !DILocation(line: 352, column: 5, scope: !94)
!116 = !DILocation(line: 352, scope: !94)
!117 = !DILocation(line: 353, column: 5, scope: !94)
!118 = !DILocation(line: 353, scope: !94)
!119 = !DILocation(line: 354, column: 5, scope: !94)
!120 = !DILocation(line: 354, scope: !94)
!121 = !DILocation(line: 343, column: 30, scope: !94)
!122 = !DILocation(line: 356, column: 9, scope: !94)
!123 = !DILocation(line: 359, column: 5, scope: !94)
!124 = !DILocation(line: 359, scope: !94)
!125 = !DILocation(line: 360, column: 5, scope: !94)
!126 = !DILocation(line: 360, scope: !94)
!127 = !DILocation(line: 361, column: 5, scope: !94)
!128 = !DILocation(line: 361, scope: !94)
!129 = !DILocation(line: 362, column: 5, scope: !94)
!130 = !DILocation(line: 375, column: 20, scope: !94)
!131 = !DILocation(line: 376, column: 5, scope: !94)
!132 = !DILocation(line: 364, column: 13, scope: !94)
!133 = !DILocation(line: 364, scope: !94)
!134 = !DILocation(line: 365, column: 13, scope: !94)
!135 = !{!136, !136, i64 0}
!136 = !{!"vela_ptr", !7, i64 0}
!137 = !DILocation(line: 365, scope: !94)
!138 = !DILocation(line: 367, column: 17, scope: !94)
!139 = !DILocation(line: 373, column: 11, scope: !94)
!140 = distinct !DISubprogram(name: "state_machine_suspend", linkageName: "state_machine_suspend", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !141)
!141 = !{!142, !143, !144, !145, !146, !147}
!142 = !DILocalVariable(name: "list_idx", scope: !140, file: !1, line: 391, type: !49)
!143 = !DILocalVariable(name: "site_idx", scope: !140, file: !1, line: 392, type: !49)
!144 = !DILocalVariable(name: "new_sites", scope: !140, file: !1, line: 393, type: !49)
!145 = !DILocalVariable(name: "i", scope: !140, file: !1, line: 394, type: !49)
!146 = !DILocalVariable(name: "total", scope: !140, file: !1, line: 395, type: !49)
!147 = !DILocalVariable(name: "site", scope: !140, file: !1, line: 398, type: !49)
!148 = !DILocation(line: 384, column: 9, scope: !140)
!149 = !DILocation(line: 387, column: 9, scope: !140)
!150 = !DILocation(line: 389, column: 22, scope: !140)
!151 = !DILocation(line: 391, column: 5, scope: !140)
!152 = !DILocation(line: 391, scope: !140)
!153 = !DILocation(line: 392, column: 5, scope: !140)
!154 = !DILocation(line: 392, scope: !140)
!155 = !DILocation(line: 393, column: 5, scope: !140)
!156 = !DILocation(line: 393, scope: !140)
!157 = !DILocation(line: 394, column: 5, scope: !140)
!158 = !DILocation(line: 394, scope: !140)
!159 = !DILocation(line: 395, column: 5, scope: !140)
!160 = !DILocation(line: 395, scope: !140)
!161 = !DILocation(line: 396, column: 5, scope: !140)
!162 = !DILocation(line: 406, column: 20, scope: !140)
!163 = !DILocation(line: 407, column: 5, scope: !140)
!164 = !DILocation(line: 398, column: 13, scope: !140)
!165 = !DILocation(line: 398, scope: !140)
!166 = !DILocation(line: 404, column: 11, scope: !140)
!167 = distinct !DISubprogram(name: "state_machine_complete_await", linkageName: "state_machine_complete_await", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !168)
!168 = !{!169, !170, !171, !172, !173, !174}
!169 = !DILocalVariable(name: "list_idx", scope: !167, file: !1, line: 422, type: !49)
!170 = !DILocalVariable(name: "site_idx", scope: !167, file: !1, line: 423, type: !49)
!171 = !DILocalVariable(name: "new_sites", scope: !167, file: !1, line: 424, type: !49)
!172 = !DILocalVariable(name: "i", scope: !167, file: !1, line: 425, type: !49)
!173 = !DILocalVariable(name: "total", scope: !167, file: !1, line: 426, type: !49)
!174 = !DILocalVariable(name: "site", scope: !167, file: !1, line: 429, type: !49)
!175 = !DILocation(line: 415, column: 9, scope: !167)
!176 = !DILocation(line: 418, column: 9, scope: !167)
!177 = !DILocation(line: 420, column: 22, scope: !167)
!178 = !DILocation(line: 422, column: 5, scope: !167)
!179 = !DILocation(line: 422, scope: !167)
!180 = !DILocation(line: 423, column: 5, scope: !167)
!181 = !DILocation(line: 423, scope: !167)
!182 = !DILocation(line: 424, column: 5, scope: !167)
!183 = !DILocation(line: 424, scope: !167)
!184 = !DILocation(line: 425, column: 5, scope: !167)
!185 = !DILocation(line: 425, scope: !167)
!186 = !DILocation(line: 426, column: 5, scope: !167)
!187 = !DILocation(line: 426, scope: !167)
!188 = !DILocation(line: 427, column: 5, scope: !167)
!189 = !DILocation(line: 437, column: 20, scope: !167)
!190 = !DILocation(line: 438, column: 21, scope: !167)
!191 = !DILocation(line: 439, column: 28, scope: !167)
!192 = !DILocation(line: 440, column: 5, scope: !167)
!193 = !DILocation(line: 429, column: 13, scope: !167)
!194 = !DILocation(line: 429, scope: !167)
!195 = !DILocation(line: 435, column: 11, scope: !167)
!196 = distinct !DISubprogram(name: "state_machine_finish", linkageName: "state_machine_finish", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!197 = !DILocation(line: 448, column: 9, scope: !196)
!198 = !DILocation(line: 450, column: 21, scope: !196)
!199 = !DILocation(line: 451, column: 22, scope: !196)
!200 = !DILocation(line: 452, column: 28, scope: !196)
!201 = !DILocation(line: 453, column: 5, scope: !196)
!202 = distinct !DISubprogram(name: "state_machine_request_cancel", linkageName: "state_machine_request_cancel", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!203 = !DILocation(line: 462, column: 9, scope: !202)
!204 = !DILocation(line: 464, column: 25, scope: !202)
!205 = !DILocation(line: 465, column: 5, scope: !202)
!206 = distinct !DISubprogram(name: "state_machine_is_cancel_requested", linkageName: "state_machine_is_cancel_requested", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!207 = !DILocation(line: 471, column: 5, scope: !206)
!208 = distinct !DISubprogram(name: "state_machine_accept_cancel", linkageName: "state_machine_accept_cancel", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!209 = !DILocation(line: 480, column: 9, scope: !208)
!210 = !DILocation(line: 483, column: 9, scope: !208)
!211 = !DILocation(line: 485, column: 22, scope: !208)
!212 = !DILocation(line: 486, column: 28, scope: !208)
!213 = !DILocation(line: 487, column: 5, scope: !208)
!214 = distinct !DISubprogram(name: "state_machine_summary", linkageName: "state_machine_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !215)
!215 = !{!216, !217}
!216 = !DILocalVariable(name: "pname", scope: !214, file: !1, line: 496, type: !49)
!217 = !DILocalVariable(name: "site_count", scope: !214, file: !1, line: 497, type: !49)
!218 = !DILocation(line: 496, column: 5, scope: !214)
!219 = !DILocation(line: 496, scope: !214)
!220 = !DILocation(line: 497, column: 5, scope: !214)
!221 = !DILocation(line: 497, scope: !214)
!222 = !DILocation(line: 498, column: 5, scope: !214)
