; ModuleID = 'bootstrap/stage2/src/checker/dep_perms.vl'
source_filename = "bootstrap/stage2/src/checker/dep_perms.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@CAP_NONE = constant i64 0
@CAP_NET = constant i64 1
@CAP_NET_READ = constant i64 2
@CAP_NET_WRITE = constant i64 3
@CAP_FS = constant i64 4
@CAP_FS_READ = constant i64 5
@CAP_FS_WRITE = constant i64 6
@CAP_FFI = constant i64 7
@CAP_IO = constant i64 8
@CAP_ALLOC = constant i64 9
@CAP_SYSCALL = constant i64 10
@CAP_PROCESS = constant i64 11
@.vstr = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"none\00" }>
@.vstr.1 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"net\00" }>
@.vstr.2 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"net.read\00" }>
@.vstr.3 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"net.write\00" }>
@.vstr.4 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fs\00" }>
@.vstr.5 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"fs.read\00" }>
@.vstr.6 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"fs.write\00" }>
@.vstr.7 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ffi\00" }>
@.vstr.8 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"io\00" }>
@.vstr.9 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"alloc\00" }>
@.vstr.10 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"syscall\00" }>
@.vstr.11 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"process\00" }>
@.vstr.12 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.13 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"none\00" }>
@.vstr.14 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"net\00" }>
@.vstr.15 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"net.read\00" }>
@.vstr.16 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"net.write\00" }>
@.vstr.17 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fs\00" }>
@.vstr.18 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"fs.read\00" }>
@.vstr.19 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"fs.write\00" }>
@.vstr.20 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ffi\00" }>
@.vstr.21 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"io\00" }>
@.vstr.22 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"alloc\00" }>
@.vstr.23 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"syscall\00" }>
@.vstr.24 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"process\00" }>
@.vstr.25 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"safe\00" }>
@.vstr.26 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"internal\00" }>
@.vstr.27 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"syscall\00" }>
@.vstr.28 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ffi\00" }>
@.vstr.29 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"CapabilityNotGranted\00" }>
@.vstr.30 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"TrustTierExceeded\00" }>
@.vstr.31 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"PureDependencyHasEffects\00" }>
@.vstr.32 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"UndeclaredCapabilityUsed\00" }>
@.vstr.33 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"FFIWithoutTrustField\00" }>
@.vstr.34 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"EffectPropagationDenied\00" }>
@.vstr.35 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"none\00" }>
@.vstr.36 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.37 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.38 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"capability_name(set.capabilities[i])}\00" }>
@.vstr.39 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.40 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.41 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.42 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.43 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.44 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"pure dependency '\00" }>
@.vstr.45 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"' cannot use capability '\00" }>
@.vstr.46 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.47 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"none\00" }>
@.vstr.48 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"dependency '\00" }>
@.vstr.49 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"' uses '\00" }>
@.vstr.50 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"' but only allowed: \00" }>
@.vstr.51 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"dependency '\00" }>
@.vstr.52 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"' requires trust '\00" }>
@.vstr.53 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"' but max allowed is '\00" }>
@.vstr.54 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.55 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"dependency '\00" }>
@.vstr.56 = internal constant <{ i64, [49 x i8] }> <{ i64 48, [49 x i8] c"' uses FFI but 'ffi' not in allowed capabilities\00" }>
@.vstr.57 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ffi\00" }>
@.vstr.58 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"io\00" }>
@.vstr.59 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"net\00" }>
@.vstr.60 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fs\00" }>
@.vstr.61 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"fs.read\00" }>
@.vstr.62 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"fs.write\00" }>
@.vstr.63 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ffi\00" }>
@.vstr.64 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"alloc\00" }>
@.vstr.65 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"syscall\00" }>
@.vstr.66 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"process\00" }>
@.vstr.67 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"net.read\00" }>
@.vstr.68 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"net.write\00" }>
@.vstr.69 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"std.net.read\00" }>
@.vstr.70 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"std.net.write\00" }>
@.vstr.71 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"std.fs.read\00" }>
@.vstr.72 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"std.fs.write\00" }>
@.vstr.73 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"std.net\00" }>
@.vstr.74 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"std.fs\00" }>
@.vstr.75 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"std.io\00" }>
@.vstr.76 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"std.ffi\00" }>
@.vstr.77 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"std.process\00" }>
@.vstr.78 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"std.alloc\00" }>
@.vstr.79 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"std.syscall\00" }>
@.vstr.80 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"dependency '\00" }>
@.vstr.81 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"' has ffi capability but trust restricted to '\00" }>
@.vstr.82 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.83 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ffi\00" }>
@.vstr.84 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"dependency '\00" }>
@.vstr.85 = internal constant <{ i64, [51 x i8] }> <{ i64 50, [51 x i8] c"' has syscall capability but trust restricted to '\00" }>
@.vstr.86 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.87 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"syscall\00" }>
@.vstr.88 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"DepPermChecker(deps=\00" }>
@.vstr.89 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c", violations=\00" }>
@.vstr.90 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c", warnings=\00" }>
@.vstr.91 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>

define i64 @Capability.None() {
entry:
  ret i64 0
}

define i64 @Capability.Net() {
entry:
  ret i64 1
}

define i64 @Capability.NetRead() {
entry:
  ret i64 2
}

define i64 @Capability.NetWrite() {
entry:
  ret i64 3
}

define i64 @Capability.Fs() {
entry:
  ret i64 4
}

define i64 @Capability.FsRead() {
entry:
  ret i64 5
}

define i64 @Capability.FsWrite() {
entry:
  ret i64 6
}

define i64 @Capability.FFI() {
entry:
  ret i64 7
}

define i64 @Capability.IO() {
entry:
  ret i64 8
}

define i64 @Capability.Alloc() {
entry:
  ret i64 9
}

define i64 @Capability.Syscall() {
entry:
  ret i64 10
}

define i64 @Capability.Process() {
entry:
  ret i64 11
}

define i64 @CapabilitySet.__field_get_capabilities(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %capabilities = load i64, ptr %f.ptr, align 8
  ret i64 %capabilities
}

define i64 @CapabilitySet.__field_set_capabilities(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CapabilitySet.__field_get_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %count = load i64, ptr %f.ptr, align 8
  ret i64 %count
}

define i64 @CapabilitySet.__field_set_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TrustRestriction.Safe() {
entry:
  ret i64 0
}

define i64 @TrustRestriction.Internal() {
entry:
  ret i64 1
}

define i64 @TrustRestriction.Syscall() {
entry:
  ret i64 2
}

define i64 @TrustRestriction.FFI() {
entry:
  ret i64 3
}

define i64 @DepPermission.__field_get_dep_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %dep_name = load i64, ptr %f.ptr, align 8
  ret i64 %dep_name
}

define i64 @DepPermission.__field_set_dep_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DepPermission.__field_get_dep_version(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %dep_version = load i64, ptr %f.ptr, align 8
  ret i64 %dep_version
}

define i64 @DepPermission.__field_set_dep_version(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DepPermission.__field_get_allowed(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %allowed = load i64, ptr %f.ptr, align 8
  ret i64 %allowed
}

define i64 @DepPermission.__field_set_allowed(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DepPermission.__field_get_trust_restriction(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %trust_restriction = load i64, ptr %f.ptr, align 8
  ret i64 %trust_restriction
}

define i64 @DepPermission.__field_set_trust_restriction(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DepPermission.__field_get_is_pure(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %is_pure = load i64, ptr %f.ptr, align 8
  ret i64 %is_pure
}

define i64 @DepPermission.__field_set_is_pure(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DepViolationKind.CapabilityNotGranted() {
entry:
  ret i64 0
}

define i64 @DepViolationKind.TrustTierExceeded() {
entry:
  ret i64 1
}

define i64 @DepViolationKind.PureDependencyHasEffects() {
entry:
  ret i64 2
}

define i64 @DepViolationKind.UndeclaredCapabilityUsed() {
entry:
  ret i64 3
}

define i64 @DepViolationKind.FFIWithoutTrustField() {
entry:
  ret i64 4
}

define i64 @DepViolationKind.EffectPropagationDenied() {
entry:
  ret i64 5
}

define i64 @DepViolation.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @DepViolation.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DepViolation.__field_get_dep_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %dep_name = load i64, ptr %f.ptr, align 8
  ret i64 %dep_name
}

define i64 @DepViolation.__field_set_dep_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DepViolation.__field_get_source_line(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %source_line = load i64, ptr %f.ptr, align 8
  ret i64 %source_line
}

define i64 @DepViolation.__field_set_source_line(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DepViolation.__field_get_source_col(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %source_col = load i64, ptr %f.ptr, align 8
  ret i64 %source_col
}

define i64 @DepViolation.__field_set_source_col(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DepViolation.__field_get_message(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %message = load i64, ptr %f.ptr, align 8
  ret i64 %message
}

define i64 @DepViolation.__field_set_message(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DepViolation.__field_get_capability_needed(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %capability_needed = load i64, ptr %f.ptr, align 8
  ret i64 %capability_needed
}

define i64 @DepViolation.__field_set_capability_needed(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DepViolation.__field_get_capability_allowed(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %capability_allowed = load i64, ptr %f.ptr, align 8
  ret i64 %capability_allowed
}

define i64 @DepViolation.__field_set_capability_allowed(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DepPermChecker.__field_get_permissions(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %permissions = load i64, ptr %f.ptr, align 8
  ret i64 %permissions
}

define i64 @DepPermChecker.__field_set_permissions(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DepPermChecker.__field_get_violations(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %violations = load i64, ptr %f.ptr, align 8
  ret i64 %violations
}

define i64 @DepPermChecker.__field_set_violations(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DepPermChecker.__field_get_warnings(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %warnings = load i64, ptr %f.ptr, align 8
  ret i64 %warnings
}

define i64 @DepPermChecker.__field_set_warnings(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DepPermChecker.__field_get_current_dep(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %current_dep = load i64, ptr %f.ptr, align 8
  ret i64 %current_dep
}

define i64 @DepPermChecker.__field_set_current_dep(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DepPermChecker.__field_get_has_current_dep(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %has_current_dep = load i64, ptr %f.ptr, align 8
  ret i64 %has_current_dep
}

define i64 @DepPermChecker.__field_set_has_current_dep(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @capability_name(i64 %0) !dbg !2 {
entry:
  %cap = alloca i64, align 8
  store i64 %0, ptr %cap, align 8
  %cap1 = load i64, ptr %cap, align 8
  %eq = icmp eq i64 %cap1, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !5

else:                                             ; preds = %entry
  br label %merge, !dbg !5

merge:                                            ; preds = %else
  %cap2 = load i64, ptr %cap, align 8, !dbg !5
  %eq3 = icmp eq i64 %cap2, 1, !dbg !5
  %eq.i644 = zext i1 %eq3 to i64, !dbg !5
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !5
  br i1 %cond5, label %then6, label %else7, !dbg !5

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !6

else7:                                            ; preds = %merge
  br label %merge8, !dbg !6

merge8:                                           ; preds = %else7
  %cap9 = load i64, ptr %cap, align 8, !dbg !6
  %eq10 = icmp eq i64 %cap9, 2, !dbg !6
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !6
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !6
  br i1 %cond12, label %then13, label %else14, !dbg !6

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !7

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !7

merge15:                                          ; preds = %else14
  %cap16 = load i64, ptr %cap, align 8, !dbg !7
  %eq17 = icmp eq i64 %cap16, 3, !dbg !7
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !7
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !7
  br i1 %cond19, label %then20, label %else21, !dbg !7

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !8

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !8

merge22:                                          ; preds = %else21
  %cap23 = load i64, ptr %cap, align 8, !dbg !8
  %eq24 = icmp eq i64 %cap23, 4, !dbg !8
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !8
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !8
  br i1 %cond26, label %then27, label %else28, !dbg !8

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !9

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !9

merge29:                                          ; preds = %else28
  %cap30 = load i64, ptr %cap, align 8, !dbg !9
  %eq31 = icmp eq i64 %cap30, 5, !dbg !9
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !9
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !9
  br i1 %cond33, label %then34, label %else35, !dbg !9

then34:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !10

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !10

merge36:                                          ; preds = %else35
  %cap37 = load i64, ptr %cap, align 8, !dbg !10
  %eq38 = icmp eq i64 %cap37, 6, !dbg !10
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !10
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !10
  br i1 %cond40, label %then41, label %else42, !dbg !10

then41:                                           ; preds = %merge36
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !11

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !11

merge43:                                          ; preds = %else42
  %cap44 = load i64, ptr %cap, align 8, !dbg !11
  %eq45 = icmp eq i64 %cap44, 7, !dbg !11
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !11
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !11
  br i1 %cond47, label %then48, label %else49, !dbg !11

then48:                                           ; preds = %merge43
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !12

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !12

merge50:                                          ; preds = %else49
  %cap51 = load i64, ptr %cap, align 8, !dbg !12
  %eq52 = icmp eq i64 %cap51, 8, !dbg !12
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !12
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !12
  br i1 %cond54, label %then55, label %else56, !dbg !12

then55:                                           ; preds = %merge50
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !13

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !13

merge57:                                          ; preds = %else56
  %cap58 = load i64, ptr %cap, align 8, !dbg !13
  %eq59 = icmp eq i64 %cap58, 9, !dbg !13
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !13
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !13
  br i1 %cond61, label %then62, label %else63, !dbg !13

then62:                                           ; preds = %merge57
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !14

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !14

merge64:                                          ; preds = %else63
  %cap65 = load i64, ptr %cap, align 8, !dbg !14
  %eq66 = icmp eq i64 %cap65, 10, !dbg !14
  %eq.i6467 = zext i1 %eq66 to i64, !dbg !14
  %cond68 = trunc i64 %eq.i6467 to i1, !dbg !14
  br i1 %cond68, label %then69, label %else70, !dbg !14

then69:                                           ; preds = %merge64
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !15

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !15

merge71:                                          ; preds = %else70
  %cap72 = load i64, ptr %cap, align 8, !dbg !15
  %eq73 = icmp eq i64 %cap72, 11, !dbg !15
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !15
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !15
  br i1 %cond75, label %then76, label %else77, !dbg !15

then76:                                           ; preds = %merge71
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !16

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !16

merge78:                                          ; preds = %else77
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !17
}

define i64 @capability_from_name(ptr %0) !dbg !18 {
entry:
  %name = alloca ptr, align 8, !dbg !17
  store ptr %0, ptr %name, align 8, !dbg !17
  %name1 = load ptr, ptr %name, align 8, !dbg !17
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !17
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !17
  %cond = trunc i64 %streq to i1, !dbg !17
  br i1 %cond, label %then, label %else, !dbg !17

then:                                             ; preds = %entry
  ret i64 0, !dbg !19

else:                                             ; preds = %entry
  br label %merge, !dbg !19

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !19
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !19
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !19
  %cond5 = trunc i64 %streq4 to i1, !dbg !19
  br i1 %cond5, label %then6, label %else7, !dbg !19

then6:                                            ; preds = %merge
  ret i64 1, !dbg !20

else7:                                            ; preds = %merge
  br label %merge8, !dbg !20

merge8:                                           ; preds = %else7
  %name9 = load ptr, ptr %name, align 8, !dbg !20
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !20
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !20
  %cond12 = trunc i64 %streq11 to i1, !dbg !20
  br i1 %cond12, label %then13, label %else14, !dbg !20

then13:                                           ; preds = %merge8
  ret i64 2, !dbg !21

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !21

merge15:                                          ; preds = %else14
  %name16 = load ptr, ptr %name, align 8, !dbg !21
  %v.i6417 = ptrtoint ptr %name16 to i64, !dbg !21
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !21
  %cond19 = trunc i64 %streq18 to i1, !dbg !21
  br i1 %cond19, label %then20, label %else21, !dbg !21

then20:                                           ; preds = %merge15
  ret i64 3, !dbg !22

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !22

merge22:                                          ; preds = %else21
  %name23 = load ptr, ptr %name, align 8, !dbg !22
  %v.i6424 = ptrtoint ptr %name23 to i64, !dbg !22
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !22
  %cond26 = trunc i64 %streq25 to i1, !dbg !22
  br i1 %cond26, label %then27, label %else28, !dbg !22

then27:                                           ; preds = %merge22
  ret i64 4, !dbg !23

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !23

merge29:                                          ; preds = %else28
  %name30 = load ptr, ptr %name, align 8, !dbg !23
  %v.i6431 = ptrtoint ptr %name30 to i64, !dbg !23
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !23
  %cond33 = trunc i64 %streq32 to i1, !dbg !23
  br i1 %cond33, label %then34, label %else35, !dbg !23

then34:                                           ; preds = %merge29
  ret i64 5, !dbg !24

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !24

merge36:                                          ; preds = %else35
  %name37 = load ptr, ptr %name, align 8, !dbg !24
  %v.i6438 = ptrtoint ptr %name37 to i64, !dbg !24
  %streq39 = call i64 @str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !24
  %cond40 = trunc i64 %streq39 to i1, !dbg !24
  br i1 %cond40, label %then41, label %else42, !dbg !24

then41:                                           ; preds = %merge36
  ret i64 6, !dbg !25

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !25

merge43:                                          ; preds = %else42
  %name44 = load ptr, ptr %name, align 8, !dbg !25
  %v.i6445 = ptrtoint ptr %name44 to i64, !dbg !25
  %streq46 = call i64 @str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !25
  %cond47 = trunc i64 %streq46 to i1, !dbg !25
  br i1 %cond47, label %then48, label %else49, !dbg !25

then48:                                           ; preds = %merge43
  ret i64 7, !dbg !26

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !26

merge50:                                          ; preds = %else49
  %name51 = load ptr, ptr %name, align 8, !dbg !26
  %v.i6452 = ptrtoint ptr %name51 to i64, !dbg !26
  %streq53 = call i64 @str_eq(i64 %v.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !26
  %cond54 = trunc i64 %streq53 to i1, !dbg !26
  br i1 %cond54, label %then55, label %else56, !dbg !26

then55:                                           ; preds = %merge50
  ret i64 8, !dbg !27

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !27

merge57:                                          ; preds = %else56
  %name58 = load ptr, ptr %name, align 8, !dbg !27
  %v.i6459 = ptrtoint ptr %name58 to i64, !dbg !27
  %streq60 = call i64 @str_eq(i64 %v.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !27
  %cond61 = trunc i64 %streq60 to i1, !dbg !27
  br i1 %cond61, label %then62, label %else63, !dbg !27

then62:                                           ; preds = %merge57
  ret i64 9, !dbg !28

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !28

merge64:                                          ; preds = %else63
  %name65 = load ptr, ptr %name, align 8, !dbg !28
  %v.i6466 = ptrtoint ptr %name65 to i64, !dbg !28
  %streq67 = call i64 @str_eq(i64 %v.i6466, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !28
  %cond68 = trunc i64 %streq67 to i1, !dbg !28
  br i1 %cond68, label %then69, label %else70, !dbg !28

then69:                                           ; preds = %merge64
  ret i64 10, !dbg !29

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !29

merge71:                                          ; preds = %else70
  %name72 = load ptr, ptr %name, align 8, !dbg !29
  %v.i6473 = ptrtoint ptr %name72 to i64, !dbg !29
  %streq74 = call i64 @str_eq(i64 %v.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !29
  %cond75 = trunc i64 %streq74 to i1, !dbg !29
  br i1 %cond75, label %then76, label %else77, !dbg !29

then76:                                           ; preds = %merge71
  ret i64 11, !dbg !30

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !30

merge78:                                          ; preds = %else77
  ret i64 0, !dbg !31
}

declare i64 @str_eq(ptr, ptr)

define internal i64 @trust_restriction_rank(i64 %0) !dbg !32 {
entry:
  %tr = alloca i64, align 8, !dbg !31
  store i64 %0, ptr %tr, align 8, !dbg !31
  %tr1 = load i64, ptr %tr, align 8, !dbg !31
  %match.res = alloca i64, align 8, !dbg !31
  store i64 0, ptr %match.res, align 8, !dbg !31
  %tag = and i64 %tr1, 255, !dbg !31
  %match.cmp = icmp eq i64 %tag, 0, !dbg !31
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !31

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !33
  ret i64 %match.val, !dbg !33

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !34

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !34
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !34

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !35

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !35
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !35

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !36

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !36
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !36

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !33
}

define ptr @trust_restriction_name(i64 %0) !dbg !37 {
entry:
  %tr = alloca i64, align 8, !dbg !33
  store i64 %0, ptr %tr, align 8, !dbg !33
  %tr1 = load i64, ptr %tr, align 8, !dbg !33
  %match.res = alloca i64, align 8, !dbg !33
  store i64 0, ptr %match.res, align 8, !dbg !33
  %tag = and i64 %tr1, 255, !dbg !33
  %match.cmp = icmp eq i64 %tag, 0, !dbg !33
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !33

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !38
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !38
  ret ptr %ret.ptr, !dbg !38

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), !dbg !39

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !39
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !39

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !40

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !40
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !40

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), !dbg !41

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !41
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !41

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), !dbg !38
}

define internal i64 @trust_restriction_from_rank(i64 %0) !dbg !42 {
entry:
  %rank = alloca i64, align 8, !dbg !38
  store i64 %0, ptr %rank, align 8, !dbg !38
  %rank1 = load i64, ptr %rank, align 8, !dbg !38
  %eq = icmp eq i64 %rank1, 1, !dbg !38
  %eq.i64 = zext i1 %eq to i64, !dbg !38
  %cond = trunc i64 %eq.i64 to i1, !dbg !38
  br i1 %cond, label %then, label %else, !dbg !38

then:                                             ; preds = %entry
  ret i64 1, !dbg !43

else:                                             ; preds = %entry
  br label %merge, !dbg !43

merge:                                            ; preds = %else
  %rank2 = load i64, ptr %rank, align 8, !dbg !43
  %eq3 = icmp eq i64 %rank2, 2, !dbg !43
  %eq.i644 = zext i1 %eq3 to i64, !dbg !43
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !43
  br i1 %cond5, label %then6, label %else7, !dbg !43

then6:                                            ; preds = %merge
  ret i64 2, !dbg !44

else7:                                            ; preds = %merge
  br label %merge8, !dbg !44

merge8:                                           ; preds = %else7
  %rank9 = load i64, ptr %rank, align 8, !dbg !44
  %eq10 = icmp eq i64 %rank9, 3, !dbg !44
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !44
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !44
  br i1 %cond12, label %then13, label %else14, !dbg !44

then13:                                           ; preds = %merge8
  ret i64 3, !dbg !45

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !45

merge15:                                          ; preds = %else14
  ret i64 0, !dbg !46
}

define ptr @dep_violation_kind_name(i64 %0) !dbg !47 {
entry:
  %kind = alloca i64, align 8, !dbg !46
  store i64 %0, ptr %kind, align 8, !dbg !46
  %kind1 = load i64, ptr %kind, align 8, !dbg !46
  %match.res = alloca i64, align 8, !dbg !46
  store i64 0, ptr %match.res, align 8, !dbg !46
  %tag = and i64 %kind1, 255, !dbg !46
  %match.cmp = icmp eq i64 %tag, 0, !dbg !46
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !46

match.end:                                        ; preds = %match.next13
  %match.val = load i64, ptr %match.res, align 8, !dbg !48
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !48
  ret ptr %ret.ptr, !dbg !48

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), !dbg !49

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !49
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !49

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), !dbg !50

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !50
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !50

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), !dbg !51

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !51
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !51

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), !dbg !52

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !52
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !52

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), !dbg !53

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !53
  br i1 %match.cmp15, label %match.arm14, label %match.end, !dbg !53

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), !dbg !48
}

define ptr @capability_set_new() !dbg !54 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !55
  %call = call i64 @List.new(), !dbg !55
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !55
  store i64 %call, ptr %field, align 8, !dbg !55
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !55
  store i64 0, ptr %field1, align 8, !dbg !55
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !55
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !55
  ret ptr %ret.ptr, !dbg !55
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define void @capability_set_add(ptr %0, i64 %1) !dbg !56 {
entry:
  %set = alloca ptr, align 8, !dbg !55
  store ptr %0, ptr %set, align 8, !dbg !55
  %cap = alloca i64, align 8, !dbg !55
  store i64 %1, ptr %cap, align 8, !dbg !55
  %set1 = load ptr, ptr %set, align 8, !dbg !55
  %v.i64 = ptrtoint ptr %set1 to i64, !dbg !55
  %cap2 = load i64, ptr %cap, align 8, !dbg !55
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !55
  %call = call i1 @capability_set_has(ptr %a.ptr, i64 %cap2), !dbg !55
  %p.nat = zext i1 %call to i64, !dbg !55
  %cond = trunc i64 %p.nat to i1, !dbg !55
  br i1 %cond, label %then, label %else, !dbg !55

then:                                             ; preds = %entry
  ret void, !dbg !57

else:                                             ; preds = %entry
  br label %merge, !dbg !57

merge:                                            ; preds = %else
  %set3 = load ptr, ptr %set, align 8, !dbg !57
  %v.i644 = ptrtoint ptr %set3 to i64, !dbg !57
  %s.ptr = inttoptr i64 %v.i644 to ptr, !dbg !57
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !57
  %capabilities = load i64, ptr %field, align 8, !dbg !57
  %cap5 = load i64, ptr %cap, align 8, !dbg !57
  %call6 = call i64 @List.push(i64 %capabilities, i64 %cap5), !dbg !57
  %set7 = load ptr, ptr %set, align 8, !dbg !58
  %v.i648 = ptrtoint ptr %set7 to i64, !dbg !58
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !58
  %field10 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !58
  %count = load i64, ptr %field10, align 8, !dbg !58
  %add = add i64 %count, 1, !dbg !58
  %set11 = load ptr, ptr %set, align 8, !dbg !58
  %v.i6412 = ptrtoint ptr %set11 to i64, !dbg !58
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !58
  %field14 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !58
  store i64 %add, ptr %field14, align 8, !dbg !58
  ret void, !dbg !58
}

define i1 @capability_set_has(ptr %0, i64 %1) !dbg !59 {
entry:
  %set = alloca ptr, align 8, !dbg !58
  store ptr %0, ptr %set, align 8, !dbg !58
  %cap = alloca i64, align 8, !dbg !58
  store i64 %1, ptr %cap, align 8, !dbg !58
  %set1 = load ptr, ptr %set, align 8, !dbg !64
  %v.i64 = ptrtoint ptr %set1 to i64, !dbg !64
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !64
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !64
  %capabilities = load i64, ptr %field, align 8, !dbg !64
  %call = call i64 @List.len(i64 %capabilities), !dbg !64
  %len = alloca i64, align 8, !dbg !64
  store i64 %call, ptr %len, align 8, !dbg !64
    #dbg_declare(ptr %len, !61, !DIExpression(), !65)
  %i = alloca i64, align 8, !dbg !66
  store i64 0, ptr %i, align 8, !dbg !66
    #dbg_declare(ptr %i, !63, !DIExpression(), !67)
  br label %while.cond, !dbg !68

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !68
  %lt = icmp slt i64 %i2, %call, !dbg !68
  %lt.i64 = zext i1 %lt to i64, !dbg !68
  %cond = trunc i64 %lt.i64 to i1, !dbg !68
  br i1 %cond, label %while.body, label %while.end, !dbg !68

while.body:                                       ; preds = %while.cond
  %set3 = load ptr, ptr %set, align 8, !dbg !68
  %v.i644 = ptrtoint ptr %set3 to i64, !dbg !68
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !68
  %field6 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !68
  %capabilities7 = load i64, ptr %field6, align 8, !dbg !68
  %i8 = load i64, ptr %i, align 8, !dbg !68
  %idx = call i64 @List.__index(i64 %capabilities7, i64 %i8), !dbg !68
  %cap9 = load i64, ptr %cap, align 8, !dbg !68
  %eq = icmp eq i64 %idx, %cap9, !dbg !68
  %eq.i64 = zext i1 %eq to i64, !dbg !68
  %cond10 = trunc i64 %eq.i64 to i1, !dbg !68
  br i1 %cond10, label %then, label %else, !dbg !68

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !69

then:                                             ; preds = %while.body
  ret i1 true, !dbg !70

else:                                             ; preds = %while.body
  br label %merge, !dbg !70

merge:                                            ; preds = %else
  %i11 = load i64, ptr %i, align 8, !dbg !71
  %add = add i64 %i11, 1, !dbg !71
  store i64 %add, ptr %i, align 8, !dbg !71
  br label %while.cond, !dbg !71
}

declare i64 @List.push(i64, i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define i1 @capability_set_is_empty(ptr %0) !dbg !72 {
entry:
  %set = alloca ptr, align 8, !dbg !69
  store ptr %0, ptr %set, align 8, !dbg !69
  %set1 = load ptr, ptr %set, align 8, !dbg !69
  %v.i64 = ptrtoint ptr %set1 to i64, !dbg !69
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !69
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !69
  %count = load i64, ptr %field, align 8, !dbg !69
  %eq = icmp eq i64 %count, 0, !dbg !69
  %eq.i64 = zext i1 %eq to i64, !dbg !69
  %cond = trunc i64 %eq.i64 to i1, !dbg !69
  br i1 %cond, label %then, label %else, !dbg !69

then:                                             ; preds = %entry
  ret i1 true, !dbg !73

else:                                             ; preds = %entry
  br label %merge, !dbg !73

merge:                                            ; preds = %else
  ret i1 false, !dbg !74
}

define internal i1 @capability_implies(i64 %0, i64 %1) !dbg !75 {
entry:
  %parent_cap = alloca i64, align 8, !dbg !74
  store i64 %0, ptr %parent_cap, align 8, !dbg !74
  %child_cap = alloca i64, align 8, !dbg !74
  store i64 %1, ptr %child_cap, align 8, !dbg !74
  %parent_cap1 = load i64, ptr %parent_cap, align 8, !dbg !74
  %child_cap2 = load i64, ptr %child_cap, align 8, !dbg !74
  %eq = icmp eq i64 %parent_cap1, %child_cap2, !dbg !74
  %eq.i64 = zext i1 %eq to i64, !dbg !74
  %cond = trunc i64 %eq.i64 to i1, !dbg !74
  br i1 %cond, label %then, label %else, !dbg !74

then:                                             ; preds = %entry
  ret i1 true, !dbg !76

else:                                             ; preds = %entry
  br label %merge, !dbg !76

merge:                                            ; preds = %else
  %parent_cap3 = load i64, ptr %parent_cap, align 8, !dbg !76
  %eq4 = icmp eq i64 %parent_cap3, 1, !dbg !76
  %eq.i645 = zext i1 %eq4 to i64, !dbg !76
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !76
  br i1 %cond6, label %then7, label %else8, !dbg !76

then7:                                            ; preds = %merge
  %child_cap10 = load i64, ptr %child_cap, align 8, !dbg !76
  %eq11 = icmp eq i64 %child_cap10, 2, !dbg !76
  %eq.i6412 = zext i1 %eq11 to i64, !dbg !76
  %cond13 = trunc i64 %eq.i6412 to i1, !dbg !76
  br i1 %cond13, label %then14, label %else15, !dbg !76

else8:                                            ; preds = %merge
  br label %merge9, !dbg !77

merge9:                                           ; preds = %else8, %merge23
  %ifval = phi i64 [ 0, %merge23 ], [ 0, %else8 ], !dbg !77
  %parent_cap24 = load i64, ptr %parent_cap, align 8, !dbg !77
  %eq25 = icmp eq i64 %parent_cap24, 4, !dbg !77
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !77
  %cond27 = trunc i64 %eq.i6426 to i1, !dbg !77
  br i1 %cond27, label %then28, label %else29, !dbg !77

then14:                                           ; preds = %then7
  ret i1 true, !dbg !78

else15:                                           ; preds = %then7
  br label %merge16, !dbg !78

merge16:                                          ; preds = %else15
  %child_cap17 = load i64, ptr %child_cap, align 8, !dbg !78
  %eq18 = icmp eq i64 %child_cap17, 3, !dbg !78
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !78
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !78
  br i1 %cond20, label %then21, label %else22, !dbg !78

then21:                                           ; preds = %merge16
  ret i1 true, !dbg !77

else22:                                           ; preds = %merge16
  br label %merge23, !dbg !77

merge23:                                          ; preds = %else22
  br label %merge9, !dbg !77

then28:                                           ; preds = %merge9
  %child_cap31 = load i64, ptr %child_cap, align 8, !dbg !77
  %eq32 = icmp eq i64 %child_cap31, 5, !dbg !77
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !77
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !77
  br i1 %cond34, label %then35, label %else36, !dbg !77

else29:                                           ; preds = %merge9
  br label %merge30, !dbg !79

merge30:                                          ; preds = %else29, %merge44
  %ifval45 = phi i64 [ 0, %merge44 ], [ 0, %else29 ], !dbg !79
  ret i1 false, !dbg !80

then35:                                           ; preds = %then28
  ret i1 true, !dbg !81

else36:                                           ; preds = %then28
  br label %merge37, !dbg !81

merge37:                                          ; preds = %else36
  %child_cap38 = load i64, ptr %child_cap, align 8, !dbg !81
  %eq39 = icmp eq i64 %child_cap38, 6, !dbg !81
  %eq.i6440 = zext i1 %eq39 to i64, !dbg !81
  %cond41 = trunc i64 %eq.i6440 to i1, !dbg !81
  br i1 %cond41, label %then42, label %else43, !dbg !81

then42:                                           ; preds = %merge37
  ret i1 true, !dbg !79

else43:                                           ; preds = %merge37
  br label %merge44, !dbg !79

merge44:                                          ; preds = %else43
  br label %merge30, !dbg !79
}

define internal i1 @capability_set_allows(ptr %0, i64 %1) !dbg !82 {
entry:
  %set = alloca ptr, align 8, !dbg !80
  store ptr %0, ptr %set, align 8, !dbg !80
  %cap = alloca i64, align 8, !dbg !80
  store i64 %1, ptr %cap, align 8, !dbg !80
  %set1 = load ptr, ptr %set, align 8, !dbg !80
  %v.i64 = ptrtoint ptr %set1 to i64, !dbg !80
  %cap2 = load i64, ptr %cap, align 8, !dbg !80
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !80
  %call = call i1 @capability_set_has(ptr %a.ptr, i64 %cap2), !dbg !80
  %p.nat = zext i1 %call to i64, !dbg !80
  %cond = trunc i64 %p.nat to i1, !dbg !80
  br i1 %cond, label %then, label %else, !dbg !80

then:                                             ; preds = %entry
  ret i1 true, !dbg !86

else:                                             ; preds = %entry
  br label %merge, !dbg !86

merge:                                            ; preds = %else
  %set3 = load ptr, ptr %set, align 8, !dbg !87
  %v.i644 = ptrtoint ptr %set3 to i64, !dbg !87
  %s.ptr = inttoptr i64 %v.i644 to ptr, !dbg !87
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !87
  %capabilities = load i64, ptr %field, align 8, !dbg !87
  %call5 = call i64 @List.len(i64 %capabilities), !dbg !87
  %len = alloca i64, align 8, !dbg !87
  store i64 %call5, ptr %len, align 8, !dbg !87
    #dbg_declare(ptr %len, !84, !DIExpression(), !88)
  %i = alloca i64, align 8, !dbg !89
  store i64 0, ptr %i, align 8, !dbg !89
    #dbg_declare(ptr %i, !85, !DIExpression(), !90)
  br label %while.cond, !dbg !91

while.cond:                                       ; preds = %merge20, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !91
  %lt = icmp slt i64 %i6, %call5, !dbg !91
  %lt.i64 = zext i1 %lt to i64, !dbg !91
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !91
  br i1 %cond7, label %while.body, label %while.end, !dbg !91

while.body:                                       ; preds = %while.cond
  %set8 = load ptr, ptr %set, align 8, !dbg !91
  %v.i649 = ptrtoint ptr %set8 to i64, !dbg !91
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !91
  %field11 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !91
  %capabilities12 = load i64, ptr %field11, align 8, !dbg !91
  %i13 = load i64, ptr %i, align 8, !dbg !91
  %idx = call i64 @List.__index(i64 %capabilities12, i64 %i13), !dbg !91
  %cap14 = load i64, ptr %cap, align 8, !dbg !91
  %call15 = call i1 @capability_implies(i64 %idx, i64 %cap14), !dbg !91
  %p.nat16 = zext i1 %call15 to i64, !dbg !91
  %cond17 = trunc i64 %p.nat16 to i1, !dbg !91
  br i1 %cond17, label %then18, label %else19, !dbg !91

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !92

then18:                                           ; preds = %while.body
  ret i1 true, !dbg !93

else19:                                           ; preds = %while.body
  br label %merge20, !dbg !93

merge20:                                          ; preds = %else19
  %i21 = load i64, ptr %i, align 8, !dbg !94
  %add = add i64 %i21, 1, !dbg !94
  store i64 %add, ptr %i, align 8, !dbg !94
  br label %while.cond, !dbg !94
}

define internal ptr @format_allowed_caps(ptr %0) !dbg !95 {
entry:
  %set = alloca ptr, align 8, !dbg !92
  store ptr %0, ptr %set, align 8, !dbg !92
  %set1 = load ptr, ptr %set, align 8, !dbg !92
  %v.i64 = ptrtoint ptr %set1 to i64, !dbg !92
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !92
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !92
  %count = load i64, ptr %field, align 8, !dbg !92
  %eq = icmp eq i64 %count, 0, !dbg !92
  %eq.i64 = zext i1 %eq to i64, !dbg !92
  %cond = trunc i64 %eq.i64 to i1, !dbg !92
  br i1 %cond, label %then, label %else, !dbg !92

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), !dbg !99

else:                                             ; preds = %entry
  br label %merge, !dbg !99

merge:                                            ; preds = %else
  %result = alloca ptr, align 8, !dbg !100
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !100
    #dbg_declare(ptr %result, !97, !DIExpression(), !101)
  %i = alloca i64, align 8, !dbg !102
  store i64 0, ptr %i, align 8, !dbg !102
    #dbg_declare(ptr %i, !98, !DIExpression(), !103)
  br label %while.cond, !dbg !104

while.cond:                                       ; preds = %merge14, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !104
  %set3 = load ptr, ptr %set, align 8, !dbg !104
  %v.i644 = ptrtoint ptr %set3 to i64, !dbg !104
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !104
  %field6 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !104
  %capabilities = load i64, ptr %field6, align 8, !dbg !104
  %call = call i64 @List.len(i64 %capabilities), !dbg !104
  %lt = icmp slt i64 %i2, %call, !dbg !104
  %lt.i64 = zext i1 %lt to i64, !dbg !104
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !104
  br i1 %cond7, label %while.body, label %while.end, !dbg !104

while.body:                                       ; preds = %while.cond
  %i8 = load i64, ptr %i, align 8, !dbg !104
  %eq9 = icmp eq i64 %i8, 0, !dbg !104
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !104
  %cond11 = trunc i64 %eq.i6410 to i1, !dbg !104
  br i1 %cond11, label %then12, label %else13, !dbg !104

while.end:                                        ; preds = %while.cond
  %result26 = load ptr, ptr %result, align 8, !dbg !105
  %v.i6427 = ptrtoint ptr %result26 to i64, !dbg !105
  %ret.ptr = inttoptr i64 %v.i6427 to ptr, !dbg !105
  ret ptr %ret.ptr, !dbg !105

then12:                                           ; preds = %while.body
  %set15 = load ptr, ptr %set, align 8, !dbg !106
  %v.i6416 = ptrtoint ptr %set15 to i64, !dbg !106
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !106
  %field18 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr17, i32 0, i32 0, !dbg !106
  %capabilities19 = load i64, ptr %field18, align 8, !dbg !106
  %i20 = load i64, ptr %i, align 8, !dbg !106
  %idx = call i64 @List.__index(i64 %capabilities19, i64 %i20), !dbg !106
  %call21 = call ptr @capability_name(i64 %idx), !dbg !106
  %r.nat = ptrtoint ptr %call21 to i64, !dbg !106
  store i64 %r.nat, ptr %result, align 8, !dbg !106
  br label %merge14, !dbg !106

else13:                                           ; preds = %while.body
  %result22 = load ptr, ptr %result, align 8, !dbg !107
  %concat = call ptr @__vela_string_concat(ptr %result22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !107
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !107
  %concat23 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !107
  %concat.i6424 = ptrtoint ptr %concat23 to i64, !dbg !107
  store i64 %concat.i6424, ptr %result, align 8, !dbg !107
  br label %merge14, !dbg !107

merge14:                                          ; preds = %else13, %then12
  %ifval = phi i64 [ %r.nat, %then12 ], [ %concat.i6424, %else13 ], !dbg !107
  %i25 = load i64, ptr %i, align 8, !dbg !108
  %add = add i64 %i25, 1, !dbg !108
  store i64 %add, ptr %i, align 8, !dbg !108
  br label %while.cond, !dbg !108
}

declare ptr @__vela_string_concat(ptr, ptr)

define ptr @dep_perm_checker_new() !dbg !109 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !110
  %call = call i64 @List.new(), !dbg !110
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !110
  store i64 %call, ptr %field, align 8, !dbg !110
  %call1 = call i64 @List.new(), !dbg !110
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !110
  store i64 %call1, ptr %field2, align 8, !dbg !110
  %call3 = call i64 @List.new(), !dbg !110
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !110
  store i64 %call3, ptr %field4, align 8, !dbg !110
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !110
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), ptr %field5, align 8, !dbg !110
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !110
  store i64 0, ptr %field6, align 8, !dbg !110
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !110
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !110
  ret ptr %ret.ptr, !dbg !110
}

define void @dep_perm_checker_register(ptr %0, ptr %1, ptr %2, ptr %3, i64 %4) !dbg !111 {
entry:
  %checker = alloca ptr, align 8, !dbg !110
  store ptr %0, ptr %checker, align 8, !dbg !110
  %dep_name = alloca ptr, align 8, !dbg !110
  store ptr %1, ptr %dep_name, align 8, !dbg !110
  %dep_version = alloca ptr, align 8, !dbg !110
  store ptr %2, ptr %dep_version, align 8, !dbg !110
  %allowed = alloca ptr, align 8, !dbg !110
  store ptr %3, ptr %allowed, align 8, !dbg !110
  %trust_tier = alloca i64, align 8, !dbg !110
  store i64 %4, ptr %trust_tier, align 8, !dbg !110
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !114
  %dep_name1 = load ptr, ptr %dep_name, align 8, !dbg !114
  %v.i64 = ptrtoint ptr %dep_name1 to i64, !dbg !114
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !114
  store i64 %v.i64, ptr %field, align 8, !dbg !114
  %dep_version2 = load ptr, ptr %dep_version, align 8, !dbg !114
  %v.i643 = ptrtoint ptr %dep_version2 to i64, !dbg !114
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !114
  store i64 %v.i643, ptr %field4, align 8, !dbg !114
  %allowed5 = load ptr, ptr %allowed, align 8, !dbg !114
  %v.i646 = ptrtoint ptr %allowed5 to i64, !dbg !114
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !114
  store i64 %v.i646, ptr %field7, align 8, !dbg !114
  %trust_tier8 = load i64, ptr %trust_tier, align 8, !dbg !114
  %call = call i64 @trust_restriction_from_rank(i64 %trust_tier8), !dbg !114
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !114
  store i64 %call, ptr %field9, align 8, !dbg !114
  %allowed10 = load ptr, ptr %allowed, align 8, !dbg !114
  %v.i6411 = ptrtoint ptr %allowed10 to i64, !dbg !114
  %a.ptr = inttoptr i64 %v.i6411 to ptr, !dbg !114
  %call12 = call i1 @capability_set_is_empty(ptr %a.ptr), !dbg !114
  %p.nat = zext i1 %call12 to i64, !dbg !114
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !114
  store i64 %p.nat, ptr %field13, align 8, !dbg !114
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !114
  %perm = alloca i64, align 8, !dbg !114
  store i64 %struct.i64, ptr %perm, align 8, !dbg !114
    #dbg_declare(ptr %perm, !113, !DIExpression(), !115)
  %checker14 = load ptr, ptr %checker, align 8, !dbg !114
  %v.i6415 = ptrtoint ptr %checker14 to i64, !dbg !114
  %s.ptr = inttoptr i64 %v.i6415 to ptr, !dbg !114
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !114
  %permissions = load i64, ptr %field16, align 8, !dbg !114
  %call17 = call i64 @List.push(i64 %permissions, i64 %struct.i64), !dbg !114
  ret void, !dbg !114
}

define void @dep_perm_checker_enter_dep(ptr %0, ptr %1) !dbg !116 {
entry:
  %checker = alloca ptr, align 8, !dbg !114
  store ptr %0, ptr %checker, align 8, !dbg !114
  %dep_name = alloca ptr, align 8, !dbg !114
  store ptr %1, ptr %dep_name, align 8, !dbg !114
  %dep_name1 = load ptr, ptr %dep_name, align 8, !dbg !117
  %v.i64 = ptrtoint ptr %dep_name1 to i64, !dbg !117
  %checker2 = load ptr, ptr %checker, align 8, !dbg !117
  %v.i643 = ptrtoint ptr %checker2 to i64, !dbg !117
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !117
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !117
  store i64 %v.i64, ptr %field, align 8, !dbg !117
  %checker4 = load ptr, ptr %checker, align 8, !dbg !118
  %v.i645 = ptrtoint ptr %checker4 to i64, !dbg !118
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !118
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 4, !dbg !118
  store i64 1, ptr %field7, align 8, !dbg !118
  ret void, !dbg !118
}

define void @dep_perm_checker_exit_dep(ptr %0) !dbg !119 {
entry:
  %checker = alloca ptr, align 8, !dbg !118
  store ptr %0, ptr %checker, align 8, !dbg !118
  %checker1 = load ptr, ptr %checker, align 8, !dbg !120
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !120
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !120
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !120
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !120
  %checker2 = load ptr, ptr %checker, align 8, !dbg !121
  %v.i643 = ptrtoint ptr %checker2 to i64, !dbg !121
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !121
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !121
  store i64 0, ptr %field5, align 8, !dbg !121
  ret void, !dbg !121
}

define ptr @dep_perm_checker_get_dep_permission(ptr %0, ptr %1) !dbg !122 {
entry:
  %checker = alloca ptr, align 8, !dbg !121
  store ptr %0, ptr %checker, align 8, !dbg !121
  %dep_name = alloca ptr, align 8, !dbg !121
  store ptr %1, ptr %dep_name, align 8, !dbg !121
  %checker1 = load ptr, ptr %checker, align 8, !dbg !127
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !127
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !127
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !127
  %permissions = load i64, ptr %field, align 8, !dbg !127
  %call = call i64 @List.len(i64 %permissions), !dbg !127
  %len = alloca i64, align 8, !dbg !127
  store i64 %call, ptr %len, align 8, !dbg !127
    #dbg_declare(ptr %len, !124, !DIExpression(), !128)
  %i = alloca i64, align 8, !dbg !129
  store i64 0, ptr %i, align 8, !dbg !129
    #dbg_declare(ptr %i, !125, !DIExpression(), !130)
  br label %while.cond, !dbg !131

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !131
  %lt = icmp slt i64 %i2, %call, !dbg !131
  %lt.i64 = zext i1 %lt to i64, !dbg !131
  %cond = trunc i64 %lt.i64 to i1, !dbg !131
  br i1 %cond, label %while.body, label %while.end, !dbg !131

while.body:                                       ; preds = %while.cond
  %checker3 = load ptr, ptr %checker, align 8, !dbg !132
  %v.i644 = ptrtoint ptr %checker3 to i64, !dbg !132
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !132
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !132
  %permissions7 = load i64, ptr %field6, align 8, !dbg !132
  %i8 = load i64, ptr %i, align 8, !dbg !132
  %idx = call i64 @List.__index(i64 %permissions7, i64 %i8), !dbg !132
  %perm = alloca i64, align 8, !dbg !132
  store i64 %idx, ptr %perm, align 8, !dbg !132
    #dbg_declare(ptr %perm, !126, !DIExpression(), !133)
  %s.ptr9 = inttoptr i64 %idx to ptr, !dbg !132
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !132
  %dep_name11 = load i64, ptr %field10, align 8, !dbg !132
  %dep_name12 = load ptr, ptr %dep_name, align 8, !dbg !132
  %v.i6413 = ptrtoint ptr %dep_name12 to i64, !dbg !132
  %streq = call i64 @str_eq(i64 %dep_name11, i64 %v.i6413), !dbg !132
  %cond14 = trunc i64 %streq to i1, !dbg !132
  br i1 %cond14, label %then, label %else, !dbg !132

while.end:                                        ; preds = %while.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !134
  %dep_name16 = load ptr, ptr %dep_name, align 8, !dbg !134
  %v.i6417 = ptrtoint ptr %dep_name16 to i64, !dbg !134
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !134
  store i64 %v.i6417, ptr %field18, align 8, !dbg !134
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !134
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), ptr %field19, align 8, !dbg !134
  %call20 = call ptr @capability_set_new(), !dbg !134
  %r.nat = ptrtoint ptr %call20 to i64, !dbg !134
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !134
  store i64 %r.nat, ptr %field21, align 8, !dbg !134
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !134
  store i64 0, ptr %field22, align 8, !dbg !134
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !134
  store i64 1, ptr %field23, align 8, !dbg !134
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !134
  %ret.ptr24 = inttoptr i64 %struct.i64 to ptr, !dbg !134
  ret ptr %ret.ptr24, !dbg !134

then:                                             ; preds = %while.body
  %ret.ptr = inttoptr i64 %idx to ptr, !dbg !135
  ret ptr %ret.ptr, !dbg !135

else:                                             ; preds = %while.body
  br label %merge, !dbg !135

merge:                                            ; preds = %else
  %i15 = load i64, ptr %i, align 8, !dbg !136
  %add = add i64 %i15, 1, !dbg !136
  store i64 %add, ptr %i, align 8, !dbg !136
  br label %while.cond, !dbg !136
}

define internal ptr @find_current_perm(ptr %0) !dbg !137 {
entry:
  %checker = alloca ptr, align 8, !dbg !134
  store ptr %0, ptr %checker, align 8, !dbg !134
  %checker1 = load ptr, ptr %checker, align 8, !dbg !134
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !134
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !134
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !134
  %has_current_dep = load i64, ptr %field, align 8, !dbg !134
  %not.cmp = icmp eq i64 %has_current_dep, 0, !dbg !134
  %not = zext i1 %not.cmp to i64, !dbg !134
  %cond = trunc i64 %not to i1, !dbg !134
  br i1 %cond, label %then, label %else, !dbg !134

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !138
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !138
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), ptr %field2, align 8, !dbg !138
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !138
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), ptr %field3, align 8, !dbg !138
  %call = call ptr @capability_set_new(), !dbg !138
  %r.nat = ptrtoint ptr %call to i64, !dbg !138
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !138
  store i64 %r.nat, ptr %field4, align 8, !dbg !138
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !138
  store i64 3, ptr %field5, align 8, !dbg !138
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !138
  store i64 0, ptr %field6, align 8, !dbg !138
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !138
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !138
  ret ptr %ret.ptr, !dbg !138

else:                                             ; preds = %entry
  br label %merge, !dbg !138

merge:                                            ; preds = %else
  %checker7 = load ptr, ptr %checker, align 8, !dbg !139
  %v.i648 = ptrtoint ptr %checker7 to i64, !dbg !139
  %checker9 = load ptr, ptr %checker, align 8, !dbg !139
  %v.i6410 = ptrtoint ptr %checker9 to i64, !dbg !139
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !139
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 3, !dbg !139
  %current_dep = load i64, ptr %field12, align 8, !dbg !139
  %a.ptr = inttoptr i64 %v.i648 to ptr, !dbg !139
  %a.ptr13 = inttoptr i64 %current_dep to ptr, !dbg !139
  %call14 = call ptr @dep_perm_checker_get_dep_permission(ptr %a.ptr, ptr %a.ptr13), !dbg !139
  %r.nat15 = ptrtoint ptr %call14 to i64, !dbg !139
  %ret.ptr16 = inttoptr i64 %r.nat15 to ptr, !dbg !139
  ret ptr %ret.ptr16, !dbg !139
}

define void @dep_perm_checker_check_capability(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !140 {
entry:
  %checker = alloca ptr, align 8, !dbg !139
  store ptr %0, ptr %checker, align 8, !dbg !139
  %cap = alloca i64, align 8, !dbg !139
  store i64 %1, ptr %cap, align 8, !dbg !139
  %line = alloca i64, align 8, !dbg !139
  store i64 %2, ptr %line, align 8, !dbg !139
  %col = alloca i64, align 8, !dbg !139
  store i64 %3, ptr %col, align 8, !dbg !139
  %checker1 = load ptr, ptr %checker, align 8, !dbg !139
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !139
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !139
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !139
  %has_current_dep = load i64, ptr %field, align 8, !dbg !139
  %not.cmp = icmp eq i64 %has_current_dep, 0, !dbg !139
  %not = zext i1 %not.cmp to i64, !dbg !139
  %cond = trunc i64 %not to i1, !dbg !139
  br i1 %cond, label %then, label %else, !dbg !139

then:                                             ; preds = %entry
  ret void, !dbg !147

else:                                             ; preds = %entry
  br label %merge, !dbg !147

merge:                                            ; preds = %else
  %checker2 = load ptr, ptr %checker, align 8, !dbg !148
  %v.i643 = ptrtoint ptr %checker2 to i64, !dbg !148
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !148
  %call = call ptr @find_current_perm(ptr %a.ptr), !dbg !148
  %r.nat = ptrtoint ptr %call to i64, !dbg !148
  %perm = alloca i64, align 8, !dbg !148
  store i64 %r.nat, ptr %perm, align 8, !dbg !148
    #dbg_declare(ptr %perm, !142, !DIExpression(), !149)
  %cap4 = load i64, ptr %cap, align 8, !dbg !150
  %call5 = call ptr @capability_name(i64 %cap4), !dbg !150
  %r.nat6 = ptrtoint ptr %call5 to i64, !dbg !150
  %cap_name = alloca i64, align 8, !dbg !150
  store i64 %r.nat6, ptr %cap_name, align 8, !dbg !150
    #dbg_declare(ptr %cap_name, !143, !DIExpression(), !151)
  %s.ptr7 = inttoptr i64 %r.nat to ptr, !dbg !150
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 4, !dbg !150
  %is_pure = load i64, ptr %field8, align 8, !dbg !150
  %cond9 = trunc i64 %is_pure to i1, !dbg !150
  br i1 %cond9, label %then10, label %else11, !dbg !150

then10:                                           ; preds = %merge
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !152
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !152
  store i64 2, ptr %field13, align 8, !dbg !152
  %checker14 = load ptr, ptr %checker, align 8, !dbg !152
  %v.i6415 = ptrtoint ptr %checker14 to i64, !dbg !152
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !152
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 3, !dbg !152
  %current_dep = load i64, ptr %field17, align 8, !dbg !152
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !152
  store i64 %current_dep, ptr %field18, align 8, !dbg !152
  %line19 = load i64, ptr %line, align 8, !dbg !152
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !152
  store i64 %line19, ptr %field20, align 8, !dbg !152
  %col21 = load i64, ptr %col, align 8, !dbg !152
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !152
  store i64 %col21, ptr %field22, align 8, !dbg !152
  %checker23 = load ptr, ptr %checker, align 8, !dbg !152
  %field24 = call i64 @DepPermChecker.__field_get_current_dep(ptr %checker23), !dbg !152
  %istr = call ptr @__vela_i64_to_string(i64 %field24), !dbg !152
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !152
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !152
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !152
  %concat25 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !152
  %concat.i6426 = ptrtoint ptr %concat25 to i64, !dbg !152
  %concat27 = call ptr @__vela_string_concat(i64 %concat.i6426, i64 %r.nat6), !dbg !152
  %concat.i6428 = ptrtoint ptr %concat27 to i64, !dbg !152
  %concat29 = call ptr @__vela_string_concat(i64 %concat.i6428, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !152
  %concat.i6430 = ptrtoint ptr %concat29 to i64, !dbg !152
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !152
  store i64 %concat.i6430, ptr %field31, align 8, !dbg !152
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !152
  store i64 %r.nat6, ptr %field32, align 8, !dbg !152
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !152
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), ptr %field33, align 8, !dbg !152
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !152
  %v = alloca i64, align 8, !dbg !152
  store i64 %struct.i64, ptr %v, align 8, !dbg !152
    #dbg_declare(ptr %v, !144, !DIExpression(), !153)
  %checker34 = load ptr, ptr %checker, align 8, !dbg !152
  %v.i6435 = ptrtoint ptr %checker34 to i64, !dbg !152
  %s.ptr36 = inttoptr i64 %v.i6435 to ptr, !dbg !152
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 1, !dbg !152
  %violations = load i64, ptr %field37, align 8, !dbg !152
  %call38 = call i64 @List.push(i64 %violations, i64 %struct.i64), !dbg !152
  ret void, !dbg !154

else11:                                           ; preds = %merge
  br label %merge12, !dbg !154

merge12:                                          ; preds = %else11
  %s.ptr39 = inttoptr i64 %r.nat to ptr, !dbg !154
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 2, !dbg !154
  %allowed = load i64, ptr %field40, align 8, !dbg !154
  %cap41 = load i64, ptr %cap, align 8, !dbg !154
  %a.ptr42 = inttoptr i64 %allowed to ptr, !dbg !154
  %call43 = call i1 @capability_set_allows(ptr %a.ptr42, i64 %cap41), !dbg !154
  %p.nat = zext i1 %call43 to i64, !dbg !154
  %not.cmp44 = icmp eq i64 %p.nat, 0, !dbg !154
  %not45 = zext i1 %not.cmp44 to i64, !dbg !154
  %cond46 = trunc i64 %not45 to i1, !dbg !154
  br i1 %cond46, label %then47, label %else48, !dbg !154

then47:                                           ; preds = %merge12
  %s.ptr50 = inttoptr i64 %r.nat to ptr, !dbg !155
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 2, !dbg !155
  %allowed52 = load i64, ptr %field51, align 8, !dbg !155
  %a.ptr53 = inttoptr i64 %allowed52 to ptr, !dbg !155
  %call54 = call ptr @format_allowed_caps(ptr %a.ptr53), !dbg !155
  %r.nat55 = ptrtoint ptr %call54 to i64, !dbg !155
  %allowed_str = alloca i64, align 8, !dbg !155
  store i64 %r.nat55, ptr %allowed_str, align 8, !dbg !155
    #dbg_declare(ptr %allowed_str, !145, !DIExpression(), !156)
  %struct56 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !157
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct56, i32 0, i32 0, !dbg !157
  store i64 0, ptr %field57, align 8, !dbg !157
  %checker58 = load ptr, ptr %checker, align 8, !dbg !157
  %v.i6459 = ptrtoint ptr %checker58 to i64, !dbg !157
  %s.ptr60 = inttoptr i64 %v.i6459 to ptr, !dbg !157
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 3, !dbg !157
  %current_dep62 = load i64, ptr %field61, align 8, !dbg !157
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct56, i32 0, i32 1, !dbg !157
  store i64 %current_dep62, ptr %field63, align 8, !dbg !157
  %line64 = load i64, ptr %line, align 8, !dbg !157
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct56, i32 0, i32 2, !dbg !157
  store i64 %line64, ptr %field65, align 8, !dbg !157
  %col66 = load i64, ptr %col, align 8, !dbg !157
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct56, i32 0, i32 3, !dbg !157
  store i64 %col66, ptr %field67, align 8, !dbg !157
  %checker68 = load ptr, ptr %checker, align 8, !dbg !157
  %field69 = call i64 @DepPermChecker.__field_get_current_dep(ptr %checker68), !dbg !157
  %istr70 = call ptr @__vela_i64_to_string(i64 %field69), !dbg !157
  %istr.i6471 = ptrtoint ptr %istr70 to i64, !dbg !157
  %concat72 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), i64 %istr.i6471), !dbg !157
  %concat.i6473 = ptrtoint ptr %concat72 to i64, !dbg !157
  %concat74 = call ptr @__vela_string_concat(i64 %concat.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !157
  %concat.i6475 = ptrtoint ptr %concat74 to i64, !dbg !157
  %concat76 = call ptr @__vela_string_concat(i64 %concat.i6475, i64 %r.nat6), !dbg !157
  %concat.i6477 = ptrtoint ptr %concat76 to i64, !dbg !157
  %concat78 = call ptr @__vela_string_concat(i64 %concat.i6477, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !157
  %concat.i6479 = ptrtoint ptr %concat78 to i64, !dbg !157
  %concat80 = call ptr @__vela_string_concat(i64 %concat.i6479, i64 %r.nat55), !dbg !157
  %concat.i6481 = ptrtoint ptr %concat80 to i64, !dbg !157
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct56, i32 0, i32 4, !dbg !157
  store i64 %concat.i6481, ptr %field82, align 8, !dbg !157
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct56, i32 0, i32 5, !dbg !157
  store i64 %r.nat6, ptr %field83, align 8, !dbg !157
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct56, i32 0, i32 6, !dbg !157
  store i64 %r.nat55, ptr %field84, align 8, !dbg !157
  %struct.i6485 = ptrtoint ptr %struct56 to i64, !dbg !157
  %v86 = alloca i64, align 8, !dbg !157
  store i64 %struct.i6485, ptr %v86, align 8, !dbg !157
    #dbg_declare(ptr %v86, !146, !DIExpression(), !158)
  %checker87 = load ptr, ptr %checker, align 8, !dbg !157
  %v.i6488 = ptrtoint ptr %checker87 to i64, !dbg !157
  %s.ptr89 = inttoptr i64 %v.i6488 to ptr, !dbg !157
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr89, i32 0, i32 1, !dbg !157
  %violations91 = load i64, ptr %field90, align 8, !dbg !157
  %call92 = call i64 @List.push(i64 %violations91, i64 %struct.i6485), !dbg !157
  br label %merge49, !dbg !157

else48:                                           ; preds = %merge12
  br label %merge49, !dbg !157

merge49:                                          ; preds = %else48, %then47
  %ifval = phi i64 [ %call92, %then47 ], [ 0, %else48 ], !dbg !157
  ret void, !dbg !157
}

declare ptr @__vela_i64_to_string(i64)

define void @dep_perm_checker_check_trust(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !159 {
entry:
  %checker = alloca ptr, align 8, !dbg !157
  store ptr %0, ptr %checker, align 8, !dbg !157
  %required_tier = alloca i64, align 8, !dbg !157
  store i64 %1, ptr %required_tier, align 8, !dbg !157
  %line = alloca i64, align 8, !dbg !157
  store i64 %2, ptr %line, align 8, !dbg !157
  %col = alloca i64, align 8, !dbg !157
  store i64 %3, ptr %col, align 8, !dbg !157
  %checker1 = load ptr, ptr %checker, align 8, !dbg !157
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !157
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !157
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !157
  %has_current_dep = load i64, ptr %field, align 8, !dbg !157
  %not.cmp = icmp eq i64 %has_current_dep, 0, !dbg !157
  %not = zext i1 %not.cmp to i64, !dbg !157
  %cond = trunc i64 %not to i1, !dbg !157
  br i1 %cond, label %then, label %else, !dbg !157

then:                                             ; preds = %entry
  ret void, !dbg !168

else:                                             ; preds = %entry
  br label %merge, !dbg !168

merge:                                            ; preds = %else
  %checker2 = load ptr, ptr %checker, align 8, !dbg !169
  %v.i643 = ptrtoint ptr %checker2 to i64, !dbg !169
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !169
  %call = call ptr @find_current_perm(ptr %a.ptr), !dbg !169
  %r.nat = ptrtoint ptr %call to i64, !dbg !169
  %perm = alloca i64, align 8, !dbg !169
  store i64 %r.nat, ptr %perm, align 8, !dbg !169
    #dbg_declare(ptr %perm, !161, !DIExpression(), !170)
  %s.ptr4 = inttoptr i64 %r.nat to ptr, !dbg !171
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !171
  %trust_restriction = load i64, ptr %field5, align 8, !dbg !171
  %a.ptr6 = inttoptr i64 %trust_restriction to ptr, !dbg !171
  %call7 = call i64 @trust_restriction_rank(ptr %a.ptr6), !dbg !171
  %max_rank = alloca i64, align 8, !dbg !171
  store i64 %call7, ptr %max_rank, align 8, !dbg !171
    #dbg_declare(ptr %max_rank, !162, !DIExpression(), !172)
  %required_tier8 = load i64, ptr %required_tier, align 8, !dbg !171
  %gt = icmp sgt i64 %required_tier8, %call7, !dbg !171
  %gt.i64 = zext i1 %gt to i64, !dbg !171
  %cond9 = trunc i64 %gt.i64 to i1, !dbg !171
  br i1 %cond9, label %then10, label %else11, !dbg !171

then10:                                           ; preds = %merge
  %s.ptr13 = inttoptr i64 %r.nat to ptr, !dbg !173
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 3, !dbg !173
  %trust_restriction15 = load i64, ptr %field14, align 8, !dbg !173
  %a.ptr16 = inttoptr i64 %trust_restriction15 to ptr, !dbg !173
  %call17 = call ptr @trust_restriction_name(ptr %a.ptr16), !dbg !173
  %r.nat18 = ptrtoint ptr %call17 to i64, !dbg !173
  %max_name = alloca i64, align 8, !dbg !173
  store i64 %r.nat18, ptr %max_name, align 8, !dbg !173
    #dbg_declare(ptr %max_name, !163, !DIExpression(), !174)
  %required_tier19 = load i64, ptr %required_tier, align 8, !dbg !175
  %call20 = call i64 @trust_restriction_from_rank(i64 %required_tier19), !dbg !175
  %req_tr = alloca i64, align 8, !dbg !175
  store i64 %call20, ptr %req_tr, align 8, !dbg !175
    #dbg_declare(ptr %req_tr, !164, !DIExpression(), !176)
  %a.ptr21 = inttoptr i64 %call20 to ptr, !dbg !177
  %call22 = call ptr @trust_restriction_name(ptr %a.ptr21), !dbg !177
  %r.nat23 = ptrtoint ptr %call22 to i64, !dbg !177
  %req_name = alloca i64, align 8, !dbg !177
  store i64 %r.nat23, ptr %req_name, align 8, !dbg !177
    #dbg_declare(ptr %req_name, !165, !DIExpression(), !178)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !179
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !179
  store i64 1, ptr %field24, align 8, !dbg !179
  %checker25 = load ptr, ptr %checker, align 8, !dbg !179
  %v.i6426 = ptrtoint ptr %checker25 to i64, !dbg !179
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !179
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 3, !dbg !179
  %current_dep = load i64, ptr %field28, align 8, !dbg !179
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !179
  store i64 %current_dep, ptr %field29, align 8, !dbg !179
  %line30 = load i64, ptr %line, align 8, !dbg !179
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !179
  store i64 %line30, ptr %field31, align 8, !dbg !179
  %col32 = load i64, ptr %col, align 8, !dbg !179
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !179
  store i64 %col32, ptr %field33, align 8, !dbg !179
  %checker34 = load ptr, ptr %checker, align 8, !dbg !179
  %field35 = call i64 @DepPermChecker.__field_get_current_dep(ptr %checker34), !dbg !179
  %istr = call ptr @__vela_i64_to_string(i64 %field35), !dbg !179
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !179
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !179
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !179
  %concat36 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !179
  %concat.i6437 = ptrtoint ptr %concat36 to i64, !dbg !179
  %concat38 = call ptr @__vela_string_concat(i64 %concat.i6437, i64 %r.nat23), !dbg !179
  %concat.i6439 = ptrtoint ptr %concat38 to i64, !dbg !179
  %concat40 = call ptr @__vela_string_concat(i64 %concat.i6439, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !179
  %concat.i6441 = ptrtoint ptr %concat40 to i64, !dbg !179
  %concat42 = call ptr @__vela_string_concat(i64 %concat.i6441, i64 %r.nat18), !dbg !179
  %concat.i6443 = ptrtoint ptr %concat42 to i64, !dbg !179
  %concat44 = call ptr @__vela_string_concat(i64 %concat.i6443, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !179
  %concat.i6445 = ptrtoint ptr %concat44 to i64, !dbg !179
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !179
  store i64 %concat.i6445, ptr %field46, align 8, !dbg !179
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !179
  store i64 %r.nat23, ptr %field47, align 8, !dbg !179
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !179
  store i64 %r.nat18, ptr %field48, align 8, !dbg !179
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !179
  %v = alloca i64, align 8, !dbg !179
  store i64 %struct.i64, ptr %v, align 8, !dbg !179
    #dbg_declare(ptr %v, !166, !DIExpression(), !180)
  %checker49 = load ptr, ptr %checker, align 8, !dbg !179
  %v.i6450 = ptrtoint ptr %checker49 to i64, !dbg !179
  %s.ptr51 = inttoptr i64 %v.i6450 to ptr, !dbg !179
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 1, !dbg !179
  %violations = load i64, ptr %field52, align 8, !dbg !179
  %call53 = call i64 @List.push(i64 %violations, i64 %struct.i64), !dbg !179
  br label %merge12, !dbg !179

else11:                                           ; preds = %merge
  br label %merge12, !dbg !179

merge12:                                          ; preds = %else11, %then10
  %ifval = phi i64 [ %call53, %then10 ], [ 0, %else11 ], !dbg !179
  %required_tier54 = load i64, ptr %required_tier, align 8, !dbg !179
  %eq = icmp eq i64 %required_tier54, 3, !dbg !179
  %eq.i64 = zext i1 %eq to i64, !dbg !179
  %cond55 = trunc i64 %eq.i64 to i1, !dbg !179
  br i1 %cond55, label %then56, label %else57, !dbg !179

then56:                                           ; preds = %merge12
  %required_tier59 = load i64, ptr %required_tier, align 8, !dbg !179
  %le = icmp sle i64 %required_tier59, %call7, !dbg !179
  %le.i64 = zext i1 %le to i64, !dbg !179
  %cond60 = trunc i64 %le.i64 to i1, !dbg !179
  br i1 %cond60, label %then61, label %else62, !dbg !179

else57:                                           ; preds = %merge12
  br label %merge58, !dbg !181

merge58:                                          ; preds = %else57, %merge63
  %ifval112 = phi i64 [ %ifval111, %merge63 ], [ 0, %else57 ], !dbg !181
  ret void, !dbg !181

then61:                                           ; preds = %then56
  %s.ptr64 = inttoptr i64 %r.nat to ptr, !dbg !179
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 2, !dbg !179
  %allowed = load i64, ptr %field65, align 8, !dbg !179
  %a.ptr66 = inttoptr i64 %allowed to ptr, !dbg !179
  %call67 = call i1 @capability_set_allows(ptr %a.ptr66, i64 7), !dbg !179
  %p.nat = zext i1 %call67 to i64, !dbg !179
  %not.cmp68 = icmp eq i64 %p.nat, 0, !dbg !179
  %not69 = zext i1 %not.cmp68 to i64, !dbg !179
  %cond70 = trunc i64 %not69 to i1, !dbg !179
  br i1 %cond70, label %then71, label %else72, !dbg !179

else62:                                           ; preds = %then56
  br label %merge63, !dbg !181

merge63:                                          ; preds = %else62, %merge73
  %ifval111 = phi i64 [ %ifval110, %merge73 ], [ 0, %else62 ], !dbg !181
  br label %merge58, !dbg !181

then71:                                           ; preds = %then61
  %struct74 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !181
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct74, i32 0, i32 0, !dbg !181
  store i64 4, ptr %field75, align 8, !dbg !181
  %checker76 = load ptr, ptr %checker, align 8, !dbg !181
  %v.i6477 = ptrtoint ptr %checker76 to i64, !dbg !181
  %s.ptr78 = inttoptr i64 %v.i6477 to ptr, !dbg !181
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr78, i32 0, i32 3, !dbg !181
  %current_dep80 = load i64, ptr %field79, align 8, !dbg !181
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct74, i32 0, i32 1, !dbg !181
  store i64 %current_dep80, ptr %field81, align 8, !dbg !181
  %line82 = load i64, ptr %line, align 8, !dbg !181
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct74, i32 0, i32 2, !dbg !181
  store i64 %line82, ptr %field83, align 8, !dbg !181
  %col84 = load i64, ptr %col, align 8, !dbg !181
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct74, i32 0, i32 3, !dbg !181
  store i64 %col84, ptr %field85, align 8, !dbg !181
  %checker86 = load ptr, ptr %checker, align 8, !dbg !181
  %field87 = call i64 @DepPermChecker.__field_get_current_dep(ptr %checker86), !dbg !181
  %istr88 = call ptr @__vela_i64_to_string(i64 %field87), !dbg !181
  %istr.i6489 = ptrtoint ptr %istr88 to i64, !dbg !181
  %concat90 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), i64 %istr.i6489), !dbg !181
  %concat.i6491 = ptrtoint ptr %concat90 to i64, !dbg !181
  %concat92 = call ptr @__vela_string_concat(i64 %concat.i6491, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !181
  %concat.i6493 = ptrtoint ptr %concat92 to i64, !dbg !181
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct74, i32 0, i32 4, !dbg !181
  store i64 %concat.i6493, ptr %field94, align 8, !dbg !181
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct74, i32 0, i32 5, !dbg !181
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), ptr %field95, align 8, !dbg !181
  %s.ptr96 = inttoptr i64 %r.nat to ptr, !dbg !181
  %field97 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr96, i32 0, i32 2, !dbg !181
  %allowed98 = load i64, ptr %field97, align 8, !dbg !181
  %a.ptr99 = inttoptr i64 %allowed98 to ptr, !dbg !181
  %call100 = call ptr @format_allowed_caps(ptr %a.ptr99), !dbg !181
  %r.nat101 = ptrtoint ptr %call100 to i64, !dbg !181
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct74, i32 0, i32 6, !dbg !181
  store i64 %r.nat101, ptr %field102, align 8, !dbg !181
  %struct.i64103 = ptrtoint ptr %struct74 to i64, !dbg !181
  %v2 = alloca i64, align 8, !dbg !181
  store i64 %struct.i64103, ptr %v2, align 8, !dbg !181
    #dbg_declare(ptr %v2, !167, !DIExpression(), !182)
  %checker104 = load ptr, ptr %checker, align 8, !dbg !181
  %v.i64105 = ptrtoint ptr %checker104 to i64, !dbg !181
  %s.ptr106 = inttoptr i64 %v.i64105 to ptr, !dbg !181
  %field107 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr106, i32 0, i32 1, !dbg !181
  %violations108 = load i64, ptr %field107, align 8, !dbg !181
  %call109 = call i64 @List.push(i64 %violations108, i64 %struct.i64103), !dbg !181
  br label %merge73, !dbg !181

else72:                                           ; preds = %then61
  br label %merge73, !dbg !181

merge73:                                          ; preds = %else72, %then71
  %ifval110 = phi i64 [ %call109, %then71 ], [ 0, %else72 ], !dbg !181
  br label %merge63, !dbg !181
}

define void @dep_perm_checker_check_effect(ptr %0, ptr %1, i64 %2, i64 %3) !dbg !183 {
entry:
  %checker = alloca ptr, align 8, !dbg !181
  store ptr %0, ptr %checker, align 8, !dbg !181
  %effect_name = alloca ptr, align 8, !dbg !181
  store ptr %1, ptr %effect_name, align 8, !dbg !181
  %line = alloca i64, align 8, !dbg !181
  store i64 %2, ptr %line, align 8, !dbg !181
  %col = alloca i64, align 8, !dbg !181
  store i64 %3, ptr %col, align 8, !dbg !181
  %checker1 = load ptr, ptr %checker, align 8, !dbg !181
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !181
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !181
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !181
  %has_current_dep = load i64, ptr %field, align 8, !dbg !181
  %not.cmp = icmp eq i64 %has_current_dep, 0, !dbg !181
  %not = zext i1 %not.cmp to i64, !dbg !181
  %cond = trunc i64 %not to i1, !dbg !181
  br i1 %cond, label %then, label %else, !dbg !181

then:                                             ; preds = %entry
  ret void, !dbg !186

else:                                             ; preds = %entry
  br label %merge, !dbg !186

merge:                                            ; preds = %else
  %effect_name2 = load ptr, ptr %effect_name, align 8, !dbg !187
  %v.i643 = ptrtoint ptr %effect_name2 to i64, !dbg !187
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !187
  %call = call i64 @effect_to_capability(ptr %a.ptr), !dbg !187
  %cap = alloca i64, align 8, !dbg !187
  store i64 %call, ptr %cap, align 8, !dbg !187
    #dbg_declare(ptr %cap, !185, !DIExpression(), !188)
  %eq = icmp eq i64 %call, 0, !dbg !187
  %eq.i64 = zext i1 %eq to i64, !dbg !187
  %cond4 = trunc i64 %eq.i64 to i1, !dbg !187
  br i1 %cond4, label %then5, label %else6, !dbg !187

then5:                                            ; preds = %merge
  ret void, !dbg !189

else6:                                            ; preds = %merge
  br label %merge7, !dbg !189

merge7:                                           ; preds = %else6
  %checker8 = load ptr, ptr %checker, align 8, !dbg !189
  %v.i649 = ptrtoint ptr %checker8 to i64, !dbg !189
  %line10 = load i64, ptr %line, align 8, !dbg !189
  %col11 = load i64, ptr %col, align 8, !dbg !189
  %a.ptr12 = inttoptr i64 %v.i649 to ptr, !dbg !189
  call void @dep_perm_checker_check_capability(ptr %a.ptr12, i64 %call, i64 %line10, i64 %col11), !dbg !189
  %eq13 = icmp eq i64 %call, 7, !dbg !189
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !189
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !189
  br i1 %cond15, label %then16, label %else17, !dbg !189

then16:                                           ; preds = %merge7
  %checker19 = load ptr, ptr %checker, align 8, !dbg !189
  %v.i6420 = ptrtoint ptr %checker19 to i64, !dbg !189
  %line21 = load i64, ptr %line, align 8, !dbg !189
  %col22 = load i64, ptr %col, align 8, !dbg !189
  %a.ptr23 = inttoptr i64 %v.i6420 to ptr, !dbg !189
  call void @dep_perm_checker_check_trust(ptr %a.ptr23, i64 3, i64 %line21, i64 %col22), !dbg !189
  br label %merge18, !dbg !189

else17:                                           ; preds = %merge7
  br label %merge18, !dbg !189

merge18:                                          ; preds = %else17, %then16
  %ifval = phi i64 [ 0, %then16 ], [ 0, %else17 ], !dbg !189
  %eq24 = icmp eq i64 %call, 10, !dbg !189
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !189
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !189
  br i1 %cond26, label %then27, label %else28, !dbg !189

then27:                                           ; preds = %merge18
  %checker30 = load ptr, ptr %checker, align 8, !dbg !189
  %v.i6431 = ptrtoint ptr %checker30 to i64, !dbg !189
  %line32 = load i64, ptr %line, align 8, !dbg !189
  %col33 = load i64, ptr %col, align 8, !dbg !189
  %a.ptr34 = inttoptr i64 %v.i6431 to ptr, !dbg !189
  call void @dep_perm_checker_check_trust(ptr %a.ptr34, i64 2, i64 %line32, i64 %col33), !dbg !189
  br label %merge29, !dbg !189

else28:                                           ; preds = %merge18
  br label %merge29, !dbg !189

merge29:                                          ; preds = %else28, %then27
  %ifval35 = phi i64 [ 0, %then27 ], [ 0, %else28 ], !dbg !189
  ret void, !dbg !189
}

define internal i64 @effect_to_capability(ptr %0) !dbg !190 {
entry:
  %effect_name = alloca ptr, align 8, !dbg !189
  store ptr %0, ptr %effect_name, align 8, !dbg !189
  %effect_name1 = load ptr, ptr %effect_name, align 8, !dbg !189
  %v.i64 = ptrtoint ptr %effect_name1 to i64, !dbg !189
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !189
  %cond = trunc i64 %streq to i1, !dbg !189
  br i1 %cond, label %then, label %else, !dbg !189

then:                                             ; preds = %entry
  ret i64 8, !dbg !191

else:                                             ; preds = %entry
  br label %merge, !dbg !191

merge:                                            ; preds = %else
  %effect_name2 = load ptr, ptr %effect_name, align 8, !dbg !191
  %v.i643 = ptrtoint ptr %effect_name2 to i64, !dbg !191
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !191
  %cond5 = trunc i64 %streq4 to i1, !dbg !191
  br i1 %cond5, label %then6, label %else7, !dbg !191

then6:                                            ; preds = %merge
  ret i64 1, !dbg !192

else7:                                            ; preds = %merge
  br label %merge8, !dbg !192

merge8:                                           ; preds = %else7
  %effect_name9 = load ptr, ptr %effect_name, align 8, !dbg !192
  %v.i6410 = ptrtoint ptr %effect_name9 to i64, !dbg !192
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !192
  %cond12 = trunc i64 %streq11 to i1, !dbg !192
  br i1 %cond12, label %then13, label %else14, !dbg !192

then13:                                           ; preds = %merge8
  ret i64 4, !dbg !193

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !193

merge15:                                          ; preds = %else14
  %effect_name16 = load ptr, ptr %effect_name, align 8, !dbg !193
  %v.i6417 = ptrtoint ptr %effect_name16 to i64, !dbg !193
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !193
  %cond19 = trunc i64 %streq18 to i1, !dbg !193
  br i1 %cond19, label %then20, label %else21, !dbg !193

then20:                                           ; preds = %merge15
  ret i64 5, !dbg !194

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !194

merge22:                                          ; preds = %else21
  %effect_name23 = load ptr, ptr %effect_name, align 8, !dbg !194
  %v.i6424 = ptrtoint ptr %effect_name23 to i64, !dbg !194
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !194
  %cond26 = trunc i64 %streq25 to i1, !dbg !194
  br i1 %cond26, label %then27, label %else28, !dbg !194

then27:                                           ; preds = %merge22
  ret i64 6, !dbg !195

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !195

merge29:                                          ; preds = %else28
  %effect_name30 = load ptr, ptr %effect_name, align 8, !dbg !195
  %v.i6431 = ptrtoint ptr %effect_name30 to i64, !dbg !195
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !195
  %cond33 = trunc i64 %streq32 to i1, !dbg !195
  br i1 %cond33, label %then34, label %else35, !dbg !195

then34:                                           ; preds = %merge29
  ret i64 7, !dbg !196

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !196

merge36:                                          ; preds = %else35
  %effect_name37 = load ptr, ptr %effect_name, align 8, !dbg !196
  %v.i6438 = ptrtoint ptr %effect_name37 to i64, !dbg !196
  %streq39 = call i64 @str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !196
  %cond40 = trunc i64 %streq39 to i1, !dbg !196
  br i1 %cond40, label %then41, label %else42, !dbg !196

then41:                                           ; preds = %merge36
  ret i64 9, !dbg !197

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !197

merge43:                                          ; preds = %else42
  %effect_name44 = load ptr, ptr %effect_name, align 8, !dbg !197
  %v.i6445 = ptrtoint ptr %effect_name44 to i64, !dbg !197
  %streq46 = call i64 @str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !197
  %cond47 = trunc i64 %streq46 to i1, !dbg !197
  br i1 %cond47, label %then48, label %else49, !dbg !197

then48:                                           ; preds = %merge43
  ret i64 10, !dbg !198

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !198

merge50:                                          ; preds = %else49
  %effect_name51 = load ptr, ptr %effect_name, align 8, !dbg !198
  %v.i6452 = ptrtoint ptr %effect_name51 to i64, !dbg !198
  %streq53 = call i64 @str_eq(i64 %v.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !198
  %cond54 = trunc i64 %streq53 to i1, !dbg !198
  br i1 %cond54, label %then55, label %else56, !dbg !198

then55:                                           ; preds = %merge50
  ret i64 11, !dbg !199

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !199

merge57:                                          ; preds = %else56
  %effect_name58 = load ptr, ptr %effect_name, align 8, !dbg !199
  %v.i6459 = ptrtoint ptr %effect_name58 to i64, !dbg !199
  %streq60 = call i64 @str_eq(i64 %v.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !199
  %cond61 = trunc i64 %streq60 to i1, !dbg !199
  br i1 %cond61, label %then62, label %else63, !dbg !199

then62:                                           ; preds = %merge57
  ret i64 2, !dbg !200

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !200

merge64:                                          ; preds = %else63
  %effect_name65 = load ptr, ptr %effect_name, align 8, !dbg !200
  %v.i6466 = ptrtoint ptr %effect_name65 to i64, !dbg !200
  %streq67 = call i64 @str_eq(i64 %v.i6466, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !200
  %cond68 = trunc i64 %streq67 to i1, !dbg !200
  br i1 %cond68, label %then69, label %else70, !dbg !200

then69:                                           ; preds = %merge64
  ret i64 3, !dbg !201

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !201

merge71:                                          ; preds = %else70
  ret i64 0, !dbg !202
}

define void @dep_perm_checker_check_import(ptr %0, ptr %1, i64 %2, i64 %3) !dbg !203 {
entry:
  %checker = alloca ptr, align 8, !dbg !202
  store ptr %0, ptr %checker, align 8, !dbg !202
  %module_path = alloca ptr, align 8, !dbg !202
  store ptr %1, ptr %module_path, align 8, !dbg !202
  %line = alloca i64, align 8, !dbg !202
  store i64 %2, ptr %line, align 8, !dbg !202
  %col = alloca i64, align 8, !dbg !202
  store i64 %3, ptr %col, align 8, !dbg !202
  %checker1 = load ptr, ptr %checker, align 8, !dbg !202
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !202
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !202
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !202
  %has_current_dep = load i64, ptr %field, align 8, !dbg !202
  %not.cmp = icmp eq i64 %has_current_dep, 0, !dbg !202
  %not = zext i1 %not.cmp to i64, !dbg !202
  %cond = trunc i64 %not to i1, !dbg !202
  br i1 %cond, label %then, label %else, !dbg !202

then:                                             ; preds = %entry
  ret void, !dbg !206

else:                                             ; preds = %entry
  br label %merge, !dbg !206

merge:                                            ; preds = %else
  %module_path2 = load ptr, ptr %module_path, align 8, !dbg !207
  %v.i643 = ptrtoint ptr %module_path2 to i64, !dbg !207
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !207
  %call = call i64 @module_to_capability(ptr %a.ptr), !dbg !207
  %cap = alloca i64, align 8, !dbg !207
  store i64 %call, ptr %cap, align 8, !dbg !207
    #dbg_declare(ptr %cap, !205, !DIExpression(), !208)
  %eq = icmp eq i64 %call, 0, !dbg !207
  %eq.i64 = zext i1 %eq to i64, !dbg !207
  %cond4 = trunc i64 %eq.i64 to i1, !dbg !207
  br i1 %cond4, label %then5, label %else6, !dbg !207

then5:                                            ; preds = %merge
  ret void, !dbg !209

else6:                                            ; preds = %merge
  br label %merge7, !dbg !209

merge7:                                           ; preds = %else6
  %checker8 = load ptr, ptr %checker, align 8, !dbg !209
  %v.i649 = ptrtoint ptr %checker8 to i64, !dbg !209
  %line10 = load i64, ptr %line, align 8, !dbg !209
  %col11 = load i64, ptr %col, align 8, !dbg !209
  %a.ptr12 = inttoptr i64 %v.i649 to ptr, !dbg !209
  call void @dep_perm_checker_check_capability(ptr %a.ptr12, i64 %call, i64 %line10, i64 %col11), !dbg !209
  ret void, !dbg !209
}

define internal i64 @module_to_capability(ptr %0) !dbg !210 {
entry:
  %module_path = alloca ptr, align 8, !dbg !209
  store ptr %0, ptr %module_path, align 8, !dbg !209
  %module_path1 = load ptr, ptr %module_path, align 8, !dbg !209
  %v.i64 = ptrtoint ptr %module_path1 to i64, !dbg !209
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !209
  %cond = trunc i64 %streq to i1, !dbg !209
  br i1 %cond, label %then, label %else, !dbg !209

then:                                             ; preds = %entry
  ret i64 2, !dbg !211

else:                                             ; preds = %entry
  br label %merge, !dbg !211

merge:                                            ; preds = %else
  %module_path2 = load ptr, ptr %module_path, align 8, !dbg !211
  %v.i643 = ptrtoint ptr %module_path2 to i64, !dbg !211
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !211
  %cond5 = trunc i64 %streq4 to i1, !dbg !211
  br i1 %cond5, label %then6, label %else7, !dbg !211

then6:                                            ; preds = %merge
  ret i64 3, !dbg !212

else7:                                            ; preds = %merge
  br label %merge8, !dbg !212

merge8:                                           ; preds = %else7
  %module_path9 = load ptr, ptr %module_path, align 8, !dbg !212
  %v.i6410 = ptrtoint ptr %module_path9 to i64, !dbg !212
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !212
  %cond12 = trunc i64 %streq11 to i1, !dbg !212
  br i1 %cond12, label %then13, label %else14, !dbg !212

then13:                                           ; preds = %merge8
  ret i64 5, !dbg !213

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !213

merge15:                                          ; preds = %else14
  %module_path16 = load ptr, ptr %module_path, align 8, !dbg !213
  %v.i6417 = ptrtoint ptr %module_path16 to i64, !dbg !213
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !213
  %cond19 = trunc i64 %streq18 to i1, !dbg !213
  br i1 %cond19, label %then20, label %else21, !dbg !213

then20:                                           ; preds = %merge15
  ret i64 6, !dbg !214

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !214

merge22:                                          ; preds = %else21
  %module_path23 = load ptr, ptr %module_path, align 8, !dbg !214
  %v.i6424 = ptrtoint ptr %module_path23 to i64, !dbg !214
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !214
  %cond26 = trunc i64 %streq25 to i1, !dbg !214
  br i1 %cond26, label %then27, label %else28, !dbg !214

then27:                                           ; preds = %merge22
  ret i64 1, !dbg !215

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !215

merge29:                                          ; preds = %else28
  %module_path30 = load ptr, ptr %module_path, align 8, !dbg !215
  %v.i6431 = ptrtoint ptr %module_path30 to i64, !dbg !215
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !215
  %cond33 = trunc i64 %streq32 to i1, !dbg !215
  br i1 %cond33, label %then34, label %else35, !dbg !215

then34:                                           ; preds = %merge29
  ret i64 4, !dbg !216

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !216

merge36:                                          ; preds = %else35
  %module_path37 = load ptr, ptr %module_path, align 8, !dbg !216
  %v.i6438 = ptrtoint ptr %module_path37 to i64, !dbg !216
  %streq39 = call i64 @str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !216
  %cond40 = trunc i64 %streq39 to i1, !dbg !216
  br i1 %cond40, label %then41, label %else42, !dbg !216

then41:                                           ; preds = %merge36
  ret i64 8, !dbg !217

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !217

merge43:                                          ; preds = %else42
  %module_path44 = load ptr, ptr %module_path, align 8, !dbg !217
  %v.i6445 = ptrtoint ptr %module_path44 to i64, !dbg !217
  %streq46 = call i64 @str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !217
  %cond47 = trunc i64 %streq46 to i1, !dbg !217
  br i1 %cond47, label %then48, label %else49, !dbg !217

then48:                                           ; preds = %merge43
  ret i64 7, !dbg !218

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !218

merge50:                                          ; preds = %else49
  %module_path51 = load ptr, ptr %module_path, align 8, !dbg !218
  %v.i6452 = ptrtoint ptr %module_path51 to i64, !dbg !218
  %streq53 = call i64 @str_eq(i64 %v.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !218
  %cond54 = trunc i64 %streq53 to i1, !dbg !218
  br i1 %cond54, label %then55, label %else56, !dbg !218

then55:                                           ; preds = %merge50
  ret i64 11, !dbg !219

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !219

merge57:                                          ; preds = %else56
  %module_path58 = load ptr, ptr %module_path, align 8, !dbg !219
  %v.i6459 = ptrtoint ptr %module_path58 to i64, !dbg !219
  %streq60 = call i64 @str_eq(i64 %v.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !219
  %cond61 = trunc i64 %streq60 to i1, !dbg !219
  br i1 %cond61, label %then62, label %else63, !dbg !219

then62:                                           ; preds = %merge57
  ret i64 9, !dbg !220

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !220

merge64:                                          ; preds = %else63
  %module_path65 = load ptr, ptr %module_path, align 8, !dbg !220
  %v.i6466 = ptrtoint ptr %module_path65 to i64, !dbg !220
  %streq67 = call i64 @str_eq(i64 %v.i6466, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !220
  %cond68 = trunc i64 %streq67 to i1, !dbg !220
  br i1 %cond68, label %then69, label %else70, !dbg !220

then69:                                           ; preds = %merge64
  ret i64 10, !dbg !221

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !221

merge71:                                          ; preds = %else70
  ret i64 0, !dbg !222
}

define void @dep_perm_checker_validate(ptr %0) !dbg !223 {
entry:
  %checker = alloca ptr, align 8, !dbg !222
  store ptr %0, ptr %checker, align 8, !dbg !222
  %checker1 = load ptr, ptr %checker, align 8, !dbg !232
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !232
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !232
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !232
  %permissions = load i64, ptr %field, align 8, !dbg !232
  %call = call i64 @List.len(i64 %permissions), !dbg !232
  %len = alloca i64, align 8, !dbg !232
  store i64 %call, ptr %len, align 8, !dbg !232
    #dbg_declare(ptr %len, !225, !DIExpression(), !233)
  %i = alloca i64, align 8, !dbg !234
  store i64 0, ptr %i, align 8, !dbg !234
    #dbg_declare(ptr %i, !226, !DIExpression(), !235)
  br label %while.cond, !dbg !236

while.cond:                                       ; preds = %merge59, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !236
  %lt = icmp slt i64 %i2, %call, !dbg !236
  %lt.i64 = zext i1 %lt to i64, !dbg !236
  %cond = trunc i64 %lt.i64 to i1, !dbg !236
  br i1 %cond, label %while.body, label %while.end, !dbg !236

while.body:                                       ; preds = %while.cond
  %checker3 = load ptr, ptr %checker, align 8, !dbg !237
  %v.i644 = ptrtoint ptr %checker3 to i64, !dbg !237
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !237
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !237
  %permissions7 = load i64, ptr %field6, align 8, !dbg !237
  %i8 = load i64, ptr %i, align 8, !dbg !237
  %idx = call i64 @List.__index(i64 %permissions7, i64 %i8), !dbg !237
  %perm = alloca i64, align 8, !dbg !237
  store i64 %idx, ptr %perm, align 8, !dbg !237
    #dbg_declare(ptr %perm, !227, !DIExpression(), !238)
  %s.ptr9 = inttoptr i64 %idx to ptr, !dbg !239
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 3, !dbg !239
  %trust_restriction = load i64, ptr %field10, align 8, !dbg !239
  %a.ptr = inttoptr i64 %trust_restriction to ptr, !dbg !239
  %call11 = call i64 @trust_restriction_rank(ptr %a.ptr), !dbg !239
  %max_rank = alloca i64, align 8, !dbg !239
  store i64 %call11, ptr %max_rank, align 8, !dbg !239
    #dbg_declare(ptr %max_rank, !228, !DIExpression(), !240)
  %s.ptr12 = inttoptr i64 %idx to ptr, !dbg !241
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !241
  %trust_restriction14 = load i64, ptr %field13, align 8, !dbg !241
  %a.ptr15 = inttoptr i64 %trust_restriction14 to ptr, !dbg !241
  %call16 = call ptr @trust_restriction_name(ptr %a.ptr15), !dbg !241
  %r.nat = ptrtoint ptr %call16 to i64, !dbg !241
  %max_name = alloca i64, align 8, !dbg !241
  store i64 %r.nat, ptr %max_name, align 8, !dbg !241
    #dbg_declare(ptr %max_name, !229, !DIExpression(), !242)
  %s.ptr17 = inttoptr i64 %idx to ptr, !dbg !241
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 2, !dbg !241
  %allowed = load i64, ptr %field18, align 8, !dbg !241
  %a.ptr19 = inttoptr i64 %allowed to ptr, !dbg !241
  %call20 = call i1 @capability_set_has(ptr %a.ptr19, i64 7), !dbg !241
  %p.nat = zext i1 %call20 to i64, !dbg !241
  %cond21 = trunc i64 %p.nat to i1, !dbg !241
  br i1 %cond21, label %then, label %else, !dbg !241

while.end:                                        ; preds = %while.cond
  ret void, !dbg !243

then:                                             ; preds = %while.body
  %lt22 = icmp slt i64 %call11, 3, !dbg !241
  %lt.i6423 = zext i1 %lt22 to i64, !dbg !241
  %cond24 = trunc i64 %lt.i6423 to i1, !dbg !241
  br i1 %cond24, label %then25, label %else26, !dbg !241

else:                                             ; preds = %while.body
  br label %merge, !dbg !244

merge:                                            ; preds = %else, %merge27
  %ifval49 = phi i64 [ %ifval, %merge27 ], [ 0, %else ], !dbg !244
  %s.ptr50 = inttoptr i64 %idx to ptr, !dbg !244
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 2, !dbg !244
  %allowed52 = load i64, ptr %field51, align 8, !dbg !244
  %a.ptr53 = inttoptr i64 %allowed52 to ptr, !dbg !244
  %call54 = call i1 @capability_set_has(ptr %a.ptr53, i64 10), !dbg !244
  %p.nat55 = zext i1 %call54 to i64, !dbg !244
  %cond56 = trunc i64 %p.nat55 to i1, !dbg !244
  br i1 %cond56, label %then57, label %else58, !dbg !244

then25:                                           ; preds = %then
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !244
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !244
  store i64 4, ptr %field28, align 8, !dbg !244
  %s.ptr29 = inttoptr i64 %idx to ptr, !dbg !244
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 0, !dbg !244
  %dep_name = load i64, ptr %field30, align 8, !dbg !244
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !244
  store i64 %dep_name, ptr %field31, align 8, !dbg !244
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !244
  store i64 0, ptr %field32, align 8, !dbg !244
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !244
  store i64 0, ptr %field33, align 8, !dbg !244
  %field34 = call i64 @DepPermission.__field_get_dep_name(i64 %idx), !dbg !244
  %istr = call ptr @__vela_i64_to_string(i64 %field34), !dbg !244
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !244
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !244
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !244
  %concat35 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !244
  %concat.i6436 = ptrtoint ptr %concat35 to i64, !dbg !244
  %concat37 = call ptr @__vela_string_concat(i64 %concat.i6436, i64 %r.nat), !dbg !244
  %concat.i6438 = ptrtoint ptr %concat37 to i64, !dbg !244
  %concat39 = call ptr @__vela_string_concat(i64 %concat.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !244
  %concat.i6440 = ptrtoint ptr %concat39 to i64, !dbg !244
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !244
  store i64 %concat.i6440, ptr %field41, align 8, !dbg !244
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !244
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64), ptr %field42, align 8, !dbg !244
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !244
  store i64 %r.nat, ptr %field43, align 8, !dbg !244
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !244
  %w = alloca i64, align 8, !dbg !244
  store i64 %struct.i64, ptr %w, align 8, !dbg !244
    #dbg_declare(ptr %w, !230, !DIExpression(), !245)
  %checker44 = load ptr, ptr %checker, align 8, !dbg !244
  %v.i6445 = ptrtoint ptr %checker44 to i64, !dbg !244
  %s.ptr46 = inttoptr i64 %v.i6445 to ptr, !dbg !244
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 1, !dbg !244
  %violations = load i64, ptr %field47, align 8, !dbg !244
  %call48 = call i64 @List.push(i64 %violations, i64 %struct.i64), !dbg !244
  br label %merge27, !dbg !244

else26:                                           ; preds = %then
  br label %merge27, !dbg !244

merge27:                                          ; preds = %else26, %then25
  %ifval = phi i64 [ %call48, %then25 ], [ 0, %else26 ], !dbg !244
  br label %merge, !dbg !244

then57:                                           ; preds = %merge
  %lt60 = icmp slt i64 %call11, 2, !dbg !244
  %lt.i6461 = zext i1 %lt60 to i64, !dbg !244
  %cond62 = trunc i64 %lt.i6461 to i1, !dbg !244
  br i1 %cond62, label %then63, label %else64, !dbg !244

else58:                                           ; preds = %merge
  br label %merge59, !dbg !246

merge59:                                          ; preds = %else58, %merge65
  %ifval97 = phi i64 [ %ifval96, %merge65 ], [ 0, %else58 ], !dbg !246
  %i98 = load i64, ptr %i, align 8, !dbg !243
  %add = add i64 %i98, 1, !dbg !243
  store i64 %add, ptr %i, align 8, !dbg !243
  br label %while.cond, !dbg !243

then63:                                           ; preds = %then57
  %struct66 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !246
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct66, i32 0, i32 0, !dbg !246
  store i64 1, ptr %field67, align 8, !dbg !246
  %s.ptr68 = inttoptr i64 %idx to ptr, !dbg !246
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 0, !dbg !246
  %dep_name70 = load i64, ptr %field69, align 8, !dbg !246
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct66, i32 0, i32 1, !dbg !246
  store i64 %dep_name70, ptr %field71, align 8, !dbg !246
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct66, i32 0, i32 2, !dbg !246
  store i64 0, ptr %field72, align 8, !dbg !246
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct66, i32 0, i32 3, !dbg !246
  store i64 0, ptr %field73, align 8, !dbg !246
  %field74 = call i64 @DepPermission.__field_get_dep_name(i64 %idx), !dbg !246
  %istr75 = call ptr @__vela_i64_to_string(i64 %field74), !dbg !246
  %istr.i6476 = ptrtoint ptr %istr75 to i64, !dbg !246
  %concat77 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64), i64 %istr.i6476), !dbg !246
  %concat.i6478 = ptrtoint ptr %concat77 to i64, !dbg !246
  %concat79 = call ptr @__vela_string_concat(i64 %concat.i6478, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !246
  %concat.i6480 = ptrtoint ptr %concat79 to i64, !dbg !246
  %concat81 = call ptr @__vela_string_concat(i64 %concat.i6480, i64 %r.nat), !dbg !246
  %concat.i6482 = ptrtoint ptr %concat81 to i64, !dbg !246
  %concat83 = call ptr @__vela_string_concat(i64 %concat.i6482, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !246
  %concat.i6484 = ptrtoint ptr %concat83 to i64, !dbg !246
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct66, i32 0, i32 4, !dbg !246
  store i64 %concat.i6484, ptr %field85, align 8, !dbg !246
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct66, i32 0, i32 5, !dbg !246
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64), ptr %field86, align 8, !dbg !246
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct66, i32 0, i32 6, !dbg !246
  store i64 %r.nat, ptr %field87, align 8, !dbg !246
  %struct.i6488 = ptrtoint ptr %struct66 to i64, !dbg !246
  %w89 = alloca i64, align 8, !dbg !246
  store i64 %struct.i6488, ptr %w89, align 8, !dbg !246
    #dbg_declare(ptr %w89, !231, !DIExpression(), !247)
  %checker90 = load ptr, ptr %checker, align 8, !dbg !246
  %v.i6491 = ptrtoint ptr %checker90 to i64, !dbg !246
  %s.ptr92 = inttoptr i64 %v.i6491 to ptr, !dbg !246
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr92, i32 0, i32 1, !dbg !246
  %violations94 = load i64, ptr %field93, align 8, !dbg !246
  %call95 = call i64 @List.push(i64 %violations94, i64 %struct.i6488), !dbg !246
  br label %merge65, !dbg !246

else64:                                           ; preds = %then57
  br label %merge65, !dbg !246

merge65:                                          ; preds = %else64, %then63
  %ifval96 = phi i64 [ %call95, %then63 ], [ 0, %else64 ], !dbg !246
  br label %merge59, !dbg !246
}

define i64 @dep_perm_checker_violation_count(ptr %0) !dbg !248 {
entry:
  %checker = alloca ptr, align 8, !dbg !243
  store ptr %0, ptr %checker, align 8, !dbg !243
  %checker1 = load ptr, ptr %checker, align 8, !dbg !249
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !249
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !249
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !249
  %violations = load i64, ptr %field, align 8, !dbg !249
  %call = call i64 @List.len(i64 %violations), !dbg !249
  ret i64 %call, !dbg !249
}

define i64 @dep_perm_checker_warning_count(ptr %0) !dbg !250 {
entry:
  %checker = alloca ptr, align 8, !dbg !249
  store ptr %0, ptr %checker, align 8, !dbg !249
  %checker1 = load ptr, ptr %checker, align 8, !dbg !251
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !251
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !251
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !251
  %warnings = load i64, ptr %field, align 8, !dbg !251
  %call = call i64 @List.len(i64 %warnings), !dbg !251
  ret i64 %call, !dbg !251
}

define i1 @dep_perm_checker_has_violations(ptr %0) !dbg !252 {
entry:
  %checker = alloca ptr, align 8, !dbg !251
  store ptr %0, ptr %checker, align 8, !dbg !251
  %checker1 = load ptr, ptr %checker, align 8, !dbg !251
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !251
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !251
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !251
  %violations = load i64, ptr %field, align 8, !dbg !251
  %call = call i64 @List.len(i64 %violations), !dbg !251
  %gt = icmp sgt i64 %call, 0, !dbg !251
  %gt.i64 = zext i1 %gt to i64, !dbg !251
  %cond = trunc i64 %gt.i64 to i1, !dbg !251
  br i1 %cond, label %then, label %else, !dbg !251

then:                                             ; preds = %entry
  ret i1 true, !dbg !253

else:                                             ; preds = %entry
  br label %merge, !dbg !253

merge:                                            ; preds = %else
  ret i1 false, !dbg !254
}

define ptr @dep_perm_checker_summary(ptr %0) !dbg !255 {
entry:
  %checker = alloca ptr, align 8, !dbg !254
  store ptr %0, ptr %checker, align 8, !dbg !254
  %checker1 = load ptr, ptr %checker, align 8, !dbg !260
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !260
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !260
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !260
  %violations = load i64, ptr %field, align 8, !dbg !260
  %call = call i64 @List.len(i64 %violations), !dbg !260
  %v_count = alloca i64, align 8, !dbg !260
  store i64 %call, ptr %v_count, align 8, !dbg !260
    #dbg_declare(ptr %v_count, !257, !DIExpression(), !261)
  %checker2 = load ptr, ptr %checker, align 8, !dbg !262
  %v.i643 = ptrtoint ptr %checker2 to i64, !dbg !262
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !262
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !262
  %warnings = load i64, ptr %field5, align 8, !dbg !262
  %call6 = call i64 @List.len(i64 %warnings), !dbg !262
  %w_count = alloca i64, align 8, !dbg !262
  store i64 %call6, ptr %w_count, align 8, !dbg !262
    #dbg_declare(ptr %w_count, !258, !DIExpression(), !263)
  %checker7 = load ptr, ptr %checker, align 8, !dbg !264
  %v.i648 = ptrtoint ptr %checker7 to i64, !dbg !264
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !264
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !264
  %permissions = load i64, ptr %field10, align 8, !dbg !264
  %call11 = call i64 @List.len(i64 %permissions), !dbg !264
  %p_count = alloca i64, align 8, !dbg !264
  store i64 %call11, ptr %p_count, align 8, !dbg !264
    #dbg_declare(ptr %p_count, !259, !DIExpression(), !265)
  %istr = call ptr @__vela_i64_to_string(i64 %call11), !dbg !266
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !266
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !266
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !266
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !266
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !266
  %istr14 = call ptr @__vela_i64_to_string(i64 %call), !dbg !266
  %istr.i6415 = ptrtoint ptr %istr14 to i64, !dbg !266
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6413, i64 %istr.i6415), !dbg !266
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !266
  %concat18 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !266
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !266
  %istr20 = call ptr @__vela_i64_to_string(i64 %call6), !dbg !266
  %istr.i6421 = ptrtoint ptr %istr20 to i64, !dbg !266
  %concat22 = call ptr @__vela_string_concat(i64 %concat.i6419, i64 %istr.i6421), !dbg !266
  %concat.i6423 = ptrtoint ptr %concat22 to i64, !dbg !266
  %concat24 = call ptr @__vela_string_concat(i64 %concat.i6423, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !266
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !266
  %ret.ptr = inttoptr i64 %concat.i6425 to ptr, !dbg !266
  ret ptr %ret.ptr, !dbg !266
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/dep_perms.vl", directory: ".")
!2 = distinct !DISubprogram(name: "capability_name", linkageName: "capability_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 84, column: 26, scope: !2)
!6 = !DILocation(line: 85, column: 25, scope: !2)
!7 = !DILocation(line: 86, column: 30, scope: !2)
!8 = !DILocation(line: 87, column: 31, scope: !2)
!9 = !DILocation(line: 88, column: 24, scope: !2)
!10 = !DILocation(line: 89, column: 29, scope: !2)
!11 = !DILocation(line: 90, column: 30, scope: !2)
!12 = !DILocation(line: 91, column: 25, scope: !2)
!13 = !DILocation(line: 92, column: 24, scope: !2)
!14 = !DILocation(line: 93, column: 27, scope: !2)
!15 = !DILocation(line: 94, column: 29, scope: !2)
!16 = !DILocation(line: 95, column: 29, scope: !2)
!17 = !DILocation(line: 96, column: 5, scope: !2)
!18 = distinct !DISubprogram(name: "capability_from_name", linkageName: "capability_from_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 100, column: 25, scope: !18)
!20 = !DILocation(line: 101, column: 24, scope: !18)
!21 = !DILocation(line: 102, column: 29, scope: !18)
!22 = !DILocation(line: 103, column: 30, scope: !18)
!23 = !DILocation(line: 104, column: 23, scope: !18)
!24 = !DILocation(line: 105, column: 28, scope: !18)
!25 = !DILocation(line: 106, column: 29, scope: !18)
!26 = !DILocation(line: 107, column: 24, scope: !18)
!27 = !DILocation(line: 108, column: 23, scope: !18)
!28 = !DILocation(line: 109, column: 26, scope: !18)
!29 = !DILocation(line: 110, column: 28, scope: !18)
!30 = !DILocation(line: 111, column: 28, scope: !18)
!31 = !DILocation(line: 112, column: 5, scope: !18)
!32 = distinct !DISubprogram(name: "trust_restriction_rank", linkageName: "trust_restriction_rank", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = !DILocation(line: 120, column: 35, scope: !32)
!34 = !DILocation(line: 117, column: 36, scope: !32)
!35 = !DILocation(line: 118, column: 40, scope: !32)
!36 = !DILocation(line: 119, column: 39, scope: !32)
!37 = distinct !DISubprogram(name: "trust_restriction_name", linkageName: "trust_restriction_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!38 = !DILocation(line: 129, column: 35, scope: !37)
!39 = !DILocation(line: 126, column: 36, scope: !37)
!40 = !DILocation(line: 127, column: 40, scope: !37)
!41 = !DILocation(line: 128, column: 39, scope: !37)
!42 = distinct !DISubprogram(name: "trust_restriction_from_rank", linkageName: "trust_restriction_from_rank", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 134, column: 20, scope: !42)
!44 = !DILocation(line: 135, column: 20, scope: !42)
!45 = !DILocation(line: 136, column: 20, scope: !42)
!46 = !DILocation(line: 137, column: 5, scope: !42)
!47 = distinct !DISubprogram(name: "dep_violation_kind_name", linkageName: "dep_violation_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!48 = !DILocation(line: 147, column: 55, scope: !47)
!49 = !DILocation(line: 142, column: 52, scope: !47)
!50 = !DILocation(line: 143, column: 49, scope: !47)
!51 = !DILocation(line: 144, column: 56, scope: !47)
!52 = !DILocation(line: 145, column: 56, scope: !47)
!53 = !DILocation(line: 146, column: 52, scope: !47)
!54 = distinct !DISubprogram(name: "capability_set_new", linkageName: "capability_set_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!55 = !DILocation(line: 152, column: 5, scope: !54)
!56 = distinct !DISubprogram(name: "capability_set_add", linkageName: "capability_set_add", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!57 = !DILocation(line: 160, column: 9, scope: !56)
!58 = !DILocation(line: 163, column: 15, scope: !56)
!59 = distinct !DISubprogram(name: "capability_set_has", linkageName: "capability_set_has", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !60)
!60 = !{!61, !63}
!61 = !DILocalVariable(name: "len", scope: !59, file: !1, line: 167, type: !62)
!62 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!63 = !DILocalVariable(name: "i", scope: !59, file: !1, line: 168, type: !62)
!64 = !DILocation(line: 167, column: 5, scope: !59)
!65 = !DILocation(line: 167, scope: !59)
!66 = !DILocation(line: 168, column: 5, scope: !59)
!67 = !DILocation(line: 168, scope: !59)
!68 = !DILocation(line: 169, column: 5, scope: !59)
!69 = !DILocation(line: 175, column: 5, scope: !59)
!70 = !DILocation(line: 171, column: 13, scope: !59)
!71 = !DILocation(line: 173, column: 11, scope: !59)
!72 = distinct !DISubprogram(name: "capability_set_is_empty", linkageName: "capability_set_is_empty", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!73 = !DILocation(line: 180, column: 9, scope: !72)
!74 = !DILocation(line: 182, column: 5, scope: !72)
!75 = distinct !DISubprogram(name: "capability_implies", linkageName: "capability_implies", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!76 = !DILocation(line: 188, column: 34, scope: !75)
!77 = !DILocation(line: 191, column: 41, scope: !75)
!78 = !DILocation(line: 190, column: 40, scope: !75)
!79 = !DILocation(line: 195, column: 40, scope: !75)
!80 = !DILocation(line: 197, column: 5, scope: !75)
!81 = !DILocation(line: 194, column: 39, scope: !75)
!82 = distinct !DISubprogram(name: "capability_set_allows", linkageName: "capability_set_allows", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !83)
!83 = !{!84, !85}
!84 = !DILocalVariable(name: "len", scope: !82, file: !1, line: 202, type: !62)
!85 = !DILocalVariable(name: "i", scope: !82, file: !1, line: 203, type: !62)
!86 = !DILocation(line: 201, column: 39, scope: !82)
!87 = !DILocation(line: 202, column: 5, scope: !82)
!88 = !DILocation(line: 202, scope: !82)
!89 = !DILocation(line: 203, column: 5, scope: !82)
!90 = !DILocation(line: 203, scope: !82)
!91 = !DILocation(line: 204, column: 5, scope: !82)
!92 = !DILocation(line: 210, column: 5, scope: !82)
!93 = !DILocation(line: 206, column: 13, scope: !82)
!94 = !DILocation(line: 208, column: 11, scope: !82)
!95 = distinct !DISubprogram(name: "format_allowed_caps", linkageName: "format_allowed_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !96)
!96 = !{!97, !98}
!97 = !DILocalVariable(name: "result", scope: !95, file: !1, line: 215, type: !62)
!98 = !DILocalVariable(name: "i", scope: !95, file: !1, line: 216, type: !62)
!99 = !DILocation(line: 214, column: 25, scope: !95)
!100 = !DILocation(line: 215, column: 5, scope: !95)
!101 = !DILocation(line: 215, scope: !95)
!102 = !DILocation(line: 216, column: 5, scope: !95)
!103 = !DILocation(line: 216, scope: !95)
!104 = !DILocation(line: 217, column: 5, scope: !95)
!105 = !DILocation(line: 222, column: 5, scope: !95)
!106 = !DILocation(line: 218, column: 28, scope: !95)
!107 = !DILocation(line: 219, column: 23, scope: !95)
!108 = !DILocation(line: 220, column: 11, scope: !95)
!109 = distinct !DISubprogram(name: "dep_perm_checker_new", linkageName: "dep_perm_checker_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!110 = !DILocation(line: 226, column: 5, scope: !109)
!111 = distinct !DISubprogram(name: "dep_perm_checker_register", linkageName: "dep_perm_checker_register", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !112)
!112 = !{!113}
!113 = !DILocalVariable(name: "perm", scope: !111, file: !1, line: 236, type: !62)
!114 = !DILocation(line: 236, column: 5, scope: !111)
!115 = !DILocation(line: 236, scope: !111)
!116 = distinct !DISubprogram(name: "dep_perm_checker_enter_dep", linkageName: "dep_perm_checker_enter_dep", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!117 = !DILocation(line: 247, column: 25, scope: !116)
!118 = !DILocation(line: 248, column: 29, scope: !116)
!119 = distinct !DISubprogram(name: "dep_perm_checker_exit_dep", linkageName: "dep_perm_checker_exit_dep", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!120 = !DILocation(line: 252, column: 25, scope: !119)
!121 = !DILocation(line: 253, column: 29, scope: !119)
!122 = distinct !DISubprogram(name: "dep_perm_checker_get_dep_permission", linkageName: "dep_perm_checker_get_dep_permission", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !123)
!123 = !{!124, !125, !126}
!124 = !DILocalVariable(name: "len", scope: !122, file: !1, line: 257, type: !62)
!125 = !DILocalVariable(name: "i", scope: !122, file: !1, line: 258, type: !62)
!126 = !DILocalVariable(name: "perm", scope: !122, file: !1, line: 260, type: !62)
!127 = !DILocation(line: 257, column: 5, scope: !122)
!128 = !DILocation(line: 257, scope: !122)
!129 = !DILocation(line: 258, column: 5, scope: !122)
!130 = !DILocation(line: 258, scope: !122)
!131 = !DILocation(line: 259, column: 5, scope: !122)
!132 = !DILocation(line: 260, column: 9, scope: !122)
!133 = !DILocation(line: 260, scope: !122)
!134 = !DILocation(line: 266, column: 5, scope: !122)
!135 = !DILocation(line: 262, column: 13, scope: !122)
!136 = !DILocation(line: 264, column: 11, scope: !122)
!137 = distinct !DISubprogram(name: "find_current_perm", linkageName: "find_current_perm", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!138 = !DILocation(line: 277, column: 9, scope: !137)
!139 = !DILocation(line: 285, column: 5, scope: !137)
!140 = distinct !DISubprogram(name: "dep_perm_checker_check_capability", linkageName: "dep_perm_checker_check_capability", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !141)
!141 = !{!142, !143, !144, !145, !146}
!142 = !DILocalVariable(name: "perm", scope: !140, file: !1, line: 290, type: !62)
!143 = !DILocalVariable(name: "cap_name", scope: !140, file: !1, line: 291, type: !62)
!144 = !DILocalVariable(name: "v", scope: !140, file: !1, line: 293, type: !62)
!145 = !DILocalVariable(name: "allowed_str", scope: !140, file: !1, line: 306, type: !62)
!146 = !DILocalVariable(name: "v", scope: !140, file: !1, line: 307, type: !62)
!147 = !DILocation(line: 289, column: 38, scope: !140)
!148 = !DILocation(line: 290, column: 5, scope: !140)
!149 = !DILocation(line: 290, scope: !140)
!150 = !DILocation(line: 291, column: 5, scope: !140)
!151 = !DILocation(line: 291, scope: !140)
!152 = !DILocation(line: 293, column: 9, scope: !140)
!153 = !DILocation(line: 293, scope: !140)
!154 = !DILocation(line: 303, column: 9, scope: !140)
!155 = !DILocation(line: 306, column: 9, scope: !140)
!156 = !DILocation(line: 306, scope: !140)
!157 = !DILocation(line: 307, column: 9, scope: !140)
!158 = !DILocation(line: 307, scope: !140)
!159 = distinct !DISubprogram(name: "dep_perm_checker_check_trust", linkageName: "dep_perm_checker_check_trust", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !160)
!160 = !{!161, !162, !163, !164, !165, !166, !167}
!161 = !DILocalVariable(name: "perm", scope: !159, file: !1, line: 323, type: !62)
!162 = !DILocalVariable(name: "max_rank", scope: !159, file: !1, line: 324, type: !62)
!163 = !DILocalVariable(name: "max_name", scope: !159, file: !1, line: 326, type: !62)
!164 = !DILocalVariable(name: "req_tr", scope: !159, file: !1, line: 327, type: !62)
!165 = !DILocalVariable(name: "req_name", scope: !159, file: !1, line: 328, type: !62)
!166 = !DILocalVariable(name: "v", scope: !159, file: !1, line: 329, type: !62)
!167 = !DILocalVariable(name: "v2", scope: !159, file: !1, line: 343, type: !62)
!168 = !DILocation(line: 322, column: 38, scope: !159)
!169 = !DILocation(line: 323, column: 5, scope: !159)
!170 = !DILocation(line: 323, scope: !159)
!171 = !DILocation(line: 324, column: 5, scope: !159)
!172 = !DILocation(line: 324, scope: !159)
!173 = !DILocation(line: 326, column: 9, scope: !159)
!174 = !DILocation(line: 326, scope: !159)
!175 = !DILocation(line: 327, column: 9, scope: !159)
!176 = !DILocation(line: 327, scope: !159)
!177 = !DILocation(line: 328, column: 9, scope: !159)
!178 = !DILocation(line: 328, scope: !159)
!179 = !DILocation(line: 329, column: 9, scope: !159)
!180 = !DILocation(line: 329, scope: !159)
!181 = !DILocation(line: 343, column: 17, scope: !159)
!182 = !DILocation(line: 343, scope: !159)
!183 = distinct !DISubprogram(name: "dep_perm_checker_check_effect", linkageName: "dep_perm_checker_check_effect", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !184)
!184 = !{!185}
!185 = !DILocalVariable(name: "cap", scope: !183, file: !1, line: 360, type: !62)
!186 = !DILocation(line: 359, column: 38, scope: !183)
!187 = !DILocation(line: 360, column: 5, scope: !183)
!188 = !DILocation(line: 360, scope: !183)
!189 = !DILocation(line: 361, column: 26, scope: !183)
!190 = distinct !DISubprogram(name: "effect_to_capability", linkageName: "effect_to_capability", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!191 = !DILocation(line: 373, column: 30, scope: !190)
!192 = !DILocation(line: 374, column: 31, scope: !190)
!193 = !DILocation(line: 375, column: 30, scope: !190)
!194 = !DILocation(line: 376, column: 35, scope: !190)
!195 = !DILocation(line: 377, column: 36, scope: !190)
!196 = !DILocation(line: 378, column: 31, scope: !190)
!197 = !DILocation(line: 379, column: 33, scope: !190)
!198 = !DILocation(line: 380, column: 35, scope: !190)
!199 = !DILocation(line: 381, column: 35, scope: !190)
!200 = !DILocation(line: 382, column: 36, scope: !190)
!201 = !DILocation(line: 383, column: 37, scope: !190)
!202 = !DILocation(line: 384, column: 5, scope: !190)
!203 = distinct !DISubprogram(name: "dep_perm_checker_check_import", linkageName: "dep_perm_checker_check_import", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !204)
!204 = !{!205}
!205 = !DILocalVariable(name: "cap", scope: !203, file: !1, line: 389, type: !62)
!206 = !DILocation(line: 388, column: 38, scope: !203)
!207 = !DILocation(line: 389, column: 5, scope: !203)
!208 = !DILocation(line: 389, scope: !203)
!209 = !DILocation(line: 390, column: 26, scope: !203)
!210 = distinct !DISubprogram(name: "module_to_capability", linkageName: "module_to_capability", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!211 = !DILocation(line: 395, column: 40, scope: !210)
!212 = !DILocation(line: 396, column: 41, scope: !210)
!213 = !DILocation(line: 397, column: 39, scope: !210)
!214 = !DILocation(line: 398, column: 40, scope: !210)
!215 = !DILocation(line: 399, column: 35, scope: !210)
!216 = !DILocation(line: 400, column: 34, scope: !210)
!217 = !DILocation(line: 401, column: 34, scope: !210)
!218 = !DILocation(line: 402, column: 35, scope: !210)
!219 = !DILocation(line: 403, column: 39, scope: !210)
!220 = !DILocation(line: 404, column: 37, scope: !210)
!221 = !DILocation(line: 405, column: 39, scope: !210)
!222 = !DILocation(line: 406, column: 5, scope: !210)
!223 = distinct !DISubprogram(name: "dep_perm_checker_validate", linkageName: "dep_perm_checker_validate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !224)
!224 = !{!225, !226, !227, !228, !229, !230, !231}
!225 = !DILocalVariable(name: "len", scope: !223, file: !1, line: 410, type: !62)
!226 = !DILocalVariable(name: "i", scope: !223, file: !1, line: 411, type: !62)
!227 = !DILocalVariable(name: "perm", scope: !223, file: !1, line: 413, type: !62)
!228 = !DILocalVariable(name: "max_rank", scope: !223, file: !1, line: 414, type: !62)
!229 = !DILocalVariable(name: "max_name", scope: !223, file: !1, line: 415, type: !62)
!230 = !DILocalVariable(name: "w", scope: !223, file: !1, line: 418, type: !62)
!231 = !DILocalVariable(name: "w", scope: !223, file: !1, line: 431, type: !62)
!232 = !DILocation(line: 410, column: 5, scope: !223)
!233 = !DILocation(line: 410, scope: !223)
!234 = !DILocation(line: 411, column: 5, scope: !223)
!235 = !DILocation(line: 411, scope: !223)
!236 = !DILocation(line: 412, column: 5, scope: !223)
!237 = !DILocation(line: 413, column: 9, scope: !223)
!238 = !DILocation(line: 413, scope: !223)
!239 = !DILocation(line: 414, column: 9, scope: !223)
!240 = !DILocation(line: 414, scope: !223)
!241 = !DILocation(line: 415, column: 9, scope: !223)
!242 = !DILocation(line: 415, scope: !223)
!243 = !DILocation(line: 442, column: 11, scope: !223)
!244 = !DILocation(line: 418, column: 17, scope: !223)
!245 = !DILocation(line: 418, scope: !223)
!246 = !DILocation(line: 431, column: 17, scope: !223)
!247 = !DILocation(line: 431, scope: !223)
!248 = distinct !DISubprogram(name: "dep_perm_checker_violation_count", linkageName: "dep_perm_checker_violation_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!249 = !DILocation(line: 447, column: 5, scope: !248)
!250 = distinct !DISubprogram(name: "dep_perm_checker_warning_count", linkageName: "dep_perm_checker_warning_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!251 = !DILocation(line: 451, column: 5, scope: !250)
!252 = distinct !DISubprogram(name: "dep_perm_checker_has_violations", linkageName: "dep_perm_checker_has_violations", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!253 = !DILocation(line: 455, column: 39, scope: !252)
!254 = !DILocation(line: 456, column: 5, scope: !252)
!255 = distinct !DISubprogram(name: "dep_perm_checker_summary", linkageName: "dep_perm_checker_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !256)
!256 = !{!257, !258, !259}
!257 = !DILocalVariable(name: "v_count", scope: !255, file: !1, line: 460, type: !62)
!258 = !DILocalVariable(name: "w_count", scope: !255, file: !1, line: 461, type: !62)
!259 = !DILocalVariable(name: "p_count", scope: !255, file: !1, line: 462, type: !62)
!260 = !DILocation(line: 460, column: 5, scope: !255)
!261 = !DILocation(line: 460, scope: !255)
!262 = !DILocation(line: 461, column: 5, scope: !255)
!263 = !DILocation(line: 461, scope: !255)
!264 = !DILocation(line: 462, column: 5, scope: !255)
!265 = !DILocation(line: 462, scope: !255)
!266 = !DILocation(line: 463, column: 5, scope: !255)
