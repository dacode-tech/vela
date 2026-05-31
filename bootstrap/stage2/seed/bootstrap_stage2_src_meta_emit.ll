; ModuleID = 'bootstrap/stage2/src/meta/emit.vl'
source_filename = "bootstrap/stage2/src/meta/emit.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"<unresolved>\00" }>
@.vstr.1 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"&mut \00" }>
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"&\00" }>
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"<unresolved>\00" }>
@.vstr.6 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.7 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.8 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"<\00" }>
@.vstr.9 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c">\00" }>
@.vstr.10 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.11 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"<unresolved>\00" }>
@.vstr.12 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"<unresolved>\00" }>
@.vstr.13 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.14 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.15 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fn\00" }>
@.vstr.16 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"struct\00" }>
@.vstr.17 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.18 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"enum\00" }>
@.vstr.19 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"=\00" }>
@.vstr.20 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"@\00" }>
@.vstr.21 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"# vlmeta v1\00" }>
@.vstr.22 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"main\00" }>
@.vstr.23 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"__vela_user_main\00" }>
@.vstr.24 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.25 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.26 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"vela: warning: could not write .vlmeta: \00" }>

declare i64 @__libc_write(i64, i64, i64)

declare i64 @__libc_close(i64)

declare i64 @__libc_strlen(i64)

declare i64 @mod_create_file(i64)

declare i64 @vela_str_concat3(i64, i64, i64)

declare i64 @fmt_tab_str()

declare i64 @fmt_newline_str()

declare i64 @strlen(i64)

declare i64 @eprint(i64)

declare i64 @eprintln(i64)

declare i64 @__vela_i64_to_string(i64)

define i64 @type_expr_str(i64 %0) !dbg !2 {
entry:
  %te = alloca i64, align 8
  store i64 %0, ptr %te, align 8
  %te1 = load i64, ptr %te, align 8, !tbaa !19
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %te1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !23
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !24

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %te1, 8
  %call = call i64 @NamedTypeExpr.__field_get_name(i64 %payload), !dbg !25
  %nm = alloca i64, align 8, !dbg !25
  store i64 %call, ptr %nm, align 8, !dbg !25
    #dbg_declare(ptr %nm, !6, !DIExpression(), !26)
  %call2 = call i64 @strlen(i64 %call), !dbg !27
  %nlen = alloca i64, align 8, !dbg !27
  store i64 %call2, ptr %nlen, align 8, !dbg !27
    #dbg_declare(ptr %nlen, !8, !DIExpression(), !28)
  %eq = icmp eq i64 %call2, 0, !dbg !27
  %eq.i64 = zext i1 %eq to i64, !dbg !27
  %cond = trunc i64 %eq.i64 to i1, !dbg !27
  br i1 %cond, label %then, label %else, !dbg !27

match.next:                                       ; preds = %entry
  %match.cmp4 = icmp eq i64 %tag, 2, !dbg !29
  br i1 %match.cmp4, label %match.arm3, label %match.next5, !dbg !29

then:                                             ; preds = %match.arm
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !30

else:                                             ; preds = %match.arm
  br label %merge, !dbg !30

merge:                                            ; preds = %else
  ret i64 %call, !dbg !29

match.arm3:                                       ; preds = %match.next
  %payload6 = ashr i64 %te1, 8, !dbg !29
  %call7 = call i64 @RefTypeExpr.__field_get_elem(i64 %payload6), !dbg !31
  %inner = alloca i64, align 8, !dbg !31
  store i64 %call7, ptr %inner, align 8, !dbg !31
    #dbg_declare(ptr %inner, !9, !DIExpression(), !32)
  %call8 = call i64 @RefTypeExpr.__field_get_mutable(i64 %payload6), !dbg !33
  %is_mut = alloca i64, align 8, !dbg !33
  store i64 %call8, ptr %is_mut, align 8, !dbg !33
    #dbg_declare(ptr %is_mut, !10, !DIExpression(), !34)
  %call9 = call i64 @type_expr_str(i64 %call7), !dbg !35
  %inner_s = alloca i64, align 8, !dbg !35
  store i64 %call9, ptr %inner_s, align 8, !dbg !35
    #dbg_declare(ptr %inner_s, !11, !DIExpression(), !36)
  %cond10 = trunc i64 %call8 to i1, !dbg !35
  br i1 %cond10, label %then11, label %else12, !dbg !35

match.next5:                                      ; preds = %match.next
  %match.cmp17 = icmp eq i64 %tag, 1, !dbg !37
  br i1 %match.cmp17, label %match.arm16, label %match.next18, !dbg !37

then11:                                           ; preds = %match.arm3
  %call14 = call i64 @vela_str_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !38
  ret i64 %call14, !dbg !38

else12:                                           ; preds = %match.arm3
  br label %merge13, !dbg !38

merge13:                                          ; preds = %else12
  %call15 = call i64 @vela_str_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !37
  ret i64 %call15, !dbg !37

match.arm16:                                      ; preds = %match.next5
  %payload19 = ashr i64 %te1, 8, !dbg !37
  %call20 = call i64 @GenericTypeExpr.__field_get_name(i64 %payload19), !dbg !39
  %gname = alloca i64, align 8, !dbg !39
  store i64 %call20, ptr %gname, align 8, !dbg !39
    #dbg_declare(ptr %gname, !12, !DIExpression(), !40)
  %call21 = call i64 @strlen(i64 %call20), !dbg !41
  %glen = alloca i64, align 8, !dbg !41
  store i64 %call21, ptr %glen, align 8, !dbg !41
    #dbg_declare(ptr %glen, !13, !DIExpression(), !42)
  %eq22 = icmp eq i64 %call21, 0, !dbg !41
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !41
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !41
  br i1 %cond24, label %then25, label %else26, !dbg !41

match.next18:                                     ; preds = %match.next5
  br label %match.arm52, !dbg !43

then25:                                           ; preds = %match.arm16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !44

else26:                                           ; preds = %match.arm16
  br label %merge27, !dbg !44

merge27:                                          ; preds = %else26
  %call28 = call i64 @GenericTypeExpr.__field_get_type_args(i64 %payload19), !dbg !45
  %args = alloca i64, align 8, !dbg !45
  store i64 %call28, ptr %args, align 8, !dbg !45
    #dbg_declare(ptr %args, !14, !DIExpression(), !46)
  %call29 = call i64 @List.len(i64 %call28), !dbg !47
  %ac = alloca i64, align 8, !dbg !47
  store i64 %call29, ptr %ac, align 8, !dbg !47
    #dbg_declare(ptr %ac, !15, !DIExpression(), !48)
  %eq30 = icmp eq i64 %call29, 0, !dbg !47
  %eq.i6431 = zext i1 %eq30 to i64, !dbg !47
  %cond32 = trunc i64 %eq.i6431 to i1, !dbg !47
  br i1 %cond32, label %then33, label %else34, !dbg !47

then33:                                           ; preds = %merge27
  ret i64 %call20, !dbg !49

else34:                                           ; preds = %merge27
  br label %merge35, !dbg !49

merge35:                                          ; preds = %else34
  %inner36 = alloca i64, align 8, !dbg !50
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %inner36, align 8, !dbg !50, !tbaa !19
    #dbg_declare(ptr %inner36, !16, !DIExpression(), !51)
  %i = alloca i64, align 8, !dbg !52
  store i64 0, ptr %i, align 8, !dbg !52
  br label %for.cond, !dbg !52

for.cond:                                         ; preds = %for.inc, %merge35
  %i37 = load i64, ptr %i, align 8, !dbg !52
  %cmp = icmp slt i64 %i37, %call29, !dbg !52
  br i1 %cmp, label %for.body, label %for.end, !dbg !52

for.body:                                         ; preds = %for.cond
  %i38 = load i64, ptr %i, align 8, !dbg !53, !tbaa !19
  %idx = call i64 @List.__index(i64 %call28, i64 %i38), !dbg !53
  %ai = alloca i64, align 8, !dbg !53
  store i64 %idx, ptr %ai, align 8, !dbg !53
    #dbg_declare(ptr %ai, !17, !DIExpression(), !54)
  %call39 = call i64 @type_expr_str(i64 %idx), !dbg !55
  %s = alloca i64, align 8, !dbg !55
  store i64 %call39, ptr %s, align 8, !dbg !55
    #dbg_declare(ptr %s, !18, !DIExpression(), !56)
  %i40 = load i64, ptr %i, align 8, !dbg !55, !tbaa !19
  %eq41 = icmp eq i64 %i40, 0, !dbg !55
  %eq.i6442 = zext i1 %eq41 to i64, !dbg !55
  %cond43 = trunc i64 %eq.i6442 to i1, !dbg !55
  br i1 %cond43, label %then44, label %else45, !dbg !55

for.inc:                                          ; preds = %merge46
  %i.cur = load i64, ptr %i, align 8, !dbg !57
  %i.next = add i64 %i.cur, 1, !dbg !57
  store i64 %i.next, ptr %i, align 8, !dbg !57
  br label %for.cond, !dbg !57

for.end:                                          ; preds = %for.cond
  %inner49 = load i64, ptr %inner36, align 8, !dbg !43, !tbaa !19
  %call50 = call i64 @vela_str_concat3(i64 %inner49, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !43
  %call51 = call i64 @vela_str_concat3(i64 %call20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 %call50), !dbg !43
  ret i64 %call51, !dbg !43

then44:                                           ; preds = %for.body
  store i64 %call39, ptr %inner36, align 8, !dbg !58, !tbaa !19
  br label %merge46, !dbg !58

else45:                                           ; preds = %for.body
  %inner47 = load i64, ptr %inner36, align 8, !dbg !57, !tbaa !19
  %call48 = call i64 @vela_str_concat3(i64 %inner47, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 %call39), !dbg !57
  store i64 %call48, ptr %inner36, align 8, !dbg !57, !tbaa !19
  br label %merge46, !dbg !57

merge46:                                          ; preds = %else45, %then44
  %ifval = phi i64 [ %call39, %then44 ], [ %call48, %else45 ], !dbg !57
  br label %for.inc, !dbg !57

match.arm52:                                      ; preds = %match.next18
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !23
}

declare i64 @NamedTypeExpr.__field_get_name(i64)

declare i64 @RefTypeExpr.__field_get_elem(i64)

declare i64 @RefTypeExpr.__field_get_mutable(i64)

declare i64 @GenericTypeExpr.__field_get_name(i64)

declare i64 @GenericTypeExpr.__field_get_type_args(i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define internal i64 @fn_ret_str(i64 %0) !dbg !59 {
entry:
  %d = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %d, align 8, !dbg !24
  %d1 = load i64, ptr %d, align 8, !dbg !24, !tbaa !19
  %s.ptr = inttoptr i64 %d1 to ptr, !dbg !24
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !24
  %ret_type = load i64, ptr %field, align 8, !dbg !24
  %match.res = alloca i64, align 8, !dbg !24
  store i64 0, ptr %match.res, align 8, !dbg !24
  %tag = and i64 %ret_type, 255, !dbg !24
  %tag.val = call i64 @Option.Some(), !dbg !24
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !24
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !24

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !60
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !61

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %ret_type, 8, !dbg !24
  %call = call i64 @type_expr_str(i64 %payload), !dbg !62
  ret i64 %call, !dbg !62

match.next:                                       ; preds = %entry
  %tag.val3 = call i64 @Option.None(), !dbg !62
  %match.cmp4 = icmp eq i64 %tag, %tag.val3, !dbg !62
  br i1 %match.cmp4, label %match.arm2, label %match.end, !dbg !62

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !60
}

declare i64 @Option.Some()

declare i64 @Option.None()

define internal i64 @u64_to_decimal(i64 %0) !dbg !63 {
entry:
  %n = alloca i64, align 8, !dbg !61
  store i64 %0, ptr %n, align 8, !dbg !61
  %n1 = load i64, ptr %n, align 8, !dbg !64, !tbaa !19
  %call = call i64 @__vela_i64_to_string(i64 %n1), !dbg !64
  ret i64 %call, !dbg !64
}

define internal i64 @push_str(i64 %0, i64 %1) !dbg !65 {
entry:
  %out = alloca i64, align 8, !dbg !64
  store i64 %0, ptr %out, align 8, !dbg !64
  %s = alloca i64, align 8, !dbg !64
  store i64 %1, ptr %s, align 8, !dbg !64
  %out1 = load i64, ptr %out, align 8, !dbg !64, !tbaa !19
  %s2 = load i64, ptr %s, align 8, !dbg !64, !tbaa !19
  %2 = call i64 @__typed_list_push_8(i64 %out1, i64 %s2), !dbg !64
  ret i64 %2, !dbg !64
}

declare i64 @__typed_list_push_8(i64, i64)

define internal i64 @emit_fn_record(i64 %0, i64 %1, i64 %2) !dbg !66 {
entry:
  %out = alloca i64, align 8, !dbg !64
  store i64 %0, ptr %out, align 8, !dbg !64
  %fn_name = alloca i64, align 8, !dbg !64
  store i64 %1, ptr %fn_name, align 8, !dbg !64
  %d = alloca i64, align 8, !dbg !64
  store i64 %2, ptr %d, align 8, !dbg !64
  %call = call i64 @fmt_tab_str(), !dbg !73
  %tab = alloca i64, align 8, !dbg !73
  store i64 %call, ptr %tab, align 8, !dbg !73
    #dbg_declare(ptr %tab, !68, !DIExpression(), !74)
  %call1 = call i64 @fmt_newline_str(), !dbg !75
  %nl = alloca i64, align 8, !dbg !75
  store i64 %call1, ptr %nl, align 8, !dbg !75
    #dbg_declare(ptr %nl, !69, !DIExpression(), !76)
  %out2 = load i64, ptr %out, align 8, !dbg !75, !tbaa !19
  %call3 = call i64 @push_str(i64 %out2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !75
  %out4 = load i64, ptr %out, align 8, !dbg !75, !tbaa !19
  %call5 = call i64 @push_str(i64 %out4, i64 %call), !dbg !75
  %out6 = load i64, ptr %out, align 8, !dbg !75, !tbaa !19
  %fn_name7 = load i64, ptr %fn_name, align 8, !dbg !75, !tbaa !19
  %call8 = call i64 @push_str(i64 %out6, i64 %fn_name7), !dbg !75
  %out9 = load i64, ptr %out, align 8, !dbg !75, !tbaa !19
  %call10 = call i64 @push_str(i64 %out9, i64 %call), !dbg !75
  %out11 = load i64, ptr %out, align 8, !dbg !75, !tbaa !19
  %d12 = load i64, ptr %d, align 8, !dbg !75, !tbaa !19
  %call13 = call i64 @fn_ret_str(i64 %d12), !dbg !75
  %call14 = call i64 @push_str(i64 %out11, i64 %call13), !dbg !75
  %d15 = load i64, ptr %d, align 8, !dbg !77, !tbaa !19
  %s.ptr = inttoptr i64 %d15 to ptr, !dbg !77
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !77
  %params = load i64, ptr %field, align 8, !dbg !77
  %params16 = alloca i64, align 8, !dbg !77
  store i64 %params, ptr %params16, align 8, !dbg !77
    #dbg_declare(ptr %params16, !70, !DIExpression(), !78)
  %call17 = call i64 @List.len(i64 %params), !dbg !79
  %pc = alloca i64, align 8, !dbg !79
  store i64 %call17, ptr %pc, align 8, !dbg !79
    #dbg_declare(ptr %pc, !71, !DIExpression(), !80)
  %i = alloca i64, align 8, !dbg !81
  store i64 0, ptr %i, align 8, !dbg !81
  br label %for.cond, !dbg !81

for.cond:                                         ; preds = %for.inc, %entry
  %i18 = load i64, ptr %i, align 8, !dbg !81
  %cmp = icmp slt i64 %i18, %call17, !dbg !81
  br i1 %cmp, label %for.body, label %for.end, !dbg !81

for.body:                                         ; preds = %for.cond
  %out19 = load i64, ptr %out, align 8, !dbg !81, !tbaa !19
  %call20 = call i64 @push_str(i64 %out19, i64 %call), !dbg !81
  %i21 = load i64, ptr %i, align 8, !dbg !82, !tbaa !19
  %idx = call i64 @List.__index(i64 %params, i64 %i21), !dbg !82
  %call22 = call i64 @Param.__field_get_type_expr(i64 %idx), !dbg !82
  %pte = alloca i64, align 8, !dbg !82
  store i64 %call22, ptr %pte, align 8, !dbg !82
    #dbg_declare(ptr %pte, !72, !DIExpression(), !83)
  %out23 = load i64, ptr %out, align 8, !dbg !82, !tbaa !19
  %call24 = call i64 @type_expr_str(i64 %call22), !dbg !82
  %call25 = call i64 @push_str(i64 %out23, i64 %call24), !dbg !82
  br label %for.inc, !dbg !82

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !82
  %i.next = add i64 %i.cur, 1, !dbg !82
  store i64 %i.next, ptr %i, align 8, !dbg !82
  br label %for.cond, !dbg !82

for.end:                                          ; preds = %for.cond
  %out26 = load i64, ptr %out, align 8, !dbg !82, !tbaa !19
  %call27 = call i64 @push_str(i64 %out26, i64 %call1), !dbg !82
  ret i64 %call27, !dbg !82
}

declare i64 @Param.__field_get_type_expr(i64)

define internal i64 @emit_struct_record(i64 %0, i64 %1) !dbg !84 {
entry:
  %out = alloca i64, align 8, !dbg !82
  store i64 %0, ptr %out, align 8, !dbg !82
  %sd = alloca i64, align 8, !dbg !82
  store i64 %1, ptr %sd, align 8, !dbg !82
  %call = call i64 @fmt_tab_str(), !dbg !92
  %tab = alloca i64, align 8, !dbg !92
  store i64 %call, ptr %tab, align 8, !dbg !92
    #dbg_declare(ptr %tab, !86, !DIExpression(), !93)
  %call1 = call i64 @fmt_newline_str(), !dbg !94
  %nl = alloca i64, align 8, !dbg !94
  store i64 %call1, ptr %nl, align 8, !dbg !94
    #dbg_declare(ptr %nl, !87, !DIExpression(), !95)
  %out2 = load i64, ptr %out, align 8, !dbg !94, !tbaa !19
  %call3 = call i64 @push_str(i64 %out2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !94
  %out4 = load i64, ptr %out, align 8, !dbg !94, !tbaa !19
  %call5 = call i64 @push_str(i64 %out4, i64 %call), !dbg !94
  %out6 = load i64, ptr %out, align 8, !dbg !94, !tbaa !19
  %sd7 = load i64, ptr %sd, align 8, !dbg !94, !tbaa !19
  %s.ptr = inttoptr i64 %sd7 to ptr, !dbg !94
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !94
  %name = load i64, ptr %field, align 8, !dbg !94
  %call8 = call i64 @push_str(i64 %out6, i64 %name), !dbg !94
  %sd9 = load i64, ptr %sd, align 8, !dbg !96, !tbaa !19
  %s.ptr10 = inttoptr i64 %sd9 to ptr, !dbg !96
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 4, !dbg !96
  %fields = load i64, ptr %field11, align 8, !dbg !96
  %fields12 = alloca i64, align 8, !dbg !96
  store i64 %fields, ptr %fields12, align 8, !dbg !96
    #dbg_declare(ptr %fields12, !88, !DIExpression(), !97)
  %call13 = call i64 @List.len(i64 %fields), !dbg !98
  %fc = alloca i64, align 8, !dbg !98
  store i64 %call13, ptr %fc, align 8, !dbg !98
    #dbg_declare(ptr %fc, !89, !DIExpression(), !99)
  %i = alloca i64, align 8, !dbg !100
  store i64 0, ptr %i, align 8, !dbg !100
  br label %for.cond, !dbg !100

for.cond:                                         ; preds = %for.inc, %entry
  %i14 = load i64, ptr %i, align 8, !dbg !100
  %cmp = icmp slt i64 %i14, %call13, !dbg !100
  br i1 %cmp, label %for.body, label %for.end, !dbg !100

for.body:                                         ; preds = %for.cond
  %out15 = load i64, ptr %out, align 8, !dbg !100, !tbaa !19
  %call16 = call i64 @push_str(i64 %out15, i64 %call), !dbg !100
  %i17 = load i64, ptr %i, align 8, !dbg !101, !tbaa !19
  %idx = call i64 @List.__index(i64 %fields, i64 %i17), !dbg !101
  %call18 = call i64 @FieldDecl.__field_get_name(i64 %idx), !dbg !101
  %fname = alloca i64, align 8, !dbg !101
  store i64 %call18, ptr %fname, align 8, !dbg !101
    #dbg_declare(ptr %fname, !90, !DIExpression(), !102)
  %i19 = load i64, ptr %i, align 8, !dbg !103, !tbaa !19
  %idx20 = call i64 @List.__index(i64 %fields, i64 %i19), !dbg !103
  %call21 = call i64 @FieldDecl.__field_get_type_expr(i64 %idx20), !dbg !103
  %fte = alloca i64, align 8, !dbg !103
  store i64 %call21, ptr %fte, align 8, !dbg !103
    #dbg_declare(ptr %fte, !91, !DIExpression(), !104)
  %out22 = load i64, ptr %out, align 8, !dbg !103, !tbaa !19
  %call23 = call i64 @push_str(i64 %out22, i64 %call18), !dbg !103
  %out24 = load i64, ptr %out, align 8, !dbg !103, !tbaa !19
  %call25 = call i64 @push_str(i64 %out24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !103
  %out26 = load i64, ptr %out, align 8, !dbg !103, !tbaa !19
  %call27 = call i64 @type_expr_str(i64 %call21), !dbg !103
  %call28 = call i64 @push_str(i64 %out26, i64 %call27), !dbg !103
  br label %for.inc, !dbg !103

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !103
  %i.next = add i64 %i.cur, 1, !dbg !103
  store i64 %i.next, ptr %i, align 8, !dbg !103
  br label %for.cond, !dbg !103

for.end:                                          ; preds = %for.cond
  %out29 = load i64, ptr %out, align 8, !dbg !103, !tbaa !19
  %call30 = call i64 @push_str(i64 %out29, i64 %call1), !dbg !103
  ret i64 %call30, !dbg !103
}

declare i64 @FieldDecl.__field_get_name(i64)

declare i64 @FieldDecl.__field_get_type_expr(i64)

define internal i64 @emit_enum_record(i64 %0, i64 %1) !dbg !105 {
entry:
  %out = alloca i64, align 8, !dbg !103
  store i64 %0, ptr %out, align 8, !dbg !103
  %ed = alloca i64, align 8, !dbg !103
  store i64 %1, ptr %ed, align 8, !dbg !103
  %call = call i64 @fmt_tab_str(), !dbg !114
  %tab = alloca i64, align 8, !dbg !114
  store i64 %call, ptr %tab, align 8, !dbg !114
    #dbg_declare(ptr %tab, !107, !DIExpression(), !115)
  %call1 = call i64 @fmt_newline_str(), !dbg !116
  %nl = alloca i64, align 8, !dbg !116
  store i64 %call1, ptr %nl, align 8, !dbg !116
    #dbg_declare(ptr %nl, !108, !DIExpression(), !117)
  %out2 = load i64, ptr %out, align 8, !dbg !116, !tbaa !19
  %call3 = call i64 @push_str(i64 %out2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !116
  %out4 = load i64, ptr %out, align 8, !dbg !116, !tbaa !19
  %call5 = call i64 @push_str(i64 %out4, i64 %call), !dbg !116
  %out6 = load i64, ptr %out, align 8, !dbg !116, !tbaa !19
  %ed7 = load i64, ptr %ed, align 8, !dbg !116, !tbaa !19
  %s.ptr = inttoptr i64 %ed7 to ptr, !dbg !116
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !116
  %name = load i64, ptr %field, align 8, !dbg !116
  %call8 = call i64 @push_str(i64 %out6, i64 %name), !dbg !116
  %ed9 = load i64, ptr %ed, align 8, !dbg !118, !tbaa !19
  %s.ptr10 = inttoptr i64 %ed9 to ptr, !dbg !118
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 4, !dbg !118
  %variants = load i64, ptr %field11, align 8, !dbg !118
  %variants12 = alloca i64, align 8, !dbg !118
  store i64 %variants, ptr %variants12, align 8, !dbg !118
    #dbg_declare(ptr %variants12, !109, !DIExpression(), !119)
  %call13 = call i64 @List.len(i64 %variants), !dbg !120
  %vc = alloca i64, align 8, !dbg !120
  store i64 %call13, ptr %vc, align 8, !dbg !120
    #dbg_declare(ptr %vc, !110, !DIExpression(), !121)
  %i = alloca i64, align 8, !dbg !122
  store i64 0, ptr %i, align 8, !dbg !122
  br label %for.cond, !dbg !122

for.cond:                                         ; preds = %for.inc, %entry
  %i14 = load i64, ptr %i, align 8, !dbg !122
  %cmp = icmp slt i64 %i14, %call13, !dbg !122
  br i1 %cmp, label %for.body, label %for.end, !dbg !122

for.body:                                         ; preds = %for.cond
  %out15 = load i64, ptr %out, align 8, !dbg !122, !tbaa !19
  %call16 = call i64 @push_str(i64 %out15, i64 %call), !dbg !122
  %i17 = load i64, ptr %i, align 8, !dbg !123, !tbaa !19
  %idx = call i64 @List.__index(i64 %variants, i64 %i17), !dbg !123
  %call18 = call i64 @VariantDecl.__field_get_name(i64 %idx), !dbg !123
  %vname = alloca i64, align 8, !dbg !123
  store i64 %call18, ptr %vname, align 8, !dbg !123
    #dbg_declare(ptr %vname, !111, !DIExpression(), !124)
  %out19 = load i64, ptr %out, align 8, !dbg !123, !tbaa !19
  %call20 = call i64 @push_str(i64 %out19, i64 %call18), !dbg !123
  %out21 = load i64, ptr %out, align 8, !dbg !123, !tbaa !19
  %call22 = call i64 @push_str(i64 %out21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !123
  %out23 = load i64, ptr %out, align 8, !dbg !123, !tbaa !19
  %i24 = load i64, ptr %i, align 8, !dbg !123, !tbaa !19
  %call25 = call i64 @u64_to_decimal(i64 %i24), !dbg !123
  %call26 = call i64 @push_str(i64 %out23, i64 %call25), !dbg !123
  %i27 = load i64, ptr %i, align 8, !dbg !125, !tbaa !19
  %idx28 = call i64 @List.__index(i64 %variants, i64 %i27), !dbg !125
  %call29 = call i64 @VariantDecl.__field_get_types(i64 %idx28), !dbg !125
  %types = alloca i64, align 8, !dbg !125
  store i64 %call29, ptr %types, align 8, !dbg !125
    #dbg_declare(ptr %types, !112, !DIExpression(), !126)
  %call30 = call i64 @List.len(i64 %call29), !dbg !125
  %gt = icmp sgt i64 %call30, 0, !dbg !125
  %gt.i64 = zext i1 %gt to i64, !dbg !125
  %cond = trunc i64 %gt.i64 to i1, !dbg !125
  br i1 %cond, label %then, label %else, !dbg !125

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !127
  %i.next = add i64 %i.cur, 1, !dbg !127
  store i64 %i.next, ptr %i, align 8, !dbg !127
  br label %for.cond, !dbg !127

for.end:                                          ; preds = %for.cond
  %out45 = load i64, ptr %out, align 8, !dbg !127, !tbaa !19
  %call46 = call i64 @push_str(i64 %out45, i64 %call1), !dbg !127
  ret i64 %call46, !dbg !127

then:                                             ; preds = %for.body
  %idx31 = call i64 @List.__index(i64 %call29, i64 0), !dbg !127
  %call32 = call i64 @type_expr_str(i64 %idx31), !dbg !127
  %tname = alloca i64, align 8, !dbg !127
  store i64 %call32, ptr %tname, align 8, !dbg !127
    #dbg_declare(ptr %tname, !113, !DIExpression(), !128)
  %call33 = call i64 @strlen(i64 %call32), !dbg !127
  %gt34 = icmp sgt i64 %call33, 0, !dbg !127
  %gt.i6435 = zext i1 %gt34 to i64, !dbg !127
  %cond36 = trunc i64 %gt.i6435 to i1, !dbg !127
  br i1 %cond36, label %then37, label %else38, !dbg !127

else:                                             ; preds = %for.body
  br label %merge, !dbg !127

merge:                                            ; preds = %else, %merge39
  %ifval44 = phi i64 [ %ifval, %merge39 ], [ 0, %else ], !dbg !127
  br label %for.inc, !dbg !127

then37:                                           ; preds = %then
  %out40 = load i64, ptr %out, align 8, !dbg !127, !tbaa !19
  %call41 = call i64 @push_str(i64 %out40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !127
  %out42 = load i64, ptr %out, align 8, !dbg !127, !tbaa !19
  %call43 = call i64 @push_str(i64 %out42, i64 %call32), !dbg !127
  br label %merge39, !dbg !127

else38:                                           ; preds = %then
  br label %merge39, !dbg !127

merge39:                                          ; preds = %else38, %then37
  %ifval = phi i64 [ %call43, %then37 ], [ 0, %else38 ], !dbg !127
  br label %merge, !dbg !127
}

declare i64 @VariantDecl.__field_get_name(i64)

declare i64 @VariantDecl.__field_get_types(i64)

define internal i64 @build_pieces(i64 %0, i64 %1) !dbg !129 {
entry:
  %decls = alloca i64, align 8, !dbg !127
  store i64 %0, ptr %decls, align 8, !dbg !127
  %is_bare_metal = alloca i64, align 8, !dbg !127
  store i64 %1, ptr %is_bare_metal, align 8, !dbg !127
  %out = alloca i64, align 8, !dbg !147
  %call = call i64 @List.new(), !dbg !147
  store i64 %call, ptr %out, align 8, !dbg !147, !tbaa !19
    #dbg_declare(ptr %out, !131, !DIExpression(), !148)
  %call1 = call i64 @fmt_tab_str(), !dbg !149
  %tab = alloca i64, align 8, !dbg !149
  store i64 %call1, ptr %tab, align 8, !dbg !149
    #dbg_declare(ptr %tab, !132, !DIExpression(), !150)
  %call2 = call i64 @fmt_newline_str(), !dbg !151
  %nl = alloca i64, align 8, !dbg !151
  store i64 %call2, ptr %nl, align 8, !dbg !151
    #dbg_declare(ptr %nl, !133, !DIExpression(), !152)
  %out3 = load i64, ptr %out, align 8, !dbg !151, !tbaa !19
  %ref = load ptr, ptr %out, align 8, !dbg !151, !tbaa !153
  %call4 = call i64 @push_str(ptr %ref, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !151
  %out5 = load i64, ptr %out, align 8, !dbg !151, !tbaa !19
  %ref6 = load ptr, ptr %out, align 8, !dbg !151, !tbaa !153
  %call7 = call i64 @push_str(ptr %ref6, i64 %call2), !dbg !151
  %decls8 = load i64, ptr %decls, align 8, !dbg !155, !tbaa !19
  %call9 = call i64 @List.len(i64 %decls8), !dbg !155
  %n = alloca i64, align 8, !dbg !155
  store i64 %call9, ptr %n, align 8, !dbg !155
    #dbg_declare(ptr %n, !134, !DIExpression(), !156)
  %di = alloca i64, align 8, !dbg !157
  store i64 0, ptr %di, align 8, !dbg !157
  br label %for.cond, !dbg !157

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %di, align 8, !dbg !157
  %cmp = icmp slt i64 %i, %call9, !dbg !157
  br i1 %cmp, label %for.body, label %for.end, !dbg !157

for.body:                                         ; preds = %for.cond
  %decls10 = load i64, ptr %decls, align 8, !dbg !158, !tbaa !19
  %di11 = load i64, ptr %di, align 8, !dbg !158, !tbaa !19
  %tget = call i64 @__typed_list_get_8(i64 %decls10, i64 %di11), !dbg !158
  %decl = alloca i64, align 8, !dbg !158
  store i64 %tget, ptr %decl, align 8, !dbg !158
    #dbg_declare(ptr %decl, !135, !DIExpression(), !159)
  %match.res = alloca i64, align 8, !dbg !158
  store i64 0, ptr %match.res, align 8, !dbg !158
  %tag = and i64 %tget, 255, !dbg !158
  %match.cmp = icmp eq i64 %tag, 0, !dbg !158
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !158

for.inc:                                          ; preds = %match.end
  %i.cur93 = load i64, ptr %di, align 8, !dbg !160
  %i.next94 = add i64 %i.cur93, 1, !dbg !160
  store i64 %i.next94, ptr %di, align 8, !dbg !160
  br label %for.cond, !dbg !160

for.end:                                          ; preds = %for.cond
  %out95 = load i64, ptr %out, align 8, !dbg !161, !tbaa !19
  ret i64 %out95, !dbg !161

match.end:                                        ; preds = %match.arm92, %for.end77, %match.arm58, %for.end46, %merge
  %match.val = load i64, ptr %match.res, align 8, !dbg !160
  br label %for.inc, !dbg !160

match.arm:                                        ; preds = %for.body
  %payload = ashr i64 %tget, 8, !dbg !158
  %fn_name = alloca i64, align 8, !dbg !162
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !162
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !162
  %name = load i64, ptr %field, align 8, !dbg !162
  store i64 %name, ptr %fn_name, align 8, !dbg !162, !tbaa !19
    #dbg_declare(ptr %fn_name, !136, !DIExpression(), !163)
  %fn_name12 = load i64, ptr %fn_name, align 8, !dbg !162, !tbaa !19
  %streq = call i64 @str_eq(i64 %fn_name12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !162
  %and.l = trunc i64 %streq to i1, !dbg !162
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !162

match.next:                                       ; preds = %for.body
  %match.cmp26 = icmp eq i64 %tag, 1, !dbg !164
  br i1 %match.cmp26, label %match.arm25, label %match.next27, !dbg !164

and.rhs:                                          ; preds = %match.arm
  %is_bare_metal13 = load i64, ptr %is_bare_metal, align 8, !dbg !162, !tbaa !19
  %not.cmp = icmp eq i64 %is_bare_metal13, 0, !dbg !162
  %not = zext i1 %not.cmp to i64, !dbg !162
  %and.r = trunc i64 %not to i1, !dbg !162
  br label %and.merge, !dbg !162

and.merge:                                        ; preds = %and.rhs, %match.arm
  %and = phi i64 [ 0, %match.arm ], [ %not, %and.rhs ], !dbg !162
  %and.l14 = trunc i64 %and to i1, !dbg !162
  br i1 %and.l14, label %and.rhs15, label %and.merge16, !dbg !162

and.rhs15:                                        ; preds = %and.merge
  %s.ptr17 = inttoptr i64 %payload to ptr, !dbg !162
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 7, !dbg !162
  %has_body = load i64, ptr %field18, align 8, !dbg !162
  %and.r19 = trunc i64 %has_body to i1, !dbg !162
  br label %and.merge16, !dbg !162

and.merge16:                                      ; preds = %and.rhs15, %and.merge
  %and20 = phi i64 [ 0, %and.merge ], [ %has_body, %and.rhs15 ], !dbg !162
  %cond = trunc i64 %and20 to i1, !dbg !162
  br i1 %cond, label %then, label %else, !dbg !162

then:                                             ; preds = %and.merge16
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %fn_name, align 8, !dbg !164, !tbaa !19
  br label %merge, !dbg !164

else:                                             ; preds = %and.merge16
  br label %merge, !dbg !164

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), %then ], [ 0, %else ], !dbg !164
  %out21 = load i64, ptr %out, align 8, !dbg !164, !tbaa !19
  %ref22 = load ptr, ptr %out, align 8, !dbg !164, !tbaa !153
  %fn_name23 = load i64, ptr %fn_name, align 8, !dbg !164, !tbaa !19
  %call24 = call i64 @emit_fn_record(ptr %ref22, i64 %fn_name23, i64 %payload), !dbg !164
  store i64 %call24, ptr %match.res, align 8, !dbg !164
  br label %match.end, !dbg !164

match.arm25:                                      ; preds = %match.next
  %payload28 = ashr i64 %tget, 8, !dbg !164
  %s.ptr29 = inttoptr i64 %payload28 to ptr, !dbg !164
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 4, !dbg !164
  %fields = load i64, ptr %field30, align 8, !dbg !164
  %call31 = call i64 @List.len(i64 %fields), !dbg !164
  %gt = icmp sgt i64 %call31, 0, !dbg !164
  %gt.i64 = zext i1 %gt to i64, !dbg !164
  %cond32 = trunc i64 %gt.i64 to i1, !dbg !164
  br i1 %cond32, label %then33, label %else34, !dbg !164

match.next27:                                     ; preds = %match.next
  %match.cmp59 = icmp eq i64 %tag, 2, !dbg !165
  br i1 %match.cmp59, label %match.arm58, label %match.next60, !dbg !165

then33:                                           ; preds = %match.arm25
  %out36 = load i64, ptr %out, align 8, !dbg !164, !tbaa !19
  %ref37 = load ptr, ptr %out, align 8, !dbg !164, !tbaa !153
  %call38 = call i64 @emit_struct_record(ptr %ref37, i64 %payload28), !dbg !164
  br label %merge35, !dbg !164

else34:                                           ; preds = %match.arm25
  br label %merge35, !dbg !164

merge35:                                          ; preds = %else34, %then33
  %ifval39 = phi i64 [ %call38, %then33 ], [ 0, %else34 ], !dbg !164
  %s.ptr40 = inttoptr i64 %payload28 to ptr, !dbg !166
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 5, !dbg !166
  %methods = load i64, ptr %field41, align 8, !dbg !166
  %smethods = alloca i64, align 8, !dbg !166
  store i64 %methods, ptr %smethods, align 8, !dbg !166
    #dbg_declare(ptr %smethods, !137, !DIExpression(), !167)
  %call42 = call i64 @List.len(i64 %methods), !dbg !168
  %smc = alloca i64, align 8, !dbg !168
  store i64 %call42, ptr %smc, align 8, !dbg !168
    #dbg_declare(ptr %smc, !138, !DIExpression(), !169)
  %smi = alloca i64, align 8, !dbg !170
  store i64 0, ptr %smi, align 8, !dbg !170
  br label %for.cond43, !dbg !170

for.cond43:                                       ; preds = %for.inc45, %merge35
  %i47 = load i64, ptr %smi, align 8, !dbg !170
  %cmp48 = icmp slt i64 %i47, %call42, !dbg !170
  br i1 %cmp48, label %for.body44, label %for.end46, !dbg !170

for.body44:                                       ; preds = %for.cond43
  %smi49 = load i64, ptr %smi, align 8, !dbg !171, !tbaa !19
  %idx = call i64 @List.__index(i64 %methods, i64 %smi49), !dbg !171
  %sm = alloca i64, align 8, !dbg !171
  store i64 %idx, ptr %sm, align 8, !dbg !171
    #dbg_declare(ptr %sm, !139, !DIExpression(), !172)
  %call50 = call i64 @FnDecl.__field_get_name(i64 %idx), !dbg !173
  %sm_name = alloca i64, align 8, !dbg !173
  store i64 %call50, ptr %sm_name, align 8, !dbg !173
    #dbg_declare(ptr %sm_name, !140, !DIExpression(), !174)
  %s.ptr51 = inttoptr i64 %payload28 to ptr, !dbg !165
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 2, !dbg !165
  %name53 = load i64, ptr %field52, align 8, !dbg !165
  %call54 = call i64 @vela_str_concat3(i64 %name53, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), i64 %call50), !dbg !165
  %composite = alloca i64, align 8, !dbg !165
  store i64 %call54, ptr %composite, align 8, !dbg !165
    #dbg_declare(ptr %composite, !141, !DIExpression(), !175)
  %out55 = load i64, ptr %out, align 8, !dbg !165, !tbaa !19
  %ref56 = load ptr, ptr %out, align 8, !dbg !165, !tbaa !153
  %call57 = call i64 @emit_fn_record(ptr %ref56, i64 %call54, i64 %idx), !dbg !165
  br label %for.inc45, !dbg !165

for.inc45:                                        ; preds = %for.body44
  %i.cur = load i64, ptr %smi, align 8, !dbg !165
  %i.next = add i64 %i.cur, 1, !dbg !165
  store i64 %i.next, ptr %smi, align 8, !dbg !165
  br label %for.cond43, !dbg !165

for.end46:                                        ; preds = %for.cond43
  br label %match.end, !dbg !165

match.arm58:                                      ; preds = %match.next27
  %payload61 = ashr i64 %tget, 8, !dbg !165
  %out62 = load i64, ptr %out, align 8, !dbg !165, !tbaa !19
  %ref63 = load ptr, ptr %out, align 8, !dbg !165, !tbaa !153
  %call64 = call i64 @emit_enum_record(ptr %ref63, i64 %payload61), !dbg !165
  store i64 %call64, ptr %match.res, align 8, !dbg !165
  br label %match.end, !dbg !165

match.next60:                                     ; preds = %match.next27
  %match.cmp66 = icmp eq i64 %tag, 6, !dbg !165
  br i1 %match.cmp66, label %match.arm65, label %match.next67, !dbg !165

match.arm65:                                      ; preds = %match.next60
  %payload68 = ashr i64 %tget, 8, !dbg !165
  %s.ptr69 = inttoptr i64 %payload68 to ptr, !dbg !176
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 5, !dbg !176
  %methods71 = load i64, ptr %field70, align 8, !dbg !176
  %methods72 = alloca i64, align 8, !dbg !176
  store i64 %methods71, ptr %methods72, align 8, !dbg !176
    #dbg_declare(ptr %methods72, !142, !DIExpression(), !177)
  %call73 = call i64 @List.len(i64 %methods71), !dbg !178
  %mc = alloca i64, align 8, !dbg !178
  store i64 %call73, ptr %mc, align 8, !dbg !178
    #dbg_declare(ptr %mc, !143, !DIExpression(), !179)
  %mi = alloca i64, align 8, !dbg !180
  store i64 0, ptr %mi, align 8, !dbg !180
  br label %for.cond74, !dbg !180

match.next67:                                     ; preds = %match.next60
  br label %match.arm92, !dbg !160

for.cond74:                                       ; preds = %for.inc76, %match.arm65
  %i78 = load i64, ptr %mi, align 8, !dbg !180
  %cmp79 = icmp slt i64 %i78, %call73, !dbg !180
  br i1 %cmp79, label %for.body75, label %for.end77, !dbg !180

for.body75:                                       ; preds = %for.cond74
  %mi80 = load i64, ptr %mi, align 8, !dbg !181, !tbaa !19
  %idx81 = call i64 @List.__index(i64 %methods71, i64 %mi80), !dbg !181
  %m = alloca i64, align 8, !dbg !181
  store i64 %idx81, ptr %m, align 8, !dbg !181
    #dbg_declare(ptr %m, !144, !DIExpression(), !182)
  %call82 = call i64 @FnDecl.__field_get_name(i64 %idx81), !dbg !183
  %m_name = alloca i64, align 8, !dbg !183
  store i64 %call82, ptr %m_name, align 8, !dbg !183
    #dbg_declare(ptr %m_name, !145, !DIExpression(), !184)
  %s.ptr83 = inttoptr i64 %payload68 to ptr, !dbg !160
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr83, i32 0, i32 2, !dbg !160
  %type_name = load i64, ptr %field84, align 8, !dbg !160
  %call85 = call i64 @vela_str_concat3(i64 %type_name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), i64 %call82), !dbg !160
  %composite86 = alloca i64, align 8, !dbg !160
  store i64 %call85, ptr %composite86, align 8, !dbg !160
    #dbg_declare(ptr %composite86, !146, !DIExpression(), !185)
  %out87 = load i64, ptr %out, align 8, !dbg !160, !tbaa !19
  %ref88 = load ptr, ptr %out, align 8, !dbg !160, !tbaa !153
  %call89 = call i64 @emit_fn_record(ptr %ref88, i64 %call85, i64 %idx81), !dbg !160
  br label %for.inc76, !dbg !160

for.inc76:                                        ; preds = %for.body75
  %i.cur90 = load i64, ptr %mi, align 8, !dbg !160
  %i.next91 = add i64 %i.cur90, 1, !dbg !160
  store i64 %i.next91, ptr %mi, align 8, !dbg !160
  br label %for.cond74, !dbg !160

for.end77:                                        ; preds = %for.cond74
  br label %match.end, !dbg !160

match.arm92:                                      ; preds = %match.next67
  br label %match.end, !dbg !160
}

declare i64 @List.new()

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @str_eq(i64, i64)

declare i64 @FnDecl.__field_get_name(i64)

define internal i64 @write_pieces(i64 %0, i64 %1) !dbg !186 {
entry:
  %out_path = alloca i64, align 8, !dbg !161
  store i64 %0, ptr %out_path, align 8, !dbg !161
  %pieces = alloca i64, align 8, !dbg !161
  store i64 %1, ptr %pieces, align 8, !dbg !161
  %out_path1 = load i64, ptr %out_path, align 8, !dbg !194, !tbaa !19
  %call = call i64 @mod_create_file(i64 %out_path1), !dbg !194
  %fd = alloca i64, align 8, !dbg !194
  store i64 %call, ptr %fd, align 8, !dbg !194
    #dbg_declare(ptr %fd, !188, !DIExpression(), !195)
  %lt = icmp slt i64 %call, 0, !dbg !194
  %lt.i64 = zext i1 %lt to i64, !dbg !194
  %cond = trunc i64 %lt.i64 to i1, !dbg !194
  br i1 %cond, label %then, label %else, !dbg !194

then:                                             ; preds = %entry
  ret i64 0, !dbg !196

else:                                             ; preds = %entry
  br label %merge, !dbg !196

merge:                                            ; preds = %else
  %pieces2 = load i64, ptr %pieces, align 8, !dbg !197, !tbaa !19
  %call3 = call i64 @List.len(i64 %pieces2), !dbg !197
  %n = alloca i64, align 8, !dbg !197
  store i64 %call3, ptr %n, align 8, !dbg !197
    #dbg_declare(ptr %n, !189, !DIExpression(), !198)
  %i = alloca i64, align 8, !dbg !199
  store i64 0, ptr %i, align 8, !dbg !199
  br label %for.cond, !dbg !199

for.cond:                                         ; preds = %for.inc, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !199
  %cmp = icmp slt i64 %i4, %call3, !dbg !199
  br i1 %cmp, label %for.body, label %for.end, !dbg !199

for.body:                                         ; preds = %for.cond
  %pieces5 = load i64, ptr %pieces, align 8, !dbg !200, !tbaa !19
  %i6 = load i64, ptr %i, align 8, !dbg !200, !tbaa !19
  %tget = call i64 @__typed_list_get_8(i64 %pieces5, i64 %i6), !dbg !200
  %piece = alloca i64, align 8, !dbg !200
  store i64 %tget, ptr %piece, align 8, !dbg !200
    #dbg_declare(ptr %piece, !190, !DIExpression(), !201)
  %call7 = call i64 @__libc_strlen(i64 %tget), !dbg !202
  %plen = alloca i64, align 8, !dbg !202
  store i64 %call7, ptr %plen, align 8, !dbg !202
    #dbg_declare(ptr %plen, !191, !DIExpression(), !203)
  %eq = icmp eq i64 %call7, 0, !dbg !202
  %eq.i64 = zext i1 %eq to i64, !dbg !202
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !202
  br i1 %cond8, label %then9, label %else10, !dbg !202

for.inc:                                          ; preds = %while.end
  %i.cur = load i64, ptr %i, align 8, !dbg !204
  %i.next = add i64 %i.cur, 1, !dbg !204
  store i64 %i.next, ptr %i, align 8, !dbg !204
  br label %for.cond, !dbg !204

for.end:                                          ; preds = %for.cond
  %call25 = call i64 @__libc_close(i64 %call), !dbg !204
  ret i64 1, !dbg !205

then9:                                            ; preds = %for.body
  br label %merge11, !dbg !206

else10:                                           ; preds = %for.body
  br label %merge11, !dbg !206

merge11:                                          ; preds = %else10, %then9
  %ifval = phi i64 [ 0, %then9 ], [ 0, %else10 ], !dbg !206
  %total = alloca i64, align 8, !dbg !207
  store i64 0, ptr %total, align 8, !dbg !207, !tbaa !19
    #dbg_declare(ptr %total, !192, !DIExpression(), !208)
  br label %while.cond, !dbg !209

while.cond:                                       ; preds = %merge22, %merge11
  %total12 = load i64, ptr %total, align 8, !dbg !209, !tbaa !19
  %lt13 = icmp slt i64 %total12, %call7, !dbg !209
  %lt.i6414 = zext i1 %lt13 to i64, !dbg !209
  %cond15 = trunc i64 %lt.i6414 to i1, !dbg !209
  br i1 %cond15, label %while.body, label %while.end, !dbg !209

while.body:                                       ; preds = %while.cond
  %total16 = load i64, ptr %total, align 8, !dbg !210, !tbaa !19
  %concat = call i64 @__vela_string_concat(i64 %tget, i64 %total16), !dbg !210
  %total17 = load i64, ptr %total, align 8, !dbg !210, !tbaa !19
  %sub = sub i64 %call7, %total17, !dbg !210
  %call18 = call i64 @__libc_write(i64 %call, i64 %concat, i64 %sub), !dbg !210
  %written = alloca i64, align 8, !dbg !210
  store i64 %call18, ptr %written, align 8, !dbg !210
    #dbg_declare(ptr %written, !193, !DIExpression(), !211)
  %le = icmp sle i64 %call18, 0, !dbg !210
  %le.i64 = zext i1 %le to i64, !dbg !210
  %cond19 = trunc i64 %le.i64 to i1, !dbg !210
  br i1 %cond19, label %then20, label %else21, !dbg !210

while.end:                                        ; preds = %while.cond
  br label %for.inc, !dbg !204

then20:                                           ; preds = %while.body
  %call23 = call i64 @__libc_close(i64 %call), !dbg !210
  ret i64 0, !dbg !212

else21:                                           ; preds = %while.body
  br label %merge22, !dbg !212

merge22:                                          ; preds = %else21
  %total24 = load i64, ptr %total, align 8, !dbg !204, !tbaa !19
  %add = add i64 %total24, %call18, !dbg !204
  store i64 %add, ptr %total, align 8, !dbg !204, !tbaa !19
  br label %while.cond, !dbg !204
}

declare i64 @__vela_string_concat(i64, i64)

define i64 @emit_vlmeta(i64 %0, i64 %1, i64 %2) !dbg !213 {
entry:
  %decls = alloca i64, align 8, !dbg !205
  store i64 %0, ptr %decls, align 8, !dbg !205
  %out_path = alloca i64, align 8, !dbg !205
  store i64 %1, ptr %out_path, align 8, !dbg !205
  %is_bare_metal = alloca i64, align 8, !dbg !205
  store i64 %2, ptr %is_bare_metal, align 8, !dbg !205
  %decls1 = load i64, ptr %decls, align 8, !dbg !217, !tbaa !19
  %is_bare_metal2 = load i64, ptr %is_bare_metal, align 8, !dbg !217, !tbaa !19
  %call = call i64 @build_pieces(i64 %decls1, i64 %is_bare_metal2), !dbg !217
  %pieces = alloca i64, align 8, !dbg !217
  store i64 %call, ptr %pieces, align 8, !dbg !217
    #dbg_declare(ptr %pieces, !215, !DIExpression(), !218)
  %out_path3 = load i64, ptr %out_path, align 8, !dbg !219, !tbaa !19
  %call4 = call i64 @write_pieces(i64 %out_path3, i64 %call), !dbg !219
  %ok = alloca i64, align 8, !dbg !219
  store i64 %call4, ptr %ok, align 8, !dbg !219
    #dbg_declare(ptr %ok, !216, !DIExpression(), !220)
  %not.cmp = icmp eq i64 %call4, 0, !dbg !219
  %not = zext i1 %not.cmp to i64, !dbg !219
  %cond = trunc i64 %not to i1, !dbg !219
  br i1 %cond, label %then, label %else, !dbg !219

then:                                             ; preds = %entry
  %call5 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !219
  %out_path6 = load i64, ptr %out_path, align 8, !dbg !219, !tbaa !19
  %call7 = call i64 @eprintln(i64 %out_path6), !dbg !219
  br label %merge, !dbg !219

else:                                             ; preds = %entry
  br label %merge, !dbg !219

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call7, %then ], [ 0, %else ], !dbg !219
  ret i64 %call4, !dbg !221
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/meta/emit.vl", directory: ".")
!2 = distinct !DISubprogram(name: "type_expr_str", linkageName: "type_expr_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18}
!6 = !DILocalVariable(name: "nm", scope: !2, file: !1, line: 64, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "nlen", scope: !2, file: !1, line: 65, type: !7)
!9 = !DILocalVariable(name: "inner", scope: !2, file: !1, line: 70, type: !7)
!10 = !DILocalVariable(name: "is_mut", scope: !2, file: !1, line: 71, type: !7)
!11 = !DILocalVariable(name: "inner_s", scope: !2, file: !1, line: 72, type: !7)
!12 = !DILocalVariable(name: "gname", scope: !2, file: !1, line: 79, type: !7)
!13 = !DILocalVariable(name: "glen", scope: !2, file: !1, line: 80, type: !7)
!14 = !DILocalVariable(name: "args", scope: !2, file: !1, line: 82, type: !7)
!15 = !DILocalVariable(name: "ac", scope: !2, file: !1, line: 83, type: !7)
!16 = !DILocalVariable(name: "inner", scope: !2, file: !1, line: 88, type: !7)
!17 = !DILocalVariable(name: "ai", scope: !2, file: !1, line: 90, type: !7)
!18 = !DILocalVariable(name: "s", scope: !2, file: !1, line: 91, type: !7)
!19 = !{!20, !20, i64 0}
!20 = !{!"vela_i64", !21, i64 0}
!21 = !{!"omnipotent_char", !22, i64 0}
!22 = !{!"Vela TBAA"}
!23 = !DILocation(line: 100, column: 16, scope: !2)
!24 = !DILocation(line: 102, column: 5, scope: !2)
!25 = !DILocation(line: 64, column: 13, scope: !2)
!26 = !DILocation(line: 64, scope: !2)
!27 = !DILocation(line: 65, column: 13, scope: !2)
!28 = !DILocation(line: 65, scope: !2)
!29 = !DILocation(line: 67, column: 13, scope: !2)
!30 = !DILocation(line: 66, column: 28, scope: !2)
!31 = !DILocation(line: 70, column: 13, scope: !2)
!32 = !DILocation(line: 70, scope: !2)
!33 = !DILocation(line: 71, column: 13, scope: !2)
!34 = !DILocation(line: 71, scope: !2)
!35 = !DILocation(line: 72, column: 13, scope: !2)
!36 = !DILocation(line: 72, scope: !2)
!37 = !DILocation(line: 76, column: 13, scope: !2)
!38 = !DILocation(line: 74, column: 17, scope: !2)
!39 = !DILocation(line: 79, column: 13, scope: !2)
!40 = !DILocation(line: 79, scope: !2)
!41 = !DILocation(line: 80, column: 13, scope: !2)
!42 = !DILocation(line: 80, scope: !2)
!43 = !DILocation(line: 98, column: 13, scope: !2)
!44 = !DILocation(line: 81, column: 28, scope: !2)
!45 = !DILocation(line: 82, column: 13, scope: !2)
!46 = !DILocation(line: 82, scope: !2)
!47 = !DILocation(line: 83, column: 13, scope: !2)
!48 = !DILocation(line: 83, scope: !2)
!49 = !DILocation(line: 85, column: 17, scope: !2)
!50 = !DILocation(line: 88, column: 13, scope: !2)
!51 = !DILocation(line: 88, scope: !2)
!52 = !DILocation(line: 89, column: 13, scope: !2)
!53 = !DILocation(line: 90, column: 17, scope: !2)
!54 = !DILocation(line: 90, scope: !2)
!55 = !DILocation(line: 91, column: 17, scope: !2)
!56 = !DILocation(line: 91, scope: !2)
!57 = !DILocation(line: 95, column: 27, scope: !2)
!58 = !DILocation(line: 93, column: 27, scope: !2)
!59 = distinct !DISubprogram(name: "fn_ret_str", linkageName: "fn_ret_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!60 = !DILocation(line: 110, column: 26, scope: !59)
!61 = !DILocation(line: 112, column: 5, scope: !59)
!62 = !DILocation(line: 109, column: 30, scope: !59)
!63 = distinct !DISubprogram(name: "u64_to_decimal", linkageName: "u64_to_decimal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!64 = !DILocation(line: 121, column: 5, scope: !63)
!65 = distinct !DISubprogram(name: "push_str", linkageName: "push_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!66 = distinct !DISubprogram(name: "emit_fn_record", linkageName: "emit_fn_record", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !67)
!67 = !{!68, !69, !70, !71, !72}
!68 = !DILocalVariable(name: "tab", scope: !66, file: !1, line: 135, type: !7)
!69 = !DILocalVariable(name: "nl", scope: !66, file: !1, line: 136, type: !7)
!70 = !DILocalVariable(name: "params", scope: !66, file: !1, line: 142, type: !7)
!71 = !DILocalVariable(name: "pc", scope: !66, file: !1, line: 143, type: !7)
!72 = !DILocalVariable(name: "pte", scope: !66, file: !1, line: 146, type: !7)
!73 = !DILocation(line: 135, column: 5, scope: !66)
!74 = !DILocation(line: 135, scope: !66)
!75 = !DILocation(line: 136, column: 5, scope: !66)
!76 = !DILocation(line: 136, scope: !66)
!77 = !DILocation(line: 142, column: 5, scope: !66)
!78 = !DILocation(line: 142, scope: !66)
!79 = !DILocation(line: 143, column: 5, scope: !66)
!80 = !DILocation(line: 143, scope: !66)
!81 = !DILocation(line: 144, column: 5, scope: !66)
!82 = !DILocation(line: 146, column: 9, scope: !66)
!83 = !DILocation(line: 146, scope: !66)
!84 = distinct !DISubprogram(name: "emit_struct_record", linkageName: "emit_struct_record", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !85)
!85 = !{!86, !87, !88, !89, !90, !91}
!86 = !DILocalVariable(name: "tab", scope: !84, file: !1, line: 153, type: !7)
!87 = !DILocalVariable(name: "nl", scope: !84, file: !1, line: 154, type: !7)
!88 = !DILocalVariable(name: "fields", scope: !84, file: !1, line: 158, type: !7)
!89 = !DILocalVariable(name: "fc", scope: !84, file: !1, line: 159, type: !7)
!90 = !DILocalVariable(name: "fname", scope: !84, file: !1, line: 162, type: !7)
!91 = !DILocalVariable(name: "fte", scope: !84, file: !1, line: 163, type: !7)
!92 = !DILocation(line: 153, column: 5, scope: !84)
!93 = !DILocation(line: 153, scope: !84)
!94 = !DILocation(line: 154, column: 5, scope: !84)
!95 = !DILocation(line: 154, scope: !84)
!96 = !DILocation(line: 158, column: 5, scope: !84)
!97 = !DILocation(line: 158, scope: !84)
!98 = !DILocation(line: 159, column: 5, scope: !84)
!99 = !DILocation(line: 159, scope: !84)
!100 = !DILocation(line: 160, column: 5, scope: !84)
!101 = !DILocation(line: 162, column: 9, scope: !84)
!102 = !DILocation(line: 162, scope: !84)
!103 = !DILocation(line: 163, column: 9, scope: !84)
!104 = !DILocation(line: 163, scope: !84)
!105 = distinct !DISubprogram(name: "emit_enum_record", linkageName: "emit_enum_record", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !106)
!106 = !{!107, !108, !109, !110, !111, !112, !113}
!107 = !DILocalVariable(name: "tab", scope: !105, file: !1, line: 172, type: !7)
!108 = !DILocalVariable(name: "nl", scope: !105, file: !1, line: 173, type: !7)
!109 = !DILocalVariable(name: "variants", scope: !105, file: !1, line: 177, type: !7)
!110 = !DILocalVariable(name: "vc", scope: !105, file: !1, line: 178, type: !7)
!111 = !DILocalVariable(name: "vname", scope: !105, file: !1, line: 181, type: !7)
!112 = !DILocalVariable(name: "types", scope: !105, file: !1, line: 192, type: !7)
!113 = !DILocalVariable(name: "tname", scope: !105, file: !1, line: 194, type: !7)
!114 = !DILocation(line: 172, column: 5, scope: !105)
!115 = !DILocation(line: 172, scope: !105)
!116 = !DILocation(line: 173, column: 5, scope: !105)
!117 = !DILocation(line: 173, scope: !105)
!118 = !DILocation(line: 177, column: 5, scope: !105)
!119 = !DILocation(line: 177, scope: !105)
!120 = !DILocation(line: 178, column: 5, scope: !105)
!121 = !DILocation(line: 178, scope: !105)
!122 = !DILocation(line: 179, column: 5, scope: !105)
!123 = !DILocation(line: 181, column: 9, scope: !105)
!124 = !DILocation(line: 181, scope: !105)
!125 = !DILocation(line: 192, column: 9, scope: !105)
!126 = !DILocation(line: 192, scope: !105)
!127 = !DILocation(line: 194, column: 13, scope: !105)
!128 = !DILocation(line: 194, scope: !105)
!129 = distinct !DISubprogram(name: "build_pieces", linkageName: "build_pieces", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !130)
!130 = !{!131, !132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !142, !143, !144, !145, !146}
!131 = !DILocalVariable(name: "out", scope: !129, file: !1, line: 211, type: !7)
!132 = !DILocalVariable(name: "tab", scope: !129, file: !1, line: 212, type: !7)
!133 = !DILocalVariable(name: "nl", scope: !129, file: !1, line: 213, type: !7)
!134 = !DILocalVariable(name: "n", scope: !129, file: !1, line: 219, type: !7)
!135 = !DILocalVariable(name: "decl", scope: !129, file: !1, line: 221, type: !7)
!136 = !DILocalVariable(name: "fn_name", scope: !129, file: !1, line: 224, type: !7)
!137 = !DILocalVariable(name: "smethods", scope: !129, file: !1, line: 243, type: !7)
!138 = !DILocalVariable(name: "smc", scope: !129, file: !1, line: 244, type: !7)
!139 = !DILocalVariable(name: "sm", scope: !129, file: !1, line: 246, type: !7)
!140 = !DILocalVariable(name: "sm_name", scope: !129, file: !1, line: 247, type: !7)
!141 = !DILocalVariable(name: "composite", scope: !129, file: !1, line: 248, type: !7)
!142 = !DILocalVariable(name: "methods", scope: !129, file: !1, line: 256, type: !7)
!143 = !DILocalVariable(name: "mc", scope: !129, file: !1, line: 257, type: !7)
!144 = !DILocalVariable(name: "m", scope: !129, file: !1, line: 259, type: !7)
!145 = !DILocalVariable(name: "m_name", scope: !129, file: !1, line: 260, type: !7)
!146 = !DILocalVariable(name: "composite", scope: !129, file: !1, line: 261, type: !7)
!147 = !DILocation(line: 211, column: 5, scope: !129)
!148 = !DILocation(line: 211, scope: !129)
!149 = !DILocation(line: 212, column: 5, scope: !129)
!150 = !DILocation(line: 212, scope: !129)
!151 = !DILocation(line: 213, column: 5, scope: !129)
!152 = !DILocation(line: 213, scope: !129)
!153 = !{!154, !154, i64 0}
!154 = !{!"vela_ptr", !21, i64 0}
!155 = !DILocation(line: 219, column: 5, scope: !129)
!156 = !DILocation(line: 219, scope: !129)
!157 = !DILocation(line: 220, column: 5, scope: !129)
!158 = !DILocation(line: 221, column: 9, scope: !129)
!159 = !DILocation(line: 221, scope: !129)
!160 = !DILocation(line: 261, column: 21, scope: !129)
!161 = !DILocation(line: 268, column: 5, scope: !129)
!162 = !DILocation(line: 224, column: 17, scope: !129)
!163 = !DILocation(line: 224, scope: !129)
!164 = !DILocation(line: 230, column: 29, scope: !129)
!165 = !DILocation(line: 248, column: 21, scope: !129)
!166 = !DILocation(line: 243, column: 17, scope: !129)
!167 = !DILocation(line: 243, scope: !129)
!168 = !DILocation(line: 244, column: 17, scope: !129)
!169 = !DILocation(line: 244, scope: !129)
!170 = !DILocation(line: 245, column: 17, scope: !129)
!171 = !DILocation(line: 246, column: 21, scope: !129)
!172 = !DILocation(line: 246, scope: !129)
!173 = !DILocation(line: 247, column: 21, scope: !129)
!174 = !DILocation(line: 247, scope: !129)
!175 = !DILocation(line: 248, scope: !129)
!176 = !DILocation(line: 256, column: 17, scope: !129)
!177 = !DILocation(line: 256, scope: !129)
!178 = !DILocation(line: 257, column: 17, scope: !129)
!179 = !DILocation(line: 257, scope: !129)
!180 = !DILocation(line: 258, column: 17, scope: !129)
!181 = !DILocation(line: 259, column: 21, scope: !129)
!182 = !DILocation(line: 259, scope: !129)
!183 = !DILocation(line: 260, column: 21, scope: !129)
!184 = !DILocation(line: 260, scope: !129)
!185 = !DILocation(line: 261, scope: !129)
!186 = distinct !DISubprogram(name: "write_pieces", linkageName: "write_pieces", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !187)
!187 = !{!188, !189, !190, !191, !192, !193}
!188 = !DILocalVariable(name: "fd", scope: !186, file: !1, line: 278, type: !7)
!189 = !DILocalVariable(name: "n", scope: !186, file: !1, line: 280, type: !7)
!190 = !DILocalVariable(name: "piece", scope: !186, file: !1, line: 282, type: !7)
!191 = !DILocalVariable(name: "plen", scope: !186, file: !1, line: 283, type: !7)
!192 = !DILocalVariable(name: "total", scope: !186, file: !1, line: 287, type: !7)
!193 = !DILocalVariable(name: "written", scope: !186, file: !1, line: 289, type: !7)
!194 = !DILocation(line: 278, column: 5, scope: !186)
!195 = !DILocation(line: 278, scope: !186)
!196 = !DILocation(line: 279, column: 17, scope: !186)
!197 = !DILocation(line: 280, column: 5, scope: !186)
!198 = !DILocation(line: 280, scope: !186)
!199 = !DILocation(line: 281, column: 5, scope: !186)
!200 = !DILocation(line: 282, column: 9, scope: !186)
!201 = !DILocation(line: 282, scope: !186)
!202 = !DILocation(line: 283, column: 9, scope: !186)
!203 = !DILocation(line: 283, scope: !186)
!204 = !DILocation(line: 294, column: 19, scope: !186)
!205 = !DILocation(line: 298, column: 5, scope: !186)
!206 = !DILocation(line: 285, column: 13, scope: !186)
!207 = !DILocation(line: 287, column: 9, scope: !186)
!208 = !DILocation(line: 287, scope: !186)
!209 = !DILocation(line: 288, column: 9, scope: !186)
!210 = !DILocation(line: 289, column: 13, scope: !186)
!211 = !DILocation(line: 289, scope: !186)
!212 = !DILocation(line: 292, column: 17, scope: !186)
!213 = distinct !DISubprogram(name: "emit_vlmeta", linkageName: "emit_vlmeta", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !214)
!214 = !{!215, !216}
!215 = !DILocalVariable(name: "pieces", scope: !213, file: !1, line: 308, type: !7)
!216 = !DILocalVariable(name: "ok", scope: !213, file: !1, line: 309, type: !7)
!217 = !DILocation(line: 308, column: 5, scope: !213)
!218 = !DILocation(line: 308, scope: !213)
!219 = !DILocation(line: 309, column: 5, scope: !213)
!220 = !DILocation(line: 309, scope: !213)
!221 = !DILocation(line: 314, column: 5, scope: !213)
