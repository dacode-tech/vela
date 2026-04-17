; ModuleID = 'bootstrap/stage2/src/runtime/sync/sync.vl'
source_filename = "bootstrap/stage2/src/runtime/sync/sync.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@NO_OWNER = constant i64 0
@MAX_SEMAPHORE_PERMITS = constant i64 65536
@DEFAULT_BARRIER_THRESHOLD = constant i64 1
@.vstr = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"Relaxed\00" }>
@.vstr.1 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"Acquire\00" }>
@.vstr.2 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"Release\00" }>
@.vstr.3 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"AcqRel\00" }>
@.vstr.4 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"SeqCst\00" }>
@.vstr.5 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"Unlocked\00" }>
@.vstr.6 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Locked\00" }>
@.vstr.7 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Contended\00" }>
@.vstr.8 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"Free\00" }>
@.vstr.9 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"Reading\00" }>
@.vstr.10 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"Writing\00" }>
@.vstr.11 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"Waiting\00" }>
@.vstr.12 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"Released\00" }>
@.vstr.13 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"Uninitialized\00" }>
@.vstr.14 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"Initializing\00" }>
@.vstr.15 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"Complete\00" }>
@.vstr.16 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"Mutex(state=\00" }>
@.vstr.17 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", owner=\00" }>
@.vstr.18 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c", waiters=\00" }>
@.vstr.19 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", locks=\00" }>
@.vstr.20 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.21 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"RwLock(state=\00" }>
@.vstr.22 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c", readers=\00" }>
@.vstr.23 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c", writer=\00" }>
@.vstr.24 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c", write_waiters=\00" }>
@.vstr.25 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.26 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"Semaphore(permits=\00" }>
@.vstr.27 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.28 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c", waiters=\00" }>
@.vstr.29 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.30 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"Barrier(state=\00" }>
@.vstr.31 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", count=\00" }>
@.vstr.32 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.33 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c", generation=\00" }>
@.vstr.34 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.35 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"Once(state=\00" }>
@.vstr.36 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", value=\00" }>
@.vstr.37 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>

define i64 @MemoryOrdering.Relaxed() {
entry:
  ret i64 0
}

define i64 @MemoryOrdering.Acquire() {
entry:
  ret i64 1
}

define i64 @MemoryOrdering.Release() {
entry:
  ret i64 2
}

define i64 @MemoryOrdering.AcqRel() {
entry:
  ret i64 3
}

define i64 @MemoryOrdering.SeqCst() {
entry:
  ret i64 4
}

define i64 @MutexState.Unlocked() {
entry:
  ret i64 0
}

define i64 @MutexState.Locked() {
entry:
  ret i64 1
}

define i64 @MutexState.Contended() {
entry:
  ret i64 2
}

define i64 @RwLockState.Free() {
entry:
  ret i64 0
}

define i64 @RwLockState.Reading() {
entry:
  ret i64 1
}

define i64 @RwLockState.Writing() {
entry:
  ret i64 2
}

define i64 @BarrierState.Waiting() {
entry:
  ret i64 0
}

define i64 @BarrierState.Released() {
entry:
  ret i64 1
}

define i64 @OnceState.Uninitialized() {
entry:
  ret i64 0
}

define i64 @OnceState.Initializing() {
entry:
  ret i64 1
}

define i64 @OnceState.Complete() {
entry:
  ret i64 2
}

define i64 @AtomicU64.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @AtomicU64.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AtomicBool.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @AtomicBool.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Mutex.__field_get_state(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %state = load i64, ptr %f.ptr, align 8
  ret i64 %state
}

define i64 @Mutex.__field_set_state(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Mutex.__field_get_owner_thread(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %owner_thread = load i64, ptr %f.ptr, align 8
  ret i64 %owner_thread
}

define i64 @Mutex.__field_set_owner_thread(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Mutex.__field_get_wait_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %wait_count = load i64, ptr %f.ptr, align 8
  ret i64 %wait_count
}

define i64 @Mutex.__field_set_wait_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Mutex.__field_get_lock_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %lock_count = load i64, ptr %f.ptr, align 8
  ret i64 %lock_count
}

define i64 @Mutex.__field_set_lock_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RwLock.__field_get_state(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %state = load i64, ptr %f.ptr, align 8
  ret i64 %state
}

define i64 @RwLock.__field_set_state(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RwLock.__field_get_reader_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %reader_count = load i64, ptr %f.ptr, align 8
  ret i64 %reader_count
}

define i64 @RwLock.__field_set_reader_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RwLock.__field_get_writer_thread(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %writer_thread = load i64, ptr %f.ptr, align 8
  ret i64 %writer_thread
}

define i64 @RwLock.__field_set_writer_thread(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RwLock.__field_get_write_wait_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %write_wait_count = load i64, ptr %f.ptr, align 8
  ret i64 %write_wait_count
}

define i64 @RwLock.__field_set_write_wait_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Semaphore.__field_get_permits(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %permits = load i64, ptr %f.ptr, align 8
  ret i64 %permits
}

define i64 @Semaphore.__field_set_permits(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Semaphore.__field_get_max_permits(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %max_permits = load i64, ptr %f.ptr, align 8
  ret i64 %max_permits
}

define i64 @Semaphore.__field_set_max_permits(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Semaphore.__field_get_waiters(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %waiters = load i64, ptr %f.ptr, align 8
  ret i64 %waiters
}

define i64 @Semaphore.__field_set_waiters(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Barrier.__field_get_threshold(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %threshold = load i64, ptr %f.ptr, align 8
  ret i64 %threshold
}

define i64 @Barrier.__field_set_threshold(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Barrier.__field_get_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %count = load i64, ptr %f.ptr, align 8
  ret i64 %count
}

define i64 @Barrier.__field_set_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Barrier.__field_get_generation(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %generation = load i64, ptr %f.ptr, align 8
  ret i64 %generation
}

define i64 @Barrier.__field_set_generation(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Barrier.__field_get_state(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %state = load i64, ptr %f.ptr, align 8
  ret i64 %state
}

define i64 @Barrier.__field_set_state(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Once.__field_get_state(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %state = load i64, ptr %f.ptr, align 8
  ret i64 %state
}

define i64 @Once.__field_set_state(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Once.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @Once.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @new_atomic_u64(i64 %0) !dbg !2 {
entry:
  %val = alloca i64, align 8
  store i64 %0, ptr %val, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !5
  %val1 = load i64, ptr %val, align 8, !dbg !5
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %val1, ptr %field, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare noalias ptr @malloc(i32)

define ptr @new_atomic_bool(i1 %0) !dbg !6 {
entry:
  %val = alloca i64, align 8, !dbg !5
  %p.nat = zext i1 %0 to i64, !dbg !5
  store i64 %p.nat, ptr %val, align 8, !dbg !5
  %raw = alloca i64, align 8, !dbg !10
  store i64 0, ptr %raw, align 8, !dbg !10
    #dbg_declare(ptr %raw, !8, !DIExpression(), !11)
  %val1 = load i64, ptr %val, align 8, !dbg !10
  %cond = trunc i64 %val1 to i1, !dbg !10
  br i1 %cond, label %then, label %else, !dbg !10

then:                                             ; preds = %entry
  store i64 1, ptr %raw, align 8, !dbg !12
  br label %merge, !dbg !12

else:                                             ; preds = %entry
  br label %merge, !dbg !12

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !12
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !13
  %raw2 = load i64, ptr %raw, align 8, !dbg !13
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !13
  store i64 %raw2, ptr %field, align 8, !dbg !13
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !13
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !13
  ret ptr %ret.ptr, !dbg !13
}

define ptr @new_mutex() !dbg !14 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !15
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !15
  store i64 0, ptr %field, align 8, !dbg !15
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !15
  store i64 0, ptr %field1, align 8, !dbg !15
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !15
  store i64 0, ptr %field2, align 8, !dbg !15
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !15
  store i64 0, ptr %field3, align 8, !dbg !15
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !15
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !15
  ret ptr %ret.ptr, !dbg !15
}

define ptr @new_rwlock() !dbg !16 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !17
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !17
  store i64 0, ptr %field, align 8, !dbg !17
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !17
  store i64 0, ptr %field1, align 8, !dbg !17
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !17
  store i64 0, ptr %field2, align 8, !dbg !17
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !17
  store i64 0, ptr %field3, align 8, !dbg !17
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !17
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !17
  ret ptr %ret.ptr, !dbg !17
}

define ptr @new_semaphore(i64 %0) !dbg !18 {
entry:
  %max_permits = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %max_permits, align 8, !dbg !17
  %effective_max = alloca i64, align 8, !dbg !21
  %max_permits1 = load i64, ptr %max_permits, align 8, !dbg !21
  store i64 %max_permits1, ptr %effective_max, align 8, !dbg !21
    #dbg_declare(ptr %effective_max, !20, !DIExpression(), !22)
  %effective_max2 = load i64, ptr %effective_max, align 8, !dbg !21
  %eq = icmp eq i64 %effective_max2, 0, !dbg !21
  %eq.i64 = zext i1 %eq to i64, !dbg !21
  %cond = trunc i64 %eq.i64 to i1, !dbg !21
  br i1 %cond, label %then, label %else, !dbg !21

then:                                             ; preds = %entry
  store i64 1, ptr %effective_max, align 8, !dbg !23
  br label %merge, !dbg !23

else:                                             ; preds = %entry
  br label %merge, !dbg !23

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !23
  %effective_max3 = load i64, ptr %effective_max, align 8, !dbg !23
  %gt = icmp sgt i64 %effective_max3, 65536, !dbg !23
  %gt.i64 = zext i1 %gt to i64, !dbg !23
  %cond4 = trunc i64 %gt.i64 to i1, !dbg !23
  br i1 %cond4, label %then5, label %else6, !dbg !23

then5:                                            ; preds = %merge
  store i64 65536, ptr %effective_max, align 8, !dbg !24
  br label %merge7, !dbg !24

else6:                                            ; preds = %merge
  br label %merge7, !dbg !24

merge7:                                           ; preds = %else6, %then5
  %ifval8 = phi i64 [ 65536, %then5 ], [ 0, %else6 ], !dbg !24
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !25
  %effective_max9 = load i64, ptr %effective_max, align 8, !dbg !25
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !25
  store i64 %effective_max9, ptr %field, align 8, !dbg !25
  %effective_max10 = load i64, ptr %effective_max, align 8, !dbg !25
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !25
  store i64 %effective_max10, ptr %field11, align 8, !dbg !25
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !25
  store i64 0, ptr %field12, align 8, !dbg !25
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !25
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !25
  ret ptr %ret.ptr, !dbg !25
}

define ptr @new_barrier(i64 %0) !dbg !26 {
entry:
  %threshold = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %threshold, align 8, !dbg !25
  %effective_threshold = alloca i64, align 8, !dbg !29
  %threshold1 = load i64, ptr %threshold, align 8, !dbg !29
  store i64 %threshold1, ptr %effective_threshold, align 8, !dbg !29
    #dbg_declare(ptr %effective_threshold, !28, !DIExpression(), !30)
  %effective_threshold2 = load i64, ptr %effective_threshold, align 8, !dbg !29
  %eq = icmp eq i64 %effective_threshold2, 0, !dbg !29
  %eq.i64 = zext i1 %eq to i64, !dbg !29
  %cond = trunc i64 %eq.i64 to i1, !dbg !29
  br i1 %cond, label %then, label %else, !dbg !29

then:                                             ; preds = %entry
  store i64 1, ptr %effective_threshold, align 8, !dbg !31
  br label %merge, !dbg !31

else:                                             ; preds = %entry
  br label %merge, !dbg !31

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !31
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !32
  %effective_threshold3 = load i64, ptr %effective_threshold, align 8, !dbg !32
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !32
  store i64 %effective_threshold3, ptr %field, align 8, !dbg !32
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !32
  store i64 0, ptr %field4, align 8, !dbg !32
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !32
  store i64 0, ptr %field5, align 8, !dbg !32
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !32
  store i64 0, ptr %field6, align 8, !dbg !32
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !32
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !32
  ret ptr %ret.ptr, !dbg !32
}

define ptr @new_once() !dbg !33 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !34
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !34
  store i64 0, ptr %field, align 8, !dbg !34
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !34
  store i64 0, ptr %field1, align 8, !dbg !34
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !34
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !34
  ret ptr %ret.ptr, !dbg !34
}

define i64 @atomic_load(ptr %0, i64 %1) !dbg !35 {
entry:
  %a = alloca ptr, align 8, !dbg !34
  store ptr %0, ptr %a, align 8, !dbg !34
  %order = alloca i64, align 8, !dbg !34
  store i64 %1, ptr %order, align 8, !dbg !34
  %a1 = load ptr, ptr %a, align 8, !dbg !36
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !36
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !36
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !36
  %value = load i64, ptr %field, align 8, !dbg !36
  ret i64 %value, !dbg !36
}

define void @atomic_store(ptr %0, i64 %1, i64 %2) !dbg !37 {
entry:
  %a = alloca ptr, align 8, !dbg !36
  store ptr %0, ptr %a, align 8, !dbg !36
  %val = alloca i64, align 8, !dbg !36
  store i64 %1, ptr %val, align 8, !dbg !36
  %order = alloca i64, align 8, !dbg !36
  store i64 %2, ptr %order, align 8, !dbg !36
  %val1 = load i64, ptr %val, align 8, !dbg !38
  %a2 = load ptr, ptr %a, align 8, !dbg !38
  %v.i64 = ptrtoint ptr %a2 to i64, !dbg !38
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !38
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !38
  store i64 %val1, ptr %field, align 8, !dbg !38
  ret void, !dbg !38
}

define i64 @atomic_fetch_add(ptr %0, i64 %1, i64 %2) !dbg !39 {
entry:
  %a = alloca ptr, align 8, !dbg !38
  store ptr %0, ptr %a, align 8, !dbg !38
  %val = alloca i64, align 8, !dbg !38
  store i64 %1, ptr %val, align 8, !dbg !38
  %order = alloca i64, align 8, !dbg !38
  store i64 %2, ptr %order, align 8, !dbg !38
  %a1 = load ptr, ptr %a, align 8, !dbg !42
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !42
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !42
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !42
  %value = load i64, ptr %field, align 8, !dbg !42
  %old = alloca i64, align 8, !dbg !42
  store i64 %value, ptr %old, align 8, !dbg !42
    #dbg_declare(ptr %old, !41, !DIExpression(), !43)
  %val2 = load i64, ptr %val, align 8, !dbg !44
  %add = add i64 %value, %val2, !dbg !44
  %a3 = load ptr, ptr %a, align 8, !dbg !44
  %v.i644 = ptrtoint ptr %a3 to i64, !dbg !44
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !44
  %field6 = getelementptr inbounds nuw { i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !44
  store i64 %add, ptr %field6, align 8, !dbg !44
  ret i64 %value, !dbg !45
}

define i64 @atomic_fetch_sub(ptr %0, i64 %1, i64 %2) !dbg !46 {
entry:
  %a = alloca ptr, align 8, !dbg !45
  store ptr %0, ptr %a, align 8, !dbg !45
  %val = alloca i64, align 8, !dbg !45
  store i64 %1, ptr %val, align 8, !dbg !45
  %order = alloca i64, align 8, !dbg !45
  store i64 %2, ptr %order, align 8, !dbg !45
  %a1 = load ptr, ptr %a, align 8, !dbg !49
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !49
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !49
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !49
  %value = load i64, ptr %field, align 8, !dbg !49
  %old = alloca i64, align 8, !dbg !49
  store i64 %value, ptr %old, align 8, !dbg !49
    #dbg_declare(ptr %old, !48, !DIExpression(), !50)
  %val2 = load i64, ptr %val, align 8, !dbg !51
  %sub = sub i64 %value, %val2, !dbg !51
  %a3 = load ptr, ptr %a, align 8, !dbg !51
  %v.i644 = ptrtoint ptr %a3 to i64, !dbg !51
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !51
  %field6 = getelementptr inbounds nuw { i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !51
  store i64 %sub, ptr %field6, align 8, !dbg !51
  ret i64 %value, !dbg !52
}

define i1 @atomic_compare_swap(ptr %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !53 {
entry:
  %a = alloca ptr, align 8, !dbg !52
  store ptr %0, ptr %a, align 8, !dbg !52
  %expected = alloca i64, align 8, !dbg !52
  store i64 %1, ptr %expected, align 8, !dbg !52
  %desired = alloca i64, align 8, !dbg !52
  store i64 %2, ptr %desired, align 8, !dbg !52
  %success_order = alloca i64, align 8, !dbg !52
  store i64 %3, ptr %success_order, align 8, !dbg !52
  %fail_order = alloca i64, align 8, !dbg !52
  store i64 %4, ptr %fail_order, align 8, !dbg !52
  %a1 = load ptr, ptr %a, align 8, !dbg !52
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !52
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !52
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !52
  %value = load i64, ptr %field, align 8, !dbg !52
  %expected2 = load i64, ptr %expected, align 8, !dbg !52
  %eq = icmp eq i64 %value, %expected2, !dbg !52
  %eq.i64 = zext i1 %eq to i64, !dbg !52
  %cond = trunc i64 %eq.i64 to i1, !dbg !52
  br i1 %cond, label %then, label %else, !dbg !52

then:                                             ; preds = %entry
  %desired3 = load i64, ptr %desired, align 8, !dbg !54
  %a4 = load ptr, ptr %a, align 8, !dbg !54
  %v.i645 = ptrtoint ptr %a4 to i64, !dbg !54
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !54
  %field7 = getelementptr inbounds nuw { i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !54
  store i64 %desired3, ptr %field7, align 8, !dbg !54
  ret i1 true, !dbg !55

else:                                             ; preds = %entry
  br label %merge, !dbg !55

merge:                                            ; preds = %else
  ret i1 false, !dbg !56
}

define i1 @atomic_bool_load(ptr %0, i64 %1) !dbg !57 {
entry:
  %a = alloca ptr, align 8, !dbg !56
  store ptr %0, ptr %a, align 8, !dbg !56
  %order = alloca i64, align 8, !dbg !56
  store i64 %1, ptr %order, align 8, !dbg !56
  %a1 = load ptr, ptr %a, align 8, !dbg !56
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !56
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !56
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !56
  %value = load i64, ptr %field, align 8, !dbg !56
  %eq = icmp eq i64 %value, 1, !dbg !56
  %eq.i64 = zext i1 %eq to i64, !dbg !56
  %cond = trunc i64 %eq.i64 to i1, !dbg !56
  br i1 %cond, label %then, label %else, !dbg !56

then:                                             ; preds = %entry
  ret i1 true, !dbg !58

else:                                             ; preds = %entry
  br label %merge, !dbg !58

merge:                                            ; preds = %else
  ret i1 false, !dbg !59
}

define void @atomic_bool_store(ptr %0, i1 %1, i64 %2) !dbg !60 {
entry:
  %a = alloca ptr, align 8, !dbg !59
  store ptr %0, ptr %a, align 8, !dbg !59
  %val = alloca i64, align 8, !dbg !59
  %p.nat = zext i1 %1 to i64, !dbg !59
  store i64 %p.nat, ptr %val, align 8, !dbg !59
  %order = alloca i64, align 8, !dbg !59
  store i64 %2, ptr %order, align 8, !dbg !59
  %val1 = load i64, ptr %val, align 8, !dbg !59
  %cond = trunc i64 %val1 to i1, !dbg !59
  br i1 %cond, label %then, label %else, !dbg !59

then:                                             ; preds = %entry
  %a2 = load ptr, ptr %a, align 8, !dbg !61
  %v.i64 = ptrtoint ptr %a2 to i64, !dbg !61
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !61
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !61
  store i64 1, ptr %field, align 8, !dbg !61
  br label %merge, !dbg !61

else:                                             ; preds = %entry
  %a3 = load ptr, ptr %a, align 8, !dbg !62
  %v.i644 = ptrtoint ptr %a3 to i64, !dbg !62
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !62
  %field6 = getelementptr inbounds nuw { i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !62
  store i64 0, ptr %field6, align 8, !dbg !62
  br label %merge, !dbg !62

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !62
  ret void, !dbg !62
}

define i1 @atomic_bool_swap(ptr %0, i1 %1, i64 %2) !dbg !63 {
entry:
  %a = alloca ptr, align 8, !dbg !62
  store ptr %0, ptr %a, align 8, !dbg !62
  %val = alloca i64, align 8, !dbg !62
  %p.nat = zext i1 %1 to i64, !dbg !62
  store i64 %p.nat, ptr %val, align 8, !dbg !62
  %order = alloca i64, align 8, !dbg !62
  store i64 %2, ptr %order, align 8, !dbg !62
  %a1 = load ptr, ptr %a, align 8, !dbg !66
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !66
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !66
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !66
  %value = load i64, ptr %field, align 8, !dbg !66
  %old = alloca i64, align 8, !dbg !66
  store i64 %value, ptr %old, align 8, !dbg !66
    #dbg_declare(ptr %old, !65, !DIExpression(), !67)
  %val2 = load i64, ptr %val, align 8, !dbg !66
  %cond = trunc i64 %val2 to i1, !dbg !66
  br i1 %cond, label %then, label %else, !dbg !66

then:                                             ; preds = %entry
  %a3 = load ptr, ptr %a, align 8, !dbg !68
  %v.i644 = ptrtoint ptr %a3 to i64, !dbg !68
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !68
  %field6 = getelementptr inbounds nuw { i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !68
  store i64 1, ptr %field6, align 8, !dbg !68
  br label %merge, !dbg !68

else:                                             ; preds = %entry
  %a7 = load ptr, ptr %a, align 8, !dbg !69
  %v.i648 = ptrtoint ptr %a7 to i64, !dbg !69
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !69
  %field10 = getelementptr inbounds nuw { i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !69
  store i64 0, ptr %field10, align 8, !dbg !69
  br label %merge, !dbg !69

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !69
  %eq = icmp eq i64 %value, 1, !dbg !69
  %eq.i64 = zext i1 %eq to i64, !dbg !69
  %cond11 = trunc i64 %eq.i64 to i1, !dbg !69
  br i1 %cond11, label %then12, label %else13, !dbg !69

then12:                                           ; preds = %merge
  ret i1 true, !dbg !70

else13:                                           ; preds = %merge
  br label %merge14, !dbg !70

merge14:                                          ; preds = %else13
  ret i1 false, !dbg !71
}

define i1 @mutex_try_lock(ptr %0, i64 %1) !dbg !72 {
entry:
  %m = alloca ptr, align 8, !dbg !71
  store ptr %0, ptr %m, align 8, !dbg !71
  %thread_id = alloca i64, align 8, !dbg !71
  store i64 %1, ptr %thread_id, align 8, !dbg !71
  %m1 = load ptr, ptr %m, align 8, !dbg !71
  %v.i64 = ptrtoint ptr %m1 to i64, !dbg !71
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !71
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !71
  %state = load i64, ptr %field, align 8, !dbg !71
  %match.res = alloca i64, align 8, !dbg !71
  store i64 0, ptr %match.res, align 8, !dbg !71
  %tag = and i64 %state, 255, !dbg !71
  %match.cmp = icmp eq i64 %tag, 0, !dbg !71
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !71

match.end:                                        ; preds = %match.next21
  %match.val = load i64, ptr %match.res, align 8, !dbg !73
  %r.i1 = trunc i64 %match.val to i1, !dbg !73
  ret i1 %r.i1, !dbg !73

match.arm:                                        ; preds = %entry
  %m2 = load ptr, ptr %m, align 8, !dbg !74
  %v.i643 = ptrtoint ptr %m2 to i64, !dbg !74
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !74
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !74
  store i64 1, ptr %field5, align 8, !dbg !74
  %thread_id6 = load i64, ptr %thread_id, align 8, !dbg !75
  %m7 = load ptr, ptr %m, align 8, !dbg !75
  %v.i648 = ptrtoint ptr %m7 to i64, !dbg !75
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !75
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !75
  store i64 %thread_id6, ptr %field10, align 8, !dbg !75
  %m11 = load ptr, ptr %m, align 8, !dbg !76
  %v.i6412 = ptrtoint ptr %m11 to i64, !dbg !76
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !76
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 3, !dbg !76
  %lock_count = load i64, ptr %field14, align 8, !dbg !76
  %add = add i64 %lock_count, 1, !dbg !76
  %m15 = load ptr, ptr %m, align 8, !dbg !76
  %v.i6416 = ptrtoint ptr %m15 to i64, !dbg !76
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !76
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 3, !dbg !76
  store i64 %add, ptr %field18, align 8, !dbg !76
  ret i1 true, !dbg !77

match.next:                                       ; preds = %entry
  %match.cmp20 = icmp eq i64 %tag, 1, !dbg !77
  br i1 %match.cmp20, label %match.arm19, label %match.next21, !dbg !77

match.arm19:                                      ; preds = %match.next
  ret i1 false, !dbg !78

match.next21:                                     ; preds = %match.next
  %match.cmp23 = icmp eq i64 %tag, 2, !dbg !78
  br i1 %match.cmp23, label %match.arm22, label %match.end, !dbg !78

match.arm22:                                      ; preds = %match.next21
  ret i1 false, !dbg !73
}

define i1 @mutex_unlock(ptr %0, i64 %1) !dbg !79 {
entry:
  %m = alloca ptr, align 8, !dbg !73
  store ptr %0, ptr %m, align 8, !dbg !73
  %thread_id = alloca i64, align 8, !dbg !73
  store i64 %1, ptr %thread_id, align 8, !dbg !73
  %m1 = load ptr, ptr %m, align 8, !dbg !73
  %v.i64 = ptrtoint ptr %m1 to i64, !dbg !73
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !73
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !73
  %owner_thread = load i64, ptr %field, align 8, !dbg !73
  %thread_id2 = load i64, ptr %thread_id, align 8, !dbg !73
  %ne = icmp ne i64 %owner_thread, %thread_id2, !dbg !73
  %ne.i64 = zext i1 %ne to i64, !dbg !73
  %cond = trunc i64 %ne.i64 to i1, !dbg !73
  br i1 %cond, label %then, label %else, !dbg !73

then:                                             ; preds = %entry
  ret i1 false, !dbg !80

else:                                             ; preds = %entry
  br label %merge, !dbg !80

merge:                                            ; preds = %else
  %m3 = load ptr, ptr %m, align 8, !dbg !80
  %v.i644 = ptrtoint ptr %m3 to i64, !dbg !80
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !80
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !80
  %state = load i64, ptr %field6, align 8, !dbg !80
  %match.res = alloca i64, align 8, !dbg !80
  store i64 0, ptr %match.res, align 8, !dbg !80
  %tag = and i64 %state, 255, !dbg !80
  %match.cmp = icmp eq i64 %tag, 0, !dbg !80
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !80

match.end:                                        ; preds = %match.next9
  %match.val = load i64, ptr %match.res, align 8, !dbg !81
  %r.i1 = trunc i64 %match.val to i1, !dbg !81
  ret i1 %r.i1, !dbg !81

match.arm:                                        ; preds = %merge
  ret i1 false, !dbg !82

match.next:                                       ; preds = %merge
  %match.cmp8 = icmp eq i64 %tag, 1, !dbg !82
  br i1 %match.cmp8, label %match.arm7, label %match.next9, !dbg !82

match.arm7:                                       ; preds = %match.next
  %m10 = load ptr, ptr %m, align 8, !dbg !83
  %v.i6411 = ptrtoint ptr %m10 to i64, !dbg !83
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !83
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !83
  store i64 0, ptr %field13, align 8, !dbg !83
  %m14 = load ptr, ptr %m, align 8, !dbg !84
  %v.i6415 = ptrtoint ptr %m14 to i64, !dbg !84
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !84
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 1, !dbg !84
  store i64 0, ptr %field17, align 8, !dbg !84
  ret i1 true, !dbg !85

match.next9:                                      ; preds = %match.next
  %match.cmp19 = icmp eq i64 %tag, 2, !dbg !85
  br i1 %match.cmp19, label %match.arm18, label %match.end, !dbg !85

match.arm18:                                      ; preds = %match.next9
  %m20 = load ptr, ptr %m, align 8, !dbg !86
  %v.i6421 = ptrtoint ptr %m20 to i64, !dbg !86
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !86
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 0, !dbg !86
  store i64 0, ptr %field23, align 8, !dbg !86
  %m24 = load ptr, ptr %m, align 8, !dbg !87
  %v.i6425 = ptrtoint ptr %m24 to i64, !dbg !87
  %s.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !87
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 1, !dbg !87
  store i64 0, ptr %field27, align 8, !dbg !87
  %m28 = load ptr, ptr %m, align 8, !dbg !88
  %v.i6429 = ptrtoint ptr %m28 to i64, !dbg !88
  %s.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !88
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 2, !dbg !88
  store i64 0, ptr %field31, align 8, !dbg !88
  ret i1 true, !dbg !81
}

define i1 @mutex_is_locked(ptr %0) !dbg !89 {
entry:
  %m = alloca ptr, align 8, !dbg !81
  store ptr %0, ptr %m, align 8, !dbg !81
  %m1 = load ptr, ptr %m, align 8, !dbg !81
  %v.i64 = ptrtoint ptr %m1 to i64, !dbg !81
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !81
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !81
  %state = load i64, ptr %field, align 8, !dbg !81
  %match.res = alloca i64, align 8, !dbg !81
  store i64 0, ptr %match.res, align 8, !dbg !81
  %tag = and i64 %state, 255, !dbg !81
  %match.cmp = icmp eq i64 %tag, 0, !dbg !81
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !81

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !90
  %r.i1 = trunc i64 %match.val to i1, !dbg !90
  ret i1 %r.i1, !dbg !90

match.arm:                                        ; preds = %entry
  ret i1 false, !dbg !91

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !91
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !91

match.arm2:                                       ; preds = %match.next
  ret i1 true, !dbg !92

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !92
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !92

match.arm5:                                       ; preds = %match.next4
  ret i1 true, !dbg !90
}

define i64 @mutex_owner(ptr %0) !dbg !93 {
entry:
  %m = alloca ptr, align 8, !dbg !90
  store ptr %0, ptr %m, align 8, !dbg !90
  %m1 = load ptr, ptr %m, align 8, !dbg !94
  %v.i64 = ptrtoint ptr %m1 to i64, !dbg !94
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !94
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !94
  %owner_thread = load i64, ptr %field, align 8, !dbg !94
  ret i64 %owner_thread, !dbg !94
}

define void @mutex_lock(ptr %0, i64 %1) !dbg !95 {
entry:
  %m = alloca ptr, align 8, !dbg !94
  store ptr %0, ptr %m, align 8, !dbg !94
  %thread_id = alloca i64, align 8, !dbg !94
  store i64 %1, ptr %thread_id, align 8, !dbg !94
  %attempts = alloca i64, align 8, !dbg !99
  store i64 0, ptr %attempts, align 8, !dbg !99
    #dbg_declare(ptr %attempts, !97, !DIExpression(), !100)
  %acquired = alloca i64, align 8, !dbg !101
  store i64 0, ptr %acquired, align 8, !dbg !101
    #dbg_declare(ptr %acquired, !98, !DIExpression(), !102)
  %m1 = load ptr, ptr %m, align 8, !dbg !101
  %v.i64 = ptrtoint ptr %m1 to i64, !dbg !101
  %thread_id2 = load i64, ptr %thread_id, align 8, !dbg !101
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !101
  %call = call i1 @mutex_try_lock(ptr %a.ptr, i64 %thread_id2), !dbg !101
  %p.nat = zext i1 %call to i64, !dbg !101
  %cond = trunc i64 %p.nat to i1, !dbg !101
  br i1 %cond, label %then, label %else, !dbg !101

then:                                             ; preds = %entry
  store i64 1, ptr %acquired, align 8, !dbg !103
  br label %merge, !dbg !103

else:                                             ; preds = %entry
  br label %merge, !dbg !103

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !103
  %acquired3 = load i64, ptr %acquired, align 8, !dbg !103
  %eq = icmp eq i64 %acquired3, 0, !dbg !103
  %eq.i64 = zext i1 %eq to i64, !dbg !103
  %cond4 = trunc i64 %eq.i64 to i1, !dbg !103
  br i1 %cond4, label %then5, label %else6, !dbg !103

then5:                                            ; preds = %merge
  %m8 = load ptr, ptr %m, align 8, !dbg !104
  %v.i649 = ptrtoint ptr %m8 to i64, !dbg !104
  %s.ptr = inttoptr i64 %v.i649 to ptr, !dbg !104
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !104
  %wait_count = load i64, ptr %field, align 8, !dbg !104
  %add = add i64 %wait_count, 1, !dbg !104
  %m10 = load ptr, ptr %m, align 8, !dbg !104
  %v.i6411 = ptrtoint ptr %m10 to i64, !dbg !104
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !104
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !104
  store i64 %add, ptr %field13, align 8, !dbg !104
  %m14 = load ptr, ptr %m, align 8, !dbg !105
  %v.i6415 = ptrtoint ptr %m14 to i64, !dbg !105
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !105
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 0, !dbg !105
  store i64 2, ptr %field17, align 8, !dbg !105
  br label %merge7, !dbg !105

else6:                                            ; preds = %merge
  br label %merge7, !dbg !105

merge7:                                           ; preds = %else6, %then5
  %ifval18 = phi i64 [ 2, %then5 ], [ 0, %else6 ], !dbg !105
  ret void, !dbg !105
}

define i1 @rwlock_try_read(ptr %0) !dbg !106 {
entry:
  %rw = alloca ptr, align 8, !dbg !105
  store ptr %0, ptr %rw, align 8, !dbg !105
  %rw1 = load ptr, ptr %rw, align 8, !dbg !105
  %v.i64 = ptrtoint ptr %rw1 to i64, !dbg !105
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !105
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !105
  %state = load i64, ptr %field, align 8, !dbg !105
  %match.res = alloca i64, align 8, !dbg !105
  store i64 0, ptr %match.res, align 8, !dbg !105
  %tag = and i64 %state, 255, !dbg !105
  %match.cmp = icmp eq i64 %tag, 0, !dbg !105
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !105

match.end:                                        ; preds = %match.next12
  %match.val = load i64, ptr %match.res, align 8, !dbg !107
  %r.i1 = trunc i64 %match.val to i1, !dbg !107
  ret i1 %r.i1, !dbg !107

match.arm:                                        ; preds = %entry
  %rw2 = load ptr, ptr %rw, align 8, !dbg !108
  %v.i643 = ptrtoint ptr %rw2 to i64, !dbg !108
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !108
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !108
  store i64 1, ptr %field5, align 8, !dbg !108
  %rw6 = load ptr, ptr %rw, align 8, !dbg !109
  %v.i647 = ptrtoint ptr %rw6 to i64, !dbg !109
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !109
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !109
  store i64 1, ptr %field9, align 8, !dbg !109
  ret i1 true, !dbg !110

match.next:                                       ; preds = %entry
  %match.cmp11 = icmp eq i64 %tag, 1, !dbg !110
  br i1 %match.cmp11, label %match.arm10, label %match.next12, !dbg !110

match.arm10:                                      ; preds = %match.next
  %rw13 = load ptr, ptr %rw, align 8, !dbg !111
  %v.i6414 = ptrtoint ptr %rw13 to i64, !dbg !111
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !111
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 1, !dbg !111
  %reader_count = load i64, ptr %field16, align 8, !dbg !111
  %add = add i64 %reader_count, 1, !dbg !111
  %rw17 = load ptr, ptr %rw, align 8, !dbg !111
  %v.i6418 = ptrtoint ptr %rw17 to i64, !dbg !111
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !111
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 1, !dbg !111
  store i64 %add, ptr %field20, align 8, !dbg !111
  ret i1 true, !dbg !112

match.next12:                                     ; preds = %match.next
  %match.cmp22 = icmp eq i64 %tag, 2, !dbg !112
  br i1 %match.cmp22, label %match.arm21, label %match.end, !dbg !112

match.arm21:                                      ; preds = %match.next12
  ret i1 false, !dbg !107
}

define i1 @rwlock_try_write(ptr %0, i64 %1) !dbg !113 {
entry:
  %rw = alloca ptr, align 8, !dbg !107
  store ptr %0, ptr %rw, align 8, !dbg !107
  %thread_id = alloca i64, align 8, !dbg !107
  store i64 %1, ptr %thread_id, align 8, !dbg !107
  %rw1 = load ptr, ptr %rw, align 8, !dbg !107
  %v.i64 = ptrtoint ptr %rw1 to i64, !dbg !107
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !107
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !107
  %state = load i64, ptr %field, align 8, !dbg !107
  %match.res = alloca i64, align 8, !dbg !107
  store i64 0, ptr %match.res, align 8, !dbg !107
  %tag = and i64 %state, 255, !dbg !107
  %match.cmp = icmp eq i64 %tag, 0, !dbg !107
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !107

match.end:                                        ; preds = %match.next13
  %match.val = load i64, ptr %match.res, align 8, !dbg !114
  %r.i1 = trunc i64 %match.val to i1, !dbg !114
  ret i1 %r.i1, !dbg !114

match.arm:                                        ; preds = %entry
  %rw2 = load ptr, ptr %rw, align 8, !dbg !115
  %v.i643 = ptrtoint ptr %rw2 to i64, !dbg !115
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !115
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !115
  store i64 2, ptr %field5, align 8, !dbg !115
  %thread_id6 = load i64, ptr %thread_id, align 8, !dbg !116
  %rw7 = load ptr, ptr %rw, align 8, !dbg !116
  %v.i648 = ptrtoint ptr %rw7 to i64, !dbg !116
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !116
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !116
  store i64 %thread_id6, ptr %field10, align 8, !dbg !116
  ret i1 true, !dbg !117

match.next:                                       ; preds = %entry
  %match.cmp12 = icmp eq i64 %tag, 1, !dbg !117
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !117

match.arm11:                                      ; preds = %match.next
  %rw14 = load ptr, ptr %rw, align 8, !dbg !118
  %v.i6415 = ptrtoint ptr %rw14 to i64, !dbg !118
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !118
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 3, !dbg !118
  %write_wait_count = load i64, ptr %field17, align 8, !dbg !118
  %add = add i64 %write_wait_count, 1, !dbg !118
  %rw18 = load ptr, ptr %rw, align 8, !dbg !118
  %v.i6419 = ptrtoint ptr %rw18 to i64, !dbg !118
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !118
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 3, !dbg !118
  store i64 %add, ptr %field21, align 8, !dbg !118
  ret i1 false, !dbg !119

match.next13:                                     ; preds = %match.next
  %match.cmp23 = icmp eq i64 %tag, 2, !dbg !119
  br i1 %match.cmp23, label %match.arm22, label %match.end, !dbg !119

match.arm22:                                      ; preds = %match.next13
  %rw24 = load ptr, ptr %rw, align 8, !dbg !120
  %v.i6425 = ptrtoint ptr %rw24 to i64, !dbg !120
  %s.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !120
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 3, !dbg !120
  %write_wait_count28 = load i64, ptr %field27, align 8, !dbg !120
  %add29 = add i64 %write_wait_count28, 1, !dbg !120
  %rw30 = load ptr, ptr %rw, align 8, !dbg !120
  %v.i6431 = ptrtoint ptr %rw30 to i64, !dbg !120
  %s.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !120
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 3, !dbg !120
  store i64 %add29, ptr %field33, align 8, !dbg !120
  ret i1 false, !dbg !114
}

define i1 @rwlock_release_read(ptr %0) !dbg !121 {
entry:
  %rw = alloca ptr, align 8, !dbg !114
  store ptr %0, ptr %rw, align 8, !dbg !114
  %rw1 = load ptr, ptr %rw, align 8, !dbg !114
  %v.i64 = ptrtoint ptr %rw1 to i64, !dbg !114
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !114
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !114
  %state = load i64, ptr %field, align 8, !dbg !114
  %match.res = alloca i64, align 8, !dbg !114
  store i64 0, ptr %match.res, align 8, !dbg !114
  %tag = and i64 %state, 255, !dbg !114
  %match.cmp = icmp eq i64 %tag, 1, !dbg !114
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !114

match.end:                                        ; preds = %match.next32
  %match.val = load i64, ptr %match.res, align 8, !dbg !122
  %r.i1 = trunc i64 %match.val to i1, !dbg !122
  ret i1 %r.i1, !dbg !122

match.arm:                                        ; preds = %entry
  %rw2 = load ptr, ptr %rw, align 8, !dbg !114
  %v.i643 = ptrtoint ptr %rw2 to i64, !dbg !114
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !114
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !114
  %reader_count = load i64, ptr %field5, align 8, !dbg !114
  %eq = icmp eq i64 %reader_count, 0, !dbg !114
  %eq.i64 = zext i1 %eq to i64, !dbg !114
  %cond = trunc i64 %eq.i64 to i1, !dbg !114
  br i1 %cond, label %then, label %else, !dbg !114

match.next:                                       ; preds = %entry
  %match.cmp31 = icmp eq i64 %tag, 0, !dbg !123
  br i1 %match.cmp31, label %match.arm30, label %match.next32, !dbg !123

then:                                             ; preds = %match.arm
  ret i1 false, !dbg !124

else:                                             ; preds = %match.arm
  br label %merge, !dbg !124

merge:                                            ; preds = %else
  %rw6 = load ptr, ptr %rw, align 8, !dbg !125
  %v.i647 = ptrtoint ptr %rw6 to i64, !dbg !125
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !125
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !125
  %reader_count10 = load i64, ptr %field9, align 8, !dbg !125
  %sub = sub i64 %reader_count10, 1, !dbg !125
  %rw11 = load ptr, ptr %rw, align 8, !dbg !125
  %v.i6412 = ptrtoint ptr %rw11 to i64, !dbg !125
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !125
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !125
  store i64 %sub, ptr %field14, align 8, !dbg !125
  %rw15 = load ptr, ptr %rw, align 8, !dbg !125
  %v.i6416 = ptrtoint ptr %rw15 to i64, !dbg !125
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !125
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 1, !dbg !125
  %reader_count19 = load i64, ptr %field18, align 8, !dbg !125
  %eq20 = icmp eq i64 %reader_count19, 0, !dbg !125
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !125
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !125
  br i1 %cond22, label %then23, label %else24, !dbg !125

then23:                                           ; preds = %merge
  %rw26 = load ptr, ptr %rw, align 8, !dbg !126
  %v.i6427 = ptrtoint ptr %rw26 to i64, !dbg !126
  %s.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !126
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 0, !dbg !126
  store i64 0, ptr %field29, align 8, !dbg !126
  br label %merge25, !dbg !126

else24:                                           ; preds = %merge
  br label %merge25, !dbg !126

merge25:                                          ; preds = %else24, %then23
  %ifval = phi i64 [ 0, %then23 ], [ 0, %else24 ], !dbg !126
  ret i1 true, !dbg !123

match.arm30:                                      ; preds = %match.next
  ret i1 false, !dbg !127

match.next32:                                     ; preds = %match.next
  %match.cmp34 = icmp eq i64 %tag, 2, !dbg !127
  br i1 %match.cmp34, label %match.arm33, label %match.end, !dbg !127

match.arm33:                                      ; preds = %match.next32
  ret i1 false, !dbg !122
}

define i1 @rwlock_release_write(ptr %0, i64 %1) !dbg !128 {
entry:
  %rw = alloca ptr, align 8, !dbg !122
  store ptr %0, ptr %rw, align 8, !dbg !122
  %thread_id = alloca i64, align 8, !dbg !122
  store i64 %1, ptr %thread_id, align 8, !dbg !122
  %rw1 = load ptr, ptr %rw, align 8, !dbg !122
  %v.i64 = ptrtoint ptr %rw1 to i64, !dbg !122
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !122
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !122
  %state = load i64, ptr %field, align 8, !dbg !122
  %match.res = alloca i64, align 8, !dbg !122
  store i64 0, ptr %match.res, align 8, !dbg !122
  %tag = and i64 %state, 255, !dbg !122
  %match.cmp = icmp eq i64 %tag, 2, !dbg !122
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !122

match.end:                                        ; preds = %match.next34
  %match.val = load i64, ptr %match.res, align 8, !dbg !129
  %r.i1 = trunc i64 %match.val to i1, !dbg !129
  ret i1 %r.i1, !dbg !129

match.arm:                                        ; preds = %entry
  %rw2 = load ptr, ptr %rw, align 8, !dbg !122
  %v.i643 = ptrtoint ptr %rw2 to i64, !dbg !122
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !122
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !122
  %writer_thread = load i64, ptr %field5, align 8, !dbg !122
  %thread_id6 = load i64, ptr %thread_id, align 8, !dbg !122
  %ne = icmp ne i64 %writer_thread, %thread_id6, !dbg !122
  %ne.i64 = zext i1 %ne to i64, !dbg !122
  %cond = trunc i64 %ne.i64 to i1, !dbg !122
  br i1 %cond, label %then, label %else, !dbg !122

match.next:                                       ; preds = %entry
  %match.cmp33 = icmp eq i64 %tag, 0, !dbg !130
  br i1 %match.cmp33, label %match.arm32, label %match.next34, !dbg !130

then:                                             ; preds = %match.arm
  ret i1 false, !dbg !131

else:                                             ; preds = %match.arm
  br label %merge, !dbg !131

merge:                                            ; preds = %else
  %rw7 = load ptr, ptr %rw, align 8, !dbg !132
  %v.i648 = ptrtoint ptr %rw7 to i64, !dbg !132
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !132
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !132
  store i64 0, ptr %field10, align 8, !dbg !132
  %rw11 = load ptr, ptr %rw, align 8, !dbg !133
  %v.i6412 = ptrtoint ptr %rw11 to i64, !dbg !133
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !133
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 0, !dbg !133
  store i64 0, ptr %field14, align 8, !dbg !133
  %rw15 = load ptr, ptr %rw, align 8, !dbg !133
  %v.i6416 = ptrtoint ptr %rw15 to i64, !dbg !133
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !133
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 3, !dbg !133
  %write_wait_count = load i64, ptr %field18, align 8, !dbg !133
  %gt = icmp sgt i64 %write_wait_count, 0, !dbg !133
  %gt.i64 = zext i1 %gt to i64, !dbg !133
  %cond19 = trunc i64 %gt.i64 to i1, !dbg !133
  br i1 %cond19, label %then20, label %else21, !dbg !133

then20:                                           ; preds = %merge
  %rw23 = load ptr, ptr %rw, align 8, !dbg !134
  %v.i6424 = ptrtoint ptr %rw23 to i64, !dbg !134
  %s.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !134
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 3, !dbg !134
  %write_wait_count27 = load i64, ptr %field26, align 8, !dbg !134
  %sub = sub i64 %write_wait_count27, 1, !dbg !134
  %rw28 = load ptr, ptr %rw, align 8, !dbg !134
  %v.i6429 = ptrtoint ptr %rw28 to i64, !dbg !134
  %s.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !134
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 3, !dbg !134
  store i64 %sub, ptr %field31, align 8, !dbg !134
  br label %merge22, !dbg !134

else21:                                           ; preds = %merge
  br label %merge22, !dbg !134

merge22:                                          ; preds = %else21, %then20
  %ifval = phi i64 [ %sub, %then20 ], [ 0, %else21 ], !dbg !134
  ret i1 true, !dbg !130

match.arm32:                                      ; preds = %match.next
  ret i1 false, !dbg !135

match.next34:                                     ; preds = %match.next
  %match.cmp36 = icmp eq i64 %tag, 1, !dbg !135
  br i1 %match.cmp36, label %match.arm35, label %match.end, !dbg !135

match.arm35:                                      ; preds = %match.next34
  ret i1 false, !dbg !129
}

define i64 @rwlock_reader_count(ptr %0) !dbg !136 {
entry:
  %rw = alloca ptr, align 8, !dbg !129
  store ptr %0, ptr %rw, align 8, !dbg !129
  %rw1 = load ptr, ptr %rw, align 8, !dbg !137
  %v.i64 = ptrtoint ptr %rw1 to i64, !dbg !137
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !137
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !137
  %reader_count = load i64, ptr %field, align 8, !dbg !137
  ret i64 %reader_count, !dbg !137
}

define i1 @rwlock_is_write_locked(ptr %0) !dbg !138 {
entry:
  %rw = alloca ptr, align 8, !dbg !137
  store ptr %0, ptr %rw, align 8, !dbg !137
  %rw1 = load ptr, ptr %rw, align 8, !dbg !137
  %v.i64 = ptrtoint ptr %rw1 to i64, !dbg !137
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !137
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !137
  %state = load i64, ptr %field, align 8, !dbg !137
  %match.res = alloca i64, align 8, !dbg !137
  store i64 0, ptr %match.res, align 8, !dbg !137
  %tag = and i64 %state, 255, !dbg !137
  %match.cmp = icmp eq i64 %tag, 2, !dbg !137
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !137

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !139
  %r.i1 = trunc i64 %match.val to i1, !dbg !139
  ret i1 %r.i1, !dbg !139

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !140

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 0, !dbg !140
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !140

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !141

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 1, !dbg !141
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !141

match.arm5:                                       ; preds = %match.next4
  ret i1 false, !dbg !139
}

define i1 @semaphore_try_acquire(ptr %0) !dbg !142 {
entry:
  %sem = alloca ptr, align 8, !dbg !139
  store ptr %0, ptr %sem, align 8, !dbg !139
  %sem1 = load ptr, ptr %sem, align 8, !dbg !139
  %v.i64 = ptrtoint ptr %sem1 to i64, !dbg !139
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !139
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !139
  %permits = load i64, ptr %field, align 8, !dbg !139
  %eq = icmp eq i64 %permits, 0, !dbg !139
  %eq.i64 = zext i1 %eq to i64, !dbg !139
  %cond = trunc i64 %eq.i64 to i1, !dbg !139
  br i1 %cond, label %then, label %else, !dbg !139

then:                                             ; preds = %entry
  %sem2 = load ptr, ptr %sem, align 8, !dbg !143
  %v.i643 = ptrtoint ptr %sem2 to i64, !dbg !143
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !143
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !143
  %waiters = load i64, ptr %field5, align 8, !dbg !143
  %add = add i64 %waiters, 1, !dbg !143
  %sem6 = load ptr, ptr %sem, align 8, !dbg !143
  %v.i647 = ptrtoint ptr %sem6 to i64, !dbg !143
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !143
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !143
  store i64 %add, ptr %field9, align 8, !dbg !143
  ret i1 false, !dbg !144

else:                                             ; preds = %entry
  br label %merge, !dbg !144

merge:                                            ; preds = %else
  %sem10 = load ptr, ptr %sem, align 8, !dbg !145
  %v.i6411 = ptrtoint ptr %sem10 to i64, !dbg !145
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !145
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !145
  %permits14 = load i64, ptr %field13, align 8, !dbg !145
  %sub = sub i64 %permits14, 1, !dbg !145
  %sem15 = load ptr, ptr %sem, align 8, !dbg !145
  %v.i6416 = ptrtoint ptr %sem15 to i64, !dbg !145
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !145
  %field18 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 0, !dbg !145
  store i64 %sub, ptr %field18, align 8, !dbg !145
  ret i1 true, !dbg !146
}

define i1 @semaphore_release(ptr %0) !dbg !147 {
entry:
  %sem = alloca ptr, align 8, !dbg !146
  store ptr %0, ptr %sem, align 8, !dbg !146
  %sem1 = load ptr, ptr %sem, align 8, !dbg !146
  %v.i64 = ptrtoint ptr %sem1 to i64, !dbg !146
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !146
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !146
  %permits = load i64, ptr %field, align 8, !dbg !146
  %sem2 = load ptr, ptr %sem, align 8, !dbg !146
  %v.i643 = ptrtoint ptr %sem2 to i64, !dbg !146
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !146
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !146
  %max_permits = load i64, ptr %field5, align 8, !dbg !146
  %ge = icmp sge i64 %permits, %max_permits, !dbg !146
  %ge.i64 = zext i1 %ge to i64, !dbg !146
  %cond = trunc i64 %ge.i64 to i1, !dbg !146
  br i1 %cond, label %then, label %else, !dbg !146

then:                                             ; preds = %entry
  ret i1 false, !dbg !148

else:                                             ; preds = %entry
  br label %merge, !dbg !148

merge:                                            ; preds = %else
  %sem6 = load ptr, ptr %sem, align 8, !dbg !149
  %v.i647 = ptrtoint ptr %sem6 to i64, !dbg !149
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !149
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !149
  %permits10 = load i64, ptr %field9, align 8, !dbg !149
  %add = add i64 %permits10, 1, !dbg !149
  %sem11 = load ptr, ptr %sem, align 8, !dbg !149
  %v.i6412 = ptrtoint ptr %sem11 to i64, !dbg !149
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !149
  %field14 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 0, !dbg !149
  store i64 %add, ptr %field14, align 8, !dbg !149
  %sem15 = load ptr, ptr %sem, align 8, !dbg !149
  %v.i6416 = ptrtoint ptr %sem15 to i64, !dbg !149
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !149
  %field18 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 2, !dbg !149
  %waiters = load i64, ptr %field18, align 8, !dbg !149
  %gt = icmp sgt i64 %waiters, 0, !dbg !149
  %gt.i64 = zext i1 %gt to i64, !dbg !149
  %cond19 = trunc i64 %gt.i64 to i1, !dbg !149
  br i1 %cond19, label %then20, label %else21, !dbg !149

then20:                                           ; preds = %merge
  %sem23 = load ptr, ptr %sem, align 8, !dbg !150
  %v.i6424 = ptrtoint ptr %sem23 to i64, !dbg !150
  %s.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !150
  %field26 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 2, !dbg !150
  %waiters27 = load i64, ptr %field26, align 8, !dbg !150
  %sub = sub i64 %waiters27, 1, !dbg !150
  %sem28 = load ptr, ptr %sem, align 8, !dbg !150
  %v.i6429 = ptrtoint ptr %sem28 to i64, !dbg !150
  %s.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !150
  %field31 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 2, !dbg !150
  store i64 %sub, ptr %field31, align 8, !dbg !150
  br label %merge22, !dbg !150

else21:                                           ; preds = %merge
  br label %merge22, !dbg !150

merge22:                                          ; preds = %else21, %then20
  %ifval = phi i64 [ %sub, %then20 ], [ 0, %else21 ], !dbg !150
  ret i1 true, !dbg !151
}

define i64 @semaphore_available(ptr %0) !dbg !152 {
entry:
  %sem = alloca ptr, align 8, !dbg !151
  store ptr %0, ptr %sem, align 8, !dbg !151
  %sem1 = load ptr, ptr %sem, align 8, !dbg !153
  %v.i64 = ptrtoint ptr %sem1 to i64, !dbg !153
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !153
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !153
  %permits = load i64, ptr %field, align 8, !dbg !153
  ret i64 %permits, !dbg !153
}

define i1 @semaphore_acquire(ptr %0) !dbg !154 {
entry:
  %sem = alloca ptr, align 8, !dbg !153
  store ptr %0, ptr %sem, align 8, !dbg !153
  %sem1 = load ptr, ptr %sem, align 8, !dbg !153
  %v.i64 = ptrtoint ptr %sem1 to i64, !dbg !153
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !153
  %call = call i1 @semaphore_try_acquire(ptr %a.ptr), !dbg !153
  %p.nat = zext i1 %call to i64, !dbg !153
  %cond = trunc i64 %p.nat to i1, !dbg !153
  br i1 %cond, label %then, label %else, !dbg !153

then:                                             ; preds = %entry
  ret i1 true, !dbg !155

else:                                             ; preds = %entry
  br label %merge, !dbg !155

merge:                                            ; preds = %else
  %sem2 = load ptr, ptr %sem, align 8, !dbg !156
  %v.i643 = ptrtoint ptr %sem2 to i64, !dbg !156
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !156
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !156
  %waiters = load i64, ptr %field, align 8, !dbg !156
  %add = add i64 %waiters, 1, !dbg !156
  %sem4 = load ptr, ptr %sem, align 8, !dbg !156
  %v.i645 = ptrtoint ptr %sem4 to i64, !dbg !156
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !156
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !156
  store i64 %add, ptr %field7, align 8, !dbg !156
  ret i1 false, !dbg !157
}

define i1 @barrier_arrive(ptr %0) !dbg !158 {
entry:
  %b = alloca ptr, align 8, !dbg !157
  store ptr %0, ptr %b, align 8, !dbg !157
  %b1 = load ptr, ptr %b, align 8, !dbg !159
  %v.i64 = ptrtoint ptr %b1 to i64, !dbg !159
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !159
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !159
  %count = load i64, ptr %field, align 8, !dbg !159
  %add = add i64 %count, 1, !dbg !159
  %b2 = load ptr, ptr %b, align 8, !dbg !159
  %v.i643 = ptrtoint ptr %b2 to i64, !dbg !159
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !159
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !159
  store i64 %add, ptr %field5, align 8, !dbg !159
  %b6 = load ptr, ptr %b, align 8, !dbg !159
  %v.i647 = ptrtoint ptr %b6 to i64, !dbg !159
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !159
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !159
  %count10 = load i64, ptr %field9, align 8, !dbg !159
  %b11 = load ptr, ptr %b, align 8, !dbg !159
  %v.i6412 = ptrtoint ptr %b11 to i64, !dbg !159
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !159
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 0, !dbg !159
  %threshold = load i64, ptr %field14, align 8, !dbg !159
  %ge = icmp sge i64 %count10, %threshold, !dbg !159
  %ge.i64 = zext i1 %ge to i64, !dbg !159
  %cond = trunc i64 %ge.i64 to i1, !dbg !159
  br i1 %cond, label %then, label %else, !dbg !159

then:                                             ; preds = %entry
  %b15 = load ptr, ptr %b, align 8, !dbg !160
  %v.i6416 = ptrtoint ptr %b15 to i64, !dbg !160
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !160
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 2, !dbg !160
  %generation = load i64, ptr %field18, align 8, !dbg !160
  %add19 = add i64 %generation, 1, !dbg !160
  %b20 = load ptr, ptr %b, align 8, !dbg !160
  %v.i6421 = ptrtoint ptr %b20 to i64, !dbg !160
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !160
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 2, !dbg !160
  store i64 %add19, ptr %field23, align 8, !dbg !160
  %b24 = load ptr, ptr %b, align 8, !dbg !161
  %v.i6425 = ptrtoint ptr %b24 to i64, !dbg !161
  %s.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !161
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 1, !dbg !161
  store i64 0, ptr %field27, align 8, !dbg !161
  %b28 = load ptr, ptr %b, align 8, !dbg !162
  %v.i6429 = ptrtoint ptr %b28 to i64, !dbg !162
  %s.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !162
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 3, !dbg !162
  store i64 0, ptr %field31, align 8, !dbg !162
  ret i1 true, !dbg !163

else:                                             ; preds = %entry
  br label %merge, !dbg !163

merge:                                            ; preds = %else
  ret i1 false, !dbg !164
}

define void @barrier_reset(ptr %0) !dbg !165 {
entry:
  %b = alloca ptr, align 8, !dbg !164
  store ptr %0, ptr %b, align 8, !dbg !164
  %b1 = load ptr, ptr %b, align 8, !dbg !166
  %v.i64 = ptrtoint ptr %b1 to i64, !dbg !166
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !166
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !166
  store i64 0, ptr %field, align 8, !dbg !166
  %b2 = load ptr, ptr %b, align 8, !dbg !167
  %v.i643 = ptrtoint ptr %b2 to i64, !dbg !167
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !167
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !167
  store i64 0, ptr %field5, align 8, !dbg !167
  ret void, !dbg !167
}

define i64 @barrier_waiting_count(ptr %0) !dbg !168 {
entry:
  %b = alloca ptr, align 8, !dbg !167
  store ptr %0, ptr %b, align 8, !dbg !167
  %b1 = load ptr, ptr %b, align 8, !dbg !169
  %v.i64 = ptrtoint ptr %b1 to i64, !dbg !169
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !169
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !169
  %count = load i64, ptr %field, align 8, !dbg !169
  ret i64 %count, !dbg !169
}

define i1 @barrier_wait(ptr %0) !dbg !170 {
entry:
  %b = alloca ptr, align 8, !dbg !169
  store ptr %0, ptr %b, align 8, !dbg !169
  %b1 = load ptr, ptr %b, align 8, !dbg !171
  %v.i64 = ptrtoint ptr %b1 to i64, !dbg !171
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !171
  %call = call i1 @barrier_arrive(ptr %a.ptr), !dbg !171
  %p.nat = zext i1 %call to i64, !dbg !171
  %r.i1 = trunc i64 %p.nat to i1, !dbg !171
  ret i1 %r.i1, !dbg !171
}

define i1 @once_is_complete(ptr %0) !dbg !172 {
entry:
  %o = alloca ptr, align 8, !dbg !171
  store ptr %0, ptr %o, align 8, !dbg !171
  %o1 = load ptr, ptr %o, align 8, !dbg !171
  %v.i64 = ptrtoint ptr %o1 to i64, !dbg !171
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !171
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !171
  %state = load i64, ptr %field, align 8, !dbg !171
  %match.res = alloca i64, align 8, !dbg !171
  store i64 0, ptr %match.res, align 8, !dbg !171
  %tag = and i64 %state, 255, !dbg !171
  %match.cmp = icmp eq i64 %tag, 2, !dbg !171
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !171

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !173
  %r.i1 = trunc i64 %match.val to i1, !dbg !173
  ret i1 %r.i1, !dbg !173

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !174

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 0, !dbg !174
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !174

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !175

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 1, !dbg !175
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !175

match.arm5:                                       ; preds = %match.next4
  ret i1 false, !dbg !173
}

define i1 @once_set(ptr %0, i64 %1) !dbg !176 {
entry:
  %o = alloca ptr, align 8, !dbg !173
  store ptr %0, ptr %o, align 8, !dbg !173
  %value = alloca i64, align 8, !dbg !173
  store i64 %1, ptr %value, align 8, !dbg !173
  %o1 = load ptr, ptr %o, align 8, !dbg !173
  %v.i64 = ptrtoint ptr %o1 to i64, !dbg !173
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !173
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !173
  %state = load i64, ptr %field, align 8, !dbg !173
  %match.res = alloca i64, align 8, !dbg !173
  store i64 0, ptr %match.res, align 8, !dbg !173
  %tag = and i64 %state, 255, !dbg !173
  %match.cmp = icmp eq i64 %tag, 0, !dbg !173
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !173

match.end:                                        ; preds = %match.next17
  %match.val = load i64, ptr %match.res, align 8, !dbg !177
  %r.i1 = trunc i64 %match.val to i1, !dbg !177
  ret i1 %r.i1, !dbg !177

match.arm:                                        ; preds = %entry
  %o2 = load ptr, ptr %o, align 8, !dbg !178
  %v.i643 = ptrtoint ptr %o2 to i64, !dbg !178
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !178
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !178
  store i64 1, ptr %field5, align 8, !dbg !178
  %value6 = load i64, ptr %value, align 8, !dbg !179
  %o7 = load ptr, ptr %o, align 8, !dbg !179
  %v.i648 = ptrtoint ptr %o7 to i64, !dbg !179
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !179
  %field10 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !179
  store i64 %value6, ptr %field10, align 8, !dbg !179
  %o11 = load ptr, ptr %o, align 8, !dbg !180
  %v.i6412 = ptrtoint ptr %o11 to i64, !dbg !180
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !180
  %field14 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr13, i32 0, i32 0, !dbg !180
  store i64 2, ptr %field14, align 8, !dbg !180
  ret i1 true, !dbg !181

match.next:                                       ; preds = %entry
  %match.cmp16 = icmp eq i64 %tag, 1, !dbg !181
  br i1 %match.cmp16, label %match.arm15, label %match.next17, !dbg !181

match.arm15:                                      ; preds = %match.next
  ret i1 false, !dbg !182

match.next17:                                     ; preds = %match.next
  %match.cmp19 = icmp eq i64 %tag, 2, !dbg !182
  br i1 %match.cmp19, label %match.arm18, label %match.end, !dbg !182

match.arm18:                                      ; preds = %match.next17
  ret i1 false, !dbg !177
}

define i64 @once_get(ptr %0) !dbg !183 {
entry:
  %o = alloca ptr, align 8, !dbg !177
  store ptr %0, ptr %o, align 8, !dbg !177
  %o1 = load ptr, ptr %o, align 8, !dbg !184
  %v.i64 = ptrtoint ptr %o1 to i64, !dbg !184
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !184
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !184
  %value = load i64, ptr %field, align 8, !dbg !184
  ret i64 %value, !dbg !184
}

define ptr @memory_ordering_name(i64 %0) !dbg !185 {
entry:
  %order = alloca i64, align 8, !dbg !184
  store i64 %0, ptr %order, align 8, !dbg !184
  %order1 = load i64, ptr %order, align 8, !dbg !184
  %match.res = alloca i64, align 8, !dbg !184
  store i64 0, ptr %match.res, align 8, !dbg !184
  %tag = and i64 %order1, 255, !dbg !184
  %match.cmp = icmp eq i64 %tag, 0, !dbg !184
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !184

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !186
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !186
  ret ptr %ret.ptr, !dbg !186

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !187

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !187
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !187

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !188

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !188
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !188

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !189

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !189
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !189

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !190

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !190
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !190

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !186
}

define ptr @mutex_state_name(i64 %0) !dbg !191 {
entry:
  %state = alloca i64, align 8, !dbg !186
  store i64 %0, ptr %state, align 8, !dbg !186
  %state1 = load i64, ptr %state, align 8, !dbg !186
  %match.res = alloca i64, align 8, !dbg !186
  store i64 0, ptr %match.res, align 8, !dbg !186
  %tag = and i64 %state1, 255, !dbg !186
  %match.cmp = icmp eq i64 %tag, 0, !dbg !186
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !186

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !192
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !192
  ret ptr %ret.ptr, !dbg !192

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !193

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !193
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !193

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !194

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !194
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !194

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !192
}

define ptr @rwlock_state_name(i64 %0) !dbg !195 {
entry:
  %state = alloca i64, align 8, !dbg !192
  store i64 %0, ptr %state, align 8, !dbg !192
  %state1 = load i64, ptr %state, align 8, !dbg !192
  %match.res = alloca i64, align 8, !dbg !192
  store i64 0, ptr %match.res, align 8, !dbg !192
  %tag = and i64 %state1, 255, !dbg !192
  %match.cmp = icmp eq i64 %tag, 0, !dbg !192
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !192

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !196
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !196
  ret ptr %ret.ptr, !dbg !196

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !197

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !197
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !197

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !198

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !198
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !198

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !196
}

define ptr @barrier_state_name(i64 %0) !dbg !199 {
entry:
  %state = alloca i64, align 8, !dbg !196
  store i64 %0, ptr %state, align 8, !dbg !196
  %state1 = load i64, ptr %state, align 8, !dbg !196
  %match.res = alloca i64, align 8, !dbg !196
  store i64 0, ptr %match.res, align 8, !dbg !196
  %tag = and i64 %state1, 255, !dbg !196
  %match.cmp = icmp eq i64 %tag, 0, !dbg !196
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !196

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !200
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !200
  ret ptr %ret.ptr, !dbg !200

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !201

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !201
  br i1 %match.cmp3, label %match.arm2, label %match.end, !dbg !201

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !200
}

define ptr @once_state_name(i64 %0) !dbg !202 {
entry:
  %state = alloca i64, align 8, !dbg !200
  store i64 %0, ptr %state, align 8, !dbg !200
  %state1 = load i64, ptr %state, align 8, !dbg !200
  %match.res = alloca i64, align 8, !dbg !200
  store i64 0, ptr %match.res, align 8, !dbg !200
  %tag = and i64 %state1, 255, !dbg !200
  %match.cmp = icmp eq i64 %tag, 0, !dbg !200
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !200

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !203
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !203
  ret ptr %ret.ptr, !dbg !203

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !204

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !204
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !204

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !205

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !205
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !205

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !203
}

define ptr @mutex_summary(ptr %0) !dbg !206 {
entry:
  %m = alloca ptr, align 8, !dbg !203
  store ptr %0, ptr %m, align 8, !dbg !203
  %m1 = load ptr, ptr %m, align 8, !dbg !209
  %v.i64 = ptrtoint ptr %m1 to i64, !dbg !209
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !209
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !209
  %state = load i64, ptr %field, align 8, !dbg !209
  %a.ptr = inttoptr i64 %state to ptr, !dbg !209
  %call = call ptr @mutex_state_name(ptr %a.ptr), !dbg !209
  %r.nat = ptrtoint ptr %call to i64, !dbg !209
  %sname = alloca i64, align 8, !dbg !209
  store i64 %r.nat, ptr %sname, align 8, !dbg !209
    #dbg_declare(ptr %sname, !208, !DIExpression(), !210)
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 %r.nat), !dbg !211
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !211
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !211
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !211
  %m4 = load ptr, ptr %m, align 8, !dbg !211
  %field5 = call i64 @Mutex.__field_get_owner_thread(ptr %m4), !dbg !211
  %istr = call ptr @__vela_i64_to_string(i64 %field5), !dbg !211
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !211
  %concat6 = call ptr @__vela_string_concat(i64 %concat.i643, i64 %istr.i64), !dbg !211
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !211
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i647, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !211
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !211
  %m10 = load ptr, ptr %m, align 8, !dbg !211
  %field11 = call i64 @Mutex.__field_get_wait_count(ptr %m10), !dbg !211
  %istr12 = call ptr @__vela_i64_to_string(i64 %field11), !dbg !211
  %istr.i6413 = ptrtoint ptr %istr12 to i64, !dbg !211
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i649, i64 %istr.i6413), !dbg !211
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !211
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !211
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !211
  %m18 = load ptr, ptr %m, align 8, !dbg !211
  %field19 = call i64 @Mutex.__field_get_lock_count(ptr %m18), !dbg !211
  %istr20 = call ptr @__vela_i64_to_string(i64 %field19), !dbg !211
  %istr.i6421 = ptrtoint ptr %istr20 to i64, !dbg !211
  %concat22 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 %istr.i6421), !dbg !211
  %concat.i6423 = ptrtoint ptr %concat22 to i64, !dbg !211
  %concat24 = call ptr @__vela_string_concat(i64 %concat.i6423, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !211
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !211
  %ret.ptr = inttoptr i64 %concat.i6425 to ptr, !dbg !211
  ret ptr %ret.ptr, !dbg !211
}

declare ptr @__vela_string_concat(ptr, ptr)

declare ptr @__vela_i64_to_string(i64)

define ptr @rwlock_summary(ptr %0) !dbg !212 {
entry:
  %rw = alloca ptr, align 8, !dbg !211
  store ptr %0, ptr %rw, align 8, !dbg !211
  %rw1 = load ptr, ptr %rw, align 8, !dbg !215
  %v.i64 = ptrtoint ptr %rw1 to i64, !dbg !215
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !215
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !215
  %state = load i64, ptr %field, align 8, !dbg !215
  %a.ptr = inttoptr i64 %state to ptr, !dbg !215
  %call = call ptr @rwlock_state_name(ptr %a.ptr), !dbg !215
  %r.nat = ptrtoint ptr %call to i64, !dbg !215
  %sname = alloca i64, align 8, !dbg !215
  store i64 %r.nat, ptr %sname, align 8, !dbg !215
    #dbg_declare(ptr %sname, !214, !DIExpression(), !216)
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 %r.nat), !dbg !217
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !217
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !217
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !217
  %rw4 = load ptr, ptr %rw, align 8, !dbg !217
  %field5 = call i64 @RwLock.__field_get_reader_count(ptr %rw4), !dbg !217
  %istr = call ptr @__vela_i64_to_string(i64 %field5), !dbg !217
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !217
  %concat6 = call ptr @__vela_string_concat(i64 %concat.i643, i64 %istr.i64), !dbg !217
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !217
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i647, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !217
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !217
  %rw10 = load ptr, ptr %rw, align 8, !dbg !217
  %field11 = call i64 @RwLock.__field_get_writer_thread(ptr %rw10), !dbg !217
  %istr12 = call ptr @__vela_i64_to_string(i64 %field11), !dbg !217
  %istr.i6413 = ptrtoint ptr %istr12 to i64, !dbg !217
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i649, i64 %istr.i6413), !dbg !217
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !217
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !217
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !217
  %rw18 = load ptr, ptr %rw, align 8, !dbg !217
  %field19 = call i64 @RwLock.__field_get_write_wait_count(ptr %rw18), !dbg !217
  %istr20 = call ptr @__vela_i64_to_string(i64 %field19), !dbg !217
  %istr.i6421 = ptrtoint ptr %istr20 to i64, !dbg !217
  %concat22 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 %istr.i6421), !dbg !217
  %concat.i6423 = ptrtoint ptr %concat22 to i64, !dbg !217
  %concat24 = call ptr @__vela_string_concat(i64 %concat.i6423, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !217
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !217
  %ret.ptr = inttoptr i64 %concat.i6425 to ptr, !dbg !217
  ret ptr %ret.ptr, !dbg !217
}

define ptr @semaphore_summary(ptr %0) !dbg !218 {
entry:
  %sem = alloca ptr, align 8, !dbg !217
  store ptr %0, ptr %sem, align 8, !dbg !217
  %sem1 = load ptr, ptr %sem, align 8, !dbg !219
  %field = call i64 @Semaphore.__field_get_permits(ptr %sem1), !dbg !219
  %istr = call ptr @__vela_i64_to_string(i64 %field), !dbg !219
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !219
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !219
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !219
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !219
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !219
  %sem4 = load ptr, ptr %sem, align 8, !dbg !219
  %field5 = call i64 @Semaphore.__field_get_max_permits(ptr %sem4), !dbg !219
  %istr6 = call ptr @__vela_i64_to_string(i64 %field5), !dbg !219
  %istr.i647 = ptrtoint ptr %istr6 to i64, !dbg !219
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i643, i64 %istr.i647), !dbg !219
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !219
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i649, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !219
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !219
  %sem12 = load ptr, ptr %sem, align 8, !dbg !219
  %field13 = call i64 @Semaphore.__field_get_waiters(ptr %sem12), !dbg !219
  %istr14 = call ptr @__vela_i64_to_string(i64 %field13), !dbg !219
  %istr.i6415 = ptrtoint ptr %istr14 to i64, !dbg !219
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 %istr.i6415), !dbg !219
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !219
  %concat18 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !219
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !219
  %ret.ptr = inttoptr i64 %concat.i6419 to ptr, !dbg !219
  ret ptr %ret.ptr, !dbg !219
}

define ptr @barrier_summary(ptr %0) !dbg !220 {
entry:
  %b = alloca ptr, align 8, !dbg !219
  store ptr %0, ptr %b, align 8, !dbg !219
  %b1 = load ptr, ptr %b, align 8, !dbg !223
  %v.i64 = ptrtoint ptr %b1 to i64, !dbg !223
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !223
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !223
  %state = load i64, ptr %field, align 8, !dbg !223
  %a.ptr = inttoptr i64 %state to ptr, !dbg !223
  %call = call ptr @barrier_state_name(ptr %a.ptr), !dbg !223
  %r.nat = ptrtoint ptr %call to i64, !dbg !223
  %sname = alloca i64, align 8, !dbg !223
  store i64 %r.nat, ptr %sname, align 8, !dbg !223
    #dbg_declare(ptr %sname, !222, !DIExpression(), !224)
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), i64 %r.nat), !dbg !225
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !225
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !225
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !225
  %b4 = load ptr, ptr %b, align 8, !dbg !225
  %field5 = call i64 @Barrier.__field_get_count(ptr %b4), !dbg !225
  %istr = call ptr @__vela_i64_to_string(i64 %field5), !dbg !225
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !225
  %concat6 = call ptr @__vela_string_concat(i64 %concat.i643, i64 %istr.i64), !dbg !225
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !225
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i647, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !225
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !225
  %b10 = load ptr, ptr %b, align 8, !dbg !225
  %field11 = call i64 @Barrier.__field_get_threshold(ptr %b10), !dbg !225
  %istr12 = call ptr @__vela_i64_to_string(i64 %field11), !dbg !225
  %istr.i6413 = ptrtoint ptr %istr12 to i64, !dbg !225
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i649, i64 %istr.i6413), !dbg !225
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !225
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !225
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !225
  %b18 = load ptr, ptr %b, align 8, !dbg !225
  %field19 = call i64 @Barrier.__field_get_generation(ptr %b18), !dbg !225
  %istr20 = call ptr @__vela_i64_to_string(i64 %field19), !dbg !225
  %istr.i6421 = ptrtoint ptr %istr20 to i64, !dbg !225
  %concat22 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 %istr.i6421), !dbg !225
  %concat.i6423 = ptrtoint ptr %concat22 to i64, !dbg !225
  %concat24 = call ptr @__vela_string_concat(i64 %concat.i6423, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !225
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !225
  %ret.ptr = inttoptr i64 %concat.i6425 to ptr, !dbg !225
  ret ptr %ret.ptr, !dbg !225
}

define ptr @once_summary(ptr %0) !dbg !226 {
entry:
  %o = alloca ptr, align 8, !dbg !225
  store ptr %0, ptr %o, align 8, !dbg !225
  %o1 = load ptr, ptr %o, align 8, !dbg !229
  %v.i64 = ptrtoint ptr %o1 to i64, !dbg !229
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !229
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !229
  %state = load i64, ptr %field, align 8, !dbg !229
  %a.ptr = inttoptr i64 %state to ptr, !dbg !229
  %call = call ptr @once_state_name(ptr %a.ptr), !dbg !229
  %r.nat = ptrtoint ptr %call to i64, !dbg !229
  %sname = alloca i64, align 8, !dbg !229
  store i64 %r.nat, ptr %sname, align 8, !dbg !229
    #dbg_declare(ptr %sname, !228, !DIExpression(), !230)
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), i64 %r.nat), !dbg !231
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !231
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !231
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !231
  %o4 = load ptr, ptr %o, align 8, !dbg !231
  %field5 = call i64 @Once.__field_get_value(ptr %o4), !dbg !231
  %concat6 = call ptr @__vela_string_concat(i64 %concat.i643, i64 %field5), !dbg !231
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !231
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i647, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !231
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !231
  %ret.ptr = inttoptr i64 %concat.i649 to ptr, !dbg !231
  ret ptr %ret.ptr, !dbg !231
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/sync/sync.vl", directory: ".")
!2 = distinct !DISubprogram(name: "new_atomic_u64", linkageName: "new_atomic_u64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 113, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "new_atomic_bool", linkageName: "new_atomic_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8}
!8 = !DILocalVariable(name: "raw", scope: !6, file: !1, line: 119, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocation(line: 119, column: 5, scope: !6)
!11 = !DILocation(line: 119, scope: !6)
!12 = !DILocation(line: 121, column: 13, scope: !6)
!13 = !DILocation(line: 123, column: 5, scope: !6)
!14 = distinct !DISubprogram(name: "new_mutex", linkageName: "new_mutex", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 133, column: 5, scope: !14)
!16 = distinct !DISubprogram(name: "new_rwlock", linkageName: "new_rwlock", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 142, column: 5, scope: !16)
!18 = distinct !DISubprogram(name: "new_semaphore", linkageName: "new_semaphore", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !19)
!19 = !{!20}
!20 = !DILocalVariable(name: "effective_max", scope: !18, file: !1, line: 151, type: !9)
!21 = !DILocation(line: 151, column: 5, scope: !18)
!22 = !DILocation(line: 151, scope: !18)
!23 = !DILocation(line: 153, column: 23, scope: !18)
!24 = !DILocation(line: 156, column: 23, scope: !18)
!25 = !DILocation(line: 158, column: 5, scope: !18)
!26 = distinct !DISubprogram(name: "new_barrier", linkageName: "new_barrier", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !27)
!27 = !{!28}
!28 = !DILocalVariable(name: "effective_threshold", scope: !26, file: !1, line: 166, type: !9)
!29 = !DILocation(line: 166, column: 5, scope: !26)
!30 = !DILocation(line: 166, scope: !26)
!31 = !DILocation(line: 168, column: 29, scope: !26)
!32 = !DILocation(line: 170, column: 5, scope: !26)
!33 = distinct !DISubprogram(name: "new_once", linkageName: "new_once", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 179, column: 5, scope: !33)
!35 = distinct !DISubprogram(name: "atomic_load", linkageName: "atomic_load", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = !DILocation(line: 191, column: 5, scope: !35)
!37 = distinct !DISubprogram(name: "atomic_store", linkageName: "atomic_store", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!38 = !DILocation(line: 196, column: 13, scope: !37)
!39 = distinct !DISubprogram(name: "atomic_fetch_add", linkageName: "atomic_fetch_add", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !40)
!40 = !{!41}
!41 = !DILocalVariable(name: "old", scope: !39, file: !1, line: 201, type: !9)
!42 = !DILocation(line: 201, column: 5, scope: !39)
!43 = !DILocation(line: 201, scope: !39)
!44 = !DILocation(line: 202, column: 13, scope: !39)
!45 = !DILocation(line: 203, column: 5, scope: !39)
!46 = distinct !DISubprogram(name: "atomic_fetch_sub", linkageName: "atomic_fetch_sub", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !47)
!47 = !{!48}
!48 = !DILocalVariable(name: "old", scope: !46, file: !1, line: 208, type: !9)
!49 = !DILocation(line: 208, column: 5, scope: !46)
!50 = !DILocation(line: 208, scope: !46)
!51 = !DILocation(line: 209, column: 13, scope: !46)
!52 = !DILocation(line: 210, column: 5, scope: !46)
!53 = distinct !DISubprogram(name: "atomic_compare_swap", linkageName: "atomic_compare_swap", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!54 = !DILocation(line: 216, column: 17, scope: !53)
!55 = !DILocation(line: 217, column: 9, scope: !53)
!56 = !DILocation(line: 219, column: 5, scope: !53)
!57 = distinct !DISubprogram(name: "atomic_bool_load", linkageName: "atomic_bool_load", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!58 = !DILocation(line: 229, column: 9, scope: !57)
!59 = !DILocation(line: 231, column: 5, scope: !57)
!60 = distinct !DISubprogram(name: "atomic_bool_store", linkageName: "atomic_bool_store", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!61 = !DILocation(line: 237, column: 17, scope: !60)
!62 = !DILocation(line: 239, column: 17, scope: !60)
!63 = distinct !DISubprogram(name: "atomic_bool_swap", linkageName: "atomic_bool_swap", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !64)
!64 = !{!65}
!65 = !DILocalVariable(name: "old", scope: !63, file: !1, line: 245, type: !9)
!66 = !DILocation(line: 245, column: 5, scope: !63)
!67 = !DILocation(line: 245, scope: !63)
!68 = !DILocation(line: 247, column: 17, scope: !63)
!69 = !DILocation(line: 249, column: 17, scope: !63)
!70 = !DILocation(line: 252, column: 9, scope: !63)
!71 = !DILocation(line: 254, column: 5, scope: !63)
!72 = distinct !DISubprogram(name: "mutex_try_lock", linkageName: "mutex_try_lock", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!73 = !DILocation(line: 276, column: 13, scope: !72)
!74 = !DILocation(line: 264, column: 21, scope: !72)
!75 = !DILocation(line: 265, column: 28, scope: !72)
!76 = !DILocation(line: 266, column: 26, scope: !72)
!77 = !DILocation(line: 267, column: 13, scope: !72)
!78 = !DILocation(line: 273, column: 13, scope: !72)
!79 = distinct !DISubprogram(name: "mutex_unlock", linkageName: "mutex_unlock", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!80 = !DILocation(line: 283, column: 9, scope: !79)
!81 = !DILocation(line: 301, column: 13, scope: !79)
!82 = !DILocation(line: 287, column: 13, scope: !79)
!83 = !DILocation(line: 290, column: 21, scope: !79)
!84 = !DILocation(line: 291, column: 28, scope: !79)
!85 = !DILocation(line: 292, column: 13, scope: !79)
!86 = !DILocation(line: 298, column: 21, scope: !79)
!87 = !DILocation(line: 299, column: 28, scope: !79)
!88 = !DILocation(line: 300, column: 26, scope: !79)
!89 = distinct !DISubprogram(name: "mutex_is_locked", linkageName: "mutex_is_locked", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!90 = !DILocation(line: 310, column: 35, scope: !89)
!91 = !DILocation(line: 308, column: 34, scope: !89)
!92 = !DILocation(line: 309, column: 32, scope: !89)
!93 = distinct !DISubprogram(name: "mutex_owner", linkageName: "mutex_owner", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!94 = !DILocation(line: 315, column: 5, scope: !93)
!95 = distinct !DISubprogram(name: "mutex_lock", linkageName: "mutex_lock", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !96)
!96 = !{!97, !98}
!97 = !DILocalVariable(name: "attempts", scope: !95, file: !1, line: 322, type: !9)
!98 = !DILocalVariable(name: "acquired", scope: !95, file: !1, line: 323, type: !9)
!99 = !DILocation(line: 322, column: 5, scope: !95)
!100 = !DILocation(line: 322, scope: !95)
!101 = !DILocation(line: 323, column: 5, scope: !95)
!102 = !DILocation(line: 323, scope: !95)
!103 = !DILocation(line: 325, column: 18, scope: !95)
!104 = !DILocation(line: 328, column: 22, scope: !95)
!105 = !DILocation(line: 329, column: 17, scope: !95)
!106 = distinct !DISubprogram(name: "rwlock_try_read", linkageName: "rwlock_try_read", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!107 = !DILocation(line: 352, column: 13, scope: !106)
!108 = !DILocation(line: 343, column: 22, scope: !106)
!109 = !DILocation(line: 344, column: 29, scope: !106)
!110 = !DILocation(line: 345, column: 13, scope: !106)
!111 = !DILocation(line: 348, column: 29, scope: !106)
!112 = !DILocation(line: 349, column: 13, scope: !106)
!113 = distinct !DISubprogram(name: "rwlock_try_write", linkageName: "rwlock_try_write", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!114 = !DILocation(line: 370, column: 13, scope: !113)
!115 = !DILocation(line: 360, column: 22, scope: !113)
!116 = !DILocation(line: 361, column: 30, scope: !113)
!117 = !DILocation(line: 362, column: 13, scope: !113)
!118 = !DILocation(line: 365, column: 33, scope: !113)
!119 = !DILocation(line: 366, column: 13, scope: !113)
!120 = !DILocation(line: 369, column: 33, scope: !113)
!121 = distinct !DISubprogram(name: "rwlock_release_read", linkageName: "rwlock_release_read", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!122 = !DILocation(line: 391, column: 13, scope: !121)
!123 = !DILocation(line: 385, column: 13, scope: !121)
!124 = !DILocation(line: 379, column: 17, scope: !121)
!125 = !DILocation(line: 381, column: 29, scope: !121)
!126 = !DILocation(line: 383, column: 26, scope: !121)
!127 = !DILocation(line: 388, column: 13, scope: !121)
!128 = distinct !DISubprogram(name: "rwlock_release_write", linkageName: "rwlock_release_write", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!129 = !DILocation(line: 413, column: 13, scope: !128)
!130 = !DILocation(line: 407, column: 13, scope: !128)
!131 = !DILocation(line: 400, column: 17, scope: !128)
!132 = !DILocation(line: 402, column: 30, scope: !128)
!133 = !DILocation(line: 403, column: 22, scope: !128)
!134 = !DILocation(line: 405, column: 37, scope: !128)
!135 = !DILocation(line: 410, column: 13, scope: !128)
!136 = distinct !DISubprogram(name: "rwlock_reader_count", linkageName: "rwlock_reader_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!137 = !DILocation(line: 419, column: 5, scope: !136)
!138 = distinct !DISubprogram(name: "rwlock_is_write_locked", linkageName: "rwlock_is_write_locked", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!139 = !DILocation(line: 426, column: 34, scope: !138)
!140 = !DILocation(line: 424, column: 34, scope: !138)
!141 = !DILocation(line: 425, column: 31, scope: !138)
!142 = distinct !DISubprogram(name: "semaphore_try_acquire", linkageName: "semaphore_try_acquire", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!143 = !DILocation(line: 436, column: 21, scope: !142)
!144 = !DILocation(line: 437, column: 9, scope: !142)
!145 = !DILocation(line: 439, column: 17, scope: !142)
!146 = !DILocation(line: 440, column: 5, scope: !142)
!147 = distinct !DISubprogram(name: "semaphore_release", linkageName: "semaphore_release", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!148 = !DILocation(line: 445, column: 9, scope: !147)
!149 = !DILocation(line: 447, column: 17, scope: !147)
!150 = !DILocation(line: 449, column: 21, scope: !147)
!151 = !DILocation(line: 451, column: 5, scope: !147)
!152 = distinct !DISubprogram(name: "semaphore_available", linkageName: "semaphore_available", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!153 = !DILocation(line: 455, column: 5, scope: !152)
!154 = distinct !DISubprogram(name: "semaphore_acquire", linkageName: "semaphore_acquire", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!155 = !DILocation(line: 462, column: 9, scope: !154)
!156 = !DILocation(line: 464, column: 17, scope: !154)
!157 = !DILocation(line: 467, column: 5, scope: !154)
!158 = distinct !DISubprogram(name: "barrier_arrive", linkageName: "barrier_arrive", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!159 = !DILocation(line: 475, column: 13, scope: !158)
!160 = !DILocation(line: 478, column: 22, scope: !158)
!161 = !DILocation(line: 479, column: 17, scope: !158)
!162 = !DILocation(line: 480, column: 17, scope: !158)
!163 = !DILocation(line: 481, column: 9, scope: !158)
!164 = !DILocation(line: 483, column: 5, scope: !158)
!165 = distinct !DISubprogram(name: "barrier_reset", linkageName: "barrier_reset", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!166 = !DILocation(line: 487, column: 13, scope: !165)
!167 = !DILocation(line: 488, column: 13, scope: !165)
!168 = distinct !DISubprogram(name: "barrier_waiting_count", linkageName: "barrier_waiting_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!169 = !DILocation(line: 492, column: 5, scope: !168)
!170 = distinct !DISubprogram(name: "barrier_wait", linkageName: "barrier_wait", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!171 = !DILocation(line: 499, column: 5, scope: !170)
!172 = distinct !DISubprogram(name: "once_is_complete", linkageName: "once_is_complete", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!173 = !DILocation(line: 512, column: 37, scope: !172)
!174 = !DILocation(line: 510, column: 33, scope: !172)
!175 = !DILocation(line: 511, column: 38, scope: !172)
!176 = distinct !DISubprogram(name: "once_set", linkageName: "once_set", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!177 = !DILocation(line: 528, column: 13, scope: !176)
!178 = !DILocation(line: 519, column: 21, scope: !176)
!179 = !DILocation(line: 520, column: 21, scope: !176)
!180 = !DILocation(line: 521, column: 21, scope: !176)
!181 = !DILocation(line: 522, column: 13, scope: !176)
!182 = !DILocation(line: 525, column: 13, scope: !176)
!183 = distinct !DISubprogram(name: "once_get", linkageName: "once_get", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!184 = !DILocation(line: 534, column: 5, scope: !183)
!185 = distinct !DISubprogram(name: "memory_ordering_name", linkageName: "memory_ordering_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!186 = !DILocation(line: 547, column: 36, scope: !185)
!187 = !DILocation(line: 543, column: 37, scope: !185)
!188 = !DILocation(line: 544, column: 37, scope: !185)
!189 = !DILocation(line: 545, column: 37, scope: !185)
!190 = !DILocation(line: 546, column: 36, scope: !185)
!191 = distinct !DISubprogram(name: "mutex_state_name", linkageName: "mutex_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!192 = !DILocation(line: 555, column: 35, scope: !191)
!193 = !DILocation(line: 553, column: 34, scope: !191)
!194 = !DILocation(line: 554, column: 32, scope: !191)
!195 = distinct !DISubprogram(name: "rwlock_state_name", linkageName: "rwlock_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!196 = !DILocation(line: 563, column: 34, scope: !195)
!197 = !DILocation(line: 561, column: 31, scope: !195)
!198 = !DILocation(line: 562, column: 34, scope: !195)
!199 = distinct !DISubprogram(name: "barrier_state_name", linkageName: "barrier_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!200 = !DILocation(line: 570, column: 36, scope: !199)
!201 = !DILocation(line: 569, column: 35, scope: !199)
!202 = distinct !DISubprogram(name: "once_state_name", linkageName: "once_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!203 = !DILocation(line: 578, column: 33, scope: !202)
!204 = !DILocation(line: 576, column: 38, scope: !202)
!205 = !DILocation(line: 577, column: 37, scope: !202)
!206 = distinct !DISubprogram(name: "mutex_summary", linkageName: "mutex_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !207)
!207 = !{!208}
!208 = !DILocalVariable(name: "sname", scope: !206, file: !1, line: 587, type: !9)
!209 = !DILocation(line: 587, column: 5, scope: !206)
!210 = !DILocation(line: 587, scope: !206)
!211 = !DILocation(line: 588, column: 5, scope: !206)
!212 = distinct !DISubprogram(name: "rwlock_summary", linkageName: "rwlock_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !213)
!213 = !{!214}
!214 = !DILocalVariable(name: "sname", scope: !212, file: !1, line: 592, type: !9)
!215 = !DILocation(line: 592, column: 5, scope: !212)
!216 = !DILocation(line: 592, scope: !212)
!217 = !DILocation(line: 593, column: 5, scope: !212)
!218 = distinct !DISubprogram(name: "semaphore_summary", linkageName: "semaphore_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!219 = !DILocation(line: 597, column: 5, scope: !218)
!220 = distinct !DISubprogram(name: "barrier_summary", linkageName: "barrier_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !221)
!221 = !{!222}
!222 = !DILocalVariable(name: "sname", scope: !220, file: !1, line: 601, type: !9)
!223 = !DILocation(line: 601, column: 5, scope: !220)
!224 = !DILocation(line: 601, scope: !220)
!225 = !DILocation(line: 602, column: 5, scope: !220)
!226 = distinct !DISubprogram(name: "once_summary", linkageName: "once_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !227)
!227 = !{!228}
!228 = !DILocalVariable(name: "sname", scope: !226, file: !1, line: 606, type: !9)
!229 = !DILocation(line: 606, column: 5, scope: !226)
!230 = !DILocation(line: 606, scope: !226)
!231 = !DILocation(line: 607, column: 5, scope: !226)
