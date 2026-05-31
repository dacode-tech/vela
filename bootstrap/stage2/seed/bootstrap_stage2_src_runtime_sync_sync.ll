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

define i64 @AtomicU64.__field_get_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @AtomicU64.__field_set_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AtomicBool.__field_get_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @AtomicBool.__field_set_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Mutex.__field_get_state(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %state = load i64, ptr %f.ptr, align 8
  ret i64 %state
}

define i64 @Mutex.__field_set_state(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Mutex.__field_get_owner_thread(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %owner_thread = load i64, ptr %f.ptr, align 8
  ret i64 %owner_thread
}

define i64 @Mutex.__field_set_owner_thread(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Mutex.__field_get_wait_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %wait_count = load i64, ptr %f.ptr, align 8
  ret i64 %wait_count
}

define i64 @Mutex.__field_set_wait_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Mutex.__field_get_lock_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %lock_count = load i64, ptr %f.ptr, align 8
  ret i64 %lock_count
}

define i64 @Mutex.__field_set_lock_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RwLock.__field_get_state(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %state = load i64, ptr %f.ptr, align 8
  ret i64 %state
}

define i64 @RwLock.__field_set_state(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RwLock.__field_get_reader_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %reader_count = load i64, ptr %f.ptr, align 8
  ret i64 %reader_count
}

define i64 @RwLock.__field_set_reader_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RwLock.__field_get_writer_thread(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %writer_thread = load i64, ptr %f.ptr, align 8
  ret i64 %writer_thread
}

define i64 @RwLock.__field_set_writer_thread(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RwLock.__field_get_write_wait_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %write_wait_count = load i64, ptr %f.ptr, align 8
  ret i64 %write_wait_count
}

define i64 @RwLock.__field_set_write_wait_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Semaphore.__field_get_permits(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %permits = load i64, ptr %f.ptr, align 8
  ret i64 %permits
}

define i64 @Semaphore.__field_set_permits(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Semaphore.__field_get_max_permits(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %max_permits = load i64, ptr %f.ptr, align 8
  ret i64 %max_permits
}

define i64 @Semaphore.__field_set_max_permits(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Semaphore.__field_get_waiters(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %waiters = load i64, ptr %f.ptr, align 8
  ret i64 %waiters
}

define i64 @Semaphore.__field_set_waiters(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Barrier.__field_get_threshold(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %threshold = load i64, ptr %f.ptr, align 8
  ret i64 %threshold
}

define i64 @Barrier.__field_set_threshold(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Barrier.__field_get_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %count = load i64, ptr %f.ptr, align 8
  ret i64 %count
}

define i64 @Barrier.__field_set_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Barrier.__field_get_generation(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %generation = load i64, ptr %f.ptr, align 8
  ret i64 %generation
}

define i64 @Barrier.__field_set_generation(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Barrier.__field_get_state(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %state = load i64, ptr %f.ptr, align 8
  ret i64 %state
}

define i64 @Barrier.__field_set_state(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Once.__field_get_state(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %state = load i64, ptr %f.ptr, align 8
  ret i64 %state
}

define i64 @Once.__field_set_state(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Once.__field_get_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @Once.__field_set_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @new_atomic_u64(i64 %0) !dbg !2 {
entry:
  %val = alloca i64, align 8
  store i64 %0, ptr %val, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !5
  %val1 = load i64, ptr %val, align 8, !dbg !5, !tbaa !6
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %val1, ptr %field, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

define i64 @new_atomic_bool(i64 %0) !dbg !10 {
entry:
  %val = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %val, align 8, !dbg !5
  %raw = alloca i64, align 8, !dbg !14
  store i64 0, ptr %raw, align 8, !dbg !14, !tbaa !6
    #dbg_declare(ptr %raw, !12, !DIExpression(), !15)
  %val1 = load i64, ptr %val, align 8, !dbg !14, !tbaa !6
  %cond = trunc i64 %val1 to i1, !dbg !14
  br i1 %cond, label %then, label %else, !dbg !14

then:                                             ; preds = %entry
  store i64 1, ptr %raw, align 8, !dbg !16, !tbaa !6
  br label %merge, !dbg !16

else:                                             ; preds = %entry
  br label %merge, !dbg !16

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !16
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !17
  %raw2 = load i64, ptr %raw, align 8, !dbg !17, !tbaa !6
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !17
  store i64 %raw2, ptr %field, align 8, !dbg !17
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !17
  ret i64 %struct.i64, !dbg !17
}

define i64 @new_mutex() !dbg !18 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !19
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !19
  store i64 0, ptr %field, align 8, !dbg !19
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !19
  store i64 0, ptr %field1, align 8, !dbg !19
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !19
  store i64 0, ptr %field2, align 8, !dbg !19
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !19
  store i64 0, ptr %field3, align 8, !dbg !19
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !19
  ret i64 %struct.i64, !dbg !19
}

define i64 @new_rwlock() !dbg !20 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !21
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !21
  store i64 0, ptr %field, align 8, !dbg !21
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !21
  store i64 0, ptr %field1, align 8, !dbg !21
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !21
  store i64 0, ptr %field2, align 8, !dbg !21
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !21
  store i64 0, ptr %field3, align 8, !dbg !21
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !21
  ret i64 %struct.i64, !dbg !21
}

define i64 @new_semaphore(i64 %0) !dbg !22 {
entry:
  %max_permits = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %max_permits, align 8, !dbg !21
  %effective_max = alloca i64, align 8, !dbg !25
  %max_permits1 = load i64, ptr %max_permits, align 8, !dbg !25, !tbaa !6
  store i64 %max_permits1, ptr %effective_max, align 8, !dbg !25, !tbaa !6
    #dbg_declare(ptr %effective_max, !24, !DIExpression(), !26)
  %effective_max2 = load i64, ptr %effective_max, align 8, !dbg !25, !tbaa !6
  %eq = icmp eq i64 %effective_max2, 0, !dbg !25
  %eq.i64 = zext i1 %eq to i64, !dbg !25
  %cond = trunc i64 %eq.i64 to i1, !dbg !25
  br i1 %cond, label %then, label %else, !dbg !25

then:                                             ; preds = %entry
  store i64 1, ptr %effective_max, align 8, !dbg !27, !tbaa !6
  br label %merge, !dbg !27

else:                                             ; preds = %entry
  br label %merge, !dbg !27

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !27
  %effective_max3 = load i64, ptr %effective_max, align 8, !dbg !27, !tbaa !6
  %gt = icmp sgt i64 %effective_max3, 65536, !dbg !27
  %gt.i64 = zext i1 %gt to i64, !dbg !27
  %cond4 = trunc i64 %gt.i64 to i1, !dbg !27
  br i1 %cond4, label %then5, label %else6, !dbg !27

then5:                                            ; preds = %merge
  store i64 65536, ptr %effective_max, align 8, !dbg !28, !tbaa !6
  br label %merge7, !dbg !28

else6:                                            ; preds = %merge
  br label %merge7, !dbg !28

merge7:                                           ; preds = %else6, %then5
  %ifval8 = phi i64 [ 65536, %then5 ], [ 0, %else6 ], !dbg !28
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !29
  %effective_max9 = load i64, ptr %effective_max, align 8, !dbg !29, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !29
  store i64 %effective_max9, ptr %field, align 8, !dbg !29
  %effective_max10 = load i64, ptr %effective_max, align 8, !dbg !29, !tbaa !6
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !29
  store i64 %effective_max10, ptr %field11, align 8, !dbg !29
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !29
  store i64 0, ptr %field12, align 8, !dbg !29
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !29
  ret i64 %struct.i64, !dbg !29
}

define i64 @new_barrier(i64 %0) !dbg !30 {
entry:
  %threshold = alloca i64, align 8, !dbg !29
  store i64 %0, ptr %threshold, align 8, !dbg !29
  %effective_threshold = alloca i64, align 8, !dbg !33
  %threshold1 = load i64, ptr %threshold, align 8, !dbg !33, !tbaa !6
  store i64 %threshold1, ptr %effective_threshold, align 8, !dbg !33, !tbaa !6
    #dbg_declare(ptr %effective_threshold, !32, !DIExpression(), !34)
  %effective_threshold2 = load i64, ptr %effective_threshold, align 8, !dbg !33, !tbaa !6
  %eq = icmp eq i64 %effective_threshold2, 0, !dbg !33
  %eq.i64 = zext i1 %eq to i64, !dbg !33
  %cond = trunc i64 %eq.i64 to i1, !dbg !33
  br i1 %cond, label %then, label %else, !dbg !33

then:                                             ; preds = %entry
  store i64 1, ptr %effective_threshold, align 8, !dbg !35, !tbaa !6
  br label %merge, !dbg !35

else:                                             ; preds = %entry
  br label %merge, !dbg !35

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !35
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !36
  %effective_threshold3 = load i64, ptr %effective_threshold, align 8, !dbg !36, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !36
  store i64 %effective_threshold3, ptr %field, align 8, !dbg !36
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !36
  store i64 0, ptr %field4, align 8, !dbg !36
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !36
  store i64 0, ptr %field5, align 8, !dbg !36
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !36
  store i64 0, ptr %field6, align 8, !dbg !36
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !36
  ret i64 %struct.i64, !dbg !36
}

define i64 @new_once() !dbg !37 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !38
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !38
  store i64 0, ptr %field, align 8, !dbg !38
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !38
  store i64 0, ptr %field1, align 8, !dbg !38
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !38
  ret i64 %struct.i64, !dbg !38
}

define i64 @atomic_load(i64 %0, i64 %1) !dbg !39 {
entry:
  %a = alloca i64, align 8, !dbg !38
  store i64 %0, ptr %a, align 8, !dbg !38
  %order = alloca i64, align 8, !dbg !38
  store i64 %1, ptr %order, align 8, !dbg !38
  %a1 = load i64, ptr %a, align 8, !dbg !40, !tbaa !6
  %s.ptr = inttoptr i64 %a1 to ptr, !dbg !40
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !40
  %value = load i64, ptr %field, align 8, !dbg !40
  ret i64 %value, !dbg !40
}

define i64 @atomic_store(i64 %0, i64 %1, i64 %2) !dbg !41 {
entry:
  %a = alloca i64, align 8, !dbg !40
  store i64 %0, ptr %a, align 8, !dbg !40
  %val = alloca i64, align 8, !dbg !40
  store i64 %1, ptr %val, align 8, !dbg !40
  %order = alloca i64, align 8, !dbg !40
  store i64 %2, ptr %order, align 8, !dbg !40
  %val1 = load i64, ptr %val, align 8, !dbg !42, !tbaa !6
  %a2 = load i64, ptr %a, align 8, !dbg !42, !tbaa !6
  %s.ptr = inttoptr i64 %a2 to ptr, !dbg !42
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !42
  store i64 %val1, ptr %field, align 8, !dbg !42
  ret i64 %val1, !dbg !42
}

define i64 @atomic_fetch_add(i64 %0, i64 %1, i64 %2) !dbg !43 {
entry:
  %a = alloca i64, align 8, !dbg !42
  store i64 %0, ptr %a, align 8, !dbg !42
  %val = alloca i64, align 8, !dbg !42
  store i64 %1, ptr %val, align 8, !dbg !42
  %order = alloca i64, align 8, !dbg !42
  store i64 %2, ptr %order, align 8, !dbg !42
  %a1 = load i64, ptr %a, align 8, !dbg !46, !tbaa !6
  %s.ptr = inttoptr i64 %a1 to ptr, !dbg !46
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !46
  %value = load i64, ptr %field, align 8, !dbg !46
  %old = alloca i64, align 8, !dbg !46
  store i64 %value, ptr %old, align 8, !dbg !46
    #dbg_declare(ptr %old, !45, !DIExpression(), !47)
  %val2 = load i64, ptr %val, align 8, !dbg !48, !tbaa !6
  %add = add i64 %value, %val2, !dbg !48
  %a3 = load i64, ptr %a, align 8, !dbg !48, !tbaa !6
  %s.ptr4 = inttoptr i64 %a3 to ptr, !dbg !48
  %field5 = getelementptr inbounds nuw { i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !48
  store i64 %add, ptr %field5, align 8, !dbg !48
  ret i64 %value, !dbg !49
}

define i64 @atomic_fetch_sub(i64 %0, i64 %1, i64 %2) !dbg !50 {
entry:
  %a = alloca i64, align 8, !dbg !49
  store i64 %0, ptr %a, align 8, !dbg !49
  %val = alloca i64, align 8, !dbg !49
  store i64 %1, ptr %val, align 8, !dbg !49
  %order = alloca i64, align 8, !dbg !49
  store i64 %2, ptr %order, align 8, !dbg !49
  %a1 = load i64, ptr %a, align 8, !dbg !53, !tbaa !6
  %s.ptr = inttoptr i64 %a1 to ptr, !dbg !53
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !53
  %value = load i64, ptr %field, align 8, !dbg !53
  %old = alloca i64, align 8, !dbg !53
  store i64 %value, ptr %old, align 8, !dbg !53
    #dbg_declare(ptr %old, !52, !DIExpression(), !54)
  %val2 = load i64, ptr %val, align 8, !dbg !55, !tbaa !6
  %sub = sub i64 %value, %val2, !dbg !55
  %a3 = load i64, ptr %a, align 8, !dbg !55, !tbaa !6
  %s.ptr4 = inttoptr i64 %a3 to ptr, !dbg !55
  %field5 = getelementptr inbounds nuw { i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !55
  store i64 %sub, ptr %field5, align 8, !dbg !55
  ret i64 %value, !dbg !56
}

define i64 @atomic_compare_swap(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !57 {
entry:
  %a = alloca i64, align 8, !dbg !56
  store i64 %0, ptr %a, align 8, !dbg !56
  %expected = alloca i64, align 8, !dbg !56
  store i64 %1, ptr %expected, align 8, !dbg !56
  %desired = alloca i64, align 8, !dbg !56
  store i64 %2, ptr %desired, align 8, !dbg !56
  %success_order = alloca i64, align 8, !dbg !56
  store i64 %3, ptr %success_order, align 8, !dbg !56
  %fail_order = alloca i64, align 8, !dbg !56
  store i64 %4, ptr %fail_order, align 8, !dbg !56
  %a1 = load i64, ptr %a, align 8, !dbg !56, !tbaa !6
  %s.ptr = inttoptr i64 %a1 to ptr, !dbg !56
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !56
  %value = load i64, ptr %field, align 8, !dbg !56
  %expected2 = load i64, ptr %expected, align 8, !dbg !56, !tbaa !6
  %eq = icmp eq i64 %value, %expected2, !dbg !56
  %eq.i64 = zext i1 %eq to i64, !dbg !56
  %cond = trunc i64 %eq.i64 to i1, !dbg !56
  br i1 %cond, label %then, label %else, !dbg !56

then:                                             ; preds = %entry
  %desired3 = load i64, ptr %desired, align 8, !dbg !58, !tbaa !6
  %a4 = load i64, ptr %a, align 8, !dbg !58, !tbaa !6
  %s.ptr5 = inttoptr i64 %a4 to ptr, !dbg !58
  %field6 = getelementptr inbounds nuw { i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !58
  store i64 %desired3, ptr %field6, align 8, !dbg !58
  ret i64 1, !dbg !59

else:                                             ; preds = %entry
  br label %merge, !dbg !59

merge:                                            ; preds = %else
  ret i64 0, !dbg !60
}

define i64 @atomic_bool_load(i64 %0, i64 %1) !dbg !61 {
entry:
  %a = alloca i64, align 8, !dbg !60
  store i64 %0, ptr %a, align 8, !dbg !60
  %order = alloca i64, align 8, !dbg !60
  store i64 %1, ptr %order, align 8, !dbg !60
  %a1 = load i64, ptr %a, align 8, !dbg !60, !tbaa !6
  %s.ptr = inttoptr i64 %a1 to ptr, !dbg !60
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !60
  %value = load i64, ptr %field, align 8, !dbg !60
  %eq = icmp eq i64 %value, 1, !dbg !60
  %eq.i64 = zext i1 %eq to i64, !dbg !60
  %cond = trunc i64 %eq.i64 to i1, !dbg !60
  br i1 %cond, label %then, label %else, !dbg !60

then:                                             ; preds = %entry
  ret i64 1, !dbg !62

else:                                             ; preds = %entry
  br label %merge, !dbg !62

merge:                                            ; preds = %else
  ret i64 0, !dbg !63
}

define i64 @atomic_bool_store(i64 %0, i64 %1, i64 %2) !dbg !64 {
entry:
  %a = alloca i64, align 8, !dbg !63
  store i64 %0, ptr %a, align 8, !dbg !63
  %val = alloca i64, align 8, !dbg !63
  store i64 %1, ptr %val, align 8, !dbg !63
  %order = alloca i64, align 8, !dbg !63
  store i64 %2, ptr %order, align 8, !dbg !63
  %val1 = load i64, ptr %val, align 8, !dbg !63, !tbaa !6
  %cond = trunc i64 %val1 to i1, !dbg !63
  br i1 %cond, label %then, label %else, !dbg !63

then:                                             ; preds = %entry
  %a2 = load i64, ptr %a, align 8, !dbg !65, !tbaa !6
  %s.ptr = inttoptr i64 %a2 to ptr, !dbg !65
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !65
  store i64 1, ptr %field, align 8, !dbg !65
  br label %merge, !dbg !65

else:                                             ; preds = %entry
  %a3 = load i64, ptr %a, align 8, !dbg !66, !tbaa !6
  %s.ptr4 = inttoptr i64 %a3 to ptr, !dbg !66
  %field5 = getelementptr inbounds nuw { i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !66
  store i64 0, ptr %field5, align 8, !dbg !66
  br label %merge, !dbg !66

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !66
  ret i64 %ifval, !dbg !66
}

define i64 @atomic_bool_swap(i64 %0, i64 %1, i64 %2) !dbg !67 {
entry:
  %a = alloca i64, align 8, !dbg !66
  store i64 %0, ptr %a, align 8, !dbg !66
  %val = alloca i64, align 8, !dbg !66
  store i64 %1, ptr %val, align 8, !dbg !66
  %order = alloca i64, align 8, !dbg !66
  store i64 %2, ptr %order, align 8, !dbg !66
  %a1 = load i64, ptr %a, align 8, !dbg !70, !tbaa !6
  %s.ptr = inttoptr i64 %a1 to ptr, !dbg !70
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !70
  %value = load i64, ptr %field, align 8, !dbg !70
  %old = alloca i64, align 8, !dbg !70
  store i64 %value, ptr %old, align 8, !dbg !70
    #dbg_declare(ptr %old, !69, !DIExpression(), !71)
  %val2 = load i64, ptr %val, align 8, !dbg !70, !tbaa !6
  %cond = trunc i64 %val2 to i1, !dbg !70
  br i1 %cond, label %then, label %else, !dbg !70

then:                                             ; preds = %entry
  %a3 = load i64, ptr %a, align 8, !dbg !72, !tbaa !6
  %s.ptr4 = inttoptr i64 %a3 to ptr, !dbg !72
  %field5 = getelementptr inbounds nuw { i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !72
  store i64 1, ptr %field5, align 8, !dbg !72
  br label %merge, !dbg !72

else:                                             ; preds = %entry
  %a6 = load i64, ptr %a, align 8, !dbg !73, !tbaa !6
  %s.ptr7 = inttoptr i64 %a6 to ptr, !dbg !73
  %field8 = getelementptr inbounds nuw { i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !73
  store i64 0, ptr %field8, align 8, !dbg !73
  br label %merge, !dbg !73

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !73
  %eq = icmp eq i64 %value, 1, !dbg !73
  %eq.i64 = zext i1 %eq to i64, !dbg !73
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !73
  br i1 %cond9, label %then10, label %else11, !dbg !73

then10:                                           ; preds = %merge
  ret i64 1, !dbg !74

else11:                                           ; preds = %merge
  br label %merge12, !dbg !74

merge12:                                          ; preds = %else11
  ret i64 0, !dbg !75
}

define i64 @mutex_try_lock(i64 %0, i64 %1) !dbg !76 {
entry:
  %m = alloca i64, align 8, !dbg !75
  store i64 %0, ptr %m, align 8, !dbg !75
  %thread_id = alloca i64, align 8, !dbg !75
  store i64 %1, ptr %thread_id, align 8, !dbg !75
  %m1 = load i64, ptr %m, align 8, !dbg !75, !tbaa !6
  %s.ptr = inttoptr i64 %m1 to ptr, !dbg !75
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !75
  %state = load i64, ptr %field, align 8, !dbg !75
  %match.res = alloca i64, align 8, !dbg !75
  store i64 0, ptr %match.res, align 8, !dbg !75
  %tag = and i64 %state, 255, !dbg !75
  %match.cmp = icmp eq i64 %tag, 0, !dbg !75
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !75

match.end:                                        ; preds = %match.next17
  %match.val = load i64, ptr %match.res, align 8, !dbg !77
  ret i64 %match.val, !dbg !77

match.arm:                                        ; preds = %entry
  %m2 = load i64, ptr %m, align 8, !dbg !78, !tbaa !6
  %s.ptr3 = inttoptr i64 %m2 to ptr, !dbg !78
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !78
  store i64 1, ptr %field4, align 8, !dbg !78
  %thread_id5 = load i64, ptr %thread_id, align 8, !dbg !79, !tbaa !6
  %m6 = load i64, ptr %m, align 8, !dbg !79, !tbaa !6
  %s.ptr7 = inttoptr i64 %m6 to ptr, !dbg !79
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !79
  store i64 %thread_id5, ptr %field8, align 8, !dbg !79
  %m9 = load i64, ptr %m, align 8, !dbg !80, !tbaa !6
  %s.ptr10 = inttoptr i64 %m9 to ptr, !dbg !80
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 3, !dbg !80
  %lock_count = load i64, ptr %field11, align 8, !dbg !80
  %add = add i64 %lock_count, 1, !dbg !80
  %m12 = load i64, ptr %m, align 8, !dbg !80, !tbaa !6
  %s.ptr13 = inttoptr i64 %m12 to ptr, !dbg !80
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 3, !dbg !80
  store i64 %add, ptr %field14, align 8, !dbg !80
  ret i64 1, !dbg !81

match.next:                                       ; preds = %entry
  %match.cmp16 = icmp eq i64 %tag, 1, !dbg !81
  br i1 %match.cmp16, label %match.arm15, label %match.next17, !dbg !81

match.arm15:                                      ; preds = %match.next
  ret i64 0, !dbg !82

match.next17:                                     ; preds = %match.next
  %match.cmp19 = icmp eq i64 %tag, 2, !dbg !82
  br i1 %match.cmp19, label %match.arm18, label %match.end, !dbg !82

match.arm18:                                      ; preds = %match.next17
  ret i64 0, !dbg !77
}

define i64 @mutex_unlock(i64 %0, i64 %1) !dbg !83 {
entry:
  %m = alloca i64, align 8, !dbg !77
  store i64 %0, ptr %m, align 8, !dbg !77
  %thread_id = alloca i64, align 8, !dbg !77
  store i64 %1, ptr %thread_id, align 8, !dbg !77
  %m1 = load i64, ptr %m, align 8, !dbg !77, !tbaa !6
  %s.ptr = inttoptr i64 %m1 to ptr, !dbg !77
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !77
  %owner_thread = load i64, ptr %field, align 8, !dbg !77
  %thread_id2 = load i64, ptr %thread_id, align 8, !dbg !77, !tbaa !6
  %ne = icmp ne i64 %owner_thread, %thread_id2, !dbg !77
  %ne.i64 = zext i1 %ne to i64, !dbg !77
  %cond = trunc i64 %ne.i64 to i1, !dbg !77
  br i1 %cond, label %then, label %else, !dbg !77

then:                                             ; preds = %entry
  ret i64 0, !dbg !84

else:                                             ; preds = %entry
  br label %merge, !dbg !84

merge:                                            ; preds = %else
  %m3 = load i64, ptr %m, align 8, !dbg !84, !tbaa !6
  %s.ptr4 = inttoptr i64 %m3 to ptr, !dbg !84
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !84
  %state = load i64, ptr %field5, align 8, !dbg !84
  %match.res = alloca i64, align 8, !dbg !84
  store i64 0, ptr %match.res, align 8, !dbg !84
  %tag = and i64 %state, 255, !dbg !84
  %match.cmp = icmp eq i64 %tag, 0, !dbg !84
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !84

match.end:                                        ; preds = %match.next8
  %match.val = load i64, ptr %match.res, align 8, !dbg !85
  ret i64 %match.val, !dbg !85

match.arm:                                        ; preds = %merge
  ret i64 0, !dbg !86

match.next:                                       ; preds = %merge
  %match.cmp7 = icmp eq i64 %tag, 1, !dbg !86
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !86

match.arm6:                                       ; preds = %match.next
  %m9 = load i64, ptr %m, align 8, !dbg !87, !tbaa !6
  %s.ptr10 = inttoptr i64 %m9 to ptr, !dbg !87
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !87
  store i64 0, ptr %field11, align 8, !dbg !87
  %m12 = load i64, ptr %m, align 8, !dbg !88, !tbaa !6
  %s.ptr13 = inttoptr i64 %m12 to ptr, !dbg !88
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !88
  store i64 0, ptr %field14, align 8, !dbg !88
  ret i64 1, !dbg !89

match.next8:                                      ; preds = %match.next
  %match.cmp16 = icmp eq i64 %tag, 2, !dbg !89
  br i1 %match.cmp16, label %match.arm15, label %match.end, !dbg !89

match.arm15:                                      ; preds = %match.next8
  %m17 = load i64, ptr %m, align 8, !dbg !90, !tbaa !6
  %s.ptr18 = inttoptr i64 %m17 to ptr, !dbg !90
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 0, !dbg !90
  store i64 0, ptr %field19, align 8, !dbg !90
  %m20 = load i64, ptr %m, align 8, !dbg !91, !tbaa !6
  %s.ptr21 = inttoptr i64 %m20 to ptr, !dbg !91
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 1, !dbg !91
  store i64 0, ptr %field22, align 8, !dbg !91
  %m23 = load i64, ptr %m, align 8, !dbg !92, !tbaa !6
  %s.ptr24 = inttoptr i64 %m23 to ptr, !dbg !92
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 2, !dbg !92
  store i64 0, ptr %field25, align 8, !dbg !92
  ret i64 1, !dbg !85
}

define i64 @mutex_is_locked(i64 %0) !dbg !93 {
entry:
  %m = alloca i64, align 8, !dbg !85
  store i64 %0, ptr %m, align 8, !dbg !85
  %m1 = load i64, ptr %m, align 8, !dbg !85, !tbaa !6
  %s.ptr = inttoptr i64 %m1 to ptr, !dbg !85
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !85
  %state = load i64, ptr %field, align 8, !dbg !85
  %match.res = alloca i64, align 8, !dbg !85
  store i64 0, ptr %match.res, align 8, !dbg !85
  %tag = and i64 %state, 255, !dbg !85
  %match.cmp = icmp eq i64 %tag, 0, !dbg !85
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !85

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !94
  ret i64 %match.val, !dbg !94

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !95

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !95
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !95

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !96

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !96
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !96

match.arm5:                                       ; preds = %match.next4
  ret i64 1, !dbg !94
}

define i64 @mutex_owner(i64 %0) !dbg !97 {
entry:
  %m = alloca i64, align 8, !dbg !94
  store i64 %0, ptr %m, align 8, !dbg !94
  %m1 = load i64, ptr %m, align 8, !dbg !98, !tbaa !6
  %s.ptr = inttoptr i64 %m1 to ptr, !dbg !98
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !98
  %owner_thread = load i64, ptr %field, align 8, !dbg !98
  ret i64 %owner_thread, !dbg !98
}

define i64 @mutex_lock(i64 %0, i64 %1) !dbg !99 {
entry:
  %m = alloca i64, align 8, !dbg !98
  store i64 %0, ptr %m, align 8, !dbg !98
  %thread_id = alloca i64, align 8, !dbg !98
  store i64 %1, ptr %thread_id, align 8, !dbg !98
  %attempts = alloca i64, align 8, !dbg !103
  store i64 0, ptr %attempts, align 8, !dbg !103, !tbaa !6
    #dbg_declare(ptr %attempts, !101, !DIExpression(), !104)
  %acquired = alloca i64, align 8, !dbg !105
  store i64 0, ptr %acquired, align 8, !dbg !105, !tbaa !6
    #dbg_declare(ptr %acquired, !102, !DIExpression(), !106)
  %m1 = load i64, ptr %m, align 8, !dbg !105, !tbaa !6
  %thread_id2 = load i64, ptr %thread_id, align 8, !dbg !105, !tbaa !6
  %call = call i64 @mutex_try_lock(i64 %m1, i64 %thread_id2), !dbg !105
  %cond = trunc i64 %call to i1, !dbg !105
  br i1 %cond, label %then, label %else, !dbg !105

then:                                             ; preds = %entry
  store i64 1, ptr %acquired, align 8, !dbg !107, !tbaa !6
  br label %merge, !dbg !107

else:                                             ; preds = %entry
  br label %merge, !dbg !107

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !107
  %acquired3 = load i64, ptr %acquired, align 8, !dbg !107, !tbaa !6
  %eq = icmp eq i64 %acquired3, 0, !dbg !107
  %eq.i64 = zext i1 %eq to i64, !dbg !107
  %cond4 = trunc i64 %eq.i64 to i1, !dbg !107
  br i1 %cond4, label %then5, label %else6, !dbg !107

then5:                                            ; preds = %merge
  %m8 = load i64, ptr %m, align 8, !dbg !108, !tbaa !6
  %s.ptr = inttoptr i64 %m8 to ptr, !dbg !108
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !108
  %wait_count = load i64, ptr %field, align 8, !dbg !108
  %add = add i64 %wait_count, 1, !dbg !108
  %m9 = load i64, ptr %m, align 8, !dbg !108, !tbaa !6
  %s.ptr10 = inttoptr i64 %m9 to ptr, !dbg !108
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !108
  store i64 %add, ptr %field11, align 8, !dbg !108
  %m12 = load i64, ptr %m, align 8, !dbg !109, !tbaa !6
  %s.ptr13 = inttoptr i64 %m12 to ptr, !dbg !109
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 0, !dbg !109
  store i64 2, ptr %field14, align 8, !dbg !109
  br label %merge7, !dbg !109

else6:                                            ; preds = %merge
  br label %merge7, !dbg !109

merge7:                                           ; preds = %else6, %then5
  %ifval15 = phi i64 [ 2, %then5 ], [ 0, %else6 ], !dbg !109
  ret i64 %ifval15, !dbg !109
}

define i64 @rwlock_try_read(i64 %0) !dbg !110 {
entry:
  %rw = alloca i64, align 8, !dbg !109
  store i64 %0, ptr %rw, align 8, !dbg !109
  %rw1 = load i64, ptr %rw, align 8, !dbg !109, !tbaa !6
  %s.ptr = inttoptr i64 %rw1 to ptr, !dbg !109
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !109
  %state = load i64, ptr %field, align 8, !dbg !109
  %match.res = alloca i64, align 8, !dbg !109
  store i64 0, ptr %match.res, align 8, !dbg !109
  %tag = and i64 %state, 255, !dbg !109
  %match.cmp = icmp eq i64 %tag, 0, !dbg !109
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !109

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !111
  ret i64 %match.val, !dbg !111

match.arm:                                        ; preds = %entry
  %rw2 = load i64, ptr %rw, align 8, !dbg !112, !tbaa !6
  %s.ptr3 = inttoptr i64 %rw2 to ptr, !dbg !112
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !112
  store i64 1, ptr %field4, align 8, !dbg !112
  %rw5 = load i64, ptr %rw, align 8, !dbg !113, !tbaa !6
  %s.ptr6 = inttoptr i64 %rw5 to ptr, !dbg !113
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !113
  store i64 1, ptr %field7, align 8, !dbg !113
  ret i64 1, !dbg !114

match.next:                                       ; preds = %entry
  %match.cmp9 = icmp eq i64 %tag, 1, !dbg !114
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !114

match.arm8:                                       ; preds = %match.next
  %rw11 = load i64, ptr %rw, align 8, !dbg !115, !tbaa !6
  %s.ptr12 = inttoptr i64 %rw11 to ptr, !dbg !115
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !115
  %reader_count = load i64, ptr %field13, align 8, !dbg !115
  %add = add i64 %reader_count, 1, !dbg !115
  %rw14 = load i64, ptr %rw, align 8, !dbg !115, !tbaa !6
  %s.ptr15 = inttoptr i64 %rw14 to ptr, !dbg !115
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 1, !dbg !115
  store i64 %add, ptr %field16, align 8, !dbg !115
  ret i64 1, !dbg !116

match.next10:                                     ; preds = %match.next
  %match.cmp18 = icmp eq i64 %tag, 2, !dbg !116
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !116

match.arm17:                                      ; preds = %match.next10
  ret i64 0, !dbg !111
}

define i64 @rwlock_try_write(i64 %0, i64 %1) !dbg !117 {
entry:
  %rw = alloca i64, align 8, !dbg !111
  store i64 %0, ptr %rw, align 8, !dbg !111
  %thread_id = alloca i64, align 8, !dbg !111
  store i64 %1, ptr %thread_id, align 8, !dbg !111
  %rw1 = load i64, ptr %rw, align 8, !dbg !111, !tbaa !6
  %s.ptr = inttoptr i64 %rw1 to ptr, !dbg !111
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !111
  %state = load i64, ptr %field, align 8, !dbg !111
  %match.res = alloca i64, align 8, !dbg !111
  store i64 0, ptr %match.res, align 8, !dbg !111
  %tag = and i64 %state, 255, !dbg !111
  %match.cmp = icmp eq i64 %tag, 0, !dbg !111
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !111

match.end:                                        ; preds = %match.next11
  %match.val = load i64, ptr %match.res, align 8, !dbg !118
  ret i64 %match.val, !dbg !118

match.arm:                                        ; preds = %entry
  %rw2 = load i64, ptr %rw, align 8, !dbg !119, !tbaa !6
  %s.ptr3 = inttoptr i64 %rw2 to ptr, !dbg !119
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !119
  store i64 2, ptr %field4, align 8, !dbg !119
  %thread_id5 = load i64, ptr %thread_id, align 8, !dbg !120, !tbaa !6
  %rw6 = load i64, ptr %rw, align 8, !dbg !120, !tbaa !6
  %s.ptr7 = inttoptr i64 %rw6 to ptr, !dbg !120
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 2, !dbg !120
  store i64 %thread_id5, ptr %field8, align 8, !dbg !120
  ret i64 1, !dbg !121

match.next:                                       ; preds = %entry
  %match.cmp10 = icmp eq i64 %tag, 1, !dbg !121
  br i1 %match.cmp10, label %match.arm9, label %match.next11, !dbg !121

match.arm9:                                       ; preds = %match.next
  %rw12 = load i64, ptr %rw, align 8, !dbg !122, !tbaa !6
  %s.ptr13 = inttoptr i64 %rw12 to ptr, !dbg !122
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 3, !dbg !122
  %write_wait_count = load i64, ptr %field14, align 8, !dbg !122
  %add = add i64 %write_wait_count, 1, !dbg !122
  %rw15 = load i64, ptr %rw, align 8, !dbg !122, !tbaa !6
  %s.ptr16 = inttoptr i64 %rw15 to ptr, !dbg !122
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 3, !dbg !122
  store i64 %add, ptr %field17, align 8, !dbg !122
  ret i64 0, !dbg !123

match.next11:                                     ; preds = %match.next
  %match.cmp19 = icmp eq i64 %tag, 2, !dbg !123
  br i1 %match.cmp19, label %match.arm18, label %match.end, !dbg !123

match.arm18:                                      ; preds = %match.next11
  %rw20 = load i64, ptr %rw, align 8, !dbg !124, !tbaa !6
  %s.ptr21 = inttoptr i64 %rw20 to ptr, !dbg !124
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 3, !dbg !124
  %write_wait_count23 = load i64, ptr %field22, align 8, !dbg !124
  %add24 = add i64 %write_wait_count23, 1, !dbg !124
  %rw25 = load i64, ptr %rw, align 8, !dbg !124, !tbaa !6
  %s.ptr26 = inttoptr i64 %rw25 to ptr, !dbg !124
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 3, !dbg !124
  store i64 %add24, ptr %field27, align 8, !dbg !124
  ret i64 0, !dbg !118
}

define i64 @rwlock_release_read(i64 %0) !dbg !125 {
entry:
  %rw = alloca i64, align 8, !dbg !118
  store i64 %0, ptr %rw, align 8, !dbg !118
  %rw1 = load i64, ptr %rw, align 8, !dbg !118, !tbaa !6
  %s.ptr = inttoptr i64 %rw1 to ptr, !dbg !118
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !118
  %state = load i64, ptr %field, align 8, !dbg !118
  %match.res = alloca i64, align 8, !dbg !118
  store i64 0, ptr %match.res, align 8, !dbg !118
  %tag = and i64 %state, 255, !dbg !118
  %match.cmp = icmp eq i64 %tag, 1, !dbg !118
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !118

match.end:                                        ; preds = %match.next27
  %match.val = load i64, ptr %match.res, align 8, !dbg !126
  ret i64 %match.val, !dbg !126

match.arm:                                        ; preds = %entry
  %rw2 = load i64, ptr %rw, align 8, !dbg !118, !tbaa !6
  %s.ptr3 = inttoptr i64 %rw2 to ptr, !dbg !118
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !118
  %reader_count = load i64, ptr %field4, align 8, !dbg !118
  %eq = icmp eq i64 %reader_count, 0, !dbg !118
  %eq.i64 = zext i1 %eq to i64, !dbg !118
  %cond = trunc i64 %eq.i64 to i1, !dbg !118
  br i1 %cond, label %then, label %else, !dbg !118

match.next:                                       ; preds = %entry
  %match.cmp26 = icmp eq i64 %tag, 0, !dbg !127
  br i1 %match.cmp26, label %match.arm25, label %match.next27, !dbg !127

then:                                             ; preds = %match.arm
  ret i64 0, !dbg !128

else:                                             ; preds = %match.arm
  br label %merge, !dbg !128

merge:                                            ; preds = %else
  %rw5 = load i64, ptr %rw, align 8, !dbg !129, !tbaa !6
  %s.ptr6 = inttoptr i64 %rw5 to ptr, !dbg !129
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !129
  %reader_count8 = load i64, ptr %field7, align 8, !dbg !129
  %sub = sub i64 %reader_count8, 1, !dbg !129
  %rw9 = load i64, ptr %rw, align 8, !dbg !129, !tbaa !6
  %s.ptr10 = inttoptr i64 %rw9 to ptr, !dbg !129
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !129
  store i64 %sub, ptr %field11, align 8, !dbg !129
  %rw12 = load i64, ptr %rw, align 8, !dbg !129, !tbaa !6
  %s.ptr13 = inttoptr i64 %rw12 to ptr, !dbg !129
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !129
  %reader_count15 = load i64, ptr %field14, align 8, !dbg !129
  %eq16 = icmp eq i64 %reader_count15, 0, !dbg !129
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !129
  %cond18 = trunc i64 %eq.i6417 to i1, !dbg !129
  br i1 %cond18, label %then19, label %else20, !dbg !129

then19:                                           ; preds = %merge
  %rw22 = load i64, ptr %rw, align 8, !dbg !130, !tbaa !6
  %s.ptr23 = inttoptr i64 %rw22 to ptr, !dbg !130
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 0, !dbg !130
  store i64 0, ptr %field24, align 8, !dbg !130
  br label %merge21, !dbg !130

else20:                                           ; preds = %merge
  br label %merge21, !dbg !130

merge21:                                          ; preds = %else20, %then19
  %ifval = phi i64 [ 0, %then19 ], [ 0, %else20 ], !dbg !130
  ret i64 1, !dbg !127

match.arm25:                                      ; preds = %match.next
  ret i64 0, !dbg !131

match.next27:                                     ; preds = %match.next
  %match.cmp29 = icmp eq i64 %tag, 2, !dbg !131
  br i1 %match.cmp29, label %match.arm28, label %match.end, !dbg !131

match.arm28:                                      ; preds = %match.next27
  ret i64 0, !dbg !126
}

define i64 @rwlock_release_write(i64 %0, i64 %1) !dbg !132 {
entry:
  %rw = alloca i64, align 8, !dbg !126
  store i64 %0, ptr %rw, align 8, !dbg !126
  %thread_id = alloca i64, align 8, !dbg !126
  store i64 %1, ptr %thread_id, align 8, !dbg !126
  %rw1 = load i64, ptr %rw, align 8, !dbg !126, !tbaa !6
  %s.ptr = inttoptr i64 %rw1 to ptr, !dbg !126
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !126
  %state = load i64, ptr %field, align 8, !dbg !126
  %match.res = alloca i64, align 8, !dbg !126
  store i64 0, ptr %match.res, align 8, !dbg !126
  %tag = and i64 %state, 255, !dbg !126
  %match.cmp = icmp eq i64 %tag, 2, !dbg !126
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !126

match.end:                                        ; preds = %match.next28
  %match.val = load i64, ptr %match.res, align 8, !dbg !133
  ret i64 %match.val, !dbg !133

match.arm:                                        ; preds = %entry
  %rw2 = load i64, ptr %rw, align 8, !dbg !126, !tbaa !6
  %s.ptr3 = inttoptr i64 %rw2 to ptr, !dbg !126
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !126
  %writer_thread = load i64, ptr %field4, align 8, !dbg !126
  %thread_id5 = load i64, ptr %thread_id, align 8, !dbg !126, !tbaa !6
  %ne = icmp ne i64 %writer_thread, %thread_id5, !dbg !126
  %ne.i64 = zext i1 %ne to i64, !dbg !126
  %cond = trunc i64 %ne.i64 to i1, !dbg !126
  br i1 %cond, label %then, label %else, !dbg !126

match.next:                                       ; preds = %entry
  %match.cmp27 = icmp eq i64 %tag, 0, !dbg !134
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !134

then:                                             ; preds = %match.arm
  ret i64 0, !dbg !135

else:                                             ; preds = %match.arm
  br label %merge, !dbg !135

merge:                                            ; preds = %else
  %rw6 = load i64, ptr %rw, align 8, !dbg !136, !tbaa !6
  %s.ptr7 = inttoptr i64 %rw6 to ptr, !dbg !136
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 2, !dbg !136
  store i64 0, ptr %field8, align 8, !dbg !136
  %rw9 = load i64, ptr %rw, align 8, !dbg !137, !tbaa !6
  %s.ptr10 = inttoptr i64 %rw9 to ptr, !dbg !137
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !137
  store i64 0, ptr %field11, align 8, !dbg !137
  %rw12 = load i64, ptr %rw, align 8, !dbg !137, !tbaa !6
  %s.ptr13 = inttoptr i64 %rw12 to ptr, !dbg !137
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 3, !dbg !137
  %write_wait_count = load i64, ptr %field14, align 8, !dbg !137
  %gt = icmp sgt i64 %write_wait_count, 0, !dbg !137
  %gt.i64 = zext i1 %gt to i64, !dbg !137
  %cond15 = trunc i64 %gt.i64 to i1, !dbg !137
  br i1 %cond15, label %then16, label %else17, !dbg !137

then16:                                           ; preds = %merge
  %rw19 = load i64, ptr %rw, align 8, !dbg !138, !tbaa !6
  %s.ptr20 = inttoptr i64 %rw19 to ptr, !dbg !138
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 3, !dbg !138
  %write_wait_count22 = load i64, ptr %field21, align 8, !dbg !138
  %sub = sub i64 %write_wait_count22, 1, !dbg !138
  %rw23 = load i64, ptr %rw, align 8, !dbg !138, !tbaa !6
  %s.ptr24 = inttoptr i64 %rw23 to ptr, !dbg !138
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 3, !dbg !138
  store i64 %sub, ptr %field25, align 8, !dbg !138
  br label %merge18, !dbg !138

else17:                                           ; preds = %merge
  br label %merge18, !dbg !138

merge18:                                          ; preds = %else17, %then16
  %ifval = phi i64 [ %sub, %then16 ], [ 0, %else17 ], !dbg !138
  ret i64 1, !dbg !134

match.arm26:                                      ; preds = %match.next
  ret i64 0, !dbg !139

match.next28:                                     ; preds = %match.next
  %match.cmp30 = icmp eq i64 %tag, 1, !dbg !139
  br i1 %match.cmp30, label %match.arm29, label %match.end, !dbg !139

match.arm29:                                      ; preds = %match.next28
  ret i64 0, !dbg !133
}

define i64 @rwlock_reader_count(i64 %0) !dbg !140 {
entry:
  %rw = alloca i64, align 8, !dbg !133
  store i64 %0, ptr %rw, align 8, !dbg !133
  %rw1 = load i64, ptr %rw, align 8, !dbg !141, !tbaa !6
  %s.ptr = inttoptr i64 %rw1 to ptr, !dbg !141
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !141
  %reader_count = load i64, ptr %field, align 8, !dbg !141
  ret i64 %reader_count, !dbg !141
}

define i64 @rwlock_is_write_locked(i64 %0) !dbg !142 {
entry:
  %rw = alloca i64, align 8, !dbg !141
  store i64 %0, ptr %rw, align 8, !dbg !141
  %rw1 = load i64, ptr %rw, align 8, !dbg !141, !tbaa !6
  %s.ptr = inttoptr i64 %rw1 to ptr, !dbg !141
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !141
  %state = load i64, ptr %field, align 8, !dbg !141
  %match.res = alloca i64, align 8, !dbg !141
  store i64 0, ptr %match.res, align 8, !dbg !141
  %tag = and i64 %state, 255, !dbg !141
  %match.cmp = icmp eq i64 %tag, 2, !dbg !141
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !141

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !143
  ret i64 %match.val, !dbg !143

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !144

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 0, !dbg !144
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !144

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !145

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 1, !dbg !145
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !145

match.arm5:                                       ; preds = %match.next4
  ret i64 0, !dbg !143
}

define i64 @semaphore_try_acquire(i64 %0) !dbg !146 {
entry:
  %sem = alloca i64, align 8, !dbg !143
  store i64 %0, ptr %sem, align 8, !dbg !143
  %sem1 = load i64, ptr %sem, align 8, !dbg !143, !tbaa !6
  %s.ptr = inttoptr i64 %sem1 to ptr, !dbg !143
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !143
  %permits = load i64, ptr %field, align 8, !dbg !143
  %eq = icmp eq i64 %permits, 0, !dbg !143
  %eq.i64 = zext i1 %eq to i64, !dbg !143
  %cond = trunc i64 %eq.i64 to i1, !dbg !143
  br i1 %cond, label %then, label %else, !dbg !143

then:                                             ; preds = %entry
  %sem2 = load i64, ptr %sem, align 8, !dbg !147, !tbaa !6
  %s.ptr3 = inttoptr i64 %sem2 to ptr, !dbg !147
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !147
  %waiters = load i64, ptr %field4, align 8, !dbg !147
  %add = add i64 %waiters, 1, !dbg !147
  %sem5 = load i64, ptr %sem, align 8, !dbg !147, !tbaa !6
  %s.ptr6 = inttoptr i64 %sem5 to ptr, !dbg !147
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !147
  store i64 %add, ptr %field7, align 8, !dbg !147
  ret i64 0, !dbg !148

else:                                             ; preds = %entry
  br label %merge, !dbg !148

merge:                                            ; preds = %else
  %sem8 = load i64, ptr %sem, align 8, !dbg !149, !tbaa !6
  %s.ptr9 = inttoptr i64 %sem8 to ptr, !dbg !149
  %field10 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !149
  %permits11 = load i64, ptr %field10, align 8, !dbg !149
  %sub = sub i64 %permits11, 1, !dbg !149
  %sem12 = load i64, ptr %sem, align 8, !dbg !149, !tbaa !6
  %s.ptr13 = inttoptr i64 %sem12 to ptr, !dbg !149
  %field14 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 0, !dbg !149
  store i64 %sub, ptr %field14, align 8, !dbg !149
  ret i64 1, !dbg !150
}

define i64 @semaphore_release(i64 %0) !dbg !151 {
entry:
  %sem = alloca i64, align 8, !dbg !150
  store i64 %0, ptr %sem, align 8, !dbg !150
  %sem1 = load i64, ptr %sem, align 8, !dbg !150, !tbaa !6
  %s.ptr = inttoptr i64 %sem1 to ptr, !dbg !150
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !150
  %permits = load i64, ptr %field, align 8, !dbg !150
  %sem2 = load i64, ptr %sem, align 8, !dbg !150, !tbaa !6
  %s.ptr3 = inttoptr i64 %sem2 to ptr, !dbg !150
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !150
  %max_permits = load i64, ptr %field4, align 8, !dbg !150
  %ge = icmp sge i64 %permits, %max_permits, !dbg !150
  %ge.i64 = zext i1 %ge to i64, !dbg !150
  %cond = trunc i64 %ge.i64 to i1, !dbg !150
  br i1 %cond, label %then, label %else, !dbg !150

then:                                             ; preds = %entry
  ret i64 0, !dbg !152

else:                                             ; preds = %entry
  br label %merge, !dbg !152

merge:                                            ; preds = %else
  %sem5 = load i64, ptr %sem, align 8, !dbg !153, !tbaa !6
  %s.ptr6 = inttoptr i64 %sem5 to ptr, !dbg !153
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !153
  %permits8 = load i64, ptr %field7, align 8, !dbg !153
  %add = add i64 %permits8, 1, !dbg !153
  %sem9 = load i64, ptr %sem, align 8, !dbg !153, !tbaa !6
  %s.ptr10 = inttoptr i64 %sem9 to ptr, !dbg !153
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !153
  store i64 %add, ptr %field11, align 8, !dbg !153
  %sem12 = load i64, ptr %sem, align 8, !dbg !153, !tbaa !6
  %s.ptr13 = inttoptr i64 %sem12 to ptr, !dbg !153
  %field14 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !153
  %waiters = load i64, ptr %field14, align 8, !dbg !153
  %gt = icmp sgt i64 %waiters, 0, !dbg !153
  %gt.i64 = zext i1 %gt to i64, !dbg !153
  %cond15 = trunc i64 %gt.i64 to i1, !dbg !153
  br i1 %cond15, label %then16, label %else17, !dbg !153

then16:                                           ; preds = %merge
  %sem19 = load i64, ptr %sem, align 8, !dbg !154, !tbaa !6
  %s.ptr20 = inttoptr i64 %sem19 to ptr, !dbg !154
  %field21 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 2, !dbg !154
  %waiters22 = load i64, ptr %field21, align 8, !dbg !154
  %sub = sub i64 %waiters22, 1, !dbg !154
  %sem23 = load i64, ptr %sem, align 8, !dbg !154, !tbaa !6
  %s.ptr24 = inttoptr i64 %sem23 to ptr, !dbg !154
  %field25 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 2, !dbg !154
  store i64 %sub, ptr %field25, align 8, !dbg !154
  br label %merge18, !dbg !154

else17:                                           ; preds = %merge
  br label %merge18, !dbg !154

merge18:                                          ; preds = %else17, %then16
  %ifval = phi i64 [ %sub, %then16 ], [ 0, %else17 ], !dbg !154
  ret i64 1, !dbg !155
}

define i64 @semaphore_available(i64 %0) !dbg !156 {
entry:
  %sem = alloca i64, align 8, !dbg !155
  store i64 %0, ptr %sem, align 8, !dbg !155
  %sem1 = load i64, ptr %sem, align 8, !dbg !157, !tbaa !6
  %s.ptr = inttoptr i64 %sem1 to ptr, !dbg !157
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !157
  %permits = load i64, ptr %field, align 8, !dbg !157
  ret i64 %permits, !dbg !157
}

define i64 @semaphore_acquire(i64 %0) !dbg !158 {
entry:
  %sem = alloca i64, align 8, !dbg !157
  store i64 %0, ptr %sem, align 8, !dbg !157
  %sem1 = load i64, ptr %sem, align 8, !dbg !157, !tbaa !6
  %call = call i64 @semaphore_try_acquire(i64 %sem1), !dbg !157
  %cond = trunc i64 %call to i1, !dbg !157
  br i1 %cond, label %then, label %else, !dbg !157

then:                                             ; preds = %entry
  ret i64 1, !dbg !159

else:                                             ; preds = %entry
  br label %merge, !dbg !159

merge:                                            ; preds = %else
  %sem2 = load i64, ptr %sem, align 8, !dbg !160, !tbaa !6
  %s.ptr = inttoptr i64 %sem2 to ptr, !dbg !160
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !160
  %waiters = load i64, ptr %field, align 8, !dbg !160
  %add = add i64 %waiters, 1, !dbg !160
  %sem3 = load i64, ptr %sem, align 8, !dbg !160, !tbaa !6
  %s.ptr4 = inttoptr i64 %sem3 to ptr, !dbg !160
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !160
  store i64 %add, ptr %field5, align 8, !dbg !160
  ret i64 0, !dbg !161
}

define i64 @barrier_arrive(i64 %0) !dbg !162 {
entry:
  %b = alloca i64, align 8, !dbg !161
  store i64 %0, ptr %b, align 8, !dbg !161
  %b1 = load i64, ptr %b, align 8, !dbg !163, !tbaa !6
  %s.ptr = inttoptr i64 %b1 to ptr, !dbg !163
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !163
  %count = load i64, ptr %field, align 8, !dbg !163
  %add = add i64 %count, 1, !dbg !163
  %b2 = load i64, ptr %b, align 8, !dbg !163, !tbaa !6
  %s.ptr3 = inttoptr i64 %b2 to ptr, !dbg !163
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !163
  store i64 %add, ptr %field4, align 8, !dbg !163
  %b5 = load i64, ptr %b, align 8, !dbg !163, !tbaa !6
  %s.ptr6 = inttoptr i64 %b5 to ptr, !dbg !163
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !163
  %count8 = load i64, ptr %field7, align 8, !dbg !163
  %b9 = load i64, ptr %b, align 8, !dbg !163, !tbaa !6
  %s.ptr10 = inttoptr i64 %b9 to ptr, !dbg !163
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !163
  %threshold = load i64, ptr %field11, align 8, !dbg !163
  %ge = icmp sge i64 %count8, %threshold, !dbg !163
  %ge.i64 = zext i1 %ge to i64, !dbg !163
  %cond = trunc i64 %ge.i64 to i1, !dbg !163
  br i1 %cond, label %then, label %else, !dbg !163

then:                                             ; preds = %entry
  %b12 = load i64, ptr %b, align 8, !dbg !164, !tbaa !6
  %s.ptr13 = inttoptr i64 %b12 to ptr, !dbg !164
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !164
  %generation = load i64, ptr %field14, align 8, !dbg !164
  %add15 = add i64 %generation, 1, !dbg !164
  %b16 = load i64, ptr %b, align 8, !dbg !164, !tbaa !6
  %s.ptr17 = inttoptr i64 %b16 to ptr, !dbg !164
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 2, !dbg !164
  store i64 %add15, ptr %field18, align 8, !dbg !164
  %b19 = load i64, ptr %b, align 8, !dbg !165, !tbaa !6
  %s.ptr20 = inttoptr i64 %b19 to ptr, !dbg !165
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 1, !dbg !165
  store i64 0, ptr %field21, align 8, !dbg !165
  %b22 = load i64, ptr %b, align 8, !dbg !166, !tbaa !6
  %s.ptr23 = inttoptr i64 %b22 to ptr, !dbg !166
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 3, !dbg !166
  store i64 0, ptr %field24, align 8, !dbg !166
  ret i64 1, !dbg !167

else:                                             ; preds = %entry
  br label %merge, !dbg !167

merge:                                            ; preds = %else
  ret i64 0, !dbg !168
}

define i64 @barrier_reset(i64 %0) !dbg !169 {
entry:
  %b = alloca i64, align 8, !dbg !168
  store i64 %0, ptr %b, align 8, !dbg !168
  %b1 = load i64, ptr %b, align 8, !dbg !170, !tbaa !6
  %s.ptr = inttoptr i64 %b1 to ptr, !dbg !170
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !170
  store i64 0, ptr %field, align 8, !dbg !170
  %b2 = load i64, ptr %b, align 8, !dbg !171, !tbaa !6
  %s.ptr3 = inttoptr i64 %b2 to ptr, !dbg !171
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !171
  store i64 0, ptr %field4, align 8, !dbg !171
  ret i64 0, !dbg !171
}

define i64 @barrier_waiting_count(i64 %0) !dbg !172 {
entry:
  %b = alloca i64, align 8, !dbg !171
  store i64 %0, ptr %b, align 8, !dbg !171
  %b1 = load i64, ptr %b, align 8, !dbg !173, !tbaa !6
  %s.ptr = inttoptr i64 %b1 to ptr, !dbg !173
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !173
  %count = load i64, ptr %field, align 8, !dbg !173
  ret i64 %count, !dbg !173
}

define i64 @barrier_wait(i64 %0) !dbg !174 {
entry:
  %b = alloca i64, align 8, !dbg !173
  store i64 %0, ptr %b, align 8, !dbg !173
  %b1 = load i64, ptr %b, align 8, !dbg !175, !tbaa !6
  %call = call i64 @barrier_arrive(i64 %b1), !dbg !175
  ret i64 %call, !dbg !175
}

define i64 @once_is_complete(i64 %0) !dbg !176 {
entry:
  %o = alloca i64, align 8, !dbg !175
  store i64 %0, ptr %o, align 8, !dbg !175
  %o1 = load i64, ptr %o, align 8, !dbg !175, !tbaa !6
  %s.ptr = inttoptr i64 %o1 to ptr, !dbg !175
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !175
  %state = load i64, ptr %field, align 8, !dbg !175
  %match.res = alloca i64, align 8, !dbg !175
  store i64 0, ptr %match.res, align 8, !dbg !175
  %tag = and i64 %state, 255, !dbg !175
  %match.cmp = icmp eq i64 %tag, 2, !dbg !175
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !175

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !177
  ret i64 %match.val, !dbg !177

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !178

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 0, !dbg !178
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !178

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !179

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 1, !dbg !179
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !179

match.arm5:                                       ; preds = %match.next4
  ret i64 0, !dbg !177
}

define i64 @once_set(i64 %0, i64 %1) !dbg !180 {
entry:
  %o = alloca i64, align 8, !dbg !177
  store i64 %0, ptr %o, align 8, !dbg !177
  %value = alloca i64, align 8, !dbg !177
  store i64 %1, ptr %value, align 8, !dbg !177
  %o1 = load i64, ptr %o, align 8, !dbg !177, !tbaa !6
  %s.ptr = inttoptr i64 %o1 to ptr, !dbg !177
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !177
  %state = load i64, ptr %field, align 8, !dbg !177
  %match.res = alloca i64, align 8, !dbg !177
  store i64 0, ptr %match.res, align 8, !dbg !177
  %tag = and i64 %state, 255, !dbg !177
  %match.cmp = icmp eq i64 %tag, 0, !dbg !177
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !177

match.end:                                        ; preds = %match.next14
  %match.val = load i64, ptr %match.res, align 8, !dbg !181
  ret i64 %match.val, !dbg !181

match.arm:                                        ; preds = %entry
  %o2 = load i64, ptr %o, align 8, !dbg !182, !tbaa !6
  %s.ptr3 = inttoptr i64 %o2 to ptr, !dbg !182
  %field4 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !182
  store i64 1, ptr %field4, align 8, !dbg !182
  %value5 = load i64, ptr %value, align 8, !dbg !183, !tbaa !6
  %o6 = load i64, ptr %o, align 8, !dbg !183, !tbaa !6
  %s.ptr7 = inttoptr i64 %o6 to ptr, !dbg !183
  %field8 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !183
  store i64 %value5, ptr %field8, align 8, !dbg !183
  %o9 = load i64, ptr %o, align 8, !dbg !184, !tbaa !6
  %s.ptr10 = inttoptr i64 %o9 to ptr, !dbg !184
  %field11 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !184
  store i64 2, ptr %field11, align 8, !dbg !184
  ret i64 1, !dbg !185

match.next:                                       ; preds = %entry
  %match.cmp13 = icmp eq i64 %tag, 1, !dbg !185
  br i1 %match.cmp13, label %match.arm12, label %match.next14, !dbg !185

match.arm12:                                      ; preds = %match.next
  ret i64 0, !dbg !186

match.next14:                                     ; preds = %match.next
  %match.cmp16 = icmp eq i64 %tag, 2, !dbg !186
  br i1 %match.cmp16, label %match.arm15, label %match.end, !dbg !186

match.arm15:                                      ; preds = %match.next14
  ret i64 0, !dbg !181
}

define i64 @once_get(i64 %0) !dbg !187 {
entry:
  %o = alloca i64, align 8, !dbg !181
  store i64 %0, ptr %o, align 8, !dbg !181
  %o1 = load i64, ptr %o, align 8, !dbg !188, !tbaa !6
  %s.ptr = inttoptr i64 %o1 to ptr, !dbg !188
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !188
  %value = load i64, ptr %field, align 8, !dbg !188
  ret i64 %value, !dbg !188
}

define i64 @memory_ordering_name(i64 %0) !dbg !189 {
entry:
  %order = alloca i64, align 8, !dbg !188
  store i64 %0, ptr %order, align 8, !dbg !188
  %order1 = load i64, ptr %order, align 8, !dbg !188, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !188
  store i64 0, ptr %match.res, align 8, !dbg !188
  %tag = and i64 %order1, 255, !dbg !188
  %match.cmp = icmp eq i64 %tag, 0, !dbg !188
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !188

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !190
  ret i64 %match.val, !dbg !190

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !191

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !191
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !191

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !192

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !192
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !192

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !193

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !193
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !193

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !194

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !194
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !194

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !190
}

define i64 @mutex_state_name(i64 %0) !dbg !195 {
entry:
  %state = alloca i64, align 8, !dbg !190
  store i64 %0, ptr %state, align 8, !dbg !190
  %state1 = load i64, ptr %state, align 8, !dbg !190, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !190
  store i64 0, ptr %match.res, align 8, !dbg !190
  %tag = and i64 %state1, 255, !dbg !190
  %match.cmp = icmp eq i64 %tag, 0, !dbg !190
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !190

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !196
  ret i64 %match.val, !dbg !196

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !197

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !197
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !197

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !198

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !198
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !198

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !196
}

define i64 @rwlock_state_name(i64 %0) !dbg !199 {
entry:
  %state = alloca i64, align 8, !dbg !196
  store i64 %0, ptr %state, align 8, !dbg !196
  %state1 = load i64, ptr %state, align 8, !dbg !196, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !196
  store i64 0, ptr %match.res, align 8, !dbg !196
  %tag = and i64 %state1, 255, !dbg !196
  %match.cmp = icmp eq i64 %tag, 0, !dbg !196
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !196

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !200
  ret i64 %match.val, !dbg !200

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !201

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !201
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !201

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !202

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !202
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !202

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !200
}

define i64 @barrier_state_name(i64 %0) !dbg !203 {
entry:
  %state = alloca i64, align 8, !dbg !200
  store i64 %0, ptr %state, align 8, !dbg !200
  %state1 = load i64, ptr %state, align 8, !dbg !200, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !200
  store i64 0, ptr %match.res, align 8, !dbg !200
  %tag = and i64 %state1, 255, !dbg !200
  %match.cmp = icmp eq i64 %tag, 0, !dbg !200
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !200

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !204
  ret i64 %match.val, !dbg !204

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !205

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !205
  br i1 %match.cmp3, label %match.arm2, label %match.end, !dbg !205

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !204
}

define i64 @once_state_name(i64 %0) !dbg !206 {
entry:
  %state = alloca i64, align 8, !dbg !204
  store i64 %0, ptr %state, align 8, !dbg !204
  %state1 = load i64, ptr %state, align 8, !dbg !204, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !204
  store i64 0, ptr %match.res, align 8, !dbg !204
  %tag = and i64 %state1, 255, !dbg !204
  %match.cmp = icmp eq i64 %tag, 0, !dbg !204
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !204

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !207
  ret i64 %match.val, !dbg !207

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !208

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !208
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !208

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !209

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !209
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !209

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !207
}

define i64 @mutex_summary(i64 %0) !dbg !210 {
entry:
  %m = alloca i64, align 8, !dbg !207
  store i64 %0, ptr %m, align 8, !dbg !207
  %m1 = load i64, ptr %m, align 8, !dbg !213, !tbaa !6
  %s.ptr = inttoptr i64 %m1 to ptr, !dbg !213
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !213
  %state = load i64, ptr %field, align 8, !dbg !213
  %call = call i64 @mutex_state_name(i64 %state), !dbg !213
  %sname = alloca i64, align 8, !dbg !213
  store i64 %call, ptr %sname, align 8, !dbg !213
    #dbg_declare(ptr %sname, !212, !DIExpression(), !214)
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 %call), !dbg !215
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !215
  %m3 = load i64, ptr %m, align 8, !dbg !215, !tbaa !6
  %s.ptr4 = inttoptr i64 %m3 to ptr, !dbg !215
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !215
  %owner_thread = load i64, ptr %field5, align 8, !dbg !215
  %istr = call i64 @__vela_i64_to_string(i64 %owner_thread), !dbg !215
  %concat6 = call i64 @__vela_string_concat(i64 %concat2, i64 %istr), !dbg !215
  %concat7 = call i64 @__vela_string_concat(i64 %concat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !215
  %m8 = load i64, ptr %m, align 8, !dbg !215, !tbaa !6
  %s.ptr9 = inttoptr i64 %m8 to ptr, !dbg !215
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !215
  %wait_count = load i64, ptr %field10, align 8, !dbg !215
  %istr11 = call i64 @__vela_i64_to_string(i64 %wait_count), !dbg !215
  %concat12 = call i64 @__vela_string_concat(i64 %concat7, i64 %istr11), !dbg !215
  %concat13 = call i64 @__vela_string_concat(i64 %concat12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !215
  %m14 = load i64, ptr %m, align 8, !dbg !215, !tbaa !6
  %s.ptr15 = inttoptr i64 %m14 to ptr, !dbg !215
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 3, !dbg !215
  %lock_count = load i64, ptr %field16, align 8, !dbg !215
  %istr17 = call i64 @__vela_i64_to_string(i64 %lock_count), !dbg !215
  %concat18 = call i64 @__vela_string_concat(i64 %concat13, i64 %istr17), !dbg !215
  %concat19 = call i64 @__vela_string_concat(i64 %concat18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !215
  ret i64 %concat19, !dbg !215
}

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_i64_to_string(i64)

define i64 @rwlock_summary(i64 %0) !dbg !216 {
entry:
  %rw = alloca i64, align 8, !dbg !215
  store i64 %0, ptr %rw, align 8, !dbg !215
  %rw1 = load i64, ptr %rw, align 8, !dbg !219, !tbaa !6
  %s.ptr = inttoptr i64 %rw1 to ptr, !dbg !219
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !219
  %state = load i64, ptr %field, align 8, !dbg !219
  %call = call i64 @rwlock_state_name(i64 %state), !dbg !219
  %sname = alloca i64, align 8, !dbg !219
  store i64 %call, ptr %sname, align 8, !dbg !219
    #dbg_declare(ptr %sname, !218, !DIExpression(), !220)
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 %call), !dbg !221
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !221
  %rw3 = load i64, ptr %rw, align 8, !dbg !221, !tbaa !6
  %s.ptr4 = inttoptr i64 %rw3 to ptr, !dbg !221
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !221
  %reader_count = load i64, ptr %field5, align 8, !dbg !221
  %istr = call i64 @__vela_i64_to_string(i64 %reader_count), !dbg !221
  %concat6 = call i64 @__vela_string_concat(i64 %concat2, i64 %istr), !dbg !221
  %concat7 = call i64 @__vela_string_concat(i64 %concat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !221
  %rw8 = load i64, ptr %rw, align 8, !dbg !221, !tbaa !6
  %s.ptr9 = inttoptr i64 %rw8 to ptr, !dbg !221
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !221
  %writer_thread = load i64, ptr %field10, align 8, !dbg !221
  %istr11 = call i64 @__vela_i64_to_string(i64 %writer_thread), !dbg !221
  %concat12 = call i64 @__vela_string_concat(i64 %concat7, i64 %istr11), !dbg !221
  %concat13 = call i64 @__vela_string_concat(i64 %concat12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !221
  %rw14 = load i64, ptr %rw, align 8, !dbg !221, !tbaa !6
  %s.ptr15 = inttoptr i64 %rw14 to ptr, !dbg !221
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 3, !dbg !221
  %write_wait_count = load i64, ptr %field16, align 8, !dbg !221
  %istr17 = call i64 @__vela_i64_to_string(i64 %write_wait_count), !dbg !221
  %concat18 = call i64 @__vela_string_concat(i64 %concat13, i64 %istr17), !dbg !221
  %concat19 = call i64 @__vela_string_concat(i64 %concat18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !221
  ret i64 %concat19, !dbg !221
}

define i64 @semaphore_summary(i64 %0) !dbg !222 {
entry:
  %sem = alloca i64, align 8, !dbg !221
  store i64 %0, ptr %sem, align 8, !dbg !221
  %sem1 = load i64, ptr %sem, align 8, !dbg !223, !tbaa !6
  %s.ptr = inttoptr i64 %sem1 to ptr, !dbg !223
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !223
  %permits = load i64, ptr %field, align 8, !dbg !223
  %istr = call i64 @__vela_i64_to_string(i64 %permits), !dbg !223
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), i64 %istr), !dbg !223
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !223
  %sem3 = load i64, ptr %sem, align 8, !dbg !223, !tbaa !6
  %s.ptr4 = inttoptr i64 %sem3 to ptr, !dbg !223
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !223
  %max_permits = load i64, ptr %field5, align 8, !dbg !223
  %istr6 = call i64 @__vela_i64_to_string(i64 %max_permits), !dbg !223
  %concat7 = call i64 @__vela_string_concat(i64 %concat2, i64 %istr6), !dbg !223
  %concat8 = call i64 @__vela_string_concat(i64 %concat7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !223
  %sem9 = load i64, ptr %sem, align 8, !dbg !223, !tbaa !6
  %s.ptr10 = inttoptr i64 %sem9 to ptr, !dbg !223
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !223
  %waiters = load i64, ptr %field11, align 8, !dbg !223
  %istr12 = call i64 @__vela_i64_to_string(i64 %waiters), !dbg !223
  %concat13 = call i64 @__vela_string_concat(i64 %concat8, i64 %istr12), !dbg !223
  %concat14 = call i64 @__vela_string_concat(i64 %concat13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !223
  ret i64 %concat14, !dbg !223
}

define i64 @barrier_summary(i64 %0) !dbg !224 {
entry:
  %b = alloca i64, align 8, !dbg !223
  store i64 %0, ptr %b, align 8, !dbg !223
  %b1 = load i64, ptr %b, align 8, !dbg !227, !tbaa !6
  %s.ptr = inttoptr i64 %b1 to ptr, !dbg !227
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !227
  %state = load i64, ptr %field, align 8, !dbg !227
  %call = call i64 @barrier_state_name(i64 %state), !dbg !227
  %sname = alloca i64, align 8, !dbg !227
  store i64 %call, ptr %sname, align 8, !dbg !227
    #dbg_declare(ptr %sname, !226, !DIExpression(), !228)
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), i64 %call), !dbg !229
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !229
  %b3 = load i64, ptr %b, align 8, !dbg !229, !tbaa !6
  %s.ptr4 = inttoptr i64 %b3 to ptr, !dbg !229
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !229
  %count = load i64, ptr %field5, align 8, !dbg !229
  %istr = call i64 @__vela_i64_to_string(i64 %count), !dbg !229
  %concat6 = call i64 @__vela_string_concat(i64 %concat2, i64 %istr), !dbg !229
  %concat7 = call i64 @__vela_string_concat(i64 %concat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !229
  %b8 = load i64, ptr %b, align 8, !dbg !229, !tbaa !6
  %s.ptr9 = inttoptr i64 %b8 to ptr, !dbg !229
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !229
  %threshold = load i64, ptr %field10, align 8, !dbg !229
  %istr11 = call i64 @__vela_i64_to_string(i64 %threshold), !dbg !229
  %concat12 = call i64 @__vela_string_concat(i64 %concat7, i64 %istr11), !dbg !229
  %concat13 = call i64 @__vela_string_concat(i64 %concat12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !229
  %b14 = load i64, ptr %b, align 8, !dbg !229, !tbaa !6
  %s.ptr15 = inttoptr i64 %b14 to ptr, !dbg !229
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 2, !dbg !229
  %generation = load i64, ptr %field16, align 8, !dbg !229
  %istr17 = call i64 @__vela_i64_to_string(i64 %generation), !dbg !229
  %concat18 = call i64 @__vela_string_concat(i64 %concat13, i64 %istr17), !dbg !229
  %concat19 = call i64 @__vela_string_concat(i64 %concat18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !229
  ret i64 %concat19, !dbg !229
}

define i64 @once_summary(i64 %0) !dbg !230 {
entry:
  %o = alloca i64, align 8, !dbg !229
  store i64 %0, ptr %o, align 8, !dbg !229
  %o1 = load i64, ptr %o, align 8, !dbg !233, !tbaa !6
  %s.ptr = inttoptr i64 %o1 to ptr, !dbg !233
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !233
  %state = load i64, ptr %field, align 8, !dbg !233
  %call = call i64 @once_state_name(i64 %state), !dbg !233
  %sname = alloca i64, align 8, !dbg !233
  store i64 %call, ptr %sname, align 8, !dbg !233
    #dbg_declare(ptr %sname, !232, !DIExpression(), !234)
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), i64 %call), !dbg !235
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !235
  %o3 = load i64, ptr %o, align 8, !dbg !235, !tbaa !6
  %s.ptr4 = inttoptr i64 %o3 to ptr, !dbg !235
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !235
  %value = load i64, ptr %field5, align 8, !dbg !235
  %istr = call i64 @__vela_i64_to_string(i64 %value), !dbg !235
  %concat6 = call i64 @__vela_string_concat(i64 %concat2, i64 %istr), !dbg !235
  %concat7 = call i64 @__vela_string_concat(i64 %concat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !235
  ret i64 %concat7, !dbg !235
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/sync/sync.vl", directory: ".")
!2 = distinct !DISubprogram(name: "new_atomic_u64", linkageName: "new_atomic_u64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 113, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "new_atomic_bool", linkageName: "new_atomic_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !11)
!11 = !{!12}
!12 = !DILocalVariable(name: "raw", scope: !10, file: !1, line: 119, type: !13)
!13 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!14 = !DILocation(line: 119, column: 5, scope: !10)
!15 = !DILocation(line: 119, scope: !10)
!16 = !DILocation(line: 121, column: 13, scope: !10)
!17 = !DILocation(line: 123, column: 5, scope: !10)
!18 = distinct !DISubprogram(name: "new_mutex", linkageName: "new_mutex", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 133, column: 5, scope: !18)
!20 = distinct !DISubprogram(name: "new_rwlock", linkageName: "new_rwlock", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 142, column: 5, scope: !20)
!22 = distinct !DISubprogram(name: "new_semaphore", linkageName: "new_semaphore", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !23)
!23 = !{!24}
!24 = !DILocalVariable(name: "effective_max", scope: !22, file: !1, line: 151, type: !13)
!25 = !DILocation(line: 151, column: 5, scope: !22)
!26 = !DILocation(line: 151, scope: !22)
!27 = !DILocation(line: 153, column: 23, scope: !22)
!28 = !DILocation(line: 156, column: 23, scope: !22)
!29 = !DILocation(line: 158, column: 5, scope: !22)
!30 = distinct !DISubprogram(name: "new_barrier", linkageName: "new_barrier", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !31)
!31 = !{!32}
!32 = !DILocalVariable(name: "effective_threshold", scope: !30, file: !1, line: 166, type: !13)
!33 = !DILocation(line: 166, column: 5, scope: !30)
!34 = !DILocation(line: 166, scope: !30)
!35 = !DILocation(line: 168, column: 29, scope: !30)
!36 = !DILocation(line: 170, column: 5, scope: !30)
!37 = distinct !DISubprogram(name: "new_once", linkageName: "new_once", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!38 = !DILocation(line: 179, column: 5, scope: !37)
!39 = distinct !DISubprogram(name: "atomic_load", linkageName: "atomic_load", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!40 = !DILocation(line: 191, column: 5, scope: !39)
!41 = distinct !DISubprogram(name: "atomic_store", linkageName: "atomic_store", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!42 = !DILocation(line: 196, column: 13, scope: !41)
!43 = distinct !DISubprogram(name: "atomic_fetch_add", linkageName: "atomic_fetch_add", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !44)
!44 = !{!45}
!45 = !DILocalVariable(name: "old", scope: !43, file: !1, line: 201, type: !13)
!46 = !DILocation(line: 201, column: 5, scope: !43)
!47 = !DILocation(line: 201, scope: !43)
!48 = !DILocation(line: 202, column: 13, scope: !43)
!49 = !DILocation(line: 203, column: 5, scope: !43)
!50 = distinct !DISubprogram(name: "atomic_fetch_sub", linkageName: "atomic_fetch_sub", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !51)
!51 = !{!52}
!52 = !DILocalVariable(name: "old", scope: !50, file: !1, line: 208, type: !13)
!53 = !DILocation(line: 208, column: 5, scope: !50)
!54 = !DILocation(line: 208, scope: !50)
!55 = !DILocation(line: 209, column: 13, scope: !50)
!56 = !DILocation(line: 210, column: 5, scope: !50)
!57 = distinct !DISubprogram(name: "atomic_compare_swap", linkageName: "atomic_compare_swap", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!58 = !DILocation(line: 216, column: 17, scope: !57)
!59 = !DILocation(line: 217, column: 9, scope: !57)
!60 = !DILocation(line: 219, column: 5, scope: !57)
!61 = distinct !DISubprogram(name: "atomic_bool_load", linkageName: "atomic_bool_load", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!62 = !DILocation(line: 229, column: 9, scope: !61)
!63 = !DILocation(line: 231, column: 5, scope: !61)
!64 = distinct !DISubprogram(name: "atomic_bool_store", linkageName: "atomic_bool_store", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!65 = !DILocation(line: 237, column: 17, scope: !64)
!66 = !DILocation(line: 239, column: 17, scope: !64)
!67 = distinct !DISubprogram(name: "atomic_bool_swap", linkageName: "atomic_bool_swap", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !68)
!68 = !{!69}
!69 = !DILocalVariable(name: "old", scope: !67, file: !1, line: 245, type: !13)
!70 = !DILocation(line: 245, column: 5, scope: !67)
!71 = !DILocation(line: 245, scope: !67)
!72 = !DILocation(line: 247, column: 17, scope: !67)
!73 = !DILocation(line: 249, column: 17, scope: !67)
!74 = !DILocation(line: 252, column: 9, scope: !67)
!75 = !DILocation(line: 254, column: 5, scope: !67)
!76 = distinct !DISubprogram(name: "mutex_try_lock", linkageName: "mutex_try_lock", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!77 = !DILocation(line: 276, column: 13, scope: !76)
!78 = !DILocation(line: 264, column: 21, scope: !76)
!79 = !DILocation(line: 265, column: 28, scope: !76)
!80 = !DILocation(line: 266, column: 26, scope: !76)
!81 = !DILocation(line: 267, column: 13, scope: !76)
!82 = !DILocation(line: 273, column: 13, scope: !76)
!83 = distinct !DISubprogram(name: "mutex_unlock", linkageName: "mutex_unlock", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!84 = !DILocation(line: 283, column: 9, scope: !83)
!85 = !DILocation(line: 301, column: 13, scope: !83)
!86 = !DILocation(line: 287, column: 13, scope: !83)
!87 = !DILocation(line: 290, column: 21, scope: !83)
!88 = !DILocation(line: 291, column: 28, scope: !83)
!89 = !DILocation(line: 292, column: 13, scope: !83)
!90 = !DILocation(line: 298, column: 21, scope: !83)
!91 = !DILocation(line: 299, column: 28, scope: !83)
!92 = !DILocation(line: 300, column: 26, scope: !83)
!93 = distinct !DISubprogram(name: "mutex_is_locked", linkageName: "mutex_is_locked", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!94 = !DILocation(line: 310, column: 35, scope: !93)
!95 = !DILocation(line: 308, column: 34, scope: !93)
!96 = !DILocation(line: 309, column: 32, scope: !93)
!97 = distinct !DISubprogram(name: "mutex_owner", linkageName: "mutex_owner", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!98 = !DILocation(line: 315, column: 5, scope: !97)
!99 = distinct !DISubprogram(name: "mutex_lock", linkageName: "mutex_lock", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !100)
!100 = !{!101, !102}
!101 = !DILocalVariable(name: "attempts", scope: !99, file: !1, line: 322, type: !13)
!102 = !DILocalVariable(name: "acquired", scope: !99, file: !1, line: 323, type: !13)
!103 = !DILocation(line: 322, column: 5, scope: !99)
!104 = !DILocation(line: 322, scope: !99)
!105 = !DILocation(line: 323, column: 5, scope: !99)
!106 = !DILocation(line: 323, scope: !99)
!107 = !DILocation(line: 325, column: 18, scope: !99)
!108 = !DILocation(line: 328, column: 22, scope: !99)
!109 = !DILocation(line: 329, column: 17, scope: !99)
!110 = distinct !DISubprogram(name: "rwlock_try_read", linkageName: "rwlock_try_read", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!111 = !DILocation(line: 352, column: 13, scope: !110)
!112 = !DILocation(line: 343, column: 22, scope: !110)
!113 = !DILocation(line: 344, column: 29, scope: !110)
!114 = !DILocation(line: 345, column: 13, scope: !110)
!115 = !DILocation(line: 348, column: 29, scope: !110)
!116 = !DILocation(line: 349, column: 13, scope: !110)
!117 = distinct !DISubprogram(name: "rwlock_try_write", linkageName: "rwlock_try_write", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!118 = !DILocation(line: 370, column: 13, scope: !117)
!119 = !DILocation(line: 360, column: 22, scope: !117)
!120 = !DILocation(line: 361, column: 30, scope: !117)
!121 = !DILocation(line: 362, column: 13, scope: !117)
!122 = !DILocation(line: 365, column: 33, scope: !117)
!123 = !DILocation(line: 366, column: 13, scope: !117)
!124 = !DILocation(line: 369, column: 33, scope: !117)
!125 = distinct !DISubprogram(name: "rwlock_release_read", linkageName: "rwlock_release_read", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!126 = !DILocation(line: 391, column: 13, scope: !125)
!127 = !DILocation(line: 385, column: 13, scope: !125)
!128 = !DILocation(line: 379, column: 17, scope: !125)
!129 = !DILocation(line: 381, column: 29, scope: !125)
!130 = !DILocation(line: 383, column: 26, scope: !125)
!131 = !DILocation(line: 388, column: 13, scope: !125)
!132 = distinct !DISubprogram(name: "rwlock_release_write", linkageName: "rwlock_release_write", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!133 = !DILocation(line: 413, column: 13, scope: !132)
!134 = !DILocation(line: 407, column: 13, scope: !132)
!135 = !DILocation(line: 400, column: 17, scope: !132)
!136 = !DILocation(line: 402, column: 30, scope: !132)
!137 = !DILocation(line: 403, column: 22, scope: !132)
!138 = !DILocation(line: 405, column: 37, scope: !132)
!139 = !DILocation(line: 410, column: 13, scope: !132)
!140 = distinct !DISubprogram(name: "rwlock_reader_count", linkageName: "rwlock_reader_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!141 = !DILocation(line: 419, column: 5, scope: !140)
!142 = distinct !DISubprogram(name: "rwlock_is_write_locked", linkageName: "rwlock_is_write_locked", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!143 = !DILocation(line: 426, column: 34, scope: !142)
!144 = !DILocation(line: 424, column: 34, scope: !142)
!145 = !DILocation(line: 425, column: 31, scope: !142)
!146 = distinct !DISubprogram(name: "semaphore_try_acquire", linkageName: "semaphore_try_acquire", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!147 = !DILocation(line: 436, column: 21, scope: !146)
!148 = !DILocation(line: 437, column: 9, scope: !146)
!149 = !DILocation(line: 439, column: 17, scope: !146)
!150 = !DILocation(line: 440, column: 5, scope: !146)
!151 = distinct !DISubprogram(name: "semaphore_release", linkageName: "semaphore_release", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!152 = !DILocation(line: 445, column: 9, scope: !151)
!153 = !DILocation(line: 447, column: 17, scope: !151)
!154 = !DILocation(line: 449, column: 21, scope: !151)
!155 = !DILocation(line: 451, column: 5, scope: !151)
!156 = distinct !DISubprogram(name: "semaphore_available", linkageName: "semaphore_available", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!157 = !DILocation(line: 455, column: 5, scope: !156)
!158 = distinct !DISubprogram(name: "semaphore_acquire", linkageName: "semaphore_acquire", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!159 = !DILocation(line: 462, column: 9, scope: !158)
!160 = !DILocation(line: 464, column: 17, scope: !158)
!161 = !DILocation(line: 467, column: 5, scope: !158)
!162 = distinct !DISubprogram(name: "barrier_arrive", linkageName: "barrier_arrive", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!163 = !DILocation(line: 475, column: 13, scope: !162)
!164 = !DILocation(line: 478, column: 22, scope: !162)
!165 = !DILocation(line: 479, column: 17, scope: !162)
!166 = !DILocation(line: 480, column: 17, scope: !162)
!167 = !DILocation(line: 481, column: 9, scope: !162)
!168 = !DILocation(line: 483, column: 5, scope: !162)
!169 = distinct !DISubprogram(name: "barrier_reset", linkageName: "barrier_reset", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!170 = !DILocation(line: 487, column: 13, scope: !169)
!171 = !DILocation(line: 488, column: 13, scope: !169)
!172 = distinct !DISubprogram(name: "barrier_waiting_count", linkageName: "barrier_waiting_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!173 = !DILocation(line: 492, column: 5, scope: !172)
!174 = distinct !DISubprogram(name: "barrier_wait", linkageName: "barrier_wait", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!175 = !DILocation(line: 499, column: 5, scope: !174)
!176 = distinct !DISubprogram(name: "once_is_complete", linkageName: "once_is_complete", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!177 = !DILocation(line: 512, column: 37, scope: !176)
!178 = !DILocation(line: 510, column: 33, scope: !176)
!179 = !DILocation(line: 511, column: 38, scope: !176)
!180 = distinct !DISubprogram(name: "once_set", linkageName: "once_set", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!181 = !DILocation(line: 528, column: 13, scope: !180)
!182 = !DILocation(line: 519, column: 21, scope: !180)
!183 = !DILocation(line: 520, column: 21, scope: !180)
!184 = !DILocation(line: 521, column: 21, scope: !180)
!185 = !DILocation(line: 522, column: 13, scope: !180)
!186 = !DILocation(line: 525, column: 13, scope: !180)
!187 = distinct !DISubprogram(name: "once_get", linkageName: "once_get", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!188 = !DILocation(line: 534, column: 5, scope: !187)
!189 = distinct !DISubprogram(name: "memory_ordering_name", linkageName: "memory_ordering_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!190 = !DILocation(line: 547, column: 36, scope: !189)
!191 = !DILocation(line: 543, column: 37, scope: !189)
!192 = !DILocation(line: 544, column: 37, scope: !189)
!193 = !DILocation(line: 545, column: 37, scope: !189)
!194 = !DILocation(line: 546, column: 36, scope: !189)
!195 = distinct !DISubprogram(name: "mutex_state_name", linkageName: "mutex_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!196 = !DILocation(line: 555, column: 35, scope: !195)
!197 = !DILocation(line: 553, column: 34, scope: !195)
!198 = !DILocation(line: 554, column: 32, scope: !195)
!199 = distinct !DISubprogram(name: "rwlock_state_name", linkageName: "rwlock_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!200 = !DILocation(line: 563, column: 34, scope: !199)
!201 = !DILocation(line: 561, column: 31, scope: !199)
!202 = !DILocation(line: 562, column: 34, scope: !199)
!203 = distinct !DISubprogram(name: "barrier_state_name", linkageName: "barrier_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!204 = !DILocation(line: 570, column: 36, scope: !203)
!205 = !DILocation(line: 569, column: 35, scope: !203)
!206 = distinct !DISubprogram(name: "once_state_name", linkageName: "once_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!207 = !DILocation(line: 578, column: 33, scope: !206)
!208 = !DILocation(line: 576, column: 38, scope: !206)
!209 = !DILocation(line: 577, column: 37, scope: !206)
!210 = distinct !DISubprogram(name: "mutex_summary", linkageName: "mutex_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !211)
!211 = !{!212}
!212 = !DILocalVariable(name: "sname", scope: !210, file: !1, line: 587, type: !13)
!213 = !DILocation(line: 587, column: 5, scope: !210)
!214 = !DILocation(line: 587, scope: !210)
!215 = !DILocation(line: 588, column: 5, scope: !210)
!216 = distinct !DISubprogram(name: "rwlock_summary", linkageName: "rwlock_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !217)
!217 = !{!218}
!218 = !DILocalVariable(name: "sname", scope: !216, file: !1, line: 592, type: !13)
!219 = !DILocation(line: 592, column: 5, scope: !216)
!220 = !DILocation(line: 592, scope: !216)
!221 = !DILocation(line: 593, column: 5, scope: !216)
!222 = distinct !DISubprogram(name: "semaphore_summary", linkageName: "semaphore_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!223 = !DILocation(line: 597, column: 5, scope: !222)
!224 = distinct !DISubprogram(name: "barrier_summary", linkageName: "barrier_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !225)
!225 = !{!226}
!226 = !DILocalVariable(name: "sname", scope: !224, file: !1, line: 601, type: !13)
!227 = !DILocation(line: 601, column: 5, scope: !224)
!228 = !DILocation(line: 601, scope: !224)
!229 = !DILocation(line: 602, column: 5, scope: !224)
!230 = distinct !DISubprogram(name: "once_summary", linkageName: "once_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !231)
!231 = !{!232}
!232 = !DILocalVariable(name: "sname", scope: !230, file: !1, line: 606, type: !13)
!233 = !DILocation(line: 606, column: 5, scope: !230)
!234 = !DILocation(line: 606, scope: !230)
!235 = !DILocation(line: 607, column: 5, scope: !230)
