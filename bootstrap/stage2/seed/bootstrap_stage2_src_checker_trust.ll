; ModuleID = 'bootstrap/stage2/src/checker/trust.vl'
source_filename = "bootstrap/stage2/src/checker/trust.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"safe\00" }>
@.vstr.1 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"internal\00" }>
@.vstr.2 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"syscall\00" }>
@.vstr.3 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ffi\00" }>
@.vstr.4 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"internal\00" }>
@.vstr.5 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"syscall\00" }>
@.vstr.6 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ffi\00" }>
@.vstr.7 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"safe\00" }>
@.vstr.8 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"UnsafeWithoutTrust\00" }>
@.vstr.9 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"TrustLevelExceeded\00" }>
@.vstr.10 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"MissingReason\00" }>
@.vstr.11 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"EmptyReason\00" }>
@.vstr.12 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"CallerTrustInsufficient\00" }>
@.vstr.13 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"FFIEffectNotDeclared\00" }>
@.vstr.14 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"InternalInUserCode\00" }>
@.vstr.15 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"SyscallInUserCode\00" }>
@.vstr.16 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.17 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.20 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"caller at '\00" }>
@.vstr.21 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"' cannot call callee requiring '\00" }>
@.vstr.22 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.23 = internal constant <{ i64, [61 x i8] }> <{ i64 60, [61 x i8] c"unsafe block requires trust tier (internal, syscall, or ffi)\00" }>
@.vstr.24 = internal constant <{ i64, [48 x i8] }> <{ i64 47, [48 x i8] c"unsafe block requires a non-empty reason string\00" }>
@.vstr.25 = internal constant <{ i64, [46 x i8] }> <{ i64 45, [46 x i8] c"FFI call requires trust(ffi) but context is '\00" }>
@.vstr.26 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.27 = internal constant <{ i64, [56 x i8] }> <{ i64 55, [56 x i8] c"syscall requires trust(syscall) or higher, context is '\00" }>
@.vstr.28 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.29 = internal constant <{ i64, [61 x i8] }> <{ i64 60, [61 x i8] c"internal op requires trust(internal) or higher, context is '\00" }>
@.vstr.30 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.31 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"trust(\00" }>
@.vstr.32 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c") at \00" }>
@.vstr.33 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.34 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" -- \00" }>
@.vstr.35 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c" [actual=\00" }>
@.vstr.36 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c", required=\00" }>
@.vstr.37 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>
@.vstr.38 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"TrustChecker(effective=\00" }>
@.vstr.39 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c", violations=\00" }>
@.vstr.40 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c", warnings=\00" }>
@.vstr.41 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>

define i64 @TrustLevel.Safe() {
entry:
  ret i64 0
}

define i64 @TrustLevel.Internal() {
entry:
  ret i64 1
}

define i64 @TrustLevel.Syscall() {
entry:
  ret i64 2
}

define i64 @TrustLevel.FFI() {
entry:
  ret i64 3
}

define i64 @TrustViolationKind.UnsafeWithoutTrust() {
entry:
  ret i64 0
}

define i64 @TrustViolationKind.TrustLevelExceeded() {
entry:
  ret i64 1
}

define i64 @TrustViolationKind.MissingReason() {
entry:
  ret i64 2
}

define i64 @TrustViolationKind.EmptyReason() {
entry:
  ret i64 3
}

define i64 @TrustViolationKind.CallerTrustInsufficient() {
entry:
  ret i64 4
}

define i64 @TrustViolationKind.FFIEffectNotDeclared() {
entry:
  ret i64 5
}

define i64 @TrustViolationKind.InternalInUserCode() {
entry:
  ret i64 6
}

define i64 @TrustViolationKind.SyscallInUserCode() {
entry:
  ret i64 7
}

define i64 @TrustViolation.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @TrustViolation.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustViolation.__field_get_source_line(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %source_line = load i64, ptr %f.ptr, align 8
  ret i64 %source_line
}

define i64 @TrustViolation.__field_set_source_line(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustViolation.__field_get_source_col(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %source_col = load i64, ptr %f.ptr, align 8
  ret i64 %source_col
}

define i64 @TrustViolation.__field_set_source_col(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustViolation.__field_get_message(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %message = load i64, ptr %f.ptr, align 8
  ret i64 %message
}

define i64 @TrustViolation.__field_set_message(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustViolation.__field_get_actual_level(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %actual_level = load i64, ptr %f.ptr, align 8
  ret i64 %actual_level
}

define i64 @TrustViolation.__field_set_actual_level(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustViolation.__field_get_required_level(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %required_level = load i64, ptr %f.ptr, align 8
  ret i64 %required_level
}

define i64 @TrustViolation.__field_set_required_level(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustContext.__field_get_module_level(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %module_level = load i64, ptr %f.ptr, align 8
  ret i64 %module_level
}

define i64 @TrustContext.__field_set_module_level(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustContext.__field_get_module_contained(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %module_contained = load i64, ptr %f.ptr, align 8
  ret i64 %module_contained
}

define i64 @TrustContext.__field_set_module_contained(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustContext.__field_get_function_level(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %function_level = load i64, ptr %f.ptr, align 8
  ret i64 %function_level
}

define i64 @TrustContext.__field_set_function_level(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustContext.__field_get_has_function_trust(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %has_function_trust = load i64, ptr %f.ptr, align 8
  ret i64 %has_function_trust
}

define i64 @TrustContext.__field_set_has_function_trust(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustContext.__field_get_block_level(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %block_level = load i64, ptr %f.ptr, align 8
  ret i64 %block_level
}

define i64 @TrustContext.__field_set_block_level(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustContext.__field_get_in_unsafe_block(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %in_unsafe_block = load i64, ptr %f.ptr, align 8
  ret i64 %in_unsafe_block
}

define i64 @TrustContext.__field_set_in_unsafe_block(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustContext.__field_get_reason(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %reason = load i64, ptr %f.ptr, align 8
  ret i64 %reason
}

define i64 @TrustContext.__field_set_reason(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustCheckResult.__field_get_is_valid(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %is_valid = load i64, ptr %f.ptr, align 8
  ret i64 %is_valid
}

define i64 @TrustCheckResult.__field_set_is_valid(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustCheckResult.__field_get_violations(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %violations = load i64, ptr %f.ptr, align 8
  ret i64 %violations
}

define i64 @TrustCheckResult.__field_set_violations(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustChecker.__field_get_context(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %context = load i64, ptr %f.ptr, align 8
  ret i64 %context
}

define i64 @TrustChecker.__field_set_context(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustChecker.__field_get_violations(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %violations = load i64, ptr %f.ptr, align 8
  ret i64 %violations
}

define i64 @TrustChecker.__field_set_violations(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustChecker.__field_get_warnings(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %warnings = load i64, ptr %f.ptr, align 8
  ret i64 %warnings
}

define i64 @TrustChecker.__field_set_warnings(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustChecker.__field_get_prev_block_level(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %prev_block_level = load i64, ptr %f.ptr, align 8
  ret i64 %prev_block_level
}

define i64 @TrustChecker.__field_set_prev_block_level(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustChecker.__field_get_prev_in_unsafe(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %prev_in_unsafe = load i64, ptr %f.ptr, align 8
  ret i64 %prev_in_unsafe
}

define i64 @TrustChecker.__field_set_prev_in_unsafe(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustChecker.__field_get_prev_reason(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %prev_reason = load i64, ptr %f.ptr, align 8
  ret i64 %prev_reason
}

define i64 @TrustChecker.__field_set_prev_reason(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustChecker.__field_get_unsafe_depth(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %unsafe_depth = load i64, ptr %f.ptr, align 8
  ret i64 %unsafe_depth
}

define i64 @TrustChecker.__field_set_unsafe_depth(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @trust_level_name(i64 %0) !dbg !2 {
entry:
  %level = alloca i64, align 8
  store i64 %0, ptr %level, align 8
  %level1 = load i64, ptr %level, align 8
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %level1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !5
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !6

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !6
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !6

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !7

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !7
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !7

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !8

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !8
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !8

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !5
}

define i64 @trust_level_rank(i64 %0) !dbg !9 {
entry:
  %level = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %level, align 8, !dbg !5
  %level1 = load i64, ptr %level, align 8, !dbg !5
  %match.res = alloca i64, align 8, !dbg !5
  store i64 0, ptr %match.res, align 8, !dbg !5
  %tag = and i64 %level1, 255, !dbg !5
  %match.cmp = icmp eq i64 %tag, 0, !dbg !5
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !5

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !10
  ret i64 %match.val, !dbg !10

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !11

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !11
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !11

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !12

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !12
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !12

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !13

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !13
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !13

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !10
}

define i64 @trust_level_from_name(ptr %0) !dbg !14 {
entry:
  %name = alloca ptr, align 8, !dbg !10
  store ptr %0, ptr %name, align 8, !dbg !10
  %name1 = load ptr, ptr %name, align 8, !dbg !10
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !10
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !10
  %cond = trunc i64 %streq to i1, !dbg !10
  br i1 %cond, label %then, label %else, !dbg !10

then:                                             ; preds = %entry
  ret i64 1, !dbg !15

else:                                             ; preds = %entry
  br label %merge, !dbg !15

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !15
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !15
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !15
  %cond5 = trunc i64 %streq4 to i1, !dbg !15
  br i1 %cond5, label %then6, label %else7, !dbg !15

then6:                                            ; preds = %merge
  ret i64 2, !dbg !16

else7:                                            ; preds = %merge
  br label %merge8, !dbg !16

merge8:                                           ; preds = %else7
  %name9 = load ptr, ptr %name, align 8, !dbg !16
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !16
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !16
  %cond12 = trunc i64 %streq11 to i1, !dbg !16
  br i1 %cond12, label %then13, label %else14, !dbg !16

then13:                                           ; preds = %merge8
  ret i64 3, !dbg !17

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !17

merge15:                                          ; preds = %else14
  %name16 = load ptr, ptr %name, align 8, !dbg !17
  %v.i6417 = ptrtoint ptr %name16 to i64, !dbg !17
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !17
  %cond19 = trunc i64 %streq18 to i1, !dbg !17
  br i1 %cond19, label %then20, label %else21, !dbg !17

then20:                                           ; preds = %merge15
  ret i64 0, !dbg !18

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !18

merge22:                                          ; preds = %else21
  ret i64 0, !dbg !19
}

declare i64 @str_eq(ptr, ptr)

define i1 @trust_level_allows(i64 %0, i64 %1) !dbg !20 {
entry:
  %context_level = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %context_level, align 8, !dbg !19
  %required_level = alloca i64, align 8, !dbg !19
  store i64 %1, ptr %required_level, align 8, !dbg !19
  %context_level1 = load i64, ptr %context_level, align 8, !dbg !25
  %a.ptr = inttoptr i64 %context_level1 to ptr, !dbg !25
  %call = call i64 @trust_level_rank(ptr %a.ptr), !dbg !25
  %ctx_rank = alloca i64, align 8, !dbg !25
  store i64 %call, ptr %ctx_rank, align 8, !dbg !25
    #dbg_declare(ptr %ctx_rank, !22, !DIExpression(), !26)
  %required_level2 = load i64, ptr %required_level, align 8, !dbg !27
  %a.ptr3 = inttoptr i64 %required_level2 to ptr, !dbg !27
  %call4 = call i64 @trust_level_rank(ptr %a.ptr3), !dbg !27
  %req_rank = alloca i64, align 8, !dbg !27
  store i64 %call4, ptr %req_rank, align 8, !dbg !27
    #dbg_declare(ptr %req_rank, !24, !DIExpression(), !28)
  %ge = icmp sge i64 %call, %call4, !dbg !27
  %ge.i64 = zext i1 %ge to i64, !dbg !27
  %cond = trunc i64 %ge.i64 to i1, !dbg !27
  br i1 %cond, label %then, label %else, !dbg !27

then:                                             ; preds = %entry
  ret i1 true, !dbg !29

else:                                             ; preds = %entry
  br label %merge, !dbg !29

merge:                                            ; preds = %else
  ret i1 false, !dbg !30
}

define ptr @trust_violation_kind_name(i64 %0) !dbg !31 {
entry:
  %kind = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %kind, align 8, !dbg !30
  %kind1 = load i64, ptr %kind, align 8, !dbg !30
  %match.res = alloca i64, align 8, !dbg !30
  store i64 0, ptr %match.res, align 8, !dbg !30
  %tag = and i64 %kind1, 255, !dbg !30
  %match.cmp = icmp eq i64 %tag, 0, !dbg !30
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !30

match.end:                                        ; preds = %match.next19
  %match.val = load i64, ptr %match.res, align 8, !dbg !32
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !32
  ret ptr %ret.ptr, !dbg !32

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !33

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !33
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !33

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !34

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !34
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !34

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !35

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !35
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !35

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !36

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !36
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !36

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !37

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !37
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !37

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !38

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !38
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !38

match.arm17:                                      ; preds = %match.next16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !39

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !39
  br i1 %match.cmp21, label %match.arm20, label %match.end, !dbg !39

match.arm20:                                      ; preds = %match.next19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !32
}

define ptr @new_trust_context() !dbg !40 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !41
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !41
  store i64 0, ptr %field, align 8, !dbg !41
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !41
  store i64 0, ptr %field1, align 8, !dbg !41
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !41
  store i64 0, ptr %field2, align 8, !dbg !41
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !41
  store i64 0, ptr %field3, align 8, !dbg !41
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !41
  store i64 0, ptr %field4, align 8, !dbg !41
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !41
  store i64 0, ptr %field5, align 8, !dbg !41
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !41
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !41
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !41
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !41
  ret ptr %ret.ptr, !dbg !41
}

declare noalias ptr @malloc(i32)

define ptr @new_trust_checker() !dbg !42 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !43
  %call = call ptr @new_trust_context(), !dbg !43
  %r.nat = ptrtoint ptr %call to i64, !dbg !43
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !43
  store i64 %r.nat, ptr %field, align 8, !dbg !43
  %call1 = call i64 @List.new(), !dbg !43
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !43
  store i64 %call1, ptr %field2, align 8, !dbg !43
  %call3 = call i64 @List.new(), !dbg !43
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !43
  store i64 %call3, ptr %field4, align 8, !dbg !43
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !43
  store i64 0, ptr %field5, align 8, !dbg !43
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !43
  store i64 0, ptr %field6, align 8, !dbg !43
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !43
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %field7, align 8, !dbg !43
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !43
  store i64 0, ptr %field8, align 8, !dbg !43
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !43
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !43
  ret ptr %ret.ptr, !dbg !43
}

declare i64 @List.new()

define void @trust_checker_set_module(ptr %0, i64 %1, i1 %2) !dbg !44 {
entry:
  %checker = alloca ptr, align 8, !dbg !43
  store ptr %0, ptr %checker, align 8, !dbg !43
  %level = alloca i64, align 8, !dbg !43
  store i64 %1, ptr %level, align 8, !dbg !43
  %contained = alloca i64, align 8, !dbg !43
  %p.nat = zext i1 %2 to i64, !dbg !43
  store i64 %p.nat, ptr %contained, align 8, !dbg !43
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !45
  %level1 = load i64, ptr %level, align 8, !dbg !45
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !45
  store i64 %level1, ptr %field, align 8, !dbg !45
  %contained2 = load i64, ptr %contained, align 8, !dbg !45
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !45
  store i64 %contained2, ptr %field3, align 8, !dbg !45
  %checker4 = load ptr, ptr %checker, align 8, !dbg !45
  %v.i64 = ptrtoint ptr %checker4 to i64, !dbg !45
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !45
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !45
  %context = load i64, ptr %field5, align 8, !dbg !45
  %s.ptr6 = inttoptr i64 %context to ptr, !dbg !45
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !45
  %function_level = load i64, ptr %field7, align 8, !dbg !45
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !45
  store i64 %function_level, ptr %field8, align 8, !dbg !45
  %checker9 = load ptr, ptr %checker, align 8, !dbg !45
  %v.i6410 = ptrtoint ptr %checker9 to i64, !dbg !45
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !45
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !45
  %context13 = load i64, ptr %field12, align 8, !dbg !45
  %s.ptr14 = inttoptr i64 %context13 to ptr, !dbg !45
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 3, !dbg !45
  %has_function_trust = load i64, ptr %field15, align 8, !dbg !45
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !45
  store i64 %has_function_trust, ptr %field16, align 8, !dbg !45
  %checker17 = load ptr, ptr %checker, align 8, !dbg !45
  %v.i6418 = ptrtoint ptr %checker17 to i64, !dbg !45
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !45
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 0, !dbg !45
  %context21 = load i64, ptr %field20, align 8, !dbg !45
  %s.ptr22 = inttoptr i64 %context21 to ptr, !dbg !45
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 4, !dbg !45
  %block_level = load i64, ptr %field23, align 8, !dbg !45
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !45
  store i64 %block_level, ptr %field24, align 8, !dbg !45
  %checker25 = load ptr, ptr %checker, align 8, !dbg !45
  %v.i6426 = ptrtoint ptr %checker25 to i64, !dbg !45
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !45
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 0, !dbg !45
  %context29 = load i64, ptr %field28, align 8, !dbg !45
  %s.ptr30 = inttoptr i64 %context29 to ptr, !dbg !45
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 5, !dbg !45
  %in_unsafe_block = load i64, ptr %field31, align 8, !dbg !45
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !45
  store i64 %in_unsafe_block, ptr %field32, align 8, !dbg !45
  %checker33 = load ptr, ptr %checker, align 8, !dbg !45
  %v.i6434 = ptrtoint ptr %checker33 to i64, !dbg !45
  %s.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !45
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 0, !dbg !45
  %context37 = load i64, ptr %field36, align 8, !dbg !45
  %s.ptr38 = inttoptr i64 %context37 to ptr, !dbg !45
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 6, !dbg !45
  %reason = load i64, ptr %field39, align 8, !dbg !45
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !45
  store i64 %reason, ptr %field40, align 8, !dbg !45
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !45
  %checker41 = load ptr, ptr %checker, align 8, !dbg !45
  %v.i6442 = ptrtoint ptr %checker41 to i64, !dbg !45
  %s.ptr43 = inttoptr i64 %v.i6442 to ptr, !dbg !45
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 0, !dbg !45
  store i64 %struct.i64, ptr %field44, align 8, !dbg !45
  ret void, !dbg !45
}

define void @trust_checker_enter_function(ptr %0, i64 %1) !dbg !46 {
entry:
  %checker = alloca ptr, align 8, !dbg !45
  store ptr %0, ptr %checker, align 8, !dbg !45
  %level = alloca i64, align 8, !dbg !45
  store i64 %1, ptr %level, align 8, !dbg !45
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !47
  %checker1 = load ptr, ptr %checker, align 8, !dbg !47
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !47
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !47
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !47
  %context = load i64, ptr %field, align 8, !dbg !47
  %s.ptr2 = inttoptr i64 %context to ptr, !dbg !47
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 0, !dbg !47
  %module_level = load i64, ptr %field3, align 8, !dbg !47
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !47
  store i64 %module_level, ptr %field4, align 8, !dbg !47
  %checker5 = load ptr, ptr %checker, align 8, !dbg !47
  %v.i646 = ptrtoint ptr %checker5 to i64, !dbg !47
  %s.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !47
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !47
  %context9 = load i64, ptr %field8, align 8, !dbg !47
  %s.ptr10 = inttoptr i64 %context9 to ptr, !dbg !47
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !47
  %module_contained = load i64, ptr %field11, align 8, !dbg !47
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !47
  store i64 %module_contained, ptr %field12, align 8, !dbg !47
  %level13 = load i64, ptr %level, align 8, !dbg !47
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !47
  store i64 %level13, ptr %field14, align 8, !dbg !47
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !47
  store i64 1, ptr %field15, align 8, !dbg !47
  %checker16 = load ptr, ptr %checker, align 8, !dbg !47
  %v.i6417 = ptrtoint ptr %checker16 to i64, !dbg !47
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !47
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 0, !dbg !47
  %context20 = load i64, ptr %field19, align 8, !dbg !47
  %s.ptr21 = inttoptr i64 %context20 to ptr, !dbg !47
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 4, !dbg !47
  %block_level = load i64, ptr %field22, align 8, !dbg !47
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !47
  store i64 %block_level, ptr %field23, align 8, !dbg !47
  %checker24 = load ptr, ptr %checker, align 8, !dbg !47
  %v.i6425 = ptrtoint ptr %checker24 to i64, !dbg !47
  %s.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !47
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 0, !dbg !47
  %context28 = load i64, ptr %field27, align 8, !dbg !47
  %s.ptr29 = inttoptr i64 %context28 to ptr, !dbg !47
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 5, !dbg !47
  %in_unsafe_block = load i64, ptr %field30, align 8, !dbg !47
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !47
  store i64 %in_unsafe_block, ptr %field31, align 8, !dbg !47
  %checker32 = load ptr, ptr %checker, align 8, !dbg !47
  %v.i6433 = ptrtoint ptr %checker32 to i64, !dbg !47
  %s.ptr34 = inttoptr i64 %v.i6433 to ptr, !dbg !47
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 0, !dbg !47
  %context36 = load i64, ptr %field35, align 8, !dbg !47
  %s.ptr37 = inttoptr i64 %context36 to ptr, !dbg !47
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 6, !dbg !47
  %reason = load i64, ptr %field38, align 8, !dbg !47
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !47
  store i64 %reason, ptr %field39, align 8, !dbg !47
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !47
  %checker40 = load ptr, ptr %checker, align 8, !dbg !47
  %v.i6441 = ptrtoint ptr %checker40 to i64, !dbg !47
  %s.ptr42 = inttoptr i64 %v.i6441 to ptr, !dbg !47
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 0, !dbg !47
  store i64 %struct.i64, ptr %field43, align 8, !dbg !47
  ret void, !dbg !47
}

define void @trust_checker_exit_function(ptr %0) !dbg !48 {
entry:
  %checker = alloca ptr, align 8, !dbg !47
  store ptr %0, ptr %checker, align 8, !dbg !47
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !49
  %checker1 = load ptr, ptr %checker, align 8, !dbg !49
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !49
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !49
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !49
  %context = load i64, ptr %field, align 8, !dbg !49
  %s.ptr2 = inttoptr i64 %context to ptr, !dbg !49
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 0, !dbg !49
  %module_level = load i64, ptr %field3, align 8, !dbg !49
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !49
  store i64 %module_level, ptr %field4, align 8, !dbg !49
  %checker5 = load ptr, ptr %checker, align 8, !dbg !49
  %v.i646 = ptrtoint ptr %checker5 to i64, !dbg !49
  %s.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !49
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !49
  %context9 = load i64, ptr %field8, align 8, !dbg !49
  %s.ptr10 = inttoptr i64 %context9 to ptr, !dbg !49
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !49
  %module_contained = load i64, ptr %field11, align 8, !dbg !49
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !49
  store i64 %module_contained, ptr %field12, align 8, !dbg !49
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !49
  store i64 0, ptr %field13, align 8, !dbg !49
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !49
  store i64 0, ptr %field14, align 8, !dbg !49
  %checker15 = load ptr, ptr %checker, align 8, !dbg !49
  %v.i6416 = ptrtoint ptr %checker15 to i64, !dbg !49
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !49
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 0, !dbg !49
  %context19 = load i64, ptr %field18, align 8, !dbg !49
  %s.ptr20 = inttoptr i64 %context19 to ptr, !dbg !49
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 4, !dbg !49
  %block_level = load i64, ptr %field21, align 8, !dbg !49
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !49
  store i64 %block_level, ptr %field22, align 8, !dbg !49
  %checker23 = load ptr, ptr %checker, align 8, !dbg !49
  %v.i6424 = ptrtoint ptr %checker23 to i64, !dbg !49
  %s.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !49
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 0, !dbg !49
  %context27 = load i64, ptr %field26, align 8, !dbg !49
  %s.ptr28 = inttoptr i64 %context27 to ptr, !dbg !49
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 5, !dbg !49
  %in_unsafe_block = load i64, ptr %field29, align 8, !dbg !49
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !49
  store i64 %in_unsafe_block, ptr %field30, align 8, !dbg !49
  %checker31 = load ptr, ptr %checker, align 8, !dbg !49
  %v.i6432 = ptrtoint ptr %checker31 to i64, !dbg !49
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !49
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 0, !dbg !49
  %context35 = load i64, ptr %field34, align 8, !dbg !49
  %s.ptr36 = inttoptr i64 %context35 to ptr, !dbg !49
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 6, !dbg !49
  %reason = load i64, ptr %field37, align 8, !dbg !49
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !49
  store i64 %reason, ptr %field38, align 8, !dbg !49
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !49
  %checker39 = load ptr, ptr %checker, align 8, !dbg !49
  %v.i6440 = ptrtoint ptr %checker39 to i64, !dbg !49
  %s.ptr41 = inttoptr i64 %v.i6440 to ptr, !dbg !49
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 0, !dbg !49
  store i64 %struct.i64, ptr %field42, align 8, !dbg !49
  ret void, !dbg !49
}

define void @trust_checker_enter_unsafe(ptr %0, i64 %1, ptr %2) !dbg !50 {
entry:
  %checker = alloca ptr, align 8, !dbg !49
  store ptr %0, ptr %checker, align 8, !dbg !49
  %level = alloca i64, align 8, !dbg !49
  store i64 %1, ptr %level, align 8, !dbg !49
  %reason = alloca ptr, align 8, !dbg !49
  store ptr %2, ptr %reason, align 8, !dbg !49
  %checker1 = load ptr, ptr %checker, align 8, !dbg !51
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !51
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !51
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !51
  %context = load i64, ptr %field, align 8, !dbg !51
  %s.ptr2 = inttoptr i64 %context to ptr, !dbg !51
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 4, !dbg !51
  %block_level = load i64, ptr %field3, align 8, !dbg !51
  %checker4 = load ptr, ptr %checker, align 8, !dbg !51
  %v.i645 = ptrtoint ptr %checker4 to i64, !dbg !51
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !51
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 3, !dbg !51
  store i64 %block_level, ptr %field7, align 8, !dbg !51
  %checker8 = load ptr, ptr %checker, align 8, !dbg !52
  %v.i649 = ptrtoint ptr %checker8 to i64, !dbg !52
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !52
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !52
  %context12 = load i64, ptr %field11, align 8, !dbg !52
  %s.ptr13 = inttoptr i64 %context12 to ptr, !dbg !52
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 5, !dbg !52
  %in_unsafe_block = load i64, ptr %field14, align 8, !dbg !52
  %checker15 = load ptr, ptr %checker, align 8, !dbg !52
  %v.i6416 = ptrtoint ptr %checker15 to i64, !dbg !52
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !52
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 4, !dbg !52
  store i64 %in_unsafe_block, ptr %field18, align 8, !dbg !52
  %checker19 = load ptr, ptr %checker, align 8, !dbg !53
  %v.i6420 = ptrtoint ptr %checker19 to i64, !dbg !53
  %s.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !53
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 0, !dbg !53
  %context23 = load i64, ptr %field22, align 8, !dbg !53
  %s.ptr24 = inttoptr i64 %context23 to ptr, !dbg !53
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 6, !dbg !53
  %reason26 = load i64, ptr %field25, align 8, !dbg !53
  %checker27 = load ptr, ptr %checker, align 8, !dbg !53
  %v.i6428 = ptrtoint ptr %checker27 to i64, !dbg !53
  %s.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !53
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 5, !dbg !53
  store i64 %reason26, ptr %field30, align 8, !dbg !53
  %checker31 = load ptr, ptr %checker, align 8, !dbg !54
  %v.i6432 = ptrtoint ptr %checker31 to i64, !dbg !54
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !54
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 6, !dbg !54
  %unsafe_depth = load i64, ptr %field34, align 8, !dbg !54
  %add = add i64 %unsafe_depth, 1, !dbg !54
  %checker35 = load ptr, ptr %checker, align 8, !dbg !54
  %v.i6436 = ptrtoint ptr %checker35 to i64, !dbg !54
  %s.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !54
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 6, !dbg !54
  store i64 %add, ptr %field38, align 8, !dbg !54
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !55
  %checker39 = load ptr, ptr %checker, align 8, !dbg !55
  %v.i6440 = ptrtoint ptr %checker39 to i64, !dbg !55
  %s.ptr41 = inttoptr i64 %v.i6440 to ptr, !dbg !55
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 0, !dbg !55
  %context43 = load i64, ptr %field42, align 8, !dbg !55
  %s.ptr44 = inttoptr i64 %context43 to ptr, !dbg !55
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 0, !dbg !55
  %module_level = load i64, ptr %field45, align 8, !dbg !55
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !55
  store i64 %module_level, ptr %field46, align 8, !dbg !55
  %checker47 = load ptr, ptr %checker, align 8, !dbg !55
  %v.i6448 = ptrtoint ptr %checker47 to i64, !dbg !55
  %s.ptr49 = inttoptr i64 %v.i6448 to ptr, !dbg !55
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 0, !dbg !55
  %context51 = load i64, ptr %field50, align 8, !dbg !55
  %s.ptr52 = inttoptr i64 %context51 to ptr, !dbg !55
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 1, !dbg !55
  %module_contained = load i64, ptr %field53, align 8, !dbg !55
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !55
  store i64 %module_contained, ptr %field54, align 8, !dbg !55
  %checker55 = load ptr, ptr %checker, align 8, !dbg !55
  %v.i6456 = ptrtoint ptr %checker55 to i64, !dbg !55
  %s.ptr57 = inttoptr i64 %v.i6456 to ptr, !dbg !55
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 0, !dbg !55
  %context59 = load i64, ptr %field58, align 8, !dbg !55
  %s.ptr60 = inttoptr i64 %context59 to ptr, !dbg !55
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 2, !dbg !55
  %function_level = load i64, ptr %field61, align 8, !dbg !55
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !55
  store i64 %function_level, ptr %field62, align 8, !dbg !55
  %checker63 = load ptr, ptr %checker, align 8, !dbg !55
  %v.i6464 = ptrtoint ptr %checker63 to i64, !dbg !55
  %s.ptr65 = inttoptr i64 %v.i6464 to ptr, !dbg !55
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 0, !dbg !55
  %context67 = load i64, ptr %field66, align 8, !dbg !55
  %s.ptr68 = inttoptr i64 %context67 to ptr, !dbg !55
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 3, !dbg !55
  %has_function_trust = load i64, ptr %field69, align 8, !dbg !55
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !55
  store i64 %has_function_trust, ptr %field70, align 8, !dbg !55
  %level71 = load i64, ptr %level, align 8, !dbg !55
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !55
  store i64 %level71, ptr %field72, align 8, !dbg !55
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !55
  store i64 1, ptr %field73, align 8, !dbg !55
  %reason74 = load ptr, ptr %reason, align 8, !dbg !55
  %v.i6475 = ptrtoint ptr %reason74 to i64, !dbg !55
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !55
  store i64 %v.i6475, ptr %field76, align 8, !dbg !55
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !55
  %checker77 = load ptr, ptr %checker, align 8, !dbg !55
  %v.i6478 = ptrtoint ptr %checker77 to i64, !dbg !55
  %s.ptr79 = inttoptr i64 %v.i6478 to ptr, !dbg !55
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr79, i32 0, i32 0, !dbg !55
  store i64 %struct.i64, ptr %field80, align 8, !dbg !55
  ret void, !dbg !55
}

define void @trust_checker_exit_unsafe(ptr %0) !dbg !56 {
entry:
  %checker = alloca ptr, align 8, !dbg !55
  store ptr %0, ptr %checker, align 8, !dbg !55
  %checker1 = load ptr, ptr %checker, align 8, !dbg !55
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !55
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !55
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !55
  %unsafe_depth = load i64, ptr %field, align 8, !dbg !55
  %eq = icmp eq i64 %unsafe_depth, 0, !dbg !55
  %eq.i64 = zext i1 %eq to i64, !dbg !55
  %cond = trunc i64 %eq.i64 to i1, !dbg !55
  br i1 %cond, label %then, label %else, !dbg !55

then:                                             ; preds = %entry
  ret void, !dbg !57

else:                                             ; preds = %entry
  br label %merge, !dbg !57

merge:                                            ; preds = %else
  %checker2 = load ptr, ptr %checker, align 8, !dbg !58
  %v.i643 = ptrtoint ptr %checker2 to i64, !dbg !58
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !58
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 6, !dbg !58
  %unsafe_depth6 = load i64, ptr %field5, align 8, !dbg !58
  %sub = sub i64 %unsafe_depth6, 1, !dbg !58
  %checker7 = load ptr, ptr %checker, align 8, !dbg !58
  %v.i648 = ptrtoint ptr %checker7 to i64, !dbg !58
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !58
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 6, !dbg !58
  store i64 %sub, ptr %field10, align 8, !dbg !58
  %checker11 = load ptr, ptr %checker, align 8, !dbg !58
  %v.i6412 = ptrtoint ptr %checker11 to i64, !dbg !58
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !58
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 6, !dbg !58
  %unsafe_depth15 = load i64, ptr %field14, align 8, !dbg !58
  %eq16 = icmp eq i64 %unsafe_depth15, 0, !dbg !58
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !58
  %cond18 = trunc i64 %eq.i6417 to i1, !dbg !58
  br i1 %cond18, label %then19, label %else20, !dbg !58

then19:                                           ; preds = %merge
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !59
  %checker22 = load ptr, ptr %checker, align 8, !dbg !59
  %v.i6423 = ptrtoint ptr %checker22 to i64, !dbg !59
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !59
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 0, !dbg !59
  %context = load i64, ptr %field25, align 8, !dbg !59
  %s.ptr26 = inttoptr i64 %context to ptr, !dbg !59
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 0, !dbg !59
  %module_level = load i64, ptr %field27, align 8, !dbg !59
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !59
  store i64 %module_level, ptr %field28, align 8, !dbg !59
  %checker29 = load ptr, ptr %checker, align 8, !dbg !59
  %v.i6430 = ptrtoint ptr %checker29 to i64, !dbg !59
  %s.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !59
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 0, !dbg !59
  %context33 = load i64, ptr %field32, align 8, !dbg !59
  %s.ptr34 = inttoptr i64 %context33 to ptr, !dbg !59
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 1, !dbg !59
  %module_contained = load i64, ptr %field35, align 8, !dbg !59
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !59
  store i64 %module_contained, ptr %field36, align 8, !dbg !59
  %checker37 = load ptr, ptr %checker, align 8, !dbg !59
  %v.i6438 = ptrtoint ptr %checker37 to i64, !dbg !59
  %s.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !59
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 0, !dbg !59
  %context41 = load i64, ptr %field40, align 8, !dbg !59
  %s.ptr42 = inttoptr i64 %context41 to ptr, !dbg !59
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 2, !dbg !59
  %function_level = load i64, ptr %field43, align 8, !dbg !59
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !59
  store i64 %function_level, ptr %field44, align 8, !dbg !59
  %checker45 = load ptr, ptr %checker, align 8, !dbg !59
  %v.i6446 = ptrtoint ptr %checker45 to i64, !dbg !59
  %s.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !59
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 0, !dbg !59
  %context49 = load i64, ptr %field48, align 8, !dbg !59
  %s.ptr50 = inttoptr i64 %context49 to ptr, !dbg !59
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 3, !dbg !59
  %has_function_trust = load i64, ptr %field51, align 8, !dbg !59
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !59
  store i64 %has_function_trust, ptr %field52, align 8, !dbg !59
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !59
  store i64 0, ptr %field53, align 8, !dbg !59
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !59
  store i64 0, ptr %field54, align 8, !dbg !59
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !59
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %field55, align 8, !dbg !59
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !59
  %checker56 = load ptr, ptr %checker, align 8, !dbg !59
  %v.i6457 = ptrtoint ptr %checker56 to i64, !dbg !59
  %s.ptr58 = inttoptr i64 %v.i6457 to ptr, !dbg !59
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 0, !dbg !59
  store i64 %struct.i64, ptr %field59, align 8, !dbg !59
  %checker60 = load ptr, ptr %checker, align 8, !dbg !60
  %v.i6461 = ptrtoint ptr %checker60 to i64, !dbg !60
  %s.ptr62 = inttoptr i64 %v.i6461 to ptr, !dbg !60
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 3, !dbg !60
  store i64 0, ptr %field63, align 8, !dbg !60
  %checker64 = load ptr, ptr %checker, align 8, !dbg !61
  %v.i6465 = ptrtoint ptr %checker64 to i64, !dbg !61
  %s.ptr66 = inttoptr i64 %v.i6465 to ptr, !dbg !61
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 4, !dbg !61
  store i64 0, ptr %field67, align 8, !dbg !61
  %checker68 = load ptr, ptr %checker, align 8, !dbg !62
  %v.i6469 = ptrtoint ptr %checker68 to i64, !dbg !62
  %s.ptr70 = inttoptr i64 %v.i6469 to ptr, !dbg !62
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 5, !dbg !62
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %field71, align 8, !dbg !62
  ret void, !dbg !63

else20:                                           ; preds = %merge
  br label %merge21, !dbg !63

merge21:                                          ; preds = %else20
  %struct72 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !64
  %checker73 = load ptr, ptr %checker, align 8, !dbg !64
  %v.i6474 = ptrtoint ptr %checker73 to i64, !dbg !64
  %s.ptr75 = inttoptr i64 %v.i6474 to ptr, !dbg !64
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 0, !dbg !64
  %context77 = load i64, ptr %field76, align 8, !dbg !64
  %s.ptr78 = inttoptr i64 %context77 to ptr, !dbg !64
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr78, i32 0, i32 0, !dbg !64
  %module_level80 = load i64, ptr %field79, align 8, !dbg !64
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct72, i32 0, i32 0, !dbg !64
  store i64 %module_level80, ptr %field81, align 8, !dbg !64
  %checker82 = load ptr, ptr %checker, align 8, !dbg !64
  %v.i6483 = ptrtoint ptr %checker82 to i64, !dbg !64
  %s.ptr84 = inttoptr i64 %v.i6483 to ptr, !dbg !64
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr84, i32 0, i32 0, !dbg !64
  %context86 = load i64, ptr %field85, align 8, !dbg !64
  %s.ptr87 = inttoptr i64 %context86 to ptr, !dbg !64
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr87, i32 0, i32 1, !dbg !64
  %module_contained89 = load i64, ptr %field88, align 8, !dbg !64
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct72, i32 0, i32 1, !dbg !64
  store i64 %module_contained89, ptr %field90, align 8, !dbg !64
  %checker91 = load ptr, ptr %checker, align 8, !dbg !64
  %v.i6492 = ptrtoint ptr %checker91 to i64, !dbg !64
  %s.ptr93 = inttoptr i64 %v.i6492 to ptr, !dbg !64
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr93, i32 0, i32 0, !dbg !64
  %context95 = load i64, ptr %field94, align 8, !dbg !64
  %s.ptr96 = inttoptr i64 %context95 to ptr, !dbg !64
  %field97 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr96, i32 0, i32 2, !dbg !64
  %function_level98 = load i64, ptr %field97, align 8, !dbg !64
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct72, i32 0, i32 2, !dbg !64
  store i64 %function_level98, ptr %field99, align 8, !dbg !64
  %checker100 = load ptr, ptr %checker, align 8, !dbg !64
  %v.i64101 = ptrtoint ptr %checker100 to i64, !dbg !64
  %s.ptr102 = inttoptr i64 %v.i64101 to ptr, !dbg !64
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr102, i32 0, i32 0, !dbg !64
  %context104 = load i64, ptr %field103, align 8, !dbg !64
  %s.ptr105 = inttoptr i64 %context104 to ptr, !dbg !64
  %field106 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr105, i32 0, i32 3, !dbg !64
  %has_function_trust107 = load i64, ptr %field106, align 8, !dbg !64
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct72, i32 0, i32 3, !dbg !64
  store i64 %has_function_trust107, ptr %field108, align 8, !dbg !64
  %checker109 = load ptr, ptr %checker, align 8, !dbg !64
  %v.i64110 = ptrtoint ptr %checker109 to i64, !dbg !64
  %s.ptr111 = inttoptr i64 %v.i64110 to ptr, !dbg !64
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr111, i32 0, i32 3, !dbg !64
  %prev_block_level = load i64, ptr %field112, align 8, !dbg !64
  %field113 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct72, i32 0, i32 4, !dbg !64
  store i64 %prev_block_level, ptr %field113, align 8, !dbg !64
  %checker114 = load ptr, ptr %checker, align 8, !dbg !64
  %v.i64115 = ptrtoint ptr %checker114 to i64, !dbg !64
  %s.ptr116 = inttoptr i64 %v.i64115 to ptr, !dbg !64
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr116, i32 0, i32 4, !dbg !64
  %prev_in_unsafe = load i64, ptr %field117, align 8, !dbg !64
  %field118 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct72, i32 0, i32 5, !dbg !64
  store i64 %prev_in_unsafe, ptr %field118, align 8, !dbg !64
  %checker119 = load ptr, ptr %checker, align 8, !dbg !64
  %v.i64120 = ptrtoint ptr %checker119 to i64, !dbg !64
  %s.ptr121 = inttoptr i64 %v.i64120 to ptr, !dbg !64
  %field122 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr121, i32 0, i32 5, !dbg !64
  %prev_reason = load i64, ptr %field122, align 8, !dbg !64
  %field123 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct72, i32 0, i32 6, !dbg !64
  store i64 %prev_reason, ptr %field123, align 8, !dbg !64
  %struct.i64124 = ptrtoint ptr %struct72 to i64, !dbg !64
  %checker125 = load ptr, ptr %checker, align 8, !dbg !64
  %v.i64126 = ptrtoint ptr %checker125 to i64, !dbg !64
  %s.ptr127 = inttoptr i64 %v.i64126 to ptr, !dbg !64
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr127, i32 0, i32 0, !dbg !64
  store i64 %struct.i64124, ptr %field128, align 8, !dbg !64
  ret void, !dbg !64
}

define internal i64 @effective_level_of_context(ptr %0) !dbg !65 {
entry:
  %ctx = alloca ptr, align 8, !dbg !64
  store ptr %0, ptr %ctx, align 8, !dbg !64
  %best = alloca i64, align 8, !dbg !72
  %ctx1 = load ptr, ptr %ctx, align 8, !dbg !72
  %v.i64 = ptrtoint ptr %ctx1 to i64, !dbg !72
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !72
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !72
  %module_level = load i64, ptr %field, align 8, !dbg !72
  store i64 %module_level, ptr %best, align 8, !dbg !72
    #dbg_declare(ptr %best, !67, !DIExpression(), !73)
  %ctx2 = load ptr, ptr %ctx, align 8, !dbg !74
  %v.i643 = ptrtoint ptr %ctx2 to i64, !dbg !74
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !74
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !74
  %function_level = load i64, ptr %field5, align 8, !dbg !74
  %a.ptr = inttoptr i64 %function_level to ptr, !dbg !74
  %call = call i64 @trust_level_rank(ptr %a.ptr), !dbg !74
  %fn_rank = alloca i64, align 8, !dbg !74
  store i64 %call, ptr %fn_rank, align 8, !dbg !74
    #dbg_declare(ptr %fn_rank, !68, !DIExpression(), !75)
  %best6 = load i64, ptr %best, align 8, !dbg !76
  %a.ptr7 = inttoptr i64 %best6 to ptr, !dbg !76
  %call8 = call i64 @trust_level_rank(ptr %a.ptr7), !dbg !76
  %best_rank = alloca i64, align 8, !dbg !76
  store i64 %call8, ptr %best_rank, align 8, !dbg !76
    #dbg_declare(ptr %best_rank, !69, !DIExpression(), !77)
  %gt = icmp sgt i64 %call, %call8, !dbg !76
  %gt.i64 = zext i1 %gt to i64, !dbg !76
  %cond = trunc i64 %gt.i64 to i1, !dbg !76
  br i1 %cond, label %then, label %else, !dbg !76

then:                                             ; preds = %entry
  %ctx9 = load ptr, ptr %ctx, align 8, !dbg !78
  %v.i6410 = ptrtoint ptr %ctx9 to i64, !dbg !78
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !78
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !78
  %function_level13 = load i64, ptr %field12, align 8, !dbg !78
  store i64 %function_level13, ptr %best, align 8, !dbg !78
  br label %merge, !dbg !78

else:                                             ; preds = %entry
  br label %merge, !dbg !78

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %function_level13, %then ], [ 0, %else ], !dbg !78
  %ctx14 = load ptr, ptr %ctx, align 8, !dbg !79
  %v.i6415 = ptrtoint ptr %ctx14 to i64, !dbg !79
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !79
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 4, !dbg !79
  %block_level = load i64, ptr %field17, align 8, !dbg !79
  %a.ptr18 = inttoptr i64 %block_level to ptr, !dbg !79
  %call19 = call i64 @trust_level_rank(ptr %a.ptr18), !dbg !79
  %blk_rank = alloca i64, align 8, !dbg !79
  store i64 %call19, ptr %blk_rank, align 8, !dbg !79
    #dbg_declare(ptr %blk_rank, !70, !DIExpression(), !80)
  %best20 = load i64, ptr %best, align 8, !dbg !81
  %a.ptr21 = inttoptr i64 %best20 to ptr, !dbg !81
  %call22 = call i64 @trust_level_rank(ptr %a.ptr21), !dbg !81
  %best_rank2 = alloca i64, align 8, !dbg !81
  store i64 %call22, ptr %best_rank2, align 8, !dbg !81
    #dbg_declare(ptr %best_rank2, !71, !DIExpression(), !82)
  %gt23 = icmp sgt i64 %call19, %call22, !dbg !81
  %gt.i6424 = zext i1 %gt23 to i64, !dbg !81
  %cond25 = trunc i64 %gt.i6424 to i1, !dbg !81
  br i1 %cond25, label %then26, label %else27, !dbg !81

then26:                                           ; preds = %merge
  %ctx29 = load ptr, ptr %ctx, align 8, !dbg !83
  %v.i6430 = ptrtoint ptr %ctx29 to i64, !dbg !83
  %s.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !83
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 4, !dbg !83
  %block_level33 = load i64, ptr %field32, align 8, !dbg !83
  store i64 %block_level33, ptr %best, align 8, !dbg !83
  br label %merge28, !dbg !83

else27:                                           ; preds = %merge
  br label %merge28, !dbg !83

merge28:                                          ; preds = %else27, %then26
  %ifval34 = phi i64 [ %block_level33, %then26 ], [ 0, %else27 ], !dbg !83
  %best35 = load i64, ptr %best, align 8, !dbg !84
  ret i64 %best35, !dbg !84
}

define i64 @trust_checker_effective_level(ptr %0) !dbg !85 {
entry:
  %checker = alloca ptr, align 8, !dbg !84
  store ptr %0, ptr %checker, align 8, !dbg !84
  %checker1 = load ptr, ptr %checker, align 8, !dbg !86
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !86
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !86
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !86
  %context = load i64, ptr %field, align 8, !dbg !86
  %a.ptr = inttoptr i64 %context to ptr, !dbg !86
  %call = call i64 @effective_level_of_context(ptr %a.ptr), !dbg !86
  ret i64 %call, !dbg !86
}

define void @trust_checker_check_call(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !87 {
entry:
  %checker = alloca ptr, align 8, !dbg !86
  store ptr %0, ptr %checker, align 8, !dbg !86
  %callee_level = alloca i64, align 8, !dbg !86
  store i64 %1, ptr %callee_level, align 8, !dbg !86
  %line = alloca i64, align 8, !dbg !86
  store i64 %2, ptr %line, align 8, !dbg !86
  %col = alloca i64, align 8, !dbg !86
  store i64 %3, ptr %col, align 8, !dbg !86
  %checker1 = load ptr, ptr %checker, align 8, !dbg !93
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !93
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !93
  %call = call i64 @trust_checker_effective_level(ptr %a.ptr), !dbg !93
  %effective = alloca i64, align 8, !dbg !93
  store i64 %call, ptr %effective, align 8, !dbg !93
    #dbg_declare(ptr %effective, !89, !DIExpression(), !94)
  %callee_level2 = load i64, ptr %callee_level, align 8, !dbg !93
  %a.ptr3 = inttoptr i64 %call to ptr, !dbg !93
  %a.ptr4 = inttoptr i64 %callee_level2 to ptr, !dbg !93
  %call5 = call i1 @trust_level_allows(ptr %a.ptr3, ptr %a.ptr4), !dbg !93
  %p.nat = zext i1 %call5 to i64, !dbg !93
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !93
  %not = zext i1 %not.cmp to i64, !dbg !93
  %cond = trunc i64 %not to i1, !dbg !93
  br i1 %cond, label %then, label %else, !dbg !93

then:                                             ; preds = %entry
  %a.ptr6 = inttoptr i64 %call to ptr, !dbg !95
  %call7 = call ptr @trust_level_name(ptr %a.ptr6), !dbg !95
  %r.nat = ptrtoint ptr %call7 to i64, !dbg !95
  %eff_name = alloca i64, align 8, !dbg !95
  store i64 %r.nat, ptr %eff_name, align 8, !dbg !95
    #dbg_declare(ptr %eff_name, !90, !DIExpression(), !96)
  %callee_level8 = load i64, ptr %callee_level, align 8, !dbg !97
  %a.ptr9 = inttoptr i64 %callee_level8 to ptr, !dbg !97
  %call10 = call ptr @trust_level_name(ptr %a.ptr9), !dbg !97
  %r.nat11 = ptrtoint ptr %call10 to i64, !dbg !97
  %req_name = alloca i64, align 8, !dbg !97
  store i64 %r.nat11, ptr %req_name, align 8, !dbg !97
    #dbg_declare(ptr %req_name, !91, !DIExpression(), !98)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !99
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !99
  store i64 4, ptr %field, align 8, !dbg !99
  %line12 = load i64, ptr %line, align 8, !dbg !99
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !99
  store i64 %line12, ptr %field13, align 8, !dbg !99
  %col14 = load i64, ptr %col, align 8, !dbg !99
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !99
  store i64 %col14, ptr %field15, align 8, !dbg !99
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), i64 %r.nat), !dbg !99
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !99
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !99
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !99
  %concat18 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 %r.nat11), !dbg !99
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !99
  %concat20 = call ptr @__vela_string_concat(i64 %concat.i6419, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !99
  %concat.i6421 = ptrtoint ptr %concat20 to i64, !dbg !99
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !99
  store i64 %concat.i6421, ptr %field22, align 8, !dbg !99
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !99
  store i64 %call, ptr %field23, align 8, !dbg !99
  %callee_level24 = load i64, ptr %callee_level, align 8, !dbg !99
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !99
  store i64 %callee_level24, ptr %field25, align 8, !dbg !99
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !99
  %v = alloca i64, align 8, !dbg !99
  store i64 %struct.i64, ptr %v, align 8, !dbg !99
    #dbg_declare(ptr %v, !92, !DIExpression(), !100)
  %checker26 = load ptr, ptr %checker, align 8, !dbg !99
  %v.i6427 = ptrtoint ptr %checker26 to i64, !dbg !99
  %s.ptr = inttoptr i64 %v.i6427 to ptr, !dbg !99
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !99
  %violations = load i64, ptr %field28, align 8, !dbg !99
  %call29 = call i64 @List.push(i64 %violations, i64 %struct.i64), !dbg !99
  br label %merge, !dbg !99

else:                                             ; preds = %entry
  br label %merge, !dbg !99

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call29, %then ], [ 0, %else ], !dbg !99
  ret void, !dbg !99
}

declare ptr @__vela_string_concat(ptr, ptr)

declare i64 @List.push(i64, i64)

define void @trust_checker_check_unsafe_block(ptr %0, ptr %1, i64 %2, i64 %3) !dbg !101 {
entry:
  %checker = alloca ptr, align 8, !dbg !99
  store ptr %0, ptr %checker, align 8, !dbg !99
  %reason = alloca ptr, align 8, !dbg !99
  store ptr %1, ptr %reason, align 8, !dbg !99
  %line = alloca i64, align 8, !dbg !99
  store i64 %2, ptr %line, align 8, !dbg !99
  %col = alloca i64, align 8, !dbg !99
  store i64 %3, ptr %col, align 8, !dbg !99
  %checker1 = load ptr, ptr %checker, align 8, !dbg !108
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !108
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !108
  %call = call i64 @trust_checker_effective_level(ptr %a.ptr), !dbg !108
  %effective = alloca i64, align 8, !dbg !108
  store i64 %call, ptr %effective, align 8, !dbg !108
    #dbg_declare(ptr %effective, !103, !DIExpression(), !109)
  %checker2 = load ptr, ptr %checker, align 8, !dbg !110
  %v.i643 = ptrtoint ptr %checker2 to i64, !dbg !110
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !110
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !110
  %context = load i64, ptr %field, align 8, !dbg !110
  %s.ptr4 = inttoptr i64 %context to ptr, !dbg !110
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !110
  %block_level = load i64, ptr %field5, align 8, !dbg !110
  %a.ptr6 = inttoptr i64 %block_level to ptr, !dbg !110
  %call7 = call i64 @trust_level_rank(ptr %a.ptr6), !dbg !110
  %block_rank = alloca i64, align 8, !dbg !110
  store i64 %call7, ptr %block_rank, align 8, !dbg !110
    #dbg_declare(ptr %block_rank, !104, !DIExpression(), !111)
  %eq = icmp eq i64 %call7, 0, !dbg !110
  %eq.i64 = zext i1 %eq to i64, !dbg !110
  %cond = trunc i64 %eq.i64 to i1, !dbg !110
  br i1 %cond, label %then, label %else, !dbg !110

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !112
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !112
  store i64 0, ptr %field8, align 8, !dbg !112
  %line9 = load i64, ptr %line, align 8, !dbg !112
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !112
  store i64 %line9, ptr %field10, align 8, !dbg !112
  %col11 = load i64, ptr %col, align 8, !dbg !112
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !112
  store i64 %col11, ptr %field12, align 8, !dbg !112
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !112
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [61 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %field13, align 8, !dbg !112
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !112
  store i64 0, ptr %field14, align 8, !dbg !112
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !112
  store i64 1, ptr %field15, align 8, !dbg !112
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !112
  %v = alloca i64, align 8, !dbg !112
  store i64 %struct.i64, ptr %v, align 8, !dbg !112
    #dbg_declare(ptr %v, !105, !DIExpression(), !113)
  %checker16 = load ptr, ptr %checker, align 8, !dbg !112
  %v.i6417 = ptrtoint ptr %checker16 to i64, !dbg !112
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !112
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 1, !dbg !112
  %violations = load i64, ptr %field19, align 8, !dbg !112
  %call20 = call i64 @List.push(i64 %violations, i64 %struct.i64), !dbg !112
  br label %merge, !dbg !112

else:                                             ; preds = %entry
  br label %merge, !dbg !112

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call20, %then ], [ 0, %else ], !dbg !112
  %reason21 = load ptr, ptr %reason, align 8, !dbg !114
  %v.i6422 = ptrtoint ptr %reason21 to i64, !dbg !114
  %call23 = call i64 @len(i64 %v.i6422), !dbg !114
  %reason_len = alloca i64, align 8, !dbg !114
  store i64 %call23, ptr %reason_len, align 8, !dbg !114
    #dbg_declare(ptr %reason_len, !106, !DIExpression(), !115)
  %eq24 = icmp eq i64 %call23, 0, !dbg !114
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !114
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !114
  br i1 %cond26, label %then27, label %else28, !dbg !114

then27:                                           ; preds = %merge
  %struct30 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !116
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct30, i32 0, i32 0, !dbg !116
  store i64 3, ptr %field31, align 8, !dbg !116
  %line32 = load i64, ptr %line, align 8, !dbg !116
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct30, i32 0, i32 1, !dbg !116
  store i64 %line32, ptr %field33, align 8, !dbg !116
  %col34 = load i64, ptr %col, align 8, !dbg !116
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct30, i32 0, i32 2, !dbg !116
  store i64 %col34, ptr %field35, align 8, !dbg !116
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct30, i32 0, i32 3, !dbg !116
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), ptr %field36, align 8, !dbg !116
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct30, i32 0, i32 4, !dbg !116
  store i64 %call, ptr %field37, align 8, !dbg !116
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct30, i32 0, i32 5, !dbg !116
  store i64 %call, ptr %field38, align 8, !dbg !116
  %struct.i6439 = ptrtoint ptr %struct30 to i64, !dbg !116
  %v2 = alloca i64, align 8, !dbg !116
  store i64 %struct.i6439, ptr %v2, align 8, !dbg !116
    #dbg_declare(ptr %v2, !107, !DIExpression(), !117)
  %checker40 = load ptr, ptr %checker, align 8, !dbg !116
  %v.i6441 = ptrtoint ptr %checker40 to i64, !dbg !116
  %s.ptr42 = inttoptr i64 %v.i6441 to ptr, !dbg !116
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 1, !dbg !116
  %violations44 = load i64, ptr %field43, align 8, !dbg !116
  %call45 = call i64 @List.push(i64 %violations44, i64 %struct.i6439), !dbg !116
  br label %merge29, !dbg !116

else28:                                           ; preds = %merge
  br label %merge29, !dbg !116

merge29:                                          ; preds = %else28, %then27
  %ifval46 = phi i64 [ %call45, %then27 ], [ 0, %else28 ], !dbg !116
  ret void, !dbg !116
}

declare i64 @len(ptr)

define void @trust_checker_check_ffi_call(ptr %0, i64 %1, i64 %2) !dbg !118 {
entry:
  %checker = alloca ptr, align 8, !dbg !116
  store ptr %0, ptr %checker, align 8, !dbg !116
  %line = alloca i64, align 8, !dbg !116
  store i64 %1, ptr %line, align 8, !dbg !116
  %col = alloca i64, align 8, !dbg !116
  store i64 %2, ptr %col, align 8, !dbg !116
  %checker1 = load ptr, ptr %checker, align 8, !dbg !123
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !123
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !123
  %call = call i64 @trust_checker_effective_level(ptr %a.ptr), !dbg !123
  %effective = alloca i64, align 8, !dbg !123
  store i64 %call, ptr %effective, align 8, !dbg !123
    #dbg_declare(ptr %effective, !120, !DIExpression(), !124)
  %a.ptr2 = inttoptr i64 %call to ptr, !dbg !123
  %call3 = call i1 @trust_level_allows(ptr %a.ptr2, ptr inttoptr (i64 3 to ptr)), !dbg !123
  %p.nat = zext i1 %call3 to i64, !dbg !123
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !123
  %not = zext i1 %not.cmp to i64, !dbg !123
  %cond = trunc i64 %not to i1, !dbg !123
  br i1 %cond, label %then, label %else, !dbg !123

then:                                             ; preds = %entry
  %a.ptr4 = inttoptr i64 %call to ptr, !dbg !125
  %call5 = call ptr @trust_level_name(ptr %a.ptr4), !dbg !125
  %r.nat = ptrtoint ptr %call5 to i64, !dbg !125
  %eff_name = alloca i64, align 8, !dbg !125
  store i64 %r.nat, ptr %eff_name, align 8, !dbg !125
    #dbg_declare(ptr %eff_name, !121, !DIExpression(), !126)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !127
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !127
  store i64 5, ptr %field, align 8, !dbg !127
  %line6 = load i64, ptr %line, align 8, !dbg !127
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !127
  store i64 %line6, ptr %field7, align 8, !dbg !127
  %col8 = load i64, ptr %col, align 8, !dbg !127
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !127
  store i64 %col8, ptr %field9, align 8, !dbg !127
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), i64 %r.nat), !dbg !127
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !127
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !127
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !127
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !127
  store i64 %concat.i6411, ptr %field12, align 8, !dbg !127
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !127
  store i64 %call, ptr %field13, align 8, !dbg !127
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !127
  store i64 3, ptr %field14, align 8, !dbg !127
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !127
  %v = alloca i64, align 8, !dbg !127
  store i64 %struct.i64, ptr %v, align 8, !dbg !127
    #dbg_declare(ptr %v, !122, !DIExpression(), !128)
  %checker15 = load ptr, ptr %checker, align 8, !dbg !127
  %v.i6416 = ptrtoint ptr %checker15 to i64, !dbg !127
  %s.ptr = inttoptr i64 %v.i6416 to ptr, !dbg !127
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !127
  %violations = load i64, ptr %field17, align 8, !dbg !127
  %call18 = call i64 @List.push(i64 %violations, i64 %struct.i64), !dbg !127
  br label %merge, !dbg !127

else:                                             ; preds = %entry
  br label %merge, !dbg !127

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call18, %then ], [ 0, %else ], !dbg !127
  ret void, !dbg !127
}

define void @trust_checker_check_syscall(ptr %0, i64 %1, i64 %2) !dbg !129 {
entry:
  %checker = alloca ptr, align 8, !dbg !127
  store ptr %0, ptr %checker, align 8, !dbg !127
  %line = alloca i64, align 8, !dbg !127
  store i64 %1, ptr %line, align 8, !dbg !127
  %col = alloca i64, align 8, !dbg !127
  store i64 %2, ptr %col, align 8, !dbg !127
  %checker1 = load ptr, ptr %checker, align 8, !dbg !134
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !134
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !134
  %call = call i64 @trust_checker_effective_level(ptr %a.ptr), !dbg !134
  %effective = alloca i64, align 8, !dbg !134
  store i64 %call, ptr %effective, align 8, !dbg !134
    #dbg_declare(ptr %effective, !131, !DIExpression(), !135)
  %a.ptr2 = inttoptr i64 %call to ptr, !dbg !134
  %call3 = call i1 @trust_level_allows(ptr %a.ptr2, ptr inttoptr (i64 2 to ptr)), !dbg !134
  %p.nat = zext i1 %call3 to i64, !dbg !134
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !134
  %not = zext i1 %not.cmp to i64, !dbg !134
  %cond = trunc i64 %not to i1, !dbg !134
  br i1 %cond, label %then, label %else, !dbg !134

then:                                             ; preds = %entry
  %a.ptr4 = inttoptr i64 %call to ptr, !dbg !136
  %call5 = call ptr @trust_level_name(ptr %a.ptr4), !dbg !136
  %r.nat = ptrtoint ptr %call5 to i64, !dbg !136
  %eff_name = alloca i64, align 8, !dbg !136
  store i64 %r.nat, ptr %eff_name, align 8, !dbg !136
    #dbg_declare(ptr %eff_name, !132, !DIExpression(), !137)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !138
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !138
  store i64 7, ptr %field, align 8, !dbg !138
  %line6 = load i64, ptr %line, align 8, !dbg !138
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !138
  store i64 %line6, ptr %field7, align 8, !dbg !138
  %col8 = load i64, ptr %col, align 8, !dbg !138
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !138
  store i64 %col8, ptr %field9, align 8, !dbg !138
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [56 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), i64 %r.nat), !dbg !138
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !138
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !138
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !138
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !138
  store i64 %concat.i6411, ptr %field12, align 8, !dbg !138
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !138
  store i64 %call, ptr %field13, align 8, !dbg !138
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !138
  store i64 2, ptr %field14, align 8, !dbg !138
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !138
  %v = alloca i64, align 8, !dbg !138
  store i64 %struct.i64, ptr %v, align 8, !dbg !138
    #dbg_declare(ptr %v, !133, !DIExpression(), !139)
  %checker15 = load ptr, ptr %checker, align 8, !dbg !138
  %v.i6416 = ptrtoint ptr %checker15 to i64, !dbg !138
  %s.ptr = inttoptr i64 %v.i6416 to ptr, !dbg !138
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !138
  %violations = load i64, ptr %field17, align 8, !dbg !138
  %call18 = call i64 @List.push(i64 %violations, i64 %struct.i64), !dbg !138
  br label %merge, !dbg !138

else:                                             ; preds = %entry
  br label %merge, !dbg !138

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call18, %then ], [ 0, %else ], !dbg !138
  ret void, !dbg !138
}

define void @trust_checker_check_internal_op(ptr %0, i64 %1, i64 %2) !dbg !140 {
entry:
  %checker = alloca ptr, align 8, !dbg !138
  store ptr %0, ptr %checker, align 8, !dbg !138
  %line = alloca i64, align 8, !dbg !138
  store i64 %1, ptr %line, align 8, !dbg !138
  %col = alloca i64, align 8, !dbg !138
  store i64 %2, ptr %col, align 8, !dbg !138
  %checker1 = load ptr, ptr %checker, align 8, !dbg !145
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !145
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !145
  %call = call i64 @trust_checker_effective_level(ptr %a.ptr), !dbg !145
  %effective = alloca i64, align 8, !dbg !145
  store i64 %call, ptr %effective, align 8, !dbg !145
    #dbg_declare(ptr %effective, !142, !DIExpression(), !146)
  %a.ptr2 = inttoptr i64 %call to ptr, !dbg !145
  %call3 = call i1 @trust_level_allows(ptr %a.ptr2, ptr inttoptr (i64 1 to ptr)), !dbg !145
  %p.nat = zext i1 %call3 to i64, !dbg !145
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !145
  %not = zext i1 %not.cmp to i64, !dbg !145
  %cond = trunc i64 %not to i1, !dbg !145
  br i1 %cond, label %then, label %else, !dbg !145

then:                                             ; preds = %entry
  %a.ptr4 = inttoptr i64 %call to ptr, !dbg !147
  %call5 = call ptr @trust_level_name(ptr %a.ptr4), !dbg !147
  %r.nat = ptrtoint ptr %call5 to i64, !dbg !147
  %eff_name = alloca i64, align 8, !dbg !147
  store i64 %r.nat, ptr %eff_name, align 8, !dbg !147
    #dbg_declare(ptr %eff_name, !143, !DIExpression(), !148)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !149
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !149
  store i64 6, ptr %field, align 8, !dbg !149
  %line6 = load i64, ptr %line, align 8, !dbg !149
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !149
  store i64 %line6, ptr %field7, align 8, !dbg !149
  %col8 = load i64, ptr %col, align 8, !dbg !149
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !149
  store i64 %col8, ptr %field9, align 8, !dbg !149
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [61 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), i64 %r.nat), !dbg !149
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !149
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !149
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !149
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !149
  store i64 %concat.i6411, ptr %field12, align 8, !dbg !149
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !149
  store i64 %call, ptr %field13, align 8, !dbg !149
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !149
  store i64 1, ptr %field14, align 8, !dbg !149
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !149
  %v = alloca i64, align 8, !dbg !149
  store i64 %struct.i64, ptr %v, align 8, !dbg !149
    #dbg_declare(ptr %v, !144, !DIExpression(), !150)
  %checker15 = load ptr, ptr %checker, align 8, !dbg !149
  %v.i6416 = ptrtoint ptr %checker15 to i64, !dbg !149
  %s.ptr = inttoptr i64 %v.i6416 to ptr, !dbg !149
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !149
  %violations = load i64, ptr %field17, align 8, !dbg !149
  %call18 = call i64 @List.push(i64 %violations, i64 %struct.i64), !dbg !149
  br label %merge, !dbg !149

else:                                             ; preds = %entry
  br label %merge, !dbg !149

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call18, %then ], [ 0, %else ], !dbg !149
  ret void, !dbg !149
}

define i1 @trust_checker_propagates_ffi(ptr %0) !dbg !151 {
entry:
  %checker = alloca ptr, align 8, !dbg !149
  store ptr %0, ptr %checker, align 8, !dbg !149
  %checker1 = load ptr, ptr %checker, align 8, !dbg !155
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !155
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !155
  %call = call i64 @trust_checker_effective_level(ptr %a.ptr), !dbg !155
  %effective = alloca i64, align 8, !dbg !155
  store i64 %call, ptr %effective, align 8, !dbg !155
    #dbg_declare(ptr %effective, !153, !DIExpression(), !156)
  %a.ptr2 = inttoptr i64 %call to ptr, !dbg !157
  %call3 = call i64 @trust_level_rank(ptr %a.ptr2), !dbg !157
  %rank = alloca i64, align 8, !dbg !157
  store i64 %call3, ptr %rank, align 8, !dbg !157
    #dbg_declare(ptr %rank, !154, !DIExpression(), !158)
  %lt = icmp slt i64 %call3, 3, !dbg !157
  %lt.i64 = zext i1 %lt to i64, !dbg !157
  %cond = trunc i64 %lt.i64 to i1, !dbg !157
  br i1 %cond, label %then, label %else, !dbg !157

then:                                             ; preds = %entry
  ret i1 false, !dbg !159

else:                                             ; preds = %entry
  br label %merge, !dbg !159

merge:                                            ; preds = %else
  %checker4 = load ptr, ptr %checker, align 8, !dbg !159
  %v.i645 = ptrtoint ptr %checker4 to i64, !dbg !159
  %s.ptr = inttoptr i64 %v.i645 to ptr, !dbg !159
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !159
  %context = load i64, ptr %field, align 8, !dbg !159
  %s.ptr6 = inttoptr i64 %context to ptr, !dbg !159
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !159
  %module_contained = load i64, ptr %field7, align 8, !dbg !159
  %cond8 = trunc i64 %module_contained to i1, !dbg !159
  br i1 %cond8, label %then9, label %else10, !dbg !159

then9:                                            ; preds = %merge
  ret i1 false, !dbg !160

else10:                                           ; preds = %merge
  br label %merge11, !dbg !160

merge11:                                          ; preds = %else10
  ret i1 true, !dbg !161
}

define i1 @trust_checker_has_violations(ptr %0) !dbg !162 {
entry:
  %checker = alloca ptr, align 8, !dbg !161
  store ptr %0, ptr %checker, align 8, !dbg !161
  %checker1 = load ptr, ptr %checker, align 8, !dbg !166
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !166
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !166
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !166
  %violations = load i64, ptr %field, align 8, !dbg !166
  %call = call i64 @List.len(i64 %violations), !dbg !166
  %len = alloca i64, align 8, !dbg !166
  store i64 %call, ptr %len, align 8, !dbg !166
    #dbg_declare(ptr %len, !164, !DIExpression(), !167)
  %count = alloca i64, align 8, !dbg !168
  store i64 %call, ptr %count, align 8, !dbg !168
    #dbg_declare(ptr %count, !165, !DIExpression(), !169)
  %gt = icmp sgt i64 %call, 0, !dbg !168
  %gt.i64 = zext i1 %gt to i64, !dbg !168
  %cond = trunc i64 %gt.i64 to i1, !dbg !168
  br i1 %cond, label %then, label %else, !dbg !168

then:                                             ; preds = %entry
  ret i1 true, !dbg !170

else:                                             ; preds = %entry
  br label %merge, !dbg !170

merge:                                            ; preds = %else
  ret i1 false, !dbg !171
}

declare i64 @List.len(i64)

define i64 @trust_checker_violation_count(ptr %0) !dbg !172 {
entry:
  %checker = alloca ptr, align 8, !dbg !171
  store ptr %0, ptr %checker, align 8, !dbg !171
  %checker1 = load ptr, ptr %checker, align 8, !dbg !176
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !176
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !176
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !176
  %violations = load i64, ptr %field, align 8, !dbg !176
  %call = call i64 @List.len(i64 %violations), !dbg !176
  %len = alloca i64, align 8, !dbg !176
  store i64 %call, ptr %len, align 8, !dbg !176
    #dbg_declare(ptr %len, !174, !DIExpression(), !177)
  %count = alloca i64, align 8, !dbg !178
  store i64 %call, ptr %count, align 8, !dbg !178
    #dbg_declare(ptr %count, !175, !DIExpression(), !179)
  ret i64 %call, !dbg !180
}

define ptr @trust_violation_format(ptr %0) !dbg !181 {
entry:
  %violation = alloca ptr, align 8, !dbg !180
  store ptr %0, ptr %violation, align 8, !dbg !180
  %violation1 = load ptr, ptr %violation, align 8, !dbg !186
  %v.i64 = ptrtoint ptr %violation1 to i64, !dbg !186
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !186
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !186
  %kind = load i64, ptr %field, align 8, !dbg !186
  %a.ptr = inttoptr i64 %kind to ptr, !dbg !186
  %call = call ptr @trust_violation_kind_name(ptr %a.ptr), !dbg !186
  %r.nat = ptrtoint ptr %call to i64, !dbg !186
  %kind_name = alloca i64, align 8, !dbg !186
  store i64 %r.nat, ptr %kind_name, align 8, !dbg !186
    #dbg_declare(ptr %kind_name, !183, !DIExpression(), !187)
  %violation2 = load ptr, ptr %violation, align 8, !dbg !188
  %v.i643 = ptrtoint ptr %violation2 to i64, !dbg !188
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !188
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !188
  %actual_level = load i64, ptr %field5, align 8, !dbg !188
  %a.ptr6 = inttoptr i64 %actual_level to ptr, !dbg !188
  %call7 = call ptr @trust_level_name(ptr %a.ptr6), !dbg !188
  %r.nat8 = ptrtoint ptr %call7 to i64, !dbg !188
  %actual = alloca i64, align 8, !dbg !188
  store i64 %r.nat8, ptr %actual, align 8, !dbg !188
    #dbg_declare(ptr %actual, !184, !DIExpression(), !189)
  %violation9 = load ptr, ptr %violation, align 8, !dbg !190
  %v.i6410 = ptrtoint ptr %violation9 to i64, !dbg !190
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !190
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 5, !dbg !190
  %required_level = load i64, ptr %field12, align 8, !dbg !190
  %a.ptr13 = inttoptr i64 %required_level to ptr, !dbg !190
  %call14 = call ptr @trust_level_name(ptr %a.ptr13), !dbg !190
  %r.nat15 = ptrtoint ptr %call14 to i64, !dbg !190
  %required = alloca i64, align 8, !dbg !190
  store i64 %r.nat15, ptr %required, align 8, !dbg !190
    #dbg_declare(ptr %required, !185, !DIExpression(), !191)
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), i64 %r.nat), !dbg !192
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !192
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !192
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !192
  %violation18 = load ptr, ptr %violation, align 8, !dbg !192
  %field19 = call i64 @TrustViolation.__field_get_source_line(ptr %violation18), !dbg !192
  %istr = call ptr @__vela_i64_to_string(i64 %field19), !dbg !192
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !192
  %concat20 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 %istr.i64), !dbg !192
  %concat.i6421 = ptrtoint ptr %concat20 to i64, !dbg !192
  %concat22 = call ptr @__vela_string_concat(i64 %concat.i6421, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !192
  %concat.i6423 = ptrtoint ptr %concat22 to i64, !dbg !192
  %violation24 = load ptr, ptr %violation, align 8, !dbg !192
  %field25 = call i64 @TrustViolation.__field_get_source_col(ptr %violation24), !dbg !192
  %istr26 = call ptr @__vela_i64_to_string(i64 %field25), !dbg !192
  %istr.i6427 = ptrtoint ptr %istr26 to i64, !dbg !192
  %concat28 = call ptr @__vela_string_concat(i64 %concat.i6423, i64 %istr.i6427), !dbg !192
  %concat.i6429 = ptrtoint ptr %concat28 to i64, !dbg !192
  %concat30 = call ptr @__vela_string_concat(i64 %concat.i6429, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !192
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !192
  %violation32 = load ptr, ptr %violation, align 8, !dbg !192
  %field33 = call i64 @TrustViolation.__field_get_message(ptr %violation32), !dbg !192
  %concat34 = call ptr @__vela_string_concat(i64 %concat.i6431, i64 %field33), !dbg !192
  %concat.i6435 = ptrtoint ptr %concat34 to i64, !dbg !192
  %concat36 = call ptr @__vela_string_concat(i64 %concat.i6435, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !192
  %concat.i6437 = ptrtoint ptr %concat36 to i64, !dbg !192
  %concat38 = call ptr @__vela_string_concat(i64 %concat.i6437, i64 %r.nat8), !dbg !192
  %concat.i6439 = ptrtoint ptr %concat38 to i64, !dbg !192
  %concat40 = call ptr @__vela_string_concat(i64 %concat.i6439, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !192
  %concat.i6441 = ptrtoint ptr %concat40 to i64, !dbg !192
  %concat42 = call ptr @__vela_string_concat(i64 %concat.i6441, i64 %r.nat15), !dbg !192
  %concat.i6443 = ptrtoint ptr %concat42 to i64, !dbg !192
  %concat44 = call ptr @__vela_string_concat(i64 %concat.i6443, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !192
  %concat.i6445 = ptrtoint ptr %concat44 to i64, !dbg !192
  %ret.ptr = inttoptr i64 %concat.i6445 to ptr, !dbg !192
  ret ptr %ret.ptr, !dbg !192
}

declare ptr @__vela_i64_to_string(i64)

define ptr @trust_checker_format_summary(ptr %0) !dbg !193 {
entry:
  %checker = alloca ptr, align 8, !dbg !192
  store ptr %0, ptr %checker, align 8, !dbg !192
  %checker1 = load ptr, ptr %checker, align 8, !dbg !198
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !198
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !198
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !198
  %violations = load i64, ptr %field, align 8, !dbg !198
  %call = call i64 @List.len(i64 %violations), !dbg !198
  %v_count = alloca i64, align 8, !dbg !198
  store i64 %call, ptr %v_count, align 8, !dbg !198
    #dbg_declare(ptr %v_count, !195, !DIExpression(), !199)
  %checker2 = load ptr, ptr %checker, align 8, !dbg !200
  %v.i643 = ptrtoint ptr %checker2 to i64, !dbg !200
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !200
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !200
  %warnings = load i64, ptr %field5, align 8, !dbg !200
  %call6 = call i64 @List.len(i64 %warnings), !dbg !200
  %w_count = alloca i64, align 8, !dbg !200
  store i64 %call6, ptr %w_count, align 8, !dbg !200
    #dbg_declare(ptr %w_count, !196, !DIExpression(), !201)
  %checker7 = load ptr, ptr %checker, align 8, !dbg !202
  %v.i648 = ptrtoint ptr %checker7 to i64, !dbg !202
  %a.ptr = inttoptr i64 %v.i648 to ptr, !dbg !202
  %call9 = call i64 @trust_checker_effective_level(ptr %a.ptr), !dbg !202
  %a.ptr10 = inttoptr i64 %call9 to ptr, !dbg !202
  %call11 = call ptr @trust_level_name(ptr %a.ptr10), !dbg !202
  %r.nat = ptrtoint ptr %call11 to i64, !dbg !202
  %eff = alloca i64, align 8, !dbg !202
  store i64 %r.nat, ptr %eff, align 8, !dbg !202
    #dbg_declare(ptr %eff, !197, !DIExpression(), !203)
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), i64 %r.nat), !dbg !204
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !204
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !204
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !204
  %istr = call ptr @__vela_i64_to_string(i64 %call), !dbg !204
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !204
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i6413, i64 %istr.i64), !dbg !204
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !204
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !204
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !204
  %istr18 = call ptr @__vela_i64_to_string(i64 %call6), !dbg !204
  %istr.i6419 = ptrtoint ptr %istr18 to i64, !dbg !204
  %concat20 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 %istr.i6419), !dbg !204
  %concat.i6421 = ptrtoint ptr %concat20 to i64, !dbg !204
  %concat22 = call ptr @__vela_string_concat(i64 %concat.i6421, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !204
  %concat.i6423 = ptrtoint ptr %concat22 to i64, !dbg !204
  %ret.ptr = inttoptr i64 %concat.i6423 to ptr, !dbg !204
  ret ptr %ret.ptr, !dbg !204
}

define ptr @new_trust_check_result_ok() !dbg !205 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !206
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !206
  store i64 1, ptr %field, align 8, !dbg !206
  %call = call i64 @List.new(), !dbg !206
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !206
  store i64 %call, ptr %field1, align 8, !dbg !206
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !206
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !206
  ret ptr %ret.ptr, !dbg !206
}

define ptr @new_trust_check_result_err(ptr %0) !dbg !207 {
entry:
  %violations = alloca i64, align 8, !dbg !206
  store ptr %0, ptr %violations, align 8, !dbg !206
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !208
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !208
  store i64 0, ptr %field, align 8, !dbg !208
  %violations1 = load i64, ptr %violations, align 8, !dbg !208
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !208
  store i64 %violations1, ptr %field2, align 8, !dbg !208
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !208
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !208
  ret ptr %ret.ptr, !dbg !208
}

define ptr @trust_checker_get_result(ptr %0) !dbg !209 {
entry:
  %checker = alloca ptr, align 8, !dbg !208
  store ptr %0, ptr %checker, align 8, !dbg !208
  %checker1 = load ptr, ptr %checker, align 8, !dbg !213
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !213
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !213
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !213
  %violations = load i64, ptr %field, align 8, !dbg !213
  %call = call i64 @List.len(i64 %violations), !dbg !213
  %len = alloca i64, align 8, !dbg !213
  store i64 %call, ptr %len, align 8, !dbg !213
    #dbg_declare(ptr %len, !211, !DIExpression(), !214)
  %count = alloca i64, align 8, !dbg !215
  store i64 %call, ptr %count, align 8, !dbg !215
    #dbg_declare(ptr %count, !212, !DIExpression(), !216)
  %eq = icmp eq i64 %call, 0, !dbg !215
  %eq.i64 = zext i1 %eq to i64, !dbg !215
  %cond = trunc i64 %eq.i64 to i1, !dbg !215
  br i1 %cond, label %then, label %else, !dbg !215

then:                                             ; preds = %entry
  %call2 = call ptr @new_trust_check_result_ok(), !dbg !217
  %r.nat = ptrtoint ptr %call2 to i64, !dbg !217
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !217
  ret ptr %ret.ptr, !dbg !217

else:                                             ; preds = %entry
  br label %merge, !dbg !217

merge:                                            ; preds = %else
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !218
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !218
  store i64 0, ptr %field3, align 8, !dbg !218
  %checker4 = load ptr, ptr %checker, align 8, !dbg !218
  %v.i645 = ptrtoint ptr %checker4 to i64, !dbg !218
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !218
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !218
  %violations8 = load i64, ptr %field7, align 8, !dbg !218
  %field9 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !218
  store i64 %violations8, ptr %field9, align 8, !dbg !218
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !218
  %ret.ptr10 = inttoptr i64 %struct.i64 to ptr, !dbg !218
  ret ptr %ret.ptr10, !dbg !218
}

define i1 @trust_check_result_is_valid(ptr %0) !dbg !219 {
entry:
  %result = alloca ptr, align 8, !dbg !218
  store ptr %0, ptr %result, align 8, !dbg !218
  %result1 = load ptr, ptr %result, align 8, !dbg !220
  %v.i64 = ptrtoint ptr %result1 to i64, !dbg !220
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !220
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !220
  %is_valid = load i64, ptr %field, align 8, !dbg !220
  %r.i1 = trunc i64 %is_valid to i1, !dbg !220
  ret i1 %r.i1, !dbg !220
}

define i64 @trust_check_result_violation_count(ptr %0) !dbg !221 {
entry:
  %result = alloca ptr, align 8, !dbg !220
  store ptr %0, ptr %result, align 8, !dbg !220
  %result1 = load ptr, ptr %result, align 8, !dbg !225
  %v.i64 = ptrtoint ptr %result1 to i64, !dbg !225
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !225
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !225
  %violations = load i64, ptr %field, align 8, !dbg !225
  %call = call i64 @List.len(i64 %violations), !dbg !225
  %len = alloca i64, align 8, !dbg !225
  store i64 %call, ptr %len, align 8, !dbg !225
    #dbg_declare(ptr %len, !223, !DIExpression(), !226)
  %count = alloca i64, align 8, !dbg !227
  store i64 %call, ptr %count, align 8, !dbg !227
    #dbg_declare(ptr %count, !224, !DIExpression(), !228)
  ret i64 %call, !dbg !229
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/trust.vl", directory: ".")
!2 = distinct !DISubprogram(name: "trust_level_name", linkageName: "trust_level_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 107, column: 29, scope: !2)
!6 = !DILocation(line: 104, column: 30, scope: !2)
!7 = !DILocation(line: 105, column: 34, scope: !2)
!8 = !DILocation(line: 106, column: 33, scope: !2)
!9 = distinct !DISubprogram(name: "trust_level_rank", linkageName: "trust_level_rank", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!10 = !DILocation(line: 118, column: 29, scope: !9)
!11 = !DILocation(line: 115, column: 30, scope: !9)
!12 = !DILocation(line: 116, column: 34, scope: !9)
!13 = !DILocation(line: 117, column: 33, scope: !9)
!14 = distinct !DISubprogram(name: "trust_level_from_name", linkageName: "trust_level_from_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 126, column: 9, scope: !14)
!16 = !DILocation(line: 129, column: 9, scope: !14)
!17 = !DILocation(line: 132, column: 9, scope: !14)
!18 = !DILocation(line: 135, column: 9, scope: !14)
!19 = !DILocation(line: 137, column: 5, scope: !14)
!20 = distinct !DISubprogram(name: "trust_level_allows", linkageName: "trust_level_allows", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !21)
!21 = !{!22, !24}
!22 = !DILocalVariable(name: "ctx_rank", scope: !20, file: !1, line: 143, type: !23)
!23 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!24 = !DILocalVariable(name: "req_rank", scope: !20, file: !1, line: 144, type: !23)
!25 = !DILocation(line: 143, column: 5, scope: !20)
!26 = !DILocation(line: 143, scope: !20)
!27 = !DILocation(line: 144, column: 5, scope: !20)
!28 = !DILocation(line: 144, scope: !20)
!29 = !DILocation(line: 146, column: 9, scope: !20)
!30 = !DILocation(line: 148, column: 5, scope: !20)
!31 = distinct !DISubprogram(name: "trust_violation_kind_name", linkageName: "trust_violation_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = !DILocation(line: 166, column: 51, scope: !31)
!33 = !DILocation(line: 159, column: 52, scope: !31)
!34 = !DILocation(line: 160, column: 52, scope: !31)
!35 = !DILocation(line: 161, column: 47, scope: !31)
!36 = !DILocation(line: 162, column: 45, scope: !31)
!37 = !DILocation(line: 163, column: 57, scope: !31)
!38 = !DILocation(line: 164, column: 54, scope: !31)
!39 = !DILocation(line: 165, column: 52, scope: !31)
!40 = distinct !DISubprogram(name: "new_trust_context", linkageName: "new_trust_context", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 177, column: 5, scope: !40)
!42 = distinct !DISubprogram(name: "new_trust_checker", linkageName: "new_trust_checker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 191, column: 5, scope: !42)
!44 = distinct !DISubprogram(name: "trust_checker_set_module", linkageName: "trust_checker_set_module", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 206, column: 21, scope: !44)
!46 = distinct !DISubprogram(name: "trust_checker_enter_function", linkageName: "trust_checker_enter_function", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 220, column: 21, scope: !46)
!48 = distinct !DISubprogram(name: "trust_checker_exit_function", linkageName: "trust_checker_exit_function", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = !DILocation(line: 234, column: 21, scope: !48)
!50 = distinct !DISubprogram(name: "trust_checker_enter_unsafe", linkageName: "trust_checker_enter_unsafe", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = !DILocation(line: 254, column: 30, scope: !50)
!52 = !DILocation(line: 255, column: 28, scope: !50)
!53 = !DILocation(line: 256, column: 25, scope: !50)
!54 = !DILocation(line: 257, column: 26, scope: !50)
!55 = !DILocation(line: 258, column: 21, scope: !50)
!56 = distinct !DISubprogram(name: "trust_checker_exit_unsafe", linkageName: "trust_checker_exit_unsafe", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!57 = !DILocation(line: 273, column: 9, scope: !56)
!58 = !DILocation(line: 275, column: 26, scope: !56)
!59 = !DILocation(line: 277, column: 25, scope: !56)
!60 = !DILocation(line: 286, column: 34, scope: !56)
!61 = !DILocation(line: 287, column: 32, scope: !56)
!62 = !DILocation(line: 288, column: 29, scope: !56)
!63 = !DILocation(line: 289, column: 9, scope: !56)
!64 = !DILocation(line: 291, column: 21, scope: !56)
!65 = distinct !DISubprogram(name: "effective_level_of_context", linkageName: "effective_level_of_context", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !66)
!66 = !{!67, !68, !69, !70, !71}
!67 = !DILocalVariable(name: "best", scope: !65, file: !1, line: 310, type: !23)
!68 = !DILocalVariable(name: "fn_rank", scope: !65, file: !1, line: 311, type: !23)
!69 = !DILocalVariable(name: "best_rank", scope: !65, file: !1, line: 312, type: !23)
!70 = !DILocalVariable(name: "blk_rank", scope: !65, file: !1, line: 316, type: !23)
!71 = !DILocalVariable(name: "best_rank2", scope: !65, file: !1, line: 317, type: !23)
!72 = !DILocation(line: 310, column: 5, scope: !65)
!73 = !DILocation(line: 310, scope: !65)
!74 = !DILocation(line: 311, column: 5, scope: !65)
!75 = !DILocation(line: 311, scope: !65)
!76 = !DILocation(line: 312, column: 5, scope: !65)
!77 = !DILocation(line: 312, scope: !65)
!78 = !DILocation(line: 314, column: 14, scope: !65)
!79 = !DILocation(line: 316, column: 5, scope: !65)
!80 = !DILocation(line: 316, scope: !65)
!81 = !DILocation(line: 317, column: 5, scope: !65)
!82 = !DILocation(line: 317, scope: !65)
!83 = !DILocation(line: 319, column: 14, scope: !65)
!84 = !DILocation(line: 321, column: 5, scope: !65)
!85 = distinct !DISubprogram(name: "trust_checker_effective_level", linkageName: "trust_checker_effective_level", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!86 = !DILocation(line: 327, column: 5, scope: !85)
!87 = distinct !DISubprogram(name: "trust_checker_check_call", linkageName: "trust_checker_check_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !88)
!88 = !{!89, !90, !91, !92}
!89 = !DILocalVariable(name: "effective", scope: !87, file: !1, line: 338, type: !23)
!90 = !DILocalVariable(name: "eff_name", scope: !87, file: !1, line: 340, type: !23)
!91 = !DILocalVariable(name: "req_name", scope: !87, file: !1, line: 341, type: !23)
!92 = !DILocalVariable(name: "v", scope: !87, file: !1, line: 342, type: !23)
!93 = !DILocation(line: 338, column: 5, scope: !87)
!94 = !DILocation(line: 338, scope: !87)
!95 = !DILocation(line: 340, column: 9, scope: !87)
!96 = !DILocation(line: 340, scope: !87)
!97 = !DILocation(line: 341, column: 9, scope: !87)
!98 = !DILocation(line: 341, scope: !87)
!99 = !DILocation(line: 342, column: 9, scope: !87)
!100 = !DILocation(line: 342, scope: !87)
!101 = distinct !DISubprogram(name: "trust_checker_check_unsafe_block", linkageName: "trust_checker_check_unsafe_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !102)
!102 = !{!103, !104, !105, !106, !107}
!103 = !DILocalVariable(name: "effective", scope: !101, file: !1, line: 358, type: !23)
!104 = !DILocalVariable(name: "block_rank", scope: !101, file: !1, line: 359, type: !23)
!105 = !DILocalVariable(name: "v", scope: !101, file: !1, line: 361, type: !23)
!106 = !DILocalVariable(name: "reason_len", scope: !101, file: !1, line: 371, type: !23)
!107 = !DILocalVariable(name: "v2", scope: !101, file: !1, line: 373, type: !23)
!108 = !DILocation(line: 358, column: 5, scope: !101)
!109 = !DILocation(line: 358, scope: !101)
!110 = !DILocation(line: 359, column: 5, scope: !101)
!111 = !DILocation(line: 359, scope: !101)
!112 = !DILocation(line: 361, column: 9, scope: !101)
!113 = !DILocation(line: 361, scope: !101)
!114 = !DILocation(line: 371, column: 5, scope: !101)
!115 = !DILocation(line: 371, scope: !101)
!116 = !DILocation(line: 373, column: 9, scope: !101)
!117 = !DILocation(line: 373, scope: !101)
!118 = distinct !DISubprogram(name: "trust_checker_check_ffi_call", linkageName: "trust_checker_check_ffi_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !119)
!119 = !{!120, !121, !122}
!120 = !DILocalVariable(name: "effective", scope: !118, file: !1, line: 389, type: !23)
!121 = !DILocalVariable(name: "eff_name", scope: !118, file: !1, line: 391, type: !23)
!122 = !DILocalVariable(name: "v", scope: !118, file: !1, line: 392, type: !23)
!123 = !DILocation(line: 389, column: 5, scope: !118)
!124 = !DILocation(line: 389, scope: !118)
!125 = !DILocation(line: 391, column: 9, scope: !118)
!126 = !DILocation(line: 391, scope: !118)
!127 = !DILocation(line: 392, column: 9, scope: !118)
!128 = !DILocation(line: 392, scope: !118)
!129 = distinct !DISubprogram(name: "trust_checker_check_syscall", linkageName: "trust_checker_check_syscall", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !130)
!130 = !{!131, !132, !133}
!131 = !DILocalVariable(name: "effective", scope: !129, file: !1, line: 407, type: !23)
!132 = !DILocalVariable(name: "eff_name", scope: !129, file: !1, line: 409, type: !23)
!133 = !DILocalVariable(name: "v", scope: !129, file: !1, line: 410, type: !23)
!134 = !DILocation(line: 407, column: 5, scope: !129)
!135 = !DILocation(line: 407, scope: !129)
!136 = !DILocation(line: 409, column: 9, scope: !129)
!137 = !DILocation(line: 409, scope: !129)
!138 = !DILocation(line: 410, column: 9, scope: !129)
!139 = !DILocation(line: 410, scope: !129)
!140 = distinct !DISubprogram(name: "trust_checker_check_internal_op", linkageName: "trust_checker_check_internal_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !141)
!141 = !{!142, !143, !144}
!142 = !DILocalVariable(name: "effective", scope: !140, file: !1, line: 426, type: !23)
!143 = !DILocalVariable(name: "eff_name", scope: !140, file: !1, line: 428, type: !23)
!144 = !DILocalVariable(name: "v", scope: !140, file: !1, line: 429, type: !23)
!145 = !DILocation(line: 426, column: 5, scope: !140)
!146 = !DILocation(line: 426, scope: !140)
!147 = !DILocation(line: 428, column: 9, scope: !140)
!148 = !DILocation(line: 428, scope: !140)
!149 = !DILocation(line: 429, column: 9, scope: !140)
!150 = !DILocation(line: 429, scope: !140)
!151 = distinct !DISubprogram(name: "trust_checker_propagates_ffi", linkageName: "trust_checker_propagates_ffi", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !152)
!152 = !{!153, !154}
!153 = !DILocalVariable(name: "effective", scope: !151, file: !1, line: 449, type: !23)
!154 = !DILocalVariable(name: "rank", scope: !151, file: !1, line: 450, type: !23)
!155 = !DILocation(line: 449, column: 5, scope: !151)
!156 = !DILocation(line: 449, scope: !151)
!157 = !DILocation(line: 450, column: 5, scope: !151)
!158 = !DILocation(line: 450, scope: !151)
!159 = !DILocation(line: 452, column: 9, scope: !151)
!160 = !DILocation(line: 455, column: 9, scope: !151)
!161 = !DILocation(line: 457, column: 5, scope: !151)
!162 = distinct !DISubprogram(name: "trust_checker_has_violations", linkageName: "trust_checker_has_violations", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !163)
!163 = !{!164, !165}
!164 = !DILocalVariable(name: "len", scope: !162, file: !1, line: 462, type: !23)
!165 = !DILocalVariable(name: "count", scope: !162, file: !1, line: 463, type: !23)
!166 = !DILocation(line: 462, column: 5, scope: !162)
!167 = !DILocation(line: 462, scope: !162)
!168 = !DILocation(line: 463, column: 5, scope: !162)
!169 = !DILocation(line: 463, scope: !162)
!170 = !DILocation(line: 465, column: 9, scope: !162)
!171 = !DILocation(line: 467, column: 5, scope: !162)
!172 = distinct !DISubprogram(name: "trust_checker_violation_count", linkageName: "trust_checker_violation_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !173)
!173 = !{!174, !175}
!174 = !DILocalVariable(name: "len", scope: !172, file: !1, line: 472, type: !23)
!175 = !DILocalVariable(name: "count", scope: !172, file: !1, line: 473, type: !23)
!176 = !DILocation(line: 472, column: 5, scope: !172)
!177 = !DILocation(line: 472, scope: !172)
!178 = !DILocation(line: 473, column: 5, scope: !172)
!179 = !DILocation(line: 473, scope: !172)
!180 = !DILocation(line: 474, column: 5, scope: !172)
!181 = distinct !DISubprogram(name: "trust_violation_format", linkageName: "trust_violation_format", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !182)
!182 = !{!183, !184, !185}
!183 = !DILocalVariable(name: "kind_name", scope: !181, file: !1, line: 484, type: !23)
!184 = !DILocalVariable(name: "actual", scope: !181, file: !1, line: 485, type: !23)
!185 = !DILocalVariable(name: "required", scope: !181, file: !1, line: 486, type: !23)
!186 = !DILocation(line: 484, column: 5, scope: !181)
!187 = !DILocation(line: 484, scope: !181)
!188 = !DILocation(line: 485, column: 5, scope: !181)
!189 = !DILocation(line: 485, scope: !181)
!190 = !DILocation(line: 486, column: 5, scope: !181)
!191 = !DILocation(line: 486, scope: !181)
!192 = !DILocation(line: 487, column: 5, scope: !181)
!193 = distinct !DISubprogram(name: "trust_checker_format_summary", linkageName: "trust_checker_format_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !194)
!194 = !{!195, !196, !197}
!195 = !DILocalVariable(name: "v_count", scope: !193, file: !1, line: 493, type: !23)
!196 = !DILocalVariable(name: "w_count", scope: !193, file: !1, line: 494, type: !23)
!197 = !DILocalVariable(name: "eff", scope: !193, file: !1, line: 495, type: !23)
!198 = !DILocation(line: 493, column: 5, scope: !193)
!199 = !DILocation(line: 493, scope: !193)
!200 = !DILocation(line: 494, column: 5, scope: !193)
!201 = !DILocation(line: 494, scope: !193)
!202 = !DILocation(line: 495, column: 5, scope: !193)
!203 = !DILocation(line: 495, scope: !193)
!204 = !DILocation(line: 496, column: 5, scope: !193)
!205 = distinct !DISubprogram(name: "new_trust_check_result_ok", linkageName: "new_trust_check_result_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!206 = !DILocation(line: 506, column: 5, scope: !205)
!207 = distinct !DISubprogram(name: "new_trust_check_result_err", linkageName: "new_trust_check_result_err", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!208 = !DILocation(line: 515, column: 5, scope: !207)
!209 = distinct !DISubprogram(name: "trust_checker_get_result", linkageName: "trust_checker_get_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !210)
!210 = !{!211, !212}
!211 = !DILocalVariable(name: "len", scope: !209, file: !1, line: 524, type: !23)
!212 = !DILocalVariable(name: "count", scope: !209, file: !1, line: 525, type: !23)
!213 = !DILocation(line: 524, column: 5, scope: !209)
!214 = !DILocation(line: 524, scope: !209)
!215 = !DILocation(line: 525, column: 5, scope: !209)
!216 = !DILocation(line: 525, scope: !209)
!217 = !DILocation(line: 527, column: 9, scope: !209)
!218 = !DILocation(line: 529, column: 5, scope: !209)
!219 = distinct !DISubprogram(name: "trust_check_result_is_valid", linkageName: "trust_check_result_is_valid", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!220 = !DILocation(line: 538, column: 5, scope: !219)
!221 = distinct !DISubprogram(name: "trust_check_result_violation_count", linkageName: "trust_check_result_violation_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !222)
!222 = !{!223, !224}
!223 = !DILocalVariable(name: "len", scope: !221, file: !1, line: 544, type: !23)
!224 = !DILocalVariable(name: "count", scope: !221, file: !1, line: 545, type: !23)
!225 = !DILocation(line: 544, column: 5, scope: !221)
!226 = !DILocation(line: 544, scope: !221)
!227 = !DILocation(line: 545, column: 5, scope: !221)
!228 = !DILocation(line: 545, scope: !221)
!229 = !DILocation(line: 546, column: 5, scope: !221)
