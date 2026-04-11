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

define i64 @EffectSet.__field_get_has_io(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %has_io = load i64, ptr %f.ptr, align 8
  ret i64 %has_io
}

define i64 @EffectSet.__field_set_has_io(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @EffectSet.__field_get_has_async(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %has_async = load i64, ptr %f.ptr, align 8
  ret i64 %has_async
}

define i64 @EffectSet.__field_set_has_async(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @EffectSet.__field_get_has_blocking(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %has_blocking = load i64, ptr %f.ptr, align 8
  ret i64 %has_blocking
}

define i64 @EffectSet.__field_set_has_blocking(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @EffectSet.__field_get_has_no_panic(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %has_no_panic = load i64, ptr %f.ptr, align 8
  ret i64 %has_no_panic
}

define i64 @EffectSet.__field_set_has_no_panic(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @EffectSet.__field_get_has_alloc(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %has_alloc = load i64, ptr %f.ptr, align 8
  ret i64 %has_alloc
}

define i64 @EffectSet.__field_set_has_alloc(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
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

define i64 @AsyncCheckResult.__field_get_is_valid(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %is_valid = load i64, ptr %f.ptr, align 8
  ret i64 %is_valid
}

define i64 @AsyncCheckResult.__field_set_is_valid(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsyncCheckResult.__field_get_error_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %error_kind = load i64, ptr %f.ptr, align 8
  ret i64 %error_kind
}

define i64 @AsyncCheckResult.__field_set_error_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsyncCheckResult.__field_get_source_line(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %source_line = load i64, ptr %f.ptr, align 8
  ret i64 %source_line
}

define i64 @AsyncCheckResult.__field_set_source_line(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsyncCheckResult.__field_get_source_col(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %source_col = load i64, ptr %f.ptr, align 8
  ret i64 %source_col
}

define i64 @AsyncCheckResult.__field_set_source_col(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsyncCheckResult.__field_get_message(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %message = load i64, ptr %f.ptr, align 8
  ret i64 %message
}

define i64 @AsyncCheckResult.__field_set_message(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsyncChecker.__field_get_context(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %context = load i64, ptr %f.ptr, align 8
  ret i64 %context
}

define i64 @AsyncChecker.__field_set_context(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsyncChecker.__field_get_current_effects(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %current_effects = load i64, ptr %f.ptr, align 8
  ret i64 %current_effects
}

define i64 @AsyncChecker.__field_set_current_effects(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsyncChecker.__field_get_errors(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %errors = load i64, ptr %f.ptr, align 8
  ret i64 %errors
}

define i64 @AsyncChecker.__field_set_errors(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsyncChecker.__field_get_warnings(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %warnings = load i64, ptr %f.ptr, align 8
  ret i64 %warnings
}

define i64 @AsyncChecker.__field_set_warnings(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsyncChecker.__field_get_taskgroup_depth(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %taskgroup_depth = load i64, ptr %f.ptr, align 8
  ret i64 %taskgroup_depth
}

define i64 @AsyncChecker.__field_set_taskgroup_depth(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsyncChecker.__field_get_async_depth(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %async_depth = load i64, ptr %f.ptr, align 8
  ret i64 %async_depth
}

define i64 @AsyncChecker.__field_set_async_depth(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @effect_kind_name(i64 %0) !dbg !2 {
entry:
  %kind = alloca i64, align 8
  store i64 %0, ptr %kind, align 8
  %kind1 = load i64, ptr %kind, align 8
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %kind1, 255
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
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !7

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !7
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !7

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !8

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !8
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !8

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !9

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !9
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !9

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !10

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !10
  br i1 %match.cmp15, label %match.arm14, label %match.end, !dbg !10

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !5
}

define ptr @async_context_name(i64 %0) !dbg !11 {
entry:
  %ctx = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %ctx, align 8, !dbg !5
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !5
  %match.res = alloca i64, align 8, !dbg !5
  store i64 0, ptr %match.res, align 8, !dbg !5
  %tag = and i64 %ctx1, 255, !dbg !5
  %match.cmp = icmp eq i64 %tag, 0, !dbg !5
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !5

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !12
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !12
  ret ptr %ret.ptr, !dbg !12

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !13

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !13
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !13

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !14

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !14
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !14

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !15

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !15
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !15

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !12
}

define ptr @async_check_error_name(i64 %0) !dbg !16 {
entry:
  %err = alloca i64, align 8, !dbg !12
  store i64 %0, ptr %err, align 8, !dbg !12
  %err1 = load i64, ptr %err, align 8, !dbg !12
  %match.res = alloca i64, align 8, !dbg !12
  store i64 0, ptr %match.res, align 8, !dbg !12
  %tag = and i64 %err1, 255, !dbg !12
  %match.cmp = icmp eq i64 %tag, 0, !dbg !12
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !12

match.end:                                        ; preds = %match.next13
  %match.val = load i64, ptr %match.res, align 8, !dbg !17
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !17
  ret ptr %ret.ptr, !dbg !17

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !18

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !18
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !18

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !19

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !19
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !19

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !20

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !20
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !20

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !21

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !21
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !21

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !22

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !22
  br i1 %match.cmp15, label %match.arm14, label %match.end, !dbg !22

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !17
}

define ptr @new_effect_set() !dbg !23 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !24
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !24
  store i64 0, ptr %field, align 8, !dbg !24
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !24
  store i64 0, ptr %field1, align 8, !dbg !24
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !24
  store i64 0, ptr %field2, align 8, !dbg !24
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !24
  store i64 0, ptr %field3, align 8, !dbg !24
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !24
  store i64 0, ptr %field4, align 8, !dbg !24
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !24
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !24
  ret ptr %ret.ptr, !dbg !24
}

declare noalias ptr @malloc(i32)

define i1 @effect_set_is_pure(ptr %0) !dbg !25 {
entry:
  %set = alloca ptr, align 8, !dbg !24
  store ptr %0, ptr %set, align 8, !dbg !24
  %set1 = load ptr, ptr %set, align 8, !dbg !24
  %v.i64 = ptrtoint ptr %set1 to i64, !dbg !24
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !24
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !24
  %has_io = load i64, ptr %field, align 8, !dbg !24
  %cond = trunc i64 %has_io to i1, !dbg !24
  br i1 %cond, label %then, label %else, !dbg !24

then:                                             ; preds = %entry
  ret i1 false, !dbg !26

else:                                             ; preds = %entry
  br label %merge, !dbg !26

merge:                                            ; preds = %else
  %set2 = load ptr, ptr %set, align 8, !dbg !26
  %v.i643 = ptrtoint ptr %set2 to i64, !dbg !26
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !26
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !26
  %has_async = load i64, ptr %field5, align 8, !dbg !26
  %cond6 = trunc i64 %has_async to i1, !dbg !26
  br i1 %cond6, label %then7, label %else8, !dbg !26

then7:                                            ; preds = %merge
  ret i1 false, !dbg !27

else8:                                            ; preds = %merge
  br label %merge9, !dbg !27

merge9:                                           ; preds = %else8
  %set10 = load ptr, ptr %set, align 8, !dbg !27
  %v.i6411 = ptrtoint ptr %set10 to i64, !dbg !27
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !27
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !27
  %has_blocking = load i64, ptr %field13, align 8, !dbg !27
  %cond14 = trunc i64 %has_blocking to i1, !dbg !27
  br i1 %cond14, label %then15, label %else16, !dbg !27

then15:                                           ; preds = %merge9
  ret i1 false, !dbg !28

else16:                                           ; preds = %merge9
  br label %merge17, !dbg !28

merge17:                                          ; preds = %else16
  %set18 = load ptr, ptr %set, align 8, !dbg !28
  %v.i6419 = ptrtoint ptr %set18 to i64, !dbg !28
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !28
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 3, !dbg !28
  %has_no_panic = load i64, ptr %field21, align 8, !dbg !28
  %cond22 = trunc i64 %has_no_panic to i1, !dbg !28
  br i1 %cond22, label %then23, label %else24, !dbg !28

then23:                                           ; preds = %merge17
  ret i1 false, !dbg !29

else24:                                           ; preds = %merge17
  br label %merge25, !dbg !29

merge25:                                          ; preds = %else24
  %set26 = load ptr, ptr %set, align 8, !dbg !29
  %v.i6427 = ptrtoint ptr %set26 to i64, !dbg !29
  %s.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !29
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 4, !dbg !29
  %has_alloc = load i64, ptr %field29, align 8, !dbg !29
  %cond30 = trunc i64 %has_alloc to i1, !dbg !29
  br i1 %cond30, label %then31, label %else32, !dbg !29

then31:                                           ; preds = %merge25
  ret i1 false, !dbg !30

else32:                                           ; preds = %merge25
  br label %merge33, !dbg !30

merge33:                                          ; preds = %else32
  ret i1 true, !dbg !31
}

define i1 @effect_set_has_effect(ptr %0, i64 %1) !dbg !32 {
entry:
  %set = alloca ptr, align 8, !dbg !31
  store ptr %0, ptr %set, align 8, !dbg !31
  %kind = alloca i64, align 8, !dbg !31
  store i64 %1, ptr %kind, align 8, !dbg !31
  %kind1 = load i64, ptr %kind, align 8, !dbg !31
  %match.res = alloca i64, align 8, !dbg !31
  store i64 0, ptr %match.res, align 8, !dbg !31
  %tag = and i64 %kind1, 255, !dbg !31
  %match.cmp = icmp eq i64 %tag, 0, !dbg !31
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !31

match.end:                                        ; preds = %match.next27
  %match.val = load i64, ptr %match.res, align 8, !dbg !33
  %r.i140 = trunc i64 %match.val to i1, !dbg !33
  ret i1 %r.i140, !dbg !33

match.arm:                                        ; preds = %entry
  %set2 = load ptr, ptr %set, align 8, !dbg !34
  %v.i64 = ptrtoint ptr %set2 to i64, !dbg !34
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !34
  %call = call i1 @effect_set_is_pure(ptr %a.ptr), !dbg !34
  %p.i64 = zext i1 %call to i64, !dbg !34
  %r.i1 = trunc i64 %p.i64 to i1, !dbg !34
  ret i1 %r.i1, !dbg !34

match.next:                                       ; preds = %entry
  %match.cmp4 = icmp eq i64 %tag, 1, !dbg !34
  br i1 %match.cmp4, label %match.arm3, label %match.next5, !dbg !34

match.arm3:                                       ; preds = %match.next
  %set6 = load ptr, ptr %set, align 8, !dbg !35
  %v.i647 = ptrtoint ptr %set6 to i64, !dbg !35
  %s.ptr = inttoptr i64 %v.i647 to ptr, !dbg !35
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !35
  %has_io = load i64, ptr %field, align 8, !dbg !35
  %r.i18 = trunc i64 %has_io to i1, !dbg !35
  ret i1 %r.i18, !dbg !35

match.next5:                                      ; preds = %match.next
  %match.cmp10 = icmp eq i64 %tag, 2, !dbg !35
  br i1 %match.cmp10, label %match.arm9, label %match.next11, !dbg !35

match.arm9:                                       ; preds = %match.next5
  %set12 = load ptr, ptr %set, align 8, !dbg !36
  %v.i6413 = ptrtoint ptr %set12 to i64, !dbg !36
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !36
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 1, !dbg !36
  %has_async = load i64, ptr %field15, align 8, !dbg !36
  %r.i116 = trunc i64 %has_async to i1, !dbg !36
  ret i1 %r.i116, !dbg !36

match.next11:                                     ; preds = %match.next5
  %match.cmp18 = icmp eq i64 %tag, 3, !dbg !36
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !36

match.arm17:                                      ; preds = %match.next11
  %set20 = load ptr, ptr %set, align 8, !dbg !37
  %v.i6421 = ptrtoint ptr %set20 to i64, !dbg !37
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !37
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 2, !dbg !37
  %has_blocking = load i64, ptr %field23, align 8, !dbg !37
  %r.i124 = trunc i64 %has_blocking to i1, !dbg !37
  ret i1 %r.i124, !dbg !37

match.next19:                                     ; preds = %match.next11
  %match.cmp26 = icmp eq i64 %tag, 4, !dbg !37
  br i1 %match.cmp26, label %match.arm25, label %match.next27, !dbg !37

match.arm25:                                      ; preds = %match.next19
  %set28 = load ptr, ptr %set, align 8, !dbg !38
  %v.i6429 = ptrtoint ptr %set28 to i64, !dbg !38
  %s.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !38
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 3, !dbg !38
  %has_no_panic = load i64, ptr %field31, align 8, !dbg !38
  %r.i132 = trunc i64 %has_no_panic to i1, !dbg !38
  ret i1 %r.i132, !dbg !38

match.next27:                                     ; preds = %match.next19
  %match.cmp34 = icmp eq i64 %tag, 5, !dbg !38
  br i1 %match.cmp34, label %match.arm33, label %match.end, !dbg !38

match.arm33:                                      ; preds = %match.next27
  %set35 = load ptr, ptr %set, align 8, !dbg !33
  %v.i6436 = ptrtoint ptr %set35 to i64, !dbg !33
  %s.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !33
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 4, !dbg !33
  %has_alloc = load i64, ptr %field38, align 8, !dbg !33
  %r.i139 = trunc i64 %has_alloc to i1, !dbg !33
  ret i1 %r.i139, !dbg !33
}

define ptr @effect_set_add(ptr %0, i64 %1) !dbg !39 {
entry:
  %set = alloca ptr, align 8, !dbg !33
  store ptr %0, ptr %set, align 8, !dbg !33
  %kind = alloca i64, align 8, !dbg !33
  store i64 %1, ptr %kind, align 8, !dbg !33
  %result = alloca ptr, align 8, !dbg !43
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !43
  %set1 = load ptr, ptr %set, align 8, !dbg !43
  %v.i64 = ptrtoint ptr %set1 to i64, !dbg !43
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !43
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !43
  %has_io = load i64, ptr %field, align 8, !dbg !43
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !43
  store i64 %has_io, ptr %field2, align 8, !dbg !43
  %set3 = load ptr, ptr %set, align 8, !dbg !43
  %v.i644 = ptrtoint ptr %set3 to i64, !dbg !43
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !43
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !43
  %has_async = load i64, ptr %field6, align 8, !dbg !43
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !43
  store i64 %has_async, ptr %field7, align 8, !dbg !43
  %set8 = load ptr, ptr %set, align 8, !dbg !43
  %v.i649 = ptrtoint ptr %set8 to i64, !dbg !43
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !43
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !43
  %has_blocking = load i64, ptr %field11, align 8, !dbg !43
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !43
  store i64 %has_blocking, ptr %field12, align 8, !dbg !43
  %set13 = load ptr, ptr %set, align 8, !dbg !43
  %v.i6414 = ptrtoint ptr %set13 to i64, !dbg !43
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !43
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 3, !dbg !43
  %has_no_panic = load i64, ptr %field16, align 8, !dbg !43
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !43
  store i64 %has_no_panic, ptr %field17, align 8, !dbg !43
  %set18 = load ptr, ptr %set, align 8, !dbg !43
  %v.i6419 = ptrtoint ptr %set18 to i64, !dbg !43
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !43
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 4, !dbg !43
  %has_alloc = load i64, ptr %field21, align 8, !dbg !43
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !43
  store i64 %has_alloc, ptr %field22, align 8, !dbg !43
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !43
  store i64 %struct.i64, ptr %result, align 8, !dbg !43
    #dbg_declare(ptr %result, !41, !DIExpression(), !44)
  %kind23 = load i64, ptr %kind, align 8, !dbg !43
  %match.res = alloca i64, align 8, !dbg !43
  store i64 0, ptr %match.res, align 8, !dbg !43
  %tag = and i64 %kind23, 255, !dbg !43
  %match.cmp = icmp eq i64 %tag, 0, !dbg !43
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !43

match.end:                                        ; preds = %match.arm52, %match.next47, %match.arm45, %match.arm38, %match.arm31, %match.arm24, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !45
  %result58 = load ptr, ptr %result, align 8, !dbg !46
  %v.i6459 = ptrtoint ptr %result58 to i64, !dbg !46
  %ret.ptr = inttoptr i64 %v.i6459 to ptr, !dbg !46
  ret ptr %ret.ptr, !dbg !46

match.arm:                                        ; preds = %entry
  br label %match.end, !dbg !43

match.next:                                       ; preds = %entry
  %match.cmp25 = icmp eq i64 %tag, 1, !dbg !43
  br i1 %match.cmp25, label %match.arm24, label %match.next26, !dbg !43

match.arm24:                                      ; preds = %match.next
  %result27 = load ptr, ptr %result, align 8, !dbg !47
  %v.i6428 = ptrtoint ptr %result27 to i64, !dbg !47
  %s.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !47
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 0, !dbg !47
  store i64 1, ptr %field30, align 8, !dbg !47
  store i64 1, ptr %match.res, align 8, !dbg !47
  br label %match.end, !dbg !47

match.next26:                                     ; preds = %match.next
  %match.cmp32 = icmp eq i64 %tag, 2, !dbg !47
  br i1 %match.cmp32, label %match.arm31, label %match.next33, !dbg !47

match.arm31:                                      ; preds = %match.next26
  %result34 = load ptr, ptr %result, align 8, !dbg !48
  %v.i6435 = ptrtoint ptr %result34 to i64, !dbg !48
  %s.ptr36 = inttoptr i64 %v.i6435 to ptr, !dbg !48
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 1, !dbg !48
  store i64 1, ptr %field37, align 8, !dbg !48
  store i64 1, ptr %match.res, align 8, !dbg !48
  br label %match.end, !dbg !48

match.next33:                                     ; preds = %match.next26
  %match.cmp39 = icmp eq i64 %tag, 3, !dbg !48
  br i1 %match.cmp39, label %match.arm38, label %match.next40, !dbg !48

match.arm38:                                      ; preds = %match.next33
  %result41 = load ptr, ptr %result, align 8, !dbg !49
  %v.i6442 = ptrtoint ptr %result41 to i64, !dbg !49
  %s.ptr43 = inttoptr i64 %v.i6442 to ptr, !dbg !49
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 2, !dbg !49
  store i64 1, ptr %field44, align 8, !dbg !49
  store i64 1, ptr %match.res, align 8, !dbg !49
  br label %match.end, !dbg !49

match.next40:                                     ; preds = %match.next33
  %match.cmp46 = icmp eq i64 %tag, 4, !dbg !49
  br i1 %match.cmp46, label %match.arm45, label %match.next47, !dbg !49

match.arm45:                                      ; preds = %match.next40
  %result48 = load ptr, ptr %result, align 8, !dbg !50
  %v.i6449 = ptrtoint ptr %result48 to i64, !dbg !50
  %s.ptr50 = inttoptr i64 %v.i6449 to ptr, !dbg !50
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 3, !dbg !50
  store i64 1, ptr %field51, align 8, !dbg !50
  store i64 1, ptr %match.res, align 8, !dbg !50
  br label %match.end, !dbg !50

match.next47:                                     ; preds = %match.next40
  %match.cmp53 = icmp eq i64 %tag, 5, !dbg !50
  br i1 %match.cmp53, label %match.arm52, label %match.end, !dbg !50

match.arm52:                                      ; preds = %match.next47
  %result54 = load ptr, ptr %result, align 8, !dbg !45
  %v.i6455 = ptrtoint ptr %result54 to i64, !dbg !45
  %s.ptr56 = inttoptr i64 %v.i6455 to ptr, !dbg !45
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 4, !dbg !45
  store i64 1, ptr %field57, align 8, !dbg !45
  store i64 1, ptr %match.res, align 8, !dbg !45
  br label %match.end, !dbg !45
}

define ptr @effect_set_summary(ptr %0) !dbg !51 {
entry:
  %set = alloca ptr, align 8, !dbg !46
  store ptr %0, ptr %set, align 8, !dbg !46
  %set1 = load ptr, ptr %set, align 8, !dbg !46
  %v.i64 = ptrtoint ptr %set1 to i64, !dbg !46
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !46
  %call = call i1 @effect_set_is_pure(ptr %a.ptr), !dbg !46
  %p.i64 = zext i1 %call to i64, !dbg !46
  %cond = trunc i64 %p.i64 to i1, !dbg !46
  br i1 %cond, label %then, label %else, !dbg !46

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !52

else:                                             ; preds = %entry
  br label %merge, !dbg !52

merge:                                            ; preds = %else
  %set2 = load ptr, ptr %set, align 8, !dbg !53
  %field = call i64 @EffectSet.__field_get_has_io(ptr %set2), !dbg !53
  %istr = call ptr @__vela_i64_to_string(i64 %field), !dbg !53
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !53
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !53
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !53
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !53
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !53
  %set5 = load ptr, ptr %set, align 8, !dbg !53
  %field6 = call i64 @EffectSet.__field_get_has_async(ptr %set5), !dbg !53
  %istr7 = call ptr @__vela_i64_to_string(i64 %field6), !dbg !53
  %istr.i648 = ptrtoint ptr %istr7 to i64, !dbg !53
  %concat9 = call ptr @__vela_string_concat(i64 %concat.i644, i64 %istr.i648), !dbg !53
  %concat.i6410 = ptrtoint ptr %concat9 to i64, !dbg !53
  %concat11 = call ptr @__vela_string_concat(i64 %concat.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !53
  %concat.i6412 = ptrtoint ptr %concat11 to i64, !dbg !53
  %set13 = load ptr, ptr %set, align 8, !dbg !53
  %field14 = call i64 @EffectSet.__field_get_has_blocking(ptr %set13), !dbg !53
  %istr15 = call ptr @__vela_i64_to_string(i64 %field14), !dbg !53
  %istr.i6416 = ptrtoint ptr %istr15 to i64, !dbg !53
  %concat17 = call ptr @__vela_string_concat(i64 %concat.i6412, i64 %istr.i6416), !dbg !53
  %concat.i6418 = ptrtoint ptr %concat17 to i64, !dbg !53
  %concat19 = call ptr @__vela_string_concat(i64 %concat.i6418, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !53
  %concat.i6420 = ptrtoint ptr %concat19 to i64, !dbg !53
  %set21 = load ptr, ptr %set, align 8, !dbg !53
  %field22 = call i64 @EffectSet.__field_get_has_no_panic(ptr %set21), !dbg !53
  %istr23 = call ptr @__vela_i64_to_string(i64 %field22), !dbg !53
  %istr.i6424 = ptrtoint ptr %istr23 to i64, !dbg !53
  %concat25 = call ptr @__vela_string_concat(i64 %concat.i6420, i64 %istr.i6424), !dbg !53
  %concat.i6426 = ptrtoint ptr %concat25 to i64, !dbg !53
  %concat27 = call ptr @__vela_string_concat(i64 %concat.i6426, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !53
  %concat.i6428 = ptrtoint ptr %concat27 to i64, !dbg !53
  %set29 = load ptr, ptr %set, align 8, !dbg !53
  %field30 = call i64 @EffectSet.__field_get_has_alloc(ptr %set29), !dbg !53
  %istr31 = call ptr @__vela_i64_to_string(i64 %field30), !dbg !53
  %istr.i6432 = ptrtoint ptr %istr31 to i64, !dbg !53
  %concat33 = call ptr @__vela_string_concat(i64 %concat.i6428, i64 %istr.i6432), !dbg !53
  %concat.i6434 = ptrtoint ptr %concat33 to i64, !dbg !53
  %concat35 = call ptr @__vela_string_concat(i64 %concat.i6434, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !53
  %concat.i6436 = ptrtoint ptr %concat35 to i64, !dbg !53
  %ret.ptr = inttoptr i64 %concat.i6436 to ptr, !dbg !53
  ret ptr %ret.ptr, !dbg !53
}

declare ptr @__vela_i64_to_string(i64)

declare ptr @__vela_string_concat(ptr, ptr)

define ptr @new_async_checker() !dbg !54 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !55
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !55
  store i64 3, ptr %field, align 8, !dbg !55
  %call = call ptr @new_effect_set(), !dbg !55
  %r.i64 = ptrtoint ptr %call to i64, !dbg !55
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !55
  store i64 %r.i64, ptr %field1, align 8, !dbg !55
  %call2 = call i64 @List.new(), !dbg !55
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !55
  store i64 %call2, ptr %field3, align 8, !dbg !55
  %call4 = call i64 @List.new(), !dbg !55
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !55
  store i64 %call4, ptr %field5, align 8, !dbg !55
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !55
  store i64 0, ptr %field6, align 8, !dbg !55
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !55
  store i64 0, ptr %field7, align 8, !dbg !55
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !55
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !55
  ret ptr %ret.ptr, !dbg !55
}

declare i64 @List.new()

define void @checker_enter_async(ptr %0) !dbg !56 {
entry:
  %checker = alloca ptr, align 8, !dbg !55
  store ptr %0, ptr %checker, align 8, !dbg !55
  %checker1 = load ptr, ptr %checker, align 8, !dbg !57
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !57
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !57
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !57
  store i64 1, ptr %field, align 8, !dbg !57
  %checker2 = load ptr, ptr %checker, align 8, !dbg !58
  %v.i643 = ptrtoint ptr %checker2 to i64, !dbg !58
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !58
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 5, !dbg !58
  %async_depth = load i64, ptr %field5, align 8, !dbg !58
  %add = add i64 %async_depth, 1, !dbg !58
  %checker6 = load ptr, ptr %checker, align 8, !dbg !58
  %v.i647 = ptrtoint ptr %checker6 to i64, !dbg !58
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !58
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 5, !dbg !58
  store i64 %add, ptr %field9, align 8, !dbg !58
  ret void, !dbg !58
}

define void @checker_exit_async(ptr %0) !dbg !59 {
entry:
  %checker = alloca ptr, align 8, !dbg !58
  store ptr %0, ptr %checker, align 8, !dbg !58
  %checker1 = load ptr, ptr %checker, align 8, !dbg !58
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !58
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !58
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !58
  %async_depth = load i64, ptr %field, align 8, !dbg !58
  %gt = icmp sgt i64 %async_depth, 0, !dbg !58
  %gt.i64 = zext i1 %gt to i64, !dbg !58
  %cond = trunc i64 %gt.i64 to i1, !dbg !58
  br i1 %cond, label %then, label %else, !dbg !58

then:                                             ; preds = %entry
  %checker2 = load ptr, ptr %checker, align 8, !dbg !60
  %v.i643 = ptrtoint ptr %checker2 to i64, !dbg !60
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !60
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 5, !dbg !60
  %async_depth6 = load i64, ptr %field5, align 8, !dbg !60
  %sub = sub i64 %async_depth6, 1, !dbg !60
  %checker7 = load ptr, ptr %checker, align 8, !dbg !60
  %v.i648 = ptrtoint ptr %checker7 to i64, !dbg !60
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !60
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 5, !dbg !60
  store i64 %sub, ptr %field10, align 8, !dbg !60
  br label %merge, !dbg !60

else:                                             ; preds = %entry
  br label %merge, !dbg !60

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %sub, %then ], [ 0, %else ], !dbg !60
  %checker11 = load ptr, ptr %checker, align 8, !dbg !60
  %v.i6412 = ptrtoint ptr %checker11 to i64, !dbg !60
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !60
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 5, !dbg !60
  %async_depth15 = load i64, ptr %field14, align 8, !dbg !60
  %eq = icmp eq i64 %async_depth15, 0, !dbg !60
  %eq.i64 = zext i1 %eq to i64, !dbg !60
  %cond16 = trunc i64 %eq.i64 to i1, !dbg !60
  br i1 %cond16, label %then17, label %else18, !dbg !60

then17:                                           ; preds = %merge
  %checker20 = load ptr, ptr %checker, align 8, !dbg !61
  %v.i6421 = ptrtoint ptr %checker20 to i64, !dbg !61
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !61
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 0, !dbg !61
  store i64 0, ptr %field23, align 8, !dbg !61
  br label %merge19, !dbg !61

else18:                                           ; preds = %merge
  br label %merge19, !dbg !61

merge19:                                          ; preds = %else18, %then17
  %ifval24 = phi i64 [ 0, %then17 ], [ 0, %else18 ], !dbg !61
  ret void, !dbg !61
}

define void @checker_enter_taskgroup(ptr %0) !dbg !62 {
entry:
  %checker = alloca ptr, align 8, !dbg !61
  store ptr %0, ptr %checker, align 8, !dbg !61
  %checker1 = load ptr, ptr %checker, align 8, !dbg !63
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !63
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !63
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !63
  store i64 2, ptr %field, align 8, !dbg !63
  %checker2 = load ptr, ptr %checker, align 8, !dbg !64
  %v.i643 = ptrtoint ptr %checker2 to i64, !dbg !64
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !64
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !64
  %taskgroup_depth = load i64, ptr %field5, align 8, !dbg !64
  %add = add i64 %taskgroup_depth, 1, !dbg !64
  %checker6 = load ptr, ptr %checker, align 8, !dbg !64
  %v.i647 = ptrtoint ptr %checker6 to i64, !dbg !64
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !64
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 4, !dbg !64
  store i64 %add, ptr %field9, align 8, !dbg !64
  ret void, !dbg !64
}

define void @checker_exit_taskgroup(ptr %0) !dbg !65 {
entry:
  %checker = alloca ptr, align 8, !dbg !64
  store ptr %0, ptr %checker, align 8, !dbg !64
  %checker1 = load ptr, ptr %checker, align 8, !dbg !64
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !64
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !64
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !64
  %taskgroup_depth = load i64, ptr %field, align 8, !dbg !64
  %gt = icmp sgt i64 %taskgroup_depth, 0, !dbg !64
  %gt.i64 = zext i1 %gt to i64, !dbg !64
  %cond = trunc i64 %gt.i64 to i1, !dbg !64
  br i1 %cond, label %then, label %else, !dbg !64

then:                                             ; preds = %entry
  %checker2 = load ptr, ptr %checker, align 8, !dbg !66
  %v.i643 = ptrtoint ptr %checker2 to i64, !dbg !66
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !66
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !66
  %taskgroup_depth6 = load i64, ptr %field5, align 8, !dbg !66
  %sub = sub i64 %taskgroup_depth6, 1, !dbg !66
  %checker7 = load ptr, ptr %checker, align 8, !dbg !66
  %v.i648 = ptrtoint ptr %checker7 to i64, !dbg !66
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !66
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 4, !dbg !66
  store i64 %sub, ptr %field10, align 8, !dbg !66
  br label %merge, !dbg !66

else:                                             ; preds = %entry
  br label %merge, !dbg !66

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %sub, %then ], [ 0, %else ], !dbg !66
  %checker11 = load ptr, ptr %checker, align 8, !dbg !66
  %v.i6412 = ptrtoint ptr %checker11 to i64, !dbg !66
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !66
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 4, !dbg !66
  %taskgroup_depth15 = load i64, ptr %field14, align 8, !dbg !66
  %gt16 = icmp sgt i64 %taskgroup_depth15, 0, !dbg !66
  %gt.i6417 = zext i1 %gt16 to i64, !dbg !66
  %cond18 = trunc i64 %gt.i6417 to i1, !dbg !66
  br i1 %cond18, label %then19, label %else20, !dbg !66

then19:                                           ; preds = %merge
  %checker22 = load ptr, ptr %checker, align 8, !dbg !67
  %v.i6423 = ptrtoint ptr %checker22 to i64, !dbg !67
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !67
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 0, !dbg !67
  store i64 2, ptr %field25, align 8, !dbg !67
  br label %merge21, !dbg !67

else20:                                           ; preds = %merge
  %checker26 = load ptr, ptr %checker, align 8, !dbg !67
  %v.i6427 = ptrtoint ptr %checker26 to i64, !dbg !67
  %s.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !67
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 5, !dbg !67
  %async_depth = load i64, ptr %field29, align 8, !dbg !67
  %gt30 = icmp sgt i64 %async_depth, 0, !dbg !67
  %gt.i6431 = zext i1 %gt30 to i64, !dbg !67
  %cond32 = trunc i64 %gt.i6431 to i1, !dbg !67
  br i1 %cond32, label %then33, label %else34, !dbg !67

merge21:                                          ; preds = %merge35, %then19
  %ifval45 = phi i64 [ 2, %then19 ], [ %ifval44, %merge35 ], !dbg !68
  ret void, !dbg !68

then33:                                           ; preds = %else20
  %checker36 = load ptr, ptr %checker, align 8, !dbg !69
  %v.i6437 = ptrtoint ptr %checker36 to i64, !dbg !69
  %s.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !69
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 0, !dbg !69
  store i64 1, ptr %field39, align 8, !dbg !69
  br label %merge35, !dbg !69

else34:                                           ; preds = %else20
  %checker40 = load ptr, ptr %checker, align 8, !dbg !68
  %v.i6441 = ptrtoint ptr %checker40 to i64, !dbg !68
  %s.ptr42 = inttoptr i64 %v.i6441 to ptr, !dbg !68
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 0, !dbg !68
  store i64 0, ptr %field43, align 8, !dbg !68
  br label %merge35, !dbg !68

merge35:                                          ; preds = %else34, %then33
  %ifval44 = phi i64 [ 1, %then33 ], [ 0, %else34 ], !dbg !68
  br label %merge21, !dbg !68
}

define i1 @checker_is_in_async(ptr %0) !dbg !70 {
entry:
  %checker = alloca ptr, align 8, !dbg !68
  store ptr %0, ptr %checker, align 8, !dbg !68
  %checker1 = load ptr, ptr %checker, align 8, !dbg !68
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !68
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !68
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !68
  %context = load i64, ptr %field, align 8, !dbg !68
  %match.res = alloca i64, align 8, !dbg !68
  store i64 0, ptr %match.res, align 8, !dbg !68
  %tag = and i64 %context, 255, !dbg !68
  %match.cmp = icmp eq i64 %tag, 1, !dbg !68
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !68

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !71
  %r.i1 = trunc i64 %match.val to i1, !dbg !71
  ret i1 %r.i1, !dbg !71

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !72

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 2, !dbg !72
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !72

match.arm2:                                       ; preds = %match.next
  ret i1 true, !dbg !73

match.next4:                                      ; preds = %match.next
  br label %match.arm5, !dbg !73

match.arm5:                                       ; preds = %match.next4
  ret i1 false, !dbg !71
}

define i1 @checker_is_in_taskgroup(ptr %0) !dbg !74 {
entry:
  %checker = alloca ptr, align 8, !dbg !71
  store ptr %0, ptr %checker, align 8, !dbg !71
  %checker1 = load ptr, ptr %checker, align 8, !dbg !75
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !75
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !75
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !75
  %taskgroup_depth = load i64, ptr %field, align 8, !dbg !75
  %gt = icmp sgt i64 %taskgroup_depth, 0, !dbg !75
  %gt.i64 = zext i1 %gt to i64, !dbg !75
  %r.i1 = trunc i64 %gt.i64 to i1, !dbg !75
  ret i1 %r.i1, !dbg !75
}

define ptr @check_await_valid(ptr %0, i64 %1, i64 %2) !dbg !76 {
entry:
  %checker = alloca ptr, align 8, !dbg !75
  store ptr %0, ptr %checker, align 8, !dbg !75
  %line = alloca i64, align 8, !dbg !75
  store i64 %1, ptr %line, align 8, !dbg !75
  %col = alloca i64, align 8, !dbg !75
  store i64 %2, ptr %col, align 8, !dbg !75
  %checker1 = load ptr, ptr %checker, align 8, !dbg !75
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !75
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !75
  %call = call i1 @checker_is_in_async(ptr %a.ptr), !dbg !75
  %p.i64 = zext i1 %call to i64, !dbg !75
  %cond = trunc i64 %p.i64 to i1, !dbg !75
  br i1 %cond, label %then, label %else, !dbg !75

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !77
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !77
  store i64 1, ptr %field, align 8, !dbg !77
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !77
  store i64 0, ptr %field2, align 8, !dbg !77
  %line3 = load i64, ptr %line, align 8, !dbg !77
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !77
  store i64 %line3, ptr %field4, align 8, !dbg !77
  %col5 = load i64, ptr %col, align 8, !dbg !77
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !77
  store i64 %col5, ptr %field6, align 8, !dbg !77
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !77
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %field7, align 8, !dbg !77
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !77
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !77
  ret ptr %ret.ptr, !dbg !77

else:                                             ; preds = %entry
  br label %merge, !dbg !77

merge:                                            ; preds = %else
  %struct8 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !78
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 0, !dbg !78
  store i64 0, ptr %field9, align 8, !dbg !78
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 1, !dbg !78
  store i64 0, ptr %field10, align 8, !dbg !78
  %line11 = load i64, ptr %line, align 8, !dbg !78
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 2, !dbg !78
  store i64 %line11, ptr %field12, align 8, !dbg !78
  %col13 = load i64, ptr %col, align 8, !dbg !78
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 3, !dbg !78
  store i64 %col13, ptr %field14, align 8, !dbg !78
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 4, !dbg !78
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), ptr %field15, align 8, !dbg !78
  %struct.i6416 = ptrtoint ptr %struct8 to i64, !dbg !78
  %ret.ptr17 = inttoptr i64 %struct.i6416 to ptr, !dbg !78
  ret ptr %ret.ptr17, !dbg !78
}

define ptr @check_async_call(ptr %0, ptr %1, i64 %2, i64 %3) !dbg !79 {
entry:
  %checker = alloca ptr, align 8, !dbg !78
  store ptr %0, ptr %checker, align 8, !dbg !78
  %callee_effects = alloca ptr, align 8, !dbg !78
  store ptr %1, ptr %callee_effects, align 8, !dbg !78
  %line = alloca i64, align 8, !dbg !78
  store i64 %2, ptr %line, align 8, !dbg !78
  %col = alloca i64, align 8, !dbg !78
  store i64 %3, ptr %col, align 8, !dbg !78
  %callee_effects1 = load ptr, ptr %callee_effects, align 8, !dbg !78
  %v.i64 = ptrtoint ptr %callee_effects1 to i64, !dbg !78
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !78
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !78
  %has_blocking = load i64, ptr %field, align 8, !dbg !78
  %cond = trunc i64 %has_blocking to i1, !dbg !78
  br i1 %cond, label %then, label %else, !dbg !78

then:                                             ; preds = %entry
  %checker2 = load ptr, ptr %checker, align 8, !dbg !78
  %v.i643 = ptrtoint ptr %checker2 to i64, !dbg !78
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !78
  %call = call i1 @checker_is_in_async(ptr %a.ptr), !dbg !78
  %p.i64 = zext i1 %call to i64, !dbg !78
  %cond4 = trunc i64 %p.i64 to i1, !dbg !78
  br i1 %cond4, label %then5, label %else6, !dbg !78

else:                                             ; preds = %entry
  br label %merge, !dbg !80

merge:                                            ; preds = %else, %merge7
  %ifval = phi i64 [ 0, %merge7 ], [ 0, %else ], !dbg !80
  %callee_effects15 = load ptr, ptr %callee_effects, align 8, !dbg !80
  %v.i6416 = ptrtoint ptr %callee_effects15 to i64, !dbg !80
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !80
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 0, !dbg !80
  %has_io = load i64, ptr %field18, align 8, !dbg !80
  %cond19 = trunc i64 %has_io to i1, !dbg !80
  br i1 %cond19, label %then20, label %else21, !dbg !80

then5:                                            ; preds = %then
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !80
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !80
  store i64 0, ptr %field8, align 8, !dbg !80
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !80
  store i64 2, ptr %field9, align 8, !dbg !80
  %line10 = load i64, ptr %line, align 8, !dbg !80
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !80
  store i64 %line10, ptr %field11, align 8, !dbg !80
  %col12 = load i64, ptr %col, align 8, !dbg !80
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !80
  store i64 %col12, ptr %field13, align 8, !dbg !80
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !80
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), ptr %field14, align 8, !dbg !80
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !80
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !80
  ret ptr %ret.ptr, !dbg !80

else6:                                            ; preds = %then
  br label %merge7, !dbg !80

merge7:                                           ; preds = %else6
  br label %merge, !dbg !80

then20:                                           ; preds = %merge
  %checker23 = load ptr, ptr %checker, align 8, !dbg !80
  %v.i6424 = ptrtoint ptr %checker23 to i64, !dbg !80
  %s.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !80
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 1, !dbg !80
  %current_effects = load i64, ptr %field26, align 8, !dbg !80
  %s.ptr27 = inttoptr i64 %current_effects to ptr, !dbg !80
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 0, !dbg !80
  %has_io29 = load i64, ptr %field28, align 8, !dbg !80
  %not.cmp = icmp eq i64 %has_io29, 0, !dbg !80
  %not = zext i1 %not.cmp to i64, !dbg !80
  %cond30 = trunc i64 %not to i1, !dbg !80
  br i1 %cond30, label %then31, label %else32, !dbg !80

else21:                                           ; preds = %merge
  br label %merge22, !dbg !81

merge22:                                          ; preds = %else21, %merge33
  %ifval44 = phi i64 [ 0, %merge33 ], [ 0, %else21 ], !dbg !81
  %struct45 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !82
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct45, i32 0, i32 0, !dbg !82
  store i64 1, ptr %field46, align 8, !dbg !82
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct45, i32 0, i32 1, !dbg !82
  store i64 0, ptr %field47, align 8, !dbg !82
  %line48 = load i64, ptr %line, align 8, !dbg !82
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct45, i32 0, i32 2, !dbg !82
  store i64 %line48, ptr %field49, align 8, !dbg !82
  %col50 = load i64, ptr %col, align 8, !dbg !82
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct45, i32 0, i32 3, !dbg !82
  store i64 %col50, ptr %field51, align 8, !dbg !82
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct45, i32 0, i32 4, !dbg !82
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %field52, align 8, !dbg !82
  %struct.i6453 = ptrtoint ptr %struct45 to i64, !dbg !82
  %ret.ptr54 = inttoptr i64 %struct.i6453 to ptr, !dbg !82
  ret ptr %ret.ptr54, !dbg !82

then31:                                           ; preds = %then20
  %struct34 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !81
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct34, i32 0, i32 0, !dbg !81
  store i64 0, ptr %field35, align 8, !dbg !81
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct34, i32 0, i32 1, !dbg !81
  store i64 3, ptr %field36, align 8, !dbg !81
  %line37 = load i64, ptr %line, align 8, !dbg !81
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct34, i32 0, i32 2, !dbg !81
  store i64 %line37, ptr %field38, align 8, !dbg !81
  %col39 = load i64, ptr %col, align 8, !dbg !81
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct34, i32 0, i32 3, !dbg !81
  store i64 %col39, ptr %field40, align 8, !dbg !81
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct34, i32 0, i32 4, !dbg !81
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), ptr %field41, align 8, !dbg !81
  %struct.i6442 = ptrtoint ptr %struct34 to i64, !dbg !81
  %ret.ptr43 = inttoptr i64 %struct.i6442 to ptr, !dbg !81
  ret ptr %ret.ptr43, !dbg !81

else32:                                           ; preds = %then20
  br label %merge33, !dbg !81

merge33:                                          ; preds = %else32
  br label %merge22, !dbg !81
}

define ptr @check_spawn_valid(ptr %0, i64 %1, i64 %2) !dbg !83 {
entry:
  %checker = alloca ptr, align 8, !dbg !82
  store ptr %0, ptr %checker, align 8, !dbg !82
  %line = alloca i64, align 8, !dbg !82
  store i64 %1, ptr %line, align 8, !dbg !82
  %col = alloca i64, align 8, !dbg !82
  store i64 %2, ptr %col, align 8, !dbg !82
  %checker1 = load ptr, ptr %checker, align 8, !dbg !82
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !82
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !82
  %call = call i1 @checker_is_in_taskgroup(ptr %a.ptr), !dbg !82
  %p.i64 = zext i1 %call to i64, !dbg !82
  %cond = trunc i64 %p.i64 to i1, !dbg !82
  br i1 %cond, label %then, label %else, !dbg !82

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !84
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !84
  store i64 1, ptr %field, align 8, !dbg !84
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !84
  store i64 4, ptr %field2, align 8, !dbg !84
  %line3 = load i64, ptr %line, align 8, !dbg !84
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !84
  store i64 %line3, ptr %field4, align 8, !dbg !84
  %col5 = load i64, ptr %col, align 8, !dbg !84
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !84
  store i64 %col5, ptr %field6, align 8, !dbg !84
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !84
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), ptr %field7, align 8, !dbg !84
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !84
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !84
  ret ptr %ret.ptr, !dbg !84

else:                                             ; preds = %entry
  br label %merge, !dbg !84

merge:                                            ; preds = %else
  %struct8 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !85
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 0, !dbg !85
  store i64 0, ptr %field9, align 8, !dbg !85
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 1, !dbg !85
  store i64 4, ptr %field10, align 8, !dbg !85
  %line11 = load i64, ptr %line, align 8, !dbg !85
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 2, !dbg !85
  store i64 %line11, ptr %field12, align 8, !dbg !85
  %col13 = load i64, ptr %col, align 8, !dbg !85
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 3, !dbg !85
  store i64 %col13, ptr %field14, align 8, !dbg !85
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 4, !dbg !85
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), ptr %field15, align 8, !dbg !85
  %struct.i6416 = ptrtoint ptr %struct8 to i64, !dbg !85
  %ret.ptr17 = inttoptr i64 %struct.i6416 to ptr, !dbg !85
  ret ptr %ret.ptr17, !dbg !85
}

define ptr @check_effect_propagation(ptr %0, ptr %1, i1 %2) !dbg !86 {
entry:
  %caller_effects = alloca ptr, align 8, !dbg !85
  store ptr %0, ptr %caller_effects, align 8, !dbg !85
  %callee_effects = alloca ptr, align 8, !dbg !85
  store ptr %1, ptr %callee_effects, align 8, !dbg !85
  %is_awaited = alloca i64, align 8, !dbg !85
  %p.i64 = zext i1 %2 to i64, !dbg !85
  store i64 %p.i64, ptr %is_awaited, align 8, !dbg !85
  %callee_effects1 = load ptr, ptr %callee_effects, align 8, !dbg !85
  %v.i64 = ptrtoint ptr %callee_effects1 to i64, !dbg !85
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !85
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !85
  %has_io = load i64, ptr %field, align 8, !dbg !85
  %cond = trunc i64 %has_io to i1, !dbg !85
  br i1 %cond, label %then, label %else, !dbg !85

then:                                             ; preds = %entry
  %caller_effects2 = load ptr, ptr %caller_effects, align 8, !dbg !85
  %v.i643 = ptrtoint ptr %caller_effects2 to i64, !dbg !85
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !85
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !85
  %has_io6 = load i64, ptr %field5, align 8, !dbg !85
  %not.cmp = icmp eq i64 %has_io6, 0, !dbg !85
  %not = zext i1 %not.cmp to i64, !dbg !85
  %cond7 = trunc i64 %not to i1, !dbg !85
  br i1 %cond7, label %then8, label %else9, !dbg !85

else:                                             ; preds = %entry
  br label %merge, !dbg !87

merge:                                            ; preds = %else, %merge10
  %ifval = phi i64 [ 0, %merge10 ], [ 0, %else ], !dbg !87
  %callee_effects16 = load ptr, ptr %callee_effects, align 8, !dbg !87
  %v.i6417 = ptrtoint ptr %callee_effects16 to i64, !dbg !87
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !87
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 1, !dbg !87
  %has_async = load i64, ptr %field19, align 8, !dbg !87
  %cond20 = trunc i64 %has_async to i1, !dbg !87
  br i1 %cond20, label %then21, label %else22, !dbg !87

then8:                                            ; preds = %then
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !87
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !87
  store i64 0, ptr %field11, align 8, !dbg !87
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !87
  store i64 5, ptr %field12, align 8, !dbg !87
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !87
  store i64 0, ptr %field13, align 8, !dbg !87
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !87
  store i64 0, ptr %field14, align 8, !dbg !87
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !87
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), ptr %field15, align 8, !dbg !87
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !87
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !87
  ret ptr %ret.ptr, !dbg !87

else9:                                            ; preds = %then
  br label %merge10, !dbg !87

merge10:                                          ; preds = %else9
  br label %merge, !dbg !87

then21:                                           ; preds = %merge
  %is_awaited24 = load i64, ptr %is_awaited, align 8, !dbg !87
  %cond25 = trunc i64 %is_awaited24 to i1, !dbg !87
  br i1 %cond25, label %then26, label %else27, !dbg !87

else22:                                           ; preds = %merge
  br label %merge23, !dbg !88

merge23:                                          ; preds = %else22, %merge28
  %ifval49 = phi i64 [ %ifval48, %merge28 ], [ 0, %else22 ], !dbg !88
  %callee_effects50 = load ptr, ptr %callee_effects, align 8, !dbg !88
  %v.i6451 = ptrtoint ptr %callee_effects50 to i64, !dbg !88
  %s.ptr52 = inttoptr i64 %v.i6451 to ptr, !dbg !88
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 2, !dbg !88
  %has_blocking = load i64, ptr %field53, align 8, !dbg !88
  %cond54 = trunc i64 %has_blocking to i1, !dbg !88
  br i1 %cond54, label %then55, label %else56, !dbg !88

then26:                                           ; preds = %then21
  %caller_effects29 = load ptr, ptr %caller_effects, align 8, !dbg !87
  %v.i6430 = ptrtoint ptr %caller_effects29 to i64, !dbg !87
  %s.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !87
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 1, !dbg !87
  %has_async33 = load i64, ptr %field32, align 8, !dbg !87
  %not.cmp34 = icmp eq i64 %has_async33, 0, !dbg !87
  %not35 = zext i1 %not.cmp34 to i64, !dbg !87
  %cond36 = trunc i64 %not35 to i1, !dbg !87
  br i1 %cond36, label %then37, label %else38, !dbg !87

else27:                                           ; preds = %then21
  br label %merge28, !dbg !88

merge28:                                          ; preds = %else27, %merge39
  %ifval48 = phi i64 [ 0, %merge39 ], [ 0, %else27 ], !dbg !88
  br label %merge23, !dbg !88

then37:                                           ; preds = %then26
  %struct40 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !88
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct40, i32 0, i32 0, !dbg !88
  store i64 0, ptr %field41, align 8, !dbg !88
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct40, i32 0, i32 1, !dbg !88
  store i64 5, ptr %field42, align 8, !dbg !88
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct40, i32 0, i32 2, !dbg !88
  store i64 0, ptr %field43, align 8, !dbg !88
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct40, i32 0, i32 3, !dbg !88
  store i64 0, ptr %field44, align 8, !dbg !88
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct40, i32 0, i32 4, !dbg !88
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [53 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), ptr %field45, align 8, !dbg !88
  %struct.i6446 = ptrtoint ptr %struct40 to i64, !dbg !88
  %ret.ptr47 = inttoptr i64 %struct.i6446 to ptr, !dbg !88
  ret ptr %ret.ptr47, !dbg !88

else38:                                           ; preds = %then26
  br label %merge39, !dbg !88

merge39:                                          ; preds = %else38
  br label %merge28, !dbg !88

then55:                                           ; preds = %merge23
  %caller_effects58 = load ptr, ptr %caller_effects, align 8, !dbg !88
  %v.i6459 = ptrtoint ptr %caller_effects58 to i64, !dbg !88
  %s.ptr60 = inttoptr i64 %v.i6459 to ptr, !dbg !88
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 2, !dbg !88
  %has_blocking62 = load i64, ptr %field61, align 8, !dbg !88
  %not.cmp63 = icmp eq i64 %has_blocking62, 0, !dbg !88
  %not64 = zext i1 %not.cmp63 to i64, !dbg !88
  %cond65 = trunc i64 %not64 to i1, !dbg !88
  br i1 %cond65, label %then66, label %else67, !dbg !88

else56:                                           ; preds = %merge23
  br label %merge57, !dbg !89

merge57:                                          ; preds = %else56, %merge68
  %ifval77 = phi i64 [ 0, %merge68 ], [ 0, %else56 ], !dbg !89
  %callee_effects78 = load ptr, ptr %callee_effects, align 8, !dbg !89
  %v.i6479 = ptrtoint ptr %callee_effects78 to i64, !dbg !89
  %s.ptr80 = inttoptr i64 %v.i6479 to ptr, !dbg !89
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr80, i32 0, i32 4, !dbg !89
  %has_alloc = load i64, ptr %field81, align 8, !dbg !89
  %cond82 = trunc i64 %has_alloc to i1, !dbg !89
  br i1 %cond82, label %then83, label %else84, !dbg !89

then66:                                           ; preds = %then55
  %struct69 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !89
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct69, i32 0, i32 0, !dbg !89
  store i64 0, ptr %field70, align 8, !dbg !89
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct69, i32 0, i32 1, !dbg !89
  store i64 5, ptr %field71, align 8, !dbg !89
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct69, i32 0, i32 2, !dbg !89
  store i64 0, ptr %field72, align 8, !dbg !89
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct69, i32 0, i32 3, !dbg !89
  store i64 0, ptr %field73, align 8, !dbg !89
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct69, i32 0, i32 4, !dbg !89
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [55 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), ptr %field74, align 8, !dbg !89
  %struct.i6475 = ptrtoint ptr %struct69 to i64, !dbg !89
  %ret.ptr76 = inttoptr i64 %struct.i6475 to ptr, !dbg !89
  ret ptr %ret.ptr76, !dbg !89

else67:                                           ; preds = %then55
  br label %merge68, !dbg !89

merge68:                                          ; preds = %else67
  br label %merge57, !dbg !89

then83:                                           ; preds = %merge57
  %caller_effects86 = load ptr, ptr %caller_effects, align 8, !dbg !89
  %v.i6487 = ptrtoint ptr %caller_effects86 to i64, !dbg !89
  %s.ptr88 = inttoptr i64 %v.i6487 to ptr, !dbg !89
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr88, i32 0, i32 4, !dbg !89
  %has_alloc90 = load i64, ptr %field89, align 8, !dbg !89
  %not.cmp91 = icmp eq i64 %has_alloc90, 0, !dbg !89
  %not92 = zext i1 %not.cmp91 to i64, !dbg !89
  %cond93 = trunc i64 %not92 to i1, !dbg !89
  br i1 %cond93, label %then94, label %else95, !dbg !89

else84:                                           ; preds = %merge57
  br label %merge85, !dbg !90

merge85:                                          ; preds = %else84, %merge96
  %ifval105 = phi i64 [ 0, %merge96 ], [ 0, %else84 ], !dbg !90
  %caller_effects106 = load ptr, ptr %caller_effects, align 8, !dbg !90
  %v.i64107 = ptrtoint ptr %caller_effects106 to i64, !dbg !90
  %s.ptr108 = inttoptr i64 %v.i64107 to ptr, !dbg !90
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr108, i32 0, i32 3, !dbg !90
  %has_no_panic = load i64, ptr %field109, align 8, !dbg !90
  %cond110 = trunc i64 %has_no_panic to i1, !dbg !90
  br i1 %cond110, label %then111, label %else112, !dbg !90

then94:                                           ; preds = %then83
  %struct97 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !90
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct97, i32 0, i32 0, !dbg !90
  store i64 0, ptr %field98, align 8, !dbg !90
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct97, i32 0, i32 1, !dbg !90
  store i64 5, ptr %field99, align 8, !dbg !90
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct97, i32 0, i32 2, !dbg !90
  store i64 0, ptr %field100, align 8, !dbg !90
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct97, i32 0, i32 3, !dbg !90
  store i64 0, ptr %field101, align 8, !dbg !90
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct97, i32 0, i32 4, !dbg !90
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [52 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), ptr %field102, align 8, !dbg !90
  %struct.i64103 = ptrtoint ptr %struct97 to i64, !dbg !90
  %ret.ptr104 = inttoptr i64 %struct.i64103 to ptr, !dbg !90
  ret ptr %ret.ptr104, !dbg !90

else95:                                           ; preds = %then83
  br label %merge96, !dbg !90

merge96:                                          ; preds = %else95
  br label %merge85, !dbg !90

then111:                                          ; preds = %merge85
  %callee_effects114 = load ptr, ptr %callee_effects, align 8, !dbg !90
  %v.i64115 = ptrtoint ptr %callee_effects114 to i64, !dbg !90
  %s.ptr116 = inttoptr i64 %v.i64115 to ptr, !dbg !90
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr116, i32 0, i32 3, !dbg !90
  %has_no_panic118 = load i64, ptr %field117, align 8, !dbg !90
  %not.cmp119 = icmp eq i64 %has_no_panic118, 0, !dbg !90
  %not120 = zext i1 %not.cmp119 to i64, !dbg !90
  %cond121 = trunc i64 %not120 to i1, !dbg !90
  br i1 %cond121, label %then122, label %else123, !dbg !90

else112:                                          ; preds = %merge85
  br label %merge113, !dbg !91

merge113:                                         ; preds = %else112, %merge124
  %ifval133 = phi i64 [ 0, %merge124 ], [ 0, %else112 ], !dbg !91
  %struct134 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !92
  %field135 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct134, i32 0, i32 0, !dbg !92
  store i64 1, ptr %field135, align 8, !dbg !92
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct134, i32 0, i32 1, !dbg !92
  store i64 0, ptr %field136, align 8, !dbg !92
  %field137 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct134, i32 0, i32 2, !dbg !92
  store i64 0, ptr %field137, align 8, !dbg !92
  %field138 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct134, i32 0, i32 3, !dbg !92
  store i64 0, ptr %field138, align 8, !dbg !92
  %field139 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct134, i32 0, i32 4, !dbg !92
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), ptr %field139, align 8, !dbg !92
  %struct.i64140 = ptrtoint ptr %struct134 to i64, !dbg !92
  %ret.ptr141 = inttoptr i64 %struct.i64140 to ptr, !dbg !92
  ret ptr %ret.ptr141, !dbg !92

then122:                                          ; preds = %then111
  %struct125 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !91
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct125, i32 0, i32 0, !dbg !91
  store i64 0, ptr %field126, align 8, !dbg !91
  %field127 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct125, i32 0, i32 1, !dbg !91
  store i64 5, ptr %field127, align 8, !dbg !91
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct125, i32 0, i32 2, !dbg !91
  store i64 0, ptr %field128, align 8, !dbg !91
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct125, i32 0, i32 3, !dbg !91
  store i64 0, ptr %field129, align 8, !dbg !91
  %field130 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct125, i32 0, i32 4, !dbg !91
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), ptr %field130, align 8, !dbg !91
  %struct.i64131 = ptrtoint ptr %struct125 to i64, !dbg !91
  %ret.ptr132 = inttoptr i64 %struct.i64131 to ptr, !dbg !91
  ret ptr %ret.ptr132, !dbg !91

else123:                                          ; preds = %then111
  br label %merge124, !dbg !91

merge124:                                         ; preds = %else123
  br label %merge113, !dbg !91
}

define void @checker_add_error(ptr %0, ptr %1) !dbg !93 {
entry:
  %checker = alloca ptr, align 8, !dbg !92
  store ptr %0, ptr %checker, align 8, !dbg !92
  %result = alloca ptr, align 8, !dbg !92
  store ptr %1, ptr %result, align 8, !dbg !92
  %checker1 = load ptr, ptr %checker, align 8, !dbg !92
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !92
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !92
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !92
  %errors = load i64, ptr %field, align 8, !dbg !92
  %result2 = load ptr, ptr %result, align 8, !dbg !92
  %v.i643 = ptrtoint ptr %result2 to i64, !dbg !92
  %call = call i64 @List.push(i64 %errors, i64 %v.i643), !dbg !92
  ret void, !dbg !92
}

declare i64 @List.push(i64, i64)

define void @checker_add_warning(ptr %0, ptr %1) !dbg !94 {
entry:
  %checker = alloca ptr, align 8, !dbg !92
  store ptr %0, ptr %checker, align 8, !dbg !92
  %result = alloca ptr, align 8, !dbg !92
  store ptr %1, ptr %result, align 8, !dbg !92
  %checker1 = load ptr, ptr %checker, align 8, !dbg !92
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !92
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !92
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !92
  %warnings = load i64, ptr %field, align 8, !dbg !92
  %result2 = load ptr, ptr %result, align 8, !dbg !92
  %v.i643 = ptrtoint ptr %result2 to i64, !dbg !92
  %call = call i64 @List.push(i64 %warnings, i64 %v.i643), !dbg !92
  ret void, !dbg !92
}

define i64 @checker_error_count(ptr %0) !dbg !95 {
entry:
  %checker = alloca ptr, align 8, !dbg !92
  store ptr %0, ptr %checker, align 8, !dbg !92
  %checker1 = load ptr, ptr %checker, align 8, !dbg !99
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !99
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !99
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !99
  %errors = load i64, ptr %field, align 8, !dbg !99
  %call = call i64 @List.len(i64 %errors), !dbg !99
  %len = alloca i64, align 8, !dbg !99
  store i64 %call, ptr %len, align 8, !dbg !99
    #dbg_declare(ptr %len, !97, !DIExpression(), !100)
  %count = alloca i64, align 8, !dbg !101
  store i64 %call, ptr %count, align 8, !dbg !101
    #dbg_declare(ptr %count, !98, !DIExpression(), !102)
  ret i64 %call, !dbg !103
}

declare i64 @List.len(i64)

define i64 @checker_warning_count(ptr %0) !dbg !104 {
entry:
  %checker = alloca ptr, align 8, !dbg !103
  store ptr %0, ptr %checker, align 8, !dbg !103
  %checker1 = load ptr, ptr %checker, align 8, !dbg !108
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !108
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !108
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !108
  %warnings = load i64, ptr %field, align 8, !dbg !108
  %call = call i64 @List.len(i64 %warnings), !dbg !108
  %len = alloca i64, align 8, !dbg !108
  store i64 %call, ptr %len, align 8, !dbg !108
    #dbg_declare(ptr %len, !106, !DIExpression(), !109)
  %count = alloca i64, align 8, !dbg !110
  store i64 %call, ptr %count, align 8, !dbg !110
    #dbg_declare(ptr %count, !107, !DIExpression(), !111)
  ret i64 %call, !dbg !112
}

define ptr @checker_summary(ptr %0) !dbg !113 {
entry:
  %checker = alloca ptr, align 8, !dbg !112
  store ptr %0, ptr %checker, align 8, !dbg !112
  %checker1 = load ptr, ptr %checker, align 8, !dbg !119
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !119
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !119
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !119
  %context = load i64, ptr %field, align 8, !dbg !119
  %a.ptr = inttoptr i64 %context to ptr, !dbg !119
  %call = call ptr @async_context_name(ptr %a.ptr), !dbg !119
  %r.i64 = ptrtoint ptr %call to i64, !dbg !119
  %ctx = alloca i64, align 8, !dbg !119
  store i64 %r.i64, ptr %ctx, align 8, !dbg !119
    #dbg_declare(ptr %ctx, !115, !DIExpression(), !120)
  %checker2 = load ptr, ptr %checker, align 8, !dbg !121
  %v.i643 = ptrtoint ptr %checker2 to i64, !dbg !121
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !121
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !121
  %current_effects = load i64, ptr %field5, align 8, !dbg !121
  %a.ptr6 = inttoptr i64 %current_effects to ptr, !dbg !121
  %call7 = call ptr @effect_set_summary(ptr %a.ptr6), !dbg !121
  %r.i648 = ptrtoint ptr %call7 to i64, !dbg !121
  %effs = alloca i64, align 8, !dbg !121
  store i64 %r.i648, ptr %effs, align 8, !dbg !121
    #dbg_declare(ptr %effs, !116, !DIExpression(), !122)
  %checker9 = load ptr, ptr %checker, align 8, !dbg !123
  %v.i6410 = ptrtoint ptr %checker9 to i64, !dbg !123
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !123
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !123
  %errors = load i64, ptr %field12, align 8, !dbg !123
  %call13 = call i64 @List.len(i64 %errors), !dbg !123
  %err_count = alloca i64, align 8, !dbg !123
  store i64 %call13, ptr %err_count, align 8, !dbg !123
    #dbg_declare(ptr %err_count, !117, !DIExpression(), !124)
  %checker14 = load ptr, ptr %checker, align 8, !dbg !125
  %v.i6415 = ptrtoint ptr %checker14 to i64, !dbg !125
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !125
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 3, !dbg !125
  %warnings = load i64, ptr %field17, align 8, !dbg !125
  %call18 = call i64 @List.len(i64 %warnings), !dbg !125
  %warn_count = alloca i64, align 8, !dbg !125
  store i64 %call18, ptr %warn_count, align 8, !dbg !125
    #dbg_declare(ptr %warn_count, !118, !DIExpression(), !126)
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), i64 %r.i64), !dbg !127
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !127
  %concat19 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !127
  %concat.i6420 = ptrtoint ptr %concat19 to i64, !dbg !127
  %concat21 = call ptr @__vela_string_concat(i64 %concat.i6420, i64 %r.i648), !dbg !127
  %concat.i6422 = ptrtoint ptr %concat21 to i64, !dbg !127
  %concat23 = call ptr @__vela_string_concat(i64 %concat.i6422, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !127
  %concat.i6424 = ptrtoint ptr %concat23 to i64, !dbg !127
  %istr = call ptr @__vela_i64_to_string(i64 %call13), !dbg !127
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !127
  %concat25 = call ptr @__vela_string_concat(i64 %concat.i6424, i64 %istr.i64), !dbg !127
  %concat.i6426 = ptrtoint ptr %concat25 to i64, !dbg !127
  %concat27 = call ptr @__vela_string_concat(i64 %concat.i6426, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !127
  %concat.i6428 = ptrtoint ptr %concat27 to i64, !dbg !127
  %istr29 = call ptr @__vela_i64_to_string(i64 %call18), !dbg !127
  %istr.i6430 = ptrtoint ptr %istr29 to i64, !dbg !127
  %concat31 = call ptr @__vela_string_concat(i64 %concat.i6428, i64 %istr.i6430), !dbg !127
  %concat.i6432 = ptrtoint ptr %concat31 to i64, !dbg !127
  %concat33 = call ptr @__vela_string_concat(i64 %concat.i6432, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !127
  %concat.i6434 = ptrtoint ptr %concat33 to i64, !dbg !127
  %checker35 = load ptr, ptr %checker, align 8, !dbg !127
  %field36 = call i64 @AsyncChecker.__field_get_async_depth(ptr %checker35), !dbg !127
  %istr37 = call ptr @__vela_i64_to_string(i64 %field36), !dbg !127
  %istr.i6438 = ptrtoint ptr %istr37 to i64, !dbg !127
  %concat39 = call ptr @__vela_string_concat(i64 %concat.i6434, i64 %istr.i6438), !dbg !127
  %concat.i6440 = ptrtoint ptr %concat39 to i64, !dbg !127
  %concat41 = call ptr @__vela_string_concat(i64 %concat.i6440, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !127
  %concat.i6442 = ptrtoint ptr %concat41 to i64, !dbg !127
  %ret.ptr = inttoptr i64 %concat.i6442 to ptr, !dbg !127
  ret ptr %ret.ptr, !dbg !127
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/async_check.vl", directory: ".")
!2 = distinct !DISubprogram(name: "effect_kind_name", linkageName: "effect_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 122, column: 31, scope: !2)
!6 = !DILocation(line: 117, column: 30, scope: !2)
!7 = !DILocation(line: 118, column: 28, scope: !2)
!8 = !DILocation(line: 119, column: 31, scope: !2)
!9 = !DILocation(line: 120, column: 34, scope: !2)
!10 = !DILocation(line: 121, column: 33, scope: !2)
!11 = distinct !DISubprogram(name: "async_context_name", linkageName: "async_context_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!12 = !DILocation(line: 132, column: 36, scope: !11)
!13 = !DILocation(line: 129, column: 40, scope: !11)
!14 = !DILocation(line: 130, column: 41, scope: !11)
!15 = !DILocation(line: 131, column: 41, scope: !11)
!16 = distinct !DISubprogram(name: "async_check_error_name", linkageName: "async_check_error_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 145, column: 45, scope: !16)
!18 = !DILocation(line: 140, column: 48, scope: !16)
!19 = !DILocation(line: 141, column: 52, scope: !16)
!20 = !DILocation(line: 142, column: 46, scope: !16)
!21 = !DILocation(line: 143, column: 50, scope: !16)
!22 = !DILocation(line: 144, column: 52, scope: !16)
!23 = distinct !DISubprogram(name: "new_effect_set", linkageName: "new_effect_set", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!24 = !DILocation(line: 155, column: 5, scope: !23)
!25 = distinct !DISubprogram(name: "effect_set_is_pure", linkageName: "effect_set_is_pure", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 166, column: 21, scope: !25)
!27 = !DILocation(line: 167, column: 24, scope: !25)
!28 = !DILocation(line: 168, column: 27, scope: !25)
!29 = !DILocation(line: 169, column: 27, scope: !25)
!30 = !DILocation(line: 170, column: 24, scope: !25)
!31 = !DILocation(line: 171, column: 5, scope: !25)
!32 = distinct !DISubprogram(name: "effect_set_has_effect", linkageName: "effect_set_has_effect", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = !DILocation(line: 183, column: 31, scope: !32)
!34 = !DILocation(line: 178, column: 30, scope: !32)
!35 = !DILocation(line: 179, column: 28, scope: !32)
!36 = !DILocation(line: 180, column: 31, scope: !32)
!37 = !DILocation(line: 181, column: 34, scope: !32)
!38 = !DILocation(line: 182, column: 33, scope: !32)
!39 = distinct !DISubprogram(name: "effect_set_add", linkageName: "effect_set_add", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !40)
!40 = !{!41}
!41 = !DILocalVariable(name: "result", scope: !39, file: !1, line: 190, type: !42)
!42 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!43 = !DILocation(line: 190, column: 5, scope: !39)
!44 = !DILocation(line: 190, scope: !39)
!45 = !DILocation(line: 203, column: 48, scope: !39)
!46 = !DILocation(line: 205, column: 5, scope: !39)
!47 = !DILocation(line: 199, column: 42, scope: !39)
!48 = !DILocation(line: 200, column: 48, scope: !39)
!49 = !DILocation(line: 201, column: 54, scope: !39)
!50 = !DILocation(line: 202, column: 53, scope: !39)
!51 = distinct !DISubprogram(name: "effect_set_summary", linkageName: "effect_set_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!52 = !DILocation(line: 211, column: 9, scope: !51)
!53 = !DILocation(line: 213, column: 5, scope: !51)
!54 = distinct !DISubprogram(name: "new_async_checker", linkageName: "new_async_checker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!55 = !DILocation(line: 223, column: 5, scope: !54)
!56 = distinct !DISubprogram(name: "checker_enter_async", linkageName: "checker_enter_async", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!57 = !DILocation(line: 236, column: 21, scope: !56)
!58 = !DILocation(line: 237, column: 25, scope: !56)
!59 = distinct !DISubprogram(name: "checker_exit_async", linkageName: "checker_exit_async", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!60 = !DILocation(line: 245, column: 29, scope: !59)
!61 = !DILocation(line: 248, column: 25, scope: !59)
!62 = distinct !DISubprogram(name: "checker_enter_taskgroup", linkageName: "checker_enter_taskgroup", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!63 = !DILocation(line: 255, column: 21, scope: !62)
!64 = !DILocation(line: 256, column: 29, scope: !62)
!65 = distinct !DISubprogram(name: "checker_exit_taskgroup", linkageName: "checker_exit_taskgroup", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!66 = !DILocation(line: 264, column: 33, scope: !65)
!67 = !DILocation(line: 267, column: 25, scope: !65)
!68 = !DILocation(line: 271, column: 25, scope: !65)
!69 = !DILocation(line: 269, column: 25, scope: !65)
!70 = distinct !DISubprogram(name: "checker_is_in_async", linkageName: "checker_is_in_async", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!71 = !DILocation(line: 281, column: 16, scope: !70)
!72 = !DILocation(line: 279, column: 41, scope: !70)
!73 = !DILocation(line: 280, column: 41, scope: !70)
!74 = distinct !DISubprogram(name: "checker_is_in_taskgroup", linkageName: "checker_is_in_taskgroup", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!75 = !DILocation(line: 287, column: 5, scope: !74)
!76 = distinct !DISubprogram(name: "check_await_valid", linkageName: "check_await_valid", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!77 = !DILocation(line: 299, column: 9, scope: !76)
!78 = !DILocation(line: 307, column: 5, scope: !76)
!79 = distinct !DISubprogram(name: "check_async_call", linkageName: "check_async_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!80 = !DILocation(line: 323, column: 13, scope: !79)
!81 = !DILocation(line: 335, column: 13, scope: !79)
!82 = !DILocation(line: 344, column: 5, scope: !79)
!83 = distinct !DISubprogram(name: "check_spawn_valid", linkageName: "check_spawn_valid", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!84 = !DILocation(line: 357, column: 9, scope: !83)
!85 = !DILocation(line: 365, column: 5, scope: !83)
!86 = distinct !DISubprogram(name: "check_effect_propagation", linkageName: "check_effect_propagation", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!87 = !DILocation(line: 386, column: 13, scope: !86)
!88 = !DILocation(line: 398, column: 17, scope: !86)
!89 = !DILocation(line: 410, column: 13, scope: !86)
!90 = !DILocation(line: 421, column: 13, scope: !86)
!91 = !DILocation(line: 432, column: 13, scope: !86)
!92 = !DILocation(line: 441, column: 5, scope: !86)
!93 = distinct !DISubprogram(name: "checker_add_error", linkageName: "checker_add_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!94 = distinct !DISubprogram(name: "checker_add_warning", linkageName: "checker_add_warning", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!95 = distinct !DISubprogram(name: "checker_error_count", linkageName: "checker_error_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !96)
!96 = !{!97, !98}
!97 = !DILocalVariable(name: "len", scope: !95, file: !1, line: 466, type: !42)
!98 = !DILocalVariable(name: "count", scope: !95, file: !1, line: 467, type: !42)
!99 = !DILocation(line: 466, column: 5, scope: !95)
!100 = !DILocation(line: 466, scope: !95)
!101 = !DILocation(line: 467, column: 5, scope: !95)
!102 = !DILocation(line: 467, scope: !95)
!103 = !DILocation(line: 468, column: 5, scope: !95)
!104 = distinct !DISubprogram(name: "checker_warning_count", linkageName: "checker_warning_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !105)
!105 = !{!106, !107}
!106 = !DILocalVariable(name: "len", scope: !104, file: !1, line: 473, type: !42)
!107 = !DILocalVariable(name: "count", scope: !104, file: !1, line: 474, type: !42)
!108 = !DILocation(line: 473, column: 5, scope: !104)
!109 = !DILocation(line: 473, scope: !104)
!110 = !DILocation(line: 474, column: 5, scope: !104)
!111 = !DILocation(line: 474, scope: !104)
!112 = !DILocation(line: 475, column: 5, scope: !104)
!113 = distinct !DISubprogram(name: "checker_summary", linkageName: "checker_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !114)
!114 = !{!115, !116, !117, !118}
!115 = !DILocalVariable(name: "ctx", scope: !113, file: !1, line: 484, type: !42)
!116 = !DILocalVariable(name: "effs", scope: !113, file: !1, line: 485, type: !42)
!117 = !DILocalVariable(name: "err_count", scope: !113, file: !1, line: 486, type: !42)
!118 = !DILocalVariable(name: "warn_count", scope: !113, file: !1, line: 487, type: !42)
!119 = !DILocation(line: 484, column: 5, scope: !113)
!120 = !DILocation(line: 484, scope: !113)
!121 = !DILocation(line: 485, column: 5, scope: !113)
!122 = !DILocation(line: 485, scope: !113)
!123 = !DILocation(line: 486, column: 5, scope: !113)
!124 = !DILocation(line: 486, scope: !113)
!125 = !DILocation(line: 487, column: 5, scope: !113)
!126 = !DILocation(line: 487, scope: !113)
!127 = !DILocation(line: 488, column: 5, scope: !113)
