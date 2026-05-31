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
@.vstr.38 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.39 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.40 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.41 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.42 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.43 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"pure dependency '\00" }>
@.vstr.44 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"' cannot use capability '\00" }>
@.vstr.45 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.46 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"none\00" }>
@.vstr.47 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"dependency '\00" }>
@.vstr.48 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"' uses '\00" }>
@.vstr.49 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"' but only allowed: \00" }>
@.vstr.50 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"dependency '\00" }>
@.vstr.51 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"' requires trust '\00" }>
@.vstr.52 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"' but max allowed is '\00" }>
@.vstr.53 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.54 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"dependency '\00" }>
@.vstr.55 = internal constant <{ i64, [49 x i8] }> <{ i64 48, [49 x i8] c"' uses FFI but 'ffi' not in allowed capabilities\00" }>
@.vstr.56 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ffi\00" }>
@.vstr.57 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"io\00" }>
@.vstr.58 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"net\00" }>
@.vstr.59 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fs\00" }>
@.vstr.60 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"fs.read\00" }>
@.vstr.61 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"fs.write\00" }>
@.vstr.62 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ffi\00" }>
@.vstr.63 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"alloc\00" }>
@.vstr.64 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"syscall\00" }>
@.vstr.65 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"process\00" }>
@.vstr.66 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"net.read\00" }>
@.vstr.67 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"net.write\00" }>
@.vstr.68 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"std.net.read\00" }>
@.vstr.69 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"std.net.write\00" }>
@.vstr.70 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"std.fs.read\00" }>
@.vstr.71 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"std.fs.write\00" }>
@.vstr.72 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"std.net\00" }>
@.vstr.73 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"std.fs\00" }>
@.vstr.74 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"std.io\00" }>
@.vstr.75 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"std.ffi\00" }>
@.vstr.76 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"std.process\00" }>
@.vstr.77 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"std.alloc\00" }>
@.vstr.78 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"std.syscall\00" }>
@.vstr.79 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"dependency '\00" }>
@.vstr.80 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"' has ffi capability but trust restricted to '\00" }>
@.vstr.81 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.82 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ffi\00" }>
@.vstr.83 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"dependency '\00" }>
@.vstr.84 = internal constant <{ i64, [51 x i8] }> <{ i64 50, [51 x i8] c"' has syscall capability but trust restricted to '\00" }>
@.vstr.85 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.86 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"syscall\00" }>
@.vstr.87 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"DepPermChecker(deps=\00" }>
@.vstr.88 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c", violations=\00" }>
@.vstr.89 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c", warnings=\00" }>
@.vstr.90 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>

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

define i64 @CapabilitySet.__field_get_capabilities(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %capabilities = load i64, ptr %f.ptr, align 8
  ret i64 %capabilities
}

define i64 @CapabilitySet.__field_set_capabilities(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CapabilitySet.__field_get_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %count = load i64, ptr %f.ptr, align 8
  ret i64 %count
}

define i64 @CapabilitySet.__field_set_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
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

define i64 @DepPermission.__field_get_dep_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %dep_name = load i64, ptr %f.ptr, align 8
  ret i64 %dep_name
}

define i64 @DepPermission.__field_set_dep_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DepPermission.__field_get_dep_version(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %dep_version = load i64, ptr %f.ptr, align 8
  ret i64 %dep_version
}

define i64 @DepPermission.__field_set_dep_version(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DepPermission.__field_get_allowed(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %allowed = load i64, ptr %f.ptr, align 8
  ret i64 %allowed
}

define i64 @DepPermission.__field_set_allowed(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DepPermission.__field_get_trust_restriction(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %trust_restriction = load i64, ptr %f.ptr, align 8
  ret i64 %trust_restriction
}

define i64 @DepPermission.__field_set_trust_restriction(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DepPermission.__field_get_is_pure(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %is_pure = load i64, ptr %f.ptr, align 8
  ret i64 %is_pure
}

define i64 @DepPermission.__field_set_is_pure(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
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

define i64 @DepViolation.__field_get_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @DepViolation.__field_set_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DepViolation.__field_get_dep_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %dep_name = load i64, ptr %f.ptr, align 8
  ret i64 %dep_name
}

define i64 @DepViolation.__field_set_dep_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DepViolation.__field_get_source_line(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %source_line = load i64, ptr %f.ptr, align 8
  ret i64 %source_line
}

define i64 @DepViolation.__field_set_source_line(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DepViolation.__field_get_source_col(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %source_col = load i64, ptr %f.ptr, align 8
  ret i64 %source_col
}

define i64 @DepViolation.__field_set_source_col(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DepViolation.__field_get_message(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %message = load i64, ptr %f.ptr, align 8
  ret i64 %message
}

define i64 @DepViolation.__field_set_message(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DepViolation.__field_get_capability_needed(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %capability_needed = load i64, ptr %f.ptr, align 8
  ret i64 %capability_needed
}

define i64 @DepViolation.__field_set_capability_needed(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DepViolation.__field_get_capability_allowed(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %capability_allowed = load i64, ptr %f.ptr, align 8
  ret i64 %capability_allowed
}

define i64 @DepViolation.__field_set_capability_allowed(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DepPermChecker.__field_get_permissions(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %permissions = load i64, ptr %f.ptr, align 8
  ret i64 %permissions
}

define i64 @DepPermChecker.__field_set_permissions(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DepPermChecker.__field_get_violations(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %violations = load i64, ptr %f.ptr, align 8
  ret i64 %violations
}

define i64 @DepPermChecker.__field_set_violations(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DepPermChecker.__field_get_warnings(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %warnings = load i64, ptr %f.ptr, align 8
  ret i64 %warnings
}

define i64 @DepPermChecker.__field_set_warnings(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DepPermChecker.__field_get_current_dep(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %current_dep = load i64, ptr %f.ptr, align 8
  ret i64 %current_dep
}

define i64 @DepPermChecker.__field_set_current_dep(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DepPermChecker.__field_get_has_current_dep(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %has_current_dep = load i64, ptr %f.ptr, align 8
  ret i64 %has_current_dep
}

define i64 @DepPermChecker.__field_set_has_current_dep(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @capability_name(i64 %0) !dbg !2 {
entry:
  %cap = alloca i64, align 8
  store i64 %0, ptr %cap, align 8
  %cap1 = load i64, ptr %cap, align 8, !tbaa !5
  %eq = icmp eq i64 %cap1, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !9

else:                                             ; preds = %entry
  br label %merge, !dbg !9

merge:                                            ; preds = %else
  %cap2 = load i64, ptr %cap, align 8, !dbg !9, !tbaa !5
  %eq3 = icmp eq i64 %cap2, 1, !dbg !9
  %eq.i644 = zext i1 %eq3 to i64, !dbg !9
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !9
  br i1 %cond5, label %then6, label %else7, !dbg !9

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !10

else7:                                            ; preds = %merge
  br label %merge8, !dbg !10

merge8:                                           ; preds = %else7
  %cap9 = load i64, ptr %cap, align 8, !dbg !10, !tbaa !5
  %eq10 = icmp eq i64 %cap9, 2, !dbg !10
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !10
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !10
  br i1 %cond12, label %then13, label %else14, !dbg !10

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !11

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !11

merge15:                                          ; preds = %else14
  %cap16 = load i64, ptr %cap, align 8, !dbg !11, !tbaa !5
  %eq17 = icmp eq i64 %cap16, 3, !dbg !11
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !11
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !11
  br i1 %cond19, label %then20, label %else21, !dbg !11

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !12

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !12

merge22:                                          ; preds = %else21
  %cap23 = load i64, ptr %cap, align 8, !dbg !12, !tbaa !5
  %eq24 = icmp eq i64 %cap23, 4, !dbg !12
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !12
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !12
  br i1 %cond26, label %then27, label %else28, !dbg !12

then27:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !13

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !13

merge29:                                          ; preds = %else28
  %cap30 = load i64, ptr %cap, align 8, !dbg !13, !tbaa !5
  %eq31 = icmp eq i64 %cap30, 5, !dbg !13
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !13
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !13
  br i1 %cond33, label %then34, label %else35, !dbg !13

then34:                                           ; preds = %merge29
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !14

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !14

merge36:                                          ; preds = %else35
  %cap37 = load i64, ptr %cap, align 8, !dbg !14, !tbaa !5
  %eq38 = icmp eq i64 %cap37, 6, !dbg !14
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !14
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !14
  br i1 %cond40, label %then41, label %else42, !dbg !14

then41:                                           ; preds = %merge36
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !15

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !15

merge43:                                          ; preds = %else42
  %cap44 = load i64, ptr %cap, align 8, !dbg !15, !tbaa !5
  %eq45 = icmp eq i64 %cap44, 7, !dbg !15
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !15
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !15
  br i1 %cond47, label %then48, label %else49, !dbg !15

then48:                                           ; preds = %merge43
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !16

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !16

merge50:                                          ; preds = %else49
  %cap51 = load i64, ptr %cap, align 8, !dbg !16, !tbaa !5
  %eq52 = icmp eq i64 %cap51, 8, !dbg !16
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !16
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !16
  br i1 %cond54, label %then55, label %else56, !dbg !16

then55:                                           ; preds = %merge50
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !17

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !17

merge57:                                          ; preds = %else56
  %cap58 = load i64, ptr %cap, align 8, !dbg !17, !tbaa !5
  %eq59 = icmp eq i64 %cap58, 9, !dbg !17
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !17
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !17
  br i1 %cond61, label %then62, label %else63, !dbg !17

then62:                                           ; preds = %merge57
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !18

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !18

merge64:                                          ; preds = %else63
  %cap65 = load i64, ptr %cap, align 8, !dbg !18, !tbaa !5
  %eq66 = icmp eq i64 %cap65, 10, !dbg !18
  %eq.i6467 = zext i1 %eq66 to i64, !dbg !18
  %cond68 = trunc i64 %eq.i6467 to i1, !dbg !18
  br i1 %cond68, label %then69, label %else70, !dbg !18

then69:                                           ; preds = %merge64
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !19

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !19

merge71:                                          ; preds = %else70
  %cap72 = load i64, ptr %cap, align 8, !dbg !19, !tbaa !5
  %eq73 = icmp eq i64 %cap72, 11, !dbg !19
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !19
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !19
  br i1 %cond75, label %then76, label %else77, !dbg !19

then76:                                           ; preds = %merge71
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !20

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !20

merge78:                                          ; preds = %else77
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !21
}

define i64 @capability_from_name(i64 %0) !dbg !22 {
entry:
  %name = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %name, align 8, !dbg !21
  %name1 = load i64, ptr %name, align 8, !dbg !21, !tbaa !5
  %streq = call i64 @str_eq(i64 %name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !21
  %cond = trunc i64 %streq to i1, !dbg !21
  br i1 %cond, label %then, label %else, !dbg !21

then:                                             ; preds = %entry
  ret i64 0, !dbg !23

else:                                             ; preds = %entry
  br label %merge, !dbg !23

merge:                                            ; preds = %else
  %name2 = load i64, ptr %name, align 8, !dbg !23, !tbaa !5
  %streq3 = call i64 @str_eq(i64 %name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !23
  %cond4 = trunc i64 %streq3 to i1, !dbg !23
  br i1 %cond4, label %then5, label %else6, !dbg !23

then5:                                            ; preds = %merge
  ret i64 1, !dbg !24

else6:                                            ; preds = %merge
  br label %merge7, !dbg !24

merge7:                                           ; preds = %else6
  %name8 = load i64, ptr %name, align 8, !dbg !24, !tbaa !5
  %streq9 = call i64 @str_eq(i64 %name8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !24
  %cond10 = trunc i64 %streq9 to i1, !dbg !24
  br i1 %cond10, label %then11, label %else12, !dbg !24

then11:                                           ; preds = %merge7
  ret i64 2, !dbg !25

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !25

merge13:                                          ; preds = %else12
  %name14 = load i64, ptr %name, align 8, !dbg !25, !tbaa !5
  %streq15 = call i64 @str_eq(i64 %name14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !25
  %cond16 = trunc i64 %streq15 to i1, !dbg !25
  br i1 %cond16, label %then17, label %else18, !dbg !25

then17:                                           ; preds = %merge13
  ret i64 3, !dbg !26

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !26

merge19:                                          ; preds = %else18
  %name20 = load i64, ptr %name, align 8, !dbg !26, !tbaa !5
  %streq21 = call i64 @str_eq(i64 %name20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !26
  %cond22 = trunc i64 %streq21 to i1, !dbg !26
  br i1 %cond22, label %then23, label %else24, !dbg !26

then23:                                           ; preds = %merge19
  ret i64 4, !dbg !27

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !27

merge25:                                          ; preds = %else24
  %name26 = load i64, ptr %name, align 8, !dbg !27, !tbaa !5
  %streq27 = call i64 @str_eq(i64 %name26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !27
  %cond28 = trunc i64 %streq27 to i1, !dbg !27
  br i1 %cond28, label %then29, label %else30, !dbg !27

then29:                                           ; preds = %merge25
  ret i64 5, !dbg !28

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !28

merge31:                                          ; preds = %else30
  %name32 = load i64, ptr %name, align 8, !dbg !28, !tbaa !5
  %streq33 = call i64 @str_eq(i64 %name32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !28
  %cond34 = trunc i64 %streq33 to i1, !dbg !28
  br i1 %cond34, label %then35, label %else36, !dbg !28

then35:                                           ; preds = %merge31
  ret i64 6, !dbg !29

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !29

merge37:                                          ; preds = %else36
  %name38 = load i64, ptr %name, align 8, !dbg !29, !tbaa !5
  %streq39 = call i64 @str_eq(i64 %name38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !29
  %cond40 = trunc i64 %streq39 to i1, !dbg !29
  br i1 %cond40, label %then41, label %else42, !dbg !29

then41:                                           ; preds = %merge37
  ret i64 7, !dbg !30

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !30

merge43:                                          ; preds = %else42
  %name44 = load i64, ptr %name, align 8, !dbg !30, !tbaa !5
  %streq45 = call i64 @str_eq(i64 %name44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !30
  %cond46 = trunc i64 %streq45 to i1, !dbg !30
  br i1 %cond46, label %then47, label %else48, !dbg !30

then47:                                           ; preds = %merge43
  ret i64 8, !dbg !31

else48:                                           ; preds = %merge43
  br label %merge49, !dbg !31

merge49:                                          ; preds = %else48
  %name50 = load i64, ptr %name, align 8, !dbg !31, !tbaa !5
  %streq51 = call i64 @str_eq(i64 %name50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !31
  %cond52 = trunc i64 %streq51 to i1, !dbg !31
  br i1 %cond52, label %then53, label %else54, !dbg !31

then53:                                           ; preds = %merge49
  ret i64 9, !dbg !32

else54:                                           ; preds = %merge49
  br label %merge55, !dbg !32

merge55:                                          ; preds = %else54
  %name56 = load i64, ptr %name, align 8, !dbg !32, !tbaa !5
  %streq57 = call i64 @str_eq(i64 %name56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !32
  %cond58 = trunc i64 %streq57 to i1, !dbg !32
  br i1 %cond58, label %then59, label %else60, !dbg !32

then59:                                           ; preds = %merge55
  ret i64 10, !dbg !33

else60:                                           ; preds = %merge55
  br label %merge61, !dbg !33

merge61:                                          ; preds = %else60
  %name62 = load i64, ptr %name, align 8, !dbg !33, !tbaa !5
  %streq63 = call i64 @str_eq(i64 %name62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !33
  %cond64 = trunc i64 %streq63 to i1, !dbg !33
  br i1 %cond64, label %then65, label %else66, !dbg !33

then65:                                           ; preds = %merge61
  ret i64 11, !dbg !34

else66:                                           ; preds = %merge61
  br label %merge67, !dbg !34

merge67:                                          ; preds = %else66
  ret i64 0, !dbg !35
}

declare i64 @str_eq(i64, i64)

define internal i64 @trust_restriction_rank(i64 %0) !dbg !36 {
entry:
  %tr = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %tr, align 8, !dbg !35
  %tr1 = load i64, ptr %tr, align 8, !dbg !35, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !35
  store i64 0, ptr %match.res, align 8, !dbg !35
  %tag = and i64 %tr1, 255, !dbg !35
  %match.cmp = icmp eq i64 %tag, 0, !dbg !35
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !35

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !37
  ret i64 %match.val, !dbg !37

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !38

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !38
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !38

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !39

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !39
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !39

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !40

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !40
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !40

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !37
}

define i64 @trust_restriction_name(i64 %0) !dbg !41 {
entry:
  %tr = alloca i64, align 8, !dbg !37
  store i64 %0, ptr %tr, align 8, !dbg !37
  %tr1 = load i64, ptr %tr, align 8, !dbg !37, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !37
  store i64 0, ptr %match.res, align 8, !dbg !37
  %tag = and i64 %tr1, 255, !dbg !37
  %match.cmp = icmp eq i64 %tag, 0, !dbg !37
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !37

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !42
  ret i64 %match.val, !dbg !42

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), !dbg !43

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !43
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !43

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), !dbg !44

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !44
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !44

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), !dbg !45

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !45
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !45

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), !dbg !42
}

define internal i64 @trust_restriction_from_rank(i64 %0) !dbg !46 {
entry:
  %rank = alloca i64, align 8, !dbg !42
  store i64 %0, ptr %rank, align 8, !dbg !42
  %rank1 = load i64, ptr %rank, align 8, !dbg !42, !tbaa !5
  %eq = icmp eq i64 %rank1, 1, !dbg !42
  %eq.i64 = zext i1 %eq to i64, !dbg !42
  %cond = trunc i64 %eq.i64 to i1, !dbg !42
  br i1 %cond, label %then, label %else, !dbg !42

then:                                             ; preds = %entry
  ret i64 1, !dbg !47

else:                                             ; preds = %entry
  br label %merge, !dbg !47

merge:                                            ; preds = %else
  %rank2 = load i64, ptr %rank, align 8, !dbg !47, !tbaa !5
  %eq3 = icmp eq i64 %rank2, 2, !dbg !47
  %eq.i644 = zext i1 %eq3 to i64, !dbg !47
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !47
  br i1 %cond5, label %then6, label %else7, !dbg !47

then6:                                            ; preds = %merge
  ret i64 2, !dbg !48

else7:                                            ; preds = %merge
  br label %merge8, !dbg !48

merge8:                                           ; preds = %else7
  %rank9 = load i64, ptr %rank, align 8, !dbg !48, !tbaa !5
  %eq10 = icmp eq i64 %rank9, 3, !dbg !48
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !48
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !48
  br i1 %cond12, label %then13, label %else14, !dbg !48

then13:                                           ; preds = %merge8
  ret i64 3, !dbg !49

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !49

merge15:                                          ; preds = %else14
  ret i64 0, !dbg !50
}

define i64 @dep_violation_kind_name(i64 %0) !dbg !51 {
entry:
  %kind = alloca i64, align 8, !dbg !50
  store i64 %0, ptr %kind, align 8, !dbg !50
  %kind1 = load i64, ptr %kind, align 8, !dbg !50, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !50
  store i64 0, ptr %match.res, align 8, !dbg !50
  %tag = and i64 %kind1, 255, !dbg !50
  %match.cmp = icmp eq i64 %tag, 0, !dbg !50
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !50

match.end:                                        ; preds = %match.next13
  %match.val = load i64, ptr %match.res, align 8, !dbg !52
  ret i64 %match.val, !dbg !52

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), !dbg !53

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !53
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !53

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), !dbg !54

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !54
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !54

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), !dbg !55

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !55
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !55

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), !dbg !56

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !56
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !56

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), !dbg !57

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !57
  br i1 %match.cmp15, label %match.arm14, label %match.end, !dbg !57

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), !dbg !52
}

define i64 @capability_set_new() !dbg !58 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !59
  %call = call i64 @List.new(), !dbg !59
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !59
  store i64 %call, ptr %field, align 8, !dbg !59
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !59
  store i64 0, ptr %field1, align 8, !dbg !59
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !59
  ret i64 %struct.i64, !dbg !59
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define i64 @capability_set_add(i64 %0, i64 %1) !dbg !60 {
entry:
  %set = alloca i64, align 8, !dbg !59
  store i64 %0, ptr %set, align 8, !dbg !59
  %cap = alloca i64, align 8, !dbg !59
  store i64 %1, ptr %cap, align 8, !dbg !59
  %set1 = load i64, ptr %set, align 8, !dbg !59, !tbaa !5
  %cap2 = load i64, ptr %cap, align 8, !dbg !59, !tbaa !5
  %call = call i64 @capability_set_has(i64 %set1, i64 %cap2), !dbg !59
  %cond = trunc i64 %call to i1, !dbg !59
  br i1 %cond, label %then, label %else, !dbg !59

then:                                             ; preds = %entry
  ret i64 0, !dbg !61

else:                                             ; preds = %entry
  br label %merge, !dbg !61

merge:                                            ; preds = %else
  %set3 = load i64, ptr %set, align 8, !dbg !61, !tbaa !5
  %s.ptr = inttoptr i64 %set3 to ptr, !dbg !61
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !61
  %capabilities = load i64, ptr %field, align 8, !dbg !61
  %cap4 = load i64, ptr %cap, align 8, !dbg !61, !tbaa !5
  %call5 = call i64 @List.push(i64 %capabilities, i64 %cap4), !dbg !61
  %set6 = load i64, ptr %set, align 8, !dbg !62, !tbaa !5
  %s.ptr7 = inttoptr i64 %set6 to ptr, !dbg !62
  %field8 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !62
  %count = load i64, ptr %field8, align 8, !dbg !62
  %add = add i64 %count, 1, !dbg !62
  %set9 = load i64, ptr %set, align 8, !dbg !62, !tbaa !5
  %s.ptr10 = inttoptr i64 %set9 to ptr, !dbg !62
  %field11 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !62
  store i64 %add, ptr %field11, align 8, !dbg !62
  ret i64 %add, !dbg !62
}

define i64 @capability_set_has(i64 %0, i64 %1) !dbg !63 {
entry:
  %set = alloca i64, align 8, !dbg !62
  store i64 %0, ptr %set, align 8, !dbg !62
  %cap = alloca i64, align 8, !dbg !62
  store i64 %1, ptr %cap, align 8, !dbg !62
  %set1 = load i64, ptr %set, align 8, !dbg !68, !tbaa !5
  %s.ptr = inttoptr i64 %set1 to ptr, !dbg !68
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !68
  %capabilities = load i64, ptr %field, align 8, !dbg !68
  %call = call i64 @List.len(i64 %capabilities), !dbg !68
  %len = alloca i64, align 8, !dbg !68
  store i64 %call, ptr %len, align 8, !dbg !68
    #dbg_declare(ptr %len, !65, !DIExpression(), !69)
  %i = alloca i64, align 8, !dbg !70
  store i64 0, ptr %i, align 8, !dbg !70, !tbaa !5
    #dbg_declare(ptr %i, !67, !DIExpression(), !71)
  br label %while.cond, !dbg !72

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !72, !tbaa !5
  %lt = icmp slt i64 %i2, %call, !dbg !72
  %lt.i64 = zext i1 %lt to i64, !dbg !72
  %cond = trunc i64 %lt.i64 to i1, !dbg !72
  br i1 %cond, label %while.body, label %while.end, !dbg !72

while.body:                                       ; preds = %while.cond
  %set3 = load i64, ptr %set, align 8, !dbg !72, !tbaa !5
  %s.ptr4 = inttoptr i64 %set3 to ptr, !dbg !72
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !72
  %capabilities6 = load i64, ptr %field5, align 8, !dbg !72
  %i7 = load i64, ptr %i, align 8, !dbg !72, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %capabilities6, i64 %i7), !dbg !72
  %cap8 = load i64, ptr %cap, align 8, !dbg !72, !tbaa !5
  %eq = icmp eq i64 %tget, %cap8, !dbg !72
  %eq.i64 = zext i1 %eq to i64, !dbg !72
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !72
  br i1 %cond9, label %then, label %else, !dbg !72

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !73

then:                                             ; preds = %while.body
  ret i64 1, !dbg !74

else:                                             ; preds = %while.body
  br label %merge, !dbg !74

merge:                                            ; preds = %else
  %i10 = load i64, ptr %i, align 8, !dbg !75, !tbaa !5
  %add = add i64 %i10, 1, !dbg !75
  store i64 %add, ptr %i, align 8, !dbg !75, !tbaa !5
  br label %while.cond, !dbg !75
}

declare i64 @List.push(i64, i64)

declare i64 @List.len(i64)

declare i64 @__typed_list_get_8(i64, i64)

define i64 @capability_set_is_empty(i64 %0) !dbg !76 {
entry:
  %set = alloca i64, align 8, !dbg !73
  store i64 %0, ptr %set, align 8, !dbg !73
  %set1 = load i64, ptr %set, align 8, !dbg !73, !tbaa !5
  %s.ptr = inttoptr i64 %set1 to ptr, !dbg !73
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !73
  %count = load i64, ptr %field, align 8, !dbg !73
  %eq = icmp eq i64 %count, 0, !dbg !73
  %eq.i64 = zext i1 %eq to i64, !dbg !73
  %cond = trunc i64 %eq.i64 to i1, !dbg !73
  br i1 %cond, label %then, label %else, !dbg !73

then:                                             ; preds = %entry
  ret i64 1, !dbg !77

else:                                             ; preds = %entry
  br label %merge, !dbg !77

merge:                                            ; preds = %else
  ret i64 0, !dbg !78
}

define internal i64 @capability_implies(i64 %0, i64 %1) !dbg !79 {
entry:
  %parent_cap = alloca i64, align 8, !dbg !78
  store i64 %0, ptr %parent_cap, align 8, !dbg !78
  %child_cap = alloca i64, align 8, !dbg !78
  store i64 %1, ptr %child_cap, align 8, !dbg !78
  %parent_cap1 = load i64, ptr %parent_cap, align 8, !dbg !78, !tbaa !5
  %child_cap2 = load i64, ptr %child_cap, align 8, !dbg !78, !tbaa !5
  %eq = icmp eq i64 %parent_cap1, %child_cap2, !dbg !78
  %eq.i64 = zext i1 %eq to i64, !dbg !78
  %cond = trunc i64 %eq.i64 to i1, !dbg !78
  br i1 %cond, label %then, label %else, !dbg !78

then:                                             ; preds = %entry
  ret i64 1, !dbg !80

else:                                             ; preds = %entry
  br label %merge, !dbg !80

merge:                                            ; preds = %else
  %parent_cap3 = load i64, ptr %parent_cap, align 8, !dbg !80, !tbaa !5
  %eq4 = icmp eq i64 %parent_cap3, 1, !dbg !80
  %eq.i645 = zext i1 %eq4 to i64, !dbg !80
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !80
  br i1 %cond6, label %then7, label %else8, !dbg !80

then7:                                            ; preds = %merge
  %child_cap10 = load i64, ptr %child_cap, align 8, !dbg !80, !tbaa !5
  %eq11 = icmp eq i64 %child_cap10, 2, !dbg !80
  %eq.i6412 = zext i1 %eq11 to i64, !dbg !80
  %cond13 = trunc i64 %eq.i6412 to i1, !dbg !80
  br i1 %cond13, label %then14, label %else15, !dbg !80

else8:                                            ; preds = %merge
  br label %merge9, !dbg !81

merge9:                                           ; preds = %else8, %merge23
  %ifval = phi i64 [ 0, %merge23 ], [ 0, %else8 ], !dbg !81
  %parent_cap24 = load i64, ptr %parent_cap, align 8, !dbg !81, !tbaa !5
  %eq25 = icmp eq i64 %parent_cap24, 4, !dbg !81
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !81
  %cond27 = trunc i64 %eq.i6426 to i1, !dbg !81
  br i1 %cond27, label %then28, label %else29, !dbg !81

then14:                                           ; preds = %then7
  ret i64 1, !dbg !82

else15:                                           ; preds = %then7
  br label %merge16, !dbg !82

merge16:                                          ; preds = %else15
  %child_cap17 = load i64, ptr %child_cap, align 8, !dbg !82, !tbaa !5
  %eq18 = icmp eq i64 %child_cap17, 3, !dbg !82
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !82
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !82
  br i1 %cond20, label %then21, label %else22, !dbg !82

then21:                                           ; preds = %merge16
  ret i64 1, !dbg !81

else22:                                           ; preds = %merge16
  br label %merge23, !dbg !81

merge23:                                          ; preds = %else22
  br label %merge9, !dbg !81

then28:                                           ; preds = %merge9
  %child_cap31 = load i64, ptr %child_cap, align 8, !dbg !81, !tbaa !5
  %eq32 = icmp eq i64 %child_cap31, 5, !dbg !81
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !81
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !81
  br i1 %cond34, label %then35, label %else36, !dbg !81

else29:                                           ; preds = %merge9
  br label %merge30, !dbg !83

merge30:                                          ; preds = %else29, %merge44
  %ifval45 = phi i64 [ 0, %merge44 ], [ 0, %else29 ], !dbg !83
  ret i64 0, !dbg !84

then35:                                           ; preds = %then28
  ret i64 1, !dbg !85

else36:                                           ; preds = %then28
  br label %merge37, !dbg !85

merge37:                                          ; preds = %else36
  %child_cap38 = load i64, ptr %child_cap, align 8, !dbg !85, !tbaa !5
  %eq39 = icmp eq i64 %child_cap38, 6, !dbg !85
  %eq.i6440 = zext i1 %eq39 to i64, !dbg !85
  %cond41 = trunc i64 %eq.i6440 to i1, !dbg !85
  br i1 %cond41, label %then42, label %else43, !dbg !85

then42:                                           ; preds = %merge37
  ret i64 1, !dbg !83

else43:                                           ; preds = %merge37
  br label %merge44, !dbg !83

merge44:                                          ; preds = %else43
  br label %merge30, !dbg !83
}

define internal i64 @capability_set_allows(i64 %0, i64 %1) !dbg !86 {
entry:
  %set = alloca i64, align 8, !dbg !84
  store i64 %0, ptr %set, align 8, !dbg !84
  %cap = alloca i64, align 8, !dbg !84
  store i64 %1, ptr %cap, align 8, !dbg !84
  %set1 = load i64, ptr %set, align 8, !dbg !84, !tbaa !5
  %cap2 = load i64, ptr %cap, align 8, !dbg !84, !tbaa !5
  %call = call i64 @capability_set_has(i64 %set1, i64 %cap2), !dbg !84
  %cond = trunc i64 %call to i1, !dbg !84
  br i1 %cond, label %then, label %else, !dbg !84

then:                                             ; preds = %entry
  ret i64 1, !dbg !90

else:                                             ; preds = %entry
  br label %merge, !dbg !90

merge:                                            ; preds = %else
  %set3 = load i64, ptr %set, align 8, !dbg !91, !tbaa !5
  %s.ptr = inttoptr i64 %set3 to ptr, !dbg !91
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !91
  %capabilities = load i64, ptr %field, align 8, !dbg !91
  %call4 = call i64 @List.len(i64 %capabilities), !dbg !91
  %len = alloca i64, align 8, !dbg !91
  store i64 %call4, ptr %len, align 8, !dbg !91
    #dbg_declare(ptr %len, !88, !DIExpression(), !92)
  %i = alloca i64, align 8, !dbg !93
  store i64 0, ptr %i, align 8, !dbg !93, !tbaa !5
    #dbg_declare(ptr %i, !89, !DIExpression(), !94)
  br label %while.cond, !dbg !95

while.cond:                                       ; preds = %merge17, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !95, !tbaa !5
  %lt = icmp slt i64 %i5, %call4, !dbg !95
  %lt.i64 = zext i1 %lt to i64, !dbg !95
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !95
  br i1 %cond6, label %while.body, label %while.end, !dbg !95

while.body:                                       ; preds = %while.cond
  %set7 = load i64, ptr %set, align 8, !dbg !95, !tbaa !5
  %s.ptr8 = inttoptr i64 %set7 to ptr, !dbg !95
  %field9 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !95
  %capabilities10 = load i64, ptr %field9, align 8, !dbg !95
  %i11 = load i64, ptr %i, align 8, !dbg !95, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %capabilities10, i64 %i11), !dbg !95
  %cap12 = load i64, ptr %cap, align 8, !dbg !95, !tbaa !5
  %call13 = call i64 @capability_implies(i64 %tget, i64 %cap12), !dbg !95
  %cond14 = trunc i64 %call13 to i1, !dbg !95
  br i1 %cond14, label %then15, label %else16, !dbg !95

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !96

then15:                                           ; preds = %while.body
  ret i64 1, !dbg !97

else16:                                           ; preds = %while.body
  br label %merge17, !dbg !97

merge17:                                          ; preds = %else16
  %i18 = load i64, ptr %i, align 8, !dbg !98, !tbaa !5
  %add = add i64 %i18, 1, !dbg !98
  store i64 %add, ptr %i, align 8, !dbg !98, !tbaa !5
  br label %while.cond, !dbg !98
}

define internal i64 @format_allowed_caps(i64 %0) !dbg !99 {
entry:
  %set = alloca i64, align 8, !dbg !96
  store i64 %0, ptr %set, align 8, !dbg !96
  %set1 = load i64, ptr %set, align 8, !dbg !96, !tbaa !5
  %s.ptr = inttoptr i64 %set1 to ptr, !dbg !96
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !96
  %count = load i64, ptr %field, align 8, !dbg !96
  %eq = icmp eq i64 %count, 0, !dbg !96
  %eq.i64 = zext i1 %eq to i64, !dbg !96
  %cond = trunc i64 %eq.i64 to i1, !dbg !96
  br i1 %cond, label %then, label %else, !dbg !96

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), !dbg !103

else:                                             ; preds = %entry
  br label %merge, !dbg !103

merge:                                            ; preds = %else
  %result = alloca i64, align 8, !dbg !104
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !104, !tbaa !5
    #dbg_declare(ptr %result, !101, !DIExpression(), !105)
  %i = alloca i64, align 8, !dbg !106
  store i64 0, ptr %i, align 8, !dbg !106, !tbaa !5
    #dbg_declare(ptr %i, !102, !DIExpression(), !107)
  br label %while.cond, !dbg !108

while.cond:                                       ; preds = %merge13, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !108, !tbaa !5
  %set3 = load i64, ptr %set, align 8, !dbg !108, !tbaa !5
  %s.ptr4 = inttoptr i64 %set3 to ptr, !dbg !108
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !108
  %capabilities = load i64, ptr %field5, align 8, !dbg !108
  %call = call i64 @List.len(i64 %capabilities), !dbg !108
  %lt = icmp slt i64 %i2, %call, !dbg !108
  %lt.i64 = zext i1 %lt to i64, !dbg !108
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !108
  br i1 %cond6, label %while.body, label %while.end, !dbg !108

while.body:                                       ; preds = %while.cond
  %i7 = load i64, ptr %i, align 8, !dbg !108, !tbaa !5
  %eq8 = icmp eq i64 %i7, 0, !dbg !108
  %eq.i649 = zext i1 %eq8 to i64, !dbg !108
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !108
  br i1 %cond10, label %then11, label %else12, !dbg !108

while.end:                                        ; preds = %while.cond
  %result30 = load i64, ptr %result, align 8, !dbg !109, !tbaa !5
  ret i64 %result30, !dbg !109

then11:                                           ; preds = %while.body
  %set14 = load i64, ptr %set, align 8, !dbg !110, !tbaa !5
  %s.ptr15 = inttoptr i64 %set14 to ptr, !dbg !110
  %field16 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr15, i32 0, i32 0, !dbg !110
  %capabilities17 = load i64, ptr %field16, align 8, !dbg !110
  %i18 = load i64, ptr %i, align 8, !dbg !110, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %capabilities17, i64 %i18), !dbg !110
  %call19 = call i64 @capability_name(i64 %tget), !dbg !110
  store i64 %call19, ptr %result, align 8, !dbg !110, !tbaa !5
  br label %merge13, !dbg !110

else12:                                           ; preds = %while.body
  %result20 = load i64, ptr %result, align 8, !dbg !111, !tbaa !5
  %concat = call i64 @__vela_string_concat(i64 %result20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !111
  %set21 = load i64, ptr %set, align 8, !dbg !111, !tbaa !5
  %s.ptr22 = inttoptr i64 %set21 to ptr, !dbg !111
  %field23 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr22, i32 0, i32 0, !dbg !111
  %capabilities24 = load i64, ptr %field23, align 8, !dbg !111
  %i25 = load i64, ptr %i, align 8, !dbg !111, !tbaa !5
  %tget26 = call i64 @__typed_list_get_8(i64 %capabilities24, i64 %i25), !dbg !111
  %call27 = call i64 @capability_name(i64 %tget26), !dbg !111
  %concat28 = call i64 @__vela_string_concat(i64 %concat, i64 %call27), !dbg !111
  store i64 %concat28, ptr %result, align 8, !dbg !111, !tbaa !5
  br label %merge13, !dbg !111

merge13:                                          ; preds = %else12, %then11
  %ifval = phi i64 [ %call19, %then11 ], [ %concat28, %else12 ], !dbg !111
  %i29 = load i64, ptr %i, align 8, !dbg !112, !tbaa !5
  %add = add i64 %i29, 1, !dbg !112
  store i64 %add, ptr %i, align 8, !dbg !112, !tbaa !5
  br label %while.cond, !dbg !112
}

declare i64 @__vela_string_concat(i64, i64)

define i64 @dep_perm_checker_new() !dbg !113 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !114
  %call = call i64 @List.new(), !dbg !114
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !114
  store i64 %call, ptr %field, align 8, !dbg !114
  %call1 = call i64 @List.new(), !dbg !114
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !114
  store i64 %call1, ptr %field2, align 8, !dbg !114
  %call3 = call i64 @List.new(), !dbg !114
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !114
  store i64 %call3, ptr %field4, align 8, !dbg !114
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !114
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), ptr %field5, align 8, !dbg !114
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !114
  store i64 0, ptr %field6, align 8, !dbg !114
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !114
  ret i64 %struct.i64, !dbg !114
}

define i64 @dep_perm_checker_register(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !115 {
entry:
  %checker = alloca i64, align 8, !dbg !114
  store i64 %0, ptr %checker, align 8, !dbg !114
  %dep_name = alloca i64, align 8, !dbg !114
  store i64 %1, ptr %dep_name, align 8, !dbg !114
  %dep_version = alloca i64, align 8, !dbg !114
  store i64 %2, ptr %dep_version, align 8, !dbg !114
  %allowed = alloca i64, align 8, !dbg !114
  store i64 %3, ptr %allowed, align 8, !dbg !114
  %trust_tier = alloca i64, align 8, !dbg !114
  store i64 %4, ptr %trust_tier, align 8, !dbg !114
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !118
  %dep_name1 = load i64, ptr %dep_name, align 8, !dbg !118, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !118
  store i64 %dep_name1, ptr %field, align 8, !dbg !118
  %dep_version2 = load i64, ptr %dep_version, align 8, !dbg !118, !tbaa !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !118
  store i64 %dep_version2, ptr %field3, align 8, !dbg !118
  %allowed4 = load i64, ptr %allowed, align 8, !dbg !118, !tbaa !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !118
  store i64 %allowed4, ptr %field5, align 8, !dbg !118
  %trust_tier6 = load i64, ptr %trust_tier, align 8, !dbg !118, !tbaa !5
  %call = call i64 @trust_restriction_from_rank(i64 %trust_tier6), !dbg !118
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !118
  store i64 %call, ptr %field7, align 8, !dbg !118
  %allowed8 = load i64, ptr %allowed, align 8, !dbg !118, !tbaa !5
  %ref = load ptr, ptr %allowed, align 8, !dbg !118, !tbaa !119
  %call9 = call i64 @capability_set_is_empty(ptr %ref), !dbg !118
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !118
  store i64 %call9, ptr %field10, align 8, !dbg !118
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !118
  %perm = alloca i64, align 8, !dbg !118
  store i64 %struct.i64, ptr %perm, align 8, !dbg !118
    #dbg_declare(ptr %perm, !117, !DIExpression(), !121)
  %checker11 = load i64, ptr %checker, align 8, !dbg !118, !tbaa !5
  %s.ptr = inttoptr i64 %checker11 to ptr, !dbg !118
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !118
  %permissions = load i64, ptr %field12, align 8, !dbg !118
  %call13 = call i64 @List.push(i64 %permissions, i64 %struct.i64), !dbg !118
  ret i64 %call13, !dbg !118
}

define i64 @dep_perm_checker_enter_dep(i64 %0, i64 %1) !dbg !122 {
entry:
  %checker = alloca i64, align 8, !dbg !118
  store i64 %0, ptr %checker, align 8, !dbg !118
  %dep_name = alloca i64, align 8, !dbg !118
  store i64 %1, ptr %dep_name, align 8, !dbg !118
  %dep_name1 = load i64, ptr %dep_name, align 8, !dbg !123, !tbaa !5
  %checker2 = load i64, ptr %checker, align 8, !dbg !123, !tbaa !5
  %s.ptr = inttoptr i64 %checker2 to ptr, !dbg !123
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !123
  store i64 %dep_name1, ptr %field, align 8, !dbg !123
  %checker3 = load i64, ptr %checker, align 8, !dbg !124, !tbaa !5
  %s.ptr4 = inttoptr i64 %checker3 to ptr, !dbg !124
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !124
  store i64 1, ptr %field5, align 8, !dbg !124
  ret i64 1, !dbg !124
}

define i64 @dep_perm_checker_exit_dep(i64 %0) !dbg !125 {
entry:
  %checker = alloca i64, align 8, !dbg !124
  store i64 %0, ptr %checker, align 8, !dbg !124
  %checker1 = load i64, ptr %checker, align 8, !dbg !126, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !126
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !126
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !126
  %checker2 = load i64, ptr %checker, align 8, !dbg !127, !tbaa !5
  %s.ptr3 = inttoptr i64 %checker2 to ptr, !dbg !127
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 4, !dbg !127
  store i64 0, ptr %field4, align 8, !dbg !127
  ret i64 0, !dbg !127
}

define i64 @dep_perm_checker_get_dep_permission(i64 %0, i64 %1) !dbg !128 {
entry:
  %checker = alloca i64, align 8, !dbg !127
  store i64 %0, ptr %checker, align 8, !dbg !127
  %dep_name = alloca i64, align 8, !dbg !127
  store i64 %1, ptr %dep_name, align 8, !dbg !127
  %checker1 = load i64, ptr %checker, align 8, !dbg !133, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !133
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !133
  %permissions = load i64, ptr %field, align 8, !dbg !133
  %call = call i64 @List.len(i64 %permissions), !dbg !133
  %len = alloca i64, align 8, !dbg !133
  store i64 %call, ptr %len, align 8, !dbg !133
    #dbg_declare(ptr %len, !130, !DIExpression(), !134)
  %i = alloca i64, align 8, !dbg !135
  store i64 0, ptr %i, align 8, !dbg !135, !tbaa !5
    #dbg_declare(ptr %i, !131, !DIExpression(), !136)
  br label %while.cond, !dbg !137

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !137, !tbaa !5
  %lt = icmp slt i64 %i2, %call, !dbg !137
  %lt.i64 = zext i1 %lt to i64, !dbg !137
  %cond = trunc i64 %lt.i64 to i1, !dbg !137
  br i1 %cond, label %while.body, label %while.end, !dbg !137

while.body:                                       ; preds = %while.cond
  %checker3 = load i64, ptr %checker, align 8, !dbg !138, !tbaa !5
  %s.ptr4 = inttoptr i64 %checker3 to ptr, !dbg !138
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !138
  %permissions6 = load i64, ptr %field5, align 8, !dbg !138
  %i7 = load i64, ptr %i, align 8, !dbg !138, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %permissions6, i64 %i7), !dbg !138
  %perm = alloca i64, align 8, !dbg !138
  store i64 %tget, ptr %perm, align 8, !dbg !138
    #dbg_declare(ptr %perm, !132, !DIExpression(), !139)
  %s.ptr8 = inttoptr i64 %tget to ptr, !dbg !138
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !138
  %dep_name10 = load i64, ptr %field9, align 8, !dbg !138
  %dep_name11 = load i64, ptr %dep_name, align 8, !dbg !138, !tbaa !5
  %streq = call i64 @str_eq(i64 %dep_name10, i64 %dep_name11), !dbg !138
  %cond12 = trunc i64 %streq to i1, !dbg !138
  br i1 %cond12, label %then, label %else, !dbg !138

while.end:                                        ; preds = %while.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !140
  %dep_name14 = load i64, ptr %dep_name, align 8, !dbg !140, !tbaa !5
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !140
  store i64 %dep_name14, ptr %field15, align 8, !dbg !140
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !140
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), ptr %field16, align 8, !dbg !140
  %call17 = call i64 @capability_set_new(), !dbg !140
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !140
  store i64 %call17, ptr %field18, align 8, !dbg !140
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !140
  store i64 0, ptr %field19, align 8, !dbg !140
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !140
  store i64 1, ptr %field20, align 8, !dbg !140
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !140
  ret i64 %struct.i64, !dbg !140

then:                                             ; preds = %while.body
  ret i64 %tget, !dbg !141

else:                                             ; preds = %while.body
  br label %merge, !dbg !141

merge:                                            ; preds = %else
  %i13 = load i64, ptr %i, align 8, !dbg !142, !tbaa !5
  %add = add i64 %i13, 1, !dbg !142
  store i64 %add, ptr %i, align 8, !dbg !142, !tbaa !5
  br label %while.cond, !dbg !142
}

define internal i64 @find_current_perm(i64 %0) !dbg !143 {
entry:
  %checker = alloca i64, align 8, !dbg !140
  store i64 %0, ptr %checker, align 8, !dbg !140
  %checker1 = load i64, ptr %checker, align 8, !dbg !140, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !140
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !140
  %has_current_dep = load i64, ptr %field, align 8, !dbg !140
  %not.cmp = icmp eq i64 %has_current_dep, 0, !dbg !140
  %not = zext i1 %not.cmp to i64, !dbg !140
  %cond = trunc i64 %not to i1, !dbg !140
  br i1 %cond, label %then, label %else, !dbg !140

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !144
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !144
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), ptr %field2, align 8, !dbg !144
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !144
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), ptr %field3, align 8, !dbg !144
  %call = call i64 @capability_set_new(), !dbg !144
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !144
  store i64 %call, ptr %field4, align 8, !dbg !144
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !144
  store i64 3, ptr %field5, align 8, !dbg !144
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !144
  store i64 0, ptr %field6, align 8, !dbg !144
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !144
  ret i64 %struct.i64, !dbg !144

else:                                             ; preds = %entry
  br label %merge, !dbg !144

merge:                                            ; preds = %else
  %checker7 = load i64, ptr %checker, align 8, !dbg !145, !tbaa !5
  %checker8 = load i64, ptr %checker, align 8, !dbg !145, !tbaa !5
  %s.ptr9 = inttoptr i64 %checker8 to ptr, !dbg !145
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 3, !dbg !145
  %current_dep = load i64, ptr %field10, align 8, !dbg !145
  %call11 = call i64 @dep_perm_checker_get_dep_permission(i64 %checker7, i64 %current_dep), !dbg !145
  ret i64 %call11, !dbg !145
}

define i64 @dep_perm_checker_check_capability(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !146 {
entry:
  %checker = alloca i64, align 8, !dbg !145
  store i64 %0, ptr %checker, align 8, !dbg !145
  %cap = alloca i64, align 8, !dbg !145
  store i64 %1, ptr %cap, align 8, !dbg !145
  %line = alloca i64, align 8, !dbg !145
  store i64 %2, ptr %line, align 8, !dbg !145
  %col = alloca i64, align 8, !dbg !145
  store i64 %3, ptr %col, align 8, !dbg !145
  %checker1 = load i64, ptr %checker, align 8, !dbg !145, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !145
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !145
  %has_current_dep = load i64, ptr %field, align 8, !dbg !145
  %not.cmp = icmp eq i64 %has_current_dep, 0, !dbg !145
  %not = zext i1 %not.cmp to i64, !dbg !145
  %cond = trunc i64 %not to i1, !dbg !145
  br i1 %cond, label %then, label %else, !dbg !145

then:                                             ; preds = %entry
  ret i64 0, !dbg !153

else:                                             ; preds = %entry
  br label %merge, !dbg !153

merge:                                            ; preds = %else
  %checker2 = load i64, ptr %checker, align 8, !dbg !154, !tbaa !5
  %call = call i64 @find_current_perm(i64 %checker2), !dbg !154
  %perm = alloca i64, align 8, !dbg !154
  store i64 %call, ptr %perm, align 8, !dbg !154
    #dbg_declare(ptr %perm, !148, !DIExpression(), !155)
  %cap3 = load i64, ptr %cap, align 8, !dbg !156, !tbaa !5
  %call4 = call i64 @capability_name(i64 %cap3), !dbg !156
  %cap_name = alloca i64, align 8, !dbg !156
  store i64 %call4, ptr %cap_name, align 8, !dbg !156
    #dbg_declare(ptr %cap_name, !149, !DIExpression(), !157)
  %s.ptr5 = inttoptr i64 %call to ptr, !dbg !156
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 4, !dbg !156
  %is_pure = load i64, ptr %field6, align 8, !dbg !156
  %cond7 = trunc i64 %is_pure to i1, !dbg !156
  br i1 %cond7, label %then8, label %else9, !dbg !156

then8:                                            ; preds = %merge
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !158
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !158
  store i64 2, ptr %field11, align 8, !dbg !158
  %checker12 = load i64, ptr %checker, align 8, !dbg !158, !tbaa !5
  %s.ptr13 = inttoptr i64 %checker12 to ptr, !dbg !158
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 3, !dbg !158
  %current_dep = load i64, ptr %field14, align 8, !dbg !158
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !158
  store i64 %current_dep, ptr %field15, align 8, !dbg !158
  %line16 = load i64, ptr %line, align 8, !dbg !158, !tbaa !5
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !158
  store i64 %line16, ptr %field17, align 8, !dbg !158
  %col18 = load i64, ptr %col, align 8, !dbg !158, !tbaa !5
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !158
  store i64 %col18, ptr %field19, align 8, !dbg !158
  %checker20 = load i64, ptr %checker, align 8, !dbg !158, !tbaa !5
  %s.ptr21 = inttoptr i64 %checker20 to ptr, !dbg !158
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 3, !dbg !158
  %current_dep23 = load i64, ptr %field22, align 8, !dbg !158
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), i64 %current_dep23), !dbg !158
  %concat24 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !158
  %concat25 = call i64 @__vela_string_concat(i64 %concat24, i64 %call4), !dbg !158
  %concat26 = call i64 @__vela_string_concat(i64 %concat25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !158
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !158
  store i64 %concat26, ptr %field27, align 8, !dbg !158
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !158
  store i64 %call4, ptr %field28, align 8, !dbg !158
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !158
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), ptr %field29, align 8, !dbg !158
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !158
  %v = alloca i64, align 8, !dbg !158
  store i64 %struct.i64, ptr %v, align 8, !dbg !158
    #dbg_declare(ptr %v, !150, !DIExpression(), !159)
  %checker30 = load i64, ptr %checker, align 8, !dbg !158, !tbaa !5
  %s.ptr31 = inttoptr i64 %checker30 to ptr, !dbg !158
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 1, !dbg !158
  %violations = load i64, ptr %field32, align 8, !dbg !158
  %call33 = call i64 @List.push(i64 %violations, i64 %struct.i64), !dbg !158
  ret i64 0, !dbg !160

else9:                                            ; preds = %merge
  br label %merge10, !dbg !160

merge10:                                          ; preds = %else9
  %s.ptr34 = inttoptr i64 %call to ptr, !dbg !160
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 2, !dbg !160
  %allowed = load i64, ptr %field35, align 8, !dbg !160
  %cap36 = load i64, ptr %cap, align 8, !dbg !160, !tbaa !5
  %call37 = call i64 @capability_set_allows(i64 %allowed, i64 %cap36), !dbg !160
  %not.cmp38 = icmp eq i64 %call37, 0, !dbg !160
  %not39 = zext i1 %not.cmp38 to i64, !dbg !160
  %cond40 = trunc i64 %not39 to i1, !dbg !160
  br i1 %cond40, label %then41, label %else42, !dbg !160

then41:                                           ; preds = %merge10
  %s.ptr44 = inttoptr i64 %call to ptr, !dbg !161
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 2, !dbg !161
  %allowed46 = load i64, ptr %field45, align 8, !dbg !161
  %call47 = call i64 @format_allowed_caps(i64 %allowed46), !dbg !161
  %allowed_str = alloca i64, align 8, !dbg !161
  store i64 %call47, ptr %allowed_str, align 8, !dbg !161
    #dbg_declare(ptr %allowed_str, !151, !DIExpression(), !162)
  %struct48 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !163
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 0, !dbg !163
  store i64 0, ptr %field49, align 8, !dbg !163
  %checker50 = load i64, ptr %checker, align 8, !dbg !163, !tbaa !5
  %s.ptr51 = inttoptr i64 %checker50 to ptr, !dbg !163
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 3, !dbg !163
  %current_dep53 = load i64, ptr %field52, align 8, !dbg !163
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 1, !dbg !163
  store i64 %current_dep53, ptr %field54, align 8, !dbg !163
  %line55 = load i64, ptr %line, align 8, !dbg !163, !tbaa !5
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 2, !dbg !163
  store i64 %line55, ptr %field56, align 8, !dbg !163
  %col57 = load i64, ptr %col, align 8, !dbg !163, !tbaa !5
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 3, !dbg !163
  store i64 %col57, ptr %field58, align 8, !dbg !163
  %checker59 = load i64, ptr %checker, align 8, !dbg !163, !tbaa !5
  %s.ptr60 = inttoptr i64 %checker59 to ptr, !dbg !163
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 3, !dbg !163
  %current_dep62 = load i64, ptr %field61, align 8, !dbg !163
  %concat63 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), i64 %current_dep62), !dbg !163
  %concat64 = call i64 @__vela_string_concat(i64 %concat63, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !163
  %concat65 = call i64 @__vela_string_concat(i64 %concat64, i64 %call4), !dbg !163
  %concat66 = call i64 @__vela_string_concat(i64 %concat65, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !163
  %concat67 = call i64 @__vela_string_concat(i64 %concat66, i64 %call47), !dbg !163
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 4, !dbg !163
  store i64 %concat67, ptr %field68, align 8, !dbg !163
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 5, !dbg !163
  store i64 %call4, ptr %field69, align 8, !dbg !163
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct48, i32 0, i32 6, !dbg !163
  store i64 %call47, ptr %field70, align 8, !dbg !163
  %struct.i6471 = ptrtoint ptr %struct48 to i64, !dbg !163
  %v72 = alloca i64, align 8, !dbg !163
  store i64 %struct.i6471, ptr %v72, align 8, !dbg !163
    #dbg_declare(ptr %v72, !152, !DIExpression(), !164)
  %checker73 = load i64, ptr %checker, align 8, !dbg !163, !tbaa !5
  %s.ptr74 = inttoptr i64 %checker73 to ptr, !dbg !163
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 1, !dbg !163
  %violations76 = load i64, ptr %field75, align 8, !dbg !163
  %call77 = call i64 @List.push(i64 %violations76, i64 %struct.i6471), !dbg !163
  br label %merge43, !dbg !163

else42:                                           ; preds = %merge10
  br label %merge43, !dbg !163

merge43:                                          ; preds = %else42, %then41
  %ifval = phi i64 [ %call77, %then41 ], [ 0, %else42 ], !dbg !163
  ret i64 %ifval, !dbg !163
}

define i64 @dep_perm_checker_check_trust(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !165 {
entry:
  %checker = alloca i64, align 8, !dbg !163
  store i64 %0, ptr %checker, align 8, !dbg !163
  %required_tier = alloca i64, align 8, !dbg !163
  store i64 %1, ptr %required_tier, align 8, !dbg !163
  %line = alloca i64, align 8, !dbg !163
  store i64 %2, ptr %line, align 8, !dbg !163
  %col = alloca i64, align 8, !dbg !163
  store i64 %3, ptr %col, align 8, !dbg !163
  %checker1 = load i64, ptr %checker, align 8, !dbg !163, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !163
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !163
  %has_current_dep = load i64, ptr %field, align 8, !dbg !163
  %not.cmp = icmp eq i64 %has_current_dep, 0, !dbg !163
  %not = zext i1 %not.cmp to i64, !dbg !163
  %cond = trunc i64 %not to i1, !dbg !163
  br i1 %cond, label %then, label %else, !dbg !163

then:                                             ; preds = %entry
  ret i64 0, !dbg !174

else:                                             ; preds = %entry
  br label %merge, !dbg !174

merge:                                            ; preds = %else
  %checker2 = load i64, ptr %checker, align 8, !dbg !175, !tbaa !5
  %call = call i64 @find_current_perm(i64 %checker2), !dbg !175
  %perm = alloca i64, align 8, !dbg !175
  store i64 %call, ptr %perm, align 8, !dbg !175
    #dbg_declare(ptr %perm, !167, !DIExpression(), !176)
  %s.ptr3 = inttoptr i64 %call to ptr, !dbg !177
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !177
  %trust_restriction = load i64, ptr %field4, align 8, !dbg !177
  %call5 = call i64 @trust_restriction_rank(i64 %trust_restriction), !dbg !177
  %max_rank = alloca i64, align 8, !dbg !177
  store i64 %call5, ptr %max_rank, align 8, !dbg !177
    #dbg_declare(ptr %max_rank, !168, !DIExpression(), !178)
  %required_tier6 = load i64, ptr %required_tier, align 8, !dbg !177, !tbaa !5
  %gt = icmp sgt i64 %required_tier6, %call5, !dbg !177
  %gt.i64 = zext i1 %gt to i64, !dbg !177
  %cond7 = trunc i64 %gt.i64 to i1, !dbg !177
  br i1 %cond7, label %then8, label %else9, !dbg !177

then8:                                            ; preds = %merge
  %s.ptr11 = inttoptr i64 %call to ptr, !dbg !179
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 3, !dbg !179
  %trust_restriction13 = load i64, ptr %field12, align 8, !dbg !179
  %call14 = call i64 @trust_restriction_name(i64 %trust_restriction13), !dbg !179
  %max_name = alloca i64, align 8, !dbg !179
  store i64 %call14, ptr %max_name, align 8, !dbg !179
    #dbg_declare(ptr %max_name, !169, !DIExpression(), !180)
  %required_tier15 = load i64, ptr %required_tier, align 8, !dbg !181, !tbaa !5
  %call16 = call i64 @trust_restriction_from_rank(i64 %required_tier15), !dbg !181
  %req_tr = alloca i64, align 8, !dbg !181
  store i64 %call16, ptr %req_tr, align 8, !dbg !181
    #dbg_declare(ptr %req_tr, !170, !DIExpression(), !182)
  %call17 = call i64 @trust_restriction_name(i64 %call16), !dbg !183
  %req_name = alloca i64, align 8, !dbg !183
  store i64 %call17, ptr %req_name, align 8, !dbg !183
    #dbg_declare(ptr %req_name, !171, !DIExpression(), !184)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !185
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !185
  store i64 1, ptr %field18, align 8, !dbg !185
  %checker19 = load i64, ptr %checker, align 8, !dbg !185, !tbaa !5
  %s.ptr20 = inttoptr i64 %checker19 to ptr, !dbg !185
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 3, !dbg !185
  %current_dep = load i64, ptr %field21, align 8, !dbg !185
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !185
  store i64 %current_dep, ptr %field22, align 8, !dbg !185
  %line23 = load i64, ptr %line, align 8, !dbg !185, !tbaa !5
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !185
  store i64 %line23, ptr %field24, align 8, !dbg !185
  %col25 = load i64, ptr %col, align 8, !dbg !185, !tbaa !5
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !185
  store i64 %col25, ptr %field26, align 8, !dbg !185
  %checker27 = load i64, ptr %checker, align 8, !dbg !185, !tbaa !5
  %s.ptr28 = inttoptr i64 %checker27 to ptr, !dbg !185
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 3, !dbg !185
  %current_dep30 = load i64, ptr %field29, align 8, !dbg !185
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), i64 %current_dep30), !dbg !185
  %concat31 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !185
  %concat32 = call i64 @__vela_string_concat(i64 %concat31, i64 %call17), !dbg !185
  %concat33 = call i64 @__vela_string_concat(i64 %concat32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !185
  %concat34 = call i64 @__vela_string_concat(i64 %concat33, i64 %call14), !dbg !185
  %concat35 = call i64 @__vela_string_concat(i64 %concat34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !185
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !185
  store i64 %concat35, ptr %field36, align 8, !dbg !185
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !185
  store i64 %call17, ptr %field37, align 8, !dbg !185
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !185
  store i64 %call14, ptr %field38, align 8, !dbg !185
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !185
  %v = alloca i64, align 8, !dbg !185
  store i64 %struct.i64, ptr %v, align 8, !dbg !185
    #dbg_declare(ptr %v, !172, !DIExpression(), !186)
  %checker39 = load i64, ptr %checker, align 8, !dbg !185, !tbaa !5
  %s.ptr40 = inttoptr i64 %checker39 to ptr, !dbg !185
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 1, !dbg !185
  %violations = load i64, ptr %field41, align 8, !dbg !185
  %call42 = call i64 @List.push(i64 %violations, i64 %struct.i64), !dbg !185
  br label %merge10, !dbg !185

else9:                                            ; preds = %merge
  br label %merge10, !dbg !185

merge10:                                          ; preds = %else9, %then8
  %ifval = phi i64 [ %call42, %then8 ], [ 0, %else9 ], !dbg !185
  %required_tier43 = load i64, ptr %required_tier, align 8, !dbg !185, !tbaa !5
  %eq = icmp eq i64 %required_tier43, 3, !dbg !185
  %eq.i64 = zext i1 %eq to i64, !dbg !185
  %cond44 = trunc i64 %eq.i64 to i1, !dbg !185
  br i1 %cond44, label %then45, label %else46, !dbg !185

then45:                                           ; preds = %merge10
  %required_tier48 = load i64, ptr %required_tier, align 8, !dbg !185, !tbaa !5
  %le = icmp sle i64 %required_tier48, %call5, !dbg !185
  %le.i64 = zext i1 %le to i64, !dbg !185
  %cond49 = trunc i64 %le.i64 to i1, !dbg !185
  br i1 %cond49, label %then50, label %else51, !dbg !185

else46:                                           ; preds = %merge10
  br label %merge47, !dbg !187

merge47:                                          ; preds = %else46, %merge52
  %ifval94 = phi i64 [ %ifval93, %merge52 ], [ 0, %else46 ], !dbg !187
  ret i64 %ifval94, !dbg !187

then50:                                           ; preds = %then45
  %s.ptr53 = inttoptr i64 %call to ptr, !dbg !185
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 2, !dbg !185
  %allowed = load i64, ptr %field54, align 8, !dbg !185
  %call55 = call i64 @capability_set_allows(i64 %allowed, i64 7), !dbg !185
  %not.cmp56 = icmp eq i64 %call55, 0, !dbg !185
  %not57 = zext i1 %not.cmp56 to i64, !dbg !185
  %cond58 = trunc i64 %not57 to i1, !dbg !185
  br i1 %cond58, label %then59, label %else60, !dbg !185

else51:                                           ; preds = %then45
  br label %merge52, !dbg !187

merge52:                                          ; preds = %else51, %merge61
  %ifval93 = phi i64 [ %ifval92, %merge61 ], [ 0, %else51 ], !dbg !187
  br label %merge47, !dbg !187

then59:                                           ; preds = %then50
  %struct62 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !187
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct62, i32 0, i32 0, !dbg !187
  store i64 4, ptr %field63, align 8, !dbg !187
  %checker64 = load i64, ptr %checker, align 8, !dbg !187, !tbaa !5
  %s.ptr65 = inttoptr i64 %checker64 to ptr, !dbg !187
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 3, !dbg !187
  %current_dep67 = load i64, ptr %field66, align 8, !dbg !187
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct62, i32 0, i32 1, !dbg !187
  store i64 %current_dep67, ptr %field68, align 8, !dbg !187
  %line69 = load i64, ptr %line, align 8, !dbg !187, !tbaa !5
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct62, i32 0, i32 2, !dbg !187
  store i64 %line69, ptr %field70, align 8, !dbg !187
  %col71 = load i64, ptr %col, align 8, !dbg !187, !tbaa !5
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct62, i32 0, i32 3, !dbg !187
  store i64 %col71, ptr %field72, align 8, !dbg !187
  %checker73 = load i64, ptr %checker, align 8, !dbg !187, !tbaa !5
  %s.ptr74 = inttoptr i64 %checker73 to ptr, !dbg !187
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 3, !dbg !187
  %current_dep76 = load i64, ptr %field75, align 8, !dbg !187
  %concat77 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), i64 %current_dep76), !dbg !187
  %concat78 = call i64 @__vela_string_concat(i64 %concat77, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !187
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct62, i32 0, i32 4, !dbg !187
  store i64 %concat78, ptr %field79, align 8, !dbg !187
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct62, i32 0, i32 5, !dbg !187
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64), ptr %field80, align 8, !dbg !187
  %s.ptr81 = inttoptr i64 %call to ptr, !dbg !187
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 2, !dbg !187
  %allowed83 = load i64, ptr %field82, align 8, !dbg !187
  %call84 = call i64 @format_allowed_caps(i64 %allowed83), !dbg !187
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct62, i32 0, i32 6, !dbg !187
  store i64 %call84, ptr %field85, align 8, !dbg !187
  %struct.i6486 = ptrtoint ptr %struct62 to i64, !dbg !187
  %v2 = alloca i64, align 8, !dbg !187
  store i64 %struct.i6486, ptr %v2, align 8, !dbg !187
    #dbg_declare(ptr %v2, !173, !DIExpression(), !188)
  %checker87 = load i64, ptr %checker, align 8, !dbg !187, !tbaa !5
  %s.ptr88 = inttoptr i64 %checker87 to ptr, !dbg !187
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr88, i32 0, i32 1, !dbg !187
  %violations90 = load i64, ptr %field89, align 8, !dbg !187
  %call91 = call i64 @List.push(i64 %violations90, i64 %struct.i6486), !dbg !187
  br label %merge61, !dbg !187

else60:                                           ; preds = %then50
  br label %merge61, !dbg !187

merge61:                                          ; preds = %else60, %then59
  %ifval92 = phi i64 [ %call91, %then59 ], [ 0, %else60 ], !dbg !187
  br label %merge52, !dbg !187
}

define i64 @dep_perm_checker_check_effect(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !189 {
entry:
  %checker = alloca i64, align 8, !dbg !187
  store i64 %0, ptr %checker, align 8, !dbg !187
  %effect_name = alloca i64, align 8, !dbg !187
  store i64 %1, ptr %effect_name, align 8, !dbg !187
  %line = alloca i64, align 8, !dbg !187
  store i64 %2, ptr %line, align 8, !dbg !187
  %col = alloca i64, align 8, !dbg !187
  store i64 %3, ptr %col, align 8, !dbg !187
  %checker1 = load i64, ptr %checker, align 8, !dbg !187, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !187
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !187
  %has_current_dep = load i64, ptr %field, align 8, !dbg !187
  %not.cmp = icmp eq i64 %has_current_dep, 0, !dbg !187
  %not = zext i1 %not.cmp to i64, !dbg !187
  %cond = trunc i64 %not to i1, !dbg !187
  br i1 %cond, label %then, label %else, !dbg !187

then:                                             ; preds = %entry
  ret i64 0, !dbg !192

else:                                             ; preds = %entry
  br label %merge, !dbg !192

merge:                                            ; preds = %else
  %effect_name2 = load i64, ptr %effect_name, align 8, !dbg !193, !tbaa !5
  %call = call i64 @effect_to_capability(i64 %effect_name2), !dbg !193
  %cap = alloca i64, align 8, !dbg !193
  store i64 %call, ptr %cap, align 8, !dbg !193
    #dbg_declare(ptr %cap, !191, !DIExpression(), !194)
  %eq = icmp eq i64 %call, 0, !dbg !193
  %eq.i64 = zext i1 %eq to i64, !dbg !193
  %cond3 = trunc i64 %eq.i64 to i1, !dbg !193
  br i1 %cond3, label %then4, label %else5, !dbg !193

then4:                                            ; preds = %merge
  ret i64 0, !dbg !195

else5:                                            ; preds = %merge
  br label %merge6, !dbg !195

merge6:                                           ; preds = %else5
  %checker7 = load i64, ptr %checker, align 8, !dbg !195, !tbaa !5
  %line8 = load i64, ptr %line, align 8, !dbg !195, !tbaa !5
  %col9 = load i64, ptr %col, align 8, !dbg !195, !tbaa !5
  %call10 = call i64 @dep_perm_checker_check_capability(i64 %checker7, i64 %call, i64 %line8, i64 %col9), !dbg !195
  %eq11 = icmp eq i64 %call, 7, !dbg !195
  %eq.i6412 = zext i1 %eq11 to i64, !dbg !195
  %cond13 = trunc i64 %eq.i6412 to i1, !dbg !195
  br i1 %cond13, label %then14, label %else15, !dbg !195

then14:                                           ; preds = %merge6
  %checker17 = load i64, ptr %checker, align 8, !dbg !195, !tbaa !5
  %line18 = load i64, ptr %line, align 8, !dbg !195, !tbaa !5
  %col19 = load i64, ptr %col, align 8, !dbg !195, !tbaa !5
  %call20 = call i64 @dep_perm_checker_check_trust(i64 %checker17, i64 3, i64 %line18, i64 %col19), !dbg !195
  br label %merge16, !dbg !195

else15:                                           ; preds = %merge6
  br label %merge16, !dbg !195

merge16:                                          ; preds = %else15, %then14
  %ifval = phi i64 [ %call20, %then14 ], [ 0, %else15 ], !dbg !195
  %eq21 = icmp eq i64 %call, 10, !dbg !195
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !195
  %cond23 = trunc i64 %eq.i6422 to i1, !dbg !195
  br i1 %cond23, label %then24, label %else25, !dbg !195

then24:                                           ; preds = %merge16
  %checker27 = load i64, ptr %checker, align 8, !dbg !195, !tbaa !5
  %line28 = load i64, ptr %line, align 8, !dbg !195, !tbaa !5
  %col29 = load i64, ptr %col, align 8, !dbg !195, !tbaa !5
  %call30 = call i64 @dep_perm_checker_check_trust(i64 %checker27, i64 2, i64 %line28, i64 %col29), !dbg !195
  br label %merge26, !dbg !195

else25:                                           ; preds = %merge16
  br label %merge26, !dbg !195

merge26:                                          ; preds = %else25, %then24
  %ifval31 = phi i64 [ %call30, %then24 ], [ 0, %else25 ], !dbg !195
  ret i64 %ifval31, !dbg !195
}

define internal i64 @effect_to_capability(i64 %0) !dbg !196 {
entry:
  %effect_name = alloca i64, align 8, !dbg !195
  store i64 %0, ptr %effect_name, align 8, !dbg !195
  %effect_name1 = load i64, ptr %effect_name, align 8, !dbg !195, !tbaa !5
  %streq = call i64 @str_eq(i64 %effect_name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !195
  %cond = trunc i64 %streq to i1, !dbg !195
  br i1 %cond, label %then, label %else, !dbg !195

then:                                             ; preds = %entry
  ret i64 8, !dbg !197

else:                                             ; preds = %entry
  br label %merge, !dbg !197

merge:                                            ; preds = %else
  %effect_name2 = load i64, ptr %effect_name, align 8, !dbg !197, !tbaa !5
  %streq3 = call i64 @str_eq(i64 %effect_name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !197
  %cond4 = trunc i64 %streq3 to i1, !dbg !197
  br i1 %cond4, label %then5, label %else6, !dbg !197

then5:                                            ; preds = %merge
  ret i64 1, !dbg !198

else6:                                            ; preds = %merge
  br label %merge7, !dbg !198

merge7:                                           ; preds = %else6
  %effect_name8 = load i64, ptr %effect_name, align 8, !dbg !198, !tbaa !5
  %streq9 = call i64 @str_eq(i64 %effect_name8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !198
  %cond10 = trunc i64 %streq9 to i1, !dbg !198
  br i1 %cond10, label %then11, label %else12, !dbg !198

then11:                                           ; preds = %merge7
  ret i64 4, !dbg !199

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !199

merge13:                                          ; preds = %else12
  %effect_name14 = load i64, ptr %effect_name, align 8, !dbg !199, !tbaa !5
  %streq15 = call i64 @str_eq(i64 %effect_name14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !199
  %cond16 = trunc i64 %streq15 to i1, !dbg !199
  br i1 %cond16, label %then17, label %else18, !dbg !199

then17:                                           ; preds = %merge13
  ret i64 5, !dbg !200

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !200

merge19:                                          ; preds = %else18
  %effect_name20 = load i64, ptr %effect_name, align 8, !dbg !200, !tbaa !5
  %streq21 = call i64 @str_eq(i64 %effect_name20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !200
  %cond22 = trunc i64 %streq21 to i1, !dbg !200
  br i1 %cond22, label %then23, label %else24, !dbg !200

then23:                                           ; preds = %merge19
  ret i64 6, !dbg !201

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !201

merge25:                                          ; preds = %else24
  %effect_name26 = load i64, ptr %effect_name, align 8, !dbg !201, !tbaa !5
  %streq27 = call i64 @str_eq(i64 %effect_name26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !201
  %cond28 = trunc i64 %streq27 to i1, !dbg !201
  br i1 %cond28, label %then29, label %else30, !dbg !201

then29:                                           ; preds = %merge25
  ret i64 7, !dbg !202

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !202

merge31:                                          ; preds = %else30
  %effect_name32 = load i64, ptr %effect_name, align 8, !dbg !202, !tbaa !5
  %streq33 = call i64 @str_eq(i64 %effect_name32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !202
  %cond34 = trunc i64 %streq33 to i1, !dbg !202
  br i1 %cond34, label %then35, label %else36, !dbg !202

then35:                                           ; preds = %merge31
  ret i64 9, !dbg !203

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !203

merge37:                                          ; preds = %else36
  %effect_name38 = load i64, ptr %effect_name, align 8, !dbg !203, !tbaa !5
  %streq39 = call i64 @str_eq(i64 %effect_name38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !203
  %cond40 = trunc i64 %streq39 to i1, !dbg !203
  br i1 %cond40, label %then41, label %else42, !dbg !203

then41:                                           ; preds = %merge37
  ret i64 10, !dbg !204

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !204

merge43:                                          ; preds = %else42
  %effect_name44 = load i64, ptr %effect_name, align 8, !dbg !204, !tbaa !5
  %streq45 = call i64 @str_eq(i64 %effect_name44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !204
  %cond46 = trunc i64 %streq45 to i1, !dbg !204
  br i1 %cond46, label %then47, label %else48, !dbg !204

then47:                                           ; preds = %merge43
  ret i64 11, !dbg !205

else48:                                           ; preds = %merge43
  br label %merge49, !dbg !205

merge49:                                          ; preds = %else48
  %effect_name50 = load i64, ptr %effect_name, align 8, !dbg !205, !tbaa !5
  %streq51 = call i64 @str_eq(i64 %effect_name50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !205
  %cond52 = trunc i64 %streq51 to i1, !dbg !205
  br i1 %cond52, label %then53, label %else54, !dbg !205

then53:                                           ; preds = %merge49
  ret i64 2, !dbg !206

else54:                                           ; preds = %merge49
  br label %merge55, !dbg !206

merge55:                                          ; preds = %else54
  %effect_name56 = load i64, ptr %effect_name, align 8, !dbg !206, !tbaa !5
  %streq57 = call i64 @str_eq(i64 %effect_name56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !206
  %cond58 = trunc i64 %streq57 to i1, !dbg !206
  br i1 %cond58, label %then59, label %else60, !dbg !206

then59:                                           ; preds = %merge55
  ret i64 3, !dbg !207

else60:                                           ; preds = %merge55
  br label %merge61, !dbg !207

merge61:                                          ; preds = %else60
  ret i64 0, !dbg !208
}

define i64 @dep_perm_checker_check_import(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !209 {
entry:
  %checker = alloca i64, align 8, !dbg !208
  store i64 %0, ptr %checker, align 8, !dbg !208
  %module_path = alloca i64, align 8, !dbg !208
  store i64 %1, ptr %module_path, align 8, !dbg !208
  %line = alloca i64, align 8, !dbg !208
  store i64 %2, ptr %line, align 8, !dbg !208
  %col = alloca i64, align 8, !dbg !208
  store i64 %3, ptr %col, align 8, !dbg !208
  %checker1 = load i64, ptr %checker, align 8, !dbg !208, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !208
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !208
  %has_current_dep = load i64, ptr %field, align 8, !dbg !208
  %not.cmp = icmp eq i64 %has_current_dep, 0, !dbg !208
  %not = zext i1 %not.cmp to i64, !dbg !208
  %cond = trunc i64 %not to i1, !dbg !208
  br i1 %cond, label %then, label %else, !dbg !208

then:                                             ; preds = %entry
  ret i64 0, !dbg !212

else:                                             ; preds = %entry
  br label %merge, !dbg !212

merge:                                            ; preds = %else
  %module_path2 = load i64, ptr %module_path, align 8, !dbg !213, !tbaa !5
  %call = call i64 @module_to_capability(i64 %module_path2), !dbg !213
  %cap = alloca i64, align 8, !dbg !213
  store i64 %call, ptr %cap, align 8, !dbg !213
    #dbg_declare(ptr %cap, !211, !DIExpression(), !214)
  %eq = icmp eq i64 %call, 0, !dbg !213
  %eq.i64 = zext i1 %eq to i64, !dbg !213
  %cond3 = trunc i64 %eq.i64 to i1, !dbg !213
  br i1 %cond3, label %then4, label %else5, !dbg !213

then4:                                            ; preds = %merge
  ret i64 0, !dbg !215

else5:                                            ; preds = %merge
  br label %merge6, !dbg !215

merge6:                                           ; preds = %else5
  %checker7 = load i64, ptr %checker, align 8, !dbg !215, !tbaa !5
  %line8 = load i64, ptr %line, align 8, !dbg !215, !tbaa !5
  %col9 = load i64, ptr %col, align 8, !dbg !215, !tbaa !5
  %call10 = call i64 @dep_perm_checker_check_capability(i64 %checker7, i64 %call, i64 %line8, i64 %col9), !dbg !215
  ret i64 %call10, !dbg !215
}

define internal i64 @module_to_capability(i64 %0) !dbg !216 {
entry:
  %module_path = alloca i64, align 8, !dbg !215
  store i64 %0, ptr %module_path, align 8, !dbg !215
  %module_path1 = load i64, ptr %module_path, align 8, !dbg !215, !tbaa !5
  %streq = call i64 @str_eq(i64 %module_path1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !215
  %cond = trunc i64 %streq to i1, !dbg !215
  br i1 %cond, label %then, label %else, !dbg !215

then:                                             ; preds = %entry
  ret i64 2, !dbg !217

else:                                             ; preds = %entry
  br label %merge, !dbg !217

merge:                                            ; preds = %else
  %module_path2 = load i64, ptr %module_path, align 8, !dbg !217, !tbaa !5
  %streq3 = call i64 @str_eq(i64 %module_path2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !217
  %cond4 = trunc i64 %streq3 to i1, !dbg !217
  br i1 %cond4, label %then5, label %else6, !dbg !217

then5:                                            ; preds = %merge
  ret i64 3, !dbg !218

else6:                                            ; preds = %merge
  br label %merge7, !dbg !218

merge7:                                           ; preds = %else6
  %module_path8 = load i64, ptr %module_path, align 8, !dbg !218, !tbaa !5
  %streq9 = call i64 @str_eq(i64 %module_path8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !218
  %cond10 = trunc i64 %streq9 to i1, !dbg !218
  br i1 %cond10, label %then11, label %else12, !dbg !218

then11:                                           ; preds = %merge7
  ret i64 5, !dbg !219

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !219

merge13:                                          ; preds = %else12
  %module_path14 = load i64, ptr %module_path, align 8, !dbg !219, !tbaa !5
  %streq15 = call i64 @str_eq(i64 %module_path14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !219
  %cond16 = trunc i64 %streq15 to i1, !dbg !219
  br i1 %cond16, label %then17, label %else18, !dbg !219

then17:                                           ; preds = %merge13
  ret i64 6, !dbg !220

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !220

merge19:                                          ; preds = %else18
  %module_path20 = load i64, ptr %module_path, align 8, !dbg !220, !tbaa !5
  %streq21 = call i64 @str_eq(i64 %module_path20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !220
  %cond22 = trunc i64 %streq21 to i1, !dbg !220
  br i1 %cond22, label %then23, label %else24, !dbg !220

then23:                                           ; preds = %merge19
  ret i64 1, !dbg !221

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !221

merge25:                                          ; preds = %else24
  %module_path26 = load i64, ptr %module_path, align 8, !dbg !221, !tbaa !5
  %streq27 = call i64 @str_eq(i64 %module_path26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !221
  %cond28 = trunc i64 %streq27 to i1, !dbg !221
  br i1 %cond28, label %then29, label %else30, !dbg !221

then29:                                           ; preds = %merge25
  ret i64 4, !dbg !222

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !222

merge31:                                          ; preds = %else30
  %module_path32 = load i64, ptr %module_path, align 8, !dbg !222, !tbaa !5
  %streq33 = call i64 @str_eq(i64 %module_path32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !222
  %cond34 = trunc i64 %streq33 to i1, !dbg !222
  br i1 %cond34, label %then35, label %else36, !dbg !222

then35:                                           ; preds = %merge31
  ret i64 8, !dbg !223

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !223

merge37:                                          ; preds = %else36
  %module_path38 = load i64, ptr %module_path, align 8, !dbg !223, !tbaa !5
  %streq39 = call i64 @str_eq(i64 %module_path38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !223
  %cond40 = trunc i64 %streq39 to i1, !dbg !223
  br i1 %cond40, label %then41, label %else42, !dbg !223

then41:                                           ; preds = %merge37
  ret i64 7, !dbg !224

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !224

merge43:                                          ; preds = %else42
  %module_path44 = load i64, ptr %module_path, align 8, !dbg !224, !tbaa !5
  %streq45 = call i64 @str_eq(i64 %module_path44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !224
  %cond46 = trunc i64 %streq45 to i1, !dbg !224
  br i1 %cond46, label %then47, label %else48, !dbg !224

then47:                                           ; preds = %merge43
  ret i64 11, !dbg !225

else48:                                           ; preds = %merge43
  br label %merge49, !dbg !225

merge49:                                          ; preds = %else48
  %module_path50 = load i64, ptr %module_path, align 8, !dbg !225, !tbaa !5
  %streq51 = call i64 @str_eq(i64 %module_path50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !225
  %cond52 = trunc i64 %streq51 to i1, !dbg !225
  br i1 %cond52, label %then53, label %else54, !dbg !225

then53:                                           ; preds = %merge49
  ret i64 9, !dbg !226

else54:                                           ; preds = %merge49
  br label %merge55, !dbg !226

merge55:                                          ; preds = %else54
  %module_path56 = load i64, ptr %module_path, align 8, !dbg !226, !tbaa !5
  %streq57 = call i64 @str_eq(i64 %module_path56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !226
  %cond58 = trunc i64 %streq57 to i1, !dbg !226
  br i1 %cond58, label %then59, label %else60, !dbg !226

then59:                                           ; preds = %merge55
  ret i64 10, !dbg !227

else60:                                           ; preds = %merge55
  br label %merge61, !dbg !227

merge61:                                          ; preds = %else60
  ret i64 0, !dbg !228
}

define i64 @dep_perm_checker_validate(i64 %0) !dbg !229 {
entry:
  %checker = alloca i64, align 8, !dbg !228
  store i64 %0, ptr %checker, align 8, !dbg !228
  %checker1 = load i64, ptr %checker, align 8, !dbg !238, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !238
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !238
  %permissions = load i64, ptr %field, align 8, !dbg !238
  %call = call i64 @List.len(i64 %permissions), !dbg !238
  %len = alloca i64, align 8, !dbg !238
  store i64 %call, ptr %len, align 8, !dbg !238
    #dbg_declare(ptr %len, !231, !DIExpression(), !239)
  %i = alloca i64, align 8, !dbg !240
  store i64 0, ptr %i, align 8, !dbg !240, !tbaa !5
    #dbg_declare(ptr %i, !232, !DIExpression(), !241)
  br label %while.cond, !dbg !242

while.cond:                                       ; preds = %merge52, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !242, !tbaa !5
  %lt = icmp slt i64 %i2, %call, !dbg !242
  %lt.i64 = zext i1 %lt to i64, !dbg !242
  %cond = trunc i64 %lt.i64 to i1, !dbg !242
  br i1 %cond, label %while.body, label %while.end, !dbg !242

while.body:                                       ; preds = %while.cond
  %checker3 = load i64, ptr %checker, align 8, !dbg !243, !tbaa !5
  %s.ptr4 = inttoptr i64 %checker3 to ptr, !dbg !243
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !243
  %permissions6 = load i64, ptr %field5, align 8, !dbg !243
  %i7 = load i64, ptr %i, align 8, !dbg !243, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %permissions6, i64 %i7), !dbg !243
  %perm = alloca i64, align 8, !dbg !243
  store i64 %tget, ptr %perm, align 8, !dbg !243
    #dbg_declare(ptr %perm, !233, !DIExpression(), !244)
  %s.ptr8 = inttoptr i64 %tget to ptr, !dbg !245
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 3, !dbg !245
  %trust_restriction = load i64, ptr %field9, align 8, !dbg !245
  %call10 = call i64 @trust_restriction_rank(i64 %trust_restriction), !dbg !245
  %max_rank = alloca i64, align 8, !dbg !245
  store i64 %call10, ptr %max_rank, align 8, !dbg !245
    #dbg_declare(ptr %max_rank, !234, !DIExpression(), !246)
  %s.ptr11 = inttoptr i64 %tget to ptr, !dbg !247
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 3, !dbg !247
  %trust_restriction13 = load i64, ptr %field12, align 8, !dbg !247
  %call14 = call i64 @trust_restriction_name(i64 %trust_restriction13), !dbg !247
  %max_name = alloca i64, align 8, !dbg !247
  store i64 %call14, ptr %max_name, align 8, !dbg !247
    #dbg_declare(ptr %max_name, !235, !DIExpression(), !248)
  %s.ptr15 = inttoptr i64 %tget to ptr, !dbg !247
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 2, !dbg !247
  %allowed = load i64, ptr %field16, align 8, !dbg !247
  %call17 = call i64 @capability_set_has(i64 %allowed, i64 7), !dbg !247
  %cond18 = trunc i64 %call17 to i1, !dbg !247
  br i1 %cond18, label %then, label %else, !dbg !247

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !249

then:                                             ; preds = %while.body
  %lt19 = icmp slt i64 %call10, 3, !dbg !247
  %lt.i6420 = zext i1 %lt19 to i64, !dbg !247
  %cond21 = trunc i64 %lt.i6420 to i1, !dbg !247
  br i1 %cond21, label %then22, label %else23, !dbg !247

else:                                             ; preds = %while.body
  br label %merge, !dbg !250

merge:                                            ; preds = %else, %merge24
  %ifval44 = phi i64 [ %ifval, %merge24 ], [ 0, %else ], !dbg !250
  %s.ptr45 = inttoptr i64 %tget to ptr, !dbg !250
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 2, !dbg !250
  %allowed47 = load i64, ptr %field46, align 8, !dbg !250
  %call48 = call i64 @capability_set_has(i64 %allowed47, i64 10), !dbg !250
  %cond49 = trunc i64 %call48 to i1, !dbg !250
  br i1 %cond49, label %then50, label %else51, !dbg !250

then22:                                           ; preds = %then
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !250
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !250
  store i64 4, ptr %field25, align 8, !dbg !250
  %s.ptr26 = inttoptr i64 %tget to ptr, !dbg !250
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 0, !dbg !250
  %dep_name = load i64, ptr %field27, align 8, !dbg !250
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !250
  store i64 %dep_name, ptr %field28, align 8, !dbg !250
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !250
  store i64 0, ptr %field29, align 8, !dbg !250
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !250
  store i64 0, ptr %field30, align 8, !dbg !250
  %s.ptr31 = inttoptr i64 %tget to ptr, !dbg !250
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 0, !dbg !250
  %dep_name33 = load i64, ptr %field32, align 8, !dbg !250
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64), i64 %dep_name33), !dbg !250
  %concat34 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !250
  %concat35 = call i64 @__vela_string_concat(i64 %concat34, i64 %call14), !dbg !250
  %concat36 = call i64 @__vela_string_concat(i64 %concat35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !250
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !250
  store i64 %concat36, ptr %field37, align 8, !dbg !250
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !250
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64), ptr %field38, align 8, !dbg !250
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !250
  store i64 %call14, ptr %field39, align 8, !dbg !250
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !250
  %w = alloca i64, align 8, !dbg !250
  store i64 %struct.i64, ptr %w, align 8, !dbg !250
    #dbg_declare(ptr %w, !236, !DIExpression(), !251)
  %checker40 = load i64, ptr %checker, align 8, !dbg !250, !tbaa !5
  %s.ptr41 = inttoptr i64 %checker40 to ptr, !dbg !250
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 1, !dbg !250
  %violations = load i64, ptr %field42, align 8, !dbg !250
  %call43 = call i64 @List.push(i64 %violations, i64 %struct.i64), !dbg !250
  br label %merge24, !dbg !250

else23:                                           ; preds = %then
  br label %merge24, !dbg !250

merge24:                                          ; preds = %else23, %then22
  %ifval = phi i64 [ %call43, %then22 ], [ 0, %else23 ], !dbg !250
  br label %merge, !dbg !250

then50:                                           ; preds = %merge
  %lt53 = icmp slt i64 %call10, 2, !dbg !250
  %lt.i6454 = zext i1 %lt53 to i64, !dbg !250
  %cond55 = trunc i64 %lt.i6454 to i1, !dbg !250
  br i1 %cond55, label %then56, label %else57, !dbg !250

else51:                                           ; preds = %merge
  br label %merge52, !dbg !252

merge52:                                          ; preds = %else51, %merge58
  %ifval85 = phi i64 [ %ifval84, %merge58 ], [ 0, %else51 ], !dbg !252
  %i86 = load i64, ptr %i, align 8, !dbg !249, !tbaa !5
  %add = add i64 %i86, 1, !dbg !249
  store i64 %add, ptr %i, align 8, !dbg !249, !tbaa !5
  br label %while.cond, !dbg !249

then56:                                           ; preds = %then50
  %struct59 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !252
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct59, i32 0, i32 0, !dbg !252
  store i64 1, ptr %field60, align 8, !dbg !252
  %s.ptr61 = inttoptr i64 %tget to ptr, !dbg !252
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 0, !dbg !252
  %dep_name63 = load i64, ptr %field62, align 8, !dbg !252
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct59, i32 0, i32 1, !dbg !252
  store i64 %dep_name63, ptr %field64, align 8, !dbg !252
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct59, i32 0, i32 2, !dbg !252
  store i64 0, ptr %field65, align 8, !dbg !252
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct59, i32 0, i32 3, !dbg !252
  store i64 0, ptr %field66, align 8, !dbg !252
  %s.ptr67 = inttoptr i64 %tget to ptr, !dbg !252
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr67, i32 0, i32 0, !dbg !252
  %dep_name69 = load i64, ptr %field68, align 8, !dbg !252
  %concat70 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64), i64 %dep_name69), !dbg !252
  %concat71 = call i64 @__vela_string_concat(i64 %concat70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !252
  %concat72 = call i64 @__vela_string_concat(i64 %concat71, i64 %call14), !dbg !252
  %concat73 = call i64 @__vela_string_concat(i64 %concat72, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !252
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct59, i32 0, i32 4, !dbg !252
  store i64 %concat73, ptr %field74, align 8, !dbg !252
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct59, i32 0, i32 5, !dbg !252
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64), ptr %field75, align 8, !dbg !252
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct59, i32 0, i32 6, !dbg !252
  store i64 %call14, ptr %field76, align 8, !dbg !252
  %struct.i6477 = ptrtoint ptr %struct59 to i64, !dbg !252
  %w78 = alloca i64, align 8, !dbg !252
  store i64 %struct.i6477, ptr %w78, align 8, !dbg !252
    #dbg_declare(ptr %w78, !237, !DIExpression(), !253)
  %checker79 = load i64, ptr %checker, align 8, !dbg !252, !tbaa !5
  %s.ptr80 = inttoptr i64 %checker79 to ptr, !dbg !252
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr80, i32 0, i32 1, !dbg !252
  %violations82 = load i64, ptr %field81, align 8, !dbg !252
  %call83 = call i64 @List.push(i64 %violations82, i64 %struct.i6477), !dbg !252
  br label %merge58, !dbg !252

else57:                                           ; preds = %then50
  br label %merge58, !dbg !252

merge58:                                          ; preds = %else57, %then56
  %ifval84 = phi i64 [ %call83, %then56 ], [ 0, %else57 ], !dbg !252
  br label %merge52, !dbg !252
}

define i64 @dep_perm_checker_violation_count(i64 %0) !dbg !254 {
entry:
  %checker = alloca i64, align 8, !dbg !249
  store i64 %0, ptr %checker, align 8, !dbg !249
  %checker1 = load i64, ptr %checker, align 8, !dbg !255, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !255
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !255
  %violations = load i64, ptr %field, align 8, !dbg !255
  %call = call i64 @List.len(i64 %violations), !dbg !255
  ret i64 %call, !dbg !255
}

define i64 @dep_perm_checker_warning_count(i64 %0) !dbg !256 {
entry:
  %checker = alloca i64, align 8, !dbg !255
  store i64 %0, ptr %checker, align 8, !dbg !255
  %checker1 = load i64, ptr %checker, align 8, !dbg !257, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !257
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !257
  %warnings = load i64, ptr %field, align 8, !dbg !257
  %call = call i64 @List.len(i64 %warnings), !dbg !257
  ret i64 %call, !dbg !257
}

define i64 @dep_perm_checker_has_violations(i64 %0) !dbg !258 {
entry:
  %checker = alloca i64, align 8, !dbg !257
  store i64 %0, ptr %checker, align 8, !dbg !257
  %checker1 = load i64, ptr %checker, align 8, !dbg !257, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !257
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !257
  %violations = load i64, ptr %field, align 8, !dbg !257
  %call = call i64 @List.len(i64 %violations), !dbg !257
  %gt = icmp sgt i64 %call, 0, !dbg !257
  %gt.i64 = zext i1 %gt to i64, !dbg !257
  %cond = trunc i64 %gt.i64 to i1, !dbg !257
  br i1 %cond, label %then, label %else, !dbg !257

then:                                             ; preds = %entry
  ret i64 1, !dbg !259

else:                                             ; preds = %entry
  br label %merge, !dbg !259

merge:                                            ; preds = %else
  ret i64 0, !dbg !260
}

define i64 @dep_perm_checker_summary(i64 %0) !dbg !261 {
entry:
  %checker = alloca i64, align 8, !dbg !260
  store i64 %0, ptr %checker, align 8, !dbg !260
  %checker1 = load i64, ptr %checker, align 8, !dbg !266, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !266
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !266
  %violations = load i64, ptr %field, align 8, !dbg !266
  %call = call i64 @List.len(i64 %violations), !dbg !266
  %v_count = alloca i64, align 8, !dbg !266
  store i64 %call, ptr %v_count, align 8, !dbg !266
    #dbg_declare(ptr %v_count, !263, !DIExpression(), !267)
  %checker2 = load i64, ptr %checker, align 8, !dbg !268, !tbaa !5
  %s.ptr3 = inttoptr i64 %checker2 to ptr, !dbg !268
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !268
  %warnings = load i64, ptr %field4, align 8, !dbg !268
  %call5 = call i64 @List.len(i64 %warnings), !dbg !268
  %w_count = alloca i64, align 8, !dbg !268
  store i64 %call5, ptr %w_count, align 8, !dbg !268
    #dbg_declare(ptr %w_count, !264, !DIExpression(), !269)
  %checker6 = load i64, ptr %checker, align 8, !dbg !270, !tbaa !5
  %s.ptr7 = inttoptr i64 %checker6 to ptr, !dbg !270
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !270
  %permissions = load i64, ptr %field8, align 8, !dbg !270
  %call9 = call i64 @List.len(i64 %permissions), !dbg !270
  %p_count = alloca i64, align 8, !dbg !270
  store i64 %call9, ptr %p_count, align 8, !dbg !270
    #dbg_declare(ptr %p_count, !265, !DIExpression(), !271)
  %istr = call i64 @__vela_i64_to_string(i64 %call9), !dbg !272
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64), i64 %istr), !dbg !272
  %concat10 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !272
  %istr11 = call i64 @__vela_i64_to_string(i64 %call), !dbg !272
  %concat12 = call i64 @__vela_string_concat(i64 %concat10, i64 %istr11), !dbg !272
  %concat13 = call i64 @__vela_string_concat(i64 %concat12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !272
  %istr14 = call i64 @__vela_i64_to_string(i64 %call5), !dbg !272
  %concat15 = call i64 @__vela_string_concat(i64 %concat13, i64 %istr14), !dbg !272
  %concat16 = call i64 @__vela_string_concat(i64 %concat15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !272
  ret i64 %concat16, !dbg !272
}

declare i64 @__vela_i64_to_string(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/dep_perms.vl", directory: ".")
!2 = distinct !DISubprogram(name: "capability_name", linkageName: "capability_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 84, column: 26, scope: !2)
!10 = !DILocation(line: 85, column: 25, scope: !2)
!11 = !DILocation(line: 86, column: 30, scope: !2)
!12 = !DILocation(line: 87, column: 31, scope: !2)
!13 = !DILocation(line: 88, column: 24, scope: !2)
!14 = !DILocation(line: 89, column: 29, scope: !2)
!15 = !DILocation(line: 90, column: 30, scope: !2)
!16 = !DILocation(line: 91, column: 25, scope: !2)
!17 = !DILocation(line: 92, column: 24, scope: !2)
!18 = !DILocation(line: 93, column: 27, scope: !2)
!19 = !DILocation(line: 94, column: 29, scope: !2)
!20 = !DILocation(line: 95, column: 29, scope: !2)
!21 = !DILocation(line: 96, column: 5, scope: !2)
!22 = distinct !DISubprogram(name: "capability_from_name", linkageName: "capability_from_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 100, column: 25, scope: !22)
!24 = !DILocation(line: 101, column: 24, scope: !22)
!25 = !DILocation(line: 102, column: 29, scope: !22)
!26 = !DILocation(line: 103, column: 30, scope: !22)
!27 = !DILocation(line: 104, column: 23, scope: !22)
!28 = !DILocation(line: 105, column: 28, scope: !22)
!29 = !DILocation(line: 106, column: 29, scope: !22)
!30 = !DILocation(line: 107, column: 24, scope: !22)
!31 = !DILocation(line: 108, column: 23, scope: !22)
!32 = !DILocation(line: 109, column: 26, scope: !22)
!33 = !DILocation(line: 110, column: 28, scope: !22)
!34 = !DILocation(line: 111, column: 28, scope: !22)
!35 = !DILocation(line: 112, column: 5, scope: !22)
!36 = distinct !DISubprogram(name: "trust_restriction_rank", linkageName: "trust_restriction_rank", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = !DILocation(line: 120, column: 35, scope: !36)
!38 = !DILocation(line: 117, column: 36, scope: !36)
!39 = !DILocation(line: 118, column: 40, scope: !36)
!40 = !DILocation(line: 119, column: 39, scope: !36)
!41 = distinct !DISubprogram(name: "trust_restriction_name", linkageName: "trust_restriction_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!42 = !DILocation(line: 129, column: 35, scope: !41)
!43 = !DILocation(line: 126, column: 36, scope: !41)
!44 = !DILocation(line: 127, column: 40, scope: !41)
!45 = !DILocation(line: 128, column: 39, scope: !41)
!46 = distinct !DISubprogram(name: "trust_restriction_from_rank", linkageName: "trust_restriction_from_rank", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 134, column: 20, scope: !46)
!48 = !DILocation(line: 135, column: 20, scope: !46)
!49 = !DILocation(line: 136, column: 20, scope: !46)
!50 = !DILocation(line: 137, column: 5, scope: !46)
!51 = distinct !DISubprogram(name: "dep_violation_kind_name", linkageName: "dep_violation_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!52 = !DILocation(line: 147, column: 55, scope: !51)
!53 = !DILocation(line: 142, column: 52, scope: !51)
!54 = !DILocation(line: 143, column: 49, scope: !51)
!55 = !DILocation(line: 144, column: 56, scope: !51)
!56 = !DILocation(line: 145, column: 56, scope: !51)
!57 = !DILocation(line: 146, column: 52, scope: !51)
!58 = distinct !DISubprogram(name: "capability_set_new", linkageName: "capability_set_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!59 = !DILocation(line: 152, column: 5, scope: !58)
!60 = distinct !DISubprogram(name: "capability_set_add", linkageName: "capability_set_add", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!61 = !DILocation(line: 160, column: 9, scope: !60)
!62 = !DILocation(line: 163, column: 15, scope: !60)
!63 = distinct !DISubprogram(name: "capability_set_has", linkageName: "capability_set_has", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !64)
!64 = !{!65, !67}
!65 = !DILocalVariable(name: "len", scope: !63, file: !1, line: 167, type: !66)
!66 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!67 = !DILocalVariable(name: "i", scope: !63, file: !1, line: 168, type: !66)
!68 = !DILocation(line: 167, column: 5, scope: !63)
!69 = !DILocation(line: 167, scope: !63)
!70 = !DILocation(line: 168, column: 5, scope: !63)
!71 = !DILocation(line: 168, scope: !63)
!72 = !DILocation(line: 169, column: 5, scope: !63)
!73 = !DILocation(line: 175, column: 5, scope: !63)
!74 = !DILocation(line: 171, column: 13, scope: !63)
!75 = !DILocation(line: 173, column: 11, scope: !63)
!76 = distinct !DISubprogram(name: "capability_set_is_empty", linkageName: "capability_set_is_empty", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!77 = !DILocation(line: 180, column: 9, scope: !76)
!78 = !DILocation(line: 182, column: 5, scope: !76)
!79 = distinct !DISubprogram(name: "capability_implies", linkageName: "capability_implies", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!80 = !DILocation(line: 188, column: 34, scope: !79)
!81 = !DILocation(line: 191, column: 41, scope: !79)
!82 = !DILocation(line: 190, column: 40, scope: !79)
!83 = !DILocation(line: 195, column: 40, scope: !79)
!84 = !DILocation(line: 197, column: 5, scope: !79)
!85 = !DILocation(line: 194, column: 39, scope: !79)
!86 = distinct !DISubprogram(name: "capability_set_allows", linkageName: "capability_set_allows", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !87)
!87 = !{!88, !89}
!88 = !DILocalVariable(name: "len", scope: !86, file: !1, line: 202, type: !66)
!89 = !DILocalVariable(name: "i", scope: !86, file: !1, line: 203, type: !66)
!90 = !DILocation(line: 201, column: 39, scope: !86)
!91 = !DILocation(line: 202, column: 5, scope: !86)
!92 = !DILocation(line: 202, scope: !86)
!93 = !DILocation(line: 203, column: 5, scope: !86)
!94 = !DILocation(line: 203, scope: !86)
!95 = !DILocation(line: 204, column: 5, scope: !86)
!96 = !DILocation(line: 210, column: 5, scope: !86)
!97 = !DILocation(line: 206, column: 13, scope: !86)
!98 = !DILocation(line: 208, column: 11, scope: !86)
!99 = distinct !DISubprogram(name: "format_allowed_caps", linkageName: "format_allowed_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !100)
!100 = !{!101, !102}
!101 = !DILocalVariable(name: "result", scope: !99, file: !1, line: 215, type: !66)
!102 = !DILocalVariable(name: "i", scope: !99, file: !1, line: 216, type: !66)
!103 = !DILocation(line: 214, column: 25, scope: !99)
!104 = !DILocation(line: 215, column: 5, scope: !99)
!105 = !DILocation(line: 215, scope: !99)
!106 = !DILocation(line: 216, column: 5, scope: !99)
!107 = !DILocation(line: 216, scope: !99)
!108 = !DILocation(line: 217, column: 5, scope: !99)
!109 = !DILocation(line: 222, column: 5, scope: !99)
!110 = !DILocation(line: 218, column: 28, scope: !99)
!111 = !DILocation(line: 219, column: 23, scope: !99)
!112 = !DILocation(line: 220, column: 11, scope: !99)
!113 = distinct !DISubprogram(name: "dep_perm_checker_new", linkageName: "dep_perm_checker_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!114 = !DILocation(line: 226, column: 5, scope: !113)
!115 = distinct !DISubprogram(name: "dep_perm_checker_register", linkageName: "dep_perm_checker_register", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !116)
!116 = !{!117}
!117 = !DILocalVariable(name: "perm", scope: !115, file: !1, line: 236, type: !66)
!118 = !DILocation(line: 236, column: 5, scope: !115)
!119 = !{!120, !120, i64 0}
!120 = !{!"vela_ptr", !7, i64 0}
!121 = !DILocation(line: 236, scope: !115)
!122 = distinct !DISubprogram(name: "dep_perm_checker_enter_dep", linkageName: "dep_perm_checker_enter_dep", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!123 = !DILocation(line: 247, column: 25, scope: !122)
!124 = !DILocation(line: 248, column: 29, scope: !122)
!125 = distinct !DISubprogram(name: "dep_perm_checker_exit_dep", linkageName: "dep_perm_checker_exit_dep", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!126 = !DILocation(line: 252, column: 25, scope: !125)
!127 = !DILocation(line: 253, column: 29, scope: !125)
!128 = distinct !DISubprogram(name: "dep_perm_checker_get_dep_permission", linkageName: "dep_perm_checker_get_dep_permission", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !129)
!129 = !{!130, !131, !132}
!130 = !DILocalVariable(name: "len", scope: !128, file: !1, line: 257, type: !66)
!131 = !DILocalVariable(name: "i", scope: !128, file: !1, line: 258, type: !66)
!132 = !DILocalVariable(name: "perm", scope: !128, file: !1, line: 260, type: !66)
!133 = !DILocation(line: 257, column: 5, scope: !128)
!134 = !DILocation(line: 257, scope: !128)
!135 = !DILocation(line: 258, column: 5, scope: !128)
!136 = !DILocation(line: 258, scope: !128)
!137 = !DILocation(line: 259, column: 5, scope: !128)
!138 = !DILocation(line: 260, column: 9, scope: !128)
!139 = !DILocation(line: 260, scope: !128)
!140 = !DILocation(line: 266, column: 5, scope: !128)
!141 = !DILocation(line: 262, column: 13, scope: !128)
!142 = !DILocation(line: 264, column: 11, scope: !128)
!143 = distinct !DISubprogram(name: "find_current_perm", linkageName: "find_current_perm", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!144 = !DILocation(line: 277, column: 9, scope: !143)
!145 = !DILocation(line: 285, column: 5, scope: !143)
!146 = distinct !DISubprogram(name: "dep_perm_checker_check_capability", linkageName: "dep_perm_checker_check_capability", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !147)
!147 = !{!148, !149, !150, !151, !152}
!148 = !DILocalVariable(name: "perm", scope: !146, file: !1, line: 290, type: !66)
!149 = !DILocalVariable(name: "cap_name", scope: !146, file: !1, line: 291, type: !66)
!150 = !DILocalVariable(name: "v", scope: !146, file: !1, line: 293, type: !66)
!151 = !DILocalVariable(name: "allowed_str", scope: !146, file: !1, line: 306, type: !66)
!152 = !DILocalVariable(name: "v", scope: !146, file: !1, line: 307, type: !66)
!153 = !DILocation(line: 289, column: 38, scope: !146)
!154 = !DILocation(line: 290, column: 5, scope: !146)
!155 = !DILocation(line: 290, scope: !146)
!156 = !DILocation(line: 291, column: 5, scope: !146)
!157 = !DILocation(line: 291, scope: !146)
!158 = !DILocation(line: 293, column: 9, scope: !146)
!159 = !DILocation(line: 293, scope: !146)
!160 = !DILocation(line: 303, column: 9, scope: !146)
!161 = !DILocation(line: 306, column: 9, scope: !146)
!162 = !DILocation(line: 306, scope: !146)
!163 = !DILocation(line: 307, column: 9, scope: !146)
!164 = !DILocation(line: 307, scope: !146)
!165 = distinct !DISubprogram(name: "dep_perm_checker_check_trust", linkageName: "dep_perm_checker_check_trust", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !166)
!166 = !{!167, !168, !169, !170, !171, !172, !173}
!167 = !DILocalVariable(name: "perm", scope: !165, file: !1, line: 323, type: !66)
!168 = !DILocalVariable(name: "max_rank", scope: !165, file: !1, line: 324, type: !66)
!169 = !DILocalVariable(name: "max_name", scope: !165, file: !1, line: 326, type: !66)
!170 = !DILocalVariable(name: "req_tr", scope: !165, file: !1, line: 327, type: !66)
!171 = !DILocalVariable(name: "req_name", scope: !165, file: !1, line: 328, type: !66)
!172 = !DILocalVariable(name: "v", scope: !165, file: !1, line: 329, type: !66)
!173 = !DILocalVariable(name: "v2", scope: !165, file: !1, line: 343, type: !66)
!174 = !DILocation(line: 322, column: 38, scope: !165)
!175 = !DILocation(line: 323, column: 5, scope: !165)
!176 = !DILocation(line: 323, scope: !165)
!177 = !DILocation(line: 324, column: 5, scope: !165)
!178 = !DILocation(line: 324, scope: !165)
!179 = !DILocation(line: 326, column: 9, scope: !165)
!180 = !DILocation(line: 326, scope: !165)
!181 = !DILocation(line: 327, column: 9, scope: !165)
!182 = !DILocation(line: 327, scope: !165)
!183 = !DILocation(line: 328, column: 9, scope: !165)
!184 = !DILocation(line: 328, scope: !165)
!185 = !DILocation(line: 329, column: 9, scope: !165)
!186 = !DILocation(line: 329, scope: !165)
!187 = !DILocation(line: 343, column: 17, scope: !165)
!188 = !DILocation(line: 343, scope: !165)
!189 = distinct !DISubprogram(name: "dep_perm_checker_check_effect", linkageName: "dep_perm_checker_check_effect", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !190)
!190 = !{!191}
!191 = !DILocalVariable(name: "cap", scope: !189, file: !1, line: 360, type: !66)
!192 = !DILocation(line: 359, column: 38, scope: !189)
!193 = !DILocation(line: 360, column: 5, scope: !189)
!194 = !DILocation(line: 360, scope: !189)
!195 = !DILocation(line: 361, column: 26, scope: !189)
!196 = distinct !DISubprogram(name: "effect_to_capability", linkageName: "effect_to_capability", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!197 = !DILocation(line: 373, column: 30, scope: !196)
!198 = !DILocation(line: 374, column: 31, scope: !196)
!199 = !DILocation(line: 375, column: 30, scope: !196)
!200 = !DILocation(line: 376, column: 35, scope: !196)
!201 = !DILocation(line: 377, column: 36, scope: !196)
!202 = !DILocation(line: 378, column: 31, scope: !196)
!203 = !DILocation(line: 379, column: 33, scope: !196)
!204 = !DILocation(line: 380, column: 35, scope: !196)
!205 = !DILocation(line: 381, column: 35, scope: !196)
!206 = !DILocation(line: 382, column: 36, scope: !196)
!207 = !DILocation(line: 383, column: 37, scope: !196)
!208 = !DILocation(line: 384, column: 5, scope: !196)
!209 = distinct !DISubprogram(name: "dep_perm_checker_check_import", linkageName: "dep_perm_checker_check_import", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !210)
!210 = !{!211}
!211 = !DILocalVariable(name: "cap", scope: !209, file: !1, line: 389, type: !66)
!212 = !DILocation(line: 388, column: 38, scope: !209)
!213 = !DILocation(line: 389, column: 5, scope: !209)
!214 = !DILocation(line: 389, scope: !209)
!215 = !DILocation(line: 390, column: 26, scope: !209)
!216 = distinct !DISubprogram(name: "module_to_capability", linkageName: "module_to_capability", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!217 = !DILocation(line: 395, column: 40, scope: !216)
!218 = !DILocation(line: 396, column: 41, scope: !216)
!219 = !DILocation(line: 397, column: 39, scope: !216)
!220 = !DILocation(line: 398, column: 40, scope: !216)
!221 = !DILocation(line: 399, column: 35, scope: !216)
!222 = !DILocation(line: 400, column: 34, scope: !216)
!223 = !DILocation(line: 401, column: 34, scope: !216)
!224 = !DILocation(line: 402, column: 35, scope: !216)
!225 = !DILocation(line: 403, column: 39, scope: !216)
!226 = !DILocation(line: 404, column: 37, scope: !216)
!227 = !DILocation(line: 405, column: 39, scope: !216)
!228 = !DILocation(line: 406, column: 5, scope: !216)
!229 = distinct !DISubprogram(name: "dep_perm_checker_validate", linkageName: "dep_perm_checker_validate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !230)
!230 = !{!231, !232, !233, !234, !235, !236, !237}
!231 = !DILocalVariable(name: "len", scope: !229, file: !1, line: 410, type: !66)
!232 = !DILocalVariable(name: "i", scope: !229, file: !1, line: 411, type: !66)
!233 = !DILocalVariable(name: "perm", scope: !229, file: !1, line: 413, type: !66)
!234 = !DILocalVariable(name: "max_rank", scope: !229, file: !1, line: 414, type: !66)
!235 = !DILocalVariable(name: "max_name", scope: !229, file: !1, line: 415, type: !66)
!236 = !DILocalVariable(name: "w", scope: !229, file: !1, line: 418, type: !66)
!237 = !DILocalVariable(name: "w", scope: !229, file: !1, line: 431, type: !66)
!238 = !DILocation(line: 410, column: 5, scope: !229)
!239 = !DILocation(line: 410, scope: !229)
!240 = !DILocation(line: 411, column: 5, scope: !229)
!241 = !DILocation(line: 411, scope: !229)
!242 = !DILocation(line: 412, column: 5, scope: !229)
!243 = !DILocation(line: 413, column: 9, scope: !229)
!244 = !DILocation(line: 413, scope: !229)
!245 = !DILocation(line: 414, column: 9, scope: !229)
!246 = !DILocation(line: 414, scope: !229)
!247 = !DILocation(line: 415, column: 9, scope: !229)
!248 = !DILocation(line: 415, scope: !229)
!249 = !DILocation(line: 442, column: 11, scope: !229)
!250 = !DILocation(line: 418, column: 17, scope: !229)
!251 = !DILocation(line: 418, scope: !229)
!252 = !DILocation(line: 431, column: 17, scope: !229)
!253 = !DILocation(line: 431, scope: !229)
!254 = distinct !DISubprogram(name: "dep_perm_checker_violation_count", linkageName: "dep_perm_checker_violation_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!255 = !DILocation(line: 447, column: 5, scope: !254)
!256 = distinct !DISubprogram(name: "dep_perm_checker_warning_count", linkageName: "dep_perm_checker_warning_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!257 = !DILocation(line: 451, column: 5, scope: !256)
!258 = distinct !DISubprogram(name: "dep_perm_checker_has_violations", linkageName: "dep_perm_checker_has_violations", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!259 = !DILocation(line: 455, column: 39, scope: !258)
!260 = !DILocation(line: 456, column: 5, scope: !258)
!261 = distinct !DISubprogram(name: "dep_perm_checker_summary", linkageName: "dep_perm_checker_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !262)
!262 = !{!263, !264, !265}
!263 = !DILocalVariable(name: "v_count", scope: !261, file: !1, line: 460, type: !66)
!264 = !DILocalVariable(name: "w_count", scope: !261, file: !1, line: 461, type: !66)
!265 = !DILocalVariable(name: "p_count", scope: !261, file: !1, line: 462, type: !66)
!266 = !DILocation(line: 460, column: 5, scope: !261)
!267 = !DILocation(line: 460, scope: !261)
!268 = !DILocation(line: 461, column: 5, scope: !261)
!269 = !DILocation(line: 461, scope: !261)
!270 = !DILocation(line: 462, column: 5, scope: !261)
!271 = !DILocation(line: 462, scope: !261)
!272 = !DILocation(line: 463, column: 5, scope: !261)
