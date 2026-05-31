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

define i64 @TrustViolation.__field_get_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @TrustViolation.__field_set_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustViolation.__field_get_source_line(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %source_line = load i64, ptr %f.ptr, align 8
  ret i64 %source_line
}

define i64 @TrustViolation.__field_set_source_line(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustViolation.__field_get_source_col(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %source_col = load i64, ptr %f.ptr, align 8
  ret i64 %source_col
}

define i64 @TrustViolation.__field_set_source_col(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustViolation.__field_get_message(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %message = load i64, ptr %f.ptr, align 8
  ret i64 %message
}

define i64 @TrustViolation.__field_set_message(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustViolation.__field_get_actual_level(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %actual_level = load i64, ptr %f.ptr, align 8
  ret i64 %actual_level
}

define i64 @TrustViolation.__field_set_actual_level(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustViolation.__field_get_required_level(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %required_level = load i64, ptr %f.ptr, align 8
  ret i64 %required_level
}

define i64 @TrustViolation.__field_set_required_level(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustContext.__field_get_module_level(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %module_level = load i64, ptr %f.ptr, align 8
  ret i64 %module_level
}

define i64 @TrustContext.__field_set_module_level(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustContext.__field_get_module_contained(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %module_contained = load i64, ptr %f.ptr, align 8
  ret i64 %module_contained
}

define i64 @TrustContext.__field_set_module_contained(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustContext.__field_get_function_level(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %function_level = load i64, ptr %f.ptr, align 8
  ret i64 %function_level
}

define i64 @TrustContext.__field_set_function_level(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustContext.__field_get_has_function_trust(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %has_function_trust = load i64, ptr %f.ptr, align 8
  ret i64 %has_function_trust
}

define i64 @TrustContext.__field_set_has_function_trust(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustContext.__field_get_block_level(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %block_level = load i64, ptr %f.ptr, align 8
  ret i64 %block_level
}

define i64 @TrustContext.__field_set_block_level(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustContext.__field_get_in_unsafe_block(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %in_unsafe_block = load i64, ptr %f.ptr, align 8
  ret i64 %in_unsafe_block
}

define i64 @TrustContext.__field_set_in_unsafe_block(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustContext.__field_get_reason(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %reason = load i64, ptr %f.ptr, align 8
  ret i64 %reason
}

define i64 @TrustContext.__field_set_reason(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustCheckResult.__field_get_is_valid(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %is_valid = load i64, ptr %f.ptr, align 8
  ret i64 %is_valid
}

define i64 @TrustCheckResult.__field_set_is_valid(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustCheckResult.__field_get_violations(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %violations = load i64, ptr %f.ptr, align 8
  ret i64 %violations
}

define i64 @TrustCheckResult.__field_set_violations(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustChecker.__field_get_context(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %context = load i64, ptr %f.ptr, align 8
  ret i64 %context
}

define i64 @TrustChecker.__field_set_context(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustChecker.__field_get_violations(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %violations = load i64, ptr %f.ptr, align 8
  ret i64 %violations
}

define i64 @TrustChecker.__field_set_violations(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustChecker.__field_get_warnings(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %warnings = load i64, ptr %f.ptr, align 8
  ret i64 %warnings
}

define i64 @TrustChecker.__field_set_warnings(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustChecker.__field_get_prev_block_level(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %prev_block_level = load i64, ptr %f.ptr, align 8
  ret i64 %prev_block_level
}

define i64 @TrustChecker.__field_set_prev_block_level(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustChecker.__field_get_prev_in_unsafe(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %prev_in_unsafe = load i64, ptr %f.ptr, align 8
  ret i64 %prev_in_unsafe
}

define i64 @TrustChecker.__field_set_prev_in_unsafe(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustChecker.__field_get_prev_reason(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %prev_reason = load i64, ptr %f.ptr, align 8
  ret i64 %prev_reason
}

define i64 @TrustChecker.__field_set_prev_reason(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustChecker.__field_get_unsafe_depth(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %unsafe_depth = load i64, ptr %f.ptr, align 8
  ret i64 %unsafe_depth
}

define i64 @TrustChecker.__field_set_unsafe_depth(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @trust_level_name(i64 %0) !dbg !2 {
entry:
  %level = alloca i64, align 8
  store i64 %0, ptr %level, align 8
  %level1 = load i64, ptr %level, align 8, !tbaa !5
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %level1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !9
  ret i64 %match.val, !dbg !9

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !10

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !10
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !10

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !11

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !11
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !11

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !12

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !12
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !12

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !9
}

define i64 @trust_level_rank(i64 %0) !dbg !13 {
entry:
  %level = alloca i64, align 8, !dbg !9
  store i64 %0, ptr %level, align 8, !dbg !9
  %level1 = load i64, ptr %level, align 8, !dbg !9, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !9
  store i64 0, ptr %match.res, align 8, !dbg !9
  %tag = and i64 %level1, 255, !dbg !9
  %match.cmp = icmp eq i64 %tag, 0, !dbg !9
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !9

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !14
  ret i64 %match.val, !dbg !14

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !15

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !15
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !15

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !16

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !16
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !16

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !17

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !17
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !17

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !14
}

define i64 @trust_level_from_name(i64 %0) !dbg !18 {
entry:
  %name = alloca i64, align 8, !dbg !14
  store i64 %0, ptr %name, align 8, !dbg !14
  %name1 = load i64, ptr %name, align 8, !dbg !14, !tbaa !5
  %streq = call i64 @str_eq(i64 %name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !14
  %cond = trunc i64 %streq to i1, !dbg !14
  br i1 %cond, label %then, label %else, !dbg !14

then:                                             ; preds = %entry
  ret i64 1, !dbg !19

else:                                             ; preds = %entry
  br label %merge, !dbg !19

merge:                                            ; preds = %else
  %name2 = load i64, ptr %name, align 8, !dbg !19, !tbaa !5
  %streq3 = call i64 @str_eq(i64 %name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !19
  %cond4 = trunc i64 %streq3 to i1, !dbg !19
  br i1 %cond4, label %then5, label %else6, !dbg !19

then5:                                            ; preds = %merge
  ret i64 2, !dbg !20

else6:                                            ; preds = %merge
  br label %merge7, !dbg !20

merge7:                                           ; preds = %else6
  %name8 = load i64, ptr %name, align 8, !dbg !20, !tbaa !5
  %streq9 = call i64 @str_eq(i64 %name8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !20
  %cond10 = trunc i64 %streq9 to i1, !dbg !20
  br i1 %cond10, label %then11, label %else12, !dbg !20

then11:                                           ; preds = %merge7
  ret i64 3, !dbg !21

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !21

merge13:                                          ; preds = %else12
  %name14 = load i64, ptr %name, align 8, !dbg !21, !tbaa !5
  %streq15 = call i64 @str_eq(i64 %name14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !21
  %cond16 = trunc i64 %streq15 to i1, !dbg !21
  br i1 %cond16, label %then17, label %else18, !dbg !21

then17:                                           ; preds = %merge13
  ret i64 0, !dbg !22

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !22

merge19:                                          ; preds = %else18
  ret i64 0, !dbg !23
}

declare i64 @str_eq(i64, i64)

define i64 @trust_level_allows(i64 %0, i64 %1) !dbg !24 {
entry:
  %context_level = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %context_level, align 8, !dbg !23
  %required_level = alloca i64, align 8, !dbg !23
  store i64 %1, ptr %required_level, align 8, !dbg !23
  %context_level1 = load i64, ptr %context_level, align 8, !dbg !29, !tbaa !5
  %call = call i64 @trust_level_rank(i64 %context_level1), !dbg !29
  %ctx_rank = alloca i64, align 8, !dbg !29
  store i64 %call, ptr %ctx_rank, align 8, !dbg !29
    #dbg_declare(ptr %ctx_rank, !26, !DIExpression(), !30)
  %required_level2 = load i64, ptr %required_level, align 8, !dbg !31, !tbaa !5
  %call3 = call i64 @trust_level_rank(i64 %required_level2), !dbg !31
  %req_rank = alloca i64, align 8, !dbg !31
  store i64 %call3, ptr %req_rank, align 8, !dbg !31
    #dbg_declare(ptr %req_rank, !28, !DIExpression(), !32)
  %ge = icmp sge i64 %call, %call3, !dbg !31
  %ge.i64 = zext i1 %ge to i64, !dbg !31
  %cond = trunc i64 %ge.i64 to i1, !dbg !31
  br i1 %cond, label %then, label %else, !dbg !31

then:                                             ; preds = %entry
  ret i64 1, !dbg !33

else:                                             ; preds = %entry
  br label %merge, !dbg !33

merge:                                            ; preds = %else
  ret i64 0, !dbg !34
}

define i64 @trust_violation_kind_name(i64 %0) !dbg !35 {
entry:
  %kind = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %kind, align 8, !dbg !34
  %kind1 = load i64, ptr %kind, align 8, !dbg !34, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !34
  store i64 0, ptr %match.res, align 8, !dbg !34
  %tag = and i64 %kind1, 255, !dbg !34
  %match.cmp = icmp eq i64 %tag, 0, !dbg !34
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !34

match.end:                                        ; preds = %match.next19
  %match.val = load i64, ptr %match.res, align 8, !dbg !36
  ret i64 %match.val, !dbg !36

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !37

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !37
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !37

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !38

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !38
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !38

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !39

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !39
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !39

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !40

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !40
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !40

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !41

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !41
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !41

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !42

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !42
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !42

match.arm17:                                      ; preds = %match.next16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !43

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !43
  br i1 %match.cmp21, label %match.arm20, label %match.end, !dbg !43

match.arm20:                                      ; preds = %match.next19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !36
}

define i64 @new_trust_context() !dbg !44 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !45
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !45
  store i64 0, ptr %field, align 8, !dbg !45
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !45
  store i64 0, ptr %field1, align 8, !dbg !45
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !45
  store i64 0, ptr %field2, align 8, !dbg !45
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !45
  store i64 0, ptr %field3, align 8, !dbg !45
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !45
  store i64 0, ptr %field4, align 8, !dbg !45
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !45
  store i64 0, ptr %field5, align 8, !dbg !45
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !45
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !45
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !45
  ret i64 %struct.i64, !dbg !45
}

declare noalias ptr @malloc(i32)

define i64 @new_trust_checker() !dbg !46 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !47
  %call = call i64 @new_trust_context(), !dbg !47
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !47
  store i64 %call, ptr %field, align 8, !dbg !47
  %call1 = call i64 @List.new(), !dbg !47
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !47
  store i64 %call1, ptr %field2, align 8, !dbg !47
  %call3 = call i64 @List.new(), !dbg !47
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !47
  store i64 %call3, ptr %field4, align 8, !dbg !47
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !47
  store i64 0, ptr %field5, align 8, !dbg !47
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !47
  store i64 0, ptr %field6, align 8, !dbg !47
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !47
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %field7, align 8, !dbg !47
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !47
  store i64 0, ptr %field8, align 8, !dbg !47
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !47
  ret i64 %struct.i64, !dbg !47
}

declare i64 @List.new()

define i64 @trust_checker_set_module(i64 %0, i64 %1, i64 %2) !dbg !48 {
entry:
  %checker = alloca i64, align 8, !dbg !47
  store i64 %0, ptr %checker, align 8, !dbg !47
  %level = alloca i64, align 8, !dbg !47
  store i64 %1, ptr %level, align 8, !dbg !47
  %contained = alloca i64, align 8, !dbg !47
  store i64 %2, ptr %contained, align 8, !dbg !47
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !49
  %level1 = load i64, ptr %level, align 8, !dbg !49, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !49
  store i64 %level1, ptr %field, align 8, !dbg !49
  %contained2 = load i64, ptr %contained, align 8, !dbg !49, !tbaa !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !49
  store i64 %contained2, ptr %field3, align 8, !dbg !49
  %checker4 = load i64, ptr %checker, align 8, !dbg !49, !tbaa !5
  %s.ptr = inttoptr i64 %checker4 to ptr, !dbg !49
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !49
  %context = load i64, ptr %field5, align 8, !dbg !49
  %s.ptr6 = inttoptr i64 %context to ptr, !dbg !49
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !49
  %function_level = load i64, ptr %field7, align 8, !dbg !49
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !49
  store i64 %function_level, ptr %field8, align 8, !dbg !49
  %checker9 = load i64, ptr %checker, align 8, !dbg !49, !tbaa !5
  %s.ptr10 = inttoptr i64 %checker9 to ptr, !dbg !49
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !49
  %context12 = load i64, ptr %field11, align 8, !dbg !49
  %s.ptr13 = inttoptr i64 %context12 to ptr, !dbg !49
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 3, !dbg !49
  %has_function_trust = load i64, ptr %field14, align 8, !dbg !49
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !49
  store i64 %has_function_trust, ptr %field15, align 8, !dbg !49
  %checker16 = load i64, ptr %checker, align 8, !dbg !49, !tbaa !5
  %s.ptr17 = inttoptr i64 %checker16 to ptr, !dbg !49
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 0, !dbg !49
  %context19 = load i64, ptr %field18, align 8, !dbg !49
  %s.ptr20 = inttoptr i64 %context19 to ptr, !dbg !49
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 4, !dbg !49
  %block_level = load i64, ptr %field21, align 8, !dbg !49
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !49
  store i64 %block_level, ptr %field22, align 8, !dbg !49
  %checker23 = load i64, ptr %checker, align 8, !dbg !49, !tbaa !5
  %s.ptr24 = inttoptr i64 %checker23 to ptr, !dbg !49
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 0, !dbg !49
  %context26 = load i64, ptr %field25, align 8, !dbg !49
  %s.ptr27 = inttoptr i64 %context26 to ptr, !dbg !49
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 5, !dbg !49
  %in_unsafe_block = load i64, ptr %field28, align 8, !dbg !49
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !49
  store i64 %in_unsafe_block, ptr %field29, align 8, !dbg !49
  %checker30 = load i64, ptr %checker, align 8, !dbg !49, !tbaa !5
  %s.ptr31 = inttoptr i64 %checker30 to ptr, !dbg !49
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 0, !dbg !49
  %context33 = load i64, ptr %field32, align 8, !dbg !49
  %s.ptr34 = inttoptr i64 %context33 to ptr, !dbg !49
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 6, !dbg !49
  %reason = load i64, ptr %field35, align 8, !dbg !49
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !49
  store i64 %reason, ptr %field36, align 8, !dbg !49
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !49
  %checker37 = load i64, ptr %checker, align 8, !dbg !49, !tbaa !5
  %s.ptr38 = inttoptr i64 %checker37 to ptr, !dbg !49
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 0, !dbg !49
  store i64 %struct.i64, ptr %field39, align 8, !dbg !49
  ret i64 %struct.i64, !dbg !49
}

define i64 @trust_checker_enter_function(i64 %0, i64 %1) !dbg !50 {
entry:
  %checker = alloca i64, align 8, !dbg !49
  store i64 %0, ptr %checker, align 8, !dbg !49
  %level = alloca i64, align 8, !dbg !49
  store i64 %1, ptr %level, align 8, !dbg !49
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !51
  %checker1 = load i64, ptr %checker, align 8, !dbg !51, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !51
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !51
  %context = load i64, ptr %field, align 8, !dbg !51
  %s.ptr2 = inttoptr i64 %context to ptr, !dbg !51
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 0, !dbg !51
  %module_level = load i64, ptr %field3, align 8, !dbg !51
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !51
  store i64 %module_level, ptr %field4, align 8, !dbg !51
  %checker5 = load i64, ptr %checker, align 8, !dbg !51, !tbaa !5
  %s.ptr6 = inttoptr i64 %checker5 to ptr, !dbg !51
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !51
  %context8 = load i64, ptr %field7, align 8, !dbg !51
  %s.ptr9 = inttoptr i64 %context8 to ptr, !dbg !51
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !51
  %module_contained = load i64, ptr %field10, align 8, !dbg !51
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !51
  store i64 %module_contained, ptr %field11, align 8, !dbg !51
  %level12 = load i64, ptr %level, align 8, !dbg !51, !tbaa !5
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !51
  store i64 %level12, ptr %field13, align 8, !dbg !51
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !51
  store i64 1, ptr %field14, align 8, !dbg !51
  %checker15 = load i64, ptr %checker, align 8, !dbg !51, !tbaa !5
  %s.ptr16 = inttoptr i64 %checker15 to ptr, !dbg !51
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 0, !dbg !51
  %context18 = load i64, ptr %field17, align 8, !dbg !51
  %s.ptr19 = inttoptr i64 %context18 to ptr, !dbg !51
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 4, !dbg !51
  %block_level = load i64, ptr %field20, align 8, !dbg !51
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !51
  store i64 %block_level, ptr %field21, align 8, !dbg !51
  %checker22 = load i64, ptr %checker, align 8, !dbg !51, !tbaa !5
  %s.ptr23 = inttoptr i64 %checker22 to ptr, !dbg !51
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 0, !dbg !51
  %context25 = load i64, ptr %field24, align 8, !dbg !51
  %s.ptr26 = inttoptr i64 %context25 to ptr, !dbg !51
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 5, !dbg !51
  %in_unsafe_block = load i64, ptr %field27, align 8, !dbg !51
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !51
  store i64 %in_unsafe_block, ptr %field28, align 8, !dbg !51
  %checker29 = load i64, ptr %checker, align 8, !dbg !51, !tbaa !5
  %s.ptr30 = inttoptr i64 %checker29 to ptr, !dbg !51
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 0, !dbg !51
  %context32 = load i64, ptr %field31, align 8, !dbg !51
  %s.ptr33 = inttoptr i64 %context32 to ptr, !dbg !51
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 6, !dbg !51
  %reason = load i64, ptr %field34, align 8, !dbg !51
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !51
  store i64 %reason, ptr %field35, align 8, !dbg !51
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !51
  %checker36 = load i64, ptr %checker, align 8, !dbg !51, !tbaa !5
  %s.ptr37 = inttoptr i64 %checker36 to ptr, !dbg !51
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 0, !dbg !51
  store i64 %struct.i64, ptr %field38, align 8, !dbg !51
  ret i64 %struct.i64, !dbg !51
}

define i64 @trust_checker_exit_function(i64 %0) !dbg !52 {
entry:
  %checker = alloca i64, align 8, !dbg !51
  store i64 %0, ptr %checker, align 8, !dbg !51
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !53
  %checker1 = load i64, ptr %checker, align 8, !dbg !53, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !53
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !53
  %context = load i64, ptr %field, align 8, !dbg !53
  %s.ptr2 = inttoptr i64 %context to ptr, !dbg !53
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 0, !dbg !53
  %module_level = load i64, ptr %field3, align 8, !dbg !53
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !53
  store i64 %module_level, ptr %field4, align 8, !dbg !53
  %checker5 = load i64, ptr %checker, align 8, !dbg !53, !tbaa !5
  %s.ptr6 = inttoptr i64 %checker5 to ptr, !dbg !53
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !53
  %context8 = load i64, ptr %field7, align 8, !dbg !53
  %s.ptr9 = inttoptr i64 %context8 to ptr, !dbg !53
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !53
  %module_contained = load i64, ptr %field10, align 8, !dbg !53
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !53
  store i64 %module_contained, ptr %field11, align 8, !dbg !53
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !53
  store i64 0, ptr %field12, align 8, !dbg !53
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !53
  store i64 0, ptr %field13, align 8, !dbg !53
  %checker14 = load i64, ptr %checker, align 8, !dbg !53, !tbaa !5
  %s.ptr15 = inttoptr i64 %checker14 to ptr, !dbg !53
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 0, !dbg !53
  %context17 = load i64, ptr %field16, align 8, !dbg !53
  %s.ptr18 = inttoptr i64 %context17 to ptr, !dbg !53
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 4, !dbg !53
  %block_level = load i64, ptr %field19, align 8, !dbg !53
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !53
  store i64 %block_level, ptr %field20, align 8, !dbg !53
  %checker21 = load i64, ptr %checker, align 8, !dbg !53, !tbaa !5
  %s.ptr22 = inttoptr i64 %checker21 to ptr, !dbg !53
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 0, !dbg !53
  %context24 = load i64, ptr %field23, align 8, !dbg !53
  %s.ptr25 = inttoptr i64 %context24 to ptr, !dbg !53
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 5, !dbg !53
  %in_unsafe_block = load i64, ptr %field26, align 8, !dbg !53
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !53
  store i64 %in_unsafe_block, ptr %field27, align 8, !dbg !53
  %checker28 = load i64, ptr %checker, align 8, !dbg !53, !tbaa !5
  %s.ptr29 = inttoptr i64 %checker28 to ptr, !dbg !53
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 0, !dbg !53
  %context31 = load i64, ptr %field30, align 8, !dbg !53
  %s.ptr32 = inttoptr i64 %context31 to ptr, !dbg !53
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 6, !dbg !53
  %reason = load i64, ptr %field33, align 8, !dbg !53
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !53
  store i64 %reason, ptr %field34, align 8, !dbg !53
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !53
  %checker35 = load i64, ptr %checker, align 8, !dbg !53, !tbaa !5
  %s.ptr36 = inttoptr i64 %checker35 to ptr, !dbg !53
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 0, !dbg !53
  store i64 %struct.i64, ptr %field37, align 8, !dbg !53
  ret i64 %struct.i64, !dbg !53
}

define i64 @trust_checker_enter_unsafe(i64 %0, i64 %1, i64 %2) !dbg !54 {
entry:
  %checker = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %checker, align 8, !dbg !53
  %level = alloca i64, align 8, !dbg !53
  store i64 %1, ptr %level, align 8, !dbg !53
  %reason = alloca i64, align 8, !dbg !53
  store i64 %2, ptr %reason, align 8, !dbg !53
  %checker1 = load i64, ptr %checker, align 8, !dbg !55, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !55
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !55
  %context = load i64, ptr %field, align 8, !dbg !55
  %s.ptr2 = inttoptr i64 %context to ptr, !dbg !55
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 4, !dbg !55
  %block_level = load i64, ptr %field3, align 8, !dbg !55
  %checker4 = load i64, ptr %checker, align 8, !dbg !55, !tbaa !5
  %s.ptr5 = inttoptr i64 %checker4 to ptr, !dbg !55
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 3, !dbg !55
  store i64 %block_level, ptr %field6, align 8, !dbg !55
  %checker7 = load i64, ptr %checker, align 8, !dbg !56, !tbaa !5
  %s.ptr8 = inttoptr i64 %checker7 to ptr, !dbg !56
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !56
  %context10 = load i64, ptr %field9, align 8, !dbg !56
  %s.ptr11 = inttoptr i64 %context10 to ptr, !dbg !56
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 5, !dbg !56
  %in_unsafe_block = load i64, ptr %field12, align 8, !dbg !56
  %checker13 = load i64, ptr %checker, align 8, !dbg !56, !tbaa !5
  %s.ptr14 = inttoptr i64 %checker13 to ptr, !dbg !56
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 4, !dbg !56
  store i64 %in_unsafe_block, ptr %field15, align 8, !dbg !56
  %checker16 = load i64, ptr %checker, align 8, !dbg !57, !tbaa !5
  %s.ptr17 = inttoptr i64 %checker16 to ptr, !dbg !57
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 0, !dbg !57
  %context19 = load i64, ptr %field18, align 8, !dbg !57
  %s.ptr20 = inttoptr i64 %context19 to ptr, !dbg !57
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 6, !dbg !57
  %reason22 = load i64, ptr %field21, align 8, !dbg !57
  %checker23 = load i64, ptr %checker, align 8, !dbg !57, !tbaa !5
  %s.ptr24 = inttoptr i64 %checker23 to ptr, !dbg !57
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 5, !dbg !57
  store i64 %reason22, ptr %field25, align 8, !dbg !57
  %checker26 = load i64, ptr %checker, align 8, !dbg !58, !tbaa !5
  %s.ptr27 = inttoptr i64 %checker26 to ptr, !dbg !58
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 6, !dbg !58
  %unsafe_depth = load i64, ptr %field28, align 8, !dbg !58
  %add = add i64 %unsafe_depth, 1, !dbg !58
  %checker29 = load i64, ptr %checker, align 8, !dbg !58, !tbaa !5
  %s.ptr30 = inttoptr i64 %checker29 to ptr, !dbg !58
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 6, !dbg !58
  store i64 %add, ptr %field31, align 8, !dbg !58
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !59
  %checker32 = load i64, ptr %checker, align 8, !dbg !59, !tbaa !5
  %s.ptr33 = inttoptr i64 %checker32 to ptr, !dbg !59
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 0, !dbg !59
  %context35 = load i64, ptr %field34, align 8, !dbg !59
  %s.ptr36 = inttoptr i64 %context35 to ptr, !dbg !59
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 0, !dbg !59
  %module_level = load i64, ptr %field37, align 8, !dbg !59
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !59
  store i64 %module_level, ptr %field38, align 8, !dbg !59
  %checker39 = load i64, ptr %checker, align 8, !dbg !59, !tbaa !5
  %s.ptr40 = inttoptr i64 %checker39 to ptr, !dbg !59
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 0, !dbg !59
  %context42 = load i64, ptr %field41, align 8, !dbg !59
  %s.ptr43 = inttoptr i64 %context42 to ptr, !dbg !59
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 1, !dbg !59
  %module_contained = load i64, ptr %field44, align 8, !dbg !59
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !59
  store i64 %module_contained, ptr %field45, align 8, !dbg !59
  %checker46 = load i64, ptr %checker, align 8, !dbg !59, !tbaa !5
  %s.ptr47 = inttoptr i64 %checker46 to ptr, !dbg !59
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 0, !dbg !59
  %context49 = load i64, ptr %field48, align 8, !dbg !59
  %s.ptr50 = inttoptr i64 %context49 to ptr, !dbg !59
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 2, !dbg !59
  %function_level = load i64, ptr %field51, align 8, !dbg !59
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !59
  store i64 %function_level, ptr %field52, align 8, !dbg !59
  %checker53 = load i64, ptr %checker, align 8, !dbg !59, !tbaa !5
  %s.ptr54 = inttoptr i64 %checker53 to ptr, !dbg !59
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 0, !dbg !59
  %context56 = load i64, ptr %field55, align 8, !dbg !59
  %s.ptr57 = inttoptr i64 %context56 to ptr, !dbg !59
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 3, !dbg !59
  %has_function_trust = load i64, ptr %field58, align 8, !dbg !59
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !59
  store i64 %has_function_trust, ptr %field59, align 8, !dbg !59
  %level60 = load i64, ptr %level, align 8, !dbg !59, !tbaa !5
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !59
  store i64 %level60, ptr %field61, align 8, !dbg !59
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !59
  store i64 1, ptr %field62, align 8, !dbg !59
  %reason63 = load i64, ptr %reason, align 8, !dbg !59, !tbaa !5
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !59
  store i64 %reason63, ptr %field64, align 8, !dbg !59
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !59
  %checker65 = load i64, ptr %checker, align 8, !dbg !59, !tbaa !5
  %s.ptr66 = inttoptr i64 %checker65 to ptr, !dbg !59
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 0, !dbg !59
  store i64 %struct.i64, ptr %field67, align 8, !dbg !59
  ret i64 %struct.i64, !dbg !59
}

define i64 @trust_checker_exit_unsafe(i64 %0) !dbg !60 {
entry:
  %checker = alloca i64, align 8, !dbg !59
  store i64 %0, ptr %checker, align 8, !dbg !59
  %checker1 = load i64, ptr %checker, align 8, !dbg !59, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !59
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !59
  %unsafe_depth = load i64, ptr %field, align 8, !dbg !59
  %eq = icmp eq i64 %unsafe_depth, 0, !dbg !59
  %eq.i64 = zext i1 %eq to i64, !dbg !59
  %cond = trunc i64 %eq.i64 to i1, !dbg !59
  br i1 %cond, label %then, label %else, !dbg !59

then:                                             ; preds = %entry
  ret i64 0, !dbg !61

else:                                             ; preds = %entry
  br label %merge, !dbg !61

merge:                                            ; preds = %else
  %checker2 = load i64, ptr %checker, align 8, !dbg !62, !tbaa !5
  %s.ptr3 = inttoptr i64 %checker2 to ptr, !dbg !62
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 6, !dbg !62
  %unsafe_depth5 = load i64, ptr %field4, align 8, !dbg !62
  %sub = sub i64 %unsafe_depth5, 1, !dbg !62
  %checker6 = load i64, ptr %checker, align 8, !dbg !62, !tbaa !5
  %s.ptr7 = inttoptr i64 %checker6 to ptr, !dbg !62
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 6, !dbg !62
  store i64 %sub, ptr %field8, align 8, !dbg !62
  %checker9 = load i64, ptr %checker, align 8, !dbg !62, !tbaa !5
  %s.ptr10 = inttoptr i64 %checker9 to ptr, !dbg !62
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 6, !dbg !62
  %unsafe_depth12 = load i64, ptr %field11, align 8, !dbg !62
  %eq13 = icmp eq i64 %unsafe_depth12, 0, !dbg !62
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !62
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !62
  br i1 %cond15, label %then16, label %else17, !dbg !62

then16:                                           ; preds = %merge
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !63
  %checker19 = load i64, ptr %checker, align 8, !dbg !63, !tbaa !5
  %s.ptr20 = inttoptr i64 %checker19 to ptr, !dbg !63
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 0, !dbg !63
  %context = load i64, ptr %field21, align 8, !dbg !63
  %s.ptr22 = inttoptr i64 %context to ptr, !dbg !63
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 0, !dbg !63
  %module_level = load i64, ptr %field23, align 8, !dbg !63
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !63
  store i64 %module_level, ptr %field24, align 8, !dbg !63
  %checker25 = load i64, ptr %checker, align 8, !dbg !63, !tbaa !5
  %s.ptr26 = inttoptr i64 %checker25 to ptr, !dbg !63
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 0, !dbg !63
  %context28 = load i64, ptr %field27, align 8, !dbg !63
  %s.ptr29 = inttoptr i64 %context28 to ptr, !dbg !63
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 1, !dbg !63
  %module_contained = load i64, ptr %field30, align 8, !dbg !63
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !63
  store i64 %module_contained, ptr %field31, align 8, !dbg !63
  %checker32 = load i64, ptr %checker, align 8, !dbg !63, !tbaa !5
  %s.ptr33 = inttoptr i64 %checker32 to ptr, !dbg !63
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 0, !dbg !63
  %context35 = load i64, ptr %field34, align 8, !dbg !63
  %s.ptr36 = inttoptr i64 %context35 to ptr, !dbg !63
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 2, !dbg !63
  %function_level = load i64, ptr %field37, align 8, !dbg !63
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !63
  store i64 %function_level, ptr %field38, align 8, !dbg !63
  %checker39 = load i64, ptr %checker, align 8, !dbg !63, !tbaa !5
  %s.ptr40 = inttoptr i64 %checker39 to ptr, !dbg !63
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 0, !dbg !63
  %context42 = load i64, ptr %field41, align 8, !dbg !63
  %s.ptr43 = inttoptr i64 %context42 to ptr, !dbg !63
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 3, !dbg !63
  %has_function_trust = load i64, ptr %field44, align 8, !dbg !63
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !63
  store i64 %has_function_trust, ptr %field45, align 8, !dbg !63
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !63
  store i64 0, ptr %field46, align 8, !dbg !63
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !63
  store i64 0, ptr %field47, align 8, !dbg !63
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !63
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %field48, align 8, !dbg !63
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !63
  %checker49 = load i64, ptr %checker, align 8, !dbg !63, !tbaa !5
  %s.ptr50 = inttoptr i64 %checker49 to ptr, !dbg !63
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 0, !dbg !63
  store i64 %struct.i64, ptr %field51, align 8, !dbg !63
  %checker52 = load i64, ptr %checker, align 8, !dbg !64, !tbaa !5
  %s.ptr53 = inttoptr i64 %checker52 to ptr, !dbg !64
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 3, !dbg !64
  store i64 0, ptr %field54, align 8, !dbg !64
  %checker55 = load i64, ptr %checker, align 8, !dbg !65, !tbaa !5
  %s.ptr56 = inttoptr i64 %checker55 to ptr, !dbg !65
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 4, !dbg !65
  store i64 0, ptr %field57, align 8, !dbg !65
  %checker58 = load i64, ptr %checker, align 8, !dbg !66, !tbaa !5
  %s.ptr59 = inttoptr i64 %checker58 to ptr, !dbg !66
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 5, !dbg !66
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %field60, align 8, !dbg !66
  ret i64 0, !dbg !67

else17:                                           ; preds = %merge
  br label %merge18, !dbg !67

merge18:                                          ; preds = %else17
  %struct61 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !68
  %checker62 = load i64, ptr %checker, align 8, !dbg !68, !tbaa !5
  %s.ptr63 = inttoptr i64 %checker62 to ptr, !dbg !68
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 0, !dbg !68
  %context65 = load i64, ptr %field64, align 8, !dbg !68
  %s.ptr66 = inttoptr i64 %context65 to ptr, !dbg !68
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 0, !dbg !68
  %module_level68 = load i64, ptr %field67, align 8, !dbg !68
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 0, !dbg !68
  store i64 %module_level68, ptr %field69, align 8, !dbg !68
  %checker70 = load i64, ptr %checker, align 8, !dbg !68, !tbaa !5
  %s.ptr71 = inttoptr i64 %checker70 to ptr, !dbg !68
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 0, !dbg !68
  %context73 = load i64, ptr %field72, align 8, !dbg !68
  %s.ptr74 = inttoptr i64 %context73 to ptr, !dbg !68
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 1, !dbg !68
  %module_contained76 = load i64, ptr %field75, align 8, !dbg !68
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 1, !dbg !68
  store i64 %module_contained76, ptr %field77, align 8, !dbg !68
  %checker78 = load i64, ptr %checker, align 8, !dbg !68, !tbaa !5
  %s.ptr79 = inttoptr i64 %checker78 to ptr, !dbg !68
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr79, i32 0, i32 0, !dbg !68
  %context81 = load i64, ptr %field80, align 8, !dbg !68
  %s.ptr82 = inttoptr i64 %context81 to ptr, !dbg !68
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr82, i32 0, i32 2, !dbg !68
  %function_level84 = load i64, ptr %field83, align 8, !dbg !68
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 2, !dbg !68
  store i64 %function_level84, ptr %field85, align 8, !dbg !68
  %checker86 = load i64, ptr %checker, align 8, !dbg !68, !tbaa !5
  %s.ptr87 = inttoptr i64 %checker86 to ptr, !dbg !68
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr87, i32 0, i32 0, !dbg !68
  %context89 = load i64, ptr %field88, align 8, !dbg !68
  %s.ptr90 = inttoptr i64 %context89 to ptr, !dbg !68
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr90, i32 0, i32 3, !dbg !68
  %has_function_trust92 = load i64, ptr %field91, align 8, !dbg !68
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 3, !dbg !68
  store i64 %has_function_trust92, ptr %field93, align 8, !dbg !68
  %checker94 = load i64, ptr %checker, align 8, !dbg !68, !tbaa !5
  %s.ptr95 = inttoptr i64 %checker94 to ptr, !dbg !68
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr95, i32 0, i32 3, !dbg !68
  %prev_block_level = load i64, ptr %field96, align 8, !dbg !68
  %field97 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 4, !dbg !68
  store i64 %prev_block_level, ptr %field97, align 8, !dbg !68
  %checker98 = load i64, ptr %checker, align 8, !dbg !68, !tbaa !5
  %s.ptr99 = inttoptr i64 %checker98 to ptr, !dbg !68
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr99, i32 0, i32 4, !dbg !68
  %prev_in_unsafe = load i64, ptr %field100, align 8, !dbg !68
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 5, !dbg !68
  store i64 %prev_in_unsafe, ptr %field101, align 8, !dbg !68
  %checker102 = load i64, ptr %checker, align 8, !dbg !68, !tbaa !5
  %s.ptr103 = inttoptr i64 %checker102 to ptr, !dbg !68
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr103, i32 0, i32 5, !dbg !68
  %prev_reason = load i64, ptr %field104, align 8, !dbg !68
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 6, !dbg !68
  store i64 %prev_reason, ptr %field105, align 8, !dbg !68
  %struct.i64106 = ptrtoint ptr %struct61 to i64, !dbg !68
  %checker107 = load i64, ptr %checker, align 8, !dbg !68, !tbaa !5
  %s.ptr108 = inttoptr i64 %checker107 to ptr, !dbg !68
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr108, i32 0, i32 0, !dbg !68
  store i64 %struct.i64106, ptr %field109, align 8, !dbg !68
  ret i64 %struct.i64106, !dbg !68
}

define internal i64 @effective_level_of_context(i64 %0) !dbg !69 {
entry:
  %ctx = alloca i64, align 8, !dbg !68
  store i64 %0, ptr %ctx, align 8, !dbg !68
  %best = alloca i64, align 8, !dbg !76
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !76, !tbaa !5
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !76
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !76
  %module_level = load i64, ptr %field, align 8, !dbg !76
  store i64 %module_level, ptr %best, align 8, !dbg !76, !tbaa !5
    #dbg_declare(ptr %best, !71, !DIExpression(), !77)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !78, !tbaa !5
  %s.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !78
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !78
  %function_level = load i64, ptr %field4, align 8, !dbg !78
  %call = call i64 @trust_level_rank(i64 %function_level), !dbg !78
  %fn_rank = alloca i64, align 8, !dbg !78
  store i64 %call, ptr %fn_rank, align 8, !dbg !78
    #dbg_declare(ptr %fn_rank, !72, !DIExpression(), !79)
  %best5 = load i64, ptr %best, align 8, !dbg !80, !tbaa !5
  %call6 = call i64 @trust_level_rank(i64 %best5), !dbg !80
  %best_rank = alloca i64, align 8, !dbg !80
  store i64 %call6, ptr %best_rank, align 8, !dbg !80
    #dbg_declare(ptr %best_rank, !73, !DIExpression(), !81)
  %gt = icmp sgt i64 %call, %call6, !dbg !80
  %gt.i64 = zext i1 %gt to i64, !dbg !80
  %cond = trunc i64 %gt.i64 to i1, !dbg !80
  br i1 %cond, label %then, label %else, !dbg !80

then:                                             ; preds = %entry
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !82, !tbaa !5
  %s.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !82
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !82
  %function_level10 = load i64, ptr %field9, align 8, !dbg !82
  store i64 %function_level10, ptr %best, align 8, !dbg !82, !tbaa !5
  br label %merge, !dbg !82

else:                                             ; preds = %entry
  br label %merge, !dbg !82

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %function_level10, %then ], [ 0, %else ], !dbg !82
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !83, !tbaa !5
  %s.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !83
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 4, !dbg !83
  %block_level = load i64, ptr %field13, align 8, !dbg !83
  %call14 = call i64 @trust_level_rank(i64 %block_level), !dbg !83
  %blk_rank = alloca i64, align 8, !dbg !83
  store i64 %call14, ptr %blk_rank, align 8, !dbg !83
    #dbg_declare(ptr %blk_rank, !74, !DIExpression(), !84)
  %best15 = load i64, ptr %best, align 8, !dbg !85, !tbaa !5
  %call16 = call i64 @trust_level_rank(i64 %best15), !dbg !85
  %best_rank2 = alloca i64, align 8, !dbg !85
  store i64 %call16, ptr %best_rank2, align 8, !dbg !85
    #dbg_declare(ptr %best_rank2, !75, !DIExpression(), !86)
  %gt17 = icmp sgt i64 %call14, %call16, !dbg !85
  %gt.i6418 = zext i1 %gt17 to i64, !dbg !85
  %cond19 = trunc i64 %gt.i6418 to i1, !dbg !85
  br i1 %cond19, label %then20, label %else21, !dbg !85

then20:                                           ; preds = %merge
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !87, !tbaa !5
  %s.ptr24 = inttoptr i64 %ctx23 to ptr, !dbg !87
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 4, !dbg !87
  %block_level26 = load i64, ptr %field25, align 8, !dbg !87
  store i64 %block_level26, ptr %best, align 8, !dbg !87, !tbaa !5
  br label %merge22, !dbg !87

else21:                                           ; preds = %merge
  br label %merge22, !dbg !87

merge22:                                          ; preds = %else21, %then20
  %ifval27 = phi i64 [ %block_level26, %then20 ], [ 0, %else21 ], !dbg !87
  %best28 = load i64, ptr %best, align 8, !dbg !88, !tbaa !5
  ret i64 %best28, !dbg !88
}

define i64 @trust_checker_effective_level(i64 %0) !dbg !89 {
entry:
  %checker = alloca i64, align 8, !dbg !88
  store i64 %0, ptr %checker, align 8, !dbg !88
  %checker1 = load i64, ptr %checker, align 8, !dbg !90, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !90
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !90
  %context = load i64, ptr %field, align 8, !dbg !90
  %call = call i64 @effective_level_of_context(i64 %context), !dbg !90
  ret i64 %call, !dbg !90
}

define i64 @trust_checker_check_call(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !91 {
entry:
  %checker = alloca i64, align 8, !dbg !90
  store i64 %0, ptr %checker, align 8, !dbg !90
  %callee_level = alloca i64, align 8, !dbg !90
  store i64 %1, ptr %callee_level, align 8, !dbg !90
  %line = alloca i64, align 8, !dbg !90
  store i64 %2, ptr %line, align 8, !dbg !90
  %col = alloca i64, align 8, !dbg !90
  store i64 %3, ptr %col, align 8, !dbg !90
  %checker1 = load i64, ptr %checker, align 8, !dbg !97, !tbaa !5
  %call = call i64 @trust_checker_effective_level(i64 %checker1), !dbg !97
  %effective = alloca i64, align 8, !dbg !97
  store i64 %call, ptr %effective, align 8, !dbg !97
    #dbg_declare(ptr %effective, !93, !DIExpression(), !98)
  %callee_level2 = load i64, ptr %callee_level, align 8, !dbg !97, !tbaa !5
  %call3 = call i64 @trust_level_allows(i64 %call, i64 %callee_level2), !dbg !97
  %not.cmp = icmp eq i64 %call3, 0, !dbg !97
  %not = zext i1 %not.cmp to i64, !dbg !97
  %cond = trunc i64 %not to i1, !dbg !97
  br i1 %cond, label %then, label %else, !dbg !97

then:                                             ; preds = %entry
  %call4 = call i64 @trust_level_name(i64 %call), !dbg !99
  %eff_name = alloca i64, align 8, !dbg !99
  store i64 %call4, ptr %eff_name, align 8, !dbg !99
    #dbg_declare(ptr %eff_name, !94, !DIExpression(), !100)
  %callee_level5 = load i64, ptr %callee_level, align 8, !dbg !101, !tbaa !5
  %call6 = call i64 @trust_level_name(i64 %callee_level5), !dbg !101
  %req_name = alloca i64, align 8, !dbg !101
  store i64 %call6, ptr %req_name, align 8, !dbg !101
    #dbg_declare(ptr %req_name, !95, !DIExpression(), !102)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !103
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !103
  store i64 4, ptr %field, align 8, !dbg !103
  %line7 = load i64, ptr %line, align 8, !dbg !103, !tbaa !5
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !103
  store i64 %line7, ptr %field8, align 8, !dbg !103
  %col9 = load i64, ptr %col, align 8, !dbg !103, !tbaa !5
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !103
  store i64 %col9, ptr %field10, align 8, !dbg !103
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), i64 %call4), !dbg !103
  %concat11 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !103
  %concat12 = call i64 @__vela_string_concat(i64 %concat11, i64 %call6), !dbg !103
  %concat13 = call i64 @__vela_string_concat(i64 %concat12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !103
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !103
  store i64 %concat13, ptr %field14, align 8, !dbg !103
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !103
  store i64 %call, ptr %field15, align 8, !dbg !103
  %callee_level16 = load i64, ptr %callee_level, align 8, !dbg !103, !tbaa !5
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !103
  store i64 %callee_level16, ptr %field17, align 8, !dbg !103
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !103
  %v = alloca i64, align 8, !dbg !103
  store i64 %struct.i64, ptr %v, align 8, !dbg !103
    #dbg_declare(ptr %v, !96, !DIExpression(), !104)
  %checker18 = load i64, ptr %checker, align 8, !dbg !103, !tbaa !5
  %s.ptr = inttoptr i64 %checker18 to ptr, !dbg !103
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !103
  %violations = load i64, ptr %field19, align 8, !dbg !103
  %call20 = call i64 @List.push(i64 %violations, i64 %struct.i64), !dbg !103
  br label %merge, !dbg !103

else:                                             ; preds = %entry
  br label %merge, !dbg !103

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call20, %then ], [ 0, %else ], !dbg !103
  ret i64 %ifval, !dbg !103
}

declare i64 @__vela_string_concat(i64, i64)

declare i64 @List.push(i64, i64)

define i64 @trust_checker_check_unsafe_block(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !105 {
entry:
  %checker = alloca i64, align 8, !dbg !103
  store i64 %0, ptr %checker, align 8, !dbg !103
  %reason = alloca i64, align 8, !dbg !103
  store i64 %1, ptr %reason, align 8, !dbg !103
  %line = alloca i64, align 8, !dbg !103
  store i64 %2, ptr %line, align 8, !dbg !103
  %col = alloca i64, align 8, !dbg !103
  store i64 %3, ptr %col, align 8, !dbg !103
  %checker1 = load i64, ptr %checker, align 8, !dbg !112, !tbaa !5
  %call = call i64 @trust_checker_effective_level(i64 %checker1), !dbg !112
  %effective = alloca i64, align 8, !dbg !112
  store i64 %call, ptr %effective, align 8, !dbg !112
    #dbg_declare(ptr %effective, !107, !DIExpression(), !113)
  %checker2 = load i64, ptr %checker, align 8, !dbg !114, !tbaa !5
  %s.ptr = inttoptr i64 %checker2 to ptr, !dbg !114
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !114
  %context = load i64, ptr %field, align 8, !dbg !114
  %s.ptr3 = inttoptr i64 %context to ptr, !dbg !114
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 4, !dbg !114
  %block_level = load i64, ptr %field4, align 8, !dbg !114
  %call5 = call i64 @trust_level_rank(i64 %block_level), !dbg !114
  %block_rank = alloca i64, align 8, !dbg !114
  store i64 %call5, ptr %block_rank, align 8, !dbg !114
    #dbg_declare(ptr %block_rank, !108, !DIExpression(), !115)
  %eq = icmp eq i64 %call5, 0, !dbg !114
  %eq.i64 = zext i1 %eq to i64, !dbg !114
  %cond = trunc i64 %eq.i64 to i1, !dbg !114
  br i1 %cond, label %then, label %else, !dbg !114

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !116
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !116
  store i64 0, ptr %field6, align 8, !dbg !116
  %line7 = load i64, ptr %line, align 8, !dbg !116, !tbaa !5
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !116
  store i64 %line7, ptr %field8, align 8, !dbg !116
  %col9 = load i64, ptr %col, align 8, !dbg !116, !tbaa !5
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !116
  store i64 %col9, ptr %field10, align 8, !dbg !116
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !116
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [61 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %field11, align 8, !dbg !116
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !116
  store i64 0, ptr %field12, align 8, !dbg !116
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !116
  store i64 1, ptr %field13, align 8, !dbg !116
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !116
  %v = alloca i64, align 8, !dbg !116
  store i64 %struct.i64, ptr %v, align 8, !dbg !116
    #dbg_declare(ptr %v, !109, !DIExpression(), !117)
  %checker14 = load i64, ptr %checker, align 8, !dbg !116, !tbaa !5
  %s.ptr15 = inttoptr i64 %checker14 to ptr, !dbg !116
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 1, !dbg !116
  %violations = load i64, ptr %field16, align 8, !dbg !116
  %call17 = call i64 @List.push(i64 %violations, i64 %struct.i64), !dbg !116
  br label %merge, !dbg !116

else:                                             ; preds = %entry
  br label %merge, !dbg !116

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call17, %then ], [ 0, %else ], !dbg !116
  %reason18 = load i64, ptr %reason, align 8, !dbg !118, !tbaa !5
  %call19 = call i64 @len(i64 %reason18), !dbg !118
  %reason_len = alloca i64, align 8, !dbg !118
  store i64 %call19, ptr %reason_len, align 8, !dbg !118
    #dbg_declare(ptr %reason_len, !110, !DIExpression(), !119)
  %eq20 = icmp eq i64 %call19, 0, !dbg !118
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !118
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !118
  br i1 %cond22, label %then23, label %else24, !dbg !118

then23:                                           ; preds = %merge
  %struct26 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !120
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 0, !dbg !120
  store i64 3, ptr %field27, align 8, !dbg !120
  %line28 = load i64, ptr %line, align 8, !dbg !120, !tbaa !5
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 1, !dbg !120
  store i64 %line28, ptr %field29, align 8, !dbg !120
  %col30 = load i64, ptr %col, align 8, !dbg !120, !tbaa !5
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 2, !dbg !120
  store i64 %col30, ptr %field31, align 8, !dbg !120
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 3, !dbg !120
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), ptr %field32, align 8, !dbg !120
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 4, !dbg !120
  store i64 %call, ptr %field33, align 8, !dbg !120
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct26, i32 0, i32 5, !dbg !120
  store i64 %call, ptr %field34, align 8, !dbg !120
  %struct.i6435 = ptrtoint ptr %struct26 to i64, !dbg !120
  %v2 = alloca i64, align 8, !dbg !120
  store i64 %struct.i6435, ptr %v2, align 8, !dbg !120
    #dbg_declare(ptr %v2, !111, !DIExpression(), !121)
  %checker36 = load i64, ptr %checker, align 8, !dbg !120, !tbaa !5
  %s.ptr37 = inttoptr i64 %checker36 to ptr, !dbg !120
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 1, !dbg !120
  %violations39 = load i64, ptr %field38, align 8, !dbg !120
  %call40 = call i64 @List.push(i64 %violations39, i64 %struct.i6435), !dbg !120
  br label %merge25, !dbg !120

else24:                                           ; preds = %merge
  br label %merge25, !dbg !120

merge25:                                          ; preds = %else24, %then23
  %ifval41 = phi i64 [ %call40, %then23 ], [ 0, %else24 ], !dbg !120
  ret i64 %ifval41, !dbg !120
}

declare i64 @len(i64)

define i64 @trust_checker_check_ffi_call(i64 %0, i64 %1, i64 %2) !dbg !122 {
entry:
  %checker = alloca i64, align 8, !dbg !120
  store i64 %0, ptr %checker, align 8, !dbg !120
  %line = alloca i64, align 8, !dbg !120
  store i64 %1, ptr %line, align 8, !dbg !120
  %col = alloca i64, align 8, !dbg !120
  store i64 %2, ptr %col, align 8, !dbg !120
  %checker1 = load i64, ptr %checker, align 8, !dbg !127, !tbaa !5
  %call = call i64 @trust_checker_effective_level(i64 %checker1), !dbg !127
  %effective = alloca i64, align 8, !dbg !127
  store i64 %call, ptr %effective, align 8, !dbg !127
    #dbg_declare(ptr %effective, !124, !DIExpression(), !128)
  %call2 = call i64 @trust_level_allows(i64 %call, i64 3), !dbg !127
  %not.cmp = icmp eq i64 %call2, 0, !dbg !127
  %not = zext i1 %not.cmp to i64, !dbg !127
  %cond = trunc i64 %not to i1, !dbg !127
  br i1 %cond, label %then, label %else, !dbg !127

then:                                             ; preds = %entry
  %call3 = call i64 @trust_level_name(i64 %call), !dbg !129
  %eff_name = alloca i64, align 8, !dbg !129
  store i64 %call3, ptr %eff_name, align 8, !dbg !129
    #dbg_declare(ptr %eff_name, !125, !DIExpression(), !130)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !131
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !131
  store i64 5, ptr %field, align 8, !dbg !131
  %line4 = load i64, ptr %line, align 8, !dbg !131, !tbaa !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !131
  store i64 %line4, ptr %field5, align 8, !dbg !131
  %col6 = load i64, ptr %col, align 8, !dbg !131, !tbaa !5
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !131
  store i64 %col6, ptr %field7, align 8, !dbg !131
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), i64 %call3), !dbg !131
  %concat8 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !131
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !131
  store i64 %concat8, ptr %field9, align 8, !dbg !131
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !131
  store i64 %call, ptr %field10, align 8, !dbg !131
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !131
  store i64 3, ptr %field11, align 8, !dbg !131
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !131
  %v = alloca i64, align 8, !dbg !131
  store i64 %struct.i64, ptr %v, align 8, !dbg !131
    #dbg_declare(ptr %v, !126, !DIExpression(), !132)
  %checker12 = load i64, ptr %checker, align 8, !dbg !131, !tbaa !5
  %s.ptr = inttoptr i64 %checker12 to ptr, !dbg !131
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !131
  %violations = load i64, ptr %field13, align 8, !dbg !131
  %call14 = call i64 @List.push(i64 %violations, i64 %struct.i64), !dbg !131
  br label %merge, !dbg !131

else:                                             ; preds = %entry
  br label %merge, !dbg !131

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call14, %then ], [ 0, %else ], !dbg !131
  ret i64 %ifval, !dbg !131
}

define i64 @trust_checker_check_syscall(i64 %0, i64 %1, i64 %2) !dbg !133 {
entry:
  %checker = alloca i64, align 8, !dbg !131
  store i64 %0, ptr %checker, align 8, !dbg !131
  %line = alloca i64, align 8, !dbg !131
  store i64 %1, ptr %line, align 8, !dbg !131
  %col = alloca i64, align 8, !dbg !131
  store i64 %2, ptr %col, align 8, !dbg !131
  %checker1 = load i64, ptr %checker, align 8, !dbg !138, !tbaa !5
  %call = call i64 @trust_checker_effective_level(i64 %checker1), !dbg !138
  %effective = alloca i64, align 8, !dbg !138
  store i64 %call, ptr %effective, align 8, !dbg !138
    #dbg_declare(ptr %effective, !135, !DIExpression(), !139)
  %call2 = call i64 @trust_level_allows(i64 %call, i64 2), !dbg !138
  %not.cmp = icmp eq i64 %call2, 0, !dbg !138
  %not = zext i1 %not.cmp to i64, !dbg !138
  %cond = trunc i64 %not to i1, !dbg !138
  br i1 %cond, label %then, label %else, !dbg !138

then:                                             ; preds = %entry
  %call3 = call i64 @trust_level_name(i64 %call), !dbg !140
  %eff_name = alloca i64, align 8, !dbg !140
  store i64 %call3, ptr %eff_name, align 8, !dbg !140
    #dbg_declare(ptr %eff_name, !136, !DIExpression(), !141)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !142
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !142
  store i64 7, ptr %field, align 8, !dbg !142
  %line4 = load i64, ptr %line, align 8, !dbg !142, !tbaa !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !142
  store i64 %line4, ptr %field5, align 8, !dbg !142
  %col6 = load i64, ptr %col, align 8, !dbg !142, !tbaa !5
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !142
  store i64 %col6, ptr %field7, align 8, !dbg !142
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [56 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), i64 %call3), !dbg !142
  %concat8 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !142
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !142
  store i64 %concat8, ptr %field9, align 8, !dbg !142
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !142
  store i64 %call, ptr %field10, align 8, !dbg !142
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !142
  store i64 2, ptr %field11, align 8, !dbg !142
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !142
  %v = alloca i64, align 8, !dbg !142
  store i64 %struct.i64, ptr %v, align 8, !dbg !142
    #dbg_declare(ptr %v, !137, !DIExpression(), !143)
  %checker12 = load i64, ptr %checker, align 8, !dbg !142, !tbaa !5
  %s.ptr = inttoptr i64 %checker12 to ptr, !dbg !142
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !142
  %violations = load i64, ptr %field13, align 8, !dbg !142
  %call14 = call i64 @List.push(i64 %violations, i64 %struct.i64), !dbg !142
  br label %merge, !dbg !142

else:                                             ; preds = %entry
  br label %merge, !dbg !142

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call14, %then ], [ 0, %else ], !dbg !142
  ret i64 %ifval, !dbg !142
}

define i64 @trust_checker_check_internal_op(i64 %0, i64 %1, i64 %2) !dbg !144 {
entry:
  %checker = alloca i64, align 8, !dbg !142
  store i64 %0, ptr %checker, align 8, !dbg !142
  %line = alloca i64, align 8, !dbg !142
  store i64 %1, ptr %line, align 8, !dbg !142
  %col = alloca i64, align 8, !dbg !142
  store i64 %2, ptr %col, align 8, !dbg !142
  %checker1 = load i64, ptr %checker, align 8, !dbg !149, !tbaa !5
  %call = call i64 @trust_checker_effective_level(i64 %checker1), !dbg !149
  %effective = alloca i64, align 8, !dbg !149
  store i64 %call, ptr %effective, align 8, !dbg !149
    #dbg_declare(ptr %effective, !146, !DIExpression(), !150)
  %call2 = call i64 @trust_level_allows(i64 %call, i64 1), !dbg !149
  %not.cmp = icmp eq i64 %call2, 0, !dbg !149
  %not = zext i1 %not.cmp to i64, !dbg !149
  %cond = trunc i64 %not to i1, !dbg !149
  br i1 %cond, label %then, label %else, !dbg !149

then:                                             ; preds = %entry
  %call3 = call i64 @trust_level_name(i64 %call), !dbg !151
  %eff_name = alloca i64, align 8, !dbg !151
  store i64 %call3, ptr %eff_name, align 8, !dbg !151
    #dbg_declare(ptr %eff_name, !147, !DIExpression(), !152)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !153
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !153
  store i64 6, ptr %field, align 8, !dbg !153
  %line4 = load i64, ptr %line, align 8, !dbg !153, !tbaa !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !153
  store i64 %line4, ptr %field5, align 8, !dbg !153
  %col6 = load i64, ptr %col, align 8, !dbg !153, !tbaa !5
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !153
  store i64 %col6, ptr %field7, align 8, !dbg !153
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [61 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), i64 %call3), !dbg !153
  %concat8 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !153
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !153
  store i64 %concat8, ptr %field9, align 8, !dbg !153
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !153
  store i64 %call, ptr %field10, align 8, !dbg !153
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !153
  store i64 1, ptr %field11, align 8, !dbg !153
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !153
  %v = alloca i64, align 8, !dbg !153
  store i64 %struct.i64, ptr %v, align 8, !dbg !153
    #dbg_declare(ptr %v, !148, !DIExpression(), !154)
  %checker12 = load i64, ptr %checker, align 8, !dbg !153, !tbaa !5
  %s.ptr = inttoptr i64 %checker12 to ptr, !dbg !153
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !153
  %violations = load i64, ptr %field13, align 8, !dbg !153
  %call14 = call i64 @List.push(i64 %violations, i64 %struct.i64), !dbg !153
  br label %merge, !dbg !153

else:                                             ; preds = %entry
  br label %merge, !dbg !153

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call14, %then ], [ 0, %else ], !dbg !153
  ret i64 %ifval, !dbg !153
}

define i64 @trust_checker_propagates_ffi(i64 %0) !dbg !155 {
entry:
  %checker = alloca i64, align 8, !dbg !153
  store i64 %0, ptr %checker, align 8, !dbg !153
  %checker1 = load i64, ptr %checker, align 8, !dbg !159, !tbaa !5
  %call = call i64 @trust_checker_effective_level(i64 %checker1), !dbg !159
  %effective = alloca i64, align 8, !dbg !159
  store i64 %call, ptr %effective, align 8, !dbg !159
    #dbg_declare(ptr %effective, !157, !DIExpression(), !160)
  %call2 = call i64 @trust_level_rank(i64 %call), !dbg !161
  %rank = alloca i64, align 8, !dbg !161
  store i64 %call2, ptr %rank, align 8, !dbg !161
    #dbg_declare(ptr %rank, !158, !DIExpression(), !162)
  %lt = icmp slt i64 %call2, 3, !dbg !161
  %lt.i64 = zext i1 %lt to i64, !dbg !161
  %cond = trunc i64 %lt.i64 to i1, !dbg !161
  br i1 %cond, label %then, label %else, !dbg !161

then:                                             ; preds = %entry
  ret i64 0, !dbg !163

else:                                             ; preds = %entry
  br label %merge, !dbg !163

merge:                                            ; preds = %else
  %checker3 = load i64, ptr %checker, align 8, !dbg !163, !tbaa !5
  %s.ptr = inttoptr i64 %checker3 to ptr, !dbg !163
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !163
  %context = load i64, ptr %field, align 8, !dbg !163
  %s.ptr4 = inttoptr i64 %context to ptr, !dbg !163
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !163
  %module_contained = load i64, ptr %field5, align 8, !dbg !163
  %cond6 = trunc i64 %module_contained to i1, !dbg !163
  br i1 %cond6, label %then7, label %else8, !dbg !163

then7:                                            ; preds = %merge
  ret i64 0, !dbg !164

else8:                                            ; preds = %merge
  br label %merge9, !dbg !164

merge9:                                           ; preds = %else8
  ret i64 1, !dbg !165
}

define i64 @trust_checker_has_violations(i64 %0) !dbg !166 {
entry:
  %checker = alloca i64, align 8, !dbg !165
  store i64 %0, ptr %checker, align 8, !dbg !165
  %checker1 = load i64, ptr %checker, align 8, !dbg !170, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !170
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !170
  %violations = load i64, ptr %field, align 8, !dbg !170
  %call = call i64 @List.len(i64 %violations), !dbg !170
  %len = alloca i64, align 8, !dbg !170
  store i64 %call, ptr %len, align 8, !dbg !170
    #dbg_declare(ptr %len, !168, !DIExpression(), !171)
  %count = alloca i64, align 8, !dbg !172
  store i64 %call, ptr %count, align 8, !dbg !172
    #dbg_declare(ptr %count, !169, !DIExpression(), !173)
  %gt = icmp sgt i64 %call, 0, !dbg !172
  %gt.i64 = zext i1 %gt to i64, !dbg !172
  %cond = trunc i64 %gt.i64 to i1, !dbg !172
  br i1 %cond, label %then, label %else, !dbg !172

then:                                             ; preds = %entry
  ret i64 1, !dbg !174

else:                                             ; preds = %entry
  br label %merge, !dbg !174

merge:                                            ; preds = %else
  ret i64 0, !dbg !175
}

declare i64 @List.len(i64)

define i64 @trust_checker_violation_count(i64 %0) !dbg !176 {
entry:
  %checker = alloca i64, align 8, !dbg !175
  store i64 %0, ptr %checker, align 8, !dbg !175
  %checker1 = load i64, ptr %checker, align 8, !dbg !180, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !180
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !180
  %violations = load i64, ptr %field, align 8, !dbg !180
  %call = call i64 @List.len(i64 %violations), !dbg !180
  %len = alloca i64, align 8, !dbg !180
  store i64 %call, ptr %len, align 8, !dbg !180
    #dbg_declare(ptr %len, !178, !DIExpression(), !181)
  %count = alloca i64, align 8, !dbg !182
  store i64 %call, ptr %count, align 8, !dbg !182
    #dbg_declare(ptr %count, !179, !DIExpression(), !183)
  ret i64 %call, !dbg !184
}

define i64 @trust_violation_format(i64 %0) !dbg !185 {
entry:
  %violation = alloca i64, align 8, !dbg !184
  store i64 %0, ptr %violation, align 8, !dbg !184
  %violation1 = load i64, ptr %violation, align 8, !dbg !190, !tbaa !5
  %s.ptr = inttoptr i64 %violation1 to ptr, !dbg !190
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !190
  %kind = load i64, ptr %field, align 8, !dbg !190
  %call = call i64 @trust_violation_kind_name(i64 %kind), !dbg !190
  %kind_name = alloca i64, align 8, !dbg !190
  store i64 %call, ptr %kind_name, align 8, !dbg !190
    #dbg_declare(ptr %kind_name, !187, !DIExpression(), !191)
  %violation2 = load i64, ptr %violation, align 8, !dbg !192, !tbaa !5
  %s.ptr3 = inttoptr i64 %violation2 to ptr, !dbg !192
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 4, !dbg !192
  %actual_level = load i64, ptr %field4, align 8, !dbg !192
  %call5 = call i64 @trust_level_name(i64 %actual_level), !dbg !192
  %actual = alloca i64, align 8, !dbg !192
  store i64 %call5, ptr %actual, align 8, !dbg !192
    #dbg_declare(ptr %actual, !188, !DIExpression(), !193)
  %violation6 = load i64, ptr %violation, align 8, !dbg !194, !tbaa !5
  %s.ptr7 = inttoptr i64 %violation6 to ptr, !dbg !194
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 5, !dbg !194
  %required_level = load i64, ptr %field8, align 8, !dbg !194
  %call9 = call i64 @trust_level_name(i64 %required_level), !dbg !194
  %required = alloca i64, align 8, !dbg !194
  store i64 %call9, ptr %required, align 8, !dbg !194
    #dbg_declare(ptr %required, !189, !DIExpression(), !195)
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), i64 %call), !dbg !196
  %concat10 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !196
  %violation11 = load i64, ptr %violation, align 8, !dbg !196, !tbaa !5
  %s.ptr12 = inttoptr i64 %violation11 to ptr, !dbg !196
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !196
  %source_line = load i64, ptr %field13, align 8, !dbg !196
  %istr = call i64 @__vela_i64_to_string(i64 %source_line), !dbg !196
  %concat14 = call i64 @__vela_string_concat(i64 %concat10, i64 %istr), !dbg !196
  %concat15 = call i64 @__vela_string_concat(i64 %concat14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !196
  %violation16 = load i64, ptr %violation, align 8, !dbg !196, !tbaa !5
  %s.ptr17 = inttoptr i64 %violation16 to ptr, !dbg !196
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 2, !dbg !196
  %source_col = load i64, ptr %field18, align 8, !dbg !196
  %istr19 = call i64 @__vela_i64_to_string(i64 %source_col), !dbg !196
  %concat20 = call i64 @__vela_string_concat(i64 %concat15, i64 %istr19), !dbg !196
  %concat21 = call i64 @__vela_string_concat(i64 %concat20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !196
  %violation22 = load i64, ptr %violation, align 8, !dbg !196, !tbaa !5
  %s.ptr23 = inttoptr i64 %violation22 to ptr, !dbg !196
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 3, !dbg !196
  %message = load i64, ptr %field24, align 8, !dbg !196
  %concat25 = call i64 @__vela_string_concat(i64 %concat21, i64 %message), !dbg !196
  %concat26 = call i64 @__vela_string_concat(i64 %concat25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !196
  %concat27 = call i64 @__vela_string_concat(i64 %concat26, i64 %call5), !dbg !196
  %concat28 = call i64 @__vela_string_concat(i64 %concat27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !196
  %concat29 = call i64 @__vela_string_concat(i64 %concat28, i64 %call9), !dbg !196
  %concat30 = call i64 @__vela_string_concat(i64 %concat29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !196
  ret i64 %concat30, !dbg !196
}

declare i64 @__vela_i64_to_string(i64)

define i64 @trust_checker_format_summary(i64 %0) !dbg !197 {
entry:
  %checker = alloca i64, align 8, !dbg !196
  store i64 %0, ptr %checker, align 8, !dbg !196
  %checker1 = load i64, ptr %checker, align 8, !dbg !202, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !202
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !202
  %violations = load i64, ptr %field, align 8, !dbg !202
  %call = call i64 @List.len(i64 %violations), !dbg !202
  %v_count = alloca i64, align 8, !dbg !202
  store i64 %call, ptr %v_count, align 8, !dbg !202
    #dbg_declare(ptr %v_count, !199, !DIExpression(), !203)
  %checker2 = load i64, ptr %checker, align 8, !dbg !204, !tbaa !5
  %s.ptr3 = inttoptr i64 %checker2 to ptr, !dbg !204
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !204
  %warnings = load i64, ptr %field4, align 8, !dbg !204
  %call5 = call i64 @List.len(i64 %warnings), !dbg !204
  %w_count = alloca i64, align 8, !dbg !204
  store i64 %call5, ptr %w_count, align 8, !dbg !204
    #dbg_declare(ptr %w_count, !200, !DIExpression(), !205)
  %checker6 = load i64, ptr %checker, align 8, !dbg !206, !tbaa !5
  %call7 = call i64 @trust_checker_effective_level(i64 %checker6), !dbg !206
  %call8 = call i64 @trust_level_name(i64 %call7), !dbg !206
  %eff = alloca i64, align 8, !dbg !206
  store i64 %call8, ptr %eff, align 8, !dbg !206
    #dbg_declare(ptr %eff, !201, !DIExpression(), !207)
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), i64 %call8), !dbg !208
  %concat9 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !208
  %istr = call i64 @__vela_i64_to_string(i64 %call), !dbg !208
  %concat10 = call i64 @__vela_string_concat(i64 %concat9, i64 %istr), !dbg !208
  %concat11 = call i64 @__vela_string_concat(i64 %concat10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !208
  %istr12 = call i64 @__vela_i64_to_string(i64 %call5), !dbg !208
  %concat13 = call i64 @__vela_string_concat(i64 %concat11, i64 %istr12), !dbg !208
  %concat14 = call i64 @__vela_string_concat(i64 %concat13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !208
  ret i64 %concat14, !dbg !208
}

define i64 @new_trust_check_result_ok() !dbg !209 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !210
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !210
  store i64 1, ptr %field, align 8, !dbg !210
  %call = call i64 @List.new(), !dbg !210
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !210
  store i64 %call, ptr %field1, align 8, !dbg !210
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !210
  ret i64 %struct.i64, !dbg !210
}

define i64 @new_trust_check_result_err(i64 %0) !dbg !211 {
entry:
  %violations = alloca i64, align 8, !dbg !210
  store i64 %0, ptr %violations, align 8, !dbg !210
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !212
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !212
  store i64 0, ptr %field, align 8, !dbg !212
  %violations1 = load i64, ptr %violations, align 8, !dbg !212, !tbaa !5
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !212
  store i64 %violations1, ptr %field2, align 8, !dbg !212
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !212
  ret i64 %struct.i64, !dbg !212
}

define i64 @trust_checker_get_result(i64 %0) !dbg !213 {
entry:
  %checker = alloca i64, align 8, !dbg !212
  store i64 %0, ptr %checker, align 8, !dbg !212
  %checker1 = load i64, ptr %checker, align 8, !dbg !217, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !217
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !217
  %violations = load i64, ptr %field, align 8, !dbg !217
  %call = call i64 @List.len(i64 %violations), !dbg !217
  %len = alloca i64, align 8, !dbg !217
  store i64 %call, ptr %len, align 8, !dbg !217
    #dbg_declare(ptr %len, !215, !DIExpression(), !218)
  %count = alloca i64, align 8, !dbg !219
  store i64 %call, ptr %count, align 8, !dbg !219
    #dbg_declare(ptr %count, !216, !DIExpression(), !220)
  %eq = icmp eq i64 %call, 0, !dbg !219
  %eq.i64 = zext i1 %eq to i64, !dbg !219
  %cond = trunc i64 %eq.i64 to i1, !dbg !219
  br i1 %cond, label %then, label %else, !dbg !219

then:                                             ; preds = %entry
  %call2 = call i64 @new_trust_check_result_ok(), !dbg !221
  ret i64 %call2, !dbg !221

else:                                             ; preds = %entry
  br label %merge, !dbg !221

merge:                                            ; preds = %else
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !222
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !222
  store i64 0, ptr %field3, align 8, !dbg !222
  %checker4 = load i64, ptr %checker, align 8, !dbg !222, !tbaa !5
  %s.ptr5 = inttoptr i64 %checker4 to ptr, !dbg !222
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !222
  %violations7 = load i64, ptr %field6, align 8, !dbg !222
  %field8 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !222
  store i64 %violations7, ptr %field8, align 8, !dbg !222
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !222
  ret i64 %struct.i64, !dbg !222
}

define i64 @trust_check_result_is_valid(i64 %0) !dbg !223 {
entry:
  %result = alloca i64, align 8, !dbg !222
  store i64 %0, ptr %result, align 8, !dbg !222
  %result1 = load i64, ptr %result, align 8, !dbg !224, !tbaa !5
  %s.ptr = inttoptr i64 %result1 to ptr, !dbg !224
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !224
  %is_valid = load i64, ptr %field, align 8, !dbg !224
  ret i64 %is_valid, !dbg !224
}

define i64 @trust_check_result_violation_count(i64 %0) !dbg !225 {
entry:
  %result = alloca i64, align 8, !dbg !224
  store i64 %0, ptr %result, align 8, !dbg !224
  %result1 = load i64, ptr %result, align 8, !dbg !229, !tbaa !5
  %s.ptr = inttoptr i64 %result1 to ptr, !dbg !229
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !229
  %violations = load i64, ptr %field, align 8, !dbg !229
  %call = call i64 @List.len(i64 %violations), !dbg !229
  %len = alloca i64, align 8, !dbg !229
  store i64 %call, ptr %len, align 8, !dbg !229
    #dbg_declare(ptr %len, !227, !DIExpression(), !230)
  %count = alloca i64, align 8, !dbg !231
  store i64 %call, ptr %count, align 8, !dbg !231
    #dbg_declare(ptr %count, !228, !DIExpression(), !232)
  ret i64 %call, !dbg !233
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/trust.vl", directory: ".")
!2 = distinct !DISubprogram(name: "trust_level_name", linkageName: "trust_level_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 107, column: 29, scope: !2)
!10 = !DILocation(line: 104, column: 30, scope: !2)
!11 = !DILocation(line: 105, column: 34, scope: !2)
!12 = !DILocation(line: 106, column: 33, scope: !2)
!13 = distinct !DISubprogram(name: "trust_level_rank", linkageName: "trust_level_rank", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!14 = !DILocation(line: 118, column: 29, scope: !13)
!15 = !DILocation(line: 115, column: 30, scope: !13)
!16 = !DILocation(line: 116, column: 34, scope: !13)
!17 = !DILocation(line: 117, column: 33, scope: !13)
!18 = distinct !DISubprogram(name: "trust_level_from_name", linkageName: "trust_level_from_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 126, column: 9, scope: !18)
!20 = !DILocation(line: 129, column: 9, scope: !18)
!21 = !DILocation(line: 132, column: 9, scope: !18)
!22 = !DILocation(line: 135, column: 9, scope: !18)
!23 = !DILocation(line: 137, column: 5, scope: !18)
!24 = distinct !DISubprogram(name: "trust_level_allows", linkageName: "trust_level_allows", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !25)
!25 = !{!26, !28}
!26 = !DILocalVariable(name: "ctx_rank", scope: !24, file: !1, line: 143, type: !27)
!27 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!28 = !DILocalVariable(name: "req_rank", scope: !24, file: !1, line: 144, type: !27)
!29 = !DILocation(line: 143, column: 5, scope: !24)
!30 = !DILocation(line: 143, scope: !24)
!31 = !DILocation(line: 144, column: 5, scope: !24)
!32 = !DILocation(line: 144, scope: !24)
!33 = !DILocation(line: 146, column: 9, scope: !24)
!34 = !DILocation(line: 148, column: 5, scope: !24)
!35 = distinct !DISubprogram(name: "trust_violation_kind_name", linkageName: "trust_violation_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = !DILocation(line: 166, column: 51, scope: !35)
!37 = !DILocation(line: 159, column: 52, scope: !35)
!38 = !DILocation(line: 160, column: 52, scope: !35)
!39 = !DILocation(line: 161, column: 47, scope: !35)
!40 = !DILocation(line: 162, column: 45, scope: !35)
!41 = !DILocation(line: 163, column: 57, scope: !35)
!42 = !DILocation(line: 164, column: 54, scope: !35)
!43 = !DILocation(line: 165, column: 52, scope: !35)
!44 = distinct !DISubprogram(name: "new_trust_context", linkageName: "new_trust_context", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 177, column: 5, scope: !44)
!46 = distinct !DISubprogram(name: "new_trust_checker", linkageName: "new_trust_checker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 191, column: 5, scope: !46)
!48 = distinct !DISubprogram(name: "trust_checker_set_module", linkageName: "trust_checker_set_module", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = !DILocation(line: 206, column: 21, scope: !48)
!50 = distinct !DISubprogram(name: "trust_checker_enter_function", linkageName: "trust_checker_enter_function", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = !DILocation(line: 220, column: 21, scope: !50)
!52 = distinct !DISubprogram(name: "trust_checker_exit_function", linkageName: "trust_checker_exit_function", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 234, column: 21, scope: !52)
!54 = distinct !DISubprogram(name: "trust_checker_enter_unsafe", linkageName: "trust_checker_enter_unsafe", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!55 = !DILocation(line: 254, column: 30, scope: !54)
!56 = !DILocation(line: 255, column: 28, scope: !54)
!57 = !DILocation(line: 256, column: 25, scope: !54)
!58 = !DILocation(line: 257, column: 26, scope: !54)
!59 = !DILocation(line: 258, column: 21, scope: !54)
!60 = distinct !DISubprogram(name: "trust_checker_exit_unsafe", linkageName: "trust_checker_exit_unsafe", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!61 = !DILocation(line: 273, column: 9, scope: !60)
!62 = !DILocation(line: 275, column: 26, scope: !60)
!63 = !DILocation(line: 277, column: 25, scope: !60)
!64 = !DILocation(line: 286, column: 34, scope: !60)
!65 = !DILocation(line: 287, column: 32, scope: !60)
!66 = !DILocation(line: 288, column: 29, scope: !60)
!67 = !DILocation(line: 289, column: 9, scope: !60)
!68 = !DILocation(line: 291, column: 21, scope: !60)
!69 = distinct !DISubprogram(name: "effective_level_of_context", linkageName: "effective_level_of_context", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !70)
!70 = !{!71, !72, !73, !74, !75}
!71 = !DILocalVariable(name: "best", scope: !69, file: !1, line: 310, type: !27)
!72 = !DILocalVariable(name: "fn_rank", scope: !69, file: !1, line: 311, type: !27)
!73 = !DILocalVariable(name: "best_rank", scope: !69, file: !1, line: 312, type: !27)
!74 = !DILocalVariable(name: "blk_rank", scope: !69, file: !1, line: 316, type: !27)
!75 = !DILocalVariable(name: "best_rank2", scope: !69, file: !1, line: 317, type: !27)
!76 = !DILocation(line: 310, column: 5, scope: !69)
!77 = !DILocation(line: 310, scope: !69)
!78 = !DILocation(line: 311, column: 5, scope: !69)
!79 = !DILocation(line: 311, scope: !69)
!80 = !DILocation(line: 312, column: 5, scope: !69)
!81 = !DILocation(line: 312, scope: !69)
!82 = !DILocation(line: 314, column: 14, scope: !69)
!83 = !DILocation(line: 316, column: 5, scope: !69)
!84 = !DILocation(line: 316, scope: !69)
!85 = !DILocation(line: 317, column: 5, scope: !69)
!86 = !DILocation(line: 317, scope: !69)
!87 = !DILocation(line: 319, column: 14, scope: !69)
!88 = !DILocation(line: 321, column: 5, scope: !69)
!89 = distinct !DISubprogram(name: "trust_checker_effective_level", linkageName: "trust_checker_effective_level", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!90 = !DILocation(line: 327, column: 5, scope: !89)
!91 = distinct !DISubprogram(name: "trust_checker_check_call", linkageName: "trust_checker_check_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !92)
!92 = !{!93, !94, !95, !96}
!93 = !DILocalVariable(name: "effective", scope: !91, file: !1, line: 338, type: !27)
!94 = !DILocalVariable(name: "eff_name", scope: !91, file: !1, line: 340, type: !27)
!95 = !DILocalVariable(name: "req_name", scope: !91, file: !1, line: 341, type: !27)
!96 = !DILocalVariable(name: "v", scope: !91, file: !1, line: 342, type: !27)
!97 = !DILocation(line: 338, column: 5, scope: !91)
!98 = !DILocation(line: 338, scope: !91)
!99 = !DILocation(line: 340, column: 9, scope: !91)
!100 = !DILocation(line: 340, scope: !91)
!101 = !DILocation(line: 341, column: 9, scope: !91)
!102 = !DILocation(line: 341, scope: !91)
!103 = !DILocation(line: 342, column: 9, scope: !91)
!104 = !DILocation(line: 342, scope: !91)
!105 = distinct !DISubprogram(name: "trust_checker_check_unsafe_block", linkageName: "trust_checker_check_unsafe_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !106)
!106 = !{!107, !108, !109, !110, !111}
!107 = !DILocalVariable(name: "effective", scope: !105, file: !1, line: 358, type: !27)
!108 = !DILocalVariable(name: "block_rank", scope: !105, file: !1, line: 359, type: !27)
!109 = !DILocalVariable(name: "v", scope: !105, file: !1, line: 361, type: !27)
!110 = !DILocalVariable(name: "reason_len", scope: !105, file: !1, line: 371, type: !27)
!111 = !DILocalVariable(name: "v2", scope: !105, file: !1, line: 373, type: !27)
!112 = !DILocation(line: 358, column: 5, scope: !105)
!113 = !DILocation(line: 358, scope: !105)
!114 = !DILocation(line: 359, column: 5, scope: !105)
!115 = !DILocation(line: 359, scope: !105)
!116 = !DILocation(line: 361, column: 9, scope: !105)
!117 = !DILocation(line: 361, scope: !105)
!118 = !DILocation(line: 371, column: 5, scope: !105)
!119 = !DILocation(line: 371, scope: !105)
!120 = !DILocation(line: 373, column: 9, scope: !105)
!121 = !DILocation(line: 373, scope: !105)
!122 = distinct !DISubprogram(name: "trust_checker_check_ffi_call", linkageName: "trust_checker_check_ffi_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !123)
!123 = !{!124, !125, !126}
!124 = !DILocalVariable(name: "effective", scope: !122, file: !1, line: 389, type: !27)
!125 = !DILocalVariable(name: "eff_name", scope: !122, file: !1, line: 391, type: !27)
!126 = !DILocalVariable(name: "v", scope: !122, file: !1, line: 392, type: !27)
!127 = !DILocation(line: 389, column: 5, scope: !122)
!128 = !DILocation(line: 389, scope: !122)
!129 = !DILocation(line: 391, column: 9, scope: !122)
!130 = !DILocation(line: 391, scope: !122)
!131 = !DILocation(line: 392, column: 9, scope: !122)
!132 = !DILocation(line: 392, scope: !122)
!133 = distinct !DISubprogram(name: "trust_checker_check_syscall", linkageName: "trust_checker_check_syscall", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !134)
!134 = !{!135, !136, !137}
!135 = !DILocalVariable(name: "effective", scope: !133, file: !1, line: 407, type: !27)
!136 = !DILocalVariable(name: "eff_name", scope: !133, file: !1, line: 409, type: !27)
!137 = !DILocalVariable(name: "v", scope: !133, file: !1, line: 410, type: !27)
!138 = !DILocation(line: 407, column: 5, scope: !133)
!139 = !DILocation(line: 407, scope: !133)
!140 = !DILocation(line: 409, column: 9, scope: !133)
!141 = !DILocation(line: 409, scope: !133)
!142 = !DILocation(line: 410, column: 9, scope: !133)
!143 = !DILocation(line: 410, scope: !133)
!144 = distinct !DISubprogram(name: "trust_checker_check_internal_op", linkageName: "trust_checker_check_internal_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !145)
!145 = !{!146, !147, !148}
!146 = !DILocalVariable(name: "effective", scope: !144, file: !1, line: 426, type: !27)
!147 = !DILocalVariable(name: "eff_name", scope: !144, file: !1, line: 428, type: !27)
!148 = !DILocalVariable(name: "v", scope: !144, file: !1, line: 429, type: !27)
!149 = !DILocation(line: 426, column: 5, scope: !144)
!150 = !DILocation(line: 426, scope: !144)
!151 = !DILocation(line: 428, column: 9, scope: !144)
!152 = !DILocation(line: 428, scope: !144)
!153 = !DILocation(line: 429, column: 9, scope: !144)
!154 = !DILocation(line: 429, scope: !144)
!155 = distinct !DISubprogram(name: "trust_checker_propagates_ffi", linkageName: "trust_checker_propagates_ffi", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !156)
!156 = !{!157, !158}
!157 = !DILocalVariable(name: "effective", scope: !155, file: !1, line: 449, type: !27)
!158 = !DILocalVariable(name: "rank", scope: !155, file: !1, line: 450, type: !27)
!159 = !DILocation(line: 449, column: 5, scope: !155)
!160 = !DILocation(line: 449, scope: !155)
!161 = !DILocation(line: 450, column: 5, scope: !155)
!162 = !DILocation(line: 450, scope: !155)
!163 = !DILocation(line: 452, column: 9, scope: !155)
!164 = !DILocation(line: 455, column: 9, scope: !155)
!165 = !DILocation(line: 457, column: 5, scope: !155)
!166 = distinct !DISubprogram(name: "trust_checker_has_violations", linkageName: "trust_checker_has_violations", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !167)
!167 = !{!168, !169}
!168 = !DILocalVariable(name: "len", scope: !166, file: !1, line: 462, type: !27)
!169 = !DILocalVariable(name: "count", scope: !166, file: !1, line: 463, type: !27)
!170 = !DILocation(line: 462, column: 5, scope: !166)
!171 = !DILocation(line: 462, scope: !166)
!172 = !DILocation(line: 463, column: 5, scope: !166)
!173 = !DILocation(line: 463, scope: !166)
!174 = !DILocation(line: 465, column: 9, scope: !166)
!175 = !DILocation(line: 467, column: 5, scope: !166)
!176 = distinct !DISubprogram(name: "trust_checker_violation_count", linkageName: "trust_checker_violation_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !177)
!177 = !{!178, !179}
!178 = !DILocalVariable(name: "len", scope: !176, file: !1, line: 472, type: !27)
!179 = !DILocalVariable(name: "count", scope: !176, file: !1, line: 473, type: !27)
!180 = !DILocation(line: 472, column: 5, scope: !176)
!181 = !DILocation(line: 472, scope: !176)
!182 = !DILocation(line: 473, column: 5, scope: !176)
!183 = !DILocation(line: 473, scope: !176)
!184 = !DILocation(line: 474, column: 5, scope: !176)
!185 = distinct !DISubprogram(name: "trust_violation_format", linkageName: "trust_violation_format", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !186)
!186 = !{!187, !188, !189}
!187 = !DILocalVariable(name: "kind_name", scope: !185, file: !1, line: 484, type: !27)
!188 = !DILocalVariable(name: "actual", scope: !185, file: !1, line: 485, type: !27)
!189 = !DILocalVariable(name: "required", scope: !185, file: !1, line: 486, type: !27)
!190 = !DILocation(line: 484, column: 5, scope: !185)
!191 = !DILocation(line: 484, scope: !185)
!192 = !DILocation(line: 485, column: 5, scope: !185)
!193 = !DILocation(line: 485, scope: !185)
!194 = !DILocation(line: 486, column: 5, scope: !185)
!195 = !DILocation(line: 486, scope: !185)
!196 = !DILocation(line: 487, column: 5, scope: !185)
!197 = distinct !DISubprogram(name: "trust_checker_format_summary", linkageName: "trust_checker_format_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !198)
!198 = !{!199, !200, !201}
!199 = !DILocalVariable(name: "v_count", scope: !197, file: !1, line: 493, type: !27)
!200 = !DILocalVariable(name: "w_count", scope: !197, file: !1, line: 494, type: !27)
!201 = !DILocalVariable(name: "eff", scope: !197, file: !1, line: 495, type: !27)
!202 = !DILocation(line: 493, column: 5, scope: !197)
!203 = !DILocation(line: 493, scope: !197)
!204 = !DILocation(line: 494, column: 5, scope: !197)
!205 = !DILocation(line: 494, scope: !197)
!206 = !DILocation(line: 495, column: 5, scope: !197)
!207 = !DILocation(line: 495, scope: !197)
!208 = !DILocation(line: 496, column: 5, scope: !197)
!209 = distinct !DISubprogram(name: "new_trust_check_result_ok", linkageName: "new_trust_check_result_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!210 = !DILocation(line: 506, column: 5, scope: !209)
!211 = distinct !DISubprogram(name: "new_trust_check_result_err", linkageName: "new_trust_check_result_err", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!212 = !DILocation(line: 515, column: 5, scope: !211)
!213 = distinct !DISubprogram(name: "trust_checker_get_result", linkageName: "trust_checker_get_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !214)
!214 = !{!215, !216}
!215 = !DILocalVariable(name: "len", scope: !213, file: !1, line: 524, type: !27)
!216 = !DILocalVariable(name: "count", scope: !213, file: !1, line: 525, type: !27)
!217 = !DILocation(line: 524, column: 5, scope: !213)
!218 = !DILocation(line: 524, scope: !213)
!219 = !DILocation(line: 525, column: 5, scope: !213)
!220 = !DILocation(line: 525, scope: !213)
!221 = !DILocation(line: 527, column: 9, scope: !213)
!222 = !DILocation(line: 529, column: 5, scope: !213)
!223 = distinct !DISubprogram(name: "trust_check_result_is_valid", linkageName: "trust_check_result_is_valid", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!224 = !DILocation(line: 538, column: 5, scope: !223)
!225 = distinct !DISubprogram(name: "trust_check_result_violation_count", linkageName: "trust_check_result_violation_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !226)
!226 = !{!227, !228}
!227 = !DILocalVariable(name: "len", scope: !225, file: !1, line: 544, type: !27)
!228 = !DILocalVariable(name: "count", scope: !225, file: !1, line: 545, type: !27)
!229 = !DILocation(line: 544, column: 5, scope: !225)
!230 = !DILocation(line: 544, scope: !225)
!231 = !DILocation(line: 545, column: 5, scope: !225)
!232 = !DILocation(line: 545, scope: !225)
!233 = !DILocation(line: 546, column: 5, scope: !225)
