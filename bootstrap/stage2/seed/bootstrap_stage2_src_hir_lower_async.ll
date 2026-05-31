; ModuleID = 'bootstrap/stage2/src/hir/lower_async.vl'
source_filename = "bootstrap/stage2/src/hir/lower_async.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@TYPE_I64 = external global i64
@TYPE_VOID = external global i64
@.vstr = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"Frame\00" }>
@.vstr.1 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"new_\00" }>
@.vstr.2 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"_frame\00" }>
@.vstr.3 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"poll_\00" }>
@.vstr.4 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"await\00" }>
@.vstr.5 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"_pollable\00" }>
@.vstr.6 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"arg_\00" }>
@.vstr.7 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"StateMachine\00" }>
@.vstr.8 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"sm\00" }>
@.vstr.9 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ret\00" }>
@.vstr.10 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"new_state_machine\00" }>
@.vstr.11 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"StateMachine\00" }>
@.vstr.12 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"StateMachine\00" }>
@.vstr.13 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"sm\00" }>
@.vstr.14 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ret\00" }>
@.vstr.15 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"PollResult\00" }>
@.vstr.16 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"frame\00" }>
@.vstr.17 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"waker\00" }>
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"poll_result_pending\00" }>
@.vstr.20 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"async fn '\00" }>
@.vstr.21 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"' name-mangling conflict: synthesised symbol '\00" }>
@.vstr.22 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"' collides with existing declaration\00" }>
@.vstr.23 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"async fn '\00" }>
@.vstr.24 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"' name-mangling conflict: synthesised symbol '\00" }>
@.vstr.25 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"' collides with existing declaration\00" }>
@.vstr.26 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"async fn '\00" }>
@.vstr.27 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"' name-mangling conflict: synthesised symbol '\00" }>
@.vstr.28 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"' collides with existing declaration\00" }>

define i64 @AsyncLowerCtx.__field_get_next_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %next_id = load i64, ptr %f.ptr, align 8
  ret i64 %next_id
}

define i64 @AsyncLowerCtx.__field_set_next_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsyncLowerCtx.__field_get_errors(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %errors = load i64, ptr %f.ptr, align 8
  ret i64 %errors
}

define i64 @AsyncLowerCtx.__field_set_errors(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsyncLowerCtx.new(i64 %0) !dbg !2 {
entry:
  %start_id = alloca i64, align 8
  store i64 %0, ptr %start_id, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %start_id1 = load i64, ptr %start_id, align 8, !dbg !5, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %start_id1, ptr %field, align 8, !dbg !5
  %call = call i64 @List.new(), !dbg !5
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %call, ptr %field2, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define i64 @AsyncLowerCtx.gen_id(i64 %0) !dbg !10 {
entry:
  %self = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %self, align 8, !dbg !5
  %self1 = load i64, ptr %self, align 8, !dbg !14, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !14
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !14
  %next_id = load i64, ptr %field, align 8, !dbg !14
  %id = alloca i64, align 8, !dbg !14
  store i64 %next_id, ptr %id, align 8, !dbg !14
    #dbg_declare(ptr %id, !12, !DIExpression(), !15)
  %self2 = load i64, ptr %self, align 8, !dbg !16, !tbaa !6
  %s.ptr3 = inttoptr i64 %self2 to ptr, !dbg !16
  %field4 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !16
  %next_id5 = load i64, ptr %field4, align 8, !dbg !16
  %add = add i64 %next_id5, 1, !dbg !16
  %self6 = load i64, ptr %self, align 8, !dbg !16, !tbaa !6
  %s.ptr7 = inttoptr i64 %self6 to ptr, !dbg !16
  %field8 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !16
  store i64 %add, ptr %field8, align 8, !dbg !16
  ret i64 %next_id, !dbg !17
}

define i64 @AsyncLowerCtx.get_next_id(i64 %0) !dbg !18 {
entry:
  %self = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %self, align 8, !dbg !17
  %self1 = load i64, ptr %self, align 8, !dbg !19, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !19
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !19
  %next_id = load i64, ptr %field, align 8, !dbg !19
  ret i64 %next_id, !dbg !19
}

define i64 @count_awaits_in_block(i64 %0) !dbg !20 {
entry:
  %b = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %b, align 8, !dbg !19
  %total = alloca i64, align 8, !dbg !25
  store i64 0, ptr %total, align 8, !dbg !25, !tbaa !6
    #dbg_declare(ptr %total, !22, !DIExpression(), !26)
  %b1 = load i64, ptr %b, align 8, !dbg !27, !tbaa !6
  %call = call i64 @Block.__field_get_stmts(i64 %b1), !dbg !27
  %stmts = alloca i64, align 8, !dbg !27
  store i64 %call, ptr %stmts, align 8, !dbg !27
    #dbg_declare(ptr %stmts, !23, !DIExpression(), !28)
  %call2 = call i64 @List.len(i64 %call), !dbg !29
  %i = alloca i64, align 8, !dbg !29
  store i64 0, ptr %i, align 8, !dbg !29
  br label %for.cond, !dbg !29

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !29
  %cmp = icmp slt i64 %i3, %call2, !dbg !29
  br i1 %cmp, label %for.body, label %for.end, !dbg !29

for.body:                                         ; preds = %for.cond
  %i4 = load i64, ptr %i, align 8, !dbg !30, !tbaa !6
  %idx = call i64 @List.__index(i64 %call, i64 %i4), !dbg !30
  %s = alloca i64, align 8, !dbg !30
  store i64 %idx, ptr %s, align 8, !dbg !30
    #dbg_declare(ptr %s, !24, !DIExpression(), !31)
  %total5 = load i64, ptr %total, align 8, !dbg !32, !tbaa !6
  %call6 = call i64 @count_awaits_in_stmt(i64 %idx), !dbg !32
  %add = add i64 %total5, %call6, !dbg !32
  store i64 %add, ptr %total, align 8, !dbg !32, !tbaa !6
  br label %for.inc, !dbg !32

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !32
  %i.next = add i64 %i.cur, 1, !dbg !32
  store i64 %i.next, ptr %i, align 8, !dbg !32
  br label %for.cond, !dbg !32

for.end:                                          ; preds = %for.cond
  %total7 = load i64, ptr %total, align 8, !dbg !33, !tbaa !6
  ret i64 %total7, !dbg !33
}

declare i64 @Block.__field_get_stmts(i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define internal i64 @count_awaits_in_stmt(i64 %0) !dbg !34 {
entry:
  %s = alloca i64, align 8, !dbg !33
  store i64 %0, ptr %s, align 8, !dbg !33
  %s1 = load i64, ptr %s, align 8, !dbg !33, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !33
  store i64 0, ptr %match.res, align 8, !dbg !33
  %tag = and i64 %s1, 255, !dbg !33
  %match.cmp = icmp eq i64 %tag, 0, !dbg !33
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !33

match.end:                                        ; preds = %match.next126, %match.end35, %match.end10
  %match.val137 = load i64, ptr %match.res, align 8, !dbg !52
  ret i64 %match.val137, !dbg !52

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %s1, 8, !dbg !33
  %call = call i64 @ExprStmt.__field_get_expr(i64 %payload), !dbg !53
  %e = alloca i64, align 8, !dbg !53
  store i64 %call, ptr %e, align 8, !dbg !53
    #dbg_declare(ptr %e, !36, !DIExpression(), !54)
  %call2 = call i64 @count_awaits_in_expr(i64 %call), !dbg !55
  ret i64 %call2, !dbg !55

match.next:                                       ; preds = %entry
  %match.cmp4 = icmp eq i64 %tag, 1, !dbg !55
  br i1 %match.cmp4, label %match.arm3, label %match.next5, !dbg !55

match.arm3:                                       ; preds = %match.next
  %payload6 = ashr i64 %s1, 8, !dbg !55
  %call7 = call i64 @ReturnStmt.__field_get_value(i64 %payload6), !dbg !56
  %v_opt = alloca i64, align 8, !dbg !56
  store i64 %call7, ptr %v_opt, align 8, !dbg !56
    #dbg_declare(ptr %v_opt, !37, !DIExpression(), !57)
  %match.res8 = alloca i64, align 8, !dbg !56
  store i64 0, ptr %match.res8, align 8, !dbg !56
  %tag9 = and i64 %call7, 255, !dbg !56
  %tag.val = call i64 @Option.Some(), !dbg !56
  %match.cmp12 = icmp eq i64 %tag9, %tag.val, !dbg !56
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !56

match.next5:                                      ; preds = %match.next
  %match.cmp20 = icmp eq i64 %tag, 2, !dbg !58
  br i1 %match.cmp20, label %match.arm19, label %match.next21, !dbg !58

match.end10:                                      ; preds = %match.next13
  %match.val = load i64, ptr %match.res8, align 8, !dbg !58
  store i64 %match.val, ptr %match.res, align 8, !dbg !58
  br label %match.end, !dbg !58

match.arm11:                                      ; preds = %match.arm3
  %payload14 = ashr i64 %call7, 8, !dbg !56
  %call15 = call i64 @count_awaits_in_expr(i64 %payload14), !dbg !59
  ret i64 %call15, !dbg !59

match.next13:                                     ; preds = %match.arm3
  %tag.val17 = call i64 @Option.None(), !dbg !59
  %match.cmp18 = icmp eq i64 %tag9, %tag.val17, !dbg !59
  br i1 %match.cmp18, label %match.arm16, label %match.end10, !dbg !59

match.arm16:                                      ; preds = %match.next13
  ret i64 0, !dbg !58

match.arm19:                                      ; preds = %match.next5
  %payload22 = ashr i64 %s1, 8, !dbg !58
  %call23 = call i64 @AssignStmt.__field_get_target(i64 %payload22), !dbg !60
  %tgt = alloca i64, align 8, !dbg !60
  store i64 %call23, ptr %tgt, align 8, !dbg !60
    #dbg_declare(ptr %tgt, !38, !DIExpression(), !61)
  %call24 = call i64 @AssignStmt.__field_get_value(i64 %payload22), !dbg !62
  %val = alloca i64, align 8, !dbg !62
  store i64 %call24, ptr %val, align 8, !dbg !62
    #dbg_declare(ptr %val, !39, !DIExpression(), !63)
  %call25 = call i64 @count_awaits_in_expr(i64 %call23), !dbg !64
  %call26 = call i64 @count_awaits_in_expr(i64 %call24), !dbg !64
  %add = add i64 %call25, %call26, !dbg !64
  ret i64 %add, !dbg !64

match.next21:                                     ; preds = %match.next5
  %match.cmp28 = icmp eq i64 %tag, 3, !dbg !64
  br i1 %match.cmp28, label %match.arm27, label %match.next29, !dbg !64

match.arm27:                                      ; preds = %match.next21
  %payload30 = ashr i64 %s1, 8, !dbg !64
  %call31 = call i64 @VarDeclStmt.__field_get_value(i64 %payload30), !dbg !65
  %v_opt32 = alloca i64, align 8, !dbg !65
  store i64 %call31, ptr %v_opt32, align 8, !dbg !65
    #dbg_declare(ptr %v_opt32, !40, !DIExpression(), !66)
  %match.res33 = alloca i64, align 8, !dbg !65
  store i64 0, ptr %match.res33, align 8, !dbg !65
  %tag34 = and i64 %call31, 255, !dbg !65
  %tag.val37 = call i64 @Option.Some(), !dbg !65
  %match.cmp38 = icmp eq i64 %tag34, %tag.val37, !dbg !65
  br i1 %match.cmp38, label %match.arm36, label %match.next39, !dbg !65

match.next29:                                     ; preds = %match.next21
  %match.cmp47 = icmp eq i64 %tag, 4, !dbg !67
  br i1 %match.cmp47, label %match.arm46, label %match.next48, !dbg !67

match.end35:                                      ; preds = %match.next39
  %match.val45 = load i64, ptr %match.res33, align 8, !dbg !67
  store i64 %match.val45, ptr %match.res, align 8, !dbg !67
  br label %match.end, !dbg !67

match.arm36:                                      ; preds = %match.arm27
  %payload40 = ashr i64 %call31, 8, !dbg !65
  %call41 = call i64 @count_awaits_in_expr(i64 %payload40), !dbg !68
  ret i64 %call41, !dbg !68

match.next39:                                     ; preds = %match.arm27
  %tag.val43 = call i64 @Option.None(), !dbg !68
  %match.cmp44 = icmp eq i64 %tag34, %tag.val43, !dbg !68
  br i1 %match.cmp44, label %match.arm42, label %match.end35, !dbg !68

match.arm42:                                      ; preds = %match.next39
  ret i64 0, !dbg !67

match.arm46:                                      ; preds = %match.next29
  %payload49 = ashr i64 %s1, 8, !dbg !67
  %call50 = call i64 @ConstDeclStmt.__field_get_value(i64 %payload49), !dbg !69
  %val51 = alloca i64, align 8, !dbg !69
  store i64 %call50, ptr %val51, align 8, !dbg !69
    #dbg_declare(ptr %val51, !41, !DIExpression(), !70)
  %call52 = call i64 @count_awaits_in_expr(i64 %call50), !dbg !71
  ret i64 %call52, !dbg !71

match.next48:                                     ; preds = %match.next29
  %match.cmp54 = icmp eq i64 %tag, 5, !dbg !71
  br i1 %match.cmp54, label %match.arm53, label %match.next55, !dbg !71

match.arm53:                                      ; preds = %match.next48
  %payload56 = ashr i64 %s1, 8, !dbg !71
  %t = alloca i64, align 8, !dbg !72
  store i64 0, ptr %t, align 8, !dbg !72, !tbaa !6
    #dbg_declare(ptr %t, !42, !DIExpression(), !73)
  %call57 = call i64 @ForStmt.__field_get_iter(i64 %payload56), !dbg !74
  %it_opt = alloca i64, align 8, !dbg !74
  store i64 %call57, ptr %it_opt, align 8, !dbg !74
    #dbg_declare(ptr %it_opt, !43, !DIExpression(), !75)
  %match.res58 = alloca i64, align 8, !dbg !74
  store i64 0, ptr %match.res58, align 8, !dbg !74
  %tag59 = and i64 %call57, 255, !dbg !74
  %tag.val62 = call i64 @Option.Some(), !dbg !74
  %match.cmp63 = icmp eq i64 %tag59, %tag.val62, !dbg !74
  br i1 %match.cmp63, label %match.arm61, label %match.next64, !dbg !74

match.next55:                                     ; preds = %match.next48
  %match.cmp117 = icmp eq i64 %tag, 6, !dbg !76
  br i1 %match.cmp117, label %match.arm116, label %match.next118, !dbg !76

match.end60:                                      ; preds = %match.arm70, %match.next64, %match.arm61
  %match.val73 = load i64, ptr %match.res58, align 8, !dbg !77
  %call74 = call i64 @ForStmt.__field_get_range(i64 %payload56), !dbg !78
  %r_opt = alloca i64, align 8, !dbg !78
  store i64 %call74, ptr %r_opt, align 8, !dbg !78
    #dbg_declare(ptr %r_opt, !45, !DIExpression(), !79)
  %match.res75 = alloca i64, align 8, !dbg !78
  store i64 0, ptr %match.res75, align 8, !dbg !78
  %tag76 = and i64 %call74, 255, !dbg !78
  %tag.val79 = call i64 @Option.Some(), !dbg !78
  %match.cmp80 = icmp eq i64 %tag76, %tag.val79, !dbg !78
  br i1 %match.cmp80, label %match.arm78, label %match.next81, !dbg !78

match.arm61:                                      ; preds = %match.arm53
  %payload65 = ashr i64 %call57, 8, !dbg !74
  %call66 = call i64 @ForIter.__field_get_expr(i64 %payload65), !dbg !80
  %ie = alloca i64, align 8, !dbg !80
  store i64 %call66, ptr %ie, align 8, !dbg !80
    #dbg_declare(ptr %ie, !44, !DIExpression(), !81)
  %t67 = load i64, ptr %t, align 8, !dbg !77, !tbaa !6
  %call68 = call i64 @count_awaits_in_expr(i64 %call66), !dbg !77
  %add69 = add i64 %t67, %call68, !dbg !77
  store i64 %add69, ptr %t, align 8, !dbg !77, !tbaa !6
  store i64 %add69, ptr %match.res58, align 8, !dbg !77
  br label %match.end60, !dbg !77

match.next64:                                     ; preds = %match.arm53
  %tag.val71 = call i64 @Option.None(), !dbg !77
  %match.cmp72 = icmp eq i64 %tag59, %tag.val71, !dbg !77
  br i1 %match.cmp72, label %match.arm70, label %match.end60, !dbg !77

match.arm70:                                      ; preds = %match.next64
  br label %match.end60, !dbg !77

match.end77:                                      ; preds = %match.arm91, %match.next81, %match.arm78
  %match.val94 = load i64, ptr %match.res75, align 8, !dbg !82
  %call95 = call i64 @ForStmt.__field_get_cond(i64 %payload56), !dbg !83
  %c_opt = alloca i64, align 8, !dbg !83
  store i64 %call95, ptr %c_opt, align 8, !dbg !83
    #dbg_declare(ptr %c_opt, !48, !DIExpression(), !84)
  %match.res96 = alloca i64, align 8, !dbg !83
  store i64 0, ptr %match.res96, align 8, !dbg !83
  %tag97 = and i64 %call95, 255, !dbg !83
  %tag.val100 = call i64 @Option.Some(), !dbg !83
  %match.cmp101 = icmp eq i64 %tag97, %tag.val100, !dbg !83
  br i1 %match.cmp101, label %match.arm99, label %match.next102, !dbg !83

match.arm78:                                      ; preds = %match.end60
  %payload82 = ashr i64 %call74, 8, !dbg !78
  %call83 = call i64 @ForRange.__field_get_start(i64 %payload82), !dbg !85
  %rs_ = alloca i64, align 8, !dbg !85
  store i64 %call83, ptr %rs_, align 8, !dbg !85
    #dbg_declare(ptr %rs_, !46, !DIExpression(), !86)
  %call84 = call i64 @ForRange.__field_get_end(i64 %payload82), !dbg !87
  %re = alloca i64, align 8, !dbg !87
  store i64 %call84, ptr %re, align 8, !dbg !87
    #dbg_declare(ptr %re, !47, !DIExpression(), !88)
  %t85 = load i64, ptr %t, align 8, !dbg !89, !tbaa !6
  %call86 = call i64 @count_awaits_in_expr(i64 %call83), !dbg !89
  %add87 = add i64 %t85, %call86, !dbg !89
  store i64 %add87, ptr %t, align 8, !dbg !89, !tbaa !6
  %t88 = load i64, ptr %t, align 8, !dbg !82, !tbaa !6
  %call89 = call i64 @count_awaits_in_expr(i64 %call84), !dbg !82
  %add90 = add i64 %t88, %call89, !dbg !82
  store i64 %add90, ptr %t, align 8, !dbg !82, !tbaa !6
  store i64 %add90, ptr %match.res75, align 8, !dbg !82
  br label %match.end77, !dbg !82

match.next81:                                     ; preds = %match.end60
  %tag.val92 = call i64 @Option.None(), !dbg !82
  %match.cmp93 = icmp eq i64 %tag76, %tag.val92, !dbg !82
  br i1 %match.cmp93, label %match.arm91, label %match.end77, !dbg !82

match.arm91:                                      ; preds = %match.next81
  br label %match.end77, !dbg !82

match.end98:                                      ; preds = %match.arm107, %match.next102, %match.arm99
  %match.val110 = load i64, ptr %match.res96, align 8, !dbg !90
  %call111 = call i64 @ForStmt.__field_get_body(i64 %payload56), !dbg !91
  %fb = alloca i64, align 8, !dbg !91
  store i64 %call111, ptr %fb, align 8, !dbg !91
    #dbg_declare(ptr %fb, !49, !DIExpression(), !92)
  %t112 = load i64, ptr %t, align 8, !dbg !93, !tbaa !6
  %call113 = call i64 @count_awaits_in_block(i64 %call111), !dbg !93
  %add114 = add i64 %t112, %call113, !dbg !93
  store i64 %add114, ptr %t, align 8, !dbg !93, !tbaa !6
  %t115 = load i64, ptr %t, align 8, !dbg !76, !tbaa !6
  ret i64 %t115, !dbg !76

match.arm99:                                      ; preds = %match.end77
  %payload103 = ashr i64 %call95, 8, !dbg !83
  %t104 = load i64, ptr %t, align 8, !dbg !90, !tbaa !6
  %call105 = call i64 @count_awaits_in_expr(i64 %payload103), !dbg !90
  %add106 = add i64 %t104, %call105, !dbg !90
  store i64 %add106, ptr %t, align 8, !dbg !90, !tbaa !6
  store i64 %add106, ptr %match.res96, align 8, !dbg !90
  br label %match.end98, !dbg !90

match.next102:                                    ; preds = %match.end77
  %tag.val108 = call i64 @Option.None(), !dbg !90
  %match.cmp109 = icmp eq i64 %tag97, %tag.val108, !dbg !90
  br i1 %match.cmp109, label %match.arm107, label %match.end98, !dbg !90

match.arm107:                                     ; preds = %match.next102
  br label %match.end98, !dbg !90

match.arm116:                                     ; preds = %match.next55
  %payload119 = ashr i64 %s1, 8, !dbg !76
  ret i64 0, !dbg !94

match.next118:                                    ; preds = %match.next55
  %match.cmp121 = icmp eq i64 %tag, 7, !dbg !94
  br i1 %match.cmp121, label %match.arm120, label %match.next122, !dbg !94

match.arm120:                                     ; preds = %match.next118
  %payload123 = ashr i64 %s1, 8, !dbg !94
  ret i64 0, !dbg !95

match.next122:                                    ; preds = %match.next118
  %match.cmp125 = icmp eq i64 %tag, 8, !dbg !95
  br i1 %match.cmp125, label %match.arm124, label %match.next126, !dbg !95

match.arm124:                                     ; preds = %match.next122
  %payload127 = ashr i64 %s1, 8, !dbg !95
  %call128 = call i64 @DeferStmt.__field_get_call(i64 %payload127), !dbg !96
  %call129 = alloca i64, align 8, !dbg !96
  store i64 %call128, ptr %call129, align 8, !dbg !96
    #dbg_declare(ptr %call129, !50, !DIExpression(), !97)
  %call130 = call i64 @count_awaits_in_expr(i64 %call128), !dbg !98
  ret i64 %call130, !dbg !98

match.next126:                                    ; preds = %match.next122
  %match.cmp132 = icmp eq i64 %tag, 9, !dbg !98
  br i1 %match.cmp132, label %match.arm131, label %match.end, !dbg !98

match.arm131:                                     ; preds = %match.next126
  %payload133 = ashr i64 %s1, 8, !dbg !98
  %call134 = call i64 @ErrdeferStmt.__field_get_call(i64 %payload133), !dbg !99
  %call135 = alloca i64, align 8, !dbg !99
  store i64 %call134, ptr %call135, align 8, !dbg !99
    #dbg_declare(ptr %call135, !51, !DIExpression(), !100)
  %call136 = call i64 @count_awaits_in_expr(i64 %call134), !dbg !52
  ret i64 %call136, !dbg !52
}

declare i64 @ExprStmt.__field_get_expr(i64)

define internal i64 @count_awaits_in_expr(i64 %0) !dbg !101 {
entry:
  %e = alloca i64, align 8, !dbg !52
  store i64 %0, ptr %e, align 8, !dbg !52
  %e1 = load i64, ptr %e, align 8, !dbg !52, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !52
  store i64 0, ptr %match.res, align 8, !dbg !52
  %tag = and i64 %e1, 255, !dbg !52
  %match.cmp = icmp eq i64 %tag, 23, !dbg !52
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !52

match.end:                                        ; preds = %match.next278
  %match.val296 = load i64, ptr %match.res, align 8, !dbg !148
  ret i64 %match.val296, !dbg !148

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %e1, 8, !dbg !52
  ret i64 1, !dbg !149

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 5, !dbg !149
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !149

match.arm2:                                       ; preds = %match.next
  %payload5 = ashr i64 %e1, 8, !dbg !149
  %call = call i64 @BinaryExpr.__field_get_left(i64 %payload5), !dbg !150
  %l = alloca i64, align 8, !dbg !150
  store i64 %call, ptr %l, align 8, !dbg !150
    #dbg_declare(ptr %l, !103, !DIExpression(), !151)
  %call6 = call i64 @BinaryExpr.__field_get_right(i64 %payload5), !dbg !152
  %r = alloca i64, align 8, !dbg !152
  store i64 %call6, ptr %r, align 8, !dbg !152
    #dbg_declare(ptr %r, !104, !DIExpression(), !153)
  %call7 = call i64 @count_awaits_in_expr(i64 %call), !dbg !154
  %call8 = call i64 @count_awaits_in_expr(i64 %call6), !dbg !154
  %add = add i64 %call7, %call8, !dbg !154
  ret i64 %add, !dbg !154

match.next4:                                      ; preds = %match.next
  %match.cmp10 = icmp eq i64 %tag, 6, !dbg !154
  br i1 %match.cmp10, label %match.arm9, label %match.next11, !dbg !154

match.arm9:                                       ; preds = %match.next4
  %payload12 = ashr i64 %e1, 8, !dbg !154
  %call13 = call i64 @UnaryExpr.__field_get_x(i64 %payload12), !dbg !155
  %x = alloca i64, align 8, !dbg !155
  store i64 %call13, ptr %x, align 8, !dbg !155
    #dbg_declare(ptr %x, !105, !DIExpression(), !156)
  %call14 = call i64 @count_awaits_in_expr(i64 %call13), !dbg !157
  ret i64 %call14, !dbg !157

match.next11:                                     ; preds = %match.next4
  %match.cmp16 = icmp eq i64 %tag, 7, !dbg !157
  br i1 %match.cmp16, label %match.arm15, label %match.next17, !dbg !157

match.arm15:                                      ; preds = %match.next11
  %payload18 = ashr i64 %e1, 8, !dbg !157
  %call19 = call i64 @CallExpr.__field_get_func(i64 %payload18), !dbg !158
  %callee = alloca i64, align 8, !dbg !158
  store i64 %call19, ptr %callee, align 8, !dbg !158
    #dbg_declare(ptr %callee, !106, !DIExpression(), !159)
  %t = alloca i64, align 8, !dbg !160
  %call20 = call i64 @count_awaits_in_expr(i64 %call19), !dbg !160
  store i64 %call20, ptr %t, align 8, !dbg !160, !tbaa !6
    #dbg_declare(ptr %t, !107, !DIExpression(), !161)
  %call21 = call i64 @CallExpr.__field_get_args(i64 %payload18), !dbg !162
  %args = alloca i64, align 8, !dbg !162
  store i64 %call21, ptr %args, align 8, !dbg !162
    #dbg_declare(ptr %args, !108, !DIExpression(), !163)
  %call22 = call i64 @List.len(i64 %call21), !dbg !164
  %i = alloca i64, align 8, !dbg !164
  store i64 0, ptr %i, align 8, !dbg !164
  br label %for.cond, !dbg !164

match.next17:                                     ; preds = %match.next11
  %match.cmp30 = icmp eq i64 %tag, 8, !dbg !165
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !165

for.cond:                                         ; preds = %for.inc, %match.arm15
  %i23 = load i64, ptr %i, align 8, !dbg !164
  %cmp = icmp slt i64 %i23, %call22, !dbg !164
  br i1 %cmp, label %for.body, label %for.end, !dbg !164

for.body:                                         ; preds = %for.cond
  %i24 = load i64, ptr %i, align 8, !dbg !166, !tbaa !6
  %idx = call i64 @List.__index(i64 %call21, i64 %i24), !dbg !166
  %a = alloca i64, align 8, !dbg !166
  store i64 %idx, ptr %a, align 8, !dbg !166
    #dbg_declare(ptr %a, !109, !DIExpression(), !167)
  %t25 = load i64, ptr %t, align 8, !dbg !168, !tbaa !6
  %call26 = call i64 @count_awaits_in_expr(i64 %idx), !dbg !168
  %add27 = add i64 %t25, %call26, !dbg !168
  store i64 %add27, ptr %t, align 8, !dbg !168, !tbaa !6
  br label %for.inc, !dbg !168

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !168
  %i.next = add i64 %i.cur, 1, !dbg !168
  store i64 %i.next, ptr %i, align 8, !dbg !168
  br label %for.cond, !dbg !168

for.end:                                          ; preds = %for.cond
  %t28 = load i64, ptr %t, align 8, !dbg !165, !tbaa !6
  ret i64 %t28, !dbg !165

match.arm29:                                      ; preds = %match.next17
  %payload32 = ashr i64 %e1, 8, !dbg !165
  %call33 = call i64 @FieldExpr.__field_get_x(i64 %payload32), !dbg !169
  %x34 = alloca i64, align 8, !dbg !169
  store i64 %call33, ptr %x34, align 8, !dbg !169
    #dbg_declare(ptr %x34, !110, !DIExpression(), !170)
  %call35 = call i64 @count_awaits_in_expr(i64 %call33), !dbg !171
  ret i64 %call35, !dbg !171

match.next31:                                     ; preds = %match.next17
  %match.cmp37 = icmp eq i64 %tag, 9, !dbg !171
  br i1 %match.cmp37, label %match.arm36, label %match.next38, !dbg !171

match.arm36:                                      ; preds = %match.next31
  %payload39 = ashr i64 %e1, 8, !dbg !171
  %call40 = call i64 @IndexExpr.__field_get_x(i64 %payload39), !dbg !172
  %x41 = alloca i64, align 8, !dbg !172
  store i64 %call40, ptr %x41, align 8, !dbg !172
    #dbg_declare(ptr %x41, !111, !DIExpression(), !173)
  %call42 = call i64 @IndexExpr.__field_get_index(i64 %payload39), !dbg !174
  %idx43 = alloca i64, align 8, !dbg !174
  store i64 %call42, ptr %idx43, align 8, !dbg !174
    #dbg_declare(ptr %idx43, !112, !DIExpression(), !175)
  %call44 = call i64 @count_awaits_in_expr(i64 %call40), !dbg !176
  %call45 = call i64 @count_awaits_in_expr(i64 %call42), !dbg !176
  %add46 = add i64 %call44, %call45, !dbg !176
  ret i64 %add46, !dbg !176

match.next38:                                     ; preds = %match.next31
  %match.cmp48 = icmp eq i64 %tag, 10, !dbg !176
  br i1 %match.cmp48, label %match.arm47, label %match.next49, !dbg !176

match.arm47:                                      ; preds = %match.next38
  %payload50 = ashr i64 %e1, 8, !dbg !176
  %call51 = call i64 @SliceExpr.__field_get_x(i64 %payload50), !dbg !177
  %x52 = alloca i64, align 8, !dbg !177
  store i64 %call51, ptr %x52, align 8, !dbg !177
    #dbg_declare(ptr %x52, !113, !DIExpression(), !178)
  %t53 = alloca i64, align 8, !dbg !179
  %call54 = call i64 @count_awaits_in_expr(i64 %call51), !dbg !179
  store i64 %call54, ptr %t53, align 8, !dbg !179, !tbaa !6
    #dbg_declare(ptr %t53, !114, !DIExpression(), !180)
  %call55 = call i64 @SliceExpr.__field_get_low(i64 %payload50), !dbg !181
  %lo_opt = alloca i64, align 8, !dbg !181
  store i64 %call55, ptr %lo_opt, align 8, !dbg !181
    #dbg_declare(ptr %lo_opt, !115, !DIExpression(), !182)
  %match.res56 = alloca i64, align 8, !dbg !181
  store i64 0, ptr %match.res56, align 8, !dbg !181
  %tag57 = and i64 %call55, 255, !dbg !181
  %tag.val = call i64 @Option.Some(), !dbg !181
  %match.cmp60 = icmp eq i64 %tag57, %tag.val, !dbg !181
  br i1 %match.cmp60, label %match.arm59, label %match.next61, !dbg !181

match.next49:                                     ; preds = %match.next38
  %match.cmp87 = icmp eq i64 %tag, 11, !dbg !183
  br i1 %match.cmp87, label %match.arm86, label %match.next88, !dbg !183

match.end58:                                      ; preds = %match.arm66, %match.next61, %match.arm59
  %match.val = load i64, ptr %match.res56, align 8, !dbg !184
  %call69 = call i64 @SliceExpr.__field_get_high(i64 %payload50), !dbg !185
  %hi_opt = alloca i64, align 8, !dbg !185
  store i64 %call69, ptr %hi_opt, align 8, !dbg !185
    #dbg_declare(ptr %hi_opt, !116, !DIExpression(), !186)
  %match.res70 = alloca i64, align 8, !dbg !185
  store i64 0, ptr %match.res70, align 8, !dbg !185
  %tag71 = and i64 %call69, 255, !dbg !185
  %tag.val74 = call i64 @Option.Some(), !dbg !185
  %match.cmp75 = icmp eq i64 %tag71, %tag.val74, !dbg !185
  br i1 %match.cmp75, label %match.arm73, label %match.next76, !dbg !185

match.arm59:                                      ; preds = %match.arm47
  %payload62 = ashr i64 %call55, 8, !dbg !181
  %t63 = load i64, ptr %t53, align 8, !dbg !184, !tbaa !6
  %call64 = call i64 @count_awaits_in_expr(i64 %payload62), !dbg !184
  %add65 = add i64 %t63, %call64, !dbg !184
  store i64 %add65, ptr %t53, align 8, !dbg !184, !tbaa !6
  store i64 %add65, ptr %match.res56, align 8, !dbg !184
  br label %match.end58, !dbg !184

match.next61:                                     ; preds = %match.arm47
  %tag.val67 = call i64 @Option.None(), !dbg !184
  %match.cmp68 = icmp eq i64 %tag57, %tag.val67, !dbg !184
  br i1 %match.cmp68, label %match.arm66, label %match.end58, !dbg !184

match.arm66:                                      ; preds = %match.next61
  br label %match.end58, !dbg !184

match.end72:                                      ; preds = %match.arm81, %match.next76, %match.arm73
  %match.val84 = load i64, ptr %match.res70, align 8, !dbg !187
  %t85 = load i64, ptr %t53, align 8, !dbg !183, !tbaa !6
  ret i64 %t85, !dbg !183

match.arm73:                                      ; preds = %match.end58
  %payload77 = ashr i64 %call69, 8, !dbg !185
  %t78 = load i64, ptr %t53, align 8, !dbg !187, !tbaa !6
  %call79 = call i64 @count_awaits_in_expr(i64 %payload77), !dbg !187
  %add80 = add i64 %t78, %call79, !dbg !187
  store i64 %add80, ptr %t53, align 8, !dbg !187, !tbaa !6
  store i64 %add80, ptr %match.res70, align 8, !dbg !187
  br label %match.end72, !dbg !187

match.next76:                                     ; preds = %match.end58
  %tag.val82 = call i64 @Option.None(), !dbg !187
  %match.cmp83 = icmp eq i64 %tag71, %tag.val82, !dbg !187
  br i1 %match.cmp83, label %match.arm81, label %match.end72, !dbg !187

match.arm81:                                      ; preds = %match.next76
  br label %match.end72, !dbg !187

match.arm86:                                      ; preds = %match.next49
  %payload89 = ashr i64 %e1, 8, !dbg !183
  %call90 = call i64 @BitSliceExpr.__field_get_x(i64 %payload89), !dbg !188
  %x91 = alloca i64, align 8, !dbg !188
  store i64 %call90, ptr %x91, align 8, !dbg !188
    #dbg_declare(ptr %x91, !117, !DIExpression(), !189)
  %call92 = call i64 @BitSliceExpr.__field_get_hi(i64 %payload89), !dbg !190
  %hi = alloca i64, align 8, !dbg !190
  store i64 %call92, ptr %hi, align 8, !dbg !190
    #dbg_declare(ptr %hi, !118, !DIExpression(), !191)
  %call93 = call i64 @BitSliceExpr.__field_get_lo(i64 %payload89), !dbg !192
  %lo = alloca i64, align 8, !dbg !192
  store i64 %call93, ptr %lo, align 8, !dbg !192
    #dbg_declare(ptr %lo, !119, !DIExpression(), !193)
  %t94 = alloca i64, align 8, !dbg !194
  %call95 = call i64 @count_awaits_in_expr(i64 %call90), !dbg !194
  store i64 %call95, ptr %t94, align 8, !dbg !194, !tbaa !6
    #dbg_declare(ptr %t94, !120, !DIExpression(), !195)
  %t96 = load i64, ptr %t94, align 8, !dbg !196, !tbaa !6
  %call97 = call i64 @count_awaits_in_expr(i64 %call92), !dbg !196
  %add98 = add i64 %t96, %call97, !dbg !196
  store i64 %add98, ptr %t94, align 8, !dbg !196, !tbaa !6
  %t99 = load i64, ptr %t94, align 8, !dbg !197, !tbaa !6
  %call100 = call i64 @count_awaits_in_expr(i64 %call93), !dbg !197
  %add101 = add i64 %t99, %call100, !dbg !197
  store i64 %add101, ptr %t94, align 8, !dbg !197, !tbaa !6
  %t102 = load i64, ptr %t94, align 8, !dbg !198, !tbaa !6
  ret i64 %t102, !dbg !198

match.next88:                                     ; preds = %match.next49
  %match.cmp104 = icmp eq i64 %tag, 12, !dbg !198
  br i1 %match.cmp104, label %match.arm103, label %match.next105, !dbg !198

match.arm103:                                     ; preds = %match.next88
  %payload106 = ashr i64 %e1, 8, !dbg !198
  %call107 = call i64 @PropagateExpr.__field_get_x(i64 %payload106), !dbg !199
  %x108 = alloca i64, align 8, !dbg !199
  store i64 %call107, ptr %x108, align 8, !dbg !199
    #dbg_declare(ptr %x108, !121, !DIExpression(), !200)
  %call109 = call i64 @count_awaits_in_expr(i64 %call107), !dbg !201
  ret i64 %call109, !dbg !201

match.next105:                                    ; preds = %match.next88
  %match.cmp111 = icmp eq i64 %tag, 13, !dbg !201
  br i1 %match.cmp111, label %match.arm110, label %match.next112, !dbg !201

match.arm110:                                     ; preds = %match.next105
  %payload113 = ashr i64 %e1, 8, !dbg !201
  %call114 = call i64 @FallbackExpr.__field_get_x(i64 %payload113), !dbg !202
  %x115 = alloca i64, align 8, !dbg !202
  store i64 %call114, ptr %x115, align 8, !dbg !202
    #dbg_declare(ptr %x115, !122, !DIExpression(), !203)
  %call116 = call i64 @FallbackExpr.__field_get_default(i64 %payload113), !dbg !204
  %d = alloca i64, align 8, !dbg !204
  store i64 %call116, ptr %d, align 8, !dbg !204
    #dbg_declare(ptr %d, !123, !DIExpression(), !205)
  %call117 = call i64 @count_awaits_in_expr(i64 %call114), !dbg !206
  %call118 = call i64 @count_awaits_in_expr(i64 %call116), !dbg !206
  %add119 = add i64 %call117, %call118, !dbg !206
  ret i64 %add119, !dbg !206

match.next112:                                    ; preds = %match.next105
  %match.cmp121 = icmp eq i64 %tag, 14, !dbg !206
  br i1 %match.cmp121, label %match.arm120, label %match.next122, !dbg !206

match.arm120:                                     ; preds = %match.next112
  %payload123 = ashr i64 %e1, 8, !dbg !206
  %t124 = alloca i64, align 8, !dbg !207
  store i64 0, ptr %t124, align 8, !dbg !207, !tbaa !6
    #dbg_declare(ptr %t124, !124, !DIExpression(), !208)
  %call125 = call i64 @StructLitExpr.__field_get_fields(i64 %payload123), !dbg !209
  %flds = alloca i64, align 8, !dbg !209
  store i64 %call125, ptr %flds, align 8, !dbg !209
    #dbg_declare(ptr %flds, !125, !DIExpression(), !210)
  %len = call i64 @List.len(i64 %call125), !dbg !211
  %__iter_i = alloca i64, align 8, !dbg !211
  %fi = alloca i64, align 8, !dbg !211
  store i64 0, ptr %__iter_i, align 8, !dbg !211
  br label %iter.cond, !dbg !211

match.next122:                                    ; preds = %match.next112
  %match.cmp153 = icmp eq i64 %tag, 15, !dbg !212
  br i1 %match.cmp153, label %match.arm152, label %match.next154, !dbg !212

iter.cond:                                        ; preds = %iter.inc, %match.arm120
  %i126 = load i64, ptr %__iter_i, align 8, !dbg !211
  %cmp127 = icmp slt i64 %i126, %len, !dbg !211
  br i1 %cmp127, label %iter.body, label %iter.end, !dbg !211

iter.body:                                        ; preds = %iter.cond
  %i.cur128 = load i64, ptr %__iter_i, align 8, !dbg !211
  %elem = call i64 @List.__index(i64 %call125, i64 %i.cur128), !dbg !211
  store i64 %elem, ptr %fi, align 8, !dbg !211
  %fi129 = load i64, ptr %fi, align 8, !dbg !213, !tbaa !6
  %call130 = call i64 @FieldInit.__field_get_value(i64 %fi129), !dbg !213
  %fv = alloca i64, align 8, !dbg !213
  store i64 %call130, ptr %fv, align 8, !dbg !213
    #dbg_declare(ptr %fv, !126, !DIExpression(), !214)
  %t131 = load i64, ptr %t124, align 8, !dbg !215, !tbaa !6
  %call132 = call i64 @count_awaits_in_expr(i64 %call130), !dbg !215
  %add133 = add i64 %t131, %call132, !dbg !215
  store i64 %add133, ptr %t124, align 8, !dbg !215, !tbaa !6
  br label %iter.inc, !dbg !215

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !215
  %i.next134 = add i64 %i.inc, 1, !dbg !215
  store i64 %i.next134, ptr %__iter_i, align 8, !dbg !215
  br label %iter.cond, !dbg !215

iter.end:                                         ; preds = %iter.cond
  %call135 = call i64 @StructLitExpr.__field_get_spread(i64 %payload123), !dbg !216
  %sp_opt = alloca i64, align 8, !dbg !216
  store i64 %call135, ptr %sp_opt, align 8, !dbg !216
    #dbg_declare(ptr %sp_opt, !127, !DIExpression(), !217)
  %match.res136 = alloca i64, align 8, !dbg !216
  store i64 0, ptr %match.res136, align 8, !dbg !216
  %tag137 = and i64 %call135, 255, !dbg !216
  %tag.val140 = call i64 @Option.Some(), !dbg !216
  %match.cmp141 = icmp eq i64 %tag137, %tag.val140, !dbg !216
  br i1 %match.cmp141, label %match.arm139, label %match.next142, !dbg !216

match.end138:                                     ; preds = %match.arm147, %match.next142, %match.arm139
  %match.val150 = load i64, ptr %match.res136, align 8, !dbg !218
  %t151 = load i64, ptr %t124, align 8, !dbg !212, !tbaa !6
  ret i64 %t151, !dbg !212

match.arm139:                                     ; preds = %iter.end
  %payload143 = ashr i64 %call135, 8, !dbg !216
  %t144 = load i64, ptr %t124, align 8, !dbg !218, !tbaa !6
  %call145 = call i64 @count_awaits_in_expr(i64 %payload143), !dbg !218
  %add146 = add i64 %t144, %call145, !dbg !218
  store i64 %add146, ptr %t124, align 8, !dbg !218, !tbaa !6
  store i64 %add146, ptr %match.res136, align 8, !dbg !218
  br label %match.end138, !dbg !218

match.next142:                                    ; preds = %iter.end
  %tag.val148 = call i64 @Option.None(), !dbg !218
  %match.cmp149 = icmp eq i64 %tag137, %tag.val148, !dbg !218
  br i1 %match.cmp149, label %match.arm147, label %match.end138, !dbg !218

match.arm147:                                     ; preds = %match.next142
  br label %match.end138, !dbg !218

match.arm152:                                     ; preds = %match.next122
  %payload155 = ashr i64 %e1, 8, !dbg !212
  %t156 = alloca i64, align 8, !dbg !219
  store i64 0, ptr %t156, align 8, !dbg !219, !tbaa !6
    #dbg_declare(ptr %t156, !128, !DIExpression(), !220)
  %call157 = call i64 @ArrayLitExpr.__field_get_elems(i64 %payload155), !dbg !221
  %els = alloca i64, align 8, !dbg !221
  store i64 %call157, ptr %els, align 8, !dbg !221
    #dbg_declare(ptr %els, !129, !DIExpression(), !222)
  %call158 = call i64 @List.len(i64 %call157), !dbg !223
  %i159 = alloca i64, align 8, !dbg !223
  store i64 0, ptr %i159, align 8, !dbg !223
  br label %for.cond160, !dbg !223

match.next154:                                    ; preds = %match.next122
  %match.cmp175 = icmp eq i64 %tag, 16, !dbg !224
  br i1 %match.cmp175, label %match.arm174, label %match.next176, !dbg !224

for.cond160:                                      ; preds = %for.inc162, %match.arm152
  %i164 = load i64, ptr %i159, align 8, !dbg !223
  %cmp165 = icmp slt i64 %i164, %call158, !dbg !223
  br i1 %cmp165, label %for.body161, label %for.end163, !dbg !223

for.body161:                                      ; preds = %for.cond160
  %i166 = load i64, ptr %i159, align 8, !dbg !225, !tbaa !6
  %idx167 = call i64 @List.__index(i64 %call157, i64 %i166), !dbg !225
  %el = alloca i64, align 8, !dbg !225
  store i64 %idx167, ptr %el, align 8, !dbg !225
    #dbg_declare(ptr %el, !130, !DIExpression(), !226)
  %t168 = load i64, ptr %t156, align 8, !dbg !227, !tbaa !6
  %call169 = call i64 @count_awaits_in_expr(i64 %idx167), !dbg !227
  %add170 = add i64 %t168, %call169, !dbg !227
  store i64 %add170, ptr %t156, align 8, !dbg !227, !tbaa !6
  br label %for.inc162, !dbg !227

for.inc162:                                       ; preds = %for.body161
  %i.cur171 = load i64, ptr %i159, align 8, !dbg !227
  %i.next172 = add i64 %i.cur171, 1, !dbg !227
  store i64 %i.next172, ptr %i159, align 8, !dbg !227
  br label %for.cond160, !dbg !227

for.end163:                                       ; preds = %for.cond160
  %t173 = load i64, ptr %t156, align 8, !dbg !224, !tbaa !6
  ret i64 %t173, !dbg !224

match.arm174:                                     ; preds = %match.next154
  %payload177 = ashr i64 %e1, 8, !dbg !224
  %call178 = call i64 @IfExpr.__field_get_cond(i64 %payload177), !dbg !228
  %cond = alloca i64, align 8, !dbg !228
  store i64 %call178, ptr %cond, align 8, !dbg !228
    #dbg_declare(ptr %cond, !131, !DIExpression(), !229)
  %call179 = call i64 @IfExpr.__field_get_then_block(i64 %payload177), !dbg !230
  %tb = alloca i64, align 8, !dbg !230
  store i64 %call179, ptr %tb, align 8, !dbg !230
    #dbg_declare(ptr %tb, !132, !DIExpression(), !231)
  %t180 = alloca i64, align 8, !dbg !232
  %call181 = call i64 @count_awaits_in_expr(i64 %call178), !dbg !232
  store i64 %call181, ptr %t180, align 8, !dbg !232, !tbaa !6
    #dbg_declare(ptr %t180, !133, !DIExpression(), !233)
  %t182 = load i64, ptr %t180, align 8, !dbg !234, !tbaa !6
  %call183 = call i64 @count_awaits_in_block(i64 %call179), !dbg !234
  %add184 = add i64 %t182, %call183, !dbg !234
  store i64 %add184, ptr %t180, align 8, !dbg !234, !tbaa !6
  %call185 = call i64 @IfExpr.__field_get_else_branch(i64 %payload177), !dbg !235
  %eb_opt = alloca i64, align 8, !dbg !235
  store i64 %call185, ptr %eb_opt, align 8, !dbg !235
    #dbg_declare(ptr %eb_opt, !134, !DIExpression(), !236)
  %match.res186 = alloca i64, align 8, !dbg !235
  store i64 0, ptr %match.res186, align 8, !dbg !235
  %tag187 = and i64 %call185, 255, !dbg !235
  %tag.val190 = call i64 @Option.Some(), !dbg !235
  %match.cmp191 = icmp eq i64 %tag187, %tag.val190, !dbg !235
  br i1 %match.cmp191, label %match.arm189, label %match.next192, !dbg !235

match.next176:                                    ; preds = %match.next154
  %match.cmp203 = icmp eq i64 %tag, 17, !dbg !237
  br i1 %match.cmp203, label %match.arm202, label %match.next204, !dbg !237

match.end188:                                     ; preds = %match.arm197, %match.next192, %match.arm189
  %match.val200 = load i64, ptr %match.res186, align 8, !dbg !238
  %t201 = load i64, ptr %t180, align 8, !dbg !237, !tbaa !6
  ret i64 %t201, !dbg !237

match.arm189:                                     ; preds = %match.arm174
  %payload193 = ashr i64 %call185, 8, !dbg !235
  %t194 = load i64, ptr %t180, align 8, !dbg !238, !tbaa !6
  %call195 = call i64 @count_awaits_in_expr(i64 %payload193), !dbg !238
  %add196 = add i64 %t194, %call195, !dbg !238
  store i64 %add196, ptr %t180, align 8, !dbg !238, !tbaa !6
  store i64 %add196, ptr %match.res186, align 8, !dbg !238
  br label %match.end188, !dbg !238

match.next192:                                    ; preds = %match.arm174
  %tag.val198 = call i64 @Option.None(), !dbg !238
  %match.cmp199 = icmp eq i64 %tag187, %tag.val198, !dbg !238
  br i1 %match.cmp199, label %match.arm197, label %match.end188, !dbg !238

match.arm197:                                     ; preds = %match.next192
  br label %match.end188, !dbg !238

match.arm202:                                     ; preds = %match.next176
  %payload205 = ashr i64 %e1, 8, !dbg !237
  %call206 = call i64 @MatchExpr.__field_get_subject(i64 %payload205), !dbg !239
  %subj = alloca i64, align 8, !dbg !239
  store i64 %call206, ptr %subj, align 8, !dbg !239
    #dbg_declare(ptr %subj, !135, !DIExpression(), !240)
  %t207 = alloca i64, align 8, !dbg !241
  %call208 = call i64 @count_awaits_in_expr(i64 %call206), !dbg !241
  store i64 %call208, ptr %t207, align 8, !dbg !241, !tbaa !6
    #dbg_declare(ptr %t207, !136, !DIExpression(), !242)
  %call209 = call i64 @MatchExpr.__field_get_arms(i64 %payload205), !dbg !243
  %arms = alloca i64, align 8, !dbg !243
  store i64 %call209, ptr %arms, align 8, !dbg !243
    #dbg_declare(ptr %arms, !137, !DIExpression(), !244)
  %len210 = call i64 @List.len(i64 %call209), !dbg !245
  %__iter_i211 = alloca i64, align 8, !dbg !245
  %a212 = alloca i64, align 8, !dbg !245
  store i64 0, ptr %__iter_i211, align 8, !dbg !245
  br label %iter.cond213, !dbg !245

match.next204:                                    ; preds = %match.next176
  %match.cmp230 = icmp eq i64 %tag, 18, !dbg !246
  br i1 %match.cmp230, label %match.arm229, label %match.next231, !dbg !246

iter.cond213:                                     ; preds = %iter.inc215, %match.arm202
  %i217 = load i64, ptr %__iter_i211, align 8, !dbg !245
  %cmp218 = icmp slt i64 %i217, %len210, !dbg !245
  br i1 %cmp218, label %iter.body214, label %iter.end216, !dbg !245

iter.body214:                                     ; preds = %iter.cond213
  %i.cur219 = load i64, ptr %__iter_i211, align 8, !dbg !245
  %elem220 = call i64 @List.__index(i64 %call209, i64 %i.cur219), !dbg !245
  store i64 %elem220, ptr %a212, align 8, !dbg !245
  %a221 = load i64, ptr %a212, align 8, !dbg !247, !tbaa !6
  %call222 = call i64 @MatchArm.__field_get_body(i64 %a221), !dbg !247
  %ab = alloca i64, align 8, !dbg !247
  store i64 %call222, ptr %ab, align 8, !dbg !247
    #dbg_declare(ptr %ab, !138, !DIExpression(), !248)
  %t223 = load i64, ptr %t207, align 8, !dbg !249, !tbaa !6
  %call224 = call i64 @count_awaits_in_expr(i64 %call222), !dbg !249
  %add225 = add i64 %t223, %call224, !dbg !249
  store i64 %add225, ptr %t207, align 8, !dbg !249, !tbaa !6
  br label %iter.inc215, !dbg !249

iter.inc215:                                      ; preds = %iter.body214
  %i.inc226 = load i64, ptr %__iter_i211, align 8, !dbg !249
  %i.next227 = add i64 %i.inc226, 1, !dbg !249
  store i64 %i.next227, ptr %__iter_i211, align 8, !dbg !249
  br label %iter.cond213, !dbg !249

iter.end216:                                      ; preds = %iter.cond213
  %t228 = load i64, ptr %t207, align 8, !dbg !246, !tbaa !6
  ret i64 %t228, !dbg !246

match.arm229:                                     ; preds = %match.next204
  %payload232 = ashr i64 %e1, 8, !dbg !246
  %call233 = call i64 @count_awaits_in_block(i64 %payload232), !dbg !250
  ret i64 %call233, !dbg !250

match.next231:                                    ; preds = %match.next204
  %match.cmp235 = icmp eq i64 %tag, 19, !dbg !250
  br i1 %match.cmp235, label %match.arm234, label %match.next236, !dbg !250

match.arm234:                                     ; preds = %match.next231
  %payload237 = ashr i64 %e1, 8, !dbg !250
  %call238 = call i64 @RangeExpr.__field_get_start(i64 %payload237), !dbg !251
  %rs_ = alloca i64, align 8, !dbg !251
  store i64 %call238, ptr %rs_, align 8, !dbg !251
    #dbg_declare(ptr %rs_, !139, !DIExpression(), !252)
  %call239 = call i64 @RangeExpr.__field_get_end(i64 %payload237), !dbg !253
  %re = alloca i64, align 8, !dbg !253
  store i64 %call239, ptr %re, align 8, !dbg !253
    #dbg_declare(ptr %re, !140, !DIExpression(), !254)
  %call240 = call i64 @count_awaits_in_expr(i64 %call238), !dbg !255
  %call241 = call i64 @count_awaits_in_expr(i64 %call239), !dbg !255
  %add242 = add i64 %call240, %call241, !dbg !255
  ret i64 %add242, !dbg !255

match.next236:                                    ; preds = %match.next231
  %match.cmp244 = icmp eq i64 %tag, 22, !dbg !255
  br i1 %match.cmp244, label %match.arm243, label %match.next245, !dbg !255

match.arm243:                                     ; preds = %match.next236
  %payload246 = ashr i64 %e1, 8, !dbg !255
  %call247 = call i64 @UnsafeExpr.__field_get_body(i64 %payload246), !dbg !256
  %ub = alloca i64, align 8, !dbg !256
  store i64 %call247, ptr %ub, align 8, !dbg !256
    #dbg_declare(ptr %ub, !141, !DIExpression(), !257)
  %call248 = call i64 @count_awaits_in_block(i64 %call247), !dbg !258
  ret i64 %call248, !dbg !258

match.next245:                                    ; preds = %match.next236
  %match.cmp250 = icmp eq i64 %tag, 21, !dbg !258
  br i1 %match.cmp250, label %match.arm249, label %match.next251, !dbg !258

match.arm249:                                     ; preds = %match.next245
  %payload252 = ashr i64 %e1, 8, !dbg !258
  %call253 = call i64 @SpreadExpr.__field_get_x(i64 %payload252), !dbg !259
  %x254 = alloca i64, align 8, !dbg !259
  store i64 %call253, ptr %x254, align 8, !dbg !259
    #dbg_declare(ptr %x254, !142, !DIExpression(), !260)
  %call255 = call i64 @count_awaits_in_expr(i64 %call253), !dbg !261
  ret i64 %call255, !dbg !261

match.next251:                                    ; preds = %match.next245
  %match.cmp257 = icmp eq i64 %tag, 20, !dbg !261
  br i1 %match.cmp257, label %match.arm256, label %match.next258, !dbg !261

match.arm256:                                     ; preds = %match.next251
  %payload259 = ashr i64 %e1, 8, !dbg !261
  ret i64 0, !dbg !262

match.next258:                                    ; preds = %match.next251
  %match.cmp261 = icmp eq i64 %tag, 0, !dbg !262
  br i1 %match.cmp261, label %match.arm260, label %match.next262, !dbg !262

match.arm260:                                     ; preds = %match.next258
  %payload263 = ashr i64 %e1, 8, !dbg !262
  ret i64 0, !dbg !263

match.next262:                                    ; preds = %match.next258
  %match.cmp265 = icmp eq i64 %tag, 1, !dbg !263
  br i1 %match.cmp265, label %match.arm264, label %match.next266, !dbg !263

match.arm264:                                     ; preds = %match.next262
  %payload267 = ashr i64 %e1, 8, !dbg !263
  ret i64 0, !dbg !264

match.next266:                                    ; preds = %match.next262
  %match.cmp269 = icmp eq i64 %tag, 2, !dbg !264
  br i1 %match.cmp269, label %match.arm268, label %match.next270, !dbg !264

match.arm268:                                     ; preds = %match.next266
  %payload271 = ashr i64 %e1, 8, !dbg !264
  ret i64 0, !dbg !265

match.next270:                                    ; preds = %match.next266
  %match.cmp273 = icmp eq i64 %tag, 3, !dbg !265
  br i1 %match.cmp273, label %match.arm272, label %match.next274, !dbg !265

match.arm272:                                     ; preds = %match.next270
  %payload275 = ashr i64 %e1, 8, !dbg !265
  ret i64 0, !dbg !266

match.next274:                                    ; preds = %match.next270
  %match.cmp277 = icmp eq i64 %tag, 24, !dbg !266
  br i1 %match.cmp277, label %match.arm276, label %match.next278, !dbg !266

match.arm276:                                     ; preds = %match.next274
  %payload279 = ashr i64 %e1, 8, !dbg !266
  %call280 = call i64 @InterpStrExpr.__field_get_exprs(i64 %payload279), !dbg !267
  %exprs = alloca i64, align 8, !dbg !267
  store i64 %call280, ptr %exprs, align 8, !dbg !267
    #dbg_declare(ptr %exprs, !143, !DIExpression(), !268)
  %call281 = call i64 @List.len(i64 %call280), !dbg !269
  %n = alloca i64, align 8, !dbg !269
  store i64 %call281, ptr %n, align 8, !dbg !269
    #dbg_declare(ptr %n, !144, !DIExpression(), !270)
  %total = alloca i64, align 8, !dbg !271
  store i64 0, ptr %total, align 8, !dbg !271, !tbaa !6
    #dbg_declare(ptr %total, !145, !DIExpression(), !272)
  %i282 = alloca i64, align 8, !dbg !273
  store i64 0, ptr %i282, align 8, !dbg !273, !tbaa !6
    #dbg_declare(ptr %i282, !146, !DIExpression(), !274)
  br label %while.cond, !dbg !275

match.next278:                                    ; preds = %match.next274
  %match.cmp294 = icmp eq i64 %tag, 4, !dbg !276
  br i1 %match.cmp294, label %match.arm293, label %match.end, !dbg !276

while.cond:                                       ; preds = %while.body, %match.arm276
  %i283 = load i64, ptr %i282, align 8, !dbg !275, !tbaa !6
  %lt = icmp slt i64 %i283, %call281, !dbg !275
  %lt.i64 = zext i1 %lt to i64, !dbg !275
  %cond284 = trunc i64 %lt.i64 to i1, !dbg !275
  br i1 %cond284, label %while.body, label %while.end, !dbg !275

while.body:                                       ; preds = %while.cond
  %i285 = load i64, ptr %i282, align 8, !dbg !277, !tbaa !6
  %idx286 = call i64 @List.__index(i64 %call280, i64 %i285), !dbg !277
  %e2 = alloca i64, align 8, !dbg !277
  store i64 %idx286, ptr %e2, align 8, !dbg !277
    #dbg_declare(ptr %e2, !147, !DIExpression(), !278)
  %total287 = load i64, ptr %total, align 8, !dbg !279, !tbaa !6
  %call288 = call i64 @count_awaits_in_expr(i64 %idx286), !dbg !279
  %add289 = add i64 %total287, %call288, !dbg !279
  store i64 %add289, ptr %total, align 8, !dbg !279, !tbaa !6
  %i290 = load i64, ptr %i282, align 8, !dbg !280, !tbaa !6
  %add291 = add i64 %i290, 1, !dbg !280
  store i64 %add291, ptr %i282, align 8, !dbg !280, !tbaa !6
  br label %while.cond, !dbg !280

while.end:                                        ; preds = %while.cond
  %total292 = load i64, ptr %total, align 8, !dbg !276, !tbaa !6
  ret i64 %total292, !dbg !276

match.arm293:                                     ; preds = %match.next278
  %payload295 = ashr i64 %e1, 8, !dbg !276
  ret i64 0, !dbg !148
}

declare i64 @ReturnStmt.__field_get_value(i64)

declare i64 @Option.Some()

declare i64 @Option.None()

declare i64 @AssignStmt.__field_get_target(i64)

declare i64 @AssignStmt.__field_get_value(i64)

declare i64 @VarDeclStmt.__field_get_value(i64)

declare i64 @ConstDeclStmt.__field_get_value(i64)

declare i64 @ForStmt.__field_get_iter(i64)

declare i64 @ForIter.__field_get_expr(i64)

declare i64 @ForStmt.__field_get_range(i64)

declare i64 @ForRange.__field_get_start(i64)

declare i64 @ForRange.__field_get_end(i64)

declare i64 @ForStmt.__field_get_cond(i64)

declare i64 @ForStmt.__field_get_body(i64)

declare i64 @DeferStmt.__field_get_call(i64)

declare i64 @ErrdeferStmt.__field_get_call(i64)

declare i64 @BinaryExpr.__field_get_left(i64)

declare i64 @BinaryExpr.__field_get_right(i64)

declare i64 @UnaryExpr.__field_get_x(i64)

declare i64 @CallExpr.__field_get_func(i64)

declare i64 @CallExpr.__field_get_args(i64)

declare i64 @FieldExpr.__field_get_x(i64)

declare i64 @IndexExpr.__field_get_x(i64)

declare i64 @IndexExpr.__field_get_index(i64)

declare i64 @SliceExpr.__field_get_x(i64)

declare i64 @SliceExpr.__field_get_low(i64)

declare i64 @SliceExpr.__field_get_high(i64)

declare i64 @BitSliceExpr.__field_get_x(i64)

declare i64 @BitSliceExpr.__field_get_hi(i64)

declare i64 @BitSliceExpr.__field_get_lo(i64)

declare i64 @PropagateExpr.__field_get_x(i64)

declare i64 @FallbackExpr.__field_get_x(i64)

declare i64 @FallbackExpr.__field_get_default(i64)

declare i64 @StructLitExpr.__field_get_fields(i64)

declare i64 @FieldInit.__field_get_value(i64)

declare i64 @StructLitExpr.__field_get_spread(i64)

declare i64 @ArrayLitExpr.__field_get_elems(i64)

declare i64 @IfExpr.__field_get_cond(i64)

declare i64 @IfExpr.__field_get_then_block(i64)

declare i64 @IfExpr.__field_get_else_branch(i64)

declare i64 @MatchExpr.__field_get_subject(i64)

declare i64 @MatchExpr.__field_get_arms(i64)

declare i64 @MatchArm.__field_get_body(i64)

declare i64 @RangeExpr.__field_get_start(i64)

declare i64 @RangeExpr.__field_get_end(i64)

declare i64 @UnsafeExpr.__field_get_body(i64)

declare i64 @SpreadExpr.__field_get_x(i64)

declare i64 @InterpStrExpr.__field_get_exprs(i64)

define i64 @frame_struct_name(i64 %0) !dbg !281 {
entry:
  %fn_name = alloca i64, align 8, !dbg !148
  store i64 %0, ptr %fn_name, align 8, !dbg !148
  %fn_name1 = load i64, ptr %fn_name, align 8, !dbg !282, !tbaa !6
  %concat = call i64 @__vela_string_concat(i64 %fn_name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !282
  ret i64 %concat, !dbg !282
}

declare i64 @__vela_string_concat(i64, i64)

define i64 @ctor_fn_name(i64 %0) !dbg !283 {
entry:
  %fn_name = alloca i64, align 8, !dbg !282
  store i64 %0, ptr %fn_name, align 8, !dbg !282
  %fn_name1 = load i64, ptr %fn_name, align 8, !dbg !284, !tbaa !6
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %fn_name1), !dbg !284
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !284
  ret i64 %concat2, !dbg !284
}

define i64 @poll_fn_name(i64 %0) !dbg !285 {
entry:
  %fn_name = alloca i64, align 8, !dbg !284
  store i64 %0, ptr %fn_name, align 8, !dbg !284
  %fn_name1 = load i64, ptr %fn_name, align 8, !dbg !286, !tbaa !6
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %fn_name1), !dbg !286
  ret i64 %concat, !dbg !286
}

define internal i64 @pollable_field_name(i64 %0) !dbg !287 {
entry:
  %idx = alloca i64, align 8, !dbg !286
  store i64 %0, ptr %idx, align 8, !dbg !286
  %idx1 = load i64, ptr %idx, align 8, !dbg !288, !tbaa !6
  %istr = call i64 @__vela_i64_to_string(i64 %idx1), !dbg !288
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %istr), !dbg !288
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !288
  ret i64 %concat2, !dbg !288
}

declare i64 @__vela_i64_to_string(i64)

define internal i64 @arg_field_name(i64 %0) !dbg !289 {
entry:
  %param_name = alloca i64, align 8, !dbg !288
  store i64 %0, ptr %param_name, align 8, !dbg !288
  %param_name1 = load i64, ptr %param_name, align 8, !dbg !290, !tbaa !6
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %param_name1), !dbg !290
  ret i64 %concat, !dbg !290
}

define internal i64 @build_frame_struct(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !291 {
entry:
  %fn_name = alloca i64, align 8, !dbg !290
  store i64 %0, ptr %fn_name, align 8, !dbg !290
  %fd = alloca i64, align 8, !dbg !290
  store i64 %1, ptr %fd, align 8, !dbg !290
  %await_count = alloca i64, align 8, !dbg !290
  store i64 %2, ptr %await_count, align 8, !dbg !290
  %pos = alloca i64, align 8, !dbg !290
  store i64 %3, ptr %pos, align 8, !dbg !290
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !299
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !299
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !299
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !299
  %shl = shl i64 %struct.i64, 8, !dbg !299
  %enum = or i64 %shl, 0, !dbg !299
  %sm_ty = alloca i64, align 8, !dbg !299
  store i64 %enum, ptr %sm_ty, align 8, !dbg !299
    #dbg_declare(ptr %sm_ty, !293, !DIExpression(), !300)
  %fields = alloca i64, align 8, !dbg !301
  %call = call i64 @List.new(), !dbg !301
  store i64 %call, ptr %fields, align 8, !dbg !301, !tbaa !6
    #dbg_declare(ptr %fields, !294, !DIExpression(), !302)
  %fields1 = load i64, ptr %fields, align 8, !dbg !301, !tbaa !6
  %struct2 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !301
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct2, i32 0, i32 0, !dbg !301
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %field3, align 8, !dbg !301
  %pos4 = load i64, ptr %pos, align 8, !dbg !301, !tbaa !6
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct2, i32 0, i32 1, !dbg !301
  store i64 %pos4, ptr %field5, align 8, !dbg !301
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct2, i32 0, i32 2, !dbg !301
  store i64 %enum, ptr %field6, align 8, !dbg !301
  %struct.i647 = ptrtoint ptr %struct2 to i64, !dbg !301
  %call8 = call i64 @List.push(i64 %fields1, i64 %struct.i647), !dbg !301
  %fd9 = load i64, ptr %fd, align 8, !dbg !303, !tbaa !6
  %call10 = call i64 @FnDecl.__field_get_params(i64 %fd9), !dbg !303
  %params = alloca i64, align 8, !dbg !303
  store i64 %call10, ptr %params, align 8, !dbg !303
    #dbg_declare(ptr %params, !295, !DIExpression(), !304)
  %len = call i64 @List.len(i64 %call10), !dbg !305
  %__iter_i = alloca i64, align 8, !dbg !305
  %p = alloca i64, align 8, !dbg !305
  store i64 0, ptr %__iter_i, align 8, !dbg !305
  br label %iter.cond, !dbg !305

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !305
  %cmp = icmp slt i64 %i, %len, !dbg !305
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !305

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !305
  %elem = call i64 @List.__index(i64 %call10, i64 %i.cur), !dbg !305
  store i64 %elem, ptr %p, align 8, !dbg !305
  %p11 = load i64, ptr %p, align 8, !dbg !306, !tbaa !6
  %call12 = call i64 @Param.__field_get_name(i64 %p11), !dbg !306
  %pname = alloca i64, align 8, !dbg !306
  store i64 %call12, ptr %pname, align 8, !dbg !306
    #dbg_declare(ptr %pname, !296, !DIExpression(), !307)
  %p13 = load i64, ptr %p, align 8, !dbg !308, !tbaa !6
  %call14 = call i64 @Param.__field_get_pos(i64 %p13), !dbg !308
  %ppos = alloca i64, align 8, !dbg !308
  store i64 %call14, ptr %ppos, align 8, !dbg !308
    #dbg_declare(ptr %ppos, !297, !DIExpression(), !309)
  %fields15 = load i64, ptr %fields, align 8, !dbg !308, !tbaa !6
  %struct16 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !308
  %call17 = call i64 @arg_field_name(i64 %call12), !dbg !308
  %field18 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct16, i32 0, i32 0, !dbg !308
  store i64 %call17, ptr %field18, align 8, !dbg !308
  %field19 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct16, i32 0, i32 1, !dbg !308
  store i64 %call14, ptr %field19, align 8, !dbg !308
  %TYPE_I64 = load i64, ptr @TYPE_I64, align 8, !dbg !308, !tbaa !6
  %field20 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct16, i32 0, i32 2, !dbg !308
  store i64 %TYPE_I64, ptr %field20, align 8, !dbg !308
  %struct.i6421 = ptrtoint ptr %struct16 to i64, !dbg !308
  %call22 = call i64 @List.push(i64 %fields15, i64 %struct.i6421), !dbg !308
  br label %iter.inc, !dbg !308

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !308
  %i.next = add i64 %i.inc, 1, !dbg !308
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !308
  br label %iter.cond, !dbg !308

iter.end:                                         ; preds = %iter.cond
  %i23 = alloca i64, align 8, !dbg !310
  store i64 0, ptr %i23, align 8, !dbg !310, !tbaa !6
    #dbg_declare(ptr %i23, !298, !DIExpression(), !311)
  br label %while.cond, !dbg !312

while.cond:                                       ; preds = %while.body, %iter.end
  %i24 = load i64, ptr %i23, align 8, !dbg !312, !tbaa !6
  %await_count25 = load i64, ptr %await_count, align 8, !dbg !312, !tbaa !6
  %lt = icmp slt i64 %i24, %await_count25, !dbg !312
  %lt.i64 = zext i1 %lt to i64, !dbg !312
  %cond = trunc i64 %lt.i64 to i1, !dbg !312
  br i1 %cond, label %while.body, label %while.end, !dbg !312

while.body:                                       ; preds = %while.cond
  %fields26 = load i64, ptr %fields, align 8, !dbg !312, !tbaa !6
  %struct27 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !312
  %i28 = load i64, ptr %i23, align 8, !dbg !312, !tbaa !6
  %call29 = call i64 @pollable_field_name(i64 %i28), !dbg !312
  %field30 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct27, i32 0, i32 0, !dbg !312
  store i64 %call29, ptr %field30, align 8, !dbg !312
  %pos31 = load i64, ptr %pos, align 8, !dbg !312, !tbaa !6
  %field32 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct27, i32 0, i32 1, !dbg !312
  store i64 %pos31, ptr %field32, align 8, !dbg !312
  %TYPE_I6433 = load i64, ptr @TYPE_I64, align 8, !dbg !312, !tbaa !6
  %field34 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct27, i32 0, i32 2, !dbg !312
  store i64 %TYPE_I6433, ptr %field34, align 8, !dbg !312
  %struct.i6435 = ptrtoint ptr %struct27 to i64, !dbg !312
  %call36 = call i64 @List.push(i64 %fields26, i64 %struct.i6435), !dbg !312
  %i37 = load i64, ptr %i23, align 8, !dbg !313, !tbaa !6
  %add = add i64 %i37, 1, !dbg !313
  store i64 %add, ptr %i23, align 8, !dbg !313, !tbaa !6
  br label %while.cond, !dbg !313

while.end:                                        ; preds = %while.cond
  %fields38 = load i64, ptr %fields, align 8, !dbg !313, !tbaa !6
  %struct39 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !313
  %field40 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct39, i32 0, i32 0, !dbg !313
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %field40, align 8, !dbg !313
  %pos41 = load i64, ptr %pos, align 8, !dbg !313, !tbaa !6
  %field42 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct39, i32 0, i32 1, !dbg !313
  store i64 %pos41, ptr %field42, align 8, !dbg !313
  %TYPE_I6443 = load i64, ptr @TYPE_I64, align 8, !dbg !313, !tbaa !6
  %field44 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct39, i32 0, i32 2, !dbg !313
  store i64 %TYPE_I6443, ptr %field44, align 8, !dbg !313
  %struct.i6445 = ptrtoint ptr %struct39 to i64, !dbg !313
  %call46 = call i64 @List.push(i64 %fields38, i64 %struct.i6445), !dbg !313
  %struct47 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !314
  %fn_name48 = load i64, ptr %fn_name, align 8, !dbg !314, !tbaa !6
  %call49 = call i64 @frame_struct_name(i64 %fn_name48), !dbg !314
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct47, i32 0, i32 0, !dbg !314
  store i64 %call49, ptr %field50, align 8, !dbg !314
  %pos51 = load i64, ptr %pos, align 8, !dbg !314, !tbaa !6
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct47, i32 0, i32 1, !dbg !314
  store i64 %pos51, ptr %field52, align 8, !dbg !314
  %fields53 = load i64, ptr %fields, align 8, !dbg !314, !tbaa !6
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct47, i32 0, i32 2, !dbg !314
  store i64 %fields53, ptr %field54, align 8, !dbg !314
  %call55 = call i64 @List.new(), !dbg !314
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct47, i32 0, i32 3, !dbg !314
  store i64 %call55, ptr %field56, align 8, !dbg !314
  %fd57 = load i64, ptr %fd, align 8, !dbg !314, !tbaa !6
  %call58 = call i64 @FnDecl.__field_get_is_pub(i64 %fd57), !dbg !314
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct47, i32 0, i32 4, !dbg !314
  store i64 %call58, ptr %field59, align 8, !dbg !314
  %struct.i6460 = ptrtoint ptr %struct47 to i64, !dbg !314
  %shl61 = shl i64 %struct.i6460, 8, !dbg !314
  %enum62 = or i64 %shl61, 1, !dbg !314
  ret i64 %enum62, !dbg !314
}

declare i64 @List.push(i64, i64)

declare i64 @FnDecl.__field_get_params(i64)

declare i64 @Param.__field_get_name(i64)

declare i64 @Param.__field_get_pos(i64)

declare i64 @FnDecl.__field_get_is_pub(i64)

define internal i64 @build_ctor_fn(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !315 {
entry:
  %ctx = alloca i64, align 8, !dbg !314
  store i64 %0, ptr %ctx, align 8, !dbg !314
  %fn_name = alloca i64, align 8, !dbg !314
  store i64 %1, ptr %fn_name, align 8, !dbg !314
  %fd = alloca i64, align 8, !dbg !314
  store i64 %2, ptr %fd, align 8, !dbg !314
  %await_count = alloca i64, align 8, !dbg !314
  store i64 %3, ptr %await_count, align 8, !dbg !314
  %fn_name1 = load i64, ptr %fn_name, align 8, !dbg !339, !tbaa !6
  %call = call i64 @frame_struct_name(i64 %fn_name1), !dbg !339
  %frame_name = alloca i64, align 8, !dbg !339
  store i64 %call, ptr %frame_name, align 8, !dbg !339
    #dbg_declare(ptr %frame_name, !317, !DIExpression(), !340)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !341
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !341
  store i64 %call, ptr %field, align 8, !dbg !341
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !341
  %shl = shl i64 %struct.i64, 8, !dbg !341
  %enum = or i64 %shl, 0, !dbg !341
  %frame_ty = alloca i64, align 8, !dbg !341
  store i64 %enum, ptr %frame_ty, align 8, !dbg !341
    #dbg_declare(ptr %frame_ty, !318, !DIExpression(), !342)
  %fd2 = load i64, ptr %fd, align 8, !dbg !343, !tbaa !6
  %call3 = call i64 @FnDecl.__field_get_pos(i64 %fd2), !dbg !343
  %pos = alloca i64, align 8, !dbg !343
  store i64 %call3, ptr %pos, align 8, !dbg !343
    #dbg_declare(ptr %pos, !319, !DIExpression(), !344)
  %fd4 = load i64, ptr %fd, align 8, !dbg !345, !tbaa !6
  %call5 = call i64 @FnDecl.__field_get_params(i64 %fd4), !dbg !345
  %fd_params = alloca i64, align 8, !dbg !345
  store i64 %call5, ptr %fd_params, align 8, !dbg !345
    #dbg_declare(ptr %fd_params, !320, !DIExpression(), !346)
  %fd6 = load i64, ptr %fd, align 8, !dbg !347, !tbaa !6
  %call7 = call i64 @FnDecl.__field_get_is_pub(i64 %fd6), !dbg !347
  %fd_is_pub = alloca i64, align 8, !dbg !347
  store i64 %call7, ptr %fd_is_pub, align 8, !dbg !347
    #dbg_declare(ptr %fd_is_pub, !321, !DIExpression(), !348)
  %params = alloca i64, align 8, !dbg !349
  %call8 = call i64 @List.new(), !dbg !349
  store i64 %call8, ptr %params, align 8, !dbg !349, !tbaa !6
    #dbg_declare(ptr %params, !322, !DIExpression(), !350)
  %len = call i64 @List.len(i64 %call5), !dbg !351
  %__iter_i = alloca i64, align 8, !dbg !351
  %p = alloca i64, align 8, !dbg !351
  store i64 0, ptr %__iter_i, align 8, !dbg !351
  br label %iter.cond, !dbg !351

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !351
  %cmp = icmp slt i64 %i, %len, !dbg !351
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !351

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !351
  %elem = call i64 @List.__index(i64 %call5, i64 %i.cur), !dbg !351
  store i64 %elem, ptr %p, align 8, !dbg !351
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !352, !tbaa !6
  %call10 = call i64 @AsyncLowerCtx.gen_id(i64 %ctx9), !dbg !352
  %pid = alloca i64, align 8, !dbg !352
  store i64 %call10, ptr %pid, align 8, !dbg !352
    #dbg_declare(ptr %pid, !323, !DIExpression(), !353)
  %p11 = load i64, ptr %p, align 8, !dbg !354, !tbaa !6
  %call12 = call i64 @Param.__field_get_name(i64 %p11), !dbg !354
  %pname = alloca i64, align 8, !dbg !354
  store i64 %call12, ptr %pname, align 8, !dbg !354
    #dbg_declare(ptr %pname, !324, !DIExpression(), !355)
  %p13 = load i64, ptr %p, align 8, !dbg !356, !tbaa !6
  %call14 = call i64 @Param.__field_get_pos(i64 %p13), !dbg !356
  %ppos = alloca i64, align 8, !dbg !356
  store i64 %call14, ptr %ppos, align 8, !dbg !356
    #dbg_declare(ptr %ppos, !325, !DIExpression(), !357)
  %params15 = load i64, ptr %params, align 8, !dbg !356, !tbaa !6
  %struct16 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !356
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 0, !dbg !356
  store i64 %call12, ptr %field17, align 8, !dbg !356
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 1, !dbg !356
  store i64 %call10, ptr %field18, align 8, !dbg !356
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 2, !dbg !356
  store i64 %call14, ptr %field19, align 8, !dbg !356
  %TYPE_I64 = load i64, ptr @TYPE_I64, align 8, !dbg !356, !tbaa !6
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct16, i32 0, i32 3, !dbg !356
  store i64 %TYPE_I64, ptr %field20, align 8, !dbg !356
  %struct.i6421 = ptrtoint ptr %struct16 to i64, !dbg !356
  %call22 = call i64 @List.push(i64 %params15, i64 %struct.i6421), !dbg !356
  br label %iter.inc, !dbg !356

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !356
  %i.next = add i64 %i.inc, 1, !dbg !356
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !356
  br label %iter.cond, !dbg !356

iter.end:                                         ; preds = %iter.cond
  %field_inits = alloca i64, align 8, !dbg !358
  %call23 = call i64 @List.new(), !dbg !358
  store i64 %call23, ptr %field_inits, align 8, !dbg !358, !tbaa !6
    #dbg_declare(ptr %field_inits, !326, !DIExpression(), !359)
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !360, !tbaa !6
  %call25 = call i64 @AsyncLowerCtx.gen_id(i64 %ctx24), !dbg !360
  %struct26 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !360
  %field27 = getelementptr inbounds nuw { i64 }, ptr %struct26, i32 0, i32 0, !dbg !360
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %field27, align 8, !dbg !360
  %struct.i6428 = ptrtoint ptr %struct26 to i64, !dbg !360
  %shl29 = shl i64 %struct.i6428, 8, !dbg !360
  %enum30 = or i64 %shl29, 0, !dbg !360
  %call31 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %call25, i64 %enum30, i64 %call3), !dbg !360
  %sm_callee = alloca i64, align 8, !dbg !360
  store i64 %call31, ptr %sm_callee, align 8, !dbg !360
    #dbg_declare(ptr %sm_callee, !327, !DIExpression(), !361)
  %struct32 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !362
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 0, !dbg !362
  store i64 %call31, ptr %field33, align 8, !dbg !362
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 1, !dbg !362
  store i64 %call3, ptr %field34, align 8, !dbg !362
  %call35 = call i64 @List.new(), !dbg !362
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 2, !dbg !362
  store i64 %call35, ptr %field36, align 8, !dbg !362
  %struct37 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !362
  %field38 = getelementptr inbounds nuw { i64 }, ptr %struct37, i32 0, i32 0, !dbg !362
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %field38, align 8, !dbg !362
  %struct.i6439 = ptrtoint ptr %struct37 to i64, !dbg !362
  %shl40 = shl i64 %struct.i6439, 8, !dbg !362
  %enum41 = or i64 %shl40, 0, !dbg !362
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 3, !dbg !362
  store i64 %enum41, ptr %field42, align 8, !dbg !362
  %struct.i6443 = ptrtoint ptr %struct32 to i64, !dbg !362
  %shl44 = shl i64 %struct.i6443, 8, !dbg !362
  %enum45 = or i64 %shl44, 7, !dbg !362
  %sm_call = alloca i64, align 8, !dbg !362
  store i64 %enum45, ptr %sm_call, align 8, !dbg !362
    #dbg_declare(ptr %sm_call, !328, !DIExpression(), !363)
  %field_inits46 = load i64, ptr %field_inits, align 8, !dbg !362, !tbaa !6
  %struct47 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !362
  %field48 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct47, i32 0, i32 0, !dbg !362
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %field48, align 8, !dbg !362
  %field49 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct47, i32 0, i32 1, !dbg !362
  store i64 %call3, ptr %field49, align 8, !dbg !362
  %field50 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct47, i32 0, i32 2, !dbg !362
  store i64 %enum45, ptr %field50, align 8, !dbg !362
  %struct.i6451 = ptrtoint ptr %struct47 to i64, !dbg !362
  %call52 = call i64 @List.push(i64 %field_inits46, i64 %struct.i6451), !dbg !362
  %pi = alloca i64, align 8, !dbg !364
  store i64 0, ptr %pi, align 8, !dbg !364, !tbaa !6
    #dbg_declare(ptr %pi, !329, !DIExpression(), !365)
  %len53 = call i64 @List.len(i64 %call5), !dbg !366
  %__iter_i54 = alloca i64, align 8, !dbg !366
  %p55 = alloca i64, align 8, !dbg !366
  store i64 0, ptr %__iter_i54, align 8, !dbg !366
  br label %iter.cond56, !dbg !366

iter.cond56:                                      ; preds = %iter.inc58, %iter.end
  %i60 = load i64, ptr %__iter_i54, align 8, !dbg !366
  %cmp61 = icmp slt i64 %i60, %len53, !dbg !366
  br i1 %cmp61, label %iter.body57, label %iter.end59, !dbg !366

iter.body57:                                      ; preds = %iter.cond56
  %i.cur62 = load i64, ptr %__iter_i54, align 8, !dbg !366
  %elem63 = call i64 @List.__index(i64 %call5, i64 %i.cur62), !dbg !366
  store i64 %elem63, ptr %p55, align 8, !dbg !366
  %p64 = load i64, ptr %p55, align 8, !dbg !367, !tbaa !6
  %call65 = call i64 @Param.__field_get_name(i64 %p64), !dbg !367
  %pname66 = alloca i64, align 8, !dbg !367
  store i64 %call65, ptr %pname66, align 8, !dbg !367
    #dbg_declare(ptr %pname66, !330, !DIExpression(), !368)
  %params67 = load i64, ptr %params, align 8, !dbg !369, !tbaa !6
  %pi68 = load i64, ptr %pi, align 8, !dbg !369, !tbaa !6
  %idx = call i64 @List.__index(i64 %params67, i64 %pi68), !dbg !369
  %param_entry = alloca i64, align 8, !dbg !369
  store i64 %idx, ptr %param_entry, align 8, !dbg !369
    #dbg_declare(ptr %param_entry, !331, !DIExpression(), !370)
  %call69 = call i64 @HirParam.__field_get_id(i64 %idx), !dbg !371
  %pid70 = alloca i64, align 8, !dbg !371
  store i64 %call69, ptr %pid70, align 8, !dbg !371
    #dbg_declare(ptr %pid70, !332, !DIExpression(), !372)
  %call71 = call i64 @HirParam.__field_get_pos(i64 %idx), !dbg !373
  %ppos72 = alloca i64, align 8, !dbg !373
  store i64 %call71, ptr %ppos72, align 8, !dbg !373
    #dbg_declare(ptr %ppos72, !333, !DIExpression(), !374)
  %TYPE_I6473 = load i64, ptr @TYPE_I64, align 8, !dbg !375, !tbaa !6
  %call74 = call i64 @hir_ident(i64 %call65, i64 %call69, i64 %TYPE_I6473, i64 %call71), !dbg !375
  %arg_ref = alloca i64, align 8, !dbg !375
  store i64 %call74, ptr %arg_ref, align 8, !dbg !375
    #dbg_declare(ptr %arg_ref, !334, !DIExpression(), !376)
  %field_inits75 = load i64, ptr %field_inits, align 8, !dbg !375, !tbaa !6
  %struct76 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !375
  %call77 = call i64 @arg_field_name(i64 %call65), !dbg !375
  %field78 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct76, i32 0, i32 0, !dbg !375
  store i64 %call77, ptr %field78, align 8, !dbg !375
  %field79 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct76, i32 0, i32 1, !dbg !375
  store i64 %call71, ptr %field79, align 8, !dbg !375
  %field80 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct76, i32 0, i32 2, !dbg !375
  store i64 %call74, ptr %field80, align 8, !dbg !375
  %struct.i6481 = ptrtoint ptr %struct76 to i64, !dbg !375
  %call82 = call i64 @List.push(i64 %field_inits75, i64 %struct.i6481), !dbg !375
  %pi83 = load i64, ptr %pi, align 8, !dbg !377, !tbaa !6
  %add = add i64 %pi83, 1, !dbg !377
  store i64 %add, ptr %pi, align 8, !dbg !377, !tbaa !6
  br label %iter.inc58, !dbg !377

iter.inc58:                                       ; preds = %iter.body57
  %i.inc84 = load i64, ptr %__iter_i54, align 8, !dbg !377
  %i.next85 = add i64 %i.inc84, 1, !dbg !377
  store i64 %i.next85, ptr %__iter_i54, align 8, !dbg !377
  br label %iter.cond56, !dbg !377

iter.end59:                                       ; preds = %iter.cond56
  %ai = alloca i64, align 8, !dbg !378
  store i64 0, ptr %ai, align 8, !dbg !378, !tbaa !6
    #dbg_declare(ptr %ai, !335, !DIExpression(), !379)
  br label %while.cond, !dbg !380

while.cond:                                       ; preds = %while.body, %iter.end59
  %ai86 = load i64, ptr %ai, align 8, !dbg !380, !tbaa !6
  %await_count87 = load i64, ptr %await_count, align 8, !dbg !380, !tbaa !6
  %lt = icmp slt i64 %ai86, %await_count87, !dbg !380
  %lt.i64 = zext i1 %lt to i64, !dbg !380
  %cond = trunc i64 %lt.i64 to i1, !dbg !380
  br i1 %cond, label %while.body, label %while.end, !dbg !380

while.body:                                       ; preds = %while.cond
  %field_inits88 = load i64, ptr %field_inits, align 8, !dbg !380, !tbaa !6
  %struct89 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !380
  %ai90 = load i64, ptr %ai, align 8, !dbg !380, !tbaa !6
  %call91 = call i64 @pollable_field_name(i64 %ai90), !dbg !380
  %field92 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct89, i32 0, i32 0, !dbg !380
  store i64 %call91, ptr %field92, align 8, !dbg !380
  %field93 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct89, i32 0, i32 1, !dbg !380
  store i64 %call3, ptr %field93, align 8, !dbg !380
  %TYPE_I6494 = load i64, ptr @TYPE_I64, align 8, !dbg !380, !tbaa !6
  %call95 = call i64 @hir_int_lit(i64 0, i64 %TYPE_I6494, i64 %call3), !dbg !380
  %field96 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct89, i32 0, i32 2, !dbg !380
  store i64 %call95, ptr %field96, align 8, !dbg !380
  %struct.i6497 = ptrtoint ptr %struct89 to i64, !dbg !380
  %call98 = call i64 @List.push(i64 %field_inits88, i64 %struct.i6497), !dbg !380
  %ai99 = load i64, ptr %ai, align 8, !dbg !381, !tbaa !6
  %add100 = add i64 %ai99, 1, !dbg !381
  store i64 %add100, ptr %ai, align 8, !dbg !381, !tbaa !6
  br label %while.cond, !dbg !381

while.end:                                        ; preds = %while.cond
  %field_inits101 = load i64, ptr %field_inits, align 8, !dbg !381, !tbaa !6
  %struct102 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !381
  %field103 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct102, i32 0, i32 0, !dbg !381
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %field103, align 8, !dbg !381
  %field104 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct102, i32 0, i32 1, !dbg !381
  store i64 %call3, ptr %field104, align 8, !dbg !381
  %TYPE_I64105 = load i64, ptr @TYPE_I64, align 8, !dbg !381, !tbaa !6
  %call106 = call i64 @hir_int_lit(i64 0, i64 %TYPE_I64105, i64 %call3), !dbg !381
  %field107 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct102, i32 0, i32 2, !dbg !381
  store i64 %call106, ptr %field107, align 8, !dbg !381
  %struct.i64108 = ptrtoint ptr %struct102 to i64, !dbg !381
  %call109 = call i64 @List.push(i64 %field_inits101, i64 %struct.i64108), !dbg !381
  %struct110 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !382
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct110, i32 0, i32 0, !dbg !382
  store i64 %call, ptr %field111, align 8, !dbg !382
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct110, i32 0, i32 1, !dbg !382
  store i64 %call3, ptr %field112, align 8, !dbg !382
  %field_inits113 = load i64, ptr %field_inits, align 8, !dbg !382, !tbaa !6
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct110, i32 0, i32 2, !dbg !382
  store i64 %field_inits113, ptr %field114, align 8, !dbg !382
  %field115 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct110, i32 0, i32 3, !dbg !382
  store i64 %enum, ptr %field115, align 8, !dbg !382
  %struct.i64116 = ptrtoint ptr %struct110 to i64, !dbg !382
  %shl117 = shl i64 %struct.i64116, 8, !dbg !382
  %enum118 = or i64 %shl117, 10, !dbg !382
  %struct_lit = alloca i64, align 8, !dbg !382
  store i64 %enum118, ptr %struct_lit, align 8, !dbg !382
    #dbg_declare(ptr %struct_lit, !336, !DIExpression(), !383)
  %body_stmts = alloca i64, align 8, !dbg !384
  %call119 = call i64 @List.new(), !dbg !384
  store i64 %call119, ptr %body_stmts, align 8, !dbg !384, !tbaa !6
    #dbg_declare(ptr %body_stmts, !337, !DIExpression(), !385)
  %body_stmts120 = load i64, ptr %body_stmts, align 8, !dbg !384, !tbaa !6
  %struct121 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !384
  %field122 = getelementptr inbounds nuw { i64, i64 }, ptr %struct121, i32 0, i32 0, !dbg !384
  store i64 %call3, ptr %field122, align 8, !dbg !384
  %tag = call i64 @Option.Some(), !dbg !384
  %shl123 = shl i64 %enum118, 8, !dbg !384
  %enum124 = or i64 %shl123, %tag, !dbg !384
  %field125 = getelementptr inbounds nuw { i64, i64 }, ptr %struct121, i32 0, i32 1, !dbg !384
  store i64 %enum124, ptr %field125, align 8, !dbg !384
  %struct.i64126 = ptrtoint ptr %struct121 to i64, !dbg !384
  %shl127 = shl i64 %struct.i64126, 8, !dbg !384
  %enum128 = or i64 %shl127, 4, !dbg !384
  %call129 = call i64 @List.push(i64 %body_stmts120, i64 %enum128), !dbg !384
  %struct130 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !386
  %field131 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct130, i32 0, i32 0, !dbg !386
  store i64 %call3, ptr %field131, align 8, !dbg !386
  %body_stmts132 = load i64, ptr %body_stmts, align 8, !dbg !386, !tbaa !6
  %field133 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct130, i32 0, i32 1, !dbg !386
  store i64 %body_stmts132, ptr %field133, align 8, !dbg !386
  %etag = call i64 @Option.None(), !dbg !386
  %field134 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct130, i32 0, i32 2, !dbg !386
  store i64 %etag, ptr %field134, align 8, !dbg !386
  %field135 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct130, i32 0, i32 3, !dbg !386
  store i64 %enum, ptr %field135, align 8, !dbg !386
  %struct.i64136 = ptrtoint ptr %struct130 to i64, !dbg !386
  %body = alloca i64, align 8, !dbg !386
  store i64 %struct.i64136, ptr %body, align 8, !dbg !386
    #dbg_declare(ptr %body, !338, !DIExpression(), !387)
  %struct137 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !388
  %fn_name138 = load i64, ptr %fn_name, align 8, !dbg !388, !tbaa !6
  %call139 = call i64 @ctor_fn_name(i64 %fn_name138), !dbg !388
  %field140 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct137, i32 0, i32 0, !dbg !388
  store i64 %call139, ptr %field140, align 8, !dbg !388
  %ctx141 = load i64, ptr %ctx, align 8, !dbg !388, !tbaa !6
  %call142 = call i64 @AsyncLowerCtx.gen_id(i64 %ctx141), !dbg !388
  %field143 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct137, i32 0, i32 1, !dbg !388
  store i64 %call142, ptr %field143, align 8, !dbg !388
  %field144 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct137, i32 0, i32 2, !dbg !388
  store i64 %call3, ptr %field144, align 8, !dbg !388
  %params145 = load i64, ptr %params, align 8, !dbg !388, !tbaa !6
  %field146 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct137, i32 0, i32 3, !dbg !388
  store i64 %params145, ptr %field146, align 8, !dbg !388
  %field147 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct137, i32 0, i32 4, !dbg !388
  store i64 %enum, ptr %field147, align 8, !dbg !388
  %field148 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct137, i32 0, i32 5, !dbg !388
  store i64 %struct.i64136, ptr %field148, align 8, !dbg !388
  %field149 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct137, i32 0, i32 6, !dbg !388
  store i64 %call7, ptr %field149, align 8, !dbg !388
  %field150 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct137, i32 0, i32 7, !dbg !388
  store i64 0, ptr %field150, align 8, !dbg !388
  %field151 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct137, i32 0, i32 8, !dbg !388
  store i64 %call, ptr %field151, align 8, !dbg !388
  %struct.i64152 = ptrtoint ptr %struct137 to i64, !dbg !388
  ret i64 %struct.i64152, !dbg !388
}

declare i64 @FnDecl.__field_get_pos(i64)

declare i64 @hir_ident(i64, i64, i64, i64)

declare i64 @HirParam.__field_get_id(i64)

declare i64 @HirParam.__field_get_pos(i64)

declare i64 @hir_int_lit(i64, i64, i64)

define internal i64 @build_poll_fn(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !389 {
entry:
  %ctx = alloca i64, align 8, !dbg !388
  store i64 %0, ptr %ctx, align 8, !dbg !388
  %fn_name = alloca i64, align 8, !dbg !388
  store i64 %1, ptr %fn_name, align 8, !dbg !388
  %fd = alloca i64, align 8, !dbg !388
  store i64 %2, ptr %fd, align 8, !dbg !388
  %await_count = alloca i64, align 8, !dbg !388
  store i64 %3, ptr %await_count, align 8, !dbg !388
  %fn_name1 = load i64, ptr %fn_name, align 8, !dbg !406, !tbaa !6
  %call = call i64 @frame_struct_name(i64 %fn_name1), !dbg !406
  %frame_name = alloca i64, align 8, !dbg !406
  store i64 %call, ptr %frame_name, align 8, !dbg !406
    #dbg_declare(ptr %frame_name, !391, !DIExpression(), !407)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !408
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !408
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !408
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !408
  %shl = shl i64 %struct.i64, 8, !dbg !408
  %enum = or i64 %shl, 0, !dbg !408
  %poll_result_ty = alloca i64, align 8, !dbg !408
  store i64 %enum, ptr %poll_result_ty, align 8, !dbg !408
    #dbg_declare(ptr %poll_result_ty, !392, !DIExpression(), !409)
  %fd2 = load i64, ptr %fd, align 8, !dbg !410, !tbaa !6
  %call3 = call i64 @FnDecl.__field_get_pos(i64 %fd2), !dbg !410
  %pos = alloca i64, align 8, !dbg !410
  store i64 %call3, ptr %pos, align 8, !dbg !410
    #dbg_declare(ptr %pos, !393, !DIExpression(), !411)
  %fd4 = load i64, ptr %fd, align 8, !dbg !412, !tbaa !6
  %call5 = call i64 @FnDecl.__field_get_is_pub(i64 %fd4), !dbg !412
  %fd_is_pub = alloca i64, align 8, !dbg !412
  store i64 %call5, ptr %fd_is_pub, align 8, !dbg !412
    #dbg_declare(ptr %fd_is_pub, !394, !DIExpression(), !413)
  %params = alloca i64, align 8, !dbg !414
  %call6 = call i64 @List.new(), !dbg !414
  store i64 %call6, ptr %params, align 8, !dbg !414, !tbaa !6
    #dbg_declare(ptr %params, !395, !DIExpression(), !415)
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !416, !tbaa !6
  %call8 = call i64 @AsyncLowerCtx.gen_id(i64 %ctx7), !dbg !416
  %frame_pid = alloca i64, align 8, !dbg !416
  store i64 %call8, ptr %frame_pid, align 8, !dbg !416
    #dbg_declare(ptr %frame_pid, !396, !DIExpression(), !417)
  %params9 = load i64, ptr %params, align 8, !dbg !416, !tbaa !6
  %struct10 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !416
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 0, !dbg !416
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %field11, align 8, !dbg !416
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 1, !dbg !416
  store i64 %call8, ptr %field12, align 8, !dbg !416
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 2, !dbg !416
  store i64 %call3, ptr %field13, align 8, !dbg !416
  %TYPE_I64 = load i64, ptr @TYPE_I64, align 8, !dbg !416, !tbaa !6
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 3, !dbg !416
  store i64 %TYPE_I64, ptr %field14, align 8, !dbg !416
  %struct.i6415 = ptrtoint ptr %struct10 to i64, !dbg !416
  %call16 = call i64 @List.push(i64 %params9, i64 %struct.i6415), !dbg !416
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !418, !tbaa !6
  %call18 = call i64 @AsyncLowerCtx.gen_id(i64 %ctx17), !dbg !418
  %waker_pid = alloca i64, align 8, !dbg !418
  store i64 %call18, ptr %waker_pid, align 8, !dbg !418
    #dbg_declare(ptr %waker_pid, !397, !DIExpression(), !419)
  %params19 = load i64, ptr %params, align 8, !dbg !418, !tbaa !6
  %struct20 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !418
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 0, !dbg !418
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %field21, align 8, !dbg !418
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 1, !dbg !418
  store i64 %call18, ptr %field22, align 8, !dbg !418
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 2, !dbg !418
  store i64 %call3, ptr %field23, align 8, !dbg !418
  %TYPE_I6424 = load i64, ptr @TYPE_I64, align 8, !dbg !418, !tbaa !6
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct20, i32 0, i32 3, !dbg !418
  store i64 %TYPE_I6424, ptr %field25, align 8, !dbg !418
  %struct.i6426 = ptrtoint ptr %struct20 to i64, !dbg !418
  %call27 = call i64 @List.push(i64 %params19, i64 %struct.i6426), !dbg !418
  %cases = alloca i64, align 8, !dbg !420
  %call28 = call i64 @List.new(), !dbg !420
  store i64 %call28, ptr %cases, align 8, !dbg !420, !tbaa !6
    #dbg_declare(ptr %cases, !398, !DIExpression(), !421)
  %blocks = alloca i64, align 8, !dbg !422
  %call29 = call i64 @List.new(), !dbg !422
  store i64 %call29, ptr %blocks, align 8, !dbg !422, !tbaa !6
    #dbg_declare(ptr %blocks, !399, !DIExpression(), !423)
  %cases30 = load i64, ptr %cases, align 8, !dbg !422, !tbaa !6
  %call31 = call i64 @List.push(i64 %cases30, i64 0), !dbg !422
  %blocks32 = load i64, ptr %blocks, align 8, !dbg !422, !tbaa !6
  %call33 = call i64 @hir_block_empty(i64 %call3), !dbg !422
  %call34 = call i64 @List.push(i64 %blocks32, i64 %call33), !dbg !422
  %k = alloca i64, align 8, !dbg !424
  store i64 1, ptr %k, align 8, !dbg !424, !tbaa !6
    #dbg_declare(ptr %k, !400, !DIExpression(), !425)
  br label %while.cond, !dbg !426

while.cond:                                       ; preds = %while.body, %entry
  %k35 = load i64, ptr %k, align 8, !dbg !426, !tbaa !6
  %await_count36 = load i64, ptr %await_count, align 8, !dbg !426, !tbaa !6
  %le = icmp sle i64 %k35, %await_count36, !dbg !426
  %le.i64 = zext i1 %le to i64, !dbg !426
  %cond = trunc i64 %le.i64 to i1, !dbg !426
  br i1 %cond, label %while.body, label %while.end, !dbg !426

while.body:                                       ; preds = %while.cond
  %stmts = alloca i64, align 8, !dbg !427
  %call37 = call i64 @List.new(), !dbg !427
  store i64 %call37, ptr %stmts, align 8, !dbg !427, !tbaa !6
    #dbg_declare(ptr %stmts, !401, !DIExpression(), !428)
  %stmts38 = load i64, ptr %stmts, align 8, !dbg !427, !tbaa !6
  %struct39 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !427
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct39, i32 0, i32 0, !dbg !427
  store i64 %call3, ptr %field40, align 8, !dbg !427
  %k41 = load i64, ptr %k, align 8, !dbg !427, !tbaa !6
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct39, i32 0, i32 1, !dbg !427
  store i64 %k41, ptr %field42, align 8, !dbg !427
  %k43 = load i64, ptr %k, align 8, !dbg !427, !tbaa !6
  %sub = sub i64 %k43, 1, !dbg !427
  %call44 = call i64 @pollable_field_name(i64 %sub), !dbg !427
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct39, i32 0, i32 2, !dbg !427
  store i64 %call44, ptr %field45, align 8, !dbg !427
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct39, i32 0, i32 3, !dbg !427
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %field46, align 8, !dbg !427
  %k47 = load i64, ptr %k, align 8, !dbg !427, !tbaa !6
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct39, i32 0, i32 4, !dbg !427
  store i64 %k47, ptr %field48, align 8, !dbg !427
  %struct.i6449 = ptrtoint ptr %struct39 to i64, !dbg !427
  %shl50 = shl i64 %struct.i6449, 8, !dbg !427
  %enum51 = or i64 %shl50, 10, !dbg !427
  %call52 = call i64 @List.push(i64 %stmts38, i64 %enum51), !dbg !427
  %stmts53 = load i64, ptr %stmts, align 8, !dbg !427, !tbaa !6
  %struct54 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !427
  %field55 = getelementptr inbounds nuw { i64, i64 }, ptr %struct54, i32 0, i32 0, !dbg !427
  store i64 %call3, ptr %field55, align 8, !dbg !427
  %k56 = load i64, ptr %k, align 8, !dbg !427, !tbaa !6
  %field57 = getelementptr inbounds nuw { i64, i64 }, ptr %struct54, i32 0, i32 1, !dbg !427
  store i64 %k56, ptr %field57, align 8, !dbg !427
  %struct.i6458 = ptrtoint ptr %struct54 to i64, !dbg !427
  %shl59 = shl i64 %struct.i6458, 8, !dbg !427
  %enum60 = or i64 %shl59, 11, !dbg !427
  %call61 = call i64 @List.push(i64 %stmts53, i64 %enum60), !dbg !427
  %stmts62 = load i64, ptr %stmts, align 8, !dbg !427, !tbaa !6
  %struct63 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !427
  %field64 = getelementptr inbounds nuw { i64, i64 }, ptr %struct63, i32 0, i32 0, !dbg !427
  store i64 %call3, ptr %field64, align 8, !dbg !427
  %k65 = load i64, ptr %k, align 8, !dbg !427, !tbaa !6
  %field66 = getelementptr inbounds nuw { i64, i64 }, ptr %struct63, i32 0, i32 1, !dbg !427
  store i64 %k65, ptr %field66, align 8, !dbg !427
  %struct.i6467 = ptrtoint ptr %struct63 to i64, !dbg !427
  %shl68 = shl i64 %struct.i6467, 8, !dbg !427
  %enum69 = or i64 %shl68, 12, !dbg !427
  %call70 = call i64 @List.push(i64 %stmts62, i64 %enum69), !dbg !427
  %cases71 = load i64, ptr %cases, align 8, !dbg !427, !tbaa !6
  %k72 = load i64, ptr %k, align 8, !dbg !427, !tbaa !6
  %call73 = call i64 @List.push(i64 %cases71, i64 %k72), !dbg !427
  %blocks74 = load i64, ptr %blocks, align 8, !dbg !427, !tbaa !6
  %struct75 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !427
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct75, i32 0, i32 0, !dbg !427
  store i64 %call3, ptr %field76, align 8, !dbg !427
  %stmts77 = load i64, ptr %stmts, align 8, !dbg !427, !tbaa !6
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct75, i32 0, i32 1, !dbg !427
  store i64 %stmts77, ptr %field78, align 8, !dbg !427
  %etag = call i64 @Option.None(), !dbg !427
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct75, i32 0, i32 2, !dbg !427
  store i64 %etag, ptr %field79, align 8, !dbg !427
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !427, !tbaa !6
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct75, i32 0, i32 3, !dbg !427
  store i64 %TYPE_VOID, ptr %field80, align 8, !dbg !427
  %struct.i6481 = ptrtoint ptr %struct75 to i64, !dbg !427
  %call82 = call i64 @List.push(i64 %blocks74, i64 %struct.i6481), !dbg !427
  %k83 = load i64, ptr %k, align 8, !dbg !429, !tbaa !6
  %add = add i64 %k83, 1, !dbg !429
  store i64 %add, ptr %k, align 8, !dbg !429, !tbaa !6
  br label %while.cond, !dbg !429

while.end:                                        ; preds = %while.cond
  %body_stmts = alloca i64, align 8, !dbg !430
  %call84 = call i64 @List.new(), !dbg !430
  store i64 %call84, ptr %body_stmts, align 8, !dbg !430, !tbaa !6
    #dbg_declare(ptr %body_stmts, !402, !DIExpression(), !431)
  %body_stmts85 = load i64, ptr %body_stmts, align 8, !dbg !430, !tbaa !6
  %struct86 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !430
  %field87 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct86, i32 0, i32 0, !dbg !430
  store i64 %call3, ptr %field87, align 8, !dbg !430
  %cases88 = load i64, ptr %cases, align 8, !dbg !430, !tbaa !6
  %field89 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct86, i32 0, i32 1, !dbg !430
  store i64 %cases88, ptr %field89, align 8, !dbg !430
  %blocks90 = load i64, ptr %blocks, align 8, !dbg !430, !tbaa !6
  %field91 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct86, i32 0, i32 2, !dbg !430
  store i64 %blocks90, ptr %field91, align 8, !dbg !430
  %struct.i6492 = ptrtoint ptr %struct86 to i64, !dbg !430
  %shl93 = shl i64 %struct.i6492, 8, !dbg !430
  %enum94 = or i64 %shl93, 13, !dbg !430
  %call95 = call i64 @List.push(i64 %body_stmts85, i64 %enum94), !dbg !430
  %ctx96 = load i64, ptr %ctx, align 8, !dbg !432, !tbaa !6
  %call97 = call i64 @AsyncLowerCtx.gen_id(i64 %ctx96), !dbg !432
  %call98 = call i64 @hir_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), i64 %call97, i64 %enum, i64 %call3), !dbg !432
  %pending_callee = alloca i64, align 8, !dbg !432
  store i64 %call98, ptr %pending_callee, align 8, !dbg !432
    #dbg_declare(ptr %pending_callee, !403, !DIExpression(), !433)
  %struct99 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !434
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct99, i32 0, i32 0, !dbg !434
  store i64 %call98, ptr %field100, align 8, !dbg !434
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct99, i32 0, i32 1, !dbg !434
  store i64 %call3, ptr %field101, align 8, !dbg !434
  %call102 = call i64 @List.new(), !dbg !434
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct99, i32 0, i32 2, !dbg !434
  store i64 %call102, ptr %field103, align 8, !dbg !434
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct99, i32 0, i32 3, !dbg !434
  store i64 %enum, ptr %field104, align 8, !dbg !434
  %struct.i64105 = ptrtoint ptr %struct99 to i64, !dbg !434
  %shl106 = shl i64 %struct.i64105, 8, !dbg !434
  %enum107 = or i64 %shl106, 7, !dbg !434
  %pending_call = alloca i64, align 8, !dbg !434
  store i64 %enum107, ptr %pending_call, align 8, !dbg !434
    #dbg_declare(ptr %pending_call, !404, !DIExpression(), !435)
  %body_stmts108 = load i64, ptr %body_stmts, align 8, !dbg !434, !tbaa !6
  %struct109 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !434
  %field110 = getelementptr inbounds nuw { i64, i64 }, ptr %struct109, i32 0, i32 0, !dbg !434
  store i64 %call3, ptr %field110, align 8, !dbg !434
  %tag = call i64 @Option.Some(), !dbg !434
  %shl111 = shl i64 %enum107, 8, !dbg !434
  %enum112 = or i64 %shl111, %tag, !dbg !434
  %field113 = getelementptr inbounds nuw { i64, i64 }, ptr %struct109, i32 0, i32 1, !dbg !434
  store i64 %enum112, ptr %field113, align 8, !dbg !434
  %struct.i64114 = ptrtoint ptr %struct109 to i64, !dbg !434
  %shl115 = shl i64 %struct.i64114, 8, !dbg !434
  %enum116 = or i64 %shl115, 4, !dbg !434
  %call117 = call i64 @List.push(i64 %body_stmts108, i64 %enum116), !dbg !434
  %struct118 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !436
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct118, i32 0, i32 0, !dbg !436
  store i64 %call3, ptr %field119, align 8, !dbg !436
  %body_stmts120 = load i64, ptr %body_stmts, align 8, !dbg !436, !tbaa !6
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct118, i32 0, i32 1, !dbg !436
  store i64 %body_stmts120, ptr %field121, align 8, !dbg !436
  %etag122 = call i64 @Option.None(), !dbg !436
  %field123 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct118, i32 0, i32 2, !dbg !436
  store i64 %etag122, ptr %field123, align 8, !dbg !436
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct118, i32 0, i32 3, !dbg !436
  store i64 %enum, ptr %field124, align 8, !dbg !436
  %struct.i64125 = ptrtoint ptr %struct118 to i64, !dbg !436
  %body = alloca i64, align 8, !dbg !436
  store i64 %struct.i64125, ptr %body, align 8, !dbg !436
    #dbg_declare(ptr %body, !405, !DIExpression(), !437)
  %struct126 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !438
  %fn_name127 = load i64, ptr %fn_name, align 8, !dbg !438, !tbaa !6
  %call128 = call i64 @poll_fn_name(i64 %fn_name127), !dbg !438
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct126, i32 0, i32 0, !dbg !438
  store i64 %call128, ptr %field129, align 8, !dbg !438
  %ctx130 = load i64, ptr %ctx, align 8, !dbg !438, !tbaa !6
  %call131 = call i64 @AsyncLowerCtx.gen_id(i64 %ctx130), !dbg !438
  %field132 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct126, i32 0, i32 1, !dbg !438
  store i64 %call131, ptr %field132, align 8, !dbg !438
  %field133 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct126, i32 0, i32 2, !dbg !438
  store i64 %call3, ptr %field133, align 8, !dbg !438
  %params134 = load i64, ptr %params, align 8, !dbg !438, !tbaa !6
  %field135 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct126, i32 0, i32 3, !dbg !438
  store i64 %params134, ptr %field135, align 8, !dbg !438
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct126, i32 0, i32 4, !dbg !438
  store i64 %enum, ptr %field136, align 8, !dbg !438
  %field137 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct126, i32 0, i32 5, !dbg !438
  store i64 %struct.i64125, ptr %field137, align 8, !dbg !438
  %field138 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct126, i32 0, i32 6, !dbg !438
  store i64 %call5, ptr %field138, align 8, !dbg !438
  %field139 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct126, i32 0, i32 7, !dbg !438
  store i64 1, ptr %field139, align 8, !dbg !438
  %field140 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct126, i32 0, i32 8, !dbg !438
  store i64 %call, ptr %field140, align 8, !dbg !438
  %struct.i64141 = ptrtoint ptr %struct126 to i64, !dbg !438
  ret i64 %struct.i64141, !dbg !438
}

declare i64 @hir_block_empty(i64)

define internal i64 @name_exists_in(i64 %0, i64 %1) !dbg !439 {
entry:
  %names = alloca i64, align 8, !dbg !438
  store i64 %0, ptr %names, align 8, !dbg !438
  %needle = alloca i64, align 8, !dbg !438
  store i64 %1, ptr %needle, align 8, !dbg !438
  %names1 = load i64, ptr %names, align 8, !dbg !443, !tbaa !6
  %call = call i64 @List.len(i64 %names1), !dbg !443
  %n = alloca i64, align 8, !dbg !443
  store i64 %call, ptr %n, align 8, !dbg !443
    #dbg_declare(ptr %n, !441, !DIExpression(), !444)
  %i = alloca i64, align 8, !dbg !445
  store i64 0, ptr %i, align 8, !dbg !445, !tbaa !6
    #dbg_declare(ptr %i, !442, !DIExpression(), !446)
  br label %while.cond, !dbg !447

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !447, !tbaa !6
  %lt = icmp slt i64 %i2, %call, !dbg !447
  %lt.i64 = zext i1 %lt to i64, !dbg !447
  %cond = trunc i64 %lt.i64 to i1, !dbg !447
  br i1 %cond, label %while.body, label %while.end, !dbg !447

while.body:                                       ; preds = %while.cond
  %names3 = load i64, ptr %names, align 8, !dbg !447, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !447, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %names3, i64 %i4), !dbg !447
  %needle5 = load i64, ptr %needle, align 8, !dbg !447, !tbaa !6
  %call6 = call i64 @str_eq(i64 %tget, i64 %needle5), !dbg !447
  %cond7 = trunc i64 %call6 to i1, !dbg !447
  br i1 %cond7, label %then, label %else, !dbg !447

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !448

then:                                             ; preds = %while.body
  ret i64 1, !dbg !449

else:                                             ; preds = %while.body
  br label %merge, !dbg !449

merge:                                            ; preds = %else
  %i8 = load i64, ptr %i, align 8, !dbg !450, !tbaa !6
  %add = add i64 %i8, 1, !dbg !450
  store i64 %add, ptr %i, align 8, !dbg !450, !tbaa !6
  br label %while.cond, !dbg !450
}

declare i64 @str_eq(i64, i64)

declare i64 @__typed_list_get_8(i64, i64)

define i64 @lower_async_fn(i64 %0, i64 %1, i64 %2) !dbg !451 {
entry:
  %ctx = alloca i64, align 8, !dbg !448
  store i64 %0, ptr %ctx, align 8, !dbg !448
  %fd = alloca i64, align 8, !dbg !448
  store i64 %1, ptr %fd, align 8, !dbg !448
  %existing_names = alloca i64, align 8, !dbg !448
  store i64 %2, ptr %existing_names, align 8, !dbg !448
  %fd1 = load i64, ptr %fd, align 8, !dbg !461, !tbaa !6
  %call = call i64 @FnDecl.__field_get_name(i64 %fd1), !dbg !461
  %fn_name = alloca i64, align 8, !dbg !461
  store i64 %call, ptr %fn_name, align 8, !dbg !461
    #dbg_declare(ptr %fn_name, !453, !DIExpression(), !462)
  %fd2 = load i64, ptr %fd, align 8, !dbg !463, !tbaa !6
  %call3 = call i64 @FnDecl.__field_get_body_block(i64 %fd2), !dbg !463
  %body_block = alloca i64, align 8, !dbg !463
  store i64 %call3, ptr %body_block, align 8, !dbg !463
    #dbg_declare(ptr %body_block, !454, !DIExpression(), !464)
  %fd4 = load i64, ptr %fd, align 8, !dbg !465, !tbaa !6
  %call5 = call i64 @FnDecl.__field_get_pos(i64 %fd4), !dbg !465
  %pos = alloca i64, align 8, !dbg !465
  store i64 %call5, ptr %pos, align 8, !dbg !465
    #dbg_declare(ptr %pos, !455, !DIExpression(), !466)
  %call6 = call i64 @count_awaits_in_block(i64 %call3), !dbg !467
  %await_count = alloca i64, align 8, !dbg !467
  store i64 %call6, ptr %await_count, align 8, !dbg !467
    #dbg_declare(ptr %await_count, !456, !DIExpression(), !468)
  %call7 = call i64 @frame_struct_name(i64 %call), !dbg !469
  %frame_nm = alloca i64, align 8, !dbg !469
  store i64 %call7, ptr %frame_nm, align 8, !dbg !469
    #dbg_declare(ptr %frame_nm, !457, !DIExpression(), !470)
  %call8 = call i64 @ctor_fn_name(i64 %call), !dbg !471
  %ctor_nm = alloca i64, align 8, !dbg !471
  store i64 %call8, ptr %ctor_nm, align 8, !dbg !471
    #dbg_declare(ptr %ctor_nm, !458, !DIExpression(), !472)
  %call9 = call i64 @poll_fn_name(i64 %call), !dbg !473
  %poll_nm = alloca i64, align 8, !dbg !473
  store i64 %call9, ptr %poll_nm, align 8, !dbg !473
    #dbg_declare(ptr %poll_nm, !459, !DIExpression(), !474)
  %existing_names10 = load i64, ptr %existing_names, align 8, !dbg !473, !tbaa !6
  %call11 = call i64 @name_exists_in(i64 %existing_names10, i64 %call7), !dbg !473
  %cond = trunc i64 %call11 to i1, !dbg !473
  br i1 %cond, label %then, label %else, !dbg !473

then:                                             ; preds = %entry
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !473, !tbaa !6
  %s.ptr = inttoptr i64 %ctx12 to ptr, !dbg !473
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !473
  %errors = load i64, ptr %field, align 8, !dbg !473
  %istr = call i64 @__vela_i64_to_string(i64 %call), !dbg !473
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), i64 %istr), !dbg !473
  %concat13 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !473
  %concat14 = call i64 @__vela_string_concat(i64 %concat13, i64 %call7), !dbg !473
  %concat15 = call i64 @__vela_string_concat(i64 %concat14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !473
  %call16 = call i64 @List.push(i64 %errors, i64 %concat15), !dbg !473
  br label %merge, !dbg !473

else:                                             ; preds = %entry
  br label %merge, !dbg !473

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call16, %then ], [ 0, %else ], !dbg !473
  %existing_names17 = load i64, ptr %existing_names, align 8, !dbg !473, !tbaa !6
  %call18 = call i64 @name_exists_in(i64 %existing_names17, i64 %call8), !dbg !473
  %cond19 = trunc i64 %call18 to i1, !dbg !473
  br i1 %cond19, label %then20, label %else21, !dbg !473

then20:                                           ; preds = %merge
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !473, !tbaa !6
  %s.ptr24 = inttoptr i64 %ctx23 to ptr, !dbg !473
  %field25 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr24, i32 0, i32 1, !dbg !473
  %errors26 = load i64, ptr %field25, align 8, !dbg !473
  %istr27 = call i64 @__vela_i64_to_string(i64 %call), !dbg !473
  %concat28 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), i64 %istr27), !dbg !473
  %concat29 = call i64 @__vela_string_concat(i64 %concat28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !473
  %concat30 = call i64 @__vela_string_concat(i64 %concat29, i64 %call8), !dbg !473
  %concat31 = call i64 @__vela_string_concat(i64 %concat30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !473
  %call32 = call i64 @List.push(i64 %errors26, i64 %concat31), !dbg !473
  br label %merge22, !dbg !473

else21:                                           ; preds = %merge
  br label %merge22, !dbg !473

merge22:                                          ; preds = %else21, %then20
  %ifval33 = phi i64 [ %call32, %then20 ], [ 0, %else21 ], !dbg !473
  %existing_names34 = load i64, ptr %existing_names, align 8, !dbg !473, !tbaa !6
  %call35 = call i64 @name_exists_in(i64 %existing_names34, i64 %call9), !dbg !473
  %cond36 = trunc i64 %call35 to i1, !dbg !473
  br i1 %cond36, label %then37, label %else38, !dbg !473

then37:                                           ; preds = %merge22
  %ctx40 = load i64, ptr %ctx, align 8, !dbg !473, !tbaa !6
  %s.ptr41 = inttoptr i64 %ctx40 to ptr, !dbg !473
  %field42 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr41, i32 0, i32 1, !dbg !473
  %errors43 = load i64, ptr %field42, align 8, !dbg !473
  %istr44 = call i64 @__vela_i64_to_string(i64 %call), !dbg !473
  %concat45 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), i64 %istr44), !dbg !473
  %concat46 = call i64 @__vela_string_concat(i64 %concat45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !473
  %concat47 = call i64 @__vela_string_concat(i64 %concat46, i64 %call9), !dbg !473
  %concat48 = call i64 @__vela_string_concat(i64 %concat47, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !473
  %call49 = call i64 @List.push(i64 %errors43, i64 %concat48), !dbg !473
  br label %merge39, !dbg !473

else38:                                           ; preds = %merge22
  br label %merge39, !dbg !473

merge39:                                          ; preds = %else38, %then37
  %ifval50 = phi i64 [ %call49, %then37 ], [ 0, %else38 ], !dbg !473
  %out = alloca i64, align 8, !dbg !475
  %call51 = call i64 @List.new(), !dbg !475
  store i64 %call51, ptr %out, align 8, !dbg !475, !tbaa !6
    #dbg_declare(ptr %out, !460, !DIExpression(), !476)
  %out52 = load i64, ptr %out, align 8, !dbg !475, !tbaa !6
  %fd53 = load i64, ptr %fd, align 8, !dbg !475, !tbaa !6
  %call54 = call i64 @build_frame_struct(i64 %call, i64 %fd53, i64 %call6, i64 %call5), !dbg !475
  %call55 = call i64 @List.push(i64 %out52, i64 %call54), !dbg !475
  %out56 = load i64, ptr %out, align 8, !dbg !475, !tbaa !6
  %ctx57 = load i64, ptr %ctx, align 8, !dbg !475, !tbaa !6
  %fd58 = load i64, ptr %fd, align 8, !dbg !475, !tbaa !6
  %call59 = call i64 @build_ctor_fn(i64 %ctx57, i64 %call, i64 %fd58, i64 %call6), !dbg !475
  %shl = shl i64 %call59, 8, !dbg !475
  %enum = or i64 %shl, 0, !dbg !475
  %call60 = call i64 @List.push(i64 %out56, i64 %enum), !dbg !475
  %out61 = load i64, ptr %out, align 8, !dbg !475, !tbaa !6
  %ctx62 = load i64, ptr %ctx, align 8, !dbg !475, !tbaa !6
  %fd63 = load i64, ptr %fd, align 8, !dbg !475, !tbaa !6
  %call64 = call i64 @build_poll_fn(i64 %ctx62, i64 %call, i64 %fd63, i64 %call6), !dbg !475
  %shl65 = shl i64 %call64, 8, !dbg !475
  %enum66 = or i64 %shl65, 0, !dbg !475
  %call67 = call i64 @List.push(i64 %out61, i64 %enum66), !dbg !475
  %out68 = load i64, ptr %out, align 8, !dbg !477, !tbaa !6
  ret i64 %out68, !dbg !477
}

declare i64 @FnDecl.__field_get_name(i64)

declare i64 @FnDecl.__field_get_body_block(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/hir/lower_async.vl", directory: ".")
!2 = distinct !DISubprogram(name: "AsyncLowerCtx.new", linkageName: "AsyncLowerCtx.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 67, column: 9, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "AsyncLowerCtx.gen_id", linkageName: "AsyncLowerCtx.gen_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !11)
!11 = !{!12}
!12 = !DILocalVariable(name: "id", scope: !10, file: !1, line: 74, type: !13)
!13 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!14 = !DILocation(line: 74, column: 9, scope: !10)
!15 = !DILocation(line: 74, scope: !10)
!16 = !DILocation(line: 75, column: 22, scope: !10)
!17 = !DILocation(line: 76, column: 9, scope: !10)
!18 = distinct !DISubprogram(name: "AsyncLowerCtx.get_next_id", linkageName: "AsyncLowerCtx.get_next_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 80, column: 9, scope: !18)
!20 = distinct !DISubprogram(name: "count_awaits_in_block", linkageName: "count_awaits_in_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !21)
!21 = !{!22, !23, !24}
!22 = !DILocalVariable(name: "total", scope: !20, file: !1, line: 92, type: !13)
!23 = !DILocalVariable(name: "stmts", scope: !20, file: !1, line: 93, type: !13)
!24 = !DILocalVariable(name: "s", scope: !20, file: !1, line: 95, type: !13)
!25 = !DILocation(line: 92, column: 5, scope: !20)
!26 = !DILocation(line: 92, scope: !20)
!27 = !DILocation(line: 93, column: 5, scope: !20)
!28 = !DILocation(line: 93, scope: !20)
!29 = !DILocation(line: 94, column: 5, scope: !20)
!30 = !DILocation(line: 95, column: 9, scope: !20)
!31 = !DILocation(line: 95, scope: !20)
!32 = !DILocation(line: 96, column: 15, scope: !20)
!33 = !DILocation(line: 98, column: 5, scope: !20)
!34 = distinct !DISubprogram(name: "count_awaits_in_stmt", linkageName: "count_awaits_in_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !35)
!35 = !{!36, !37, !38, !39, !40, !41, !42, !43, !44, !45, !46, !47, !48, !49, !50, !51}
!36 = !DILocalVariable(name: "e", scope: !34, file: !1, line: 104, type: !13)
!37 = !DILocalVariable(name: "v_opt", scope: !34, file: !1, line: 108, type: !13)
!38 = !DILocalVariable(name: "tgt", scope: !34, file: !1, line: 115, type: !13)
!39 = !DILocalVariable(name: "val", scope: !34, file: !1, line: 116, type: !13)
!40 = !DILocalVariable(name: "v_opt", scope: !34, file: !1, line: 120, type: !13)
!41 = !DILocalVariable(name: "val", scope: !34, file: !1, line: 127, type: !13)
!42 = !DILocalVariable(name: "t", scope: !34, file: !1, line: 131, type: !13)
!43 = !DILocalVariable(name: "it_opt", scope: !34, file: !1, line: 132, type: !13)
!44 = !DILocalVariable(name: "ie", scope: !34, file: !1, line: 135, type: !13)
!45 = !DILocalVariable(name: "r_opt", scope: !34, file: !1, line: 140, type: !13)
!46 = !DILocalVariable(name: "rs_", scope: !34, file: !1, line: 143, type: !13)
!47 = !DILocalVariable(name: "re", scope: !34, file: !1, line: 144, type: !13)
!48 = !DILocalVariable(name: "c_opt", scope: !34, file: !1, line: 150, type: !13)
!49 = !DILocalVariable(name: "fb", scope: !34, file: !1, line: 155, type: !13)
!50 = !DILocalVariable(name: "call", scope: !34, file: !1, line: 162, type: !13)
!51 = !DILocalVariable(name: "call", scope: !34, file: !1, line: 166, type: !13)
!52 = !DILocation(line: 167, column: 13, scope: !34)
!53 = !DILocation(line: 104, column: 13, scope: !34)
!54 = !DILocation(line: 104, scope: !34)
!55 = !DILocation(line: 105, column: 13, scope: !34)
!56 = !DILocation(line: 108, column: 13, scope: !34)
!57 = !DILocation(line: 108, scope: !34)
!58 = !DILocation(line: 111, column: 34, scope: !34)
!59 = !DILocation(line: 110, column: 37, scope: !34)
!60 = !DILocation(line: 115, column: 13, scope: !34)
!61 = !DILocation(line: 115, scope: !34)
!62 = !DILocation(line: 116, column: 13, scope: !34)
!63 = !DILocation(line: 116, scope: !34)
!64 = !DILocation(line: 117, column: 13, scope: !34)
!65 = !DILocation(line: 120, column: 13, scope: !34)
!66 = !DILocation(line: 120, scope: !34)
!67 = !DILocation(line: 123, column: 34, scope: !34)
!68 = !DILocation(line: 122, column: 37, scope: !34)
!69 = !DILocation(line: 127, column: 13, scope: !34)
!70 = !DILocation(line: 127, scope: !34)
!71 = !DILocation(line: 128, column: 13, scope: !34)
!72 = !DILocation(line: 131, column: 13, scope: !34)
!73 = !DILocation(line: 131, scope: !34)
!74 = !DILocation(line: 132, column: 13, scope: !34)
!75 = !DILocation(line: 132, scope: !34)
!76 = !DILocation(line: 157, column: 13, scope: !34)
!77 = !DILocation(line: 136, column: 23, scope: !34)
!78 = !DILocation(line: 140, column: 13, scope: !34)
!79 = !DILocation(line: 140, scope: !34)
!80 = !DILocation(line: 135, column: 21, scope: !34)
!81 = !DILocation(line: 135, scope: !34)
!82 = !DILocation(line: 146, column: 23, scope: !34)
!83 = !DILocation(line: 150, column: 13, scope: !34)
!84 = !DILocation(line: 150, scope: !34)
!85 = !DILocation(line: 143, column: 21, scope: !34)
!86 = !DILocation(line: 143, scope: !34)
!87 = !DILocation(line: 144, column: 21, scope: !34)
!88 = !DILocation(line: 144, scope: !34)
!89 = !DILocation(line: 145, column: 23, scope: !34)
!90 = !DILocation(line: 152, column: 39, scope: !34)
!91 = !DILocation(line: 155, column: 13, scope: !34)
!92 = !DILocation(line: 155, scope: !34)
!93 = !DILocation(line: 156, column: 15, scope: !34)
!94 = !DILocation(line: 159, column: 28, scope: !34)
!95 = !DILocation(line: 160, column: 31, scope: !34)
!96 = !DILocation(line: 162, column: 13, scope: !34)
!97 = !DILocation(line: 162, scope: !34)
!98 = !DILocation(line: 163, column: 13, scope: !34)
!99 = !DILocation(line: 166, column: 13, scope: !34)
!100 = !DILocation(line: 166, scope: !34)
!101 = distinct !DISubprogram(name: "count_awaits_in_expr", linkageName: "count_awaits_in_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !102)
!102 = !{!103, !104, !105, !106, !107, !108, !109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !142, !143, !144, !145, !146, !147}
!103 = !DILocalVariable(name: "l", scope: !101, file: !1, line: 176, type: !13)
!104 = !DILocalVariable(name: "r", scope: !101, file: !1, line: 177, type: !13)
!105 = !DILocalVariable(name: "x", scope: !101, file: !1, line: 181, type: !13)
!106 = !DILocalVariable(name: "callee", scope: !101, file: !1, line: 185, type: !13)
!107 = !DILocalVariable(name: "t", scope: !101, file: !1, line: 186, type: !13)
!108 = !DILocalVariable(name: "args", scope: !101, file: !1, line: 187, type: !13)
!109 = !DILocalVariable(name: "a", scope: !101, file: !1, line: 189, type: !13)
!110 = !DILocalVariable(name: "x", scope: !101, file: !1, line: 195, type: !13)
!111 = !DILocalVariable(name: "x", scope: !101, file: !1, line: 199, type: !13)
!112 = !DILocalVariable(name: "idx", scope: !101, file: !1, line: 200, type: !13)
!113 = !DILocalVariable(name: "x", scope: !101, file: !1, line: 204, type: !13)
!114 = !DILocalVariable(name: "t", scope: !101, file: !1, line: 205, type: !13)
!115 = !DILocalVariable(name: "lo_opt", scope: !101, file: !1, line: 206, type: !13)
!116 = !DILocalVariable(name: "hi_opt", scope: !101, file: !1, line: 211, type: !13)
!117 = !DILocalVariable(name: "x", scope: !101, file: !1, line: 219, type: !13)
!118 = !DILocalVariable(name: "hi", scope: !101, file: !1, line: 220, type: !13)
!119 = !DILocalVariable(name: "lo", scope: !101, file: !1, line: 221, type: !13)
!120 = !DILocalVariable(name: "t", scope: !101, file: !1, line: 222, type: !13)
!121 = !DILocalVariable(name: "x", scope: !101, file: !1, line: 228, type: !13)
!122 = !DILocalVariable(name: "x", scope: !101, file: !1, line: 232, type: !13)
!123 = !DILocalVariable(name: "d", scope: !101, file: !1, line: 233, type: !13)
!124 = !DILocalVariable(name: "t", scope: !101, file: !1, line: 237, type: !13)
!125 = !DILocalVariable(name: "flds", scope: !101, file: !1, line: 238, type: !13)
!126 = !DILocalVariable(name: "fv", scope: !101, file: !1, line: 240, type: !13)
!127 = !DILocalVariable(name: "sp_opt", scope: !101, file: !1, line: 243, type: !13)
!128 = !DILocalVariable(name: "t", scope: !101, file: !1, line: 251, type: !13)
!129 = !DILocalVariable(name: "els", scope: !101, file: !1, line: 252, type: !13)
!130 = !DILocalVariable(name: "el", scope: !101, file: !1, line: 254, type: !13)
!131 = !DILocalVariable(name: "cond", scope: !101, file: !1, line: 260, type: !13)
!132 = !DILocalVariable(name: "tb", scope: !101, file: !1, line: 261, type: !13)
!133 = !DILocalVariable(name: "t", scope: !101, file: !1, line: 262, type: !13)
!134 = !DILocalVariable(name: "eb_opt", scope: !101, file: !1, line: 264, type: !13)
!135 = !DILocalVariable(name: "subj", scope: !101, file: !1, line: 272, type: !13)
!136 = !DILocalVariable(name: "t", scope: !101, file: !1, line: 273, type: !13)
!137 = !DILocalVariable(name: "arms", scope: !101, file: !1, line: 274, type: !13)
!138 = !DILocalVariable(name: "ab", scope: !101, file: !1, line: 276, type: !13)
!139 = !DILocalVariable(name: "rs_", scope: !101, file: !1, line: 283, type: !13)
!140 = !DILocalVariable(name: "re", scope: !101, file: !1, line: 284, type: !13)
!141 = !DILocalVariable(name: "ub", scope: !101, file: !1, line: 288, type: !13)
!142 = !DILocalVariable(name: "x", scope: !101, file: !1, line: 292, type: !13)
!143 = !DILocalVariable(name: "exprs", scope: !101, file: !1, line: 301, type: !13)
!144 = !DILocalVariable(name: "n", scope: !101, file: !1, line: 302, type: !13)
!145 = !DILocalVariable(name: "total", scope: !101, file: !1, line: 303, type: !13)
!146 = !DILocalVariable(name: "i", scope: !101, file: !1, line: 304, type: !13)
!147 = !DILocalVariable(name: "e2", scope: !101, file: !1, line: 306, type: !13)
!148 = !DILocation(line: 312, column: 30, scope: !101)
!149 = !DILocation(line: 174, column: 28, scope: !101)
!150 = !DILocation(line: 176, column: 13, scope: !101)
!151 = !DILocation(line: 176, scope: !101)
!152 = !DILocation(line: 177, column: 13, scope: !101)
!153 = !DILocation(line: 177, scope: !101)
!154 = !DILocation(line: 178, column: 13, scope: !101)
!155 = !DILocation(line: 181, column: 13, scope: !101)
!156 = !DILocation(line: 181, scope: !101)
!157 = !DILocation(line: 182, column: 13, scope: !101)
!158 = !DILocation(line: 185, column: 13, scope: !101)
!159 = !DILocation(line: 185, scope: !101)
!160 = !DILocation(line: 186, column: 13, scope: !101)
!161 = !DILocation(line: 186, scope: !101)
!162 = !DILocation(line: 187, column: 13, scope: !101)
!163 = !DILocation(line: 187, scope: !101)
!164 = !DILocation(line: 188, column: 13, scope: !101)
!165 = !DILocation(line: 192, column: 13, scope: !101)
!166 = !DILocation(line: 189, column: 17, scope: !101)
!167 = !DILocation(line: 189, scope: !101)
!168 = !DILocation(line: 190, column: 19, scope: !101)
!169 = !DILocation(line: 195, column: 13, scope: !101)
!170 = !DILocation(line: 195, scope: !101)
!171 = !DILocation(line: 196, column: 13, scope: !101)
!172 = !DILocation(line: 199, column: 13, scope: !101)
!173 = !DILocation(line: 199, scope: !101)
!174 = !DILocation(line: 200, column: 13, scope: !101)
!175 = !DILocation(line: 200, scope: !101)
!176 = !DILocation(line: 201, column: 13, scope: !101)
!177 = !DILocation(line: 204, column: 13, scope: !101)
!178 = !DILocation(line: 204, scope: !101)
!179 = !DILocation(line: 205, column: 13, scope: !101)
!180 = !DILocation(line: 205, scope: !101)
!181 = !DILocation(line: 206, column: 13, scope: !101)
!182 = !DILocation(line: 206, scope: !101)
!183 = !DILocation(line: 216, column: 13, scope: !101)
!184 = !DILocation(line: 208, column: 39, scope: !101)
!185 = !DILocation(line: 211, column: 13, scope: !101)
!186 = !DILocation(line: 211, scope: !101)
!187 = !DILocation(line: 213, column: 39, scope: !101)
!188 = !DILocation(line: 219, column: 13, scope: !101)
!189 = !DILocation(line: 219, scope: !101)
!190 = !DILocation(line: 220, column: 13, scope: !101)
!191 = !DILocation(line: 220, scope: !101)
!192 = !DILocation(line: 221, column: 13, scope: !101)
!193 = !DILocation(line: 221, scope: !101)
!194 = !DILocation(line: 222, column: 13, scope: !101)
!195 = !DILocation(line: 222, scope: !101)
!196 = !DILocation(line: 223, column: 15, scope: !101)
!197 = !DILocation(line: 224, column: 15, scope: !101)
!198 = !DILocation(line: 225, column: 13, scope: !101)
!199 = !DILocation(line: 228, column: 13, scope: !101)
!200 = !DILocation(line: 228, scope: !101)
!201 = !DILocation(line: 229, column: 13, scope: !101)
!202 = !DILocation(line: 232, column: 13, scope: !101)
!203 = !DILocation(line: 232, scope: !101)
!204 = !DILocation(line: 233, column: 13, scope: !101)
!205 = !DILocation(line: 233, scope: !101)
!206 = !DILocation(line: 234, column: 13, scope: !101)
!207 = !DILocation(line: 237, column: 13, scope: !101)
!208 = !DILocation(line: 237, scope: !101)
!209 = !DILocation(line: 238, column: 13, scope: !101)
!210 = !DILocation(line: 238, scope: !101)
!211 = !DILocation(line: 239, column: 13, scope: !101)
!212 = !DILocation(line: 248, column: 13, scope: !101)
!213 = !DILocation(line: 240, column: 17, scope: !101)
!214 = !DILocation(line: 240, scope: !101)
!215 = !DILocation(line: 241, column: 19, scope: !101)
!216 = !DILocation(line: 243, column: 13, scope: !101)
!217 = !DILocation(line: 243, scope: !101)
!218 = !DILocation(line: 245, column: 39, scope: !101)
!219 = !DILocation(line: 251, column: 13, scope: !101)
!220 = !DILocation(line: 251, scope: !101)
!221 = !DILocation(line: 252, column: 13, scope: !101)
!222 = !DILocation(line: 252, scope: !101)
!223 = !DILocation(line: 253, column: 13, scope: !101)
!224 = !DILocation(line: 257, column: 13, scope: !101)
!225 = !DILocation(line: 254, column: 17, scope: !101)
!226 = !DILocation(line: 254, scope: !101)
!227 = !DILocation(line: 255, column: 19, scope: !101)
!228 = !DILocation(line: 260, column: 13, scope: !101)
!229 = !DILocation(line: 260, scope: !101)
!230 = !DILocation(line: 261, column: 13, scope: !101)
!231 = !DILocation(line: 261, scope: !101)
!232 = !DILocation(line: 262, column: 13, scope: !101)
!233 = !DILocation(line: 262, scope: !101)
!234 = !DILocation(line: 263, column: 15, scope: !101)
!235 = !DILocation(line: 264, column: 13, scope: !101)
!236 = !DILocation(line: 264, scope: !101)
!237 = !DILocation(line: 269, column: 13, scope: !101)
!238 = !DILocation(line: 266, column: 40, scope: !101)
!239 = !DILocation(line: 272, column: 13, scope: !101)
!240 = !DILocation(line: 272, scope: !101)
!241 = !DILocation(line: 273, column: 13, scope: !101)
!242 = !DILocation(line: 273, scope: !101)
!243 = !DILocation(line: 274, column: 13, scope: !101)
!244 = !DILocation(line: 274, scope: !101)
!245 = !DILocation(line: 275, column: 13, scope: !101)
!246 = !DILocation(line: 279, column: 13, scope: !101)
!247 = !DILocation(line: 276, column: 17, scope: !101)
!248 = !DILocation(line: 276, scope: !101)
!249 = !DILocation(line: 277, column: 19, scope: !101)
!250 = !DILocation(line: 281, column: 28, scope: !101)
!251 = !DILocation(line: 283, column: 13, scope: !101)
!252 = !DILocation(line: 283, scope: !101)
!253 = !DILocation(line: 284, column: 13, scope: !101)
!254 = !DILocation(line: 284, scope: !101)
!255 = !DILocation(line: 285, column: 13, scope: !101)
!256 = !DILocation(line: 288, column: 13, scope: !101)
!257 = !DILocation(line: 288, scope: !101)
!258 = !DILocation(line: 289, column: 13, scope: !101)
!259 = !DILocation(line: 292, column: 13, scope: !101)
!260 = !DILocation(line: 292, scope: !101)
!261 = !DILocation(line: 293, column: 13, scope: !101)
!262 = !DILocation(line: 295, column: 30, scope: !101)
!263 = !DILocation(line: 296, column: 28, scope: !101)
!264 = !DILocation(line: 297, column: 29, scope: !101)
!265 = !DILocation(line: 298, column: 31, scope: !101)
!266 = !DILocation(line: 299, column: 32, scope: !101)
!267 = !DILocation(line: 301, column: 13, scope: !101)
!268 = !DILocation(line: 301, scope: !101)
!269 = !DILocation(line: 302, column: 13, scope: !101)
!270 = !DILocation(line: 302, scope: !101)
!271 = !DILocation(line: 303, column: 13, scope: !101)
!272 = !DILocation(line: 303, scope: !101)
!273 = !DILocation(line: 304, column: 13, scope: !101)
!274 = !DILocation(line: 304, scope: !101)
!275 = !DILocation(line: 305, column: 13, scope: !101)
!276 = !DILocation(line: 310, column: 13, scope: !101)
!277 = !DILocation(line: 306, column: 17, scope: !101)
!278 = !DILocation(line: 306, scope: !101)
!279 = !DILocation(line: 307, column: 23, scope: !101)
!280 = !DILocation(line: 308, column: 19, scope: !101)
!281 = distinct !DISubprogram(name: "frame_struct_name", linkageName: "frame_struct_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!282 = !DILocation(line: 324, column: 5, scope: !281)
!283 = distinct !DISubprogram(name: "ctor_fn_name", linkageName: "ctor_fn_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!284 = !DILocation(line: 328, column: 5, scope: !283)
!285 = distinct !DISubprogram(name: "poll_fn_name", linkageName: "poll_fn_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!286 = !DILocation(line: 332, column: 5, scope: !285)
!287 = distinct !DISubprogram(name: "pollable_field_name", linkageName: "pollable_field_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!288 = !DILocation(line: 336, column: 5, scope: !287)
!289 = distinct !DISubprogram(name: "arg_field_name", linkageName: "arg_field_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!290 = !DILocation(line: 344, column: 5, scope: !289)
!291 = distinct !DISubprogram(name: "build_frame_struct", linkageName: "build_frame_struct", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !292)
!292 = !{!293, !294, !295, !296, !297, !298}
!293 = !DILocalVariable(name: "sm_ty", scope: !291, file: !1, line: 359, type: !13)
!294 = !DILocalVariable(name: "fields", scope: !291, file: !1, line: 360, type: !13)
!295 = !DILocalVariable(name: "params", scope: !291, file: !1, line: 364, type: !13)
!296 = !DILocalVariable(name: "pname", scope: !291, file: !1, line: 366, type: !13)
!297 = !DILocalVariable(name: "ppos", scope: !291, file: !1, line: 367, type: !13)
!298 = !DILocalVariable(name: "i", scope: !291, file: !1, line: 373, type: !13)
!299 = !DILocation(line: 359, column: 5, scope: !291)
!300 = !DILocation(line: 359, scope: !291)
!301 = !DILocation(line: 360, column: 5, scope: !291)
!302 = !DILocation(line: 360, scope: !291)
!303 = !DILocation(line: 364, column: 5, scope: !291)
!304 = !DILocation(line: 364, scope: !291)
!305 = !DILocation(line: 365, column: 5, scope: !291)
!306 = !DILocation(line: 366, column: 9, scope: !291)
!307 = !DILocation(line: 366, scope: !291)
!308 = !DILocation(line: 367, column: 9, scope: !291)
!309 = !DILocation(line: 367, scope: !291)
!310 = !DILocation(line: 373, column: 5, scope: !291)
!311 = !DILocation(line: 373, scope: !291)
!312 = !DILocation(line: 374, column: 5, scope: !291)
!313 = !DILocation(line: 378, column: 11, scope: !291)
!314 = !DILocation(line: 383, column: 5, scope: !291)
!315 = distinct !DISubprogram(name: "build_ctor_fn", linkageName: "build_ctor_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !316)
!316 = !{!317, !318, !319, !320, !321, !322, !323, !324, !325, !326, !327, !328, !329, !330, !331, !332, !333, !334, !335, !336, !337, !338}
!317 = !DILocalVariable(name: "frame_name", scope: !315, file: !1, line: 402, type: !13)
!318 = !DILocalVariable(name: "frame_ty", scope: !315, file: !1, line: 403, type: !13)
!319 = !DILocalVariable(name: "pos", scope: !315, file: !1, line: 404, type: !13)
!320 = !DILocalVariable(name: "fd_params", scope: !315, file: !1, line: 405, type: !13)
!321 = !DILocalVariable(name: "fd_is_pub", scope: !315, file: !1, line: 406, type: !13)
!322 = !DILocalVariable(name: "params", scope: !315, file: !1, line: 409, type: !13)
!323 = !DILocalVariable(name: "pid", scope: !315, file: !1, line: 411, type: !13)
!324 = !DILocalVariable(name: "pname", scope: !315, file: !1, line: 412, type: !13)
!325 = !DILocalVariable(name: "ppos", scope: !315, file: !1, line: 413, type: !13)
!326 = !DILocalVariable(name: "field_inits", scope: !315, file: !1, line: 418, type: !13)
!327 = !DILocalVariable(name: "sm_callee", scope: !315, file: !1, line: 421, type: !13)
!328 = !DILocalVariable(name: "sm_call", scope: !315, file: !1, line: 423, type: !13)
!329 = !DILocalVariable(name: "pi", scope: !315, file: !1, line: 432, type: !13)
!330 = !DILocalVariable(name: "pname", scope: !315, file: !1, line: 434, type: !13)
!331 = !DILocalVariable(name: "param_entry", scope: !315, file: !1, line: 435, type: !13)
!332 = !DILocalVariable(name: "pid", scope: !315, file: !1, line: 436, type: !13)
!333 = !DILocalVariable(name: "ppos", scope: !315, file: !1, line: 437, type: !13)
!334 = !DILocalVariable(name: "arg_ref", scope: !315, file: !1, line: 438, type: !13)
!335 = !DILocalVariable(name: "ai", scope: !315, file: !1, line: 446, type: !13)
!336 = !DILocalVariable(name: "struct_lit", scope: !315, file: !1, line: 460, type: !13)
!337 = !DILocalVariable(name: "body_stmts", scope: !315, file: !1, line: 464, type: !13)
!338 = !DILocalVariable(name: "body", scope: !315, file: !1, line: 468, type: !13)
!339 = !DILocation(line: 402, column: 5, scope: !315)
!340 = !DILocation(line: 402, scope: !315)
!341 = !DILocation(line: 403, column: 5, scope: !315)
!342 = !DILocation(line: 403, scope: !315)
!343 = !DILocation(line: 404, column: 5, scope: !315)
!344 = !DILocation(line: 404, scope: !315)
!345 = !DILocation(line: 405, column: 5, scope: !315)
!346 = !DILocation(line: 405, scope: !315)
!347 = !DILocation(line: 406, column: 5, scope: !315)
!348 = !DILocation(line: 406, scope: !315)
!349 = !DILocation(line: 409, column: 5, scope: !315)
!350 = !DILocation(line: 409, scope: !315)
!351 = !DILocation(line: 410, column: 5, scope: !315)
!352 = !DILocation(line: 411, column: 9, scope: !315)
!353 = !DILocation(line: 411, scope: !315)
!354 = !DILocation(line: 412, column: 9, scope: !315)
!355 = !DILocation(line: 412, scope: !315)
!356 = !DILocation(line: 413, column: 9, scope: !315)
!357 = !DILocation(line: 413, scope: !315)
!358 = !DILocation(line: 418, column: 5, scope: !315)
!359 = !DILocation(line: 418, scope: !315)
!360 = !DILocation(line: 421, column: 5, scope: !315)
!361 = !DILocation(line: 421, scope: !315)
!362 = !DILocation(line: 423, column: 5, scope: !315)
!363 = !DILocation(line: 423, scope: !315)
!364 = !DILocation(line: 432, column: 5, scope: !315)
!365 = !DILocation(line: 432, scope: !315)
!366 = !DILocation(line: 433, column: 5, scope: !315)
!367 = !DILocation(line: 434, column: 9, scope: !315)
!368 = !DILocation(line: 434, scope: !315)
!369 = !DILocation(line: 435, column: 9, scope: !315)
!370 = !DILocation(line: 435, scope: !315)
!371 = !DILocation(line: 436, column: 9, scope: !315)
!372 = !DILocation(line: 436, scope: !315)
!373 = !DILocation(line: 437, column: 9, scope: !315)
!374 = !DILocation(line: 437, scope: !315)
!375 = !DILocation(line: 438, column: 9, scope: !315)
!376 = !DILocation(line: 438, scope: !315)
!377 = !DILocation(line: 442, column: 12, scope: !315)
!378 = !DILocation(line: 446, column: 5, scope: !315)
!379 = !DILocation(line: 446, scope: !315)
!380 = !DILocation(line: 447, column: 5, scope: !315)
!381 = !DILocation(line: 452, column: 12, scope: !315)
!382 = !DILocation(line: 460, column: 5, scope: !315)
!383 = !DILocation(line: 460, scope: !315)
!384 = !DILocation(line: 464, column: 5, scope: !315)
!385 = !DILocation(line: 464, scope: !315)
!386 = !DILocation(line: 468, column: 5, scope: !315)
!387 = !DILocation(line: 468, scope: !315)
!388 = !DILocation(line: 473, column: 5, scope: !315)
!389 = distinct !DISubprogram(name: "build_poll_fn", linkageName: "build_poll_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !390)
!390 = !{!391, !392, !393, !394, !395, !396, !397, !398, !399, !400, !401, !402, !403, !404, !405}
!391 = !DILocalVariable(name: "frame_name", scope: !389, file: !1, line: 512, type: !13)
!392 = !DILocalVariable(name: "poll_result_ty", scope: !389, file: !1, line: 513, type: !13)
!393 = !DILocalVariable(name: "pos", scope: !389, file: !1, line: 514, type: !13)
!394 = !DILocalVariable(name: "fd_is_pub", scope: !389, file: !1, line: 515, type: !13)
!395 = !DILocalVariable(name: "params", scope: !389, file: !1, line: 518, type: !13)
!396 = !DILocalVariable(name: "frame_pid", scope: !389, file: !1, line: 519, type: !13)
!397 = !DILocalVariable(name: "waker_pid", scope: !389, file: !1, line: 523, type: !13)
!398 = !DILocalVariable(name: "cases", scope: !389, file: !1, line: 529, type: !13)
!399 = !DILocalVariable(name: "blocks", scope: !389, file: !1, line: 530, type: !13)
!400 = !DILocalVariable(name: "k", scope: !389, file: !1, line: 538, type: !13)
!401 = !DILocalVariable(name: "stmts", scope: !389, file: !1, line: 540, type: !13)
!402 = !DILocalVariable(name: "body_stmts", scope: !389, file: !1, line: 562, type: !13)
!403 = !DILocalVariable(name: "pending_callee", scope: !389, file: !1, line: 569, type: !13)
!404 = !DILocalVariable(name: "pending_call", scope: !389, file: !1, line: 571, type: !13)
!405 = !DILocalVariable(name: "body", scope: !389, file: !1, line: 579, type: !13)
!406 = !DILocation(line: 512, column: 5, scope: !389)
!407 = !DILocation(line: 512, scope: !389)
!408 = !DILocation(line: 513, column: 5, scope: !389)
!409 = !DILocation(line: 513, scope: !389)
!410 = !DILocation(line: 514, column: 5, scope: !389)
!411 = !DILocation(line: 514, scope: !389)
!412 = !DILocation(line: 515, column: 5, scope: !389)
!413 = !DILocation(line: 515, scope: !389)
!414 = !DILocation(line: 518, column: 5, scope: !389)
!415 = !DILocation(line: 518, scope: !389)
!416 = !DILocation(line: 519, column: 5, scope: !389)
!417 = !DILocation(line: 519, scope: !389)
!418 = !DILocation(line: 523, column: 5, scope: !389)
!419 = !DILocation(line: 523, scope: !389)
!420 = !DILocation(line: 529, column: 5, scope: !389)
!421 = !DILocation(line: 529, scope: !389)
!422 = !DILocation(line: 530, column: 5, scope: !389)
!423 = !DILocation(line: 530, scope: !389)
!424 = !DILocation(line: 538, column: 5, scope: !389)
!425 = !DILocation(line: 538, scope: !389)
!426 = !DILocation(line: 539, column: 5, scope: !389)
!427 = !DILocation(line: 540, column: 9, scope: !389)
!428 = !DILocation(line: 540, scope: !389)
!429 = !DILocation(line: 559, column: 11, scope: !389)
!430 = !DILocation(line: 562, column: 5, scope: !389)
!431 = !DILocation(line: 562, scope: !389)
!432 = !DILocation(line: 569, column: 5, scope: !389)
!433 = !DILocation(line: 569, scope: !389)
!434 = !DILocation(line: 571, column: 5, scope: !389)
!435 = !DILocation(line: 571, scope: !389)
!436 = !DILocation(line: 579, column: 5, scope: !389)
!437 = !DILocation(line: 579, scope: !389)
!438 = !DILocation(line: 584, column: 5, scope: !389)
!439 = distinct !DISubprogram(name: "name_exists_in", linkageName: "name_exists_in", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !440)
!440 = !{!441, !442}
!441 = !DILocalVariable(name: "n", scope: !439, file: !1, line: 606, type: !13)
!442 = !DILocalVariable(name: "i", scope: !439, file: !1, line: 607, type: !13)
!443 = !DILocation(line: 606, column: 5, scope: !439)
!444 = !DILocation(line: 606, scope: !439)
!445 = !DILocation(line: 607, column: 5, scope: !439)
!446 = !DILocation(line: 607, scope: !439)
!447 = !DILocation(line: 608, column: 5, scope: !439)
!448 = !DILocation(line: 614, column: 5, scope: !439)
!449 = !DILocation(line: 610, column: 13, scope: !439)
!450 = !DILocation(line: 612, column: 11, scope: !439)
!451 = distinct !DISubprogram(name: "lower_async_fn", linkageName: "lower_async_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !452)
!452 = !{!453, !454, !455, !456, !457, !458, !459, !460}
!453 = !DILocalVariable(name: "fn_name", scope: !451, file: !1, line: 634, type: !13)
!454 = !DILocalVariable(name: "body_block", scope: !451, file: !1, line: 635, type: !13)
!455 = !DILocalVariable(name: "pos", scope: !451, file: !1, line: 636, type: !13)
!456 = !DILocalVariable(name: "await_count", scope: !451, file: !1, line: 637, type: !13)
!457 = !DILocalVariable(name: "frame_nm", scope: !451, file: !1, line: 641, type: !13)
!458 = !DILocalVariable(name: "ctor_nm", scope: !451, file: !1, line: 642, type: !13)
!459 = !DILocalVariable(name: "poll_nm", scope: !451, file: !1, line: 643, type: !13)
!460 = !DILocalVariable(name: "out", scope: !451, file: !1, line: 654, type: !13)
!461 = !DILocation(line: 634, column: 5, scope: !451)
!462 = !DILocation(line: 634, scope: !451)
!463 = !DILocation(line: 635, column: 5, scope: !451)
!464 = !DILocation(line: 635, scope: !451)
!465 = !DILocation(line: 636, column: 5, scope: !451)
!466 = !DILocation(line: 636, scope: !451)
!467 = !DILocation(line: 637, column: 5, scope: !451)
!468 = !DILocation(line: 637, scope: !451)
!469 = !DILocation(line: 641, column: 5, scope: !451)
!470 = !DILocation(line: 641, scope: !451)
!471 = !DILocation(line: 642, column: 5, scope: !451)
!472 = !DILocation(line: 642, scope: !451)
!473 = !DILocation(line: 643, column: 5, scope: !451)
!474 = !DILocation(line: 643, scope: !451)
!475 = !DILocation(line: 654, column: 5, scope: !451)
!476 = !DILocation(line: 654, scope: !451)
!477 = !DILocation(line: 658, column: 5, scope: !451)
