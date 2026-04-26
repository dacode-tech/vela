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
  %xm.ptr = inttoptr i64 %h1 to ptr, !dbg !18
  %fset = call i64 @WorkerHandle.__field_set_slot0(ptr %xm.ptr, i64 0), !dbg !18
  %h2 = load i64, ptr %h, align 8, !dbg !19
  %xm.ptr3 = inttoptr i64 %h2 to ptr, !dbg !19
  %fset4 = call i64 @WorkerHandle.__field_set_slot1(ptr %xm.ptr3, i64 0), !dbg !19
  %h5 = load i64, ptr %h, align 8, !dbg !20
  %xm.ptr6 = inttoptr i64 %h5 to ptr, !dbg !20
  %fset7 = call i64 @WorkerHandle.__field_set_slot2(ptr %xm.ptr6, i64 0), !dbg !20
  %h8 = load i64, ptr %h, align 8, !dbg !21
  %xm.ptr9 = inttoptr i64 %h8 to ptr, !dbg !21
  %fset10 = call i64 @WorkerHandle.__field_set_slot3(ptr %xm.ptr9, i64 0), !dbg !21
  %h11 = load i64, ptr %h, align 8, !dbg !22
  %xm.ptr12 = inttoptr i64 %h11 to ptr, !dbg !22
  %fset13 = call i64 @WorkerHandle.__field_set_slot4(ptr %xm.ptr12, i64 0), !dbg !22
  %cfg14 = load i64, ptr %cfg, align 8, !dbg !22
  %xm.ptr15 = inttoptr i64 %cfg14 to ptr, !dbg !22
  %fget = call i64 @SpawnerCfg.__field_get_binary_path(ptr %xm.ptr15), !dbg !22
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
  %cfg16 = load i64, ptr %cfg, align 8, !dbg !24
  %xm.ptr17 = inttoptr i64 %cfg16 to ptr, !dbg !24
  %fget18 = call i64 @SpawnerCfg.__field_get_shmem_size_bytes(ptr %xm.ptr17), !dbg !24
  %size_bytes = alloca i64, align 8, !dbg !24
  store i64 %fget18, ptr %size_bytes, align 8, !dbg !24
    #dbg_declare(ptr %size_bytes, !6, !DIExpression(), !25)
  %call19 = call i64 @__vela_memfd_create(i64 0, i64 0), !dbg !26
  %fd_raw = alloca i64, align 8, !dbg !26
  store i64 %call19, ptr %fd_raw, align 8, !dbg !26
    #dbg_declare(ptr %fd_raw, !8, !DIExpression(), !27)
  %lt = icmp slt i64 %call19, 0, !dbg !26
  %lt.i64 = zext i1 %lt to i64, !dbg !26
  %cond20 = trunc i64 %lt.i64 to i1, !dbg !26
  br i1 %cond20, label %then21, label %else22, !dbg !26

then21:                                           ; preds = %merge
  %etag24 = call i64 @SpawnError.ShmemFailed(), !dbg !28
  %call25 = call i64 @spawn_error_code(i64 %etag24), !dbg !28
  %neg26 = sub i64 0, %call25, !dbg !28
  ret i64 %neg26, !dbg !28

else22:                                           ; preds = %merge
  br label %merge23, !dbg !28

merge23:                                          ; preds = %else22
  %shmem_fd = alloca i64, align 8, !dbg !29
  store i64 %call19, ptr %shmem_fd, align 8, !dbg !29
    #dbg_declare(ptr %shmem_fd, !9, !DIExpression(), !30)
  %eq = icmp eq i64 %call19, 4294967295, !dbg !29
  %eq.i64 = zext i1 %eq to i64, !dbg !29
  %cond27 = trunc i64 %eq.i64 to i1, !dbg !29
  br i1 %cond27, label %then28, label %else29, !dbg !29

then28:                                           ; preds = %merge23
  %etag31 = call i64 @SpawnError.ShmemFailed(), !dbg !31
  %call32 = call i64 @spawn_error_code(i64 %etag31), !dbg !31
  %neg33 = sub i64 0, %call32, !dbg !31
  ret i64 %neg33, !dbg !31

else29:                                           ; preds = %merge23
  br label %merge30, !dbg !31

merge30:                                          ; preds = %else29
  %call34 = call i64 @__vela_ftruncate(i64 %call19, i64 %fget18), !dbg !32
  %ft = alloca i64, align 8, !dbg !32
  store i64 %call34, ptr %ft, align 8, !dbg !32
    #dbg_declare(ptr %ft, !10, !DIExpression(), !33)
  %lt35 = icmp slt i64 %call34, 0, !dbg !32
  %lt.i6436 = zext i1 %lt35 to i64, !dbg !32
  %cond37 = trunc i64 %lt.i6436 to i1, !dbg !32
  br i1 %cond37, label %then38, label %else39, !dbg !32

then38:                                           ; preds = %merge30
  %call41 = call i64 @__vela_close(i64 %call19), !dbg !32
  %etag42 = call i64 @SpawnError.ShmemFailed(), !dbg !34
  %call43 = call i64 @spawn_error_code(i64 %etag42), !dbg !34
  %neg44 = sub i64 0, %call43, !dbg !34
  ret i64 %neg44, !dbg !34

else39:                                           ; preds = %merge30
  br label %merge40, !dbg !34

merge40:                                          ; preds = %else39
  %call45 = call i64 @__vela_mmap_shared_rw(i64 %call19, i64 %fget18), !dbg !35
  %addr = alloca i64, align 8, !dbg !35
  store i64 %call45, ptr %addr, align 8, !dbg !35
    #dbg_declare(ptr %addr, !11, !DIExpression(), !36)
  %eq46 = icmp eq i64 %call45, 0, !dbg !35
  %eq.i6447 = zext i1 %eq46 to i64, !dbg !35
  %cond48 = trunc i64 %eq.i6447 to i1, !dbg !35
  br i1 %cond48, label %then49, label %else50, !dbg !35

then49:                                           ; preds = %merge40
  %call52 = call i64 @__vela_close(i64 %call19), !dbg !35
  %etag53 = call i64 @SpawnError.ShmemFailed(), !dbg !37
  %call54 = call i64 @spawn_error_code(i64 %etag53), !dbg !37
  %neg55 = sub i64 0, %call54, !dbg !37
  ret i64 %neg55, !dbg !37

else50:                                           ; preds = %merge40
  br label %merge51, !dbg !37

merge51:                                          ; preds = %else50
  %call56 = call i64 @__vela_eventfd_create(i64 0, i64 0), !dbg !38
  %p2w_raw = alloca i64, align 8, !dbg !38
  store i64 %call56, ptr %p2w_raw, align 8, !dbg !38
    #dbg_declare(ptr %p2w_raw, !12, !DIExpression(), !39)
  %lt57 = icmp slt i64 %call56, 0, !dbg !38
  %lt.i6458 = zext i1 %lt57 to i64, !dbg !38
  %cond59 = trunc i64 %lt.i6458 to i1, !dbg !38
  br i1 %cond59, label %then60, label %else61, !dbg !38

then60:                                           ; preds = %merge51
  %call63 = call i64 @__vela_munmap(i64 %call45, i64 %fget18), !dbg !38
  %call64 = call i64 @__vela_close(i64 %call19), !dbg !38
  %etag65 = call i64 @SpawnError.EventfdFailed(), !dbg !40
  %call66 = call i64 @spawn_error_code(i64 %etag65), !dbg !40
  %neg67 = sub i64 0, %call66, !dbg !40
  ret i64 %neg67, !dbg !40

else61:                                           ; preds = %merge51
  br label %merge62, !dbg !40

merge62:                                          ; preds = %else61
  %parent_to_worker = alloca i64, align 8, !dbg !41
  store i64 %call56, ptr %parent_to_worker, align 8, !dbg !41
    #dbg_declare(ptr %parent_to_worker, !13, !DIExpression(), !42)
  %eq68 = icmp eq i64 %call56, 4294967295, !dbg !41
  %eq.i6469 = zext i1 %eq68 to i64, !dbg !41
  %cond70 = trunc i64 %eq.i6469 to i1, !dbg !41
  br i1 %cond70, label %then71, label %else72, !dbg !41

then71:                                           ; preds = %merge62
  %call74 = call i64 @__vela_munmap(i64 %call45, i64 %fget18), !dbg !41
  %call75 = call i64 @__vela_close(i64 %call19), !dbg !41
  %etag76 = call i64 @SpawnError.EventfdFailed(), !dbg !43
  %call77 = call i64 @spawn_error_code(i64 %etag76), !dbg !43
  %neg78 = sub i64 0, %call77, !dbg !43
  ret i64 %neg78, !dbg !43

else72:                                           ; preds = %merge62
  br label %merge73, !dbg !43

merge73:                                          ; preds = %else72
  %call79 = call i64 @__vela_eventfd_create(i64 0, i64 0), !dbg !44
  %w2p_raw = alloca i64, align 8, !dbg !44
  store i64 %call79, ptr %w2p_raw, align 8, !dbg !44
    #dbg_declare(ptr %w2p_raw, !14, !DIExpression(), !45)
  %lt80 = icmp slt i64 %call79, 0, !dbg !44
  %lt.i6481 = zext i1 %lt80 to i64, !dbg !44
  %cond82 = trunc i64 %lt.i6481 to i1, !dbg !44
  br i1 %cond82, label %then83, label %else84, !dbg !44

then83:                                           ; preds = %merge73
  %call86 = call i64 @__vela_close(i64 %call56), !dbg !44
  %call87 = call i64 @__vela_munmap(i64 %call45, i64 %fget18), !dbg !44
  %call88 = call i64 @__vela_close(i64 %call19), !dbg !44
  %etag89 = call i64 @SpawnError.EventfdFailed(), !dbg !46
  %call90 = call i64 @spawn_error_code(i64 %etag89), !dbg !46
  %neg91 = sub i64 0, %call90, !dbg !46
  ret i64 %neg91, !dbg !46

else84:                                           ; preds = %merge73
  br label %merge85, !dbg !46

merge85:                                          ; preds = %else84
  %worker_to_parent = alloca i64, align 8, !dbg !47
  store i64 %call79, ptr %worker_to_parent, align 8, !dbg !47
    #dbg_declare(ptr %worker_to_parent, !15, !DIExpression(), !48)
  %eq92 = icmp eq i64 %call79, 4294967295, !dbg !47
  %eq.i6493 = zext i1 %eq92 to i64, !dbg !47
  %cond94 = trunc i64 %eq.i6493 to i1, !dbg !47
  br i1 %cond94, label %then95, label %else96, !dbg !47

then95:                                           ; preds = %merge85
  %call98 = call i64 @__vela_close(i64 %call56), !dbg !47
  %call99 = call i64 @__vela_munmap(i64 %call45, i64 %fget18), !dbg !47
  %call100 = call i64 @__vela_close(i64 %call19), !dbg !47
  %etag101 = call i64 @SpawnError.EventfdFailed(), !dbg !49
  %call102 = call i64 @spawn_error_code(i64 %etag101), !dbg !49
  %neg103 = sub i64 0, %call102, !dbg !49
  ret i64 %neg103, !dbg !49

else96:                                           ; preds = %merge85
  br label %merge97, !dbg !49

merge97:                                          ; preds = %else96
  %call104 = call i64 @__vela_proc_fork(), !dbg !50
  %pid_raw = alloca i64, align 8, !dbg !50
  store i64 %call104, ptr %pid_raw, align 8, !dbg !50
    #dbg_declare(ptr %pid_raw, !16, !DIExpression(), !51)
  %lt105 = icmp slt i64 %call104, 0, !dbg !50
  %lt.i64106 = zext i1 %lt105 to i64, !dbg !50
  %cond107 = trunc i64 %lt.i64106 to i1, !dbg !50
  br i1 %cond107, label %then108, label %else109, !dbg !50

then108:                                          ; preds = %merge97
  %call111 = call i64 @__vela_close(i64 %call79), !dbg !50
  %call112 = call i64 @__vela_close(i64 %call56), !dbg !50
  %call113 = call i64 @__vela_munmap(i64 %call45, i64 %fget18), !dbg !50
  %call114 = call i64 @__vela_close(i64 %call19), !dbg !50
  %etag115 = call i64 @SpawnError.ForkFailed(), !dbg !52
  %call116 = call i64 @spawn_error_code(i64 %etag115), !dbg !52
  %neg117 = sub i64 0, %call116, !dbg !52
  ret i64 %neg117, !dbg !52

else109:                                          ; preds = %merge97
  br label %merge110, !dbg !52

merge110:                                         ; preds = %else109
  %pid_check = alloca i64, align 8, !dbg !53
  store i64 %call104, ptr %pid_check, align 8, !dbg !53
    #dbg_declare(ptr %pid_check, !17, !DIExpression(), !54)
  %eq118 = icmp eq i64 %call104, 4294967295, !dbg !53
  %eq.i64119 = zext i1 %eq118 to i64, !dbg !53
  %cond120 = trunc i64 %eq.i64119 to i1, !dbg !53
  br i1 %cond120, label %then121, label %else122, !dbg !53

then121:                                          ; preds = %merge110
  %call124 = call i64 @__vela_close(i64 %call79), !dbg !53
  %call125 = call i64 @__vela_close(i64 %call56), !dbg !53
  %call126 = call i64 @__vela_munmap(i64 %call45, i64 %fget18), !dbg !53
  %call127 = call i64 @__vela_close(i64 %call19), !dbg !53
  %etag128 = call i64 @SpawnError.ForkFailed(), !dbg !55
  %call129 = call i64 @spawn_error_code(i64 %etag128), !dbg !55
  %neg130 = sub i64 0, %call129, !dbg !55
  ret i64 %neg130, !dbg !55

else122:                                          ; preds = %merge110
  br label %merge123, !dbg !55

merge123:                                         ; preds = %else122
  %eq131 = icmp eq i64 %call104, 0, !dbg !55
  %eq.i64132 = zext i1 %eq131 to i64, !dbg !55
  %cond133 = trunc i64 %eq.i64132 to i1, !dbg !55
  br i1 %cond133, label %then134, label %else135, !dbg !55

then134:                                          ; preds = %merge123
  %cfg137 = load i64, ptr %cfg, align 8, !dbg !55
  %a.ptr = inttoptr i64 %cfg137 to ptr, !dbg !55
  call void @posix_spawn_child_setup(ptr %a.ptr, i64 %call19, i64 %call56, i64 %call79), !dbg !55
  %etag138 = call i64 @SpawnError.ExecFailed(), !dbg !56
  %call139 = call i64 @spawn_error_code(i64 %etag138), !dbg !56
  %neg140 = sub i64 0, %call139, !dbg !56
  ret i64 %neg140, !dbg !56

else135:                                          ; preds = %merge123
  br label %merge136, !dbg !56

merge136:                                         ; preds = %else135
  %h141 = load i64, ptr %h, align 8, !dbg !57
  %xm.ptr142 = inttoptr i64 %h141 to ptr, !dbg !57
  %fset143 = call i64 @WorkerHandle.__field_set_slot0(ptr %xm.ptr142, i64 %call104), !dbg !57
  %h144 = load i64, ptr %h, align 8, !dbg !58
  %xm.ptr145 = inttoptr i64 %h144 to ptr, !dbg !58
  %fset146 = call i64 @WorkerHandle.__field_set_slot1(ptr %xm.ptr145, i64 %call19), !dbg !58
  %h147 = load i64, ptr %h, align 8, !dbg !59
  %xm.ptr148 = inttoptr i64 %h147 to ptr, !dbg !59
  %fset149 = call i64 @WorkerHandle.__field_set_slot2(ptr %xm.ptr148, i64 %call45), !dbg !59
  %h150 = load i64, ptr %h, align 8, !dbg !60
  %xm.ptr151 = inttoptr i64 %h150 to ptr, !dbg !60
  %fset152 = call i64 @WorkerHandle.__field_set_slot3(ptr %xm.ptr151, i64 %call56), !dbg !60
  %h153 = load i64, ptr %h, align 8, !dbg !61
  %xm.ptr154 = inttoptr i64 %h153 to ptr, !dbg !61
  %fset155 = call i64 @WorkerHandle.__field_set_slot4(ptr %xm.ptr154, i64 %call79), !dbg !61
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
  %xm.ptr13 = inttoptr i64 %h12 to ptr, !dbg !89
  %fset = call i64 @WorkerHandle.__field_set_slot2(ptr %xm.ptr13, i64 0), !dbg !89
  %gt14 = icmp sgt i64 %fget4, 0, !dbg !89
  %gt.i6415 = zext i1 %gt14 to i64, !dbg !89
  %cond16 = trunc i64 %gt.i6415 to i1, !dbg !89
  br i1 %cond16, label %then17, label %else18, !dbg !89

then17:                                           ; preds = %merge
  %call20 = call i64 @__vela_close(i64 %fget4), !dbg !89
  br label %merge19, !dbg !89

else18:                                           ; preds = %merge
  br label %merge19, !dbg !89

merge19:                                          ; preds = %else18, %then17
  %ifval21 = phi i64 [ %call20, %then17 ], [ 0, %else18 ], !dbg !89
  %h22 = load i64, ptr %h, align 8, !dbg !90
  %xm.ptr23 = inttoptr i64 %h22 to ptr, !dbg !90
  %fset24 = call i64 @WorkerHandle.__field_set_slot1(ptr %xm.ptr23, i64 0), !dbg !90
  %gt25 = icmp sgt i64 %fget7, 0, !dbg !90
  %gt.i6426 = zext i1 %gt25 to i64, !dbg !90
  %cond27 = trunc i64 %gt.i6426 to i1, !dbg !90
  br i1 %cond27, label %then28, label %else29, !dbg !90

then28:                                           ; preds = %merge19
  %call31 = call i64 @__vela_close(i64 %fget7), !dbg !90
  br label %merge30, !dbg !90

else29:                                           ; preds = %merge19
  br label %merge30, !dbg !90

merge30:                                          ; preds = %else29, %then28
  %ifval32 = phi i64 [ %call31, %then28 ], [ 0, %else29 ], !dbg !90
  %h33 = load i64, ptr %h, align 8, !dbg !91
  %xm.ptr34 = inttoptr i64 %h33 to ptr, !dbg !91
  %fset35 = call i64 @WorkerHandle.__field_set_slot3(ptr %xm.ptr34, i64 0), !dbg !91
  %gt36 = icmp sgt i64 %fget10, 0, !dbg !91
  %gt.i6437 = zext i1 %gt36 to i64, !dbg !91
  %cond38 = trunc i64 %gt.i6437 to i1, !dbg !91
  br i1 %cond38, label %then39, label %else40, !dbg !91

then39:                                           ; preds = %merge30
  %call42 = call i64 @__vela_close(i64 %fget10), !dbg !91
  br label %merge41, !dbg !91

else40:                                           ; preds = %merge30
  br label %merge41, !dbg !91

merge41:                                          ; preds = %else40, %then39
  %ifval43 = phi i64 [ %call42, %then39 ], [ 0, %else40 ], !dbg !91
  %h44 = load i64, ptr %h, align 8, !dbg !92
  %xm.ptr45 = inttoptr i64 %h44 to ptr, !dbg !92
  %fset46 = call i64 @WorkerHandle.__field_set_slot4(ptr %xm.ptr45, i64 0), !dbg !92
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
  %xm.ptr6 = inttoptr i64 %h5 to ptr, !dbg !98
  %fset = call i64 @WorkerHandle.__field_set_slot0(ptr %xm.ptr6, i64 0), !dbg !98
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
  %xm.ptr = inttoptr i64 %h3 to ptr, !dbg !101
  %fset = call i64 @WorkerHandle.__field_set_slot0(ptr %xm.ptr, i64 0), !dbg !101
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
