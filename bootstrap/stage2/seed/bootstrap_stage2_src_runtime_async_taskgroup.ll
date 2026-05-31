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

define i64 @group_state_name(i64 %0) !dbg !2 {
entry:
  %state = alloca i64, align 8
  store i64 %0, ptr %state, align 8
  %state1 = load i64, ptr %state, align 8, !tbaa !5
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %state1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next13
  %match.val = load i64, ptr %match.res, align 8, !dbg !9
  ret i64 %match.val, !dbg !9

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !10

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !10
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !10

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !11

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !11
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !11

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !12

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !12
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !12

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !13

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !13
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !13

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !14

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !14
  br i1 %match.cmp15, label %match.arm14, label %match.end, !dbg !14

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !9
}

define i64 @group_state_is_terminal(i64 %0) !dbg !15 {
entry:
  %state = alloca i64, align 8, !dbg !9
  store i64 %0, ptr %state, align 8, !dbg !9
  %state1 = load i64, ptr %state, align 8, !dbg !9, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !9
  store i64 0, ptr %match.res, align 8, !dbg !9
  %tag = and i64 %state1, 255, !dbg !9
  %match.cmp = icmp eq i64 %tag, 4, !dbg !9
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !9

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !16
  ret i64 %match.val, !dbg !16

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !17

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 5, !dbg !17
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !17

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !18

match.next4:                                      ; preds = %match.next
  br label %match.arm5, !dbg !18

match.arm5:                                       ; preds = %match.next4
  ret i64 0, !dbg !16
}

define i64 @TaskGroupMode.WaitAll() {
entry:
  ret i64 0, !dbg !16
}

define i64 @TaskGroupMode.Race() {
entry:
  ret i64 1, !dbg !16
}

define i64 @TaskGroupMode.FirstError() {
entry:
  ret i64 2, !dbg !16
}

define i64 @group_mode_name(i64 %0) !dbg !19 {
entry:
  %mode = alloca i64, align 8, !dbg !16
  store i64 %0, ptr %mode, align 8, !dbg !16
  %mode1 = load i64, ptr %mode, align 8, !dbg !16, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !16
  store i64 0, ptr %match.res, align 8, !dbg !16
  %tag = and i64 %mode1, 255, !dbg !16
  %match.cmp = icmp eq i64 %tag, 0, !dbg !16
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !16

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !20
  ret i64 %match.val, !dbg !20

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !21

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !21
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !21

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !22

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !22
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !22

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !20
}

define i64 @ChildState.Pending() {
entry:
  ret i64 0, !dbg !20
}

define i64 @ChildState.Completed() {
entry:
  ret i64 1, !dbg !20
}

define i64 @ChildState.Failed() {
entry:
  ret i64 2, !dbg !20
}

define i64 @ChildState.Cancelled() {
entry:
  ret i64 3, !dbg !20
}

define i64 @child_state_name(i64 %0) !dbg !23 {
entry:
  %state = alloca i64, align 8, !dbg !20
  store i64 %0, ptr %state, align 8, !dbg !20
  %state1 = load i64, ptr %state, align 8, !dbg !20, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !20
  store i64 0, ptr %match.res, align 8, !dbg !20
  %tag = and i64 %state1, 255, !dbg !20
  %match.cmp = icmp eq i64 %tag, 0, !dbg !20
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !20

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !24
  ret i64 %match.val, !dbg !24

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !25

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !25
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !25

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !26

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !26
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !26

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !27

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !27
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !27

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !24
}

define i64 @child_state_is_terminal(i64 %0) !dbg !28 {
entry:
  %state = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %state, align 8, !dbg !24
  %state1 = load i64, ptr %state, align 8, !dbg !24, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !24
  store i64 0, ptr %match.res, align 8, !dbg !24
  %tag = and i64 %state1, 255, !dbg !24
  %match.cmp = icmp eq i64 %tag, 0, !dbg !24
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !24

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !29
  ret i64 %match.val, !dbg !29

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !30

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !30

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !29
}

define i64 @ChildTask.__field_get_task_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !29
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !29
  %task_id = load i64, ptr %f.ptr, align 8, !dbg !29
  ret i64 %task_id, !dbg !29
}

define i64 @ChildTask.__field_set_task_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !29
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !29
  store i64 %1, ptr %f.ptr, align 8, !dbg !29
  ret i64 0, !dbg !29
}

define i64 @ChildTask.__field_get_index(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !29
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !29
  %index = load i64, ptr %f.ptr, align 8, !dbg !29
  ret i64 %index, !dbg !29
}

define i64 @ChildTask.__field_set_index(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !29
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !29
  store i64 %1, ptr %f.ptr, align 8, !dbg !29
  ret i64 0, !dbg !29
}

define i64 @ChildTask.__field_get_state(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !29
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !29
  %state = load i64, ptr %f.ptr, align 8, !dbg !29
  ret i64 %state, !dbg !29
}

define i64 @ChildTask.__field_set_state(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !29
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !29
  store i64 %1, ptr %f.ptr, align 8, !dbg !29
  ret i64 0, !dbg !29
}

define i64 @ChildTask.__field_get_result_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !29
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !29
  %result_value = load i64, ptr %f.ptr, align 8, !dbg !29
  ret i64 %result_value, !dbg !29
}

define i64 @ChildTask.__field_set_result_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !29
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !29
  store i64 %1, ptr %f.ptr, align 8, !dbg !29
  ret i64 0, !dbg !29
}

define i64 @ChildTask.__field_get_has_error(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !29
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !29
  %has_error = load i64, ptr %f.ptr, align 8, !dbg !29
  ret i64 %has_error, !dbg !29
}

define i64 @ChildTask.__field_set_has_error(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !29
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !29
  store i64 %1, ptr %f.ptr, align 8, !dbg !29
  ret i64 0, !dbg !29
}

define i64 @new_child_task(i64 %0, i64 %1) !dbg !31 {
entry:
  %task_id = alloca i64, align 8, !dbg !29
  store i64 %0, ptr %task_id, align 8, !dbg !29
  %index = alloca i64, align 8, !dbg !29
  store i64 %1, ptr %index, align 8, !dbg !29
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !32
  %task_id1 = load i64, ptr %task_id, align 8, !dbg !32, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !32
  store i64 %task_id1, ptr %field, align 8, !dbg !32
  %index2 = load i64, ptr %index, align 8, !dbg !32, !tbaa !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !32
  store i64 %index2, ptr %field3, align 8, !dbg !32
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !32
  store i64 0, ptr %field4, align 8, !dbg !32
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !32
  store i64 0, ptr %field5, align 8, !dbg !32
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !32
  store i64 0, ptr %field6, align 8, !dbg !32
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !32
  ret i64 %struct.i64, !dbg !32
}

declare noalias ptr @malloc(i32)

define i64 @child_task_summary(i64 %0) !dbg !33 {
entry:
  %child = alloca i64, align 8, !dbg !32
  store i64 %0, ptr %child, align 8, !dbg !32
  %child1 = load i64, ptr %child, align 8, !dbg !37, !tbaa !5
  %s.ptr = inttoptr i64 %child1 to ptr, !dbg !37
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !37
  %state = load i64, ptr %field, align 8, !dbg !37
  %call = call i64 @child_state_name(i64 %state), !dbg !37
  %sname = alloca i64, align 8, !dbg !37
  store i64 %call, ptr %sname, align 8, !dbg !37
    #dbg_declare(ptr %sname, !35, !DIExpression(), !38)
  %child2 = load i64, ptr %child, align 8, !dbg !39, !tbaa !5
  %s.ptr3 = inttoptr i64 %child2 to ptr, !dbg !39
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !39
  %task_id = load i64, ptr %field4, align 8, !dbg !39
  %istr = call i64 @__vela_i64_to_string(i64 %task_id), !dbg !39
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), i64 %istr), !dbg !39
  %concat5 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !39
  %child6 = load i64, ptr %child, align 8, !dbg !39, !tbaa !5
  %s.ptr7 = inttoptr i64 %child6 to ptr, !dbg !39
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !39
  %index = load i64, ptr %field8, align 8, !dbg !39
  %istr9 = call i64 @__vela_i64_to_string(i64 %index), !dbg !39
  %concat10 = call i64 @__vela_string_concat(i64 %concat5, i64 %istr9), !dbg !39
  %concat11 = call i64 @__vela_string_concat(i64 %concat10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !39
  %concat12 = call i64 @__vela_string_concat(i64 %concat11, i64 %call), !dbg !39
  %concat13 = call i64 @__vela_string_concat(i64 %concat12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !39
  ret i64 %concat13, !dbg !39
}

declare i64 @__vela_i64_to_string(i64)

declare i64 @__vela_string_concat(i64, i64)

define i64 @TaskGroup.__field_get_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !39
  %id = load i64, ptr %f.ptr, align 8, !dbg !39
  ret i64 %id, !dbg !39
}

define i64 @TaskGroup.__field_set_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !39
  store i64 %1, ptr %f.ptr, align 8, !dbg !39
  ret i64 0, !dbg !39
}

define i64 @TaskGroup.__field_get_state(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !39
  %state = load i64, ptr %f.ptr, align 8, !dbg !39
  ret i64 %state, !dbg !39
}

define i64 @TaskGroup.__field_set_state(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !39
  store i64 %1, ptr %f.ptr, align 8, !dbg !39
  ret i64 0, !dbg !39
}

define i64 @TaskGroup.__field_get_mode(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !39
  %mode = load i64, ptr %f.ptr, align 8, !dbg !39
  ret i64 %mode, !dbg !39
}

define i64 @TaskGroup.__field_set_mode(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !39
  store i64 %1, ptr %f.ptr, align 8, !dbg !39
  ret i64 0, !dbg !39
}

define i64 @TaskGroup.__field_get_children(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !39
  %children = load i64, ptr %f.ptr, align 8, !dbg !39
  ret i64 %children, !dbg !39
}

define i64 @TaskGroup.__field_set_children(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !39
  store i64 %1, ptr %f.ptr, align 8, !dbg !39
  ret i64 0, !dbg !39
}

define i64 @TaskGroup.__field_get_completed_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !39
  %completed_count = load i64, ptr %f.ptr, align 8, !dbg !39
  ret i64 %completed_count, !dbg !39
}

define i64 @TaskGroup.__field_set_completed_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !39
  store i64 %1, ptr %f.ptr, align 8, !dbg !39
  ret i64 0, !dbg !39
}

define i64 @TaskGroup.__field_get_failed_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !39
  %failed_count = load i64, ptr %f.ptr, align 8, !dbg !39
  ret i64 %failed_count, !dbg !39
}

define i64 @TaskGroup.__field_set_failed_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !39
  store i64 %1, ptr %f.ptr, align 8, !dbg !39
  ret i64 0, !dbg !39
}

define i64 @TaskGroup.__field_get_cancelled_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !39
  %cancelled_count = load i64, ptr %f.ptr, align 8, !dbg !39
  ret i64 %cancelled_count, !dbg !39
}

define i64 @TaskGroup.__field_set_cancelled_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !39
  store i64 %1, ptr %f.ptr, align 8, !dbg !39
  ret i64 0, !dbg !39
}

define i64 @TaskGroup.__field_get_cancel_requested(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !39
  %cancel_requested = load i64, ptr %f.ptr, align 8, !dbg !39
  ret i64 %cancel_requested, !dbg !39
}

define i64 @TaskGroup.__field_set_cancel_requested(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !39
  store i64 %1, ptr %f.ptr, align 8, !dbg !39
  ret i64 0, !dbg !39
}

define i64 @TaskGroup.__field_get_first_error_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !39
  %first_error_value = load i64, ptr %f.ptr, align 8, !dbg !39
  ret i64 %first_error_value, !dbg !39
}

define i64 @TaskGroup.__field_set_first_error_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !39
  store i64 %1, ptr %f.ptr, align 8, !dbg !39
  ret i64 0, !dbg !39
}

define i64 @TaskGroup.__field_get_has_first_error(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !39
  %has_first_error = load i64, ptr %f.ptr, align 8, !dbg !39
  ret i64 %has_first_error, !dbg !39
}

define i64 @TaskGroup.__field_set_has_first_error(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !39
  store i64 %1, ptr %f.ptr, align 8, !dbg !39
  ret i64 0, !dbg !39
}

define i64 @new_task_group(i64 %0) !dbg !40 {
entry:
  %id = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %id, align 8, !dbg !39
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !41
  %id1 = load i64, ptr %id, align 8, !dbg !41, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !41
  store i64 %id1, ptr %field, align 8, !dbg !41
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !41
  store i64 0, ptr %field2, align 8, !dbg !41
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !41
  store i64 0, ptr %field3, align 8, !dbg !41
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
  ret i64 %struct.i64, !dbg !41
}

declare i64 @List.new()

define i64 @new_task_group_race(i64 %0) !dbg !42 {
entry:
  %id = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %id, align 8, !dbg !41
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !43
  %id1 = load i64, ptr %id, align 8, !dbg !43, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !43
  store i64 %id1, ptr %field, align 8, !dbg !43
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !43
  store i64 0, ptr %field2, align 8, !dbg !43
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !43
  store i64 1, ptr %field3, align 8, !dbg !43
  %call = call i64 @List.new(), !dbg !43
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !43
  store i64 %call, ptr %field4, align 8, !dbg !43
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !43
  store i64 0, ptr %field5, align 8, !dbg !43
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !43
  store i64 0, ptr %field6, align 8, !dbg !43
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !43
  store i64 0, ptr %field7, align 8, !dbg !43
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !43
  store i64 0, ptr %field8, align 8, !dbg !43
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !43
  store i64 0, ptr %field9, align 8, !dbg !43
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !43
  store i64 0, ptr %field10, align 8, !dbg !43
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !43
  ret i64 %struct.i64, !dbg !43
}

define i64 @new_task_group_first_error(i64 %0) !dbg !44 {
entry:
  %id = alloca i64, align 8, !dbg !43
  store i64 %0, ptr %id, align 8, !dbg !43
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !45
  %id1 = load i64, ptr %id, align 8, !dbg !45, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !45
  store i64 %id1, ptr %field, align 8, !dbg !45
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !45
  store i64 0, ptr %field2, align 8, !dbg !45
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !45
  store i64 2, ptr %field3, align 8, !dbg !45
  %call = call i64 @List.new(), !dbg !45
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !45
  store i64 %call, ptr %field4, align 8, !dbg !45
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !45
  store i64 0, ptr %field5, align 8, !dbg !45
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !45
  store i64 0, ptr %field6, align 8, !dbg !45
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !45
  store i64 0, ptr %field7, align 8, !dbg !45
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !45
  store i64 0, ptr %field8, align 8, !dbg !45
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !45
  store i64 0, ptr %field9, align 8, !dbg !45
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !45
  store i64 0, ptr %field10, align 8, !dbg !45
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !45
  ret i64 %struct.i64, !dbg !45
}

define i64 @task_group_child_count(i64 %0) !dbg !46 {
entry:
  %group = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %group, align 8, !dbg !45
  %count = alloca i64, align 8, !dbg !51
  store i64 0, ptr %count, align 8, !dbg !51, !tbaa !5
    #dbg_declare(ptr %count, !48, !DIExpression(), !52)
  %i = alloca i64, align 8, !dbg !53
  store i64 0, ptr %i, align 8, !dbg !53, !tbaa !5
    #dbg_declare(ptr %i, !49, !DIExpression(), !54)
  %group1 = load i64, ptr %group, align 8, !dbg !55, !tbaa !5
  %s.ptr = inttoptr i64 %group1 to ptr, !dbg !55
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !55
  %children = load i64, ptr %field, align 8, !dbg !55
  %call = call i64 @List.len(i64 %children), !dbg !55
  %len = alloca i64, align 8, !dbg !55
  store i64 %call, ptr %len, align 8, !dbg !55
    #dbg_declare(ptr %len, !50, !DIExpression(), !56)
  br label %while.cond, !dbg !57

while.cond:                                       ; preds = %while.body, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !57, !tbaa !5
  %lt = icmp slt i64 %i2, %call, !dbg !57
  %lt.i64 = zext i1 %lt to i64, !dbg !57
  %cond = trunc i64 %lt.i64 to i1, !dbg !57
  br i1 %cond, label %while.body, label %while.end, !dbg !57

while.body:                                       ; preds = %while.cond
  %count3 = load i64, ptr %count, align 8, !dbg !58, !tbaa !5
  %add = add i64 %count3, 1, !dbg !58
  store i64 %add, ptr %count, align 8, !dbg !58, !tbaa !5
  %i4 = load i64, ptr %i, align 8, !dbg !59, !tbaa !5
  %add5 = add i64 %i4, 1, !dbg !59
  store i64 %add5, ptr %i, align 8, !dbg !59, !tbaa !5
  br label %while.cond, !dbg !59

while.end:                                        ; preds = %while.cond
  %count6 = load i64, ptr %count, align 8, !dbg !60, !tbaa !5
  ret i64 %count6, !dbg !60
}

declare i64 @List.len(i64)

define i64 @task_group_pending_count(i64 %0) !dbg !61 {
entry:
  %group = alloca i64, align 8, !dbg !60
  store i64 %0, ptr %group, align 8, !dbg !60
  %count = alloca i64, align 8, !dbg !67
  store i64 0, ptr %count, align 8, !dbg !67, !tbaa !5
    #dbg_declare(ptr %count, !63, !DIExpression(), !68)
  %i = alloca i64, align 8, !dbg !69
  store i64 0, ptr %i, align 8, !dbg !69, !tbaa !5
    #dbg_declare(ptr %i, !64, !DIExpression(), !70)
  %group1 = load i64, ptr %group, align 8, !dbg !71, !tbaa !5
  %s.ptr = inttoptr i64 %group1 to ptr, !dbg !71
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !71
  %children = load i64, ptr %field, align 8, !dbg !71
  %call = call i64 @List.len(i64 %children), !dbg !71
  %len = alloca i64, align 8, !dbg !71
  store i64 %call, ptr %len, align 8, !dbg !71
    #dbg_declare(ptr %len, !65, !DIExpression(), !72)
  br label %while.cond, !dbg !73

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !73, !tbaa !5
  %lt = icmp slt i64 %i2, %call, !dbg !73
  %lt.i64 = zext i1 %lt to i64, !dbg !73
  %cond = trunc i64 %lt.i64 to i1, !dbg !73
  br i1 %cond, label %while.body, label %while.end, !dbg !73

while.body:                                       ; preds = %while.cond
  %group3 = load i64, ptr %group, align 8, !dbg !74, !tbaa !5
  %s.ptr4 = inttoptr i64 %group3 to ptr, !dbg !74
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !74
  %children6 = load i64, ptr %field5, align 8, !dbg !74
  %i7 = load i64, ptr %i, align 8, !dbg !74, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %children6, i64 %i7), !dbg !74
  %child = alloca i64, align 8, !dbg !74
  store i64 %tget, ptr %child, align 8, !dbg !74
    #dbg_declare(ptr %child, !66, !DIExpression(), !75)
  %s.ptr8 = inttoptr i64 %tget to ptr, !dbg !74
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !74
  %state = load i64, ptr %field9, align 8, !dbg !74
  %call10 = call i64 @child_state_is_terminal(i64 %state), !dbg !74
  %not.cmp = icmp eq i64 %call10, 0, !dbg !74
  %not = zext i1 %not.cmp to i64, !dbg !74
  %cond11 = trunc i64 %not to i1, !dbg !74
  br i1 %cond11, label %then, label %else, !dbg !74

while.end:                                        ; preds = %while.cond
  %count15 = load i64, ptr %count, align 8, !dbg !76, !tbaa !5
  ret i64 %count15, !dbg !76

then:                                             ; preds = %while.body
  %count12 = load i64, ptr %count, align 8, !dbg !77, !tbaa !5
  %add = add i64 %count12, 1, !dbg !77
  store i64 %add, ptr %count, align 8, !dbg !77, !tbaa !5
  br label %merge, !dbg !77

else:                                             ; preds = %while.body
  br label %merge, !dbg !77

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !77
  %i13 = load i64, ptr %i, align 8, !dbg !78, !tbaa !5
  %add14 = add i64 %i13, 1, !dbg !78
  store i64 %add14, ptr %i, align 8, !dbg !78, !tbaa !5
  br label %while.cond, !dbg !78
}

declare i64 @__typed_list_get_8(i64, i64)

define i64 @task_group_spawn(i64 %0, i64 %1) !dbg !79 {
entry:
  %group = alloca i64, align 8, !dbg !76
  store i64 %0, ptr %group, align 8, !dbg !76
  %task_id = alloca i64, align 8, !dbg !76
  store i64 %1, ptr %task_id, align 8, !dbg !76
  %group1 = load i64, ptr %group, align 8, !dbg !76, !tbaa !5
  %s.ptr = inttoptr i64 %group1 to ptr, !dbg !76
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !76
  %state = load i64, ptr %field, align 8, !dbg !76
  %call = call i64 @group_state_is_terminal(i64 %state), !dbg !76
  %cond = trunc i64 %call to i1, !dbg !76
  br i1 %cond, label %then, label %else, !dbg !76

then:                                             ; preds = %entry
  ret i64 -1, !dbg !83

else:                                             ; preds = %entry
  br label %merge, !dbg !83

merge:                                            ; preds = %else
  %group2 = load i64, ptr %group, align 8, !dbg !83, !tbaa !5
  %s.ptr3 = inttoptr i64 %group2 to ptr, !dbg !83
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !83
  %state5 = load i64, ptr %field4, align 8, !dbg !83
  %match.res = alloca i64, align 8, !dbg !83
  store i64 0, ptr %match.res, align 8, !dbg !83
  %tag = and i64 %state5, 255, !dbg !83
  %match.cmp = icmp eq i64 %tag, 3, !dbg !83
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !83

match.end:                                        ; preds = %match.arm9
  %match.val = load i64, ptr %match.res, align 8, !dbg !84
  %group10 = load i64, ptr %group, align 8, !dbg !85, !tbaa !5
  %call11 = call i64 @task_group_child_count(i64 %group10), !dbg !85
  %index = alloca i64, align 8, !dbg !85
  store i64 %call11, ptr %index, align 8, !dbg !85
    #dbg_declare(ptr %index, !81, !DIExpression(), !86)
  %task_id12 = load i64, ptr %task_id, align 8, !dbg !87, !tbaa !5
  %call13 = call i64 @new_child_task(i64 %task_id12, i64 %call11), !dbg !87
  %child = alloca i64, align 8, !dbg !87
  store i64 %call13, ptr %child, align 8, !dbg !87
    #dbg_declare(ptr %child, !82, !DIExpression(), !88)
  %group14 = load i64, ptr %group, align 8, !dbg !87, !tbaa !5
  %s.ptr15 = inttoptr i64 %group14 to ptr, !dbg !87
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 3, !dbg !87
  %children = load i64, ptr %field16, align 8, !dbg !87
  %call17 = call i64 @List.push(i64 %children, i64 %call13), !dbg !87
  %group18 = load i64, ptr %group, align 8, !dbg !87, !tbaa !5
  %s.ptr19 = inttoptr i64 %group18 to ptr, !dbg !87
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 1, !dbg !87
  %state21 = load i64, ptr %field20, align 8, !dbg !87
  %match.res22 = alloca i64, align 8, !dbg !87
  store i64 0, ptr %match.res22, align 8, !dbg !87
  %tag23 = and i64 %state21, 255, !dbg !87
  %match.cmp26 = icmp eq i64 %tag23, 0, !dbg !87
  br i1 %match.cmp26, label %match.arm25, label %match.next27, !dbg !87

match.arm:                                        ; preds = %merge
  ret i64 -1, !dbg !89

match.next:                                       ; preds = %merge
  %match.cmp7 = icmp eq i64 %tag, 2, !dbg !89
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !89

match.arm6:                                       ; preds = %match.next
  ret i64 -1, !dbg !84

match.next8:                                      ; preds = %match.next
  br label %match.arm9, !dbg !84

match.arm9:                                       ; preds = %match.next8
  br label %match.end, !dbg !84

match.end24:                                      ; preds = %match.arm31, %match.arm25
  %match.val32 = load i64, ptr %match.res22, align 8, !dbg !90
  ret i64 %call11, !dbg !91

match.arm25:                                      ; preds = %match.end
  %group28 = load i64, ptr %group, align 8, !dbg !90, !tbaa !5
  %s.ptr29 = inttoptr i64 %group28 to ptr, !dbg !90
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 1, !dbg !90
  store i64 1, ptr %field30, align 8, !dbg !90
  store i64 1, ptr %match.res22, align 8, !dbg !90
  br label %match.end24, !dbg !90

match.next27:                                     ; preds = %match.end
  br label %match.arm31, !dbg !90

match.arm31:                                      ; preds = %match.next27
  br label %match.end24, !dbg !90
}

declare i64 @List.push(i64, i64)

define i64 @task_group_complete_child(i64 %0, i64 %1, i64 %2) !dbg !92 {
entry:
  %group = alloca i64, align 8, !dbg !91
  store i64 %0, ptr %group, align 8, !dbg !91
  %child_index = alloca i64, align 8, !dbg !91
  store i64 %1, ptr %child_index, align 8, !dbg !91
  %result_value = alloca i64, align 8, !dbg !91
  store i64 %2, ptr %result_value, align 8, !dbg !91
  %group1 = load i64, ptr %group, align 8, !dbg !101, !tbaa !5
  %call = call i64 @task_group_child_count(i64 %group1), !dbg !101
  %total = alloca i64, align 8, !dbg !101
  store i64 %call, ptr %total, align 8, !dbg !101
    #dbg_declare(ptr %total, !94, !DIExpression(), !102)
  %child_index2 = load i64, ptr %child_index, align 8, !dbg !101, !tbaa !5
  %ge = icmp sge i64 %child_index2, %call, !dbg !101
  %ge.i64 = zext i1 %ge to i64, !dbg !101
  %cond = trunc i64 %ge.i64 to i1, !dbg !101
  br i1 %cond, label %then, label %else, !dbg !101

then:                                             ; preds = %entry
  ret i64 0, !dbg !103

else:                                             ; preds = %entry
  br label %merge, !dbg !103

merge:                                            ; preds = %else
  %child_index3 = load i64, ptr %child_index, align 8, !dbg !104, !tbaa !5
  %target_idx = alloca i64, align 8, !dbg !104
  store i64 %child_index3, ptr %target_idx, align 8, !dbg !104
    #dbg_declare(ptr %target_idx, !95, !DIExpression(), !105)
  %new_children = alloca i64, align 8, !dbg !106
  %call4 = call i64 @List.new(), !dbg !106
  store i64 %call4, ptr %new_children, align 8, !dbg !106, !tbaa !5
    #dbg_declare(ptr %new_children, !96, !DIExpression(), !107)
  %i = alloca i64, align 8, !dbg !108
  store i64 0, ptr %i, align 8, !dbg !108, !tbaa !5
    #dbg_declare(ptr %i, !97, !DIExpression(), !109)
  %group5 = load i64, ptr %group, align 8, !dbg !110, !tbaa !5
  %s.ptr = inttoptr i64 %group5 to ptr, !dbg !110
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !110
  %children = load i64, ptr %field, align 8, !dbg !110
  %call6 = call i64 @List.len(i64 %children), !dbg !110
  %len = alloca i64, align 8, !dbg !110
  store i64 %call6, ptr %len, align 8, !dbg !110
    #dbg_declare(ptr %len, !98, !DIExpression(), !111)
  %updated = alloca i64, align 8, !dbg !112
  store i64 0, ptr %updated, align 8, !dbg !112, !tbaa !5
    #dbg_declare(ptr %updated, !99, !DIExpression(), !113)
  br label %while.cond, !dbg !114

while.cond:                                       ; preds = %merge13, %merge
  %i7 = load i64, ptr %i, align 8, !dbg !114, !tbaa !5
  %lt = icmp slt i64 %i7, %call6, !dbg !114
  %lt.i64 = zext i1 %lt to i64, !dbg !114
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !114
  br i1 %cond8, label %while.body, label %while.end, !dbg !114

while.body:                                       ; preds = %while.cond
  %i9 = load i64, ptr %i, align 8, !dbg !114, !tbaa !5
  %eq = icmp eq i64 %i9, %child_index3, !dbg !114
  %eq.i64 = zext i1 %eq to i64, !dbg !114
  %cond10 = trunc i64 %eq.i64 to i1, !dbg !114
  br i1 %cond10, label %then11, label %else12, !dbg !114

while.end:                                        ; preds = %while.cond
  %updated49 = load i64, ptr %updated, align 8, !dbg !115, !tbaa !5
  %not.cmp = icmp eq i64 %updated49, 0, !dbg !115
  %not = zext i1 %not.cmp to i64, !dbg !115
  %cond50 = trunc i64 %not to i1, !dbg !115
  br i1 %cond50, label %then51, label %else52, !dbg !115

then11:                                           ; preds = %while.body
  %child = alloca i64, align 8, !dbg !116
  %group14 = load i64, ptr %group, align 8, !dbg !116, !tbaa !5
  %s.ptr15 = inttoptr i64 %group14 to ptr, !dbg !116
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 3, !dbg !116
  %children17 = load i64, ptr %field16, align 8, !dbg !116
  %i18 = load i64, ptr %i, align 8, !dbg !116, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %children17, i64 %i18), !dbg !116
  store i64 %tget, ptr %child, align 8, !dbg !116, !tbaa !5
    #dbg_declare(ptr %child, !100, !DIExpression(), !117)
  %child19 = load i64, ptr %child, align 8, !dbg !116, !tbaa !5
  %s.ptr20 = inttoptr i64 %child19 to ptr, !dbg !116
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 2, !dbg !116
  %state = load i64, ptr %field21, align 8, !dbg !116
  %call22 = call i64 @child_state_is_terminal(i64 %state), !dbg !116
  %cond23 = trunc i64 %call22 to i1, !dbg !116
  br i1 %cond23, label %then24, label %else25, !dbg !116

else12:                                           ; preds = %while.body
  %new_children40 = load i64, ptr %new_children, align 8, !dbg !118, !tbaa !5
  %group41 = load i64, ptr %group, align 8, !dbg !118, !tbaa !5
  %s.ptr42 = inttoptr i64 %group41 to ptr, !dbg !118
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 3, !dbg !118
  %children44 = load i64, ptr %field43, align 8, !dbg !118
  %i45 = load i64, ptr %i, align 8, !dbg !118, !tbaa !5
  %tget46 = call i64 @__typed_list_get_8(i64 %children44, i64 %i45), !dbg !118
  %call47 = call i64 @List.push(i64 %new_children40, i64 %tget46), !dbg !118
  br label %merge13, !dbg !118

merge13:                                          ; preds = %else12, %merge26
  %ifval = phi i64 [ 1, %merge26 ], [ %call47, %else12 ], !dbg !118
  %i48 = load i64, ptr %i, align 8, !dbg !115, !tbaa !5
  %add = add i64 %i48, 1, !dbg !115
  store i64 %add, ptr %i, align 8, !dbg !115, !tbaa !5
  br label %while.cond, !dbg !115

then24:                                           ; preds = %then11
  ret i64 0, !dbg !119

else25:                                           ; preds = %then11
  br label %merge26, !dbg !119

merge26:                                          ; preds = %else25
  %child27 = load i64, ptr %child, align 8, !dbg !120, !tbaa !5
  %s.ptr28 = inttoptr i64 %child27 to ptr, !dbg !120
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 2, !dbg !120
  store i64 1, ptr %field29, align 8, !dbg !120
  %result_value30 = load i64, ptr %result_value, align 8, !dbg !121, !tbaa !5
  %child31 = load i64, ptr %child, align 8, !dbg !121, !tbaa !5
  %s.ptr32 = inttoptr i64 %child31 to ptr, !dbg !121
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 3, !dbg !121
  store i64 %result_value30, ptr %field33, align 8, !dbg !121
  %child34 = load i64, ptr %child, align 8, !dbg !122, !tbaa !5
  %s.ptr35 = inttoptr i64 %child34 to ptr, !dbg !122
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 4, !dbg !122
  store i64 0, ptr %field36, align 8, !dbg !122
  %new_children37 = load i64, ptr %new_children, align 8, !dbg !122, !tbaa !5
  %child38 = load i64, ptr %child, align 8, !dbg !122, !tbaa !5
  %call39 = call i64 @List.push(i64 %new_children37, i64 %child38), !dbg !122
  store i64 1, ptr %updated, align 8, !dbg !118, !tbaa !5
  br label %merge13, !dbg !118

then51:                                           ; preds = %while.end
  ret i64 0, !dbg !123

else52:                                           ; preds = %while.end
  br label %merge53, !dbg !123

merge53:                                          ; preds = %else52
  %new_children54 = load i64, ptr %new_children, align 8, !dbg !124, !tbaa !5
  %group55 = load i64, ptr %group, align 8, !dbg !124, !tbaa !5
  %s.ptr56 = inttoptr i64 %group55 to ptr, !dbg !124
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 3, !dbg !124
  store i64 %new_children54, ptr %field57, align 8, !dbg !124
  %group58 = load i64, ptr %group, align 8, !dbg !125, !tbaa !5
  %s.ptr59 = inttoptr i64 %group58 to ptr, !dbg !125
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 4, !dbg !125
  %completed_count = load i64, ptr %field60, align 8, !dbg !125
  %add61 = add i64 %completed_count, 1, !dbg !125
  %group62 = load i64, ptr %group, align 8, !dbg !125, !tbaa !5
  %s.ptr63 = inttoptr i64 %group62 to ptr, !dbg !125
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 4, !dbg !125
  store i64 %add61, ptr %field64, align 8, !dbg !125
  ret i64 1, !dbg !126
}

define i64 @task_group_fail_child(i64 %0, i64 %1, i64 %2) !dbg !127 {
entry:
  %group = alloca i64, align 8, !dbg !126
  store i64 %0, ptr %group, align 8, !dbg !126
  %child_index = alloca i64, align 8, !dbg !126
  store i64 %1, ptr %child_index, align 8, !dbg !126
  %error_value = alloca i64, align 8, !dbg !126
  store i64 %2, ptr %error_value, align 8, !dbg !126
  %group1 = load i64, ptr %group, align 8, !dbg !136, !tbaa !5
  %call = call i64 @task_group_child_count(i64 %group1), !dbg !136
  %total = alloca i64, align 8, !dbg !136
  store i64 %call, ptr %total, align 8, !dbg !136
    #dbg_declare(ptr %total, !129, !DIExpression(), !137)
  %child_index2 = load i64, ptr %child_index, align 8, !dbg !136, !tbaa !5
  %ge = icmp sge i64 %child_index2, %call, !dbg !136
  %ge.i64 = zext i1 %ge to i64, !dbg !136
  %cond = trunc i64 %ge.i64 to i1, !dbg !136
  br i1 %cond, label %then, label %else, !dbg !136

then:                                             ; preds = %entry
  ret i64 0, !dbg !138

else:                                             ; preds = %entry
  br label %merge, !dbg !138

merge:                                            ; preds = %else
  %child_index3 = load i64, ptr %child_index, align 8, !dbg !139, !tbaa !5
  %target_idx = alloca i64, align 8, !dbg !139
  store i64 %child_index3, ptr %target_idx, align 8, !dbg !139
    #dbg_declare(ptr %target_idx, !130, !DIExpression(), !140)
  %new_children = alloca i64, align 8, !dbg !141
  %call4 = call i64 @List.new(), !dbg !141
  store i64 %call4, ptr %new_children, align 8, !dbg !141, !tbaa !5
    #dbg_declare(ptr %new_children, !131, !DIExpression(), !142)
  %i = alloca i64, align 8, !dbg !143
  store i64 0, ptr %i, align 8, !dbg !143, !tbaa !5
    #dbg_declare(ptr %i, !132, !DIExpression(), !144)
  %group5 = load i64, ptr %group, align 8, !dbg !145, !tbaa !5
  %s.ptr = inttoptr i64 %group5 to ptr, !dbg !145
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !145
  %children = load i64, ptr %field, align 8, !dbg !145
  %call6 = call i64 @List.len(i64 %children), !dbg !145
  %len = alloca i64, align 8, !dbg !145
  store i64 %call6, ptr %len, align 8, !dbg !145
    #dbg_declare(ptr %len, !133, !DIExpression(), !146)
  %updated = alloca i64, align 8, !dbg !147
  store i64 0, ptr %updated, align 8, !dbg !147, !tbaa !5
    #dbg_declare(ptr %updated, !134, !DIExpression(), !148)
  br label %while.cond, !dbg !149

while.cond:                                       ; preds = %merge13, %merge
  %i7 = load i64, ptr %i, align 8, !dbg !149, !tbaa !5
  %lt = icmp slt i64 %i7, %call6, !dbg !149
  %lt.i64 = zext i1 %lt to i64, !dbg !149
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !149
  br i1 %cond8, label %while.body, label %while.end, !dbg !149

while.body:                                       ; preds = %while.cond
  %i9 = load i64, ptr %i, align 8, !dbg !149, !tbaa !5
  %eq = icmp eq i64 %i9, %child_index3, !dbg !149
  %eq.i64 = zext i1 %eq to i64, !dbg !149
  %cond10 = trunc i64 %eq.i64 to i1, !dbg !149
  br i1 %cond10, label %then11, label %else12, !dbg !149

while.end:                                        ; preds = %while.cond
  %updated49 = load i64, ptr %updated, align 8, !dbg !150, !tbaa !5
  %not.cmp = icmp eq i64 %updated49, 0, !dbg !150
  %not = zext i1 %not.cmp to i64, !dbg !150
  %cond50 = trunc i64 %not to i1, !dbg !150
  br i1 %cond50, label %then51, label %else52, !dbg !150

then11:                                           ; preds = %while.body
  %child = alloca i64, align 8, !dbg !151
  %group14 = load i64, ptr %group, align 8, !dbg !151, !tbaa !5
  %s.ptr15 = inttoptr i64 %group14 to ptr, !dbg !151
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 3, !dbg !151
  %children17 = load i64, ptr %field16, align 8, !dbg !151
  %i18 = load i64, ptr %i, align 8, !dbg !151, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %children17, i64 %i18), !dbg !151
  store i64 %tget, ptr %child, align 8, !dbg !151, !tbaa !5
    #dbg_declare(ptr %child, !135, !DIExpression(), !152)
  %child19 = load i64, ptr %child, align 8, !dbg !151, !tbaa !5
  %s.ptr20 = inttoptr i64 %child19 to ptr, !dbg !151
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 2, !dbg !151
  %state = load i64, ptr %field21, align 8, !dbg !151
  %call22 = call i64 @child_state_is_terminal(i64 %state), !dbg !151
  %cond23 = trunc i64 %call22 to i1, !dbg !151
  br i1 %cond23, label %then24, label %else25, !dbg !151

else12:                                           ; preds = %while.body
  %new_children40 = load i64, ptr %new_children, align 8, !dbg !153, !tbaa !5
  %group41 = load i64, ptr %group, align 8, !dbg !153, !tbaa !5
  %s.ptr42 = inttoptr i64 %group41 to ptr, !dbg !153
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 3, !dbg !153
  %children44 = load i64, ptr %field43, align 8, !dbg !153
  %i45 = load i64, ptr %i, align 8, !dbg !153, !tbaa !5
  %tget46 = call i64 @__typed_list_get_8(i64 %children44, i64 %i45), !dbg !153
  %call47 = call i64 @List.push(i64 %new_children40, i64 %tget46), !dbg !153
  br label %merge13, !dbg !153

merge13:                                          ; preds = %else12, %merge26
  %ifval = phi i64 [ 1, %merge26 ], [ %call47, %else12 ], !dbg !153
  %i48 = load i64, ptr %i, align 8, !dbg !150, !tbaa !5
  %add = add i64 %i48, 1, !dbg !150
  store i64 %add, ptr %i, align 8, !dbg !150, !tbaa !5
  br label %while.cond, !dbg !150

then24:                                           ; preds = %then11
  ret i64 0, !dbg !154

else25:                                           ; preds = %then11
  br label %merge26, !dbg !154

merge26:                                          ; preds = %else25
  %child27 = load i64, ptr %child, align 8, !dbg !155, !tbaa !5
  %s.ptr28 = inttoptr i64 %child27 to ptr, !dbg !155
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 2, !dbg !155
  store i64 2, ptr %field29, align 8, !dbg !155
  %error_value30 = load i64, ptr %error_value, align 8, !dbg !156, !tbaa !5
  %child31 = load i64, ptr %child, align 8, !dbg !156, !tbaa !5
  %s.ptr32 = inttoptr i64 %child31 to ptr, !dbg !156
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 3, !dbg !156
  store i64 %error_value30, ptr %field33, align 8, !dbg !156
  %child34 = load i64, ptr %child, align 8, !dbg !157, !tbaa !5
  %s.ptr35 = inttoptr i64 %child34 to ptr, !dbg !157
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 4, !dbg !157
  store i64 1, ptr %field36, align 8, !dbg !157
  %new_children37 = load i64, ptr %new_children, align 8, !dbg !157, !tbaa !5
  %child38 = load i64, ptr %child, align 8, !dbg !157, !tbaa !5
  %call39 = call i64 @List.push(i64 %new_children37, i64 %child38), !dbg !157
  store i64 1, ptr %updated, align 8, !dbg !153, !tbaa !5
  br label %merge13, !dbg !153

then51:                                           ; preds = %while.end
  ret i64 0, !dbg !158

else52:                                           ; preds = %while.end
  br label %merge53, !dbg !158

merge53:                                          ; preds = %else52
  %new_children54 = load i64, ptr %new_children, align 8, !dbg !159, !tbaa !5
  %group55 = load i64, ptr %group, align 8, !dbg !159, !tbaa !5
  %s.ptr56 = inttoptr i64 %group55 to ptr, !dbg !159
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 3, !dbg !159
  store i64 %new_children54, ptr %field57, align 8, !dbg !159
  %group58 = load i64, ptr %group, align 8, !dbg !160, !tbaa !5
  %s.ptr59 = inttoptr i64 %group58 to ptr, !dbg !160
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 5, !dbg !160
  %failed_count = load i64, ptr %field60, align 8, !dbg !160
  %add61 = add i64 %failed_count, 1, !dbg !160
  %group62 = load i64, ptr %group, align 8, !dbg !160, !tbaa !5
  %s.ptr63 = inttoptr i64 %group62 to ptr, !dbg !160
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 5, !dbg !160
  store i64 %add61, ptr %field64, align 8, !dbg !160
  %group65 = load i64, ptr %group, align 8, !dbg !160, !tbaa !5
  %s.ptr66 = inttoptr i64 %group65 to ptr, !dbg !160
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 9, !dbg !160
  %has_first_error = load i64, ptr %field67, align 8, !dbg !160
  %not.cmp68 = icmp eq i64 %has_first_error, 0, !dbg !160
  %not69 = zext i1 %not.cmp68 to i64, !dbg !160
  %cond70 = trunc i64 %not69 to i1, !dbg !160
  br i1 %cond70, label %then71, label %else72, !dbg !160

then71:                                           ; preds = %merge53
  %error_value74 = load i64, ptr %error_value, align 8, !dbg !161, !tbaa !5
  %group75 = load i64, ptr %group, align 8, !dbg !161, !tbaa !5
  %s.ptr76 = inttoptr i64 %group75 to ptr, !dbg !161
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 8, !dbg !161
  store i64 %error_value74, ptr %field77, align 8, !dbg !161
  %group78 = load i64, ptr %group, align 8, !dbg !162, !tbaa !5
  %s.ptr79 = inttoptr i64 %group78 to ptr, !dbg !162
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr79, i32 0, i32 9, !dbg !162
  store i64 1, ptr %field80, align 8, !dbg !162
  br label %merge73, !dbg !162

else72:                                           ; preds = %merge53
  br label %merge73, !dbg !162

merge73:                                          ; preds = %else72, %then71
  %ifval81 = phi i64 [ 1, %then71 ], [ 0, %else72 ], !dbg !162
  ret i64 1, !dbg !163
}

define i64 @task_group_cancel_child(i64 %0, i64 %1) !dbg !164 {
entry:
  %group = alloca i64, align 8, !dbg !163
  store i64 %0, ptr %group, align 8, !dbg !163
  %child_index = alloca i64, align 8, !dbg !163
  store i64 %1, ptr %child_index, align 8, !dbg !163
  %group1 = load i64, ptr %group, align 8, !dbg !173, !tbaa !5
  %call = call i64 @task_group_child_count(i64 %group1), !dbg !173
  %total = alloca i64, align 8, !dbg !173
  store i64 %call, ptr %total, align 8, !dbg !173
    #dbg_declare(ptr %total, !166, !DIExpression(), !174)
  %child_index2 = load i64, ptr %child_index, align 8, !dbg !173, !tbaa !5
  %ge = icmp sge i64 %child_index2, %call, !dbg !173
  %ge.i64 = zext i1 %ge to i64, !dbg !173
  %cond = trunc i64 %ge.i64 to i1, !dbg !173
  br i1 %cond, label %then, label %else, !dbg !173

then:                                             ; preds = %entry
  ret i64 0, !dbg !175

else:                                             ; preds = %entry
  br label %merge, !dbg !175

merge:                                            ; preds = %else
  %child_index3 = load i64, ptr %child_index, align 8, !dbg !176, !tbaa !5
  %target_idx = alloca i64, align 8, !dbg !176
  store i64 %child_index3, ptr %target_idx, align 8, !dbg !176
    #dbg_declare(ptr %target_idx, !167, !DIExpression(), !177)
  %new_children = alloca i64, align 8, !dbg !178
  %call4 = call i64 @List.new(), !dbg !178
  store i64 %call4, ptr %new_children, align 8, !dbg !178, !tbaa !5
    #dbg_declare(ptr %new_children, !168, !DIExpression(), !179)
  %i = alloca i64, align 8, !dbg !180
  store i64 0, ptr %i, align 8, !dbg !180, !tbaa !5
    #dbg_declare(ptr %i, !169, !DIExpression(), !181)
  %group5 = load i64, ptr %group, align 8, !dbg !182, !tbaa !5
  %s.ptr = inttoptr i64 %group5 to ptr, !dbg !182
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !182
  %children = load i64, ptr %field, align 8, !dbg !182
  %call6 = call i64 @List.len(i64 %children), !dbg !182
  %len = alloca i64, align 8, !dbg !182
  store i64 %call6, ptr %len, align 8, !dbg !182
    #dbg_declare(ptr %len, !170, !DIExpression(), !183)
  %updated = alloca i64, align 8, !dbg !184
  store i64 0, ptr %updated, align 8, !dbg !184, !tbaa !5
    #dbg_declare(ptr %updated, !171, !DIExpression(), !185)
  br label %while.cond, !dbg !186

while.cond:                                       ; preds = %merge13, %merge
  %i7 = load i64, ptr %i, align 8, !dbg !186, !tbaa !5
  %lt = icmp slt i64 %i7, %call6, !dbg !186
  %lt.i64 = zext i1 %lt to i64, !dbg !186
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !186
  br i1 %cond8, label %while.body, label %while.end, !dbg !186

while.body:                                       ; preds = %while.cond
  %i9 = load i64, ptr %i, align 8, !dbg !186, !tbaa !5
  %eq = icmp eq i64 %i9, %child_index3, !dbg !186
  %eq.i64 = zext i1 %eq to i64, !dbg !186
  %cond10 = trunc i64 %eq.i64 to i1, !dbg !186
  br i1 %cond10, label %then11, label %else12, !dbg !186

while.end:                                        ; preds = %while.cond
  %updated48 = load i64, ptr %updated, align 8, !dbg !187, !tbaa !5
  %not.cmp = icmp eq i64 %updated48, 0, !dbg !187
  %not = zext i1 %not.cmp to i64, !dbg !187
  %cond49 = trunc i64 %not to i1, !dbg !187
  br i1 %cond49, label %then50, label %else51, !dbg !187

then11:                                           ; preds = %while.body
  %child = alloca i64, align 8, !dbg !188
  %group14 = load i64, ptr %group, align 8, !dbg !188, !tbaa !5
  %s.ptr15 = inttoptr i64 %group14 to ptr, !dbg !188
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 3, !dbg !188
  %children17 = load i64, ptr %field16, align 8, !dbg !188
  %i18 = load i64, ptr %i, align 8, !dbg !188, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %children17, i64 %i18), !dbg !188
  store i64 %tget, ptr %child, align 8, !dbg !188, !tbaa !5
    #dbg_declare(ptr %child, !172, !DIExpression(), !189)
  %child19 = load i64, ptr %child, align 8, !dbg !188, !tbaa !5
  %s.ptr20 = inttoptr i64 %child19 to ptr, !dbg !188
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 2, !dbg !188
  %state = load i64, ptr %field21, align 8, !dbg !188
  %call22 = call i64 @child_state_is_terminal(i64 %state), !dbg !188
  %cond23 = trunc i64 %call22 to i1, !dbg !188
  br i1 %cond23, label %then24, label %else25, !dbg !188

else12:                                           ; preds = %while.body
  %new_children39 = load i64, ptr %new_children, align 8, !dbg !190, !tbaa !5
  %group40 = load i64, ptr %group, align 8, !dbg !190, !tbaa !5
  %s.ptr41 = inttoptr i64 %group40 to ptr, !dbg !190
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 3, !dbg !190
  %children43 = load i64, ptr %field42, align 8, !dbg !190
  %i44 = load i64, ptr %i, align 8, !dbg !190, !tbaa !5
  %tget45 = call i64 @__typed_list_get_8(i64 %children43, i64 %i44), !dbg !190
  %call46 = call i64 @List.push(i64 %new_children39, i64 %tget45), !dbg !190
  br label %merge13, !dbg !190

merge13:                                          ; preds = %else12, %merge26
  %ifval = phi i64 [ 1, %merge26 ], [ %call46, %else12 ], !dbg !190
  %i47 = load i64, ptr %i, align 8, !dbg !187, !tbaa !5
  %add = add i64 %i47, 1, !dbg !187
  store i64 %add, ptr %i, align 8, !dbg !187, !tbaa !5
  br label %while.cond, !dbg !187

then24:                                           ; preds = %then11
  ret i64 0, !dbg !191

else25:                                           ; preds = %then11
  br label %merge26, !dbg !191

merge26:                                          ; preds = %else25
  %child27 = load i64, ptr %child, align 8, !dbg !192, !tbaa !5
  %s.ptr28 = inttoptr i64 %child27 to ptr, !dbg !192
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 2, !dbg !192
  store i64 3, ptr %field29, align 8, !dbg !192
  %child30 = load i64, ptr %child, align 8, !dbg !193, !tbaa !5
  %s.ptr31 = inttoptr i64 %child30 to ptr, !dbg !193
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 3, !dbg !193
  store i64 0, ptr %field32, align 8, !dbg !193
  %child33 = load i64, ptr %child, align 8, !dbg !194, !tbaa !5
  %s.ptr34 = inttoptr i64 %child33 to ptr, !dbg !194
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 4, !dbg !194
  store i64 0, ptr %field35, align 8, !dbg !194
  %new_children36 = load i64, ptr %new_children, align 8, !dbg !194, !tbaa !5
  %child37 = load i64, ptr %child, align 8, !dbg !194, !tbaa !5
  %call38 = call i64 @List.push(i64 %new_children36, i64 %child37), !dbg !194
  store i64 1, ptr %updated, align 8, !dbg !190, !tbaa !5
  br label %merge13, !dbg !190

then50:                                           ; preds = %while.end
  ret i64 0, !dbg !195

else51:                                           ; preds = %while.end
  br label %merge52, !dbg !195

merge52:                                          ; preds = %else51
  %new_children53 = load i64, ptr %new_children, align 8, !dbg !196, !tbaa !5
  %group54 = load i64, ptr %group, align 8, !dbg !196, !tbaa !5
  %s.ptr55 = inttoptr i64 %group54 to ptr, !dbg !196
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 3, !dbg !196
  store i64 %new_children53, ptr %field56, align 8, !dbg !196
  %group57 = load i64, ptr %group, align 8, !dbg !197, !tbaa !5
  %s.ptr58 = inttoptr i64 %group57 to ptr, !dbg !197
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 6, !dbg !197
  %cancelled_count = load i64, ptr %field59, align 8, !dbg !197
  %add60 = add i64 %cancelled_count, 1, !dbg !197
  %group61 = load i64, ptr %group, align 8, !dbg !197, !tbaa !5
  %s.ptr62 = inttoptr i64 %group61 to ptr, !dbg !197
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 6, !dbg !197
  store i64 %add60, ptr %field63, align 8, !dbg !197
  ret i64 1, !dbg !198
}

define i64 @task_group_request_cancel(i64 %0) !dbg !199 {
entry:
  %group = alloca i64, align 8, !dbg !198
  store i64 %0, ptr %group, align 8, !dbg !198
  %group1 = load i64, ptr %group, align 8, !dbg !198, !tbaa !5
  %s.ptr = inttoptr i64 %group1 to ptr, !dbg !198
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !198
  %state = load i64, ptr %field, align 8, !dbg !198
  %call = call i64 @group_state_is_terminal(i64 %state), !dbg !198
  %cond = trunc i64 %call to i1, !dbg !198
  br i1 %cond, label %then, label %else, !dbg !198

then:                                             ; preds = %entry
  ret i64 0, !dbg !200

else:                                             ; preds = %entry
  br label %merge, !dbg !200

merge:                                            ; preds = %else
  %group2 = load i64, ptr %group, align 8, !dbg !201, !tbaa !5
  %s.ptr3 = inttoptr i64 %group2 to ptr, !dbg !201
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 7, !dbg !201
  store i64 1, ptr %field4, align 8, !dbg !201
  %group5 = load i64, ptr %group, align 8, !dbg !201, !tbaa !5
  %s.ptr6 = inttoptr i64 %group5 to ptr, !dbg !201
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !201
  %state8 = load i64, ptr %field7, align 8, !dbg !201
  %match.res = alloca i64, align 8, !dbg !201
  store i64 0, ptr %match.res, align 8, !dbg !201
  %tag = and i64 %state8, 255, !dbg !201
  %match.cmp = icmp eq i64 %tag, 0, !dbg !201
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !201

match.end:                                        ; preds = %match.arm24, %match.arm18, %match.arm12, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !202
  ret i64 1, !dbg !203

match.arm:                                        ; preds = %merge
  %group9 = load i64, ptr %group, align 8, !dbg !204, !tbaa !5
  %s.ptr10 = inttoptr i64 %group9 to ptr, !dbg !204
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !204
  store i64 4, ptr %field11, align 8, !dbg !204
  store i64 4, ptr %match.res, align 8, !dbg !204
  br label %match.end, !dbg !204

match.next:                                       ; preds = %merge
  %match.cmp13 = icmp eq i64 %tag, 1, !dbg !204
  br i1 %match.cmp13, label %match.arm12, label %match.next14, !dbg !204

match.arm12:                                      ; preds = %match.next
  %group15 = load i64, ptr %group, align 8, !dbg !205, !tbaa !5
  %s.ptr16 = inttoptr i64 %group15 to ptr, !dbg !205
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 1, !dbg !205
  store i64 3, ptr %field17, align 8, !dbg !205
  store i64 3, ptr %match.res, align 8, !dbg !205
  br label %match.end, !dbg !205

match.next14:                                     ; preds = %match.next
  %match.cmp19 = icmp eq i64 %tag, 2, !dbg !205
  br i1 %match.cmp19, label %match.arm18, label %match.next20, !dbg !205

match.arm18:                                      ; preds = %match.next14
  %group21 = load i64, ptr %group, align 8, !dbg !202, !tbaa !5
  %s.ptr22 = inttoptr i64 %group21 to ptr, !dbg !202
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 1, !dbg !202
  store i64 3, ptr %field23, align 8, !dbg !202
  store i64 3, ptr %match.res, align 8, !dbg !202
  br label %match.end, !dbg !202

match.next20:                                     ; preds = %match.next14
  br label %match.arm24, !dbg !202

match.arm24:                                      ; preds = %match.next20
  br label %match.end, !dbg !202
}

define i64 @task_group_is_all_done(i64 %0) !dbg !206 {
entry:
  %group = alloca i64, align 8, !dbg !203
  store i64 %0, ptr %group, align 8, !dbg !203
  %i = alloca i64, align 8, !dbg !211
  store i64 0, ptr %i, align 8, !dbg !211, !tbaa !5
    #dbg_declare(ptr %i, !208, !DIExpression(), !212)
  %group1 = load i64, ptr %group, align 8, !dbg !213, !tbaa !5
  %s.ptr = inttoptr i64 %group1 to ptr, !dbg !213
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !213
  %children = load i64, ptr %field, align 8, !dbg !213
  %call = call i64 @List.len(i64 %children), !dbg !213
  %len = alloca i64, align 8, !dbg !213
  store i64 %call, ptr %len, align 8, !dbg !213
    #dbg_declare(ptr %len, !209, !DIExpression(), !214)
  br label %while.cond, !dbg !215

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !215, !tbaa !5
  %lt = icmp slt i64 %i2, %call, !dbg !215
  %lt.i64 = zext i1 %lt to i64, !dbg !215
  %cond = trunc i64 %lt.i64 to i1, !dbg !215
  br i1 %cond, label %while.body, label %while.end, !dbg !215

while.body:                                       ; preds = %while.cond
  %group3 = load i64, ptr %group, align 8, !dbg !216, !tbaa !5
  %s.ptr4 = inttoptr i64 %group3 to ptr, !dbg !216
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !216
  %children6 = load i64, ptr %field5, align 8, !dbg !216
  %i7 = load i64, ptr %i, align 8, !dbg !216, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %children6, i64 %i7), !dbg !216
  %child = alloca i64, align 8, !dbg !216
  store i64 %tget, ptr %child, align 8, !dbg !216
    #dbg_declare(ptr %child, !210, !DIExpression(), !217)
  %s.ptr8 = inttoptr i64 %tget to ptr, !dbg !216
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !216
  %state = load i64, ptr %field9, align 8, !dbg !216
  %call10 = call i64 @child_state_is_terminal(i64 %state), !dbg !216
  %not.cmp = icmp eq i64 %call10, 0, !dbg !216
  %not = zext i1 %not.cmp to i64, !dbg !216
  %cond11 = trunc i64 %not to i1, !dbg !216
  br i1 %cond11, label %then, label %else, !dbg !216

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !218

then:                                             ; preds = %while.body
  ret i64 0, !dbg !219

else:                                             ; preds = %while.body
  br label %merge, !dbg !219

merge:                                            ; preds = %else
  %i12 = load i64, ptr %i, align 8, !dbg !220, !tbaa !5
  %add = add i64 %i12, 1, !dbg !220
  store i64 %add, ptr %i, align 8, !dbg !220, !tbaa !5
  br label %while.cond, !dbg !220
}

define i64 @task_group_check_completion(i64 %0) !dbg !221 {
entry:
  %group = alloca i64, align 8, !dbg !218
  store i64 %0, ptr %group, align 8, !dbg !218
  %group1 = load i64, ptr %group, align 8, !dbg !218, !tbaa !5
  %s.ptr = inttoptr i64 %group1 to ptr, !dbg !218
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !218
  %state = load i64, ptr %field, align 8, !dbg !218
  %call = call i64 @group_state_is_terminal(i64 %state), !dbg !218
  %cond = trunc i64 %call to i1, !dbg !218
  br i1 %cond, label %then, label %else, !dbg !218

then:                                             ; preds = %entry
  ret i64 0, !dbg !222

else:                                             ; preds = %entry
  br label %merge, !dbg !222

merge:                                            ; preds = %else
  %group2 = load i64, ptr %group, align 8, !dbg !222, !tbaa !5
  %call3 = call i64 @task_group_is_all_done(i64 %group2), !dbg !222
  %not.cmp = icmp eq i64 %call3, 0, !dbg !222
  %not = zext i1 %not.cmp to i64, !dbg !222
  %cond4 = trunc i64 %not to i1, !dbg !222
  br i1 %cond4, label %then5, label %else6, !dbg !222

then5:                                            ; preds = %merge
  ret i64 0, !dbg !223

else6:                                            ; preds = %merge
  br label %merge7, !dbg !223

merge7:                                           ; preds = %else6
  %group8 = load i64, ptr %group, align 8, !dbg !223, !tbaa !5
  %s.ptr9 = inttoptr i64 %group8 to ptr, !dbg !223
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !223
  %mode = load i64, ptr %field10, align 8, !dbg !223
  %match.res = alloca i64, align 8, !dbg !223
  store i64 0, ptr %match.res, align 8, !dbg !223
  %tag = and i64 %mode, 255, !dbg !223
  %match.cmp = icmp eq i64 %tag, 1, !dbg !223
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !223

match.end:                                        ; preds = %match.arm36
  %match.val = load i64, ptr %match.res, align 8, !dbg !224
  %group37 = load i64, ptr %group, align 8, !dbg !224, !tbaa !5
  %s.ptr38 = inttoptr i64 %group37 to ptr, !dbg !224
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 5, !dbg !224
  %failed_count40 = load i64, ptr %field39, align 8, !dbg !224
  %gt41 = icmp sgt i64 %failed_count40, 0, !dbg !224
  %gt.i6442 = zext i1 %gt41 to i64, !dbg !224
  %cond43 = trunc i64 %gt.i6442 to i1, !dbg !224
  br i1 %cond43, label %then44, label %else45, !dbg !224

match.arm:                                        ; preds = %merge7
  %group11 = load i64, ptr %group, align 8, !dbg !223, !tbaa !5
  %s.ptr12 = inttoptr i64 %group11 to ptr, !dbg !223
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 4, !dbg !223
  %completed_count = load i64, ptr %field13, align 8, !dbg !223
  %gt = icmp sgt i64 %completed_count, 0, !dbg !223
  %gt.i64 = zext i1 %gt to i64, !dbg !223
  %cond14 = trunc i64 %gt.i64 to i1, !dbg !223
  br i1 %cond14, label %then15, label %else16, !dbg !223

match.next:                                       ; preds = %merge7
  br label %match.arm36, !dbg !224

then15:                                           ; preds = %match.arm
  %group18 = load i64, ptr %group, align 8, !dbg !225, !tbaa !5
  %s.ptr19 = inttoptr i64 %group18 to ptr, !dbg !225
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 1, !dbg !225
  store i64 4, ptr %field20, align 8, !dbg !225
  ret i64 0, !dbg !226

else16:                                           ; preds = %match.arm
  br label %merge17, !dbg !226

merge17:                                          ; preds = %else16
  %group21 = load i64, ptr %group, align 8, !dbg !226, !tbaa !5
  %s.ptr22 = inttoptr i64 %group21 to ptr, !dbg !226
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 5, !dbg !226
  %failed_count = load i64, ptr %field23, align 8, !dbg !226
  %gt24 = icmp sgt i64 %failed_count, 0, !dbg !226
  %gt.i6425 = zext i1 %gt24 to i64, !dbg !226
  %cond26 = trunc i64 %gt.i6425 to i1, !dbg !226
  br i1 %cond26, label %then27, label %else28, !dbg !226

then27:                                           ; preds = %merge17
  %group30 = load i64, ptr %group, align 8, !dbg !227, !tbaa !5
  %s.ptr31 = inttoptr i64 %group30 to ptr, !dbg !227
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 1, !dbg !227
  store i64 5, ptr %field32, align 8, !dbg !227
  ret i64 0, !dbg !228

else28:                                           ; preds = %merge17
  br label %merge29, !dbg !228

merge29:                                          ; preds = %else28
  %group33 = load i64, ptr %group, align 8, !dbg !229, !tbaa !5
  %s.ptr34 = inttoptr i64 %group33 to ptr, !dbg !229
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 1, !dbg !229
  store i64 4, ptr %field35, align 8, !dbg !229
  ret i64 0, !dbg !224

match.arm36:                                      ; preds = %match.next
  br label %match.end, !dbg !224

then44:                                           ; preds = %match.end
  %group47 = load i64, ptr %group, align 8, !dbg !230, !tbaa !5
  %s.ptr48 = inttoptr i64 %group47 to ptr, !dbg !230
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 1, !dbg !230
  store i64 5, ptr %field49, align 8, !dbg !230
  ret i64 0, !dbg !231

else45:                                           ; preds = %match.end
  br label %merge46, !dbg !231

merge46:                                          ; preds = %else45
  %group50 = load i64, ptr %group, align 8, !dbg !232, !tbaa !5
  %s.ptr51 = inttoptr i64 %group50 to ptr, !dbg !232
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 1, !dbg !232
  store i64 4, ptr %field52, align 8, !dbg !232
  ret i64 4, !dbg !232
}

define i64 @task_group_should_cancel_siblings(i64 %0) !dbg !233 {
entry:
  %group = alloca i64, align 8, !dbg !232
  store i64 %0, ptr %group, align 8, !dbg !232
  %group1 = load i64, ptr %group, align 8, !dbg !232, !tbaa !5
  %s.ptr = inttoptr i64 %group1 to ptr, !dbg !232
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !232
  %mode = load i64, ptr %field, align 8, !dbg !232
  %match.res = alloca i64, align 8, !dbg !232
  store i64 0, ptr %match.res, align 8, !dbg !232
  %tag = and i64 %mode, 255, !dbg !232
  %match.cmp = icmp eq i64 %tag, 1, !dbg !232
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !232

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !234
  ret i64 %match.val, !dbg !234

match.arm:                                        ; preds = %entry
  %group2 = load i64, ptr %group, align 8, !dbg !232, !tbaa !5
  %s.ptr3 = inttoptr i64 %group2 to ptr, !dbg !232
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 4, !dbg !232
  %completed_count = load i64, ptr %field4, align 8, !dbg !232
  %gt = icmp sgt i64 %completed_count, 0, !dbg !232
  %gt.i64 = zext i1 %gt to i64, !dbg !232
  %cond = trunc i64 %gt.i64 to i1, !dbg !232
  br i1 %cond, label %then, label %else, !dbg !232

match.next:                                       ; preds = %entry
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !235
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !235

then:                                             ; preds = %match.arm
  ret i64 1, !dbg !236

else:                                             ; preds = %match.arm
  br label %merge, !dbg !236

merge:                                            ; preds = %else
  ret i64 0, !dbg !235

match.arm5:                                       ; preds = %match.next
  %group8 = load i64, ptr %group, align 8, !dbg !235, !tbaa !5
  %s.ptr9 = inttoptr i64 %group8 to ptr, !dbg !235
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 5, !dbg !235
  %failed_count = load i64, ptr %field10, align 8, !dbg !235
  %gt11 = icmp sgt i64 %failed_count, 0, !dbg !235
  %gt.i6412 = zext i1 %gt11 to i64, !dbg !235
  %cond13 = trunc i64 %gt.i6412 to i1, !dbg !235
  br i1 %cond13, label %then14, label %else15, !dbg !235

match.next7:                                      ; preds = %match.next
  %match.cmp18 = icmp eq i64 %tag, 0, !dbg !237
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !237

then14:                                           ; preds = %match.arm5
  ret i64 1, !dbg !238

else15:                                           ; preds = %match.arm5
  br label %merge16, !dbg !238

merge16:                                          ; preds = %else15
  ret i64 0, !dbg !237

match.arm17:                                      ; preds = %match.next7
  ret i64 0, !dbg !234
}

define i64 @task_group_first_error(i64 %0) !dbg !239 {
entry:
  %group = alloca i64, align 8, !dbg !234
  store i64 %0, ptr %group, align 8, !dbg !234
  %group1 = load i64, ptr %group, align 8, !dbg !240, !tbaa !5
  %s.ptr = inttoptr i64 %group1 to ptr, !dbg !240
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !240
  %first_error_value = load i64, ptr %field, align 8, !dbg !240
  ret i64 %first_error_value, !dbg !240
}

define i64 @task_group_summary(i64 %0) !dbg !241 {
entry:
  %group = alloca i64, align 8, !dbg !240
  store i64 %0, ptr %group, align 8, !dbg !240
  %group1 = load i64, ptr %group, align 8, !dbg !246, !tbaa !5
  %s.ptr = inttoptr i64 %group1 to ptr, !dbg !246
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !246
  %state = load i64, ptr %field, align 8, !dbg !246
  %call = call i64 @group_state_name(i64 %state), !dbg !246
  %sname = alloca i64, align 8, !dbg !246
  store i64 %call, ptr %sname, align 8, !dbg !246
    #dbg_declare(ptr %sname, !243, !DIExpression(), !247)
  %group2 = load i64, ptr %group, align 8, !dbg !248, !tbaa !5
  %s.ptr3 = inttoptr i64 %group2 to ptr, !dbg !248
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !248
  %mode = load i64, ptr %field4, align 8, !dbg !248
  %call5 = call i64 @group_mode_name(i64 %mode), !dbg !248
  %mname = alloca i64, align 8, !dbg !248
  store i64 %call5, ptr %mname, align 8, !dbg !248
    #dbg_declare(ptr %mname, !244, !DIExpression(), !249)
  %group6 = load i64, ptr %group, align 8, !dbg !250, !tbaa !5
  %call7 = call i64 @task_group_child_count(i64 %group6), !dbg !250
  %total = alloca i64, align 8, !dbg !250
  store i64 %call7, ptr %total, align 8, !dbg !250
    #dbg_declare(ptr %total, !245, !DIExpression(), !251)
  %group8 = load i64, ptr %group, align 8, !dbg !252, !tbaa !5
  %s.ptr9 = inttoptr i64 %group8 to ptr, !dbg !252
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !252
  %id = load i64, ptr %field10, align 8, !dbg !252
  %istr = call i64 @__vela_i64_to_string(i64 %id), !dbg !252
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), i64 %istr), !dbg !252
  %concat11 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !252
  %concat12 = call i64 @__vela_string_concat(i64 %concat11, i64 %call), !dbg !252
  %concat13 = call i64 @__vela_string_concat(i64 %concat12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !252
  %concat14 = call i64 @__vela_string_concat(i64 %concat13, i64 %call5), !dbg !252
  %concat15 = call i64 @__vela_string_concat(i64 %concat14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !252
  %istr16 = call i64 @__vela_i64_to_string(i64 %call7), !dbg !252
  %concat17 = call i64 @__vela_string_concat(i64 %concat15, i64 %istr16), !dbg !252
  %concat18 = call i64 @__vela_string_concat(i64 %concat17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !252
  %group19 = load i64, ptr %group, align 8, !dbg !252, !tbaa !5
  %s.ptr20 = inttoptr i64 %group19 to ptr, !dbg !252
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 4, !dbg !252
  %completed_count = load i64, ptr %field21, align 8, !dbg !252
  %istr22 = call i64 @__vela_i64_to_string(i64 %completed_count), !dbg !252
  %concat23 = call i64 @__vela_string_concat(i64 %concat18, i64 %istr22), !dbg !252
  %concat24 = call i64 @__vela_string_concat(i64 %concat23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !252
  %group25 = load i64, ptr %group, align 8, !dbg !252, !tbaa !5
  %s.ptr26 = inttoptr i64 %group25 to ptr, !dbg !252
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 5, !dbg !252
  %failed_count = load i64, ptr %field27, align 8, !dbg !252
  %istr28 = call i64 @__vela_i64_to_string(i64 %failed_count), !dbg !252
  %concat29 = call i64 @__vela_string_concat(i64 %concat24, i64 %istr28), !dbg !252
  %concat30 = call i64 @__vela_string_concat(i64 %concat29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !252
  %group31 = load i64, ptr %group, align 8, !dbg !252, !tbaa !5
  %s.ptr32 = inttoptr i64 %group31 to ptr, !dbg !252
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 6, !dbg !252
  %cancelled_count = load i64, ptr %field33, align 8, !dbg !252
  %istr34 = call i64 @__vela_i64_to_string(i64 %cancelled_count), !dbg !252
  %concat35 = call i64 @__vela_string_concat(i64 %concat30, i64 %istr34), !dbg !252
  %concat36 = call i64 @__vela_string_concat(i64 %concat35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !252
  ret i64 %concat36, !dbg !252
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/async/taskgroup.vl", directory: ".")
!2 = distinct !DISubprogram(name: "group_state_name", linkageName: "group_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 50, column: 36, scope: !2)
!10 = !DILocation(line: 45, column: 34, scope: !2)
!11 = !DILocation(line: 46, column: 37, scope: !2)
!12 = !DILocation(line: 47, column: 40, scope: !2)
!13 = !DILocation(line: 48, column: 40, scope: !2)
!14 = !DILocation(line: 49, column: 34, scope: !2)
!15 = distinct !DISubprogram(name: "group_state_is_terminal", linkageName: "group_state_is_terminal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!16 = !DILocation(line: 59, column: 16, scope: !15)
!17 = !DILocation(line: 57, column: 34, scope: !15)
!18 = !DILocation(line: 58, column: 36, scope: !15)
!19 = distinct !DISubprogram(name: "group_mode_name", linkageName: "group_mode_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!20 = !DILocation(line: 79, column: 39, scope: !19)
!21 = !DILocation(line: 77, column: 36, scope: !19)
!22 = !DILocation(line: 78, column: 33, scope: !19)
!23 = distinct !DISubprogram(name: "child_state_name", linkageName: "child_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!24 = !DILocation(line: 101, column: 35, scope: !23)
!25 = !DILocation(line: 98, column: 33, scope: !23)
!26 = !DILocation(line: 99, column: 35, scope: !23)
!27 = !DILocation(line: 100, column: 32, scope: !23)
!28 = distinct !DISubprogram(name: "child_state_is_terminal", linkageName: "child_state_is_terminal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = !DILocation(line: 109, column: 16, scope: !28)
!30 = !DILocation(line: 108, column: 33, scope: !28)
!31 = distinct !DISubprogram(name: "new_child_task", linkageName: "new_child_task", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = !DILocation(line: 128, column: 5, scope: !31)
!33 = distinct !DISubprogram(name: "child_task_summary", linkageName: "child_task_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !34)
!34 = !{!35}
!35 = !DILocalVariable(name: "sname", scope: !33, file: !1, line: 139, type: !36)
!36 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!37 = !DILocation(line: 139, column: 5, scope: !33)
!38 = !DILocation(line: 139, scope: !33)
!39 = !DILocation(line: 140, column: 5, scope: !33)
!40 = distinct !DISubprogram(name: "new_task_group", linkageName: "new_task_group", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 168, column: 5, scope: !40)
!42 = distinct !DISubprogram(name: "new_task_group_race", linkageName: "new_task_group_race", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 184, column: 5, scope: !42)
!44 = distinct !DISubprogram(name: "new_task_group_first_error", linkageName: "new_task_group_first_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 200, column: 5, scope: !44)
!46 = distinct !DISubprogram(name: "task_group_child_count", linkageName: "task_group_child_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !47)
!47 = !{!48, !49, !50}
!48 = !DILocalVariable(name: "count", scope: !46, file: !1, line: 220, type: !36)
!49 = !DILocalVariable(name: "i", scope: !46, file: !1, line: 221, type: !36)
!50 = !DILocalVariable(name: "len", scope: !46, file: !1, line: 222, type: !36)
!51 = !DILocation(line: 220, column: 5, scope: !46)
!52 = !DILocation(line: 220, scope: !46)
!53 = !DILocation(line: 221, column: 5, scope: !46)
!54 = !DILocation(line: 221, scope: !46)
!55 = !DILocation(line: 222, column: 5, scope: !46)
!56 = !DILocation(line: 222, scope: !46)
!57 = !DILocation(line: 223, column: 5, scope: !46)
!58 = !DILocation(line: 224, column: 15, scope: !46)
!59 = !DILocation(line: 225, column: 11, scope: !46)
!60 = !DILocation(line: 227, column: 5, scope: !46)
!61 = distinct !DISubprogram(name: "task_group_pending_count", linkageName: "task_group_pending_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !62)
!62 = !{!63, !64, !65, !66}
!63 = !DILocalVariable(name: "count", scope: !61, file: !1, line: 232, type: !36)
!64 = !DILocalVariable(name: "i", scope: !61, file: !1, line: 233, type: !36)
!65 = !DILocalVariable(name: "len", scope: !61, file: !1, line: 234, type: !36)
!66 = !DILocalVariable(name: "child", scope: !61, file: !1, line: 236, type: !36)
!67 = !DILocation(line: 232, column: 5, scope: !61)
!68 = !DILocation(line: 232, scope: !61)
!69 = !DILocation(line: 233, column: 5, scope: !61)
!70 = !DILocation(line: 233, scope: !61)
!71 = !DILocation(line: 234, column: 5, scope: !61)
!72 = !DILocation(line: 234, scope: !61)
!73 = !DILocation(line: 235, column: 5, scope: !61)
!74 = !DILocation(line: 236, column: 9, scope: !61)
!75 = !DILocation(line: 236, scope: !61)
!76 = !DILocation(line: 242, column: 5, scope: !61)
!77 = !DILocation(line: 238, column: 19, scope: !61)
!78 = !DILocation(line: 240, column: 11, scope: !61)
!79 = distinct !DISubprogram(name: "task_group_spawn", linkageName: "task_group_spawn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !80)
!80 = !{!81, !82}
!81 = !DILocalVariable(name: "index", scope: !79, file: !1, line: 261, type: !36)
!82 = !DILocalVariable(name: "child", scope: !79, file: !1, line: 262, type: !36)
!83 = !DILocation(line: 254, column: 9, scope: !79)
!84 = !DILocation(line: 258, column: 40, scope: !79)
!85 = !DILocation(line: 261, column: 5, scope: !79)
!86 = !DILocation(line: 261, scope: !79)
!87 = !DILocation(line: 262, column: 5, scope: !79)
!88 = !DILocation(line: 262, scope: !79)
!89 = !DILocation(line: 257, column: 40, scope: !79)
!90 = !DILocation(line: 267, column: 25, scope: !79)
!91 = !DILocation(line: 271, column: 5, scope: !79)
!92 = distinct !DISubprogram(name: "task_group_complete_child", linkageName: "task_group_complete_child", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !93)
!93 = !{!94, !95, !96, !97, !98, !99, !100}
!94 = !DILocalVariable(name: "total", scope: !92, file: !1, line: 281, type: !36)
!95 = !DILocalVariable(name: "target_idx", scope: !92, file: !1, line: 286, type: !36)
!96 = !DILocalVariable(name: "new_children", scope: !92, file: !1, line: 287, type: !36)
!97 = !DILocalVariable(name: "i", scope: !92, file: !1, line: 288, type: !36)
!98 = !DILocalVariable(name: "len", scope: !92, file: !1, line: 289, type: !36)
!99 = !DILocalVariable(name: "updated", scope: !92, file: !1, line: 290, type: !36)
!100 = !DILocalVariable(name: "child", scope: !92, file: !1, line: 293, type: !36)
!101 = !DILocation(line: 281, column: 5, scope: !92)
!102 = !DILocation(line: 281, scope: !92)
!103 = !DILocation(line: 283, column: 9, scope: !92)
!104 = !DILocation(line: 286, column: 5, scope: !92)
!105 = !DILocation(line: 286, scope: !92)
!106 = !DILocation(line: 287, column: 5, scope: !92)
!107 = !DILocation(line: 287, scope: !92)
!108 = !DILocation(line: 288, column: 5, scope: !92)
!109 = !DILocation(line: 288, scope: !92)
!110 = !DILocation(line: 289, column: 5, scope: !92)
!111 = !DILocation(line: 289, scope: !92)
!112 = !DILocation(line: 290, column: 5, scope: !92)
!113 = !DILocation(line: 290, scope: !92)
!114 = !DILocation(line: 291, column: 5, scope: !92)
!115 = !DILocation(line: 305, column: 11, scope: !92)
!116 = !DILocation(line: 293, column: 13, scope: !92)
!117 = !DILocation(line: 293, scope: !92)
!118 = !DILocation(line: 301, column: 21, scope: !92)
!119 = !DILocation(line: 295, column: 17, scope: !92)
!120 = !DILocation(line: 297, column: 25, scope: !92)
!121 = !DILocation(line: 298, column: 32, scope: !92)
!122 = !DILocation(line: 299, column: 29, scope: !92)
!123 = !DILocation(line: 308, column: 9, scope: !92)
!124 = !DILocation(line: 310, column: 20, scope: !92)
!125 = !DILocation(line: 311, column: 27, scope: !92)
!126 = !DILocation(line: 312, column: 5, scope: !92)
!127 = distinct !DISubprogram(name: "task_group_fail_child", linkageName: "task_group_fail_child", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !128)
!128 = !{!129, !130, !131, !132, !133, !134, !135}
!129 = !DILocalVariable(name: "total", scope: !127, file: !1, line: 319, type: !36)
!130 = !DILocalVariable(name: "target_idx", scope: !127, file: !1, line: 323, type: !36)
!131 = !DILocalVariable(name: "new_children", scope: !127, file: !1, line: 324, type: !36)
!132 = !DILocalVariable(name: "i", scope: !127, file: !1, line: 325, type: !36)
!133 = !DILocalVariable(name: "len", scope: !127, file: !1, line: 326, type: !36)
!134 = !DILocalVariable(name: "updated", scope: !127, file: !1, line: 327, type: !36)
!135 = !DILocalVariable(name: "child", scope: !127, file: !1, line: 330, type: !36)
!136 = !DILocation(line: 319, column: 5, scope: !127)
!137 = !DILocation(line: 319, scope: !127)
!138 = !DILocation(line: 321, column: 9, scope: !127)
!139 = !DILocation(line: 323, column: 5, scope: !127)
!140 = !DILocation(line: 323, scope: !127)
!141 = !DILocation(line: 324, column: 5, scope: !127)
!142 = !DILocation(line: 324, scope: !127)
!143 = !DILocation(line: 325, column: 5, scope: !127)
!144 = !DILocation(line: 325, scope: !127)
!145 = !DILocation(line: 326, column: 5, scope: !127)
!146 = !DILocation(line: 326, scope: !127)
!147 = !DILocation(line: 327, column: 5, scope: !127)
!148 = !DILocation(line: 327, scope: !127)
!149 = !DILocation(line: 328, column: 5, scope: !127)
!150 = !DILocation(line: 342, column: 11, scope: !127)
!151 = !DILocation(line: 330, column: 13, scope: !127)
!152 = !DILocation(line: 330, scope: !127)
!153 = !DILocation(line: 338, column: 21, scope: !127)
!154 = !DILocation(line: 332, column: 17, scope: !127)
!155 = !DILocation(line: 334, column: 25, scope: !127)
!156 = !DILocation(line: 335, column: 32, scope: !127)
!157 = !DILocation(line: 336, column: 29, scope: !127)
!158 = !DILocation(line: 345, column: 9, scope: !127)
!159 = !DILocation(line: 347, column: 20, scope: !127)
!160 = !DILocation(line: 348, column: 24, scope: !127)
!161 = !DILocation(line: 351, column: 33, scope: !127)
!162 = !DILocation(line: 352, column: 31, scope: !127)
!163 = !DILocation(line: 354, column: 5, scope: !127)
!164 = distinct !DISubprogram(name: "task_group_cancel_child", linkageName: "task_group_cancel_child", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !165)
!165 = !{!166, !167, !168, !169, !170, !171, !172}
!166 = !DILocalVariable(name: "total", scope: !164, file: !1, line: 360, type: !36)
!167 = !DILocalVariable(name: "target_idx", scope: !164, file: !1, line: 364, type: !36)
!168 = !DILocalVariable(name: "new_children", scope: !164, file: !1, line: 365, type: !36)
!169 = !DILocalVariable(name: "i", scope: !164, file: !1, line: 366, type: !36)
!170 = !DILocalVariable(name: "len", scope: !164, file: !1, line: 367, type: !36)
!171 = !DILocalVariable(name: "updated", scope: !164, file: !1, line: 368, type: !36)
!172 = !DILocalVariable(name: "child", scope: !164, file: !1, line: 371, type: !36)
!173 = !DILocation(line: 360, column: 5, scope: !164)
!174 = !DILocation(line: 360, scope: !164)
!175 = !DILocation(line: 362, column: 9, scope: !164)
!176 = !DILocation(line: 364, column: 5, scope: !164)
!177 = !DILocation(line: 364, scope: !164)
!178 = !DILocation(line: 365, column: 5, scope: !164)
!179 = !DILocation(line: 365, scope: !164)
!180 = !DILocation(line: 366, column: 5, scope: !164)
!181 = !DILocation(line: 366, scope: !164)
!182 = !DILocation(line: 367, column: 5, scope: !164)
!183 = !DILocation(line: 367, scope: !164)
!184 = !DILocation(line: 368, column: 5, scope: !164)
!185 = !DILocation(line: 368, scope: !164)
!186 = !DILocation(line: 369, column: 5, scope: !164)
!187 = !DILocation(line: 383, column: 11, scope: !164)
!188 = !DILocation(line: 371, column: 13, scope: !164)
!189 = !DILocation(line: 371, scope: !164)
!190 = !DILocation(line: 379, column: 21, scope: !164)
!191 = !DILocation(line: 373, column: 17, scope: !164)
!192 = !DILocation(line: 375, column: 25, scope: !164)
!193 = !DILocation(line: 376, column: 32, scope: !164)
!194 = !DILocation(line: 377, column: 29, scope: !164)
!195 = !DILocation(line: 386, column: 9, scope: !164)
!196 = !DILocation(line: 388, column: 20, scope: !164)
!197 = !DILocation(line: 389, column: 27, scope: !164)
!198 = !DILocation(line: 390, column: 5, scope: !164)
!199 = distinct !DISubprogram(name: "task_group_request_cancel", linkageName: "task_group_request_cancel", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!200 = !DILocation(line: 401, column: 9, scope: !199)
!201 = !DILocation(line: 403, column: 28, scope: !199)
!202 = !DILocation(line: 412, column: 25, scope: !199)
!203 = !DILocation(line: 416, column: 5, scope: !199)
!204 = !DILocation(line: 406, column: 25, scope: !199)
!205 = !DILocation(line: 409, column: 25, scope: !199)
!206 = distinct !DISubprogram(name: "task_group_is_all_done", linkageName: "task_group_is_all_done", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !207)
!207 = !{!208, !209, !210}
!208 = !DILocalVariable(name: "i", scope: !206, file: !1, line: 421, type: !36)
!209 = !DILocalVariable(name: "len", scope: !206, file: !1, line: 422, type: !36)
!210 = !DILocalVariable(name: "child", scope: !206, file: !1, line: 424, type: !36)
!211 = !DILocation(line: 421, column: 5, scope: !206)
!212 = !DILocation(line: 421, scope: !206)
!213 = !DILocation(line: 422, column: 5, scope: !206)
!214 = !DILocation(line: 422, scope: !206)
!215 = !DILocation(line: 423, column: 5, scope: !206)
!216 = !DILocation(line: 424, column: 9, scope: !206)
!217 = !DILocation(line: 424, scope: !206)
!218 = !DILocation(line: 430, column: 5, scope: !206)
!219 = !DILocation(line: 426, column: 13, scope: !206)
!220 = !DILocation(line: 428, column: 11, scope: !206)
!221 = distinct !DISubprogram(name: "task_group_check_completion", linkageName: "task_group_check_completion", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!222 = !DILocation(line: 439, column: 9, scope: !221)
!223 = !DILocation(line: 442, column: 9, scope: !221)
!224 = !DILocation(line: 458, column: 13, scope: !221)
!225 = !DILocation(line: 449, column: 29, scope: !221)
!226 = !DILocation(line: 450, column: 17, scope: !221)
!227 = !DILocation(line: 453, column: 29, scope: !221)
!228 = !DILocation(line: 454, column: 17, scope: !221)
!229 = !DILocation(line: 457, column: 25, scope: !221)
!230 = !DILocation(line: 464, column: 21, scope: !221)
!231 = !DILocation(line: 465, column: 9, scope: !221)
!232 = !DILocation(line: 467, column: 17, scope: !221)
!233 = distinct !DISubprogram(name: "task_group_should_cancel_siblings", linkageName: "task_group_should_cancel_siblings", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!234 = !DILocation(line: 491, column: 13, scope: !233)
!235 = !DILocation(line: 482, column: 13, scope: !233)
!236 = !DILocation(line: 480, column: 17, scope: !233)
!237 = !DILocation(line: 488, column: 13, scope: !233)
!238 = !DILocation(line: 486, column: 17, scope: !233)
!239 = distinct !DISubprogram(name: "task_group_first_error", linkageName: "task_group_first_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!240 = !DILocation(line: 499, column: 5, scope: !239)
!241 = distinct !DISubprogram(name: "task_group_summary", linkageName: "task_group_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !242)
!242 = !{!243, !244, !245}
!243 = !DILocalVariable(name: "sname", scope: !241, file: !1, line: 508, type: !36)
!244 = !DILocalVariable(name: "mname", scope: !241, file: !1, line: 509, type: !36)
!245 = !DILocalVariable(name: "total", scope: !241, file: !1, line: 510, type: !36)
!246 = !DILocation(line: 508, column: 5, scope: !241)
!247 = !DILocation(line: 508, scope: !241)
!248 = !DILocation(line: 509, column: 5, scope: !241)
!249 = !DILocation(line: 509, scope: !241)
!250 = !DILocation(line: 510, column: 5, scope: !241)
!251 = !DILocation(line: 510, scope: !241)
!252 = !DILocation(line: 511, column: 5, scope: !241)
