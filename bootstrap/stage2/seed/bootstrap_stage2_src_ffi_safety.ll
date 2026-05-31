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

define i64 @FFISafetyViolation.__field_get_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @FFISafetyViolation.__field_set_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFISafetyViolation.__field_get_source_line(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %source_line = load i64, ptr %f.ptr, align 8
  ret i64 %source_line
}

define i64 @FFISafetyViolation.__field_set_source_line(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFISafetyViolation.__field_get_source_col(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %source_col = load i64, ptr %f.ptr, align 8
  ret i64 %source_col
}

define i64 @FFISafetyViolation.__field_set_source_col(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFISafetyViolation.__field_get_message(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %message = load i64, ptr %f.ptr, align 8
  ret i64 %message
}

define i64 @FFISafetyViolation.__field_set_message(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFISafetyViolation.__field_get_call_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %call_name = load i64, ptr %f.ptr, align 8
  ret i64 %call_name
}

define i64 @FFISafetyViolation.__field_set_call_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIBoundary.__field_get_call_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %call_name = load i64, ptr %f.ptr, align 8
  ret i64 %call_name
}

define i64 @FFIBoundary.__field_set_call_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIBoundary.__field_get_source_line(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %source_line = load i64, ptr %f.ptr, align 8
  ret i64 %source_line
}

define i64 @FFIBoundary.__field_set_source_line(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIBoundary.__field_get_source_col(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %source_col = load i64, ptr %f.ptr, align 8
  ret i64 %source_col
}

define i64 @FFIBoundary.__field_set_source_col(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIBoundary.__field_get_trust_level(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %trust_level = load i64, ptr %f.ptr, align 8
  ret i64 %trust_level
}

define i64 @FFIBoundary.__field_set_trust_level(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIBoundary.__field_get_has_reason(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %has_reason = load i64, ptr %f.ptr, align 8
  ret i64 %has_reason
}

define i64 @FFIBoundary.__field_set_has_reason(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIBoundary.__field_get_reason(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %reason = load i64, ptr %f.ptr, align 8
  ret i64 %reason
}

define i64 @FFIBoundary.__field_set_reason(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIBoundary.__field_get_uses_ffi_arena(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %uses_ffi_arena = load i64, ptr %f.ptr, align 8
  ret i64 %uses_ffi_arena
}

define i64 @FFIBoundary.__field_set_uses_ffi_arena(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIBoundary.__field_get_ffi_arena_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %ffi_arena_id = load i64, ptr %f.ptr, align 8
  ret i64 %ffi_arena_id
}

define i64 @FFIBoundary.__field_set_ffi_arena_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIBoundary.__field_get_pointer_args(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  %pointer_args = load i64, ptr %f.ptr, align 8
  ret i64 %pointer_args
}

define i64 @FFIBoundary.__field_set_pointer_args(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIBoundary.__field_get_needs_pre_check(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  %needs_pre_check = load i64, ptr %f.ptr, align 8
  ret i64 %needs_pre_check
}

define i64 @FFIBoundary.__field_set_needs_pre_check(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIBoundary.__field_get_needs_post_check(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  %needs_post_check = load i64, ptr %f.ptr, align 8
  ret i64 %needs_post_check
}

define i64 @FFIBoundary.__field_set_needs_post_check(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIBoundary.__field_get_needs_canary(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11
  %needs_canary = load i64, ptr %f.ptr, align 8
  ret i64 %needs_canary
}

define i64 @FFIBoundary.__field_set_needs_canary(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIBoundary.__field_get_in_foreign_block(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12
  %in_foreign_block = load i64, ptr %f.ptr, align 8
  ret i64 %in_foreign_block
}

define i64 @FFIBoundary.__field_set_in_foreign_block(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIBoundary.__field_get_in_safe_wrapper(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13
  %in_safe_wrapper = load i64, ptr %f.ptr, align 8
  ret i64 %in_safe_wrapper
}

define i64 @FFIBoundary.__field_set_in_safe_wrapper(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIArenaInfo.__field_get_arena_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %arena_id = load i64, ptr %f.ptr, align 8
  ret i64 %arena_id
}

define i64 @FFIArenaInfo.__field_set_arena_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIArenaInfo.__field_get_size_bytes(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %size_bytes = load i64, ptr %f.ptr, align 8
  ret i64 %size_bytes
}

define i64 @FFIArenaInfo.__field_set_size_bytes(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIArenaInfo.__field_get_has_guard_pages(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %has_guard_pages = load i64, ptr %f.ptr, align 8
  ret i64 %has_guard_pages
}

define i64 @FFIArenaInfo.__field_set_has_guard_pages(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIArenaInfo.__field_get_is_active(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %is_active = load i64, ptr %f.ptr, align 8
  ret i64 %is_active
}

define i64 @FFIArenaInfo.__field_set_is_active(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFIArenaInfo.__field_get_call_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %call_count = load i64, ptr %f.ptr, align 8
  ret i64 %call_count
}

define i64 @FFIArenaInfo.__field_set_call_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFISafetyChecker.__field_get_check_level(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %check_level = load i64, ptr %f.ptr, align 8
  ret i64 %check_level
}

define i64 @FFISafetyChecker.__field_set_check_level(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFISafetyChecker.__field_get_boundaries(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %boundaries = load i64, ptr %f.ptr, align 8
  ret i64 %boundaries
}

define i64 @FFISafetyChecker.__field_set_boundaries(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFISafetyChecker.__field_get_arenas(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %arenas = load i64, ptr %f.ptr, align 8
  ret i64 %arenas
}

define i64 @FFISafetyChecker.__field_set_arenas(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFISafetyChecker.__field_get_violations(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %violations = load i64, ptr %f.ptr, align 8
  ret i64 %violations
}

define i64 @FFISafetyChecker.__field_set_violations(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFISafetyChecker.__field_get_warnings(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %warnings = load i64, ptr %f.ptr, align 8
  ret i64 %warnings
}

define i64 @FFISafetyChecker.__field_set_warnings(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFISafetyChecker.__field_get_next_arena_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %next_arena_id = load i64, ptr %f.ptr, align 8
  ret i64 %next_arena_id
}

define i64 @FFISafetyChecker.__field_set_next_arena_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFISafetyChecker.__field_get_foreign_block_depth(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %foreign_block_depth = load i64, ptr %f.ptr, align 8
  ret i64 %foreign_block_depth
}

define i64 @FFISafetyChecker.__field_set_foreign_block_depth(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFISafetyChecker.__field_get_safe_wrapper_depth(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %safe_wrapper_depth = load i64, ptr %f.ptr, align 8
  ret i64 %safe_wrapper_depth
}

define i64 @FFISafetyChecker.__field_set_safe_wrapper_depth(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FFISafetyChecker.__field_get_validated(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  %validated = load i64, ptr %f.ptr, align 8
  ret i64 %validated
}

define i64 @FFISafetyChecker.__field_set_validated(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ffi_check_level_name(i64 %0) !dbg !2 {
entry:
  %level = alloca i64, align 8
  store i64 %0, ptr %level, align 8
  %level1 = load i64, ptr %level, align 8, !tbaa !5
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %level1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !9
  ret i64 %match.val, !dbg !9

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !10

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !10
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !10

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !11

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !11
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !11

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !9
}

define internal i64 @check_level_needs_canary(i64 %0) !dbg !12 {
entry:
  %level = alloca i64, align 8, !dbg !9
  store i64 %0, ptr %level, align 8, !dbg !9
  %level1 = load i64, ptr %level, align 8, !dbg !9, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !9
  store i64 0, ptr %match.res, align 8, !dbg !9
  %tag = and i64 %level1, 255, !dbg !9
  %match.cmp = icmp eq i64 %tag, 0, !dbg !9
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !9

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !13
  ret i64 %match.val, !dbg !13

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !14

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !14
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !14

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !15

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !15
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !15

match.arm5:                                       ; preds = %match.next4
  ret i64 1, !dbg !13
}

define internal i64 @check_level_needs_full(i64 %0) !dbg !16 {
entry:
  %level = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %level, align 8, !dbg !13
  %level1 = load i64, ptr %level, align 8, !dbg !13, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !13
  store i64 0, ptr %match.res, align 8, !dbg !13
  %tag = and i64 %level1, 255, !dbg !13
  %match.cmp = icmp eq i64 %tag, 2, !dbg !13
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !13

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !17
  ret i64 %match.val, !dbg !17

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !18

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !18

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !17
}

define i64 @ffi_violation_kind_name(i64 %0) !dbg !19 {
entry:
  %kind = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %kind, align 8, !dbg !17
  %kind1 = load i64, ptr %kind, align 8, !dbg !17, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !17
  store i64 0, ptr %match.res, align 8, !dbg !17
  %tag = and i64 %kind1, 255, !dbg !17
  %match.cmp = icmp eq i64 %tag, 0, !dbg !17
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !17

match.end:                                        ; preds = %match.next19
  %match.val = load i64, ptr %match.res, align 8, !dbg !20
  ret i64 %match.val, !dbg !20

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !21

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !21
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !21

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !22

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !22
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !22

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !23

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !23
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !23

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !24

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !24
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !24

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !25

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !25
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !25

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !26

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !26
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !26

match.arm17:                                      ; preds = %match.next16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !27

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !27
  br i1 %match.cmp21, label %match.arm20, label %match.end, !dbg !27

match.arm20:                                      ; preds = %match.next19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !20
}

define internal i64 @ffi_violation_is_warning(i64 %0) !dbg !28 {
entry:
  %kind = alloca i64, align 8, !dbg !20
  store i64 %0, ptr %kind, align 8, !dbg !20
  %kind1 = load i64, ptr %kind, align 8, !dbg !20, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !20
  store i64 0, ptr %match.res, align 8, !dbg !20
  %tag = and i64 %kind1, 255, !dbg !20
  %match.cmp = icmp eq i64 %tag, 3, !dbg !20
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !20

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !29
  ret i64 %match.val, !dbg !29

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !30

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 6, !dbg !30
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !30

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !31

match.next4:                                      ; preds = %match.next
  br label %match.arm5, !dbg !31

match.arm5:                                       ; preds = %match.next4
  ret i64 0, !dbg !29
}

define i64 @ffi_safety_checker_new(i64 %0) !dbg !32 {
entry:
  %level = alloca i64, align 8, !dbg !29
  store i64 %0, ptr %level, align 8, !dbg !29
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !33
  %level1 = load i64, ptr %level, align 8, !dbg !33, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !33
  store i64 %level1, ptr %field, align 8, !dbg !33
  %call = call i64 @List.new(), !dbg !33
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !33
  store i64 %call, ptr %field2, align 8, !dbg !33
  %call3 = call i64 @List.new(), !dbg !33
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !33
  store i64 %call3, ptr %field4, align 8, !dbg !33
  %call5 = call i64 @List.new(), !dbg !33
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !33
  store i64 %call5, ptr %field6, align 8, !dbg !33
  %call7 = call i64 @List.new(), !dbg !33
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !33
  store i64 %call7, ptr %field8, align 8, !dbg !33
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !33
  store i64 1, ptr %field9, align 8, !dbg !33
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !33
  store i64 0, ptr %field10, align 8, !dbg !33
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !33
  store i64 0, ptr %field11, align 8, !dbg !33
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !33
  store i64 0, ptr %field12, align 8, !dbg !33
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !33
  ret i64 %struct.i64, !dbg !33
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define i64 @ffi_safety_checker_enter_foreign_block(i64 %0) !dbg !34 {
entry:
  %checker = alloca i64, align 8, !dbg !33
  store i64 %0, ptr %checker, align 8, !dbg !33
  %checker1 = load i64, ptr %checker, align 8, !dbg !35, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !35
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !35
  %foreign_block_depth = load i64, ptr %field, align 8, !dbg !35
  %add = add i64 %foreign_block_depth, 1, !dbg !35
  %checker2 = load i64, ptr %checker, align 8, !dbg !35, !tbaa !5
  %s.ptr3 = inttoptr i64 %checker2 to ptr, !dbg !35
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 6, !dbg !35
  store i64 %add, ptr %field4, align 8, !dbg !35
  ret i64 %add, !dbg !35
}

define i64 @ffi_safety_checker_exit_foreign_block(i64 %0) !dbg !36 {
entry:
  %checker = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %checker, align 8, !dbg !35
  %checker1 = load i64, ptr %checker, align 8, !dbg !35, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !35
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !35
  %foreign_block_depth = load i64, ptr %field, align 8, !dbg !35
  %gt = icmp sgt i64 %foreign_block_depth, 0, !dbg !35
  %gt.i64 = zext i1 %gt to i64, !dbg !35
  %cond = trunc i64 %gt.i64 to i1, !dbg !35
  br i1 %cond, label %then, label %else, !dbg !35

then:                                             ; preds = %entry
  %checker2 = load i64, ptr %checker, align 8, !dbg !37, !tbaa !5
  %s.ptr3 = inttoptr i64 %checker2 to ptr, !dbg !37
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 6, !dbg !37
  %foreign_block_depth5 = load i64, ptr %field4, align 8, !dbg !37
  %sub = sub i64 %foreign_block_depth5, 1, !dbg !37
  %checker6 = load i64, ptr %checker, align 8, !dbg !37, !tbaa !5
  %s.ptr7 = inttoptr i64 %checker6 to ptr, !dbg !37
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 6, !dbg !37
  store i64 %sub, ptr %field8, align 8, !dbg !37
  br label %merge, !dbg !37

else:                                             ; preds = %entry
  br label %merge, !dbg !37

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %sub, %then ], [ 0, %else ], !dbg !37
  ret i64 %ifval, !dbg !37
}

define i64 @ffi_safety_checker_enter_safe_wrapper(i64 %0) !dbg !38 {
entry:
  %checker = alloca i64, align 8, !dbg !37
  store i64 %0, ptr %checker, align 8, !dbg !37
  %checker1 = load i64, ptr %checker, align 8, !dbg !39, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !39
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !39
  %safe_wrapper_depth = load i64, ptr %field, align 8, !dbg !39
  %add = add i64 %safe_wrapper_depth, 1, !dbg !39
  %checker2 = load i64, ptr %checker, align 8, !dbg !39, !tbaa !5
  %s.ptr3 = inttoptr i64 %checker2 to ptr, !dbg !39
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 7, !dbg !39
  store i64 %add, ptr %field4, align 8, !dbg !39
  ret i64 %add, !dbg !39
}

define i64 @ffi_safety_checker_exit_safe_wrapper(i64 %0) !dbg !40 {
entry:
  %checker = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %checker, align 8, !dbg !39
  %checker1 = load i64, ptr %checker, align 8, !dbg !39, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !39
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !39
  %safe_wrapper_depth = load i64, ptr %field, align 8, !dbg !39
  %gt = icmp sgt i64 %safe_wrapper_depth, 0, !dbg !39
  %gt.i64 = zext i1 %gt to i64, !dbg !39
  %cond = trunc i64 %gt.i64 to i1, !dbg !39
  br i1 %cond, label %then, label %else, !dbg !39

then:                                             ; preds = %entry
  %checker2 = load i64, ptr %checker, align 8, !dbg !41, !tbaa !5
  %s.ptr3 = inttoptr i64 %checker2 to ptr, !dbg !41
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 7, !dbg !41
  %safe_wrapper_depth5 = load i64, ptr %field4, align 8, !dbg !41
  %sub = sub i64 %safe_wrapper_depth5, 1, !dbg !41
  %checker6 = load i64, ptr %checker, align 8, !dbg !41, !tbaa !5
  %s.ptr7 = inttoptr i64 %checker6 to ptr, !dbg !41
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 7, !dbg !41
  store i64 %sub, ptr %field8, align 8, !dbg !41
  br label %merge, !dbg !41

else:                                             ; preds = %entry
  br label %merge, !dbg !41

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %sub, %then ], [ 0, %else ], !dbg !41
  ret i64 %ifval, !dbg !41
}

define i64 @ffi_safety_checker_register_call(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6, i64 %7, i64 %8) !dbg !42 {
entry:
  %checker = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %checker, align 8, !dbg !41
  %name = alloca i64, align 8, !dbg !41
  store i64 %1, ptr %name, align 8, !dbg !41
  %line = alloca i64, align 8, !dbg !41
  store i64 %2, ptr %line, align 8, !dbg !41
  %col = alloca i64, align 8, !dbg !41
  store i64 %3, ptr %col, align 8, !dbg !41
  %pointer_arg_count = alloca i64, align 8, !dbg !41
  store i64 %4, ptr %pointer_arg_count, align 8, !dbg !41
  %has_trust = alloca i64, align 8, !dbg !41
  store i64 %5, ptr %has_trust, align 8, !dbg !41
  %has_reason = alloca i64, align 8, !dbg !41
  store i64 %6, ptr %has_reason, align 8, !dbg !41
  %reason = alloca i64, align 8, !dbg !41
  store i64 %7, ptr %reason, align 8, !dbg !41
  %arena_id = alloca i64, align 8, !dbg !41
  store i64 %8, ptr %arena_id, align 8, !dbg !41
  %checker1 = load i64, ptr %checker, align 8, !dbg !56, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !56
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !56
  %foreign_block_depth = load i64, ptr %field, align 8, !dbg !56
  %gt = icmp sgt i64 %foreign_block_depth, 0, !dbg !56
  %gt.i64 = zext i1 %gt to i64, !dbg !56
  %in_block = alloca i64, align 8, !dbg !56
  store i64 %gt.i64, ptr %in_block, align 8, !dbg !56
    #dbg_declare(ptr %in_block, !44, !DIExpression(), !57)
  %checker2 = load i64, ptr %checker, align 8, !dbg !58, !tbaa !5
  %s.ptr3 = inttoptr i64 %checker2 to ptr, !dbg !58
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 7, !dbg !58
  %safe_wrapper_depth = load i64, ptr %field4, align 8, !dbg !58
  %gt5 = icmp sgt i64 %safe_wrapper_depth, 0, !dbg !58
  %gt.i646 = zext i1 %gt5 to i64, !dbg !58
  %in_wrapper = alloca i64, align 8, !dbg !58
  store i64 %gt.i646, ptr %in_wrapper, align 8, !dbg !58
    #dbg_declare(ptr %in_wrapper, !46, !DIExpression(), !59)
  %checker7 = load i64, ptr %checker, align 8, !dbg !60, !tbaa !5
  %s.ptr8 = inttoptr i64 %checker7 to ptr, !dbg !60
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !60
  %check_level = load i64, ptr %field9, align 8, !dbg !60
  %call = call i64 @check_level_needs_canary(i64 %check_level), !dbg !60
  %wants_canary = alloca i64, align 8, !dbg !60
  store i64 %call, ptr %wants_canary, align 8, !dbg !60
    #dbg_declare(ptr %wants_canary, !47, !DIExpression(), !61)
  %checker10 = load i64, ptr %checker, align 8, !dbg !62, !tbaa !5
  %s.ptr11 = inttoptr i64 %checker10 to ptr, !dbg !62
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !62
  %check_level13 = load i64, ptr %field12, align 8, !dbg !62
  %call14 = call i64 @check_level_needs_full(i64 %check_level13), !dbg !62
  %wants_full = alloca i64, align 8, !dbg !62
  store i64 %call14, ptr %wants_full, align 8, !dbg !62
    #dbg_declare(ptr %wants_full, !48, !DIExpression(), !63)
  %needs_pre = alloca i64, align 8, !dbg !64
  store i64 0, ptr %needs_pre, align 8, !dbg !64, !tbaa !5
    #dbg_declare(ptr %needs_pre, !49, !DIExpression(), !65)
  %needs_post = alloca i64, align 8, !dbg !66
  store i64 0, ptr %needs_post, align 8, !dbg !66, !tbaa !5
    #dbg_declare(ptr %needs_post, !50, !DIExpression(), !67)
  %cond = trunc i64 %call14 to i1, !dbg !66
  br i1 %cond, label %then, label %else, !dbg !66

then:                                             ; preds = %entry
  %pointer_arg_count15 = load i64, ptr %pointer_arg_count, align 8, !dbg !66, !tbaa !5
  %gt16 = icmp sgt i64 %pointer_arg_count15, 0, !dbg !66
  %gt.i6417 = zext i1 %gt16 to i64, !dbg !66
  %cond18 = trunc i64 %gt.i6417 to i1, !dbg !66
  br i1 %cond18, label %then19, label %else20, !dbg !66

else:                                             ; preds = %entry
  br label %merge, !dbg !68

merge:                                            ; preds = %else, %merge21
  %ifval22 = phi i64 [ %ifval, %merge21 ], [ 0, %else ], !dbg !68
  %has_arena = alloca i64, align 8, !dbg !69
  store i64 0, ptr %has_arena, align 8, !dbg !69, !tbaa !5
    #dbg_declare(ptr %has_arena, !51, !DIExpression(), !70)
  %arena_id23 = load i64, ptr %arena_id, align 8, !dbg !69, !tbaa !5
  %gt24 = icmp sgt i64 %arena_id23, 0, !dbg !69
  %gt.i6425 = zext i1 %gt24 to i64, !dbg !69
  %cond26 = trunc i64 %gt.i6425 to i1, !dbg !69
  br i1 %cond26, label %then27, label %else28, !dbg !69

then19:                                           ; preds = %then
  store i64 1, ptr %needs_pre, align 8, !dbg !71, !tbaa !5
  store i64 1, ptr %needs_post, align 8, !dbg !68, !tbaa !5
  br label %merge21, !dbg !68

else20:                                           ; preds = %then
  br label %merge21, !dbg !68

merge21:                                          ; preds = %else20, %then19
  %ifval = phi i64 [ 1, %then19 ], [ 0, %else20 ], !dbg !68
  br label %merge, !dbg !68

then27:                                           ; preds = %merge
  %checker30 = load i64, ptr %checker, align 8, !dbg !72, !tbaa !5
  %s.ptr31 = inttoptr i64 %checker30 to ptr, !dbg !72
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 2, !dbg !72
  %arenas = load i64, ptr %field32, align 8, !dbg !72
  %call33 = call i64 @List.len(i64 %arenas), !dbg !72
  %i = alloca i64, align 8, !dbg !72
  store i64 0, ptr %i, align 8, !dbg !72
  br label %for.cond, !dbg !72

else28:                                           ; preds = %merge
  br label %merge29, !dbg !73

merge29:                                          ; preds = %else28, %for.end
  %ifval56 = phi i64 [ 0, %for.end ], [ 0, %else28 ], !dbg !73
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !74
  %name57 = load i64, ptr %name, align 8, !dbg !74, !tbaa !5
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !74
  store i64 %name57, ptr %field58, align 8, !dbg !74
  %line59 = load i64, ptr %line, align 8, !dbg !74, !tbaa !5
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !74
  store i64 %line59, ptr %field60, align 8, !dbg !74
  %col61 = load i64, ptr %col, align 8, !dbg !74, !tbaa !5
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !74
  store i64 %col61, ptr %field62, align 8, !dbg !74
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !74
  store i64 3, ptr %field63, align 8, !dbg !74
  %has_reason64 = load i64, ptr %has_reason, align 8, !dbg !74, !tbaa !5
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !74
  store i64 %has_reason64, ptr %field65, align 8, !dbg !74
  %reason66 = load i64, ptr %reason, align 8, !dbg !74, !tbaa !5
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !74
  store i64 %reason66, ptr %field67, align 8, !dbg !74
  %has_arena68 = load i64, ptr %has_arena, align 8, !dbg !74, !tbaa !5
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !74
  store i64 %has_arena68, ptr %field69, align 8, !dbg !74
  %arena_id70 = load i64, ptr %arena_id, align 8, !dbg !74, !tbaa !5
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !74
  store i64 %arena_id70, ptr %field71, align 8, !dbg !74
  %pointer_arg_count72 = load i64, ptr %pointer_arg_count, align 8, !dbg !74, !tbaa !5
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !74
  store i64 %pointer_arg_count72, ptr %field73, align 8, !dbg !74
  %needs_pre74 = load i64, ptr %needs_pre, align 8, !dbg !74, !tbaa !5
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !74
  store i64 %needs_pre74, ptr %field75, align 8, !dbg !74
  %needs_post76 = load i64, ptr %needs_post, align 8, !dbg !74, !tbaa !5
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !74
  store i64 %needs_post76, ptr %field77, align 8, !dbg !74
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !74
  store i64 %call, ptr %field78, align 8, !dbg !74
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !74
  store i64 %gt.i64, ptr %field79, align 8, !dbg !74
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !74
  store i64 %gt.i646, ptr %field80, align 8, !dbg !74
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !74
  %boundary = alloca i64, align 8, !dbg !74
  store i64 %struct.i64, ptr %boundary, align 8, !dbg !74
    #dbg_declare(ptr %boundary, !53, !DIExpression(), !75)
  %checker81 = load i64, ptr %checker, align 8, !dbg !74, !tbaa !5
  %s.ptr82 = inttoptr i64 %checker81 to ptr, !dbg !74
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr82, i32 0, i32 1, !dbg !74
  %boundaries = load i64, ptr %field83, align 8, !dbg !74
  %call84 = call i64 @List.push(i64 %boundaries, i64 %struct.i64), !dbg !74
  %updated_arenas = alloca i64, align 8, !dbg !76
  %call85 = call i64 @List.new(), !dbg !76
  store i64 %call85, ptr %updated_arenas, align 8, !dbg !76, !tbaa !5
    #dbg_declare(ptr %updated_arenas, !54, !DIExpression(), !77)
  %checker86 = load i64, ptr %checker, align 8, !dbg !78, !tbaa !5
  %s.ptr87 = inttoptr i64 %checker86 to ptr, !dbg !78
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr87, i32 0, i32 2, !dbg !78
  %arenas89 = load i64, ptr %field88, align 8, !dbg !78
  %call90 = call i64 @List.len(i64 %arenas89), !dbg !78
  %i91 = alloca i64, align 8, !dbg !78
  store i64 0, ptr %i91, align 8, !dbg !78
  br label %for.cond92, !dbg !78

for.cond:                                         ; preds = %for.inc, %then27
  %i34 = load i64, ptr %i, align 8, !dbg !72
  %cmp = icmp slt i64 %i34, %call33, !dbg !72
  br i1 %cmp, label %for.body, label %for.end, !dbg !72

for.body:                                         ; preds = %for.cond
  %checker35 = load i64, ptr %checker, align 8, !dbg !79, !tbaa !5
  %s.ptr36 = inttoptr i64 %checker35 to ptr, !dbg !79
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 2, !dbg !79
  %arenas38 = load i64, ptr %field37, align 8, !dbg !79
  %i39 = load i64, ptr %i, align 8, !dbg !79, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %arenas38, i64 %i39), !dbg !79
  %arena = alloca i64, align 8, !dbg !79
  store i64 %tget, ptr %arena, align 8, !dbg !79
    #dbg_declare(ptr %arena, !52, !DIExpression(), !80)
  %s.ptr40 = inttoptr i64 %tget to ptr, !dbg !79
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 0, !dbg !79
  %arena_id42 = load i64, ptr %field41, align 8, !dbg !79
  %arena_id43 = load i64, ptr %arena_id, align 8, !dbg !79, !tbaa !5
  %eq = icmp eq i64 %arena_id42, %arena_id43, !dbg !79
  %eq.i64 = zext i1 %eq to i64, !dbg !79
  %cond44 = trunc i64 %eq.i64 to i1, !dbg !79
  br i1 %cond44, label %then45, label %else46, !dbg !79

for.inc:                                          ; preds = %merge47
  %i.cur = load i64, ptr %i, align 8, !dbg !73
  %i.next = add i64 %i.cur, 1, !dbg !73
  store i64 %i.next, ptr %i, align 8, !dbg !73
  br label %for.cond, !dbg !73

for.end:                                          ; preds = %for.cond
  br label %merge29, !dbg !73

then45:                                           ; preds = %for.body
  %s.ptr48 = inttoptr i64 %tget to ptr, !dbg !79
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 3, !dbg !79
  %is_active = load i64, ptr %field49, align 8, !dbg !79
  %cond50 = trunc i64 %is_active to i1, !dbg !79
  br i1 %cond50, label %then51, label %else52, !dbg !79

else46:                                           ; preds = %for.body
  br label %merge47, !dbg !73

merge47:                                          ; preds = %else46, %merge53
  %ifval55 = phi i64 [ %ifval54, %merge53 ], [ 0, %else46 ], !dbg !73
  br label %for.inc, !dbg !73

then51:                                           ; preds = %then45
  store i64 1, ptr %has_arena, align 8, !dbg !73, !tbaa !5
  br label %merge53, !dbg !73

else52:                                           ; preds = %then45
  br label %merge53, !dbg !73

merge53:                                          ; preds = %else52, %then51
  %ifval54 = phi i64 [ 1, %then51 ], [ 0, %else52 ], !dbg !73
  br label %merge47, !dbg !73

for.cond92:                                       ; preds = %for.inc94, %merge29
  %i96 = load i64, ptr %i91, align 8, !dbg !78
  %cmp97 = icmp slt i64 %i96, %call90, !dbg !78
  br i1 %cmp97, label %for.body93, label %for.end95, !dbg !78

for.body93:                                       ; preds = %for.cond92
  %checker98 = load i64, ptr %checker, align 8, !dbg !81, !tbaa !5
  %s.ptr99 = inttoptr i64 %checker98 to ptr, !dbg !81
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr99, i32 0, i32 2, !dbg !81
  %arenas101 = load i64, ptr %field100, align 8, !dbg !81
  %i102 = load i64, ptr %i91, align 8, !dbg !81, !tbaa !5
  %tget103 = call i64 @__typed_list_get_8(i64 %arenas101, i64 %i102), !dbg !81
  %a = alloca i64, align 8, !dbg !81
  store i64 %tget103, ptr %a, align 8, !dbg !81
    #dbg_declare(ptr %a, !55, !DIExpression(), !82)
  %s.ptr104 = inttoptr i64 %tget103 to ptr, !dbg !81
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr104, i32 0, i32 3, !dbg !81
  %is_active106 = load i64, ptr %field105, align 8, !dbg !81
  %cond107 = trunc i64 %is_active106 to i1, !dbg !81
  br i1 %cond107, label %then108, label %else109, !dbg !81

for.inc94:                                        ; preds = %merge110
  %i.cur135 = load i64, ptr %i91, align 8, !dbg !81
  %i.next136 = add i64 %i.cur135, 1, !dbg !81
  store i64 %i.next136, ptr %i91, align 8, !dbg !81
  br label %for.cond92, !dbg !81

for.end95:                                        ; preds = %for.cond92
  %updated_arenas137 = load i64, ptr %updated_arenas, align 8, !dbg !83, !tbaa !5
  %checker138 = load i64, ptr %checker, align 8, !dbg !83, !tbaa !5
  %s.ptr139 = inttoptr i64 %checker138 to ptr, !dbg !83
  %field140 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr139, i32 0, i32 2, !dbg !83
  store i64 %updated_arenas137, ptr %field140, align 8, !dbg !83
  %not.cmp = icmp eq i64 %gt.i64, 0, !dbg !83
  %not = zext i1 %not.cmp to i64, !dbg !83
  %cond141 = trunc i64 %not to i1, !dbg !83
  br i1 %cond141, label %then142, label %else143, !dbg !83

then108:                                          ; preds = %for.body93
  %updated_arenas111 = load i64, ptr %updated_arenas, align 8, !dbg !81, !tbaa !5
  %struct112 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !81
  %s.ptr113 = inttoptr i64 %tget103 to ptr, !dbg !81
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr113, i32 0, i32 0, !dbg !81
  %arena_id115 = load i64, ptr %field114, align 8, !dbg !81
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct112, i32 0, i32 0, !dbg !81
  store i64 %arena_id115, ptr %field116, align 8, !dbg !81
  %s.ptr117 = inttoptr i64 %tget103 to ptr, !dbg !81
  %field118 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr117, i32 0, i32 1, !dbg !81
  %size_bytes = load i64, ptr %field118, align 8, !dbg !81
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct112, i32 0, i32 1, !dbg !81
  store i64 %size_bytes, ptr %field119, align 8, !dbg !81
  %s.ptr120 = inttoptr i64 %tget103 to ptr, !dbg !81
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr120, i32 0, i32 2, !dbg !81
  %has_guard_pages = load i64, ptr %field121, align 8, !dbg !81
  %field122 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct112, i32 0, i32 2, !dbg !81
  store i64 %has_guard_pages, ptr %field122, align 8, !dbg !81
  %s.ptr123 = inttoptr i64 %tget103 to ptr, !dbg !81
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr123, i32 0, i32 3, !dbg !81
  %is_active125 = load i64, ptr %field124, align 8, !dbg !81
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct112, i32 0, i32 3, !dbg !81
  store i64 %is_active125, ptr %field126, align 8, !dbg !81
  %s.ptr127 = inttoptr i64 %tget103 to ptr, !dbg !81
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr127, i32 0, i32 4, !dbg !81
  %call_count = load i64, ptr %field128, align 8, !dbg !81
  %add = add i64 %call_count, 1, !dbg !81
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct112, i32 0, i32 4, !dbg !81
  store i64 %add, ptr %field129, align 8, !dbg !81
  %struct.i64130 = ptrtoint ptr %struct112 to i64, !dbg !81
  %call131 = call i64 @List.push(i64 %updated_arenas111, i64 %struct.i64130), !dbg !81
  br label %merge110, !dbg !81

else109:                                          ; preds = %for.body93
  %updated_arenas132 = load i64, ptr %updated_arenas, align 8, !dbg !81, !tbaa !5
  %call133 = call i64 @List.push(i64 %updated_arenas132, i64 %tget103), !dbg !81
  br label %merge110, !dbg !81

merge110:                                         ; preds = %else109, %then108
  %ifval134 = phi i64 [ %call131, %then108 ], [ %call133, %else109 ], !dbg !81
  br label %for.inc94, !dbg !81

then142:                                          ; preds = %for.end95
  %checker145 = load i64, ptr %checker, align 8, !dbg !83, !tbaa !5
  %s.ptr146 = inttoptr i64 %checker145 to ptr, !dbg !83
  %field147 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr146, i32 0, i32 3, !dbg !83
  %violations = load i64, ptr %field147, align 8, !dbg !83
  %struct148 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !83
  %field149 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct148, i32 0, i32 0, !dbg !83
  store i64 0, ptr %field149, align 8, !dbg !83
  %line150 = load i64, ptr %line, align 8, !dbg !83, !tbaa !5
  %field151 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct148, i32 0, i32 1, !dbg !83
  store i64 %line150, ptr %field151, align 8, !dbg !83
  %col152 = load i64, ptr %col, align 8, !dbg !83, !tbaa !5
  %field153 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct148, i32 0, i32 2, !dbg !83
  store i64 %col152, ptr %field153, align 8, !dbg !83
  %field154 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct148, i32 0, i32 3, !dbg !83
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %field154, align 8, !dbg !83
  %name155 = load i64, ptr %name, align 8, !dbg !83, !tbaa !5
  %field156 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct148, i32 0, i32 4, !dbg !83
  store i64 %name155, ptr %field156, align 8, !dbg !83
  %struct.i64157 = ptrtoint ptr %struct148 to i64, !dbg !83
  %call158 = call i64 @List.push(i64 %violations, i64 %struct.i64157), !dbg !83
  br label %merge144, !dbg !83

else143:                                          ; preds = %for.end95
  br label %merge144, !dbg !83

merge144:                                         ; preds = %else143, %then142
  %ifval159 = phi i64 [ %call158, %then142 ], [ 0, %else143 ], !dbg !83
  %has_trust160 = load i64, ptr %has_trust, align 8, !dbg !83, !tbaa !5
  %not.cmp161 = icmp eq i64 %has_trust160, 0, !dbg !83
  %not162 = zext i1 %not.cmp161 to i64, !dbg !83
  %cond163 = trunc i64 %not162 to i1, !dbg !83
  br i1 %cond163, label %then164, label %else165, !dbg !83

then164:                                          ; preds = %merge144
  %checker167 = load i64, ptr %checker, align 8, !dbg !83, !tbaa !5
  %s.ptr168 = inttoptr i64 %checker167 to ptr, !dbg !83
  %field169 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr168, i32 0, i32 3, !dbg !83
  %violations170 = load i64, ptr %field169, align 8, !dbg !83
  %struct171 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !83
  %field172 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct171, i32 0, i32 0, !dbg !83
  store i64 4, ptr %field172, align 8, !dbg !83
  %line173 = load i64, ptr %line, align 8, !dbg !83, !tbaa !5
  %field174 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct171, i32 0, i32 1, !dbg !83
  store i64 %line173, ptr %field174, align 8, !dbg !83
  %col175 = load i64, ptr %col, align 8, !dbg !83, !tbaa !5
  %field176 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct171, i32 0, i32 2, !dbg !83
  store i64 %col175, ptr %field176, align 8, !dbg !83
  %field177 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct171, i32 0, i32 3, !dbg !83
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %field177, align 8, !dbg !83
  %name178 = load i64, ptr %name, align 8, !dbg !83, !tbaa !5
  %field179 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct171, i32 0, i32 4, !dbg !83
  store i64 %name178, ptr %field179, align 8, !dbg !83
  %struct.i64180 = ptrtoint ptr %struct171 to i64, !dbg !83
  %call181 = call i64 @List.push(i64 %violations170, i64 %struct.i64180), !dbg !83
  br label %merge166, !dbg !83

else165:                                          ; preds = %merge144
  br label %merge166, !dbg !83

merge166:                                         ; preds = %else165, %then164
  %ifval182 = phi i64 [ %call181, %then164 ], [ 0, %else165 ], !dbg !83
  ret i64 %ifval182, !dbg !83
}

declare i64 @List.len(i64)

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @List.push(i64, i64)

define i64 @ffi_safety_checker_create_ffi_arena(i64 %0, i64 %1, i64 %2) !dbg !84 {
entry:
  %checker = alloca i64, align 8, !dbg !83
  store i64 %0, ptr %checker, align 8, !dbg !83
  %size = alloca i64, align 8, !dbg !83
  store i64 %1, ptr %size, align 8, !dbg !83
  %guard_pages = alloca i64, align 8, !dbg !83
  store i64 %2, ptr %guard_pages, align 8, !dbg !83
  %checker1 = load i64, ptr %checker, align 8, !dbg !87, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !87
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !87
  %next_arena_id = load i64, ptr %field, align 8, !dbg !87
  %id = alloca i64, align 8, !dbg !87
  store i64 %next_arena_id, ptr %id, align 8, !dbg !87
    #dbg_declare(ptr %id, !86, !DIExpression(), !88)
  %checker2 = load i64, ptr %checker, align 8, !dbg !89, !tbaa !5
  %s.ptr3 = inttoptr i64 %checker2 to ptr, !dbg !89
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 5, !dbg !89
  %next_arena_id5 = load i64, ptr %field4, align 8, !dbg !89
  %add = add i64 %next_arena_id5, 1, !dbg !89
  %checker6 = load i64, ptr %checker, align 8, !dbg !89, !tbaa !5
  %s.ptr7 = inttoptr i64 %checker6 to ptr, !dbg !89
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 5, !dbg !89
  store i64 %add, ptr %field8, align 8, !dbg !89
  %checker9 = load i64, ptr %checker, align 8, !dbg !89, !tbaa !5
  %s.ptr10 = inttoptr i64 %checker9 to ptr, !dbg !89
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !89
  %arenas = load i64, ptr %field11, align 8, !dbg !89
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !89
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !89
  store i64 %next_arena_id, ptr %field12, align 8, !dbg !89
  %size13 = load i64, ptr %size, align 8, !dbg !89, !tbaa !5
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !89
  store i64 %size13, ptr %field14, align 8, !dbg !89
  %guard_pages15 = load i64, ptr %guard_pages, align 8, !dbg !89, !tbaa !5
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !89
  store i64 %guard_pages15, ptr %field16, align 8, !dbg !89
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !89
  store i64 1, ptr %field17, align 8, !dbg !89
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !89
  store i64 0, ptr %field18, align 8, !dbg !89
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !89
  %call = call i64 @List.push(i64 %arenas, i64 %struct.i64), !dbg !89
  ret i64 %next_arena_id, !dbg !90
}

define i64 @ffi_safety_checker_destroy_ffi_arena(i64 %0, i64 %1) !dbg !91 {
entry:
  %checker = alloca i64, align 8, !dbg !90
  store i64 %0, ptr %checker, align 8, !dbg !90
  %arena_id = alloca i64, align 8, !dbg !90
  store i64 %1, ptr %arena_id, align 8, !dbg !90
  %found = alloca i64, align 8, !dbg !96
  store i64 0, ptr %found, align 8, !dbg !96, !tbaa !5
    #dbg_declare(ptr %found, !93, !DIExpression(), !97)
  %updated = alloca i64, align 8, !dbg !98
  %call = call i64 @List.new(), !dbg !98
  store i64 %call, ptr %updated, align 8, !dbg !98, !tbaa !5
    #dbg_declare(ptr %updated, !94, !DIExpression(), !99)
  %checker1 = load i64, ptr %checker, align 8, !dbg !100, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !100
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !100
  %arenas = load i64, ptr %field, align 8, !dbg !100
  %call2 = call i64 @List.len(i64 %arenas), !dbg !100
  %i = alloca i64, align 8, !dbg !100
  store i64 0, ptr %i, align 8, !dbg !100
  br label %for.cond, !dbg !100

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !100
  %cmp = icmp slt i64 %i3, %call2, !dbg !100
  br i1 %cmp, label %for.body, label %for.end, !dbg !100

for.body:                                         ; preds = %for.cond
  %checker4 = load i64, ptr %checker, align 8, !dbg !101, !tbaa !5
  %s.ptr5 = inttoptr i64 %checker4 to ptr, !dbg !101
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !101
  %arenas7 = load i64, ptr %field6, align 8, !dbg !101
  %i8 = load i64, ptr %i, align 8, !dbg !101, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %arenas7, i64 %i8), !dbg !101
  %a = alloca i64, align 8, !dbg !101
  store i64 %tget, ptr %a, align 8, !dbg !101
    #dbg_declare(ptr %a, !95, !DIExpression(), !102)
  %s.ptr9 = inttoptr i64 %tget to ptr, !dbg !101
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !101
  %arena_id11 = load i64, ptr %field10, align 8, !dbg !101
  %arena_id12 = load i64, ptr %arena_id, align 8, !dbg !101, !tbaa !5
  %eq = icmp eq i64 %arena_id11, %arena_id12, !dbg !101
  %eq.i64 = zext i1 %eq to i64, !dbg !101
  %cond = trunc i64 %eq.i64 to i1, !dbg !101
  br i1 %cond, label %then, label %else, !dbg !101

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !103
  %i.next = add i64 %i.cur, 1, !dbg !103
  store i64 %i.next, ptr %i, align 8, !dbg !103
  br label %for.cond, !dbg !103

for.end:                                          ; preds = %for.cond
  %updated40 = load i64, ptr %updated, align 8, !dbg !104, !tbaa !5
  %checker41 = load i64, ptr %checker, align 8, !dbg !104, !tbaa !5
  %s.ptr42 = inttoptr i64 %checker41 to ptr, !dbg !104
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 2, !dbg !104
  store i64 %updated40, ptr %field43, align 8, !dbg !104
  %found44 = load i64, ptr %found, align 8, !dbg !105, !tbaa !5
  ret i64 %found44, !dbg !105

then:                                             ; preds = %for.body
  %s.ptr13 = inttoptr i64 %tget to ptr, !dbg !101
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 3, !dbg !101
  %is_active = load i64, ptr %field14, align 8, !dbg !101
  %cond15 = trunc i64 %is_active to i1, !dbg !101
  br i1 %cond15, label %then16, label %else17, !dbg !101

else:                                             ; preds = %for.body
  %updated37 = load i64, ptr %updated, align 8, !dbg !103, !tbaa !5
  %call38 = call i64 @List.push(i64 %updated37, i64 %tget), !dbg !103
  br label %merge, !dbg !103

merge:                                            ; preds = %else, %merge18
  %ifval39 = phi i64 [ %ifval, %merge18 ], [ %call38, %else ], !dbg !103
  br label %for.inc, !dbg !103

then16:                                           ; preds = %then
  store i64 1, ptr %found, align 8, !dbg !103, !tbaa !5
  %updated19 = load i64, ptr %updated, align 8, !dbg !103, !tbaa !5
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !103
  %s.ptr20 = inttoptr i64 %tget to ptr, !dbg !103
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 0, !dbg !103
  %arena_id22 = load i64, ptr %field21, align 8, !dbg !103
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !103
  store i64 %arena_id22, ptr %field23, align 8, !dbg !103
  %s.ptr24 = inttoptr i64 %tget to ptr, !dbg !103
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 1, !dbg !103
  %size_bytes = load i64, ptr %field25, align 8, !dbg !103
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !103
  store i64 %size_bytes, ptr %field26, align 8, !dbg !103
  %s.ptr27 = inttoptr i64 %tget to ptr, !dbg !103
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 2, !dbg !103
  %has_guard_pages = load i64, ptr %field28, align 8, !dbg !103
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !103
  store i64 %has_guard_pages, ptr %field29, align 8, !dbg !103
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !103
  store i64 0, ptr %field30, align 8, !dbg !103
  %s.ptr31 = inttoptr i64 %tget to ptr, !dbg !103
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 4, !dbg !103
  %call_count = load i64, ptr %field32, align 8, !dbg !103
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !103
  store i64 %call_count, ptr %field33, align 8, !dbg !103
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !103
  %call34 = call i64 @List.push(i64 %updated19, i64 %struct.i64), !dbg !103
  br label %merge18, !dbg !103

else17:                                           ; preds = %then
  %updated35 = load i64, ptr %updated, align 8, !dbg !103, !tbaa !5
  %call36 = call i64 @List.push(i64 %updated35, i64 %tget), !dbg !103
  br label %merge18, !dbg !103

merge18:                                          ; preds = %else17, %then16
  %ifval = phi i64 [ %call34, %then16 ], [ %call36, %else17 ], !dbg !103
  br label %merge, !dbg !103
}

define i64 @ffi_safety_checker_validate(i64 %0) !dbg !106 {
entry:
  %checker = alloca i64, align 8, !dbg !105
  store i64 %0, ptr %checker, align 8, !dbg !105
  %checker1 = load i64, ptr %checker, align 8, !dbg !105, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !105
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !105
  %validated = load i64, ptr %field, align 8, !dbg !105
  %cond = trunc i64 %validated to i1, !dbg !105
  br i1 %cond, label %then, label %else, !dbg !105

then:                                             ; preds = %entry
  ret i64 0, !dbg !112

else:                                             ; preds = %entry
  br label %merge, !dbg !112

merge:                                            ; preds = %else
  %checker2 = load i64, ptr %checker, align 8, !dbg !113, !tbaa !5
  %s.ptr3 = inttoptr i64 %checker2 to ptr, !dbg !113
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 8, !dbg !113
  store i64 1, ptr %field4, align 8, !dbg !113
  %checker5 = load i64, ptr %checker, align 8, !dbg !114, !tbaa !5
  %s.ptr6 = inttoptr i64 %checker5 to ptr, !dbg !114
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !114
  %boundaries = load i64, ptr %field7, align 8, !dbg !114
  %call = call i64 @List.len(i64 %boundaries), !dbg !114
  %i = alloca i64, align 8, !dbg !114
  store i64 0, ptr %i, align 8, !dbg !114
  br label %for.cond, !dbg !114

for.cond:                                         ; preds = %for.inc, %merge
  %i8 = load i64, ptr %i, align 8, !dbg !114
  %cmp = icmp slt i64 %i8, %call, !dbg !114
  br i1 %cmp, label %for.body, label %for.end, !dbg !114

for.body:                                         ; preds = %for.cond
  %checker9 = load i64, ptr %checker, align 8, !dbg !115, !tbaa !5
  %s.ptr10 = inttoptr i64 %checker9 to ptr, !dbg !115
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !115
  %boundaries12 = load i64, ptr %field11, align 8, !dbg !115
  %i13 = load i64, ptr %i, align 8, !dbg !115, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %boundaries12, i64 %i13), !dbg !115
  %b = alloca i64, align 8, !dbg !115
  store i64 %tget, ptr %b, align 8, !dbg !115
    #dbg_declare(ptr %b, !108, !DIExpression(), !116)
  %s.ptr14 = inttoptr i64 %tget to ptr, !dbg !115
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 8, !dbg !115
  %pointer_args = load i64, ptr %field15, align 8, !dbg !115
  %gt = icmp sgt i64 %pointer_args, 0, !dbg !115
  %gt.i64 = zext i1 %gt to i64, !dbg !115
  %cond16 = trunc i64 %gt.i64 to i1, !dbg !115
  br i1 %cond16, label %then17, label %else18, !dbg !115

for.inc:                                          ; preds = %merge130
  %i.cur = load i64, ptr %i, align 8, !dbg !117
  %i.next = add i64 %i.cur, 1, !dbg !117
  store i64 %i.next, ptr %i, align 8, !dbg !117
  br label %for.cond, !dbg !117

for.end:                                          ; preds = %for.cond
  %checker160 = load i64, ptr %checker, align 8, !dbg !118, !tbaa !5
  %s.ptr161 = inttoptr i64 %checker160 to ptr, !dbg !118
  %field162 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr161, i32 0, i32 2, !dbg !118
  %arenas = load i64, ptr %field162, align 8, !dbg !118
  %call163 = call i64 @List.len(i64 %arenas), !dbg !118
  %i164 = alloca i64, align 8, !dbg !118
  store i64 0, ptr %i164, align 8, !dbg !118
  br label %for.cond165, !dbg !118

then17:                                           ; preds = %for.body
  %s.ptr20 = inttoptr i64 %tget to ptr, !dbg !115
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 6, !dbg !115
  %uses_ffi_arena = load i64, ptr %field21, align 8, !dbg !115
  %not.cmp = icmp eq i64 %uses_ffi_arena, 0, !dbg !115
  %not = zext i1 %not.cmp to i64, !dbg !115
  %cond22 = trunc i64 %not to i1, !dbg !115
  br i1 %cond22, label %then23, label %else24, !dbg !115

else18:                                           ; preds = %for.body
  br label %merge19, !dbg !115

merge19:                                          ; preds = %else18, %merge25
  %ifval41 = phi i64 [ %ifval, %merge25 ], [ 0, %else18 ], !dbg !115
  %s.ptr42 = inttoptr i64 %tget to ptr, !dbg !115
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 8, !dbg !115
  %pointer_args44 = load i64, ptr %field43, align 8, !dbg !115
  %gt45 = icmp sgt i64 %pointer_args44, 0, !dbg !115
  %gt.i6446 = zext i1 %gt45 to i64, !dbg !115
  %cond47 = trunc i64 %gt.i6446 to i1, !dbg !115
  br i1 %cond47, label %then48, label %else49, !dbg !115

then23:                                           ; preds = %then17
  %checker26 = load i64, ptr %checker, align 8, !dbg !115, !tbaa !5
  %s.ptr27 = inttoptr i64 %checker26 to ptr, !dbg !115
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 3, !dbg !115
  %violations = load i64, ptr %field28, align 8, !dbg !115
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !115
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !115
  store i64 1, ptr %field29, align 8, !dbg !115
  %s.ptr30 = inttoptr i64 %tget to ptr, !dbg !115
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 1, !dbg !115
  %source_line = load i64, ptr %field31, align 8, !dbg !115
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !115
  store i64 %source_line, ptr %field32, align 8, !dbg !115
  %s.ptr33 = inttoptr i64 %tget to ptr, !dbg !115
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 2, !dbg !115
  %source_col = load i64, ptr %field34, align 8, !dbg !115
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !115
  store i64 %source_col, ptr %field35, align 8, !dbg !115
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !115
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %field36, align 8, !dbg !115
  %s.ptr37 = inttoptr i64 %tget to ptr, !dbg !115
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 0, !dbg !115
  %call_name = load i64, ptr %field38, align 8, !dbg !115
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !115
  store i64 %call_name, ptr %field39, align 8, !dbg !115
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !115
  %call40 = call i64 @List.push(i64 %violations, i64 %struct.i64), !dbg !115
  br label %merge25, !dbg !115

else24:                                           ; preds = %then17
  br label %merge25, !dbg !115

merge25:                                          ; preds = %else24, %then23
  %ifval = phi i64 [ %call40, %then23 ], [ 0, %else24 ], !dbg !115
  br label %merge19, !dbg !115

then48:                                           ; preds = %merge19
  %s.ptr51 = inttoptr i64 %tget to ptr, !dbg !115
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 9, !dbg !115
  %needs_pre_check = load i64, ptr %field52, align 8, !dbg !115
  %not.cmp53 = icmp eq i64 %needs_pre_check, 0, !dbg !115
  %not54 = zext i1 %not.cmp53 to i64, !dbg !115
  %cond55 = trunc i64 %not54 to i1, !dbg !115
  br i1 %cond55, label %then56, label %else57, !dbg !115

else49:                                           ; preds = %merge19
  br label %merge50, !dbg !117

merge50:                                          ; preds = %else49, %merge58
  %ifval91 = phi i64 [ %ifval90, %merge58 ], [ 0, %else49 ], !dbg !117
  %s.ptr92 = inttoptr i64 %tget to ptr, !dbg !117
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr92, i32 0, i32 13, !dbg !117
  %in_safe_wrapper = load i64, ptr %field93, align 8, !dbg !117
  %not.cmp94 = icmp eq i64 %in_safe_wrapper, 0, !dbg !117
  %not95 = zext i1 %not.cmp94 to i64, !dbg !117
  %cond96 = trunc i64 %not95 to i1, !dbg !117
  br i1 %cond96, label %then97, label %else98, !dbg !117

then56:                                           ; preds = %then48
  %checker59 = load i64, ptr %checker, align 8, !dbg !117, !tbaa !5
  %s.ptr60 = inttoptr i64 %checker59 to ptr, !dbg !117
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 0, !dbg !117
  %check_level = load i64, ptr %field61, align 8, !dbg !117
  %call62 = call i64 @check_level_needs_full(i64 %check_level), !dbg !117
  %wf = alloca i64, align 8, !dbg !117
  store i64 %call62, ptr %wf, align 8, !dbg !117
    #dbg_declare(ptr %wf, !109, !DIExpression(), !119)
  %not.cmp63 = icmp eq i64 %call62, 0, !dbg !117
  %not64 = zext i1 %not.cmp63 to i64, !dbg !117
  %cond65 = trunc i64 %not64 to i1, !dbg !117
  br i1 %cond65, label %then66, label %else67, !dbg !117

else57:                                           ; preds = %then48
  br label %merge58, !dbg !117

merge58:                                          ; preds = %else57, %merge68
  %ifval90 = phi i64 [ %ifval89, %merge68 ], [ 0, %else57 ], !dbg !117
  br label %merge50, !dbg !117

then66:                                           ; preds = %then56
  %checker69 = load i64, ptr %checker, align 8, !dbg !117, !tbaa !5
  %s.ptr70 = inttoptr i64 %checker69 to ptr, !dbg !117
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 4, !dbg !117
  %warnings = load i64, ptr %field71, align 8, !dbg !117
  %struct72 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !117
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct72, i32 0, i32 0, !dbg !117
  store i64 2, ptr %field73, align 8, !dbg !117
  %s.ptr74 = inttoptr i64 %tget to ptr, !dbg !117
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 1, !dbg !117
  %source_line76 = load i64, ptr %field75, align 8, !dbg !117
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct72, i32 0, i32 1, !dbg !117
  store i64 %source_line76, ptr %field77, align 8, !dbg !117
  %s.ptr78 = inttoptr i64 %tget to ptr, !dbg !117
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr78, i32 0, i32 2, !dbg !117
  %source_col80 = load i64, ptr %field79, align 8, !dbg !117
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct72, i32 0, i32 2, !dbg !117
  store i64 %source_col80, ptr %field81, align 8, !dbg !117
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct72, i32 0, i32 3, !dbg !117
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %field82, align 8, !dbg !117
  %s.ptr83 = inttoptr i64 %tget to ptr, !dbg !117
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr83, i32 0, i32 0, !dbg !117
  %call_name85 = load i64, ptr %field84, align 8, !dbg !117
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct72, i32 0, i32 4, !dbg !117
  store i64 %call_name85, ptr %field86, align 8, !dbg !117
  %struct.i6487 = ptrtoint ptr %struct72 to i64, !dbg !117
  %call88 = call i64 @List.push(i64 %warnings, i64 %struct.i6487), !dbg !117
  br label %merge68, !dbg !117

else67:                                           ; preds = %then56
  br label %merge68, !dbg !117

merge68:                                          ; preds = %else67, %then66
  %ifval89 = phi i64 [ %call88, %then66 ], [ 0, %else67 ], !dbg !117
  br label %merge58, !dbg !117

then97:                                           ; preds = %merge50
  %checker100 = load i64, ptr %checker, align 8, !dbg !117, !tbaa !5
  %s.ptr101 = inttoptr i64 %checker100 to ptr, !dbg !117
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr101, i32 0, i32 4, !dbg !117
  %warnings103 = load i64, ptr %field102, align 8, !dbg !117
  %struct104 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !117
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct104, i32 0, i32 0, !dbg !117
  store i64 3, ptr %field105, align 8, !dbg !117
  %s.ptr106 = inttoptr i64 %tget to ptr, !dbg !117
  %field107 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr106, i32 0, i32 1, !dbg !117
  %source_line108 = load i64, ptr %field107, align 8, !dbg !117
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct104, i32 0, i32 1, !dbg !117
  store i64 %source_line108, ptr %field109, align 8, !dbg !117
  %s.ptr110 = inttoptr i64 %tget to ptr, !dbg !117
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr110, i32 0, i32 2, !dbg !117
  %source_col112 = load i64, ptr %field111, align 8, !dbg !117
  %field113 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct104, i32 0, i32 2, !dbg !117
  store i64 %source_col112, ptr %field113, align 8, !dbg !117
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct104, i32 0, i32 3, !dbg !117
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %field114, align 8, !dbg !117
  %s.ptr115 = inttoptr i64 %tget to ptr, !dbg !117
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr115, i32 0, i32 0, !dbg !117
  %call_name117 = load i64, ptr %field116, align 8, !dbg !117
  %field118 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct104, i32 0, i32 4, !dbg !117
  store i64 %call_name117, ptr %field118, align 8, !dbg !117
  %struct.i64119 = ptrtoint ptr %struct104 to i64, !dbg !117
  %call120 = call i64 @List.push(i64 %warnings103, i64 %struct.i64119), !dbg !117
  br label %merge99, !dbg !117

else98:                                           ; preds = %merge50
  br label %merge99, !dbg !117

merge99:                                          ; preds = %else98, %then97
  %ifval121 = phi i64 [ %call120, %then97 ], [ 0, %else98 ], !dbg !117
  %s.ptr122 = inttoptr i64 %tget to ptr, !dbg !117
  %field123 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr122, i32 0, i32 13, !dbg !117
  %in_safe_wrapper124 = load i64, ptr %field123, align 8, !dbg !117
  %not.cmp125 = icmp eq i64 %in_safe_wrapper124, 0, !dbg !117
  %not126 = zext i1 %not.cmp125 to i64, !dbg !117
  %cond127 = trunc i64 %not126 to i1, !dbg !117
  br i1 %cond127, label %then128, label %else129, !dbg !117

then128:                                          ; preds = %merge99
  %s.ptr131 = inttoptr i64 %tget to ptr, !dbg !117
  %field132 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr131, i32 0, i32 12, !dbg !117
  %in_foreign_block = load i64, ptr %field132, align 8, !dbg !117
  %cond133 = trunc i64 %in_foreign_block to i1, !dbg !117
  br i1 %cond133, label %then134, label %else135, !dbg !117

else129:                                          ; preds = %merge99
  br label %merge130, !dbg !117

merge130:                                         ; preds = %else129, %merge136
  %ifval159 = phi i64 [ %ifval158, %merge136 ], [ 0, %else129 ], !dbg !117
  br label %for.inc, !dbg !117

then134:                                          ; preds = %then128
  %checker137 = load i64, ptr %checker, align 8, !dbg !117, !tbaa !5
  %s.ptr138 = inttoptr i64 %checker137 to ptr, !dbg !117
  %field139 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr138, i32 0, i32 3, !dbg !117
  %violations140 = load i64, ptr %field139, align 8, !dbg !117
  %struct141 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !117
  %field142 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct141, i32 0, i32 0, !dbg !117
  store i64 5, ptr %field142, align 8, !dbg !117
  %s.ptr143 = inttoptr i64 %tget to ptr, !dbg !117
  %field144 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr143, i32 0, i32 1, !dbg !117
  %source_line145 = load i64, ptr %field144, align 8, !dbg !117
  %field146 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct141, i32 0, i32 1, !dbg !117
  store i64 %source_line145, ptr %field146, align 8, !dbg !117
  %s.ptr147 = inttoptr i64 %tget to ptr, !dbg !117
  %field148 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr147, i32 0, i32 2, !dbg !117
  %source_col149 = load i64, ptr %field148, align 8, !dbg !117
  %field150 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct141, i32 0, i32 2, !dbg !117
  store i64 %source_col149, ptr %field150, align 8, !dbg !117
  %field151 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct141, i32 0, i32 3, !dbg !117
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %field151, align 8, !dbg !117
  %s.ptr152 = inttoptr i64 %tget to ptr, !dbg !117
  %field153 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr152, i32 0, i32 0, !dbg !117
  %call_name154 = load i64, ptr %field153, align 8, !dbg !117
  %field155 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct141, i32 0, i32 4, !dbg !117
  store i64 %call_name154, ptr %field155, align 8, !dbg !117
  %struct.i64156 = ptrtoint ptr %struct141 to i64, !dbg !117
  %call157 = call i64 @List.push(i64 %violations140, i64 %struct.i64156), !dbg !117
  br label %merge136, !dbg !117

else135:                                          ; preds = %then128
  br label %merge136, !dbg !117

merge136:                                         ; preds = %else135, %then134
  %ifval158 = phi i64 [ %call157, %then134 ], [ 0, %else135 ], !dbg !117
  br label %merge130, !dbg !117

for.cond165:                                      ; preds = %for.inc167, %for.end
  %i169 = load i64, ptr %i164, align 8, !dbg !118
  %cmp170 = icmp slt i64 %i169, %call163, !dbg !118
  br i1 %cmp170, label %for.body166, label %for.end168, !dbg !118

for.body166:                                      ; preds = %for.cond165
  %checker171 = load i64, ptr %checker, align 8, !dbg !120, !tbaa !5
  %s.ptr172 = inttoptr i64 %checker171 to ptr, !dbg !120
  %field173 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr172, i32 0, i32 2, !dbg !120
  %arenas174 = load i64, ptr %field173, align 8, !dbg !120
  %i175 = load i64, ptr %i164, align 8, !dbg !120, !tbaa !5
  %tget176 = call i64 @__typed_list_get_8(i64 %arenas174, i64 %i175), !dbg !120
  %a = alloca i64, align 8, !dbg !120
  store i64 %tget176, ptr %a, align 8, !dbg !120
    #dbg_declare(ptr %a, !110, !DIExpression(), !121)
  %s.ptr177 = inttoptr i64 %tget176 to ptr, !dbg !120
  %field178 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr177, i32 0, i32 3, !dbg !120
  %is_active = load i64, ptr %field178, align 8, !dbg !120
  %cond179 = trunc i64 %is_active to i1, !dbg !120
  br i1 %cond179, label %then180, label %else181, !dbg !120

for.inc167:                                       ; preds = %merge182
  %i.cur196 = load i64, ptr %i164, align 8, !dbg !120
  %i.next197 = add i64 %i.cur196, 1, !dbg !120
  store i64 %i.next197, ptr %i164, align 8, !dbg !120
  br label %for.cond165, !dbg !120

for.end168:                                       ; preds = %for.cond165
  %checker198 = load i64, ptr %checker, align 8, !dbg !122, !tbaa !5
  %s.ptr199 = inttoptr i64 %checker198 to ptr, !dbg !122
  %field200 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr199, i32 0, i32 1, !dbg !122
  %boundaries201 = load i64, ptr %field200, align 8, !dbg !122
  %call202 = call i64 @List.len(i64 %boundaries201), !dbg !122
  %bc_count = alloca i64, align 8, !dbg !122
  store i64 %call202, ptr %bc_count, align 8, !dbg !122
    #dbg_declare(ptr %bc_count, !111, !DIExpression(), !123)
  %gt203 = icmp sgt i64 %call202, 0, !dbg !122
  %gt.i64204 = zext i1 %gt203 to i64, !dbg !122
  %cond205 = trunc i64 %gt.i64204 to i1, !dbg !122
  br i1 %cond205, label %then206, label %else207, !dbg !122

then180:                                          ; preds = %for.body166
  %checker183 = load i64, ptr %checker, align 8, !dbg !120, !tbaa !5
  %s.ptr184 = inttoptr i64 %checker183 to ptr, !dbg !120
  %field185 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr184, i32 0, i32 4, !dbg !120
  %warnings186 = load i64, ptr %field185, align 8, !dbg !120
  %struct187 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !120
  %field188 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct187, i32 0, i32 0, !dbg !120
  store i64 6, ptr %field188, align 8, !dbg !120
  %field189 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct187, i32 0, i32 1, !dbg !120
  store i64 0, ptr %field189, align 8, !dbg !120
  %field190 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct187, i32 0, i32 2, !dbg !120
  store i64 0, ptr %field190, align 8, !dbg !120
  %field191 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct187, i32 0, i32 3, !dbg !120
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %field191, align 8, !dbg !120
  %field192 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct187, i32 0, i32 4, !dbg !120
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %field192, align 8, !dbg !120
  %struct.i64193 = ptrtoint ptr %struct187 to i64, !dbg !120
  %call194 = call i64 @List.push(i64 %warnings186, i64 %struct.i64193), !dbg !120
  br label %merge182, !dbg !120

else181:                                          ; preds = %for.body166
  br label %merge182, !dbg !120

merge182:                                         ; preds = %else181, %then180
  %ifval195 = phi i64 [ %call194, %then180 ], [ 0, %else181 ], !dbg !120
  br label %for.inc167, !dbg !120

then206:                                          ; preds = %for.end168
  %checker209 = load i64, ptr %checker, align 8, !dbg !122, !tbaa !5
  %s.ptr210 = inttoptr i64 %checker209 to ptr, !dbg !122
  %field211 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr210, i32 0, i32 0, !dbg !122
  %check_level212 = load i64, ptr %field211, align 8, !dbg !122
  %match.res = alloca i64, align 8, !dbg !122
  store i64 0, ptr %match.res, align 8, !dbg !122
  %tag = and i64 %check_level212, 255, !dbg !122
  %match.cmp = icmp eq i64 %tag, 0, !dbg !122
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !122

else207:                                          ; preds = %for.end168
  br label %merge208, !dbg !122

merge208:                                         ; preds = %else207, %match.end
  %ifval226 = phi i64 [ %match.val, %match.end ], [ 0, %else207 ], !dbg !122
  ret i64 %ifval226, !dbg !122

match.end:                                        ; preds = %match.arm225, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !122
  br label %merge208, !dbg !122

match.arm:                                        ; preds = %then206
  %checker213 = load i64, ptr %checker, align 8, !dbg !122, !tbaa !5
  %s.ptr214 = inttoptr i64 %checker213 to ptr, !dbg !122
  %field215 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr214, i32 0, i32 4, !dbg !122
  %warnings216 = load i64, ptr %field215, align 8, !dbg !122
  %struct217 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !122
  %field218 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct217, i32 0, i32 0, !dbg !122
  store i64 7, ptr %field218, align 8, !dbg !122
  %field219 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct217, i32 0, i32 1, !dbg !122
  store i64 0, ptr %field219, align 8, !dbg !122
  %field220 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct217, i32 0, i32 2, !dbg !122
  store i64 0, ptr %field220, align 8, !dbg !122
  %field221 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct217, i32 0, i32 3, !dbg !122
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %field221, align 8, !dbg !122
  %field222 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct217, i32 0, i32 4, !dbg !122
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), ptr %field222, align 8, !dbg !122
  %struct.i64223 = ptrtoint ptr %struct217 to i64, !dbg !122
  %call224 = call i64 @List.push(i64 %warnings216, i64 %struct.i64223), !dbg !122
  store i64 %call224, ptr %match.res, align 8, !dbg !122
  br label %match.end, !dbg !122

match.next:                                       ; preds = %then206
  br label %match.arm225, !dbg !122

match.arm225:                                     ; preds = %match.next
  br label %match.end, !dbg !122
}

define i64 @ffi_safety_checker_needs_pre_check(i64 %0, i64 %1) !dbg !124 {
entry:
  %checker = alloca i64, align 8, !dbg !122
  store i64 %0, ptr %checker, align 8, !dbg !122
  %boundary_idx = alloca i64, align 8, !dbg !122
  store i64 %1, ptr %boundary_idx, align 8, !dbg !122
  %checker1 = load i64, ptr %checker, align 8, !dbg !127, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !127
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !127
  %boundaries = load i64, ptr %field, align 8, !dbg !127
  %call = call i64 @List.len(i64 %boundaries), !dbg !127
  %count = alloca i64, align 8, !dbg !127
  store i64 %call, ptr %count, align 8, !dbg !127
    #dbg_declare(ptr %count, !126, !DIExpression(), !128)
  %boundary_idx2 = load i64, ptr %boundary_idx, align 8, !dbg !127, !tbaa !5
  %ge = icmp sge i64 %boundary_idx2, %call, !dbg !127
  %ge.i64 = zext i1 %ge to i64, !dbg !127
  %cond = trunc i64 %ge.i64 to i1, !dbg !127
  br i1 %cond, label %then, label %else, !dbg !127

then:                                             ; preds = %entry
  ret i64 0, !dbg !129

else:                                             ; preds = %entry
  br label %merge, !dbg !129

merge:                                            ; preds = %else
  %checker3 = load i64, ptr %checker, align 8, !dbg !130, !tbaa !5
  %s.ptr4 = inttoptr i64 %checker3 to ptr, !dbg !130
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !130
  %boundaries6 = load i64, ptr %field5, align 8, !dbg !130
  %boundary_idx7 = load i64, ptr %boundary_idx, align 8, !dbg !130, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %boundaries6, i64 %boundary_idx7), !dbg !130
  %s.ptr8 = inttoptr i64 %tget to ptr, !dbg !130
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 9, !dbg !130
  %needs_pre_check = load i64, ptr %field9, align 8, !dbg !130
  ret i64 %needs_pre_check, !dbg !130
}

define i64 @ffi_safety_checker_needs_post_check(i64 %0, i64 %1) !dbg !131 {
entry:
  %checker = alloca i64, align 8, !dbg !130
  store i64 %0, ptr %checker, align 8, !dbg !130
  %boundary_idx = alloca i64, align 8, !dbg !130
  store i64 %1, ptr %boundary_idx, align 8, !dbg !130
  %checker1 = load i64, ptr %checker, align 8, !dbg !134, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !134
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !134
  %boundaries = load i64, ptr %field, align 8, !dbg !134
  %call = call i64 @List.len(i64 %boundaries), !dbg !134
  %count = alloca i64, align 8, !dbg !134
  store i64 %call, ptr %count, align 8, !dbg !134
    #dbg_declare(ptr %count, !133, !DIExpression(), !135)
  %boundary_idx2 = load i64, ptr %boundary_idx, align 8, !dbg !134, !tbaa !5
  %ge = icmp sge i64 %boundary_idx2, %call, !dbg !134
  %ge.i64 = zext i1 %ge to i64, !dbg !134
  %cond = trunc i64 %ge.i64 to i1, !dbg !134
  br i1 %cond, label %then, label %else, !dbg !134

then:                                             ; preds = %entry
  ret i64 0, !dbg !136

else:                                             ; preds = %entry
  br label %merge, !dbg !136

merge:                                            ; preds = %else
  %checker3 = load i64, ptr %checker, align 8, !dbg !137, !tbaa !5
  %s.ptr4 = inttoptr i64 %checker3 to ptr, !dbg !137
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !137
  %boundaries6 = load i64, ptr %field5, align 8, !dbg !137
  %boundary_idx7 = load i64, ptr %boundary_idx, align 8, !dbg !137, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %boundaries6, i64 %boundary_idx7), !dbg !137
  %s.ptr8 = inttoptr i64 %tget to ptr, !dbg !137
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 10, !dbg !137
  %needs_post_check = load i64, ptr %field9, align 8, !dbg !137
  ret i64 %needs_post_check, !dbg !137
}

define i64 @ffi_safety_checker_needs_canary(i64 %0, i64 %1) !dbg !138 {
entry:
  %checker = alloca i64, align 8, !dbg !137
  store i64 %0, ptr %checker, align 8, !dbg !137
  %boundary_idx = alloca i64, align 8, !dbg !137
  store i64 %1, ptr %boundary_idx, align 8, !dbg !137
  %checker1 = load i64, ptr %checker, align 8, !dbg !141, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !141
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !141
  %boundaries = load i64, ptr %field, align 8, !dbg !141
  %call = call i64 @List.len(i64 %boundaries), !dbg !141
  %count = alloca i64, align 8, !dbg !141
  store i64 %call, ptr %count, align 8, !dbg !141
    #dbg_declare(ptr %count, !140, !DIExpression(), !142)
  %boundary_idx2 = load i64, ptr %boundary_idx, align 8, !dbg !141, !tbaa !5
  %ge = icmp sge i64 %boundary_idx2, %call, !dbg !141
  %ge.i64 = zext i1 %ge to i64, !dbg !141
  %cond = trunc i64 %ge.i64 to i1, !dbg !141
  br i1 %cond, label %then, label %else, !dbg !141

then:                                             ; preds = %entry
  ret i64 0, !dbg !143

else:                                             ; preds = %entry
  br label %merge, !dbg !143

merge:                                            ; preds = %else
  %checker3 = load i64, ptr %checker, align 8, !dbg !144, !tbaa !5
  %s.ptr4 = inttoptr i64 %checker3 to ptr, !dbg !144
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !144
  %boundaries6 = load i64, ptr %field5, align 8, !dbg !144
  %boundary_idx7 = load i64, ptr %boundary_idx, align 8, !dbg !144, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %boundaries6, i64 %boundary_idx7), !dbg !144
  %s.ptr8 = inttoptr i64 %tget to ptr, !dbg !144
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 11, !dbg !144
  %needs_canary = load i64, ptr %field9, align 8, !dbg !144
  ret i64 %needs_canary, !dbg !144
}

define i64 @ffi_safety_checker_violation_count(i64 %0) !dbg !145 {
entry:
  %checker = alloca i64, align 8, !dbg !144
  store i64 %0, ptr %checker, align 8, !dbg !144
  %checker1 = load i64, ptr %checker, align 8, !dbg !148, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !148
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !148
  %violations = load i64, ptr %field, align 8, !dbg !148
  %call = call i64 @List.len(i64 %violations), !dbg !148
  %count = alloca i64, align 8, !dbg !148
  store i64 %call, ptr %count, align 8, !dbg !148
    #dbg_declare(ptr %count, !147, !DIExpression(), !149)
  ret i64 %call, !dbg !150
}

define i64 @ffi_safety_checker_warning_count(i64 %0) !dbg !151 {
entry:
  %checker = alloca i64, align 8, !dbg !150
  store i64 %0, ptr %checker, align 8, !dbg !150
  %checker1 = load i64, ptr %checker, align 8, !dbg !154, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !154
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !154
  %warnings = load i64, ptr %field, align 8, !dbg !154
  %call = call i64 @List.len(i64 %warnings), !dbg !154
  %count = alloca i64, align 8, !dbg !154
  store i64 %call, ptr %count, align 8, !dbg !154
    #dbg_declare(ptr %count, !153, !DIExpression(), !155)
  ret i64 %call, !dbg !156
}

define i64 @ffi_safety_checker_has_violations(i64 %0) !dbg !157 {
entry:
  %checker = alloca i64, align 8, !dbg !156
  store i64 %0, ptr %checker, align 8, !dbg !156
  %checker1 = load i64, ptr %checker, align 8, !dbg !160, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !160
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !160
  %violations = load i64, ptr %field, align 8, !dbg !160
  %call = call i64 @List.len(i64 %violations), !dbg !160
  %count = alloca i64, align 8, !dbg !160
  store i64 %call, ptr %count, align 8, !dbg !160
    #dbg_declare(ptr %count, !159, !DIExpression(), !161)
  %gt = icmp sgt i64 %call, 0, !dbg !160
  %gt.i64 = zext i1 %gt to i64, !dbg !160
  %cond = trunc i64 %gt.i64 to i1, !dbg !160
  br i1 %cond, label %then, label %else, !dbg !160

then:                                             ; preds = %entry
  ret i64 1, !dbg !162

else:                                             ; preds = %entry
  br label %merge, !dbg !162

merge:                                            ; preds = %else
  ret i64 0, !dbg !163
}

define i64 @ffi_safety_checker_get_boundaries_for_codegen(i64 %0) !dbg !164 {
entry:
  %checker = alloca i64, align 8, !dbg !163
  store i64 %0, ptr %checker, align 8, !dbg !163
  %result = alloca i64, align 8, !dbg !169
  %call = call i64 @List.new(), !dbg !169
  store i64 %call, ptr %result, align 8, !dbg !169, !tbaa !5
    #dbg_declare(ptr %result, !166, !DIExpression(), !170)
  %checker1 = load i64, ptr %checker, align 8, !dbg !171, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !171
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !171
  %boundaries = load i64, ptr %field, align 8, !dbg !171
  %call2 = call i64 @List.len(i64 %boundaries), !dbg !171
  %i = alloca i64, align 8, !dbg !171
  store i64 0, ptr %i, align 8, !dbg !171
  br label %for.cond, !dbg !171

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !171
  %cmp = icmp slt i64 %i3, %call2, !dbg !171
  br i1 %cmp, label %for.body, label %for.end, !dbg !171

for.body:                                         ; preds = %for.cond
  %checker4 = load i64, ptr %checker, align 8, !dbg !172, !tbaa !5
  %s.ptr5 = inttoptr i64 %checker4 to ptr, !dbg !172
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !172
  %boundaries7 = load i64, ptr %field6, align 8, !dbg !172
  %i8 = load i64, ptr %i, align 8, !dbg !172, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %boundaries7, i64 %i8), !dbg !172
  %b = alloca i64, align 8, !dbg !172
  store i64 %tget, ptr %b, align 8, !dbg !172
    #dbg_declare(ptr %b, !167, !DIExpression(), !173)
  %needs_instrument = alloca i64, align 8, !dbg !174
  store i64 0, ptr %needs_instrument, align 8, !dbg !174, !tbaa !5
    #dbg_declare(ptr %needs_instrument, !168, !DIExpression(), !175)
  %s.ptr9 = inttoptr i64 %tget to ptr, !dbg !174
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 9, !dbg !174
  %needs_pre_check = load i64, ptr %field10, align 8, !dbg !174
  %cond = trunc i64 %needs_pre_check to i1, !dbg !174
  br i1 %cond, label %then, label %else, !dbg !174

for.inc:                                          ; preds = %merge29
  %i.cur = load i64, ptr %i, align 8, !dbg !176
  %i.next = add i64 %i.cur, 1, !dbg !176
  store i64 %i.next, ptr %i, align 8, !dbg !176
  br label %for.cond, !dbg !176

for.end:                                          ; preds = %for.cond
  %result33 = load i64, ptr %result, align 8, !dbg !177, !tbaa !5
  ret i64 %result33, !dbg !177

then:                                             ; preds = %for.body
  store i64 1, ptr %needs_instrument, align 8, !dbg !178, !tbaa !5
  br label %merge, !dbg !178

else:                                             ; preds = %for.body
  br label %merge, !dbg !178

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !178
  %s.ptr11 = inttoptr i64 %tget to ptr, !dbg !178
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 10, !dbg !178
  %needs_post_check = load i64, ptr %field12, align 8, !dbg !178
  %cond13 = trunc i64 %needs_post_check to i1, !dbg !178
  br i1 %cond13, label %then14, label %else15, !dbg !178

then14:                                           ; preds = %merge
  store i64 1, ptr %needs_instrument, align 8, !dbg !179, !tbaa !5
  br label %merge16, !dbg !179

else15:                                           ; preds = %merge
  br label %merge16, !dbg !179

merge16:                                          ; preds = %else15, %then14
  %ifval17 = phi i64 [ 1, %then14 ], [ 0, %else15 ], !dbg !179
  %s.ptr18 = inttoptr i64 %tget to ptr, !dbg !179
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 11, !dbg !179
  %needs_canary = load i64, ptr %field19, align 8, !dbg !179
  %cond20 = trunc i64 %needs_canary to i1, !dbg !179
  br i1 %cond20, label %then21, label %else22, !dbg !179

then21:                                           ; preds = %merge16
  store i64 1, ptr %needs_instrument, align 8, !dbg !176, !tbaa !5
  br label %merge23, !dbg !176

else22:                                           ; preds = %merge16
  br label %merge23, !dbg !176

merge23:                                          ; preds = %else22, %then21
  %ifval24 = phi i64 [ 1, %then21 ], [ 0, %else22 ], !dbg !176
  %needs_instrument25 = load i64, ptr %needs_instrument, align 8, !dbg !176, !tbaa !5
  %cond26 = trunc i64 %needs_instrument25 to i1, !dbg !176
  br i1 %cond26, label %then27, label %else28, !dbg !176

then27:                                           ; preds = %merge23
  %result30 = load i64, ptr %result, align 8, !dbg !176, !tbaa !5
  %call31 = call i64 @List.push(i64 %result30, i64 %tget), !dbg !176
  br label %merge29, !dbg !176

else28:                                           ; preds = %merge23
  br label %merge29, !dbg !176

merge29:                                          ; preds = %else28, %then27
  %ifval32 = phi i64 [ %call31, %then27 ], [ 0, %else28 ], !dbg !176
  br label %for.inc, !dbg !176
}

define i64 @ffi_safety_violation_format(i64 %0) !dbg !180 {
entry:
  %v = alloca i64, align 8, !dbg !177
  store i64 %0, ptr %v, align 8, !dbg !177
  %v1 = load i64, ptr %v, align 8, !dbg !183, !tbaa !5
  %s.ptr = inttoptr i64 %v1 to ptr, !dbg !183
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !183
  %kind = load i64, ptr %field, align 8, !dbg !183
  %call = call i64 @ffi_violation_kind_name(i64 %kind), !dbg !183
  %kind_name = alloca i64, align 8, !dbg !183
  store i64 %call, ptr %kind_name, align 8, !dbg !183
    #dbg_declare(ptr %kind_name, !182, !DIExpression(), !184)
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 %call), !dbg !185
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !185
  %v3 = load i64, ptr %v, align 8, !dbg !185, !tbaa !5
  %s.ptr4 = inttoptr i64 %v3 to ptr, !dbg !185
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !185
  %source_line = load i64, ptr %field5, align 8, !dbg !185
  %istr = call i64 @__vela_i64_to_string(i64 %source_line), !dbg !185
  %concat6 = call i64 @__vela_string_concat(i64 %concat2, i64 %istr), !dbg !185
  %concat7 = call i64 @__vela_string_concat(i64 %concat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !185
  %v8 = load i64, ptr %v, align 8, !dbg !185, !tbaa !5
  %s.ptr9 = inttoptr i64 %v8 to ptr, !dbg !185
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !185
  %source_col = load i64, ptr %field10, align 8, !dbg !185
  %istr11 = call i64 @__vela_i64_to_string(i64 %source_col), !dbg !185
  %concat12 = call i64 @__vela_string_concat(i64 %concat7, i64 %istr11), !dbg !185
  %concat13 = call i64 @__vela_string_concat(i64 %concat12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !185
  %v14 = load i64, ptr %v, align 8, !dbg !185, !tbaa !5
  %s.ptr15 = inttoptr i64 %v14 to ptr, !dbg !185
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 3, !dbg !185
  %message = load i64, ptr %field16, align 8, !dbg !185
  %concat17 = call i64 @__vela_string_concat(i64 %concat13, i64 %message), !dbg !185
  ret i64 %concat17, !dbg !185
}

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_i64_to_string(i64)

define i64 @ffi_safety_checker_summary(i64 %0) !dbg !186 {
entry:
  %checker = alloca i64, align 8, !dbg !185
  store i64 %0, ptr %checker, align 8, !dbg !185
  %checker1 = load i64, ptr %checker, align 8, !dbg !193, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !193
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !193
  %boundaries = load i64, ptr %field, align 8, !dbg !193
  %call = call i64 @List.len(i64 %boundaries), !dbg !193
  %b_count = alloca i64, align 8, !dbg !193
  store i64 %call, ptr %b_count, align 8, !dbg !193
    #dbg_declare(ptr %b_count, !188, !DIExpression(), !194)
  %checker2 = load i64, ptr %checker, align 8, !dbg !195, !tbaa !5
  %s.ptr3 = inttoptr i64 %checker2 to ptr, !dbg !195
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !195
  %violations = load i64, ptr %field4, align 8, !dbg !195
  %call5 = call i64 @List.len(i64 %violations), !dbg !195
  %v_count = alloca i64, align 8, !dbg !195
  store i64 %call5, ptr %v_count, align 8, !dbg !195
    #dbg_declare(ptr %v_count, !189, !DIExpression(), !196)
  %checker6 = load i64, ptr %checker, align 8, !dbg !197, !tbaa !5
  %s.ptr7 = inttoptr i64 %checker6 to ptr, !dbg !197
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 4, !dbg !197
  %warnings = load i64, ptr %field8, align 8, !dbg !197
  %call9 = call i64 @List.len(i64 %warnings), !dbg !197
  %w_count = alloca i64, align 8, !dbg !197
  store i64 %call9, ptr %w_count, align 8, !dbg !197
    #dbg_declare(ptr %w_count, !190, !DIExpression(), !198)
  %checker10 = load i64, ptr %checker, align 8, !dbg !199, !tbaa !5
  %s.ptr11 = inttoptr i64 %checker10 to ptr, !dbg !199
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !199
  %arenas = load i64, ptr %field12, align 8, !dbg !199
  %call13 = call i64 @List.len(i64 %arenas), !dbg !199
  %a_count = alloca i64, align 8, !dbg !199
  store i64 %call13, ptr %a_count, align 8, !dbg !199
    #dbg_declare(ptr %a_count, !191, !DIExpression(), !200)
  %checker14 = load i64, ptr %checker, align 8, !dbg !201, !tbaa !5
  %s.ptr15 = inttoptr i64 %checker14 to ptr, !dbg !201
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 0, !dbg !201
  %check_level = load i64, ptr %field16, align 8, !dbg !201
  %call17 = call i64 @ffi_check_level_name(i64 %check_level), !dbg !201
  %level_name = alloca i64, align 8, !dbg !201
  store i64 %call17, ptr %level_name, align 8, !dbg !201
    #dbg_declare(ptr %level_name, !192, !DIExpression(), !202)
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), i64 %call17), !dbg !203
  %concat18 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !203
  %istr = call i64 @__vela_i64_to_string(i64 %call), !dbg !203
  %concat19 = call i64 @__vela_string_concat(i64 %concat18, i64 %istr), !dbg !203
  %concat20 = call i64 @__vela_string_concat(i64 %concat19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !203
  %istr21 = call i64 @__vela_i64_to_string(i64 %call13), !dbg !203
  %concat22 = call i64 @__vela_string_concat(i64 %concat20, i64 %istr21), !dbg !203
  %concat23 = call i64 @__vela_string_concat(i64 %concat22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !203
  %istr24 = call i64 @__vela_i64_to_string(i64 %call5), !dbg !203
  %concat25 = call i64 @__vela_string_concat(i64 %concat23, i64 %istr24), !dbg !203
  %concat26 = call i64 @__vela_string_concat(i64 %concat25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !203
  %istr27 = call i64 @__vela_i64_to_string(i64 %call9), !dbg !203
  %concat28 = call i64 @__vela_string_concat(i64 %concat26, i64 %istr27), !dbg !203
  %concat29 = call i64 @__vela_string_concat(i64 %concat28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !203
  ret i64 %concat29, !dbg !203
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/ffi/safety.vl", directory: ".")
!2 = distinct !DISubprogram(name: "ffi_check_level_name", linkageName: "ffi_check_level_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 85, column: 33, scope: !2)
!10 = !DILocation(line: 83, column: 33, scope: !2)
!11 = !DILocation(line: 84, column: 39, scope: !2)
!12 = distinct !DISubprogram(name: "check_level_needs_canary", linkageName: "check_level_needs_canary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 92, column: 33, scope: !12)
!14 = !DILocation(line: 90, column: 33, scope: !12)
!15 = !DILocation(line: 91, column: 39, scope: !12)
!16 = distinct !DISubprogram(name: "check_level_needs_full", linkageName: "check_level_needs_full", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 98, column: 16, scope: !16)
!18 = !DILocation(line: 97, column: 33, scope: !16)
!19 = distinct !DISubprogram(name: "ffi_violation_kind_name", linkageName: "ffi_violation_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!20 = !DILocation(line: 110, column: 56, scope: !19)
!21 = !DILocation(line: 103, column: 63, scope: !19)
!22 = !DILocation(line: 104, column: 59, scope: !19)
!23 = !DILocation(line: 105, column: 62, scope: !19)
!24 = !DILocation(line: 106, column: 51, scope: !19)
!25 = !DILocation(line: 107, column: 57, scope: !19)
!26 = !DILocation(line: 108, column: 58, scope: !19)
!27 = !DILocation(line: 109, column: 55, scope: !19)
!28 = distinct !DISubprogram(name: "ffi_violation_is_warning", linkageName: "ffi_violation_is_warning", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = !DILocation(line: 117, column: 16, scope: !28)
!30 = !DILocation(line: 115, column: 51, scope: !28)
!31 = !DILocation(line: 116, column: 55, scope: !28)
!32 = distinct !DISubprogram(name: "ffi_safety_checker_new", linkageName: "ffi_safety_checker_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = !DILocation(line: 125, column: 5, scope: !32)
!34 = distinct !DISubprogram(name: "ffi_safety_checker_enter_foreign_block", linkageName: "ffi_safety_checker_enter_foreign_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!35 = !DILocation(line: 139, column: 33, scope: !34)
!36 = distinct !DISubprogram(name: "ffi_safety_checker_exit_foreign_block", linkageName: "ffi_safety_checker_exit_foreign_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = !DILocation(line: 143, column: 37, scope: !36)
!38 = distinct !DISubprogram(name: "ffi_safety_checker_enter_safe_wrapper", linkageName: "ffi_safety_checker_enter_safe_wrapper", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = !DILocation(line: 147, column: 32, scope: !38)
!40 = distinct !DISubprogram(name: "ffi_safety_checker_exit_safe_wrapper", linkageName: "ffi_safety_checker_exit_safe_wrapper", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 151, column: 36, scope: !40)
!42 = distinct !DISubprogram(name: "ffi_safety_checker_register_call", linkageName: "ffi_safety_checker_register_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !43)
!43 = !{!44, !46, !47, !48, !49, !50, !51, !52, !53, !54, !55}
!44 = !DILocalVariable(name: "in_block", scope: !42, file: !1, line: 159, type: !45)
!45 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!46 = !DILocalVariable(name: "in_wrapper", scope: !42, file: !1, line: 160, type: !45)
!47 = !DILocalVariable(name: "wants_canary", scope: !42, file: !1, line: 161, type: !45)
!48 = !DILocalVariable(name: "wants_full", scope: !42, file: !1, line: 162, type: !45)
!49 = !DILocalVariable(name: "needs_pre", scope: !42, file: !1, line: 163, type: !45)
!50 = !DILocalVariable(name: "needs_post", scope: !42, file: !1, line: 164, type: !45)
!51 = !DILocalVariable(name: "has_arena", scope: !42, file: !1, line: 172, type: !45)
!52 = !DILocalVariable(name: "arena", scope: !42, file: !1, line: 175, type: !45)
!53 = !DILocalVariable(name: "boundary", scope: !42, file: !1, line: 183, type: !45)
!54 = !DILocalVariable(name: "updated_arenas", scope: !42, file: !1, line: 201, type: !45)
!55 = !DILocalVariable(name: "a", scope: !42, file: !1, line: 203, type: !45)
!56 = !DILocation(line: 159, column: 5, scope: !42)
!57 = !DILocation(line: 159, scope: !42)
!58 = !DILocation(line: 160, column: 5, scope: !42)
!59 = !DILocation(line: 160, scope: !42)
!60 = !DILocation(line: 161, column: 5, scope: !42)
!61 = !DILocation(line: 161, scope: !42)
!62 = !DILocation(line: 162, column: 5, scope: !42)
!63 = !DILocation(line: 162, scope: !42)
!64 = !DILocation(line: 163, column: 5, scope: !42)
!65 = !DILocation(line: 163, scope: !42)
!66 = !DILocation(line: 164, column: 5, scope: !42)
!67 = !DILocation(line: 164, scope: !42)
!68 = !DILocation(line: 168, column: 24, scope: !42)
!69 = !DILocation(line: 172, column: 5, scope: !42)
!70 = !DILocation(line: 172, scope: !42)
!71 = !DILocation(line: 167, column: 23, scope: !42)
!72 = !DILocation(line: 174, column: 9, scope: !42)
!73 = !DILocation(line: 178, column: 31, scope: !42)
!74 = !DILocation(line: 183, column: 5, scope: !42)
!75 = !DILocation(line: 183, scope: !42)
!76 = !DILocation(line: 201, column: 5, scope: !42)
!77 = !DILocation(line: 201, scope: !42)
!78 = !DILocation(line: 202, column: 5, scope: !42)
!79 = !DILocation(line: 175, column: 13, scope: !42)
!80 = !DILocation(line: 175, scope: !42)
!81 = !DILocation(line: 203, column: 9, scope: !42)
!82 = !DILocation(line: 203, scope: !42)
!83 = !DILocation(line: 216, column: 20, scope: !42)
!84 = distinct !DISubprogram(name: "ffi_safety_checker_create_ffi_arena", linkageName: "ffi_safety_checker_create_ffi_arena", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !85)
!85 = !{!86}
!86 = !DILocalVariable(name: "id", scope: !84, file: !1, line: 241, type: !45)
!87 = !DILocation(line: 241, column: 5, scope: !84)
!88 = !DILocation(line: 241, scope: !84)
!89 = !DILocation(line: 242, column: 27, scope: !84)
!90 = !DILocation(line: 250, column: 5, scope: !84)
!91 = distinct !DISubprogram(name: "ffi_safety_checker_destroy_ffi_arena", linkageName: "ffi_safety_checker_destroy_ffi_arena", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !92)
!92 = !{!93, !94, !95}
!93 = !DILocalVariable(name: "found", scope: !91, file: !1, line: 254, type: !45)
!94 = !DILocalVariable(name: "updated", scope: !91, file: !1, line: 255, type: !45)
!95 = !DILocalVariable(name: "a", scope: !91, file: !1, line: 257, type: !45)
!96 = !DILocation(line: 254, column: 5, scope: !91)
!97 = !DILocation(line: 254, scope: !91)
!98 = !DILocation(line: 255, column: 5, scope: !91)
!99 = !DILocation(line: 255, scope: !91)
!100 = !DILocation(line: 256, column: 5, scope: !91)
!101 = !DILocation(line: 257, column: 9, scope: !91)
!102 = !DILocation(line: 257, scope: !91)
!103 = !DILocation(line: 260, column: 23, scope: !91)
!104 = !DILocation(line: 275, column: 20, scope: !91)
!105 = !DILocation(line: 276, column: 5, scope: !91)
!106 = distinct !DISubprogram(name: "ffi_safety_checker_validate", linkageName: "ffi_safety_checker_validate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !107)
!107 = !{!108, !109, !110, !111}
!108 = !DILocalVariable(name: "b", scope: !106, file: !1, line: 286, type: !45)
!109 = !DILocalVariable(name: "wf", scope: !106, file: !1, line: 300, type: !45)
!110 = !DILocalVariable(name: "a", scope: !106, file: !1, line: 334, type: !45)
!111 = !DILocalVariable(name: "bc_count", scope: !106, file: !1, line: 345, type: !45)
!112 = !DILocation(line: 283, column: 28, scope: !106)
!113 = !DILocation(line: 284, column: 23, scope: !106)
!114 = !DILocation(line: 285, column: 5, scope: !106)
!115 = !DILocation(line: 286, column: 9, scope: !106)
!116 = !DILocation(line: 286, scope: !106)
!117 = !DILocation(line: 300, column: 17, scope: !106)
!118 = !DILocation(line: 333, column: 5, scope: !106)
!119 = !DILocation(line: 300, scope: !106)
!120 = !DILocation(line: 334, column: 9, scope: !106)
!121 = !DILocation(line: 334, scope: !106)
!122 = !DILocation(line: 345, column: 5, scope: !106)
!123 = !DILocation(line: 345, scope: !106)
!124 = distinct !DISubprogram(name: "ffi_safety_checker_needs_pre_check", linkageName: "ffi_safety_checker_needs_pre_check", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !125)
!125 = !{!126}
!126 = !DILocalVariable(name: "count", scope: !124, file: !1, line: 366, type: !45)
!127 = !DILocation(line: 366, column: 5, scope: !124)
!128 = !DILocation(line: 366, scope: !124)
!129 = !DILocation(line: 367, column: 32, scope: !124)
!130 = !DILocation(line: 368, column: 5, scope: !124)
!131 = distinct !DISubprogram(name: "ffi_safety_checker_needs_post_check", linkageName: "ffi_safety_checker_needs_post_check", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !132)
!132 = !{!133}
!133 = !DILocalVariable(name: "count", scope: !131, file: !1, line: 371, type: !45)
!134 = !DILocation(line: 371, column: 5, scope: !131)
!135 = !DILocation(line: 371, scope: !131)
!136 = !DILocation(line: 372, column: 32, scope: !131)
!137 = !DILocation(line: 373, column: 5, scope: !131)
!138 = distinct !DISubprogram(name: "ffi_safety_checker_needs_canary", linkageName: "ffi_safety_checker_needs_canary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !139)
!139 = !{!140}
!140 = !DILocalVariable(name: "count", scope: !138, file: !1, line: 376, type: !45)
!141 = !DILocation(line: 376, column: 5, scope: !138)
!142 = !DILocation(line: 376, scope: !138)
!143 = !DILocation(line: 377, column: 32, scope: !138)
!144 = !DILocation(line: 378, column: 5, scope: !138)
!145 = distinct !DISubprogram(name: "ffi_safety_checker_violation_count", linkageName: "ffi_safety_checker_violation_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !146)
!146 = !{!147}
!147 = !DILocalVariable(name: "count", scope: !145, file: !1, line: 381, type: !45)
!148 = !DILocation(line: 381, column: 5, scope: !145)
!149 = !DILocation(line: 381, scope: !145)
!150 = !DILocation(line: 382, column: 5, scope: !145)
!151 = distinct !DISubprogram(name: "ffi_safety_checker_warning_count", linkageName: "ffi_safety_checker_warning_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !152)
!152 = !{!153}
!153 = !DILocalVariable(name: "count", scope: !151, file: !1, line: 385, type: !45)
!154 = !DILocation(line: 385, column: 5, scope: !151)
!155 = !DILocation(line: 385, scope: !151)
!156 = !DILocation(line: 386, column: 5, scope: !151)
!157 = distinct !DISubprogram(name: "ffi_safety_checker_has_violations", linkageName: "ffi_safety_checker_has_violations", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !158)
!158 = !{!159}
!159 = !DILocalVariable(name: "count", scope: !157, file: !1, line: 389, type: !45)
!160 = !DILocation(line: 389, column: 5, scope: !157)
!161 = !DILocation(line: 389, scope: !157)
!162 = !DILocation(line: 390, column: 20, scope: !157)
!163 = !DILocation(line: 391, column: 5, scope: !157)
!164 = distinct !DISubprogram(name: "ffi_safety_checker_get_boundaries_for_codegen", linkageName: "ffi_safety_checker_get_boundaries_for_codegen", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !165)
!165 = !{!166, !167, !168}
!166 = !DILocalVariable(name: "result", scope: !164, file: !1, line: 395, type: !45)
!167 = !DILocalVariable(name: "b", scope: !164, file: !1, line: 397, type: !45)
!168 = !DILocalVariable(name: "needs_instrument", scope: !164, file: !1, line: 398, type: !45)
!169 = !DILocation(line: 395, column: 5, scope: !164)
!170 = !DILocation(line: 395, scope: !164)
!171 = !DILocation(line: 396, column: 5, scope: !164)
!172 = !DILocation(line: 397, column: 9, scope: !164)
!173 = !DILocation(line: 397, scope: !164)
!174 = !DILocation(line: 398, column: 9, scope: !164)
!175 = !DILocation(line: 398, scope: !164)
!176 = !DILocation(line: 401, column: 46, scope: !164)
!177 = !DILocation(line: 404, column: 5, scope: !164)
!178 = !DILocation(line: 399, column: 49, scope: !164)
!179 = !DILocation(line: 400, column: 50, scope: !164)
!180 = distinct !DISubprogram(name: "ffi_safety_violation_format", linkageName: "ffi_safety_violation_format", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !181)
!181 = !{!182}
!182 = !DILocalVariable(name: "kind_name", scope: !180, file: !1, line: 411, type: !45)
!183 = !DILocation(line: 411, column: 5, scope: !180)
!184 = !DILocation(line: 411, scope: !180)
!185 = !DILocation(line: 412, column: 5, scope: !180)
!186 = distinct !DISubprogram(name: "ffi_safety_checker_summary", linkageName: "ffi_safety_checker_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !187)
!187 = !{!188, !189, !190, !191, !192}
!188 = !DILocalVariable(name: "b_count", scope: !186, file: !1, line: 416, type: !45)
!189 = !DILocalVariable(name: "v_count", scope: !186, file: !1, line: 417, type: !45)
!190 = !DILocalVariable(name: "w_count", scope: !186, file: !1, line: 418, type: !45)
!191 = !DILocalVariable(name: "a_count", scope: !186, file: !1, line: 419, type: !45)
!192 = !DILocalVariable(name: "level_name", scope: !186, file: !1, line: 420, type: !45)
!193 = !DILocation(line: 416, column: 5, scope: !186)
!194 = !DILocation(line: 416, scope: !186)
!195 = !DILocation(line: 417, column: 5, scope: !186)
!196 = !DILocation(line: 417, scope: !186)
!197 = !DILocation(line: 418, column: 5, scope: !186)
!198 = !DILocation(line: 418, scope: !186)
!199 = !DILocation(line: 419, column: 5, scope: !186)
!200 = !DILocation(line: 419, scope: !186)
!201 = !DILocation(line: 420, column: 5, scope: !186)
!202 = !DILocation(line: 420, scope: !186)
!203 = !DILocation(line: 421, column: 5, scope: !186)
