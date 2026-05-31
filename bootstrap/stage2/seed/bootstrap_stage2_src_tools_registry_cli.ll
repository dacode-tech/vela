; ModuleID = 'bootstrap/stage2/src/tools/registry/cli.vl'
source_filename = "bootstrap/stage2/src/tools/registry/cli.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [100 x i8] }> <{ i64 99, [100 x i8] c"usage: vela registry serve --port N --root DIR [--bind any|loopback] [--max-requests N] [--verbose]\00" }>
@.vstr.1 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"serve\00" }>
@.vstr.2 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"vela registry: unknown subcommand: \00" }>
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--port\00" }>
@.vstr.5 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"vela registry: --port requires an argument\00" }>
@.vstr.6 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"vela registry: invalid --port value\00" }>
@.vstr.7 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--root\00" }>
@.vstr.8 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"vela registry: --root requires an argument\00" }>
@.vstr.9 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--bind\00" }>
@.vstr.10 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"vela registry: --bind requires an argument\00" }>
@.vstr.11 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"any\00" }>
@.vstr.12 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"loopback\00" }>
@.vstr.13 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"vela registry: invalid --bind value: \00" }>
@.vstr.14 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"--max-requests\00" }>
@.vstr.15 = internal constant <{ i64, [51 x i8] }> <{ i64 50, [51 x i8] c"vela registry: --max-requests requires an argument\00" }>
@.vstr.16 = internal constant <{ i64, [44 x i8] }> <{ i64 43, [44 x i8] c"vela registry: invalid --max-requests value\00" }>
@.vstr.17 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"--verbose\00" }>
@.vstr.18 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"vela registry: unknown flag: \00" }>
@.vstr.19 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"vela registry: --port is required\00" }>
@.vstr.20 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.21 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"vela registry: --root is required\00" }>
@.vstr.22 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.23 = internal constant <{ i64, [60 x i8] }> <{ i64 59, [60 x i8] c"vela registry: --root resolved to empty after normalization\00" }>
@.vstr.24 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"registry: handled \00" }>
@.vstr.25 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c" request(s), served \00" }>
@.vstr.26 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" bytes\00" }>

declare i64 @__vela_get_argc()

declare i64 @__vela_get_arg_cstr(i64)

declare i64 @__libc_exit(i64)

declare i64 @eprintln(i64)

declare i64 @println(i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_i64_to_string(i64)

define internal i64 @registry_make_arg_string(i64 %0) !dbg !2 {
entry:
  %i = alloca i64, align 8
  store i64 %0, ptr %i, align 8
  %i1 = load i64, ptr %i, align 8, !dbg !5, !tbaa !6
  %call = call i64 @__vela_get_arg_cstr(i64 %i1), !dbg !5
  ret i64 %call, !dbg !5
}

define internal i64 @registry_arg_to_i64(i64 %0) !dbg !10 {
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

define internal i64 @registry_print_usage() !dbg !32 {
entry:
  %call = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [100 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !27
  ret i64 %call, !dbg !27
}

define internal i64 @registry_die(i64 %0) !dbg !33 {
entry:
  %msg = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %msg, align 8, !dbg !27
  %msg1 = load i64, ptr %msg, align 8, !dbg !27, !tbaa !6
  %call = call i64 @eprintln(i64 %msg1), !dbg !27
  %call2 = call i64 @registry_print_usage(), !dbg !27
  %call3 = call i64 @__libc_exit(i64 1), !dbg !27
  ret i64 %call3, !dbg !27
}

define i64 @run_registry(i64 %0) !dbg !34 {
entry:
  %argc = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %argc, align 8, !dbg !27
  %argc1 = load i64, ptr %argc, align 8, !dbg !27, !tbaa !6
  %lt = icmp slt i64 %argc1, 3, !dbg !27
  %lt.i64 = zext i1 %lt to i64, !dbg !27
  %cond = trunc i64 %lt.i64 to i1, !dbg !27
  br i1 %cond, label %then, label %else, !dbg !27

then:                                             ; preds = %entry
  %call = call i64 @registry_print_usage(), !dbg !27
  %call2 = call i64 @__libc_exit(i64 1), !dbg !27
  br label %merge, !dbg !27

else:                                             ; preds = %entry
  br label %merge, !dbg !27

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call2, %then ], [ 0, %else ], !dbg !27
  %call3 = call i64 @registry_make_arg_string(i64 2), !dbg !51
  %sub = alloca i64, align 8, !dbg !51
  store i64 %call3, ptr %sub, align 8, !dbg !51
    #dbg_declare(ptr %sub, !36, !DIExpression(), !52)
  %streq = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !51
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !51
  %strne = zext i1 %strne.cmp to i64, !dbg !51
  %cond4 = trunc i64 %strne to i1, !dbg !51
  br i1 %cond4, label %then5, label %else6, !dbg !51

then5:                                            ; preds = %merge
  %call8 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %call3), !dbg !51
  %call9 = call i64 @eprintln(i64 %call8), !dbg !51
  %call10 = call i64 @registry_print_usage(), !dbg !51
  %call11 = call i64 @__libc_exit(i64 1), !dbg !51
  br label %merge7, !dbg !51

else6:                                            ; preds = %merge
  br label %merge7, !dbg !51

merge7:                                           ; preds = %else6, %then5
  %ifval12 = phi i64 [ %call11, %then5 ], [ 0, %else6 ], !dbg !51
  %port = alloca i64, align 8, !dbg !53
  store i64 -1, ptr %port, align 8, !dbg !53, !tbaa !6
    #dbg_declare(ptr %port, !37, !DIExpression(), !54)
  %root = alloca i64, align 8, !dbg !55
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %root, align 8, !dbg !55, !tbaa !6
    #dbg_declare(ptr %root, !38, !DIExpression(), !56)
  %bind_loopback = alloca i64, align 8, !dbg !57
  store i64 1, ptr %bind_loopback, align 8, !dbg !57, !tbaa !6
    #dbg_declare(ptr %bind_loopback, !39, !DIExpression(), !58)
  %max_requests = alloca i64, align 8, !dbg !59
  store i64 0, ptr %max_requests, align 8, !dbg !59, !tbaa !6
    #dbg_declare(ptr %max_requests, !40, !DIExpression(), !60)
  %verbose = alloca i64, align 8, !dbg !61
  store i64 0, ptr %verbose, align 8, !dbg !61, !tbaa !6
    #dbg_declare(ptr %verbose, !41, !DIExpression(), !62)
  %i = alloca i64, align 8, !dbg !63
  store i64 3, ptr %i, align 8, !dbg !63, !tbaa !6
    #dbg_declare(ptr %i, !42, !DIExpression(), !64)
  br label %while.cond, !dbg !65

while.cond:                                       ; preds = %merge146, %then144, %merge135, %merge95, %merge62, %merge43, %merge7
  %i13 = load i64, ptr %i, align 8, !dbg !65, !tbaa !6
  %argc14 = load i64, ptr %argc, align 8, !dbg !65, !tbaa !6
  %lt15 = icmp slt i64 %i13, %argc14, !dbg !65
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !65
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !65
  br i1 %cond17, label %while.body, label %while.end, !dbg !65

while.body:                                       ; preds = %while.cond
  %i18 = load i64, ptr %i, align 8, !dbg !66, !tbaa !6
  %call19 = call i64 @registry_make_arg_string(i64 %i18), !dbg !66
  %arg = alloca i64, align 8, !dbg !66
  store i64 %call19, ptr %arg, align 8, !dbg !66
    #dbg_declare(ptr %arg, !43, !DIExpression(), !67)
  %streq20 = call i64 @str_eq(i64 %call19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !66
  %cond21 = trunc i64 %streq20 to i1, !dbg !66
  br i1 %cond21, label %then22, label %else23, !dbg !66

while.end:                                        ; preds = %while.cond
  %port153 = load i64, ptr %port, align 8, !dbg !68, !tbaa !6
  %lt154 = icmp slt i64 %port153, 0, !dbg !68
  %lt.i64155 = zext i1 %lt154 to i64, !dbg !68
  %cond156 = trunc i64 %lt.i64155 to i1, !dbg !68
  br i1 %cond156, label %then157, label %else158, !dbg !68

then22:                                           ; preds = %while.body
  %i25 = load i64, ptr %i, align 8, !dbg !66, !tbaa !6
  %add = add i64 %i25, 1, !dbg !66
  %argc26 = load i64, ptr %argc, align 8, !dbg !66, !tbaa !6
  %ge = icmp sge i64 %add, %argc26, !dbg !66
  %ge.i64 = zext i1 %ge to i64, !dbg !66
  %cond27 = trunc i64 %ge.i64 to i1, !dbg !66
  br i1 %cond27, label %then28, label %else29, !dbg !66

else23:                                           ; preds = %while.body
  br label %merge24, !dbg !69

merge24:                                          ; preds = %else23, %post.cont
  %ifval48 = phi i64 [ 0, %post.cont ], [ 0, %else23 ], !dbg !69
  %streq49 = call i64 @str_eq(i64 %call19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !69
  %cond50 = trunc i64 %streq49 to i1, !dbg !69
  br i1 %cond50, label %then51, label %else52, !dbg !69

then28:                                           ; preds = %then22
  %call31 = call i64 @registry_die(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !66
  br label %merge30, !dbg !66

else29:                                           ; preds = %then22
  br label %merge30, !dbg !66

merge30:                                          ; preds = %else29, %then28
  %ifval32 = phi i64 [ %call31, %then28 ], [ 0, %else29 ], !dbg !66
  %i33 = load i64, ptr %i, align 8, !dbg !70, !tbaa !6
  %add34 = add i64 %i33, 1, !dbg !70
  %call35 = call i64 @registry_make_arg_string(i64 %add34), !dbg !70
  %call36 = call i64 @registry_arg_to_i64(i64 %call35), !dbg !70
  store i64 %call36, ptr %port, align 8, !dbg !70, !tbaa !6
  %port37 = load i64, ptr %port, align 8, !dbg !70, !tbaa !6
  %lt38 = icmp slt i64 %port37, 0, !dbg !70
  %lt.i6439 = zext i1 %lt38 to i64, !dbg !70
  %cond40 = trunc i64 %lt.i6439 to i1, !dbg !70
  br i1 %cond40, label %then41, label %else42, !dbg !70

then41:                                           ; preds = %merge30
  %call44 = call i64 @registry_die(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !70
  br label %merge43, !dbg !70

else42:                                           ; preds = %merge30
  br label %merge43, !dbg !70

merge43:                                          ; preds = %else42, %then41
  %ifval45 = phi i64 [ %call44, %then41 ], [ 0, %else42 ], !dbg !70
  %i46 = load i64, ptr %i, align 8, !dbg !71, !tbaa !6
  %add47 = add i64 %i46, 2, !dbg !71
  store i64 %add47, ptr %i, align 8, !dbg !71, !tbaa !6
  br label %while.cond, !dbg !69

post.cont:                                        ; No predecessors!
  br label %merge24, !dbg !69

then51:                                           ; preds = %merge24
  %i54 = load i64, ptr %i, align 8, !dbg !69, !tbaa !6
  %add55 = add i64 %i54, 1, !dbg !69
  %argc56 = load i64, ptr %argc, align 8, !dbg !69, !tbaa !6
  %ge57 = icmp sge i64 %add55, %argc56, !dbg !69
  %ge.i6458 = zext i1 %ge57 to i64, !dbg !69
  %cond59 = trunc i64 %ge.i6458 to i1, !dbg !69
  br i1 %cond59, label %then60, label %else61, !dbg !69

else52:                                           ; preds = %merge24
  br label %merge53, !dbg !72

merge53:                                          ; preds = %else52, %post.cont70
  %ifval71 = phi i64 [ 0, %post.cont70 ], [ 0, %else52 ], !dbg !72
  %streq72 = call i64 @str_eq(i64 %call19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !72
  %cond73 = trunc i64 %streq72 to i1, !dbg !72
  br i1 %cond73, label %then74, label %else75, !dbg !72

then60:                                           ; preds = %then51
  %call63 = call i64 @registry_die(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !69
  br label %merge62, !dbg !69

else61:                                           ; preds = %then51
  br label %merge62, !dbg !69

merge62:                                          ; preds = %else61, %then60
  %ifval64 = phi i64 [ %call63, %then60 ], [ 0, %else61 ], !dbg !69
  %i65 = load i64, ptr %i, align 8, !dbg !73, !tbaa !6
  %add66 = add i64 %i65, 1, !dbg !73
  %call67 = call i64 @registry_make_arg_string(i64 %add66), !dbg !73
  store i64 %call67, ptr %root, align 8, !dbg !73, !tbaa !6
  %i68 = load i64, ptr %i, align 8, !dbg !74, !tbaa !6
  %add69 = add i64 %i68, 2, !dbg !74
  store i64 %add69, ptr %i, align 8, !dbg !74, !tbaa !6
  br label %while.cond, !dbg !72

post.cont70:                                      ; No predecessors!
  br label %merge53, !dbg !72

then74:                                           ; preds = %merge53
  %i77 = load i64, ptr %i, align 8, !dbg !72, !tbaa !6
  %add78 = add i64 %i77, 1, !dbg !72
  %argc79 = load i64, ptr %argc, align 8, !dbg !72, !tbaa !6
  %ge80 = icmp sge i64 %add78, %argc79, !dbg !72
  %ge.i6481 = zext i1 %ge80 to i64, !dbg !72
  %cond82 = trunc i64 %ge.i6481 to i1, !dbg !72
  br i1 %cond82, label %then83, label %else84, !dbg !72

else75:                                           ; preds = %merge53
  br label %merge76, !dbg !75

merge76:                                          ; preds = %else75, %post.cont107
  %ifval108 = phi i64 [ 0, %post.cont107 ], [ 0, %else75 ], !dbg !75
  %streq109 = call i64 @str_eq(i64 %call19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !75
  %cond110 = trunc i64 %streq109 to i1, !dbg !75
  br i1 %cond110, label %then111, label %else112, !dbg !75

then83:                                           ; preds = %then74
  %call86 = call i64 @registry_die(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !72
  br label %merge85, !dbg !72

else84:                                           ; preds = %then74
  br label %merge85, !dbg !72

merge85:                                          ; preds = %else84, %then83
  %ifval87 = phi i64 [ %call86, %then83 ], [ 0, %else84 ], !dbg !72
  %i88 = load i64, ptr %i, align 8, !dbg !76, !tbaa !6
  %add89 = add i64 %i88, 1, !dbg !76
  %call90 = call i64 @registry_make_arg_string(i64 %add89), !dbg !76
  %v = alloca i64, align 8, !dbg !76
  store i64 %call90, ptr %v, align 8, !dbg !76
    #dbg_declare(ptr %v, !44, !DIExpression(), !77)
  %streq91 = call i64 @str_eq(i64 %call90, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !76
  %cond92 = trunc i64 %streq91 to i1, !dbg !76
  br i1 %cond92, label %then93, label %else94, !dbg !76

then93:                                           ; preds = %merge85
  store i64 0, ptr %bind_loopback, align 8, !dbg !78, !tbaa !6
  br label %merge95, !dbg !78

else94:                                           ; preds = %merge85
  %streq96 = call i64 @str_eq(i64 %call90, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !78
  %cond97 = trunc i64 %streq96 to i1, !dbg !78
  br i1 %cond97, label %then98, label %else99, !dbg !78

merge95:                                          ; preds = %merge100, %then93
  %ifval104 = phi i64 [ 0, %then93 ], [ %ifval103, %merge100 ], !dbg !79
  %i105 = load i64, ptr %i, align 8, !dbg !80, !tbaa !6
  %add106 = add i64 %i105, 2, !dbg !80
  store i64 %add106, ptr %i, align 8, !dbg !80, !tbaa !6
  br label %while.cond, !dbg !75

then98:                                           ; preds = %else94
  store i64 1, ptr %bind_loopback, align 8, !dbg !79, !tbaa !6
  br label %merge100, !dbg !79

else99:                                           ; preds = %else94
  %call101 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), i64 %call90), !dbg !79
  %call102 = call i64 @registry_die(i64 %call101), !dbg !79
  br label %merge100, !dbg !79

merge100:                                         ; preds = %else99, %then98
  %ifval103 = phi i64 [ 1, %then98 ], [ %call102, %else99 ], !dbg !79
  br label %merge95, !dbg !79

post.cont107:                                     ; No predecessors!
  br label %merge76, !dbg !75

then111:                                          ; preds = %merge76
  %i114 = load i64, ptr %i, align 8, !dbg !75, !tbaa !6
  %add115 = add i64 %i114, 1, !dbg !75
  %argc116 = load i64, ptr %argc, align 8, !dbg !75, !tbaa !6
  %ge117 = icmp sge i64 %add115, %argc116, !dbg !75
  %ge.i64118 = zext i1 %ge117 to i64, !dbg !75
  %cond119 = trunc i64 %ge.i64118 to i1, !dbg !75
  br i1 %cond119, label %then120, label %else121, !dbg !75

else112:                                          ; preds = %merge76
  br label %merge113, !dbg !81

merge113:                                         ; preds = %else112, %post.cont140
  %ifval141 = phi i64 [ 0, %post.cont140 ], [ 0, %else112 ], !dbg !81
  %streq142 = call i64 @str_eq(i64 %call19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !81
  %cond143 = trunc i64 %streq142 to i1, !dbg !81
  br i1 %cond143, label %then144, label %else145, !dbg !81

then120:                                          ; preds = %then111
  %call123 = call i64 @registry_die(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !75
  br label %merge122, !dbg !75

else121:                                          ; preds = %then111
  br label %merge122, !dbg !75

merge122:                                         ; preds = %else121, %then120
  %ifval124 = phi i64 [ %call123, %then120 ], [ 0, %else121 ], !dbg !75
  %i125 = load i64, ptr %i, align 8, !dbg !82, !tbaa !6
  %add126 = add i64 %i125, 1, !dbg !82
  %call127 = call i64 @registry_make_arg_string(i64 %add126), !dbg !82
  %call128 = call i64 @registry_arg_to_i64(i64 %call127), !dbg !82
  store i64 %call128, ptr %max_requests, align 8, !dbg !82, !tbaa !6
  %max_requests129 = load i64, ptr %max_requests, align 8, !dbg !82, !tbaa !6
  %lt130 = icmp slt i64 %max_requests129, 0, !dbg !82
  %lt.i64131 = zext i1 %lt130 to i64, !dbg !82
  %cond132 = trunc i64 %lt.i64131 to i1, !dbg !82
  br i1 %cond132, label %then133, label %else134, !dbg !82

then133:                                          ; preds = %merge122
  %call136 = call i64 @registry_die(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !82
  br label %merge135, !dbg !82

else134:                                          ; preds = %merge122
  br label %merge135, !dbg !82

merge135:                                         ; preds = %else134, %then133
  %ifval137 = phi i64 [ %call136, %then133 ], [ 0, %else134 ], !dbg !82
  %i138 = load i64, ptr %i, align 8, !dbg !83, !tbaa !6
  %add139 = add i64 %i138, 2, !dbg !83
  store i64 %add139, ptr %i, align 8, !dbg !83, !tbaa !6
  br label %while.cond, !dbg !81

post.cont140:                                     ; No predecessors!
  br label %merge113, !dbg !81

then144:                                          ; preds = %merge113
  store i64 1, ptr %verbose, align 8, !dbg !84, !tbaa !6
  %i147 = load i64, ptr %i, align 8, !dbg !85, !tbaa !6
  %add148 = add i64 %i147, 1, !dbg !85
  store i64 %add148, ptr %i, align 8, !dbg !85, !tbaa !6
  br label %while.cond, !dbg !68

else145:                                          ; preds = %merge113
  br label %merge146, !dbg !68

merge146:                                         ; preds = %else145, %post.cont149
  %ifval150 = phi i64 [ 0, %post.cont149 ], [ 0, %else145 ], !dbg !68
  %call151 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), i64 %call19), !dbg !68
  %call152 = call i64 @registry_die(i64 %call151), !dbg !68
  br label %while.cond, !dbg !68

post.cont149:                                     ; No predecessors!
  br label %merge146, !dbg !68

then157:                                          ; preds = %while.end
  %call160 = call i64 @registry_die(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !68
  br label %merge159, !dbg !68

else158:                                          ; preds = %while.end
  br label %merge159, !dbg !68

merge159:                                         ; preds = %else158, %then157
  %ifval161 = phi i64 [ %call160, %then157 ], [ 0, %else158 ], !dbg !68
  %root162 = load i64, ptr %root, align 8, !dbg !68, !tbaa !6
  %streq163 = call i64 @str_eq(i64 %root162, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !68
  %cond164 = trunc i64 %streq163 to i1, !dbg !68
  br i1 %cond164, label %then165, label %else166, !dbg !68

then165:                                          ; preds = %merge159
  %call168 = call i64 @registry_die(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !68
  br label %merge167, !dbg !68

else166:                                          ; preds = %merge159
  br label %merge167, !dbg !68

merge167:                                         ; preds = %else166, %then165
  %ifval169 = phi i64 [ %call168, %then165 ], [ 0, %else166 ], !dbg !68
  br label %while.cond170, !dbg !86

while.cond170:                                    ; preds = %merge183, %merge167
  %root173 = load i64, ptr %root, align 8, !dbg !86, !tbaa !6
  %call174 = call i64 @len(i64 %root173), !dbg !86
  %gt = icmp sgt i64 %call174, 1, !dbg !86
  %gt.i64 = zext i1 %gt to i64, !dbg !86
  %cond175 = trunc i64 %gt.i64 to i1, !dbg !86
  br i1 %cond175, label %while.body171, label %while.end172, !dbg !86

while.body171:                                    ; preds = %while.cond170
  %root176 = load i64, ptr %root, align 8, !dbg !86, !tbaa !6
  %root177 = load i64, ptr %root, align 8, !dbg !86, !tbaa !6
  %call178 = call i64 @len(i64 %root177), !dbg !86
  %sub179 = sub i64 %call178, 1, !dbg !86
  %chr = call i64 @byte_at(i64 %root176, i64 %sub179), !dbg !86
  %ne = icmp ne i64 %chr, 47, !dbg !86
  %ne.i64 = zext i1 %ne to i64, !dbg !86
  %cond180 = trunc i64 %ne.i64 to i1, !dbg !86
  br i1 %cond180, label %then181, label %else182, !dbg !86

while.end172:                                     ; preds = %then181, %while.cond170
  %root190 = load i64, ptr %root, align 8, !dbg !87, !tbaa !6
  %streq191 = call i64 @str_eq(i64 %root190, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !87
  %cond192 = trunc i64 %streq191 to i1, !dbg !87
  br i1 %cond192, label %then193, label %else194, !dbg !87

then181:                                          ; preds = %while.body171
  br label %while.end172, !dbg !88

else182:                                          ; preds = %while.body171
  br label %merge183, !dbg !88

merge183:                                         ; preds = %else182, %post.break
  %ifval184 = phi i64 [ 0, %post.break ], [ 0, %else182 ], !dbg !88
  %root185 = load i64, ptr %root, align 8, !dbg !87, !tbaa !6
  %root186 = load i64, ptr %root, align 8, !dbg !87, !tbaa !6
  %call187 = call i64 @len(i64 %root186), !dbg !87
  %sub188 = sub i64 %call187, 1, !dbg !87
  %call189 = call i64 @slice(i64 %root185, i64 0, i64 %sub188), !dbg !87
  store i64 %call189, ptr %root, align 8, !dbg !87, !tbaa !6
  br label %while.cond170, !dbg !87

post.break:                                       ; No predecessors!
  br label %merge183, !dbg !88

then193:                                          ; preds = %while.end172
  %call196 = call i64 @registry_die(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [60 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !87
  br label %merge195, !dbg !87

else194:                                          ; preds = %while.end172
  br label %merge195, !dbg !87

merge195:                                         ; preds = %else194, %then193
  %ifval197 = phi i64 [ %call196, %then193 ], [ 0, %else194 ], !dbg !87
  %port198 = load i64, ptr %port, align 8, !dbg !89, !tbaa !6
  %root199 = load i64, ptr %root, align 8, !dbg !89, !tbaa !6
  %max_requests200 = load i64, ptr %max_requests, align 8, !dbg !89, !tbaa !6
  %bind_loopback201 = load i64, ptr %bind_loopback, align 8, !dbg !89, !tbaa !6
  %verbose202 = load i64, ptr %verbose, align 8, !dbg !89, !tbaa !6
  %call203 = call i64 @registry_serve(i64 %port198, i64 %root199, i64 %max_requests200, i64 %bind_loopback201, i64 %verbose202), !dbg !89
  %r = alloca i64, align 8, !dbg !89
  store i64 %call203, ptr %r, align 8, !dbg !89
    #dbg_declare(ptr %r, !45, !DIExpression(), !90)
  %call204 = call i64 @registry_serve_ok(i64 %call203), !dbg !89
  %not.cmp = icmp eq i64 %call204, 0, !dbg !89
  %not = zext i1 %not.cmp to i64, !dbg !89
  %cond205 = trunc i64 %not to i1, !dbg !89
  br i1 %cond205, label %then206, label %else207, !dbg !89

then206:                                          ; preds = %merge195
  %call209 = call i64 @registry_serve_error_msg(i64 %call203), !dbg !89
  %call210 = call i64 @eprintln(i64 %call209), !dbg !89
  %call211 = call i64 @__libc_exit(i64 1), !dbg !89
  br label %merge208, !dbg !89

else207:                                          ; preds = %merge195
  br label %merge208, !dbg !89

merge208:                                         ; preds = %else207, %then206
  %ifval212 = phi i64 [ %call211, %then206 ], [ 0, %else207 ], !dbg !89
  %verbose213 = load i64, ptr %verbose, align 8, !dbg !89, !tbaa !6
  %cond214 = trunc i64 %verbose213 to i1, !dbg !89
  br i1 %cond214, label %then215, label %else216, !dbg !89

then215:                                          ; preds = %merge208
  %call218 = call i64 @registry_serve_requests_handled(i64 %call203), !dbg !91
  %call219 = call i64 @__vela_i64_to_string(i64 %call218), !dbg !91
  %handled_str = alloca i64, align 8, !dbg !91
  store i64 %call219, ptr %handled_str, align 8, !dbg !91
    #dbg_declare(ptr %handled_str, !46, !DIExpression(), !92)
  %call220 = call i64 @registry_serve_bytes_served(i64 %call203), !dbg !93
  %call221 = call i64 @__vela_i64_to_string(i64 %call220), !dbg !93
  %bytes_str = alloca i64, align 8, !dbg !93
  store i64 %call221, ptr %bytes_str, align 8, !dbg !93
    #dbg_declare(ptr %bytes_str, !47, !DIExpression(), !94)
  %call222 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), i64 %call219), !dbg !95
  %a = alloca i64, align 8, !dbg !95
  store i64 %call222, ptr %a, align 8, !dbg !95
    #dbg_declare(ptr %a, !48, !DIExpression(), !96)
  %call223 = call i64 @__vela_string_concat(i64 %call222, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !97
  %b = alloca i64, align 8, !dbg !97
  store i64 %call223, ptr %b, align 8, !dbg !97
    #dbg_declare(ptr %b, !49, !DIExpression(), !98)
  %call224 = call i64 @__vela_string_concat(i64 %call223, i64 %call221), !dbg !99
  %c = alloca i64, align 8, !dbg !99
  store i64 %call224, ptr %c, align 8, !dbg !99
    #dbg_declare(ptr %c, !50, !DIExpression(), !100)
  %call225 = call i64 @__vela_string_concat(i64 %call224, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !99
  %call226 = call i64 @eprintln(i64 %call225), !dbg !99
  br label %merge217, !dbg !99

else216:                                          ; preds = %merge208
  br label %merge217, !dbg !99

merge217:                                         ; preds = %else216, %then215
  %ifval227 = phi i64 [ %call226, %then215 ], [ 0, %else216 ], !dbg !99
  ret i64 %ifval227, !dbg !99
}

declare i64 @str_eq(i64, i64)

declare i64 @slice(i64, i64, i64)

declare i64 @registry_serve(i64, i64, i64, i64, i64)

declare i64 @registry_serve_ok(i64)

declare i64 @registry_serve_error_msg(i64)

declare i64 @registry_serve_requests_handled(i64)

declare i64 @registry_serve_bytes_served(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/registry/cli.vl", directory: ".")
!2 = distinct !DISubprogram(name: "registry_make_arg_string", linkageName: "registry_make_arg_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 19, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "registry_arg_to_i64", linkageName: "registry_arg_to_i64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !11)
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
!32 = distinct !DISubprogram(name: "registry_print_usage", linkageName: "registry_print_usage", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = distinct !DISubprogram(name: "registry_die", linkageName: "registry_die", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = distinct !DISubprogram(name: "run_registry", linkageName: "run_registry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !35)
!35 = !{!36, !37, !38, !39, !40, !41, !42, !43, !44, !45, !46, !47, !48, !49, !50}
!36 = !DILocalVariable(name: "sub", scope: !34, file: !1, line: 53, type: !13)
!37 = !DILocalVariable(name: "port", scope: !34, file: !1, line: 60, type: !13)
!38 = !DILocalVariable(name: "root", scope: !34, file: !1, line: 61, type: !13)
!39 = !DILocalVariable(name: "bind_loopback", scope: !34, file: !1, line: 62, type: !13)
!40 = !DILocalVariable(name: "max_requests", scope: !34, file: !1, line: 63, type: !13)
!41 = !DILocalVariable(name: "verbose", scope: !34, file: !1, line: 64, type: !13)
!42 = !DILocalVariable(name: "i", scope: !34, file: !1, line: 66, type: !13)
!43 = !DILocalVariable(name: "arg", scope: !34, file: !1, line: 68, type: !13)
!44 = !DILocalVariable(name: "v", scope: !34, file: !1, line: 84, type: !13)
!45 = !DILocalVariable(name: "r", scope: !34, file: !1, line: 129, type: !13)
!46 = !DILocalVariable(name: "handled_str", scope: !34, file: !1, line: 135, type: !13)
!47 = !DILocalVariable(name: "bytes_str", scope: !34, file: !1, line: 136, type: !13)
!48 = !DILocalVariable(name: "a", scope: !34, file: !1, line: 137, type: !13)
!49 = !DILocalVariable(name: "b", scope: !34, file: !1, line: 138, type: !13)
!50 = !DILocalVariable(name: "c", scope: !34, file: !1, line: 139, type: !13)
!51 = !DILocation(line: 53, column: 5, scope: !34)
!52 = !DILocation(line: 53, scope: !34)
!53 = !DILocation(line: 60, column: 5, scope: !34)
!54 = !DILocation(line: 60, scope: !34)
!55 = !DILocation(line: 61, column: 5, scope: !34)
!56 = !DILocation(line: 61, scope: !34)
!57 = !DILocation(line: 62, column: 5, scope: !34)
!58 = !DILocation(line: 62, scope: !34)
!59 = !DILocation(line: 63, column: 5, scope: !34)
!60 = !DILocation(line: 63, scope: !34)
!61 = !DILocation(line: 64, column: 5, scope: !34)
!62 = !DILocation(line: 64, scope: !34)
!63 = !DILocation(line: 66, column: 5, scope: !34)
!64 = !DILocation(line: 66, scope: !34)
!65 = !DILocation(line: 67, column: 5, scope: !34)
!66 = !DILocation(line: 68, column: 9, scope: !34)
!67 = !DILocation(line: 68, scope: !34)
!68 = !DILocation(line: 105, column: 13, scope: !34)
!69 = !DILocation(line: 74, column: 13, scope: !34)
!70 = !DILocation(line: 71, column: 18, scope: !34)
!71 = !DILocation(line: 73, column: 15, scope: !34)
!72 = !DILocation(line: 80, column: 13, scope: !34)
!73 = !DILocation(line: 78, column: 18, scope: !34)
!74 = !DILocation(line: 79, column: 15, scope: !34)
!75 = !DILocation(line: 93, column: 13, scope: !34)
!76 = !DILocation(line: 84, column: 13, scope: !34)
!77 = !DILocation(line: 84, scope: !34)
!78 = !DILocation(line: 86, column: 31, scope: !34)
!79 = !DILocation(line: 88, column: 31, scope: !34)
!80 = !DILocation(line: 92, column: 15, scope: !34)
!81 = !DILocation(line: 100, column: 13, scope: !34)
!82 = !DILocation(line: 97, column: 26, scope: !34)
!83 = !DILocation(line: 99, column: 15, scope: !34)
!84 = !DILocation(line: 103, column: 21, scope: !34)
!85 = !DILocation(line: 104, column: 15, scope: !34)
!86 = !DILocation(line: 121, column: 5, scope: !34)
!87 = !DILocation(line: 123, column: 14, scope: !34)
!88 = !DILocation(line: 122, column: 41, scope: !34)
!89 = !DILocation(line: 129, column: 5, scope: !34)
!90 = !DILocation(line: 129, scope: !34)
!91 = !DILocation(line: 135, column: 9, scope: !34)
!92 = !DILocation(line: 135, scope: !34)
!93 = !DILocation(line: 136, column: 9, scope: !34)
!94 = !DILocation(line: 136, scope: !34)
!95 = !DILocation(line: 137, column: 9, scope: !34)
!96 = !DILocation(line: 137, scope: !34)
!97 = !DILocation(line: 138, column: 9, scope: !34)
!98 = !DILocation(line: 138, scope: !34)
!99 = !DILocation(line: 139, column: 9, scope: !34)
!100 = !DILocation(line: 139, scope: !34)
