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

define i64 @ExecutorConfig.__field_get_max_tasks(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %max_tasks = load i64, ptr %f.ptr, align 8
  ret i64 %max_tasks
}

define i64 @ExecutorConfig.__field_set_max_tasks(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ExecutorConfig.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @ExecutorConfig.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @new_executor_config(i64 %0, ptr %1) !dbg !2 {
entry:
  %max_tasks = alloca i64, align 8
  store i64 %0, ptr %max_tasks, align 8
  %name = alloca ptr, align 8
  store ptr %1, ptr %name, align 8
  %effective_max = alloca i64, align 8, !dbg !8
  %max_tasks1 = load i64, ptr %max_tasks, align 8, !dbg !8
  store i64 %max_tasks1, ptr %effective_max, align 8, !dbg !8
    #dbg_declare(ptr %effective_max, !6, !DIExpression(), !9)
  %effective_max2 = load i64, ptr %effective_max, align 8, !dbg !8
  %eq = icmp eq i64 %effective_max2, 0, !dbg !8
  %eq.i64 = zext i1 %eq to i64, !dbg !8
  %cond = trunc i64 %eq.i64 to i1, !dbg !8
  br i1 %cond, label %then, label %else, !dbg !8

then:                                             ; preds = %entry
  store i64 1024, ptr %effective_max, align 8, !dbg !10
  br label %merge, !dbg !10

else:                                             ; preds = %entry
  br label %merge, !dbg !10

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1024, %then ], [ 0, %else ], !dbg !10
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !11
  %effective_max3 = load i64, ptr %effective_max, align 8, !dbg !11
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !11
  store i64 %effective_max3, ptr %field, align 8, !dbg !11
  %name4 = load ptr, ptr %name, align 8, !dbg !11
  %v.i64 = ptrtoint ptr %name4 to i64, !dbg !11
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !11
  store i64 %v.i64, ptr %field5, align 8, !dbg !11
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !11
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !11
  ret ptr %ret.ptr, !dbg !11
}

declare noalias ptr @malloc(i32)

define ptr @default_executor_config() !dbg !12 {
entry:
  %call = call ptr @new_executor_config(i64 1024, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr)), !dbg !13
  %r.nat = ptrtoint ptr %call to i64, !dbg !13
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !13
  ret ptr %ret.ptr, !dbg !13
}

define ptr @executor_config_summary(ptr %0) !dbg !14 {
entry:
  %config = alloca ptr, align 8, !dbg !13
  store ptr %0, ptr %config, align 8, !dbg !13
  %config1 = load ptr, ptr %config, align 8, !dbg !15
  %field = call i64 @ExecutorConfig.__field_get_name(ptr %config1), !dbg !15
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %field), !dbg !15
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !15
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !15
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !15
  %config4 = load ptr, ptr %config, align 8, !dbg !15
  %field5 = call i64 @ExecutorConfig.__field_get_max_tasks(ptr %config4), !dbg !15
  %istr = call ptr @__vela_i64_to_string(i64 %field5), !dbg !15
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !15
  %concat6 = call ptr @__vela_string_concat(i64 %concat.i643, i64 %istr.i64), !dbg !15
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !15
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i647, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !15
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !15
  %ret.ptr = inttoptr i64 %concat.i649 to ptr, !dbg !15
  ret ptr %ret.ptr, !dbg !15
}

declare ptr @__vela_string_concat(ptr, ptr)

declare ptr @__vela_i64_to_string(i64)

define i64 @RunQueue.__field_get_entries(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0, !dbg !15
  %entries = load i64, ptr %f.ptr, align 8, !dbg !15
  ret i64 %entries, !dbg !15
}

define i64 @RunQueue.__field_set_entries(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0, !dbg !15
  store i64 %1, ptr %f.ptr, align 8, !dbg !15
  ret i64 0, !dbg !15
}

define ptr @new_run_queue() !dbg !16 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !17
  %call = call i64 @List.new(), !dbg !17
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !17
  store i64 %call, ptr %field, align 8, !dbg !17
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !17
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !17
  ret ptr %ret.ptr, !dbg !17
}

declare i64 @List.new()

define void @run_queue_push(ptr %0, i64 %1) !dbg !18 {
entry:
  %rq = alloca ptr, align 8, !dbg !17
  store ptr %0, ptr %rq, align 8, !dbg !17
  %task_id = alloca i64, align 8, !dbg !17
  store i64 %1, ptr %task_id, align 8, !dbg !17
  %rq1 = load ptr, ptr %rq, align 8, !dbg !17
  %v.i64 = ptrtoint ptr %rq1 to i64, !dbg !17
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !17
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !17
  %entries = load i64, ptr %field, align 8, !dbg !17
  %task_id2 = load i64, ptr %task_id, align 8, !dbg !17
  %call = call i64 @List.push(i64 %entries, i64 %task_id2), !dbg !17
  ret void, !dbg !17
}

declare i64 @List.push(i64, i64)

define i64 @run_queue_pop(ptr %0) !dbg !19 {
entry:
  %rq = alloca ptr, align 8, !dbg !17
  store ptr %0, ptr %rq, align 8, !dbg !17
  %rq1 = load ptr, ptr %rq, align 8, !dbg !25
  %v.i64 = ptrtoint ptr %rq1 to i64, !dbg !25
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !25
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !25
  %entries = load i64, ptr %field, align 8, !dbg !25
  %call = call i64 @List.len(i64 %entries), !dbg !25
  %len = alloca i64, align 8, !dbg !25
  store i64 %call, ptr %len, align 8, !dbg !25
    #dbg_declare(ptr %len, !21, !DIExpression(), !26)
  %eq = icmp eq i64 %call, 0, !dbg !25
  %eq.i64 = zext i1 %eq to i64, !dbg !25
  %cond = trunc i64 %eq.i64 to i1, !dbg !25
  br i1 %cond, label %then, label %else, !dbg !25

then:                                             ; preds = %entry
  ret i64 0, !dbg !27

else:                                             ; preds = %entry
  br label %merge, !dbg !27

merge:                                            ; preds = %else
  %rq2 = load ptr, ptr %rq, align 8, !dbg !28
  %v.i643 = ptrtoint ptr %rq2 to i64, !dbg !28
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !28
  %field5 = getelementptr inbounds nuw { i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !28
  %entries6 = load i64, ptr %field5, align 8, !dbg !28
  %idx = call i64 @List.__index(i64 %entries6, i64 0), !dbg !28
  %result = alloca i64, align 8, !dbg !28
  store i64 %idx, ptr %result, align 8, !dbg !28
    #dbg_declare(ptr %result, !22, !DIExpression(), !29)
  %new_entries = alloca i64, align 8, !dbg !30
  %call7 = call i64 @List.new(), !dbg !30
  store i64 %call7, ptr %new_entries, align 8, !dbg !30
    #dbg_declare(ptr %new_entries, !23, !DIExpression(), !31)
  %i = alloca i64, align 8, !dbg !32
  store i64 1, ptr %i, align 8, !dbg !32
    #dbg_declare(ptr %i, !24, !DIExpression(), !33)
  br label %while.cond, !dbg !34

while.cond:                                       ; preds = %while.body, %merge
  %i8 = load i64, ptr %i, align 8, !dbg !34
  %lt = icmp slt i64 %i8, %call, !dbg !34
  %lt.i64 = zext i1 %lt to i64, !dbg !34
  %cond9 = trunc i64 %lt.i64 to i1, !dbg !34
  br i1 %cond9, label %while.body, label %while.end, !dbg !34

while.body:                                       ; preds = %while.cond
  %new_entries10 = load i64, ptr %new_entries, align 8, !dbg !34
  %rq11 = load ptr, ptr %rq, align 8, !dbg !34
  %v.i6412 = ptrtoint ptr %rq11 to i64, !dbg !34
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !34
  %field14 = getelementptr inbounds nuw { i64 }, ptr %s.ptr13, i32 0, i32 0, !dbg !34
  %entries15 = load i64, ptr %field14, align 8, !dbg !34
  %i16 = load i64, ptr %i, align 8, !dbg !34
  %idx17 = call i64 @List.__index(i64 %entries15, i64 %i16), !dbg !34
  %call18 = call i64 @List.push(i64 %new_entries10, i64 %idx17), !dbg !34
  %i19 = load i64, ptr %i, align 8, !dbg !35
  %add = add i64 %i19, 1, !dbg !35
  store i64 %add, ptr %i, align 8, !dbg !35
  br label %while.cond, !dbg !35

while.end:                                        ; preds = %while.cond
  %new_entries20 = load i64, ptr %new_entries, align 8, !dbg !36
  %rq21 = load ptr, ptr %rq, align 8, !dbg !36
  %v.i6422 = ptrtoint ptr %rq21 to i64, !dbg !36
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !36
  %field24 = getelementptr inbounds nuw { i64 }, ptr %s.ptr23, i32 0, i32 0, !dbg !36
  store i64 %new_entries20, ptr %field24, align 8, !dbg !36
  ret i64 %idx, !dbg !37
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define i1 @run_queue_is_empty(ptr %0) !dbg !38 {
entry:
  %rq = alloca ptr, align 8, !dbg !37
  store ptr %0, ptr %rq, align 8, !dbg !37
  %rq1 = load ptr, ptr %rq, align 8, !dbg !39
  %v.i64 = ptrtoint ptr %rq1 to i64, !dbg !39
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !39
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !39
  %entries = load i64, ptr %field, align 8, !dbg !39
  %call = call i64 @List.len(i64 %entries), !dbg !39
  %eq = icmp eq i64 %call, 0, !dbg !39
  %eq.i64 = zext i1 %eq to i64, !dbg !39
  %r.i1 = trunc i64 %eq.i64 to i1, !dbg !39
  ret i1 %r.i1, !dbg !39
}

define i64 @run_queue_len(ptr %0) !dbg !40 {
entry:
  %rq = alloca ptr, align 8, !dbg !39
  store ptr %0, ptr %rq, align 8, !dbg !39
  %count = alloca i64, align 8, !dbg !45
  store i64 0, ptr %count, align 8, !dbg !45
    #dbg_declare(ptr %count, !42, !DIExpression(), !46)
  %i = alloca i64, align 8, !dbg !47
  store i64 0, ptr %i, align 8, !dbg !47
    #dbg_declare(ptr %i, !43, !DIExpression(), !48)
  %rq1 = load ptr, ptr %rq, align 8, !dbg !49
  %v.i64 = ptrtoint ptr %rq1 to i64, !dbg !49
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !49
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !49
  %entries = load i64, ptr %field, align 8, !dbg !49
  %call = call i64 @List.len(i64 %entries), !dbg !49
  %len = alloca i64, align 8, !dbg !49
  store i64 %call, ptr %len, align 8, !dbg !49
    #dbg_declare(ptr %len, !44, !DIExpression(), !50)
  br label %while.cond, !dbg !51

while.cond:                                       ; preds = %while.body, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !51
  %lt = icmp slt i64 %i2, %call, !dbg !51
  %lt.i64 = zext i1 %lt to i64, !dbg !51
  %cond = trunc i64 %lt.i64 to i1, !dbg !51
  br i1 %cond, label %while.body, label %while.end, !dbg !51

while.body:                                       ; preds = %while.cond
  %count3 = load i64, ptr %count, align 8, !dbg !52
  %add = add i64 %count3, 1, !dbg !52
  store i64 %add, ptr %count, align 8, !dbg !52
  %i4 = load i64, ptr %i, align 8, !dbg !53
  %add5 = add i64 %i4, 1, !dbg !53
  store i64 %add5, ptr %i, align 8, !dbg !53
  br label %while.cond, !dbg !53

while.end:                                        ; preds = %while.cond
  %count6 = load i64, ptr %count, align 8, !dbg !54
  ret i64 %count6, !dbg !54
}

define void @run_queue_clear(ptr %0) !dbg !55 {
entry:
  %rq = alloca ptr, align 8, !dbg !54
  store ptr %0, ptr %rq, align 8, !dbg !54
  %call = call i64 @List.new(), !dbg !56
  %rq1 = load ptr, ptr %rq, align 8, !dbg !56
  %v.i64 = ptrtoint ptr %rq1 to i64, !dbg !56
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !56
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !56
  store i64 %call, ptr %field, align 8, !dbg !56
  ret void, !dbg !56
}

define i1 @run_queue_contains(ptr %0, i64 %1) !dbg !57 {
entry:
  %rq = alloca ptr, align 8, !dbg !56
  store ptr %0, ptr %rq, align 8, !dbg !56
  %task_id = alloca i64, align 8, !dbg !56
  store i64 %1, ptr %task_id, align 8, !dbg !56
  %i = alloca i64, align 8, !dbg !61
  store i64 0, ptr %i, align 8, !dbg !61
    #dbg_declare(ptr %i, !59, !DIExpression(), !62)
  %rq1 = load ptr, ptr %rq, align 8, !dbg !63
  %v.i64 = ptrtoint ptr %rq1 to i64, !dbg !63
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !63
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !63
  %entries = load i64, ptr %field, align 8, !dbg !63
  %call = call i64 @List.len(i64 %entries), !dbg !63
  %len = alloca i64, align 8, !dbg !63
  store i64 %call, ptr %len, align 8, !dbg !63
    #dbg_declare(ptr %len, !60, !DIExpression(), !64)
  br label %while.cond, !dbg !65

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !65
  %lt = icmp slt i64 %i2, %call, !dbg !65
  %lt.i64 = zext i1 %lt to i64, !dbg !65
  %cond = trunc i64 %lt.i64 to i1, !dbg !65
  br i1 %cond, label %while.body, label %while.end, !dbg !65

while.body:                                       ; preds = %while.cond
  %rq3 = load ptr, ptr %rq, align 8, !dbg !65
  %v.i644 = ptrtoint ptr %rq3 to i64, !dbg !65
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !65
  %field6 = getelementptr inbounds nuw { i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !65
  %entries7 = load i64, ptr %field6, align 8, !dbg !65
  %i8 = load i64, ptr %i, align 8, !dbg !65
  %idx = call i64 @List.__index(i64 %entries7, i64 %i8), !dbg !65
  %task_id9 = load i64, ptr %task_id, align 8, !dbg !65
  %eq = icmp eq i64 %idx, %task_id9, !dbg !65
  %eq.i64 = zext i1 %eq to i64, !dbg !65
  %cond10 = trunc i64 %eq.i64 to i1, !dbg !65
  br i1 %cond10, label %then, label %else, !dbg !65

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !66

then:                                             ; preds = %while.body
  ret i1 true, !dbg !67

else:                                             ; preds = %while.body
  br label %merge, !dbg !67

merge:                                            ; preds = %else
  %i11 = load i64, ptr %i, align 8, !dbg !68
  %add = add i64 %i11, 1, !dbg !68
  store i64 %add, ptr %i, align 8, !dbg !68
  br label %while.cond, !dbg !68
}

define i64 @BasicExecutor.__field_get_config(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !66
  %config = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %config, !dbg !66
}

define i64 @BasicExecutor.__field_set_config(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @BasicExecutor.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !66
  %name = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %name, !dbg !66
}

define i64 @BasicExecutor.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @BasicExecutor.__field_get_tasks(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !66
  %tasks = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %tasks, !dbg !66
}

define i64 @BasicExecutor.__field_set_tasks(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @BasicExecutor.__field_get_run_queue(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !66
  %run_queue = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %run_queue, !dbg !66
}

define i64 @BasicExecutor.__field_set_run_queue(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @BasicExecutor.__field_get_next_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !66
  %next_id = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %next_id, !dbg !66
}

define i64 @BasicExecutor.__field_set_next_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @BasicExecutor.__field_get_is_running(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !66
  %is_running = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %is_running, !dbg !66
}

define i64 @BasicExecutor.__field_set_is_running(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @BasicExecutor.__field_get_completed_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !66
  %completed_count = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %completed_count, !dbg !66
}

define i64 @BasicExecutor.__field_set_completed_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @BasicExecutor.__field_get_cancelled_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !66
  %cancelled_count = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %cancelled_count, !dbg !66
}

define i64 @BasicExecutor.__field_set_cancelled_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define ptr @new_basic_executor(ptr %0) !dbg !69 {
entry:
  %config = alloca ptr, align 8, !dbg !66
  store ptr %0, ptr %config, align 8, !dbg !66
  %config1 = load ptr, ptr %config, align 8, !dbg !72
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !72
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !72
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !72
  %max_tasks = load i64, ptr %field, align 8, !dbg !72
  %config2 = load ptr, ptr %config, align 8, !dbg !72
  %v.i643 = ptrtoint ptr %config2 to i64, !dbg !72
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !72
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !72
  %name = load i64, ptr %field5, align 8, !dbg !72
  %a.ptr = inttoptr i64 %name to ptr, !dbg !72
  %call = call ptr @new_executor_config(i64 %max_tasks, ptr %a.ptr), !dbg !72
  %r.nat = ptrtoint ptr %call to i64, !dbg !72
  %copied_config = alloca i64, align 8, !dbg !72
  store i64 %r.nat, ptr %copied_config, align 8, !dbg !72
    #dbg_declare(ptr %copied_config, !71, !DIExpression(), !73)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !74
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !74
  store i64 %r.nat, ptr %field6, align 8, !dbg !74
  %config7 = load ptr, ptr %config, align 8, !dbg !74
  %v.i648 = ptrtoint ptr %config7 to i64, !dbg !74
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !74
  %field10 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !74
  %name11 = load i64, ptr %field10, align 8, !dbg !74
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !74
  store i64 %name11, ptr %field12, align 8, !dbg !74
  %call13 = call i64 @List.new(), !dbg !74
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !74
  store i64 %call13, ptr %field14, align 8, !dbg !74
  %call15 = call ptr @new_run_queue(), !dbg !74
  %r.nat16 = ptrtoint ptr %call15 to i64, !dbg !74
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !74
  store i64 %r.nat16, ptr %field17, align 8, !dbg !74
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !74
  store i64 1, ptr %field18, align 8, !dbg !74
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !74
  store i64 0, ptr %field19, align 8, !dbg !74
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !74
  store i64 0, ptr %field20, align 8, !dbg !74
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !74
  store i64 0, ptr %field21, align 8, !dbg !74
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !74
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !74
  ret ptr %ret.ptr, !dbg !74
}

define ptr @new_basic_executor_named(i64 %0, ptr %1) !dbg !75 {
entry:
  %max_tasks = alloca i64, align 8, !dbg !74
  store i64 %0, ptr %max_tasks, align 8, !dbg !74
  %name = alloca ptr, align 8, !dbg !74
  store ptr %1, ptr %name, align 8, !dbg !74
  %max_tasks1 = load i64, ptr %max_tasks, align 8, !dbg !78
  %name2 = load ptr, ptr %name, align 8, !dbg !78
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !78
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !78
  %call = call ptr @new_executor_config(i64 %max_tasks1, ptr %a.ptr), !dbg !78
  %r.nat = ptrtoint ptr %call to i64, !dbg !78
  %config = alloca i64, align 8, !dbg !78
  store i64 %r.nat, ptr %config, align 8, !dbg !78
    #dbg_declare(ptr %config, !77, !DIExpression(), !79)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !80
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !80
  store i64 %r.nat, ptr %field, align 8, !dbg !80
  %name3 = load ptr, ptr %name, align 8, !dbg !80
  %v.i644 = ptrtoint ptr %name3 to i64, !dbg !80
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !80
  store i64 %v.i644, ptr %field5, align 8, !dbg !80
  %call6 = call i64 @List.new(), !dbg !80
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !80
  store i64 %call6, ptr %field7, align 8, !dbg !80
  %call8 = call ptr @new_run_queue(), !dbg !80
  %r.nat9 = ptrtoint ptr %call8 to i64, !dbg !80
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !80
  store i64 %r.nat9, ptr %field10, align 8, !dbg !80
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !80
  store i64 1, ptr %field11, align 8, !dbg !80
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !80
  store i64 0, ptr %field12, align 8, !dbg !80
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !80
  store i64 0, ptr %field13, align 8, !dbg !80
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !80
  store i64 0, ptr %field14, align 8, !dbg !80
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !80
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !80
  ret ptr %ret.ptr, !dbg !80
}

define internal i64 @executor_find_task_index(ptr %0, i64 %1) !dbg !81 {
entry:
  %exec = alloca ptr, align 8, !dbg !80
  store ptr %0, ptr %exec, align 8, !dbg !80
  %search_task_id = alloca i64, align 8, !dbg !80
  store i64 %1, ptr %search_task_id, align 8, !dbg !80
  %i = alloca i64, align 8, !dbg !85
  store i64 0, ptr %i, align 8, !dbg !85
    #dbg_declare(ptr %i, !83, !DIExpression(), !86)
  %exec1 = load ptr, ptr %exec, align 8, !dbg !87
  %v.i64 = ptrtoint ptr %exec1 to i64, !dbg !87
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !87
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !87
  %tasks = load i64, ptr %field, align 8, !dbg !87
  %call = call i64 @List.len(i64 %tasks), !dbg !87
  %len = alloca i64, align 8, !dbg !87
  store i64 %call, ptr %len, align 8, !dbg !87
    #dbg_declare(ptr %len, !84, !DIExpression(), !88)
  br label %while.cond, !dbg !89

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !89
  %lt = icmp slt i64 %i2, %call, !dbg !89
  %lt.i64 = zext i1 %lt to i64, !dbg !89
  %cond = trunc i64 %lt.i64 to i1, !dbg !89
  br i1 %cond, label %while.body, label %while.end, !dbg !89

while.body:                                       ; preds = %while.cond
  %exec3 = load ptr, ptr %exec, align 8, !dbg !89
  %v.i644 = ptrtoint ptr %exec3 to i64, !dbg !89
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !89
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !89
  %tasks7 = load i64, ptr %field6, align 8, !dbg !89
  %i8 = load i64, ptr %i, align 8, !dbg !89
  %idx = call i64 @List.__index(i64 %tasks7, i64 %i8), !dbg !89
  %call9 = call i64 @task_id(i64 %idx), !dbg !89
  %search_task_id10 = load i64, ptr %search_task_id, align 8, !dbg !89
  %eq = icmp eq i64 %call9, %search_task_id10, !dbg !89
  %eq.i64 = zext i1 %eq to i64, !dbg !89
  %cond11 = trunc i64 %eq.i64 to i1, !dbg !89
  br i1 %cond11, label %then, label %else, !dbg !89

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !90

then:                                             ; preds = %while.body
  %i12 = load i64, ptr %i, align 8, !dbg !91
  ret i64 %i12, !dbg !91

else:                                             ; preds = %while.body
  br label %merge, !dbg !91

merge:                                            ; preds = %else
  %i13 = load i64, ptr %i, align 8, !dbg !92
  %add = add i64 %i13, 1, !dbg !92
  store i64 %add, ptr %i, align 8, !dbg !92
  br label %while.cond, !dbg !92
}

declare i64 @task_id(i64)

define internal void @executor_replace_task(ptr %0, i64 %1, i64 %2) !dbg !93 {
entry:
  %exec = alloca ptr, align 8, !dbg !90
  store ptr %0, ptr %exec, align 8, !dbg !90
  %index = alloca i64, align 8, !dbg !90
  store i64 %1, ptr %index, align 8, !dbg !90
  %updated = alloca i64, align 8, !dbg !90
  store i64 %2, ptr %updated, align 8, !dbg !90
  %new_tasks = alloca i64, align 8, !dbg !98
  %call = call i64 @List.new(), !dbg !98
  store i64 %call, ptr %new_tasks, align 8, !dbg !98
    #dbg_declare(ptr %new_tasks, !95, !DIExpression(), !99)
  %i = alloca i64, align 8, !dbg !100
  store i64 0, ptr %i, align 8, !dbg !100
    #dbg_declare(ptr %i, !96, !DIExpression(), !101)
  %exec1 = load ptr, ptr %exec, align 8, !dbg !102
  %v.i64 = ptrtoint ptr %exec1 to i64, !dbg !102
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !102
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !102
  %tasks = load i64, ptr %field, align 8, !dbg !102
  %call2 = call i64 @List.len(i64 %tasks), !dbg !102
  %len = alloca i64, align 8, !dbg !102
  store i64 %call2, ptr %len, align 8, !dbg !102
    #dbg_declare(ptr %len, !97, !DIExpression(), !103)
  br label %while.cond, !dbg !104

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !104
  %lt = icmp slt i64 %i3, %call2, !dbg !104
  %lt.i64 = zext i1 %lt to i64, !dbg !104
  %cond = trunc i64 %lt.i64 to i1, !dbg !104
  br i1 %cond, label %while.body, label %while.end, !dbg !104

while.body:                                       ; preds = %while.cond
  %i4 = load i64, ptr %i, align 8, !dbg !104
  %index5 = load i64, ptr %index, align 8, !dbg !104
  %eq = icmp eq i64 %i4, %index5, !dbg !104
  %eq.i64 = zext i1 %eq to i64, !dbg !104
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !104
  br i1 %cond6, label %then, label %else, !dbg !104

while.end:                                        ; preds = %while.cond
  %new_tasks19 = load i64, ptr %new_tasks, align 8, !dbg !105
  %exec20 = load ptr, ptr %exec, align 8, !dbg !105
  %v.i6421 = ptrtoint ptr %exec20 to i64, !dbg !105
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !105
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 2, !dbg !105
  store i64 %new_tasks19, ptr %field23, align 8, !dbg !105
  ret void, !dbg !105

then:                                             ; preds = %while.body
  %new_tasks7 = load i64, ptr %new_tasks, align 8, !dbg !104
  %updated8 = load i64, ptr %updated, align 8, !dbg !104
  %call9 = call i64 @List.push(i64 %new_tasks7, i64 %updated8), !dbg !104
  br label %merge, !dbg !104

else:                                             ; preds = %while.body
  %new_tasks10 = load i64, ptr %new_tasks, align 8, !dbg !104
  %exec11 = load ptr, ptr %exec, align 8, !dbg !104
  %v.i6412 = ptrtoint ptr %exec11 to i64, !dbg !104
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !104
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !104
  %tasks15 = load i64, ptr %field14, align 8, !dbg !104
  %i16 = load i64, ptr %i, align 8, !dbg !104
  %idx = call i64 @List.__index(i64 %tasks15, i64 %i16), !dbg !104
  %call17 = call i64 @List.push(i64 %new_tasks10, i64 %idx), !dbg !104
  br label %merge, !dbg !104

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call9, %then ], [ %call17, %else ], !dbg !104
  %i18 = load i64, ptr %i, align 8, !dbg !106
  %add = add i64 %i18, 1, !dbg !106
  store i64 %add, ptr %i, align 8, !dbg !106
  br label %while.cond, !dbg !106
}

define internal i64 @executor_task_count_as_u64(ptr %0) !dbg !107 {
entry:
  %exec = alloca ptr, align 8, !dbg !105
  store ptr %0, ptr %exec, align 8, !dbg !105
  %count = alloca i64, align 8, !dbg !112
  store i64 0, ptr %count, align 8, !dbg !112
    #dbg_declare(ptr %count, !109, !DIExpression(), !113)
  %i = alloca i64, align 8, !dbg !114
  store i64 0, ptr %i, align 8, !dbg !114
    #dbg_declare(ptr %i, !110, !DIExpression(), !115)
  %exec1 = load ptr, ptr %exec, align 8, !dbg !116
  %v.i64 = ptrtoint ptr %exec1 to i64, !dbg !116
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !116
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !116
  %tasks = load i64, ptr %field, align 8, !dbg !116
  %call = call i64 @List.len(i64 %tasks), !dbg !116
  %len = alloca i64, align 8, !dbg !116
  store i64 %call, ptr %len, align 8, !dbg !116
    #dbg_declare(ptr %len, !111, !DIExpression(), !117)
  br label %while.cond, !dbg !118

while.cond:                                       ; preds = %while.body, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !118
  %lt = icmp slt i64 %i2, %call, !dbg !118
  %lt.i64 = zext i1 %lt to i64, !dbg !118
  %cond = trunc i64 %lt.i64 to i1, !dbg !118
  br i1 %cond, label %while.body, label %while.end, !dbg !118

while.body:                                       ; preds = %while.cond
  %count3 = load i64, ptr %count, align 8, !dbg !119
  %add = add i64 %count3, 1, !dbg !119
  store i64 %add, ptr %count, align 8, !dbg !119
  %i4 = load i64, ptr %i, align 8, !dbg !120
  %add5 = add i64 %i4, 1, !dbg !120
  store i64 %add5, ptr %i, align 8, !dbg !120
  br label %while.cond, !dbg !120

while.end:                                        ; preds = %while.cond
  %count6 = load i64, ptr %count, align 8, !dbg !121
  ret i64 %count6, !dbg !121
}

define internal i64 @executor_make_task(i64 %0, i64 %1, i64 %2) !dbg !122 {
entry:
  %id = alloca i64, align 8, !dbg !121
  store i64 %0, ptr %id, align 8, !dbg !121
  %poll_fn = alloca i64, align 8, !dbg !121
  store i64 %1, ptr %poll_fn, align 8, !dbg !121
  %task_data = alloca i64, align 8, !dbg !121
  store i64 %2, ptr %task_data, align 8, !dbg !121
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !123
  %id1 = load i64, ptr %id, align 8, !dbg !123
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !123
  store i64 %id1, ptr %field, align 8, !dbg !123
  %etag = call i64 @TaskState.Created(), !dbg !123
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !123
  store i64 %etag, ptr %field2, align 8, !dbg !123
  %poll_fn3 = load i64, ptr %poll_fn, align 8, !dbg !123
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !123
  store i64 %poll_fn3, ptr %field4, align 8, !dbg !123
  %task_data5 = load i64, ptr %task_data, align 8, !dbg !123
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !123
  store i64 %task_data5, ptr %field6, align 8, !dbg !123
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !123
  store i64 0, ptr %field7, align 8, !dbg !123
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !123
  ret i64 %struct.i64, !dbg !123
}

declare i64 @TaskState.Created()

define i64 @executor_spawn(ptr %0, i64 %1, i64 %2) !dbg !124 {
entry:
  %exec = alloca ptr, align 8, !dbg !123
  store ptr %0, ptr %exec, align 8, !dbg !123
  %poll_fn = alloca i64, align 8, !dbg !123
  store i64 %1, ptr %poll_fn, align 8, !dbg !123
  %task_data = alloca i64, align 8, !dbg !123
  store i64 %2, ptr %task_data, align 8, !dbg !123
  %exec1 = load ptr, ptr %exec, align 8, !dbg !129
  %v.i64 = ptrtoint ptr %exec1 to i64, !dbg !129
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !129
  %call = call i64 @executor_task_count_as_u64(ptr %a.ptr), !dbg !129
  %current_count = alloca i64, align 8, !dbg !129
  store i64 %call, ptr %current_count, align 8, !dbg !129
    #dbg_declare(ptr %current_count, !126, !DIExpression(), !130)
  %exec2 = load ptr, ptr %exec, align 8, !dbg !129
  %v.i643 = ptrtoint ptr %exec2 to i64, !dbg !129
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !129
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !129
  %config = load i64, ptr %field, align 8, !dbg !129
  %s.ptr4 = inttoptr i64 %config to ptr, !dbg !129
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !129
  %max_tasks = load i64, ptr %field5, align 8, !dbg !129
  %ge = icmp sge i64 %call, %max_tasks, !dbg !129
  %ge.i64 = zext i1 %ge to i64, !dbg !129
  %cond = trunc i64 %ge.i64 to i1, !dbg !129
  br i1 %cond, label %then, label %else, !dbg !129

then:                                             ; preds = %entry
  %TASK_ID_NONE = load i64, ptr @TASK_ID_NONE, align 8, !dbg !131
  ret i64 %TASK_ID_NONE, !dbg !131

else:                                             ; preds = %entry
  br label %merge, !dbg !131

merge:                                            ; preds = %else
  %exec6 = load ptr, ptr %exec, align 8, !dbg !132
  %v.i647 = ptrtoint ptr %exec6 to i64, !dbg !132
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !132
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 4, !dbg !132
  %next_id = load i64, ptr %field9, align 8, !dbg !132
  %id = alloca i64, align 8, !dbg !132
  store i64 %next_id, ptr %id, align 8, !dbg !132
    #dbg_declare(ptr %id, !127, !DIExpression(), !133)
  %exec10 = load ptr, ptr %exec, align 8, !dbg !134
  %v.i6411 = ptrtoint ptr %exec10 to i64, !dbg !134
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !134
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 4, !dbg !134
  %next_id14 = load i64, ptr %field13, align 8, !dbg !134
  %add = add i64 %next_id14, 1, !dbg !134
  %exec15 = load ptr, ptr %exec, align 8, !dbg !134
  %v.i6416 = ptrtoint ptr %exec15 to i64, !dbg !134
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !134
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 4, !dbg !134
  store i64 %add, ptr %field18, align 8, !dbg !134
  %poll_fn19 = load i64, ptr %poll_fn, align 8, !dbg !135
  %task_data20 = load i64, ptr %task_data, align 8, !dbg !135
  %call21 = call i64 @executor_make_task(i64 %next_id, i64 %poll_fn19, i64 %task_data20), !dbg !135
  %task = alloca i64, align 8, !dbg !135
  store i64 %call21, ptr %task, align 8, !dbg !135
    #dbg_declare(ptr %task, !128, !DIExpression(), !136)
  %exec22 = load ptr, ptr %exec, align 8, !dbg !135
  %v.i6423 = ptrtoint ptr %exec22 to i64, !dbg !135
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !135
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 2, !dbg !135
  %tasks = load i64, ptr %field25, align 8, !dbg !135
  %call26 = call i64 @List.push(i64 %tasks, i64 %call21), !dbg !135
  %exec27 = load ptr, ptr %exec, align 8, !dbg !135
  %v.i6428 = ptrtoint ptr %exec27 to i64, !dbg !135
  %s.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !135
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 3, !dbg !135
  %run_queue = load i64, ptr %field30, align 8, !dbg !135
  %a.ptr31 = inttoptr i64 %run_queue to ptr, !dbg !135
  call void @run_queue_push(ptr %a.ptr31, i64 %next_id), !dbg !135
  ret i64 %next_id, !dbg !137
}

define void @executor_wake(ptr %0, i64 %1) !dbg !138 {
entry:
  %exec = alloca ptr, align 8, !dbg !137
  store ptr %0, ptr %exec, align 8, !dbg !137
  %task_id = alloca i64, align 8, !dbg !137
  store i64 %1, ptr %task_id, align 8, !dbg !137
  %exec1 = load ptr, ptr %exec, align 8, !dbg !142
  %v.i64 = ptrtoint ptr %exec1 to i64, !dbg !142
  %task_id2 = load i64, ptr %task_id, align 8, !dbg !142
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !142
  %call = call i64 @executor_find_task_index(ptr %a.ptr, i64 %task_id2), !dbg !142
  %idx = alloca i64, align 8, !dbg !142
  store i64 %call, ptr %idx, align 8, !dbg !142
    #dbg_declare(ptr %idx, !140, !DIExpression(), !143)
  %lt = icmp slt i64 %call, 0, !dbg !142
  %lt.i64 = zext i1 %lt to i64, !dbg !142
  %cond = trunc i64 %lt.i64 to i1, !dbg !142
  br i1 %cond, label %then, label %else, !dbg !142

then:                                             ; preds = %entry
  ret void, !dbg !144

else:                                             ; preds = %entry
  br label %merge, !dbg !144

merge:                                            ; preds = %else
  %exec3 = load ptr, ptr %exec, align 8, !dbg !145
  %v.i644 = ptrtoint ptr %exec3 to i64, !dbg !145
  %s.ptr = inttoptr i64 %v.i644 to ptr, !dbg !145
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !145
  %tasks = load i64, ptr %field, align 8, !dbg !145
  %idx5 = call i64 @List.__index(i64 %tasks, i64 %call), !dbg !145
  %task_ref = alloca i64, align 8, !dbg !145
  store i64 %idx5, ptr %task_ref, align 8, !dbg !145
    #dbg_declare(ptr %task_ref, !141, !DIExpression(), !146)
  %call6 = call i64 @task_is_suspended(i64 %idx5), !dbg !145
  %cond7 = trunc i64 %call6 to i1, !dbg !145
  br i1 %cond7, label %then8, label %else9, !dbg !145

then8:                                            ; preds = %merge
  %exec11 = load ptr, ptr %exec, align 8, !dbg !145
  %v.i6412 = ptrtoint ptr %exec11 to i64, !dbg !145
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !145
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 3, !dbg !145
  %run_queue = load i64, ptr %field14, align 8, !dbg !145
  %task_id15 = load i64, ptr %task_id, align 8, !dbg !145
  %a.ptr16 = inttoptr i64 %run_queue to ptr, !dbg !145
  %call17 = call i1 @run_queue_contains(ptr %a.ptr16, i64 %task_id15), !dbg !145
  %p.nat = zext i1 %call17 to i64, !dbg !145
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !145
  %not = zext i1 %not.cmp to i64, !dbg !145
  %cond18 = trunc i64 %not to i1, !dbg !145
  br i1 %cond18, label %then19, label %else20, !dbg !145

else9:                                            ; preds = %merge
  br label %merge10, !dbg !145

merge10:                                          ; preds = %else9, %merge21
  %ifval29 = phi i64 [ %ifval, %merge21 ], [ 0, %else9 ], !dbg !145
  ret void, !dbg !145

then19:                                           ; preds = %then8
  %exec22 = load ptr, ptr %exec, align 8, !dbg !145
  %v.i6423 = ptrtoint ptr %exec22 to i64, !dbg !145
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !145
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 3, !dbg !145
  %run_queue26 = load i64, ptr %field25, align 8, !dbg !145
  %task_id27 = load i64, ptr %task_id, align 8, !dbg !145
  %a.ptr28 = inttoptr i64 %run_queue26 to ptr, !dbg !145
  call void @run_queue_push(ptr %a.ptr28, i64 %task_id27), !dbg !145
  br label %merge21, !dbg !145

else20:                                           ; preds = %then8
  br label %merge21, !dbg !145

merge21:                                          ; preds = %else20, %then19
  %ifval = phi i64 [ 0, %then19 ], [ 0, %else20 ], !dbg !145
  br label %merge10, !dbg !145
}

declare i64 @task_is_suspended(i64)

define i64 @executor_poll_once(ptr %0) !dbg !147 {
entry:
  %exec = alloca ptr, align 8, !dbg !145
  store ptr %0, ptr %exec, align 8, !dbg !145
  %exec1 = load ptr, ptr %exec, align 8, !dbg !154
  %v.i64 = ptrtoint ptr %exec1 to i64, !dbg !154
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !154
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !154
  %run_queue = load i64, ptr %field, align 8, !dbg !154
  %a.ptr = inttoptr i64 %run_queue to ptr, !dbg !154
  %call = call i64 @run_queue_pop(ptr %a.ptr), !dbg !154
  %task_id = alloca i64, align 8, !dbg !154
  store i64 %call, ptr %task_id, align 8, !dbg !154
    #dbg_declare(ptr %task_id, !149, !DIExpression(), !155)
  %eq = icmp eq i64 %call, 0, !dbg !154
  %eq.i64 = zext i1 %eq to i64, !dbg !154
  %cond = trunc i64 %eq.i64 to i1, !dbg !154
  br i1 %cond, label %then, label %else, !dbg !154

then:                                             ; preds = %entry
  ret i64 0, !dbg !156

else:                                             ; preds = %entry
  br label %merge, !dbg !156

merge:                                            ; preds = %else
  %exec2 = load ptr, ptr %exec, align 8, !dbg !157
  %v.i643 = ptrtoint ptr %exec2 to i64, !dbg !157
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !157
  %call5 = call i64 @executor_find_task_index(ptr %a.ptr4, i64 %call), !dbg !157
  %idx = alloca i64, align 8, !dbg !157
  store i64 %call5, ptr %idx, align 8, !dbg !157
    #dbg_declare(ptr %idx, !150, !DIExpression(), !158)
  %lt = icmp slt i64 %call5, 0, !dbg !157
  %lt.i64 = zext i1 %lt to i64, !dbg !157
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !157
  br i1 %cond6, label %then7, label %else8, !dbg !157

then7:                                            ; preds = %merge
  ret i64 0, !dbg !159

else8:                                            ; preds = %merge
  br label %merge9, !dbg !159

merge9:                                           ; preds = %else8
  %task = alloca i64, align 8, !dbg !160
  %exec10 = load ptr, ptr %exec, align 8, !dbg !160
  %v.i6411 = ptrtoint ptr %exec10 to i64, !dbg !160
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !160
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !160
  %tasks = load i64, ptr %field13, align 8, !dbg !160
  %idx14 = call i64 @List.__index(i64 %tasks, i64 %call5), !dbg !160
  store i64 %idx14, ptr %task, align 8, !dbg !160
    #dbg_declare(ptr %task, !151, !DIExpression(), !161)
  %task15 = load i64, ptr %task, align 8, !dbg !160
  %call16 = call i64 @task_state(i64 %task15), !dbg !160
  %call17 = call i64 @task_state_is_terminal(i64 %call16), !dbg !160
  %cond18 = trunc i64 %call17 to i1, !dbg !160
  br i1 %cond18, label %then19, label %else20, !dbg !160

then19:                                           ; preds = %merge9
  ret i64 %call, !dbg !162

else20:                                           ; preds = %merge9
  br label %merge21, !dbg !162

merge21:                                          ; preds = %else20
  %task22 = load i64, ptr %task, align 8, !dbg !162
  %etag = call i64 @TaskState.Running(), !dbg !162
  %call23 = call i64 @task_set_state(i64 %task22, i64 %etag), !dbg !162
  %WAKE_FN_NONE = load i64, ptr @WAKE_FN_NONE, align 8, !dbg !163
  %call24 = call i64 @new_waker(i64 %call, i64 0, i64 %WAKE_FN_NONE), !dbg !163
  %waker = alloca i64, align 8, !dbg !163
  store i64 %call24, ptr %waker, align 8, !dbg !163
    #dbg_declare(ptr %waker, !152, !DIExpression(), !164)
  %task25 = load i64, ptr %task, align 8, !dbg !165
  %call26 = call i64 @mock_poll(i64 %task25, i64 %call24), !dbg !165
  %result = alloca i64, align 8, !dbg !165
  store i64 %call26, ptr %result, align 8, !dbg !165
    #dbg_declare(ptr %result, !153, !DIExpression(), !166)
  %call27 = call i64 @poll_result_is_ready(i64 %call26), !dbg !165
  %cond28 = trunc i64 %call27 to i1, !dbg !165
  br i1 %cond28, label %then29, label %else30, !dbg !165

then29:                                           ; preds = %merge21
  %task32 = load i64, ptr %task, align 8, !dbg !165
  %call33 = call i64 @poll_result_value(i64 %call26), !dbg !165
  %call34 = call i64 @task_set_result(i64 %task32, i64 %call33), !dbg !165
  %exec35 = load ptr, ptr %exec, align 8, !dbg !167
  %v.i6436 = ptrtoint ptr %exec35 to i64, !dbg !167
  %s.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !167
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 6, !dbg !167
  %completed_count = load i64, ptr %field38, align 8, !dbg !167
  %add = add i64 %completed_count, 1, !dbg !167
  %exec39 = load ptr, ptr %exec, align 8, !dbg !167
  %v.i6440 = ptrtoint ptr %exec39 to i64, !dbg !167
  %s.ptr41 = inttoptr i64 %v.i6440 to ptr, !dbg !167
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 6, !dbg !167
  store i64 %add, ptr %field42, align 8, !dbg !167
  br label %merge31, !dbg !167

else30:                                           ; preds = %merge21
  %task43 = load i64, ptr %task, align 8, !dbg !167
  %etag44 = call i64 @TaskState.Suspended(), !dbg !167
  %call45 = call i64 @task_set_state(i64 %task43, i64 %etag44), !dbg !167
  %exec46 = load ptr, ptr %exec, align 8, !dbg !167
  %v.i6447 = ptrtoint ptr %exec46 to i64, !dbg !167
  %s.ptr48 = inttoptr i64 %v.i6447 to ptr, !dbg !167
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 3, !dbg !167
  %run_queue50 = load i64, ptr %field49, align 8, !dbg !167
  %a.ptr51 = inttoptr i64 %run_queue50 to ptr, !dbg !167
  call void @run_queue_push(ptr %a.ptr51, i64 %call), !dbg !167
  br label %merge31, !dbg !167

merge31:                                          ; preds = %else30, %then29
  %ifval = phi i64 [ %add, %then29 ], [ 0, %else30 ], !dbg !167
  %exec52 = load ptr, ptr %exec, align 8, !dbg !167
  %v.i6453 = ptrtoint ptr %exec52 to i64, !dbg !167
  %task54 = load i64, ptr %task, align 8, !dbg !167
  %a.ptr55 = inttoptr i64 %v.i6453 to ptr, !dbg !167
  %a.ptr56 = inttoptr i64 %task54 to ptr, !dbg !167
  call void @executor_replace_task(ptr %a.ptr55, i64 %call5, ptr %a.ptr56), !dbg !167
  ret i64 %call, !dbg !168
}

declare i64 @task_state_is_terminal(i64)

declare i64 @task_state(i64)

declare i64 @task_set_state(i64, i64)

declare i64 @TaskState.Running()

declare i64 @new_waker(i64, i64, i64)

declare i64 @mock_poll(i64, i64)

declare i64 @poll_result_is_ready(i64)

declare i64 @task_set_result(i64, i64)

declare i64 @poll_result_value(i64)

declare i64 @TaskState.Suspended()

define void @executor_run_until_complete(ptr %0) !dbg !169 {
entry:
  %exec = alloca ptr, align 8, !dbg !168
  store ptr %0, ptr %exec, align 8, !dbg !168
  %exec1 = load ptr, ptr %exec, align 8, !dbg !178
  %v.i64 = ptrtoint ptr %exec1 to i64, !dbg !178
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !178
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !178
  store i64 1, ptr %field, align 8, !dbg !178
  %qi = alloca i64, align 8, !dbg !179
  store i64 0, ptr %qi, align 8, !dbg !179
    #dbg_declare(ptr %qi, !171, !DIExpression(), !180)
  %exec2 = load ptr, ptr %exec, align 8, !dbg !181
  %v.i643 = ptrtoint ptr %exec2 to i64, !dbg !181
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !181
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !181
  %tasks = load i64, ptr %field5, align 8, !dbg !181
  %call = call i64 @List.len(i64 %tasks), !dbg !181
  %qlen = alloca i64, align 8, !dbg !181
  store i64 %call, ptr %qlen, align 8, !dbg !181
    #dbg_declare(ptr %qlen, !172, !DIExpression(), !182)
  br label %while.cond, !dbg !183

while.cond:                                       ; preds = %match.end, %entry
  %qi6 = load i64, ptr %qi, align 8, !dbg !183
  %lt = icmp slt i64 %qi6, %call, !dbg !183
  %lt.i64 = zext i1 %lt to i64, !dbg !183
  %cond = trunc i64 %lt.i64 to i1, !dbg !183
  br i1 %cond, label %while.body, label %while.end, !dbg !183

while.body:                                       ; preds = %while.cond
  %exec7 = load ptr, ptr %exec, align 8, !dbg !184
  %v.i648 = ptrtoint ptr %exec7 to i64, !dbg !184
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !184
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !184
  %tasks11 = load i64, ptr %field10, align 8, !dbg !184
  %qi12 = load i64, ptr %qi, align 8, !dbg !184
  %idx = call i64 @List.__index(i64 %tasks11, i64 %qi12), !dbg !184
  %t = alloca i64, align 8, !dbg !184
  store i64 %idx, ptr %t, align 8, !dbg !184
    #dbg_declare(ptr %t, !173, !DIExpression(), !185)
  %call13 = call i64 @task_state(i64 %idx), !dbg !184
  %match.res = alloca i64, align 8, !dbg !184
  store i64 0, ptr %match.res, align 8, !dbg !184
  %tag = and i64 %call13, 255, !dbg !184
  %tag.val = call i64 @TaskState.Created(), !dbg !184
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !184
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !184

while.end:                                        ; preds = %while.cond
  %iterations = alloca i64, align 8, !dbg !186
  store i64 0, ptr %iterations, align 8, !dbg !186
    #dbg_declare(ptr %iterations, !175, !DIExpression(), !187)
  %done = alloca i64, align 8, !dbg !188
  store i64 0, ptr %done, align 8, !dbg !188
    #dbg_declare(ptr %done, !176, !DIExpression(), !189)
  br label %while.cond29, !dbg !190

match.end:                                        ; preds = %match.arm27, %merge
  %match.val = load i64, ptr %match.res, align 8, !dbg !191
  %qi28 = load i64, ptr %qi, align 8, !dbg !192
  %add = add i64 %qi28, 1, !dbg !192
  store i64 %add, ptr %qi, align 8, !dbg !192
  br label %while.cond, !dbg !192

match.arm:                                        ; preds = %while.body
  %call14 = call i64 @task_id(i64 %idx), !dbg !191
  %queued_task_id = alloca i64, align 8, !dbg !191
  store i64 %call14, ptr %queued_task_id, align 8, !dbg !191
    #dbg_declare(ptr %queued_task_id, !174, !DIExpression(), !193)
  %exec15 = load ptr, ptr %exec, align 8, !dbg !191
  %v.i6416 = ptrtoint ptr %exec15 to i64, !dbg !191
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !191
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 3, !dbg !191
  %run_queue = load i64, ptr %field18, align 8, !dbg !191
  %a.ptr = inttoptr i64 %run_queue to ptr, !dbg !191
  %call19 = call i1 @run_queue_contains(ptr %a.ptr, i64 %call14), !dbg !191
  %p.nat = zext i1 %call19 to i64, !dbg !191
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !191
  %not = zext i1 %not.cmp to i64, !dbg !191
  %cond20 = trunc i64 %not to i1, !dbg !191
  br i1 %cond20, label %then, label %else, !dbg !191

match.next:                                       ; preds = %while.body
  br label %match.arm27, !dbg !191

then:                                             ; preds = %match.arm
  %exec21 = load ptr, ptr %exec, align 8, !dbg !191
  %v.i6422 = ptrtoint ptr %exec21 to i64, !dbg !191
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !191
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 3, !dbg !191
  %run_queue25 = load i64, ptr %field24, align 8, !dbg !191
  %a.ptr26 = inttoptr i64 %run_queue25 to ptr, !dbg !191
  call void @run_queue_push(ptr %a.ptr26, i64 %call14), !dbg !191
  br label %merge, !dbg !191

else:                                             ; preds = %match.arm
  br label %merge, !dbg !191

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !191
  store i64 %ifval, ptr %match.res, align 8, !dbg !191
  br label %match.end, !dbg !191

match.arm27:                                      ; preds = %match.next
  br label %match.end, !dbg !191

while.cond29:                                     ; preds = %merge40, %while.end
  %done32 = load i64, ptr %done, align 8, !dbg !190
  %not.cmp33 = icmp eq i64 %done32, 0, !dbg !190
  %not34 = zext i1 %not.cmp33 to i64, !dbg !190
  %cond35 = trunc i64 %not34 to i1, !dbg !190
  br i1 %cond35, label %while.body30, label %while.end31, !dbg !190

while.body30:                                     ; preds = %while.cond29
  %iterations36 = load i64, ptr %iterations, align 8, !dbg !190
  %ge = icmp sge i64 %iterations36, 1000000, !dbg !190
  %ge.i64 = zext i1 %ge to i64, !dbg !190
  %cond37 = trunc i64 %ge.i64 to i1, !dbg !190
  br i1 %cond37, label %then38, label %else39, !dbg !190

while.end31:                                      ; preds = %while.cond29
  %exec66 = load ptr, ptr %exec, align 8, !dbg !194
  %v.i6467 = ptrtoint ptr %exec66 to i64, !dbg !194
  %s.ptr68 = inttoptr i64 %v.i6467 to ptr, !dbg !194
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 5, !dbg !194
  store i64 0, ptr %field69, align 8, !dbg !194
  ret void, !dbg !194

then38:                                           ; preds = %while.body30
  store i64 1, ptr %done, align 8, !dbg !195
  br label %merge40, !dbg !195

else39:                                           ; preds = %while.body30
  %exec41 = load ptr, ptr %exec, align 8, !dbg !195
  %v.i6442 = ptrtoint ptr %exec41 to i64, !dbg !195
  %s.ptr43 = inttoptr i64 %v.i6442 to ptr, !dbg !195
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 3, !dbg !195
  %run_queue45 = load i64, ptr %field44, align 8, !dbg !195
  %a.ptr46 = inttoptr i64 %run_queue45 to ptr, !dbg !195
  %call47 = call i1 @run_queue_is_empty(ptr %a.ptr46), !dbg !195
  %p.nat48 = zext i1 %call47 to i64, !dbg !195
  %cond49 = trunc i64 %p.nat48 to i1, !dbg !195
  br i1 %cond49, label %then50, label %else51, !dbg !195

merge40:                                          ; preds = %merge52, %then38
  %ifval65 = phi i64 [ 1, %then38 ], [ %ifval64, %merge52 ], !dbg !196
  br label %while.cond29, !dbg !196

then50:                                           ; preds = %else39
  store i64 1, ptr %done, align 8, !dbg !197
  br label %merge52, !dbg !197

else51:                                           ; preds = %else39
  %exec53 = load ptr, ptr %exec, align 8, !dbg !198
  %v.i6454 = ptrtoint ptr %exec53 to i64, !dbg !198
  %a.ptr55 = inttoptr i64 %v.i6454 to ptr, !dbg !198
  %call56 = call i64 @executor_poll_once(ptr %a.ptr55), !dbg !198
  %polled_id = alloca i64, align 8, !dbg !198
  store i64 %call56, ptr %polled_id, align 8, !dbg !198
    #dbg_declare(ptr %polled_id, !177, !DIExpression(), !199)
  %eq = icmp eq i64 %call56, 0, !dbg !198
  %eq.i64 = zext i1 %eq to i64, !dbg !198
  %cond57 = trunc i64 %eq.i64 to i1, !dbg !198
  br i1 %cond57, label %then58, label %else59, !dbg !198

merge52:                                          ; preds = %merge60, %then50
  %ifval64 = phi i64 [ 1, %then50 ], [ %add63, %merge60 ], !dbg !196
  br label %merge40, !dbg !196

then58:                                           ; preds = %else51
  store i64 1, ptr %done, align 8, !dbg !200
  br label %merge60, !dbg !200

else59:                                           ; preds = %else51
  br label %merge60, !dbg !200

merge60:                                          ; preds = %else59, %then58
  %ifval61 = phi i64 [ 1, %then58 ], [ 0, %else59 ], !dbg !200
  %iterations62 = load i64, ptr %iterations, align 8, !dbg !196
  %add63 = add i64 %iterations62, 1, !dbg !196
  store i64 %add63, ptr %iterations, align 8, !dbg !196
  br label %merge52, !dbg !196
}

define i64 @executor_task_count(ptr %0) !dbg !201 {
entry:
  %exec = alloca ptr, align 8, !dbg !194
  store ptr %0, ptr %exec, align 8, !dbg !194
  %exec1 = load ptr, ptr %exec, align 8, !dbg !202
  %v.i64 = ptrtoint ptr %exec1 to i64, !dbg !202
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !202
  %call = call i64 @executor_task_count_as_u64(ptr %a.ptr), !dbg !202
  ret i64 %call, !dbg !202
}

define i64 @executor_completed_count(ptr %0) !dbg !203 {
entry:
  %exec = alloca ptr, align 8, !dbg !202
  store ptr %0, ptr %exec, align 8, !dbg !202
  %exec1 = load ptr, ptr %exec, align 8, !dbg !204
  %v.i64 = ptrtoint ptr %exec1 to i64, !dbg !204
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !204
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !204
  %completed_count = load i64, ptr %field, align 8, !dbg !204
  ret i64 %completed_count, !dbg !204
}

define i64 @executor_cancelled_count(ptr %0) !dbg !205 {
entry:
  %exec = alloca ptr, align 8, !dbg !204
  store ptr %0, ptr %exec, align 8, !dbg !204
  %exec1 = load ptr, ptr %exec, align 8, !dbg !206
  %v.i64 = ptrtoint ptr %exec1 to i64, !dbg !206
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !206
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !206
  %cancelled_count = load i64, ptr %field, align 8, !dbg !206
  ret i64 %cancelled_count, !dbg !206
}

define i64 @executor_pending_count(ptr %0) !dbg !207 {
entry:
  %exec = alloca ptr, align 8, !dbg !206
  store ptr %0, ptr %exec, align 8, !dbg !206
  %count = alloca i64, align 8, !dbg !212
  store i64 0, ptr %count, align 8, !dbg !212
    #dbg_declare(ptr %count, !209, !DIExpression(), !213)
  %i = alloca i64, align 8, !dbg !214
  store i64 0, ptr %i, align 8, !dbg !214
    #dbg_declare(ptr %i, !210, !DIExpression(), !215)
  %exec1 = load ptr, ptr %exec, align 8, !dbg !216
  %v.i64 = ptrtoint ptr %exec1 to i64, !dbg !216
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !216
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !216
  %tasks = load i64, ptr %field, align 8, !dbg !216
  %call = call i64 @List.len(i64 %tasks), !dbg !216
  %len = alloca i64, align 8, !dbg !216
  store i64 %call, ptr %len, align 8, !dbg !216
    #dbg_declare(ptr %len, !211, !DIExpression(), !217)
  br label %while.cond, !dbg !218

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !218
  %lt = icmp slt i64 %i2, %call, !dbg !218
  %lt.i64 = zext i1 %lt to i64, !dbg !218
  %cond = trunc i64 %lt.i64 to i1, !dbg !218
  br i1 %cond, label %while.body, label %while.end, !dbg !218

while.body:                                       ; preds = %while.cond
  %exec3 = load ptr, ptr %exec, align 8, !dbg !218
  %v.i644 = ptrtoint ptr %exec3 to i64, !dbg !218
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !218
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !218
  %tasks7 = load i64, ptr %field6, align 8, !dbg !218
  %i8 = load i64, ptr %i, align 8, !dbg !218
  %idx = call i64 @List.__index(i64 %tasks7, i64 %i8), !dbg !218
  %call9 = call i64 @task_is_pending(i64 %idx), !dbg !218
  %cond10 = trunc i64 %call9 to i1, !dbg !218
  br i1 %cond10, label %then, label %else, !dbg !218

while.end:                                        ; preds = %while.cond
  %count14 = load i64, ptr %count, align 8, !dbg !219
  ret i64 %count14, !dbg !219

then:                                             ; preds = %while.body
  %count11 = load i64, ptr %count, align 8, !dbg !220
  %add = add i64 %count11, 1, !dbg !220
  store i64 %add, ptr %count, align 8, !dbg !220
  br label %merge, !dbg !220

else:                                             ; preds = %while.body
  br label %merge, !dbg !220

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !220
  %i12 = load i64, ptr %i, align 8, !dbg !221
  %add13 = add i64 %i12, 1, !dbg !221
  store i64 %add13, ptr %i, align 8, !dbg !221
  br label %while.cond, !dbg !221
}

declare i64 @task_is_pending(i64)

define i1 @executor_is_idle(ptr %0) !dbg !222 {
entry:
  %exec = alloca ptr, align 8, !dbg !219
  store ptr %0, ptr %exec, align 8, !dbg !219
  %exec1 = load ptr, ptr %exec, align 8, !dbg !219
  %v.i64 = ptrtoint ptr %exec1 to i64, !dbg !219
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !219
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !219
  %run_queue = load i64, ptr %field, align 8, !dbg !219
  %a.ptr = inttoptr i64 %run_queue to ptr, !dbg !219
  %call = call i1 @run_queue_is_empty(ptr %a.ptr), !dbg !219
  %p.nat = zext i1 %call to i64, !dbg !219
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !219
  %not = zext i1 %not.cmp to i64, !dbg !219
  %cond = trunc i64 %not to i1, !dbg !219
  br i1 %cond, label %then, label %else, !dbg !219

then:                                             ; preds = %entry
  ret i1 false, !dbg !226

else:                                             ; preds = %entry
  br label %merge, !dbg !226

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !227
  store i64 0, ptr %i, align 8, !dbg !227
    #dbg_declare(ptr %i, !224, !DIExpression(), !228)
  %exec2 = load ptr, ptr %exec, align 8, !dbg !229
  %v.i643 = ptrtoint ptr %exec2 to i64, !dbg !229
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !229
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !229
  %tasks = load i64, ptr %field5, align 8, !dbg !229
  %call6 = call i64 @List.len(i64 %tasks), !dbg !229
  %len = alloca i64, align 8, !dbg !229
  store i64 %call6, ptr %len, align 8, !dbg !229
    #dbg_declare(ptr %len, !225, !DIExpression(), !230)
  br label %while.cond, !dbg !231

while.cond:                                       ; preds = %merge19, %merge
  %i7 = load i64, ptr %i, align 8, !dbg !231
  %lt = icmp slt i64 %i7, %call6, !dbg !231
  %lt.i64 = zext i1 %lt to i64, !dbg !231
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !231
  br i1 %cond8, label %while.body, label %while.end, !dbg !231

while.body:                                       ; preds = %while.cond
  %exec9 = load ptr, ptr %exec, align 8, !dbg !231
  %v.i6410 = ptrtoint ptr %exec9 to i64, !dbg !231
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !231
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !231
  %tasks13 = load i64, ptr %field12, align 8, !dbg !231
  %i14 = load i64, ptr %i, align 8, !dbg !231
  %idx = call i64 @List.__index(i64 %tasks13, i64 %i14), !dbg !231
  %call15 = call i64 @task_is_pending(i64 %idx), !dbg !231
  %cond16 = trunc i64 %call15 to i1, !dbg !231
  br i1 %cond16, label %then17, label %else18, !dbg !231

while.end:                                        ; preds = %while.cond
  ret i1 true, !dbg !232

then17:                                           ; preds = %while.body
  ret i1 false, !dbg !233

else18:                                           ; preds = %while.body
  br label %merge19, !dbg !233

merge19:                                          ; preds = %else18
  %i20 = load i64, ptr %i, align 8, !dbg !234
  %add = add i64 %i20, 1, !dbg !234
  store i64 %add, ptr %i, align 8, !dbg !234
  br label %while.cond, !dbg !234
}

define i1 @executor_all_complete(ptr %0) !dbg !235 {
entry:
  %exec = alloca ptr, align 8, !dbg !232
  store ptr %0, ptr %exec, align 8, !dbg !232
  %exec1 = load ptr, ptr %exec, align 8, !dbg !239
  %v.i64 = ptrtoint ptr %exec1 to i64, !dbg !239
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !239
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !239
  %tasks = load i64, ptr %field, align 8, !dbg !239
  %call = call i64 @List.len(i64 %tasks), !dbg !239
  %len = alloca i64, align 8, !dbg !239
  store i64 %call, ptr %len, align 8, !dbg !239
    #dbg_declare(ptr %len, !237, !DIExpression(), !240)
  %eq = icmp eq i64 %call, 0, !dbg !239
  %eq.i64 = zext i1 %eq to i64, !dbg !239
  %cond = trunc i64 %eq.i64 to i1, !dbg !239
  br i1 %cond, label %then, label %else, !dbg !239

then:                                             ; preds = %entry
  ret i1 true, !dbg !241

else:                                             ; preds = %entry
  br label %merge, !dbg !241

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !242
  store i64 0, ptr %i, align 8, !dbg !242
    #dbg_declare(ptr %i, !238, !DIExpression(), !243)
  br label %while.cond, !dbg !244

while.cond:                                       ; preds = %merge14, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !244
  %lt = icmp slt i64 %i2, %call, !dbg !244
  %lt.i64 = zext i1 %lt to i64, !dbg !244
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !244
  br i1 %cond3, label %while.body, label %while.end, !dbg !244

while.body:                                       ; preds = %while.cond
  %exec4 = load ptr, ptr %exec, align 8, !dbg !244
  %v.i645 = ptrtoint ptr %exec4 to i64, !dbg !244
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !244
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !244
  %tasks8 = load i64, ptr %field7, align 8, !dbg !244
  %i9 = load i64, ptr %i, align 8, !dbg !244
  %idx = call i64 @List.__index(i64 %tasks8, i64 %i9), !dbg !244
  %call10 = call i64 @task_is_pending(i64 %idx), !dbg !244
  %cond11 = trunc i64 %call10 to i1, !dbg !244
  br i1 %cond11, label %then12, label %else13, !dbg !244

while.end:                                        ; preds = %while.cond
  ret i1 true, !dbg !245

then12:                                           ; preds = %while.body
  ret i1 false, !dbg !246

else13:                                           ; preds = %while.body
  br label %merge14, !dbg !246

merge14:                                          ; preds = %else13
  %i15 = load i64, ptr %i, align 8, !dbg !247
  %add = add i64 %i15, 1, !dbg !247
  store i64 %add, ptr %i, align 8, !dbg !247
  br label %while.cond, !dbg !247
}

define i1 @executor_has_task(ptr %0, i64 %1) !dbg !248 {
entry:
  %exec = alloca ptr, align 8, !dbg !245
  store ptr %0, ptr %exec, align 8, !dbg !245
  %task_id = alloca i64, align 8, !dbg !245
  store i64 %1, ptr %task_id, align 8, !dbg !245
  %exec1 = load ptr, ptr %exec, align 8, !dbg !249
  %v.i64 = ptrtoint ptr %exec1 to i64, !dbg !249
  %task_id2 = load i64, ptr %task_id, align 8, !dbg !249
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !249
  %call = call i64 @executor_find_task_index(ptr %a.ptr, i64 %task_id2), !dbg !249
  %ge = icmp sge i64 %call, 0, !dbg !249
  %ge.i64 = zext i1 %ge to i64, !dbg !249
  %r.i1 = trunc i64 %ge.i64 to i1, !dbg !249
  ret i1 %r.i1, !dbg !249
}

define i64 @executor_get_task_result(ptr %0, i64 %1) !dbg !250 {
entry:
  %exec = alloca ptr, align 8, !dbg !249
  store ptr %0, ptr %exec, align 8, !dbg !249
  %task_id = alloca i64, align 8, !dbg !249
  store i64 %1, ptr %task_id, align 8, !dbg !249
  %exec1 = load ptr, ptr %exec, align 8, !dbg !254
  %v.i64 = ptrtoint ptr %exec1 to i64, !dbg !254
  %task_id2 = load i64, ptr %task_id, align 8, !dbg !254
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !254
  %call = call i64 @executor_find_task_index(ptr %a.ptr, i64 %task_id2), !dbg !254
  %idx = alloca i64, align 8, !dbg !254
  store i64 %call, ptr %idx, align 8, !dbg !254
    #dbg_declare(ptr %idx, !252, !DIExpression(), !255)
  %lt = icmp slt i64 %call, 0, !dbg !254
  %lt.i64 = zext i1 %lt to i64, !dbg !254
  %cond = trunc i64 %lt.i64 to i1, !dbg !254
  br i1 %cond, label %then, label %else, !dbg !254

then:                                             ; preds = %entry
  ret i64 0, !dbg !256

else:                                             ; preds = %entry
  br label %merge, !dbg !256

merge:                                            ; preds = %else
  %exec3 = load ptr, ptr %exec, align 8, !dbg !257
  %v.i644 = ptrtoint ptr %exec3 to i64, !dbg !257
  %s.ptr = inttoptr i64 %v.i644 to ptr, !dbg !257
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !257
  %tasks = load i64, ptr %field, align 8, !dbg !257
  %idx5 = call i64 @List.__index(i64 %tasks, i64 %call), !dbg !257
  %task_ref = alloca i64, align 8, !dbg !257
  store i64 %idx5, ptr %task_ref, align 8, !dbg !257
    #dbg_declare(ptr %task_ref, !253, !DIExpression(), !258)
  %call6 = call i64 @task_is_complete(i64 %idx5), !dbg !257
  %cond7 = trunc i64 %call6 to i1, !dbg !257
  br i1 %cond7, label %then8, label %else9, !dbg !257

then8:                                            ; preds = %merge
  %call11 = call i64 @task_get_result(i64 %idx5), !dbg !259
  ret i64 %call11, !dbg !259

else9:                                            ; preds = %merge
  br label %merge10, !dbg !259

merge10:                                          ; preds = %else9
  ret i64 0, !dbg !260
}

declare i64 @task_is_complete(i64)

declare i64 @task_get_result(i64)

define i64 @executor_get_task_state(ptr %0, i64 %1) !dbg !261 {
entry:
  %exec = alloca ptr, align 8, !dbg !260
  store ptr %0, ptr %exec, align 8, !dbg !260
  %task_id = alloca i64, align 8, !dbg !260
  store i64 %1, ptr %task_id, align 8, !dbg !260
  %exec1 = load ptr, ptr %exec, align 8, !dbg !264
  %v.i64 = ptrtoint ptr %exec1 to i64, !dbg !264
  %task_id2 = load i64, ptr %task_id, align 8, !dbg !264
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !264
  %call = call i64 @executor_find_task_index(ptr %a.ptr, i64 %task_id2), !dbg !264
  %idx = alloca i64, align 8, !dbg !264
  store i64 %call, ptr %idx, align 8, !dbg !264
    #dbg_declare(ptr %idx, !263, !DIExpression(), !265)
  %lt = icmp slt i64 %call, 0, !dbg !264
  %lt.i64 = zext i1 %lt to i64, !dbg !264
  %cond = trunc i64 %lt.i64 to i1, !dbg !264
  br i1 %cond, label %then, label %else, !dbg !264

then:                                             ; preds = %entry
  %etag = call i64 @TaskState.Cancelled(), !dbg !266
  ret i64 %etag, !dbg !266

else:                                             ; preds = %entry
  br label %merge, !dbg !266

merge:                                            ; preds = %else
  %exec3 = load ptr, ptr %exec, align 8, !dbg !267
  %v.i644 = ptrtoint ptr %exec3 to i64, !dbg !267
  %s.ptr = inttoptr i64 %v.i644 to ptr, !dbg !267
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !267
  %tasks = load i64, ptr %field, align 8, !dbg !267
  %idx5 = call i64 @List.__index(i64 %tasks, i64 %call), !dbg !267
  %call6 = call i64 @task_state(i64 %idx5), !dbg !267
  ret i64 %call6, !dbg !267
}

declare i64 @TaskState.Cancelled()

define i1 @executor_cancel_task(ptr %0, i64 %1) !dbg !268 {
entry:
  %exec = alloca ptr, align 8, !dbg !267
  store ptr %0, ptr %exec, align 8, !dbg !267
  %task_id = alloca i64, align 8, !dbg !267
  store i64 %1, ptr %task_id, align 8, !dbg !267
  %exec1 = load ptr, ptr %exec, align 8, !dbg !272
  %v.i64 = ptrtoint ptr %exec1 to i64, !dbg !272
  %task_id2 = load i64, ptr %task_id, align 8, !dbg !272
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !272
  %call = call i64 @executor_find_task_index(ptr %a.ptr, i64 %task_id2), !dbg !272
  %idx = alloca i64, align 8, !dbg !272
  store i64 %call, ptr %idx, align 8, !dbg !272
    #dbg_declare(ptr %idx, !270, !DIExpression(), !273)
  %lt = icmp slt i64 %call, 0, !dbg !272
  %lt.i64 = zext i1 %lt to i64, !dbg !272
  %cond = trunc i64 %lt.i64 to i1, !dbg !272
  br i1 %cond, label %then, label %else, !dbg !272

then:                                             ; preds = %entry
  ret i1 false, !dbg !274

else:                                             ; preds = %entry
  br label %merge, !dbg !274

merge:                                            ; preds = %else
  %task = alloca i64, align 8, !dbg !275
  %exec3 = load ptr, ptr %exec, align 8, !dbg !275
  %v.i644 = ptrtoint ptr %exec3 to i64, !dbg !275
  %s.ptr = inttoptr i64 %v.i644 to ptr, !dbg !275
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !275
  %tasks = load i64, ptr %field, align 8, !dbg !275
  %idx5 = call i64 @List.__index(i64 %tasks, i64 %call), !dbg !275
  store i64 %idx5, ptr %task, align 8, !dbg !275
    #dbg_declare(ptr %task, !271, !DIExpression(), !276)
  %task6 = load i64, ptr %task, align 8, !dbg !275
  %call7 = call i64 @Task.__field_get_state(i64 %task6), !dbg !275
  %call8 = call i64 @task_state_is_terminal(i64 %call7), !dbg !275
  %cond9 = trunc i64 %call8 to i1, !dbg !275
  br i1 %cond9, label %then10, label %else11, !dbg !275

then10:                                           ; preds = %merge
  ret i1 false, !dbg !277

else11:                                           ; preds = %merge
  br label %merge12, !dbg !277

merge12:                                          ; preds = %else11
  %task13 = load i64, ptr %task, align 8, !dbg !277
  %call14 = call i64 @task_cancel(i64 %task13), !dbg !277
  %exec15 = load ptr, ptr %exec, align 8, !dbg !277
  %v.i6416 = ptrtoint ptr %exec15 to i64, !dbg !277
  %task17 = load i64, ptr %task, align 8, !dbg !277
  %a.ptr18 = inttoptr i64 %v.i6416 to ptr, !dbg !277
  %a.ptr19 = inttoptr i64 %task17 to ptr, !dbg !277
  call void @executor_replace_task(ptr %a.ptr18, i64 %call, ptr %a.ptr19), !dbg !277
  %exec20 = load ptr, ptr %exec, align 8, !dbg !278
  %v.i6421 = ptrtoint ptr %exec20 to i64, !dbg !278
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !278
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 7, !dbg !278
  %cancelled_count = load i64, ptr %field23, align 8, !dbg !278
  %add = add i64 %cancelled_count, 1, !dbg !278
  %exec24 = load ptr, ptr %exec, align 8, !dbg !278
  %v.i6425 = ptrtoint ptr %exec24 to i64, !dbg !278
  %s.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !278
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 7, !dbg !278
  store i64 %add, ptr %field27, align 8, !dbg !278
  ret i1 true, !dbg !279
}

declare i64 @Task.__field_get_state(i64)

declare i64 @task_cancel(i64)

define void @executor_cancel_all(ptr %0) !dbg !280 {
entry:
  %exec = alloca ptr, align 8, !dbg !279
  store ptr %0, ptr %exec, align 8, !dbg !279
  %new_tasks = alloca i64, align 8, !dbg !286
  %call = call i64 @List.new(), !dbg !286
  store i64 %call, ptr %new_tasks, align 8, !dbg !286
    #dbg_declare(ptr %new_tasks, !282, !DIExpression(), !287)
  %i = alloca i64, align 8, !dbg !288
  store i64 0, ptr %i, align 8, !dbg !288
    #dbg_declare(ptr %i, !283, !DIExpression(), !289)
  %exec1 = load ptr, ptr %exec, align 8, !dbg !290
  %v.i64 = ptrtoint ptr %exec1 to i64, !dbg !290
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !290
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !290
  %tasks = load i64, ptr %field, align 8, !dbg !290
  %call2 = call i64 @List.len(i64 %tasks), !dbg !290
  %len = alloca i64, align 8, !dbg !290
  store i64 %call2, ptr %len, align 8, !dbg !290
    #dbg_declare(ptr %len, !284, !DIExpression(), !291)
  br label %while.cond, !dbg !292

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !292
  %lt = icmp slt i64 %i3, %call2, !dbg !292
  %lt.i64 = zext i1 %lt to i64, !dbg !292
  %cond = trunc i64 %lt.i64 to i1, !dbg !292
  br i1 %cond, label %while.body, label %while.end, !dbg !292

while.body:                                       ; preds = %while.cond
  %task = alloca i64, align 8, !dbg !293
  %exec4 = load ptr, ptr %exec, align 8, !dbg !293
  %v.i645 = ptrtoint ptr %exec4 to i64, !dbg !293
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !293
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !293
  %tasks8 = load i64, ptr %field7, align 8, !dbg !293
  %i9 = load i64, ptr %i, align 8, !dbg !293
  %idx = call i64 @List.__index(i64 %tasks8, i64 %i9), !dbg !293
  store i64 %idx, ptr %task, align 8, !dbg !293
    #dbg_declare(ptr %task, !285, !DIExpression(), !294)
  %task10 = load i64, ptr %task, align 8, !dbg !293
  %call11 = call i64 @task_is_pending(i64 %task10), !dbg !293
  %cond12 = trunc i64 %call11 to i1, !dbg !293
  br i1 %cond12, label %then, label %else, !dbg !293

while.end:                                        ; preds = %while.cond
  %new_tasks28 = load i64, ptr %new_tasks, align 8, !dbg !295
  %exec29 = load ptr, ptr %exec, align 8, !dbg !295
  %v.i6430 = ptrtoint ptr %exec29 to i64, !dbg !295
  %s.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !295
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 2, !dbg !295
  store i64 %new_tasks28, ptr %field32, align 8, !dbg !295
  %exec33 = load ptr, ptr %exec, align 8, !dbg !295
  %v.i6434 = ptrtoint ptr %exec33 to i64, !dbg !295
  %s.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !295
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 3, !dbg !295
  %run_queue = load i64, ptr %field36, align 8, !dbg !295
  %a.ptr = inttoptr i64 %run_queue to ptr, !dbg !295
  call void @run_queue_clear(ptr %a.ptr), !dbg !295
  ret void, !dbg !295

then:                                             ; preds = %while.body
  %task13 = load i64, ptr %task, align 8, !dbg !293
  %call14 = call i64 @task_cancel(i64 %task13), !dbg !293
  %exec15 = load ptr, ptr %exec, align 8, !dbg !296
  %v.i6416 = ptrtoint ptr %exec15 to i64, !dbg !296
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !296
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 7, !dbg !296
  %cancelled_count = load i64, ptr %field18, align 8, !dbg !296
  %add = add i64 %cancelled_count, 1, !dbg !296
  %exec19 = load ptr, ptr %exec, align 8, !dbg !296
  %v.i6420 = ptrtoint ptr %exec19 to i64, !dbg !296
  %s.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !296
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 7, !dbg !296
  store i64 %add, ptr %field22, align 8, !dbg !296
  br label %merge, !dbg !296

else:                                             ; preds = %while.body
  br label %merge, !dbg !296

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !296
  %new_tasks23 = load i64, ptr %new_tasks, align 8, !dbg !296
  %task24 = load i64, ptr %task, align 8, !dbg !296
  %call25 = call i64 @List.push(i64 %new_tasks23, i64 %task24), !dbg !296
  %i26 = load i64, ptr %i, align 8, !dbg !297
  %add27 = add i64 %i26, 1, !dbg !297
  store i64 %add27, ptr %i, align 8, !dbg !297
  br label %while.cond, !dbg !297
}

define ptr @executor_summary(ptr %0) !dbg !298 {
entry:
  %exec = alloca ptr, align 8, !dbg !295
  store ptr %0, ptr %exec, align 8, !dbg !295
  %exec1 = load ptr, ptr %exec, align 8, !dbg !304
  %v.i64 = ptrtoint ptr %exec1 to i64, !dbg !304
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !304
  %call = call i64 @executor_task_count(ptr %a.ptr), !dbg !304
  %total = alloca i64, align 8, !dbg !304
  store i64 %call, ptr %total, align 8, !dbg !304
    #dbg_declare(ptr %total, !300, !DIExpression(), !305)
  %exec2 = load ptr, ptr %exec, align 8, !dbg !306
  %v.i643 = ptrtoint ptr %exec2 to i64, !dbg !306
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !306
  %call5 = call i64 @executor_pending_count(ptr %a.ptr4), !dbg !306
  %pending = alloca i64, align 8, !dbg !306
  store i64 %call5, ptr %pending, align 8, !dbg !306
    #dbg_declare(ptr %pending, !301, !DIExpression(), !307)
  %exec6 = load ptr, ptr %exec, align 8, !dbg !308
  %v.i647 = ptrtoint ptr %exec6 to i64, !dbg !308
  %s.ptr = inttoptr i64 %v.i647 to ptr, !dbg !308
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !308
  %run_queue = load i64, ptr %field, align 8, !dbg !308
  %a.ptr8 = inttoptr i64 %run_queue to ptr, !dbg !308
  %call9 = call i64 @run_queue_len(ptr %a.ptr8), !dbg !308
  %qlen = alloca i64, align 8, !dbg !308
  store i64 %call9, ptr %qlen, align 8, !dbg !308
    #dbg_declare(ptr %qlen, !302, !DIExpression(), !309)
  %exec10 = load ptr, ptr %exec, align 8, !dbg !310
  %v.i6411 = ptrtoint ptr %exec10 to i64, !dbg !310
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !310
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 6, !dbg !310
  %completed_count = load i64, ptr %field13, align 8, !dbg !310
  %completed = alloca i64, align 8, !dbg !310
  store i64 %completed_count, ptr %completed, align 8, !dbg !310
    #dbg_declare(ptr %completed, !303, !DIExpression(), !311)
  %istr = call ptr @__vela_i64_to_string(i64 %call), !dbg !312
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !312
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !312
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !312
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !312
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !312
  %istr16 = call ptr @__vela_i64_to_string(i64 %call5), !dbg !312
  %istr.i6417 = ptrtoint ptr %istr16 to i64, !dbg !312
  %concat18 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 %istr.i6417), !dbg !312
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !312
  %concat20 = call ptr @__vela_string_concat(i64 %concat.i6419, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !312
  %concat.i6421 = ptrtoint ptr %concat20 to i64, !dbg !312
  %istr22 = call ptr @__vela_i64_to_string(i64 %call9), !dbg !312
  %istr.i6423 = ptrtoint ptr %istr22 to i64, !dbg !312
  %concat24 = call ptr @__vela_string_concat(i64 %concat.i6421, i64 %istr.i6423), !dbg !312
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !312
  %concat26 = call ptr @__vela_string_concat(i64 %concat.i6425, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !312
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !312
  %istr28 = call ptr @__vela_i64_to_string(i64 %completed_count), !dbg !312
  %istr.i6429 = ptrtoint ptr %istr28 to i64, !dbg !312
  %concat30 = call ptr @__vela_string_concat(i64 %concat.i6427, i64 %istr.i6429), !dbg !312
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !312
  %concat32 = call ptr @__vela_string_concat(i64 %concat.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !312
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !312
  %ret.ptr = inttoptr i64 %concat.i6433 to ptr, !dbg !312
  ret ptr %ret.ptr, !dbg !312
}

define i64 @executor_run_queue_len(ptr %0) !dbg !313 {
entry:
  %exec = alloca ptr, align 8, !dbg !312
  store ptr %0, ptr %exec, align 8, !dbg !312
  %exec1 = load ptr, ptr %exec, align 8, !dbg !314
  %v.i64 = ptrtoint ptr %exec1 to i64, !dbg !314
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !314
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !314
  %run_queue = load i64, ptr %field, align 8, !dbg !314
  %a.ptr = inttoptr i64 %run_queue to ptr, !dbg !314
  %call = call i64 @run_queue_len(ptr %a.ptr), !dbg !314
  ret i64 %call, !dbg !314
}

define i64 @BasicExecutor.spawn(ptr %0, i64 %1, i64 %2) !dbg !315 {
entry:
  %self = alloca ptr, align 8, !dbg !314
  store ptr %0, ptr %self, align 8, !dbg !314
  %poll_fn = alloca i64, align 8, !dbg !314
  store i64 %1, ptr %poll_fn, align 8, !dbg !314
  %task_data = alloca i64, align 8, !dbg !314
  store i64 %2, ptr %task_data, align 8, !dbg !314
  %self1 = load ptr, ptr %self, align 8, !dbg !316
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !316
  %poll_fn2 = load i64, ptr %poll_fn, align 8, !dbg !316
  %task_data3 = load i64, ptr %task_data, align 8, !dbg !316
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !316
  %call = call i64 @executor_spawn(ptr %a.ptr, i64 %poll_fn2, i64 %task_data3), !dbg !316
  ret i64 %call, !dbg !316
}

define void @BasicExecutor.wake(ptr %0, i64 %1) !dbg !317 {
entry:
  %self = alloca ptr, align 8, !dbg !316
  store ptr %0, ptr %self, align 8, !dbg !316
  %task_id = alloca i64, align 8, !dbg !316
  store i64 %1, ptr %task_id, align 8, !dbg !316
  %self1 = load ptr, ptr %self, align 8, !dbg !316
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !316
  %task_id2 = load i64, ptr %task_id, align 8, !dbg !316
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !316
  call void @executor_wake(ptr %a.ptr, i64 %task_id2), !dbg !316
  ret void, !dbg !316
}

define i64 @BasicExecutor.poll_once(ptr %0) !dbg !318 {
entry:
  %self = alloca ptr, align 8, !dbg !316
  store ptr %0, ptr %self, align 8, !dbg !316
  %self1 = load ptr, ptr %self, align 8, !dbg !319
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !319
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !319
  %call = call i64 @executor_poll_once(ptr %a.ptr), !dbg !319
  ret i64 %call, !dbg !319
}

define i64 @BasicExecutor.task_count(ptr %0) !dbg !320 {
entry:
  %self = alloca ptr, align 8, !dbg !319
  store ptr %0, ptr %self, align 8, !dbg !319
  %self1 = load ptr, ptr %self, align 8, !dbg !321
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !321
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !321
  %call = call i64 @executor_task_count(ptr %a.ptr), !dbg !321
  ret i64 %call, !dbg !321
}

define i1 @BasicExecutor.is_idle(ptr %0) !dbg !322 {
entry:
  %self = alloca ptr, align 8, !dbg !321
  store ptr %0, ptr %self, align 8, !dbg !321
  %self1 = load ptr, ptr %self, align 8, !dbg !323
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !323
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !323
  %call = call i1 @executor_is_idle(ptr %a.ptr), !dbg !323
  %p.nat = zext i1 %call to i64, !dbg !323
  %r.i1 = trunc i64 %p.nat to i1, !dbg !323
  ret i1 %r.i1, !dbg !323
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
!9 = !DILocation(line: 110, scope: !2)
!10 = !DILocation(line: 112, column: 23, scope: !2)
!11 = !DILocation(line: 114, column: 5, scope: !2)
!12 = distinct !DISubprogram(name: "default_executor_config", linkageName: "default_executor_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 122, column: 5, scope: !12)
!14 = distinct !DISubprogram(name: "executor_config_summary", linkageName: "executor_config_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 127, column: 5, scope: !14)
!16 = distinct !DISubprogram(name: "new_run_queue", linkageName: "new_run_queue", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 145, column: 5, scope: !16)
!18 = distinct !DISubprogram(name: "run_queue_push", linkageName: "run_queue_push", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = distinct !DISubprogram(name: "run_queue_pop", linkageName: "run_queue_pop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !20)
!20 = !{!21, !22, !23, !24}
!21 = !DILocalVariable(name: "len", scope: !19, file: !1, line: 162, type: !7)
!22 = !DILocalVariable(name: "result", scope: !19, file: !1, line: 166, type: !7)
!23 = !DILocalVariable(name: "new_entries", scope: !19, file: !1, line: 168, type: !7)
!24 = !DILocalVariable(name: "i", scope: !19, file: !1, line: 169, type: !7)
!25 = !DILocation(line: 162, column: 5, scope: !19)
!26 = !DILocation(line: 162, scope: !19)
!27 = !DILocation(line: 164, column: 9, scope: !19)
!28 = !DILocation(line: 166, column: 5, scope: !19)
!29 = !DILocation(line: 166, scope: !19)
!30 = !DILocation(line: 168, column: 5, scope: !19)
!31 = !DILocation(line: 168, scope: !19)
!32 = !DILocation(line: 169, column: 5, scope: !19)
!33 = !DILocation(line: 169, scope: !19)
!34 = !DILocation(line: 170, column: 5, scope: !19)
!35 = !DILocation(line: 172, column: 11, scope: !19)
!36 = !DILocation(line: 174, column: 16, scope: !19)
!37 = !DILocation(line: 175, column: 5, scope: !19)
!38 = distinct !DISubprogram(name: "run_queue_is_empty", linkageName: "run_queue_is_empty", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = !DILocation(line: 180, column: 5, scope: !38)
!40 = distinct !DISubprogram(name: "run_queue_len", linkageName: "run_queue_len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !41)
!41 = !{!42, !43, !44}
!42 = !DILocalVariable(name: "count", scope: !40, file: !1, line: 187, type: !7)
!43 = !DILocalVariable(name: "i", scope: !40, file: !1, line: 188, type: !7)
!44 = !DILocalVariable(name: "len", scope: !40, file: !1, line: 189, type: !7)
!45 = !DILocation(line: 187, column: 5, scope: !40)
!46 = !DILocation(line: 187, scope: !40)
!47 = !DILocation(line: 188, column: 5, scope: !40)
!48 = !DILocation(line: 188, scope: !40)
!49 = !DILocation(line: 189, column: 5, scope: !40)
!50 = !DILocation(line: 189, scope: !40)
!51 = !DILocation(line: 190, column: 5, scope: !40)
!52 = !DILocation(line: 191, column: 15, scope: !40)
!53 = !DILocation(line: 192, column: 11, scope: !40)
!54 = !DILocation(line: 194, column: 5, scope: !40)
!55 = distinct !DISubprogram(name: "run_queue_clear", linkageName: "run_queue_clear", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!56 = !DILocation(line: 199, column: 16, scope: !55)
!57 = distinct !DISubprogram(name: "run_queue_contains", linkageName: "run_queue_contains", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !58)
!58 = !{!59, !60}
!59 = !DILocalVariable(name: "i", scope: !57, file: !1, line: 205, type: !7)
!60 = !DILocalVariable(name: "len", scope: !57, file: !1, line: 206, type: !7)
!61 = !DILocation(line: 205, column: 5, scope: !57)
!62 = !DILocation(line: 205, scope: !57)
!63 = !DILocation(line: 206, column: 5, scope: !57)
!64 = !DILocation(line: 206, scope: !57)
!65 = !DILocation(line: 207, column: 5, scope: !57)
!66 = !DILocation(line: 213, column: 5, scope: !57)
!67 = !DILocation(line: 209, column: 13, scope: !57)
!68 = !DILocation(line: 211, column: 11, scope: !57)
!69 = distinct !DISubprogram(name: "new_basic_executor", linkageName: "new_basic_executor", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !70)
!70 = !{!71}
!71 = !DILocalVariable(name: "copied_config", scope: !69, file: !1, line: 249, type: !7)
!72 = !DILocation(line: 249, column: 5, scope: !69)
!73 = !DILocation(line: 249, scope: !69)
!74 = !DILocation(line: 250, column: 5, scope: !69)
!75 = distinct !DISubprogram(name: "new_basic_executor_named", linkageName: "new_basic_executor_named", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !76)
!76 = !{!77}
!77 = !DILocalVariable(name: "config", scope: !75, file: !1, line: 265, type: !7)
!78 = !DILocation(line: 265, column: 5, scope: !75)
!79 = !DILocation(line: 265, scope: !75)
!80 = !DILocation(line: 266, column: 5, scope: !75)
!81 = distinct !DISubprogram(name: "executor_find_task_index", linkageName: "executor_find_task_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !82)
!82 = !{!83, !84}
!83 = !DILocalVariable(name: "i", scope: !81, file: !1, line: 285, type: !7)
!84 = !DILocalVariable(name: "len", scope: !81, file: !1, line: 286, type: !7)
!85 = !DILocation(line: 285, column: 5, scope: !81)
!86 = !DILocation(line: 285, scope: !81)
!87 = !DILocation(line: 286, column: 5, scope: !81)
!88 = !DILocation(line: 286, scope: !81)
!89 = !DILocation(line: 287, column: 5, scope: !81)
!90 = !DILocation(line: 293, column: 5, scope: !81)
!91 = !DILocation(line: 289, column: 13, scope: !81)
!92 = !DILocation(line: 291, column: 11, scope: !81)
!93 = distinct !DISubprogram(name: "executor_replace_task", linkageName: "executor_replace_task", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !94)
!94 = !{!95, !96, !97}
!95 = !DILocalVariable(name: "new_tasks", scope: !93, file: !1, line: 301, type: !7)
!96 = !DILocalVariable(name: "i", scope: !93, file: !1, line: 302, type: !7)
!97 = !DILocalVariable(name: "len", scope: !93, file: !1, line: 303, type: !7)
!98 = !DILocation(line: 301, column: 5, scope: !93)
!99 = !DILocation(line: 301, scope: !93)
!100 = !DILocation(line: 302, column: 5, scope: !93)
!101 = !DILocation(line: 302, scope: !93)
!102 = !DILocation(line: 303, column: 5, scope: !93)
!103 = !DILocation(line: 303, scope: !93)
!104 = !DILocation(line: 304, column: 5, scope: !93)
!105 = !DILocation(line: 312, column: 16, scope: !93)
!106 = !DILocation(line: 310, column: 11, scope: !93)
!107 = distinct !DISubprogram(name: "executor_task_count_as_u64", linkageName: "executor_task_count_as_u64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !108)
!108 = !{!109, !110, !111}
!109 = !DILocalVariable(name: "count", scope: !107, file: !1, line: 319, type: !7)
!110 = !DILocalVariable(name: "i", scope: !107, file: !1, line: 320, type: !7)
!111 = !DILocalVariable(name: "len", scope: !107, file: !1, line: 321, type: !7)
!112 = !DILocation(line: 319, column: 5, scope: !107)
!113 = !DILocation(line: 319, scope: !107)
!114 = !DILocation(line: 320, column: 5, scope: !107)
!115 = !DILocation(line: 320, scope: !107)
!116 = !DILocation(line: 321, column: 5, scope: !107)
!117 = !DILocation(line: 321, scope: !107)
!118 = !DILocation(line: 322, column: 5, scope: !107)
!119 = !DILocation(line: 323, column: 15, scope: !107)
!120 = !DILocation(line: 324, column: 11, scope: !107)
!121 = !DILocation(line: 326, column: 5, scope: !107)
!122 = distinct !DISubprogram(name: "executor_make_task", linkageName: "executor_make_task", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!123 = !DILocation(line: 332, column: 5, scope: !122)
!124 = distinct !DISubprogram(name: "executor_spawn", linkageName: "executor_spawn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !125)
!125 = !{!126, !127, !128}
!126 = !DILocalVariable(name: "current_count", scope: !124, file: !1, line: 356, type: !7)
!127 = !DILocalVariable(name: "id", scope: !124, file: !1, line: 361, type: !7)
!128 = !DILocalVariable(name: "task", scope: !124, file: !1, line: 364, type: !7)
!129 = !DILocation(line: 356, column: 5, scope: !124)
!130 = !DILocation(line: 356, scope: !124)
!131 = !DILocation(line: 358, column: 9, scope: !124)
!132 = !DILocation(line: 361, column: 5, scope: !124)
!133 = !DILocation(line: 361, scope: !124)
!134 = !DILocation(line: 362, column: 18, scope: !124)
!135 = !DILocation(line: 364, column: 5, scope: !124)
!136 = !DILocation(line: 364, scope: !124)
!137 = !DILocation(line: 368, column: 5, scope: !124)
!138 = distinct !DISubprogram(name: "executor_wake", linkageName: "executor_wake", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !139)
!139 = !{!140, !141}
!140 = !DILocalVariable(name: "idx", scope: !138, file: !1, line: 381, type: !7)
!141 = !DILocalVariable(name: "task_ref", scope: !138, file: !1, line: 385, type: !7)
!142 = !DILocation(line: 381, column: 5, scope: !138)
!143 = !DILocation(line: 381, scope: !138)
!144 = !DILocation(line: 383, column: 9, scope: !138)
!145 = !DILocation(line: 385, column: 5, scope: !138)
!146 = !DILocation(line: 385, scope: !138)
!147 = distinct !DISubprogram(name: "executor_poll_once", linkageName: "executor_poll_once", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !148)
!148 = !{!149, !150, !151, !152, !153}
!149 = !DILocalVariable(name: "task_id", scope: !147, file: !1, line: 412, type: !7)
!150 = !DILocalVariable(name: "idx", scope: !147, file: !1, line: 417, type: !7)
!151 = !DILocalVariable(name: "task", scope: !147, file: !1, line: 425, type: !7)
!152 = !DILocalVariable(name: "waker", scope: !147, file: !1, line: 440, type: !7)
!153 = !DILocalVariable(name: "result", scope: !147, file: !1, line: 444, type: !7)
!154 = !DILocation(line: 412, column: 5, scope: !147)
!155 = !DILocation(line: 412, scope: !147)
!156 = !DILocation(line: 414, column: 9, scope: !147)
!157 = !DILocation(line: 417, column: 5, scope: !147)
!158 = !DILocation(line: 417, scope: !147)
!159 = !DILocation(line: 420, column: 9, scope: !147)
!160 = !DILocation(line: 425, column: 5, scope: !147)
!161 = !DILocation(line: 425, scope: !147)
!162 = !DILocation(line: 429, column: 9, scope: !147)
!163 = !DILocation(line: 440, column: 5, scope: !147)
!164 = !DILocation(line: 440, scope: !147)
!165 = !DILocation(line: 444, column: 5, scope: !147)
!166 = !DILocation(line: 444, scope: !147)
!167 = !DILocation(line: 449, column: 30, scope: !147)
!168 = !DILocation(line: 464, column: 5, scope: !147)
!169 = distinct !DISubprogram(name: "executor_run_until_complete", linkageName: "executor_run_until_complete", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !170)
!170 = !{!171, !172, !173, !174, !175, !176, !177}
!171 = !DILocalVariable(name: "qi", scope: !169, file: !1, line: 489, type: !7)
!172 = !DILocalVariable(name: "qlen", scope: !169, file: !1, line: 490, type: !7)
!173 = !DILocalVariable(name: "t", scope: !169, file: !1, line: 492, type: !7)
!174 = !DILocalVariable(name: "queued_task_id", scope: !169, file: !1, line: 495, type: !7)
!175 = !DILocalVariable(name: "iterations", scope: !169, file: !1, line: 506, type: !7)
!176 = !DILocalVariable(name: "done", scope: !169, file: !1, line: 507, type: !7)
!177 = !DILocalVariable(name: "polled_id", scope: !169, file: !1, line: 518, type: !7)
!178 = !DILocation(line: 484, column: 21, scope: !169)
!179 = !DILocation(line: 489, column: 5, scope: !169)
!180 = !DILocation(line: 489, scope: !169)
!181 = !DILocation(line: 490, column: 5, scope: !169)
!182 = !DILocation(line: 490, scope: !169)
!183 = !DILocation(line: 491, column: 5, scope: !169)
!184 = !DILocation(line: 492, column: 9, scope: !169)
!185 = !DILocation(line: 492, scope: !169)
!186 = !DILocation(line: 506, column: 5, scope: !169)
!187 = !DILocation(line: 506, scope: !169)
!188 = !DILocation(line: 507, column: 5, scope: !169)
!189 = !DILocation(line: 507, scope: !169)
!190 = !DILocation(line: 508, column: 5, scope: !169)
!191 = !DILocation(line: 495, column: 17, scope: !169)
!192 = !DILocation(line: 502, column: 12, scope: !169)
!193 = !DILocation(line: 495, scope: !169)
!194 = !DILocation(line: 528, column: 21, scope: !169)
!195 = !DILocation(line: 511, column: 18, scope: !169)
!196 = !DILocation(line: 524, column: 24, scope: !169)
!197 = !DILocation(line: 516, column: 18, scope: !169)
!198 = !DILocation(line: 518, column: 13, scope: !169)
!199 = !DILocation(line: 518, scope: !169)
!200 = !DILocation(line: 522, column: 22, scope: !169)
!201 = distinct !DISubprogram(name: "executor_task_count", linkageName: "executor_task_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!202 = !DILocation(line: 538, column: 5, scope: !201)
!203 = distinct !DISubprogram(name: "executor_completed_count", linkageName: "executor_completed_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!204 = !DILocation(line: 544, column: 5, scope: !203)
!205 = distinct !DISubprogram(name: "executor_cancelled_count", linkageName: "executor_cancelled_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!206 = !DILocation(line: 550, column: 5, scope: !205)
!207 = distinct !DISubprogram(name: "executor_pending_count", linkageName: "executor_pending_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !208)
!208 = !{!209, !210, !211}
!209 = !DILocalVariable(name: "count", scope: !207, file: !1, line: 556, type: !7)
!210 = !DILocalVariable(name: "i", scope: !207, file: !1, line: 557, type: !7)
!211 = !DILocalVariable(name: "len", scope: !207, file: !1, line: 558, type: !7)
!212 = !DILocation(line: 556, column: 5, scope: !207)
!213 = !DILocation(line: 556, scope: !207)
!214 = !DILocation(line: 557, column: 5, scope: !207)
!215 = !DILocation(line: 557, scope: !207)
!216 = !DILocation(line: 558, column: 5, scope: !207)
!217 = !DILocation(line: 558, scope: !207)
!218 = !DILocation(line: 559, column: 5, scope: !207)
!219 = !DILocation(line: 565, column: 5, scope: !207)
!220 = !DILocation(line: 561, column: 19, scope: !207)
!221 = !DILocation(line: 563, column: 11, scope: !207)
!222 = distinct !DISubprogram(name: "executor_is_idle", linkageName: "executor_is_idle", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !223)
!223 = !{!224, !225}
!224 = !DILocalVariable(name: "i", scope: !222, file: !1, line: 574, type: !7)
!225 = !DILocalVariable(name: "len", scope: !222, file: !1, line: 575, type: !7)
!226 = !DILocation(line: 572, column: 9, scope: !222)
!227 = !DILocation(line: 574, column: 5, scope: !222)
!228 = !DILocation(line: 574, scope: !222)
!229 = !DILocation(line: 575, column: 5, scope: !222)
!230 = !DILocation(line: 575, scope: !222)
!231 = !DILocation(line: 576, column: 5, scope: !222)
!232 = !DILocation(line: 582, column: 5, scope: !222)
!233 = !DILocation(line: 578, column: 13, scope: !222)
!234 = !DILocation(line: 580, column: 11, scope: !222)
!235 = distinct !DISubprogram(name: "executor_all_complete", linkageName: "executor_all_complete", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !236)
!236 = !{!237, !238}
!237 = !DILocalVariable(name: "len", scope: !235, file: !1, line: 588, type: !7)
!238 = !DILocalVariable(name: "i", scope: !235, file: !1, line: 592, type: !7)
!239 = !DILocation(line: 588, column: 5, scope: !235)
!240 = !DILocation(line: 588, scope: !235)
!241 = !DILocation(line: 590, column: 9, scope: !235)
!242 = !DILocation(line: 592, column: 5, scope: !235)
!243 = !DILocation(line: 592, scope: !235)
!244 = !DILocation(line: 593, column: 5, scope: !235)
!245 = !DILocation(line: 599, column: 5, scope: !235)
!246 = !DILocation(line: 595, column: 13, scope: !235)
!247 = !DILocation(line: 597, column: 11, scope: !235)
!248 = distinct !DISubprogram(name: "executor_has_task", linkageName: "executor_has_task", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!249 = !DILocation(line: 605, column: 5, scope: !248)
!250 = distinct !DISubprogram(name: "executor_get_task_result", linkageName: "executor_get_task_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !251)
!251 = !{!252, !253}
!252 = !DILocalVariable(name: "idx", scope: !250, file: !1, line: 611, type: !7)
!253 = !DILocalVariable(name: "task_ref", scope: !250, file: !1, line: 615, type: !7)
!254 = !DILocation(line: 611, column: 5, scope: !250)
!255 = !DILocation(line: 611, scope: !250)
!256 = !DILocation(line: 613, column: 9, scope: !250)
!257 = !DILocation(line: 615, column: 5, scope: !250)
!258 = !DILocation(line: 615, scope: !250)
!259 = !DILocation(line: 617, column: 9, scope: !250)
!260 = !DILocation(line: 619, column: 5, scope: !250)
!261 = distinct !DISubprogram(name: "executor_get_task_state", linkageName: "executor_get_task_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !262)
!262 = !{!263}
!263 = !DILocalVariable(name: "idx", scope: !261, file: !1, line: 625, type: !7)
!264 = !DILocation(line: 625, column: 5, scope: !261)
!265 = !DILocation(line: 625, scope: !261)
!266 = !DILocation(line: 627, column: 9, scope: !261)
!267 = !DILocation(line: 629, column: 5, scope: !261)
!268 = distinct !DISubprogram(name: "executor_cancel_task", linkageName: "executor_cancel_task", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !269)
!269 = !{!270, !271}
!270 = !DILocalVariable(name: "idx", scope: !268, file: !1, line: 640, type: !7)
!271 = !DILocalVariable(name: "task", scope: !268, file: !1, line: 644, type: !7)
!272 = !DILocation(line: 640, column: 5, scope: !268)
!273 = !DILocation(line: 640, scope: !268)
!274 = !DILocation(line: 642, column: 9, scope: !268)
!275 = !DILocation(line: 644, column: 5, scope: !268)
!276 = !DILocation(line: 644, scope: !268)
!277 = !DILocation(line: 646, column: 9, scope: !268)
!278 = !DILocation(line: 650, column: 26, scope: !268)
!279 = !DILocation(line: 651, column: 5, scope: !268)
!280 = distinct !DISubprogram(name: "executor_cancel_all", linkageName: "executor_cancel_all", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !281)
!281 = !{!282, !283, !284, !285}
!282 = !DILocalVariable(name: "new_tasks", scope: !280, file: !1, line: 658, type: !7)
!283 = !DILocalVariable(name: "i", scope: !280, file: !1, line: 659, type: !7)
!284 = !DILocalVariable(name: "len", scope: !280, file: !1, line: 660, type: !7)
!285 = !DILocalVariable(name: "task", scope: !280, file: !1, line: 662, type: !7)
!286 = !DILocation(line: 658, column: 5, scope: !280)
!287 = !DILocation(line: 658, scope: !280)
!288 = !DILocation(line: 659, column: 5, scope: !280)
!289 = !DILocation(line: 659, scope: !280)
!290 = !DILocation(line: 660, column: 5, scope: !280)
!291 = !DILocation(line: 660, scope: !280)
!292 = !DILocation(line: 661, column: 5, scope: !280)
!293 = !DILocation(line: 662, column: 9, scope: !280)
!294 = !DILocation(line: 662, scope: !280)
!295 = !DILocation(line: 670, column: 16, scope: !280)
!296 = !DILocation(line: 665, column: 34, scope: !280)
!297 = !DILocation(line: 668, column: 11, scope: !280)
!298 = distinct !DISubprogram(name: "executor_summary", linkageName: "executor_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !299)
!299 = !{!300, !301, !302, !303}
!300 = !DILocalVariable(name: "total", scope: !298, file: !1, line: 680, type: !7)
!301 = !DILocalVariable(name: "pending", scope: !298, file: !1, line: 681, type: !7)
!302 = !DILocalVariable(name: "qlen", scope: !298, file: !1, line: 682, type: !7)
!303 = !DILocalVariable(name: "completed", scope: !298, file: !1, line: 683, type: !7)
!304 = !DILocation(line: 680, column: 5, scope: !298)
!305 = !DILocation(line: 680, scope: !298)
!306 = !DILocation(line: 681, column: 5, scope: !298)
!307 = !DILocation(line: 681, scope: !298)
!308 = !DILocation(line: 682, column: 5, scope: !298)
!309 = !DILocation(line: 682, scope: !298)
!310 = !DILocation(line: 683, column: 5, scope: !298)
!311 = !DILocation(line: 683, scope: !298)
!312 = !DILocation(line: 684, column: 5, scope: !298)
!313 = distinct !DISubprogram(name: "executor_run_queue_len", linkageName: "executor_run_queue_len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!314 = !DILocation(line: 690, column: 5, scope: !313)
!315 = distinct !DISubprogram(name: "BasicExecutor.spawn", linkageName: "BasicExecutor.spawn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!316 = !DILocation(line: 699, column: 9, scope: !315)
!317 = distinct !DISubprogram(name: "BasicExecutor.wake", linkageName: "BasicExecutor.wake", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!318 = distinct !DISubprogram(name: "BasicExecutor.poll_once", linkageName: "BasicExecutor.poll_once", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!319 = !DILocation(line: 707, column: 9, scope: !318)
!320 = distinct !DISubprogram(name: "BasicExecutor.task_count", linkageName: "BasicExecutor.task_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!321 = !DILocation(line: 711, column: 9, scope: !320)
!322 = distinct !DISubprogram(name: "BasicExecutor.is_idle", linkageName: "BasicExecutor.is_idle", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!323 = !DILocation(line: 715, column: 9, scope: !322)
