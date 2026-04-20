; ModuleID = 'bootstrap/stage2/src/runtime/security/process_ffi_accessors.vl'
source_filename = "bootstrap/stage2/src/runtime/security/process_ffi_accessors.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

define i64 @worker_config_pool_size(ptr %0) !dbg !2 {
entry:
  %cfg = alloca ptr, align 8
  store ptr %0, ptr %cfg, align 8
  %cfg1 = load i64, ptr %cfg, align 8, !dbg !5
  %xm.ptr = inttoptr i64 %cfg1 to ptr, !dbg !5
  %fget = call i64 @WorkerConfig.__field_get_pool_size(ptr %xm.ptr), !dbg !5
  ret i64 %fget, !dbg !5
}

declare i64 @WorkerConfig.__field_get_pool_size(i64)

define i64 @worker_config_timeout_secs(ptr %0) !dbg !6 {
entry:
  %cfg = alloca ptr, align 8, !dbg !5
  store ptr %0, ptr %cfg, align 8, !dbg !5
  %cfg1 = load i64, ptr %cfg, align 8, !dbg !7
  %xm.ptr = inttoptr i64 %cfg1 to ptr, !dbg !7
  %fget = call i64 @WorkerConfig.__field_get_timeout_secs(ptr %xm.ptr), !dbg !7
  ret i64 %fget, !dbg !7
}

declare i64 @WorkerConfig.__field_get_timeout_secs(i64)

define i64 @worker_config_max_memory_bytes(ptr %0) !dbg !8 {
entry:
  %cfg = alloca ptr, align 8, !dbg !7
  store ptr %0, ptr %cfg, align 8, !dbg !7
  %cfg1 = load i64, ptr %cfg, align 8, !dbg !9
  %xm.ptr = inttoptr i64 %cfg1 to ptr, !dbg !9
  %fget = call i64 @WorkerConfig.__field_get_max_memory_bytes(ptr %xm.ptr), !dbg !9
  ret i64 %fget, !dbg !9
}

declare i64 @WorkerConfig.__field_get_max_memory_bytes(i64)

define i64 @worker_config_max_cpu_secs(ptr %0) !dbg !10 {
entry:
  %cfg = alloca ptr, align 8, !dbg !9
  store ptr %0, ptr %cfg, align 8, !dbg !9
  %cfg1 = load i64, ptr %cfg, align 8, !dbg !11
  %xm.ptr = inttoptr i64 %cfg1 to ptr, !dbg !11
  %fget = call i64 @WorkerConfig.__field_get_max_cpu_secs(ptr %xm.ptr), !dbg !11
  ret i64 %fget, !dbg !11
}

declare i64 @WorkerConfig.__field_get_max_cpu_secs(i64)

define i1 @worker_config_restart_on_crash(ptr %0) !dbg !12 {
entry:
  %cfg = alloca ptr, align 8, !dbg !11
  store ptr %0, ptr %cfg, align 8, !dbg !11
  %cfg1 = load i64, ptr %cfg, align 8, !dbg !13
  %xm.ptr = inttoptr i64 %cfg1 to ptr, !dbg !13
  %fget = call i64 @WorkerConfig.__field_get_restart_on_crash(ptr %xm.ptr), !dbg !13
  %r.i1 = trunc i64 %fget to i1, !dbg !13
  ret i1 %r.i1, !dbg !13
}

declare i64 @WorkerConfig.__field_get_restart_on_crash(i64)

define i64 @worker_config_max_restarts(ptr %0) !dbg !14 {
entry:
  %cfg = alloca ptr, align 8, !dbg !13
  store ptr %0, ptr %cfg, align 8, !dbg !13
  %cfg1 = load i64, ptr %cfg, align 8, !dbg !15
  %xm.ptr = inttoptr i64 %cfg1 to ptr, !dbg !15
  %fget = call i64 @WorkerConfig.__field_get_max_restarts(ptr %xm.ptr), !dbg !15
  ret i64 %fget, !dbg !15
}

declare i64 @WorkerConfig.__field_get_max_restarts(i64)

define i1 @worker_config_apply_seccomp(ptr %0) !dbg !16 {
entry:
  %cfg = alloca ptr, align 8, !dbg !15
  store ptr %0, ptr %cfg, align 8, !dbg !15
  %cfg1 = load i64, ptr %cfg, align 8, !dbg !17
  %xm.ptr = inttoptr i64 %cfg1 to ptr, !dbg !17
  %fget = call i64 @WorkerConfig.__field_get_apply_seccomp(ptr %xm.ptr), !dbg !17
  %r.i1 = trunc i64 %fget to i1, !dbg !17
  ret i1 %r.i1, !dbg !17
}

declare i64 @WorkerConfig.__field_get_apply_seccomp(i64)

define i1 @worker_config_drop_privileges(ptr %0) !dbg !18 {
entry:
  %cfg = alloca ptr, align 8, !dbg !17
  store ptr %0, ptr %cfg, align 8, !dbg !17
  %cfg1 = load i64, ptr %cfg, align 8, !dbg !19
  %xm.ptr = inttoptr i64 %cfg1 to ptr, !dbg !19
  %fget = call i64 @WorkerConfig.__field_get_drop_privileges(ptr %xm.ptr), !dbg !19
  %r.i1 = trunc i64 %fget to i1, !dbg !19
  ret i1 %r.i1, !dbg !19
}

declare i64 @WorkerConfig.__field_get_drop_privileges(i64)

define i64 @worker_config_shmem_size_bytes(ptr %0) !dbg !20 {
entry:
  %cfg = alloca ptr, align 8, !dbg !19
  store ptr %0, ptr %cfg, align 8, !dbg !19
  %cfg1 = load i64, ptr %cfg, align 8, !dbg !21
  %xm.ptr = inttoptr i64 %cfg1 to ptr, !dbg !21
  %fget = call i64 @WorkerConfig.__field_get_shmem_size_bytes(ptr %xm.ptr), !dbg !21
  ret i64 %fget, !dbg !21
}

declare i64 @WorkerConfig.__field_get_shmem_size_bytes(i64)

define i64 @worker_process_worker_id(ptr %0) !dbg !22 {
entry:
  %w = alloca ptr, align 8, !dbg !21
  store ptr %0, ptr %w, align 8, !dbg !21
  %w1 = load i64, ptr %w, align 8, !dbg !23
  %xm.ptr = inttoptr i64 %w1 to ptr, !dbg !23
  %fget = call i64 @WorkerProcess.__field_get_worker_id(ptr %xm.ptr), !dbg !23
  ret i64 %fget, !dbg !23
}

declare i64 @WorkerProcess.__field_get_worker_id(i64)

define i64 @worker_process_pid(ptr %0) !dbg !24 {
entry:
  %w = alloca ptr, align 8, !dbg !23
  store ptr %0, ptr %w, align 8, !dbg !23
  %w1 = load i64, ptr %w, align 8, !dbg !25
  %xm.ptr = inttoptr i64 %w1 to ptr, !dbg !25
  %fget = call i64 @WorkerProcess.__field_get_pid(ptr %xm.ptr), !dbg !25
  ret i64 %fget, !dbg !25
}

declare i64 @WorkerProcess.__field_get_pid(i64)

define i64 @worker_process_restart_count(ptr %0) !dbg !26 {
entry:
  %w = alloca ptr, align 8, !dbg !25
  store ptr %0, ptr %w, align 8, !dbg !25
  %w1 = load i64, ptr %w, align 8, !dbg !27
  %xm.ptr = inttoptr i64 %w1 to ptr, !dbg !27
  %fget = call i64 @WorkerProcess.__field_get_restart_count(ptr %xm.ptr), !dbg !27
  ret i64 %fget, !dbg !27
}

declare i64 @WorkerProcess.__field_get_restart_count(i64)

define i64 @worker_process_call_count(ptr %0) !dbg !28 {
entry:
  %w = alloca ptr, align 8, !dbg !27
  store ptr %0, ptr %w, align 8, !dbg !27
  %w1 = load i64, ptr %w, align 8, !dbg !29
  %xm.ptr = inttoptr i64 %w1 to ptr, !dbg !29
  %fget = call i64 @WorkerProcess.__field_get_call_count(ptr %xm.ptr), !dbg !29
  ret i64 %fget, !dbg !29
}

declare i64 @WorkerProcess.__field_get_call_count(i64)

define i64 @worker_process_last_exit_code(ptr %0) !dbg !30 {
entry:
  %w = alloca ptr, align 8, !dbg !29
  store ptr %0, ptr %w, align 8, !dbg !29
  %w1 = load i64, ptr %w, align 8, !dbg !31
  %xm.ptr = inttoptr i64 %w1 to ptr, !dbg !31
  %fget = call i64 @WorkerProcess.__field_get_last_exit_code(ptr %xm.ptr), !dbg !31
  ret i64 %fget, !dbg !31
}

declare i64 @WorkerProcess.__field_get_last_exit_code(i64)

define i64 @worker_process_last_signal(ptr %0) !dbg !32 {
entry:
  %w = alloca ptr, align 8, !dbg !31
  store ptr %0, ptr %w, align 8, !dbg !31
  %w1 = load i64, ptr %w, align 8, !dbg !33
  %xm.ptr = inttoptr i64 %w1 to ptr, !dbg !33
  %fget = call i64 @WorkerProcess.__field_get_last_signal(ptr %xm.ptr), !dbg !33
  ret i64 %fget, !dbg !33
}

declare i64 @WorkerProcess.__field_get_last_signal(i64)

define i64 @ipc_buffer_buffer_id(ptr %0) !dbg !34 {
entry:
  %buf = alloca ptr, align 8, !dbg !33
  store ptr %0, ptr %buf, align 8, !dbg !33
  %buf1 = load i64, ptr %buf, align 8, !dbg !35
  %xm.ptr = inttoptr i64 %buf1 to ptr, !dbg !35
  %fget = call i64 @IpcBuffer.__field_get_buffer_id(ptr %xm.ptr), !dbg !35
  ret i64 %fget, !dbg !35
}

declare i64 @IpcBuffer.__field_get_buffer_id(i64)

define i64 @ipc_buffer_size_bytes(ptr %0) !dbg !36 {
entry:
  %buf = alloca ptr, align 8, !dbg !35
  store ptr %0, ptr %buf, align 8, !dbg !35
  %buf1 = load i64, ptr %buf, align 8, !dbg !37
  %xm.ptr = inttoptr i64 %buf1 to ptr, !dbg !37
  %fget = call i64 @IpcBuffer.__field_get_size_bytes(ptr %xm.ptr), !dbg !37
  ret i64 %fget, !dbg !37
}

declare i64 @IpcBuffer.__field_get_size_bytes(i64)

define i1 @ipc_buffer_is_allocated(ptr %0) !dbg !38 {
entry:
  %buf = alloca ptr, align 8, !dbg !37
  store ptr %0, ptr %buf, align 8, !dbg !37
  %buf1 = load i64, ptr %buf, align 8, !dbg !39
  %xm.ptr = inttoptr i64 %buf1 to ptr, !dbg !39
  %fget = call i64 @IpcBuffer.__field_get_is_allocated(ptr %xm.ptr), !dbg !39
  %r.i1 = trunc i64 %fget to i1, !dbg !39
  ret i1 %r.i1, !dbg !39
}

declare i64 @IpcBuffer.__field_get_is_allocated(i64)

define i64 @ipc_buffer_read_offset(ptr %0) !dbg !40 {
entry:
  %buf = alloca ptr, align 8, !dbg !39
  store ptr %0, ptr %buf, align 8, !dbg !39
  %buf1 = load i64, ptr %buf, align 8, !dbg !41
  %xm.ptr = inttoptr i64 %buf1 to ptr, !dbg !41
  %fget = call i64 @IpcBuffer.__field_get_read_offset(ptr %xm.ptr), !dbg !41
  ret i64 %fget, !dbg !41
}

declare i64 @IpcBuffer.__field_get_read_offset(i64)

define i64 @ipc_buffer_write_offset(ptr %0) !dbg !42 {
entry:
  %buf = alloca ptr, align 8, !dbg !41
  store ptr %0, ptr %buf, align 8, !dbg !41
  %buf1 = load i64, ptr %buf, align 8, !dbg !43
  %xm.ptr = inttoptr i64 %buf1 to ptr, !dbg !43
  %fget = call i64 @IpcBuffer.__field_get_write_offset(ptr %xm.ptr), !dbg !43
  ret i64 %fget, !dbg !43
}

declare i64 @IpcBuffer.__field_get_write_offset(i64)

define i64 @marshal_descriptor_param_count(ptr %0) !dbg !44 {
entry:
  %desc = alloca ptr, align 8, !dbg !43
  store ptr %0, ptr %desc, align 8, !dbg !43
  %desc1 = load i64, ptr %desc, align 8, !dbg !45
  %xm.ptr = inttoptr i64 %desc1 to ptr, !dbg !45
  %fget = call i64 @MarshalDescriptor.__field_get_param_count(ptr %xm.ptr), !dbg !45
  ret i64 %fget, !dbg !45
}

declare i64 @MarshalDescriptor.__field_get_param_count(i64)

define i64 @marshal_descriptor_result_size(ptr %0) !dbg !46 {
entry:
  %desc = alloca ptr, align 8, !dbg !45
  store ptr %0, ptr %desc, align 8, !dbg !45
  %desc1 = load i64, ptr %desc, align 8, !dbg !47
  %xm.ptr = inttoptr i64 %desc1 to ptr, !dbg !47
  %fget = call i64 @MarshalDescriptor.__field_get_result_size(ptr %xm.ptr), !dbg !47
  ret i64 %fget, !dbg !47
}

declare i64 @MarshalDescriptor.__field_get_result_size(i64)

define i64 @marshal_descriptor_total_buffer_size(ptr %0) !dbg !48 {
entry:
  %desc = alloca ptr, align 8, !dbg !47
  store ptr %0, ptr %desc, align 8, !dbg !47
  %desc1 = load i64, ptr %desc, align 8, !dbg !49
  %xm.ptr = inttoptr i64 %desc1 to ptr, !dbg !49
  %fget = call i64 @MarshalDescriptor.__field_get_total_buffer_size(ptr %xm.ptr), !dbg !49
  ret i64 %fget, !dbg !49
}

declare i64 @MarshalDescriptor.__field_get_total_buffer_size(i64)

define i1 @marshal_descriptor_needs_pointer_fixup(ptr %0) !dbg !50 {
entry:
  %desc = alloca ptr, align 8, !dbg !49
  store ptr %0, ptr %desc, align 8, !dbg !49
  %desc1 = load i64, ptr %desc, align 8, !dbg !51
  %xm.ptr = inttoptr i64 %desc1 to ptr, !dbg !51
  %fget = call i64 @MarshalDescriptor.__field_get_needs_pointer_fixup(ptr %xm.ptr), !dbg !51
  %r.i1 = trunc i64 %fget to i1, !dbg !51
  ret i1 %r.i1, !dbg !51
}

declare i64 @MarshalDescriptor.__field_get_needs_pointer_fixup(i64)

define i64 @process_ffi_descriptor_count(ptr %0) !dbg !52 {
entry:
  %mgr = alloca ptr, align 8, !dbg !51
  store ptr %0, ptr %mgr, align 8, !dbg !51
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !53
  %xm.ptr = inttoptr i64 %mgr1 to ptr, !dbg !53
  %fget = call i64 @ProcessFfiManager.__field_get_descriptors(ptr %xm.ptr), !dbg !53
  %call = call i64 @List.len(i64 %fget), !dbg !53
  ret i64 %call, !dbg !53
}

declare i64 @List.len(i64)

declare i64 @ProcessFfiManager.__field_get_descriptors(i64)

define i64 @process_ffi_buffer_count(ptr %0) !dbg !54 {
entry:
  %mgr = alloca ptr, align 8, !dbg !53
  store ptr %0, ptr %mgr, align 8, !dbg !53
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !55
  %xm.ptr = inttoptr i64 %mgr1 to ptr, !dbg !55
  %fget = call i64 @ProcessFfiManager.__field_get_buffers(ptr %xm.ptr), !dbg !55
  %call = call i64 @List.len(i64 %fget), !dbg !55
  ret i64 %call, !dbg !55
}

declare i64 @ProcessFfiManager.__field_get_buffers(i64)

define i64 @process_ffi_worker_count(ptr %0) !dbg !56 {
entry:
  %mgr = alloca ptr, align 8, !dbg !55
  store ptr %0, ptr %mgr, align 8, !dbg !55
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !57
  %xm.ptr = inttoptr i64 %mgr1 to ptr, !dbg !57
  %fget = call i64 @ProcessFfiManager.__field_get_worker_ids(ptr %xm.ptr), !dbg !57
  %call = call i64 @List.len(i64 %fget), !dbg !57
  ret i64 %call, !dbg !57
}

declare i64 @ProcessFfiManager.__field_get_worker_ids(i64)

define i64 @process_ffi_crash_count(ptr %0) !dbg !58 {
entry:
  %mgr = alloca ptr, align 8, !dbg !57
  store ptr %0, ptr %mgr, align 8, !dbg !57
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !59
  %xm.ptr = inttoptr i64 %mgr1 to ptr, !dbg !59
  %fget = call i64 @ProcessFfiManager.__field_get_total_crashes(ptr %xm.ptr), !dbg !59
  ret i64 %fget, !dbg !59
}

declare i64 @ProcessFfiManager.__field_get_total_crashes(i64)

define i64 @process_ffi_timeout_count(ptr %0) !dbg !60 {
entry:
  %mgr = alloca ptr, align 8, !dbg !59
  store ptr %0, ptr %mgr, align 8, !dbg !59
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !61
  %xm.ptr = inttoptr i64 %mgr1 to ptr, !dbg !61
  %fget = call i64 @ProcessFfiManager.__field_get_total_timeouts(ptr %xm.ptr), !dbg !61
  ret i64 %fget, !dbg !61
}

declare i64 @ProcessFfiManager.__field_get_total_timeouts(i64)

define i64 @process_ffi_total_calls(ptr %0) !dbg !62 {
entry:
  %mgr = alloca ptr, align 8, !dbg !61
  store ptr %0, ptr %mgr, align 8, !dbg !61
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !63
  %xm.ptr = inttoptr i64 %mgr1 to ptr, !dbg !63
  %fget = call i64 @ProcessFfiManager.__field_get_total_calls(ptr %xm.ptr), !dbg !63
  ret i64 %fget, !dbg !63
}

declare i64 @ProcessFfiManager.__field_get_total_calls(i64)

define i1 @call_result_success(ptr %0) !dbg !64 {
entry:
  %r = alloca ptr, align 8, !dbg !63
  store ptr %0, ptr %r, align 8, !dbg !63
  %r1 = load i64, ptr %r, align 8, !dbg !65
  %xm.ptr = inttoptr i64 %r1 to ptr, !dbg !65
  %fget = call i64 @CallResult.__field_get_success(ptr %xm.ptr), !dbg !65
  %r.i1 = trunc i64 %fget to i1, !dbg !65
  ret i1 %r.i1, !dbg !65
}

declare i64 @CallResult.__field_get_success(i64)

define i64 @call_result_worker_id(ptr %0) !dbg !66 {
entry:
  %r = alloca ptr, align 8, !dbg !65
  store ptr %0, ptr %r, align 8, !dbg !65
  %r1 = load i64, ptr %r, align 8, !dbg !67
  %xm.ptr = inttoptr i64 %r1 to ptr, !dbg !67
  %fget = call i64 @CallResult.__field_get_worker_id(ptr %xm.ptr), !dbg !67
  ret i64 %fget, !dbg !67
}

declare i64 @CallResult.__field_get_worker_id(i64)

define i64 @call_result_duration_ms(ptr %0) !dbg !68 {
entry:
  %r = alloca ptr, align 8, !dbg !67
  store ptr %0, ptr %r, align 8, !dbg !67
  %r1 = load i64, ptr %r, align 8, !dbg !69
  %xm.ptr = inttoptr i64 %r1 to ptr, !dbg !69
  %fget = call i64 @CallResult.__field_get_duration_ms(ptr %xm.ptr), !dbg !69
  ret i64 %fget, !dbg !69
}

declare i64 @CallResult.__field_get_duration_ms(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/security/process_ffi_accessors.vl", directory: ".")
!2 = distinct !DISubprogram(name: "worker_config_pool_size", linkageName: "worker_config_pool_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 4, column: 58, scope: !2)
!6 = distinct !DISubprogram(name: "worker_config_timeout_secs", linkageName: "worker_config_timeout_secs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 5, column: 61, scope: !6)
!8 = distinct !DISubprogram(name: "worker_config_max_memory_bytes", linkageName: "worker_config_max_memory_bytes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!9 = !DILocation(line: 6, column: 65, scope: !8)
!10 = distinct !DISubprogram(name: "worker_config_max_cpu_secs", linkageName: "worker_config_max_cpu_secs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 7, column: 61, scope: !10)
!12 = distinct !DISubprogram(name: "worker_config_restart_on_crash", linkageName: "worker_config_restart_on_crash", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 8, column: 66, scope: !12)
!14 = distinct !DISubprogram(name: "worker_config_max_restarts", linkageName: "worker_config_max_restarts", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 9, column: 61, scope: !14)
!16 = distinct !DISubprogram(name: "worker_config_apply_seccomp", linkageName: "worker_config_apply_seccomp", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 10, column: 63, scope: !16)
!18 = distinct !DISubprogram(name: "worker_config_drop_privileges", linkageName: "worker_config_drop_privileges", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 11, column: 65, scope: !18)
!20 = distinct !DISubprogram(name: "worker_config_shmem_size_bytes", linkageName: "worker_config_shmem_size_bytes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 12, column: 65, scope: !20)
!22 = distinct !DISubprogram(name: "worker_process_worker_id", linkageName: "worker_process_worker_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 13, column: 58, scope: !22)
!24 = distinct !DISubprogram(name: "worker_process_pid", linkageName: "worker_process_pid", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 14, column: 52, scope: !24)
!26 = distinct !DISubprogram(name: "worker_process_restart_count", linkageName: "worker_process_restart_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = !DILocation(line: 15, column: 62, scope: !26)
!28 = distinct !DISubprogram(name: "worker_process_call_count", linkageName: "worker_process_call_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = !DILocation(line: 16, column: 59, scope: !28)
!30 = distinct !DISubprogram(name: "worker_process_last_exit_code", linkageName: "worker_process_last_exit_code", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!31 = !DILocation(line: 17, column: 63, scope: !30)
!32 = distinct !DISubprogram(name: "worker_process_last_signal", linkageName: "worker_process_last_signal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = !DILocation(line: 18, column: 60, scope: !32)
!34 = distinct !DISubprogram(name: "ipc_buffer_buffer_id", linkageName: "ipc_buffer_buffer_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!35 = !DILocation(line: 19, column: 52, scope: !34)
!36 = distinct !DISubprogram(name: "ipc_buffer_size_bytes", linkageName: "ipc_buffer_size_bytes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = !DILocation(line: 20, column: 53, scope: !36)
!38 = distinct !DISubprogram(name: "ipc_buffer_is_allocated", linkageName: "ipc_buffer_is_allocated", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = !DILocation(line: 21, column: 56, scope: !38)
!40 = distinct !DISubprogram(name: "ipc_buffer_read_offset", linkageName: "ipc_buffer_read_offset", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 22, column: 54, scope: !40)
!42 = distinct !DISubprogram(name: "ipc_buffer_write_offset", linkageName: "ipc_buffer_write_offset", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 23, column: 55, scope: !42)
!44 = distinct !DISubprogram(name: "marshal_descriptor_param_count", linkageName: "marshal_descriptor_param_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 24, column: 71, scope: !44)
!46 = distinct !DISubprogram(name: "marshal_descriptor_result_size", linkageName: "marshal_descriptor_result_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 25, column: 71, scope: !46)
!48 = distinct !DISubprogram(name: "marshal_descriptor_total_buffer_size", linkageName: "marshal_descriptor_total_buffer_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = !DILocation(line: 26, column: 77, scope: !48)
!50 = distinct !DISubprogram(name: "marshal_descriptor_needs_pointer_fixup", linkageName: "marshal_descriptor_needs_pointer_fixup", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = !DILocation(line: 27, column: 80, scope: !50)
!52 = distinct !DISubprogram(name: "process_ffi_descriptor_count", linkageName: "process_ffi_descriptor_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 28, column: 68, scope: !52)
!54 = distinct !DISubprogram(name: "process_ffi_buffer_count", linkageName: "process_ffi_buffer_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!55 = !DILocation(line: 29, column: 64, scope: !54)
!56 = distinct !DISubprogram(name: "process_ffi_worker_count", linkageName: "process_ffi_worker_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!57 = !DILocation(line: 30, column: 64, scope: !56)
!58 = distinct !DISubprogram(name: "process_ffi_crash_count", linkageName: "process_ffi_crash_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!59 = !DILocation(line: 31, column: 63, scope: !58)
!60 = distinct !DISubprogram(name: "process_ffi_timeout_count", linkageName: "process_ffi_timeout_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!61 = !DILocation(line: 32, column: 65, scope: !60)
!62 = distinct !DISubprogram(name: "process_ffi_total_calls", linkageName: "process_ffi_total_calls", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!63 = !DILocation(line: 33, column: 63, scope: !62)
!64 = distinct !DISubprogram(name: "call_result_success", linkageName: "call_result_success", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!65 = !DILocation(line: 34, column: 51, scope: !64)
!66 = distinct !DISubprogram(name: "call_result_worker_id", linkageName: "call_result_worker_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!67 = !DILocation(line: 35, column: 52, scope: !66)
!68 = distinct !DISubprogram(name: "call_result_duration_ms", linkageName: "call_result_duration_ms", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!69 = !DILocation(line: 36, column: 54, scope: !68)
