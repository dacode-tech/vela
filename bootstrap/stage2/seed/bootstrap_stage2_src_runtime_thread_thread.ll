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

define i64 @CpuAffinity.__field_get_mask(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  %mask = load i64, ptr %f.ptr, align 8
  ret i64 %mask
}

define i64 @CpuAffinity.__field_set_mask(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ThreadConfig.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @ThreadConfig.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ThreadConfig.__field_get_stack_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %stack_size = load i64, ptr %f.ptr, align 8
  ret i64 %stack_size
}

define i64 @ThreadConfig.__field_set_stack_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ThreadConfig.__field_get_priority(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %priority = load i64, ptr %f.ptr, align 8
  ret i64 %priority
}

define i64 @ThreadConfig.__field_set_priority(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ThreadConfig.__field_get_affinity(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %affinity = load i64, ptr %f.ptr, align 8
  ret i64 %affinity
}

define i64 @ThreadConfig.__field_set_affinity(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ThreadConfig.__field_get_is_detached(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %is_detached = load i64, ptr %f.ptr, align 8
  ret i64 %is_detached
}

define i64 @ThreadConfig.__field_set_is_detached(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ThreadHandle.__field_get_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %id = load i64, ptr %f.ptr, align 8
  ret i64 %id
}

define i64 @ThreadHandle.__field_set_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ThreadHandle.__field_get_os_handle(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %os_handle = load i64, ptr %f.ptr, align 8
  ret i64 %os_handle
}

define i64 @ThreadHandle.__field_set_os_handle(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ThreadHandle.__field_get_state(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %state = load i64, ptr %f.ptr, align 8
  ret i64 %state
}

define i64 @ThreadHandle.__field_set_state(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ThreadHandle.__field_get_config(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %config = load i64, ptr %f.ptr, align 8
  ret i64 %config
}

define i64 @ThreadHandle.__field_set_config(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ThreadHandle.__field_get_result(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %result = load i64, ptr %f.ptr, align 8
  ret i64 %result
}

define i64 @ThreadHandle.__field_set_result(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ThreadHandle.__field_get_error_code(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %error_code = load i64, ptr %f.ptr, align 8
  ret i64 %error_code
}

define i64 @ThreadHandle.__field_set_error_code(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ThreadGroup.__field_get_threads(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %threads = load i64, ptr %f.ptr, align 8
  ret i64 %threads
}

define i64 @ThreadGroup.__field_set_threads(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ThreadGroup.__field_get_max_threads(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %max_threads = load i64, ptr %f.ptr, align 8
  ret i64 %max_threads
}

define i64 @ThreadGroup.__field_set_max_threads(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ThreadGroup.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @ThreadGroup.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ThreadGroup.__field_get_is_active(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %is_active = load i64, ptr %f.ptr, align 8
  ret i64 %is_active
}

define i64 @ThreadGroup.__field_set_is_active(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ThreadGroup.__field_get_completed_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %completed_count = load i64, ptr %f.ptr, align 8
  ret i64 %completed_count
}

define i64 @ThreadGroup.__field_set_completed_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ThreadGroup.__field_get_failed_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %failed_count = load i64, ptr %f.ptr, align 8
  ret i64 %failed_count
}

define i64 @ThreadGroup.__field_set_failed_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @cpu_affinity_all() !dbg !2 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !5
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 -1, ptr %field, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

define i64 @cpu_affinity_single(i64 %0) !dbg !6 {
entry:
  %cpu = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %cpu, align 8, !dbg !5
  %cpu1 = load i64, ptr %cpu, align 8, !dbg !5, !tbaa !11
  %gt = icmp sgt i64 %cpu1, 63, !dbg !5
  %gt.i64 = zext i1 %gt to i64, !dbg !5
  %cond = trunc i64 %gt.i64 to i1, !dbg !5
  br i1 %cond, label %then, label %else, !dbg !5

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !15
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !15
  store i64 0, ptr %field, align 8, !dbg !15
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !15
  ret i64 %struct.i64, !dbg !15

else:                                             ; preds = %entry
  br label %merge, !dbg !15

merge:                                            ; preds = %else
  %mask = alloca i64, align 8, !dbg !16
  store i64 1, ptr %mask, align 8, !dbg !16, !tbaa !11
    #dbg_declare(ptr %mask, !8, !DIExpression(), !17)
  %shift = alloca i64, align 8, !dbg !18
  store i64 0, ptr %shift, align 8, !dbg !18, !tbaa !11
    #dbg_declare(ptr %shift, !10, !DIExpression(), !19)
  br label %while.cond, !dbg !20

while.cond:                                       ; preds = %while.body, %merge
  %shift2 = load i64, ptr %shift, align 8, !dbg !20, !tbaa !11
  %cpu3 = load i64, ptr %cpu, align 8, !dbg !20, !tbaa !11
  %lt = icmp slt i64 %shift2, %cpu3, !dbg !20
  %lt.i64 = zext i1 %lt to i64, !dbg !20
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !20
  br i1 %cond4, label %while.body, label %while.end, !dbg !20

while.body:                                       ; preds = %while.cond
  %mask5 = load i64, ptr %mask, align 8, !dbg !21, !tbaa !11
  %mul = mul i64 %mask5, 2, !dbg !21
  store i64 %mul, ptr %mask, align 8, !dbg !21, !tbaa !11
  %shift6 = load i64, ptr %shift, align 8, !dbg !22, !tbaa !11
  %add = add i64 %shift6, 1, !dbg !22
  store i64 %add, ptr %shift, align 8, !dbg !22, !tbaa !11
  br label %while.cond, !dbg !22

while.end:                                        ; preds = %while.cond
  %struct7 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !23
  %mask8 = load i64, ptr %mask, align 8, !dbg !23, !tbaa !11
  %field9 = getelementptr inbounds nuw { i64 }, ptr %struct7, i32 0, i32 0, !dbg !23
  store i64 %mask8, ptr %field9, align 8, !dbg !23
  %struct.i6410 = ptrtoint ptr %struct7 to i64, !dbg !23
  ret i64 %struct.i6410, !dbg !23
}

define i64 @cpu_affinity_mask(i64 %0) !dbg !24 {
entry:
  %mask = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %mask, align 8, !dbg !23
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !25
  %mask1 = load i64, ptr %mask, align 8, !dbg !25, !tbaa !11
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !25
  store i64 %mask1, ptr %field, align 8, !dbg !25
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !25
  ret i64 %struct.i64, !dbg !25
}

define i64 @cpu_affinity_has(i64 %0, i64 %1) !dbg !26 {
entry:
  %affinity = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %affinity, align 8, !dbg !25
  %cpu = alloca i64, align 8, !dbg !25
  store i64 %1, ptr %cpu, align 8, !dbg !25
  %cpu1 = load i64, ptr %cpu, align 8, !dbg !25, !tbaa !11
  %gt = icmp sgt i64 %cpu1, 63, !dbg !25
  %gt.i64 = zext i1 %gt to i64, !dbg !25
  %cond = trunc i64 %gt.i64 to i1, !dbg !25
  br i1 %cond, label %then, label %else, !dbg !25

then:                                             ; preds = %entry
  ret i64 0, !dbg !30

else:                                             ; preds = %entry
  br label %merge, !dbg !30

merge:                                            ; preds = %else
  %bit = alloca i64, align 8, !dbg !31
  store i64 1, ptr %bit, align 8, !dbg !31, !tbaa !11
    #dbg_declare(ptr %bit, !28, !DIExpression(), !32)
  %shift = alloca i64, align 8, !dbg !33
  store i64 0, ptr %shift, align 8, !dbg !33, !tbaa !11
    #dbg_declare(ptr %shift, !29, !DIExpression(), !34)
  br label %while.cond, !dbg !35

while.cond:                                       ; preds = %while.body, %merge
  %shift2 = load i64, ptr %shift, align 8, !dbg !35, !tbaa !11
  %cpu3 = load i64, ptr %cpu, align 8, !dbg !35, !tbaa !11
  %lt = icmp slt i64 %shift2, %cpu3, !dbg !35
  %lt.i64 = zext i1 %lt to i64, !dbg !35
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !35
  br i1 %cond4, label %while.body, label %while.end, !dbg !35

while.body:                                       ; preds = %while.cond
  %bit5 = load i64, ptr %bit, align 8, !dbg !36, !tbaa !11
  %mul = mul i64 %bit5, 2, !dbg !36
  store i64 %mul, ptr %bit, align 8, !dbg !36, !tbaa !11
  %shift6 = load i64, ptr %shift, align 8, !dbg !37, !tbaa !11
  %add = add i64 %shift6, 1, !dbg !37
  store i64 %add, ptr %shift, align 8, !dbg !37, !tbaa !11
  br label %while.cond, !dbg !37

while.end:                                        ; preds = %while.cond
  %affinity7 = load i64, ptr %affinity, align 8, !dbg !38, !tbaa !11
  %s.ptr = inttoptr i64 %affinity7 to ptr, !dbg !38
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !38
  %mask = load i64, ptr %field, align 8, !dbg !38
  %bit8 = load i64, ptr %bit, align 8, !dbg !38, !tbaa !11
  %and = and i64 %mask, %bit8, !dbg !38
  %ne = icmp ne i64 %and, 0, !dbg !38
  %ne.i64 = zext i1 %ne to i64, !dbg !38
  ret i64 %ne.i64, !dbg !38
}

define i64 @cpu_affinity_count(i64 %0) !dbg !39 {
entry:
  %affinity = alloca i64, align 8, !dbg !38
  store i64 %0, ptr %affinity, align 8, !dbg !38
  %count = alloca i64, align 8, !dbg !43
  store i64 0, ptr %count, align 8, !dbg !43, !tbaa !11
    #dbg_declare(ptr %count, !41, !DIExpression(), !44)
  %check = alloca i64, align 8, !dbg !45
  store i64 0, ptr %check, align 8, !dbg !45, !tbaa !11
    #dbg_declare(ptr %check, !42, !DIExpression(), !46)
  br label %while.cond, !dbg !47

while.cond:                                       ; preds = %merge, %entry
  %check1 = load i64, ptr %check, align 8, !dbg !47, !tbaa !11
  %le = icmp sle i64 %check1, 63, !dbg !47
  %le.i64 = zext i1 %le to i64, !dbg !47
  %cond = trunc i64 %le.i64 to i1, !dbg !47
  br i1 %cond, label %while.body, label %while.end, !dbg !47

while.body:                                       ; preds = %while.cond
  %affinity2 = load i64, ptr %affinity, align 8, !dbg !47, !tbaa !11
  %check3 = load i64, ptr %check, align 8, !dbg !47, !tbaa !11
  %call = call i64 @cpu_affinity_has(i64 %affinity2, i64 %check3), !dbg !47
  %cond4 = trunc i64 %call to i1, !dbg !47
  br i1 %cond4, label %then, label %else, !dbg !47

while.end:                                        ; preds = %while.cond
  %count8 = load i64, ptr %count, align 8, !dbg !48, !tbaa !11
  ret i64 %count8, !dbg !48

then:                                             ; preds = %while.body
  %count5 = load i64, ptr %count, align 8, !dbg !49, !tbaa !11
  %add = add i64 %count5, 1, !dbg !49
  store i64 %add, ptr %count, align 8, !dbg !49, !tbaa !11
  br label %merge, !dbg !49

else:                                             ; preds = %while.body
  br label %merge, !dbg !49

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !49
  %check6 = load i64, ptr %check, align 8, !dbg !50, !tbaa !11
  %add7 = add i64 %check6, 1, !dbg !50
  store i64 %add7, ptr %check, align 8, !dbg !50, !tbaa !11
  br label %while.cond, !dbg !50
}

define i64 @default_thread_config() !dbg !51 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !52
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !52
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !52
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !52
  store i64 2097152, ptr %field1, align 8, !dbg !52
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !52
  store i64 1, ptr %field2, align 8, !dbg !52
  %call = call i64 @cpu_affinity_all(), !dbg !52
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !52
  store i64 %call, ptr %field3, align 8, !dbg !52
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !52
  store i64 0, ptr %field4, align 8, !dbg !52
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !52
  ret i64 %struct.i64, !dbg !52
}

define i64 @thread_config_with_name(i64 %0, i64 %1) !dbg !53 {
entry:
  %config = alloca i64, align 8, !dbg !52
  store i64 %0, ptr %config, align 8, !dbg !52
  %name = alloca i64, align 8, !dbg !52
  store i64 %1, ptr %name, align 8, !dbg !52
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !54
  %name1 = load i64, ptr %name, align 8, !dbg !54, !tbaa !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !54
  store i64 %name1, ptr %field, align 8, !dbg !54
  %config2 = load i64, ptr %config, align 8, !dbg !54, !tbaa !11
  %s.ptr = inttoptr i64 %config2 to ptr, !dbg !54
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !54
  %stack_size = load i64, ptr %field3, align 8, !dbg !54
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !54
  store i64 %stack_size, ptr %field4, align 8, !dbg !54
  %config5 = load i64, ptr %config, align 8, !dbg !54, !tbaa !11
  %s.ptr6 = inttoptr i64 %config5 to ptr, !dbg !54
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !54
  %priority = load i64, ptr %field7, align 8, !dbg !54
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !54
  store i64 %priority, ptr %field8, align 8, !dbg !54
  %config9 = load i64, ptr %config, align 8, !dbg !54, !tbaa !11
  %s.ptr10 = inttoptr i64 %config9 to ptr, !dbg !54
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 3, !dbg !54
  %affinity = load i64, ptr %field11, align 8, !dbg !54
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !54
  store i64 %affinity, ptr %field12, align 8, !dbg !54
  %config13 = load i64, ptr %config, align 8, !dbg !54, !tbaa !11
  %s.ptr14 = inttoptr i64 %config13 to ptr, !dbg !54
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 4, !dbg !54
  %is_detached = load i64, ptr %field15, align 8, !dbg !54
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !54
  store i64 %is_detached, ptr %field16, align 8, !dbg !54
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !54
  ret i64 %struct.i64, !dbg !54
}

define i64 @thread_config_with_stack(i64 %0, i64 %1) !dbg !55 {
entry:
  %config = alloca i64, align 8, !dbg !54
  store i64 %0, ptr %config, align 8, !dbg !54
  %stack_size = alloca i64, align 8, !dbg !54
  store i64 %1, ptr %stack_size, align 8, !dbg !54
  %actual_size = alloca i64, align 8, !dbg !58
  %stack_size1 = load i64, ptr %stack_size, align 8, !dbg !58, !tbaa !11
  store i64 %stack_size1, ptr %actual_size, align 8, !dbg !58, !tbaa !11
    #dbg_declare(ptr %actual_size, !57, !DIExpression(), !59)
  %actual_size2 = load i64, ptr %actual_size, align 8, !dbg !58, !tbaa !11
  %lt = icmp slt i64 %actual_size2, 16384, !dbg !58
  %lt.i64 = zext i1 %lt to i64, !dbg !58
  %cond = trunc i64 %lt.i64 to i1, !dbg !58
  br i1 %cond, label %then, label %else, !dbg !58

then:                                             ; preds = %entry
  store i64 16384, ptr %actual_size, align 8, !dbg !60, !tbaa !11
  br label %merge, !dbg !60

else:                                             ; preds = %entry
  br label %merge, !dbg !60

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 16384, %then ], [ 0, %else ], !dbg !60
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !61
  %config3 = load i64, ptr %config, align 8, !dbg !61, !tbaa !11
  %s.ptr = inttoptr i64 %config3 to ptr, !dbg !61
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !61
  %name = load i64, ptr %field, align 8, !dbg !61
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !61
  store i64 %name, ptr %field4, align 8, !dbg !61
  %actual_size5 = load i64, ptr %actual_size, align 8, !dbg !61, !tbaa !11
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !61
  store i64 %actual_size5, ptr %field6, align 8, !dbg !61
  %config7 = load i64, ptr %config, align 8, !dbg !61, !tbaa !11
  %s.ptr8 = inttoptr i64 %config7 to ptr, !dbg !61
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !61
  %priority = load i64, ptr %field9, align 8, !dbg !61
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !61
  store i64 %priority, ptr %field10, align 8, !dbg !61
  %config11 = load i64, ptr %config, align 8, !dbg !61, !tbaa !11
  %s.ptr12 = inttoptr i64 %config11 to ptr, !dbg !61
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !61
  %affinity = load i64, ptr %field13, align 8, !dbg !61
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !61
  store i64 %affinity, ptr %field14, align 8, !dbg !61
  %config15 = load i64, ptr %config, align 8, !dbg !61, !tbaa !11
  %s.ptr16 = inttoptr i64 %config15 to ptr, !dbg !61
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 4, !dbg !61
  %is_detached = load i64, ptr %field17, align 8, !dbg !61
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !61
  store i64 %is_detached, ptr %field18, align 8, !dbg !61
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !61
  ret i64 %struct.i64, !dbg !61
}

define i64 @thread_config_with_priority(i64 %0, i64 %1) !dbg !62 {
entry:
  %config = alloca i64, align 8, !dbg !61
  store i64 %0, ptr %config, align 8, !dbg !61
  %priority = alloca i64, align 8, !dbg !61
  store i64 %1, ptr %priority, align 8, !dbg !61
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !63
  %config1 = load i64, ptr %config, align 8, !dbg !63, !tbaa !11
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !63
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !63
  %name = load i64, ptr %field, align 8, !dbg !63
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !63
  store i64 %name, ptr %field2, align 8, !dbg !63
  %config3 = load i64, ptr %config, align 8, !dbg !63, !tbaa !11
  %s.ptr4 = inttoptr i64 %config3 to ptr, !dbg !63
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !63
  %stack_size = load i64, ptr %field5, align 8, !dbg !63
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !63
  store i64 %stack_size, ptr %field6, align 8, !dbg !63
  %priority7 = load i64, ptr %priority, align 8, !dbg !63, !tbaa !11
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !63
  store i64 %priority7, ptr %field8, align 8, !dbg !63
  %config9 = load i64, ptr %config, align 8, !dbg !63, !tbaa !11
  %s.ptr10 = inttoptr i64 %config9 to ptr, !dbg !63
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 3, !dbg !63
  %affinity = load i64, ptr %field11, align 8, !dbg !63
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !63
  store i64 %affinity, ptr %field12, align 8, !dbg !63
  %config13 = load i64, ptr %config, align 8, !dbg !63, !tbaa !11
  %s.ptr14 = inttoptr i64 %config13 to ptr, !dbg !63
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 4, !dbg !63
  %is_detached = load i64, ptr %field15, align 8, !dbg !63
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !63
  store i64 %is_detached, ptr %field16, align 8, !dbg !63
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !63
  ret i64 %struct.i64, !dbg !63
}

define i64 @thread_config_with_affinity(i64 %0, i64 %1) !dbg !64 {
entry:
  %config = alloca i64, align 8, !dbg !63
  store i64 %0, ptr %config, align 8, !dbg !63
  %affinity = alloca i64, align 8, !dbg !63
  store i64 %1, ptr %affinity, align 8, !dbg !63
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !65
  %config1 = load i64, ptr %config, align 8, !dbg !65, !tbaa !11
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !65
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !65
  %name = load i64, ptr %field, align 8, !dbg !65
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !65
  store i64 %name, ptr %field2, align 8, !dbg !65
  %config3 = load i64, ptr %config, align 8, !dbg !65, !tbaa !11
  %s.ptr4 = inttoptr i64 %config3 to ptr, !dbg !65
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !65
  %stack_size = load i64, ptr %field5, align 8, !dbg !65
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !65
  store i64 %stack_size, ptr %field6, align 8, !dbg !65
  %config7 = load i64, ptr %config, align 8, !dbg !65, !tbaa !11
  %s.ptr8 = inttoptr i64 %config7 to ptr, !dbg !65
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !65
  %priority = load i64, ptr %field9, align 8, !dbg !65
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !65
  store i64 %priority, ptr %field10, align 8, !dbg !65
  %affinity11 = load i64, ptr %affinity, align 8, !dbg !65, !tbaa !11
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !65
  store i64 %affinity11, ptr %field12, align 8, !dbg !65
  %config13 = load i64, ptr %config, align 8, !dbg !65, !tbaa !11
  %s.ptr14 = inttoptr i64 %config13 to ptr, !dbg !65
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 4, !dbg !65
  %is_detached = load i64, ptr %field15, align 8, !dbg !65
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !65
  store i64 %is_detached, ptr %field16, align 8, !dbg !65
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !65
  ret i64 %struct.i64, !dbg !65
}

define i64 @thread_config_set_detached(i64 %0) !dbg !66 {
entry:
  %config = alloca i64, align 8, !dbg !65
  store i64 %0, ptr %config, align 8, !dbg !65
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !67
  %config1 = load i64, ptr %config, align 8, !dbg !67, !tbaa !11
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !67
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !67
  %name = load i64, ptr %field, align 8, !dbg !67
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !67
  store i64 %name, ptr %field2, align 8, !dbg !67
  %config3 = load i64, ptr %config, align 8, !dbg !67, !tbaa !11
  %s.ptr4 = inttoptr i64 %config3 to ptr, !dbg !67
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !67
  %stack_size = load i64, ptr %field5, align 8, !dbg !67
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !67
  store i64 %stack_size, ptr %field6, align 8, !dbg !67
  %config7 = load i64, ptr %config, align 8, !dbg !67, !tbaa !11
  %s.ptr8 = inttoptr i64 %config7 to ptr, !dbg !67
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !67
  %priority = load i64, ptr %field9, align 8, !dbg !67
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !67
  store i64 %priority, ptr %field10, align 8, !dbg !67
  %config11 = load i64, ptr %config, align 8, !dbg !67, !tbaa !11
  %s.ptr12 = inttoptr i64 %config11 to ptr, !dbg !67
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !67
  %affinity = load i64, ptr %field13, align 8, !dbg !67
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !67
  store i64 %affinity, ptr %field14, align 8, !dbg !67
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !67
  store i64 1, ptr %field15, align 8, !dbg !67
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !67
  ret i64 %struct.i64, !dbg !67
}

define i64 @new_thread_handle(i64 %0, i64 %1) !dbg !68 {
entry:
  %id = alloca i64, align 8, !dbg !67
  store i64 %0, ptr %id, align 8, !dbg !67
  %config = alloca i64, align 8, !dbg !67
  store i64 %1, ptr %config, align 8, !dbg !67
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !69
  %id1 = load i64, ptr %id, align 8, !dbg !69, !tbaa !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !69
  store i64 %id1, ptr %field, align 8, !dbg !69
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !69
  store i64 0, ptr %field2, align 8, !dbg !69
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !69
  store i64 0, ptr %field3, align 8, !dbg !69
  %config4 = load i64, ptr %config, align 8, !dbg !69, !tbaa !11
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !69
  store i64 %config4, ptr %field5, align 8, !dbg !69
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !69
  store i64 0, ptr %field6, align 8, !dbg !69
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !69
  store i64 0, ptr %field7, align 8, !dbg !69
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !69
  ret i64 %struct.i64, !dbg !69
}

define i64 @thread_is_alive(i64 %0) !dbg !70 {
entry:
  %handle = alloca i64, align 8, !dbg !69
  store i64 %0, ptr %handle, align 8, !dbg !69
  %handle1 = load i64, ptr %handle, align 8, !dbg !69, !tbaa !11
  %s.ptr = inttoptr i64 %handle1 to ptr, !dbg !69
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !69
  %state = load i64, ptr %field, align 8, !dbg !69
  %match.res = alloca i64, align 8, !dbg !69
  store i64 0, ptr %match.res, align 8, !dbg !69
  %tag = and i64 %state, 255, !dbg !69
  %match.cmp = icmp eq i64 %tag, 0, !dbg !69
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !69

match.end:                                        ; preds = %match.next13
  %match.val = load i64, ptr %match.res, align 8, !dbg !71
  ret i64 %match.val, !dbg !71

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !72

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !72
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !72

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !73

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !73
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !73

match.arm5:                                       ; preds = %match.next4
  ret i64 1, !dbg !74

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !74
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !74

match.arm8:                                       ; preds = %match.next7
  ret i64 0, !dbg !75

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !75
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !75

match.arm11:                                      ; preds = %match.next10
  ret i64 0, !dbg !76

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !76
  br i1 %match.cmp15, label %match.arm14, label %match.end, !dbg !76

match.arm14:                                      ; preds = %match.next13
  ret i64 0, !dbg !71
}

define i64 @thread_is_complete(i64 %0) !dbg !77 {
entry:
  %handle = alloca i64, align 8, !dbg !71
  store i64 %0, ptr %handle, align 8, !dbg !71
  %handle1 = load i64, ptr %handle, align 8, !dbg !71, !tbaa !11
  %s.ptr = inttoptr i64 %handle1 to ptr, !dbg !71
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !71
  %state = load i64, ptr %field, align 8, !dbg !71
  %match.res = alloca i64, align 8, !dbg !71
  store i64 0, ptr %match.res, align 8, !dbg !71
  %tag = and i64 %state, 255, !dbg !71
  %match.cmp = icmp eq i64 %tag, 3, !dbg !71
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !71

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !78
  ret i64 %match.val, !dbg !78

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !79

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !79

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !78
}

define i64 @thread_has_failed(i64 %0) !dbg !80 {
entry:
  %handle = alloca i64, align 8, !dbg !78
  store i64 %0, ptr %handle, align 8, !dbg !78
  %handle1 = load i64, ptr %handle, align 8, !dbg !78, !tbaa !11
  %s.ptr = inttoptr i64 %handle1 to ptr, !dbg !78
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !78
  %state = load i64, ptr %field, align 8, !dbg !78
  %match.res = alloca i64, align 8, !dbg !78
  store i64 0, ptr %match.res, align 8, !dbg !78
  %tag = and i64 %state, 255, !dbg !78
  %match.cmp = icmp eq i64 %tag, 4, !dbg !78
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !78

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !81
  ret i64 %match.val, !dbg !81

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !82

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !82

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !81
}

define i64 @thread_is_detached(i64 %0) !dbg !83 {
entry:
  %handle = alloca i64, align 8, !dbg !81
  store i64 %0, ptr %handle, align 8, !dbg !81
  %handle1 = load i64, ptr %handle, align 8, !dbg !81, !tbaa !11
  %s.ptr = inttoptr i64 %handle1 to ptr, !dbg !81
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !81
  %state = load i64, ptr %field, align 8, !dbg !81
  %match.res = alloca i64, align 8, !dbg !81
  store i64 0, ptr %match.res, align 8, !dbg !81
  %tag = and i64 %state, 255, !dbg !81
  %match.cmp = icmp eq i64 %tag, 5, !dbg !81
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !81

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !84
  ret i64 %match.val, !dbg !84

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !85

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !85

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !84
}

define i64 @thread_set_state(i64 %0, i64 %1) !dbg !86 {
entry:
  %handle = alloca i64, align 8, !dbg !84
  store i64 %0, ptr %handle, align 8, !dbg !84
  %state = alloca i64, align 8, !dbg !84
  store i64 %1, ptr %state, align 8, !dbg !84
  %state1 = load i64, ptr %state, align 8, !dbg !87, !tbaa !11
  %handle2 = load i64, ptr %handle, align 8, !dbg !87, !tbaa !11
  %s.ptr = inttoptr i64 %handle2 to ptr, !dbg !87
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !87
  store i64 %state1, ptr %field, align 8, !dbg !87
  ret i64 %state1, !dbg !87
}

define i64 @thread_set_result(i64 %0, i64 %1) !dbg !88 {
entry:
  %handle = alloca i64, align 8, !dbg !87
  store i64 %0, ptr %handle, align 8, !dbg !87
  %result = alloca i64, align 8, !dbg !87
  store i64 %1, ptr %result, align 8, !dbg !87
  %result1 = load i64, ptr %result, align 8, !dbg !89, !tbaa !11
  %handle2 = load i64, ptr %handle, align 8, !dbg !89, !tbaa !11
  %s.ptr = inttoptr i64 %handle2 to ptr, !dbg !89
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !89
  store i64 %result1, ptr %field, align 8, !dbg !89
  %handle3 = load i64, ptr %handle, align 8, !dbg !90, !tbaa !11
  %s.ptr4 = inttoptr i64 %handle3 to ptr, !dbg !90
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !90
  store i64 3, ptr %field5, align 8, !dbg !90
  ret i64 3, !dbg !90
}

define i64 @thread_set_error(i64 %0, i64 %1) !dbg !91 {
entry:
  %handle = alloca i64, align 8, !dbg !90
  store i64 %0, ptr %handle, align 8, !dbg !90
  %code = alloca i64, align 8, !dbg !90
  store i64 %1, ptr %code, align 8, !dbg !90
  %code1 = load i64, ptr %code, align 8, !dbg !92, !tbaa !11
  %handle2 = load i64, ptr %handle, align 8, !dbg !92, !tbaa !11
  %s.ptr = inttoptr i64 %handle2 to ptr, !dbg !92
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !92
  store i64 %code1, ptr %field, align 8, !dbg !92
  %handle3 = load i64, ptr %handle, align 8, !dbg !93, !tbaa !11
  %s.ptr4 = inttoptr i64 %handle3 to ptr, !dbg !93
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !93
  store i64 4, ptr %field5, align 8, !dbg !93
  ret i64 4, !dbg !93
}

define i64 @thread_set_os_handle(i64 %0, i64 %1) !dbg !94 {
entry:
  %handle = alloca i64, align 8, !dbg !93
  store i64 %0, ptr %handle, align 8, !dbg !93
  %os_handle = alloca i64, align 8, !dbg !93
  store i64 %1, ptr %os_handle, align 8, !dbg !93
  %os_handle1 = load i64, ptr %os_handle, align 8, !dbg !95, !tbaa !11
  %handle2 = load i64, ptr %handle, align 8, !dbg !95, !tbaa !11
  %s.ptr = inttoptr i64 %handle2 to ptr, !dbg !95
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !95
  store i64 %os_handle1, ptr %field, align 8, !dbg !95
  ret i64 %os_handle1, !dbg !95
}

define i64 @new_thread_group(i64 %0, i64 %1) !dbg !96 {
entry:
  %name = alloca i64, align 8, !dbg !95
  store i64 %0, ptr %name, align 8, !dbg !95
  %max_threads = alloca i64, align 8, !dbg !95
  store i64 %1, ptr %max_threads, align 8, !dbg !95
  %effective_max = alloca i64, align 8, !dbg !99
  %max_threads1 = load i64, ptr %max_threads, align 8, !dbg !99, !tbaa !11
  store i64 %max_threads1, ptr %effective_max, align 8, !dbg !99, !tbaa !11
    #dbg_declare(ptr %effective_max, !98, !DIExpression(), !100)
  %effective_max2 = load i64, ptr %effective_max, align 8, !dbg !99, !tbaa !11
  %eq = icmp eq i64 %effective_max2, 0, !dbg !99
  %eq.i64 = zext i1 %eq to i64, !dbg !99
  %cond = trunc i64 %eq.i64 to i1, !dbg !99
  br i1 %cond, label %then, label %else, !dbg !99

then:                                             ; preds = %entry
  store i64 256, ptr %effective_max, align 8, !dbg !101, !tbaa !11
  br label %merge, !dbg !101

else:                                             ; preds = %entry
  br label %merge, !dbg !101

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 256, %then ], [ 0, %else ], !dbg !101
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !102
  %call = call i64 @List.new(), !dbg !102
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !102
  store i64 %call, ptr %field, align 8, !dbg !102
  %effective_max3 = load i64, ptr %effective_max, align 8, !dbg !102, !tbaa !11
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !102
  store i64 %effective_max3, ptr %field4, align 8, !dbg !102
  %name5 = load i64, ptr %name, align 8, !dbg !102, !tbaa !11
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !102
  store i64 %name5, ptr %field6, align 8, !dbg !102
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !102
  store i64 1, ptr %field7, align 8, !dbg !102
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !102
  store i64 0, ptr %field8, align 8, !dbg !102
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !102
  store i64 0, ptr %field9, align 8, !dbg !102
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !102
  ret i64 %struct.i64, !dbg !102
}

declare i64 @List.new()

define i64 @thread_group_add(i64 %0, i64 %1) !dbg !103 {
entry:
  %group = alloca i64, align 8, !dbg !102
  store i64 %0, ptr %group, align 8, !dbg !102
  %handle = alloca i64, align 8, !dbg !102
  store i64 %1, ptr %handle, align 8, !dbg !102
  %group1 = load i64, ptr %group, align 8, !dbg !102, !tbaa !11
  %s.ptr = inttoptr i64 %group1 to ptr, !dbg !102
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !102
  %is_active = load i64, ptr %field, align 8, !dbg !102
  %not.cmp = icmp eq i64 %is_active, 0, !dbg !102
  %not = zext i1 %not.cmp to i64, !dbg !102
  %cond = trunc i64 %not to i1, !dbg !102
  br i1 %cond, label %then, label %else, !dbg !102

then:                                             ; preds = %entry
  ret i64 -1, !dbg !110

else:                                             ; preds = %entry
  br label %merge, !dbg !110

merge:                                            ; preds = %else
  %handle2 = load i64, ptr %handle, align 8, !dbg !110, !tbaa !11
  %s.ptr3 = inttoptr i64 %handle2 to ptr, !dbg !110
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !110
  %config = load i64, ptr %field4, align 8, !dbg !110
  %s.ptr5 = inttoptr i64 %config to ptr, !dbg !110
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 4, !dbg !110
  %is_detached = load i64, ptr %field6, align 8, !dbg !110
  %cond7 = trunc i64 %is_detached to i1, !dbg !110
  br i1 %cond7, label %then8, label %else9, !dbg !110

then8:                                            ; preds = %merge
  ret i64 -1, !dbg !111

else9:                                            ; preds = %merge
  br label %merge10, !dbg !111

merge10:                                          ; preds = %else9
  %current_count = alloca i64, align 8, !dbg !112
  %group11 = load i64, ptr %group, align 8, !dbg !112, !tbaa !11
  %s.ptr12 = inttoptr i64 %group11 to ptr, !dbg !112
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !112
  %threads = load i64, ptr %field13, align 8, !dbg !112
  %call = call i64 @List.len(i64 %threads), !dbg !112
  store i64 %call, ptr %current_count, align 8, !dbg !112, !tbaa !11
    #dbg_declare(ptr %current_count, !105, !DIExpression(), !113)
  %max_count = alloca i64, align 8, !dbg !114
  store i64 0, ptr %max_count, align 8, !dbg !114, !tbaa !11
    #dbg_declare(ptr %max_count, !106, !DIExpression(), !115)
  %mt = alloca i64, align 8, !dbg !116
  store i64 0, ptr %mt, align 8, !dbg !116, !tbaa !11
    #dbg_declare(ptr %mt, !107, !DIExpression(), !117)
  br label %while.cond, !dbg !118

while.cond:                                       ; preds = %merge26, %merge10
  %mt14 = load i64, ptr %mt, align 8, !dbg !118, !tbaa !11
  %group15 = load i64, ptr %group, align 8, !dbg !118, !tbaa !11
  %s.ptr16 = inttoptr i64 %group15 to ptr, !dbg !118
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 1, !dbg !118
  %max_threads = load i64, ptr %field17, align 8, !dbg !118
  %lt = icmp slt i64 %mt14, %max_threads, !dbg !118
  %lt.i64 = zext i1 %lt to i64, !dbg !118
  %cond18 = trunc i64 %lt.i64 to i1, !dbg !118
  br i1 %cond18, label %while.body, label %while.end, !dbg !118

while.body:                                       ; preds = %while.cond
  %max_count19 = load i64, ptr %max_count, align 8, !dbg !119, !tbaa !11
  %add = add i64 %max_count19, 1, !dbg !119
  store i64 %add, ptr %max_count, align 8, !dbg !119, !tbaa !11
  %mt20 = load i64, ptr %mt, align 8, !dbg !120, !tbaa !11
  %add21 = add i64 %mt20, 1, !dbg !120
  store i64 %add21, ptr %mt, align 8, !dbg !120, !tbaa !11
  %max_count22 = load i64, ptr %max_count, align 8, !dbg !120, !tbaa !11
  %ge = icmp sge i64 %max_count22, 4096, !dbg !120
  %ge.i64 = zext i1 %ge to i64, !dbg !120
  %cond23 = trunc i64 %ge.i64 to i1, !dbg !120
  br i1 %cond23, label %then24, label %else25, !dbg !120

while.end:                                        ; preds = %then24, %while.cond
  %current_count27 = load i64, ptr %current_count, align 8, !dbg !121, !tbaa !11
  %max_count28 = load i64, ptr %max_count, align 8, !dbg !121, !tbaa !11
  %ge29 = icmp sge i64 %current_count27, %max_count28, !dbg !121
  %ge.i6430 = zext i1 %ge29 to i64, !dbg !121
  %cond31 = trunc i64 %ge.i6430 to i1, !dbg !121
  br i1 %cond31, label %then32, label %else33, !dbg !121

then24:                                           ; preds = %while.body
  br label %while.end, !dbg !121

else25:                                           ; preds = %while.body
  br label %merge26, !dbg !121

merge26:                                          ; preds = %else25, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else25 ], !dbg !121
  br label %while.cond, !dbg !121

post.break:                                       ; No predecessors!
  br label %merge26, !dbg !121

then32:                                           ; preds = %while.end
  ret i64 -1, !dbg !122

else33:                                           ; preds = %while.end
  br label %merge34, !dbg !122

merge34:                                          ; preds = %else33
  %result_index = alloca i64, align 8, !dbg !123
  store i64 0, ptr %result_index, align 8, !dbg !123, !tbaa !11
    #dbg_declare(ptr %result_index, !108, !DIExpression(), !124)
  %ci = alloca i64, align 8, !dbg !125
  store i64 0, ptr %ci, align 8, !dbg !125, !tbaa !11
    #dbg_declare(ptr %ci, !109, !DIExpression(), !126)
  br label %while.cond35, !dbg !127

while.cond35:                                     ; preds = %while.body36, %merge34
  %ci38 = load i64, ptr %ci, align 8, !dbg !127, !tbaa !11
  %current_count39 = load i64, ptr %current_count, align 8, !dbg !127, !tbaa !11
  %lt40 = icmp slt i64 %ci38, %current_count39, !dbg !127
  %lt.i6441 = zext i1 %lt40 to i64, !dbg !127
  %cond42 = trunc i64 %lt.i6441 to i1, !dbg !127
  br i1 %cond42, label %while.body36, label %while.end37, !dbg !127

while.body36:                                     ; preds = %while.cond35
  %result_index43 = load i64, ptr %result_index, align 8, !dbg !128, !tbaa !11
  %add44 = add i64 %result_index43, 1, !dbg !128
  store i64 %add44, ptr %result_index, align 8, !dbg !128, !tbaa !11
  %ci45 = load i64, ptr %ci, align 8, !dbg !129, !tbaa !11
  %add46 = add i64 %ci45, 1, !dbg !129
  store i64 %add46, ptr %ci, align 8, !dbg !129, !tbaa !11
  br label %while.cond35, !dbg !129

while.end37:                                      ; preds = %while.cond35
  %group47 = load i64, ptr %group, align 8, !dbg !129, !tbaa !11
  %s.ptr48 = inttoptr i64 %group47 to ptr, !dbg !129
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 0, !dbg !129
  %threads50 = load i64, ptr %field49, align 8, !dbg !129
  %handle51 = load i64, ptr %handle, align 8, !dbg !129, !tbaa !11
  %call52 = call i64 @List.push(i64 %threads50, i64 %handle51), !dbg !129
  %result_index53 = load i64, ptr %result_index, align 8, !dbg !130, !tbaa !11
  ret i64 %result_index53, !dbg !130
}

declare i64 @List.len(i64)

declare i64 @List.push(i64, i64)

define i64 @thread_group_is_active(i64 %0) !dbg !131 {
entry:
  %group = alloca i64, align 8, !dbg !130
  store i64 %0, ptr %group, align 8, !dbg !130
  %group1 = load i64, ptr %group, align 8, !dbg !132, !tbaa !11
  %s.ptr = inttoptr i64 %group1 to ptr, !dbg !132
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !132
  %is_active = load i64, ptr %field, align 8, !dbg !132
  ret i64 %is_active, !dbg !132
}

define i64 @thread_group_all_complete(i64 %0) !dbg !133 {
entry:
  %group = alloca i64, align 8, !dbg !132
  store i64 %0, ptr %group, align 8, !dbg !132
  %i = alloca i64, align 8, !dbg !137
  store i64 0, ptr %i, align 8, !dbg !137, !tbaa !11
    #dbg_declare(ptr %i, !135, !DIExpression(), !138)
  %group1 = load i64, ptr %group, align 8, !dbg !139, !tbaa !11
  %s.ptr = inttoptr i64 %group1 to ptr, !dbg !139
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !139
  %threads = load i64, ptr %field, align 8, !dbg !139
  %call = call i64 @List.len(i64 %threads), !dbg !139
  %len = alloca i64, align 8, !dbg !139
  store i64 %call, ptr %len, align 8, !dbg !139
    #dbg_declare(ptr %len, !136, !DIExpression(), !140)
  br label %while.cond, !dbg !141

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !141, !tbaa !11
  %lt = icmp slt i64 %i2, %call, !dbg !141
  %lt.i64 = zext i1 %lt to i64, !dbg !141
  %cond = trunc i64 %lt.i64 to i1, !dbg !141
  br i1 %cond, label %while.body, label %while.end, !dbg !141

while.body:                                       ; preds = %while.cond
  %group3 = load i64, ptr %group, align 8, !dbg !141, !tbaa !11
  %s.ptr4 = inttoptr i64 %group3 to ptr, !dbg !141
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !141
  %threads6 = load i64, ptr %field5, align 8, !dbg !141
  %i7 = load i64, ptr %i, align 8, !dbg !141, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %threads6, i64 %i7), !dbg !141
  %call8 = call i64 @thread_is_alive(i64 %tget), !dbg !141
  %cond9 = trunc i64 %call8 to i1, !dbg !141
  br i1 %cond9, label %then, label %else, !dbg !141

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !142

then:                                             ; preds = %while.body
  ret i64 0, !dbg !143

else:                                             ; preds = %while.body
  br label %merge, !dbg !143

merge:                                            ; preds = %else
  %i10 = load i64, ptr %i, align 8, !dbg !144, !tbaa !11
  %add = add i64 %i10, 1, !dbg !144
  store i64 %add, ptr %i, align 8, !dbg !144, !tbaa !11
  br label %while.cond, !dbg !144
}

declare i64 @__typed_list_get_8(i64, i64)

define i64 @thread_group_count(i64 %0) !dbg !145 {
entry:
  %group = alloca i64, align 8, !dbg !142
  store i64 %0, ptr %group, align 8, !dbg !142
  %count = alloca i64, align 8, !dbg !150
  store i64 0, ptr %count, align 8, !dbg !150, !tbaa !11
    #dbg_declare(ptr %count, !147, !DIExpression(), !151)
  %i = alloca i64, align 8, !dbg !152
  store i64 0, ptr %i, align 8, !dbg !152, !tbaa !11
    #dbg_declare(ptr %i, !148, !DIExpression(), !153)
  %group1 = load i64, ptr %group, align 8, !dbg !154, !tbaa !11
  %s.ptr = inttoptr i64 %group1 to ptr, !dbg !154
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !154
  %threads = load i64, ptr %field, align 8, !dbg !154
  %call = call i64 @List.len(i64 %threads), !dbg !154
  %len = alloca i64, align 8, !dbg !154
  store i64 %call, ptr %len, align 8, !dbg !154
    #dbg_declare(ptr %len, !149, !DIExpression(), !155)
  br label %while.cond, !dbg !156

while.cond:                                       ; preds = %while.body, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !156, !tbaa !11
  %lt = icmp slt i64 %i2, %call, !dbg !156
  %lt.i64 = zext i1 %lt to i64, !dbg !156
  %cond = trunc i64 %lt.i64 to i1, !dbg !156
  br i1 %cond, label %while.body, label %while.end, !dbg !156

while.body:                                       ; preds = %while.cond
  %count3 = load i64, ptr %count, align 8, !dbg !157, !tbaa !11
  %add = add i64 %count3, 1, !dbg !157
  store i64 %add, ptr %count, align 8, !dbg !157, !tbaa !11
  %i4 = load i64, ptr %i, align 8, !dbg !158, !tbaa !11
  %add5 = add i64 %i4, 1, !dbg !158
  store i64 %add5, ptr %i, align 8, !dbg !158, !tbaa !11
  br label %while.cond, !dbg !158

while.end:                                        ; preds = %while.cond
  %count6 = load i64, ptr %count, align 8, !dbg !159, !tbaa !11
  ret i64 %count6, !dbg !159
}

define i64 @thread_group_completed_count(i64 %0) !dbg !160 {
entry:
  %group = alloca i64, align 8, !dbg !159
  store i64 %0, ptr %group, align 8, !dbg !159
  %group1 = load i64, ptr %group, align 8, !dbg !161, !tbaa !11
  %s.ptr = inttoptr i64 %group1 to ptr, !dbg !161
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !161
  %completed_count = load i64, ptr %field, align 8, !dbg !161
  ret i64 %completed_count, !dbg !161
}

define i64 @thread_group_failed_count(i64 %0) !dbg !162 {
entry:
  %group = alloca i64, align 8, !dbg !161
  store i64 %0, ptr %group, align 8, !dbg !161
  %group1 = load i64, ptr %group, align 8, !dbg !163, !tbaa !11
  %s.ptr = inttoptr i64 %group1 to ptr, !dbg !163
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !163
  %failed_count = load i64, ptr %field, align 8, !dbg !163
  ret i64 %failed_count, !dbg !163
}

define i64 @thread_group_close(i64 %0) !dbg !164 {
entry:
  %group = alloca i64, align 8, !dbg !163
  store i64 %0, ptr %group, align 8, !dbg !163
  %group1 = load i64, ptr %group, align 8, !dbg !165, !tbaa !11
  %s.ptr = inttoptr i64 %group1 to ptr, !dbg !165
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !165
  store i64 0, ptr %field, align 8, !dbg !165
  ret i64 0, !dbg !165
}

define i64 @thread_group_join_all(i64 %0) !dbg !166 {
entry:
  %group = alloca i64, align 8, !dbg !165
  store i64 %0, ptr %group, align 8, !dbg !165
  %completed = alloca i64, align 8, !dbg !173
  store i64 0, ptr %completed, align 8, !dbg !173, !tbaa !11
    #dbg_declare(ptr %completed, !168, !DIExpression(), !174)
  %failed = alloca i64, align 8, !dbg !175
  store i64 0, ptr %failed, align 8, !dbg !175, !tbaa !11
    #dbg_declare(ptr %failed, !169, !DIExpression(), !176)
  %i = alloca i64, align 8, !dbg !177
  store i64 0, ptr %i, align 8, !dbg !177, !tbaa !11
    #dbg_declare(ptr %i, !170, !DIExpression(), !178)
  %group1 = load i64, ptr %group, align 8, !dbg !179, !tbaa !11
  %s.ptr = inttoptr i64 %group1 to ptr, !dbg !179
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !179
  %threads = load i64, ptr %field, align 8, !dbg !179
  %call = call i64 @List.len(i64 %threads), !dbg !179
  %len = alloca i64, align 8, !dbg !179
  store i64 %call, ptr %len, align 8, !dbg !179
    #dbg_declare(ptr %len, !171, !DIExpression(), !180)
  br label %while.cond, !dbg !181

while.cond:                                       ; preds = %match.end, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !181, !tbaa !11
  %lt = icmp slt i64 %i2, %call, !dbg !181
  %lt.i64 = zext i1 %lt to i64, !dbg !181
  %cond = trunc i64 %lt.i64 to i1, !dbg !181
  br i1 %cond, label %while.body, label %while.end, !dbg !181

while.body:                                       ; preds = %while.cond
  %group3 = load i64, ptr %group, align 8, !dbg !182, !tbaa !11
  %s.ptr4 = inttoptr i64 %group3 to ptr, !dbg !182
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !182
  %threads6 = load i64, ptr %field5, align 8, !dbg !182
  %i7 = load i64, ptr %i, align 8, !dbg !182, !tbaa !11
  %tget = call i64 @__typed_list_get_8(i64 %threads6, i64 %i7), !dbg !182
  %handle_ref = alloca i64, align 8, !dbg !182
  store i64 %tget, ptr %handle_ref, align 8, !dbg !182
    #dbg_declare(ptr %handle_ref, !172, !DIExpression(), !183)
  %fget = call i64 @ThreadHandle.__field_get_state(i64 %tget), !dbg !182
  %match.res = alloca i64, align 8, !dbg !182
  store i64 0, ptr %match.res, align 8, !dbg !182
  %tag = and i64 %fget, 255, !dbg !182
  %match.cmp = icmp eq i64 %tag, 3, !dbg !182
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !182

while.end:                                        ; preds = %while.cond
  %completed34 = load i64, ptr %completed, align 8, !dbg !184, !tbaa !11
  %group35 = load i64, ptr %group, align 8, !dbg !184, !tbaa !11
  %s.ptr36 = inttoptr i64 %group35 to ptr, !dbg !184
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 4, !dbg !184
  store i64 %completed34, ptr %field37, align 8, !dbg !184
  %failed38 = load i64, ptr %failed, align 8, !dbg !185, !tbaa !11
  %group39 = load i64, ptr %group, align 8, !dbg !185, !tbaa !11
  %s.ptr40 = inttoptr i64 %group39 to ptr, !dbg !185
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 5, !dbg !185
  store i64 %failed38, ptr %field41, align 8, !dbg !185
  %group42 = load i64, ptr %group, align 8, !dbg !186, !tbaa !11
  %s.ptr43 = inttoptr i64 %group42 to ptr, !dbg !186
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 3, !dbg !186
  store i64 0, ptr %field44, align 8, !dbg !186
  %failed45 = load i64, ptr %failed, align 8, !dbg !187, !tbaa !11
  ret i64 %failed45, !dbg !187

match.end:                                        ; preds = %match.arm29, %match.arm24, %match.arm19, %match.arm14, %match.arm9, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !188
  %i32 = load i64, ptr %i, align 8, !dbg !189, !tbaa !11
  %add33 = add i64 %i32, 1, !dbg !189
  store i64 %add33, ptr %i, align 8, !dbg !189, !tbaa !11
  br label %while.cond, !dbg !189

match.arm:                                        ; preds = %while.body
  %completed8 = load i64, ptr %completed, align 8, !dbg !190, !tbaa !11
  %add = add i64 %completed8, 1, !dbg !190
  store i64 %add, ptr %completed, align 8, !dbg !190, !tbaa !11
  store i64 %add, ptr %match.res, align 8, !dbg !190
  br label %match.end, !dbg !190

match.next:                                       ; preds = %while.body
  %match.cmp10 = icmp eq i64 %tag, 4, !dbg !190
  br i1 %match.cmp10, label %match.arm9, label %match.next11, !dbg !190

match.arm9:                                       ; preds = %match.next
  %failed12 = load i64, ptr %failed, align 8, !dbg !191, !tbaa !11
  %add13 = add i64 %failed12, 1, !dbg !191
  store i64 %add13, ptr %failed, align 8, !dbg !191, !tbaa !11
  store i64 %add13, ptr %match.res, align 8, !dbg !191
  br label %match.end, !dbg !191

match.next11:                                     ; preds = %match.next
  %match.cmp15 = icmp eq i64 %tag, 0, !dbg !191
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !191

match.arm14:                                      ; preds = %match.next11
  %failed17 = load i64, ptr %failed, align 8, !dbg !192, !tbaa !11
  %add18 = add i64 %failed17, 1, !dbg !192
  store i64 %add18, ptr %failed, align 8, !dbg !192, !tbaa !11
  store i64 %add18, ptr %match.res, align 8, !dbg !192
  br label %match.end, !dbg !192

match.next16:                                     ; preds = %match.next11
  %match.cmp20 = icmp eq i64 %tag, 1, !dbg !192
  br i1 %match.cmp20, label %match.arm19, label %match.next21, !dbg !192

match.arm19:                                      ; preds = %match.next16
  %completed22 = load i64, ptr %completed, align 8, !dbg !193, !tbaa !11
  %add23 = add i64 %completed22, 1, !dbg !193
  store i64 %add23, ptr %completed, align 8, !dbg !193, !tbaa !11
  store i64 %add23, ptr %match.res, align 8, !dbg !193
  br label %match.end, !dbg !193

match.next21:                                     ; preds = %match.next16
  %match.cmp25 = icmp eq i64 %tag, 2, !dbg !193
  br i1 %match.cmp25, label %match.arm24, label %match.next26, !dbg !193

match.arm24:                                      ; preds = %match.next21
  %completed27 = load i64, ptr %completed, align 8, !dbg !194, !tbaa !11
  %add28 = add i64 %completed27, 1, !dbg !194
  store i64 %add28, ptr %completed, align 8, !dbg !194, !tbaa !11
  store i64 %add28, ptr %match.res, align 8, !dbg !194
  br label %match.end, !dbg !194

match.next26:                                     ; preds = %match.next21
  br label %match.arm29, !dbg !194

match.arm29:                                      ; preds = %match.next26
  %failed30 = load i64, ptr %failed, align 8, !dbg !188, !tbaa !11
  %add31 = add i64 %failed30, 1, !dbg !188
  store i64 %add31, ptr %failed, align 8, !dbg !188, !tbaa !11
  store i64 %add31, ptr %match.res, align 8, !dbg !188
  br label %match.end, !dbg !188
}

define i64 @thread_group_has_failures(i64 %0) !dbg !195 {
entry:
  %group = alloca i64, align 8, !dbg !187
  store i64 %0, ptr %group, align 8, !dbg !187
  %group1 = load i64, ptr %group, align 8, !dbg !196, !tbaa !11
  %s.ptr = inttoptr i64 %group1 to ptr, !dbg !196
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !196
  %failed_count = load i64, ptr %field, align 8, !dbg !196
  %gt = icmp sgt i64 %failed_count, 0, !dbg !196
  %gt.i64 = zext i1 %gt to i64, !dbg !196
  ret i64 %gt.i64, !dbg !196
}

define i64 @validate_stack_size(i64 %0) !dbg !197 {
entry:
  %size = alloca i64, align 8, !dbg !196
  store i64 %0, ptr %size, align 8, !dbg !196
  %size1 = load i64, ptr %size, align 8, !dbg !196, !tbaa !11
  %lt = icmp slt i64 %size1, 16384, !dbg !196
  %lt.i64 = zext i1 %lt to i64, !dbg !196
  %cond = trunc i64 %lt.i64 to i1, !dbg !196
  br i1 %cond, label %then, label %else, !dbg !196

then:                                             ; preds = %entry
  ret i64 0, !dbg !198

else:                                             ; preds = %entry
  br label %merge, !dbg !198

merge:                                            ; preds = %else
  %size2 = load i64, ptr %size, align 8, !dbg !198, !tbaa !11
  %gt = icmp sgt i64 %size2, 1073741824, !dbg !198
  %gt.i64 = zext i1 %gt to i64, !dbg !198
  %cond3 = trunc i64 %gt.i64 to i1, !dbg !198
  br i1 %cond3, label %then4, label %else5, !dbg !198

then4:                                            ; preds = %merge
  ret i64 0, !dbg !199

else5:                                            ; preds = %merge
  br label %merge6, !dbg !199

merge6:                                           ; preds = %else5
  ret i64 1, !dbg !200
}

define i64 @validate_thread_config(i64 %0) !dbg !201 {
entry:
  %config = alloca i64, align 8, !dbg !200
  store i64 %0, ptr %config, align 8, !dbg !200
  %config1 = load i64, ptr %config, align 8, !dbg !200, !tbaa !11
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !200
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !200
  %stack_size = load i64, ptr %field, align 8, !dbg !200
  %ne = icmp ne i64 %stack_size, 0, !dbg !200
  %ne.i64 = zext i1 %ne to i64, !dbg !200
  %cond = trunc i64 %ne.i64 to i1, !dbg !200
  br i1 %cond, label %then, label %else, !dbg !200

then:                                             ; preds = %entry
  %config2 = load i64, ptr %config, align 8, !dbg !200, !tbaa !11
  %s.ptr3 = inttoptr i64 %config2 to ptr, !dbg !200
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !200
  %stack_size5 = load i64, ptr %field4, align 8, !dbg !200
  %call = call i64 @validate_stack_size(i64 %stack_size5), !dbg !200
  %not.cmp = icmp eq i64 %call, 0, !dbg !200
  %not = zext i1 %not.cmp to i64, !dbg !200
  %cond6 = trunc i64 %not to i1, !dbg !200
  br i1 %cond6, label %then7, label %else8, !dbg !200

else:                                             ; preds = %entry
  br label %merge, !dbg !202

merge:                                            ; preds = %else, %merge9
  %ifval = phi i64 [ 0, %merge9 ], [ 0, %else ], !dbg !202
  %config10 = load i64, ptr %config, align 8, !dbg !202, !tbaa !11
  %s.ptr11 = inttoptr i64 %config10 to ptr, !dbg !202
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 3, !dbg !202
  %affinity = load i64, ptr %field12, align 8, !dbg !202
  %s.ptr13 = inttoptr i64 %affinity to ptr, !dbg !202
  %field14 = getelementptr inbounds nuw { i64 }, ptr %s.ptr13, i32 0, i32 0, !dbg !202
  %mask = load i64, ptr %field14, align 8, !dbg !202
  %eq = icmp eq i64 %mask, 0, !dbg !202
  %eq.i64 = zext i1 %eq to i64, !dbg !202
  %cond15 = trunc i64 %eq.i64 to i1, !dbg !202
  br i1 %cond15, label %then16, label %else17, !dbg !202

then7:                                            ; preds = %then
  ret i64 0, !dbg !202

else8:                                            ; preds = %then
  br label %merge9, !dbg !202

merge9:                                           ; preds = %else8
  br label %merge, !dbg !202

then16:                                           ; preds = %merge
  ret i64 0, !dbg !203

else17:                                           ; preds = %merge
  br label %merge18, !dbg !203

merge18:                                          ; preds = %else17
  ret i64 1, !dbg !204
}

define i64 @is_valid_state_transition(i64 %0, i64 %1) !dbg !205 {
entry:
  %from = alloca i64, align 8, !dbg !204
  store i64 %0, ptr %from, align 8, !dbg !204
  %to = alloca i64, align 8, !dbg !204
  store i64 %1, ptr %to, align 8, !dbg !204
  %from1 = load i64, ptr %from, align 8, !dbg !204, !tbaa !11
  %match.res = alloca i64, align 8, !dbg !204
  store i64 0, ptr %match.res, align 8, !dbg !204
  %tag = and i64 %from1, 255, !dbg !204
  %match.cmp = icmp eq i64 %tag, 0, !dbg !204
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !204

match.end:                                        ; preds = %match.next57, %match.end40, %match.end19, %match.end5
  %match.val60 = load i64, ptr %match.res, align 8, !dbg !206
  ret i64 %match.val60, !dbg !206

match.arm:                                        ; preds = %entry
  %to2 = load i64, ptr %to, align 8, !dbg !204, !tbaa !11
  %match.res3 = alloca i64, align 8, !dbg !204
  store i64 0, ptr %match.res3, align 8, !dbg !204
  %tag4 = and i64 %to2, 255, !dbg !204
  %match.cmp7 = icmp eq i64 %tag4, 1, !dbg !204
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !204

match.next:                                       ; preds = %entry
  %match.cmp14 = icmp eq i64 %tag, 1, !dbg !207
  br i1 %match.cmp14, label %match.arm13, label %match.next15, !dbg !207

match.end5:                                       ; No predecessors!
  %match.val = load i64, ptr %match.res3, align 8, !dbg !207
  store i64 %match.val, ptr %match.res, align 8, !dbg !207
  br label %match.end, !dbg !207

match.arm6:                                       ; preds = %match.arm
  ret i64 1, !dbg !208

match.next8:                                      ; preds = %match.arm
  %match.cmp10 = icmp eq i64 %tag4, 4, !dbg !208
  br i1 %match.cmp10, label %match.arm9, label %match.next11, !dbg !208

match.arm9:                                       ; preds = %match.next8
  ret i64 1, !dbg !209

match.next11:                                     ; preds = %match.next8
  br label %match.arm12, !dbg !209

match.arm12:                                      ; preds = %match.next11
  ret i64 0, !dbg !207

match.arm13:                                      ; preds = %match.next
  %to16 = load i64, ptr %to, align 8, !dbg !207, !tbaa !11
  %match.res17 = alloca i64, align 8, !dbg !207
  store i64 0, ptr %match.res17, align 8, !dbg !207
  %tag18 = and i64 %to16, 255, !dbg !207
  %match.cmp21 = icmp eq i64 %tag18, 2, !dbg !207
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !207

match.next15:                                     ; preds = %match.next
  %match.cmp35 = icmp eq i64 %tag, 2, !dbg !210
  br i1 %match.cmp35, label %match.arm34, label %match.next36, !dbg !210

match.end19:                                      ; No predecessors!
  %match.val33 = load i64, ptr %match.res17, align 8, !dbg !210
  store i64 %match.val33, ptr %match.res, align 8, !dbg !210
  br label %match.end, !dbg !210

match.arm20:                                      ; preds = %match.arm13
  ret i64 1, !dbg !211

match.next22:                                     ; preds = %match.arm13
  %match.cmp24 = icmp eq i64 %tag18, 3, !dbg !211
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !211

match.arm23:                                      ; preds = %match.next22
  ret i64 1, !dbg !212

match.next25:                                     ; preds = %match.next22
  %match.cmp27 = icmp eq i64 %tag18, 4, !dbg !212
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !212

match.arm26:                                      ; preds = %match.next25
  ret i64 1, !dbg !213

match.next28:                                     ; preds = %match.next25
  %match.cmp30 = icmp eq i64 %tag18, 5, !dbg !213
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !213

match.arm29:                                      ; preds = %match.next28
  ret i64 1, !dbg !214

match.next31:                                     ; preds = %match.next28
  br label %match.arm32, !dbg !214

match.arm32:                                      ; preds = %match.next31
  ret i64 0, !dbg !210

match.arm34:                                      ; preds = %match.next15
  %to37 = load i64, ptr %to, align 8, !dbg !210, !tbaa !11
  %match.res38 = alloca i64, align 8, !dbg !210
  store i64 0, ptr %match.res38, align 8, !dbg !210
  %tag39 = and i64 %to37, 255, !dbg !210
  %match.cmp42 = icmp eq i64 %tag39, 1, !dbg !210
  br i1 %match.cmp42, label %match.arm41, label %match.next43, !dbg !210

match.next36:                                     ; preds = %match.next15
  %match.cmp53 = icmp eq i64 %tag, 3, !dbg !215
  br i1 %match.cmp53, label %match.arm52, label %match.next54, !dbg !215

match.end40:                                      ; No predecessors!
  %match.val51 = load i64, ptr %match.res38, align 8, !dbg !215
  store i64 %match.val51, ptr %match.res, align 8, !dbg !215
  br label %match.end, !dbg !215

match.arm41:                                      ; preds = %match.arm34
  ret i64 1, !dbg !216

match.next43:                                     ; preds = %match.arm34
  %match.cmp45 = icmp eq i64 %tag39, 4, !dbg !216
  br i1 %match.cmp45, label %match.arm44, label %match.next46, !dbg !216

match.arm44:                                      ; preds = %match.next43
  ret i64 1, !dbg !217

match.next46:                                     ; preds = %match.next43
  %match.cmp48 = icmp eq i64 %tag39, 3, !dbg !217
  br i1 %match.cmp48, label %match.arm47, label %match.next49, !dbg !217

match.arm47:                                      ; preds = %match.next46
  ret i64 1, !dbg !218

match.next49:                                     ; preds = %match.next46
  br label %match.arm50, !dbg !218

match.arm50:                                      ; preds = %match.next49
  ret i64 0, !dbg !215

match.arm52:                                      ; preds = %match.next36
  ret i64 0, !dbg !219

match.next54:                                     ; preds = %match.next36
  %match.cmp56 = icmp eq i64 %tag, 4, !dbg !219
  br i1 %match.cmp56, label %match.arm55, label %match.next57, !dbg !219

match.arm55:                                      ; preds = %match.next54
  ret i64 0, !dbg !220

match.next57:                                     ; preds = %match.next54
  %match.cmp59 = icmp eq i64 %tag, 5, !dbg !220
  br i1 %match.cmp59, label %match.arm58, label %match.end, !dbg !220

match.arm58:                                      ; preds = %match.next57
  ret i64 0, !dbg !206
}

define i64 @thread_state_name(i64 %0) !dbg !221 {
entry:
  %state = alloca i64, align 8, !dbg !206
  store i64 %0, ptr %state, align 8, !dbg !206
  %state1 = load i64, ptr %state, align 8, !dbg !206, !tbaa !11
  %match.res = alloca i64, align 8, !dbg !206
  store i64 0, ptr %match.res, align 8, !dbg !206
  %tag = and i64 %state1, 255, !dbg !206
  %match.cmp = icmp eq i64 %tag, 0, !dbg !206
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !206

match.end:                                        ; preds = %match.next13
  %match.val = load i64, ptr %match.res, align 8, !dbg !222
  ret i64 %match.val, !dbg !222

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !223

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !223
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !223

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !224

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !224
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !224

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !225

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !225
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !225

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !226

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !226
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !226

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !227

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !227
  br i1 %match.cmp15, label %match.arm14, label %match.end, !dbg !227

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !222
}

define i64 @thread_priority_name(i64 %0) !dbg !228 {
entry:
  %priority = alloca i64, align 8, !dbg !222
  store i64 %0, ptr %priority, align 8, !dbg !222
  %priority1 = load i64, ptr %priority, align 8, !dbg !222, !tbaa !11
  %match.res = alloca i64, align 8, !dbg !222
  store i64 0, ptr %match.res, align 8, !dbg !222
  %tag = and i64 %priority1, 255, !dbg !222
  %match.cmp = icmp eq i64 %tag, 0, !dbg !222
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !222

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !229
  ret i64 %match.val, !dbg !229

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !230

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !230
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !230

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !231

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !231
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !231

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !232

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !232
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !232

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !229
}

define i64 @thread_config_summary(i64 %0) !dbg !233 {
entry:
  %config = alloca i64, align 8, !dbg !229
  store i64 %0, ptr %config, align 8, !dbg !229
  %config1 = load i64, ptr %config, align 8, !dbg !237, !tbaa !11
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !237
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !237
  %priority = load i64, ptr %field, align 8, !dbg !237
  %call = call i64 @thread_priority_name(i64 %priority), !dbg !237
  %pname = alloca i64, align 8, !dbg !237
  store i64 %call, ptr %pname, align 8, !dbg !237
    #dbg_declare(ptr %pname, !235, !DIExpression(), !238)
  %config2 = load i64, ptr %config, align 8, !dbg !239, !tbaa !11
  %s.ptr3 = inttoptr i64 %config2 to ptr, !dbg !239
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !239
  %affinity = load i64, ptr %field4, align 8, !dbg !239
  %call5 = call i64 @cpu_affinity_count(i64 %affinity), !dbg !239
  %acount = alloca i64, align 8, !dbg !239
  store i64 %call5, ptr %acount, align 8, !dbg !239
    #dbg_declare(ptr %acount, !236, !DIExpression(), !240)
  %config6 = load i64, ptr %config, align 8, !dbg !241, !tbaa !11
  %s.ptr7 = inttoptr i64 %config6 to ptr, !dbg !241
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !241
  %name = load i64, ptr %field8, align 8, !dbg !241
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), i64 %name), !dbg !241
  %concat9 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !241
  %config10 = load i64, ptr %config, align 8, !dbg !241, !tbaa !11
  %s.ptr11 = inttoptr i64 %config10 to ptr, !dbg !241
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !241
  %stack_size = load i64, ptr %field12, align 8, !dbg !241
  %istr = call i64 @__vela_i64_to_string(i64 %stack_size), !dbg !241
  %concat13 = call i64 @__vela_string_concat(i64 %concat9, i64 %istr), !dbg !241
  %concat14 = call i64 @__vela_string_concat(i64 %concat13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !241
  %concat15 = call i64 @__vela_string_concat(i64 %concat14, i64 %call), !dbg !241
  %concat16 = call i64 @__vela_string_concat(i64 %concat15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !241
  %istr17 = call i64 @__vela_i64_to_string(i64 %call5), !dbg !241
  %concat18 = call i64 @__vela_string_concat(i64 %concat16, i64 %istr17), !dbg !241
  %concat19 = call i64 @__vela_string_concat(i64 %concat18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !241
  ret i64 %concat19, !dbg !241
}

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_i64_to_string(i64)

define i64 @thread_handle_summary(i64 %0) !dbg !242 {
entry:
  %handle = alloca i64, align 8, !dbg !241
  store i64 %0, ptr %handle, align 8, !dbg !241
  %handle1 = load i64, ptr %handle, align 8, !dbg !245, !tbaa !11
  %s.ptr = inttoptr i64 %handle1 to ptr, !dbg !245
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !245
  %state = load i64, ptr %field, align 8, !dbg !245
  %call = call i64 @thread_state_name(i64 %state), !dbg !245
  %sname = alloca i64, align 8, !dbg !245
  store i64 %call, ptr %sname, align 8, !dbg !245
    #dbg_declare(ptr %sname, !244, !DIExpression(), !246)
  %handle2 = load i64, ptr %handle, align 8, !dbg !247, !tbaa !11
  %s.ptr3 = inttoptr i64 %handle2 to ptr, !dbg !247
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !247
  %id = load i64, ptr %field4, align 8, !dbg !247
  %istr = call i64 @__vela_i64_to_string(i64 %id), !dbg !247
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 %istr), !dbg !247
  %concat5 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !247
  %concat6 = call i64 @__vela_string_concat(i64 %concat5, i64 %call), !dbg !247
  %concat7 = call i64 @__vela_string_concat(i64 %concat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !247
  %handle8 = load i64, ptr %handle, align 8, !dbg !247, !tbaa !11
  %s.ptr9 = inttoptr i64 %handle8 to ptr, !dbg !247
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 5, !dbg !247
  %error_code = load i64, ptr %field10, align 8, !dbg !247
  %istr11 = call i64 @__vela_i64_to_string(i64 %error_code), !dbg !247
  %concat12 = call i64 @__vela_string_concat(i64 %concat7, i64 %istr11), !dbg !247
  %concat13 = call i64 @__vela_string_concat(i64 %concat12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !247
  ret i64 %concat13, !dbg !247
}

define i64 @thread_group_summary(i64 %0) !dbg !248 {
entry:
  %group = alloca i64, align 8, !dbg !247
  store i64 %0, ptr %group, align 8, !dbg !247
  %group1 = load i64, ptr %group, align 8, !dbg !251, !tbaa !11
  %call = call i64 @thread_group_count(i64 %group1), !dbg !251
  %total = alloca i64, align 8, !dbg !251
  store i64 %call, ptr %total, align 8, !dbg !251
    #dbg_declare(ptr %total, !250, !DIExpression(), !252)
  %group2 = load i64, ptr %group, align 8, !dbg !253, !tbaa !11
  %s.ptr = inttoptr i64 %group2 to ptr, !dbg !253
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !253
  %name = load i64, ptr %field, align 8, !dbg !253
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), i64 %name), !dbg !253
  %concat3 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !253
  %istr = call i64 @__vela_i64_to_string(i64 %call), !dbg !253
  %concat4 = call i64 @__vela_string_concat(i64 %concat3, i64 %istr), !dbg !253
  %concat5 = call i64 @__vela_string_concat(i64 %concat4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !253
  %group6 = load i64, ptr %group, align 8, !dbg !253, !tbaa !11
  %s.ptr7 = inttoptr i64 %group6 to ptr, !dbg !253
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 4, !dbg !253
  %completed_count = load i64, ptr %field8, align 8, !dbg !253
  %istr9 = call i64 @__vela_i64_to_string(i64 %completed_count), !dbg !253
  %concat10 = call i64 @__vela_string_concat(i64 %concat5, i64 %istr9), !dbg !253
  %concat11 = call i64 @__vela_string_concat(i64 %concat10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !253
  %group12 = load i64, ptr %group, align 8, !dbg !253, !tbaa !11
  %s.ptr13 = inttoptr i64 %group12 to ptr, !dbg !253
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 5, !dbg !253
  %failed_count = load i64, ptr %field14, align 8, !dbg !253
  %istr15 = call i64 @__vela_i64_to_string(i64 %failed_count), !dbg !253
  %concat16 = call i64 @__vela_string_concat(i64 %concat11, i64 %istr15), !dbg !253
  %concat17 = call i64 @__vela_string_concat(i64 %concat16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !253
  ret i64 %concat17, !dbg !253
}

define i64 @ThreadBuilder.__field_get_config(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !253
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !253
  %config = load i64, ptr %f.ptr, align 8, !dbg !253
  ret i64 %config, !dbg !253
}

define i64 @ThreadBuilder.__field_set_config(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !253
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !253
  store i64 %1, ptr %f.ptr, align 8, !dbg !253
  ret i64 0, !dbg !253
}

define i64 @new_thread_builder() !dbg !254 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !255
  %call = call i64 @default_thread_config(), !dbg !255
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !255
  store i64 %call, ptr %field, align 8, !dbg !255
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !255
  ret i64 %struct.i64, !dbg !255
}

define i64 @builder_name(i64 %0, i64 %1) !dbg !256 {
entry:
  %b = alloca i64, align 8, !dbg !255
  store i64 %0, ptr %b, align 8, !dbg !255
  %name = alloca i64, align 8, !dbg !255
  store i64 %1, ptr %name, align 8, !dbg !255
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !257
  %b1 = load i64, ptr %b, align 8, !dbg !257, !tbaa !11
  %s.ptr = inttoptr i64 %b1 to ptr, !dbg !257
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !257
  %config = load i64, ptr %field, align 8, !dbg !257
  %name2 = load i64, ptr %name, align 8, !dbg !257, !tbaa !11
  %call = call i64 @thread_config_with_name(i64 %config, i64 %name2), !dbg !257
  %field3 = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !257
  store i64 %call, ptr %field3, align 8, !dbg !257
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !257
  ret i64 %struct.i64, !dbg !257
}

define i64 @builder_stack_size(i64 %0, i64 %1) !dbg !258 {
entry:
  %b = alloca i64, align 8, !dbg !257
  store i64 %0, ptr %b, align 8, !dbg !257
  %size = alloca i64, align 8, !dbg !257
  store i64 %1, ptr %size, align 8, !dbg !257
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !259
  %b1 = load i64, ptr %b, align 8, !dbg !259, !tbaa !11
  %s.ptr = inttoptr i64 %b1 to ptr, !dbg !259
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !259
  %config = load i64, ptr %field, align 8, !dbg !259
  %size2 = load i64, ptr %size, align 8, !dbg !259, !tbaa !11
  %call = call i64 @thread_config_with_stack(i64 %config, i64 %size2), !dbg !259
  %field3 = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !259
  store i64 %call, ptr %field3, align 8, !dbg !259
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !259
  ret i64 %struct.i64, !dbg !259
}

define i64 @builder_priority(i64 %0, i64 %1) !dbg !260 {
entry:
  %b = alloca i64, align 8, !dbg !259
  store i64 %0, ptr %b, align 8, !dbg !259
  %priority = alloca i64, align 8, !dbg !259
  store i64 %1, ptr %priority, align 8, !dbg !259
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !261
  %b1 = load i64, ptr %b, align 8, !dbg !261, !tbaa !11
  %s.ptr = inttoptr i64 %b1 to ptr, !dbg !261
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !261
  %config = load i64, ptr %field, align 8, !dbg !261
  %priority2 = load i64, ptr %priority, align 8, !dbg !261, !tbaa !11
  %call = call i64 @thread_config_with_priority(i64 %config, i64 %priority2), !dbg !261
  %field3 = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !261
  store i64 %call, ptr %field3, align 8, !dbg !261
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !261
  ret i64 %struct.i64, !dbg !261
}

define i64 @builder_affinity(i64 %0, i64 %1) !dbg !262 {
entry:
  %b = alloca i64, align 8, !dbg !261
  store i64 %0, ptr %b, align 8, !dbg !261
  %affinity = alloca i64, align 8, !dbg !261
  store i64 %1, ptr %affinity, align 8, !dbg !261
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !263
  %b1 = load i64, ptr %b, align 8, !dbg !263, !tbaa !11
  %s.ptr = inttoptr i64 %b1 to ptr, !dbg !263
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !263
  %config = load i64, ptr %field, align 8, !dbg !263
  %affinity2 = load i64, ptr %affinity, align 8, !dbg !263, !tbaa !11
  %call = call i64 @thread_config_with_affinity(i64 %config, i64 %affinity2), !dbg !263
  %field3 = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !263
  store i64 %call, ptr %field3, align 8, !dbg !263
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !263
  ret i64 %struct.i64, !dbg !263
}

define i64 @builder_build(i64 %0) !dbg !264 {
entry:
  %b = alloca i64, align 8, !dbg !263
  store i64 %0, ptr %b, align 8, !dbg !263
  %b1 = load i64, ptr %b, align 8, !dbg !265, !tbaa !11
  %s.ptr = inttoptr i64 %b1 to ptr, !dbg !265
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !265
  %config = load i64, ptr %field, align 8, !dbg !265
  ret i64 %config, !dbg !265
}

define i64 @thread_join(i64 %0) !dbg !266 {
entry:
  %handle = alloca i64, align 8, !dbg !265
  store i64 %0, ptr %handle, align 8, !dbg !265
  %handle1 = load i64, ptr %handle, align 8, !dbg !265, !tbaa !11
  %s.ptr = inttoptr i64 %handle1 to ptr, !dbg !265
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !265
  %state = load i64, ptr %field, align 8, !dbg !265
  %match.res = alloca i64, align 8, !dbg !265
  store i64 0, ptr %match.res, align 8, !dbg !265
  %tag = and i64 %state, 255, !dbg !265
  %match.cmp = icmp eq i64 %tag, 3, !dbg !265
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !265

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !267
  ret i64 %match.val, !dbg !267

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !268

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 4, !dbg !268
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !268

match.arm2:                                       ; preds = %match.next
  %handle5 = load i64, ptr %handle, align 8, !dbg !269, !tbaa !11
  %s.ptr6 = inttoptr i64 %handle5 to ptr, !dbg !269
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 5, !dbg !269
  %error_code = load i64, ptr %field7, align 8, !dbg !269
  ret i64 %error_code, !dbg !269

match.next4:                                      ; preds = %match.next
  %match.cmp9 = icmp eq i64 %tag, 5, !dbg !269
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !269

match.arm8:                                       ; preds = %match.next4
  ret i64 1, !dbg !270

match.next10:                                     ; preds = %match.next4
  br label %match.arm11, !dbg !270

match.arm11:                                      ; preds = %match.next10
  %handle12 = load i64, ptr %handle, align 8, !dbg !271, !tbaa !11
  %s.ptr13 = inttoptr i64 %handle12 to ptr, !dbg !271
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !271
  store i64 3, ptr %field14, align 8, !dbg !271
  ret i64 0, !dbg !267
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
!11 = !{!12, !12, i64 0}
!12 = !{!"vela_i64", !13, i64 0}
!13 = !{!"omnipotent_char", !14, i64 0}
!14 = !{!"Vela TBAA"}
!15 = !DILocation(line: 116, column: 9, scope: !6)
!16 = !DILocation(line: 119, column: 5, scope: !6)
!17 = !DILocation(line: 119, scope: !6)
!18 = !DILocation(line: 120, column: 5, scope: !6)
!19 = !DILocation(line: 120, scope: !6)
!20 = !DILocation(line: 121, column: 5, scope: !6)
!21 = !DILocation(line: 122, column: 14, scope: !6)
!22 = !DILocation(line: 123, column: 15, scope: !6)
!23 = !DILocation(line: 125, column: 5, scope: !6)
!24 = distinct !DISubprogram(name: "cpu_affinity_mask", linkageName: "cpu_affinity_mask", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 130, column: 5, scope: !24)
!26 = distinct !DISubprogram(name: "cpu_affinity_has", linkageName: "cpu_affinity_has", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !27)
!27 = !{!28, !29}
!28 = !DILocalVariable(name: "bit", scope: !26, file: !1, line: 139, type: !9)
!29 = !DILocalVariable(name: "shift", scope: !26, file: !1, line: 140, type: !9)
!30 = !DILocation(line: 136, column: 9, scope: !26)
!31 = !DILocation(line: 139, column: 5, scope: !26)
!32 = !DILocation(line: 139, scope: !26)
!33 = !DILocation(line: 140, column: 5, scope: !26)
!34 = !DILocation(line: 140, scope: !26)
!35 = !DILocation(line: 141, column: 5, scope: !26)
!36 = !DILocation(line: 142, column: 13, scope: !26)
!37 = !DILocation(line: 143, column: 15, scope: !26)
!38 = !DILocation(line: 145, column: 5, scope: !26)
!39 = distinct !DISubprogram(name: "cpu_affinity_count", linkageName: "cpu_affinity_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !40)
!40 = !{!41, !42}
!41 = !DILocalVariable(name: "count", scope: !39, file: !1, line: 150, type: !9)
!42 = !DILocalVariable(name: "check", scope: !39, file: !1, line: 151, type: !9)
!43 = !DILocation(line: 150, column: 5, scope: !39)
!44 = !DILocation(line: 150, scope: !39)
!45 = !DILocation(line: 151, column: 5, scope: !39)
!46 = !DILocation(line: 151, scope: !39)
!47 = !DILocation(line: 152, column: 5, scope: !39)
!48 = !DILocation(line: 158, column: 5, scope: !39)
!49 = !DILocation(line: 154, column: 19, scope: !39)
!50 = !DILocation(line: 156, column: 15, scope: !39)
!51 = distinct !DISubprogram(name: "default_thread_config", linkageName: "default_thread_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!52 = !DILocation(line: 168, column: 5, scope: !51)
!53 = distinct !DISubprogram(name: "thread_config_with_name", linkageName: "thread_config_with_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!54 = !DILocation(line: 179, column: 5, scope: !53)
!55 = distinct !DISubprogram(name: "thread_config_with_stack", linkageName: "thread_config_with_stack", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !56)
!56 = !{!57}
!57 = !DILocalVariable(name: "actual_size", scope: !55, file: !1, line: 191, type: !9)
!58 = !DILocation(line: 191, column: 5, scope: !55)
!59 = !DILocation(line: 191, scope: !55)
!60 = !DILocation(line: 193, column: 21, scope: !55)
!61 = !DILocation(line: 195, column: 5, scope: !55)
!62 = distinct !DISubprogram(name: "thread_config_with_priority", linkageName: "thread_config_with_priority", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!63 = !DILocation(line: 206, column: 5, scope: !62)
!64 = distinct !DISubprogram(name: "thread_config_with_affinity", linkageName: "thread_config_with_affinity", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!65 = !DILocation(line: 217, column: 5, scope: !64)
!66 = distinct !DISubprogram(name: "thread_config_set_detached", linkageName: "thread_config_set_detached", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!67 = !DILocation(line: 229, column: 5, scope: !66)
!68 = distinct !DISubprogram(name: "new_thread_handle", linkageName: "new_thread_handle", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!69 = !DILocation(line: 245, column: 5, scope: !68)
!70 = distinct !DISubprogram(name: "thread_is_alive", linkageName: "thread_is_alive", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!71 = !DILocation(line: 263, column: 35, scope: !70)
!72 = !DILocation(line: 258, column: 34, scope: !70)
!73 = !DILocation(line: 259, column: 34, scope: !70)
!74 = !DILocation(line: 260, column: 36, scope: !70)
!75 = !DILocation(line: 261, column: 36, scope: !70)
!76 = !DILocation(line: 262, column: 33, scope: !70)
!77 = distinct !DISubprogram(name: "thread_is_complete", linkageName: "thread_is_complete", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!78 = !DILocation(line: 271, column: 16, scope: !77)
!79 = !DILocation(line: 270, column: 36, scope: !77)
!80 = distinct !DISubprogram(name: "thread_has_failed", linkageName: "thread_has_failed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!81 = !DILocation(line: 279, column: 16, scope: !80)
!82 = !DILocation(line: 278, column: 33, scope: !80)
!83 = distinct !DISubprogram(name: "thread_is_detached", linkageName: "thread_is_detached", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!84 = !DILocation(line: 287, column: 16, scope: !83)
!85 = !DILocation(line: 286, column: 35, scope: !83)
!86 = distinct !DISubprogram(name: "thread_set_state", linkageName: "thread_set_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!87 = !DILocation(line: 295, column: 18, scope: !86)
!88 = distinct !DISubprogram(name: "thread_set_result", linkageName: "thread_set_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!89 = !DILocation(line: 300, column: 19, scope: !88)
!90 = !DILocation(line: 301, column: 18, scope: !88)
!91 = distinct !DISubprogram(name: "thread_set_error", linkageName: "thread_set_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!92 = !DILocation(line: 306, column: 23, scope: !91)
!93 = !DILocation(line: 307, column: 18, scope: !91)
!94 = distinct !DISubprogram(name: "thread_set_os_handle", linkageName: "thread_set_os_handle", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!95 = !DILocation(line: 312, column: 22, scope: !94)
!96 = distinct !DISubprogram(name: "new_thread_group", linkageName: "new_thread_group", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !97)
!97 = !{!98}
!98 = !DILocalVariable(name: "effective_max", scope: !96, file: !1, line: 322, type: !9)
!99 = !DILocation(line: 322, column: 5, scope: !96)
!100 = !DILocation(line: 322, scope: !96)
!101 = !DILocation(line: 324, column: 23, scope: !96)
!102 = !DILocation(line: 326, column: 5, scope: !96)
!103 = distinct !DISubprogram(name: "thread_group_add", linkageName: "thread_group_add", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !104)
!104 = !{!105, !106, !107, !108, !109}
!105 = !DILocalVariable(name: "current_count", scope: !103, file: !1, line: 351, type: !9)
!106 = !DILocalVariable(name: "max_count", scope: !103, file: !1, line: 352, type: !9)
!107 = !DILocalVariable(name: "mt", scope: !103, file: !1, line: 353, type: !9)
!108 = !DILocalVariable(name: "result_index", scope: !103, file: !1, line: 365, type: !9)
!109 = !DILocalVariable(name: "ci", scope: !103, file: !1, line: 366, type: !9)
!110 = !DILocation(line: 342, column: 9, scope: !103)
!111 = !DILocation(line: 346, column: 9, scope: !103)
!112 = !DILocation(line: 351, column: 5, scope: !103)
!113 = !DILocation(line: 351, scope: !103)
!114 = !DILocation(line: 352, column: 5, scope: !103)
!115 = !DILocation(line: 352, scope: !103)
!116 = !DILocation(line: 353, column: 5, scope: !103)
!117 = !DILocation(line: 353, scope: !103)
!118 = !DILocation(line: 354, column: 5, scope: !103)
!119 = !DILocation(line: 355, column: 19, scope: !103)
!120 = !DILocation(line: 356, column: 12, scope: !103)
!121 = !DILocation(line: 358, column: 13, scope: !103)
!122 = !DILocation(line: 362, column: 9, scope: !103)
!123 = !DILocation(line: 365, column: 5, scope: !103)
!124 = !DILocation(line: 365, scope: !103)
!125 = !DILocation(line: 366, column: 5, scope: !103)
!126 = !DILocation(line: 366, scope: !103)
!127 = !DILocation(line: 367, column: 5, scope: !103)
!128 = !DILocation(line: 368, column: 22, scope: !103)
!129 = !DILocation(line: 369, column: 12, scope: !103)
!130 = !DILocation(line: 372, column: 5, scope: !103)
!131 = distinct !DISubprogram(name: "thread_group_is_active", linkageName: "thread_group_is_active", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!132 = !DILocation(line: 377, column: 5, scope: !131)
!133 = distinct !DISubprogram(name: "thread_group_all_complete", linkageName: "thread_group_all_complete", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !134)
!134 = !{!135, !136}
!135 = !DILocalVariable(name: "i", scope: !133, file: !1, line: 383, type: !9)
!136 = !DILocalVariable(name: "len", scope: !133, file: !1, line: 384, type: !9)
!137 = !DILocation(line: 383, column: 5, scope: !133)
!138 = !DILocation(line: 383, scope: !133)
!139 = !DILocation(line: 384, column: 5, scope: !133)
!140 = !DILocation(line: 384, scope: !133)
!141 = !DILocation(line: 385, column: 5, scope: !133)
!142 = !DILocation(line: 391, column: 5, scope: !133)
!143 = !DILocation(line: 387, column: 13, scope: !133)
!144 = !DILocation(line: 389, column: 11, scope: !133)
!145 = distinct !DISubprogram(name: "thread_group_count", linkageName: "thread_group_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !146)
!146 = !{!147, !148, !149}
!147 = !DILocalVariable(name: "count", scope: !145, file: !1, line: 396, type: !9)
!148 = !DILocalVariable(name: "i", scope: !145, file: !1, line: 397, type: !9)
!149 = !DILocalVariable(name: "len", scope: !145, file: !1, line: 398, type: !9)
!150 = !DILocation(line: 396, column: 5, scope: !145)
!151 = !DILocation(line: 396, scope: !145)
!152 = !DILocation(line: 397, column: 5, scope: !145)
!153 = !DILocation(line: 397, scope: !145)
!154 = !DILocation(line: 398, column: 5, scope: !145)
!155 = !DILocation(line: 398, scope: !145)
!156 = !DILocation(line: 399, column: 5, scope: !145)
!157 = !DILocation(line: 400, column: 15, scope: !145)
!158 = !DILocation(line: 401, column: 11, scope: !145)
!159 = !DILocation(line: 403, column: 5, scope: !145)
!160 = distinct !DISubprogram(name: "thread_group_completed_count", linkageName: "thread_group_completed_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!161 = !DILocation(line: 408, column: 5, scope: !160)
!162 = distinct !DISubprogram(name: "thread_group_failed_count", linkageName: "thread_group_failed_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!163 = !DILocation(line: 413, column: 5, scope: !162)
!164 = distinct !DISubprogram(name: "thread_group_close", linkageName: "thread_group_close", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!165 = !DILocation(line: 419, column: 21, scope: !164)
!166 = distinct !DISubprogram(name: "thread_group_join_all", linkageName: "thread_group_join_all", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !167)
!167 = !{!168, !169, !170, !171, !172}
!168 = !DILocalVariable(name: "completed", scope: !166, file: !1, line: 428, type: !9)
!169 = !DILocalVariable(name: "failed", scope: !166, file: !1, line: 429, type: !9)
!170 = !DILocalVariable(name: "i", scope: !166, file: !1, line: 430, type: !9)
!171 = !DILocalVariable(name: "len", scope: !166, file: !1, line: 431, type: !9)
!172 = !DILocalVariable(name: "handle_ref", scope: !166, file: !1, line: 433, type: !9)
!173 = !DILocation(line: 428, column: 5, scope: !166)
!174 = !DILocation(line: 428, scope: !166)
!175 = !DILocation(line: 429, column: 5, scope: !166)
!176 = !DILocation(line: 429, scope: !166)
!177 = !DILocation(line: 430, column: 5, scope: !166)
!178 = !DILocation(line: 430, scope: !166)
!179 = !DILocation(line: 431, column: 5, scope: !166)
!180 = !DILocation(line: 431, scope: !166)
!181 = !DILocation(line: 432, column: 5, scope: !166)
!182 = !DILocation(line: 433, column: 9, scope: !166)
!183 = !DILocation(line: 433, scope: !166)
!184 = !DILocation(line: 469, column: 27, scope: !166)
!185 = !DILocation(line: 470, column: 24, scope: !166)
!186 = !DILocation(line: 471, column: 21, scope: !166)
!187 = !DILocation(line: 472, column: 5, scope: !166)
!188 = !DILocation(line: 464, column: 24, scope: !166)
!189 = !DILocation(line: 467, column: 11, scope: !166)
!190 = !DILocation(line: 436, column: 27, scope: !166)
!191 = !DILocation(line: 439, column: 24, scope: !166)
!192 = !DILocation(line: 445, column: 24, scope: !166)
!193 = !DILocation(line: 454, column: 27, scope: !166)
!194 = !DILocation(line: 459, column: 27, scope: !166)
!195 = distinct !DISubprogram(name: "thread_group_has_failures", linkageName: "thread_group_has_failures", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!196 = !DILocation(line: 477, column: 5, scope: !195)
!197 = distinct !DISubprogram(name: "validate_stack_size", linkageName: "validate_stack_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!198 = !DILocation(line: 487, column: 9, scope: !197)
!199 = !DILocation(line: 490, column: 9, scope: !197)
!200 = !DILocation(line: 492, column: 5, scope: !197)
!201 = distinct !DISubprogram(name: "validate_thread_config", linkageName: "validate_thread_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!202 = !DILocation(line: 501, column: 13, scope: !201)
!203 = !DILocation(line: 506, column: 9, scope: !201)
!204 = !DILocation(line: 508, column: 5, scope: !201)
!205 = distinct !DISubprogram(name: "is_valid_state_transition", linkageName: "is_valid_state_transition", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!206 = !DILocation(line: 552, column: 13, scope: !205)
!207 = !DILocation(line: 520, column: 24, scope: !205)
!208 = !DILocation(line: 518, column: 42, scope: !205)
!209 = !DILocation(line: 519, column: 41, scope: !205)
!210 = !DILocation(line: 530, column: 24, scope: !205)
!211 = !DILocation(line: 526, column: 44, scope: !205)
!212 = !DILocation(line: 527, column: 44, scope: !205)
!213 = !DILocation(line: 528, column: 41, scope: !205)
!214 = !DILocation(line: 529, column: 43, scope: !205)
!215 = !DILocation(line: 539, column: 24, scope: !205)
!216 = !DILocation(line: 536, column: 42, scope: !205)
!217 = !DILocation(line: 537, column: 41, scope: !205)
!218 = !DILocation(line: 538, column: 44, scope: !205)
!219 = !DILocation(line: 544, column: 13, scope: !205)
!220 = !DILocation(line: 548, column: 13, scope: !205)
!221 = distinct !DISubprogram(name: "thread_state_name", linkageName: "thread_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!222 = !DILocation(line: 569, column: 35, scope: !221)
!223 = !DILocation(line: 564, column: 34, scope: !221)
!224 = !DILocation(line: 565, column: 34, scope: !221)
!225 = !DILocation(line: 566, column: 36, scope: !221)
!226 = !DILocation(line: 567, column: 36, scope: !221)
!227 = !DILocation(line: 568, column: 33, scope: !221)
!228 = distinct !DISubprogram(name: "thread_priority_name", linkageName: "thread_priority_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!229 = !DILocation(line: 579, column: 38, scope: !228)
!230 = !DILocation(line: 576, column: 33, scope: !228)
!231 = !DILocation(line: 577, column: 36, scope: !228)
!232 = !DILocation(line: 578, column: 34, scope: !228)
!233 = distinct !DISubprogram(name: "thread_config_summary", linkageName: "thread_config_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !234)
!234 = !{!235, !236}
!235 = !DILocalVariable(name: "pname", scope: !233, file: !1, line: 585, type: !9)
!236 = !DILocalVariable(name: "acount", scope: !233, file: !1, line: 586, type: !9)
!237 = !DILocation(line: 585, column: 5, scope: !233)
!238 = !DILocation(line: 585, scope: !233)
!239 = !DILocation(line: 586, column: 5, scope: !233)
!240 = !DILocation(line: 586, scope: !233)
!241 = !DILocation(line: 587, column: 5, scope: !233)
!242 = distinct !DISubprogram(name: "thread_handle_summary", linkageName: "thread_handle_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !243)
!243 = !{!244}
!244 = !DILocalVariable(name: "sname", scope: !242, file: !1, line: 592, type: !9)
!245 = !DILocation(line: 592, column: 5, scope: !242)
!246 = !DILocation(line: 592, scope: !242)
!247 = !DILocation(line: 593, column: 5, scope: !242)
!248 = distinct !DISubprogram(name: "thread_group_summary", linkageName: "thread_group_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !249)
!249 = !{!250}
!250 = !DILocalVariable(name: "total", scope: !248, file: !1, line: 598, type: !9)
!251 = !DILocation(line: 598, column: 5, scope: !248)
!252 = !DILocation(line: 598, scope: !248)
!253 = !DILocation(line: 599, column: 5, scope: !248)
!254 = distinct !DISubprogram(name: "new_thread_builder", linkageName: "new_thread_builder", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!255 = !DILocation(line: 613, column: 5, scope: !254)
!256 = distinct !DISubprogram(name: "builder_name", linkageName: "builder_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!257 = !DILocation(line: 617, column: 5, scope: !256)
!258 = distinct !DISubprogram(name: "builder_stack_size", linkageName: "builder_stack_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!259 = !DILocation(line: 621, column: 5, scope: !258)
!260 = distinct !DISubprogram(name: "builder_priority", linkageName: "builder_priority", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!261 = !DILocation(line: 625, column: 5, scope: !260)
!262 = distinct !DISubprogram(name: "builder_affinity", linkageName: "builder_affinity", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!263 = !DILocation(line: 629, column: 5, scope: !262)
!264 = distinct !DISubprogram(name: "builder_build", linkageName: "builder_build", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!265 = !DILocation(line: 633, column: 5, scope: !264)
!266 = distinct !DISubprogram(name: "thread_join", linkageName: "thread_join", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!267 = !DILocation(line: 653, column: 13, scope: !266)
!268 = !DILocation(line: 645, column: 36, scope: !266)
!269 = !DILocation(line: 646, column: 33, scope: !266)
!270 = !DILocation(line: 647, column: 35, scope: !266)
!271 = !DILocation(line: 652, column: 26, scope: !266)
