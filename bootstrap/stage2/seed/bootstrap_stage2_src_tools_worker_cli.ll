; ModuleID = 'bootstrap/stage2/src/tools/worker/cli.vl'
source_filename = "bootstrap/stage2/src/tools/worker/cli.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [134 x i8] }> <{ i64 133, [134 x i8] c"usage: vela worker serve --port N --velac PATH [--workdir DIR] [--bind any|loopback] [--max-requests N] [--cache-dir DIR] [--verbose]\00" }>
@.vstr.1 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"serve\00" }>
@.vstr.2 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"vela worker: unknown subcommand: \00" }>
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.6 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--port\00" }>
@.vstr.7 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"vela worker: --port requires an argument\00" }>
@.vstr.8 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"vela worker: invalid --port value\00" }>
@.vstr.9 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"--velac\00" }>
@.vstr.10 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"vela worker: --velac requires an argument\00" }>
@.vstr.11 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"--workdir\00" }>
@.vstr.12 = internal constant <{ i64, [44 x i8] }> <{ i64 43, [44 x i8] c"vela worker: --workdir requires an argument\00" }>
@.vstr.13 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"--cache-dir\00" }>
@.vstr.14 = internal constant <{ i64, [46 x i8] }> <{ i64 45, [46 x i8] c"vela worker: --cache-dir requires an argument\00" }>
@.vstr.15 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--bind\00" }>
@.vstr.16 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"vela worker: --bind requires an argument\00" }>
@.vstr.17 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"any\00" }>
@.vstr.18 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"loopback\00" }>
@.vstr.19 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"vela worker: invalid --bind value: \00" }>
@.vstr.20 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"--max-requests\00" }>
@.vstr.21 = internal constant <{ i64, [49 x i8] }> <{ i64 48, [49 x i8] c"vela worker: --max-requests requires an argument\00" }>
@.vstr.22 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"vela worker: invalid --max-requests value\00" }>
@.vstr.23 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"--verbose\00" }>
@.vstr.24 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"vela worker: unknown flag: \00" }>
@.vstr.25 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"vela worker: --port is required\00" }>
@.vstr.26 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.27 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"vela worker: --velac is required\00" }>
@.vstr.28 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.29 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"/tmp/vela-worker-\00" }>
@.vstr.30 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c" request(s)\00" }>
@.vstr.31 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"worker: handled \00" }>
@.vstr.32 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.33 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"worker: cache hits=\00" }>
@.vstr.34 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" misses=\00" }>

declare i64 @__vela_get_argc()

declare i64 @__vela_get_arg_cstr(i64)

declare i64 @__libc_exit(i64)

declare i64 @eprintln(i64)

declare i64 @println(i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_i64_to_string(i64)

define internal i64 @worker_make_arg_string(i64 %0) !dbg !2 {
entry:
  %i = alloca i64, align 8
  store i64 %0, ptr %i, align 8
  %i1 = load i64, ptr %i, align 8, !dbg !5, !tbaa !6
  %call = call i64 @__vela_get_arg_cstr(i64 %i1), !dbg !5
  ret i64 %call, !dbg !5
}

define internal i64 @worker_arg_to_i64(i64 %0) !dbg !10 {
entry:
  %s = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %s, align 8, !dbg !5
  %v = alloca i64, align 8, !dbg !17
  store i64 0, ptr %v, align 8, !dbg !17, !tbaa !6
    #dbg_declare(ptr %v, !12, !DIExpression(), !18)
  %s1 = load i64, ptr %s, align 8, !dbg !19, !tbaa !6
  %call = call i64 @len(i64 %s1), !dbg !19
  %n = alloca i64, align 8, !dbg !19
  store i64 %call, ptr %n, align 8, !dbg !19
    #dbg_declare(ptr %n, !14, !DIExpression(), !20)
  %eq = icmp eq i64 %call, 0, !dbg !19
  %eq.i64 = zext i1 %eq to i64, !dbg !19
  %cond = trunc i64 %eq.i64 to i1, !dbg !19
  br i1 %cond, label %then, label %else, !dbg !19

then:                                             ; preds = %entry
  ret i64 -1, !dbg !21

else:                                             ; preds = %entry
  br label %merge, !dbg !21

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !22
  store i64 0, ptr %i, align 8, !dbg !22, !tbaa !6
    #dbg_declare(ptr %i, !15, !DIExpression(), !23)
  br label %while.cond, !dbg !24

while.cond:                                       ; preds = %merge15, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !24, !tbaa !6
  %lt = icmp slt i64 %i2, %call, !dbg !24
  %lt.i64 = zext i1 %lt to i64, !dbg !24
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !24
  br i1 %cond3, label %while.body, label %while.end, !dbg !24

while.body:                                       ; preds = %while.cond
  %s4 = load i64, ptr %s, align 8, !dbg !25, !tbaa !6
  %i5 = load i64, ptr %i, align 8, !dbg !25, !tbaa !6
  %chr = call i64 @byte_at(i64 %s4, i64 %i5), !dbg !25
  %c = alloca i64, align 8, !dbg !25
  store i64 %chr, ptr %c, align 8, !dbg !25
    #dbg_declare(ptr %c, !16, !DIExpression(), !26)
  %lt6 = icmp slt i64 %chr, 48, !dbg !25
  %lt.i647 = zext i1 %lt6 to i64, !dbg !25
  %cond8 = trunc i64 %lt.i647 to i1, !dbg !25
  br i1 %cond8, label %then9, label %else10, !dbg !25

while.end:                                        ; preds = %while.cond
  %v19 = load i64, ptr %v, align 8, !dbg !27, !tbaa !6
  ret i64 %v19, !dbg !27

then9:                                            ; preds = %while.body
  ret i64 -1, !dbg !28

else10:                                           ; preds = %while.body
  br label %merge11, !dbg !28

merge11:                                          ; preds = %else10
  %gt = icmp sgt i64 %chr, 57, !dbg !28
  %gt.i64 = zext i1 %gt to i64, !dbg !28
  %cond12 = trunc i64 %gt.i64 to i1, !dbg !28
  br i1 %cond12, label %then13, label %else14, !dbg !28

then13:                                           ; preds = %merge11
  ret i64 -1, !dbg !29

else14:                                           ; preds = %merge11
  br label %merge15, !dbg !29

merge15:                                          ; preds = %else14
  %v16 = load i64, ptr %v, align 8, !dbg !30, !tbaa !6
  %mul = mul i64 %v16, 10, !dbg !30
  %sub = sub i64 %chr, 48, !dbg !30
  %add = add i64 %mul, %sub, !dbg !30
  store i64 %add, ptr %v, align 8, !dbg !30, !tbaa !6
  %i17 = load i64, ptr %i, align 8, !dbg !31, !tbaa !6
  %add18 = add i64 %i17, 1, !dbg !31
  store i64 %add18, ptr %i, align 8, !dbg !31, !tbaa !6
  br label %while.cond, !dbg !31
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define internal i64 @worker_print_usage() !dbg !32 {
entry:
  %call = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [134 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !27
  ret i64 %call, !dbg !27
}

define internal i64 @worker_die(i64 %0) !dbg !33 {
entry:
  %msg = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %msg, align 8, !dbg !27
  %msg1 = load i64, ptr %msg, align 8, !dbg !27, !tbaa !6
  %call = call i64 @eprintln(i64 %msg1), !dbg !27
  %call2 = call i64 @worker_print_usage(), !dbg !27
  %call3 = call i64 @__libc_exit(i64 1), !dbg !27
  ret i64 %call3, !dbg !27
}

define i64 @run_worker(i64 %0) !dbg !34 {
entry:
  %argc = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %argc, align 8, !dbg !27
  %argc1 = load i64, ptr %argc, align 8, !dbg !27, !tbaa !6
  %lt = icmp slt i64 %argc1, 3, !dbg !27
  %lt.i64 = zext i1 %lt to i64, !dbg !27
  %cond = trunc i64 %lt.i64 to i1, !dbg !27
  br i1 %cond, label %then, label %else, !dbg !27

then:                                             ; preds = %entry
  %call = call i64 @worker_print_usage(), !dbg !27
  %call2 = call i64 @__libc_exit(i64 1), !dbg !27
  br label %merge, !dbg !27

else:                                             ; preds = %entry
  br label %merge, !dbg !27

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call2, %then ], [ 0, %else ], !dbg !27
  %call3 = call i64 @worker_make_arg_string(i64 2), !dbg !54
  %sub = alloca i64, align 8, !dbg !54
  store i64 %call3, ptr %sub, align 8, !dbg !54
    #dbg_declare(ptr %sub, !36, !DIExpression(), !55)
  %streq = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !54
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !54
  %strne = zext i1 %strne.cmp to i64, !dbg !54
  %cond4 = trunc i64 %strne to i1, !dbg !54
  br i1 %cond4, label %then5, label %else6, !dbg !54

then5:                                            ; preds = %merge
  %call8 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %call3), !dbg !54
  %call9 = call i64 @eprintln(i64 %call8), !dbg !54
  %call10 = call i64 @worker_print_usage(), !dbg !54
  %call11 = call i64 @__libc_exit(i64 1), !dbg !54
  br label %merge7, !dbg !54

else6:                                            ; preds = %merge
  br label %merge7, !dbg !54

merge7:                                           ; preds = %else6, %then5
  %ifval12 = phi i64 [ %call11, %then5 ], [ 0, %else6 ], !dbg !54
  %port = alloca i64, align 8, !dbg !56
  store i64 -1, ptr %port, align 8, !dbg !56, !tbaa !6
    #dbg_declare(ptr %port, !37, !DIExpression(), !57)
  %velac_path = alloca i64, align 8, !dbg !58
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %velac_path, align 8, !dbg !58, !tbaa !6
    #dbg_declare(ptr %velac_path, !38, !DIExpression(), !59)
  %workdir = alloca i64, align 8, !dbg !60
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %workdir, align 8, !dbg !60, !tbaa !6
    #dbg_declare(ptr %workdir, !39, !DIExpression(), !61)
  %cache_dir = alloca i64, align 8, !dbg !62
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %cache_dir, align 8, !dbg !62, !tbaa !6
    #dbg_declare(ptr %cache_dir, !40, !DIExpression(), !63)
  %bind_loopback = alloca i64, align 8, !dbg !64
  store i64 1, ptr %bind_loopback, align 8, !dbg !64, !tbaa !6
    #dbg_declare(ptr %bind_loopback, !41, !DIExpression(), !65)
  %max_requests = alloca i64, align 8, !dbg !66
  store i64 0, ptr %max_requests, align 8, !dbg !66, !tbaa !6
    #dbg_declare(ptr %max_requests, !42, !DIExpression(), !67)
  %verbose = alloca i64, align 8, !dbg !68
  store i64 0, ptr %verbose, align 8, !dbg !68, !tbaa !6
    #dbg_declare(ptr %verbose, !43, !DIExpression(), !69)
  %i = alloca i64, align 8, !dbg !70
  store i64 3, ptr %i, align 8, !dbg !70, !tbaa !6
    #dbg_declare(ptr %i, !44, !DIExpression(), !71)
  br label %while.cond, !dbg !72

while.cond:                                       ; preds = %merge192, %then190, %merge181, %merge141, %merge108, %merge85, %merge62, %merge43, %merge7
  %i13 = load i64, ptr %i, align 8, !dbg !72, !tbaa !6
  %argc14 = load i64, ptr %argc, align 8, !dbg !72, !tbaa !6
  %lt15 = icmp slt i64 %i13, %argc14, !dbg !72
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !72
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !72
  br i1 %cond17, label %while.body, label %while.end, !dbg !72

while.body:                                       ; preds = %while.cond
  %i18 = load i64, ptr %i, align 8, !dbg !73, !tbaa !6
  %call19 = call i64 @worker_make_arg_string(i64 %i18), !dbg !73
  %arg = alloca i64, align 8, !dbg !73
  store i64 %call19, ptr %arg, align 8, !dbg !73
    #dbg_declare(ptr %arg, !45, !DIExpression(), !74)
  %streq20 = call i64 @str_eq(i64 %call19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !73
  %cond21 = trunc i64 %streq20 to i1, !dbg !73
  br i1 %cond21, label %then22, label %else23, !dbg !73

while.end:                                        ; preds = %while.cond
  %port199 = load i64, ptr %port, align 8, !dbg !75, !tbaa !6
  %lt200 = icmp slt i64 %port199, 0, !dbg !75
  %lt.i64201 = zext i1 %lt200 to i64, !dbg !75
  %cond202 = trunc i64 %lt.i64201 to i1, !dbg !75
  br i1 %cond202, label %then203, label %else204, !dbg !75

then22:                                           ; preds = %while.body
  %i25 = load i64, ptr %i, align 8, !dbg !73, !tbaa !6
  %add = add i64 %i25, 1, !dbg !73
  %argc26 = load i64, ptr %argc, align 8, !dbg !73, !tbaa !6
  %ge = icmp sge i64 %add, %argc26, !dbg !73
  %ge.i64 = zext i1 %ge to i64, !dbg !73
  %cond27 = trunc i64 %ge.i64 to i1, !dbg !73
  br i1 %cond27, label %then28, label %else29, !dbg !73

else23:                                           ; preds = %while.body
  br label %merge24, !dbg !76

merge24:                                          ; preds = %else23, %post.cont
  %ifval48 = phi i64 [ 0, %post.cont ], [ 0, %else23 ], !dbg !76
  %streq49 = call i64 @str_eq(i64 %call19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !76
  %cond50 = trunc i64 %streq49 to i1, !dbg !76
  br i1 %cond50, label %then51, label %else52, !dbg !76

then28:                                           ; preds = %then22
  %call31 = call i64 @worker_die(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !73
  br label %merge30, !dbg !73

else29:                                           ; preds = %then22
  br label %merge30, !dbg !73

merge30:                                          ; preds = %else29, %then28
  %ifval32 = phi i64 [ %call31, %then28 ], [ 0, %else29 ], !dbg !73
  %i33 = load i64, ptr %i, align 8, !dbg !77, !tbaa !6
  %add34 = add i64 %i33, 1, !dbg !77
  %call35 = call i64 @worker_make_arg_string(i64 %add34), !dbg !77
  %call36 = call i64 @worker_arg_to_i64(i64 %call35), !dbg !77
  store i64 %call36, ptr %port, align 8, !dbg !77, !tbaa !6
  %port37 = load i64, ptr %port, align 8, !dbg !77, !tbaa !6
  %lt38 = icmp slt i64 %port37, 0, !dbg !77
  %lt.i6439 = zext i1 %lt38 to i64, !dbg !77
  %cond40 = trunc i64 %lt.i6439 to i1, !dbg !77
  br i1 %cond40, label %then41, label %else42, !dbg !77

then41:                                           ; preds = %merge30
  %call44 = call i64 @worker_die(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !77
  br label %merge43, !dbg !77

else42:                                           ; preds = %merge30
  br label %merge43, !dbg !77

merge43:                                          ; preds = %else42, %then41
  %ifval45 = phi i64 [ %call44, %then41 ], [ 0, %else42 ], !dbg !77
  %i46 = load i64, ptr %i, align 8, !dbg !78, !tbaa !6
  %add47 = add i64 %i46, 2, !dbg !78
  store i64 %add47, ptr %i, align 8, !dbg !78, !tbaa !6
  br label %while.cond, !dbg !76

post.cont:                                        ; No predecessors!
  br label %merge24, !dbg !76

then51:                                           ; preds = %merge24
  %i54 = load i64, ptr %i, align 8, !dbg !76, !tbaa !6
  %add55 = add i64 %i54, 1, !dbg !76
  %argc56 = load i64, ptr %argc, align 8, !dbg !76, !tbaa !6
  %ge57 = icmp sge i64 %add55, %argc56, !dbg !76
  %ge.i6458 = zext i1 %ge57 to i64, !dbg !76
  %cond59 = trunc i64 %ge.i6458 to i1, !dbg !76
  br i1 %cond59, label %then60, label %else61, !dbg !76

else52:                                           ; preds = %merge24
  br label %merge53, !dbg !79

merge53:                                          ; preds = %else52, %post.cont70
  %ifval71 = phi i64 [ 0, %post.cont70 ], [ 0, %else52 ], !dbg !79
  %streq72 = call i64 @str_eq(i64 %call19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !79
  %cond73 = trunc i64 %streq72 to i1, !dbg !79
  br i1 %cond73, label %then74, label %else75, !dbg !79

then60:                                           ; preds = %then51
  %call63 = call i64 @worker_die(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !76
  br label %merge62, !dbg !76

else61:                                           ; preds = %then51
  br label %merge62, !dbg !76

merge62:                                          ; preds = %else61, %then60
  %ifval64 = phi i64 [ %call63, %then60 ], [ 0, %else61 ], !dbg !76
  %i65 = load i64, ptr %i, align 8, !dbg !80, !tbaa !6
  %add66 = add i64 %i65, 1, !dbg !80
  %call67 = call i64 @worker_make_arg_string(i64 %add66), !dbg !80
  store i64 %call67, ptr %velac_path, align 8, !dbg !80, !tbaa !6
  %i68 = load i64, ptr %i, align 8, !dbg !81, !tbaa !6
  %add69 = add i64 %i68, 2, !dbg !81
  store i64 %add69, ptr %i, align 8, !dbg !81, !tbaa !6
  br label %while.cond, !dbg !79

post.cont70:                                      ; No predecessors!
  br label %merge53, !dbg !79

then74:                                           ; preds = %merge53
  %i77 = load i64, ptr %i, align 8, !dbg !79, !tbaa !6
  %add78 = add i64 %i77, 1, !dbg !79
  %argc79 = load i64, ptr %argc, align 8, !dbg !79, !tbaa !6
  %ge80 = icmp sge i64 %add78, %argc79, !dbg !79
  %ge.i6481 = zext i1 %ge80 to i64, !dbg !79
  %cond82 = trunc i64 %ge.i6481 to i1, !dbg !79
  br i1 %cond82, label %then83, label %else84, !dbg !79

else75:                                           ; preds = %merge53
  br label %merge76, !dbg !82

merge76:                                          ; preds = %else75, %post.cont93
  %ifval94 = phi i64 [ 0, %post.cont93 ], [ 0, %else75 ], !dbg !82
  %streq95 = call i64 @str_eq(i64 %call19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !82
  %cond96 = trunc i64 %streq95 to i1, !dbg !82
  br i1 %cond96, label %then97, label %else98, !dbg !82

then83:                                           ; preds = %then74
  %call86 = call i64 @worker_die(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !79
  br label %merge85, !dbg !79

else84:                                           ; preds = %then74
  br label %merge85, !dbg !79

merge85:                                          ; preds = %else84, %then83
  %ifval87 = phi i64 [ %call86, %then83 ], [ 0, %else84 ], !dbg !79
  %i88 = load i64, ptr %i, align 8, !dbg !83, !tbaa !6
  %add89 = add i64 %i88, 1, !dbg !83
  %call90 = call i64 @worker_make_arg_string(i64 %add89), !dbg !83
  store i64 %call90, ptr %workdir, align 8, !dbg !83, !tbaa !6
  %i91 = load i64, ptr %i, align 8, !dbg !84, !tbaa !6
  %add92 = add i64 %i91, 2, !dbg !84
  store i64 %add92, ptr %i, align 8, !dbg !84, !tbaa !6
  br label %while.cond, !dbg !82

post.cont93:                                      ; No predecessors!
  br label %merge76, !dbg !82

then97:                                           ; preds = %merge76
  %i100 = load i64, ptr %i, align 8, !dbg !82, !tbaa !6
  %add101 = add i64 %i100, 1, !dbg !82
  %argc102 = load i64, ptr %argc, align 8, !dbg !82, !tbaa !6
  %ge103 = icmp sge i64 %add101, %argc102, !dbg !82
  %ge.i64104 = zext i1 %ge103 to i64, !dbg !82
  %cond105 = trunc i64 %ge.i64104 to i1, !dbg !82
  br i1 %cond105, label %then106, label %else107, !dbg !82

else98:                                           ; preds = %merge76
  br label %merge99, !dbg !85

merge99:                                          ; preds = %else98, %post.cont116
  %ifval117 = phi i64 [ 0, %post.cont116 ], [ 0, %else98 ], !dbg !85
  %streq118 = call i64 @str_eq(i64 %call19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !85
  %cond119 = trunc i64 %streq118 to i1, !dbg !85
  br i1 %cond119, label %then120, label %else121, !dbg !85

then106:                                          ; preds = %then97
  %call109 = call i64 @worker_die(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !82
  br label %merge108, !dbg !82

else107:                                          ; preds = %then97
  br label %merge108, !dbg !82

merge108:                                         ; preds = %else107, %then106
  %ifval110 = phi i64 [ %call109, %then106 ], [ 0, %else107 ], !dbg !82
  %i111 = load i64, ptr %i, align 8, !dbg !86, !tbaa !6
  %add112 = add i64 %i111, 1, !dbg !86
  %call113 = call i64 @worker_make_arg_string(i64 %add112), !dbg !86
  store i64 %call113, ptr %cache_dir, align 8, !dbg !86, !tbaa !6
  %i114 = load i64, ptr %i, align 8, !dbg !87, !tbaa !6
  %add115 = add i64 %i114, 2, !dbg !87
  store i64 %add115, ptr %i, align 8, !dbg !87, !tbaa !6
  br label %while.cond, !dbg !85

post.cont116:                                     ; No predecessors!
  br label %merge99, !dbg !85

then120:                                          ; preds = %merge99
  %i123 = load i64, ptr %i, align 8, !dbg !85, !tbaa !6
  %add124 = add i64 %i123, 1, !dbg !85
  %argc125 = load i64, ptr %argc, align 8, !dbg !85, !tbaa !6
  %ge126 = icmp sge i64 %add124, %argc125, !dbg !85
  %ge.i64127 = zext i1 %ge126 to i64, !dbg !85
  %cond128 = trunc i64 %ge.i64127 to i1, !dbg !85
  br i1 %cond128, label %then129, label %else130, !dbg !85

else121:                                          ; preds = %merge99
  br label %merge122, !dbg !88

merge122:                                         ; preds = %else121, %post.cont153
  %ifval154 = phi i64 [ 0, %post.cont153 ], [ 0, %else121 ], !dbg !88
  %streq155 = call i64 @str_eq(i64 %call19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !88
  %cond156 = trunc i64 %streq155 to i1, !dbg !88
  br i1 %cond156, label %then157, label %else158, !dbg !88

then129:                                          ; preds = %then120
  %call132 = call i64 @worker_die(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !85
  br label %merge131, !dbg !85

else130:                                          ; preds = %then120
  br label %merge131, !dbg !85

merge131:                                         ; preds = %else130, %then129
  %ifval133 = phi i64 [ %call132, %then129 ], [ 0, %else130 ], !dbg !85
  %i134 = load i64, ptr %i, align 8, !dbg !89, !tbaa !6
  %add135 = add i64 %i134, 1, !dbg !89
  %call136 = call i64 @worker_make_arg_string(i64 %add135), !dbg !89
  %v = alloca i64, align 8, !dbg !89
  store i64 %call136, ptr %v, align 8, !dbg !89
    #dbg_declare(ptr %v, !46, !DIExpression(), !90)
  %streq137 = call i64 @str_eq(i64 %call136, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !89
  %cond138 = trunc i64 %streq137 to i1, !dbg !89
  br i1 %cond138, label %then139, label %else140, !dbg !89

then139:                                          ; preds = %merge131
  store i64 0, ptr %bind_loopback, align 8, !dbg !91, !tbaa !6
  br label %merge141, !dbg !91

else140:                                          ; preds = %merge131
  %streq142 = call i64 @str_eq(i64 %call136, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !91
  %cond143 = trunc i64 %streq142 to i1, !dbg !91
  br i1 %cond143, label %then144, label %else145, !dbg !91

merge141:                                         ; preds = %merge146, %then139
  %ifval150 = phi i64 [ 0, %then139 ], [ %ifval149, %merge146 ], !dbg !92
  %i151 = load i64, ptr %i, align 8, !dbg !93, !tbaa !6
  %add152 = add i64 %i151, 2, !dbg !93
  store i64 %add152, ptr %i, align 8, !dbg !93, !tbaa !6
  br label %while.cond, !dbg !88

then144:                                          ; preds = %else140
  store i64 1, ptr %bind_loopback, align 8, !dbg !92, !tbaa !6
  br label %merge146, !dbg !92

else145:                                          ; preds = %else140
  %call147 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), i64 %call136), !dbg !92
  %call148 = call i64 @worker_die(i64 %call147), !dbg !92
  br label %merge146, !dbg !92

merge146:                                         ; preds = %else145, %then144
  %ifval149 = phi i64 [ 1, %then144 ], [ %call148, %else145 ], !dbg !92
  br label %merge141, !dbg !92

post.cont153:                                     ; No predecessors!
  br label %merge122, !dbg !88

then157:                                          ; preds = %merge122
  %i160 = load i64, ptr %i, align 8, !dbg !88, !tbaa !6
  %add161 = add i64 %i160, 1, !dbg !88
  %argc162 = load i64, ptr %argc, align 8, !dbg !88, !tbaa !6
  %ge163 = icmp sge i64 %add161, %argc162, !dbg !88
  %ge.i64164 = zext i1 %ge163 to i64, !dbg !88
  %cond165 = trunc i64 %ge.i64164 to i1, !dbg !88
  br i1 %cond165, label %then166, label %else167, !dbg !88

else158:                                          ; preds = %merge122
  br label %merge159, !dbg !94

merge159:                                         ; preds = %else158, %post.cont186
  %ifval187 = phi i64 [ 0, %post.cont186 ], [ 0, %else158 ], !dbg !94
  %streq188 = call i64 @str_eq(i64 %call19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !94
  %cond189 = trunc i64 %streq188 to i1, !dbg !94
  br i1 %cond189, label %then190, label %else191, !dbg !94

then166:                                          ; preds = %then157
  %call169 = call i64 @worker_die(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !88
  br label %merge168, !dbg !88

else167:                                          ; preds = %then157
  br label %merge168, !dbg !88

merge168:                                         ; preds = %else167, %then166
  %ifval170 = phi i64 [ %call169, %then166 ], [ 0, %else167 ], !dbg !88
  %i171 = load i64, ptr %i, align 8, !dbg !95, !tbaa !6
  %add172 = add i64 %i171, 1, !dbg !95
  %call173 = call i64 @worker_make_arg_string(i64 %add172), !dbg !95
  %call174 = call i64 @worker_arg_to_i64(i64 %call173), !dbg !95
  store i64 %call174, ptr %max_requests, align 8, !dbg !95, !tbaa !6
  %max_requests175 = load i64, ptr %max_requests, align 8, !dbg !95, !tbaa !6
  %lt176 = icmp slt i64 %max_requests175, 0, !dbg !95
  %lt.i64177 = zext i1 %lt176 to i64, !dbg !95
  %cond178 = trunc i64 %lt.i64177 to i1, !dbg !95
  br i1 %cond178, label %then179, label %else180, !dbg !95

then179:                                          ; preds = %merge168
  %call182 = call i64 @worker_die(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !95
  br label %merge181, !dbg !95

else180:                                          ; preds = %merge168
  br label %merge181, !dbg !95

merge181:                                         ; preds = %else180, %then179
  %ifval183 = phi i64 [ %call182, %then179 ], [ 0, %else180 ], !dbg !95
  %i184 = load i64, ptr %i, align 8, !dbg !96, !tbaa !6
  %add185 = add i64 %i184, 2, !dbg !96
  store i64 %add185, ptr %i, align 8, !dbg !96, !tbaa !6
  br label %while.cond, !dbg !94

post.cont186:                                     ; No predecessors!
  br label %merge159, !dbg !94

then190:                                          ; preds = %merge159
  store i64 1, ptr %verbose, align 8, !dbg !97, !tbaa !6
  %i193 = load i64, ptr %i, align 8, !dbg !98, !tbaa !6
  %add194 = add i64 %i193, 1, !dbg !98
  store i64 %add194, ptr %i, align 8, !dbg !98, !tbaa !6
  br label %while.cond, !dbg !75

else191:                                          ; preds = %merge159
  br label %merge192, !dbg !75

merge192:                                         ; preds = %else191, %post.cont195
  %ifval196 = phi i64 [ 0, %post.cont195 ], [ 0, %else191 ], !dbg !75
  %call197 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), i64 %call19), !dbg !75
  %call198 = call i64 @worker_die(i64 %call197), !dbg !75
  br label %while.cond, !dbg !75

post.cont195:                                     ; No predecessors!
  br label %merge192, !dbg !75

then203:                                          ; preds = %while.end
  %call206 = call i64 @worker_die(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !75
  br label %merge205, !dbg !75

else204:                                          ; preds = %while.end
  br label %merge205, !dbg !75

merge205:                                         ; preds = %else204, %then203
  %ifval207 = phi i64 [ %call206, %then203 ], [ 0, %else204 ], !dbg !75
  %velac_path208 = load i64, ptr %velac_path, align 8, !dbg !75, !tbaa !6
  %streq209 = call i64 @str_eq(i64 %velac_path208, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !75
  %cond210 = trunc i64 %streq209 to i1, !dbg !75
  br i1 %cond210, label %then211, label %else212, !dbg !75

then211:                                          ; preds = %merge205
  %call214 = call i64 @worker_die(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !75
  br label %merge213, !dbg !75

else212:                                          ; preds = %merge205
  br label %merge213, !dbg !75

merge213:                                         ; preds = %else212, %then211
  %ifval215 = phi i64 [ %call214, %then211 ], [ 0, %else212 ], !dbg !75
  %workdir216 = load i64, ptr %workdir, align 8, !dbg !75, !tbaa !6
  %streq217 = call i64 @str_eq(i64 %workdir216, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !75
  %cond218 = trunc i64 %streq217 to i1, !dbg !75
  br i1 %cond218, label %then219, label %else220, !dbg !75

then219:                                          ; preds = %merge213
  %port222 = load i64, ptr %port, align 8, !dbg !99, !tbaa !6
  %call223 = call i64 @__vela_i64_to_string(i64 %port222), !dbg !99
  %call224 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), i64 %call223), !dbg !99
  store i64 %call224, ptr %workdir, align 8, !dbg !99, !tbaa !6
  br label %merge221, !dbg !99

else220:                                          ; preds = %merge213
  br label %merge221, !dbg !99

merge221:                                         ; preds = %else220, %then219
  %ifval225 = phi i64 [ %call224, %then219 ], [ 0, %else220 ], !dbg !99
  %port226 = load i64, ptr %port, align 8, !dbg !100, !tbaa !6
  %workdir227 = load i64, ptr %workdir, align 8, !dbg !100, !tbaa !6
  %velac_path228 = load i64, ptr %velac_path, align 8, !dbg !100, !tbaa !6
  %max_requests229 = load i64, ptr %max_requests, align 8, !dbg !100, !tbaa !6
  %bind_loopback230 = load i64, ptr %bind_loopback, align 8, !dbg !100, !tbaa !6
  %verbose231 = load i64, ptr %verbose, align 8, !dbg !100, !tbaa !6
  %cache_dir232 = load i64, ptr %cache_dir, align 8, !dbg !100, !tbaa !6
  %call233 = call i64 @worker_serve(i64 %port226, i64 %workdir227, i64 %velac_path228, i64 %max_requests229, i64 %bind_loopback230, i64 %verbose231, i64 %cache_dir232), !dbg !100
  %r = alloca i64, align 8, !dbg !100
  store i64 %call233, ptr %r, align 8, !dbg !100
    #dbg_declare(ptr %r, !47, !DIExpression(), !101)
  %call234 = call i64 @worker_serve_ok(i64 %call233), !dbg !100
  %not.cmp = icmp eq i64 %call234, 0, !dbg !100
  %not = zext i1 %not.cmp to i64, !dbg !100
  %cond235 = trunc i64 %not to i1, !dbg !100
  br i1 %cond235, label %then236, label %else237, !dbg !100

then236:                                          ; preds = %merge221
  %call239 = call i64 @worker_serve_error_msg(i64 %call233), !dbg !100
  %call240 = call i64 @eprintln(i64 %call239), !dbg !100
  %call241 = call i64 @__libc_exit(i64 1), !dbg !100
  br label %merge238, !dbg !100

else237:                                          ; preds = %merge221
  br label %merge238, !dbg !100

merge238:                                         ; preds = %else237, %then236
  %ifval242 = phi i64 [ %call241, %then236 ], [ 0, %else237 ], !dbg !100
  %verbose243 = load i64, ptr %verbose, align 8, !dbg !100, !tbaa !6
  %cond244 = trunc i64 %verbose243 to i1, !dbg !100
  br i1 %cond244, label %then245, label %else246, !dbg !100

then245:                                          ; preds = %merge238
  %call248 = call i64 @worker_serve_requests_handled(i64 %call233), !dbg !102
  %call249 = call i64 @__vela_i64_to_string(i64 %call248), !dbg !102
  %handled_str = alloca i64, align 8, !dbg !102
  store i64 %call249, ptr %handled_str, align 8, !dbg !102
    #dbg_declare(ptr %handled_str, !48, !DIExpression(), !103)
  %call250 = call i64 @__vela_string_concat(i64 %call249, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !104
  %tail = alloca i64, align 8, !dbg !104
  store i64 %call250, ptr %tail, align 8, !dbg !104
    #dbg_declare(ptr %tail, !49, !DIExpression(), !105)
  %call251 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), i64 %call250), !dbg !104
  %call252 = call i64 @eprintln(i64 %call251), !dbg !104
  %cache_dir253 = load i64, ptr %cache_dir, align 8, !dbg !104, !tbaa !6
  %streq254 = call i64 @str_eq(i64 %cache_dir253, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !104
  %strne.cmp255 = icmp eq i64 %streq254, 0, !dbg !104
  %strne256 = zext i1 %strne.cmp255 to i64, !dbg !104
  %cond257 = trunc i64 %strne256 to i1, !dbg !104
  br i1 %cond257, label %then258, label %else259, !dbg !104

else246:                                          ; preds = %merge238
  br label %merge247, !dbg !106

merge247:                                         ; preds = %else246, %merge260
  %ifval270 = phi i64 [ %ifval269, %merge260 ], [ 0, %else246 ], !dbg !106
  ret i64 %ifval270, !dbg !106

then258:                                          ; preds = %then245
  %call261 = call i64 @worker_serve_cache_hits(i64 %call233), !dbg !107
  %call262 = call i64 @__vela_i64_to_string(i64 %call261), !dbg !107
  %hits_str = alloca i64, align 8, !dbg !107
  store i64 %call262, ptr %hits_str, align 8, !dbg !107
    #dbg_declare(ptr %hits_str, !50, !DIExpression(), !108)
  %call263 = call i64 @worker_serve_cache_misses(i64 %call233), !dbg !109
  %call264 = call i64 @__vela_i64_to_string(i64 %call263), !dbg !109
  %misses_str = alloca i64, align 8, !dbg !109
  store i64 %call264, ptr %misses_str, align 8, !dbg !109
    #dbg_declare(ptr %misses_str, !51, !DIExpression(), !110)
  %call265 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), i64 %call262), !dbg !111
  %cache_msg_a = alloca i64, align 8, !dbg !111
  store i64 %call265, ptr %cache_msg_a, align 8, !dbg !111
    #dbg_declare(ptr %cache_msg_a, !52, !DIExpression(), !112)
  %call266 = call i64 @__vela_string_concat(i64 %call265, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !106
  %cache_msg_b = alloca i64, align 8, !dbg !106
  store i64 %call266, ptr %cache_msg_b, align 8, !dbg !106
    #dbg_declare(ptr %cache_msg_b, !53, !DIExpression(), !113)
  %call267 = call i64 @__vela_string_concat(i64 %call266, i64 %call264), !dbg !106
  %call268 = call i64 @eprintln(i64 %call267), !dbg !106
  br label %merge260, !dbg !106

else259:                                          ; preds = %then245
  br label %merge260, !dbg !106

merge260:                                         ; preds = %else259, %then258
  %ifval269 = phi i64 [ %call268, %then258 ], [ 0, %else259 ], !dbg !106
  br label %merge247, !dbg !106
}

declare i64 @str_eq(i64, i64)

declare i64 @worker_serve(i64, i64, i64, i64, i64, i64, i64)

declare i64 @worker_serve_ok(i64)

declare i64 @worker_serve_error_msg(i64)

declare i64 @worker_serve_requests_handled(i64)

declare i64 @worker_serve_cache_hits(i64)

declare i64 @worker_serve_cache_misses(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/worker/cli.vl", directory: ".")
!2 = distinct !DISubprogram(name: "worker_make_arg_string", linkageName: "worker_make_arg_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 19, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "worker_arg_to_i64", linkageName: "worker_arg_to_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !11)
!11 = !{!12, !14, !15, !16}
!12 = !DILocalVariable(name: "v", scope: !10, file: !1, line: 23, type: !13)
!13 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!14 = !DILocalVariable(name: "n", scope: !10, file: !1, line: 24, type: !13)
!15 = !DILocalVariable(name: "i", scope: !10, file: !1, line: 26, type: !13)
!16 = !DILocalVariable(name: "c", scope: !10, file: !1, line: 28, type: !13)
!17 = !DILocation(line: 23, column: 5, scope: !10)
!18 = !DILocation(line: 23, scope: !10)
!19 = !DILocation(line: 24, column: 5, scope: !10)
!20 = !DILocation(line: 24, scope: !10)
!21 = !DILocation(line: 25, column: 17, scope: !10)
!22 = !DILocation(line: 26, column: 5, scope: !10)
!23 = !DILocation(line: 26, scope: !10)
!24 = !DILocation(line: 27, column: 5, scope: !10)
!25 = !DILocation(line: 28, column: 9, scope: !10)
!26 = !DILocation(line: 28, scope: !10)
!27 = !DILocation(line: 34, column: 5, scope: !10)
!28 = !DILocation(line: 29, column: 21, scope: !10)
!29 = !DILocation(line: 30, column: 21, scope: !10)
!30 = !DILocation(line: 31, column: 11, scope: !10)
!31 = !DILocation(line: 32, column: 11, scope: !10)
!32 = distinct !DISubprogram(name: "worker_print_usage", linkageName: "worker_print_usage", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = distinct !DISubprogram(name: "worker_die", linkageName: "worker_die", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = distinct !DISubprogram(name: "run_worker", linkageName: "run_worker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !35)
!35 = !{!36, !37, !38, !39, !40, !41, !42, !43, !44, !45, !46, !47, !48, !49, !50, !51, !52, !53}
!36 = !DILocalVariable(name: "sub", scope: !34, file: !1, line: 53, type: !13)
!37 = !DILocalVariable(name: "port", scope: !34, file: !1, line: 60, type: !13)
!38 = !DILocalVariable(name: "velac_path", scope: !34, file: !1, line: 61, type: !13)
!39 = !DILocalVariable(name: "workdir", scope: !34, file: !1, line: 62, type: !13)
!40 = !DILocalVariable(name: "cache_dir", scope: !34, file: !1, line: 63, type: !13)
!41 = !DILocalVariable(name: "bind_loopback", scope: !34, file: !1, line: 64, type: !13)
!42 = !DILocalVariable(name: "max_requests", scope: !34, file: !1, line: 65, type: !13)
!43 = !DILocalVariable(name: "verbose", scope: !34, file: !1, line: 66, type: !13)
!44 = !DILocalVariable(name: "i", scope: !34, file: !1, line: 68, type: !13)
!45 = !DILocalVariable(name: "arg", scope: !34, file: !1, line: 70, type: !13)
!46 = !DILocalVariable(name: "v", scope: !34, file: !1, line: 98, type: !13)
!47 = !DILocalVariable(name: "r", scope: !34, file: !1, line: 134, type: !13)
!48 = !DILocalVariable(name: "handled_str", scope: !34, file: !1, line: 140, type: !13)
!49 = !DILocalVariable(name: "tail", scope: !34, file: !1, line: 141, type: !13)
!50 = !DILocalVariable(name: "hits_str", scope: !34, file: !1, line: 144, type: !13)
!51 = !DILocalVariable(name: "misses_str", scope: !34, file: !1, line: 145, type: !13)
!52 = !DILocalVariable(name: "cache_msg_a", scope: !34, file: !1, line: 146, type: !13)
!53 = !DILocalVariable(name: "cache_msg_b", scope: !34, file: !1, line: 147, type: !13)
!54 = !DILocation(line: 53, column: 5, scope: !34)
!55 = !DILocation(line: 53, scope: !34)
!56 = !DILocation(line: 60, column: 5, scope: !34)
!57 = !DILocation(line: 60, scope: !34)
!58 = !DILocation(line: 61, column: 5, scope: !34)
!59 = !DILocation(line: 61, scope: !34)
!60 = !DILocation(line: 62, column: 5, scope: !34)
!61 = !DILocation(line: 62, scope: !34)
!62 = !DILocation(line: 63, column: 5, scope: !34)
!63 = !DILocation(line: 63, scope: !34)
!64 = !DILocation(line: 64, column: 5, scope: !34)
!65 = !DILocation(line: 64, scope: !34)
!66 = !DILocation(line: 65, column: 5, scope: !34)
!67 = !DILocation(line: 65, scope: !34)
!68 = !DILocation(line: 66, column: 5, scope: !34)
!69 = !DILocation(line: 66, scope: !34)
!70 = !DILocation(line: 68, column: 5, scope: !34)
!71 = !DILocation(line: 68, scope: !34)
!72 = !DILocation(line: 69, column: 5, scope: !34)
!73 = !DILocation(line: 70, column: 9, scope: !34)
!74 = !DILocation(line: 70, scope: !34)
!75 = !DILocation(line: 119, column: 13, scope: !34)
!76 = !DILocation(line: 76, column: 13, scope: !34)
!77 = !DILocation(line: 73, column: 18, scope: !34)
!78 = !DILocation(line: 75, column: 15, scope: !34)
!79 = !DILocation(line: 82, column: 13, scope: !34)
!80 = !DILocation(line: 80, column: 24, scope: !34)
!81 = !DILocation(line: 81, column: 15, scope: !34)
!82 = !DILocation(line: 88, column: 13, scope: !34)
!83 = !DILocation(line: 86, column: 21, scope: !34)
!84 = !DILocation(line: 87, column: 15, scope: !34)
!85 = !DILocation(line: 94, column: 13, scope: !34)
!86 = !DILocation(line: 92, column: 23, scope: !34)
!87 = !DILocation(line: 93, column: 15, scope: !34)
!88 = !DILocation(line: 107, column: 13, scope: !34)
!89 = !DILocation(line: 98, column: 13, scope: !34)
!90 = !DILocation(line: 98, scope: !34)
!91 = !DILocation(line: 100, column: 31, scope: !34)
!92 = !DILocation(line: 102, column: 31, scope: !34)
!93 = !DILocation(line: 106, column: 15, scope: !34)
!94 = !DILocation(line: 114, column: 13, scope: !34)
!95 = !DILocation(line: 111, column: 26, scope: !34)
!96 = !DILocation(line: 113, column: 15, scope: !34)
!97 = !DILocation(line: 117, column: 21, scope: !34)
!98 = !DILocation(line: 118, column: 15, scope: !34)
!99 = !DILocation(line: 131, column: 17, scope: !34)
!100 = !DILocation(line: 134, column: 5, scope: !34)
!101 = !DILocation(line: 134, scope: !34)
!102 = !DILocation(line: 140, column: 9, scope: !34)
!103 = !DILocation(line: 140, scope: !34)
!104 = !DILocation(line: 141, column: 9, scope: !34)
!105 = !DILocation(line: 141, scope: !34)
!106 = !DILocation(line: 147, column: 13, scope: !34)
!107 = !DILocation(line: 144, column: 13, scope: !34)
!108 = !DILocation(line: 144, scope: !34)
!109 = !DILocation(line: 145, column: 13, scope: !34)
!110 = !DILocation(line: 145, scope: !34)
!111 = !DILocation(line: 146, column: 13, scope: !34)
!112 = !DILocation(line: 146, scope: !34)
!113 = !DILocation(line: 147, scope: !34)
