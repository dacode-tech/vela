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
@.vstr.16 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"worker not busy\00" }>
@.vstr.17 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"restart limit reached\00" }>
@.vstr.18 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"worker failure\00" }>
@.vstr.19 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"pool not initialized\00" }>
@.vstr.20 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"no idle workers\00" }>
@.vstr.21 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.22 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"call exceeded timeout\00" }>
@.vstr.23 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"pool=\00" }>
@.vstr.24 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c" workers=\00" }>
@.vstr.25 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" active=\00" }>
@.vstr.26 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" calls=\00" }>
@.vstr.27 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c" crashes=\00" }>
@.vstr.28 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c" timeouts=\00" }>
@.vstr.29 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c" transport=\00" }>
@.vstr.30 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"life\00" }>
@.vstr.31 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"zero\00" }>
@.vstr.32 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"zero\00" }>
@.vstr.33 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"init=\00" }>
@.vstr.34 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c" workers=\00" }>
@.vstr.35 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c" healthy=\00" }>
@.vstr.36 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c" double_init=\00" }>
@.vstr.37 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c" zero_init=\00" }>
@.vstr.38 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c" zero_workers=\00" }>
@.vstr.39 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"worker\00" }>
@.vstr.40 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"worker failure\00" }>
@.vstr.41 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"first_idle=\00" }>
@.vstr.42 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" busy=\00" }>
@.vstr.43 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c" busy_state=\00" }>
@.vstr.44 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c" call_count=\00" }>
@.vstr.45 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" idle=\00" }>
@.vstr.46 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c" idle_state=\00" }>
@.vstr.47 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c" busy_again=\00" }>
@.vstr.48 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c" crash_kind=\00" }>
@.vstr.49 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c" crash_msg=\00" }>
@.vstr.50 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c" crash_count=\00" }>
@.vstr.51 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c" crash_state=\00" }>
@.vstr.52 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c" restart=\00" }>
@.vstr.53 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c" restart_state=\00" }>
@.vstr.54 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c" restart_count=\00" }>
@.vstr.55 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c" last_signal=\00" }>
@.vstr.56 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"find\00" }>
@.vstr.57 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"after_one_busy=\00" }>
@.vstr.58 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c" all_busy=\00" }>
@.vstr.59 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"dispatch-uninit\00" }>
@.vstr.60 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"ffi_ping\00" }>
@.vstr.61 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"pool not initialized\00" }>
@.vstr.62 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"dispatch\00" }>
@.vstr.63 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"ffi_ping\00" }>
@.vstr.64 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"ffi_pong\00" }>
@.vstr.65 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"ffi_done\00" }>
@.vstr.66 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"no idle workers\00" }>
@.vstr.67 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"pre=\00" }>
@.vstr.68 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c" pre_msg=\00" }>
@.vstr.69 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" d1=\00" }>
@.vstr.70 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c" d1w=\00" }>
@.vstr.71 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" a1=\00" }>
@.vstr.72 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" d2=\00" }>
@.vstr.73 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c" d2w=\00" }>
@.vstr.74 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" a2=\00" }>
@.vstr.75 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" d3=\00" }>
@.vstr.76 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" d3_msg=\00" }>
@.vstr.77 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" calls=\00" }>
@.vstr.78 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"crash\00" }>
@.vstr.79 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"kind=\00" }>
@.vstr.80 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" count=\00" }>
@.vstr.81 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" state=\00" }>
@.vstr.82 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c" restarts=\00" }>
@.vstr.83 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"timeout\00" }>
@.vstr.84 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"kind1=\00" }>
@.vstr.85 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" state1=\00" }>
@.vstr.86 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" count1=\00" }>
@.vstr.87 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c" restart=\00" }>
@.vstr.88 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" limit=\00" }>
@.vstr.89 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" count=\00" }>
@.vstr.90 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" state=\00" }>
@.vstr.91 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"health\00" }>
@.vstr.92 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"initial=\00" }>
@.vstr.93 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c" all_busy=\00" }>
@.vstr.94 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c" one_idle=\00" }>

declare void @println(ptr)

declare void @eprintln(ptr)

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
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pool_size = load i64, ptr %f.ptr, align 8
  ret i64 %pool_size
}

define i64 @WorkerConfig.__field_set_pool_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerConfig.__field_get_transport(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %transport = load i64, ptr %f.ptr, align 8
  ret i64 %transport
}

define i64 @WorkerConfig.__field_set_transport(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerConfig.__field_get_timeout_secs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %timeout_secs = load i64, ptr %f.ptr, align 8
  ret i64 %timeout_secs
}

define i64 @WorkerConfig.__field_set_timeout_secs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerConfig.__field_get_max_memory_bytes(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %max_memory_bytes = load i64, ptr %f.ptr, align 8
  ret i64 %max_memory_bytes
}

define i64 @WorkerConfig.__field_set_max_memory_bytes(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerConfig.__field_get_max_cpu_secs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %max_cpu_secs = load i64, ptr %f.ptr, align 8
  ret i64 %max_cpu_secs
}

define i64 @WorkerConfig.__field_set_max_cpu_secs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerConfig.__field_get_restart_on_crash(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %restart_on_crash = load i64, ptr %f.ptr, align 8
  ret i64 %restart_on_crash
}

define i64 @WorkerConfig.__field_set_restart_on_crash(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerConfig.__field_get_max_restarts(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %max_restarts = load i64, ptr %f.ptr, align 8
  ret i64 %max_restarts
}

define i64 @WorkerConfig.__field_set_max_restarts(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerConfig.__field_get_apply_seccomp(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %apply_seccomp = load i64, ptr %f.ptr, align 8
  ret i64 %apply_seccomp
}

define i64 @WorkerConfig.__field_set_apply_seccomp(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerConfig.__field_get_profile_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  %profile_name = load i64, ptr %f.ptr, align 8
  ret i64 %profile_name
}

define i64 @WorkerConfig.__field_set_profile_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WorkerConfig.__field_get_drop_privileges(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  %drop_privileges = load i64, ptr %f.ptr, align 8
  ret i64 %drop_privileges
}

define i64 @WorkerConfig.__field_set_drop_privileges(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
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

define i64 @ProcessFfiManager.__field_get_workers(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %workers = load i64, ptr %f.ptr, align 8
  ret i64 %workers
}

define i64 @ProcessFfiManager.__field_set_workers(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_worker_ids(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %worker_ids = load i64, ptr %f.ptr, align 8
  ret i64 %worker_ids
}

define i64 @ProcessFfiManager.__field_set_worker_ids(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_worker_pids(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %worker_pids = load i64, ptr %f.ptr, align 8
  ret i64 %worker_pids
}

define i64 @ProcessFfiManager.__field_set_worker_pids(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_worker_states(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %worker_states = load i64, ptr %f.ptr, align 8
  ret i64 %worker_states
}

define i64 @ProcessFfiManager.__field_set_worker_states(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_worker_restart_counts(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %worker_restart_counts = load i64, ptr %f.ptr, align 8
  ret i64 %worker_restart_counts
}

define i64 @ProcessFfiManager.__field_set_worker_restart_counts(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_worker_call_counts(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %worker_call_counts = load i64, ptr %f.ptr, align 8
  ret i64 %worker_call_counts
}

define i64 @ProcessFfiManager.__field_set_worker_call_counts(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_worker_last_exit_codes(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %worker_last_exit_codes = load i64, ptr %f.ptr, align 8
  ret i64 %worker_last_exit_codes
}

define i64 @ProcessFfiManager.__field_set_worker_last_exit_codes(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_worker_last_signals(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %worker_last_signals = load i64, ptr %f.ptr, align 8
  ret i64 %worker_last_signals
}

define i64 @ProcessFfiManager.__field_set_worker_last_signals(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_config(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  %config = load i64, ptr %f.ptr, align 8
  ret i64 %config
}

define i64 @ProcessFfiManager.__field_set_config(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_buffers(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  %buffers = load i64, ptr %f.ptr, align 8
  ret i64 %buffers
}

define i64 @ProcessFfiManager.__field_set_buffers(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_descriptors(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  %descriptors = load i64, ptr %f.ptr, align 8
  ret i64 %descriptors
}

define i64 @ProcessFfiManager.__field_set_descriptors(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_total_calls(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11
  %total_calls = load i64, ptr %f.ptr, align 8
  ret i64 %total_calls
}

define i64 @ProcessFfiManager.__field_set_total_calls(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_total_crashes(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12
  %total_crashes = load i64, ptr %f.ptr, align 8
  ret i64 %total_crashes
}

define i64 @ProcessFfiManager.__field_set_total_crashes(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_total_timeouts(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 13
  %total_timeouts = load i64, ptr %f.ptr, align 8
  ret i64 %total_timeouts
}

define i64 @ProcessFfiManager.__field_set_total_timeouts(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 13
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_is_initialized(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 14
  %is_initialized = load i64, ptr %f.ptr, align 8
  ret i64 %is_initialized
}

define i64 @ProcessFfiManager.__field_set_is_initialized(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 14
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ProcessFfiManager.__field_get_pool_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 15
  %pool_name = load i64, ptr %f.ptr, align 8
  ret i64 %pool_name
}

define i64 @ProcessFfiManager.__field_set_pool_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 15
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
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !35
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !35
  store i64 2, ptr %field, align 8, !dbg !35
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !35
  store i64 1, ptr %field1, align 8, !dbg !35
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !35
  store i64 30, ptr %field2, align 8, !dbg !35
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !35
  store i64 268435456, ptr %field3, align 8, !dbg !35
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !35
  store i64 60, ptr %field4, align 8, !dbg !35
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !35
  store i64 1, ptr %field5, align 8, !dbg !35
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !35
  store i64 3, ptr %field6, align 8, !dbg !35
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !35
  store i64 0, ptr %field7, align 8, !dbg !35
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !35
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %field8, align 8, !dbg !35
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !35
  store i64 0, ptr %field9, align 8, !dbg !35
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !35
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !35
  ret ptr %ret.ptr, !dbg !35
}

declare noalias ptr @malloc(i32)

define ptr @worker_config_strict(i64 %0, i64 %1, ptr %2) !dbg !36 {
entry:
  %pool_size = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %pool_size, align 8, !dbg !35
  %timeout_secs = alloca i64, align 8, !dbg !35
  store i64 %1, ptr %timeout_secs, align 8, !dbg !35
  %profile_name = alloca ptr, align 8, !dbg !35
  store ptr %2, ptr %profile_name, align 8, !dbg !35
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !37
  %pool_size1 = load i64, ptr %pool_size, align 8, !dbg !37
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !37
  store i64 %pool_size1, ptr %field, align 8, !dbg !37
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !37
  store i64 0, ptr %field2, align 8, !dbg !37
  %timeout_secs3 = load i64, ptr %timeout_secs, align 8, !dbg !37
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !37
  store i64 %timeout_secs3, ptr %field4, align 8, !dbg !37
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !37
  store i64 268435456, ptr %field5, align 8, !dbg !37
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !37
  store i64 60, ptr %field6, align 8, !dbg !37
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !37
  store i64 1, ptr %field7, align 8, !dbg !37
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !37
  store i64 5, ptr %field8, align 8, !dbg !37
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !37
  store i64 1, ptr %field9, align 8, !dbg !37
  %profile_name10 = load ptr, ptr %profile_name, align 8, !dbg !37
  %v.i64 = ptrtoint ptr %profile_name10 to i64, !dbg !37
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !37
  store i64 %v.i64, ptr %field11, align 8, !dbg !37
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !37
  store i64 1, ptr %field12, align 8, !dbg !37
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !37
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !37
  ret ptr %ret.ptr, !dbg !37
}

define i64 @worker_config_pool_size(ptr %0) !dbg !38 {
entry:
  %cfg = alloca ptr, align 8, !dbg !37
  store ptr %0, ptr %cfg, align 8, !dbg !37
  %cfg1 = load ptr, ptr %cfg, align 8, !dbg !39
  %v.i64 = ptrtoint ptr %cfg1 to i64, !dbg !39
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !39
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !39
  %pool_size = load i64, ptr %field, align 8, !dbg !39
  ret i64 %pool_size, !dbg !39
}

define i64 @worker_config_transport(ptr %0) !dbg !40 {
entry:
  %cfg = alloca ptr, align 8, !dbg !39
  store ptr %0, ptr %cfg, align 8, !dbg !39
  %cfg1 = load ptr, ptr %cfg, align 8, !dbg !41
  %v.i64 = ptrtoint ptr %cfg1 to i64, !dbg !41
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !41
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !41
  %transport = load i64, ptr %field, align 8, !dbg !41
  ret i64 %transport, !dbg !41
}

define i64 @worker_config_timeout_secs(ptr %0) !dbg !42 {
entry:
  %cfg = alloca ptr, align 8, !dbg !41
  store ptr %0, ptr %cfg, align 8, !dbg !41
  %cfg1 = load ptr, ptr %cfg, align 8, !dbg !43
  %v.i64 = ptrtoint ptr %cfg1 to i64, !dbg !43
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !43
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !43
  %timeout_secs = load i64, ptr %field, align 8, !dbg !43
  ret i64 %timeout_secs, !dbg !43
}

define i64 @worker_config_max_memory_bytes(ptr %0) !dbg !44 {
entry:
  %cfg = alloca ptr, align 8, !dbg !43
  store ptr %0, ptr %cfg, align 8, !dbg !43
  %cfg1 = load ptr, ptr %cfg, align 8, !dbg !45
  %v.i64 = ptrtoint ptr %cfg1 to i64, !dbg !45
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !45
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !45
  %max_memory_bytes = load i64, ptr %field, align 8, !dbg !45
  ret i64 %max_memory_bytes, !dbg !45
}

define i64 @worker_config_max_cpu_secs(ptr %0) !dbg !46 {
entry:
  %cfg = alloca ptr, align 8, !dbg !45
  store ptr %0, ptr %cfg, align 8, !dbg !45
  %cfg1 = load ptr, ptr %cfg, align 8, !dbg !47
  %v.i64 = ptrtoint ptr %cfg1 to i64, !dbg !47
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !47
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !47
  %max_cpu_secs = load i64, ptr %field, align 8, !dbg !47
  ret i64 %max_cpu_secs, !dbg !47
}

define i1 @worker_config_restart_on_crash(ptr %0) !dbg !48 {
entry:
  %cfg = alloca ptr, align 8, !dbg !47
  store ptr %0, ptr %cfg, align 8, !dbg !47
  %cfg1 = load ptr, ptr %cfg, align 8, !dbg !49
  %v.i64 = ptrtoint ptr %cfg1 to i64, !dbg !49
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !49
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !49
  %restart_on_crash = load i64, ptr %field, align 8, !dbg !49
  %r.i1 = trunc i64 %restart_on_crash to i1, !dbg !49
  ret i1 %r.i1, !dbg !49
}

define i64 @worker_config_max_restarts(ptr %0) !dbg !50 {
entry:
  %cfg = alloca ptr, align 8, !dbg !49
  store ptr %0, ptr %cfg, align 8, !dbg !49
  %cfg1 = load ptr, ptr %cfg, align 8, !dbg !51
  %v.i64 = ptrtoint ptr %cfg1 to i64, !dbg !51
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !51
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !51
  %max_restarts = load i64, ptr %field, align 8, !dbg !51
  ret i64 %max_restarts, !dbg !51
}

define i1 @worker_config_apply_seccomp(ptr %0) !dbg !52 {
entry:
  %cfg = alloca ptr, align 8, !dbg !51
  store ptr %0, ptr %cfg, align 8, !dbg !51
  %cfg1 = load ptr, ptr %cfg, align 8, !dbg !53
  %v.i64 = ptrtoint ptr %cfg1 to i64, !dbg !53
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !53
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !53
  %apply_seccomp = load i64, ptr %field, align 8, !dbg !53
  %r.i1 = trunc i64 %apply_seccomp to i1, !dbg !53
  ret i1 %r.i1, !dbg !53
}

define ptr @worker_config_profile_name(ptr %0) !dbg !54 {
entry:
  %cfg = alloca ptr, align 8, !dbg !53
  store ptr %0, ptr %cfg, align 8, !dbg !53
  %cfg1 = load ptr, ptr %cfg, align 8, !dbg !55
  %v.i64 = ptrtoint ptr %cfg1 to i64, !dbg !55
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !55
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !55
  %profile_name = load i64, ptr %field, align 8, !dbg !55
  %ret.ptr = inttoptr i64 %profile_name to ptr, !dbg !55
  ret ptr %ret.ptr, !dbg !55
}

define i1 @worker_config_drop_privileges(ptr %0) !dbg !56 {
entry:
  %cfg = alloca ptr, align 8, !dbg !55
  store ptr %0, ptr %cfg, align 8, !dbg !55
  %cfg1 = load ptr, ptr %cfg, align 8, !dbg !57
  %v.i64 = ptrtoint ptr %cfg1 to i64, !dbg !57
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !57
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !57
  %drop_privileges = load i64, ptr %field, align 8, !dbg !57
  %r.i1 = trunc i64 %drop_privileges to i1, !dbg !57
  ret i1 %r.i1, !dbg !57
}

define ptr @worker_process_new(i64 %0) !dbg !58 {
entry:
  %worker_id = alloca i64, align 8, !dbg !57
  store i64 %0, ptr %worker_id, align 8, !dbg !57
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !59
  %worker_id1 = load i64, ptr %worker_id, align 8, !dbg !59
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !59
  store i64 %worker_id1, ptr %field, align 8, !dbg !59
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !59
  store i64 0, ptr %field2, align 8, !dbg !59
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !59
  store i64 0, ptr %field3, align 8, !dbg !59
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !59
  store i64 0, ptr %field4, align 8, !dbg !59
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !59
  store i64 0, ptr %field5, align 8, !dbg !59
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !59
  store i64 0, ptr %field6, align 8, !dbg !59
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !59
  store i64 0, ptr %field7, align 8, !dbg !59
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !59
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !59
  ret ptr %ret.ptr, !dbg !59
}

define i64 @worker_process_worker_id(ptr %0) !dbg !60 {
entry:
  %w = alloca ptr, align 8, !dbg !59
  store ptr %0, ptr %w, align 8, !dbg !59
  %w1 = load ptr, ptr %w, align 8, !dbg !61
  %v.i64 = ptrtoint ptr %w1 to i64, !dbg !61
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !61
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !61
  %worker_id = load i64, ptr %field, align 8, !dbg !61
  ret i64 %worker_id, !dbg !61
}

define i64 @worker_process_pid(ptr %0) !dbg !62 {
entry:
  %w = alloca ptr, align 8, !dbg !61
  store ptr %0, ptr %w, align 8, !dbg !61
  %w1 = load ptr, ptr %w, align 8, !dbg !63
  %v.i64 = ptrtoint ptr %w1 to i64, !dbg !63
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !63
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !63
  %pid = load i64, ptr %field, align 8, !dbg !63
  ret i64 %pid, !dbg !63
}

define i64 @worker_process_state(ptr %0) !dbg !64 {
entry:
  %w = alloca ptr, align 8, !dbg !63
  store ptr %0, ptr %w, align 8, !dbg !63
  %w1 = load ptr, ptr %w, align 8, !dbg !65
  %v.i64 = ptrtoint ptr %w1 to i64, !dbg !65
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !65
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !65
  %state = load i64, ptr %field, align 8, !dbg !65
  ret i64 %state, !dbg !65
}

define i64 @worker_process_restart_count(ptr %0) !dbg !66 {
entry:
  %w = alloca ptr, align 8, !dbg !65
  store ptr %0, ptr %w, align 8, !dbg !65
  %w1 = load ptr, ptr %w, align 8, !dbg !67
  %v.i64 = ptrtoint ptr %w1 to i64, !dbg !67
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !67
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !67
  %restart_count = load i64, ptr %field, align 8, !dbg !67
  ret i64 %restart_count, !dbg !67
}

define i64 @worker_process_call_count(ptr %0) !dbg !68 {
entry:
  %w = alloca ptr, align 8, !dbg !67
  store ptr %0, ptr %w, align 8, !dbg !67
  %w1 = load ptr, ptr %w, align 8, !dbg !69
  %v.i64 = ptrtoint ptr %w1 to i64, !dbg !69
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !69
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !69
  %call_count = load i64, ptr %field, align 8, !dbg !69
  ret i64 %call_count, !dbg !69
}

define i64 @worker_process_last_exit_code(ptr %0) !dbg !70 {
entry:
  %w = alloca ptr, align 8, !dbg !69
  store ptr %0, ptr %w, align 8, !dbg !69
  %w1 = load ptr, ptr %w, align 8, !dbg !71
  %v.i64 = ptrtoint ptr %w1 to i64, !dbg !71
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !71
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !71
  %last_exit_code = load i64, ptr %field, align 8, !dbg !71
  ret i64 %last_exit_code, !dbg !71
}

define i64 @worker_process_last_signal(ptr %0) !dbg !72 {
entry:
  %w = alloca ptr, align 8, !dbg !71
  store ptr %0, ptr %w, align 8, !dbg !71
  %w1 = load ptr, ptr %w, align 8, !dbg !73
  %v.i64 = ptrtoint ptr %w1 to i64, !dbg !73
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !73
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !73
  %last_signal = load i64, ptr %field, align 8, !dbg !73
  ret i64 %last_signal, !dbg !73
}

define ptr @ipc_buffer_new(i64 %0, i64 %1) !dbg !74 {
entry:
  %buffer_id = alloca i64, align 8, !dbg !73
  store i64 %0, ptr %buffer_id, align 8, !dbg !73
  %size_bytes = alloca i64, align 8, !dbg !73
  store i64 %1, ptr %size_bytes, align 8, !dbg !73
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !75
  %buffer_id1 = load i64, ptr %buffer_id, align 8, !dbg !75
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !75
  store i64 %buffer_id1, ptr %field, align 8, !dbg !75
  %size_bytes2 = load i64, ptr %size_bytes, align 8, !dbg !75
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !75
  store i64 %size_bytes2, ptr %field3, align 8, !dbg !75
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !75
  store i64 1, ptr %field4, align 8, !dbg !75
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !75
  store i64 0, ptr %field5, align 8, !dbg !75
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !75
  store i64 0, ptr %field6, align 8, !dbg !75
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !75
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !75
  ret ptr %ret.ptr, !dbg !75
}

define i64 @ipc_buffer_buffer_id(ptr %0) !dbg !76 {
entry:
  %buf = alloca ptr, align 8, !dbg !75
  store ptr %0, ptr %buf, align 8, !dbg !75
  %buf1 = load ptr, ptr %buf, align 8, !dbg !77
  %v.i64 = ptrtoint ptr %buf1 to i64, !dbg !77
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !77
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !77
  %buffer_id = load i64, ptr %field, align 8, !dbg !77
  ret i64 %buffer_id, !dbg !77
}

define i64 @ipc_buffer_size_bytes(ptr %0) !dbg !78 {
entry:
  %buf = alloca ptr, align 8, !dbg !77
  store ptr %0, ptr %buf, align 8, !dbg !77
  %buf1 = load ptr, ptr %buf, align 8, !dbg !79
  %v.i64 = ptrtoint ptr %buf1 to i64, !dbg !79
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !79
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !79
  %size_bytes = load i64, ptr %field, align 8, !dbg !79
  ret i64 %size_bytes, !dbg !79
}

define i1 @ipc_buffer_is_allocated(ptr %0) !dbg !80 {
entry:
  %buf = alloca ptr, align 8, !dbg !79
  store ptr %0, ptr %buf, align 8, !dbg !79
  %buf1 = load ptr, ptr %buf, align 8, !dbg !81
  %v.i64 = ptrtoint ptr %buf1 to i64, !dbg !81
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !81
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !81
  %is_allocated = load i64, ptr %field, align 8, !dbg !81
  %r.i1 = trunc i64 %is_allocated to i1, !dbg !81
  ret i1 %r.i1, !dbg !81
}

define i64 @ipc_buffer_read_offset(ptr %0) !dbg !82 {
entry:
  %buf = alloca ptr, align 8, !dbg !81
  store ptr %0, ptr %buf, align 8, !dbg !81
  %buf1 = load ptr, ptr %buf, align 8, !dbg !83
  %v.i64 = ptrtoint ptr %buf1 to i64, !dbg !83
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !83
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !83
  %read_offset = load i64, ptr %field, align 8, !dbg !83
  ret i64 %read_offset, !dbg !83
}

define ptr @marshal_descriptor_new(ptr %0, i64 %1) !dbg !84 {
entry:
  %func_name = alloca ptr, align 8, !dbg !83
  store ptr %0, ptr %func_name, align 8, !dbg !83
  %param_count = alloca i64, align 8, !dbg !83
  store i64 %1, ptr %param_count, align 8, !dbg !83
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !85
  %func_name1 = load ptr, ptr %func_name, align 8, !dbg !85
  %v.i64 = ptrtoint ptr %func_name1 to i64, !dbg !85
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !85
  store i64 %v.i64, ptr %field, align 8, !dbg !85
  %param_count2 = load i64, ptr %param_count, align 8, !dbg !85
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !85
  store i64 %param_count2, ptr %field3, align 8, !dbg !85
  %call = call i64 @List.new(), !dbg !85
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !85
  store i64 %call, ptr %field4, align 8, !dbg !85
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !85
  store i64 0, ptr %field5, align 8, !dbg !85
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !85
  store i64 0, ptr %field6, align 8, !dbg !85
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !85
  store i64 0, ptr %field7, align 8, !dbg !85
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !85
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !85
  ret ptr %ret.ptr, !dbg !85
}

declare i64 @List.new()

define ptr @marshal_descriptor_func_name(ptr %0) !dbg !86 {
entry:
  %desc = alloca ptr, align 8, !dbg !85
  store ptr %0, ptr %desc, align 8, !dbg !85
  %desc1 = load ptr, ptr %desc, align 8, !dbg !87
  %v.i64 = ptrtoint ptr %desc1 to i64, !dbg !87
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !87
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !87
  %func_name = load i64, ptr %field, align 8, !dbg !87
  %ret.ptr = inttoptr i64 %func_name to ptr, !dbg !87
  ret ptr %ret.ptr, !dbg !87
}

define i64 @marshal_descriptor_param_count(ptr %0) !dbg !88 {
entry:
  %desc = alloca ptr, align 8, !dbg !87
  store ptr %0, ptr %desc, align 8, !dbg !87
  %desc1 = load ptr, ptr %desc, align 8, !dbg !89
  %v.i64 = ptrtoint ptr %desc1 to i64, !dbg !89
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !89
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !89
  %param_count = load i64, ptr %field, align 8, !dbg !89
  ret i64 %param_count, !dbg !89
}

define i64 @marshal_descriptor_result_size(ptr %0) !dbg !90 {
entry:
  %desc = alloca ptr, align 8, !dbg !89
  store ptr %0, ptr %desc, align 8, !dbg !89
  %desc1 = load ptr, ptr %desc, align 8, !dbg !91
  %v.i64 = ptrtoint ptr %desc1 to i64, !dbg !91
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !91
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !91
  %result_size = load i64, ptr %field, align 8, !dbg !91
  ret i64 %result_size, !dbg !91
}

define i64 @marshal_descriptor_total_buffer_size(ptr %0) !dbg !92 {
entry:
  %desc = alloca ptr, align 8, !dbg !91
  store ptr %0, ptr %desc, align 8, !dbg !91
  %desc1 = load ptr, ptr %desc, align 8, !dbg !93
  %v.i64 = ptrtoint ptr %desc1 to i64, !dbg !93
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !93
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !93
  %total_buffer_size = load i64, ptr %field, align 8, !dbg !93
  ret i64 %total_buffer_size, !dbg !93
}

define i1 @marshal_descriptor_needs_pointer_fixup(ptr %0) !dbg !94 {
entry:
  %desc = alloca ptr, align 8, !dbg !93
  store ptr %0, ptr %desc, align 8, !dbg !93
  %desc1 = load ptr, ptr %desc, align 8, !dbg !95
  %v.i64 = ptrtoint ptr %desc1 to i64, !dbg !95
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !95
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !95
  %needs_pointer_fixup = load i64, ptr %field, align 8, !dbg !95
  %r.i1 = trunc i64 %needs_pointer_fixup to i1, !dbg !95
  ret i1 %r.i1, !dbg !95
}

define ptr @process_ffi_manager_new(ptr %0, ptr %1) !dbg !96 {
entry:
  %pool_name = alloca ptr, align 8, !dbg !95
  store ptr %0, ptr %pool_name, align 8, !dbg !95
  %config = alloca ptr, align 8, !dbg !95
  store ptr %1, ptr %config, align 8, !dbg !95
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !97
  %call = call i64 @List.new(), !dbg !97
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !97
  store i64 %call, ptr %field, align 8, !dbg !97
  %call1 = call i64 @List.new(), !dbg !97
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !97
  store i64 %call1, ptr %field2, align 8, !dbg !97
  %call3 = call i64 @List.new(), !dbg !97
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !97
  store i64 %call3, ptr %field4, align 8, !dbg !97
  %call5 = call i64 @List.new(), !dbg !97
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !97
  store i64 %call5, ptr %field6, align 8, !dbg !97
  %call7 = call i64 @List.new(), !dbg !97
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !97
  store i64 %call7, ptr %field8, align 8, !dbg !97
  %call9 = call i64 @List.new(), !dbg !97
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !97
  store i64 %call9, ptr %field10, align 8, !dbg !97
  %call11 = call i64 @List.new(), !dbg !97
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !97
  store i64 %call11, ptr %field12, align 8, !dbg !97
  %call13 = call i64 @List.new(), !dbg !97
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !97
  store i64 %call13, ptr %field14, align 8, !dbg !97
  %config15 = load ptr, ptr %config, align 8, !dbg !97
  %v.i64 = ptrtoint ptr %config15 to i64, !dbg !97
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !97
  store i64 %v.i64, ptr %field16, align 8, !dbg !97
  %call17 = call i64 @List.new(), !dbg !97
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !97
  store i64 %call17, ptr %field18, align 8, !dbg !97
  %call19 = call i64 @List.new(), !dbg !97
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !97
  store i64 %call19, ptr %field20, align 8, !dbg !97
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !97
  store i64 0, ptr %field21, align 8, !dbg !97
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !97
  store i64 0, ptr %field22, align 8, !dbg !97
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !97
  store i64 0, ptr %field23, align 8, !dbg !97
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 14, !dbg !97
  store i64 0, ptr %field24, align 8, !dbg !97
  %pool_name25 = load ptr, ptr %pool_name, align 8, !dbg !97
  %v.i6426 = ptrtoint ptr %pool_name25 to i64, !dbg !97
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 15, !dbg !97
  store i64 %v.i6426, ptr %field27, align 8, !dbg !97
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !97
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !97
  ret ptr %ret.ptr, !dbg !97
}

define i1 @process_ffi_init_pool(ptr %0) !dbg !98 {
entry:
  %mgr = alloca ptr, align 8, !dbg !97
  store ptr %0, ptr %mgr, align 8, !dbg !97
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !97
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !97
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !97
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !97
  %is_initialized = load i64, ptr %field, align 8, !dbg !97
  %cond = trunc i64 %is_initialized to i1, !dbg !97
  br i1 %cond, label %then, label %else, !dbg !97

then:                                             ; preds = %entry
  ret i1 false, !dbg !102

else:                                             ; preds = %entry
  br label %merge, !dbg !102

merge:                                            ; preds = %else
  %mgr2 = load ptr, ptr %mgr, align 8, !dbg !102
  %v.i643 = ptrtoint ptr %mgr2 to i64, !dbg !102
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !102
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 8, !dbg !102
  %config = load i64, ptr %field5, align 8, !dbg !102
  %s.ptr6 = inttoptr i64 %config to ptr, !dbg !102
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !102
  %pool_size = load i64, ptr %field7, align 8, !dbg !102
  %eq = icmp eq i64 %pool_size, 0, !dbg !102
  %eq.i64 = zext i1 %eq to i64, !dbg !102
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !102
  br i1 %cond8, label %then9, label %else10, !dbg !102

then9:                                            ; preds = %merge
  ret i1 false, !dbg !103

else10:                                           ; preds = %merge
  br label %merge11, !dbg !103

merge11:                                          ; preds = %else10
  %id = alloca i64, align 8, !dbg !104
  store i64 0, ptr %id, align 8, !dbg !104
    #dbg_declare(ptr %id, !100, !DIExpression(), !105)
  br label %while.cond, !dbg !106

while.cond:                                       ; preds = %while.body, %merge11
  %id12 = load i64, ptr %id, align 8, !dbg !106
  %mgr13 = load ptr, ptr %mgr, align 8, !dbg !106
  %v.i6414 = ptrtoint ptr %mgr13 to i64, !dbg !106
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !106
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 8, !dbg !106
  %config17 = load i64, ptr %field16, align 8, !dbg !106
  %s.ptr18 = inttoptr i64 %config17 to ptr, !dbg !106
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 0, !dbg !106
  %pool_size20 = load i64, ptr %field19, align 8, !dbg !106
  %lt = icmp slt i64 %id12, %pool_size20, !dbg !106
  %lt.i64 = zext i1 %lt to i64, !dbg !106
  %cond21 = trunc i64 %lt.i64 to i1, !dbg !106
  br i1 %cond21, label %while.body, label %while.end, !dbg !106

while.body:                                       ; preds = %while.cond
  %mgr22 = load ptr, ptr %mgr, align 8, !dbg !106
  %v.i6423 = ptrtoint ptr %mgr22 to i64, !dbg !106
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !106
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 1, !dbg !106
  %worker_ids = load i64, ptr %field25, align 8, !dbg !106
  %id26 = load i64, ptr %id, align 8, !dbg !106
  %call = call i64 @List.push(i64 %worker_ids, i64 %id26), !dbg !106
  %mgr27 = load ptr, ptr %mgr, align 8, !dbg !106
  %v.i6428 = ptrtoint ptr %mgr27 to i64, !dbg !106
  %s.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !106
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 2, !dbg !106
  %worker_pids = load i64, ptr %field30, align 8, !dbg !106
  %call31 = call i64 @List.push(i64 %worker_pids, i64 0), !dbg !106
  %mgr32 = load ptr, ptr %mgr, align 8, !dbg !106
  %v.i6433 = ptrtoint ptr %mgr32 to i64, !dbg !106
  %s.ptr34 = inttoptr i64 %v.i6433 to ptr, !dbg !106
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 3, !dbg !106
  %worker_states = load i64, ptr %field35, align 8, !dbg !106
  %call36 = call i64 @worker_state_code(ptr null), !dbg !106
  %call37 = call i64 @List.push(i64 %worker_states, i64 %call36), !dbg !106
  %mgr38 = load ptr, ptr %mgr, align 8, !dbg !106
  %v.i6439 = ptrtoint ptr %mgr38 to i64, !dbg !106
  %s.ptr40 = inttoptr i64 %v.i6439 to ptr, !dbg !106
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 4, !dbg !106
  %worker_restart_counts = load i64, ptr %field41, align 8, !dbg !106
  %call42 = call i64 @List.push(i64 %worker_restart_counts, i64 0), !dbg !106
  %mgr43 = load ptr, ptr %mgr, align 8, !dbg !106
  %v.i6444 = ptrtoint ptr %mgr43 to i64, !dbg !106
  %s.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !106
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 5, !dbg !106
  %worker_call_counts = load i64, ptr %field46, align 8, !dbg !106
  %call47 = call i64 @List.push(i64 %worker_call_counts, i64 0), !dbg !106
  %mgr48 = load ptr, ptr %mgr, align 8, !dbg !106
  %v.i6449 = ptrtoint ptr %mgr48 to i64, !dbg !106
  %s.ptr50 = inttoptr i64 %v.i6449 to ptr, !dbg !106
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 6, !dbg !106
  %worker_last_exit_codes = load i64, ptr %field51, align 8, !dbg !106
  %call52 = call i64 @List.push(i64 %worker_last_exit_codes, i64 0), !dbg !106
  %mgr53 = load ptr, ptr %mgr, align 8, !dbg !106
  %v.i6454 = ptrtoint ptr %mgr53 to i64, !dbg !106
  %s.ptr55 = inttoptr i64 %v.i6454 to ptr, !dbg !106
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 7, !dbg !106
  %worker_last_signals = load i64, ptr %field56, align 8, !dbg !106
  %call57 = call i64 @List.push(i64 %worker_last_signals, i64 0), !dbg !106
  %id58 = load i64, ptr %id, align 8, !dbg !107
  %add = add i64 %id58, 1, !dbg !107
  store i64 %add, ptr %id, align 8, !dbg !107
  br label %while.cond, !dbg !107

while.end:                                        ; preds = %while.cond
  %mgr59 = load ptr, ptr %mgr, align 8, !dbg !108
  %v.i6460 = ptrtoint ptr %mgr59 to i64, !dbg !108
  %s.ptr61 = inttoptr i64 %v.i6460 to ptr, !dbg !108
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 14, !dbg !108
  store i64 1, ptr %field62, align 8, !dbg !108
  ret i1 true, !dbg !109
}

declare i64 @List.push(i64, i64)

define i64 @process_ffi_find_idle_worker(ptr %0) !dbg !110 {
entry:
  %mgr = alloca ptr, align 8, !dbg !109
  store ptr %0, ptr %mgr, align 8, !dbg !109
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !111
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !111
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !111
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !111
  %worker_ids = load i64, ptr %field, align 8, !dbg !111
  %call = call i64 @List.len(i64 %worker_ids), !dbg !111
  %i = alloca i64, align 8, !dbg !111
  store i64 0, ptr %i, align 8, !dbg !111
  br label %for.cond, !dbg !111

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !111
  %cmp = icmp slt i64 %i2, %call, !dbg !111
  br i1 %cmp, label %for.body, label %for.end, !dbg !111

for.body:                                         ; preds = %for.cond
  %mgr3 = load ptr, ptr %mgr, align 8, !dbg !111
  %v.i644 = ptrtoint ptr %mgr3 to i64, !dbg !111
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !111
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 3, !dbg !111
  %worker_states = load i64, ptr %field6, align 8, !dbg !111
  %i7 = load i64, ptr %i, align 8, !dbg !111
  %idx = call i64 @List.__index(i64 %worker_states, i64 %i7), !dbg !111
  %call8 = call i64 @worker_state_code(ptr null), !dbg !111
  %eq = icmp eq i64 %idx, %call8, !dbg !111
  %eq.i64 = zext i1 %eq to i64, !dbg !111
  %cond = trunc i64 %eq.i64 to i1, !dbg !111
  br i1 %cond, label %then, label %else, !dbg !111

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !112
  %i.next = add i64 %i.cur, 1, !dbg !112
  store i64 %i.next, ptr %i, align 8, !dbg !112
  br label %for.cond, !dbg !112

for.end:                                          ; preds = %for.cond
  %mgr16 = load ptr, ptr %mgr, align 8, !dbg !113
  %v.i6417 = ptrtoint ptr %mgr16 to i64, !dbg !113
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !113
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 8, !dbg !113
  %config = load i64, ptr %field19, align 8, !dbg !113
  %s.ptr20 = inttoptr i64 %config to ptr, !dbg !113
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 0, !dbg !113
  %pool_size = load i64, ptr %field21, align 8, !dbg !113
  ret i64 %pool_size, !dbg !113

then:                                             ; preds = %for.body
  %mgr9 = load ptr, ptr %mgr, align 8, !dbg !112
  %v.i6410 = ptrtoint ptr %mgr9 to i64, !dbg !112
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !112
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !112
  %worker_ids13 = load i64, ptr %field12, align 8, !dbg !112
  %i14 = load i64, ptr %i, align 8, !dbg !112
  %idx15 = call i64 @List.__index(i64 %worker_ids13, i64 %i14), !dbg !112
  ret i64 %idx15, !dbg !112

else:                                             ; preds = %for.body
  br label %merge, !dbg !112

merge:                                            ; preds = %else
  br label %for.inc, !dbg !112
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define i1 @process_ffi_mark_busy(ptr %0, i64 %1) !dbg !114 {
entry:
  %mgr = alloca ptr, align 8, !dbg !113
  store ptr %0, ptr %mgr, align 8, !dbg !113
  %worker_id = alloca i64, align 8, !dbg !113
  store i64 %1, ptr %worker_id, align 8, !dbg !113
  %ids = alloca i64, align 8, !dbg !127
  %call = call i64 @List.new(), !dbg !127
  store i64 %call, ptr %ids, align 8, !dbg !127
    #dbg_declare(ptr %ids, !116, !DIExpression(), !128)
  %pids = alloca i64, align 8, !dbg !129
  %call1 = call i64 @List.new(), !dbg !129
  store i64 %call1, ptr %pids, align 8, !dbg !129
    #dbg_declare(ptr %pids, !117, !DIExpression(), !130)
  %states = alloca i64, align 8, !dbg !131
  %call2 = call i64 @List.new(), !dbg !131
  store i64 %call2, ptr %states, align 8, !dbg !131
    #dbg_declare(ptr %states, !118, !DIExpression(), !132)
  %restarts = alloca i64, align 8, !dbg !133
  %call3 = call i64 @List.new(), !dbg !133
  store i64 %call3, ptr %restarts, align 8, !dbg !133
    #dbg_declare(ptr %restarts, !119, !DIExpression(), !134)
  %calls = alloca i64, align 8, !dbg !135
  %call4 = call i64 @List.new(), !dbg !135
  store i64 %call4, ptr %calls, align 8, !dbg !135
    #dbg_declare(ptr %calls, !120, !DIExpression(), !136)
  %exits = alloca i64, align 8, !dbg !137
  %call5 = call i64 @List.new(), !dbg !137
  store i64 %call5, ptr %exits, align 8, !dbg !137
    #dbg_declare(ptr %exits, !121, !DIExpression(), !138)
  %signals = alloca i64, align 8, !dbg !139
  %call6 = call i64 @List.new(), !dbg !139
  store i64 %call6, ptr %signals, align 8, !dbg !139
    #dbg_declare(ptr %signals, !122, !DIExpression(), !140)
  %found = alloca i64, align 8, !dbg !141
  store i64 0, ptr %found, align 8, !dbg !141
    #dbg_declare(ptr %found, !123, !DIExpression(), !142)
  %call7 = call i64 @worker_state_code(ptr null), !dbg !143
  %idle_code = alloca i64, align 8, !dbg !143
  store i64 %call7, ptr %idle_code, align 8, !dbg !143
    #dbg_declare(ptr %idle_code, !124, !DIExpression(), !144)
  %call8 = call i64 @worker_state_code(ptr inttoptr (i64 1 to ptr)), !dbg !145
  %busy_code = alloca i64, align 8, !dbg !145
  store i64 %call8, ptr %busy_code, align 8, !dbg !145
    #dbg_declare(ptr %busy_code, !125, !DIExpression(), !146)
  %mgr9 = load ptr, ptr %mgr, align 8, !dbg !147
  %v.i64 = ptrtoint ptr %mgr9 to i64, !dbg !147
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !147
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !147
  %worker_ids = load i64, ptr %field, align 8, !dbg !147
  %call10 = call i64 @List.len(i64 %worker_ids), !dbg !147
  %i = alloca i64, align 8, !dbg !147
  store i64 0, ptr %i, align 8, !dbg !147
  br label %for.cond, !dbg !147

for.cond:                                         ; preds = %for.inc, %entry
  %i11 = load i64, ptr %i, align 8, !dbg !147
  %cmp = icmp slt i64 %i11, %call10, !dbg !147
  br i1 %cmp, label %for.body, label %for.end, !dbg !147

for.body:                                         ; preds = %for.cond
  %mgr12 = load ptr, ptr %mgr, align 8, !dbg !148
  %v.i6413 = ptrtoint ptr %mgr12 to i64, !dbg !148
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !148
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 1, !dbg !148
  %worker_ids16 = load i64, ptr %field15, align 8, !dbg !148
  %i17 = load i64, ptr %i, align 8, !dbg !148
  %idx = call i64 @List.__index(i64 %worker_ids16, i64 %i17), !dbg !148
  %id = alloca i64, align 8, !dbg !148
  store i64 %idx, ptr %id, align 8, !dbg !148
    #dbg_declare(ptr %id, !126, !DIExpression(), !149)
  %ids18 = load i64, ptr %ids, align 8, !dbg !148
  %call19 = call i64 @List.push(i64 %ids18, i64 %idx), !dbg !148
  %pids20 = load i64, ptr %pids, align 8, !dbg !148
  %mgr21 = load ptr, ptr %mgr, align 8, !dbg !148
  %v.i6422 = ptrtoint ptr %mgr21 to i64, !dbg !148
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !148
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 2, !dbg !148
  %worker_pids = load i64, ptr %field24, align 8, !dbg !148
  %i25 = load i64, ptr %i, align 8, !dbg !148
  %idx26 = call i64 @List.__index(i64 %worker_pids, i64 %i25), !dbg !148
  %call27 = call i64 @List.push(i64 %pids20, i64 %idx26), !dbg !148
  %restarts28 = load i64, ptr %restarts, align 8, !dbg !148
  %mgr29 = load ptr, ptr %mgr, align 8, !dbg !148
  %v.i6430 = ptrtoint ptr %mgr29 to i64, !dbg !148
  %s.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !148
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 4, !dbg !148
  %worker_restart_counts = load i64, ptr %field32, align 8, !dbg !148
  %i33 = load i64, ptr %i, align 8, !dbg !148
  %idx34 = call i64 @List.__index(i64 %worker_restart_counts, i64 %i33), !dbg !148
  %call35 = call i64 @List.push(i64 %restarts28, i64 %idx34), !dbg !148
  %exits36 = load i64, ptr %exits, align 8, !dbg !148
  %mgr37 = load ptr, ptr %mgr, align 8, !dbg !148
  %v.i6438 = ptrtoint ptr %mgr37 to i64, !dbg !148
  %s.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !148
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 6, !dbg !148
  %worker_last_exit_codes = load i64, ptr %field40, align 8, !dbg !148
  %i41 = load i64, ptr %i, align 8, !dbg !148
  %idx42 = call i64 @List.__index(i64 %worker_last_exit_codes, i64 %i41), !dbg !148
  %call43 = call i64 @List.push(i64 %exits36, i64 %idx42), !dbg !148
  %signals44 = load i64, ptr %signals, align 8, !dbg !148
  %mgr45 = load ptr, ptr %mgr, align 8, !dbg !148
  %v.i6446 = ptrtoint ptr %mgr45 to i64, !dbg !148
  %s.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !148
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 7, !dbg !148
  %worker_last_signals = load i64, ptr %field48, align 8, !dbg !148
  %i49 = load i64, ptr %i, align 8, !dbg !148
  %idx50 = call i64 @List.__index(i64 %worker_last_signals, i64 %i49), !dbg !148
  %call51 = call i64 @List.push(i64 %signals44, i64 %idx50), !dbg !148
  %worker_id52 = load i64, ptr %worker_id, align 8, !dbg !148
  %eq = icmp eq i64 %idx, %worker_id52, !dbg !148
  %eq.i64 = zext i1 %eq to i64, !dbg !148
  %and.l = trunc i64 %eq.i64 to i1, !dbg !148
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !148

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !150
  %i.next = add i64 %i.cur, 1, !dbg !150
  store i64 %i.next, ptr %i, align 8, !dbg !150
  br label %for.cond, !dbg !150

for.end:                                          ; preds = %for.cond
  %ids89 = load i64, ptr %ids, align 8, !dbg !151
  %mgr90 = load ptr, ptr %mgr, align 8, !dbg !151
  %v.i6491 = ptrtoint ptr %mgr90 to i64, !dbg !151
  %s.ptr92 = inttoptr i64 %v.i6491 to ptr, !dbg !151
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr92, i32 0, i32 1, !dbg !151
  store i64 %ids89, ptr %field93, align 8, !dbg !151
  %pids94 = load i64, ptr %pids, align 8, !dbg !152
  %mgr95 = load ptr, ptr %mgr, align 8, !dbg !152
  %v.i6496 = ptrtoint ptr %mgr95 to i64, !dbg !152
  %s.ptr97 = inttoptr i64 %v.i6496 to ptr, !dbg !152
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr97, i32 0, i32 2, !dbg !152
  store i64 %pids94, ptr %field98, align 8, !dbg !152
  %states99 = load i64, ptr %states, align 8, !dbg !153
  %mgr100 = load ptr, ptr %mgr, align 8, !dbg !153
  %v.i64101 = ptrtoint ptr %mgr100 to i64, !dbg !153
  %s.ptr102 = inttoptr i64 %v.i64101 to ptr, !dbg !153
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr102, i32 0, i32 3, !dbg !153
  store i64 %states99, ptr %field103, align 8, !dbg !153
  %restarts104 = load i64, ptr %restarts, align 8, !dbg !154
  %mgr105 = load ptr, ptr %mgr, align 8, !dbg !154
  %v.i64106 = ptrtoint ptr %mgr105 to i64, !dbg !154
  %s.ptr107 = inttoptr i64 %v.i64106 to ptr, !dbg !154
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr107, i32 0, i32 4, !dbg !154
  store i64 %restarts104, ptr %field108, align 8, !dbg !154
  %calls109 = load i64, ptr %calls, align 8, !dbg !155
  %mgr110 = load ptr, ptr %mgr, align 8, !dbg !155
  %v.i64111 = ptrtoint ptr %mgr110 to i64, !dbg !155
  %s.ptr112 = inttoptr i64 %v.i64111 to ptr, !dbg !155
  %field113 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr112, i32 0, i32 5, !dbg !155
  store i64 %calls109, ptr %field113, align 8, !dbg !155
  %exits114 = load i64, ptr %exits, align 8, !dbg !156
  %mgr115 = load ptr, ptr %mgr, align 8, !dbg !156
  %v.i64116 = ptrtoint ptr %mgr115 to i64, !dbg !156
  %s.ptr117 = inttoptr i64 %v.i64116 to ptr, !dbg !156
  %field118 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr117, i32 0, i32 6, !dbg !156
  store i64 %exits114, ptr %field118, align 8, !dbg !156
  %signals119 = load i64, ptr %signals, align 8, !dbg !157
  %mgr120 = load ptr, ptr %mgr, align 8, !dbg !157
  %v.i64121 = ptrtoint ptr %mgr120 to i64, !dbg !157
  %s.ptr122 = inttoptr i64 %v.i64121 to ptr, !dbg !157
  %field123 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr122, i32 0, i32 7, !dbg !157
  store i64 %signals119, ptr %field123, align 8, !dbg !157
  %found124 = load i64, ptr %found, align 8, !dbg !158
  %r.i1 = trunc i64 %found124 to i1, !dbg !158
  ret i1 %r.i1, !dbg !158

and.rhs:                                          ; preds = %for.body
  %mgr53 = load ptr, ptr %mgr, align 8, !dbg !148
  %v.i6454 = ptrtoint ptr %mgr53 to i64, !dbg !148
  %s.ptr55 = inttoptr i64 %v.i6454 to ptr, !dbg !148
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 3, !dbg !148
  %worker_states = load i64, ptr %field56, align 8, !dbg !148
  %i57 = load i64, ptr %i, align 8, !dbg !148
  %idx58 = call i64 @List.__index(i64 %worker_states, i64 %i57), !dbg !148
  %eq59 = icmp eq i64 %idx58, %call7, !dbg !148
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !148
  %and.r = trunc i64 %eq.i6460 to i1, !dbg !148
  br label %and.merge, !dbg !148

and.merge:                                        ; preds = %and.rhs, %for.body
  %and = phi i64 [ 0, %for.body ], [ %eq.i6460, %and.rhs ], !dbg !148
  %cond = trunc i64 %and to i1, !dbg !148
  br i1 %cond, label %then, label %else, !dbg !148

then:                                             ; preds = %and.merge
  %states61 = load i64, ptr %states, align 8, !dbg !148
  %call62 = call i64 @List.push(i64 %states61, i64 %call8), !dbg !148
  %calls63 = load i64, ptr %calls, align 8, !dbg !148
  %mgr64 = load ptr, ptr %mgr, align 8, !dbg !148
  %v.i6465 = ptrtoint ptr %mgr64 to i64, !dbg !148
  %s.ptr66 = inttoptr i64 %v.i6465 to ptr, !dbg !148
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 5, !dbg !148
  %worker_call_counts = load i64, ptr %field67, align 8, !dbg !148
  %i68 = load i64, ptr %i, align 8, !dbg !148
  %idx69 = call i64 @List.__index(i64 %worker_call_counts, i64 %i68), !dbg !148
  %add = add i64 %idx69, 1, !dbg !148
  %call70 = call i64 @List.push(i64 %calls63, i64 %add), !dbg !148
  store i64 1, ptr %found, align 8, !dbg !150
  br label %merge, !dbg !150

else:                                             ; preds = %and.merge
  %states71 = load i64, ptr %states, align 8, !dbg !150
  %mgr72 = load ptr, ptr %mgr, align 8, !dbg !150
  %v.i6473 = ptrtoint ptr %mgr72 to i64, !dbg !150
  %s.ptr74 = inttoptr i64 %v.i6473 to ptr, !dbg !150
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 3, !dbg !150
  %worker_states76 = load i64, ptr %field75, align 8, !dbg !150
  %i77 = load i64, ptr %i, align 8, !dbg !150
  %idx78 = call i64 @List.__index(i64 %worker_states76, i64 %i77), !dbg !150
  %call79 = call i64 @List.push(i64 %states71, i64 %idx78), !dbg !150
  %calls80 = load i64, ptr %calls, align 8, !dbg !150
  %mgr81 = load ptr, ptr %mgr, align 8, !dbg !150
  %v.i6482 = ptrtoint ptr %mgr81 to i64, !dbg !150
  %s.ptr83 = inttoptr i64 %v.i6482 to ptr, !dbg !150
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr83, i32 0, i32 5, !dbg !150
  %worker_call_counts85 = load i64, ptr %field84, align 8, !dbg !150
  %i86 = load i64, ptr %i, align 8, !dbg !150
  %idx87 = call i64 @List.__index(i64 %worker_call_counts85, i64 %i86), !dbg !150
  %call88 = call i64 @List.push(i64 %calls80, i64 %idx87), !dbg !150
  br label %merge, !dbg !150

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ %call88, %else ], !dbg !150
  br label %for.inc, !dbg !150
}

define i1 @process_ffi_mark_idle(ptr %0, i64 %1) !dbg !159 {
entry:
  %mgr = alloca ptr, align 8, !dbg !158
  store ptr %0, ptr %mgr, align 8, !dbg !158
  %worker_id = alloca i64, align 8, !dbg !158
  store i64 %1, ptr %worker_id, align 8, !dbg !158
  %ids = alloca i64, align 8, !dbg !172
  %call = call i64 @List.new(), !dbg !172
  store i64 %call, ptr %ids, align 8, !dbg !172
    #dbg_declare(ptr %ids, !161, !DIExpression(), !173)
  %pids = alloca i64, align 8, !dbg !174
  %call1 = call i64 @List.new(), !dbg !174
  store i64 %call1, ptr %pids, align 8, !dbg !174
    #dbg_declare(ptr %pids, !162, !DIExpression(), !175)
  %states = alloca i64, align 8, !dbg !176
  %call2 = call i64 @List.new(), !dbg !176
  store i64 %call2, ptr %states, align 8, !dbg !176
    #dbg_declare(ptr %states, !163, !DIExpression(), !177)
  %restarts = alloca i64, align 8, !dbg !178
  %call3 = call i64 @List.new(), !dbg !178
  store i64 %call3, ptr %restarts, align 8, !dbg !178
    #dbg_declare(ptr %restarts, !164, !DIExpression(), !179)
  %calls = alloca i64, align 8, !dbg !180
  %call4 = call i64 @List.new(), !dbg !180
  store i64 %call4, ptr %calls, align 8, !dbg !180
    #dbg_declare(ptr %calls, !165, !DIExpression(), !181)
  %exits = alloca i64, align 8, !dbg !182
  %call5 = call i64 @List.new(), !dbg !182
  store i64 %call5, ptr %exits, align 8, !dbg !182
    #dbg_declare(ptr %exits, !166, !DIExpression(), !183)
  %signals = alloca i64, align 8, !dbg !184
  %call6 = call i64 @List.new(), !dbg !184
  store i64 %call6, ptr %signals, align 8, !dbg !184
    #dbg_declare(ptr %signals, !167, !DIExpression(), !185)
  %found = alloca i64, align 8, !dbg !186
  store i64 0, ptr %found, align 8, !dbg !186
    #dbg_declare(ptr %found, !168, !DIExpression(), !187)
  %call7 = call i64 @worker_state_code(ptr null), !dbg !188
  %idle_code = alloca i64, align 8, !dbg !188
  store i64 %call7, ptr %idle_code, align 8, !dbg !188
    #dbg_declare(ptr %idle_code, !169, !DIExpression(), !189)
  %call8 = call i64 @worker_state_code(ptr inttoptr (i64 1 to ptr)), !dbg !190
  %busy_code = alloca i64, align 8, !dbg !190
  store i64 %call8, ptr %busy_code, align 8, !dbg !190
    #dbg_declare(ptr %busy_code, !170, !DIExpression(), !191)
  %mgr9 = load ptr, ptr %mgr, align 8, !dbg !192
  %v.i64 = ptrtoint ptr %mgr9 to i64, !dbg !192
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !192
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !192
  %worker_ids = load i64, ptr %field, align 8, !dbg !192
  %call10 = call i64 @List.len(i64 %worker_ids), !dbg !192
  %i = alloca i64, align 8, !dbg !192
  store i64 0, ptr %i, align 8, !dbg !192
  br label %for.cond, !dbg !192

for.cond:                                         ; preds = %for.inc, %entry
  %i11 = load i64, ptr %i, align 8, !dbg !192
  %cmp = icmp slt i64 %i11, %call10, !dbg !192
  br i1 %cmp, label %for.body, label %for.end, !dbg !192

for.body:                                         ; preds = %for.cond
  %mgr12 = load ptr, ptr %mgr, align 8, !dbg !193
  %v.i6413 = ptrtoint ptr %mgr12 to i64, !dbg !193
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !193
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 1, !dbg !193
  %worker_ids16 = load i64, ptr %field15, align 8, !dbg !193
  %i17 = load i64, ptr %i, align 8, !dbg !193
  %idx = call i64 @List.__index(i64 %worker_ids16, i64 %i17), !dbg !193
  %id = alloca i64, align 8, !dbg !193
  store i64 %idx, ptr %id, align 8, !dbg !193
    #dbg_declare(ptr %id, !171, !DIExpression(), !194)
  %ids18 = load i64, ptr %ids, align 8, !dbg !193
  %call19 = call i64 @List.push(i64 %ids18, i64 %idx), !dbg !193
  %pids20 = load i64, ptr %pids, align 8, !dbg !193
  %mgr21 = load ptr, ptr %mgr, align 8, !dbg !193
  %v.i6422 = ptrtoint ptr %mgr21 to i64, !dbg !193
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !193
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 2, !dbg !193
  %worker_pids = load i64, ptr %field24, align 8, !dbg !193
  %i25 = load i64, ptr %i, align 8, !dbg !193
  %idx26 = call i64 @List.__index(i64 %worker_pids, i64 %i25), !dbg !193
  %call27 = call i64 @List.push(i64 %pids20, i64 %idx26), !dbg !193
  %restarts28 = load i64, ptr %restarts, align 8, !dbg !193
  %mgr29 = load ptr, ptr %mgr, align 8, !dbg !193
  %v.i6430 = ptrtoint ptr %mgr29 to i64, !dbg !193
  %s.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !193
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 4, !dbg !193
  %worker_restart_counts = load i64, ptr %field32, align 8, !dbg !193
  %i33 = load i64, ptr %i, align 8, !dbg !193
  %idx34 = call i64 @List.__index(i64 %worker_restart_counts, i64 %i33), !dbg !193
  %call35 = call i64 @List.push(i64 %restarts28, i64 %idx34), !dbg !193
  %calls36 = load i64, ptr %calls, align 8, !dbg !193
  %mgr37 = load ptr, ptr %mgr, align 8, !dbg !193
  %v.i6438 = ptrtoint ptr %mgr37 to i64, !dbg !193
  %s.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !193
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 5, !dbg !193
  %worker_call_counts = load i64, ptr %field40, align 8, !dbg !193
  %i41 = load i64, ptr %i, align 8, !dbg !193
  %idx42 = call i64 @List.__index(i64 %worker_call_counts, i64 %i41), !dbg !193
  %call43 = call i64 @List.push(i64 %calls36, i64 %idx42), !dbg !193
  %exits44 = load i64, ptr %exits, align 8, !dbg !193
  %mgr45 = load ptr, ptr %mgr, align 8, !dbg !193
  %v.i6446 = ptrtoint ptr %mgr45 to i64, !dbg !193
  %s.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !193
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 6, !dbg !193
  %worker_last_exit_codes = load i64, ptr %field48, align 8, !dbg !193
  %i49 = load i64, ptr %i, align 8, !dbg !193
  %idx50 = call i64 @List.__index(i64 %worker_last_exit_codes, i64 %i49), !dbg !193
  %call51 = call i64 @List.push(i64 %exits44, i64 %idx50), !dbg !193
  %signals52 = load i64, ptr %signals, align 8, !dbg !193
  %mgr53 = load ptr, ptr %mgr, align 8, !dbg !193
  %v.i6454 = ptrtoint ptr %mgr53 to i64, !dbg !193
  %s.ptr55 = inttoptr i64 %v.i6454 to ptr, !dbg !193
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 7, !dbg !193
  %worker_last_signals = load i64, ptr %field56, align 8, !dbg !193
  %i57 = load i64, ptr %i, align 8, !dbg !193
  %idx58 = call i64 @List.__index(i64 %worker_last_signals, i64 %i57), !dbg !193
  %call59 = call i64 @List.push(i64 %signals52, i64 %idx58), !dbg !193
  %worker_id60 = load i64, ptr %worker_id, align 8, !dbg !193
  %eq = icmp eq i64 %idx, %worker_id60, !dbg !193
  %eq.i64 = zext i1 %eq to i64, !dbg !193
  %and.l = trunc i64 %eq.i64 to i1, !dbg !193
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !193

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !195
  %i.next = add i64 %i.cur, 1, !dbg !195
  store i64 %i.next, ptr %i, align 8, !dbg !195
  br label %for.cond, !dbg !195

for.end:                                          ; preds = %for.cond
  %ids80 = load i64, ptr %ids, align 8, !dbg !196
  %mgr81 = load ptr, ptr %mgr, align 8, !dbg !196
  %v.i6482 = ptrtoint ptr %mgr81 to i64, !dbg !196
  %s.ptr83 = inttoptr i64 %v.i6482 to ptr, !dbg !196
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr83, i32 0, i32 1, !dbg !196
  store i64 %ids80, ptr %field84, align 8, !dbg !196
  %pids85 = load i64, ptr %pids, align 8, !dbg !197
  %mgr86 = load ptr, ptr %mgr, align 8, !dbg !197
  %v.i6487 = ptrtoint ptr %mgr86 to i64, !dbg !197
  %s.ptr88 = inttoptr i64 %v.i6487 to ptr, !dbg !197
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr88, i32 0, i32 2, !dbg !197
  store i64 %pids85, ptr %field89, align 8, !dbg !197
  %states90 = load i64, ptr %states, align 8, !dbg !198
  %mgr91 = load ptr, ptr %mgr, align 8, !dbg !198
  %v.i6492 = ptrtoint ptr %mgr91 to i64, !dbg !198
  %s.ptr93 = inttoptr i64 %v.i6492 to ptr, !dbg !198
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr93, i32 0, i32 3, !dbg !198
  store i64 %states90, ptr %field94, align 8, !dbg !198
  %restarts95 = load i64, ptr %restarts, align 8, !dbg !199
  %mgr96 = load ptr, ptr %mgr, align 8, !dbg !199
  %v.i6497 = ptrtoint ptr %mgr96 to i64, !dbg !199
  %s.ptr98 = inttoptr i64 %v.i6497 to ptr, !dbg !199
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr98, i32 0, i32 4, !dbg !199
  store i64 %restarts95, ptr %field99, align 8, !dbg !199
  %calls100 = load i64, ptr %calls, align 8, !dbg !200
  %mgr101 = load ptr, ptr %mgr, align 8, !dbg !200
  %v.i64102 = ptrtoint ptr %mgr101 to i64, !dbg !200
  %s.ptr103 = inttoptr i64 %v.i64102 to ptr, !dbg !200
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr103, i32 0, i32 5, !dbg !200
  store i64 %calls100, ptr %field104, align 8, !dbg !200
  %exits105 = load i64, ptr %exits, align 8, !dbg !201
  %mgr106 = load ptr, ptr %mgr, align 8, !dbg !201
  %v.i64107 = ptrtoint ptr %mgr106 to i64, !dbg !201
  %s.ptr108 = inttoptr i64 %v.i64107 to ptr, !dbg !201
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr108, i32 0, i32 6, !dbg !201
  store i64 %exits105, ptr %field109, align 8, !dbg !201
  %signals110 = load i64, ptr %signals, align 8, !dbg !202
  %mgr111 = load ptr, ptr %mgr, align 8, !dbg !202
  %v.i64112 = ptrtoint ptr %mgr111 to i64, !dbg !202
  %s.ptr113 = inttoptr i64 %v.i64112 to ptr, !dbg !202
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr113, i32 0, i32 7, !dbg !202
  store i64 %signals110, ptr %field114, align 8, !dbg !202
  %found115 = load i64, ptr %found, align 8, !dbg !203
  %r.i1 = trunc i64 %found115 to i1, !dbg !203
  ret i1 %r.i1, !dbg !203

and.rhs:                                          ; preds = %for.body
  %mgr61 = load ptr, ptr %mgr, align 8, !dbg !193
  %v.i6462 = ptrtoint ptr %mgr61 to i64, !dbg !193
  %s.ptr63 = inttoptr i64 %v.i6462 to ptr, !dbg !193
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 3, !dbg !193
  %worker_states = load i64, ptr %field64, align 8, !dbg !193
  %i65 = load i64, ptr %i, align 8, !dbg !193
  %idx66 = call i64 @List.__index(i64 %worker_states, i64 %i65), !dbg !193
  %eq67 = icmp eq i64 %idx66, %call8, !dbg !193
  %eq.i6468 = zext i1 %eq67 to i64, !dbg !193
  %and.r = trunc i64 %eq.i6468 to i1, !dbg !193
  br label %and.merge, !dbg !193

and.merge:                                        ; preds = %and.rhs, %for.body
  %and = phi i64 [ 0, %for.body ], [ %eq.i6468, %and.rhs ], !dbg !193
  %cond = trunc i64 %and to i1, !dbg !193
  br i1 %cond, label %then, label %else, !dbg !193

then:                                             ; preds = %and.merge
  %states69 = load i64, ptr %states, align 8, !dbg !193
  %call70 = call i64 @List.push(i64 %states69, i64 %call7), !dbg !193
  store i64 1, ptr %found, align 8, !dbg !195
  br label %merge, !dbg !195

else:                                             ; preds = %and.merge
  %states71 = load i64, ptr %states, align 8, !dbg !195
  %mgr72 = load ptr, ptr %mgr, align 8, !dbg !195
  %v.i6473 = ptrtoint ptr %mgr72 to i64, !dbg !195
  %s.ptr74 = inttoptr i64 %v.i6473 to ptr, !dbg !195
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 3, !dbg !195
  %worker_states76 = load i64, ptr %field75, align 8, !dbg !195
  %i77 = load i64, ptr %i, align 8, !dbg !195
  %idx78 = call i64 @List.__index(i64 %worker_states76, i64 %i77), !dbg !195
  %call79 = call i64 @List.push(i64 %states71, i64 %idx78), !dbg !195
  br label %merge, !dbg !195

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ %call79, %else ], !dbg !195
  br label %for.inc, !dbg !195
}

define internal ptr @apply_worker_failure(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !204 {
entry:
  %mgr = alloca ptr, align 8, !dbg !203
  store ptr %0, ptr %mgr, align 8, !dbg !203
  %worker_id = alloca i64, align 8, !dbg !203
  store i64 %1, ptr %worker_id, align 8, !dbg !203
  %ok_state = alloca i64, align 8, !dbg !203
  store i64 %2, ptr %ok_state, align 8, !dbg !203
  %signal = alloca i64, align 8, !dbg !203
  store i64 %3, ptr %signal, align 8, !dbg !203
  %ids = alloca i64, align 8, !dbg !223
  %call = call i64 @List.new(), !dbg !223
  store i64 %call, ptr %ids, align 8, !dbg !223
    #dbg_declare(ptr %ids, !206, !DIExpression(), !224)
  %pids = alloca i64, align 8, !dbg !225
  %call1 = call i64 @List.new(), !dbg !225
  store i64 %call1, ptr %pids, align 8, !dbg !225
    #dbg_declare(ptr %pids, !207, !DIExpression(), !226)
  %states = alloca i64, align 8, !dbg !227
  %call2 = call i64 @List.new(), !dbg !227
  store i64 %call2, ptr %states, align 8, !dbg !227
    #dbg_declare(ptr %states, !208, !DIExpression(), !228)
  %restarts = alloca i64, align 8, !dbg !229
  %call3 = call i64 @List.new(), !dbg !229
  store i64 %call3, ptr %restarts, align 8, !dbg !229
    #dbg_declare(ptr %restarts, !209, !DIExpression(), !230)
  %calls = alloca i64, align 8, !dbg !231
  %call4 = call i64 @List.new(), !dbg !231
  store i64 %call4, ptr %calls, align 8, !dbg !231
    #dbg_declare(ptr %calls, !210, !DIExpression(), !232)
  %exits = alloca i64, align 8, !dbg !233
  %call5 = call i64 @List.new(), !dbg !233
  store i64 %call5, ptr %exits, align 8, !dbg !233
    #dbg_declare(ptr %exits, !211, !DIExpression(), !234)
  %signals = alloca i64, align 8, !dbg !235
  %call6 = call i64 @List.new(), !dbg !235
  store i64 %call6, ptr %signals, align 8, !dbg !235
    #dbg_declare(ptr %signals, !212, !DIExpression(), !236)
  %exceeded = alloca i64, align 8, !dbg !237
  store i64 0, ptr %exceeded, align 8, !dbg !237
    #dbg_declare(ptr %exceeded, !213, !DIExpression(), !238)
  %rejected = alloca i64, align 8, !dbg !239
  store i64 0, ptr %rejected, align 8, !dbg !239
    #dbg_declare(ptr %rejected, !214, !DIExpression(), !240)
  %call7 = call i64 @worker_state_code(ptr inttoptr (i64 1 to ptr)), !dbg !241
  %busy_code = alloca i64, align 8, !dbg !241
  store i64 %call7, ptr %busy_code, align 8, !dbg !241
    #dbg_declare(ptr %busy_code, !215, !DIExpression(), !242)
  %call8 = call i64 @worker_state_code(ptr inttoptr (i64 2 to ptr)), !dbg !243
  %crashed_code = alloca i64, align 8, !dbg !243
  store i64 %call8, ptr %crashed_code, align 8, !dbg !243
    #dbg_declare(ptr %crashed_code, !216, !DIExpression(), !244)
  %call9 = call i64 @worker_state_code(ptr inttoptr (i64 4 to ptr)), !dbg !245
  %terminated_code = alloca i64, align 8, !dbg !245
  store i64 %call9, ptr %terminated_code, align 8, !dbg !245
    #dbg_declare(ptr %terminated_code, !217, !DIExpression(), !246)
  %ok_state10 = load i64, ptr %ok_state, align 8, !dbg !247
  %a.ptr = inttoptr i64 %ok_state10 to ptr, !dbg !247
  %call11 = call i64 @worker_state_code(ptr %a.ptr), !dbg !247
  %ok_code = alloca i64, align 8, !dbg !247
  store i64 %call11, ptr %ok_code, align 8, !dbg !247
    #dbg_declare(ptr %ok_code, !218, !DIExpression(), !248)
  %mgr12 = load ptr, ptr %mgr, align 8, !dbg !249
  %v.i64 = ptrtoint ptr %mgr12 to i64, !dbg !249
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !249
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !249
  %worker_ids = load i64, ptr %field, align 8, !dbg !249
  %call13 = call i64 @List.len(i64 %worker_ids), !dbg !249
  %i = alloca i64, align 8, !dbg !249
  store i64 0, ptr %i, align 8, !dbg !249
  br label %for.cond, !dbg !249

for.cond:                                         ; preds = %for.inc, %entry
  %i14 = load i64, ptr %i, align 8, !dbg !249
  %cmp = icmp slt i64 %i14, %call13, !dbg !249
  br i1 %cmp, label %for.body, label %for.end, !dbg !249

for.body:                                         ; preds = %for.cond
  %mgr15 = load ptr, ptr %mgr, align 8, !dbg !250
  %v.i6416 = ptrtoint ptr %mgr15 to i64, !dbg !250
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !250
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 1, !dbg !250
  %worker_ids19 = load i64, ptr %field18, align 8, !dbg !250
  %i20 = load i64, ptr %i, align 8, !dbg !250
  %idx = call i64 @List.__index(i64 %worker_ids19, i64 %i20), !dbg !250
  %id = alloca i64, align 8, !dbg !250
  store i64 %idx, ptr %id, align 8, !dbg !250
    #dbg_declare(ptr %id, !219, !DIExpression(), !251)
  %mgr21 = load ptr, ptr %mgr, align 8, !dbg !252
  %v.i6422 = ptrtoint ptr %mgr21 to i64, !dbg !252
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !252
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 3, !dbg !252
  %worker_states = load i64, ptr %field24, align 8, !dbg !252
  %i25 = load i64, ptr %i, align 8, !dbg !252
  %idx26 = call i64 @List.__index(i64 %worker_states, i64 %i25), !dbg !252
  %state = alloca i64, align 8, !dbg !252
  store i64 %idx26, ptr %state, align 8, !dbg !252
    #dbg_declare(ptr %state, !220, !DIExpression(), !253)
  %mgr27 = load ptr, ptr %mgr, align 8, !dbg !254
  %v.i6428 = ptrtoint ptr %mgr27 to i64, !dbg !254
  %s.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !254
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 4, !dbg !254
  %worker_restart_counts = load i64, ptr %field30, align 8, !dbg !254
  %i31 = load i64, ptr %i, align 8, !dbg !254
  %idx32 = call i64 @List.__index(i64 %worker_restart_counts, i64 %i31), !dbg !254
  %rc = alloca i64, align 8, !dbg !254
  store i64 %idx32, ptr %rc, align 8, !dbg !254
    #dbg_declare(ptr %rc, !221, !DIExpression(), !255)
  %ids33 = load i64, ptr %ids, align 8, !dbg !254
  %call34 = call i64 @List.push(i64 %ids33, i64 %idx), !dbg !254
  %calls35 = load i64, ptr %calls, align 8, !dbg !254
  %mgr36 = load ptr, ptr %mgr, align 8, !dbg !254
  %v.i6437 = ptrtoint ptr %mgr36 to i64, !dbg !254
  %s.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !254
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 5, !dbg !254
  %worker_call_counts = load i64, ptr %field39, align 8, !dbg !254
  %i40 = load i64, ptr %i, align 8, !dbg !254
  %idx41 = call i64 @List.__index(i64 %worker_call_counts, i64 %i40), !dbg !254
  %call42 = call i64 @List.push(i64 %calls35, i64 %idx41), !dbg !254
  %exits43 = load i64, ptr %exits, align 8, !dbg !254
  %mgr44 = load ptr, ptr %mgr, align 8, !dbg !254
  %v.i6445 = ptrtoint ptr %mgr44 to i64, !dbg !254
  %s.ptr46 = inttoptr i64 %v.i6445 to ptr, !dbg !254
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 6, !dbg !254
  %worker_last_exit_codes = load i64, ptr %field47, align 8, !dbg !254
  %i48 = load i64, ptr %i, align 8, !dbg !254
  %idx49 = call i64 @List.__index(i64 %worker_last_exit_codes, i64 %i48), !dbg !254
  %call50 = call i64 @List.push(i64 %exits43, i64 %idx49), !dbg !254
  %worker_id51 = load i64, ptr %worker_id, align 8, !dbg !254
  %eq = icmp eq i64 %idx, %worker_id51, !dbg !254
  %eq.i64 = zext i1 %eq to i64, !dbg !254
  %cond = trunc i64 %eq.i64 to i1, !dbg !254
  br i1 %cond, label %then, label %else, !dbg !254

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !256
  %i.next = add i64 %i.cur, 1, !dbg !256
  store i64 %i.next, ptr %i, align 8, !dbg !256
  br label %for.cond, !dbg !256

for.end:                                          ; preds = %for.cond
  %rejected151 = load i64, ptr %rejected, align 8, !dbg !256
  %cond152 = trunc i64 %rejected151 to i1, !dbg !256
  br i1 %cond152, label %then153, label %else154, !dbg !256

then:                                             ; preds = %for.body
  %eq52 = icmp eq i64 %idx26, %call7, !dbg !254
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !254
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !254
  br i1 %cond54, label %then55, label %else56, !dbg !254

else:                                             ; preds = %for.body
  %pids128 = load i64, ptr %pids, align 8, !dbg !256
  %mgr129 = load ptr, ptr %mgr, align 8, !dbg !256
  %v.i64130 = ptrtoint ptr %mgr129 to i64, !dbg !256
  %s.ptr131 = inttoptr i64 %v.i64130 to ptr, !dbg !256
  %field132 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr131, i32 0, i32 2, !dbg !256
  %worker_pids133 = load i64, ptr %field132, align 8, !dbg !256
  %i134 = load i64, ptr %i, align 8, !dbg !256
  %idx135 = call i64 @List.__index(i64 %worker_pids133, i64 %i134), !dbg !256
  %call136 = call i64 @List.push(i64 %pids128, i64 %idx135), !dbg !256
  %states137 = load i64, ptr %states, align 8, !dbg !256
  %call138 = call i64 @List.push(i64 %states137, i64 %idx26), !dbg !256
  %restarts139 = load i64, ptr %restarts, align 8, !dbg !256
  %call140 = call i64 @List.push(i64 %restarts139, i64 %idx32), !dbg !256
  %signals141 = load i64, ptr %signals, align 8, !dbg !256
  %mgr142 = load ptr, ptr %mgr, align 8, !dbg !256
  %v.i64143 = ptrtoint ptr %mgr142 to i64, !dbg !256
  %s.ptr144 = inttoptr i64 %v.i64143 to ptr, !dbg !256
  %field145 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr144, i32 0, i32 7, !dbg !256
  %worker_last_signals146 = load i64, ptr %field145, align 8, !dbg !256
  %i147 = load i64, ptr %i, align 8, !dbg !256
  %idx148 = call i64 @List.__index(i64 %worker_last_signals146, i64 %i147), !dbg !256
  %call149 = call i64 @List.push(i64 %signals141, i64 %idx148), !dbg !256
  br label %merge, !dbg !256

merge:                                            ; preds = %else, %merge57
  %ifval150 = phi i64 [ %ifval127, %merge57 ], [ %call149, %else ], !dbg !256
  br label %for.inc, !dbg !256

then55:                                           ; preds = %then
  %add = add i64 %idx32, 1, !dbg !257
  %next_rc = alloca i64, align 8, !dbg !257
  store i64 %add, ptr %next_rc, align 8, !dbg !257
    #dbg_declare(ptr %next_rc, !222, !DIExpression(), !258)
  %mgr58 = load ptr, ptr %mgr, align 8, !dbg !257
  %v.i6459 = ptrtoint ptr %mgr58 to i64, !dbg !257
  %s.ptr60 = inttoptr i64 %v.i6459 to ptr, !dbg !257
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 8, !dbg !257
  %config = load i64, ptr %field61, align 8, !dbg !257
  %s.ptr62 = inttoptr i64 %config to ptr, !dbg !257
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 5, !dbg !257
  %restart_on_crash = load i64, ptr %field63, align 8, !dbg !257
  %cond64 = trunc i64 %restart_on_crash to i1, !dbg !257
  br i1 %cond64, label %then65, label %else66, !dbg !257

else56:                                           ; preds = %then
  %pids107 = load i64, ptr %pids, align 8, !dbg !259
  %mgr108 = load ptr, ptr %mgr, align 8, !dbg !259
  %v.i64109 = ptrtoint ptr %mgr108 to i64, !dbg !259
  %s.ptr110 = inttoptr i64 %v.i64109 to ptr, !dbg !259
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr110, i32 0, i32 2, !dbg !259
  %worker_pids = load i64, ptr %field111, align 8, !dbg !259
  %i112 = load i64, ptr %i, align 8, !dbg !259
  %idx113 = call i64 @List.__index(i64 %worker_pids, i64 %i112), !dbg !259
  %call114 = call i64 @List.push(i64 %pids107, i64 %idx113), !dbg !259
  %states115 = load i64, ptr %states, align 8, !dbg !259
  %call116 = call i64 @List.push(i64 %states115, i64 %idx26), !dbg !259
  %restarts117 = load i64, ptr %restarts, align 8, !dbg !259
  %call118 = call i64 @List.push(i64 %restarts117, i64 %idx32), !dbg !259
  %signals119 = load i64, ptr %signals, align 8, !dbg !259
  %mgr120 = load ptr, ptr %mgr, align 8, !dbg !259
  %v.i64121 = ptrtoint ptr %mgr120 to i64, !dbg !259
  %s.ptr122 = inttoptr i64 %v.i64121 to ptr, !dbg !259
  %field123 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr122, i32 0, i32 7, !dbg !259
  %worker_last_signals = load i64, ptr %field123, align 8, !dbg !259
  %i124 = load i64, ptr %i, align 8, !dbg !259
  %idx125 = call i64 @List.__index(i64 %worker_last_signals, i64 %i124), !dbg !259
  %call126 = call i64 @List.push(i64 %signals119, i64 %idx125), !dbg !259
  store i64 1, ptr %rejected, align 8, !dbg !256
  br label %merge57, !dbg !256

merge57:                                          ; preds = %else56, %merge67
  %ifval127 = phi i64 [ %ifval106, %merge67 ], [ 1, %else56 ], !dbg !256
  br label %merge, !dbg !256

then65:                                           ; preds = %then55
  %mgr68 = load ptr, ptr %mgr, align 8, !dbg !257
  %v.i6469 = ptrtoint ptr %mgr68 to i64, !dbg !257
  %s.ptr70 = inttoptr i64 %v.i6469 to ptr, !dbg !257
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 8, !dbg !257
  %config72 = load i64, ptr %field71, align 8, !dbg !257
  %s.ptr73 = inttoptr i64 %config72 to ptr, !dbg !257
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 6, !dbg !257
  %max_restarts = load i64, ptr %field74, align 8, !dbg !257
  %gt = icmp sgt i64 %add, %max_restarts, !dbg !257
  %gt.i64 = zext i1 %gt to i64, !dbg !257
  %cond75 = trunc i64 %gt.i64 to i1, !dbg !257
  br i1 %cond75, label %then76, label %else77, !dbg !257

else66:                                           ; preds = %then55
  %pids97 = load i64, ptr %pids, align 8, !dbg !259
  %call98 = call i64 @List.push(i64 %pids97, i64 0), !dbg !259
  %states99 = load i64, ptr %states, align 8, !dbg !259
  %call100 = call i64 @List.push(i64 %states99, i64 %call8), !dbg !259
  %restarts101 = load i64, ptr %restarts, align 8, !dbg !259
  %call102 = call i64 @List.push(i64 %restarts101, i64 %idx32), !dbg !259
  %signals103 = load i64, ptr %signals, align 8, !dbg !259
  %signal104 = load i64, ptr %signal, align 8, !dbg !259
  %call105 = call i64 @List.push(i64 %signals103, i64 %signal104), !dbg !259
  br label %merge67, !dbg !259

merge67:                                          ; preds = %else66, %merge78
  %ifval106 = phi i64 [ %ifval, %merge78 ], [ %call105, %else66 ], !dbg !259
  br label %merge57, !dbg !259

then76:                                           ; preds = %then65
  %pids79 = load i64, ptr %pids, align 8, !dbg !257
  %call80 = call i64 @List.push(i64 %pids79, i64 0), !dbg !257
  %states81 = load i64, ptr %states, align 8, !dbg !257
  %call82 = call i64 @List.push(i64 %states81, i64 %call9), !dbg !257
  %restarts83 = load i64, ptr %restarts, align 8, !dbg !257
  %call84 = call i64 @List.push(i64 %restarts83, i64 %add), !dbg !257
  %signals85 = load i64, ptr %signals, align 8, !dbg !257
  %signal86 = load i64, ptr %signal, align 8, !dbg !257
  %call87 = call i64 @List.push(i64 %signals85, i64 %signal86), !dbg !257
  store i64 1, ptr %exceeded, align 8, !dbg !259
  br label %merge78, !dbg !259

else77:                                           ; preds = %then65
  %pids88 = load i64, ptr %pids, align 8, !dbg !259
  %call89 = call i64 @List.push(i64 %pids88, i64 0), !dbg !259
  %states90 = load i64, ptr %states, align 8, !dbg !259
  %call91 = call i64 @List.push(i64 %states90, i64 %call11), !dbg !259
  %restarts92 = load i64, ptr %restarts, align 8, !dbg !259
  %call93 = call i64 @List.push(i64 %restarts92, i64 %add), !dbg !259
  %signals94 = load i64, ptr %signals, align 8, !dbg !259
  %signal95 = load i64, ptr %signal, align 8, !dbg !259
  %call96 = call i64 @List.push(i64 %signals94, i64 %signal95), !dbg !259
  br label %merge78, !dbg !259

merge78:                                          ; preds = %else77, %then76
  %ifval = phi i64 [ 1, %then76 ], [ %call96, %else77 ], !dbg !259
  br label %merge67, !dbg !259

then153:                                          ; preds = %for.end
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !260
  %field156 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !260
  store i64 0, ptr %field156, align 8, !dbg !260
  %field157 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !260
  store i64 7, ptr %field157, align 8, !dbg !260
  %field158 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !260
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %field158, align 8, !dbg !260
  %worker_id159 = load i64, ptr %worker_id, align 8, !dbg !260
  %field160 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !260
  store i64 %worker_id159, ptr %field160, align 8, !dbg !260
  %field161 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !260
  store i64 0, ptr %field161, align 8, !dbg !260
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !260
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !260
  ret ptr %ret.ptr, !dbg !260

else154:                                          ; preds = %for.end
  br label %merge155, !dbg !260

merge155:                                         ; preds = %else154
  %ids162 = load i64, ptr %ids, align 8, !dbg !261
  %mgr163 = load ptr, ptr %mgr, align 8, !dbg !261
  %v.i64164 = ptrtoint ptr %mgr163 to i64, !dbg !261
  %s.ptr165 = inttoptr i64 %v.i64164 to ptr, !dbg !261
  %field166 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr165, i32 0, i32 1, !dbg !261
  store i64 %ids162, ptr %field166, align 8, !dbg !261
  %pids167 = load i64, ptr %pids, align 8, !dbg !262
  %mgr168 = load ptr, ptr %mgr, align 8, !dbg !262
  %v.i64169 = ptrtoint ptr %mgr168 to i64, !dbg !262
  %s.ptr170 = inttoptr i64 %v.i64169 to ptr, !dbg !262
  %field171 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr170, i32 0, i32 2, !dbg !262
  store i64 %pids167, ptr %field171, align 8, !dbg !262
  %states172 = load i64, ptr %states, align 8, !dbg !263
  %mgr173 = load ptr, ptr %mgr, align 8, !dbg !263
  %v.i64174 = ptrtoint ptr %mgr173 to i64, !dbg !263
  %s.ptr175 = inttoptr i64 %v.i64174 to ptr, !dbg !263
  %field176 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr175, i32 0, i32 3, !dbg !263
  store i64 %states172, ptr %field176, align 8, !dbg !263
  %restarts177 = load i64, ptr %restarts, align 8, !dbg !264
  %mgr178 = load ptr, ptr %mgr, align 8, !dbg !264
  %v.i64179 = ptrtoint ptr %mgr178 to i64, !dbg !264
  %s.ptr180 = inttoptr i64 %v.i64179 to ptr, !dbg !264
  %field181 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr180, i32 0, i32 4, !dbg !264
  store i64 %restarts177, ptr %field181, align 8, !dbg !264
  %calls182 = load i64, ptr %calls, align 8, !dbg !265
  %mgr183 = load ptr, ptr %mgr, align 8, !dbg !265
  %v.i64184 = ptrtoint ptr %mgr183 to i64, !dbg !265
  %s.ptr185 = inttoptr i64 %v.i64184 to ptr, !dbg !265
  %field186 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr185, i32 0, i32 5, !dbg !265
  store i64 %calls182, ptr %field186, align 8, !dbg !265
  %exits187 = load i64, ptr %exits, align 8, !dbg !266
  %mgr188 = load ptr, ptr %mgr, align 8, !dbg !266
  %v.i64189 = ptrtoint ptr %mgr188 to i64, !dbg !266
  %s.ptr190 = inttoptr i64 %v.i64189 to ptr, !dbg !266
  %field191 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr190, i32 0, i32 6, !dbg !266
  store i64 %exits187, ptr %field191, align 8, !dbg !266
  %signals192 = load i64, ptr %signals, align 8, !dbg !267
  %mgr193 = load ptr, ptr %mgr, align 8, !dbg !267
  %v.i64194 = ptrtoint ptr %mgr193 to i64, !dbg !267
  %s.ptr195 = inttoptr i64 %v.i64194 to ptr, !dbg !267
  %field196 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr195, i32 0, i32 7, !dbg !267
  store i64 %signals192, ptr %field196, align 8, !dbg !267
  %exceeded197 = load i64, ptr %exceeded, align 8, !dbg !267
  %cond198 = trunc i64 %exceeded197 to i1, !dbg !267
  br i1 %cond198, label %then199, label %else200, !dbg !267

then199:                                          ; preds = %merge155
  %struct202 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !268
  %field203 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct202, i32 0, i32 0, !dbg !268
  store i64 0, ptr %field203, align 8, !dbg !268
  %field204 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct202, i32 0, i32 1, !dbg !268
  store i64 6, ptr %field204, align 8, !dbg !268
  %field205 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct202, i32 0, i32 2, !dbg !268
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %field205, align 8, !dbg !268
  %worker_id206 = load i64, ptr %worker_id, align 8, !dbg !268
  %field207 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct202, i32 0, i32 3, !dbg !268
  store i64 %worker_id206, ptr %field207, align 8, !dbg !268
  %field208 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct202, i32 0, i32 4, !dbg !268
  store i64 0, ptr %field208, align 8, !dbg !268
  %struct.i64209 = ptrtoint ptr %struct202 to i64, !dbg !268
  %ret.ptr210 = inttoptr i64 %struct.i64209 to ptr, !dbg !268
  ret ptr %ret.ptr210, !dbg !268

else200:                                          ; preds = %merge155
  br label %merge201, !dbg !268

merge201:                                         ; preds = %else200
  %struct211 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !269
  %field212 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct211, i32 0, i32 0, !dbg !269
  store i64 0, ptr %field212, align 8, !dbg !269
  %field213 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct211, i32 0, i32 1, !dbg !269
  store i64 1, ptr %field213, align 8, !dbg !269
  %field214 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct211, i32 0, i32 2, !dbg !269
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %field214, align 8, !dbg !269
  %worker_id215 = load i64, ptr %worker_id, align 8, !dbg !269
  %field216 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct211, i32 0, i32 3, !dbg !269
  store i64 %worker_id215, ptr %field216, align 8, !dbg !269
  %field217 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct211, i32 0, i32 4, !dbg !269
  store i64 0, ptr %field217, align 8, !dbg !269
  %struct.i64218 = ptrtoint ptr %struct211 to i64, !dbg !269
  %ret.ptr219 = inttoptr i64 %struct.i64218 to ptr, !dbg !269
  ret ptr %ret.ptr219, !dbg !269
}

define ptr @process_ffi_handle_crash(ptr %0, i64 %1, i64 %2) !dbg !270 {
entry:
  %mgr = alloca ptr, align 8, !dbg !269
  store ptr %0, ptr %mgr, align 8, !dbg !269
  %worker_id = alloca i64, align 8, !dbg !269
  store i64 %1, ptr %worker_id, align 8, !dbg !269
  %signal = alloca i64, align 8, !dbg !269
  store i64 %2, ptr %signal, align 8, !dbg !269
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !273
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !273
  %worker_id2 = load i64, ptr %worker_id, align 8, !dbg !273
  %signal3 = load i64, ptr %signal, align 8, !dbg !273
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !273
  %call = call ptr @apply_worker_failure(ptr %a.ptr, i64 %worker_id2, ptr inttoptr (i64 3 to ptr), i64 %signal3), !dbg !273
  %r.nat = ptrtoint ptr %call to i64, !dbg !273
  %r = alloca i64, align 8, !dbg !273
  store i64 %r.nat, ptr %r, align 8, !dbg !273
    #dbg_declare(ptr %r, !272, !DIExpression(), !274)
  %s.ptr = inttoptr i64 %r.nat to ptr, !dbg !273
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !273
  %error_kind = load i64, ptr %field, align 8, !dbg !273
  %match.res = alloca i64, align 8, !dbg !273
  store i64 0, ptr %match.res, align 8, !dbg !273
  %tag = and i64 %error_kind, 255, !dbg !273
  %match.cmp = icmp eq i64 %tag, 7, !dbg !273
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !273

match.end:                                        ; preds = %match.arm4
  %match.val = load i64, ptr %match.res, align 8, !dbg !275
  %mgr5 = load ptr, ptr %mgr, align 8, !dbg !276
  %v.i646 = ptrtoint ptr %mgr5 to i64, !dbg !276
  %s.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !276
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 12, !dbg !276
  %total_crashes = load i64, ptr %field8, align 8, !dbg !276
  %add = add i64 %total_crashes, 1, !dbg !276
  %mgr9 = load ptr, ptr %mgr, align 8, !dbg !276
  %v.i6410 = ptrtoint ptr %mgr9 to i64, !dbg !276
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !276
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 12, !dbg !276
  store i64 %add, ptr %field12, align 8, !dbg !276
  %ret.ptr13 = inttoptr i64 %r.nat to ptr, !dbg !277
  ret ptr %ret.ptr13, !dbg !277

match.arm:                                        ; preds = %entry
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !275
  ret ptr %ret.ptr, !dbg !275

match.next:                                       ; preds = %entry
  br label %match.arm4, !dbg !275

match.arm4:                                       ; preds = %match.next
  br label %match.end, !dbg !275
}

define i1 @process_ffi_restart_worker(ptr %0, i64 %1) !dbg !278 {
entry:
  %mgr = alloca ptr, align 8, !dbg !277
  store ptr %0, ptr %mgr, align 8, !dbg !277
  %worker_id = alloca i64, align 8, !dbg !277
  store i64 %1, ptr %worker_id, align 8, !dbg !277
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !277
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !277
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !277
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !277
  %config = load i64, ptr %field, align 8, !dbg !277
  %s.ptr2 = inttoptr i64 %config to ptr, !dbg !277
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 5, !dbg !277
  %restart_on_crash = load i64, ptr %field3, align 8, !dbg !277
  %not.cmp = icmp eq i64 %restart_on_crash, 0, !dbg !277
  %not = zext i1 %not.cmp to i64, !dbg !277
  %cond = trunc i64 %not to i1, !dbg !277
  br i1 %cond, label %then, label %else, !dbg !277

then:                                             ; preds = %entry
  ret i1 false, !dbg !293

else:                                             ; preds = %entry
  br label %merge, !dbg !293

merge:                                            ; preds = %else
  %ids = alloca i64, align 8, !dbg !294
  %call = call i64 @List.new(), !dbg !294
  store i64 %call, ptr %ids, align 8, !dbg !294
    #dbg_declare(ptr %ids, !280, !DIExpression(), !295)
  %pids = alloca i64, align 8, !dbg !296
  %call4 = call i64 @List.new(), !dbg !296
  store i64 %call4, ptr %pids, align 8, !dbg !296
    #dbg_declare(ptr %pids, !281, !DIExpression(), !297)
  %states = alloca i64, align 8, !dbg !298
  %call5 = call i64 @List.new(), !dbg !298
  store i64 %call5, ptr %states, align 8, !dbg !298
    #dbg_declare(ptr %states, !282, !DIExpression(), !299)
  %restarts = alloca i64, align 8, !dbg !300
  %call6 = call i64 @List.new(), !dbg !300
  store i64 %call6, ptr %restarts, align 8, !dbg !300
    #dbg_declare(ptr %restarts, !283, !DIExpression(), !301)
  %calls = alloca i64, align 8, !dbg !302
  %call7 = call i64 @List.new(), !dbg !302
  store i64 %call7, ptr %calls, align 8, !dbg !302
    #dbg_declare(ptr %calls, !284, !DIExpression(), !303)
  %exits = alloca i64, align 8, !dbg !304
  %call8 = call i64 @List.new(), !dbg !304
  store i64 %call8, ptr %exits, align 8, !dbg !304
    #dbg_declare(ptr %exits, !285, !DIExpression(), !305)
  %signals = alloca i64, align 8, !dbg !306
  %call9 = call i64 @List.new(), !dbg !306
  store i64 %call9, ptr %signals, align 8, !dbg !306
    #dbg_declare(ptr %signals, !286, !DIExpression(), !307)
  %restarted = alloca i64, align 8, !dbg !308
  store i64 0, ptr %restarted, align 8, !dbg !308
    #dbg_declare(ptr %restarted, !287, !DIExpression(), !309)
  %call10 = call i64 @worker_state_code(ptr null), !dbg !310
  %idle_code = alloca i64, align 8, !dbg !310
  store i64 %call10, ptr %idle_code, align 8, !dbg !310
    #dbg_declare(ptr %idle_code, !288, !DIExpression(), !311)
  %call11 = call i64 @worker_state_code(ptr inttoptr (i64 2 to ptr)), !dbg !312
  %crashed_code = alloca i64, align 8, !dbg !312
  store i64 %call11, ptr %crashed_code, align 8, !dbg !312
    #dbg_declare(ptr %crashed_code, !289, !DIExpression(), !313)
  %call12 = call i64 @worker_state_code(ptr inttoptr (i64 3 to ptr)), !dbg !314
  %restarting_code = alloca i64, align 8, !dbg !314
  store i64 %call12, ptr %restarting_code, align 8, !dbg !314
    #dbg_declare(ptr %restarting_code, !290, !DIExpression(), !315)
  %mgr13 = load ptr, ptr %mgr, align 8, !dbg !316
  %v.i6414 = ptrtoint ptr %mgr13 to i64, !dbg !316
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !316
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 1, !dbg !316
  %worker_ids = load i64, ptr %field16, align 8, !dbg !316
  %call17 = call i64 @List.len(i64 %worker_ids), !dbg !316
  %i = alloca i64, align 8, !dbg !316
  store i64 0, ptr %i, align 8, !dbg !316
  br label %for.cond, !dbg !316

for.cond:                                         ; preds = %for.inc, %merge
  %i18 = load i64, ptr %i, align 8, !dbg !316
  %cmp = icmp slt i64 %i18, %call17, !dbg !316
  br i1 %cmp, label %for.body, label %for.end, !dbg !316

for.body:                                         ; preds = %for.cond
  %mgr19 = load ptr, ptr %mgr, align 8, !dbg !317
  %v.i6420 = ptrtoint ptr %mgr19 to i64, !dbg !317
  %s.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !317
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 1, !dbg !317
  %worker_ids23 = load i64, ptr %field22, align 8, !dbg !317
  %i24 = load i64, ptr %i, align 8, !dbg !317
  %idx = call i64 @List.__index(i64 %worker_ids23, i64 %i24), !dbg !317
  %id = alloca i64, align 8, !dbg !317
  store i64 %idx, ptr %id, align 8, !dbg !317
    #dbg_declare(ptr %id, !291, !DIExpression(), !318)
  %mgr25 = load ptr, ptr %mgr, align 8, !dbg !319
  %v.i6426 = ptrtoint ptr %mgr25 to i64, !dbg !319
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !319
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 3, !dbg !319
  %worker_states = load i64, ptr %field28, align 8, !dbg !319
  %i29 = load i64, ptr %i, align 8, !dbg !319
  %idx30 = call i64 @List.__index(i64 %worker_states, i64 %i29), !dbg !319
  %state = alloca i64, align 8, !dbg !319
  store i64 %idx30, ptr %state, align 8, !dbg !319
    #dbg_declare(ptr %state, !292, !DIExpression(), !320)
  %ids31 = load i64, ptr %ids, align 8, !dbg !319
  %call32 = call i64 @List.push(i64 %ids31, i64 %idx), !dbg !319
  %pids33 = load i64, ptr %pids, align 8, !dbg !319
  %mgr34 = load ptr, ptr %mgr, align 8, !dbg !319
  %v.i6435 = ptrtoint ptr %mgr34 to i64, !dbg !319
  %s.ptr36 = inttoptr i64 %v.i6435 to ptr, !dbg !319
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 2, !dbg !319
  %worker_pids = load i64, ptr %field37, align 8, !dbg !319
  %i38 = load i64, ptr %i, align 8, !dbg !319
  %idx39 = call i64 @List.__index(i64 %worker_pids, i64 %i38), !dbg !319
  %call40 = call i64 @List.push(i64 %pids33, i64 %idx39), !dbg !319
  %restarts41 = load i64, ptr %restarts, align 8, !dbg !319
  %mgr42 = load ptr, ptr %mgr, align 8, !dbg !319
  %v.i6443 = ptrtoint ptr %mgr42 to i64, !dbg !319
  %s.ptr44 = inttoptr i64 %v.i6443 to ptr, !dbg !319
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 4, !dbg !319
  %worker_restart_counts = load i64, ptr %field45, align 8, !dbg !319
  %i46 = load i64, ptr %i, align 8, !dbg !319
  %idx47 = call i64 @List.__index(i64 %worker_restart_counts, i64 %i46), !dbg !319
  %call48 = call i64 @List.push(i64 %restarts41, i64 %idx47), !dbg !319
  %calls49 = load i64, ptr %calls, align 8, !dbg !319
  %mgr50 = load ptr, ptr %mgr, align 8, !dbg !319
  %v.i6451 = ptrtoint ptr %mgr50 to i64, !dbg !319
  %s.ptr52 = inttoptr i64 %v.i6451 to ptr, !dbg !319
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 5, !dbg !319
  %worker_call_counts = load i64, ptr %field53, align 8, !dbg !319
  %i54 = load i64, ptr %i, align 8, !dbg !319
  %idx55 = call i64 @List.__index(i64 %worker_call_counts, i64 %i54), !dbg !319
  %call56 = call i64 @List.push(i64 %calls49, i64 %idx55), !dbg !319
  %exits57 = load i64, ptr %exits, align 8, !dbg !319
  %mgr58 = load ptr, ptr %mgr, align 8, !dbg !319
  %v.i6459 = ptrtoint ptr %mgr58 to i64, !dbg !319
  %s.ptr60 = inttoptr i64 %v.i6459 to ptr, !dbg !319
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 6, !dbg !319
  %worker_last_exit_codes = load i64, ptr %field61, align 8, !dbg !319
  %i62 = load i64, ptr %i, align 8, !dbg !319
  %idx63 = call i64 @List.__index(i64 %worker_last_exit_codes, i64 %i62), !dbg !319
  %call64 = call i64 @List.push(i64 %exits57, i64 %idx63), !dbg !319
  %signals65 = load i64, ptr %signals, align 8, !dbg !319
  %mgr66 = load ptr, ptr %mgr, align 8, !dbg !319
  %v.i6467 = ptrtoint ptr %mgr66 to i64, !dbg !319
  %s.ptr68 = inttoptr i64 %v.i6467 to ptr, !dbg !319
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 7, !dbg !319
  %worker_last_signals = load i64, ptr %field69, align 8, !dbg !319
  %i70 = load i64, ptr %i, align 8, !dbg !319
  %idx71 = call i64 @List.__index(i64 %worker_last_signals, i64 %i70), !dbg !319
  %call72 = call i64 @List.push(i64 %signals65, i64 %idx71), !dbg !319
  %worker_id73 = load i64, ptr %worker_id, align 8, !dbg !319
  %eq = icmp eq i64 %idx, %worker_id73, !dbg !319
  %eq.i64 = zext i1 %eq to i64, !dbg !319
  %and.l = trunc i64 %eq.i64 to i1, !dbg !319
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !319

for.inc:                                          ; preds = %merge81
  %i.cur = load i64, ptr %i, align 8, !dbg !321
  %i.next = add i64 %i.cur, 1, !dbg !321
  store i64 %i.next, ptr %i, align 8, !dbg !321
  br label %for.cond, !dbg !321

for.end:                                          ; preds = %for.cond
  %ids86 = load i64, ptr %ids, align 8, !dbg !322
  %mgr87 = load ptr, ptr %mgr, align 8, !dbg !322
  %v.i6488 = ptrtoint ptr %mgr87 to i64, !dbg !322
  %s.ptr89 = inttoptr i64 %v.i6488 to ptr, !dbg !322
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr89, i32 0, i32 1, !dbg !322
  store i64 %ids86, ptr %field90, align 8, !dbg !322
  %pids91 = load i64, ptr %pids, align 8, !dbg !323
  %mgr92 = load ptr, ptr %mgr, align 8, !dbg !323
  %v.i6493 = ptrtoint ptr %mgr92 to i64, !dbg !323
  %s.ptr94 = inttoptr i64 %v.i6493 to ptr, !dbg !323
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr94, i32 0, i32 2, !dbg !323
  store i64 %pids91, ptr %field95, align 8, !dbg !323
  %states96 = load i64, ptr %states, align 8, !dbg !324
  %mgr97 = load ptr, ptr %mgr, align 8, !dbg !324
  %v.i6498 = ptrtoint ptr %mgr97 to i64, !dbg !324
  %s.ptr99 = inttoptr i64 %v.i6498 to ptr, !dbg !324
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr99, i32 0, i32 3, !dbg !324
  store i64 %states96, ptr %field100, align 8, !dbg !324
  %restarts101 = load i64, ptr %restarts, align 8, !dbg !325
  %mgr102 = load ptr, ptr %mgr, align 8, !dbg !325
  %v.i64103 = ptrtoint ptr %mgr102 to i64, !dbg !325
  %s.ptr104 = inttoptr i64 %v.i64103 to ptr, !dbg !325
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr104, i32 0, i32 4, !dbg !325
  store i64 %restarts101, ptr %field105, align 8, !dbg !325
  %calls106 = load i64, ptr %calls, align 8, !dbg !326
  %mgr107 = load ptr, ptr %mgr, align 8, !dbg !326
  %v.i64108 = ptrtoint ptr %mgr107 to i64, !dbg !326
  %s.ptr109 = inttoptr i64 %v.i64108 to ptr, !dbg !326
  %field110 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr109, i32 0, i32 5, !dbg !326
  store i64 %calls106, ptr %field110, align 8, !dbg !326
  %exits111 = load i64, ptr %exits, align 8, !dbg !327
  %mgr112 = load ptr, ptr %mgr, align 8, !dbg !327
  %v.i64113 = ptrtoint ptr %mgr112 to i64, !dbg !327
  %s.ptr114 = inttoptr i64 %v.i64113 to ptr, !dbg !327
  %field115 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr114, i32 0, i32 6, !dbg !327
  store i64 %exits111, ptr %field115, align 8, !dbg !327
  %signals116 = load i64, ptr %signals, align 8, !dbg !328
  %mgr117 = load ptr, ptr %mgr, align 8, !dbg !328
  %v.i64118 = ptrtoint ptr %mgr117 to i64, !dbg !328
  %s.ptr119 = inttoptr i64 %v.i64118 to ptr, !dbg !328
  %field120 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr119, i32 0, i32 7, !dbg !328
  store i64 %signals116, ptr %field120, align 8, !dbg !328
  %restarted121 = load i64, ptr %restarted, align 8, !dbg !329
  %r.i1 = trunc i64 %restarted121 to i1, !dbg !329
  ret i1 %r.i1, !dbg !329

and.rhs:                                          ; preds = %for.body
  %eq74 = icmp eq i64 %idx30, %call11, !dbg !319
  %eq.i6475 = zext i1 %eq74 to i64, !dbg !319
  %or.l = trunc i64 %eq.i6475 to i1, !dbg !319
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !319

and.merge:                                        ; preds = %or.merge, %for.body
  %and = phi i64 [ 0, %for.body ], [ %or, %or.merge ], !dbg !319
  %cond78 = trunc i64 %and to i1, !dbg !319
  br i1 %cond78, label %then79, label %else80, !dbg !319

or.rhs:                                           ; preds = %and.rhs
  %eq76 = icmp eq i64 %idx30, %call12, !dbg !319
  %eq.i6477 = zext i1 %eq76 to i64, !dbg !319
  br label %or.merge, !dbg !319

or.merge:                                         ; preds = %or.rhs, %and.rhs
  %or = phi i64 [ 1, %and.rhs ], [ %eq.i6477, %or.rhs ], !dbg !319
  %and.r = trunc i64 %or to i1, !dbg !319
  br label %and.merge, !dbg !319

then79:                                           ; preds = %and.merge
  %states82 = load i64, ptr %states, align 8, !dbg !319
  %call83 = call i64 @List.push(i64 %states82, i64 %call10), !dbg !319
  store i64 1, ptr %restarted, align 8, !dbg !321
  br label %merge81, !dbg !321

else80:                                           ; preds = %and.merge
  %states84 = load i64, ptr %states, align 8, !dbg !321
  %call85 = call i64 @List.push(i64 %states84, i64 %idx30), !dbg !321
  br label %merge81, !dbg !321

merge81:                                          ; preds = %else80, %then79
  %ifval = phi i64 [ 1, %then79 ], [ %call85, %else80 ], !dbg !321
  br label %for.inc, !dbg !321
}

define void @process_ffi_register_descriptor(ptr %0, ptr %1) !dbg !330 {
entry:
  %mgr = alloca ptr, align 8, !dbg !329
  store ptr %0, ptr %mgr, align 8, !dbg !329
  %desc = alloca ptr, align 8, !dbg !329
  store ptr %1, ptr %desc, align 8, !dbg !329
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !329
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !329
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !329
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !329
  %descriptors = load i64, ptr %field, align 8, !dbg !329
  %desc2 = load ptr, ptr %desc, align 8, !dbg !329
  %v.i643 = ptrtoint ptr %desc2 to i64, !dbg !329
  %call = call i64 @List.push(i64 %descriptors, i64 %v.i643), !dbg !329
  ret void, !dbg !329
}

define i64 @process_ffi_descriptor_count(ptr %0) !dbg !331 {
entry:
  %mgr = alloca ptr, align 8, !dbg !329
  store ptr %0, ptr %mgr, align 8, !dbg !329
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !332
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !332
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !332
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !332
  %descriptors = load i64, ptr %field, align 8, !dbg !332
  %call = call i64 @List.len(i64 %descriptors), !dbg !332
  ret i64 %call, !dbg !332
}

define i64 @process_ffi_allocate_buffer(ptr %0, i64 %1) !dbg !333 {
entry:
  %mgr = alloca ptr, align 8, !dbg !332
  store ptr %0, ptr %mgr, align 8, !dbg !332
  %size_bytes = alloca i64, align 8, !dbg !332
  store i64 %1, ptr %size_bytes, align 8, !dbg !332
  %next_id = alloca i64, align 8, !dbg !337
  store i64 0, ptr %next_id, align 8, !dbg !337
    #dbg_declare(ptr %next_id, !335, !DIExpression(), !338)
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !339
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !339
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !339
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !339
  %buffers = load i64, ptr %field, align 8, !dbg !339
  %call = call i64 @List.len(i64 %buffers), !dbg !339
  %i = alloca i64, align 8, !dbg !339
  store i64 0, ptr %i, align 8, !dbg !339
  br label %for.cond, !dbg !339

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !339
  %cmp = icmp slt i64 %i2, %call, !dbg !339
  br i1 %cmp, label %for.body, label %for.end, !dbg !339

for.body:                                         ; preds = %for.cond
  %mgr3 = load ptr, ptr %mgr, align 8, !dbg !340
  %v.i644 = ptrtoint ptr %mgr3 to i64, !dbg !340
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !340
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 9, !dbg !340
  %buffers7 = load i64, ptr %field6, align 8, !dbg !340
  %i8 = load i64, ptr %i, align 8, !dbg !340
  %idx = call i64 @List.__index(i64 %buffers7, i64 %i8), !dbg !340
  %b = alloca i64, align 8, !dbg !340
  store i64 %idx, ptr %b, align 8, !dbg !340
    #dbg_declare(ptr %b, !336, !DIExpression(), !341)
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !340
  %fget = call i64 @IpcBuffer.__field_get_buffer_id(ptr %f.ptr), !dbg !340
  %next_id9 = load i64, ptr %next_id, align 8, !dbg !340
  %ge = icmp sge i64 %fget, %next_id9, !dbg !340
  %ge.i64 = zext i1 %ge to i64, !dbg !340
  %cond = trunc i64 %ge.i64 to i1, !dbg !340
  br i1 %cond, label %then, label %else, !dbg !340

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !342
  %i.next = add i64 %i.cur, 1, !dbg !342
  store i64 %i.next, ptr %i, align 8, !dbg !342
  br label %for.cond, !dbg !342

for.end:                                          ; preds = %for.cond
  %mgr12 = load ptr, ptr %mgr, align 8, !dbg !342
  %v.i6413 = ptrtoint ptr %mgr12 to i64, !dbg !342
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !342
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 9, !dbg !342
  %buffers16 = load i64, ptr %field15, align 8, !dbg !342
  %next_id17 = load i64, ptr %next_id, align 8, !dbg !342
  %size_bytes18 = load i64, ptr %size_bytes, align 8, !dbg !342
  %call19 = call ptr @ipc_buffer_new(i64 %next_id17, i64 %size_bytes18), !dbg !342
  %r.nat = ptrtoint ptr %call19 to i64, !dbg !342
  %call20 = call i64 @List.push(i64 %buffers16, i64 %r.nat), !dbg !342
  %next_id21 = load i64, ptr %next_id, align 8, !dbg !343
  ret i64 %next_id21, !dbg !343

then:                                             ; preds = %for.body
  %f.ptr10 = inttoptr i64 %idx to ptr, !dbg !342
  %fget11 = call i64 @IpcBuffer.__field_get_buffer_id(ptr %f.ptr10), !dbg !342
  %add = add i64 %fget11, 1, !dbg !342
  store i64 %add, ptr %next_id, align 8, !dbg !342
  br label %merge, !dbg !342

else:                                             ; preds = %for.body
  br label %merge, !dbg !342

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !342
  br label %for.inc, !dbg !342
}

define i1 @process_ffi_release_buffer(ptr %0, i64 %1) !dbg !344 {
entry:
  %mgr = alloca ptr, align 8, !dbg !343
  store ptr %0, ptr %mgr, align 8, !dbg !343
  %buffer_id = alloca i64, align 8, !dbg !343
  store i64 %1, ptr %buffer_id, align 8, !dbg !343
  %updated = alloca i64, align 8, !dbg !349
  %call = call i64 @List.new(), !dbg !349
  store i64 %call, ptr %updated, align 8, !dbg !349
    #dbg_declare(ptr %updated, !346, !DIExpression(), !350)
  %found = alloca i64, align 8, !dbg !351
  store i64 0, ptr %found, align 8, !dbg !351
    #dbg_declare(ptr %found, !347, !DIExpression(), !352)
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !353
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !353
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !353
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !353
  %buffers = load i64, ptr %field, align 8, !dbg !353
  %call2 = call i64 @List.len(i64 %buffers), !dbg !353
  %i = alloca i64, align 8, !dbg !353
  store i64 0, ptr %i, align 8, !dbg !353
  br label %for.cond, !dbg !353

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !353
  %cmp = icmp slt i64 %i3, %call2, !dbg !353
  br i1 %cmp, label %for.body, label %for.end, !dbg !353

for.body:                                         ; preds = %for.cond
  %mgr4 = load ptr, ptr %mgr, align 8, !dbg !354
  %v.i645 = ptrtoint ptr %mgr4 to i64, !dbg !354
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !354
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 9, !dbg !354
  %buffers8 = load i64, ptr %field7, align 8, !dbg !354
  %i9 = load i64, ptr %i, align 8, !dbg !354
  %idx = call i64 @List.__index(i64 %buffers8, i64 %i9), !dbg !354
  %b = alloca i64, align 8, !dbg !354
  store i64 %idx, ptr %b, align 8, !dbg !354
    #dbg_declare(ptr %b, !348, !DIExpression(), !355)
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !354
  %fget = call i64 @IpcBuffer.__field_get_buffer_id(ptr %f.ptr), !dbg !354
  %buffer_id10 = load i64, ptr %buffer_id, align 8, !dbg !354
  %eq = icmp eq i64 %fget, %buffer_id10, !dbg !354
  %eq.i64 = zext i1 %eq to i64, !dbg !354
  %cond = trunc i64 %eq.i64 to i1, !dbg !354
  br i1 %cond, label %then, label %else, !dbg !354

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !356
  %i.next = add i64 %i.cur, 1, !dbg !356
  store i64 %i.next, ptr %i, align 8, !dbg !356
  br label %for.cond, !dbg !356

for.end:                                          ; preds = %for.cond
  %updated13 = load i64, ptr %updated, align 8, !dbg !357
  %mgr14 = load ptr, ptr %mgr, align 8, !dbg !357
  %v.i6415 = ptrtoint ptr %mgr14 to i64, !dbg !357
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !357
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 9, !dbg !357
  store i64 %updated13, ptr %field17, align 8, !dbg !357
  %found18 = load i64, ptr %found, align 8, !dbg !358
  %r.i1 = trunc i64 %found18 to i1, !dbg !358
  ret i1 %r.i1, !dbg !358

then:                                             ; preds = %for.body
  store i64 1, ptr %found, align 8, !dbg !356
  br label %merge, !dbg !356

else:                                             ; preds = %for.body
  %updated11 = load i64, ptr %updated, align 8, !dbg !356
  %call12 = call i64 @List.push(i64 %updated11, i64 %idx), !dbg !356
  br label %merge, !dbg !356

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ %call12, %else ], !dbg !356
  br label %for.inc, !dbg !356
}

define i64 @process_ffi_buffer_count(ptr %0) !dbg !359 {
entry:
  %mgr = alloca ptr, align 8, !dbg !358
  store ptr %0, ptr %mgr, align 8, !dbg !358
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !360
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !360
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !360
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !360
  %buffers = load i64, ptr %field, align 8, !dbg !360
  %call = call i64 @List.len(i64 %buffers), !dbg !360
  ret i64 %call, !dbg !360
}

define i64 @ipc_buffer_write_offset(ptr %0) !dbg !361 {
entry:
  %buf = alloca ptr, align 8, !dbg !360
  store ptr %0, ptr %buf, align 8, !dbg !360
  %buf1 = load ptr, ptr %buf, align 8, !dbg !362
  %v.i64 = ptrtoint ptr %buf1 to i64, !dbg !362
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !362
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !362
  %write_offset = load i64, ptr %field, align 8, !dbg !362
  ret i64 %write_offset, !dbg !362
}

define void @ipc_buffer_reset(ptr %0) !dbg !363 {
entry:
  %buf = alloca ptr, align 8, !dbg !362
  store ptr %0, ptr %buf, align 8, !dbg !362
  %buf1 = load ptr, ptr %buf, align 8, !dbg !364
  %v.i64 = ptrtoint ptr %buf1 to i64, !dbg !364
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !364
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !364
  store i64 0, ptr %field, align 8, !dbg !364
  %buf2 = load ptr, ptr %buf, align 8, !dbg !365
  %v.i643 = ptrtoint ptr %buf2 to i64, !dbg !365
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !365
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !365
  store i64 0, ptr %field5, align 8, !dbg !365
  ret void, !dbg !365
}

define ptr @process_ffi_dispatch(ptr %0, ptr %1, ptr %2) !dbg !366 {
entry:
  %mgr = alloca ptr, align 8, !dbg !365
  store ptr %0, ptr %mgr, align 8, !dbg !365
  %func_name = alloca ptr, align 8, !dbg !365
  store ptr %1, ptr %func_name, align 8, !dbg !365
  %param_sizes = alloca i64, align 8, !dbg !365
  store ptr %2, ptr %param_sizes, align 8, !dbg !365
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !365
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !365
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !365
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !365
  %is_initialized = load i64, ptr %field, align 8, !dbg !365
  %not.cmp = icmp eq i64 %is_initialized, 0, !dbg !365
  %not = zext i1 %not.cmp to i64, !dbg !365
  %cond = trunc i64 %not to i1, !dbg !365
  br i1 %cond, label %then, label %else, !dbg !365

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !369
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !369
  store i64 0, ptr %field2, align 8, !dbg !369
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !369
  store i64 7, ptr %field3, align 8, !dbg !369
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !369
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !369
  %mgr5 = load ptr, ptr %mgr, align 8, !dbg !369
  %v.i646 = ptrtoint ptr %mgr5 to i64, !dbg !369
  %s.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !369
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 8, !dbg !369
  %config = load i64, ptr %field8, align 8, !dbg !369
  %s.ptr9 = inttoptr i64 %config to ptr, !dbg !369
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !369
  %pool_size = load i64, ptr %field10, align 8, !dbg !369
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !369
  store i64 %pool_size, ptr %field11, align 8, !dbg !369
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !369
  store i64 0, ptr %field12, align 8, !dbg !369
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !369
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !369
  ret ptr %ret.ptr, !dbg !369

else:                                             ; preds = %entry
  br label %merge, !dbg !369

merge:                                            ; preds = %else
  %mgr13 = load ptr, ptr %mgr, align 8, !dbg !370
  %v.i6414 = ptrtoint ptr %mgr13 to i64, !dbg !370
  %a.ptr = inttoptr i64 %v.i6414 to ptr, !dbg !370
  %call = call i64 @process_ffi_find_idle_worker(ptr %a.ptr), !dbg !370
  %wid = alloca i64, align 8, !dbg !370
  store i64 %call, ptr %wid, align 8, !dbg !370
    #dbg_declare(ptr %wid, !368, !DIExpression(), !371)
  %mgr15 = load ptr, ptr %mgr, align 8, !dbg !370
  %v.i6416 = ptrtoint ptr %mgr15 to i64, !dbg !370
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !370
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 8, !dbg !370
  %config19 = load i64, ptr %field18, align 8, !dbg !370
  %s.ptr20 = inttoptr i64 %config19 to ptr, !dbg !370
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 0, !dbg !370
  %pool_size22 = load i64, ptr %field21, align 8, !dbg !370
  %eq = icmp eq i64 %call, %pool_size22, !dbg !370
  %eq.i64 = zext i1 %eq to i64, !dbg !370
  %cond23 = trunc i64 %eq.i64 to i1, !dbg !370
  br i1 %cond23, label %then24, label %else25, !dbg !370

then24:                                           ; preds = %merge
  %struct27 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !372
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 0, !dbg !372
  store i64 0, ptr %field28, align 8, !dbg !372
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 1, !dbg !372
  store i64 5, ptr %field29, align 8, !dbg !372
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 2, !dbg !372
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), ptr %field30, align 8, !dbg !372
  %mgr31 = load ptr, ptr %mgr, align 8, !dbg !372
  %v.i6432 = ptrtoint ptr %mgr31 to i64, !dbg !372
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !372
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 8, !dbg !372
  %config35 = load i64, ptr %field34, align 8, !dbg !372
  %s.ptr36 = inttoptr i64 %config35 to ptr, !dbg !372
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 0, !dbg !372
  %pool_size38 = load i64, ptr %field37, align 8, !dbg !372
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 3, !dbg !372
  store i64 %pool_size38, ptr %field39, align 8, !dbg !372
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct27, i32 0, i32 4, !dbg !372
  store i64 0, ptr %field40, align 8, !dbg !372
  %struct.i6441 = ptrtoint ptr %struct27 to i64, !dbg !372
  %ret.ptr42 = inttoptr i64 %struct.i6441 to ptr, !dbg !372
  ret ptr %ret.ptr42, !dbg !372

else25:                                           ; preds = %merge
  br label %merge26, !dbg !372

merge26:                                          ; preds = %else25
  %mgr43 = load ptr, ptr %mgr, align 8, !dbg !372
  %v.i6444 = ptrtoint ptr %mgr43 to i64, !dbg !372
  %a.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !372
  %call46 = call i1 @process_ffi_mark_busy(ptr %a.ptr45, i64 %call), !dbg !372
  %p.nat = zext i1 %call46 to i64, !dbg !372
  %mgr47 = load ptr, ptr %mgr, align 8, !dbg !373
  %v.i6448 = ptrtoint ptr %mgr47 to i64, !dbg !373
  %s.ptr49 = inttoptr i64 %v.i6448 to ptr, !dbg !373
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 11, !dbg !373
  %total_calls = load i64, ptr %field50, align 8, !dbg !373
  %add = add i64 %total_calls, 1, !dbg !373
  %mgr51 = load ptr, ptr %mgr, align 8, !dbg !373
  %v.i6452 = ptrtoint ptr %mgr51 to i64, !dbg !373
  %s.ptr53 = inttoptr i64 %v.i6452 to ptr, !dbg !373
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 11, !dbg !373
  store i64 %add, ptr %field54, align 8, !dbg !373
  %struct55 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !374
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct55, i32 0, i32 0, !dbg !374
  store i64 1, ptr %field56, align 8, !dbg !374
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct55, i32 0, i32 1, !dbg !374
  store i64 0, ptr %field57, align 8, !dbg !374
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct55, i32 0, i32 2, !dbg !374
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), ptr %field58, align 8, !dbg !374
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct55, i32 0, i32 3, !dbg !374
  store i64 %call, ptr %field59, align 8, !dbg !374
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct55, i32 0, i32 4, !dbg !374
  store i64 0, ptr %field60, align 8, !dbg !374
  %struct.i6461 = ptrtoint ptr %struct55 to i64, !dbg !374
  %ret.ptr62 = inttoptr i64 %struct.i6461 to ptr, !dbg !374
  ret ptr %ret.ptr62, !dbg !374
}

define ptr @process_ffi_dispatch0(ptr %0, ptr %1) !dbg !375 {
entry:
  %mgr = alloca ptr, align 8, !dbg !374
  store ptr %0, ptr %mgr, align 8, !dbg !374
  %func_name = alloca ptr, align 8, !dbg !374
  store ptr %1, ptr %func_name, align 8, !dbg !374
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !376
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !376
  %func_name2 = load ptr, ptr %func_name, align 8, !dbg !376
  %v.i643 = ptrtoint ptr %func_name2 to i64, !dbg !376
  %call = call i64 @List.new(), !dbg !376
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !376
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !376
  %a.ptr5 = inttoptr i64 %call to ptr, !dbg !376
  %call6 = call ptr @process_ffi_dispatch(ptr %a.ptr, ptr %a.ptr4, ptr %a.ptr5), !dbg !376
  %r.nat = ptrtoint ptr %call6 to i64, !dbg !376
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !376
  ret ptr %ret.ptr, !dbg !376
}

define ptr @process_ffi_handle_timeout(ptr %0, i64 %1) !dbg !377 {
entry:
  %mgr = alloca ptr, align 8, !dbg !376
  store ptr %0, ptr %mgr, align 8, !dbg !376
  %worker_id = alloca i64, align 8, !dbg !376
  store i64 %1, ptr %worker_id, align 8, !dbg !376
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !380
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !380
  %worker_id2 = load i64, ptr %worker_id, align 8, !dbg !380
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !380
  %call = call ptr @apply_worker_failure(ptr %a.ptr, i64 %worker_id2, ptr inttoptr (i64 2 to ptr), i64 0), !dbg !380
  %r.nat = ptrtoint ptr %call to i64, !dbg !380
  %r = alloca i64, align 8, !dbg !380
  store i64 %r.nat, ptr %r, align 8, !dbg !380
    #dbg_declare(ptr %r, !379, !DIExpression(), !381)
  %s.ptr = inttoptr i64 %r.nat to ptr, !dbg !380
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !380
  %error_kind = load i64, ptr %field, align 8, !dbg !380
  %match.res = alloca i64, align 8, !dbg !380
  store i64 0, ptr %match.res, align 8, !dbg !380
  %tag = and i64 %error_kind, 255, !dbg !380
  %match.cmp = icmp eq i64 %tag, 7, !dbg !380
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !380

match.end:                                        ; preds = %match.arm3
  %match.val = load i64, ptr %match.res, align 8, !dbg !382
  %mgr4 = load ptr, ptr %mgr, align 8, !dbg !383
  %v.i645 = ptrtoint ptr %mgr4 to i64, !dbg !383
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !383
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 13, !dbg !383
  %total_timeouts = load i64, ptr %field7, align 8, !dbg !383
  %add = add i64 %total_timeouts, 1, !dbg !383
  %mgr8 = load ptr, ptr %mgr, align 8, !dbg !383
  %v.i649 = ptrtoint ptr %mgr8 to i64, !dbg !383
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !383
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 13, !dbg !383
  store i64 %add, ptr %field11, align 8, !dbg !383
  %s.ptr12 = inttoptr i64 %r.nat to ptr, !dbg !383
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !383
  %error_kind14 = load i64, ptr %field13, align 8, !dbg !383
  %match.res15 = alloca i64, align 8, !dbg !383
  store i64 0, ptr %match.res15, align 8, !dbg !383
  %tag16 = and i64 %error_kind14, 255, !dbg !383
  %match.cmp19 = icmp eq i64 %tag16, 6, !dbg !383
  br i1 %match.cmp19, label %match.arm18, label %match.next20, !dbg !383

match.arm:                                        ; preds = %entry
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !382
  ret ptr %ret.ptr, !dbg !382

match.next:                                       ; preds = %entry
  br label %match.arm3, !dbg !382

match.arm3:                                       ; preds = %match.next
  br label %match.end, !dbg !382

match.end17:                                      ; preds = %match.arm22
  %match.val23 = load i64, ptr %match.res15, align 8, !dbg !384
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !385
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !385
  store i64 0, ptr %field24, align 8, !dbg !385
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !385
  store i64 2, ptr %field25, align 8, !dbg !385
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !385
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %field26, align 8, !dbg !385
  %worker_id27 = load i64, ptr %worker_id, align 8, !dbg !385
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !385
  store i64 %worker_id27, ptr %field28, align 8, !dbg !385
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !385
  store i64 0, ptr %field29, align 8, !dbg !385
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !385
  %ret.ptr30 = inttoptr i64 %struct.i64 to ptr, !dbg !385
  ret ptr %ret.ptr30, !dbg !385

match.arm18:                                      ; preds = %match.end
  %ret.ptr21 = inttoptr i64 %r.nat to ptr, !dbg !384
  ret ptr %ret.ptr21, !dbg !384

match.next20:                                     ; preds = %match.end
  br label %match.arm22, !dbg !384

match.arm22:                                      ; preds = %match.next20
  br label %match.end17, !dbg !384
}

define i64 @process_ffi_worker_count(ptr %0) !dbg !386 {
entry:
  %mgr = alloca ptr, align 8, !dbg !385
  store ptr %0, ptr %mgr, align 8, !dbg !385
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !387
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !387
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !387
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !387
  %worker_ids = load i64, ptr %field, align 8, !dbg !387
  %call = call i64 @List.len(i64 %worker_ids), !dbg !387
  ret i64 %call, !dbg !387
}

define i64 @process_ffi_active_count(ptr %0) !dbg !388 {
entry:
  %mgr = alloca ptr, align 8, !dbg !387
  store ptr %0, ptr %mgr, align 8, !dbg !387
  %n = alloca i64, align 8, !dbg !392
  store i64 0, ptr %n, align 8, !dbg !392
    #dbg_declare(ptr %n, !390, !DIExpression(), !393)
  %call = call i64 @worker_state_code(ptr inttoptr (i64 1 to ptr)), !dbg !394
  %busy_code = alloca i64, align 8, !dbg !394
  store i64 %call, ptr %busy_code, align 8, !dbg !394
    #dbg_declare(ptr %busy_code, !391, !DIExpression(), !395)
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !396
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !396
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !396
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !396
  %worker_states = load i64, ptr %field, align 8, !dbg !396
  %call2 = call i64 @List.len(i64 %worker_states), !dbg !396
  %i = alloca i64, align 8, !dbg !396
  store i64 0, ptr %i, align 8, !dbg !396
  br label %for.cond, !dbg !396

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !396
  %cmp = icmp slt i64 %i3, %call2, !dbg !396
  br i1 %cmp, label %for.body, label %for.end, !dbg !396

for.body:                                         ; preds = %for.cond
  %mgr4 = load ptr, ptr %mgr, align 8, !dbg !396
  %v.i645 = ptrtoint ptr %mgr4 to i64, !dbg !396
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !396
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 3, !dbg !396
  %worker_states8 = load i64, ptr %field7, align 8, !dbg !396
  %i9 = load i64, ptr %i, align 8, !dbg !396
  %idx = call i64 @List.__index(i64 %worker_states8, i64 %i9), !dbg !396
  %eq = icmp eq i64 %idx, %call, !dbg !396
  %eq.i64 = zext i1 %eq to i64, !dbg !396
  %cond = trunc i64 %eq.i64 to i1, !dbg !396
  br i1 %cond, label %then, label %else, !dbg !396

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !397
  %i.next = add i64 %i.cur, 1, !dbg !397
  store i64 %i.next, ptr %i, align 8, !dbg !397
  br label %for.cond, !dbg !397

for.end:                                          ; preds = %for.cond
  %n11 = load i64, ptr %n, align 8, !dbg !398
  ret i64 %n11, !dbg !398

then:                                             ; preds = %for.body
  %n10 = load i64, ptr %n, align 8, !dbg !397
  %add = add i64 %n10, 1, !dbg !397
  store i64 %add, ptr %n, align 8, !dbg !397
  br label %merge, !dbg !397

else:                                             ; preds = %for.body
  br label %merge, !dbg !397

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !397
  br label %for.inc, !dbg !397
}

define i64 @process_ffi_crash_count(ptr %0) !dbg !399 {
entry:
  %mgr = alloca ptr, align 8, !dbg !398
  store ptr %0, ptr %mgr, align 8, !dbg !398
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !400
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !400
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !400
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12, !dbg !400
  %total_crashes = load i64, ptr %field, align 8, !dbg !400
  ret i64 %total_crashes, !dbg !400
}

define i64 @process_ffi_timeout_count(ptr %0) !dbg !401 {
entry:
  %mgr = alloca ptr, align 8, !dbg !400
  store ptr %0, ptr %mgr, align 8, !dbg !400
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !402
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !402
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !402
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13, !dbg !402
  %total_timeouts = load i64, ptr %field, align 8, !dbg !402
  ret i64 %total_timeouts, !dbg !402
}

define i64 @process_ffi_total_calls(ptr %0) !dbg !403 {
entry:
  %mgr = alloca ptr, align 8, !dbg !402
  store ptr %0, ptr %mgr, align 8, !dbg !402
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !404
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !404
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !404
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11, !dbg !404
  %total_calls = load i64, ptr %field, align 8, !dbg !404
  ret i64 %total_calls, !dbg !404
}

define i64 @process_ffi_worker_state(ptr %0, i64 %1) !dbg !405 {
entry:
  %mgr = alloca ptr, align 8, !dbg !404
  store ptr %0, ptr %mgr, align 8, !dbg !404
  %worker_id = alloca i64, align 8, !dbg !404
  store i64 %1, ptr %worker_id, align 8, !dbg !404
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !406
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !406
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !406
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !406
  %worker_ids = load i64, ptr %field, align 8, !dbg !406
  %call = call i64 @List.len(i64 %worker_ids), !dbg !406
  %i = alloca i64, align 8, !dbg !406
  store i64 0, ptr %i, align 8, !dbg !406
  br label %for.cond, !dbg !406

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !406
  %cmp = icmp slt i64 %i2, %call, !dbg !406
  br i1 %cmp, label %for.body, label %for.end, !dbg !406

for.body:                                         ; preds = %for.cond
  %mgr3 = load ptr, ptr %mgr, align 8, !dbg !406
  %v.i644 = ptrtoint ptr %mgr3 to i64, !dbg !406
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !406
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !406
  %worker_ids7 = load i64, ptr %field6, align 8, !dbg !406
  %i8 = load i64, ptr %i, align 8, !dbg !406
  %idx = call i64 @List.__index(i64 %worker_ids7, i64 %i8), !dbg !406
  %worker_id9 = load i64, ptr %worker_id, align 8, !dbg !406
  %eq = icmp eq i64 %idx, %worker_id9, !dbg !406
  %eq.i64 = zext i1 %eq to i64, !dbg !406
  %cond = trunc i64 %eq.i64 to i1, !dbg !406
  br i1 %cond, label %then, label %else, !dbg !406

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !407
  %i.next = add i64 %i.cur, 1, !dbg !407
  store i64 %i.next, ptr %i, align 8, !dbg !407
  br label %for.cond, !dbg !407

for.end:                                          ; preds = %for.cond
  ret i64 4, !dbg !408

then:                                             ; preds = %for.body
  %mgr10 = load ptr, ptr %mgr, align 8, !dbg !407
  %v.i6411 = ptrtoint ptr %mgr10 to i64, !dbg !407
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !407
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !407
  %worker_states = load i64, ptr %field13, align 8, !dbg !407
  %i14 = load i64, ptr %i, align 8, !dbg !407
  %idx15 = call i64 @List.__index(i64 %worker_states, i64 %i14), !dbg !407
  %call16 = call i64 @worker_state_from_code(i64 %idx15), !dbg !407
  ret i64 %call16, !dbg !407

else:                                             ; preds = %for.body
  br label %merge, !dbg !407

merge:                                            ; preds = %else
  br label %for.inc, !dbg !407
}

define i64 @process_ffi_worker_restart_count(ptr %0, i64 %1) !dbg !409 {
entry:
  %mgr = alloca ptr, align 8, !dbg !408
  store ptr %0, ptr %mgr, align 8, !dbg !408
  %worker_id = alloca i64, align 8, !dbg !408
  store i64 %1, ptr %worker_id, align 8, !dbg !408
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !410
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !410
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !410
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !410
  %worker_ids = load i64, ptr %field, align 8, !dbg !410
  %call = call i64 @List.len(i64 %worker_ids), !dbg !410
  %i = alloca i64, align 8, !dbg !410
  store i64 0, ptr %i, align 8, !dbg !410
  br label %for.cond, !dbg !410

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !410
  %cmp = icmp slt i64 %i2, %call, !dbg !410
  br i1 %cmp, label %for.body, label %for.end, !dbg !410

for.body:                                         ; preds = %for.cond
  %mgr3 = load ptr, ptr %mgr, align 8, !dbg !410
  %v.i644 = ptrtoint ptr %mgr3 to i64, !dbg !410
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !410
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !410
  %worker_ids7 = load i64, ptr %field6, align 8, !dbg !410
  %i8 = load i64, ptr %i, align 8, !dbg !410
  %idx = call i64 @List.__index(i64 %worker_ids7, i64 %i8), !dbg !410
  %worker_id9 = load i64, ptr %worker_id, align 8, !dbg !410
  %eq = icmp eq i64 %idx, %worker_id9, !dbg !410
  %eq.i64 = zext i1 %eq to i64, !dbg !410
  %cond = trunc i64 %eq.i64 to i1, !dbg !410
  br i1 %cond, label %then, label %else, !dbg !410

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !411
  %i.next = add i64 %i.cur, 1, !dbg !411
  store i64 %i.next, ptr %i, align 8, !dbg !411
  br label %for.cond, !dbg !411

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !412

then:                                             ; preds = %for.body
  %mgr10 = load ptr, ptr %mgr, align 8, !dbg !411
  %v.i6411 = ptrtoint ptr %mgr10 to i64, !dbg !411
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !411
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 4, !dbg !411
  %worker_restart_counts = load i64, ptr %field13, align 8, !dbg !411
  %i14 = load i64, ptr %i, align 8, !dbg !411
  %idx15 = call i64 @List.__index(i64 %worker_restart_counts, i64 %i14), !dbg !411
  ret i64 %idx15, !dbg !411

else:                                             ; preds = %for.body
  br label %merge, !dbg !411

merge:                                            ; preds = %else
  br label %for.inc, !dbg !411
}

define i64 @process_ffi_worker_call_count(ptr %0, i64 %1) !dbg !413 {
entry:
  %mgr = alloca ptr, align 8, !dbg !412
  store ptr %0, ptr %mgr, align 8, !dbg !412
  %worker_id = alloca i64, align 8, !dbg !412
  store i64 %1, ptr %worker_id, align 8, !dbg !412
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !414
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !414
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !414
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !414
  %worker_ids = load i64, ptr %field, align 8, !dbg !414
  %call = call i64 @List.len(i64 %worker_ids), !dbg !414
  %i = alloca i64, align 8, !dbg !414
  store i64 0, ptr %i, align 8, !dbg !414
  br label %for.cond, !dbg !414

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !414
  %cmp = icmp slt i64 %i2, %call, !dbg !414
  br i1 %cmp, label %for.body, label %for.end, !dbg !414

for.body:                                         ; preds = %for.cond
  %mgr3 = load ptr, ptr %mgr, align 8, !dbg !414
  %v.i644 = ptrtoint ptr %mgr3 to i64, !dbg !414
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !414
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !414
  %worker_ids7 = load i64, ptr %field6, align 8, !dbg !414
  %i8 = load i64, ptr %i, align 8, !dbg !414
  %idx = call i64 @List.__index(i64 %worker_ids7, i64 %i8), !dbg !414
  %worker_id9 = load i64, ptr %worker_id, align 8, !dbg !414
  %eq = icmp eq i64 %idx, %worker_id9, !dbg !414
  %eq.i64 = zext i1 %eq to i64, !dbg !414
  %cond = trunc i64 %eq.i64 to i1, !dbg !414
  br i1 %cond, label %then, label %else, !dbg !414

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !415
  %i.next = add i64 %i.cur, 1, !dbg !415
  store i64 %i.next, ptr %i, align 8, !dbg !415
  br label %for.cond, !dbg !415

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !416

then:                                             ; preds = %for.body
  %mgr10 = load ptr, ptr %mgr, align 8, !dbg !415
  %v.i6411 = ptrtoint ptr %mgr10 to i64, !dbg !415
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !415
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 5, !dbg !415
  %worker_call_counts = load i64, ptr %field13, align 8, !dbg !415
  %i14 = load i64, ptr %i, align 8, !dbg !415
  %idx15 = call i64 @List.__index(i64 %worker_call_counts, i64 %i14), !dbg !415
  ret i64 %idx15, !dbg !415

else:                                             ; preds = %for.body
  br label %merge, !dbg !415

merge:                                            ; preds = %else
  br label %for.inc, !dbg !415
}

define i64 @process_ffi_worker_last_signal(ptr %0, i64 %1) !dbg !417 {
entry:
  %mgr = alloca ptr, align 8, !dbg !416
  store ptr %0, ptr %mgr, align 8, !dbg !416
  %worker_id = alloca i64, align 8, !dbg !416
  store i64 %1, ptr %worker_id, align 8, !dbg !416
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !418
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !418
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !418
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !418
  %worker_ids = load i64, ptr %field, align 8, !dbg !418
  %call = call i64 @List.len(i64 %worker_ids), !dbg !418
  %i = alloca i64, align 8, !dbg !418
  store i64 0, ptr %i, align 8, !dbg !418
  br label %for.cond, !dbg !418

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !418
  %cmp = icmp slt i64 %i2, %call, !dbg !418
  br i1 %cmp, label %for.body, label %for.end, !dbg !418

for.body:                                         ; preds = %for.cond
  %mgr3 = load ptr, ptr %mgr, align 8, !dbg !418
  %v.i644 = ptrtoint ptr %mgr3 to i64, !dbg !418
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !418
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !418
  %worker_ids7 = load i64, ptr %field6, align 8, !dbg !418
  %i8 = load i64, ptr %i, align 8, !dbg !418
  %idx = call i64 @List.__index(i64 %worker_ids7, i64 %i8), !dbg !418
  %worker_id9 = load i64, ptr %worker_id, align 8, !dbg !418
  %eq = icmp eq i64 %idx, %worker_id9, !dbg !418
  %eq.i64 = zext i1 %eq to i64, !dbg !418
  %cond = trunc i64 %eq.i64 to i1, !dbg !418
  br i1 %cond, label %then, label %else, !dbg !418

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !419
  %i.next = add i64 %i.cur, 1, !dbg !419
  store i64 %i.next, ptr %i, align 8, !dbg !419
  br label %for.cond, !dbg !419

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !420

then:                                             ; preds = %for.body
  %mgr10 = load ptr, ptr %mgr, align 8, !dbg !419
  %v.i6411 = ptrtoint ptr %mgr10 to i64, !dbg !419
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !419
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 7, !dbg !419
  %worker_last_signals = load i64, ptr %field13, align 8, !dbg !419
  %i14 = load i64, ptr %i, align 8, !dbg !419
  %idx15 = call i64 @List.__index(i64 %worker_last_signals, i64 %i14), !dbg !419
  ret i64 %idx15, !dbg !419

else:                                             ; preds = %for.body
  br label %merge, !dbg !419

merge:                                            ; preds = %else
  br label %for.inc, !dbg !419
}

define i1 @process_ffi_is_healthy(ptr %0) !dbg !421 {
entry:
  %mgr = alloca ptr, align 8, !dbg !420
  store ptr %0, ptr %mgr, align 8, !dbg !420
  %call = call i64 @worker_state_code(ptr null), !dbg !424
  %idle_code = alloca i64, align 8, !dbg !424
  store i64 %call, ptr %idle_code, align 8, !dbg !424
    #dbg_declare(ptr %idle_code, !423, !DIExpression(), !425)
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !426
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !426
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !426
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !426
  %worker_states = load i64, ptr %field, align 8, !dbg !426
  %call2 = call i64 @List.len(i64 %worker_states), !dbg !426
  %i = alloca i64, align 8, !dbg !426
  store i64 0, ptr %i, align 8, !dbg !426
  br label %for.cond, !dbg !426

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !426
  %cmp = icmp slt i64 %i3, %call2, !dbg !426
  br i1 %cmp, label %for.body, label %for.end, !dbg !426

for.body:                                         ; preds = %for.cond
  %mgr4 = load ptr, ptr %mgr, align 8, !dbg !426
  %v.i645 = ptrtoint ptr %mgr4 to i64, !dbg !426
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !426
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 3, !dbg !426
  %worker_states8 = load i64, ptr %field7, align 8, !dbg !426
  %i9 = load i64, ptr %i, align 8, !dbg !426
  %idx = call i64 @List.__index(i64 %worker_states8, i64 %i9), !dbg !426
  %eq = icmp eq i64 %idx, %call, !dbg !426
  %eq.i64 = zext i1 %eq to i64, !dbg !426
  %cond = trunc i64 %eq.i64 to i1, !dbg !426
  br i1 %cond, label %then, label %else, !dbg !426

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !427
  %i.next = add i64 %i.cur, 1, !dbg !427
  store i64 %i.next, ptr %i, align 8, !dbg !427
  br label %for.cond, !dbg !427

for.end:                                          ; preds = %for.cond
  ret i1 false, !dbg !428

then:                                             ; preds = %for.body
  ret i1 true, !dbg !427

else:                                             ; preds = %for.body
  br label %merge, !dbg !427

merge:                                            ; preds = %else
  br label %for.inc, !dbg !427
}

define i1 @call_result_success(ptr %0) !dbg !429 {
entry:
  %r = alloca ptr, align 8, !dbg !428
  store ptr %0, ptr %r, align 8, !dbg !428
  %r1 = load ptr, ptr %r, align 8, !dbg !430
  %v.i64 = ptrtoint ptr %r1 to i64, !dbg !430
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !430
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !430
  %success = load i64, ptr %field, align 8, !dbg !430
  %r.i1 = trunc i64 %success to i1, !dbg !430
  ret i1 %r.i1, !dbg !430
}

define i64 @call_result_error_kind(ptr %0) !dbg !431 {
entry:
  %r = alloca ptr, align 8, !dbg !430
  store ptr %0, ptr %r, align 8, !dbg !430
  %r1 = load ptr, ptr %r, align 8, !dbg !432
  %v.i64 = ptrtoint ptr %r1 to i64, !dbg !432
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !432
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !432
  %error_kind = load i64, ptr %field, align 8, !dbg !432
  ret i64 %error_kind, !dbg !432
}

define ptr @call_result_error_message(ptr %0) !dbg !433 {
entry:
  %r = alloca ptr, align 8, !dbg !432
  store ptr %0, ptr %r, align 8, !dbg !432
  %r1 = load ptr, ptr %r, align 8, !dbg !434
  %v.i64 = ptrtoint ptr %r1 to i64, !dbg !434
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !434
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !434
  %error_message = load i64, ptr %field, align 8, !dbg !434
  %ret.ptr = inttoptr i64 %error_message to ptr, !dbg !434
  ret ptr %ret.ptr, !dbg !434
}

define i64 @call_result_worker_id(ptr %0) !dbg !435 {
entry:
  %r = alloca ptr, align 8, !dbg !434
  store ptr %0, ptr %r, align 8, !dbg !434
  %r1 = load ptr, ptr %r, align 8, !dbg !436
  %v.i64 = ptrtoint ptr %r1 to i64, !dbg !436
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !436
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !436
  %worker_id = load i64, ptr %field, align 8, !dbg !436
  ret i64 %worker_id, !dbg !436
}

define i64 @call_result_duration_ms(ptr %0) !dbg !437 {
entry:
  %r = alloca ptr, align 8, !dbg !436
  store ptr %0, ptr %r, align 8, !dbg !436
  %r1 = load ptr, ptr %r, align 8, !dbg !438
  %v.i64 = ptrtoint ptr %r1 to i64, !dbg !438
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !438
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !438
  %duration_ms = load i64, ptr %field, align 8, !dbg !438
  ret i64 %duration_ms, !dbg !438
}

define ptr @process_ffi_summary(ptr %0) !dbg !439 {
entry:
  %mgr = alloca ptr, align 8, !dbg !438
  store ptr %0, ptr %mgr, align 8, !dbg !438
  %mgr1 = load ptr, ptr %mgr, align 8, !dbg !447
  %v.i64 = ptrtoint ptr %mgr1 to i64, !dbg !447
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !447
  %call = call i64 @process_ffi_worker_count(ptr %a.ptr), !dbg !447
  %wc = alloca i64, align 8, !dbg !447
  store i64 %call, ptr %wc, align 8, !dbg !447
    #dbg_declare(ptr %wc, !441, !DIExpression(), !448)
  %mgr2 = load ptr, ptr %mgr, align 8, !dbg !449
  %v.i643 = ptrtoint ptr %mgr2 to i64, !dbg !449
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !449
  %call5 = call i64 @process_ffi_active_count(ptr %a.ptr4), !dbg !449
  %ac = alloca i64, align 8, !dbg !449
  store i64 %call5, ptr %ac, align 8, !dbg !449
    #dbg_declare(ptr %ac, !442, !DIExpression(), !450)
  %mgr6 = load ptr, ptr %mgr, align 8, !dbg !451
  %v.i647 = ptrtoint ptr %mgr6 to i64, !dbg !451
  %s.ptr = inttoptr i64 %v.i647 to ptr, !dbg !451
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12, !dbg !451
  %total_crashes = load i64, ptr %field, align 8, !dbg !451
  %cc = alloca i64, align 8, !dbg !451
  store i64 %total_crashes, ptr %cc, align 8, !dbg !451
    #dbg_declare(ptr %cc, !443, !DIExpression(), !452)
  %mgr8 = load ptr, ptr %mgr, align 8, !dbg !453
  %v.i649 = ptrtoint ptr %mgr8 to i64, !dbg !453
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !453
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 11, !dbg !453
  %total_calls = load i64, ptr %field11, align 8, !dbg !453
  %tc = alloca i64, align 8, !dbg !453
  store i64 %total_calls, ptr %tc, align 8, !dbg !453
    #dbg_declare(ptr %tc, !444, !DIExpression(), !454)
  %mgr12 = load ptr, ptr %mgr, align 8, !dbg !455
  %v.i6413 = ptrtoint ptr %mgr12 to i64, !dbg !455
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !455
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 13, !dbg !455
  %total_timeouts = load i64, ptr %field15, align 8, !dbg !455
  %to = alloca i64, align 8, !dbg !455
  store i64 %total_timeouts, ptr %to, align 8, !dbg !455
    #dbg_declare(ptr %to, !445, !DIExpression(), !456)
  %mgr16 = load ptr, ptr %mgr, align 8, !dbg !457
  %v.i6417 = ptrtoint ptr %mgr16 to i64, !dbg !457
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !457
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 8, !dbg !457
  %config = load i64, ptr %field19, align 8, !dbg !457
  %s.ptr20 = inttoptr i64 %config to ptr, !dbg !457
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 1, !dbg !457
  %transport = load i64, ptr %field21, align 8, !dbg !457
  %a.ptr22 = inttoptr i64 %transport to ptr, !dbg !457
  %call23 = call ptr @transport_kind_name(ptr %a.ptr22), !dbg !457
  %r.nat = ptrtoint ptr %call23 to i64, !dbg !457
  %tn = alloca i64, align 8, !dbg !457
  store i64 %r.nat, ptr %tn, align 8, !dbg !457
    #dbg_declare(ptr %tn, !446, !DIExpression(), !458)
  %mgr24 = load ptr, ptr %mgr, align 8, !dbg !459
  %field25 = call i64 @ProcessFfiManager.__field_get_pool_name(ptr %mgr24), !dbg !459
  %istr = call ptr @__vela_i64_to_string(i64 %field25), !dbg !459
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !459
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !459
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !459
  %concat26 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !459
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !459
  %istr28 = call ptr @__vela_i64_to_string(i64 %call), !dbg !459
  %istr.i6429 = ptrtoint ptr %istr28 to i64, !dbg !459
  %concat30 = call ptr @__vela_string_concat(i64 %concat.i6427, i64 %istr.i6429), !dbg !459
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !459
  %concat32 = call ptr @__vela_string_concat(i64 %concat.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !459
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !459
  %istr34 = call ptr @__vela_i64_to_string(i64 %call5), !dbg !459
  %istr.i6435 = ptrtoint ptr %istr34 to i64, !dbg !459
  %concat36 = call ptr @__vela_string_concat(i64 %concat.i6433, i64 %istr.i6435), !dbg !459
  %concat.i6437 = ptrtoint ptr %concat36 to i64, !dbg !459
  %concat38 = call ptr @__vela_string_concat(i64 %concat.i6437, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !459
  %concat.i6439 = ptrtoint ptr %concat38 to i64, !dbg !459
  %istr40 = call ptr @__vela_i64_to_string(i64 %total_calls), !dbg !459
  %istr.i6441 = ptrtoint ptr %istr40 to i64, !dbg !459
  %concat42 = call ptr @__vela_string_concat(i64 %concat.i6439, i64 %istr.i6441), !dbg !459
  %concat.i6443 = ptrtoint ptr %concat42 to i64, !dbg !459
  %concat44 = call ptr @__vela_string_concat(i64 %concat.i6443, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !459
  %concat.i6445 = ptrtoint ptr %concat44 to i64, !dbg !459
  %istr46 = call ptr @__vela_i64_to_string(i64 %total_crashes), !dbg !459
  %istr.i6447 = ptrtoint ptr %istr46 to i64, !dbg !459
  %concat48 = call ptr @__vela_string_concat(i64 %concat.i6445, i64 %istr.i6447), !dbg !459
  %concat.i6449 = ptrtoint ptr %concat48 to i64, !dbg !459
  %concat50 = call ptr @__vela_string_concat(i64 %concat.i6449, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !459
  %concat.i6451 = ptrtoint ptr %concat50 to i64, !dbg !459
  %istr52 = call ptr @__vela_i64_to_string(i64 %total_timeouts), !dbg !459
  %istr.i6453 = ptrtoint ptr %istr52 to i64, !dbg !459
  %concat54 = call ptr @__vela_string_concat(i64 %concat.i6451, i64 %istr.i6453), !dbg !459
  %concat.i6455 = ptrtoint ptr %concat54 to i64, !dbg !459
  %concat56 = call ptr @__vela_string_concat(i64 %concat.i6455, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !459
  %concat.i6457 = ptrtoint ptr %concat56 to i64, !dbg !459
  %concat58 = call ptr @__vela_string_concat(i64 %concat.i6457, i64 %r.nat), !dbg !459
  %concat.i6459 = ptrtoint ptr %concat58 to i64, !dbg !459
  %ret.ptr = inttoptr i64 %concat.i6459 to ptr, !dbg !459
  ret ptr %ret.ptr, !dbg !459
}

declare ptr @__vela_i64_to_string(i64)

declare ptr @__vela_string_concat(ptr, ptr)

define ptr @process_ffi_test_pool_lifecycle_report() !dbg !460 {
entry:
  %call = call ptr @worker_config_default(), !dbg !472
  %r.nat = ptrtoint ptr %call to i64, !dbg !472
  %cfg = alloca i64, align 8, !dbg !472
  store i64 %r.nat, ptr %cfg, align 8, !dbg !472
    #dbg_declare(ptr %cfg, !462, !DIExpression(), !473)
  %mgr = alloca ptr, align 8, !dbg !474
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !474
  %call1 = call ptr @process_ffi_manager_new(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), ptr %a.ptr), !dbg !474
  %r.nat2 = ptrtoint ptr %call1 to i64, !dbg !474
  store i64 %r.nat2, ptr %mgr, align 8, !dbg !474
    #dbg_declare(ptr %mgr, !463, !DIExpression(), !475)
  %mgr3 = load ptr, ptr %mgr, align 8, !dbg !476
  %v.i64 = ptrtoint ptr %mgr3 to i64, !dbg !476
  %a.ptr4 = inttoptr i64 %v.i64 to ptr, !dbg !476
  %call5 = call i1 @process_ffi_init_pool(ptr %a.ptr4), !dbg !476
  %p.nat = zext i1 %call5 to i64, !dbg !476
  %a.i1 = trunc i64 %p.nat to i1, !dbg !476
  %call6 = call i64 @bool_to_i64(i1 %a.i1), !dbg !476
  %init_ok = alloca i64, align 8, !dbg !476
  store i64 %call6, ptr %init_ok, align 8, !dbg !476
    #dbg_declare(ptr %init_ok, !464, !DIExpression(), !477)
  %mgr7 = load ptr, ptr %mgr, align 8, !dbg !478
  %v.i648 = ptrtoint ptr %mgr7 to i64, !dbg !478
  %a.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !478
  %call10 = call i64 @process_ffi_worker_count(ptr %a.ptr9), !dbg !478
  %workers = alloca i64, align 8, !dbg !478
  store i64 %call10, ptr %workers, align 8, !dbg !478
    #dbg_declare(ptr %workers, !465, !DIExpression(), !479)
  %mgr11 = load ptr, ptr %mgr, align 8, !dbg !480
  %v.i6412 = ptrtoint ptr %mgr11 to i64, !dbg !480
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !480
  %call14 = call i1 @process_ffi_is_healthy(ptr %a.ptr13), !dbg !480
  %p.nat15 = zext i1 %call14 to i64, !dbg !480
  %a.i116 = trunc i64 %p.nat15 to i1, !dbg !480
  %call17 = call i64 @bool_to_i64(i1 %a.i116), !dbg !480
  %healthy = alloca i64, align 8, !dbg !480
  store i64 %call17, ptr %healthy, align 8, !dbg !480
    #dbg_declare(ptr %healthy, !466, !DIExpression(), !481)
  %mgr18 = load ptr, ptr %mgr, align 8, !dbg !482
  %v.i6419 = ptrtoint ptr %mgr18 to i64, !dbg !482
  %a.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !482
  %call21 = call i1 @process_ffi_init_pool(ptr %a.ptr20), !dbg !482
  %p.nat22 = zext i1 %call21 to i64, !dbg !482
  %eq = icmp eq i64 %p.nat22, 0, !dbg !482
  %eq.i64 = zext i1 %eq to i64, !dbg !482
  %a.i123 = trunc i64 %eq.i64 to i1, !dbg !482
  %call24 = call i64 @bool_to_i64(i1 %a.i123), !dbg !482
  %double_init = alloca i64, align 8, !dbg !482
  store i64 %call24, ptr %double_init, align 8, !dbg !482
    #dbg_declare(ptr %double_init, !467, !DIExpression(), !483)
  %call25 = call ptr @worker_config_strict(i64 0, i64 12, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !484
  %r.nat26 = ptrtoint ptr %call25 to i64, !dbg !484
  %zero_cfg = alloca i64, align 8, !dbg !484
  store i64 %r.nat26, ptr %zero_cfg, align 8, !dbg !484
    #dbg_declare(ptr %zero_cfg, !468, !DIExpression(), !485)
  %zero_mgr = alloca ptr, align 8, !dbg !486
  %a.ptr27 = inttoptr i64 %r.nat26 to ptr, !dbg !486
  %call28 = call ptr @process_ffi_manager_new(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), ptr %a.ptr27), !dbg !486
  %r.nat29 = ptrtoint ptr %call28 to i64, !dbg !486
  store i64 %r.nat29, ptr %zero_mgr, align 8, !dbg !486
    #dbg_declare(ptr %zero_mgr, !469, !DIExpression(), !487)
  %zero_mgr30 = load ptr, ptr %zero_mgr, align 8, !dbg !488
  %v.i6431 = ptrtoint ptr %zero_mgr30 to i64, !dbg !488
  %a.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !488
  %call33 = call i1 @process_ffi_init_pool(ptr %a.ptr32), !dbg !488
  %p.nat34 = zext i1 %call33 to i64, !dbg !488
  %a.i135 = trunc i64 %p.nat34 to i1, !dbg !488
  %call36 = call i64 @bool_to_i64(i1 %a.i135), !dbg !488
  %zero_init = alloca i64, align 8, !dbg !488
  store i64 %call36, ptr %zero_init, align 8, !dbg !488
    #dbg_declare(ptr %zero_init, !470, !DIExpression(), !489)
  %zero_mgr37 = load ptr, ptr %zero_mgr, align 8, !dbg !490
  %v.i6438 = ptrtoint ptr %zero_mgr37 to i64, !dbg !490
  %a.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !490
  %call40 = call i64 @process_ffi_worker_count(ptr %a.ptr39), !dbg !490
  %zero_workers = alloca i64, align 8, !dbg !490
  store i64 %call40, ptr %zero_workers, align 8, !dbg !490
    #dbg_declare(ptr %zero_workers, !471, !DIExpression(), !491)
  %istr = call ptr @__vela_i64_to_string(i64 %call6), !dbg !492
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !492
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !492
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !492
  %concat41 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !492
  %concat.i6442 = ptrtoint ptr %concat41 to i64, !dbg !492
  %istr43 = call ptr @__vela_i64_to_string(i64 %call10), !dbg !492
  %istr.i6444 = ptrtoint ptr %istr43 to i64, !dbg !492
  %concat45 = call ptr @__vela_string_concat(i64 %concat.i6442, i64 %istr.i6444), !dbg !492
  %concat.i6446 = ptrtoint ptr %concat45 to i64, !dbg !492
  %concat47 = call ptr @__vela_string_concat(i64 %concat.i6446, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !492
  %concat.i6448 = ptrtoint ptr %concat47 to i64, !dbg !492
  %istr49 = call ptr @__vela_i64_to_string(i64 %call17), !dbg !492
  %istr.i6450 = ptrtoint ptr %istr49 to i64, !dbg !492
  %concat51 = call ptr @__vela_string_concat(i64 %concat.i6448, i64 %istr.i6450), !dbg !492
  %concat.i6452 = ptrtoint ptr %concat51 to i64, !dbg !492
  %concat53 = call ptr @__vela_string_concat(i64 %concat.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !492
  %concat.i6454 = ptrtoint ptr %concat53 to i64, !dbg !492
  %istr55 = call ptr @__vela_i64_to_string(i64 %call24), !dbg !492
  %istr.i6456 = ptrtoint ptr %istr55 to i64, !dbg !492
  %concat57 = call ptr @__vela_string_concat(i64 %concat.i6454, i64 %istr.i6456), !dbg !492
  %concat.i6458 = ptrtoint ptr %concat57 to i64, !dbg !492
  %concat59 = call ptr @__vela_string_concat(i64 %concat.i6458, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !492
  %concat.i6460 = ptrtoint ptr %concat59 to i64, !dbg !492
  %istr61 = call ptr @__vela_i64_to_string(i64 %call36), !dbg !492
  %istr.i6462 = ptrtoint ptr %istr61 to i64, !dbg !492
  %concat63 = call ptr @__vela_string_concat(i64 %concat.i6460, i64 %istr.i6462), !dbg !492
  %concat.i6464 = ptrtoint ptr %concat63 to i64, !dbg !492
  %concat65 = call ptr @__vela_string_concat(i64 %concat.i6464, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !492
  %concat.i6466 = ptrtoint ptr %concat65 to i64, !dbg !492
  %istr67 = call ptr @__vela_i64_to_string(i64 %call40), !dbg !492
  %istr.i6468 = ptrtoint ptr %istr67 to i64, !dbg !492
  %concat69 = call ptr @__vela_string_concat(i64 %concat.i6466, i64 %istr.i6468), !dbg !492
  %concat.i6470 = ptrtoint ptr %concat69 to i64, !dbg !492
  %ret.ptr = inttoptr i64 %concat.i6470 to ptr, !dbg !492
  ret ptr %ret.ptr, !dbg !492
}

define internal i64 @bool_to_i64(i1 %0) !dbg !493 {
entry:
  %v = alloca i64, align 8, !dbg !494
  %p.nat = zext i1 %0 to i64, !dbg !494
  store i64 %p.nat, ptr %v, align 8, !dbg !494
  %v1 = load i64, ptr %v, align 8, !dbg !494
  %cond = trunc i64 %v1 to i1, !dbg !494
  br i1 %cond, label %then, label %else, !dbg !494

then:                                             ; preds = %entry
  ret i64 1, !dbg !501

else:                                             ; preds = %entry
  br label %merge, !dbg !501

merge:                                            ; preds = %else
  ret i64 0, !dbg !502
}

define ptr @process_ffi_test_worker_transition_report() !dbg !503 {
entry:
  %mgr = alloca ptr, align 8, !dbg !522
  %call = call ptr @worker_config_default(), !dbg !522
  %r.nat = ptrtoint ptr %call to i64, !dbg !522
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !522
  %call1 = call ptr @process_ffi_manager_new(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), ptr %a.ptr), !dbg !522
  %r.nat2 = ptrtoint ptr %call1 to i64, !dbg !522
  store i64 %r.nat2, ptr %mgr, align 8, !dbg !522
    #dbg_declare(ptr %mgr, !505, !DIExpression(), !523)
  %mgr3 = load ptr, ptr %mgr, align 8, !dbg !522
  %v.i64 = ptrtoint ptr %mgr3 to i64, !dbg !522
  %a.ptr4 = inttoptr i64 %v.i64 to ptr, !dbg !522
  %call5 = call i1 @process_ffi_init_pool(ptr %a.ptr4), !dbg !522
  %p.nat = zext i1 %call5 to i64, !dbg !522
  %mgr6 = load ptr, ptr %mgr, align 8, !dbg !524
  %v.i647 = ptrtoint ptr %mgr6 to i64, !dbg !524
  %a.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !524
  %call9 = call i64 @process_ffi_find_idle_worker(ptr %a.ptr8), !dbg !524
  %first_idle = alloca i64, align 8, !dbg !524
  store i64 %call9, ptr %first_idle, align 8, !dbg !524
    #dbg_declare(ptr %first_idle, !506, !DIExpression(), !525)
  %mgr10 = load ptr, ptr %mgr, align 8, !dbg !526
  %v.i6411 = ptrtoint ptr %mgr10 to i64, !dbg !526
  %a.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !526
  %call13 = call i1 @process_ffi_mark_busy(ptr %a.ptr12, i64 0), !dbg !526
  %p.nat14 = zext i1 %call13 to i64, !dbg !526
  %a.i1 = trunc i64 %p.nat14 to i1, !dbg !526
  %call15 = call i64 @bool_to_i64(i1 %a.i1), !dbg !526
  %busy_ok = alloca i64, align 8, !dbg !526
  store i64 %call15, ptr %busy_ok, align 8, !dbg !526
    #dbg_declare(ptr %busy_ok, !507, !DIExpression(), !527)
  %mgr16 = load ptr, ptr %mgr, align 8, !dbg !528
  %v.i6417 = ptrtoint ptr %mgr16 to i64, !dbg !528
  %a.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !528
  %call19 = call i64 @process_ffi_worker_state(ptr %a.ptr18, i64 0), !dbg !528
  %a.ptr20 = inttoptr i64 %call19 to ptr, !dbg !528
  %call21 = call ptr @worker_state_name(ptr %a.ptr20), !dbg !528
  %r.nat22 = ptrtoint ptr %call21 to i64, !dbg !528
  %busy_state = alloca i64, align 8, !dbg !528
  store i64 %r.nat22, ptr %busy_state, align 8, !dbg !528
    #dbg_declare(ptr %busy_state, !508, !DIExpression(), !529)
  %mgr23 = load ptr, ptr %mgr, align 8, !dbg !530
  %v.i6424 = ptrtoint ptr %mgr23 to i64, !dbg !530
  %a.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !530
  %call26 = call i64 @process_ffi_worker_call_count(ptr %a.ptr25, i64 0), !dbg !530
  %busy_calls = alloca i64, align 8, !dbg !530
  store i64 %call26, ptr %busy_calls, align 8, !dbg !530
    #dbg_declare(ptr %busy_calls, !509, !DIExpression(), !531)
  %mgr27 = load ptr, ptr %mgr, align 8, !dbg !532
  %v.i6428 = ptrtoint ptr %mgr27 to i64, !dbg !532
  %a.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !532
  %call30 = call i1 @process_ffi_mark_idle(ptr %a.ptr29, i64 0), !dbg !532
  %p.nat31 = zext i1 %call30 to i64, !dbg !532
  %a.i132 = trunc i64 %p.nat31 to i1, !dbg !532
  %call33 = call i64 @bool_to_i64(i1 %a.i132), !dbg !532
  %idle_ok = alloca i64, align 8, !dbg !532
  store i64 %call33, ptr %idle_ok, align 8, !dbg !532
    #dbg_declare(ptr %idle_ok, !510, !DIExpression(), !533)
  %mgr34 = load ptr, ptr %mgr, align 8, !dbg !534
  %v.i6435 = ptrtoint ptr %mgr34 to i64, !dbg !534
  %a.ptr36 = inttoptr i64 %v.i6435 to ptr, !dbg !534
  %call37 = call i64 @process_ffi_worker_state(ptr %a.ptr36, i64 0), !dbg !534
  %a.ptr38 = inttoptr i64 %call37 to ptr, !dbg !534
  %call39 = call ptr @worker_state_name(ptr %a.ptr38), !dbg !534
  %r.nat40 = ptrtoint ptr %call39 to i64, !dbg !534
  %idle_state = alloca i64, align 8, !dbg !534
  store i64 %r.nat40, ptr %idle_state, align 8, !dbg !534
    #dbg_declare(ptr %idle_state, !511, !DIExpression(), !535)
  %mgr41 = load ptr, ptr %mgr, align 8, !dbg !536
  %v.i6442 = ptrtoint ptr %mgr41 to i64, !dbg !536
  %a.ptr43 = inttoptr i64 %v.i6442 to ptr, !dbg !536
  %call44 = call i1 @process_ffi_mark_busy(ptr %a.ptr43, i64 0), !dbg !536
  %p.nat45 = zext i1 %call44 to i64, !dbg !536
  %a.i146 = trunc i64 %p.nat45 to i1, !dbg !536
  %call47 = call i64 @bool_to_i64(i1 %a.i146), !dbg !536
  %busy_again = alloca i64, align 8, !dbg !536
  store i64 %call47, ptr %busy_again, align 8, !dbg !536
    #dbg_declare(ptr %busy_again, !512, !DIExpression(), !537)
  %mgr48 = load ptr, ptr %mgr, align 8, !dbg !538
  %v.i6449 = ptrtoint ptr %mgr48 to i64, !dbg !538
  %a.ptr50 = inttoptr i64 %v.i6449 to ptr, !dbg !538
  %call51 = call ptr @process_ffi_handle_crash(ptr %a.ptr50, i64 0, i64 11), !dbg !538
  %r.nat52 = ptrtoint ptr %call51 to i64, !dbg !538
  %crash = alloca i64, align 8, !dbg !538
  store i64 %r.nat52, ptr %crash, align 8, !dbg !538
    #dbg_declare(ptr %crash, !513, !DIExpression(), !539)
  %s.ptr = inttoptr i64 %r.nat52 to ptr, !dbg !540
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !540
  %error_kind = load i64, ptr %field, align 8, !dbg !540
  %a.ptr53 = inttoptr i64 %error_kind to ptr, !dbg !540
  %call54 = call ptr @process_ffi_error_name(ptr %a.ptr53), !dbg !540
  %r.nat55 = ptrtoint ptr %call54 to i64, !dbg !540
  %crash_kind = alloca i64, align 8, !dbg !540
  store i64 %r.nat55, ptr %crash_kind, align 8, !dbg !540
    #dbg_declare(ptr %crash_kind, !514, !DIExpression(), !541)
  %s.ptr56 = inttoptr i64 %r.nat52 to ptr, !dbg !542
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 2, !dbg !542
  %error_message = load i64, ptr %field57, align 8, !dbg !542
  %streq = call i64 @str_eq(i64 %error_message, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !542
  %a.i158 = trunc i64 %streq to i1, !dbg !542
  %call59 = call i64 @bool_to_i64(i1 %a.i158), !dbg !542
  %crash_msg = alloca i64, align 8, !dbg !542
  store i64 %call59, ptr %crash_msg, align 8, !dbg !542
    #dbg_declare(ptr %crash_msg, !515, !DIExpression(), !543)
  %mgr60 = load ptr, ptr %mgr, align 8, !dbg !544
  %v.i6461 = ptrtoint ptr %mgr60 to i64, !dbg !544
  %a.ptr62 = inttoptr i64 %v.i6461 to ptr, !dbg !544
  %call63 = call i64 @process_ffi_crash_count(ptr %a.ptr62), !dbg !544
  %crash_count = alloca i64, align 8, !dbg !544
  store i64 %call63, ptr %crash_count, align 8, !dbg !544
    #dbg_declare(ptr %crash_count, !516, !DIExpression(), !545)
  %mgr64 = load ptr, ptr %mgr, align 8, !dbg !546
  %v.i6465 = ptrtoint ptr %mgr64 to i64, !dbg !546
  %a.ptr66 = inttoptr i64 %v.i6465 to ptr, !dbg !546
  %call67 = call i64 @process_ffi_worker_state(ptr %a.ptr66, i64 0), !dbg !546
  %a.ptr68 = inttoptr i64 %call67 to ptr, !dbg !546
  %call69 = call ptr @worker_state_name(ptr %a.ptr68), !dbg !546
  %r.nat70 = ptrtoint ptr %call69 to i64, !dbg !546
  %crash_state = alloca i64, align 8, !dbg !546
  store i64 %r.nat70, ptr %crash_state, align 8, !dbg !546
    #dbg_declare(ptr %crash_state, !517, !DIExpression(), !547)
  %mgr71 = load ptr, ptr %mgr, align 8, !dbg !548
  %v.i6472 = ptrtoint ptr %mgr71 to i64, !dbg !548
  %a.ptr73 = inttoptr i64 %v.i6472 to ptr, !dbg !548
  %call74 = call i1 @process_ffi_restart_worker(ptr %a.ptr73, i64 0), !dbg !548
  %p.nat75 = zext i1 %call74 to i64, !dbg !548
  %a.i176 = trunc i64 %p.nat75 to i1, !dbg !548
  %call77 = call i64 @bool_to_i64(i1 %a.i176), !dbg !548
  %restart_ok = alloca i64, align 8, !dbg !548
  store i64 %call77, ptr %restart_ok, align 8, !dbg !548
    #dbg_declare(ptr %restart_ok, !518, !DIExpression(), !549)
  %mgr78 = load ptr, ptr %mgr, align 8, !dbg !550
  %v.i6479 = ptrtoint ptr %mgr78 to i64, !dbg !550
  %a.ptr80 = inttoptr i64 %v.i6479 to ptr, !dbg !550
  %call81 = call i64 @process_ffi_worker_state(ptr %a.ptr80, i64 0), !dbg !550
  %a.ptr82 = inttoptr i64 %call81 to ptr, !dbg !550
  %call83 = call ptr @worker_state_name(ptr %a.ptr82), !dbg !550
  %r.nat84 = ptrtoint ptr %call83 to i64, !dbg !550
  %restart_state = alloca i64, align 8, !dbg !550
  store i64 %r.nat84, ptr %restart_state, align 8, !dbg !550
    #dbg_declare(ptr %restart_state, !519, !DIExpression(), !551)
  %mgr85 = load ptr, ptr %mgr, align 8, !dbg !552
  %v.i6486 = ptrtoint ptr %mgr85 to i64, !dbg !552
  %a.ptr87 = inttoptr i64 %v.i6486 to ptr, !dbg !552
  %call88 = call i64 @process_ffi_worker_restart_count(ptr %a.ptr87, i64 0), !dbg !552
  %restart_count = alloca i64, align 8, !dbg !552
  store i64 %call88, ptr %restart_count, align 8, !dbg !552
    #dbg_declare(ptr %restart_count, !520, !DIExpression(), !553)
  %mgr89 = load ptr, ptr %mgr, align 8, !dbg !554
  %v.i6490 = ptrtoint ptr %mgr89 to i64, !dbg !554
  %a.ptr91 = inttoptr i64 %v.i6490 to ptr, !dbg !554
  %call92 = call i64 @process_ffi_worker_last_signal(ptr %a.ptr91, i64 0), !dbg !554
  %last_signal = alloca i64, align 8, !dbg !554
  store i64 %call92, ptr %last_signal, align 8, !dbg !554
    #dbg_declare(ptr %last_signal, !521, !DIExpression(), !555)
  %istr = call ptr @__vela_i64_to_string(i64 %call9), !dbg !556
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !556
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !556
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !556
  %concat93 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !556
  %concat.i6494 = ptrtoint ptr %concat93 to i64, !dbg !556
  %istr95 = call ptr @__vela_i64_to_string(i64 %call15), !dbg !556
  %istr.i6496 = ptrtoint ptr %istr95 to i64, !dbg !556
  %concat97 = call ptr @__vela_string_concat(i64 %concat.i6494, i64 %istr.i6496), !dbg !556
  %concat.i6498 = ptrtoint ptr %concat97 to i64, !dbg !556
  %concat99 = call ptr @__vela_string_concat(i64 %concat.i6498, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !556
  %concat.i64100 = ptrtoint ptr %concat99 to i64, !dbg !556
  %concat101 = call ptr @__vela_string_concat(i64 %concat.i64100, i64 %r.nat22), !dbg !556
  %concat.i64102 = ptrtoint ptr %concat101 to i64, !dbg !556
  %concat103 = call ptr @__vela_string_concat(i64 %concat.i64102, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !556
  %concat.i64104 = ptrtoint ptr %concat103 to i64, !dbg !556
  %istr105 = call ptr @__vela_i64_to_string(i64 %call26), !dbg !556
  %istr.i64106 = ptrtoint ptr %istr105 to i64, !dbg !556
  %concat107 = call ptr @__vela_string_concat(i64 %concat.i64104, i64 %istr.i64106), !dbg !556
  %concat.i64108 = ptrtoint ptr %concat107 to i64, !dbg !556
  %concat109 = call ptr @__vela_string_concat(i64 %concat.i64108, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !556
  %concat.i64110 = ptrtoint ptr %concat109 to i64, !dbg !556
  %istr111 = call ptr @__vela_i64_to_string(i64 %call33), !dbg !556
  %istr.i64112 = ptrtoint ptr %istr111 to i64, !dbg !556
  %concat113 = call ptr @__vela_string_concat(i64 %concat.i64110, i64 %istr.i64112), !dbg !556
  %concat.i64114 = ptrtoint ptr %concat113 to i64, !dbg !556
  %concat115 = call ptr @__vela_string_concat(i64 %concat.i64114, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !556
  %concat.i64116 = ptrtoint ptr %concat115 to i64, !dbg !556
  %concat117 = call ptr @__vela_string_concat(i64 %concat.i64116, i64 %r.nat40), !dbg !556
  %concat.i64118 = ptrtoint ptr %concat117 to i64, !dbg !556
  %concat119 = call ptr @__vela_string_concat(i64 %concat.i64118, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !556
  %concat.i64120 = ptrtoint ptr %concat119 to i64, !dbg !556
  %istr121 = call ptr @__vela_i64_to_string(i64 %call47), !dbg !556
  %istr.i64122 = ptrtoint ptr %istr121 to i64, !dbg !556
  %concat123 = call ptr @__vela_string_concat(i64 %concat.i64120, i64 %istr.i64122), !dbg !556
  %concat.i64124 = ptrtoint ptr %concat123 to i64, !dbg !556
  %concat125 = call ptr @__vela_string_concat(i64 %concat.i64124, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !556
  %concat.i64126 = ptrtoint ptr %concat125 to i64, !dbg !556
  %concat127 = call ptr @__vela_string_concat(i64 %concat.i64126, i64 %r.nat55), !dbg !556
  %concat.i64128 = ptrtoint ptr %concat127 to i64, !dbg !556
  %concat129 = call ptr @__vela_string_concat(i64 %concat.i64128, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !556
  %concat.i64130 = ptrtoint ptr %concat129 to i64, !dbg !556
  %istr131 = call ptr @__vela_i64_to_string(i64 %call59), !dbg !556
  %istr.i64132 = ptrtoint ptr %istr131 to i64, !dbg !556
  %concat133 = call ptr @__vela_string_concat(i64 %concat.i64130, i64 %istr.i64132), !dbg !556
  %concat.i64134 = ptrtoint ptr %concat133 to i64, !dbg !556
  %concat135 = call ptr @__vela_string_concat(i64 %concat.i64134, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !556
  %concat.i64136 = ptrtoint ptr %concat135 to i64, !dbg !556
  %istr137 = call ptr @__vela_i64_to_string(i64 %call63), !dbg !556
  %istr.i64138 = ptrtoint ptr %istr137 to i64, !dbg !556
  %concat139 = call ptr @__vela_string_concat(i64 %concat.i64136, i64 %istr.i64138), !dbg !556
  %concat.i64140 = ptrtoint ptr %concat139 to i64, !dbg !556
  %concat141 = call ptr @__vela_string_concat(i64 %concat.i64140, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !556
  %concat.i64142 = ptrtoint ptr %concat141 to i64, !dbg !556
  %concat143 = call ptr @__vela_string_concat(i64 %concat.i64142, i64 %r.nat70), !dbg !556
  %concat.i64144 = ptrtoint ptr %concat143 to i64, !dbg !556
  %concat145 = call ptr @__vela_string_concat(i64 %concat.i64144, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !556
  %concat.i64146 = ptrtoint ptr %concat145 to i64, !dbg !556
  %istr147 = call ptr @__vela_i64_to_string(i64 %call77), !dbg !556
  %istr.i64148 = ptrtoint ptr %istr147 to i64, !dbg !556
  %concat149 = call ptr @__vela_string_concat(i64 %concat.i64146, i64 %istr.i64148), !dbg !556
  %concat.i64150 = ptrtoint ptr %concat149 to i64, !dbg !556
  %concat151 = call ptr @__vela_string_concat(i64 %concat.i64150, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !556
  %concat.i64152 = ptrtoint ptr %concat151 to i64, !dbg !556
  %concat153 = call ptr @__vela_string_concat(i64 %concat.i64152, i64 %r.nat84), !dbg !556
  %concat.i64154 = ptrtoint ptr %concat153 to i64, !dbg !556
  %concat155 = call ptr @__vela_string_concat(i64 %concat.i64154, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !556
  %concat.i64156 = ptrtoint ptr %concat155 to i64, !dbg !556
  %istr157 = call ptr @__vela_i64_to_string(i64 %call88), !dbg !556
  %istr.i64158 = ptrtoint ptr %istr157 to i64, !dbg !556
  %concat159 = call ptr @__vela_string_concat(i64 %concat.i64156, i64 %istr.i64158), !dbg !556
  %concat.i64160 = ptrtoint ptr %concat159 to i64, !dbg !556
  %concat161 = call ptr @__vela_string_concat(i64 %concat.i64160, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !556
  %concat.i64162 = ptrtoint ptr %concat161 to i64, !dbg !556
  %istr163 = call ptr @__vela_i64_to_string(i64 %call92), !dbg !556
  %istr.i64164 = ptrtoint ptr %istr163 to i64, !dbg !556
  %concat165 = call ptr @__vela_string_concat(i64 %concat.i64162, i64 %istr.i64164), !dbg !556
  %concat.i64166 = ptrtoint ptr %concat165 to i64, !dbg !556
  %ret.ptr = inttoptr i64 %concat.i64166 to ptr, !dbg !556
  ret ptr %ret.ptr, !dbg !556
}

declare i64 @str_eq(ptr, ptr)

define ptr @process_ffi_test_find_idle_report() !dbg !557 {
entry:
  %mgr = alloca ptr, align 8, !dbg !562
  %call = call ptr @worker_config_default(), !dbg !562
  %r.nat = ptrtoint ptr %call to i64, !dbg !562
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !562
  %call1 = call ptr @process_ffi_manager_new(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr), ptr %a.ptr), !dbg !562
  %r.nat2 = ptrtoint ptr %call1 to i64, !dbg !562
  store i64 %r.nat2, ptr %mgr, align 8, !dbg !562
    #dbg_declare(ptr %mgr, !559, !DIExpression(), !563)
  %mgr3 = load ptr, ptr %mgr, align 8, !dbg !562
  %v.i64 = ptrtoint ptr %mgr3 to i64, !dbg !562
  %a.ptr4 = inttoptr i64 %v.i64 to ptr, !dbg !562
  %call5 = call i1 @process_ffi_init_pool(ptr %a.ptr4), !dbg !562
  %p.nat = zext i1 %call5 to i64, !dbg !562
  %mgr6 = load ptr, ptr %mgr, align 8, !dbg !562
  %v.i647 = ptrtoint ptr %mgr6 to i64, !dbg !562
  %a.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !562
  %call9 = call i1 @process_ffi_mark_busy(ptr %a.ptr8, i64 0), !dbg !562
  %p.nat10 = zext i1 %call9 to i64, !dbg !562
  %mgr11 = load ptr, ptr %mgr, align 8, !dbg !564
  %v.i6412 = ptrtoint ptr %mgr11 to i64, !dbg !564
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !564
  %call14 = call i64 @process_ffi_find_idle_worker(ptr %a.ptr13), !dbg !564
  %after_one_busy = alloca i64, align 8, !dbg !564
  store i64 %call14, ptr %after_one_busy, align 8, !dbg !564
    #dbg_declare(ptr %after_one_busy, !560, !DIExpression(), !565)
  %mgr15 = load ptr, ptr %mgr, align 8, !dbg !564
  %v.i6416 = ptrtoint ptr %mgr15 to i64, !dbg !564
  %a.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !564
  %call18 = call i1 @process_ffi_mark_busy(ptr %a.ptr17, i64 1), !dbg !564
  %p.nat19 = zext i1 %call18 to i64, !dbg !564
  %mgr20 = load ptr, ptr %mgr, align 8, !dbg !566
  %v.i6421 = ptrtoint ptr %mgr20 to i64, !dbg !566
  %a.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !566
  %call23 = call i64 @process_ffi_find_idle_worker(ptr %a.ptr22), !dbg !566
  %all_busy = alloca i64, align 8, !dbg !566
  store i64 %call23, ptr %all_busy, align 8, !dbg !566
    #dbg_declare(ptr %all_busy, !561, !DIExpression(), !567)
  %istr = call ptr @__vela_i64_to_string(i64 %call14), !dbg !568
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !568
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !568
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !568
  %concat24 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !568
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !568
  %istr26 = call ptr @__vela_i64_to_string(i64 %call23), !dbg !568
  %istr.i6427 = ptrtoint ptr %istr26 to i64, !dbg !568
  %concat28 = call ptr @__vela_string_concat(i64 %concat.i6425, i64 %istr.i6427), !dbg !568
  %concat.i6429 = ptrtoint ptr %concat28 to i64, !dbg !568
  %ret.ptr = inttoptr i64 %concat.i6429 to ptr, !dbg !568
  ret ptr %ret.ptr, !dbg !568
}

define ptr @process_ffi_test_dispatch_report() !dbg !569 {
entry:
  %pre_mgr = alloca ptr, align 8, !dbg !588
  %call = call ptr @worker_config_default(), !dbg !588
  %r.nat = ptrtoint ptr %call to i64, !dbg !588
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !588
  %call1 = call ptr @process_ffi_manager_new(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr), ptr %a.ptr), !dbg !588
  %r.nat2 = ptrtoint ptr %call1 to i64, !dbg !588
  store i64 %r.nat2, ptr %pre_mgr, align 8, !dbg !588
    #dbg_declare(ptr %pre_mgr, !571, !DIExpression(), !589)
  %pre_mgr3 = load ptr, ptr %pre_mgr, align 8, !dbg !590
  %v.i64 = ptrtoint ptr %pre_mgr3 to i64, !dbg !590
  %a.ptr4 = inttoptr i64 %v.i64 to ptr, !dbg !590
  %call5 = call ptr @process_ffi_dispatch0(ptr %a.ptr4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr)), !dbg !590
  %r.nat6 = ptrtoint ptr %call5 to i64, !dbg !590
  %pre = alloca i64, align 8, !dbg !590
  store i64 %r.nat6, ptr %pre, align 8, !dbg !590
    #dbg_declare(ptr %pre, !572, !DIExpression(), !591)
  %s.ptr = inttoptr i64 %r.nat6 to ptr, !dbg !592
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !592
  %error_kind = load i64, ptr %field, align 8, !dbg !592
  %a.ptr7 = inttoptr i64 %error_kind to ptr, !dbg !592
  %call8 = call ptr @process_ffi_error_name(ptr %a.ptr7), !dbg !592
  %r.nat9 = ptrtoint ptr %call8 to i64, !dbg !592
  %pre_kind = alloca i64, align 8, !dbg !592
  store i64 %r.nat9, ptr %pre_kind, align 8, !dbg !592
    #dbg_declare(ptr %pre_kind, !573, !DIExpression(), !593)
  %s.ptr10 = inttoptr i64 %r.nat6 to ptr, !dbg !594
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !594
  %error_message = load i64, ptr %field11, align 8, !dbg !594
  %streq = call i64 @str_eq(i64 %error_message, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !594
  %a.i1 = trunc i64 %streq to i1, !dbg !594
  %call12 = call i64 @bool_to_i64(i1 %a.i1), !dbg !594
  %pre_msg = alloca i64, align 8, !dbg !594
  store i64 %call12, ptr %pre_msg, align 8, !dbg !594
    #dbg_declare(ptr %pre_msg, !574, !DIExpression(), !595)
  %mgr = alloca ptr, align 8, !dbg !596
  %call13 = call ptr @worker_config_default(), !dbg !596
  %r.nat14 = ptrtoint ptr %call13 to i64, !dbg !596
  %a.ptr15 = inttoptr i64 %r.nat14 to ptr, !dbg !596
  %call16 = call ptr @process_ffi_manager_new(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr), ptr %a.ptr15), !dbg !596
  %r.nat17 = ptrtoint ptr %call16 to i64, !dbg !596
  store i64 %r.nat17, ptr %mgr, align 8, !dbg !596
    #dbg_declare(ptr %mgr, !575, !DIExpression(), !597)
  %mgr18 = load ptr, ptr %mgr, align 8, !dbg !596
  %v.i6419 = ptrtoint ptr %mgr18 to i64, !dbg !596
  %a.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !596
  %call21 = call i1 @process_ffi_init_pool(ptr %a.ptr20), !dbg !596
  %p.nat = zext i1 %call21 to i64, !dbg !596
  %mgr22 = load ptr, ptr %mgr, align 8, !dbg !598
  %v.i6423 = ptrtoint ptr %mgr22 to i64, !dbg !598
  %a.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !598
  %call25 = call ptr @process_ffi_dispatch0(ptr %a.ptr24, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64) to ptr)), !dbg !598
  %r.nat26 = ptrtoint ptr %call25 to i64, !dbg !598
  %d1 = alloca i64, align 8, !dbg !598
  store i64 %r.nat26, ptr %d1, align 8, !dbg !598
    #dbg_declare(ptr %d1, !576, !DIExpression(), !599)
  %s.ptr27 = inttoptr i64 %r.nat26 to ptr, !dbg !600
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 0, !dbg !600
  %success = load i64, ptr %field28, align 8, !dbg !600
  %a.i129 = trunc i64 %success to i1, !dbg !600
  %call30 = call i64 @bool_to_i64(i1 %a.i129), !dbg !600
  %d1_ok = alloca i64, align 8, !dbg !600
  store i64 %call30, ptr %d1_ok, align 8, !dbg !600
    #dbg_declare(ptr %d1_ok, !577, !DIExpression(), !601)
  %s.ptr31 = inttoptr i64 %r.nat26 to ptr, !dbg !602
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 3, !dbg !602
  %worker_id = load i64, ptr %field32, align 8, !dbg !602
  %d1_worker = alloca i64, align 8, !dbg !602
  store i64 %worker_id, ptr %d1_worker, align 8, !dbg !602
    #dbg_declare(ptr %d1_worker, !578, !DIExpression(), !603)
  %mgr33 = load ptr, ptr %mgr, align 8, !dbg !604
  %v.i6434 = ptrtoint ptr %mgr33 to i64, !dbg !604
  %a.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !604
  %call36 = call i64 @process_ffi_active_count(ptr %a.ptr35), !dbg !604
  %a1 = alloca i64, align 8, !dbg !604
  store i64 %call36, ptr %a1, align 8, !dbg !604
    #dbg_declare(ptr %a1, !579, !DIExpression(), !605)
  %mgr37 = load ptr, ptr %mgr, align 8, !dbg !606
  %v.i6438 = ptrtoint ptr %mgr37 to i64, !dbg !606
  %a.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !606
  %call40 = call ptr @process_ffi_dispatch0(ptr %a.ptr39, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr)), !dbg !606
  %r.nat41 = ptrtoint ptr %call40 to i64, !dbg !606
  %d2 = alloca i64, align 8, !dbg !606
  store i64 %r.nat41, ptr %d2, align 8, !dbg !606
    #dbg_declare(ptr %d2, !580, !DIExpression(), !607)
  %s.ptr42 = inttoptr i64 %r.nat41 to ptr, !dbg !608
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 0, !dbg !608
  %success44 = load i64, ptr %field43, align 8, !dbg !608
  %a.i145 = trunc i64 %success44 to i1, !dbg !608
  %call46 = call i64 @bool_to_i64(i1 %a.i145), !dbg !608
  %d2_ok = alloca i64, align 8, !dbg !608
  store i64 %call46, ptr %d2_ok, align 8, !dbg !608
    #dbg_declare(ptr %d2_ok, !581, !DIExpression(), !609)
  %s.ptr47 = inttoptr i64 %r.nat41 to ptr, !dbg !610
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 3, !dbg !610
  %worker_id49 = load i64, ptr %field48, align 8, !dbg !610
  %d2_worker = alloca i64, align 8, !dbg !610
  store i64 %worker_id49, ptr %d2_worker, align 8, !dbg !610
    #dbg_declare(ptr %d2_worker, !582, !DIExpression(), !611)
  %mgr50 = load ptr, ptr %mgr, align 8, !dbg !612
  %v.i6451 = ptrtoint ptr %mgr50 to i64, !dbg !612
  %a.ptr52 = inttoptr i64 %v.i6451 to ptr, !dbg !612
  %call53 = call i64 @process_ffi_active_count(ptr %a.ptr52), !dbg !612
  %a2 = alloca i64, align 8, !dbg !612
  store i64 %call53, ptr %a2, align 8, !dbg !612
    #dbg_declare(ptr %a2, !583, !DIExpression(), !613)
  %mgr54 = load ptr, ptr %mgr, align 8, !dbg !614
  %v.i6455 = ptrtoint ptr %mgr54 to i64, !dbg !614
  %a.ptr56 = inttoptr i64 %v.i6455 to ptr, !dbg !614
  %call57 = call ptr @process_ffi_dispatch0(ptr %a.ptr56, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64) to ptr)), !dbg !614
  %r.nat58 = ptrtoint ptr %call57 to i64, !dbg !614
  %d3 = alloca i64, align 8, !dbg !614
  store i64 %r.nat58, ptr %d3, align 8, !dbg !614
    #dbg_declare(ptr %d3, !584, !DIExpression(), !615)
  %s.ptr59 = inttoptr i64 %r.nat58 to ptr, !dbg !616
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 1, !dbg !616
  %error_kind61 = load i64, ptr %field60, align 8, !dbg !616
  %a.ptr62 = inttoptr i64 %error_kind61 to ptr, !dbg !616
  %call63 = call ptr @process_ffi_error_name(ptr %a.ptr62), !dbg !616
  %r.nat64 = ptrtoint ptr %call63 to i64, !dbg !616
  %d3_kind = alloca i64, align 8, !dbg !616
  store i64 %r.nat64, ptr %d3_kind, align 8, !dbg !616
    #dbg_declare(ptr %d3_kind, !585, !DIExpression(), !617)
  %s.ptr65 = inttoptr i64 %r.nat58 to ptr, !dbg !618
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 2, !dbg !618
  %error_message67 = load i64, ptr %field66, align 8, !dbg !618
  %streq68 = call i64 @str_eq(i64 %error_message67, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !618
  %a.i169 = trunc i64 %streq68 to i1, !dbg !618
  %call70 = call i64 @bool_to_i64(i1 %a.i169), !dbg !618
  %d3_msg = alloca i64, align 8, !dbg !618
  store i64 %call70, ptr %d3_msg, align 8, !dbg !618
    #dbg_declare(ptr %d3_msg, !586, !DIExpression(), !619)
  %mgr71 = load ptr, ptr %mgr, align 8, !dbg !620
  %v.i6472 = ptrtoint ptr %mgr71 to i64, !dbg !620
  %a.ptr73 = inttoptr i64 %v.i6472 to ptr, !dbg !620
  %call74 = call i64 @process_ffi_total_calls(ptr %a.ptr73), !dbg !620
  %calls = alloca i64, align 8, !dbg !620
  store i64 %call74, ptr %calls, align 8, !dbg !620
    #dbg_declare(ptr %calls, !587, !DIExpression(), !621)
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64), i64 %r.nat9), !dbg !622
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !622
  %concat75 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !622
  %concat.i6476 = ptrtoint ptr %concat75 to i64, !dbg !622
  %istr = call ptr @__vela_i64_to_string(i64 %call12), !dbg !622
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !622
  %concat77 = call ptr @__vela_string_concat(i64 %concat.i6476, i64 %istr.i64), !dbg !622
  %concat.i6478 = ptrtoint ptr %concat77 to i64, !dbg !622
  %concat79 = call ptr @__vela_string_concat(i64 %concat.i6478, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !622
  %concat.i6480 = ptrtoint ptr %concat79 to i64, !dbg !622
  %istr81 = call ptr @__vela_i64_to_string(i64 %call30), !dbg !622
  %istr.i6482 = ptrtoint ptr %istr81 to i64, !dbg !622
  %concat83 = call ptr @__vela_string_concat(i64 %concat.i6480, i64 %istr.i6482), !dbg !622
  %concat.i6484 = ptrtoint ptr %concat83 to i64, !dbg !622
  %concat85 = call ptr @__vela_string_concat(i64 %concat.i6484, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !622
  %concat.i6486 = ptrtoint ptr %concat85 to i64, !dbg !622
  %istr87 = call ptr @__vela_i64_to_string(i64 %worker_id), !dbg !622
  %istr.i6488 = ptrtoint ptr %istr87 to i64, !dbg !622
  %concat89 = call ptr @__vela_string_concat(i64 %concat.i6486, i64 %istr.i6488), !dbg !622
  %concat.i6490 = ptrtoint ptr %concat89 to i64, !dbg !622
  %concat91 = call ptr @__vela_string_concat(i64 %concat.i6490, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !622
  %concat.i6492 = ptrtoint ptr %concat91 to i64, !dbg !622
  %istr93 = call ptr @__vela_i64_to_string(i64 %call36), !dbg !622
  %istr.i6494 = ptrtoint ptr %istr93 to i64, !dbg !622
  %concat95 = call ptr @__vela_string_concat(i64 %concat.i6492, i64 %istr.i6494), !dbg !622
  %concat.i6496 = ptrtoint ptr %concat95 to i64, !dbg !622
  %concat97 = call ptr @__vela_string_concat(i64 %concat.i6496, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !622
  %concat.i6498 = ptrtoint ptr %concat97 to i64, !dbg !622
  %istr99 = call ptr @__vela_i64_to_string(i64 %call46), !dbg !622
  %istr.i64100 = ptrtoint ptr %istr99 to i64, !dbg !622
  %concat101 = call ptr @__vela_string_concat(i64 %concat.i6498, i64 %istr.i64100), !dbg !622
  %concat.i64102 = ptrtoint ptr %concat101 to i64, !dbg !622
  %concat103 = call ptr @__vela_string_concat(i64 %concat.i64102, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !622
  %concat.i64104 = ptrtoint ptr %concat103 to i64, !dbg !622
  %istr105 = call ptr @__vela_i64_to_string(i64 %worker_id49), !dbg !622
  %istr.i64106 = ptrtoint ptr %istr105 to i64, !dbg !622
  %concat107 = call ptr @__vela_string_concat(i64 %concat.i64104, i64 %istr.i64106), !dbg !622
  %concat.i64108 = ptrtoint ptr %concat107 to i64, !dbg !622
  %concat109 = call ptr @__vela_string_concat(i64 %concat.i64108, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !622
  %concat.i64110 = ptrtoint ptr %concat109 to i64, !dbg !622
  %istr111 = call ptr @__vela_i64_to_string(i64 %call53), !dbg !622
  %istr.i64112 = ptrtoint ptr %istr111 to i64, !dbg !622
  %concat113 = call ptr @__vela_string_concat(i64 %concat.i64110, i64 %istr.i64112), !dbg !622
  %concat.i64114 = ptrtoint ptr %concat113 to i64, !dbg !622
  %concat115 = call ptr @__vela_string_concat(i64 %concat.i64114, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !622
  %concat.i64116 = ptrtoint ptr %concat115 to i64, !dbg !622
  %concat117 = call ptr @__vela_string_concat(i64 %concat.i64116, i64 %r.nat64), !dbg !622
  %concat.i64118 = ptrtoint ptr %concat117 to i64, !dbg !622
  %concat119 = call ptr @__vela_string_concat(i64 %concat.i64118, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !622
  %concat.i64120 = ptrtoint ptr %concat119 to i64, !dbg !622
  %istr121 = call ptr @__vela_i64_to_string(i64 %call70), !dbg !622
  %istr.i64122 = ptrtoint ptr %istr121 to i64, !dbg !622
  %concat123 = call ptr @__vela_string_concat(i64 %concat.i64120, i64 %istr.i64122), !dbg !622
  %concat.i64124 = ptrtoint ptr %concat123 to i64, !dbg !622
  %concat125 = call ptr @__vela_string_concat(i64 %concat.i64124, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !622
  %concat.i64126 = ptrtoint ptr %concat125 to i64, !dbg !622
  %istr127 = call ptr @__vela_i64_to_string(i64 %call74), !dbg !622
  %istr.i64128 = ptrtoint ptr %istr127 to i64, !dbg !622
  %concat129 = call ptr @__vela_string_concat(i64 %concat.i64126, i64 %istr.i64128), !dbg !622
  %concat.i64130 = ptrtoint ptr %concat129 to i64, !dbg !622
  %ret.ptr = inttoptr i64 %concat.i64130 to ptr, !dbg !622
  ret ptr %ret.ptr, !dbg !622
}

define ptr @process_ffi_test_crash_limit_report() !dbg !623 {
entry:
  %mgr = alloca ptr, align 8, !dbg !631
  %call = call ptr @worker_config_default(), !dbg !631
  %r.nat = ptrtoint ptr %call to i64, !dbg !631
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !631
  %call1 = call ptr @process_ffi_manager_new(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64) to ptr), ptr %a.ptr), !dbg !631
  %r.nat2 = ptrtoint ptr %call1 to i64, !dbg !631
  store i64 %r.nat2, ptr %mgr, align 8, !dbg !631
    #dbg_declare(ptr %mgr, !625, !DIExpression(), !632)
  %mgr3 = load ptr, ptr %mgr, align 8, !dbg !631
  %v.i64 = ptrtoint ptr %mgr3 to i64, !dbg !631
  %a.ptr4 = inttoptr i64 %v.i64 to ptr, !dbg !631
  %call5 = call i1 @process_ffi_init_pool(ptr %a.ptr4), !dbg !631
  %p.nat = zext i1 %call5 to i64, !dbg !631
  %mgr6 = load ptr, ptr %mgr, align 8, !dbg !631
  %v.i647 = ptrtoint ptr %mgr6 to i64, !dbg !631
  %a.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !631
  %call9 = call i1 @process_ffi_mark_busy(ptr %a.ptr8, i64 0), !dbg !631
  %p.nat10 = zext i1 %call9 to i64, !dbg !631
  %mgr11 = load ptr, ptr %mgr, align 8, !dbg !631
  %v.i6412 = ptrtoint ptr %mgr11 to i64, !dbg !631
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !631
  %call14 = call ptr @process_ffi_handle_crash(ptr %a.ptr13, i64 0, i64 9), !dbg !631
  %r.nat15 = ptrtoint ptr %call14 to i64, !dbg !631
  %mgr16 = load ptr, ptr %mgr, align 8, !dbg !631
  %v.i6417 = ptrtoint ptr %mgr16 to i64, !dbg !631
  %a.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !631
  %call19 = call i1 @process_ffi_restart_worker(ptr %a.ptr18, i64 0), !dbg !631
  %p.nat20 = zext i1 %call19 to i64, !dbg !631
  %mgr21 = load ptr, ptr %mgr, align 8, !dbg !631
  %v.i6422 = ptrtoint ptr %mgr21 to i64, !dbg !631
  %a.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !631
  %call24 = call i1 @process_ffi_mark_busy(ptr %a.ptr23, i64 0), !dbg !631
  %p.nat25 = zext i1 %call24 to i64, !dbg !631
  %mgr26 = load ptr, ptr %mgr, align 8, !dbg !631
  %v.i6427 = ptrtoint ptr %mgr26 to i64, !dbg !631
  %a.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !631
  %call29 = call ptr @process_ffi_handle_crash(ptr %a.ptr28, i64 0, i64 9), !dbg !631
  %r.nat30 = ptrtoint ptr %call29 to i64, !dbg !631
  %mgr31 = load ptr, ptr %mgr, align 8, !dbg !631
  %v.i6432 = ptrtoint ptr %mgr31 to i64, !dbg !631
  %a.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !631
  %call34 = call i1 @process_ffi_restart_worker(ptr %a.ptr33, i64 0), !dbg !631
  %p.nat35 = zext i1 %call34 to i64, !dbg !631
  %mgr36 = load ptr, ptr %mgr, align 8, !dbg !631
  %v.i6437 = ptrtoint ptr %mgr36 to i64, !dbg !631
  %a.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !631
  %call39 = call i1 @process_ffi_mark_busy(ptr %a.ptr38, i64 0), !dbg !631
  %p.nat40 = zext i1 %call39 to i64, !dbg !631
  %mgr41 = load ptr, ptr %mgr, align 8, !dbg !631
  %v.i6442 = ptrtoint ptr %mgr41 to i64, !dbg !631
  %a.ptr43 = inttoptr i64 %v.i6442 to ptr, !dbg !631
  %call44 = call ptr @process_ffi_handle_crash(ptr %a.ptr43, i64 0, i64 9), !dbg !631
  %r.nat45 = ptrtoint ptr %call44 to i64, !dbg !631
  %mgr46 = load ptr, ptr %mgr, align 8, !dbg !631
  %v.i6447 = ptrtoint ptr %mgr46 to i64, !dbg !631
  %a.ptr48 = inttoptr i64 %v.i6447 to ptr, !dbg !631
  %call49 = call i1 @process_ffi_restart_worker(ptr %a.ptr48, i64 0), !dbg !631
  %p.nat50 = zext i1 %call49 to i64, !dbg !631
  %mgr51 = load ptr, ptr %mgr, align 8, !dbg !631
  %v.i6452 = ptrtoint ptr %mgr51 to i64, !dbg !631
  %a.ptr53 = inttoptr i64 %v.i6452 to ptr, !dbg !631
  %call54 = call i1 @process_ffi_mark_busy(ptr %a.ptr53, i64 0), !dbg !631
  %p.nat55 = zext i1 %call54 to i64, !dbg !631
  %mgr56 = load ptr, ptr %mgr, align 8, !dbg !633
  %v.i6457 = ptrtoint ptr %mgr56 to i64, !dbg !633
  %a.ptr58 = inttoptr i64 %v.i6457 to ptr, !dbg !633
  %call59 = call ptr @process_ffi_handle_crash(ptr %a.ptr58, i64 0, i64 9), !dbg !633
  %r.nat60 = ptrtoint ptr %call59 to i64, !dbg !633
  %limit = alloca i64, align 8, !dbg !633
  store i64 %r.nat60, ptr %limit, align 8, !dbg !633
    #dbg_declare(ptr %limit, !626, !DIExpression(), !634)
  %s.ptr = inttoptr i64 %r.nat60 to ptr, !dbg !635
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !635
  %error_kind = load i64, ptr %field, align 8, !dbg !635
  %a.ptr61 = inttoptr i64 %error_kind to ptr, !dbg !635
  %call62 = call ptr @process_ffi_error_name(ptr %a.ptr61), !dbg !635
  %r.nat63 = ptrtoint ptr %call62 to i64, !dbg !635
  %kind = alloca i64, align 8, !dbg !635
  store i64 %r.nat63, ptr %kind, align 8, !dbg !635
    #dbg_declare(ptr %kind, !627, !DIExpression(), !636)
  %mgr64 = load ptr, ptr %mgr, align 8, !dbg !637
  %v.i6465 = ptrtoint ptr %mgr64 to i64, !dbg !637
  %a.ptr66 = inttoptr i64 %v.i6465 to ptr, !dbg !637
  %call67 = call i64 @process_ffi_crash_count(ptr %a.ptr66), !dbg !637
  %count = alloca i64, align 8, !dbg !637
  store i64 %call67, ptr %count, align 8, !dbg !637
    #dbg_declare(ptr %count, !628, !DIExpression(), !638)
  %mgr68 = load ptr, ptr %mgr, align 8, !dbg !639
  %v.i6469 = ptrtoint ptr %mgr68 to i64, !dbg !639
  %a.ptr70 = inttoptr i64 %v.i6469 to ptr, !dbg !639
  %call71 = call i64 @process_ffi_worker_state(ptr %a.ptr70, i64 0), !dbg !639
  %a.ptr72 = inttoptr i64 %call71 to ptr, !dbg !639
  %call73 = call ptr @worker_state_name(ptr %a.ptr72), !dbg !639
  %r.nat74 = ptrtoint ptr %call73 to i64, !dbg !639
  %state = alloca i64, align 8, !dbg !639
  store i64 %r.nat74, ptr %state, align 8, !dbg !639
    #dbg_declare(ptr %state, !629, !DIExpression(), !640)
  %mgr75 = load ptr, ptr %mgr, align 8, !dbg !641
  %v.i6476 = ptrtoint ptr %mgr75 to i64, !dbg !641
  %a.ptr77 = inttoptr i64 %v.i6476 to ptr, !dbg !641
  %call78 = call i64 @process_ffi_worker_restart_count(ptr %a.ptr77, i64 0), !dbg !641
  %restarts = alloca i64, align 8, !dbg !641
  store i64 %call78, ptr %restarts, align 8, !dbg !641
    #dbg_declare(ptr %restarts, !630, !DIExpression(), !642)
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64), i64 %r.nat63), !dbg !643
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !643
  %concat79 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !643
  %concat.i6480 = ptrtoint ptr %concat79 to i64, !dbg !643
  %istr = call ptr @__vela_i64_to_string(i64 %call67), !dbg !643
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !643
  %concat81 = call ptr @__vela_string_concat(i64 %concat.i6480, i64 %istr.i64), !dbg !643
  %concat.i6482 = ptrtoint ptr %concat81 to i64, !dbg !643
  %concat83 = call ptr @__vela_string_concat(i64 %concat.i6482, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !643
  %concat.i6484 = ptrtoint ptr %concat83 to i64, !dbg !643
  %concat85 = call ptr @__vela_string_concat(i64 %concat.i6484, i64 %r.nat74), !dbg !643
  %concat.i6486 = ptrtoint ptr %concat85 to i64, !dbg !643
  %concat87 = call ptr @__vela_string_concat(i64 %concat.i6486, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !643
  %concat.i6488 = ptrtoint ptr %concat87 to i64, !dbg !643
  %istr89 = call ptr @__vela_i64_to_string(i64 %call78), !dbg !643
  %istr.i6490 = ptrtoint ptr %istr89 to i64, !dbg !643
  %concat91 = call ptr @__vela_string_concat(i64 %concat.i6488, i64 %istr.i6490), !dbg !643
  %concat.i6492 = ptrtoint ptr %concat91 to i64, !dbg !643
  %ret.ptr = inttoptr i64 %concat.i6492 to ptr, !dbg !643
  ret ptr %ret.ptr, !dbg !643
}

define ptr @process_ffi_test_timeout_report() !dbg !644 {
entry:
  %mgr = alloca ptr, align 8, !dbg !656
  %call = call ptr @worker_config_default(), !dbg !656
  %r.nat = ptrtoint ptr %call to i64, !dbg !656
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !656
  %call1 = call ptr @process_ffi_manager_new(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64) to ptr), ptr %a.ptr), !dbg !656
  %r.nat2 = ptrtoint ptr %call1 to i64, !dbg !656
  store i64 %r.nat2, ptr %mgr, align 8, !dbg !656
    #dbg_declare(ptr %mgr, !646, !DIExpression(), !657)
  %mgr3 = load ptr, ptr %mgr, align 8, !dbg !656
  %v.i64 = ptrtoint ptr %mgr3 to i64, !dbg !656
  %a.ptr4 = inttoptr i64 %v.i64 to ptr, !dbg !656
  %call5 = call i1 @process_ffi_init_pool(ptr %a.ptr4), !dbg !656
  %p.nat = zext i1 %call5 to i64, !dbg !656
  %mgr6 = load ptr, ptr %mgr, align 8, !dbg !656
  %v.i647 = ptrtoint ptr %mgr6 to i64, !dbg !656
  %a.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !656
  %call9 = call i1 @process_ffi_mark_busy(ptr %a.ptr8, i64 0), !dbg !656
  %p.nat10 = zext i1 %call9 to i64, !dbg !656
  %mgr11 = load ptr, ptr %mgr, align 8, !dbg !658
  %v.i6412 = ptrtoint ptr %mgr11 to i64, !dbg !658
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !658
  %call14 = call ptr @process_ffi_handle_timeout(ptr %a.ptr13, i64 0), !dbg !658
  %r.nat15 = ptrtoint ptr %call14 to i64, !dbg !658
  %first = alloca i64, align 8, !dbg !658
  store i64 %r.nat15, ptr %first, align 8, !dbg !658
    #dbg_declare(ptr %first, !647, !DIExpression(), !659)
  %s.ptr = inttoptr i64 %r.nat15 to ptr, !dbg !660
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !660
  %error_kind = load i64, ptr %field, align 8, !dbg !660
  %a.ptr16 = inttoptr i64 %error_kind to ptr, !dbg !660
  %call17 = call ptr @process_ffi_error_name(ptr %a.ptr16), !dbg !660
  %r.nat18 = ptrtoint ptr %call17 to i64, !dbg !660
  %kind1 = alloca i64, align 8, !dbg !660
  store i64 %r.nat18, ptr %kind1, align 8, !dbg !660
    #dbg_declare(ptr %kind1, !648, !DIExpression(), !661)
  %mgr19 = load ptr, ptr %mgr, align 8, !dbg !662
  %v.i6420 = ptrtoint ptr %mgr19 to i64, !dbg !662
  %a.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !662
  %call22 = call i64 @process_ffi_worker_state(ptr %a.ptr21, i64 0), !dbg !662
  %a.ptr23 = inttoptr i64 %call22 to ptr, !dbg !662
  %call24 = call ptr @worker_state_name(ptr %a.ptr23), !dbg !662
  %r.nat25 = ptrtoint ptr %call24 to i64, !dbg !662
  %state1 = alloca i64, align 8, !dbg !662
  store i64 %r.nat25, ptr %state1, align 8, !dbg !662
    #dbg_declare(ptr %state1, !649, !DIExpression(), !663)
  %mgr26 = load ptr, ptr %mgr, align 8, !dbg !664
  %v.i6427 = ptrtoint ptr %mgr26 to i64, !dbg !664
  %a.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !664
  %call29 = call i64 @process_ffi_timeout_count(ptr %a.ptr28), !dbg !664
  %count1 = alloca i64, align 8, !dbg !664
  store i64 %call29, ptr %count1, align 8, !dbg !664
    #dbg_declare(ptr %count1, !650, !DIExpression(), !665)
  %mgr30 = load ptr, ptr %mgr, align 8, !dbg !666
  %v.i6431 = ptrtoint ptr %mgr30 to i64, !dbg !666
  %a.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !666
  %call33 = call i1 @process_ffi_restart_worker(ptr %a.ptr32, i64 0), !dbg !666
  %p.nat34 = zext i1 %call33 to i64, !dbg !666
  %a.i1 = trunc i64 %p.nat34 to i1, !dbg !666
  %call35 = call i64 @bool_to_i64(i1 %a.i1), !dbg !666
  %restart = alloca i64, align 8, !dbg !666
  store i64 %call35, ptr %restart, align 8, !dbg !666
    #dbg_declare(ptr %restart, !651, !DIExpression(), !667)
  %mgr36 = load ptr, ptr %mgr, align 8, !dbg !666
  %v.i6437 = ptrtoint ptr %mgr36 to i64, !dbg !666
  %a.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !666
  %call39 = call i1 @process_ffi_mark_busy(ptr %a.ptr38, i64 0), !dbg !666
  %p.nat40 = zext i1 %call39 to i64, !dbg !666
  %mgr41 = load ptr, ptr %mgr, align 8, !dbg !666
  %v.i6442 = ptrtoint ptr %mgr41 to i64, !dbg !666
  %a.ptr43 = inttoptr i64 %v.i6442 to ptr, !dbg !666
  %call44 = call ptr @process_ffi_handle_timeout(ptr %a.ptr43, i64 0), !dbg !666
  %r.nat45 = ptrtoint ptr %call44 to i64, !dbg !666
  %mgr46 = load ptr, ptr %mgr, align 8, !dbg !666
  %v.i6447 = ptrtoint ptr %mgr46 to i64, !dbg !666
  %a.ptr48 = inttoptr i64 %v.i6447 to ptr, !dbg !666
  %call49 = call i1 @process_ffi_restart_worker(ptr %a.ptr48, i64 0), !dbg !666
  %p.nat50 = zext i1 %call49 to i64, !dbg !666
  %mgr51 = load ptr, ptr %mgr, align 8, !dbg !666
  %v.i6452 = ptrtoint ptr %mgr51 to i64, !dbg !666
  %a.ptr53 = inttoptr i64 %v.i6452 to ptr, !dbg !666
  %call54 = call i1 @process_ffi_mark_busy(ptr %a.ptr53, i64 0), !dbg !666
  %p.nat55 = zext i1 %call54 to i64, !dbg !666
  %mgr56 = load ptr, ptr %mgr, align 8, !dbg !666
  %v.i6457 = ptrtoint ptr %mgr56 to i64, !dbg !666
  %a.ptr58 = inttoptr i64 %v.i6457 to ptr, !dbg !666
  %call59 = call ptr @process_ffi_handle_timeout(ptr %a.ptr58, i64 0), !dbg !666
  %r.nat60 = ptrtoint ptr %call59 to i64, !dbg !666
  %mgr61 = load ptr, ptr %mgr, align 8, !dbg !666
  %v.i6462 = ptrtoint ptr %mgr61 to i64, !dbg !666
  %a.ptr63 = inttoptr i64 %v.i6462 to ptr, !dbg !666
  %call64 = call i1 @process_ffi_restart_worker(ptr %a.ptr63, i64 0), !dbg !666
  %p.nat65 = zext i1 %call64 to i64, !dbg !666
  %mgr66 = load ptr, ptr %mgr, align 8, !dbg !666
  %v.i6467 = ptrtoint ptr %mgr66 to i64, !dbg !666
  %a.ptr68 = inttoptr i64 %v.i6467 to ptr, !dbg !666
  %call69 = call i1 @process_ffi_mark_busy(ptr %a.ptr68, i64 0), !dbg !666
  %p.nat70 = zext i1 %call69 to i64, !dbg !666
  %mgr71 = load ptr, ptr %mgr, align 8, !dbg !668
  %v.i6472 = ptrtoint ptr %mgr71 to i64, !dbg !668
  %a.ptr73 = inttoptr i64 %v.i6472 to ptr, !dbg !668
  %call74 = call ptr @process_ffi_handle_timeout(ptr %a.ptr73, i64 0), !dbg !668
  %r.nat75 = ptrtoint ptr %call74 to i64, !dbg !668
  %limit = alloca i64, align 8, !dbg !668
  store i64 %r.nat75, ptr %limit, align 8, !dbg !668
    #dbg_declare(ptr %limit, !652, !DIExpression(), !669)
  %s.ptr76 = inttoptr i64 %r.nat75 to ptr, !dbg !670
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 1, !dbg !670
  %error_kind78 = load i64, ptr %field77, align 8, !dbg !670
  %a.ptr79 = inttoptr i64 %error_kind78 to ptr, !dbg !670
  %call80 = call ptr @process_ffi_error_name(ptr %a.ptr79), !dbg !670
  %r.nat81 = ptrtoint ptr %call80 to i64, !dbg !670
  %limit_kind = alloca i64, align 8, !dbg !670
  store i64 %r.nat81, ptr %limit_kind, align 8, !dbg !670
    #dbg_declare(ptr %limit_kind, !653, !DIExpression(), !671)
  %mgr82 = load ptr, ptr %mgr, align 8, !dbg !672
  %v.i6483 = ptrtoint ptr %mgr82 to i64, !dbg !672
  %a.ptr84 = inttoptr i64 %v.i6483 to ptr, !dbg !672
  %call85 = call i64 @process_ffi_timeout_count(ptr %a.ptr84), !dbg !672
  %limit_count = alloca i64, align 8, !dbg !672
  store i64 %call85, ptr %limit_count, align 8, !dbg !672
    #dbg_declare(ptr %limit_count, !654, !DIExpression(), !673)
  %mgr86 = load ptr, ptr %mgr, align 8, !dbg !674
  %v.i6487 = ptrtoint ptr %mgr86 to i64, !dbg !674
  %a.ptr88 = inttoptr i64 %v.i6487 to ptr, !dbg !674
  %call89 = call i64 @process_ffi_worker_state(ptr %a.ptr88, i64 0), !dbg !674
  %a.ptr90 = inttoptr i64 %call89 to ptr, !dbg !674
  %call91 = call ptr @worker_state_name(ptr %a.ptr90), !dbg !674
  %r.nat92 = ptrtoint ptr %call91 to i64, !dbg !674
  %limit_state = alloca i64, align 8, !dbg !674
  store i64 %r.nat92, ptr %limit_state, align 8, !dbg !674
    #dbg_declare(ptr %limit_state, !655, !DIExpression(), !675)
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64), i64 %r.nat18), !dbg !676
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !676
  %concat93 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !676
  %concat.i6494 = ptrtoint ptr %concat93 to i64, !dbg !676
  %concat95 = call ptr @__vela_string_concat(i64 %concat.i6494, i64 %r.nat25), !dbg !676
  %concat.i6496 = ptrtoint ptr %concat95 to i64, !dbg !676
  %concat97 = call ptr @__vela_string_concat(i64 %concat.i6496, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !676
  %concat.i6498 = ptrtoint ptr %concat97 to i64, !dbg !676
  %istr = call ptr @__vela_i64_to_string(i64 %call29), !dbg !676
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !676
  %concat99 = call ptr @__vela_string_concat(i64 %concat.i6498, i64 %istr.i64), !dbg !676
  %concat.i64100 = ptrtoint ptr %concat99 to i64, !dbg !676
  %concat101 = call ptr @__vela_string_concat(i64 %concat.i64100, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !676
  %concat.i64102 = ptrtoint ptr %concat101 to i64, !dbg !676
  %istr103 = call ptr @__vela_i64_to_string(i64 %call35), !dbg !676
  %istr.i64104 = ptrtoint ptr %istr103 to i64, !dbg !676
  %concat105 = call ptr @__vela_string_concat(i64 %concat.i64102, i64 %istr.i64104), !dbg !676
  %concat.i64106 = ptrtoint ptr %concat105 to i64, !dbg !676
  %concat107 = call ptr @__vela_string_concat(i64 %concat.i64106, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !676
  %concat.i64108 = ptrtoint ptr %concat107 to i64, !dbg !676
  %concat109 = call ptr @__vela_string_concat(i64 %concat.i64108, i64 %r.nat81), !dbg !676
  %concat.i64110 = ptrtoint ptr %concat109 to i64, !dbg !676
  %concat111 = call ptr @__vela_string_concat(i64 %concat.i64110, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !676
  %concat.i64112 = ptrtoint ptr %concat111 to i64, !dbg !676
  %istr113 = call ptr @__vela_i64_to_string(i64 %call85), !dbg !676
  %istr.i64114 = ptrtoint ptr %istr113 to i64, !dbg !676
  %concat115 = call ptr @__vela_string_concat(i64 %concat.i64112, i64 %istr.i64114), !dbg !676
  %concat.i64116 = ptrtoint ptr %concat115 to i64, !dbg !676
  %concat117 = call ptr @__vela_string_concat(i64 %concat.i64116, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !676
  %concat.i64118 = ptrtoint ptr %concat117 to i64, !dbg !676
  %concat119 = call ptr @__vela_string_concat(i64 %concat.i64118, i64 %r.nat92), !dbg !676
  %concat.i64120 = ptrtoint ptr %concat119 to i64, !dbg !676
  %ret.ptr = inttoptr i64 %concat.i64120 to ptr, !dbg !676
  ret ptr %ret.ptr, !dbg !676
}

define ptr @process_ffi_test_health_report() !dbg !495 {
entry:
  %mgr = alloca ptr, align 8, !dbg !677
  %call = call ptr @worker_config_default(), !dbg !677
  %r.nat = ptrtoint ptr %call to i64, !dbg !677
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !677
  %call1 = call ptr @process_ffi_manager_new(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64) to ptr), ptr %a.ptr), !dbg !677
  %r.nat2 = ptrtoint ptr %call1 to i64, !dbg !677
  store i64 %r.nat2, ptr %mgr, align 8, !dbg !677
    #dbg_declare(ptr %mgr, !497, !DIExpression(), !678)
  %mgr3 = load ptr, ptr %mgr, align 8, !dbg !677
  %v.i64 = ptrtoint ptr %mgr3 to i64, !dbg !677
  %a.ptr4 = inttoptr i64 %v.i64 to ptr, !dbg !677
  %call5 = call i1 @process_ffi_init_pool(ptr %a.ptr4), !dbg !677
  %p.nat = zext i1 %call5 to i64, !dbg !677
  %mgr6 = load ptr, ptr %mgr, align 8, !dbg !679
  %v.i647 = ptrtoint ptr %mgr6 to i64, !dbg !679
  %a.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !679
  %call9 = call i1 @process_ffi_is_healthy(ptr %a.ptr8), !dbg !679
  %p.nat10 = zext i1 %call9 to i64, !dbg !679
  %a.i1 = trunc i64 %p.nat10 to i1, !dbg !679
  %call11 = call i64 @bool_to_i64(i1 %a.i1), !dbg !679
  %initial = alloca i64, align 8, !dbg !679
  store i64 %call11, ptr %initial, align 8, !dbg !679
    #dbg_declare(ptr %initial, !498, !DIExpression(), !680)
  %mgr12 = load ptr, ptr %mgr, align 8, !dbg !679
  %v.i6413 = ptrtoint ptr %mgr12 to i64, !dbg !679
  %a.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !679
  %call15 = call i1 @process_ffi_mark_busy(ptr %a.ptr14, i64 0), !dbg !679
  %p.nat16 = zext i1 %call15 to i64, !dbg !679
  %mgr17 = load ptr, ptr %mgr, align 8, !dbg !679
  %v.i6418 = ptrtoint ptr %mgr17 to i64, !dbg !679
  %a.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !679
  %call20 = call i1 @process_ffi_mark_busy(ptr %a.ptr19, i64 1), !dbg !679
  %p.nat21 = zext i1 %call20 to i64, !dbg !679
  %mgr22 = load ptr, ptr %mgr, align 8, !dbg !681
  %v.i6423 = ptrtoint ptr %mgr22 to i64, !dbg !681
  %a.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !681
  %call25 = call i1 @process_ffi_is_healthy(ptr %a.ptr24), !dbg !681
  %p.nat26 = zext i1 %call25 to i64, !dbg !681
  %a.i127 = trunc i64 %p.nat26 to i1, !dbg !681
  %call28 = call i64 @bool_to_i64(i1 %a.i127), !dbg !681
  %all_busy = alloca i64, align 8, !dbg !681
  store i64 %call28, ptr %all_busy, align 8, !dbg !681
    #dbg_declare(ptr %all_busy, !499, !DIExpression(), !682)
  %mgr29 = load ptr, ptr %mgr, align 8, !dbg !681
  %v.i6430 = ptrtoint ptr %mgr29 to i64, !dbg !681
  %a.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !681
  %call32 = call i1 @process_ffi_mark_idle(ptr %a.ptr31, i64 1), !dbg !681
  %p.nat33 = zext i1 %call32 to i64, !dbg !681
  %mgr34 = load ptr, ptr %mgr, align 8, !dbg !683
  %v.i6435 = ptrtoint ptr %mgr34 to i64, !dbg !683
  %a.ptr36 = inttoptr i64 %v.i6435 to ptr, !dbg !683
  %call37 = call i1 @process_ffi_is_healthy(ptr %a.ptr36), !dbg !683
  %p.nat38 = zext i1 %call37 to i64, !dbg !683
  %a.i139 = trunc i64 %p.nat38 to i1, !dbg !683
  %call40 = call i64 @bool_to_i64(i1 %a.i139), !dbg !683
  %one_idle = alloca i64, align 8, !dbg !683
  store i64 %call40, ptr %one_idle, align 8, !dbg !683
    #dbg_declare(ptr %one_idle, !500, !DIExpression(), !684)
  %istr = call ptr @__vela_i64_to_string(i64 %call11), !dbg !494
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !494
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !494
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !494
  %concat41 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64)), !dbg !494
  %concat.i6442 = ptrtoint ptr %concat41 to i64, !dbg !494
  %istr43 = call ptr @__vela_i64_to_string(i64 %call28), !dbg !494
  %istr.i6444 = ptrtoint ptr %istr43 to i64, !dbg !494
  %concat45 = call ptr @__vela_string_concat(i64 %concat.i6442, i64 %istr.i6444), !dbg !494
  %concat.i6446 = ptrtoint ptr %concat45 to i64, !dbg !494
  %concat47 = call ptr @__vela_string_concat(i64 %concat.i6446, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64)), !dbg !494
  %concat.i6448 = ptrtoint ptr %concat47 to i64, !dbg !494
  %istr49 = call ptr @__vela_i64_to_string(i64 %call40), !dbg !494
  %istr.i6450 = ptrtoint ptr %istr49 to i64, !dbg !494
  %concat51 = call ptr @__vela_string_concat(i64 %concat.i6448, i64 %istr.i6450), !dbg !494
  %concat.i6452 = ptrtoint ptr %concat51 to i64, !dbg !494
  %ret.ptr = inttoptr i64 %concat.i6452 to ptr, !dbg !494
  ret ptr %ret.ptr, !dbg !494
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/security/process_ffi.vl", directory: ".")
!2 = distinct !DISubprogram(name: "transport_kind_name", linkageName: "transport_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 99, column: 33, scope: !2)
!6 = !DILocation(line: 98, column: 41, scope: !2)
!7 = distinct !DISubprogram(name: "worker_state_name", linkageName: "worker_state_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!8 = !DILocation(line: 108, column: 37, scope: !7)
!9 = !DILocation(line: 104, column: 31, scope: !7)
!10 = !DILocation(line: 105, column: 31, scope: !7)
!11 = !DILocation(line: 106, column: 34, scope: !7)
!12 = !DILocation(line: 107, column: 37, scope: !7)
!13 = distinct !DISubprogram(name: "process_ffi_error_name", linkageName: "process_ffi_error_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!14 = !DILocation(line: 120, column: 44, scope: !13)
!15 = !DILocation(line: 113, column: 35, scope: !13)
!16 = !DILocation(line: 114, column: 42, scope: !13)
!17 = !DILocation(line: 115, column: 38, scope: !13)
!18 = !DILocation(line: 116, column: 41, scope: !13)
!19 = !DILocation(line: 117, column: 48, scope: !13)
!20 = !DILocation(line: 118, column: 44, scope: !13)
!21 = !DILocation(line: 119, column: 50, scope: !13)
!22 = distinct !DISubprogram(name: "worker_state_code", linkageName: "worker_state_code", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 129, column: 37, scope: !22)
!24 = !DILocation(line: 125, column: 31, scope: !22)
!25 = !DILocation(line: 126, column: 31, scope: !22)
!26 = !DILocation(line: 127, column: 34, scope: !22)
!27 = !DILocation(line: 128, column: 37, scope: !22)
!28 = distinct !DISubprogram(name: "worker_state_from_code", linkageName: "worker_state_from_code", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = !DILocation(line: 134, column: 9, scope: !28)
!30 = !DILocation(line: 137, column: 9, scope: !28)
!31 = !DILocation(line: 140, column: 9, scope: !28)
!32 = !DILocation(line: 143, column: 9, scope: !28)
!33 = !DILocation(line: 145, column: 5, scope: !28)
!34 = distinct !DISubprogram(name: "worker_config_default", linkageName: "worker_config_default", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!35 = !DILocation(line: 148, column: 5, scope: !34)
!36 = distinct !DISubprogram(name: "worker_config_strict", linkageName: "worker_config_strict", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = !DILocation(line: 155, column: 5, scope: !36)
!38 = distinct !DISubprogram(name: "worker_config_pool_size", linkageName: "worker_config_pool_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = !DILocation(line: 162, column: 5, scope: !38)
!40 = distinct !DISubprogram(name: "worker_config_transport", linkageName: "worker_config_transport", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 165, column: 5, scope: !40)
!42 = distinct !DISubprogram(name: "worker_config_timeout_secs", linkageName: "worker_config_timeout_secs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 168, column: 5, scope: !42)
!44 = distinct !DISubprogram(name: "worker_config_max_memory_bytes", linkageName: "worker_config_max_memory_bytes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 171, column: 5, scope: !44)
!46 = distinct !DISubprogram(name: "worker_config_max_cpu_secs", linkageName: "worker_config_max_cpu_secs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 174, column: 5, scope: !46)
!48 = distinct !DISubprogram(name: "worker_config_restart_on_crash", linkageName: "worker_config_restart_on_crash", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = !DILocation(line: 177, column: 5, scope: !48)
!50 = distinct !DISubprogram(name: "worker_config_max_restarts", linkageName: "worker_config_max_restarts", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = !DILocation(line: 180, column: 5, scope: !50)
!52 = distinct !DISubprogram(name: "worker_config_apply_seccomp", linkageName: "worker_config_apply_seccomp", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 183, column: 5, scope: !52)
!54 = distinct !DISubprogram(name: "worker_config_profile_name", linkageName: "worker_config_profile_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!55 = !DILocation(line: 186, column: 5, scope: !54)
!56 = distinct !DISubprogram(name: "worker_config_drop_privileges", linkageName: "worker_config_drop_privileges", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!57 = !DILocation(line: 189, column: 5, scope: !56)
!58 = distinct !DISubprogram(name: "worker_process_new", linkageName: "worker_process_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!59 = !DILocation(line: 192, column: 5, scope: !58)
!60 = distinct !DISubprogram(name: "worker_process_worker_id", linkageName: "worker_process_worker_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!61 = !DILocation(line: 197, column: 5, scope: !60)
!62 = distinct !DISubprogram(name: "worker_process_pid", linkageName: "worker_process_pid", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!63 = !DILocation(line: 200, column: 5, scope: !62)
!64 = distinct !DISubprogram(name: "worker_process_state", linkageName: "worker_process_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!65 = !DILocation(line: 203, column: 5, scope: !64)
!66 = distinct !DISubprogram(name: "worker_process_restart_count", linkageName: "worker_process_restart_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!67 = !DILocation(line: 206, column: 5, scope: !66)
!68 = distinct !DISubprogram(name: "worker_process_call_count", linkageName: "worker_process_call_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!69 = !DILocation(line: 209, column: 5, scope: !68)
!70 = distinct !DISubprogram(name: "worker_process_last_exit_code", linkageName: "worker_process_last_exit_code", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!71 = !DILocation(line: 212, column: 5, scope: !70)
!72 = distinct !DISubprogram(name: "worker_process_last_signal", linkageName: "worker_process_last_signal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!73 = !DILocation(line: 215, column: 5, scope: !72)
!74 = distinct !DISubprogram(name: "ipc_buffer_new", linkageName: "ipc_buffer_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!75 = !DILocation(line: 218, column: 5, scope: !74)
!76 = distinct !DISubprogram(name: "ipc_buffer_buffer_id", linkageName: "ipc_buffer_buffer_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!77 = !DILocation(line: 223, column: 5, scope: !76)
!78 = distinct !DISubprogram(name: "ipc_buffer_size_bytes", linkageName: "ipc_buffer_size_bytes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!79 = !DILocation(line: 226, column: 5, scope: !78)
!80 = distinct !DISubprogram(name: "ipc_buffer_is_allocated", linkageName: "ipc_buffer_is_allocated", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!81 = !DILocation(line: 229, column: 5, scope: !80)
!82 = distinct !DISubprogram(name: "ipc_buffer_read_offset", linkageName: "ipc_buffer_read_offset", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!83 = !DILocation(line: 232, column: 5, scope: !82)
!84 = distinct !DISubprogram(name: "marshal_descriptor_new", linkageName: "marshal_descriptor_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!85 = !DILocation(line: 235, column: 5, scope: !84)
!86 = distinct !DISubprogram(name: "marshal_descriptor_func_name", linkageName: "marshal_descriptor_func_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!87 = !DILocation(line: 241, column: 5, scope: !86)
!88 = distinct !DISubprogram(name: "marshal_descriptor_param_count", linkageName: "marshal_descriptor_param_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!89 = !DILocation(line: 244, column: 5, scope: !88)
!90 = distinct !DISubprogram(name: "marshal_descriptor_result_size", linkageName: "marshal_descriptor_result_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!91 = !DILocation(line: 247, column: 5, scope: !90)
!92 = distinct !DISubprogram(name: "marshal_descriptor_total_buffer_size", linkageName: "marshal_descriptor_total_buffer_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!93 = !DILocation(line: 250, column: 5, scope: !92)
!94 = distinct !DISubprogram(name: "marshal_descriptor_needs_pointer_fixup", linkageName: "marshal_descriptor_needs_pointer_fixup", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!95 = !DILocation(line: 253, column: 5, scope: !94)
!96 = distinct !DISubprogram(name: "process_ffi_manager_new", linkageName: "process_ffi_manager_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!97 = !DILocation(line: 256, column: 5, scope: !96)
!98 = distinct !DISubprogram(name: "process_ffi_init_pool", linkageName: "process_ffi_init_pool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !99)
!99 = !{!100}
!100 = !DILocalVariable(name: "id", scope: !98, file: !1, line: 278, type: !101)
!101 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!102 = !DILocation(line: 273, column: 9, scope: !98)
!103 = !DILocation(line: 276, column: 9, scope: !98)
!104 = !DILocation(line: 278, column: 5, scope: !98)
!105 = !DILocation(line: 278, scope: !98)
!106 = !DILocation(line: 279, column: 5, scope: !98)
!107 = !DILocation(line: 287, column: 12, scope: !98)
!108 = !DILocation(line: 289, column: 24, scope: !98)
!109 = !DILocation(line: 290, column: 5, scope: !98)
!110 = distinct !DISubprogram(name: "process_ffi_find_idle_worker", linkageName: "process_ffi_find_idle_worker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!111 = !DILocation(line: 293, column: 5, scope: !110)
!112 = !DILocation(line: 295, column: 13, scope: !110)
!113 = !DILocation(line: 298, column: 5, scope: !110)
!114 = distinct !DISubprogram(name: "process_ffi_mark_busy", linkageName: "process_ffi_mark_busy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !115)
!115 = !{!116, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126}
!116 = !DILocalVariable(name: "ids", scope: !114, file: !1, line: 301, type: !101)
!117 = !DILocalVariable(name: "pids", scope: !114, file: !1, line: 302, type: !101)
!118 = !DILocalVariable(name: "states", scope: !114, file: !1, line: 303, type: !101)
!119 = !DILocalVariable(name: "restarts", scope: !114, file: !1, line: 304, type: !101)
!120 = !DILocalVariable(name: "calls", scope: !114, file: !1, line: 305, type: !101)
!121 = !DILocalVariable(name: "exits", scope: !114, file: !1, line: 306, type: !101)
!122 = !DILocalVariable(name: "signals", scope: !114, file: !1, line: 307, type: !101)
!123 = !DILocalVariable(name: "found", scope: !114, file: !1, line: 308, type: !101)
!124 = !DILocalVariable(name: "idle_code", scope: !114, file: !1, line: 309, type: !101)
!125 = !DILocalVariable(name: "busy_code", scope: !114, file: !1, line: 310, type: !101)
!126 = !DILocalVariable(name: "id", scope: !114, file: !1, line: 312, type: !101)
!127 = !DILocation(line: 301, column: 5, scope: !114)
!128 = !DILocation(line: 301, scope: !114)
!129 = !DILocation(line: 302, column: 5, scope: !114)
!130 = !DILocation(line: 302, scope: !114)
!131 = !DILocation(line: 303, column: 5, scope: !114)
!132 = !DILocation(line: 303, scope: !114)
!133 = !DILocation(line: 304, column: 5, scope: !114)
!134 = !DILocation(line: 304, scope: !114)
!135 = !DILocation(line: 305, column: 5, scope: !114)
!136 = !DILocation(line: 305, scope: !114)
!137 = !DILocation(line: 306, column: 5, scope: !114)
!138 = !DILocation(line: 306, scope: !114)
!139 = !DILocation(line: 307, column: 5, scope: !114)
!140 = !DILocation(line: 307, scope: !114)
!141 = !DILocation(line: 308, column: 5, scope: !114)
!142 = !DILocation(line: 308, scope: !114)
!143 = !DILocation(line: 309, column: 5, scope: !114)
!144 = !DILocation(line: 309, scope: !114)
!145 = !DILocation(line: 310, column: 5, scope: !114)
!146 = !DILocation(line: 310, scope: !114)
!147 = !DILocation(line: 311, column: 5, scope: !114)
!148 = !DILocation(line: 312, column: 9, scope: !114)
!149 = !DILocation(line: 312, scope: !114)
!150 = !DILocation(line: 321, column: 19, scope: !114)
!151 = !DILocation(line: 327, column: 20, scope: !114)
!152 = !DILocation(line: 328, column: 21, scope: !114)
!153 = !DILocation(line: 329, column: 23, scope: !114)
!154 = !DILocation(line: 330, column: 31, scope: !114)
!155 = !DILocation(line: 331, column: 28, scope: !114)
!156 = !DILocation(line: 332, column: 32, scope: !114)
!157 = !DILocation(line: 333, column: 29, scope: !114)
!158 = !DILocation(line: 334, column: 5, scope: !114)
!159 = distinct !DISubprogram(name: "process_ffi_mark_idle", linkageName: "process_ffi_mark_idle", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !160)
!160 = !{!161, !162, !163, !164, !165, !166, !167, !168, !169, !170, !171}
!161 = !DILocalVariable(name: "ids", scope: !159, file: !1, line: 337, type: !101)
!162 = !DILocalVariable(name: "pids", scope: !159, file: !1, line: 338, type: !101)
!163 = !DILocalVariable(name: "states", scope: !159, file: !1, line: 339, type: !101)
!164 = !DILocalVariable(name: "restarts", scope: !159, file: !1, line: 340, type: !101)
!165 = !DILocalVariable(name: "calls", scope: !159, file: !1, line: 341, type: !101)
!166 = !DILocalVariable(name: "exits", scope: !159, file: !1, line: 342, type: !101)
!167 = !DILocalVariable(name: "signals", scope: !159, file: !1, line: 343, type: !101)
!168 = !DILocalVariable(name: "found", scope: !159, file: !1, line: 344, type: !101)
!169 = !DILocalVariable(name: "idle_code", scope: !159, file: !1, line: 345, type: !101)
!170 = !DILocalVariable(name: "busy_code", scope: !159, file: !1, line: 346, type: !101)
!171 = !DILocalVariable(name: "id", scope: !159, file: !1, line: 348, type: !101)
!172 = !DILocation(line: 337, column: 5, scope: !159)
!173 = !DILocation(line: 337, scope: !159)
!174 = !DILocation(line: 338, column: 5, scope: !159)
!175 = !DILocation(line: 338, scope: !159)
!176 = !DILocation(line: 339, column: 5, scope: !159)
!177 = !DILocation(line: 339, scope: !159)
!178 = !DILocation(line: 340, column: 5, scope: !159)
!179 = !DILocation(line: 340, scope: !159)
!180 = !DILocation(line: 341, column: 5, scope: !159)
!181 = !DILocation(line: 341, scope: !159)
!182 = !DILocation(line: 342, column: 5, scope: !159)
!183 = !DILocation(line: 342, scope: !159)
!184 = !DILocation(line: 343, column: 5, scope: !159)
!185 = !DILocation(line: 343, scope: !159)
!186 = !DILocation(line: 344, column: 5, scope: !159)
!187 = !DILocation(line: 344, scope: !159)
!188 = !DILocation(line: 345, column: 5, scope: !159)
!189 = !DILocation(line: 345, scope: !159)
!190 = !DILocation(line: 346, column: 5, scope: !159)
!191 = !DILocation(line: 346, scope: !159)
!192 = !DILocation(line: 347, column: 5, scope: !159)
!193 = !DILocation(line: 348, column: 9, scope: !159)
!194 = !DILocation(line: 348, scope: !159)
!195 = !DILocation(line: 357, column: 19, scope: !159)
!196 = !DILocation(line: 362, column: 20, scope: !159)
!197 = !DILocation(line: 363, column: 21, scope: !159)
!198 = !DILocation(line: 364, column: 23, scope: !159)
!199 = !DILocation(line: 365, column: 31, scope: !159)
!200 = !DILocation(line: 366, column: 28, scope: !159)
!201 = !DILocation(line: 367, column: 32, scope: !159)
!202 = !DILocation(line: 368, column: 29, scope: !159)
!203 = !DILocation(line: 369, column: 5, scope: !159)
!204 = distinct !DISubprogram(name: "apply_worker_failure", linkageName: "apply_worker_failure", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !205)
!205 = !{!206, !207, !208, !209, !210, !211, !212, !213, !214, !215, !216, !217, !218, !219, !220, !221, !222}
!206 = !DILocalVariable(name: "ids", scope: !204, file: !1, line: 372, type: !101)
!207 = !DILocalVariable(name: "pids", scope: !204, file: !1, line: 373, type: !101)
!208 = !DILocalVariable(name: "states", scope: !204, file: !1, line: 374, type: !101)
!209 = !DILocalVariable(name: "restarts", scope: !204, file: !1, line: 375, type: !101)
!210 = !DILocalVariable(name: "calls", scope: !204, file: !1, line: 376, type: !101)
!211 = !DILocalVariable(name: "exits", scope: !204, file: !1, line: 377, type: !101)
!212 = !DILocalVariable(name: "signals", scope: !204, file: !1, line: 378, type: !101)
!213 = !DILocalVariable(name: "exceeded", scope: !204, file: !1, line: 379, type: !101)
!214 = !DILocalVariable(name: "rejected", scope: !204, file: !1, line: 380, type: !101)
!215 = !DILocalVariable(name: "busy_code", scope: !204, file: !1, line: 381, type: !101)
!216 = !DILocalVariable(name: "crashed_code", scope: !204, file: !1, line: 382, type: !101)
!217 = !DILocalVariable(name: "terminated_code", scope: !204, file: !1, line: 383, type: !101)
!218 = !DILocalVariable(name: "ok_code", scope: !204, file: !1, line: 384, type: !101)
!219 = !DILocalVariable(name: "id", scope: !204, file: !1, line: 386, type: !101)
!220 = !DILocalVariable(name: "state", scope: !204, file: !1, line: 387, type: !101)
!221 = !DILocalVariable(name: "rc", scope: !204, file: !1, line: 388, type: !101)
!222 = !DILocalVariable(name: "next_rc", scope: !204, file: !1, line: 394, type: !101)
!223 = !DILocation(line: 372, column: 5, scope: !204)
!224 = !DILocation(line: 372, scope: !204)
!225 = !DILocation(line: 373, column: 5, scope: !204)
!226 = !DILocation(line: 373, scope: !204)
!227 = !DILocation(line: 374, column: 5, scope: !204)
!228 = !DILocation(line: 374, scope: !204)
!229 = !DILocation(line: 375, column: 5, scope: !204)
!230 = !DILocation(line: 375, scope: !204)
!231 = !DILocation(line: 376, column: 5, scope: !204)
!232 = !DILocation(line: 376, scope: !204)
!233 = !DILocation(line: 377, column: 5, scope: !204)
!234 = !DILocation(line: 377, scope: !204)
!235 = !DILocation(line: 378, column: 5, scope: !204)
!236 = !DILocation(line: 378, scope: !204)
!237 = !DILocation(line: 379, column: 5, scope: !204)
!238 = !DILocation(line: 379, scope: !204)
!239 = !DILocation(line: 380, column: 5, scope: !204)
!240 = !DILocation(line: 380, scope: !204)
!241 = !DILocation(line: 381, column: 5, scope: !204)
!242 = !DILocation(line: 381, scope: !204)
!243 = !DILocation(line: 382, column: 5, scope: !204)
!244 = !DILocation(line: 382, scope: !204)
!245 = !DILocation(line: 383, column: 5, scope: !204)
!246 = !DILocation(line: 383, scope: !204)
!247 = !DILocation(line: 384, column: 5, scope: !204)
!248 = !DILocation(line: 384, scope: !204)
!249 = !DILocation(line: 385, column: 5, scope: !204)
!250 = !DILocation(line: 386, column: 9, scope: !204)
!251 = !DILocation(line: 386, scope: !204)
!252 = !DILocation(line: 387, column: 9, scope: !204)
!253 = !DILocation(line: 387, scope: !204)
!254 = !DILocation(line: 388, column: 9, scope: !204)
!255 = !DILocation(line: 388, scope: !204)
!256 = !DILocation(line: 419, column: 26, scope: !204)
!257 = !DILocation(line: 394, column: 17, scope: !204)
!258 = !DILocation(line: 394, scope: !204)
!259 = !DILocation(line: 401, column: 34, scope: !204)
!260 = !DILocation(line: 429, column: 9, scope: !204)
!261 = !DILocation(line: 433, column: 20, scope: !204)
!262 = !DILocation(line: 434, column: 21, scope: !204)
!263 = !DILocation(line: 435, column: 23, scope: !204)
!264 = !DILocation(line: 436, column: 31, scope: !204)
!265 = !DILocation(line: 437, column: 28, scope: !204)
!266 = !DILocation(line: 438, column: 32, scope: !204)
!267 = !DILocation(line: 439, column: 29, scope: !204)
!268 = !DILocation(line: 441, column: 9, scope: !204)
!269 = !DILocation(line: 445, column: 5, scope: !204)
!270 = distinct !DISubprogram(name: "process_ffi_handle_crash", linkageName: "process_ffi_handle_crash", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !271)
!271 = !{!272}
!272 = !DILocalVariable(name: "r", scope: !270, file: !1, line: 450, type: !101)
!273 = !DILocation(line: 450, column: 5, scope: !270)
!274 = !DILocation(line: 450, scope: !270)
!275 = !DILocation(line: 452, column: 44, scope: !270)
!276 = !DILocation(line: 455, column: 23, scope: !270)
!277 = !DILocation(line: 456, column: 5, scope: !270)
!278 = distinct !DISubprogram(name: "process_ffi_restart_worker", linkageName: "process_ffi_restart_worker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !279)
!279 = !{!280, !281, !282, !283, !284, !285, !286, !287, !288, !289, !290, !291, !292}
!280 = !DILocalVariable(name: "ids", scope: !278, file: !1, line: 462, type: !101)
!281 = !DILocalVariable(name: "pids", scope: !278, file: !1, line: 463, type: !101)
!282 = !DILocalVariable(name: "states", scope: !278, file: !1, line: 464, type: !101)
!283 = !DILocalVariable(name: "restarts", scope: !278, file: !1, line: 465, type: !101)
!284 = !DILocalVariable(name: "calls", scope: !278, file: !1, line: 466, type: !101)
!285 = !DILocalVariable(name: "exits", scope: !278, file: !1, line: 467, type: !101)
!286 = !DILocalVariable(name: "signals", scope: !278, file: !1, line: 468, type: !101)
!287 = !DILocalVariable(name: "restarted", scope: !278, file: !1, line: 469, type: !101)
!288 = !DILocalVariable(name: "idle_code", scope: !278, file: !1, line: 470, type: !101)
!289 = !DILocalVariable(name: "crashed_code", scope: !278, file: !1, line: 471, type: !101)
!290 = !DILocalVariable(name: "restarting_code", scope: !278, file: !1, line: 472, type: !101)
!291 = !DILocalVariable(name: "id", scope: !278, file: !1, line: 474, type: !101)
!292 = !DILocalVariable(name: "state", scope: !278, file: !1, line: 475, type: !101)
!293 = !DILocation(line: 460, column: 9, scope: !278)
!294 = !DILocation(line: 462, column: 5, scope: !278)
!295 = !DILocation(line: 462, scope: !278)
!296 = !DILocation(line: 463, column: 5, scope: !278)
!297 = !DILocation(line: 463, scope: !278)
!298 = !DILocation(line: 464, column: 5, scope: !278)
!299 = !DILocation(line: 464, scope: !278)
!300 = !DILocation(line: 465, column: 5, scope: !278)
!301 = !DILocation(line: 465, scope: !278)
!302 = !DILocation(line: 466, column: 5, scope: !278)
!303 = !DILocation(line: 466, scope: !278)
!304 = !DILocation(line: 467, column: 5, scope: !278)
!305 = !DILocation(line: 467, scope: !278)
!306 = !DILocation(line: 468, column: 5, scope: !278)
!307 = !DILocation(line: 468, scope: !278)
!308 = !DILocation(line: 469, column: 5, scope: !278)
!309 = !DILocation(line: 469, scope: !278)
!310 = !DILocation(line: 470, column: 5, scope: !278)
!311 = !DILocation(line: 470, scope: !278)
!312 = !DILocation(line: 471, column: 5, scope: !278)
!313 = !DILocation(line: 471, scope: !278)
!314 = !DILocation(line: 472, column: 5, scope: !278)
!315 = !DILocation(line: 472, scope: !278)
!316 = !DILocation(line: 473, column: 5, scope: !278)
!317 = !DILocation(line: 474, column: 9, scope: !278)
!318 = !DILocation(line: 474, scope: !278)
!319 = !DILocation(line: 475, column: 9, scope: !278)
!320 = !DILocation(line: 475, scope: !278)
!321 = !DILocation(line: 484, column: 23, scope: !278)
!322 = !DILocation(line: 489, column: 20, scope: !278)
!323 = !DILocation(line: 490, column: 21, scope: !278)
!324 = !DILocation(line: 491, column: 23, scope: !278)
!325 = !DILocation(line: 492, column: 31, scope: !278)
!326 = !DILocation(line: 493, column: 28, scope: !278)
!327 = !DILocation(line: 494, column: 32, scope: !278)
!328 = !DILocation(line: 495, column: 29, scope: !278)
!329 = !DILocation(line: 496, column: 5, scope: !278)
!330 = distinct !DISubprogram(name: "process_ffi_register_descriptor", linkageName: "process_ffi_register_descriptor", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!331 = distinct !DISubprogram(name: "process_ffi_descriptor_count", linkageName: "process_ffi_descriptor_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!332 = !DILocation(line: 502, column: 5, scope: !331)
!333 = distinct !DISubprogram(name: "process_ffi_allocate_buffer", linkageName: "process_ffi_allocate_buffer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !334)
!334 = !{!335, !336}
!335 = !DILocalVariable(name: "next_id", scope: !333, file: !1, line: 505, type: !101)
!336 = !DILocalVariable(name: "b", scope: !333, file: !1, line: 507, type: !101)
!337 = !DILocation(line: 505, column: 5, scope: !333)
!338 = !DILocation(line: 505, scope: !333)
!339 = !DILocation(line: 506, column: 5, scope: !333)
!340 = !DILocation(line: 507, column: 9, scope: !333)
!341 = !DILocation(line: 507, scope: !333)
!342 = !DILocation(line: 509, column: 21, scope: !333)
!343 = !DILocation(line: 513, column: 5, scope: !333)
!344 = distinct !DISubprogram(name: "process_ffi_release_buffer", linkageName: "process_ffi_release_buffer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !345)
!345 = !{!346, !347, !348}
!346 = !DILocalVariable(name: "updated", scope: !344, file: !1, line: 516, type: !101)
!347 = !DILocalVariable(name: "found", scope: !344, file: !1, line: 517, type: !101)
!348 = !DILocalVariable(name: "b", scope: !344, file: !1, line: 519, type: !101)
!349 = !DILocation(line: 516, column: 5, scope: !344)
!350 = !DILocation(line: 516, scope: !344)
!351 = !DILocation(line: 517, column: 5, scope: !344)
!352 = !DILocation(line: 517, scope: !344)
!353 = !DILocation(line: 518, column: 5, scope: !344)
!354 = !DILocation(line: 519, column: 9, scope: !344)
!355 = !DILocation(line: 519, scope: !344)
!356 = !DILocation(line: 521, column: 19, scope: !344)
!357 = !DILocation(line: 526, column: 17, scope: !344)
!358 = !DILocation(line: 527, column: 5, scope: !344)
!359 = distinct !DISubprogram(name: "process_ffi_buffer_count", linkageName: "process_ffi_buffer_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!360 = !DILocation(line: 530, column: 5, scope: !359)
!361 = distinct !DISubprogram(name: "ipc_buffer_write_offset", linkageName: "ipc_buffer_write_offset", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!362 = !DILocation(line: 533, column: 5, scope: !361)
!363 = distinct !DISubprogram(name: "ipc_buffer_reset", linkageName: "ipc_buffer_reset", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!364 = !DILocation(line: 536, column: 22, scope: !363)
!365 = !DILocation(line: 537, column: 21, scope: !363)
!366 = distinct !DISubprogram(name: "process_ffi_dispatch", linkageName: "process_ffi_dispatch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !367)
!367 = !{!368}
!368 = !DILocalVariable(name: "wid", scope: !366, file: !1, line: 545, type: !101)
!369 = !DILocation(line: 541, column: 9, scope: !366)
!370 = !DILocation(line: 545, column: 5, scope: !366)
!371 = !DILocation(line: 545, scope: !366)
!372 = !DILocation(line: 547, column: 9, scope: !366)
!373 = !DILocation(line: 552, column: 21, scope: !366)
!374 = !DILocation(line: 553, column: 5, scope: !366)
!375 = distinct !DISubprogram(name: "process_ffi_dispatch0", linkageName: "process_ffi_dispatch0", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!376 = !DILocation(line: 558, column: 5, scope: !375)
!377 = distinct !DISubprogram(name: "process_ffi_handle_timeout", linkageName: "process_ffi_handle_timeout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !378)
!378 = !{!379}
!379 = !DILocalVariable(name: "r", scope: !377, file: !1, line: 561, type: !101)
!380 = !DILocation(line: 561, column: 5, scope: !377)
!381 = !DILocation(line: 561, scope: !377)
!382 = !DILocation(line: 563, column: 44, scope: !377)
!383 = !DILocation(line: 566, column: 24, scope: !377)
!384 = !DILocation(line: 568, column: 50, scope: !377)
!385 = !DILocation(line: 571, column: 5, scope: !377)
!386 = distinct !DISubprogram(name: "process_ffi_worker_count", linkageName: "process_ffi_worker_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!387 = !DILocation(line: 576, column: 5, scope: !386)
!388 = distinct !DISubprogram(name: "process_ffi_active_count", linkageName: "process_ffi_active_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !389)
!389 = !{!390, !391}
!390 = !DILocalVariable(name: "n", scope: !388, file: !1, line: 579, type: !101)
!391 = !DILocalVariable(name: "busy_code", scope: !388, file: !1, line: 580, type: !101)
!392 = !DILocation(line: 579, column: 5, scope: !388)
!393 = !DILocation(line: 579, scope: !388)
!394 = !DILocation(line: 580, column: 5, scope: !388)
!395 = !DILocation(line: 580, scope: !388)
!396 = !DILocation(line: 581, column: 5, scope: !388)
!397 = !DILocation(line: 583, column: 15, scope: !388)
!398 = !DILocation(line: 586, column: 5, scope: !388)
!399 = distinct !DISubprogram(name: "process_ffi_crash_count", linkageName: "process_ffi_crash_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!400 = !DILocation(line: 589, column: 5, scope: !399)
!401 = distinct !DISubprogram(name: "process_ffi_timeout_count", linkageName: "process_ffi_timeout_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!402 = !DILocation(line: 592, column: 5, scope: !401)
!403 = distinct !DISubprogram(name: "process_ffi_total_calls", linkageName: "process_ffi_total_calls", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!404 = !DILocation(line: 595, column: 5, scope: !403)
!405 = distinct !DISubprogram(name: "process_ffi_worker_state", linkageName: "process_ffi_worker_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!406 = !DILocation(line: 598, column: 5, scope: !405)
!407 = !DILocation(line: 600, column: 13, scope: !405)
!408 = !DILocation(line: 603, column: 5, scope: !405)
!409 = distinct !DISubprogram(name: "process_ffi_worker_restart_count", linkageName: "process_ffi_worker_restart_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!410 = !DILocation(line: 606, column: 5, scope: !409)
!411 = !DILocation(line: 608, column: 13, scope: !409)
!412 = !DILocation(line: 611, column: 5, scope: !409)
!413 = distinct !DISubprogram(name: "process_ffi_worker_call_count", linkageName: "process_ffi_worker_call_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!414 = !DILocation(line: 614, column: 5, scope: !413)
!415 = !DILocation(line: 616, column: 13, scope: !413)
!416 = !DILocation(line: 619, column: 5, scope: !413)
!417 = distinct !DISubprogram(name: "process_ffi_worker_last_signal", linkageName: "process_ffi_worker_last_signal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!418 = !DILocation(line: 622, column: 5, scope: !417)
!419 = !DILocation(line: 624, column: 13, scope: !417)
!420 = !DILocation(line: 627, column: 5, scope: !417)
!421 = distinct !DISubprogram(name: "process_ffi_is_healthy", linkageName: "process_ffi_is_healthy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !422)
!422 = !{!423}
!423 = !DILocalVariable(name: "idle_code", scope: !421, file: !1, line: 630, type: !101)
!424 = !DILocation(line: 630, column: 5, scope: !421)
!425 = !DILocation(line: 630, scope: !421)
!426 = !DILocation(line: 631, column: 5, scope: !421)
!427 = !DILocation(line: 633, column: 13, scope: !421)
!428 = !DILocation(line: 636, column: 5, scope: !421)
!429 = distinct !DISubprogram(name: "call_result_success", linkageName: "call_result_success", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!430 = !DILocation(line: 639, column: 5, scope: !429)
!431 = distinct !DISubprogram(name: "call_result_error_kind", linkageName: "call_result_error_kind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!432 = !DILocation(line: 642, column: 5, scope: !431)
!433 = distinct !DISubprogram(name: "call_result_error_message", linkageName: "call_result_error_message", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!434 = !DILocation(line: 645, column: 5, scope: !433)
!435 = distinct !DISubprogram(name: "call_result_worker_id", linkageName: "call_result_worker_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!436 = !DILocation(line: 648, column: 5, scope: !435)
!437 = distinct !DISubprogram(name: "call_result_duration_ms", linkageName: "call_result_duration_ms", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!438 = !DILocation(line: 651, column: 5, scope: !437)
!439 = distinct !DISubprogram(name: "process_ffi_summary", linkageName: "process_ffi_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !440)
!440 = !{!441, !442, !443, !444, !445, !446}
!441 = !DILocalVariable(name: "wc", scope: !439, file: !1, line: 654, type: !101)
!442 = !DILocalVariable(name: "ac", scope: !439, file: !1, line: 655, type: !101)
!443 = !DILocalVariable(name: "cc", scope: !439, file: !1, line: 656, type: !101)
!444 = !DILocalVariable(name: "tc", scope: !439, file: !1, line: 657, type: !101)
!445 = !DILocalVariable(name: "to", scope: !439, file: !1, line: 658, type: !101)
!446 = !DILocalVariable(name: "tn", scope: !439, file: !1, line: 659, type: !101)
!447 = !DILocation(line: 654, column: 5, scope: !439)
!448 = !DILocation(line: 654, scope: !439)
!449 = !DILocation(line: 655, column: 5, scope: !439)
!450 = !DILocation(line: 655, scope: !439)
!451 = !DILocation(line: 656, column: 5, scope: !439)
!452 = !DILocation(line: 656, scope: !439)
!453 = !DILocation(line: 657, column: 5, scope: !439)
!454 = !DILocation(line: 657, scope: !439)
!455 = !DILocation(line: 658, column: 5, scope: !439)
!456 = !DILocation(line: 658, scope: !439)
!457 = !DILocation(line: 659, column: 5, scope: !439)
!458 = !DILocation(line: 659, scope: !439)
!459 = !DILocation(line: 660, column: 5, scope: !439)
!460 = distinct !DISubprogram(name: "process_ffi_test_pool_lifecycle_report", linkageName: "process_ffi_test_pool_lifecycle_report", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !461)
!461 = !{!462, !463, !464, !465, !466, !467, !468, !469, !470, !471}
!462 = !DILocalVariable(name: "cfg", scope: !460, file: !1, line: 663, type: !101)
!463 = !DILocalVariable(name: "mgr", scope: !460, file: !1, line: 664, type: !101)
!464 = !DILocalVariable(name: "init_ok", scope: !460, file: !1, line: 665, type: !101)
!465 = !DILocalVariable(name: "workers", scope: !460, file: !1, line: 666, type: !101)
!466 = !DILocalVariable(name: "healthy", scope: !460, file: !1, line: 667, type: !101)
!467 = !DILocalVariable(name: "double_init", scope: !460, file: !1, line: 668, type: !101)
!468 = !DILocalVariable(name: "zero_cfg", scope: !460, file: !1, line: 670, type: !101)
!469 = !DILocalVariable(name: "zero_mgr", scope: !460, file: !1, line: 671, type: !101)
!470 = !DILocalVariable(name: "zero_init", scope: !460, file: !1, line: 672, type: !101)
!471 = !DILocalVariable(name: "zero_workers", scope: !460, file: !1, line: 673, type: !101)
!472 = !DILocation(line: 663, column: 5, scope: !460)
!473 = !DILocation(line: 663, scope: !460)
!474 = !DILocation(line: 664, column: 5, scope: !460)
!475 = !DILocation(line: 664, scope: !460)
!476 = !DILocation(line: 665, column: 5, scope: !460)
!477 = !DILocation(line: 665, scope: !460)
!478 = !DILocation(line: 666, column: 5, scope: !460)
!479 = !DILocation(line: 666, scope: !460)
!480 = !DILocation(line: 667, column: 5, scope: !460)
!481 = !DILocation(line: 667, scope: !460)
!482 = !DILocation(line: 668, column: 5, scope: !460)
!483 = !DILocation(line: 668, scope: !460)
!484 = !DILocation(line: 670, column: 5, scope: !460)
!485 = !DILocation(line: 670, scope: !460)
!486 = !DILocation(line: 671, column: 5, scope: !460)
!487 = !DILocation(line: 671, scope: !460)
!488 = !DILocation(line: 672, column: 5, scope: !460)
!489 = !DILocation(line: 672, scope: !460)
!490 = !DILocation(line: 673, column: 5, scope: !460)
!491 = !DILocation(line: 673, scope: !460)
!492 = !DILocation(line: 675, column: 5, scope: !460)
!493 = distinct !DISubprogram(name: "bool_to_i64", linkageName: "bool_to_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!494 = !DILocation(line: 788, column: 5, scope: !495)
!495 = distinct !DISubprogram(name: "process_ffi_test_health_report", linkageName: "process_ffi_test_health_report", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !496)
!496 = !{!497, !498, !499, !500}
!497 = !DILocalVariable(name: "mgr", scope: !495, file: !1, line: 780, type: !101)
!498 = !DILocalVariable(name: "initial", scope: !495, file: !1, line: 782, type: !101)
!499 = !DILocalVariable(name: "all_busy", scope: !495, file: !1, line: 785, type: !101)
!500 = !DILocalVariable(name: "one_idle", scope: !495, file: !1, line: 787, type: !101)
!501 = !DILocation(line: 792, column: 9, scope: !493)
!502 = !DILocation(line: 794, column: 5, scope: !493)
!503 = distinct !DISubprogram(name: "process_ffi_test_worker_transition_report", linkageName: "process_ffi_test_worker_transition_report", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !504)
!504 = !{!505, !506, !507, !508, !509, !510, !511, !512, !513, !514, !515, !516, !517, !518, !519, !520, !521}
!505 = !DILocalVariable(name: "mgr", scope: !503, file: !1, line: 678, type: !101)
!506 = !DILocalVariable(name: "first_idle", scope: !503, file: !1, line: 681, type: !101)
!507 = !DILocalVariable(name: "busy_ok", scope: !503, file: !1, line: 682, type: !101)
!508 = !DILocalVariable(name: "busy_state", scope: !503, file: !1, line: 683, type: !101)
!509 = !DILocalVariable(name: "busy_calls", scope: !503, file: !1, line: 684, type: !101)
!510 = !DILocalVariable(name: "idle_ok", scope: !503, file: !1, line: 685, type: !101)
!511 = !DILocalVariable(name: "idle_state", scope: !503, file: !1, line: 686, type: !101)
!512 = !DILocalVariable(name: "busy_again", scope: !503, file: !1, line: 687, type: !101)
!513 = !DILocalVariable(name: "crash", scope: !503, file: !1, line: 688, type: !101)
!514 = !DILocalVariable(name: "crash_kind", scope: !503, file: !1, line: 689, type: !101)
!515 = !DILocalVariable(name: "crash_msg", scope: !503, file: !1, line: 690, type: !101)
!516 = !DILocalVariable(name: "crash_count", scope: !503, file: !1, line: 691, type: !101)
!517 = !DILocalVariable(name: "crash_state", scope: !503, file: !1, line: 692, type: !101)
!518 = !DILocalVariable(name: "restart_ok", scope: !503, file: !1, line: 693, type: !101)
!519 = !DILocalVariable(name: "restart_state", scope: !503, file: !1, line: 694, type: !101)
!520 = !DILocalVariable(name: "restart_count", scope: !503, file: !1, line: 695, type: !101)
!521 = !DILocalVariable(name: "last_signal", scope: !503, file: !1, line: 696, type: !101)
!522 = !DILocation(line: 678, column: 5, scope: !503)
!523 = !DILocation(line: 678, scope: !503)
!524 = !DILocation(line: 681, column: 5, scope: !503)
!525 = !DILocation(line: 681, scope: !503)
!526 = !DILocation(line: 682, column: 5, scope: !503)
!527 = !DILocation(line: 682, scope: !503)
!528 = !DILocation(line: 683, column: 5, scope: !503)
!529 = !DILocation(line: 683, scope: !503)
!530 = !DILocation(line: 684, column: 5, scope: !503)
!531 = !DILocation(line: 684, scope: !503)
!532 = !DILocation(line: 685, column: 5, scope: !503)
!533 = !DILocation(line: 685, scope: !503)
!534 = !DILocation(line: 686, column: 5, scope: !503)
!535 = !DILocation(line: 686, scope: !503)
!536 = !DILocation(line: 687, column: 5, scope: !503)
!537 = !DILocation(line: 687, scope: !503)
!538 = !DILocation(line: 688, column: 5, scope: !503)
!539 = !DILocation(line: 688, scope: !503)
!540 = !DILocation(line: 689, column: 5, scope: !503)
!541 = !DILocation(line: 689, scope: !503)
!542 = !DILocation(line: 690, column: 5, scope: !503)
!543 = !DILocation(line: 690, scope: !503)
!544 = !DILocation(line: 691, column: 5, scope: !503)
!545 = !DILocation(line: 691, scope: !503)
!546 = !DILocation(line: 692, column: 5, scope: !503)
!547 = !DILocation(line: 692, scope: !503)
!548 = !DILocation(line: 693, column: 5, scope: !503)
!549 = !DILocation(line: 693, scope: !503)
!550 = !DILocation(line: 694, column: 5, scope: !503)
!551 = !DILocation(line: 694, scope: !503)
!552 = !DILocation(line: 695, column: 5, scope: !503)
!553 = !DILocation(line: 695, scope: !503)
!554 = !DILocation(line: 696, column: 5, scope: !503)
!555 = !DILocation(line: 696, scope: !503)
!556 = !DILocation(line: 698, column: 5, scope: !503)
!557 = distinct !DISubprogram(name: "process_ffi_test_find_idle_report", linkageName: "process_ffi_test_find_idle_report", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !558)
!558 = !{!559, !560, !561}
!559 = !DILocalVariable(name: "mgr", scope: !557, file: !1, line: 701, type: !101)
!560 = !DILocalVariable(name: "after_one_busy", scope: !557, file: !1, line: 704, type: !101)
!561 = !DILocalVariable(name: "all_busy", scope: !557, file: !1, line: 706, type: !101)
!562 = !DILocation(line: 701, column: 5, scope: !557)
!563 = !DILocation(line: 701, scope: !557)
!564 = !DILocation(line: 704, column: 5, scope: !557)
!565 = !DILocation(line: 704, scope: !557)
!566 = !DILocation(line: 706, column: 5, scope: !557)
!567 = !DILocation(line: 706, scope: !557)
!568 = !DILocation(line: 707, column: 5, scope: !557)
!569 = distinct !DISubprogram(name: "process_ffi_test_dispatch_report", linkageName: "process_ffi_test_dispatch_report", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !570)
!570 = !{!571, !572, !573, !574, !575, !576, !577, !578, !579, !580, !581, !582, !583, !584, !585, !586, !587}
!571 = !DILocalVariable(name: "pre_mgr", scope: !569, file: !1, line: 710, type: !101)
!572 = !DILocalVariable(name: "pre", scope: !569, file: !1, line: 711, type: !101)
!573 = !DILocalVariable(name: "pre_kind", scope: !569, file: !1, line: 712, type: !101)
!574 = !DILocalVariable(name: "pre_msg", scope: !569, file: !1, line: 713, type: !101)
!575 = !DILocalVariable(name: "mgr", scope: !569, file: !1, line: 715, type: !101)
!576 = !DILocalVariable(name: "d1", scope: !569, file: !1, line: 717, type: !101)
!577 = !DILocalVariable(name: "d1_ok", scope: !569, file: !1, line: 718, type: !101)
!578 = !DILocalVariable(name: "d1_worker", scope: !569, file: !1, line: 719, type: !101)
!579 = !DILocalVariable(name: "a1", scope: !569, file: !1, line: 720, type: !101)
!580 = !DILocalVariable(name: "d2", scope: !569, file: !1, line: 721, type: !101)
!581 = !DILocalVariable(name: "d2_ok", scope: !569, file: !1, line: 722, type: !101)
!582 = !DILocalVariable(name: "d2_worker", scope: !569, file: !1, line: 723, type: !101)
!583 = !DILocalVariable(name: "a2", scope: !569, file: !1, line: 724, type: !101)
!584 = !DILocalVariable(name: "d3", scope: !569, file: !1, line: 725, type: !101)
!585 = !DILocalVariable(name: "d3_kind", scope: !569, file: !1, line: 726, type: !101)
!586 = !DILocalVariable(name: "d3_msg", scope: !569, file: !1, line: 727, type: !101)
!587 = !DILocalVariable(name: "calls", scope: !569, file: !1, line: 728, type: !101)
!588 = !DILocation(line: 710, column: 5, scope: !569)
!589 = !DILocation(line: 710, scope: !569)
!590 = !DILocation(line: 711, column: 5, scope: !569)
!591 = !DILocation(line: 711, scope: !569)
!592 = !DILocation(line: 712, column: 5, scope: !569)
!593 = !DILocation(line: 712, scope: !569)
!594 = !DILocation(line: 713, column: 5, scope: !569)
!595 = !DILocation(line: 713, scope: !569)
!596 = !DILocation(line: 715, column: 5, scope: !569)
!597 = !DILocation(line: 715, scope: !569)
!598 = !DILocation(line: 717, column: 5, scope: !569)
!599 = !DILocation(line: 717, scope: !569)
!600 = !DILocation(line: 718, column: 5, scope: !569)
!601 = !DILocation(line: 718, scope: !569)
!602 = !DILocation(line: 719, column: 5, scope: !569)
!603 = !DILocation(line: 719, scope: !569)
!604 = !DILocation(line: 720, column: 5, scope: !569)
!605 = !DILocation(line: 720, scope: !569)
!606 = !DILocation(line: 721, column: 5, scope: !569)
!607 = !DILocation(line: 721, scope: !569)
!608 = !DILocation(line: 722, column: 5, scope: !569)
!609 = !DILocation(line: 722, scope: !569)
!610 = !DILocation(line: 723, column: 5, scope: !569)
!611 = !DILocation(line: 723, scope: !569)
!612 = !DILocation(line: 724, column: 5, scope: !569)
!613 = !DILocation(line: 724, scope: !569)
!614 = !DILocation(line: 725, column: 5, scope: !569)
!615 = !DILocation(line: 725, scope: !569)
!616 = !DILocation(line: 726, column: 5, scope: !569)
!617 = !DILocation(line: 726, scope: !569)
!618 = !DILocation(line: 727, column: 5, scope: !569)
!619 = !DILocation(line: 727, scope: !569)
!620 = !DILocation(line: 728, column: 5, scope: !569)
!621 = !DILocation(line: 728, scope: !569)
!622 = !DILocation(line: 730, column: 5, scope: !569)
!623 = distinct !DISubprogram(name: "process_ffi_test_crash_limit_report", linkageName: "process_ffi_test_crash_limit_report", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !624)
!624 = !{!625, !626, !627, !628, !629, !630}
!625 = !DILocalVariable(name: "mgr", scope: !623, file: !1, line: 733, type: !101)
!626 = !DILocalVariable(name: "limit", scope: !623, file: !1, line: 746, type: !101)
!627 = !DILocalVariable(name: "kind", scope: !623, file: !1, line: 748, type: !101)
!628 = !DILocalVariable(name: "count", scope: !623, file: !1, line: 749, type: !101)
!629 = !DILocalVariable(name: "state", scope: !623, file: !1, line: 750, type: !101)
!630 = !DILocalVariable(name: "restarts", scope: !623, file: !1, line: 751, type: !101)
!631 = !DILocation(line: 733, column: 5, scope: !623)
!632 = !DILocation(line: 733, scope: !623)
!633 = !DILocation(line: 746, column: 5, scope: !623)
!634 = !DILocation(line: 746, scope: !623)
!635 = !DILocation(line: 748, column: 5, scope: !623)
!636 = !DILocation(line: 748, scope: !623)
!637 = !DILocation(line: 749, column: 5, scope: !623)
!638 = !DILocation(line: 749, scope: !623)
!639 = !DILocation(line: 750, column: 5, scope: !623)
!640 = !DILocation(line: 750, scope: !623)
!641 = !DILocation(line: 751, column: 5, scope: !623)
!642 = !DILocation(line: 751, scope: !623)
!643 = !DILocation(line: 752, column: 5, scope: !623)
!644 = distinct !DISubprogram(name: "process_ffi_test_timeout_report", linkageName: "process_ffi_test_timeout_report", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !645)
!645 = !{!646, !647, !648, !649, !650, !651, !652, !653, !654, !655}
!646 = !DILocalVariable(name: "mgr", scope: !644, file: !1, line: 755, type: !101)
!647 = !DILocalVariable(name: "first", scope: !644, file: !1, line: 759, type: !101)
!648 = !DILocalVariable(name: "kind1", scope: !644, file: !1, line: 760, type: !101)
!649 = !DILocalVariable(name: "state1", scope: !644, file: !1, line: 761, type: !101)
!650 = !DILocalVariable(name: "count1", scope: !644, file: !1, line: 762, type: !101)
!651 = !DILocalVariable(name: "restart", scope: !644, file: !1, line: 763, type: !101)
!652 = !DILocalVariable(name: "limit", scope: !644, file: !1, line: 772, type: !101)
!653 = !DILocalVariable(name: "limit_kind", scope: !644, file: !1, line: 774, type: !101)
!654 = !DILocalVariable(name: "limit_count", scope: !644, file: !1, line: 775, type: !101)
!655 = !DILocalVariable(name: "limit_state", scope: !644, file: !1, line: 776, type: !101)
!656 = !DILocation(line: 755, column: 5, scope: !644)
!657 = !DILocation(line: 755, scope: !644)
!658 = !DILocation(line: 759, column: 5, scope: !644)
!659 = !DILocation(line: 759, scope: !644)
!660 = !DILocation(line: 760, column: 5, scope: !644)
!661 = !DILocation(line: 760, scope: !644)
!662 = !DILocation(line: 761, column: 5, scope: !644)
!663 = !DILocation(line: 761, scope: !644)
!664 = !DILocation(line: 762, column: 5, scope: !644)
!665 = !DILocation(line: 762, scope: !644)
!666 = !DILocation(line: 763, column: 5, scope: !644)
!667 = !DILocation(line: 763, scope: !644)
!668 = !DILocation(line: 772, column: 5, scope: !644)
!669 = !DILocation(line: 772, scope: !644)
!670 = !DILocation(line: 774, column: 5, scope: !644)
!671 = !DILocation(line: 774, scope: !644)
!672 = !DILocation(line: 775, column: 5, scope: !644)
!673 = !DILocation(line: 775, scope: !644)
!674 = !DILocation(line: 776, column: 5, scope: !644)
!675 = !DILocation(line: 776, scope: !644)
!676 = !DILocation(line: 777, column: 5, scope: !644)
!677 = !DILocation(line: 780, column: 5, scope: !495)
!678 = !DILocation(line: 780, scope: !495)
!679 = !DILocation(line: 782, column: 5, scope: !495)
!680 = !DILocation(line: 782, scope: !495)
!681 = !DILocation(line: 785, column: 5, scope: !495)
!682 = !DILocation(line: 785, scope: !495)
!683 = !DILocation(line: 787, column: 5, scope: !495)
!684 = !DILocation(line: 787, scope: !495)
