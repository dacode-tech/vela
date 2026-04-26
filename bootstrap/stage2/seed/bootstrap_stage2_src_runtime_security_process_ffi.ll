; ModuleID = 'bootstrap/stage2/src/runtime/security/process_ffi.vl'
source_filename = "bootstrap/stage2/src/runtime/security/process_ffi.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"shared_memory\00" }>
@.vstr.1 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"pipe\00" }>
@.vstr.2 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"idle\00" }>
@.vstr.3 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"busy\00" }>
@.vstr.4 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"crashed\00" }>
@.vstr.5 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"restarting\00" }>
@.vstr.6 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"terminated\00" }>
@.vstr.7 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"none\00" }>
@.vstr.8 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"worker_crash\00" }>
@.vstr.9 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"timeout\00" }>
@.vstr.10 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"ipc_failure\00" }>
@.vstr.11 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"resource_exhausted\00" }>
@.vstr.12 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"pool_exhausted\00" }>
@.vstr.13 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"restart_limit_reached\00" }>
@.vstr.14 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"invalid_config\00" }>
@.vstr.15 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"default\00" }>
@.vstr.16 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.17 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.18 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"worker not busy\00" }>
@.vstr.19 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"restart limit reached\00" }>
@.vstr.20 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"worker failure\00" }>
@.vstr.21 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.22 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"pool not initialized\00" }>
@.vstr.23 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"no idle workers\00" }>
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.25 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"call exceeded timeout\00" }>
@.vstr.26 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"pool=\00" }>
@.vstr.27 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c" workers=\00" }>
@.vstr.28 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" active=\00" }>
@.vstr.29 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" calls=\00" }>
@.vstr.30 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c" crashes=\00" }>
@.vstr.31 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c" timeouts=\00" }>
@.vstr.32 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c" transport=\00" }>
@.vstr.33 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"life\00" }>
@.vstr.34 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.35 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"zero\00" }>
@.vstr.36 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"zero\00" }>
@.vstr.37 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"init=\00" }>
@.vstr.38 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c" workers=\00" }>
@.vstr.39 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c" healthy=\00" }>
@.vstr.40 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c" double_init=\00" }>
@.vstr.41 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c" zero_init=\00" }>
@.vstr.42 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c" zero_workers=\00" }>
@.vstr.43 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"worker\00" }>
@.vstr.44 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"worker failure\00" }>
@.vstr.45 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"first_idle=\00" }>
@.vstr.46 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" busy=\00" }>
@.vstr.47 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c" busy_state=\00" }>
@.vstr.48 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c" call_count=\00" }>
@.vstr.49 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" idle=\00" }>
@.vstr.50 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c" idle_state=\00" }>
@.vstr.51 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c" busy_again=\00" }>
@.vstr.52 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c" crash_kind=\00" }>
@.vstr.53 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c" crash_msg=\00" }>
@.vstr.54 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c" crash_count=\00" }>
@.vstr.55 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c" crash_state=\00" }>
@.vstr.56 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c" restart=\00" }>
@.vstr.57 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c" restart_state=\00" }>
@.vstr.58 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c" restart_count=\00" }>
@.vstr.59 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c" last_signal=\00" }>
@.vstr.60 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"find\00" }>
@.vstr.61 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"after_one_busy=\00" }>
@.vstr.62 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c" all_busy=\00" }>
@.vstr.63 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"dispatch-uninit\00" }>
@.vstr.64 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"ffi_ping\00" }>
@.vstr.65 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"pool not initialized\00" }>
@.vstr.66 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"dispatch\00" }>
@.vstr.67 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"ffi_ping\00" }>
@.vstr.68 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"ffi_pong\00" }>
@.vstr.69 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"ffi_done\00" }>
@.vstr.70 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"no idle workers\00" }>
@.vstr.71 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"pre=\00" }>
@.vstr.72 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c" pre_msg=\00" }>
@.vstr.73 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" d1=\00" }>
@.vstr.74 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c" d1w=\00" }>
@.vstr.75 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" a1=\00" }>
@.vstr.76 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" d2=\00" }>
@.vstr.77 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c" d2w=\00" }>
@.vstr.78 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" a2=\00" }>
@.vstr.79 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" d3=\00" }>
@.vstr.80 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" d3_msg=\00" }>
@.vstr.81 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" calls=\00" }>
@.vstr.82 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"crash\00" }>
@.vstr.83 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"kind=\00" }>
@.vstr.84 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" count=\00" }>
@.vstr.85 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" state=\00" }>
@.vstr.86 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c" restarts=\00" }>
@.vstr.87 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"timeout\00" }>
@.vstr.88 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"kind1=\00" }>
@.vstr.89 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" state1=\00" }>
@.vstr.90 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" count1=\00" }>
@.vstr.91 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c" restart=\00" }>
@.vstr.92 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" limit=\00" }>
@.vstr.93 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" count=\00" }>
@.vstr.94 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" state=\00" }>
@.vstr.95 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"health\00" }>
@.vstr.96 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"initial=\00" }>
@.vstr.97 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c" all_busy=\00" }>
@.vstr.98 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c" one_idle=\00" }>

define i64 @TransportKind.SharedMemory() {
entry:
  ret i64 0
}

define i64 @TransportKind.Pipe() {
entry:
  ret i64 1
}

define i64 @WorkerState.Idle() {
entry:
  ret i64 0
}

define i64 @WorkerState.Busy() {
entry:
  ret i64 1
}

define i64 @WorkerState.Crashed() {
entry:
  ret i64 2
}

define i64 @WorkerState.Restarting() {
entry:
  ret i64 3
}

define i64 @WorkerState.Terminated() {
entry:
  ret i64 4
}

define i64 @ProcessFfiError.None() {
entry:
  ret i64 0
}

define i64 @ProcessFfiError.WorkerCrash() {
entry:
  ret i64 1
}

define i64 @ProcessFfiError.Timeout() {
entry:
  ret i64 2
}

define i64 @ProcessFfiError.IpcFailure() {
entry:
  ret i64 3
}

define i64 @ProcessFfiError.ResourceExhausted() {
entry:
  ret i64 4
}

define i64 @ProcessFfiError.PoolExhausted() {
entry:
  ret i64 5
}

define i64 @ProcessFfiError.RestartLimitReached() {
entry:
  ret i64 6
}

define i64 @ProcessFfiError.InvalidConfig() {
entry:
  ret i64 7
}

define i64 @WorkerConfig.__field_get_pool_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pool_size = load i64, ptr %f.ptr, align 8
  ret i64 %pool_size
}

define i64 @WorkerConfig.__field_set_pool_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerConfig.__field_get_transport(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %transport = load i64, ptr %f.ptr, align 8
  ret i64 %transport
}

define i64 @WorkerConfig.__field_set_transport(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerConfig.__field_get_timeout_secs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %timeout_secs = load i64, ptr %f.ptr, align 8
  ret i64 %timeout_secs
}

define i64 @WorkerConfig.__field_set_timeout_secs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerConfig.__field_get_max_memory_bytes(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %max_memory_bytes = load i64, ptr %f.ptr, align 8
  ret i64 %max_memory_bytes
}

define i64 @WorkerConfig.__field_set_max_memory_bytes(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerConfig.__field_get_max_cpu_secs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %max_cpu_secs = load i64, ptr %f.ptr, align 8
  ret i64 %max_cpu_secs
}

define i64 @WorkerConfig.__field_set_max_cpu_secs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerConfig.__field_get_restart_on_crash(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %restart_on_crash = load i64, ptr %f.ptr, align 8
  ret i64 %restart_on_crash
}

define i64 @WorkerConfig.__field_set_restart_on_crash(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerConfig.__field_get_max_restarts(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %max_restarts = load i64, ptr %f.ptr, align 8
  ret i64 %max_restarts
}

define i64 @WorkerConfig.__field_set_max_restarts(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerConfig.__field_get_apply_seccomp(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %apply_seccomp = load i64, ptr %f.ptr, align 8
  ret i64 %apply_seccomp
}

define i64 @WorkerConfig.__field_set_apply_seccomp(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerConfig.__field_get_profile_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  %profile_name = load i64, ptr %f.ptr, align 8
  ret i64 %profile_name
}

define i64 @WorkerConfig.__field_set_profile_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerConfig.__field_get_drop_privileges(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  %drop_privileges = load i64, ptr %f.ptr, align 8
  ret i64 %drop_privileges
}

define i64 @WorkerConfig.__field_set_drop_privileges(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerConfig.__field_get_worker_binary_path(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  %worker_binary_path = load i64, ptr %f.ptr, align 8
  ret i64 %worker_binary_path
}

define i64 @WorkerConfig.__field_set_worker_binary_path(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerConfig.__field_get_shmem_size_bytes(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11
  %shmem_size_bytes = load i64, ptr %f.ptr, align 8
  ret i64 %shmem_size_bytes
}

define i64 @WorkerConfig.__field_set_shmem_size_bytes(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerConfig.__field_get_module_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12
  %module_id = load i64, ptr %f.ptr, align 8
  ret i64 %module_id
}

define i64 @WorkerConfig.__field_set_module_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerProcess.__field_get_worker_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %worker_id = load i64, ptr %f.ptr, align 8
  ret i64 %worker_id
}

define i64 @WorkerProcess.__field_set_worker_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerProcess.__field_get_pid(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pid = load i64, ptr %f.ptr, align 8
  ret i64 %pid
}

define i64 @WorkerProcess.__field_set_pid(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerProcess.__field_get_state(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %state = load i64, ptr %f.ptr, align 8
  ret i64 %state
}

define i64 @WorkerProcess.__field_set_state(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerProcess.__field_get_restart_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %restart_count = load i64, ptr %f.ptr, align 8
  ret i64 %restart_count
}

define i64 @WorkerProcess.__field_set_restart_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerProcess.__field_get_call_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %call_count = load i64, ptr %f.ptr, align 8
  ret i64 %call_count
}

define i64 @WorkerProcess.__field_set_call_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerProcess.__field_get_last_exit_code(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %last_exit_code = load i64, ptr %f.ptr, align 8
  ret i64 %last_exit_code
}

define i64 @WorkerProcess.__field_set_last_exit_code(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerProcess.__field_get_last_signal(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %last_signal = load i64, ptr %f.ptr, align 8
  ret i64 %last_signal
}

define i64 @WorkerProcess.__field_set_last_signal(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IpcBuffer.__field_get_buffer_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %buffer_id = load i64, ptr %f.ptr, align 8
  ret i64 %buffer_id
}

define i64 @IpcBuffer.__field_set_buffer_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IpcBuffer.__field_get_size_bytes(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %size_bytes = load i64, ptr %f.ptr, align 8
  ret i64 %size_bytes
}

define i64 @IpcBuffer.__field_set_size_bytes(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IpcBuffer.__field_get_is_allocated(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %is_allocated = load i64, ptr %f.ptr, align 8
  ret i64 %is_allocated
}

define i64 @IpcBuffer.__field_set_is_allocated(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IpcBuffer.__field_get_write_offset(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %write_offset = load i64, ptr %f.ptr, align 8
  ret i64 %write_offset
}

define i64 @IpcBuffer.__field_set_write_offset(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IpcBuffer.__field_get_read_offset(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %read_offset = load i64, ptr %f.ptr, align 8
  ret i64 %read_offset
}

define i64 @IpcBuffer.__field_set_read_offset(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MarshalDescriptor.__field_get_func_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %func_name = load i64, ptr %f.ptr, align 8
  ret i64 %func_name
}

define i64 @MarshalDescriptor.__field_set_func_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MarshalDescriptor.__field_get_param_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %param_count = load i64, ptr %f.ptr, align 8
  ret i64 %param_count
}

define i64 @MarshalDescriptor.__field_set_param_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MarshalDescriptor.__field_get_param_sizes(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %param_sizes = load i64, ptr %f.ptr, align 8
  ret i64 %param_sizes
}

define i64 @MarshalDescriptor.__field_set_param_sizes(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MarshalDescriptor.__field_get_result_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %result_size = load i64, ptr %f.ptr, align 8
  ret i64 %result_size
}

define i64 @MarshalDescriptor.__field_set_result_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MarshalDescriptor.__field_get_total_buffer_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %total_buffer_size = load i64, ptr %f.ptr, align 8
  ret i64 %total_buffer_size
}

define i64 @MarshalDescriptor.__field_set_total_buffer_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MarshalDescriptor.__field_get_needs_pointer_fixup(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %needs_pointer_fixup = load i64, ptr %f.ptr, align 8
  ret i64 %needs_pointer_fixup
}

define i64 @MarshalDescriptor.__field_set_needs_pointer_fixup(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_worker_ids(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %worker_ids = load i64, ptr %f.ptr, align 8
  ret i64 %worker_ids
}

define i64 @ProcessFfiManager.__field_set_worker_ids(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_worker_states(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %worker_states = load i64, ptr %f.ptr, align 8
  ret i64 %worker_states
}

define i64 @ProcessFfiManager.__field_set_worker_states(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_worker_restart_counts(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %worker_restart_counts = load i64, ptr %f.ptr, align 8
  ret i64 %worker_restart_counts
}

define i64 @ProcessFfiManager.__field_set_worker_restart_counts(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_worker_call_counts(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %worker_call_counts = load i64, ptr %f.ptr, align 8
  ret i64 %worker_call_counts
}

define i64 @ProcessFfiManager.__field_set_worker_call_counts(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_worker_last_exit_codes(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %worker_last_exit_codes = load i64, ptr %f.ptr, align 8
  ret i64 %worker_last_exit_codes
}

define i64 @ProcessFfiManager.__field_set_worker_last_exit_codes(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_worker_last_signals(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %worker_last_signals = load i64, ptr %f.ptr, align 8
  ret i64 %worker_last_signals
}

define i64 @ProcessFfiManager.__field_set_worker_last_signals(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_worker_handles(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %worker_handles = load i64, ptr %f.ptr, align 8
  ret i64 %worker_handles
}

define i64 @ProcessFfiManager.__field_set_worker_handles(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_spawner(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %spawner = load i64, ptr %f.ptr, align 8
  ret i64 %spawner
}

define i64 @ProcessFfiManager.__field_set_spawner(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_config(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  %config = load i64, ptr %f.ptr, align 8
  ret i64 %config
}

define i64 @ProcessFfiManager.__field_set_config(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_buffers(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  %buffers = load i64, ptr %f.ptr, align 8
  ret i64 %buffers
}

define i64 @ProcessFfiManager.__field_set_buffers(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_descriptors(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  %descriptors = load i64, ptr %f.ptr, align 8
  ret i64 %descriptors
}

define i64 @ProcessFfiManager.__field_set_descriptors(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_total_calls(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11
  %total_calls = load i64, ptr %f.ptr, align 8
  ret i64 %total_calls
}

define i64 @ProcessFfiManager.__field_set_total_calls(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_total_crashes(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12
  %total_crashes = load i64, ptr %f.ptr, align 8
  ret i64 %total_crashes
}

define i64 @ProcessFfiManager.__field_set_total_crashes(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_total_timeouts(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 13
  %total_timeouts = load i64, ptr %f.ptr, align 8
  ret i64 %total_timeouts
}

define i64 @ProcessFfiManager.__field_set_total_timeouts(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 13
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_is_initialized(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 14
  %is_initialized = load i64, ptr %f.ptr, align 8
  ret i64 %is_initialized
}

define i64 @ProcessFfiManager.__field_set_is_initialized(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 14
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_pool_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 15
  %pool_name = load i64, ptr %f.ptr, align 8
  ret i64 %pool_name
}

define i64 @ProcessFfiManager.__field_set_pool_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 15
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_module_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 16
  %module_id = load i64, ptr %f.ptr, align 8
  ret i64 %module_id
}

define i64 @ProcessFfiManager.__field_set_module_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 16
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CallResult.__field_get_success(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %success = load i64, ptr %f.ptr, align 8
  ret i64 %success
}

define i64 @CallResult.__field_set_success(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CallResult.__field_get_error_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %error_kind = load i64, ptr %f.ptr, align 8
  ret i64 %error_kind
}

define i64 @CallResult.__field_set_error_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CallResult.__field_get_error_message(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %error_message = load i64, ptr %f.ptr, align 8
  ret i64 %error_message
}

define i64 @CallResult.__field_set_error_message(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CallResult.__field_get_worker_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %worker_id = load i64, ptr %f.ptr, align 8
  ret i64 %worker_id
}

define i64 @CallResult.__field_set_worker_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CallResult.__field_get_duration_ms(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %duration_ms = load i64, ptr %f.ptr, align 8
  ret i64 %duration_ms
}

define i64 @CallResult.__field_set_duration_ms(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @transport_kind_name(i64 %0) !dbg !2 {
entry:
  %t = alloca i64, align 8
  store i64 %0, ptr %t, align 8
  %t1 = load i64, ptr %t, align 8
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %t1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !5
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !6

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !6
  br i1 %match.cmp3, label %match.arm2, label %match.end, !dbg !6

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !5
}

define ptr @worker_state_name(i64 %0) !dbg !7 {
entry:
  %s = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %s, align 8, !dbg !5
  %s1 = load i64, ptr %s, align 8, !dbg !5
  %match.res = alloca i64, align 8, !dbg !5
  store i64 0, ptr %match.res, align 8, !dbg !5
  %tag = and i64 %s1, 255, !dbg !5
  %match.cmp = icmp eq i64 %tag, 0, !dbg !5
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !5

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !8
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !8
  ret ptr %ret.ptr, !dbg !8

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !9

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !9
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !9

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !10

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !10
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !10

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !11

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !11
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !11

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !12

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !12
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !12

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !8
}

define ptr @process_ffi_error_name(i64 %0) !dbg !13 {
entry:
  %e = alloca i64, align 8, !dbg !8
  store i64 %0, ptr %e, align 8, !dbg !8
  %e1 = load i64, ptr %e, align 8, !dbg !8
  %match.res = alloca i64, align 8, !dbg !8
  store i64 0, ptr %match.res, align 8, !dbg !8
  %tag = and i64 %e1, 255, !dbg !8
  %match.cmp = icmp eq i64 %tag, 0, !dbg !8
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !8

match.end:                                        ; preds = %match.next19
  %match.val = load i64, ptr %match.res, align 8, !dbg !14
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !14
  ret ptr %ret.ptr, !dbg !14

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !15

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !15
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !15

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !16

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !16
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !16

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !17

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !17
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !17

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !18

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !18
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !18

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !19

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !19
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !19

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !20

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !20
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !20

match.arm17:                                      ; preds = %match.next16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !21

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !21
  br i1 %match.cmp21, label %match.arm20, label %match.end, !dbg !21

match.arm20:                                      ; preds = %match.next19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !14
}

define internal i64 @worker_state_code(i64 %0) !dbg !22 {
entry:
  %s = alloca i64, align 8, !dbg !14
  store i64 %0, ptr %s, align 8, !dbg !14
  %s1 = load i64, ptr %s, align 8, !dbg !14
  %match.res = alloca i64, align 8, !dbg !14
  store i64 0, ptr %match.res, align 8, !dbg !14
  %tag = and i64 %s1, 255, !dbg !14
  %match.cmp = icmp eq i64 %tag, 0, !dbg !14
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !14

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !23
  ret i64 %match.val, !dbg !23

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !24

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !24
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !24

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !25

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !25
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !25

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !26

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !26
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !26

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !27

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !27
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !27

match.arm11:                                      ; preds = %match.next10
  ret i64 4, !dbg !23
}

define internal i64 @worker_state_from_code(i64 %0) !dbg !28 {
entry:
  %code = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %code, align 8, !dbg !23
  %code1 = load i64, ptr %code, align 8, !dbg !23
  %eq = icmp eq i64 %code1, 0, !dbg !23
  %eq.i64 = zext i1 %eq to i64, !dbg !23
  %cond = trunc i64 %eq.i64 to i1, !dbg !23
  br i1 %cond, label %then, label %else, !dbg !23

then:                                             ; preds = %entry
  ret i64 0, !dbg !29

else:                                             ; preds = %entry
  br label %merge, !dbg !29

merge:                                            ; preds = %else
  %code2 = load i64, ptr %code, align 8, !dbg !29
  %eq3 = icmp eq i64 %code2, 1, !dbg !29
  %eq.i644 = zext i1 %eq3 to i64, !dbg !29
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !29
  br i1 %cond5, label %then6, label %else7, !dbg !29

then6:                                            ; preds = %merge
  ret i64 1, !dbg !30

else7:                                            ; preds = %merge
  br label %merge8, !dbg !30

merge8:                                           ; preds = %else7
  %code9 = load i64, ptr %code, align 8, !dbg !30
  %eq10 = icmp eq i64 %code9, 2, !dbg !30
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !30
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !30
  br i1 %cond12, label %then13, label %else14, !dbg !30

then13:                                           ; preds = %merge8
  ret i64 2, !dbg !31

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !31

merge15:                                          ; preds = %else14
  %code16 = load i64, ptr %code, align 8, !dbg !31
  %eq17 = icmp eq i64 %code16, 3, !dbg !31
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !31
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !31
  br i1 %cond19, label %then20, label %else21, !dbg !31

then20:                                           ; preds = %merge15
  ret i64 3, !dbg !32

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !32

merge22:                                          ; preds = %else21
  ret i64 4, !dbg !33
}

define ptr @worker_config_default() !dbg !34 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !35
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !35
  store i64 2, ptr %field, align 8, !dbg !35
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !35
  store i64 1, ptr %field1, align 8, !dbg !35
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !35
  store i64 30, ptr %field2, align 8, !dbg !35
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !35
  store i64 268435456, ptr %field3, align 8, !dbg !35
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !35
  store i64 60, ptr %field4, align 8, !dbg !35
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !35
  store i64 1, ptr %field5, align 8, !dbg !35
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !35
  store i64 3, ptr %field6, align 8, !dbg !35
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !35
  store i64 0, ptr %field7, align 8, !dbg !35
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !35
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %field8, align 8, !dbg !35
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !35
  store i64 0, ptr %field9, align 8, !dbg !35
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !35
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %field10, align 8, !dbg !35
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !35
  store i64 65536, ptr %field11, align 8, !dbg !35
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !35
  store i64 0, ptr %field12, align 8, !dbg !35
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !35
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !35
  ret ptr %ret.ptr, !dbg !35
}

declare noalias ptr @malloc(i32)

define ptr @worker_config_strict(i64 %0, i64 %1, ptr %2, ptr %3) !dbg !36 {
entry:
  %pool_size = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %pool_size, align 8, !dbg !35
  %timeout_secs = alloca i64, align 8, !dbg !35
  store i64 %1, ptr %timeout_secs, align 8, !dbg !35
  %binary_path = alloca ptr, align 8, !dbg !35
  store ptr %2, ptr %binary_path, align 8, !dbg !35
  %profile_name = alloca ptr, align 8, !dbg !35
  store ptr %3, ptr %profile_name, align 8, !dbg !35
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !37
  %pool_size1 = load i64, ptr %pool_size, align 8, !dbg !37
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !37
  store i64 %pool_size1, ptr %field, align 8, !dbg !37
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !37
  store i64 0, ptr %field2, align 8, !dbg !37
  %timeout_secs3 = load i64, ptr %timeout_secs, align 8, !dbg !37
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !37
  store i64 %timeout_secs3, ptr %field4, align 8, !dbg !37
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !37
  store i64 268435456, ptr %field5, align 8, !dbg !37
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !37
  store i64 60, ptr %field6, align 8, !dbg !37
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !37
  store i64 1, ptr %field7, align 8, !dbg !37
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !37
  store i64 5, ptr %field8, align 8, !dbg !37
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !37
  store i64 1, ptr %field9, align 8, !dbg !37
  %profile_name10 = load ptr, ptr %profile_name, align 8, !dbg !37
  %v.i64 = ptrtoint ptr %profile_name10 to i64, !dbg !37
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !37
  store i64 %v.i64, ptr %field11, align 8, !dbg !37
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !37
  store i64 1, ptr %field12, align 8, !dbg !37
  %binary_path13 = load ptr, ptr %binary_path, align 8, !dbg !37
  %v.i6414 = ptrtoint ptr %binary_path13 to i64, !dbg !37
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !37
  store i64 %v.i6414, ptr %field15, align 8, !dbg !37
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !37
  store i64 65536, ptr %field16, align 8, !dbg !37
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !37
  store i64 0, ptr %field17, align 8, !dbg !37
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !37
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !37
  ret ptr %ret.ptr, !dbg !37
}

define i64 @worker_config_transport(ptr %0) !dbg !38 {
entry:
  %cfg = alloca ptr, align 8, !dbg !37
  store ptr %0, ptr %cfg, align 8, !dbg !37
  %cfg1 = load ptr, ptr %cfg, align 8, !dbg !39
  %v.i64 = ptrtoint ptr %cfg1 to i64, !dbg !39
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !39
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !39
  %transport = load i64, ptr %field, align 8, !dbg !39
  ret i64 %transport, !dbg !39
}

define ptr @worker_config_profile_name(ptr %0) !dbg !40 {
entry:
  %cfg = alloca ptr, align 8, !dbg !39
  store ptr %0, ptr %cfg, align 8, !dbg !39
  %cfg1 = load ptr, ptr %cfg, align 8, !dbg !41
  %v.i64 = ptrtoint ptr %cfg1 to i64, !dbg !41
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !41
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !41
  %profile_name = load i64, ptr %field, align 8, !dbg !41
  %ret.ptr = inttoptr i64 %profile_name to ptr, !dbg !41
  ret ptr %ret.ptr, !dbg !41
}

define ptr @worker_config_worker_binary_path(ptr %0) !dbg !42 {
entry:
  %cfg = alloca ptr, align 8, !dbg !41
  store ptr %0, ptr %cfg, align 8, !dbg !41
  %cfg1 = load ptr, ptr %cfg, align 8, !dbg !43
  %v.i64 = ptrtoint ptr %cfg1 to i64, !dbg !43
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !43
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !43
  %worker_binary_path = load i64, ptr %field, align 8, !dbg !43
  %ret.ptr = inttoptr i64 %worker_binary_path to ptr, !dbg !43
  ret ptr %ret.ptr, !dbg !43
}

define ptr @worker_process_new(i64 %0) !dbg !44 {
entry:
  %worker_id = alloca i64, align 8, !dbg !43
  store i64 %0, ptr %worker_id, align 8, !dbg !43
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !45
  %worker_id1 = load i64, ptr %worker_id, align 8, !dbg !45
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !45
  store i64 %worker_id1, ptr %field, align 8, !dbg !45
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !45
  store i64 0, ptr %field2, align 8, !dbg !45
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !45
  store i64 0, ptr %field3, align 8, !dbg !45
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !45
  store i64 0, ptr %field4, align 8, !dbg !45
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !45
  store i64 0, ptr %field5, align 8, !dbg !45
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !45
  store i64 0, ptr %field6, align 8, !dbg !45
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !45
  store i64 0, ptr %field7, align 8, !dbg !45
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !45
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !45
  ret ptr %ret.ptr, !dbg !45
}

define i64 @worker_process_state(ptr %0) !dbg !46 {
entry:
  %w = alloca ptr, align 8, !dbg !45
  store ptr %0, ptr %w, align 8, !dbg !45
  %w1 = load ptr, ptr %w, align 8, !dbg !47
  %v.i64 = ptrtoint ptr %w1 to i64, !dbg !47
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !47
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !47
  %state = load i64, ptr %field, align 8, !dbg !47
  ret i64 %state, !dbg !47
}

define ptr @ipc_buffer_new(i64 %0, i64 %1) !dbg !48 {
entry:
  %buffer_id = alloca i64, align 8, !dbg !47
  store i64 %0, ptr %buffer_id, align 8, !dbg !47
  %size_bytes = alloca i64, align 8, !dbg !47
  store i64 %1, ptr %size_bytes, align 8, !dbg !47
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !49
  %buffer_id1 = load i64, ptr %buffer_id, align 8, !dbg !49
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !49
  store i64 %buffer_id1, ptr %field, align 8, !dbg !49
  %size_bytes2 = load i64, ptr %size_bytes, align 8, !dbg !49
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !49
  store i64 %size_bytes2, ptr %field3, align 8, !dbg !49
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !49
  store i64 1, ptr %field4, align 8, !dbg !49
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !49
  store i64 0, ptr %field5, align 8, !dbg !49
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !49
  store i64 0, ptr %field6, align 8, !dbg !49
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !49
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !49
  ret ptr %ret.ptr, !dbg !49
}

define ptr @marshal_descriptor_new(ptr %0, i64 %1) !dbg !50 {
entry:
  %func_name = alloca ptr, align 8, !dbg !49
  store ptr %0, ptr %func_name, align 8, !dbg !49
  %param_count = alloca i64, align 8, !dbg !49
  store i64 %1, ptr %param_count, align 8, !dbg !49
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !51
  %func_name1 = load ptr, ptr %func_name, align 8, !dbg !51
  %v.i64 = ptrtoint ptr %func_name1 to i64, !dbg !51
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !51
  store i64 %v.i64, ptr %field, align 8, !dbg !51
  %param_count2 = load i64, ptr %param_count, align 8, !dbg !51
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !51
  store i64 %param_count2, ptr %field3, align 8, !dbg !51
  %call = call i64 @List.new(), !dbg !51
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !51
  store i64 %call, ptr %field4, align 8, !dbg !51
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !51
  store i64 0, ptr %field5, align 8, !dbg !51
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !51
  store i64 0, ptr %field6, align 8, !dbg !51
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !51
  store i64 0, ptr %field7, align 8, !dbg !51
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !51
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !51
  ret ptr %ret.ptr, !dbg !51
}

declare i64 @List.new()

define ptr @marshal_descriptor_func_name(ptr %0) !dbg !52 {
entry:
  %desc = alloca ptr, align 8, !dbg !51
  store ptr %0, ptr %desc, align 8, !dbg !51
  %desc1 = load ptr, ptr %desc, align 8, !dbg !53
  %v.i64 = ptrtoint ptr %desc1 to i64, !dbg !53
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !53
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !53
  %func_name = load i64, ptr %field, align 8, !dbg !53
  %ret.ptr = inttoptr i64 %func_name to ptr, !dbg !53
  ret ptr %ret.ptr, !dbg !53
}

define ptr @process_ffi_manager_new(ptr %0, ptr %1) !dbg !54 {
entry:
  %pool_name = alloca ptr, align 8, !dbg !53
  store ptr %0, ptr %pool_name, align 8, !dbg !53
  %config = alloca ptr, align 8, !dbg !53
  store ptr %1, ptr %config, align 8, !dbg !53
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !55
  %call = call i64 @List.new(), !dbg !55
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !55
  store i64 %call, ptr %field, align 8, !dbg !55
  %call1 = call i64 @List.new(), !dbg !55
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !55
  store i64 %call1, ptr %field2, align 8, !dbg !55
  %call3 = call i64 @List.new(), !dbg !55
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !55
  store i64 %call3, ptr %field4, align 8, !dbg !55
  %call5 = call i64 @List.new(), !dbg !55
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !55
  store i64 %call5, ptr %field6, align 8, !dbg !55
  %call7 = call i64 @List.new(), !dbg !55
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !55
  store i64 %call7, ptr %field8, align 8, !dbg !55
  %call9 = call i64 @List.new(), !dbg !55
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !55
  store i64 %call9, ptr %field10, align 8, !dbg !55
  %call11 = call i64 @List.new(), !dbg !55
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !55
  store i64 %call11, ptr %field12, align 8, !dbg !55
  %call13 = call i64 @worker_spawner_default(), !dbg !55
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !55
  store i64 %call13, ptr %field14, align 8, !dbg !55
  %config15 = load ptr, ptr %config, align 8, !dbg !55
  %v.i64 = ptrtoint ptr %config15 to i64, !dbg !55
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !55
  store i64 %v.i64, ptr %field16, align 8, !dbg !55
  %call17 = call i64 @List.new(), !dbg !55
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !55
  store i64 %call17, ptr %field18, align 8, !dbg !55
  %call19 = call i64 @List.new(), !dbg !55
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !55
  store i64 %call19, ptr %field20, align 8, !dbg !55
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !55
  store i64 0, ptr %field21, align 8, !dbg !55
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !55
  store i64 0, ptr %field22, align 8, !dbg !55
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !55
  store i64 0, ptr %field23, align 8, !dbg !55
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 14, !dbg !55
  store i64 0, ptr %field24, align 8, !dbg !55
  %pool_name25 = load ptr, ptr %pool_name, align 8, !dbg !55
  %v.i6426 = ptrtoint ptr %pool_name25 to i64, !dbg !55
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 15, !dbg !55
  store i64 %v.i6426, ptr %field27, align 8, !dbg !55
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 16, !dbg !55
  store i64 0, ptr %field28, align 8, !dbg !55
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !55
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !55
  ret ptr %ret.ptr, !dbg !55
}

declare i64 @worker_spawner_default()

define i1 @process_ffi_set_spawner(ptr %0, i64 %1) !dbg !56 {
entry:
  %mgr = alloca ptr, align 8, !dbg !55
  store ptr %0, ptr %mgr, align 8, !dbg !55
  %spawner = alloca i64, align 8, !dbg !55
  store i64 %1, ptr %spawner, align 8, !dbg !55
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !55
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !55
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !55
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !55
  %is_initialized = load i64, ptr %field, align 8, !dbg !55
  %cond = trunc i64 %is_initialized to i1, !dbg !55
  br i1 %cond, label %then, label %else, !dbg !55

then:                                             ; preds = %entry
  ret i1 false, !dbg !61

else:                                             ; preds = %entry
  br label %merge, !dbg !61

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !62
  store i64 0, ptr %i, align 8, !dbg !62
    #dbg_declare(ptr %i, !58, !DIExpression(), !63)
  br label %while.cond, !dbg !64

while.cond:                                       ; preds = %merge18, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !64
  %mgr3 = load ptr, ptr %mgr, align 8, !dbg !64
  %v.i644 = ptrtoint ptr %mgr3 to i64, !dbg !64
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !64
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 6, !dbg !64
  %worker_handles = load i64, ptr %field6, align 8, !dbg !64
  %call = call i64 @List.len(i64 %worker_handles), !dbg !64
  %lt = icmp slt i64 %i2, %call, !dbg !64
  %lt.i64 = zext i1 %lt to i64, !dbg !64
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !64
  br i1 %cond7, label %while.body, label %while.end, !dbg !64

while.body:                                       ; preds = %while.cond
  %mgr8 = load ptr, ptr %mgr, align 8, !dbg !65
  %v.i649 = ptrtoint ptr %mgr8 to i64, !dbg !65
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !65
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 6, !dbg !65
  %worker_handles12 = load i64, ptr %field11, align 8, !dbg !65
  %i13 = load i64, ptr %i, align 8, !dbg !65
  %idx = call i64 @List.__index(i64 %worker_handles12, i64 %i13), !dbg !65
  %h = alloca i64, align 8, !dbg !65
  store i64 %idx, ptr %h, align 8, !dbg !65
    #dbg_declare(ptr %h, !60, !DIExpression(), !66)
  %call14 = call i64 @worker_handle_is_zero(i64 %idx), !dbg !65
  %not.cmp = icmp eq i64 %call14, 0, !dbg !65
  %not = zext i1 %not.cmp to i64, !dbg !65
  %cond15 = trunc i64 %not to i1, !dbg !65
  br i1 %cond15, label %then16, label %else17, !dbg !65

while.end:                                        ; preds = %while.cond
  %spawner20 = load i64, ptr %spawner, align 8, !dbg !67
  %mgr21 = load ptr, ptr %mgr, align 8, !dbg !67
  %v.i6422 = ptrtoint ptr %mgr21 to i64, !dbg !67
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !67
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 7, !dbg !67
  store i64 %spawner20, ptr %field24, align 8, !dbg !67
  ret i1 true, !dbg !68

then16:                                           ; preds = %while.body
  ret i1 false, !dbg !69

else17:                                           ; preds = %while.body
  br label %merge18, !dbg !69

merge18:                                          ; preds = %else17
  %i19 = load i64, ptr %i, align 8, !dbg !70
  %add = add i64 %i19, 1, !dbg !70
  store i64 %add, ptr %i, align 8, !dbg !70
  br label %while.cond, !dbg !70
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @worker_handle_is_zero(i64)

define i64 @process_ffi_spawner_kind(ptr %0) !dbg !71 {
entry:
  %mgr = alloca ptr, align 8, !dbg !68
  store ptr %0, ptr %mgr, align 8, !dbg !68
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !72
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !72
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !72
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !72
  %spawner = load i64, ptr %field, align 8, !dbg !72
  %call = call i64 @worker_spawner_kind(i64 %spawner), !dbg !72
  ret i64 %call, !dbg !72
}

declare i64 @worker_spawner_kind(i64)

define i1 @process_ffi_init_pool(ptr %0) !dbg !73 {
entry:
  %mgr = alloca ptr, align 8, !dbg !72
  store ptr %0, ptr %mgr, align 8, !dbg !72
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !72
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !72
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !72
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !72
  %is_initialized = load i64, ptr %field, align 8, !dbg !72
  %cond = trunc i64 %is_initialized to i1, !dbg !72
  br i1 %cond, label %then, label %else, !dbg !72

then:                                             ; preds = %entry
  ret i1 false, !dbg !78

else:                                             ; preds = %entry
  br label %merge, !dbg !78

merge:                                            ; preds = %else
  %mgr2 = load ptr, ptr %mgr, align 8, !dbg !78
  %v.i643 = ptrtoint ptr %mgr2 to i64, !dbg !78
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !78
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 8, !dbg !78
  %config = load i64, ptr %field5, align 8, !dbg !78
  %s.ptr6 = inttoptr i64 %config to ptr, !dbg !78
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !78
  %pool_size = load i64, ptr %field7, align 8, !dbg !78
  %eq = icmp eq i64 %pool_size, 0, !dbg !78
  %eq.i64 = zext i1 %eq to i64, !dbg !78
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !78
  br i1 %cond8, label %then9, label %else10, !dbg !78

then9:                                            ; preds = %merge
  ret i1 false, !dbg !79

else10:                                           ; preds = %merge
  br label %merge11, !dbg !79

merge11:                                          ; preds = %else10
  %id = alloca i64, align 8, !dbg !80
  store i64 0, ptr %id, align 8, !dbg !80
    #dbg_declare(ptr %id, !75, !DIExpression(), !81)
  br label %while.cond, !dbg !82

while.cond:                                       ; preds = %while.body, %merge11
  %id12 = load i64, ptr %id, align 8, !dbg !82
  %mgr13 = load ptr, ptr %mgr, align 8, !dbg !82
  %v.i6414 = ptrtoint ptr %mgr13 to i64, !dbg !82
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !82
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 8, !dbg !82
  %config17 = load i64, ptr %field16, align 8, !dbg !82
  %s.ptr18 = inttoptr i64 %config17 to ptr, !dbg !82
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 0, !dbg !82
  %pool_size20 = load i64, ptr %field19, align 8, !dbg !82
  %lt = icmp slt i64 %id12, %pool_size20, !dbg !82
  %lt.i64 = zext i1 %lt to i64, !dbg !82
  %cond21 = trunc i64 %lt.i64 to i1, !dbg !82
  br i1 %cond21, label %while.body, label %while.end, !dbg !82

while.body:                                       ; preds = %while.cond
  %mgr22 = load ptr, ptr %mgr, align 8, !dbg !82
  %v.i6423 = ptrtoint ptr %mgr22 to i64, !dbg !82
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !82
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 0, !dbg !82
  %worker_ids = load i64, ptr %field25, align 8, !dbg !82
  %id26 = load i64, ptr %id, align 8, !dbg !82
  %call = call i64 @List.push(i64 %worker_ids, i64 %id26), !dbg !82
  %mgr27 = load ptr, ptr %mgr, align 8, !dbg !82
  %v.i6428 = ptrtoint ptr %mgr27 to i64, !dbg !82
  %s.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !82
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 1, !dbg !82
  %worker_states = load i64, ptr %field30, align 8, !dbg !82
  %call31 = call i64 @worker_state_code(ptr null), !dbg !82
  %call32 = call i64 @List.push(i64 %worker_states, i64 %call31), !dbg !82
  %mgr33 = load ptr, ptr %mgr, align 8, !dbg !82
  %v.i6434 = ptrtoint ptr %mgr33 to i64, !dbg !82
  %s.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !82
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 2, !dbg !82
  %worker_restart_counts = load i64, ptr %field36, align 8, !dbg !82
  %call37 = call i64 @List.push(i64 %worker_restart_counts, i64 0), !dbg !82
  %mgr38 = load ptr, ptr %mgr, align 8, !dbg !82
  %v.i6439 = ptrtoint ptr %mgr38 to i64, !dbg !82
  %s.ptr40 = inttoptr i64 %v.i6439 to ptr, !dbg !82
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 3, !dbg !82
  %worker_call_counts = load i64, ptr %field41, align 8, !dbg !82
  %call42 = call i64 @List.push(i64 %worker_call_counts, i64 0), !dbg !82
  %mgr43 = load ptr, ptr %mgr, align 8, !dbg !82
  %v.i6444 = ptrtoint ptr %mgr43 to i64, !dbg !82
  %s.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !82
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 4, !dbg !82
  %worker_last_exit_codes = load i64, ptr %field46, align 8, !dbg !82
  %call47 = call i64 @List.push(i64 %worker_last_exit_codes, i64 0), !dbg !82
  %mgr48 = load ptr, ptr %mgr, align 8, !dbg !82
  %v.i6449 = ptrtoint ptr %mgr48 to i64, !dbg !82
  %s.ptr50 = inttoptr i64 %v.i6449 to ptr, !dbg !82
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 5, !dbg !82
  %worker_last_signals = load i64, ptr %field51, align 8, !dbg !82
  %call52 = call i64 @List.push(i64 %worker_last_signals, i64 0), !dbg !82
  %mgr53 = load ptr, ptr %mgr, align 8, !dbg !82
  %v.i6454 = ptrtoint ptr %mgr53 to i64, !dbg !82
  %s.ptr55 = inttoptr i64 %v.i6454 to ptr, !dbg !82
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 6, !dbg !82
  %worker_handles = load i64, ptr %field56, align 8, !dbg !82
  %call57 = call i64 @worker_handle_zero(), !dbg !82
  %call58 = call i64 @List.push(i64 %worker_handles, i64 %call57), !dbg !82
  %id59 = load i64, ptr %id, align 8, !dbg !83
  %add = add i64 %id59, 1, !dbg !83
  store i64 %add, ptr %id, align 8, !dbg !83
  br label %while.cond, !dbg !83

while.end:                                        ; preds = %while.cond
  %mgr60 = load ptr, ptr %mgr, align 8, !dbg !84
  %v.i6461 = ptrtoint ptr %mgr60 to i64, !dbg !84
  %s.ptr62 = inttoptr i64 %v.i6461 to ptr, !dbg !84
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 14, !dbg !84
  store i64 1, ptr %field63, align 8, !dbg !84
  %mgr64 = load ptr, ptr %mgr, align 8, !dbg !84
  %v.i6465 = ptrtoint ptr %mgr64 to i64, !dbg !84
  %s.ptr66 = inttoptr i64 %v.i6465 to ptr, !dbg !84
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 8, !dbg !84
  %config68 = load i64, ptr %field67, align 8, !dbg !84
  %s.ptr69 = inttoptr i64 %config68 to ptr, !dbg !84
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 10, !dbg !84
  %worker_binary_path = load i64, ptr %field70, align 8, !dbg !84
  %streq = call i64 @str_eq(i64 %worker_binary_path, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !84
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !84
  %strne = zext i1 %strne.cmp to i64, !dbg !84
  %cond71 = trunc i64 %strne to i1, !dbg !84
  br i1 %cond71, label %then72, label %else73, !dbg !84

then72:                                           ; preds = %while.end
  %spawn_id = alloca i64, align 8, !dbg !85
  store i64 0, ptr %spawn_id, align 8, !dbg !85
    #dbg_declare(ptr %spawn_id, !76, !DIExpression(), !86)
  br label %while.cond75, !dbg !87

else73:                                           ; preds = %while.end
  br label %merge74, !dbg !88

merge74:                                          ; preds = %else73, %while.end77
  %ifval = phi i64 [ 0, %while.end77 ], [ 0, %else73 ], !dbg !88
  ret i1 true, !dbg !89

while.cond75:                                     ; preds = %merge97, %then72
  %spawn_id78 = load i64, ptr %spawn_id, align 8, !dbg !87
  %mgr79 = load ptr, ptr %mgr, align 8, !dbg !87
  %v.i6480 = ptrtoint ptr %mgr79 to i64, !dbg !87
  %s.ptr81 = inttoptr i64 %v.i6480 to ptr, !dbg !87
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 8, !dbg !87
  %config83 = load i64, ptr %field82, align 8, !dbg !87
  %s.ptr84 = inttoptr i64 %config83 to ptr, !dbg !87
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr84, i32 0, i32 0, !dbg !87
  %pool_size86 = load i64, ptr %field85, align 8, !dbg !87
  %lt87 = icmp slt i64 %spawn_id78, %pool_size86, !dbg !87
  %lt.i6488 = zext i1 %lt87 to i64, !dbg !87
  %cond89 = trunc i64 %lt.i6488 to i1, !dbg !87
  br i1 %cond89, label %while.body76, label %while.end77, !dbg !87

while.body76:                                     ; preds = %while.cond75
  %mgr90 = load ptr, ptr %mgr, align 8, !dbg !90
  %v.i6491 = ptrtoint ptr %mgr90 to i64, !dbg !90
  %spawn_id92 = load i64, ptr %spawn_id, align 8, !dbg !90
  %call93 = call i64 @process_ffi_spawn_worker(i64 %v.i6491, i64 %spawn_id92), !dbg !90
  %ok = alloca i64, align 8, !dbg !90
  store i64 %call93, ptr %ok, align 8, !dbg !90
    #dbg_declare(ptr %ok, !77, !DIExpression(), !91)
  %not.cmp = icmp eq i64 %call93, 0, !dbg !90
  %not = zext i1 %not.cmp to i64, !dbg !90
  %cond94 = trunc i64 %not to i1, !dbg !90
  br i1 %cond94, label %then95, label %else96, !dbg !90

while.end77:                                      ; preds = %while.cond75
  br label %merge74, !dbg !88

then95:                                           ; preds = %while.body76
  %mgr98 = load ptr, ptr %mgr, align 8, !dbg !90
  %v.i6499 = ptrtoint ptr %mgr98 to i64, !dbg !90
  %call100 = call i64 @process_ffi_destroy_pool(i64 %v.i6499), !dbg !90
  ret i1 false, !dbg !92

else96:                                           ; preds = %while.body76
  br label %merge97, !dbg !92

merge97:                                          ; preds = %else96
  %spawn_id101 = load i64, ptr %spawn_id, align 8, !dbg !88
  %add102 = add i64 %spawn_id101, 1, !dbg !88
  store i64 %add102, ptr %spawn_id, align 8, !dbg !88
  br label %while.cond75, !dbg !88
}

declare i64 @List.push(i64, i64)

declare i64 @worker_handle_zero()

declare i64 @str_eq(ptr, ptr)

declare i64 @process_ffi_spawn_worker(i64, i64)

declare i64 @process_ffi_destroy_pool(i64)

define i64 @process_ffi_find_idle_worker(ptr %0) !dbg !93 {
entry:
  %mgr = alloca ptr, align 8, !dbg !89
  store ptr %0, ptr %mgr, align 8, !dbg !89
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !94
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !94
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !94
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !94
  %worker_ids = load i64, ptr %field, align 8, !dbg !94
  %call = call i64 @List.len(i64 %worker_ids), !dbg !94
  %i = alloca i64, align 8, !dbg !94
  store i64 0, ptr %i, align 8, !dbg !94
  br label %for.cond, !dbg !94

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !94
  %cmp = icmp slt i64 %i2, %call, !dbg !94
  br i1 %cmp, label %for.body, label %for.end, !dbg !94

for.body:                                         ; preds = %for.cond
  %mgr3 = load ptr, ptr %mgr, align 8, !dbg !94
  %v.i644 = ptrtoint ptr %mgr3 to i64, !dbg !94
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !94
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !94
  %worker_states = load i64, ptr %field6, align 8, !dbg !94
  %i7 = load i64, ptr %i, align 8, !dbg !94
  %idx = call i64 @List.__index(i64 %worker_states, i64 %i7), !dbg !94
  %call8 = call i64 @worker_state_code(ptr null), !dbg !94
  %eq = icmp eq i64 %idx, %call8, !dbg !94
  %eq.i64 = zext i1 %eq to i64, !dbg !94
  %cond = trunc i64 %eq.i64 to i1, !dbg !94
  br i1 %cond, label %then, label %else, !dbg !94

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !95
  %i.next = add i64 %i.cur, 1, !dbg !95
  store i64 %i.next, ptr %i, align 8, !dbg !95
  br label %for.cond, !dbg !95

for.end:                                          ; preds = %for.cond
  %mgr16 = load ptr, ptr %mgr, align 8, !dbg !96
  %v.i6417 = ptrtoint ptr %mgr16 to i64, !dbg !96
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !96
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 8, !dbg !96
  %config = load i64, ptr %field19, align 8, !dbg !96
  %s.ptr20 = inttoptr i64 %config to ptr, !dbg !96
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 0, !dbg !96
  %pool_size = load i64, ptr %field21, align 8, !dbg !96
  ret i64 %pool_size, !dbg !96

then:                                             ; preds = %for.body
  %mgr9 = load ptr, ptr %mgr, align 8, !dbg !95
  %v.i6410 = ptrtoint ptr %mgr9 to i64, !dbg !95
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !95
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !95
  %worker_ids13 = load i64, ptr %field12, align 8, !dbg !95
  %i14 = load i64, ptr %i, align 8, !dbg !95
  %idx15 = call i64 @List.__index(i64 %worker_ids13, i64 %i14), !dbg !95
  ret i64 %idx15, !dbg !95

else:                                             ; preds = %for.body
  br label %merge, !dbg !95

merge:                                            ; preds = %else
  br label %for.inc, !dbg !95
}

define i1 @process_ffi_mark_busy(ptr %0, i64 %1) !dbg !97 {
entry:
  %mgr = alloca ptr, align 8, !dbg !96
  store ptr %0, ptr %mgr, align 8, !dbg !96
  %worker_id = alloca i64, align 8, !dbg !96
  store i64 %1, ptr %worker_id, align 8, !dbg !96
  %ids = alloca i64, align 8, !dbg !109
  %call = call i64 @List.new(), !dbg !109
  store i64 %call, ptr %ids, align 8, !dbg !109
    #dbg_declare(ptr %ids, !99, !DIExpression(), !110)
  %states = alloca i64, align 8, !dbg !111
  %call1 = call i64 @List.new(), !dbg !111
  store i64 %call1, ptr %states, align 8, !dbg !111
    #dbg_declare(ptr %states, !100, !DIExpression(), !112)
  %restarts = alloca i64, align 8, !dbg !113
  %call2 = call i64 @List.new(), !dbg !113
  store i64 %call2, ptr %restarts, align 8, !dbg !113
    #dbg_declare(ptr %restarts, !101, !DIExpression(), !114)
  %calls = alloca i64, align 8, !dbg !115
  %call3 = call i64 @List.new(), !dbg !115
  store i64 %call3, ptr %calls, align 8, !dbg !115
    #dbg_declare(ptr %calls, !102, !DIExpression(), !116)
  %exits = alloca i64, align 8, !dbg !117
  %call4 = call i64 @List.new(), !dbg !117
  store i64 %call4, ptr %exits, align 8, !dbg !117
    #dbg_declare(ptr %exits, !103, !DIExpression(), !118)
  %signals = alloca i64, align 8, !dbg !119
  %call5 = call i64 @List.new(), !dbg !119
  store i64 %call5, ptr %signals, align 8, !dbg !119
    #dbg_declare(ptr %signals, !104, !DIExpression(), !120)
  %found = alloca i64, align 8, !dbg !121
  store i64 0, ptr %found, align 8, !dbg !121
    #dbg_declare(ptr %found, !105, !DIExpression(), !122)
  %call6 = call i64 @worker_state_code(ptr null), !dbg !123
  %idle_code = alloca i64, align 8, !dbg !123
  store i64 %call6, ptr %idle_code, align 8, !dbg !123
    #dbg_declare(ptr %idle_code, !106, !DIExpression(), !124)
  %call7 = call i64 @worker_state_code(ptr inttoptr (i64 1 to ptr)), !dbg !125
  %busy_code = alloca i64, align 8, !dbg !125
  store i64 %call7, ptr %busy_code, align 8, !dbg !125
    #dbg_declare(ptr %busy_code, !107, !DIExpression(), !126)
  %mgr8 = load ptr, ptr %mgr, align 8, !dbg !127
  %v.i64 = ptrtoint ptr %mgr8 to i64, !dbg !127
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !127
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !127
  %worker_ids = load i64, ptr %field, align 8, !dbg !127
  %call9 = call i64 @List.len(i64 %worker_ids), !dbg !127
  %i = alloca i64, align 8, !dbg !127
  store i64 0, ptr %i, align 8, !dbg !127
  br label %for.cond, !dbg !127

for.cond:                                         ; preds = %for.inc, %entry
  %i10 = load i64, ptr %i, align 8, !dbg !127
  %cmp = icmp slt i64 %i10, %call9, !dbg !127
  br i1 %cmp, label %for.body, label %for.end, !dbg !127

for.body:                                         ; preds = %for.cond
  %mgr11 = load ptr, ptr %mgr, align 8, !dbg !128
  %v.i6412 = ptrtoint ptr %mgr11 to i64, !dbg !128
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !128
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 0, !dbg !128
  %worker_ids15 = load i64, ptr %field14, align 8, !dbg !128
  %i16 = load i64, ptr %i, align 8, !dbg !128
  %idx = call i64 @List.__index(i64 %worker_ids15, i64 %i16), !dbg !128
  %id = alloca i64, align 8, !dbg !128
  store i64 %idx, ptr %id, align 8, !dbg !128
    #dbg_declare(ptr %id, !108, !DIExpression(), !129)
  %ids17 = load i64, ptr %ids, align 8, !dbg !128
  %call18 = call i64 @List.push(i64 %ids17, i64 %idx), !dbg !128
  %restarts19 = load i64, ptr %restarts, align 8, !dbg !128
  %mgr20 = load ptr, ptr %mgr, align 8, !dbg !128
  %v.i6421 = ptrtoint ptr %mgr20 to i64, !dbg !128
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !128
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 2, !dbg !128
  %worker_restart_counts = load i64, ptr %field23, align 8, !dbg !128
  %i24 = load i64, ptr %i, align 8, !dbg !128
  %idx25 = call i64 @List.__index(i64 %worker_restart_counts, i64 %i24), !dbg !128
  %call26 = call i64 @List.push(i64 %restarts19, i64 %idx25), !dbg !128
  %exits27 = load i64, ptr %exits, align 8, !dbg !128
  %mgr28 = load ptr, ptr %mgr, align 8, !dbg !128
  %v.i6429 = ptrtoint ptr %mgr28 to i64, !dbg !128
  %s.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !128
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 4, !dbg !128
  %worker_last_exit_codes = load i64, ptr %field31, align 8, !dbg !128
  %i32 = load i64, ptr %i, align 8, !dbg !128
  %idx33 = call i64 @List.__index(i64 %worker_last_exit_codes, i64 %i32), !dbg !128
  %call34 = call i64 @List.push(i64 %exits27, i64 %idx33), !dbg !128
  %signals35 = load i64, ptr %signals, align 8, !dbg !128
  %mgr36 = load ptr, ptr %mgr, align 8, !dbg !128
  %v.i6437 = ptrtoint ptr %mgr36 to i64, !dbg !128
  %s.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !128
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 5, !dbg !128
  %worker_last_signals = load i64, ptr %field39, align 8, !dbg !128
  %i40 = load i64, ptr %i, align 8, !dbg !128
  %idx41 = call i64 @List.__index(i64 %worker_last_signals, i64 %i40), !dbg !128
  %call42 = call i64 @List.push(i64 %signals35, i64 %idx41), !dbg !128
  %worker_id43 = load i64, ptr %worker_id, align 8, !dbg !128
  %eq = icmp eq i64 %idx, %worker_id43, !dbg !128
  %eq.i64 = zext i1 %eq to i64, !dbg !128
  %and.l = trunc i64 %eq.i64 to i1, !dbg !128
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !128

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !130
  %i.next = add i64 %i.cur, 1, !dbg !130
  store i64 %i.next, ptr %i, align 8, !dbg !130
  br label %for.cond, !dbg !130

for.end:                                          ; preds = %for.cond
  %ids80 = load i64, ptr %ids, align 8, !dbg !131
  %mgr81 = load ptr, ptr %mgr, align 8, !dbg !131
  %v.i6482 = ptrtoint ptr %mgr81 to i64, !dbg !131
  %s.ptr83 = inttoptr i64 %v.i6482 to ptr, !dbg !131
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr83, i32 0, i32 0, !dbg !131
  store i64 %ids80, ptr %field84, align 8, !dbg !131
  %states85 = load i64, ptr %states, align 8, !dbg !132
  %mgr86 = load ptr, ptr %mgr, align 8, !dbg !132
  %v.i6487 = ptrtoint ptr %mgr86 to i64, !dbg !132
  %s.ptr88 = inttoptr i64 %v.i6487 to ptr, !dbg !132
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr88, i32 0, i32 1, !dbg !132
  store i64 %states85, ptr %field89, align 8, !dbg !132
  %restarts90 = load i64, ptr %restarts, align 8, !dbg !133
  %mgr91 = load ptr, ptr %mgr, align 8, !dbg !133
  %v.i6492 = ptrtoint ptr %mgr91 to i64, !dbg !133
  %s.ptr93 = inttoptr i64 %v.i6492 to ptr, !dbg !133
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr93, i32 0, i32 2, !dbg !133
  store i64 %restarts90, ptr %field94, align 8, !dbg !133
  %calls95 = load i64, ptr %calls, align 8, !dbg !134
  %mgr96 = load ptr, ptr %mgr, align 8, !dbg !134
  %v.i6497 = ptrtoint ptr %mgr96 to i64, !dbg !134
  %s.ptr98 = inttoptr i64 %v.i6497 to ptr, !dbg !134
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr98, i32 0, i32 3, !dbg !134
  store i64 %calls95, ptr %field99, align 8, !dbg !134
  %exits100 = load i64, ptr %exits, align 8, !dbg !135
  %mgr101 = load ptr, ptr %mgr, align 8, !dbg !135
  %v.i64102 = ptrtoint ptr %mgr101 to i64, !dbg !135
  %s.ptr103 = inttoptr i64 %v.i64102 to ptr, !dbg !135
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr103, i32 0, i32 4, !dbg !135
  store i64 %exits100, ptr %field104, align 8, !dbg !135
  %signals105 = load i64, ptr %signals, align 8, !dbg !136
  %mgr106 = load ptr, ptr %mgr, align 8, !dbg !136
  %v.i64107 = ptrtoint ptr %mgr106 to i64, !dbg !136
  %s.ptr108 = inttoptr i64 %v.i64107 to ptr, !dbg !136
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr108, i32 0, i32 5, !dbg !136
  store i64 %signals105, ptr %field109, align 8, !dbg !136
  %found110 = load i64, ptr %found, align 8, !dbg !137
  %r.i1 = trunc i64 %found110 to i1, !dbg !137
  ret i1 %r.i1, !dbg !137

and.rhs:                                          ; preds = %for.body
  %mgr44 = load ptr, ptr %mgr, align 8, !dbg !128
  %v.i6445 = ptrtoint ptr %mgr44 to i64, !dbg !128
  %s.ptr46 = inttoptr i64 %v.i6445 to ptr, !dbg !128
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 1, !dbg !128
  %worker_states = load i64, ptr %field47, align 8, !dbg !128
  %i48 = load i64, ptr %i, align 8, !dbg !128
  %idx49 = call i64 @List.__index(i64 %worker_states, i64 %i48), !dbg !128
  %eq50 = icmp eq i64 %idx49, %call6, !dbg !128
  %eq.i6451 = zext i1 %eq50 to i64, !dbg !128
  %and.r = trunc i64 %eq.i6451 to i1, !dbg !128
  br label %and.merge, !dbg !128

and.merge:                                        ; preds = %and.rhs, %for.body
  %and = phi i64 [ 0, %for.body ], [ %eq.i6451, %and.rhs ], !dbg !128
  %cond = trunc i64 %and to i1, !dbg !128
  br i1 %cond, label %then, label %else, !dbg !128

then:                                             ; preds = %and.merge
  %states52 = load i64, ptr %states, align 8, !dbg !128
  %call53 = call i64 @List.push(i64 %states52, i64 %call7), !dbg !128
  %calls54 = load i64, ptr %calls, align 8, !dbg !128
  %mgr55 = load ptr, ptr %mgr, align 8, !dbg !128
  %v.i6456 = ptrtoint ptr %mgr55 to i64, !dbg !128
  %s.ptr57 = inttoptr i64 %v.i6456 to ptr, !dbg !128
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 3, !dbg !128
  %worker_call_counts = load i64, ptr %field58, align 8, !dbg !128
  %i59 = load i64, ptr %i, align 8, !dbg !128
  %idx60 = call i64 @List.__index(i64 %worker_call_counts, i64 %i59), !dbg !128
  %add = add i64 %idx60, 1, !dbg !128
  %call61 = call i64 @List.push(i64 %calls54, i64 %add), !dbg !128
  store i64 1, ptr %found, align 8, !dbg !130
  br label %merge, !dbg !130

else:                                             ; preds = %and.merge
  %states62 = load i64, ptr %states, align 8, !dbg !130
  %mgr63 = load ptr, ptr %mgr, align 8, !dbg !130
  %v.i6464 = ptrtoint ptr %mgr63 to i64, !dbg !130
  %s.ptr65 = inttoptr i64 %v.i6464 to ptr, !dbg !130
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 1, !dbg !130
  %worker_states67 = load i64, ptr %field66, align 8, !dbg !130
  %i68 = load i64, ptr %i, align 8, !dbg !130
  %idx69 = call i64 @List.__index(i64 %worker_states67, i64 %i68), !dbg !130
  %call70 = call i64 @List.push(i64 %states62, i64 %idx69), !dbg !130
  %calls71 = load i64, ptr %calls, align 8, !dbg !130
  %mgr72 = load ptr, ptr %mgr, align 8, !dbg !130
  %v.i6473 = ptrtoint ptr %mgr72 to i64, !dbg !130
  %s.ptr74 = inttoptr i64 %v.i6473 to ptr, !dbg !130
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 3, !dbg !130
  %worker_call_counts76 = load i64, ptr %field75, align 8, !dbg !130
  %i77 = load i64, ptr %i, align 8, !dbg !130
  %idx78 = call i64 @List.__index(i64 %worker_call_counts76, i64 %i77), !dbg !130
  %call79 = call i64 @List.push(i64 %calls71, i64 %idx78), !dbg !130
  br label %merge, !dbg !130

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ %call79, %else ], !dbg !130
  br label %for.inc, !dbg !130
}

define i1 @process_ffi_mark_idle(ptr %0, i64 %1) !dbg !138 {
entry:
  %mgr = alloca ptr, align 8, !dbg !137
  store ptr %0, ptr %mgr, align 8, !dbg !137
  %worker_id = alloca i64, align 8, !dbg !137
  store i64 %1, ptr %worker_id, align 8, !dbg !137
  %ids = alloca i64, align 8, !dbg !150
  %call = call i64 @List.new(), !dbg !150
  store i64 %call, ptr %ids, align 8, !dbg !150
    #dbg_declare(ptr %ids, !140, !DIExpression(), !151)
  %states = alloca i64, align 8, !dbg !152
  %call1 = call i64 @List.new(), !dbg !152
  store i64 %call1, ptr %states, align 8, !dbg !152
    #dbg_declare(ptr %states, !141, !DIExpression(), !153)
  %restarts = alloca i64, align 8, !dbg !154
  %call2 = call i64 @List.new(), !dbg !154
  store i64 %call2, ptr %restarts, align 8, !dbg !154
    #dbg_declare(ptr %restarts, !142, !DIExpression(), !155)
  %calls = alloca i64, align 8, !dbg !156
  %call3 = call i64 @List.new(), !dbg !156
  store i64 %call3, ptr %calls, align 8, !dbg !156
    #dbg_declare(ptr %calls, !143, !DIExpression(), !157)
  %exits = alloca i64, align 8, !dbg !158
  %call4 = call i64 @List.new(), !dbg !158
  store i64 %call4, ptr %exits, align 8, !dbg !158
    #dbg_declare(ptr %exits, !144, !DIExpression(), !159)
  %signals = alloca i64, align 8, !dbg !160
  %call5 = call i64 @List.new(), !dbg !160
  store i64 %call5, ptr %signals, align 8, !dbg !160
    #dbg_declare(ptr %signals, !145, !DIExpression(), !161)
  %found = alloca i64, align 8, !dbg !162
  store i64 0, ptr %found, align 8, !dbg !162
    #dbg_declare(ptr %found, !146, !DIExpression(), !163)
  %call6 = call i64 @worker_state_code(ptr null), !dbg !164
  %idle_code = alloca i64, align 8, !dbg !164
  store i64 %call6, ptr %idle_code, align 8, !dbg !164
    #dbg_declare(ptr %idle_code, !147, !DIExpression(), !165)
  %call7 = call i64 @worker_state_code(ptr inttoptr (i64 1 to ptr)), !dbg !166
  %busy_code = alloca i64, align 8, !dbg !166
  store i64 %call7, ptr %busy_code, align 8, !dbg !166
    #dbg_declare(ptr %busy_code, !148, !DIExpression(), !167)
  %mgr8 = load ptr, ptr %mgr, align 8, !dbg !168
  %v.i64 = ptrtoint ptr %mgr8 to i64, !dbg !168
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !168
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !168
  %worker_ids = load i64, ptr %field, align 8, !dbg !168
  %call9 = call i64 @List.len(i64 %worker_ids), !dbg !168
  %i = alloca i64, align 8, !dbg !168
  store i64 0, ptr %i, align 8, !dbg !168
  br label %for.cond, !dbg !168

for.cond:                                         ; preds = %for.inc, %entry
  %i10 = load i64, ptr %i, align 8, !dbg !168
  %cmp = icmp slt i64 %i10, %call9, !dbg !168
  br i1 %cmp, label %for.body, label %for.end, !dbg !168

for.body:                                         ; preds = %for.cond
  %mgr11 = load ptr, ptr %mgr, align 8, !dbg !169
  %v.i6412 = ptrtoint ptr %mgr11 to i64, !dbg !169
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !169
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 0, !dbg !169
  %worker_ids15 = load i64, ptr %field14, align 8, !dbg !169
  %i16 = load i64, ptr %i, align 8, !dbg !169
  %idx = call i64 @List.__index(i64 %worker_ids15, i64 %i16), !dbg !169
  %id = alloca i64, align 8, !dbg !169
  store i64 %idx, ptr %id, align 8, !dbg !169
    #dbg_declare(ptr %id, !149, !DIExpression(), !170)
  %ids17 = load i64, ptr %ids, align 8, !dbg !169
  %call18 = call i64 @List.push(i64 %ids17, i64 %idx), !dbg !169
  %restarts19 = load i64, ptr %restarts, align 8, !dbg !169
  %mgr20 = load ptr, ptr %mgr, align 8, !dbg !169
  %v.i6421 = ptrtoint ptr %mgr20 to i64, !dbg !169
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !169
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 2, !dbg !169
  %worker_restart_counts = load i64, ptr %field23, align 8, !dbg !169
  %i24 = load i64, ptr %i, align 8, !dbg !169
  %idx25 = call i64 @List.__index(i64 %worker_restart_counts, i64 %i24), !dbg !169
  %call26 = call i64 @List.push(i64 %restarts19, i64 %idx25), !dbg !169
  %calls27 = load i64, ptr %calls, align 8, !dbg !169
  %mgr28 = load ptr, ptr %mgr, align 8, !dbg !169
  %v.i6429 = ptrtoint ptr %mgr28 to i64, !dbg !169
  %s.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !169
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 3, !dbg !169
  %worker_call_counts = load i64, ptr %field31, align 8, !dbg !169
  %i32 = load i64, ptr %i, align 8, !dbg !169
  %idx33 = call i64 @List.__index(i64 %worker_call_counts, i64 %i32), !dbg !169
  %call34 = call i64 @List.push(i64 %calls27, i64 %idx33), !dbg !169
  %exits35 = load i64, ptr %exits, align 8, !dbg !169
  %mgr36 = load ptr, ptr %mgr, align 8, !dbg !169
  %v.i6437 = ptrtoint ptr %mgr36 to i64, !dbg !169
  %s.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !169
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 4, !dbg !169
  %worker_last_exit_codes = load i64, ptr %field39, align 8, !dbg !169
  %i40 = load i64, ptr %i, align 8, !dbg !169
  %idx41 = call i64 @List.__index(i64 %worker_last_exit_codes, i64 %i40), !dbg !169
  %call42 = call i64 @List.push(i64 %exits35, i64 %idx41), !dbg !169
  %signals43 = load i64, ptr %signals, align 8, !dbg !169
  %mgr44 = load ptr, ptr %mgr, align 8, !dbg !169
  %v.i6445 = ptrtoint ptr %mgr44 to i64, !dbg !169
  %s.ptr46 = inttoptr i64 %v.i6445 to ptr, !dbg !169
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 5, !dbg !169
  %worker_last_signals = load i64, ptr %field47, align 8, !dbg !169
  %i48 = load i64, ptr %i, align 8, !dbg !169
  %idx49 = call i64 @List.__index(i64 %worker_last_signals, i64 %i48), !dbg !169
  %call50 = call i64 @List.push(i64 %signals43, i64 %idx49), !dbg !169
  %worker_id51 = load i64, ptr %worker_id, align 8, !dbg !169
  %eq = icmp eq i64 %idx, %worker_id51, !dbg !169
  %eq.i64 = zext i1 %eq to i64, !dbg !169
  %and.l = trunc i64 %eq.i64 to i1, !dbg !169
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !169

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !171
  %i.next = add i64 %i.cur, 1, !dbg !171
  store i64 %i.next, ptr %i, align 8, !dbg !171
  br label %for.cond, !dbg !171

for.end:                                          ; preds = %for.cond
  %ids71 = load i64, ptr %ids, align 8, !dbg !172
  %mgr72 = load ptr, ptr %mgr, align 8, !dbg !172
  %v.i6473 = ptrtoint ptr %mgr72 to i64, !dbg !172
  %s.ptr74 = inttoptr i64 %v.i6473 to ptr, !dbg !172
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 0, !dbg !172
  store i64 %ids71, ptr %field75, align 8, !dbg !172
  %states76 = load i64, ptr %states, align 8, !dbg !173
  %mgr77 = load ptr, ptr %mgr, align 8, !dbg !173
  %v.i6478 = ptrtoint ptr %mgr77 to i64, !dbg !173
  %s.ptr79 = inttoptr i64 %v.i6478 to ptr, !dbg !173
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr79, i32 0, i32 1, !dbg !173
  store i64 %states76, ptr %field80, align 8, !dbg !173
  %restarts81 = load i64, ptr %restarts, align 8, !dbg !174
  %mgr82 = load ptr, ptr %mgr, align 8, !dbg !174
  %v.i6483 = ptrtoint ptr %mgr82 to i64, !dbg !174
  %s.ptr84 = inttoptr i64 %v.i6483 to ptr, !dbg !174
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr84, i32 0, i32 2, !dbg !174
  store i64 %restarts81, ptr %field85, align 8, !dbg !174
  %calls86 = load i64, ptr %calls, align 8, !dbg !175
  %mgr87 = load ptr, ptr %mgr, align 8, !dbg !175
  %v.i6488 = ptrtoint ptr %mgr87 to i64, !dbg !175
  %s.ptr89 = inttoptr i64 %v.i6488 to ptr, !dbg !175
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr89, i32 0, i32 3, !dbg !175
  store i64 %calls86, ptr %field90, align 8, !dbg !175
  %exits91 = load i64, ptr %exits, align 8, !dbg !176
  %mgr92 = load ptr, ptr %mgr, align 8, !dbg !176
  %v.i6493 = ptrtoint ptr %mgr92 to i64, !dbg !176
  %s.ptr94 = inttoptr i64 %v.i6493 to ptr, !dbg !176
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr94, i32 0, i32 4, !dbg !176
  store i64 %exits91, ptr %field95, align 8, !dbg !176
  %signals96 = load i64, ptr %signals, align 8, !dbg !177
  %mgr97 = load ptr, ptr %mgr, align 8, !dbg !177
  %v.i6498 = ptrtoint ptr %mgr97 to i64, !dbg !177
  %s.ptr99 = inttoptr i64 %v.i6498 to ptr, !dbg !177
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr99, i32 0, i32 5, !dbg !177
  store i64 %signals96, ptr %field100, align 8, !dbg !177
  %found101 = load i64, ptr %found, align 8, !dbg !178
  %r.i1 = trunc i64 %found101 to i1, !dbg !178
  ret i1 %r.i1, !dbg !178

and.rhs:                                          ; preds = %for.body
  %mgr52 = load ptr, ptr %mgr, align 8, !dbg !169
  %v.i6453 = ptrtoint ptr %mgr52 to i64, !dbg !169
  %s.ptr54 = inttoptr i64 %v.i6453 to ptr, !dbg !169
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 1, !dbg !169
  %worker_states = load i64, ptr %field55, align 8, !dbg !169
  %i56 = load i64, ptr %i, align 8, !dbg !169
  %idx57 = call i64 @List.__index(i64 %worker_states, i64 %i56), !dbg !169
  %eq58 = icmp eq i64 %idx57, %call7, !dbg !169
  %eq.i6459 = zext i1 %eq58 to i64, !dbg !169
  %and.r = trunc i64 %eq.i6459 to i1, !dbg !169
  br label %and.merge, !dbg !169

and.merge:                                        ; preds = %and.rhs, %for.body
  %and = phi i64 [ 0, %for.body ], [ %eq.i6459, %and.rhs ], !dbg !169
  %cond = trunc i64 %and to i1, !dbg !169
  br i1 %cond, label %then, label %else, !dbg !169

then:                                             ; preds = %and.merge
  %states60 = load i64, ptr %states, align 8, !dbg !169
  %call61 = call i64 @List.push(i64 %states60, i64 %call6), !dbg !169
  store i64 1, ptr %found, align 8, !dbg !171
  br label %merge, !dbg !171

else:                                             ; preds = %and.merge
  %states62 = load i64, ptr %states, align 8, !dbg !171
  %mgr63 = load ptr, ptr %mgr, align 8, !dbg !171
  %v.i6464 = ptrtoint ptr %mgr63 to i64, !dbg !171
  %s.ptr65 = inttoptr i64 %v.i6464 to ptr, !dbg !171
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 1, !dbg !171
  %worker_states67 = load i64, ptr %field66, align 8, !dbg !171
  %i68 = load i64, ptr %i, align 8, !dbg !171
  %idx69 = call i64 @List.__index(i64 %worker_states67, i64 %i68), !dbg !171
  %call70 = call i64 @List.push(i64 %states62, i64 %idx69), !dbg !171
  br label %merge, !dbg !171

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ %call70, %else ], !dbg !171
  br label %for.inc, !dbg !171
}

define internal ptr @apply_worker_failure(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !179 {
entry:
  %mgr = alloca ptr, align 8, !dbg !178
  store ptr %0, ptr %mgr, align 8, !dbg !178
  %worker_id = alloca i64, align 8, !dbg !178
  store i64 %1, ptr %worker_id, align 8, !dbg !178
  %ok_state = alloca i64, align 8, !dbg !178
  store i64 %2, ptr %ok_state, align 8, !dbg !178
  %signal = alloca i64, align 8, !dbg !178
  store i64 %3, ptr %signal, align 8, !dbg !178
  %ids = alloca i64, align 8, !dbg !197
  %call = call i64 @List.new(), !dbg !197
  store i64 %call, ptr %ids, align 8, !dbg !197
    #dbg_declare(ptr %ids, !181, !DIExpression(), !198)
  %states = alloca i64, align 8, !dbg !199
  %call1 = call i64 @List.new(), !dbg !199
  store i64 %call1, ptr %states, align 8, !dbg !199
    #dbg_declare(ptr %states, !182, !DIExpression(), !200)
  %restarts = alloca i64, align 8, !dbg !201
  %call2 = call i64 @List.new(), !dbg !201
  store i64 %call2, ptr %restarts, align 8, !dbg !201
    #dbg_declare(ptr %restarts, !183, !DIExpression(), !202)
  %calls = alloca i64, align 8, !dbg !203
  %call3 = call i64 @List.new(), !dbg !203
  store i64 %call3, ptr %calls, align 8, !dbg !203
    #dbg_declare(ptr %calls, !184, !DIExpression(), !204)
  %exits = alloca i64, align 8, !dbg !205
  %call4 = call i64 @List.new(), !dbg !205
  store i64 %call4, ptr %exits, align 8, !dbg !205
    #dbg_declare(ptr %exits, !185, !DIExpression(), !206)
  %signals = alloca i64, align 8, !dbg !207
  %call5 = call i64 @List.new(), !dbg !207
  store i64 %call5, ptr %signals, align 8, !dbg !207
    #dbg_declare(ptr %signals, !186, !DIExpression(), !208)
  %exceeded = alloca i64, align 8, !dbg !209
  store i64 0, ptr %exceeded, align 8, !dbg !209
    #dbg_declare(ptr %exceeded, !187, !DIExpression(), !210)
  %rejected = alloca i64, align 8, !dbg !211
  store i64 0, ptr %rejected, align 8, !dbg !211
    #dbg_declare(ptr %rejected, !188, !DIExpression(), !212)
  %call6 = call i64 @worker_state_code(ptr inttoptr (i64 1 to ptr)), !dbg !213
  %busy_code = alloca i64, align 8, !dbg !213
  store i64 %call6, ptr %busy_code, align 8, !dbg !213
    #dbg_declare(ptr %busy_code, !189, !DIExpression(), !214)
  %call7 = call i64 @worker_state_code(ptr inttoptr (i64 2 to ptr)), !dbg !215
  %crashed_code = alloca i64, align 8, !dbg !215
  store i64 %call7, ptr %crashed_code, align 8, !dbg !215
    #dbg_declare(ptr %crashed_code, !190, !DIExpression(), !216)
  %call8 = call i64 @worker_state_code(ptr inttoptr (i64 4 to ptr)), !dbg !217
  %terminated_code = alloca i64, align 8, !dbg !217
  store i64 %call8, ptr %terminated_code, align 8, !dbg !217
    #dbg_declare(ptr %terminated_code, !191, !DIExpression(), !218)
  %ok_state9 = load i64, ptr %ok_state, align 8, !dbg !219
  %a.ptr = inttoptr i64 %ok_state9 to ptr, !dbg !219
  %call10 = call i64 @worker_state_code(ptr %a.ptr), !dbg !219
  %ok_code = alloca i64, align 8, !dbg !219
  store i64 %call10, ptr %ok_code, align 8, !dbg !219
    #dbg_declare(ptr %ok_code, !192, !DIExpression(), !220)
  %mgr11 = load ptr, ptr %mgr, align 8, !dbg !221
  %v.i64 = ptrtoint ptr %mgr11 to i64, !dbg !221
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !221
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !221
  %worker_ids = load i64, ptr %field, align 8, !dbg !221
  %call12 = call i64 @List.len(i64 %worker_ids), !dbg !221
  %i = alloca i64, align 8, !dbg !221
  store i64 0, ptr %i, align 8, !dbg !221
  br label %for.cond, !dbg !221

for.cond:                                         ; preds = %for.inc, %entry
  %i13 = load i64, ptr %i, align 8, !dbg !221
  %cmp = icmp slt i64 %i13, %call12, !dbg !221
  br i1 %cmp, label %for.body, label %for.end, !dbg !221

for.body:                                         ; preds = %for.cond
  %mgr14 = load ptr, ptr %mgr, align 8, !dbg !222
  %v.i6415 = ptrtoint ptr %mgr14 to i64, !dbg !222
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !222
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 0, !dbg !222
  %worker_ids18 = load i64, ptr %field17, align 8, !dbg !222
  %i19 = load i64, ptr %i, align 8, !dbg !222
  %idx = call i64 @List.__index(i64 %worker_ids18, i64 %i19), !dbg !222
  %id = alloca i64, align 8, !dbg !222
  store i64 %idx, ptr %id, align 8, !dbg !222
    #dbg_declare(ptr %id, !193, !DIExpression(), !223)
  %mgr20 = load ptr, ptr %mgr, align 8, !dbg !224
  %v.i6421 = ptrtoint ptr %mgr20 to i64, !dbg !224
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !224
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 1, !dbg !224
  %worker_states = load i64, ptr %field23, align 8, !dbg !224
  %i24 = load i64, ptr %i, align 8, !dbg !224
  %idx25 = call i64 @List.__index(i64 %worker_states, i64 %i24), !dbg !224
  %state = alloca i64, align 8, !dbg !224
  store i64 %idx25, ptr %state, align 8, !dbg !224
    #dbg_declare(ptr %state, !194, !DIExpression(), !225)
  %mgr26 = load ptr, ptr %mgr, align 8, !dbg !226
  %v.i6427 = ptrtoint ptr %mgr26 to i64, !dbg !226
  %s.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !226
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 2, !dbg !226
  %worker_restart_counts = load i64, ptr %field29, align 8, !dbg !226
  %i30 = load i64, ptr %i, align 8, !dbg !226
  %idx31 = call i64 @List.__index(i64 %worker_restart_counts, i64 %i30), !dbg !226
  %rc = alloca i64, align 8, !dbg !226
  store i64 %idx31, ptr %rc, align 8, !dbg !226
    #dbg_declare(ptr %rc, !195, !DIExpression(), !227)
  %ids32 = load i64, ptr %ids, align 8, !dbg !226
  %call33 = call i64 @List.push(i64 %ids32, i64 %idx), !dbg !226
  %calls34 = load i64, ptr %calls, align 8, !dbg !226
  %mgr35 = load ptr, ptr %mgr, align 8, !dbg !226
  %v.i6436 = ptrtoint ptr %mgr35 to i64, !dbg !226
  %s.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !226
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 3, !dbg !226
  %worker_call_counts = load i64, ptr %field38, align 8, !dbg !226
  %i39 = load i64, ptr %i, align 8, !dbg !226
  %idx40 = call i64 @List.__index(i64 %worker_call_counts, i64 %i39), !dbg !226
  %call41 = call i64 @List.push(i64 %calls34, i64 %idx40), !dbg !226
  %exits42 = load i64, ptr %exits, align 8, !dbg !226
  %mgr43 = load ptr, ptr %mgr, align 8, !dbg !226
  %v.i6444 = ptrtoint ptr %mgr43 to i64, !dbg !226
  %s.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !226
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 4, !dbg !226
  %worker_last_exit_codes = load i64, ptr %field46, align 8, !dbg !226
  %i47 = load i64, ptr %i, align 8, !dbg !226
  %idx48 = call i64 @List.__index(i64 %worker_last_exit_codes, i64 %i47), !dbg !226
  %call49 = call i64 @List.push(i64 %exits42, i64 %idx48), !dbg !226
  %worker_id50 = load i64, ptr %worker_id, align 8, !dbg !226
  %eq = icmp eq i64 %idx, %worker_id50, !dbg !226
  %eq.i64 = zext i1 %eq to i64, !dbg !226
  %cond = trunc i64 %eq.i64 to i1, !dbg !226
  br i1 %cond, label %then, label %else, !dbg !226

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !228
  %i.next = add i64 %i.cur, 1, !dbg !228
  store i64 %i.next, ptr %i, align 8, !dbg !228
  br label %for.cond, !dbg !228

for.end:                                          ; preds = %for.cond
  %rejected127 = load i64, ptr %rejected, align 8, !dbg !228
  %cond128 = trunc i64 %rejected127 to i1, !dbg !228
  br i1 %cond128, label %then129, label %else130, !dbg !228

then:                                             ; preds = %for.body
  %eq51 = icmp eq i64 %idx25, %call6, !dbg !226
  %eq.i6452 = zext i1 %eq51 to i64, !dbg !226
  %cond53 = trunc i64 %eq.i6452 to i1, !dbg !226
  br i1 %cond53, label %then54, label %else55, !dbg !226

else:                                             ; preds = %for.body
  %states113 = load i64, ptr %states, align 8, !dbg !228
  %call114 = call i64 @List.push(i64 %states113, i64 %idx25), !dbg !228
  %restarts115 = load i64, ptr %restarts, align 8, !dbg !228
  %call116 = call i64 @List.push(i64 %restarts115, i64 %idx31), !dbg !228
  %signals117 = load i64, ptr %signals, align 8, !dbg !228
  %mgr118 = load ptr, ptr %mgr, align 8, !dbg !228
  %v.i64119 = ptrtoint ptr %mgr118 to i64, !dbg !228
  %s.ptr120 = inttoptr i64 %v.i64119 to ptr, !dbg !228
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr120, i32 0, i32 5, !dbg !228
  %worker_last_signals122 = load i64, ptr %field121, align 8, !dbg !228
  %i123 = load i64, ptr %i, align 8, !dbg !228
  %idx124 = call i64 @List.__index(i64 %worker_last_signals122, i64 %i123), !dbg !228
  %call125 = call i64 @List.push(i64 %signals117, i64 %idx124), !dbg !228
  br label %merge, !dbg !228

merge:                                            ; preds = %else, %merge56
  %ifval126 = phi i64 [ %ifval112, %merge56 ], [ %call125, %else ], !dbg !228
  br label %for.inc, !dbg !228

then54:                                           ; preds = %then
  %add = add i64 %idx31, 1, !dbg !229
  %next_rc = alloca i64, align 8, !dbg !229
  store i64 %add, ptr %next_rc, align 8, !dbg !229
    #dbg_declare(ptr %next_rc, !196, !DIExpression(), !230)
  %mgr57 = load ptr, ptr %mgr, align 8, !dbg !229
  %v.i6458 = ptrtoint ptr %mgr57 to i64, !dbg !229
  %s.ptr59 = inttoptr i64 %v.i6458 to ptr, !dbg !229
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 8, !dbg !229
  %config = load i64, ptr %field60, align 8, !dbg !229
  %s.ptr61 = inttoptr i64 %config to ptr, !dbg !229
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 5, !dbg !229
  %restart_on_crash = load i64, ptr %field62, align 8, !dbg !229
  %cond63 = trunc i64 %restart_on_crash to i1, !dbg !229
  br i1 %cond63, label %then64, label %else65, !dbg !229

else55:                                           ; preds = %then
  %states100 = load i64, ptr %states, align 8, !dbg !231
  %call101 = call i64 @List.push(i64 %states100, i64 %idx25), !dbg !231
  %restarts102 = load i64, ptr %restarts, align 8, !dbg !231
  %call103 = call i64 @List.push(i64 %restarts102, i64 %idx31), !dbg !231
  %signals104 = load i64, ptr %signals, align 8, !dbg !231
  %mgr105 = load ptr, ptr %mgr, align 8, !dbg !231
  %v.i64106 = ptrtoint ptr %mgr105 to i64, !dbg !231
  %s.ptr107 = inttoptr i64 %v.i64106 to ptr, !dbg !231
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr107, i32 0, i32 5, !dbg !231
  %worker_last_signals = load i64, ptr %field108, align 8, !dbg !231
  %i109 = load i64, ptr %i, align 8, !dbg !231
  %idx110 = call i64 @List.__index(i64 %worker_last_signals, i64 %i109), !dbg !231
  %call111 = call i64 @List.push(i64 %signals104, i64 %idx110), !dbg !231
  store i64 1, ptr %rejected, align 8, !dbg !228
  br label %merge56, !dbg !228

merge56:                                          ; preds = %else55, %merge66
  %ifval112 = phi i64 [ %ifval99, %merge66 ], [ 1, %else55 ], !dbg !228
  br label %merge, !dbg !228

then64:                                           ; preds = %then54
  %mgr67 = load ptr, ptr %mgr, align 8, !dbg !229
  %v.i6468 = ptrtoint ptr %mgr67 to i64, !dbg !229
  %s.ptr69 = inttoptr i64 %v.i6468 to ptr, !dbg !229
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 8, !dbg !229
  %config71 = load i64, ptr %field70, align 8, !dbg !229
  %s.ptr72 = inttoptr i64 %config71 to ptr, !dbg !229
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 6, !dbg !229
  %max_restarts = load i64, ptr %field73, align 8, !dbg !229
  %gt = icmp sgt i64 %add, %max_restarts, !dbg !229
  %gt.i64 = zext i1 %gt to i64, !dbg !229
  %cond74 = trunc i64 %gt.i64 to i1, !dbg !229
  br i1 %cond74, label %then75, label %else76, !dbg !229

else65:                                           ; preds = %then54
  %states92 = load i64, ptr %states, align 8, !dbg !231
  %call93 = call i64 @List.push(i64 %states92, i64 %call7), !dbg !231
  %restarts94 = load i64, ptr %restarts, align 8, !dbg !231
  %call95 = call i64 @List.push(i64 %restarts94, i64 %idx31), !dbg !231
  %signals96 = load i64, ptr %signals, align 8, !dbg !231
  %signal97 = load i64, ptr %signal, align 8, !dbg !231
  %call98 = call i64 @List.push(i64 %signals96, i64 %signal97), !dbg !231
  br label %merge66, !dbg !231

merge66:                                          ; preds = %else65, %merge77
  %ifval99 = phi i64 [ %ifval, %merge77 ], [ %call98, %else65 ], !dbg !231
  br label %merge56, !dbg !231

then75:                                           ; preds = %then64
  %states78 = load i64, ptr %states, align 8, !dbg !229
  %call79 = call i64 @List.push(i64 %states78, i64 %call8), !dbg !229
  %restarts80 = load i64, ptr %restarts, align 8, !dbg !229
  %call81 = call i64 @List.push(i64 %restarts80, i64 %add), !dbg !229
  %signals82 = load i64, ptr %signals, align 8, !dbg !229
  %signal83 = load i64, ptr %signal, align 8, !dbg !229
  %call84 = call i64 @List.push(i64 %signals82, i64 %signal83), !dbg !229
  store i64 1, ptr %exceeded, align 8, !dbg !231
  br label %merge77, !dbg !231

else76:                                           ; preds = %then64
  %states85 = load i64, ptr %states, align 8, !dbg !231
  %call86 = call i64 @List.push(i64 %states85, i64 %call10), !dbg !231
  %restarts87 = load i64, ptr %restarts, align 8, !dbg !231
  %call88 = call i64 @List.push(i64 %restarts87, i64 %add), !dbg !231
  %signals89 = load i64, ptr %signals, align 8, !dbg !231
  %signal90 = load i64, ptr %signal, align 8, !dbg !231
  %call91 = call i64 @List.push(i64 %signals89, i64 %signal90), !dbg !231
  br label %merge77, !dbg !231

merge77:                                          ; preds = %else76, %then75
  %ifval = phi i64 [ 1, %then75 ], [ %call91, %else76 ], !dbg !231
  br label %merge66, !dbg !231

then129:                                          ; preds = %for.end
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !232
  %field132 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !232
  store i64 0, ptr %field132, align 8, !dbg !232
  %field133 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !232
  store i64 7, ptr %field133, align 8, !dbg !232
  %field134 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !232
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %field134, align 8, !dbg !232
  %worker_id135 = load i64, ptr %worker_id, align 8, !dbg !232
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !232
  store i64 %worker_id135, ptr %field136, align 8, !dbg !232
  %field137 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !232
  store i64 0, ptr %field137, align 8, !dbg !232
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !232
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !232
  ret ptr %ret.ptr, !dbg !232

else130:                                          ; preds = %for.end
  br label %merge131, !dbg !232

merge131:                                         ; preds = %else130
  %ids138 = load i64, ptr %ids, align 8, !dbg !233
  %mgr139 = load ptr, ptr %mgr, align 8, !dbg !233
  %v.i64140 = ptrtoint ptr %mgr139 to i64, !dbg !233
  %s.ptr141 = inttoptr i64 %v.i64140 to ptr, !dbg !233
  %field142 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr141, i32 0, i32 0, !dbg !233
  store i64 %ids138, ptr %field142, align 8, !dbg !233
  %states143 = load i64, ptr %states, align 8, !dbg !234
  %mgr144 = load ptr, ptr %mgr, align 8, !dbg !234
  %v.i64145 = ptrtoint ptr %mgr144 to i64, !dbg !234
  %s.ptr146 = inttoptr i64 %v.i64145 to ptr, !dbg !234
  %field147 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr146, i32 0, i32 1, !dbg !234
  store i64 %states143, ptr %field147, align 8, !dbg !234
  %restarts148 = load i64, ptr %restarts, align 8, !dbg !235
  %mgr149 = load ptr, ptr %mgr, align 8, !dbg !235
  %v.i64150 = ptrtoint ptr %mgr149 to i64, !dbg !235
  %s.ptr151 = inttoptr i64 %v.i64150 to ptr, !dbg !235
  %field152 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr151, i32 0, i32 2, !dbg !235
  store i64 %restarts148, ptr %field152, align 8, !dbg !235
  %calls153 = load i64, ptr %calls, align 8, !dbg !236
  %mgr154 = load ptr, ptr %mgr, align 8, !dbg !236
  %v.i64155 = ptrtoint ptr %mgr154 to i64, !dbg !236
  %s.ptr156 = inttoptr i64 %v.i64155 to ptr, !dbg !236
  %field157 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr156, i32 0, i32 3, !dbg !236
  store i64 %calls153, ptr %field157, align 8, !dbg !236
  %exits158 = load i64, ptr %exits, align 8, !dbg !237
  %mgr159 = load ptr, ptr %mgr, align 8, !dbg !237
  %v.i64160 = ptrtoint ptr %mgr159 to i64, !dbg !237
  %s.ptr161 = inttoptr i64 %v.i64160 to ptr, !dbg !237
  %field162 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr161, i32 0, i32 4, !dbg !237
  store i64 %exits158, ptr %field162, align 8, !dbg !237
  %signals163 = load i64, ptr %signals, align 8, !dbg !238
  %mgr164 = load ptr, ptr %mgr, align 8, !dbg !238
  %v.i64165 = ptrtoint ptr %mgr164 to i64, !dbg !238
  %s.ptr166 = inttoptr i64 %v.i64165 to ptr, !dbg !238
  %field167 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr166, i32 0, i32 5, !dbg !238
  store i64 %signals163, ptr %field167, align 8, !dbg !238
  %exceeded168 = load i64, ptr %exceeded, align 8, !dbg !238
  %cond169 = trunc i64 %exceeded168 to i1, !dbg !238
  br i1 %cond169, label %then170, label %else171, !dbg !238

then170:                                          ; preds = %merge131
  %struct173 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !239
  %field174 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct173, i32 0, i32 0, !dbg !239
  store i64 0, ptr %field174, align 8, !dbg !239
  %field175 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct173, i32 0, i32 1, !dbg !239
  store i64 6, ptr %field175, align 8, !dbg !239
  %field176 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct173, i32 0, i32 2, !dbg !239
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %field176, align 8, !dbg !239
  %worker_id177 = load i64, ptr %worker_id, align 8, !dbg !239
  %field178 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct173, i32 0, i32 3, !dbg !239
  store i64 %worker_id177, ptr %field178, align 8, !dbg !239
  %field179 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct173, i32 0, i32 4, !dbg !239
  store i64 0, ptr %field179, align 8, !dbg !239
  %struct.i64180 = ptrtoint ptr %struct173 to i64, !dbg !239
  %ret.ptr181 = inttoptr i64 %struct.i64180 to ptr, !dbg !239
  ret ptr %ret.ptr181, !dbg !239

else171:                                          ; preds = %merge131
  br label %merge172, !dbg !239

merge172:                                         ; preds = %else171
  %struct182 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !240
  %field183 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct182, i32 0, i32 0, !dbg !240
  store i64 0, ptr %field183, align 8, !dbg !240
  %field184 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct182, i32 0, i32 1, !dbg !240
  store i64 1, ptr %field184, align 8, !dbg !240
  %field185 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct182, i32 0, i32 2, !dbg !240
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), ptr %field185, align 8, !dbg !240
  %worker_id186 = load i64, ptr %worker_id, align 8, !dbg !240
  %field187 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct182, i32 0, i32 3, !dbg !240
  store i64 %worker_id186, ptr %field187, align 8, !dbg !240
  %field188 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct182, i32 0, i32 4, !dbg !240
  store i64 0, ptr %field188, align 8, !dbg !240
  %struct.i64189 = ptrtoint ptr %struct182 to i64, !dbg !240
  %ret.ptr190 = inttoptr i64 %struct.i64189 to ptr, !dbg !240
  ret ptr %ret.ptr190, !dbg !240
}

define ptr @process_ffi_handle_crash(ptr %0, i64 %1, i64 %2) !dbg !241 {
entry:
  %mgr = alloca ptr, align 8, !dbg !240
  store ptr %0, ptr %mgr, align 8, !dbg !240
  %worker_id = alloca i64, align 8, !dbg !240
  store i64 %1, ptr %worker_id, align 8, !dbg !240
  %signal = alloca i64, align 8, !dbg !240
  store i64 %2, ptr %signal, align 8, !dbg !240
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !244
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !244
  %worker_id2 = load i64, ptr %worker_id, align 8, !dbg !244
  %signal3 = load i64, ptr %signal, align 8, !dbg !244
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !244
  %call = call ptr @apply_worker_failure(ptr %a.ptr, i64 %worker_id2, ptr inttoptr (i64 3 to ptr), i64 %signal3), !dbg !244
  %r.nat = ptrtoint ptr %call to i64, !dbg !244
  %r = alloca i64, align 8, !dbg !244
  store i64 %r.nat, ptr %r, align 8, !dbg !244
    #dbg_declare(ptr %r, !243, !DIExpression(), !245)
  %s.ptr = inttoptr i64 %r.nat to ptr, !dbg !244
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !244
  %error_kind = load i64, ptr %field, align 8, !dbg !244
  %match.res = alloca i64, align 8, !dbg !244
  store i64 0, ptr %match.res, align 8, !dbg !244
  %tag = and i64 %error_kind, 255, !dbg !244
  %match.cmp = icmp eq i64 %tag, 7, !dbg !244
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !244

match.end:                                        ; preds = %match.arm4
  %match.val = load i64, ptr %match.res, align 8, !dbg !246
  %mgr5 = load ptr, ptr %mgr, align 8, !dbg !246
  %v.i646 = ptrtoint ptr %mgr5 to i64, !dbg !246
  %worker_id7 = load i64, ptr %worker_id, align 8, !dbg !246
  %call8 = call i64 @process_ffi_cleanup_worker_resources(i64 %v.i646, i64 %worker_id7), !dbg !246
  %mgr9 = load ptr, ptr %mgr, align 8, !dbg !247
  %v.i6410 = ptrtoint ptr %mgr9 to i64, !dbg !247
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !247
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 12, !dbg !247
  %total_crashes = load i64, ptr %field12, align 8, !dbg !247
  %add = add i64 %total_crashes, 1, !dbg !247
  %mgr13 = load ptr, ptr %mgr, align 8, !dbg !247
  %v.i6414 = ptrtoint ptr %mgr13 to i64, !dbg !247
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !247
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 12, !dbg !247
  store i64 %add, ptr %field16, align 8, !dbg !247
  %ret.ptr17 = inttoptr i64 %r.nat to ptr, !dbg !248
  ret ptr %ret.ptr17, !dbg !248

match.arm:                                        ; preds = %entry
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !246
  ret ptr %ret.ptr, !dbg !246

match.next:                                       ; preds = %entry
  br label %match.arm4, !dbg !246

match.arm4:                                       ; preds = %match.next
  br label %match.end, !dbg !246
}

declare i64 @process_ffi_cleanup_worker_resources(i64, i64)

define void @process_ffi_handle_crash_void(ptr %0, i64 %1, i64 %2) !dbg !249 {
entry:
  %mgr = alloca ptr, align 8, !dbg !248
  store ptr %0, ptr %mgr, align 8, !dbg !248
  %worker_id = alloca i64, align 8, !dbg !248
  store i64 %1, ptr %worker_id, align 8, !dbg !248
  %signal = alloca i64, align 8, !dbg !248
  store i64 %2, ptr %signal, align 8, !dbg !248
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !248
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !248
  %worker_id2 = load i64, ptr %worker_id, align 8, !dbg !248
  %signal3 = load i64, ptr %signal, align 8, !dbg !248
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !248
  %call = call ptr @process_ffi_handle_crash(ptr %a.ptr, i64 %worker_id2, i64 %signal3), !dbg !248
  %r.nat = ptrtoint ptr %call to i64, !dbg !248
  ret void, !dbg !248
}

define i1 @process_ffi_restart_worker(ptr %0, i64 %1) !dbg !250 {
entry:
  %mgr = alloca ptr, align 8, !dbg !248
  store ptr %0, ptr %mgr, align 8, !dbg !248
  %worker_id = alloca i64, align 8, !dbg !248
  store i64 %1, ptr %worker_id, align 8, !dbg !248
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !248
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !248
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !248
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !248
  %config = load i64, ptr %field, align 8, !dbg !248
  %s.ptr2 = inttoptr i64 %config to ptr, !dbg !248
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 5, !dbg !248
  %restart_on_crash = load i64, ptr %field3, align 8, !dbg !248
  %not.cmp = icmp eq i64 %restart_on_crash, 0, !dbg !248
  %not = zext i1 %not.cmp to i64, !dbg !248
  %cond = trunc i64 %not to i1, !dbg !248
  br i1 %cond, label %then, label %else, !dbg !248

then:                                             ; preds = %entry
  ret i1 false, !dbg !264

else:                                             ; preds = %entry
  br label %merge, !dbg !264

merge:                                            ; preds = %else
  %ids = alloca i64, align 8, !dbg !265
  %call = call i64 @List.new(), !dbg !265
  store i64 %call, ptr %ids, align 8, !dbg !265
    #dbg_declare(ptr %ids, !252, !DIExpression(), !266)
  %states = alloca i64, align 8, !dbg !267
  %call4 = call i64 @List.new(), !dbg !267
  store i64 %call4, ptr %states, align 8, !dbg !267
    #dbg_declare(ptr %states, !253, !DIExpression(), !268)
  %restarts = alloca i64, align 8, !dbg !269
  %call5 = call i64 @List.new(), !dbg !269
  store i64 %call5, ptr %restarts, align 8, !dbg !269
    #dbg_declare(ptr %restarts, !254, !DIExpression(), !270)
  %calls = alloca i64, align 8, !dbg !271
  %call6 = call i64 @List.new(), !dbg !271
  store i64 %call6, ptr %calls, align 8, !dbg !271
    #dbg_declare(ptr %calls, !255, !DIExpression(), !272)
  %exits = alloca i64, align 8, !dbg !273
  %call7 = call i64 @List.new(), !dbg !273
  store i64 %call7, ptr %exits, align 8, !dbg !273
    #dbg_declare(ptr %exits, !256, !DIExpression(), !274)
  %signals = alloca i64, align 8, !dbg !275
  %call8 = call i64 @List.new(), !dbg !275
  store i64 %call8, ptr %signals, align 8, !dbg !275
    #dbg_declare(ptr %signals, !257, !DIExpression(), !276)
  %restarted = alloca i64, align 8, !dbg !277
  store i64 0, ptr %restarted, align 8, !dbg !277
    #dbg_declare(ptr %restarted, !258, !DIExpression(), !278)
  %call9 = call i64 @worker_state_code(ptr null), !dbg !279
  %idle_code = alloca i64, align 8, !dbg !279
  store i64 %call9, ptr %idle_code, align 8, !dbg !279
    #dbg_declare(ptr %idle_code, !259, !DIExpression(), !280)
  %call10 = call i64 @worker_state_code(ptr inttoptr (i64 2 to ptr)), !dbg !281
  %crashed_code = alloca i64, align 8, !dbg !281
  store i64 %call10, ptr %crashed_code, align 8, !dbg !281
    #dbg_declare(ptr %crashed_code, !260, !DIExpression(), !282)
  %call11 = call i64 @worker_state_code(ptr inttoptr (i64 3 to ptr)), !dbg !283
  %restarting_code = alloca i64, align 8, !dbg !283
  store i64 %call11, ptr %restarting_code, align 8, !dbg !283
    #dbg_declare(ptr %restarting_code, !261, !DIExpression(), !284)
  %mgr12 = load ptr, ptr %mgr, align 8, !dbg !285
  %v.i6413 = ptrtoint ptr %mgr12 to i64, !dbg !285
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !285
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 0, !dbg !285
  %worker_ids = load i64, ptr %field15, align 8, !dbg !285
  %call16 = call i64 @List.len(i64 %worker_ids), !dbg !285
  %i = alloca i64, align 8, !dbg !285
  store i64 0, ptr %i, align 8, !dbg !285
  br label %for.cond, !dbg !285

for.cond:                                         ; preds = %for.inc, %merge
  %i17 = load i64, ptr %i, align 8, !dbg !285
  %cmp = icmp slt i64 %i17, %call16, !dbg !285
  br i1 %cmp, label %for.body, label %for.end, !dbg !285

for.body:                                         ; preds = %for.cond
  %mgr18 = load ptr, ptr %mgr, align 8, !dbg !286
  %v.i6419 = ptrtoint ptr %mgr18 to i64, !dbg !286
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !286
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 0, !dbg !286
  %worker_ids22 = load i64, ptr %field21, align 8, !dbg !286
  %i23 = load i64, ptr %i, align 8, !dbg !286
  %idx = call i64 @List.__index(i64 %worker_ids22, i64 %i23), !dbg !286
  %id = alloca i64, align 8, !dbg !286
  store i64 %idx, ptr %id, align 8, !dbg !286
    #dbg_declare(ptr %id, !262, !DIExpression(), !287)
  %mgr24 = load ptr, ptr %mgr, align 8, !dbg !288
  %v.i6425 = ptrtoint ptr %mgr24 to i64, !dbg !288
  %s.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !288
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 1, !dbg !288
  %worker_states = load i64, ptr %field27, align 8, !dbg !288
  %i28 = load i64, ptr %i, align 8, !dbg !288
  %idx29 = call i64 @List.__index(i64 %worker_states, i64 %i28), !dbg !288
  %state = alloca i64, align 8, !dbg !288
  store i64 %idx29, ptr %state, align 8, !dbg !288
    #dbg_declare(ptr %state, !263, !DIExpression(), !289)
  %ids30 = load i64, ptr %ids, align 8, !dbg !288
  %call31 = call i64 @List.push(i64 %ids30, i64 %idx), !dbg !288
  %restarts32 = load i64, ptr %restarts, align 8, !dbg !288
  %mgr33 = load ptr, ptr %mgr, align 8, !dbg !288
  %v.i6434 = ptrtoint ptr %mgr33 to i64, !dbg !288
  %s.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !288
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 2, !dbg !288
  %worker_restart_counts = load i64, ptr %field36, align 8, !dbg !288
  %i37 = load i64, ptr %i, align 8, !dbg !288
  %idx38 = call i64 @List.__index(i64 %worker_restart_counts, i64 %i37), !dbg !288
  %call39 = call i64 @List.push(i64 %restarts32, i64 %idx38), !dbg !288
  %calls40 = load i64, ptr %calls, align 8, !dbg !288
  %mgr41 = load ptr, ptr %mgr, align 8, !dbg !288
  %v.i6442 = ptrtoint ptr %mgr41 to i64, !dbg !288
  %s.ptr43 = inttoptr i64 %v.i6442 to ptr, !dbg !288
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 3, !dbg !288
  %worker_call_counts = load i64, ptr %field44, align 8, !dbg !288
  %i45 = load i64, ptr %i, align 8, !dbg !288
  %idx46 = call i64 @List.__index(i64 %worker_call_counts, i64 %i45), !dbg !288
  %call47 = call i64 @List.push(i64 %calls40, i64 %idx46), !dbg !288
  %exits48 = load i64, ptr %exits, align 8, !dbg !288
  %mgr49 = load ptr, ptr %mgr, align 8, !dbg !288
  %v.i6450 = ptrtoint ptr %mgr49 to i64, !dbg !288
  %s.ptr51 = inttoptr i64 %v.i6450 to ptr, !dbg !288
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 4, !dbg !288
  %worker_last_exit_codes = load i64, ptr %field52, align 8, !dbg !288
  %i53 = load i64, ptr %i, align 8, !dbg !288
  %idx54 = call i64 @List.__index(i64 %worker_last_exit_codes, i64 %i53), !dbg !288
  %call55 = call i64 @List.push(i64 %exits48, i64 %idx54), !dbg !288
  %signals56 = load i64, ptr %signals, align 8, !dbg !288
  %mgr57 = load ptr, ptr %mgr, align 8, !dbg !288
  %v.i6458 = ptrtoint ptr %mgr57 to i64, !dbg !288
  %s.ptr59 = inttoptr i64 %v.i6458 to ptr, !dbg !288
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 5, !dbg !288
  %worker_last_signals = load i64, ptr %field60, align 8, !dbg !288
  %i61 = load i64, ptr %i, align 8, !dbg !288
  %idx62 = call i64 @List.__index(i64 %worker_last_signals, i64 %i61), !dbg !288
  %call63 = call i64 @List.push(i64 %signals56, i64 %idx62), !dbg !288
  %worker_id64 = load i64, ptr %worker_id, align 8, !dbg !288
  %eq = icmp eq i64 %idx, %worker_id64, !dbg !288
  %eq.i64 = zext i1 %eq to i64, !dbg !288
  %and.l = trunc i64 %eq.i64 to i1, !dbg !288
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !288

for.inc:                                          ; preds = %merge72
  %i.cur = load i64, ptr %i, align 8, !dbg !290
  %i.next = add i64 %i.cur, 1, !dbg !290
  store i64 %i.next, ptr %i, align 8, !dbg !290
  br label %for.cond, !dbg !290

for.end:                                          ; preds = %for.cond
  %ids77 = load i64, ptr %ids, align 8, !dbg !291
  %mgr78 = load ptr, ptr %mgr, align 8, !dbg !291
  %v.i6479 = ptrtoint ptr %mgr78 to i64, !dbg !291
  %s.ptr80 = inttoptr i64 %v.i6479 to ptr, !dbg !291
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr80, i32 0, i32 0, !dbg !291
  store i64 %ids77, ptr %field81, align 8, !dbg !291
  %states82 = load i64, ptr %states, align 8, !dbg !292
  %mgr83 = load ptr, ptr %mgr, align 8, !dbg !292
  %v.i6484 = ptrtoint ptr %mgr83 to i64, !dbg !292
  %s.ptr85 = inttoptr i64 %v.i6484 to ptr, !dbg !292
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr85, i32 0, i32 1, !dbg !292
  store i64 %states82, ptr %field86, align 8, !dbg !292
  %restarts87 = load i64, ptr %restarts, align 8, !dbg !293
  %mgr88 = load ptr, ptr %mgr, align 8, !dbg !293
  %v.i6489 = ptrtoint ptr %mgr88 to i64, !dbg !293
  %s.ptr90 = inttoptr i64 %v.i6489 to ptr, !dbg !293
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr90, i32 0, i32 2, !dbg !293
  store i64 %restarts87, ptr %field91, align 8, !dbg !293
  %calls92 = load i64, ptr %calls, align 8, !dbg !294
  %mgr93 = load ptr, ptr %mgr, align 8, !dbg !294
  %v.i6494 = ptrtoint ptr %mgr93 to i64, !dbg !294
  %s.ptr95 = inttoptr i64 %v.i6494 to ptr, !dbg !294
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr95, i32 0, i32 3, !dbg !294
  store i64 %calls92, ptr %field96, align 8, !dbg !294
  %exits97 = load i64, ptr %exits, align 8, !dbg !295
  %mgr98 = load ptr, ptr %mgr, align 8, !dbg !295
  %v.i6499 = ptrtoint ptr %mgr98 to i64, !dbg !295
  %s.ptr100 = inttoptr i64 %v.i6499 to ptr, !dbg !295
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr100, i32 0, i32 4, !dbg !295
  store i64 %exits97, ptr %field101, align 8, !dbg !295
  %signals102 = load i64, ptr %signals, align 8, !dbg !296
  %mgr103 = load ptr, ptr %mgr, align 8, !dbg !296
  %v.i64104 = ptrtoint ptr %mgr103 to i64, !dbg !296
  %s.ptr105 = inttoptr i64 %v.i64104 to ptr, !dbg !296
  %field106 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr105, i32 0, i32 5, !dbg !296
  store i64 %signals102, ptr %field106, align 8, !dbg !296
  %restarted107 = load i64, ptr %restarted, align 8, !dbg !296
  %and.l108 = trunc i64 %restarted107 to i1, !dbg !296
  br i1 %and.l108, label %and.rhs109, label %and.merge110, !dbg !296

and.rhs:                                          ; preds = %for.body
  %eq65 = icmp eq i64 %idx29, %call10, !dbg !288
  %eq.i6466 = zext i1 %eq65 to i64, !dbg !288
  %or.l = trunc i64 %eq.i6466 to i1, !dbg !288
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !288

and.merge:                                        ; preds = %or.merge, %for.body
  %and = phi i64 [ 0, %for.body ], [ %or, %or.merge ], !dbg !288
  %cond69 = trunc i64 %and to i1, !dbg !288
  br i1 %cond69, label %then70, label %else71, !dbg !288

or.rhs:                                           ; preds = %and.rhs
  %eq67 = icmp eq i64 %idx29, %call11, !dbg !288
  %eq.i6468 = zext i1 %eq67 to i64, !dbg !288
  br label %or.merge, !dbg !288

or.merge:                                         ; preds = %or.rhs, %and.rhs
  %or = phi i64 [ 1, %and.rhs ], [ %eq.i6468, %or.rhs ], !dbg !288
  %and.r = trunc i64 %or to i1, !dbg !288
  br label %and.merge, !dbg !288

then70:                                           ; preds = %and.merge
  %states73 = load i64, ptr %states, align 8, !dbg !288
  %call74 = call i64 @List.push(i64 %states73, i64 %call9), !dbg !288
  store i64 1, ptr %restarted, align 8, !dbg !290
  br label %merge72, !dbg !290

else71:                                           ; preds = %and.merge
  %states75 = load i64, ptr %states, align 8, !dbg !290
  %call76 = call i64 @List.push(i64 %states75, i64 %idx29), !dbg !290
  br label %merge72, !dbg !290

merge72:                                          ; preds = %else71, %then70
  %ifval = phi i64 [ 1, %then70 ], [ %call76, %else71 ], !dbg !290
  br label %for.inc, !dbg !290

and.rhs109:                                       ; preds = %for.end
  %mgr111 = load ptr, ptr %mgr, align 8, !dbg !296
  %v.i64112 = ptrtoint ptr %mgr111 to i64, !dbg !296
  %s.ptr113 = inttoptr i64 %v.i64112 to ptr, !dbg !296
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr113, i32 0, i32 8, !dbg !296
  %config115 = load i64, ptr %field114, align 8, !dbg !296
  %s.ptr116 = inttoptr i64 %config115 to ptr, !dbg !296
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr116, i32 0, i32 10, !dbg !296
  %worker_binary_path = load i64, ptr %field117, align 8, !dbg !296
  %streq = call i64 @str_eq(i64 %worker_binary_path, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !296
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !296
  %strne = zext i1 %strne.cmp to i64, !dbg !296
  %and.r118 = trunc i64 %strne to i1, !dbg !296
  br label %and.merge110, !dbg !296

and.merge110:                                     ; preds = %and.rhs109, %for.end
  %and119 = phi i64 [ 0, %for.end ], [ %strne, %and.rhs109 ], !dbg !296
  %cond120 = trunc i64 %and119 to i1, !dbg !296
  br i1 %cond120, label %then121, label %else122, !dbg !296

then121:                                          ; preds = %and.merge110
  %mgr124 = load ptr, ptr %mgr, align 8, !dbg !297
  %v.i64125 = ptrtoint ptr %mgr124 to i64, !dbg !297
  %worker_id126 = load i64, ptr %worker_id, align 8, !dbg !297
  %call127 = call i64 @process_ffi_spawn_worker(i64 %v.i64125, i64 %worker_id126), !dbg !297
  %r.i1 = trunc i64 %call127 to i1, !dbg !297
  ret i1 %r.i1, !dbg !297

else122:                                          ; preds = %and.merge110
  br label %merge123, !dbg !297

merge123:                                         ; preds = %else122
  %restarted128 = load i64, ptr %restarted, align 8, !dbg !298
  %r.i1129 = trunc i64 %restarted128 to i1, !dbg !298
  ret i1 %r.i1129, !dbg !298
}

define void @process_ffi_register_descriptor(ptr %0, ptr %1) !dbg !299 {
entry:
  %mgr = alloca ptr, align 8, !dbg !298
  store ptr %0, ptr %mgr, align 8, !dbg !298
  %desc = alloca ptr, align 8, !dbg !298
  store ptr %1, ptr %desc, align 8, !dbg !298
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !298
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !298
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !298
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !298
  %descriptors = load i64, ptr %field, align 8, !dbg !298
  %desc2 = load ptr, ptr %desc, align 8, !dbg !298
  %v.i643 = ptrtoint ptr %desc2 to i64, !dbg !298
  %call = call i64 @List.push(i64 %descriptors, i64 %v.i643), !dbg !298
  ret void, !dbg !298
}

define i64 @process_ffi_allocate_buffer(ptr %0, i64 %1) !dbg !300 {
entry:
  %mgr = alloca ptr, align 8, !dbg !298
  store ptr %0, ptr %mgr, align 8, !dbg !298
  %size_bytes = alloca i64, align 8, !dbg !298
  store i64 %1, ptr %size_bytes, align 8, !dbg !298
  %next_id = alloca i64, align 8, !dbg !304
  store i64 0, ptr %next_id, align 8, !dbg !304
    #dbg_declare(ptr %next_id, !302, !DIExpression(), !305)
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !306
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !306
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !306
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !306
  %buffers = load i64, ptr %field, align 8, !dbg !306
  %call = call i64 @List.len(i64 %buffers), !dbg !306
  %i = alloca i64, align 8, !dbg !306
  store i64 0, ptr %i, align 8, !dbg !306
  br label %for.cond, !dbg !306

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !306
  %cmp = icmp slt i64 %i2, %call, !dbg !306
  br i1 %cmp, label %for.body, label %for.end, !dbg !306

for.body:                                         ; preds = %for.cond
  %mgr3 = load ptr, ptr %mgr, align 8, !dbg !307
  %v.i644 = ptrtoint ptr %mgr3 to i64, !dbg !307
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !307
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 9, !dbg !307
  %buffers7 = load i64, ptr %field6, align 8, !dbg !307
  %i8 = load i64, ptr %i, align 8, !dbg !307
  %idx = call i64 @List.__index(i64 %buffers7, i64 %i8), !dbg !307
  %b = alloca i64, align 8, !dbg !307
  store i64 %idx, ptr %b, align 8, !dbg !307
    #dbg_declare(ptr %b, !303, !DIExpression(), !308)
  %s.ptr9 = inttoptr i64 %idx to ptr, !dbg !307
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !307
  %buffer_id = load i64, ptr %field10, align 8, !dbg !307
  %next_id11 = load i64, ptr %next_id, align 8, !dbg !307
  %ge = icmp sge i64 %buffer_id, %next_id11, !dbg !307
  %ge.i64 = zext i1 %ge to i64, !dbg !307
  %cond = trunc i64 %ge.i64 to i1, !dbg !307
  br i1 %cond, label %then, label %else, !dbg !307

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !309
  %i.next = add i64 %i.cur, 1, !dbg !309
  store i64 %i.next, ptr %i, align 8, !dbg !309
  br label %for.cond, !dbg !309

for.end:                                          ; preds = %for.cond
  %mgr15 = load ptr, ptr %mgr, align 8, !dbg !309
  %v.i6416 = ptrtoint ptr %mgr15 to i64, !dbg !309
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !309
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 9, !dbg !309
  %buffers19 = load i64, ptr %field18, align 8, !dbg !309
  %next_id20 = load i64, ptr %next_id, align 8, !dbg !309
  %size_bytes21 = load i64, ptr %size_bytes, align 8, !dbg !309
  %call22 = call ptr @ipc_buffer_new(i64 %next_id20, i64 %size_bytes21), !dbg !309
  %r.nat = ptrtoint ptr %call22 to i64, !dbg !309
  %call23 = call i64 @List.push(i64 %buffers19, i64 %r.nat), !dbg !309
  %next_id24 = load i64, ptr %next_id, align 8, !dbg !310
  ret i64 %next_id24, !dbg !310

then:                                             ; preds = %for.body
  %s.ptr12 = inttoptr i64 %idx to ptr, !dbg !309
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !309
  %buffer_id14 = load i64, ptr %field13, align 8, !dbg !309
  %add = add i64 %buffer_id14, 1, !dbg !309
  store i64 %add, ptr %next_id, align 8, !dbg !309
  br label %merge, !dbg !309

else:                                             ; preds = %for.body
  br label %merge, !dbg !309

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !309
  br label %for.inc, !dbg !309
}

define i1 @process_ffi_release_buffer(ptr %0, i64 %1) !dbg !311 {
entry:
  %mgr = alloca ptr, align 8, !dbg !310
  store ptr %0, ptr %mgr, align 8, !dbg !310
  %buffer_id = alloca i64, align 8, !dbg !310
  store i64 %1, ptr %buffer_id, align 8, !dbg !310
  %updated = alloca i64, align 8, !dbg !316
  %call = call i64 @List.new(), !dbg !316
  store i64 %call, ptr %updated, align 8, !dbg !316
    #dbg_declare(ptr %updated, !313, !DIExpression(), !317)
  %found = alloca i64, align 8, !dbg !318
  store i64 0, ptr %found, align 8, !dbg !318
    #dbg_declare(ptr %found, !314, !DIExpression(), !319)
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !320
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !320
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !320
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !320
  %buffers = load i64, ptr %field, align 8, !dbg !320
  %call2 = call i64 @List.len(i64 %buffers), !dbg !320
  %i = alloca i64, align 8, !dbg !320
  store i64 0, ptr %i, align 8, !dbg !320
  br label %for.cond, !dbg !320

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !320
  %cmp = icmp slt i64 %i3, %call2, !dbg !320
  br i1 %cmp, label %for.body, label %for.end, !dbg !320

for.body:                                         ; preds = %for.cond
  %mgr4 = load ptr, ptr %mgr, align 8, !dbg !321
  %v.i645 = ptrtoint ptr %mgr4 to i64, !dbg !321
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !321
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 9, !dbg !321
  %buffers8 = load i64, ptr %field7, align 8, !dbg !321
  %i9 = load i64, ptr %i, align 8, !dbg !321
  %idx = call i64 @List.__index(i64 %buffers8, i64 %i9), !dbg !321
  %b = alloca i64, align 8, !dbg !321
  store i64 %idx, ptr %b, align 8, !dbg !321
    #dbg_declare(ptr %b, !315, !DIExpression(), !322)
  %s.ptr10 = inttoptr i64 %idx to ptr, !dbg !321
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !321
  %buffer_id12 = load i64, ptr %field11, align 8, !dbg !321
  %buffer_id13 = load i64, ptr %buffer_id, align 8, !dbg !321
  %eq = icmp eq i64 %buffer_id12, %buffer_id13, !dbg !321
  %eq.i64 = zext i1 %eq to i64, !dbg !321
  %cond = trunc i64 %eq.i64 to i1, !dbg !321
  br i1 %cond, label %then, label %else, !dbg !321

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !323
  %i.next = add i64 %i.cur, 1, !dbg !323
  store i64 %i.next, ptr %i, align 8, !dbg !323
  br label %for.cond, !dbg !323

for.end:                                          ; preds = %for.cond
  %updated16 = load i64, ptr %updated, align 8, !dbg !324
  %mgr17 = load ptr, ptr %mgr, align 8, !dbg !324
  %v.i6418 = ptrtoint ptr %mgr17 to i64, !dbg !324
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !324
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 9, !dbg !324
  store i64 %updated16, ptr %field20, align 8, !dbg !324
  %found21 = load i64, ptr %found, align 8, !dbg !325
  %r.i1 = trunc i64 %found21 to i1, !dbg !325
  ret i1 %r.i1, !dbg !325

then:                                             ; preds = %for.body
  store i64 1, ptr %found, align 8, !dbg !323
  br label %merge, !dbg !323

else:                                             ; preds = %for.body
  %updated14 = load i64, ptr %updated, align 8, !dbg !323
  %call15 = call i64 @List.push(i64 %updated14, i64 %idx), !dbg !323
  br label %merge, !dbg !323

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ %call15, %else ], !dbg !323
  br label %for.inc, !dbg !323
}

define void @ipc_buffer_reset(ptr %0) !dbg !326 {
entry:
  %buf = alloca ptr, align 8, !dbg !325
  store ptr %0, ptr %buf, align 8, !dbg !325
  %buf1 = load ptr, ptr %buf, align 8, !dbg !327
  %v.i64 = ptrtoint ptr %buf1 to i64, !dbg !327
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !327
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !327
  store i64 0, ptr %field, align 8, !dbg !327
  %buf2 = load ptr, ptr %buf, align 8, !dbg !328
  %v.i643 = ptrtoint ptr %buf2 to i64, !dbg !328
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !328
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !328
  store i64 0, ptr %field5, align 8, !dbg !328
  ret void, !dbg !328
}

define ptr @process_ffi_dispatch(ptr %0, ptr %1, ptr %2) !dbg !329 {
entry:
  %mgr = alloca ptr, align 8, !dbg !328
  store ptr %0, ptr %mgr, align 8, !dbg !328
  %func_name = alloca ptr, align 8, !dbg !328
  store ptr %1, ptr %func_name, align 8, !dbg !328
  %param_sizes = alloca i64, align 8, !dbg !328
  store ptr %2, ptr %param_sizes, align 8, !dbg !328
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !328
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !328
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !328
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !328
  %is_initialized = load i64, ptr %field, align 8, !dbg !328
  %not.cmp = icmp eq i64 %is_initialized, 0, !dbg !328
  %not = zext i1 %not.cmp to i64, !dbg !328
  %cond = trunc i64 %not to i1, !dbg !328
  br i1 %cond, label %then, label %else, !dbg !328

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !332
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !332
  store i64 0, ptr %field2, align 8, !dbg !332
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !332
  store i64 7, ptr %field3, align 8, !dbg !332
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !332
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !332
  %mgr5 = load ptr, ptr %mgr, align 8, !dbg !332
  %v.i646 = ptrtoint ptr %mgr5 to i64, !dbg !332
  %s.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !332
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 8, !dbg !332
  %config = load i64, ptr %field8, align 8, !dbg !332
  %s.ptr9 = inttoptr i64 %config to ptr, !dbg !332
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !332
  %pool_size = load i64, ptr %field10, align 8, !dbg !332
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !332
  store i64 %pool_size, ptr %field11, align 8, !dbg !332
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !332
  store i64 0, ptr %field12, align 8, !dbg !332
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !332
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !332
  ret ptr %ret.ptr, !dbg !332

else:                                             ; preds = %entry
  br label %merge, !dbg !332

merge:                                            ; preds = %else
  %mgr13 = load ptr, ptr %mgr, align 8, !dbg !333
  %v.i6414 = ptrtoint ptr %mgr13 to i64, !dbg !333
  %a.ptr = inttoptr i64 %v.i6414 to ptr, !dbg !333
  %call = call i64 @process_ffi_find_idle_worker(ptr %a.ptr), !dbg !333
  %wid = alloca i64, align 8, !dbg !333
  store i64 %call, ptr %wid, align 8, !dbg !333
    #dbg_declare(ptr %wid, !331, !DIExpression(), !334)
  %mgr15 = load ptr, ptr %mgr, align 8, !dbg !333
  %v.i6416 = ptrtoint ptr %mgr15 to i64, !dbg !333
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !333
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 8, !dbg !333
  %config19 = load i64, ptr %field18, align 8, !dbg !333
  %s.ptr20 = inttoptr i64 %config19 to ptr, !dbg !333
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 0, !dbg !333
  %pool_size22 = load i64, ptr %field21, align 8, !dbg !333
  %eq = icmp eq i64 %call, %pool_size22, !dbg !333
  %eq.i64 = zext i1 %eq to i64, !dbg !333
  %cond23 = trunc i64 %eq.i64 to i1, !dbg !333
  br i1 %cond23, label %then24, label %else25, !dbg !333

then24:                                           ; preds = %merge
  %struct27 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !335
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 0, !dbg !335
  store i64 0, ptr %field28, align 8, !dbg !335
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 1, !dbg !335
  store i64 5, ptr %field29, align 8, !dbg !335
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 2, !dbg !335
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %field30, align 8, !dbg !335
  %mgr31 = load ptr, ptr %mgr, align 8, !dbg !335
  %v.i6432 = ptrtoint ptr %mgr31 to i64, !dbg !335
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !335
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 8, !dbg !335
  %config35 = load i64, ptr %field34, align 8, !dbg !335
  %s.ptr36 = inttoptr i64 %config35 to ptr, !dbg !335
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 0, !dbg !335
  %pool_size38 = load i64, ptr %field37, align 8, !dbg !335
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 3, !dbg !335
  store i64 %pool_size38, ptr %field39, align 8, !dbg !335
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 4, !dbg !335
  store i64 0, ptr %field40, align 8, !dbg !335
  %struct.i6441 = ptrtoint ptr %struct27 to i64, !dbg !335
  %ret.ptr42 = inttoptr i64 %struct.i6441 to ptr, !dbg !335
  ret ptr %ret.ptr42, !dbg !335

else25:                                           ; preds = %merge
  br label %merge26, !dbg !335

merge26:                                          ; preds = %else25
  %mgr43 = load ptr, ptr %mgr, align 8, !dbg !335
  %v.i6444 = ptrtoint ptr %mgr43 to i64, !dbg !335
  %a.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !335
  %call46 = call i1 @process_ffi_mark_busy(ptr %a.ptr45, i64 %call), !dbg !335
  %p.nat = zext i1 %call46 to i64, !dbg !335
  %mgr47 = load ptr, ptr %mgr, align 8, !dbg !336
  %v.i6448 = ptrtoint ptr %mgr47 to i64, !dbg !336
  %s.ptr49 = inttoptr i64 %v.i6448 to ptr, !dbg !336
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 11, !dbg !336
  %total_calls = load i64, ptr %field50, align 8, !dbg !336
  %add = add i64 %total_calls, 1, !dbg !336
  %mgr51 = load ptr, ptr %mgr, align 8, !dbg !336
  %v.i6452 = ptrtoint ptr %mgr51 to i64, !dbg !336
  %s.ptr53 = inttoptr i64 %v.i6452 to ptr, !dbg !336
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 11, !dbg !336
  store i64 %add, ptr %field54, align 8, !dbg !336
  %struct55 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !337
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct55, i32 0, i32 0, !dbg !337
  store i64 1, ptr %field56, align 8, !dbg !337
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct55, i32 0, i32 1, !dbg !337
  store i64 0, ptr %field57, align 8, !dbg !337
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct55, i32 0, i32 2, !dbg !337
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), ptr %field58, align 8, !dbg !337
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct55, i32 0, i32 3, !dbg !337
  store i64 %call, ptr %field59, align 8, !dbg !337
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct55, i32 0, i32 4, !dbg !337
  store i64 0, ptr %field60, align 8, !dbg !337
  %struct.i6461 = ptrtoint ptr %struct55 to i64, !dbg !337
  %ret.ptr62 = inttoptr i64 %struct.i6461 to ptr, !dbg !337
  ret ptr %ret.ptr62, !dbg !337
}

define ptr @process_ffi_dispatch0(ptr %0, ptr %1) !dbg !338 {
entry:
  %mgr = alloca ptr, align 8, !dbg !337
  store ptr %0, ptr %mgr, align 8, !dbg !337
  %func_name = alloca ptr, align 8, !dbg !337
  store ptr %1, ptr %func_name, align 8, !dbg !337
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !339
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !339
  %func_name2 = load ptr, ptr %func_name, align 8, !dbg !339
  %v.i643 = ptrtoint ptr %func_name2 to i64, !dbg !339
  %call = call i64 @List.new(), !dbg !339
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !339
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !339
  %a.ptr5 = inttoptr i64 %call to ptr, !dbg !339
  %call6 = call ptr @process_ffi_dispatch(ptr %a.ptr, ptr %a.ptr4, ptr %a.ptr5), !dbg !339
  %r.nat = ptrtoint ptr %call6 to i64, !dbg !339
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !339
  ret ptr %ret.ptr, !dbg !339
}

define ptr @process_ffi_handle_timeout(ptr %0, i64 %1) !dbg !340 {
entry:
  %mgr = alloca ptr, align 8, !dbg !339
  store ptr %0, ptr %mgr, align 8, !dbg !339
  %worker_id = alloca i64, align 8, !dbg !339
  store i64 %1, ptr %worker_id, align 8, !dbg !339
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !343
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !343
  %worker_id2 = load i64, ptr %worker_id, align 8, !dbg !343
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !343
  %call = call ptr @apply_worker_failure(ptr %a.ptr, i64 %worker_id2, ptr inttoptr (i64 2 to ptr), i64 0), !dbg !343
  %r.nat = ptrtoint ptr %call to i64, !dbg !343
  %r = alloca i64, align 8, !dbg !343
  store i64 %r.nat, ptr %r, align 8, !dbg !343
    #dbg_declare(ptr %r, !342, !DIExpression(), !344)
  %s.ptr = inttoptr i64 %r.nat to ptr, !dbg !343
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !343
  %error_kind = load i64, ptr %field, align 8, !dbg !343
  %match.res = alloca i64, align 8, !dbg !343
  store i64 0, ptr %match.res, align 8, !dbg !343
  %tag = and i64 %error_kind, 255, !dbg !343
  %match.cmp = icmp eq i64 %tag, 7, !dbg !343
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !343

match.end:                                        ; preds = %match.arm3
  %match.val = load i64, ptr %match.res, align 8, !dbg !345
  %mgr4 = load ptr, ptr %mgr, align 8, !dbg !345
  %v.i645 = ptrtoint ptr %mgr4 to i64, !dbg !345
  %worker_id6 = load i64, ptr %worker_id, align 8, !dbg !345
  %call7 = call i64 @process_ffi_cleanup_worker_resources(i64 %v.i645, i64 %worker_id6), !dbg !345
  %mgr8 = load ptr, ptr %mgr, align 8, !dbg !346
  %v.i649 = ptrtoint ptr %mgr8 to i64, !dbg !346
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !346
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 13, !dbg !346
  %total_timeouts = load i64, ptr %field11, align 8, !dbg !346
  %add = add i64 %total_timeouts, 1, !dbg !346
  %mgr12 = load ptr, ptr %mgr, align 8, !dbg !346
  %v.i6413 = ptrtoint ptr %mgr12 to i64, !dbg !346
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !346
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 13, !dbg !346
  store i64 %add, ptr %field15, align 8, !dbg !346
  %s.ptr16 = inttoptr i64 %r.nat to ptr, !dbg !346
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 1, !dbg !346
  %error_kind18 = load i64, ptr %field17, align 8, !dbg !346
  %match.res19 = alloca i64, align 8, !dbg !346
  store i64 0, ptr %match.res19, align 8, !dbg !346
  %tag20 = and i64 %error_kind18, 255, !dbg !346
  %match.cmp23 = icmp eq i64 %tag20, 6, !dbg !346
  br i1 %match.cmp23, label %match.arm22, label %match.next24, !dbg !346

match.arm:                                        ; preds = %entry
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !345
  ret ptr %ret.ptr, !dbg !345

match.next:                                       ; preds = %entry
  br label %match.arm3, !dbg !345

match.arm3:                                       ; preds = %match.next
  br label %match.end, !dbg !345

match.end21:                                      ; preds = %match.arm26
  %match.val27 = load i64, ptr %match.res19, align 8, !dbg !347
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !348
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !348
  store i64 0, ptr %field28, align 8, !dbg !348
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !348
  store i64 2, ptr %field29, align 8, !dbg !348
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !348
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), ptr %field30, align 8, !dbg !348
  %worker_id31 = load i64, ptr %worker_id, align 8, !dbg !348
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !348
  store i64 %worker_id31, ptr %field32, align 8, !dbg !348
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !348
  store i64 0, ptr %field33, align 8, !dbg !348
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !348
  %ret.ptr34 = inttoptr i64 %struct.i64 to ptr, !dbg !348
  ret ptr %ret.ptr34, !dbg !348

match.arm22:                                      ; preds = %match.end
  %ret.ptr25 = inttoptr i64 %r.nat to ptr, !dbg !347
  ret ptr %ret.ptr25, !dbg !347

match.next24:                                     ; preds = %match.end
  br label %match.arm26, !dbg !347

match.arm26:                                      ; preds = %match.next24
  br label %match.end21, !dbg !347
}

define i64 @process_ffi_active_count(ptr %0) !dbg !349 {
entry:
  %mgr = alloca ptr, align 8, !dbg !348
  store ptr %0, ptr %mgr, align 8, !dbg !348
  %n = alloca i64, align 8, !dbg !353
  store i64 0, ptr %n, align 8, !dbg !353
    #dbg_declare(ptr %n, !351, !DIExpression(), !354)
  %call = call i64 @worker_state_code(ptr inttoptr (i64 1 to ptr)), !dbg !355
  %busy_code = alloca i64, align 8, !dbg !355
  store i64 %call, ptr %busy_code, align 8, !dbg !355
    #dbg_declare(ptr %busy_code, !352, !DIExpression(), !356)
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !357
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !357
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !357
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !357
  %worker_states = load i64, ptr %field, align 8, !dbg !357
  %call2 = call i64 @List.len(i64 %worker_states), !dbg !357
  %i = alloca i64, align 8, !dbg !357
  store i64 0, ptr %i, align 8, !dbg !357
  br label %for.cond, !dbg !357

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !357
  %cmp = icmp slt i64 %i3, %call2, !dbg !357
  br i1 %cmp, label %for.body, label %for.end, !dbg !357

for.body:                                         ; preds = %for.cond
  %mgr4 = load ptr, ptr %mgr, align 8, !dbg !357
  %v.i645 = ptrtoint ptr %mgr4 to i64, !dbg !357
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !357
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !357
  %worker_states8 = load i64, ptr %field7, align 8, !dbg !357
  %i9 = load i64, ptr %i, align 8, !dbg !357
  %idx = call i64 @List.__index(i64 %worker_states8, i64 %i9), !dbg !357
  %eq = icmp eq i64 %idx, %call, !dbg !357
  %eq.i64 = zext i1 %eq to i64, !dbg !357
  %cond = trunc i64 %eq.i64 to i1, !dbg !357
  br i1 %cond, label %then, label %else, !dbg !357

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !358
  %i.next = add i64 %i.cur, 1, !dbg !358
  store i64 %i.next, ptr %i, align 8, !dbg !358
  br label %for.cond, !dbg !358

for.end:                                          ; preds = %for.cond
  %n11 = load i64, ptr %n, align 8, !dbg !359
  ret i64 %n11, !dbg !359

then:                                             ; preds = %for.body
  %n10 = load i64, ptr %n, align 8, !dbg !358
  %add = add i64 %n10, 1, !dbg !358
  store i64 %add, ptr %n, align 8, !dbg !358
  br label %merge, !dbg !358

else:                                             ; preds = %for.body
  br label %merge, !dbg !358

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !358
  br label %for.inc, !dbg !358
}

define i64 @process_ffi_worker_state(ptr %0, i64 %1) !dbg !360 {
entry:
  %mgr = alloca ptr, align 8, !dbg !359
  store ptr %0, ptr %mgr, align 8, !dbg !359
  %worker_id = alloca i64, align 8, !dbg !359
  store i64 %1, ptr %worker_id, align 8, !dbg !359
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !361
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !361
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !361
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !361
  %worker_ids = load i64, ptr %field, align 8, !dbg !361
  %call = call i64 @List.len(i64 %worker_ids), !dbg !361
  %i = alloca i64, align 8, !dbg !361
  store i64 0, ptr %i, align 8, !dbg !361
  br label %for.cond, !dbg !361

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !361
  %cmp = icmp slt i64 %i2, %call, !dbg !361
  br i1 %cmp, label %for.body, label %for.end, !dbg !361

for.body:                                         ; preds = %for.cond
  %mgr3 = load ptr, ptr %mgr, align 8, !dbg !361
  %v.i644 = ptrtoint ptr %mgr3 to i64, !dbg !361
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !361
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !361
  %worker_ids7 = load i64, ptr %field6, align 8, !dbg !361
  %i8 = load i64, ptr %i, align 8, !dbg !361
  %idx = call i64 @List.__index(i64 %worker_ids7, i64 %i8), !dbg !361
  %worker_id9 = load i64, ptr %worker_id, align 8, !dbg !361
  %eq = icmp eq i64 %idx, %worker_id9, !dbg !361
  %eq.i64 = zext i1 %eq to i64, !dbg !361
  %cond = trunc i64 %eq.i64 to i1, !dbg !361
  br i1 %cond, label %then, label %else, !dbg !361

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !362
  %i.next = add i64 %i.cur, 1, !dbg !362
  store i64 %i.next, ptr %i, align 8, !dbg !362
  br label %for.cond, !dbg !362

for.end:                                          ; preds = %for.cond
  ret i64 4, !dbg !363

then:                                             ; preds = %for.body
  %mgr10 = load ptr, ptr %mgr, align 8, !dbg !362
  %v.i6411 = ptrtoint ptr %mgr10 to i64, !dbg !362
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !362
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !362
  %worker_states = load i64, ptr %field13, align 8, !dbg !362
  %i14 = load i64, ptr %i, align 8, !dbg !362
  %idx15 = call i64 @List.__index(i64 %worker_states, i64 %i14), !dbg !362
  %call16 = call i64 @worker_state_from_code(i64 %idx15), !dbg !362
  ret i64 %call16, !dbg !362

else:                                             ; preds = %for.body
  br label %merge, !dbg !362

merge:                                            ; preds = %else
  br label %for.inc, !dbg !362
}

define i64 @process_ffi_worker_restart_count(ptr %0, i64 %1) !dbg !364 {
entry:
  %mgr = alloca ptr, align 8, !dbg !363
  store ptr %0, ptr %mgr, align 8, !dbg !363
  %worker_id = alloca i64, align 8, !dbg !363
  store i64 %1, ptr %worker_id, align 8, !dbg !363
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !365
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !365
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !365
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !365
  %worker_ids = load i64, ptr %field, align 8, !dbg !365
  %call = call i64 @List.len(i64 %worker_ids), !dbg !365
  %i = alloca i64, align 8, !dbg !365
  store i64 0, ptr %i, align 8, !dbg !365
  br label %for.cond, !dbg !365

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !365
  %cmp = icmp slt i64 %i2, %call, !dbg !365
  br i1 %cmp, label %for.body, label %for.end, !dbg !365

for.body:                                         ; preds = %for.cond
  %mgr3 = load ptr, ptr %mgr, align 8, !dbg !365
  %v.i644 = ptrtoint ptr %mgr3 to i64, !dbg !365
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !365
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !365
  %worker_ids7 = load i64, ptr %field6, align 8, !dbg !365
  %i8 = load i64, ptr %i, align 8, !dbg !365
  %idx = call i64 @List.__index(i64 %worker_ids7, i64 %i8), !dbg !365
  %worker_id9 = load i64, ptr %worker_id, align 8, !dbg !365
  %eq = icmp eq i64 %idx, %worker_id9, !dbg !365
  %eq.i64 = zext i1 %eq to i64, !dbg !365
  %cond = trunc i64 %eq.i64 to i1, !dbg !365
  br i1 %cond, label %then, label %else, !dbg !365

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !366
  %i.next = add i64 %i.cur, 1, !dbg !366
  store i64 %i.next, ptr %i, align 8, !dbg !366
  br label %for.cond, !dbg !366

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !367

then:                                             ; preds = %for.body
  %mgr10 = load ptr, ptr %mgr, align 8, !dbg !366
  %v.i6411 = ptrtoint ptr %mgr10 to i64, !dbg !366
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !366
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !366
  %worker_restart_counts = load i64, ptr %field13, align 8, !dbg !366
  %i14 = load i64, ptr %i, align 8, !dbg !366
  %idx15 = call i64 @List.__index(i64 %worker_restart_counts, i64 %i14), !dbg !366
  ret i64 %idx15, !dbg !366

else:                                             ; preds = %for.body
  br label %merge, !dbg !366

merge:                                            ; preds = %else
  br label %for.inc, !dbg !366
}

define i64 @process_ffi_worker_call_count(ptr %0, i64 %1) !dbg !368 {
entry:
  %mgr = alloca ptr, align 8, !dbg !367
  store ptr %0, ptr %mgr, align 8, !dbg !367
  %worker_id = alloca i64, align 8, !dbg !367
  store i64 %1, ptr %worker_id, align 8, !dbg !367
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !369
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !369
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !369
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !369
  %worker_ids = load i64, ptr %field, align 8, !dbg !369
  %call = call i64 @List.len(i64 %worker_ids), !dbg !369
  %i = alloca i64, align 8, !dbg !369
  store i64 0, ptr %i, align 8, !dbg !369
  br label %for.cond, !dbg !369

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !369
  %cmp = icmp slt i64 %i2, %call, !dbg !369
  br i1 %cmp, label %for.body, label %for.end, !dbg !369

for.body:                                         ; preds = %for.cond
  %mgr3 = load ptr, ptr %mgr, align 8, !dbg !369
  %v.i644 = ptrtoint ptr %mgr3 to i64, !dbg !369
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !369
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !369
  %worker_ids7 = load i64, ptr %field6, align 8, !dbg !369
  %i8 = load i64, ptr %i, align 8, !dbg !369
  %idx = call i64 @List.__index(i64 %worker_ids7, i64 %i8), !dbg !369
  %worker_id9 = load i64, ptr %worker_id, align 8, !dbg !369
  %eq = icmp eq i64 %idx, %worker_id9, !dbg !369
  %eq.i64 = zext i1 %eq to i64, !dbg !369
  %cond = trunc i64 %eq.i64 to i1, !dbg !369
  br i1 %cond, label %then, label %else, !dbg !369

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !370
  %i.next = add i64 %i.cur, 1, !dbg !370
  store i64 %i.next, ptr %i, align 8, !dbg !370
  br label %for.cond, !dbg !370

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !371

then:                                             ; preds = %for.body
  %mgr10 = load ptr, ptr %mgr, align 8, !dbg !370
  %v.i6411 = ptrtoint ptr %mgr10 to i64, !dbg !370
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !370
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !370
  %worker_call_counts = load i64, ptr %field13, align 8, !dbg !370
  %i14 = load i64, ptr %i, align 8, !dbg !370
  %idx15 = call i64 @List.__index(i64 %worker_call_counts, i64 %i14), !dbg !370
  ret i64 %idx15, !dbg !370

else:                                             ; preds = %for.body
  br label %merge, !dbg !370

merge:                                            ; preds = %else
  br label %for.inc, !dbg !370
}

define i64 @process_ffi_worker_last_signal(ptr %0, i64 %1) !dbg !372 {
entry:
  %mgr = alloca ptr, align 8, !dbg !371
  store ptr %0, ptr %mgr, align 8, !dbg !371
  %worker_id = alloca i64, align 8, !dbg !371
  store i64 %1, ptr %worker_id, align 8, !dbg !371
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !373
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !373
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !373
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !373
  %worker_ids = load i64, ptr %field, align 8, !dbg !373
  %call = call i64 @List.len(i64 %worker_ids), !dbg !373
  %i = alloca i64, align 8, !dbg !373
  store i64 0, ptr %i, align 8, !dbg !373
  br label %for.cond, !dbg !373

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !373
  %cmp = icmp slt i64 %i2, %call, !dbg !373
  br i1 %cmp, label %for.body, label %for.end, !dbg !373

for.body:                                         ; preds = %for.cond
  %mgr3 = load ptr, ptr %mgr, align 8, !dbg !373
  %v.i644 = ptrtoint ptr %mgr3 to i64, !dbg !373
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !373
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !373
  %worker_ids7 = load i64, ptr %field6, align 8, !dbg !373
  %i8 = load i64, ptr %i, align 8, !dbg !373
  %idx = call i64 @List.__index(i64 %worker_ids7, i64 %i8), !dbg !373
  %worker_id9 = load i64, ptr %worker_id, align 8, !dbg !373
  %eq = icmp eq i64 %idx, %worker_id9, !dbg !373
  %eq.i64 = zext i1 %eq to i64, !dbg !373
  %cond = trunc i64 %eq.i64 to i1, !dbg !373
  br i1 %cond, label %then, label %else, !dbg !373

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !374
  %i.next = add i64 %i.cur, 1, !dbg !374
  store i64 %i.next, ptr %i, align 8, !dbg !374
  br label %for.cond, !dbg !374

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !375

then:                                             ; preds = %for.body
  %mgr10 = load ptr, ptr %mgr, align 8, !dbg !374
  %v.i6411 = ptrtoint ptr %mgr10 to i64, !dbg !374
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !374
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 5, !dbg !374
  %worker_last_signals = load i64, ptr %field13, align 8, !dbg !374
  %i14 = load i64, ptr %i, align 8, !dbg !374
  %idx15 = call i64 @List.__index(i64 %worker_last_signals, i64 %i14), !dbg !374
  ret i64 %idx15, !dbg !374

else:                                             ; preds = %for.body
  br label %merge, !dbg !374

merge:                                            ; preds = %else
  br label %for.inc, !dbg !374
}

define i1 @process_ffi_is_healthy(ptr %0) !dbg !376 {
entry:
  %mgr = alloca ptr, align 8, !dbg !375
  store ptr %0, ptr %mgr, align 8, !dbg !375
  %call = call i64 @worker_state_code(ptr null), !dbg !379
  %idle_code = alloca i64, align 8, !dbg !379
  store i64 %call, ptr %idle_code, align 8, !dbg !379
    #dbg_declare(ptr %idle_code, !378, !DIExpression(), !380)
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !381
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !381
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !381
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !381
  %worker_states = load i64, ptr %field, align 8, !dbg !381
  %call2 = call i64 @List.len(i64 %worker_states), !dbg !381
  %i = alloca i64, align 8, !dbg !381
  store i64 0, ptr %i, align 8, !dbg !381
  br label %for.cond, !dbg !381

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !381
  %cmp = icmp slt i64 %i3, %call2, !dbg !381
  br i1 %cmp, label %for.body, label %for.end, !dbg !381

for.body:                                         ; preds = %for.cond
  %mgr4 = load ptr, ptr %mgr, align 8, !dbg !381
  %v.i645 = ptrtoint ptr %mgr4 to i64, !dbg !381
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !381
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !381
  %worker_states8 = load i64, ptr %field7, align 8, !dbg !381
  %i9 = load i64, ptr %i, align 8, !dbg !381
  %idx = call i64 @List.__index(i64 %worker_states8, i64 %i9), !dbg !381
  %eq = icmp eq i64 %idx, %call, !dbg !381
  %eq.i64 = zext i1 %eq to i64, !dbg !381
  %cond = trunc i64 %eq.i64 to i1, !dbg !381
  br i1 %cond, label %then, label %else, !dbg !381

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !382
  %i.next = add i64 %i.cur, 1, !dbg !382
  store i64 %i.next, ptr %i, align 8, !dbg !382
  br label %for.cond, !dbg !382

for.end:                                          ; preds = %for.cond
  ret i1 false, !dbg !383

then:                                             ; preds = %for.body
  ret i1 true, !dbg !382

else:                                             ; preds = %for.body
  br label %merge, !dbg !382

merge:                                            ; preds = %else
  br label %for.inc, !dbg !382
}

define i64 @call_result_error_kind(ptr %0) !dbg !384 {
entry:
  %r = alloca ptr, align 8, !dbg !383
  store ptr %0, ptr %r, align 8, !dbg !383
  %r1 = load ptr, ptr %r, align 8, !dbg !385
  %v.i64 = ptrtoint ptr %r1 to i64, !dbg !385
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !385
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !385
  %error_kind = load i64, ptr %field, align 8, !dbg !385
  ret i64 %error_kind, !dbg !385
}

define ptr @call_result_error_message(ptr %0) !dbg !386 {
entry:
  %r = alloca ptr, align 8, !dbg !385
  store ptr %0, ptr %r, align 8, !dbg !385
  %r1 = load ptr, ptr %r, align 8, !dbg !387
  %v.i64 = ptrtoint ptr %r1 to i64, !dbg !387
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !387
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !387
  %error_message = load i64, ptr %field, align 8, !dbg !387
  %ret.ptr = inttoptr i64 %error_message to ptr, !dbg !387
  ret ptr %ret.ptr, !dbg !387
}

define ptr @process_ffi_summary(ptr %0) !dbg !388 {
entry:
  %mgr = alloca ptr, align 8, !dbg !387
  store ptr %0, ptr %mgr, align 8, !dbg !387
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !396
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !396
  %call = call i64 @process_ffi_worker_count(i64 %v.i64), !dbg !396
  %wc = alloca i64, align 8, !dbg !396
  store i64 %call, ptr %wc, align 8, !dbg !396
    #dbg_declare(ptr %wc, !390, !DIExpression(), !397)
  %mgr2 = load ptr, ptr %mgr, align 8, !dbg !398
  %v.i643 = ptrtoint ptr %mgr2 to i64, !dbg !398
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !398
  %call4 = call i64 @process_ffi_active_count(ptr %a.ptr), !dbg !398
  %ac = alloca i64, align 8, !dbg !398
  store i64 %call4, ptr %ac, align 8, !dbg !398
    #dbg_declare(ptr %ac, !391, !DIExpression(), !399)
  %mgr5 = load ptr, ptr %mgr, align 8, !dbg !400
  %v.i646 = ptrtoint ptr %mgr5 to i64, !dbg !400
  %s.ptr = inttoptr i64 %v.i646 to ptr, !dbg !400
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12, !dbg !400
  %total_crashes = load i64, ptr %field, align 8, !dbg !400
  %cc = alloca i64, align 8, !dbg !400
  store i64 %total_crashes, ptr %cc, align 8, !dbg !400
    #dbg_declare(ptr %cc, !392, !DIExpression(), !401)
  %mgr7 = load ptr, ptr %mgr, align 8, !dbg !402
  %v.i648 = ptrtoint ptr %mgr7 to i64, !dbg !402
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !402
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 11, !dbg !402
  %total_calls = load i64, ptr %field10, align 8, !dbg !402
  %tc = alloca i64, align 8, !dbg !402
  store i64 %total_calls, ptr %tc, align 8, !dbg !402
    #dbg_declare(ptr %tc, !393, !DIExpression(), !403)
  %mgr11 = load ptr, ptr %mgr, align 8, !dbg !404
  %v.i6412 = ptrtoint ptr %mgr11 to i64, !dbg !404
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !404
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 13, !dbg !404
  %total_timeouts = load i64, ptr %field14, align 8, !dbg !404
  %to = alloca i64, align 8, !dbg !404
  store i64 %total_timeouts, ptr %to, align 8, !dbg !404
    #dbg_declare(ptr %to, !394, !DIExpression(), !405)
  %mgr15 = load ptr, ptr %mgr, align 8, !dbg !406
  %v.i6416 = ptrtoint ptr %mgr15 to i64, !dbg !406
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !406
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 8, !dbg !406
  %config = load i64, ptr %field18, align 8, !dbg !406
  %s.ptr19 = inttoptr i64 %config to ptr, !dbg !406
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 1, !dbg !406
  %transport = load i64, ptr %field20, align 8, !dbg !406
  %a.ptr21 = inttoptr i64 %transport to ptr, !dbg !406
  %call22 = call ptr @transport_kind_name(ptr %a.ptr21), !dbg !406
  %r.nat = ptrtoint ptr %call22 to i64, !dbg !406
  %tn = alloca i64, align 8, !dbg !406
  store i64 %r.nat, ptr %tn, align 8, !dbg !406
    #dbg_declare(ptr %tn, !395, !DIExpression(), !407)
  %mgr23 = load ptr, ptr %mgr, align 8, !dbg !408
  %field24 = call i64 @ProcessFfiManager.__field_get_pool_name(ptr %mgr23), !dbg !408
  %istr = call ptr @__vela_i64_to_string(i64 %field24), !dbg !408
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !408
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !408
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !408
  %concat25 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !408
  %concat.i6426 = ptrtoint ptr %concat25 to i64, !dbg !408
  %istr27 = call ptr @__vela_i64_to_string(i64 %call), !dbg !408
  %istr.i6428 = ptrtoint ptr %istr27 to i64, !dbg !408
  %concat29 = call ptr @__vela_string_concat(i64 %concat.i6426, i64 %istr.i6428), !dbg !408
  %concat.i6430 = ptrtoint ptr %concat29 to i64, !dbg !408
  %concat31 = call ptr @__vela_string_concat(i64 %concat.i6430, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !408
  %concat.i6432 = ptrtoint ptr %concat31 to i64, !dbg !408
  %istr33 = call ptr @__vela_i64_to_string(i64 %call4), !dbg !408
  %istr.i6434 = ptrtoint ptr %istr33 to i64, !dbg !408
  %concat35 = call ptr @__vela_string_concat(i64 %concat.i6432, i64 %istr.i6434), !dbg !408
  %concat.i6436 = ptrtoint ptr %concat35 to i64, !dbg !408
  %concat37 = call ptr @__vela_string_concat(i64 %concat.i6436, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !408
  %concat.i6438 = ptrtoint ptr %concat37 to i64, !dbg !408
  %istr39 = call ptr @__vela_i64_to_string(i64 %total_calls), !dbg !408
  %istr.i6440 = ptrtoint ptr %istr39 to i64, !dbg !408
  %concat41 = call ptr @__vela_string_concat(i64 %concat.i6438, i64 %istr.i6440), !dbg !408
  %concat.i6442 = ptrtoint ptr %concat41 to i64, !dbg !408
  %concat43 = call ptr @__vela_string_concat(i64 %concat.i6442, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !408
  %concat.i6444 = ptrtoint ptr %concat43 to i64, !dbg !408
  %istr45 = call ptr @__vela_i64_to_string(i64 %total_crashes), !dbg !408
  %istr.i6446 = ptrtoint ptr %istr45 to i64, !dbg !408
  %concat47 = call ptr @__vela_string_concat(i64 %concat.i6444, i64 %istr.i6446), !dbg !408
  %concat.i6448 = ptrtoint ptr %concat47 to i64, !dbg !408
  %concat49 = call ptr @__vela_string_concat(i64 %concat.i6448, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !408
  %concat.i6450 = ptrtoint ptr %concat49 to i64, !dbg !408
  %istr51 = call ptr @__vela_i64_to_string(i64 %total_timeouts), !dbg !408
  %istr.i6452 = ptrtoint ptr %istr51 to i64, !dbg !408
  %concat53 = call ptr @__vela_string_concat(i64 %concat.i6450, i64 %istr.i6452), !dbg !408
  %concat.i6454 = ptrtoint ptr %concat53 to i64, !dbg !408
  %concat55 = call ptr @__vela_string_concat(i64 %concat.i6454, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !408
  %concat.i6456 = ptrtoint ptr %concat55 to i64, !dbg !408
  %concat57 = call ptr @__vela_string_concat(i64 %concat.i6456, i64 %r.nat), !dbg !408
  %concat.i6458 = ptrtoint ptr %concat57 to i64, !dbg !408
  %ret.ptr = inttoptr i64 %concat.i6458 to ptr, !dbg !408
  ret ptr %ret.ptr, !dbg !408
}

declare i64 @process_ffi_worker_count(i64)

declare ptr @__vela_i64_to_string(i64)

declare ptr @__vela_string_concat(ptr, ptr)

define i64 @bool_to_i64(i1 %0) !dbg !409 {
entry:
  %v = alloca i64, align 8, !dbg !408
  %p.nat = zext i1 %0 to i64, !dbg !408
  store i64 %p.nat, ptr %v, align 8, !dbg !408
  %v1 = load i64, ptr %v, align 8, !dbg !408
  %cond = trunc i64 %v1 to i1, !dbg !408
  br i1 %cond, label %then, label %else, !dbg !408

then:                                             ; preds = %entry
  ret i64 1, !dbg !410

else:                                             ; preds = %entry
  br label %merge, !dbg !410

merge:                                            ; preds = %else
  ret i64 0, !dbg !411
}

define ptr @process_ffi_test_pool_lifecycle_report() !dbg !412 {
entry:
  %call = call ptr @worker_config_default(), !dbg !424
  %r.nat = ptrtoint ptr %call to i64, !dbg !424
  %cfg = alloca i64, align 8, !dbg !424
  store i64 %r.nat, ptr %cfg, align 8, !dbg !424
    #dbg_declare(ptr %cfg, !414, !DIExpression(), !425)
  %mgr = alloca ptr, align 8, !dbg !426
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !426
  %call1 = call ptr @process_ffi_manager_new(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), ptr %a.ptr), !dbg !426
  %r.nat2 = ptrtoint ptr %call1 to i64, !dbg !426
  store i64 %r.nat2, ptr %mgr, align 8, !dbg !426
    #dbg_declare(ptr %mgr, !415, !DIExpression(), !427)
  %mgr3 = load ptr, ptr %mgr, align 8, !dbg !428
  %v.i64 = ptrtoint ptr %mgr3 to i64, !dbg !428
  %a.ptr4 = inttoptr i64 %v.i64 to ptr, !dbg !428
  %call5 = call i1 @process_ffi_init_pool(ptr %a.ptr4), !dbg !428
  %p.nat = zext i1 %call5 to i64, !dbg !428
  %a.i1 = trunc i64 %p.nat to i1, !dbg !428
  %call6 = call i64 @bool_to_i64(i1 %a.i1), !dbg !428
  %init_ok = alloca i64, align 8, !dbg !428
  store i64 %call6, ptr %init_ok, align 8, !dbg !428
    #dbg_declare(ptr %init_ok, !416, !DIExpression(), !429)
  %mgr7 = load ptr, ptr %mgr, align 8, !dbg !430
  %v.i648 = ptrtoint ptr %mgr7 to i64, !dbg !430
  %call9 = call i64 @process_ffi_worker_count(i64 %v.i648), !dbg !430
  %workers = alloca i64, align 8, !dbg !430
  store i64 %call9, ptr %workers, align 8, !dbg !430
    #dbg_declare(ptr %workers, !417, !DIExpression(), !431)
  %mgr10 = load ptr, ptr %mgr, align 8, !dbg !432
  %v.i6411 = ptrtoint ptr %mgr10 to i64, !dbg !432
  %a.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !432
  %call13 = call i1 @process_ffi_is_healthy(ptr %a.ptr12), !dbg !432
  %p.nat14 = zext i1 %call13 to i64, !dbg !432
  %a.i115 = trunc i64 %p.nat14 to i1, !dbg !432
  %call16 = call i64 @bool_to_i64(i1 %a.i115), !dbg !432
  %healthy = alloca i64, align 8, !dbg !432
  store i64 %call16, ptr %healthy, align 8, !dbg !432
    #dbg_declare(ptr %healthy, !418, !DIExpression(), !433)
  %mgr17 = load ptr, ptr %mgr, align 8, !dbg !434
  %v.i6418 = ptrtoint ptr %mgr17 to i64, !dbg !434
  %a.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !434
  %call20 = call i1 @process_ffi_init_pool(ptr %a.ptr19), !dbg !434
  %p.nat21 = zext i1 %call20 to i64, !dbg !434
  %eq = icmp eq i64 %p.nat21, 0, !dbg !434
  %eq.i64 = zext i1 %eq to i64, !dbg !434
  %a.i122 = trunc i64 %eq.i64 to i1, !dbg !434
  %call23 = call i64 @bool_to_i64(i1 %a.i122), !dbg !434
  %double_init = alloca i64, align 8, !dbg !434
  store i64 %call23, ptr %double_init, align 8, !dbg !434
    #dbg_declare(ptr %double_init, !419, !DIExpression(), !435)
  %call24 = call ptr @worker_config_strict(i64 0, i64 12, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr)), !dbg !436
  %r.nat25 = ptrtoint ptr %call24 to i64, !dbg !436
  %zero_cfg = alloca i64, align 8, !dbg !436
  store i64 %r.nat25, ptr %zero_cfg, align 8, !dbg !436
    #dbg_declare(ptr %zero_cfg, !420, !DIExpression(), !437)
  %zero_mgr = alloca ptr, align 8, !dbg !438
  %a.ptr26 = inttoptr i64 %r.nat25 to ptr, !dbg !438
  %call27 = call ptr @process_ffi_manager_new(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), ptr %a.ptr26), !dbg !438
  %r.nat28 = ptrtoint ptr %call27 to i64, !dbg !438
  store i64 %r.nat28, ptr %zero_mgr, align 8, !dbg !438
    #dbg_declare(ptr %zero_mgr, !421, !DIExpression(), !439)
  %zero_mgr29 = load ptr, ptr %zero_mgr, align 8, !dbg !440
  %v.i6430 = ptrtoint ptr %zero_mgr29 to i64, !dbg !440
  %a.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !440
  %call32 = call i1 @process_ffi_init_pool(ptr %a.ptr31), !dbg !440
  %p.nat33 = zext i1 %call32 to i64, !dbg !440
  %a.i134 = trunc i64 %p.nat33 to i1, !dbg !440
  %call35 = call i64 @bool_to_i64(i1 %a.i134), !dbg !440
  %zero_init = alloca i64, align 8, !dbg !440
  store i64 %call35, ptr %zero_init, align 8, !dbg !440
    #dbg_declare(ptr %zero_init, !422, !DIExpression(), !441)
  %zero_mgr36 = load ptr, ptr %zero_mgr, align 8, !dbg !442
  %v.i6437 = ptrtoint ptr %zero_mgr36 to i64, !dbg !442
  %call38 = call i64 @process_ffi_worker_count(i64 %v.i6437), !dbg !442
  %zero_workers = alloca i64, align 8, !dbg !442
  store i64 %call38, ptr %zero_workers, align 8, !dbg !442
    #dbg_declare(ptr %zero_workers, !423, !DIExpression(), !443)
  %istr = call ptr @__vela_i64_to_string(i64 %call6), !dbg !444
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !444
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !444
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !444
  %concat39 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !444
  %concat.i6440 = ptrtoint ptr %concat39 to i64, !dbg !444
  %istr41 = call ptr @__vela_i64_to_string(i64 %call9), !dbg !444
  %istr.i6442 = ptrtoint ptr %istr41 to i64, !dbg !444
  %concat43 = call ptr @__vela_string_concat(i64 %concat.i6440, i64 %istr.i6442), !dbg !444
  %concat.i6444 = ptrtoint ptr %concat43 to i64, !dbg !444
  %concat45 = call ptr @__vela_string_concat(i64 %concat.i6444, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !444
  %concat.i6446 = ptrtoint ptr %concat45 to i64, !dbg !444
  %istr47 = call ptr @__vela_i64_to_string(i64 %call16), !dbg !444
  %istr.i6448 = ptrtoint ptr %istr47 to i64, !dbg !444
  %concat49 = call ptr @__vela_string_concat(i64 %concat.i6446, i64 %istr.i6448), !dbg !444
  %concat.i6450 = ptrtoint ptr %concat49 to i64, !dbg !444
  %concat51 = call ptr @__vela_string_concat(i64 %concat.i6450, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !444
  %concat.i6452 = ptrtoint ptr %concat51 to i64, !dbg !444
  %istr53 = call ptr @__vela_i64_to_string(i64 %call23), !dbg !444
  %istr.i6454 = ptrtoint ptr %istr53 to i64, !dbg !444
  %concat55 = call ptr @__vela_string_concat(i64 %concat.i6452, i64 %istr.i6454), !dbg !444
  %concat.i6456 = ptrtoint ptr %concat55 to i64, !dbg !444
  %concat57 = call ptr @__vela_string_concat(i64 %concat.i6456, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !444
  %concat.i6458 = ptrtoint ptr %concat57 to i64, !dbg !444
  %istr59 = call ptr @__vela_i64_to_string(i64 %call35), !dbg !444
  %istr.i6460 = ptrtoint ptr %istr59 to i64, !dbg !444
  %concat61 = call ptr @__vela_string_concat(i64 %concat.i6458, i64 %istr.i6460), !dbg !444
  %concat.i6462 = ptrtoint ptr %concat61 to i64, !dbg !444
  %concat63 = call ptr @__vela_string_concat(i64 %concat.i6462, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !444
  %concat.i6464 = ptrtoint ptr %concat63 to i64, !dbg !444
  %istr65 = call ptr @__vela_i64_to_string(i64 %call38), !dbg !444
  %istr.i6466 = ptrtoint ptr %istr65 to i64, !dbg !444
  %concat67 = call ptr @__vela_string_concat(i64 %concat.i6464, i64 %istr.i6466), !dbg !444
  %concat.i6468 = ptrtoint ptr %concat67 to i64, !dbg !444
  %ret.ptr = inttoptr i64 %concat.i6468 to ptr, !dbg !444
  ret ptr %ret.ptr, !dbg !444
}

define ptr @process_ffi_test_worker_transition_report() !dbg !445 {
entry:
  %mgr = alloca ptr, align 8, !dbg !464
  %call = call ptr @worker_config_default(), !dbg !464
  %r.nat = ptrtoint ptr %call to i64, !dbg !464
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !464
  %call1 = call ptr @process_ffi_manager_new(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr), ptr %a.ptr), !dbg !464
  %r.nat2 = ptrtoint ptr %call1 to i64, !dbg !464
  store i64 %r.nat2, ptr %mgr, align 8, !dbg !464
    #dbg_declare(ptr %mgr, !447, !DIExpression(), !465)
  %mgr3 = load ptr, ptr %mgr, align 8, !dbg !464
  %v.i64 = ptrtoint ptr %mgr3 to i64, !dbg !464
  %a.ptr4 = inttoptr i64 %v.i64 to ptr, !dbg !464
  %call5 = call i1 @process_ffi_init_pool(ptr %a.ptr4), !dbg !464
  %p.nat = zext i1 %call5 to i64, !dbg !464
  %mgr6 = load ptr, ptr %mgr, align 8, !dbg !466
  %v.i647 = ptrtoint ptr %mgr6 to i64, !dbg !466
  %a.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !466
  %call9 = call i64 @process_ffi_find_idle_worker(ptr %a.ptr8), !dbg !466
  %first_idle = alloca i64, align 8, !dbg !466
  store i64 %call9, ptr %first_idle, align 8, !dbg !466
    #dbg_declare(ptr %first_idle, !448, !DIExpression(), !467)
  %mgr10 = load ptr, ptr %mgr, align 8, !dbg !468
  %v.i6411 = ptrtoint ptr %mgr10 to i64, !dbg !468
  %a.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !468
  %call13 = call i1 @process_ffi_mark_busy(ptr %a.ptr12, i64 0), !dbg !468
  %p.nat14 = zext i1 %call13 to i64, !dbg !468
  %a.i1 = trunc i64 %p.nat14 to i1, !dbg !468
  %call15 = call i64 @bool_to_i64(i1 %a.i1), !dbg !468
  %busy_ok = alloca i64, align 8, !dbg !468
  store i64 %call15, ptr %busy_ok, align 8, !dbg !468
    #dbg_declare(ptr %busy_ok, !449, !DIExpression(), !469)
  %mgr16 = load ptr, ptr %mgr, align 8, !dbg !470
  %v.i6417 = ptrtoint ptr %mgr16 to i64, !dbg !470
  %a.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !470
  %call19 = call i64 @process_ffi_worker_state(ptr %a.ptr18, i64 0), !dbg !470
  %a.ptr20 = inttoptr i64 %call19 to ptr, !dbg !470
  %call21 = call ptr @worker_state_name(ptr %a.ptr20), !dbg !470
  %r.nat22 = ptrtoint ptr %call21 to i64, !dbg !470
  %busy_state = alloca i64, align 8, !dbg !470
  store i64 %r.nat22, ptr %busy_state, align 8, !dbg !470
    #dbg_declare(ptr %busy_state, !450, !DIExpression(), !471)
  %mgr23 = load ptr, ptr %mgr, align 8, !dbg !472
  %v.i6424 = ptrtoint ptr %mgr23 to i64, !dbg !472
  %a.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !472
  %call26 = call i64 @process_ffi_worker_call_count(ptr %a.ptr25, i64 0), !dbg !472
  %busy_calls = alloca i64, align 8, !dbg !472
  store i64 %call26, ptr %busy_calls, align 8, !dbg !472
    #dbg_declare(ptr %busy_calls, !451, !DIExpression(), !473)
  %mgr27 = load ptr, ptr %mgr, align 8, !dbg !474
  %v.i6428 = ptrtoint ptr %mgr27 to i64, !dbg !474
  %a.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !474
  %call30 = call i1 @process_ffi_mark_idle(ptr %a.ptr29, i64 0), !dbg !474
  %p.nat31 = zext i1 %call30 to i64, !dbg !474
  %a.i132 = trunc i64 %p.nat31 to i1, !dbg !474
  %call33 = call i64 @bool_to_i64(i1 %a.i132), !dbg !474
  %idle_ok = alloca i64, align 8, !dbg !474
  store i64 %call33, ptr %idle_ok, align 8, !dbg !474
    #dbg_declare(ptr %idle_ok, !452, !DIExpression(), !475)
  %mgr34 = load ptr, ptr %mgr, align 8, !dbg !476
  %v.i6435 = ptrtoint ptr %mgr34 to i64, !dbg !476
  %a.ptr36 = inttoptr i64 %v.i6435 to ptr, !dbg !476
  %call37 = call i64 @process_ffi_worker_state(ptr %a.ptr36, i64 0), !dbg !476
  %a.ptr38 = inttoptr i64 %call37 to ptr, !dbg !476
  %call39 = call ptr @worker_state_name(ptr %a.ptr38), !dbg !476
  %r.nat40 = ptrtoint ptr %call39 to i64, !dbg !476
  %idle_state = alloca i64, align 8, !dbg !476
  store i64 %r.nat40, ptr %idle_state, align 8, !dbg !476
    #dbg_declare(ptr %idle_state, !453, !DIExpression(), !477)
  %mgr41 = load ptr, ptr %mgr, align 8, !dbg !478
  %v.i6442 = ptrtoint ptr %mgr41 to i64, !dbg !478
  %a.ptr43 = inttoptr i64 %v.i6442 to ptr, !dbg !478
  %call44 = call i1 @process_ffi_mark_busy(ptr %a.ptr43, i64 0), !dbg !478
  %p.nat45 = zext i1 %call44 to i64, !dbg !478
  %a.i146 = trunc i64 %p.nat45 to i1, !dbg !478
  %call47 = call i64 @bool_to_i64(i1 %a.i146), !dbg !478
  %busy_again = alloca i64, align 8, !dbg !478
  store i64 %call47, ptr %busy_again, align 8, !dbg !478
    #dbg_declare(ptr %busy_again, !454, !DIExpression(), !479)
  %mgr48 = load ptr, ptr %mgr, align 8, !dbg !480
  %v.i6449 = ptrtoint ptr %mgr48 to i64, !dbg !480
  %a.ptr50 = inttoptr i64 %v.i6449 to ptr, !dbg !480
  %call51 = call ptr @process_ffi_handle_crash(ptr %a.ptr50, i64 0, i64 11), !dbg !480
  %r.nat52 = ptrtoint ptr %call51 to i64, !dbg !480
  %crash = alloca i64, align 8, !dbg !480
  store i64 %r.nat52, ptr %crash, align 8, !dbg !480
    #dbg_declare(ptr %crash, !455, !DIExpression(), !481)
  %s.ptr = inttoptr i64 %r.nat52 to ptr, !dbg !482
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !482
  %error_kind = load i64, ptr %field, align 8, !dbg !482
  %a.ptr53 = inttoptr i64 %error_kind to ptr, !dbg !482
  %call54 = call ptr @process_ffi_error_name(ptr %a.ptr53), !dbg !482
  %r.nat55 = ptrtoint ptr %call54 to i64, !dbg !482
  %crash_kind = alloca i64, align 8, !dbg !482
  store i64 %r.nat55, ptr %crash_kind, align 8, !dbg !482
    #dbg_declare(ptr %crash_kind, !456, !DIExpression(), !483)
  %s.ptr56 = inttoptr i64 %r.nat52 to ptr, !dbg !484
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 2, !dbg !484
  %error_message = load i64, ptr %field57, align 8, !dbg !484
  %streq = call i64 @str_eq(i64 %error_message, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !484
  %a.i158 = trunc i64 %streq to i1, !dbg !484
  %call59 = call i64 @bool_to_i64(i1 %a.i158), !dbg !484
  %crash_msg = alloca i64, align 8, !dbg !484
  store i64 %call59, ptr %crash_msg, align 8, !dbg !484
    #dbg_declare(ptr %crash_msg, !457, !DIExpression(), !485)
  %mgr60 = load ptr, ptr %mgr, align 8, !dbg !486
  %v.i6461 = ptrtoint ptr %mgr60 to i64, !dbg !486
  %call62 = call i64 @process_ffi_crash_count(i64 %v.i6461), !dbg !486
  %crash_count = alloca i64, align 8, !dbg !486
  store i64 %call62, ptr %crash_count, align 8, !dbg !486
    #dbg_declare(ptr %crash_count, !458, !DIExpression(), !487)
  %mgr63 = load ptr, ptr %mgr, align 8, !dbg !488
  %v.i6464 = ptrtoint ptr %mgr63 to i64, !dbg !488
  %a.ptr65 = inttoptr i64 %v.i6464 to ptr, !dbg !488
  %call66 = call i64 @process_ffi_worker_state(ptr %a.ptr65, i64 0), !dbg !488
  %a.ptr67 = inttoptr i64 %call66 to ptr, !dbg !488
  %call68 = call ptr @worker_state_name(ptr %a.ptr67), !dbg !488
  %r.nat69 = ptrtoint ptr %call68 to i64, !dbg !488
  %crash_state = alloca i64, align 8, !dbg !488
  store i64 %r.nat69, ptr %crash_state, align 8, !dbg !488
    #dbg_declare(ptr %crash_state, !459, !DIExpression(), !489)
  %mgr70 = load ptr, ptr %mgr, align 8, !dbg !490
  %v.i6471 = ptrtoint ptr %mgr70 to i64, !dbg !490
  %a.ptr72 = inttoptr i64 %v.i6471 to ptr, !dbg !490
  %call73 = call i1 @process_ffi_restart_worker(ptr %a.ptr72, i64 0), !dbg !490
  %p.nat74 = zext i1 %call73 to i64, !dbg !490
  %a.i175 = trunc i64 %p.nat74 to i1, !dbg !490
  %call76 = call i64 @bool_to_i64(i1 %a.i175), !dbg !490
  %restart_ok = alloca i64, align 8, !dbg !490
  store i64 %call76, ptr %restart_ok, align 8, !dbg !490
    #dbg_declare(ptr %restart_ok, !460, !DIExpression(), !491)
  %mgr77 = load ptr, ptr %mgr, align 8, !dbg !492
  %v.i6478 = ptrtoint ptr %mgr77 to i64, !dbg !492
  %a.ptr79 = inttoptr i64 %v.i6478 to ptr, !dbg !492
  %call80 = call i64 @process_ffi_worker_state(ptr %a.ptr79, i64 0), !dbg !492
  %a.ptr81 = inttoptr i64 %call80 to ptr, !dbg !492
  %call82 = call ptr @worker_state_name(ptr %a.ptr81), !dbg !492
  %r.nat83 = ptrtoint ptr %call82 to i64, !dbg !492
  %restart_state = alloca i64, align 8, !dbg !492
  store i64 %r.nat83, ptr %restart_state, align 8, !dbg !492
    #dbg_declare(ptr %restart_state, !461, !DIExpression(), !493)
  %mgr84 = load ptr, ptr %mgr, align 8, !dbg !494
  %v.i6485 = ptrtoint ptr %mgr84 to i64, !dbg !494
  %a.ptr86 = inttoptr i64 %v.i6485 to ptr, !dbg !494
  %call87 = call i64 @process_ffi_worker_restart_count(ptr %a.ptr86, i64 0), !dbg !494
  %restart_count = alloca i64, align 8, !dbg !494
  store i64 %call87, ptr %restart_count, align 8, !dbg !494
    #dbg_declare(ptr %restart_count, !462, !DIExpression(), !495)
  %mgr88 = load ptr, ptr %mgr, align 8, !dbg !496
  %v.i6489 = ptrtoint ptr %mgr88 to i64, !dbg !496
  %a.ptr90 = inttoptr i64 %v.i6489 to ptr, !dbg !496
  %call91 = call i64 @process_ffi_worker_last_signal(ptr %a.ptr90, i64 0), !dbg !496
  %last_signal = alloca i64, align 8, !dbg !496
  store i64 %call91, ptr %last_signal, align 8, !dbg !496
    #dbg_declare(ptr %last_signal, !463, !DIExpression(), !497)
  %istr = call ptr @__vela_i64_to_string(i64 %call9), !dbg !498
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !498
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !498
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !498
  %concat92 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !498
  %concat.i6493 = ptrtoint ptr %concat92 to i64, !dbg !498
  %istr94 = call ptr @__vela_i64_to_string(i64 %call15), !dbg !498
  %istr.i6495 = ptrtoint ptr %istr94 to i64, !dbg !498
  %concat96 = call ptr @__vela_string_concat(i64 %concat.i6493, i64 %istr.i6495), !dbg !498
  %concat.i6497 = ptrtoint ptr %concat96 to i64, !dbg !498
  %concat98 = call ptr @__vela_string_concat(i64 %concat.i6497, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !498
  %concat.i6499 = ptrtoint ptr %concat98 to i64, !dbg !498
  %concat100 = call ptr @__vela_string_concat(i64 %concat.i6499, i64 %r.nat22), !dbg !498
  %concat.i64101 = ptrtoint ptr %concat100 to i64, !dbg !498
  %concat102 = call ptr @__vela_string_concat(i64 %concat.i64101, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !498
  %concat.i64103 = ptrtoint ptr %concat102 to i64, !dbg !498
  %istr104 = call ptr @__vela_i64_to_string(i64 %call26), !dbg !498
  %istr.i64105 = ptrtoint ptr %istr104 to i64, !dbg !498
  %concat106 = call ptr @__vela_string_concat(i64 %concat.i64103, i64 %istr.i64105), !dbg !498
  %concat.i64107 = ptrtoint ptr %concat106 to i64, !dbg !498
  %concat108 = call ptr @__vela_string_concat(i64 %concat.i64107, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !498
  %concat.i64109 = ptrtoint ptr %concat108 to i64, !dbg !498
  %istr110 = call ptr @__vela_i64_to_string(i64 %call33), !dbg !498
  %istr.i64111 = ptrtoint ptr %istr110 to i64, !dbg !498
  %concat112 = call ptr @__vela_string_concat(i64 %concat.i64109, i64 %istr.i64111), !dbg !498
  %concat.i64113 = ptrtoint ptr %concat112 to i64, !dbg !498
  %concat114 = call ptr @__vela_string_concat(i64 %concat.i64113, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !498
  %concat.i64115 = ptrtoint ptr %concat114 to i64, !dbg !498
  %concat116 = call ptr @__vela_string_concat(i64 %concat.i64115, i64 %r.nat40), !dbg !498
  %concat.i64117 = ptrtoint ptr %concat116 to i64, !dbg !498
  %concat118 = call ptr @__vela_string_concat(i64 %concat.i64117, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !498
  %concat.i64119 = ptrtoint ptr %concat118 to i64, !dbg !498
  %istr120 = call ptr @__vela_i64_to_string(i64 %call47), !dbg !498
  %istr.i64121 = ptrtoint ptr %istr120 to i64, !dbg !498
  %concat122 = call ptr @__vela_string_concat(i64 %concat.i64119, i64 %istr.i64121), !dbg !498
  %concat.i64123 = ptrtoint ptr %concat122 to i64, !dbg !498
  %concat124 = call ptr @__vela_string_concat(i64 %concat.i64123, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !498
  %concat.i64125 = ptrtoint ptr %concat124 to i64, !dbg !498
  %concat126 = call ptr @__vela_string_concat(i64 %concat.i64125, i64 %r.nat55), !dbg !498
  %concat.i64127 = ptrtoint ptr %concat126 to i64, !dbg !498
  %concat128 = call ptr @__vela_string_concat(i64 %concat.i64127, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !498
  %concat.i64129 = ptrtoint ptr %concat128 to i64, !dbg !498
  %istr130 = call ptr @__vela_i64_to_string(i64 %call59), !dbg !498
  %istr.i64131 = ptrtoint ptr %istr130 to i64, !dbg !498
  %concat132 = call ptr @__vela_string_concat(i64 %concat.i64129, i64 %istr.i64131), !dbg !498
  %concat.i64133 = ptrtoint ptr %concat132 to i64, !dbg !498
  %concat134 = call ptr @__vela_string_concat(i64 %concat.i64133, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !498
  %concat.i64135 = ptrtoint ptr %concat134 to i64, !dbg !498
  %istr136 = call ptr @__vela_i64_to_string(i64 %call62), !dbg !498
  %istr.i64137 = ptrtoint ptr %istr136 to i64, !dbg !498
  %concat138 = call ptr @__vela_string_concat(i64 %concat.i64135, i64 %istr.i64137), !dbg !498
  %concat.i64139 = ptrtoint ptr %concat138 to i64, !dbg !498
  %concat140 = call ptr @__vela_string_concat(i64 %concat.i64139, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !498
  %concat.i64141 = ptrtoint ptr %concat140 to i64, !dbg !498
  %concat142 = call ptr @__vela_string_concat(i64 %concat.i64141, i64 %r.nat69), !dbg !498
  %concat.i64143 = ptrtoint ptr %concat142 to i64, !dbg !498
  %concat144 = call ptr @__vela_string_concat(i64 %concat.i64143, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !498
  %concat.i64145 = ptrtoint ptr %concat144 to i64, !dbg !498
  %istr146 = call ptr @__vela_i64_to_string(i64 %call76), !dbg !498
  %istr.i64147 = ptrtoint ptr %istr146 to i64, !dbg !498
  %concat148 = call ptr @__vela_string_concat(i64 %concat.i64145, i64 %istr.i64147), !dbg !498
  %concat.i64149 = ptrtoint ptr %concat148 to i64, !dbg !498
  %concat150 = call ptr @__vela_string_concat(i64 %concat.i64149, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !498
  %concat.i64151 = ptrtoint ptr %concat150 to i64, !dbg !498
  %concat152 = call ptr @__vela_string_concat(i64 %concat.i64151, i64 %r.nat83), !dbg !498
  %concat.i64153 = ptrtoint ptr %concat152 to i64, !dbg !498
  %concat154 = call ptr @__vela_string_concat(i64 %concat.i64153, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !498
  %concat.i64155 = ptrtoint ptr %concat154 to i64, !dbg !498
  %istr156 = call ptr @__vela_i64_to_string(i64 %call87), !dbg !498
  %istr.i64157 = ptrtoint ptr %istr156 to i64, !dbg !498
  %concat158 = call ptr @__vela_string_concat(i64 %concat.i64155, i64 %istr.i64157), !dbg !498
  %concat.i64159 = ptrtoint ptr %concat158 to i64, !dbg !498
  %concat160 = call ptr @__vela_string_concat(i64 %concat.i64159, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !498
  %concat.i64161 = ptrtoint ptr %concat160 to i64, !dbg !498
  %istr162 = call ptr @__vela_i64_to_string(i64 %call91), !dbg !498
  %istr.i64163 = ptrtoint ptr %istr162 to i64, !dbg !498
  %concat164 = call ptr @__vela_string_concat(i64 %concat.i64161, i64 %istr.i64163), !dbg !498
  %concat.i64165 = ptrtoint ptr %concat164 to i64, !dbg !498
  %ret.ptr = inttoptr i64 %concat.i64165 to ptr, !dbg !498
  ret ptr %ret.ptr, !dbg !498
}

declare i64 @process_ffi_crash_count(i64)

define ptr @process_ffi_test_find_idle_report() !dbg !499 {
entry:
  %mgr = alloca ptr, align 8, !dbg !504
  %call = call ptr @worker_config_default(), !dbg !504
  %r.nat = ptrtoint ptr %call to i64, !dbg !504
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !504
  %call1 = call ptr @process_ffi_manager_new(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr), ptr %a.ptr), !dbg !504
  %r.nat2 = ptrtoint ptr %call1 to i64, !dbg !504
  store i64 %r.nat2, ptr %mgr, align 8, !dbg !504
    #dbg_declare(ptr %mgr, !501, !DIExpression(), !505)
  %mgr3 = load ptr, ptr %mgr, align 8, !dbg !504
  %v.i64 = ptrtoint ptr %mgr3 to i64, !dbg !504
  %a.ptr4 = inttoptr i64 %v.i64 to ptr, !dbg !504
  %call5 = call i1 @process_ffi_init_pool(ptr %a.ptr4), !dbg !504
  %p.nat = zext i1 %call5 to i64, !dbg !504
  %mgr6 = load ptr, ptr %mgr, align 8, !dbg !504
  %v.i647 = ptrtoint ptr %mgr6 to i64, !dbg !504
  %a.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !504
  %call9 = call i1 @process_ffi_mark_busy(ptr %a.ptr8, i64 0), !dbg !504
  %p.nat10 = zext i1 %call9 to i64, !dbg !504
  %mgr11 = load ptr, ptr %mgr, align 8, !dbg !506
  %v.i6412 = ptrtoint ptr %mgr11 to i64, !dbg !506
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !506
  %call14 = call i64 @process_ffi_find_idle_worker(ptr %a.ptr13), !dbg !506
  %after_one_busy = alloca i64, align 8, !dbg !506
  store i64 %call14, ptr %after_one_busy, align 8, !dbg !506
    #dbg_declare(ptr %after_one_busy, !502, !DIExpression(), !507)
  %mgr15 = load ptr, ptr %mgr, align 8, !dbg !506
  %v.i6416 = ptrtoint ptr %mgr15 to i64, !dbg !506
  %a.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !506
  %call18 = call i1 @process_ffi_mark_busy(ptr %a.ptr17, i64 1), !dbg !506
  %p.nat19 = zext i1 %call18 to i64, !dbg !506
  %mgr20 = load ptr, ptr %mgr, align 8, !dbg !508
  %v.i6421 = ptrtoint ptr %mgr20 to i64, !dbg !508
  %a.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !508
  %call23 = call i64 @process_ffi_find_idle_worker(ptr %a.ptr22), !dbg !508
  %all_busy = alloca i64, align 8, !dbg !508
  store i64 %call23, ptr %all_busy, align 8, !dbg !508
    #dbg_declare(ptr %all_busy, !503, !DIExpression(), !509)
  %istr = call ptr @__vela_i64_to_string(i64 %call14), !dbg !510
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !510
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !510
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !510
  %concat24 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !510
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !510
  %istr26 = call ptr @__vela_i64_to_string(i64 %call23), !dbg !510
  %istr.i6427 = ptrtoint ptr %istr26 to i64, !dbg !510
  %concat28 = call ptr @__vela_string_concat(i64 %concat.i6425, i64 %istr.i6427), !dbg !510
  %concat.i6429 = ptrtoint ptr %concat28 to i64, !dbg !510
  %ret.ptr = inttoptr i64 %concat.i6429 to ptr, !dbg !510
  ret ptr %ret.ptr, !dbg !510
}

define ptr @process_ffi_test_dispatch_report() !dbg !511 {
entry:
  %pre_mgr = alloca ptr, align 8, !dbg !530
  %call = call ptr @worker_config_default(), !dbg !530
  %r.nat = ptrtoint ptr %call to i64, !dbg !530
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !530
  %call1 = call ptr @process_ffi_manager_new(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64) to ptr), ptr %a.ptr), !dbg !530
  %r.nat2 = ptrtoint ptr %call1 to i64, !dbg !530
  store i64 %r.nat2, ptr %pre_mgr, align 8, !dbg !530
    #dbg_declare(ptr %pre_mgr, !513, !DIExpression(), !531)
  %pre_mgr3 = load ptr, ptr %pre_mgr, align 8, !dbg !532
  %v.i64 = ptrtoint ptr %pre_mgr3 to i64, !dbg !532
  %a.ptr4 = inttoptr i64 %v.i64 to ptr, !dbg !532
  %call5 = call ptr @process_ffi_dispatch0(ptr %a.ptr4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr)), !dbg !532
  %r.nat6 = ptrtoint ptr %call5 to i64, !dbg !532
  %pre = alloca i64, align 8, !dbg !532
  store i64 %r.nat6, ptr %pre, align 8, !dbg !532
    #dbg_declare(ptr %pre, !514, !DIExpression(), !533)
  %s.ptr = inttoptr i64 %r.nat6 to ptr, !dbg !534
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !534
  %error_kind = load i64, ptr %field, align 8, !dbg !534
  %a.ptr7 = inttoptr i64 %error_kind to ptr, !dbg !534
  %call8 = call ptr @process_ffi_error_name(ptr %a.ptr7), !dbg !534
  %r.nat9 = ptrtoint ptr %call8 to i64, !dbg !534
  %pre_kind = alloca i64, align 8, !dbg !534
  store i64 %r.nat9, ptr %pre_kind, align 8, !dbg !534
    #dbg_declare(ptr %pre_kind, !515, !DIExpression(), !535)
  %s.ptr10 = inttoptr i64 %r.nat6 to ptr, !dbg !536
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !536
  %error_message = load i64, ptr %field11, align 8, !dbg !536
  %streq = call i64 @str_eq(i64 %error_message, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !536
  %a.i1 = trunc i64 %streq to i1, !dbg !536
  %call12 = call i64 @bool_to_i64(i1 %a.i1), !dbg !536
  %pre_msg = alloca i64, align 8, !dbg !536
  store i64 %call12, ptr %pre_msg, align 8, !dbg !536
    #dbg_declare(ptr %pre_msg, !516, !DIExpression(), !537)
  %mgr = alloca ptr, align 8, !dbg !538
  %call13 = call ptr @worker_config_default(), !dbg !538
  %r.nat14 = ptrtoint ptr %call13 to i64, !dbg !538
  %a.ptr15 = inttoptr i64 %r.nat14 to ptr, !dbg !538
  %call16 = call ptr @process_ffi_manager_new(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64) to ptr), ptr %a.ptr15), !dbg !538
  %r.nat17 = ptrtoint ptr %call16 to i64, !dbg !538
  store i64 %r.nat17, ptr %mgr, align 8, !dbg !538
    #dbg_declare(ptr %mgr, !517, !DIExpression(), !539)
  %mgr18 = load ptr, ptr %mgr, align 8, !dbg !538
  %v.i6419 = ptrtoint ptr %mgr18 to i64, !dbg !538
  %a.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !538
  %call21 = call i1 @process_ffi_init_pool(ptr %a.ptr20), !dbg !538
  %p.nat = zext i1 %call21 to i64, !dbg !538
  %mgr22 = load ptr, ptr %mgr, align 8, !dbg !540
  %v.i6423 = ptrtoint ptr %mgr22 to i64, !dbg !540
  %a.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !540
  %call25 = call ptr @process_ffi_dispatch0(ptr %a.ptr24, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64) to ptr)), !dbg !540
  %r.nat26 = ptrtoint ptr %call25 to i64, !dbg !540
  %d1 = alloca i64, align 8, !dbg !540
  store i64 %r.nat26, ptr %d1, align 8, !dbg !540
    #dbg_declare(ptr %d1, !518, !DIExpression(), !541)
  %s.ptr27 = inttoptr i64 %r.nat26 to ptr, !dbg !542
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 0, !dbg !542
  %success = load i64, ptr %field28, align 8, !dbg !542
  %a.i129 = trunc i64 %success to i1, !dbg !542
  %call30 = call i64 @bool_to_i64(i1 %a.i129), !dbg !542
  %d1_ok = alloca i64, align 8, !dbg !542
  store i64 %call30, ptr %d1_ok, align 8, !dbg !542
    #dbg_declare(ptr %d1_ok, !519, !DIExpression(), !543)
  %s.ptr31 = inttoptr i64 %r.nat26 to ptr, !dbg !544
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 3, !dbg !544
  %worker_id = load i64, ptr %field32, align 8, !dbg !544
  %d1_worker = alloca i64, align 8, !dbg !544
  store i64 %worker_id, ptr %d1_worker, align 8, !dbg !544
    #dbg_declare(ptr %d1_worker, !520, !DIExpression(), !545)
  %mgr33 = load ptr, ptr %mgr, align 8, !dbg !546
  %v.i6434 = ptrtoint ptr %mgr33 to i64, !dbg !546
  %a.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !546
  %call36 = call i64 @process_ffi_active_count(ptr %a.ptr35), !dbg !546
  %a1 = alloca i64, align 8, !dbg !546
  store i64 %call36, ptr %a1, align 8, !dbg !546
    #dbg_declare(ptr %a1, !521, !DIExpression(), !547)
  %mgr37 = load ptr, ptr %mgr, align 8, !dbg !548
  %v.i6438 = ptrtoint ptr %mgr37 to i64, !dbg !548
  %a.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !548
  %call40 = call ptr @process_ffi_dispatch0(ptr %a.ptr39, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64) to ptr)), !dbg !548
  %r.nat41 = ptrtoint ptr %call40 to i64, !dbg !548
  %d2 = alloca i64, align 8, !dbg !548
  store i64 %r.nat41, ptr %d2, align 8, !dbg !548
    #dbg_declare(ptr %d2, !522, !DIExpression(), !549)
  %s.ptr42 = inttoptr i64 %r.nat41 to ptr, !dbg !550
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 0, !dbg !550
  %success44 = load i64, ptr %field43, align 8, !dbg !550
  %a.i145 = trunc i64 %success44 to i1, !dbg !550
  %call46 = call i64 @bool_to_i64(i1 %a.i145), !dbg !550
  %d2_ok = alloca i64, align 8, !dbg !550
  store i64 %call46, ptr %d2_ok, align 8, !dbg !550
    #dbg_declare(ptr %d2_ok, !523, !DIExpression(), !551)
  %s.ptr47 = inttoptr i64 %r.nat41 to ptr, !dbg !552
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 3, !dbg !552
  %worker_id49 = load i64, ptr %field48, align 8, !dbg !552
  %d2_worker = alloca i64, align 8, !dbg !552
  store i64 %worker_id49, ptr %d2_worker, align 8, !dbg !552
    #dbg_declare(ptr %d2_worker, !524, !DIExpression(), !553)
  %mgr50 = load ptr, ptr %mgr, align 8, !dbg !554
  %v.i6451 = ptrtoint ptr %mgr50 to i64, !dbg !554
  %a.ptr52 = inttoptr i64 %v.i6451 to ptr, !dbg !554
  %call53 = call i64 @process_ffi_active_count(ptr %a.ptr52), !dbg !554
  %a2 = alloca i64, align 8, !dbg !554
  store i64 %call53, ptr %a2, align 8, !dbg !554
    #dbg_declare(ptr %a2, !525, !DIExpression(), !555)
  %mgr54 = load ptr, ptr %mgr, align 8, !dbg !556
  %v.i6455 = ptrtoint ptr %mgr54 to i64, !dbg !556
  %a.ptr56 = inttoptr i64 %v.i6455 to ptr, !dbg !556
  %call57 = call ptr @process_ffi_dispatch0(ptr %a.ptr56, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64) to ptr)), !dbg !556
  %r.nat58 = ptrtoint ptr %call57 to i64, !dbg !556
  %d3 = alloca i64, align 8, !dbg !556
  store i64 %r.nat58, ptr %d3, align 8, !dbg !556
    #dbg_declare(ptr %d3, !526, !DIExpression(), !557)
  %s.ptr59 = inttoptr i64 %r.nat58 to ptr, !dbg !558
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 1, !dbg !558
  %error_kind61 = load i64, ptr %field60, align 8, !dbg !558
  %a.ptr62 = inttoptr i64 %error_kind61 to ptr, !dbg !558
  %call63 = call ptr @process_ffi_error_name(ptr %a.ptr62), !dbg !558
  %r.nat64 = ptrtoint ptr %call63 to i64, !dbg !558
  %d3_kind = alloca i64, align 8, !dbg !558
  store i64 %r.nat64, ptr %d3_kind, align 8, !dbg !558
    #dbg_declare(ptr %d3_kind, !527, !DIExpression(), !559)
  %s.ptr65 = inttoptr i64 %r.nat58 to ptr, !dbg !560
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 2, !dbg !560
  %error_message67 = load i64, ptr %field66, align 8, !dbg !560
  %streq68 = call i64 @str_eq(i64 %error_message67, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !560
  %a.i169 = trunc i64 %streq68 to i1, !dbg !560
  %call70 = call i64 @bool_to_i64(i1 %a.i169), !dbg !560
  %d3_msg = alloca i64, align 8, !dbg !560
  store i64 %call70, ptr %d3_msg, align 8, !dbg !560
    #dbg_declare(ptr %d3_msg, !528, !DIExpression(), !561)
  %mgr71 = load ptr, ptr %mgr, align 8, !dbg !562
  %v.i6472 = ptrtoint ptr %mgr71 to i64, !dbg !562
  %call73 = call i64 @process_ffi_total_calls(i64 %v.i6472), !dbg !562
  %calls = alloca i64, align 8, !dbg !562
  store i64 %call73, ptr %calls, align 8, !dbg !562
    #dbg_declare(ptr %calls, !529, !DIExpression(), !563)
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64), i64 %r.nat9), !dbg !564
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !564
  %concat74 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !564
  %concat.i6475 = ptrtoint ptr %concat74 to i64, !dbg !564
  %istr = call ptr @__vela_i64_to_string(i64 %call12), !dbg !564
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !564
  %concat76 = call ptr @__vela_string_concat(i64 %concat.i6475, i64 %istr.i64), !dbg !564
  %concat.i6477 = ptrtoint ptr %concat76 to i64, !dbg !564
  %concat78 = call ptr @__vela_string_concat(i64 %concat.i6477, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !564
  %concat.i6479 = ptrtoint ptr %concat78 to i64, !dbg !564
  %istr80 = call ptr @__vela_i64_to_string(i64 %call30), !dbg !564
  %istr.i6481 = ptrtoint ptr %istr80 to i64, !dbg !564
  %concat82 = call ptr @__vela_string_concat(i64 %concat.i6479, i64 %istr.i6481), !dbg !564
  %concat.i6483 = ptrtoint ptr %concat82 to i64, !dbg !564
  %concat84 = call ptr @__vela_string_concat(i64 %concat.i6483, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !564
  %concat.i6485 = ptrtoint ptr %concat84 to i64, !dbg !564
  %istr86 = call ptr @__vela_i64_to_string(i64 %worker_id), !dbg !564
  %istr.i6487 = ptrtoint ptr %istr86 to i64, !dbg !564
  %concat88 = call ptr @__vela_string_concat(i64 %concat.i6485, i64 %istr.i6487), !dbg !564
  %concat.i6489 = ptrtoint ptr %concat88 to i64, !dbg !564
  %concat90 = call ptr @__vela_string_concat(i64 %concat.i6489, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !564
  %concat.i6491 = ptrtoint ptr %concat90 to i64, !dbg !564
  %istr92 = call ptr @__vela_i64_to_string(i64 %call36), !dbg !564
  %istr.i6493 = ptrtoint ptr %istr92 to i64, !dbg !564
  %concat94 = call ptr @__vela_string_concat(i64 %concat.i6491, i64 %istr.i6493), !dbg !564
  %concat.i6495 = ptrtoint ptr %concat94 to i64, !dbg !564
  %concat96 = call ptr @__vela_string_concat(i64 %concat.i6495, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !564
  %concat.i6497 = ptrtoint ptr %concat96 to i64, !dbg !564
  %istr98 = call ptr @__vela_i64_to_string(i64 %call46), !dbg !564
  %istr.i6499 = ptrtoint ptr %istr98 to i64, !dbg !564
  %concat100 = call ptr @__vela_string_concat(i64 %concat.i6497, i64 %istr.i6499), !dbg !564
  %concat.i64101 = ptrtoint ptr %concat100 to i64, !dbg !564
  %concat102 = call ptr @__vela_string_concat(i64 %concat.i64101, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !564
  %concat.i64103 = ptrtoint ptr %concat102 to i64, !dbg !564
  %istr104 = call ptr @__vela_i64_to_string(i64 %worker_id49), !dbg !564
  %istr.i64105 = ptrtoint ptr %istr104 to i64, !dbg !564
  %concat106 = call ptr @__vela_string_concat(i64 %concat.i64103, i64 %istr.i64105), !dbg !564
  %concat.i64107 = ptrtoint ptr %concat106 to i64, !dbg !564
  %concat108 = call ptr @__vela_string_concat(i64 %concat.i64107, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !564
  %concat.i64109 = ptrtoint ptr %concat108 to i64, !dbg !564
  %istr110 = call ptr @__vela_i64_to_string(i64 %call53), !dbg !564
  %istr.i64111 = ptrtoint ptr %istr110 to i64, !dbg !564
  %concat112 = call ptr @__vela_string_concat(i64 %concat.i64109, i64 %istr.i64111), !dbg !564
  %concat.i64113 = ptrtoint ptr %concat112 to i64, !dbg !564
  %concat114 = call ptr @__vela_string_concat(i64 %concat.i64113, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !564
  %concat.i64115 = ptrtoint ptr %concat114 to i64, !dbg !564
  %concat116 = call ptr @__vela_string_concat(i64 %concat.i64115, i64 %r.nat64), !dbg !564
  %concat.i64117 = ptrtoint ptr %concat116 to i64, !dbg !564
  %concat118 = call ptr @__vela_string_concat(i64 %concat.i64117, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !564
  %concat.i64119 = ptrtoint ptr %concat118 to i64, !dbg !564
  %istr120 = call ptr @__vela_i64_to_string(i64 %call70), !dbg !564
  %istr.i64121 = ptrtoint ptr %istr120 to i64, !dbg !564
  %concat122 = call ptr @__vela_string_concat(i64 %concat.i64119, i64 %istr.i64121), !dbg !564
  %concat.i64123 = ptrtoint ptr %concat122 to i64, !dbg !564
  %concat124 = call ptr @__vela_string_concat(i64 %concat.i64123, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !564
  %concat.i64125 = ptrtoint ptr %concat124 to i64, !dbg !564
  %istr126 = call ptr @__vela_i64_to_string(i64 %call73), !dbg !564
  %istr.i64127 = ptrtoint ptr %istr126 to i64, !dbg !564
  %concat128 = call ptr @__vela_string_concat(i64 %concat.i64125, i64 %istr.i64127), !dbg !564
  %concat.i64129 = ptrtoint ptr %concat128 to i64, !dbg !564
  %ret.ptr = inttoptr i64 %concat.i64129 to ptr, !dbg !564
  ret ptr %ret.ptr, !dbg !564
}

declare i64 @process_ffi_total_calls(i64)

define ptr @process_ffi_test_crash_limit_report() !dbg !565 {
entry:
  %mgr = alloca ptr, align 8, !dbg !573
  %call = call ptr @worker_config_default(), !dbg !573
  %r.nat = ptrtoint ptr %call to i64, !dbg !573
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !573
  %call1 = call ptr @process_ffi_manager_new(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64) to ptr), ptr %a.ptr), !dbg !573
  %r.nat2 = ptrtoint ptr %call1 to i64, !dbg !573
  store i64 %r.nat2, ptr %mgr, align 8, !dbg !573
    #dbg_declare(ptr %mgr, !567, !DIExpression(), !574)
  %mgr3 = load ptr, ptr %mgr, align 8, !dbg !573
  %v.i64 = ptrtoint ptr %mgr3 to i64, !dbg !573
  %a.ptr4 = inttoptr i64 %v.i64 to ptr, !dbg !573
  %call5 = call i1 @process_ffi_init_pool(ptr %a.ptr4), !dbg !573
  %p.nat = zext i1 %call5 to i64, !dbg !573
  %mgr6 = load ptr, ptr %mgr, align 8, !dbg !573
  %v.i647 = ptrtoint ptr %mgr6 to i64, !dbg !573
  %a.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !573
  %call9 = call i1 @process_ffi_mark_busy(ptr %a.ptr8, i64 0), !dbg !573
  %p.nat10 = zext i1 %call9 to i64, !dbg !573
  %mgr11 = load ptr, ptr %mgr, align 8, !dbg !573
  %v.i6412 = ptrtoint ptr %mgr11 to i64, !dbg !573
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !573
  %call14 = call ptr @process_ffi_handle_crash(ptr %a.ptr13, i64 0, i64 9), !dbg !573
  %r.nat15 = ptrtoint ptr %call14 to i64, !dbg !573
  %mgr16 = load ptr, ptr %mgr, align 8, !dbg !573
  %v.i6417 = ptrtoint ptr %mgr16 to i64, !dbg !573
  %a.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !573
  %call19 = call i1 @process_ffi_restart_worker(ptr %a.ptr18, i64 0), !dbg !573
  %p.nat20 = zext i1 %call19 to i64, !dbg !573
  %mgr21 = load ptr, ptr %mgr, align 8, !dbg !573
  %v.i6422 = ptrtoint ptr %mgr21 to i64, !dbg !573
  %a.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !573
  %call24 = call i1 @process_ffi_mark_busy(ptr %a.ptr23, i64 0), !dbg !573
  %p.nat25 = zext i1 %call24 to i64, !dbg !573
  %mgr26 = load ptr, ptr %mgr, align 8, !dbg !573
  %v.i6427 = ptrtoint ptr %mgr26 to i64, !dbg !573
  %a.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !573
  %call29 = call ptr @process_ffi_handle_crash(ptr %a.ptr28, i64 0, i64 9), !dbg !573
  %r.nat30 = ptrtoint ptr %call29 to i64, !dbg !573
  %mgr31 = load ptr, ptr %mgr, align 8, !dbg !573
  %v.i6432 = ptrtoint ptr %mgr31 to i64, !dbg !573
  %a.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !573
  %call34 = call i1 @process_ffi_restart_worker(ptr %a.ptr33, i64 0), !dbg !573
  %p.nat35 = zext i1 %call34 to i64, !dbg !573
  %mgr36 = load ptr, ptr %mgr, align 8, !dbg !573
  %v.i6437 = ptrtoint ptr %mgr36 to i64, !dbg !573
  %a.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !573
  %call39 = call i1 @process_ffi_mark_busy(ptr %a.ptr38, i64 0), !dbg !573
  %p.nat40 = zext i1 %call39 to i64, !dbg !573
  %mgr41 = load ptr, ptr %mgr, align 8, !dbg !573
  %v.i6442 = ptrtoint ptr %mgr41 to i64, !dbg !573
  %a.ptr43 = inttoptr i64 %v.i6442 to ptr, !dbg !573
  %call44 = call ptr @process_ffi_handle_crash(ptr %a.ptr43, i64 0, i64 9), !dbg !573
  %r.nat45 = ptrtoint ptr %call44 to i64, !dbg !573
  %mgr46 = load ptr, ptr %mgr, align 8, !dbg !573
  %v.i6447 = ptrtoint ptr %mgr46 to i64, !dbg !573
  %a.ptr48 = inttoptr i64 %v.i6447 to ptr, !dbg !573
  %call49 = call i1 @process_ffi_restart_worker(ptr %a.ptr48, i64 0), !dbg !573
  %p.nat50 = zext i1 %call49 to i64, !dbg !573
  %mgr51 = load ptr, ptr %mgr, align 8, !dbg !573
  %v.i6452 = ptrtoint ptr %mgr51 to i64, !dbg !573
  %a.ptr53 = inttoptr i64 %v.i6452 to ptr, !dbg !573
  %call54 = call i1 @process_ffi_mark_busy(ptr %a.ptr53, i64 0), !dbg !573
  %p.nat55 = zext i1 %call54 to i64, !dbg !573
  %mgr56 = load ptr, ptr %mgr, align 8, !dbg !575
  %v.i6457 = ptrtoint ptr %mgr56 to i64, !dbg !575
  %a.ptr58 = inttoptr i64 %v.i6457 to ptr, !dbg !575
  %call59 = call ptr @process_ffi_handle_crash(ptr %a.ptr58, i64 0, i64 9), !dbg !575
  %r.nat60 = ptrtoint ptr %call59 to i64, !dbg !575
  %limit = alloca i64, align 8, !dbg !575
  store i64 %r.nat60, ptr %limit, align 8, !dbg !575
    #dbg_declare(ptr %limit, !568, !DIExpression(), !576)
  %s.ptr = inttoptr i64 %r.nat60 to ptr, !dbg !577
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !577
  %error_kind = load i64, ptr %field, align 8, !dbg !577
  %a.ptr61 = inttoptr i64 %error_kind to ptr, !dbg !577
  %call62 = call ptr @process_ffi_error_name(ptr %a.ptr61), !dbg !577
  %r.nat63 = ptrtoint ptr %call62 to i64, !dbg !577
  %kind = alloca i64, align 8, !dbg !577
  store i64 %r.nat63, ptr %kind, align 8, !dbg !577
    #dbg_declare(ptr %kind, !569, !DIExpression(), !578)
  %mgr64 = load ptr, ptr %mgr, align 8, !dbg !579
  %v.i6465 = ptrtoint ptr %mgr64 to i64, !dbg !579
  %call66 = call i64 @process_ffi_crash_count(i64 %v.i6465), !dbg !579
  %count = alloca i64, align 8, !dbg !579
  store i64 %call66, ptr %count, align 8, !dbg !579
    #dbg_declare(ptr %count, !570, !DIExpression(), !580)
  %mgr67 = load ptr, ptr %mgr, align 8, !dbg !581
  %v.i6468 = ptrtoint ptr %mgr67 to i64, !dbg !581
  %a.ptr69 = inttoptr i64 %v.i6468 to ptr, !dbg !581
  %call70 = call i64 @process_ffi_worker_state(ptr %a.ptr69, i64 0), !dbg !581
  %a.ptr71 = inttoptr i64 %call70 to ptr, !dbg !581
  %call72 = call ptr @worker_state_name(ptr %a.ptr71), !dbg !581
  %r.nat73 = ptrtoint ptr %call72 to i64, !dbg !581
  %state = alloca i64, align 8, !dbg !581
  store i64 %r.nat73, ptr %state, align 8, !dbg !581
    #dbg_declare(ptr %state, !571, !DIExpression(), !582)
  %mgr74 = load ptr, ptr %mgr, align 8, !dbg !583
  %v.i6475 = ptrtoint ptr %mgr74 to i64, !dbg !583
  %a.ptr76 = inttoptr i64 %v.i6475 to ptr, !dbg !583
  %call77 = call i64 @process_ffi_worker_restart_count(ptr %a.ptr76, i64 0), !dbg !583
  %restarts = alloca i64, align 8, !dbg !583
  store i64 %call77, ptr %restarts, align 8, !dbg !583
    #dbg_declare(ptr %restarts, !572, !DIExpression(), !584)
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64), i64 %r.nat63), !dbg !585
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !585
  %concat78 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !585
  %concat.i6479 = ptrtoint ptr %concat78 to i64, !dbg !585
  %istr = call ptr @__vela_i64_to_string(i64 %call66), !dbg !585
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !585
  %concat80 = call ptr @__vela_string_concat(i64 %concat.i6479, i64 %istr.i64), !dbg !585
  %concat.i6481 = ptrtoint ptr %concat80 to i64, !dbg !585
  %concat82 = call ptr @__vela_string_concat(i64 %concat.i6481, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !585
  %concat.i6483 = ptrtoint ptr %concat82 to i64, !dbg !585
  %concat84 = call ptr @__vela_string_concat(i64 %concat.i6483, i64 %r.nat73), !dbg !585
  %concat.i6485 = ptrtoint ptr %concat84 to i64, !dbg !585
  %concat86 = call ptr @__vela_string_concat(i64 %concat.i6485, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !585
  %concat.i6487 = ptrtoint ptr %concat86 to i64, !dbg !585
  %istr88 = call ptr @__vela_i64_to_string(i64 %call77), !dbg !585
  %istr.i6489 = ptrtoint ptr %istr88 to i64, !dbg !585
  %concat90 = call ptr @__vela_string_concat(i64 %concat.i6487, i64 %istr.i6489), !dbg !585
  %concat.i6491 = ptrtoint ptr %concat90 to i64, !dbg !585
  %ret.ptr = inttoptr i64 %concat.i6491 to ptr, !dbg !585
  ret ptr %ret.ptr, !dbg !585
}

define ptr @process_ffi_test_timeout_report() !dbg !586 {
entry:
  %mgr = alloca ptr, align 8, !dbg !598
  %call = call ptr @worker_config_default(), !dbg !598
  %r.nat = ptrtoint ptr %call to i64, !dbg !598
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !598
  %call1 = call ptr @process_ffi_manager_new(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64) to ptr), ptr %a.ptr), !dbg !598
  %r.nat2 = ptrtoint ptr %call1 to i64, !dbg !598
  store i64 %r.nat2, ptr %mgr, align 8, !dbg !598
    #dbg_declare(ptr %mgr, !588, !DIExpression(), !599)
  %mgr3 = load ptr, ptr %mgr, align 8, !dbg !598
  %v.i64 = ptrtoint ptr %mgr3 to i64, !dbg !598
  %a.ptr4 = inttoptr i64 %v.i64 to ptr, !dbg !598
  %call5 = call i1 @process_ffi_init_pool(ptr %a.ptr4), !dbg !598
  %p.nat = zext i1 %call5 to i64, !dbg !598
  %mgr6 = load ptr, ptr %mgr, align 8, !dbg !598
  %v.i647 = ptrtoint ptr %mgr6 to i64, !dbg !598
  %a.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !598
  %call9 = call i1 @process_ffi_mark_busy(ptr %a.ptr8, i64 0), !dbg !598
  %p.nat10 = zext i1 %call9 to i64, !dbg !598
  %mgr11 = load ptr, ptr %mgr, align 8, !dbg !600
  %v.i6412 = ptrtoint ptr %mgr11 to i64, !dbg !600
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !600
  %call14 = call ptr @process_ffi_handle_timeout(ptr %a.ptr13, i64 0), !dbg !600
  %r.nat15 = ptrtoint ptr %call14 to i64, !dbg !600
  %first = alloca i64, align 8, !dbg !600
  store i64 %r.nat15, ptr %first, align 8, !dbg !600
    #dbg_declare(ptr %first, !589, !DIExpression(), !601)
  %s.ptr = inttoptr i64 %r.nat15 to ptr, !dbg !602
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !602
  %error_kind = load i64, ptr %field, align 8, !dbg !602
  %a.ptr16 = inttoptr i64 %error_kind to ptr, !dbg !602
  %call17 = call ptr @process_ffi_error_name(ptr %a.ptr16), !dbg !602
  %r.nat18 = ptrtoint ptr %call17 to i64, !dbg !602
  %kind1 = alloca i64, align 8, !dbg !602
  store i64 %r.nat18, ptr %kind1, align 8, !dbg !602
    #dbg_declare(ptr %kind1, !590, !DIExpression(), !603)
  %mgr19 = load ptr, ptr %mgr, align 8, !dbg !604
  %v.i6420 = ptrtoint ptr %mgr19 to i64, !dbg !604
  %a.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !604
  %call22 = call i64 @process_ffi_worker_state(ptr %a.ptr21, i64 0), !dbg !604
  %a.ptr23 = inttoptr i64 %call22 to ptr, !dbg !604
  %call24 = call ptr @worker_state_name(ptr %a.ptr23), !dbg !604
  %r.nat25 = ptrtoint ptr %call24 to i64, !dbg !604
  %state1 = alloca i64, align 8, !dbg !604
  store i64 %r.nat25, ptr %state1, align 8, !dbg !604
    #dbg_declare(ptr %state1, !591, !DIExpression(), !605)
  %mgr26 = load ptr, ptr %mgr, align 8, !dbg !606
  %v.i6427 = ptrtoint ptr %mgr26 to i64, !dbg !606
  %call28 = call i64 @process_ffi_timeout_count(i64 %v.i6427), !dbg !606
  %count1 = alloca i64, align 8, !dbg !606
  store i64 %call28, ptr %count1, align 8, !dbg !606
    #dbg_declare(ptr %count1, !592, !DIExpression(), !607)
  %mgr29 = load ptr, ptr %mgr, align 8, !dbg !608
  %v.i6430 = ptrtoint ptr %mgr29 to i64, !dbg !608
  %a.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !608
  %call32 = call i1 @process_ffi_restart_worker(ptr %a.ptr31, i64 0), !dbg !608
  %p.nat33 = zext i1 %call32 to i64, !dbg !608
  %a.i1 = trunc i64 %p.nat33 to i1, !dbg !608
  %call34 = call i64 @bool_to_i64(i1 %a.i1), !dbg !608
  %restart = alloca i64, align 8, !dbg !608
  store i64 %call34, ptr %restart, align 8, !dbg !608
    #dbg_declare(ptr %restart, !593, !DIExpression(), !609)
  %mgr35 = load ptr, ptr %mgr, align 8, !dbg !608
  %v.i6436 = ptrtoint ptr %mgr35 to i64, !dbg !608
  %a.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !608
  %call38 = call i1 @process_ffi_mark_busy(ptr %a.ptr37, i64 0), !dbg !608
  %p.nat39 = zext i1 %call38 to i64, !dbg !608
  %mgr40 = load ptr, ptr %mgr, align 8, !dbg !608
  %v.i6441 = ptrtoint ptr %mgr40 to i64, !dbg !608
  %a.ptr42 = inttoptr i64 %v.i6441 to ptr, !dbg !608
  %call43 = call ptr @process_ffi_handle_timeout(ptr %a.ptr42, i64 0), !dbg !608
  %r.nat44 = ptrtoint ptr %call43 to i64, !dbg !608
  %mgr45 = load ptr, ptr %mgr, align 8, !dbg !608
  %v.i6446 = ptrtoint ptr %mgr45 to i64, !dbg !608
  %a.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !608
  %call48 = call i1 @process_ffi_restart_worker(ptr %a.ptr47, i64 0), !dbg !608
  %p.nat49 = zext i1 %call48 to i64, !dbg !608
  %mgr50 = load ptr, ptr %mgr, align 8, !dbg !608
  %v.i6451 = ptrtoint ptr %mgr50 to i64, !dbg !608
  %a.ptr52 = inttoptr i64 %v.i6451 to ptr, !dbg !608
  %call53 = call i1 @process_ffi_mark_busy(ptr %a.ptr52, i64 0), !dbg !608
  %p.nat54 = zext i1 %call53 to i64, !dbg !608
  %mgr55 = load ptr, ptr %mgr, align 8, !dbg !608
  %v.i6456 = ptrtoint ptr %mgr55 to i64, !dbg !608
  %a.ptr57 = inttoptr i64 %v.i6456 to ptr, !dbg !608
  %call58 = call ptr @process_ffi_handle_timeout(ptr %a.ptr57, i64 0), !dbg !608
  %r.nat59 = ptrtoint ptr %call58 to i64, !dbg !608
  %mgr60 = load ptr, ptr %mgr, align 8, !dbg !608
  %v.i6461 = ptrtoint ptr %mgr60 to i64, !dbg !608
  %a.ptr62 = inttoptr i64 %v.i6461 to ptr, !dbg !608
  %call63 = call i1 @process_ffi_restart_worker(ptr %a.ptr62, i64 0), !dbg !608
  %p.nat64 = zext i1 %call63 to i64, !dbg !608
  %mgr65 = load ptr, ptr %mgr, align 8, !dbg !608
  %v.i6466 = ptrtoint ptr %mgr65 to i64, !dbg !608
  %a.ptr67 = inttoptr i64 %v.i6466 to ptr, !dbg !608
  %call68 = call i1 @process_ffi_mark_busy(ptr %a.ptr67, i64 0), !dbg !608
  %p.nat69 = zext i1 %call68 to i64, !dbg !608
  %mgr70 = load ptr, ptr %mgr, align 8, !dbg !610
  %v.i6471 = ptrtoint ptr %mgr70 to i64, !dbg !610
  %a.ptr72 = inttoptr i64 %v.i6471 to ptr, !dbg !610
  %call73 = call ptr @process_ffi_handle_timeout(ptr %a.ptr72, i64 0), !dbg !610
  %r.nat74 = ptrtoint ptr %call73 to i64, !dbg !610
  %limit = alloca i64, align 8, !dbg !610
  store i64 %r.nat74, ptr %limit, align 8, !dbg !610
    #dbg_declare(ptr %limit, !594, !DIExpression(), !611)
  %s.ptr75 = inttoptr i64 %r.nat74 to ptr, !dbg !612
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 1, !dbg !612
  %error_kind77 = load i64, ptr %field76, align 8, !dbg !612
  %a.ptr78 = inttoptr i64 %error_kind77 to ptr, !dbg !612
  %call79 = call ptr @process_ffi_error_name(ptr %a.ptr78), !dbg !612
  %r.nat80 = ptrtoint ptr %call79 to i64, !dbg !612
  %limit_kind = alloca i64, align 8, !dbg !612
  store i64 %r.nat80, ptr %limit_kind, align 8, !dbg !612
    #dbg_declare(ptr %limit_kind, !595, !DIExpression(), !613)
  %mgr81 = load ptr, ptr %mgr, align 8, !dbg !614
  %v.i6482 = ptrtoint ptr %mgr81 to i64, !dbg !614
  %call83 = call i64 @process_ffi_timeout_count(i64 %v.i6482), !dbg !614
  %limit_count = alloca i64, align 8, !dbg !614
  store i64 %call83, ptr %limit_count, align 8, !dbg !614
    #dbg_declare(ptr %limit_count, !596, !DIExpression(), !615)
  %mgr84 = load ptr, ptr %mgr, align 8, !dbg !616
  %v.i6485 = ptrtoint ptr %mgr84 to i64, !dbg !616
  %a.ptr86 = inttoptr i64 %v.i6485 to ptr, !dbg !616
  %call87 = call i64 @process_ffi_worker_state(ptr %a.ptr86, i64 0), !dbg !616
  %a.ptr88 = inttoptr i64 %call87 to ptr, !dbg !616
  %call89 = call ptr @worker_state_name(ptr %a.ptr88), !dbg !616
  %r.nat90 = ptrtoint ptr %call89 to i64, !dbg !616
  %limit_state = alloca i64, align 8, !dbg !616
  store i64 %r.nat90, ptr %limit_state, align 8, !dbg !616
    #dbg_declare(ptr %limit_state, !597, !DIExpression(), !617)
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64), i64 %r.nat18), !dbg !618
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !618
  %concat91 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !618
  %concat.i6492 = ptrtoint ptr %concat91 to i64, !dbg !618
  %concat93 = call ptr @__vela_string_concat(i64 %concat.i6492, i64 %r.nat25), !dbg !618
  %concat.i6494 = ptrtoint ptr %concat93 to i64, !dbg !618
  %concat95 = call ptr @__vela_string_concat(i64 %concat.i6494, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !618
  %concat.i6496 = ptrtoint ptr %concat95 to i64, !dbg !618
  %istr = call ptr @__vela_i64_to_string(i64 %call28), !dbg !618
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !618
  %concat97 = call ptr @__vela_string_concat(i64 %concat.i6496, i64 %istr.i64), !dbg !618
  %concat.i6498 = ptrtoint ptr %concat97 to i64, !dbg !618
  %concat99 = call ptr @__vela_string_concat(i64 %concat.i6498, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !618
  %concat.i64100 = ptrtoint ptr %concat99 to i64, !dbg !618
  %istr101 = call ptr @__vela_i64_to_string(i64 %call34), !dbg !618
  %istr.i64102 = ptrtoint ptr %istr101 to i64, !dbg !618
  %concat103 = call ptr @__vela_string_concat(i64 %concat.i64100, i64 %istr.i64102), !dbg !618
  %concat.i64104 = ptrtoint ptr %concat103 to i64, !dbg !618
  %concat105 = call ptr @__vela_string_concat(i64 %concat.i64104, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !618
  %concat.i64106 = ptrtoint ptr %concat105 to i64, !dbg !618
  %concat107 = call ptr @__vela_string_concat(i64 %concat.i64106, i64 %r.nat80), !dbg !618
  %concat.i64108 = ptrtoint ptr %concat107 to i64, !dbg !618
  %concat109 = call ptr @__vela_string_concat(i64 %concat.i64108, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64)), !dbg !618
  %concat.i64110 = ptrtoint ptr %concat109 to i64, !dbg !618
  %istr111 = call ptr @__vela_i64_to_string(i64 %call83), !dbg !618
  %istr.i64112 = ptrtoint ptr %istr111 to i64, !dbg !618
  %concat113 = call ptr @__vela_string_concat(i64 %concat.i64110, i64 %istr.i64112), !dbg !618
  %concat.i64114 = ptrtoint ptr %concat113 to i64, !dbg !618
  %concat115 = call ptr @__vela_string_concat(i64 %concat.i64114, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64)), !dbg !618
  %concat.i64116 = ptrtoint ptr %concat115 to i64, !dbg !618
  %concat117 = call ptr @__vela_string_concat(i64 %concat.i64116, i64 %r.nat90), !dbg !618
  %concat.i64118 = ptrtoint ptr %concat117 to i64, !dbg !618
  %ret.ptr = inttoptr i64 %concat.i64118 to ptr, !dbg !618
  ret ptr %ret.ptr, !dbg !618
}

declare i64 @process_ffi_timeout_count(i64)

define ptr @process_ffi_test_health_report() !dbg !619 {
entry:
  %mgr = alloca ptr, align 8, !dbg !625
  %call = call ptr @worker_config_default(), !dbg !625
  %r.nat = ptrtoint ptr %call to i64, !dbg !625
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !625
  %call1 = call ptr @process_ffi_manager_new(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64) to ptr), ptr %a.ptr), !dbg !625
  %r.nat2 = ptrtoint ptr %call1 to i64, !dbg !625
  store i64 %r.nat2, ptr %mgr, align 8, !dbg !625
    #dbg_declare(ptr %mgr, !621, !DIExpression(), !626)
  %mgr3 = load ptr, ptr %mgr, align 8, !dbg !625
  %v.i64 = ptrtoint ptr %mgr3 to i64, !dbg !625
  %a.ptr4 = inttoptr i64 %v.i64 to ptr, !dbg !625
  %call5 = call i1 @process_ffi_init_pool(ptr %a.ptr4), !dbg !625
  %p.nat = zext i1 %call5 to i64, !dbg !625
  %mgr6 = load ptr, ptr %mgr, align 8, !dbg !627
  %v.i647 = ptrtoint ptr %mgr6 to i64, !dbg !627
  %a.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !627
  %call9 = call i1 @process_ffi_is_healthy(ptr %a.ptr8), !dbg !627
  %p.nat10 = zext i1 %call9 to i64, !dbg !627
  %a.i1 = trunc i64 %p.nat10 to i1, !dbg !627
  %call11 = call i64 @bool_to_i64(i1 %a.i1), !dbg !627
  %initial = alloca i64, align 8, !dbg !627
  store i64 %call11, ptr %initial, align 8, !dbg !627
    #dbg_declare(ptr %initial, !622, !DIExpression(), !628)
  %mgr12 = load ptr, ptr %mgr, align 8, !dbg !627
  %v.i6413 = ptrtoint ptr %mgr12 to i64, !dbg !627
  %a.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !627
  %call15 = call i1 @process_ffi_mark_busy(ptr %a.ptr14, i64 0), !dbg !627
  %p.nat16 = zext i1 %call15 to i64, !dbg !627
  %mgr17 = load ptr, ptr %mgr, align 8, !dbg !627
  %v.i6418 = ptrtoint ptr %mgr17 to i64, !dbg !627
  %a.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !627
  %call20 = call i1 @process_ffi_mark_busy(ptr %a.ptr19, i64 1), !dbg !627
  %p.nat21 = zext i1 %call20 to i64, !dbg !627
  %mgr22 = load ptr, ptr %mgr, align 8, !dbg !629
  %v.i6423 = ptrtoint ptr %mgr22 to i64, !dbg !629
  %a.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !629
  %call25 = call i1 @process_ffi_is_healthy(ptr %a.ptr24), !dbg !629
  %p.nat26 = zext i1 %call25 to i64, !dbg !629
  %a.i127 = trunc i64 %p.nat26 to i1, !dbg !629
  %call28 = call i64 @bool_to_i64(i1 %a.i127), !dbg !629
  %all_busy = alloca i64, align 8, !dbg !629
  store i64 %call28, ptr %all_busy, align 8, !dbg !629
    #dbg_declare(ptr %all_busy, !623, !DIExpression(), !630)
  %mgr29 = load ptr, ptr %mgr, align 8, !dbg !629
  %v.i6430 = ptrtoint ptr %mgr29 to i64, !dbg !629
  %a.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !629
  %call32 = call i1 @process_ffi_mark_idle(ptr %a.ptr31, i64 1), !dbg !629
  %p.nat33 = zext i1 %call32 to i64, !dbg !629
  %mgr34 = load ptr, ptr %mgr, align 8, !dbg !631
  %v.i6435 = ptrtoint ptr %mgr34 to i64, !dbg !631
  %a.ptr36 = inttoptr i64 %v.i6435 to ptr, !dbg !631
  %call37 = call i1 @process_ffi_is_healthy(ptr %a.ptr36), !dbg !631
  %p.nat38 = zext i1 %call37 to i64, !dbg !631
  %a.i139 = trunc i64 %p.nat38 to i1, !dbg !631
  %call40 = call i64 @bool_to_i64(i1 %a.i139), !dbg !631
  %one_idle = alloca i64, align 8, !dbg !631
  store i64 %call40, ptr %one_idle, align 8, !dbg !631
    #dbg_declare(ptr %one_idle, !624, !DIExpression(), !632)
  %istr = call ptr @__vela_i64_to_string(i64 %call11), !dbg !633
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !633
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !633
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !633
  %concat41 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64)), !dbg !633
  %concat.i6442 = ptrtoint ptr %concat41 to i64, !dbg !633
  %istr43 = call ptr @__vela_i64_to_string(i64 %call28), !dbg !633
  %istr.i6444 = ptrtoint ptr %istr43 to i64, !dbg !633
  %concat45 = call ptr @__vela_string_concat(i64 %concat.i6442, i64 %istr.i6444), !dbg !633
  %concat.i6446 = ptrtoint ptr %concat45 to i64, !dbg !633
  %concat47 = call ptr @__vela_string_concat(i64 %concat.i6446, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64)), !dbg !633
  %concat.i6448 = ptrtoint ptr %concat47 to i64, !dbg !633
  %istr49 = call ptr @__vela_i64_to_string(i64 %call40), !dbg !633
  %istr.i6450 = ptrtoint ptr %istr49 to i64, !dbg !633
  %concat51 = call ptr @__vela_string_concat(i64 %concat.i6448, i64 %istr.i6450), !dbg !633
  %concat.i6452 = ptrtoint ptr %concat51 to i64, !dbg !633
  %ret.ptr = inttoptr i64 %concat.i6452 to ptr, !dbg !633
  ret ptr %ret.ptr, !dbg !633
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/security/process_ffi.vl", directory: ".")
!2 = distinct !DISubprogram(name: "transport_kind_name", linkageName: "transport_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 103, column: 33, scope: !2)
!6 = !DILocation(line: 102, column: 41, scope: !2)
!7 = distinct !DISubprogram(name: "worker_state_name", linkageName: "worker_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!8 = !DILocation(line: 112, column: 37, scope: !7)
!9 = !DILocation(line: 108, column: 31, scope: !7)
!10 = !DILocation(line: 109, column: 31, scope: !7)
!11 = !DILocation(line: 110, column: 34, scope: !7)
!12 = !DILocation(line: 111, column: 37, scope: !7)
!13 = distinct !DISubprogram(name: "process_ffi_error_name", linkageName: "process_ffi_error_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!14 = !DILocation(line: 124, column: 44, scope: !13)
!15 = !DILocation(line: 117, column: 35, scope: !13)
!16 = !DILocation(line: 118, column: 42, scope: !13)
!17 = !DILocation(line: 119, column: 38, scope: !13)
!18 = !DILocation(line: 120, column: 41, scope: !13)
!19 = !DILocation(line: 121, column: 48, scope: !13)
!20 = !DILocation(line: 122, column: 44, scope: !13)
!21 = !DILocation(line: 123, column: 50, scope: !13)
!22 = distinct !DISubprogram(name: "worker_state_code", linkageName: "worker_state_code", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 133, column: 37, scope: !22)
!24 = !DILocation(line: 129, column: 31, scope: !22)
!25 = !DILocation(line: 130, column: 31, scope: !22)
!26 = !DILocation(line: 131, column: 34, scope: !22)
!27 = !DILocation(line: 132, column: 37, scope: !22)
!28 = distinct !DISubprogram(name: "worker_state_from_code", linkageName: "worker_state_from_code", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = !DILocation(line: 137, column: 20, scope: !28)
!30 = !DILocation(line: 138, column: 20, scope: !28)
!31 = !DILocation(line: 139, column: 20, scope: !28)
!32 = !DILocation(line: 140, column: 20, scope: !28)
!33 = !DILocation(line: 141, column: 5, scope: !28)
!34 = distinct !DISubprogram(name: "worker_config_default", linkageName: "worker_config_default", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!35 = !DILocation(line: 144, column: 5, scope: !34)
!36 = distinct !DISubprogram(name: "worker_config_strict", linkageName: "worker_config_strict", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = !DILocation(line: 153, column: 5, scope: !36)
!38 = distinct !DISubprogram(name: "worker_config_transport", linkageName: "worker_config_transport", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = !DILocation(line: 161, column: 68, scope: !38)
!40 = distinct !DISubprogram(name: "worker_config_profile_name", linkageName: "worker_config_profile_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 162, column: 64, scope: !40)
!42 = distinct !DISubprogram(name: "worker_config_worker_binary_path", linkageName: "worker_config_worker_binary_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 163, column: 70, scope: !42)
!44 = distinct !DISubprogram(name: "worker_process_new", linkageName: "worker_process_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 165, column: 5, scope: !44)
!46 = distinct !DISubprogram(name: "worker_process_state", linkageName: "worker_process_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 167, column: 62, scope: !46)
!48 = distinct !DISubprogram(name: "ipc_buffer_new", linkageName: "ipc_buffer_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = !DILocation(line: 169, column: 5, scope: !48)
!50 = distinct !DISubprogram(name: "marshal_descriptor_new", linkageName: "marshal_descriptor_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = !DILocation(line: 174, column: 5, scope: !50)
!52 = distinct !DISubprogram(name: "marshal_descriptor_func_name", linkageName: "marshal_descriptor_func_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 179, column: 72, scope: !52)
!54 = distinct !DISubprogram(name: "process_ffi_manager_new", linkageName: "process_ffi_manager_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!55 = !DILocation(line: 181, column: 5, scope: !54)
!56 = distinct !DISubprogram(name: "process_ffi_set_spawner", linkageName: "process_ffi_set_spawner", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !57)
!57 = !{!58, !60}
!58 = !DILocalVariable(name: "i", scope: !56, file: !1, line: 208, type: !59)
!59 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!60 = !DILocalVariable(name: "h", scope: !56, file: !1, line: 210, type: !59)
!61 = !DILocation(line: 206, column: 9, scope: !56)
!62 = !DILocation(line: 208, column: 5, scope: !56)
!63 = !DILocation(line: 208, scope: !56)
!64 = !DILocation(line: 209, column: 5, scope: !56)
!65 = !DILocation(line: 210, column: 9, scope: !56)
!66 = !DILocation(line: 210, scope: !56)
!67 = !DILocation(line: 216, column: 17, scope: !56)
!68 = !DILocation(line: 217, column: 5, scope: !56)
!69 = !DILocation(line: 212, column: 13, scope: !56)
!70 = !DILocation(line: 214, column: 11, scope: !56)
!71 = distinct !DISubprogram(name: "process_ffi_spawner_kind", linkageName: "process_ffi_spawner_kind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!72 = !DILocation(line: 220, column: 5, scope: !71)
!73 = distinct !DISubprogram(name: "process_ffi_init_pool", linkageName: "process_ffi_init_pool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !74)
!74 = !{!75, !76, !77}
!75 = !DILocalVariable(name: "id", scope: !73, file: !1, line: 225, type: !59)
!76 = !DILocalVariable(name: "spawn_id", scope: !73, file: !1, line: 238, type: !59)
!77 = !DILocalVariable(name: "ok", scope: !73, file: !1, line: 240, type: !59)
!78 = !DILocation(line: 223, column: 29, scope: !73)
!79 = !DILocation(line: 224, column: 36, scope: !73)
!80 = !DILocation(line: 225, column: 5, scope: !73)
!81 = !DILocation(line: 225, scope: !73)
!82 = !DILocation(line: 226, column: 5, scope: !73)
!83 = !DILocation(line: 234, column: 12, scope: !73)
!84 = !DILocation(line: 236, column: 24, scope: !73)
!85 = !DILocation(line: 238, column: 9, scope: !73)
!86 = !DILocation(line: 238, scope: !73)
!87 = !DILocation(line: 239, column: 9, scope: !73)
!88 = !DILocation(line: 245, column: 22, scope: !73)
!89 = !DILocation(line: 248, column: 5, scope: !73)
!90 = !DILocation(line: 240, column: 13, scope: !73)
!91 = !DILocation(line: 240, scope: !73)
!92 = !DILocation(line: 243, column: 17, scope: !73)
!93 = distinct !DISubprogram(name: "process_ffi_find_idle_worker", linkageName: "process_ffi_find_idle_worker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!94 = !DILocation(line: 251, column: 5, scope: !93)
!95 = !DILocation(line: 252, column: 74, scope: !93)
!96 = !DILocation(line: 254, column: 5, scope: !93)
!97 = distinct !DISubprogram(name: "process_ffi_mark_busy", linkageName: "process_ffi_mark_busy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !98)
!98 = !{!99, !100, !101, !102, !103, !104, !105, !106, !107, !108}
!99 = !DILocalVariable(name: "ids", scope: !97, file: !1, line: 257, type: !59)
!100 = !DILocalVariable(name: "states", scope: !97, file: !1, line: 258, type: !59)
!101 = !DILocalVariable(name: "restarts", scope: !97, file: !1, line: 259, type: !59)
!102 = !DILocalVariable(name: "calls", scope: !97, file: !1, line: 260, type: !59)
!103 = !DILocalVariable(name: "exits", scope: !97, file: !1, line: 261, type: !59)
!104 = !DILocalVariable(name: "signals", scope: !97, file: !1, line: 262, type: !59)
!105 = !DILocalVariable(name: "found", scope: !97, file: !1, line: 263, type: !59)
!106 = !DILocalVariable(name: "idle_code", scope: !97, file: !1, line: 264, type: !59)
!107 = !DILocalVariable(name: "busy_code", scope: !97, file: !1, line: 265, type: !59)
!108 = !DILocalVariable(name: "id", scope: !97, file: !1, line: 267, type: !59)
!109 = !DILocation(line: 257, column: 5, scope: !97)
!110 = !DILocation(line: 257, scope: !97)
!111 = !DILocation(line: 258, column: 5, scope: !97)
!112 = !DILocation(line: 258, scope: !97)
!113 = !DILocation(line: 259, column: 5, scope: !97)
!114 = !DILocation(line: 259, scope: !97)
!115 = !DILocation(line: 260, column: 5, scope: !97)
!116 = !DILocation(line: 260, scope: !97)
!117 = !DILocation(line: 261, column: 5, scope: !97)
!118 = !DILocation(line: 261, scope: !97)
!119 = !DILocation(line: 262, column: 5, scope: !97)
!120 = !DILocation(line: 262, scope: !97)
!121 = !DILocation(line: 263, column: 5, scope: !97)
!122 = !DILocation(line: 263, scope: !97)
!123 = !DILocation(line: 264, column: 5, scope: !97)
!124 = !DILocation(line: 264, scope: !97)
!125 = !DILocation(line: 265, column: 5, scope: !97)
!126 = !DILocation(line: 265, scope: !97)
!127 = !DILocation(line: 266, column: 5, scope: !97)
!128 = !DILocation(line: 267, column: 9, scope: !97)
!129 = !DILocation(line: 267, scope: !97)
!130 = !DILocation(line: 275, column: 19, scope: !97)
!131 = !DILocation(line: 281, column: 20, scope: !97)
!132 = !DILocation(line: 282, column: 23, scope: !97)
!133 = !DILocation(line: 283, column: 31, scope: !97)
!134 = !DILocation(line: 284, column: 28, scope: !97)
!135 = !DILocation(line: 285, column: 32, scope: !97)
!136 = !DILocation(line: 286, column: 29, scope: !97)
!137 = !DILocation(line: 287, column: 5, scope: !97)
!138 = distinct !DISubprogram(name: "process_ffi_mark_idle", linkageName: "process_ffi_mark_idle", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !139)
!139 = !{!140, !141, !142, !143, !144, !145, !146, !147, !148, !149}
!140 = !DILocalVariable(name: "ids", scope: !138, file: !1, line: 290, type: !59)
!141 = !DILocalVariable(name: "states", scope: !138, file: !1, line: 291, type: !59)
!142 = !DILocalVariable(name: "restarts", scope: !138, file: !1, line: 292, type: !59)
!143 = !DILocalVariable(name: "calls", scope: !138, file: !1, line: 293, type: !59)
!144 = !DILocalVariable(name: "exits", scope: !138, file: !1, line: 294, type: !59)
!145 = !DILocalVariable(name: "signals", scope: !138, file: !1, line: 295, type: !59)
!146 = !DILocalVariable(name: "found", scope: !138, file: !1, line: 296, type: !59)
!147 = !DILocalVariable(name: "idle_code", scope: !138, file: !1, line: 297, type: !59)
!148 = !DILocalVariable(name: "busy_code", scope: !138, file: !1, line: 298, type: !59)
!149 = !DILocalVariable(name: "id", scope: !138, file: !1, line: 300, type: !59)
!150 = !DILocation(line: 290, column: 5, scope: !138)
!151 = !DILocation(line: 290, scope: !138)
!152 = !DILocation(line: 291, column: 5, scope: !138)
!153 = !DILocation(line: 291, scope: !138)
!154 = !DILocation(line: 292, column: 5, scope: !138)
!155 = !DILocation(line: 292, scope: !138)
!156 = !DILocation(line: 293, column: 5, scope: !138)
!157 = !DILocation(line: 293, scope: !138)
!158 = !DILocation(line: 294, column: 5, scope: !138)
!159 = !DILocation(line: 294, scope: !138)
!160 = !DILocation(line: 295, column: 5, scope: !138)
!161 = !DILocation(line: 295, scope: !138)
!162 = !DILocation(line: 296, column: 5, scope: !138)
!163 = !DILocation(line: 296, scope: !138)
!164 = !DILocation(line: 297, column: 5, scope: !138)
!165 = !DILocation(line: 297, scope: !138)
!166 = !DILocation(line: 298, column: 5, scope: !138)
!167 = !DILocation(line: 298, scope: !138)
!168 = !DILocation(line: 299, column: 5, scope: !138)
!169 = !DILocation(line: 300, column: 9, scope: !138)
!170 = !DILocation(line: 300, scope: !138)
!171 = !DILocation(line: 308, column: 19, scope: !138)
!172 = !DILocation(line: 313, column: 20, scope: !138)
!173 = !DILocation(line: 314, column: 23, scope: !138)
!174 = !DILocation(line: 315, column: 31, scope: !138)
!175 = !DILocation(line: 316, column: 28, scope: !138)
!176 = !DILocation(line: 317, column: 32, scope: !138)
!177 = !DILocation(line: 318, column: 29, scope: !138)
!178 = !DILocation(line: 319, column: 5, scope: !138)
!179 = distinct !DISubprogram(name: "apply_worker_failure", linkageName: "apply_worker_failure", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !180)
!180 = !{!181, !182, !183, !184, !185, !186, !187, !188, !189, !190, !191, !192, !193, !194, !195, !196}
!181 = !DILocalVariable(name: "ids", scope: !179, file: !1, line: 322, type: !59)
!182 = !DILocalVariable(name: "states", scope: !179, file: !1, line: 323, type: !59)
!183 = !DILocalVariable(name: "restarts", scope: !179, file: !1, line: 324, type: !59)
!184 = !DILocalVariable(name: "calls", scope: !179, file: !1, line: 325, type: !59)
!185 = !DILocalVariable(name: "exits", scope: !179, file: !1, line: 326, type: !59)
!186 = !DILocalVariable(name: "signals", scope: !179, file: !1, line: 327, type: !59)
!187 = !DILocalVariable(name: "exceeded", scope: !179, file: !1, line: 328, type: !59)
!188 = !DILocalVariable(name: "rejected", scope: !179, file: !1, line: 329, type: !59)
!189 = !DILocalVariable(name: "busy_code", scope: !179, file: !1, line: 330, type: !59)
!190 = !DILocalVariable(name: "crashed_code", scope: !179, file: !1, line: 331, type: !59)
!191 = !DILocalVariable(name: "terminated_code", scope: !179, file: !1, line: 332, type: !59)
!192 = !DILocalVariable(name: "ok_code", scope: !179, file: !1, line: 333, type: !59)
!193 = !DILocalVariable(name: "id", scope: !179, file: !1, line: 335, type: !59)
!194 = !DILocalVariable(name: "state", scope: !179, file: !1, line: 336, type: !59)
!195 = !DILocalVariable(name: "rc", scope: !179, file: !1, line: 337, type: !59)
!196 = !DILocalVariable(name: "next_rc", scope: !179, file: !1, line: 343, type: !59)
!197 = !DILocation(line: 322, column: 5, scope: !179)
!198 = !DILocation(line: 322, scope: !179)
!199 = !DILocation(line: 323, column: 5, scope: !179)
!200 = !DILocation(line: 323, scope: !179)
!201 = !DILocation(line: 324, column: 5, scope: !179)
!202 = !DILocation(line: 324, scope: !179)
!203 = !DILocation(line: 325, column: 5, scope: !179)
!204 = !DILocation(line: 325, scope: !179)
!205 = !DILocation(line: 326, column: 5, scope: !179)
!206 = !DILocation(line: 326, scope: !179)
!207 = !DILocation(line: 327, column: 5, scope: !179)
!208 = !DILocation(line: 327, scope: !179)
!209 = !DILocation(line: 328, column: 5, scope: !179)
!210 = !DILocation(line: 328, scope: !179)
!211 = !DILocation(line: 329, column: 5, scope: !179)
!212 = !DILocation(line: 329, scope: !179)
!213 = !DILocation(line: 330, column: 5, scope: !179)
!214 = !DILocation(line: 330, scope: !179)
!215 = !DILocation(line: 331, column: 5, scope: !179)
!216 = !DILocation(line: 331, scope: !179)
!217 = !DILocation(line: 332, column: 5, scope: !179)
!218 = !DILocation(line: 332, scope: !179)
!219 = !DILocation(line: 333, column: 5, scope: !179)
!220 = !DILocation(line: 333, scope: !179)
!221 = !DILocation(line: 334, column: 5, scope: !179)
!222 = !DILocation(line: 335, column: 9, scope: !179)
!223 = !DILocation(line: 335, scope: !179)
!224 = !DILocation(line: 336, column: 9, scope: !179)
!225 = !DILocation(line: 336, scope: !179)
!226 = !DILocation(line: 337, column: 9, scope: !179)
!227 = !DILocation(line: 337, scope: !179)
!228 = !DILocation(line: 364, column: 26, scope: !179)
!229 = !DILocation(line: 343, column: 17, scope: !179)
!230 = !DILocation(line: 343, scope: !179)
!231 = !DILocation(line: 349, column: 34, scope: !179)
!232 = !DILocation(line: 373, column: 9, scope: !179)
!233 = !DILocation(line: 377, column: 20, scope: !179)
!234 = !DILocation(line: 378, column: 23, scope: !179)
!235 = !DILocation(line: 379, column: 31, scope: !179)
!236 = !DILocation(line: 380, column: 28, scope: !179)
!237 = !DILocation(line: 381, column: 32, scope: !179)
!238 = !DILocation(line: 382, column: 29, scope: !179)
!239 = !DILocation(line: 384, column: 9, scope: !179)
!240 = !DILocation(line: 388, column: 5, scope: !179)
!241 = distinct !DISubprogram(name: "process_ffi_handle_crash", linkageName: "process_ffi_handle_crash", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !242)
!242 = !{!243}
!243 = !DILocalVariable(name: "r", scope: !241, file: !1, line: 393, type: !59)
!244 = !DILocation(line: 393, column: 5, scope: !241)
!245 = !DILocation(line: 393, scope: !241)
!246 = !DILocation(line: 395, column: 44, scope: !241)
!247 = !DILocation(line: 400, column: 23, scope: !241)
!248 = !DILocation(line: 401, column: 5, scope: !241)
!249 = distinct !DISubprogram(name: "process_ffi_handle_crash_void", linkageName: "process_ffi_handle_crash_void", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!250 = distinct !DISubprogram(name: "process_ffi_restart_worker", linkageName: "process_ffi_restart_worker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !251)
!251 = !{!252, !253, !254, !255, !256, !257, !258, !259, !260, !261, !262, !263}
!252 = !DILocalVariable(name: "ids", scope: !250, file: !1, line: 414, type: !59)
!253 = !DILocalVariable(name: "states", scope: !250, file: !1, line: 415, type: !59)
!254 = !DILocalVariable(name: "restarts", scope: !250, file: !1, line: 416, type: !59)
!255 = !DILocalVariable(name: "calls", scope: !250, file: !1, line: 417, type: !59)
!256 = !DILocalVariable(name: "exits", scope: !250, file: !1, line: 418, type: !59)
!257 = !DILocalVariable(name: "signals", scope: !250, file: !1, line: 419, type: !59)
!258 = !DILocalVariable(name: "restarted", scope: !250, file: !1, line: 420, type: !59)
!259 = !DILocalVariable(name: "idle_code", scope: !250, file: !1, line: 421, type: !59)
!260 = !DILocalVariable(name: "crashed_code", scope: !250, file: !1, line: 422, type: !59)
!261 = !DILocalVariable(name: "restarting_code", scope: !250, file: !1, line: 423, type: !59)
!262 = !DILocalVariable(name: "id", scope: !250, file: !1, line: 425, type: !59)
!263 = !DILocalVariable(name: "state", scope: !250, file: !1, line: 426, type: !59)
!264 = !DILocation(line: 413, column: 42, scope: !250)
!265 = !DILocation(line: 414, column: 5, scope: !250)
!266 = !DILocation(line: 414, scope: !250)
!267 = !DILocation(line: 415, column: 5, scope: !250)
!268 = !DILocation(line: 415, scope: !250)
!269 = !DILocation(line: 416, column: 5, scope: !250)
!270 = !DILocation(line: 416, scope: !250)
!271 = !DILocation(line: 417, column: 5, scope: !250)
!272 = !DILocation(line: 417, scope: !250)
!273 = !DILocation(line: 418, column: 5, scope: !250)
!274 = !DILocation(line: 418, scope: !250)
!275 = !DILocation(line: 419, column: 5, scope: !250)
!276 = !DILocation(line: 419, scope: !250)
!277 = !DILocation(line: 420, column: 5, scope: !250)
!278 = !DILocation(line: 420, scope: !250)
!279 = !DILocation(line: 421, column: 5, scope: !250)
!280 = !DILocation(line: 421, scope: !250)
!281 = !DILocation(line: 422, column: 5, scope: !250)
!282 = !DILocation(line: 422, scope: !250)
!283 = !DILocation(line: 423, column: 5, scope: !250)
!284 = !DILocation(line: 423, scope: !250)
!285 = !DILocation(line: 424, column: 5, scope: !250)
!286 = !DILocation(line: 425, column: 9, scope: !250)
!287 = !DILocation(line: 425, scope: !250)
!288 = !DILocation(line: 426, column: 9, scope: !250)
!289 = !DILocation(line: 426, scope: !250)
!290 = !DILocation(line: 434, column: 23, scope: !250)
!291 = !DILocation(line: 439, column: 20, scope: !250)
!292 = !DILocation(line: 440, column: 23, scope: !250)
!293 = !DILocation(line: 441, column: 31, scope: !250)
!294 = !DILocation(line: 442, column: 28, scope: !250)
!295 = !DILocation(line: 443, column: 32, scope: !250)
!296 = !DILocation(line: 444, column: 29, scope: !250)
!297 = !DILocation(line: 449, column: 9, scope: !250)
!298 = !DILocation(line: 451, column: 5, scope: !250)
!299 = distinct !DISubprogram(name: "process_ffi_register_descriptor", linkageName: "process_ffi_register_descriptor", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!300 = distinct !DISubprogram(name: "process_ffi_allocate_buffer", linkageName: "process_ffi_allocate_buffer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !301)
!301 = !{!302, !303}
!302 = !DILocalVariable(name: "next_id", scope: !300, file: !1, line: 457, type: !59)
!303 = !DILocalVariable(name: "b", scope: !300, file: !1, line: 459, type: !59)
!304 = !DILocation(line: 457, column: 5, scope: !300)
!305 = !DILocation(line: 457, scope: !300)
!306 = !DILocation(line: 458, column: 5, scope: !300)
!307 = !DILocation(line: 459, column: 9, scope: !300)
!308 = !DILocation(line: 459, scope: !300)
!309 = !DILocation(line: 461, column: 21, scope: !300)
!310 = !DILocation(line: 465, column: 5, scope: !300)
!311 = distinct !DISubprogram(name: "process_ffi_release_buffer", linkageName: "process_ffi_release_buffer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !312)
!312 = !{!313, !314, !315}
!313 = !DILocalVariable(name: "updated", scope: !311, file: !1, line: 468, type: !59)
!314 = !DILocalVariable(name: "found", scope: !311, file: !1, line: 469, type: !59)
!315 = !DILocalVariable(name: "b", scope: !311, file: !1, line: 471, type: !59)
!316 = !DILocation(line: 468, column: 5, scope: !311)
!317 = !DILocation(line: 468, scope: !311)
!318 = !DILocation(line: 469, column: 5, scope: !311)
!319 = !DILocation(line: 469, scope: !311)
!320 = !DILocation(line: 470, column: 5, scope: !311)
!321 = !DILocation(line: 471, column: 9, scope: !311)
!322 = !DILocation(line: 471, scope: !311)
!323 = !DILocation(line: 473, column: 19, scope: !311)
!324 = !DILocation(line: 478, column: 17, scope: !311)
!325 = !DILocation(line: 479, column: 5, scope: !311)
!326 = distinct !DISubprogram(name: "ipc_buffer_reset", linkageName: "ipc_buffer_reset", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!327 = !DILocation(line: 481, column: 70, scope: !326)
!328 = !DILocation(line: 482, column: 21, scope: !326)
!329 = distinct !DISubprogram(name: "process_ffi_dispatch", linkageName: "process_ffi_dispatch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !330)
!330 = !{!331}
!331 = !DILocalVariable(name: "wid", scope: !329, file: !1, line: 489, type: !59)
!332 = !DILocation(line: 485, column: 9, scope: !329)
!333 = !DILocation(line: 489, column: 5, scope: !329)
!334 = !DILocation(line: 489, scope: !329)
!335 = !DILocation(line: 491, column: 9, scope: !329)
!336 = !DILocation(line: 496, column: 21, scope: !329)
!337 = !DILocation(line: 497, column: 5, scope: !329)
!338 = distinct !DISubprogram(name: "process_ffi_dispatch0", linkageName: "process_ffi_dispatch0", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!339 = !DILocation(line: 501, column: 91, scope: !338)
!340 = distinct !DISubprogram(name: "process_ffi_handle_timeout", linkageName: "process_ffi_handle_timeout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !341)
!341 = !{!342}
!342 = !DILocalVariable(name: "r", scope: !340, file: !1, line: 503, type: !59)
!343 = !DILocation(line: 503, column: 5, scope: !340)
!344 = !DILocation(line: 503, scope: !340)
!345 = !DILocation(line: 505, column: 44, scope: !340)
!346 = !DILocation(line: 510, column: 24, scope: !340)
!347 = !DILocation(line: 512, column: 50, scope: !340)
!348 = !DILocation(line: 515, column: 5, scope: !340)
!349 = distinct !DISubprogram(name: "process_ffi_active_count", linkageName: "process_ffi_active_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !350)
!350 = !{!351, !352}
!351 = !DILocalVariable(name: "n", scope: !349, file: !1, line: 520, type: !59)
!352 = !DILocalVariable(name: "busy_code", scope: !349, file: !1, line: 521, type: !59)
!353 = !DILocation(line: 520, column: 5, scope: !349)
!354 = !DILocation(line: 520, scope: !349)
!355 = !DILocation(line: 521, column: 5, scope: !349)
!356 = !DILocation(line: 521, scope: !349)
!357 = !DILocation(line: 522, column: 5, scope: !349)
!358 = !DILocation(line: 524, column: 15, scope: !349)
!359 = !DILocation(line: 527, column: 5, scope: !349)
!360 = distinct !DISubprogram(name: "process_ffi_worker_state", linkageName: "process_ffi_worker_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!361 = !DILocation(line: 530, column: 5, scope: !360)
!362 = !DILocation(line: 531, column: 45, scope: !360)
!363 = !DILocation(line: 533, column: 5, scope: !360)
!364 = distinct !DISubprogram(name: "process_ffi_worker_restart_count", linkageName: "process_ffi_worker_restart_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!365 = !DILocation(line: 536, column: 5, scope: !364)
!366 = !DILocation(line: 537, column: 45, scope: !364)
!367 = !DILocation(line: 539, column: 5, scope: !364)
!368 = distinct !DISubprogram(name: "process_ffi_worker_call_count", linkageName: "process_ffi_worker_call_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!369 = !DILocation(line: 542, column: 5, scope: !368)
!370 = !DILocation(line: 543, column: 45, scope: !368)
!371 = !DILocation(line: 545, column: 5, scope: !368)
!372 = distinct !DISubprogram(name: "process_ffi_worker_last_signal", linkageName: "process_ffi_worker_last_signal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!373 = !DILocation(line: 548, column: 5, scope: !372)
!374 = !DILocation(line: 549, column: 45, scope: !372)
!375 = !DILocation(line: 551, column: 5, scope: !372)
!376 = distinct !DISubprogram(name: "process_ffi_is_healthy", linkageName: "process_ffi_is_healthy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !377)
!377 = !{!378}
!378 = !DILocalVariable(name: "idle_code", scope: !376, file: !1, line: 554, type: !59)
!379 = !DILocation(line: 554, column: 5, scope: !376)
!380 = !DILocation(line: 554, scope: !376)
!381 = !DILocation(line: 555, column: 5, scope: !376)
!382 = !DILocation(line: 556, column: 48, scope: !376)
!383 = !DILocation(line: 558, column: 5, scope: !376)
!384 = distinct !DISubprogram(name: "call_result_error_kind", linkageName: "call_result_error_kind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!385 = !DILocation(line: 560, column: 65, scope: !384)
!386 = distinct !DISubprogram(name: "call_result_error_message", linkageName: "call_result_error_message", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!387 = !DILocation(line: 561, column: 59, scope: !386)
!388 = distinct !DISubprogram(name: "process_ffi_summary", linkageName: "process_ffi_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !389)
!389 = !{!390, !391, !392, !393, !394, !395}
!390 = !DILocalVariable(name: "wc", scope: !388, file: !1, line: 563, type: !59)
!391 = !DILocalVariable(name: "ac", scope: !388, file: !1, line: 564, type: !59)
!392 = !DILocalVariable(name: "cc", scope: !388, file: !1, line: 565, type: !59)
!393 = !DILocalVariable(name: "tc", scope: !388, file: !1, line: 566, type: !59)
!394 = !DILocalVariable(name: "to", scope: !388, file: !1, line: 567, type: !59)
!395 = !DILocalVariable(name: "tn", scope: !388, file: !1, line: 568, type: !59)
!396 = !DILocation(line: 563, column: 5, scope: !388)
!397 = !DILocation(line: 563, scope: !388)
!398 = !DILocation(line: 564, column: 5, scope: !388)
!399 = !DILocation(line: 564, scope: !388)
!400 = !DILocation(line: 565, column: 5, scope: !388)
!401 = !DILocation(line: 565, scope: !388)
!402 = !DILocation(line: 566, column: 5, scope: !388)
!403 = !DILocation(line: 566, scope: !388)
!404 = !DILocation(line: 567, column: 5, scope: !388)
!405 = !DILocation(line: 567, scope: !388)
!406 = !DILocation(line: 568, column: 5, scope: !388)
!407 = !DILocation(line: 568, scope: !388)
!408 = !DILocation(line: 569, column: 5, scope: !388)
!409 = distinct !DISubprogram(name: "bool_to_i64", linkageName: "bool_to_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!410 = !DILocation(line: 571, column: 42, scope: !409)
!411 = !DILocation(line: 572, column: 5, scope: !409)
!412 = distinct !DISubprogram(name: "process_ffi_test_pool_lifecycle_report", linkageName: "process_ffi_test_pool_lifecycle_report", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !413)
!413 = !{!414, !415, !416, !417, !418, !419, !420, !421, !422, !423}
!414 = !DILocalVariable(name: "cfg", scope: !412, file: !1, line: 579, type: !59)
!415 = !DILocalVariable(name: "mgr", scope: !412, file: !1, line: 580, type: !59)
!416 = !DILocalVariable(name: "init_ok", scope: !412, file: !1, line: 581, type: !59)
!417 = !DILocalVariable(name: "workers", scope: !412, file: !1, line: 582, type: !59)
!418 = !DILocalVariable(name: "healthy", scope: !412, file: !1, line: 583, type: !59)
!419 = !DILocalVariable(name: "double_init", scope: !412, file: !1, line: 584, type: !59)
!420 = !DILocalVariable(name: "zero_cfg", scope: !412, file: !1, line: 585, type: !59)
!421 = !DILocalVariable(name: "zero_mgr", scope: !412, file: !1, line: 586, type: !59)
!422 = !DILocalVariable(name: "zero_init", scope: !412, file: !1, line: 587, type: !59)
!423 = !DILocalVariable(name: "zero_workers", scope: !412, file: !1, line: 588, type: !59)
!424 = !DILocation(line: 579, column: 5, scope: !412)
!425 = !DILocation(line: 579, scope: !412)
!426 = !DILocation(line: 580, column: 5, scope: !412)
!427 = !DILocation(line: 580, scope: !412)
!428 = !DILocation(line: 581, column: 5, scope: !412)
!429 = !DILocation(line: 581, scope: !412)
!430 = !DILocation(line: 582, column: 5, scope: !412)
!431 = !DILocation(line: 582, scope: !412)
!432 = !DILocation(line: 583, column: 5, scope: !412)
!433 = !DILocation(line: 583, scope: !412)
!434 = !DILocation(line: 584, column: 5, scope: !412)
!435 = !DILocation(line: 584, scope: !412)
!436 = !DILocation(line: 585, column: 5, scope: !412)
!437 = !DILocation(line: 585, scope: !412)
!438 = !DILocation(line: 586, column: 5, scope: !412)
!439 = !DILocation(line: 586, scope: !412)
!440 = !DILocation(line: 587, column: 5, scope: !412)
!441 = !DILocation(line: 587, scope: !412)
!442 = !DILocation(line: 588, column: 5, scope: !412)
!443 = !DILocation(line: 588, scope: !412)
!444 = !DILocation(line: 589, column: 5, scope: !412)
!445 = distinct !DISubprogram(name: "process_ffi_test_worker_transition_report", linkageName: "process_ffi_test_worker_transition_report", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !446)
!446 = !{!447, !448, !449, !450, !451, !452, !453, !454, !455, !456, !457, !458, !459, !460, !461, !462, !463}
!447 = !DILocalVariable(name: "mgr", scope: !445, file: !1, line: 592, type: !59)
!448 = !DILocalVariable(name: "first_idle", scope: !445, file: !1, line: 594, type: !59)
!449 = !DILocalVariable(name: "busy_ok", scope: !445, file: !1, line: 595, type: !59)
!450 = !DILocalVariable(name: "busy_state", scope: !445, file: !1, line: 596, type: !59)
!451 = !DILocalVariable(name: "busy_calls", scope: !445, file: !1, line: 597, type: !59)
!452 = !DILocalVariable(name: "idle_ok", scope: !445, file: !1, line: 598, type: !59)
!453 = !DILocalVariable(name: "idle_state", scope: !445, file: !1, line: 599, type: !59)
!454 = !DILocalVariable(name: "busy_again", scope: !445, file: !1, line: 600, type: !59)
!455 = !DILocalVariable(name: "crash", scope: !445, file: !1, line: 601, type: !59)
!456 = !DILocalVariable(name: "crash_kind", scope: !445, file: !1, line: 602, type: !59)
!457 = !DILocalVariable(name: "crash_msg", scope: !445, file: !1, line: 603, type: !59)
!458 = !DILocalVariable(name: "crash_count", scope: !445, file: !1, line: 604, type: !59)
!459 = !DILocalVariable(name: "crash_state", scope: !445, file: !1, line: 605, type: !59)
!460 = !DILocalVariable(name: "restart_ok", scope: !445, file: !1, line: 606, type: !59)
!461 = !DILocalVariable(name: "restart_state", scope: !445, file: !1, line: 607, type: !59)
!462 = !DILocalVariable(name: "restart_count", scope: !445, file: !1, line: 608, type: !59)
!463 = !DILocalVariable(name: "last_signal", scope: !445, file: !1, line: 609, type: !59)
!464 = !DILocation(line: 592, column: 5, scope: !445)
!465 = !DILocation(line: 592, scope: !445)
!466 = !DILocation(line: 594, column: 5, scope: !445)
!467 = !DILocation(line: 594, scope: !445)
!468 = !DILocation(line: 595, column: 5, scope: !445)
!469 = !DILocation(line: 595, scope: !445)
!470 = !DILocation(line: 596, column: 5, scope: !445)
!471 = !DILocation(line: 596, scope: !445)
!472 = !DILocation(line: 597, column: 5, scope: !445)
!473 = !DILocation(line: 597, scope: !445)
!474 = !DILocation(line: 598, column: 5, scope: !445)
!475 = !DILocation(line: 598, scope: !445)
!476 = !DILocation(line: 599, column: 5, scope: !445)
!477 = !DILocation(line: 599, scope: !445)
!478 = !DILocation(line: 600, column: 5, scope: !445)
!479 = !DILocation(line: 600, scope: !445)
!480 = !DILocation(line: 601, column: 5, scope: !445)
!481 = !DILocation(line: 601, scope: !445)
!482 = !DILocation(line: 602, column: 5, scope: !445)
!483 = !DILocation(line: 602, scope: !445)
!484 = !DILocation(line: 603, column: 5, scope: !445)
!485 = !DILocation(line: 603, scope: !445)
!486 = !DILocation(line: 604, column: 5, scope: !445)
!487 = !DILocation(line: 604, scope: !445)
!488 = !DILocation(line: 605, column: 5, scope: !445)
!489 = !DILocation(line: 605, scope: !445)
!490 = !DILocation(line: 606, column: 5, scope: !445)
!491 = !DILocation(line: 606, scope: !445)
!492 = !DILocation(line: 607, column: 5, scope: !445)
!493 = !DILocation(line: 607, scope: !445)
!494 = !DILocation(line: 608, column: 5, scope: !445)
!495 = !DILocation(line: 608, scope: !445)
!496 = !DILocation(line: 609, column: 5, scope: !445)
!497 = !DILocation(line: 609, scope: !445)
!498 = !DILocation(line: 610, column: 5, scope: !445)
!499 = distinct !DISubprogram(name: "process_ffi_test_find_idle_report", linkageName: "process_ffi_test_find_idle_report", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !500)
!500 = !{!501, !502, !503}
!501 = !DILocalVariable(name: "mgr", scope: !499, file: !1, line: 613, type: !59)
!502 = !DILocalVariable(name: "after_one_busy", scope: !499, file: !1, line: 616, type: !59)
!503 = !DILocalVariable(name: "all_busy", scope: !499, file: !1, line: 618, type: !59)
!504 = !DILocation(line: 613, column: 5, scope: !499)
!505 = !DILocation(line: 613, scope: !499)
!506 = !DILocation(line: 616, column: 5, scope: !499)
!507 = !DILocation(line: 616, scope: !499)
!508 = !DILocation(line: 618, column: 5, scope: !499)
!509 = !DILocation(line: 618, scope: !499)
!510 = !DILocation(line: 619, column: 5, scope: !499)
!511 = distinct !DISubprogram(name: "process_ffi_test_dispatch_report", linkageName: "process_ffi_test_dispatch_report", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !512)
!512 = !{!513, !514, !515, !516, !517, !518, !519, !520, !521, !522, !523, !524, !525, !526, !527, !528, !529}
!513 = !DILocalVariable(name: "pre_mgr", scope: !511, file: !1, line: 622, type: !59)
!514 = !DILocalVariable(name: "pre", scope: !511, file: !1, line: 623, type: !59)
!515 = !DILocalVariable(name: "pre_kind", scope: !511, file: !1, line: 624, type: !59)
!516 = !DILocalVariable(name: "pre_msg", scope: !511, file: !1, line: 625, type: !59)
!517 = !DILocalVariable(name: "mgr", scope: !511, file: !1, line: 626, type: !59)
!518 = !DILocalVariable(name: "d1", scope: !511, file: !1, line: 628, type: !59)
!519 = !DILocalVariable(name: "d1_ok", scope: !511, file: !1, line: 629, type: !59)
!520 = !DILocalVariable(name: "d1_worker", scope: !511, file: !1, line: 630, type: !59)
!521 = !DILocalVariable(name: "a1", scope: !511, file: !1, line: 631, type: !59)
!522 = !DILocalVariable(name: "d2", scope: !511, file: !1, line: 632, type: !59)
!523 = !DILocalVariable(name: "d2_ok", scope: !511, file: !1, line: 633, type: !59)
!524 = !DILocalVariable(name: "d2_worker", scope: !511, file: !1, line: 634, type: !59)
!525 = !DILocalVariable(name: "a2", scope: !511, file: !1, line: 635, type: !59)
!526 = !DILocalVariable(name: "d3", scope: !511, file: !1, line: 636, type: !59)
!527 = !DILocalVariable(name: "d3_kind", scope: !511, file: !1, line: 637, type: !59)
!528 = !DILocalVariable(name: "d3_msg", scope: !511, file: !1, line: 638, type: !59)
!529 = !DILocalVariable(name: "calls", scope: !511, file: !1, line: 639, type: !59)
!530 = !DILocation(line: 622, column: 5, scope: !511)
!531 = !DILocation(line: 622, scope: !511)
!532 = !DILocation(line: 623, column: 5, scope: !511)
!533 = !DILocation(line: 623, scope: !511)
!534 = !DILocation(line: 624, column: 5, scope: !511)
!535 = !DILocation(line: 624, scope: !511)
!536 = !DILocation(line: 625, column: 5, scope: !511)
!537 = !DILocation(line: 625, scope: !511)
!538 = !DILocation(line: 626, column: 5, scope: !511)
!539 = !DILocation(line: 626, scope: !511)
!540 = !DILocation(line: 628, column: 5, scope: !511)
!541 = !DILocation(line: 628, scope: !511)
!542 = !DILocation(line: 629, column: 5, scope: !511)
!543 = !DILocation(line: 629, scope: !511)
!544 = !DILocation(line: 630, column: 5, scope: !511)
!545 = !DILocation(line: 630, scope: !511)
!546 = !DILocation(line: 631, column: 5, scope: !511)
!547 = !DILocation(line: 631, scope: !511)
!548 = !DILocation(line: 632, column: 5, scope: !511)
!549 = !DILocation(line: 632, scope: !511)
!550 = !DILocation(line: 633, column: 5, scope: !511)
!551 = !DILocation(line: 633, scope: !511)
!552 = !DILocation(line: 634, column: 5, scope: !511)
!553 = !DILocation(line: 634, scope: !511)
!554 = !DILocation(line: 635, column: 5, scope: !511)
!555 = !DILocation(line: 635, scope: !511)
!556 = !DILocation(line: 636, column: 5, scope: !511)
!557 = !DILocation(line: 636, scope: !511)
!558 = !DILocation(line: 637, column: 5, scope: !511)
!559 = !DILocation(line: 637, scope: !511)
!560 = !DILocation(line: 638, column: 5, scope: !511)
!561 = !DILocation(line: 638, scope: !511)
!562 = !DILocation(line: 639, column: 5, scope: !511)
!563 = !DILocation(line: 639, scope: !511)
!564 = !DILocation(line: 640, column: 5, scope: !511)
!565 = distinct !DISubprogram(name: "process_ffi_test_crash_limit_report", linkageName: "process_ffi_test_crash_limit_report", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !566)
!566 = !{!567, !568, !569, !570, !571, !572}
!567 = !DILocalVariable(name: "mgr", scope: !565, file: !1, line: 643, type: !59)
!568 = !DILocalVariable(name: "limit", scope: !565, file: !1, line: 655, type: !59)
!569 = !DILocalVariable(name: "kind", scope: !565, file: !1, line: 656, type: !59)
!570 = !DILocalVariable(name: "count", scope: !565, file: !1, line: 657, type: !59)
!571 = !DILocalVariable(name: "state", scope: !565, file: !1, line: 658, type: !59)
!572 = !DILocalVariable(name: "restarts", scope: !565, file: !1, line: 659, type: !59)
!573 = !DILocation(line: 643, column: 5, scope: !565)
!574 = !DILocation(line: 643, scope: !565)
!575 = !DILocation(line: 655, column: 5, scope: !565)
!576 = !DILocation(line: 655, scope: !565)
!577 = !DILocation(line: 656, column: 5, scope: !565)
!578 = !DILocation(line: 656, scope: !565)
!579 = !DILocation(line: 657, column: 5, scope: !565)
!580 = !DILocation(line: 657, scope: !565)
!581 = !DILocation(line: 658, column: 5, scope: !565)
!582 = !DILocation(line: 658, scope: !565)
!583 = !DILocation(line: 659, column: 5, scope: !565)
!584 = !DILocation(line: 659, scope: !565)
!585 = !DILocation(line: 660, column: 5, scope: !565)
!586 = distinct !DISubprogram(name: "process_ffi_test_timeout_report", linkageName: "process_ffi_test_timeout_report", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !587)
!587 = !{!588, !589, !590, !591, !592, !593, !594, !595, !596, !597}
!588 = !DILocalVariable(name: "mgr", scope: !586, file: !1, line: 663, type: !59)
!589 = !DILocalVariable(name: "first", scope: !586, file: !1, line: 666, type: !59)
!590 = !DILocalVariable(name: "kind1", scope: !586, file: !1, line: 667, type: !59)
!591 = !DILocalVariable(name: "state1", scope: !586, file: !1, line: 668, type: !59)
!592 = !DILocalVariable(name: "count1", scope: !586, file: !1, line: 669, type: !59)
!593 = !DILocalVariable(name: "restart", scope: !586, file: !1, line: 670, type: !59)
!594 = !DILocalVariable(name: "limit", scope: !586, file: !1, line: 678, type: !59)
!595 = !DILocalVariable(name: "limit_kind", scope: !586, file: !1, line: 679, type: !59)
!596 = !DILocalVariable(name: "limit_count", scope: !586, file: !1, line: 680, type: !59)
!597 = !DILocalVariable(name: "limit_state", scope: !586, file: !1, line: 681, type: !59)
!598 = !DILocation(line: 663, column: 5, scope: !586)
!599 = !DILocation(line: 663, scope: !586)
!600 = !DILocation(line: 666, column: 5, scope: !586)
!601 = !DILocation(line: 666, scope: !586)
!602 = !DILocation(line: 667, column: 5, scope: !586)
!603 = !DILocation(line: 667, scope: !586)
!604 = !DILocation(line: 668, column: 5, scope: !586)
!605 = !DILocation(line: 668, scope: !586)
!606 = !DILocation(line: 669, column: 5, scope: !586)
!607 = !DILocation(line: 669, scope: !586)
!608 = !DILocation(line: 670, column: 5, scope: !586)
!609 = !DILocation(line: 670, scope: !586)
!610 = !DILocation(line: 678, column: 5, scope: !586)
!611 = !DILocation(line: 678, scope: !586)
!612 = !DILocation(line: 679, column: 5, scope: !586)
!613 = !DILocation(line: 679, scope: !586)
!614 = !DILocation(line: 680, column: 5, scope: !586)
!615 = !DILocation(line: 680, scope: !586)
!616 = !DILocation(line: 681, column: 5, scope: !586)
!617 = !DILocation(line: 681, scope: !586)
!618 = !DILocation(line: 682, column: 5, scope: !586)
!619 = distinct !DISubprogram(name: "process_ffi_test_health_report", linkageName: "process_ffi_test_health_report", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !620)
!620 = !{!621, !622, !623, !624}
!621 = !DILocalVariable(name: "mgr", scope: !619, file: !1, line: 685, type: !59)
!622 = !DILocalVariable(name: "initial", scope: !619, file: !1, line: 687, type: !59)
!623 = !DILocalVariable(name: "all_busy", scope: !619, file: !1, line: 690, type: !59)
!624 = !DILocalVariable(name: "one_idle", scope: !619, file: !1, line: 692, type: !59)
!625 = !DILocation(line: 685, column: 5, scope: !619)
!626 = !DILocation(line: 685, scope: !619)
!627 = !DILocation(line: 687, column: 5, scope: !619)
!628 = !DILocation(line: 687, scope: !619)
!629 = !DILocation(line: 690, column: 5, scope: !619)
!630 = !DILocation(line: 690, scope: !619)
!631 = !DILocation(line: 692, column: 5, scope: !619)
!632 = !DILocation(line: 692, scope: !619)
!633 = !DILocation(line: 693, column: 5, scope: !619)
