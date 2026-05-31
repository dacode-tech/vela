; ModuleID = 'bootstrap/stage2/src/tools/mod/build_executor.vl'
source_filename = "bootstrap/stage2/src/tools/mod/build_executor.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [50 x i8] }> <{ i64 49, [50 x i8] c"vela mod build: internal: dep not found in plan: \00" }>
@.vstr.1 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"remote execution (RBE) not implemented yet\00" }>
@.vstr.2 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"vela mod build: compiling \00" }>
@.vstr.3 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"fork unsupported mid-build (\00" }>
@.vstr.4 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c" units already built)\00" }>
@.vstr.5 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"spawn failed for unit: \00" }>
@.vstr.6 = internal constant <{ i64, [92 x i8] }> <{ i64 91, [92 x i8] c"vela mod build: parallel execution unavailable on this platform; falling back to sequential\00" }>
@.vstr.7 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"compile failed for unit: \00" }>
@.vstr.8 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"waitpid failed for unit: \00" }>
@.vstr.9 = internal constant <{ i64, [55 x i8] }> <{ i64 54, [55 x i8] c"internal: parallel scheduler deadlock (no ready units)\00" }>

declare i64 @__vela_proc_fork()

declare i64 @__vela_proc_execve(i64, i64, i64)

declare i64 @__vela_proc_waitpid(i64, i64)

declare i64 @__vela_thread_sleep_ns(i64)

declare i64 @fs_buf_alloc(i64)

declare i64 @fs_buf_store_byte(i64, i64)

declare i64 @fs_make_string(i64, i64)

declare i64 @__libc_exit(i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_i64_to_string(i64)

declare i64 @eprintln(i64)

declare i64 @bd_build_unit_argv(i64, i64, i64, i64)

declare i64 @execute_plan_local(i64, i64, i64, i64)

declare i64 @empty_result()

declare i64 @mb_concat(i64, i64)

define internal i64 @be_concat(i64 %0, i64 %1) !dbg !2 {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 8
  %b = alloca i64, align 8
  store i64 %1, ptr %b, align 8
  %a1 = load i64, ptr %a, align 8, !dbg !5, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !5, !tbaa !6
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !5
  ret i64 %call, !dbg !5
}

define internal i64 @be_store_u64_le(i64 %0, i64 %1) !dbg !10 {
entry:
  %addr = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %addr, align 8, !dbg !5
  %val = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %val, align 8, !dbg !5
  %v = alloca i64, align 8, !dbg !17
  %val1 = load i64, ptr %val, align 8, !dbg !17, !tbaa !6
  store i64 %val1, ptr %v, align 8, !dbg !17, !tbaa !6
    #dbg_declare(ptr %v, !12, !DIExpression(), !18)
  %k = alloca i64, align 8, !dbg !19
  store i64 0, ptr %k, align 8, !dbg !19, !tbaa !6
    #dbg_declare(ptr %k, !14, !DIExpression(), !20)
  br label %while.cond, !dbg !21

while.cond:                                       ; preds = %merge, %entry
  %k2 = load i64, ptr %k, align 8, !dbg !21, !tbaa !6
  %lt = icmp slt i64 %k2, 8, !dbg !21
  %lt.i64 = zext i1 %lt to i64, !dbg !21
  %cond = trunc i64 %lt.i64 to i1, !dbg !21
  br i1 %cond, label %while.body, label %while.end, !dbg !21

while.body:                                       ; preds = %while.cond
  %v3 = load i64, ptr %v, align 8, !dbg !22, !tbaa !6
  %rem = srem i64 %v3, 256, !dbg !22
  %b = alloca i64, align 8, !dbg !22
  store i64 %rem, ptr %b, align 8, !dbg !22
    #dbg_declare(ptr %b, !15, !DIExpression(), !23)
  %bb = alloca i64, align 8, !dbg !24
  store i64 %rem, ptr %bb, align 8, !dbg !24, !tbaa !6
    #dbg_declare(ptr %bb, !16, !DIExpression(), !25)
  %bb4 = load i64, ptr %bb, align 8, !dbg !24, !tbaa !6
  %lt5 = icmp slt i64 %bb4, 0, !dbg !24
  %lt.i646 = zext i1 %lt5 to i64, !dbg !24
  %cond7 = trunc i64 %lt.i646 to i1, !dbg !24
  br i1 %cond7, label %then, label %else, !dbg !24

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !26

then:                                             ; preds = %while.body
  %bb8 = load i64, ptr %bb, align 8, !dbg !27, !tbaa !6
  %add = add i64 %bb8, 256, !dbg !27
  store i64 %add, ptr %bb, align 8, !dbg !27, !tbaa !6
  br label %merge, !dbg !27

else:                                             ; preds = %while.body
  br label %merge, !dbg !27

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !27
  %addr9 = load i64, ptr %addr, align 8, !dbg !27, !tbaa !6
  %k10 = load i64, ptr %k, align 8, !dbg !27, !tbaa !6
  %add11 = add i64 %addr9, %k10, !dbg !27
  %bb12 = load i64, ptr %bb, align 8, !dbg !27, !tbaa !6
  %call = call i64 @fs_buf_store_byte(i64 %add11, i64 %bb12), !dbg !27
  %v13 = load i64, ptr %v, align 8, !dbg !28, !tbaa !6
  %div = sdiv i64 %v13, 256, !dbg !28
  store i64 %div, ptr %v, align 8, !dbg !28, !tbaa !6
  %k14 = load i64, ptr %k, align 8, !dbg !26, !tbaa !6
  %add15 = add i64 %k14, 1, !dbg !26
  store i64 %add15, ptr %k, align 8, !dbg !26, !tbaa !6
  br label %while.cond, !dbg !26
}

define internal i64 @be_cstrify(i64 %0) !dbg !29 {
entry:
  %s = alloca i64, align 8, !dbg !26
  store i64 %0, ptr %s, align 8, !dbg !26
  %s1 = load i64, ptr %s, align 8, !dbg !34, !tbaa !6
  %call = call i64 @len(i64 %s1), !dbg !34
  %n = alloca i64, align 8, !dbg !34
  store i64 %call, ptr %n, align 8, !dbg !34
    #dbg_declare(ptr %n, !31, !DIExpression(), !35)
  %add = add i64 %call, 1, !dbg !36
  %call2 = call i64 @fs_buf_alloc(i64 %add), !dbg !36
  %buf = alloca i64, align 8, !dbg !36
  store i64 %call2, ptr %buf, align 8, !dbg !36
    #dbg_declare(ptr %buf, !32, !DIExpression(), !37)
  %eq = icmp eq i64 %call2, 0, !dbg !36
  %eq.i64 = zext i1 %eq to i64, !dbg !36
  %cond = trunc i64 %eq.i64 to i1, !dbg !36
  br i1 %cond, label %then, label %else, !dbg !36

then:                                             ; preds = %entry
  ret i64 0, !dbg !38

else:                                             ; preds = %entry
  br label %merge, !dbg !38

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !39
  store i64 0, ptr %i, align 8, !dbg !39, !tbaa !6
    #dbg_declare(ptr %i, !33, !DIExpression(), !40)
  br label %while.cond, !dbg !41

while.cond:                                       ; preds = %while.body, %merge
  %i3 = load i64, ptr %i, align 8, !dbg !41, !tbaa !6
  %lt = icmp slt i64 %i3, %call, !dbg !41
  %lt.i64 = zext i1 %lt to i64, !dbg !41
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !41
  br i1 %cond4, label %while.body, label %while.end, !dbg !41

while.body:                                       ; preds = %while.cond
  %i5 = load i64, ptr %i, align 8, !dbg !41, !tbaa !6
  %add6 = add i64 %call2, %i5, !dbg !41
  %s7 = load i64, ptr %s, align 8, !dbg !41, !tbaa !6
  %i8 = load i64, ptr %i, align 8, !dbg !41, !tbaa !6
  %chr = call i64 @byte_at(i64 %s7, i64 %i8), !dbg !41
  %call9 = call i64 @fs_buf_store_byte(i64 %add6, i64 %chr), !dbg !41
  %i10 = load i64, ptr %i, align 8, !dbg !42, !tbaa !6
  %add11 = add i64 %i10, 1, !dbg !42
  store i64 %add11, ptr %i, align 8, !dbg !42, !tbaa !6
  br label %while.cond, !dbg !42

while.end:                                        ; preds = %while.cond
  %add12 = add i64 %call2, %call, !dbg !42
  %call13 = call i64 @fs_buf_store_byte(i64 %add12, i64 0), !dbg !42
  ret i64 %call2, !dbg !43
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define internal i64 @be_build_argv_array(i64 %0) !dbg !44 {
entry:
  %argv = alloca i64, align 8, !dbg !43
  store i64 %0, ptr %argv, align 8, !dbg !43
  %argv1 = load i64, ptr %argv, align 8, !dbg !50, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %argv1), !dbg !50
  %n = alloca i64, align 8, !dbg !50
  store i64 %tlen, ptr %n, align 8, !dbg !50
    #dbg_declare(ptr %n, !46, !DIExpression(), !51)
  %add = add i64 %tlen, 1, !dbg !52
  %mul = mul i64 %add, 8, !dbg !52
  %call = call i64 @fs_buf_alloc(i64 %mul), !dbg !52
  %arr = alloca i64, align 8, !dbg !52
  store i64 %call, ptr %arr, align 8, !dbg !52
    #dbg_declare(ptr %arr, !47, !DIExpression(), !53)
  %eq = icmp eq i64 %call, 0, !dbg !52
  %eq.i64 = zext i1 %eq to i64, !dbg !52
  %cond = trunc i64 %eq.i64 to i1, !dbg !52
  br i1 %cond, label %then, label %else, !dbg !52

then:                                             ; preds = %entry
  ret i64 0, !dbg !54

else:                                             ; preds = %entry
  br label %merge, !dbg !54

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !55
  store i64 0, ptr %i, align 8, !dbg !55, !tbaa !6
    #dbg_declare(ptr %i, !48, !DIExpression(), !56)
  br label %while.cond, !dbg !57

while.cond:                                       ; preds = %merge12, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !57, !tbaa !6
  %lt = icmp slt i64 %i2, %tlen, !dbg !57
  %lt.i64 = zext i1 %lt to i64, !dbg !57
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !57
  br i1 %cond3, label %while.body, label %while.end, !dbg !57

while.body:                                       ; preds = %while.cond
  %argv4 = load i64, ptr %argv, align 8, !dbg !58, !tbaa !6
  %i5 = load i64, ptr %i, align 8, !dbg !58, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %argv4, i64 %i5), !dbg !58
  %call6 = call i64 @be_cstrify(i64 %tget), !dbg !58
  %cs = alloca i64, align 8, !dbg !58
  store i64 %call6, ptr %cs, align 8, !dbg !58
    #dbg_declare(ptr %cs, !49, !DIExpression(), !59)
  %eq7 = icmp eq i64 %call6, 0, !dbg !58
  %eq.i648 = zext i1 %eq7 to i64, !dbg !58
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !58
  br i1 %cond9, label %then10, label %else11, !dbg !58

while.end:                                        ; preds = %while.cond
  %mul19 = mul i64 %tlen, 8, !dbg !60
  %add20 = add i64 %call, %mul19, !dbg !60
  %call21 = call i64 @be_store_u64_le(i64 %add20, i64 0), !dbg !60
  ret i64 %call, !dbg !61

then10:                                           ; preds = %while.body
  ret i64 0, !dbg !62

else11:                                           ; preds = %while.body
  br label %merge12, !dbg !62

merge12:                                          ; preds = %else11
  %i13 = load i64, ptr %i, align 8, !dbg !62, !tbaa !6
  %mul14 = mul i64 %i13, 8, !dbg !62
  %add15 = add i64 %call, %mul14, !dbg !62
  %call16 = call i64 @be_store_u64_le(i64 %add15, i64 %call6), !dbg !62
  %i17 = load i64, ptr %i, align 8, !dbg !60, !tbaa !6
  %add18 = add i64 %i17, 1, !dbg !60
  store i64 %add18, ptr %i, align 8, !dbg !60, !tbaa !6
  br label %while.cond, !dbg !60
}

declare i64 @__typed_list_len(i64)

declare i64 @__typed_list_get_8(i64, i64)

define i64 @proc_spawn_local(i64 %0) !dbg !63 {
entry:
  %argv = alloca i64, align 8, !dbg !61
  store i64 %0, ptr %argv, align 8, !dbg !61
  %argv1 = load i64, ptr %argv, align 8, !dbg !61, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %argv1), !dbg !61
  %eq = icmp eq i64 %tlen, 0, !dbg !61
  %eq.i64 = zext i1 %eq to i64, !dbg !61
  %cond = trunc i64 %eq.i64 to i1, !dbg !61
  br i1 %cond, label %then, label %else, !dbg !61

then:                                             ; preds = %entry
  ret i64 -2, !dbg !71

else:                                             ; preds = %entry
  br label %merge, !dbg !71

merge:                                            ; preds = %else
  %argv2 = load i64, ptr %argv, align 8, !dbg !72, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %argv2, i64 0), !dbg !72
  %path = alloca i64, align 8, !dbg !72
  store i64 %tget, ptr %path, align 8, !dbg !72
    #dbg_declare(ptr %path, !65, !DIExpression(), !73)
  %call = call i64 @be_cstrify(i64 %tget), !dbg !74
  %path_cstr = alloca i64, align 8, !dbg !74
  store i64 %call, ptr %path_cstr, align 8, !dbg !74
    #dbg_declare(ptr %path_cstr, !66, !DIExpression(), !75)
  %eq3 = icmp eq i64 %call, 0, !dbg !74
  %eq.i644 = zext i1 %eq3 to i64, !dbg !74
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !74
  br i1 %cond5, label %then6, label %else7, !dbg !74

then6:                                            ; preds = %merge
  ret i64 -2, !dbg !76

else7:                                            ; preds = %merge
  br label %merge8, !dbg !76

merge8:                                           ; preds = %else7
  %argv9 = load i64, ptr %argv, align 8, !dbg !77, !tbaa !6
  %call10 = call i64 @be_build_argv_array(i64 %argv9), !dbg !77
  %argv_buf = alloca i64, align 8, !dbg !77
  store i64 %call10, ptr %argv_buf, align 8, !dbg !77
    #dbg_declare(ptr %argv_buf, !67, !DIExpression(), !78)
  %eq11 = icmp eq i64 %call10, 0, !dbg !77
  %eq.i6412 = zext i1 %eq11 to i64, !dbg !77
  %cond13 = trunc i64 %eq.i6412 to i1, !dbg !77
  br i1 %cond13, label %then14, label %else15, !dbg !77

then14:                                           ; preds = %merge8
  ret i64 -2, !dbg !79

else15:                                           ; preds = %merge8
  br label %merge16, !dbg !79

merge16:                                          ; preds = %else15
  %call17 = call i64 @__vela_proc_fork(), !dbg !80
  %pid = alloca i64, align 8, !dbg !80
  store i64 %call17, ptr %pid, align 8, !dbg !80
    #dbg_declare(ptr %pid, !68, !DIExpression(), !81)
  %lt = icmp slt i64 %call17, 0, !dbg !80
  %lt.i64 = zext i1 %lt to i64, !dbg !80
  %cond18 = trunc i64 %lt.i64 to i1, !dbg !80
  br i1 %cond18, label %then19, label %else20, !dbg !80

then19:                                           ; preds = %merge16
  ret i64 -1, !dbg !82

else20:                                           ; preds = %merge16
  br label %merge21, !dbg !82

merge21:                                          ; preds = %else20
  %eq22 = icmp eq i64 %call17, 0, !dbg !82
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !82
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !82
  br i1 %cond24, label %then25, label %else26, !dbg !82

then25:                                           ; preds = %merge21
  %call28 = call i64 @len(i64 %tget), !dbg !83
  %call29 = call i64 @fs_make_string(i64 %call, i64 %call28), !dbg !83
  %path_str = alloca i64, align 8, !dbg !83
  store i64 %call29, ptr %path_str, align 8, !dbg !83
    #dbg_declare(ptr %path_str, !69, !DIExpression(), !84)
  %argv_u64 = alloca i64, align 8, !dbg !85
  store i64 %call10, ptr %argv_u64, align 8, !dbg !85
    #dbg_declare(ptr %argv_u64, !70, !DIExpression(), !86)
  %call30 = call i64 @__vela_proc_execve(i64 %call29, i64 %call10, i64 0), !dbg !85
  %call31 = call i64 @__libc_exit(i64 127), !dbg !85
  br label %merge27, !dbg !85

else26:                                           ; preds = %merge21
  br label %merge27, !dbg !85

merge27:                                          ; preds = %else26, %then25
  %ifval = phi i64 [ %call31, %then25 ], [ 0, %else26 ], !dbg !85
  ret i64 %call17, !dbg !87
}

define i64 @proc_try_reap(i64 %0) !dbg !88 {
entry:
  %pid = alloca i64, align 8, !dbg !87
  store i64 %0, ptr %pid, align 8, !dbg !87
  %pid1 = load i64, ptr %pid, align 8, !dbg !87, !tbaa !6
  %le = icmp sle i64 %pid1, 0, !dbg !87
  %le.i64 = zext i1 %le to i64, !dbg !87
  %cond = trunc i64 %le.i64 to i1, !dbg !87
  br i1 %cond, label %then, label %else, !dbg !87

then:                                             ; preds = %entry
  ret i64 -2, !dbg !95

else:                                             ; preds = %entry
  br label %merge, !dbg !95

merge:                                            ; preds = %else
  %pid2 = load i64, ptr %pid, align 8, !dbg !96, !tbaa !6
  %pid_u64 = alloca i64, align 8, !dbg !96
  store i64 %pid2, ptr %pid_u64, align 8, !dbg !96
    #dbg_declare(ptr %pid_u64, !90, !DIExpression(), !97)
  %call = call i64 @__vela_proc_waitpid(i64 %pid2, i64 1), !dbg !98
  %packed = alloca i64, align 8, !dbg !98
  store i64 %call, ptr %packed, align 8, !dbg !98
    #dbg_declare(ptr %packed, !91, !DIExpression(), !99)
  %and = and i64 %call, 4294967295, !dbg !100
  %lo32 = alloca i64, align 8, !dbg !100
  store i64 %and, ptr %lo32, align 8, !dbg !100
    #dbg_declare(ptr %lo32, !92, !DIExpression(), !101)
  %eq = icmp eq i64 %and, 0, !dbg !100
  %eq.i64 = zext i1 %eq to i64, !dbg !100
  %cond3 = trunc i64 %eq.i64 to i1, !dbg !100
  br i1 %cond3, label %then4, label %else5, !dbg !100

then4:                                            ; preds = %merge
  ret i64 -1, !dbg !102

else5:                                            ; preds = %merge
  br label %merge6, !dbg !102

merge6:                                           ; preds = %else5
  %reaped_neg1 = alloca i64, align 8, !dbg !103
  store i64 4294967295, ptr %reaped_neg1, align 8, !dbg !103
    #dbg_declare(ptr %reaped_neg1, !93, !DIExpression(), !104)
  %eq7 = icmp eq i64 %and, 4294967295, !dbg !103
  %eq.i648 = zext i1 %eq7 to i64, !dbg !103
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !103
  br i1 %cond9, label %then10, label %else11, !dbg !103

then10:                                           ; preds = %merge6
  ret i64 -2, !dbg !105

else11:                                           ; preds = %merge6
  br label %merge12, !dbg !105

merge12:                                          ; preds = %else11
  %div = sdiv i64 %call, 4294967296, !dbg !106
  %status_i64 = alloca i64, align 8, !dbg !106
  store i64 %div, ptr %status_i64, align 8, !dbg !106
    #dbg_declare(ptr %status_i64, !94, !DIExpression(), !107)
  ret i64 %div, !dbg !108
}

define i64 @proc_wait_blocking(i64 %0) !dbg !109 {
entry:
  %pid = alloca i64, align 8, !dbg !108
  store i64 %0, ptr %pid, align 8, !dbg !108
  %pid1 = load i64, ptr %pid, align 8, !dbg !108, !tbaa !6
  %le = icmp sle i64 %pid1, 0, !dbg !108
  %le.i64 = zext i1 %le to i64, !dbg !108
  %cond = trunc i64 %le.i64 to i1, !dbg !108
  br i1 %cond, label %then, label %else, !dbg !108

then:                                             ; preds = %entry
  ret i64 127, !dbg !114

else:                                             ; preds = %entry
  br label %merge, !dbg !114

merge:                                            ; preds = %else
  %pid2 = load i64, ptr %pid, align 8, !dbg !115, !tbaa !6
  %pid_u64 = alloca i64, align 8, !dbg !115
  store i64 %pid2, ptr %pid_u64, align 8, !dbg !115
    #dbg_declare(ptr %pid_u64, !111, !DIExpression(), !116)
  %call = call i64 @__vela_proc_waitpid(i64 %pid2, i64 0), !dbg !117
  %packed = alloca i64, align 8, !dbg !117
  store i64 %call, ptr %packed, align 8, !dbg !117
    #dbg_declare(ptr %packed, !112, !DIExpression(), !118)
  %div = sdiv i64 %call, 4294967296, !dbg !119
  %status_i64 = alloca i64, align 8, !dbg !119
  store i64 %div, ptr %status_i64, align 8, !dbg !119
    #dbg_declare(ptr %status_i64, !113, !DIExpression(), !120)
  ret i64 %div, !dbg !121
}

define internal i64 @list_i64_set(i64 %0, i64 %1, i64 %2) !dbg !122 {
entry:
  %xs = alloca i64, align 8, !dbg !121
  store i64 %0, ptr %xs, align 8, !dbg !121
  %i = alloca i64, align 8, !dbg !121
  store i64 %1, ptr %i, align 8, !dbg !121
  %v = alloca i64, align 8, !dbg !121
  store i64 %2, ptr %v, align 8, !dbg !121
  %out = alloca i64, align 8, !dbg !127
  %call = call i64 @List.new(), !dbg !127
  store i64 %call, ptr %out, align 8, !dbg !127, !tbaa !6
    #dbg_declare(ptr %out, !124, !DIExpression(), !128)
  %k = alloca i64, align 8, !dbg !129
  store i64 0, ptr %k, align 8, !dbg !129, !tbaa !6
    #dbg_declare(ptr %k, !125, !DIExpression(), !130)
  %xs1 = load i64, ptr %xs, align 8, !dbg !131, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %xs1), !dbg !131
  %n = alloca i64, align 8, !dbg !131
  store i64 %tlen, ptr %n, align 8, !dbg !131
    #dbg_declare(ptr %n, !126, !DIExpression(), !132)
  br label %while.cond, !dbg !133

while.cond:                                       ; preds = %merge, %entry
  %k2 = load i64, ptr %k, align 8, !dbg !133, !tbaa !6
  %lt = icmp slt i64 %k2, %tlen, !dbg !133
  %lt.i64 = zext i1 %lt to i64, !dbg !133
  %cond = trunc i64 %lt.i64 to i1, !dbg !133
  br i1 %cond, label %while.body, label %while.end, !dbg !133

while.body:                                       ; preds = %while.cond
  %k3 = load i64, ptr %k, align 8, !dbg !133, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !133, !tbaa !6
  %eq = icmp eq i64 %k3, %i4, !dbg !133
  %eq.i64 = zext i1 %eq to i64, !dbg !133
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !133
  br i1 %cond5, label %then, label %else, !dbg !133

while.end:                                        ; preds = %while.cond
  %out14 = load i64, ptr %out, align 8, !dbg !134, !tbaa !6
  ret i64 %out14, !dbg !134

then:                                             ; preds = %while.body
  %out6 = load i64, ptr %out, align 8, !dbg !133, !tbaa !6
  %v7 = load i64, ptr %v, align 8, !dbg !133, !tbaa !6
  %call8 = call i64 @List.push(i64 %out6, i64 %v7), !dbg !133
  br label %merge, !dbg !133

else:                                             ; preds = %while.body
  %out9 = load i64, ptr %out, align 8, !dbg !133, !tbaa !6
  %xs10 = load i64, ptr %xs, align 8, !dbg !133, !tbaa !6
  %k11 = load i64, ptr %k, align 8, !dbg !133, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %xs10, i64 %k11), !dbg !133
  %call12 = call i64 @List.push(i64 %out9, i64 %tget), !dbg !133
  br label %merge, !dbg !133

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call8, %then ], [ %call12, %else ], !dbg !133
  %k13 = load i64, ptr %k, align 8, !dbg !135, !tbaa !6
  %add = add i64 %k13, 1, !dbg !135
  store i64 %add, ptr %k, align 8, !dbg !135, !tbaa !6
  br label %while.cond, !dbg !135
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

define internal i64 @find_unit_idx(i64 %0, i64 %1) !dbg !136 {
entry:
  %name_str = alloca i64, align 8, !dbg !134
  store i64 %0, ptr %name_str, align 8, !dbg !134
  %name = alloca i64, align 8, !dbg !134
  store i64 %1, ptr %name, align 8, !dbg !134
  %i = alloca i64, align 8, !dbg !140
  store i64 0, ptr %i, align 8, !dbg !140, !tbaa !6
    #dbg_declare(ptr %i, !138, !DIExpression(), !141)
  %name_str1 = load i64, ptr %name_str, align 8, !dbg !142, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %name_str1), !dbg !142
  %n = alloca i64, align 8, !dbg !142
  store i64 %tlen, ptr %n, align 8, !dbg !142
    #dbg_declare(ptr %n, !139, !DIExpression(), !143)
  br label %while.cond, !dbg !144

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !144, !tbaa !6
  %lt = icmp slt i64 %i2, %tlen, !dbg !144
  %lt.i64 = zext i1 %lt to i64, !dbg !144
  %cond = trunc i64 %lt.i64 to i1, !dbg !144
  br i1 %cond, label %while.body, label %while.end, !dbg !144

while.body:                                       ; preds = %while.cond
  %name_str3 = load i64, ptr %name_str, align 8, !dbg !144, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !144, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %name_str3, i64 %i4), !dbg !144
  %name5 = load i64, ptr %name, align 8, !dbg !144, !tbaa !6
  %streq = call i64 @str_eq(i64 %tget, i64 %name5), !dbg !144
  %cond6 = trunc i64 %streq to i1, !dbg !144
  br i1 %cond6, label %then, label %else, !dbg !144

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !145

then:                                             ; preds = %while.body
  %i7 = load i64, ptr %i, align 8, !dbg !146, !tbaa !6
  ret i64 %i7, !dbg !146

else:                                             ; preds = %while.body
  br label %merge, !dbg !146

merge:                                            ; preds = %else
  %i8 = load i64, ptr %i, align 8, !dbg !147, !tbaa !6
  %add = add i64 %i8, 1, !dbg !147
  store i64 %add, ptr %i, align 8, !dbg !147, !tbaa !6
  br label %while.cond, !dbg !147
}

declare i64 @str_eq(i64, i64)

define internal i64 @deps_satisfied(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !148 {
entry:
  %plan = alloca i64, align 8, !dbg !145
  store i64 %0, ptr %plan, align 8, !dbg !145
  %name_str = alloca i64, align 8, !dbg !145
  store i64 %1, ptr %name_str, align 8, !dbg !145
  %state = alloca i64, align 8, !dbg !145
  store i64 %2, ptr %state, align 8, !dbg !145
  %i = alloca i64, align 8, !dbg !145
  store i64 %3, ptr %i, align 8, !dbg !145
  %plan1 = load i64, ptr %plan, align 8, !dbg !155, !tbaa !6
  %i2 = load i64, ptr %i, align 8, !dbg !155, !tbaa !6
  %call = call i64 @build_plan_unit_dep_count(i64 %plan1, i64 %i2), !dbg !155
  %dc = alloca i64, align 8, !dbg !155
  store i64 %call, ptr %dc, align 8, !dbg !155
    #dbg_declare(ptr %dc, !150, !DIExpression(), !156)
  %d = alloca i64, align 8, !dbg !157
  store i64 0, ptr %d, align 8, !dbg !157, !tbaa !6
    #dbg_declare(ptr %d, !151, !DIExpression(), !158)
  br label %while.cond, !dbg !159

while.cond:                                       ; preds = %merge21, %entry
  %d3 = load i64, ptr %d, align 8, !dbg !159, !tbaa !6
  %lt = icmp slt i64 %d3, %call, !dbg !159
  %lt.i64 = zext i1 %lt to i64, !dbg !159
  %cond = trunc i64 %lt.i64 to i1, !dbg !159
  br i1 %cond, label %while.body, label %while.end, !dbg !159

while.body:                                       ; preds = %while.cond
  %plan4 = load i64, ptr %plan, align 8, !dbg !160, !tbaa !6
  %i5 = load i64, ptr %i, align 8, !dbg !160, !tbaa !6
  %d6 = load i64, ptr %d, align 8, !dbg !160, !tbaa !6
  %call7 = call i64 @build_plan_unit_dep_at(i64 %plan4, i64 %i5, i64 %d6), !dbg !160
  %dn = alloca i64, align 8, !dbg !160
  store i64 %call7, ptr %dn, align 8, !dbg !160
    #dbg_declare(ptr %dn, !152, !DIExpression(), !161)
  %name_str8 = load i64, ptr %name_str, align 8, !dbg !162, !tbaa !6
  %call9 = call i64 @find_unit_idx(i64 %name_str8, i64 %call7), !dbg !162
  %idx = alloca i64, align 8, !dbg !162
  store i64 %call9, ptr %idx, align 8, !dbg !162
    #dbg_declare(ptr %idx, !153, !DIExpression(), !163)
  %lt10 = icmp slt i64 %call9, 0, !dbg !162
  %lt.i6411 = zext i1 %lt10 to i64, !dbg !162
  %cond12 = trunc i64 %lt.i6411 to i1, !dbg !162
  br i1 %cond12, label %then, label %else, !dbg !162

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !164

then:                                             ; preds = %while.body
  %call13 = call i64 @be_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %call7), !dbg !162
  %call14 = call i64 @eprintln(i64 %call13), !dbg !162
  ret i64 0, !dbg !165

else:                                             ; preds = %while.body
  br label %merge, !dbg !165

merge:                                            ; preds = %else
  %state15 = load i64, ptr %state, align 8, !dbg !166, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %state15, i64 %call9), !dbg !166
  %st = alloca i64, align 8, !dbg !166
  store i64 %tget, ptr %st, align 8, !dbg !166
    #dbg_declare(ptr %st, !154, !DIExpression(), !167)
  %ne = icmp ne i64 %tget, 2, !dbg !166
  %ne.i64 = zext i1 %ne to i64, !dbg !166
  %and.l = trunc i64 %ne.i64 to i1, !dbg !166
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !166

and.rhs:                                          ; preds = %merge
  %ne16 = icmp ne i64 %tget, 4, !dbg !166
  %ne.i6417 = zext i1 %ne16 to i64, !dbg !166
  %and.r = trunc i64 %ne.i6417 to i1, !dbg !166
  br label %and.merge, !dbg !166

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %ne.i6417, %and.rhs ], !dbg !166
  %cond18 = trunc i64 %and to i1, !dbg !166
  br i1 %cond18, label %then19, label %else20, !dbg !166

then19:                                           ; preds = %and.merge
  ret i64 0, !dbg !168

else20:                                           ; preds = %and.merge
  br label %merge21, !dbg !168

merge21:                                          ; preds = %else20
  %d22 = load i64, ptr %d, align 8, !dbg !169, !tbaa !6
  %add = add i64 %d22, 1, !dbg !169
  store i64 %add, ptr %d, align 8, !dbg !169, !tbaa !6
  br label %while.cond, !dbg !169
}

declare i64 @build_plan_unit_dep_count(i64, i64)

declare i64 @build_plan_unit_dep_at(i64, i64, i64)

define internal i64 @drain_all_running(i64 %0, i64 %1) !dbg !170 {
entry:
  %state = alloca i64, align 8, !dbg !164
  store i64 %0, ptr %state, align 8, !dbg !164
  %pid = alloca i64, align 8, !dbg !164
  store i64 %1, ptr %pid, align 8, !dbg !164
  %new_state = alloca i64, align 8, !dbg !177
  %call = call i64 @List.new(), !dbg !177
  store i64 %call, ptr %new_state, align 8, !dbg !177, !tbaa !6
    #dbg_declare(ptr %new_state, !172, !DIExpression(), !178)
  %i = alloca i64, align 8, !dbg !179
  store i64 0, ptr %i, align 8, !dbg !179, !tbaa !6
    #dbg_declare(ptr %i, !173, !DIExpression(), !180)
  %state1 = load i64, ptr %state, align 8, !dbg !181, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %state1), !dbg !181
  %n = alloca i64, align 8, !dbg !181
  store i64 %tlen, ptr %n, align 8, !dbg !181
    #dbg_declare(ptr %n, !174, !DIExpression(), !182)
  br label %while.cond, !dbg !183

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !183, !tbaa !6
  %lt = icmp slt i64 %i2, %tlen, !dbg !183
  %lt.i64 = zext i1 %lt to i64, !dbg !183
  %cond = trunc i64 %lt.i64 to i1, !dbg !183
  br i1 %cond, label %while.body, label %while.end, !dbg !183

while.body:                                       ; preds = %while.cond
  %state3 = load i64, ptr %state, align 8, !dbg !184, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !184, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %state3, i64 %i4), !dbg !184
  %st = alloca i64, align 8, !dbg !184
  store i64 %tget, ptr %st, align 8, !dbg !184
    #dbg_declare(ptr %st, !175, !DIExpression(), !185)
  %eq = icmp eq i64 %tget, 1, !dbg !184
  %eq.i64 = zext i1 %eq to i64, !dbg !184
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !184
  br i1 %cond5, label %then, label %else, !dbg !184

while.end:                                        ; preds = %while.cond
  %new_state15 = load i64, ptr %new_state, align 8, !dbg !186, !tbaa !6
  ret i64 %new_state15, !dbg !186

then:                                             ; preds = %while.body
  %pid6 = load i64, ptr %pid, align 8, !dbg !187, !tbaa !6
  %i7 = load i64, ptr %i, align 8, !dbg !187, !tbaa !6
  %tget8 = call i64 @__typed_list_get_8(i64 %pid6, i64 %i7), !dbg !187
  %p = alloca i64, align 8, !dbg !187
  store i64 %tget8, ptr %p, align 8, !dbg !187
    #dbg_declare(ptr %p, !176, !DIExpression(), !188)
  %call9 = call i64 @proc_wait_blocking(i64 %tget8), !dbg !187
  %new_state10 = load i64, ptr %new_state, align 8, !dbg !187, !tbaa !6
  %call11 = call i64 @List.push(i64 %new_state10, i64 2), !dbg !187
  br label %merge, !dbg !187

else:                                             ; preds = %while.body
  %new_state12 = load i64, ptr %new_state, align 8, !dbg !187, !tbaa !6
  %call13 = call i64 @List.push(i64 %new_state12, i64 %tget), !dbg !187
  br label %merge, !dbg !187

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call11, %then ], [ %call13, %else ], !dbg !187
  %i14 = load i64, ptr %i, align 8, !dbg !189, !tbaa !6
  %add = add i64 %i14, 1, !dbg !189
  store i64 %add, ptr %i, align 8, !dbg !189, !tbaa !6
  br label %while.cond, !dbg !189
}

define i64 @execute_plan_parallel(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !190 {
entry:
  %plan = alloca i64, align 8, !dbg !186
  store i64 %0, ptr %plan, align 8, !dbg !186
  %velac_path = alloca i64, align 8, !dbg !186
  store i64 %1, ptr %velac_path, align 8, !dbg !186
  %cache_dir = alloca i64, align 8, !dbg !186
  store i64 %2, ptr %cache_dir, align 8, !dbg !186
  %jobs = alloca i64, align 8, !dbg !186
  store i64 %3, ptr %jobs, align 8, !dbg !186
  %verbose = alloca i64, align 8, !dbg !186
  store i64 %4, ptr %verbose, align 8, !dbg !186
  %r = alloca i64, align 8, !dbg !211
  %call = call i64 @empty_result(), !dbg !211
  store i64 %call, ptr %r, align 8, !dbg !211, !tbaa !6
    #dbg_declare(ptr %r, !192, !DIExpression(), !212)
  %plan1 = load i64, ptr %plan, align 8, !dbg !213, !tbaa !6
  %call2 = call i64 @build_plan_unit_count(i64 %plan1), !dbg !213
  %n = alloca i64, align 8, !dbg !213
  store i64 %call2, ptr %n, align 8, !dbg !213
    #dbg_declare(ptr %n, !193, !DIExpression(), !214)
  %max_jobs = alloca i64, align 8, !dbg !215
  %jobs3 = load i64, ptr %jobs, align 8, !dbg !215, !tbaa !6
  store i64 %jobs3, ptr %max_jobs, align 8, !dbg !215, !tbaa !6
    #dbg_declare(ptr %max_jobs, !194, !DIExpression(), !216)
  %max_jobs4 = load i64, ptr %max_jobs, align 8, !dbg !215, !tbaa !6
  %lt = icmp slt i64 %max_jobs4, 1, !dbg !215
  %lt.i64 = zext i1 %lt to i64, !dbg !215
  %cond = trunc i64 %lt.i64 to i1, !dbg !215
  br i1 %cond, label %then, label %else, !dbg !215

then:                                             ; preds = %entry
  store i64 1, ptr %max_jobs, align 8, !dbg !217, !tbaa !6
  br label %merge, !dbg !217

else:                                             ; preds = %entry
  br label %merge, !dbg !217

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !217
  %state = alloca i64, align 8, !dbg !218
  %call5 = call i64 @List.new(), !dbg !218
  store i64 %call5, ptr %state, align 8, !dbg !218, !tbaa !6
    #dbg_declare(ptr %state, !195, !DIExpression(), !219)
  %pid = alloca i64, align 8, !dbg !220
  %call6 = call i64 @List.new(), !dbg !220
  store i64 %call6, ptr %pid, align 8, !dbg !220, !tbaa !6
    #dbg_declare(ptr %pid, !196, !DIExpression(), !221)
  %name_str = alloca i64, align 8, !dbg !222
  %call7 = call i64 @List.new(), !dbg !222
  store i64 %call7, ptr %name_str, align 8, !dbg !222, !tbaa !6
    #dbg_declare(ptr %name_str, !197, !DIExpression(), !223)
  %i = alloca i64, align 8, !dbg !224
  store i64 0, ptr %i, align 8, !dbg !224, !tbaa !6
    #dbg_declare(ptr %i, !198, !DIExpression(), !225)
  br label %while.cond, !dbg !226

while.cond:                                       ; preds = %merge35, %merge
  %i8 = load i64, ptr %i, align 8, !dbg !226, !tbaa !6
  %lt9 = icmp slt i64 %i8, %call2, !dbg !226
  %lt.i6410 = zext i1 %lt9 to i64, !dbg !226
  %cond11 = trunc i64 %lt.i6410 to i1, !dbg !226
  br i1 %cond11, label %while.body, label %while.end, !dbg !226

while.body:                                       ; preds = %while.cond
  %name_str12 = load i64, ptr %name_str, align 8, !dbg !226, !tbaa !6
  %plan13 = load i64, ptr %plan, align 8, !dbg !226, !tbaa !6
  %i14 = load i64, ptr %i, align 8, !dbg !226, !tbaa !6
  %call15 = call i64 @build_plan_unit_name(i64 %plan13, i64 %i14), !dbg !226
  %call16 = call i64 @List.push(i64 %name_str12, i64 %call15), !dbg !226
  %pid17 = load i64, ptr %pid, align 8, !dbg !226, !tbaa !6
  %call18 = call i64 @List.push(i64 %pid17, i64 0), !dbg !226
  %plan19 = load i64, ptr %plan, align 8, !dbg !227, !tbaa !6
  %i20 = load i64, ptr %i, align 8, !dbg !227, !tbaa !6
  %call21 = call i64 @build_plan_unit_action(i64 %plan19, i64 %i20), !dbg !227
  %action = alloca i64, align 8, !dbg !227
  store i64 %call21, ptr %action, align 8, !dbg !227
    #dbg_declare(ptr %action, !199, !DIExpression(), !228)
  %call22 = call i64 @build_action_remote(), !dbg !227
  %eq = icmp eq i64 %call21, %call22, !dbg !227
  %eq.i64 = zext i1 %eq to i64, !dbg !227
  %cond23 = trunc i64 %eq.i64 to i1, !dbg !227
  br i1 %cond23, label %then24, label %else25, !dbg !227

while.end:                                        ; preds = %while.cond
  %pending_count = alloca i64, align 8, !dbg !229
  store i64 0, ptr %pending_count, align 8, !dbg !229, !tbaa !6
    #dbg_declare(ptr %pending_count, !200, !DIExpression(), !230)
  %pi = alloca i64, align 8, !dbg !231
  store i64 0, ptr %pi, align 8, !dbg !231, !tbaa !6
    #dbg_declare(ptr %pi, !201, !DIExpression(), !232)
  br label %while.cond49, !dbg !233

then24:                                           ; preds = %while.body
  %r27 = load i64, ptr %r, align 8, !dbg !234, !tbaa !6
  %s.ptr = inttoptr i64 %r27 to ptr, !dbg !234
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !234
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !234
  %r28 = load i64, ptr %r, align 8, !dbg !235, !tbaa !6
  ret i64 %r28, !dbg !235

else25:                                           ; preds = %while.body
  br label %merge26, !dbg !235

merge26:                                          ; preds = %else25
  %call29 = call i64 @build_action_cache_hit(), !dbg !235
  %eq30 = icmp eq i64 %call21, %call29, !dbg !235
  %eq.i6431 = zext i1 %eq30 to i64, !dbg !235
  %cond32 = trunc i64 %eq.i6431 to i1, !dbg !235
  br i1 %cond32, label %then33, label %else34, !dbg !235

then33:                                           ; preds = %merge26
  %state36 = load i64, ptr %state, align 8, !dbg !235, !tbaa !6
  %call37 = call i64 @List.push(i64 %state36, i64 4), !dbg !235
  %r38 = load i64, ptr %r, align 8, !dbg !236, !tbaa !6
  %s.ptr39 = inttoptr i64 %r38 to ptr, !dbg !236
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 3, !dbg !236
  %units_skipped = load i64, ptr %field40, align 8, !dbg !236
  %add = add i64 %units_skipped, 1, !dbg !236
  %r41 = load i64, ptr %r, align 8, !dbg !236, !tbaa !6
  %s.ptr42 = inttoptr i64 %r41 to ptr, !dbg !236
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 3, !dbg !236
  store i64 %add, ptr %field43, align 8, !dbg !236
  br label %merge35, !dbg !236

else34:                                           ; preds = %merge26
  %state44 = load i64, ptr %state, align 8, !dbg !236, !tbaa !6
  %call45 = call i64 @List.push(i64 %state44, i64 0), !dbg !236
  br label %merge35, !dbg !236

merge35:                                          ; preds = %else34, %then33
  %ifval46 = phi i64 [ %add, %then33 ], [ %call45, %else34 ], !dbg !236
  %i47 = load i64, ptr %i, align 8, !dbg !237, !tbaa !6
  %add48 = add i64 %i47, 1, !dbg !237
  store i64 %add48, ptr %i, align 8, !dbg !237, !tbaa !6
  br label %while.cond, !dbg !237

while.cond49:                                     ; preds = %merge63, %while.end
  %pi52 = load i64, ptr %pi, align 8, !dbg !233, !tbaa !6
  %lt53 = icmp slt i64 %pi52, %call2, !dbg !233
  %lt.i6454 = zext i1 %lt53 to i64, !dbg !233
  %cond55 = trunc i64 %lt.i6454 to i1, !dbg !233
  br i1 %cond55, label %while.body50, label %while.end51, !dbg !233

while.body50:                                     ; preds = %while.cond49
  %state56 = load i64, ptr %state, align 8, !dbg !233, !tbaa !6
  %pi57 = load i64, ptr %pi, align 8, !dbg !233, !tbaa !6
  %idx = call i64 @List.__index(i64 %state56, i64 %pi57), !dbg !233
  %eq58 = icmp eq i64 %idx, 0, !dbg !233
  %eq.i6459 = zext i1 %eq58 to i64, !dbg !233
  %cond60 = trunc i64 %eq.i6459 to i1, !dbg !233
  br i1 %cond60, label %then61, label %else62, !dbg !233

while.end51:                                      ; preds = %while.cond49
  %running_count = alloca i64, align 8, !dbg !238
  store i64 0, ptr %running_count, align 8, !dbg !238, !tbaa !6
    #dbg_declare(ptr %running_count, !202, !DIExpression(), !239)
  %fork_unsupported = alloca i64, align 8, !dbg !240
  store i64 0, ptr %fork_unsupported, align 8, !dbg !240, !tbaa !6
    #dbg_declare(ptr %fork_unsupported, !203, !DIExpression(), !241)
  br label %while.cond69, !dbg !242

then61:                                           ; preds = %while.body50
  %pending_count64 = load i64, ptr %pending_count, align 8, !dbg !243, !tbaa !6
  %add65 = add i64 %pending_count64, 1, !dbg !243
  store i64 %add65, ptr %pending_count, align 8, !dbg !243, !tbaa !6
  br label %merge63, !dbg !243

else62:                                           ; preds = %while.body50
  br label %merge63, !dbg !243

merge63:                                          ; preds = %else62, %then61
  %ifval66 = phi i64 [ %add65, %then61 ], [ 0, %else62 ], !dbg !243
  %pi67 = load i64, ptr %pi, align 8, !dbg !244, !tbaa !6
  %add68 = add i64 %pi67, 1, !dbg !244
  store i64 %add68, ptr %pi, align 8, !dbg !244, !tbaa !6
  br label %while.cond49, !dbg !244

while.cond69:                                     ; preds = %merge377, %while.end51
  %pending_count72 = load i64, ptr %pending_count, align 8, !dbg !242, !tbaa !6
  %gt = icmp sgt i64 %pending_count72, 0, !dbg !242
  %gt.i64 = zext i1 %gt to i64, !dbg !242
  %or.l = trunc i64 %gt.i64 to i1, !dbg !242
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !242

while.body70:                                     ; preds = %or.merge
  %made_progress = alloca i64, align 8, !dbg !245
  store i64 0, ptr %made_progress, align 8, !dbg !245, !tbaa !6
    #dbg_declare(ptr %made_progress, !204, !DIExpression(), !246)
  %running_count77 = load i64, ptr %running_count, align 8, !dbg !245, !tbaa !6
  %max_jobs78 = load i64, ptr %max_jobs, align 8, !dbg !245, !tbaa !6
  %lt79 = icmp slt i64 %running_count77, %max_jobs78, !dbg !245
  %lt.i6480 = zext i1 %lt79 to i64, !dbg !245
  %and.l = trunc i64 %lt.i6480 to i1, !dbg !245
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !245

while.end71:                                      ; preds = %or.merge
  %r391 = load i64, ptr %r, align 8, !dbg !247, !tbaa !6
  %s.ptr392 = inttoptr i64 %r391 to ptr, !dbg !247
  %field393 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr392, i32 0, i32 0, !dbg !247
  store i64 1, ptr %field393, align 8, !dbg !247
  %r394 = load i64, ptr %r, align 8, !dbg !248, !tbaa !6
  ret i64 %r394, !dbg !248

or.rhs:                                           ; preds = %while.cond69
  %running_count73 = load i64, ptr %running_count, align 8, !dbg !242, !tbaa !6
  %gt74 = icmp sgt i64 %running_count73, 0, !dbg !242
  %gt.i6475 = zext i1 %gt74 to i64, !dbg !242
  br label %or.merge, !dbg !242

or.merge:                                         ; preds = %or.rhs, %while.cond69
  %or = phi i64 [ 1, %while.cond69 ], [ %gt.i6475, %or.rhs ], !dbg !242
  %cond76 = trunc i64 %or to i1, !dbg !242
  br i1 %cond76, label %while.body70, label %while.end71, !dbg !242

and.rhs:                                          ; preds = %while.body70
  %pending_count81 = load i64, ptr %pending_count, align 8, !dbg !245, !tbaa !6
  %gt82 = icmp sgt i64 %pending_count81, 0, !dbg !245
  %gt.i6483 = zext i1 %gt82 to i64, !dbg !245
  %and.r = trunc i64 %gt.i6483 to i1, !dbg !245
  br label %and.merge, !dbg !245

and.merge:                                        ; preds = %and.rhs, %while.body70
  %and = phi i64 [ 0, %while.body70 ], [ %gt.i6483, %and.rhs ], !dbg !245
  %and.l84 = trunc i64 %and to i1, !dbg !245
  br i1 %and.l84, label %and.rhs85, label %and.merge86, !dbg !245

and.rhs85:                                        ; preds = %and.merge
  %fork_unsupported87 = load i64, ptr %fork_unsupported, align 8, !dbg !245, !tbaa !6
  %not.cmp = icmp eq i64 %fork_unsupported87, 0, !dbg !245
  %not = zext i1 %not.cmp to i64, !dbg !245
  %and.r88 = trunc i64 %not to i1, !dbg !245
  br label %and.merge86, !dbg !245

and.merge86:                                      ; preds = %and.rhs85, %and.merge
  %and89 = phi i64 [ 0, %and.merge ], [ %not, %and.rhs85 ], !dbg !245
  %cond90 = trunc i64 %and89 to i1, !dbg !245
  br i1 %cond90, label %then91, label %else92, !dbg !245

then91:                                           ; preds = %and.merge86
  %li = alloca i64, align 8, !dbg !249
  store i64 0, ptr %li, align 8, !dbg !249, !tbaa !6
    #dbg_declare(ptr %li, !205, !DIExpression(), !250)
  br label %while.cond94, !dbg !251

else92:                                           ; preds = %and.merge86
  br label %merge93, !dbg !252

merge93:                                          ; preds = %else92, %merge235
  %ifval242 = phi i64 [ 0, %merge235 ], [ 0, %else92 ], !dbg !252
  %running_count243 = load i64, ptr %running_count, align 8, !dbg !252, !tbaa !6
  %gt244 = icmp sgt i64 %running_count243, 0, !dbg !252
  %gt.i64245 = zext i1 %gt244 to i64, !dbg !252
  %cond246 = trunc i64 %gt.i64245 to i1, !dbg !252
  br i1 %cond246, label %then247, label %else248, !dbg !252

while.cond94:                                     ; preds = %merge129, %then91
  %li97 = load i64, ptr %li, align 8, !dbg !251, !tbaa !6
  %lt98 = icmp slt i64 %li97, %call2, !dbg !251
  %lt.i6499 = zext i1 %lt98 to i64, !dbg !251
  %and.l100 = trunc i64 %lt.i6499 to i1, !dbg !251
  br i1 %and.l100, label %and.rhs101, label %and.merge102, !dbg !251

while.body95:                                     ; preds = %and.merge102
  %state110 = load i64, ptr %state, align 8, !dbg !251, !tbaa !6
  %li111 = load i64, ptr %li, align 8, !dbg !251, !tbaa !6
  %idx112 = call i64 @List.__index(i64 %state110, i64 %li111), !dbg !251
  %eq113 = icmp eq i64 %idx112, 0, !dbg !251
  %eq.i64114 = zext i1 %eq113 to i64, !dbg !251
  %and.l115 = trunc i64 %eq.i64114 to i1, !dbg !251
  br i1 %and.l115, label %and.rhs116, label %and.merge117, !dbg !251

while.end96:                                      ; preds = %and.merge102
  %fork_unsupported231 = load i64, ptr %fork_unsupported, align 8, !dbg !253, !tbaa !6
  %cond232 = trunc i64 %fork_unsupported231 to i1, !dbg !253
  br i1 %cond232, label %then233, label %else234, !dbg !253

and.rhs101:                                       ; preds = %while.cond94
  %running_count103 = load i64, ptr %running_count, align 8, !dbg !251, !tbaa !6
  %max_jobs104 = load i64, ptr %max_jobs, align 8, !dbg !251, !tbaa !6
  %lt105 = icmp slt i64 %running_count103, %max_jobs104, !dbg !251
  %lt.i64106 = zext i1 %lt105 to i64, !dbg !251
  %and.r107 = trunc i64 %lt.i64106 to i1, !dbg !251
  br label %and.merge102, !dbg !251

and.merge102:                                     ; preds = %and.rhs101, %while.cond94
  %and108 = phi i64 [ 0, %while.cond94 ], [ %lt.i64106, %and.rhs101 ], !dbg !251
  %cond109 = trunc i64 %and108 to i1, !dbg !251
  br i1 %cond109, label %while.body95, label %while.end96, !dbg !251

and.rhs116:                                       ; preds = %while.body95
  %plan118 = load i64, ptr %plan, align 8, !dbg !251, !tbaa !6
  %name_str119 = load i64, ptr %name_str, align 8, !dbg !251, !tbaa !6
  %ref = load ptr, ptr %name_str, align 8, !dbg !251, !tbaa !254
  %state120 = load i64, ptr %state, align 8, !dbg !251, !tbaa !6
  %ref121 = load ptr, ptr %state, align 8, !dbg !251, !tbaa !254
  %li122 = load i64, ptr %li, align 8, !dbg !251, !tbaa !6
  %call123 = call i64 @deps_satisfied(i64 %plan118, ptr %ref, ptr %ref121, i64 %li122), !dbg !251
  %and.r124 = trunc i64 %call123 to i1, !dbg !251
  br label %and.merge117, !dbg !251

and.merge117:                                     ; preds = %and.rhs116, %while.body95
  %and125 = phi i64 [ 0, %while.body95 ], [ %call123, %and.rhs116 ], !dbg !251
  %cond126 = trunc i64 %and125 to i1, !dbg !251
  br i1 %cond126, label %then127, label %else128, !dbg !251

then127:                                          ; preds = %and.merge117
  %plan130 = load i64, ptr %plan, align 8, !dbg !256, !tbaa !6
  %li131 = load i64, ptr %li, align 8, !dbg !256, !tbaa !6
  %velac_path132 = load i64, ptr %velac_path, align 8, !dbg !256, !tbaa !6
  %cache_dir133 = load i64, ptr %cache_dir, align 8, !dbg !256, !tbaa !6
  %call134 = call i64 @bd_build_unit_argv(i64 %plan130, i64 %li131, i64 %velac_path132, i64 %cache_dir133), !dbg !256
  %argv = alloca i64, align 8, !dbg !256
  store i64 %call134, ptr %argv, align 8, !dbg !256
    #dbg_declare(ptr %argv, !206, !DIExpression(), !257)
  %verbose135 = load i64, ptr %verbose, align 8, !dbg !256, !tbaa !6
  %cond136 = trunc i64 %verbose135 to i1, !dbg !256
  br i1 %cond136, label %then137, label %else138, !dbg !256

else128:                                          ; preds = %and.merge117
  br label %merge129, !dbg !258

merge129:                                         ; preds = %else128, %merge152
  %ifval228 = phi i64 [ %ifval227, %merge152 ], [ 0, %else128 ], !dbg !258
  %li229 = load i64, ptr %li, align 8, !dbg !253, !tbaa !6
  %add230 = add i64 %li229, 1, !dbg !253
  store i64 %add230, ptr %li, align 8, !dbg !253, !tbaa !6
  br label %while.cond94, !dbg !253

then137:                                          ; preds = %then127
  %name_str140 = load i64, ptr %name_str, align 8, !dbg !256, !tbaa !6
  %li141 = load i64, ptr %li, align 8, !dbg !256, !tbaa !6
  %idx142 = call i64 @List.__index(i64 %name_str140, i64 %li141), !dbg !256
  %call143 = call i64 @be_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %idx142), !dbg !256
  %call144 = call i64 @eprintln(i64 %call143), !dbg !256
  br label %merge139, !dbg !256

else138:                                          ; preds = %then127
  br label %merge139, !dbg !256

merge139:                                         ; preds = %else138, %then137
  %ifval145 = phi i64 [ %call144, %then137 ], [ 0, %else138 ], !dbg !256
  %call146 = call i64 @proc_spawn_local(i64 %call134), !dbg !259
  %p = alloca i64, align 8, !dbg !259
  store i64 %call146, ptr %p, align 8, !dbg !259
    #dbg_declare(ptr %p, !207, !DIExpression(), !260)
  %eq147 = icmp eq i64 %call146, -1, !dbg !259
  %eq.i64148 = zext i1 %eq147 to i64, !dbg !259
  %cond149 = trunc i64 %eq.i64148 to i1, !dbg !259
  br i1 %cond149, label %then150, label %else151, !dbg !259

then150:                                          ; preds = %merge139
  %running_count153 = load i64, ptr %running_count, align 8, !dbg !259, !tbaa !6
  %eq154 = icmp eq i64 %running_count153, 0, !dbg !259
  %eq.i64155 = zext i1 %eq154 to i64, !dbg !259
  %and.l156 = trunc i64 %eq.i64155 to i1, !dbg !259
  br i1 %and.l156, label %and.rhs157, label %and.merge158, !dbg !259

else151:                                          ; preds = %merge139
  %lt186 = icmp slt i64 %call146, 0, !dbg !261
  %lt.i64187 = zext i1 %lt186 to i64, !dbg !261
  %cond188 = trunc i64 %lt.i64187 to i1, !dbg !261
  br i1 %cond188, label %then189, label %else190, !dbg !261

merge152:                                         ; preds = %merge191, %merge169
  %ifval227 = phi i64 [ %call2, %merge169 ], [ 1, %merge191 ], !dbg !258
  br label %merge129, !dbg !258

and.rhs157:                                       ; preds = %then150
  %r159 = load i64, ptr %r, align 8, !dbg !259, !tbaa !6
  %s.ptr160 = inttoptr i64 %r159 to ptr, !dbg !259
  %field161 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr160, i32 0, i32 2, !dbg !259
  %units_built = load i64, ptr %field161, align 8, !dbg !259
  %eq162 = icmp eq i64 %units_built, 0, !dbg !259
  %eq.i64163 = zext i1 %eq162 to i64, !dbg !259
  %and.r164 = trunc i64 %eq.i64163 to i1, !dbg !259
  br label %and.merge158, !dbg !259

and.merge158:                                     ; preds = %and.rhs157, %then150
  %and165 = phi i64 [ 0, %then150 ], [ %eq.i64163, %and.rhs157 ], !dbg !259
  %cond166 = trunc i64 %and165 to i1, !dbg !259
  br i1 %cond166, label %then167, label %else168, !dbg !259

then167:                                          ; preds = %and.merge158
  store i64 1, ptr %fork_unsupported, align 8, !dbg !262, !tbaa !6
  store i64 %call2, ptr %li, align 8, !dbg !263, !tbaa !6
  br label %merge169, !dbg !263

else168:                                          ; preds = %and.merge158
  %r170 = load i64, ptr %r, align 8, !dbg !264, !tbaa !6
  %s.ptr171 = inttoptr i64 %r170 to ptr, !dbg !264
  %field172 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr171, i32 0, i32 2, !dbg !264
  %units_built173 = load i64, ptr %field172, align 8, !dbg !264
  %call174 = call i64 @__vela_i64_to_string(i64 %units_built173), !dbg !264
  %call175 = call i64 @be_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %call174), !dbg !264
  %call176 = call i64 @be_concat(i64 %call175, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !264
  %r177 = load i64, ptr %r, align 8, !dbg !264, !tbaa !6
  %s.ptr178 = inttoptr i64 %r177 to ptr, !dbg !264
  %field179 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr178, i32 0, i32 1, !dbg !264
  store i64 %call176, ptr %field179, align 8, !dbg !264
  %state180 = load i64, ptr %state, align 8, !dbg !264, !tbaa !6
  %ref181 = load ptr, ptr %state, align 8, !dbg !264, !tbaa !254
  %pid182 = load i64, ptr %pid, align 8, !dbg !264, !tbaa !6
  %ref183 = load ptr, ptr %pid, align 8, !dbg !264, !tbaa !254
  %call184 = call i64 @drain_all_running(ptr %ref181, ptr %ref183), !dbg !264
  %r185 = load i64, ptr %r, align 8, !dbg !261, !tbaa !6
  ret i64 %r185, !dbg !261

merge169:                                         ; preds = %then167
  br label %merge152, !dbg !261

then189:                                          ; preds = %else151
  %state192 = load i64, ptr %state, align 8, !dbg !265, !tbaa !6
  %ref193 = load ptr, ptr %state, align 8, !dbg !265, !tbaa !254
  %li194 = load i64, ptr %li, align 8, !dbg !265, !tbaa !6
  %call195 = call i64 @list_i64_set(ptr %ref193, i64 %li194, i64 3), !dbg !265
  store i64 %call195, ptr %state, align 8, !dbg !265, !tbaa !6
  %r196 = load i64, ptr %r, align 8, !dbg !266, !tbaa !6
  %s.ptr197 = inttoptr i64 %r196 to ptr, !dbg !266
  %field198 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr197, i32 0, i32 4, !dbg !266
  %units_failed = load i64, ptr %field198, align 8, !dbg !266
  %add199 = add i64 %units_failed, 1, !dbg !266
  %r200 = load i64, ptr %r, align 8, !dbg !266, !tbaa !6
  %s.ptr201 = inttoptr i64 %r200 to ptr, !dbg !266
  %field202 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr201, i32 0, i32 4, !dbg !266
  store i64 %add199, ptr %field202, align 8, !dbg !266
  %name_str203 = load i64, ptr %name_str, align 8, !dbg !267, !tbaa !6
  %li204 = load i64, ptr %li, align 8, !dbg !267, !tbaa !6
  %idx205 = call i64 @List.__index(i64 %name_str203, i64 %li204), !dbg !267
  %call206 = call i64 @be_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %idx205), !dbg !267
  %r207 = load i64, ptr %r, align 8, !dbg !267, !tbaa !6
  %s.ptr208 = inttoptr i64 %r207 to ptr, !dbg !267
  %field209 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr208, i32 0, i32 1, !dbg !267
  store i64 %call206, ptr %field209, align 8, !dbg !267
  %state210 = load i64, ptr %state, align 8, !dbg !267, !tbaa !6
  %ref211 = load ptr, ptr %state, align 8, !dbg !267, !tbaa !254
  %pid212 = load i64, ptr %pid, align 8, !dbg !267, !tbaa !6
  %ref213 = load ptr, ptr %pid, align 8, !dbg !267, !tbaa !254
  %call214 = call i64 @drain_all_running(ptr %ref211, ptr %ref213), !dbg !267
  %r215 = load i64, ptr %r, align 8, !dbg !268, !tbaa !6
  ret i64 %r215, !dbg !268

else190:                                          ; preds = %else151
  br label %merge191, !dbg !268

merge191:                                         ; preds = %else190
  %state216 = load i64, ptr %state, align 8, !dbg !269, !tbaa !6
  %ref217 = load ptr, ptr %state, align 8, !dbg !269, !tbaa !254
  %li218 = load i64, ptr %li, align 8, !dbg !269, !tbaa !6
  %call219 = call i64 @list_i64_set(ptr %ref217, i64 %li218, i64 1), !dbg !269
  store i64 %call219, ptr %state, align 8, !dbg !269, !tbaa !6
  %pid220 = load i64, ptr %pid, align 8, !dbg !270, !tbaa !6
  %ref221 = load ptr, ptr %pid, align 8, !dbg !270, !tbaa !254
  %li222 = load i64, ptr %li, align 8, !dbg !270, !tbaa !6
  %call223 = call i64 @list_i64_set(ptr %ref221, i64 %li222, i64 %call146), !dbg !270
  store i64 %call223, ptr %pid, align 8, !dbg !270, !tbaa !6
  %running_count224 = load i64, ptr %running_count, align 8, !dbg !271, !tbaa !6
  %add225 = add i64 %running_count224, 1, !dbg !271
  store i64 %add225, ptr %running_count, align 8, !dbg !271, !tbaa !6
  %pending_count226 = load i64, ptr %pending_count, align 8, !dbg !272, !tbaa !6
  %sub = sub i64 %pending_count226, 1, !dbg !272
  store i64 %sub, ptr %pending_count, align 8, !dbg !272, !tbaa !6
  store i64 1, ptr %made_progress, align 8, !dbg !258, !tbaa !6
  br label %merge152, !dbg !258

then233:                                          ; preds = %while.end96
  %call236 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [92 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !253
  %plan237 = load i64, ptr %plan, align 8, !dbg !252, !tbaa !6
  %velac_path238 = load i64, ptr %velac_path, align 8, !dbg !252, !tbaa !6
  %cache_dir239 = load i64, ptr %cache_dir, align 8, !dbg !252, !tbaa !6
  %verbose240 = load i64, ptr %verbose, align 8, !dbg !252, !tbaa !6
  %call241 = call i64 @execute_plan_local(i64 %plan237, i64 %velac_path238, i64 %cache_dir239, i64 %verbose240), !dbg !252
  ret i64 %call241, !dbg !252

else234:                                          ; preds = %while.end96
  br label %merge235, !dbg !252

merge235:                                         ; preds = %else234
  br label %merge93, !dbg !252

then247:                                          ; preds = %merge93
  %j = alloca i64, align 8, !dbg !273
  store i64 0, ptr %j, align 8, !dbg !273, !tbaa !6
    #dbg_declare(ptr %j, !208, !DIExpression(), !274)
  br label %while.cond250, !dbg !275

else248:                                          ; preds = %merge93
  br label %merge249, !dbg !276

merge249:                                         ; preds = %else248, %while.end252
  %ifval354 = phi i64 [ 0, %while.end252 ], [ 0, %else248 ], !dbg !276
  %r355 = load i64, ptr %r, align 8, !dbg !276, !tbaa !6
  %s.ptr356 = inttoptr i64 %r355 to ptr, !dbg !276
  %field357 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr356, i32 0, i32 4, !dbg !276
  %units_failed358 = load i64, ptr %field357, align 8, !dbg !276
  %gt359 = icmp sgt i64 %units_failed358, 0, !dbg !276
  %gt.i64360 = zext i1 %gt359 to i64, !dbg !276
  %cond361 = trunc i64 %gt.i64360 to i1, !dbg !276
  br i1 %cond361, label %then362, label %else363, !dbg !276

while.cond250:                                    ; preds = %merge265, %then247
  %j253 = load i64, ptr %j, align 8, !dbg !275, !tbaa !6
  %lt254 = icmp slt i64 %j253, %call2, !dbg !275
  %lt.i64255 = zext i1 %lt254 to i64, !dbg !275
  %cond256 = trunc i64 %lt.i64255 to i1, !dbg !275
  br i1 %cond256, label %while.body251, label %while.end252, !dbg !275

while.body251:                                    ; preds = %while.cond250
  %state257 = load i64, ptr %state, align 8, !dbg !275, !tbaa !6
  %j258 = load i64, ptr %j, align 8, !dbg !275, !tbaa !6
  %idx259 = call i64 @List.__index(i64 %state257, i64 %j258), !dbg !275
  %eq260 = icmp eq i64 %idx259, 1, !dbg !275
  %eq.i64261 = zext i1 %eq260 to i64, !dbg !275
  %cond262 = trunc i64 %eq.i64261 to i1, !dbg !275
  br i1 %cond262, label %then263, label %else264, !dbg !275

while.end252:                                     ; preds = %while.cond250
  br label %merge249, !dbg !276

then263:                                          ; preds = %while.body251
  %pid266 = load i64, ptr %pid, align 8, !dbg !277, !tbaa !6
  %j267 = load i64, ptr %j, align 8, !dbg !277, !tbaa !6
  %idx268 = call i64 @List.__index(i64 %pid266, i64 %j267), !dbg !277
  %p_j = alloca i64, align 8, !dbg !277
  store i64 %idx268, ptr %p_j, align 8, !dbg !277
    #dbg_declare(ptr %p_j, !209, !DIExpression(), !278)
  %call269 = call i64 @proc_try_reap(i64 %idx268), !dbg !279
  %rc = alloca i64, align 8, !dbg !279
  store i64 %call269, ptr %rc, align 8, !dbg !279
    #dbg_declare(ptr %rc, !210, !DIExpression(), !280)
  %ge = icmp sge i64 %call269, 0, !dbg !279
  %ge.i64 = zext i1 %ge to i64, !dbg !279
  %cond270 = trunc i64 %ge.i64 to i1, !dbg !279
  br i1 %cond270, label %then271, label %else272, !dbg !279

else264:                                          ; preds = %while.body251
  br label %merge265, !dbg !281

merge265:                                         ; preds = %else264, %merge273
  %ifval351 = phi i64 [ %ifval350, %merge273 ], [ 0, %else264 ], !dbg !281
  %j352 = load i64, ptr %j, align 8, !dbg !276, !tbaa !6
  %add353 = add i64 %j352, 1, !dbg !276
  store i64 %add353, ptr %j, align 8, !dbg !276, !tbaa !6
  br label %while.cond250, !dbg !276

then271:                                          ; preds = %then263
  %eq274 = icmp eq i64 %call269, 0, !dbg !279
  %eq.i64275 = zext i1 %eq274 to i64, !dbg !279
  %cond276 = trunc i64 %eq.i64275 to i1, !dbg !279
  br i1 %cond276, label %then277, label %else278, !dbg !279

else272:                                          ; preds = %then263
  %eq318 = icmp eq i64 %call269, -2, !dbg !282
  %eq.i64319 = zext i1 %eq318 to i64, !dbg !282
  %cond320 = trunc i64 %eq.i64319 to i1, !dbg !282
  br i1 %cond320, label %then321, label %else322, !dbg !282

merge273:                                         ; preds = %merge323, %merge279
  %ifval350 = phi i64 [ 1, %merge279 ], [ %ifval349, %merge323 ], !dbg !281
  br label %merge265, !dbg !281

then277:                                          ; preds = %then271
  %state280 = load i64, ptr %state, align 8, !dbg !283, !tbaa !6
  %ref281 = load ptr, ptr %state, align 8, !dbg !283, !tbaa !254
  %j282 = load i64, ptr %j, align 8, !dbg !283, !tbaa !6
  %call283 = call i64 @list_i64_set(ptr %ref281, i64 %j282, i64 2), !dbg !283
  store i64 %call283, ptr %state, align 8, !dbg !283, !tbaa !6
  %r284 = load i64, ptr %r, align 8, !dbg !284, !tbaa !6
  %s.ptr285 = inttoptr i64 %r284 to ptr, !dbg !284
  %field286 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr285, i32 0, i32 2, !dbg !284
  %units_built287 = load i64, ptr %field286, align 8, !dbg !284
  %add288 = add i64 %units_built287, 1, !dbg !284
  %r289 = load i64, ptr %r, align 8, !dbg !284, !tbaa !6
  %s.ptr290 = inttoptr i64 %r289 to ptr, !dbg !284
  %field291 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr290, i32 0, i32 2, !dbg !284
  store i64 %add288, ptr %field291, align 8, !dbg !284
  br label %merge279, !dbg !284

else278:                                          ; preds = %then271
  %state292 = load i64, ptr %state, align 8, !dbg !285, !tbaa !6
  %ref293 = load ptr, ptr %state, align 8, !dbg !285, !tbaa !254
  %j294 = load i64, ptr %j, align 8, !dbg !285, !tbaa !6
  %call295 = call i64 @list_i64_set(ptr %ref293, i64 %j294, i64 3), !dbg !285
  store i64 %call295, ptr %state, align 8, !dbg !285, !tbaa !6
  %r296 = load i64, ptr %r, align 8, !dbg !286, !tbaa !6
  %s.ptr297 = inttoptr i64 %r296 to ptr, !dbg !286
  %field298 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr297, i32 0, i32 4, !dbg !286
  %units_failed299 = load i64, ptr %field298, align 8, !dbg !286
  %add300 = add i64 %units_failed299, 1, !dbg !286
  %r301 = load i64, ptr %r, align 8, !dbg !286, !tbaa !6
  %s.ptr302 = inttoptr i64 %r301 to ptr, !dbg !286
  %field303 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr302, i32 0, i32 4, !dbg !286
  store i64 %add300, ptr %field303, align 8, !dbg !286
  %name_str304 = load i64, ptr %name_str, align 8, !dbg !287, !tbaa !6
  %j305 = load i64, ptr %j, align 8, !dbg !287, !tbaa !6
  %idx306 = call i64 @List.__index(i64 %name_str304, i64 %j305), !dbg !287
  %call307 = call i64 @be_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 %idx306), !dbg !287
  %r308 = load i64, ptr %r, align 8, !dbg !287, !tbaa !6
  %s.ptr309 = inttoptr i64 %r308 to ptr, !dbg !287
  %field310 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr309, i32 0, i32 1, !dbg !287
  store i64 %call307, ptr %field310, align 8, !dbg !287
  br label %merge279, !dbg !287

merge279:                                         ; preds = %else278, %then277
  %ifval311 = phi i64 [ %add288, %then277 ], [ %call307, %else278 ], !dbg !287
  %pid312 = load i64, ptr %pid, align 8, !dbg !288, !tbaa !6
  %ref313 = load ptr, ptr %pid, align 8, !dbg !288, !tbaa !254
  %j314 = load i64, ptr %j, align 8, !dbg !288, !tbaa !6
  %call315 = call i64 @list_i64_set(ptr %ref313, i64 %j314, i64 0), !dbg !288
  store i64 %call315, ptr %pid, align 8, !dbg !288, !tbaa !6
  %running_count316 = load i64, ptr %running_count, align 8, !dbg !289, !tbaa !6
  %sub317 = sub i64 %running_count316, 1, !dbg !289
  store i64 %sub317, ptr %running_count, align 8, !dbg !289, !tbaa !6
  store i64 1, ptr %made_progress, align 8, !dbg !282, !tbaa !6
  br label %merge273, !dbg !282

then321:                                          ; preds = %else272
  %state324 = load i64, ptr %state, align 8, !dbg !290, !tbaa !6
  %ref325 = load ptr, ptr %state, align 8, !dbg !290, !tbaa !254
  %j326 = load i64, ptr %j, align 8, !dbg !290, !tbaa !6
  %call327 = call i64 @list_i64_set(ptr %ref325, i64 %j326, i64 3), !dbg !290
  store i64 %call327, ptr %state, align 8, !dbg !290, !tbaa !6
  %r328 = load i64, ptr %r, align 8, !dbg !291, !tbaa !6
  %s.ptr329 = inttoptr i64 %r328 to ptr, !dbg !291
  %field330 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr329, i32 0, i32 4, !dbg !291
  %units_failed331 = load i64, ptr %field330, align 8, !dbg !291
  %add332 = add i64 %units_failed331, 1, !dbg !291
  %r333 = load i64, ptr %r, align 8, !dbg !291, !tbaa !6
  %s.ptr334 = inttoptr i64 %r333 to ptr, !dbg !291
  %field335 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr334, i32 0, i32 4, !dbg !291
  store i64 %add332, ptr %field335, align 8, !dbg !291
  %name_str336 = load i64, ptr %name_str, align 8, !dbg !292, !tbaa !6
  %j337 = load i64, ptr %j, align 8, !dbg !292, !tbaa !6
  %idx338 = call i64 @List.__index(i64 %name_str336, i64 %j337), !dbg !292
  %call339 = call i64 @be_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 %idx338), !dbg !292
  %r340 = load i64, ptr %r, align 8, !dbg !292, !tbaa !6
  %s.ptr341 = inttoptr i64 %r340 to ptr, !dbg !292
  %field342 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr341, i32 0, i32 1, !dbg !292
  store i64 %call339, ptr %field342, align 8, !dbg !292
  %pid343 = load i64, ptr %pid, align 8, !dbg !293, !tbaa !6
  %ref344 = load ptr, ptr %pid, align 8, !dbg !293, !tbaa !254
  %j345 = load i64, ptr %j, align 8, !dbg !293, !tbaa !6
  %call346 = call i64 @list_i64_set(ptr %ref344, i64 %j345, i64 0), !dbg !293
  store i64 %call346, ptr %pid, align 8, !dbg !293, !tbaa !6
  %running_count347 = load i64, ptr %running_count, align 8, !dbg !294, !tbaa !6
  %sub348 = sub i64 %running_count347, 1, !dbg !294
  store i64 %sub348, ptr %running_count, align 8, !dbg !294, !tbaa !6
  store i64 1, ptr %made_progress, align 8, !dbg !281, !tbaa !6
  br label %merge323, !dbg !281

else322:                                          ; preds = %else272
  br label %merge323, !dbg !281

merge323:                                         ; preds = %else322, %then321
  %ifval349 = phi i64 [ 1, %then321 ], [ 0, %else322 ], !dbg !281
  br label %merge273, !dbg !281

then362:                                          ; preds = %merge249
  %state365 = load i64, ptr %state, align 8, !dbg !276, !tbaa !6
  %ref366 = load ptr, ptr %state, align 8, !dbg !276, !tbaa !254
  %pid367 = load i64, ptr %pid, align 8, !dbg !276, !tbaa !6
  %ref368 = load ptr, ptr %pid, align 8, !dbg !276, !tbaa !254
  %call369 = call i64 @drain_all_running(ptr %ref366, ptr %ref368), !dbg !276
  %r370 = load i64, ptr %r, align 8, !dbg !295, !tbaa !6
  ret i64 %r370, !dbg !295

else363:                                          ; preds = %merge249
  br label %merge364, !dbg !295

merge364:                                         ; preds = %else363
  %made_progress371 = load i64, ptr %made_progress, align 8, !dbg !295, !tbaa !6
  %not.cmp372 = icmp eq i64 %made_progress371, 0, !dbg !295
  %not373 = zext i1 %not.cmp372 to i64, !dbg !295
  %cond374 = trunc i64 %not373 to i1, !dbg !295
  br i1 %cond374, label %then375, label %else376, !dbg !295

then375:                                          ; preds = %merge364
  %running_count378 = load i64, ptr %running_count, align 8, !dbg !295, !tbaa !6
  %gt379 = icmp sgt i64 %running_count378, 0, !dbg !295
  %gt.i64380 = zext i1 %gt379 to i64, !dbg !295
  %cond381 = trunc i64 %gt.i64380 to i1, !dbg !295
  br i1 %cond381, label %then382, label %else383, !dbg !295

else376:                                          ; preds = %merge364
  br label %merge377, !dbg !296

merge377:                                         ; preds = %else376, %merge384
  %ifval390 = phi i64 [ %call385, %merge384 ], [ 0, %else376 ], !dbg !296
  br label %while.cond69, !dbg !296

then382:                                          ; preds = %then375
  %call385 = call i64 @__vela_thread_sleep_ns(i64 1000000), !dbg !295
  br label %merge384, !dbg !295

else383:                                          ; preds = %then375
  %r386 = load i64, ptr %r, align 8, !dbg !297, !tbaa !6
  %s.ptr387 = inttoptr i64 %r386 to ptr, !dbg !297
  %field388 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr387, i32 0, i32 1, !dbg !297
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [55 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %field388, align 8, !dbg !297
  %r389 = load i64, ptr %r, align 8, !dbg !296, !tbaa !6
  ret i64 %r389, !dbg !296

merge384:                                         ; preds = %then382
  br label %merge377, !dbg !296
}

declare i64 @build_plan_unit_count(i64)

declare i64 @build_plan_unit_name(i64, i64)

declare i64 @build_plan_unit_action(i64, i64)

declare i64 @build_action_remote()

declare i64 @build_action_cache_hit()

declare i64 @List.__index(i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/mod/build_executor.vl", directory: ".")
!2 = distinct !DISubprogram(name: "be_concat", linkageName: "be_concat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 67, column: 45, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "be_store_u64_le", linkageName: "be_store_u64_le", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !11)
!11 = !{!12, !14, !15, !16}
!12 = !DILocalVariable(name: "v", scope: !10, file: !1, line: 70, type: !13)
!13 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!14 = !DILocalVariable(name: "k", scope: !10, file: !1, line: 71, type: !13)
!15 = !DILocalVariable(name: "b", scope: !10, file: !1, line: 73, type: !13)
!16 = !DILocalVariable(name: "bb", scope: !10, file: !1, line: 74, type: !13)
!17 = !DILocation(line: 70, column: 5, scope: !10)
!18 = !DILocation(line: 70, scope: !10)
!19 = !DILocation(line: 71, column: 5, scope: !10)
!20 = !DILocation(line: 71, scope: !10)
!21 = !DILocation(line: 72, column: 5, scope: !10)
!22 = !DILocation(line: 73, column: 9, scope: !10)
!23 = !DILocation(line: 73, scope: !10)
!24 = !DILocation(line: 74, column: 9, scope: !10)
!25 = !DILocation(line: 74, scope: !10)
!26 = !DILocation(line: 78, column: 11, scope: !10)
!27 = !DILocation(line: 75, column: 24, scope: !10)
!28 = !DILocation(line: 77, column: 11, scope: !10)
!29 = distinct !DISubprogram(name: "be_cstrify", linkageName: "be_cstrify", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !30)
!30 = !{!31, !32, !33}
!31 = !DILocalVariable(name: "n", scope: !29, file: !1, line: 83, type: !13)
!32 = !DILocalVariable(name: "buf", scope: !29, file: !1, line: 84, type: !13)
!33 = !DILocalVariable(name: "i", scope: !29, file: !1, line: 86, type: !13)
!34 = !DILocation(line: 83, column: 5, scope: !29)
!35 = !DILocation(line: 83, scope: !29)
!36 = !DILocation(line: 84, column: 5, scope: !29)
!37 = !DILocation(line: 84, scope: !29)
!38 = !DILocation(line: 85, column: 19, scope: !29)
!39 = !DILocation(line: 86, column: 5, scope: !29)
!40 = !DILocation(line: 86, scope: !29)
!41 = !DILocation(line: 87, column: 5, scope: !29)
!42 = !DILocation(line: 89, column: 11, scope: !29)
!43 = !DILocation(line: 92, column: 5, scope: !29)
!44 = distinct !DISubprogram(name: "be_build_argv_array", linkageName: "be_build_argv_array", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !45)
!45 = !{!46, !47, !48, !49}
!46 = !DILocalVariable(name: "n", scope: !44, file: !1, line: 96, type: !13)
!47 = !DILocalVariable(name: "arr", scope: !44, file: !1, line: 97, type: !13)
!48 = !DILocalVariable(name: "i", scope: !44, file: !1, line: 99, type: !13)
!49 = !DILocalVariable(name: "cs", scope: !44, file: !1, line: 101, type: !13)
!50 = !DILocation(line: 96, column: 5, scope: !44)
!51 = !DILocation(line: 96, scope: !44)
!52 = !DILocation(line: 97, column: 5, scope: !44)
!53 = !DILocation(line: 97, scope: !44)
!54 = !DILocation(line: 98, column: 19, scope: !44)
!55 = !DILocation(line: 99, column: 5, scope: !44)
!56 = !DILocation(line: 99, scope: !44)
!57 = !DILocation(line: 100, column: 5, scope: !44)
!58 = !DILocation(line: 101, column: 9, scope: !44)
!59 = !DILocation(line: 101, scope: !44)
!60 = !DILocation(line: 104, column: 11, scope: !44)
!61 = !DILocation(line: 107, column: 5, scope: !44)
!62 = !DILocation(line: 102, column: 22, scope: !44)
!63 = distinct !DISubprogram(name: "proc_spawn_local", linkageName: "proc_spawn_local", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !64)
!64 = !{!65, !66, !67, !68, !69, !70}
!65 = !DILocalVariable(name: "path", scope: !63, file: !1, line: 114, type: !13)
!66 = !DILocalVariable(name: "path_cstr", scope: !63, file: !1, line: 115, type: !13)
!67 = !DILocalVariable(name: "argv_buf", scope: !63, file: !1, line: 117, type: !13)
!68 = !DILocalVariable(name: "pid", scope: !63, file: !1, line: 120, type: !13)
!69 = !DILocalVariable(name: "path_str", scope: !63, file: !1, line: 123, type: !13)
!70 = !DILocalVariable(name: "argv_u64", scope: !63, file: !1, line: 124, type: !13)
!71 = !DILocation(line: 113, column: 26, scope: !63)
!72 = !DILocation(line: 114, column: 5, scope: !63)
!73 = !DILocation(line: 114, scope: !63)
!74 = !DILocation(line: 115, column: 5, scope: !63)
!75 = !DILocation(line: 115, scope: !63)
!76 = !DILocation(line: 116, column: 25, scope: !63)
!77 = !DILocation(line: 117, column: 5, scope: !63)
!78 = !DILocation(line: 117, scope: !63)
!79 = !DILocation(line: 118, column: 24, scope: !63)
!80 = !DILocation(line: 120, column: 5, scope: !63)
!81 = !DILocation(line: 120, scope: !63)
!82 = !DILocation(line: 121, column: 18, scope: !63)
!83 = !DILocation(line: 123, column: 9, scope: !63)
!84 = !DILocation(line: 123, scope: !63)
!85 = !DILocation(line: 124, column: 9, scope: !63)
!86 = !DILocation(line: 124, scope: !63)
!87 = !DILocation(line: 128, column: 5, scope: !63)
!88 = distinct !DISubprogram(name: "proc_try_reap", linkageName: "proc_try_reap", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !89)
!89 = !{!90, !91, !92, !93, !94}
!90 = !DILocalVariable(name: "pid_u64", scope: !88, file: !1, line: 137, type: !13)
!91 = !DILocalVariable(name: "packed", scope: !88, file: !1, line: 138, type: !13)
!92 = !DILocalVariable(name: "lo32", scope: !88, file: !1, line: 139, type: !13)
!93 = !DILocalVariable(name: "reaped_neg1", scope: !88, file: !1, line: 141, type: !13)
!94 = !DILocalVariable(name: "status_i64", scope: !88, file: !1, line: 144, type: !13)
!95 = !DILocation(line: 136, column: 19, scope: !88)
!96 = !DILocation(line: 137, column: 5, scope: !88)
!97 = !DILocation(line: 137, scope: !88)
!98 = !DILocation(line: 138, column: 5, scope: !88)
!99 = !DILocation(line: 138, scope: !88)
!100 = !DILocation(line: 139, column: 5, scope: !88)
!101 = !DILocation(line: 139, scope: !88)
!102 = !DILocation(line: 140, column: 20, scope: !88)
!103 = !DILocation(line: 141, column: 5, scope: !88)
!104 = !DILocation(line: 141, scope: !88)
!105 = !DILocation(line: 142, column: 30, scope: !88)
!106 = !DILocation(line: 144, column: 5, scope: !88)
!107 = !DILocation(line: 144, scope: !88)
!108 = !DILocation(line: 145, column: 5, scope: !88)
!109 = distinct !DISubprogram(name: "proc_wait_blocking", linkageName: "proc_wait_blocking", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !110)
!110 = !{!111, !112, !113}
!111 = !DILocalVariable(name: "pid_u64", scope: !109, file: !1, line: 150, type: !13)
!112 = !DILocalVariable(name: "packed", scope: !109, file: !1, line: 151, type: !13)
!113 = !DILocalVariable(name: "status_i64", scope: !109, file: !1, line: 152, type: !13)
!114 = !DILocation(line: 149, column: 19, scope: !109)
!115 = !DILocation(line: 150, column: 5, scope: !109)
!116 = !DILocation(line: 150, scope: !109)
!117 = !DILocation(line: 151, column: 5, scope: !109)
!118 = !DILocation(line: 151, scope: !109)
!119 = !DILocation(line: 152, column: 5, scope: !109)
!120 = !DILocation(line: 152, scope: !109)
!121 = !DILocation(line: 153, column: 5, scope: !109)
!122 = distinct !DISubprogram(name: "list_i64_set", linkageName: "list_i64_set", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !123)
!123 = !{!124, !125, !126}
!124 = !DILocalVariable(name: "out", scope: !122, file: !1, line: 159, type: !13)
!125 = !DILocalVariable(name: "k", scope: !122, file: !1, line: 160, type: !13)
!126 = !DILocalVariable(name: "n", scope: !122, file: !1, line: 161, type: !13)
!127 = !DILocation(line: 159, column: 5, scope: !122)
!128 = !DILocation(line: 159, scope: !122)
!129 = !DILocation(line: 160, column: 5, scope: !122)
!130 = !DILocation(line: 160, scope: !122)
!131 = !DILocation(line: 161, column: 5, scope: !122)
!132 = !DILocation(line: 161, scope: !122)
!133 = !DILocation(line: 162, column: 5, scope: !122)
!134 = !DILocation(line: 166, column: 5, scope: !122)
!135 = !DILocation(line: 164, column: 11, scope: !122)
!136 = distinct !DISubprogram(name: "find_unit_idx", linkageName: "find_unit_idx", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !137)
!137 = !{!138, !139}
!138 = !DILocalVariable(name: "i", scope: !136, file: !1, line: 170, type: !13)
!139 = !DILocalVariable(name: "n", scope: !136, file: !1, line: 171, type: !13)
!140 = !DILocation(line: 170, column: 5, scope: !136)
!141 = !DILocation(line: 170, scope: !136)
!142 = !DILocation(line: 171, column: 5, scope: !136)
!143 = !DILocation(line: 171, scope: !136)
!144 = !DILocation(line: 172, column: 5, scope: !136)
!145 = !DILocation(line: 176, column: 5, scope: !136)
!146 = !DILocation(line: 173, column: 34, scope: !136)
!147 = !DILocation(line: 174, column: 11, scope: !136)
!148 = distinct !DISubprogram(name: "deps_satisfied", linkageName: "deps_satisfied", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !149)
!149 = !{!150, !151, !152, !153, !154}
!150 = !DILocalVariable(name: "dc", scope: !148, file: !1, line: 180, type: !13)
!151 = !DILocalVariable(name: "d", scope: !148, file: !1, line: 181, type: !13)
!152 = !DILocalVariable(name: "dn", scope: !148, file: !1, line: 183, type: !13)
!153 = !DILocalVariable(name: "idx", scope: !148, file: !1, line: 184, type: !13)
!154 = !DILocalVariable(name: "st", scope: !148, file: !1, line: 189, type: !13)
!155 = !DILocation(line: 180, column: 5, scope: !148)
!156 = !DILocation(line: 180, scope: !148)
!157 = !DILocation(line: 181, column: 5, scope: !148)
!158 = !DILocation(line: 181, scope: !148)
!159 = !DILocation(line: 182, column: 5, scope: !148)
!160 = !DILocation(line: 183, column: 9, scope: !148)
!161 = !DILocation(line: 183, scope: !148)
!162 = !DILocation(line: 184, column: 9, scope: !148)
!163 = !DILocation(line: 184, scope: !148)
!164 = !DILocation(line: 193, column: 5, scope: !148)
!165 = !DILocation(line: 187, column: 13, scope: !148)
!166 = !DILocation(line: 189, column: 9, scope: !148)
!167 = !DILocation(line: 189, scope: !148)
!168 = !DILocation(line: 190, column: 34, scope: !148)
!169 = !DILocation(line: 191, column: 11, scope: !148)
!170 = distinct !DISubprogram(name: "drain_all_running", linkageName: "drain_all_running", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !171)
!171 = !{!172, !173, !174, !175, !176}
!172 = !DILocalVariable(name: "new_state", scope: !170, file: !1, line: 197, type: !13)
!173 = !DILocalVariable(name: "i", scope: !170, file: !1, line: 198, type: !13)
!174 = !DILocalVariable(name: "n", scope: !170, file: !1, line: 199, type: !13)
!175 = !DILocalVariable(name: "st", scope: !170, file: !1, line: 201, type: !13)
!176 = !DILocalVariable(name: "p", scope: !170, file: !1, line: 203, type: !13)
!177 = !DILocation(line: 197, column: 5, scope: !170)
!178 = !DILocation(line: 197, scope: !170)
!179 = !DILocation(line: 198, column: 5, scope: !170)
!180 = !DILocation(line: 198, scope: !170)
!181 = !DILocation(line: 199, column: 5, scope: !170)
!182 = !DILocation(line: 199, scope: !170)
!183 = !DILocation(line: 200, column: 5, scope: !170)
!184 = !DILocation(line: 201, column: 9, scope: !170)
!185 = !DILocation(line: 201, scope: !170)
!186 = !DILocation(line: 211, column: 5, scope: !170)
!187 = !DILocation(line: 203, column: 13, scope: !170)
!188 = !DILocation(line: 203, scope: !170)
!189 = !DILocation(line: 209, column: 11, scope: !170)
!190 = distinct !DISubprogram(name: "execute_plan_parallel", linkageName: "execute_plan_parallel", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !191)
!191 = !{!192, !193, !194, !195, !196, !197, !198, !199, !200, !201, !202, !203, !204, !205, !206, !207, !208, !209, !210}
!192 = !DILocalVariable(name: "r", scope: !190, file: !1, line: 221, type: !13)
!193 = !DILocalVariable(name: "n", scope: !190, file: !1, line: 222, type: !13)
!194 = !DILocalVariable(name: "max_jobs", scope: !190, file: !1, line: 225, type: !13)
!195 = !DILocalVariable(name: "state", scope: !190, file: !1, line: 229, type: !13)
!196 = !DILocalVariable(name: "pid", scope: !190, file: !1, line: 230, type: !13)
!197 = !DILocalVariable(name: "name_str", scope: !190, file: !1, line: 231, type: !13)
!198 = !DILocalVariable(name: "i", scope: !190, file: !1, line: 233, type: !13)
!199 = !DILocalVariable(name: "action", scope: !190, file: !1, line: 237, type: !13)
!200 = !DILocalVariable(name: "pending_count", scope: !190, file: !1, line: 252, type: !13)
!201 = !DILocalVariable(name: "pi", scope: !190, file: !1, line: 253, type: !13)
!202 = !DILocalVariable(name: "running_count", scope: !190, file: !1, line: 259, type: !13)
!203 = !DILocalVariable(name: "fork_unsupported", scope: !190, file: !1, line: 260, type: !13)
!204 = !DILocalVariable(name: "made_progress", scope: !190, file: !1, line: 263, type: !13)
!205 = !DILocalVariable(name: "li", scope: !190, file: !1, line: 267, type: !13)
!206 = !DILocalVariable(name: "argv", scope: !190, file: !1, line: 270, type: !13)
!207 = !DILocalVariable(name: "p", scope: !190, file: !1, line: 274, type: !13)
!208 = !DILocalVariable(name: "j", scope: !190, file: !1, line: 313, type: !13)
!209 = !DILocalVariable(name: "p_j", scope: !190, file: !1, line: 316, type: !13)
!210 = !DILocalVariable(name: "rc", scope: !190, file: !1, line: 317, type: !13)
!211 = !DILocation(line: 221, column: 5, scope: !190)
!212 = !DILocation(line: 221, scope: !190)
!213 = !DILocation(line: 222, column: 5, scope: !190)
!214 = !DILocation(line: 222, scope: !190)
!215 = !DILocation(line: 225, column: 5, scope: !190)
!216 = !DILocation(line: 225, scope: !190)
!217 = !DILocation(line: 226, column: 32, scope: !190)
!218 = !DILocation(line: 229, column: 5, scope: !190)
!219 = !DILocation(line: 229, scope: !190)
!220 = !DILocation(line: 230, column: 5, scope: !190)
!221 = !DILocation(line: 230, scope: !190)
!222 = !DILocation(line: 231, column: 5, scope: !190)
!223 = !DILocation(line: 231, scope: !190)
!224 = !DILocation(line: 233, column: 5, scope: !190)
!225 = !DILocation(line: 233, scope: !190)
!226 = !DILocation(line: 234, column: 5, scope: !190)
!227 = !DILocation(line: 237, column: 9, scope: !190)
!228 = !DILocation(line: 237, scope: !190)
!229 = !DILocation(line: 252, column: 5, scope: !190)
!230 = !DILocation(line: 252, scope: !190)
!231 = !DILocation(line: 253, column: 5, scope: !190)
!232 = !DILocation(line: 253, scope: !190)
!233 = !DILocation(line: 254, column: 5, scope: !190)
!234 = !DILocation(line: 239, column: 25, scope: !190)
!235 = !DILocation(line: 240, column: 13, scope: !190)
!236 = !DILocation(line: 244, column: 29, scope: !190)
!237 = !DILocation(line: 248, column: 11, scope: !190)
!238 = !DILocation(line: 259, column: 5, scope: !190)
!239 = !DILocation(line: 259, scope: !190)
!240 = !DILocation(line: 260, column: 5, scope: !190)
!241 = !DILocation(line: 260, scope: !190)
!242 = !DILocation(line: 262, column: 5, scope: !190)
!243 = !DILocation(line: 255, column: 43, scope: !190)
!244 = !DILocation(line: 256, column: 12, scope: !190)
!245 = !DILocation(line: 263, column: 9, scope: !190)
!246 = !DILocation(line: 263, scope: !190)
!247 = !DILocation(line: 360, column: 10, scope: !190)
!248 = !DILocation(line: 361, column: 5, scope: !190)
!249 = !DILocation(line: 267, column: 13, scope: !190)
!250 = !DILocation(line: 267, scope: !190)
!251 = !DILocation(line: 268, column: 13, scope: !190)
!252 = !DILocation(line: 307, column: 17, scope: !190)
!253 = !DILocation(line: 302, column: 20, scope: !190)
!254 = !{!255, !255, i64 0}
!255 = !{!"vela_ptr", !8, i64 0}
!256 = !DILocation(line: 270, column: 21, scope: !190)
!257 = !DILocation(line: 270, scope: !190)
!258 = !DILocation(line: 299, column: 39, scope: !190)
!259 = !DILocation(line: 274, column: 21, scope: !190)
!260 = !DILocation(line: 274, scope: !190)
!261 = !DILocation(line: 285, column: 29, scope: !190)
!262 = !DILocation(line: 279, column: 46, scope: !190)
!263 = !DILocation(line: 280, column: 32, scope: !190)
!264 = !DILocation(line: 283, column: 41, scope: !190)
!265 = !DILocation(line: 289, column: 35, scope: !190)
!266 = !DILocation(line: 290, column: 44, scope: !190)
!267 = !DILocation(line: 291, column: 41, scope: !190)
!268 = !DILocation(line: 293, column: 29, scope: !190)
!269 = !DILocation(line: 295, column: 31, scope: !190)
!270 = !DILocation(line: 296, column: 29, scope: !190)
!271 = !DILocation(line: 297, column: 39, scope: !190)
!272 = !DILocation(line: 298, column: 39, scope: !190)
!273 = !DILocation(line: 313, column: 13, scope: !190)
!274 = !DILocation(line: 313, scope: !190)
!275 = !DILocation(line: 314, column: 13, scope: !190)
!276 = !DILocation(line: 341, column: 19, scope: !190)
!277 = !DILocation(line: 316, column: 21, scope: !190)
!278 = !DILocation(line: 316, scope: !190)
!279 = !DILocation(line: 317, column: 21, scope: !190)
!280 = !DILocation(line: 317, scope: !190)
!281 = !DILocation(line: 337, column: 43, scope: !190)
!282 = !DILocation(line: 329, column: 39, scope: !190)
!283 = !DILocation(line: 320, column: 35, scope: !190)
!284 = !DILocation(line: 321, column: 43, scope: !190)
!285 = !DILocation(line: 323, column: 35, scope: !190)
!286 = !DILocation(line: 324, column: 44, scope: !190)
!287 = !DILocation(line: 325, column: 41, scope: !190)
!288 = !DILocation(line: 327, column: 29, scope: !190)
!289 = !DILocation(line: 328, column: 39, scope: !190)
!290 = !DILocation(line: 332, column: 35, scope: !190)
!291 = !DILocation(line: 333, column: 44, scope: !190)
!292 = !DILocation(line: 334, column: 41, scope: !190)
!293 = !DILocation(line: 335, column: 33, scope: !190)
!294 = !DILocation(line: 336, column: 43, scope: !190)
!295 = !DILocation(line: 347, column: 13, scope: !190)
!296 = !DILocation(line: 355, column: 17, scope: !190)
!297 = !DILocation(line: 354, column: 29, scope: !190)
