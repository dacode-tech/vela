; ModuleID = 'bootstrap/stage2/src/runtime/security/process_ffi_accessors.vl'
source_filename = "bootstrap/stage2/src/runtime/security/process_ffi_accessors.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

define i64 @worker_config_pool_size(i64 %0) !dbg !2 {
entry:
  %cfg = alloca i64, align 8
  store i64 %0, ptr %cfg, align 8
  %cfg1 = load i64, ptr %cfg, align 8, !dbg !5, !tbaa !6
  %s.ptr = inttoptr i64 %cfg1 to ptr, !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !5
  %pool_size = load i64, ptr %field, align 8, !dbg !5
  ret i64 %pool_size, !dbg !5
}

define i64 @worker_config_timeout_secs(i64 %0) !dbg !10 {
entry:
  %cfg = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %cfg, align 8, !dbg !5
  %cfg1 = load i64, ptr %cfg, align 8, !dbg !11, !tbaa !6
  %s.ptr = inttoptr i64 %cfg1 to ptr, !dbg !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !11
  %timeout_secs = load i64, ptr %field, align 8, !dbg !11
  ret i64 %timeout_secs, !dbg !11
}

define i64 @worker_config_max_memory_bytes(i64 %0) !dbg !12 {
entry:
  %cfg = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %cfg, align 8, !dbg !11
  %cfg1 = load i64, ptr %cfg, align 8, !dbg !13, !tbaa !6
  %s.ptr = inttoptr i64 %cfg1 to ptr, !dbg !13
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !13
  %max_memory_bytes = load i64, ptr %field, align 8, !dbg !13
  ret i64 %max_memory_bytes, !dbg !13
}

define i64 @worker_config_max_cpu_secs(i64 %0) !dbg !14 {
entry:
  %cfg = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %cfg, align 8, !dbg !13
  %cfg1 = load i64, ptr %cfg, align 8, !dbg !15, !tbaa !6
  %s.ptr = inttoptr i64 %cfg1 to ptr, !dbg !15
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !15
  %max_cpu_secs = load i64, ptr %field, align 8, !dbg !15
  ret i64 %max_cpu_secs, !dbg !15
}

define i64 @worker_config_restart_on_crash(i64 %0) !dbg !16 {
entry:
  %cfg = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %cfg, align 8, !dbg !15
  %cfg1 = load i64, ptr %cfg, align 8, !dbg !17, !tbaa !6
  %s.ptr = inttoptr i64 %cfg1 to ptr, !dbg !17
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !17
  %restart_on_crash = load i64, ptr %field, align 8, !dbg !17
  ret i64 %restart_on_crash, !dbg !17
}

define i64 @worker_config_max_restarts(i64 %0) !dbg !18 {
entry:
  %cfg = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %cfg, align 8, !dbg !17
  %cfg1 = load i64, ptr %cfg, align 8, !dbg !19, !tbaa !6
  %s.ptr = inttoptr i64 %cfg1 to ptr, !dbg !19
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !19
  %max_restarts = load i64, ptr %field, align 8, !dbg !19
  ret i64 %max_restarts, !dbg !19
}

define i64 @worker_config_apply_seccomp(i64 %0) !dbg !20 {
entry:
  %cfg = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %cfg, align 8, !dbg !19
  %cfg1 = load i64, ptr %cfg, align 8, !dbg !21, !tbaa !6
  %s.ptr = inttoptr i64 %cfg1 to ptr, !dbg !21
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !21
  %apply_seccomp = load i64, ptr %field, align 8, !dbg !21
  ret i64 %apply_seccomp, !dbg !21
}

define i64 @worker_config_drop_privileges(i64 %0) !dbg !22 {
entry:
  %cfg = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %cfg, align 8, !dbg !21
  %cfg1 = load i64, ptr %cfg, align 8, !dbg !23, !tbaa !6
  %s.ptr = inttoptr i64 %cfg1 to ptr, !dbg !23
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !23
  %drop_privileges = load i64, ptr %field, align 8, !dbg !23
  ret i64 %drop_privileges, !dbg !23
}

define i64 @worker_config_shmem_size_bytes(i64 %0) !dbg !24 {
entry:
  %cfg = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %cfg, align 8, !dbg !23
  %cfg1 = load i64, ptr %cfg, align 8, !dbg !25, !tbaa !6
  %s.ptr = inttoptr i64 %cfg1 to ptr, !dbg !25
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11, !dbg !25
  %shmem_size_bytes = load i64, ptr %field, align 8, !dbg !25
  ret i64 %shmem_size_bytes, !dbg !25
}

define i64 @worker_process_worker_id(i64 %0) !dbg !26 {
entry:
  %w = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %w, align 8, !dbg !25
  %w1 = load i64, ptr %w, align 8, !dbg !27, !tbaa !6
  %s.ptr = inttoptr i64 %w1 to ptr, !dbg !27
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !27
  %worker_id = load i64, ptr %field, align 8, !dbg !27
  ret i64 %worker_id, !dbg !27
}

define i64 @worker_process_pid(i64 %0) !dbg !28 {
entry:
  %w = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %w, align 8, !dbg !27
  %w1 = load i64, ptr %w, align 8, !dbg !29, !tbaa !6
  %s.ptr = inttoptr i64 %w1 to ptr, !dbg !29
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !29
  %pid = load i64, ptr %field, align 8, !dbg !29
  ret i64 %pid, !dbg !29
}

define i64 @worker_process_restart_count(i64 %0) !dbg !30 {
entry:
  %w = alloca i64, align 8, !dbg !29
  store i64 %0, ptr %w, align 8, !dbg !29
  %w1 = load i64, ptr %w, align 8, !dbg !31, !tbaa !6
  %s.ptr = inttoptr i64 %w1 to ptr, !dbg !31
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !31
  %restart_count = load i64, ptr %field, align 8, !dbg !31
  ret i64 %restart_count, !dbg !31
}

define i64 @worker_process_call_count(i64 %0) !dbg !32 {
entry:
  %w = alloca i64, align 8, !dbg !31
  store i64 %0, ptr %w, align 8, !dbg !31
  %w1 = load i64, ptr %w, align 8, !dbg !33, !tbaa !6
  %s.ptr = inttoptr i64 %w1 to ptr, !dbg !33
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !33
  %call_count = load i64, ptr %field, align 8, !dbg !33
  ret i64 %call_count, !dbg !33
}

define i64 @worker_process_last_exit_code(i64 %0) !dbg !34 {
entry:
  %w = alloca i64, align 8, !dbg !33
  store i64 %0, ptr %w, align 8, !dbg !33
  %w1 = load i64, ptr %w, align 8, !dbg !35, !tbaa !6
  %s.ptr = inttoptr i64 %w1 to ptr, !dbg !35
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !35
  %last_exit_code = load i64, ptr %field, align 8, !dbg !35
  ret i64 %last_exit_code, !dbg !35
}

define i64 @worker_process_last_signal(i64 %0) !dbg !36 {
entry:
  %w = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %w, align 8, !dbg !35
  %w1 = load i64, ptr %w, align 8, !dbg !37, !tbaa !6
  %s.ptr = inttoptr i64 %w1 to ptr, !dbg !37
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !37
  %last_signal = load i64, ptr %field, align 8, !dbg !37
  ret i64 %last_signal, !dbg !37
}

define i64 @ipc_buffer_buffer_id(i64 %0) !dbg !38 {
entry:
  %buf = alloca i64, align 8, !dbg !37
  store i64 %0, ptr %buf, align 8, !dbg !37
  %buf1 = load i64, ptr %buf, align 8, !dbg !39, !tbaa !6
  %s.ptr = inttoptr i64 %buf1 to ptr, !dbg !39
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !39
  %buffer_id = load i64, ptr %field, align 8, !dbg !39
  ret i64 %buffer_id, !dbg !39
}

define i64 @ipc_buffer_size_bytes(i64 %0) !dbg !40 {
entry:
  %buf = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %buf, align 8, !dbg !39
  %buf1 = load i64, ptr %buf, align 8, !dbg !41, !tbaa !6
  %s.ptr = inttoptr i64 %buf1 to ptr, !dbg !41
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !41
  %size_bytes = load i64, ptr %field, align 8, !dbg !41
  ret i64 %size_bytes, !dbg !41
}

define i64 @ipc_buffer_is_allocated(i64 %0) !dbg !42 {
entry:
  %buf = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %buf, align 8, !dbg !41
  %buf1 = load i64, ptr %buf, align 8, !dbg !43, !tbaa !6
  %s.ptr = inttoptr i64 %buf1 to ptr, !dbg !43
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !43
  %is_allocated = load i64, ptr %field, align 8, !dbg !43
  ret i64 %is_allocated, !dbg !43
}

define i64 @ipc_buffer_read_offset(i64 %0) !dbg !44 {
entry:
  %buf = alloca i64, align 8, !dbg !43
  store i64 %0, ptr %buf, align 8, !dbg !43
  %buf1 = load i64, ptr %buf, align 8, !dbg !45, !tbaa !6
  %s.ptr = inttoptr i64 %buf1 to ptr, !dbg !45
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !45
  %read_offset = load i64, ptr %field, align 8, !dbg !45
  ret i64 %read_offset, !dbg !45
}

define i64 @ipc_buffer_write_offset(i64 %0) !dbg !46 {
entry:
  %buf = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %buf, align 8, !dbg !45
  %buf1 = load i64, ptr %buf, align 8, !dbg !47, !tbaa !6
  %s.ptr = inttoptr i64 %buf1 to ptr, !dbg !47
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !47
  %write_offset = load i64, ptr %field, align 8, !dbg !47
  ret i64 %write_offset, !dbg !47
}

define i64 @marshal_descriptor_param_count(i64 %0) !dbg !48 {
entry:
  %desc = alloca i64, align 8, !dbg !47
  store i64 %0, ptr %desc, align 8, !dbg !47
  %desc1 = load i64, ptr %desc, align 8, !dbg !49, !tbaa !6
  %s.ptr = inttoptr i64 %desc1 to ptr, !dbg !49
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !49
  %param_count = load i64, ptr %field, align 8, !dbg !49
  ret i64 %param_count, !dbg !49
}

define i64 @marshal_descriptor_result_size(i64 %0) !dbg !50 {
entry:
  %desc = alloca i64, align 8, !dbg !49
  store i64 %0, ptr %desc, align 8, !dbg !49
  %desc1 = load i64, ptr %desc, align 8, !dbg !51, !tbaa !6
  %s.ptr = inttoptr i64 %desc1 to ptr, !dbg !51
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !51
  %result_size = load i64, ptr %field, align 8, !dbg !51
  ret i64 %result_size, !dbg !51
}

define i64 @marshal_descriptor_total_buffer_size(i64 %0) !dbg !52 {
entry:
  %desc = alloca i64, align 8, !dbg !51
  store i64 %0, ptr %desc, align 8, !dbg !51
  %desc1 = load i64, ptr %desc, align 8, !dbg !53, !tbaa !6
  %s.ptr = inttoptr i64 %desc1 to ptr, !dbg !53
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !53
  %total_buffer_size = load i64, ptr %field, align 8, !dbg !53
  ret i64 %total_buffer_size, !dbg !53
}

define i64 @marshal_descriptor_needs_pointer_fixup(i64 %0) !dbg !54 {
entry:
  %desc = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %desc, align 8, !dbg !53
  %desc1 = load i64, ptr %desc, align 8, !dbg !55, !tbaa !6
  %s.ptr = inttoptr i64 %desc1 to ptr, !dbg !55
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !55
  %needs_pointer_fixup = load i64, ptr %field, align 8, !dbg !55
  ret i64 %needs_pointer_fixup, !dbg !55
}

define i64 @process_ffi_descriptor_count(i64 %0) !dbg !56 {
entry:
  %mgr = alloca i64, align 8, !dbg !55
  store i64 %0, ptr %mgr, align 8, !dbg !55
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !57, !tbaa !6
  %s.ptr = inttoptr i64 %mgr1 to ptr, !dbg !57
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !57
  %descriptors = load i64, ptr %field, align 8, !dbg !57
  %call = call i64 @List.len(i64 %descriptors), !dbg !57
  ret i64 %call, !dbg !57
}

declare i64 @List.len(i64)

define i64 @process_ffi_buffer_count(i64 %0) !dbg !58 {
entry:
  %mgr = alloca i64, align 8, !dbg !57
  store i64 %0, ptr %mgr, align 8, !dbg !57
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !59, !tbaa !6
  %s.ptr = inttoptr i64 %mgr1 to ptr, !dbg !59
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !59
  %buffers = load i64, ptr %field, align 8, !dbg !59
  %call = call i64 @List.len(i64 %buffers), !dbg !59
  ret i64 %call, !dbg !59
}

define i64 @process_ffi_worker_count(i64 %0) !dbg !60 {
entry:
  %mgr = alloca i64, align 8, !dbg !59
  store i64 %0, ptr %mgr, align 8, !dbg !59
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !61, !tbaa !6
  %s.ptr = inttoptr i64 %mgr1 to ptr, !dbg !61
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !61
  %worker_ids = load i64, ptr %field, align 8, !dbg !61
  %call = call i64 @List.len(i64 %worker_ids), !dbg !61
  ret i64 %call, !dbg !61
}

define i64 @process_ffi_crash_count(i64 %0) !dbg !62 {
entry:
  %mgr = alloca i64, align 8, !dbg !61
  store i64 %0, ptr %mgr, align 8, !dbg !61
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !63, !tbaa !6
  %s.ptr = inttoptr i64 %mgr1 to ptr, !dbg !63
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12, !dbg !63
  %total_crashes = load i64, ptr %field, align 8, !dbg !63
  ret i64 %total_crashes, !dbg !63
}

define i64 @process_ffi_timeout_count(i64 %0) !dbg !64 {
entry:
  %mgr = alloca i64, align 8, !dbg !63
  store i64 %0, ptr %mgr, align 8, !dbg !63
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !65, !tbaa !6
  %s.ptr = inttoptr i64 %mgr1 to ptr, !dbg !65
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13, !dbg !65
  %total_timeouts = load i64, ptr %field, align 8, !dbg !65
  ret i64 %total_timeouts, !dbg !65
}

define i64 @process_ffi_total_calls(i64 %0) !dbg !66 {
entry:
  %mgr = alloca i64, align 8, !dbg !65
  store i64 %0, ptr %mgr, align 8, !dbg !65
  %mgr1 = load i64, ptr %mgr, align 8, !dbg !67, !tbaa !6
  %s.ptr = inttoptr i64 %mgr1 to ptr, !dbg !67
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11, !dbg !67
  %total_calls = load i64, ptr %field, align 8, !dbg !67
  ret i64 %total_calls, !dbg !67
}

define i64 @call_result_success(i64 %0) !dbg !68 {
entry:
  %r = alloca i64, align 8, !dbg !67
  store i64 %0, ptr %r, align 8, !dbg !67
  %r1 = load i64, ptr %r, align 8, !dbg !69, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !69
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !69
  %success = load i64, ptr %field, align 8, !dbg !69
  ret i64 %success, !dbg !69
}

define i64 @call_result_worker_id(i64 %0) !dbg !70 {
entry:
  %r = alloca i64, align 8, !dbg !69
  store i64 %0, ptr %r, align 8, !dbg !69
  %r1 = load i64, ptr %r, align 8, !dbg !71, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !71
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !71
  %worker_id = load i64, ptr %field, align 8, !dbg !71
  ret i64 %worker_id, !dbg !71
}

define i64 @call_result_duration_ms(i64 %0) !dbg !72 {
entry:
  %r = alloca i64, align 8, !dbg !71
  store i64 %0, ptr %r, align 8, !dbg !71
  %r1 = load i64, ptr %r, align 8, !dbg !73, !tbaa !6
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !73
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !73
  %duration_ms = load i64, ptr %field, align 8, !dbg !73
  ret i64 %duration_ms, !dbg !73
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/security/process_ffi_accessors.vl", directory: ".")
!2 = distinct !DISubprogram(name: "worker_config_pool_size", linkageName: "worker_config_pool_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 4, column: 58, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "worker_config_timeout_secs", linkageName: "worker_config_timeout_secs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 5, column: 61, scope: !10)
!12 = distinct !DISubprogram(name: "worker_config_max_memory_bytes", linkageName: "worker_config_max_memory_bytes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 6, column: 65, scope: !12)
!14 = distinct !DISubprogram(name: "worker_config_max_cpu_secs", linkageName: "worker_config_max_cpu_secs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 7, column: 61, scope: !14)
!16 = distinct !DISubprogram(name: "worker_config_restart_on_crash", linkageName: "worker_config_restart_on_crash", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 8, column: 66, scope: !16)
!18 = distinct !DISubprogram(name: "worker_config_max_restarts", linkageName: "worker_config_max_restarts", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 9, column: 61, scope: !18)
!20 = distinct !DISubprogram(name: "worker_config_apply_seccomp", linkageName: "worker_config_apply_seccomp", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 10, column: 63, scope: !20)
!22 = distinct !DISubprogram(name: "worker_config_drop_privileges", linkageName: "worker_config_drop_privileges", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 11, column: 65, scope: !22)
!24 = distinct !DISubprogram(name: "worker_config_shmem_size_bytes", linkageName: "worker_config_shmem_size_bytes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 12, column: 65, scope: !24)
!26 = distinct !DISubprogram(name: "worker_process_worker_id", linkageName: "worker_process_worker_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = !DILocation(line: 13, column: 58, scope: !26)
!28 = distinct !DISubprogram(name: "worker_process_pid", linkageName: "worker_process_pid", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = !DILocation(line: 14, column: 52, scope: !28)
!30 = distinct !DISubprogram(name: "worker_process_restart_count", linkageName: "worker_process_restart_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!31 = !DILocation(line: 15, column: 62, scope: !30)
!32 = distinct !DISubprogram(name: "worker_process_call_count", linkageName: "worker_process_call_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = !DILocation(line: 16, column: 59, scope: !32)
!34 = distinct !DISubprogram(name: "worker_process_last_exit_code", linkageName: "worker_process_last_exit_code", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!35 = !DILocation(line: 17, column: 63, scope: !34)
!36 = distinct !DISubprogram(name: "worker_process_last_signal", linkageName: "worker_process_last_signal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = !DILocation(line: 18, column: 60, scope: !36)
!38 = distinct !DISubprogram(name: "ipc_buffer_buffer_id", linkageName: "ipc_buffer_buffer_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = !DILocation(line: 19, column: 52, scope: !38)
!40 = distinct !DISubprogram(name: "ipc_buffer_size_bytes", linkageName: "ipc_buffer_size_bytes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 20, column: 53, scope: !40)
!42 = distinct !DISubprogram(name: "ipc_buffer_is_allocated", linkageName: "ipc_buffer_is_allocated", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 21, column: 56, scope: !42)
!44 = distinct !DISubprogram(name: "ipc_buffer_read_offset", linkageName: "ipc_buffer_read_offset", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 22, column: 54, scope: !44)
!46 = distinct !DISubprogram(name: "ipc_buffer_write_offset", linkageName: "ipc_buffer_write_offset", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 23, column: 55, scope: !46)
!48 = distinct !DISubprogram(name: "marshal_descriptor_param_count", linkageName: "marshal_descriptor_param_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = !DILocation(line: 24, column: 71, scope: !48)
!50 = distinct !DISubprogram(name: "marshal_descriptor_result_size", linkageName: "marshal_descriptor_result_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = !DILocation(line: 25, column: 71, scope: !50)
!52 = distinct !DISubprogram(name: "marshal_descriptor_total_buffer_size", linkageName: "marshal_descriptor_total_buffer_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 26, column: 77, scope: !52)
!54 = distinct !DISubprogram(name: "marshal_descriptor_needs_pointer_fixup", linkageName: "marshal_descriptor_needs_pointer_fixup", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!55 = !DILocation(line: 27, column: 80, scope: !54)
!56 = distinct !DISubprogram(name: "process_ffi_descriptor_count", linkageName: "process_ffi_descriptor_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!57 = !DILocation(line: 28, column: 68, scope: !56)
!58 = distinct !DISubprogram(name: "process_ffi_buffer_count", linkageName: "process_ffi_buffer_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!59 = !DILocation(line: 29, column: 64, scope: !58)
!60 = distinct !DISubprogram(name: "process_ffi_worker_count", linkageName: "process_ffi_worker_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!61 = !DILocation(line: 30, column: 64, scope: !60)
!62 = distinct !DISubprogram(name: "process_ffi_crash_count", linkageName: "process_ffi_crash_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!63 = !DILocation(line: 31, column: 63, scope: !62)
!64 = distinct !DISubprogram(name: "process_ffi_timeout_count", linkageName: "process_ffi_timeout_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!65 = !DILocation(line: 32, column: 65, scope: !64)
!66 = distinct !DISubprogram(name: "process_ffi_total_calls", linkageName: "process_ffi_total_calls", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!67 = !DILocation(line: 33, column: 63, scope: !66)
!68 = distinct !DISubprogram(name: "call_result_success", linkageName: "call_result_success", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!69 = !DILocation(line: 34, column: 51, scope: !68)
!70 = distinct !DISubprogram(name: "call_result_worker_id", linkageName: "call_result_worker_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!71 = !DILocation(line: 35, column: 52, scope: !70)
!72 = distinct !DISubprogram(name: "call_result_duration_ms", linkageName: "call_result_duration_ms", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!73 = !DILocation(line: 36, column: 54, scope: !72)
