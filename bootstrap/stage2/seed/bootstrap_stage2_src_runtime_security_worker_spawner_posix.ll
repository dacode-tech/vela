; ModuleID = 'bootstrap/stage2/src/runtime/security/worker_spawner_posix.vl'
source_filename = "bootstrap/stage2/src/runtime/security/worker_spawner_posix.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@NEG_ONE_I32_AS_U64 = constant i64 4294967295
@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"__SELF__\00" }>
@.vstr.2 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"/proc/self/exe\00" }>
@.vstr.3 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"/proc/self/exe\00" }>

declare i64 @__vela_proc_fork()

declare i64 @__vela_proc_execve(ptr, i64, i64)

declare i64 @__vela_proc_waitpid(i64, i64)

declare i64 @__vela_proc_kill(i64, i64)

declare i64 @__vela_proc_no_new_privs()

declare i64 @__vela_proc_setrlimit(i64, i64, i64)

declare i64 @__vela_memfd_create(i64, i64)

declare i64 @__vela_ftruncate(i64, i64)

declare i64 @__vela_mmap_shared_rw(i64, i64)

declare i64 @__vela_munmap(i64, i64)

declare i64 @__vela_eventfd_create(i64, i64)

declare i64 @__vela_eventfd_signal(i64, i64)

declare i64 @__vela_eventfd_wait(i64)

declare i64 @__vela_close(i64)

declare i64 @__vela_dup2(i64, i64)

define i64 @posix_spawner_spawn(ptr %0, ptr %1) !dbg !2 {
entry:
  %cfg = alloca ptr, align 8
  store ptr %0, ptr %cfg, align 8
  %h = alloca ptr, align 8
  store ptr %1, ptr %h, align 8
  %h1 = load i64, ptr %h, align 8, !dbg !18
  %fset = call i64 @WorkerHandle.__field_set_slot0(i64 %h1, i64 0), !dbg !18
  %h2 = load i64, ptr %h, align 8, !dbg !19
  %fset3 = call i64 @WorkerHandle.__field_set_slot1(i64 %h2, i64 0), !dbg !19
  %h4 = load i64, ptr %h, align 8, !dbg !20
  %fset5 = call i64 @WorkerHandle.__field_set_slot2(i64 %h4, i64 0), !dbg !20
  %h6 = load i64, ptr %h, align 8, !dbg !21
  %fset7 = call i64 @WorkerHandle.__field_set_slot3(i64 %h6, i64 0), !dbg !21
  %h8 = load i64, ptr %h, align 8, !dbg !22
  %fset9 = call i64 @WorkerHandle.__field_set_slot4(i64 %h8, i64 0), !dbg !22
  %cfg10 = load i64, ptr %cfg, align 8, !dbg !22
  %xm.ptr = inttoptr i64 %cfg10 to ptr, !dbg !22
  %fget = call i64 @SpawnerCfg.__field_get_binary_path(ptr %xm.ptr), !dbg !22
  %streq = call i64 @str_eq(i64 %fget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !22
  %cond = trunc i64 %streq to i1, !dbg !22
  br i1 %cond, label %then, label %else, !dbg !22

then:                                             ; preds = %entry
  %etag = call i64 @SpawnError.ExecFailed(), !dbg !23
  %call = call i64 @spawn_error_code(i64 %etag), !dbg !23
  %neg = sub i64 0, %call, !dbg !23
  ret i64 %neg, !dbg !23

else:                                             ; preds = %entry
  br label %merge, !dbg !23

merge:                                            ; preds = %else
  %cfg11 = load i64, ptr %cfg, align 8, !dbg !24
  %xm.ptr12 = inttoptr i64 %cfg11 to ptr, !dbg !24
  %fget13 = call i64 @SpawnerCfg.__field_get_shmem_size_bytes(ptr %xm.ptr12), !dbg !24
  %size_bytes = alloca i64, align 8, !dbg !24
  store i64 %fget13, ptr %size_bytes, align 8, !dbg !24
    #dbg_declare(ptr %size_bytes, !6, !DIExpression(), !25)
  %call14 = call i64 @__vela_memfd_create(i64 0, i64 0), !dbg !26
  %fd_raw = alloca i64, align 8, !dbg !26
  store i64 %call14, ptr %fd_raw, align 8, !dbg !26
    #dbg_declare(ptr %fd_raw, !8, !DIExpression(), !27)
  %lt = icmp slt i64 %call14, 0, !dbg !26
  %lt.i64 = zext i1 %lt to i64, !dbg !26
  %cond15 = trunc i64 %lt.i64 to i1, !dbg !26
  br i1 %cond15, label %then16, label %else17, !dbg !26

then16:                                           ; preds = %merge
  %etag19 = call i64 @SpawnError.ShmemFailed(), !dbg !28
  %call20 = call i64 @spawn_error_code(i64 %etag19), !dbg !28
  %neg21 = sub i64 0, %call20, !dbg !28
  ret i64 %neg21, !dbg !28

else17:                                           ; preds = %merge
  br label %merge18, !dbg !28

merge18:                                          ; preds = %else17
  %shmem_fd = alloca i64, align 8, !dbg !29
  store i64 %call14, ptr %shmem_fd, align 8, !dbg !29
    #dbg_declare(ptr %shmem_fd, !9, !DIExpression(), !30)
  %eq = icmp eq i64 %call14, 4294967295, !dbg !29
  %eq.i64 = zext i1 %eq to i64, !dbg !29
  %cond22 = trunc i64 %eq.i64 to i1, !dbg !29
  br i1 %cond22, label %then23, label %else24, !dbg !29

then23:                                           ; preds = %merge18
  %etag26 = call i64 @SpawnError.ShmemFailed(), !dbg !31
  %call27 = call i64 @spawn_error_code(i64 %etag26), !dbg !31
  %neg28 = sub i64 0, %call27, !dbg !31
  ret i64 %neg28, !dbg !31

else24:                                           ; preds = %merge18
  br label %merge25, !dbg !31

merge25:                                          ; preds = %else24
  %call29 = call i64 @__vela_ftruncate(i64 %call14, i64 %fget13), !dbg !32
  %ft = alloca i64, align 8, !dbg !32
  store i64 %call29, ptr %ft, align 8, !dbg !32
    #dbg_declare(ptr %ft, !10, !DIExpression(), !33)
  %lt30 = icmp slt i64 %call29, 0, !dbg !32
  %lt.i6431 = zext i1 %lt30 to i64, !dbg !32
  %cond32 = trunc i64 %lt.i6431 to i1, !dbg !32
  br i1 %cond32, label %then33, label %else34, !dbg !32

then33:                                           ; preds = %merge25
  %call36 = call i64 @__vela_close(i64 %call14), !dbg !32
  %etag37 = call i64 @SpawnError.ShmemFailed(), !dbg !34
  %call38 = call i64 @spawn_error_code(i64 %etag37), !dbg !34
  %neg39 = sub i64 0, %call38, !dbg !34
  ret i64 %neg39, !dbg !34

else34:                                           ; preds = %merge25
  br label %merge35, !dbg !34

merge35:                                          ; preds = %else34
  %call40 = call i64 @__vela_mmap_shared_rw(i64 %call14, i64 %fget13), !dbg !35
  %addr = alloca i64, align 8, !dbg !35
  store i64 %call40, ptr %addr, align 8, !dbg !35
    #dbg_declare(ptr %addr, !11, !DIExpression(), !36)
  %eq41 = icmp eq i64 %call40, 0, !dbg !35
  %eq.i6442 = zext i1 %eq41 to i64, !dbg !35
  %cond43 = trunc i64 %eq.i6442 to i1, !dbg !35
  br i1 %cond43, label %then44, label %else45, !dbg !35

then44:                                           ; preds = %merge35
  %call47 = call i64 @__vela_close(i64 %call14), !dbg !35
  %etag48 = call i64 @SpawnError.ShmemFailed(), !dbg !37
  %call49 = call i64 @spawn_error_code(i64 %etag48), !dbg !37
  %neg50 = sub i64 0, %call49, !dbg !37
  ret i64 %neg50, !dbg !37

else45:                                           ; preds = %merge35
  br label %merge46, !dbg !37

merge46:                                          ; preds = %else45
  %call51 = call i64 @__vela_eventfd_create(i64 0, i64 0), !dbg !38
  %p2w_raw = alloca i64, align 8, !dbg !38
  store i64 %call51, ptr %p2w_raw, align 8, !dbg !38
    #dbg_declare(ptr %p2w_raw, !12, !DIExpression(), !39)
  %lt52 = icmp slt i64 %call51, 0, !dbg !38
  %lt.i6453 = zext i1 %lt52 to i64, !dbg !38
  %cond54 = trunc i64 %lt.i6453 to i1, !dbg !38
  br i1 %cond54, label %then55, label %else56, !dbg !38

then55:                                           ; preds = %merge46
  %call58 = call i64 @__vela_munmap(i64 %call40, i64 %fget13), !dbg !38
  %call59 = call i64 @__vela_close(i64 %call14), !dbg !38
  %etag60 = call i64 @SpawnError.EventfdFailed(), !dbg !40
  %call61 = call i64 @spawn_error_code(i64 %etag60), !dbg !40
  %neg62 = sub i64 0, %call61, !dbg !40
  ret i64 %neg62, !dbg !40

else56:                                           ; preds = %merge46
  br label %merge57, !dbg !40

merge57:                                          ; preds = %else56
  %parent_to_worker = alloca i64, align 8, !dbg !41
  store i64 %call51, ptr %parent_to_worker, align 8, !dbg !41
    #dbg_declare(ptr %parent_to_worker, !13, !DIExpression(), !42)
  %eq63 = icmp eq i64 %call51, 4294967295, !dbg !41
  %eq.i6464 = zext i1 %eq63 to i64, !dbg !41
  %cond65 = trunc i64 %eq.i6464 to i1, !dbg !41
  br i1 %cond65, label %then66, label %else67, !dbg !41

then66:                                           ; preds = %merge57
  %call69 = call i64 @__vela_munmap(i64 %call40, i64 %fget13), !dbg !41
  %call70 = call i64 @__vela_close(i64 %call14), !dbg !41
  %etag71 = call i64 @SpawnError.EventfdFailed(), !dbg !43
  %call72 = call i64 @spawn_error_code(i64 %etag71), !dbg !43
  %neg73 = sub i64 0, %call72, !dbg !43
  ret i64 %neg73, !dbg !43

else67:                                           ; preds = %merge57
  br label %merge68, !dbg !43

merge68:                                          ; preds = %else67
  %call74 = call i64 @__vela_eventfd_create(i64 0, i64 0), !dbg !44
  %w2p_raw = alloca i64, align 8, !dbg !44
  store i64 %call74, ptr %w2p_raw, align 8, !dbg !44
    #dbg_declare(ptr %w2p_raw, !14, !DIExpression(), !45)
  %lt75 = icmp slt i64 %call74, 0, !dbg !44
  %lt.i6476 = zext i1 %lt75 to i64, !dbg !44
  %cond77 = trunc i64 %lt.i6476 to i1, !dbg !44
  br i1 %cond77, label %then78, label %else79, !dbg !44

then78:                                           ; preds = %merge68
  %call81 = call i64 @__vela_close(i64 %call51), !dbg !44
  %call82 = call i64 @__vela_munmap(i64 %call40, i64 %fget13), !dbg !44
  %call83 = call i64 @__vela_close(i64 %call14), !dbg !44
  %etag84 = call i64 @SpawnError.EventfdFailed(), !dbg !46
  %call85 = call i64 @spawn_error_code(i64 %etag84), !dbg !46
  %neg86 = sub i64 0, %call85, !dbg !46
  ret i64 %neg86, !dbg !46

else79:                                           ; preds = %merge68
  br label %merge80, !dbg !46

merge80:                                          ; preds = %else79
  %worker_to_parent = alloca i64, align 8, !dbg !47
  store i64 %call74, ptr %worker_to_parent, align 8, !dbg !47
    #dbg_declare(ptr %worker_to_parent, !15, !DIExpression(), !48)
  %eq87 = icmp eq i64 %call74, 4294967295, !dbg !47
  %eq.i6488 = zext i1 %eq87 to i64, !dbg !47
  %cond89 = trunc i64 %eq.i6488 to i1, !dbg !47
  br i1 %cond89, label %then90, label %else91, !dbg !47

then90:                                           ; preds = %merge80
  %call93 = call i64 @__vela_close(i64 %call51), !dbg !47
  %call94 = call i64 @__vela_munmap(i64 %call40, i64 %fget13), !dbg !47
  %call95 = call i64 @__vela_close(i64 %call14), !dbg !47
  %etag96 = call i64 @SpawnError.EventfdFailed(), !dbg !49
  %call97 = call i64 @spawn_error_code(i64 %etag96), !dbg !49
  %neg98 = sub i64 0, %call97, !dbg !49
  ret i64 %neg98, !dbg !49

else91:                                           ; preds = %merge80
  br label %merge92, !dbg !49

merge92:                                          ; preds = %else91
  %call99 = call i64 @__vela_proc_fork(), !dbg !50
  %pid_raw = alloca i64, align 8, !dbg !50
  store i64 %call99, ptr %pid_raw, align 8, !dbg !50
    #dbg_declare(ptr %pid_raw, !16, !DIExpression(), !51)
  %lt100 = icmp slt i64 %call99, 0, !dbg !50
  %lt.i64101 = zext i1 %lt100 to i64, !dbg !50
  %cond102 = trunc i64 %lt.i64101 to i1, !dbg !50
  br i1 %cond102, label %then103, label %else104, !dbg !50

then103:                                          ; preds = %merge92
  %call106 = call i64 @__vela_close(i64 %call74), !dbg !50
  %call107 = call i64 @__vela_close(i64 %call51), !dbg !50
  %call108 = call i64 @__vela_munmap(i64 %call40, i64 %fget13), !dbg !50
  %call109 = call i64 @__vela_close(i64 %call14), !dbg !50
  %etag110 = call i64 @SpawnError.ForkFailed(), !dbg !52
  %call111 = call i64 @spawn_error_code(i64 %etag110), !dbg !52
  %neg112 = sub i64 0, %call111, !dbg !52
  ret i64 %neg112, !dbg !52

else104:                                          ; preds = %merge92
  br label %merge105, !dbg !52

merge105:                                         ; preds = %else104
  %pid_check = alloca i64, align 8, !dbg !53
  store i64 %call99, ptr %pid_check, align 8, !dbg !53
    #dbg_declare(ptr %pid_check, !17, !DIExpression(), !54)
  %eq113 = icmp eq i64 %call99, 4294967295, !dbg !53
  %eq.i64114 = zext i1 %eq113 to i64, !dbg !53
  %cond115 = trunc i64 %eq.i64114 to i1, !dbg !53
  br i1 %cond115, label %then116, label %else117, !dbg !53

then116:                                          ; preds = %merge105
  %call119 = call i64 @__vela_close(i64 %call74), !dbg !53
  %call120 = call i64 @__vela_close(i64 %call51), !dbg !53
  %call121 = call i64 @__vela_munmap(i64 %call40, i64 %fget13), !dbg !53
  %call122 = call i64 @__vela_close(i64 %call14), !dbg !53
  %etag123 = call i64 @SpawnError.ForkFailed(), !dbg !55
  %call124 = call i64 @spawn_error_code(i64 %etag123), !dbg !55
  %neg125 = sub i64 0, %call124, !dbg !55
  ret i64 %neg125, !dbg !55

else117:                                          ; preds = %merge105
  br label %merge118, !dbg !55

merge118:                                         ; preds = %else117
  %eq126 = icmp eq i64 %call99, 0, !dbg !55
  %eq.i64127 = zext i1 %eq126 to i64, !dbg !55
  %cond128 = trunc i64 %eq.i64127 to i1, !dbg !55
  br i1 %cond128, label %then129, label %else130, !dbg !55

then129:                                          ; preds = %merge118
  %cfg132 = load i64, ptr %cfg, align 8, !dbg !55
  %a.ptr = inttoptr i64 %cfg132 to ptr, !dbg !55
  call void @posix_spawn_child_setup(ptr %a.ptr, i64 %call14, i64 %call51, i64 %call74), !dbg !55
  %etag133 = call i64 @SpawnError.ExecFailed(), !dbg !56
  %call134 = call i64 @spawn_error_code(i64 %etag133), !dbg !56
  %neg135 = sub i64 0, %call134, !dbg !56
  ret i64 %neg135, !dbg !56

else130:                                          ; preds = %merge118
  br label %merge131, !dbg !56

merge131:                                         ; preds = %else130
  %h136 = load i64, ptr %h, align 8, !dbg !57
  %fset137 = call i64 @WorkerHandle.__field_set_slot0(i64 %h136, i64 %call99), !dbg !57
  %h138 = load i64, ptr %h, align 8, !dbg !58
  %fset139 = call i64 @WorkerHandle.__field_set_slot1(i64 %h138, i64 %call14), !dbg !58
  %h140 = load i64, ptr %h, align 8, !dbg !59
  %fset141 = call i64 @WorkerHandle.__field_set_slot2(i64 %h140, i64 %call40), !dbg !59
  %h142 = load i64, ptr %h, align 8, !dbg !60
  %fset143 = call i64 @WorkerHandle.__field_set_slot3(i64 %h142, i64 %call51), !dbg !60
  %h144 = load i64, ptr %h, align 8, !dbg !61
  %fset145 = call i64 @WorkerHandle.__field_set_slot4(i64 %h144, i64 %call74), !dbg !61
  ret i64 0, !dbg !62
}

declare i64 @WorkerHandle.__field_set_slot0(i64, i64)

declare i64 @WorkerHandle.__field_set_slot1(i64, i64)

declare i64 @WorkerHandle.__field_set_slot2(i64, i64)

declare i64 @WorkerHandle.__field_set_slot3(i64, i64)

declare i64 @WorkerHandle.__field_set_slot4(i64, i64)

declare i64 @SpawnerCfg.__field_get_binary_path(i64)

declare i64 @str_eq(ptr, ptr)

declare i64 @spawn_error_code(i64)

declare i64 @SpawnError.ExecFailed()

declare i64 @SpawnerCfg.__field_get_shmem_size_bytes(i64)

declare i64 @SpawnError.ShmemFailed()

declare i64 @SpawnError.EventfdFailed()

declare i64 @SpawnError.ForkFailed()

define internal void @posix_spawn_child_setup(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !63 {
entry:
  %cfg = alloca ptr, align 8, !dbg !62
  store ptr %0, ptr %cfg, align 8, !dbg !62
  %shmem_fd = alloca i64, align 8, !dbg !62
  store i64 %1, ptr %shmem_fd, align 8, !dbg !62
  %parent_to_worker = alloca i64, align 8, !dbg !62
  store i64 %2, ptr %parent_to_worker, align 8, !dbg !62
  %worker_to_parent = alloca i64, align 8, !dbg !62
  store i64 %3, ptr %worker_to_parent, align 8, !dbg !62
  %cfg1 = load i64, ptr %cfg, align 8, !dbg !68
  %xm.ptr = inttoptr i64 %cfg1 to ptr, !dbg !68
  %fget = call i64 @SpawnerCfg.__field_get_max_memory_bytes(ptr %xm.ptr), !dbg !68
  %max_mem = alloca i64, align 8, !dbg !68
  store i64 %fget, ptr %max_mem, align 8, !dbg !68
    #dbg_declare(ptr %max_mem, !65, !DIExpression(), !69)
  %cfg2 = load i64, ptr %cfg, align 8, !dbg !70
  %xm.ptr3 = inttoptr i64 %cfg2 to ptr, !dbg !70
  %fget4 = call i64 @SpawnerCfg.__field_get_max_cpu_secs(ptr %xm.ptr3), !dbg !70
  %max_cpu = alloca i64, align 8, !dbg !70
  store i64 %fget4, ptr %max_cpu, align 8, !dbg !70
    #dbg_declare(ptr %max_cpu, !66, !DIExpression(), !71)
  %call = call i64 @__vela_proc_setrlimit(i64 9, i64 %fget, i64 %fget), !dbg !70
  %call5 = call i64 @__vela_proc_setrlimit(i64 0, i64 %fget4, i64 %fget4), !dbg !70
  %cfg6 = load i64, ptr %cfg, align 8, !dbg !70
  %xm.ptr7 = inttoptr i64 %cfg6 to ptr, !dbg !70
  %fget8 = call i64 @SpawnerCfg.__field_get_drop_privileges(ptr %xm.ptr7), !dbg !70
  %cond = trunc i64 %fget8 to i1, !dbg !70
  br i1 %cond, label %then, label %else, !dbg !70

then:                                             ; preds = %entry
  %call9 = call i64 @__vela_proc_no_new_privs(), !dbg !70
  br label %merge, !dbg !70

else:                                             ; preds = %entry
  br label %merge, !dbg !70

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call9, %then ], [ 0, %else ], !dbg !70
  %shmem_fd10 = load i64, ptr %shmem_fd, align 8, !dbg !70
  %call11 = call i64 @__vela_dup2(i64 %shmem_fd10, i64 3), !dbg !70
  %parent_to_worker12 = load i64, ptr %parent_to_worker, align 8, !dbg !70
  %call13 = call i64 @__vela_dup2(i64 %parent_to_worker12, i64 4), !dbg !70
  %worker_to_parent14 = load i64, ptr %worker_to_parent, align 8, !dbg !70
  %call15 = call i64 @__vela_dup2(i64 %worker_to_parent14, i64 5), !dbg !70
  %cfg16 = load i64, ptr %cfg, align 8, !dbg !70
  %xm.ptr17 = inttoptr i64 %cfg16 to ptr, !dbg !70
  %fget18 = call i64 @SpawnerCfg.__field_get_binary_path(ptr %xm.ptr17), !dbg !70
  %streq = call i64 @str_eq(i64 %fget18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !70
  %cond19 = trunc i64 %streq to i1, !dbg !70
  br i1 %cond19, label %then20, label %else21, !dbg !70

then20:                                           ; preds = %merge
  %cfg23 = load i64, ptr %cfg, align 8, !dbg !72
  %xm.ptr24 = inttoptr i64 %cfg23 to ptr, !dbg !72
  %fget25 = call i64 @SpawnerCfg.__field_get_module_id(ptr %xm.ptr24), !dbg !72
  %call26 = call i64 @__vela_pf_build_worker_argv(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), i64 %fget25), !dbg !72
  %argv = alloca i64, align 8, !dbg !72
  store i64 %call26, ptr %argv, align 8, !dbg !72
    #dbg_declare(ptr %argv, !67, !DIExpression(), !73)
  %call27 = call i64 @__vela_proc_execve(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), i64 %call26, i64 0), !dbg !72
  br label %merge22, !dbg !72

else21:                                           ; preds = %merge
  %cfg28 = load i64, ptr %cfg, align 8, !dbg !72
  %xm.ptr29 = inttoptr i64 %cfg28 to ptr, !dbg !72
  %fget30 = call i64 @SpawnerCfg.__field_get_binary_path(ptr %xm.ptr29), !dbg !72
  %a.ptr = inttoptr i64 %fget30 to ptr, !dbg !72
  %call31 = call i64 @__vela_proc_execve(ptr %a.ptr, i64 0, i64 0), !dbg !72
  br label %merge22, !dbg !72

merge22:                                          ; preds = %else21, %then20
  %ifval32 = phi i64 [ %call27, %then20 ], [ %call31, %else21 ], !dbg !72
  br label %while.cond, !dbg !74

while.cond:                                       ; preds = %while.body, %merge22
  br i1 true, label %while.body, label %while.end, !dbg !74

while.body:                                       ; preds = %while.cond
  br label %while.cond, !dbg !74

while.end:                                        ; preds = %while.cond
  ret void, !dbg !74
}

declare i64 @SpawnerCfg.__field_get_max_memory_bytes(i64)

declare i64 @SpawnerCfg.__field_get_max_cpu_secs(i64)

declare i64 @SpawnerCfg.__field_get_drop_privileges(i64)

declare i64 @__vela_pf_build_worker_argv(ptr, i64)

declare i64 @SpawnerCfg.__field_get_module_id(i64)

define internal void @posix_release_handle_resources(ptr %0, i64 %1) !dbg !75 {
entry:
  %h = alloca ptr, align 8, !dbg !74
  store ptr %0, ptr %h, align 8, !dbg !74
  %shmem_size = alloca i64, align 8, !dbg !74
  store i64 %1, ptr %shmem_size, align 8, !dbg !74
  %h1 = load i64, ptr %h, align 8, !dbg !81
  %xm.ptr = inttoptr i64 %h1 to ptr, !dbg !81
  %fget = call i64 @WorkerHandle.__field_get_slot2(ptr %xm.ptr), !dbg !81
  %shmem_addr = alloca i64, align 8, !dbg !81
  store i64 %fget, ptr %shmem_addr, align 8, !dbg !81
    #dbg_declare(ptr %shmem_addr, !77, !DIExpression(), !82)
  %h2 = load i64, ptr %h, align 8, !dbg !83
  %xm.ptr3 = inttoptr i64 %h2 to ptr, !dbg !83
  %fget4 = call i64 @WorkerHandle.__field_get_slot1(ptr %xm.ptr3), !dbg !83
  %shmem_fd = alloca i64, align 8, !dbg !83
  store i64 %fget4, ptr %shmem_fd, align 8, !dbg !83
    #dbg_declare(ptr %shmem_fd, !78, !DIExpression(), !84)
  %h5 = load i64, ptr %h, align 8, !dbg !85
  %xm.ptr6 = inttoptr i64 %h5 to ptr, !dbg !85
  %fget7 = call i64 @WorkerHandle.__field_get_slot3(ptr %xm.ptr6), !dbg !85
  %p2w = alloca i64, align 8, !dbg !85
  store i64 %fget7, ptr %p2w, align 8, !dbg !85
    #dbg_declare(ptr %p2w, !79, !DIExpression(), !86)
  %h8 = load i64, ptr %h, align 8, !dbg !87
  %xm.ptr9 = inttoptr i64 %h8 to ptr, !dbg !87
  %fget10 = call i64 @WorkerHandle.__field_get_slot4(ptr %xm.ptr9), !dbg !87
  %w2p = alloca i64, align 8, !dbg !87
  store i64 %fget10, ptr %w2p, align 8, !dbg !87
    #dbg_declare(ptr %w2p, !80, !DIExpression(), !88)
  %gt = icmp sgt i64 %fget, 0, !dbg !87
  %gt.i64 = zext i1 %gt to i64, !dbg !87
  %cond = trunc i64 %gt.i64 to i1, !dbg !87
  br i1 %cond, label %then, label %else, !dbg !87

then:                                             ; preds = %entry
  %shmem_size11 = load i64, ptr %shmem_size, align 8, !dbg !87
  %call = call i64 @__vela_munmap(i64 %fget, i64 %shmem_size11), !dbg !87
  br label %merge, !dbg !87

else:                                             ; preds = %entry
  br label %merge, !dbg !87

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ 0, %else ], !dbg !87
  %h12 = load i64, ptr %h, align 8, !dbg !89
  %fset = call i64 @WorkerHandle.__field_set_slot2(i64 %h12, i64 0), !dbg !89
  %gt13 = icmp sgt i64 %fget4, 0, !dbg !89
  %gt.i6414 = zext i1 %gt13 to i64, !dbg !89
  %cond15 = trunc i64 %gt.i6414 to i1, !dbg !89
  br i1 %cond15, label %then16, label %else17, !dbg !89

then16:                                           ; preds = %merge
  %call19 = call i64 @__vela_close(i64 %fget4), !dbg !89
  br label %merge18, !dbg !89

else17:                                           ; preds = %merge
  br label %merge18, !dbg !89

merge18:                                          ; preds = %else17, %then16
  %ifval20 = phi i64 [ %call19, %then16 ], [ 0, %else17 ], !dbg !89
  %h21 = load i64, ptr %h, align 8, !dbg !90
  %fset22 = call i64 @WorkerHandle.__field_set_slot1(i64 %h21, i64 0), !dbg !90
  %gt23 = icmp sgt i64 %fget7, 0, !dbg !90
  %gt.i6424 = zext i1 %gt23 to i64, !dbg !90
  %cond25 = trunc i64 %gt.i6424 to i1, !dbg !90
  br i1 %cond25, label %then26, label %else27, !dbg !90

then26:                                           ; preds = %merge18
  %call29 = call i64 @__vela_close(i64 %fget7), !dbg !90
  br label %merge28, !dbg !90

else27:                                           ; preds = %merge18
  br label %merge28, !dbg !90

merge28:                                          ; preds = %else27, %then26
  %ifval30 = phi i64 [ %call29, %then26 ], [ 0, %else27 ], !dbg !90
  %h31 = load i64, ptr %h, align 8, !dbg !91
  %fset32 = call i64 @WorkerHandle.__field_set_slot3(i64 %h31, i64 0), !dbg !91
  %gt33 = icmp sgt i64 %fget10, 0, !dbg !91
  %gt.i6434 = zext i1 %gt33 to i64, !dbg !91
  %cond35 = trunc i64 %gt.i6434 to i1, !dbg !91
  br i1 %cond35, label %then36, label %else37, !dbg !91

then36:                                           ; preds = %merge28
  %call39 = call i64 @__vela_close(i64 %fget10), !dbg !91
  br label %merge38, !dbg !91

else37:                                           ; preds = %merge28
  br label %merge38, !dbg !91

merge38:                                          ; preds = %else37, %then36
  %ifval40 = phi i64 [ %call39, %then36 ], [ 0, %else37 ], !dbg !91
  %h41 = load i64, ptr %h, align 8, !dbg !92
  %fset42 = call i64 @WorkerHandle.__field_set_slot4(i64 %h41, i64 0), !dbg !92
  ret void, !dbg !92
}

declare i64 @WorkerHandle.__field_get_slot2(i64)

declare i64 @WorkerHandle.__field_get_slot1(i64)

declare i64 @WorkerHandle.__field_get_slot3(i64)

declare i64 @WorkerHandle.__field_get_slot4(i64)

define i1 @posix_spawner_kill(ptr %0, i64 %1) !dbg !93 {
entry:
  %h = alloca ptr, align 8, !dbg !92
  store ptr %0, ptr %h, align 8, !dbg !92
  %shmem_size = alloca i64, align 8, !dbg !92
  store i64 %1, ptr %shmem_size, align 8, !dbg !92
  %h1 = load i64, ptr %h, align 8, !dbg !96
  %xm.ptr = inttoptr i64 %h1 to ptr, !dbg !96
  %fget = call i64 @WorkerHandle.__field_get_slot0(ptr %xm.ptr), !dbg !96
  %pid = alloca i64, align 8, !dbg !96
  store i64 %fget, ptr %pid, align 8, !dbg !96
    #dbg_declare(ptr %pid, !95, !DIExpression(), !97)
  %gt = icmp sgt i64 %fget, 0, !dbg !96
  %gt.i64 = zext i1 %gt to i64, !dbg !96
  %cond = trunc i64 %gt.i64 to i1, !dbg !96
  br i1 %cond, label %then, label %else, !dbg !96

then:                                             ; preds = %entry
  %call = call i64 @__vela_proc_kill(i64 %fget, i64 15), !dbg !96
  %call2 = call i64 @__vela_proc_waitpid(i64 %fget, i64 0), !dbg !96
  br label %merge, !dbg !96

else:                                             ; preds = %entry
  br label %merge, !dbg !96

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call2, %then ], [ 0, %else ], !dbg !96
  %h3 = load i64, ptr %h, align 8, !dbg !96
  %shmem_size4 = load i64, ptr %shmem_size, align 8, !dbg !96
  %a.ptr = inttoptr i64 %h3 to ptr, !dbg !96
  call void @posix_release_handle_resources(ptr %a.ptr, i64 %shmem_size4), !dbg !96
  %h5 = load i64, ptr %h, align 8, !dbg !98
  %fset = call i64 @WorkerHandle.__field_set_slot0(i64 %h5, i64 0), !dbg !98
  ret i1 true, !dbg !99
}

declare i64 @WorkerHandle.__field_get_slot0(i64)

define i1 @posix_spawner_release_resources(ptr %0, i64 %1) !dbg !100 {
entry:
  %h = alloca ptr, align 8, !dbg !99
  store ptr %0, ptr %h, align 8, !dbg !99
  %shmem_size = alloca i64, align 8, !dbg !99
  store i64 %1, ptr %shmem_size, align 8, !dbg !99
  %h1 = load i64, ptr %h, align 8, !dbg !99
  %shmem_size2 = load i64, ptr %shmem_size, align 8, !dbg !99
  %a.ptr = inttoptr i64 %h1 to ptr, !dbg !99
  call void @posix_release_handle_resources(ptr %a.ptr, i64 %shmem_size2), !dbg !99
  %h3 = load i64, ptr %h, align 8, !dbg !101
  %fset = call i64 @WorkerHandle.__field_set_slot0(i64 %h3, i64 0), !dbg !101
  ret i1 true, !dbg !102
}

define i1 @posix_spawner_signal_worker(ptr %0, i64 %1) !dbg !103 {
entry:
  %h = alloca ptr, align 8, !dbg !102
  store ptr %0, ptr %h, align 8, !dbg !102
  %val = alloca i64, align 8, !dbg !102
  store i64 %1, ptr %val, align 8, !dbg !102
  %h1 = load i64, ptr %h, align 8, !dbg !107
  %xm.ptr = inttoptr i64 %h1 to ptr, !dbg !107
  %fget = call i64 @WorkerHandle.__field_get_slot3(ptr %xm.ptr), !dbg !107
  %fd = alloca i64, align 8, !dbg !107
  store i64 %fget, ptr %fd, align 8, !dbg !107
    #dbg_declare(ptr %fd, !105, !DIExpression(), !108)
  %eq = icmp eq i64 %fget, 0, !dbg !107
  %eq.i64 = zext i1 %eq to i64, !dbg !107
  %cond = trunc i64 %eq.i64 to i1, !dbg !107
  br i1 %cond, label %then, label %else, !dbg !107

then:                                             ; preds = %entry
  ret i1 false, !dbg !109

else:                                             ; preds = %entry
  br label %merge, !dbg !109

merge:                                            ; preds = %else
  %val2 = load i64, ptr %val, align 8, !dbg !110
  %call = call i64 @__vela_eventfd_signal(i64 %fget, i64 %val2), !dbg !110
  %r = alloca i64, align 8, !dbg !110
  store i64 %call, ptr %r, align 8, !dbg !110
    #dbg_declare(ptr %r, !106, !DIExpression(), !111)
  %lt = icmp slt i64 %call, 0, !dbg !110
  %lt.i64 = zext i1 %lt to i64, !dbg !110
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !110
  br i1 %cond3, label %then4, label %else5, !dbg !110

then4:                                            ; preds = %merge
  ret i1 false, !dbg !112

else5:                                            ; preds = %merge
  br label %merge6, !dbg !112

merge6:                                           ; preds = %else5
  ret i1 true, !dbg !113
}

define i64 @posix_spawner_wait_for_worker(ptr %0) !dbg !114 {
entry:
  %h = alloca ptr, align 8, !dbg !113
  store ptr %0, ptr %h, align 8, !dbg !113
  %h1 = load i64, ptr %h, align 8, !dbg !117
  %xm.ptr = inttoptr i64 %h1 to ptr, !dbg !117
  %fget = call i64 @WorkerHandle.__field_get_slot4(ptr %xm.ptr), !dbg !117
  %fd = alloca i64, align 8, !dbg !117
  store i64 %fget, ptr %fd, align 8, !dbg !117
    #dbg_declare(ptr %fd, !116, !DIExpression(), !118)
  %eq = icmp eq i64 %fget, 0, !dbg !117
  %eq.i64 = zext i1 %eq to i64, !dbg !117
  %cond = trunc i64 %eq.i64 to i1, !dbg !117
  br i1 %cond, label %then, label %else, !dbg !117

then:                                             ; preds = %entry
  ret i64 -1, !dbg !119

else:                                             ; preds = %entry
  br label %merge, !dbg !119

merge:                                            ; preds = %else
  %call = call i64 @__vela_eventfd_wait(i64 %fget), !dbg !120
  ret i64 %call, !dbg !120
}

define i1 @posix_spawner_signal_parent(ptr %0, i64 %1) !dbg !121 {
entry:
  %h = alloca ptr, align 8, !dbg !120
  store ptr %0, ptr %h, align 8, !dbg !120
  %val = alloca i64, align 8, !dbg !120
  store i64 %1, ptr %val, align 8, !dbg !120
  %h1 = load i64, ptr %h, align 8, !dbg !125
  %xm.ptr = inttoptr i64 %h1 to ptr, !dbg !125
  %fget = call i64 @WorkerHandle.__field_get_slot4(ptr %xm.ptr), !dbg !125
  %fd = alloca i64, align 8, !dbg !125
  store i64 %fget, ptr %fd, align 8, !dbg !125
    #dbg_declare(ptr %fd, !123, !DIExpression(), !126)
  %eq = icmp eq i64 %fget, 0, !dbg !125
  %eq.i64 = zext i1 %eq to i64, !dbg !125
  %cond = trunc i64 %eq.i64 to i1, !dbg !125
  br i1 %cond, label %then, label %else, !dbg !125

then:                                             ; preds = %entry
  ret i1 false, !dbg !127

else:                                             ; preds = %entry
  br label %merge, !dbg !127

merge:                                            ; preds = %else
  %val2 = load i64, ptr %val, align 8, !dbg !128
  %call = call i64 @__vela_eventfd_signal(i64 %fget, i64 %val2), !dbg !128
  %r = alloca i64, align 8, !dbg !128
  store i64 %call, ptr %r, align 8, !dbg !128
    #dbg_declare(ptr %r, !124, !DIExpression(), !129)
  %lt = icmp slt i64 %call, 0, !dbg !128
  %lt.i64 = zext i1 %lt to i64, !dbg !128
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !128
  br i1 %cond3, label %then4, label %else5, !dbg !128

then4:                                            ; preds = %merge
  ret i1 false, !dbg !130

else5:                                            ; preds = %merge
  br label %merge6, !dbg !130

merge6:                                           ; preds = %else5
  ret i1 true, !dbg !131
}

define i64 @posix_spawner_wait_for_parent(ptr %0) !dbg !132 {
entry:
  %h = alloca ptr, align 8, !dbg !131
  store ptr %0, ptr %h, align 8, !dbg !131
  %h1 = load i64, ptr %h, align 8, !dbg !135
  %xm.ptr = inttoptr i64 %h1 to ptr, !dbg !135
  %fget = call i64 @WorkerHandle.__field_get_slot3(ptr %xm.ptr), !dbg !135
  %fd = alloca i64, align 8, !dbg !135
  store i64 %fget, ptr %fd, align 8, !dbg !135
    #dbg_declare(ptr %fd, !134, !DIExpression(), !136)
  %eq = icmp eq i64 %fget, 0, !dbg !135
  %eq.i64 = zext i1 %eq to i64, !dbg !135
  %cond = trunc i64 %eq.i64 to i1, !dbg !135
  br i1 %cond, label %then, label %else, !dbg !135

then:                                             ; preds = %entry
  ret i64 -1, !dbg !137

else:                                             ; preds = %entry
  br label %merge, !dbg !137

merge:                                            ; preds = %else
  %call = call i64 @__vela_eventfd_wait(i64 %fget), !dbg !138
  ret i64 %call, !dbg !138
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/security/worker_spawner_posix.vl", directory: ".")
!2 = distinct !DISubprogram(name: "posix_spawner_spawn", linkageName: "posix_spawner_spawn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15, !16, !17}
!6 = !DILocalVariable(name: "size_bytes", scope: !2, file: !1, line: 66, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "fd_raw", scope: !2, file: !1, line: 69, type: !7)
!9 = !DILocalVariable(name: "shmem_fd", scope: !2, file: !1, line: 71, type: !7)
!10 = !DILocalVariable(name: "ft", scope: !2, file: !1, line: 75, type: !7)
!11 = !DILocalVariable(name: "addr", scope: !2, file: !1, line: 82, type: !7)
!12 = !DILocalVariable(name: "p2w_raw", scope: !2, file: !1, line: 89, type: !7)
!13 = !DILocalVariable(name: "parent_to_worker", scope: !2, file: !1, line: 95, type: !7)
!14 = !DILocalVariable(name: "w2p_raw", scope: !2, file: !1, line: 101, type: !7)
!15 = !DILocalVariable(name: "worker_to_parent", scope: !2, file: !1, line: 108, type: !7)
!16 = !DILocalVariable(name: "pid_raw", scope: !2, file: !1, line: 117, type: !7)
!17 = !DILocalVariable(name: "pid_check", scope: !2, file: !1, line: 129, type: !7)
!18 = !DILocation(line: 58, column: 13, scope: !2)
!19 = !DILocation(line: 59, column: 13, scope: !2)
!20 = !DILocation(line: 60, column: 13, scope: !2)
!21 = !DILocation(line: 61, column: 13, scope: !2)
!22 = !DILocation(line: 62, column: 13, scope: !2)
!23 = !DILocation(line: 64, column: 9, scope: !2)
!24 = !DILocation(line: 66, column: 5, scope: !2)
!25 = !DILocation(line: 66, scope: !2)
!26 = !DILocation(line: 69, column: 5, scope: !2)
!27 = !DILocation(line: 69, scope: !2)
!28 = !DILocation(line: 70, column: 21, scope: !2)
!29 = !DILocation(line: 71, column: 5, scope: !2)
!30 = !DILocation(line: 71, scope: !2)
!31 = !DILocation(line: 72, column: 41, scope: !2)
!32 = !DILocation(line: 75, column: 5, scope: !2)
!33 = !DILocation(line: 75, scope: !2)
!34 = !DILocation(line: 78, column: 9, scope: !2)
!35 = !DILocation(line: 82, column: 5, scope: !2)
!36 = !DILocation(line: 82, scope: !2)
!37 = !DILocation(line: 85, column: 9, scope: !2)
!38 = !DILocation(line: 89, column: 5, scope: !2)
!39 = !DILocation(line: 89, scope: !2)
!40 = !DILocation(line: 93, column: 9, scope: !2)
!41 = !DILocation(line: 95, column: 5, scope: !2)
!42 = !DILocation(line: 95, scope: !2)
!43 = !DILocation(line: 99, column: 9, scope: !2)
!44 = !DILocation(line: 101, column: 5, scope: !2)
!45 = !DILocation(line: 101, scope: !2)
!46 = !DILocation(line: 106, column: 9, scope: !2)
!47 = !DILocation(line: 108, column: 5, scope: !2)
!48 = !DILocation(line: 108, scope: !2)
!49 = !DILocation(line: 113, column: 9, scope: !2)
!50 = !DILocation(line: 117, column: 5, scope: !2)
!51 = !DILocation(line: 117, scope: !2)
!52 = !DILocation(line: 123, column: 9, scope: !2)
!53 = !DILocation(line: 129, column: 5, scope: !2)
!54 = !DILocation(line: 129, scope: !2)
!55 = !DILocation(line: 135, column: 9, scope: !2)
!56 = !DILocation(line: 144, column: 9, scope: !2)
!57 = !DILocation(line: 148, column: 13, scope: !2)
!58 = !DILocation(line: 149, column: 13, scope: !2)
!59 = !DILocation(line: 150, column: 13, scope: !2)
!60 = !DILocation(line: 151, column: 13, scope: !2)
!61 = !DILocation(line: 152, column: 13, scope: !2)
!62 = !DILocation(line: 153, column: 5, scope: !2)
!63 = distinct !DISubprogram(name: "posix_spawn_child_setup", linkageName: "posix_spawn_child_setup", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !64)
!64 = !{!65, !66, !67}
!65 = !DILocalVariable(name: "max_mem", scope: !63, file: !1, line: 172, type: !7)
!66 = !DILocalVariable(name: "max_cpu", scope: !63, file: !1, line: 173, type: !7)
!67 = !DILocalVariable(name: "argv", scope: !63, file: !1, line: 201, type: !7)
!68 = !DILocation(line: 172, column: 5, scope: !63)
!69 = !DILocation(line: 172, scope: !63)
!70 = !DILocation(line: 173, column: 5, scope: !63)
!71 = !DILocation(line: 173, scope: !63)
!72 = !DILocation(line: 201, column: 9, scope: !63)
!73 = !DILocation(line: 201, scope: !63)
!74 = !DILocation(line: 210, column: 5, scope: !63)
!75 = distinct !DISubprogram(name: "posix_release_handle_resources", linkageName: "posix_release_handle_resources", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !76)
!76 = !{!77, !78, !79, !80}
!77 = !DILocalVariable(name: "shmem_addr", scope: !75, file: !1, line: 229, type: !7)
!78 = !DILocalVariable(name: "shmem_fd", scope: !75, file: !1, line: 230, type: !7)
!79 = !DILocalVariable(name: "p2w", scope: !75, file: !1, line: 231, type: !7)
!80 = !DILocalVariable(name: "w2p", scope: !75, file: !1, line: 232, type: !7)
!81 = !DILocation(line: 229, column: 5, scope: !75)
!82 = !DILocation(line: 229, scope: !75)
!83 = !DILocation(line: 230, column: 5, scope: !75)
!84 = !DILocation(line: 230, scope: !75)
!85 = !DILocation(line: 231, column: 5, scope: !75)
!86 = !DILocation(line: 231, scope: !75)
!87 = !DILocation(line: 232, column: 5, scope: !75)
!88 = !DILocation(line: 232, scope: !75)
!89 = !DILocation(line: 235, column: 13, scope: !75)
!90 = !DILocation(line: 237, column: 13, scope: !75)
!91 = !DILocation(line: 239, column: 13, scope: !75)
!92 = !DILocation(line: 241, column: 13, scope: !75)
!93 = distinct !DISubprogram(name: "posix_spawner_kill", linkageName: "posix_spawner_kill", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !94)
!94 = !{!95}
!95 = !DILocalVariable(name: "pid", scope: !93, file: !1, line: 250, type: !7)
!96 = !DILocation(line: 250, column: 5, scope: !93)
!97 = !DILocation(line: 250, scope: !93)
!98 = !DILocation(line: 256, column: 13, scope: !93)
!99 = !DILocation(line: 257, column: 5, scope: !93)
!100 = distinct !DISubprogram(name: "posix_spawner_release_resources", linkageName: "posix_spawner_release_resources", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!101 = !DILocation(line: 268, column: 13, scope: !100)
!102 = !DILocation(line: 269, column: 5, scope: !100)
!103 = distinct !DISubprogram(name: "posix_spawner_signal_worker", linkageName: "posix_spawner_signal_worker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !104)
!104 = !{!105, !106}
!105 = !DILocalVariable(name: "fd", scope: !103, file: !1, line: 277, type: !7)
!106 = !DILocalVariable(name: "r", scope: !103, file: !1, line: 279, type: !7)
!107 = !DILocation(line: 277, column: 5, scope: !103)
!108 = !DILocation(line: 277, scope: !103)
!109 = !DILocation(line: 278, column: 18, scope: !103)
!110 = !DILocation(line: 279, column: 5, scope: !103)
!111 = !DILocation(line: 279, scope: !103)
!112 = !DILocation(line: 280, column: 16, scope: !103)
!113 = !DILocation(line: 281, column: 5, scope: !103)
!114 = distinct !DISubprogram(name: "posix_spawner_wait_for_worker", linkageName: "posix_spawner_wait_for_worker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !115)
!115 = !{!116}
!116 = !DILocalVariable(name: "fd", scope: !114, file: !1, line: 285, type: !7)
!117 = !DILocation(line: 285, column: 5, scope: !114)
!118 = !DILocation(line: 285, scope: !114)
!119 = !DILocation(line: 286, column: 18, scope: !114)
!120 = !DILocation(line: 287, column: 5, scope: !114)
!121 = distinct !DISubprogram(name: "posix_spawner_signal_parent", linkageName: "posix_spawner_signal_parent", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !122)
!122 = !{!123, !124}
!123 = !DILocalVariable(name: "fd", scope: !121, file: !1, line: 291, type: !7)
!124 = !DILocalVariable(name: "r", scope: !121, file: !1, line: 293, type: !7)
!125 = !DILocation(line: 291, column: 5, scope: !121)
!126 = !DILocation(line: 291, scope: !121)
!127 = !DILocation(line: 292, column: 18, scope: !121)
!128 = !DILocation(line: 293, column: 5, scope: !121)
!129 = !DILocation(line: 293, scope: !121)
!130 = !DILocation(line: 294, column: 16, scope: !121)
!131 = !DILocation(line: 295, column: 5, scope: !121)
!132 = distinct !DISubprogram(name: "posix_spawner_wait_for_parent", linkageName: "posix_spawner_wait_for_parent", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !133)
!133 = !{!134}
!134 = !DILocalVariable(name: "fd", scope: !132, file: !1, line: 299, type: !7)
!135 = !DILocation(line: 299, column: 5, scope: !132)
!136 = !DILocation(line: 299, scope: !132)
!137 = !DILocation(line: 300, column: 18, scope: !132)
!138 = !DILocation(line: 301, column: 5, scope: !132)
