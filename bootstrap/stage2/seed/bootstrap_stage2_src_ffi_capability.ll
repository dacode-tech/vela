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

declare void @println(ptr)

declare void @eprintln(ptr)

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

define i64 @IsolationConfig.__field_get_enabled(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %enabled = load i64, ptr %f.ptr, align 8
  ret i64 %enabled
}

define i64 @IsolationConfig.__field_set_enabled(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IsolationConfig.__field_get_transport(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %transport = load i64, ptr %f.ptr, align 8
  ret i64 %transport
}

define i64 @IsolationConfig.__field_set_transport(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IsolationConfig.__field_get_worker_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %worker_count = load i64, ptr %f.ptr, align 8
  ret i64 %worker_count
}

define i64 @IsolationConfig.__field_set_worker_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IsolationConfig.__field_get_restart_on_crash(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %restart_on_crash = load i64, ptr %f.ptr, align 8
  ret i64 %restart_on_crash
}

define i64 @IsolationConfig.__field_set_restart_on_crash(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IsolationConfig.__field_get_max_restarts(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %max_restarts = load i64, ptr %f.ptr, align 8
  ret i64 %max_restarts
}

define i64 @IsolationConfig.__field_set_max_restarts(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IsolationConfig.__field_get_timeout_secs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %timeout_secs = load i64, ptr %f.ptr, align 8
  ret i64 %timeout_secs
}

define i64 @IsolationConfig.__field_set_timeout_secs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IsolationConfig.__field_get_max_memory_bytes(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %max_memory_bytes = load i64, ptr %f.ptr, align 8
  ret i64 %max_memory_bytes
}

define i64 @IsolationConfig.__field_set_max_memory_bytes(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleCapability.__field_get_module_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %module_name = load i64, ptr %f.ptr, align 8
  ret i64 %module_name
}

define i64 @ModuleCapability.__field_set_module_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleCapability.__field_get_profile_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %profile_name = load i64, ptr %f.ptr, align 8
  ret i64 %profile_name
}

define i64 @ModuleCapability.__field_set_profile_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleCapability.__field_get_isolation(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %isolation = load i64, ptr %f.ptr, align 8
  ret i64 %isolation
}

define i64 @ModuleCapability.__field_set_isolation(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleCapability.__field_get_no_network(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %no_network = load i64, ptr %f.ptr, align 8
  ret i64 %no_network
}

define i64 @ModuleCapability.__field_set_no_network(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleCapability.__field_get_no_exec(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %no_exec = load i64, ptr %f.ptr, align 8
  ret i64 %no_exec
}

define i64 @ModuleCapability.__field_set_no_exec(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleCapability.__field_get_no_fs_write(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %no_fs_write = load i64, ptr %f.ptr, align 8
  ret i64 %no_fs_write
}

define i64 @ModuleCapability.__field_set_no_fs_write(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleCapability.__field_get_syscall_budget(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %syscall_budget = load i64, ptr %f.ptr, align 8
  ret i64 %syscall_budget
}

define i64 @ModuleCapability.__field_set_syscall_budget(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleCapability.__field_get_ffi_func_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %ffi_func_count = load i64, ptr %f.ptr, align 8
  ret i64 %ffi_func_count
}

define i64 @ModuleCapability.__field_set_ffi_func_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CapViolation.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @CapViolation.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CapViolation.__field_get_message(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %message = load i64, ptr %f.ptr, align 8
  ret i64 %message
}

define i64 @CapViolation.__field_set_message(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CapViolation.__field_get_module_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %module_name = load i64, ptr %f.ptr, align 8
  ret i64 %module_name
}

define i64 @CapViolation.__field_set_module_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CapViolation.__field_get_source_line(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %source_line = load i64, ptr %f.ptr, align 8
  ret i64 %source_line
}

define i64 @CapViolation.__field_set_source_line(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CapViolation.__field_get_source_col(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %source_col = load i64, ptr %f.ptr, align 8
  ret i64 %source_col
}

define i64 @CapViolation.__field_set_source_col(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FfiFuncEntry.__field_get_func_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %func_name = load i64, ptr %f.ptr, align 8
  ret i64 %func_name
}

define i64 @FfiFuncEntry.__field_set_func_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FfiFuncEntry.__field_get_module_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %module_name = load i64, ptr %f.ptr, align 8
  ret i64 %module_name
}

define i64 @FfiFuncEntry.__field_set_module_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FfiFuncEntry.__field_get_has_ffi_effect(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %has_ffi_effect = load i64, ptr %f.ptr, align 8
  ret i64 %has_ffi_effect
}

define i64 @FfiFuncEntry.__field_set_has_ffi_effect(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FfiFuncEntry.__field_get_has_capability(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %has_capability = load i64, ptr %f.ptr, align 8
  ret i64 %has_capability
}

define i64 @FfiFuncEntry.__field_set_has_capability(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FfiFuncEntry.__field_get_caller_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %caller_count = load i64, ptr %f.ptr, align 8
  ret i64 %caller_count
}

define i64 @FfiFuncEntry.__field_set_caller_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AuditEntry.__field_get_module_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %module_name = load i64, ptr %f.ptr, align 8
  ret i64 %module_name
}

define i64 @AuditEntry.__field_set_module_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AuditEntry.__field_get_profile_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %profile_name = load i64, ptr %f.ptr, align 8
  ret i64 %profile_name
}

define i64 @AuditEntry.__field_set_profile_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AuditEntry.__field_get_is_isolated(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %is_isolated = load i64, ptr %f.ptr, align 8
  ret i64 %is_isolated
}

define i64 @AuditEntry.__field_set_is_isolated(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AuditEntry.__field_get_ffi_func_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %ffi_func_count = load i64, ptr %f.ptr, align 8
  ret i64 %ffi_func_count
}

define i64 @AuditEntry.__field_set_ffi_func_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AuditEntry.__field_get_violation_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %violation_count = load i64, ptr %f.ptr, align 8
  ret i64 %violation_count
}

define i64 @AuditEntry.__field_set_violation_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AuditEntry.__field_get_risk_level(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %risk_level = load i64, ptr %f.ptr, align 8
  ret i64 %risk_level
}

define i64 @AuditEntry.__field_set_risk_level(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CapabilityChecker.__field_get_modules(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %modules = load i64, ptr %f.ptr, align 8
  ret i64 %modules
}

define i64 @CapabilityChecker.__field_set_modules(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CapabilityChecker.__field_get_violations(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %violations = load i64, ptr %f.ptr, align 8
  ret i64 %violations
}

define i64 @CapabilityChecker.__field_set_violations(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CapabilityChecker.__field_get_ffi_functions(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %ffi_functions = load i64, ptr %f.ptr, align 8
  ret i64 %ffi_functions
}

define i64 @CapabilityChecker.__field_set_ffi_functions(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CapabilityChecker.__field_get_validated(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %validated = load i64, ptr %f.ptr, align 8
  ret i64 %validated
}

define i64 @CapabilityChecker.__field_set_validated(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @cap_violation_kind_to_string(i64 %0) !dbg !2 {
entry:
  %kind = alloca i64, align 8
  store i64 %0, ptr %kind, align 8
  %kind1 = load i64, ptr %kind, align 8
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %kind1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !5
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !6

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !6
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !6

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !7

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !7
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !7

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !8

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !8
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !8

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !9

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !9
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !9

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !10

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !10
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !10

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !11

match.next16:                                     ; preds = %match.next13
  br label %match.arm17, !dbg !11

match.arm17:                                      ; preds = %match.next16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !5
}

define ptr @isolation_config_default() !dbg !12 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !13
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !13
  store i64 0, ptr %field, align 8, !dbg !13
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !13
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !13
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !13
  store i64 1, ptr %field2, align 8, !dbg !13
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !13
  store i64 1, ptr %field3, align 8, !dbg !13
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !13
  store i64 3, ptr %field4, align 8, !dbg !13
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !13
  store i64 30, ptr %field5, align 8, !dbg !13
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !13
  store i64 268435456, ptr %field6, align 8, !dbg !13
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !13
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !13
  ret ptr %ret.ptr, !dbg !13
}

declare noalias ptr @malloc(i32)

define ptr @isolation_config_strict(i64 %0, i64 %1) !dbg !14 {
entry:
  %worker_count = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %worker_count, align 8, !dbg !13
  %timeout_secs = alloca i64, align 8, !dbg !13
  store i64 %1, ptr %timeout_secs, align 8, !dbg !13
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !15
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !15
  store i64 1, ptr %field, align 8, !dbg !15
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !15
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !15
  %worker_count2 = load i64, ptr %worker_count, align 8, !dbg !15
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !15
  store i64 %worker_count2, ptr %field3, align 8, !dbg !15
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !15
  store i64 1, ptr %field4, align 8, !dbg !15
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !15
  store i64 5, ptr %field5, align 8, !dbg !15
  %timeout_secs6 = load i64, ptr %timeout_secs, align 8, !dbg !15
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !15
  store i64 %timeout_secs6, ptr %field7, align 8, !dbg !15
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !15
  store i64 268435456, ptr %field8, align 8, !dbg !15
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !15
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !15
  ret ptr %ret.ptr, !dbg !15
}

define ptr @module_capability_new(ptr %0, ptr %1) !dbg !16 {
entry:
  %module_name = alloca ptr, align 8, !dbg !15
  store ptr %0, ptr %module_name, align 8, !dbg !15
  %profile_name = alloca ptr, align 8, !dbg !15
  store ptr %1, ptr %profile_name, align 8, !dbg !15
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !17
  %module_name1 = load ptr, ptr %module_name, align 8, !dbg !17
  %v.i64 = ptrtoint ptr %module_name1 to i64, !dbg !17
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !17
  store i64 %v.i64, ptr %field, align 8, !dbg !17
  %profile_name2 = load ptr, ptr %profile_name, align 8, !dbg !17
  %v.i643 = ptrtoint ptr %profile_name2 to i64, !dbg !17
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !17
  store i64 %v.i643, ptr %field4, align 8, !dbg !17
  %call = call ptr @isolation_config_default(), !dbg !17
  %r.nat = ptrtoint ptr %call to i64, !dbg !17
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !17
  store i64 %r.nat, ptr %field5, align 8, !dbg !17
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !17
  store i64 0, ptr %field6, align 8, !dbg !17
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !17
  store i64 0, ptr %field7, align 8, !dbg !17
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !17
  store i64 0, ptr %field8, align 8, !dbg !17
  %call9 = call i64 @List.new(), !dbg !17
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !17
  store i64 %call9, ptr %field10, align 8, !dbg !17
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !17
  store i64 0, ptr %field11, align 8, !dbg !17
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !17
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !17
  ret ptr %ret.ptr, !dbg !17
}

declare i64 @List.new()

define ptr @capability_checker_new() !dbg !18 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !19
  %call = call i64 @List.new(), !dbg !19
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !19
  store i64 %call, ptr %field, align 8, !dbg !19
  %call1 = call i64 @List.new(), !dbg !19
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !19
  store i64 %call1, ptr %field2, align 8, !dbg !19
  %call3 = call i64 @List.new(), !dbg !19
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !19
  store i64 %call3, ptr %field4, align 8, !dbg !19
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !19
  store i64 0, ptr %field5, align 8, !dbg !19
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !19
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !19
  ret ptr %ret.ptr, !dbg !19
}

define i1 @find_module_registered(ptr %0, ptr %1) !dbg !20 {
entry:
  %checker = alloca ptr, align 8, !dbg !19
  store ptr %0, ptr %checker, align 8, !dbg !19
  %name = alloca ptr, align 8, !dbg !19
  store ptr %1, ptr %name, align 8, !dbg !19
  %checker1 = load ptr, ptr %checker, align 8, !dbg !24
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !24
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !24
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !24
  %modules = load i64, ptr %field, align 8, !dbg !24
  %call = call i64 @List.len(i64 %modules), !dbg !24
  %i = alloca i64, align 8, !dbg !24
  store i64 0, ptr %i, align 8, !dbg !24
  br label %for.cond, !dbg !24

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !24
  %cmp = icmp slt i64 %i2, %call, !dbg !24
  br i1 %cmp, label %for.body, label %for.end, !dbg !24

for.body:                                         ; preds = %for.cond
  %checker3 = load ptr, ptr %checker, align 8, !dbg !25
  %v.i644 = ptrtoint ptr %checker3 to i64, !dbg !25
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !25
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !25
  %modules7 = load i64, ptr %field6, align 8, !dbg !25
  %i8 = load i64, ptr %i, align 8, !dbg !25
  %idx = call i64 @List.__index(i64 %modules7, i64 %i8), !dbg !25
  %m = alloca i64, align 8, !dbg !25
  store i64 %idx, ptr %m, align 8, !dbg !25
    #dbg_declare(ptr %m, !22, !DIExpression(), !26)
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !25
  %fget = call i64 @AuditEntry.__field_get_module_name(ptr %f.ptr), !dbg !25
  %name9 = load ptr, ptr %name, align 8, !dbg !25
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !25
  %streq = call i64 @str_eq(i64 %fget, i64 %v.i6410), !dbg !25
  %cond = trunc i64 %streq to i1, !dbg !25
  br i1 %cond, label %then, label %else, !dbg !25

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !27
  %i.next = add i64 %i.cur, 1, !dbg !27
  store i64 %i.next, ptr %i, align 8, !dbg !27
  br label %for.cond, !dbg !27

for.end:                                          ; preds = %for.cond
  ret i1 false, !dbg !28

then:                                             ; preds = %for.body
  ret i1 true, !dbg !27

else:                                             ; preds = %for.body
  br label %merge, !dbg !27

merge:                                            ; preds = %else
  br label %for.inc, !dbg !27
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @str_eq(ptr, ptr)

define i1 @func_has_ffi_effect(ptr %0, ptr %1) !dbg !29 {
entry:
  %checker = alloca ptr, align 8, !dbg !28
  store ptr %0, ptr %checker, align 8, !dbg !28
  %func_name = alloca ptr, align 8, !dbg !28
  store ptr %1, ptr %func_name, align 8, !dbg !28
  %checker1 = load ptr, ptr %checker, align 8, !dbg !32
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !32
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !32
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !32
  %ffi_functions = load i64, ptr %field, align 8, !dbg !32
  %call = call i64 @List.len(i64 %ffi_functions), !dbg !32
  %i = alloca i64, align 8, !dbg !32
  store i64 0, ptr %i, align 8, !dbg !32
  br label %for.cond, !dbg !32

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !32
  %cmp = icmp slt i64 %i2, %call, !dbg !32
  br i1 %cmp, label %for.body, label %for.end, !dbg !32

for.body:                                         ; preds = %for.cond
  %checker3 = load ptr, ptr %checker, align 8, !dbg !33
  %v.i644 = ptrtoint ptr %checker3 to i64, !dbg !33
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !33
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !33
  %ffi_functions7 = load i64, ptr %field6, align 8, !dbg !33
  %i8 = load i64, ptr %i, align 8, !dbg !33
  %idx = call i64 @List.__index(i64 %ffi_functions7, i64 %i8), !dbg !33
  %entry9 = alloca i64, align 8, !dbg !33
  store i64 %idx, ptr %entry9, align 8, !dbg !33
    #dbg_declare(ptr %entry9, !31, !DIExpression(), !34)
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !33
  %fget = call i64 @FfiFuncEntry.__field_get_func_name(ptr %f.ptr), !dbg !33
  %func_name10 = load ptr, ptr %func_name, align 8, !dbg !33
  %v.i6411 = ptrtoint ptr %func_name10 to i64, !dbg !33
  %streq = call i64 @str_eq(i64 %fget, i64 %v.i6411), !dbg !33
  %cond = trunc i64 %streq to i1, !dbg !33
  br i1 %cond, label %then, label %else, !dbg !33

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !35
  %i.next = add i64 %i.cur, 1, !dbg !35
  store i64 %i.next, ptr %i, align 8, !dbg !35
  br label %for.cond, !dbg !35

for.end:                                          ; preds = %for.cond
  ret i1 false, !dbg !36

then:                                             ; preds = %for.body
  %f.ptr12 = inttoptr i64 %idx to ptr, !dbg !35
  %fget13 = call i64 @FfiFuncEntry.__field_get_has_ffi_effect(ptr %f.ptr12), !dbg !35
  %r.i1 = trunc i64 %fget13 to i1, !dbg !35
  ret i1 %r.i1, !dbg !35

else:                                             ; preds = %for.body
  br label %merge, !dbg !35

merge:                                            ; preds = %else
  br label %for.inc, !dbg !35
}

define ptr @func_module_name(ptr %0, ptr %1) !dbg !37 {
entry:
  %checker = alloca ptr, align 8, !dbg !36
  store ptr %0, ptr %checker, align 8, !dbg !36
  %func_name = alloca ptr, align 8, !dbg !36
  store ptr %1, ptr %func_name, align 8, !dbg !36
  %checker1 = load ptr, ptr %checker, align 8, !dbg !40
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !40
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !40
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !40
  %ffi_functions = load i64, ptr %field, align 8, !dbg !40
  %call = call i64 @List.len(i64 %ffi_functions), !dbg !40
  %i = alloca i64, align 8, !dbg !40
  store i64 0, ptr %i, align 8, !dbg !40
  br label %for.cond, !dbg !40

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !40
  %cmp = icmp slt i64 %i2, %call, !dbg !40
  br i1 %cmp, label %for.body, label %for.end, !dbg !40

for.body:                                         ; preds = %for.cond
  %checker3 = load ptr, ptr %checker, align 8, !dbg !41
  %v.i644 = ptrtoint ptr %checker3 to i64, !dbg !41
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !41
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !41
  %ffi_functions7 = load i64, ptr %field6, align 8, !dbg !41
  %i8 = load i64, ptr %i, align 8, !dbg !41
  %idx = call i64 @List.__index(i64 %ffi_functions7, i64 %i8), !dbg !41
  %entry9 = alloca i64, align 8, !dbg !41
  store i64 %idx, ptr %entry9, align 8, !dbg !41
    #dbg_declare(ptr %entry9, !39, !DIExpression(), !42)
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !41
  %fget = call i64 @FfiFuncEntry.__field_get_func_name(ptr %f.ptr), !dbg !41
  %func_name10 = load ptr, ptr %func_name, align 8, !dbg !41
  %v.i6411 = ptrtoint ptr %func_name10 to i64, !dbg !41
  %streq = call i64 @str_eq(i64 %fget, i64 %v.i6411), !dbg !41
  %cond = trunc i64 %streq to i1, !dbg !41
  br i1 %cond, label %then, label %else, !dbg !41

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !43
  %i.next = add i64 %i.cur, 1, !dbg !43
  store i64 %i.next, ptr %i, align 8, !dbg !43
  br label %for.cond, !dbg !43

for.end:                                          ; preds = %for.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !44

then:                                             ; preds = %for.body
  %f.ptr12 = inttoptr i64 %idx to ptr, !dbg !43
  %fget13 = call i64 @AuditEntry.__field_get_module_name(ptr %f.ptr12), !dbg !43
  %ret.ptr = inttoptr i64 %fget13 to ptr, !dbg !43
  ret ptr %ret.ptr, !dbg !43

else:                                             ; preds = %for.body
  br label %merge, !dbg !43

merge:                                            ; preds = %else
  br label %for.inc, !dbg !43
}

define void @capability_checker_register_module(ptr %0, ptr %1) !dbg !45 {
entry:
  %checker = alloca ptr, align 8, !dbg !44
  store ptr %0, ptr %checker, align 8, !dbg !44
  %cap = alloca ptr, align 8, !dbg !44
  store ptr %1, ptr %cap, align 8, !dbg !44
  %checker1 = load ptr, ptr %checker, align 8, !dbg !44
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !44
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !44
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !44
  %validated = load i64, ptr %field, align 8, !dbg !44
  %cond = trunc i64 %validated to i1, !dbg !44
  br i1 %cond, label %then, label %else, !dbg !44

then:                                             ; preds = %entry
  %checker2 = load ptr, ptr %checker, align 8, !dbg !49
  %v.i643 = ptrtoint ptr %checker2 to i64, !dbg !49
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !49
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !49
  store i64 0, ptr %field5, align 8, !dbg !49
  br label %merge, !dbg !49

else:                                             ; preds = %entry
  br label %merge, !dbg !49

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !49
  %checker6 = load ptr, ptr %checker, align 8, !dbg !50
  %v.i647 = ptrtoint ptr %checker6 to i64, !dbg !50
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !50
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !50
  %modules = load i64, ptr %field9, align 8, !dbg !50
  %call = call i64 @List.len(i64 %modules), !dbg !50
  %i = alloca i64, align 8, !dbg !50
  store i64 0, ptr %i, align 8, !dbg !50
  br label %for.cond, !dbg !50

for.cond:                                         ; preds = %for.inc, %merge
  %i10 = load i64, ptr %i, align 8, !dbg !50
  %cmp = icmp slt i64 %i10, %call, !dbg !50
  br i1 %cmp, label %for.body, label %for.end, !dbg !50

for.body:                                         ; preds = %for.cond
  %checker11 = load ptr, ptr %checker, align 8, !dbg !51
  %v.i6412 = ptrtoint ptr %checker11 to i64, !dbg !51
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !51
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 0, !dbg !51
  %modules15 = load i64, ptr %field14, align 8, !dbg !51
  %i16 = load i64, ptr %i, align 8, !dbg !51
  %idx = call i64 @List.__index(i64 %modules15, i64 %i16), !dbg !51
  %existing = alloca i64, align 8, !dbg !51
  store i64 %idx, ptr %existing, align 8, !dbg !51
    #dbg_declare(ptr %existing, !47, !DIExpression(), !52)
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !51
  %fget = call i64 @AuditEntry.__field_get_module_name(ptr %f.ptr), !dbg !51
  %cap17 = load ptr, ptr %cap, align 8, !dbg !51
  %v.i6418 = ptrtoint ptr %cap17 to i64, !dbg !51
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !51
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 0, !dbg !51
  %module_name = load i64, ptr %field20, align 8, !dbg !51
  %streq = call i64 @str_eq(i64 %fget, i64 %module_name), !dbg !51
  %cond21 = trunc i64 %streq to i1, !dbg !51
  br i1 %cond21, label %then22, label %else23, !dbg !51

for.inc:                                          ; preds = %merge24
  %i.cur = load i64, ptr %i, align 8, !dbg !53
  %i.next = add i64 %i.cur, 1, !dbg !53
  store i64 %i.next, ptr %i, align 8, !dbg !53
  br label %for.cond, !dbg !53

for.end:                                          ; preds = %for.cond
  %checker40 = load ptr, ptr %checker, align 8, !dbg !53
  %v.i6441 = ptrtoint ptr %checker40 to i64, !dbg !53
  %s.ptr42 = inttoptr i64 %v.i6441 to ptr, !dbg !53
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 0, !dbg !53
  %modules44 = load i64, ptr %field43, align 8, !dbg !53
  %cap45 = load ptr, ptr %cap, align 8, !dbg !53
  %v.i6446 = ptrtoint ptr %cap45 to i64, !dbg !53
  %call47 = call i64 @List.push(i64 %modules44, i64 %v.i6446), !dbg !53
  ret void, !dbg !53

then22:                                           ; preds = %for.body
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !54
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !54
  store i64 3, ptr %field25, align 8, !dbg !54
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !54
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %field26, align 8, !dbg !54
  %cap27 = load ptr, ptr %cap, align 8, !dbg !54
  %v.i6428 = ptrtoint ptr %cap27 to i64, !dbg !54
  %s.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !54
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 0, !dbg !54
  %module_name31 = load i64, ptr %field30, align 8, !dbg !54
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !54
  store i64 %module_name31, ptr %field32, align 8, !dbg !54
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !54
  store i64 0, ptr %field33, align 8, !dbg !54
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !54
  store i64 0, ptr %field34, align 8, !dbg !54
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !54
  %v = alloca i64, align 8, !dbg !54
  store i64 %struct.i64, ptr %v, align 8, !dbg !54
    #dbg_declare(ptr %v, !48, !DIExpression(), !55)
  %checker35 = load ptr, ptr %checker, align 8, !dbg !54
  %v.i6436 = ptrtoint ptr %checker35 to i64, !dbg !54
  %s.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !54
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 1, !dbg !54
  %violations = load i64, ptr %field38, align 8, !dbg !54
  %call39 = call i64 @List.push(i64 %violations, i64 %struct.i64), !dbg !54
  ret void, !dbg !53

else23:                                           ; preds = %for.body
  br label %merge24, !dbg !53

merge24:                                          ; preds = %else23
  br label %for.inc, !dbg !53
}

declare i64 @List.push(i64, i64)

define void @capability_checker_register_ffi_func(ptr %0, ptr %1, ptr %2) !dbg !56 {
entry:
  %checker = alloca ptr, align 8, !dbg !53
  store ptr %0, ptr %checker, align 8, !dbg !53
  %func_name = alloca ptr, align 8, !dbg !53
  store ptr %1, ptr %func_name, align 8, !dbg !53
  %module_name = alloca ptr, align 8, !dbg !53
  store ptr %2, ptr %module_name, align 8, !dbg !53
  %checker1 = load ptr, ptr %checker, align 8, !dbg !53
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !53
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !53
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !53
  %validated = load i64, ptr %field, align 8, !dbg !53
  %cond = trunc i64 %validated to i1, !dbg !53
  br i1 %cond, label %then, label %else, !dbg !53

then:                                             ; preds = %entry
  %checker2 = load ptr, ptr %checker, align 8, !dbg !63
  %v.i643 = ptrtoint ptr %checker2 to i64, !dbg !63
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !63
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !63
  store i64 0, ptr %field5, align 8, !dbg !63
  br label %merge, !dbg !63

else:                                             ; preds = %entry
  br label %merge, !dbg !63

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !63
  %checker6 = load ptr, ptr %checker, align 8, !dbg !64
  %v.i647 = ptrtoint ptr %checker6 to i64, !dbg !64
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !64
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !64
  %ffi_functions = load i64, ptr %field9, align 8, !dbg !64
  %call = call i64 @List.len(i64 %ffi_functions), !dbg !64
  %i = alloca i64, align 8, !dbg !64
  store i64 0, ptr %i, align 8, !dbg !64
  br label %for.cond, !dbg !64

for.cond:                                         ; preds = %for.inc, %merge
  %i10 = load i64, ptr %i, align 8, !dbg !64
  %cmp = icmp slt i64 %i10, %call, !dbg !64
  br i1 %cmp, label %for.body, label %for.end, !dbg !64

for.body:                                         ; preds = %for.cond
  %checker11 = load ptr, ptr %checker, align 8, !dbg !65
  %v.i6412 = ptrtoint ptr %checker11 to i64, !dbg !65
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !65
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !65
  %ffi_functions15 = load i64, ptr %field14, align 8, !dbg !65
  %i16 = load i64, ptr %i, align 8, !dbg !65
  %idx = call i64 @List.__index(i64 %ffi_functions15, i64 %i16), !dbg !65
  %ef = alloca i64, align 8, !dbg !65
  store i64 %idx, ptr %ef, align 8, !dbg !65
    #dbg_declare(ptr %ef, !58, !DIExpression(), !66)
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !65
  %fget = call i64 @FfiFuncEntry.__field_get_func_name(ptr %f.ptr), !dbg !65
  %func_name17 = load ptr, ptr %func_name, align 8, !dbg !65
  %v.i6418 = ptrtoint ptr %func_name17 to i64, !dbg !65
  %streq = call i64 @str_eq(i64 %fget, i64 %v.i6418), !dbg !65
  %cond19 = trunc i64 %streq to i1, !dbg !65
  br i1 %cond19, label %then20, label %else21, !dbg !65

for.inc:                                          ; preds = %merge22
  %i.cur = load i64, ptr %i, align 8, !dbg !67
  %i.next = add i64 %i.cur, 1, !dbg !67
  store i64 %i.next, ptr %i, align 8, !dbg !67
  br label %for.cond, !dbg !67

for.end:                                          ; preds = %for.cond
  %has_cap = alloca i64, align 8, !dbg !68
  store i64 0, ptr %has_cap, align 8, !dbg !68
    #dbg_declare(ptr %has_cap, !60, !DIExpression(), !69)
  %checker35 = load ptr, ptr %checker, align 8, !dbg !70
  %v.i6436 = ptrtoint ptr %checker35 to i64, !dbg !70
  %s.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !70
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 0, !dbg !70
  %modules = load i64, ptr %field38, align 8, !dbg !70
  %call39 = call i64 @List.len(i64 %modules), !dbg !70
  %i40 = alloca i64, align 8, !dbg !70
  store i64 0, ptr %i40, align 8, !dbg !70
  br label %for.cond41, !dbg !70

then20:                                           ; preds = %for.body
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !71
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !71
  store i64 4, ptr %field23, align 8, !dbg !71
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !71
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %field24, align 8, !dbg !71
  %module_name25 = load ptr, ptr %module_name, align 8, !dbg !71
  %v.i6426 = ptrtoint ptr %module_name25 to i64, !dbg !71
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !71
  store i64 %v.i6426, ptr %field27, align 8, !dbg !71
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !71
  store i64 0, ptr %field28, align 8, !dbg !71
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !71
  store i64 0, ptr %field29, align 8, !dbg !71
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !71
  %dv = alloca i64, align 8, !dbg !71
  store i64 %struct.i64, ptr %dv, align 8, !dbg !71
    #dbg_declare(ptr %dv, !59, !DIExpression(), !72)
  %checker30 = load ptr, ptr %checker, align 8, !dbg !71
  %v.i6431 = ptrtoint ptr %checker30 to i64, !dbg !71
  %s.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !71
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 1, !dbg !71
  %violations = load i64, ptr %field33, align 8, !dbg !71
  %call34 = call i64 @List.push(i64 %violations, i64 %struct.i64), !dbg !71
  ret void, !dbg !67

else21:                                           ; preds = %for.body
  br label %merge22, !dbg !67

merge22:                                          ; preds = %else21
  br label %for.inc, !dbg !67

for.cond41:                                       ; preds = %for.inc43, %for.end
  %i45 = load i64, ptr %i40, align 8, !dbg !70
  %cmp46 = icmp slt i64 %i45, %call39, !dbg !70
  br i1 %cmp46, label %for.body42, label %for.end44, !dbg !70

for.body42:                                       ; preds = %for.cond41
  %checker47 = load ptr, ptr %checker, align 8, !dbg !73
  %v.i6448 = ptrtoint ptr %checker47 to i64, !dbg !73
  %s.ptr49 = inttoptr i64 %v.i6448 to ptr, !dbg !73
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 0, !dbg !73
  %modules51 = load i64, ptr %field50, align 8, !dbg !73
  %i52 = load i64, ptr %i40, align 8, !dbg !73
  %idx53 = call i64 @List.__index(i64 %modules51, i64 %i52), !dbg !73
  %m = alloca i64, align 8, !dbg !73
  store i64 %idx53, ptr %m, align 8, !dbg !73
    #dbg_declare(ptr %m, !61, !DIExpression(), !74)
  %f.ptr54 = inttoptr i64 %idx53 to ptr, !dbg !73
  %fget55 = call i64 @AuditEntry.__field_get_module_name(ptr %f.ptr54), !dbg !73
  %module_name56 = load ptr, ptr %module_name, align 8, !dbg !73
  %v.i6457 = ptrtoint ptr %module_name56 to i64, !dbg !73
  %streq58 = call i64 @str_eq(i64 %fget55, i64 %v.i6457), !dbg !73
  %cond59 = trunc i64 %streq58 to i1, !dbg !73
  br i1 %cond59, label %then60, label %else61, !dbg !73

for.inc43:                                        ; preds = %merge62
  %i.cur64 = load i64, ptr %i40, align 8, !dbg !75
  %i.next65 = add i64 %i.cur64, 1, !dbg !75
  store i64 %i.next65, ptr %i40, align 8, !dbg !75
  br label %for.cond41, !dbg !75

for.end44:                                        ; preds = %for.cond41
  %struct66 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !76
  %func_name67 = load ptr, ptr %func_name, align 8, !dbg !76
  %v.i6468 = ptrtoint ptr %func_name67 to i64, !dbg !76
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct66, i32 0, i32 0, !dbg !76
  store i64 %v.i6468, ptr %field69, align 8, !dbg !76
  %module_name70 = load ptr, ptr %module_name, align 8, !dbg !76
  %v.i6471 = ptrtoint ptr %module_name70 to i64, !dbg !76
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct66, i32 0, i32 1, !dbg !76
  store i64 %v.i6471, ptr %field72, align 8, !dbg !76
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct66, i32 0, i32 2, !dbg !76
  store i64 0, ptr %field73, align 8, !dbg !76
  %has_cap74 = load i64, ptr %has_cap, align 8, !dbg !76
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct66, i32 0, i32 3, !dbg !76
  store i64 %has_cap74, ptr %field75, align 8, !dbg !76
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct66, i32 0, i32 4, !dbg !76
  store i64 0, ptr %field76, align 8, !dbg !76
  %struct.i6477 = ptrtoint ptr %struct66 to i64, !dbg !76
  %entry78 = alloca i64, align 8, !dbg !76
  store i64 %struct.i6477, ptr %entry78, align 8, !dbg !76
    #dbg_declare(ptr %entry78, !62, !DIExpression(), !77)
  %checker79 = load ptr, ptr %checker, align 8, !dbg !76
  %v.i6480 = ptrtoint ptr %checker79 to i64, !dbg !76
  %s.ptr81 = inttoptr i64 %v.i6480 to ptr, !dbg !76
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 2, !dbg !76
  %ffi_functions83 = load i64, ptr %field82, align 8, !dbg !76
  %call84 = call i64 @List.push(i64 %ffi_functions83, i64 %struct.i6477), !dbg !76
  ret void, !dbg !76

then60:                                           ; preds = %for.body42
  store i64 1, ptr %has_cap, align 8, !dbg !75
  br label %merge62, !dbg !75

else61:                                           ; preds = %for.body42
  br label %merge62, !dbg !75

merge62:                                          ; preds = %else61, %then60
  %ifval63 = phi i64 [ 1, %then60 ], [ 0, %else61 ], !dbg !75
  br label %for.inc43, !dbg !75
}

define void @capability_checker_mark_ffi_effect(ptr %0, ptr %1) !dbg !78 {
entry:
  %checker = alloca ptr, align 8, !dbg !76
  store ptr %0, ptr %checker, align 8, !dbg !76
  %func_name = alloca ptr, align 8, !dbg !76
  store ptr %1, ptr %func_name, align 8, !dbg !76
  %new_list = alloca i64, align 8, !dbg !83
  %call = call i64 @List.new(), !dbg !83
  store i64 %call, ptr %new_list, align 8, !dbg !83
    #dbg_declare(ptr %new_list, !80, !DIExpression(), !84)
  %checker1 = load ptr, ptr %checker, align 8, !dbg !85
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !85
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !85
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !85
  %ffi_functions = load i64, ptr %field, align 8, !dbg !85
  %call2 = call i64 @List.len(i64 %ffi_functions), !dbg !85
  %i = alloca i64, align 8, !dbg !85
  store i64 0, ptr %i, align 8, !dbg !85
  br label %for.cond, !dbg !85

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !85
  %cmp = icmp slt i64 %i3, %call2, !dbg !85
  br i1 %cmp, label %for.body, label %for.end, !dbg !85

for.body:                                         ; preds = %for.cond
  %checker4 = load ptr, ptr %checker, align 8, !dbg !86
  %v.i645 = ptrtoint ptr %checker4 to i64, !dbg !86
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !86
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !86
  %ffi_functions8 = load i64, ptr %field7, align 8, !dbg !86
  %i9 = load i64, ptr %i, align 8, !dbg !86
  %idx = call i64 @List.__index(i64 %ffi_functions8, i64 %i9), !dbg !86
  %entry10 = alloca i64, align 8, !dbg !86
  store i64 %idx, ptr %entry10, align 8, !dbg !86
    #dbg_declare(ptr %entry10, !81, !DIExpression(), !87)
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !86
  %fget = call i64 @FfiFuncEntry.__field_get_func_name(ptr %f.ptr), !dbg !86
  %func_name11 = load ptr, ptr %func_name, align 8, !dbg !86
  %v.i6412 = ptrtoint ptr %func_name11 to i64, !dbg !86
  %streq = call i64 @str_eq(i64 %fget, i64 %v.i6412), !dbg !86
  %cond = trunc i64 %streq to i1, !dbg !86
  br i1 %cond, label %then, label %else, !dbg !86

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !88
  %i.next = add i64 %i.cur, 1, !dbg !88
  store i64 %i.next, ptr %i, align 8, !dbg !88
  br label %for.cond, !dbg !88

for.end:                                          ; preds = %for.cond
  %new_list30 = load i64, ptr %new_list, align 8, !dbg !89
  %checker31 = load ptr, ptr %checker, align 8, !dbg !89
  %v.i6432 = ptrtoint ptr %checker31 to i64, !dbg !89
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !89
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 2, !dbg !89
  store i64 %new_list30, ptr %field34, align 8, !dbg !89
  ret void, !dbg !89

then:                                             ; preds = %for.body
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !88
  %f.ptr13 = inttoptr i64 %idx to ptr, !dbg !88
  %fget14 = call i64 @FfiFuncEntry.__field_get_func_name(ptr %f.ptr13), !dbg !88
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !88
  store i64 %fget14, ptr %field15, align 8, !dbg !88
  %f.ptr16 = inttoptr i64 %idx to ptr, !dbg !88
  %fget17 = call i64 @AuditEntry.__field_get_module_name(ptr %f.ptr16), !dbg !88
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !88
  store i64 %fget17, ptr %field18, align 8, !dbg !88
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !88
  store i64 1, ptr %field19, align 8, !dbg !88
  %f.ptr20 = inttoptr i64 %idx to ptr, !dbg !88
  %fget21 = call i64 @FfiFuncEntry.__field_get_has_capability(ptr %f.ptr20), !dbg !88
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !88
  store i64 %fget21, ptr %field22, align 8, !dbg !88
  %f.ptr23 = inttoptr i64 %idx to ptr, !dbg !88
  %fget24 = call i64 @FfiFuncEntry.__field_get_caller_count(ptr %f.ptr23), !dbg !88
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !88
  store i64 %fget24, ptr %field25, align 8, !dbg !88
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !88
  %updated = alloca i64, align 8, !dbg !88
  store i64 %struct.i64, ptr %updated, align 8, !dbg !88
    #dbg_declare(ptr %updated, !82, !DIExpression(), !90)
  %new_list26 = load i64, ptr %new_list, align 8, !dbg !88
  %call27 = call i64 @List.push(i64 %new_list26, i64 %struct.i64), !dbg !88
  br label %merge, !dbg !88

else:                                             ; preds = %for.body
  %new_list28 = load i64, ptr %new_list, align 8, !dbg !88
  %call29 = call i64 @List.push(i64 %new_list28, i64 %idx), !dbg !88
  br label %merge, !dbg !88

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call27, %then ], [ %call29, %else ], !dbg !88
  br label %for.inc, !dbg !88
}

define void @capability_checker_validate(ptr %0) !dbg !91 {
entry:
  %checker = alloca ptr, align 8, !dbg !89
  store ptr %0, ptr %checker, align 8, !dbg !89
  %checker1 = load ptr, ptr %checker, align 8, !dbg !100
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !100
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !100
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !100
  %ffi_functions = load i64, ptr %field, align 8, !dbg !100
  %call = call i64 @List.len(i64 %ffi_functions), !dbg !100
  %i = alloca i64, align 8, !dbg !100
  store i64 0, ptr %i, align 8, !dbg !100
  br label %for.cond, !dbg !100

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !100
  %cmp = icmp slt i64 %i2, %call, !dbg !100
  br i1 %cmp, label %for.body, label %for.end, !dbg !100

for.body:                                         ; preds = %for.cond
  %checker3 = load ptr, ptr %checker, align 8, !dbg !101
  %v.i644 = ptrtoint ptr %checker3 to i64, !dbg !101
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !101
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !101
  %ffi_functions7 = load i64, ptr %field6, align 8, !dbg !101
  %i8 = load i64, ptr %i, align 8, !dbg !101
  %idx = call i64 @List.__index(i64 %ffi_functions7, i64 %i8), !dbg !101
  %entry9 = alloca i64, align 8, !dbg !101
  store i64 %idx, ptr %entry9, align 8, !dbg !101
    #dbg_declare(ptr %entry9, !93, !DIExpression(), !102)
  %cap_found = alloca i64, align 8, !dbg !103
  store i64 0, ptr %cap_found, align 8, !dbg !103
    #dbg_declare(ptr %cap_found, !94, !DIExpression(), !104)
  %checker10 = load ptr, ptr %checker, align 8, !dbg !105
  %v.i6411 = ptrtoint ptr %checker10 to i64, !dbg !105
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !105
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !105
  %modules = load i64, ptr %field13, align 8, !dbg !105
  %call14 = call i64 @List.len(i64 %modules), !dbg !105
  %j = alloca i64, align 8, !dbg !105
  store i64 0, ptr %j, align 8, !dbg !105
  br label %for.cond15, !dbg !105

for.inc:                                          ; preds = %merge34
  %i.cur48 = load i64, ptr %i, align 8, !dbg !106
  %i.next49 = add i64 %i.cur48, 1, !dbg !106
  store i64 %i.next49, ptr %i, align 8, !dbg !106
  br label %for.cond, !dbg !106

for.end:                                          ; preds = %for.cond
  %checker50 = load ptr, ptr %checker, align 8, !dbg !107
  %v.i6451 = ptrtoint ptr %checker50 to i64, !dbg !107
  %s.ptr52 = inttoptr i64 %v.i6451 to ptr, !dbg !107
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 0, !dbg !107
  %modules54 = load i64, ptr %field53, align 8, !dbg !107
  %call55 = call i64 @List.len(i64 %modules54), !dbg !107
  %i56 = alloca i64, align 8, !dbg !107
  store i64 0, ptr %i56, align 8, !dbg !107
  br label %for.cond57, !dbg !107

for.cond15:                                       ; preds = %for.inc17, %for.body
  %i19 = load i64, ptr %j, align 8, !dbg !105
  %cmp20 = icmp slt i64 %i19, %call14, !dbg !105
  br i1 %cmp20, label %for.body16, label %for.end18, !dbg !105

for.body16:                                       ; preds = %for.cond15
  %checker21 = load ptr, ptr %checker, align 8, !dbg !108
  %v.i6422 = ptrtoint ptr %checker21 to i64, !dbg !108
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !108
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 0, !dbg !108
  %modules25 = load i64, ptr %field24, align 8, !dbg !108
  %j26 = load i64, ptr %j, align 8, !dbg !108
  %idx27 = call i64 @List.__index(i64 %modules25, i64 %j26), !dbg !108
  %m = alloca i64, align 8, !dbg !108
  store i64 %idx27, ptr %m, align 8, !dbg !108
    #dbg_declare(ptr %m, !95, !DIExpression(), !109)
  %f.ptr = inttoptr i64 %idx27 to ptr, !dbg !108
  %fget = call i64 @AuditEntry.__field_get_module_name(ptr %f.ptr), !dbg !108
  %f.ptr28 = inttoptr i64 %idx to ptr, !dbg !108
  %fget29 = call i64 @AuditEntry.__field_get_module_name(ptr %f.ptr28), !dbg !108
  %eq = icmp eq i64 %fget, %fget29, !dbg !108
  %eq.i64 = zext i1 %eq to i64, !dbg !108
  %cond = trunc i64 %eq.i64 to i1, !dbg !108
  br i1 %cond, label %then, label %else, !dbg !108

for.inc17:                                        ; preds = %merge
  %i.cur = load i64, ptr %j, align 8, !dbg !110
  %i.next = add i64 %i.cur, 1, !dbg !110
  store i64 %i.next, ptr %j, align 8, !dbg !110
  br label %for.cond15, !dbg !110

for.end18:                                        ; preds = %for.cond15
  %cap_found30 = load i64, ptr %cap_found, align 8, !dbg !110
  %not.cmp = icmp eq i64 %cap_found30, 0, !dbg !110
  %not = zext i1 %not.cmp to i64, !dbg !110
  %cond31 = trunc i64 %not to i1, !dbg !110
  br i1 %cond31, label %then32, label %else33, !dbg !110

then:                                             ; preds = %for.body16
  store i64 1, ptr %cap_found, align 8, !dbg !110
  br label %merge, !dbg !110

else:                                             ; preds = %for.body16
  br label %merge, !dbg !110

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !110
  br label %for.inc17, !dbg !110

then32:                                           ; preds = %for.end18
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !106
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !106
  store i64 0, ptr %field35, align 8, !dbg !106
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !106
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %field36, align 8, !dbg !106
  %f.ptr37 = inttoptr i64 %idx to ptr, !dbg !106
  %fget38 = call i64 @AuditEntry.__field_get_module_name(ptr %f.ptr37), !dbg !106
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !106
  store i64 %fget38, ptr %field39, align 8, !dbg !106
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !106
  store i64 0, ptr %field40, align 8, !dbg !106
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !106
  store i64 0, ptr %field41, align 8, !dbg !106
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !106
  %v = alloca i64, align 8, !dbg !106
  store i64 %struct.i64, ptr %v, align 8, !dbg !106
    #dbg_declare(ptr %v, !96, !DIExpression(), !111)
  %checker42 = load ptr, ptr %checker, align 8, !dbg !106
  %v.i6443 = ptrtoint ptr %checker42 to i64, !dbg !106
  %s.ptr44 = inttoptr i64 %v.i6443 to ptr, !dbg !106
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 1, !dbg !106
  %violations = load i64, ptr %field45, align 8, !dbg !106
  %call46 = call i64 @List.push(i64 %violations, i64 %struct.i64), !dbg !106
  br label %merge34, !dbg !106

else33:                                           ; preds = %for.end18
  br label %merge34, !dbg !106

merge34:                                          ; preds = %else33, %then32
  %ifval47 = phi i64 [ %call46, %then32 ], [ 0, %else33 ], !dbg !106
  br label %for.inc, !dbg !106

for.cond57:                                       ; preds = %for.inc59, %for.end
  %i61 = load i64, ptr %i56, align 8, !dbg !107
  %cmp62 = icmp slt i64 %i61, %call55, !dbg !107
  br i1 %cmp62, label %for.body58, label %for.end60, !dbg !107

for.body58:                                       ; preds = %for.cond57
  %checker63 = load ptr, ptr %checker, align 8, !dbg !112
  %v.i6464 = ptrtoint ptr %checker63 to i64, !dbg !112
  %s.ptr65 = inttoptr i64 %v.i6464 to ptr, !dbg !112
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 0, !dbg !112
  %modules67 = load i64, ptr %field66, align 8, !dbg !112
  %i68 = load i64, ptr %i56, align 8, !dbg !112
  %idx69 = call i64 @List.__index(i64 %modules67, i64 %i68), !dbg !112
  %m70 = alloca i64, align 8, !dbg !112
  store i64 %idx69, ptr %m70, align 8, !dbg !112
    #dbg_declare(ptr %m70, !97, !DIExpression(), !113)
  %f.ptr71 = inttoptr i64 %idx69 to ptr, !dbg !112
  %fget72 = call i64 @ModuleCapability.__field_get_isolation(ptr %f.ptr71), !dbg !112
  %f.ptr73 = inttoptr i64 %fget72 to ptr, !dbg !112
  %fget74 = call i64 @IsolationConfig.__field_get_enabled(ptr %f.ptr73), !dbg !112
  %cond75 = trunc i64 %fget74 to i1, !dbg !112
  br i1 %cond75, label %then76, label %else77, !dbg !112

for.inc59:                                        ; preds = %merge78
  %i.cur130 = load i64, ptr %i56, align 8, !dbg !114
  %i.next131 = add i64 %i.cur130, 1, !dbg !114
  store i64 %i.next131, ptr %i56, align 8, !dbg !114
  br label %for.cond57, !dbg !114

for.end60:                                        ; preds = %for.cond57
  %checker132 = load ptr, ptr %checker, align 8, !dbg !115
  %v.i64133 = ptrtoint ptr %checker132 to i64, !dbg !115
  %s.ptr134 = inttoptr i64 %v.i64133 to ptr, !dbg !115
  %field135 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr134, i32 0, i32 3, !dbg !115
  store i64 1, ptr %field135, align 8, !dbg !115
  ret void, !dbg !115

then76:                                           ; preds = %for.body58
  %f.ptr79 = inttoptr i64 %idx69 to ptr, !dbg !112
  %fget80 = call i64 @AuditEntry.__field_get_profile_name(ptr %f.ptr79), !dbg !112
  %streq = call i64 @str_eq(i64 %fget80, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !112
  %cond81 = trunc i64 %streq to i1, !dbg !112
  br i1 %cond81, label %then82, label %else83, !dbg !112

else77:                                           ; preds = %for.body58
  br label %merge78, !dbg !114

merge78:                                          ; preds = %else77, %merge111
  %ifval129 = phi i64 [ %ifval128, %merge111 ], [ 0, %else77 ], !dbg !114
  br label %for.inc59, !dbg !114

then82:                                           ; preds = %then76
  %struct85 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !116
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct85, i32 0, i32 0, !dbg !116
  store i64 2, ptr %field86, align 8, !dbg !116
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct85, i32 0, i32 1, !dbg !116
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %field87, align 8, !dbg !116
  %f.ptr88 = inttoptr i64 %idx69 to ptr, !dbg !116
  %fget89 = call i64 @AuditEntry.__field_get_module_name(ptr %f.ptr88), !dbg !116
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct85, i32 0, i32 2, !dbg !116
  store i64 %fget89, ptr %field90, align 8, !dbg !116
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct85, i32 0, i32 3, !dbg !116
  store i64 0, ptr %field91, align 8, !dbg !116
  %field92 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct85, i32 0, i32 4, !dbg !116
  store i64 0, ptr %field92, align 8, !dbg !116
  %struct.i6493 = ptrtoint ptr %struct85 to i64, !dbg !116
  %v94 = alloca i64, align 8, !dbg !116
  store i64 %struct.i6493, ptr %v94, align 8, !dbg !116
    #dbg_declare(ptr %v94, !98, !DIExpression(), !117)
  %checker95 = load ptr, ptr %checker, align 8, !dbg !116
  %v.i6496 = ptrtoint ptr %checker95 to i64, !dbg !116
  %s.ptr97 = inttoptr i64 %v.i6496 to ptr, !dbg !116
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr97, i32 0, i32 1, !dbg !116
  %violations99 = load i64, ptr %field98, align 8, !dbg !116
  %call100 = call i64 @List.push(i64 %violations99, i64 %struct.i6493), !dbg !116
  br label %merge84, !dbg !116

else83:                                           ; preds = %then76
  br label %merge84, !dbg !116

merge84:                                          ; preds = %else83, %then82
  %ifval101 = phi i64 [ %call100, %then82 ], [ 0, %else83 ], !dbg !116
  %f.ptr102 = inttoptr i64 %idx69 to ptr, !dbg !116
  %fget103 = call i64 @ModuleCapability.__field_get_isolation(ptr %f.ptr102), !dbg !116
  %f.ptr104 = inttoptr i64 %fget103 to ptr, !dbg !116
  %fget105 = call i64 @IsolationConfig.__field_get_worker_count(ptr %f.ptr104), !dbg !116
  %eq106 = icmp eq i64 %fget105, 0, !dbg !116
  %eq.i64107 = zext i1 %eq106 to i64, !dbg !116
  %cond108 = trunc i64 %eq.i64107 to i1, !dbg !116
  br i1 %cond108, label %then109, label %else110, !dbg !116

then109:                                          ; preds = %merge84
  %struct112 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !114
  %field113 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct112, i32 0, i32 0, !dbg !114
  store i64 3, ptr %field113, align 8, !dbg !114
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct112, i32 0, i32 1, !dbg !114
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %field114, align 8, !dbg !114
  %f.ptr115 = inttoptr i64 %idx69 to ptr, !dbg !114
  %fget116 = call i64 @AuditEntry.__field_get_module_name(ptr %f.ptr115), !dbg !114
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct112, i32 0, i32 2, !dbg !114
  store i64 %fget116, ptr %field117, align 8, !dbg !114
  %field118 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct112, i32 0, i32 3, !dbg !114
  store i64 0, ptr %field118, align 8, !dbg !114
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct112, i32 0, i32 4, !dbg !114
  store i64 0, ptr %field119, align 8, !dbg !114
  %struct.i64120 = ptrtoint ptr %struct112 to i64, !dbg !114
  %v121 = alloca i64, align 8, !dbg !114
  store i64 %struct.i64120, ptr %v121, align 8, !dbg !114
    #dbg_declare(ptr %v121, !99, !DIExpression(), !118)
  %checker122 = load ptr, ptr %checker, align 8, !dbg !114
  %v.i64123 = ptrtoint ptr %checker122 to i64, !dbg !114
  %s.ptr124 = inttoptr i64 %v.i64123 to ptr, !dbg !114
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr124, i32 0, i32 1, !dbg !114
  %violations126 = load i64, ptr %field125, align 8, !dbg !114
  %call127 = call i64 @List.push(i64 %violations126, i64 %struct.i64120), !dbg !114
  br label %merge111, !dbg !114

else110:                                          ; preds = %merge84
  br label %merge111, !dbg !114

merge111:                                         ; preds = %else110, %then109
  %ifval128 = phi i64 [ %call127, %then109 ], [ 0, %else110 ], !dbg !114
  br label %merge78, !dbg !114
}

define void @capability_checker_check_call(ptr %0, ptr %1, ptr %2, i64 %3, i64 %4) !dbg !119 {
entry:
  %checker = alloca ptr, align 8, !dbg !115
  store ptr %0, ptr %checker, align 8, !dbg !115
  %caller = alloca ptr, align 8, !dbg !115
  store ptr %1, ptr %caller, align 8, !dbg !115
  %callee = alloca ptr, align 8, !dbg !115
  store ptr %2, ptr %callee, align 8, !dbg !115
  %line = alloca i64, align 8, !dbg !115
  store i64 %3, ptr %line, align 8, !dbg !115
  %col = alloca i64, align 8, !dbg !115
  store i64 %4, ptr %col, align 8, !dbg !115
  %callee_has_ffi = alloca i64, align 8, !dbg !129
  store i64 0, ptr %callee_has_ffi, align 8, !dbg !129
    #dbg_declare(ptr %callee_has_ffi, !121, !DIExpression(), !130)
  %caller_has_ffi = alloca i64, align 8, !dbg !131
  store i64 0, ptr %caller_has_ffi, align 8, !dbg !131
    #dbg_declare(ptr %caller_has_ffi, !122, !DIExpression(), !132)
  %callee_module = alloca ptr, align 8, !dbg !133
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %callee_module, align 8, !dbg !133
    #dbg_declare(ptr %callee_module, !123, !DIExpression(), !134)
  %checker1 = load ptr, ptr %checker, align 8, !dbg !135
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !135
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !135
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !135
  %ffi_functions = load i64, ptr %field, align 8, !dbg !135
  %call = call i64 @List.len(i64 %ffi_functions), !dbg !135
  %i = alloca i64, align 8, !dbg !135
  store i64 0, ptr %i, align 8, !dbg !135
  br label %for.cond, !dbg !135

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !135
  %cmp = icmp slt i64 %i2, %call, !dbg !135
  br i1 %cmp, label %for.body, label %for.end, !dbg !135

for.body:                                         ; preds = %for.cond
  %checker3 = load ptr, ptr %checker, align 8, !dbg !136
  %v.i644 = ptrtoint ptr %checker3 to i64, !dbg !136
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !136
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !136
  %ffi_functions7 = load i64, ptr %field6, align 8, !dbg !136
  %i8 = load i64, ptr %i, align 8, !dbg !136
  %idx = call i64 @List.__index(i64 %ffi_functions7, i64 %i8), !dbg !136
  %entry9 = alloca i64, align 8, !dbg !136
  store i64 %idx, ptr %entry9, align 8, !dbg !136
    #dbg_declare(ptr %entry9, !124, !DIExpression(), !137)
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !136
  %fget = call i64 @FfiFuncEntry.__field_get_func_name(ptr %f.ptr), !dbg !136
  %callee10 = load ptr, ptr %callee, align 8, !dbg !136
  %v.i6411 = ptrtoint ptr %callee10 to i64, !dbg !136
  %streq = call i64 @str_eq(i64 %fget, i64 %v.i6411), !dbg !136
  %cond = trunc i64 %streq to i1, !dbg !136
  br i1 %cond, label %then, label %else, !dbg !136

for.inc:                                          ; preds = %merge29
  %i.cur = load i64, ptr %i, align 8, !dbg !138
  %i.next = add i64 %i.cur, 1, !dbg !138
  store i64 %i.next, ptr %i, align 8, !dbg !138
  br label %for.cond, !dbg !138

for.end:                                          ; preds = %for.cond
  %callee_has_ffi38 = load i64, ptr %callee_has_ffi, align 8, !dbg !138
  %cond39 = trunc i64 %callee_has_ffi38 to i1, !dbg !138
  br i1 %cond39, label %then40, label %else41, !dbg !138

then:                                             ; preds = %for.body
  %f.ptr12 = inttoptr i64 %idx to ptr, !dbg !136
  %fget13 = call i64 @FfiFuncEntry.__field_get_has_ffi_effect(ptr %f.ptr12), !dbg !136
  %cond14 = trunc i64 %fget13 to i1, !dbg !136
  br i1 %cond14, label %then15, label %else16, !dbg !136

else:                                             ; preds = %for.body
  br label %merge, !dbg !139

merge:                                            ; preds = %else, %merge17
  %ifval20 = phi i64 [ %ifval, %merge17 ], [ 0, %else ], !dbg !139
  %f.ptr21 = inttoptr i64 %idx to ptr, !dbg !139
  %fget22 = call i64 @FfiFuncEntry.__field_get_func_name(ptr %f.ptr21), !dbg !139
  %caller23 = load ptr, ptr %caller, align 8, !dbg !139
  %v.i6424 = ptrtoint ptr %caller23 to i64, !dbg !139
  %streq25 = call i64 @str_eq(i64 %fget22, i64 %v.i6424), !dbg !139
  %cond26 = trunc i64 %streq25 to i1, !dbg !139
  br i1 %cond26, label %then27, label %else28, !dbg !139

then15:                                           ; preds = %then
  store i64 1, ptr %callee_has_ffi, align 8, !dbg !140
  %f.ptr18 = inttoptr i64 %idx to ptr, !dbg !139
  %fget19 = call i64 @AuditEntry.__field_get_module_name(ptr %f.ptr18), !dbg !139
  store i64 %fget19, ptr %callee_module, align 8, !dbg !139
  br label %merge17, !dbg !139

else16:                                           ; preds = %then
  br label %merge17, !dbg !139

merge17:                                          ; preds = %else16, %then15
  %ifval = phi i64 [ %fget19, %then15 ], [ 0, %else16 ], !dbg !139
  br label %merge, !dbg !139

then27:                                           ; preds = %merge
  %f.ptr30 = inttoptr i64 %idx to ptr, !dbg !139
  %fget31 = call i64 @FfiFuncEntry.__field_get_has_ffi_effect(ptr %f.ptr30), !dbg !139
  %cond32 = trunc i64 %fget31 to i1, !dbg !139
  br i1 %cond32, label %then33, label %else34, !dbg !139

else28:                                           ; preds = %merge
  br label %merge29, !dbg !138

merge29:                                          ; preds = %else28, %merge35
  %ifval37 = phi i64 [ %ifval36, %merge35 ], [ 0, %else28 ], !dbg !138
  br label %for.inc, !dbg !138

then33:                                           ; preds = %then27
  store i64 1, ptr %caller_has_ffi, align 8, !dbg !138
  br label %merge35, !dbg !138

else34:                                           ; preds = %then27
  br label %merge35, !dbg !138

merge35:                                          ; preds = %else34, %then33
  %ifval36 = phi i64 [ 1, %then33 ], [ 0, %else34 ], !dbg !138
  br label %merge29, !dbg !138

then40:                                           ; preds = %for.end
  %caller_has_ffi43 = load i64, ptr %caller_has_ffi, align 8, !dbg !138
  %not.cmp = icmp eq i64 %caller_has_ffi43, 0, !dbg !138
  %not = zext i1 %not.cmp to i64, !dbg !138
  %cond44 = trunc i64 %not to i1, !dbg !138
  br i1 %cond44, label %then45, label %else46, !dbg !138

else41:                                           ; preds = %for.end
  br label %merge42, !dbg !141

merge42:                                          ; preds = %else41, %merge47
  %ifval124 = phi i64 [ %ifval123, %merge47 ], [ 0, %else41 ], !dbg !141
  ret void, !dbg !141

then45:                                           ; preds = %then40
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !142
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !142
  store i64 1, ptr %field48, align 8, !dbg !142
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !142
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %field49, align 8, !dbg !142
  %callee_module50 = load ptr, ptr %callee_module, align 8, !dbg !142
  %v.i6451 = ptrtoint ptr %callee_module50 to i64, !dbg !142
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !142
  store i64 %v.i6451, ptr %field52, align 8, !dbg !142
  %line53 = load i64, ptr %line, align 8, !dbg !142
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !142
  store i64 %line53, ptr %field54, align 8, !dbg !142
  %col55 = load i64, ptr %col, align 8, !dbg !142
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !142
  store i64 %col55, ptr %field56, align 8, !dbg !142
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !142
  %v = alloca i64, align 8, !dbg !142
  store i64 %struct.i64, ptr %v, align 8, !dbg !142
    #dbg_declare(ptr %v, !125, !DIExpression(), !143)
  %checker57 = load ptr, ptr %checker, align 8, !dbg !142
  %v.i6458 = ptrtoint ptr %checker57 to i64, !dbg !142
  %s.ptr59 = inttoptr i64 %v.i6458 to ptr, !dbg !142
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 1, !dbg !142
  %violations = load i64, ptr %field60, align 8, !dbg !142
  %call61 = call i64 @List.push(i64 %violations, i64 %struct.i64), !dbg !142
  %caller_exists = alloca i64, align 8, !dbg !144
  store i64 0, ptr %caller_exists, align 8, !dbg !144
    #dbg_declare(ptr %caller_exists, !126, !DIExpression(), !145)
  %checker62 = load ptr, ptr %checker, align 8, !dbg !146
  %v.i6463 = ptrtoint ptr %checker62 to i64, !dbg !146
  %s.ptr64 = inttoptr i64 %v.i6463 to ptr, !dbg !146
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 2, !dbg !146
  %ffi_functions66 = load i64, ptr %field65, align 8, !dbg !146
  %call67 = call i64 @List.len(i64 %ffi_functions66), !dbg !146
  %k = alloca i64, align 8, !dbg !146
  store i64 0, ptr %k, align 8, !dbg !146
  br label %for.cond68, !dbg !146

else46:                                           ; preds = %then40
  br label %merge47, !dbg !141

merge47:                                          ; preds = %else46, %merge99
  %ifval123 = phi i64 [ 0, %merge99 ], [ 0, %else46 ], !dbg !141
  br label %merge42, !dbg !141

for.cond68:                                       ; preds = %for.inc70, %then45
  %i72 = load i64, ptr %k, align 8, !dbg !146
  %cmp73 = icmp slt i64 %i72, %call67, !dbg !146
  br i1 %cmp73, label %for.body69, label %for.end71, !dbg !146

for.body69:                                       ; preds = %for.cond68
  %checker74 = load ptr, ptr %checker, align 8, !dbg !147
  %v.i6475 = ptrtoint ptr %checker74 to i64, !dbg !147
  %s.ptr76 = inttoptr i64 %v.i6475 to ptr, !dbg !147
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 2, !dbg !147
  %ffi_functions78 = load i64, ptr %field77, align 8, !dbg !147
  %k79 = load i64, ptr %k, align 8, !dbg !147
  %idx80 = call i64 @List.__index(i64 %ffi_functions78, i64 %k79), !dbg !147
  %fk = alloca i64, align 8, !dbg !147
  store i64 %idx80, ptr %fk, align 8, !dbg !147
    #dbg_declare(ptr %fk, !127, !DIExpression(), !148)
  %f.ptr81 = inttoptr i64 %idx80 to ptr, !dbg !147
  %fget82 = call i64 @FfiFuncEntry.__field_get_func_name(ptr %f.ptr81), !dbg !147
  %caller83 = load ptr, ptr %caller, align 8, !dbg !147
  %v.i6484 = ptrtoint ptr %caller83 to i64, !dbg !147
  %streq85 = call i64 @str_eq(i64 %fget82, i64 %v.i6484), !dbg !147
  %cond86 = trunc i64 %streq85 to i1, !dbg !147
  br i1 %cond86, label %then87, label %else88, !dbg !147

for.inc70:                                        ; preds = %merge89
  %i.cur91 = load i64, ptr %k, align 8, !dbg !149
  %i.next92 = add i64 %i.cur91, 1, !dbg !149
  store i64 %i.next92, ptr %k, align 8, !dbg !149
  br label %for.cond68, !dbg !149

for.end71:                                        ; preds = %for.cond68
  %caller_exists93 = load i64, ptr %caller_exists, align 8, !dbg !149
  %not.cmp94 = icmp eq i64 %caller_exists93, 0, !dbg !149
  %not95 = zext i1 %not.cmp94 to i64, !dbg !149
  %cond96 = trunc i64 %not95 to i1, !dbg !149
  br i1 %cond96, label %then97, label %else98, !dbg !149

then87:                                           ; preds = %for.body69
  store i64 1, ptr %caller_exists, align 8, !dbg !149
  br label %merge89, !dbg !149

else88:                                           ; preds = %for.body69
  br label %merge89, !dbg !149

merge89:                                          ; preds = %else88, %then87
  %ifval90 = phi i64 [ 1, %then87 ], [ 0, %else88 ], !dbg !149
  br label %for.inc70, !dbg !149

then97:                                           ; preds = %for.end71
  %struct100 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !141
  %caller101 = load ptr, ptr %caller, align 8, !dbg !141
  %v.i64102 = ptrtoint ptr %caller101 to i64, !dbg !141
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct100, i32 0, i32 0, !dbg !141
  store i64 %v.i64102, ptr %field103, align 8, !dbg !141
  %callee_module104 = load ptr, ptr %callee_module, align 8, !dbg !141
  %v.i64105 = ptrtoint ptr %callee_module104 to i64, !dbg !141
  %field106 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct100, i32 0, i32 1, !dbg !141
  store i64 %v.i64105, ptr %field106, align 8, !dbg !141
  %field107 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct100, i32 0, i32 2, !dbg !141
  store i64 0, ptr %field107, align 8, !dbg !141
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct100, i32 0, i32 3, !dbg !141
  store i64 0, ptr %field108, align 8, !dbg !141
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct100, i32 0, i32 4, !dbg !141
  store i64 0, ptr %field109, align 8, !dbg !141
  %struct.i64110 = ptrtoint ptr %struct100 to i64, !dbg !141
  %ce = alloca i64, align 8, !dbg !141
  store i64 %struct.i64110, ptr %ce, align 8, !dbg !141
    #dbg_declare(ptr %ce, !128, !DIExpression(), !150)
  %checker111 = load ptr, ptr %checker, align 8, !dbg !141
  %v.i64112 = ptrtoint ptr %checker111 to i64, !dbg !141
  %s.ptr113 = inttoptr i64 %v.i64112 to ptr, !dbg !141
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr113, i32 0, i32 2, !dbg !141
  %ffi_functions115 = load i64, ptr %field114, align 8, !dbg !141
  %call116 = call i64 @List.push(i64 %ffi_functions115, i64 %struct.i64110), !dbg !141
  br label %merge99, !dbg !141

else98:                                           ; preds = %for.end71
  br label %merge99, !dbg !141

merge99:                                          ; preds = %else98, %then97
  %ifval117 = phi i64 [ %call116, %then97 ], [ 0, %else98 ], !dbg !141
  %checker118 = load ptr, ptr %checker, align 8, !dbg !141
  %v.i64119 = ptrtoint ptr %checker118 to i64, !dbg !141
  %caller120 = load ptr, ptr %caller, align 8, !dbg !141
  %v.i64121 = ptrtoint ptr %caller120 to i64, !dbg !141
  %a.ptr = inttoptr i64 %v.i64119 to ptr, !dbg !141
  %a.ptr122 = inttoptr i64 %v.i64121 to ptr, !dbg !141
  call void @capability_checker_mark_ffi_effect(ptr %a.ptr, ptr %a.ptr122), !dbg !141
  br label %merge47, !dbg !141
}

define ptr @compute_risk_level(i1 %0, i1 %1, i1 %2, i1 %3, i1 %4, i64 %5) !dbg !151 {
entry:
  %is_isolated = alloca i64, align 8, !dbg !141
  %p.nat = zext i1 %0 to i64, !dbg !141
  store i64 %p.nat, ptr %is_isolated, align 8, !dbg !141
  %has_profile = alloca i64, align 8, !dbg !141
  %p.nat1 = zext i1 %1 to i64, !dbg !141
  store i64 %p.nat1, ptr %has_profile, align 8, !dbg !141
  %no_network = alloca i64, align 8, !dbg !141
  %p.nat2 = zext i1 %2 to i64, !dbg !141
  store i64 %p.nat2, ptr %no_network, align 8, !dbg !141
  %no_exec = alloca i64, align 8, !dbg !141
  %p.nat3 = zext i1 %3 to i64, !dbg !141
  store i64 %p.nat3, ptr %no_exec, align 8, !dbg !141
  %no_fs_write = alloca i64, align 8, !dbg !141
  %p.nat4 = zext i1 %4 to i64, !dbg !141
  store i64 %p.nat4, ptr %no_fs_write, align 8, !dbg !141
  %violation_count = alloca i64, align 8, !dbg !141
  store i64 %5, ptr %violation_count, align 8, !dbg !141
  %violation_count5 = load i64, ptr %violation_count, align 8, !dbg !141
  %gt = icmp sgt i64 %violation_count5, 0, !dbg !141
  %gt.i64 = zext i1 %gt to i64, !dbg !141
  %cond = trunc i64 %gt.i64 to i1, !dbg !141
  br i1 %cond, label %then, label %else, !dbg !141

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !152

else:                                             ; preds = %entry
  br label %merge, !dbg !152

merge:                                            ; preds = %else
  %is_isolated6 = load i64, ptr %is_isolated, align 8, !dbg !152
  %cond7 = trunc i64 %is_isolated6 to i1, !dbg !152
  br i1 %cond7, label %then8, label %else9, !dbg !152

then8:                                            ; preds = %merge
  %has_profile11 = load i64, ptr %has_profile, align 8, !dbg !152
  %cond12 = trunc i64 %has_profile11 to i1, !dbg !152
  br i1 %cond12, label %then13, label %else14, !dbg !152

else9:                                            ; preds = %merge
  br label %merge10, !dbg !153

merge10:                                          ; preds = %else9, %merge15
  %ifval = phi i64 [ 0, %merge15 ], [ 0, %else9 ], !dbg !153
  %has_profile16 = load i64, ptr %has_profile, align 8, !dbg !153
  %cond17 = trunc i64 %has_profile16 to i1, !dbg !153
  br i1 %cond17, label %then18, label %else19, !dbg !153

then13:                                           ; preds = %then8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !153

else14:                                           ; preds = %then8
  br label %merge15, !dbg !153

merge15:                                          ; preds = %else14
  br label %merge10, !dbg !153

then18:                                           ; preds = %merge10
  %no_network21 = load i64, ptr %no_network, align 8, !dbg !153
  %cond22 = trunc i64 %no_network21 to i1, !dbg !153
  br i1 %cond22, label %then23, label %else24, !dbg !153

else19:                                           ; preds = %merge10
  br label %merge20, !dbg !154

merge20:                                          ; preds = %else19, %merge35
  %ifval36 = phi i64 [ 0, %merge35 ], [ 0, %else19 ], !dbg !154
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !155

then23:                                           ; preds = %then18
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), !dbg !156

else24:                                           ; preds = %then18
  br label %merge25, !dbg !156

merge25:                                          ; preds = %else24
  %no_exec26 = load i64, ptr %no_exec, align 8, !dbg !156
  %cond27 = trunc i64 %no_exec26 to i1, !dbg !156
  br i1 %cond27, label %then28, label %else29, !dbg !156

then28:                                           ; preds = %merge25
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !157

else29:                                           ; preds = %merge25
  br label %merge30, !dbg !157

merge30:                                          ; preds = %else29
  %no_fs_write31 = load i64, ptr %no_fs_write, align 8, !dbg !157
  %cond32 = trunc i64 %no_fs_write31 to i1, !dbg !157
  br i1 %cond32, label %then33, label %else34, !dbg !157

then33:                                           ; preds = %merge30
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !154

else34:                                           ; preds = %merge30
  br label %merge35, !dbg !154

merge35:                                          ; preds = %else34
  br label %merge20, !dbg !154
}

define ptr @capability_checker_generate_audit(ptr %0) !dbg !158 {
entry:
  %checker = alloca ptr, align 8, !dbg !155
  store ptr %0, ptr %checker, align 8, !dbg !155
  %entries = alloca i64, align 8, !dbg !169
  %call = call i64 @List.new(), !dbg !169
  store i64 %call, ptr %entries, align 8, !dbg !169
    #dbg_declare(ptr %entries, !160, !DIExpression(), !170)
  %checker1 = load ptr, ptr %checker, align 8, !dbg !171
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !171
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !171
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !171
  %modules = load i64, ptr %field, align 8, !dbg !171
  %call2 = call i64 @List.len(i64 %modules), !dbg !171
  %i = alloca i64, align 8, !dbg !171
  store i64 0, ptr %i, align 8, !dbg !171
  br label %for.cond, !dbg !171

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !171
  %cmp = icmp slt i64 %i3, %call2, !dbg !171
  br i1 %cmp, label %for.body, label %for.end, !dbg !171

for.body:                                         ; preds = %for.cond
  %checker4 = load ptr, ptr %checker, align 8, !dbg !172
  %v.i645 = ptrtoint ptr %checker4 to i64, !dbg !172
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !172
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !172
  %modules8 = load i64, ptr %field7, align 8, !dbg !172
  %i9 = load i64, ptr %i, align 8, !dbg !172
  %idx = call i64 @List.__index(i64 %modules8, i64 %i9), !dbg !172
  %m = alloca i64, align 8, !dbg !172
  store i64 %idx, ptr %m, align 8, !dbg !172
    #dbg_declare(ptr %m, !161, !DIExpression(), !173)
  %func_count = alloca i64, align 8, !dbg !174
  store i64 0, ptr %func_count, align 8, !dbg !174
    #dbg_declare(ptr %func_count, !162, !DIExpression(), !175)
  %checker10 = load ptr, ptr %checker, align 8, !dbg !176
  %v.i6411 = ptrtoint ptr %checker10 to i64, !dbg !176
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !176
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !176
  %ffi_functions = load i64, ptr %field13, align 8, !dbg !176
  %call14 = call i64 @List.len(i64 %ffi_functions), !dbg !176
  %j = alloca i64, align 8, !dbg !176
  store i64 0, ptr %j, align 8, !dbg !176
  br label %for.cond15, !dbg !176

for.inc:                                          ; preds = %for.end40
  %i.cur102 = load i64, ptr %i, align 8, !dbg !177
  %i.next103 = add i64 %i.cur102, 1, !dbg !177
  store i64 %i.next103, ptr %i, align 8, !dbg !177
  br label %for.cond, !dbg !177

for.end:                                          ; preds = %for.cond
  %entries104 = load i64, ptr %entries, align 8, !dbg !178
  %ret.ptr = inttoptr i64 %entries104 to ptr, !dbg !178
  ret ptr %ret.ptr, !dbg !178

for.cond15:                                       ; preds = %for.inc17, %for.body
  %i19 = load i64, ptr %j, align 8, !dbg !176
  %cmp20 = icmp slt i64 %i19, %call14, !dbg !176
  br i1 %cmp20, label %for.body16, label %for.end18, !dbg !176

for.body16:                                       ; preds = %for.cond15
  %checker21 = load ptr, ptr %checker, align 8, !dbg !179
  %v.i6422 = ptrtoint ptr %checker21 to i64, !dbg !179
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !179
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 2, !dbg !179
  %ffi_functions25 = load i64, ptr %field24, align 8, !dbg !179
  %j26 = load i64, ptr %j, align 8, !dbg !179
  %idx27 = call i64 @List.__index(i64 %ffi_functions25, i64 %j26), !dbg !179
  %f = alloca i64, align 8, !dbg !179
  store i64 %idx27, ptr %f, align 8, !dbg !179
    #dbg_declare(ptr %f, !163, !DIExpression(), !180)
  %f.ptr = inttoptr i64 %idx27 to ptr, !dbg !179
  %fget = call i64 @AuditEntry.__field_get_module_name(ptr %f.ptr), !dbg !179
  %f.ptr28 = inttoptr i64 %idx to ptr, !dbg !179
  %fget29 = call i64 @AuditEntry.__field_get_module_name(ptr %f.ptr28), !dbg !179
  %eq = icmp eq i64 %fget, %fget29, !dbg !179
  %eq.i64 = zext i1 %eq to i64, !dbg !179
  %cond = trunc i64 %eq.i64 to i1, !dbg !179
  br i1 %cond, label %then, label %else, !dbg !179

for.inc17:                                        ; preds = %merge
  %i.cur = load i64, ptr %j, align 8, !dbg !181
  %i.next = add i64 %i.cur, 1, !dbg !181
  store i64 %i.next, ptr %j, align 8, !dbg !181
  br label %for.cond15, !dbg !181

for.end18:                                        ; preds = %for.cond15
  %viol_count = alloca i64, align 8, !dbg !182
  store i64 0, ptr %viol_count, align 8, !dbg !182
    #dbg_declare(ptr %viol_count, !164, !DIExpression(), !183)
  %checker31 = load ptr, ptr %checker, align 8, !dbg !184
  %v.i6432 = ptrtoint ptr %checker31 to i64, !dbg !184
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !184
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 1, !dbg !184
  %violations = load i64, ptr %field34, align 8, !dbg !184
  %call35 = call i64 @List.len(i64 %violations), !dbg !184
  %j36 = alloca i64, align 8, !dbg !184
  store i64 0, ptr %j36, align 8, !dbg !184
  br label %for.cond37, !dbg !184

then:                                             ; preds = %for.body16
  %func_count30 = load i64, ptr %func_count, align 8, !dbg !181
  %add = add i64 %func_count30, 1, !dbg !181
  store i64 %add, ptr %func_count, align 8, !dbg !181
  br label %merge, !dbg !181

else:                                             ; preds = %for.body16
  br label %merge, !dbg !181

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !181
  br label %for.inc17, !dbg !181

for.cond37:                                       ; preds = %for.inc39, %for.end18
  %i41 = load i64, ptr %j36, align 8, !dbg !184
  %cmp42 = icmp slt i64 %i41, %call35, !dbg !184
  br i1 %cmp42, label %for.body38, label %for.end40, !dbg !184

for.body38:                                       ; preds = %for.cond37
  %checker43 = load ptr, ptr %checker, align 8, !dbg !185
  %v.i6444 = ptrtoint ptr %checker43 to i64, !dbg !185
  %s.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !185
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 1, !dbg !185
  %violations47 = load i64, ptr %field46, align 8, !dbg !185
  %j48 = load i64, ptr %j36, align 8, !dbg !185
  %idx49 = call i64 @List.__index(i64 %violations47, i64 %j48), !dbg !185
  %vr = alloca i64, align 8, !dbg !185
  store i64 %idx49, ptr %vr, align 8, !dbg !185
    #dbg_declare(ptr %vr, !165, !DIExpression(), !186)
  %f.ptr50 = inttoptr i64 %idx49 to ptr, !dbg !185
  %fget51 = call i64 @AuditEntry.__field_get_module_name(ptr %f.ptr50), !dbg !185
  %f.ptr52 = inttoptr i64 %idx to ptr, !dbg !185
  %fget53 = call i64 @AuditEntry.__field_get_module_name(ptr %f.ptr52), !dbg !185
  %eq54 = icmp eq i64 %fget51, %fget53, !dbg !185
  %eq.i6455 = zext i1 %eq54 to i64, !dbg !185
  %cond56 = trunc i64 %eq.i6455 to i1, !dbg !185
  br i1 %cond56, label %then57, label %else58, !dbg !185

for.inc39:                                        ; preds = %merge59
  %i.cur63 = load i64, ptr %j36, align 8, !dbg !187
  %i.next64 = add i64 %i.cur63, 1, !dbg !187
  store i64 %i.next64, ptr %j36, align 8, !dbg !187
  br label %for.cond37, !dbg !187

for.end40:                                        ; preds = %for.cond37
  %f.ptr65 = inttoptr i64 %idx to ptr, !dbg !188
  %fget66 = call i64 @AuditEntry.__field_get_profile_name(ptr %f.ptr65), !dbg !188
  %streq = call i64 @str_eq(i64 %fget66, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !188
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !188
  %strne = zext i1 %strne.cmp to i64, !dbg !188
  %has_prof = alloca i64, align 8, !dbg !188
  store i64 %strne, ptr %has_prof, align 8, !dbg !188
    #dbg_declare(ptr %has_prof, !166, !DIExpression(), !189)
  %f.ptr67 = inttoptr i64 %idx to ptr, !dbg !190
  %fget68 = call i64 @ModuleCapability.__field_get_isolation(ptr %f.ptr67), !dbg !190
  %f.ptr69 = inttoptr i64 %fget68 to ptr, !dbg !190
  %fget70 = call i64 @IsolationConfig.__field_get_enabled(ptr %f.ptr69), !dbg !190
  %f.ptr71 = inttoptr i64 %idx to ptr, !dbg !190
  %fget72 = call i64 @ModuleCapability.__field_get_no_network(ptr %f.ptr71), !dbg !190
  %f.ptr73 = inttoptr i64 %idx to ptr, !dbg !190
  %fget74 = call i64 @ModuleCapability.__field_get_no_exec(ptr %f.ptr73), !dbg !190
  %f.ptr75 = inttoptr i64 %idx to ptr, !dbg !190
  %fget76 = call i64 @ModuleCapability.__field_get_no_fs_write(ptr %f.ptr75), !dbg !190
  %viol_count77 = load i64, ptr %viol_count, align 8, !dbg !190
  %a.i1 = trunc i64 %fget70 to i1, !dbg !190
  %a.i178 = trunc i64 %strne to i1, !dbg !190
  %a.i179 = trunc i64 %fget72 to i1, !dbg !190
  %a.i180 = trunc i64 %fget74 to i1, !dbg !190
  %a.i181 = trunc i64 %fget76 to i1, !dbg !190
  %call82 = call ptr @compute_risk_level(i1 %a.i1, i1 %a.i178, i1 %a.i179, i1 %a.i180, i1 %a.i181, i64 %viol_count77), !dbg !190
  %r.nat = ptrtoint ptr %call82 to i64, !dbg !190
  %risk = alloca i64, align 8, !dbg !190
  store i64 %r.nat, ptr %risk, align 8, !dbg !190
    #dbg_declare(ptr %risk, !167, !DIExpression(), !191)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !177
  %f.ptr83 = inttoptr i64 %idx to ptr, !dbg !177
  %fget84 = call i64 @AuditEntry.__field_get_module_name(ptr %f.ptr83), !dbg !177
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !177
  store i64 %fget84, ptr %field85, align 8, !dbg !177
  %f.ptr86 = inttoptr i64 %idx to ptr, !dbg !177
  %fget87 = call i64 @AuditEntry.__field_get_profile_name(ptr %f.ptr86), !dbg !177
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !177
  store i64 %fget87, ptr %field88, align 8, !dbg !177
  %f.ptr89 = inttoptr i64 %idx to ptr, !dbg !177
  %fget90 = call i64 @ModuleCapability.__field_get_isolation(ptr %f.ptr89), !dbg !177
  %f.ptr91 = inttoptr i64 %fget90 to ptr, !dbg !177
  %fget92 = call i64 @IsolationConfig.__field_get_enabled(ptr %f.ptr91), !dbg !177
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !177
  store i64 %fget92, ptr %field93, align 8, !dbg !177
  %func_count94 = load i64, ptr %func_count, align 8, !dbg !177
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !177
  store i64 %func_count94, ptr %field95, align 8, !dbg !177
  %viol_count96 = load i64, ptr %viol_count, align 8, !dbg !177
  %field97 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !177
  store i64 %viol_count96, ptr %field97, align 8, !dbg !177
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !177
  store i64 %r.nat, ptr %field98, align 8, !dbg !177
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !177
  %entry99 = alloca i64, align 8, !dbg !177
  store i64 %struct.i64, ptr %entry99, align 8, !dbg !177
    #dbg_declare(ptr %entry99, !168, !DIExpression(), !192)
  %entries100 = load i64, ptr %entries, align 8, !dbg !177
  %call101 = call i64 @List.push(i64 %entries100, i64 %struct.i64), !dbg !177
  br label %for.inc, !dbg !177

then57:                                           ; preds = %for.body38
  %viol_count60 = load i64, ptr %viol_count, align 8, !dbg !187
  %add61 = add i64 %viol_count60, 1, !dbg !187
  store i64 %add61, ptr %viol_count, align 8, !dbg !187
  br label %merge59, !dbg !187

else58:                                           ; preds = %for.body38
  br label %merge59, !dbg !187

merge59:                                          ; preds = %else58, %then57
  %ifval62 = phi i64 [ %add61, %then57 ], [ 0, %else58 ], !dbg !187
  br label %for.inc39, !dbg !187
}

define ptr @audit_entry_risk_level(ptr %0) !dbg !193 {
entry:
  %entry1 = alloca ptr, align 8, !dbg !178
  store ptr %0, ptr %entry1, align 8, !dbg !178
  %entry2 = load ptr, ptr %entry1, align 8, !dbg !196
  %v.i64 = ptrtoint ptr %entry2 to i64, !dbg !196
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !196
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !196
  %profile_name = load i64, ptr %field, align 8, !dbg !196
  %streq = call i64 @str_eq(i64 %profile_name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !196
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !196
  %strne = zext i1 %strne.cmp to i64, !dbg !196
  %has_prof = alloca i64, align 8, !dbg !196
  store i64 %strne, ptr %has_prof, align 8, !dbg !196
    #dbg_declare(ptr %has_prof, !195, !DIExpression(), !197)
  %entry3 = load ptr, ptr %entry1, align 8, !dbg !198
  %v.i644 = ptrtoint ptr %entry3 to i64, !dbg !198
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !198
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !198
  %is_isolated = load i64, ptr %field6, align 8, !dbg !198
  %entry7 = load ptr, ptr %entry1, align 8, !dbg !198
  %v.i648 = ptrtoint ptr %entry7 to i64, !dbg !198
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !198
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 4, !dbg !198
  %violation_count = load i64, ptr %field10, align 8, !dbg !198
  %a.i1 = trunc i64 %is_isolated to i1, !dbg !198
  %a.i111 = trunc i64 %strne to i1, !dbg !198
  %call = call ptr @compute_risk_level(i1 %a.i1, i1 %a.i111, i1 false, i1 false, i1 false, i64 %violation_count), !dbg !198
  %r.nat = ptrtoint ptr %call to i64, !dbg !198
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !198
  ret ptr %ret.ptr, !dbg !198
}

define ptr @capability_checker_audit_summary(ptr %0) !dbg !199 {
entry:
  %checker = alloca ptr, align 8, !dbg !198
  store ptr %0, ptr %checker, align 8, !dbg !198
  %checker1 = load ptr, ptr %checker, align 8, !dbg !204
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !204
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !204
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !204
  %modules = load i64, ptr %field, align 8, !dbg !204
  %call = call i64 @List.len(i64 %modules), !dbg !204
  %mod_count = alloca i64, align 8, !dbg !204
  store i64 %call, ptr %mod_count, align 8, !dbg !204
    #dbg_declare(ptr %mod_count, !201, !DIExpression(), !205)
  %checker2 = load ptr, ptr %checker, align 8, !dbg !206
  %v.i643 = ptrtoint ptr %checker2 to i64, !dbg !206
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !206
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !206
  %violations = load i64, ptr %field5, align 8, !dbg !206
  %call6 = call i64 @List.len(i64 %violations), !dbg !206
  %viol_count = alloca i64, align 8, !dbg !206
  store i64 %call6, ptr %viol_count, align 8, !dbg !206
    #dbg_declare(ptr %viol_count, !202, !DIExpression(), !207)
  %checker7 = load ptr, ptr %checker, align 8, !dbg !208
  %v.i648 = ptrtoint ptr %checker7 to i64, !dbg !208
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !208
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !208
  %ffi_functions = load i64, ptr %field10, align 8, !dbg !208
  %call11 = call i64 @List.len(i64 %ffi_functions), !dbg !208
  %func_count = alloca i64, align 8, !dbg !208
  store i64 %call11, ptr %func_count, align 8, !dbg !208
    #dbg_declare(ptr %func_count, !203, !DIExpression(), !209)
  %istr = call ptr @__vela_i64_to_string(i64 %call), !dbg !210
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !210
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !210
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !210
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !210
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !210
  %istr14 = call ptr @__vela_i64_to_string(i64 %call11), !dbg !210
  %istr.i6415 = ptrtoint ptr %istr14 to i64, !dbg !210
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6413, i64 %istr.i6415), !dbg !210
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !210
  %concat18 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !210
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !210
  %istr20 = call ptr @__vela_i64_to_string(i64 %call6), !dbg !210
  %istr.i6421 = ptrtoint ptr %istr20 to i64, !dbg !210
  %concat22 = call ptr @__vela_string_concat(i64 %concat.i6419, i64 %istr.i6421), !dbg !210
  %concat.i6423 = ptrtoint ptr %concat22 to i64, !dbg !210
  %concat24 = call ptr @__vela_string_concat(i64 %concat.i6423, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !210
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !210
  %ret.ptr = inttoptr i64 %concat.i6425 to ptr, !dbg !210
  ret ptr %ret.ptr, !dbg !210
}

declare ptr @__vela_i64_to_string(i64)

declare ptr @__vela_string_concat(ptr, ptr)

define i64 @capability_checker_violation_count(ptr %0) !dbg !211 {
entry:
  %checker = alloca ptr, align 8, !dbg !210
  store ptr %0, ptr %checker, align 8, !dbg !210
  %checker1 = load ptr, ptr %checker, align 8, !dbg !212
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !212
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !212
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !212
  %violations = load i64, ptr %field, align 8, !dbg !212
  %call = call i64 @List.len(i64 %violations), !dbg !212
  ret i64 %call, !dbg !212
}

define i1 @capability_checker_has_violations(ptr %0) !dbg !213 {
entry:
  %checker = alloca ptr, align 8, !dbg !212
  store ptr %0, ptr %checker, align 8, !dbg !212
  %checker1 = load ptr, ptr %checker, align 8, !dbg !212
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !212
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !212
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !212
  %violations = load i64, ptr %field, align 8, !dbg !212
  %call = call i64 @List.len(i64 %violations), !dbg !212
  %gt = icmp sgt i64 %call, 0, !dbg !212
  %gt.i64 = zext i1 %gt to i64, !dbg !212
  %cond = trunc i64 %gt.i64 to i1, !dbg !212
  br i1 %cond, label %then, label %else, !dbg !212

then:                                             ; preds = %entry
  ret i1 true, !dbg !214

else:                                             ; preds = %entry
  br label %merge, !dbg !214

merge:                                            ; preds = %else
  ret i1 false, !dbg !215
}

define i64 @capability_checker_module_count(ptr %0) !dbg !216 {
entry:
  %checker = alloca ptr, align 8, !dbg !215
  store ptr %0, ptr %checker, align 8, !dbg !215
  %checker1 = load ptr, ptr %checker, align 8, !dbg !217
  %v.i64 = ptrtoint ptr %checker1 to i64, !dbg !217
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !217
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !217
  %modules = load i64, ptr %field, align 8, !dbg !217
  %call = call i64 @List.len(i64 %modules), !dbg !217
  ret i64 %call, !dbg !217
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/ffi/capability.vl", directory: ".")
!2 = distinct !DISubprogram(name: "cap_violation_kind_to_string", linkageName: "cap_violation_kind_to_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 74, column: 16, scope: !2)
!6 = !DILocation(line: 68, column: 49, scope: !2)
!7 = !DILocation(line: 69, column: 49, scope: !2)
!8 = !DILocation(line: 70, column: 47, scope: !2)
!9 = !DILocation(line: 71, column: 49, scope: !2)
!10 = !DILocation(line: 72, column: 51, scope: !2)
!11 = !DILocation(line: 73, column: 49, scope: !2)
!12 = distinct !DISubprogram(name: "isolation_config_default", linkageName: "isolation_config_default", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 79, column: 5, scope: !12)
!14 = distinct !DISubprogram(name: "isolation_config_strict", linkageName: "isolation_config_strict", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 91, column: 5, scope: !14)
!16 = distinct !DISubprogram(name: "module_capability_new", linkageName: "module_capability_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 103, column: 5, scope: !16)
!18 = distinct !DISubprogram(name: "capability_checker_new", linkageName: "capability_checker_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 116, column: 5, scope: !18)
!20 = distinct !DISubprogram(name: "find_module_registered", linkageName: "find_module_registered", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !21)
!21 = !{!22}
!22 = !DILocalVariable(name: "m", scope: !20, file: !1, line: 126, type: !23)
!23 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!24 = !DILocation(line: 125, column: 5, scope: !20)
!25 = !DILocation(line: 126, column: 9, scope: !20)
!26 = !DILocation(line: 126, scope: !20)
!27 = !DILocation(line: 127, column: 36, scope: !20)
!28 = !DILocation(line: 129, column: 5, scope: !20)
!29 = distinct !DISubprogram(name: "func_has_ffi_effect", linkageName: "func_has_ffi_effect", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !30)
!30 = !{!31}
!31 = !DILocalVariable(name: "entry", scope: !29, file: !1, line: 134, type: !23)
!32 = !DILocation(line: 133, column: 5, scope: !29)
!33 = !DILocation(line: 134, column: 9, scope: !29)
!34 = !DILocation(line: 134, scope: !29)
!35 = !DILocation(line: 136, column: 13, scope: !29)
!36 = !DILocation(line: 139, column: 5, scope: !29)
!37 = distinct !DISubprogram(name: "func_module_name", linkageName: "func_module_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !38)
!38 = !{!39}
!39 = !DILocalVariable(name: "entry", scope: !37, file: !1, line: 144, type: !23)
!40 = !DILocation(line: 143, column: 5, scope: !37)
!41 = !DILocation(line: 144, column: 9, scope: !37)
!42 = !DILocation(line: 144, scope: !37)
!43 = !DILocation(line: 146, column: 13, scope: !37)
!44 = !DILocation(line: 149, column: 5, scope: !37)
!45 = distinct !DISubprogram(name: "capability_checker_register_module", linkageName: "capability_checker_register_module", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !46)
!46 = !{!47, !48}
!47 = !DILocalVariable(name: "existing", scope: !45, file: !1, line: 155, type: !23)
!48 = !DILocalVariable(name: "v", scope: !45, file: !1, line: 157, type: !23)
!49 = !DILocation(line: 153, column: 46, scope: !45)
!50 = !DILocation(line: 154, column: 5, scope: !45)
!51 = !DILocation(line: 155, column: 9, scope: !45)
!52 = !DILocation(line: 155, scope: !45)
!53 = !DILocation(line: 165, column: 13, scope: !45)
!54 = !DILocation(line: 157, column: 13, scope: !45)
!55 = !DILocation(line: 157, scope: !45)
!56 = distinct !DISubprogram(name: "capability_checker_register_ffi_func", linkageName: "capability_checker_register_ffi_func", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !57)
!57 = !{!58, !59, !60, !61, !62}
!58 = !DILocalVariable(name: "ef", scope: !56, file: !1, line: 174, type: !23)
!59 = !DILocalVariable(name: "dv", scope: !56, file: !1, line: 176, type: !23)
!60 = !DILocalVariable(name: "has_cap", scope: !56, file: !1, line: 187, type: !23)
!61 = !DILocalVariable(name: "m", scope: !56, file: !1, line: 189, type: !23)
!62 = !DILocalVariable(name: "entry", scope: !56, file: !1, line: 194, type: !23)
!63 = !DILocation(line: 172, column: 46, scope: !56)
!64 = !DILocation(line: 173, column: 5, scope: !56)
!65 = !DILocation(line: 174, column: 9, scope: !56)
!66 = !DILocation(line: 174, scope: !56)
!67 = !DILocation(line: 184, column: 13, scope: !56)
!68 = !DILocation(line: 187, column: 5, scope: !56)
!69 = !DILocation(line: 187, scope: !56)
!70 = !DILocation(line: 188, column: 5, scope: !56)
!71 = !DILocation(line: 176, column: 13, scope: !56)
!72 = !DILocation(line: 176, scope: !56)
!73 = !DILocation(line: 189, column: 9, scope: !56)
!74 = !DILocation(line: 189, scope: !56)
!75 = !DILocation(line: 191, column: 21, scope: !56)
!76 = !DILocation(line: 194, column: 5, scope: !56)
!77 = !DILocation(line: 194, scope: !56)
!78 = distinct !DISubprogram(name: "capability_checker_mark_ffi_effect", linkageName: "capability_checker_mark_ffi_effect", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !79)
!79 = !{!80, !81, !82}
!80 = !DILocalVariable(name: "new_list", scope: !78, file: !1, line: 205, type: !23)
!81 = !DILocalVariable(name: "entry", scope: !78, file: !1, line: 207, type: !23)
!82 = !DILocalVariable(name: "updated", scope: !78, file: !1, line: 209, type: !23)
!83 = !DILocation(line: 205, column: 5, scope: !78)
!84 = !DILocation(line: 205, scope: !78)
!85 = !DILocation(line: 206, column: 5, scope: !78)
!86 = !DILocation(line: 207, column: 9, scope: !78)
!87 = !DILocation(line: 207, scope: !78)
!88 = !DILocation(line: 209, column: 13, scope: !78)
!89 = !DILocation(line: 219, column: 27, scope: !78)
!90 = !DILocation(line: 209, scope: !78)
!91 = distinct !DISubprogram(name: "capability_checker_validate", linkageName: "capability_checker_validate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !92)
!92 = !{!93, !94, !95, !96, !97, !98, !99}
!93 = !DILocalVariable(name: "entry", scope: !91, file: !1, line: 225, type: !23)
!94 = !DILocalVariable(name: "cap_found", scope: !91, file: !1, line: 226, type: !23)
!95 = !DILocalVariable(name: "m", scope: !91, file: !1, line: 228, type: !23)
!96 = !DILocalVariable(name: "v", scope: !91, file: !1, line: 232, type: !23)
!97 = !DILocalVariable(name: "m", scope: !91, file: !1, line: 243, type: !23)
!98 = !DILocalVariable(name: "v", scope: !91, file: !1, line: 246, type: !23)
!99 = !DILocalVariable(name: "v", scope: !91, file: !1, line: 256, type: !23)
!100 = !DILocation(line: 224, column: 5, scope: !91)
!101 = !DILocation(line: 225, column: 9, scope: !91)
!102 = !DILocation(line: 225, scope: !91)
!103 = !DILocation(line: 226, column: 9, scope: !91)
!104 = !DILocation(line: 226, scope: !91)
!105 = !DILocation(line: 227, column: 9, scope: !91)
!106 = !DILocation(line: 232, column: 13, scope: !91)
!107 = !DILocation(line: 242, column: 5, scope: !91)
!108 = !DILocation(line: 228, column: 13, scope: !91)
!109 = !DILocation(line: 228, scope: !91)
!110 = !DILocation(line: 229, column: 63, scope: !91)
!111 = !DILocation(line: 232, scope: !91)
!112 = !DILocation(line: 243, column: 9, scope: !91)
!113 = !DILocation(line: 243, scope: !91)
!114 = !DILocation(line: 256, column: 17, scope: !91)
!115 = !DILocation(line: 267, column: 23, scope: !91)
!116 = !DILocation(line: 246, column: 17, scope: !91)
!117 = !DILocation(line: 246, scope: !91)
!118 = !DILocation(line: 256, scope: !91)
!119 = distinct !DISubprogram(name: "capability_checker_check_call", linkageName: "capability_checker_check_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !120)
!120 = !{!121, !122, !123, !124, !125, !126, !127, !128}
!121 = !DILocalVariable(name: "callee_has_ffi", scope: !119, file: !1, line: 271, type: !23)
!122 = !DILocalVariable(name: "caller_has_ffi", scope: !119, file: !1, line: 272, type: !23)
!123 = !DILocalVariable(name: "callee_module", scope: !119, file: !1, line: 273, type: !23)
!124 = !DILocalVariable(name: "entry", scope: !119, file: !1, line: 275, type: !23)
!125 = !DILocalVariable(name: "v", scope: !119, file: !1, line: 290, type: !23)
!126 = !DILocalVariable(name: "caller_exists", scope: !119, file: !1, line: 299, type: !23)
!127 = !DILocalVariable(name: "fk", scope: !119, file: !1, line: 301, type: !23)
!128 = !DILocalVariable(name: "ce", scope: !119, file: !1, line: 305, type: !23)
!129 = !DILocation(line: 271, column: 5, scope: !119)
!130 = !DILocation(line: 271, scope: !119)
!131 = !DILocation(line: 272, column: 5, scope: !119)
!132 = !DILocation(line: 272, scope: !119)
!133 = !DILocation(line: 273, column: 5, scope: !119)
!134 = !DILocation(line: 273, scope: !119)
!135 = !DILocation(line: 274, column: 5, scope: !119)
!136 = !DILocation(line: 275, column: 9, scope: !119)
!137 = !DILocation(line: 275, scope: !119)
!138 = !DILocation(line: 284, column: 32, scope: !119)
!139 = !DILocation(line: 279, column: 31, scope: !119)
!140 = !DILocation(line: 278, column: 32, scope: !119)
!141 = !DILocation(line: 305, column: 17, scope: !119)
!142 = !DILocation(line: 290, column: 13, scope: !119)
!143 = !DILocation(line: 290, scope: !119)
!144 = !DILocation(line: 299, column: 13, scope: !119)
!145 = !DILocation(line: 299, scope: !119)
!146 = !DILocation(line: 300, column: 13, scope: !119)
!147 = !DILocation(line: 301, column: 17, scope: !119)
!148 = !DILocation(line: 301, scope: !119)
!149 = !DILocation(line: 302, column: 59, scope: !119)
!150 = !DILocation(line: 305, scope: !119)
!151 = distinct !DISubprogram(name: "compute_risk_level", linkageName: "compute_risk_level", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!152 = !DILocation(line: 320, column: 30, scope: !151)
!153 = !DILocation(line: 322, column: 26, scope: !151)
!154 = !DILocation(line: 327, column: 26, scope: !151)
!155 = !DILocation(line: 329, column: 5, scope: !151)
!156 = !DILocation(line: 325, column: 25, scope: !151)
!157 = !DILocation(line: 326, column: 22, scope: !151)
!158 = distinct !DISubprogram(name: "capability_checker_generate_audit", linkageName: "capability_checker_generate_audit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !159)
!159 = !{!160, !161, !162, !163, !164, !165, !166, !167, !168}
!160 = !DILocalVariable(name: "entries", scope: !158, file: !1, line: 333, type: !23)
!161 = !DILocalVariable(name: "m", scope: !158, file: !1, line: 335, type: !23)
!162 = !DILocalVariable(name: "func_count", scope: !158, file: !1, line: 336, type: !23)
!163 = !DILocalVariable(name: "f", scope: !158, file: !1, line: 338, type: !23)
!164 = !DILocalVariable(name: "viol_count", scope: !158, file: !1, line: 343, type: !23)
!165 = !DILocalVariable(name: "vr", scope: !158, file: !1, line: 345, type: !23)
!166 = !DILocalVariable(name: "has_prof", scope: !158, file: !1, line: 350, type: !23)
!167 = !DILocalVariable(name: "risk", scope: !158, file: !1, line: 351, type: !23)
!168 = !DILocalVariable(name: "entry", scope: !158, file: !1, line: 352, type: !23)
!169 = !DILocation(line: 333, column: 5, scope: !158)
!170 = !DILocation(line: 333, scope: !158)
!171 = !DILocation(line: 334, column: 5, scope: !158)
!172 = !DILocation(line: 335, column: 9, scope: !158)
!173 = !DILocation(line: 335, scope: !158)
!174 = !DILocation(line: 336, column: 9, scope: !158)
!175 = !DILocation(line: 336, scope: !158)
!176 = !DILocation(line: 337, column: 9, scope: !158)
!177 = !DILocation(line: 352, column: 9, scope: !158)
!178 = !DILocation(line: 362, column: 5, scope: !158)
!179 = !DILocation(line: 338, column: 13, scope: !158)
!180 = !DILocation(line: 338, scope: !158)
!181 = !DILocation(line: 340, column: 28, scope: !158)
!182 = !DILocation(line: 343, column: 9, scope: !158)
!183 = !DILocation(line: 343, scope: !158)
!184 = !DILocation(line: 344, column: 9, scope: !158)
!185 = !DILocation(line: 345, column: 13, scope: !158)
!186 = !DILocation(line: 345, scope: !158)
!187 = !DILocation(line: 347, column: 28, scope: !158)
!188 = !DILocation(line: 350, column: 9, scope: !158)
!189 = !DILocation(line: 350, scope: !158)
!190 = !DILocation(line: 351, column: 9, scope: !158)
!191 = !DILocation(line: 351, scope: !158)
!192 = !DILocation(line: 352, scope: !158)
!193 = distinct !DISubprogram(name: "audit_entry_risk_level", linkageName: "audit_entry_risk_level", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !194)
!194 = !{!195}
!195 = !DILocalVariable(name: "has_prof", scope: !193, file: !1, line: 366, type: !23)
!196 = !DILocation(line: 366, column: 5, scope: !193)
!197 = !DILocation(line: 366, scope: !193)
!198 = !DILocation(line: 367, column: 5, scope: !193)
!199 = distinct !DISubprogram(name: "capability_checker_audit_summary", linkageName: "capability_checker_audit_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !200)
!200 = !{!201, !202, !203}
!201 = !DILocalVariable(name: "mod_count", scope: !199, file: !1, line: 372, type: !23)
!202 = !DILocalVariable(name: "viol_count", scope: !199, file: !1, line: 373, type: !23)
!203 = !DILocalVariable(name: "func_count", scope: !199, file: !1, line: 374, type: !23)
!204 = !DILocation(line: 372, column: 5, scope: !199)
!205 = !DILocation(line: 372, scope: !199)
!206 = !DILocation(line: 373, column: 5, scope: !199)
!207 = !DILocation(line: 373, scope: !199)
!208 = !DILocation(line: 374, column: 5, scope: !199)
!209 = !DILocation(line: 374, scope: !199)
!210 = !DILocation(line: 375, column: 5, scope: !199)
!211 = distinct !DISubprogram(name: "capability_checker_violation_count", linkageName: "capability_checker_violation_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!212 = !DILocation(line: 379, column: 5, scope: !211)
!213 = distinct !DISubprogram(name: "capability_checker_has_violations", linkageName: "capability_checker_has_violations", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!214 = !DILocation(line: 383, column: 39, scope: !213)
!215 = !DILocation(line: 384, column: 5, scope: !213)
!216 = distinct !DISubprogram(name: "capability_checker_module_count", linkageName: "capability_checker_module_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!217 = !DILocation(line: 388, column: 5, scope: !216)
