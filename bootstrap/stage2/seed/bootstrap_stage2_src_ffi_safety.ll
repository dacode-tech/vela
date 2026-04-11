; ModuleID = 'bootstrap/stage2/src/ffi/safety.vl'
source_filename = "bootstrap/stage2/src/ffi/safety.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"none\00" }>
@.vstr.1 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"canary\00" }>
@.vstr.2 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"full\00" }>
@.vstr.3 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"RawFFIWithoutForeignBlock\00" }>
@.vstr.4 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"MissingArenaIsolation\00" }>
@.vstr.5 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"PointerWithoutValidation\00" }>
@.vstr.6 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"NoSafeWrapper\00" }>
@.vstr.7 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"FFIWithoutTrustTier\00" }>
@.vstr.8 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"DirectFFIInPublicAPI\00" }>
@.vstr.9 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"ArenaNotDestroyed\00" }>
@.vstr.10 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"CanaryCheckSkipped\00" }>
@.vstr.11 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"FFI call outside foreign block\00" }>
@.vstr.12 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"FFI call without trust(ffi) annotation\00" }>
@.vstr.13 = internal constant <{ i64, [49 x i8] }> <{ i64 48, [49 x i8] c"FFI call passes pointers without arena isolation\00" }>
@.vstr.14 = internal constant <{ i64, [54 x i8] }> <{ i64 53, [54 x i8] c"FFI call has pointer args but check level is not full\00" }>
@.vstr.15 = internal constant <{ i64, [44 x i8] }> <{ i64 43, [44 x i8] c"FFI call not inside a safe wrapper function\00" }>
@.vstr.16 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"FFI call exposed directly without safe wrapper\00" }>
@.vstr.17 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"FFI arena still active after scope exit\00" }>
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [45 x i8] }> <{ i64 44, [45 x i8] c"canary checks disabled but FFI calls present\00" }>
@.vstr.20 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.21 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"ffi-safety(\00" }>
@.vstr.22 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c") at \00" }>
@.vstr.23 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.24 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" -- \00" }>
@.vstr.25 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"FFISafetyChecker(level=\00" }>
@.vstr.26 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c", boundaries=\00" }>
@.vstr.27 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c", arenas=\00" }>
@.vstr.28 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c", violations=\00" }>
@.vstr.29 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c", warnings=\00" }>
@.vstr.30 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>

define i64 @FFICheckLevel.None() {
entry:
  ret i64 0
}

define i64 @FFICheckLevel.CanaryOnly() {
entry:
  ret i64 1
}

define i64 @FFICheckLevel.Full() {
entry:
  ret i64 2
}

define i64 @FFISafetyViolationKind.RawFFIWithoutForeignBlock() {
entry:
  ret i64 0
}

define i64 @FFISafetyViolationKind.MissingArenaIsolation() {
entry:
  ret i64 1
}

define i64 @FFISafetyViolationKind.PointerWithoutValidation() {
entry:
  ret i64 2
}

define i64 @FFISafetyViolationKind.NoSafeWrapper() {
entry:
  ret i64 3
}

define i64 @FFISafetyViolationKind.FFIWithoutTrustTier() {
entry:
  ret i64 4
}

define i64 @FFISafetyViolationKind.DirectFFIInPublicAPI() {
entry:
  ret i64 5
}

define i64 @FFISafetyViolationKind.ArenaNotDestroyed() {
entry:
  ret i64 6
}

define i64 @FFISafetyViolationKind.CanaryCheckSkipped() {
entry:
  ret i64 7
}

define i64 @FFISafetyViolation.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @FFISafetyViolation.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFISafetyViolation.__field_get_source_line(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %source_line = load i64, ptr %f.ptr, align 8
  ret i64 %source_line
}

define i64 @FFISafetyViolation.__field_set_source_line(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFISafetyViolation.__field_get_source_col(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %source_col = load i64, ptr %f.ptr, align 8
  ret i64 %source_col
}

define i64 @FFISafetyViolation.__field_set_source_col(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFISafetyViolation.__field_get_message(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %message = load i64, ptr %f.ptr, align 8
  ret i64 %message
}

define i64 @FFISafetyViolation.__field_set_message(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFISafetyViolation.__field_get_call_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %call_name = load i64, ptr %f.ptr, align 8
  ret i64 %call_name
}

define i64 @FFISafetyViolation.__field_set_call_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIBoundary.__field_get_call_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %call_name = load i64, ptr %f.ptr, align 8
  ret i64 %call_name
}

define i64 @FFIBoundary.__field_set_call_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIBoundary.__field_get_source_line(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %source_line = load i64, ptr %f.ptr, align 8
  ret i64 %source_line
}

define i64 @FFIBoundary.__field_set_source_line(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIBoundary.__field_get_source_col(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %source_col = load i64, ptr %f.ptr, align 8
  ret i64 %source_col
}

define i64 @FFIBoundary.__field_set_source_col(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIBoundary.__field_get_trust_level(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %trust_level = load i64, ptr %f.ptr, align 8
  ret i64 %trust_level
}

define i64 @FFIBoundary.__field_set_trust_level(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIBoundary.__field_get_has_reason(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %has_reason = load i64, ptr %f.ptr, align 8
  ret i64 %has_reason
}

define i64 @FFIBoundary.__field_set_has_reason(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIBoundary.__field_get_reason(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %reason = load i64, ptr %f.ptr, align 8
  ret i64 %reason
}

define i64 @FFIBoundary.__field_set_reason(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIBoundary.__field_get_uses_ffi_arena(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %uses_ffi_arena = load i64, ptr %f.ptr, align 8
  ret i64 %uses_ffi_arena
}

define i64 @FFIBoundary.__field_set_uses_ffi_arena(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIBoundary.__field_get_ffi_arena_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %ffi_arena_id = load i64, ptr %f.ptr, align 8
  ret i64 %ffi_arena_id
}

define i64 @FFIBoundary.__field_set_ffi_arena_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIBoundary.__field_get_pointer_args(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  %pointer_args = load i64, ptr %f.ptr, align 8
  ret i64 %pointer_args
}

define i64 @FFIBoundary.__field_set_pointer_args(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIBoundary.__field_get_needs_pre_check(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  %needs_pre_check = load i64, ptr %f.ptr, align 8
  ret i64 %needs_pre_check
}

define i64 @FFIBoundary.__field_set_needs_pre_check(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIBoundary.__field_get_needs_post_check(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  %needs_post_check = load i64, ptr %f.ptr, align 8
  ret i64 %needs_post_check
}

define i64 @FFIBoundary.__field_set_needs_post_check(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIBoundary.__field_get_needs_canary(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11
  %needs_canary = load i64, ptr %f.ptr, align 8
  ret i64 %needs_canary
}

define i64 @FFIBoundary.__field_set_needs_canary(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIBoundary.__field_get_in_foreign_block(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12
  %in_foreign_block = load i64, ptr %f.ptr, align 8
  ret i64 %in_foreign_block
}

define i64 @FFIBoundary.__field_set_in_foreign_block(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIBoundary.__field_get_in_safe_wrapper(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 13
  %in_safe_wrapper = load i64, ptr %f.ptr, align 8
  ret i64 %in_safe_wrapper
}

define i64 @FFIBoundary.__field_set_in_safe_wrapper(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 13
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIArenaInfo.__field_get_arena_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %arena_id = load i64, ptr %f.ptr, align 8
  ret i64 %arena_id
}

define i64 @FFIArenaInfo.__field_set_arena_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIArenaInfo.__field_get_size_bytes(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %size_bytes = load i64, ptr %f.ptr, align 8
  ret i64 %size_bytes
}

define i64 @FFIArenaInfo.__field_set_size_bytes(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIArenaInfo.__field_get_has_guard_pages(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %has_guard_pages = load i64, ptr %f.ptr, align 8
  ret i64 %has_guard_pages
}

define i64 @FFIArenaInfo.__field_set_has_guard_pages(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIArenaInfo.__field_get_is_active(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %is_active = load i64, ptr %f.ptr, align 8
  ret i64 %is_active
}

define i64 @FFIArenaInfo.__field_set_is_active(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIArenaInfo.__field_get_call_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %call_count = load i64, ptr %f.ptr, align 8
  ret i64 %call_count
}

define i64 @FFIArenaInfo.__field_set_call_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFISafetyChecker.__field_get_check_level(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %check_level = load i64, ptr %f.ptr, align 8
  ret i64 %check_level
}

define i64 @FFISafetyChecker.__field_set_check_level(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFISafetyChecker.__field_get_boundaries(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %boundaries = load i64, ptr %f.ptr, align 8
  ret i64 %boundaries
}

define i64 @FFISafetyChecker.__field_set_boundaries(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFISafetyChecker.__field_get_arenas(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %arenas = load i64, ptr %f.ptr, align 8
  ret i64 %arenas
}

define i64 @FFISafetyChecker.__field_set_arenas(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFISafetyChecker.__field_get_violations(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %violations = load i64, ptr %f.ptr, align 8
  ret i64 %violations
}

define i64 @FFISafetyChecker.__field_set_violations(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFISafetyChecker.__field_get_warnings(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %warnings = load i64, ptr %f.ptr, align 8
  ret i64 %warnings
}

define i64 @FFISafetyChecker.__field_set_warnings(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFISafetyChecker.__field_get_next_arena_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %next_arena_id = load i64, ptr %f.ptr, align 8
  ret i64 %next_arena_id
}

define i64 @FFISafetyChecker.__field_set_next_arena_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFISafetyChecker.__field_get_foreign_block_depth(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %foreign_block_depth = load i64, ptr %f.ptr, align 8
  ret i64 %foreign_block_depth
}

define i64 @FFISafetyChecker.__field_set_foreign_block_depth(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFISafetyChecker.__field_get_safe_wrapper_depth(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %safe_wrapper_depth = load i64, ptr %f.ptr, align 8
  ret i64 %safe_wrapper_depth
}

define i64 @FFISafetyChecker.__field_set_safe_wrapper_depth(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFISafetyChecker.__field_get_validated(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  %validated = load i64, ptr %f.ptr, align 8
  ret i64 %validated
}

define i64 @FFISafetyChecker.__field_set_validated(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @ffi_check_level_name(i64 %0) !dbg !2 {
entry:
  %level = alloca i64, align 8
  store i64 %0, ptr %level, align 8
  %level1 = load i64, ptr %level, align 8
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %level1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !5
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !6

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !6
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !6

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !7

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !7
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !7

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !5
}

define internal i1 @check_level_needs_canary(i64 %0) !dbg !8 {
entry:
  %level = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %level, align 8, !dbg !5
  %level1 = load i64, ptr %level, align 8, !dbg !5
  %match.res = alloca i64, align 8, !dbg !5
  store i64 0, ptr %match.res, align 8, !dbg !5
  %tag = and i64 %level1, 255, !dbg !5
  %match.cmp = icmp eq i64 %tag, 0, !dbg !5
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !5

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !9
  %r.i1 = trunc i64 %match.val to i1, !dbg !9
  ret i1 %r.i1, !dbg !9

match.arm:                                        ; preds = %entry
  ret i1 false, !dbg !10

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !10
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !10

match.arm2:                                       ; preds = %match.next
  ret i1 true, !dbg !11

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !11
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !11

match.arm5:                                       ; preds = %match.next4
  ret i1 true, !dbg !9
}

define internal i1 @check_level_needs_full(i64 %0) !dbg !12 {
entry:
  %level = alloca i64, align 8, !dbg !9
  store i64 %0, ptr %level, align 8, !dbg !9
  %level1 = load i64, ptr %level, align 8, !dbg !9
  %match.res = alloca i64, align 8, !dbg !9
  store i64 0, ptr %match.res, align 8, !dbg !9
  %tag = and i64 %level1, 255, !dbg !9
  %match.cmp = icmp eq i64 %tag, 2, !dbg !9
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !9

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !13
  %r.i1 = trunc i64 %match.val to i1, !dbg !13
  ret i1 %r.i1, !dbg !13

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !14

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !14

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !13
}

define ptr @ffi_violation_kind_name(i64 %0) !dbg !15 {
entry:
  %kind = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %kind, align 8, !dbg !13
  %kind1 = load i64, ptr %kind, align 8, !dbg !13
  %match.res = alloca i64, align 8, !dbg !13
  store i64 0, ptr %match.res, align 8, !dbg !13
  %tag = and i64 %kind1, 255, !dbg !13
  %match.cmp = icmp eq i64 %tag, 0, !dbg !13
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !13

match.end:                                        ; preds = %match.next19
  %match.val = load i64, ptr %match.res, align 8, !dbg !16
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !16
  ret ptr %ret.ptr, !dbg !16

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !17

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !17
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !17

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !18

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !18
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !18

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !19

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !19
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !19

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !20

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !20
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !20

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !21

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !21
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !21

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !22

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !22
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !22

match.arm17:                                      ; preds = %match.next16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !23

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !23
  br i1 %match.cmp21, label %match.arm20, label %match.end, !dbg !23

match.arm20:                                      ; preds = %match.next19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !16
}

define internal i1 @ffi_violation_is_warning(i64 %0) !dbg !24 {
entry:
  %kind = alloca i64, align 8, !dbg !16
  store i64 %0, ptr %kind, align 8, !dbg !16
  %kind1 = load i64, ptr %kind, align 8, !dbg !16
  %match.res = alloca i64, align 8, !dbg !16
  store i64 0, ptr %match.res, align 8, !dbg !16
  %tag = and i64 %kind1, 255, !dbg !16
  %match.cmp = icmp eq i64 %tag, 3, !dbg !16
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !16

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !25
  %r.i1 = trunc i64 %match.val to i1, !dbg !25
  ret i1 %r.i1, !dbg !25

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !26

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 6, !dbg !26
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !26

match.arm2:                                       ; preds = %match.next
  ret i1 true, !dbg !27

match.next4:                                      ; preds = %match.next
  br label %match.arm5, !dbg !27

match.arm5:                                       ; preds = %match.next4
  ret i1 false, !dbg !25
}

define ptr @ffi_safety_checker_new(i64 %0) !dbg !28 {
entry:
  %level = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %level, align 8, !dbg !25
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !29
  %level1 = load i64, ptr %level, align 8, !dbg !29
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !29
  store i64 %level1, ptr %field, align 8, !dbg !29
  %call = call i64 @List.new(), !dbg !29
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !29
  store i64 %call, ptr %field2, align 8, !dbg !29
  %call3 = call i64 @List.new(), !dbg !29
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !29
  store i64 %call3, ptr %field4, align 8, !dbg !29
  %call5 = call i64 @List.new(), !dbg !29
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !29
  store i64 %call5, ptr %field6, align 8, !dbg !29
  %call7 = call i64 @List.new(), !dbg !29
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !29
  store i64 %call7, ptr %field8, align 8, !dbg !29
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !29
  store i64 1, ptr %field9, align 8, !dbg !29
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !29
  store i64 0, ptr %field10, align 8, !dbg !29
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !29
  store i64 0, ptr %field11, align 8, !dbg !29
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !29
  store i64 0, ptr %field12, align 8, !dbg !29
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !29
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !29
  ret ptr %ret.ptr, !dbg !29
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define void @ffi_safety_checker_enter_foreign_block(ptr %0) !dbg !30 {
entry:
  %checker = alloca ptr, align 8, !dbg !29
  store ptr %0, ptr %checker, align 8, !dbg !29
  %checker1 = load ptr, ptr %checker, align 8, !dbg !31
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !31
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !31
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !31
  %foreign_block_depth = load i64, ptr %field, align 8, !dbg !31
  %add = add i64 %foreign_block_depth, 1, !dbg !31
  %checker2 = load ptr, ptr %checker, align 8, !dbg !31
  %v.i643 = ptrtoint ptr %checker2 to i64, !dbg !31
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !31
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 6, !dbg !31
  store i64 %add, ptr %field5, align 8, !dbg !31
  ret void, !dbg !31
}

define void @ffi_safety_checker_exit_foreign_block(ptr %0) !dbg !32 {
entry:
  %checker = alloca ptr, align 8, !dbg !31
  store ptr %0, ptr %checker, align 8, !dbg !31
  %checker1 = load ptr, ptr %checker, align 8, !dbg !31
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !31
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !31
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !31
  %foreign_block_depth = load i64, ptr %field, align 8, !dbg !31
  %gt = icmp sgt i64 %foreign_block_depth, 0, !dbg !31
  %gt.i64 = zext i1 %gt to i64, !dbg !31
  %cond = trunc i64 %gt.i64 to i1, !dbg !31
  br i1 %cond, label %then, label %else, !dbg !31

then:                                             ; preds = %entry
  %checker2 = load ptr, ptr %checker, align 8, !dbg !33
  %v.i643 = ptrtoint ptr %checker2 to i64, !dbg !33
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !33
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 6, !dbg !33
  %foreign_block_depth6 = load i64, ptr %field5, align 8, !dbg !33
  %sub = sub i64 %foreign_block_depth6, 1, !dbg !33
  %checker7 = load ptr, ptr %checker, align 8, !dbg !33
  %v.i648 = ptrtoint ptr %checker7 to i64, !dbg !33
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !33
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 6, !dbg !33
  store i64 %sub, ptr %field10, align 8, !dbg !33
  br label %merge, !dbg !33

else:                                             ; preds = %entry
  br label %merge, !dbg !33

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %sub, %then ], [ 0, %else ], !dbg !33
  ret void, !dbg !33
}

define void @ffi_safety_checker_enter_safe_wrapper(ptr %0) !dbg !34 {
entry:
  %checker = alloca ptr, align 8, !dbg !33
  store ptr %0, ptr %checker, align 8, !dbg !33
  %checker1 = load ptr, ptr %checker, align 8, !dbg !35
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !35
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !35
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !35
  %safe_wrapper_depth = load i64, ptr %field, align 8, !dbg !35
  %add = add i64 %safe_wrapper_depth, 1, !dbg !35
  %checker2 = load ptr, ptr %checker, align 8, !dbg !35
  %v.i643 = ptrtoint ptr %checker2 to i64, !dbg !35
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !35
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 7, !dbg !35
  store i64 %add, ptr %field5, align 8, !dbg !35
  ret void, !dbg !35
}

define void @ffi_safety_checker_exit_safe_wrapper(ptr %0) !dbg !36 {
entry:
  %checker = alloca ptr, align 8, !dbg !35
  store ptr %0, ptr %checker, align 8, !dbg !35
  %checker1 = load ptr, ptr %checker, align 8, !dbg !35
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !35
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !35
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !35
  %safe_wrapper_depth = load i64, ptr %field, align 8, !dbg !35
  %gt = icmp sgt i64 %safe_wrapper_depth, 0, !dbg !35
  %gt.i64 = zext i1 %gt to i64, !dbg !35
  %cond = trunc i64 %gt.i64 to i1, !dbg !35
  br i1 %cond, label %then, label %else, !dbg !35

then:                                             ; preds = %entry
  %checker2 = load ptr, ptr %checker, align 8, !dbg !37
  %v.i643 = ptrtoint ptr %checker2 to i64, !dbg !37
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !37
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 7, !dbg !37
  %safe_wrapper_depth6 = load i64, ptr %field5, align 8, !dbg !37
  %sub = sub i64 %safe_wrapper_depth6, 1, !dbg !37
  %checker7 = load ptr, ptr %checker, align 8, !dbg !37
  %v.i648 = ptrtoint ptr %checker7 to i64, !dbg !37
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !37
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 7, !dbg !37
  store i64 %sub, ptr %field10, align 8, !dbg !37
  br label %merge, !dbg !37

else:                                             ; preds = %entry
  br label %merge, !dbg !37

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %sub, %then ], [ 0, %else ], !dbg !37
  ret void, !dbg !37
}

define void @ffi_safety_checker_register_call(ptr %0, ptr %1, i64 %2, i64 %3, i64 %4, i1 %5, i1 %6, ptr %7, i64 %8) !dbg !38 {
entry:
  %checker = alloca ptr, align 8, !dbg !37
  store ptr %0, ptr %checker, align 8, !dbg !37
  %name = alloca ptr, align 8, !dbg !37
  store ptr %1, ptr %name, align 8, !dbg !37
  %line = alloca i64, align 8, !dbg !37
  store i64 %2, ptr %line, align 8, !dbg !37
  %col = alloca i64, align 8, !dbg !37
  store i64 %3, ptr %col, align 8, !dbg !37
  %pointer_arg_count = alloca i64, align 8, !dbg !37
  store i64 %4, ptr %pointer_arg_count, align 8, !dbg !37
  %has_trust = alloca i64, align 8, !dbg !37
  %p.i64 = zext i1 %5 to i64, !dbg !37
  store i64 %p.i64, ptr %has_trust, align 8, !dbg !37
  %has_reason = alloca i64, align 8, !dbg !37
  %p.i641 = zext i1 %6 to i64, !dbg !37
  store i64 %p.i641, ptr %has_reason, align 8, !dbg !37
  %reason = alloca ptr, align 8, !dbg !37
  store ptr %7, ptr %reason, align 8, !dbg !37
  %arena_id = alloca i64, align 8, !dbg !37
  store i64 %8, ptr %arena_id, align 8, !dbg !37
  %checker2 = load ptr, ptr %checker, align 8, !dbg !52
  %v.i64 = ptrtoint ptr %checker2 to i64, !dbg !52
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !52
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !52
  %foreign_block_depth = load i64, ptr %field, align 8, !dbg !52
  %gt = icmp sgt i64 %foreign_block_depth, 0, !dbg !52
  %gt.i64 = zext i1 %gt to i64, !dbg !52
  %in_block = alloca i64, align 8, !dbg !52
  store i64 %gt.i64, ptr %in_block, align 8, !dbg !52
    #dbg_declare(ptr %in_block, !40, !DIExpression(), !53)
  %checker3 = load ptr, ptr %checker, align 8, !dbg !54
  %v.i644 = ptrtoint ptr %checker3 to i64, !dbg !54
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !54
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 7, !dbg !54
  %safe_wrapper_depth = load i64, ptr %field6, align 8, !dbg !54
  %gt7 = icmp sgt i64 %safe_wrapper_depth, 0, !dbg !54
  %gt.i648 = zext i1 %gt7 to i64, !dbg !54
  %in_wrapper = alloca i64, align 8, !dbg !54
  store i64 %gt.i648, ptr %in_wrapper, align 8, !dbg !54
    #dbg_declare(ptr %in_wrapper, !42, !DIExpression(), !55)
  %checker9 = load ptr, ptr %checker, align 8, !dbg !56
  %v.i6410 = ptrtoint ptr %checker9 to i64, !dbg !56
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !56
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !56
  %check_level = load i64, ptr %field12, align 8, !dbg !56
  %a.ptr = inttoptr i64 %check_level to ptr, !dbg !56
  %call = call i1 @check_level_needs_canary(ptr %a.ptr), !dbg !56
  %p.i6413 = zext i1 %call to i64, !dbg !56
  %wants_canary = alloca i64, align 8, !dbg !56
  store i64 %p.i6413, ptr %wants_canary, align 8, !dbg !56
    #dbg_declare(ptr %wants_canary, !43, !DIExpression(), !57)
  %checker14 = load ptr, ptr %checker, align 8, !dbg !58
  %v.i6415 = ptrtoint ptr %checker14 to i64, !dbg !58
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !58
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 0, !dbg !58
  %check_level18 = load i64, ptr %field17, align 8, !dbg !58
  %a.ptr19 = inttoptr i64 %check_level18 to ptr, !dbg !58
  %call20 = call i1 @check_level_needs_full(ptr %a.ptr19), !dbg !58
  %p.i6421 = zext i1 %call20 to i64, !dbg !58
  %wants_full = alloca i64, align 8, !dbg !58
  store i64 %p.i6421, ptr %wants_full, align 8, !dbg !58
    #dbg_declare(ptr %wants_full, !44, !DIExpression(), !59)
  %needs_pre = alloca i64, align 8, !dbg !60
  store i64 0, ptr %needs_pre, align 8, !dbg !60
    #dbg_declare(ptr %needs_pre, !45, !DIExpression(), !61)
  %needs_post = alloca i64, align 8, !dbg !62
  store i64 0, ptr %needs_post, align 8, !dbg !62
    #dbg_declare(ptr %needs_post, !46, !DIExpression(), !63)
  %cond = trunc i64 %p.i6421 to i1, !dbg !62
  br i1 %cond, label %then, label %else, !dbg !62

then:                                             ; preds = %entry
  %pointer_arg_count22 = load i64, ptr %pointer_arg_count, align 8, !dbg !62
  %gt23 = icmp sgt i64 %pointer_arg_count22, 0, !dbg !62
  %gt.i6424 = zext i1 %gt23 to i64, !dbg !62
  %cond25 = trunc i64 %gt.i6424 to i1, !dbg !62
  br i1 %cond25, label %then26, label %else27, !dbg !62

else:                                             ; preds = %entry
  br label %merge, !dbg !64

merge:                                            ; preds = %else, %merge28
  %ifval29 = phi i64 [ %ifval, %merge28 ], [ 0, %else ], !dbg !64
  %has_arena = alloca i64, align 8, !dbg !65
  store i64 0, ptr %has_arena, align 8, !dbg !65
    #dbg_declare(ptr %has_arena, !47, !DIExpression(), !66)
  %arena_id30 = load i64, ptr %arena_id, align 8, !dbg !65
  %gt31 = icmp sgt i64 %arena_id30, 0, !dbg !65
  %gt.i6432 = zext i1 %gt31 to i64, !dbg !65
  %cond33 = trunc i64 %gt.i6432 to i1, !dbg !65
  br i1 %cond33, label %then34, label %else35, !dbg !65

then26:                                           ; preds = %then
  store i64 1, ptr %needs_pre, align 8, !dbg !67
  store i64 1, ptr %needs_post, align 8, !dbg !64
  br label %merge28, !dbg !64

else27:                                           ; preds = %then
  br label %merge28, !dbg !64

merge28:                                          ; preds = %else27, %then26
  %ifval = phi i64 [ 1, %then26 ], [ 0, %else27 ], !dbg !64
  br label %merge, !dbg !64

then34:                                           ; preds = %merge
  %checker37 = load ptr, ptr %checker, align 8, !dbg !68
  %v.i6438 = ptrtoint ptr %checker37 to i64, !dbg !68
  %s.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !68
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 2, !dbg !68
  %arenas = load i64, ptr %field40, align 8, !dbg !68
  %call41 = call i64 @List.len(i64 %arenas), !dbg !68
  %i = alloca i64, align 8, !dbg !68
  store i64 0, ptr %i, align 8, !dbg !68
  br label %for.cond, !dbg !68

else35:                                           ; preds = %merge
  br label %merge36, !dbg !69

merge36:                                          ; preds = %else35, %for.end
  %ifval62 = phi i64 [ 0, %for.end ], [ 0, %else35 ], !dbg !69
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !70
  %name63 = load ptr, ptr %name, align 8, !dbg !70
  %v.i6464 = ptrtoint ptr %name63 to i64, !dbg !70
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !70
  store i64 %v.i6464, ptr %field65, align 8, !dbg !70
  %line66 = load i64, ptr %line, align 8, !dbg !70
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !70
  store i64 %line66, ptr %field67, align 8, !dbg !70
  %col68 = load i64, ptr %col, align 8, !dbg !70
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !70
  store i64 %col68, ptr %field69, align 8, !dbg !70
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !70
  store i64 3, ptr %field70, align 8, !dbg !70
  %has_reason71 = load i64, ptr %has_reason, align 8, !dbg !70
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !70
  store i64 %has_reason71, ptr %field72, align 8, !dbg !70
  %reason73 = load ptr, ptr %reason, align 8, !dbg !70
  %v.i6474 = ptrtoint ptr %reason73 to i64, !dbg !70
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !70
  store i64 %v.i6474, ptr %field75, align 8, !dbg !70
  %has_arena76 = load i64, ptr %has_arena, align 8, !dbg !70
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !70
  store i64 %has_arena76, ptr %field77, align 8, !dbg !70
  %arena_id78 = load i64, ptr %arena_id, align 8, !dbg !70
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !70
  store i64 %arena_id78, ptr %field79, align 8, !dbg !70
  %pointer_arg_count80 = load i64, ptr %pointer_arg_count, align 8, !dbg !70
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !70
  store i64 %pointer_arg_count80, ptr %field81, align 8, !dbg !70
  %needs_pre82 = load i64, ptr %needs_pre, align 8, !dbg !70
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !70
  store i64 %needs_pre82, ptr %field83, align 8, !dbg !70
  %needs_post84 = load i64, ptr %needs_post, align 8, !dbg !70
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !70
  store i64 %needs_post84, ptr %field85, align 8, !dbg !70
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !70
  store i64 %p.i6413, ptr %field86, align 8, !dbg !70
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !70
  store i64 %gt.i64, ptr %field87, align 8, !dbg !70
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !70
  store i64 %gt.i648, ptr %field88, align 8, !dbg !70
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !70
  %boundary = alloca i64, align 8, !dbg !70
  store i64 %struct.i64, ptr %boundary, align 8, !dbg !70
    #dbg_declare(ptr %boundary, !49, !DIExpression(), !71)
  %checker89 = load ptr, ptr %checker, align 8, !dbg !70
  %v.i6490 = ptrtoint ptr %checker89 to i64, !dbg !70
  %s.ptr91 = inttoptr i64 %v.i6490 to ptr, !dbg !70
  %field92 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr91, i32 0, i32 1, !dbg !70
  %boundaries = load i64, ptr %field92, align 8, !dbg !70
  %call93 = call i64 @List.push(i64 %boundaries, i64 %struct.i64), !dbg !70
  %updated_arenas = alloca i64, align 8, !dbg !72
  %call94 = call i64 @List.new(), !dbg !72
  store i64 %call94, ptr %updated_arenas, align 8, !dbg !72
    #dbg_declare(ptr %updated_arenas, !50, !DIExpression(), !73)
  %checker95 = load ptr, ptr %checker, align 8, !dbg !74
  %v.i6496 = ptrtoint ptr %checker95 to i64, !dbg !74
  %s.ptr97 = inttoptr i64 %v.i6496 to ptr, !dbg !74
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr97, i32 0, i32 2, !dbg !74
  %arenas99 = load i64, ptr %field98, align 8, !dbg !74
  %call100 = call i64 @List.len(i64 %arenas99), !dbg !74
  %i101 = alloca i64, align 8, !dbg !74
  store i64 0, ptr %i101, align 8, !dbg !74
  br label %for.cond102, !dbg !74

for.cond:                                         ; preds = %for.inc, %then34
  %i42 = load i64, ptr %i, align 8, !dbg !68
  %cmp = icmp slt i64 %i42, %call41, !dbg !68
  br i1 %cmp, label %for.body, label %for.end, !dbg !68

for.body:                                         ; preds = %for.cond
  %checker43 = load ptr, ptr %checker, align 8, !dbg !75
  %v.i6444 = ptrtoint ptr %checker43 to i64, !dbg !75
  %s.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !75
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 2, !dbg !75
  %arenas47 = load i64, ptr %field46, align 8, !dbg !75
  %i48 = load i64, ptr %i, align 8, !dbg !75
  %idx = call i64 @List.__index(i64 %arenas47, i64 %i48), !dbg !75
  %arena = alloca i64, align 8, !dbg !75
  store i64 %idx, ptr %arena, align 8, !dbg !75
    #dbg_declare(ptr %arena, !48, !DIExpression(), !76)
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !75
  %fget = call i64 @FFIArenaInfo.__field_get_arena_id(ptr %f.ptr), !dbg !75
  %arena_id49 = load i64, ptr %arena_id, align 8, !dbg !75
  %eq = icmp eq i64 %fget, %arena_id49, !dbg !75
  %eq.i64 = zext i1 %eq to i64, !dbg !75
  %cond50 = trunc i64 %eq.i64 to i1, !dbg !75
  br i1 %cond50, label %then51, label %else52, !dbg !75

for.inc:                                          ; preds = %merge53
  %i.cur = load i64, ptr %i, align 8, !dbg !69
  %i.next = add i64 %i.cur, 1, !dbg !69
  store i64 %i.next, ptr %i, align 8, !dbg !69
  br label %for.cond, !dbg !69

for.end:                                          ; preds = %for.cond
  br label %merge36, !dbg !69

then51:                                           ; preds = %for.body
  %f.ptr54 = inttoptr i64 %idx to ptr, !dbg !75
  %fget55 = call i64 @FFIArenaInfo.__field_get_is_active(ptr %f.ptr54), !dbg !75
  %cond56 = trunc i64 %fget55 to i1, !dbg !75
  br i1 %cond56, label %then57, label %else58, !dbg !75

else52:                                           ; preds = %for.body
  br label %merge53, !dbg !69

merge53:                                          ; preds = %else52, %merge59
  %ifval61 = phi i64 [ %ifval60, %merge59 ], [ 0, %else52 ], !dbg !69
  br label %for.inc, !dbg !69

then57:                                           ; preds = %then51
  store i64 1, ptr %has_arena, align 8, !dbg !69
  br label %merge59, !dbg !69

else58:                                           ; preds = %then51
  br label %merge59, !dbg !69

merge59:                                          ; preds = %else58, %then57
  %ifval60 = phi i64 [ 1, %then57 ], [ 0, %else58 ], !dbg !69
  br label %merge53, !dbg !69

for.cond102:                                      ; preds = %for.inc104, %merge36
  %i106 = load i64, ptr %i101, align 8, !dbg !74
  %cmp107 = icmp slt i64 %i106, %call100, !dbg !74
  br i1 %cmp107, label %for.body103, label %for.end105, !dbg !74

for.body103:                                      ; preds = %for.cond102
  %checker108 = load ptr, ptr %checker, align 8, !dbg !77
  %v.i64109 = ptrtoint ptr %checker108 to i64, !dbg !77
  %s.ptr110 = inttoptr i64 %v.i64109 to ptr, !dbg !77
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr110, i32 0, i32 2, !dbg !77
  %arenas112 = load i64, ptr %field111, align 8, !dbg !77
  %i113 = load i64, ptr %i101, align 8, !dbg !77
  %idx114 = call i64 @List.__index(i64 %arenas112, i64 %i113), !dbg !77
  %a = alloca i64, align 8, !dbg !77
  store i64 %idx114, ptr %a, align 8, !dbg !77
    #dbg_declare(ptr %a, !51, !DIExpression(), !78)
  %f.ptr115 = inttoptr i64 %idx114 to ptr, !dbg !77
  %fget116 = call i64 @FFIArenaInfo.__field_get_is_active(ptr %f.ptr115), !dbg !77
  %cond117 = trunc i64 %fget116 to i1, !dbg !77
  br i1 %cond117, label %then118, label %else119, !dbg !77

for.inc104:                                       ; preds = %merge120
  %i.cur143 = load i64, ptr %i101, align 8, !dbg !77
  %i.next144 = add i64 %i.cur143, 1, !dbg !77
  store i64 %i.next144, ptr %i101, align 8, !dbg !77
  br label %for.cond102, !dbg !77

for.end105:                                       ; preds = %for.cond102
  %updated_arenas145 = load i64, ptr %updated_arenas, align 8, !dbg !79
  %checker146 = load ptr, ptr %checker, align 8, !dbg !79
  %v.i64147 = ptrtoint ptr %checker146 to i64, !dbg !79
  %s.ptr148 = inttoptr i64 %v.i64147 to ptr, !dbg !79
  %field149 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr148, i32 0, i32 2, !dbg !79
  store i64 %updated_arenas145, ptr %field149, align 8, !dbg !79
  %not.cmp = icmp eq i64 %gt.i64, 0, !dbg !79
  %not = zext i1 %not.cmp to i64, !dbg !79
  %cond150 = trunc i64 %not to i1, !dbg !79
  br i1 %cond150, label %then151, label %else152, !dbg !79

then118:                                          ; preds = %for.body103
  %updated_arenas121 = load i64, ptr %updated_arenas, align 8, !dbg !77
  %struct122 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !77
  %f.ptr123 = inttoptr i64 %idx114 to ptr, !dbg !77
  %fget124 = call i64 @FFIArenaInfo.__field_get_arena_id(ptr %f.ptr123), !dbg !77
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct122, i32 0, i32 0, !dbg !77
  store i64 %fget124, ptr %field125, align 8, !dbg !77
  %f.ptr126 = inttoptr i64 %idx114 to ptr, !dbg !77
  %fget127 = call i64 @FFIArenaInfo.__field_get_size_bytes(ptr %f.ptr126), !dbg !77
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct122, i32 0, i32 1, !dbg !77
  store i64 %fget127, ptr %field128, align 8, !dbg !77
  %f.ptr129 = inttoptr i64 %idx114 to ptr, !dbg !77
  %fget130 = call i64 @FFIArenaInfo.__field_get_has_guard_pages(ptr %f.ptr129), !dbg !77
  %field131 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct122, i32 0, i32 2, !dbg !77
  store i64 %fget130, ptr %field131, align 8, !dbg !77
  %f.ptr132 = inttoptr i64 %idx114 to ptr, !dbg !77
  %fget133 = call i64 @FFIArenaInfo.__field_get_is_active(ptr %f.ptr132), !dbg !77
  %field134 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct122, i32 0, i32 3, !dbg !77
  store i64 %fget133, ptr %field134, align 8, !dbg !77
  %f.ptr135 = inttoptr i64 %idx114 to ptr, !dbg !77
  %fget136 = call i64 @FFIArenaInfo.__field_get_call_count(ptr %f.ptr135), !dbg !77
  %add = add i64 %fget136, 1, !dbg !77
  %field137 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct122, i32 0, i32 4, !dbg !77
  store i64 %add, ptr %field137, align 8, !dbg !77
  %struct.i64138 = ptrtoint ptr %struct122 to i64, !dbg !77
  %call139 = call i64 @List.push(i64 %updated_arenas121, i64 %struct.i64138), !dbg !77
  br label %merge120, !dbg !77

else119:                                          ; preds = %for.body103
  %updated_arenas140 = load i64, ptr %updated_arenas, align 8, !dbg !77
  %call141 = call i64 @List.push(i64 %updated_arenas140, i64 %idx114), !dbg !77
  br label %merge120, !dbg !77

merge120:                                         ; preds = %else119, %then118
  %ifval142 = phi i64 [ %call139, %then118 ], [ %call141, %else119 ], !dbg !77
  br label %for.inc104, !dbg !77

then151:                                          ; preds = %for.end105
  %checker154 = load ptr, ptr %checker, align 8, !dbg !79
  %v.i64155 = ptrtoint ptr %checker154 to i64, !dbg !79
  %s.ptr156 = inttoptr i64 %v.i64155 to ptr, !dbg !79
  %field157 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr156, i32 0, i32 3, !dbg !79
  %violations = load i64, ptr %field157, align 8, !dbg !79
  %struct158 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !79
  %field159 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct158, i32 0, i32 0, !dbg !79
  store i64 0, ptr %field159, align 8, !dbg !79
  %line160 = load i64, ptr %line, align 8, !dbg !79
  %field161 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct158, i32 0, i32 1, !dbg !79
  store i64 %line160, ptr %field161, align 8, !dbg !79
  %col162 = load i64, ptr %col, align 8, !dbg !79
  %field163 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct158, i32 0, i32 2, !dbg !79
  store i64 %col162, ptr %field163, align 8, !dbg !79
  %field164 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct158, i32 0, i32 3, !dbg !79
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %field164, align 8, !dbg !79
  %name165 = load ptr, ptr %name, align 8, !dbg !79
  %v.i64166 = ptrtoint ptr %name165 to i64, !dbg !79
  %field167 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct158, i32 0, i32 4, !dbg !79
  store i64 %v.i64166, ptr %field167, align 8, !dbg !79
  %struct.i64168 = ptrtoint ptr %struct158 to i64, !dbg !79
  %call169 = call i64 @List.push(i64 %violations, i64 %struct.i64168), !dbg !79
  br label %merge153, !dbg !79

else152:                                          ; preds = %for.end105
  br label %merge153, !dbg !79

merge153:                                         ; preds = %else152, %then151
  %ifval170 = phi i64 [ %call169, %then151 ], [ 0, %else152 ], !dbg !79
  %has_trust171 = load i64, ptr %has_trust, align 8, !dbg !79
  %not.cmp172 = icmp eq i64 %has_trust171, 0, !dbg !79
  %not173 = zext i1 %not.cmp172 to i64, !dbg !79
  %cond174 = trunc i64 %not173 to i1, !dbg !79
  br i1 %cond174, label %then175, label %else176, !dbg !79

then175:                                          ; preds = %merge153
  %checker178 = load ptr, ptr %checker, align 8, !dbg !79
  %v.i64179 = ptrtoint ptr %checker178 to i64, !dbg !79
  %s.ptr180 = inttoptr i64 %v.i64179 to ptr, !dbg !79
  %field181 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr180, i32 0, i32 3, !dbg !79
  %violations182 = load i64, ptr %field181, align 8, !dbg !79
  %struct183 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !79
  %field184 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct183, i32 0, i32 0, !dbg !79
  store i64 4, ptr %field184, align 8, !dbg !79
  %line185 = load i64, ptr %line, align 8, !dbg !79
  %field186 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct183, i32 0, i32 1, !dbg !79
  store i64 %line185, ptr %field186, align 8, !dbg !79
  %col187 = load i64, ptr %col, align 8, !dbg !79
  %field188 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct183, i32 0, i32 2, !dbg !79
  store i64 %col187, ptr %field188, align 8, !dbg !79
  %field189 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct183, i32 0, i32 3, !dbg !79
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %field189, align 8, !dbg !79
  %name190 = load ptr, ptr %name, align 8, !dbg !79
  %v.i64191 = ptrtoint ptr %name190 to i64, !dbg !79
  %field192 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct183, i32 0, i32 4, !dbg !79
  store i64 %v.i64191, ptr %field192, align 8, !dbg !79
  %struct.i64193 = ptrtoint ptr %struct183 to i64, !dbg !79
  %call194 = call i64 @List.push(i64 %violations182, i64 %struct.i64193), !dbg !79
  br label %merge177, !dbg !79

else176:                                          ; preds = %merge153
  br label %merge177, !dbg !79

merge177:                                         ; preds = %else176, %then175
  %ifval195 = phi i64 [ %call194, %then175 ], [ 0, %else176 ], !dbg !79
  ret void, !dbg !79
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @List.push(i64, i64)

define i64 @ffi_safety_checker_create_ffi_arena(ptr %0, i64 %1, i1 %2) !dbg !80 {
entry:
  %checker = alloca ptr, align 8, !dbg !79
  store ptr %0, ptr %checker, align 8, !dbg !79
  %size = alloca i64, align 8, !dbg !79
  store i64 %1, ptr %size, align 8, !dbg !79
  %guard_pages = alloca i64, align 8, !dbg !79
  %p.i64 = zext i1 %2 to i64, !dbg !79
  store i64 %p.i64, ptr %guard_pages, align 8, !dbg !79
  %checker1 = load ptr, ptr %checker, align 8, !dbg !83
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !83
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !83
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !83
  %next_arena_id = load i64, ptr %field, align 8, !dbg !83
  %id = alloca i64, align 8, !dbg !83
  store i64 %next_arena_id, ptr %id, align 8, !dbg !83
    #dbg_declare(ptr %id, !82, !DIExpression(), !84)
  %checker2 = load ptr, ptr %checker, align 8, !dbg !85
  %v.i643 = ptrtoint ptr %checker2 to i64, !dbg !85
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !85
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 5, !dbg !85
  %next_arena_id6 = load i64, ptr %field5, align 8, !dbg !85
  %add = add i64 %next_arena_id6, 1, !dbg !85
  %checker7 = load ptr, ptr %checker, align 8, !dbg !85
  %v.i648 = ptrtoint ptr %checker7 to i64, !dbg !85
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !85
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 5, !dbg !85
  store i64 %add, ptr %field10, align 8, !dbg !85
  %checker11 = load ptr, ptr %checker, align 8, !dbg !85
  %v.i6412 = ptrtoint ptr %checker11 to i64, !dbg !85
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !85
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !85
  %arenas = load i64, ptr %field14, align 8, !dbg !85
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !85
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !85
  store i64 %next_arena_id, ptr %field15, align 8, !dbg !85
  %size16 = load i64, ptr %size, align 8, !dbg !85
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !85
  store i64 %size16, ptr %field17, align 8, !dbg !85
  %guard_pages18 = load i64, ptr %guard_pages, align 8, !dbg !85
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !85
  store i64 %guard_pages18, ptr %field19, align 8, !dbg !85
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !85
  store i64 1, ptr %field20, align 8, !dbg !85
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !85
  store i64 0, ptr %field21, align 8, !dbg !85
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !85
  %call = call i64 @List.push(i64 %arenas, i64 %struct.i64), !dbg !85
  ret i64 %next_arena_id, !dbg !86
}

define i1 @ffi_safety_checker_destroy_ffi_arena(ptr %0, i64 %1) !dbg !87 {
entry:
  %checker = alloca ptr, align 8, !dbg !86
  store ptr %0, ptr %checker, align 8, !dbg !86
  %arena_id = alloca i64, align 8, !dbg !86
  store i64 %1, ptr %arena_id, align 8, !dbg !86
  %found = alloca i64, align 8, !dbg !92
  store i64 0, ptr %found, align 8, !dbg !92
    #dbg_declare(ptr %found, !89, !DIExpression(), !93)
  %updated = alloca i64, align 8, !dbg !94
  %call = call i64 @List.new(), !dbg !94
  store i64 %call, ptr %updated, align 8, !dbg !94
    #dbg_declare(ptr %updated, !90, !DIExpression(), !95)
  %checker1 = load ptr, ptr %checker, align 8, !dbg !96
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !96
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !96
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !96
  %arenas = load i64, ptr %field, align 8, !dbg !96
  %call2 = call i64 @List.len(i64 %arenas), !dbg !96
  %i = alloca i64, align 8, !dbg !96
  store i64 0, ptr %i, align 8, !dbg !96
  br label %for.cond, !dbg !96

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !96
  %cmp = icmp slt i64 %i3, %call2, !dbg !96
  br i1 %cmp, label %for.body, label %for.end, !dbg !96

for.body:                                         ; preds = %for.cond
  %checker4 = load ptr, ptr %checker, align 8, !dbg !97
  %v.i645 = ptrtoint ptr %checker4 to i64, !dbg !97
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !97
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !97
  %arenas8 = load i64, ptr %field7, align 8, !dbg !97
  %i9 = load i64, ptr %i, align 8, !dbg !97
  %idx = call i64 @List.__index(i64 %arenas8, i64 %i9), !dbg !97
  %a = alloca i64, align 8, !dbg !97
  store i64 %idx, ptr %a, align 8, !dbg !97
    #dbg_declare(ptr %a, !91, !DIExpression(), !98)
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !97
  %fget = call i64 @FFIArenaInfo.__field_get_arena_id(ptr %f.ptr), !dbg !97
  %arena_id10 = load i64, ptr %arena_id, align 8, !dbg !97
  %eq = icmp eq i64 %fget, %arena_id10, !dbg !97
  %eq.i64 = zext i1 %eq to i64, !dbg !97
  %cond = trunc i64 %eq.i64 to i1, !dbg !97
  br i1 %cond, label %then, label %else, !dbg !97

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !99
  %i.next = add i64 %i.cur, 1, !dbg !99
  store i64 %i.next, ptr %i, align 8, !dbg !99
  br label %for.cond, !dbg !99

for.end:                                          ; preds = %for.cond
  %updated37 = load i64, ptr %updated, align 8, !dbg !100
  %checker38 = load ptr, ptr %checker, align 8, !dbg !100
  %v.i6439 = ptrtoint ptr %checker38 to i64, !dbg !100
  %s.ptr40 = inttoptr i64 %v.i6439 to ptr, !dbg !100
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 2, !dbg !100
  store i64 %updated37, ptr %field41, align 8, !dbg !100
  %found42 = load i64, ptr %found, align 8, !dbg !101
  %r.i1 = trunc i64 %found42 to i1, !dbg !101
  ret i1 %r.i1, !dbg !101

then:                                             ; preds = %for.body
  %f.ptr11 = inttoptr i64 %idx to ptr, !dbg !97
  %fget12 = call i64 @FFIArenaInfo.__field_get_is_active(ptr %f.ptr11), !dbg !97
  %cond13 = trunc i64 %fget12 to i1, !dbg !97
  br i1 %cond13, label %then14, label %else15, !dbg !97

else:                                             ; preds = %for.body
  %updated34 = load i64, ptr %updated, align 8, !dbg !99
  %call35 = call i64 @List.push(i64 %updated34, i64 %idx), !dbg !99
  br label %merge, !dbg !99

merge:                                            ; preds = %else, %merge16
  %ifval36 = phi i64 [ %ifval, %merge16 ], [ %call35, %else ], !dbg !99
  br label %for.inc, !dbg !99

then14:                                           ; preds = %then
  store i64 1, ptr %found, align 8, !dbg !99
  %updated17 = load i64, ptr %updated, align 8, !dbg !99
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !99
  %f.ptr18 = inttoptr i64 %idx to ptr, !dbg !99
  %fget19 = call i64 @FFIArenaInfo.__field_get_arena_id(ptr %f.ptr18), !dbg !99
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !99
  store i64 %fget19, ptr %field20, align 8, !dbg !99
  %f.ptr21 = inttoptr i64 %idx to ptr, !dbg !99
  %fget22 = call i64 @FFIArenaInfo.__field_get_size_bytes(ptr %f.ptr21), !dbg !99
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !99
  store i64 %fget22, ptr %field23, align 8, !dbg !99
  %f.ptr24 = inttoptr i64 %idx to ptr, !dbg !99
  %fget25 = call i64 @FFIArenaInfo.__field_get_has_guard_pages(ptr %f.ptr24), !dbg !99
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !99
  store i64 %fget25, ptr %field26, align 8, !dbg !99
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !99
  store i64 0, ptr %field27, align 8, !dbg !99
  %f.ptr28 = inttoptr i64 %idx to ptr, !dbg !99
  %fget29 = call i64 @FFIArenaInfo.__field_get_call_count(ptr %f.ptr28), !dbg !99
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !99
  store i64 %fget29, ptr %field30, align 8, !dbg !99
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !99
  %call31 = call i64 @List.push(i64 %updated17, i64 %struct.i64), !dbg !99
  br label %merge16, !dbg !99

else15:                                           ; preds = %then
  %updated32 = load i64, ptr %updated, align 8, !dbg !99
  %call33 = call i64 @List.push(i64 %updated32, i64 %idx), !dbg !99
  br label %merge16, !dbg !99

merge16:                                          ; preds = %else15, %then14
  %ifval = phi i64 [ %call31, %then14 ], [ %call33, %else15 ], !dbg !99
  br label %merge, !dbg !99
}

define void @ffi_safety_checker_validate(ptr %0) !dbg !102 {
entry:
  %checker = alloca ptr, align 8, !dbg !101
  store ptr %0, ptr %checker, align 8, !dbg !101
  %checker1 = load ptr, ptr %checker, align 8, !dbg !101
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !101
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !101
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !101
  %validated = load i64, ptr %field, align 8, !dbg !101
  %cond = trunc i64 %validated to i1, !dbg !101
  br i1 %cond, label %then, label %else, !dbg !101

then:                                             ; preds = %entry
  ret void, !dbg !108

else:                                             ; preds = %entry
  br label %merge, !dbg !108

merge:                                            ; preds = %else
  %checker2 = load ptr, ptr %checker, align 8, !dbg !109
  %v.i643 = ptrtoint ptr %checker2 to i64, !dbg !109
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !109
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 8, !dbg !109
  store i64 1, ptr %field5, align 8, !dbg !109
  %checker6 = load ptr, ptr %checker, align 8, !dbg !110
  %v.i647 = ptrtoint ptr %checker6 to i64, !dbg !110
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !110
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !110
  %boundaries = load i64, ptr %field9, align 8, !dbg !110
  %call = call i64 @List.len(i64 %boundaries), !dbg !110
  %i = alloca i64, align 8, !dbg !110
  store i64 0, ptr %i, align 8, !dbg !110
  br label %for.cond, !dbg !110

for.cond:                                         ; preds = %for.inc, %merge
  %i10 = load i64, ptr %i, align 8, !dbg !110
  %cmp = icmp slt i64 %i10, %call, !dbg !110
  br i1 %cmp, label %for.body, label %for.end, !dbg !110

for.body:                                         ; preds = %for.cond
  %checker11 = load ptr, ptr %checker, align 8, !dbg !111
  %v.i6412 = ptrtoint ptr %checker11 to i64, !dbg !111
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !111
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !111
  %boundaries15 = load i64, ptr %field14, align 8, !dbg !111
  %i16 = load i64, ptr %i, align 8, !dbg !111
  %idx = call i64 @List.__index(i64 %boundaries15, i64 %i16), !dbg !111
  %b = alloca i64, align 8, !dbg !111
  store i64 %idx, ptr %b, align 8, !dbg !111
    #dbg_declare(ptr %b, !104, !DIExpression(), !112)
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !111
  %fget = call i64 @FFIBoundary.__field_get_pointer_args(ptr %f.ptr), !dbg !111
  %gt = icmp sgt i64 %fget, 0, !dbg !111
  %gt.i64 = zext i1 %gt to i64, !dbg !111
  %cond17 = trunc i64 %gt.i64 to i1, !dbg !111
  br i1 %cond17, label %then18, label %else19, !dbg !111

for.inc:                                          ; preds = %merge127
  %i.cur = load i64, ptr %i, align 8, !dbg !113
  %i.next = add i64 %i.cur, 1, !dbg !113
  store i64 %i.next, ptr %i, align 8, !dbg !113
  br label %for.cond, !dbg !113

for.end:                                          ; preds = %for.cond
  %checker155 = load ptr, ptr %checker, align 8, !dbg !114
  %v.i64156 = ptrtoint ptr %checker155 to i64, !dbg !114
  %s.ptr157 = inttoptr i64 %v.i64156 to ptr, !dbg !114
  %field158 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr157, i32 0, i32 2, !dbg !114
  %arenas = load i64, ptr %field158, align 8, !dbg !114
  %call159 = call i64 @List.len(i64 %arenas), !dbg !114
  %i160 = alloca i64, align 8, !dbg !114
  store i64 0, ptr %i160, align 8, !dbg !114
  br label %for.cond161, !dbg !114

then18:                                           ; preds = %for.body
  %f.ptr21 = inttoptr i64 %idx to ptr, !dbg !111
  %fget22 = call i64 @FFIBoundary.__field_get_uses_ffi_arena(ptr %f.ptr21), !dbg !111
  %not.cmp = icmp eq i64 %fget22, 0, !dbg !111
  %not = zext i1 %not.cmp to i64, !dbg !111
  %cond23 = trunc i64 %not to i1, !dbg !111
  br i1 %cond23, label %then24, label %else25, !dbg !111

else19:                                           ; preds = %for.body
  br label %merge20, !dbg !111

merge20:                                          ; preds = %else19, %merge26
  %ifval43 = phi i64 [ %ifval, %merge26 ], [ 0, %else19 ], !dbg !111
  %f.ptr44 = inttoptr i64 %idx to ptr, !dbg !111
  %fget45 = call i64 @FFIBoundary.__field_get_pointer_args(ptr %f.ptr44), !dbg !111
  %gt46 = icmp sgt i64 %fget45, 0, !dbg !111
  %gt.i6447 = zext i1 %gt46 to i64, !dbg !111
  %cond48 = trunc i64 %gt.i6447 to i1, !dbg !111
  br i1 %cond48, label %then49, label %else50, !dbg !111

then24:                                           ; preds = %then18
  %checker27 = load ptr, ptr %checker, align 8, !dbg !111
  %v.i6428 = ptrtoint ptr %checker27 to i64, !dbg !111
  %s.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !111
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 3, !dbg !111
  %violations = load i64, ptr %field30, align 8, !dbg !111
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !111
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !111
  store i64 1, ptr %field31, align 8, !dbg !111
  %f.ptr32 = inttoptr i64 %idx to ptr, !dbg !111
  %fget33 = call i64 @FFIBoundary.__field_get_source_line(ptr %f.ptr32), !dbg !111
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !111
  store i64 %fget33, ptr %field34, align 8, !dbg !111
  %f.ptr35 = inttoptr i64 %idx to ptr, !dbg !111
  %fget36 = call i64 @FFIBoundary.__field_get_source_col(ptr %f.ptr35), !dbg !111
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !111
  store i64 %fget36, ptr %field37, align 8, !dbg !111
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !111
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %field38, align 8, !dbg !111
  %f.ptr39 = inttoptr i64 %idx to ptr, !dbg !111
  %fget40 = call i64 @FFIBoundary.__field_get_call_name(ptr %f.ptr39), !dbg !111
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !111
  store i64 %fget40, ptr %field41, align 8, !dbg !111
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !111
  %call42 = call i64 @List.push(i64 %violations, i64 %struct.i64), !dbg !111
  br label %merge26, !dbg !111

else25:                                           ; preds = %then18
  br label %merge26, !dbg !111

merge26:                                          ; preds = %else25, %then24
  %ifval = phi i64 [ %call42, %then24 ], [ 0, %else25 ], !dbg !111
  br label %merge20, !dbg !111

then49:                                           ; preds = %merge20
  %f.ptr52 = inttoptr i64 %idx to ptr, !dbg !111
  %fget53 = call i64 @FFIBoundary.__field_get_needs_pre_check(ptr %f.ptr52), !dbg !111
  %not.cmp54 = icmp eq i64 %fget53, 0, !dbg !111
  %not55 = zext i1 %not.cmp54 to i64, !dbg !111
  %cond56 = trunc i64 %not55 to i1, !dbg !111
  br i1 %cond56, label %then57, label %else58, !dbg !111

else50:                                           ; preds = %merge20
  br label %merge51, !dbg !113

merge51:                                          ; preds = %else50, %merge59
  %ifval91 = phi i64 [ %ifval90, %merge59 ], [ 0, %else50 ], !dbg !113
  %f.ptr92 = inttoptr i64 %idx to ptr, !dbg !113
  %fget93 = call i64 @FFIBoundary.__field_get_in_safe_wrapper(ptr %f.ptr92), !dbg !113
  %not.cmp94 = icmp eq i64 %fget93, 0, !dbg !113
  %not95 = zext i1 %not.cmp94 to i64, !dbg !113
  %cond96 = trunc i64 %not95 to i1, !dbg !113
  br i1 %cond96, label %then97, label %else98, !dbg !113

then57:                                           ; preds = %then49
  %checker60 = load ptr, ptr %checker, align 8, !dbg !113
  %v.i6461 = ptrtoint ptr %checker60 to i64, !dbg !113
  %s.ptr62 = inttoptr i64 %v.i6461 to ptr, !dbg !113
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 0, !dbg !113
  %check_level = load i64, ptr %field63, align 8, !dbg !113
  %a.ptr = inttoptr i64 %check_level to ptr, !dbg !113
  %call64 = call i1 @check_level_needs_full(ptr %a.ptr), !dbg !113
  %p.i64 = zext i1 %call64 to i64, !dbg !113
  %wf = alloca i64, align 8, !dbg !113
  store i64 %p.i64, ptr %wf, align 8, !dbg !113
    #dbg_declare(ptr %wf, !105, !DIExpression(), !115)
  %not.cmp65 = icmp eq i64 %p.i64, 0, !dbg !113
  %not66 = zext i1 %not.cmp65 to i64, !dbg !113
  %cond67 = trunc i64 %not66 to i1, !dbg !113
  br i1 %cond67, label %then68, label %else69, !dbg !113

else58:                                           ; preds = %then49
  br label %merge59, !dbg !113

merge59:                                          ; preds = %else58, %merge70
  %ifval90 = phi i64 [ %ifval89, %merge70 ], [ 0, %else58 ], !dbg !113
  br label %merge51, !dbg !113

then68:                                           ; preds = %then57
  %checker71 = load ptr, ptr %checker, align 8, !dbg !113
  %v.i6472 = ptrtoint ptr %checker71 to i64, !dbg !113
  %s.ptr73 = inttoptr i64 %v.i6472 to ptr, !dbg !113
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 4, !dbg !113
  %warnings = load i64, ptr %field74, align 8, !dbg !113
  %struct75 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !113
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct75, i32 0, i32 0, !dbg !113
  store i64 2, ptr %field76, align 8, !dbg !113
  %f.ptr77 = inttoptr i64 %idx to ptr, !dbg !113
  %fget78 = call i64 @FFIBoundary.__field_get_source_line(ptr %f.ptr77), !dbg !113
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct75, i32 0, i32 1, !dbg !113
  store i64 %fget78, ptr %field79, align 8, !dbg !113
  %f.ptr80 = inttoptr i64 %idx to ptr, !dbg !113
  %fget81 = call i64 @FFIBoundary.__field_get_source_col(ptr %f.ptr80), !dbg !113
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct75, i32 0, i32 2, !dbg !113
  store i64 %fget81, ptr %field82, align 8, !dbg !113
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct75, i32 0, i32 3, !dbg !113
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %field83, align 8, !dbg !113
  %f.ptr84 = inttoptr i64 %idx to ptr, !dbg !113
  %fget85 = call i64 @FFIBoundary.__field_get_call_name(ptr %f.ptr84), !dbg !113
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct75, i32 0, i32 4, !dbg !113
  store i64 %fget85, ptr %field86, align 8, !dbg !113
  %struct.i6487 = ptrtoint ptr %struct75 to i64, !dbg !113
  %call88 = call i64 @List.push(i64 %warnings, i64 %struct.i6487), !dbg !113
  br label %merge70, !dbg !113

else69:                                           ; preds = %then57
  br label %merge70, !dbg !113

merge70:                                          ; preds = %else69, %then68
  %ifval89 = phi i64 [ %call88, %then68 ], [ 0, %else69 ], !dbg !113
  br label %merge59, !dbg !113

then97:                                           ; preds = %merge51
  %checker100 = load ptr, ptr %checker, align 8, !dbg !113
  %v.i64101 = ptrtoint ptr %checker100 to i64, !dbg !113
  %s.ptr102 = inttoptr i64 %v.i64101 to ptr, !dbg !113
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr102, i32 0, i32 4, !dbg !113
  %warnings104 = load i64, ptr %field103, align 8, !dbg !113
  %struct105 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !113
  %field106 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct105, i32 0, i32 0, !dbg !113
  store i64 3, ptr %field106, align 8, !dbg !113
  %f.ptr107 = inttoptr i64 %idx to ptr, !dbg !113
  %fget108 = call i64 @FFIBoundary.__field_get_source_line(ptr %f.ptr107), !dbg !113
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct105, i32 0, i32 1, !dbg !113
  store i64 %fget108, ptr %field109, align 8, !dbg !113
  %f.ptr110 = inttoptr i64 %idx to ptr, !dbg !113
  %fget111 = call i64 @FFIBoundary.__field_get_source_col(ptr %f.ptr110), !dbg !113
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct105, i32 0, i32 2, !dbg !113
  store i64 %fget111, ptr %field112, align 8, !dbg !113
  %field113 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct105, i32 0, i32 3, !dbg !113
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %field113, align 8, !dbg !113
  %f.ptr114 = inttoptr i64 %idx to ptr, !dbg !113
  %fget115 = call i64 @FFIBoundary.__field_get_call_name(ptr %f.ptr114), !dbg !113
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct105, i32 0, i32 4, !dbg !113
  store i64 %fget115, ptr %field116, align 8, !dbg !113
  %struct.i64117 = ptrtoint ptr %struct105 to i64, !dbg !113
  %call118 = call i64 @List.push(i64 %warnings104, i64 %struct.i64117), !dbg !113
  br label %merge99, !dbg !113

else98:                                           ; preds = %merge51
  br label %merge99, !dbg !113

merge99:                                          ; preds = %else98, %then97
  %ifval119 = phi i64 [ %call118, %then97 ], [ 0, %else98 ], !dbg !113
  %f.ptr120 = inttoptr i64 %idx to ptr, !dbg !113
  %fget121 = call i64 @FFIBoundary.__field_get_in_safe_wrapper(ptr %f.ptr120), !dbg !113
  %not.cmp122 = icmp eq i64 %fget121, 0, !dbg !113
  %not123 = zext i1 %not.cmp122 to i64, !dbg !113
  %cond124 = trunc i64 %not123 to i1, !dbg !113
  br i1 %cond124, label %then125, label %else126, !dbg !113

then125:                                          ; preds = %merge99
  %f.ptr128 = inttoptr i64 %idx to ptr, !dbg !113
  %fget129 = call i64 @FFIBoundary.__field_get_in_foreign_block(ptr %f.ptr128), !dbg !113
  %cond130 = trunc i64 %fget129 to i1, !dbg !113
  br i1 %cond130, label %then131, label %else132, !dbg !113

else126:                                          ; preds = %merge99
  br label %merge127, !dbg !113

merge127:                                         ; preds = %else126, %merge133
  %ifval154 = phi i64 [ %ifval153, %merge133 ], [ 0, %else126 ], !dbg !113
  br label %for.inc, !dbg !113

then131:                                          ; preds = %then125
  %checker134 = load ptr, ptr %checker, align 8, !dbg !113
  %v.i64135 = ptrtoint ptr %checker134 to i64, !dbg !113
  %s.ptr136 = inttoptr i64 %v.i64135 to ptr, !dbg !113
  %field137 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr136, i32 0, i32 3, !dbg !113
  %violations138 = load i64, ptr %field137, align 8, !dbg !113
  %struct139 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !113
  %field140 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct139, i32 0, i32 0, !dbg !113
  store i64 5, ptr %field140, align 8, !dbg !113
  %f.ptr141 = inttoptr i64 %idx to ptr, !dbg !113
  %fget142 = call i64 @FFIBoundary.__field_get_source_line(ptr %f.ptr141), !dbg !113
  %field143 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct139, i32 0, i32 1, !dbg !113
  store i64 %fget142, ptr %field143, align 8, !dbg !113
  %f.ptr144 = inttoptr i64 %idx to ptr, !dbg !113
  %fget145 = call i64 @FFIBoundary.__field_get_source_col(ptr %f.ptr144), !dbg !113
  %field146 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct139, i32 0, i32 2, !dbg !113
  store i64 %fget145, ptr %field146, align 8, !dbg !113
  %field147 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct139, i32 0, i32 3, !dbg !113
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %field147, align 8, !dbg !113
  %f.ptr148 = inttoptr i64 %idx to ptr, !dbg !113
  %fget149 = call i64 @FFIBoundary.__field_get_call_name(ptr %f.ptr148), !dbg !113
  %field150 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct139, i32 0, i32 4, !dbg !113
  store i64 %fget149, ptr %field150, align 8, !dbg !113
  %struct.i64151 = ptrtoint ptr %struct139 to i64, !dbg !113
  %call152 = call i64 @List.push(i64 %violations138, i64 %struct.i64151), !dbg !113
  br label %merge133, !dbg !113

else132:                                          ; preds = %then125
  br label %merge133, !dbg !113

merge133:                                         ; preds = %else132, %then131
  %ifval153 = phi i64 [ %call152, %then131 ], [ 0, %else132 ], !dbg !113
  br label %merge127, !dbg !113

for.cond161:                                      ; preds = %for.inc163, %for.end
  %i165 = load i64, ptr %i160, align 8, !dbg !114
  %cmp166 = icmp slt i64 %i165, %call159, !dbg !114
  br i1 %cmp166, label %for.body162, label %for.end164, !dbg !114

for.body162:                                      ; preds = %for.cond161
  %checker167 = load ptr, ptr %checker, align 8, !dbg !116
  %v.i64168 = ptrtoint ptr %checker167 to i64, !dbg !116
  %s.ptr169 = inttoptr i64 %v.i64168 to ptr, !dbg !116
  %field170 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr169, i32 0, i32 2, !dbg !116
  %arenas171 = load i64, ptr %field170, align 8, !dbg !116
  %i172 = load i64, ptr %i160, align 8, !dbg !116
  %idx173 = call i64 @List.__index(i64 %arenas171, i64 %i172), !dbg !116
  %a = alloca i64, align 8, !dbg !116
  store i64 %idx173, ptr %a, align 8, !dbg !116
    #dbg_declare(ptr %a, !106, !DIExpression(), !117)
  %f.ptr174 = inttoptr i64 %idx173 to ptr, !dbg !116
  %fget175 = call i64 @FFIArenaInfo.__field_get_is_active(ptr %f.ptr174), !dbg !116
  %cond176 = trunc i64 %fget175 to i1, !dbg !116
  br i1 %cond176, label %then177, label %else178, !dbg !116

for.inc163:                                       ; preds = %merge179
  %i.cur194 = load i64, ptr %i160, align 8, !dbg !116
  %i.next195 = add i64 %i.cur194, 1, !dbg !116
  store i64 %i.next195, ptr %i160, align 8, !dbg !116
  br label %for.cond161, !dbg !116

for.end164:                                       ; preds = %for.cond161
  %checker196 = load ptr, ptr %checker, align 8, !dbg !118
  %v.i64197 = ptrtoint ptr %checker196 to i64, !dbg !118
  %s.ptr198 = inttoptr i64 %v.i64197 to ptr, !dbg !118
  %field199 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr198, i32 0, i32 1, !dbg !118
  %boundaries200 = load i64, ptr %field199, align 8, !dbg !118
  %call201 = call i64 @List.len(i64 %boundaries200), !dbg !118
  %bc_count = alloca i64, align 8, !dbg !118
  store i64 %call201, ptr %bc_count, align 8, !dbg !118
    #dbg_declare(ptr %bc_count, !107, !DIExpression(), !119)
  %gt202 = icmp sgt i64 %call201, 0, !dbg !118
  %gt.i64203 = zext i1 %gt202 to i64, !dbg !118
  %cond204 = trunc i64 %gt.i64203 to i1, !dbg !118
  br i1 %cond204, label %then205, label %else206, !dbg !118

then177:                                          ; preds = %for.body162
  %checker180 = load ptr, ptr %checker, align 8, !dbg !116
  %v.i64181 = ptrtoint ptr %checker180 to i64, !dbg !116
  %s.ptr182 = inttoptr i64 %v.i64181 to ptr, !dbg !116
  %field183 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr182, i32 0, i32 4, !dbg !116
  %warnings184 = load i64, ptr %field183, align 8, !dbg !116
  %struct185 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !116
  %field186 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct185, i32 0, i32 0, !dbg !116
  store i64 6, ptr %field186, align 8, !dbg !116
  %field187 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct185, i32 0, i32 1, !dbg !116
  store i64 0, ptr %field187, align 8, !dbg !116
  %field188 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct185, i32 0, i32 2, !dbg !116
  store i64 0, ptr %field188, align 8, !dbg !116
  %field189 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct185, i32 0, i32 3, !dbg !116
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %field189, align 8, !dbg !116
  %field190 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct185, i32 0, i32 4, !dbg !116
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %field190, align 8, !dbg !116
  %struct.i64191 = ptrtoint ptr %struct185 to i64, !dbg !116
  %call192 = call i64 @List.push(i64 %warnings184, i64 %struct.i64191), !dbg !116
  br label %merge179, !dbg !116

else178:                                          ; preds = %for.body162
  br label %merge179, !dbg !116

merge179:                                         ; preds = %else178, %then177
  %ifval193 = phi i64 [ %call192, %then177 ], [ 0, %else178 ], !dbg !116
  br label %for.inc163, !dbg !116

then205:                                          ; preds = %for.end164
  %checker208 = load ptr, ptr %checker, align 8, !dbg !118
  %v.i64209 = ptrtoint ptr %checker208 to i64, !dbg !118
  %s.ptr210 = inttoptr i64 %v.i64209 to ptr, !dbg !118
  %field211 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr210, i32 0, i32 0, !dbg !118
  %check_level212 = load i64, ptr %field211, align 8, !dbg !118
  %match.res = alloca i64, align 8, !dbg !118
  store i64 0, ptr %match.res, align 8, !dbg !118
  %tag = and i64 %check_level212, 255, !dbg !118
  %match.cmp = icmp eq i64 %tag, 0, !dbg !118
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !118

else206:                                          ; preds = %for.end164
  br label %merge207, !dbg !118

merge207:                                         ; preds = %else206, %match.end
  %ifval227 = phi i64 [ %match.val, %match.end ], [ 0, %else206 ], !dbg !118
  ret void, !dbg !118

match.end:                                        ; preds = %match.arm226, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !118
  br label %merge207, !dbg !118

match.arm:                                        ; preds = %then205
  %checker213 = load ptr, ptr %checker, align 8, !dbg !118
  %v.i64214 = ptrtoint ptr %checker213 to i64, !dbg !118
  %s.ptr215 = inttoptr i64 %v.i64214 to ptr, !dbg !118
  %field216 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr215, i32 0, i32 4, !dbg !118
  %warnings217 = load i64, ptr %field216, align 8, !dbg !118
  %struct218 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !118
  %field219 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct218, i32 0, i32 0, !dbg !118
  store i64 7, ptr %field219, align 8, !dbg !118
  %field220 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct218, i32 0, i32 1, !dbg !118
  store i64 0, ptr %field220, align 8, !dbg !118
  %field221 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct218, i32 0, i32 2, !dbg !118
  store i64 0, ptr %field221, align 8, !dbg !118
  %field222 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct218, i32 0, i32 3, !dbg !118
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %field222, align 8, !dbg !118
  %field223 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct218, i32 0, i32 4, !dbg !118
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), ptr %field223, align 8, !dbg !118
  %struct.i64224 = ptrtoint ptr %struct218 to i64, !dbg !118
  %call225 = call i64 @List.push(i64 %warnings217, i64 %struct.i64224), !dbg !118
  store i64 %call225, ptr %match.res, align 8, !dbg !118
  br label %match.end, !dbg !118

match.next:                                       ; preds = %then205
  br label %match.arm226, !dbg !118

match.arm226:                                     ; preds = %match.next
  br label %match.end, !dbg !118
}

define i1 @ffi_safety_checker_needs_pre_check(ptr %0, i64 %1) !dbg !120 {
entry:
  %checker = alloca ptr, align 8, !dbg !118
  store ptr %0, ptr %checker, align 8, !dbg !118
  %boundary_idx = alloca i64, align 8, !dbg !118
  store i64 %1, ptr %boundary_idx, align 8, !dbg !118
  %checker1 = load ptr, ptr %checker, align 8, !dbg !123
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !123
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !123
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !123
  %boundaries = load i64, ptr %field, align 8, !dbg !123
  %call = call i64 @List.len(i64 %boundaries), !dbg !123
  %count = alloca i64, align 8, !dbg !123
  store i64 %call, ptr %count, align 8, !dbg !123
    #dbg_declare(ptr %count, !122, !DIExpression(), !124)
  %boundary_idx2 = load i64, ptr %boundary_idx, align 8, !dbg !123
  %ge = icmp sge i64 %boundary_idx2, %call, !dbg !123
  %ge.i64 = zext i1 %ge to i64, !dbg !123
  %cond = trunc i64 %ge.i64 to i1, !dbg !123
  br i1 %cond, label %then, label %else, !dbg !123

then:                                             ; preds = %entry
  ret i1 false, !dbg !125

else:                                             ; preds = %entry
  br label %merge, !dbg !125

merge:                                            ; preds = %else
  %checker3 = load ptr, ptr %checker, align 8, !dbg !126
  %v.i644 = ptrtoint ptr %checker3 to i64, !dbg !126
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !126
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !126
  %boundaries7 = load i64, ptr %field6, align 8, !dbg !126
  %boundary_idx8 = load i64, ptr %boundary_idx, align 8, !dbg !126
  %idx = call i64 @List.__index(i64 %boundaries7, i64 %boundary_idx8), !dbg !126
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !126
  %fget = call i64 @FFIBoundary.__field_get_needs_pre_check(ptr %f.ptr), !dbg !126
  %r.i1 = trunc i64 %fget to i1, !dbg !126
  ret i1 %r.i1, !dbg !126
}

define i1 @ffi_safety_checker_needs_post_check(ptr %0, i64 %1) !dbg !127 {
entry:
  %checker = alloca ptr, align 8, !dbg !126
  store ptr %0, ptr %checker, align 8, !dbg !126
  %boundary_idx = alloca i64, align 8, !dbg !126
  store i64 %1, ptr %boundary_idx, align 8, !dbg !126
  %checker1 = load ptr, ptr %checker, align 8, !dbg !130
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !130
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !130
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !130
  %boundaries = load i64, ptr %field, align 8, !dbg !130
  %call = call i64 @List.len(i64 %boundaries), !dbg !130
  %count = alloca i64, align 8, !dbg !130
  store i64 %call, ptr %count, align 8, !dbg !130
    #dbg_declare(ptr %count, !129, !DIExpression(), !131)
  %boundary_idx2 = load i64, ptr %boundary_idx, align 8, !dbg !130
  %ge = icmp sge i64 %boundary_idx2, %call, !dbg !130
  %ge.i64 = zext i1 %ge to i64, !dbg !130
  %cond = trunc i64 %ge.i64 to i1, !dbg !130
  br i1 %cond, label %then, label %else, !dbg !130

then:                                             ; preds = %entry
  ret i1 false, !dbg !132

else:                                             ; preds = %entry
  br label %merge, !dbg !132

merge:                                            ; preds = %else
  %checker3 = load ptr, ptr %checker, align 8, !dbg !133
  %v.i644 = ptrtoint ptr %checker3 to i64, !dbg !133
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !133
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !133
  %boundaries7 = load i64, ptr %field6, align 8, !dbg !133
  %boundary_idx8 = load i64, ptr %boundary_idx, align 8, !dbg !133
  %idx = call i64 @List.__index(i64 %boundaries7, i64 %boundary_idx8), !dbg !133
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !133
  %fget = call i64 @FFIBoundary.__field_get_needs_post_check(ptr %f.ptr), !dbg !133
  %r.i1 = trunc i64 %fget to i1, !dbg !133
  ret i1 %r.i1, !dbg !133
}

define i1 @ffi_safety_checker_needs_canary(ptr %0, i64 %1) !dbg !134 {
entry:
  %checker = alloca ptr, align 8, !dbg !133
  store ptr %0, ptr %checker, align 8, !dbg !133
  %boundary_idx = alloca i64, align 8, !dbg !133
  store i64 %1, ptr %boundary_idx, align 8, !dbg !133
  %checker1 = load ptr, ptr %checker, align 8, !dbg !137
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !137
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !137
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !137
  %boundaries = load i64, ptr %field, align 8, !dbg !137
  %call = call i64 @List.len(i64 %boundaries), !dbg !137
  %count = alloca i64, align 8, !dbg !137
  store i64 %call, ptr %count, align 8, !dbg !137
    #dbg_declare(ptr %count, !136, !DIExpression(), !138)
  %boundary_idx2 = load i64, ptr %boundary_idx, align 8, !dbg !137
  %ge = icmp sge i64 %boundary_idx2, %call, !dbg !137
  %ge.i64 = zext i1 %ge to i64, !dbg !137
  %cond = trunc i64 %ge.i64 to i1, !dbg !137
  br i1 %cond, label %then, label %else, !dbg !137

then:                                             ; preds = %entry
  ret i1 false, !dbg !139

else:                                             ; preds = %entry
  br label %merge, !dbg !139

merge:                                            ; preds = %else
  %checker3 = load ptr, ptr %checker, align 8, !dbg !140
  %v.i644 = ptrtoint ptr %checker3 to i64, !dbg !140
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !140
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !140
  %boundaries7 = load i64, ptr %field6, align 8, !dbg !140
  %boundary_idx8 = load i64, ptr %boundary_idx, align 8, !dbg !140
  %idx = call i64 @List.__index(i64 %boundaries7, i64 %boundary_idx8), !dbg !140
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !140
  %fget = call i64 @FFIBoundary.__field_get_needs_canary(ptr %f.ptr), !dbg !140
  %r.i1 = trunc i64 %fget to i1, !dbg !140
  ret i1 %r.i1, !dbg !140
}

define i64 @ffi_safety_checker_violation_count(ptr %0) !dbg !141 {
entry:
  %checker = alloca ptr, align 8, !dbg !140
  store ptr %0, ptr %checker, align 8, !dbg !140
  %checker1 = load ptr, ptr %checker, align 8, !dbg !144
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !144
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !144
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !144
  %violations = load i64, ptr %field, align 8, !dbg !144
  %call = call i64 @List.len(i64 %violations), !dbg !144
  %count = alloca i64, align 8, !dbg !144
  store i64 %call, ptr %count, align 8, !dbg !144
    #dbg_declare(ptr %count, !143, !DIExpression(), !145)
  ret i64 %call, !dbg !146
}

define i64 @ffi_safety_checker_warning_count(ptr %0) !dbg !147 {
entry:
  %checker = alloca ptr, align 8, !dbg !146
  store ptr %0, ptr %checker, align 8, !dbg !146
  %checker1 = load ptr, ptr %checker, align 8, !dbg !150
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !150
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !150
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !150
  %warnings = load i64, ptr %field, align 8, !dbg !150
  %call = call i64 @List.len(i64 %warnings), !dbg !150
  %count = alloca i64, align 8, !dbg !150
  store i64 %call, ptr %count, align 8, !dbg !150
    #dbg_declare(ptr %count, !149, !DIExpression(), !151)
  ret i64 %call, !dbg !152
}

define i1 @ffi_safety_checker_has_violations(ptr %0) !dbg !153 {
entry:
  %checker = alloca ptr, align 8, !dbg !152
  store ptr %0, ptr %checker, align 8, !dbg !152
  %checker1 = load ptr, ptr %checker, align 8, !dbg !156
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !156
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !156
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !156
  %violations = load i64, ptr %field, align 8, !dbg !156
  %call = call i64 @List.len(i64 %violations), !dbg !156
  %count = alloca i64, align 8, !dbg !156
  store i64 %call, ptr %count, align 8, !dbg !156
    #dbg_declare(ptr %count, !155, !DIExpression(), !157)
  %gt = icmp sgt i64 %call, 0, !dbg !156
  %gt.i64 = zext i1 %gt to i64, !dbg !156
  %cond = trunc i64 %gt.i64 to i1, !dbg !156
  br i1 %cond, label %then, label %else, !dbg !156

then:                                             ; preds = %entry
  ret i1 true, !dbg !158

else:                                             ; preds = %entry
  br label %merge, !dbg !158

merge:                                            ; preds = %else
  ret i1 false, !dbg !159
}

define ptr @ffi_safety_checker_get_boundaries_for_codegen(ptr %0) !dbg !160 {
entry:
  %checker = alloca ptr, align 8, !dbg !159
  store ptr %0, ptr %checker, align 8, !dbg !159
  %result = alloca i64, align 8, !dbg !165
  %call = call i64 @List.new(), !dbg !165
  store i64 %call, ptr %result, align 8, !dbg !165
    #dbg_declare(ptr %result, !162, !DIExpression(), !166)
  %checker1 = load ptr, ptr %checker, align 8, !dbg !167
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !167
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !167
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !167
  %boundaries = load i64, ptr %field, align 8, !dbg !167
  %call2 = call i64 @List.len(i64 %boundaries), !dbg !167
  %i = alloca i64, align 8, !dbg !167
  store i64 0, ptr %i, align 8, !dbg !167
  br label %for.cond, !dbg !167

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !167
  %cmp = icmp slt i64 %i3, %call2, !dbg !167
  br i1 %cmp, label %for.body, label %for.end, !dbg !167

for.body:                                         ; preds = %for.cond
  %checker4 = load ptr, ptr %checker, align 8, !dbg !168
  %v.i645 = ptrtoint ptr %checker4 to i64, !dbg !168
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !168
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !168
  %boundaries8 = load i64, ptr %field7, align 8, !dbg !168
  %i9 = load i64, ptr %i, align 8, !dbg !168
  %idx = call i64 @List.__index(i64 %boundaries8, i64 %i9), !dbg !168
  %b = alloca i64, align 8, !dbg !168
  store i64 %idx, ptr %b, align 8, !dbg !168
    #dbg_declare(ptr %b, !163, !DIExpression(), !169)
  %needs_instrument = alloca i64, align 8, !dbg !170
  store i64 0, ptr %needs_instrument, align 8, !dbg !170
    #dbg_declare(ptr %needs_instrument, !164, !DIExpression(), !171)
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !170
  %fget = call i64 @FFIBoundary.__field_get_needs_pre_check(ptr %f.ptr), !dbg !170
  %cond = trunc i64 %fget to i1, !dbg !170
  br i1 %cond, label %then, label %else, !dbg !170

for.inc:                                          ; preds = %merge28
  %i.cur = load i64, ptr %i, align 8, !dbg !172
  %i.next = add i64 %i.cur, 1, !dbg !172
  store i64 %i.next, ptr %i, align 8, !dbg !172
  br label %for.cond, !dbg !172

for.end:                                          ; preds = %for.cond
  %result32 = load i64, ptr %result, align 8, !dbg !173
  %ret.ptr = inttoptr i64 %result32 to ptr, !dbg !173
  ret ptr %ret.ptr, !dbg !173

then:                                             ; preds = %for.body
  store i64 1, ptr %needs_instrument, align 8, !dbg !174
  br label %merge, !dbg !174

else:                                             ; preds = %for.body
  br label %merge, !dbg !174

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !174
  %f.ptr10 = inttoptr i64 %idx to ptr, !dbg !174
  %fget11 = call i64 @FFIBoundary.__field_get_needs_post_check(ptr %f.ptr10), !dbg !174
  %cond12 = trunc i64 %fget11 to i1, !dbg !174
  br i1 %cond12, label %then13, label %else14, !dbg !174

then13:                                           ; preds = %merge
  store i64 1, ptr %needs_instrument, align 8, !dbg !175
  br label %merge15, !dbg !175

else14:                                           ; preds = %merge
  br label %merge15, !dbg !175

merge15:                                          ; preds = %else14, %then13
  %ifval16 = phi i64 [ 1, %then13 ], [ 0, %else14 ], !dbg !175
  %f.ptr17 = inttoptr i64 %idx to ptr, !dbg !175
  %fget18 = call i64 @FFIBoundary.__field_get_needs_canary(ptr %f.ptr17), !dbg !175
  %cond19 = trunc i64 %fget18 to i1, !dbg !175
  br i1 %cond19, label %then20, label %else21, !dbg !175

then20:                                           ; preds = %merge15
  store i64 1, ptr %needs_instrument, align 8, !dbg !172
  br label %merge22, !dbg !172

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !172

merge22:                                          ; preds = %else21, %then20
  %ifval23 = phi i64 [ 1, %then20 ], [ 0, %else21 ], !dbg !172
  %needs_instrument24 = load i64, ptr %needs_instrument, align 8, !dbg !172
  %cond25 = trunc i64 %needs_instrument24 to i1, !dbg !172
  br i1 %cond25, label %then26, label %else27, !dbg !172

then26:                                           ; preds = %merge22
  %result29 = load i64, ptr %result, align 8, !dbg !172
  %call30 = call i64 @List.push(i64 %result29, i64 %idx), !dbg !172
  br label %merge28, !dbg !172

else27:                                           ; preds = %merge22
  br label %merge28, !dbg !172

merge28:                                          ; preds = %else27, %then26
  %ifval31 = phi i64 [ %call30, %then26 ], [ 0, %else27 ], !dbg !172
  br label %for.inc, !dbg !172
}

define ptr @ffi_safety_violation_format(ptr %0) !dbg !176 {
entry:
  %v = alloca ptr, align 8, !dbg !173
  store ptr %0, ptr %v, align 8, !dbg !173
  %v1 = load ptr, ptr %v, align 8, !dbg !179
  %v.i64 = ptrtoint ptr %v1 to i64, !dbg !179
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !179
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !179
  %kind = load i64, ptr %field, align 8, !dbg !179
  %a.ptr = inttoptr i64 %kind to ptr, !dbg !179
  %call = call ptr @ffi_violation_kind_name(ptr %a.ptr), !dbg !179
  %r.i64 = ptrtoint ptr %call to i64, !dbg !179
  %kind_name = alloca i64, align 8, !dbg !179
  store i64 %r.i64, ptr %kind_name, align 8, !dbg !179
    #dbg_declare(ptr %kind_name, !178, !DIExpression(), !180)
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 %r.i64), !dbg !181
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !181
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !181
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !181
  %v4 = load ptr, ptr %v, align 8, !dbg !181
  %field5 = call i64 @FFISafetyViolation.__field_get_source_line(ptr %v4), !dbg !181
  %istr = call ptr @__vela_i64_to_string(i64 %field5), !dbg !181
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !181
  %concat6 = call ptr @__vela_string_concat(i64 %concat.i643, i64 %istr.i64), !dbg !181
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !181
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i647, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !181
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !181
  %v10 = load ptr, ptr %v, align 8, !dbg !181
  %field11 = call i64 @FFISafetyViolation.__field_get_source_col(ptr %v10), !dbg !181
  %istr12 = call ptr @__vela_i64_to_string(i64 %field11), !dbg !181
  %istr.i6413 = ptrtoint ptr %istr12 to i64, !dbg !181
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i649, i64 %istr.i6413), !dbg !181
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !181
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !181
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !181
  %v18 = load ptr, ptr %v, align 8, !dbg !181
  %field19 = call i64 @FFISafetyViolation.__field_get_message(ptr %v18), !dbg !181
  %concat20 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 %field19), !dbg !181
  %concat.i6421 = ptrtoint ptr %concat20 to i64, !dbg !181
  %ret.ptr = inttoptr i64 %concat.i6421 to ptr, !dbg !181
  ret ptr %ret.ptr, !dbg !181
}

declare ptr @__vela_string_concat(ptr, ptr)

declare ptr @__vela_i64_to_string(i64)

define ptr @ffi_safety_checker_summary(ptr %0) !dbg !182 {
entry:
  %checker = alloca ptr, align 8, !dbg !181
  store ptr %0, ptr %checker, align 8, !dbg !181
  %checker1 = load ptr, ptr %checker, align 8, !dbg !189
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !189
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !189
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !189
  %boundaries = load i64, ptr %field, align 8, !dbg !189
  %call = call i64 @List.len(i64 %boundaries), !dbg !189
  %b_count = alloca i64, align 8, !dbg !189
  store i64 %call, ptr %b_count, align 8, !dbg !189
    #dbg_declare(ptr %b_count, !184, !DIExpression(), !190)
  %checker2 = load ptr, ptr %checker, align 8, !dbg !191
  %v.i643 = ptrtoint ptr %checker2 to i64, !dbg !191
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !191
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !191
  %violations = load i64, ptr %field5, align 8, !dbg !191
  %call6 = call i64 @List.len(i64 %violations), !dbg !191
  %v_count = alloca i64, align 8, !dbg !191
  store i64 %call6, ptr %v_count, align 8, !dbg !191
    #dbg_declare(ptr %v_count, !185, !DIExpression(), !192)
  %checker7 = load ptr, ptr %checker, align 8, !dbg !193
  %v.i648 = ptrtoint ptr %checker7 to i64, !dbg !193
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !193
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 4, !dbg !193
  %warnings = load i64, ptr %field10, align 8, !dbg !193
  %call11 = call i64 @List.len(i64 %warnings), !dbg !193
  %w_count = alloca i64, align 8, !dbg !193
  store i64 %call11, ptr %w_count, align 8, !dbg !193
    #dbg_declare(ptr %w_count, !186, !DIExpression(), !194)
  %checker12 = load ptr, ptr %checker, align 8, !dbg !195
  %v.i6413 = ptrtoint ptr %checker12 to i64, !dbg !195
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !195
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 2, !dbg !195
  %arenas = load i64, ptr %field15, align 8, !dbg !195
  %call16 = call i64 @List.len(i64 %arenas), !dbg !195
  %a_count = alloca i64, align 8, !dbg !195
  store i64 %call16, ptr %a_count, align 8, !dbg !195
    #dbg_declare(ptr %a_count, !187, !DIExpression(), !196)
  %checker17 = load ptr, ptr %checker, align 8, !dbg !197
  %v.i6418 = ptrtoint ptr %checker17 to i64, !dbg !197
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !197
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 0, !dbg !197
  %check_level = load i64, ptr %field20, align 8, !dbg !197
  %a.ptr = inttoptr i64 %check_level to ptr, !dbg !197
  %call21 = call ptr @ffi_check_level_name(ptr %a.ptr), !dbg !197
  %r.i64 = ptrtoint ptr %call21 to i64, !dbg !197
  %level_name = alloca i64, align 8, !dbg !197
  store i64 %r.i64, ptr %level_name, align 8, !dbg !197
    #dbg_declare(ptr %level_name, !188, !DIExpression(), !198)
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), i64 %r.i64), !dbg !199
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !199
  %concat22 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !199
  %concat.i6423 = ptrtoint ptr %concat22 to i64, !dbg !199
  %istr = call ptr @__vela_i64_to_string(i64 %call), !dbg !199
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !199
  %concat24 = call ptr @__vela_string_concat(i64 %concat.i6423, i64 %istr.i64), !dbg !199
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !199
  %concat26 = call ptr @__vela_string_concat(i64 %concat.i6425, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !199
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !199
  %istr28 = call ptr @__vela_i64_to_string(i64 %call16), !dbg !199
  %istr.i6429 = ptrtoint ptr %istr28 to i64, !dbg !199
  %concat30 = call ptr @__vela_string_concat(i64 %concat.i6427, i64 %istr.i6429), !dbg !199
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !199
  %concat32 = call ptr @__vela_string_concat(i64 %concat.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !199
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !199
  %istr34 = call ptr @__vela_i64_to_string(i64 %call6), !dbg !199
  %istr.i6435 = ptrtoint ptr %istr34 to i64, !dbg !199
  %concat36 = call ptr @__vela_string_concat(i64 %concat.i6433, i64 %istr.i6435), !dbg !199
  %concat.i6437 = ptrtoint ptr %concat36 to i64, !dbg !199
  %concat38 = call ptr @__vela_string_concat(i64 %concat.i6437, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !199
  %concat.i6439 = ptrtoint ptr %concat38 to i64, !dbg !199
  %istr40 = call ptr @__vela_i64_to_string(i64 %call11), !dbg !199
  %istr.i6441 = ptrtoint ptr %istr40 to i64, !dbg !199
  %concat42 = call ptr @__vela_string_concat(i64 %concat.i6439, i64 %istr.i6441), !dbg !199
  %concat.i6443 = ptrtoint ptr %concat42 to i64, !dbg !199
  %concat44 = call ptr @__vela_string_concat(i64 %concat.i6443, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !199
  %concat.i6445 = ptrtoint ptr %concat44 to i64, !dbg !199
  %ret.ptr = inttoptr i64 %concat.i6445 to ptr, !dbg !199
  ret ptr %ret.ptr, !dbg !199
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/ffi/safety.vl", directory: ".")
!2 = distinct !DISubprogram(name: "ffi_check_level_name", linkageName: "ffi_check_level_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 85, column: 33, scope: !2)
!6 = !DILocation(line: 83, column: 33, scope: !2)
!7 = !DILocation(line: 84, column: 39, scope: !2)
!8 = distinct !DISubprogram(name: "check_level_needs_canary", linkageName: "check_level_needs_canary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!9 = !DILocation(line: 92, column: 33, scope: !8)
!10 = !DILocation(line: 90, column: 33, scope: !8)
!11 = !DILocation(line: 91, column: 39, scope: !8)
!12 = distinct !DISubprogram(name: "check_level_needs_full", linkageName: "check_level_needs_full", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 98, column: 16, scope: !12)
!14 = !DILocation(line: 97, column: 33, scope: !12)
!15 = distinct !DISubprogram(name: "ffi_violation_kind_name", linkageName: "ffi_violation_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!16 = !DILocation(line: 110, column: 56, scope: !15)
!17 = !DILocation(line: 103, column: 63, scope: !15)
!18 = !DILocation(line: 104, column: 59, scope: !15)
!19 = !DILocation(line: 105, column: 62, scope: !15)
!20 = !DILocation(line: 106, column: 51, scope: !15)
!21 = !DILocation(line: 107, column: 57, scope: !15)
!22 = !DILocation(line: 108, column: 58, scope: !15)
!23 = !DILocation(line: 109, column: 55, scope: !15)
!24 = distinct !DISubprogram(name: "ffi_violation_is_warning", linkageName: "ffi_violation_is_warning", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 117, column: 16, scope: !24)
!26 = !DILocation(line: 115, column: 51, scope: !24)
!27 = !DILocation(line: 116, column: 55, scope: !24)
!28 = distinct !DISubprogram(name: "ffi_safety_checker_new", linkageName: "ffi_safety_checker_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = !DILocation(line: 125, column: 5, scope: !28)
!30 = distinct !DISubprogram(name: "ffi_safety_checker_enter_foreign_block", linkageName: "ffi_safety_checker_enter_foreign_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!31 = !DILocation(line: 139, column: 33, scope: !30)
!32 = distinct !DISubprogram(name: "ffi_safety_checker_exit_foreign_block", linkageName: "ffi_safety_checker_exit_foreign_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = !DILocation(line: 143, column: 37, scope: !32)
!34 = distinct !DISubprogram(name: "ffi_safety_checker_enter_safe_wrapper", linkageName: "ffi_safety_checker_enter_safe_wrapper", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!35 = !DILocation(line: 147, column: 32, scope: !34)
!36 = distinct !DISubprogram(name: "ffi_safety_checker_exit_safe_wrapper", linkageName: "ffi_safety_checker_exit_safe_wrapper", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = !DILocation(line: 151, column: 36, scope: !36)
!38 = distinct !DISubprogram(name: "ffi_safety_checker_register_call", linkageName: "ffi_safety_checker_register_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !39)
!39 = !{!40, !42, !43, !44, !45, !46, !47, !48, !49, !50, !51}
!40 = !DILocalVariable(name: "in_block", scope: !38, file: !1, line: 159, type: !41)
!41 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!42 = !DILocalVariable(name: "in_wrapper", scope: !38, file: !1, line: 160, type: !41)
!43 = !DILocalVariable(name: "wants_canary", scope: !38, file: !1, line: 161, type: !41)
!44 = !DILocalVariable(name: "wants_full", scope: !38, file: !1, line: 162, type: !41)
!45 = !DILocalVariable(name: "needs_pre", scope: !38, file: !1, line: 163, type: !41)
!46 = !DILocalVariable(name: "needs_post", scope: !38, file: !1, line: 164, type: !41)
!47 = !DILocalVariable(name: "has_arena", scope: !38, file: !1, line: 172, type: !41)
!48 = !DILocalVariable(name: "arena", scope: !38, file: !1, line: 175, type: !41)
!49 = !DILocalVariable(name: "boundary", scope: !38, file: !1, line: 183, type: !41)
!50 = !DILocalVariable(name: "updated_arenas", scope: !38, file: !1, line: 201, type: !41)
!51 = !DILocalVariable(name: "a", scope: !38, file: !1, line: 203, type: !41)
!52 = !DILocation(line: 159, column: 5, scope: !38)
!53 = !DILocation(line: 159, scope: !38)
!54 = !DILocation(line: 160, column: 5, scope: !38)
!55 = !DILocation(line: 160, scope: !38)
!56 = !DILocation(line: 161, column: 5, scope: !38)
!57 = !DILocation(line: 161, scope: !38)
!58 = !DILocation(line: 162, column: 5, scope: !38)
!59 = !DILocation(line: 162, scope: !38)
!60 = !DILocation(line: 163, column: 5, scope: !38)
!61 = !DILocation(line: 163, scope: !38)
!62 = !DILocation(line: 164, column: 5, scope: !38)
!63 = !DILocation(line: 164, scope: !38)
!64 = !DILocation(line: 168, column: 24, scope: !38)
!65 = !DILocation(line: 172, column: 5, scope: !38)
!66 = !DILocation(line: 172, scope: !38)
!67 = !DILocation(line: 167, column: 23, scope: !38)
!68 = !DILocation(line: 174, column: 9, scope: !38)
!69 = !DILocation(line: 178, column: 31, scope: !38)
!70 = !DILocation(line: 183, column: 5, scope: !38)
!71 = !DILocation(line: 183, scope: !38)
!72 = !DILocation(line: 201, column: 5, scope: !38)
!73 = !DILocation(line: 201, scope: !38)
!74 = !DILocation(line: 202, column: 5, scope: !38)
!75 = !DILocation(line: 175, column: 13, scope: !38)
!76 = !DILocation(line: 175, scope: !38)
!77 = !DILocation(line: 203, column: 9, scope: !38)
!78 = !DILocation(line: 203, scope: !38)
!79 = !DILocation(line: 216, column: 20, scope: !38)
!80 = distinct !DISubprogram(name: "ffi_safety_checker_create_ffi_arena", linkageName: "ffi_safety_checker_create_ffi_arena", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !81)
!81 = !{!82}
!82 = !DILocalVariable(name: "id", scope: !80, file: !1, line: 241, type: !41)
!83 = !DILocation(line: 241, column: 5, scope: !80)
!84 = !DILocation(line: 241, scope: !80)
!85 = !DILocation(line: 242, column: 27, scope: !80)
!86 = !DILocation(line: 250, column: 5, scope: !80)
!87 = distinct !DISubprogram(name: "ffi_safety_checker_destroy_ffi_arena", linkageName: "ffi_safety_checker_destroy_ffi_arena", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !88)
!88 = !{!89, !90, !91}
!89 = !DILocalVariable(name: "found", scope: !87, file: !1, line: 254, type: !41)
!90 = !DILocalVariable(name: "updated", scope: !87, file: !1, line: 255, type: !41)
!91 = !DILocalVariable(name: "a", scope: !87, file: !1, line: 257, type: !41)
!92 = !DILocation(line: 254, column: 5, scope: !87)
!93 = !DILocation(line: 254, scope: !87)
!94 = !DILocation(line: 255, column: 5, scope: !87)
!95 = !DILocation(line: 255, scope: !87)
!96 = !DILocation(line: 256, column: 5, scope: !87)
!97 = !DILocation(line: 257, column: 9, scope: !87)
!98 = !DILocation(line: 257, scope: !87)
!99 = !DILocation(line: 260, column: 23, scope: !87)
!100 = !DILocation(line: 275, column: 20, scope: !87)
!101 = !DILocation(line: 276, column: 5, scope: !87)
!102 = distinct !DISubprogram(name: "ffi_safety_checker_validate", linkageName: "ffi_safety_checker_validate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !103)
!103 = !{!104, !105, !106, !107}
!104 = !DILocalVariable(name: "b", scope: !102, file: !1, line: 286, type: !41)
!105 = !DILocalVariable(name: "wf", scope: !102, file: !1, line: 300, type: !41)
!106 = !DILocalVariable(name: "a", scope: !102, file: !1, line: 334, type: !41)
!107 = !DILocalVariable(name: "bc_count", scope: !102, file: !1, line: 345, type: !41)
!108 = !DILocation(line: 283, column: 28, scope: !102)
!109 = !DILocation(line: 284, column: 23, scope: !102)
!110 = !DILocation(line: 285, column: 5, scope: !102)
!111 = !DILocation(line: 286, column: 9, scope: !102)
!112 = !DILocation(line: 286, scope: !102)
!113 = !DILocation(line: 300, column: 17, scope: !102)
!114 = !DILocation(line: 333, column: 5, scope: !102)
!115 = !DILocation(line: 300, scope: !102)
!116 = !DILocation(line: 334, column: 9, scope: !102)
!117 = !DILocation(line: 334, scope: !102)
!118 = !DILocation(line: 345, column: 5, scope: !102)
!119 = !DILocation(line: 345, scope: !102)
!120 = distinct !DISubprogram(name: "ffi_safety_checker_needs_pre_check", linkageName: "ffi_safety_checker_needs_pre_check", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !121)
!121 = !{!122}
!122 = !DILocalVariable(name: "count", scope: !120, file: !1, line: 366, type: !41)
!123 = !DILocation(line: 366, column: 5, scope: !120)
!124 = !DILocation(line: 366, scope: !120)
!125 = !DILocation(line: 367, column: 32, scope: !120)
!126 = !DILocation(line: 368, column: 5, scope: !120)
!127 = distinct !DISubprogram(name: "ffi_safety_checker_needs_post_check", linkageName: "ffi_safety_checker_needs_post_check", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !128)
!128 = !{!129}
!129 = !DILocalVariable(name: "count", scope: !127, file: !1, line: 371, type: !41)
!130 = !DILocation(line: 371, column: 5, scope: !127)
!131 = !DILocation(line: 371, scope: !127)
!132 = !DILocation(line: 372, column: 32, scope: !127)
!133 = !DILocation(line: 373, column: 5, scope: !127)
!134 = distinct !DISubprogram(name: "ffi_safety_checker_needs_canary", linkageName: "ffi_safety_checker_needs_canary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !135)
!135 = !{!136}
!136 = !DILocalVariable(name: "count", scope: !134, file: !1, line: 376, type: !41)
!137 = !DILocation(line: 376, column: 5, scope: !134)
!138 = !DILocation(line: 376, scope: !134)
!139 = !DILocation(line: 377, column: 32, scope: !134)
!140 = !DILocation(line: 378, column: 5, scope: !134)
!141 = distinct !DISubprogram(name: "ffi_safety_checker_violation_count", linkageName: "ffi_safety_checker_violation_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !142)
!142 = !{!143}
!143 = !DILocalVariable(name: "count", scope: !141, file: !1, line: 381, type: !41)
!144 = !DILocation(line: 381, column: 5, scope: !141)
!145 = !DILocation(line: 381, scope: !141)
!146 = !DILocation(line: 382, column: 5, scope: !141)
!147 = distinct !DISubprogram(name: "ffi_safety_checker_warning_count", linkageName: "ffi_safety_checker_warning_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !148)
!148 = !{!149}
!149 = !DILocalVariable(name: "count", scope: !147, file: !1, line: 385, type: !41)
!150 = !DILocation(line: 385, column: 5, scope: !147)
!151 = !DILocation(line: 385, scope: !147)
!152 = !DILocation(line: 386, column: 5, scope: !147)
!153 = distinct !DISubprogram(name: "ffi_safety_checker_has_violations", linkageName: "ffi_safety_checker_has_violations", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !154)
!154 = !{!155}
!155 = !DILocalVariable(name: "count", scope: !153, file: !1, line: 389, type: !41)
!156 = !DILocation(line: 389, column: 5, scope: !153)
!157 = !DILocation(line: 389, scope: !153)
!158 = !DILocation(line: 390, column: 20, scope: !153)
!159 = !DILocation(line: 391, column: 5, scope: !153)
!160 = distinct !DISubprogram(name: "ffi_safety_checker_get_boundaries_for_codegen", linkageName: "ffi_safety_checker_get_boundaries_for_codegen", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !161)
!161 = !{!162, !163, !164}
!162 = !DILocalVariable(name: "result", scope: !160, file: !1, line: 395, type: !41)
!163 = !DILocalVariable(name: "b", scope: !160, file: !1, line: 397, type: !41)
!164 = !DILocalVariable(name: "needs_instrument", scope: !160, file: !1, line: 398, type: !41)
!165 = !DILocation(line: 395, column: 5, scope: !160)
!166 = !DILocation(line: 395, scope: !160)
!167 = !DILocation(line: 396, column: 5, scope: !160)
!168 = !DILocation(line: 397, column: 9, scope: !160)
!169 = !DILocation(line: 397, scope: !160)
!170 = !DILocation(line: 398, column: 9, scope: !160)
!171 = !DILocation(line: 398, scope: !160)
!172 = !DILocation(line: 401, column: 46, scope: !160)
!173 = !DILocation(line: 404, column: 5, scope: !160)
!174 = !DILocation(line: 399, column: 49, scope: !160)
!175 = !DILocation(line: 400, column: 50, scope: !160)
!176 = distinct !DISubprogram(name: "ffi_safety_violation_format", linkageName: "ffi_safety_violation_format", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !177)
!177 = !{!178}
!178 = !DILocalVariable(name: "kind_name", scope: !176, file: !1, line: 411, type: !41)
!179 = !DILocation(line: 411, column: 5, scope: !176)
!180 = !DILocation(line: 411, scope: !176)
!181 = !DILocation(line: 412, column: 5, scope: !176)
!182 = distinct !DISubprogram(name: "ffi_safety_checker_summary", linkageName: "ffi_safety_checker_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !183)
!183 = !{!184, !185, !186, !187, !188}
!184 = !DILocalVariable(name: "b_count", scope: !182, file: !1, line: 416, type: !41)
!185 = !DILocalVariable(name: "v_count", scope: !182, file: !1, line: 417, type: !41)
!186 = !DILocalVariable(name: "w_count", scope: !182, file: !1, line: 418, type: !41)
!187 = !DILocalVariable(name: "a_count", scope: !182, file: !1, line: 419, type: !41)
!188 = !DILocalVariable(name: "level_name", scope: !182, file: !1, line: 420, type: !41)
!189 = !DILocation(line: 416, column: 5, scope: !182)
!190 = !DILocation(line: 416, scope: !182)
!191 = !DILocation(line: 417, column: 5, scope: !182)
!192 = !DILocation(line: 417, scope: !182)
!193 = !DILocation(line: 418, column: 5, scope: !182)
!194 = !DILocation(line: 418, scope: !182)
!195 = !DILocation(line: 419, column: 5, scope: !182)
!196 = !DILocation(line: 419, scope: !182)
!197 = !DILocation(line: 420, column: 5, scope: !182)
!198 = !DILocation(line: 420, scope: !182)
!199 = !DILocation(line: 421, column: 5, scope: !182)
