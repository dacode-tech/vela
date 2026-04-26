; ModuleID = 'bootstrap/stage2/src/runtime/async/taskgroup.vl'
source_filename = "bootstrap/stage2/src/runtime/async/taskgroup.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@GROUP_ID_NONE = constant i64 0
@ERROR_NONE = constant i64 0
@SPAWN_FAILED = constant i64 -1
@MAX_GROUP_CHILDREN = constant i64 1024
@.vstr = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"Idle\00" }>
@.vstr.1 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"Running\00" }>
@.vstr.2 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"Completing\00" }>
@.vstr.3 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"Cancelling\00" }>
@.vstr.4 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"Done\00" }>
@.vstr.5 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Failed\00" }>
@.vstr.6 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"WaitAll\00" }>
@.vstr.7 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"Race\00" }>
@.vstr.8 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"FirstError\00" }>
@.vstr.9 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"Pending\00" }>
@.vstr.10 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Completed\00" }>
@.vstr.11 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Failed\00" }>
@.vstr.12 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Cancelled\00" }>
@.vstr.13 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"ChildTask(id=\00" }>
@.vstr.14 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c", idx=\00" }>
@.vstr.15 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", state=\00" }>
@.vstr.16 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.17 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"TaskGroup(id=\00" }>
@.vstr.18 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", state=\00" }>
@.vstr.19 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c", mode=\00" }>
@.vstr.20 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c", children=\00" }>
@.vstr.21 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c", done=\00" }>
@.vstr.22 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c", failed=\00" }>
@.vstr.23 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c", cancelled=\00" }>
@.vstr.24 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>

define i64 @TaskGroupState.Idle() {
entry:
  ret i64 0
}

define i64 @TaskGroupState.Running() {
entry:
  ret i64 1
}

define i64 @TaskGroupState.Completing() {
entry:
  ret i64 2
}

define i64 @TaskGroupState.Cancelling() {
entry:
  ret i64 3
}

define i64 @TaskGroupState.Done() {
entry:
  ret i64 4
}

define i64 @TaskGroupState.Failed() {
entry:
  ret i64 5
}

define ptr @group_state_name(i64 %0) !dbg !2 {
entry:
  %state = alloca i64, align 8
  store i64 %0, ptr %state, align 8
  %state1 = load i64, ptr %state, align 8
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %state1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next13
  %match.val = load i64, ptr %match.res, align 8, !dbg !5
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !6

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !6
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !6

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !7

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !7
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !7

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !8

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !8
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !8

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !9

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !9
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !9

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !10

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !10
  br i1 %match.cmp15, label %match.arm14, label %match.end, !dbg !10

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !5
}

define i1 @group_state_is_terminal(i64 %0) !dbg !11 {
entry:
  %state = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %state, align 8, !dbg !5
  %state1 = load i64, ptr %state, align 8, !dbg !5
  %match.res = alloca i64, align 8, !dbg !5
  store i64 0, ptr %match.res, align 8, !dbg !5
  %tag = and i64 %state1, 255, !dbg !5
  %match.cmp = icmp eq i64 %tag, 4, !dbg !5
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !5

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !12
  %r.i1 = trunc i64 %match.val to i1, !dbg !12
  ret i1 %r.i1, !dbg !12

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !13

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 5, !dbg !13
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !13

match.arm2:                                       ; preds = %match.next
  ret i1 true, !dbg !14

match.next4:                                      ; preds = %match.next
  br label %match.arm5, !dbg !14

match.arm5:                                       ; preds = %match.next4
  ret i1 false, !dbg !12
}

define i64 @TaskGroupMode.WaitAll() {
entry:
  ret i64 0, !dbg !12
}

define i64 @TaskGroupMode.Race() {
entry:
  ret i64 1, !dbg !12
}

define i64 @TaskGroupMode.FirstError() {
entry:
  ret i64 2, !dbg !12
}

define ptr @group_mode_name(i64 %0) !dbg !15 {
entry:
  %mode = alloca i64, align 8, !dbg !12
  store i64 %0, ptr %mode, align 8, !dbg !12
  %mode1 = load i64, ptr %mode, align 8, !dbg !12
  %match.res = alloca i64, align 8, !dbg !12
  store i64 0, ptr %match.res, align 8, !dbg !12
  %tag = and i64 %mode1, 255, !dbg !12
  %match.cmp = icmp eq i64 %tag, 0, !dbg !12
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !12

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !16
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !16
  ret ptr %ret.ptr, !dbg !16

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !17

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !17
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !17

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !18

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !18
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !18

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !16
}

define i64 @ChildState.Pending() {
entry:
  ret i64 0, !dbg !16
}

define i64 @ChildState.Completed() {
entry:
  ret i64 1, !dbg !16
}

define i64 @ChildState.Failed() {
entry:
  ret i64 2, !dbg !16
}

define i64 @ChildState.Cancelled() {
entry:
  ret i64 3, !dbg !16
}

define ptr @child_state_name(i64 %0) !dbg !19 {
entry:
  %state = alloca i64, align 8, !dbg !16
  store i64 %0, ptr %state, align 8, !dbg !16
  %state1 = load i64, ptr %state, align 8, !dbg !16
  %match.res = alloca i64, align 8, !dbg !16
  store i64 0, ptr %match.res, align 8, !dbg !16
  %tag = and i64 %state1, 255, !dbg !16
  %match.cmp = icmp eq i64 %tag, 0, !dbg !16
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !16

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !20
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !20
  ret ptr %ret.ptr, !dbg !20

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !21

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !21
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !21

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !22

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !22
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !22

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !23

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !23
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !23

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !20
}

define i1 @child_state_is_terminal(i64 %0) !dbg !24 {
entry:
  %state = alloca i64, align 8, !dbg !20
  store i64 %0, ptr %state, align 8, !dbg !20
  %state1 = load i64, ptr %state, align 8, !dbg !20
  %match.res = alloca i64, align 8, !dbg !20
  store i64 0, ptr %match.res, align 8, !dbg !20
  %tag = and i64 %state1, 255, !dbg !20
  %match.cmp = icmp eq i64 %tag, 0, !dbg !20
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !20

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !25
  %r.i1 = trunc i64 %match.val to i1, !dbg !25
  ret i1 %r.i1, !dbg !25

match.arm:                                        ; preds = %entry
  ret i1 false, !dbg !26

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !26

match.arm2:                                       ; preds = %match.next
  ret i1 true, !dbg !25
}

define i64 @ChildTask.__field_get_task_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !25
  %task_id = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %task_id, !dbg !25
}

define i64 @ChildTask.__field_set_task_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @ChildTask.__field_get_index(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !25
  %index = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %index, !dbg !25
}

define i64 @ChildTask.__field_set_index(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @ChildTask.__field_get_state(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !25
  %state = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %state, !dbg !25
}

define i64 @ChildTask.__field_set_state(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @ChildTask.__field_get_result_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !25
  %result_value = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %result_value, !dbg !25
}

define i64 @ChildTask.__field_set_result_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define i64 @ChildTask.__field_get_has_error(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !25
  %has_error = load i64, ptr %f.ptr, align 8, !dbg !25
  ret i64 %has_error, !dbg !25
}

define i64 @ChildTask.__field_set_has_error(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !25
  store i64 %1, ptr %f.ptr, align 8, !dbg !25
  ret i64 0, !dbg !25
}

define ptr @new_child_task(i64 %0, i64 %1) !dbg !27 {
entry:
  %task_id = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %task_id, align 8, !dbg !25
  %index = alloca i64, align 8, !dbg !25
  store i64 %1, ptr %index, align 8, !dbg !25
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !28
  %task_id1 = load i64, ptr %task_id, align 8, !dbg !28
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !28
  store i64 %task_id1, ptr %field, align 8, !dbg !28
  %index2 = load i64, ptr %index, align 8, !dbg !28
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !28
  store i64 %index2, ptr %field3, align 8, !dbg !28
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !28
  store i64 0, ptr %field4, align 8, !dbg !28
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !28
  store i64 0, ptr %field5, align 8, !dbg !28
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !28
  store i64 0, ptr %field6, align 8, !dbg !28
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !28
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !28
  ret ptr %ret.ptr, !dbg !28
}

declare noalias ptr @malloc(i32)

define ptr @child_task_summary(ptr %0) !dbg !29 {
entry:
  %child = alloca ptr, align 8, !dbg !28
  store ptr %0, ptr %child, align 8, !dbg !28
  %child1 = load ptr, ptr %child, align 8, !dbg !33
  %v.i64 = ptrtoint ptr %child1 to i64, !dbg !33
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !33
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !33
  %state = load i64, ptr %field, align 8, !dbg !33
  %a.ptr = inttoptr i64 %state to ptr, !dbg !33
  %call = call ptr @child_state_name(ptr %a.ptr), !dbg !33
  %r.nat = ptrtoint ptr %call to i64, !dbg !33
  %sname = alloca i64, align 8, !dbg !33
  store i64 %r.nat, ptr %sname, align 8, !dbg !33
    #dbg_declare(ptr %sname, !31, !DIExpression(), !34)
  %child2 = load ptr, ptr %child, align 8, !dbg !35
  %field3 = call i64 @ChildTask.__field_get_task_id(ptr %child2), !dbg !35
  %istr = call ptr @__vela_i64_to_string(i64 %field3), !dbg !35
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !35
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !35
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !35
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !35
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !35
  %child6 = load ptr, ptr %child, align 8, !dbg !35
  %field7 = call i64 @ChildTask.__field_get_index(ptr %child6), !dbg !35
  %istr8 = call ptr @__vela_i64_to_string(i64 %field7), !dbg !35
  %istr.i649 = ptrtoint ptr %istr8 to i64, !dbg !35
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i645, i64 %istr.i649), !dbg !35
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !35
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !35
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !35
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i6413, i64 %r.nat), !dbg !35
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !35
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !35
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !35
  %ret.ptr = inttoptr i64 %concat.i6417 to ptr, !dbg !35
  ret ptr %ret.ptr, !dbg !35
}

declare ptr @__vela_i64_to_string(i64)

declare ptr @__vela_string_concat(ptr, ptr)

define i64 @TaskGroup.__field_get_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !35
  %id = load i64, ptr %f.ptr, align 8, !dbg !35
  ret i64 %id, !dbg !35
}

define i64 @TaskGroup.__field_set_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !35
  store i64 %1, ptr %f.ptr, align 8, !dbg !35
  ret i64 0, !dbg !35
}

define i64 @TaskGroup.__field_get_state(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !35
  %state = load i64, ptr %f.ptr, align 8, !dbg !35
  ret i64 %state, !dbg !35
}

define i64 @TaskGroup.__field_set_state(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !35
  store i64 %1, ptr %f.ptr, align 8, !dbg !35
  ret i64 0, !dbg !35
}

define i64 @TaskGroup.__field_get_mode(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !35
  %mode = load i64, ptr %f.ptr, align 8, !dbg !35
  ret i64 %mode, !dbg !35
}

define i64 @TaskGroup.__field_set_mode(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !35
  store i64 %1, ptr %f.ptr, align 8, !dbg !35
  ret i64 0, !dbg !35
}

define i64 @TaskGroup.__field_get_children(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !35
  %children = load i64, ptr %f.ptr, align 8, !dbg !35
  ret i64 %children, !dbg !35
}

define i64 @TaskGroup.__field_set_children(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !35
  store i64 %1, ptr %f.ptr, align 8, !dbg !35
  ret i64 0, !dbg !35
}

define i64 @TaskGroup.__field_get_completed_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !35
  %completed_count = load i64, ptr %f.ptr, align 8, !dbg !35
  ret i64 %completed_count, !dbg !35
}

define i64 @TaskGroup.__field_set_completed_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !35
  store i64 %1, ptr %f.ptr, align 8, !dbg !35
  ret i64 0, !dbg !35
}

define i64 @TaskGroup.__field_get_failed_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !35
  %failed_count = load i64, ptr %f.ptr, align 8, !dbg !35
  ret i64 %failed_count, !dbg !35
}

define i64 @TaskGroup.__field_set_failed_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !35
  store i64 %1, ptr %f.ptr, align 8, !dbg !35
  ret i64 0, !dbg !35
}

define i64 @TaskGroup.__field_get_cancelled_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !35
  %cancelled_count = load i64, ptr %f.ptr, align 8, !dbg !35
  ret i64 %cancelled_count, !dbg !35
}

define i64 @TaskGroup.__field_set_cancelled_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !35
  store i64 %1, ptr %f.ptr, align 8, !dbg !35
  ret i64 0, !dbg !35
}

define i64 @TaskGroup.__field_get_cancel_requested(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !35
  %cancel_requested = load i64, ptr %f.ptr, align 8, !dbg !35
  ret i64 %cancel_requested, !dbg !35
}

define i64 @TaskGroup.__field_set_cancel_requested(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !35
  store i64 %1, ptr %f.ptr, align 8, !dbg !35
  ret i64 0, !dbg !35
}

define i64 @TaskGroup.__field_get_first_error_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8, !dbg !35
  %first_error_value = load i64, ptr %f.ptr, align 8, !dbg !35
  ret i64 %first_error_value, !dbg !35
}

define i64 @TaskGroup.__field_set_first_error_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8, !dbg !35
  store i64 %1, ptr %f.ptr, align 8, !dbg !35
  ret i64 0, !dbg !35
}

define i64 @TaskGroup.__field_get_has_first_error(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9, !dbg !35
  %has_first_error = load i64, ptr %f.ptr, align 8, !dbg !35
  ret i64 %has_first_error, !dbg !35
}

define i64 @TaskGroup.__field_set_has_first_error(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9, !dbg !35
  store i64 %1, ptr %f.ptr, align 8, !dbg !35
  ret i64 0, !dbg !35
}

define ptr @new_task_group(i64 %0) !dbg !36 {
entry:
  %id = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %id, align 8, !dbg !35
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !37
  %id1 = load i64, ptr %id, align 8, !dbg !37
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !37
  store i64 %id1, ptr %field, align 8, !dbg !37
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !37
  store i64 0, ptr %field2, align 8, !dbg !37
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !37
  store i64 0, ptr %field3, align 8, !dbg !37
  %call = call i64 @List.new(), !dbg !37
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !37
  store i64 %call, ptr %field4, align 8, !dbg !37
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !37
  store i64 0, ptr %field5, align 8, !dbg !37
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !37
  store i64 0, ptr %field6, align 8, !dbg !37
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !37
  store i64 0, ptr %field7, align 8, !dbg !37
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !37
  store i64 0, ptr %field8, align 8, !dbg !37
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !37
  store i64 0, ptr %field9, align 8, !dbg !37
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !37
  store i64 0, ptr %field10, align 8, !dbg !37
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !37
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !37
  ret ptr %ret.ptr, !dbg !37
}

declare i64 @List.new()

define ptr @new_task_group_race(i64 %0) !dbg !38 {
entry:
  %id = alloca i64, align 8, !dbg !37
  store i64 %0, ptr %id, align 8, !dbg !37
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !39
  %id1 = load i64, ptr %id, align 8, !dbg !39
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !39
  store i64 %id1, ptr %field, align 8, !dbg !39
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !39
  store i64 0, ptr %field2, align 8, !dbg !39
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !39
  store i64 1, ptr %field3, align 8, !dbg !39
  %call = call i64 @List.new(), !dbg !39
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !39
  store i64 %call, ptr %field4, align 8, !dbg !39
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !39
  store i64 0, ptr %field5, align 8, !dbg !39
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !39
  store i64 0, ptr %field6, align 8, !dbg !39
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !39
  store i64 0, ptr %field7, align 8, !dbg !39
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !39
  store i64 0, ptr %field8, align 8, !dbg !39
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !39
  store i64 0, ptr %field9, align 8, !dbg !39
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !39
  store i64 0, ptr %field10, align 8, !dbg !39
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !39
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !39
  ret ptr %ret.ptr, !dbg !39
}

define ptr @new_task_group_first_error(i64 %0) !dbg !40 {
entry:
  %id = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %id, align 8, !dbg !39
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !41
  %id1 = load i64, ptr %id, align 8, !dbg !41
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !41
  store i64 %id1, ptr %field, align 8, !dbg !41
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !41
  store i64 0, ptr %field2, align 8, !dbg !41
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !41
  store i64 2, ptr %field3, align 8, !dbg !41
  %call = call i64 @List.new(), !dbg !41
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !41
  store i64 %call, ptr %field4, align 8, !dbg !41
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !41
  store i64 0, ptr %field5, align 8, !dbg !41
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !41
  store i64 0, ptr %field6, align 8, !dbg !41
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !41
  store i64 0, ptr %field7, align 8, !dbg !41
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !41
  store i64 0, ptr %field8, align 8, !dbg !41
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !41
  store i64 0, ptr %field9, align 8, !dbg !41
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !41
  store i64 0, ptr %field10, align 8, !dbg !41
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !41
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !41
  ret ptr %ret.ptr, !dbg !41
}

define i64 @task_group_child_count(ptr %0) !dbg !42 {
entry:
  %group = alloca ptr, align 8, !dbg !41
  store ptr %0, ptr %group, align 8, !dbg !41
  %count = alloca i64, align 8, !dbg !47
  store i64 0, ptr %count, align 8, !dbg !47
    #dbg_declare(ptr %count, !44, !DIExpression(), !48)
  %i = alloca i64, align 8, !dbg !49
  store i64 0, ptr %i, align 8, !dbg !49
    #dbg_declare(ptr %i, !45, !DIExpression(), !50)
  %group1 = load ptr, ptr %group, align 8, !dbg !51
  %v.i64 = ptrtoint ptr %group1 to i64, !dbg !51
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !51
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !51
  %children = load i64, ptr %field, align 8, !dbg !51
  %call = call i64 @List.len(i64 %children), !dbg !51
  %len = alloca i64, align 8, !dbg !51
  store i64 %call, ptr %len, align 8, !dbg !51
    #dbg_declare(ptr %len, !46, !DIExpression(), !52)
  br label %while.cond, !dbg !53

while.cond:                                       ; preds = %while.body, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !53
  %lt = icmp slt i64 %i2, %call, !dbg !53
  %lt.i64 = zext i1 %lt to i64, !dbg !53
  %cond = trunc i64 %lt.i64 to i1, !dbg !53
  br i1 %cond, label %while.body, label %while.end, !dbg !53

while.body:                                       ; preds = %while.cond
  %count3 = load i64, ptr %count, align 8, !dbg !54
  %add = add i64 %count3, 1, !dbg !54
  store i64 %add, ptr %count, align 8, !dbg !54
  %i4 = load i64, ptr %i, align 8, !dbg !55
  %add5 = add i64 %i4, 1, !dbg !55
  store i64 %add5, ptr %i, align 8, !dbg !55
  br label %while.cond, !dbg !55

while.end:                                        ; preds = %while.cond
  %count6 = load i64, ptr %count, align 8, !dbg !56
  ret i64 %count6, !dbg !56
}

declare i64 @List.len(i64)

define i64 @task_group_pending_count(ptr %0) !dbg !57 {
entry:
  %group = alloca ptr, align 8, !dbg !56
  store ptr %0, ptr %group, align 8, !dbg !56
  %count = alloca i64, align 8, !dbg !63
  store i64 0, ptr %count, align 8, !dbg !63
    #dbg_declare(ptr %count, !59, !DIExpression(), !64)
  %i = alloca i64, align 8, !dbg !65
  store i64 0, ptr %i, align 8, !dbg !65
    #dbg_declare(ptr %i, !60, !DIExpression(), !66)
  %group1 = load ptr, ptr %group, align 8, !dbg !67
  %v.i64 = ptrtoint ptr %group1 to i64, !dbg !67
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !67
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !67
  %children = load i64, ptr %field, align 8, !dbg !67
  %call = call i64 @List.len(i64 %children), !dbg !67
  %len = alloca i64, align 8, !dbg !67
  store i64 %call, ptr %len, align 8, !dbg !67
    #dbg_declare(ptr %len, !61, !DIExpression(), !68)
  br label %while.cond, !dbg !69

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !69
  %lt = icmp slt i64 %i2, %call, !dbg !69
  %lt.i64 = zext i1 %lt to i64, !dbg !69
  %cond = trunc i64 %lt.i64 to i1, !dbg !69
  br i1 %cond, label %while.body, label %while.end, !dbg !69

while.body:                                       ; preds = %while.cond
  %group3 = load ptr, ptr %group, align 8, !dbg !70
  %v.i644 = ptrtoint ptr %group3 to i64, !dbg !70
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !70
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 3, !dbg !70
  %children7 = load i64, ptr %field6, align 8, !dbg !70
  %i8 = load i64, ptr %i, align 8, !dbg !70
  %idx = call i64 @List.__index(i64 %children7, i64 %i8), !dbg !70
  %child = alloca i64, align 8, !dbg !70
  store i64 %idx, ptr %child, align 8, !dbg !70
    #dbg_declare(ptr %child, !62, !DIExpression(), !71)
  %s.ptr9 = inttoptr i64 %idx to ptr, !dbg !70
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !70
  %state = load i64, ptr %field10, align 8, !dbg !70
  %a.ptr = inttoptr i64 %state to ptr, !dbg !70
  %call11 = call i1 @child_state_is_terminal(ptr %a.ptr), !dbg !70
  %p.nat = zext i1 %call11 to i64, !dbg !70
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !70
  %not = zext i1 %not.cmp to i64, !dbg !70
  %cond12 = trunc i64 %not to i1, !dbg !70
  br i1 %cond12, label %then, label %else, !dbg !70

while.end:                                        ; preds = %while.cond
  %count16 = load i64, ptr %count, align 8, !dbg !72
  ret i64 %count16, !dbg !72

then:                                             ; preds = %while.body
  %count13 = load i64, ptr %count, align 8, !dbg !73
  %add = add i64 %count13, 1, !dbg !73
  store i64 %add, ptr %count, align 8, !dbg !73
  br label %merge, !dbg !73

else:                                             ; preds = %while.body
  br label %merge, !dbg !73

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !73
  %i14 = load i64, ptr %i, align 8, !dbg !74
  %add15 = add i64 %i14, 1, !dbg !74
  store i64 %add15, ptr %i, align 8, !dbg !74
  br label %while.cond, !dbg !74
}

declare i64 @List.__index(i64, i64)

define i64 @task_group_spawn(ptr %0, i64 %1) !dbg !75 {
entry:
  %group = alloca ptr, align 8, !dbg !72
  store ptr %0, ptr %group, align 8, !dbg !72
  %task_id = alloca i64, align 8, !dbg !72
  store i64 %1, ptr %task_id, align 8, !dbg !72
  %group1 = load ptr, ptr %group, align 8, !dbg !72
  %v.i64 = ptrtoint ptr %group1 to i64, !dbg !72
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !72
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !72
  %state = load i64, ptr %field, align 8, !dbg !72
  %a.ptr = inttoptr i64 %state to ptr, !dbg !72
  %call = call i1 @group_state_is_terminal(ptr %a.ptr), !dbg !72
  %p.nat = zext i1 %call to i64, !dbg !72
  %cond = trunc i64 %p.nat to i1, !dbg !72
  br i1 %cond, label %then, label %else, !dbg !72

then:                                             ; preds = %entry
  ret i64 -1, !dbg !79

else:                                             ; preds = %entry
  br label %merge, !dbg !79

merge:                                            ; preds = %else
  %group2 = load ptr, ptr %group, align 8, !dbg !79
  %v.i643 = ptrtoint ptr %group2 to i64, !dbg !79
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !79
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !79
  %state6 = load i64, ptr %field5, align 8, !dbg !79
  %match.res = alloca i64, align 8, !dbg !79
  store i64 0, ptr %match.res, align 8, !dbg !79
  %tag = and i64 %state6, 255, !dbg !79
  %match.cmp = icmp eq i64 %tag, 3, !dbg !79
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !79

match.end:                                        ; preds = %match.arm10
  %match.val = load i64, ptr %match.res, align 8, !dbg !80
  %group11 = load ptr, ptr %group, align 8, !dbg !81
  %v.i6412 = ptrtoint ptr %group11 to i64, !dbg !81
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !81
  %call14 = call i64 @task_group_child_count(ptr %a.ptr13), !dbg !81
  %index = alloca i64, align 8, !dbg !81
  store i64 %call14, ptr %index, align 8, !dbg !81
    #dbg_declare(ptr %index, !77, !DIExpression(), !82)
  %task_id15 = load i64, ptr %task_id, align 8, !dbg !83
  %call16 = call ptr @new_child_task(i64 %task_id15, i64 %call14), !dbg !83
  %r.nat = ptrtoint ptr %call16 to i64, !dbg !83
  %child = alloca i64, align 8, !dbg !83
  store i64 %r.nat, ptr %child, align 8, !dbg !83
    #dbg_declare(ptr %child, !78, !DIExpression(), !84)
  %group17 = load ptr, ptr %group, align 8, !dbg !83
  %v.i6418 = ptrtoint ptr %group17 to i64, !dbg !83
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !83
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 3, !dbg !83
  %children = load i64, ptr %field20, align 8, !dbg !83
  %call21 = call i64 @List.push(i64 %children, i64 %r.nat), !dbg !83
  %group22 = load ptr, ptr %group, align 8, !dbg !83
  %v.i6423 = ptrtoint ptr %group22 to i64, !dbg !83
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !83
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 1, !dbg !83
  %state26 = load i64, ptr %field25, align 8, !dbg !83
  %match.res27 = alloca i64, align 8, !dbg !83
  store i64 0, ptr %match.res27, align 8, !dbg !83
  %tag28 = and i64 %state26, 255, !dbg !83
  %match.cmp31 = icmp eq i64 %tag28, 0, !dbg !83
  br i1 %match.cmp31, label %match.arm30, label %match.next32, !dbg !83

match.arm:                                        ; preds = %merge
  ret i64 -1, !dbg !85

match.next:                                       ; preds = %merge
  %match.cmp8 = icmp eq i64 %tag, 2, !dbg !85
  br i1 %match.cmp8, label %match.arm7, label %match.next9, !dbg !85

match.arm7:                                       ; preds = %match.next
  ret i64 -1, !dbg !80

match.next9:                                      ; preds = %match.next
  br label %match.arm10, !dbg !80

match.arm10:                                      ; preds = %match.next9
  br label %match.end, !dbg !80

match.end29:                                      ; preds = %match.arm37, %match.arm30
  %match.val38 = load i64, ptr %match.res27, align 8, !dbg !86
  ret i64 %call14, !dbg !87

match.arm30:                                      ; preds = %match.end
  %group33 = load ptr, ptr %group, align 8, !dbg !86
  %v.i6434 = ptrtoint ptr %group33 to i64, !dbg !86
  %s.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !86
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 1, !dbg !86
  store i64 1, ptr %field36, align 8, !dbg !86
  store i64 1, ptr %match.res27, align 8, !dbg !86
  br label %match.end29, !dbg !86

match.next32:                                     ; preds = %match.end
  br label %match.arm37, !dbg !86

match.arm37:                                      ; preds = %match.next32
  br label %match.end29, !dbg !86
}

declare i64 @List.push(i64, i64)

define i1 @task_group_complete_child(ptr %0, i64 %1, i64 %2) !dbg !88 {
entry:
  %group = alloca ptr, align 8, !dbg !87
  store ptr %0, ptr %group, align 8, !dbg !87
  %child_index = alloca i64, align 8, !dbg !87
  store i64 %1, ptr %child_index, align 8, !dbg !87
  %result_value = alloca i64, align 8, !dbg !87
  store i64 %2, ptr %result_value, align 8, !dbg !87
  %group1 = load ptr, ptr %group, align 8, !dbg !97
  %v.i64 = ptrtoint ptr %group1 to i64, !dbg !97
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !97
  %call = call i64 @task_group_child_count(ptr %a.ptr), !dbg !97
  %total = alloca i64, align 8, !dbg !97
  store i64 %call, ptr %total, align 8, !dbg !97
    #dbg_declare(ptr %total, !90, !DIExpression(), !98)
  %child_index2 = load i64, ptr %child_index, align 8, !dbg !97
  %ge = icmp sge i64 %child_index2, %call, !dbg !97
  %ge.i64 = zext i1 %ge to i64, !dbg !97
  %cond = trunc i64 %ge.i64 to i1, !dbg !97
  br i1 %cond, label %then, label %else, !dbg !97

then:                                             ; preds = %entry
  ret i1 false, !dbg !99

else:                                             ; preds = %entry
  br label %merge, !dbg !99

merge:                                            ; preds = %else
  %child_index3 = load i64, ptr %child_index, align 8, !dbg !100
  %target_idx = alloca i64, align 8, !dbg !100
  store i64 %child_index3, ptr %target_idx, align 8, !dbg !100
    #dbg_declare(ptr %target_idx, !91, !DIExpression(), !101)
  %new_children = alloca i64, align 8, !dbg !102
  %call4 = call i64 @List.new(), !dbg !102
  store i64 %call4, ptr %new_children, align 8, !dbg !102
    #dbg_declare(ptr %new_children, !92, !DIExpression(), !103)
  %i = alloca i64, align 8, !dbg !104
  store i64 0, ptr %i, align 8, !dbg !104
    #dbg_declare(ptr %i, !93, !DIExpression(), !105)
  %group5 = load ptr, ptr %group, align 8, !dbg !106
  %v.i646 = ptrtoint ptr %group5 to i64, !dbg !106
  %s.ptr = inttoptr i64 %v.i646 to ptr, !dbg !106
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !106
  %children = load i64, ptr %field, align 8, !dbg !106
  %call7 = call i64 @List.len(i64 %children), !dbg !106
  %len = alloca i64, align 8, !dbg !106
  store i64 %call7, ptr %len, align 8, !dbg !106
    #dbg_declare(ptr %len, !94, !DIExpression(), !107)
  %updated = alloca i64, align 8, !dbg !108
  store i64 0, ptr %updated, align 8, !dbg !108
    #dbg_declare(ptr %updated, !95, !DIExpression(), !109)
  br label %while.cond, !dbg !110

while.cond:                                       ; preds = %merge14, %merge
  %i8 = load i64, ptr %i, align 8, !dbg !110
  %lt = icmp slt i64 %i8, %call7, !dbg !110
  %lt.i64 = zext i1 %lt to i64, !dbg !110
  %cond9 = trunc i64 %lt.i64 to i1, !dbg !110
  br i1 %cond9, label %while.body, label %while.end, !dbg !110

while.body:                                       ; preds = %while.cond
  %i10 = load i64, ptr %i, align 8, !dbg !110
  %eq = icmp eq i64 %i10, %child_index3, !dbg !110
  %eq.i64 = zext i1 %eq to i64, !dbg !110
  %cond11 = trunc i64 %eq.i64 to i1, !dbg !110
  br i1 %cond11, label %then12, label %else13, !dbg !110

while.end:                                        ; preds = %while.cond
  %updated58 = load i64, ptr %updated, align 8, !dbg !111
  %not.cmp = icmp eq i64 %updated58, 0, !dbg !111
  %not = zext i1 %not.cmp to i64, !dbg !111
  %cond59 = trunc i64 %not to i1, !dbg !111
  br i1 %cond59, label %then60, label %else61, !dbg !111

then12:                                           ; preds = %while.body
  %child = alloca ptr, align 8, !dbg !112
  %group15 = load ptr, ptr %group, align 8, !dbg !112
  %v.i6416 = ptrtoint ptr %group15 to i64, !dbg !112
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !112
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 3, !dbg !112
  %children19 = load i64, ptr %field18, align 8, !dbg !112
  %i20 = load i64, ptr %i, align 8, !dbg !112
  %idx = call i64 @List.__index(i64 %children19, i64 %i20), !dbg !112
  store i64 %idx, ptr %child, align 8, !dbg !112
    #dbg_declare(ptr %child, !96, !DIExpression(), !113)
  %child21 = load ptr, ptr %child, align 8, !dbg !112
  %v.i6422 = ptrtoint ptr %child21 to i64, !dbg !112
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !112
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 2, !dbg !112
  %state = load i64, ptr %field24, align 8, !dbg !112
  %a.ptr25 = inttoptr i64 %state to ptr, !dbg !112
  %call26 = call i1 @child_state_is_terminal(ptr %a.ptr25), !dbg !112
  %p.nat = zext i1 %call26 to i64, !dbg !112
  %cond27 = trunc i64 %p.nat to i1, !dbg !112
  br i1 %cond27, label %then28, label %else29, !dbg !112

else13:                                           ; preds = %while.body
  %new_children48 = load i64, ptr %new_children, align 8, !dbg !114
  %group49 = load ptr, ptr %group, align 8, !dbg !114
  %v.i6450 = ptrtoint ptr %group49 to i64, !dbg !114
  %s.ptr51 = inttoptr i64 %v.i6450 to ptr, !dbg !114
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 3, !dbg !114
  %children53 = load i64, ptr %field52, align 8, !dbg !114
  %i54 = load i64, ptr %i, align 8, !dbg !114
  %idx55 = call i64 @List.__index(i64 %children53, i64 %i54), !dbg !114
  %call56 = call i64 @List.push(i64 %new_children48, i64 %idx55), !dbg !114
  br label %merge14, !dbg !114

merge14:                                          ; preds = %else13, %merge30
  %ifval = phi i64 [ 1, %merge30 ], [ %call56, %else13 ], !dbg !114
  %i57 = load i64, ptr %i, align 8, !dbg !111
  %add = add i64 %i57, 1, !dbg !111
  store i64 %add, ptr %i, align 8, !dbg !111
  br label %while.cond, !dbg !111

then28:                                           ; preds = %then12
  ret i1 false, !dbg !115

else29:                                           ; preds = %then12
  br label %merge30, !dbg !115

merge30:                                          ; preds = %else29
  %child31 = load ptr, ptr %child, align 8, !dbg !116
  %v.i6432 = ptrtoint ptr %child31 to i64, !dbg !116
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !116
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 2, !dbg !116
  store i64 1, ptr %field34, align 8, !dbg !116
  %result_value35 = load i64, ptr %result_value, align 8, !dbg !117
  %child36 = load ptr, ptr %child, align 8, !dbg !117
  %v.i6437 = ptrtoint ptr %child36 to i64, !dbg !117
  %s.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !117
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 3, !dbg !117
  store i64 %result_value35, ptr %field39, align 8, !dbg !117
  %child40 = load ptr, ptr %child, align 8, !dbg !118
  %v.i6441 = ptrtoint ptr %child40 to i64, !dbg !118
  %s.ptr42 = inttoptr i64 %v.i6441 to ptr, !dbg !118
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 4, !dbg !118
  store i64 0, ptr %field43, align 8, !dbg !118
  %new_children44 = load i64, ptr %new_children, align 8, !dbg !118
  %child45 = load ptr, ptr %child, align 8, !dbg !118
  %v.i6446 = ptrtoint ptr %child45 to i64, !dbg !118
  %call47 = call i64 @List.push(i64 %new_children44, i64 %v.i6446), !dbg !118
  store i64 1, ptr %updated, align 8, !dbg !114
  br label %merge14, !dbg !114

then60:                                           ; preds = %while.end
  ret i1 false, !dbg !119

else61:                                           ; preds = %while.end
  br label %merge62, !dbg !119

merge62:                                          ; preds = %else61
  %new_children63 = load i64, ptr %new_children, align 8, !dbg !120
  %group64 = load ptr, ptr %group, align 8, !dbg !120
  %v.i6465 = ptrtoint ptr %group64 to i64, !dbg !120
  %s.ptr66 = inttoptr i64 %v.i6465 to ptr, !dbg !120
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 3, !dbg !120
  store i64 %new_children63, ptr %field67, align 8, !dbg !120
  %group68 = load ptr, ptr %group, align 8, !dbg !121
  %v.i6469 = ptrtoint ptr %group68 to i64, !dbg !121
  %s.ptr70 = inttoptr i64 %v.i6469 to ptr, !dbg !121
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 4, !dbg !121
  %completed_count = load i64, ptr %field71, align 8, !dbg !121
  %add72 = add i64 %completed_count, 1, !dbg !121
  %group73 = load ptr, ptr %group, align 8, !dbg !121
  %v.i6474 = ptrtoint ptr %group73 to i64, !dbg !121
  %s.ptr75 = inttoptr i64 %v.i6474 to ptr, !dbg !121
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 4, !dbg !121
  store i64 %add72, ptr %field76, align 8, !dbg !121
  ret i1 true, !dbg !122
}

define i1 @task_group_fail_child(ptr %0, i64 %1, i64 %2) !dbg !123 {
entry:
  %group = alloca ptr, align 8, !dbg !122
  store ptr %0, ptr %group, align 8, !dbg !122
  %child_index = alloca i64, align 8, !dbg !122
  store i64 %1, ptr %child_index, align 8, !dbg !122
  %error_value = alloca i64, align 8, !dbg !122
  store i64 %2, ptr %error_value, align 8, !dbg !122
  %group1 = load ptr, ptr %group, align 8, !dbg !132
  %v.i64 = ptrtoint ptr %group1 to i64, !dbg !132
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !132
  %call = call i64 @task_group_child_count(ptr %a.ptr), !dbg !132
  %total = alloca i64, align 8, !dbg !132
  store i64 %call, ptr %total, align 8, !dbg !132
    #dbg_declare(ptr %total, !125, !DIExpression(), !133)
  %child_index2 = load i64, ptr %child_index, align 8, !dbg !132
  %ge = icmp sge i64 %child_index2, %call, !dbg !132
  %ge.i64 = zext i1 %ge to i64, !dbg !132
  %cond = trunc i64 %ge.i64 to i1, !dbg !132
  br i1 %cond, label %then, label %else, !dbg !132

then:                                             ; preds = %entry
  ret i1 false, !dbg !134

else:                                             ; preds = %entry
  br label %merge, !dbg !134

merge:                                            ; preds = %else
  %child_index3 = load i64, ptr %child_index, align 8, !dbg !135
  %target_idx = alloca i64, align 8, !dbg !135
  store i64 %child_index3, ptr %target_idx, align 8, !dbg !135
    #dbg_declare(ptr %target_idx, !126, !DIExpression(), !136)
  %new_children = alloca i64, align 8, !dbg !137
  %call4 = call i64 @List.new(), !dbg !137
  store i64 %call4, ptr %new_children, align 8, !dbg !137
    #dbg_declare(ptr %new_children, !127, !DIExpression(), !138)
  %i = alloca i64, align 8, !dbg !139
  store i64 0, ptr %i, align 8, !dbg !139
    #dbg_declare(ptr %i, !128, !DIExpression(), !140)
  %group5 = load ptr, ptr %group, align 8, !dbg !141
  %v.i646 = ptrtoint ptr %group5 to i64, !dbg !141
  %s.ptr = inttoptr i64 %v.i646 to ptr, !dbg !141
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !141
  %children = load i64, ptr %field, align 8, !dbg !141
  %call7 = call i64 @List.len(i64 %children), !dbg !141
  %len = alloca i64, align 8, !dbg !141
  store i64 %call7, ptr %len, align 8, !dbg !141
    #dbg_declare(ptr %len, !129, !DIExpression(), !142)
  %updated = alloca i64, align 8, !dbg !143
  store i64 0, ptr %updated, align 8, !dbg !143
    #dbg_declare(ptr %updated, !130, !DIExpression(), !144)
  br label %while.cond, !dbg !145

while.cond:                                       ; preds = %merge14, %merge
  %i8 = load i64, ptr %i, align 8, !dbg !145
  %lt = icmp slt i64 %i8, %call7, !dbg !145
  %lt.i64 = zext i1 %lt to i64, !dbg !145
  %cond9 = trunc i64 %lt.i64 to i1, !dbg !145
  br i1 %cond9, label %while.body, label %while.end, !dbg !145

while.body:                                       ; preds = %while.cond
  %i10 = load i64, ptr %i, align 8, !dbg !145
  %eq = icmp eq i64 %i10, %child_index3, !dbg !145
  %eq.i64 = zext i1 %eq to i64, !dbg !145
  %cond11 = trunc i64 %eq.i64 to i1, !dbg !145
  br i1 %cond11, label %then12, label %else13, !dbg !145

while.end:                                        ; preds = %while.cond
  %updated58 = load i64, ptr %updated, align 8, !dbg !146
  %not.cmp = icmp eq i64 %updated58, 0, !dbg !146
  %not = zext i1 %not.cmp to i64, !dbg !146
  %cond59 = trunc i64 %not to i1, !dbg !146
  br i1 %cond59, label %then60, label %else61, !dbg !146

then12:                                           ; preds = %while.body
  %child = alloca ptr, align 8, !dbg !147
  %group15 = load ptr, ptr %group, align 8, !dbg !147
  %v.i6416 = ptrtoint ptr %group15 to i64, !dbg !147
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !147
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 3, !dbg !147
  %children19 = load i64, ptr %field18, align 8, !dbg !147
  %i20 = load i64, ptr %i, align 8, !dbg !147
  %idx = call i64 @List.__index(i64 %children19, i64 %i20), !dbg !147
  store i64 %idx, ptr %child, align 8, !dbg !147
    #dbg_declare(ptr %child, !131, !DIExpression(), !148)
  %child21 = load ptr, ptr %child, align 8, !dbg !147
  %v.i6422 = ptrtoint ptr %child21 to i64, !dbg !147
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !147
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 2, !dbg !147
  %state = load i64, ptr %field24, align 8, !dbg !147
  %a.ptr25 = inttoptr i64 %state to ptr, !dbg !147
  %call26 = call i1 @child_state_is_terminal(ptr %a.ptr25), !dbg !147
  %p.nat = zext i1 %call26 to i64, !dbg !147
  %cond27 = trunc i64 %p.nat to i1, !dbg !147
  br i1 %cond27, label %then28, label %else29, !dbg !147

else13:                                           ; preds = %while.body
  %new_children48 = load i64, ptr %new_children, align 8, !dbg !149
  %group49 = load ptr, ptr %group, align 8, !dbg !149
  %v.i6450 = ptrtoint ptr %group49 to i64, !dbg !149
  %s.ptr51 = inttoptr i64 %v.i6450 to ptr, !dbg !149
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 3, !dbg !149
  %children53 = load i64, ptr %field52, align 8, !dbg !149
  %i54 = load i64, ptr %i, align 8, !dbg !149
  %idx55 = call i64 @List.__index(i64 %children53, i64 %i54), !dbg !149
  %call56 = call i64 @List.push(i64 %new_children48, i64 %idx55), !dbg !149
  br label %merge14, !dbg !149

merge14:                                          ; preds = %else13, %merge30
  %ifval = phi i64 [ 1, %merge30 ], [ %call56, %else13 ], !dbg !149
  %i57 = load i64, ptr %i, align 8, !dbg !146
  %add = add i64 %i57, 1, !dbg !146
  store i64 %add, ptr %i, align 8, !dbg !146
  br label %while.cond, !dbg !146

then28:                                           ; preds = %then12
  ret i1 false, !dbg !150

else29:                                           ; preds = %then12
  br label %merge30, !dbg !150

merge30:                                          ; preds = %else29
  %child31 = load ptr, ptr %child, align 8, !dbg !151
  %v.i6432 = ptrtoint ptr %child31 to i64, !dbg !151
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !151
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 2, !dbg !151
  store i64 2, ptr %field34, align 8, !dbg !151
  %error_value35 = load i64, ptr %error_value, align 8, !dbg !152
  %child36 = load ptr, ptr %child, align 8, !dbg !152
  %v.i6437 = ptrtoint ptr %child36 to i64, !dbg !152
  %s.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !152
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 3, !dbg !152
  store i64 %error_value35, ptr %field39, align 8, !dbg !152
  %child40 = load ptr, ptr %child, align 8, !dbg !153
  %v.i6441 = ptrtoint ptr %child40 to i64, !dbg !153
  %s.ptr42 = inttoptr i64 %v.i6441 to ptr, !dbg !153
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 4, !dbg !153
  store i64 1, ptr %field43, align 8, !dbg !153
  %new_children44 = load i64, ptr %new_children, align 8, !dbg !153
  %child45 = load ptr, ptr %child, align 8, !dbg !153
  %v.i6446 = ptrtoint ptr %child45 to i64, !dbg !153
  %call47 = call i64 @List.push(i64 %new_children44, i64 %v.i6446), !dbg !153
  store i64 1, ptr %updated, align 8, !dbg !149
  br label %merge14, !dbg !149

then60:                                           ; preds = %while.end
  ret i1 false, !dbg !154

else61:                                           ; preds = %while.end
  br label %merge62, !dbg !154

merge62:                                          ; preds = %else61
  %new_children63 = load i64, ptr %new_children, align 8, !dbg !155
  %group64 = load ptr, ptr %group, align 8, !dbg !155
  %v.i6465 = ptrtoint ptr %group64 to i64, !dbg !155
  %s.ptr66 = inttoptr i64 %v.i6465 to ptr, !dbg !155
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 3, !dbg !155
  store i64 %new_children63, ptr %field67, align 8, !dbg !155
  %group68 = load ptr, ptr %group, align 8, !dbg !156
  %v.i6469 = ptrtoint ptr %group68 to i64, !dbg !156
  %s.ptr70 = inttoptr i64 %v.i6469 to ptr, !dbg !156
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 5, !dbg !156
  %failed_count = load i64, ptr %field71, align 8, !dbg !156
  %add72 = add i64 %failed_count, 1, !dbg !156
  %group73 = load ptr, ptr %group, align 8, !dbg !156
  %v.i6474 = ptrtoint ptr %group73 to i64, !dbg !156
  %s.ptr75 = inttoptr i64 %v.i6474 to ptr, !dbg !156
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 5, !dbg !156
  store i64 %add72, ptr %field76, align 8, !dbg !156
  %group77 = load ptr, ptr %group, align 8, !dbg !156
  %v.i6478 = ptrtoint ptr %group77 to i64, !dbg !156
  %s.ptr79 = inttoptr i64 %v.i6478 to ptr, !dbg !156
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr79, i32 0, i32 9, !dbg !156
  %has_first_error = load i64, ptr %field80, align 8, !dbg !156
  %not.cmp81 = icmp eq i64 %has_first_error, 0, !dbg !156
  %not82 = zext i1 %not.cmp81 to i64, !dbg !156
  %cond83 = trunc i64 %not82 to i1, !dbg !156
  br i1 %cond83, label %then84, label %else85, !dbg !156

then84:                                           ; preds = %merge62
  %error_value87 = load i64, ptr %error_value, align 8, !dbg !157
  %group88 = load ptr, ptr %group, align 8, !dbg !157
  %v.i6489 = ptrtoint ptr %group88 to i64, !dbg !157
  %s.ptr90 = inttoptr i64 %v.i6489 to ptr, !dbg !157
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr90, i32 0, i32 8, !dbg !157
  store i64 %error_value87, ptr %field91, align 8, !dbg !157
  %group92 = load ptr, ptr %group, align 8, !dbg !158
  %v.i6493 = ptrtoint ptr %group92 to i64, !dbg !158
  %s.ptr94 = inttoptr i64 %v.i6493 to ptr, !dbg !158
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr94, i32 0, i32 9, !dbg !158
  store i64 1, ptr %field95, align 8, !dbg !158
  br label %merge86, !dbg !158

else85:                                           ; preds = %merge62
  br label %merge86, !dbg !158

merge86:                                          ; preds = %else85, %then84
  %ifval96 = phi i64 [ 1, %then84 ], [ 0, %else85 ], !dbg !158
  ret i1 true, !dbg !159
}

define i1 @task_group_cancel_child(ptr %0, i64 %1) !dbg !160 {
entry:
  %group = alloca ptr, align 8, !dbg !159
  store ptr %0, ptr %group, align 8, !dbg !159
  %child_index = alloca i64, align 8, !dbg !159
  store i64 %1, ptr %child_index, align 8, !dbg !159
  %group1 = load ptr, ptr %group, align 8, !dbg !169
  %v.i64 = ptrtoint ptr %group1 to i64, !dbg !169
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !169
  %call = call i64 @task_group_child_count(ptr %a.ptr), !dbg !169
  %total = alloca i64, align 8, !dbg !169
  store i64 %call, ptr %total, align 8, !dbg !169
    #dbg_declare(ptr %total, !162, !DIExpression(), !170)
  %child_index2 = load i64, ptr %child_index, align 8, !dbg !169
  %ge = icmp sge i64 %child_index2, %call, !dbg !169
  %ge.i64 = zext i1 %ge to i64, !dbg !169
  %cond = trunc i64 %ge.i64 to i1, !dbg !169
  br i1 %cond, label %then, label %else, !dbg !169

then:                                             ; preds = %entry
  ret i1 false, !dbg !171

else:                                             ; preds = %entry
  br label %merge, !dbg !171

merge:                                            ; preds = %else
  %child_index3 = load i64, ptr %child_index, align 8, !dbg !172
  %target_idx = alloca i64, align 8, !dbg !172
  store i64 %child_index3, ptr %target_idx, align 8, !dbg !172
    #dbg_declare(ptr %target_idx, !163, !DIExpression(), !173)
  %new_children = alloca i64, align 8, !dbg !174
  %call4 = call i64 @List.new(), !dbg !174
  store i64 %call4, ptr %new_children, align 8, !dbg !174
    #dbg_declare(ptr %new_children, !164, !DIExpression(), !175)
  %i = alloca i64, align 8, !dbg !176
  store i64 0, ptr %i, align 8, !dbg !176
    #dbg_declare(ptr %i, !165, !DIExpression(), !177)
  %group5 = load ptr, ptr %group, align 8, !dbg !178
  %v.i646 = ptrtoint ptr %group5 to i64, !dbg !178
  %s.ptr = inttoptr i64 %v.i646 to ptr, !dbg !178
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !178
  %children = load i64, ptr %field, align 8, !dbg !178
  %call7 = call i64 @List.len(i64 %children), !dbg !178
  %len = alloca i64, align 8, !dbg !178
  store i64 %call7, ptr %len, align 8, !dbg !178
    #dbg_declare(ptr %len, !166, !DIExpression(), !179)
  %updated = alloca i64, align 8, !dbg !180
  store i64 0, ptr %updated, align 8, !dbg !180
    #dbg_declare(ptr %updated, !167, !DIExpression(), !181)
  br label %while.cond, !dbg !182

while.cond:                                       ; preds = %merge14, %merge
  %i8 = load i64, ptr %i, align 8, !dbg !182
  %lt = icmp slt i64 %i8, %call7, !dbg !182
  %lt.i64 = zext i1 %lt to i64, !dbg !182
  %cond9 = trunc i64 %lt.i64 to i1, !dbg !182
  br i1 %cond9, label %while.body, label %while.end, !dbg !182

while.body:                                       ; preds = %while.cond
  %i10 = load i64, ptr %i, align 8, !dbg !182
  %eq = icmp eq i64 %i10, %child_index3, !dbg !182
  %eq.i64 = zext i1 %eq to i64, !dbg !182
  %cond11 = trunc i64 %eq.i64 to i1, !dbg !182
  br i1 %cond11, label %then12, label %else13, !dbg !182

while.end:                                        ; preds = %while.cond
  %updated57 = load i64, ptr %updated, align 8, !dbg !183
  %not.cmp = icmp eq i64 %updated57, 0, !dbg !183
  %not = zext i1 %not.cmp to i64, !dbg !183
  %cond58 = trunc i64 %not to i1, !dbg !183
  br i1 %cond58, label %then59, label %else60, !dbg !183

then12:                                           ; preds = %while.body
  %child = alloca ptr, align 8, !dbg !184
  %group15 = load ptr, ptr %group, align 8, !dbg !184
  %v.i6416 = ptrtoint ptr %group15 to i64, !dbg !184
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !184
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 3, !dbg !184
  %children19 = load i64, ptr %field18, align 8, !dbg !184
  %i20 = load i64, ptr %i, align 8, !dbg !184
  %idx = call i64 @List.__index(i64 %children19, i64 %i20), !dbg !184
  store i64 %idx, ptr %child, align 8, !dbg !184
    #dbg_declare(ptr %child, !168, !DIExpression(), !185)
  %child21 = load ptr, ptr %child, align 8, !dbg !184
  %v.i6422 = ptrtoint ptr %child21 to i64, !dbg !184
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !184
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 2, !dbg !184
  %state = load i64, ptr %field24, align 8, !dbg !184
  %a.ptr25 = inttoptr i64 %state to ptr, !dbg !184
  %call26 = call i1 @child_state_is_terminal(ptr %a.ptr25), !dbg !184
  %p.nat = zext i1 %call26 to i64, !dbg !184
  %cond27 = trunc i64 %p.nat to i1, !dbg !184
  br i1 %cond27, label %then28, label %else29, !dbg !184

else13:                                           ; preds = %while.body
  %new_children47 = load i64, ptr %new_children, align 8, !dbg !186
  %group48 = load ptr, ptr %group, align 8, !dbg !186
  %v.i6449 = ptrtoint ptr %group48 to i64, !dbg !186
  %s.ptr50 = inttoptr i64 %v.i6449 to ptr, !dbg !186
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 3, !dbg !186
  %children52 = load i64, ptr %field51, align 8, !dbg !186
  %i53 = load i64, ptr %i, align 8, !dbg !186
  %idx54 = call i64 @List.__index(i64 %children52, i64 %i53), !dbg !186
  %call55 = call i64 @List.push(i64 %new_children47, i64 %idx54), !dbg !186
  br label %merge14, !dbg !186

merge14:                                          ; preds = %else13, %merge30
  %ifval = phi i64 [ 1, %merge30 ], [ %call55, %else13 ], !dbg !186
  %i56 = load i64, ptr %i, align 8, !dbg !183
  %add = add i64 %i56, 1, !dbg !183
  store i64 %add, ptr %i, align 8, !dbg !183
  br label %while.cond, !dbg !183

then28:                                           ; preds = %then12
  ret i1 false, !dbg !187

else29:                                           ; preds = %then12
  br label %merge30, !dbg !187

merge30:                                          ; preds = %else29
  %child31 = load ptr, ptr %child, align 8, !dbg !188
  %v.i6432 = ptrtoint ptr %child31 to i64, !dbg !188
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !188
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 2, !dbg !188
  store i64 3, ptr %field34, align 8, !dbg !188
  %child35 = load ptr, ptr %child, align 8, !dbg !189
  %v.i6436 = ptrtoint ptr %child35 to i64, !dbg !189
  %s.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !189
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 3, !dbg !189
  store i64 0, ptr %field38, align 8, !dbg !189
  %child39 = load ptr, ptr %child, align 8, !dbg !190
  %v.i6440 = ptrtoint ptr %child39 to i64, !dbg !190
  %s.ptr41 = inttoptr i64 %v.i6440 to ptr, !dbg !190
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 4, !dbg !190
  store i64 0, ptr %field42, align 8, !dbg !190
  %new_children43 = load i64, ptr %new_children, align 8, !dbg !190
  %child44 = load ptr, ptr %child, align 8, !dbg !190
  %v.i6445 = ptrtoint ptr %child44 to i64, !dbg !190
  %call46 = call i64 @List.push(i64 %new_children43, i64 %v.i6445), !dbg !190
  store i64 1, ptr %updated, align 8, !dbg !186
  br label %merge14, !dbg !186

then59:                                           ; preds = %while.end
  ret i1 false, !dbg !191

else60:                                           ; preds = %while.end
  br label %merge61, !dbg !191

merge61:                                          ; preds = %else60
  %new_children62 = load i64, ptr %new_children, align 8, !dbg !192
  %group63 = load ptr, ptr %group, align 8, !dbg !192
  %v.i6464 = ptrtoint ptr %group63 to i64, !dbg !192
  %s.ptr65 = inttoptr i64 %v.i6464 to ptr, !dbg !192
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 3, !dbg !192
  store i64 %new_children62, ptr %field66, align 8, !dbg !192
  %group67 = load ptr, ptr %group, align 8, !dbg !193
  %v.i6468 = ptrtoint ptr %group67 to i64, !dbg !193
  %s.ptr69 = inttoptr i64 %v.i6468 to ptr, !dbg !193
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 6, !dbg !193
  %cancelled_count = load i64, ptr %field70, align 8, !dbg !193
  %add71 = add i64 %cancelled_count, 1, !dbg !193
  %group72 = load ptr, ptr %group, align 8, !dbg !193
  %v.i6473 = ptrtoint ptr %group72 to i64, !dbg !193
  %s.ptr74 = inttoptr i64 %v.i6473 to ptr, !dbg !193
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 6, !dbg !193
  store i64 %add71, ptr %field75, align 8, !dbg !193
  ret i1 true, !dbg !194
}

define i1 @task_group_request_cancel(ptr %0) !dbg !195 {
entry:
  %group = alloca ptr, align 8, !dbg !194
  store ptr %0, ptr %group, align 8, !dbg !194
  %group1 = load ptr, ptr %group, align 8, !dbg !194
  %v.i64 = ptrtoint ptr %group1 to i64, !dbg !194
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !194
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !194
  %state = load i64, ptr %field, align 8, !dbg !194
  %a.ptr = inttoptr i64 %state to ptr, !dbg !194
  %call = call i1 @group_state_is_terminal(ptr %a.ptr), !dbg !194
  %p.nat = zext i1 %call to i64, !dbg !194
  %cond = trunc i64 %p.nat to i1, !dbg !194
  br i1 %cond, label %then, label %else, !dbg !194

then:                                             ; preds = %entry
  ret i1 false, !dbg !196

else:                                             ; preds = %entry
  br label %merge, !dbg !196

merge:                                            ; preds = %else
  %group2 = load ptr, ptr %group, align 8, !dbg !197
  %v.i643 = ptrtoint ptr %group2 to i64, !dbg !197
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !197
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 7, !dbg !197
  store i64 1, ptr %field5, align 8, !dbg !197
  %group6 = load ptr, ptr %group, align 8, !dbg !197
  %v.i647 = ptrtoint ptr %group6 to i64, !dbg !197
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !197
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !197
  %state10 = load i64, ptr %field9, align 8, !dbg !197
  %match.res = alloca i64, align 8, !dbg !197
  store i64 0, ptr %match.res, align 8, !dbg !197
  %tag = and i64 %state10, 255, !dbg !197
  %match.cmp = icmp eq i64 %tag, 0, !dbg !197
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !197

match.end:                                        ; preds = %match.arm29, %match.arm22, %match.arm15, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !198
  ret i1 true, !dbg !199

match.arm:                                        ; preds = %merge
  %group11 = load ptr, ptr %group, align 8, !dbg !200
  %v.i6412 = ptrtoint ptr %group11 to i64, !dbg !200
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !200
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !200
  store i64 4, ptr %field14, align 8, !dbg !200
  store i64 4, ptr %match.res, align 8, !dbg !200
  br label %match.end, !dbg !200

match.next:                                       ; preds = %merge
  %match.cmp16 = icmp eq i64 %tag, 1, !dbg !200
  br i1 %match.cmp16, label %match.arm15, label %match.next17, !dbg !200

match.arm15:                                      ; preds = %match.next
  %group18 = load ptr, ptr %group, align 8, !dbg !201
  %v.i6419 = ptrtoint ptr %group18 to i64, !dbg !201
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !201
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 1, !dbg !201
  store i64 3, ptr %field21, align 8, !dbg !201
  store i64 3, ptr %match.res, align 8, !dbg !201
  br label %match.end, !dbg !201

match.next17:                                     ; preds = %match.next
  %match.cmp23 = icmp eq i64 %tag, 2, !dbg !201
  br i1 %match.cmp23, label %match.arm22, label %match.next24, !dbg !201

match.arm22:                                      ; preds = %match.next17
  %group25 = load ptr, ptr %group, align 8, !dbg !198
  %v.i6426 = ptrtoint ptr %group25 to i64, !dbg !198
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !198
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 1, !dbg !198
  store i64 3, ptr %field28, align 8, !dbg !198
  store i64 3, ptr %match.res, align 8, !dbg !198
  br label %match.end, !dbg !198

match.next24:                                     ; preds = %match.next17
  br label %match.arm29, !dbg !198

match.arm29:                                      ; preds = %match.next24
  br label %match.end, !dbg !198
}

define i1 @task_group_is_all_done(ptr %0) !dbg !202 {
entry:
  %group = alloca ptr, align 8, !dbg !199
  store ptr %0, ptr %group, align 8, !dbg !199
  %i = alloca i64, align 8, !dbg !207
  store i64 0, ptr %i, align 8, !dbg !207
    #dbg_declare(ptr %i, !204, !DIExpression(), !208)
  %group1 = load ptr, ptr %group, align 8, !dbg !209
  %v.i64 = ptrtoint ptr %group1 to i64, !dbg !209
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !209
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !209
  %children = load i64, ptr %field, align 8, !dbg !209
  %call = call i64 @List.len(i64 %children), !dbg !209
  %len = alloca i64, align 8, !dbg !209
  store i64 %call, ptr %len, align 8, !dbg !209
    #dbg_declare(ptr %len, !205, !DIExpression(), !210)
  br label %while.cond, !dbg !211

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !211
  %lt = icmp slt i64 %i2, %call, !dbg !211
  %lt.i64 = zext i1 %lt to i64, !dbg !211
  %cond = trunc i64 %lt.i64 to i1, !dbg !211
  br i1 %cond, label %while.body, label %while.end, !dbg !211

while.body:                                       ; preds = %while.cond
  %group3 = load ptr, ptr %group, align 8, !dbg !212
  %v.i644 = ptrtoint ptr %group3 to i64, !dbg !212
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !212
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 3, !dbg !212
  %children7 = load i64, ptr %field6, align 8, !dbg !212
  %i8 = load i64, ptr %i, align 8, !dbg !212
  %idx = call i64 @List.__index(i64 %children7, i64 %i8), !dbg !212
  %child = alloca i64, align 8, !dbg !212
  store i64 %idx, ptr %child, align 8, !dbg !212
    #dbg_declare(ptr %child, !206, !DIExpression(), !213)
  %s.ptr9 = inttoptr i64 %idx to ptr, !dbg !212
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !212
  %state = load i64, ptr %field10, align 8, !dbg !212
  %a.ptr = inttoptr i64 %state to ptr, !dbg !212
  %call11 = call i1 @child_state_is_terminal(ptr %a.ptr), !dbg !212
  %p.nat = zext i1 %call11 to i64, !dbg !212
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !212
  %not = zext i1 %not.cmp to i64, !dbg !212
  %cond12 = trunc i64 %not to i1, !dbg !212
  br i1 %cond12, label %then, label %else, !dbg !212

while.end:                                        ; preds = %while.cond
  ret i1 true, !dbg !214

then:                                             ; preds = %while.body
  ret i1 false, !dbg !215

else:                                             ; preds = %while.body
  br label %merge, !dbg !215

merge:                                            ; preds = %else
  %i13 = load i64, ptr %i, align 8, !dbg !216
  %add = add i64 %i13, 1, !dbg !216
  store i64 %add, ptr %i, align 8, !dbg !216
  br label %while.cond, !dbg !216
}

define void @task_group_check_completion(ptr %0) !dbg !217 {
entry:
  %group = alloca ptr, align 8, !dbg !214
  store ptr %0, ptr %group, align 8, !dbg !214
  %group1 = load ptr, ptr %group, align 8, !dbg !214
  %v.i64 = ptrtoint ptr %group1 to i64, !dbg !214
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !214
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !214
  %state = load i64, ptr %field, align 8, !dbg !214
  %a.ptr = inttoptr i64 %state to ptr, !dbg !214
  %call = call i1 @group_state_is_terminal(ptr %a.ptr), !dbg !214
  %p.nat = zext i1 %call to i64, !dbg !214
  %cond = trunc i64 %p.nat to i1, !dbg !214
  br i1 %cond, label %then, label %else, !dbg !214

then:                                             ; preds = %entry
  ret void, !dbg !218

else:                                             ; preds = %entry
  br label %merge, !dbg !218

merge:                                            ; preds = %else
  %group2 = load ptr, ptr %group, align 8, !dbg !218
  %v.i643 = ptrtoint ptr %group2 to i64, !dbg !218
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !218
  %call5 = call i1 @task_group_is_all_done(ptr %a.ptr4), !dbg !218
  %p.nat6 = zext i1 %call5 to i64, !dbg !218
  %not.cmp = icmp eq i64 %p.nat6, 0, !dbg !218
  %not = zext i1 %not.cmp to i64, !dbg !218
  %cond7 = trunc i64 %not to i1, !dbg !218
  br i1 %cond7, label %then8, label %else9, !dbg !218

then8:                                            ; preds = %merge
  ret void, !dbg !219

else9:                                            ; preds = %merge
  br label %merge10, !dbg !219

merge10:                                          ; preds = %else9
  %group11 = load ptr, ptr %group, align 8, !dbg !219
  %v.i6412 = ptrtoint ptr %group11 to i64, !dbg !219
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !219
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !219
  %mode = load i64, ptr %field14, align 8, !dbg !219
  %match.res = alloca i64, align 8, !dbg !219
  store i64 0, ptr %match.res, align 8, !dbg !219
  %tag = and i64 %mode, 255, !dbg !219
  %match.cmp = icmp eq i64 %tag, 1, !dbg !219
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !219

match.end:                                        ; preds = %match.arm45
  %match.val = load i64, ptr %match.res, align 8, !dbg !220
  %group46 = load ptr, ptr %group, align 8, !dbg !220
  %v.i6447 = ptrtoint ptr %group46 to i64, !dbg !220
  %s.ptr48 = inttoptr i64 %v.i6447 to ptr, !dbg !220
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 5, !dbg !220
  %failed_count50 = load i64, ptr %field49, align 8, !dbg !220
  %gt51 = icmp sgt i64 %failed_count50, 0, !dbg !220
  %gt.i6452 = zext i1 %gt51 to i64, !dbg !220
  %cond53 = trunc i64 %gt.i6452 to i1, !dbg !220
  br i1 %cond53, label %then54, label %else55, !dbg !220

match.arm:                                        ; preds = %merge10
  %group15 = load ptr, ptr %group, align 8, !dbg !219
  %v.i6416 = ptrtoint ptr %group15 to i64, !dbg !219
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !219
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 4, !dbg !219
  %completed_count = load i64, ptr %field18, align 8, !dbg !219
  %gt = icmp sgt i64 %completed_count, 0, !dbg !219
  %gt.i64 = zext i1 %gt to i64, !dbg !219
  %cond19 = trunc i64 %gt.i64 to i1, !dbg !219
  br i1 %cond19, label %then20, label %else21, !dbg !219

match.next:                                       ; preds = %merge10
  br label %match.arm45, !dbg !220

then20:                                           ; preds = %match.arm
  %group23 = load ptr, ptr %group, align 8, !dbg !221
  %v.i6424 = ptrtoint ptr %group23 to i64, !dbg !221
  %s.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !221
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 1, !dbg !221
  store i64 4, ptr %field26, align 8, !dbg !221
  ret void, !dbg !222

else21:                                           ; preds = %match.arm
  br label %merge22, !dbg !222

merge22:                                          ; preds = %else21
  %group27 = load ptr, ptr %group, align 8, !dbg !222
  %v.i6428 = ptrtoint ptr %group27 to i64, !dbg !222
  %s.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !222
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 5, !dbg !222
  %failed_count = load i64, ptr %field30, align 8, !dbg !222
  %gt31 = icmp sgt i64 %failed_count, 0, !dbg !222
  %gt.i6432 = zext i1 %gt31 to i64, !dbg !222
  %cond33 = trunc i64 %gt.i6432 to i1, !dbg !222
  br i1 %cond33, label %then34, label %else35, !dbg !222

then34:                                           ; preds = %merge22
  %group37 = load ptr, ptr %group, align 8, !dbg !223
  %v.i6438 = ptrtoint ptr %group37 to i64, !dbg !223
  %s.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !223
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 1, !dbg !223
  store i64 5, ptr %field40, align 8, !dbg !223
  ret void, !dbg !224

else35:                                           ; preds = %merge22
  br label %merge36, !dbg !224

merge36:                                          ; preds = %else35
  %group41 = load ptr, ptr %group, align 8, !dbg !225
  %v.i6442 = ptrtoint ptr %group41 to i64, !dbg !225
  %s.ptr43 = inttoptr i64 %v.i6442 to ptr, !dbg !225
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 1, !dbg !225
  store i64 4, ptr %field44, align 8, !dbg !225
  ret void, !dbg !220

match.arm45:                                      ; preds = %match.next
  br label %match.end, !dbg !220

then54:                                           ; preds = %match.end
  %group57 = load ptr, ptr %group, align 8, !dbg !226
  %v.i6458 = ptrtoint ptr %group57 to i64, !dbg !226
  %s.ptr59 = inttoptr i64 %v.i6458 to ptr, !dbg !226
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 1, !dbg !226
  store i64 5, ptr %field60, align 8, !dbg !226
  ret void, !dbg !227

else55:                                           ; preds = %match.end
  br label %merge56, !dbg !227

merge56:                                          ; preds = %else55
  %group61 = load ptr, ptr %group, align 8, !dbg !228
  %v.i6462 = ptrtoint ptr %group61 to i64, !dbg !228
  %s.ptr63 = inttoptr i64 %v.i6462 to ptr, !dbg !228
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 1, !dbg !228
  store i64 4, ptr %field64, align 8, !dbg !228
  ret void, !dbg !228
}

define i1 @task_group_should_cancel_siblings(ptr %0) !dbg !229 {
entry:
  %group = alloca ptr, align 8, !dbg !228
  store ptr %0, ptr %group, align 8, !dbg !228
  %group1 = load ptr, ptr %group, align 8, !dbg !228
  %v.i64 = ptrtoint ptr %group1 to i64, !dbg !228
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !228
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !228
  %mode = load i64, ptr %field, align 8, !dbg !228
  %match.res = alloca i64, align 8, !dbg !228
  store i64 0, ptr %match.res, align 8, !dbg !228
  %tag = and i64 %mode, 255, !dbg !228
  %match.cmp = icmp eq i64 %tag, 1, !dbg !228
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !228

match.end:                                        ; preds = %match.next8
  %match.val = load i64, ptr %match.res, align 8, !dbg !230
  %r.i1 = trunc i64 %match.val to i1, !dbg !230
  ret i1 %r.i1, !dbg !230

match.arm:                                        ; preds = %entry
  %group2 = load ptr, ptr %group, align 8, !dbg !228
  %v.i643 = ptrtoint ptr %group2 to i64, !dbg !228
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !228
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !228
  %completed_count = load i64, ptr %field5, align 8, !dbg !228
  %gt = icmp sgt i64 %completed_count, 0, !dbg !228
  %gt.i64 = zext i1 %gt to i64, !dbg !228
  %cond = trunc i64 %gt.i64 to i1, !dbg !228
  br i1 %cond, label %then, label %else, !dbg !228

match.next:                                       ; preds = %entry
  %match.cmp7 = icmp eq i64 %tag, 2, !dbg !231
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !231

then:                                             ; preds = %match.arm
  ret i1 true, !dbg !232

else:                                             ; preds = %match.arm
  br label %merge, !dbg !232

merge:                                            ; preds = %else
  ret i1 false, !dbg !231

match.arm6:                                       ; preds = %match.next
  %group9 = load ptr, ptr %group, align 8, !dbg !231
  %v.i6410 = ptrtoint ptr %group9 to i64, !dbg !231
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !231
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 5, !dbg !231
  %failed_count = load i64, ptr %field12, align 8, !dbg !231
  %gt13 = icmp sgt i64 %failed_count, 0, !dbg !231
  %gt.i6414 = zext i1 %gt13 to i64, !dbg !231
  %cond15 = trunc i64 %gt.i6414 to i1, !dbg !231
  br i1 %cond15, label %then16, label %else17, !dbg !231

match.next8:                                      ; preds = %match.next
  %match.cmp20 = icmp eq i64 %tag, 0, !dbg !233
  br i1 %match.cmp20, label %match.arm19, label %match.end, !dbg !233

then16:                                           ; preds = %match.arm6
  ret i1 true, !dbg !234

else17:                                           ; preds = %match.arm6
  br label %merge18, !dbg !234

merge18:                                          ; preds = %else17
  ret i1 false, !dbg !233

match.arm19:                                      ; preds = %match.next8
  ret i1 false, !dbg !230
}

define i64 @task_group_first_error(ptr %0) !dbg !235 {
entry:
  %group = alloca ptr, align 8, !dbg !230
  store ptr %0, ptr %group, align 8, !dbg !230
  %group1 = load ptr, ptr %group, align 8, !dbg !236
  %v.i64 = ptrtoint ptr %group1 to i64, !dbg !236
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !236
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !236
  %first_error_value = load i64, ptr %field, align 8, !dbg !236
  ret i64 %first_error_value, !dbg !236
}

define ptr @task_group_summary(ptr %0) !dbg !237 {
entry:
  %group = alloca ptr, align 8, !dbg !236
  store ptr %0, ptr %group, align 8, !dbg !236
  %group1 = load ptr, ptr %group, align 8, !dbg !242
  %v.i64 = ptrtoint ptr %group1 to i64, !dbg !242
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !242
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !242
  %state = load i64, ptr %field, align 8, !dbg !242
  %a.ptr = inttoptr i64 %state to ptr, !dbg !242
  %call = call ptr @group_state_name(ptr %a.ptr), !dbg !242
  %r.nat = ptrtoint ptr %call to i64, !dbg !242
  %sname = alloca i64, align 8, !dbg !242
  store i64 %r.nat, ptr %sname, align 8, !dbg !242
    #dbg_declare(ptr %sname, !239, !DIExpression(), !243)
  %group2 = load ptr, ptr %group, align 8, !dbg !244
  %v.i643 = ptrtoint ptr %group2 to i64, !dbg !244
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !244
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !244
  %mode = load i64, ptr %field5, align 8, !dbg !244
  %a.ptr6 = inttoptr i64 %mode to ptr, !dbg !244
  %call7 = call ptr @group_mode_name(ptr %a.ptr6), !dbg !244
  %r.nat8 = ptrtoint ptr %call7 to i64, !dbg !244
  %mname = alloca i64, align 8, !dbg !244
  store i64 %r.nat8, ptr %mname, align 8, !dbg !244
    #dbg_declare(ptr %mname, !240, !DIExpression(), !245)
  %group9 = load ptr, ptr %group, align 8, !dbg !246
  %v.i6410 = ptrtoint ptr %group9 to i64, !dbg !246
  %a.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !246
  %call12 = call i64 @task_group_child_count(ptr %a.ptr11), !dbg !246
  %total = alloca i64, align 8, !dbg !246
  store i64 %call12, ptr %total, align 8, !dbg !246
    #dbg_declare(ptr %total, !241, !DIExpression(), !247)
  %group13 = load ptr, ptr %group, align 8, !dbg !248
  %field14 = call i64 @TaskGroup.__field_get_id(ptr %group13), !dbg !248
  %istr = call ptr @__vela_i64_to_string(i64 %field14), !dbg !248
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !248
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !248
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !248
  %concat15 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !248
  %concat.i6416 = ptrtoint ptr %concat15 to i64, !dbg !248
  %concat17 = call ptr @__vela_string_concat(i64 %concat.i6416, i64 %r.nat), !dbg !248
  %concat.i6418 = ptrtoint ptr %concat17 to i64, !dbg !248
  %concat19 = call ptr @__vela_string_concat(i64 %concat.i6418, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !248
  %concat.i6420 = ptrtoint ptr %concat19 to i64, !dbg !248
  %concat21 = call ptr @__vela_string_concat(i64 %concat.i6420, i64 %r.nat8), !dbg !248
  %concat.i6422 = ptrtoint ptr %concat21 to i64, !dbg !248
  %concat23 = call ptr @__vela_string_concat(i64 %concat.i6422, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !248
  %concat.i6424 = ptrtoint ptr %concat23 to i64, !dbg !248
  %istr25 = call ptr @__vela_i64_to_string(i64 %call12), !dbg !248
  %istr.i6426 = ptrtoint ptr %istr25 to i64, !dbg !248
  %concat27 = call ptr @__vela_string_concat(i64 %concat.i6424, i64 %istr.i6426), !dbg !248
  %concat.i6428 = ptrtoint ptr %concat27 to i64, !dbg !248
  %concat29 = call ptr @__vela_string_concat(i64 %concat.i6428, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !248
  %concat.i6430 = ptrtoint ptr %concat29 to i64, !dbg !248
  %group31 = load ptr, ptr %group, align 8, !dbg !248
  %field32 = call i64 @TaskGroup.__field_get_completed_count(ptr %group31), !dbg !248
  %istr33 = call ptr @__vela_i64_to_string(i64 %field32), !dbg !248
  %istr.i6434 = ptrtoint ptr %istr33 to i64, !dbg !248
  %concat35 = call ptr @__vela_string_concat(i64 %concat.i6430, i64 %istr.i6434), !dbg !248
  %concat.i6436 = ptrtoint ptr %concat35 to i64, !dbg !248
  %concat37 = call ptr @__vela_string_concat(i64 %concat.i6436, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !248
  %concat.i6438 = ptrtoint ptr %concat37 to i64, !dbg !248
  %group39 = load ptr, ptr %group, align 8, !dbg !248
  %field40 = call i64 @TaskGroup.__field_get_failed_count(ptr %group39), !dbg !248
  %istr41 = call ptr @__vela_i64_to_string(i64 %field40), !dbg !248
  %istr.i6442 = ptrtoint ptr %istr41 to i64, !dbg !248
  %concat43 = call ptr @__vela_string_concat(i64 %concat.i6438, i64 %istr.i6442), !dbg !248
  %concat.i6444 = ptrtoint ptr %concat43 to i64, !dbg !248
  %concat45 = call ptr @__vela_string_concat(i64 %concat.i6444, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !248
  %concat.i6446 = ptrtoint ptr %concat45 to i64, !dbg !248
  %group47 = load ptr, ptr %group, align 8, !dbg !248
  %field48 = call i64 @TaskGroup.__field_get_cancelled_count(ptr %group47), !dbg !248
  %istr49 = call ptr @__vela_i64_to_string(i64 %field48), !dbg !248
  %istr.i6450 = ptrtoint ptr %istr49 to i64, !dbg !248
  %concat51 = call ptr @__vela_string_concat(i64 %concat.i6446, i64 %istr.i6450), !dbg !248
  %concat.i6452 = ptrtoint ptr %concat51 to i64, !dbg !248
  %concat53 = call ptr @__vela_string_concat(i64 %concat.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !248
  %concat.i6454 = ptrtoint ptr %concat53 to i64, !dbg !248
  %ret.ptr = inttoptr i64 %concat.i6454 to ptr, !dbg !248
  ret ptr %ret.ptr, !dbg !248
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/async/taskgroup.vl", directory: ".")
!2 = distinct !DISubprogram(name: "group_state_name", linkageName: "group_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 50, column: 36, scope: !2)
!6 = !DILocation(line: 45, column: 34, scope: !2)
!7 = !DILocation(line: 46, column: 37, scope: !2)
!8 = !DILocation(line: 47, column: 40, scope: !2)
!9 = !DILocation(line: 48, column: 40, scope: !2)
!10 = !DILocation(line: 49, column: 34, scope: !2)
!11 = distinct !DISubprogram(name: "group_state_is_terminal", linkageName: "group_state_is_terminal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!12 = !DILocation(line: 59, column: 16, scope: !11)
!13 = !DILocation(line: 57, column: 34, scope: !11)
!14 = !DILocation(line: 58, column: 36, scope: !11)
!15 = distinct !DISubprogram(name: "group_mode_name", linkageName: "group_mode_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!16 = !DILocation(line: 79, column: 39, scope: !15)
!17 = !DILocation(line: 77, column: 36, scope: !15)
!18 = !DILocation(line: 78, column: 33, scope: !15)
!19 = distinct !DISubprogram(name: "child_state_name", linkageName: "child_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!20 = !DILocation(line: 101, column: 35, scope: !19)
!21 = !DILocation(line: 98, column: 33, scope: !19)
!22 = !DILocation(line: 99, column: 35, scope: !19)
!23 = !DILocation(line: 100, column: 32, scope: !19)
!24 = distinct !DISubprogram(name: "child_state_is_terminal", linkageName: "child_state_is_terminal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 109, column: 16, scope: !24)
!26 = !DILocation(line: 108, column: 33, scope: !24)
!27 = distinct !DISubprogram(name: "new_child_task", linkageName: "new_child_task", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!28 = !DILocation(line: 128, column: 5, scope: !27)
!29 = distinct !DISubprogram(name: "child_task_summary", linkageName: "child_task_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !30)
!30 = !{!31}
!31 = !DILocalVariable(name: "sname", scope: !29, file: !1, line: 139, type: !32)
!32 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!33 = !DILocation(line: 139, column: 5, scope: !29)
!34 = !DILocation(line: 139, scope: !29)
!35 = !DILocation(line: 140, column: 5, scope: !29)
!36 = distinct !DISubprogram(name: "new_task_group", linkageName: "new_task_group", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = !DILocation(line: 168, column: 5, scope: !36)
!38 = distinct !DISubprogram(name: "new_task_group_race", linkageName: "new_task_group_race", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = !DILocation(line: 184, column: 5, scope: !38)
!40 = distinct !DISubprogram(name: "new_task_group_first_error", linkageName: "new_task_group_first_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 200, column: 5, scope: !40)
!42 = distinct !DISubprogram(name: "task_group_child_count", linkageName: "task_group_child_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !43)
!43 = !{!44, !45, !46}
!44 = !DILocalVariable(name: "count", scope: !42, file: !1, line: 220, type: !32)
!45 = !DILocalVariable(name: "i", scope: !42, file: !1, line: 221, type: !32)
!46 = !DILocalVariable(name: "len", scope: !42, file: !1, line: 222, type: !32)
!47 = !DILocation(line: 220, column: 5, scope: !42)
!48 = !DILocation(line: 220, scope: !42)
!49 = !DILocation(line: 221, column: 5, scope: !42)
!50 = !DILocation(line: 221, scope: !42)
!51 = !DILocation(line: 222, column: 5, scope: !42)
!52 = !DILocation(line: 222, scope: !42)
!53 = !DILocation(line: 223, column: 5, scope: !42)
!54 = !DILocation(line: 224, column: 15, scope: !42)
!55 = !DILocation(line: 225, column: 11, scope: !42)
!56 = !DILocation(line: 227, column: 5, scope: !42)
!57 = distinct !DISubprogram(name: "task_group_pending_count", linkageName: "task_group_pending_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !58)
!58 = !{!59, !60, !61, !62}
!59 = !DILocalVariable(name: "count", scope: !57, file: !1, line: 232, type: !32)
!60 = !DILocalVariable(name: "i", scope: !57, file: !1, line: 233, type: !32)
!61 = !DILocalVariable(name: "len", scope: !57, file: !1, line: 234, type: !32)
!62 = !DILocalVariable(name: "child", scope: !57, file: !1, line: 236, type: !32)
!63 = !DILocation(line: 232, column: 5, scope: !57)
!64 = !DILocation(line: 232, scope: !57)
!65 = !DILocation(line: 233, column: 5, scope: !57)
!66 = !DILocation(line: 233, scope: !57)
!67 = !DILocation(line: 234, column: 5, scope: !57)
!68 = !DILocation(line: 234, scope: !57)
!69 = !DILocation(line: 235, column: 5, scope: !57)
!70 = !DILocation(line: 236, column: 9, scope: !57)
!71 = !DILocation(line: 236, scope: !57)
!72 = !DILocation(line: 242, column: 5, scope: !57)
!73 = !DILocation(line: 238, column: 19, scope: !57)
!74 = !DILocation(line: 240, column: 11, scope: !57)
!75 = distinct !DISubprogram(name: "task_group_spawn", linkageName: "task_group_spawn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !76)
!76 = !{!77, !78}
!77 = !DILocalVariable(name: "index", scope: !75, file: !1, line: 261, type: !32)
!78 = !DILocalVariable(name: "child", scope: !75, file: !1, line: 262, type: !32)
!79 = !DILocation(line: 254, column: 9, scope: !75)
!80 = !DILocation(line: 258, column: 40, scope: !75)
!81 = !DILocation(line: 261, column: 5, scope: !75)
!82 = !DILocation(line: 261, scope: !75)
!83 = !DILocation(line: 262, column: 5, scope: !75)
!84 = !DILocation(line: 262, scope: !75)
!85 = !DILocation(line: 257, column: 40, scope: !75)
!86 = !DILocation(line: 267, column: 25, scope: !75)
!87 = !DILocation(line: 271, column: 5, scope: !75)
!88 = distinct !DISubprogram(name: "task_group_complete_child", linkageName: "task_group_complete_child", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !89)
!89 = !{!90, !91, !92, !93, !94, !95, !96}
!90 = !DILocalVariable(name: "total", scope: !88, file: !1, line: 281, type: !32)
!91 = !DILocalVariable(name: "target_idx", scope: !88, file: !1, line: 286, type: !32)
!92 = !DILocalVariable(name: "new_children", scope: !88, file: !1, line: 287, type: !32)
!93 = !DILocalVariable(name: "i", scope: !88, file: !1, line: 288, type: !32)
!94 = !DILocalVariable(name: "len", scope: !88, file: !1, line: 289, type: !32)
!95 = !DILocalVariable(name: "updated", scope: !88, file: !1, line: 290, type: !32)
!96 = !DILocalVariable(name: "child", scope: !88, file: !1, line: 293, type: !32)
!97 = !DILocation(line: 281, column: 5, scope: !88)
!98 = !DILocation(line: 281, scope: !88)
!99 = !DILocation(line: 283, column: 9, scope: !88)
!100 = !DILocation(line: 286, column: 5, scope: !88)
!101 = !DILocation(line: 286, scope: !88)
!102 = !DILocation(line: 287, column: 5, scope: !88)
!103 = !DILocation(line: 287, scope: !88)
!104 = !DILocation(line: 288, column: 5, scope: !88)
!105 = !DILocation(line: 288, scope: !88)
!106 = !DILocation(line: 289, column: 5, scope: !88)
!107 = !DILocation(line: 289, scope: !88)
!108 = !DILocation(line: 290, column: 5, scope: !88)
!109 = !DILocation(line: 290, scope: !88)
!110 = !DILocation(line: 291, column: 5, scope: !88)
!111 = !DILocation(line: 305, column: 11, scope: !88)
!112 = !DILocation(line: 293, column: 13, scope: !88)
!113 = !DILocation(line: 293, scope: !88)
!114 = !DILocation(line: 301, column: 21, scope: !88)
!115 = !DILocation(line: 295, column: 17, scope: !88)
!116 = !DILocation(line: 297, column: 25, scope: !88)
!117 = !DILocation(line: 298, column: 32, scope: !88)
!118 = !DILocation(line: 299, column: 29, scope: !88)
!119 = !DILocation(line: 308, column: 9, scope: !88)
!120 = !DILocation(line: 310, column: 20, scope: !88)
!121 = !DILocation(line: 311, column: 27, scope: !88)
!122 = !DILocation(line: 312, column: 5, scope: !88)
!123 = distinct !DISubprogram(name: "task_group_fail_child", linkageName: "task_group_fail_child", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !124)
!124 = !{!125, !126, !127, !128, !129, !130, !131}
!125 = !DILocalVariable(name: "total", scope: !123, file: !1, line: 319, type: !32)
!126 = !DILocalVariable(name: "target_idx", scope: !123, file: !1, line: 323, type: !32)
!127 = !DILocalVariable(name: "new_children", scope: !123, file: !1, line: 324, type: !32)
!128 = !DILocalVariable(name: "i", scope: !123, file: !1, line: 325, type: !32)
!129 = !DILocalVariable(name: "len", scope: !123, file: !1, line: 326, type: !32)
!130 = !DILocalVariable(name: "updated", scope: !123, file: !1, line: 327, type: !32)
!131 = !DILocalVariable(name: "child", scope: !123, file: !1, line: 330, type: !32)
!132 = !DILocation(line: 319, column: 5, scope: !123)
!133 = !DILocation(line: 319, scope: !123)
!134 = !DILocation(line: 321, column: 9, scope: !123)
!135 = !DILocation(line: 323, column: 5, scope: !123)
!136 = !DILocation(line: 323, scope: !123)
!137 = !DILocation(line: 324, column: 5, scope: !123)
!138 = !DILocation(line: 324, scope: !123)
!139 = !DILocation(line: 325, column: 5, scope: !123)
!140 = !DILocation(line: 325, scope: !123)
!141 = !DILocation(line: 326, column: 5, scope: !123)
!142 = !DILocation(line: 326, scope: !123)
!143 = !DILocation(line: 327, column: 5, scope: !123)
!144 = !DILocation(line: 327, scope: !123)
!145 = !DILocation(line: 328, column: 5, scope: !123)
!146 = !DILocation(line: 342, column: 11, scope: !123)
!147 = !DILocation(line: 330, column: 13, scope: !123)
!148 = !DILocation(line: 330, scope: !123)
!149 = !DILocation(line: 338, column: 21, scope: !123)
!150 = !DILocation(line: 332, column: 17, scope: !123)
!151 = !DILocation(line: 334, column: 25, scope: !123)
!152 = !DILocation(line: 335, column: 32, scope: !123)
!153 = !DILocation(line: 336, column: 29, scope: !123)
!154 = !DILocation(line: 345, column: 9, scope: !123)
!155 = !DILocation(line: 347, column: 20, scope: !123)
!156 = !DILocation(line: 348, column: 24, scope: !123)
!157 = !DILocation(line: 351, column: 33, scope: !123)
!158 = !DILocation(line: 352, column: 31, scope: !123)
!159 = !DILocation(line: 354, column: 5, scope: !123)
!160 = distinct !DISubprogram(name: "task_group_cancel_child", linkageName: "task_group_cancel_child", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !161)
!161 = !{!162, !163, !164, !165, !166, !167, !168}
!162 = !DILocalVariable(name: "total", scope: !160, file: !1, line: 360, type: !32)
!163 = !DILocalVariable(name: "target_idx", scope: !160, file: !1, line: 364, type: !32)
!164 = !DILocalVariable(name: "new_children", scope: !160, file: !1, line: 365, type: !32)
!165 = !DILocalVariable(name: "i", scope: !160, file: !1, line: 366, type: !32)
!166 = !DILocalVariable(name: "len", scope: !160, file: !1, line: 367, type: !32)
!167 = !DILocalVariable(name: "updated", scope: !160, file: !1, line: 368, type: !32)
!168 = !DILocalVariable(name: "child", scope: !160, file: !1, line: 371, type: !32)
!169 = !DILocation(line: 360, column: 5, scope: !160)
!170 = !DILocation(line: 360, scope: !160)
!171 = !DILocation(line: 362, column: 9, scope: !160)
!172 = !DILocation(line: 364, column: 5, scope: !160)
!173 = !DILocation(line: 364, scope: !160)
!174 = !DILocation(line: 365, column: 5, scope: !160)
!175 = !DILocation(line: 365, scope: !160)
!176 = !DILocation(line: 366, column: 5, scope: !160)
!177 = !DILocation(line: 366, scope: !160)
!178 = !DILocation(line: 367, column: 5, scope: !160)
!179 = !DILocation(line: 367, scope: !160)
!180 = !DILocation(line: 368, column: 5, scope: !160)
!181 = !DILocation(line: 368, scope: !160)
!182 = !DILocation(line: 369, column: 5, scope: !160)
!183 = !DILocation(line: 383, column: 11, scope: !160)
!184 = !DILocation(line: 371, column: 13, scope: !160)
!185 = !DILocation(line: 371, scope: !160)
!186 = !DILocation(line: 379, column: 21, scope: !160)
!187 = !DILocation(line: 373, column: 17, scope: !160)
!188 = !DILocation(line: 375, column: 25, scope: !160)
!189 = !DILocation(line: 376, column: 32, scope: !160)
!190 = !DILocation(line: 377, column: 29, scope: !160)
!191 = !DILocation(line: 386, column: 9, scope: !160)
!192 = !DILocation(line: 388, column: 20, scope: !160)
!193 = !DILocation(line: 389, column: 27, scope: !160)
!194 = !DILocation(line: 390, column: 5, scope: !160)
!195 = distinct !DISubprogram(name: "task_group_request_cancel", linkageName: "task_group_request_cancel", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!196 = !DILocation(line: 401, column: 9, scope: !195)
!197 = !DILocation(line: 403, column: 28, scope: !195)
!198 = !DILocation(line: 412, column: 25, scope: !195)
!199 = !DILocation(line: 416, column: 5, scope: !195)
!200 = !DILocation(line: 406, column: 25, scope: !195)
!201 = !DILocation(line: 409, column: 25, scope: !195)
!202 = distinct !DISubprogram(name: "task_group_is_all_done", linkageName: "task_group_is_all_done", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !203)
!203 = !{!204, !205, !206}
!204 = !DILocalVariable(name: "i", scope: !202, file: !1, line: 421, type: !32)
!205 = !DILocalVariable(name: "len", scope: !202, file: !1, line: 422, type: !32)
!206 = !DILocalVariable(name: "child", scope: !202, file: !1, line: 424, type: !32)
!207 = !DILocation(line: 421, column: 5, scope: !202)
!208 = !DILocation(line: 421, scope: !202)
!209 = !DILocation(line: 422, column: 5, scope: !202)
!210 = !DILocation(line: 422, scope: !202)
!211 = !DILocation(line: 423, column: 5, scope: !202)
!212 = !DILocation(line: 424, column: 9, scope: !202)
!213 = !DILocation(line: 424, scope: !202)
!214 = !DILocation(line: 430, column: 5, scope: !202)
!215 = !DILocation(line: 426, column: 13, scope: !202)
!216 = !DILocation(line: 428, column: 11, scope: !202)
!217 = distinct !DISubprogram(name: "task_group_check_completion", linkageName: "task_group_check_completion", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!218 = !DILocation(line: 439, column: 9, scope: !217)
!219 = !DILocation(line: 442, column: 9, scope: !217)
!220 = !DILocation(line: 458, column: 13, scope: !217)
!221 = !DILocation(line: 449, column: 29, scope: !217)
!222 = !DILocation(line: 450, column: 17, scope: !217)
!223 = !DILocation(line: 453, column: 29, scope: !217)
!224 = !DILocation(line: 454, column: 17, scope: !217)
!225 = !DILocation(line: 457, column: 25, scope: !217)
!226 = !DILocation(line: 464, column: 21, scope: !217)
!227 = !DILocation(line: 465, column: 9, scope: !217)
!228 = !DILocation(line: 467, column: 17, scope: !217)
!229 = distinct !DISubprogram(name: "task_group_should_cancel_siblings", linkageName: "task_group_should_cancel_siblings", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!230 = !DILocation(line: 491, column: 13, scope: !229)
!231 = !DILocation(line: 482, column: 13, scope: !229)
!232 = !DILocation(line: 480, column: 17, scope: !229)
!233 = !DILocation(line: 488, column: 13, scope: !229)
!234 = !DILocation(line: 486, column: 17, scope: !229)
!235 = distinct !DISubprogram(name: "task_group_first_error", linkageName: "task_group_first_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!236 = !DILocation(line: 499, column: 5, scope: !235)
!237 = distinct !DISubprogram(name: "task_group_summary", linkageName: "task_group_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !238)
!238 = !{!239, !240, !241}
!239 = !DILocalVariable(name: "sname", scope: !237, file: !1, line: 508, type: !32)
!240 = !DILocalVariable(name: "mname", scope: !237, file: !1, line: 509, type: !32)
!241 = !DILocalVariable(name: "total", scope: !237, file: !1, line: 510, type: !32)
!242 = !DILocation(line: 508, column: 5, scope: !237)
!243 = !DILocation(line: 508, scope: !237)
!244 = !DILocation(line: 509, column: 5, scope: !237)
!245 = !DILocation(line: 509, scope: !237)
!246 = !DILocation(line: 510, column: 5, scope: !237)
!247 = !DILocation(line: 510, scope: !237)
!248 = !DILocation(line: 511, column: 5, scope: !237)
