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

declare i64 @__vela_proc_execve(i64, i64, i64)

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

define i64 @posix_spawner_spawn(i64 %0, i64 %1) !dbg !2 {
entry:
  %cfg = alloca i64, align 8
  store i64 %0, ptr %cfg, align 8
  %h = alloca i64, align 8
  store i64 %1, ptr %h, align 8
  %h1 = load i64, ptr %h, align 8, !dbg !18, !tbaa !19
  %s.ptr = inttoptr i64 %h1 to ptr, !dbg !18
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !18
  store i64 0, ptr %field, align 8, !dbg !18
  %h2 = load i64, ptr %h, align 8, !dbg !23, !tbaa !19
  %s.ptr3 = inttoptr i64 %h2 to ptr, !dbg !23
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !23
  store i64 0, ptr %field4, align 8, !dbg !23
  %h5 = load i64, ptr %h, align 8, !dbg !24, !tbaa !19
  %s.ptr6 = inttoptr i64 %h5 to ptr, !dbg !24
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !24
  store i64 0, ptr %field7, align 8, !dbg !24
  %h8 = load i64, ptr %h, align 8, !dbg !25, !tbaa !19
  %s.ptr9 = inttoptr i64 %h8 to ptr, !dbg !25
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 3, !dbg !25
  store i64 0, ptr %field10, align 8, !dbg !25
  %h11 = load i64, ptr %h, align 8, !dbg !26, !tbaa !19
  %s.ptr12 = inttoptr i64 %h11 to ptr, !dbg !26
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 4, !dbg !26
  store i64 0, ptr %field13, align 8, !dbg !26
  %cfg14 = load i64, ptr %cfg, align 8, !dbg !26, !tbaa !19
  %s.ptr15 = inttoptr i64 %cfg14 to ptr, !dbg !26
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 0, !dbg !26
  %binary_path = load i64, ptr %field16, align 8, !dbg !26
  %streq = call i64 @str_eq(i64 %binary_path, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !26
  %cond = trunc i64 %streq to i1, !dbg !26
  br i1 %cond, label %then, label %else, !dbg !26

then:                                             ; preds = %entry
  %call = call i64 @spawn_error_code(i64 2), !dbg !27
  %neg = sub i64 0, %call, !dbg !27
  ret i64 %neg, !dbg !27

else:                                             ; preds = %entry
  br label %merge, !dbg !27

merge:                                            ; preds = %else
  %cfg17 = load i64, ptr %cfg, align 8, !dbg !28, !tbaa !19
  %s.ptr18 = inttoptr i64 %cfg17 to ptr, !dbg !28
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 1, !dbg !28
  %shmem_size_bytes = load i64, ptr %field19, align 8, !dbg !28
  %size_bytes = alloca i64, align 8, !dbg !28
  store i64 %shmem_size_bytes, ptr %size_bytes, align 8, !dbg !28
    #dbg_declare(ptr %size_bytes, !6, !DIExpression(), !29)
  %call20 = call i64 @__vela_memfd_create(i64 0, i64 0), !dbg !30
  %fd_raw = alloca i64, align 8, !dbg !30
  store i64 %call20, ptr %fd_raw, align 8, !dbg !30
    #dbg_declare(ptr %fd_raw, !8, !DIExpression(), !31)
  %lt = icmp slt i64 %call20, 0, !dbg !30
  %lt.i64 = zext i1 %lt to i64, !dbg !30
  %cond21 = trunc i64 %lt.i64 to i1, !dbg !30
  br i1 %cond21, label %then22, label %else23, !dbg !30

then22:                                           ; preds = %merge
  %call25 = call i64 @spawn_error_code(i64 3), !dbg !32
  %neg26 = sub i64 0, %call25, !dbg !32
  ret i64 %neg26, !dbg !32

else23:                                           ; preds = %merge
  br label %merge24, !dbg !32

merge24:                                          ; preds = %else23
  %shmem_fd = alloca i64, align 8, !dbg !33
  store i64 %call20, ptr %shmem_fd, align 8, !dbg !33
    #dbg_declare(ptr %shmem_fd, !9, !DIExpression(), !34)
  %eq = icmp eq i64 %call20, 4294967295, !dbg !33
  %eq.i64 = zext i1 %eq to i64, !dbg !33
  %cond27 = trunc i64 %eq.i64 to i1, !dbg !33
  br i1 %cond27, label %then28, label %else29, !dbg !33

then28:                                           ; preds = %merge24
  %call31 = call i64 @spawn_error_code(i64 3), !dbg !35
  %neg32 = sub i64 0, %call31, !dbg !35
  ret i64 %neg32, !dbg !35

else29:                                           ; preds = %merge24
  br label %merge30, !dbg !35

merge30:                                          ; preds = %else29
  %call33 = call i64 @__vela_ftruncate(i64 %call20, i64 %shmem_size_bytes), !dbg !36
  %ft = alloca i64, align 8, !dbg !36
  store i64 %call33, ptr %ft, align 8, !dbg !36
    #dbg_declare(ptr %ft, !10, !DIExpression(), !37)
  %lt34 = icmp slt i64 %call33, 0, !dbg !36
  %lt.i6435 = zext i1 %lt34 to i64, !dbg !36
  %cond36 = trunc i64 %lt.i6435 to i1, !dbg !36
  br i1 %cond36, label %then37, label %else38, !dbg !36

then37:                                           ; preds = %merge30
  %call40 = call i64 @__vela_close(i64 %call20), !dbg !36
  %call41 = call i64 @spawn_error_code(i64 3), !dbg !38
  %neg42 = sub i64 0, %call41, !dbg !38
  ret i64 %neg42, !dbg !38

else38:                                           ; preds = %merge30
  br label %merge39, !dbg !38

merge39:                                          ; preds = %else38
  %call43 = call i64 @__vela_mmap_shared_rw(i64 %call20, i64 %shmem_size_bytes), !dbg !39
  %addr = alloca i64, align 8, !dbg !39
  store i64 %call43, ptr %addr, align 8, !dbg !39
    #dbg_declare(ptr %addr, !11, !DIExpression(), !40)
  %eq44 = icmp eq i64 %call43, 0, !dbg !39
  %eq.i6445 = zext i1 %eq44 to i64, !dbg !39
  %cond46 = trunc i64 %eq.i6445 to i1, !dbg !39
  br i1 %cond46, label %then47, label %else48, !dbg !39

then47:                                           ; preds = %merge39
  %call50 = call i64 @__vela_close(i64 %call20), !dbg !39
  %call51 = call i64 @spawn_error_code(i64 3), !dbg !41
  %neg52 = sub i64 0, %call51, !dbg !41
  ret i64 %neg52, !dbg !41

else48:                                           ; preds = %merge39
  br label %merge49, !dbg !41

merge49:                                          ; preds = %else48
  %call53 = call i64 @__vela_eventfd_create(i64 0, i64 0), !dbg !42
  %p2w_raw = alloca i64, align 8, !dbg !42
  store i64 %call53, ptr %p2w_raw, align 8, !dbg !42
    #dbg_declare(ptr %p2w_raw, !12, !DIExpression(), !43)
  %lt54 = icmp slt i64 %call53, 0, !dbg !42
  %lt.i6455 = zext i1 %lt54 to i64, !dbg !42
  %cond56 = trunc i64 %lt.i6455 to i1, !dbg !42
  br i1 %cond56, label %then57, label %else58, !dbg !42

then57:                                           ; preds = %merge49
  %call60 = call i64 @__vela_munmap(i64 %call43, i64 %shmem_size_bytes), !dbg !42
  %call61 = call i64 @__vela_close(i64 %call20), !dbg !42
  %call62 = call i64 @spawn_error_code(i64 4), !dbg !44
  %neg63 = sub i64 0, %call62, !dbg !44
  ret i64 %neg63, !dbg !44

else58:                                           ; preds = %merge49
  br label %merge59, !dbg !44

merge59:                                          ; preds = %else58
  %parent_to_worker = alloca i64, align 8, !dbg !45
  store i64 %call53, ptr %parent_to_worker, align 8, !dbg !45
    #dbg_declare(ptr %parent_to_worker, !13, !DIExpression(), !46)
  %eq64 = icmp eq i64 %call53, 4294967295, !dbg !45
  %eq.i6465 = zext i1 %eq64 to i64, !dbg !45
  %cond66 = trunc i64 %eq.i6465 to i1, !dbg !45
  br i1 %cond66, label %then67, label %else68, !dbg !45

then67:                                           ; preds = %merge59
  %call70 = call i64 @__vela_munmap(i64 %call43, i64 %shmem_size_bytes), !dbg !45
  %call71 = call i64 @__vela_close(i64 %call20), !dbg !45
  %call72 = call i64 @spawn_error_code(i64 4), !dbg !47
  %neg73 = sub i64 0, %call72, !dbg !47
  ret i64 %neg73, !dbg !47

else68:                                           ; preds = %merge59
  br label %merge69, !dbg !47

merge69:                                          ; preds = %else68
  %call74 = call i64 @__vela_eventfd_create(i64 0, i64 0), !dbg !48
  %w2p_raw = alloca i64, align 8, !dbg !48
  store i64 %call74, ptr %w2p_raw, align 8, !dbg !48
    #dbg_declare(ptr %w2p_raw, !14, !DIExpression(), !49)
  %lt75 = icmp slt i64 %call74, 0, !dbg !48
  %lt.i6476 = zext i1 %lt75 to i64, !dbg !48
  %cond77 = trunc i64 %lt.i6476 to i1, !dbg !48
  br i1 %cond77, label %then78, label %else79, !dbg !48

then78:                                           ; preds = %merge69
  %call81 = call i64 @__vela_close(i64 %call53), !dbg !48
  %call82 = call i64 @__vela_munmap(i64 %call43, i64 %shmem_size_bytes), !dbg !48
  %call83 = call i64 @__vela_close(i64 %call20), !dbg !48
  %call84 = call i64 @spawn_error_code(i64 4), !dbg !50
  %neg85 = sub i64 0, %call84, !dbg !50
  ret i64 %neg85, !dbg !50

else79:                                           ; preds = %merge69
  br label %merge80, !dbg !50

merge80:                                          ; preds = %else79
  %worker_to_parent = alloca i64, align 8, !dbg !51
  store i64 %call74, ptr %worker_to_parent, align 8, !dbg !51
    #dbg_declare(ptr %worker_to_parent, !15, !DIExpression(), !52)
  %eq86 = icmp eq i64 %call74, 4294967295, !dbg !51
  %eq.i6487 = zext i1 %eq86 to i64, !dbg !51
  %cond88 = trunc i64 %eq.i6487 to i1, !dbg !51
  br i1 %cond88, label %then89, label %else90, !dbg !51

then89:                                           ; preds = %merge80
  %call92 = call i64 @__vela_close(i64 %call53), !dbg !51
  %call93 = call i64 @__vela_munmap(i64 %call43, i64 %shmem_size_bytes), !dbg !51
  %call94 = call i64 @__vela_close(i64 %call20), !dbg !51
  %call95 = call i64 @spawn_error_code(i64 4), !dbg !53
  %neg96 = sub i64 0, %call95, !dbg !53
  ret i64 %neg96, !dbg !53

else90:                                           ; preds = %merge80
  br label %merge91, !dbg !53

merge91:                                          ; preds = %else90
  %call97 = call i64 @__vela_proc_fork(), !dbg !54
  %pid_raw = alloca i64, align 8, !dbg !54
  store i64 %call97, ptr %pid_raw, align 8, !dbg !54
    #dbg_declare(ptr %pid_raw, !16, !DIExpression(), !55)
  %lt98 = icmp slt i64 %call97, 0, !dbg !54
  %lt.i6499 = zext i1 %lt98 to i64, !dbg !54
  %cond100 = trunc i64 %lt.i6499 to i1, !dbg !54
  br i1 %cond100, label %then101, label %else102, !dbg !54

then101:                                          ; preds = %merge91
  %call104 = call i64 @__vela_close(i64 %call74), !dbg !54
  %call105 = call i64 @__vela_close(i64 %call53), !dbg !54
  %call106 = call i64 @__vela_munmap(i64 %call43, i64 %shmem_size_bytes), !dbg !54
  %call107 = call i64 @__vela_close(i64 %call20), !dbg !54
  %call108 = call i64 @spawn_error_code(i64 1), !dbg !56
  %neg109 = sub i64 0, %call108, !dbg !56
  ret i64 %neg109, !dbg !56

else102:                                          ; preds = %merge91
  br label %merge103, !dbg !56

merge103:                                         ; preds = %else102
  %pid_check = alloca i64, align 8, !dbg !57
  store i64 %call97, ptr %pid_check, align 8, !dbg !57
    #dbg_declare(ptr %pid_check, !17, !DIExpression(), !58)
  %eq110 = icmp eq i64 %call97, 4294967295, !dbg !57
  %eq.i64111 = zext i1 %eq110 to i64, !dbg !57
  %cond112 = trunc i64 %eq.i64111 to i1, !dbg !57
  br i1 %cond112, label %then113, label %else114, !dbg !57

then113:                                          ; preds = %merge103
  %call116 = call i64 @__vela_close(i64 %call74), !dbg !57
  %call117 = call i64 @__vela_close(i64 %call53), !dbg !57
  %call118 = call i64 @__vela_munmap(i64 %call43, i64 %shmem_size_bytes), !dbg !57
  %call119 = call i64 @__vela_close(i64 %call20), !dbg !57
  %call120 = call i64 @spawn_error_code(i64 1), !dbg !59
  %neg121 = sub i64 0, %call120, !dbg !59
  ret i64 %neg121, !dbg !59

else114:                                          ; preds = %merge103
  br label %merge115, !dbg !59

merge115:                                         ; preds = %else114
  %eq122 = icmp eq i64 %call97, 0, !dbg !59
  %eq.i64123 = zext i1 %eq122 to i64, !dbg !59
  %cond124 = trunc i64 %eq.i64123 to i1, !dbg !59
  br i1 %cond124, label %then125, label %else126, !dbg !59

then125:                                          ; preds = %merge115
  %cfg128 = load i64, ptr %cfg, align 8, !dbg !59, !tbaa !19
  %call129 = call i64 @posix_spawn_child_setup(i64 %cfg128, i64 %call20, i64 %call53, i64 %call74), !dbg !59
  %call130 = call i64 @spawn_error_code(i64 2), !dbg !60
  %neg131 = sub i64 0, %call130, !dbg !60
  ret i64 %neg131, !dbg !60

else126:                                          ; preds = %merge115
  br label %merge127, !dbg !60

merge127:                                         ; preds = %else126
  %h132 = load i64, ptr %h, align 8, !dbg !61, !tbaa !19
  %s.ptr133 = inttoptr i64 %h132 to ptr, !dbg !61
  %field134 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr133, i32 0, i32 0, !dbg !61
  store i64 %call97, ptr %field134, align 8, !dbg !61
  %h135 = load i64, ptr %h, align 8, !dbg !62, !tbaa !19
  %s.ptr136 = inttoptr i64 %h135 to ptr, !dbg !62
  %field137 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr136, i32 0, i32 1, !dbg !62
  store i64 %call20, ptr %field137, align 8, !dbg !62
  %h138 = load i64, ptr %h, align 8, !dbg !63, !tbaa !19
  %s.ptr139 = inttoptr i64 %h138 to ptr, !dbg !63
  %field140 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr139, i32 0, i32 2, !dbg !63
  store i64 %call43, ptr %field140, align 8, !dbg !63
  %h141 = load i64, ptr %h, align 8, !dbg !64, !tbaa !19
  %s.ptr142 = inttoptr i64 %h141 to ptr, !dbg !64
  %field143 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr142, i32 0, i32 3, !dbg !64
  store i64 %call53, ptr %field143, align 8, !dbg !64
  %h144 = load i64, ptr %h, align 8, !dbg !65, !tbaa !19
  %s.ptr145 = inttoptr i64 %h144 to ptr, !dbg !65
  %field146 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr145, i32 0, i32 4, !dbg !65
  store i64 %call74, ptr %field146, align 8, !dbg !65
  ret i64 0, !dbg !66
}

declare i64 @str_eq(i64, i64)

declare i64 @spawn_error_code(i64)

define internal i64 @posix_spawn_child_setup(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !67 {
entry:
  %cfg = alloca i64, align 8, !dbg !66
  store i64 %0, ptr %cfg, align 8, !dbg !66
  %shmem_fd = alloca i64, align 8, !dbg !66
  store i64 %1, ptr %shmem_fd, align 8, !dbg !66
  %parent_to_worker = alloca i64, align 8, !dbg !66
  store i64 %2, ptr %parent_to_worker, align 8, !dbg !66
  %worker_to_parent = alloca i64, align 8, !dbg !66
  store i64 %3, ptr %worker_to_parent, align 8, !dbg !66
  %cfg1 = load i64, ptr %cfg, align 8, !dbg !72, !tbaa !19
  %s.ptr = inttoptr i64 %cfg1 to ptr, !dbg !72
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !72
  %max_memory_bytes = load i64, ptr %field, align 8, !dbg !72
  %max_mem = alloca i64, align 8, !dbg !72
  store i64 %max_memory_bytes, ptr %max_mem, align 8, !dbg !72
    #dbg_declare(ptr %max_mem, !69, !DIExpression(), !73)
  %cfg2 = load i64, ptr %cfg, align 8, !dbg !74, !tbaa !19
  %s.ptr3 = inttoptr i64 %cfg2 to ptr, !dbg !74
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !74
  %max_cpu_secs = load i64, ptr %field4, align 8, !dbg !74
  %max_cpu = alloca i64, align 8, !dbg !74
  store i64 %max_cpu_secs, ptr %max_cpu, align 8, !dbg !74
    #dbg_declare(ptr %max_cpu, !70, !DIExpression(), !75)
  %call = call i64 @__vela_proc_setrlimit(i64 9, i64 %max_memory_bytes, i64 %max_memory_bytes), !dbg !74
  %call5 = call i64 @__vela_proc_setrlimit(i64 0, i64 %max_cpu_secs, i64 %max_cpu_secs), !dbg !74
  %cfg6 = load i64, ptr %cfg, align 8, !dbg !74, !tbaa !19
  %s.ptr7 = inttoptr i64 %cfg6 to ptr, !dbg !74
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 4, !dbg !74
  %drop_privileges = load i64, ptr %field8, align 8, !dbg !74
  %cond = trunc i64 %drop_privileges to i1, !dbg !74
  br i1 %cond, label %then, label %else, !dbg !74

then:                                             ; preds = %entry
  %call9 = call i64 @__vela_proc_no_new_privs(), !dbg !74
  br label %merge, !dbg !74

else:                                             ; preds = %entry
  br label %merge, !dbg !74

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call9, %then ], [ 0, %else ], !dbg !74
  %shmem_fd10 = load i64, ptr %shmem_fd, align 8, !dbg !74, !tbaa !19
  %call11 = call i64 @__vela_dup2(i64 %shmem_fd10, i64 3), !dbg !74
  %parent_to_worker12 = load i64, ptr %parent_to_worker, align 8, !dbg !74, !tbaa !19
  %call13 = call i64 @__vela_dup2(i64 %parent_to_worker12, i64 4), !dbg !74
  %worker_to_parent14 = load i64, ptr %worker_to_parent, align 8, !dbg !74, !tbaa !19
  %call15 = call i64 @__vela_dup2(i64 %worker_to_parent14, i64 5), !dbg !74
  %cfg16 = load i64, ptr %cfg, align 8, !dbg !74, !tbaa !19
  %s.ptr17 = inttoptr i64 %cfg16 to ptr, !dbg !74
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 0, !dbg !74
  %binary_path = load i64, ptr %field18, align 8, !dbg !74
  %streq = call i64 @str_eq(i64 %binary_path, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !74
  %cond19 = trunc i64 %streq to i1, !dbg !74
  br i1 %cond19, label %then20, label %else21, !dbg !74

then20:                                           ; preds = %merge
  %cfg23 = load i64, ptr %cfg, align 8, !dbg !76, !tbaa !19
  %s.ptr24 = inttoptr i64 %cfg23 to ptr, !dbg !76
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 5, !dbg !76
  %module_id = load i64, ptr %field25, align 8, !dbg !76
  %call26 = call i64 @__vela_pf_build_worker_argv(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %module_id), !dbg !76
  %argv = alloca i64, align 8, !dbg !76
  store i64 %call26, ptr %argv, align 8, !dbg !76
    #dbg_declare(ptr %argv, !71, !DIExpression(), !77)
  %call27 = call i64 @__vela_proc_execve(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %call26, i64 0), !dbg !76
  br label %merge22, !dbg !76

else21:                                           ; preds = %merge
  %cfg28 = load i64, ptr %cfg, align 8, !dbg !76, !tbaa !19
  %s.ptr29 = inttoptr i64 %cfg28 to ptr, !dbg !76
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 0, !dbg !76
  %binary_path31 = load i64, ptr %field30, align 8, !dbg !76
  %call32 = call i64 @__vela_proc_execve(i64 %binary_path31, i64 0, i64 0), !dbg !76
  br label %merge22, !dbg !76

merge22:                                          ; preds = %else21, %then20
  %ifval33 = phi i64 [ %call27, %then20 ], [ %call32, %else21 ], !dbg !76
  br label %while.cond, !dbg !78

while.cond:                                       ; preds = %while.body, %merge22
  br i1 true, label %while.body, label %while.end, !dbg !78

while.body:                                       ; preds = %while.cond
  br label %while.cond, !dbg !78

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !78
}

declare i64 @__vela_pf_build_worker_argv(i64, i64)

define internal i64 @posix_release_handle_resources(i64 %0, i64 %1) !dbg !79 {
entry:
  %h = alloca i64, align 8, !dbg !78
  store i64 %0, ptr %h, align 8, !dbg !78
  %shmem_size = alloca i64, align 8, !dbg !78
  store i64 %1, ptr %shmem_size, align 8, !dbg !78
  %h1 = load i64, ptr %h, align 8, !dbg !85, !tbaa !19
  %s.ptr = inttoptr i64 %h1 to ptr, !dbg !85
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !85
  %slot2 = load i64, ptr %field, align 8, !dbg !85
  %shmem_addr = alloca i64, align 8, !dbg !85
  store i64 %slot2, ptr %shmem_addr, align 8, !dbg !85
    #dbg_declare(ptr %shmem_addr, !81, !DIExpression(), !86)
  %h2 = load i64, ptr %h, align 8, !dbg !87, !tbaa !19
  %s.ptr3 = inttoptr i64 %h2 to ptr, !dbg !87
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !87
  %slot1 = load i64, ptr %field4, align 8, !dbg !87
  %shmem_fd = alloca i64, align 8, !dbg !87
  store i64 %slot1, ptr %shmem_fd, align 8, !dbg !87
    #dbg_declare(ptr %shmem_fd, !82, !DIExpression(), !88)
  %h5 = load i64, ptr %h, align 8, !dbg !89, !tbaa !19
  %s.ptr6 = inttoptr i64 %h5 to ptr, !dbg !89
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 3, !dbg !89
  %slot3 = load i64, ptr %field7, align 8, !dbg !89
  %p2w = alloca i64, align 8, !dbg !89
  store i64 %slot3, ptr %p2w, align 8, !dbg !89
    #dbg_declare(ptr %p2w, !83, !DIExpression(), !90)
  %h8 = load i64, ptr %h, align 8, !dbg !91, !tbaa !19
  %s.ptr9 = inttoptr i64 %h8 to ptr, !dbg !91
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 4, !dbg !91
  %slot4 = load i64, ptr %field10, align 8, !dbg !91
  %w2p = alloca i64, align 8, !dbg !91
  store i64 %slot4, ptr %w2p, align 8, !dbg !91
    #dbg_declare(ptr %w2p, !84, !DIExpression(), !92)
  %gt = icmp sgt i64 %slot2, 0, !dbg !91
  %gt.i64 = zext i1 %gt to i64, !dbg !91
  %cond = trunc i64 %gt.i64 to i1, !dbg !91
  br i1 %cond, label %then, label %else, !dbg !91

then:                                             ; preds = %entry
  %shmem_size11 = load i64, ptr %shmem_size, align 8, !dbg !91, !tbaa !19
  %call = call i64 @__vela_munmap(i64 %slot2, i64 %shmem_size11), !dbg !91
  br label %merge, !dbg !91

else:                                             ; preds = %entry
  br label %merge, !dbg !91

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ 0, %else ], !dbg !91
  %h12 = load i64, ptr %h, align 8, !dbg !93, !tbaa !19
  %s.ptr13 = inttoptr i64 %h12 to ptr, !dbg !93
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !93
  store i64 0, ptr %field14, align 8, !dbg !93
  %gt15 = icmp sgt i64 %slot1, 0, !dbg !93
  %gt.i6416 = zext i1 %gt15 to i64, !dbg !93
  %cond17 = trunc i64 %gt.i6416 to i1, !dbg !93
  br i1 %cond17, label %then18, label %else19, !dbg !93

then18:                                           ; preds = %merge
  %call21 = call i64 @__vela_close(i64 %slot1), !dbg !93
  br label %merge20, !dbg !93

else19:                                           ; preds = %merge
  br label %merge20, !dbg !93

merge20:                                          ; preds = %else19, %then18
  %ifval22 = phi i64 [ %call21, %then18 ], [ 0, %else19 ], !dbg !93
  %h23 = load i64, ptr %h, align 8, !dbg !94, !tbaa !19
  %s.ptr24 = inttoptr i64 %h23 to ptr, !dbg !94
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 1, !dbg !94
  store i64 0, ptr %field25, align 8, !dbg !94
  %gt26 = icmp sgt i64 %slot3, 0, !dbg !94
  %gt.i6427 = zext i1 %gt26 to i64, !dbg !94
  %cond28 = trunc i64 %gt.i6427 to i1, !dbg !94
  br i1 %cond28, label %then29, label %else30, !dbg !94

then29:                                           ; preds = %merge20
  %call32 = call i64 @__vela_close(i64 %slot3), !dbg !94
  br label %merge31, !dbg !94

else30:                                           ; preds = %merge20
  br label %merge31, !dbg !94

merge31:                                          ; preds = %else30, %then29
  %ifval33 = phi i64 [ %call32, %then29 ], [ 0, %else30 ], !dbg !94
  %h34 = load i64, ptr %h, align 8, !dbg !95, !tbaa !19
  %s.ptr35 = inttoptr i64 %h34 to ptr, !dbg !95
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 3, !dbg !95
  store i64 0, ptr %field36, align 8, !dbg !95
  %gt37 = icmp sgt i64 %slot4, 0, !dbg !95
  %gt.i6438 = zext i1 %gt37 to i64, !dbg !95
  %cond39 = trunc i64 %gt.i6438 to i1, !dbg !95
  br i1 %cond39, label %then40, label %else41, !dbg !95

then40:                                           ; preds = %merge31
  %call43 = call i64 @__vela_close(i64 %slot4), !dbg !95
  br label %merge42, !dbg !95

else41:                                           ; preds = %merge31
  br label %merge42, !dbg !95

merge42:                                          ; preds = %else41, %then40
  %ifval44 = phi i64 [ %call43, %then40 ], [ 0, %else41 ], !dbg !95
  %h45 = load i64, ptr %h, align 8, !dbg !96, !tbaa !19
  %s.ptr46 = inttoptr i64 %h45 to ptr, !dbg !96
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 4, !dbg !96
  store i64 0, ptr %field47, align 8, !dbg !96
  ret i64 0, !dbg !96
}

define i64 @posix_spawner_kill(i64 %0, i64 %1) !dbg !97 {
entry:
  %h = alloca i64, align 8, !dbg !96
  store i64 %0, ptr %h, align 8, !dbg !96
  %shmem_size = alloca i64, align 8, !dbg !96
  store i64 %1, ptr %shmem_size, align 8, !dbg !96
  %h1 = load i64, ptr %h, align 8, !dbg !100, !tbaa !19
  %s.ptr = inttoptr i64 %h1 to ptr, !dbg !100
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !100
  %slot0 = load i64, ptr %field, align 8, !dbg !100
  %pid = alloca i64, align 8, !dbg !100
  store i64 %slot0, ptr %pid, align 8, !dbg !100
    #dbg_declare(ptr %pid, !99, !DIExpression(), !101)
  %gt = icmp sgt i64 %slot0, 0, !dbg !100
  %gt.i64 = zext i1 %gt to i64, !dbg !100
  %cond = trunc i64 %gt.i64 to i1, !dbg !100
  br i1 %cond, label %then, label %else, !dbg !100

then:                                             ; preds = %entry
  %call = call i64 @__vela_proc_kill(i64 %slot0, i64 15), !dbg !100
  %call2 = call i64 @__vela_proc_waitpid(i64 %slot0, i64 0), !dbg !100
  br label %merge, !dbg !100

else:                                             ; preds = %entry
  br label %merge, !dbg !100

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call2, %then ], [ 0, %else ], !dbg !100
  %h3 = load i64, ptr %h, align 8, !dbg !100, !tbaa !19
  %shmem_size4 = load i64, ptr %shmem_size, align 8, !dbg !100, !tbaa !19
  %call5 = call i64 @posix_release_handle_resources(i64 %h3, i64 %shmem_size4), !dbg !100
  %h6 = load i64, ptr %h, align 8, !dbg !102, !tbaa !19
  %s.ptr7 = inttoptr i64 %h6 to ptr, !dbg !102
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !102
  store i64 0, ptr %field8, align 8, !dbg !102
  ret i64 1, !dbg !103
}

define i64 @posix_spawner_release_resources(i64 %0, i64 %1) !dbg !104 {
entry:
  %h = alloca i64, align 8, !dbg !103
  store i64 %0, ptr %h, align 8, !dbg !103
  %shmem_size = alloca i64, align 8, !dbg !103
  store i64 %1, ptr %shmem_size, align 8, !dbg !103
  %h1 = load i64, ptr %h, align 8, !dbg !103, !tbaa !19
  %shmem_size2 = load i64, ptr %shmem_size, align 8, !dbg !103, !tbaa !19
  %call = call i64 @posix_release_handle_resources(i64 %h1, i64 %shmem_size2), !dbg !103
  %h3 = load i64, ptr %h, align 8, !dbg !105, !tbaa !19
  %s.ptr = inttoptr i64 %h3 to ptr, !dbg !105
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !105
  store i64 0, ptr %field, align 8, !dbg !105
  ret i64 1, !dbg !106
}

define i64 @posix_spawner_signal_worker(i64 %0, i64 %1) !dbg !107 {
entry:
  %h = alloca i64, align 8, !dbg !106
  store i64 %0, ptr %h, align 8, !dbg !106
  %val = alloca i64, align 8, !dbg !106
  store i64 %1, ptr %val, align 8, !dbg !106
  %h1 = load i64, ptr %h, align 8, !dbg !111, !tbaa !19
  %s.ptr = inttoptr i64 %h1 to ptr, !dbg !111
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !111
  %slot3 = load i64, ptr %field, align 8, !dbg !111
  %fd = alloca i64, align 8, !dbg !111
  store i64 %slot3, ptr %fd, align 8, !dbg !111
    #dbg_declare(ptr %fd, !109, !DIExpression(), !112)
  %eq = icmp eq i64 %slot3, 0, !dbg !111
  %eq.i64 = zext i1 %eq to i64, !dbg !111
  %cond = trunc i64 %eq.i64 to i1, !dbg !111
  br i1 %cond, label %then, label %else, !dbg !111

then:                                             ; preds = %entry
  ret i64 0, !dbg !113

else:                                             ; preds = %entry
  br label %merge, !dbg !113

merge:                                            ; preds = %else
  %val2 = load i64, ptr %val, align 8, !dbg !114, !tbaa !19
  %call = call i64 @__vela_eventfd_signal(i64 %slot3, i64 %val2), !dbg !114
  %r = alloca i64, align 8, !dbg !114
  store i64 %call, ptr %r, align 8, !dbg !114
    #dbg_declare(ptr %r, !110, !DIExpression(), !115)
  %lt = icmp slt i64 %call, 0, !dbg !114
  %lt.i64 = zext i1 %lt to i64, !dbg !114
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !114
  br i1 %cond3, label %then4, label %else5, !dbg !114

then4:                                            ; preds = %merge
  ret i64 0, !dbg !116

else5:                                            ; preds = %merge
  br label %merge6, !dbg !116

merge6:                                           ; preds = %else5
  ret i64 1, !dbg !117
}

define i64 @posix_spawner_wait_for_worker(i64 %0) !dbg !118 {
entry:
  %h = alloca i64, align 8, !dbg !117
  store i64 %0, ptr %h, align 8, !dbg !117
  %h1 = load i64, ptr %h, align 8, !dbg !121, !tbaa !19
  %s.ptr = inttoptr i64 %h1 to ptr, !dbg !121
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !121
  %slot4 = load i64, ptr %field, align 8, !dbg !121
  %fd = alloca i64, align 8, !dbg !121
  store i64 %slot4, ptr %fd, align 8, !dbg !121
    #dbg_declare(ptr %fd, !120, !DIExpression(), !122)
  %eq = icmp eq i64 %slot4, 0, !dbg !121
  %eq.i64 = zext i1 %eq to i64, !dbg !121
  %cond = trunc i64 %eq.i64 to i1, !dbg !121
  br i1 %cond, label %then, label %else, !dbg !121

then:                                             ; preds = %entry
  ret i64 -1, !dbg !123

else:                                             ; preds = %entry
  br label %merge, !dbg !123

merge:                                            ; preds = %else
  %call = call i64 @__vela_eventfd_wait(i64 %slot4), !dbg !124
  ret i64 %call, !dbg !124
}

define i64 @posix_spawner_signal_parent(i64 %0, i64 %1) !dbg !125 {
entry:
  %h = alloca i64, align 8, !dbg !124
  store i64 %0, ptr %h, align 8, !dbg !124
  %val = alloca i64, align 8, !dbg !124
  store i64 %1, ptr %val, align 8, !dbg !124
  %h1 = load i64, ptr %h, align 8, !dbg !129, !tbaa !19
  %s.ptr = inttoptr i64 %h1 to ptr, !dbg !129
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !129
  %slot4 = load i64, ptr %field, align 8, !dbg !129
  %fd = alloca i64, align 8, !dbg !129
  store i64 %slot4, ptr %fd, align 8, !dbg !129
    #dbg_declare(ptr %fd, !127, !DIExpression(), !130)
  %eq = icmp eq i64 %slot4, 0, !dbg !129
  %eq.i64 = zext i1 %eq to i64, !dbg !129
  %cond = trunc i64 %eq.i64 to i1, !dbg !129
  br i1 %cond, label %then, label %else, !dbg !129

then:                                             ; preds = %entry
  ret i64 0, !dbg !131

else:                                             ; preds = %entry
  br label %merge, !dbg !131

merge:                                            ; preds = %else
  %val2 = load i64, ptr %val, align 8, !dbg !132, !tbaa !19
  %call = call i64 @__vela_eventfd_signal(i64 %slot4, i64 %val2), !dbg !132
  %r = alloca i64, align 8, !dbg !132
  store i64 %call, ptr %r, align 8, !dbg !132
    #dbg_declare(ptr %r, !128, !DIExpression(), !133)
  %lt = icmp slt i64 %call, 0, !dbg !132
  %lt.i64 = zext i1 %lt to i64, !dbg !132
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !132
  br i1 %cond3, label %then4, label %else5, !dbg !132

then4:                                            ; preds = %merge
  ret i64 0, !dbg !134

else5:                                            ; preds = %merge
  br label %merge6, !dbg !134

merge6:                                           ; preds = %else5
  ret i64 1, !dbg !135
}

define i64 @posix_spawner_wait_for_parent(i64 %0) !dbg !136 {
entry:
  %h = alloca i64, align 8, !dbg !135
  store i64 %0, ptr %h, align 8, !dbg !135
  %h1 = load i64, ptr %h, align 8, !dbg !139, !tbaa !19
  %s.ptr = inttoptr i64 %h1 to ptr, !dbg !139
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !139
  %slot3 = load i64, ptr %field, align 8, !dbg !139
  %fd = alloca i64, align 8, !dbg !139
  store i64 %slot3, ptr %fd, align 8, !dbg !139
    #dbg_declare(ptr %fd, !138, !DIExpression(), !140)
  %eq = icmp eq i64 %slot3, 0, !dbg !139
  %eq.i64 = zext i1 %eq to i64, !dbg !139
  %cond = trunc i64 %eq.i64 to i1, !dbg !139
  br i1 %cond, label %then, label %else, !dbg !139

then:                                             ; preds = %entry
  ret i64 -1, !dbg !141

else:                                             ; preds = %entry
  br label %merge, !dbg !141

merge:                                            ; preds = %else
  %call = call i64 @__vela_eventfd_wait(i64 %slot3), !dbg !142
  ret i64 %call, !dbg !142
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
!19 = !{!20, !20, i64 0}
!20 = !{!"vela_i64", !21, i64 0}
!21 = !{!"omnipotent_char", !22, i64 0}
!22 = !{!"Vela TBAA"}
!23 = !DILocation(line: 59, column: 13, scope: !2)
!24 = !DILocation(line: 60, column: 13, scope: !2)
!25 = !DILocation(line: 61, column: 13, scope: !2)
!26 = !DILocation(line: 62, column: 13, scope: !2)
!27 = !DILocation(line: 64, column: 9, scope: !2)
!28 = !DILocation(line: 66, column: 5, scope: !2)
!29 = !DILocation(line: 66, scope: !2)
!30 = !DILocation(line: 69, column: 5, scope: !2)
!31 = !DILocation(line: 69, scope: !2)
!32 = !DILocation(line: 70, column: 21, scope: !2)
!33 = !DILocation(line: 71, column: 5, scope: !2)
!34 = !DILocation(line: 71, scope: !2)
!35 = !DILocation(line: 72, column: 41, scope: !2)
!36 = !DILocation(line: 75, column: 5, scope: !2)
!37 = !DILocation(line: 75, scope: !2)
!38 = !DILocation(line: 78, column: 9, scope: !2)
!39 = !DILocation(line: 82, column: 5, scope: !2)
!40 = !DILocation(line: 82, scope: !2)
!41 = !DILocation(line: 85, column: 9, scope: !2)
!42 = !DILocation(line: 89, column: 5, scope: !2)
!43 = !DILocation(line: 89, scope: !2)
!44 = !DILocation(line: 93, column: 9, scope: !2)
!45 = !DILocation(line: 95, column: 5, scope: !2)
!46 = !DILocation(line: 95, scope: !2)
!47 = !DILocation(line: 99, column: 9, scope: !2)
!48 = !DILocation(line: 101, column: 5, scope: !2)
!49 = !DILocation(line: 101, scope: !2)
!50 = !DILocation(line: 106, column: 9, scope: !2)
!51 = !DILocation(line: 108, column: 5, scope: !2)
!52 = !DILocation(line: 108, scope: !2)
!53 = !DILocation(line: 113, column: 9, scope: !2)
!54 = !DILocation(line: 117, column: 5, scope: !2)
!55 = !DILocation(line: 117, scope: !2)
!56 = !DILocation(line: 123, column: 9, scope: !2)
!57 = !DILocation(line: 129, column: 5, scope: !2)
!58 = !DILocation(line: 129, scope: !2)
!59 = !DILocation(line: 135, column: 9, scope: !2)
!60 = !DILocation(line: 144, column: 9, scope: !2)
!61 = !DILocation(line: 148, column: 13, scope: !2)
!62 = !DILocation(line: 149, column: 13, scope: !2)
!63 = !DILocation(line: 150, column: 13, scope: !2)
!64 = !DILocation(line: 151, column: 13, scope: !2)
!65 = !DILocation(line: 152, column: 13, scope: !2)
!66 = !DILocation(line: 153, column: 5, scope: !2)
!67 = distinct !DISubprogram(name: "posix_spawn_child_setup", linkageName: "posix_spawn_child_setup", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !68)
!68 = !{!69, !70, !71}
!69 = !DILocalVariable(name: "max_mem", scope: !67, file: !1, line: 172, type: !7)
!70 = !DILocalVariable(name: "max_cpu", scope: !67, file: !1, line: 173, type: !7)
!71 = !DILocalVariable(name: "argv", scope: !67, file: !1, line: 201, type: !7)
!72 = !DILocation(line: 172, column: 5, scope: !67)
!73 = !DILocation(line: 172, scope: !67)
!74 = !DILocation(line: 173, column: 5, scope: !67)
!75 = !DILocation(line: 173, scope: !67)
!76 = !DILocation(line: 201, column: 9, scope: !67)
!77 = !DILocation(line: 201, scope: !67)
!78 = !DILocation(line: 210, column: 5, scope: !67)
!79 = distinct !DISubprogram(name: "posix_release_handle_resources", linkageName: "posix_release_handle_resources", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !80)
!80 = !{!81, !82, !83, !84}
!81 = !DILocalVariable(name: "shmem_addr", scope: !79, file: !1, line: 229, type: !7)
!82 = !DILocalVariable(name: "shmem_fd", scope: !79, file: !1, line: 230, type: !7)
!83 = !DILocalVariable(name: "p2w", scope: !79, file: !1, line: 231, type: !7)
!84 = !DILocalVariable(name: "w2p", scope: !79, file: !1, line: 232, type: !7)
!85 = !DILocation(line: 229, column: 5, scope: !79)
!86 = !DILocation(line: 229, scope: !79)
!87 = !DILocation(line: 230, column: 5, scope: !79)
!88 = !DILocation(line: 230, scope: !79)
!89 = !DILocation(line: 231, column: 5, scope: !79)
!90 = !DILocation(line: 231, scope: !79)
!91 = !DILocation(line: 232, column: 5, scope: !79)
!92 = !DILocation(line: 232, scope: !79)
!93 = !DILocation(line: 235, column: 13, scope: !79)
!94 = !DILocation(line: 237, column: 13, scope: !79)
!95 = !DILocation(line: 239, column: 13, scope: !79)
!96 = !DILocation(line: 241, column: 13, scope: !79)
!97 = distinct !DISubprogram(name: "posix_spawner_kill", linkageName: "posix_spawner_kill", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !98)
!98 = !{!99}
!99 = !DILocalVariable(name: "pid", scope: !97, file: !1, line: 250, type: !7)
!100 = !DILocation(line: 250, column: 5, scope: !97)
!101 = !DILocation(line: 250, scope: !97)
!102 = !DILocation(line: 256, column: 13, scope: !97)
!103 = !DILocation(line: 257, column: 5, scope: !97)
!104 = distinct !DISubprogram(name: "posix_spawner_release_resources", linkageName: "posix_spawner_release_resources", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!105 = !DILocation(line: 268, column: 13, scope: !104)
!106 = !DILocation(line: 269, column: 5, scope: !104)
!107 = distinct !DISubprogram(name: "posix_spawner_signal_worker", linkageName: "posix_spawner_signal_worker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !108)
!108 = !{!109, !110}
!109 = !DILocalVariable(name: "fd", scope: !107, file: !1, line: 277, type: !7)
!110 = !DILocalVariable(name: "r", scope: !107, file: !1, line: 279, type: !7)
!111 = !DILocation(line: 277, column: 5, scope: !107)
!112 = !DILocation(line: 277, scope: !107)
!113 = !DILocation(line: 278, column: 18, scope: !107)
!114 = !DILocation(line: 279, column: 5, scope: !107)
!115 = !DILocation(line: 279, scope: !107)
!116 = !DILocation(line: 280, column: 16, scope: !107)
!117 = !DILocation(line: 281, column: 5, scope: !107)
!118 = distinct !DISubprogram(name: "posix_spawner_wait_for_worker", linkageName: "posix_spawner_wait_for_worker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !119)
!119 = !{!120}
!120 = !DILocalVariable(name: "fd", scope: !118, file: !1, line: 285, type: !7)
!121 = !DILocation(line: 285, column: 5, scope: !118)
!122 = !DILocation(line: 285, scope: !118)
!123 = !DILocation(line: 286, column: 18, scope: !118)
!124 = !DILocation(line: 287, column: 5, scope: !118)
!125 = distinct !DISubprogram(name: "posix_spawner_signal_parent", linkageName: "posix_spawner_signal_parent", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !126)
!126 = !{!127, !128}
!127 = !DILocalVariable(name: "fd", scope: !125, file: !1, line: 291, type: !7)
!128 = !DILocalVariable(name: "r", scope: !125, file: !1, line: 293, type: !7)
!129 = !DILocation(line: 291, column: 5, scope: !125)
!130 = !DILocation(line: 291, scope: !125)
!131 = !DILocation(line: 292, column: 18, scope: !125)
!132 = !DILocation(line: 293, column: 5, scope: !125)
!133 = !DILocation(line: 293, scope: !125)
!134 = !DILocation(line: 294, column: 16, scope: !125)
!135 = !DILocation(line: 295, column: 5, scope: !125)
!136 = distinct !DISubprogram(name: "posix_spawner_wait_for_parent", linkageName: "posix_spawner_wait_for_parent", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !137)
!137 = !{!138}
!138 = !DILocalVariable(name: "fd", scope: !136, file: !1, line: 299, type: !7)
!139 = !DILocation(line: 299, column: 5, scope: !136)
!140 = !DILocation(line: 299, scope: !136)
!141 = !DILocation(line: 300, column: 18, scope: !136)
!142 = !DILocation(line: 301, column: 5, scope: !136)
