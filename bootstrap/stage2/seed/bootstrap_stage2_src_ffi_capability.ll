; ModuleID = 'bootstrap/stage2/src/ffi/capability.vl'
source_filename = "bootstrap/stage2/src/ffi/capability.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"missing_capability\00" }>
@.vstr.1 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"effect_propagation\00" }>
@.vstr.2 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"profile_mismatch\00" }>
@.vstr.3 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"isolation_conflict\00" }>
@.vstr.4 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"excessive_capability\00" }>
@.vstr.5 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"unannotated_module\00" }>
@.vstr.6 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.7 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"shmem\00" }>
@.vstr.8 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"shmem\00" }>
@.vstr.9 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.10 = internal constant <{ i64, [45 x i8] }> <{ i64 44, [45 x i8] c"duplicate capability registration for module\00" }>
@.vstr.11 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"duplicate ffi function registration\00" }>
@.vstr.12 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"ffi function without module capability\00" }>
@.vstr.13 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.14 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"isolated module requires a profile name\00" }>
@.vstr.15 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"isolated module requires worker_count > 0\00" }>
@.vstr.16 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.17 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"non-ffi function calls ffi function\00" }>
@.vstr.18 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"high\00" }>
@.vstr.19 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"low\00" }>
@.vstr.20 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"medium\00" }>
@.vstr.21 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"medium\00" }>
@.vstr.22 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"medium\00" }>
@.vstr.23 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"high\00" }>
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"ffi audit: \00" }>
@.vstr.27 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c" modules, \00" }>
@.vstr.28 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c" functions, \00" }>
@.vstr.29 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c" violations\00" }>

declare i64 @println(i64)

declare i64 @eprintln(i64)

define i64 @CapViolationKind.MissingCapability() {
entry:
  ret i64 0
}

define i64 @CapViolationKind.EffectPropagation() {
entry:
  ret i64 1
}

define i64 @CapViolationKind.ProfileMismatch() {
entry:
  ret i64 2
}

define i64 @CapViolationKind.IsolationConflict() {
entry:
  ret i64 3
}

define i64 @CapViolationKind.ExcessiveCapability() {
entry:
  ret i64 4
}

define i64 @CapViolationKind.UnannotatedModule() {
entry:
  ret i64 5
}

define i64 @IsolationConfig.__field_get_enabled(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %enabled = load i64, ptr %f.ptr, align 8
  ret i64 %enabled
}

define i64 @IsolationConfig.__field_set_enabled(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IsolationConfig.__field_get_transport(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %transport = load i64, ptr %f.ptr, align 8
  ret i64 %transport
}

define i64 @IsolationConfig.__field_set_transport(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IsolationConfig.__field_get_worker_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %worker_count = load i64, ptr %f.ptr, align 8
  ret i64 %worker_count
}

define i64 @IsolationConfig.__field_set_worker_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IsolationConfig.__field_get_restart_on_crash(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %restart_on_crash = load i64, ptr %f.ptr, align 8
  ret i64 %restart_on_crash
}

define i64 @IsolationConfig.__field_set_restart_on_crash(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IsolationConfig.__field_get_max_restarts(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %max_restarts = load i64, ptr %f.ptr, align 8
  ret i64 %max_restarts
}

define i64 @IsolationConfig.__field_set_max_restarts(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IsolationConfig.__field_get_timeout_secs(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %timeout_secs = load i64, ptr %f.ptr, align 8
  ret i64 %timeout_secs
}

define i64 @IsolationConfig.__field_set_timeout_secs(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IsolationConfig.__field_get_max_memory_bytes(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %max_memory_bytes = load i64, ptr %f.ptr, align 8
  ret i64 %max_memory_bytes
}

define i64 @IsolationConfig.__field_set_max_memory_bytes(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleCapability.__field_get_module_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %module_name = load i64, ptr %f.ptr, align 8
  ret i64 %module_name
}

define i64 @ModuleCapability.__field_set_module_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleCapability.__field_get_profile_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %profile_name = load i64, ptr %f.ptr, align 8
  ret i64 %profile_name
}

define i64 @ModuleCapability.__field_set_profile_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleCapability.__field_get_isolation(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %isolation = load i64, ptr %f.ptr, align 8
  ret i64 %isolation
}

define i64 @ModuleCapability.__field_set_isolation(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleCapability.__field_get_no_network(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %no_network = load i64, ptr %f.ptr, align 8
  ret i64 %no_network
}

define i64 @ModuleCapability.__field_set_no_network(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleCapability.__field_get_no_exec(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %no_exec = load i64, ptr %f.ptr, align 8
  ret i64 %no_exec
}

define i64 @ModuleCapability.__field_set_no_exec(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleCapability.__field_get_no_fs_write(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %no_fs_write = load i64, ptr %f.ptr, align 8
  ret i64 %no_fs_write
}

define i64 @ModuleCapability.__field_set_no_fs_write(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleCapability.__field_get_syscall_budget(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %syscall_budget = load i64, ptr %f.ptr, align 8
  ret i64 %syscall_budget
}

define i64 @ModuleCapability.__field_set_syscall_budget(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleCapability.__field_get_ffi_func_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %ffi_func_count = load i64, ptr %f.ptr, align 8
  ret i64 %ffi_func_count
}

define i64 @ModuleCapability.__field_set_ffi_func_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CapViolation.__field_get_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @CapViolation.__field_set_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CapViolation.__field_get_message(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %message = load i64, ptr %f.ptr, align 8
  ret i64 %message
}

define i64 @CapViolation.__field_set_message(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CapViolation.__field_get_module_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %module_name = load i64, ptr %f.ptr, align 8
  ret i64 %module_name
}

define i64 @CapViolation.__field_set_module_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CapViolation.__field_get_source_line(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %source_line = load i64, ptr %f.ptr, align 8
  ret i64 %source_line
}

define i64 @CapViolation.__field_set_source_line(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CapViolation.__field_get_source_col(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %source_col = load i64, ptr %f.ptr, align 8
  ret i64 %source_col
}

define i64 @CapViolation.__field_set_source_col(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FfiFuncEntry.__field_get_func_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %func_name = load i64, ptr %f.ptr, align 8
  ret i64 %func_name
}

define i64 @FfiFuncEntry.__field_set_func_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FfiFuncEntry.__field_get_module_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %module_name = load i64, ptr %f.ptr, align 8
  ret i64 %module_name
}

define i64 @FfiFuncEntry.__field_set_module_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FfiFuncEntry.__field_get_has_ffi_effect(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %has_ffi_effect = load i64, ptr %f.ptr, align 8
  ret i64 %has_ffi_effect
}

define i64 @FfiFuncEntry.__field_set_has_ffi_effect(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FfiFuncEntry.__field_get_has_capability(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %has_capability = load i64, ptr %f.ptr, align 8
  ret i64 %has_capability
}

define i64 @FfiFuncEntry.__field_set_has_capability(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FfiFuncEntry.__field_get_caller_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %caller_count = load i64, ptr %f.ptr, align 8
  ret i64 %caller_count
}

define i64 @FfiFuncEntry.__field_set_caller_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AuditEntry.__field_get_module_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %module_name = load i64, ptr %f.ptr, align 8
  ret i64 %module_name
}

define i64 @AuditEntry.__field_set_module_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AuditEntry.__field_get_profile_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %profile_name = load i64, ptr %f.ptr, align 8
  ret i64 %profile_name
}

define i64 @AuditEntry.__field_set_profile_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AuditEntry.__field_get_is_isolated(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %is_isolated = load i64, ptr %f.ptr, align 8
  ret i64 %is_isolated
}

define i64 @AuditEntry.__field_set_is_isolated(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AuditEntry.__field_get_ffi_func_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %ffi_func_count = load i64, ptr %f.ptr, align 8
  ret i64 %ffi_func_count
}

define i64 @AuditEntry.__field_set_ffi_func_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AuditEntry.__field_get_violation_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %violation_count = load i64, ptr %f.ptr, align 8
  ret i64 %violation_count
}

define i64 @AuditEntry.__field_set_violation_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AuditEntry.__field_get_risk_level(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %risk_level = load i64, ptr %f.ptr, align 8
  ret i64 %risk_level
}

define i64 @AuditEntry.__field_set_risk_level(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CapabilityChecker.__field_get_modules(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %modules = load i64, ptr %f.ptr, align 8
  ret i64 %modules
}

define i64 @CapabilityChecker.__field_set_modules(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CapabilityChecker.__field_get_violations(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %violations = load i64, ptr %f.ptr, align 8
  ret i64 %violations
}

define i64 @CapabilityChecker.__field_set_violations(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CapabilityChecker.__field_get_ffi_functions(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %ffi_functions = load i64, ptr %f.ptr, align 8
  ret i64 %ffi_functions
}

define i64 @CapabilityChecker.__field_set_ffi_functions(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CapabilityChecker.__field_get_validated(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %validated = load i64, ptr %f.ptr, align 8
  ret i64 %validated
}

define i64 @CapabilityChecker.__field_set_validated(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @cap_violation_kind_to_string(i64 %0) !dbg !2 {
entry:
  %kind = alloca i64, align 8
  store i64 %0, ptr %kind, align 8
  %kind1 = load i64, ptr %kind, align 8, !tbaa !5
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %kind1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !9
  ret i64 %match.val, !dbg !9

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !10

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !10
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !10

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !11

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !11
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !11

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !12

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !12
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !12

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !13

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !13
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !13

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !14

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !14
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !14

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !15

match.next16:                                     ; preds = %match.next13
  br label %match.arm17, !dbg !15

match.arm17:                                      ; preds = %match.next16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !9
}

define i64 @isolation_config_default() !dbg !16 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !17
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !17
  store i64 0, ptr %field, align 8, !dbg !17
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !17
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !17
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !17
  store i64 1, ptr %field2, align 8, !dbg !17
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !17
  store i64 1, ptr %field3, align 8, !dbg !17
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !17
  store i64 3, ptr %field4, align 8, !dbg !17
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !17
  store i64 30, ptr %field5, align 8, !dbg !17
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !17
  store i64 268435456, ptr %field6, align 8, !dbg !17
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !17
  ret i64 %struct.i64, !dbg !17
}

declare noalias ptr @malloc(i32)

define i64 @isolation_config_strict(i64 %0, i64 %1) !dbg !18 {
entry:
  %worker_count = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %worker_count, align 8, !dbg !17
  %timeout_secs = alloca i64, align 8, !dbg !17
  store i64 %1, ptr %timeout_secs, align 8, !dbg !17
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !19
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !19
  store i64 1, ptr %field, align 8, !dbg !19
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !19
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !19
  %worker_count2 = load i64, ptr %worker_count, align 8, !dbg !19, !tbaa !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !19
  store i64 %worker_count2, ptr %field3, align 8, !dbg !19
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !19
  store i64 1, ptr %field4, align 8, !dbg !19
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !19
  store i64 5, ptr %field5, align 8, !dbg !19
  %timeout_secs6 = load i64, ptr %timeout_secs, align 8, !dbg !19, !tbaa !5
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !19
  store i64 %timeout_secs6, ptr %field7, align 8, !dbg !19
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !19
  store i64 268435456, ptr %field8, align 8, !dbg !19
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !19
  ret i64 %struct.i64, !dbg !19
}

define i64 @module_capability_new(i64 %0, i64 %1) !dbg !20 {
entry:
  %module_name = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %module_name, align 8, !dbg !19
  %profile_name = alloca i64, align 8, !dbg !19
  store i64 %1, ptr %profile_name, align 8, !dbg !19
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !21
  %module_name1 = load i64, ptr %module_name, align 8, !dbg !21, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !21
  store i64 %module_name1, ptr %field, align 8, !dbg !21
  %profile_name2 = load i64, ptr %profile_name, align 8, !dbg !21, !tbaa !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !21
  store i64 %profile_name2, ptr %field3, align 8, !dbg !21
  %call = call i64 @isolation_config_default(), !dbg !21
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !21
  store i64 %call, ptr %field4, align 8, !dbg !21
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !21
  store i64 0, ptr %field5, align 8, !dbg !21
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !21
  store i64 0, ptr %field6, align 8, !dbg !21
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !21
  store i64 0, ptr %field7, align 8, !dbg !21
  %call8 = call i64 @List.new(), !dbg !21
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !21
  store i64 %call8, ptr %field9, align 8, !dbg !21
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !21
  store i64 0, ptr %field10, align 8, !dbg !21
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !21
  ret i64 %struct.i64, !dbg !21
}

declare i64 @List.new()

define i64 @capability_checker_new() !dbg !22 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !23
  %call = call i64 @List.new(), !dbg !23
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !23
  store i64 %call, ptr %field, align 8, !dbg !23
  %call1 = call i64 @List.new(), !dbg !23
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !23
  store i64 %call1, ptr %field2, align 8, !dbg !23
  %call3 = call i64 @List.new(), !dbg !23
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !23
  store i64 %call3, ptr %field4, align 8, !dbg !23
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !23
  store i64 0, ptr %field5, align 8, !dbg !23
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !23
  ret i64 %struct.i64, !dbg !23
}

define i64 @find_module_registered(i64 %0, i64 %1) !dbg !24 {
entry:
  %checker = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %checker, align 8, !dbg !23
  %name = alloca i64, align 8, !dbg !23
  store i64 %1, ptr %name, align 8, !dbg !23
  %checker1 = load i64, ptr %checker, align 8, !dbg !28, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !28
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !28
  %modules = load i64, ptr %field, align 8, !dbg !28
  %call = call i64 @List.len(i64 %modules), !dbg !28
  %i = alloca i64, align 8, !dbg !28
  store i64 0, ptr %i, align 8, !dbg !28
  br label %for.cond, !dbg !28

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !28
  %cmp = icmp slt i64 %i2, %call, !dbg !28
  br i1 %cmp, label %for.body, label %for.end, !dbg !28

for.body:                                         ; preds = %for.cond
  %checker3 = load i64, ptr %checker, align 8, !dbg !29, !tbaa !5
  %s.ptr4 = inttoptr i64 %checker3 to ptr, !dbg !29
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !29
  %modules6 = load i64, ptr %field5, align 8, !dbg !29
  %i7 = load i64, ptr %i, align 8, !dbg !29, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %modules6, i64 %i7), !dbg !29
  %m = alloca i64, align 8, !dbg !29
  store i64 %tget, ptr %m, align 8, !dbg !29
    #dbg_declare(ptr %m, !26, !DIExpression(), !30)
  %s.ptr8 = inttoptr i64 %tget to ptr, !dbg !29
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !29
  %module_name = load i64, ptr %field9, align 8, !dbg !29
  %name10 = load i64, ptr %name, align 8, !dbg !29, !tbaa !5
  %streq = call i64 @str_eq(i64 %module_name, i64 %name10), !dbg !29
  %cond = trunc i64 %streq to i1, !dbg !29
  br i1 %cond, label %then, label %else, !dbg !29

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !31
  %i.next = add i64 %i.cur, 1, !dbg !31
  store i64 %i.next, ptr %i, align 8, !dbg !31
  br label %for.cond, !dbg !31

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !32

then:                                             ; preds = %for.body
  ret i64 1, !dbg !31

else:                                             ; preds = %for.body
  br label %merge, !dbg !31

merge:                                            ; preds = %else
  br label %for.inc, !dbg !31
}

declare i64 @List.len(i64)

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @str_eq(i64, i64)

define i64 @func_has_ffi_effect(i64 %0, i64 %1) !dbg !33 {
entry:
  %checker = alloca i64, align 8, !dbg !32
  store i64 %0, ptr %checker, align 8, !dbg !32
  %func_name = alloca i64, align 8, !dbg !32
  store i64 %1, ptr %func_name, align 8, !dbg !32
  %checker1 = load i64, ptr %checker, align 8, !dbg !36, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !36
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !36
  %ffi_functions = load i64, ptr %field, align 8, !dbg !36
  %call = call i64 @List.len(i64 %ffi_functions), !dbg !36
  %i = alloca i64, align 8, !dbg !36
  store i64 0, ptr %i, align 8, !dbg !36
  br label %for.cond, !dbg !36

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !36
  %cmp = icmp slt i64 %i2, %call, !dbg !36
  br i1 %cmp, label %for.body, label %for.end, !dbg !36

for.body:                                         ; preds = %for.cond
  %checker3 = load i64, ptr %checker, align 8, !dbg !37, !tbaa !5
  %s.ptr4 = inttoptr i64 %checker3 to ptr, !dbg !37
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !37
  %ffi_functions6 = load i64, ptr %field5, align 8, !dbg !37
  %i7 = load i64, ptr %i, align 8, !dbg !37, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %ffi_functions6, i64 %i7), !dbg !37
  %entry8 = alloca i64, align 8, !dbg !37
  store i64 %tget, ptr %entry8, align 8, !dbg !37
    #dbg_declare(ptr %entry8, !35, !DIExpression(), !38)
  %s.ptr9 = inttoptr i64 %tget to ptr, !dbg !37
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !37
  %func_name11 = load i64, ptr %field10, align 8, !dbg !37
  %func_name12 = load i64, ptr %func_name, align 8, !dbg !37, !tbaa !5
  %streq = call i64 @str_eq(i64 %func_name11, i64 %func_name12), !dbg !37
  %cond = trunc i64 %streq to i1, !dbg !37
  br i1 %cond, label %then, label %else, !dbg !37

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !39
  %i.next = add i64 %i.cur, 1, !dbg !39
  store i64 %i.next, ptr %i, align 8, !dbg !39
  br label %for.cond, !dbg !39

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !40

then:                                             ; preds = %for.body
  %s.ptr13 = inttoptr i64 %tget to ptr, !dbg !39
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !39
  %has_ffi_effect = load i64, ptr %field14, align 8, !dbg !39
  ret i64 %has_ffi_effect, !dbg !39

else:                                             ; preds = %for.body
  br label %merge, !dbg !39

merge:                                            ; preds = %else
  br label %for.inc, !dbg !39
}

define i64 @func_module_name(i64 %0, i64 %1) !dbg !41 {
entry:
  %checker = alloca i64, align 8, !dbg !40
  store i64 %0, ptr %checker, align 8, !dbg !40
  %func_name = alloca i64, align 8, !dbg !40
  store i64 %1, ptr %func_name, align 8, !dbg !40
  %checker1 = load i64, ptr %checker, align 8, !dbg !44, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !44
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !44
  %ffi_functions = load i64, ptr %field, align 8, !dbg !44
  %call = call i64 @List.len(i64 %ffi_functions), !dbg !44
  %i = alloca i64, align 8, !dbg !44
  store i64 0, ptr %i, align 8, !dbg !44
  br label %for.cond, !dbg !44

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !44
  %cmp = icmp slt i64 %i2, %call, !dbg !44
  br i1 %cmp, label %for.body, label %for.end, !dbg !44

for.body:                                         ; preds = %for.cond
  %checker3 = load i64, ptr %checker, align 8, !dbg !45, !tbaa !5
  %s.ptr4 = inttoptr i64 %checker3 to ptr, !dbg !45
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !45
  %ffi_functions6 = load i64, ptr %field5, align 8, !dbg !45
  %i7 = load i64, ptr %i, align 8, !dbg !45, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %ffi_functions6, i64 %i7), !dbg !45
  %entry8 = alloca i64, align 8, !dbg !45
  store i64 %tget, ptr %entry8, align 8, !dbg !45
    #dbg_declare(ptr %entry8, !43, !DIExpression(), !46)
  %s.ptr9 = inttoptr i64 %tget to ptr, !dbg !45
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !45
  %func_name11 = load i64, ptr %field10, align 8, !dbg !45
  %func_name12 = load i64, ptr %func_name, align 8, !dbg !45, !tbaa !5
  %streq = call i64 @str_eq(i64 %func_name11, i64 %func_name12), !dbg !45
  %cond = trunc i64 %streq to i1, !dbg !45
  br i1 %cond, label %then, label %else, !dbg !45

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !47
  %i.next = add i64 %i.cur, 1, !dbg !47
  store i64 %i.next, ptr %i, align 8, !dbg !47
  br label %for.cond, !dbg !47

for.end:                                          ; preds = %for.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !48

then:                                             ; preds = %for.body
  %s.ptr13 = inttoptr i64 %tget to ptr, !dbg !47
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !47
  %module_name = load i64, ptr %field14, align 8, !dbg !47
  ret i64 %module_name, !dbg !47

else:                                             ; preds = %for.body
  br label %merge, !dbg !47

merge:                                            ; preds = %else
  br label %for.inc, !dbg !47
}

define i64 @capability_checker_register_module(i64 %0, i64 %1) !dbg !49 {
entry:
  %checker = alloca i64, align 8, !dbg !48
  store i64 %0, ptr %checker, align 8, !dbg !48
  %cap = alloca i64, align 8, !dbg !48
  store i64 %1, ptr %cap, align 8, !dbg !48
  %checker1 = load i64, ptr %checker, align 8, !dbg !48, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !48
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !48
  %validated = load i64, ptr %field, align 8, !dbg !48
  %cond = trunc i64 %validated to i1, !dbg !48
  br i1 %cond, label %then, label %else, !dbg !48

then:                                             ; preds = %entry
  %checker2 = load i64, ptr %checker, align 8, !dbg !53, !tbaa !5
  %s.ptr3 = inttoptr i64 %checker2 to ptr, !dbg !53
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !53
  store i64 0, ptr %field4, align 8, !dbg !53
  br label %merge, !dbg !53

else:                                             ; preds = %entry
  br label %merge, !dbg !53

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !53
  %checker5 = load i64, ptr %checker, align 8, !dbg !54, !tbaa !5
  %s.ptr6 = inttoptr i64 %checker5 to ptr, !dbg !54
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !54
  %modules = load i64, ptr %field7, align 8, !dbg !54
  %call = call i64 @List.len(i64 %modules), !dbg !54
  %i = alloca i64, align 8, !dbg !54
  store i64 0, ptr %i, align 8, !dbg !54
  br label %for.cond, !dbg !54

for.cond:                                         ; preds = %for.inc, %merge
  %i8 = load i64, ptr %i, align 8, !dbg !54
  %cmp = icmp slt i64 %i8, %call, !dbg !54
  br i1 %cmp, label %for.body, label %for.end, !dbg !54

for.body:                                         ; preds = %for.cond
  %checker9 = load i64, ptr %checker, align 8, !dbg !55, !tbaa !5
  %s.ptr10 = inttoptr i64 %checker9 to ptr, !dbg !55
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !55
  %modules12 = load i64, ptr %field11, align 8, !dbg !55
  %i13 = load i64, ptr %i, align 8, !dbg !55, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %modules12, i64 %i13), !dbg !55
  %existing = alloca i64, align 8, !dbg !55
  store i64 %tget, ptr %existing, align 8, !dbg !55
    #dbg_declare(ptr %existing, !51, !DIExpression(), !56)
  %s.ptr14 = inttoptr i64 %tget to ptr, !dbg !55
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 0, !dbg !55
  %module_name = load i64, ptr %field15, align 8, !dbg !55
  %cap16 = load i64, ptr %cap, align 8, !dbg !55, !tbaa !5
  %s.ptr17 = inttoptr i64 %cap16 to ptr, !dbg !55
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 0, !dbg !55
  %module_name19 = load i64, ptr %field18, align 8, !dbg !55
  %streq = call i64 @str_eq(i64 %module_name, i64 %module_name19), !dbg !55
  %cond20 = trunc i64 %streq to i1, !dbg !55
  br i1 %cond20, label %then21, label %else22, !dbg !55

for.inc:                                          ; preds = %merge23
  %i.cur = load i64, ptr %i, align 8, !dbg !57
  %i.next = add i64 %i.cur, 1, !dbg !57
  store i64 %i.next, ptr %i, align 8, !dbg !57
  br label %for.cond, !dbg !57

for.end:                                          ; preds = %for.cond
  %checker37 = load i64, ptr %checker, align 8, !dbg !57, !tbaa !5
  %s.ptr38 = inttoptr i64 %checker37 to ptr, !dbg !57
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 0, !dbg !57
  %modules40 = load i64, ptr %field39, align 8, !dbg !57
  %cap41 = load i64, ptr %cap, align 8, !dbg !57, !tbaa !5
  %call42 = call i64 @List.push(i64 %modules40, i64 %cap41), !dbg !57
  ret i64 %call42, !dbg !57

then21:                                           ; preds = %for.body
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !58
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !58
  store i64 3, ptr %field24, align 8, !dbg !58
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !58
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %field25, align 8, !dbg !58
  %cap26 = load i64, ptr %cap, align 8, !dbg !58, !tbaa !5
  %s.ptr27 = inttoptr i64 %cap26 to ptr, !dbg !58
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 0, !dbg !58
  %module_name29 = load i64, ptr %field28, align 8, !dbg !58
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !58
  store i64 %module_name29, ptr %field30, align 8, !dbg !58
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !58
  store i64 0, ptr %field31, align 8, !dbg !58
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !58
  store i64 0, ptr %field32, align 8, !dbg !58
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !58
  %v = alloca i64, align 8, !dbg !58
  store i64 %struct.i64, ptr %v, align 8, !dbg !58
    #dbg_declare(ptr %v, !52, !DIExpression(), !59)
  %checker33 = load i64, ptr %checker, align 8, !dbg !58, !tbaa !5
  %s.ptr34 = inttoptr i64 %checker33 to ptr, !dbg !58
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 1, !dbg !58
  %violations = load i64, ptr %field35, align 8, !dbg !58
  %call36 = call i64 @List.push(i64 %violations, i64 %struct.i64), !dbg !58
  ret i64 0, !dbg !57

else22:                                           ; preds = %for.body
  br label %merge23, !dbg !57

merge23:                                          ; preds = %else22
  br label %for.inc, !dbg !57
}

declare i64 @List.push(i64, i64)

define i64 @capability_checker_register_ffi_func(i64 %0, i64 %1, i64 %2) !dbg !60 {
entry:
  %checker = alloca i64, align 8, !dbg !57
  store i64 %0, ptr %checker, align 8, !dbg !57
  %func_name = alloca i64, align 8, !dbg !57
  store i64 %1, ptr %func_name, align 8, !dbg !57
  %module_name = alloca i64, align 8, !dbg !57
  store i64 %2, ptr %module_name, align 8, !dbg !57
  %checker1 = load i64, ptr %checker, align 8, !dbg !57, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !57
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !57
  %validated = load i64, ptr %field, align 8, !dbg !57
  %cond = trunc i64 %validated to i1, !dbg !57
  br i1 %cond, label %then, label %else, !dbg !57

then:                                             ; preds = %entry
  %checker2 = load i64, ptr %checker, align 8, !dbg !67, !tbaa !5
  %s.ptr3 = inttoptr i64 %checker2 to ptr, !dbg !67
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !67
  store i64 0, ptr %field4, align 8, !dbg !67
  br label %merge, !dbg !67

else:                                             ; preds = %entry
  br label %merge, !dbg !67

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !67
  %checker5 = load i64, ptr %checker, align 8, !dbg !68, !tbaa !5
  %s.ptr6 = inttoptr i64 %checker5 to ptr, !dbg !68
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !68
  %ffi_functions = load i64, ptr %field7, align 8, !dbg !68
  %call = call i64 @List.len(i64 %ffi_functions), !dbg !68
  %i = alloca i64, align 8, !dbg !68
  store i64 0, ptr %i, align 8, !dbg !68
  br label %for.cond, !dbg !68

for.cond:                                         ; preds = %for.inc, %merge
  %i8 = load i64, ptr %i, align 8, !dbg !68
  %cmp = icmp slt i64 %i8, %call, !dbg !68
  br i1 %cmp, label %for.body, label %for.end, !dbg !68

for.body:                                         ; preds = %for.cond
  %checker9 = load i64, ptr %checker, align 8, !dbg !69, !tbaa !5
  %s.ptr10 = inttoptr i64 %checker9 to ptr, !dbg !69
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !69
  %ffi_functions12 = load i64, ptr %field11, align 8, !dbg !69
  %i13 = load i64, ptr %i, align 8, !dbg !69, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %ffi_functions12, i64 %i13), !dbg !69
  %ef = alloca i64, align 8, !dbg !69
  store i64 %tget, ptr %ef, align 8, !dbg !69
    #dbg_declare(ptr %ef, !62, !DIExpression(), !70)
  %s.ptr14 = inttoptr i64 %tget to ptr, !dbg !69
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 0, !dbg !69
  %func_name16 = load i64, ptr %field15, align 8, !dbg !69
  %func_name17 = load i64, ptr %func_name, align 8, !dbg !69, !tbaa !5
  %streq = call i64 @str_eq(i64 %func_name16, i64 %func_name17), !dbg !69
  %cond18 = trunc i64 %streq to i1, !dbg !69
  br i1 %cond18, label %then19, label %else20, !dbg !69

for.inc:                                          ; preds = %merge21
  %i.cur = load i64, ptr %i, align 8, !dbg !71
  %i.next = add i64 %i.cur, 1, !dbg !71
  store i64 %i.next, ptr %i, align 8, !dbg !71
  br label %for.cond, !dbg !71

for.end:                                          ; preds = %for.cond
  %has_cap = alloca i64, align 8, !dbg !72
  store i64 0, ptr %has_cap, align 8, !dbg !72, !tbaa !5
    #dbg_declare(ptr %has_cap, !64, !DIExpression(), !73)
  %checker32 = load i64, ptr %checker, align 8, !dbg !74, !tbaa !5
  %s.ptr33 = inttoptr i64 %checker32 to ptr, !dbg !74
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 0, !dbg !74
  %modules = load i64, ptr %field34, align 8, !dbg !74
  %call35 = call i64 @List.len(i64 %modules), !dbg !74
  %i36 = alloca i64, align 8, !dbg !74
  store i64 0, ptr %i36, align 8, !dbg !74
  br label %for.cond37, !dbg !74

then19:                                           ; preds = %for.body
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !75
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !75
  store i64 4, ptr %field22, align 8, !dbg !75
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !75
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %field23, align 8, !dbg !75
  %module_name24 = load i64, ptr %module_name, align 8, !dbg !75, !tbaa !5
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !75
  store i64 %module_name24, ptr %field25, align 8, !dbg !75
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !75
  store i64 0, ptr %field26, align 8, !dbg !75
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !75
  store i64 0, ptr %field27, align 8, !dbg !75
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !75
  %dv = alloca i64, align 8, !dbg !75
  store i64 %struct.i64, ptr %dv, align 8, !dbg !75
    #dbg_declare(ptr %dv, !63, !DIExpression(), !76)
  %checker28 = load i64, ptr %checker, align 8, !dbg !75, !tbaa !5
  %s.ptr29 = inttoptr i64 %checker28 to ptr, !dbg !75
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 1, !dbg !75
  %violations = load i64, ptr %field30, align 8, !dbg !75
  %call31 = call i64 @List.push(i64 %violations, i64 %struct.i64), !dbg !75
  ret i64 0, !dbg !71

else20:                                           ; preds = %for.body
  br label %merge21, !dbg !71

merge21:                                          ; preds = %else20
  br label %for.inc, !dbg !71

for.cond37:                                       ; preds = %for.inc39, %for.end
  %i41 = load i64, ptr %i36, align 8, !dbg !74
  %cmp42 = icmp slt i64 %i41, %call35, !dbg !74
  br i1 %cmp42, label %for.body38, label %for.end40, !dbg !74

for.body38:                                       ; preds = %for.cond37
  %checker43 = load i64, ptr %checker, align 8, !dbg !77, !tbaa !5
  %s.ptr44 = inttoptr i64 %checker43 to ptr, !dbg !77
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 0, !dbg !77
  %modules46 = load i64, ptr %field45, align 8, !dbg !77
  %i47 = load i64, ptr %i36, align 8, !dbg !77, !tbaa !5
  %tget48 = call i64 @__typed_list_get_8(i64 %modules46, i64 %i47), !dbg !77
  %m = alloca i64, align 8, !dbg !77
  store i64 %tget48, ptr %m, align 8, !dbg !77
    #dbg_declare(ptr %m, !65, !DIExpression(), !78)
  %s.ptr49 = inttoptr i64 %tget48 to ptr, !dbg !77
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 0, !dbg !77
  %module_name51 = load i64, ptr %field50, align 8, !dbg !77
  %module_name52 = load i64, ptr %module_name, align 8, !dbg !77, !tbaa !5
  %streq53 = call i64 @str_eq(i64 %module_name51, i64 %module_name52), !dbg !77
  %cond54 = trunc i64 %streq53 to i1, !dbg !77
  br i1 %cond54, label %then55, label %else56, !dbg !77

for.inc39:                                        ; preds = %merge57
  %i.cur59 = load i64, ptr %i36, align 8, !dbg !79
  %i.next60 = add i64 %i.cur59, 1, !dbg !79
  store i64 %i.next60, ptr %i36, align 8, !dbg !79
  br label %for.cond37, !dbg !79

for.end40:                                        ; preds = %for.cond37
  %struct61 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !80
  %func_name62 = load i64, ptr %func_name, align 8, !dbg !80, !tbaa !5
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 0, !dbg !80
  store i64 %func_name62, ptr %field63, align 8, !dbg !80
  %module_name64 = load i64, ptr %module_name, align 8, !dbg !80, !tbaa !5
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 1, !dbg !80
  store i64 %module_name64, ptr %field65, align 8, !dbg !80
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 2, !dbg !80
  store i64 0, ptr %field66, align 8, !dbg !80
  %has_cap67 = load i64, ptr %has_cap, align 8, !dbg !80, !tbaa !5
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 3, !dbg !80
  store i64 %has_cap67, ptr %field68, align 8, !dbg !80
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 4, !dbg !80
  store i64 0, ptr %field69, align 8, !dbg !80
  %struct.i6470 = ptrtoint ptr %struct61 to i64, !dbg !80
  %entry71 = alloca i64, align 8, !dbg !80
  store i64 %struct.i6470, ptr %entry71, align 8, !dbg !80
    #dbg_declare(ptr %entry71, !66, !DIExpression(), !81)
  %checker72 = load i64, ptr %checker, align 8, !dbg !80, !tbaa !5
  %s.ptr73 = inttoptr i64 %checker72 to ptr, !dbg !80
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 2, !dbg !80
  %ffi_functions75 = load i64, ptr %field74, align 8, !dbg !80
  %call76 = call i64 @List.push(i64 %ffi_functions75, i64 %struct.i6470), !dbg !80
  ret i64 %call76, !dbg !80

then55:                                           ; preds = %for.body38
  store i64 1, ptr %has_cap, align 8, !dbg !79, !tbaa !5
  br label %merge57, !dbg !79

else56:                                           ; preds = %for.body38
  br label %merge57, !dbg !79

merge57:                                          ; preds = %else56, %then55
  %ifval58 = phi i64 [ 1, %then55 ], [ 0, %else56 ], !dbg !79
  br label %for.inc39, !dbg !79
}

define i64 @capability_checker_mark_ffi_effect(i64 %0, i64 %1) !dbg !82 {
entry:
  %checker = alloca i64, align 8, !dbg !80
  store i64 %0, ptr %checker, align 8, !dbg !80
  %func_name = alloca i64, align 8, !dbg !80
  store i64 %1, ptr %func_name, align 8, !dbg !80
  %new_list = alloca i64, align 8, !dbg !87
  %call = call i64 @List.new(), !dbg !87
  store i64 %call, ptr %new_list, align 8, !dbg !87, !tbaa !5
    #dbg_declare(ptr %new_list, !84, !DIExpression(), !88)
  %checker1 = load i64, ptr %checker, align 8, !dbg !89, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !89
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !89
  %ffi_functions = load i64, ptr %field, align 8, !dbg !89
  %call2 = call i64 @List.len(i64 %ffi_functions), !dbg !89
  %i = alloca i64, align 8, !dbg !89
  store i64 0, ptr %i, align 8, !dbg !89
  br label %for.cond, !dbg !89

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !89
  %cmp = icmp slt i64 %i3, %call2, !dbg !89
  br i1 %cmp, label %for.body, label %for.end, !dbg !89

for.body:                                         ; preds = %for.cond
  %checker4 = load i64, ptr %checker, align 8, !dbg !90, !tbaa !5
  %s.ptr5 = inttoptr i64 %checker4 to ptr, !dbg !90
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !90
  %ffi_functions7 = load i64, ptr %field6, align 8, !dbg !90
  %i8 = load i64, ptr %i, align 8, !dbg !90, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %ffi_functions7, i64 %i8), !dbg !90
  %entry9 = alloca i64, align 8, !dbg !90
  store i64 %tget, ptr %entry9, align 8, !dbg !90
    #dbg_declare(ptr %entry9, !85, !DIExpression(), !91)
  %s.ptr10 = inttoptr i64 %tget to ptr, !dbg !90
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !90
  %func_name12 = load i64, ptr %field11, align 8, !dbg !90
  %func_name13 = load i64, ptr %func_name, align 8, !dbg !90, !tbaa !5
  %streq = call i64 @str_eq(i64 %func_name12, i64 %func_name13), !dbg !90
  %cond = trunc i64 %streq to i1, !dbg !90
  br i1 %cond, label %then, label %else, !dbg !90

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !92
  %i.next = add i64 %i.cur, 1, !dbg !92
  store i64 %i.next, ptr %i, align 8, !dbg !92
  br label %for.cond, !dbg !92

for.end:                                          ; preds = %for.cond
  %new_list32 = load i64, ptr %new_list, align 8, !dbg !93, !tbaa !5
  %checker33 = load i64, ptr %checker, align 8, !dbg !93, !tbaa !5
  %s.ptr34 = inttoptr i64 %checker33 to ptr, !dbg !93
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 2, !dbg !93
  store i64 %new_list32, ptr %field35, align 8, !dbg !93
  ret i64 %new_list32, !dbg !93

then:                                             ; preds = %for.body
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !92
  %s.ptr14 = inttoptr i64 %tget to ptr, !dbg !92
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 0, !dbg !92
  %func_name16 = load i64, ptr %field15, align 8, !dbg !92
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !92
  store i64 %func_name16, ptr %field17, align 8, !dbg !92
  %s.ptr18 = inttoptr i64 %tget to ptr, !dbg !92
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 1, !dbg !92
  %module_name = load i64, ptr %field19, align 8, !dbg !92
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !92
  store i64 %module_name, ptr %field20, align 8, !dbg !92
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !92
  store i64 1, ptr %field21, align 8, !dbg !92
  %s.ptr22 = inttoptr i64 %tget to ptr, !dbg !92
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 3, !dbg !92
  %has_capability = load i64, ptr %field23, align 8, !dbg !92
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !92
  store i64 %has_capability, ptr %field24, align 8, !dbg !92
  %s.ptr25 = inttoptr i64 %tget to ptr, !dbg !92
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 4, !dbg !92
  %caller_count = load i64, ptr %field26, align 8, !dbg !92
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !92
  store i64 %caller_count, ptr %field27, align 8, !dbg !92
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !92
  %updated = alloca i64, align 8, !dbg !92
  store i64 %struct.i64, ptr %updated, align 8, !dbg !92
    #dbg_declare(ptr %updated, !86, !DIExpression(), !94)
  %new_list28 = load i64, ptr %new_list, align 8, !dbg !92, !tbaa !5
  %call29 = call i64 @List.push(i64 %new_list28, i64 %struct.i64), !dbg !92
  br label %merge, !dbg !92

else:                                             ; preds = %for.body
  %new_list30 = load i64, ptr %new_list, align 8, !dbg !92, !tbaa !5
  %call31 = call i64 @List.push(i64 %new_list30, i64 %tget), !dbg !92
  br label %merge, !dbg !92

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call29, %then ], [ %call31, %else ], !dbg !92
  br label %for.inc, !dbg !92
}

define i64 @capability_checker_validate(i64 %0) !dbg !95 {
entry:
  %checker = alloca i64, align 8, !dbg !93
  store i64 %0, ptr %checker, align 8, !dbg !93
  %checker1 = load i64, ptr %checker, align 8, !dbg !104, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !104
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !104
  %ffi_functions = load i64, ptr %field, align 8, !dbg !104
  %call = call i64 @List.len(i64 %ffi_functions), !dbg !104
  %i = alloca i64, align 8, !dbg !104
  store i64 0, ptr %i, align 8, !dbg !104
  br label %for.cond, !dbg !104

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !104
  %cmp = icmp slt i64 %i2, %call, !dbg !104
  br i1 %cmp, label %for.body, label %for.end, !dbg !104

for.body:                                         ; preds = %for.cond
  %checker3 = load i64, ptr %checker, align 8, !dbg !105, !tbaa !5
  %s.ptr4 = inttoptr i64 %checker3 to ptr, !dbg !105
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !105
  %ffi_functions6 = load i64, ptr %field5, align 8, !dbg !105
  %i7 = load i64, ptr %i, align 8, !dbg !105, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %ffi_functions6, i64 %i7), !dbg !105
  %entry8 = alloca i64, align 8, !dbg !105
  store i64 %tget, ptr %entry8, align 8, !dbg !105
    #dbg_declare(ptr %entry8, !97, !DIExpression(), !106)
  %cap_found = alloca i64, align 8, !dbg !107
  store i64 0, ptr %cap_found, align 8, !dbg !107, !tbaa !5
    #dbg_declare(ptr %cap_found, !98, !DIExpression(), !108)
  %checker9 = load i64, ptr %checker, align 8, !dbg !109, !tbaa !5
  %s.ptr10 = inttoptr i64 %checker9 to ptr, !dbg !109
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !109
  %modules = load i64, ptr %field11, align 8, !dbg !109
  %call12 = call i64 @List.len(i64 %modules), !dbg !109
  %j = alloca i64, align 8, !dbg !109
  store i64 0, ptr %j, align 8, !dbg !109
  br label %for.cond13, !dbg !109

for.inc:                                          ; preds = %merge34
  %i.cur48 = load i64, ptr %i, align 8, !dbg !110
  %i.next49 = add i64 %i.cur48, 1, !dbg !110
  store i64 %i.next49, ptr %i, align 8, !dbg !110
  br label %for.cond, !dbg !110

for.end:                                          ; preds = %for.cond
  %checker50 = load i64, ptr %checker, align 8, !dbg !111, !tbaa !5
  %s.ptr51 = inttoptr i64 %checker50 to ptr, !dbg !111
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 0, !dbg !111
  %modules53 = load i64, ptr %field52, align 8, !dbg !111
  %call54 = call i64 @List.len(i64 %modules53), !dbg !111
  %i55 = alloca i64, align 8, !dbg !111
  store i64 0, ptr %i55, align 8, !dbg !111
  br label %for.cond56, !dbg !111

for.cond13:                                       ; preds = %for.inc15, %for.body
  %i17 = load i64, ptr %j, align 8, !dbg !109
  %cmp18 = icmp slt i64 %i17, %call12, !dbg !109
  br i1 %cmp18, label %for.body14, label %for.end16, !dbg !109

for.body14:                                       ; preds = %for.cond13
  %checker19 = load i64, ptr %checker, align 8, !dbg !112, !tbaa !5
  %s.ptr20 = inttoptr i64 %checker19 to ptr, !dbg !112
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 0, !dbg !112
  %modules22 = load i64, ptr %field21, align 8, !dbg !112
  %j23 = load i64, ptr %j, align 8, !dbg !112, !tbaa !5
  %tget24 = call i64 @__typed_list_get_8(i64 %modules22, i64 %j23), !dbg !112
  %m = alloca i64, align 8, !dbg !112
  store i64 %tget24, ptr %m, align 8, !dbg !112
    #dbg_declare(ptr %m, !99, !DIExpression(), !113)
  %s.ptr25 = inttoptr i64 %tget24 to ptr, !dbg !112
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 0, !dbg !112
  %module_name = load i64, ptr %field26, align 8, !dbg !112
  %s.ptr27 = inttoptr i64 %tget to ptr, !dbg !112
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 1, !dbg !112
  %module_name29 = load i64, ptr %field28, align 8, !dbg !112
  %streq = call i64 @str_eq(i64 %module_name, i64 %module_name29), !dbg !112
  %cond = trunc i64 %streq to i1, !dbg !112
  br i1 %cond, label %then, label %else, !dbg !112

for.inc15:                                        ; preds = %merge
  %i.cur = load i64, ptr %j, align 8, !dbg !114
  %i.next = add i64 %i.cur, 1, !dbg !114
  store i64 %i.next, ptr %j, align 8, !dbg !114
  br label %for.cond13, !dbg !114

for.end16:                                        ; preds = %for.cond13
  %cap_found30 = load i64, ptr %cap_found, align 8, !dbg !114, !tbaa !5
  %not.cmp = icmp eq i64 %cap_found30, 0, !dbg !114
  %not = zext i1 %not.cmp to i64, !dbg !114
  %cond31 = trunc i64 %not to i1, !dbg !114
  br i1 %cond31, label %then32, label %else33, !dbg !114

then:                                             ; preds = %for.body14
  store i64 1, ptr %cap_found, align 8, !dbg !114, !tbaa !5
  br label %merge, !dbg !114

else:                                             ; preds = %for.body14
  br label %merge, !dbg !114

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !114
  br label %for.inc15, !dbg !114

then32:                                           ; preds = %for.end16
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !110
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !110
  store i64 0, ptr %field35, align 8, !dbg !110
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !110
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %field36, align 8, !dbg !110
  %s.ptr37 = inttoptr i64 %tget to ptr, !dbg !110
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 1, !dbg !110
  %module_name39 = load i64, ptr %field38, align 8, !dbg !110
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !110
  store i64 %module_name39, ptr %field40, align 8, !dbg !110
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !110
  store i64 0, ptr %field41, align 8, !dbg !110
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !110
  store i64 0, ptr %field42, align 8, !dbg !110
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !110
  %v = alloca i64, align 8, !dbg !110
  store i64 %struct.i64, ptr %v, align 8, !dbg !110
    #dbg_declare(ptr %v, !100, !DIExpression(), !115)
  %checker43 = load i64, ptr %checker, align 8, !dbg !110, !tbaa !5
  %s.ptr44 = inttoptr i64 %checker43 to ptr, !dbg !110
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 1, !dbg !110
  %violations = load i64, ptr %field45, align 8, !dbg !110
  %call46 = call i64 @List.push(i64 %violations, i64 %struct.i64), !dbg !110
  br label %merge34, !dbg !110

else33:                                           ; preds = %for.end16
  br label %merge34, !dbg !110

merge34:                                          ; preds = %else33, %then32
  %ifval47 = phi i64 [ %call46, %then32 ], [ 0, %else33 ], !dbg !110
  br label %for.inc, !dbg !110

for.cond56:                                       ; preds = %for.inc58, %for.end
  %i60 = load i64, ptr %i55, align 8, !dbg !111
  %cmp61 = icmp slt i64 %i60, %call54, !dbg !111
  br i1 %cmp61, label %for.body57, label %for.end59, !dbg !111

for.body57:                                       ; preds = %for.cond56
  %checker62 = load i64, ptr %checker, align 8, !dbg !116, !tbaa !5
  %s.ptr63 = inttoptr i64 %checker62 to ptr, !dbg !116
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 0, !dbg !116
  %modules65 = load i64, ptr %field64, align 8, !dbg !116
  %i66 = load i64, ptr %i55, align 8, !dbg !116, !tbaa !5
  %tget67 = call i64 @__typed_list_get_8(i64 %modules65, i64 %i66), !dbg !116
  %m68 = alloca i64, align 8, !dbg !116
  store i64 %tget67, ptr %m68, align 8, !dbg !116
    #dbg_declare(ptr %m68, !101, !DIExpression(), !117)
  %s.ptr69 = inttoptr i64 %tget67 to ptr, !dbg !116
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 2, !dbg !116
  %isolation = load i64, ptr %field70, align 8, !dbg !116
  %s.ptr71 = inttoptr i64 %isolation to ptr, !dbg !116
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 0, !dbg !116
  %enabled = load i64, ptr %field72, align 8, !dbg !116
  %cond73 = trunc i64 %enabled to i1, !dbg !116
  br i1 %cond73, label %then74, label %else75, !dbg !116

for.inc58:                                        ; preds = %merge76
  %i.cur128 = load i64, ptr %i55, align 8, !dbg !118
  %i.next129 = add i64 %i.cur128, 1, !dbg !118
  store i64 %i.next129, ptr %i55, align 8, !dbg !118
  br label %for.cond56, !dbg !118

for.end59:                                        ; preds = %for.cond56
  %checker130 = load i64, ptr %checker, align 8, !dbg !119, !tbaa !5
  %s.ptr131 = inttoptr i64 %checker130 to ptr, !dbg !119
  %field132 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr131, i32 0, i32 3, !dbg !119
  store i64 1, ptr %field132, align 8, !dbg !119
  ret i64 1, !dbg !119

then74:                                           ; preds = %for.body57
  %s.ptr77 = inttoptr i64 %tget67 to ptr, !dbg !116
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr77, i32 0, i32 1, !dbg !116
  %profile_name = load i64, ptr %field78, align 8, !dbg !116
  %streq79 = call i64 @str_eq(i64 %profile_name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !116
  %cond80 = trunc i64 %streq79 to i1, !dbg !116
  br i1 %cond80, label %then81, label %else82, !dbg !116

else75:                                           ; preds = %for.body57
  br label %merge76, !dbg !118

merge76:                                          ; preds = %else75, %merge109
  %ifval127 = phi i64 [ %ifval126, %merge109 ], [ 0, %else75 ], !dbg !118
  br label %for.inc58, !dbg !118

then81:                                           ; preds = %then74
  %struct84 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !120
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct84, i32 0, i32 0, !dbg !120
  store i64 2, ptr %field85, align 8, !dbg !120
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct84, i32 0, i32 1, !dbg !120
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %field86, align 8, !dbg !120
  %s.ptr87 = inttoptr i64 %tget67 to ptr, !dbg !120
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr87, i32 0, i32 0, !dbg !120
  %module_name89 = load i64, ptr %field88, align 8, !dbg !120
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct84, i32 0, i32 2, !dbg !120
  store i64 %module_name89, ptr %field90, align 8, !dbg !120
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct84, i32 0, i32 3, !dbg !120
  store i64 0, ptr %field91, align 8, !dbg !120
  %field92 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct84, i32 0, i32 4, !dbg !120
  store i64 0, ptr %field92, align 8, !dbg !120
  %struct.i6493 = ptrtoint ptr %struct84 to i64, !dbg !120
  %v94 = alloca i64, align 8, !dbg !120
  store i64 %struct.i6493, ptr %v94, align 8, !dbg !120
    #dbg_declare(ptr %v94, !102, !DIExpression(), !121)
  %checker95 = load i64, ptr %checker, align 8, !dbg !120, !tbaa !5
  %s.ptr96 = inttoptr i64 %checker95 to ptr, !dbg !120
  %field97 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr96, i32 0, i32 1, !dbg !120
  %violations98 = load i64, ptr %field97, align 8, !dbg !120
  %call99 = call i64 @List.push(i64 %violations98, i64 %struct.i6493), !dbg !120
  br label %merge83, !dbg !120

else82:                                           ; preds = %then74
  br label %merge83, !dbg !120

merge83:                                          ; preds = %else82, %then81
  %ifval100 = phi i64 [ %call99, %then81 ], [ 0, %else82 ], !dbg !120
  %s.ptr101 = inttoptr i64 %tget67 to ptr, !dbg !120
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr101, i32 0, i32 2, !dbg !120
  %isolation103 = load i64, ptr %field102, align 8, !dbg !120
  %s.ptr104 = inttoptr i64 %isolation103 to ptr, !dbg !120
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr104, i32 0, i32 2, !dbg !120
  %worker_count = load i64, ptr %field105, align 8, !dbg !120
  %eq = icmp eq i64 %worker_count, 0, !dbg !120
  %eq.i64 = zext i1 %eq to i64, !dbg !120
  %cond106 = trunc i64 %eq.i64 to i1, !dbg !120
  br i1 %cond106, label %then107, label %else108, !dbg !120

then107:                                          ; preds = %merge83
  %struct110 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !118
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct110, i32 0, i32 0, !dbg !118
  store i64 3, ptr %field111, align 8, !dbg !118
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct110, i32 0, i32 1, !dbg !118
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %field112, align 8, !dbg !118
  %s.ptr113 = inttoptr i64 %tget67 to ptr, !dbg !118
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr113, i32 0, i32 0, !dbg !118
  %module_name115 = load i64, ptr %field114, align 8, !dbg !118
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct110, i32 0, i32 2, !dbg !118
  store i64 %module_name115, ptr %field116, align 8, !dbg !118
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct110, i32 0, i32 3, !dbg !118
  store i64 0, ptr %field117, align 8, !dbg !118
  %field118 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct110, i32 0, i32 4, !dbg !118
  store i64 0, ptr %field118, align 8, !dbg !118
  %struct.i64119 = ptrtoint ptr %struct110 to i64, !dbg !118
  %v120 = alloca i64, align 8, !dbg !118
  store i64 %struct.i64119, ptr %v120, align 8, !dbg !118
    #dbg_declare(ptr %v120, !103, !DIExpression(), !122)
  %checker121 = load i64, ptr %checker, align 8, !dbg !118, !tbaa !5
  %s.ptr122 = inttoptr i64 %checker121 to ptr, !dbg !118
  %field123 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr122, i32 0, i32 1, !dbg !118
  %violations124 = load i64, ptr %field123, align 8, !dbg !118
  %call125 = call i64 @List.push(i64 %violations124, i64 %struct.i64119), !dbg !118
  br label %merge109, !dbg !118

else108:                                          ; preds = %merge83
  br label %merge109, !dbg !118

merge109:                                         ; preds = %else108, %then107
  %ifval126 = phi i64 [ %call125, %then107 ], [ 0, %else108 ], !dbg !118
  br label %merge76, !dbg !118
}

define i64 @capability_checker_check_call(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !123 {
entry:
  %checker = alloca i64, align 8, !dbg !119
  store i64 %0, ptr %checker, align 8, !dbg !119
  %caller = alloca i64, align 8, !dbg !119
  store i64 %1, ptr %caller, align 8, !dbg !119
  %callee = alloca i64, align 8, !dbg !119
  store i64 %2, ptr %callee, align 8, !dbg !119
  %line = alloca i64, align 8, !dbg !119
  store i64 %3, ptr %line, align 8, !dbg !119
  %col = alloca i64, align 8, !dbg !119
  store i64 %4, ptr %col, align 8, !dbg !119
  %callee_has_ffi = alloca i64, align 8, !dbg !133
  store i64 0, ptr %callee_has_ffi, align 8, !dbg !133, !tbaa !5
    #dbg_declare(ptr %callee_has_ffi, !125, !DIExpression(), !134)
  %caller_has_ffi = alloca i64, align 8, !dbg !135
  store i64 0, ptr %caller_has_ffi, align 8, !dbg !135, !tbaa !5
    #dbg_declare(ptr %caller_has_ffi, !126, !DIExpression(), !136)
  %callee_module = alloca i64, align 8, !dbg !137
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %callee_module, align 8, !dbg !137, !tbaa !5
    #dbg_declare(ptr %callee_module, !127, !DIExpression(), !138)
  %checker1 = load i64, ptr %checker, align 8, !dbg !139, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !139
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !139
  %ffi_functions = load i64, ptr %field, align 8, !dbg !139
  %call = call i64 @List.len(i64 %ffi_functions), !dbg !139
  %i = alloca i64, align 8, !dbg !139
  store i64 0, ptr %i, align 8, !dbg !139
  br label %for.cond, !dbg !139

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !139
  %cmp = icmp slt i64 %i2, %call, !dbg !139
  br i1 %cmp, label %for.body, label %for.end, !dbg !139

for.body:                                         ; preds = %for.cond
  %checker3 = load i64, ptr %checker, align 8, !dbg !140, !tbaa !5
  %s.ptr4 = inttoptr i64 %checker3 to ptr, !dbg !140
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !140
  %ffi_functions6 = load i64, ptr %field5, align 8, !dbg !140
  %i7 = load i64, ptr %i, align 8, !dbg !140, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %ffi_functions6, i64 %i7), !dbg !140
  %entry8 = alloca i64, align 8, !dbg !140
  store i64 %tget, ptr %entry8, align 8, !dbg !140
    #dbg_declare(ptr %entry8, !128, !DIExpression(), !141)
  %s.ptr9 = inttoptr i64 %tget to ptr, !dbg !140
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !140
  %func_name = load i64, ptr %field10, align 8, !dbg !140
  %callee11 = load i64, ptr %callee, align 8, !dbg !140, !tbaa !5
  %streq = call i64 @str_eq(i64 %func_name, i64 %callee11), !dbg !140
  %cond = trunc i64 %streq to i1, !dbg !140
  br i1 %cond, label %then, label %else, !dbg !140

for.inc:                                          ; preds = %merge29
  %i.cur = load i64, ptr %i, align 8, !dbg !142
  %i.next = add i64 %i.cur, 1, !dbg !142
  store i64 %i.next, ptr %i, align 8, !dbg !142
  br label %for.cond, !dbg !142

for.end:                                          ; preds = %for.cond
  %callee_has_ffi39 = load i64, ptr %callee_has_ffi, align 8, !dbg !142, !tbaa !5
  %cond40 = trunc i64 %callee_has_ffi39 to i1, !dbg !142
  br i1 %cond40, label %then41, label %else42, !dbg !142

then:                                             ; preds = %for.body
  %s.ptr12 = inttoptr i64 %tget to ptr, !dbg !140
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !140
  %has_ffi_effect = load i64, ptr %field13, align 8, !dbg !140
  %cond14 = trunc i64 %has_ffi_effect to i1, !dbg !140
  br i1 %cond14, label %then15, label %else16, !dbg !140

else:                                             ; preds = %for.body
  br label %merge, !dbg !143

merge:                                            ; preds = %else, %merge17
  %ifval20 = phi i64 [ %ifval, %merge17 ], [ 0, %else ], !dbg !143
  %s.ptr21 = inttoptr i64 %tget to ptr, !dbg !143
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 0, !dbg !143
  %func_name23 = load i64, ptr %field22, align 8, !dbg !143
  %caller24 = load i64, ptr %caller, align 8, !dbg !143, !tbaa !5
  %streq25 = call i64 @str_eq(i64 %func_name23, i64 %caller24), !dbg !143
  %cond26 = trunc i64 %streq25 to i1, !dbg !143
  br i1 %cond26, label %then27, label %else28, !dbg !143

then15:                                           ; preds = %then
  store i64 1, ptr %callee_has_ffi, align 8, !dbg !144, !tbaa !5
  %s.ptr18 = inttoptr i64 %tget to ptr, !dbg !143
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 1, !dbg !143
  %module_name = load i64, ptr %field19, align 8, !dbg !143
  store i64 %module_name, ptr %callee_module, align 8, !dbg !143, !tbaa !5
  br label %merge17, !dbg !143

else16:                                           ; preds = %then
  br label %merge17, !dbg !143

merge17:                                          ; preds = %else16, %then15
  %ifval = phi i64 [ %module_name, %then15 ], [ 0, %else16 ], !dbg !143
  br label %merge, !dbg !143

then27:                                           ; preds = %merge
  %s.ptr30 = inttoptr i64 %tget to ptr, !dbg !143
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 2, !dbg !143
  %has_ffi_effect32 = load i64, ptr %field31, align 8, !dbg !143
  %cond33 = trunc i64 %has_ffi_effect32 to i1, !dbg !143
  br i1 %cond33, label %then34, label %else35, !dbg !143

else28:                                           ; preds = %merge
  br label %merge29, !dbg !142

merge29:                                          ; preds = %else28, %merge36
  %ifval38 = phi i64 [ %ifval37, %merge36 ], [ 0, %else28 ], !dbg !142
  br label %for.inc, !dbg !142

then34:                                           ; preds = %then27
  store i64 1, ptr %caller_has_ffi, align 8, !dbg !142, !tbaa !5
  br label %merge36, !dbg !142

else35:                                           ; preds = %then27
  br label %merge36, !dbg !142

merge36:                                          ; preds = %else35, %then34
  %ifval37 = phi i64 [ 1, %then34 ], [ 0, %else35 ], !dbg !142
  br label %merge29, !dbg !142

then41:                                           ; preds = %for.end
  %caller_has_ffi44 = load i64, ptr %caller_has_ffi, align 8, !dbg !142, !tbaa !5
  %not.cmp = icmp eq i64 %caller_has_ffi44, 0, !dbg !142
  %not = zext i1 %not.cmp to i64, !dbg !142
  %cond45 = trunc i64 %not to i1, !dbg !142
  br i1 %cond45, label %then46, label %else47, !dbg !142

else42:                                           ; preds = %for.end
  br label %merge43, !dbg !145

merge43:                                          ; preds = %else42, %merge48
  %ifval116 = phi i64 [ %ifval115, %merge48 ], [ 0, %else42 ], !dbg !145
  ret i64 %ifval116, !dbg !145

then46:                                           ; preds = %then41
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !146
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !146
  store i64 1, ptr %field49, align 8, !dbg !146
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !146
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %field50, align 8, !dbg !146
  %callee_module51 = load i64, ptr %callee_module, align 8, !dbg !146, !tbaa !5
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !146
  store i64 %callee_module51, ptr %field52, align 8, !dbg !146
  %line53 = load i64, ptr %line, align 8, !dbg !146, !tbaa !5
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !146
  store i64 %line53, ptr %field54, align 8, !dbg !146
  %col55 = load i64, ptr %col, align 8, !dbg !146, !tbaa !5
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !146
  store i64 %col55, ptr %field56, align 8, !dbg !146
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !146
  %v = alloca i64, align 8, !dbg !146
  store i64 %struct.i64, ptr %v, align 8, !dbg !146
    #dbg_declare(ptr %v, !129, !DIExpression(), !147)
  %checker57 = load i64, ptr %checker, align 8, !dbg !146, !tbaa !5
  %s.ptr58 = inttoptr i64 %checker57 to ptr, !dbg !146
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 1, !dbg !146
  %violations = load i64, ptr %field59, align 8, !dbg !146
  %call60 = call i64 @List.push(i64 %violations, i64 %struct.i64), !dbg !146
  %caller_exists = alloca i64, align 8, !dbg !148
  store i64 0, ptr %caller_exists, align 8, !dbg !148, !tbaa !5
    #dbg_declare(ptr %caller_exists, !130, !DIExpression(), !149)
  %checker61 = load i64, ptr %checker, align 8, !dbg !150, !tbaa !5
  %s.ptr62 = inttoptr i64 %checker61 to ptr, !dbg !150
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 2, !dbg !150
  %ffi_functions64 = load i64, ptr %field63, align 8, !dbg !150
  %call65 = call i64 @List.len(i64 %ffi_functions64), !dbg !150
  %k = alloca i64, align 8, !dbg !150
  store i64 0, ptr %k, align 8, !dbg !150
  br label %for.cond66, !dbg !150

else47:                                           ; preds = %then41
  br label %merge48, !dbg !145

merge48:                                          ; preds = %else47, %merge96
  %ifval115 = phi i64 [ %call114, %merge96 ], [ 0, %else47 ], !dbg !145
  br label %merge43, !dbg !145

for.cond66:                                       ; preds = %for.inc68, %then46
  %i70 = load i64, ptr %k, align 8, !dbg !150
  %cmp71 = icmp slt i64 %i70, %call65, !dbg !150
  br i1 %cmp71, label %for.body67, label %for.end69, !dbg !150

for.body67:                                       ; preds = %for.cond66
  %checker72 = load i64, ptr %checker, align 8, !dbg !151, !tbaa !5
  %s.ptr73 = inttoptr i64 %checker72 to ptr, !dbg !151
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 2, !dbg !151
  %ffi_functions75 = load i64, ptr %field74, align 8, !dbg !151
  %k76 = load i64, ptr %k, align 8, !dbg !151, !tbaa !5
  %tget77 = call i64 @__typed_list_get_8(i64 %ffi_functions75, i64 %k76), !dbg !151
  %fk = alloca i64, align 8, !dbg !151
  store i64 %tget77, ptr %fk, align 8, !dbg !151
    #dbg_declare(ptr %fk, !131, !DIExpression(), !152)
  %s.ptr78 = inttoptr i64 %tget77 to ptr, !dbg !151
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr78, i32 0, i32 0, !dbg !151
  %func_name80 = load i64, ptr %field79, align 8, !dbg !151
  %caller81 = load i64, ptr %caller, align 8, !dbg !151, !tbaa !5
  %streq82 = call i64 @str_eq(i64 %func_name80, i64 %caller81), !dbg !151
  %cond83 = trunc i64 %streq82 to i1, !dbg !151
  br i1 %cond83, label %then84, label %else85, !dbg !151

for.inc68:                                        ; preds = %merge86
  %i.cur88 = load i64, ptr %k, align 8, !dbg !153
  %i.next89 = add i64 %i.cur88, 1, !dbg !153
  store i64 %i.next89, ptr %k, align 8, !dbg !153
  br label %for.cond66, !dbg !153

for.end69:                                        ; preds = %for.cond66
  %caller_exists90 = load i64, ptr %caller_exists, align 8, !dbg !153, !tbaa !5
  %not.cmp91 = icmp eq i64 %caller_exists90, 0, !dbg !153
  %not92 = zext i1 %not.cmp91 to i64, !dbg !153
  %cond93 = trunc i64 %not92 to i1, !dbg !153
  br i1 %cond93, label %then94, label %else95, !dbg !153

then84:                                           ; preds = %for.body67
  store i64 1, ptr %caller_exists, align 8, !dbg !153, !tbaa !5
  br label %merge86, !dbg !153

else85:                                           ; preds = %for.body67
  br label %merge86, !dbg !153

merge86:                                          ; preds = %else85, %then84
  %ifval87 = phi i64 [ 1, %then84 ], [ 0, %else85 ], !dbg !153
  br label %for.inc68, !dbg !153

then94:                                           ; preds = %for.end69
  %struct97 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !145
  %caller98 = load i64, ptr %caller, align 8, !dbg !145, !tbaa !5
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct97, i32 0, i32 0, !dbg !145
  store i64 %caller98, ptr %field99, align 8, !dbg !145
  %callee_module100 = load i64, ptr %callee_module, align 8, !dbg !145, !tbaa !5
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct97, i32 0, i32 1, !dbg !145
  store i64 %callee_module100, ptr %field101, align 8, !dbg !145
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct97, i32 0, i32 2, !dbg !145
  store i64 0, ptr %field102, align 8, !dbg !145
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct97, i32 0, i32 3, !dbg !145
  store i64 0, ptr %field103, align 8, !dbg !145
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct97, i32 0, i32 4, !dbg !145
  store i64 0, ptr %field104, align 8, !dbg !145
  %struct.i64105 = ptrtoint ptr %struct97 to i64, !dbg !145
  %ce = alloca i64, align 8, !dbg !145
  store i64 %struct.i64105, ptr %ce, align 8, !dbg !145
    #dbg_declare(ptr %ce, !132, !DIExpression(), !154)
  %checker106 = load i64, ptr %checker, align 8, !dbg !145, !tbaa !5
  %s.ptr107 = inttoptr i64 %checker106 to ptr, !dbg !145
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr107, i32 0, i32 2, !dbg !145
  %ffi_functions109 = load i64, ptr %field108, align 8, !dbg !145
  %call110 = call i64 @List.push(i64 %ffi_functions109, i64 %struct.i64105), !dbg !145
  br label %merge96, !dbg !145

else95:                                           ; preds = %for.end69
  br label %merge96, !dbg !145

merge96:                                          ; preds = %else95, %then94
  %ifval111 = phi i64 [ %call110, %then94 ], [ 0, %else95 ], !dbg !145
  %checker112 = load i64, ptr %checker, align 8, !dbg !145, !tbaa !5
  %caller113 = load i64, ptr %caller, align 8, !dbg !145, !tbaa !5
  %call114 = call i64 @capability_checker_mark_ffi_effect(i64 %checker112, i64 %caller113), !dbg !145
  br label %merge48, !dbg !145
}

define i64 @compute_risk_level(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5) !dbg !155 {
entry:
  %is_isolated = alloca i64, align 8, !dbg !145
  store i64 %0, ptr %is_isolated, align 8, !dbg !145
  %has_profile = alloca i64, align 8, !dbg !145
  store i64 %1, ptr %has_profile, align 8, !dbg !145
  %no_network = alloca i64, align 8, !dbg !145
  store i64 %2, ptr %no_network, align 8, !dbg !145
  %no_exec = alloca i64, align 8, !dbg !145
  store i64 %3, ptr %no_exec, align 8, !dbg !145
  %no_fs_write = alloca i64, align 8, !dbg !145
  store i64 %4, ptr %no_fs_write, align 8, !dbg !145
  %violation_count = alloca i64, align 8, !dbg !145
  store i64 %5, ptr %violation_count, align 8, !dbg !145
  %violation_count1 = load i64, ptr %violation_count, align 8, !dbg !145, !tbaa !5
  %gt = icmp sgt i64 %violation_count1, 0, !dbg !145
  %gt.i64 = zext i1 %gt to i64, !dbg !145
  %cond = trunc i64 %gt.i64 to i1, !dbg !145
  br i1 %cond, label %then, label %else, !dbg !145

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !156

else:                                             ; preds = %entry
  br label %merge, !dbg !156

merge:                                            ; preds = %else
  %is_isolated2 = load i64, ptr %is_isolated, align 8, !dbg !156, !tbaa !5
  %cond3 = trunc i64 %is_isolated2 to i1, !dbg !156
  br i1 %cond3, label %then4, label %else5, !dbg !156

then4:                                            ; preds = %merge
  %has_profile7 = load i64, ptr %has_profile, align 8, !dbg !156, !tbaa !5
  %cond8 = trunc i64 %has_profile7 to i1, !dbg !156
  br i1 %cond8, label %then9, label %else10, !dbg !156

else5:                                            ; preds = %merge
  br label %merge6, !dbg !157

merge6:                                           ; preds = %else5, %merge11
  %ifval = phi i64 [ 0, %merge11 ], [ 0, %else5 ], !dbg !157
  %has_profile12 = load i64, ptr %has_profile, align 8, !dbg !157, !tbaa !5
  %cond13 = trunc i64 %has_profile12 to i1, !dbg !157
  br i1 %cond13, label %then14, label %else15, !dbg !157

then9:                                            ; preds = %then4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !157

else10:                                           ; preds = %then4
  br label %merge11, !dbg !157

merge11:                                          ; preds = %else10
  br label %merge6, !dbg !157

then14:                                           ; preds = %merge6
  %no_network17 = load i64, ptr %no_network, align 8, !dbg !157, !tbaa !5
  %cond18 = trunc i64 %no_network17 to i1, !dbg !157
  br i1 %cond18, label %then19, label %else20, !dbg !157

else15:                                           ; preds = %merge6
  br label %merge16, !dbg !158

merge16:                                          ; preds = %else15, %merge31
  %ifval32 = phi i64 [ 0, %merge31 ], [ 0, %else15 ], !dbg !158
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), !dbg !159

then19:                                           ; preds = %then14
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), !dbg !160

else20:                                           ; preds = %then14
  br label %merge21, !dbg !160

merge21:                                          ; preds = %else20
  %no_exec22 = load i64, ptr %no_exec, align 8, !dbg !160, !tbaa !5
  %cond23 = trunc i64 %no_exec22 to i1, !dbg !160
  br i1 %cond23, label %then24, label %else25, !dbg !160

then24:                                           ; preds = %merge21
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !161

else25:                                           ; preds = %merge21
  br label %merge26, !dbg !161

merge26:                                          ; preds = %else25
  %no_fs_write27 = load i64, ptr %no_fs_write, align 8, !dbg !161, !tbaa !5
  %cond28 = trunc i64 %no_fs_write27 to i1, !dbg !161
  br i1 %cond28, label %then29, label %else30, !dbg !161

then29:                                           ; preds = %merge26
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), !dbg !158

else30:                                           ; preds = %merge26
  br label %merge31, !dbg !158

merge31:                                          ; preds = %else30
  br label %merge16, !dbg !158
}

define i64 @capability_checker_generate_audit(i64 %0) !dbg !162 {
entry:
  %checker = alloca i64, align 8, !dbg !159
  store i64 %0, ptr %checker, align 8, !dbg !159
  %entries = alloca i64, align 8, !dbg !173
  %call = call i64 @List.new(), !dbg !173
  store i64 %call, ptr %entries, align 8, !dbg !173, !tbaa !5
    #dbg_declare(ptr %entries, !164, !DIExpression(), !174)
  %checker1 = load i64, ptr %checker, align 8, !dbg !175, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !175
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !175
  %modules = load i64, ptr %field, align 8, !dbg !175
  %call2 = call i64 @List.len(i64 %modules), !dbg !175
  %i = alloca i64, align 8, !dbg !175
  store i64 0, ptr %i, align 8, !dbg !175
  br label %for.cond, !dbg !175

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !175
  %cmp = icmp slt i64 %i3, %call2, !dbg !175
  br i1 %cmp, label %for.body, label %for.end, !dbg !175

for.body:                                         ; preds = %for.cond
  %checker4 = load i64, ptr %checker, align 8, !dbg !176, !tbaa !5
  %s.ptr5 = inttoptr i64 %checker4 to ptr, !dbg !176
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !176
  %modules7 = load i64, ptr %field6, align 8, !dbg !176
  %i8 = load i64, ptr %i, align 8, !dbg !176, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %modules7, i64 %i8), !dbg !176
  %m = alloca i64, align 8, !dbg !176
  store i64 %tget, ptr %m, align 8, !dbg !176
    #dbg_declare(ptr %m, !165, !DIExpression(), !177)
  %func_count = alloca i64, align 8, !dbg !178
  store i64 0, ptr %func_count, align 8, !dbg !178, !tbaa !5
    #dbg_declare(ptr %func_count, !166, !DIExpression(), !179)
  %checker9 = load i64, ptr %checker, align 8, !dbg !180, !tbaa !5
  %s.ptr10 = inttoptr i64 %checker9 to ptr, !dbg !180
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !180
  %ffi_functions = load i64, ptr %field11, align 8, !dbg !180
  %call12 = call i64 @List.len(i64 %ffi_functions), !dbg !180
  %j = alloca i64, align 8, !dbg !180
  store i64 0, ptr %j, align 8, !dbg !180
  br label %for.cond13, !dbg !180

for.inc:                                          ; preds = %for.end39
  %i.cur102 = load i64, ptr %i, align 8, !dbg !181
  %i.next103 = add i64 %i.cur102, 1, !dbg !181
  store i64 %i.next103, ptr %i, align 8, !dbg !181
  br label %for.cond, !dbg !181

for.end:                                          ; preds = %for.cond
  %entries104 = load i64, ptr %entries, align 8, !dbg !182, !tbaa !5
  ret i64 %entries104, !dbg !182

for.cond13:                                       ; preds = %for.inc15, %for.body
  %i17 = load i64, ptr %j, align 8, !dbg !180
  %cmp18 = icmp slt i64 %i17, %call12, !dbg !180
  br i1 %cmp18, label %for.body14, label %for.end16, !dbg !180

for.body14:                                       ; preds = %for.cond13
  %checker19 = load i64, ptr %checker, align 8, !dbg !183, !tbaa !5
  %s.ptr20 = inttoptr i64 %checker19 to ptr, !dbg !183
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 2, !dbg !183
  %ffi_functions22 = load i64, ptr %field21, align 8, !dbg !183
  %j23 = load i64, ptr %j, align 8, !dbg !183, !tbaa !5
  %tget24 = call i64 @__typed_list_get_8(i64 %ffi_functions22, i64 %j23), !dbg !183
  %f = alloca i64, align 8, !dbg !183
  store i64 %tget24, ptr %f, align 8, !dbg !183
    #dbg_declare(ptr %f, !167, !DIExpression(), !184)
  %s.ptr25 = inttoptr i64 %tget24 to ptr, !dbg !183
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 1, !dbg !183
  %module_name = load i64, ptr %field26, align 8, !dbg !183
  %s.ptr27 = inttoptr i64 %tget to ptr, !dbg !183
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 0, !dbg !183
  %module_name29 = load i64, ptr %field28, align 8, !dbg !183
  %streq = call i64 @str_eq(i64 %module_name, i64 %module_name29), !dbg !183
  %cond = trunc i64 %streq to i1, !dbg !183
  br i1 %cond, label %then, label %else, !dbg !183

for.inc15:                                        ; preds = %merge
  %i.cur = load i64, ptr %j, align 8, !dbg !185
  %i.next = add i64 %i.cur, 1, !dbg !185
  store i64 %i.next, ptr %j, align 8, !dbg !185
  br label %for.cond13, !dbg !185

for.end16:                                        ; preds = %for.cond13
  %viol_count = alloca i64, align 8, !dbg !186
  store i64 0, ptr %viol_count, align 8, !dbg !186, !tbaa !5
    #dbg_declare(ptr %viol_count, !168, !DIExpression(), !187)
  %checker31 = load i64, ptr %checker, align 8, !dbg !188, !tbaa !5
  %s.ptr32 = inttoptr i64 %checker31 to ptr, !dbg !188
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 1, !dbg !188
  %violations = load i64, ptr %field33, align 8, !dbg !188
  %call34 = call i64 @List.len(i64 %violations), !dbg !188
  %j35 = alloca i64, align 8, !dbg !188
  store i64 0, ptr %j35, align 8, !dbg !188
  br label %for.cond36, !dbg !188

then:                                             ; preds = %for.body14
  %func_count30 = load i64, ptr %func_count, align 8, !dbg !185, !tbaa !5
  %add = add i64 %func_count30, 1, !dbg !185
  store i64 %add, ptr %func_count, align 8, !dbg !185, !tbaa !5
  br label %merge, !dbg !185

else:                                             ; preds = %for.body14
  br label %merge, !dbg !185

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !185
  br label %for.inc15, !dbg !185

for.cond36:                                       ; preds = %for.inc38, %for.end16
  %i40 = load i64, ptr %j35, align 8, !dbg !188
  %cmp41 = icmp slt i64 %i40, %call34, !dbg !188
  br i1 %cmp41, label %for.body37, label %for.end39, !dbg !188

for.body37:                                       ; preds = %for.cond36
  %checker42 = load i64, ptr %checker, align 8, !dbg !189, !tbaa !5
  %s.ptr43 = inttoptr i64 %checker42 to ptr, !dbg !189
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 1, !dbg !189
  %violations45 = load i64, ptr %field44, align 8, !dbg !189
  %j46 = load i64, ptr %j35, align 8, !dbg !189, !tbaa !5
  %tget47 = call i64 @__typed_list_get_8(i64 %violations45, i64 %j46), !dbg !189
  %vr = alloca i64, align 8, !dbg !189
  store i64 %tget47, ptr %vr, align 8, !dbg !189
    #dbg_declare(ptr %vr, !169, !DIExpression(), !190)
  %s.ptr48 = inttoptr i64 %tget47 to ptr, !dbg !189
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 2, !dbg !189
  %module_name50 = load i64, ptr %field49, align 8, !dbg !189
  %s.ptr51 = inttoptr i64 %tget to ptr, !dbg !189
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 0, !dbg !189
  %module_name53 = load i64, ptr %field52, align 8, !dbg !189
  %streq54 = call i64 @str_eq(i64 %module_name50, i64 %module_name53), !dbg !189
  %cond55 = trunc i64 %streq54 to i1, !dbg !189
  br i1 %cond55, label %then56, label %else57, !dbg !189

for.inc38:                                        ; preds = %merge58
  %i.cur62 = load i64, ptr %j35, align 8, !dbg !191
  %i.next63 = add i64 %i.cur62, 1, !dbg !191
  store i64 %i.next63, ptr %j35, align 8, !dbg !191
  br label %for.cond36, !dbg !191

for.end39:                                        ; preds = %for.cond36
  %s.ptr64 = inttoptr i64 %tget to ptr, !dbg !192
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 1, !dbg !192
  %profile_name = load i64, ptr %field65, align 8, !dbg !192
  %streq66 = call i64 @str_eq(i64 %profile_name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !192
  %strne.cmp = icmp eq i64 %streq66, 0, !dbg !192
  %strne = zext i1 %strne.cmp to i64, !dbg !192
  %has_prof = alloca i64, align 8, !dbg !192
  store i64 %strne, ptr %has_prof, align 8, !dbg !192
    #dbg_declare(ptr %has_prof, !170, !DIExpression(), !193)
  %s.ptr67 = inttoptr i64 %tget to ptr, !dbg !194
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr67, i32 0, i32 2, !dbg !194
  %isolation = load i64, ptr %field68, align 8, !dbg !194
  %s.ptr69 = inttoptr i64 %isolation to ptr, !dbg !194
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 0, !dbg !194
  %enabled = load i64, ptr %field70, align 8, !dbg !194
  %s.ptr71 = inttoptr i64 %tget to ptr, !dbg !194
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 3, !dbg !194
  %no_network = load i64, ptr %field72, align 8, !dbg !194
  %s.ptr73 = inttoptr i64 %tget to ptr, !dbg !194
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 4, !dbg !194
  %no_exec = load i64, ptr %field74, align 8, !dbg !194
  %s.ptr75 = inttoptr i64 %tget to ptr, !dbg !194
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 5, !dbg !194
  %no_fs_write = load i64, ptr %field76, align 8, !dbg !194
  %viol_count77 = load i64, ptr %viol_count, align 8, !dbg !194, !tbaa !5
  %call78 = call i64 @compute_risk_level(i64 %enabled, i64 %strne, i64 %no_network, i64 %no_exec, i64 %no_fs_write, i64 %viol_count77), !dbg !194
  %risk = alloca i64, align 8, !dbg !194
  store i64 %call78, ptr %risk, align 8, !dbg !194
    #dbg_declare(ptr %risk, !171, !DIExpression(), !195)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !181
  %s.ptr79 = inttoptr i64 %tget to ptr, !dbg !181
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr79, i32 0, i32 0, !dbg !181
  %module_name81 = load i64, ptr %field80, align 8, !dbg !181
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !181
  store i64 %module_name81, ptr %field82, align 8, !dbg !181
  %s.ptr83 = inttoptr i64 %tget to ptr, !dbg !181
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr83, i32 0, i32 1, !dbg !181
  %profile_name85 = load i64, ptr %field84, align 8, !dbg !181
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !181
  store i64 %profile_name85, ptr %field86, align 8, !dbg !181
  %s.ptr87 = inttoptr i64 %tget to ptr, !dbg !181
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr87, i32 0, i32 2, !dbg !181
  %isolation89 = load i64, ptr %field88, align 8, !dbg !181
  %s.ptr90 = inttoptr i64 %isolation89 to ptr, !dbg !181
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr90, i32 0, i32 0, !dbg !181
  %enabled92 = load i64, ptr %field91, align 8, !dbg !181
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !181
  store i64 %enabled92, ptr %field93, align 8, !dbg !181
  %func_count94 = load i64, ptr %func_count, align 8, !dbg !181, !tbaa !5
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !181
  store i64 %func_count94, ptr %field95, align 8, !dbg !181
  %viol_count96 = load i64, ptr %viol_count, align 8, !dbg !181, !tbaa !5
  %field97 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !181
  store i64 %viol_count96, ptr %field97, align 8, !dbg !181
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !181
  store i64 %call78, ptr %field98, align 8, !dbg !181
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !181
  %entry99 = alloca i64, align 8, !dbg !181
  store i64 %struct.i64, ptr %entry99, align 8, !dbg !181
    #dbg_declare(ptr %entry99, !172, !DIExpression(), !196)
  %entries100 = load i64, ptr %entries, align 8, !dbg !181, !tbaa !5
  %call101 = call i64 @List.push(i64 %entries100, i64 %struct.i64), !dbg !181
  br label %for.inc, !dbg !181

then56:                                           ; preds = %for.body37
  %viol_count59 = load i64, ptr %viol_count, align 8, !dbg !191, !tbaa !5
  %add60 = add i64 %viol_count59, 1, !dbg !191
  store i64 %add60, ptr %viol_count, align 8, !dbg !191, !tbaa !5
  br label %merge58, !dbg !191

else57:                                           ; preds = %for.body37
  br label %merge58, !dbg !191

merge58:                                          ; preds = %else57, %then56
  %ifval61 = phi i64 [ %add60, %then56 ], [ 0, %else57 ], !dbg !191
  br label %for.inc38, !dbg !191
}

define i64 @audit_entry_risk_level(i64 %0) !dbg !197 {
entry:
  %entry1 = alloca i64, align 8, !dbg !182
  store i64 %0, ptr %entry1, align 8, !dbg !182
  %entry2 = load i64, ptr %entry1, align 8, !dbg !200, !tbaa !5
  %s.ptr = inttoptr i64 %entry2 to ptr, !dbg !200
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !200
  %profile_name = load i64, ptr %field, align 8, !dbg !200
  %streq = call i64 @str_eq(i64 %profile_name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !200
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !200
  %strne = zext i1 %strne.cmp to i64, !dbg !200
  %has_prof = alloca i64, align 8, !dbg !200
  store i64 %strne, ptr %has_prof, align 8, !dbg !200
    #dbg_declare(ptr %has_prof, !199, !DIExpression(), !201)
  %entry3 = load i64, ptr %entry1, align 8, !dbg !202, !tbaa !5
  %s.ptr4 = inttoptr i64 %entry3 to ptr, !dbg !202
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !202
  %is_isolated = load i64, ptr %field5, align 8, !dbg !202
  %entry6 = load i64, ptr %entry1, align 8, !dbg !202, !tbaa !5
  %s.ptr7 = inttoptr i64 %entry6 to ptr, !dbg !202
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 4, !dbg !202
  %violation_count = load i64, ptr %field8, align 8, !dbg !202
  %call = call i64 @compute_risk_level(i64 %is_isolated, i64 %strne, i64 0, i64 0, i64 0, i64 %violation_count), !dbg !202
  ret i64 %call, !dbg !202
}

define i64 @capability_checker_audit_summary(i64 %0) !dbg !203 {
entry:
  %checker = alloca i64, align 8, !dbg !202
  store i64 %0, ptr %checker, align 8, !dbg !202
  %checker1 = load i64, ptr %checker, align 8, !dbg !208, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !208
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !208
  %modules = load i64, ptr %field, align 8, !dbg !208
  %call = call i64 @List.len(i64 %modules), !dbg !208
  %mod_count = alloca i64, align 8, !dbg !208
  store i64 %call, ptr %mod_count, align 8, !dbg !208
    #dbg_declare(ptr %mod_count, !205, !DIExpression(), !209)
  %checker2 = load i64, ptr %checker, align 8, !dbg !210, !tbaa !5
  %s.ptr3 = inttoptr i64 %checker2 to ptr, !dbg !210
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !210
  %violations = load i64, ptr %field4, align 8, !dbg !210
  %call5 = call i64 @List.len(i64 %violations), !dbg !210
  %viol_count = alloca i64, align 8, !dbg !210
  store i64 %call5, ptr %viol_count, align 8, !dbg !210
    #dbg_declare(ptr %viol_count, !206, !DIExpression(), !211)
  %checker6 = load i64, ptr %checker, align 8, !dbg !212, !tbaa !5
  %s.ptr7 = inttoptr i64 %checker6 to ptr, !dbg !212
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 2, !dbg !212
  %ffi_functions = load i64, ptr %field8, align 8, !dbg !212
  %call9 = call i64 @List.len(i64 %ffi_functions), !dbg !212
  %func_count = alloca i64, align 8, !dbg !212
  store i64 %call9, ptr %func_count, align 8, !dbg !212
    #dbg_declare(ptr %func_count, !207, !DIExpression(), !213)
  %istr = call i64 @__vela_i64_to_string(i64 %call), !dbg !214
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), i64 %istr), !dbg !214
  %concat10 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !214
  %istr11 = call i64 @__vela_i64_to_string(i64 %call9), !dbg !214
  %concat12 = call i64 @__vela_string_concat(i64 %concat10, i64 %istr11), !dbg !214
  %concat13 = call i64 @__vela_string_concat(i64 %concat12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !214
  %istr14 = call i64 @__vela_i64_to_string(i64 %call5), !dbg !214
  %concat15 = call i64 @__vela_string_concat(i64 %concat13, i64 %istr14), !dbg !214
  %concat16 = call i64 @__vela_string_concat(i64 %concat15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !214
  ret i64 %concat16, !dbg !214
}

declare i64 @__vela_i64_to_string(i64)

declare i64 @__vela_string_concat(i64, i64)

define i64 @capability_checker_violation_count(i64 %0) !dbg !215 {
entry:
  %checker = alloca i64, align 8, !dbg !214
  store i64 %0, ptr %checker, align 8, !dbg !214
  %checker1 = load i64, ptr %checker, align 8, !dbg !216, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !216
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !216
  %violations = load i64, ptr %field, align 8, !dbg !216
  %call = call i64 @List.len(i64 %violations), !dbg !216
  ret i64 %call, !dbg !216
}

define i64 @capability_checker_has_violations(i64 %0) !dbg !217 {
entry:
  %checker = alloca i64, align 8, !dbg !216
  store i64 %0, ptr %checker, align 8, !dbg !216
  %checker1 = load i64, ptr %checker, align 8, !dbg !216, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !216
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !216
  %violations = load i64, ptr %field, align 8, !dbg !216
  %call = call i64 @List.len(i64 %violations), !dbg !216
  %gt = icmp sgt i64 %call, 0, !dbg !216
  %gt.i64 = zext i1 %gt to i64, !dbg !216
  %cond = trunc i64 %gt.i64 to i1, !dbg !216
  br i1 %cond, label %then, label %else, !dbg !216

then:                                             ; preds = %entry
  ret i64 1, !dbg !218

else:                                             ; preds = %entry
  br label %merge, !dbg !218

merge:                                            ; preds = %else
  ret i64 0, !dbg !219
}

define i64 @capability_checker_module_count(i64 %0) !dbg !220 {
entry:
  %checker = alloca i64, align 8, !dbg !219
  store i64 %0, ptr %checker, align 8, !dbg !219
  %checker1 = load i64, ptr %checker, align 8, !dbg !221, !tbaa !5
  %s.ptr = inttoptr i64 %checker1 to ptr, !dbg !221
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !221
  %modules = load i64, ptr %field, align 8, !dbg !221
  %call = call i64 @List.len(i64 %modules), !dbg !221
  ret i64 %call, !dbg !221
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/ffi/capability.vl", directory: ".")
!2 = distinct !DISubprogram(name: "cap_violation_kind_to_string", linkageName: "cap_violation_kind_to_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 74, column: 16, scope: !2)
!10 = !DILocation(line: 68, column: 49, scope: !2)
!11 = !DILocation(line: 69, column: 49, scope: !2)
!12 = !DILocation(line: 70, column: 47, scope: !2)
!13 = !DILocation(line: 71, column: 49, scope: !2)
!14 = !DILocation(line: 72, column: 51, scope: !2)
!15 = !DILocation(line: 73, column: 49, scope: !2)
!16 = distinct !DISubprogram(name: "isolation_config_default", linkageName: "isolation_config_default", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 79, column: 5, scope: !16)
!18 = distinct !DISubprogram(name: "isolation_config_strict", linkageName: "isolation_config_strict", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 91, column: 5, scope: !18)
!20 = distinct !DISubprogram(name: "module_capability_new", linkageName: "module_capability_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 103, column: 5, scope: !20)
!22 = distinct !DISubprogram(name: "capability_checker_new", linkageName: "capability_checker_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 116, column: 5, scope: !22)
!24 = distinct !DISubprogram(name: "find_module_registered", linkageName: "find_module_registered", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !25)
!25 = !{!26}
!26 = !DILocalVariable(name: "m", scope: !24, file: !1, line: 126, type: !27)
!27 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!28 = !DILocation(line: 125, column: 5, scope: !24)
!29 = !DILocation(line: 126, column: 9, scope: !24)
!30 = !DILocation(line: 126, scope: !24)
!31 = !DILocation(line: 127, column: 36, scope: !24)
!32 = !DILocation(line: 129, column: 5, scope: !24)
!33 = distinct !DISubprogram(name: "func_has_ffi_effect", linkageName: "func_has_ffi_effect", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !34)
!34 = !{!35}
!35 = !DILocalVariable(name: "entry", scope: !33, file: !1, line: 134, type: !27)
!36 = !DILocation(line: 133, column: 5, scope: !33)
!37 = !DILocation(line: 134, column: 9, scope: !33)
!38 = !DILocation(line: 134, scope: !33)
!39 = !DILocation(line: 136, column: 13, scope: !33)
!40 = !DILocation(line: 139, column: 5, scope: !33)
!41 = distinct !DISubprogram(name: "func_module_name", linkageName: "func_module_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !42)
!42 = !{!43}
!43 = !DILocalVariable(name: "entry", scope: !41, file: !1, line: 144, type: !27)
!44 = !DILocation(line: 143, column: 5, scope: !41)
!45 = !DILocation(line: 144, column: 9, scope: !41)
!46 = !DILocation(line: 144, scope: !41)
!47 = !DILocation(line: 146, column: 13, scope: !41)
!48 = !DILocation(line: 149, column: 5, scope: !41)
!49 = distinct !DISubprogram(name: "capability_checker_register_module", linkageName: "capability_checker_register_module", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !50)
!50 = !{!51, !52}
!51 = !DILocalVariable(name: "existing", scope: !49, file: !1, line: 155, type: !27)
!52 = !DILocalVariable(name: "v", scope: !49, file: !1, line: 157, type: !27)
!53 = !DILocation(line: 153, column: 46, scope: !49)
!54 = !DILocation(line: 154, column: 5, scope: !49)
!55 = !DILocation(line: 155, column: 9, scope: !49)
!56 = !DILocation(line: 155, scope: !49)
!57 = !DILocation(line: 165, column: 13, scope: !49)
!58 = !DILocation(line: 157, column: 13, scope: !49)
!59 = !DILocation(line: 157, scope: !49)
!60 = distinct !DISubprogram(name: "capability_checker_register_ffi_func", linkageName: "capability_checker_register_ffi_func", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !61)
!61 = !{!62, !63, !64, !65, !66}
!62 = !DILocalVariable(name: "ef", scope: !60, file: !1, line: 174, type: !27)
!63 = !DILocalVariable(name: "dv", scope: !60, file: !1, line: 176, type: !27)
!64 = !DILocalVariable(name: "has_cap", scope: !60, file: !1, line: 187, type: !27)
!65 = !DILocalVariable(name: "m", scope: !60, file: !1, line: 189, type: !27)
!66 = !DILocalVariable(name: "entry", scope: !60, file: !1, line: 194, type: !27)
!67 = !DILocation(line: 172, column: 46, scope: !60)
!68 = !DILocation(line: 173, column: 5, scope: !60)
!69 = !DILocation(line: 174, column: 9, scope: !60)
!70 = !DILocation(line: 174, scope: !60)
!71 = !DILocation(line: 184, column: 13, scope: !60)
!72 = !DILocation(line: 187, column: 5, scope: !60)
!73 = !DILocation(line: 187, scope: !60)
!74 = !DILocation(line: 188, column: 5, scope: !60)
!75 = !DILocation(line: 176, column: 13, scope: !60)
!76 = !DILocation(line: 176, scope: !60)
!77 = !DILocation(line: 189, column: 9, scope: !60)
!78 = !DILocation(line: 189, scope: !60)
!79 = !DILocation(line: 191, column: 21, scope: !60)
!80 = !DILocation(line: 194, column: 5, scope: !60)
!81 = !DILocation(line: 194, scope: !60)
!82 = distinct !DISubprogram(name: "capability_checker_mark_ffi_effect", linkageName: "capability_checker_mark_ffi_effect", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !83)
!83 = !{!84, !85, !86}
!84 = !DILocalVariable(name: "new_list", scope: !82, file: !1, line: 205, type: !27)
!85 = !DILocalVariable(name: "entry", scope: !82, file: !1, line: 207, type: !27)
!86 = !DILocalVariable(name: "updated", scope: !82, file: !1, line: 209, type: !27)
!87 = !DILocation(line: 205, column: 5, scope: !82)
!88 = !DILocation(line: 205, scope: !82)
!89 = !DILocation(line: 206, column: 5, scope: !82)
!90 = !DILocation(line: 207, column: 9, scope: !82)
!91 = !DILocation(line: 207, scope: !82)
!92 = !DILocation(line: 209, column: 13, scope: !82)
!93 = !DILocation(line: 219, column: 27, scope: !82)
!94 = !DILocation(line: 209, scope: !82)
!95 = distinct !DISubprogram(name: "capability_checker_validate", linkageName: "capability_checker_validate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !96)
!96 = !{!97, !98, !99, !100, !101, !102, !103}
!97 = !DILocalVariable(name: "entry", scope: !95, file: !1, line: 225, type: !27)
!98 = !DILocalVariable(name: "cap_found", scope: !95, file: !1, line: 226, type: !27)
!99 = !DILocalVariable(name: "m", scope: !95, file: !1, line: 228, type: !27)
!100 = !DILocalVariable(name: "v", scope: !95, file: !1, line: 232, type: !27)
!101 = !DILocalVariable(name: "m", scope: !95, file: !1, line: 243, type: !27)
!102 = !DILocalVariable(name: "v", scope: !95, file: !1, line: 246, type: !27)
!103 = !DILocalVariable(name: "v", scope: !95, file: !1, line: 256, type: !27)
!104 = !DILocation(line: 224, column: 5, scope: !95)
!105 = !DILocation(line: 225, column: 9, scope: !95)
!106 = !DILocation(line: 225, scope: !95)
!107 = !DILocation(line: 226, column: 9, scope: !95)
!108 = !DILocation(line: 226, scope: !95)
!109 = !DILocation(line: 227, column: 9, scope: !95)
!110 = !DILocation(line: 232, column: 13, scope: !95)
!111 = !DILocation(line: 242, column: 5, scope: !95)
!112 = !DILocation(line: 228, column: 13, scope: !95)
!113 = !DILocation(line: 228, scope: !95)
!114 = !DILocation(line: 229, column: 63, scope: !95)
!115 = !DILocation(line: 232, scope: !95)
!116 = !DILocation(line: 243, column: 9, scope: !95)
!117 = !DILocation(line: 243, scope: !95)
!118 = !DILocation(line: 256, column: 17, scope: !95)
!119 = !DILocation(line: 267, column: 23, scope: !95)
!120 = !DILocation(line: 246, column: 17, scope: !95)
!121 = !DILocation(line: 246, scope: !95)
!122 = !DILocation(line: 256, scope: !95)
!123 = distinct !DISubprogram(name: "capability_checker_check_call", linkageName: "capability_checker_check_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !124)
!124 = !{!125, !126, !127, !128, !129, !130, !131, !132}
!125 = !DILocalVariable(name: "callee_has_ffi", scope: !123, file: !1, line: 271, type: !27)
!126 = !DILocalVariable(name: "caller_has_ffi", scope: !123, file: !1, line: 272, type: !27)
!127 = !DILocalVariable(name: "callee_module", scope: !123, file: !1, line: 273, type: !27)
!128 = !DILocalVariable(name: "entry", scope: !123, file: !1, line: 275, type: !27)
!129 = !DILocalVariable(name: "v", scope: !123, file: !1, line: 290, type: !27)
!130 = !DILocalVariable(name: "caller_exists", scope: !123, file: !1, line: 299, type: !27)
!131 = !DILocalVariable(name: "fk", scope: !123, file: !1, line: 301, type: !27)
!132 = !DILocalVariable(name: "ce", scope: !123, file: !1, line: 305, type: !27)
!133 = !DILocation(line: 271, column: 5, scope: !123)
!134 = !DILocation(line: 271, scope: !123)
!135 = !DILocation(line: 272, column: 5, scope: !123)
!136 = !DILocation(line: 272, scope: !123)
!137 = !DILocation(line: 273, column: 5, scope: !123)
!138 = !DILocation(line: 273, scope: !123)
!139 = !DILocation(line: 274, column: 5, scope: !123)
!140 = !DILocation(line: 275, column: 9, scope: !123)
!141 = !DILocation(line: 275, scope: !123)
!142 = !DILocation(line: 284, column: 32, scope: !123)
!143 = !DILocation(line: 279, column: 31, scope: !123)
!144 = !DILocation(line: 278, column: 32, scope: !123)
!145 = !DILocation(line: 305, column: 17, scope: !123)
!146 = !DILocation(line: 290, column: 13, scope: !123)
!147 = !DILocation(line: 290, scope: !123)
!148 = !DILocation(line: 299, column: 13, scope: !123)
!149 = !DILocation(line: 299, scope: !123)
!150 = !DILocation(line: 300, column: 13, scope: !123)
!151 = !DILocation(line: 301, column: 17, scope: !123)
!152 = !DILocation(line: 301, scope: !123)
!153 = !DILocation(line: 302, column: 59, scope: !123)
!154 = !DILocation(line: 305, scope: !123)
!155 = distinct !DISubprogram(name: "compute_risk_level", linkageName: "compute_risk_level", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!156 = !DILocation(line: 320, column: 30, scope: !155)
!157 = !DILocation(line: 322, column: 26, scope: !155)
!158 = !DILocation(line: 327, column: 26, scope: !155)
!159 = !DILocation(line: 329, column: 5, scope: !155)
!160 = !DILocation(line: 325, column: 25, scope: !155)
!161 = !DILocation(line: 326, column: 22, scope: !155)
!162 = distinct !DISubprogram(name: "capability_checker_generate_audit", linkageName: "capability_checker_generate_audit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !163)
!163 = !{!164, !165, !166, !167, !168, !169, !170, !171, !172}
!164 = !DILocalVariable(name: "entries", scope: !162, file: !1, line: 333, type: !27)
!165 = !DILocalVariable(name: "m", scope: !162, file: !1, line: 335, type: !27)
!166 = !DILocalVariable(name: "func_count", scope: !162, file: !1, line: 336, type: !27)
!167 = !DILocalVariable(name: "f", scope: !162, file: !1, line: 338, type: !27)
!168 = !DILocalVariable(name: "viol_count", scope: !162, file: !1, line: 343, type: !27)
!169 = !DILocalVariable(name: "vr", scope: !162, file: !1, line: 345, type: !27)
!170 = !DILocalVariable(name: "has_prof", scope: !162, file: !1, line: 350, type: !27)
!171 = !DILocalVariable(name: "risk", scope: !162, file: !1, line: 351, type: !27)
!172 = !DILocalVariable(name: "entry", scope: !162, file: !1, line: 352, type: !27)
!173 = !DILocation(line: 333, column: 5, scope: !162)
!174 = !DILocation(line: 333, scope: !162)
!175 = !DILocation(line: 334, column: 5, scope: !162)
!176 = !DILocation(line: 335, column: 9, scope: !162)
!177 = !DILocation(line: 335, scope: !162)
!178 = !DILocation(line: 336, column: 9, scope: !162)
!179 = !DILocation(line: 336, scope: !162)
!180 = !DILocation(line: 337, column: 9, scope: !162)
!181 = !DILocation(line: 352, column: 9, scope: !162)
!182 = !DILocation(line: 362, column: 5, scope: !162)
!183 = !DILocation(line: 338, column: 13, scope: !162)
!184 = !DILocation(line: 338, scope: !162)
!185 = !DILocation(line: 340, column: 28, scope: !162)
!186 = !DILocation(line: 343, column: 9, scope: !162)
!187 = !DILocation(line: 343, scope: !162)
!188 = !DILocation(line: 344, column: 9, scope: !162)
!189 = !DILocation(line: 345, column: 13, scope: !162)
!190 = !DILocation(line: 345, scope: !162)
!191 = !DILocation(line: 347, column: 28, scope: !162)
!192 = !DILocation(line: 350, column: 9, scope: !162)
!193 = !DILocation(line: 350, scope: !162)
!194 = !DILocation(line: 351, column: 9, scope: !162)
!195 = !DILocation(line: 351, scope: !162)
!196 = !DILocation(line: 352, scope: !162)
!197 = distinct !DISubprogram(name: "audit_entry_risk_level", linkageName: "audit_entry_risk_level", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !198)
!198 = !{!199}
!199 = !DILocalVariable(name: "has_prof", scope: !197, file: !1, line: 366, type: !27)
!200 = !DILocation(line: 366, column: 5, scope: !197)
!201 = !DILocation(line: 366, scope: !197)
!202 = !DILocation(line: 367, column: 5, scope: !197)
!203 = distinct !DISubprogram(name: "capability_checker_audit_summary", linkageName: "capability_checker_audit_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !204)
!204 = !{!205, !206, !207}
!205 = !DILocalVariable(name: "mod_count", scope: !203, file: !1, line: 372, type: !27)
!206 = !DILocalVariable(name: "viol_count", scope: !203, file: !1, line: 373, type: !27)
!207 = !DILocalVariable(name: "func_count", scope: !203, file: !1, line: 374, type: !27)
!208 = !DILocation(line: 372, column: 5, scope: !203)
!209 = !DILocation(line: 372, scope: !203)
!210 = !DILocation(line: 373, column: 5, scope: !203)
!211 = !DILocation(line: 373, scope: !203)
!212 = !DILocation(line: 374, column: 5, scope: !203)
!213 = !DILocation(line: 374, scope: !203)
!214 = !DILocation(line: 375, column: 5, scope: !203)
!215 = distinct !DISubprogram(name: "capability_checker_violation_count", linkageName: "capability_checker_violation_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!216 = !DILocation(line: 379, column: 5, scope: !215)
!217 = distinct !DISubprogram(name: "capability_checker_has_violations", linkageName: "capability_checker_has_violations", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!218 = !DILocation(line: 383, column: 39, scope: !217)
!219 = !DILocation(line: 384, column: 5, scope: !217)
!220 = distinct !DISubprogram(name: "capability_checker_module_count", linkageName: "capability_checker_module_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!221 = !DILocation(line: 388, column: 5, scope: !220)
