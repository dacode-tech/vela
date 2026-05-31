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

define i64 @WorkerConfig.__field_get_pool_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %pool_size = load i64, ptr %f.ptr, align 8
  ret i64 %pool_size
}

define i64 @WorkerConfig.__field_set_pool_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerConfig.__field_get_transport(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %transport = load i64, ptr %f.ptr, align 8
  ret i64 %transport
}

define i64 @WorkerConfig.__field_set_transport(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerConfig.__field_get_timeout_secs(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %timeout_secs = load i64, ptr %f.ptr, align 8
  ret i64 %timeout_secs
}

define i64 @WorkerConfig.__field_set_timeout_secs(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerConfig.__field_get_max_memory_bytes(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %max_memory_bytes = load i64, ptr %f.ptr, align 8
  ret i64 %max_memory_bytes
}

define i64 @WorkerConfig.__field_set_max_memory_bytes(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerConfig.__field_get_max_cpu_secs(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %max_cpu_secs = load i64, ptr %f.ptr, align 8
  ret i64 %max_cpu_secs
}

define i64 @WorkerConfig.__field_set_max_cpu_secs(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerConfig.__field_get_restart_on_crash(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %restart_on_crash = load i64, ptr %f.ptr, align 8
  ret i64 %restart_on_crash
}

define i64 @WorkerConfig.__field_set_restart_on_crash(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerConfig.__field_get_max_restarts(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %max_restarts = load i64, ptr %f.ptr, align 8
  ret i64 %max_restarts
}

define i64 @WorkerConfig.__field_set_max_restarts(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerConfig.__field_get_apply_seccomp(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %apply_seccomp = load i64, ptr %f.ptr, align 8
  ret i64 %apply_seccomp
}

define i64 @WorkerConfig.__field_set_apply_seccomp(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerConfig.__field_get_profile_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  %profile_name = load i64, ptr %f.ptr, align 8
  ret i64 %profile_name
}

define i64 @WorkerConfig.__field_set_profile_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerConfig.__field_get_drop_privileges(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  %drop_privileges = load i64, ptr %f.ptr, align 8
  ret i64 %drop_privileges
}

define i64 @WorkerConfig.__field_set_drop_privileges(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerConfig.__field_get_worker_binary_path(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  %worker_binary_path = load i64, ptr %f.ptr, align 8
  ret i64 %worker_binary_path
}

define i64 @WorkerConfig.__field_set_worker_binary_path(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerConfig.__field_get_shmem_size_bytes(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11
  %shmem_size_bytes = load i64, ptr %f.ptr, align 8
  ret i64 %shmem_size_bytes
}

define i64 @WorkerConfig.__field_set_shmem_size_bytes(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerConfig.__field_get_module_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12
  %module_id = load i64, ptr %f.ptr, align 8
  ret i64 %module_id
}

define i64 @WorkerConfig.__field_set_module_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerProcess.__field_get_worker_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %worker_id = load i64, ptr %f.ptr, align 8
  ret i64 %worker_id
}

define i64 @WorkerProcess.__field_set_worker_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerProcess.__field_get_pid(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %pid = load i64, ptr %f.ptr, align 8
  ret i64 %pid
}

define i64 @WorkerProcess.__field_set_pid(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerProcess.__field_get_state(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %state = load i64, ptr %f.ptr, align 8
  ret i64 %state
}

define i64 @WorkerProcess.__field_set_state(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerProcess.__field_get_restart_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %restart_count = load i64, ptr %f.ptr, align 8
  ret i64 %restart_count
}

define i64 @WorkerProcess.__field_set_restart_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerProcess.__field_get_call_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %call_count = load i64, ptr %f.ptr, align 8
  ret i64 %call_count
}

define i64 @WorkerProcess.__field_set_call_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerProcess.__field_get_last_exit_code(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %last_exit_code = load i64, ptr %f.ptr, align 8
  ret i64 %last_exit_code
}

define i64 @WorkerProcess.__field_set_last_exit_code(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerProcess.__field_get_last_signal(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %last_signal = load i64, ptr %f.ptr, align 8
  ret i64 %last_signal
}

define i64 @WorkerProcess.__field_set_last_signal(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IpcBuffer.__field_get_buffer_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %buffer_id = load i64, ptr %f.ptr, align 8
  ret i64 %buffer_id
}

define i64 @IpcBuffer.__field_set_buffer_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IpcBuffer.__field_get_size_bytes(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %size_bytes = load i64, ptr %f.ptr, align 8
  ret i64 %size_bytes
}

define i64 @IpcBuffer.__field_set_size_bytes(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IpcBuffer.__field_get_is_allocated(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %is_allocated = load i64, ptr %f.ptr, align 8
  ret i64 %is_allocated
}

define i64 @IpcBuffer.__field_set_is_allocated(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IpcBuffer.__field_get_write_offset(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %write_offset = load i64, ptr %f.ptr, align 8
  ret i64 %write_offset
}

define i64 @IpcBuffer.__field_set_write_offset(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IpcBuffer.__field_get_read_offset(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %read_offset = load i64, ptr %f.ptr, align 8
  ret i64 %read_offset
}

define i64 @IpcBuffer.__field_set_read_offset(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MarshalDescriptor.__field_get_func_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %func_name = load i64, ptr %f.ptr, align 8
  ret i64 %func_name
}

define i64 @MarshalDescriptor.__field_set_func_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MarshalDescriptor.__field_get_param_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %param_count = load i64, ptr %f.ptr, align 8
  ret i64 %param_count
}

define i64 @MarshalDescriptor.__field_set_param_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MarshalDescriptor.__field_get_param_sizes(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %param_sizes = load i64, ptr %f.ptr, align 8
  ret i64 %param_sizes
}

define i64 @MarshalDescriptor.__field_set_param_sizes(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MarshalDescriptor.__field_get_result_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %result_size = load i64, ptr %f.ptr, align 8
  ret i64 %result_size
}

define i64 @MarshalDescriptor.__field_set_result_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MarshalDescriptor.__field_get_total_buffer_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %total_buffer_size = load i64, ptr %f.ptr, align 8
  ret i64 %total_buffer_size
}

define i64 @MarshalDescriptor.__field_set_total_buffer_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MarshalDescriptor.__field_get_needs_pointer_fixup(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %needs_pointer_fixup = load i64, ptr %f.ptr, align 8
  ret i64 %needs_pointer_fixup
}

define i64 @MarshalDescriptor.__field_set_needs_pointer_fixup(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_worker_ids(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %worker_ids = load i64, ptr %f.ptr, align 8
  ret i64 %worker_ids
}

define i64 @ProcessFfiManager.__field_set_worker_ids(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_worker_states(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %worker_states = load i64, ptr %f.ptr, align 8
  ret i64 %worker_states
}

define i64 @ProcessFfiManager.__field_set_worker_states(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_worker_restart_counts(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %worker_restart_counts = load i64, ptr %f.ptr, align 8
  ret i64 %worker_restart_counts
}

define i64 @ProcessFfiManager.__field_set_worker_restart_counts(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_worker_call_counts(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %worker_call_counts = load i64, ptr %f.ptr, align 8
  ret i64 %worker_call_counts
}

define i64 @ProcessFfiManager.__field_set_worker_call_counts(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_worker_last_exit_codes(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %worker_last_exit_codes = load i64, ptr %f.ptr, align 8
  ret i64 %worker_last_exit_codes
}

define i64 @ProcessFfiManager.__field_set_worker_last_exit_codes(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_worker_last_signals(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %worker_last_signals = load i64, ptr %f.ptr, align 8
  ret i64 %worker_last_signals
}

define i64 @ProcessFfiManager.__field_set_worker_last_signals(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_worker_handles(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %worker_handles = load i64, ptr %f.ptr, align 8
  ret i64 %worker_handles
}

define i64 @ProcessFfiManager.__field_set_worker_handles(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_spawner(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %spawner = load i64, ptr %f.ptr, align 8
  ret i64 %spawner
}

define i64 @ProcessFfiManager.__field_set_spawner(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_config(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  %config = load i64, ptr %f.ptr, align 8
  ret i64 %config
}

define i64 @ProcessFfiManager.__field_set_config(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_buffers(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  %buffers = load i64, ptr %f.ptr, align 8
  ret i64 %buffers
}

define i64 @ProcessFfiManager.__field_set_buffers(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_descriptors(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  %descriptors = load i64, ptr %f.ptr, align 8
  ret i64 %descriptors
}

define i64 @ProcessFfiManager.__field_set_descriptors(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_total_calls(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11
  %total_calls = load i64, ptr %f.ptr, align 8
  ret i64 %total_calls
}

define i64 @ProcessFfiManager.__field_set_total_calls(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_total_crashes(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12
  %total_crashes = load i64, ptr %f.ptr, align 8
  ret i64 %total_crashes
}

define i64 @ProcessFfiManager.__field_set_total_crashes(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_total_timeouts(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13
  %total_timeouts = load i64, ptr %f.ptr, align 8
  ret i64 %total_timeouts
}

define i64 @ProcessFfiManager.__field_set_total_timeouts(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_is_initialized(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14
  %is_initialized = load i64, ptr %f.ptr, align 8
  ret i64 %is_initialized
}

define i64 @ProcessFfiManager.__field_set_is_initialized(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_pool_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 15
  %pool_name = load i64, ptr %f.ptr, align 8
  ret i64 %pool_name
}

define i64 @ProcessFfiManager.__field_set_pool_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 15
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_module_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 16
  %module_id = load i64, ptr %f.ptr, align 8
  ret i64 %module_id
}

define i64 @ProcessFfiManager.__field_set_module_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 16
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CallResult.__field_get_success(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %success = load i64, ptr %f.ptr, align 8
  ret i64 %success
}

define i64 @CallResult.__field_set_success(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CallResult.__field_get_error_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %error_kind = load i64, ptr %f.ptr, align 8
  ret i64 %error_kind
}

define i64 @CallResult.__field_set_error_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CallResult.__field_get_error_message(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %error_message = load i64, ptr %f.ptr, align 8
  ret i64 %error_message
}

define i64 @CallResult.__field_set_error_message(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CallResult.__field_get_worker_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %worker_id = load i64, ptr %f.ptr, align 8
  ret i64 %worker_id
}

define i64 @CallResult.__field_set_worker_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CallResult.__field_get_duration_ms(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %duration_ms = load i64, ptr %f.ptr, align 8
  ret i64 %duration_ms
}

define i64 @CallResult.__field_set_duration_ms(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @transport_kind_name(i64 %0) !dbg !2 {
entry:
  %t = alloca i64, align 8
  store i64 %0, ptr %t, align 8
  %t1 = load i64, ptr %t, align 8, !tbaa !5
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %t1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !9
  ret i64 %match.val, !dbg !9

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !10

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !10
  br i1 %match.cmp3, label %match.arm2, label %match.end, !dbg !10

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !9
}

define i64 @worker_state_name(i64 %0) !dbg !11 {
entry:
  %s = alloca i64, align 8, !dbg !9
  store i64 %0, ptr %s, align 8, !dbg !9
  %s1 = load i64, ptr %s, align 8, !dbg !9, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !9
  store i64 0, ptr %match.res, align 8, !dbg !9
  %tag = and i64 %s1, 255, !dbg !9
  %match.cmp = icmp eq i64 %tag, 0, !dbg !9
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !9

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !12
  ret i64 %match.val, !dbg !12

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !13

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !13
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !13

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !14

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !14
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !14

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !15

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !15
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !15

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !16

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !16
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !16

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !12
}

define i64 @process_ffi_error_name(i64 %0) !dbg !17 {
entry:
  %e = alloca i64, align 8, !dbg !12
  store i64 %0, ptr %e, align 8, !dbg !12
  %e1 = load i64, ptr %e, align 8, !dbg !12, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !12
  store i64 0, ptr %match.res, align 8, !dbg !12
  %tag = and i64 %e1, 255, !dbg !12
  %match.cmp = icmp eq i64 %tag, 0, !dbg !12
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !12

match.end:                                        ; preds = %match.next19
  %match.val = load i64, ptr %match.res, align 8, !dbg !18
  ret i64 %match.val, !dbg !18

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !19

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !19
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !19

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !20

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !20
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !20

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !21

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !21
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !21

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !22

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !22
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !22

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !23

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !23
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !23

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !24

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !24
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !24

match.arm17:                                      ; preds = %match.next16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !25

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !25
  br i1 %match.cmp21, label %match.arm20, label %match.end, !dbg !25

match.arm20:                                      ; preds = %match.next19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !18
}

define internal i64 @worker_state_code(i64 %0) !dbg !26 {
entry:
  %s = alloca i64, align 8, !dbg !18
  store i64 %0, ptr %s, align 8, !dbg !18
  %s1 = load i64, ptr %s, align 8, !dbg !18, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !18
  store i64 0, ptr %match.res, align 8, !dbg !18
  %tag = and i64 %s1, 255, !dbg !18
  %match.cmp = icmp eq i64 %tag, 0, !dbg !18
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !18

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !27
  ret i64 %match.val, !dbg !27

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !28

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !28
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !28

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !29

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !29
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !29

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !30

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !30
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !30

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !31

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !31
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !31

match.arm11:                                      ; preds = %match.next10
  ret i64 4, !dbg !27
}

define internal i64 @worker_state_from_code(i64 %0) !dbg !32 {
entry:
  %code = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %code, align 8, !dbg !27
  %code1 = load i64, ptr %code, align 8, !dbg !27, !tbaa !5
  %eq = icmp eq i64 %code1, 0, !dbg !27
  %eq.i64 = zext i1 %eq to i64, !dbg !27
  %cond = trunc i64 %eq.i64 to i1, !dbg !27
  br i1 %cond, label %then, label %else, !dbg !27

then:                                             ; preds = %entry
  ret i64 0, !dbg !33

else:                                             ; preds = %entry
  br label %merge, !dbg !33

merge:                                            ; preds = %else
  %code2 = load i64, ptr %code, align 8, !dbg !33, !tbaa !5
  %eq3 = icmp eq i64 %code2, 1, !dbg !33
  %eq.i644 = zext i1 %eq3 to i64, !dbg !33
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !33
  br i1 %cond5, label %then6, label %else7, !dbg !33

then6:                                            ; preds = %merge
  ret i64 1, !dbg !34

else7:                                            ; preds = %merge
  br label %merge8, !dbg !34

merge8:                                           ; preds = %else7
  %code9 = load i64, ptr %code, align 8, !dbg !34, !tbaa !5
  %eq10 = icmp eq i64 %code9, 2, !dbg !34
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !34
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !34
  br i1 %cond12, label %then13, label %else14, !dbg !34

then13:                                           ; preds = %merge8
  ret i64 2, !dbg !35

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !35

merge15:                                          ; preds = %else14
  %code16 = load i64, ptr %code, align 8, !dbg !35, !tbaa !5
  %eq17 = icmp eq i64 %code16, 3, !dbg !35
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !35
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !35
  br i1 %cond19, label %then20, label %else21, !dbg !35

then20:                                           ; preds = %merge15
  ret i64 3, !dbg !36

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !36

merge22:                                          ; preds = %else21
  ret i64 4, !dbg !37
}

define i64 @worker_config_default() !dbg !38 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !39
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !39
  store i64 2, ptr %field, align 8, !dbg !39
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !39
  store i64 1, ptr %field1, align 8, !dbg !39
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !39
  store i64 30, ptr %field2, align 8, !dbg !39
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !39
  store i64 268435456, ptr %field3, align 8, !dbg !39
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !39
  store i64 60, ptr %field4, align 8, !dbg !39
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !39
  store i64 1, ptr %field5, align 8, !dbg !39
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !39
  store i64 3, ptr %field6, align 8, !dbg !39
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !39
  store i64 0, ptr %field7, align 8, !dbg !39
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !39
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %field8, align 8, !dbg !39
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !39
  store i64 0, ptr %field9, align 8, !dbg !39
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !39
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %field10, align 8, !dbg !39
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !39
  store i64 65536, ptr %field11, align 8, !dbg !39
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !39
  store i64 0, ptr %field12, align 8, !dbg !39
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !39
  ret i64 %struct.i64, !dbg !39
}

declare noalias ptr @malloc(i32)

define i64 @worker_config_strict(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !40 {
entry:
  %pool_size = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %pool_size, align 8, !dbg !39
  %timeout_secs = alloca i64, align 8, !dbg !39
  store i64 %1, ptr %timeout_secs, align 8, !dbg !39
  %binary_path = alloca i64, align 8, !dbg !39
  store i64 %2, ptr %binary_path, align 8, !dbg !39
  %profile_name = alloca i64, align 8, !dbg !39
  store i64 %3, ptr %profile_name, align 8, !dbg !39
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !41
  %pool_size1 = load i64, ptr %pool_size, align 8, !dbg !41, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !41
  store i64 %pool_size1, ptr %field, align 8, !dbg !41
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !41
  store i64 0, ptr %field2, align 8, !dbg !41
  %timeout_secs3 = load i64, ptr %timeout_secs, align 8, !dbg !41, !tbaa !5
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !41
  store i64 %timeout_secs3, ptr %field4, align 8, !dbg !41
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !41
  store i64 268435456, ptr %field5, align 8, !dbg !41
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !41
  store i64 60, ptr %field6, align 8, !dbg !41
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !41
  store i64 1, ptr %field7, align 8, !dbg !41
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !41
  store i64 5, ptr %field8, align 8, !dbg !41
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !41
  store i64 1, ptr %field9, align 8, !dbg !41
  %profile_name10 = load i64, ptr %profile_name, align 8, !dbg !41, !tbaa !5
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !41
  store i64 %profile_name10, ptr %field11, align 8, !dbg !41
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !41
  store i64 1, ptr %field12, align 8, !dbg !41
  %binary_path13 = load i64, ptr %binary_path, align 8, !dbg !41, !tbaa !5
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !41
  store i64 %binary_path13, ptr %field14, align 8, !dbg !41
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !41
  store i64 65536, ptr %field15, align 8, !dbg !41
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !41
  store i64 0, ptr %field16, align 8, !dbg !41
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !41
  ret i64 %struct.i64, !dbg !41
}

define i64 @worker_config_transport(i64 %0) !dbg !42 {
entry:
  %cfg = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %cfg, align 8, !dbg !41
  %cfg1 = load i64, ptr %cfg, align 8, !dbg !43, !tbaa !5
  %s.ptr = inttoptr i64 %cfg1 to ptr, !dbg !43
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !43
  %transport = load i64, ptr %field, align 8, !dbg !43
  ret i64 %transport, !dbg !43
}

define i64 @worker_config_profile_name(i64 %0) !dbg !44 {
entry:
  %cfg = alloca i64, align 8, !dbg !43
  store i64 %0, ptr %cfg, align 8, !dbg !43
  %cfg1 = load i64, ptr %cfg, align 8, !dbg !45, !tbaa !5
  %s.ptr = inttoptr i64 %cfg1 to ptr, !dbg !45
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !45
  %profile_name = load i64, ptr %field, align 8, !dbg !45
  ret i64 %profile_name, !dbg !45
}

define i64 @worker_config_worker_binary_path(i64 %0) !dbg !46 {
entry:
  %cfg = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %cfg, align 8, !dbg !45
  %cfg1 = load i64, ptr %cfg, align 8, !dbg !47, !tbaa !5
  %s.ptr = inttoptr i64 %cfg1 to ptr, !dbg !47
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !47
  %worker_binary_path = load i64, ptr %field, align 8, !dbg !47
  ret i64 %worker_binary_path, !dbg !47
}

define i64 @worker_process_new(i64 %0) !dbg !48 {
entry:
  %worker_id = alloca i64, align 8, !dbg !47
  store i64 %0, ptr %worker_id, align 8, !dbg !47
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !49
  %worker_id1 = load i64, ptr %worker_id, align 8, !dbg !49, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !49
  store i64 %worker_id1, ptr %field, align 8, !dbg !49
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !49
  store i64 0, ptr %field2, align 8, !dbg !49
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !49
  store i64 0, ptr %field3, align 8, !dbg !49
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !49
  store i64 0, ptr %field4, align 8, !dbg !49
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !49
  store i64 0, ptr %field5, align 8, !dbg !49
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !49
  store i64 0, ptr %field6, align 8, !dbg !49
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !49
  store i64 0, ptr %field7, align 8, !dbg !49
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !49
  ret i64 %struct.i64, !dbg !49
}

define i64 @worker_process_state(i64 %0) !dbg !50 {
entry:
  %w = alloca i64, align 8, !dbg !49
  store i64 %0, ptr %w, align 8, !dbg !49
  %w1 = load i64, ptr %w, align 8, !dbg !51, !tbaa !5
  %s.ptr = inttoptr i64 %w1 to ptr, !dbg !51
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !51
  %state = load i64, ptr %field, align 8, !dbg !51
  ret i64 %state, !dbg !51
}

define i64 @ipc_buffer_new(i64 %0, i64 %1) !dbg !52 {
entry:
  %buffer_id = alloca i64, align 8, !dbg !51
  store i64 %0, ptr %buffer_id, align 8, !dbg !51
  %size_bytes = alloca i64, align 8, !dbg !51
  store i64 %1, ptr %size_bytes, align 8, !dbg !51
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !53
  %buffer_id1 = load i64, ptr %buffer_id, align 8, !dbg !53, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !53
  store i64 %buffer_id1, ptr %field, align 8, !dbg !53
  %size_bytes2 = load i64, ptr %size_bytes, align 8, !dbg !53, !tbaa !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !53
  store i64 %size_bytes2, ptr %field3, align 8, !dbg !53
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !53
  store i64 1, ptr %field4, align 8, !dbg !53
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !53
  store i64 0, ptr %field5, align 8, !dbg !53
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !53
  store i64 0, ptr %field6, align 8, !dbg !53
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !53
  ret i64 %struct.i64, !dbg !53
}

define i64 @marshal_descriptor_new(i64 %0, i64 %1) !dbg !54 {
entry:
  %func_name = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %func_name, align 8, !dbg !53
  %param_count = alloca i64, align 8, !dbg !53
  store i64 %1, ptr %param_count, align 8, !dbg !53
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !55
  %func_name1 = load i64, ptr %func_name, align 8, !dbg !55, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !55
  store i64 %func_name1, ptr %field, align 8, !dbg !55
  %param_count2 = load i64, ptr %param_count, align 8, !dbg !55, !tbaa !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !55
  store i64 %param_count2, ptr %field3, align 8, !dbg !55
  %call = call i64 @List.new(), !dbg !55
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !55
  store i64 %call, ptr %field4, align 8, !dbg !55
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !55
  store i64 0, ptr %field5, align 8, !dbg !55
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !55
  store i64 0, ptr %field6, align 8, !dbg !55
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !55
  store i64 0, ptr %field7, align 8, !dbg !55
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !55
  ret i64 %struct.i64, !dbg !55
}

declare i64 @List.new()

define i64 @marshal_descriptor_func_name(i64 %0) !dbg !56 {
entry:
  %desc = alloca i64, align 8, !dbg !55
  store i64 %0, ptr %desc, align 8, !dbg !55
  %desc1 = load i64, ptr %desc, align 8, !dbg !57, !tbaa !5
  %s.ptr = inttoptr i64 %desc1 to ptr, !dbg !57
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !57
  %func_name = load i64, ptr %field, align 8, !dbg !57
  ret i64 %func_name, !dbg !57
}

define i64 @process_ffi_manager_new(i64 %0, i64 %1) !dbg !58 {
entry:
  %pool_name = alloca i64, align 8, !dbg !57
  store i64 %0, ptr %pool_name, align 8, !dbg !57
  %config = alloca i64, align 8, !dbg !57
  store i64 %1, ptr %config, align 8, !dbg !57
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !59
  %call = call i64 @List.new(), !dbg !59
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !59
  store i64 %call, ptr %field, align 8, !dbg !59
  %call1 = call i64 @List.new(), !dbg !59
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !59
  store i64 %call1, ptr %field2, align 8, !dbg !59
  %call3 = call i64 @List.new(), !dbg !59
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !59
  store i64 %call3, ptr %field4, align 8, !dbg !59
  %call5 = call i64 @List.new(), !dbg !59
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !59
  store i64 %call5, ptr %field6, align 8, !dbg !59
  %call7 = call i64 @List.new(), !dbg !59
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !59
  store i64 %call7, ptr %field8, align 8, !dbg !59
  %call9 = call i64 @List.new(), !dbg !59
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !59
  store i64 %call9, ptr %field10, align 8, !dbg !59
  %call11 = call i64 @List.new(), !dbg !59
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !59
  store i64 %call11, ptr %field12, align 8, !dbg !59
  %call13 = call i64 @worker_spawner_default(), !dbg !59
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !59
  store i64 %call13, ptr %field14, align 8, !dbg !59
  %config15 = load i64, ptr %config, align 8, !dbg !59, !tbaa !5
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !59
  store i64 %config15, ptr %field16, align 8, !dbg !59
  %call17 = call i64 @List.new(), !dbg !59
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !59
  store i64 %call17, ptr %field18, align 8, !dbg !59
  %call19 = call i64 @List.new(), !dbg !59
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !59
  store i64 %call19, ptr %field20, align 8, !dbg !59
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !59
  store i64 0, ptr %field21, align 8, !dbg !59
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !59
  store i64 0, ptr %field22, align 8, !dbg !59
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !59
  store i64 0, ptr %field23, align 8, !dbg !59
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 14, !dbg !59
  store i64 0, ptr %field24, align 8, !dbg !59
  %pool_name25 = load i64, ptr %pool_name, align 8, !dbg !59, !tbaa !5
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 15, !dbg !59
  store i64 %pool_name25, ptr %field26, align 8, !dbg !59
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 16, !dbg !59
  store i64 0, ptr %field27, align 8, !dbg !59
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !59
  ret i64 %struct.i64, !dbg !59
}

declare i64 @worker_spawner_default()

define i64 @process_ffi_set_spawner(i64 %0, i64 %1) !dbg !60 {
entry:
  %mgr = alloca i64, align 8, !dbg !59
  store i64 %0, ptr %mgr, align 8, !dbg !59
  %spawner = alloca i64, align 8, !dbg !59
  store i64 %1, ptr %spawner, align 8, !dbg !59
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !59, !tbaa !5
  %s.ptr = inttoptr i64 %mgr1 to ptr, !dbg !59
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !59
  %is_initialized = load i64, ptr %field, align 8, !dbg !59
  %cond = trunc i64 %is_initialized to i1, !dbg !59
  br i1 %cond, label %then, label %else, !dbg !59

then:                                             ; preds = %entry
  ret i64 0, !dbg !65

else:                                             ; preds = %entry
  br label %merge, !dbg !65

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !66
  store i64 0, ptr %i, align 8, !dbg !66, !tbaa !5
    #dbg_declare(ptr %i, !62, !DIExpression(), !67)
  br label %while.cond, !dbg !68

while.cond:                                       ; preds = %merge16, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !68, !tbaa !5
  %mgr3 = load i64, ptr %mgr, align 8, !dbg !68, !tbaa !5
  %s.ptr4 = inttoptr i64 %mgr3 to ptr, !dbg !68
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 6, !dbg !68
  %worker_handles = load i64, ptr %field5, align 8, !dbg !68
  %call = call i64 @List.len(i64 %worker_handles), !dbg !68
  %lt = icmp slt i64 %i2, %call, !dbg !68
  %lt.i64 = zext i1 %lt to i64, !dbg !68
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !68
  br i1 %cond6, label %while.body, label %while.end, !dbg !68

while.body:                                       ; preds = %while.cond
  %mgr7 = load i64, ptr %mgr, align 8, !dbg !69, !tbaa !5
  %s.ptr8 = inttoptr i64 %mgr7 to ptr, !dbg !69
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 6, !dbg !69
  %worker_handles10 = load i64, ptr %field9, align 8, !dbg !69
  %i11 = load i64, ptr %i, align 8, !dbg !69, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %worker_handles10, i64 %i11), !dbg !69
  %h = alloca i64, align 8, !dbg !69
  store i64 %tget, ptr %h, align 8, !dbg !69
    #dbg_declare(ptr %h, !64, !DIExpression(), !70)
  %call12 = call i64 @worker_handle_is_zero(i64 %tget), !dbg !69
  %not.cmp = icmp eq i64 %call12, 0, !dbg !69
  %not = zext i1 %not.cmp to i64, !dbg !69
  %cond13 = trunc i64 %not to i1, !dbg !69
  br i1 %cond13, label %then14, label %else15, !dbg !69

while.end:                                        ; preds = %while.cond
  %spawner18 = load i64, ptr %spawner, align 8, !dbg !71, !tbaa !5
  %mgr19 = load i64, ptr %mgr, align 8, !dbg !71, !tbaa !5
  %s.ptr20 = inttoptr i64 %mgr19 to ptr, !dbg !71
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 7, !dbg !71
  store i64 %spawner18, ptr %field21, align 8, !dbg !71
  ret i64 1, !dbg !72

then14:                                           ; preds = %while.body
  ret i64 0, !dbg !73

else15:                                           ; preds = %while.body
  br label %merge16, !dbg !73

merge16:                                          ; preds = %else15
  %i17 = load i64, ptr %i, align 8, !dbg !74, !tbaa !5
  %add = add i64 %i17, 1, !dbg !74
  store i64 %add, ptr %i, align 8, !dbg !74, !tbaa !5
  br label %while.cond, !dbg !74
}

declare i64 @List.len(i64)

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @worker_handle_is_zero(i64)

define i64 @process_ffi_spawner_kind(i64 %0) !dbg !75 {
entry:
  %mgr = alloca i64, align 8, !dbg !72
  store i64 %0, ptr %mgr, align 8, !dbg !72
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !76, !tbaa !5
  %s.ptr = inttoptr i64 %mgr1 to ptr, !dbg !76
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !76
  %spawner = load i64, ptr %field, align 8, !dbg !76
  %call = call i64 @worker_spawner_kind(i64 %spawner), !dbg !76
  ret i64 %call, !dbg !76
}

declare i64 @worker_spawner_kind(i64)

define i64 @process_ffi_init_pool(i64 %0) !dbg !77 {
entry:
  %mgr = alloca i64, align 8, !dbg !76
  store i64 %0, ptr %mgr, align 8, !dbg !76
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !76, !tbaa !5
  %s.ptr = inttoptr i64 %mgr1 to ptr, !dbg !76
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !76
  %is_initialized = load i64, ptr %field, align 8, !dbg !76
  %cond = trunc i64 %is_initialized to i1, !dbg !76
  br i1 %cond, label %then, label %else, !dbg !76

then:                                             ; preds = %entry
  ret i64 0, !dbg !82

else:                                             ; preds = %entry
  br label %merge, !dbg !82

merge:                                            ; preds = %else
  %mgr2 = load i64, ptr %mgr, align 8, !dbg !82, !tbaa !5
  %s.ptr3 = inttoptr i64 %mgr2 to ptr, !dbg !82
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 8, !dbg !82
  %config = load i64, ptr %field4, align 8, !dbg !82
  %s.ptr5 = inttoptr i64 %config to ptr, !dbg !82
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !82
  %pool_size = load i64, ptr %field6, align 8, !dbg !82
  %eq = icmp eq i64 %pool_size, 0, !dbg !82
  %eq.i64 = zext i1 %eq to i64, !dbg !82
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !82
  br i1 %cond7, label %then8, label %else9, !dbg !82

then8:                                            ; preds = %merge
  ret i64 0, !dbg !83

else9:                                            ; preds = %merge
  br label %merge10, !dbg !83

merge10:                                          ; preds = %else9
  %id = alloca i64, align 8, !dbg !84
  store i64 0, ptr %id, align 8, !dbg !84, !tbaa !5
    #dbg_declare(ptr %id, !79, !DIExpression(), !85)
  br label %while.cond, !dbg !86

while.cond:                                       ; preds = %while.body, %merge10
  %id11 = load i64, ptr %id, align 8, !dbg !86, !tbaa !5
  %mgr12 = load i64, ptr %mgr, align 8, !dbg !86, !tbaa !5
  %s.ptr13 = inttoptr i64 %mgr12 to ptr, !dbg !86
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 8, !dbg !86
  %config15 = load i64, ptr %field14, align 8, !dbg !86
  %s.ptr16 = inttoptr i64 %config15 to ptr, !dbg !86
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 0, !dbg !86
  %pool_size18 = load i64, ptr %field17, align 8, !dbg !86
  %lt = icmp slt i64 %id11, %pool_size18, !dbg !86
  %lt.i64 = zext i1 %lt to i64, !dbg !86
  %cond19 = trunc i64 %lt.i64 to i1, !dbg !86
  br i1 %cond19, label %while.body, label %while.end, !dbg !86

while.body:                                       ; preds = %while.cond
  %mgr20 = load i64, ptr %mgr, align 8, !dbg !86, !tbaa !5
  %s.ptr21 = inttoptr i64 %mgr20 to ptr, !dbg !86
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 0, !dbg !86
  %worker_ids = load i64, ptr %field22, align 8, !dbg !86
  %id23 = load i64, ptr %id, align 8, !dbg !86, !tbaa !5
  %call = call i64 @List.push(i64 %worker_ids, i64 %id23), !dbg !86
  %mgr24 = load i64, ptr %mgr, align 8, !dbg !86, !tbaa !5
  %s.ptr25 = inttoptr i64 %mgr24 to ptr, !dbg !86
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 1, !dbg !86
  %worker_states = load i64, ptr %field26, align 8, !dbg !86
  %call27 = call i64 @worker_state_code(i64 0), !dbg !86
  %call28 = call i64 @List.push(i64 %worker_states, i64 %call27), !dbg !86
  %mgr29 = load i64, ptr %mgr, align 8, !dbg !86, !tbaa !5
  %s.ptr30 = inttoptr i64 %mgr29 to ptr, !dbg !86
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 2, !dbg !86
  %worker_restart_counts = load i64, ptr %field31, align 8, !dbg !86
  %call32 = call i64 @List.push(i64 %worker_restart_counts, i64 0), !dbg !86
  %mgr33 = load i64, ptr %mgr, align 8, !dbg !86, !tbaa !5
  %s.ptr34 = inttoptr i64 %mgr33 to ptr, !dbg !86
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 3, !dbg !86
  %worker_call_counts = load i64, ptr %field35, align 8, !dbg !86
  %call36 = call i64 @List.push(i64 %worker_call_counts, i64 0), !dbg !86
  %mgr37 = load i64, ptr %mgr, align 8, !dbg !86, !tbaa !5
  %s.ptr38 = inttoptr i64 %mgr37 to ptr, !dbg !86
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 4, !dbg !86
  %worker_last_exit_codes = load i64, ptr %field39, align 8, !dbg !86
  %call40 = call i64 @List.push(i64 %worker_last_exit_codes, i64 0), !dbg !86
  %mgr41 = load i64, ptr %mgr, align 8, !dbg !86, !tbaa !5
  %s.ptr42 = inttoptr i64 %mgr41 to ptr, !dbg !86
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 5, !dbg !86
  %worker_last_signals = load i64, ptr %field43, align 8, !dbg !86
  %call44 = call i64 @List.push(i64 %worker_last_signals, i64 0), !dbg !86
  %mgr45 = load i64, ptr %mgr, align 8, !dbg !86, !tbaa !5
  %s.ptr46 = inttoptr i64 %mgr45 to ptr, !dbg !86
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 6, !dbg !86
  %worker_handles = load i64, ptr %field47, align 8, !dbg !86
  %call48 = call i64 @worker_handle_zero(), !dbg !86
  %call49 = call i64 @List.push(i64 %worker_handles, i64 %call48), !dbg !86
  %id50 = load i64, ptr %id, align 8, !dbg !87, !tbaa !5
  %add = add i64 %id50, 1, !dbg !87
  store i64 %add, ptr %id, align 8, !dbg !87, !tbaa !5
  br label %while.cond, !dbg !87

while.end:                                        ; preds = %while.cond
  %mgr51 = load i64, ptr %mgr, align 8, !dbg !88, !tbaa !5
  %s.ptr52 = inttoptr i64 %mgr51 to ptr, !dbg !88
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 14, !dbg !88
  store i64 1, ptr %field53, align 8, !dbg !88
  %mgr54 = load i64, ptr %mgr, align 8, !dbg !88, !tbaa !5
  %s.ptr55 = inttoptr i64 %mgr54 to ptr, !dbg !88
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 8, !dbg !88
  %config57 = load i64, ptr %field56, align 8, !dbg !88
  %s.ptr58 = inttoptr i64 %config57 to ptr, !dbg !88
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 10, !dbg !88
  %worker_binary_path = load i64, ptr %field59, align 8, !dbg !88
  %streq = call i64 @str_eq(i64 %worker_binary_path, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !88
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !88
  %strne = zext i1 %strne.cmp to i64, !dbg !88
  %cond60 = trunc i64 %strne to i1, !dbg !88
  br i1 %cond60, label %then61, label %else62, !dbg !88

then61:                                           ; preds = %while.end
  %spawn_id = alloca i64, align 8, !dbg !89
  store i64 0, ptr %spawn_id, align 8, !dbg !89, !tbaa !5
    #dbg_declare(ptr %spawn_id, !80, !DIExpression(), !90)
  br label %while.cond64, !dbg !91

else62:                                           ; preds = %while.end
  br label %merge63, !dbg !92

merge63:                                          ; preds = %else62, %while.end66
  %ifval = phi i64 [ 0, %while.end66 ], [ 0, %else62 ], !dbg !92
  ret i64 1, !dbg !93

while.cond64:                                     ; preds = %merge84, %then61
  %spawn_id67 = load i64, ptr %spawn_id, align 8, !dbg !91, !tbaa !5
  %mgr68 = load i64, ptr %mgr, align 8, !dbg !91, !tbaa !5
  %s.ptr69 = inttoptr i64 %mgr68 to ptr, !dbg !91
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 8, !dbg !91
  %config71 = load i64, ptr %field70, align 8, !dbg !91
  %s.ptr72 = inttoptr i64 %config71 to ptr, !dbg !91
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 0, !dbg !91
  %pool_size74 = load i64, ptr %field73, align 8, !dbg !91
  %lt75 = icmp slt i64 %spawn_id67, %pool_size74, !dbg !91
  %lt.i6476 = zext i1 %lt75 to i64, !dbg !91
  %cond77 = trunc i64 %lt.i6476 to i1, !dbg !91
  br i1 %cond77, label %while.body65, label %while.end66, !dbg !91

while.body65:                                     ; preds = %while.cond64
  %mgr78 = load i64, ptr %mgr, align 8, !dbg !94, !tbaa !5
  %spawn_id79 = load i64, ptr %spawn_id, align 8, !dbg !94, !tbaa !5
  %call80 = call i64 @process_ffi_spawn_worker(i64 %mgr78, i64 %spawn_id79), !dbg !94
  %ok = alloca i64, align 8, !dbg !94
  store i64 %call80, ptr %ok, align 8, !dbg !94
    #dbg_declare(ptr %ok, !81, !DIExpression(), !95)
  %not.cmp = icmp eq i64 %call80, 0, !dbg !94
  %not = zext i1 %not.cmp to i64, !dbg !94
  %cond81 = trunc i64 %not to i1, !dbg !94
  br i1 %cond81, label %then82, label %else83, !dbg !94

while.end66:                                      ; preds = %while.cond64
  br label %merge63, !dbg !92

then82:                                           ; preds = %while.body65
  %mgr85 = load i64, ptr %mgr, align 8, !dbg !94, !tbaa !5
  %call86 = call i64 @process_ffi_destroy_pool(i64 %mgr85), !dbg !94
  ret i64 0, !dbg !96

else83:                                           ; preds = %while.body65
  br label %merge84, !dbg !96

merge84:                                          ; preds = %else83
  %spawn_id87 = load i64, ptr %spawn_id, align 8, !dbg !92, !tbaa !5
  %add88 = add i64 %spawn_id87, 1, !dbg !92
  store i64 %add88, ptr %spawn_id, align 8, !dbg !92, !tbaa !5
  br label %while.cond64, !dbg !92
}

declare i64 @List.push(i64, i64)

declare i64 @worker_handle_zero()

declare i64 @str_eq(i64, i64)

declare i64 @process_ffi_spawn_worker(i64, i64)

declare i64 @process_ffi_destroy_pool(i64)

define i64 @process_ffi_find_idle_worker(i64 %0) !dbg !97 {
entry:
  %mgr = alloca i64, align 8, !dbg !93
  store i64 %0, ptr %mgr, align 8, !dbg !93
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !98, !tbaa !5
  %s.ptr = inttoptr i64 %mgr1 to ptr, !dbg !98
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !98
  %worker_ids = load i64, ptr %field, align 8, !dbg !98
  %call = call i64 @List.len(i64 %worker_ids), !dbg !98
  %i = alloca i64, align 8, !dbg !98
  store i64 0, ptr %i, align 8, !dbg !98
  br label %for.cond, !dbg !98

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !98
  %cmp = icmp slt i64 %i2, %call, !dbg !98
  br i1 %cmp, label %for.body, label %for.end, !dbg !98

for.body:                                         ; preds = %for.cond
  %mgr3 = load i64, ptr %mgr, align 8, !dbg !98, !tbaa !5
  %s.ptr4 = inttoptr i64 %mgr3 to ptr, !dbg !98
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !98
  %worker_states = load i64, ptr %field5, align 8, !dbg !98
  %i6 = load i64, ptr %i, align 8, !dbg !98, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %worker_states, i64 %i6), !dbg !98
  %call7 = call i64 @worker_state_code(i64 0), !dbg !98
  %eq = icmp eq i64 %tget, %call7, !dbg !98
  %eq.i64 = zext i1 %eq to i64, !dbg !98
  %cond = trunc i64 %eq.i64 to i1, !dbg !98
  br i1 %cond, label %then, label %else, !dbg !98

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !99
  %i.next = add i64 %i.cur, 1, !dbg !99
  store i64 %i.next, ptr %i, align 8, !dbg !99
  br label %for.cond, !dbg !99

for.end:                                          ; preds = %for.cond
  %mgr14 = load i64, ptr %mgr, align 8, !dbg !100, !tbaa !5
  %s.ptr15 = inttoptr i64 %mgr14 to ptr, !dbg !100
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 8, !dbg !100
  %config = load i64, ptr %field16, align 8, !dbg !100
  %s.ptr17 = inttoptr i64 %config to ptr, !dbg !100
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 0, !dbg !100
  %pool_size = load i64, ptr %field18, align 8, !dbg !100
  ret i64 %pool_size, !dbg !100

then:                                             ; preds = %for.body
  %mgr8 = load i64, ptr %mgr, align 8, !dbg !99, !tbaa !5
  %s.ptr9 = inttoptr i64 %mgr8 to ptr, !dbg !99
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !99
  %worker_ids11 = load i64, ptr %field10, align 8, !dbg !99
  %i12 = load i64, ptr %i, align 8, !dbg !99, !tbaa !5
  %tget13 = call i64 @__typed_list_get_8(i64 %worker_ids11, i64 %i12), !dbg !99
  ret i64 %tget13, !dbg !99

else:                                             ; preds = %for.body
  br label %merge, !dbg !99

merge:                                            ; preds = %else
  br label %for.inc, !dbg !99
}

define i64 @process_ffi_mark_busy(i64 %0, i64 %1) !dbg !101 {
entry:
  %mgr = alloca i64, align 8, !dbg !100
  store i64 %0, ptr %mgr, align 8, !dbg !100
  %worker_id = alloca i64, align 8, !dbg !100
  store i64 %1, ptr %worker_id, align 8, !dbg !100
  %ids = alloca i64, align 8, !dbg !113
  %call = call i64 @List.new(), !dbg !113
  store i64 %call, ptr %ids, align 8, !dbg !113, !tbaa !5
    #dbg_declare(ptr %ids, !103, !DIExpression(), !114)
  %states = alloca i64, align 8, !dbg !115
  %call1 = call i64 @List.new(), !dbg !115
  store i64 %call1, ptr %states, align 8, !dbg !115, !tbaa !5
    #dbg_declare(ptr %states, !104, !DIExpression(), !116)
  %restarts = alloca i64, align 8, !dbg !117
  %call2 = call i64 @List.new(), !dbg !117
  store i64 %call2, ptr %restarts, align 8, !dbg !117, !tbaa !5
    #dbg_declare(ptr %restarts, !105, !DIExpression(), !118)
  %calls = alloca i64, align 8, !dbg !119
  %call3 = call i64 @List.new(), !dbg !119
  store i64 %call3, ptr %calls, align 8, !dbg !119, !tbaa !5
    #dbg_declare(ptr %calls, !106, !DIExpression(), !120)
  %exits = alloca i64, align 8, !dbg !121
  %call4 = call i64 @List.new(), !dbg !121
  store i64 %call4, ptr %exits, align 8, !dbg !121, !tbaa !5
    #dbg_declare(ptr %exits, !107, !DIExpression(), !122)
  %signals = alloca i64, align 8, !dbg !123
  %call5 = call i64 @List.new(), !dbg !123
  store i64 %call5, ptr %signals, align 8, !dbg !123, !tbaa !5
    #dbg_declare(ptr %signals, !108, !DIExpression(), !124)
  %found = alloca i64, align 8, !dbg !125
  store i64 0, ptr %found, align 8, !dbg !125, !tbaa !5
    #dbg_declare(ptr %found, !109, !DIExpression(), !126)
  %call6 = call i64 @worker_state_code(i64 0), !dbg !127
  %idle_code = alloca i64, align 8, !dbg !127
  store i64 %call6, ptr %idle_code, align 8, !dbg !127
    #dbg_declare(ptr %idle_code, !110, !DIExpression(), !128)
  %call7 = call i64 @worker_state_code(i64 1), !dbg !129
  %busy_code = alloca i64, align 8, !dbg !129
  store i64 %call7, ptr %busy_code, align 8, !dbg !129
    #dbg_declare(ptr %busy_code, !111, !DIExpression(), !130)
  %mgr8 = load i64, ptr %mgr, align 8, !dbg !131, !tbaa !5
  %s.ptr = inttoptr i64 %mgr8 to ptr, !dbg !131
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !131
  %worker_ids = load i64, ptr %field, align 8, !dbg !131
  %call9 = call i64 @List.len(i64 %worker_ids), !dbg !131
  %i = alloca i64, align 8, !dbg !131
  store i64 0, ptr %i, align 8, !dbg !131
  br label %for.cond, !dbg !131

for.cond:                                         ; preds = %for.inc, %entry
  %i10 = load i64, ptr %i, align 8, !dbg !131
  %cmp = icmp slt i64 %i10, %call9, !dbg !131
  br i1 %cmp, label %for.body, label %for.end, !dbg !131

for.body:                                         ; preds = %for.cond
  %mgr11 = load i64, ptr %mgr, align 8, !dbg !132, !tbaa !5
  %s.ptr12 = inttoptr i64 %mgr11 to ptr, !dbg !132
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !132
  %worker_ids14 = load i64, ptr %field13, align 8, !dbg !132
  %i15 = load i64, ptr %i, align 8, !dbg !132, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %worker_ids14, i64 %i15), !dbg !132
  %id = alloca i64, align 8, !dbg !132
  store i64 %tget, ptr %id, align 8, !dbg !132
    #dbg_declare(ptr %id, !112, !DIExpression(), !133)
  %ids16 = load i64, ptr %ids, align 8, !dbg !132, !tbaa !5
  %call17 = call i64 @List.push(i64 %ids16, i64 %tget), !dbg !132
  %restarts18 = load i64, ptr %restarts, align 8, !dbg !132, !tbaa !5
  %mgr19 = load i64, ptr %mgr, align 8, !dbg !132, !tbaa !5
  %s.ptr20 = inttoptr i64 %mgr19 to ptr, !dbg !132
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 2, !dbg !132
  %worker_restart_counts = load i64, ptr %field21, align 8, !dbg !132
  %i22 = load i64, ptr %i, align 8, !dbg !132, !tbaa !5
  %tget23 = call i64 @__typed_list_get_8(i64 %worker_restart_counts, i64 %i22), !dbg !132
  %call24 = call i64 @List.push(i64 %restarts18, i64 %tget23), !dbg !132
  %exits25 = load i64, ptr %exits, align 8, !dbg !132, !tbaa !5
  %mgr26 = load i64, ptr %mgr, align 8, !dbg !132, !tbaa !5
  %s.ptr27 = inttoptr i64 %mgr26 to ptr, !dbg !132
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 4, !dbg !132
  %worker_last_exit_codes = load i64, ptr %field28, align 8, !dbg !132
  %i29 = load i64, ptr %i, align 8, !dbg !132, !tbaa !5
  %tget30 = call i64 @__typed_list_get_8(i64 %worker_last_exit_codes, i64 %i29), !dbg !132
  %call31 = call i64 @List.push(i64 %exits25, i64 %tget30), !dbg !132
  %signals32 = load i64, ptr %signals, align 8, !dbg !132, !tbaa !5
  %mgr33 = load i64, ptr %mgr, align 8, !dbg !132, !tbaa !5
  %s.ptr34 = inttoptr i64 %mgr33 to ptr, !dbg !132
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 5, !dbg !132
  %worker_last_signals = load i64, ptr %field35, align 8, !dbg !132
  %i36 = load i64, ptr %i, align 8, !dbg !132, !tbaa !5
  %tget37 = call i64 @__typed_list_get_8(i64 %worker_last_signals, i64 %i36), !dbg !132
  %call38 = call i64 @List.push(i64 %signals32, i64 %tget37), !dbg !132
  %worker_id39 = load i64, ptr %worker_id, align 8, !dbg !132, !tbaa !5
  %eq = icmp eq i64 %tget, %worker_id39, !dbg !132
  %eq.i64 = zext i1 %eq to i64, !dbg !132
  %and.l = trunc i64 %eq.i64 to i1, !dbg !132
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !132

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !134
  %i.next = add i64 %i.cur, 1, !dbg !134
  store i64 %i.next, ptr %i, align 8, !dbg !134
  br label %for.cond, !dbg !134

for.end:                                          ; preds = %for.cond
  %ids72 = load i64, ptr %ids, align 8, !dbg !135, !tbaa !5
  %mgr73 = load i64, ptr %mgr, align 8, !dbg !135, !tbaa !5
  %s.ptr74 = inttoptr i64 %mgr73 to ptr, !dbg !135
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 0, !dbg !135
  store i64 %ids72, ptr %field75, align 8, !dbg !135
  %states76 = load i64, ptr %states, align 8, !dbg !136, !tbaa !5
  %mgr77 = load i64, ptr %mgr, align 8, !dbg !136, !tbaa !5
  %s.ptr78 = inttoptr i64 %mgr77 to ptr, !dbg !136
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr78, i32 0, i32 1, !dbg !136
  store i64 %states76, ptr %field79, align 8, !dbg !136
  %restarts80 = load i64, ptr %restarts, align 8, !dbg !137, !tbaa !5
  %mgr81 = load i64, ptr %mgr, align 8, !dbg !137, !tbaa !5
  %s.ptr82 = inttoptr i64 %mgr81 to ptr, !dbg !137
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr82, i32 0, i32 2, !dbg !137
  store i64 %restarts80, ptr %field83, align 8, !dbg !137
  %calls84 = load i64, ptr %calls, align 8, !dbg !138, !tbaa !5
  %mgr85 = load i64, ptr %mgr, align 8, !dbg !138, !tbaa !5
  %s.ptr86 = inttoptr i64 %mgr85 to ptr, !dbg !138
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr86, i32 0, i32 3, !dbg !138
  store i64 %calls84, ptr %field87, align 8, !dbg !138
  %exits88 = load i64, ptr %exits, align 8, !dbg !139, !tbaa !5
  %mgr89 = load i64, ptr %mgr, align 8, !dbg !139, !tbaa !5
  %s.ptr90 = inttoptr i64 %mgr89 to ptr, !dbg !139
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr90, i32 0, i32 4, !dbg !139
  store i64 %exits88, ptr %field91, align 8, !dbg !139
  %signals92 = load i64, ptr %signals, align 8, !dbg !140, !tbaa !5
  %mgr93 = load i64, ptr %mgr, align 8, !dbg !140, !tbaa !5
  %s.ptr94 = inttoptr i64 %mgr93 to ptr, !dbg !140
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr94, i32 0, i32 5, !dbg !140
  store i64 %signals92, ptr %field95, align 8, !dbg !140
  %found96 = load i64, ptr %found, align 8, !dbg !141, !tbaa !5
  ret i64 %found96, !dbg !141

and.rhs:                                          ; preds = %for.body
  %mgr40 = load i64, ptr %mgr, align 8, !dbg !132, !tbaa !5
  %s.ptr41 = inttoptr i64 %mgr40 to ptr, !dbg !132
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 1, !dbg !132
  %worker_states = load i64, ptr %field42, align 8, !dbg !132
  %i43 = load i64, ptr %i, align 8, !dbg !132, !tbaa !5
  %tget44 = call i64 @__typed_list_get_8(i64 %worker_states, i64 %i43), !dbg !132
  %eq45 = icmp eq i64 %tget44, %call6, !dbg !132
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !132
  %and.r = trunc i64 %eq.i6446 to i1, !dbg !132
  br label %and.merge, !dbg !132

and.merge:                                        ; preds = %and.rhs, %for.body
  %and = phi i64 [ 0, %for.body ], [ %eq.i6446, %and.rhs ], !dbg !132
  %cond = trunc i64 %and to i1, !dbg !132
  br i1 %cond, label %then, label %else, !dbg !132

then:                                             ; preds = %and.merge
  %states47 = load i64, ptr %states, align 8, !dbg !132, !tbaa !5
  %call48 = call i64 @List.push(i64 %states47, i64 %call7), !dbg !132
  %calls49 = load i64, ptr %calls, align 8, !dbg !132, !tbaa !5
  %mgr50 = load i64, ptr %mgr, align 8, !dbg !132, !tbaa !5
  %s.ptr51 = inttoptr i64 %mgr50 to ptr, !dbg !132
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 3, !dbg !132
  %worker_call_counts = load i64, ptr %field52, align 8, !dbg !132
  %i53 = load i64, ptr %i, align 8, !dbg !132, !tbaa !5
  %tget54 = call i64 @__typed_list_get_8(i64 %worker_call_counts, i64 %i53), !dbg !132
  %add = add i64 %tget54, 1, !dbg !132
  %call55 = call i64 @List.push(i64 %calls49, i64 %add), !dbg !132
  store i64 1, ptr %found, align 8, !dbg !134, !tbaa !5
  br label %merge, !dbg !134

else:                                             ; preds = %and.merge
  %states56 = load i64, ptr %states, align 8, !dbg !134, !tbaa !5
  %mgr57 = load i64, ptr %mgr, align 8, !dbg !134, !tbaa !5
  %s.ptr58 = inttoptr i64 %mgr57 to ptr, !dbg !134
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 1, !dbg !134
  %worker_states60 = load i64, ptr %field59, align 8, !dbg !134
  %i61 = load i64, ptr %i, align 8, !dbg !134, !tbaa !5
  %tget62 = call i64 @__typed_list_get_8(i64 %worker_states60, i64 %i61), !dbg !134
  %call63 = call i64 @List.push(i64 %states56, i64 %tget62), !dbg !134
  %calls64 = load i64, ptr %calls, align 8, !dbg !134, !tbaa !5
  %mgr65 = load i64, ptr %mgr, align 8, !dbg !134, !tbaa !5
  %s.ptr66 = inttoptr i64 %mgr65 to ptr, !dbg !134
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 3, !dbg !134
  %worker_call_counts68 = load i64, ptr %field67, align 8, !dbg !134
  %i69 = load i64, ptr %i, align 8, !dbg !134, !tbaa !5
  %tget70 = call i64 @__typed_list_get_8(i64 %worker_call_counts68, i64 %i69), !dbg !134
  %call71 = call i64 @List.push(i64 %calls64, i64 %tget70), !dbg !134
  br label %merge, !dbg !134

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ %call71, %else ], !dbg !134
  br label %for.inc, !dbg !134
}

define i64 @process_ffi_mark_idle(i64 %0, i64 %1) !dbg !142 {
entry:
  %mgr = alloca i64, align 8, !dbg !141
  store i64 %0, ptr %mgr, align 8, !dbg !141
  %worker_id = alloca i64, align 8, !dbg !141
  store i64 %1, ptr %worker_id, align 8, !dbg !141
  %ids = alloca i64, align 8, !dbg !154
  %call = call i64 @List.new(), !dbg !154
  store i64 %call, ptr %ids, align 8, !dbg !154, !tbaa !5
    #dbg_declare(ptr %ids, !144, !DIExpression(), !155)
  %states = alloca i64, align 8, !dbg !156
  %call1 = call i64 @List.new(), !dbg !156
  store i64 %call1, ptr %states, align 8, !dbg !156, !tbaa !5
    #dbg_declare(ptr %states, !145, !DIExpression(), !157)
  %restarts = alloca i64, align 8, !dbg !158
  %call2 = call i64 @List.new(), !dbg !158
  store i64 %call2, ptr %restarts, align 8, !dbg !158, !tbaa !5
    #dbg_declare(ptr %restarts, !146, !DIExpression(), !159)
  %calls = alloca i64, align 8, !dbg !160
  %call3 = call i64 @List.new(), !dbg !160
  store i64 %call3, ptr %calls, align 8, !dbg !160, !tbaa !5
    #dbg_declare(ptr %calls, !147, !DIExpression(), !161)
  %exits = alloca i64, align 8, !dbg !162
  %call4 = call i64 @List.new(), !dbg !162
  store i64 %call4, ptr %exits, align 8, !dbg !162, !tbaa !5
    #dbg_declare(ptr %exits, !148, !DIExpression(), !163)
  %signals = alloca i64, align 8, !dbg !164
  %call5 = call i64 @List.new(), !dbg !164
  store i64 %call5, ptr %signals, align 8, !dbg !164, !tbaa !5
    #dbg_declare(ptr %signals, !149, !DIExpression(), !165)
  %found = alloca i64, align 8, !dbg !166
  store i64 0, ptr %found, align 8, !dbg !166, !tbaa !5
    #dbg_declare(ptr %found, !150, !DIExpression(), !167)
  %call6 = call i64 @worker_state_code(i64 0), !dbg !168
  %idle_code = alloca i64, align 8, !dbg !168
  store i64 %call6, ptr %idle_code, align 8, !dbg !168
    #dbg_declare(ptr %idle_code, !151, !DIExpression(), !169)
  %call7 = call i64 @worker_state_code(i64 1), !dbg !170
  %busy_code = alloca i64, align 8, !dbg !170
  store i64 %call7, ptr %busy_code, align 8, !dbg !170
    #dbg_declare(ptr %busy_code, !152, !DIExpression(), !171)
  %mgr8 = load i64, ptr %mgr, align 8, !dbg !172, !tbaa !5
  %s.ptr = inttoptr i64 %mgr8 to ptr, !dbg !172
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !172
  %worker_ids = load i64, ptr %field, align 8, !dbg !172
  %call9 = call i64 @List.len(i64 %worker_ids), !dbg !172
  %i = alloca i64, align 8, !dbg !172
  store i64 0, ptr %i, align 8, !dbg !172
  br label %for.cond, !dbg !172

for.cond:                                         ; preds = %for.inc, %entry
  %i10 = load i64, ptr %i, align 8, !dbg !172
  %cmp = icmp slt i64 %i10, %call9, !dbg !172
  br i1 %cmp, label %for.body, label %for.end, !dbg !172

for.body:                                         ; preds = %for.cond
  %mgr11 = load i64, ptr %mgr, align 8, !dbg !173, !tbaa !5
  %s.ptr12 = inttoptr i64 %mgr11 to ptr, !dbg !173
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !173
  %worker_ids14 = load i64, ptr %field13, align 8, !dbg !173
  %i15 = load i64, ptr %i, align 8, !dbg !173, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %worker_ids14, i64 %i15), !dbg !173
  %id = alloca i64, align 8, !dbg !173
  store i64 %tget, ptr %id, align 8, !dbg !173
    #dbg_declare(ptr %id, !153, !DIExpression(), !174)
  %ids16 = load i64, ptr %ids, align 8, !dbg !173, !tbaa !5
  %call17 = call i64 @List.push(i64 %ids16, i64 %tget), !dbg !173
  %restarts18 = load i64, ptr %restarts, align 8, !dbg !173, !tbaa !5
  %mgr19 = load i64, ptr %mgr, align 8, !dbg !173, !tbaa !5
  %s.ptr20 = inttoptr i64 %mgr19 to ptr, !dbg !173
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 2, !dbg !173
  %worker_restart_counts = load i64, ptr %field21, align 8, !dbg !173
  %i22 = load i64, ptr %i, align 8, !dbg !173, !tbaa !5
  %tget23 = call i64 @__typed_list_get_8(i64 %worker_restart_counts, i64 %i22), !dbg !173
  %call24 = call i64 @List.push(i64 %restarts18, i64 %tget23), !dbg !173
  %calls25 = load i64, ptr %calls, align 8, !dbg !173, !tbaa !5
  %mgr26 = load i64, ptr %mgr, align 8, !dbg !173, !tbaa !5
  %s.ptr27 = inttoptr i64 %mgr26 to ptr, !dbg !173
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 3, !dbg !173
  %worker_call_counts = load i64, ptr %field28, align 8, !dbg !173
  %i29 = load i64, ptr %i, align 8, !dbg !173, !tbaa !5
  %tget30 = call i64 @__typed_list_get_8(i64 %worker_call_counts, i64 %i29), !dbg !173
  %call31 = call i64 @List.push(i64 %calls25, i64 %tget30), !dbg !173
  %exits32 = load i64, ptr %exits, align 8, !dbg !173, !tbaa !5
  %mgr33 = load i64, ptr %mgr, align 8, !dbg !173, !tbaa !5
  %s.ptr34 = inttoptr i64 %mgr33 to ptr, !dbg !173
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 4, !dbg !173
  %worker_last_exit_codes = load i64, ptr %field35, align 8, !dbg !173
  %i36 = load i64, ptr %i, align 8, !dbg !173, !tbaa !5
  %tget37 = call i64 @__typed_list_get_8(i64 %worker_last_exit_codes, i64 %i36), !dbg !173
  %call38 = call i64 @List.push(i64 %exits32, i64 %tget37), !dbg !173
  %signals39 = load i64, ptr %signals, align 8, !dbg !173, !tbaa !5
  %mgr40 = load i64, ptr %mgr, align 8, !dbg !173, !tbaa !5
  %s.ptr41 = inttoptr i64 %mgr40 to ptr, !dbg !173
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 5, !dbg !173
  %worker_last_signals = load i64, ptr %field42, align 8, !dbg !173
  %i43 = load i64, ptr %i, align 8, !dbg !173, !tbaa !5
  %tget44 = call i64 @__typed_list_get_8(i64 %worker_last_signals, i64 %i43), !dbg !173
  %call45 = call i64 @List.push(i64 %signals39, i64 %tget44), !dbg !173
  %worker_id46 = load i64, ptr %worker_id, align 8, !dbg !173, !tbaa !5
  %eq = icmp eq i64 %tget, %worker_id46, !dbg !173
  %eq.i64 = zext i1 %eq to i64, !dbg !173
  %and.l = trunc i64 %eq.i64 to i1, !dbg !173
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !173

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !175
  %i.next = add i64 %i.cur, 1, !dbg !175
  store i64 %i.next, ptr %i, align 8, !dbg !175
  br label %for.cond, !dbg !175

for.end:                                          ; preds = %for.cond
  %ids64 = load i64, ptr %ids, align 8, !dbg !176, !tbaa !5
  %mgr65 = load i64, ptr %mgr, align 8, !dbg !176, !tbaa !5
  %s.ptr66 = inttoptr i64 %mgr65 to ptr, !dbg !176
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 0, !dbg !176
  store i64 %ids64, ptr %field67, align 8, !dbg !176
  %states68 = load i64, ptr %states, align 8, !dbg !177, !tbaa !5
  %mgr69 = load i64, ptr %mgr, align 8, !dbg !177, !tbaa !5
  %s.ptr70 = inttoptr i64 %mgr69 to ptr, !dbg !177
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 1, !dbg !177
  store i64 %states68, ptr %field71, align 8, !dbg !177
  %restarts72 = load i64, ptr %restarts, align 8, !dbg !178, !tbaa !5
  %mgr73 = load i64, ptr %mgr, align 8, !dbg !178, !tbaa !5
  %s.ptr74 = inttoptr i64 %mgr73 to ptr, !dbg !178
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 2, !dbg !178
  store i64 %restarts72, ptr %field75, align 8, !dbg !178
  %calls76 = load i64, ptr %calls, align 8, !dbg !179, !tbaa !5
  %mgr77 = load i64, ptr %mgr, align 8, !dbg !179, !tbaa !5
  %s.ptr78 = inttoptr i64 %mgr77 to ptr, !dbg !179
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr78, i32 0, i32 3, !dbg !179
  store i64 %calls76, ptr %field79, align 8, !dbg !179
  %exits80 = load i64, ptr %exits, align 8, !dbg !180, !tbaa !5
  %mgr81 = load i64, ptr %mgr, align 8, !dbg !180, !tbaa !5
  %s.ptr82 = inttoptr i64 %mgr81 to ptr, !dbg !180
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr82, i32 0, i32 4, !dbg !180
  store i64 %exits80, ptr %field83, align 8, !dbg !180
  %signals84 = load i64, ptr %signals, align 8, !dbg !181, !tbaa !5
  %mgr85 = load i64, ptr %mgr, align 8, !dbg !181, !tbaa !5
  %s.ptr86 = inttoptr i64 %mgr85 to ptr, !dbg !181
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr86, i32 0, i32 5, !dbg !181
  store i64 %signals84, ptr %field87, align 8, !dbg !181
  %found88 = load i64, ptr %found, align 8, !dbg !182, !tbaa !5
  ret i64 %found88, !dbg !182

and.rhs:                                          ; preds = %for.body
  %mgr47 = load i64, ptr %mgr, align 8, !dbg !173, !tbaa !5
  %s.ptr48 = inttoptr i64 %mgr47 to ptr, !dbg !173
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 1, !dbg !173
  %worker_states = load i64, ptr %field49, align 8, !dbg !173
  %i50 = load i64, ptr %i, align 8, !dbg !173, !tbaa !5
  %tget51 = call i64 @__typed_list_get_8(i64 %worker_states, i64 %i50), !dbg !173
  %eq52 = icmp eq i64 %tget51, %call7, !dbg !173
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !173
  %and.r = trunc i64 %eq.i6453 to i1, !dbg !173
  br label %and.merge, !dbg !173

and.merge:                                        ; preds = %and.rhs, %for.body
  %and = phi i64 [ 0, %for.body ], [ %eq.i6453, %and.rhs ], !dbg !173
  %cond = trunc i64 %and to i1, !dbg !173
  br i1 %cond, label %then, label %else, !dbg !173

then:                                             ; preds = %and.merge
  %states54 = load i64, ptr %states, align 8, !dbg !173, !tbaa !5
  %call55 = call i64 @List.push(i64 %states54, i64 %call6), !dbg !173
  store i64 1, ptr %found, align 8, !dbg !175, !tbaa !5
  br label %merge, !dbg !175

else:                                             ; preds = %and.merge
  %states56 = load i64, ptr %states, align 8, !dbg !175, !tbaa !5
  %mgr57 = load i64, ptr %mgr, align 8, !dbg !175, !tbaa !5
  %s.ptr58 = inttoptr i64 %mgr57 to ptr, !dbg !175
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 1, !dbg !175
  %worker_states60 = load i64, ptr %field59, align 8, !dbg !175
  %i61 = load i64, ptr %i, align 8, !dbg !175, !tbaa !5
  %tget62 = call i64 @__typed_list_get_8(i64 %worker_states60, i64 %i61), !dbg !175
  %call63 = call i64 @List.push(i64 %states56, i64 %tget62), !dbg !175
  br label %merge, !dbg !175

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ %call63, %else ], !dbg !175
  br label %for.inc, !dbg !175
}

define internal i64 @apply_worker_failure(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !183 {
entry:
  %mgr = alloca i64, align 8, !dbg !182
  store i64 %0, ptr %mgr, align 8, !dbg !182
  %worker_id = alloca i64, align 8, !dbg !182
  store i64 %1, ptr %worker_id, align 8, !dbg !182
  %ok_state = alloca i64, align 8, !dbg !182
  store i64 %2, ptr %ok_state, align 8, !dbg !182
  %signal = alloca i64, align 8, !dbg !182
  store i64 %3, ptr %signal, align 8, !dbg !182
  %ids = alloca i64, align 8, !dbg !201
  %call = call i64 @List.new(), !dbg !201
  store i64 %call, ptr %ids, align 8, !dbg !201, !tbaa !5
    #dbg_declare(ptr %ids, !185, !DIExpression(), !202)
  %states = alloca i64, align 8, !dbg !203
  %call1 = call i64 @List.new(), !dbg !203
  store i64 %call1, ptr %states, align 8, !dbg !203, !tbaa !5
    #dbg_declare(ptr %states, !186, !DIExpression(), !204)
  %restarts = alloca i64, align 8, !dbg !205
  %call2 = call i64 @List.new(), !dbg !205
  store i64 %call2, ptr %restarts, align 8, !dbg !205, !tbaa !5
    #dbg_declare(ptr %restarts, !187, !DIExpression(), !206)
  %calls = alloca i64, align 8, !dbg !207
  %call3 = call i64 @List.new(), !dbg !207
  store i64 %call3, ptr %calls, align 8, !dbg !207, !tbaa !5
    #dbg_declare(ptr %calls, !188, !DIExpression(), !208)
  %exits = alloca i64, align 8, !dbg !209
  %call4 = call i64 @List.new(), !dbg !209
  store i64 %call4, ptr %exits, align 8, !dbg !209, !tbaa !5
    #dbg_declare(ptr %exits, !189, !DIExpression(), !210)
  %signals = alloca i64, align 8, !dbg !211
  %call5 = call i64 @List.new(), !dbg !211
  store i64 %call5, ptr %signals, align 8, !dbg !211, !tbaa !5
    #dbg_declare(ptr %signals, !190, !DIExpression(), !212)
  %exceeded = alloca i64, align 8, !dbg !213
  store i64 0, ptr %exceeded, align 8, !dbg !213, !tbaa !5
    #dbg_declare(ptr %exceeded, !191, !DIExpression(), !214)
  %rejected = alloca i64, align 8, !dbg !215
  store i64 0, ptr %rejected, align 8, !dbg !215, !tbaa !5
    #dbg_declare(ptr %rejected, !192, !DIExpression(), !216)
  %call6 = call i64 @worker_state_code(i64 1), !dbg !217
  %busy_code = alloca i64, align 8, !dbg !217
  store i64 %call6, ptr %busy_code, align 8, !dbg !217
    #dbg_declare(ptr %busy_code, !193, !DIExpression(), !218)
  %call7 = call i64 @worker_state_code(i64 2), !dbg !219
  %crashed_code = alloca i64, align 8, !dbg !219
  store i64 %call7, ptr %crashed_code, align 8, !dbg !219
    #dbg_declare(ptr %crashed_code, !194, !DIExpression(), !220)
  %call8 = call i64 @worker_state_code(i64 4), !dbg !221
  %terminated_code = alloca i64, align 8, !dbg !221
  store i64 %call8, ptr %terminated_code, align 8, !dbg !221
    #dbg_declare(ptr %terminated_code, !195, !DIExpression(), !222)
  %ok_state9 = load i64, ptr %ok_state, align 8, !dbg !223, !tbaa !5
  %call10 = call i64 @worker_state_code(i64 %ok_state9), !dbg !223
  %ok_code = alloca i64, align 8, !dbg !223
  store i64 %call10, ptr %ok_code, align 8, !dbg !223
    #dbg_declare(ptr %ok_code, !196, !DIExpression(), !224)
  %mgr11 = load i64, ptr %mgr, align 8, !dbg !225, !tbaa !5
  %s.ptr = inttoptr i64 %mgr11 to ptr, !dbg !225
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !225
  %worker_ids = load i64, ptr %field, align 8, !dbg !225
  %call12 = call i64 @List.len(i64 %worker_ids), !dbg !225
  %i = alloca i64, align 8, !dbg !225
  store i64 0, ptr %i, align 8, !dbg !225
  br label %for.cond, !dbg !225

for.cond:                                         ; preds = %for.inc, %entry
  %i13 = load i64, ptr %i, align 8, !dbg !225
  %cmp = icmp slt i64 %i13, %call12, !dbg !225
  br i1 %cmp, label %for.body, label %for.end, !dbg !225

for.body:                                         ; preds = %for.cond
  %mgr14 = load i64, ptr %mgr, align 8, !dbg !226, !tbaa !5
  %s.ptr15 = inttoptr i64 %mgr14 to ptr, !dbg !226
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 0, !dbg !226
  %worker_ids17 = load i64, ptr %field16, align 8, !dbg !226
  %i18 = load i64, ptr %i, align 8, !dbg !226, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %worker_ids17, i64 %i18), !dbg !226
  %id = alloca i64, align 8, !dbg !226
  store i64 %tget, ptr %id, align 8, !dbg !226
    #dbg_declare(ptr %id, !197, !DIExpression(), !227)
  %mgr19 = load i64, ptr %mgr, align 8, !dbg !228, !tbaa !5
  %s.ptr20 = inttoptr i64 %mgr19 to ptr, !dbg !228
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 1, !dbg !228
  %worker_states = load i64, ptr %field21, align 8, !dbg !228
  %i22 = load i64, ptr %i, align 8, !dbg !228, !tbaa !5
  %tget23 = call i64 @__typed_list_get_8(i64 %worker_states, i64 %i22), !dbg !228
  %state = alloca i64, align 8, !dbg !228
  store i64 %tget23, ptr %state, align 8, !dbg !228
    #dbg_declare(ptr %state, !198, !DIExpression(), !229)
  %mgr24 = load i64, ptr %mgr, align 8, !dbg !230, !tbaa !5
  %s.ptr25 = inttoptr i64 %mgr24 to ptr, !dbg !230
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 2, !dbg !230
  %worker_restart_counts = load i64, ptr %field26, align 8, !dbg !230
  %i27 = load i64, ptr %i, align 8, !dbg !230, !tbaa !5
  %tget28 = call i64 @__typed_list_get_8(i64 %worker_restart_counts, i64 %i27), !dbg !230
  %rc = alloca i64, align 8, !dbg !230
  store i64 %tget28, ptr %rc, align 8, !dbg !230
    #dbg_declare(ptr %rc, !199, !DIExpression(), !231)
  %ids29 = load i64, ptr %ids, align 8, !dbg !230, !tbaa !5
  %call30 = call i64 @List.push(i64 %ids29, i64 %tget), !dbg !230
  %calls31 = load i64, ptr %calls, align 8, !dbg !230, !tbaa !5
  %mgr32 = load i64, ptr %mgr, align 8, !dbg !230, !tbaa !5
  %s.ptr33 = inttoptr i64 %mgr32 to ptr, !dbg !230
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 3, !dbg !230
  %worker_call_counts = load i64, ptr %field34, align 8, !dbg !230
  %i35 = load i64, ptr %i, align 8, !dbg !230, !tbaa !5
  %tget36 = call i64 @__typed_list_get_8(i64 %worker_call_counts, i64 %i35), !dbg !230
  %call37 = call i64 @List.push(i64 %calls31, i64 %tget36), !dbg !230
  %exits38 = load i64, ptr %exits, align 8, !dbg !230, !tbaa !5
  %mgr39 = load i64, ptr %mgr, align 8, !dbg !230, !tbaa !5
  %s.ptr40 = inttoptr i64 %mgr39 to ptr, !dbg !230
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 4, !dbg !230
  %worker_last_exit_codes = load i64, ptr %field41, align 8, !dbg !230
  %i42 = load i64, ptr %i, align 8, !dbg !230, !tbaa !5
  %tget43 = call i64 @__typed_list_get_8(i64 %worker_last_exit_codes, i64 %i42), !dbg !230
  %call44 = call i64 @List.push(i64 %exits38, i64 %tget43), !dbg !230
  %worker_id45 = load i64, ptr %worker_id, align 8, !dbg !230, !tbaa !5
  %eq = icmp eq i64 %tget, %worker_id45, !dbg !230
  %eq.i64 = zext i1 %eq to i64, !dbg !230
  %cond = trunc i64 %eq.i64 to i1, !dbg !230
  br i1 %cond, label %then, label %else, !dbg !230

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !232
  %i.next = add i64 %i.cur, 1, !dbg !232
  store i64 %i.next, ptr %i, align 8, !dbg !232
  br label %for.cond, !dbg !232

for.end:                                          ; preds = %for.cond
  %rejected118 = load i64, ptr %rejected, align 8, !dbg !232, !tbaa !5
  %cond119 = trunc i64 %rejected118 to i1, !dbg !232
  br i1 %cond119, label %then120, label %else121, !dbg !232

then:                                             ; preds = %for.body
  %eq46 = icmp eq i64 %tget23, %call6, !dbg !230
  %eq.i6447 = zext i1 %eq46 to i64, !dbg !230
  %cond48 = trunc i64 %eq.i6447 to i1, !dbg !230
  br i1 %cond48, label %then49, label %else50, !dbg !230

else:                                             ; preds = %for.body
  %states105 = load i64, ptr %states, align 8, !dbg !232, !tbaa !5
  %call106 = call i64 @List.push(i64 %states105, i64 %tget23), !dbg !232
  %restarts107 = load i64, ptr %restarts, align 8, !dbg !232, !tbaa !5
  %call108 = call i64 @List.push(i64 %restarts107, i64 %tget28), !dbg !232
  %signals109 = load i64, ptr %signals, align 8, !dbg !232, !tbaa !5
  %mgr110 = load i64, ptr %mgr, align 8, !dbg !232, !tbaa !5
  %s.ptr111 = inttoptr i64 %mgr110 to ptr, !dbg !232
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr111, i32 0, i32 5, !dbg !232
  %worker_last_signals113 = load i64, ptr %field112, align 8, !dbg !232
  %i114 = load i64, ptr %i, align 8, !dbg !232, !tbaa !5
  %tget115 = call i64 @__typed_list_get_8(i64 %worker_last_signals113, i64 %i114), !dbg !232
  %call116 = call i64 @List.push(i64 %signals109, i64 %tget115), !dbg !232
  br label %merge, !dbg !232

merge:                                            ; preds = %else, %merge51
  %ifval117 = phi i64 [ %ifval104, %merge51 ], [ %call116, %else ], !dbg !232
  br label %for.inc, !dbg !232

then49:                                           ; preds = %then
  %add = add i64 %tget28, 1, !dbg !233
  %next_rc = alloca i64, align 8, !dbg !233
  store i64 %add, ptr %next_rc, align 8, !dbg !233
    #dbg_declare(ptr %next_rc, !200, !DIExpression(), !234)
  %mgr52 = load i64, ptr %mgr, align 8, !dbg !233, !tbaa !5
  %s.ptr53 = inttoptr i64 %mgr52 to ptr, !dbg !233
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 8, !dbg !233
  %config = load i64, ptr %field54, align 8, !dbg !233
  %s.ptr55 = inttoptr i64 %config to ptr, !dbg !233
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 5, !dbg !233
  %restart_on_crash = load i64, ptr %field56, align 8, !dbg !233
  %cond57 = trunc i64 %restart_on_crash to i1, !dbg !233
  br i1 %cond57, label %then58, label %else59, !dbg !233

else50:                                           ; preds = %then
  %states93 = load i64, ptr %states, align 8, !dbg !235, !tbaa !5
  %call94 = call i64 @List.push(i64 %states93, i64 %tget23), !dbg !235
  %restarts95 = load i64, ptr %restarts, align 8, !dbg !235, !tbaa !5
  %call96 = call i64 @List.push(i64 %restarts95, i64 %tget28), !dbg !235
  %signals97 = load i64, ptr %signals, align 8, !dbg !235, !tbaa !5
  %mgr98 = load i64, ptr %mgr, align 8, !dbg !235, !tbaa !5
  %s.ptr99 = inttoptr i64 %mgr98 to ptr, !dbg !235
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr99, i32 0, i32 5, !dbg !235
  %worker_last_signals = load i64, ptr %field100, align 8, !dbg !235
  %i101 = load i64, ptr %i, align 8, !dbg !235, !tbaa !5
  %tget102 = call i64 @__typed_list_get_8(i64 %worker_last_signals, i64 %i101), !dbg !235
  %call103 = call i64 @List.push(i64 %signals97, i64 %tget102), !dbg !235
  store i64 1, ptr %rejected, align 8, !dbg !232, !tbaa !5
  br label %merge51, !dbg !232

merge51:                                          ; preds = %else50, %merge60
  %ifval104 = phi i64 [ %ifval92, %merge60 ], [ 1, %else50 ], !dbg !232
  br label %merge, !dbg !232

then58:                                           ; preds = %then49
  %mgr61 = load i64, ptr %mgr, align 8, !dbg !233, !tbaa !5
  %s.ptr62 = inttoptr i64 %mgr61 to ptr, !dbg !233
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 8, !dbg !233
  %config64 = load i64, ptr %field63, align 8, !dbg !233
  %s.ptr65 = inttoptr i64 %config64 to ptr, !dbg !233
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 6, !dbg !233
  %max_restarts = load i64, ptr %field66, align 8, !dbg !233
  %gt = icmp sgt i64 %add, %max_restarts, !dbg !233
  %gt.i64 = zext i1 %gt to i64, !dbg !233
  %cond67 = trunc i64 %gt.i64 to i1, !dbg !233
  br i1 %cond67, label %then68, label %else69, !dbg !233

else59:                                           ; preds = %then49
  %states85 = load i64, ptr %states, align 8, !dbg !235, !tbaa !5
  %call86 = call i64 @List.push(i64 %states85, i64 %call7), !dbg !235
  %restarts87 = load i64, ptr %restarts, align 8, !dbg !235, !tbaa !5
  %call88 = call i64 @List.push(i64 %restarts87, i64 %tget28), !dbg !235
  %signals89 = load i64, ptr %signals, align 8, !dbg !235, !tbaa !5
  %signal90 = load i64, ptr %signal, align 8, !dbg !235, !tbaa !5
  %call91 = call i64 @List.push(i64 %signals89, i64 %signal90), !dbg !235
  br label %merge60, !dbg !235

merge60:                                          ; preds = %else59, %merge70
  %ifval92 = phi i64 [ %ifval, %merge70 ], [ %call91, %else59 ], !dbg !235
  br label %merge51, !dbg !235

then68:                                           ; preds = %then58
  %states71 = load i64, ptr %states, align 8, !dbg !233, !tbaa !5
  %call72 = call i64 @List.push(i64 %states71, i64 %call8), !dbg !233
  %restarts73 = load i64, ptr %restarts, align 8, !dbg !233, !tbaa !5
  %call74 = call i64 @List.push(i64 %restarts73, i64 %add), !dbg !233
  %signals75 = load i64, ptr %signals, align 8, !dbg !233, !tbaa !5
  %signal76 = load i64, ptr %signal, align 8, !dbg !233, !tbaa !5
  %call77 = call i64 @List.push(i64 %signals75, i64 %signal76), !dbg !233
  store i64 1, ptr %exceeded, align 8, !dbg !235, !tbaa !5
  br label %merge70, !dbg !235

else69:                                           ; preds = %then58
  %states78 = load i64, ptr %states, align 8, !dbg !235, !tbaa !5
  %call79 = call i64 @List.push(i64 %states78, i64 %call10), !dbg !235
  %restarts80 = load i64, ptr %restarts, align 8, !dbg !235, !tbaa !5
  %call81 = call i64 @List.push(i64 %restarts80, i64 %add), !dbg !235
  %signals82 = load i64, ptr %signals, align 8, !dbg !235, !tbaa !5
  %signal83 = load i64, ptr %signal, align 8, !dbg !235, !tbaa !5
  %call84 = call i64 @List.push(i64 %signals82, i64 %signal83), !dbg !235
  br label %merge70, !dbg !235

merge70:                                          ; preds = %else69, %then68
  %ifval = phi i64 [ 1, %then68 ], [ %call84, %else69 ], !dbg !235
  br label %merge60, !dbg !235

then120:                                          ; preds = %for.end
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !236
  %field123 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !236
  store i64 0, ptr %field123, align 8, !dbg !236
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !236
  store i64 7, ptr %field124, align 8, !dbg !236
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !236
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %field125, align 8, !dbg !236
  %worker_id126 = load i64, ptr %worker_id, align 8, !dbg !236, !tbaa !5
  %field127 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !236
  store i64 %worker_id126, ptr %field127, align 8, !dbg !236
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !236
  store i64 0, ptr %field128, align 8, !dbg !236
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !236
  ret i64 %struct.i64, !dbg !236

else121:                                          ; preds = %for.end
  br label %merge122, !dbg !236

merge122:                                         ; preds = %else121
  %ids129 = load i64, ptr %ids, align 8, !dbg !237, !tbaa !5
  %mgr130 = load i64, ptr %mgr, align 8, !dbg !237, !tbaa !5
  %s.ptr131 = inttoptr i64 %mgr130 to ptr, !dbg !237
  %field132 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr131, i32 0, i32 0, !dbg !237
  store i64 %ids129, ptr %field132, align 8, !dbg !237
  %states133 = load i64, ptr %states, align 8, !dbg !238, !tbaa !5
  %mgr134 = load i64, ptr %mgr, align 8, !dbg !238, !tbaa !5
  %s.ptr135 = inttoptr i64 %mgr134 to ptr, !dbg !238
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr135, i32 0, i32 1, !dbg !238
  store i64 %states133, ptr %field136, align 8, !dbg !238
  %restarts137 = load i64, ptr %restarts, align 8, !dbg !239, !tbaa !5
  %mgr138 = load i64, ptr %mgr, align 8, !dbg !239, !tbaa !5
  %s.ptr139 = inttoptr i64 %mgr138 to ptr, !dbg !239
  %field140 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr139, i32 0, i32 2, !dbg !239
  store i64 %restarts137, ptr %field140, align 8, !dbg !239
  %calls141 = load i64, ptr %calls, align 8, !dbg !240, !tbaa !5
  %mgr142 = load i64, ptr %mgr, align 8, !dbg !240, !tbaa !5
  %s.ptr143 = inttoptr i64 %mgr142 to ptr, !dbg !240
  %field144 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr143, i32 0, i32 3, !dbg !240
  store i64 %calls141, ptr %field144, align 8, !dbg !240
  %exits145 = load i64, ptr %exits, align 8, !dbg !241, !tbaa !5
  %mgr146 = load i64, ptr %mgr, align 8, !dbg !241, !tbaa !5
  %s.ptr147 = inttoptr i64 %mgr146 to ptr, !dbg !241
  %field148 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr147, i32 0, i32 4, !dbg !241
  store i64 %exits145, ptr %field148, align 8, !dbg !241
  %signals149 = load i64, ptr %signals, align 8, !dbg !242, !tbaa !5
  %mgr150 = load i64, ptr %mgr, align 8, !dbg !242, !tbaa !5
  %s.ptr151 = inttoptr i64 %mgr150 to ptr, !dbg !242
  %field152 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr151, i32 0, i32 5, !dbg !242
  store i64 %signals149, ptr %field152, align 8, !dbg !242
  %exceeded153 = load i64, ptr %exceeded, align 8, !dbg !242, !tbaa !5
  %cond154 = trunc i64 %exceeded153 to i1, !dbg !242
  br i1 %cond154, label %then155, label %else156, !dbg !242

then155:                                          ; preds = %merge122
  %struct158 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !243
  %field159 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct158, i32 0, i32 0, !dbg !243
  store i64 0, ptr %field159, align 8, !dbg !243
  %field160 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct158, i32 0, i32 1, !dbg !243
  store i64 6, ptr %field160, align 8, !dbg !243
  %field161 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct158, i32 0, i32 2, !dbg !243
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %field161, align 8, !dbg !243
  %worker_id162 = load i64, ptr %worker_id, align 8, !dbg !243, !tbaa !5
  %field163 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct158, i32 0, i32 3, !dbg !243
  store i64 %worker_id162, ptr %field163, align 8, !dbg !243
  %field164 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct158, i32 0, i32 4, !dbg !243
  store i64 0, ptr %field164, align 8, !dbg !243
  %struct.i64165 = ptrtoint ptr %struct158 to i64, !dbg !243
  ret i64 %struct.i64165, !dbg !243

else156:                                          ; preds = %merge122
  br label %merge157, !dbg !243

merge157:                                         ; preds = %else156
  %struct166 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !244
  %field167 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct166, i32 0, i32 0, !dbg !244
  store i64 0, ptr %field167, align 8, !dbg !244
  %field168 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct166, i32 0, i32 1, !dbg !244
  store i64 1, ptr %field168, align 8, !dbg !244
  %field169 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct166, i32 0, i32 2, !dbg !244
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), ptr %field169, align 8, !dbg !244
  %worker_id170 = load i64, ptr %worker_id, align 8, !dbg !244, !tbaa !5
  %field171 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct166, i32 0, i32 3, !dbg !244
  store i64 %worker_id170, ptr %field171, align 8, !dbg !244
  %field172 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct166, i32 0, i32 4, !dbg !244
  store i64 0, ptr %field172, align 8, !dbg !244
  %struct.i64173 = ptrtoint ptr %struct166 to i64, !dbg !244
  ret i64 %struct.i64173, !dbg !244
}

define i64 @process_ffi_handle_crash(i64 %0, i64 %1, i64 %2) !dbg !245 {
entry:
  %mgr = alloca i64, align 8, !dbg !244
  store i64 %0, ptr %mgr, align 8, !dbg !244
  %worker_id = alloca i64, align 8, !dbg !244
  store i64 %1, ptr %worker_id, align 8, !dbg !244
  %signal = alloca i64, align 8, !dbg !244
  store i64 %2, ptr %signal, align 8, !dbg !244
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !248, !tbaa !5
  %worker_id2 = load i64, ptr %worker_id, align 8, !dbg !248, !tbaa !5
  %signal3 = load i64, ptr %signal, align 8, !dbg !248, !tbaa !5
  %call = call i64 @apply_worker_failure(i64 %mgr1, i64 %worker_id2, i64 3, i64 %signal3), !dbg !248
  %r = alloca i64, align 8, !dbg !248
  store i64 %call, ptr %r, align 8, !dbg !248
    #dbg_declare(ptr %r, !247, !DIExpression(), !249)
  %s.ptr = inttoptr i64 %call to ptr, !dbg !248
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !248
  %error_kind = load i64, ptr %field, align 8, !dbg !248
  %match.res = alloca i64, align 8, !dbg !248
  store i64 0, ptr %match.res, align 8, !dbg !248
  %tag = and i64 %error_kind, 255, !dbg !248
  %match.cmp = icmp eq i64 %tag, 7, !dbg !248
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !248

match.end:                                        ; preds = %match.arm4
  %match.val = load i64, ptr %match.res, align 8, !dbg !250
  %mgr5 = load i64, ptr %mgr, align 8, !dbg !250, !tbaa !5
  %worker_id6 = load i64, ptr %worker_id, align 8, !dbg !250, !tbaa !5
  %call7 = call i64 @process_ffi_cleanup_worker_resources(i64 %mgr5, i64 %worker_id6), !dbg !250
  %mgr8 = load i64, ptr %mgr, align 8, !dbg !251, !tbaa !5
  %s.ptr9 = inttoptr i64 %mgr8 to ptr, !dbg !251
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 12, !dbg !251
  %total_crashes = load i64, ptr %field10, align 8, !dbg !251
  %add = add i64 %total_crashes, 1, !dbg !251
  %mgr11 = load i64, ptr %mgr, align 8, !dbg !251, !tbaa !5
  %s.ptr12 = inttoptr i64 %mgr11 to ptr, !dbg !251
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 12, !dbg !251
  store i64 %add, ptr %field13, align 8, !dbg !251
  ret i64 %call, !dbg !252

match.arm:                                        ; preds = %entry
  ret i64 %call, !dbg !250

match.next:                                       ; preds = %entry
  br label %match.arm4, !dbg !250

match.arm4:                                       ; preds = %match.next
  br label %match.end, !dbg !250
}

declare i64 @process_ffi_cleanup_worker_resources(i64, i64)

define i64 @process_ffi_handle_crash_void(i64 %0, i64 %1, i64 %2) !dbg !253 {
entry:
  %mgr = alloca i64, align 8, !dbg !252
  store i64 %0, ptr %mgr, align 8, !dbg !252
  %worker_id = alloca i64, align 8, !dbg !252
  store i64 %1, ptr %worker_id, align 8, !dbg !252
  %signal = alloca i64, align 8, !dbg !252
  store i64 %2, ptr %signal, align 8, !dbg !252
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !252, !tbaa !5
  %worker_id2 = load i64, ptr %worker_id, align 8, !dbg !252, !tbaa !5
  %signal3 = load i64, ptr %signal, align 8, !dbg !252, !tbaa !5
  %call = call i64 @process_ffi_handle_crash(i64 %mgr1, i64 %worker_id2, i64 %signal3), !dbg !252
  ret i64 %call, !dbg !252
}

define i64 @process_ffi_restart_worker(i64 %0, i64 %1) !dbg !254 {
entry:
  %mgr = alloca i64, align 8, !dbg !252
  store i64 %0, ptr %mgr, align 8, !dbg !252
  %worker_id = alloca i64, align 8, !dbg !252
  store i64 %1, ptr %worker_id, align 8, !dbg !252
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !252, !tbaa !5
  %s.ptr = inttoptr i64 %mgr1 to ptr, !dbg !252
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !252
  %config = load i64, ptr %field, align 8, !dbg !252
  %s.ptr2 = inttoptr i64 %config to ptr, !dbg !252
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 5, !dbg !252
  %restart_on_crash = load i64, ptr %field3, align 8, !dbg !252
  %not.cmp = icmp eq i64 %restart_on_crash, 0, !dbg !252
  %not = zext i1 %not.cmp to i64, !dbg !252
  %cond = trunc i64 %not to i1, !dbg !252
  br i1 %cond, label %then, label %else, !dbg !252

then:                                             ; preds = %entry
  ret i64 0, !dbg !268

else:                                             ; preds = %entry
  br label %merge, !dbg !268

merge:                                            ; preds = %else
  %ids = alloca i64, align 8, !dbg !269
  %call = call i64 @List.new(), !dbg !269
  store i64 %call, ptr %ids, align 8, !dbg !269, !tbaa !5
    #dbg_declare(ptr %ids, !256, !DIExpression(), !270)
  %states = alloca i64, align 8, !dbg !271
  %call4 = call i64 @List.new(), !dbg !271
  store i64 %call4, ptr %states, align 8, !dbg !271, !tbaa !5
    #dbg_declare(ptr %states, !257, !DIExpression(), !272)
  %restarts = alloca i64, align 8, !dbg !273
  %call5 = call i64 @List.new(), !dbg !273
  store i64 %call5, ptr %restarts, align 8, !dbg !273, !tbaa !5
    #dbg_declare(ptr %restarts, !258, !DIExpression(), !274)
  %calls = alloca i64, align 8, !dbg !275
  %call6 = call i64 @List.new(), !dbg !275
  store i64 %call6, ptr %calls, align 8, !dbg !275, !tbaa !5
    #dbg_declare(ptr %calls, !259, !DIExpression(), !276)
  %exits = alloca i64, align 8, !dbg !277
  %call7 = call i64 @List.new(), !dbg !277
  store i64 %call7, ptr %exits, align 8, !dbg !277, !tbaa !5
    #dbg_declare(ptr %exits, !260, !DIExpression(), !278)
  %signals = alloca i64, align 8, !dbg !279
  %call8 = call i64 @List.new(), !dbg !279
  store i64 %call8, ptr %signals, align 8, !dbg !279, !tbaa !5
    #dbg_declare(ptr %signals, !261, !DIExpression(), !280)
  %restarted = alloca i64, align 8, !dbg !281
  store i64 0, ptr %restarted, align 8, !dbg !281, !tbaa !5
    #dbg_declare(ptr %restarted, !262, !DIExpression(), !282)
  %call9 = call i64 @worker_state_code(i64 0), !dbg !283
  %idle_code = alloca i64, align 8, !dbg !283
  store i64 %call9, ptr %idle_code, align 8, !dbg !283
    #dbg_declare(ptr %idle_code, !263, !DIExpression(), !284)
  %call10 = call i64 @worker_state_code(i64 2), !dbg !285
  %crashed_code = alloca i64, align 8, !dbg !285
  store i64 %call10, ptr %crashed_code, align 8, !dbg !285
    #dbg_declare(ptr %crashed_code, !264, !DIExpression(), !286)
  %call11 = call i64 @worker_state_code(i64 3), !dbg !287
  %restarting_code = alloca i64, align 8, !dbg !287
  store i64 %call11, ptr %restarting_code, align 8, !dbg !287
    #dbg_declare(ptr %restarting_code, !265, !DIExpression(), !288)
  %mgr12 = load i64, ptr %mgr, align 8, !dbg !289, !tbaa !5
  %s.ptr13 = inttoptr i64 %mgr12 to ptr, !dbg !289
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 0, !dbg !289
  %worker_ids = load i64, ptr %field14, align 8, !dbg !289
  %call15 = call i64 @List.len(i64 %worker_ids), !dbg !289
  %i = alloca i64, align 8, !dbg !289
  store i64 0, ptr %i, align 8, !dbg !289
  br label %for.cond, !dbg !289

for.cond:                                         ; preds = %for.inc, %merge
  %i16 = load i64, ptr %i, align 8, !dbg !289
  %cmp = icmp slt i64 %i16, %call15, !dbg !289
  br i1 %cmp, label %for.body, label %for.end, !dbg !289

for.body:                                         ; preds = %for.cond
  %mgr17 = load i64, ptr %mgr, align 8, !dbg !290, !tbaa !5
  %s.ptr18 = inttoptr i64 %mgr17 to ptr, !dbg !290
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 0, !dbg !290
  %worker_ids20 = load i64, ptr %field19, align 8, !dbg !290
  %i21 = load i64, ptr %i, align 8, !dbg !290, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %worker_ids20, i64 %i21), !dbg !290
  %id = alloca i64, align 8, !dbg !290
  store i64 %tget, ptr %id, align 8, !dbg !290
    #dbg_declare(ptr %id, !266, !DIExpression(), !291)
  %mgr22 = load i64, ptr %mgr, align 8, !dbg !292, !tbaa !5
  %s.ptr23 = inttoptr i64 %mgr22 to ptr, !dbg !292
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 1, !dbg !292
  %worker_states = load i64, ptr %field24, align 8, !dbg !292
  %i25 = load i64, ptr %i, align 8, !dbg !292, !tbaa !5
  %tget26 = call i64 @__typed_list_get_8(i64 %worker_states, i64 %i25), !dbg !292
  %state = alloca i64, align 8, !dbg !292
  store i64 %tget26, ptr %state, align 8, !dbg !292
    #dbg_declare(ptr %state, !267, !DIExpression(), !293)
  %ids27 = load i64, ptr %ids, align 8, !dbg !292, !tbaa !5
  %call28 = call i64 @List.push(i64 %ids27, i64 %tget), !dbg !292
  %restarts29 = load i64, ptr %restarts, align 8, !dbg !292, !tbaa !5
  %mgr30 = load i64, ptr %mgr, align 8, !dbg !292, !tbaa !5
  %s.ptr31 = inttoptr i64 %mgr30 to ptr, !dbg !292
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 2, !dbg !292
  %worker_restart_counts = load i64, ptr %field32, align 8, !dbg !292
  %i33 = load i64, ptr %i, align 8, !dbg !292, !tbaa !5
  %tget34 = call i64 @__typed_list_get_8(i64 %worker_restart_counts, i64 %i33), !dbg !292
  %call35 = call i64 @List.push(i64 %restarts29, i64 %tget34), !dbg !292
  %calls36 = load i64, ptr %calls, align 8, !dbg !292, !tbaa !5
  %mgr37 = load i64, ptr %mgr, align 8, !dbg !292, !tbaa !5
  %s.ptr38 = inttoptr i64 %mgr37 to ptr, !dbg !292
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 3, !dbg !292
  %worker_call_counts = load i64, ptr %field39, align 8, !dbg !292
  %i40 = load i64, ptr %i, align 8, !dbg !292, !tbaa !5
  %tget41 = call i64 @__typed_list_get_8(i64 %worker_call_counts, i64 %i40), !dbg !292
  %call42 = call i64 @List.push(i64 %calls36, i64 %tget41), !dbg !292
  %exits43 = load i64, ptr %exits, align 8, !dbg !292, !tbaa !5
  %mgr44 = load i64, ptr %mgr, align 8, !dbg !292, !tbaa !5
  %s.ptr45 = inttoptr i64 %mgr44 to ptr, !dbg !292
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 4, !dbg !292
  %worker_last_exit_codes = load i64, ptr %field46, align 8, !dbg !292
  %i47 = load i64, ptr %i, align 8, !dbg !292, !tbaa !5
  %tget48 = call i64 @__typed_list_get_8(i64 %worker_last_exit_codes, i64 %i47), !dbg !292
  %call49 = call i64 @List.push(i64 %exits43, i64 %tget48), !dbg !292
  %signals50 = load i64, ptr %signals, align 8, !dbg !292, !tbaa !5
  %mgr51 = load i64, ptr %mgr, align 8, !dbg !292, !tbaa !5
  %s.ptr52 = inttoptr i64 %mgr51 to ptr, !dbg !292
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 5, !dbg !292
  %worker_last_signals = load i64, ptr %field53, align 8, !dbg !292
  %i54 = load i64, ptr %i, align 8, !dbg !292, !tbaa !5
  %tget55 = call i64 @__typed_list_get_8(i64 %worker_last_signals, i64 %i54), !dbg !292
  %call56 = call i64 @List.push(i64 %signals50, i64 %tget55), !dbg !292
  %worker_id57 = load i64, ptr %worker_id, align 8, !dbg !292, !tbaa !5
  %eq = icmp eq i64 %tget, %worker_id57, !dbg !292
  %eq.i64 = zext i1 %eq to i64, !dbg !292
  %and.l = trunc i64 %eq.i64 to i1, !dbg !292
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !292

for.inc:                                          ; preds = %merge65
  %i.cur = load i64, ptr %i, align 8, !dbg !294
  %i.next = add i64 %i.cur, 1, !dbg !294
  store i64 %i.next, ptr %i, align 8, !dbg !294
  br label %for.cond, !dbg !294

for.end:                                          ; preds = %for.cond
  %ids70 = load i64, ptr %ids, align 8, !dbg !295, !tbaa !5
  %mgr71 = load i64, ptr %mgr, align 8, !dbg !295, !tbaa !5
  %s.ptr72 = inttoptr i64 %mgr71 to ptr, !dbg !295
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 0, !dbg !295
  store i64 %ids70, ptr %field73, align 8, !dbg !295
  %states74 = load i64, ptr %states, align 8, !dbg !296, !tbaa !5
  %mgr75 = load i64, ptr %mgr, align 8, !dbg !296, !tbaa !5
  %s.ptr76 = inttoptr i64 %mgr75 to ptr, !dbg !296
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 1, !dbg !296
  store i64 %states74, ptr %field77, align 8, !dbg !296
  %restarts78 = load i64, ptr %restarts, align 8, !dbg !297, !tbaa !5
  %mgr79 = load i64, ptr %mgr, align 8, !dbg !297, !tbaa !5
  %s.ptr80 = inttoptr i64 %mgr79 to ptr, !dbg !297
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr80, i32 0, i32 2, !dbg !297
  store i64 %restarts78, ptr %field81, align 8, !dbg !297
  %calls82 = load i64, ptr %calls, align 8, !dbg !298, !tbaa !5
  %mgr83 = load i64, ptr %mgr, align 8, !dbg !298, !tbaa !5
  %s.ptr84 = inttoptr i64 %mgr83 to ptr, !dbg !298
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr84, i32 0, i32 3, !dbg !298
  store i64 %calls82, ptr %field85, align 8, !dbg !298
  %exits86 = load i64, ptr %exits, align 8, !dbg !299, !tbaa !5
  %mgr87 = load i64, ptr %mgr, align 8, !dbg !299, !tbaa !5
  %s.ptr88 = inttoptr i64 %mgr87 to ptr, !dbg !299
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr88, i32 0, i32 4, !dbg !299
  store i64 %exits86, ptr %field89, align 8, !dbg !299
  %signals90 = load i64, ptr %signals, align 8, !dbg !300, !tbaa !5
  %mgr91 = load i64, ptr %mgr, align 8, !dbg !300, !tbaa !5
  %s.ptr92 = inttoptr i64 %mgr91 to ptr, !dbg !300
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr92, i32 0, i32 5, !dbg !300
  store i64 %signals90, ptr %field93, align 8, !dbg !300
  %restarted94 = load i64, ptr %restarted, align 8, !dbg !300, !tbaa !5
  %and.l95 = trunc i64 %restarted94 to i1, !dbg !300
  br i1 %and.l95, label %and.rhs96, label %and.merge97, !dbg !300

and.rhs:                                          ; preds = %for.body
  %eq58 = icmp eq i64 %tget26, %call10, !dbg !292
  %eq.i6459 = zext i1 %eq58 to i64, !dbg !292
  %or.l = trunc i64 %eq.i6459 to i1, !dbg !292
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !292

and.merge:                                        ; preds = %or.merge, %for.body
  %and = phi i64 [ 0, %for.body ], [ %or, %or.merge ], !dbg !292
  %cond62 = trunc i64 %and to i1, !dbg !292
  br i1 %cond62, label %then63, label %else64, !dbg !292

or.rhs:                                           ; preds = %and.rhs
  %eq60 = icmp eq i64 %tget26, %call11, !dbg !292
  %eq.i6461 = zext i1 %eq60 to i64, !dbg !292
  br label %or.merge, !dbg !292

or.merge:                                         ; preds = %or.rhs, %and.rhs
  %or = phi i64 [ 1, %and.rhs ], [ %eq.i6461, %or.rhs ], !dbg !292
  %and.r = trunc i64 %or to i1, !dbg !292
  br label %and.merge, !dbg !292

then63:                                           ; preds = %and.merge
  %states66 = load i64, ptr %states, align 8, !dbg !292, !tbaa !5
  %call67 = call i64 @List.push(i64 %states66, i64 %call9), !dbg !292
  store i64 1, ptr %restarted, align 8, !dbg !294, !tbaa !5
  br label %merge65, !dbg !294

else64:                                           ; preds = %and.merge
  %states68 = load i64, ptr %states, align 8, !dbg !294, !tbaa !5
  %call69 = call i64 @List.push(i64 %states68, i64 %tget26), !dbg !294
  br label %merge65, !dbg !294

merge65:                                          ; preds = %else64, %then63
  %ifval = phi i64 [ 1, %then63 ], [ %call69, %else64 ], !dbg !294
  br label %for.inc, !dbg !294

and.rhs96:                                        ; preds = %for.end
  %mgr98 = load i64, ptr %mgr, align 8, !dbg !300, !tbaa !5
  %s.ptr99 = inttoptr i64 %mgr98 to ptr, !dbg !300
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr99, i32 0, i32 8, !dbg !300
  %config101 = load i64, ptr %field100, align 8, !dbg !300
  %s.ptr102 = inttoptr i64 %config101 to ptr, !dbg !300
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr102, i32 0, i32 10, !dbg !300
  %worker_binary_path = load i64, ptr %field103, align 8, !dbg !300
  %streq = call i64 @str_eq(i64 %worker_binary_path, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !300
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !300
  %strne = zext i1 %strne.cmp to i64, !dbg !300
  %and.r104 = trunc i64 %strne to i1, !dbg !300
  br label %and.merge97, !dbg !300

and.merge97:                                      ; preds = %and.rhs96, %for.end
  %and105 = phi i64 [ 0, %for.end ], [ %strne, %and.rhs96 ], !dbg !300
  %cond106 = trunc i64 %and105 to i1, !dbg !300
  br i1 %cond106, label %then107, label %else108, !dbg !300

then107:                                          ; preds = %and.merge97
  %mgr110 = load i64, ptr %mgr, align 8, !dbg !301, !tbaa !5
  %worker_id111 = load i64, ptr %worker_id, align 8, !dbg !301, !tbaa !5
  %call112 = call i64 @process_ffi_spawn_worker(i64 %mgr110, i64 %worker_id111), !dbg !301
  ret i64 %call112, !dbg !301

else108:                                          ; preds = %and.merge97
  br label %merge109, !dbg !301

merge109:                                         ; preds = %else108
  %restarted113 = load i64, ptr %restarted, align 8, !dbg !302, !tbaa !5
  ret i64 %restarted113, !dbg !302
}

define i64 @process_ffi_register_descriptor(i64 %0, i64 %1) !dbg !303 {
entry:
  %mgr = alloca i64, align 8, !dbg !302
  store i64 %0, ptr %mgr, align 8, !dbg !302
  %desc = alloca i64, align 8, !dbg !302
  store i64 %1, ptr %desc, align 8, !dbg !302
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !302, !tbaa !5
  %s.ptr = inttoptr i64 %mgr1 to ptr, !dbg !302
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !302
  %descriptors = load i64, ptr %field, align 8, !dbg !302
  %desc2 = load i64, ptr %desc, align 8, !dbg !302, !tbaa !5
  %call = call i64 @List.push(i64 %descriptors, i64 %desc2), !dbg !302
  ret i64 %call, !dbg !302
}

define i64 @process_ffi_allocate_buffer(i64 %0, i64 %1) !dbg !304 {
entry:
  %mgr = alloca i64, align 8, !dbg !302
  store i64 %0, ptr %mgr, align 8, !dbg !302
  %size_bytes = alloca i64, align 8, !dbg !302
  store i64 %1, ptr %size_bytes, align 8, !dbg !302
  %next_id = alloca i64, align 8, !dbg !308
  store i64 0, ptr %next_id, align 8, !dbg !308, !tbaa !5
    #dbg_declare(ptr %next_id, !306, !DIExpression(), !309)
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !310, !tbaa !5
  %s.ptr = inttoptr i64 %mgr1 to ptr, !dbg !310
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !310
  %buffers = load i64, ptr %field, align 8, !dbg !310
  %call = call i64 @List.len(i64 %buffers), !dbg !310
  %i = alloca i64, align 8, !dbg !310
  store i64 0, ptr %i, align 8, !dbg !310
  br label %for.cond, !dbg !310

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !310
  %cmp = icmp slt i64 %i2, %call, !dbg !310
  br i1 %cmp, label %for.body, label %for.end, !dbg !310

for.body:                                         ; preds = %for.cond
  %mgr3 = load i64, ptr %mgr, align 8, !dbg !311, !tbaa !5
  %s.ptr4 = inttoptr i64 %mgr3 to ptr, !dbg !311
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 9, !dbg !311
  %buffers6 = load i64, ptr %field5, align 8, !dbg !311
  %i7 = load i64, ptr %i, align 8, !dbg !311, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %buffers6, i64 %i7), !dbg !311
  %b = alloca i64, align 8, !dbg !311
  store i64 %tget, ptr %b, align 8, !dbg !311
    #dbg_declare(ptr %b, !307, !DIExpression(), !312)
  %s.ptr8 = inttoptr i64 %tget to ptr, !dbg !311
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !311
  %buffer_id = load i64, ptr %field9, align 8, !dbg !311
  %next_id10 = load i64, ptr %next_id, align 8, !dbg !311, !tbaa !5
  %ge = icmp sge i64 %buffer_id, %next_id10, !dbg !311
  %ge.i64 = zext i1 %ge to i64, !dbg !311
  %cond = trunc i64 %ge.i64 to i1, !dbg !311
  br i1 %cond, label %then, label %else, !dbg !311

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !313
  %i.next = add i64 %i.cur, 1, !dbg !313
  store i64 %i.next, ptr %i, align 8, !dbg !313
  br label %for.cond, !dbg !313

for.end:                                          ; preds = %for.cond
  %mgr14 = load i64, ptr %mgr, align 8, !dbg !313, !tbaa !5
  %s.ptr15 = inttoptr i64 %mgr14 to ptr, !dbg !313
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 9, !dbg !313
  %buffers17 = load i64, ptr %field16, align 8, !dbg !313
  %next_id18 = load i64, ptr %next_id, align 8, !dbg !313, !tbaa !5
  %size_bytes19 = load i64, ptr %size_bytes, align 8, !dbg !313, !tbaa !5
  %call20 = call i64 @ipc_buffer_new(i64 %next_id18, i64 %size_bytes19), !dbg !313
  %call21 = call i64 @List.push(i64 %buffers17, i64 %call20), !dbg !313
  %next_id22 = load i64, ptr %next_id, align 8, !dbg !314, !tbaa !5
  ret i64 %next_id22, !dbg !314

then:                                             ; preds = %for.body
  %s.ptr11 = inttoptr i64 %tget to ptr, !dbg !313
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !313
  %buffer_id13 = load i64, ptr %field12, align 8, !dbg !313
  %add = add i64 %buffer_id13, 1, !dbg !313
  store i64 %add, ptr %next_id, align 8, !dbg !313, !tbaa !5
  br label %merge, !dbg !313

else:                                             ; preds = %for.body
  br label %merge, !dbg !313

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !313
  br label %for.inc, !dbg !313
}

define i64 @process_ffi_release_buffer(i64 %0, i64 %1) !dbg !315 {
entry:
  %mgr = alloca i64, align 8, !dbg !314
  store i64 %0, ptr %mgr, align 8, !dbg !314
  %buffer_id = alloca i64, align 8, !dbg !314
  store i64 %1, ptr %buffer_id, align 8, !dbg !314
  %updated = alloca i64, align 8, !dbg !320
  %call = call i64 @List.new(), !dbg !320
  store i64 %call, ptr %updated, align 8, !dbg !320, !tbaa !5
    #dbg_declare(ptr %updated, !317, !DIExpression(), !321)
  %found = alloca i64, align 8, !dbg !322
  store i64 0, ptr %found, align 8, !dbg !322, !tbaa !5
    #dbg_declare(ptr %found, !318, !DIExpression(), !323)
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !324, !tbaa !5
  %s.ptr = inttoptr i64 %mgr1 to ptr, !dbg !324
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !324
  %buffers = load i64, ptr %field, align 8, !dbg !324
  %call2 = call i64 @List.len(i64 %buffers), !dbg !324
  %i = alloca i64, align 8, !dbg !324
  store i64 0, ptr %i, align 8, !dbg !324
  br label %for.cond, !dbg !324

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !324
  %cmp = icmp slt i64 %i3, %call2, !dbg !324
  br i1 %cmp, label %for.body, label %for.end, !dbg !324

for.body:                                         ; preds = %for.cond
  %mgr4 = load i64, ptr %mgr, align 8, !dbg !325, !tbaa !5
  %s.ptr5 = inttoptr i64 %mgr4 to ptr, !dbg !325
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 9, !dbg !325
  %buffers7 = load i64, ptr %field6, align 8, !dbg !325
  %i8 = load i64, ptr %i, align 8, !dbg !325, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %buffers7, i64 %i8), !dbg !325
  %b = alloca i64, align 8, !dbg !325
  store i64 %tget, ptr %b, align 8, !dbg !325
    #dbg_declare(ptr %b, !319, !DIExpression(), !326)
  %s.ptr9 = inttoptr i64 %tget to ptr, !dbg !325
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !325
  %buffer_id11 = load i64, ptr %field10, align 8, !dbg !325
  %buffer_id12 = load i64, ptr %buffer_id, align 8, !dbg !325, !tbaa !5
  %eq = icmp eq i64 %buffer_id11, %buffer_id12, !dbg !325
  %eq.i64 = zext i1 %eq to i64, !dbg !325
  %cond = trunc i64 %eq.i64 to i1, !dbg !325
  br i1 %cond, label %then, label %else, !dbg !325

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !327
  %i.next = add i64 %i.cur, 1, !dbg !327
  store i64 %i.next, ptr %i, align 8, !dbg !327
  br label %for.cond, !dbg !327

for.end:                                          ; preds = %for.cond
  %updated15 = load i64, ptr %updated, align 8, !dbg !328, !tbaa !5
  %mgr16 = load i64, ptr %mgr, align 8, !dbg !328, !tbaa !5
  %s.ptr17 = inttoptr i64 %mgr16 to ptr, !dbg !328
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 9, !dbg !328
  store i64 %updated15, ptr %field18, align 8, !dbg !328
  %found19 = load i64, ptr %found, align 8, !dbg !329, !tbaa !5
  ret i64 %found19, !dbg !329

then:                                             ; preds = %for.body
  store i64 1, ptr %found, align 8, !dbg !327, !tbaa !5
  br label %merge, !dbg !327

else:                                             ; preds = %for.body
  %updated13 = load i64, ptr %updated, align 8, !dbg !327, !tbaa !5
  %call14 = call i64 @List.push(i64 %updated13, i64 %tget), !dbg !327
  br label %merge, !dbg !327

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ %call14, %else ], !dbg !327
  br label %for.inc, !dbg !327
}

define i64 @ipc_buffer_reset(i64 %0) !dbg !330 {
entry:
  %buf = alloca i64, align 8, !dbg !329
  store i64 %0, ptr %buf, align 8, !dbg !329
  %buf1 = load i64, ptr %buf, align 8, !dbg !331, !tbaa !5
  %s.ptr = inttoptr i64 %buf1 to ptr, !dbg !331
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !331
  store i64 0, ptr %field, align 8, !dbg !331
  %buf2 = load i64, ptr %buf, align 8, !dbg !332, !tbaa !5
  %s.ptr3 = inttoptr i64 %buf2 to ptr, !dbg !332
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 4, !dbg !332
  store i64 0, ptr %field4, align 8, !dbg !332
  ret i64 0, !dbg !332
}

define i64 @process_ffi_dispatch(i64 %0, i64 %1, i64 %2) !dbg !333 {
entry:
  %mgr = alloca i64, align 8, !dbg !332
  store i64 %0, ptr %mgr, align 8, !dbg !332
  %func_name = alloca i64, align 8, !dbg !332
  store i64 %1, ptr %func_name, align 8, !dbg !332
  %param_sizes = alloca i64, align 8, !dbg !332
  store i64 %2, ptr %param_sizes, align 8, !dbg !332
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !332, !tbaa !5
  %s.ptr = inttoptr i64 %mgr1 to ptr, !dbg !332
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !332
  %is_initialized = load i64, ptr %field, align 8, !dbg !332
  %not.cmp = icmp eq i64 %is_initialized, 0, !dbg !332
  %not = zext i1 %not.cmp to i64, !dbg !332
  %cond = trunc i64 %not to i1, !dbg !332
  br i1 %cond, label %then, label %else, !dbg !332

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !336
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !336
  store i64 0, ptr %field2, align 8, !dbg !336
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !336
  store i64 7, ptr %field3, align 8, !dbg !336
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !336
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !336
  %mgr5 = load i64, ptr %mgr, align 8, !dbg !336, !tbaa !5
  %s.ptr6 = inttoptr i64 %mgr5 to ptr, !dbg !336
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 8, !dbg !336
  %config = load i64, ptr %field7, align 8, !dbg !336
  %s.ptr8 = inttoptr i64 %config to ptr, !dbg !336
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !336
  %pool_size = load i64, ptr %field9, align 8, !dbg !336
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !336
  store i64 %pool_size, ptr %field10, align 8, !dbg !336
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !336
  store i64 0, ptr %field11, align 8, !dbg !336
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !336
  ret i64 %struct.i64, !dbg !336

else:                                             ; preds = %entry
  br label %merge, !dbg !336

merge:                                            ; preds = %else
  %mgr12 = load i64, ptr %mgr, align 8, !dbg !337, !tbaa !5
  %call = call i64 @process_ffi_find_idle_worker(i64 %mgr12), !dbg !337
  %wid = alloca i64, align 8, !dbg !337
  store i64 %call, ptr %wid, align 8, !dbg !337
    #dbg_declare(ptr %wid, !335, !DIExpression(), !338)
  %mgr13 = load i64, ptr %mgr, align 8, !dbg !337, !tbaa !5
  %s.ptr14 = inttoptr i64 %mgr13 to ptr, !dbg !337
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 8, !dbg !337
  %config16 = load i64, ptr %field15, align 8, !dbg !337
  %s.ptr17 = inttoptr i64 %config16 to ptr, !dbg !337
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 0, !dbg !337
  %pool_size19 = load i64, ptr %field18, align 8, !dbg !337
  %eq = icmp eq i64 %call, %pool_size19, !dbg !337
  %eq.i64 = zext i1 %eq to i64, !dbg !337
  %cond20 = trunc i64 %eq.i64 to i1, !dbg !337
  br i1 %cond20, label %then21, label %else22, !dbg !337

then21:                                           ; preds = %merge
  %struct24 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !339
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct24, i32 0, i32 0, !dbg !339
  store i64 0, ptr %field25, align 8, !dbg !339
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct24, i32 0, i32 1, !dbg !339
  store i64 5, ptr %field26, align 8, !dbg !339
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct24, i32 0, i32 2, !dbg !339
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %field27, align 8, !dbg !339
  %mgr28 = load i64, ptr %mgr, align 8, !dbg !339, !tbaa !5
  %s.ptr29 = inttoptr i64 %mgr28 to ptr, !dbg !339
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 8, !dbg !339
  %config31 = load i64, ptr %field30, align 8, !dbg !339
  %s.ptr32 = inttoptr i64 %config31 to ptr, !dbg !339
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 0, !dbg !339
  %pool_size34 = load i64, ptr %field33, align 8, !dbg !339
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct24, i32 0, i32 3, !dbg !339
  store i64 %pool_size34, ptr %field35, align 8, !dbg !339
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct24, i32 0, i32 4, !dbg !339
  store i64 0, ptr %field36, align 8, !dbg !339
  %struct.i6437 = ptrtoint ptr %struct24 to i64, !dbg !339
  ret i64 %struct.i6437, !dbg !339

else22:                                           ; preds = %merge
  br label %merge23, !dbg !339

merge23:                                          ; preds = %else22
  %mgr38 = load i64, ptr %mgr, align 8, !dbg !339, !tbaa !5
  %call39 = call i64 @process_ffi_mark_busy(i64 %mgr38, i64 %call), !dbg !339
  %mgr40 = load i64, ptr %mgr, align 8, !dbg !340, !tbaa !5
  %s.ptr41 = inttoptr i64 %mgr40 to ptr, !dbg !340
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 11, !dbg !340
  %total_calls = load i64, ptr %field42, align 8, !dbg !340
  %add = add i64 %total_calls, 1, !dbg !340
  %mgr43 = load i64, ptr %mgr, align 8, !dbg !340, !tbaa !5
  %s.ptr44 = inttoptr i64 %mgr43 to ptr, !dbg !340
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 11, !dbg !340
  store i64 %add, ptr %field45, align 8, !dbg !340
  %struct46 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !341
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct46, i32 0, i32 0, !dbg !341
  store i64 1, ptr %field47, align 8, !dbg !341
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct46, i32 0, i32 1, !dbg !341
  store i64 0, ptr %field48, align 8, !dbg !341
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct46, i32 0, i32 2, !dbg !341
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), ptr %field49, align 8, !dbg !341
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct46, i32 0, i32 3, !dbg !341
  store i64 %call, ptr %field50, align 8, !dbg !341
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct46, i32 0, i32 4, !dbg !341
  store i64 0, ptr %field51, align 8, !dbg !341
  %struct.i6452 = ptrtoint ptr %struct46 to i64, !dbg !341
  ret i64 %struct.i6452, !dbg !341
}

define i64 @process_ffi_dispatch0(i64 %0, i64 %1) !dbg !342 {
entry:
  %mgr = alloca i64, align 8, !dbg !341
  store i64 %0, ptr %mgr, align 8, !dbg !341
  %func_name = alloca i64, align 8, !dbg !341
  store i64 %1, ptr %func_name, align 8, !dbg !341
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !343, !tbaa !5
  %func_name2 = load i64, ptr %func_name, align 8, !dbg !343, !tbaa !5
  %call = call i64 @List.new(), !dbg !343
  %call3 = call i64 @process_ffi_dispatch(i64 %mgr1, i64 %func_name2, i64 %call), !dbg !343
  ret i64 %call3, !dbg !343
}

define i64 @process_ffi_handle_timeout(i64 %0, i64 %1) !dbg !344 {
entry:
  %mgr = alloca i64, align 8, !dbg !343
  store i64 %0, ptr %mgr, align 8, !dbg !343
  %worker_id = alloca i64, align 8, !dbg !343
  store i64 %1, ptr %worker_id, align 8, !dbg !343
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !347, !tbaa !5
  %worker_id2 = load i64, ptr %worker_id, align 8, !dbg !347, !tbaa !5
  %call = call i64 @apply_worker_failure(i64 %mgr1, i64 %worker_id2, i64 2, i64 0), !dbg !347
  %r = alloca i64, align 8, !dbg !347
  store i64 %call, ptr %r, align 8, !dbg !347
    #dbg_declare(ptr %r, !346, !DIExpression(), !348)
  %s.ptr = inttoptr i64 %call to ptr, !dbg !347
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !347
  %error_kind = load i64, ptr %field, align 8, !dbg !347
  %match.res = alloca i64, align 8, !dbg !347
  store i64 0, ptr %match.res, align 8, !dbg !347
  %tag = and i64 %error_kind, 255, !dbg !347
  %match.cmp = icmp eq i64 %tag, 7, !dbg !347
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !347

match.end:                                        ; preds = %match.arm3
  %match.val = load i64, ptr %match.res, align 8, !dbg !349
  %mgr4 = load i64, ptr %mgr, align 8, !dbg !349, !tbaa !5
  %worker_id5 = load i64, ptr %worker_id, align 8, !dbg !349, !tbaa !5
  %call6 = call i64 @process_ffi_cleanup_worker_resources(i64 %mgr4, i64 %worker_id5), !dbg !349
  %mgr7 = load i64, ptr %mgr, align 8, !dbg !350, !tbaa !5
  %s.ptr8 = inttoptr i64 %mgr7 to ptr, !dbg !350
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 13, !dbg !350
  %total_timeouts = load i64, ptr %field9, align 8, !dbg !350
  %add = add i64 %total_timeouts, 1, !dbg !350
  %mgr10 = load i64, ptr %mgr, align 8, !dbg !350, !tbaa !5
  %s.ptr11 = inttoptr i64 %mgr10 to ptr, !dbg !350
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 13, !dbg !350
  store i64 %add, ptr %field12, align 8, !dbg !350
  %s.ptr13 = inttoptr i64 %call to ptr, !dbg !350
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !350
  %error_kind15 = load i64, ptr %field14, align 8, !dbg !350
  %match.res16 = alloca i64, align 8, !dbg !350
  store i64 0, ptr %match.res16, align 8, !dbg !350
  %tag17 = and i64 %error_kind15, 255, !dbg !350
  %match.cmp20 = icmp eq i64 %tag17, 6, !dbg !350
  br i1 %match.cmp20, label %match.arm19, label %match.next21, !dbg !350

match.arm:                                        ; preds = %entry
  ret i64 %call, !dbg !349

match.next:                                       ; preds = %entry
  br label %match.arm3, !dbg !349

match.arm3:                                       ; preds = %match.next
  br label %match.end, !dbg !349

match.end18:                                      ; preds = %match.arm22
  %match.val23 = load i64, ptr %match.res16, align 8, !dbg !351
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !352
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !352
  store i64 0, ptr %field24, align 8, !dbg !352
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !352
  store i64 2, ptr %field25, align 8, !dbg !352
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !352
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), ptr %field26, align 8, !dbg !352
  %worker_id27 = load i64, ptr %worker_id, align 8, !dbg !352, !tbaa !5
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !352
  store i64 %worker_id27, ptr %field28, align 8, !dbg !352
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !352
  store i64 0, ptr %field29, align 8, !dbg !352
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !352
  ret i64 %struct.i64, !dbg !352

match.arm19:                                      ; preds = %match.end
  ret i64 %call, !dbg !351

match.next21:                                     ; preds = %match.end
  br label %match.arm22, !dbg !351

match.arm22:                                      ; preds = %match.next21
  br label %match.end18, !dbg !351
}

define i64 @process_ffi_active_count(i64 %0) !dbg !353 {
entry:
  %mgr = alloca i64, align 8, !dbg !352
  store i64 %0, ptr %mgr, align 8, !dbg !352
  %n = alloca i64, align 8, !dbg !357
  store i64 0, ptr %n, align 8, !dbg !357, !tbaa !5
    #dbg_declare(ptr %n, !355, !DIExpression(), !358)
  %call = call i64 @worker_state_code(i64 1), !dbg !359
  %busy_code = alloca i64, align 8, !dbg !359
  store i64 %call, ptr %busy_code, align 8, !dbg !359
    #dbg_declare(ptr %busy_code, !356, !DIExpression(), !360)
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !361, !tbaa !5
  %s.ptr = inttoptr i64 %mgr1 to ptr, !dbg !361
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !361
  %worker_states = load i64, ptr %field, align 8, !dbg !361
  %call2 = call i64 @List.len(i64 %worker_states), !dbg !361
  %i = alloca i64, align 8, !dbg !361
  store i64 0, ptr %i, align 8, !dbg !361
  br label %for.cond, !dbg !361

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !361
  %cmp = icmp slt i64 %i3, %call2, !dbg !361
  br i1 %cmp, label %for.body, label %for.end, !dbg !361

for.body:                                         ; preds = %for.cond
  %mgr4 = load i64, ptr %mgr, align 8, !dbg !361, !tbaa !5
  %s.ptr5 = inttoptr i64 %mgr4 to ptr, !dbg !361
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !361
  %worker_states7 = load i64, ptr %field6, align 8, !dbg !361
  %i8 = load i64, ptr %i, align 8, !dbg !361, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %worker_states7, i64 %i8), !dbg !361
  %eq = icmp eq i64 %tget, %call, !dbg !361
  %eq.i64 = zext i1 %eq to i64, !dbg !361
  %cond = trunc i64 %eq.i64 to i1, !dbg !361
  br i1 %cond, label %then, label %else, !dbg !361

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !362
  %i.next = add i64 %i.cur, 1, !dbg !362
  store i64 %i.next, ptr %i, align 8, !dbg !362
  br label %for.cond, !dbg !362

for.end:                                          ; preds = %for.cond
  %n10 = load i64, ptr %n, align 8, !dbg !363, !tbaa !5
  ret i64 %n10, !dbg !363

then:                                             ; preds = %for.body
  %n9 = load i64, ptr %n, align 8, !dbg !362, !tbaa !5
  %add = add i64 %n9, 1, !dbg !362
  store i64 %add, ptr %n, align 8, !dbg !362, !tbaa !5
  br label %merge, !dbg !362

else:                                             ; preds = %for.body
  br label %merge, !dbg !362

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !362
  br label %for.inc, !dbg !362
}

define i64 @process_ffi_worker_state(i64 %0, i64 %1) !dbg !364 {
entry:
  %mgr = alloca i64, align 8, !dbg !363
  store i64 %0, ptr %mgr, align 8, !dbg !363
  %worker_id = alloca i64, align 8, !dbg !363
  store i64 %1, ptr %worker_id, align 8, !dbg !363
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !365, !tbaa !5
  %s.ptr = inttoptr i64 %mgr1 to ptr, !dbg !365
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
  %mgr3 = load i64, ptr %mgr, align 8, !dbg !365, !tbaa !5
  %s.ptr4 = inttoptr i64 %mgr3 to ptr, !dbg !365
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !365
  %worker_ids6 = load i64, ptr %field5, align 8, !dbg !365
  %i7 = load i64, ptr %i, align 8, !dbg !365, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %worker_ids6, i64 %i7), !dbg !365
  %worker_id8 = load i64, ptr %worker_id, align 8, !dbg !365, !tbaa !5
  %eq = icmp eq i64 %tget, %worker_id8, !dbg !365
  %eq.i64 = zext i1 %eq to i64, !dbg !365
  %cond = trunc i64 %eq.i64 to i1, !dbg !365
  br i1 %cond, label %then, label %else, !dbg !365

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !366
  %i.next = add i64 %i.cur, 1, !dbg !366
  store i64 %i.next, ptr %i, align 8, !dbg !366
  br label %for.cond, !dbg !366

for.end:                                          ; preds = %for.cond
  ret i64 4, !dbg !367

then:                                             ; preds = %for.body
  %mgr9 = load i64, ptr %mgr, align 8, !dbg !366, !tbaa !5
  %s.ptr10 = inttoptr i64 %mgr9 to ptr, !dbg !366
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !366
  %worker_states = load i64, ptr %field11, align 8, !dbg !366
  %i12 = load i64, ptr %i, align 8, !dbg !366, !tbaa !5
  %tget13 = call i64 @__typed_list_get_8(i64 %worker_states, i64 %i12), !dbg !366
  %call14 = call i64 @worker_state_from_code(i64 %tget13), !dbg !366
  ret i64 %call14, !dbg !366

else:                                             ; preds = %for.body
  br label %merge, !dbg !366

merge:                                            ; preds = %else
  br label %for.inc, !dbg !366
}

define i64 @process_ffi_worker_restart_count(i64 %0, i64 %1) !dbg !368 {
entry:
  %mgr = alloca i64, align 8, !dbg !367
  store i64 %0, ptr %mgr, align 8, !dbg !367
  %worker_id = alloca i64, align 8, !dbg !367
  store i64 %1, ptr %worker_id, align 8, !dbg !367
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !369, !tbaa !5
  %s.ptr = inttoptr i64 %mgr1 to ptr, !dbg !369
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
  %mgr3 = load i64, ptr %mgr, align 8, !dbg !369, !tbaa !5
  %s.ptr4 = inttoptr i64 %mgr3 to ptr, !dbg !369
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !369
  %worker_ids6 = load i64, ptr %field5, align 8, !dbg !369
  %i7 = load i64, ptr %i, align 8, !dbg !369, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %worker_ids6, i64 %i7), !dbg !369
  %worker_id8 = load i64, ptr %worker_id, align 8, !dbg !369, !tbaa !5
  %eq = icmp eq i64 %tget, %worker_id8, !dbg !369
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
  %mgr9 = load i64, ptr %mgr, align 8, !dbg !370, !tbaa !5
  %s.ptr10 = inttoptr i64 %mgr9 to ptr, !dbg !370
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !370
  %worker_restart_counts = load i64, ptr %field11, align 8, !dbg !370
  %i12 = load i64, ptr %i, align 8, !dbg !370, !tbaa !5
  %tget13 = call i64 @__typed_list_get_8(i64 %worker_restart_counts, i64 %i12), !dbg !370
  ret i64 %tget13, !dbg !370

else:                                             ; preds = %for.body
  br label %merge, !dbg !370

merge:                                            ; preds = %else
  br label %for.inc, !dbg !370
}

define i64 @process_ffi_worker_call_count(i64 %0, i64 %1) !dbg !372 {
entry:
  %mgr = alloca i64, align 8, !dbg !371
  store i64 %0, ptr %mgr, align 8, !dbg !371
  %worker_id = alloca i64, align 8, !dbg !371
  store i64 %1, ptr %worker_id, align 8, !dbg !371
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !373, !tbaa !5
  %s.ptr = inttoptr i64 %mgr1 to ptr, !dbg !373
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
  %mgr3 = load i64, ptr %mgr, align 8, !dbg !373, !tbaa !5
  %s.ptr4 = inttoptr i64 %mgr3 to ptr, !dbg !373
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !373
  %worker_ids6 = load i64, ptr %field5, align 8, !dbg !373
  %i7 = load i64, ptr %i, align 8, !dbg !373, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %worker_ids6, i64 %i7), !dbg !373
  %worker_id8 = load i64, ptr %worker_id, align 8, !dbg !373, !tbaa !5
  %eq = icmp eq i64 %tget, %worker_id8, !dbg !373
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
  %mgr9 = load i64, ptr %mgr, align 8, !dbg !374, !tbaa !5
  %s.ptr10 = inttoptr i64 %mgr9 to ptr, !dbg !374
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 3, !dbg !374
  %worker_call_counts = load i64, ptr %field11, align 8, !dbg !374
  %i12 = load i64, ptr %i, align 8, !dbg !374, !tbaa !5
  %tget13 = call i64 @__typed_list_get_8(i64 %worker_call_counts, i64 %i12), !dbg !374
  ret i64 %tget13, !dbg !374

else:                                             ; preds = %for.body
  br label %merge, !dbg !374

merge:                                            ; preds = %else
  br label %for.inc, !dbg !374
}

define i64 @process_ffi_worker_last_signal(i64 %0, i64 %1) !dbg !376 {
entry:
  %mgr = alloca i64, align 8, !dbg !375
  store i64 %0, ptr %mgr, align 8, !dbg !375
  %worker_id = alloca i64, align 8, !dbg !375
  store i64 %1, ptr %worker_id, align 8, !dbg !375
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !377, !tbaa !5
  %s.ptr = inttoptr i64 %mgr1 to ptr, !dbg !377
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !377
  %worker_ids = load i64, ptr %field, align 8, !dbg !377
  %call = call i64 @List.len(i64 %worker_ids), !dbg !377
  %i = alloca i64, align 8, !dbg !377
  store i64 0, ptr %i, align 8, !dbg !377
  br label %for.cond, !dbg !377

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !377
  %cmp = icmp slt i64 %i2, %call, !dbg !377
  br i1 %cmp, label %for.body, label %for.end, !dbg !377

for.body:                                         ; preds = %for.cond
  %mgr3 = load i64, ptr %mgr, align 8, !dbg !377, !tbaa !5
  %s.ptr4 = inttoptr i64 %mgr3 to ptr, !dbg !377
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !377
  %worker_ids6 = load i64, ptr %field5, align 8, !dbg !377
  %i7 = load i64, ptr %i, align 8, !dbg !377, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %worker_ids6, i64 %i7), !dbg !377
  %worker_id8 = load i64, ptr %worker_id, align 8, !dbg !377, !tbaa !5
  %eq = icmp eq i64 %tget, %worker_id8, !dbg !377
  %eq.i64 = zext i1 %eq to i64, !dbg !377
  %cond = trunc i64 %eq.i64 to i1, !dbg !377
  br i1 %cond, label %then, label %else, !dbg !377

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !378
  %i.next = add i64 %i.cur, 1, !dbg !378
  store i64 %i.next, ptr %i, align 8, !dbg !378
  br label %for.cond, !dbg !378

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !379

then:                                             ; preds = %for.body
  %mgr9 = load i64, ptr %mgr, align 8, !dbg !378, !tbaa !5
  %s.ptr10 = inttoptr i64 %mgr9 to ptr, !dbg !378
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 5, !dbg !378
  %worker_last_signals = load i64, ptr %field11, align 8, !dbg !378
  %i12 = load i64, ptr %i, align 8, !dbg !378, !tbaa !5
  %tget13 = call i64 @__typed_list_get_8(i64 %worker_last_signals, i64 %i12), !dbg !378
  ret i64 %tget13, !dbg !378

else:                                             ; preds = %for.body
  br label %merge, !dbg !378

merge:                                            ; preds = %else
  br label %for.inc, !dbg !378
}

define i64 @process_ffi_is_healthy(i64 %0) !dbg !380 {
entry:
  %mgr = alloca i64, align 8, !dbg !379
  store i64 %0, ptr %mgr, align 8, !dbg !379
  %call = call i64 @worker_state_code(i64 0), !dbg !383
  %idle_code = alloca i64, align 8, !dbg !383
  store i64 %call, ptr %idle_code, align 8, !dbg !383
    #dbg_declare(ptr %idle_code, !382, !DIExpression(), !384)
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !385, !tbaa !5
  %s.ptr = inttoptr i64 %mgr1 to ptr, !dbg !385
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !385
  %worker_states = load i64, ptr %field, align 8, !dbg !385
  %call2 = call i64 @List.len(i64 %worker_states), !dbg !385
  %i = alloca i64, align 8, !dbg !385
  store i64 0, ptr %i, align 8, !dbg !385
  br label %for.cond, !dbg !385

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !385
  %cmp = icmp slt i64 %i3, %call2, !dbg !385
  br i1 %cmp, label %for.body, label %for.end, !dbg !385

for.body:                                         ; preds = %for.cond
  %mgr4 = load i64, ptr %mgr, align 8, !dbg !385, !tbaa !5
  %s.ptr5 = inttoptr i64 %mgr4 to ptr, !dbg !385
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !385
  %worker_states7 = load i64, ptr %field6, align 8, !dbg !385
  %i8 = load i64, ptr %i, align 8, !dbg !385, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %worker_states7, i64 %i8), !dbg !385
  %eq = icmp eq i64 %tget, %call, !dbg !385
  %eq.i64 = zext i1 %eq to i64, !dbg !385
  %cond = trunc i64 %eq.i64 to i1, !dbg !385
  br i1 %cond, label %then, label %else, !dbg !385

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !386
  %i.next = add i64 %i.cur, 1, !dbg !386
  store i64 %i.next, ptr %i, align 8, !dbg !386
  br label %for.cond, !dbg !386

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !387

then:                                             ; preds = %for.body
  ret i64 1, !dbg !386

else:                                             ; preds = %for.body
  br label %merge, !dbg !386

merge:                                            ; preds = %else
  br label %for.inc, !dbg !386
}

define i64 @call_result_error_kind(i64 %0) !dbg !388 {
entry:
  %r = alloca i64, align 8, !dbg !387
  store i64 %0, ptr %r, align 8, !dbg !387
  %r1 = load i64, ptr %r, align 8, !dbg !389, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !389
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !389
  %error_kind = load i64, ptr %field, align 8, !dbg !389
  ret i64 %error_kind, !dbg !389
}

define i64 @call_result_error_message(i64 %0) !dbg !390 {
entry:
  %r = alloca i64, align 8, !dbg !389
  store i64 %0, ptr %r, align 8, !dbg !389
  %r1 = load i64, ptr %r, align 8, !dbg !391, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !391
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !391
  %error_message = load i64, ptr %field, align 8, !dbg !391
  ret i64 %error_message, !dbg !391
}

define i64 @process_ffi_summary(i64 %0) !dbg !392 {
entry:
  %mgr = alloca i64, align 8, !dbg !391
  store i64 %0, ptr %mgr, align 8, !dbg !391
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !400, !tbaa !5
  %call = call i64 @process_ffi_worker_count(i64 %mgr1), !dbg !400
  %wc = alloca i64, align 8, !dbg !400
  store i64 %call, ptr %wc, align 8, !dbg !400
    #dbg_declare(ptr %wc, !394, !DIExpression(), !401)
  %mgr2 = load i64, ptr %mgr, align 8, !dbg !402, !tbaa !5
  %call3 = call i64 @process_ffi_active_count(i64 %mgr2), !dbg !402
  %ac = alloca i64, align 8, !dbg !402
  store i64 %call3, ptr %ac, align 8, !dbg !402
    #dbg_declare(ptr %ac, !395, !DIExpression(), !403)
  %mgr4 = load i64, ptr %mgr, align 8, !dbg !404, !tbaa !5
  %s.ptr = inttoptr i64 %mgr4 to ptr, !dbg !404
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12, !dbg !404
  %total_crashes = load i64, ptr %field, align 8, !dbg !404
  %cc = alloca i64, align 8, !dbg !404
  store i64 %total_crashes, ptr %cc, align 8, !dbg !404
    #dbg_declare(ptr %cc, !396, !DIExpression(), !405)
  %mgr5 = load i64, ptr %mgr, align 8, !dbg !406, !tbaa !5
  %s.ptr6 = inttoptr i64 %mgr5 to ptr, !dbg !406
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 11, !dbg !406
  %total_calls = load i64, ptr %field7, align 8, !dbg !406
  %tc = alloca i64, align 8, !dbg !406
  store i64 %total_calls, ptr %tc, align 8, !dbg !406
    #dbg_declare(ptr %tc, !397, !DIExpression(), !407)
  %mgr8 = load i64, ptr %mgr, align 8, !dbg !408, !tbaa !5
  %s.ptr9 = inttoptr i64 %mgr8 to ptr, !dbg !408
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 13, !dbg !408
  %total_timeouts = load i64, ptr %field10, align 8, !dbg !408
  %to = alloca i64, align 8, !dbg !408
  store i64 %total_timeouts, ptr %to, align 8, !dbg !408
    #dbg_declare(ptr %to, !398, !DIExpression(), !409)
  %mgr11 = load i64, ptr %mgr, align 8, !dbg !410, !tbaa !5
  %s.ptr12 = inttoptr i64 %mgr11 to ptr, !dbg !410
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 8, !dbg !410
  %config = load i64, ptr %field13, align 8, !dbg !410
  %s.ptr14 = inttoptr i64 %config to ptr, !dbg !410
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 1, !dbg !410
  %transport = load i64, ptr %field15, align 8, !dbg !410
  %call16 = call i64 @transport_kind_name(i64 %transport), !dbg !410
  %tn = alloca i64, align 8, !dbg !410
  store i64 %call16, ptr %tn, align 8, !dbg !410
    #dbg_declare(ptr %tn, !399, !DIExpression(), !411)
  %mgr17 = load i64, ptr %mgr, align 8, !dbg !412, !tbaa !5
  %s.ptr18 = inttoptr i64 %mgr17 to ptr, !dbg !412
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 15, !dbg !412
  %pool_name = load i64, ptr %field19, align 8, !dbg !412
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), i64 %pool_name), !dbg !412
  %concat20 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !412
  %istr = call i64 @__vela_i64_to_string(i64 %call), !dbg !412
  %concat21 = call i64 @__vela_string_concat(i64 %concat20, i64 %istr), !dbg !412
  %concat22 = call i64 @__vela_string_concat(i64 %concat21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !412
  %istr23 = call i64 @__vela_i64_to_string(i64 %call3), !dbg !412
  %concat24 = call i64 @__vela_string_concat(i64 %concat22, i64 %istr23), !dbg !412
  %concat25 = call i64 @__vela_string_concat(i64 %concat24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !412
  %istr26 = call i64 @__vela_i64_to_string(i64 %total_calls), !dbg !412
  %concat27 = call i64 @__vela_string_concat(i64 %concat25, i64 %istr26), !dbg !412
  %concat28 = call i64 @__vela_string_concat(i64 %concat27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !412
  %istr29 = call i64 @__vela_i64_to_string(i64 %total_crashes), !dbg !412
  %concat30 = call i64 @__vela_string_concat(i64 %concat28, i64 %istr29), !dbg !412
  %concat31 = call i64 @__vela_string_concat(i64 %concat30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !412
  %istr32 = call i64 @__vela_i64_to_string(i64 %total_timeouts), !dbg !412
  %concat33 = call i64 @__vela_string_concat(i64 %concat31, i64 %istr32), !dbg !412
  %concat34 = call i64 @__vela_string_concat(i64 %concat33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !412
  %concat35 = call i64 @__vela_string_concat(i64 %concat34, i64 %call16), !dbg !412
  ret i64 %concat35, !dbg !412
}

declare i64 @process_ffi_worker_count(i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_i64_to_string(i64)

define i64 @bool_to_i64(i64 %0) !dbg !413 {
entry:
  %v = alloca i64, align 8, !dbg !412
  store i64 %0, ptr %v, align 8, !dbg !412
  %v1 = load i64, ptr %v, align 8, !dbg !412, !tbaa !5
  %cond = trunc i64 %v1 to i1, !dbg !412
  br i1 %cond, label %then, label %else, !dbg !412

then:                                             ; preds = %entry
  ret i64 1, !dbg !414

else:                                             ; preds = %entry
  br label %merge, !dbg !414

merge:                                            ; preds = %else
  ret i64 0, !dbg !415
}

define i64 @process_ffi_test_pool_lifecycle_report() !dbg !416 {
entry:
  %call = call i64 @worker_config_default(), !dbg !428
  %cfg = alloca i64, align 8, !dbg !428
  store i64 %call, ptr %cfg, align 8, !dbg !428
    #dbg_declare(ptr %cfg, !418, !DIExpression(), !429)
  %mgr = alloca i64, align 8, !dbg !430
  %call1 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), i64 %call), !dbg !430
  store i64 %call1, ptr %mgr, align 8, !dbg !430, !tbaa !5
    #dbg_declare(ptr %mgr, !419, !DIExpression(), !431)
  %mgr2 = load i64, ptr %mgr, align 8, !dbg !432, !tbaa !5
  %ref = load ptr, ptr %mgr, align 8, !dbg !432, !tbaa !433
  %call3 = call i64 @process_ffi_init_pool(ptr %ref), !dbg !432
  %call4 = call i64 @bool_to_i64(i64 %call3), !dbg !432
  %init_ok = alloca i64, align 8, !dbg !432
  store i64 %call4, ptr %init_ok, align 8, !dbg !432
    #dbg_declare(ptr %init_ok, !420, !DIExpression(), !435)
  %mgr5 = load i64, ptr %mgr, align 8, !dbg !436, !tbaa !5
  %ref6 = load ptr, ptr %mgr, align 8, !dbg !436, !tbaa !433
  %call7 = call i64 @process_ffi_worker_count(ptr %ref6), !dbg !436
  %workers = alloca i64, align 8, !dbg !436
  store i64 %call7, ptr %workers, align 8, !dbg !436
    #dbg_declare(ptr %workers, !421, !DIExpression(), !437)
  %mgr8 = load i64, ptr %mgr, align 8, !dbg !438, !tbaa !5
  %ref9 = load ptr, ptr %mgr, align 8, !dbg !438, !tbaa !433
  %call10 = call i64 @process_ffi_is_healthy(ptr %ref9), !dbg !438
  %call11 = call i64 @bool_to_i64(i64 %call10), !dbg !438
  %healthy = alloca i64, align 8, !dbg !438
  store i64 %call11, ptr %healthy, align 8, !dbg !438
    #dbg_declare(ptr %healthy, !422, !DIExpression(), !439)
  %mgr12 = load i64, ptr %mgr, align 8, !dbg !440, !tbaa !5
  %ref13 = load ptr, ptr %mgr, align 8, !dbg !440, !tbaa !433
  %call14 = call i64 @process_ffi_init_pool(ptr %ref13), !dbg !440
  %eq = icmp eq i64 %call14, 0, !dbg !440
  %eq.i64 = zext i1 %eq to i64, !dbg !440
  %call15 = call i64 @bool_to_i64(i64 %eq.i64), !dbg !440
  %double_init = alloca i64, align 8, !dbg !440
  store i64 %call15, ptr %double_init, align 8, !dbg !440
    #dbg_declare(ptr %double_init, !423, !DIExpression(), !441)
  %call16 = call i64 @worker_config_strict(i64 0, i64 12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !442
  %zero_cfg = alloca i64, align 8, !dbg !442
  store i64 %call16, ptr %zero_cfg, align 8, !dbg !442
    #dbg_declare(ptr %zero_cfg, !424, !DIExpression(), !443)
  %zero_mgr = alloca i64, align 8, !dbg !444
  %call17 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), i64 %call16), !dbg !444
  store i64 %call17, ptr %zero_mgr, align 8, !dbg !444, !tbaa !5
    #dbg_declare(ptr %zero_mgr, !425, !DIExpression(), !445)
  %zero_mgr18 = load i64, ptr %zero_mgr, align 8, !dbg !446, !tbaa !5
  %ref19 = load ptr, ptr %zero_mgr, align 8, !dbg !446, !tbaa !433
  %call20 = call i64 @process_ffi_init_pool(ptr %ref19), !dbg !446
  %call21 = call i64 @bool_to_i64(i64 %call20), !dbg !446
  %zero_init = alloca i64, align 8, !dbg !446
  store i64 %call21, ptr %zero_init, align 8, !dbg !446
    #dbg_declare(ptr %zero_init, !426, !DIExpression(), !447)
  %zero_mgr22 = load i64, ptr %zero_mgr, align 8, !dbg !448, !tbaa !5
  %ref23 = load ptr, ptr %zero_mgr, align 8, !dbg !448, !tbaa !433
  %call24 = call i64 @process_ffi_worker_count(ptr %ref23), !dbg !448
  %zero_workers = alloca i64, align 8, !dbg !448
  store i64 %call24, ptr %zero_workers, align 8, !dbg !448
    #dbg_declare(ptr %zero_workers, !427, !DIExpression(), !449)
  %istr = call i64 @__vela_i64_to_string(i64 %call4), !dbg !450
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), i64 %istr), !dbg !450
  %concat25 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !450
  %istr26 = call i64 @__vela_i64_to_string(i64 %call7), !dbg !450
  %concat27 = call i64 @__vela_string_concat(i64 %concat25, i64 %istr26), !dbg !450
  %concat28 = call i64 @__vela_string_concat(i64 %concat27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !450
  %istr29 = call i64 @__vela_i64_to_string(i64 %call11), !dbg !450
  %concat30 = call i64 @__vela_string_concat(i64 %concat28, i64 %istr29), !dbg !450
  %concat31 = call i64 @__vela_string_concat(i64 %concat30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !450
  %istr32 = call i64 @__vela_i64_to_string(i64 %call15), !dbg !450
  %concat33 = call i64 @__vela_string_concat(i64 %concat31, i64 %istr32), !dbg !450
  %concat34 = call i64 @__vela_string_concat(i64 %concat33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !450
  %istr35 = call i64 @__vela_i64_to_string(i64 %call21), !dbg !450
  %concat36 = call i64 @__vela_string_concat(i64 %concat34, i64 %istr35), !dbg !450
  %concat37 = call i64 @__vela_string_concat(i64 %concat36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !450
  %istr38 = call i64 @__vela_i64_to_string(i64 %call24), !dbg !450
  %concat39 = call i64 @__vela_string_concat(i64 %concat37, i64 %istr38), !dbg !450
  ret i64 %concat39, !dbg !450
}

define i64 @process_ffi_test_worker_transition_report() !dbg !451 {
entry:
  %mgr = alloca i64, align 8, !dbg !470
  %call = call i64 @worker_config_default(), !dbg !470
  %call1 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), i64 %call), !dbg !470
  store i64 %call1, ptr %mgr, align 8, !dbg !470, !tbaa !5
    #dbg_declare(ptr %mgr, !453, !DIExpression(), !471)
  %mgr2 = load i64, ptr %mgr, align 8, !dbg !470, !tbaa !5
  %ref = load ptr, ptr %mgr, align 8, !dbg !470, !tbaa !433
  %call3 = call i64 @process_ffi_init_pool(ptr %ref), !dbg !470
  %mgr4 = load i64, ptr %mgr, align 8, !dbg !472, !tbaa !5
  %ref5 = load ptr, ptr %mgr, align 8, !dbg !472, !tbaa !433
  %call6 = call i64 @process_ffi_find_idle_worker(ptr %ref5), !dbg !472
  %first_idle = alloca i64, align 8, !dbg !472
  store i64 %call6, ptr %first_idle, align 8, !dbg !472
    #dbg_declare(ptr %first_idle, !454, !DIExpression(), !473)
  %mgr7 = load i64, ptr %mgr, align 8, !dbg !474, !tbaa !5
  %ref8 = load ptr, ptr %mgr, align 8, !dbg !474, !tbaa !433
  %call9 = call i64 @process_ffi_mark_busy(ptr %ref8, i64 0), !dbg !474
  %call10 = call i64 @bool_to_i64(i64 %call9), !dbg !474
  %busy_ok = alloca i64, align 8, !dbg !474
  store i64 %call10, ptr %busy_ok, align 8, !dbg !474
    #dbg_declare(ptr %busy_ok, !455, !DIExpression(), !475)
  %mgr11 = load i64, ptr %mgr, align 8, !dbg !476, !tbaa !5
  %ref12 = load ptr, ptr %mgr, align 8, !dbg !476, !tbaa !433
  %call13 = call i64 @process_ffi_worker_state(ptr %ref12, i64 0), !dbg !476
  %call14 = call i64 @worker_state_name(i64 %call13), !dbg !476
  %busy_state = alloca i64, align 8, !dbg !476
  store i64 %call14, ptr %busy_state, align 8, !dbg !476
    #dbg_declare(ptr %busy_state, !456, !DIExpression(), !477)
  %mgr15 = load i64, ptr %mgr, align 8, !dbg !478, !tbaa !5
  %ref16 = load ptr, ptr %mgr, align 8, !dbg !478, !tbaa !433
  %call17 = call i64 @process_ffi_worker_call_count(ptr %ref16, i64 0), !dbg !478
  %busy_calls = alloca i64, align 8, !dbg !478
  store i64 %call17, ptr %busy_calls, align 8, !dbg !478
    #dbg_declare(ptr %busy_calls, !457, !DIExpression(), !479)
  %mgr18 = load i64, ptr %mgr, align 8, !dbg !480, !tbaa !5
  %ref19 = load ptr, ptr %mgr, align 8, !dbg !480, !tbaa !433
  %call20 = call i64 @process_ffi_mark_idle(ptr %ref19, i64 0), !dbg !480
  %call21 = call i64 @bool_to_i64(i64 %call20), !dbg !480
  %idle_ok = alloca i64, align 8, !dbg !480
  store i64 %call21, ptr %idle_ok, align 8, !dbg !480
    #dbg_declare(ptr %idle_ok, !458, !DIExpression(), !481)
  %mgr22 = load i64, ptr %mgr, align 8, !dbg !482, !tbaa !5
  %ref23 = load ptr, ptr %mgr, align 8, !dbg !482, !tbaa !433
  %call24 = call i64 @process_ffi_worker_state(ptr %ref23, i64 0), !dbg !482
  %call25 = call i64 @worker_state_name(i64 %call24), !dbg !482
  %idle_state = alloca i64, align 8, !dbg !482
  store i64 %call25, ptr %idle_state, align 8, !dbg !482
    #dbg_declare(ptr %idle_state, !459, !DIExpression(), !483)
  %mgr26 = load i64, ptr %mgr, align 8, !dbg !484, !tbaa !5
  %ref27 = load ptr, ptr %mgr, align 8, !dbg !484, !tbaa !433
  %call28 = call i64 @process_ffi_mark_busy(ptr %ref27, i64 0), !dbg !484
  %call29 = call i64 @bool_to_i64(i64 %call28), !dbg !484
  %busy_again = alloca i64, align 8, !dbg !484
  store i64 %call29, ptr %busy_again, align 8, !dbg !484
    #dbg_declare(ptr %busy_again, !460, !DIExpression(), !485)
  %mgr30 = load i64, ptr %mgr, align 8, !dbg !486, !tbaa !5
  %ref31 = load ptr, ptr %mgr, align 8, !dbg !486, !tbaa !433
  %call32 = call i64 @process_ffi_handle_crash(ptr %ref31, i64 0, i64 11), !dbg !486
  %crash = alloca i64, align 8, !dbg !486
  store i64 %call32, ptr %crash, align 8, !dbg !486
    #dbg_declare(ptr %crash, !461, !DIExpression(), !487)
  %s.ptr = inttoptr i64 %call32 to ptr, !dbg !488
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !488
  %error_kind = load i64, ptr %field, align 8, !dbg !488
  %call33 = call i64 @process_ffi_error_name(i64 %error_kind), !dbg !488
  %crash_kind = alloca i64, align 8, !dbg !488
  store i64 %call33, ptr %crash_kind, align 8, !dbg !488
    #dbg_declare(ptr %crash_kind, !462, !DIExpression(), !489)
  %s.ptr34 = inttoptr i64 %call32 to ptr, !dbg !490
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 2, !dbg !490
  %error_message = load i64, ptr %field35, align 8, !dbg !490
  %streq = call i64 @str_eq(i64 %error_message, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !490
  %call36 = call i64 @bool_to_i64(i64 %streq), !dbg !490
  %crash_msg = alloca i64, align 8, !dbg !490
  store i64 %call36, ptr %crash_msg, align 8, !dbg !490
    #dbg_declare(ptr %crash_msg, !463, !DIExpression(), !491)
  %mgr37 = load i64, ptr %mgr, align 8, !dbg !492, !tbaa !5
  %ref38 = load ptr, ptr %mgr, align 8, !dbg !492, !tbaa !433
  %call39 = call i64 @process_ffi_crash_count(ptr %ref38), !dbg !492
  %crash_count = alloca i64, align 8, !dbg !492
  store i64 %call39, ptr %crash_count, align 8, !dbg !492
    #dbg_declare(ptr %crash_count, !464, !DIExpression(), !493)
  %mgr40 = load i64, ptr %mgr, align 8, !dbg !494, !tbaa !5
  %ref41 = load ptr, ptr %mgr, align 8, !dbg !494, !tbaa !433
  %call42 = call i64 @process_ffi_worker_state(ptr %ref41, i64 0), !dbg !494
  %call43 = call i64 @worker_state_name(i64 %call42), !dbg !494
  %crash_state = alloca i64, align 8, !dbg !494
  store i64 %call43, ptr %crash_state, align 8, !dbg !494
    #dbg_declare(ptr %crash_state, !465, !DIExpression(), !495)
  %mgr44 = load i64, ptr %mgr, align 8, !dbg !496, !tbaa !5
  %ref45 = load ptr, ptr %mgr, align 8, !dbg !496, !tbaa !433
  %call46 = call i64 @process_ffi_restart_worker(ptr %ref45, i64 0), !dbg !496
  %call47 = call i64 @bool_to_i64(i64 %call46), !dbg !496
  %restart_ok = alloca i64, align 8, !dbg !496
  store i64 %call47, ptr %restart_ok, align 8, !dbg !496
    #dbg_declare(ptr %restart_ok, !466, !DIExpression(), !497)
  %mgr48 = load i64, ptr %mgr, align 8, !dbg !498, !tbaa !5
  %ref49 = load ptr, ptr %mgr, align 8, !dbg !498, !tbaa !433
  %call50 = call i64 @process_ffi_worker_state(ptr %ref49, i64 0), !dbg !498
  %call51 = call i64 @worker_state_name(i64 %call50), !dbg !498
  %restart_state = alloca i64, align 8, !dbg !498
  store i64 %call51, ptr %restart_state, align 8, !dbg !498
    #dbg_declare(ptr %restart_state, !467, !DIExpression(), !499)
  %mgr52 = load i64, ptr %mgr, align 8, !dbg !500, !tbaa !5
  %ref53 = load ptr, ptr %mgr, align 8, !dbg !500, !tbaa !433
  %call54 = call i64 @process_ffi_worker_restart_count(ptr %ref53, i64 0), !dbg !500
  %restart_count = alloca i64, align 8, !dbg !500
  store i64 %call54, ptr %restart_count, align 8, !dbg !500
    #dbg_declare(ptr %restart_count, !468, !DIExpression(), !501)
  %mgr55 = load i64, ptr %mgr, align 8, !dbg !502, !tbaa !5
  %ref56 = load ptr, ptr %mgr, align 8, !dbg !502, !tbaa !433
  %call57 = call i64 @process_ffi_worker_last_signal(ptr %ref56, i64 0), !dbg !502
  %last_signal = alloca i64, align 8, !dbg !502
  store i64 %call57, ptr %last_signal, align 8, !dbg !502
    #dbg_declare(ptr %last_signal, !469, !DIExpression(), !503)
  %istr = call i64 @__vela_i64_to_string(i64 %call6), !dbg !504
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), i64 %istr), !dbg !504
  %concat58 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !504
  %istr59 = call i64 @__vela_i64_to_string(i64 %call10), !dbg !504
  %concat60 = call i64 @__vela_string_concat(i64 %concat58, i64 %istr59), !dbg !504
  %concat61 = call i64 @__vela_string_concat(i64 %concat60, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !504
  %concat62 = call i64 @__vela_string_concat(i64 %concat61, i64 %call14), !dbg !504
  %concat63 = call i64 @__vela_string_concat(i64 %concat62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !504
  %istr64 = call i64 @__vela_i64_to_string(i64 %call17), !dbg !504
  %concat65 = call i64 @__vela_string_concat(i64 %concat63, i64 %istr64), !dbg !504
  %concat66 = call i64 @__vela_string_concat(i64 %concat65, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !504
  %istr67 = call i64 @__vela_i64_to_string(i64 %call21), !dbg !504
  %concat68 = call i64 @__vela_string_concat(i64 %concat66, i64 %istr67), !dbg !504
  %concat69 = call i64 @__vela_string_concat(i64 %concat68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !504
  %concat70 = call i64 @__vela_string_concat(i64 %concat69, i64 %call25), !dbg !504
  %concat71 = call i64 @__vela_string_concat(i64 %concat70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !504
  %istr72 = call i64 @__vela_i64_to_string(i64 %call29), !dbg !504
  %concat73 = call i64 @__vela_string_concat(i64 %concat71, i64 %istr72), !dbg !504
  %concat74 = call i64 @__vela_string_concat(i64 %concat73, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !504
  %concat75 = call i64 @__vela_string_concat(i64 %concat74, i64 %call33), !dbg !504
  %concat76 = call i64 @__vela_string_concat(i64 %concat75, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !504
  %istr77 = call i64 @__vela_i64_to_string(i64 %call36), !dbg !504
  %concat78 = call i64 @__vela_string_concat(i64 %concat76, i64 %istr77), !dbg !504
  %concat79 = call i64 @__vela_string_concat(i64 %concat78, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !504
  %istr80 = call i64 @__vela_i64_to_string(i64 %call39), !dbg !504
  %concat81 = call i64 @__vela_string_concat(i64 %concat79, i64 %istr80), !dbg !504
  %concat82 = call i64 @__vela_string_concat(i64 %concat81, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !504
  %concat83 = call i64 @__vela_string_concat(i64 %concat82, i64 %call43), !dbg !504
  %concat84 = call i64 @__vela_string_concat(i64 %concat83, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !504
  %istr85 = call i64 @__vela_i64_to_string(i64 %call47), !dbg !504
  %concat86 = call i64 @__vela_string_concat(i64 %concat84, i64 %istr85), !dbg !504
  %concat87 = call i64 @__vela_string_concat(i64 %concat86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !504
  %concat88 = call i64 @__vela_string_concat(i64 %concat87, i64 %call51), !dbg !504
  %concat89 = call i64 @__vela_string_concat(i64 %concat88, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !504
  %istr90 = call i64 @__vela_i64_to_string(i64 %call54), !dbg !504
  %concat91 = call i64 @__vela_string_concat(i64 %concat89, i64 %istr90), !dbg !504
  %concat92 = call i64 @__vela_string_concat(i64 %concat91, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !504
  %istr93 = call i64 @__vela_i64_to_string(i64 %call57), !dbg !504
  %concat94 = call i64 @__vela_string_concat(i64 %concat92, i64 %istr93), !dbg !504
  ret i64 %concat94, !dbg !504
}

declare i64 @process_ffi_crash_count(i64)

define i64 @process_ffi_test_find_idle_report() !dbg !505 {
entry:
  %mgr = alloca i64, align 8, !dbg !510
  %call = call i64 @worker_config_default(), !dbg !510
  %call1 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64), i64 %call), !dbg !510
  store i64 %call1, ptr %mgr, align 8, !dbg !510, !tbaa !5
    #dbg_declare(ptr %mgr, !507, !DIExpression(), !511)
  %mgr2 = load i64, ptr %mgr, align 8, !dbg !510, !tbaa !5
  %ref = load ptr, ptr %mgr, align 8, !dbg !510, !tbaa !433
  %call3 = call i64 @process_ffi_init_pool(ptr %ref), !dbg !510
  %mgr4 = load i64, ptr %mgr, align 8, !dbg !510, !tbaa !5
  %ref5 = load ptr, ptr %mgr, align 8, !dbg !510, !tbaa !433
  %call6 = call i64 @process_ffi_mark_busy(ptr %ref5, i64 0), !dbg !510
  %mgr7 = load i64, ptr %mgr, align 8, !dbg !512, !tbaa !5
  %ref8 = load ptr, ptr %mgr, align 8, !dbg !512, !tbaa !433
  %call9 = call i64 @process_ffi_find_idle_worker(ptr %ref8), !dbg !512
  %after_one_busy = alloca i64, align 8, !dbg !512
  store i64 %call9, ptr %after_one_busy, align 8, !dbg !512
    #dbg_declare(ptr %after_one_busy, !508, !DIExpression(), !513)
  %mgr10 = load i64, ptr %mgr, align 8, !dbg !512, !tbaa !5
  %ref11 = load ptr, ptr %mgr, align 8, !dbg !512, !tbaa !433
  %call12 = call i64 @process_ffi_mark_busy(ptr %ref11, i64 1), !dbg !512
  %mgr13 = load i64, ptr %mgr, align 8, !dbg !514, !tbaa !5
  %ref14 = load ptr, ptr %mgr, align 8, !dbg !514, !tbaa !433
  %call15 = call i64 @process_ffi_find_idle_worker(ptr %ref14), !dbg !514
  %all_busy = alloca i64, align 8, !dbg !514
  store i64 %call15, ptr %all_busy, align 8, !dbg !514
    #dbg_declare(ptr %all_busy, !509, !DIExpression(), !515)
  %istr = call i64 @__vela_i64_to_string(i64 %call9), !dbg !516
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64), i64 %istr), !dbg !516
  %concat16 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !516
  %istr17 = call i64 @__vela_i64_to_string(i64 %call15), !dbg !516
  %concat18 = call i64 @__vela_string_concat(i64 %concat16, i64 %istr17), !dbg !516
  ret i64 %concat18, !dbg !516
}

define i64 @process_ffi_test_dispatch_report() !dbg !517 {
entry:
  %pre_mgr = alloca i64, align 8, !dbg !536
  %call = call i64 @worker_config_default(), !dbg !536
  %call1 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64), i64 %call), !dbg !536
  store i64 %call1, ptr %pre_mgr, align 8, !dbg !536, !tbaa !5
    #dbg_declare(ptr %pre_mgr, !519, !DIExpression(), !537)
  %pre_mgr2 = load i64, ptr %pre_mgr, align 8, !dbg !538, !tbaa !5
  %ref = load ptr, ptr %pre_mgr, align 8, !dbg !538, !tbaa !433
  %call3 = call i64 @process_ffi_dispatch0(ptr %ref, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !538
  %pre = alloca i64, align 8, !dbg !538
  store i64 %call3, ptr %pre, align 8, !dbg !538
    #dbg_declare(ptr %pre, !520, !DIExpression(), !539)
  %s.ptr = inttoptr i64 %call3 to ptr, !dbg !540
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !540
  %error_kind = load i64, ptr %field, align 8, !dbg !540
  %call4 = call i64 @process_ffi_error_name(i64 %error_kind), !dbg !540
  %pre_kind = alloca i64, align 8, !dbg !540
  store i64 %call4, ptr %pre_kind, align 8, !dbg !540
    #dbg_declare(ptr %pre_kind, !521, !DIExpression(), !541)
  %s.ptr5 = inttoptr i64 %call3 to ptr, !dbg !542
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !542
  %error_message = load i64, ptr %field6, align 8, !dbg !542
  %streq = call i64 @str_eq(i64 %error_message, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !542
  %call7 = call i64 @bool_to_i64(i64 %streq), !dbg !542
  %pre_msg = alloca i64, align 8, !dbg !542
  store i64 %call7, ptr %pre_msg, align 8, !dbg !542
    #dbg_declare(ptr %pre_msg, !522, !DIExpression(), !543)
  %mgr = alloca i64, align 8, !dbg !544
  %call8 = call i64 @worker_config_default(), !dbg !544
  %call9 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), i64 %call8), !dbg !544
  store i64 %call9, ptr %mgr, align 8, !dbg !544, !tbaa !5
    #dbg_declare(ptr %mgr, !523, !DIExpression(), !545)
  %mgr10 = load i64, ptr %mgr, align 8, !dbg !544, !tbaa !5
  %ref11 = load ptr, ptr %mgr, align 8, !dbg !544, !tbaa !433
  %call12 = call i64 @process_ffi_init_pool(ptr %ref11), !dbg !544
  %mgr13 = load i64, ptr %mgr, align 8, !dbg !546, !tbaa !5
  %ref14 = load ptr, ptr %mgr, align 8, !dbg !546, !tbaa !433
  %call15 = call i64 @process_ffi_dispatch0(ptr %ref14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !546
  %d1 = alloca i64, align 8, !dbg !546
  store i64 %call15, ptr %d1, align 8, !dbg !546
    #dbg_declare(ptr %d1, !524, !DIExpression(), !547)
  %s.ptr16 = inttoptr i64 %call15 to ptr, !dbg !548
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 0, !dbg !548
  %success = load i64, ptr %field17, align 8, !dbg !548
  %call18 = call i64 @bool_to_i64(i64 %success), !dbg !548
  %d1_ok = alloca i64, align 8, !dbg !548
  store i64 %call18, ptr %d1_ok, align 8, !dbg !548
    #dbg_declare(ptr %d1_ok, !525, !DIExpression(), !549)
  %s.ptr19 = inttoptr i64 %call15 to ptr, !dbg !550
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 3, !dbg !550
  %worker_id = load i64, ptr %field20, align 8, !dbg !550
  %d1_worker = alloca i64, align 8, !dbg !550
  store i64 %worker_id, ptr %d1_worker, align 8, !dbg !550
    #dbg_declare(ptr %d1_worker, !526, !DIExpression(), !551)
  %mgr21 = load i64, ptr %mgr, align 8, !dbg !552, !tbaa !5
  %ref22 = load ptr, ptr %mgr, align 8, !dbg !552, !tbaa !433
  %call23 = call i64 @process_ffi_active_count(ptr %ref22), !dbg !552
  %a1 = alloca i64, align 8, !dbg !552
  store i64 %call23, ptr %a1, align 8, !dbg !552
    #dbg_declare(ptr %a1, !527, !DIExpression(), !553)
  %mgr24 = load i64, ptr %mgr, align 8, !dbg !554, !tbaa !5
  %ref25 = load ptr, ptr %mgr, align 8, !dbg !554, !tbaa !433
  %call26 = call i64 @process_ffi_dispatch0(ptr %ref25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !554
  %d2 = alloca i64, align 8, !dbg !554
  store i64 %call26, ptr %d2, align 8, !dbg !554
    #dbg_declare(ptr %d2, !528, !DIExpression(), !555)
  %s.ptr27 = inttoptr i64 %call26 to ptr, !dbg !556
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 0, !dbg !556
  %success29 = load i64, ptr %field28, align 8, !dbg !556
  %call30 = call i64 @bool_to_i64(i64 %success29), !dbg !556
  %d2_ok = alloca i64, align 8, !dbg !556
  store i64 %call30, ptr %d2_ok, align 8, !dbg !556
    #dbg_declare(ptr %d2_ok, !529, !DIExpression(), !557)
  %s.ptr31 = inttoptr i64 %call26 to ptr, !dbg !558
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 3, !dbg !558
  %worker_id33 = load i64, ptr %field32, align 8, !dbg !558
  %d2_worker = alloca i64, align 8, !dbg !558
  store i64 %worker_id33, ptr %d2_worker, align 8, !dbg !558
    #dbg_declare(ptr %d2_worker, !530, !DIExpression(), !559)
  %mgr34 = load i64, ptr %mgr, align 8, !dbg !560, !tbaa !5
  %ref35 = load ptr, ptr %mgr, align 8, !dbg !560, !tbaa !433
  %call36 = call i64 @process_ffi_active_count(ptr %ref35), !dbg !560
  %a2 = alloca i64, align 8, !dbg !560
  store i64 %call36, ptr %a2, align 8, !dbg !560
    #dbg_declare(ptr %a2, !531, !DIExpression(), !561)
  %mgr37 = load i64, ptr %mgr, align 8, !dbg !562, !tbaa !5
  %ref38 = load ptr, ptr %mgr, align 8, !dbg !562, !tbaa !433
  %call39 = call i64 @process_ffi_dispatch0(ptr %ref38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !562
  %d3 = alloca i64, align 8, !dbg !562
  store i64 %call39, ptr %d3, align 8, !dbg !562
    #dbg_declare(ptr %d3, !532, !DIExpression(), !563)
  %s.ptr40 = inttoptr i64 %call39 to ptr, !dbg !564
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 1, !dbg !564
  %error_kind42 = load i64, ptr %field41, align 8, !dbg !564
  %call43 = call i64 @process_ffi_error_name(i64 %error_kind42), !dbg !564
  %d3_kind = alloca i64, align 8, !dbg !564
  store i64 %call43, ptr %d3_kind, align 8, !dbg !564
    #dbg_declare(ptr %d3_kind, !533, !DIExpression(), !565)
  %s.ptr44 = inttoptr i64 %call39 to ptr, !dbg !566
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 2, !dbg !566
  %error_message46 = load i64, ptr %field45, align 8, !dbg !566
  %streq47 = call i64 @str_eq(i64 %error_message46, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !566
  %call48 = call i64 @bool_to_i64(i64 %streq47), !dbg !566
  %d3_msg = alloca i64, align 8, !dbg !566
  store i64 %call48, ptr %d3_msg, align 8, !dbg !566
    #dbg_declare(ptr %d3_msg, !534, !DIExpression(), !567)
  %mgr49 = load i64, ptr %mgr, align 8, !dbg !568, !tbaa !5
  %ref50 = load ptr, ptr %mgr, align 8, !dbg !568, !tbaa !433
  %call51 = call i64 @process_ffi_total_calls(ptr %ref50), !dbg !568
  %calls = alloca i64, align 8, !dbg !568
  store i64 %call51, ptr %calls, align 8, !dbg !568
    #dbg_declare(ptr %calls, !535, !DIExpression(), !569)
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64), i64 %call4), !dbg !570
  %concat52 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !570
  %istr = call i64 @__vela_i64_to_string(i64 %call7), !dbg !570
  %concat53 = call i64 @__vela_string_concat(i64 %concat52, i64 %istr), !dbg !570
  %concat54 = call i64 @__vela_string_concat(i64 %concat53, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !570
  %istr55 = call i64 @__vela_i64_to_string(i64 %call18), !dbg !570
  %concat56 = call i64 @__vela_string_concat(i64 %concat54, i64 %istr55), !dbg !570
  %concat57 = call i64 @__vela_string_concat(i64 %concat56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !570
  %istr58 = call i64 @__vela_i64_to_string(i64 %worker_id), !dbg !570
  %concat59 = call i64 @__vela_string_concat(i64 %concat57, i64 %istr58), !dbg !570
  %concat60 = call i64 @__vela_string_concat(i64 %concat59, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !570
  %istr61 = call i64 @__vela_i64_to_string(i64 %call23), !dbg !570
  %concat62 = call i64 @__vela_string_concat(i64 %concat60, i64 %istr61), !dbg !570
  %concat63 = call i64 @__vela_string_concat(i64 %concat62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !570
  %istr64 = call i64 @__vela_i64_to_string(i64 %call30), !dbg !570
  %concat65 = call i64 @__vela_string_concat(i64 %concat63, i64 %istr64), !dbg !570
  %concat66 = call i64 @__vela_string_concat(i64 %concat65, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !570
  %istr67 = call i64 @__vela_i64_to_string(i64 %worker_id33), !dbg !570
  %concat68 = call i64 @__vela_string_concat(i64 %concat66, i64 %istr67), !dbg !570
  %concat69 = call i64 @__vela_string_concat(i64 %concat68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !570
  %istr70 = call i64 @__vela_i64_to_string(i64 %call36), !dbg !570
  %concat71 = call i64 @__vela_string_concat(i64 %concat69, i64 %istr70), !dbg !570
  %concat72 = call i64 @__vela_string_concat(i64 %concat71, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !570
  %concat73 = call i64 @__vela_string_concat(i64 %concat72, i64 %call43), !dbg !570
  %concat74 = call i64 @__vela_string_concat(i64 %concat73, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !570
  %istr75 = call i64 @__vela_i64_to_string(i64 %call48), !dbg !570
  %concat76 = call i64 @__vela_string_concat(i64 %concat74, i64 %istr75), !dbg !570
  %concat77 = call i64 @__vela_string_concat(i64 %concat76, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !570
  %istr78 = call i64 @__vela_i64_to_string(i64 %call51), !dbg !570
  %concat79 = call i64 @__vela_string_concat(i64 %concat77, i64 %istr78), !dbg !570
  ret i64 %concat79, !dbg !570
}

declare i64 @process_ffi_total_calls(i64)

define i64 @process_ffi_test_crash_limit_report() !dbg !571 {
entry:
  %mgr = alloca i64, align 8, !dbg !579
  %call = call i64 @worker_config_default(), !dbg !579
  %call1 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64), i64 %call), !dbg !579
  store i64 %call1, ptr %mgr, align 8, !dbg !579, !tbaa !5
    #dbg_declare(ptr %mgr, !573, !DIExpression(), !580)
  %mgr2 = load i64, ptr %mgr, align 8, !dbg !579, !tbaa !5
  %ref = load ptr, ptr %mgr, align 8, !dbg !579, !tbaa !433
  %call3 = call i64 @process_ffi_init_pool(ptr %ref), !dbg !579
  %mgr4 = load i64, ptr %mgr, align 8, !dbg !579, !tbaa !5
  %ref5 = load ptr, ptr %mgr, align 8, !dbg !579, !tbaa !433
  %call6 = call i64 @process_ffi_mark_busy(ptr %ref5, i64 0), !dbg !579
  %mgr7 = load i64, ptr %mgr, align 8, !dbg !579, !tbaa !5
  %ref8 = load ptr, ptr %mgr, align 8, !dbg !579, !tbaa !433
  %call9 = call i64 @process_ffi_handle_crash(ptr %ref8, i64 0, i64 9), !dbg !579
  %mgr10 = load i64, ptr %mgr, align 8, !dbg !579, !tbaa !5
  %ref11 = load ptr, ptr %mgr, align 8, !dbg !579, !tbaa !433
  %call12 = call i64 @process_ffi_restart_worker(ptr %ref11, i64 0), !dbg !579
  %mgr13 = load i64, ptr %mgr, align 8, !dbg !579, !tbaa !5
  %ref14 = load ptr, ptr %mgr, align 8, !dbg !579, !tbaa !433
  %call15 = call i64 @process_ffi_mark_busy(ptr %ref14, i64 0), !dbg !579
  %mgr16 = load i64, ptr %mgr, align 8, !dbg !579, !tbaa !5
  %ref17 = load ptr, ptr %mgr, align 8, !dbg !579, !tbaa !433
  %call18 = call i64 @process_ffi_handle_crash(ptr %ref17, i64 0, i64 9), !dbg !579
  %mgr19 = load i64, ptr %mgr, align 8, !dbg !579, !tbaa !5
  %ref20 = load ptr, ptr %mgr, align 8, !dbg !579, !tbaa !433
  %call21 = call i64 @process_ffi_restart_worker(ptr %ref20, i64 0), !dbg !579
  %mgr22 = load i64, ptr %mgr, align 8, !dbg !579, !tbaa !5
  %ref23 = load ptr, ptr %mgr, align 8, !dbg !579, !tbaa !433
  %call24 = call i64 @process_ffi_mark_busy(ptr %ref23, i64 0), !dbg !579
  %mgr25 = load i64, ptr %mgr, align 8, !dbg !579, !tbaa !5
  %ref26 = load ptr, ptr %mgr, align 8, !dbg !579, !tbaa !433
  %call27 = call i64 @process_ffi_handle_crash(ptr %ref26, i64 0, i64 9), !dbg !579
  %mgr28 = load i64, ptr %mgr, align 8, !dbg !579, !tbaa !5
  %ref29 = load ptr, ptr %mgr, align 8, !dbg !579, !tbaa !433
  %call30 = call i64 @process_ffi_restart_worker(ptr %ref29, i64 0), !dbg !579
  %mgr31 = load i64, ptr %mgr, align 8, !dbg !579, !tbaa !5
  %ref32 = load ptr, ptr %mgr, align 8, !dbg !579, !tbaa !433
  %call33 = call i64 @process_ffi_mark_busy(ptr %ref32, i64 0), !dbg !579
  %mgr34 = load i64, ptr %mgr, align 8, !dbg !581, !tbaa !5
  %ref35 = load ptr, ptr %mgr, align 8, !dbg !581, !tbaa !433
  %call36 = call i64 @process_ffi_handle_crash(ptr %ref35, i64 0, i64 9), !dbg !581
  %limit = alloca i64, align 8, !dbg !581
  store i64 %call36, ptr %limit, align 8, !dbg !581
    #dbg_declare(ptr %limit, !574, !DIExpression(), !582)
  %s.ptr = inttoptr i64 %call36 to ptr, !dbg !583
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !583
  %error_kind = load i64, ptr %field, align 8, !dbg !583
  %call37 = call i64 @process_ffi_error_name(i64 %error_kind), !dbg !583
  %kind = alloca i64, align 8, !dbg !583
  store i64 %call37, ptr %kind, align 8, !dbg !583
    #dbg_declare(ptr %kind, !575, !DIExpression(), !584)
  %mgr38 = load i64, ptr %mgr, align 8, !dbg !585, !tbaa !5
  %ref39 = load ptr, ptr %mgr, align 8, !dbg !585, !tbaa !433
  %call40 = call i64 @process_ffi_crash_count(ptr %ref39), !dbg !585
  %count = alloca i64, align 8, !dbg !585
  store i64 %call40, ptr %count, align 8, !dbg !585
    #dbg_declare(ptr %count, !576, !DIExpression(), !586)
  %mgr41 = load i64, ptr %mgr, align 8, !dbg !587, !tbaa !5
  %ref42 = load ptr, ptr %mgr, align 8, !dbg !587, !tbaa !433
  %call43 = call i64 @process_ffi_worker_state(ptr %ref42, i64 0), !dbg !587
  %call44 = call i64 @worker_state_name(i64 %call43), !dbg !587
  %state = alloca i64, align 8, !dbg !587
  store i64 %call44, ptr %state, align 8, !dbg !587
    #dbg_declare(ptr %state, !577, !DIExpression(), !588)
  %mgr45 = load i64, ptr %mgr, align 8, !dbg !589, !tbaa !5
  %ref46 = load ptr, ptr %mgr, align 8, !dbg !589, !tbaa !433
  %call47 = call i64 @process_ffi_worker_restart_count(ptr %ref46, i64 0), !dbg !589
  %restarts = alloca i64, align 8, !dbg !589
  store i64 %call47, ptr %restarts, align 8, !dbg !589
    #dbg_declare(ptr %restarts, !578, !DIExpression(), !590)
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64), i64 %call37), !dbg !591
  %concat48 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !591
  %istr = call i64 @__vela_i64_to_string(i64 %call40), !dbg !591
  %concat49 = call i64 @__vela_string_concat(i64 %concat48, i64 %istr), !dbg !591
  %concat50 = call i64 @__vela_string_concat(i64 %concat49, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !591
  %concat51 = call i64 @__vela_string_concat(i64 %concat50, i64 %call44), !dbg !591
  %concat52 = call i64 @__vela_string_concat(i64 %concat51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !591
  %istr53 = call i64 @__vela_i64_to_string(i64 %call47), !dbg !591
  %concat54 = call i64 @__vela_string_concat(i64 %concat52, i64 %istr53), !dbg !591
  ret i64 %concat54, !dbg !591
}

define i64 @process_ffi_test_timeout_report() !dbg !592 {
entry:
  %mgr = alloca i64, align 8, !dbg !604
  %call = call i64 @worker_config_default(), !dbg !604
  %call1 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64), i64 %call), !dbg !604
  store i64 %call1, ptr %mgr, align 8, !dbg !604, !tbaa !5
    #dbg_declare(ptr %mgr, !594, !DIExpression(), !605)
  %mgr2 = load i64, ptr %mgr, align 8, !dbg !604, !tbaa !5
  %ref = load ptr, ptr %mgr, align 8, !dbg !604, !tbaa !433
  %call3 = call i64 @process_ffi_init_pool(ptr %ref), !dbg !604
  %mgr4 = load i64, ptr %mgr, align 8, !dbg !604, !tbaa !5
  %ref5 = load ptr, ptr %mgr, align 8, !dbg !604, !tbaa !433
  %call6 = call i64 @process_ffi_mark_busy(ptr %ref5, i64 0), !dbg !604
  %mgr7 = load i64, ptr %mgr, align 8, !dbg !606, !tbaa !5
  %ref8 = load ptr, ptr %mgr, align 8, !dbg !606, !tbaa !433
  %call9 = call i64 @process_ffi_handle_timeout(ptr %ref8, i64 0), !dbg !606
  %first = alloca i64, align 8, !dbg !606
  store i64 %call9, ptr %first, align 8, !dbg !606
    #dbg_declare(ptr %first, !595, !DIExpression(), !607)
  %s.ptr = inttoptr i64 %call9 to ptr, !dbg !608
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !608
  %error_kind = load i64, ptr %field, align 8, !dbg !608
  %call10 = call i64 @process_ffi_error_name(i64 %error_kind), !dbg !608
  %kind1 = alloca i64, align 8, !dbg !608
  store i64 %call10, ptr %kind1, align 8, !dbg !608
    #dbg_declare(ptr %kind1, !596, !DIExpression(), !609)
  %mgr11 = load i64, ptr %mgr, align 8, !dbg !610, !tbaa !5
  %ref12 = load ptr, ptr %mgr, align 8, !dbg !610, !tbaa !433
  %call13 = call i64 @process_ffi_worker_state(ptr %ref12, i64 0), !dbg !610
  %call14 = call i64 @worker_state_name(i64 %call13), !dbg !610
  %state1 = alloca i64, align 8, !dbg !610
  store i64 %call14, ptr %state1, align 8, !dbg !610
    #dbg_declare(ptr %state1, !597, !DIExpression(), !611)
  %mgr15 = load i64, ptr %mgr, align 8, !dbg !612, !tbaa !5
  %ref16 = load ptr, ptr %mgr, align 8, !dbg !612, !tbaa !433
  %call17 = call i64 @process_ffi_timeout_count(ptr %ref16), !dbg !612
  %count1 = alloca i64, align 8, !dbg !612
  store i64 %call17, ptr %count1, align 8, !dbg !612
    #dbg_declare(ptr %count1, !598, !DIExpression(), !613)
  %mgr18 = load i64, ptr %mgr, align 8, !dbg !614, !tbaa !5
  %ref19 = load ptr, ptr %mgr, align 8, !dbg !614, !tbaa !433
  %call20 = call i64 @process_ffi_restart_worker(ptr %ref19, i64 0), !dbg !614
  %call21 = call i64 @bool_to_i64(i64 %call20), !dbg !614
  %restart = alloca i64, align 8, !dbg !614
  store i64 %call21, ptr %restart, align 8, !dbg !614
    #dbg_declare(ptr %restart, !599, !DIExpression(), !615)
  %mgr22 = load i64, ptr %mgr, align 8, !dbg !614, !tbaa !5
  %ref23 = load ptr, ptr %mgr, align 8, !dbg !614, !tbaa !433
  %call24 = call i64 @process_ffi_mark_busy(ptr %ref23, i64 0), !dbg !614
  %mgr25 = load i64, ptr %mgr, align 8, !dbg !614, !tbaa !5
  %ref26 = load ptr, ptr %mgr, align 8, !dbg !614, !tbaa !433
  %call27 = call i64 @process_ffi_handle_timeout(ptr %ref26, i64 0), !dbg !614
  %mgr28 = load i64, ptr %mgr, align 8, !dbg !614, !tbaa !5
  %ref29 = load ptr, ptr %mgr, align 8, !dbg !614, !tbaa !433
  %call30 = call i64 @process_ffi_restart_worker(ptr %ref29, i64 0), !dbg !614
  %mgr31 = load i64, ptr %mgr, align 8, !dbg !614, !tbaa !5
  %ref32 = load ptr, ptr %mgr, align 8, !dbg !614, !tbaa !433
  %call33 = call i64 @process_ffi_mark_busy(ptr %ref32, i64 0), !dbg !614
  %mgr34 = load i64, ptr %mgr, align 8, !dbg !614, !tbaa !5
  %ref35 = load ptr, ptr %mgr, align 8, !dbg !614, !tbaa !433
  %call36 = call i64 @process_ffi_handle_timeout(ptr %ref35, i64 0), !dbg !614
  %mgr37 = load i64, ptr %mgr, align 8, !dbg !614, !tbaa !5
  %ref38 = load ptr, ptr %mgr, align 8, !dbg !614, !tbaa !433
  %call39 = call i64 @process_ffi_restart_worker(ptr %ref38, i64 0), !dbg !614
  %mgr40 = load i64, ptr %mgr, align 8, !dbg !614, !tbaa !5
  %ref41 = load ptr, ptr %mgr, align 8, !dbg !614, !tbaa !433
  %call42 = call i64 @process_ffi_mark_busy(ptr %ref41, i64 0), !dbg !614
  %mgr43 = load i64, ptr %mgr, align 8, !dbg !616, !tbaa !5
  %ref44 = load ptr, ptr %mgr, align 8, !dbg !616, !tbaa !433
  %call45 = call i64 @process_ffi_handle_timeout(ptr %ref44, i64 0), !dbg !616
  %limit = alloca i64, align 8, !dbg !616
  store i64 %call45, ptr %limit, align 8, !dbg !616
    #dbg_declare(ptr %limit, !600, !DIExpression(), !617)
  %s.ptr46 = inttoptr i64 %call45 to ptr, !dbg !618
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 1, !dbg !618
  %error_kind48 = load i64, ptr %field47, align 8, !dbg !618
  %call49 = call i64 @process_ffi_error_name(i64 %error_kind48), !dbg !618
  %limit_kind = alloca i64, align 8, !dbg !618
  store i64 %call49, ptr %limit_kind, align 8, !dbg !618
    #dbg_declare(ptr %limit_kind, !601, !DIExpression(), !619)
  %mgr50 = load i64, ptr %mgr, align 8, !dbg !620, !tbaa !5
  %ref51 = load ptr, ptr %mgr, align 8, !dbg !620, !tbaa !433
  %call52 = call i64 @process_ffi_timeout_count(ptr %ref51), !dbg !620
  %limit_count = alloca i64, align 8, !dbg !620
  store i64 %call52, ptr %limit_count, align 8, !dbg !620
    #dbg_declare(ptr %limit_count, !602, !DIExpression(), !621)
  %mgr53 = load i64, ptr %mgr, align 8, !dbg !622, !tbaa !5
  %ref54 = load ptr, ptr %mgr, align 8, !dbg !622, !tbaa !433
  %call55 = call i64 @process_ffi_worker_state(ptr %ref54, i64 0), !dbg !622
  %call56 = call i64 @worker_state_name(i64 %call55), !dbg !622
  %limit_state = alloca i64, align 8, !dbg !622
  store i64 %call56, ptr %limit_state, align 8, !dbg !622
    #dbg_declare(ptr %limit_state, !603, !DIExpression(), !623)
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64), i64 %call10), !dbg !624
  %concat57 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !624
  %concat58 = call i64 @__vela_string_concat(i64 %concat57, i64 %call14), !dbg !624
  %concat59 = call i64 @__vela_string_concat(i64 %concat58, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !624
  %istr = call i64 @__vela_i64_to_string(i64 %call17), !dbg !624
  %concat60 = call i64 @__vela_string_concat(i64 %concat59, i64 %istr), !dbg !624
  %concat61 = call i64 @__vela_string_concat(i64 %concat60, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !624
  %istr62 = call i64 @__vela_i64_to_string(i64 %call21), !dbg !624
  %concat63 = call i64 @__vela_string_concat(i64 %concat61, i64 %istr62), !dbg !624
  %concat64 = call i64 @__vela_string_concat(i64 %concat63, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !624
  %concat65 = call i64 @__vela_string_concat(i64 %concat64, i64 %call49), !dbg !624
  %concat66 = call i64 @__vela_string_concat(i64 %concat65, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64)), !dbg !624
  %istr67 = call i64 @__vela_i64_to_string(i64 %call52), !dbg !624
  %concat68 = call i64 @__vela_string_concat(i64 %concat66, i64 %istr67), !dbg !624
  %concat69 = call i64 @__vela_string_concat(i64 %concat68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64)), !dbg !624
  %concat70 = call i64 @__vela_string_concat(i64 %concat69, i64 %call56), !dbg !624
  ret i64 %concat70, !dbg !624
}

declare i64 @process_ffi_timeout_count(i64)

define i64 @process_ffi_test_health_report() !dbg !625 {
entry:
  %mgr = alloca i64, align 8, !dbg !631
  %call = call i64 @worker_config_default(), !dbg !631
  %call1 = call i64 @process_ffi_manager_new(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64), i64 %call), !dbg !631
  store i64 %call1, ptr %mgr, align 8, !dbg !631, !tbaa !5
    #dbg_declare(ptr %mgr, !627, !DIExpression(), !632)
  %mgr2 = load i64, ptr %mgr, align 8, !dbg !631, !tbaa !5
  %ref = load ptr, ptr %mgr, align 8, !dbg !631, !tbaa !433
  %call3 = call i64 @process_ffi_init_pool(ptr %ref), !dbg !631
  %mgr4 = load i64, ptr %mgr, align 8, !dbg !633, !tbaa !5
  %ref5 = load ptr, ptr %mgr, align 8, !dbg !633, !tbaa !433
  %call6 = call i64 @process_ffi_is_healthy(ptr %ref5), !dbg !633
  %call7 = call i64 @bool_to_i64(i64 %call6), !dbg !633
  %initial = alloca i64, align 8, !dbg !633
  store i64 %call7, ptr %initial, align 8, !dbg !633
    #dbg_declare(ptr %initial, !628, !DIExpression(), !634)
  %mgr8 = load i64, ptr %mgr, align 8, !dbg !633, !tbaa !5
  %ref9 = load ptr, ptr %mgr, align 8, !dbg !633, !tbaa !433
  %call10 = call i64 @process_ffi_mark_busy(ptr %ref9, i64 0), !dbg !633
  %mgr11 = load i64, ptr %mgr, align 8, !dbg !633, !tbaa !5
  %ref12 = load ptr, ptr %mgr, align 8, !dbg !633, !tbaa !433
  %call13 = call i64 @process_ffi_mark_busy(ptr %ref12, i64 1), !dbg !633
  %mgr14 = load i64, ptr %mgr, align 8, !dbg !635, !tbaa !5
  %ref15 = load ptr, ptr %mgr, align 8, !dbg !635, !tbaa !433
  %call16 = call i64 @process_ffi_is_healthy(ptr %ref15), !dbg !635
  %call17 = call i64 @bool_to_i64(i64 %call16), !dbg !635
  %all_busy = alloca i64, align 8, !dbg !635
  store i64 %call17, ptr %all_busy, align 8, !dbg !635
    #dbg_declare(ptr %all_busy, !629, !DIExpression(), !636)
  %mgr18 = load i64, ptr %mgr, align 8, !dbg !635, !tbaa !5
  %ref19 = load ptr, ptr %mgr, align 8, !dbg !635, !tbaa !433
  %call20 = call i64 @process_ffi_mark_idle(ptr %ref19, i64 1), !dbg !635
  %mgr21 = load i64, ptr %mgr, align 8, !dbg !637, !tbaa !5
  %ref22 = load ptr, ptr %mgr, align 8, !dbg !637, !tbaa !433
  %call23 = call i64 @process_ffi_is_healthy(ptr %ref22), !dbg !637
  %call24 = call i64 @bool_to_i64(i64 %call23), !dbg !637
  %one_idle = alloca i64, align 8, !dbg !637
  store i64 %call24, ptr %one_idle, align 8, !dbg !637
    #dbg_declare(ptr %one_idle, !630, !DIExpression(), !638)
  %istr = call i64 @__vela_i64_to_string(i64 %call7), !dbg !639
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64), i64 %istr), !dbg !639
  %concat25 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64)), !dbg !639
  %istr26 = call i64 @__vela_i64_to_string(i64 %call17), !dbg !639
  %concat27 = call i64 @__vela_string_concat(i64 %concat25, i64 %istr26), !dbg !639
  %concat28 = call i64 @__vela_string_concat(i64 %concat27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64)), !dbg !639
  %istr29 = call i64 @__vela_i64_to_string(i64 %call24), !dbg !639
  %concat30 = call i64 @__vela_string_concat(i64 %concat28, i64 %istr29), !dbg !639
  ret i64 %concat30, !dbg !639
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/security/process_ffi.vl", directory: ".")
!2 = distinct !DISubprogram(name: "transport_kind_name", linkageName: "transport_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 103, column: 33, scope: !2)
!10 = !DILocation(line: 102, column: 41, scope: !2)
!11 = distinct !DISubprogram(name: "worker_state_name", linkageName: "worker_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!12 = !DILocation(line: 112, column: 37, scope: !11)
!13 = !DILocation(line: 108, column: 31, scope: !11)
!14 = !DILocation(line: 109, column: 31, scope: !11)
!15 = !DILocation(line: 110, column: 34, scope: !11)
!16 = !DILocation(line: 111, column: 37, scope: !11)
!17 = distinct !DISubprogram(name: "process_ffi_error_name", linkageName: "process_ffi_error_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!18 = !DILocation(line: 124, column: 44, scope: !17)
!19 = !DILocation(line: 117, column: 35, scope: !17)
!20 = !DILocation(line: 118, column: 42, scope: !17)
!21 = !DILocation(line: 119, column: 38, scope: !17)
!22 = !DILocation(line: 120, column: 41, scope: !17)
!23 = !DILocation(line: 121, column: 48, scope: !17)
!24 = !DILocation(line: 122, column: 44, scope: !17)
!25 = !DILocation(line: 123, column: 50, scope: !17)
!26 = distinct !DISubprogram(name: "worker_state_code", linkageName: "worker_state_code", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = !DILocation(line: 133, column: 37, scope: !26)
!28 = !DILocation(line: 129, column: 31, scope: !26)
!29 = !DILocation(line: 130, column: 31, scope: !26)
!30 = !DILocation(line: 131, column: 34, scope: !26)
!31 = !DILocation(line: 132, column: 37, scope: !26)
!32 = distinct !DISubprogram(name: "worker_state_from_code", linkageName: "worker_state_from_code", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = !DILocation(line: 137, column: 20, scope: !32)
!34 = !DILocation(line: 138, column: 20, scope: !32)
!35 = !DILocation(line: 139, column: 20, scope: !32)
!36 = !DILocation(line: 140, column: 20, scope: !32)
!37 = !DILocation(line: 141, column: 5, scope: !32)
!38 = distinct !DISubprogram(name: "worker_config_default", linkageName: "worker_config_default", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = !DILocation(line: 144, column: 5, scope: !38)
!40 = distinct !DISubprogram(name: "worker_config_strict", linkageName: "worker_config_strict", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 153, column: 5, scope: !40)
!42 = distinct !DISubprogram(name: "worker_config_transport", linkageName: "worker_config_transport", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 161, column: 68, scope: !42)
!44 = distinct !DISubprogram(name: "worker_config_profile_name", linkageName: "worker_config_profile_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 162, column: 64, scope: !44)
!46 = distinct !DISubprogram(name: "worker_config_worker_binary_path", linkageName: "worker_config_worker_binary_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 163, column: 70, scope: !46)
!48 = distinct !DISubprogram(name: "worker_process_new", linkageName: "worker_process_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = !DILocation(line: 165, column: 5, scope: !48)
!50 = distinct !DISubprogram(name: "worker_process_state", linkageName: "worker_process_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = !DILocation(line: 167, column: 62, scope: !50)
!52 = distinct !DISubprogram(name: "ipc_buffer_new", linkageName: "ipc_buffer_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 169, column: 5, scope: !52)
!54 = distinct !DISubprogram(name: "marshal_descriptor_new", linkageName: "marshal_descriptor_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!55 = !DILocation(line: 174, column: 5, scope: !54)
!56 = distinct !DISubprogram(name: "marshal_descriptor_func_name", linkageName: "marshal_descriptor_func_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!57 = !DILocation(line: 179, column: 72, scope: !56)
!58 = distinct !DISubprogram(name: "process_ffi_manager_new", linkageName: "process_ffi_manager_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!59 = !DILocation(line: 181, column: 5, scope: !58)
!60 = distinct !DISubprogram(name: "process_ffi_set_spawner", linkageName: "process_ffi_set_spawner", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !61)
!61 = !{!62, !64}
!62 = !DILocalVariable(name: "i", scope: !60, file: !1, line: 208, type: !63)
!63 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!64 = !DILocalVariable(name: "h", scope: !60, file: !1, line: 210, type: !63)
!65 = !DILocation(line: 206, column: 9, scope: !60)
!66 = !DILocation(line: 208, column: 5, scope: !60)
!67 = !DILocation(line: 208, scope: !60)
!68 = !DILocation(line: 209, column: 5, scope: !60)
!69 = !DILocation(line: 210, column: 9, scope: !60)
!70 = !DILocation(line: 210, scope: !60)
!71 = !DILocation(line: 216, column: 17, scope: !60)
!72 = !DILocation(line: 217, column: 5, scope: !60)
!73 = !DILocation(line: 212, column: 13, scope: !60)
!74 = !DILocation(line: 214, column: 11, scope: !60)
!75 = distinct !DISubprogram(name: "process_ffi_spawner_kind", linkageName: "process_ffi_spawner_kind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!76 = !DILocation(line: 220, column: 5, scope: !75)
!77 = distinct !DISubprogram(name: "process_ffi_init_pool", linkageName: "process_ffi_init_pool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !78)
!78 = !{!79, !80, !81}
!79 = !DILocalVariable(name: "id", scope: !77, file: !1, line: 225, type: !63)
!80 = !DILocalVariable(name: "spawn_id", scope: !77, file: !1, line: 238, type: !63)
!81 = !DILocalVariable(name: "ok", scope: !77, file: !1, line: 240, type: !63)
!82 = !DILocation(line: 223, column: 29, scope: !77)
!83 = !DILocation(line: 224, column: 36, scope: !77)
!84 = !DILocation(line: 225, column: 5, scope: !77)
!85 = !DILocation(line: 225, scope: !77)
!86 = !DILocation(line: 226, column: 5, scope: !77)
!87 = !DILocation(line: 234, column: 12, scope: !77)
!88 = !DILocation(line: 236, column: 24, scope: !77)
!89 = !DILocation(line: 238, column: 9, scope: !77)
!90 = !DILocation(line: 238, scope: !77)
!91 = !DILocation(line: 239, column: 9, scope: !77)
!92 = !DILocation(line: 245, column: 22, scope: !77)
!93 = !DILocation(line: 248, column: 5, scope: !77)
!94 = !DILocation(line: 240, column: 13, scope: !77)
!95 = !DILocation(line: 240, scope: !77)
!96 = !DILocation(line: 243, column: 17, scope: !77)
!97 = distinct !DISubprogram(name: "process_ffi_find_idle_worker", linkageName: "process_ffi_find_idle_worker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!98 = !DILocation(line: 251, column: 5, scope: !97)
!99 = !DILocation(line: 252, column: 74, scope: !97)
!100 = !DILocation(line: 254, column: 5, scope: !97)
!101 = distinct !DISubprogram(name: "process_ffi_mark_busy", linkageName: "process_ffi_mark_busy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !102)
!102 = !{!103, !104, !105, !106, !107, !108, !109, !110, !111, !112}
!103 = !DILocalVariable(name: "ids", scope: !101, file: !1, line: 257, type: !63)
!104 = !DILocalVariable(name: "states", scope: !101, file: !1, line: 258, type: !63)
!105 = !DILocalVariable(name: "restarts", scope: !101, file: !1, line: 259, type: !63)
!106 = !DILocalVariable(name: "calls", scope: !101, file: !1, line: 260, type: !63)
!107 = !DILocalVariable(name: "exits", scope: !101, file: !1, line: 261, type: !63)
!108 = !DILocalVariable(name: "signals", scope: !101, file: !1, line: 262, type: !63)
!109 = !DILocalVariable(name: "found", scope: !101, file: !1, line: 263, type: !63)
!110 = !DILocalVariable(name: "idle_code", scope: !101, file: !1, line: 264, type: !63)
!111 = !DILocalVariable(name: "busy_code", scope: !101, file: !1, line: 265, type: !63)
!112 = !DILocalVariable(name: "id", scope: !101, file: !1, line: 267, type: !63)
!113 = !DILocation(line: 257, column: 5, scope: !101)
!114 = !DILocation(line: 257, scope: !101)
!115 = !DILocation(line: 258, column: 5, scope: !101)
!116 = !DILocation(line: 258, scope: !101)
!117 = !DILocation(line: 259, column: 5, scope: !101)
!118 = !DILocation(line: 259, scope: !101)
!119 = !DILocation(line: 260, column: 5, scope: !101)
!120 = !DILocation(line: 260, scope: !101)
!121 = !DILocation(line: 261, column: 5, scope: !101)
!122 = !DILocation(line: 261, scope: !101)
!123 = !DILocation(line: 262, column: 5, scope: !101)
!124 = !DILocation(line: 262, scope: !101)
!125 = !DILocation(line: 263, column: 5, scope: !101)
!126 = !DILocation(line: 263, scope: !101)
!127 = !DILocation(line: 264, column: 5, scope: !101)
!128 = !DILocation(line: 264, scope: !101)
!129 = !DILocation(line: 265, column: 5, scope: !101)
!130 = !DILocation(line: 265, scope: !101)
!131 = !DILocation(line: 266, column: 5, scope: !101)
!132 = !DILocation(line: 267, column: 9, scope: !101)
!133 = !DILocation(line: 267, scope: !101)
!134 = !DILocation(line: 275, column: 19, scope: !101)
!135 = !DILocation(line: 281, column: 20, scope: !101)
!136 = !DILocation(line: 282, column: 23, scope: !101)
!137 = !DILocation(line: 283, column: 31, scope: !101)
!138 = !DILocation(line: 284, column: 28, scope: !101)
!139 = !DILocation(line: 285, column: 32, scope: !101)
!140 = !DILocation(line: 286, column: 29, scope: !101)
!141 = !DILocation(line: 287, column: 5, scope: !101)
!142 = distinct !DISubprogram(name: "process_ffi_mark_idle", linkageName: "process_ffi_mark_idle", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !143)
!143 = !{!144, !145, !146, !147, !148, !149, !150, !151, !152, !153}
!144 = !DILocalVariable(name: "ids", scope: !142, file: !1, line: 290, type: !63)
!145 = !DILocalVariable(name: "states", scope: !142, file: !1, line: 291, type: !63)
!146 = !DILocalVariable(name: "restarts", scope: !142, file: !1, line: 292, type: !63)
!147 = !DILocalVariable(name: "calls", scope: !142, file: !1, line: 293, type: !63)
!148 = !DILocalVariable(name: "exits", scope: !142, file: !1, line: 294, type: !63)
!149 = !DILocalVariable(name: "signals", scope: !142, file: !1, line: 295, type: !63)
!150 = !DILocalVariable(name: "found", scope: !142, file: !1, line: 296, type: !63)
!151 = !DILocalVariable(name: "idle_code", scope: !142, file: !1, line: 297, type: !63)
!152 = !DILocalVariable(name: "busy_code", scope: !142, file: !1, line: 298, type: !63)
!153 = !DILocalVariable(name: "id", scope: !142, file: !1, line: 300, type: !63)
!154 = !DILocation(line: 290, column: 5, scope: !142)
!155 = !DILocation(line: 290, scope: !142)
!156 = !DILocation(line: 291, column: 5, scope: !142)
!157 = !DILocation(line: 291, scope: !142)
!158 = !DILocation(line: 292, column: 5, scope: !142)
!159 = !DILocation(line: 292, scope: !142)
!160 = !DILocation(line: 293, column: 5, scope: !142)
!161 = !DILocation(line: 293, scope: !142)
!162 = !DILocation(line: 294, column: 5, scope: !142)
!163 = !DILocation(line: 294, scope: !142)
!164 = !DILocation(line: 295, column: 5, scope: !142)
!165 = !DILocation(line: 295, scope: !142)
!166 = !DILocation(line: 296, column: 5, scope: !142)
!167 = !DILocation(line: 296, scope: !142)
!168 = !DILocation(line: 297, column: 5, scope: !142)
!169 = !DILocation(line: 297, scope: !142)
!170 = !DILocation(line: 298, column: 5, scope: !142)
!171 = !DILocation(line: 298, scope: !142)
!172 = !DILocation(line: 299, column: 5, scope: !142)
!173 = !DILocation(line: 300, column: 9, scope: !142)
!174 = !DILocation(line: 300, scope: !142)
!175 = !DILocation(line: 308, column: 19, scope: !142)
!176 = !DILocation(line: 313, column: 20, scope: !142)
!177 = !DILocation(line: 314, column: 23, scope: !142)
!178 = !DILocation(line: 315, column: 31, scope: !142)
!179 = !DILocation(line: 316, column: 28, scope: !142)
!180 = !DILocation(line: 317, column: 32, scope: !142)
!181 = !DILocation(line: 318, column: 29, scope: !142)
!182 = !DILocation(line: 319, column: 5, scope: !142)
!183 = distinct !DISubprogram(name: "apply_worker_failure", linkageName: "apply_worker_failure", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !184)
!184 = !{!185, !186, !187, !188, !189, !190, !191, !192, !193, !194, !195, !196, !197, !198, !199, !200}
!185 = !DILocalVariable(name: "ids", scope: !183, file: !1, line: 322, type: !63)
!186 = !DILocalVariable(name: "states", scope: !183, file: !1, line: 323, type: !63)
!187 = !DILocalVariable(name: "restarts", scope: !183, file: !1, line: 324, type: !63)
!188 = !DILocalVariable(name: "calls", scope: !183, file: !1, line: 325, type: !63)
!189 = !DILocalVariable(name: "exits", scope: !183, file: !1, line: 326, type: !63)
!190 = !DILocalVariable(name: "signals", scope: !183, file: !1, line: 327, type: !63)
!191 = !DILocalVariable(name: "exceeded", scope: !183, file: !1, line: 328, type: !63)
!192 = !DILocalVariable(name: "rejected", scope: !183, file: !1, line: 329, type: !63)
!193 = !DILocalVariable(name: "busy_code", scope: !183, file: !1, line: 330, type: !63)
!194 = !DILocalVariable(name: "crashed_code", scope: !183, file: !1, line: 331, type: !63)
!195 = !DILocalVariable(name: "terminated_code", scope: !183, file: !1, line: 332, type: !63)
!196 = !DILocalVariable(name: "ok_code", scope: !183, file: !1, line: 333, type: !63)
!197 = !DILocalVariable(name: "id", scope: !183, file: !1, line: 335, type: !63)
!198 = !DILocalVariable(name: "state", scope: !183, file: !1, line: 336, type: !63)
!199 = !DILocalVariable(name: "rc", scope: !183, file: !1, line: 337, type: !63)
!200 = !DILocalVariable(name: "next_rc", scope: !183, file: !1, line: 343, type: !63)
!201 = !DILocation(line: 322, column: 5, scope: !183)
!202 = !DILocation(line: 322, scope: !183)
!203 = !DILocation(line: 323, column: 5, scope: !183)
!204 = !DILocation(line: 323, scope: !183)
!205 = !DILocation(line: 324, column: 5, scope: !183)
!206 = !DILocation(line: 324, scope: !183)
!207 = !DILocation(line: 325, column: 5, scope: !183)
!208 = !DILocation(line: 325, scope: !183)
!209 = !DILocation(line: 326, column: 5, scope: !183)
!210 = !DILocation(line: 326, scope: !183)
!211 = !DILocation(line: 327, column: 5, scope: !183)
!212 = !DILocation(line: 327, scope: !183)
!213 = !DILocation(line: 328, column: 5, scope: !183)
!214 = !DILocation(line: 328, scope: !183)
!215 = !DILocation(line: 329, column: 5, scope: !183)
!216 = !DILocation(line: 329, scope: !183)
!217 = !DILocation(line: 330, column: 5, scope: !183)
!218 = !DILocation(line: 330, scope: !183)
!219 = !DILocation(line: 331, column: 5, scope: !183)
!220 = !DILocation(line: 331, scope: !183)
!221 = !DILocation(line: 332, column: 5, scope: !183)
!222 = !DILocation(line: 332, scope: !183)
!223 = !DILocation(line: 333, column: 5, scope: !183)
!224 = !DILocation(line: 333, scope: !183)
!225 = !DILocation(line: 334, column: 5, scope: !183)
!226 = !DILocation(line: 335, column: 9, scope: !183)
!227 = !DILocation(line: 335, scope: !183)
!228 = !DILocation(line: 336, column: 9, scope: !183)
!229 = !DILocation(line: 336, scope: !183)
!230 = !DILocation(line: 337, column: 9, scope: !183)
!231 = !DILocation(line: 337, scope: !183)
!232 = !DILocation(line: 364, column: 26, scope: !183)
!233 = !DILocation(line: 343, column: 17, scope: !183)
!234 = !DILocation(line: 343, scope: !183)
!235 = !DILocation(line: 349, column: 34, scope: !183)
!236 = !DILocation(line: 373, column: 9, scope: !183)
!237 = !DILocation(line: 377, column: 20, scope: !183)
!238 = !DILocation(line: 378, column: 23, scope: !183)
!239 = !DILocation(line: 379, column: 31, scope: !183)
!240 = !DILocation(line: 380, column: 28, scope: !183)
!241 = !DILocation(line: 381, column: 32, scope: !183)
!242 = !DILocation(line: 382, column: 29, scope: !183)
!243 = !DILocation(line: 384, column: 9, scope: !183)
!244 = !DILocation(line: 388, column: 5, scope: !183)
!245 = distinct !DISubprogram(name: "process_ffi_handle_crash", linkageName: "process_ffi_handle_crash", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !246)
!246 = !{!247}
!247 = !DILocalVariable(name: "r", scope: !245, file: !1, line: 393, type: !63)
!248 = !DILocation(line: 393, column: 5, scope: !245)
!249 = !DILocation(line: 393, scope: !245)
!250 = !DILocation(line: 395, column: 44, scope: !245)
!251 = !DILocation(line: 400, column: 23, scope: !245)
!252 = !DILocation(line: 401, column: 5, scope: !245)
!253 = distinct !DISubprogram(name: "process_ffi_handle_crash_void", linkageName: "process_ffi_handle_crash_void", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!254 = distinct !DISubprogram(name: "process_ffi_restart_worker", linkageName: "process_ffi_restart_worker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !255)
!255 = !{!256, !257, !258, !259, !260, !261, !262, !263, !264, !265, !266, !267}
!256 = !DILocalVariable(name: "ids", scope: !254, file: !1, line: 414, type: !63)
!257 = !DILocalVariable(name: "states", scope: !254, file: !1, line: 415, type: !63)
!258 = !DILocalVariable(name: "restarts", scope: !254, file: !1, line: 416, type: !63)
!259 = !DILocalVariable(name: "calls", scope: !254, file: !1, line: 417, type: !63)
!260 = !DILocalVariable(name: "exits", scope: !254, file: !1, line: 418, type: !63)
!261 = !DILocalVariable(name: "signals", scope: !254, file: !1, line: 419, type: !63)
!262 = !DILocalVariable(name: "restarted", scope: !254, file: !1, line: 420, type: !63)
!263 = !DILocalVariable(name: "idle_code", scope: !254, file: !1, line: 421, type: !63)
!264 = !DILocalVariable(name: "crashed_code", scope: !254, file: !1, line: 422, type: !63)
!265 = !DILocalVariable(name: "restarting_code", scope: !254, file: !1, line: 423, type: !63)
!266 = !DILocalVariable(name: "id", scope: !254, file: !1, line: 425, type: !63)
!267 = !DILocalVariable(name: "state", scope: !254, file: !1, line: 426, type: !63)
!268 = !DILocation(line: 413, column: 42, scope: !254)
!269 = !DILocation(line: 414, column: 5, scope: !254)
!270 = !DILocation(line: 414, scope: !254)
!271 = !DILocation(line: 415, column: 5, scope: !254)
!272 = !DILocation(line: 415, scope: !254)
!273 = !DILocation(line: 416, column: 5, scope: !254)
!274 = !DILocation(line: 416, scope: !254)
!275 = !DILocation(line: 417, column: 5, scope: !254)
!276 = !DILocation(line: 417, scope: !254)
!277 = !DILocation(line: 418, column: 5, scope: !254)
!278 = !DILocation(line: 418, scope: !254)
!279 = !DILocation(line: 419, column: 5, scope: !254)
!280 = !DILocation(line: 419, scope: !254)
!281 = !DILocation(line: 420, column: 5, scope: !254)
!282 = !DILocation(line: 420, scope: !254)
!283 = !DILocation(line: 421, column: 5, scope: !254)
!284 = !DILocation(line: 421, scope: !254)
!285 = !DILocation(line: 422, column: 5, scope: !254)
!286 = !DILocation(line: 422, scope: !254)
!287 = !DILocation(line: 423, column: 5, scope: !254)
!288 = !DILocation(line: 423, scope: !254)
!289 = !DILocation(line: 424, column: 5, scope: !254)
!290 = !DILocation(line: 425, column: 9, scope: !254)
!291 = !DILocation(line: 425, scope: !254)
!292 = !DILocation(line: 426, column: 9, scope: !254)
!293 = !DILocation(line: 426, scope: !254)
!294 = !DILocation(line: 434, column: 23, scope: !254)
!295 = !DILocation(line: 439, column: 20, scope: !254)
!296 = !DILocation(line: 440, column: 23, scope: !254)
!297 = !DILocation(line: 441, column: 31, scope: !254)
!298 = !DILocation(line: 442, column: 28, scope: !254)
!299 = !DILocation(line: 443, column: 32, scope: !254)
!300 = !DILocation(line: 444, column: 29, scope: !254)
!301 = !DILocation(line: 449, column: 9, scope: !254)
!302 = !DILocation(line: 451, column: 5, scope: !254)
!303 = distinct !DISubprogram(name: "process_ffi_register_descriptor", linkageName: "process_ffi_register_descriptor", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!304 = distinct !DISubprogram(name: "process_ffi_allocate_buffer", linkageName: "process_ffi_allocate_buffer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !305)
!305 = !{!306, !307}
!306 = !DILocalVariable(name: "next_id", scope: !304, file: !1, line: 457, type: !63)
!307 = !DILocalVariable(name: "b", scope: !304, file: !1, line: 459, type: !63)
!308 = !DILocation(line: 457, column: 5, scope: !304)
!309 = !DILocation(line: 457, scope: !304)
!310 = !DILocation(line: 458, column: 5, scope: !304)
!311 = !DILocation(line: 459, column: 9, scope: !304)
!312 = !DILocation(line: 459, scope: !304)
!313 = !DILocation(line: 461, column: 21, scope: !304)
!314 = !DILocation(line: 465, column: 5, scope: !304)
!315 = distinct !DISubprogram(name: "process_ffi_release_buffer", linkageName: "process_ffi_release_buffer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !316)
!316 = !{!317, !318, !319}
!317 = !DILocalVariable(name: "updated", scope: !315, file: !1, line: 468, type: !63)
!318 = !DILocalVariable(name: "found", scope: !315, file: !1, line: 469, type: !63)
!319 = !DILocalVariable(name: "b", scope: !315, file: !1, line: 471, type: !63)
!320 = !DILocation(line: 468, column: 5, scope: !315)
!321 = !DILocation(line: 468, scope: !315)
!322 = !DILocation(line: 469, column: 5, scope: !315)
!323 = !DILocation(line: 469, scope: !315)
!324 = !DILocation(line: 470, column: 5, scope: !315)
!325 = !DILocation(line: 471, column: 9, scope: !315)
!326 = !DILocation(line: 471, scope: !315)
!327 = !DILocation(line: 473, column: 19, scope: !315)
!328 = !DILocation(line: 478, column: 17, scope: !315)
!329 = !DILocation(line: 479, column: 5, scope: !315)
!330 = distinct !DISubprogram(name: "ipc_buffer_reset", linkageName: "ipc_buffer_reset", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!331 = !DILocation(line: 481, column: 70, scope: !330)
!332 = !DILocation(line: 482, column: 21, scope: !330)
!333 = distinct !DISubprogram(name: "process_ffi_dispatch", linkageName: "process_ffi_dispatch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !334)
!334 = !{!335}
!335 = !DILocalVariable(name: "wid", scope: !333, file: !1, line: 489, type: !63)
!336 = !DILocation(line: 485, column: 9, scope: !333)
!337 = !DILocation(line: 489, column: 5, scope: !333)
!338 = !DILocation(line: 489, scope: !333)
!339 = !DILocation(line: 491, column: 9, scope: !333)
!340 = !DILocation(line: 496, column: 21, scope: !333)
!341 = !DILocation(line: 497, column: 5, scope: !333)
!342 = distinct !DISubprogram(name: "process_ffi_dispatch0", linkageName: "process_ffi_dispatch0", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!343 = !DILocation(line: 501, column: 91, scope: !342)
!344 = distinct !DISubprogram(name: "process_ffi_handle_timeout", linkageName: "process_ffi_handle_timeout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !345)
!345 = !{!346}
!346 = !DILocalVariable(name: "r", scope: !344, file: !1, line: 503, type: !63)
!347 = !DILocation(line: 503, column: 5, scope: !344)
!348 = !DILocation(line: 503, scope: !344)
!349 = !DILocation(line: 505, column: 44, scope: !344)
!350 = !DILocation(line: 510, column: 24, scope: !344)
!351 = !DILocation(line: 512, column: 50, scope: !344)
!352 = !DILocation(line: 515, column: 5, scope: !344)
!353 = distinct !DISubprogram(name: "process_ffi_active_count", linkageName: "process_ffi_active_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !354)
!354 = !{!355, !356}
!355 = !DILocalVariable(name: "n", scope: !353, file: !1, line: 520, type: !63)
!356 = !DILocalVariable(name: "busy_code", scope: !353, file: !1, line: 521, type: !63)
!357 = !DILocation(line: 520, column: 5, scope: !353)
!358 = !DILocation(line: 520, scope: !353)
!359 = !DILocation(line: 521, column: 5, scope: !353)
!360 = !DILocation(line: 521, scope: !353)
!361 = !DILocation(line: 522, column: 5, scope: !353)
!362 = !DILocation(line: 524, column: 15, scope: !353)
!363 = !DILocation(line: 527, column: 5, scope: !353)
!364 = distinct !DISubprogram(name: "process_ffi_worker_state", linkageName: "process_ffi_worker_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!365 = !DILocation(line: 530, column: 5, scope: !364)
!366 = !DILocation(line: 531, column: 45, scope: !364)
!367 = !DILocation(line: 533, column: 5, scope: !364)
!368 = distinct !DISubprogram(name: "process_ffi_worker_restart_count", linkageName: "process_ffi_worker_restart_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!369 = !DILocation(line: 536, column: 5, scope: !368)
!370 = !DILocation(line: 537, column: 45, scope: !368)
!371 = !DILocation(line: 539, column: 5, scope: !368)
!372 = distinct !DISubprogram(name: "process_ffi_worker_call_count", linkageName: "process_ffi_worker_call_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!373 = !DILocation(line: 542, column: 5, scope: !372)
!374 = !DILocation(line: 543, column: 45, scope: !372)
!375 = !DILocation(line: 545, column: 5, scope: !372)
!376 = distinct !DISubprogram(name: "process_ffi_worker_last_signal", linkageName: "process_ffi_worker_last_signal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!377 = !DILocation(line: 548, column: 5, scope: !376)
!378 = !DILocation(line: 549, column: 45, scope: !376)
!379 = !DILocation(line: 551, column: 5, scope: !376)
!380 = distinct !DISubprogram(name: "process_ffi_is_healthy", linkageName: "process_ffi_is_healthy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !381)
!381 = !{!382}
!382 = !DILocalVariable(name: "idle_code", scope: !380, file: !1, line: 554, type: !63)
!383 = !DILocation(line: 554, column: 5, scope: !380)
!384 = !DILocation(line: 554, scope: !380)
!385 = !DILocation(line: 555, column: 5, scope: !380)
!386 = !DILocation(line: 556, column: 48, scope: !380)
!387 = !DILocation(line: 558, column: 5, scope: !380)
!388 = distinct !DISubprogram(name: "call_result_error_kind", linkageName: "call_result_error_kind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!389 = !DILocation(line: 560, column: 65, scope: !388)
!390 = distinct !DISubprogram(name: "call_result_error_message", linkageName: "call_result_error_message", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!391 = !DILocation(line: 561, column: 59, scope: !390)
!392 = distinct !DISubprogram(name: "process_ffi_summary", linkageName: "process_ffi_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !393)
!393 = !{!394, !395, !396, !397, !398, !399}
!394 = !DILocalVariable(name: "wc", scope: !392, file: !1, line: 563, type: !63)
!395 = !DILocalVariable(name: "ac", scope: !392, file: !1, line: 564, type: !63)
!396 = !DILocalVariable(name: "cc", scope: !392, file: !1, line: 565, type: !63)
!397 = !DILocalVariable(name: "tc", scope: !392, file: !1, line: 566, type: !63)
!398 = !DILocalVariable(name: "to", scope: !392, file: !1, line: 567, type: !63)
!399 = !DILocalVariable(name: "tn", scope: !392, file: !1, line: 568, type: !63)
!400 = !DILocation(line: 563, column: 5, scope: !392)
!401 = !DILocation(line: 563, scope: !392)
!402 = !DILocation(line: 564, column: 5, scope: !392)
!403 = !DILocation(line: 564, scope: !392)
!404 = !DILocation(line: 565, column: 5, scope: !392)
!405 = !DILocation(line: 565, scope: !392)
!406 = !DILocation(line: 566, column: 5, scope: !392)
!407 = !DILocation(line: 566, scope: !392)
!408 = !DILocation(line: 567, column: 5, scope: !392)
!409 = !DILocation(line: 567, scope: !392)
!410 = !DILocation(line: 568, column: 5, scope: !392)
!411 = !DILocation(line: 568, scope: !392)
!412 = !DILocation(line: 569, column: 5, scope: !392)
!413 = distinct !DISubprogram(name: "bool_to_i64", linkageName: "bool_to_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!414 = !DILocation(line: 571, column: 42, scope: !413)
!415 = !DILocation(line: 572, column: 5, scope: !413)
!416 = distinct !DISubprogram(name: "process_ffi_test_pool_lifecycle_report", linkageName: "process_ffi_test_pool_lifecycle_report", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !417)
!417 = !{!418, !419, !420, !421, !422, !423, !424, !425, !426, !427}
!418 = !DILocalVariable(name: "cfg", scope: !416, file: !1, line: 579, type: !63)
!419 = !DILocalVariable(name: "mgr", scope: !416, file: !1, line: 580, type: !63)
!420 = !DILocalVariable(name: "init_ok", scope: !416, file: !1, line: 581, type: !63)
!421 = !DILocalVariable(name: "workers", scope: !416, file: !1, line: 582, type: !63)
!422 = !DILocalVariable(name: "healthy", scope: !416, file: !1, line: 583, type: !63)
!423 = !DILocalVariable(name: "double_init", scope: !416, file: !1, line: 584, type: !63)
!424 = !DILocalVariable(name: "zero_cfg", scope: !416, file: !1, line: 585, type: !63)
!425 = !DILocalVariable(name: "zero_mgr", scope: !416, file: !1, line: 586, type: !63)
!426 = !DILocalVariable(name: "zero_init", scope: !416, file: !1, line: 587, type: !63)
!427 = !DILocalVariable(name: "zero_workers", scope: !416, file: !1, line: 588, type: !63)
!428 = !DILocation(line: 579, column: 5, scope: !416)
!429 = !DILocation(line: 579, scope: !416)
!430 = !DILocation(line: 580, column: 5, scope: !416)
!431 = !DILocation(line: 580, scope: !416)
!432 = !DILocation(line: 581, column: 5, scope: !416)
!433 = !{!434, !434, i64 0}
!434 = !{!"vela_ptr", !7, i64 0}
!435 = !DILocation(line: 581, scope: !416)
!436 = !DILocation(line: 582, column: 5, scope: !416)
!437 = !DILocation(line: 582, scope: !416)
!438 = !DILocation(line: 583, column: 5, scope: !416)
!439 = !DILocation(line: 583, scope: !416)
!440 = !DILocation(line: 584, column: 5, scope: !416)
!441 = !DILocation(line: 584, scope: !416)
!442 = !DILocation(line: 585, column: 5, scope: !416)
!443 = !DILocation(line: 585, scope: !416)
!444 = !DILocation(line: 586, column: 5, scope: !416)
!445 = !DILocation(line: 586, scope: !416)
!446 = !DILocation(line: 587, column: 5, scope: !416)
!447 = !DILocation(line: 587, scope: !416)
!448 = !DILocation(line: 588, column: 5, scope: !416)
!449 = !DILocation(line: 588, scope: !416)
!450 = !DILocation(line: 589, column: 5, scope: !416)
!451 = distinct !DISubprogram(name: "process_ffi_test_worker_transition_report", linkageName: "process_ffi_test_worker_transition_report", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !452)
!452 = !{!453, !454, !455, !456, !457, !458, !459, !460, !461, !462, !463, !464, !465, !466, !467, !468, !469}
!453 = !DILocalVariable(name: "mgr", scope: !451, file: !1, line: 592, type: !63)
!454 = !DILocalVariable(name: "first_idle", scope: !451, file: !1, line: 594, type: !63)
!455 = !DILocalVariable(name: "busy_ok", scope: !451, file: !1, line: 595, type: !63)
!456 = !DILocalVariable(name: "busy_state", scope: !451, file: !1, line: 596, type: !63)
!457 = !DILocalVariable(name: "busy_calls", scope: !451, file: !1, line: 597, type: !63)
!458 = !DILocalVariable(name: "idle_ok", scope: !451, file: !1, line: 598, type: !63)
!459 = !DILocalVariable(name: "idle_state", scope: !451, file: !1, line: 599, type: !63)
!460 = !DILocalVariable(name: "busy_again", scope: !451, file: !1, line: 600, type: !63)
!461 = !DILocalVariable(name: "crash", scope: !451, file: !1, line: 601, type: !63)
!462 = !DILocalVariable(name: "crash_kind", scope: !451, file: !1, line: 602, type: !63)
!463 = !DILocalVariable(name: "crash_msg", scope: !451, file: !1, line: 603, type: !63)
!464 = !DILocalVariable(name: "crash_count", scope: !451, file: !1, line: 604, type: !63)
!465 = !DILocalVariable(name: "crash_state", scope: !451, file: !1, line: 605, type: !63)
!466 = !DILocalVariable(name: "restart_ok", scope: !451, file: !1, line: 606, type: !63)
!467 = !DILocalVariable(name: "restart_state", scope: !451, file: !1, line: 607, type: !63)
!468 = !DILocalVariable(name: "restart_count", scope: !451, file: !1, line: 608, type: !63)
!469 = !DILocalVariable(name: "last_signal", scope: !451, file: !1, line: 609, type: !63)
!470 = !DILocation(line: 592, column: 5, scope: !451)
!471 = !DILocation(line: 592, scope: !451)
!472 = !DILocation(line: 594, column: 5, scope: !451)
!473 = !DILocation(line: 594, scope: !451)
!474 = !DILocation(line: 595, column: 5, scope: !451)
!475 = !DILocation(line: 595, scope: !451)
!476 = !DILocation(line: 596, column: 5, scope: !451)
!477 = !DILocation(line: 596, scope: !451)
!478 = !DILocation(line: 597, column: 5, scope: !451)
!479 = !DILocation(line: 597, scope: !451)
!480 = !DILocation(line: 598, column: 5, scope: !451)
!481 = !DILocation(line: 598, scope: !451)
!482 = !DILocation(line: 599, column: 5, scope: !451)
!483 = !DILocation(line: 599, scope: !451)
!484 = !DILocation(line: 600, column: 5, scope: !451)
!485 = !DILocation(line: 600, scope: !451)
!486 = !DILocation(line: 601, column: 5, scope: !451)
!487 = !DILocation(line: 601, scope: !451)
!488 = !DILocation(line: 602, column: 5, scope: !451)
!489 = !DILocation(line: 602, scope: !451)
!490 = !DILocation(line: 603, column: 5, scope: !451)
!491 = !DILocation(line: 603, scope: !451)
!492 = !DILocation(line: 604, column: 5, scope: !451)
!493 = !DILocation(line: 604, scope: !451)
!494 = !DILocation(line: 605, column: 5, scope: !451)
!495 = !DILocation(line: 605, scope: !451)
!496 = !DILocation(line: 606, column: 5, scope: !451)
!497 = !DILocation(line: 606, scope: !451)
!498 = !DILocation(line: 607, column: 5, scope: !451)
!499 = !DILocation(line: 607, scope: !451)
!500 = !DILocation(line: 608, column: 5, scope: !451)
!501 = !DILocation(line: 608, scope: !451)
!502 = !DILocation(line: 609, column: 5, scope: !451)
!503 = !DILocation(line: 609, scope: !451)
!504 = !DILocation(line: 610, column: 5, scope: !451)
!505 = distinct !DISubprogram(name: "process_ffi_test_find_idle_report", linkageName: "process_ffi_test_find_idle_report", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !506)
!506 = !{!507, !508, !509}
!507 = !DILocalVariable(name: "mgr", scope: !505, file: !1, line: 613, type: !63)
!508 = !DILocalVariable(name: "after_one_busy", scope: !505, file: !1, line: 616, type: !63)
!509 = !DILocalVariable(name: "all_busy", scope: !505, file: !1, line: 618, type: !63)
!510 = !DILocation(line: 613, column: 5, scope: !505)
!511 = !DILocation(line: 613, scope: !505)
!512 = !DILocation(line: 616, column: 5, scope: !505)
!513 = !DILocation(line: 616, scope: !505)
!514 = !DILocation(line: 618, column: 5, scope: !505)
!515 = !DILocation(line: 618, scope: !505)
!516 = !DILocation(line: 619, column: 5, scope: !505)
!517 = distinct !DISubprogram(name: "process_ffi_test_dispatch_report", linkageName: "process_ffi_test_dispatch_report", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !518)
!518 = !{!519, !520, !521, !522, !523, !524, !525, !526, !527, !528, !529, !530, !531, !532, !533, !534, !535}
!519 = !DILocalVariable(name: "pre_mgr", scope: !517, file: !1, line: 622, type: !63)
!520 = !DILocalVariable(name: "pre", scope: !517, file: !1, line: 623, type: !63)
!521 = !DILocalVariable(name: "pre_kind", scope: !517, file: !1, line: 624, type: !63)
!522 = !DILocalVariable(name: "pre_msg", scope: !517, file: !1, line: 625, type: !63)
!523 = !DILocalVariable(name: "mgr", scope: !517, file: !1, line: 626, type: !63)
!524 = !DILocalVariable(name: "d1", scope: !517, file: !1, line: 628, type: !63)
!525 = !DILocalVariable(name: "d1_ok", scope: !517, file: !1, line: 629, type: !63)
!526 = !DILocalVariable(name: "d1_worker", scope: !517, file: !1, line: 630, type: !63)
!527 = !DILocalVariable(name: "a1", scope: !517, file: !1, line: 631, type: !63)
!528 = !DILocalVariable(name: "d2", scope: !517, file: !1, line: 632, type: !63)
!529 = !DILocalVariable(name: "d2_ok", scope: !517, file: !1, line: 633, type: !63)
!530 = !DILocalVariable(name: "d2_worker", scope: !517, file: !1, line: 634, type: !63)
!531 = !DILocalVariable(name: "a2", scope: !517, file: !1, line: 635, type: !63)
!532 = !DILocalVariable(name: "d3", scope: !517, file: !1, line: 636, type: !63)
!533 = !DILocalVariable(name: "d3_kind", scope: !517, file: !1, line: 637, type: !63)
!534 = !DILocalVariable(name: "d3_msg", scope: !517, file: !1, line: 638, type: !63)
!535 = !DILocalVariable(name: "calls", scope: !517, file: !1, line: 639, type: !63)
!536 = !DILocation(line: 622, column: 5, scope: !517)
!537 = !DILocation(line: 622, scope: !517)
!538 = !DILocation(line: 623, column: 5, scope: !517)
!539 = !DILocation(line: 623, scope: !517)
!540 = !DILocation(line: 624, column: 5, scope: !517)
!541 = !DILocation(line: 624, scope: !517)
!542 = !DILocation(line: 625, column: 5, scope: !517)
!543 = !DILocation(line: 625, scope: !517)
!544 = !DILocation(line: 626, column: 5, scope: !517)
!545 = !DILocation(line: 626, scope: !517)
!546 = !DILocation(line: 628, column: 5, scope: !517)
!547 = !DILocation(line: 628, scope: !517)
!548 = !DILocation(line: 629, column: 5, scope: !517)
!549 = !DILocation(line: 629, scope: !517)
!550 = !DILocation(line: 630, column: 5, scope: !517)
!551 = !DILocation(line: 630, scope: !517)
!552 = !DILocation(line: 631, column: 5, scope: !517)
!553 = !DILocation(line: 631, scope: !517)
!554 = !DILocation(line: 632, column: 5, scope: !517)
!555 = !DILocation(line: 632, scope: !517)
!556 = !DILocation(line: 633, column: 5, scope: !517)
!557 = !DILocation(line: 633, scope: !517)
!558 = !DILocation(line: 634, column: 5, scope: !517)
!559 = !DILocation(line: 634, scope: !517)
!560 = !DILocation(line: 635, column: 5, scope: !517)
!561 = !DILocation(line: 635, scope: !517)
!562 = !DILocation(line: 636, column: 5, scope: !517)
!563 = !DILocation(line: 636, scope: !517)
!564 = !DILocation(line: 637, column: 5, scope: !517)
!565 = !DILocation(line: 637, scope: !517)
!566 = !DILocation(line: 638, column: 5, scope: !517)
!567 = !DILocation(line: 638, scope: !517)
!568 = !DILocation(line: 639, column: 5, scope: !517)
!569 = !DILocation(line: 639, scope: !517)
!570 = !DILocation(line: 640, column: 5, scope: !517)
!571 = distinct !DISubprogram(name: "process_ffi_test_crash_limit_report", linkageName: "process_ffi_test_crash_limit_report", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !572)
!572 = !{!573, !574, !575, !576, !577, !578}
!573 = !DILocalVariable(name: "mgr", scope: !571, file: !1, line: 643, type: !63)
!574 = !DILocalVariable(name: "limit", scope: !571, file: !1, line: 655, type: !63)
!575 = !DILocalVariable(name: "kind", scope: !571, file: !1, line: 656, type: !63)
!576 = !DILocalVariable(name: "count", scope: !571, file: !1, line: 657, type: !63)
!577 = !DILocalVariable(name: "state", scope: !571, file: !1, line: 658, type: !63)
!578 = !DILocalVariable(name: "restarts", scope: !571, file: !1, line: 659, type: !63)
!579 = !DILocation(line: 643, column: 5, scope: !571)
!580 = !DILocation(line: 643, scope: !571)
!581 = !DILocation(line: 655, column: 5, scope: !571)
!582 = !DILocation(line: 655, scope: !571)
!583 = !DILocation(line: 656, column: 5, scope: !571)
!584 = !DILocation(line: 656, scope: !571)
!585 = !DILocation(line: 657, column: 5, scope: !571)
!586 = !DILocation(line: 657, scope: !571)
!587 = !DILocation(line: 658, column: 5, scope: !571)
!588 = !DILocation(line: 658, scope: !571)
!589 = !DILocation(line: 659, column: 5, scope: !571)
!590 = !DILocation(line: 659, scope: !571)
!591 = !DILocation(line: 660, column: 5, scope: !571)
!592 = distinct !DISubprogram(name: "process_ffi_test_timeout_report", linkageName: "process_ffi_test_timeout_report", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !593)
!593 = !{!594, !595, !596, !597, !598, !599, !600, !601, !602, !603}
!594 = !DILocalVariable(name: "mgr", scope: !592, file: !1, line: 663, type: !63)
!595 = !DILocalVariable(name: "first", scope: !592, file: !1, line: 666, type: !63)
!596 = !DILocalVariable(name: "kind1", scope: !592, file: !1, line: 667, type: !63)
!597 = !DILocalVariable(name: "state1", scope: !592, file: !1, line: 668, type: !63)
!598 = !DILocalVariable(name: "count1", scope: !592, file: !1, line: 669, type: !63)
!599 = !DILocalVariable(name: "restart", scope: !592, file: !1, line: 670, type: !63)
!600 = !DILocalVariable(name: "limit", scope: !592, file: !1, line: 678, type: !63)
!601 = !DILocalVariable(name: "limit_kind", scope: !592, file: !1, line: 679, type: !63)
!602 = !DILocalVariable(name: "limit_count", scope: !592, file: !1, line: 680, type: !63)
!603 = !DILocalVariable(name: "limit_state", scope: !592, file: !1, line: 681, type: !63)
!604 = !DILocation(line: 663, column: 5, scope: !592)
!605 = !DILocation(line: 663, scope: !592)
!606 = !DILocation(line: 666, column: 5, scope: !592)
!607 = !DILocation(line: 666, scope: !592)
!608 = !DILocation(line: 667, column: 5, scope: !592)
!609 = !DILocation(line: 667, scope: !592)
!610 = !DILocation(line: 668, column: 5, scope: !592)
!611 = !DILocation(line: 668, scope: !592)
!612 = !DILocation(line: 669, column: 5, scope: !592)
!613 = !DILocation(line: 669, scope: !592)
!614 = !DILocation(line: 670, column: 5, scope: !592)
!615 = !DILocation(line: 670, scope: !592)
!616 = !DILocation(line: 678, column: 5, scope: !592)
!617 = !DILocation(line: 678, scope: !592)
!618 = !DILocation(line: 679, column: 5, scope: !592)
!619 = !DILocation(line: 679, scope: !592)
!620 = !DILocation(line: 680, column: 5, scope: !592)
!621 = !DILocation(line: 680, scope: !592)
!622 = !DILocation(line: 681, column: 5, scope: !592)
!623 = !DILocation(line: 681, scope: !592)
!624 = !DILocation(line: 682, column: 5, scope: !592)
!625 = distinct !DISubprogram(name: "process_ffi_test_health_report", linkageName: "process_ffi_test_health_report", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !626)
!626 = !{!627, !628, !629, !630}
!627 = !DILocalVariable(name: "mgr", scope: !625, file: !1, line: 685, type: !63)
!628 = !DILocalVariable(name: "initial", scope: !625, file: !1, line: 687, type: !63)
!629 = !DILocalVariable(name: "all_busy", scope: !625, file: !1, line: 690, type: !63)
!630 = !DILocalVariable(name: "one_idle", scope: !625, file: !1, line: 692, type: !63)
!631 = !DILocation(line: 685, column: 5, scope: !625)
!632 = !DILocation(line: 685, scope: !625)
!633 = !DILocation(line: 687, column: 5, scope: !625)
!634 = !DILocation(line: 687, scope: !625)
!635 = !DILocation(line: 690, column: 5, scope: !625)
!636 = !DILocation(line: 690, scope: !625)
!637 = !DILocation(line: 692, column: 5, scope: !625)
!638 = !DILocation(line: 692, scope: !625)
!639 = !DILocation(line: 693, column: 5, scope: !625)
