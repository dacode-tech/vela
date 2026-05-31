; ModuleID = 'bootstrap/stage2/src/checker/async_check.vl'
source_filename = "bootstrap/stage2/src/checker/async_check.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"Pure\00" }>
@.vstr.1 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"IO\00" }>
@.vstr.2 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"Async\00" }>
@.vstr.3 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"Blocking\00" }>
@.vstr.4 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"NoPanic\00" }>
@.vstr.5 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"Alloc\00" }>
@.vstr.6 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"SyncFunction\00" }>
@.vstr.7 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"AsyncFunction\00" }>
@.vstr.8 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"TaskGroupBody\00" }>
@.vstr.9 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"TopLevel\00" }>
@.vstr.10 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"AwaitOutsideAsync\00" }>
@.vstr.11 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"AsyncCallWithoutAwait\00" }>
@.vstr.12 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"BlockingInAsync\00" }>
@.vstr.13 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"IOWithoutAnnotation\00" }>
@.vstr.14 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"SpawnOutsideTaskGroup\00" }>
@.vstr.15 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"EffectMismatch\00" }>
@.vstr.16 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"EffectSet(pure)\00" }>
@.vstr.17 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"EffectSet(io=\00" }>
@.vstr.18 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", async=\00" }>
@.vstr.19 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c", blocking=\00" }>
@.vstr.20 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c", no_panic=\00" }>
@.vstr.21 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", alloc=\00" }>
@.vstr.22 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.23 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.24 = internal constant <{ i64, [46 x i8] }> <{ i64 45, [46 x i8] c"await can only be used inside async functions\00" }>
@.vstr.25 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"blocking call inside async function\00" }>
@.vstr.26 = internal constant <{ i64, [54 x i8] }> <{ i64 53, [54 x i8] c"IO operation in function without io effect annotation\00" }>
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.29 = internal constant <{ i64, [48 x i8] }> <{ i64 47, [48 x i8] c"spawn can only be used inside a taskgroup block\00" }>
@.vstr.30 = internal constant <{ i64, [49 x i8] }> <{ i64 48, [49 x i8] c"callee requires io effect not declared on caller\00" }>
@.vstr.31 = internal constant <{ i64, [53 x i8] }> <{ i64 52, [53 x i8] c"awaited async callee requires async effect on caller\00" }>
@.vstr.32 = internal constant <{ i64, [55 x i8] }> <{ i64 54, [55 x i8] c"callee requires blocking effect not declared on caller\00" }>
@.vstr.33 = internal constant <{ i64, [52 x i8] }> <{ i64 51, [52 x i8] c"callee requires alloc effect not declared on caller\00" }>
@.vstr.34 = internal constant <{ i64, [48 x i8] }> <{ i64 47, [48 x i8] c"caller guarantees no_panic but callee may panic\00" }>
@.vstr.35 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.36 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"AsyncChecker(context=\00" }>
@.vstr.37 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c", effects=\00" }>
@.vstr.38 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c", errors=\00" }>
@.vstr.39 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c", warnings=\00" }>
@.vstr.40 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", depth=\00" }>
@.vstr.41 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>

define i64 @EffectKind.Pure() {
entry:
  ret i64 0
}

define i64 @EffectKind.IO() {
entry:
  ret i64 1
}

define i64 @EffectKind.Async() {
entry:
  ret i64 2
}

define i64 @EffectKind.Blocking() {
entry:
  ret i64 3
}

define i64 @EffectKind.NoPanic() {
entry:
  ret i64 4
}

define i64 @EffectKind.Alloc() {
entry:
  ret i64 5
}

define i64 @EffectSet.__field_get_has_io(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %has_io = load i64, ptr %f.ptr, align 8
  ret i64 %has_io
}

define i64 @EffectSet.__field_set_has_io(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @EffectSet.__field_get_has_async(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %has_async = load i64, ptr %f.ptr, align 8
  ret i64 %has_async
}

define i64 @EffectSet.__field_set_has_async(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @EffectSet.__field_get_has_blocking(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %has_blocking = load i64, ptr %f.ptr, align 8
  ret i64 %has_blocking
}

define i64 @EffectSet.__field_set_has_blocking(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @EffectSet.__field_get_has_no_panic(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %has_no_panic = load i64, ptr %f.ptr, align 8
  ret i64 %has_no_panic
}

define i64 @EffectSet.__field_set_has_no_panic(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @EffectSet.__field_get_has_alloc(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %has_alloc = load i64, ptr %f.ptr, align 8
  ret i64 %has_alloc
}

define i64 @EffectSet.__field_set_has_alloc(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsyncContext.SyncFunction() {
entry:
  ret i64 0
}

define i64 @AsyncContext.AsyncFunction() {
entry:
  ret i64 1
}

define i64 @AsyncContext.TaskGroupBody() {
entry:
  ret i64 2
}

define i64 @AsyncContext.TopLevel() {
entry:
  ret i64 3
}

define i64 @AsyncCheckError.AwaitOutsideAsync() {
entry:
  ret i64 0
}

define i64 @AsyncCheckError.AsyncCallWithoutAwait() {
entry:
  ret i64 1
}

define i64 @AsyncCheckError.BlockingInAsync() {
entry:
  ret i64 2
}

define i64 @AsyncCheckError.IOWithoutAnnotation() {
entry:
  ret i64 3
}

define i64 @AsyncCheckError.SpawnOutsideTaskGroup() {
entry:
  ret i64 4
}

define i64 @AsyncCheckError.EffectMismatch() {
entry:
  ret i64 5
}

define i64 @AsyncCheckResult.__field_get_is_valid(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %is_valid = load i64, ptr %f.ptr, align 8
  ret i64 %is_valid
}

define i64 @AsyncCheckResult.__field_set_is_valid(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsyncCheckResult.__field_get_error_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %error_kind = load i64, ptr %f.ptr, align 8
  ret i64 %error_kind
}

define i64 @AsyncCheckResult.__field_set_error_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsyncCheckResult.__field_get_source_line(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %source_line = load i64, ptr %f.ptr, align 8
  ret i64 %source_line
}

define i64 @AsyncCheckResult.__field_set_source_line(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsyncCheckResult.__field_get_source_col(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %source_col = load i64, ptr %f.ptr, align 8
  ret i64 %source_col
}

define i64 @AsyncCheckResult.__field_set_source_col(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsyncCheckResult.__field_get_message(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %message = load i64, ptr %f.ptr, align 8
  ret i64 %message
}

define i64 @AsyncCheckResult.__field_set_message(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsyncChecker.__field_get_context(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %context = load i64, ptr %f.ptr, align 8
  ret i64 %context
}

define i64 @AsyncChecker.__field_set_context(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsyncChecker.__field_get_current_effects(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %current_effects = load i64, ptr %f.ptr, align 8
  ret i64 %current_effects
}

define i64 @AsyncChecker.__field_set_current_effects(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsyncChecker.__field_get_errors(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %errors = load i64, ptr %f.ptr, align 8
  ret i64 %errors
}

define i64 @AsyncChecker.__field_set_errors(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsyncChecker.__field_get_warnings(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %warnings = load i64, ptr %f.ptr, align 8
  ret i64 %warnings
}

define i64 @AsyncChecker.__field_set_warnings(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsyncChecker.__field_get_taskgroup_depth(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %taskgroup_depth = load i64, ptr %f.ptr, align 8
  ret i64 %taskgroup_depth
}

define i64 @AsyncChecker.__field_set_taskgroup_depth(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsyncChecker.__field_get_async_depth(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %async_depth = load i64, ptr %f.ptr, align 8
  ret i64 %async_depth
}

define i64 @AsyncChecker.__field_set_async_depth(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @effect_kind_name(i64 %0) !dbg !2 {
entry:
  %kind = alloca i64, align 8
  store i64 %0, ptr %kind, align 8
  %kind1 = load i64, ptr %kind, align 8, !tbaa !5
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %kind1, 255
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
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !11

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !11
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !11

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !12

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !12
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !12

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !13

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !13
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !13

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !14

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !14
  br i1 %match.cmp15, label %match.arm14, label %match.end, !dbg !14

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !9
}

define i64 @async_context_name(i64 %0) !dbg !15 {
entry:
  %ctx = alloca i64, align 8, !dbg !9
  store i64 %0, ptr %ctx, align 8, !dbg !9
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !9, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !9
  store i64 0, ptr %match.res, align 8, !dbg !9
  %tag = and i64 %ctx1, 255, !dbg !9
  %match.cmp = icmp eq i64 %tag, 0, !dbg !9
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !9

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !16
  ret i64 %match.val, !dbg !16

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !17

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !17
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !17

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !18

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !18
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !18

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !19

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !19
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !19

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !16
}

define i64 @async_check_error_name(i64 %0) !dbg !20 {
entry:
  %err = alloca i64, align 8, !dbg !16
  store i64 %0, ptr %err, align 8, !dbg !16
  %err1 = load i64, ptr %err, align 8, !dbg !16, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !16
  store i64 0, ptr %match.res, align 8, !dbg !16
  %tag = and i64 %err1, 255, !dbg !16
  %match.cmp = icmp eq i64 %tag, 0, !dbg !16
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !16

match.end:                                        ; preds = %match.next13
  %match.val = load i64, ptr %match.res, align 8, !dbg !21
  ret i64 %match.val, !dbg !21

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !22

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !22
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !22

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !23

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !23
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !23

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !24

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !24
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !24

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !25

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !25
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !25

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !26

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !26
  br i1 %match.cmp15, label %match.arm14, label %match.end, !dbg !26

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !21
}

define i64 @new_effect_set() !dbg !27 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !28
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !28
  store i64 0, ptr %field, align 8, !dbg !28
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !28
  store i64 0, ptr %field1, align 8, !dbg !28
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !28
  store i64 0, ptr %field2, align 8, !dbg !28
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !28
  store i64 0, ptr %field3, align 8, !dbg !28
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !28
  store i64 0, ptr %field4, align 8, !dbg !28
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !28
  ret i64 %struct.i64, !dbg !28
}

declare noalias ptr @malloc(i32)

define i64 @effect_set_is_pure(i64 %0) !dbg !29 {
entry:
  %set = alloca i64, align 8, !dbg !28
  store i64 %0, ptr %set, align 8, !dbg !28
  %set1 = load i64, ptr %set, align 8, !dbg !28, !tbaa !5
  %s.ptr = inttoptr i64 %set1 to ptr, !dbg !28
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !28
  %has_io = load i64, ptr %field, align 8, !dbg !28
  %cond = trunc i64 %has_io to i1, !dbg !28
  br i1 %cond, label %then, label %else, !dbg !28

then:                                             ; preds = %entry
  ret i64 0, !dbg !30

else:                                             ; preds = %entry
  br label %merge, !dbg !30

merge:                                            ; preds = %else
  %set2 = load i64, ptr %set, align 8, !dbg !30, !tbaa !5
  %s.ptr3 = inttoptr i64 %set2 to ptr, !dbg !30
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !30
  %has_async = load i64, ptr %field4, align 8, !dbg !30
  %cond5 = trunc i64 %has_async to i1, !dbg !30
  br i1 %cond5, label %then6, label %else7, !dbg !30

then6:                                            ; preds = %merge
  ret i64 0, !dbg !31

else7:                                            ; preds = %merge
  br label %merge8, !dbg !31

merge8:                                           ; preds = %else7
  %set9 = load i64, ptr %set, align 8, !dbg !31, !tbaa !5
  %s.ptr10 = inttoptr i64 %set9 to ptr, !dbg !31
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !31
  %has_blocking = load i64, ptr %field11, align 8, !dbg !31
  %cond12 = trunc i64 %has_blocking to i1, !dbg !31
  br i1 %cond12, label %then13, label %else14, !dbg !31

then13:                                           ; preds = %merge8
  ret i64 0, !dbg !32

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !32

merge15:                                          ; preds = %else14
  %set16 = load i64, ptr %set, align 8, !dbg !32, !tbaa !5
  %s.ptr17 = inttoptr i64 %set16 to ptr, !dbg !32
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 3, !dbg !32
  %has_no_panic = load i64, ptr %field18, align 8, !dbg !32
  %cond19 = trunc i64 %has_no_panic to i1, !dbg !32
  br i1 %cond19, label %then20, label %else21, !dbg !32

then20:                                           ; preds = %merge15
  ret i64 0, !dbg !33

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !33

merge22:                                          ; preds = %else21
  %set23 = load i64, ptr %set, align 8, !dbg !33, !tbaa !5
  %s.ptr24 = inttoptr i64 %set23 to ptr, !dbg !33
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 4, !dbg !33
  %has_alloc = load i64, ptr %field25, align 8, !dbg !33
  %cond26 = trunc i64 %has_alloc to i1, !dbg !33
  br i1 %cond26, label %then27, label %else28, !dbg !33

then27:                                           ; preds = %merge22
  ret i64 0, !dbg !34

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !34

merge29:                                          ; preds = %else28
  ret i64 1, !dbg !35
}

define i64 @effect_set_has_effect(i64 %0, i64 %1) !dbg !36 {
entry:
  %set = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %set, align 8, !dbg !35
  %kind = alloca i64, align 8, !dbg !35
  store i64 %1, ptr %kind, align 8, !dbg !35
  %kind1 = load i64, ptr %kind, align 8, !dbg !35, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !35
  store i64 0, ptr %match.res, align 8, !dbg !35
  %tag = and i64 %kind1, 255, !dbg !35
  %match.cmp = icmp eq i64 %tag, 0, !dbg !35
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !35

match.end:                                        ; preds = %match.next21
  %match.val = load i64, ptr %match.res, align 8, !dbg !37
  ret i64 %match.val, !dbg !37

match.arm:                                        ; preds = %entry
  %set2 = load i64, ptr %set, align 8, !dbg !38, !tbaa !5
  %call = call i64 @effect_set_is_pure(i64 %set2), !dbg !38
  ret i64 %call, !dbg !38

match.next:                                       ; preds = %entry
  %match.cmp4 = icmp eq i64 %tag, 1, !dbg !38
  br i1 %match.cmp4, label %match.arm3, label %match.next5, !dbg !38

match.arm3:                                       ; preds = %match.next
  %set6 = load i64, ptr %set, align 8, !dbg !39, !tbaa !5
  %s.ptr = inttoptr i64 %set6 to ptr, !dbg !39
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !39
  %has_io = load i64, ptr %field, align 8, !dbg !39
  ret i64 %has_io, !dbg !39

match.next5:                                      ; preds = %match.next
  %match.cmp8 = icmp eq i64 %tag, 2, !dbg !39
  br i1 %match.cmp8, label %match.arm7, label %match.next9, !dbg !39

match.arm7:                                       ; preds = %match.next5
  %set10 = load i64, ptr %set, align 8, !dbg !40, !tbaa !5
  %s.ptr11 = inttoptr i64 %set10 to ptr, !dbg !40
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !40
  %has_async = load i64, ptr %field12, align 8, !dbg !40
  ret i64 %has_async, !dbg !40

match.next9:                                      ; preds = %match.next5
  %match.cmp14 = icmp eq i64 %tag, 3, !dbg !40
  br i1 %match.cmp14, label %match.arm13, label %match.next15, !dbg !40

match.arm13:                                      ; preds = %match.next9
  %set16 = load i64, ptr %set, align 8, !dbg !41, !tbaa !5
  %s.ptr17 = inttoptr i64 %set16 to ptr, !dbg !41
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 2, !dbg !41
  %has_blocking = load i64, ptr %field18, align 8, !dbg !41
  ret i64 %has_blocking, !dbg !41

match.next15:                                     ; preds = %match.next9
  %match.cmp20 = icmp eq i64 %tag, 4, !dbg !41
  br i1 %match.cmp20, label %match.arm19, label %match.next21, !dbg !41

match.arm19:                                      ; preds = %match.next15
  %set22 = load i64, ptr %set, align 8, !dbg !42, !tbaa !5
  %s.ptr23 = inttoptr i64 %set22 to ptr, !dbg !42
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 3, !dbg !42
  %has_no_panic = load i64, ptr %field24, align 8, !dbg !42
  ret i64 %has_no_panic, !dbg !42

match.next21:                                     ; preds = %match.next15
  %match.cmp26 = icmp eq i64 %tag, 5, !dbg !42
  br i1 %match.cmp26, label %match.arm25, label %match.end, !dbg !42

match.arm25:                                      ; preds = %match.next21
  %set27 = load i64, ptr %set, align 8, !dbg !37, !tbaa !5
  %s.ptr28 = inttoptr i64 %set27 to ptr, !dbg !37
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 4, !dbg !37
  %has_alloc = load i64, ptr %field29, align 8, !dbg !37
  ret i64 %has_alloc, !dbg !37
}

define i64 @effect_set_add(i64 %0, i64 %1) !dbg !43 {
entry:
  %set = alloca i64, align 8, !dbg !37
  store i64 %0, ptr %set, align 8, !dbg !37
  %kind = alloca i64, align 8, !dbg !37
  store i64 %1, ptr %kind, align 8, !dbg !37
  %result = alloca i64, align 8, !dbg !47
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !47
  %set1 = load i64, ptr %set, align 8, !dbg !47, !tbaa !5
  %s.ptr = inttoptr i64 %set1 to ptr, !dbg !47
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !47
  %has_io = load i64, ptr %field, align 8, !dbg !47
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !47
  store i64 %has_io, ptr %field2, align 8, !dbg !47
  %set3 = load i64, ptr %set, align 8, !dbg !47, !tbaa !5
  %s.ptr4 = inttoptr i64 %set3 to ptr, !dbg !47
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !47
  %has_async = load i64, ptr %field5, align 8, !dbg !47
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !47
  store i64 %has_async, ptr %field6, align 8, !dbg !47
  %set7 = load i64, ptr %set, align 8, !dbg !47, !tbaa !5
  %s.ptr8 = inttoptr i64 %set7 to ptr, !dbg !47
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !47
  %has_blocking = load i64, ptr %field9, align 8, !dbg !47
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !47
  store i64 %has_blocking, ptr %field10, align 8, !dbg !47
  %set11 = load i64, ptr %set, align 8, !dbg !47, !tbaa !5
  %s.ptr12 = inttoptr i64 %set11 to ptr, !dbg !47
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !47
  %has_no_panic = load i64, ptr %field13, align 8, !dbg !47
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !47
  store i64 %has_no_panic, ptr %field14, align 8, !dbg !47
  %set15 = load i64, ptr %set, align 8, !dbg !47, !tbaa !5
  %s.ptr16 = inttoptr i64 %set15 to ptr, !dbg !47
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 4, !dbg !47
  %has_alloc = load i64, ptr %field17, align 8, !dbg !47
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !47
  store i64 %has_alloc, ptr %field18, align 8, !dbg !47
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !47
  store i64 %struct.i64, ptr %result, align 8, !dbg !47, !tbaa !5
    #dbg_declare(ptr %result, !45, !DIExpression(), !48)
  %kind19 = load i64, ptr %kind, align 8, !dbg !47, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !47
  store i64 0, ptr %match.res, align 8, !dbg !47
  %tag = and i64 %kind19, 255, !dbg !47
  %match.cmp = icmp eq i64 %tag, 0, !dbg !47
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !47

match.end:                                        ; preds = %match.arm44, %match.next40, %match.arm38, %match.arm32, %match.arm26, %match.arm20, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !49
  %result49 = load i64, ptr %result, align 8, !dbg !50, !tbaa !5
  ret i64 %result49, !dbg !50

match.arm:                                        ; preds = %entry
  br label %match.end, !dbg !47

match.next:                                       ; preds = %entry
  %match.cmp21 = icmp eq i64 %tag, 1, !dbg !47
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !47

match.arm20:                                      ; preds = %match.next
  %result23 = load i64, ptr %result, align 8, !dbg !51, !tbaa !5
  %s.ptr24 = inttoptr i64 %result23 to ptr, !dbg !51
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 0, !dbg !51
  store i64 1, ptr %field25, align 8, !dbg !51
  store i64 1, ptr %match.res, align 8, !dbg !51
  br label %match.end, !dbg !51

match.next22:                                     ; preds = %match.next
  %match.cmp27 = icmp eq i64 %tag, 2, !dbg !51
  br i1 %match.cmp27, label %match.arm26, label %match.next28, !dbg !51

match.arm26:                                      ; preds = %match.next22
  %result29 = load i64, ptr %result, align 8, !dbg !52, !tbaa !5
  %s.ptr30 = inttoptr i64 %result29 to ptr, !dbg !52
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 1, !dbg !52
  store i64 1, ptr %field31, align 8, !dbg !52
  store i64 1, ptr %match.res, align 8, !dbg !52
  br label %match.end, !dbg !52

match.next28:                                     ; preds = %match.next22
  %match.cmp33 = icmp eq i64 %tag, 3, !dbg !52
  br i1 %match.cmp33, label %match.arm32, label %match.next34, !dbg !52

match.arm32:                                      ; preds = %match.next28
  %result35 = load i64, ptr %result, align 8, !dbg !53, !tbaa !5
  %s.ptr36 = inttoptr i64 %result35 to ptr, !dbg !53
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 2, !dbg !53
  store i64 1, ptr %field37, align 8, !dbg !53
  store i64 1, ptr %match.res, align 8, !dbg !53
  br label %match.end, !dbg !53

match.next34:                                     ; preds = %match.next28
  %match.cmp39 = icmp eq i64 %tag, 4, !dbg !53
  br i1 %match.cmp39, label %match.arm38, label %match.next40, !dbg !53

match.arm38:                                      ; preds = %match.next34
  %result41 = load i64, ptr %result, align 8, !dbg !54, !tbaa !5
  %s.ptr42 = inttoptr i64 %result41 to ptr, !dbg !54
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 3, !dbg !54
  store i64 1, ptr %field43, align 8, !dbg !54
  store i64 1, ptr %match.res, align 8, !dbg !54
  br label %match.end, !dbg !54

match.next40:                                     ; preds = %match.next34
  %match.cmp45 = icmp eq i64 %tag, 5, !dbg !54
  br i1 %match.cmp45, label %match.arm44, label %match.end, !dbg !54

match.arm44:                                      ; preds = %match.next40
  %result46 = load i64, ptr %result, align 8, !dbg !49, !tbaa !5
  %s.ptr47 = inttoptr i64 %result46 to ptr, !dbg !49
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 4, !dbg !49
  store i64 1, ptr %field48, align 8, !dbg !49
  store i64 1, ptr %match.res, align 8, !dbg !49
  br label %match.end, !dbg !49
}

define i64 @effect_set_summary(i64 %0) !dbg !55 {
entry:
  %set = alloca i64, align 8, !dbg !50
  store i64 %0, ptr %set, align 8, !dbg !50
  %set1 = load i64, ptr %set, align 8, !dbg !50, !tbaa !5
  %call = call i64 @effect_set_is_pure(i64 %set1), !dbg !50
  %cond = trunc i64 %call to i1, !dbg !50
  br i1 %cond, label %then, label %else, !dbg !50

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !56

else:                                             ; preds = %entry
  br label %merge, !dbg !56

merge:                                            ; preds = %else
  %set2 = load i64, ptr %set, align 8, !dbg !57, !tbaa !5
  %s.ptr = inttoptr i64 %set2 to ptr, !dbg !57
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !57
  %has_io = load i64, ptr %field, align 8, !dbg !57
  %bval = trunc i64 %has_io to i1, !dbg !57
  %bstr = call i64 @__vela_bool_to_string(i1 %bval), !dbg !57
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), i64 %bstr), !dbg !57
  %concat3 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !57
  %set4 = load i64, ptr %set, align 8, !dbg !57, !tbaa !5
  %s.ptr5 = inttoptr i64 %set4 to ptr, !dbg !57
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !57
  %has_async = load i64, ptr %field6, align 8, !dbg !57
  %bval7 = trunc i64 %has_async to i1, !dbg !57
  %bstr8 = call i64 @__vela_bool_to_string(i1 %bval7), !dbg !57
  %concat9 = call i64 @__vela_string_concat(i64 %concat3, i64 %bstr8), !dbg !57
  %concat10 = call i64 @__vela_string_concat(i64 %concat9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !57
  %set11 = load i64, ptr %set, align 8, !dbg !57, !tbaa !5
  %s.ptr12 = inttoptr i64 %set11 to ptr, !dbg !57
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !57
  %has_blocking = load i64, ptr %field13, align 8, !dbg !57
  %bval14 = trunc i64 %has_blocking to i1, !dbg !57
  %bstr15 = call i64 @__vela_bool_to_string(i1 %bval14), !dbg !57
  %concat16 = call i64 @__vela_string_concat(i64 %concat10, i64 %bstr15), !dbg !57
  %concat17 = call i64 @__vela_string_concat(i64 %concat16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !57
  %set18 = load i64, ptr %set, align 8, !dbg !57, !tbaa !5
  %s.ptr19 = inttoptr i64 %set18 to ptr, !dbg !57
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 3, !dbg !57
  %has_no_panic = load i64, ptr %field20, align 8, !dbg !57
  %bval21 = trunc i64 %has_no_panic to i1, !dbg !57
  %bstr22 = call i64 @__vela_bool_to_string(i1 %bval21), !dbg !57
  %concat23 = call i64 @__vela_string_concat(i64 %concat17, i64 %bstr22), !dbg !57
  %concat24 = call i64 @__vela_string_concat(i64 %concat23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !57
  %set25 = load i64, ptr %set, align 8, !dbg !57, !tbaa !5
  %s.ptr26 = inttoptr i64 %set25 to ptr, !dbg !57
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 4, !dbg !57
  %has_alloc = load i64, ptr %field27, align 8, !dbg !57
  %bval28 = trunc i64 %has_alloc to i1, !dbg !57
  %bstr29 = call i64 @__vela_bool_to_string(i1 %bval28), !dbg !57
  %concat30 = call i64 @__vela_string_concat(i64 %concat24, i64 %bstr29), !dbg !57
  %concat31 = call i64 @__vela_string_concat(i64 %concat30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !57
  ret i64 %concat31, !dbg !57
}

declare i64 @__vela_bool_to_string(i64)

declare i64 @__vela_string_concat(i64, i64)

define i64 @new_async_checker() !dbg !58 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !59
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !59
  store i64 3, ptr %field, align 8, !dbg !59
  %call = call i64 @new_effect_set(), !dbg !59
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !59
  store i64 %call, ptr %field1, align 8, !dbg !59
  %call2 = call i64 @List.new(), !dbg !59
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !59
  store i64 %call2, ptr %field3, align 8, !dbg !59
  %call4 = call i64 @List.new(), !dbg !59
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !59
  store i64 %call4, ptr %field5, align 8, !dbg !59
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !59
  store i64 0, ptr %field6, align 8, !dbg !59
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !59
  store i64 0, ptr %field7, align 8, !dbg !59
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !59
  ret i64 %struct.i64, !dbg !59
}

declare i64 @List.new()

define i64 @checker_enter_async(i64 %0) !dbg !60 {
entry:
  %checker = alloca i64, align 8, !dbg !59
  store i64 %0, ptr %checker, align 8, !dbg !59
  %checker1 = load i64, ptr %checker, align 8, !dbg !61, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !61
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !61
  store i64 1, ptr %field, align 8, !dbg !61
  %checker2 = load i64, ptr %checker, align 8, !dbg !62, !tbaa !5
  %s.ptr3 = inttoptr i64 %checker2 to ptr, !dbg !62
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 5, !dbg !62
  %async_depth = load i64, ptr %field4, align 8, !dbg !62
  %add = add i64 %async_depth, 1, !dbg !62
  %checker5 = load i64, ptr %checker, align 8, !dbg !62, !tbaa !5
  %s.ptr6 = inttoptr i64 %checker5 to ptr, !dbg !62
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 5, !dbg !62
  store i64 %add, ptr %field7, align 8, !dbg !62
  ret i64 %add, !dbg !62
}

define i64 @checker_exit_async(i64 %0) !dbg !63 {
entry:
  %checker = alloca i64, align 8, !dbg !62
  store i64 %0, ptr %checker, align 8, !dbg !62
  %checker1 = load i64, ptr %checker, align 8, !dbg !62, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !62
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !62
  %async_depth = load i64, ptr %field, align 8, !dbg !62
  %gt = icmp sgt i64 %async_depth, 0, !dbg !62
  %gt.i64 = zext i1 %gt to i64, !dbg !62
  %cond = trunc i64 %gt.i64 to i1, !dbg !62
  br i1 %cond, label %then, label %else, !dbg !62

then:                                             ; preds = %entry
  %checker2 = load i64, ptr %checker, align 8, !dbg !64, !tbaa !5
  %s.ptr3 = inttoptr i64 %checker2 to ptr, !dbg !64
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 5, !dbg !64
  %async_depth5 = load i64, ptr %field4, align 8, !dbg !64
  %sub = sub i64 %async_depth5, 1, !dbg !64
  %checker6 = load i64, ptr %checker, align 8, !dbg !64, !tbaa !5
  %s.ptr7 = inttoptr i64 %checker6 to ptr, !dbg !64
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 5, !dbg !64
  store i64 %sub, ptr %field8, align 8, !dbg !64
  br label %merge, !dbg !64

else:                                             ; preds = %entry
  br label %merge, !dbg !64

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %sub, %then ], [ 0, %else ], !dbg !64
  %checker9 = load i64, ptr %checker, align 8, !dbg !64, !tbaa !5
  %s.ptr10 = inttoptr i64 %checker9 to ptr, !dbg !64
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 5, !dbg !64
  %async_depth12 = load i64, ptr %field11, align 8, !dbg !64
  %eq = icmp eq i64 %async_depth12, 0, !dbg !64
  %eq.i64 = zext i1 %eq to i64, !dbg !64
  %cond13 = trunc i64 %eq.i64 to i1, !dbg !64
  br i1 %cond13, label %then14, label %else15, !dbg !64

then14:                                           ; preds = %merge
  %checker17 = load i64, ptr %checker, align 8, !dbg !65, !tbaa !5
  %s.ptr18 = inttoptr i64 %checker17 to ptr, !dbg !65
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 0, !dbg !65
  store i64 0, ptr %field19, align 8, !dbg !65
  br label %merge16, !dbg !65

else15:                                           ; preds = %merge
  br label %merge16, !dbg !65

merge16:                                          ; preds = %else15, %then14
  %ifval20 = phi i64 [ 0, %then14 ], [ 0, %else15 ], !dbg !65
  ret i64 %ifval20, !dbg !65
}

define i64 @checker_enter_taskgroup(i64 %0) !dbg !66 {
entry:
  %checker = alloca i64, align 8, !dbg !65
  store i64 %0, ptr %checker, align 8, !dbg !65
  %checker1 = load i64, ptr %checker, align 8, !dbg !67, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !67
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !67
  store i64 2, ptr %field, align 8, !dbg !67
  %checker2 = load i64, ptr %checker, align 8, !dbg !68, !tbaa !5
  %s.ptr3 = inttoptr i64 %checker2 to ptr, !dbg !68
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 4, !dbg !68
  %taskgroup_depth = load i64, ptr %field4, align 8, !dbg !68
  %add = add i64 %taskgroup_depth, 1, !dbg !68
  %checker5 = load i64, ptr %checker, align 8, !dbg !68, !tbaa !5
  %s.ptr6 = inttoptr i64 %checker5 to ptr, !dbg !68
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 4, !dbg !68
  store i64 %add, ptr %field7, align 8, !dbg !68
  ret i64 %add, !dbg !68
}

define i64 @checker_exit_taskgroup(i64 %0) !dbg !69 {
entry:
  %checker = alloca i64, align 8, !dbg !68
  store i64 %0, ptr %checker, align 8, !dbg !68
  %checker1 = load i64, ptr %checker, align 8, !dbg !68, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !68
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !68
  %taskgroup_depth = load i64, ptr %field, align 8, !dbg !68
  %gt = icmp sgt i64 %taskgroup_depth, 0, !dbg !68
  %gt.i64 = zext i1 %gt to i64, !dbg !68
  %cond = trunc i64 %gt.i64 to i1, !dbg !68
  br i1 %cond, label %then, label %else, !dbg !68

then:                                             ; preds = %entry
  %checker2 = load i64, ptr %checker, align 8, !dbg !70, !tbaa !5
  %s.ptr3 = inttoptr i64 %checker2 to ptr, !dbg !70
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 4, !dbg !70
  %taskgroup_depth5 = load i64, ptr %field4, align 8, !dbg !70
  %sub = sub i64 %taskgroup_depth5, 1, !dbg !70
  %checker6 = load i64, ptr %checker, align 8, !dbg !70, !tbaa !5
  %s.ptr7 = inttoptr i64 %checker6 to ptr, !dbg !70
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 4, !dbg !70
  store i64 %sub, ptr %field8, align 8, !dbg !70
  br label %merge, !dbg !70

else:                                             ; preds = %entry
  br label %merge, !dbg !70

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %sub, %then ], [ 0, %else ], !dbg !70
  %checker9 = load i64, ptr %checker, align 8, !dbg !70, !tbaa !5
  %s.ptr10 = inttoptr i64 %checker9 to ptr, !dbg !70
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 4, !dbg !70
  %taskgroup_depth12 = load i64, ptr %field11, align 8, !dbg !70
  %gt13 = icmp sgt i64 %taskgroup_depth12, 0, !dbg !70
  %gt.i6414 = zext i1 %gt13 to i64, !dbg !70
  %cond15 = trunc i64 %gt.i6414 to i1, !dbg !70
  br i1 %cond15, label %then16, label %else17, !dbg !70

then16:                                           ; preds = %merge
  %checker19 = load i64, ptr %checker, align 8, !dbg !71, !tbaa !5
  %s.ptr20 = inttoptr i64 %checker19 to ptr, !dbg !71
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 0, !dbg !71
  store i64 2, ptr %field21, align 8, !dbg !71
  br label %merge18, !dbg !71

else17:                                           ; preds = %merge
  %checker22 = load i64, ptr %checker, align 8, !dbg !71, !tbaa !5
  %s.ptr23 = inttoptr i64 %checker22 to ptr, !dbg !71
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 5, !dbg !71
  %async_depth = load i64, ptr %field24, align 8, !dbg !71
  %gt25 = icmp sgt i64 %async_depth, 0, !dbg !71
  %gt.i6426 = zext i1 %gt25 to i64, !dbg !71
  %cond27 = trunc i64 %gt.i6426 to i1, !dbg !71
  br i1 %cond27, label %then28, label %else29, !dbg !71

merge18:                                          ; preds = %merge30, %then16
  %ifval38 = phi i64 [ 2, %then16 ], [ %ifval37, %merge30 ], !dbg !72
  ret i64 %ifval38, !dbg !72

then28:                                           ; preds = %else17
  %checker31 = load i64, ptr %checker, align 8, !dbg !73, !tbaa !5
  %s.ptr32 = inttoptr i64 %checker31 to ptr, !dbg !73
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 0, !dbg !73
  store i64 1, ptr %field33, align 8, !dbg !73
  br label %merge30, !dbg !73

else29:                                           ; preds = %else17
  %checker34 = load i64, ptr %checker, align 8, !dbg !72, !tbaa !5
  %s.ptr35 = inttoptr i64 %checker34 to ptr, !dbg !72
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 0, !dbg !72
  store i64 0, ptr %field36, align 8, !dbg !72
  br label %merge30, !dbg !72

merge30:                                          ; preds = %else29, %then28
  %ifval37 = phi i64 [ 1, %then28 ], [ 0, %else29 ], !dbg !72
  br label %merge18, !dbg !72
}

define i64 @checker_is_in_async(i64 %0) !dbg !74 {
entry:
  %checker = alloca i64, align 8, !dbg !72
  store i64 %0, ptr %checker, align 8, !dbg !72
  %checker1 = load i64, ptr %checker, align 8, !dbg !72, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !72
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !72
  %context = load i64, ptr %field, align 8, !dbg !72
  %match.res = alloca i64, align 8, !dbg !72
  store i64 0, ptr %match.res, align 8, !dbg !72
  %tag = and i64 %context, 255, !dbg !72
  %match.cmp = icmp eq i64 %tag, 1, !dbg !72
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !72

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !75
  ret i64 %match.val, !dbg !75

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !76

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 2, !dbg !76
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !76

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !77

match.next4:                                      ; preds = %match.next
  br label %match.arm5, !dbg !77

match.arm5:                                       ; preds = %match.next4
  ret i64 0, !dbg !75
}

define i64 @checker_is_in_taskgroup(i64 %0) !dbg !78 {
entry:
  %checker = alloca i64, align 8, !dbg !75
  store i64 %0, ptr %checker, align 8, !dbg !75
  %checker1 = load i64, ptr %checker, align 8, !dbg !79, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !79
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !79
  %taskgroup_depth = load i64, ptr %field, align 8, !dbg !79
  %gt = icmp sgt i64 %taskgroup_depth, 0, !dbg !79
  %gt.i64 = zext i1 %gt to i64, !dbg !79
  ret i64 %gt.i64, !dbg !79
}

define i64 @check_await_valid(i64 %0, i64 %1, i64 %2) !dbg !80 {
entry:
  %checker = alloca i64, align 8, !dbg !79
  store i64 %0, ptr %checker, align 8, !dbg !79
  %line = alloca i64, align 8, !dbg !79
  store i64 %1, ptr %line, align 8, !dbg !79
  %col = alloca i64, align 8, !dbg !79
  store i64 %2, ptr %col, align 8, !dbg !79
  %checker1 = load i64, ptr %checker, align 8, !dbg !79, !tbaa !5
  %call = call i64 @checker_is_in_async(i64 %checker1), !dbg !79
  %cond = trunc i64 %call to i1, !dbg !79
  br i1 %cond, label %then, label %else, !dbg !79

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !81
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !81
  store i64 1, ptr %field, align 8, !dbg !81
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !81
  store i64 0, ptr %field2, align 8, !dbg !81
  %line3 = load i64, ptr %line, align 8, !dbg !81, !tbaa !5
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !81
  store i64 %line3, ptr %field4, align 8, !dbg !81
  %col5 = load i64, ptr %col, align 8, !dbg !81, !tbaa !5
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !81
  store i64 %col5, ptr %field6, align 8, !dbg !81
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !81
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %field7, align 8, !dbg !81
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !81
  ret i64 %struct.i64, !dbg !81

else:                                             ; preds = %entry
  br label %merge, !dbg !81

merge:                                            ; preds = %else
  %struct8 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !82
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 0, !dbg !82
  store i64 0, ptr %field9, align 8, !dbg !82
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 1, !dbg !82
  store i64 0, ptr %field10, align 8, !dbg !82
  %line11 = load i64, ptr %line, align 8, !dbg !82, !tbaa !5
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 2, !dbg !82
  store i64 %line11, ptr %field12, align 8, !dbg !82
  %col13 = load i64, ptr %col, align 8, !dbg !82, !tbaa !5
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 3, !dbg !82
  store i64 %col13, ptr %field14, align 8, !dbg !82
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 4, !dbg !82
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), ptr %field15, align 8, !dbg !82
  %struct.i6416 = ptrtoint ptr %struct8 to i64, !dbg !82
  ret i64 %struct.i6416, !dbg !82
}

define i64 @check_async_call(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !83 {
entry:
  %checker = alloca i64, align 8, !dbg !82
  store i64 %0, ptr %checker, align 8, !dbg !82
  %callee_effects = alloca i64, align 8, !dbg !82
  store i64 %1, ptr %callee_effects, align 8, !dbg !82
  %line = alloca i64, align 8, !dbg !82
  store i64 %2, ptr %line, align 8, !dbg !82
  %col = alloca i64, align 8, !dbg !82
  store i64 %3, ptr %col, align 8, !dbg !82
  %callee_effects1 = load i64, ptr %callee_effects, align 8, !dbg !82, !tbaa !5
  %s.ptr = inttoptr i64 %callee_effects1 to ptr, !dbg !82
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !82
  %has_blocking = load i64, ptr %field, align 8, !dbg !82
  %cond = trunc i64 %has_blocking to i1, !dbg !82
  br i1 %cond, label %then, label %else, !dbg !82

then:                                             ; preds = %entry
  %checker2 = load i64, ptr %checker, align 8, !dbg !82, !tbaa !5
  %call = call i64 @checker_is_in_async(i64 %checker2), !dbg !82
  %cond3 = trunc i64 %call to i1, !dbg !82
  br i1 %cond3, label %then4, label %else5, !dbg !82

else:                                             ; preds = %entry
  br label %merge, !dbg !84

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !84
  %callee_effects14 = load i64, ptr %callee_effects, align 8, !dbg !84, !tbaa !5
  %s.ptr15 = inttoptr i64 %callee_effects14 to ptr, !dbg !84
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 0, !dbg !84
  %has_io = load i64, ptr %field16, align 8, !dbg !84
  %cond17 = trunc i64 %has_io to i1, !dbg !84
  br i1 %cond17, label %then18, label %else19, !dbg !84

then4:                                            ; preds = %then
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !84
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !84
  store i64 0, ptr %field7, align 8, !dbg !84
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !84
  store i64 2, ptr %field8, align 8, !dbg !84
  %line9 = load i64, ptr %line, align 8, !dbg !84, !tbaa !5
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !84
  store i64 %line9, ptr %field10, align 8, !dbg !84
  %col11 = load i64, ptr %col, align 8, !dbg !84, !tbaa !5
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !84
  store i64 %col11, ptr %field12, align 8, !dbg !84
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !84
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), ptr %field13, align 8, !dbg !84
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !84
  ret i64 %struct.i64, !dbg !84

else5:                                            ; preds = %then
  br label %merge6, !dbg !84

merge6:                                           ; preds = %else5
  br label %merge, !dbg !84

then18:                                           ; preds = %merge
  %checker21 = load i64, ptr %checker, align 8, !dbg !84, !tbaa !5
  %s.ptr22 = inttoptr i64 %checker21 to ptr, !dbg !84
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 1, !dbg !84
  %current_effects = load i64, ptr %field23, align 8, !dbg !84
  %s.ptr24 = inttoptr i64 %current_effects to ptr, !dbg !84
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 0, !dbg !84
  %has_io26 = load i64, ptr %field25, align 8, !dbg !84
  %not.cmp = icmp eq i64 %has_io26, 0, !dbg !84
  %not = zext i1 %not.cmp to i64, !dbg !84
  %cond27 = trunc i64 %not to i1, !dbg !84
  br i1 %cond27, label %then28, label %else29, !dbg !84

else19:                                           ; preds = %merge
  br label %merge20, !dbg !85

merge20:                                          ; preds = %else19, %merge30
  %ifval40 = phi i64 [ 0, %merge30 ], [ 0, %else19 ], !dbg !85
  %struct41 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !86
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct41, i32 0, i32 0, !dbg !86
  store i64 1, ptr %field42, align 8, !dbg !86
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct41, i32 0, i32 1, !dbg !86
  store i64 0, ptr %field43, align 8, !dbg !86
  %line44 = load i64, ptr %line, align 8, !dbg !86, !tbaa !5
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct41, i32 0, i32 2, !dbg !86
  store i64 %line44, ptr %field45, align 8, !dbg !86
  %col46 = load i64, ptr %col, align 8, !dbg !86, !tbaa !5
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct41, i32 0, i32 3, !dbg !86
  store i64 %col46, ptr %field47, align 8, !dbg !86
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct41, i32 0, i32 4, !dbg !86
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %field48, align 8, !dbg !86
  %struct.i6449 = ptrtoint ptr %struct41 to i64, !dbg !86
  ret i64 %struct.i6449, !dbg !86

then28:                                           ; preds = %then18
  %struct31 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !85
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 0, !dbg !85
  store i64 0, ptr %field32, align 8, !dbg !85
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 1, !dbg !85
  store i64 3, ptr %field33, align 8, !dbg !85
  %line34 = load i64, ptr %line, align 8, !dbg !85, !tbaa !5
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 2, !dbg !85
  store i64 %line34, ptr %field35, align 8, !dbg !85
  %col36 = load i64, ptr %col, align 8, !dbg !85, !tbaa !5
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 3, !dbg !85
  store i64 %col36, ptr %field37, align 8, !dbg !85
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 4, !dbg !85
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), ptr %field38, align 8, !dbg !85
  %struct.i6439 = ptrtoint ptr %struct31 to i64, !dbg !85
  ret i64 %struct.i6439, !dbg !85

else29:                                           ; preds = %then18
  br label %merge30, !dbg !85

merge30:                                          ; preds = %else29
  br label %merge20, !dbg !85
}

define i64 @check_spawn_valid(i64 %0, i64 %1, i64 %2) !dbg !87 {
entry:
  %checker = alloca i64, align 8, !dbg !86
  store i64 %0, ptr %checker, align 8, !dbg !86
  %line = alloca i64, align 8, !dbg !86
  store i64 %1, ptr %line, align 8, !dbg !86
  %col = alloca i64, align 8, !dbg !86
  store i64 %2, ptr %col, align 8, !dbg !86
  %checker1 = load i64, ptr %checker, align 8, !dbg !86, !tbaa !5
  %call = call i64 @checker_is_in_taskgroup(i64 %checker1), !dbg !86
  %cond = trunc i64 %call to i1, !dbg !86
  br i1 %cond, label %then, label %else, !dbg !86

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !88
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !88
  store i64 1, ptr %field, align 8, !dbg !88
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !88
  store i64 4, ptr %field2, align 8, !dbg !88
  %line3 = load i64, ptr %line, align 8, !dbg !88, !tbaa !5
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !88
  store i64 %line3, ptr %field4, align 8, !dbg !88
  %col5 = load i64, ptr %col, align 8, !dbg !88, !tbaa !5
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !88
  store i64 %col5, ptr %field6, align 8, !dbg !88
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !88
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), ptr %field7, align 8, !dbg !88
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !88
  ret i64 %struct.i64, !dbg !88

else:                                             ; preds = %entry
  br label %merge, !dbg !88

merge:                                            ; preds = %else
  %struct8 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !89
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 0, !dbg !89
  store i64 0, ptr %field9, align 8, !dbg !89
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 1, !dbg !89
  store i64 4, ptr %field10, align 8, !dbg !89
  %line11 = load i64, ptr %line, align 8, !dbg !89, !tbaa !5
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 2, !dbg !89
  store i64 %line11, ptr %field12, align 8, !dbg !89
  %col13 = load i64, ptr %col, align 8, !dbg !89, !tbaa !5
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 3, !dbg !89
  store i64 %col13, ptr %field14, align 8, !dbg !89
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 4, !dbg !89
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), ptr %field15, align 8, !dbg !89
  %struct.i6416 = ptrtoint ptr %struct8 to i64, !dbg !89
  ret i64 %struct.i6416, !dbg !89
}

define i64 @check_effect_propagation(i64 %0, i64 %1, i64 %2) !dbg !90 {
entry:
  %caller_effects = alloca i64, align 8, !dbg !89
  store i64 %0, ptr %caller_effects, align 8, !dbg !89
  %callee_effects = alloca i64, align 8, !dbg !89
  store i64 %1, ptr %callee_effects, align 8, !dbg !89
  %is_awaited = alloca i64, align 8, !dbg !89
  store i64 %2, ptr %is_awaited, align 8, !dbg !89
  %callee_effects1 = load i64, ptr %callee_effects, align 8, !dbg !89, !tbaa !5
  %s.ptr = inttoptr i64 %callee_effects1 to ptr, !dbg !89
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !89
  %has_io = load i64, ptr %field, align 8, !dbg !89
  %cond = trunc i64 %has_io to i1, !dbg !89
  br i1 %cond, label %then, label %else, !dbg !89

then:                                             ; preds = %entry
  %caller_effects2 = load i64, ptr %caller_effects, align 8, !dbg !89, !tbaa !5
  %s.ptr3 = inttoptr i64 %caller_effects2 to ptr, !dbg !89
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !89
  %has_io5 = load i64, ptr %field4, align 8, !dbg !89
  %not.cmp = icmp eq i64 %has_io5, 0, !dbg !89
  %not = zext i1 %not.cmp to i64, !dbg !89
  %cond6 = trunc i64 %not to i1, !dbg !89
  br i1 %cond6, label %then7, label %else8, !dbg !89

else:                                             ; preds = %entry
  br label %merge, !dbg !91

merge:                                            ; preds = %else, %merge9
  %ifval = phi i64 [ 0, %merge9 ], [ 0, %else ], !dbg !91
  %callee_effects15 = load i64, ptr %callee_effects, align 8, !dbg !91, !tbaa !5
  %s.ptr16 = inttoptr i64 %callee_effects15 to ptr, !dbg !91
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 1, !dbg !91
  %has_async = load i64, ptr %field17, align 8, !dbg !91
  %cond18 = trunc i64 %has_async to i1, !dbg !91
  br i1 %cond18, label %then19, label %else20, !dbg !91

then7:                                            ; preds = %then
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !91
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !91
  store i64 0, ptr %field10, align 8, !dbg !91
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !91
  store i64 5, ptr %field11, align 8, !dbg !91
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !91
  store i64 0, ptr %field12, align 8, !dbg !91
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !91
  store i64 0, ptr %field13, align 8, !dbg !91
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !91
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), ptr %field14, align 8, !dbg !91
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !91
  ret i64 %struct.i64, !dbg !91

else8:                                            ; preds = %then
  br label %merge9, !dbg !91

merge9:                                           ; preds = %else8
  br label %merge, !dbg !91

then19:                                           ; preds = %merge
  %is_awaited22 = load i64, ptr %is_awaited, align 8, !dbg !91, !tbaa !5
  %cond23 = trunc i64 %is_awaited22 to i1, !dbg !91
  br i1 %cond23, label %then24, label %else25, !dbg !91

else20:                                           ; preds = %merge
  br label %merge21, !dbg !92

merge21:                                          ; preds = %else20, %merge26
  %ifval45 = phi i64 [ %ifval44, %merge26 ], [ 0, %else20 ], !dbg !92
  %callee_effects46 = load i64, ptr %callee_effects, align 8, !dbg !92, !tbaa !5
  %s.ptr47 = inttoptr i64 %callee_effects46 to ptr, !dbg !92
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 2, !dbg !92
  %has_blocking = load i64, ptr %field48, align 8, !dbg !92
  %cond49 = trunc i64 %has_blocking to i1, !dbg !92
  br i1 %cond49, label %then50, label %else51, !dbg !92

then24:                                           ; preds = %then19
  %caller_effects27 = load i64, ptr %caller_effects, align 8, !dbg !91, !tbaa !5
  %s.ptr28 = inttoptr i64 %caller_effects27 to ptr, !dbg !91
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 1, !dbg !91
  %has_async30 = load i64, ptr %field29, align 8, !dbg !91
  %not.cmp31 = icmp eq i64 %has_async30, 0, !dbg !91
  %not32 = zext i1 %not.cmp31 to i64, !dbg !91
  %cond33 = trunc i64 %not32 to i1, !dbg !91
  br i1 %cond33, label %then34, label %else35, !dbg !91

else25:                                           ; preds = %then19
  br label %merge26, !dbg !92

merge26:                                          ; preds = %else25, %merge36
  %ifval44 = phi i64 [ 0, %merge36 ], [ 0, %else25 ], !dbg !92
  br label %merge21, !dbg !92

then34:                                           ; preds = %then24
  %struct37 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !92
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 0, !dbg !92
  store i64 0, ptr %field38, align 8, !dbg !92
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 1, !dbg !92
  store i64 5, ptr %field39, align 8, !dbg !92
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 2, !dbg !92
  store i64 0, ptr %field40, align 8, !dbg !92
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 3, !dbg !92
  store i64 0, ptr %field41, align 8, !dbg !92
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 4, !dbg !92
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [53 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), ptr %field42, align 8, !dbg !92
  %struct.i6443 = ptrtoint ptr %struct37 to i64, !dbg !92
  ret i64 %struct.i6443, !dbg !92

else35:                                           ; preds = %then24
  br label %merge36, !dbg !92

merge36:                                          ; preds = %else35
  br label %merge26, !dbg !92

then50:                                           ; preds = %merge21
  %caller_effects53 = load i64, ptr %caller_effects, align 8, !dbg !92, !tbaa !5
  %s.ptr54 = inttoptr i64 %caller_effects53 to ptr, !dbg !92
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 2, !dbg !92
  %has_blocking56 = load i64, ptr %field55, align 8, !dbg !92
  %not.cmp57 = icmp eq i64 %has_blocking56, 0, !dbg !92
  %not58 = zext i1 %not.cmp57 to i64, !dbg !92
  %cond59 = trunc i64 %not58 to i1, !dbg !92
  br i1 %cond59, label %then60, label %else61, !dbg !92

else51:                                           ; preds = %merge21
  br label %merge52, !dbg !93

merge52:                                          ; preds = %else51, %merge62
  %ifval70 = phi i64 [ 0, %merge62 ], [ 0, %else51 ], !dbg !93
  %callee_effects71 = load i64, ptr %callee_effects, align 8, !dbg !93, !tbaa !5
  %s.ptr72 = inttoptr i64 %callee_effects71 to ptr, !dbg !93
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 4, !dbg !93
  %has_alloc = load i64, ptr %field73, align 8, !dbg !93
  %cond74 = trunc i64 %has_alloc to i1, !dbg !93
  br i1 %cond74, label %then75, label %else76, !dbg !93

then60:                                           ; preds = %then50
  %struct63 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !93
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct63, i32 0, i32 0, !dbg !93
  store i64 0, ptr %field64, align 8, !dbg !93
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct63, i32 0, i32 1, !dbg !93
  store i64 5, ptr %field65, align 8, !dbg !93
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct63, i32 0, i32 2, !dbg !93
  store i64 0, ptr %field66, align 8, !dbg !93
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct63, i32 0, i32 3, !dbg !93
  store i64 0, ptr %field67, align 8, !dbg !93
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct63, i32 0, i32 4, !dbg !93
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [55 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), ptr %field68, align 8, !dbg !93
  %struct.i6469 = ptrtoint ptr %struct63 to i64, !dbg !93
  ret i64 %struct.i6469, !dbg !93

else61:                                           ; preds = %then50
  br label %merge62, !dbg !93

merge62:                                          ; preds = %else61
  br label %merge52, !dbg !93

then75:                                           ; preds = %merge52
  %caller_effects78 = load i64, ptr %caller_effects, align 8, !dbg !93, !tbaa !5
  %s.ptr79 = inttoptr i64 %caller_effects78 to ptr, !dbg !93
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr79, i32 0, i32 4, !dbg !93
  %has_alloc81 = load i64, ptr %field80, align 8, !dbg !93
  %not.cmp82 = icmp eq i64 %has_alloc81, 0, !dbg !93
  %not83 = zext i1 %not.cmp82 to i64, !dbg !93
  %cond84 = trunc i64 %not83 to i1, !dbg !93
  br i1 %cond84, label %then85, label %else86, !dbg !93

else76:                                           ; preds = %merge52
  br label %merge77, !dbg !94

merge77:                                          ; preds = %else76, %merge87
  %ifval95 = phi i64 [ 0, %merge87 ], [ 0, %else76 ], !dbg !94
  %caller_effects96 = load i64, ptr %caller_effects, align 8, !dbg !94, !tbaa !5
  %s.ptr97 = inttoptr i64 %caller_effects96 to ptr, !dbg !94
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr97, i32 0, i32 3, !dbg !94
  %has_no_panic = load i64, ptr %field98, align 8, !dbg !94
  %cond99 = trunc i64 %has_no_panic to i1, !dbg !94
  br i1 %cond99, label %then100, label %else101, !dbg !94

then85:                                           ; preds = %then75
  %struct88 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !94
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct88, i32 0, i32 0, !dbg !94
  store i64 0, ptr %field89, align 8, !dbg !94
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct88, i32 0, i32 1, !dbg !94
  store i64 5, ptr %field90, align 8, !dbg !94
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct88, i32 0, i32 2, !dbg !94
  store i64 0, ptr %field91, align 8, !dbg !94
  %field92 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct88, i32 0, i32 3, !dbg !94
  store i64 0, ptr %field92, align 8, !dbg !94
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct88, i32 0, i32 4, !dbg !94
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), ptr %field93, align 8, !dbg !94
  %struct.i6494 = ptrtoint ptr %struct88 to i64, !dbg !94
  ret i64 %struct.i6494, !dbg !94

else86:                                           ; preds = %then75
  br label %merge87, !dbg !94

merge87:                                          ; preds = %else86
  br label %merge77, !dbg !94

then100:                                          ; preds = %merge77
  %callee_effects103 = load i64, ptr %callee_effects, align 8, !dbg !94, !tbaa !5
  %s.ptr104 = inttoptr i64 %callee_effects103 to ptr, !dbg !94
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr104, i32 0, i32 3, !dbg !94
  %has_no_panic106 = load i64, ptr %field105, align 8, !dbg !94
  %not.cmp107 = icmp eq i64 %has_no_panic106, 0, !dbg !94
  %not108 = zext i1 %not.cmp107 to i64, !dbg !94
  %cond109 = trunc i64 %not108 to i1, !dbg !94
  br i1 %cond109, label %then110, label %else111, !dbg !94

else101:                                          ; preds = %merge77
  br label %merge102, !dbg !95

merge102:                                         ; preds = %else101, %merge112
  %ifval120 = phi i64 [ 0, %merge112 ], [ 0, %else101 ], !dbg !95
  %struct121 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !96
  %field122 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct121, i32 0, i32 0, !dbg !96
  store i64 1, ptr %field122, align 8, !dbg !96
  %field123 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct121, i32 0, i32 1, !dbg !96
  store i64 0, ptr %field123, align 8, !dbg !96
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct121, i32 0, i32 2, !dbg !96
  store i64 0, ptr %field124, align 8, !dbg !96
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct121, i32 0, i32 3, !dbg !96
  store i64 0, ptr %field125, align 8, !dbg !96
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct121, i32 0, i32 4, !dbg !96
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), ptr %field126, align 8, !dbg !96
  %struct.i64127 = ptrtoint ptr %struct121 to i64, !dbg !96
  ret i64 %struct.i64127, !dbg !96

then110:                                          ; preds = %then100
  %struct113 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !95
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct113, i32 0, i32 0, !dbg !95
  store i64 0, ptr %field114, align 8, !dbg !95
  %field115 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct113, i32 0, i32 1, !dbg !95
  store i64 5, ptr %field115, align 8, !dbg !95
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct113, i32 0, i32 2, !dbg !95
  store i64 0, ptr %field116, align 8, !dbg !95
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct113, i32 0, i32 3, !dbg !95
  store i64 0, ptr %field117, align 8, !dbg !95
  %field118 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct113, i32 0, i32 4, !dbg !95
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), ptr %field118, align 8, !dbg !95
  %struct.i64119 = ptrtoint ptr %struct113 to i64, !dbg !95
  ret i64 %struct.i64119, !dbg !95

else111:                                          ; preds = %then100
  br label %merge112, !dbg !95

merge112:                                         ; preds = %else111
  br label %merge102, !dbg !95
}

define i64 @checker_add_error(i64 %0, i64 %1) !dbg !97 {
entry:
  %checker = alloca i64, align 8, !dbg !96
  store i64 %0, ptr %checker, align 8, !dbg !96
  %result = alloca i64, align 8, !dbg !96
  store i64 %1, ptr %result, align 8, !dbg !96
  %checker1 = load i64, ptr %checker, align 8, !dbg !96, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !96
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !96
  %errors = load i64, ptr %field, align 8, !dbg !96
  %result2 = load i64, ptr %result, align 8, !dbg !96, !tbaa !5
  %call = call i64 @List.push(i64 %errors, i64 %result2), !dbg !96
  ret i64 %call, !dbg !96
}

declare i64 @List.push(i64, i64)

define i64 @checker_add_warning(i64 %0, i64 %1) !dbg !98 {
entry:
  %checker = alloca i64, align 8, !dbg !96
  store i64 %0, ptr %checker, align 8, !dbg !96
  %result = alloca i64, align 8, !dbg !96
  store i64 %1, ptr %result, align 8, !dbg !96
  %checker1 = load i64, ptr %checker, align 8, !dbg !96, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !96
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !96
  %warnings = load i64, ptr %field, align 8, !dbg !96
  %result2 = load i64, ptr %result, align 8, !dbg !96, !tbaa !5
  %call = call i64 @List.push(i64 %warnings, i64 %result2), !dbg !96
  ret i64 %call, !dbg !96
}

define i64 @checker_error_count(i64 %0) !dbg !99 {
entry:
  %checker = alloca i64, align 8, !dbg !96
  store i64 %0, ptr %checker, align 8, !dbg !96
  %checker1 = load i64, ptr %checker, align 8, !dbg !103, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !103
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !103
  %errors = load i64, ptr %field, align 8, !dbg !103
  %call = call i64 @List.len(i64 %errors), !dbg !103
  %len = alloca i64, align 8, !dbg !103
  store i64 %call, ptr %len, align 8, !dbg !103
    #dbg_declare(ptr %len, !101, !DIExpression(), !104)
  %count = alloca i64, align 8, !dbg !105
  store i64 %call, ptr %count, align 8, !dbg !105
    #dbg_declare(ptr %count, !102, !DIExpression(), !106)
  ret i64 %call, !dbg !107
}

declare i64 @List.len(i64)

define i64 @checker_warning_count(i64 %0) !dbg !108 {
entry:
  %checker = alloca i64, align 8, !dbg !107
  store i64 %0, ptr %checker, align 8, !dbg !107
  %checker1 = load i64, ptr %checker, align 8, !dbg !112, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !112
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !112
  %warnings = load i64, ptr %field, align 8, !dbg !112
  %call = call i64 @List.len(i64 %warnings), !dbg !112
  %len = alloca i64, align 8, !dbg !112
  store i64 %call, ptr %len, align 8, !dbg !112
    #dbg_declare(ptr %len, !110, !DIExpression(), !113)
  %count = alloca i64, align 8, !dbg !114
  store i64 %call, ptr %count, align 8, !dbg !114
    #dbg_declare(ptr %count, !111, !DIExpression(), !115)
  ret i64 %call, !dbg !116
}

define i64 @checker_summary(i64 %0) !dbg !117 {
entry:
  %checker = alloca i64, align 8, !dbg !116
  store i64 %0, ptr %checker, align 8, !dbg !116
  %checker1 = load i64, ptr %checker, align 8, !dbg !123, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !123
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !123
  %context = load i64, ptr %field, align 8, !dbg !123
  %call = call i64 @async_context_name(i64 %context), !dbg !123
  %ctx = alloca i64, align 8, !dbg !123
  store i64 %call, ptr %ctx, align 8, !dbg !123
    #dbg_declare(ptr %ctx, !119, !DIExpression(), !124)
  %checker2 = load i64, ptr %checker, align 8, !dbg !125, !tbaa !5
  %s.ptr3 = inttoptr i64 %checker2 to ptr, !dbg !125
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !125
  %current_effects = load i64, ptr %field4, align 8, !dbg !125
  %call5 = call i64 @effect_set_summary(i64 %current_effects), !dbg !125
  %effs = alloca i64, align 8, !dbg !125
  store i64 %call5, ptr %effs, align 8, !dbg !125
    #dbg_declare(ptr %effs, !120, !DIExpression(), !126)
  %checker6 = load i64, ptr %checker, align 8, !dbg !127, !tbaa !5
  %s.ptr7 = inttoptr i64 %checker6 to ptr, !dbg !127
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 2, !dbg !127
  %errors = load i64, ptr %field8, align 8, !dbg !127
  %call9 = call i64 @List.len(i64 %errors), !dbg !127
  %err_count = alloca i64, align 8, !dbg !127
  store i64 %call9, ptr %err_count, align 8, !dbg !127
    #dbg_declare(ptr %err_count, !121, !DIExpression(), !128)
  %checker10 = load i64, ptr %checker, align 8, !dbg !129, !tbaa !5
  %s.ptr11 = inttoptr i64 %checker10 to ptr, !dbg !129
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 3, !dbg !129
  %warnings = load i64, ptr %field12, align 8, !dbg !129
  %call13 = call i64 @List.len(i64 %warnings), !dbg !129
  %warn_count = alloca i64, align 8, !dbg !129
  store i64 %call13, ptr %warn_count, align 8, !dbg !129
    #dbg_declare(ptr %warn_count, !122, !DIExpression(), !130)
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), i64 %call), !dbg !131
  %concat14 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !131
  %concat15 = call i64 @__vela_string_concat(i64 %concat14, i64 %call5), !dbg !131
  %concat16 = call i64 @__vela_string_concat(i64 %concat15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !131
  %istr = call i64 @__vela_i64_to_string(i64 %call9), !dbg !131
  %concat17 = call i64 @__vela_string_concat(i64 %concat16, i64 %istr), !dbg !131
  %concat18 = call i64 @__vela_string_concat(i64 %concat17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !131
  %istr19 = call i64 @__vela_i64_to_string(i64 %call13), !dbg !131
  %concat20 = call i64 @__vela_string_concat(i64 %concat18, i64 %istr19), !dbg !131
  %concat21 = call i64 @__vela_string_concat(i64 %concat20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !131
  %checker22 = load i64, ptr %checker, align 8, !dbg !131, !tbaa !5
  %s.ptr23 = inttoptr i64 %checker22 to ptr, !dbg !131
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 5, !dbg !131
  %async_depth = load i64, ptr %field24, align 8, !dbg !131
  %istr25 = call i64 @__vela_i64_to_string(i64 %async_depth), !dbg !131
  %concat26 = call i64 @__vela_string_concat(i64 %concat21, i64 %istr25), !dbg !131
  %concat27 = call i64 @__vela_string_concat(i64 %concat26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !131
  ret i64 %concat27, !dbg !131
}

declare i64 @__vela_i64_to_string(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/async_check.vl", directory: ".")
!2 = distinct !DISubprogram(name: "effect_kind_name", linkageName: "effect_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 122, column: 31, scope: !2)
!10 = !DILocation(line: 117, column: 30, scope: !2)
!11 = !DILocation(line: 118, column: 28, scope: !2)
!12 = !DILocation(line: 119, column: 31, scope: !2)
!13 = !DILocation(line: 120, column: 34, scope: !2)
!14 = !DILocation(line: 121, column: 33, scope: !2)
!15 = distinct !DISubprogram(name: "async_context_name", linkageName: "async_context_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!16 = !DILocation(line: 132, column: 36, scope: !15)
!17 = !DILocation(line: 129, column: 40, scope: !15)
!18 = !DILocation(line: 130, column: 41, scope: !15)
!19 = !DILocation(line: 131, column: 41, scope: !15)
!20 = distinct !DISubprogram(name: "async_check_error_name", linkageName: "async_check_error_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 145, column: 45, scope: !20)
!22 = !DILocation(line: 140, column: 48, scope: !20)
!23 = !DILocation(line: 141, column: 52, scope: !20)
!24 = !DILocation(line: 142, column: 46, scope: !20)
!25 = !DILocation(line: 143, column: 50, scope: !20)
!26 = !DILocation(line: 144, column: 52, scope: !20)
!27 = distinct !DISubprogram(name: "new_effect_set", linkageName: "new_effect_set", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!28 = !DILocation(line: 155, column: 5, scope: !27)
!29 = distinct !DISubprogram(name: "effect_set_is_pure", linkageName: "effect_set_is_pure", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 166, column: 21, scope: !29)
!31 = !DILocation(line: 167, column: 24, scope: !29)
!32 = !DILocation(line: 168, column: 27, scope: !29)
!33 = !DILocation(line: 169, column: 27, scope: !29)
!34 = !DILocation(line: 170, column: 24, scope: !29)
!35 = !DILocation(line: 171, column: 5, scope: !29)
!36 = distinct !DISubprogram(name: "effect_set_has_effect", linkageName: "effect_set_has_effect", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = !DILocation(line: 183, column: 31, scope: !36)
!38 = !DILocation(line: 178, column: 30, scope: !36)
!39 = !DILocation(line: 179, column: 28, scope: !36)
!40 = !DILocation(line: 180, column: 31, scope: !36)
!41 = !DILocation(line: 181, column: 34, scope: !36)
!42 = !DILocation(line: 182, column: 33, scope: !36)
!43 = distinct !DISubprogram(name: "effect_set_add", linkageName: "effect_set_add", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !44)
!44 = !{!45}
!45 = !DILocalVariable(name: "result", scope: !43, file: !1, line: 190, type: !46)
!46 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!47 = !DILocation(line: 190, column: 5, scope: !43)
!48 = !DILocation(line: 190, scope: !43)
!49 = !DILocation(line: 203, column: 48, scope: !43)
!50 = !DILocation(line: 205, column: 5, scope: !43)
!51 = !DILocation(line: 199, column: 42, scope: !43)
!52 = !DILocation(line: 200, column: 48, scope: !43)
!53 = !DILocation(line: 201, column: 54, scope: !43)
!54 = !DILocation(line: 202, column: 53, scope: !43)
!55 = distinct !DISubprogram(name: "effect_set_summary", linkageName: "effect_set_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!56 = !DILocation(line: 211, column: 9, scope: !55)
!57 = !DILocation(line: 213, column: 5, scope: !55)
!58 = distinct !DISubprogram(name: "new_async_checker", linkageName: "new_async_checker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!59 = !DILocation(line: 223, column: 5, scope: !58)
!60 = distinct !DISubprogram(name: "checker_enter_async", linkageName: "checker_enter_async", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!61 = !DILocation(line: 236, column: 21, scope: !60)
!62 = !DILocation(line: 237, column: 25, scope: !60)
!63 = distinct !DISubprogram(name: "checker_exit_async", linkageName: "checker_exit_async", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!64 = !DILocation(line: 245, column: 29, scope: !63)
!65 = !DILocation(line: 248, column: 25, scope: !63)
!66 = distinct !DISubprogram(name: "checker_enter_taskgroup", linkageName: "checker_enter_taskgroup", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!67 = !DILocation(line: 255, column: 21, scope: !66)
!68 = !DILocation(line: 256, column: 29, scope: !66)
!69 = distinct !DISubprogram(name: "checker_exit_taskgroup", linkageName: "checker_exit_taskgroup", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!70 = !DILocation(line: 264, column: 33, scope: !69)
!71 = !DILocation(line: 267, column: 25, scope: !69)
!72 = !DILocation(line: 271, column: 25, scope: !69)
!73 = !DILocation(line: 269, column: 25, scope: !69)
!74 = distinct !DISubprogram(name: "checker_is_in_async", linkageName: "checker_is_in_async", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!75 = !DILocation(line: 281, column: 16, scope: !74)
!76 = !DILocation(line: 279, column: 41, scope: !74)
!77 = !DILocation(line: 280, column: 41, scope: !74)
!78 = distinct !DISubprogram(name: "checker_is_in_taskgroup", linkageName: "checker_is_in_taskgroup", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!79 = !DILocation(line: 287, column: 5, scope: !78)
!80 = distinct !DISubprogram(name: "check_await_valid", linkageName: "check_await_valid", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!81 = !DILocation(line: 299, column: 9, scope: !80)
!82 = !DILocation(line: 307, column: 5, scope: !80)
!83 = distinct !DISubprogram(name: "check_async_call", linkageName: "check_async_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!84 = !DILocation(line: 323, column: 13, scope: !83)
!85 = !DILocation(line: 335, column: 13, scope: !83)
!86 = !DILocation(line: 344, column: 5, scope: !83)
!87 = distinct !DISubprogram(name: "check_spawn_valid", linkageName: "check_spawn_valid", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!88 = !DILocation(line: 357, column: 9, scope: !87)
!89 = !DILocation(line: 365, column: 5, scope: !87)
!90 = distinct !DISubprogram(name: "check_effect_propagation", linkageName: "check_effect_propagation", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!91 = !DILocation(line: 386, column: 13, scope: !90)
!92 = !DILocation(line: 398, column: 17, scope: !90)
!93 = !DILocation(line: 410, column: 13, scope: !90)
!94 = !DILocation(line: 421, column: 13, scope: !90)
!95 = !DILocation(line: 432, column: 13, scope: !90)
!96 = !DILocation(line: 441, column: 5, scope: !90)
!97 = distinct !DISubprogram(name: "checker_add_error", linkageName: "checker_add_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!98 = distinct !DISubprogram(name: "checker_add_warning", linkageName: "checker_add_warning", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!99 = distinct !DISubprogram(name: "checker_error_count", linkageName: "checker_error_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !100)
!100 = !{!101, !102}
!101 = !DILocalVariable(name: "len", scope: !99, file: !1, line: 466, type: !46)
!102 = !DILocalVariable(name: "count", scope: !99, file: !1, line: 467, type: !46)
!103 = !DILocation(line: 466, column: 5, scope: !99)
!104 = !DILocation(line: 466, scope: !99)
!105 = !DILocation(line: 467, column: 5, scope: !99)
!106 = !DILocation(line: 467, scope: !99)
!107 = !DILocation(line: 468, column: 5, scope: !99)
!108 = distinct !DISubprogram(name: "checker_warning_count", linkageName: "checker_warning_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !109)
!109 = !{!110, !111}
!110 = !DILocalVariable(name: "len", scope: !108, file: !1, line: 473, type: !46)
!111 = !DILocalVariable(name: "count", scope: !108, file: !1, line: 474, type: !46)
!112 = !DILocation(line: 473, column: 5, scope: !108)
!113 = !DILocation(line: 473, scope: !108)
!114 = !DILocation(line: 474, column: 5, scope: !108)
!115 = !DILocation(line: 474, scope: !108)
!116 = !DILocation(line: 475, column: 5, scope: !108)
!117 = distinct !DISubprogram(name: "checker_summary", linkageName: "checker_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !118)
!118 = !{!119, !120, !121, !122}
!119 = !DILocalVariable(name: "ctx", scope: !117, file: !1, line: 484, type: !46)
!120 = !DILocalVariable(name: "effs", scope: !117, file: !1, line: 485, type: !46)
!121 = !DILocalVariable(name: "err_count", scope: !117, file: !1, line: 486, type: !46)
!122 = !DILocalVariable(name: "warn_count", scope: !117, file: !1, line: 487, type: !46)
!123 = !DILocation(line: 484, column: 5, scope: !117)
!124 = !DILocation(line: 484, scope: !117)
!125 = !DILocation(line: 485, column: 5, scope: !117)
!126 = !DILocation(line: 485, scope: !117)
!127 = !DILocation(line: 486, column: 5, scope: !117)
!128 = !DILocation(line: 486, scope: !117)
!129 = !DILocation(line: 487, column: 5, scope: !117)
!130 = !DILocation(line: 487, scope: !117)
!131 = !DILocation(line: 488, column: 5, scope: !117)
