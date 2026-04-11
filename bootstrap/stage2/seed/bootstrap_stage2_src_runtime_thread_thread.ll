; ModuleID = 'bootstrap/stage2/src/runtime/thread/thread.vl'
source_filename = "bootstrap/stage2/src/runtime/thread/thread.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@DEFAULT_STACK_SIZE = constant i64 2097152
@MIN_STACK_SIZE = constant i64 16384
@MAX_STACK_SIZE = constant i64 1073741824
@MAX_THREADS_DEFAULT = constant i64 256
@MAX_THREAD_GROUP_SIZE = constant i64 4096
@INVALID_THREAD_INDEX = constant i64 -1
@NO_ERROR = constant i64 0
@CPU_AFFINITY_ALL_MASK = constant i64 -1
@CPU_AFFINITY_NONE_MASK = constant i64 0
@MAX_CPU_ID = constant i64 63
@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"Created\00" }>
@.vstr.2 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"Running\00" }>
@.vstr.3 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Suspended\00" }>
@.vstr.4 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Completed\00" }>
@.vstr.5 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Failed\00" }>
@.vstr.6 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"Detached\00" }>
@.vstr.7 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"Low\00" }>
@.vstr.8 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Normal\00" }>
@.vstr.9 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"High\00" }>
@.vstr.10 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"Realtime\00" }>
@.vstr.11 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"ThreadConfig(name=\00" }>
@.vstr.12 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", stack=\00" }>
@.vstr.13 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c", priority=\00" }>
@.vstr.14 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c", cpus=\00" }>
@.vstr.15 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.16 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"Thread(id=\00" }>
@.vstr.17 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", state=\00" }>
@.vstr.18 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", error=\00" }>
@.vstr.19 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.20 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"ThreadGroup(name=\00" }>
@.vstr.21 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c", threads=\00" }>
@.vstr.22 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c", completed=\00" }>
@.vstr.23 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c", failed=\00" }>
@.vstr.24 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>

define i64 @ThreadPriority.Low() {
entry:
  ret i64 0
}

define i64 @ThreadPriority.Normal() {
entry:
  ret i64 1
}

define i64 @ThreadPriority.High() {
entry:
  ret i64 2
}

define i64 @ThreadPriority.Realtime() {
entry:
  ret i64 3
}

define i64 @ThreadState.Created() {
entry:
  ret i64 0
}

define i64 @ThreadState.Running() {
entry:
  ret i64 1
}

define i64 @ThreadState.Suspended() {
entry:
  ret i64 2
}

define i64 @ThreadState.Completed() {
entry:
  ret i64 3
}

define i64 @ThreadState.Failed() {
entry:
  ret i64 4
}

define i64 @ThreadState.Detached() {
entry:
  ret i64 5
}

define i64 @CpuAffinity.__field_get_mask(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  %mask = load i64, ptr %f.ptr, align 8
  ret i64 %mask
}

define i64 @CpuAffinity.__field_set_mask(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ThreadConfig.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @ThreadConfig.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ThreadConfig.__field_get_stack_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %stack_size = load i64, ptr %f.ptr, align 8
  ret i64 %stack_size
}

define i64 @ThreadConfig.__field_set_stack_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ThreadConfig.__field_get_priority(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %priority = load i64, ptr %f.ptr, align 8
  ret i64 %priority
}

define i64 @ThreadConfig.__field_set_priority(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ThreadConfig.__field_get_affinity(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %affinity = load i64, ptr %f.ptr, align 8
  ret i64 %affinity
}

define i64 @ThreadConfig.__field_set_affinity(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ThreadConfig.__field_get_is_detached(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %is_detached = load i64, ptr %f.ptr, align 8
  ret i64 %is_detached
}

define i64 @ThreadConfig.__field_set_is_detached(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ThreadHandle.__field_get_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %id = load i64, ptr %f.ptr, align 8
  ret i64 %id
}

define i64 @ThreadHandle.__field_set_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ThreadHandle.__field_get_os_handle(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %os_handle = load i64, ptr %f.ptr, align 8
  ret i64 %os_handle
}

define i64 @ThreadHandle.__field_set_os_handle(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ThreadHandle.__field_get_state(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %state = load i64, ptr %f.ptr, align 8
  ret i64 %state
}

define i64 @ThreadHandle.__field_set_state(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ThreadHandle.__field_get_config(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %config = load i64, ptr %f.ptr, align 8
  ret i64 %config
}

define i64 @ThreadHandle.__field_set_config(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ThreadHandle.__field_get_result(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %result = load i64, ptr %f.ptr, align 8
  ret i64 %result
}

define i64 @ThreadHandle.__field_set_result(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ThreadHandle.__field_get_error_code(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %error_code = load i64, ptr %f.ptr, align 8
  ret i64 %error_code
}

define i64 @ThreadHandle.__field_set_error_code(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ThreadGroup.__field_get_threads(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %threads = load i64, ptr %f.ptr, align 8
  ret i64 %threads
}

define i64 @ThreadGroup.__field_set_threads(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ThreadGroup.__field_get_max_threads(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %max_threads = load i64, ptr %f.ptr, align 8
  ret i64 %max_threads
}

define i64 @ThreadGroup.__field_set_max_threads(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ThreadGroup.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @ThreadGroup.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ThreadGroup.__field_get_is_active(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %is_active = load i64, ptr %f.ptr, align 8
  ret i64 %is_active
}

define i64 @ThreadGroup.__field_set_is_active(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ThreadGroup.__field_get_completed_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %completed_count = load i64, ptr %f.ptr, align 8
  ret i64 %completed_count
}

define i64 @ThreadGroup.__field_set_completed_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ThreadGroup.__field_get_failed_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %failed_count = load i64, ptr %f.ptr, align 8
  ret i64 %failed_count
}

define i64 @ThreadGroup.__field_set_failed_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @cpu_affinity_all() !dbg !2 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !5
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 -1, ptr %field, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare noalias ptr @malloc(i32)

define ptr @cpu_affinity_single(i64 %0) !dbg !6 {
entry:
  %cpu = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %cpu, align 8, !dbg !5
  %cpu1 = load i64, ptr %cpu, align 8, !dbg !5
  %gt = icmp sgt i64 %cpu1, 63, !dbg !5
  %gt.i64 = zext i1 %gt to i64, !dbg !5
  %cond = trunc i64 %gt.i64 to i1, !dbg !5
  br i1 %cond, label %then, label %else, !dbg !5

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !11
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !11
  store i64 0, ptr %field, align 8, !dbg !11
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !11
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !11
  ret ptr %ret.ptr, !dbg !11

else:                                             ; preds = %entry
  br label %merge, !dbg !11

merge:                                            ; preds = %else
  %mask = alloca i64, align 8, !dbg !12
  store i64 1, ptr %mask, align 8, !dbg !12
    #dbg_declare(ptr %mask, !8, !DIExpression(), !13)
  %shift = alloca i64, align 8, !dbg !14
  store i64 0, ptr %shift, align 8, !dbg !14
    #dbg_declare(ptr %shift, !10, !DIExpression(), !15)
  br label %while.cond, !dbg !16

while.cond:                                       ; preds = %while.body, %merge
  %shift2 = load i64, ptr %shift, align 8, !dbg !16
  %cpu3 = load i64, ptr %cpu, align 8, !dbg !16
  %lt = icmp slt i64 %shift2, %cpu3, !dbg !16
  %lt.i64 = zext i1 %lt to i64, !dbg !16
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !16
  br i1 %cond4, label %while.body, label %while.end, !dbg !16

while.body:                                       ; preds = %while.cond
  %mask5 = load i64, ptr %mask, align 8, !dbg !17
  %mul = mul i64 %mask5, 2, !dbg !17
  store i64 %mul, ptr %mask, align 8, !dbg !17
  %shift6 = load i64, ptr %shift, align 8, !dbg !18
  %add = add i64 %shift6, 1, !dbg !18
  store i64 %add, ptr %shift, align 8, !dbg !18
  br label %while.cond, !dbg !18

while.end:                                        ; preds = %while.cond
  %struct7 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !19
  %mask8 = load i64, ptr %mask, align 8, !dbg !19
  %field9 = getelementptr inbounds nuw { i64 }, ptr %struct7, i32 0, i32 0, !dbg !19
  store i64 %mask8, ptr %field9, align 8, !dbg !19
  %struct.i6410 = ptrtoint ptr %struct7 to i64, !dbg !19
  %ret.ptr11 = inttoptr i64 %struct.i6410 to ptr, !dbg !19
  ret ptr %ret.ptr11, !dbg !19
}

define ptr @cpu_affinity_mask(i64 %0) !dbg !20 {
entry:
  %mask = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %mask, align 8, !dbg !19
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !21
  %mask1 = load i64, ptr %mask, align 8, !dbg !21
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !21
  store i64 %mask1, ptr %field, align 8, !dbg !21
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !21
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !21
  ret ptr %ret.ptr, !dbg !21
}

define i1 @cpu_affinity_has(ptr %0, i64 %1) !dbg !22 {
entry:
  %affinity = alloca ptr, align 8, !dbg !21
  store ptr %0, ptr %affinity, align 8, !dbg !21
  %cpu = alloca i64, align 8, !dbg !21
  store i64 %1, ptr %cpu, align 8, !dbg !21
  %cpu1 = load i64, ptr %cpu, align 8, !dbg !21
  %gt = icmp sgt i64 %cpu1, 63, !dbg !21
  %gt.i64 = zext i1 %gt to i64, !dbg !21
  %cond = trunc i64 %gt.i64 to i1, !dbg !21
  br i1 %cond, label %then, label %else, !dbg !21

then:                                             ; preds = %entry
  ret i1 false, !dbg !26

else:                                             ; preds = %entry
  br label %merge, !dbg !26

merge:                                            ; preds = %else
  %bit = alloca i64, align 8, !dbg !27
  store i64 1, ptr %bit, align 8, !dbg !27
    #dbg_declare(ptr %bit, !24, !DIExpression(), !28)
  %shift = alloca i64, align 8, !dbg !29
  store i64 0, ptr %shift, align 8, !dbg !29
    #dbg_declare(ptr %shift, !25, !DIExpression(), !30)
  br label %while.cond, !dbg !31

while.cond:                                       ; preds = %while.body, %merge
  %shift2 = load i64, ptr %shift, align 8, !dbg !31
  %cpu3 = load i64, ptr %cpu, align 8, !dbg !31
  %lt = icmp slt i64 %shift2, %cpu3, !dbg !31
  %lt.i64 = zext i1 %lt to i64, !dbg !31
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !31
  br i1 %cond4, label %while.body, label %while.end, !dbg !31

while.body:                                       ; preds = %while.cond
  %bit5 = load i64, ptr %bit, align 8, !dbg !32
  %mul = mul i64 %bit5, 2, !dbg !32
  store i64 %mul, ptr %bit, align 8, !dbg !32
  %shift6 = load i64, ptr %shift, align 8, !dbg !33
  %add = add i64 %shift6, 1, !dbg !33
  store i64 %add, ptr %shift, align 8, !dbg !33
  br label %while.cond, !dbg !33

while.end:                                        ; preds = %while.cond
  %affinity7 = load ptr, ptr %affinity, align 8, !dbg !34
  %v.i64 = ptrtoint ptr %affinity7 to i64, !dbg !34
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !34
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !34
  %mask = load i64, ptr %field, align 8, !dbg !34
  %bit8 = load i64, ptr %bit, align 8, !dbg !34
  %and = and i64 %mask, %bit8, !dbg !34
  %ne = icmp ne i64 %and, 0, !dbg !34
  %ne.i64 = zext i1 %ne to i64, !dbg !34
  %r.i1 = trunc i64 %ne.i64 to i1, !dbg !34
  ret i1 %r.i1, !dbg !34
}

define i64 @cpu_affinity_count(ptr %0) !dbg !35 {
entry:
  %affinity = alloca ptr, align 8, !dbg !34
  store ptr %0, ptr %affinity, align 8, !dbg !34
  %count = alloca i64, align 8, !dbg !39
  store i64 0, ptr %count, align 8, !dbg !39
    #dbg_declare(ptr %count, !37, !DIExpression(), !40)
  %check = alloca i64, align 8, !dbg !41
  store i64 0, ptr %check, align 8, !dbg !41
    #dbg_declare(ptr %check, !38, !DIExpression(), !42)
  br label %while.cond, !dbg !43

while.cond:                                       ; preds = %merge, %entry
  %check1 = load i64, ptr %check, align 8, !dbg !43
  %le = icmp sle i64 %check1, 63, !dbg !43
  %le.i64 = zext i1 %le to i64, !dbg !43
  %cond = trunc i64 %le.i64 to i1, !dbg !43
  br i1 %cond, label %while.body, label %while.end, !dbg !43

while.body:                                       ; preds = %while.cond
  %affinity2 = load ptr, ptr %affinity, align 8, !dbg !43
  %v.i64 = ptrtoint ptr %affinity2 to i64, !dbg !43
  %check3 = load i64, ptr %check, align 8, !dbg !43
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !43
  %call = call i1 @cpu_affinity_has(ptr %a.ptr, i64 %check3), !dbg !43
  %p.i64 = zext i1 %call to i64, !dbg !43
  %cond4 = trunc i64 %p.i64 to i1, !dbg !43
  br i1 %cond4, label %then, label %else, !dbg !43

while.end:                                        ; preds = %while.cond
  %count8 = load i64, ptr %count, align 8, !dbg !44
  ret i64 %count8, !dbg !44

then:                                             ; preds = %while.body
  %count5 = load i64, ptr %count, align 8, !dbg !45
  %add = add i64 %count5, 1, !dbg !45
  store i64 %add, ptr %count, align 8, !dbg !45
  br label %merge, !dbg !45

else:                                             ; preds = %while.body
  br label %merge, !dbg !45

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !45
  %check6 = load i64, ptr %check, align 8, !dbg !46
  %add7 = add i64 %check6, 1, !dbg !46
  store i64 %add7, ptr %check, align 8, !dbg !46
  br label %while.cond, !dbg !46
}

define ptr @default_thread_config() !dbg !47 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !48
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !48
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !48
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !48
  store i64 2097152, ptr %field1, align 8, !dbg !48
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !48
  store i64 1, ptr %field2, align 8, !dbg !48
  %call = call ptr @cpu_affinity_all(), !dbg !48
  %r.i64 = ptrtoint ptr %call to i64, !dbg !48
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !48
  store i64 %r.i64, ptr %field3, align 8, !dbg !48
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !48
  store i64 0, ptr %field4, align 8, !dbg !48
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !48
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !48
  ret ptr %ret.ptr, !dbg !48
}

define ptr @thread_config_with_name(ptr %0, ptr %1) !dbg !49 {
entry:
  %config = alloca ptr, align 8, !dbg !48
  store ptr %0, ptr %config, align 8, !dbg !48
  %name = alloca ptr, align 8, !dbg !48
  store ptr %1, ptr %name, align 8, !dbg !48
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !50
  %name1 = load ptr, ptr %name, align 8, !dbg !50
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !50
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !50
  store i64 %v.i64, ptr %field, align 8, !dbg !50
  %config2 = load ptr, ptr %config, align 8, !dbg !50
  %v.i643 = ptrtoint ptr %config2 to i64, !dbg !50
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !50
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !50
  %stack_size = load i64, ptr %field4, align 8, !dbg !50
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !50
  store i64 %stack_size, ptr %field5, align 8, !dbg !50
  %config6 = load ptr, ptr %config, align 8, !dbg !50
  %v.i647 = ptrtoint ptr %config6 to i64, !dbg !50
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !50
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !50
  %priority = load i64, ptr %field9, align 8, !dbg !50
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !50
  store i64 %priority, ptr %field10, align 8, !dbg !50
  %config11 = load ptr, ptr %config, align 8, !dbg !50
  %v.i6412 = ptrtoint ptr %config11 to i64, !dbg !50
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !50
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 3, !dbg !50
  %affinity = load i64, ptr %field14, align 8, !dbg !50
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !50
  store i64 %affinity, ptr %field15, align 8, !dbg !50
  %config16 = load ptr, ptr %config, align 8, !dbg !50
  %v.i6417 = ptrtoint ptr %config16 to i64, !dbg !50
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !50
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 4, !dbg !50
  %is_detached = load i64, ptr %field19, align 8, !dbg !50
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !50
  store i64 %is_detached, ptr %field20, align 8, !dbg !50
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !50
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !50
  ret ptr %ret.ptr, !dbg !50
}

define ptr @thread_config_with_stack(ptr %0, i64 %1) !dbg !51 {
entry:
  %config = alloca ptr, align 8, !dbg !50
  store ptr %0, ptr %config, align 8, !dbg !50
  %stack_size = alloca i64, align 8, !dbg !50
  store i64 %1, ptr %stack_size, align 8, !dbg !50
  %actual_size = alloca i64, align 8, !dbg !54
  %stack_size1 = load i64, ptr %stack_size, align 8, !dbg !54
  store i64 %stack_size1, ptr %actual_size, align 8, !dbg !54
    #dbg_declare(ptr %actual_size, !53, !DIExpression(), !55)
  %actual_size2 = load i64, ptr %actual_size, align 8, !dbg !54
  %lt = icmp slt i64 %actual_size2, 16384, !dbg !54
  %lt.i64 = zext i1 %lt to i64, !dbg !54
  %cond = trunc i64 %lt.i64 to i1, !dbg !54
  br i1 %cond, label %then, label %else, !dbg !54

then:                                             ; preds = %entry
  store i64 16384, ptr %actual_size, align 8, !dbg !56
  br label %merge, !dbg !56

else:                                             ; preds = %entry
  br label %merge, !dbg !56

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 16384, %then ], [ 0, %else ], !dbg !56
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !57
  %config3 = load ptr, ptr %config, align 8, !dbg !57
  %v.i64 = ptrtoint ptr %config3 to i64, !dbg !57
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !57
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !57
  %name = load i64, ptr %field, align 8, !dbg !57
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !57
  store i64 %name, ptr %field4, align 8, !dbg !57
  %actual_size5 = load i64, ptr %actual_size, align 8, !dbg !57
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !57
  store i64 %actual_size5, ptr %field6, align 8, !dbg !57
  %config7 = load ptr, ptr %config, align 8, !dbg !57
  %v.i648 = ptrtoint ptr %config7 to i64, !dbg !57
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !57
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !57
  %priority = load i64, ptr %field10, align 8, !dbg !57
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !57
  store i64 %priority, ptr %field11, align 8, !dbg !57
  %config12 = load ptr, ptr %config, align 8, !dbg !57
  %v.i6413 = ptrtoint ptr %config12 to i64, !dbg !57
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !57
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 3, !dbg !57
  %affinity = load i64, ptr %field15, align 8, !dbg !57
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !57
  store i64 %affinity, ptr %field16, align 8, !dbg !57
  %config17 = load ptr, ptr %config, align 8, !dbg !57
  %v.i6418 = ptrtoint ptr %config17 to i64, !dbg !57
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !57
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 4, !dbg !57
  %is_detached = load i64, ptr %field20, align 8, !dbg !57
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !57
  store i64 %is_detached, ptr %field21, align 8, !dbg !57
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !57
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !57
  ret ptr %ret.ptr, !dbg !57
}

define ptr @thread_config_with_priority(ptr %0, i64 %1) !dbg !58 {
entry:
  %config = alloca ptr, align 8, !dbg !57
  store ptr %0, ptr %config, align 8, !dbg !57
  %priority = alloca i64, align 8, !dbg !57
  store i64 %1, ptr %priority, align 8, !dbg !57
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !59
  %config1 = load ptr, ptr %config, align 8, !dbg !59
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !59
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !59
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !59
  %name = load i64, ptr %field, align 8, !dbg !59
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !59
  store i64 %name, ptr %field2, align 8, !dbg !59
  %config3 = load ptr, ptr %config, align 8, !dbg !59
  %v.i644 = ptrtoint ptr %config3 to i64, !dbg !59
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !59
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !59
  %stack_size = load i64, ptr %field6, align 8, !dbg !59
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !59
  store i64 %stack_size, ptr %field7, align 8, !dbg !59
  %priority8 = load i64, ptr %priority, align 8, !dbg !59
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !59
  store i64 %priority8, ptr %field9, align 8, !dbg !59
  %config10 = load ptr, ptr %config, align 8, !dbg !59
  %v.i6411 = ptrtoint ptr %config10 to i64, !dbg !59
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !59
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !59
  %affinity = load i64, ptr %field13, align 8, !dbg !59
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !59
  store i64 %affinity, ptr %field14, align 8, !dbg !59
  %config15 = load ptr, ptr %config, align 8, !dbg !59
  %v.i6416 = ptrtoint ptr %config15 to i64, !dbg !59
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !59
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 4, !dbg !59
  %is_detached = load i64, ptr %field18, align 8, !dbg !59
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !59
  store i64 %is_detached, ptr %field19, align 8, !dbg !59
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !59
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !59
  ret ptr %ret.ptr, !dbg !59
}

define ptr @thread_config_with_affinity(ptr %0, ptr %1) !dbg !60 {
entry:
  %config = alloca ptr, align 8, !dbg !59
  store ptr %0, ptr %config, align 8, !dbg !59
  %affinity = alloca ptr, align 8, !dbg !59
  store ptr %1, ptr %affinity, align 8, !dbg !59
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !61
  %config1 = load ptr, ptr %config, align 8, !dbg !61
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !61
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !61
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !61
  %name = load i64, ptr %field, align 8, !dbg !61
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !61
  store i64 %name, ptr %field2, align 8, !dbg !61
  %config3 = load ptr, ptr %config, align 8, !dbg !61
  %v.i644 = ptrtoint ptr %config3 to i64, !dbg !61
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !61
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !61
  %stack_size = load i64, ptr %field6, align 8, !dbg !61
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !61
  store i64 %stack_size, ptr %field7, align 8, !dbg !61
  %config8 = load ptr, ptr %config, align 8, !dbg !61
  %v.i649 = ptrtoint ptr %config8 to i64, !dbg !61
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !61
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !61
  %priority = load i64, ptr %field11, align 8, !dbg !61
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !61
  store i64 %priority, ptr %field12, align 8, !dbg !61
  %affinity13 = load ptr, ptr %affinity, align 8, !dbg !61
  %v.i6414 = ptrtoint ptr %affinity13 to i64, !dbg !61
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !61
  store i64 %v.i6414, ptr %field15, align 8, !dbg !61
  %config16 = load ptr, ptr %config, align 8, !dbg !61
  %v.i6417 = ptrtoint ptr %config16 to i64, !dbg !61
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !61
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 4, !dbg !61
  %is_detached = load i64, ptr %field19, align 8, !dbg !61
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !61
  store i64 %is_detached, ptr %field20, align 8, !dbg !61
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !61
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !61
  ret ptr %ret.ptr, !dbg !61
}

define ptr @thread_config_set_detached(ptr %0) !dbg !62 {
entry:
  %config = alloca ptr, align 8, !dbg !61
  store ptr %0, ptr %config, align 8, !dbg !61
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !63
  %config1 = load ptr, ptr %config, align 8, !dbg !63
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !63
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !63
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !63
  %name = load i64, ptr %field, align 8, !dbg !63
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !63
  store i64 %name, ptr %field2, align 8, !dbg !63
  %config3 = load ptr, ptr %config, align 8, !dbg !63
  %v.i644 = ptrtoint ptr %config3 to i64, !dbg !63
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !63
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !63
  %stack_size = load i64, ptr %field6, align 8, !dbg !63
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !63
  store i64 %stack_size, ptr %field7, align 8, !dbg !63
  %config8 = load ptr, ptr %config, align 8, !dbg !63
  %v.i649 = ptrtoint ptr %config8 to i64, !dbg !63
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !63
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !63
  %priority = load i64, ptr %field11, align 8, !dbg !63
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !63
  store i64 %priority, ptr %field12, align 8, !dbg !63
  %config13 = load ptr, ptr %config, align 8, !dbg !63
  %v.i6414 = ptrtoint ptr %config13 to i64, !dbg !63
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !63
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 3, !dbg !63
  %affinity = load i64, ptr %field16, align 8, !dbg !63
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !63
  store i64 %affinity, ptr %field17, align 8, !dbg !63
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !63
  store i64 1, ptr %field18, align 8, !dbg !63
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !63
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !63
  ret ptr %ret.ptr, !dbg !63
}

define ptr @new_thread_handle(i64 %0, ptr %1) !dbg !64 {
entry:
  %id = alloca i64, align 8, !dbg !63
  store i64 %0, ptr %id, align 8, !dbg !63
  %config = alloca ptr, align 8, !dbg !63
  store ptr %1, ptr %config, align 8, !dbg !63
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !65
  %id1 = load i64, ptr %id, align 8, !dbg !65
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !65
  store i64 %id1, ptr %field, align 8, !dbg !65
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !65
  store i64 0, ptr %field2, align 8, !dbg !65
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !65
  store i64 0, ptr %field3, align 8, !dbg !65
  %config4 = load ptr, ptr %config, align 8, !dbg !65
  %v.i64 = ptrtoint ptr %config4 to i64, !dbg !65
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !65
  store i64 %v.i64, ptr %field5, align 8, !dbg !65
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !65
  store i64 0, ptr %field6, align 8, !dbg !65
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !65
  store i64 0, ptr %field7, align 8, !dbg !65
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !65
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !65
  ret ptr %ret.ptr, !dbg !65
}

define i1 @thread_is_alive(ptr %0) !dbg !66 {
entry:
  %handle = alloca ptr, align 8, !dbg !65
  store ptr %0, ptr %handle, align 8, !dbg !65
  %handle1 = load ptr, ptr %handle, align 8, !dbg !65
  %v.i64 = ptrtoint ptr %handle1 to i64, !dbg !65
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !65
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !65
  %state = load i64, ptr %field, align 8, !dbg !65
  %match.res = alloca i64, align 8, !dbg !65
  store i64 0, ptr %match.res, align 8, !dbg !65
  %tag = and i64 %state, 255, !dbg !65
  %match.cmp = icmp eq i64 %tag, 0, !dbg !65
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !65

match.end:                                        ; preds = %match.next13
  %match.val = load i64, ptr %match.res, align 8, !dbg !67
  %r.i1 = trunc i64 %match.val to i1, !dbg !67
  ret i1 %r.i1, !dbg !67

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !68

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !68
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !68

match.arm2:                                       ; preds = %match.next
  ret i1 true, !dbg !69

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !69
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !69

match.arm5:                                       ; preds = %match.next4
  ret i1 true, !dbg !70

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !70
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !70

match.arm8:                                       ; preds = %match.next7
  ret i1 false, !dbg !71

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !71
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !71

match.arm11:                                      ; preds = %match.next10
  ret i1 false, !dbg !72

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !72
  br i1 %match.cmp15, label %match.arm14, label %match.end, !dbg !72

match.arm14:                                      ; preds = %match.next13
  ret i1 false, !dbg !67
}

define i1 @thread_is_complete(ptr %0) !dbg !73 {
entry:
  %handle = alloca ptr, align 8, !dbg !67
  store ptr %0, ptr %handle, align 8, !dbg !67
  %handle1 = load ptr, ptr %handle, align 8, !dbg !67
  %v.i64 = ptrtoint ptr %handle1 to i64, !dbg !67
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !67
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !67
  %state = load i64, ptr %field, align 8, !dbg !67
  %match.res = alloca i64, align 8, !dbg !67
  store i64 0, ptr %match.res, align 8, !dbg !67
  %tag = and i64 %state, 255, !dbg !67
  %match.cmp = icmp eq i64 %tag, 3, !dbg !67
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !67

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !74
  %r.i1 = trunc i64 %match.val to i1, !dbg !74
  ret i1 %r.i1, !dbg !74

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !75

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !75

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !74
}

define i1 @thread_has_failed(ptr %0) !dbg !76 {
entry:
  %handle = alloca ptr, align 8, !dbg !74
  store ptr %0, ptr %handle, align 8, !dbg !74
  %handle1 = load ptr, ptr %handle, align 8, !dbg !74
  %v.i64 = ptrtoint ptr %handle1 to i64, !dbg !74
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !74
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !74
  %state = load i64, ptr %field, align 8, !dbg !74
  %match.res = alloca i64, align 8, !dbg !74
  store i64 0, ptr %match.res, align 8, !dbg !74
  %tag = and i64 %state, 255, !dbg !74
  %match.cmp = icmp eq i64 %tag, 4, !dbg !74
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !74

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !77
  %r.i1 = trunc i64 %match.val to i1, !dbg !77
  ret i1 %r.i1, !dbg !77

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !78

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !78

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !77
}

define i1 @thread_is_detached(ptr %0) !dbg !79 {
entry:
  %handle = alloca ptr, align 8, !dbg !77
  store ptr %0, ptr %handle, align 8, !dbg !77
  %handle1 = load ptr, ptr %handle, align 8, !dbg !77
  %v.i64 = ptrtoint ptr %handle1 to i64, !dbg !77
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !77
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !77
  %state = load i64, ptr %field, align 8, !dbg !77
  %match.res = alloca i64, align 8, !dbg !77
  store i64 0, ptr %match.res, align 8, !dbg !77
  %tag = and i64 %state, 255, !dbg !77
  %match.cmp = icmp eq i64 %tag, 5, !dbg !77
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !77

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !80
  %r.i1 = trunc i64 %match.val to i1, !dbg !80
  ret i1 %r.i1, !dbg !80

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !81

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !81

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !80
}

define void @thread_set_state(ptr %0, i64 %1) !dbg !82 {
entry:
  %handle = alloca ptr, align 8, !dbg !80
  store ptr %0, ptr %handle, align 8, !dbg !80
  %state = alloca i64, align 8, !dbg !80
  store i64 %1, ptr %state, align 8, !dbg !80
  %state1 = load i64, ptr %state, align 8, !dbg !83
  %handle2 = load ptr, ptr %handle, align 8, !dbg !83
  %v.i64 = ptrtoint ptr %handle2 to i64, !dbg !83
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !83
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !83
  store i64 %state1, ptr %field, align 8, !dbg !83
  ret void, !dbg !83
}

define void @thread_set_result(ptr %0, i64 %1) !dbg !84 {
entry:
  %handle = alloca ptr, align 8, !dbg !83
  store ptr %0, ptr %handle, align 8, !dbg !83
  %result = alloca i64, align 8, !dbg !83
  store i64 %1, ptr %result, align 8, !dbg !83
  %result1 = load i64, ptr %result, align 8, !dbg !85
  %handle2 = load ptr, ptr %handle, align 8, !dbg !85
  %v.i64 = ptrtoint ptr %handle2 to i64, !dbg !85
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !85
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !85
  store i64 %result1, ptr %field, align 8, !dbg !85
  %handle3 = load ptr, ptr %handle, align 8, !dbg !86
  %v.i644 = ptrtoint ptr %handle3 to i64, !dbg !86
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !86
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !86
  store i64 3, ptr %field6, align 8, !dbg !86
  ret void, !dbg !86
}

define void @thread_set_error(ptr %0, i64 %1) !dbg !87 {
entry:
  %handle = alloca ptr, align 8, !dbg !86
  store ptr %0, ptr %handle, align 8, !dbg !86
  %code = alloca i64, align 8, !dbg !86
  store i64 %1, ptr %code, align 8, !dbg !86
  %code1 = load i64, ptr %code, align 8, !dbg !88
  %handle2 = load ptr, ptr %handle, align 8, !dbg !88
  %v.i64 = ptrtoint ptr %handle2 to i64, !dbg !88
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !88
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !88
  store i64 %code1, ptr %field, align 8, !dbg !88
  %handle3 = load ptr, ptr %handle, align 8, !dbg !89
  %v.i644 = ptrtoint ptr %handle3 to i64, !dbg !89
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !89
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !89
  store i64 4, ptr %field6, align 8, !dbg !89
  ret void, !dbg !89
}

define void @thread_set_os_handle(ptr %0, i64 %1) !dbg !90 {
entry:
  %handle = alloca ptr, align 8, !dbg !89
  store ptr %0, ptr %handle, align 8, !dbg !89
  %os_handle = alloca i64, align 8, !dbg !89
  store i64 %1, ptr %os_handle, align 8, !dbg !89
  %os_handle1 = load i64, ptr %os_handle, align 8, !dbg !91
  %handle2 = load ptr, ptr %handle, align 8, !dbg !91
  %v.i64 = ptrtoint ptr %handle2 to i64, !dbg !91
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !91
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !91
  store i64 %os_handle1, ptr %field, align 8, !dbg !91
  ret void, !dbg !91
}

define ptr @new_thread_group(ptr %0, i64 %1) !dbg !92 {
entry:
  %name = alloca ptr, align 8, !dbg !91
  store ptr %0, ptr %name, align 8, !dbg !91
  %max_threads = alloca i64, align 8, !dbg !91
  store i64 %1, ptr %max_threads, align 8, !dbg !91
  %effective_max = alloca i64, align 8, !dbg !95
  %max_threads1 = load i64, ptr %max_threads, align 8, !dbg !95
  store i64 %max_threads1, ptr %effective_max, align 8, !dbg !95
    #dbg_declare(ptr %effective_max, !94, !DIExpression(), !96)
  %effective_max2 = load i64, ptr %effective_max, align 8, !dbg !95
  %eq = icmp eq i64 %effective_max2, 0, !dbg !95
  %eq.i64 = zext i1 %eq to i64, !dbg !95
  %cond = trunc i64 %eq.i64 to i1, !dbg !95
  br i1 %cond, label %then, label %else, !dbg !95

then:                                             ; preds = %entry
  store i64 256, ptr %effective_max, align 8, !dbg !97
  br label %merge, !dbg !97

else:                                             ; preds = %entry
  br label %merge, !dbg !97

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 256, %then ], [ 0, %else ], !dbg !97
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !98
  %call = call i64 @List.new(), !dbg !98
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !98
  store i64 %call, ptr %field, align 8, !dbg !98
  %effective_max3 = load i64, ptr %effective_max, align 8, !dbg !98
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !98
  store i64 %effective_max3, ptr %field4, align 8, !dbg !98
  %name5 = load ptr, ptr %name, align 8, !dbg !98
  %v.i64 = ptrtoint ptr %name5 to i64, !dbg !98
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !98
  store i64 %v.i64, ptr %field6, align 8, !dbg !98
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !98
  store i64 1, ptr %field7, align 8, !dbg !98
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !98
  store i64 0, ptr %field8, align 8, !dbg !98
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !98
  store i64 0, ptr %field9, align 8, !dbg !98
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !98
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !98
  ret ptr %ret.ptr, !dbg !98
}

declare i64 @List.new()

define i64 @thread_group_add(ptr %0, ptr %1) !dbg !99 {
entry:
  %group = alloca ptr, align 8, !dbg !98
  store ptr %0, ptr %group, align 8, !dbg !98
  %handle = alloca ptr, align 8, !dbg !98
  store ptr %1, ptr %handle, align 8, !dbg !98
  %group1 = load ptr, ptr %group, align 8, !dbg !98
  %v.i64 = ptrtoint ptr %group1 to i64, !dbg !98
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !98
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !98
  %is_active = load i64, ptr %field, align 8, !dbg !98
  %not.cmp = icmp eq i64 %is_active, 0, !dbg !98
  %not = zext i1 %not.cmp to i64, !dbg !98
  %cond = trunc i64 %not to i1, !dbg !98
  br i1 %cond, label %then, label %else, !dbg !98

then:                                             ; preds = %entry
  ret i64 -1, !dbg !106

else:                                             ; preds = %entry
  br label %merge, !dbg !106

merge:                                            ; preds = %else
  %handle2 = load ptr, ptr %handle, align 8, !dbg !106
  %v.i643 = ptrtoint ptr %handle2 to i64, !dbg !106
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !106
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !106
  %config = load i64, ptr %field5, align 8, !dbg !106
  %s.ptr6 = inttoptr i64 %config to ptr, !dbg !106
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 4, !dbg !106
  %is_detached = load i64, ptr %field7, align 8, !dbg !106
  %cond8 = trunc i64 %is_detached to i1, !dbg !106
  br i1 %cond8, label %then9, label %else10, !dbg !106

then9:                                            ; preds = %merge
  ret i64 -1, !dbg !107

else10:                                           ; preds = %merge
  br label %merge11, !dbg !107

merge11:                                          ; preds = %else10
  %current_count = alloca i64, align 8, !dbg !108
  %group12 = load ptr, ptr %group, align 8, !dbg !108
  %v.i6413 = ptrtoint ptr %group12 to i64, !dbg !108
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !108
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 0, !dbg !108
  %threads = load i64, ptr %field15, align 8, !dbg !108
  %call = call i64 @List.len(i64 %threads), !dbg !108
  store i64 %call, ptr %current_count, align 8, !dbg !108
    #dbg_declare(ptr %current_count, !101, !DIExpression(), !109)
  %max_count = alloca i64, align 8, !dbg !110
  store i64 0, ptr %max_count, align 8, !dbg !110
    #dbg_declare(ptr %max_count, !102, !DIExpression(), !111)
  %mt = alloca i64, align 8, !dbg !112
  store i64 0, ptr %mt, align 8, !dbg !112
    #dbg_declare(ptr %mt, !103, !DIExpression(), !113)
  br label %while.cond, !dbg !114

while.cond:                                       ; preds = %merge29, %merge11
  %mt16 = load i64, ptr %mt, align 8, !dbg !114
  %group17 = load ptr, ptr %group, align 8, !dbg !114
  %v.i6418 = ptrtoint ptr %group17 to i64, !dbg !114
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !114
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 1, !dbg !114
  %max_threads = load i64, ptr %field20, align 8, !dbg !114
  %lt = icmp slt i64 %mt16, %max_threads, !dbg !114
  %lt.i64 = zext i1 %lt to i64, !dbg !114
  %cond21 = trunc i64 %lt.i64 to i1, !dbg !114
  br i1 %cond21, label %while.body, label %while.end, !dbg !114

while.body:                                       ; preds = %while.cond
  %max_count22 = load i64, ptr %max_count, align 8, !dbg !115
  %add = add i64 %max_count22, 1, !dbg !115
  store i64 %add, ptr %max_count, align 8, !dbg !115
  %mt23 = load i64, ptr %mt, align 8, !dbg !116
  %add24 = add i64 %mt23, 1, !dbg !116
  store i64 %add24, ptr %mt, align 8, !dbg !116
  %max_count25 = load i64, ptr %max_count, align 8, !dbg !116
  %ge = icmp sge i64 %max_count25, 4096, !dbg !116
  %ge.i64 = zext i1 %ge to i64, !dbg !116
  %cond26 = trunc i64 %ge.i64 to i1, !dbg !116
  br i1 %cond26, label %then27, label %else28, !dbg !116

while.end:                                        ; preds = %then27, %while.cond
  %current_count30 = load i64, ptr %current_count, align 8, !dbg !117
  %max_count31 = load i64, ptr %max_count, align 8, !dbg !117
  %ge32 = icmp sge i64 %current_count30, %max_count31, !dbg !117
  %ge.i6433 = zext i1 %ge32 to i64, !dbg !117
  %cond34 = trunc i64 %ge.i6433 to i1, !dbg !117
  br i1 %cond34, label %then35, label %else36, !dbg !117

then27:                                           ; preds = %while.body
  br label %while.end, !dbg !117

else28:                                           ; preds = %while.body
  br label %merge29, !dbg !117

merge29:                                          ; preds = %else28, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else28 ], !dbg !117
  br label %while.cond, !dbg !117

post.break:                                       ; No predecessors!
  br label %merge29, !dbg !117

then35:                                           ; preds = %while.end
  ret i64 -1, !dbg !118

else36:                                           ; preds = %while.end
  br label %merge37, !dbg !118

merge37:                                          ; preds = %else36
  %result_index = alloca i64, align 8, !dbg !119
  store i64 0, ptr %result_index, align 8, !dbg !119
    #dbg_declare(ptr %result_index, !104, !DIExpression(), !120)
  %ci = alloca i64, align 8, !dbg !121
  store i64 0, ptr %ci, align 8, !dbg !121
    #dbg_declare(ptr %ci, !105, !DIExpression(), !122)
  br label %while.cond38, !dbg !123

while.cond38:                                     ; preds = %while.body39, %merge37
  %ci41 = load i64, ptr %ci, align 8, !dbg !123
  %current_count42 = load i64, ptr %current_count, align 8, !dbg !123
  %lt43 = icmp slt i64 %ci41, %current_count42, !dbg !123
  %lt.i6444 = zext i1 %lt43 to i64, !dbg !123
  %cond45 = trunc i64 %lt.i6444 to i1, !dbg !123
  br i1 %cond45, label %while.body39, label %while.end40, !dbg !123

while.body39:                                     ; preds = %while.cond38
  %result_index46 = load i64, ptr %result_index, align 8, !dbg !124
  %add47 = add i64 %result_index46, 1, !dbg !124
  store i64 %add47, ptr %result_index, align 8, !dbg !124
  %ci48 = load i64, ptr %ci, align 8, !dbg !125
  %add49 = add i64 %ci48, 1, !dbg !125
  store i64 %add49, ptr %ci, align 8, !dbg !125
  br label %while.cond38, !dbg !125

while.end40:                                      ; preds = %while.cond38
  %group50 = load ptr, ptr %group, align 8, !dbg !125
  %v.i6451 = ptrtoint ptr %group50 to i64, !dbg !125
  %s.ptr52 = inttoptr i64 %v.i6451 to ptr, !dbg !125
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 0, !dbg !125
  %threads54 = load i64, ptr %field53, align 8, !dbg !125
  %handle55 = load ptr, ptr %handle, align 8, !dbg !125
  %v.i6456 = ptrtoint ptr %handle55 to i64, !dbg !125
  %call57 = call i64 @List.push(i64 %threads54, i64 %v.i6456), !dbg !125
  %result_index58 = load i64, ptr %result_index, align 8, !dbg !126
  ret i64 %result_index58, !dbg !126
}

declare i64 @List.len(i64)

declare i64 @List.push(i64, i64)

define i1 @thread_group_is_active(ptr %0) !dbg !127 {
entry:
  %group = alloca ptr, align 8, !dbg !126
  store ptr %0, ptr %group, align 8, !dbg !126
  %group1 = load ptr, ptr %group, align 8, !dbg !128
  %v.i64 = ptrtoint ptr %group1 to i64, !dbg !128
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !128
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !128
  %is_active = load i64, ptr %field, align 8, !dbg !128
  %r.i1 = trunc i64 %is_active to i1, !dbg !128
  ret i1 %r.i1, !dbg !128
}

define i1 @thread_group_all_complete(ptr %0) !dbg !129 {
entry:
  %group = alloca ptr, align 8, !dbg !128
  store ptr %0, ptr %group, align 8, !dbg !128
  %i = alloca i64, align 8, !dbg !133
  store i64 0, ptr %i, align 8, !dbg !133
    #dbg_declare(ptr %i, !131, !DIExpression(), !134)
  %group1 = load ptr, ptr %group, align 8, !dbg !135
  %v.i64 = ptrtoint ptr %group1 to i64, !dbg !135
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !135
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !135
  %threads = load i64, ptr %field, align 8, !dbg !135
  %call = call i64 @List.len(i64 %threads), !dbg !135
  %len = alloca i64, align 8, !dbg !135
  store i64 %call, ptr %len, align 8, !dbg !135
    #dbg_declare(ptr %len, !132, !DIExpression(), !136)
  br label %while.cond, !dbg !137

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !137
  %lt = icmp slt i64 %i2, %call, !dbg !137
  %lt.i64 = zext i1 %lt to i64, !dbg !137
  %cond = trunc i64 %lt.i64 to i1, !dbg !137
  br i1 %cond, label %while.body, label %while.end, !dbg !137

while.body:                                       ; preds = %while.cond
  %group3 = load ptr, ptr %group, align 8, !dbg !137
  %v.i644 = ptrtoint ptr %group3 to i64, !dbg !137
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !137
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !137
  %threads7 = load i64, ptr %field6, align 8, !dbg !137
  %i8 = load i64, ptr %i, align 8, !dbg !137
  %idx = call i64 @List.__index(i64 %threads7, i64 %i8), !dbg !137
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !137
  %call9 = call i1 @thread_is_alive(ptr %a.ptr), !dbg !137
  %p.i64 = zext i1 %call9 to i64, !dbg !137
  %cond10 = trunc i64 %p.i64 to i1, !dbg !137
  br i1 %cond10, label %then, label %else, !dbg !137

while.end:                                        ; preds = %while.cond
  ret i1 true, !dbg !138

then:                                             ; preds = %while.body
  ret i1 false, !dbg !139

else:                                             ; preds = %while.body
  br label %merge, !dbg !139

merge:                                            ; preds = %else
  %i11 = load i64, ptr %i, align 8, !dbg !140
  %add = add i64 %i11, 1, !dbg !140
  store i64 %add, ptr %i, align 8, !dbg !140
  br label %while.cond, !dbg !140
}

declare i64 @List.__index(i64, i64)

define i64 @thread_group_count(ptr %0) !dbg !141 {
entry:
  %group = alloca ptr, align 8, !dbg !138
  store ptr %0, ptr %group, align 8, !dbg !138
  %count = alloca i64, align 8, !dbg !146
  store i64 0, ptr %count, align 8, !dbg !146
    #dbg_declare(ptr %count, !143, !DIExpression(), !147)
  %i = alloca i64, align 8, !dbg !148
  store i64 0, ptr %i, align 8, !dbg !148
    #dbg_declare(ptr %i, !144, !DIExpression(), !149)
  %group1 = load ptr, ptr %group, align 8, !dbg !150
  %v.i64 = ptrtoint ptr %group1 to i64, !dbg !150
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !150
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !150
  %threads = load i64, ptr %field, align 8, !dbg !150
  %call = call i64 @List.len(i64 %threads), !dbg !150
  %len = alloca i64, align 8, !dbg !150
  store i64 %call, ptr %len, align 8, !dbg !150
    #dbg_declare(ptr %len, !145, !DIExpression(), !151)
  br label %while.cond, !dbg !152

while.cond:                                       ; preds = %while.body, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !152
  %lt = icmp slt i64 %i2, %call, !dbg !152
  %lt.i64 = zext i1 %lt to i64, !dbg !152
  %cond = trunc i64 %lt.i64 to i1, !dbg !152
  br i1 %cond, label %while.body, label %while.end, !dbg !152

while.body:                                       ; preds = %while.cond
  %count3 = load i64, ptr %count, align 8, !dbg !153
  %add = add i64 %count3, 1, !dbg !153
  store i64 %add, ptr %count, align 8, !dbg !153
  %i4 = load i64, ptr %i, align 8, !dbg !154
  %add5 = add i64 %i4, 1, !dbg !154
  store i64 %add5, ptr %i, align 8, !dbg !154
  br label %while.cond, !dbg !154

while.end:                                        ; preds = %while.cond
  %count6 = load i64, ptr %count, align 8, !dbg !155
  ret i64 %count6, !dbg !155
}

define i64 @thread_group_completed_count(ptr %0) !dbg !156 {
entry:
  %group = alloca ptr, align 8, !dbg !155
  store ptr %0, ptr %group, align 8, !dbg !155
  %group1 = load ptr, ptr %group, align 8, !dbg !157
  %v.i64 = ptrtoint ptr %group1 to i64, !dbg !157
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !157
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !157
  %completed_count = load i64, ptr %field, align 8, !dbg !157
  ret i64 %completed_count, !dbg !157
}

define i64 @thread_group_failed_count(ptr %0) !dbg !158 {
entry:
  %group = alloca ptr, align 8, !dbg !157
  store ptr %0, ptr %group, align 8, !dbg !157
  %group1 = load ptr, ptr %group, align 8, !dbg !159
  %v.i64 = ptrtoint ptr %group1 to i64, !dbg !159
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !159
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !159
  %failed_count = load i64, ptr %field, align 8, !dbg !159
  ret i64 %failed_count, !dbg !159
}

define void @thread_group_close(ptr %0) !dbg !160 {
entry:
  %group = alloca ptr, align 8, !dbg !159
  store ptr %0, ptr %group, align 8, !dbg !159
  %group1 = load ptr, ptr %group, align 8, !dbg !161
  %v.i64 = ptrtoint ptr %group1 to i64, !dbg !161
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !161
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !161
  store i64 0, ptr %field, align 8, !dbg !161
  ret void, !dbg !161
}

define i64 @thread_group_join_all(ptr %0) !dbg !162 {
entry:
  %group = alloca ptr, align 8, !dbg !161
  store ptr %0, ptr %group, align 8, !dbg !161
  %completed = alloca i64, align 8, !dbg !169
  store i64 0, ptr %completed, align 8, !dbg !169
    #dbg_declare(ptr %completed, !164, !DIExpression(), !170)
  %failed = alloca i64, align 8, !dbg !171
  store i64 0, ptr %failed, align 8, !dbg !171
    #dbg_declare(ptr %failed, !165, !DIExpression(), !172)
  %i = alloca i64, align 8, !dbg !173
  store i64 0, ptr %i, align 8, !dbg !173
    #dbg_declare(ptr %i, !166, !DIExpression(), !174)
  %group1 = load ptr, ptr %group, align 8, !dbg !175
  %v.i64 = ptrtoint ptr %group1 to i64, !dbg !175
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !175
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !175
  %threads = load i64, ptr %field, align 8, !dbg !175
  %call = call i64 @List.len(i64 %threads), !dbg !175
  %len = alloca i64, align 8, !dbg !175
  store i64 %call, ptr %len, align 8, !dbg !175
    #dbg_declare(ptr %len, !167, !DIExpression(), !176)
  br label %while.cond, !dbg !177

while.cond:                                       ; preds = %match.end, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !177
  %lt = icmp slt i64 %i2, %call, !dbg !177
  %lt.i64 = zext i1 %lt to i64, !dbg !177
  %cond = trunc i64 %lt.i64 to i1, !dbg !177
  br i1 %cond, label %while.body, label %while.end, !dbg !177

while.body:                                       ; preds = %while.cond
  %group3 = load ptr, ptr %group, align 8, !dbg !178
  %v.i644 = ptrtoint ptr %group3 to i64, !dbg !178
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !178
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !178
  %threads7 = load i64, ptr %field6, align 8, !dbg !178
  %i8 = load i64, ptr %i, align 8, !dbg !178
  %idx = call i64 @List.__index(i64 %threads7, i64 %i8), !dbg !178
  %handle_ref = alloca i64, align 8, !dbg !178
  store i64 %idx, ptr %handle_ref, align 8, !dbg !178
    #dbg_declare(ptr %handle_ref, !168, !DIExpression(), !179)
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !178
  %fget = call i64 @ThreadHandle.__field_get_state(ptr %f.ptr), !dbg !178
  %match.res = alloca i64, align 8, !dbg !178
  store i64 0, ptr %match.res, align 8, !dbg !178
  %tag = and i64 %fget, 255, !dbg !178
  %match.cmp = icmp eq i64 %tag, 3, !dbg !178
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !178

while.end:                                        ; preds = %while.cond
  %completed35 = load i64, ptr %completed, align 8, !dbg !180
  %group36 = load ptr, ptr %group, align 8, !dbg !180
  %v.i6437 = ptrtoint ptr %group36 to i64, !dbg !180
  %s.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !180
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 4, !dbg !180
  store i64 %completed35, ptr %field39, align 8, !dbg !180
  %failed40 = load i64, ptr %failed, align 8, !dbg !181
  %group41 = load ptr, ptr %group, align 8, !dbg !181
  %v.i6442 = ptrtoint ptr %group41 to i64, !dbg !181
  %s.ptr43 = inttoptr i64 %v.i6442 to ptr, !dbg !181
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 5, !dbg !181
  store i64 %failed40, ptr %field44, align 8, !dbg !181
  %group45 = load ptr, ptr %group, align 8, !dbg !182
  %v.i6446 = ptrtoint ptr %group45 to i64, !dbg !182
  %s.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !182
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 3, !dbg !182
  store i64 0, ptr %field48, align 8, !dbg !182
  %failed49 = load i64, ptr %failed, align 8, !dbg !183
  ret i64 %failed49, !dbg !183

match.end:                                        ; preds = %match.arm30, %match.arm25, %match.arm20, %match.arm15, %match.arm10, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !184
  %i33 = load i64, ptr %i, align 8, !dbg !185
  %add34 = add i64 %i33, 1, !dbg !185
  store i64 %add34, ptr %i, align 8, !dbg !185
  br label %while.cond, !dbg !185

match.arm:                                        ; preds = %while.body
  %completed9 = load i64, ptr %completed, align 8, !dbg !186
  %add = add i64 %completed9, 1, !dbg !186
  store i64 %add, ptr %completed, align 8, !dbg !186
  store i64 %add, ptr %match.res, align 8, !dbg !186
  br label %match.end, !dbg !186

match.next:                                       ; preds = %while.body
  %match.cmp11 = icmp eq i64 %tag, 4, !dbg !186
  br i1 %match.cmp11, label %match.arm10, label %match.next12, !dbg !186

match.arm10:                                      ; preds = %match.next
  %failed13 = load i64, ptr %failed, align 8, !dbg !187
  %add14 = add i64 %failed13, 1, !dbg !187
  store i64 %add14, ptr %failed, align 8, !dbg !187
  store i64 %add14, ptr %match.res, align 8, !dbg !187
  br label %match.end, !dbg !187

match.next12:                                     ; preds = %match.next
  %match.cmp16 = icmp eq i64 %tag, 0, !dbg !187
  br i1 %match.cmp16, label %match.arm15, label %match.next17, !dbg !187

match.arm15:                                      ; preds = %match.next12
  %failed18 = load i64, ptr %failed, align 8, !dbg !188
  %add19 = add i64 %failed18, 1, !dbg !188
  store i64 %add19, ptr %failed, align 8, !dbg !188
  store i64 %add19, ptr %match.res, align 8, !dbg !188
  br label %match.end, !dbg !188

match.next17:                                     ; preds = %match.next12
  %match.cmp21 = icmp eq i64 %tag, 1, !dbg !188
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !188

match.arm20:                                      ; preds = %match.next17
  %completed23 = load i64, ptr %completed, align 8, !dbg !189
  %add24 = add i64 %completed23, 1, !dbg !189
  store i64 %add24, ptr %completed, align 8, !dbg !189
  store i64 %add24, ptr %match.res, align 8, !dbg !189
  br label %match.end, !dbg !189

match.next22:                                     ; preds = %match.next17
  %match.cmp26 = icmp eq i64 %tag, 2, !dbg !189
  br i1 %match.cmp26, label %match.arm25, label %match.next27, !dbg !189

match.arm25:                                      ; preds = %match.next22
  %completed28 = load i64, ptr %completed, align 8, !dbg !190
  %add29 = add i64 %completed28, 1, !dbg !190
  store i64 %add29, ptr %completed, align 8, !dbg !190
  store i64 %add29, ptr %match.res, align 8, !dbg !190
  br label %match.end, !dbg !190

match.next27:                                     ; preds = %match.next22
  br label %match.arm30, !dbg !190

match.arm30:                                      ; preds = %match.next27
  %failed31 = load i64, ptr %failed, align 8, !dbg !184
  %add32 = add i64 %failed31, 1, !dbg !184
  store i64 %add32, ptr %failed, align 8, !dbg !184
  store i64 %add32, ptr %match.res, align 8, !dbg !184
  br label %match.end, !dbg !184
}

define i1 @thread_group_has_failures(ptr %0) !dbg !191 {
entry:
  %group = alloca ptr, align 8, !dbg !183
  store ptr %0, ptr %group, align 8, !dbg !183
  %group1 = load ptr, ptr %group, align 8, !dbg !192
  %v.i64 = ptrtoint ptr %group1 to i64, !dbg !192
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !192
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !192
  %failed_count = load i64, ptr %field, align 8, !dbg !192
  %gt = icmp sgt i64 %failed_count, 0, !dbg !192
  %gt.i64 = zext i1 %gt to i64, !dbg !192
  %r.i1 = trunc i64 %gt.i64 to i1, !dbg !192
  ret i1 %r.i1, !dbg !192
}

define i1 @validate_stack_size(i64 %0) !dbg !193 {
entry:
  %size = alloca i64, align 8, !dbg !192
  store i64 %0, ptr %size, align 8, !dbg !192
  %size1 = load i64, ptr %size, align 8, !dbg !192
  %lt = icmp slt i64 %size1, 16384, !dbg !192
  %lt.i64 = zext i1 %lt to i64, !dbg !192
  %cond = trunc i64 %lt.i64 to i1, !dbg !192
  br i1 %cond, label %then, label %else, !dbg !192

then:                                             ; preds = %entry
  ret i1 false, !dbg !194

else:                                             ; preds = %entry
  br label %merge, !dbg !194

merge:                                            ; preds = %else
  %size2 = load i64, ptr %size, align 8, !dbg !194
  %gt = icmp sgt i64 %size2, 1073741824, !dbg !194
  %gt.i64 = zext i1 %gt to i64, !dbg !194
  %cond3 = trunc i64 %gt.i64 to i1, !dbg !194
  br i1 %cond3, label %then4, label %else5, !dbg !194

then4:                                            ; preds = %merge
  ret i1 false, !dbg !195

else5:                                            ; preds = %merge
  br label %merge6, !dbg !195

merge6:                                           ; preds = %else5
  ret i1 true, !dbg !196
}

define i1 @validate_thread_config(ptr %0) !dbg !197 {
entry:
  %config = alloca ptr, align 8, !dbg !196
  store ptr %0, ptr %config, align 8, !dbg !196
  %config1 = load ptr, ptr %config, align 8, !dbg !196
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !196
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !196
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !196
  %stack_size = load i64, ptr %field, align 8, !dbg !196
  %ne = icmp ne i64 %stack_size, 0, !dbg !196
  %ne.i64 = zext i1 %ne to i64, !dbg !196
  %cond = trunc i64 %ne.i64 to i1, !dbg !196
  br i1 %cond, label %then, label %else, !dbg !196

then:                                             ; preds = %entry
  %config2 = load ptr, ptr %config, align 8, !dbg !196
  %v.i643 = ptrtoint ptr %config2 to i64, !dbg !196
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !196
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !196
  %stack_size6 = load i64, ptr %field5, align 8, !dbg !196
  %call = call i1 @validate_stack_size(i64 %stack_size6), !dbg !196
  %p.i64 = zext i1 %call to i64, !dbg !196
  %not.cmp = icmp eq i64 %p.i64, 0, !dbg !196
  %not = zext i1 %not.cmp to i64, !dbg !196
  %cond7 = trunc i64 %not to i1, !dbg !196
  br i1 %cond7, label %then8, label %else9, !dbg !196

else:                                             ; preds = %entry
  br label %merge, !dbg !198

merge:                                            ; preds = %else, %merge10
  %ifval = phi i64 [ 0, %merge10 ], [ 0, %else ], !dbg !198
  %config11 = load ptr, ptr %config, align 8, !dbg !198
  %v.i6412 = ptrtoint ptr %config11 to i64, !dbg !198
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !198
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 3, !dbg !198
  %affinity = load i64, ptr %field14, align 8, !dbg !198
  %s.ptr15 = inttoptr i64 %affinity to ptr, !dbg !198
  %field16 = getelementptr inbounds nuw { i64 }, ptr %s.ptr15, i32 0, i32 0, !dbg !198
  %mask = load i64, ptr %field16, align 8, !dbg !198
  %eq = icmp eq i64 %mask, 0, !dbg !198
  %eq.i64 = zext i1 %eq to i64, !dbg !198
  %cond17 = trunc i64 %eq.i64 to i1, !dbg !198
  br i1 %cond17, label %then18, label %else19, !dbg !198

then8:                                            ; preds = %then
  ret i1 false, !dbg !198

else9:                                            ; preds = %then
  br label %merge10, !dbg !198

merge10:                                          ; preds = %else9
  br label %merge, !dbg !198

then18:                                           ; preds = %merge
  ret i1 false, !dbg !199

else19:                                           ; preds = %merge
  br label %merge20, !dbg !199

merge20:                                          ; preds = %else19
  ret i1 true, !dbg !200
}

define i1 @is_valid_state_transition(i64 %0, i64 %1) !dbg !201 {
entry:
  %from = alloca i64, align 8, !dbg !200
  store i64 %0, ptr %from, align 8, !dbg !200
  %to = alloca i64, align 8, !dbg !200
  store i64 %1, ptr %to, align 8, !dbg !200
  %from1 = load i64, ptr %from, align 8, !dbg !200
  %match.res = alloca i64, align 8, !dbg !200
  store i64 0, ptr %match.res, align 8, !dbg !200
  %tag = and i64 %from1, 255, !dbg !200
  %match.cmp = icmp eq i64 %tag, 0, !dbg !200
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !200

match.end:                                        ; preds = %match.next57, %match.end40, %match.end19, %match.end5
  %match.val60 = load i64, ptr %match.res, align 8, !dbg !202
  %r.i1 = trunc i64 %match.val60 to i1, !dbg !202
  ret i1 %r.i1, !dbg !202

match.arm:                                        ; preds = %entry
  %to2 = load i64, ptr %to, align 8, !dbg !200
  %match.res3 = alloca i64, align 8, !dbg !200
  store i64 0, ptr %match.res3, align 8, !dbg !200
  %tag4 = and i64 %to2, 255, !dbg !200
  %match.cmp7 = icmp eq i64 %tag4, 1, !dbg !200
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !200

match.next:                                       ; preds = %entry
  %match.cmp14 = icmp eq i64 %tag, 1, !dbg !203
  br i1 %match.cmp14, label %match.arm13, label %match.next15, !dbg !203

match.end5:                                       ; No predecessors!
  %match.val = load i64, ptr %match.res3, align 8, !dbg !203
  store i64 %match.val, ptr %match.res, align 8, !dbg !203
  br label %match.end, !dbg !203

match.arm6:                                       ; preds = %match.arm
  ret i1 true, !dbg !204

match.next8:                                      ; preds = %match.arm
  %match.cmp10 = icmp eq i64 %tag4, 4, !dbg !204
  br i1 %match.cmp10, label %match.arm9, label %match.next11, !dbg !204

match.arm9:                                       ; preds = %match.next8
  ret i1 true, !dbg !205

match.next11:                                     ; preds = %match.next8
  br label %match.arm12, !dbg !205

match.arm12:                                      ; preds = %match.next11
  ret i1 false, !dbg !203

match.arm13:                                      ; preds = %match.next
  %to16 = load i64, ptr %to, align 8, !dbg !203
  %match.res17 = alloca i64, align 8, !dbg !203
  store i64 0, ptr %match.res17, align 8, !dbg !203
  %tag18 = and i64 %to16, 255, !dbg !203
  %match.cmp21 = icmp eq i64 %tag18, 2, !dbg !203
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !203

match.next15:                                     ; preds = %match.next
  %match.cmp35 = icmp eq i64 %tag, 2, !dbg !206
  br i1 %match.cmp35, label %match.arm34, label %match.next36, !dbg !206

match.end19:                                      ; No predecessors!
  %match.val33 = load i64, ptr %match.res17, align 8, !dbg !206
  store i64 %match.val33, ptr %match.res, align 8, !dbg !206
  br label %match.end, !dbg !206

match.arm20:                                      ; preds = %match.arm13
  ret i1 true, !dbg !207

match.next22:                                     ; preds = %match.arm13
  %match.cmp24 = icmp eq i64 %tag18, 3, !dbg !207
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !207

match.arm23:                                      ; preds = %match.next22
  ret i1 true, !dbg !208

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag18, 4, !dbg !208
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !208

match.arm26:                                      ; preds = %match.next25
  ret i1 true, !dbg !209

match.next28:                                     ; preds = %match.next25
  %match.cmp30 = icmp eq i64 %tag18, 5, !dbg !209
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !209

match.arm29:                                      ; preds = %match.next28
  ret i1 true, !dbg !210

match.next31:                                     ; preds = %match.next28
  br label %match.arm32, !dbg !210

match.arm32:                                      ; preds = %match.next31
  ret i1 false, !dbg !206

match.arm34:                                      ; preds = %match.next15
  %to37 = load i64, ptr %to, align 8, !dbg !206
  %match.res38 = alloca i64, align 8, !dbg !206
  store i64 0, ptr %match.res38, align 8, !dbg !206
  %tag39 = and i64 %to37, 255, !dbg !206
  %match.cmp42 = icmp eq i64 %tag39, 1, !dbg !206
  br i1 %match.cmp42, label %match.arm41, label %match.next43, !dbg !206

match.next36:                                     ; preds = %match.next15
  %match.cmp53 = icmp eq i64 %tag, 3, !dbg !211
  br i1 %match.cmp53, label %match.arm52, label %match.next54, !dbg !211

match.end40:                                      ; No predecessors!
  %match.val51 = load i64, ptr %match.res38, align 8, !dbg !211
  store i64 %match.val51, ptr %match.res, align 8, !dbg !211
  br label %match.end, !dbg !211

match.arm41:                                      ; preds = %match.arm34
  ret i1 true, !dbg !212

match.next43:                                     ; preds = %match.arm34
  %match.cmp45 = icmp eq i64 %tag39, 4, !dbg !212
  br i1 %match.cmp45, label %match.arm44, label %match.next46, !dbg !212

match.arm44:                                      ; preds = %match.next43
  ret i1 true, !dbg !213

match.next46:                                     ; preds = %match.next43
  %match.cmp48 = icmp eq i64 %tag39, 3, !dbg !213
  br i1 %match.cmp48, label %match.arm47, label %match.next49, !dbg !213

match.arm47:                                      ; preds = %match.next46
  ret i1 true, !dbg !214

match.next49:                                     ; preds = %match.next46
  br label %match.arm50, !dbg !214

match.arm50:                                      ; preds = %match.next49
  ret i1 false, !dbg !211

match.arm52:                                      ; preds = %match.next36
  ret i1 false, !dbg !215

match.next54:                                     ; preds = %match.next36
  %match.cmp56 = icmp eq i64 %tag, 4, !dbg !215
  br i1 %match.cmp56, label %match.arm55, label %match.next57, !dbg !215

match.arm55:                                      ; preds = %match.next54
  ret i1 false, !dbg !216

match.next57:                                     ; preds = %match.next54
  %match.cmp59 = icmp eq i64 %tag, 5, !dbg !216
  br i1 %match.cmp59, label %match.arm58, label %match.end, !dbg !216

match.arm58:                                      ; preds = %match.next57
  ret i1 false, !dbg !202
}

define ptr @thread_state_name(i64 %0) !dbg !217 {
entry:
  %state = alloca i64, align 8, !dbg !202
  store i64 %0, ptr %state, align 8, !dbg !202
  %state1 = load i64, ptr %state, align 8, !dbg !202
  %match.res = alloca i64, align 8, !dbg !202
  store i64 0, ptr %match.res, align 8, !dbg !202
  %tag = and i64 %state1, 255, !dbg !202
  %match.cmp = icmp eq i64 %tag, 0, !dbg !202
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !202

match.end:                                        ; preds = %match.next13
  %match.val = load i64, ptr %match.res, align 8, !dbg !218
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !218
  ret ptr %ret.ptr, !dbg !218

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !219

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !219
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !219

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !220

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !220
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !220

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !221

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !221
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !221

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !222

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !222
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !222

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !223

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !223
  br i1 %match.cmp15, label %match.arm14, label %match.end, !dbg !223

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !218
}

define ptr @thread_priority_name(i64 %0) !dbg !224 {
entry:
  %priority = alloca i64, align 8, !dbg !218
  store i64 %0, ptr %priority, align 8, !dbg !218
  %priority1 = load i64, ptr %priority, align 8, !dbg !218
  %match.res = alloca i64, align 8, !dbg !218
  store i64 0, ptr %match.res, align 8, !dbg !218
  %tag = and i64 %priority1, 255, !dbg !218
  %match.cmp = icmp eq i64 %tag, 0, !dbg !218
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !218

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !225
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !225
  ret ptr %ret.ptr, !dbg !225

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !226

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !226
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !226

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !227

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !227
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !227

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !228

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !228
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !228

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !225
}

define ptr @thread_config_summary(ptr %0) !dbg !229 {
entry:
  %config = alloca ptr, align 8, !dbg !225
  store ptr %0, ptr %config, align 8, !dbg !225
  %config1 = load ptr, ptr %config, align 8, !dbg !233
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !233
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !233
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !233
  %priority = load i64, ptr %field, align 8, !dbg !233
  %a.ptr = inttoptr i64 %priority to ptr, !dbg !233
  %call = call ptr @thread_priority_name(ptr %a.ptr), !dbg !233
  %r.i64 = ptrtoint ptr %call to i64, !dbg !233
  %pname = alloca i64, align 8, !dbg !233
  store i64 %r.i64, ptr %pname, align 8, !dbg !233
    #dbg_declare(ptr %pname, !231, !DIExpression(), !234)
  %config2 = load ptr, ptr %config, align 8, !dbg !235
  %v.i643 = ptrtoint ptr %config2 to i64, !dbg !235
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !235
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !235
  %affinity = load i64, ptr %field5, align 8, !dbg !235
  %a.ptr6 = inttoptr i64 %affinity to ptr, !dbg !235
  %call7 = call i64 @cpu_affinity_count(ptr %a.ptr6), !dbg !235
  %acount = alloca i64, align 8, !dbg !235
  store i64 %call7, ptr %acount, align 8, !dbg !235
    #dbg_declare(ptr %acount, !232, !DIExpression(), !236)
  %config8 = load ptr, ptr %config, align 8, !dbg !237
  %field9 = call i64 @ThreadConfig.__field_get_name(ptr %config8), !dbg !237
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), i64 %field9), !dbg !237
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !237
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !237
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !237
  %config12 = load ptr, ptr %config, align 8, !dbg !237
  %field13 = call i64 @ThreadConfig.__field_get_stack_size(ptr %config12), !dbg !237
  %istr = call ptr @__vela_i64_to_string(i64 %field13), !dbg !237
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !237
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 %istr.i64), !dbg !237
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !237
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !237
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !237
  %concat18 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 %r.i64), !dbg !237
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !237
  %concat20 = call ptr @__vela_string_concat(i64 %concat.i6419, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !237
  %concat.i6421 = ptrtoint ptr %concat20 to i64, !dbg !237
  %istr22 = call ptr @__vela_i64_to_string(i64 %call7), !dbg !237
  %istr.i6423 = ptrtoint ptr %istr22 to i64, !dbg !237
  %concat24 = call ptr @__vela_string_concat(i64 %concat.i6421, i64 %istr.i6423), !dbg !237
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !237
  %concat26 = call ptr @__vela_string_concat(i64 %concat.i6425, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !237
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !237
  %ret.ptr = inttoptr i64 %concat.i6427 to ptr, !dbg !237
  ret ptr %ret.ptr, !dbg !237
}

declare ptr @__vela_string_concat(ptr, ptr)

declare ptr @__vela_i64_to_string(i64)

define ptr @thread_handle_summary(ptr %0) !dbg !238 {
entry:
  %handle = alloca ptr, align 8, !dbg !237
  store ptr %0, ptr %handle, align 8, !dbg !237
  %handle1 = load ptr, ptr %handle, align 8, !dbg !241
  %v.i64 = ptrtoint ptr %handle1 to i64, !dbg !241
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !241
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !241
  %state = load i64, ptr %field, align 8, !dbg !241
  %a.ptr = inttoptr i64 %state to ptr, !dbg !241
  %call = call ptr @thread_state_name(ptr %a.ptr), !dbg !241
  %r.i64 = ptrtoint ptr %call to i64, !dbg !241
  %sname = alloca i64, align 8, !dbg !241
  store i64 %r.i64, ptr %sname, align 8, !dbg !241
    #dbg_declare(ptr %sname, !240, !DIExpression(), !242)
  %handle2 = load ptr, ptr %handle, align 8, !dbg !243
  %field3 = call i64 @ThreadHandle.__field_get_id(ptr %handle2), !dbg !243
  %istr = call ptr @__vela_i64_to_string(i64 %field3), !dbg !243
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !243
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !243
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !243
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !243
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !243
  %concat6 = call ptr @__vela_string_concat(i64 %concat.i645, i64 %r.i64), !dbg !243
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !243
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i647, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !243
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !243
  %handle10 = load ptr, ptr %handle, align 8, !dbg !243
  %field11 = call i64 @ThreadHandle.__field_get_error_code(ptr %handle10), !dbg !243
  %istr12 = call ptr @__vela_i64_to_string(i64 %field11), !dbg !243
  %istr.i6413 = ptrtoint ptr %istr12 to i64, !dbg !243
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i649, i64 %istr.i6413), !dbg !243
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !243
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !243
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !243
  %ret.ptr = inttoptr i64 %concat.i6417 to ptr, !dbg !243
  ret ptr %ret.ptr, !dbg !243
}

define ptr @thread_group_summary(ptr %0) !dbg !244 {
entry:
  %group = alloca ptr, align 8, !dbg !243
  store ptr %0, ptr %group, align 8, !dbg !243
  %group1 = load ptr, ptr %group, align 8, !dbg !247
  %v.i64 = ptrtoint ptr %group1 to i64, !dbg !247
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !247
  %call = call i64 @thread_group_count(ptr %a.ptr), !dbg !247
  %total = alloca i64, align 8, !dbg !247
  store i64 %call, ptr %total, align 8, !dbg !247
    #dbg_declare(ptr %total, !246, !DIExpression(), !248)
  %group2 = load ptr, ptr %group, align 8, !dbg !249
  %field = call i64 @ThreadGroup.__field_get_name(ptr %group2), !dbg !249
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), i64 %field), !dbg !249
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !249
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !249
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !249
  %istr = call ptr @__vela_i64_to_string(i64 %call), !dbg !249
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !249
  %concat5 = call ptr @__vela_string_concat(i64 %concat.i644, i64 %istr.i64), !dbg !249
  %concat.i646 = ptrtoint ptr %concat5 to i64, !dbg !249
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i646, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !249
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !249
  %group9 = load ptr, ptr %group, align 8, !dbg !249
  %field10 = call i64 @ThreadGroup.__field_get_completed_count(ptr %group9), !dbg !249
  %istr11 = call ptr @__vela_i64_to_string(i64 %field10), !dbg !249
  %istr.i6412 = ptrtoint ptr %istr11 to i64, !dbg !249
  %concat13 = call ptr @__vela_string_concat(i64 %concat.i648, i64 %istr.i6412), !dbg !249
  %concat.i6414 = ptrtoint ptr %concat13 to i64, !dbg !249
  %concat15 = call ptr @__vela_string_concat(i64 %concat.i6414, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !249
  %concat.i6416 = ptrtoint ptr %concat15 to i64, !dbg !249
  %group17 = load ptr, ptr %group, align 8, !dbg !249
  %field18 = call i64 @ThreadGroup.__field_get_failed_count(ptr %group17), !dbg !249
  %istr19 = call ptr @__vela_i64_to_string(i64 %field18), !dbg !249
  %istr.i6420 = ptrtoint ptr %istr19 to i64, !dbg !249
  %concat21 = call ptr @__vela_string_concat(i64 %concat.i6416, i64 %istr.i6420), !dbg !249
  %concat.i6422 = ptrtoint ptr %concat21 to i64, !dbg !249
  %concat23 = call ptr @__vela_string_concat(i64 %concat.i6422, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !249
  %concat.i6424 = ptrtoint ptr %concat23 to i64, !dbg !249
  %ret.ptr = inttoptr i64 %concat.i6424 to ptr, !dbg !249
  ret ptr %ret.ptr, !dbg !249
}

define i64 @ThreadBuilder.__field_get_config(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0, !dbg !249
  %config = load i64, ptr %f.ptr, align 8, !dbg !249
  ret i64 %config, !dbg !249
}

define i64 @ThreadBuilder.__field_set_config(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0, !dbg !249
  store i64 %1, ptr %f.ptr, align 8, !dbg !249
  ret i64 0, !dbg !249
}

define ptr @new_thread_builder() !dbg !250 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !251
  %call = call ptr @default_thread_config(), !dbg !251
  %r.i64 = ptrtoint ptr %call to i64, !dbg !251
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !251
  store i64 %r.i64, ptr %field, align 8, !dbg !251
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !251
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !251
  ret ptr %ret.ptr, !dbg !251
}

define ptr @builder_name(ptr %0, ptr %1) !dbg !252 {
entry:
  %b = alloca ptr, align 8, !dbg !251
  store ptr %0, ptr %b, align 8, !dbg !251
  %name = alloca ptr, align 8, !dbg !251
  store ptr %1, ptr %name, align 8, !dbg !251
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !253
  %b1 = load ptr, ptr %b, align 8, !dbg !253
  %v.i64 = ptrtoint ptr %b1 to i64, !dbg !253
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !253
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !253
  %config = load i64, ptr %field, align 8, !dbg !253
  %name2 = load ptr, ptr %name, align 8, !dbg !253
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !253
  %a.ptr = inttoptr i64 %config to ptr, !dbg !253
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !253
  %call = call ptr @thread_config_with_name(ptr %a.ptr, ptr %a.ptr4), !dbg !253
  %r.i64 = ptrtoint ptr %call to i64, !dbg !253
  %field5 = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !253
  store i64 %r.i64, ptr %field5, align 8, !dbg !253
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !253
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !253
  ret ptr %ret.ptr, !dbg !253
}

define ptr @builder_stack_size(ptr %0, i64 %1) !dbg !254 {
entry:
  %b = alloca ptr, align 8, !dbg !253
  store ptr %0, ptr %b, align 8, !dbg !253
  %size = alloca i64, align 8, !dbg !253
  store i64 %1, ptr %size, align 8, !dbg !253
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !255
  %b1 = load ptr, ptr %b, align 8, !dbg !255
  %v.i64 = ptrtoint ptr %b1 to i64, !dbg !255
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !255
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !255
  %config = load i64, ptr %field, align 8, !dbg !255
  %size2 = load i64, ptr %size, align 8, !dbg !255
  %a.ptr = inttoptr i64 %config to ptr, !dbg !255
  %call = call ptr @thread_config_with_stack(ptr %a.ptr, i64 %size2), !dbg !255
  %r.i64 = ptrtoint ptr %call to i64, !dbg !255
  %field3 = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !255
  store i64 %r.i64, ptr %field3, align 8, !dbg !255
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !255
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !255
  ret ptr %ret.ptr, !dbg !255
}

define ptr @builder_priority(ptr %0, i64 %1) !dbg !256 {
entry:
  %b = alloca ptr, align 8, !dbg !255
  store ptr %0, ptr %b, align 8, !dbg !255
  %priority = alloca i64, align 8, !dbg !255
  store i64 %1, ptr %priority, align 8, !dbg !255
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !257
  %b1 = load ptr, ptr %b, align 8, !dbg !257
  %v.i64 = ptrtoint ptr %b1 to i64, !dbg !257
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !257
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !257
  %config = load i64, ptr %field, align 8, !dbg !257
  %priority2 = load i64, ptr %priority, align 8, !dbg !257
  %a.ptr = inttoptr i64 %config to ptr, !dbg !257
  %a.ptr3 = inttoptr i64 %priority2 to ptr, !dbg !257
  %call = call ptr @thread_config_with_priority(ptr %a.ptr, ptr %a.ptr3), !dbg !257
  %r.i64 = ptrtoint ptr %call to i64, !dbg !257
  %field4 = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !257
  store i64 %r.i64, ptr %field4, align 8, !dbg !257
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !257
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !257
  ret ptr %ret.ptr, !dbg !257
}

define ptr @builder_affinity(ptr %0, ptr %1) !dbg !258 {
entry:
  %b = alloca ptr, align 8, !dbg !257
  store ptr %0, ptr %b, align 8, !dbg !257
  %affinity = alloca ptr, align 8, !dbg !257
  store ptr %1, ptr %affinity, align 8, !dbg !257
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !259
  %b1 = load ptr, ptr %b, align 8, !dbg !259
  %v.i64 = ptrtoint ptr %b1 to i64, !dbg !259
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !259
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !259
  %config = load i64, ptr %field, align 8, !dbg !259
  %affinity2 = load ptr, ptr %affinity, align 8, !dbg !259
  %v.i643 = ptrtoint ptr %affinity2 to i64, !dbg !259
  %a.ptr = inttoptr i64 %config to ptr, !dbg !259
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !259
  %call = call ptr @thread_config_with_affinity(ptr %a.ptr, ptr %a.ptr4), !dbg !259
  %r.i64 = ptrtoint ptr %call to i64, !dbg !259
  %field5 = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !259
  store i64 %r.i64, ptr %field5, align 8, !dbg !259
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !259
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !259
  ret ptr %ret.ptr, !dbg !259
}

define ptr @builder_build(ptr %0) !dbg !260 {
entry:
  %b = alloca ptr, align 8, !dbg !259
  store ptr %0, ptr %b, align 8, !dbg !259
  %b1 = load ptr, ptr %b, align 8, !dbg !261
  %v.i64 = ptrtoint ptr %b1 to i64, !dbg !261
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !261
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !261
  %config = load i64, ptr %field, align 8, !dbg !261
  %ret.ptr = inttoptr i64 %config to ptr, !dbg !261
  ret ptr %ret.ptr, !dbg !261
}

define i64 @thread_join(ptr %0) !dbg !262 {
entry:
  %handle = alloca ptr, align 8, !dbg !261
  store ptr %0, ptr %handle, align 8, !dbg !261
  %handle1 = load ptr, ptr %handle, align 8, !dbg !261
  %v.i64 = ptrtoint ptr %handle1 to i64, !dbg !261
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !261
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !261
  %state = load i64, ptr %field, align 8, !dbg !261
  %match.res = alloca i64, align 8, !dbg !261
  store i64 0, ptr %match.res, align 8, !dbg !261
  %tag = and i64 %state, 255, !dbg !261
  %match.cmp = icmp eq i64 %tag, 3, !dbg !261
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !261

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !263
  ret i64 %match.val, !dbg !263

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !264

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 4, !dbg !264
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !264

match.arm2:                                       ; preds = %match.next
  %handle5 = load ptr, ptr %handle, align 8, !dbg !265
  %v.i646 = ptrtoint ptr %handle5 to i64, !dbg !265
  %s.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !265
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 5, !dbg !265
  %error_code = load i64, ptr %field8, align 8, !dbg !265
  ret i64 %error_code, !dbg !265

match.next4:                                      ; preds = %match.next
  %match.cmp10 = icmp eq i64 %tag, 5, !dbg !265
  br i1 %match.cmp10, label %match.arm9, label %match.next11, !dbg !265

match.arm9:                                       ; preds = %match.next4
  ret i64 1, !dbg !266

match.next11:                                     ; preds = %match.next4
  br label %match.arm12, !dbg !266

match.arm12:                                      ; preds = %match.next11
  %handle13 = load ptr, ptr %handle, align 8, !dbg !267
  %v.i6414 = ptrtoint ptr %handle13 to i64, !dbg !267
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !267
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 2, !dbg !267
  store i64 3, ptr %field16, align 8, !dbg !267
  ret i64 0, !dbg !263
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/thread/thread.vl", directory: ".")
!2 = distinct !DISubprogram(name: "cpu_affinity_all", linkageName: "cpu_affinity_all", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 109, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "cpu_affinity_single", linkageName: "cpu_affinity_single", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8, !10}
!8 = !DILocalVariable(name: "mask", scope: !6, file: !1, line: 119, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocalVariable(name: "shift", scope: !6, file: !1, line: 120, type: !9)
!11 = !DILocation(line: 116, column: 9, scope: !6)
!12 = !DILocation(line: 119, column: 5, scope: !6)
!13 = !DILocation(line: 119, scope: !6)
!14 = !DILocation(line: 120, column: 5, scope: !6)
!15 = !DILocation(line: 120, scope: !6)
!16 = !DILocation(line: 121, column: 5, scope: !6)
!17 = !DILocation(line: 122, column: 14, scope: !6)
!18 = !DILocation(line: 123, column: 15, scope: !6)
!19 = !DILocation(line: 125, column: 5, scope: !6)
!20 = distinct !DISubprogram(name: "cpu_affinity_mask", linkageName: "cpu_affinity_mask", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 130, column: 5, scope: !20)
!22 = distinct !DISubprogram(name: "cpu_affinity_has", linkageName: "cpu_affinity_has", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !23)
!23 = !{!24, !25}
!24 = !DILocalVariable(name: "bit", scope: !22, file: !1, line: 139, type: !9)
!25 = !DILocalVariable(name: "shift", scope: !22, file: !1, line: 140, type: !9)
!26 = !DILocation(line: 136, column: 9, scope: !22)
!27 = !DILocation(line: 139, column: 5, scope: !22)
!28 = !DILocation(line: 139, scope: !22)
!29 = !DILocation(line: 140, column: 5, scope: !22)
!30 = !DILocation(line: 140, scope: !22)
!31 = !DILocation(line: 141, column: 5, scope: !22)
!32 = !DILocation(line: 142, column: 13, scope: !22)
!33 = !DILocation(line: 143, column: 15, scope: !22)
!34 = !DILocation(line: 145, column: 5, scope: !22)
!35 = distinct !DISubprogram(name: "cpu_affinity_count", linkageName: "cpu_affinity_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !36)
!36 = !{!37, !38}
!37 = !DILocalVariable(name: "count", scope: !35, file: !1, line: 150, type: !9)
!38 = !DILocalVariable(name: "check", scope: !35, file: !1, line: 151, type: !9)
!39 = !DILocation(line: 150, column: 5, scope: !35)
!40 = !DILocation(line: 150, scope: !35)
!41 = !DILocation(line: 151, column: 5, scope: !35)
!42 = !DILocation(line: 151, scope: !35)
!43 = !DILocation(line: 152, column: 5, scope: !35)
!44 = !DILocation(line: 158, column: 5, scope: !35)
!45 = !DILocation(line: 154, column: 19, scope: !35)
!46 = !DILocation(line: 156, column: 15, scope: !35)
!47 = distinct !DISubprogram(name: "default_thread_config", linkageName: "default_thread_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!48 = !DILocation(line: 168, column: 5, scope: !47)
!49 = distinct !DISubprogram(name: "thread_config_with_name", linkageName: "thread_config_with_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!50 = !DILocation(line: 179, column: 5, scope: !49)
!51 = distinct !DISubprogram(name: "thread_config_with_stack", linkageName: "thread_config_with_stack", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !52)
!52 = !{!53}
!53 = !DILocalVariable(name: "actual_size", scope: !51, file: !1, line: 191, type: !9)
!54 = !DILocation(line: 191, column: 5, scope: !51)
!55 = !DILocation(line: 191, scope: !51)
!56 = !DILocation(line: 193, column: 21, scope: !51)
!57 = !DILocation(line: 195, column: 5, scope: !51)
!58 = distinct !DISubprogram(name: "thread_config_with_priority", linkageName: "thread_config_with_priority", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!59 = !DILocation(line: 206, column: 5, scope: !58)
!60 = distinct !DISubprogram(name: "thread_config_with_affinity", linkageName: "thread_config_with_affinity", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!61 = !DILocation(line: 217, column: 5, scope: !60)
!62 = distinct !DISubprogram(name: "thread_config_set_detached", linkageName: "thread_config_set_detached", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!63 = !DILocation(line: 229, column: 5, scope: !62)
!64 = distinct !DISubprogram(name: "new_thread_handle", linkageName: "new_thread_handle", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!65 = !DILocation(line: 245, column: 5, scope: !64)
!66 = distinct !DISubprogram(name: "thread_is_alive", linkageName: "thread_is_alive", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!67 = !DILocation(line: 263, column: 35, scope: !66)
!68 = !DILocation(line: 258, column: 34, scope: !66)
!69 = !DILocation(line: 259, column: 34, scope: !66)
!70 = !DILocation(line: 260, column: 36, scope: !66)
!71 = !DILocation(line: 261, column: 36, scope: !66)
!72 = !DILocation(line: 262, column: 33, scope: !66)
!73 = distinct !DISubprogram(name: "thread_is_complete", linkageName: "thread_is_complete", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!74 = !DILocation(line: 271, column: 16, scope: !73)
!75 = !DILocation(line: 270, column: 36, scope: !73)
!76 = distinct !DISubprogram(name: "thread_has_failed", linkageName: "thread_has_failed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!77 = !DILocation(line: 279, column: 16, scope: !76)
!78 = !DILocation(line: 278, column: 33, scope: !76)
!79 = distinct !DISubprogram(name: "thread_is_detached", linkageName: "thread_is_detached", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!80 = !DILocation(line: 287, column: 16, scope: !79)
!81 = !DILocation(line: 286, column: 35, scope: !79)
!82 = distinct !DISubprogram(name: "thread_set_state", linkageName: "thread_set_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!83 = !DILocation(line: 295, column: 18, scope: !82)
!84 = distinct !DISubprogram(name: "thread_set_result", linkageName: "thread_set_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!85 = !DILocation(line: 300, column: 19, scope: !84)
!86 = !DILocation(line: 301, column: 18, scope: !84)
!87 = distinct !DISubprogram(name: "thread_set_error", linkageName: "thread_set_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!88 = !DILocation(line: 306, column: 23, scope: !87)
!89 = !DILocation(line: 307, column: 18, scope: !87)
!90 = distinct !DISubprogram(name: "thread_set_os_handle", linkageName: "thread_set_os_handle", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!91 = !DILocation(line: 312, column: 22, scope: !90)
!92 = distinct !DISubprogram(name: "new_thread_group", linkageName: "new_thread_group", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !93)
!93 = !{!94}
!94 = !DILocalVariable(name: "effective_max", scope: !92, file: !1, line: 322, type: !9)
!95 = !DILocation(line: 322, column: 5, scope: !92)
!96 = !DILocation(line: 322, scope: !92)
!97 = !DILocation(line: 324, column: 23, scope: !92)
!98 = !DILocation(line: 326, column: 5, scope: !92)
!99 = distinct !DISubprogram(name: "thread_group_add", linkageName: "thread_group_add", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !100)
!100 = !{!101, !102, !103, !104, !105}
!101 = !DILocalVariable(name: "current_count", scope: !99, file: !1, line: 351, type: !9)
!102 = !DILocalVariable(name: "max_count", scope: !99, file: !1, line: 352, type: !9)
!103 = !DILocalVariable(name: "mt", scope: !99, file: !1, line: 353, type: !9)
!104 = !DILocalVariable(name: "result_index", scope: !99, file: !1, line: 365, type: !9)
!105 = !DILocalVariable(name: "ci", scope: !99, file: !1, line: 366, type: !9)
!106 = !DILocation(line: 342, column: 9, scope: !99)
!107 = !DILocation(line: 346, column: 9, scope: !99)
!108 = !DILocation(line: 351, column: 5, scope: !99)
!109 = !DILocation(line: 351, scope: !99)
!110 = !DILocation(line: 352, column: 5, scope: !99)
!111 = !DILocation(line: 352, scope: !99)
!112 = !DILocation(line: 353, column: 5, scope: !99)
!113 = !DILocation(line: 353, scope: !99)
!114 = !DILocation(line: 354, column: 5, scope: !99)
!115 = !DILocation(line: 355, column: 19, scope: !99)
!116 = !DILocation(line: 356, column: 12, scope: !99)
!117 = !DILocation(line: 358, column: 13, scope: !99)
!118 = !DILocation(line: 362, column: 9, scope: !99)
!119 = !DILocation(line: 365, column: 5, scope: !99)
!120 = !DILocation(line: 365, scope: !99)
!121 = !DILocation(line: 366, column: 5, scope: !99)
!122 = !DILocation(line: 366, scope: !99)
!123 = !DILocation(line: 367, column: 5, scope: !99)
!124 = !DILocation(line: 368, column: 22, scope: !99)
!125 = !DILocation(line: 369, column: 12, scope: !99)
!126 = !DILocation(line: 372, column: 5, scope: !99)
!127 = distinct !DISubprogram(name: "thread_group_is_active", linkageName: "thread_group_is_active", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!128 = !DILocation(line: 377, column: 5, scope: !127)
!129 = distinct !DISubprogram(name: "thread_group_all_complete", linkageName: "thread_group_all_complete", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !130)
!130 = !{!131, !132}
!131 = !DILocalVariable(name: "i", scope: !129, file: !1, line: 383, type: !9)
!132 = !DILocalVariable(name: "len", scope: !129, file: !1, line: 384, type: !9)
!133 = !DILocation(line: 383, column: 5, scope: !129)
!134 = !DILocation(line: 383, scope: !129)
!135 = !DILocation(line: 384, column: 5, scope: !129)
!136 = !DILocation(line: 384, scope: !129)
!137 = !DILocation(line: 385, column: 5, scope: !129)
!138 = !DILocation(line: 391, column: 5, scope: !129)
!139 = !DILocation(line: 387, column: 13, scope: !129)
!140 = !DILocation(line: 389, column: 11, scope: !129)
!141 = distinct !DISubprogram(name: "thread_group_count", linkageName: "thread_group_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !142)
!142 = !{!143, !144, !145}
!143 = !DILocalVariable(name: "count", scope: !141, file: !1, line: 396, type: !9)
!144 = !DILocalVariable(name: "i", scope: !141, file: !1, line: 397, type: !9)
!145 = !DILocalVariable(name: "len", scope: !141, file: !1, line: 398, type: !9)
!146 = !DILocation(line: 396, column: 5, scope: !141)
!147 = !DILocation(line: 396, scope: !141)
!148 = !DILocation(line: 397, column: 5, scope: !141)
!149 = !DILocation(line: 397, scope: !141)
!150 = !DILocation(line: 398, column: 5, scope: !141)
!151 = !DILocation(line: 398, scope: !141)
!152 = !DILocation(line: 399, column: 5, scope: !141)
!153 = !DILocation(line: 400, column: 15, scope: !141)
!154 = !DILocation(line: 401, column: 11, scope: !141)
!155 = !DILocation(line: 403, column: 5, scope: !141)
!156 = distinct !DISubprogram(name: "thread_group_completed_count", linkageName: "thread_group_completed_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!157 = !DILocation(line: 408, column: 5, scope: !156)
!158 = distinct !DISubprogram(name: "thread_group_failed_count", linkageName: "thread_group_failed_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!159 = !DILocation(line: 413, column: 5, scope: !158)
!160 = distinct !DISubprogram(name: "thread_group_close", linkageName: "thread_group_close", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!161 = !DILocation(line: 419, column: 21, scope: !160)
!162 = distinct !DISubprogram(name: "thread_group_join_all", linkageName: "thread_group_join_all", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !163)
!163 = !{!164, !165, !166, !167, !168}
!164 = !DILocalVariable(name: "completed", scope: !162, file: !1, line: 428, type: !9)
!165 = !DILocalVariable(name: "failed", scope: !162, file: !1, line: 429, type: !9)
!166 = !DILocalVariable(name: "i", scope: !162, file: !1, line: 430, type: !9)
!167 = !DILocalVariable(name: "len", scope: !162, file: !1, line: 431, type: !9)
!168 = !DILocalVariable(name: "handle_ref", scope: !162, file: !1, line: 433, type: !9)
!169 = !DILocation(line: 428, column: 5, scope: !162)
!170 = !DILocation(line: 428, scope: !162)
!171 = !DILocation(line: 429, column: 5, scope: !162)
!172 = !DILocation(line: 429, scope: !162)
!173 = !DILocation(line: 430, column: 5, scope: !162)
!174 = !DILocation(line: 430, scope: !162)
!175 = !DILocation(line: 431, column: 5, scope: !162)
!176 = !DILocation(line: 431, scope: !162)
!177 = !DILocation(line: 432, column: 5, scope: !162)
!178 = !DILocation(line: 433, column: 9, scope: !162)
!179 = !DILocation(line: 433, scope: !162)
!180 = !DILocation(line: 469, column: 27, scope: !162)
!181 = !DILocation(line: 470, column: 24, scope: !162)
!182 = !DILocation(line: 471, column: 21, scope: !162)
!183 = !DILocation(line: 472, column: 5, scope: !162)
!184 = !DILocation(line: 464, column: 24, scope: !162)
!185 = !DILocation(line: 467, column: 11, scope: !162)
!186 = !DILocation(line: 436, column: 27, scope: !162)
!187 = !DILocation(line: 439, column: 24, scope: !162)
!188 = !DILocation(line: 445, column: 24, scope: !162)
!189 = !DILocation(line: 454, column: 27, scope: !162)
!190 = !DILocation(line: 459, column: 27, scope: !162)
!191 = distinct !DISubprogram(name: "thread_group_has_failures", linkageName: "thread_group_has_failures", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!192 = !DILocation(line: 477, column: 5, scope: !191)
!193 = distinct !DISubprogram(name: "validate_stack_size", linkageName: "validate_stack_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!194 = !DILocation(line: 487, column: 9, scope: !193)
!195 = !DILocation(line: 490, column: 9, scope: !193)
!196 = !DILocation(line: 492, column: 5, scope: !193)
!197 = distinct !DISubprogram(name: "validate_thread_config", linkageName: "validate_thread_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!198 = !DILocation(line: 501, column: 13, scope: !197)
!199 = !DILocation(line: 506, column: 9, scope: !197)
!200 = !DILocation(line: 508, column: 5, scope: !197)
!201 = distinct !DISubprogram(name: "is_valid_state_transition", linkageName: "is_valid_state_transition", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!202 = !DILocation(line: 552, column: 13, scope: !201)
!203 = !DILocation(line: 520, column: 24, scope: !201)
!204 = !DILocation(line: 518, column: 42, scope: !201)
!205 = !DILocation(line: 519, column: 41, scope: !201)
!206 = !DILocation(line: 530, column: 24, scope: !201)
!207 = !DILocation(line: 526, column: 44, scope: !201)
!208 = !DILocation(line: 527, column: 44, scope: !201)
!209 = !DILocation(line: 528, column: 41, scope: !201)
!210 = !DILocation(line: 529, column: 43, scope: !201)
!211 = !DILocation(line: 539, column: 24, scope: !201)
!212 = !DILocation(line: 536, column: 42, scope: !201)
!213 = !DILocation(line: 537, column: 41, scope: !201)
!214 = !DILocation(line: 538, column: 44, scope: !201)
!215 = !DILocation(line: 544, column: 13, scope: !201)
!216 = !DILocation(line: 548, column: 13, scope: !201)
!217 = distinct !DISubprogram(name: "thread_state_name", linkageName: "thread_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!218 = !DILocation(line: 569, column: 35, scope: !217)
!219 = !DILocation(line: 564, column: 34, scope: !217)
!220 = !DILocation(line: 565, column: 34, scope: !217)
!221 = !DILocation(line: 566, column: 36, scope: !217)
!222 = !DILocation(line: 567, column: 36, scope: !217)
!223 = !DILocation(line: 568, column: 33, scope: !217)
!224 = distinct !DISubprogram(name: "thread_priority_name", linkageName: "thread_priority_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!225 = !DILocation(line: 579, column: 38, scope: !224)
!226 = !DILocation(line: 576, column: 33, scope: !224)
!227 = !DILocation(line: 577, column: 36, scope: !224)
!228 = !DILocation(line: 578, column: 34, scope: !224)
!229 = distinct !DISubprogram(name: "thread_config_summary", linkageName: "thread_config_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !230)
!230 = !{!231, !232}
!231 = !DILocalVariable(name: "pname", scope: !229, file: !1, line: 585, type: !9)
!232 = !DILocalVariable(name: "acount", scope: !229, file: !1, line: 586, type: !9)
!233 = !DILocation(line: 585, column: 5, scope: !229)
!234 = !DILocation(line: 585, scope: !229)
!235 = !DILocation(line: 586, column: 5, scope: !229)
!236 = !DILocation(line: 586, scope: !229)
!237 = !DILocation(line: 587, column: 5, scope: !229)
!238 = distinct !DISubprogram(name: "thread_handle_summary", linkageName: "thread_handle_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !239)
!239 = !{!240}
!240 = !DILocalVariable(name: "sname", scope: !238, file: !1, line: 592, type: !9)
!241 = !DILocation(line: 592, column: 5, scope: !238)
!242 = !DILocation(line: 592, scope: !238)
!243 = !DILocation(line: 593, column: 5, scope: !238)
!244 = distinct !DISubprogram(name: "thread_group_summary", linkageName: "thread_group_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !245)
!245 = !{!246}
!246 = !DILocalVariable(name: "total", scope: !244, file: !1, line: 598, type: !9)
!247 = !DILocation(line: 598, column: 5, scope: !244)
!248 = !DILocation(line: 598, scope: !244)
!249 = !DILocation(line: 599, column: 5, scope: !244)
!250 = distinct !DISubprogram(name: "new_thread_builder", linkageName: "new_thread_builder", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!251 = !DILocation(line: 613, column: 5, scope: !250)
!252 = distinct !DISubprogram(name: "builder_name", linkageName: "builder_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!253 = !DILocation(line: 617, column: 5, scope: !252)
!254 = distinct !DISubprogram(name: "builder_stack_size", linkageName: "builder_stack_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!255 = !DILocation(line: 621, column: 5, scope: !254)
!256 = distinct !DISubprogram(name: "builder_priority", linkageName: "builder_priority", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!257 = !DILocation(line: 625, column: 5, scope: !256)
!258 = distinct !DISubprogram(name: "builder_affinity", linkageName: "builder_affinity", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!259 = !DILocation(line: 629, column: 5, scope: !258)
!260 = distinct !DISubprogram(name: "builder_build", linkageName: "builder_build", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!261 = !DILocation(line: 633, column: 5, scope: !260)
!262 = distinct !DISubprogram(name: "thread_join", linkageName: "thread_join", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!263 = !DILocation(line: 653, column: 13, scope: !262)
!264 = !DILocation(line: 645, column: 36, scope: !262)
!265 = !DILocation(line: 646, column: 33, scope: !262)
!266 = !DILocation(line: 647, column: 35, scope: !262)
!267 = !DILocation(line: 652, column: 26, scope: !262)
