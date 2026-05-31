; ModuleID = 'bootstrap/stage2/src/runtime/async/executor.vl'
source_filename = "bootstrap/stage2/src/runtime/async/executor.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@TASK_ID_NONE = external global i64
@WAKE_FN_NONE = external global i64
@DEFAULT_MAX_TASKS = constant i64 1024
@RUN_QUEUE_EMPTY = constant i64 0
@FIRST_TASK_ID = constant i64 1
@MAX_POLL_ITERATIONS = constant i64 1000000
@.vstr = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"default\00" }>
@.vstr.1 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"ExecutorConfig(name=\00" }>
@.vstr.2 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c", max_tasks=\00" }>
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.4 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"BasicExecutor(tasks=\00" }>
@.vstr.5 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c", pending=\00" }>
@.vstr.6 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", queue=\00" }>
@.vstr.7 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c", completed=\00" }>
@.vstr.8 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>

define i64 @ExecutorConfig.__field_get_max_tasks(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %max_tasks = load i64, ptr %f.ptr, align 8
  ret i64 %max_tasks
}

define i64 @ExecutorConfig.__field_set_max_tasks(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ExecutorConfig.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @ExecutorConfig.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @new_executor_config(i64 %0, i64 %1) !dbg !2 {
entry:
  %max_tasks = alloca i64, align 8
  store i64 %0, ptr %max_tasks, align 8
  %name = alloca i64, align 8
  store i64 %1, ptr %name, align 8
  %effective_max = alloca i64, align 8, !dbg !8
  %max_tasks1 = load i64, ptr %max_tasks, align 8, !dbg !8, !tbaa !9
  store i64 %max_tasks1, ptr %effective_max, align 8, !dbg !8, !tbaa !9
    #dbg_declare(ptr %effective_max, !6, !DIExpression(), !13)
  %effective_max2 = load i64, ptr %effective_max, align 8, !dbg !8, !tbaa !9
  %eq = icmp eq i64 %effective_max2, 0, !dbg !8
  %eq.i64 = zext i1 %eq to i64, !dbg !8
  %cond = trunc i64 %eq.i64 to i1, !dbg !8
  br i1 %cond, label %then, label %else, !dbg !8

then:                                             ; preds = %entry
  store i64 1024, ptr %effective_max, align 8, !dbg !14, !tbaa !9
  br label %merge, !dbg !14

else:                                             ; preds = %entry
  br label %merge, !dbg !14

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1024, %then ], [ 0, %else ], !dbg !14
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !15
  %effective_max3 = load i64, ptr %effective_max, align 8, !dbg !15, !tbaa !9
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !15
  store i64 %effective_max3, ptr %field, align 8, !dbg !15
  %name4 = load i64, ptr %name, align 8, !dbg !15, !tbaa !9
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !15
  store i64 %name4, ptr %field5, align 8, !dbg !15
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !15
  ret i64 %struct.i64, !dbg !15
}

declare noalias ptr @malloc(i32)

define i64 @default_executor_config() !dbg !16 {
entry:
  %call = call i64 @new_executor_config(i64 1024, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !17
  ret i64 %call, !dbg !17
}

define i64 @executor_config_summary(i64 %0) !dbg !18 {
entry:
  %config = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %config, align 8, !dbg !17
  %config1 = load i64, ptr %config, align 8, !dbg !19, !tbaa !9
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !19
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !19
  %name = load i64, ptr %field, align 8, !dbg !19
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %name), !dbg !19
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !19
  %config3 = load i64, ptr %config, align 8, !dbg !19, !tbaa !9
  %s.ptr4 = inttoptr i64 %config3 to ptr, !dbg !19
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !19
  %max_tasks = load i64, ptr %field5, align 8, !dbg !19
  %istr = call i64 @__vela_i64_to_string(i64 %max_tasks), !dbg !19
  %concat6 = call i64 @__vela_string_concat(i64 %concat2, i64 %istr), !dbg !19
  %concat7 = call i64 @__vela_string_concat(i64 %concat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !19
  ret i64 %concat7, !dbg !19
}

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_i64_to_string(i64)

define i64 @RunQueue.__field_get_entries(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !19
  %entries = load i64, ptr %f.ptr, align 8, !dbg !19
  ret i64 %entries, !dbg !19
}

define i64 @RunQueue.__field_set_entries(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !19
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !19
  store i64 %1, ptr %f.ptr, align 8, !dbg !19
  ret i64 0, !dbg !19
}

define i64 @new_run_queue() !dbg !20 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !21
  %call = call i64 @List.new(), !dbg !21
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !21
  store i64 %call, ptr %field, align 8, !dbg !21
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !21
  ret i64 %struct.i64, !dbg !21
}

declare i64 @List.new()

define i64 @run_queue_push(i64 %0, i64 %1) !dbg !22 {
entry:
  %rq = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %rq, align 8, !dbg !21
  %task_id = alloca i64, align 8, !dbg !21
  store i64 %1, ptr %task_id, align 8, !dbg !21
  %rq1 = load i64, ptr %rq, align 8, !dbg !21, !tbaa !9
  %s.ptr = inttoptr i64 %rq1 to ptr, !dbg !21
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !21
  %entries = load i64, ptr %field, align 8, !dbg !21
  %task_id2 = load i64, ptr %task_id, align 8, !dbg !21, !tbaa !9
  %call = call i64 @List.push(i64 %entries, i64 %task_id2), !dbg !21
  ret i64 %call, !dbg !21
}

declare i64 @List.push(i64, i64)

define i64 @run_queue_pop(i64 %0) !dbg !23 {
entry:
  %rq = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %rq, align 8, !dbg !21
  %rq1 = load i64, ptr %rq, align 8, !dbg !29, !tbaa !9
  %s.ptr = inttoptr i64 %rq1 to ptr, !dbg !29
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !29
  %entries = load i64, ptr %field, align 8, !dbg !29
  %call = call i64 @List.len(i64 %entries), !dbg !29
  %len = alloca i64, align 8, !dbg !29
  store i64 %call, ptr %len, align 8, !dbg !29
    #dbg_declare(ptr %len, !25, !DIExpression(), !30)
  %eq = icmp eq i64 %call, 0, !dbg !29
  %eq.i64 = zext i1 %eq to i64, !dbg !29
  %cond = trunc i64 %eq.i64 to i1, !dbg !29
  br i1 %cond, label %then, label %else, !dbg !29

then:                                             ; preds = %entry
  ret i64 0, !dbg !31

else:                                             ; preds = %entry
  br label %merge, !dbg !31

merge:                                            ; preds = %else
  %rq2 = load i64, ptr %rq, align 8, !dbg !32, !tbaa !9
  %s.ptr3 = inttoptr i64 %rq2 to ptr, !dbg !32
  %field4 = getelementptr inbounds nuw { i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !32
  %entries5 = load i64, ptr %field4, align 8, !dbg !32
  %tget = call i64 @__typed_list_get_8(i64 %entries5, i64 0), !dbg !32
  %result = alloca i64, align 8, !dbg !32
  store i64 %tget, ptr %result, align 8, !dbg !32
    #dbg_declare(ptr %result, !26, !DIExpression(), !33)
  %new_entries = alloca i64, align 8, !dbg !34
  %call6 = call i64 @List.new(), !dbg !34
  store i64 %call6, ptr %new_entries, align 8, !dbg !34, !tbaa !9
    #dbg_declare(ptr %new_entries, !27, !DIExpression(), !35)
  %i = alloca i64, align 8, !dbg !36
  store i64 1, ptr %i, align 8, !dbg !36, !tbaa !9
    #dbg_declare(ptr %i, !28, !DIExpression(), !37)
  br label %while.cond, !dbg !38

while.cond:                                       ; preds = %while.body, %merge
  %i7 = load i64, ptr %i, align 8, !dbg !38, !tbaa !9
  %lt = icmp slt i64 %i7, %call, !dbg !38
  %lt.i64 = zext i1 %lt to i64, !dbg !38
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !38
  br i1 %cond8, label %while.body, label %while.end, !dbg !38

while.body:                                       ; preds = %while.cond
  %new_entries9 = load i64, ptr %new_entries, align 8, !dbg !38, !tbaa !9
  %rq10 = load i64, ptr %rq, align 8, !dbg !38, !tbaa !9
  %s.ptr11 = inttoptr i64 %rq10 to ptr, !dbg !38
  %field12 = getelementptr inbounds nuw { i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !38
  %entries13 = load i64, ptr %field12, align 8, !dbg !38
  %i14 = load i64, ptr %i, align 8, !dbg !38, !tbaa !9
  %tget15 = call i64 @__typed_list_get_8(i64 %entries13, i64 %i14), !dbg !38
  %call16 = call i64 @List.push(i64 %new_entries9, i64 %tget15), !dbg !38
  %i17 = load i64, ptr %i, align 8, !dbg !39, !tbaa !9
  %add = add i64 %i17, 1, !dbg !39
  store i64 %add, ptr %i, align 8, !dbg !39, !tbaa !9
  br label %while.cond, !dbg !39

while.end:                                        ; preds = %while.cond
  %new_entries18 = load i64, ptr %new_entries, align 8, !dbg !40, !tbaa !9
  %rq19 = load i64, ptr %rq, align 8, !dbg !40, !tbaa !9
  %s.ptr20 = inttoptr i64 %rq19 to ptr, !dbg !40
  %field21 = getelementptr inbounds nuw { i64 }, ptr %s.ptr20, i32 0, i32 0, !dbg !40
  store i64 %new_entries18, ptr %field21, align 8, !dbg !40
  ret i64 %tget, !dbg !41
}

declare i64 @List.len(i64)

declare i64 @__typed_list_get_8(i64, i64)

define i64 @run_queue_is_empty(i64 %0) !dbg !42 {
entry:
  %rq = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %rq, align 8, !dbg !41
  %rq1 = load i64, ptr %rq, align 8, !dbg !43, !tbaa !9
  %s.ptr = inttoptr i64 %rq1 to ptr, !dbg !43
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !43
  %entries = load i64, ptr %field, align 8, !dbg !43
  %call = call i64 @List.len(i64 %entries), !dbg !43
  %eq = icmp eq i64 %call, 0, !dbg !43
  %eq.i64 = zext i1 %eq to i64, !dbg !43
  ret i64 %eq.i64, !dbg !43
}

define i64 @run_queue_len(i64 %0) !dbg !44 {
entry:
  %rq = alloca i64, align 8, !dbg !43
  store i64 %0, ptr %rq, align 8, !dbg !43
  %count = alloca i64, align 8, !dbg !49
  store i64 0, ptr %count, align 8, !dbg !49, !tbaa !9
    #dbg_declare(ptr %count, !46, !DIExpression(), !50)
  %i = alloca i64, align 8, !dbg !51
  store i64 0, ptr %i, align 8, !dbg !51, !tbaa !9
    #dbg_declare(ptr %i, !47, !DIExpression(), !52)
  %rq1 = load i64, ptr %rq, align 8, !dbg !53, !tbaa !9
  %s.ptr = inttoptr i64 %rq1 to ptr, !dbg !53
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !53
  %entries = load i64, ptr %field, align 8, !dbg !53
  %call = call i64 @List.len(i64 %entries), !dbg !53
  %len = alloca i64, align 8, !dbg !53
  store i64 %call, ptr %len, align 8, !dbg !53
    #dbg_declare(ptr %len, !48, !DIExpression(), !54)
  br label %while.cond, !dbg !55

while.cond:                                       ; preds = %while.body, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !55, !tbaa !9
  %lt = icmp slt i64 %i2, %call, !dbg !55
  %lt.i64 = zext i1 %lt to i64, !dbg !55
  %cond = trunc i64 %lt.i64 to i1, !dbg !55
  br i1 %cond, label %while.body, label %while.end, !dbg !55

while.body:                                       ; preds = %while.cond
  %count3 = load i64, ptr %count, align 8, !dbg !56, !tbaa !9
  %add = add i64 %count3, 1, !dbg !56
  store i64 %add, ptr %count, align 8, !dbg !56, !tbaa !9
  %i4 = load i64, ptr %i, align 8, !dbg !57, !tbaa !9
  %add5 = add i64 %i4, 1, !dbg !57
  store i64 %add5, ptr %i, align 8, !dbg !57, !tbaa !9
  br label %while.cond, !dbg !57

while.end:                                        ; preds = %while.cond
  %count6 = load i64, ptr %count, align 8, !dbg !58, !tbaa !9
  ret i64 %count6, !dbg !58
}

define i64 @run_queue_clear(i64 %0) !dbg !59 {
entry:
  %rq = alloca i64, align 8, !dbg !58
  store i64 %0, ptr %rq, align 8, !dbg !58
  %call = call i64 @List.new(), !dbg !60
  %rq1 = load i64, ptr %rq, align 8, !dbg !60, !tbaa !9
  %s.ptr = inttoptr i64 %rq1 to ptr, !dbg !60
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !60
  store i64 %call, ptr %field, align 8, !dbg !60
  ret i64 %call, !dbg !60
}

define i64 @run_queue_contains(i64 %0, i64 %1) !dbg !61 {
entry:
  %rq = alloca i64, align 8, !dbg !60
  store i64 %0, ptr %rq, align 8, !dbg !60
  %task_id = alloca i64, align 8, !dbg !60
  store i64 %1, ptr %task_id, align 8, !dbg !60
  %i = alloca i64, align 8, !dbg !65
  store i64 0, ptr %i, align 8, !dbg !65, !tbaa !9
    #dbg_declare(ptr %i, !63, !DIExpression(), !66)
  %rq1 = load i64, ptr %rq, align 8, !dbg !67, !tbaa !9
  %s.ptr = inttoptr i64 %rq1 to ptr, !dbg !67
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !67
  %entries = load i64, ptr %field, align 8, !dbg !67
  %call = call i64 @List.len(i64 %entries), !dbg !67
  %len = alloca i64, align 8, !dbg !67
  store i64 %call, ptr %len, align 8, !dbg !67
    #dbg_declare(ptr %len, !64, !DIExpression(), !68)
  br label %while.cond, !dbg !69

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !69, !tbaa !9
  %lt = icmp slt i64 %i2, %call, !dbg !69
  %lt.i64 = zext i1 %lt to i64, !dbg !69
  %cond = trunc i64 %lt.i64 to i1, !dbg !69
  br i1 %cond, label %while.body, label %while.end, !dbg !69

while.body:                                       ; preds = %while.cond
  %rq3 = load i64, ptr %rq, align 8, !dbg !69, !tbaa !9
  %s.ptr4 = inttoptr i64 %rq3 to ptr, !dbg !69
  %field5 = getelementptr inbounds nuw { i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !69
  %entries6 = load i64, ptr %field5, align 8, !dbg !69
  %i7 = load i64, ptr %i, align 8, !dbg !69, !tbaa !9
  %tget = call i64 @__typed_list_get_8(i64 %entries6, i64 %i7), !dbg !69
  %task_id8 = load i64, ptr %task_id, align 8, !dbg !69, !tbaa !9
  %eq = icmp eq i64 %tget, %task_id8, !dbg !69
  %eq.i64 = zext i1 %eq to i64, !dbg !69
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !69
  br i1 %cond9, label %then, label %else, !dbg !69

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !70

then:                                             ; preds = %while.body
  ret i64 1, !dbg !71

else:                                             ; preds = %while.body
  br label %merge, !dbg !71

merge:                                            ; preds = %else
  %i10 = load i64, ptr %i, align 8, !dbg !72, !tbaa !9
  %add = add i64 %i10, 1, !dbg !72
  store i64 %add, ptr %i, align 8, !dbg !72, !tbaa !9
  br label %while.cond, !dbg !72
}

define i64 @BasicExecutor.__field_get_config(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !70
  %config = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %config, !dbg !70
}

define i64 @BasicExecutor.__field_set_config(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @BasicExecutor.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !70
  %name = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %name, !dbg !70
}

define i64 @BasicExecutor.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @BasicExecutor.__field_get_tasks(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !70
  %tasks = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %tasks, !dbg !70
}

define i64 @BasicExecutor.__field_set_tasks(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @BasicExecutor.__field_get_run_queue(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !70
  %run_queue = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %run_queue, !dbg !70
}

define i64 @BasicExecutor.__field_set_run_queue(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @BasicExecutor.__field_get_next_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !70
  %next_id = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %next_id, !dbg !70
}

define i64 @BasicExecutor.__field_set_next_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @BasicExecutor.__field_get_is_running(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !70
  %is_running = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %is_running, !dbg !70
}

define i64 @BasicExecutor.__field_set_is_running(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @BasicExecutor.__field_get_completed_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !70
  %completed_count = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %completed_count, !dbg !70
}

define i64 @BasicExecutor.__field_set_completed_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @BasicExecutor.__field_get_cancelled_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !70
  %cancelled_count = load i64, ptr %f.ptr, align 8, !dbg !70
  ret i64 %cancelled_count, !dbg !70
}

define i64 @BasicExecutor.__field_set_cancelled_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !70
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !70
  store i64 %1, ptr %f.ptr, align 8, !dbg !70
  ret i64 0, !dbg !70
}

define i64 @new_basic_executor(i64 %0) !dbg !73 {
entry:
  %config = alloca i64, align 8, !dbg !70
  store i64 %0, ptr %config, align 8, !dbg !70
  %config1 = load i64, ptr %config, align 8, !dbg !76, !tbaa !9
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !76
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !76
  %max_tasks = load i64, ptr %field, align 8, !dbg !76
  %config2 = load i64, ptr %config, align 8, !dbg !76, !tbaa !9
  %s.ptr3 = inttoptr i64 %config2 to ptr, !dbg !76
  %field4 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !76
  %name = load i64, ptr %field4, align 8, !dbg !76
  %call = call i64 @new_executor_config(i64 %max_tasks, i64 %name), !dbg !76
  %copied_config = alloca i64, align 8, !dbg !76
  store i64 %call, ptr %copied_config, align 8, !dbg !76
    #dbg_declare(ptr %copied_config, !75, !DIExpression(), !77)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !78
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !78
  store i64 %call, ptr %field5, align 8, !dbg !78
  %config6 = load i64, ptr %config, align 8, !dbg !78, !tbaa !9
  %s.ptr7 = inttoptr i64 %config6 to ptr, !dbg !78
  %field8 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !78
  %name9 = load i64, ptr %field8, align 8, !dbg !78
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !78
  store i64 %name9, ptr %field10, align 8, !dbg !78
  %call11 = call i64 @List.new(), !dbg !78
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !78
  store i64 %call11, ptr %field12, align 8, !dbg !78
  %call13 = call i64 @new_run_queue(), !dbg !78
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !78
  store i64 %call13, ptr %field14, align 8, !dbg !78
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !78
  store i64 1, ptr %field15, align 8, !dbg !78
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !78
  store i64 0, ptr %field16, align 8, !dbg !78
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !78
  store i64 0, ptr %field17, align 8, !dbg !78
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !78
  store i64 0, ptr %field18, align 8, !dbg !78
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !78
  ret i64 %struct.i64, !dbg !78
}

define i64 @new_basic_executor_named(i64 %0, i64 %1) !dbg !79 {
entry:
  %max_tasks = alloca i64, align 8, !dbg !78
  store i64 %0, ptr %max_tasks, align 8, !dbg !78
  %name = alloca i64, align 8, !dbg !78
  store i64 %1, ptr %name, align 8, !dbg !78
  %max_tasks1 = load i64, ptr %max_tasks, align 8, !dbg !82, !tbaa !9
  %name2 = load i64, ptr %name, align 8, !dbg !82, !tbaa !9
  %call = call i64 @new_executor_config(i64 %max_tasks1, i64 %name2), !dbg !82
  %config = alloca i64, align 8, !dbg !82
  store i64 %call, ptr %config, align 8, !dbg !82
    #dbg_declare(ptr %config, !81, !DIExpression(), !83)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !84
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !84
  store i64 %call, ptr %field, align 8, !dbg !84
  %name3 = load i64, ptr %name, align 8, !dbg !84, !tbaa !9
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !84
  store i64 %name3, ptr %field4, align 8, !dbg !84
  %call5 = call i64 @List.new(), !dbg !84
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !84
  store i64 %call5, ptr %field6, align 8, !dbg !84
  %call7 = call i64 @new_run_queue(), !dbg !84
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !84
  store i64 %call7, ptr %field8, align 8, !dbg !84
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !84
  store i64 1, ptr %field9, align 8, !dbg !84
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !84
  store i64 0, ptr %field10, align 8, !dbg !84
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !84
  store i64 0, ptr %field11, align 8, !dbg !84
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !84
  store i64 0, ptr %field12, align 8, !dbg !84
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !84
  ret i64 %struct.i64, !dbg !84
}

define internal i64 @executor_find_task_index(i64 %0, i64 %1) !dbg !85 {
entry:
  %exec = alloca i64, align 8, !dbg !84
  store i64 %0, ptr %exec, align 8, !dbg !84
  %search_task_id = alloca i64, align 8, !dbg !84
  store i64 %1, ptr %search_task_id, align 8, !dbg !84
  %i = alloca i64, align 8, !dbg !89
  store i64 0, ptr %i, align 8, !dbg !89, !tbaa !9
    #dbg_declare(ptr %i, !87, !DIExpression(), !90)
  %exec1 = load i64, ptr %exec, align 8, !dbg !91, !tbaa !9
  %s.ptr = inttoptr i64 %exec1 to ptr, !dbg !91
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !91
  %tasks = load i64, ptr %field, align 8, !dbg !91
  %call = call i64 @List.len(i64 %tasks), !dbg !91
  %len = alloca i64, align 8, !dbg !91
  store i64 %call, ptr %len, align 8, !dbg !91
    #dbg_declare(ptr %len, !88, !DIExpression(), !92)
  br label %while.cond, !dbg !93

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !93, !tbaa !9
  %lt = icmp slt i64 %i2, %call, !dbg !93
  %lt.i64 = zext i1 %lt to i64, !dbg !93
  %cond = trunc i64 %lt.i64 to i1, !dbg !93
  br i1 %cond, label %while.body, label %while.end, !dbg !93

while.body:                                       ; preds = %while.cond
  %exec3 = load i64, ptr %exec, align 8, !dbg !93, !tbaa !9
  %s.ptr4 = inttoptr i64 %exec3 to ptr, !dbg !93
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !93
  %tasks6 = load i64, ptr %field5, align 8, !dbg !93
  %i7 = load i64, ptr %i, align 8, !dbg !93, !tbaa !9
  %tget = call i64 @__typed_list_get_8(i64 %tasks6, i64 %i7), !dbg !93
  %call8 = call i64 @task_id(i64 %tget), !dbg !93
  %search_task_id9 = load i64, ptr %search_task_id, align 8, !dbg !93, !tbaa !9
  %eq = icmp eq i64 %call8, %search_task_id9, !dbg !93
  %eq.i64 = zext i1 %eq to i64, !dbg !93
  %cond10 = trunc i64 %eq.i64 to i1, !dbg !93
  br i1 %cond10, label %then, label %else, !dbg !93

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !94

then:                                             ; preds = %while.body
  %i11 = load i64, ptr %i, align 8, !dbg !95, !tbaa !9
  ret i64 %i11, !dbg !95

else:                                             ; preds = %while.body
  br label %merge, !dbg !95

merge:                                            ; preds = %else
  %i12 = load i64, ptr %i, align 8, !dbg !96, !tbaa !9
  %add = add i64 %i12, 1, !dbg !96
  store i64 %add, ptr %i, align 8, !dbg !96, !tbaa !9
  br label %while.cond, !dbg !96
}

declare i64 @task_id(i64)

define internal i64 @executor_replace_task(i64 %0, i64 %1, i64 %2) !dbg !97 {
entry:
  %exec = alloca i64, align 8, !dbg !94
  store i64 %0, ptr %exec, align 8, !dbg !94
  %index = alloca i64, align 8, !dbg !94
  store i64 %1, ptr %index, align 8, !dbg !94
  %updated = alloca i64, align 8, !dbg !94
  store i64 %2, ptr %updated, align 8, !dbg !94
  %new_tasks = alloca i64, align 8, !dbg !102
  %call = call i64 @List.new(), !dbg !102
  store i64 %call, ptr %new_tasks, align 8, !dbg !102, !tbaa !9
    #dbg_declare(ptr %new_tasks, !99, !DIExpression(), !103)
  %i = alloca i64, align 8, !dbg !104
  store i64 0, ptr %i, align 8, !dbg !104, !tbaa !9
    #dbg_declare(ptr %i, !100, !DIExpression(), !105)
  %exec1 = load i64, ptr %exec, align 8, !dbg !106, !tbaa !9
  %s.ptr = inttoptr i64 %exec1 to ptr, !dbg !106
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !106
  %tasks = load i64, ptr %field, align 8, !dbg !106
  %call2 = call i64 @List.len(i64 %tasks), !dbg !106
  %len = alloca i64, align 8, !dbg !106
  store i64 %call2, ptr %len, align 8, !dbg !106
    #dbg_declare(ptr %len, !101, !DIExpression(), !107)
  br label %while.cond, !dbg !108

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !108, !tbaa !9
  %lt = icmp slt i64 %i3, %call2, !dbg !108
  %lt.i64 = zext i1 %lt to i64, !dbg !108
  %cond = trunc i64 %lt.i64 to i1, !dbg !108
  br i1 %cond, label %while.body, label %while.end, !dbg !108

while.body:                                       ; preds = %while.cond
  %i4 = load i64, ptr %i, align 8, !dbg !108, !tbaa !9
  %index5 = load i64, ptr %index, align 8, !dbg !108, !tbaa !9
  %eq = icmp eq i64 %i4, %index5, !dbg !108
  %eq.i64 = zext i1 %eq to i64, !dbg !108
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !108
  br i1 %cond6, label %then, label %else, !dbg !108

while.end:                                        ; preds = %while.cond
  %new_tasks18 = load i64, ptr %new_tasks, align 8, !dbg !109, !tbaa !9
  %exec19 = load i64, ptr %exec, align 8, !dbg !109, !tbaa !9
  %s.ptr20 = inttoptr i64 %exec19 to ptr, !dbg !109
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 2, !dbg !109
  store i64 %new_tasks18, ptr %field21, align 8, !dbg !109
  ret i64 %new_tasks18, !dbg !109

then:                                             ; preds = %while.body
  %new_tasks7 = load i64, ptr %new_tasks, align 8, !dbg !108, !tbaa !9
  %updated8 = load i64, ptr %updated, align 8, !dbg !108, !tbaa !9
  %call9 = call i64 @List.push(i64 %new_tasks7, i64 %updated8), !dbg !108
  br label %merge, !dbg !108

else:                                             ; preds = %while.body
  %new_tasks10 = load i64, ptr %new_tasks, align 8, !dbg !108, !tbaa !9
  %exec11 = load i64, ptr %exec, align 8, !dbg !108, !tbaa !9
  %s.ptr12 = inttoptr i64 %exec11 to ptr, !dbg !108
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !108
  %tasks14 = load i64, ptr %field13, align 8, !dbg !108
  %i15 = load i64, ptr %i, align 8, !dbg !108, !tbaa !9
  %tget = call i64 @__typed_list_get_8(i64 %tasks14, i64 %i15), !dbg !108
  %call16 = call i64 @List.push(i64 %new_tasks10, i64 %tget), !dbg !108
  br label %merge, !dbg !108

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call9, %then ], [ %call16, %else ], !dbg !108
  %i17 = load i64, ptr %i, align 8, !dbg !110, !tbaa !9
  %add = add i64 %i17, 1, !dbg !110
  store i64 %add, ptr %i, align 8, !dbg !110, !tbaa !9
  br label %while.cond, !dbg !110
}

define internal i64 @executor_task_count_as_u64(i64 %0) !dbg !111 {
entry:
  %exec = alloca i64, align 8, !dbg !109
  store i64 %0, ptr %exec, align 8, !dbg !109
  %count = alloca i64, align 8, !dbg !116
  store i64 0, ptr %count, align 8, !dbg !116, !tbaa !9
    #dbg_declare(ptr %count, !113, !DIExpression(), !117)
  %i = alloca i64, align 8, !dbg !118
  store i64 0, ptr %i, align 8, !dbg !118, !tbaa !9
    #dbg_declare(ptr %i, !114, !DIExpression(), !119)
  %exec1 = load i64, ptr %exec, align 8, !dbg !120, !tbaa !9
  %s.ptr = inttoptr i64 %exec1 to ptr, !dbg !120
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !120
  %tasks = load i64, ptr %field, align 8, !dbg !120
  %call = call i64 @List.len(i64 %tasks), !dbg !120
  %len = alloca i64, align 8, !dbg !120
  store i64 %call, ptr %len, align 8, !dbg !120
    #dbg_declare(ptr %len, !115, !DIExpression(), !121)
  br label %while.cond, !dbg !122

while.cond:                                       ; preds = %while.body, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !122, !tbaa !9
  %lt = icmp slt i64 %i2, %call, !dbg !122
  %lt.i64 = zext i1 %lt to i64, !dbg !122
  %cond = trunc i64 %lt.i64 to i1, !dbg !122
  br i1 %cond, label %while.body, label %while.end, !dbg !122

while.body:                                       ; preds = %while.cond
  %count3 = load i64, ptr %count, align 8, !dbg !123, !tbaa !9
  %add = add i64 %count3, 1, !dbg !123
  store i64 %add, ptr %count, align 8, !dbg !123, !tbaa !9
  %i4 = load i64, ptr %i, align 8, !dbg !124, !tbaa !9
  %add5 = add i64 %i4, 1, !dbg !124
  store i64 %add5, ptr %i, align 8, !dbg !124, !tbaa !9
  br label %while.cond, !dbg !124

while.end:                                        ; preds = %while.cond
  %count6 = load i64, ptr %count, align 8, !dbg !125, !tbaa !9
  ret i64 %count6, !dbg !125
}

define internal i64 @executor_make_task(i64 %0, i64 %1, i64 %2) !dbg !126 {
entry:
  %id = alloca i64, align 8, !dbg !125
  store i64 %0, ptr %id, align 8, !dbg !125
  %poll_fn = alloca i64, align 8, !dbg !125
  store i64 %1, ptr %poll_fn, align 8, !dbg !125
  %task_data = alloca i64, align 8, !dbg !125
  store i64 %2, ptr %task_data, align 8, !dbg !125
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !127
  %id1 = load i64, ptr %id, align 8, !dbg !127, !tbaa !9
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !127
  store i64 %id1, ptr %field, align 8, !dbg !127
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !127
  store i64 0, ptr %field2, align 8, !dbg !127
  %poll_fn3 = load i64, ptr %poll_fn, align 8, !dbg !127, !tbaa !9
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !127
  store i64 %poll_fn3, ptr %field4, align 8, !dbg !127
  %task_data5 = load i64, ptr %task_data, align 8, !dbg !127, !tbaa !9
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !127
  store i64 %task_data5, ptr %field6, align 8, !dbg !127
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !127
  store i64 0, ptr %field7, align 8, !dbg !127
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !127
  ret i64 %struct.i64, !dbg !127
}

define i64 @executor_spawn(i64 %0, i64 %1, i64 %2) !dbg !128 {
entry:
  %exec = alloca i64, align 8, !dbg !127
  store i64 %0, ptr %exec, align 8, !dbg !127
  %poll_fn = alloca i64, align 8, !dbg !127
  store i64 %1, ptr %poll_fn, align 8, !dbg !127
  %task_data = alloca i64, align 8, !dbg !127
  store i64 %2, ptr %task_data, align 8, !dbg !127
  %exec1 = load i64, ptr %exec, align 8, !dbg !133, !tbaa !9
  %call = call i64 @executor_task_count_as_u64(i64 %exec1), !dbg !133
  %current_count = alloca i64, align 8, !dbg !133
  store i64 %call, ptr %current_count, align 8, !dbg !133
    #dbg_declare(ptr %current_count, !130, !DIExpression(), !134)
  %exec2 = load i64, ptr %exec, align 8, !dbg !133, !tbaa !9
  %s.ptr = inttoptr i64 %exec2 to ptr, !dbg !133
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !133
  %config = load i64, ptr %field, align 8, !dbg !133
  %s.ptr3 = inttoptr i64 %config to ptr, !dbg !133
  %field4 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !133
  %max_tasks = load i64, ptr %field4, align 8, !dbg !133
  %ge = icmp sge i64 %call, %max_tasks, !dbg !133
  %ge.i64 = zext i1 %ge to i64, !dbg !133
  %cond = trunc i64 %ge.i64 to i1, !dbg !133
  br i1 %cond, label %then, label %else, !dbg !133

then:                                             ; preds = %entry
  %TASK_ID_NONE = load i64, ptr @TASK_ID_NONE, align 8, !dbg !135, !tbaa !9
  ret i64 %TASK_ID_NONE, !dbg !135

else:                                             ; preds = %entry
  br label %merge, !dbg !135

merge:                                            ; preds = %else
  %exec5 = load i64, ptr %exec, align 8, !dbg !136, !tbaa !9
  %s.ptr6 = inttoptr i64 %exec5 to ptr, !dbg !136
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 4, !dbg !136
  %next_id = load i64, ptr %field7, align 8, !dbg !136
  %id = alloca i64, align 8, !dbg !136
  store i64 %next_id, ptr %id, align 8, !dbg !136
    #dbg_declare(ptr %id, !131, !DIExpression(), !137)
  %exec8 = load i64, ptr %exec, align 8, !dbg !138, !tbaa !9
  %s.ptr9 = inttoptr i64 %exec8 to ptr, !dbg !138
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 4, !dbg !138
  %next_id11 = load i64, ptr %field10, align 8, !dbg !138
  %add = add i64 %next_id11, 1, !dbg !138
  %exec12 = load i64, ptr %exec, align 8, !dbg !138, !tbaa !9
  %s.ptr13 = inttoptr i64 %exec12 to ptr, !dbg !138
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 4, !dbg !138
  store i64 %add, ptr %field14, align 8, !dbg !138
  %poll_fn15 = load i64, ptr %poll_fn, align 8, !dbg !139, !tbaa !9
  %task_data16 = load i64, ptr %task_data, align 8, !dbg !139, !tbaa !9
  %call17 = call i64 @executor_make_task(i64 %next_id, i64 %poll_fn15, i64 %task_data16), !dbg !139
  %task = alloca i64, align 8, !dbg !139
  store i64 %call17, ptr %task, align 8, !dbg !139
    #dbg_declare(ptr %task, !132, !DIExpression(), !140)
  %exec18 = load i64, ptr %exec, align 8, !dbg !139, !tbaa !9
  %s.ptr19 = inttoptr i64 %exec18 to ptr, !dbg !139
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 2, !dbg !139
  %tasks = load i64, ptr %field20, align 8, !dbg !139
  %call21 = call i64 @List.push(i64 %tasks, i64 %call17), !dbg !139
  %exec22 = load i64, ptr %exec, align 8, !dbg !139, !tbaa !9
  %s.ptr23 = inttoptr i64 %exec22 to ptr, !dbg !139
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 3, !dbg !139
  %run_queue = load i64, ptr %field24, align 8, !dbg !139
  %call25 = call i64 @run_queue_push(i64 %run_queue, i64 %next_id), !dbg !139
  ret i64 %next_id, !dbg !141
}

define i64 @executor_wake(i64 %0, i64 %1) !dbg !142 {
entry:
  %exec = alloca i64, align 8, !dbg !141
  store i64 %0, ptr %exec, align 8, !dbg !141
  %task_id = alloca i64, align 8, !dbg !141
  store i64 %1, ptr %task_id, align 8, !dbg !141
  %exec1 = load i64, ptr %exec, align 8, !dbg !146, !tbaa !9
  %task_id2 = load i64, ptr %task_id, align 8, !dbg !146, !tbaa !9
  %call = call i64 @executor_find_task_index(i64 %exec1, i64 %task_id2), !dbg !146
  %idx = alloca i64, align 8, !dbg !146
  store i64 %call, ptr %idx, align 8, !dbg !146
    #dbg_declare(ptr %idx, !144, !DIExpression(), !147)
  %lt = icmp slt i64 %call, 0, !dbg !146
  %lt.i64 = zext i1 %lt to i64, !dbg !146
  %cond = trunc i64 %lt.i64 to i1, !dbg !146
  br i1 %cond, label %then, label %else, !dbg !146

then:                                             ; preds = %entry
  ret i64 0, !dbg !148

else:                                             ; preds = %entry
  br label %merge, !dbg !148

merge:                                            ; preds = %else
  %exec3 = load i64, ptr %exec, align 8, !dbg !149, !tbaa !9
  %s.ptr = inttoptr i64 %exec3 to ptr, !dbg !149
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !149
  %tasks = load i64, ptr %field, align 8, !dbg !149
  %tget = call i64 @__typed_list_get_8(i64 %tasks, i64 %call), !dbg !149
  %task_ref = alloca i64, align 8, !dbg !149
  store i64 %tget, ptr %task_ref, align 8, !dbg !149
    #dbg_declare(ptr %task_ref, !145, !DIExpression(), !150)
  %call4 = call i64 @task_is_suspended(i64 %tget), !dbg !149
  %cond5 = trunc i64 %call4 to i1, !dbg !149
  br i1 %cond5, label %then6, label %else7, !dbg !149

then6:                                            ; preds = %merge
  %exec9 = load i64, ptr %exec, align 8, !dbg !149, !tbaa !9
  %s.ptr10 = inttoptr i64 %exec9 to ptr, !dbg !149
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 3, !dbg !149
  %run_queue = load i64, ptr %field11, align 8, !dbg !149
  %task_id12 = load i64, ptr %task_id, align 8, !dbg !149, !tbaa !9
  %call13 = call i64 @run_queue_contains(i64 %run_queue, i64 %task_id12), !dbg !149
  %not.cmp = icmp eq i64 %call13, 0, !dbg !149
  %not = zext i1 %not.cmp to i64, !dbg !149
  %cond14 = trunc i64 %not to i1, !dbg !149
  br i1 %cond14, label %then15, label %else16, !dbg !149

else7:                                            ; preds = %merge
  br label %merge8, !dbg !149

merge8:                                           ; preds = %else7, %merge17
  %ifval24 = phi i64 [ %ifval, %merge17 ], [ 0, %else7 ], !dbg !149
  ret i64 %ifval24, !dbg !149

then15:                                           ; preds = %then6
  %exec18 = load i64, ptr %exec, align 8, !dbg !149, !tbaa !9
  %s.ptr19 = inttoptr i64 %exec18 to ptr, !dbg !149
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 3, !dbg !149
  %run_queue21 = load i64, ptr %field20, align 8, !dbg !149
  %task_id22 = load i64, ptr %task_id, align 8, !dbg !149, !tbaa !9
  %call23 = call i64 @run_queue_push(i64 %run_queue21, i64 %task_id22), !dbg !149
  br label %merge17, !dbg !149

else16:                                           ; preds = %then6
  br label %merge17, !dbg !149

merge17:                                          ; preds = %else16, %then15
  %ifval = phi i64 [ %call23, %then15 ], [ 0, %else16 ], !dbg !149
  br label %merge8, !dbg !149
}

declare i64 @task_is_suspended(i64)

define i64 @executor_poll_once(i64 %0) !dbg !151 {
entry:
  %exec = alloca i64, align 8, !dbg !149
  store i64 %0, ptr %exec, align 8, !dbg !149
  %exec1 = load i64, ptr %exec, align 8, !dbg !158, !tbaa !9
  %s.ptr = inttoptr i64 %exec1 to ptr, !dbg !158
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !158
  %run_queue = load i64, ptr %field, align 8, !dbg !158
  %call = call i64 @run_queue_pop(i64 %run_queue), !dbg !158
  %task_id = alloca i64, align 8, !dbg !158
  store i64 %call, ptr %task_id, align 8, !dbg !158
    #dbg_declare(ptr %task_id, !153, !DIExpression(), !159)
  %eq = icmp eq i64 %call, 0, !dbg !158
  %eq.i64 = zext i1 %eq to i64, !dbg !158
  %cond = trunc i64 %eq.i64 to i1, !dbg !158
  br i1 %cond, label %then, label %else, !dbg !158

then:                                             ; preds = %entry
  ret i64 0, !dbg !160

else:                                             ; preds = %entry
  br label %merge, !dbg !160

merge:                                            ; preds = %else
  %exec2 = load i64, ptr %exec, align 8, !dbg !161, !tbaa !9
  %call3 = call i64 @executor_find_task_index(i64 %exec2, i64 %call), !dbg !161
  %idx = alloca i64, align 8, !dbg !161
  store i64 %call3, ptr %idx, align 8, !dbg !161
    #dbg_declare(ptr %idx, !154, !DIExpression(), !162)
  %lt = icmp slt i64 %call3, 0, !dbg !161
  %lt.i64 = zext i1 %lt to i64, !dbg !161
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !161
  br i1 %cond4, label %then5, label %else6, !dbg !161

then5:                                            ; preds = %merge
  ret i64 0, !dbg !163

else6:                                            ; preds = %merge
  br label %merge7, !dbg !163

merge7:                                           ; preds = %else6
  %task = alloca i64, align 8, !dbg !164
  %exec8 = load i64, ptr %exec, align 8, !dbg !164, !tbaa !9
  %s.ptr9 = inttoptr i64 %exec8 to ptr, !dbg !164
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !164
  %tasks = load i64, ptr %field10, align 8, !dbg !164
  %tget = call i64 @__typed_list_get_8(i64 %tasks, i64 %call3), !dbg !164
  store i64 %tget, ptr %task, align 8, !dbg !164, !tbaa !9
    #dbg_declare(ptr %task, !155, !DIExpression(), !165)
  %task11 = load i64, ptr %task, align 8, !dbg !164, !tbaa !9
  %ref = load ptr, ptr %task, align 8, !dbg !164, !tbaa !166
  %call12 = call i64 @task_state(ptr %ref), !dbg !164
  %call13 = call i64 @task_state_is_terminal(i64 %call12), !dbg !164
  %cond14 = trunc i64 %call13 to i1, !dbg !164
  br i1 %cond14, label %then15, label %else16, !dbg !164

then15:                                           ; preds = %merge7
  ret i64 %call, !dbg !168

else16:                                           ; preds = %merge7
  br label %merge17, !dbg !168

merge17:                                          ; preds = %else16
  %task18 = load i64, ptr %task, align 8, !dbg !168, !tbaa !9
  %ref19 = load ptr, ptr %task, align 8, !dbg !168, !tbaa !166
  %call20 = call i64 @task_set_state(ptr %ref19, i64 1), !dbg !168
  %WAKE_FN_NONE = load i64, ptr @WAKE_FN_NONE, align 8, !dbg !169, !tbaa !9
  %call21 = call i64 @new_waker(i64 %call, i64 0, i64 %WAKE_FN_NONE), !dbg !169
  %waker = alloca i64, align 8, !dbg !169
  store i64 %call21, ptr %waker, align 8, !dbg !169
    #dbg_declare(ptr %waker, !156, !DIExpression(), !170)
  %task22 = load i64, ptr %task, align 8, !dbg !171, !tbaa !9
  %ref23 = load ptr, ptr %task, align 8, !dbg !171, !tbaa !166
  %call24 = call i64 @mock_poll(ptr %ref23, i64 %call21), !dbg !171
  %result = alloca i64, align 8, !dbg !171
  store i64 %call24, ptr %result, align 8, !dbg !171
    #dbg_declare(ptr %result, !157, !DIExpression(), !172)
  %call25 = call i64 @poll_result_is_ready(i64 %call24), !dbg !171
  %cond26 = trunc i64 %call25 to i1, !dbg !171
  br i1 %cond26, label %then27, label %else28, !dbg !171

then27:                                           ; preds = %merge17
  %task30 = load i64, ptr %task, align 8, !dbg !171, !tbaa !9
  %ref31 = load ptr, ptr %task, align 8, !dbg !171, !tbaa !166
  %call32 = call i64 @poll_result_value(i64 %call24), !dbg !171
  %call33 = call i64 @task_set_result(ptr %ref31, i64 %call32), !dbg !171
  %exec34 = load i64, ptr %exec, align 8, !dbg !173, !tbaa !9
  %s.ptr35 = inttoptr i64 %exec34 to ptr, !dbg !173
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 6, !dbg !173
  %completed_count = load i64, ptr %field36, align 8, !dbg !173
  %add = add i64 %completed_count, 1, !dbg !173
  %exec37 = load i64, ptr %exec, align 8, !dbg !173, !tbaa !9
  %s.ptr38 = inttoptr i64 %exec37 to ptr, !dbg !173
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 6, !dbg !173
  store i64 %add, ptr %field39, align 8, !dbg !173
  br label %merge29, !dbg !173

else28:                                           ; preds = %merge17
  %task40 = load i64, ptr %task, align 8, !dbg !173, !tbaa !9
  %ref41 = load ptr, ptr %task, align 8, !dbg !173, !tbaa !166
  %call42 = call i64 @task_set_state(ptr %ref41, i64 2), !dbg !173
  %exec43 = load i64, ptr %exec, align 8, !dbg !173, !tbaa !9
  %s.ptr44 = inttoptr i64 %exec43 to ptr, !dbg !173
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 3, !dbg !173
  %run_queue46 = load i64, ptr %field45, align 8, !dbg !173
  %call47 = call i64 @run_queue_push(i64 %run_queue46, i64 %call), !dbg !173
  br label %merge29, !dbg !173

merge29:                                          ; preds = %else28, %then27
  %ifval = phi i64 [ %add, %then27 ], [ %call47, %else28 ], !dbg !173
  %exec48 = load i64, ptr %exec, align 8, !dbg !173, !tbaa !9
  %task49 = load i64, ptr %task, align 8, !dbg !173, !tbaa !9
  %call50 = call i64 @executor_replace_task(i64 %exec48, i64 %call3, i64 %task49), !dbg !173
  ret i64 %call, !dbg !174
}

declare i64 @task_state_is_terminal(i64)

declare i64 @task_state(i64)

declare i64 @task_set_state(i64, i64)

declare i64 @new_waker(i64, i64, i64)

declare i64 @mock_poll(i64, i64)

declare i64 @poll_result_is_ready(i64)

declare i64 @task_set_result(i64, i64)

declare i64 @poll_result_value(i64)

define i64 @executor_run_until_complete(i64 %0) !dbg !175 {
entry:
  %exec = alloca i64, align 8, !dbg !174
  store i64 %0, ptr %exec, align 8, !dbg !174
  %exec1 = load i64, ptr %exec, align 8, !dbg !184, !tbaa !9
  %s.ptr = inttoptr i64 %exec1 to ptr, !dbg !184
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !184
  store i64 1, ptr %field, align 8, !dbg !184
  %qi = alloca i64, align 8, !dbg !185
  store i64 0, ptr %qi, align 8, !dbg !185, !tbaa !9
    #dbg_declare(ptr %qi, !177, !DIExpression(), !186)
  %exec2 = load i64, ptr %exec, align 8, !dbg !187, !tbaa !9
  %s.ptr3 = inttoptr i64 %exec2 to ptr, !dbg !187
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !187
  %tasks = load i64, ptr %field4, align 8, !dbg !187
  %call = call i64 @List.len(i64 %tasks), !dbg !187
  %qlen = alloca i64, align 8, !dbg !187
  store i64 %call, ptr %qlen, align 8, !dbg !187
    #dbg_declare(ptr %qlen, !178, !DIExpression(), !188)
  br label %while.cond, !dbg !189

while.cond:                                       ; preds = %match.end, %entry
  %qi5 = load i64, ptr %qi, align 8, !dbg !189, !tbaa !9
  %lt = icmp slt i64 %qi5, %call, !dbg !189
  %lt.i64 = zext i1 %lt to i64, !dbg !189
  %cond = trunc i64 %lt.i64 to i1, !dbg !189
  br i1 %cond, label %while.body, label %while.end, !dbg !189

while.body:                                       ; preds = %while.cond
  %exec6 = load i64, ptr %exec, align 8, !dbg !190, !tbaa !9
  %s.ptr7 = inttoptr i64 %exec6 to ptr, !dbg !190
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 2, !dbg !190
  %tasks9 = load i64, ptr %field8, align 8, !dbg !190
  %qi10 = load i64, ptr %qi, align 8, !dbg !190, !tbaa !9
  %tget = call i64 @__typed_list_get_8(i64 %tasks9, i64 %qi10), !dbg !190
  %t = alloca i64, align 8, !dbg !190
  store i64 %tget, ptr %t, align 8, !dbg !190
    #dbg_declare(ptr %t, !179, !DIExpression(), !191)
  %call11 = call i64 @task_state(i64 %tget), !dbg !190
  %match.res = alloca i64, align 8, !dbg !190
  store i64 0, ptr %match.res, align 8, !dbg !190
  %tag = and i64 %call11, 255, !dbg !190
  %match.cmp = icmp eq i64 %tag, 0, !dbg !190
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !190

while.end:                                        ; preds = %while.cond
  %iterations = alloca i64, align 8, !dbg !192
  store i64 0, ptr %iterations, align 8, !dbg !192, !tbaa !9
    #dbg_declare(ptr %iterations, !181, !DIExpression(), !193)
  %done = alloca i64, align 8, !dbg !194
  store i64 0, ptr %done, align 8, !dbg !194, !tbaa !9
    #dbg_declare(ptr %done, !182, !DIExpression(), !195)
  br label %while.cond25, !dbg !196

match.end:                                        ; preds = %match.arm23, %merge
  %match.val = load i64, ptr %match.res, align 8, !dbg !197
  %qi24 = load i64, ptr %qi, align 8, !dbg !198, !tbaa !9
  %add = add i64 %qi24, 1, !dbg !198
  store i64 %add, ptr %qi, align 8, !dbg !198, !tbaa !9
  br label %while.cond, !dbg !198

match.arm:                                        ; preds = %while.body
  %call12 = call i64 @task_id(i64 %tget), !dbg !197
  %queued_task_id = alloca i64, align 8, !dbg !197
  store i64 %call12, ptr %queued_task_id, align 8, !dbg !197
    #dbg_declare(ptr %queued_task_id, !180, !DIExpression(), !199)
  %exec13 = load i64, ptr %exec, align 8, !dbg !197, !tbaa !9
  %s.ptr14 = inttoptr i64 %exec13 to ptr, !dbg !197
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 3, !dbg !197
  %run_queue = load i64, ptr %field15, align 8, !dbg !197
  %call16 = call i64 @run_queue_contains(i64 %run_queue, i64 %call12), !dbg !197
  %not.cmp = icmp eq i64 %call16, 0, !dbg !197
  %not = zext i1 %not.cmp to i64, !dbg !197
  %cond17 = trunc i64 %not to i1, !dbg !197
  br i1 %cond17, label %then, label %else, !dbg !197

match.next:                                       ; preds = %while.body
  br label %match.arm23, !dbg !197

then:                                             ; preds = %match.arm
  %exec18 = load i64, ptr %exec, align 8, !dbg !197, !tbaa !9
  %s.ptr19 = inttoptr i64 %exec18 to ptr, !dbg !197
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 3, !dbg !197
  %run_queue21 = load i64, ptr %field20, align 8, !dbg !197
  %call22 = call i64 @run_queue_push(i64 %run_queue21, i64 %call12), !dbg !197
  br label %merge, !dbg !197

else:                                             ; preds = %match.arm
  br label %merge, !dbg !197

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call22, %then ], [ 0, %else ], !dbg !197
  store i64 %ifval, ptr %match.res, align 8, !dbg !197
  br label %match.end, !dbg !197

match.arm23:                                      ; preds = %match.next
  br label %match.end, !dbg !197

while.cond25:                                     ; preds = %merge36, %while.end
  %done28 = load i64, ptr %done, align 8, !dbg !196, !tbaa !9
  %not.cmp29 = icmp eq i64 %done28, 0, !dbg !196
  %not30 = zext i1 %not.cmp29 to i64, !dbg !196
  %cond31 = trunc i64 %not30 to i1, !dbg !196
  br i1 %cond31, label %while.body26, label %while.end27, !dbg !196

while.body26:                                     ; preds = %while.cond25
  %iterations32 = load i64, ptr %iterations, align 8, !dbg !196, !tbaa !9
  %ge = icmp sge i64 %iterations32, 1000000, !dbg !196
  %ge.i64 = zext i1 %ge to i64, !dbg !196
  %cond33 = trunc i64 %ge.i64 to i1, !dbg !196
  br i1 %cond33, label %then34, label %else35, !dbg !196

while.end27:                                      ; preds = %while.cond25
  %exec57 = load i64, ptr %exec, align 8, !dbg !200, !tbaa !9
  %s.ptr58 = inttoptr i64 %exec57 to ptr, !dbg !200
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 5, !dbg !200
  store i64 0, ptr %field59, align 8, !dbg !200
  ret i64 0, !dbg !200

then34:                                           ; preds = %while.body26
  store i64 1, ptr %done, align 8, !dbg !201, !tbaa !9
  br label %merge36, !dbg !201

else35:                                           ; preds = %while.body26
  %exec37 = load i64, ptr %exec, align 8, !dbg !201, !tbaa !9
  %s.ptr38 = inttoptr i64 %exec37 to ptr, !dbg !201
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 3, !dbg !201
  %run_queue40 = load i64, ptr %field39, align 8, !dbg !201
  %call41 = call i64 @run_queue_is_empty(i64 %run_queue40), !dbg !201
  %cond42 = trunc i64 %call41 to i1, !dbg !201
  br i1 %cond42, label %then43, label %else44, !dbg !201

merge36:                                          ; preds = %merge45, %then34
  %ifval56 = phi i64 [ 1, %then34 ], [ %ifval55, %merge45 ], !dbg !202
  br label %while.cond25, !dbg !202

then43:                                           ; preds = %else35
  store i64 1, ptr %done, align 8, !dbg !203, !tbaa !9
  br label %merge45, !dbg !203

else44:                                           ; preds = %else35
  %exec46 = load i64, ptr %exec, align 8, !dbg !204, !tbaa !9
  %call47 = call i64 @executor_poll_once(i64 %exec46), !dbg !204
  %polled_id = alloca i64, align 8, !dbg !204
  store i64 %call47, ptr %polled_id, align 8, !dbg !204
    #dbg_declare(ptr %polled_id, !183, !DIExpression(), !205)
  %eq = icmp eq i64 %call47, 0, !dbg !204
  %eq.i64 = zext i1 %eq to i64, !dbg !204
  %cond48 = trunc i64 %eq.i64 to i1, !dbg !204
  br i1 %cond48, label %then49, label %else50, !dbg !204

merge45:                                          ; preds = %merge51, %then43
  %ifval55 = phi i64 [ 1, %then43 ], [ %add54, %merge51 ], !dbg !202
  br label %merge36, !dbg !202

then49:                                           ; preds = %else44
  store i64 1, ptr %done, align 8, !dbg !206, !tbaa !9
  br label %merge51, !dbg !206

else50:                                           ; preds = %else44
  br label %merge51, !dbg !206

merge51:                                          ; preds = %else50, %then49
  %ifval52 = phi i64 [ 1, %then49 ], [ 0, %else50 ], !dbg !206
  %iterations53 = load i64, ptr %iterations, align 8, !dbg !202, !tbaa !9
  %add54 = add i64 %iterations53, 1, !dbg !202
  store i64 %add54, ptr %iterations, align 8, !dbg !202, !tbaa !9
  br label %merge45, !dbg !202
}

define i64 @executor_task_count(i64 %0) !dbg !207 {
entry:
  %exec = alloca i64, align 8, !dbg !200
  store i64 %0, ptr %exec, align 8, !dbg !200
  %exec1 = load i64, ptr %exec, align 8, !dbg !208, !tbaa !9
  %call = call i64 @executor_task_count_as_u64(i64 %exec1), !dbg !208
  ret i64 %call, !dbg !208
}

define i64 @executor_completed_count(i64 %0) !dbg !209 {
entry:
  %exec = alloca i64, align 8, !dbg !208
  store i64 %0, ptr %exec, align 8, !dbg !208
  %exec1 = load i64, ptr %exec, align 8, !dbg !210, !tbaa !9
  %s.ptr = inttoptr i64 %exec1 to ptr, !dbg !210
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !210
  %completed_count = load i64, ptr %field, align 8, !dbg !210
  ret i64 %completed_count, !dbg !210
}

define i64 @executor_cancelled_count(i64 %0) !dbg !211 {
entry:
  %exec = alloca i64, align 8, !dbg !210
  store i64 %0, ptr %exec, align 8, !dbg !210
  %exec1 = load i64, ptr %exec, align 8, !dbg !212, !tbaa !9
  %s.ptr = inttoptr i64 %exec1 to ptr, !dbg !212
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !212
  %cancelled_count = load i64, ptr %field, align 8, !dbg !212
  ret i64 %cancelled_count, !dbg !212
}

define i64 @executor_pending_count(i64 %0) !dbg !213 {
entry:
  %exec = alloca i64, align 8, !dbg !212
  store i64 %0, ptr %exec, align 8, !dbg !212
  %count = alloca i64, align 8, !dbg !218
  store i64 0, ptr %count, align 8, !dbg !218, !tbaa !9
    #dbg_declare(ptr %count, !215, !DIExpression(), !219)
  %i = alloca i64, align 8, !dbg !220
  store i64 0, ptr %i, align 8, !dbg !220, !tbaa !9
    #dbg_declare(ptr %i, !216, !DIExpression(), !221)
  %exec1 = load i64, ptr %exec, align 8, !dbg !222, !tbaa !9
  %s.ptr = inttoptr i64 %exec1 to ptr, !dbg !222
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !222
  %tasks = load i64, ptr %field, align 8, !dbg !222
  %call = call i64 @List.len(i64 %tasks), !dbg !222
  %len = alloca i64, align 8, !dbg !222
  store i64 %call, ptr %len, align 8, !dbg !222
    #dbg_declare(ptr %len, !217, !DIExpression(), !223)
  br label %while.cond, !dbg !224

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !224, !tbaa !9
  %lt = icmp slt i64 %i2, %call, !dbg !224
  %lt.i64 = zext i1 %lt to i64, !dbg !224
  %cond = trunc i64 %lt.i64 to i1, !dbg !224
  br i1 %cond, label %while.body, label %while.end, !dbg !224

while.body:                                       ; preds = %while.cond
  %exec3 = load i64, ptr %exec, align 8, !dbg !224, !tbaa !9
  %s.ptr4 = inttoptr i64 %exec3 to ptr, !dbg !224
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !224
  %tasks6 = load i64, ptr %field5, align 8, !dbg !224
  %i7 = load i64, ptr %i, align 8, !dbg !224, !tbaa !9
  %tget = call i64 @__typed_list_get_8(i64 %tasks6, i64 %i7), !dbg !224
  %call8 = call i64 @task_is_pending(i64 %tget), !dbg !224
  %cond9 = trunc i64 %call8 to i1, !dbg !224
  br i1 %cond9, label %then, label %else, !dbg !224

while.end:                                        ; preds = %while.cond
  %count13 = load i64, ptr %count, align 8, !dbg !225, !tbaa !9
  ret i64 %count13, !dbg !225

then:                                             ; preds = %while.body
  %count10 = load i64, ptr %count, align 8, !dbg !226, !tbaa !9
  %add = add i64 %count10, 1, !dbg !226
  store i64 %add, ptr %count, align 8, !dbg !226, !tbaa !9
  br label %merge, !dbg !226

else:                                             ; preds = %while.body
  br label %merge, !dbg !226

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !226
  %i11 = load i64, ptr %i, align 8, !dbg !227, !tbaa !9
  %add12 = add i64 %i11, 1, !dbg !227
  store i64 %add12, ptr %i, align 8, !dbg !227, !tbaa !9
  br label %while.cond, !dbg !227
}

declare i64 @task_is_pending(i64)

define i64 @executor_is_idle(i64 %0) !dbg !228 {
entry:
  %exec = alloca i64, align 8, !dbg !225
  store i64 %0, ptr %exec, align 8, !dbg !225
  %exec1 = load i64, ptr %exec, align 8, !dbg !225, !tbaa !9
  %s.ptr = inttoptr i64 %exec1 to ptr, !dbg !225
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !225
  %run_queue = load i64, ptr %field, align 8, !dbg !225
  %call = call i64 @run_queue_is_empty(i64 %run_queue), !dbg !225
  %not.cmp = icmp eq i64 %call, 0, !dbg !225
  %not = zext i1 %not.cmp to i64, !dbg !225
  %cond = trunc i64 %not to i1, !dbg !225
  br i1 %cond, label %then, label %else, !dbg !225

then:                                             ; preds = %entry
  ret i64 0, !dbg !232

else:                                             ; preds = %entry
  br label %merge, !dbg !232

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !233
  store i64 0, ptr %i, align 8, !dbg !233, !tbaa !9
    #dbg_declare(ptr %i, !230, !DIExpression(), !234)
  %exec2 = load i64, ptr %exec, align 8, !dbg !235, !tbaa !9
  %s.ptr3 = inttoptr i64 %exec2 to ptr, !dbg !235
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !235
  %tasks = load i64, ptr %field4, align 8, !dbg !235
  %call5 = call i64 @List.len(i64 %tasks), !dbg !235
  %len = alloca i64, align 8, !dbg !235
  store i64 %call5, ptr %len, align 8, !dbg !235
    #dbg_declare(ptr %len, !231, !DIExpression(), !236)
  br label %while.cond, !dbg !237

while.cond:                                       ; preds = %merge17, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !237, !tbaa !9
  %lt = icmp slt i64 %i6, %call5, !dbg !237
  %lt.i64 = zext i1 %lt to i64, !dbg !237
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !237
  br i1 %cond7, label %while.body, label %while.end, !dbg !237

while.body:                                       ; preds = %while.cond
  %exec8 = load i64, ptr %exec, align 8, !dbg !237, !tbaa !9
  %s.ptr9 = inttoptr i64 %exec8 to ptr, !dbg !237
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !237
  %tasks11 = load i64, ptr %field10, align 8, !dbg !237
  %i12 = load i64, ptr %i, align 8, !dbg !237, !tbaa !9
  %tget = call i64 @__typed_list_get_8(i64 %tasks11, i64 %i12), !dbg !237
  %call13 = call i64 @task_is_pending(i64 %tget), !dbg !237
  %cond14 = trunc i64 %call13 to i1, !dbg !237
  br i1 %cond14, label %then15, label %else16, !dbg !237

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !238

then15:                                           ; preds = %while.body
  ret i64 0, !dbg !239

else16:                                           ; preds = %while.body
  br label %merge17, !dbg !239

merge17:                                          ; preds = %else16
  %i18 = load i64, ptr %i, align 8, !dbg !240, !tbaa !9
  %add = add i64 %i18, 1, !dbg !240
  store i64 %add, ptr %i, align 8, !dbg !240, !tbaa !9
  br label %while.cond, !dbg !240
}

define i64 @executor_all_complete(i64 %0) !dbg !241 {
entry:
  %exec = alloca i64, align 8, !dbg !238
  store i64 %0, ptr %exec, align 8, !dbg !238
  %exec1 = load i64, ptr %exec, align 8, !dbg !245, !tbaa !9
  %s.ptr = inttoptr i64 %exec1 to ptr, !dbg !245
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !245
  %tasks = load i64, ptr %field, align 8, !dbg !245
  %call = call i64 @List.len(i64 %tasks), !dbg !245
  %len = alloca i64, align 8, !dbg !245
  store i64 %call, ptr %len, align 8, !dbg !245
    #dbg_declare(ptr %len, !243, !DIExpression(), !246)
  %eq = icmp eq i64 %call, 0, !dbg !245
  %eq.i64 = zext i1 %eq to i64, !dbg !245
  %cond = trunc i64 %eq.i64 to i1, !dbg !245
  br i1 %cond, label %then, label %else, !dbg !245

then:                                             ; preds = %entry
  ret i64 1, !dbg !247

else:                                             ; preds = %entry
  br label %merge, !dbg !247

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !248
  store i64 0, ptr %i, align 8, !dbg !248, !tbaa !9
    #dbg_declare(ptr %i, !244, !DIExpression(), !249)
  br label %while.cond, !dbg !250

while.cond:                                       ; preds = %merge13, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !250, !tbaa !9
  %lt = icmp slt i64 %i2, %call, !dbg !250
  %lt.i64 = zext i1 %lt to i64, !dbg !250
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !250
  br i1 %cond3, label %while.body, label %while.end, !dbg !250

while.body:                                       ; preds = %while.cond
  %exec4 = load i64, ptr %exec, align 8, !dbg !250, !tbaa !9
  %s.ptr5 = inttoptr i64 %exec4 to ptr, !dbg !250
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !250
  %tasks7 = load i64, ptr %field6, align 8, !dbg !250
  %i8 = load i64, ptr %i, align 8, !dbg !250, !tbaa !9
  %tget = call i64 @__typed_list_get_8(i64 %tasks7, i64 %i8), !dbg !250
  %call9 = call i64 @task_is_pending(i64 %tget), !dbg !250
  %cond10 = trunc i64 %call9 to i1, !dbg !250
  br i1 %cond10, label %then11, label %else12, !dbg !250

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !251

then11:                                           ; preds = %while.body
  ret i64 0, !dbg !252

else12:                                           ; preds = %while.body
  br label %merge13, !dbg !252

merge13:                                          ; preds = %else12
  %i14 = load i64, ptr %i, align 8, !dbg !253, !tbaa !9
  %add = add i64 %i14, 1, !dbg !253
  store i64 %add, ptr %i, align 8, !dbg !253, !tbaa !9
  br label %while.cond, !dbg !253
}

define i64 @executor_has_task(i64 %0, i64 %1) !dbg !254 {
entry:
  %exec = alloca i64, align 8, !dbg !251
  store i64 %0, ptr %exec, align 8, !dbg !251
  %task_id = alloca i64, align 8, !dbg !251
  store i64 %1, ptr %task_id, align 8, !dbg !251
  %exec1 = load i64, ptr %exec, align 8, !dbg !255, !tbaa !9
  %task_id2 = load i64, ptr %task_id, align 8, !dbg !255, !tbaa !9
  %call = call i64 @executor_find_task_index(i64 %exec1, i64 %task_id2), !dbg !255
  %ge = icmp sge i64 %call, 0, !dbg !255
  %ge.i64 = zext i1 %ge to i64, !dbg !255
  ret i64 %ge.i64, !dbg !255
}

define i64 @executor_get_task_result(i64 %0, i64 %1) !dbg !256 {
entry:
  %exec = alloca i64, align 8, !dbg !255
  store i64 %0, ptr %exec, align 8, !dbg !255
  %task_id = alloca i64, align 8, !dbg !255
  store i64 %1, ptr %task_id, align 8, !dbg !255
  %exec1 = load i64, ptr %exec, align 8, !dbg !260, !tbaa !9
  %task_id2 = load i64, ptr %task_id, align 8, !dbg !260, !tbaa !9
  %call = call i64 @executor_find_task_index(i64 %exec1, i64 %task_id2), !dbg !260
  %idx = alloca i64, align 8, !dbg !260
  store i64 %call, ptr %idx, align 8, !dbg !260
    #dbg_declare(ptr %idx, !258, !DIExpression(), !261)
  %lt = icmp slt i64 %call, 0, !dbg !260
  %lt.i64 = zext i1 %lt to i64, !dbg !260
  %cond = trunc i64 %lt.i64 to i1, !dbg !260
  br i1 %cond, label %then, label %else, !dbg !260

then:                                             ; preds = %entry
  ret i64 0, !dbg !262

else:                                             ; preds = %entry
  br label %merge, !dbg !262

merge:                                            ; preds = %else
  %exec3 = load i64, ptr %exec, align 8, !dbg !263, !tbaa !9
  %s.ptr = inttoptr i64 %exec3 to ptr, !dbg !263
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !263
  %tasks = load i64, ptr %field, align 8, !dbg !263
  %tget = call i64 @__typed_list_get_8(i64 %tasks, i64 %call), !dbg !263
  %task_ref = alloca i64, align 8, !dbg !263
  store i64 %tget, ptr %task_ref, align 8, !dbg !263
    #dbg_declare(ptr %task_ref, !259, !DIExpression(), !264)
  %call4 = call i64 @task_is_complete(i64 %tget), !dbg !263
  %cond5 = trunc i64 %call4 to i1, !dbg !263
  br i1 %cond5, label %then6, label %else7, !dbg !263

then6:                                            ; preds = %merge
  %call9 = call i64 @task_get_result(i64 %tget), !dbg !265
  ret i64 %call9, !dbg !265

else7:                                            ; preds = %merge
  br label %merge8, !dbg !265

merge8:                                           ; preds = %else7
  ret i64 0, !dbg !266
}

declare i64 @task_is_complete(i64)

declare i64 @task_get_result(i64)

define i64 @executor_get_task_state(i64 %0, i64 %1) !dbg !267 {
entry:
  %exec = alloca i64, align 8, !dbg !266
  store i64 %0, ptr %exec, align 8, !dbg !266
  %task_id = alloca i64, align 8, !dbg !266
  store i64 %1, ptr %task_id, align 8, !dbg !266
  %exec1 = load i64, ptr %exec, align 8, !dbg !270, !tbaa !9
  %task_id2 = load i64, ptr %task_id, align 8, !dbg !270, !tbaa !9
  %call = call i64 @executor_find_task_index(i64 %exec1, i64 %task_id2), !dbg !270
  %idx = alloca i64, align 8, !dbg !270
  store i64 %call, ptr %idx, align 8, !dbg !270
    #dbg_declare(ptr %idx, !269, !DIExpression(), !271)
  %lt = icmp slt i64 %call, 0, !dbg !270
  %lt.i64 = zext i1 %lt to i64, !dbg !270
  %cond = trunc i64 %lt.i64 to i1, !dbg !270
  br i1 %cond, label %then, label %else, !dbg !270

then:                                             ; preds = %entry
  ret i64 4, !dbg !272

else:                                             ; preds = %entry
  br label %merge, !dbg !272

merge:                                            ; preds = %else
  %exec3 = load i64, ptr %exec, align 8, !dbg !273, !tbaa !9
  %s.ptr = inttoptr i64 %exec3 to ptr, !dbg !273
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !273
  %tasks = load i64, ptr %field, align 8, !dbg !273
  %tget = call i64 @__typed_list_get_8(i64 %tasks, i64 %call), !dbg !273
  %call4 = call i64 @task_state(i64 %tget), !dbg !273
  ret i64 %call4, !dbg !273
}

define i64 @executor_cancel_task(i64 %0, i64 %1) !dbg !274 {
entry:
  %exec = alloca i64, align 8, !dbg !273
  store i64 %0, ptr %exec, align 8, !dbg !273
  %task_id = alloca i64, align 8, !dbg !273
  store i64 %1, ptr %task_id, align 8, !dbg !273
  %exec1 = load i64, ptr %exec, align 8, !dbg !278, !tbaa !9
  %task_id2 = load i64, ptr %task_id, align 8, !dbg !278, !tbaa !9
  %call = call i64 @executor_find_task_index(i64 %exec1, i64 %task_id2), !dbg !278
  %idx = alloca i64, align 8, !dbg !278
  store i64 %call, ptr %idx, align 8, !dbg !278
    #dbg_declare(ptr %idx, !276, !DIExpression(), !279)
  %lt = icmp slt i64 %call, 0, !dbg !278
  %lt.i64 = zext i1 %lt to i64, !dbg !278
  %cond = trunc i64 %lt.i64 to i1, !dbg !278
  br i1 %cond, label %then, label %else, !dbg !278

then:                                             ; preds = %entry
  ret i64 0, !dbg !280

else:                                             ; preds = %entry
  br label %merge, !dbg !280

merge:                                            ; preds = %else
  %task = alloca i64, align 8, !dbg !281
  %exec3 = load i64, ptr %exec, align 8, !dbg !281, !tbaa !9
  %s.ptr = inttoptr i64 %exec3 to ptr, !dbg !281
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !281
  %tasks = load i64, ptr %field, align 8, !dbg !281
  %tget = call i64 @__typed_list_get_8(i64 %tasks, i64 %call), !dbg !281
  store i64 %tget, ptr %task, align 8, !dbg !281, !tbaa !9
    #dbg_declare(ptr %task, !277, !DIExpression(), !282)
  %task4 = load i64, ptr %task, align 8, !dbg !281, !tbaa !9
  %ref = load ptr, ptr %task, align 8, !dbg !281, !tbaa !166
  %call5 = call i64 @Task.__field_get_state(ptr %ref), !dbg !281
  %call6 = call i64 @task_state_is_terminal(i64 %call5), !dbg !281
  %cond7 = trunc i64 %call6 to i1, !dbg !281
  br i1 %cond7, label %then8, label %else9, !dbg !281

then8:                                            ; preds = %merge
  ret i64 0, !dbg !283

else9:                                            ; preds = %merge
  br label %merge10, !dbg !283

merge10:                                          ; preds = %else9
  %task11 = load i64, ptr %task, align 8, !dbg !283, !tbaa !9
  %ref12 = load ptr, ptr %task, align 8, !dbg !283, !tbaa !166
  %call13 = call i64 @task_cancel(ptr %ref12), !dbg !283
  %exec14 = load i64, ptr %exec, align 8, !dbg !283, !tbaa !9
  %task15 = load i64, ptr %task, align 8, !dbg !283, !tbaa !9
  %call16 = call i64 @executor_replace_task(i64 %exec14, i64 %call, i64 %task15), !dbg !283
  %exec17 = load i64, ptr %exec, align 8, !dbg !284, !tbaa !9
  %s.ptr18 = inttoptr i64 %exec17 to ptr, !dbg !284
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 7, !dbg !284
  %cancelled_count = load i64, ptr %field19, align 8, !dbg !284
  %add = add i64 %cancelled_count, 1, !dbg !284
  %exec20 = load i64, ptr %exec, align 8, !dbg !284, !tbaa !9
  %s.ptr21 = inttoptr i64 %exec20 to ptr, !dbg !284
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 7, !dbg !284
  store i64 %add, ptr %field22, align 8, !dbg !284
  ret i64 1, !dbg !285
}

declare i64 @Task.__field_get_state(i64)

declare i64 @task_cancel(i64)

define i64 @executor_cancel_all(i64 %0) !dbg !286 {
entry:
  %exec = alloca i64, align 8, !dbg !285
  store i64 %0, ptr %exec, align 8, !dbg !285
  %new_tasks = alloca i64, align 8, !dbg !292
  %call = call i64 @List.new(), !dbg !292
  store i64 %call, ptr %new_tasks, align 8, !dbg !292, !tbaa !9
    #dbg_declare(ptr %new_tasks, !288, !DIExpression(), !293)
  %i = alloca i64, align 8, !dbg !294
  store i64 0, ptr %i, align 8, !dbg !294, !tbaa !9
    #dbg_declare(ptr %i, !289, !DIExpression(), !295)
  %exec1 = load i64, ptr %exec, align 8, !dbg !296, !tbaa !9
  %s.ptr = inttoptr i64 %exec1 to ptr, !dbg !296
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !296
  %tasks = load i64, ptr %field, align 8, !dbg !296
  %call2 = call i64 @List.len(i64 %tasks), !dbg !296
  %len = alloca i64, align 8, !dbg !296
  store i64 %call2, ptr %len, align 8, !dbg !296
    #dbg_declare(ptr %len, !290, !DIExpression(), !297)
  br label %while.cond, !dbg !298

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !298, !tbaa !9
  %lt = icmp slt i64 %i3, %call2, !dbg !298
  %lt.i64 = zext i1 %lt to i64, !dbg !298
  %cond = trunc i64 %lt.i64 to i1, !dbg !298
  br i1 %cond, label %while.body, label %while.end, !dbg !298

while.body:                                       ; preds = %while.cond
  %task = alloca i64, align 8, !dbg !299
  %exec4 = load i64, ptr %exec, align 8, !dbg !299, !tbaa !9
  %s.ptr5 = inttoptr i64 %exec4 to ptr, !dbg !299
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !299
  %tasks7 = load i64, ptr %field6, align 8, !dbg !299
  %i8 = load i64, ptr %i, align 8, !dbg !299, !tbaa !9
  %tget = call i64 @__typed_list_get_8(i64 %tasks7, i64 %i8), !dbg !299
  store i64 %tget, ptr %task, align 8, !dbg !299, !tbaa !9
    #dbg_declare(ptr %task, !291, !DIExpression(), !300)
  %task9 = load i64, ptr %task, align 8, !dbg !299, !tbaa !9
  %ref = load ptr, ptr %task, align 8, !dbg !299, !tbaa !166
  %call10 = call i64 @task_is_pending(ptr %ref), !dbg !299
  %cond11 = trunc i64 %call10 to i1, !dbg !299
  br i1 %cond11, label %then, label %else, !dbg !299

while.end:                                        ; preds = %while.cond
  %new_tasks26 = load i64, ptr %new_tasks, align 8, !dbg !301, !tbaa !9
  %exec27 = load i64, ptr %exec, align 8, !dbg !301, !tbaa !9
  %s.ptr28 = inttoptr i64 %exec27 to ptr, !dbg !301
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 2, !dbg !301
  store i64 %new_tasks26, ptr %field29, align 8, !dbg !301
  %exec30 = load i64, ptr %exec, align 8, !dbg !301, !tbaa !9
  %s.ptr31 = inttoptr i64 %exec30 to ptr, !dbg !301
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 3, !dbg !301
  %run_queue = load i64, ptr %field32, align 8, !dbg !301
  %call33 = call i64 @run_queue_clear(i64 %run_queue), !dbg !301
  ret i64 %call33, !dbg !301

then:                                             ; preds = %while.body
  %task12 = load i64, ptr %task, align 8, !dbg !299, !tbaa !9
  %ref13 = load ptr, ptr %task, align 8, !dbg !299, !tbaa !166
  %call14 = call i64 @task_cancel(ptr %ref13), !dbg !299
  %exec15 = load i64, ptr %exec, align 8, !dbg !302, !tbaa !9
  %s.ptr16 = inttoptr i64 %exec15 to ptr, !dbg !302
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 7, !dbg !302
  %cancelled_count = load i64, ptr %field17, align 8, !dbg !302
  %add = add i64 %cancelled_count, 1, !dbg !302
  %exec18 = load i64, ptr %exec, align 8, !dbg !302, !tbaa !9
  %s.ptr19 = inttoptr i64 %exec18 to ptr, !dbg !302
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 7, !dbg !302
  store i64 %add, ptr %field20, align 8, !dbg !302
  br label %merge, !dbg !302

else:                                             ; preds = %while.body
  br label %merge, !dbg !302

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !302
  %new_tasks21 = load i64, ptr %new_tasks, align 8, !dbg !302, !tbaa !9
  %task22 = load i64, ptr %task, align 8, !dbg !302, !tbaa !9
  %call23 = call i64 @List.push(i64 %new_tasks21, i64 %task22), !dbg !302
  %i24 = load i64, ptr %i, align 8, !dbg !303, !tbaa !9
  %add25 = add i64 %i24, 1, !dbg !303
  store i64 %add25, ptr %i, align 8, !dbg !303, !tbaa !9
  br label %while.cond, !dbg !303
}

define i64 @executor_summary(i64 %0) !dbg !304 {
entry:
  %exec = alloca i64, align 8, !dbg !301
  store i64 %0, ptr %exec, align 8, !dbg !301
  %exec1 = load i64, ptr %exec, align 8, !dbg !310, !tbaa !9
  %call = call i64 @executor_task_count(i64 %exec1), !dbg !310
  %total = alloca i64, align 8, !dbg !310
  store i64 %call, ptr %total, align 8, !dbg !310
    #dbg_declare(ptr %total, !306, !DIExpression(), !311)
  %exec2 = load i64, ptr %exec, align 8, !dbg !312, !tbaa !9
  %call3 = call i64 @executor_pending_count(i64 %exec2), !dbg !312
  %pending = alloca i64, align 8, !dbg !312
  store i64 %call3, ptr %pending, align 8, !dbg !312
    #dbg_declare(ptr %pending, !307, !DIExpression(), !313)
  %exec4 = load i64, ptr %exec, align 8, !dbg !314, !tbaa !9
  %s.ptr = inttoptr i64 %exec4 to ptr, !dbg !314
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !314
  %run_queue = load i64, ptr %field, align 8, !dbg !314
  %call5 = call i64 @run_queue_len(i64 %run_queue), !dbg !314
  %qlen = alloca i64, align 8, !dbg !314
  store i64 %call5, ptr %qlen, align 8, !dbg !314
    #dbg_declare(ptr %qlen, !308, !DIExpression(), !315)
  %exec6 = load i64, ptr %exec, align 8, !dbg !316, !tbaa !9
  %s.ptr7 = inttoptr i64 %exec6 to ptr, !dbg !316
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 6, !dbg !316
  %completed_count = load i64, ptr %field8, align 8, !dbg !316
  %completed = alloca i64, align 8, !dbg !316
  store i64 %completed_count, ptr %completed, align 8, !dbg !316
    #dbg_declare(ptr %completed, !309, !DIExpression(), !317)
  %istr = call i64 @__vela_i64_to_string(i64 %call), !dbg !318
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %istr), !dbg !318
  %concat9 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !318
  %istr10 = call i64 @__vela_i64_to_string(i64 %call3), !dbg !318
  %concat11 = call i64 @__vela_string_concat(i64 %concat9, i64 %istr10), !dbg !318
  %concat12 = call i64 @__vela_string_concat(i64 %concat11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !318
  %istr13 = call i64 @__vela_i64_to_string(i64 %call5), !dbg !318
  %concat14 = call i64 @__vela_string_concat(i64 %concat12, i64 %istr13), !dbg !318
  %concat15 = call i64 @__vela_string_concat(i64 %concat14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !318
  %istr16 = call i64 @__vela_i64_to_string(i64 %completed_count), !dbg !318
  %concat17 = call i64 @__vela_string_concat(i64 %concat15, i64 %istr16), !dbg !318
  %concat18 = call i64 @__vela_string_concat(i64 %concat17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !318
  ret i64 %concat18, !dbg !318
}

define i64 @executor_run_queue_len(i64 %0) !dbg !319 {
entry:
  %exec = alloca i64, align 8, !dbg !318
  store i64 %0, ptr %exec, align 8, !dbg !318
  %exec1 = load i64, ptr %exec, align 8, !dbg !320, !tbaa !9
  %s.ptr = inttoptr i64 %exec1 to ptr, !dbg !320
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !320
  %run_queue = load i64, ptr %field, align 8, !dbg !320
  %call = call i64 @run_queue_len(i64 %run_queue), !dbg !320
  ret i64 %call, !dbg !320
}

define i64 @BasicExecutor.spawn(i64 %0, i64 %1, i64 %2) !dbg !321 {
entry:
  %self = alloca i64, align 8, !dbg !320
  store i64 %0, ptr %self, align 8, !dbg !320
  %poll_fn = alloca i64, align 8, !dbg !320
  store i64 %1, ptr %poll_fn, align 8, !dbg !320
  %task_data = alloca i64, align 8, !dbg !320
  store i64 %2, ptr %task_data, align 8, !dbg !320
  %self1 = load i64, ptr %self, align 8, !dbg !322, !tbaa !9
  %poll_fn2 = load i64, ptr %poll_fn, align 8, !dbg !322, !tbaa !9
  %task_data3 = load i64, ptr %task_data, align 8, !dbg !322, !tbaa !9
  %call = call i64 @executor_spawn(i64 %self1, i64 %poll_fn2, i64 %task_data3), !dbg !322
  ret i64 %call, !dbg !322
}

define i64 @BasicExecutor.wake(i64 %0, i64 %1) !dbg !323 {
entry:
  %self = alloca i64, align 8, !dbg !322
  store i64 %0, ptr %self, align 8, !dbg !322
  %task_id = alloca i64, align 8, !dbg !322
  store i64 %1, ptr %task_id, align 8, !dbg !322
  %self1 = load i64, ptr %self, align 8, !dbg !322, !tbaa !9
  %task_id2 = load i64, ptr %task_id, align 8, !dbg !322, !tbaa !9
  %call = call i64 @executor_wake(i64 %self1, i64 %task_id2), !dbg !322
  ret i64 %call, !dbg !322
}

define i64 @BasicExecutor.poll_once(i64 %0) !dbg !324 {
entry:
  %self = alloca i64, align 8, !dbg !322
  store i64 %0, ptr %self, align 8, !dbg !322
  %self1 = load i64, ptr %self, align 8, !dbg !325, !tbaa !9
  %call = call i64 @executor_poll_once(i64 %self1), !dbg !325
  ret i64 %call, !dbg !325
}

define i64 @BasicExecutor.task_count(i64 %0) !dbg !326 {
entry:
  %self = alloca i64, align 8, !dbg !325
  store i64 %0, ptr %self, align 8, !dbg !325
  %self1 = load i64, ptr %self, align 8, !dbg !327, !tbaa !9
  %call = call i64 @executor_task_count(i64 %self1), !dbg !327
  ret i64 %call, !dbg !327
}

define i64 @BasicExecutor.is_idle(i64 %0) !dbg !328 {
entry:
  %self = alloca i64, align 8, !dbg !327
  store i64 %0, ptr %self, align 8, !dbg !327
  %self1 = load i64, ptr %self, align 8, !dbg !329, !tbaa !9
  %call = call i64 @executor_is_idle(i64 %self1), !dbg !329
  ret i64 %call, !dbg !329
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/async/executor.vl", directory: ".")
!2 = distinct !DISubprogram(name: "new_executor_config", linkageName: "new_executor_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "effective_max", scope: !2, file: !1, line: 110, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 110, column: 5, scope: !2)
!9 = !{!10, !10, i64 0}
!10 = !{!"vela_i64", !11, i64 0}
!11 = !{!"omnipotent_char", !12, i64 0}
!12 = !{!"Vela TBAA"}
!13 = !DILocation(line: 110, scope: !2)
!14 = !DILocation(line: 112, column: 23, scope: !2)
!15 = !DILocation(line: 114, column: 5, scope: !2)
!16 = distinct !DISubprogram(name: "default_executor_config", linkageName: "default_executor_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 122, column: 5, scope: !16)
!18 = distinct !DISubprogram(name: "executor_config_summary", linkageName: "executor_config_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 127, column: 5, scope: !18)
!20 = distinct !DISubprogram(name: "new_run_queue", linkageName: "new_run_queue", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 145, column: 5, scope: !20)
!22 = distinct !DISubprogram(name: "run_queue_push", linkageName: "run_queue_push", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = distinct !DISubprogram(name: "run_queue_pop", linkageName: "run_queue_pop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !24)
!24 = !{!25, !26, !27, !28}
!25 = !DILocalVariable(name: "len", scope: !23, file: !1, line: 162, type: !7)
!26 = !DILocalVariable(name: "result", scope: !23, file: !1, line: 166, type: !7)
!27 = !DILocalVariable(name: "new_entries", scope: !23, file: !1, line: 168, type: !7)
!28 = !DILocalVariable(name: "i", scope: !23, file: !1, line: 169, type: !7)
!29 = !DILocation(line: 162, column: 5, scope: !23)
!30 = !DILocation(line: 162, scope: !23)
!31 = !DILocation(line: 164, column: 9, scope: !23)
!32 = !DILocation(line: 166, column: 5, scope: !23)
!33 = !DILocation(line: 166, scope: !23)
!34 = !DILocation(line: 168, column: 5, scope: !23)
!35 = !DILocation(line: 168, scope: !23)
!36 = !DILocation(line: 169, column: 5, scope: !23)
!37 = !DILocation(line: 169, scope: !23)
!38 = !DILocation(line: 170, column: 5, scope: !23)
!39 = !DILocation(line: 172, column: 11, scope: !23)
!40 = !DILocation(line: 174, column: 16, scope: !23)
!41 = !DILocation(line: 175, column: 5, scope: !23)
!42 = distinct !DISubprogram(name: "run_queue_is_empty", linkageName: "run_queue_is_empty", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 180, column: 5, scope: !42)
!44 = distinct !DISubprogram(name: "run_queue_len", linkageName: "run_queue_len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !45)
!45 = !{!46, !47, !48}
!46 = !DILocalVariable(name: "count", scope: !44, file: !1, line: 187, type: !7)
!47 = !DILocalVariable(name: "i", scope: !44, file: !1, line: 188, type: !7)
!48 = !DILocalVariable(name: "len", scope: !44, file: !1, line: 189, type: !7)
!49 = !DILocation(line: 187, column: 5, scope: !44)
!50 = !DILocation(line: 187, scope: !44)
!51 = !DILocation(line: 188, column: 5, scope: !44)
!52 = !DILocation(line: 188, scope: !44)
!53 = !DILocation(line: 189, column: 5, scope: !44)
!54 = !DILocation(line: 189, scope: !44)
!55 = !DILocation(line: 190, column: 5, scope: !44)
!56 = !DILocation(line: 191, column: 15, scope: !44)
!57 = !DILocation(line: 192, column: 11, scope: !44)
!58 = !DILocation(line: 194, column: 5, scope: !44)
!59 = distinct !DISubprogram(name: "run_queue_clear", linkageName: "run_queue_clear", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!60 = !DILocation(line: 199, column: 16, scope: !59)
!61 = distinct !DISubprogram(name: "run_queue_contains", linkageName: "run_queue_contains", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !62)
!62 = !{!63, !64}
!63 = !DILocalVariable(name: "i", scope: !61, file: !1, line: 205, type: !7)
!64 = !DILocalVariable(name: "len", scope: !61, file: !1, line: 206, type: !7)
!65 = !DILocation(line: 205, column: 5, scope: !61)
!66 = !DILocation(line: 205, scope: !61)
!67 = !DILocation(line: 206, column: 5, scope: !61)
!68 = !DILocation(line: 206, scope: !61)
!69 = !DILocation(line: 207, column: 5, scope: !61)
!70 = !DILocation(line: 213, column: 5, scope: !61)
!71 = !DILocation(line: 209, column: 13, scope: !61)
!72 = !DILocation(line: 211, column: 11, scope: !61)
!73 = distinct !DISubprogram(name: "new_basic_executor", linkageName: "new_basic_executor", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !74)
!74 = !{!75}
!75 = !DILocalVariable(name: "copied_config", scope: !73, file: !1, line: 249, type: !7)
!76 = !DILocation(line: 249, column: 5, scope: !73)
!77 = !DILocation(line: 249, scope: !73)
!78 = !DILocation(line: 250, column: 5, scope: !73)
!79 = distinct !DISubprogram(name: "new_basic_executor_named", linkageName: "new_basic_executor_named", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !80)
!80 = !{!81}
!81 = !DILocalVariable(name: "config", scope: !79, file: !1, line: 265, type: !7)
!82 = !DILocation(line: 265, column: 5, scope: !79)
!83 = !DILocation(line: 265, scope: !79)
!84 = !DILocation(line: 266, column: 5, scope: !79)
!85 = distinct !DISubprogram(name: "executor_find_task_index", linkageName: "executor_find_task_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !86)
!86 = !{!87, !88}
!87 = !DILocalVariable(name: "i", scope: !85, file: !1, line: 285, type: !7)
!88 = !DILocalVariable(name: "len", scope: !85, file: !1, line: 286, type: !7)
!89 = !DILocation(line: 285, column: 5, scope: !85)
!90 = !DILocation(line: 285, scope: !85)
!91 = !DILocation(line: 286, column: 5, scope: !85)
!92 = !DILocation(line: 286, scope: !85)
!93 = !DILocation(line: 287, column: 5, scope: !85)
!94 = !DILocation(line: 293, column: 5, scope: !85)
!95 = !DILocation(line: 289, column: 13, scope: !85)
!96 = !DILocation(line: 291, column: 11, scope: !85)
!97 = distinct !DISubprogram(name: "executor_replace_task", linkageName: "executor_replace_task", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !98)
!98 = !{!99, !100, !101}
!99 = !DILocalVariable(name: "new_tasks", scope: !97, file: !1, line: 301, type: !7)
!100 = !DILocalVariable(name: "i", scope: !97, file: !1, line: 302, type: !7)
!101 = !DILocalVariable(name: "len", scope: !97, file: !1, line: 303, type: !7)
!102 = !DILocation(line: 301, column: 5, scope: !97)
!103 = !DILocation(line: 301, scope: !97)
!104 = !DILocation(line: 302, column: 5, scope: !97)
!105 = !DILocation(line: 302, scope: !97)
!106 = !DILocation(line: 303, column: 5, scope: !97)
!107 = !DILocation(line: 303, scope: !97)
!108 = !DILocation(line: 304, column: 5, scope: !97)
!109 = !DILocation(line: 312, column: 16, scope: !97)
!110 = !DILocation(line: 310, column: 11, scope: !97)
!111 = distinct !DISubprogram(name: "executor_task_count_as_u64", linkageName: "executor_task_count_as_u64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !112)
!112 = !{!113, !114, !115}
!113 = !DILocalVariable(name: "count", scope: !111, file: !1, line: 319, type: !7)
!114 = !DILocalVariable(name: "i", scope: !111, file: !1, line: 320, type: !7)
!115 = !DILocalVariable(name: "len", scope: !111, file: !1, line: 321, type: !7)
!116 = !DILocation(line: 319, column: 5, scope: !111)
!117 = !DILocation(line: 319, scope: !111)
!118 = !DILocation(line: 320, column: 5, scope: !111)
!119 = !DILocation(line: 320, scope: !111)
!120 = !DILocation(line: 321, column: 5, scope: !111)
!121 = !DILocation(line: 321, scope: !111)
!122 = !DILocation(line: 322, column: 5, scope: !111)
!123 = !DILocation(line: 323, column: 15, scope: !111)
!124 = !DILocation(line: 324, column: 11, scope: !111)
!125 = !DILocation(line: 326, column: 5, scope: !111)
!126 = distinct !DISubprogram(name: "executor_make_task", linkageName: "executor_make_task", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!127 = !DILocation(line: 332, column: 5, scope: !126)
!128 = distinct !DISubprogram(name: "executor_spawn", linkageName: "executor_spawn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !129)
!129 = !{!130, !131, !132}
!130 = !DILocalVariable(name: "current_count", scope: !128, file: !1, line: 356, type: !7)
!131 = !DILocalVariable(name: "id", scope: !128, file: !1, line: 361, type: !7)
!132 = !DILocalVariable(name: "task", scope: !128, file: !1, line: 364, type: !7)
!133 = !DILocation(line: 356, column: 5, scope: !128)
!134 = !DILocation(line: 356, scope: !128)
!135 = !DILocation(line: 358, column: 9, scope: !128)
!136 = !DILocation(line: 361, column: 5, scope: !128)
!137 = !DILocation(line: 361, scope: !128)
!138 = !DILocation(line: 362, column: 18, scope: !128)
!139 = !DILocation(line: 364, column: 5, scope: !128)
!140 = !DILocation(line: 364, scope: !128)
!141 = !DILocation(line: 368, column: 5, scope: !128)
!142 = distinct !DISubprogram(name: "executor_wake", linkageName: "executor_wake", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !143)
!143 = !{!144, !145}
!144 = !DILocalVariable(name: "idx", scope: !142, file: !1, line: 381, type: !7)
!145 = !DILocalVariable(name: "task_ref", scope: !142, file: !1, line: 385, type: !7)
!146 = !DILocation(line: 381, column: 5, scope: !142)
!147 = !DILocation(line: 381, scope: !142)
!148 = !DILocation(line: 383, column: 9, scope: !142)
!149 = !DILocation(line: 385, column: 5, scope: !142)
!150 = !DILocation(line: 385, scope: !142)
!151 = distinct !DISubprogram(name: "executor_poll_once", linkageName: "executor_poll_once", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !152)
!152 = !{!153, !154, !155, !156, !157}
!153 = !DILocalVariable(name: "task_id", scope: !151, file: !1, line: 412, type: !7)
!154 = !DILocalVariable(name: "idx", scope: !151, file: !1, line: 417, type: !7)
!155 = !DILocalVariable(name: "task", scope: !151, file: !1, line: 425, type: !7)
!156 = !DILocalVariable(name: "waker", scope: !151, file: !1, line: 440, type: !7)
!157 = !DILocalVariable(name: "result", scope: !151, file: !1, line: 444, type: !7)
!158 = !DILocation(line: 412, column: 5, scope: !151)
!159 = !DILocation(line: 412, scope: !151)
!160 = !DILocation(line: 414, column: 9, scope: !151)
!161 = !DILocation(line: 417, column: 5, scope: !151)
!162 = !DILocation(line: 417, scope: !151)
!163 = !DILocation(line: 420, column: 9, scope: !151)
!164 = !DILocation(line: 425, column: 5, scope: !151)
!165 = !DILocation(line: 425, scope: !151)
!166 = !{!167, !167, i64 0}
!167 = !{!"vela_ptr", !11, i64 0}
!168 = !DILocation(line: 429, column: 9, scope: !151)
!169 = !DILocation(line: 440, column: 5, scope: !151)
!170 = !DILocation(line: 440, scope: !151)
!171 = !DILocation(line: 444, column: 5, scope: !151)
!172 = !DILocation(line: 444, scope: !151)
!173 = !DILocation(line: 449, column: 30, scope: !151)
!174 = !DILocation(line: 464, column: 5, scope: !151)
!175 = distinct !DISubprogram(name: "executor_run_until_complete", linkageName: "executor_run_until_complete", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !176)
!176 = !{!177, !178, !179, !180, !181, !182, !183}
!177 = !DILocalVariable(name: "qi", scope: !175, file: !1, line: 489, type: !7)
!178 = !DILocalVariable(name: "qlen", scope: !175, file: !1, line: 490, type: !7)
!179 = !DILocalVariable(name: "t", scope: !175, file: !1, line: 492, type: !7)
!180 = !DILocalVariable(name: "queued_task_id", scope: !175, file: !1, line: 495, type: !7)
!181 = !DILocalVariable(name: "iterations", scope: !175, file: !1, line: 506, type: !7)
!182 = !DILocalVariable(name: "done", scope: !175, file: !1, line: 507, type: !7)
!183 = !DILocalVariable(name: "polled_id", scope: !175, file: !1, line: 518, type: !7)
!184 = !DILocation(line: 484, column: 21, scope: !175)
!185 = !DILocation(line: 489, column: 5, scope: !175)
!186 = !DILocation(line: 489, scope: !175)
!187 = !DILocation(line: 490, column: 5, scope: !175)
!188 = !DILocation(line: 490, scope: !175)
!189 = !DILocation(line: 491, column: 5, scope: !175)
!190 = !DILocation(line: 492, column: 9, scope: !175)
!191 = !DILocation(line: 492, scope: !175)
!192 = !DILocation(line: 506, column: 5, scope: !175)
!193 = !DILocation(line: 506, scope: !175)
!194 = !DILocation(line: 507, column: 5, scope: !175)
!195 = !DILocation(line: 507, scope: !175)
!196 = !DILocation(line: 508, column: 5, scope: !175)
!197 = !DILocation(line: 495, column: 17, scope: !175)
!198 = !DILocation(line: 502, column: 12, scope: !175)
!199 = !DILocation(line: 495, scope: !175)
!200 = !DILocation(line: 528, column: 21, scope: !175)
!201 = !DILocation(line: 511, column: 18, scope: !175)
!202 = !DILocation(line: 524, column: 24, scope: !175)
!203 = !DILocation(line: 516, column: 18, scope: !175)
!204 = !DILocation(line: 518, column: 13, scope: !175)
!205 = !DILocation(line: 518, scope: !175)
!206 = !DILocation(line: 522, column: 22, scope: !175)
!207 = distinct !DISubprogram(name: "executor_task_count", linkageName: "executor_task_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!208 = !DILocation(line: 538, column: 5, scope: !207)
!209 = distinct !DISubprogram(name: "executor_completed_count", linkageName: "executor_completed_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!210 = !DILocation(line: 544, column: 5, scope: !209)
!211 = distinct !DISubprogram(name: "executor_cancelled_count", linkageName: "executor_cancelled_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!212 = !DILocation(line: 550, column: 5, scope: !211)
!213 = distinct !DISubprogram(name: "executor_pending_count", linkageName: "executor_pending_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !214)
!214 = !{!215, !216, !217}
!215 = !DILocalVariable(name: "count", scope: !213, file: !1, line: 556, type: !7)
!216 = !DILocalVariable(name: "i", scope: !213, file: !1, line: 557, type: !7)
!217 = !DILocalVariable(name: "len", scope: !213, file: !1, line: 558, type: !7)
!218 = !DILocation(line: 556, column: 5, scope: !213)
!219 = !DILocation(line: 556, scope: !213)
!220 = !DILocation(line: 557, column: 5, scope: !213)
!221 = !DILocation(line: 557, scope: !213)
!222 = !DILocation(line: 558, column: 5, scope: !213)
!223 = !DILocation(line: 558, scope: !213)
!224 = !DILocation(line: 559, column: 5, scope: !213)
!225 = !DILocation(line: 565, column: 5, scope: !213)
!226 = !DILocation(line: 561, column: 19, scope: !213)
!227 = !DILocation(line: 563, column: 11, scope: !213)
!228 = distinct !DISubprogram(name: "executor_is_idle", linkageName: "executor_is_idle", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !229)
!229 = !{!230, !231}
!230 = !DILocalVariable(name: "i", scope: !228, file: !1, line: 574, type: !7)
!231 = !DILocalVariable(name: "len", scope: !228, file: !1, line: 575, type: !7)
!232 = !DILocation(line: 572, column: 9, scope: !228)
!233 = !DILocation(line: 574, column: 5, scope: !228)
!234 = !DILocation(line: 574, scope: !228)
!235 = !DILocation(line: 575, column: 5, scope: !228)
!236 = !DILocation(line: 575, scope: !228)
!237 = !DILocation(line: 576, column: 5, scope: !228)
!238 = !DILocation(line: 582, column: 5, scope: !228)
!239 = !DILocation(line: 578, column: 13, scope: !228)
!240 = !DILocation(line: 580, column: 11, scope: !228)
!241 = distinct !DISubprogram(name: "executor_all_complete", linkageName: "executor_all_complete", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !242)
!242 = !{!243, !244}
!243 = !DILocalVariable(name: "len", scope: !241, file: !1, line: 588, type: !7)
!244 = !DILocalVariable(name: "i", scope: !241, file: !1, line: 592, type: !7)
!245 = !DILocation(line: 588, column: 5, scope: !241)
!246 = !DILocation(line: 588, scope: !241)
!247 = !DILocation(line: 590, column: 9, scope: !241)
!248 = !DILocation(line: 592, column: 5, scope: !241)
!249 = !DILocation(line: 592, scope: !241)
!250 = !DILocation(line: 593, column: 5, scope: !241)
!251 = !DILocation(line: 599, column: 5, scope: !241)
!252 = !DILocation(line: 595, column: 13, scope: !241)
!253 = !DILocation(line: 597, column: 11, scope: !241)
!254 = distinct !DISubprogram(name: "executor_has_task", linkageName: "executor_has_task", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!255 = !DILocation(line: 605, column: 5, scope: !254)
!256 = distinct !DISubprogram(name: "executor_get_task_result", linkageName: "executor_get_task_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !257)
!257 = !{!258, !259}
!258 = !DILocalVariable(name: "idx", scope: !256, file: !1, line: 611, type: !7)
!259 = !DILocalVariable(name: "task_ref", scope: !256, file: !1, line: 615, type: !7)
!260 = !DILocation(line: 611, column: 5, scope: !256)
!261 = !DILocation(line: 611, scope: !256)
!262 = !DILocation(line: 613, column: 9, scope: !256)
!263 = !DILocation(line: 615, column: 5, scope: !256)
!264 = !DILocation(line: 615, scope: !256)
!265 = !DILocation(line: 617, column: 9, scope: !256)
!266 = !DILocation(line: 619, column: 5, scope: !256)
!267 = distinct !DISubprogram(name: "executor_get_task_state", linkageName: "executor_get_task_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !268)
!268 = !{!269}
!269 = !DILocalVariable(name: "idx", scope: !267, file: !1, line: 625, type: !7)
!270 = !DILocation(line: 625, column: 5, scope: !267)
!271 = !DILocation(line: 625, scope: !267)
!272 = !DILocation(line: 627, column: 9, scope: !267)
!273 = !DILocation(line: 629, column: 5, scope: !267)
!274 = distinct !DISubprogram(name: "executor_cancel_task", linkageName: "executor_cancel_task", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !275)
!275 = !{!276, !277}
!276 = !DILocalVariable(name: "idx", scope: !274, file: !1, line: 640, type: !7)
!277 = !DILocalVariable(name: "task", scope: !274, file: !1, line: 644, type: !7)
!278 = !DILocation(line: 640, column: 5, scope: !274)
!279 = !DILocation(line: 640, scope: !274)
!280 = !DILocation(line: 642, column: 9, scope: !274)
!281 = !DILocation(line: 644, column: 5, scope: !274)
!282 = !DILocation(line: 644, scope: !274)
!283 = !DILocation(line: 646, column: 9, scope: !274)
!284 = !DILocation(line: 650, column: 26, scope: !274)
!285 = !DILocation(line: 651, column: 5, scope: !274)
!286 = distinct !DISubprogram(name: "executor_cancel_all", linkageName: "executor_cancel_all", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !287)
!287 = !{!288, !289, !290, !291}
!288 = !DILocalVariable(name: "new_tasks", scope: !286, file: !1, line: 658, type: !7)
!289 = !DILocalVariable(name: "i", scope: !286, file: !1, line: 659, type: !7)
!290 = !DILocalVariable(name: "len", scope: !286, file: !1, line: 660, type: !7)
!291 = !DILocalVariable(name: "task", scope: !286, file: !1, line: 662, type: !7)
!292 = !DILocation(line: 658, column: 5, scope: !286)
!293 = !DILocation(line: 658, scope: !286)
!294 = !DILocation(line: 659, column: 5, scope: !286)
!295 = !DILocation(line: 659, scope: !286)
!296 = !DILocation(line: 660, column: 5, scope: !286)
!297 = !DILocation(line: 660, scope: !286)
!298 = !DILocation(line: 661, column: 5, scope: !286)
!299 = !DILocation(line: 662, column: 9, scope: !286)
!300 = !DILocation(line: 662, scope: !286)
!301 = !DILocation(line: 670, column: 16, scope: !286)
!302 = !DILocation(line: 665, column: 34, scope: !286)
!303 = !DILocation(line: 668, column: 11, scope: !286)
!304 = distinct !DISubprogram(name: "executor_summary", linkageName: "executor_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !305)
!305 = !{!306, !307, !308, !309}
!306 = !DILocalVariable(name: "total", scope: !304, file: !1, line: 680, type: !7)
!307 = !DILocalVariable(name: "pending", scope: !304, file: !1, line: 681, type: !7)
!308 = !DILocalVariable(name: "qlen", scope: !304, file: !1, line: 682, type: !7)
!309 = !DILocalVariable(name: "completed", scope: !304, file: !1, line: 683, type: !7)
!310 = !DILocation(line: 680, column: 5, scope: !304)
!311 = !DILocation(line: 680, scope: !304)
!312 = !DILocation(line: 681, column: 5, scope: !304)
!313 = !DILocation(line: 681, scope: !304)
!314 = !DILocation(line: 682, column: 5, scope: !304)
!315 = !DILocation(line: 682, scope: !304)
!316 = !DILocation(line: 683, column: 5, scope: !304)
!317 = !DILocation(line: 683, scope: !304)
!318 = !DILocation(line: 684, column: 5, scope: !304)
!319 = distinct !DISubprogram(name: "executor_run_queue_len", linkageName: "executor_run_queue_len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!320 = !DILocation(line: 690, column: 5, scope: !319)
!321 = distinct !DISubprogram(name: "BasicExecutor.spawn", linkageName: "BasicExecutor.spawn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!322 = !DILocation(line: 699, column: 9, scope: !321)
!323 = distinct !DISubprogram(name: "BasicExecutor.wake", linkageName: "BasicExecutor.wake", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!324 = distinct !DISubprogram(name: "BasicExecutor.poll_once", linkageName: "BasicExecutor.poll_once", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!325 = !DILocation(line: 707, column: 9, scope: !324)
!326 = distinct !DISubprogram(name: "BasicExecutor.task_count", linkageName: "BasicExecutor.task_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!327 = !DILocation(line: 711, column: 9, scope: !326)
!328 = distinct !DISubprogram(name: "BasicExecutor.is_idle", linkageName: "BasicExecutor.is_idle", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!329 = !DILocation(line: 715, column: 9, scope: !328)
