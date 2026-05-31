; ModuleID = 'bootstrap/stage2/src/ast/async_rewrite.vl'
source_filename = "bootstrap/stage2/src/ast/async_rewrite.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer

define i64 @extract_await_inner(i64 %0) !dbg !2 {
entry:
  %e = alloca i64, align 8
  store i64 %0, ptr %e, align 8
  %e1 = load i64, ptr %e, align 8, !tbaa !9
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %e1, 255
  %match.cmp = icmp eq i64 %tag, 23
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.end27, %match.end10
  %match.val41 = load i64, ptr %match.res, align 8, !dbg !13
  ret i64 %match.val41, !dbg !13

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %e1, 8
  %tag2 = call i64 @Option.Some(), !dbg !14
  %call = call i64 @AwaitExpr.__field_get_inner(i64 %payload), !dbg !14
  %shl = shl i64 %call, 8, !dbg !14
  %enum = or i64 %shl, %tag2, !dbg !14
  ret i64 %enum, !dbg !14

match.next:                                       ; preds = %entry
  %match.cmp4 = icmp eq i64 %tag, 12, !dbg !14
  br i1 %match.cmp4, label %match.arm3, label %match.next5, !dbg !14

match.arm3:                                       ; preds = %match.next
  %payload6 = ashr i64 %e1, 8, !dbg !14
  %call7 = call i64 @PropagateExpr.__field_get_x(i64 %payload6), !dbg !15
  %px = alloca i64, align 8, !dbg !15
  store i64 %call7, ptr %px, align 8, !dbg !15
    #dbg_declare(ptr %px, !6, !DIExpression(), !16)
  %match.res8 = alloca i64, align 8, !dbg !15
  store i64 0, ptr %match.res8, align 8, !dbg !15
  %tag9 = and i64 %call7, 255, !dbg !15
  %match.cmp12 = icmp eq i64 %tag9, 23, !dbg !15
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !15

match.next5:                                      ; preds = %match.next
  %match.cmp21 = icmp eq i64 %tag, 13, !dbg !17
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !17

match.end10:                                      ; No predecessors!
  %match.val = load i64, ptr %match.res8, align 8, !dbg !17
  store i64 %match.val, ptr %match.res, align 8, !dbg !17
  br label %match.end, !dbg !17

match.arm11:                                      ; preds = %match.arm3
  %payload14 = ashr i64 %call7, 8, !dbg !15
  %tag15 = call i64 @Option.Some(), !dbg !18
  %call16 = call i64 @AwaitExpr.__field_get_inner(i64 %payload14), !dbg !18
  %shl17 = shl i64 %call16, 8, !dbg !18
  %enum18 = or i64 %shl17, %tag15, !dbg !18
  ret i64 %enum18, !dbg !18

match.next13:                                     ; preds = %match.arm3
  br label %match.arm19, !dbg !18

match.arm19:                                      ; preds = %match.next13
  %etag = call i64 @Option.None(), !dbg !17
  ret i64 %etag, !dbg !17

match.arm20:                                      ; preds = %match.next5
  %payload23 = ashr i64 %e1, 8, !dbg !17
  %call24 = call i64 @FallbackExpr.__field_get_x(i64 %payload23), !dbg !19
  %fx = alloca i64, align 8, !dbg !19
  store i64 %call24, ptr %fx, align 8, !dbg !19
    #dbg_declare(ptr %fx, !8, !DIExpression(), !20)
  %match.res25 = alloca i64, align 8, !dbg !19
  store i64 0, ptr %match.res25, align 8, !dbg !19
  %tag26 = and i64 %call24, 255, !dbg !19
  %match.cmp29 = icmp eq i64 %tag26, 23, !dbg !19
  br i1 %match.cmp29, label %match.arm28, label %match.next30, !dbg !19

match.next22:                                     ; preds = %match.next5
  br label %match.arm39, !dbg !21

match.end27:                                      ; No predecessors!
  %match.val38 = load i64, ptr %match.res25, align 8, !dbg !21
  store i64 %match.val38, ptr %match.res, align 8, !dbg !21
  br label %match.end, !dbg !21

match.arm28:                                      ; preds = %match.arm20
  %payload31 = ashr i64 %call24, 8, !dbg !19
  %tag32 = call i64 @Option.Some(), !dbg !22
  %call33 = call i64 @AwaitExpr.__field_get_inner(i64 %payload31), !dbg !22
  %shl34 = shl i64 %call33, 8, !dbg !22
  %enum35 = or i64 %shl34, %tag32, !dbg !22
  ret i64 %enum35, !dbg !22

match.next30:                                     ; preds = %match.arm20
  br label %match.arm36, !dbg !22

match.arm36:                                      ; preds = %match.next30
  %etag37 = call i64 @Option.None(), !dbg !21
  ret i64 %etag37, !dbg !21

match.arm39:                                      ; preds = %match.next22
  %etag40 = call i64 @Option.None(), !dbg !13
  ret i64 %etag40, !dbg !13
}

declare i64 @Option.Some()

declare i64 @AwaitExpr.__field_get_inner(i64)

declare i64 @PropagateExpr.__field_get_x(i64)

declare i64 @Option.None()

declare i64 @FallbackExpr.__field_get_x(i64)

define i64 @expr_is_await_wrapper(i64 %0) !dbg !23 {
entry:
  %e = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %e, align 8, !dbg !13
  %e1 = load i64, ptr %e, align 8, !dbg !13, !tbaa !9
  %call = call i64 @extract_await_inner(i64 %e1), !dbg !13
  %match.res = alloca i64, align 8, !dbg !13
  store i64 0, ptr %match.res, align 8, !dbg !13
  %tag = and i64 %call, 255, !dbg !13
  %tag.val = call i64 @Option.Some(), !dbg !13
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !13
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !13

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !24
  ret i64 %match.val, !dbg !24

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call, 8, !dbg !13
  ret i64 1, !dbg !25

match.next:                                       ; preds = %entry
  %tag.val3 = call i64 @Option.None(), !dbg !25
  %match.cmp4 = icmp eq i64 %tag, %tag.val3, !dbg !25
  br i1 %match.cmp4, label %match.arm2, label %match.end, !dbg !25

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !24
}

define i64 @expr_is_propagate_await(i64 %0) !dbg !26 {
entry:
  %e = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %e, align 8, !dbg !24
  %e1 = load i64, ptr %e, align 8, !dbg !24, !tbaa !9
  %match.res = alloca i64, align 8, !dbg !24
  store i64 0, ptr %match.res, align 8, !dbg !24
  %tag = and i64 %e1, 255, !dbg !24
  %match.cmp = icmp eq i64 %tag, 12, !dbg !24
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !24

match.end:                                        ; preds = %match.end4
  %match.val11 = load i64, ptr %match.res, align 8, !dbg !29
  ret i64 %match.val11, !dbg !29

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %e1, 8, !dbg !24
  %call = call i64 @PropagateExpr.__field_get_x(i64 %payload), !dbg !30
  %px = alloca i64, align 8, !dbg !30
  store i64 %call, ptr %px, align 8, !dbg !30
    #dbg_declare(ptr %px, !28, !DIExpression(), !31)
  %match.res2 = alloca i64, align 8, !dbg !30
  store i64 0, ptr %match.res2, align 8, !dbg !30
  %tag3 = and i64 %call, 255, !dbg !30
  %match.cmp6 = icmp eq i64 %tag3, 23, !dbg !30
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !30

match.next:                                       ; preds = %entry
  br label %match.arm10, !dbg !32

match.end4:                                       ; No predecessors!
  %match.val = load i64, ptr %match.res2, align 8, !dbg !32
  store i64 %match.val, ptr %match.res, align 8, !dbg !32
  br label %match.end, !dbg !32

match.arm5:                                       ; preds = %match.arm
  %payload8 = ashr i64 %call, 8, !dbg !30
  ret i64 1, !dbg !33

match.next7:                                      ; preds = %match.arm
  br label %match.arm9, !dbg !33

match.arm9:                                       ; preds = %match.next7
  ret i64 0, !dbg !32

match.arm10:                                      ; preds = %match.next
  ret i64 0, !dbg !29
}

define i64 @expr_is_fallback_await(i64 %0) !dbg !34 {
entry:
  %e = alloca i64, align 8, !dbg !29
  store i64 %0, ptr %e, align 8, !dbg !29
  %e1 = load i64, ptr %e, align 8, !dbg !29, !tbaa !9
  %match.res = alloca i64, align 8, !dbg !29
  store i64 0, ptr %match.res, align 8, !dbg !29
  %tag = and i64 %e1, 255, !dbg !29
  %match.cmp = icmp eq i64 %tag, 13, !dbg !29
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !29

match.end:                                        ; preds = %match.end4
  %match.val11 = load i64, ptr %match.res, align 8, !dbg !37
  ret i64 %match.val11, !dbg !37

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %e1, 8, !dbg !29
  %call = call i64 @FallbackExpr.__field_get_x(i64 %payload), !dbg !38
  %fx = alloca i64, align 8, !dbg !38
  store i64 %call, ptr %fx, align 8, !dbg !38
    #dbg_declare(ptr %fx, !36, !DIExpression(), !39)
  %match.res2 = alloca i64, align 8, !dbg !38
  store i64 0, ptr %match.res2, align 8, !dbg !38
  %tag3 = and i64 %call, 255, !dbg !38
  %match.cmp6 = icmp eq i64 %tag3, 23, !dbg !38
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !38

match.next:                                       ; preds = %entry
  br label %match.arm10, !dbg !40

match.end4:                                       ; No predecessors!
  %match.val = load i64, ptr %match.res2, align 8, !dbg !40
  store i64 %match.val, ptr %match.res, align 8, !dbg !40
  br label %match.end, !dbg !40

match.arm5:                                       ; preds = %match.arm
  %payload8 = ashr i64 %call, 8, !dbg !38
  ret i64 1, !dbg !41

match.next7:                                      ; preds = %match.arm
  br label %match.arm9, !dbg !41

match.arm9:                                       ; preds = %match.next7
  ret i64 0, !dbg !40

match.arm10:                                      ; preds = %match.next
  ret i64 0, !dbg !37
}

define i64 @is_await_binding_stmt(i64 %0) !dbg !42 {
entry:
  %s = alloca i64, align 8, !dbg !37
  store i64 %0, ptr %s, align 8, !dbg !37
  %s1 = load i64, ptr %s, align 8, !dbg !37, !tbaa !9
  %match.res = alloca i64, align 8, !dbg !37
  store i64 0, ptr %match.res, align 8, !dbg !37
  %tag = and i64 %s1, 255, !dbg !37
  %match.cmp = icmp eq i64 %tag, 4, !dbg !37
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !37

match.end:                                        ; preds = %match.end10
  %match.val20 = load i64, ptr %match.res, align 8, !dbg !46
  ret i64 %match.val20, !dbg !46

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %s1, 8, !dbg !37
  %call = call i64 @ConstDeclStmt.__field_get_value(i64 %payload), !dbg !47
  %v = alloca i64, align 8, !dbg !47
  store i64 %call, ptr %v, align 8, !dbg !47
    #dbg_declare(ptr %v, !44, !DIExpression(), !48)
  %call2 = call i64 @expr_is_await_wrapper(i64 %call), !dbg !49
  ret i64 %call2, !dbg !49

match.next:                                       ; preds = %entry
  %match.cmp4 = icmp eq i64 %tag, 3, !dbg !49
  br i1 %match.cmp4, label %match.arm3, label %match.next5, !dbg !49

match.arm3:                                       ; preds = %match.next
  %payload6 = ashr i64 %s1, 8, !dbg !49
  %call7 = call i64 @VarDeclStmt.__field_get_value(i64 %payload6), !dbg !50
  %vv = alloca i64, align 8, !dbg !50
  store i64 %call7, ptr %vv, align 8, !dbg !50
    #dbg_declare(ptr %vv, !45, !DIExpression(), !51)
  %match.res8 = alloca i64, align 8, !dbg !50
  store i64 0, ptr %match.res8, align 8, !dbg !50
  %tag9 = and i64 %call7, 255, !dbg !50
  %tag.val = call i64 @Option.Some(), !dbg !50
  %match.cmp12 = icmp eq i64 %tag9, %tag.val, !dbg !50
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !50

match.next5:                                      ; preds = %match.next
  br label %match.arm19, !dbg !52

match.end10:                                      ; preds = %match.next13
  %match.val = load i64, ptr %match.res8, align 8, !dbg !52
  store i64 %match.val, ptr %match.res, align 8, !dbg !52
  br label %match.end, !dbg !52

match.arm11:                                      ; preds = %match.arm3
  %payload14 = ashr i64 %call7, 8, !dbg !50
  %call15 = call i64 @expr_is_await_wrapper(i64 %payload14), !dbg !53
  ret i64 %call15, !dbg !53

match.next13:                                     ; preds = %match.arm3
  %tag.val17 = call i64 @Option.None(), !dbg !53
  %match.cmp18 = icmp eq i64 %tag9, %tag.val17, !dbg !53
  br i1 %match.cmp18, label %match.arm16, label %match.end10, !dbg !53

match.arm16:                                      ; preds = %match.next13
  ret i64 0, !dbg !52

match.arm19:                                      ; preds = %match.next5
  ret i64 0, !dbg !46
}

declare i64 @ConstDeclStmt.__field_get_value(i64)

declare i64 @VarDeclStmt.__field_get_value(i64)

define i64 @is_await_discard_stmt(i64 %0) !dbg !54 {
entry:
  %s = alloca i64, align 8, !dbg !46
  store i64 %0, ptr %s, align 8, !dbg !46
  %s1 = load i64, ptr %s, align 8, !dbg !46, !tbaa !9
  %match.res = alloca i64, align 8, !dbg !46
  store i64 0, ptr %match.res, align 8, !dbg !46
  %tag = and i64 %s1, 255, !dbg !46
  %match.cmp = icmp eq i64 %tag, 0, !dbg !46
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !46

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !57
  ret i64 %match.val, !dbg !57

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %s1, 8, !dbg !46
  %call = call i64 @ExprStmt.__field_get_expr(i64 %payload), !dbg !58
  %e = alloca i64, align 8, !dbg !58
  store i64 %call, ptr %e, align 8, !dbg !58
    #dbg_declare(ptr %e, !56, !DIExpression(), !59)
  %call2 = call i64 @expr_is_await_wrapper(i64 %call), !dbg !60
  ret i64 %call2, !dbg !60

match.next:                                       ; preds = %entry
  br label %match.arm3, !dbg !60

match.arm3:                                       ; preds = %match.next
  ret i64 0, !dbg !57
}

declare i64 @ExprStmt.__field_get_expr(i64)

define i64 @is_await_stmt(i64 %0) !dbg !61 {
entry:
  %s = alloca i64, align 8, !dbg !57
  store i64 %0, ptr %s, align 8, !dbg !57
  %s1 = load i64, ptr %s, align 8, !dbg !57, !tbaa !9
  %call = call i64 @is_await_binding_stmt(i64 %s1), !dbg !57
  %cond = trunc i64 %call to i1, !dbg !57
  br i1 %cond, label %then, label %else, !dbg !57

then:                                             ; preds = %entry
  ret i64 1, !dbg !62

else:                                             ; preds = %entry
  br label %merge, !dbg !62

merge:                                            ; preds = %else
  %s2 = load i64, ptr %s, align 8, !dbg !63, !tbaa !9
  %call3 = call i64 @is_await_discard_stmt(i64 %s2), !dbg !63
  ret i64 %call3, !dbg !63
}

define i64 @count_awaits_top_level(i64 %0) !dbg !64 {
entry:
  %body = alloca i64, align 8, !dbg !63
  store i64 %0, ptr %body, align 8, !dbg !63
  %n = alloca i64, align 8, !dbg !68
  store i64 0, ptr %n, align 8, !dbg !68, !tbaa !9
    #dbg_declare(ptr %n, !66, !DIExpression(), !69)
  %body1 = load i64, ptr %body, align 8, !dbg !70, !tbaa !9
  %s.ptr = inttoptr i64 %body1 to ptr, !dbg !70
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !70
  %stmts = load i64, ptr %field, align 8, !dbg !70
  %call = call i64 @List.len(i64 %stmts), !dbg !70
  %i = alloca i64, align 8, !dbg !70
  store i64 0, ptr %i, align 8, !dbg !70
  br label %for.cond, !dbg !70

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !70
  %cmp = icmp slt i64 %i2, %call, !dbg !70
  br i1 %cmp, label %for.body, label %for.end, !dbg !70

for.body:                                         ; preds = %for.cond
  %body3 = load i64, ptr %body, align 8, !dbg !71, !tbaa !9
  %s.ptr4 = inttoptr i64 %body3 to ptr, !dbg !71
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !71
  %stmts6 = load i64, ptr %field5, align 8, !dbg !71
  %i7 = load i64, ptr %i, align 8, !dbg !71, !tbaa !9
  %idx = call i64 @List.__index(i64 %stmts6, i64 %i7), !dbg !71
  %s = alloca i64, align 8, !dbg !71
  store i64 %idx, ptr %s, align 8, !dbg !71
    #dbg_declare(ptr %s, !67, !DIExpression(), !72)
  %call8 = call i64 @is_await_stmt(i64 %idx), !dbg !71
  %cond = trunc i64 %call8 to i1, !dbg !71
  br i1 %cond, label %then, label %else, !dbg !71

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !73
  %i.next = add i64 %i.cur, 1, !dbg !73
  store i64 %i.next, ptr %i, align 8, !dbg !73
  br label %for.cond, !dbg !73

for.end:                                          ; preds = %for.cond
  %n10 = load i64, ptr %n, align 8, !dbg !74, !tbaa !9
  ret i64 %n10, !dbg !74

then:                                             ; preds = %for.body
  %n9 = load i64, ptr %n, align 8, !dbg !73, !tbaa !9
  %add = add i64 %n9, 1, !dbg !73
  store i64 %add, ptr %n, align 8, !dbg !73, !tbaa !9
  br label %merge, !dbg !73

else:                                             ; preds = %for.body
  br label %merge, !dbg !73

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !73
  br label %for.inc, !dbg !73
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define i64 @compute_lifted_locals(i64 %0) !dbg !75 {
entry:
  %body = alloca i64, align 8, !dbg !74
  store i64 %0, ptr %body, align 8, !dbg !74
  %await_names = alloca i64, align 8, !dbg !85
  %call = call i64 @List.new(), !dbg !85
  store i64 %call, ptr %await_names, align 8, !dbg !85, !tbaa !9
    #dbg_declare(ptr %await_names, !77, !DIExpression(), !86)
  %body1 = load i64, ptr %body, align 8, !dbg !87, !tbaa !9
  %s.ptr = inttoptr i64 %body1 to ptr, !dbg !87
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !87
  %stmts = load i64, ptr %field, align 8, !dbg !87
  %len = call i64 @List.len(i64 %stmts), !dbg !87
  %__iter_i = alloca i64, align 8, !dbg !87
  %s = alloca i64, align 8, !dbg !87
  store i64 0, ptr %__iter_i, align 8, !dbg !87
  br label %iter.cond, !dbg !87

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !87
  %cmp = icmp slt i64 %i, %len, !dbg !87
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !87

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !87
  %elem = call i64 @List.__index(i64 %stmts, i64 %i.cur), !dbg !87
  store i64 %elem, ptr %s, align 8, !dbg !87
  %s2 = load i64, ptr %s, align 8, !dbg !87, !tbaa !9
  %match.res = alloca i64, align 8, !dbg !87
  store i64 0, ptr %match.res, align 8, !dbg !87
  %tag = and i64 %s2, 255, !dbg !87
  %match.cmp = icmp eq i64 %tag, 4, !dbg !87
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !87

iter.inc:                                         ; preds = %match.end
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !88
  %i.next = add i64 %i.inc, 1, !dbg !88
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !88
  br label %iter.cond, !dbg !88

iter.end:                                         ; preds = %iter.cond
  %lifted = alloca i64, align 8, !dbg !89
  %call47 = call i64 @List.new(), !dbg !89
  store i64 %call47, ptr %lifted, align 8, !dbg !89, !tbaa !9
    #dbg_declare(ptr %lifted, !81, !DIExpression(), !90)
  %await_names48 = load i64, ptr %await_names, align 8, !dbg !91, !tbaa !9
  %call49 = call i64 @List.len(i64 %await_names48), !dbg !91
  %total = alloca i64, align 8, !dbg !91
  store i64 %call49, ptr %total, align 8, !dbg !91
    #dbg_declare(ptr %total, !82, !DIExpression(), !92)
  %eq = icmp eq i64 %call49, 0, !dbg !91
  %eq.i64 = zext i1 %eq to i64, !dbg !91
  %cond50 = trunc i64 %eq.i64 to i1, !dbg !91
  br i1 %cond50, label %then51, label %else52, !dbg !91

match.end:                                        ; preds = %match.arm45, %merge41, %match.end15, %merge
  %match.val46 = load i64, ptr %match.res, align 8, !dbg !88
  br label %iter.inc, !dbg !88

match.arm:                                        ; preds = %iter.body
  %payload = ashr i64 %s2, 8, !dbg !87
  %call3 = call i64 @ConstDeclStmt.__field_get_value(i64 %payload), !dbg !93
  %cv = alloca i64, align 8, !dbg !93
  store i64 %call3, ptr %cv, align 8, !dbg !93
    #dbg_declare(ptr %cv, !78, !DIExpression(), !94)
  %call4 = call i64 @expr_is_await_wrapper(i64 %call3), !dbg !93
  %cond = trunc i64 %call4 to i1, !dbg !93
  br i1 %cond, label %then, label %else, !dbg !93

match.next:                                       ; preds = %iter.body
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !93
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !93

then:                                             ; preds = %match.arm
  %await_names5 = load i64, ptr %await_names, align 8, !dbg !93, !tbaa !9
  %call6 = call i64 @ConstDeclStmt.__field_get_name(i64 %payload), !dbg !93
  %call7 = call i64 @List.push(i64 %await_names5, i64 %call6), !dbg !93
  br label %merge, !dbg !93

else:                                             ; preds = %match.arm
  br label %merge, !dbg !93

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call7, %then ], [ 0, %else ], !dbg !93
  store i64 %ifval, ptr %match.res, align 8, !dbg !93
  br label %match.end, !dbg !93

match.arm8:                                       ; preds = %match.next
  %payload11 = ashr i64 %s2, 8, !dbg !93
  %call12 = call i64 @VarDeclStmt.__field_get_value(i64 %payload11), !dbg !95
  %vv = alloca i64, align 8, !dbg !95
  store i64 %call12, ptr %vv, align 8, !dbg !95
    #dbg_declare(ptr %vv, !79, !DIExpression(), !96)
  %match.res13 = alloca i64, align 8, !dbg !95
  store i64 0, ptr %match.res13, align 8, !dbg !95
  %tag14 = and i64 %call12, 255, !dbg !95
  %tag.val = call i64 @Option.Some(), !dbg !95
  %match.cmp17 = icmp eq i64 %tag14, %tag.val, !dbg !95
  br i1 %match.cmp17, label %match.arm16, label %match.next18, !dbg !95

match.next10:                                     ; preds = %match.next
  %match.cmp33 = icmp eq i64 %tag, 0, !dbg !95
  br i1 %match.cmp33, label %match.arm32, label %match.next34, !dbg !95

match.end15:                                      ; preds = %match.arm29, %match.next18, %merge24
  %match.val = load i64, ptr %match.res13, align 8, !dbg !95
  store i64 %match.val, ptr %match.res, align 8, !dbg !95
  br label %match.end, !dbg !95

match.arm16:                                      ; preds = %match.arm8
  %payload19 = ashr i64 %call12, 8, !dbg !95
  %call20 = call i64 @expr_is_await_wrapper(i64 %payload19), !dbg !95
  %cond21 = trunc i64 %call20 to i1, !dbg !95
  br i1 %cond21, label %then22, label %else23, !dbg !95

match.next18:                                     ; preds = %match.arm8
  %tag.val30 = call i64 @Option.None(), !dbg !95
  %match.cmp31 = icmp eq i64 %tag14, %tag.val30, !dbg !95
  br i1 %match.cmp31, label %match.arm29, label %match.end15, !dbg !95

then22:                                           ; preds = %match.arm16
  %await_names25 = load i64, ptr %await_names, align 8, !dbg !95, !tbaa !9
  %call26 = call i64 @VarDeclStmt.__field_get_name(i64 %payload11), !dbg !95
  %call27 = call i64 @List.push(i64 %await_names25, i64 %call26), !dbg !95
  br label %merge24, !dbg !95

else23:                                           ; preds = %match.arm16
  br label %merge24, !dbg !95

merge24:                                          ; preds = %else23, %then22
  %ifval28 = phi i64 [ %call27, %then22 ], [ 0, %else23 ], !dbg !95
  store i64 %ifval28, ptr %match.res13, align 8, !dbg !95
  br label %match.end15, !dbg !95

match.arm29:                                      ; preds = %match.next18
  br label %match.end15, !dbg !95

match.arm32:                                      ; preds = %match.next10
  %payload35 = ashr i64 %s2, 8, !dbg !95
  %call36 = call i64 @ExprStmt.__field_get_expr(i64 %payload35), !dbg !88
  %ee = alloca i64, align 8, !dbg !88
  store i64 %call36, ptr %ee, align 8, !dbg !88
    #dbg_declare(ptr %ee, !80, !DIExpression(), !97)
  %call37 = call i64 @expr_is_await_wrapper(i64 %call36), !dbg !88
  %cond38 = trunc i64 %call37 to i1, !dbg !88
  br i1 %cond38, label %then39, label %else40, !dbg !88

match.next34:                                     ; preds = %match.next10
  br label %match.arm45, !dbg !88

then39:                                           ; preds = %match.arm32
  %await_names42 = load i64, ptr %await_names, align 8, !dbg !88, !tbaa !9
  %call43 = call i64 @List.push(i64 %await_names42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !88
  br label %merge41, !dbg !88

else40:                                           ; preds = %match.arm32
  br label %merge41, !dbg !88

merge41:                                          ; preds = %else40, %then39
  %ifval44 = phi i64 [ %call43, %then39 ], [ 0, %else40 ], !dbg !88
  store i64 %ifval44, ptr %match.res, align 8, !dbg !88
  br label %match.end, !dbg !88

match.arm45:                                      ; preds = %match.next34
  br label %match.end, !dbg !88

then51:                                           ; preds = %iter.end
  %lifted54 = load i64, ptr %lifted, align 8, !dbg !98, !tbaa !9
  ret i64 %lifted54, !dbg !98

else52:                                           ; preds = %iter.end
  br label %merge53, !dbg !98

merge53:                                          ; preds = %else52
  %k = alloca i64, align 8, !dbg !99
  store i64 0, ptr %k, align 8, !dbg !99, !tbaa !9
    #dbg_declare(ptr %k, !83, !DIExpression(), !100)
  br label %while.cond, !dbg !101

while.cond:                                       ; preds = %merge65, %merge53
  %k55 = load i64, ptr %k, align 8, !dbg !101, !tbaa !9
  %sub = sub i64 %call49, 1, !dbg !101
  %lt = icmp slt i64 %k55, %sub, !dbg !101
  %lt.i64 = zext i1 %lt to i64, !dbg !101
  %cond56 = trunc i64 %lt.i64 to i1, !dbg !101
  br i1 %cond56, label %while.body, label %while.end, !dbg !101

while.body:                                       ; preds = %while.cond
  %await_names57 = load i64, ptr %await_names, align 8, !dbg !102, !tbaa !9
  %k58 = load i64, ptr %k, align 8, !dbg !102, !tbaa !9
  %idx = call i64 @List.__index(i64 %await_names57, i64 %k58), !dbg !102
  %nm = alloca i64, align 8, !dbg !102
  store i64 %idx, ptr %nm, align 8, !dbg !102
    #dbg_declare(ptr %nm, !84, !DIExpression(), !103)
  %call59 = call i64 @str_eq(i64 %idx, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !102
  %eq60 = icmp eq i64 %call59, 0, !dbg !102
  %eq.i6461 = zext i1 %eq60 to i64, !dbg !102
  %cond62 = trunc i64 %eq.i6461 to i1, !dbg !102
  br i1 %cond62, label %then63, label %else64, !dbg !102

while.end:                                        ; preds = %while.cond
  %lifted70 = load i64, ptr %lifted, align 8, !dbg !104, !tbaa !9
  ret i64 %lifted70, !dbg !104

then63:                                           ; preds = %while.body
  %lifted66 = load i64, ptr %lifted, align 8, !dbg !102, !tbaa !9
  %call67 = call i64 @List.push(i64 %lifted66, i64 %idx), !dbg !102
  br label %merge65, !dbg !102

else64:                                           ; preds = %while.body
  br label %merge65, !dbg !102

merge65:                                          ; preds = %else64, %then63
  %ifval68 = phi i64 [ %call67, %then63 ], [ 0, %else64 ], !dbg !102
  %k69 = load i64, ptr %k, align 8, !dbg !105, !tbaa !9
  %add = add i64 %k69, 1, !dbg !105
  store i64 %add, ptr %k, align 8, !dbg !105, !tbaa !9
  br label %while.cond, !dbg !105
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare i64 @ConstDeclStmt.__field_get_name(i64)

declare i64 @VarDeclStmt.__field_get_name(i64)

declare i64 @str_eq(i64, i64)

define i64 @collect_param_names(i64 %0) !dbg !106 {
entry:
  %fd = alloca i64, align 8, !dbg !104
  store i64 %0, ptr %fd, align 8, !dbg !104
  %out = alloca i64, align 8, !dbg !109
  %call = call i64 @List.new(), !dbg !109
  store i64 %call, ptr %out, align 8, !dbg !109, !tbaa !9
    #dbg_declare(ptr %out, !108, !DIExpression(), !110)
  %fd1 = load i64, ptr %fd, align 8, !dbg !111, !tbaa !9
  %s.ptr = inttoptr i64 %fd1 to ptr, !dbg !111
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !111
  %params = load i64, ptr %field, align 8, !dbg !111
  %len = call i64 @List.len(i64 %params), !dbg !111
  %__iter_i = alloca i64, align 8, !dbg !111
  %p = alloca i64, align 8, !dbg !111
  store i64 0, ptr %__iter_i, align 8, !dbg !111
  br label %iter.cond, !dbg !111

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !111
  %cmp = icmp slt i64 %i, %len, !dbg !111
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !111

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !111
  %elem = call i64 @List.__index(i64 %params, i64 %i.cur), !dbg !111
  store i64 %elem, ptr %p, align 8, !dbg !111
  %out2 = load i64, ptr %out, align 8, !dbg !111, !tbaa !9
  %p3 = load i64, ptr %p, align 8, !dbg !111, !tbaa !9
  %call4 = call i64 @Param.__field_get_name(i64 %p3), !dbg !111
  %call5 = call i64 @List.push(i64 %out2, i64 %call4), !dbg !111
  br label %iter.inc, !dbg !111

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !111
  %i.next = add i64 %i.inc, 1, !dbg !111
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !111
  br label %iter.cond, !dbg !111

iter.end:                                         ; preds = %iter.cond
  %out6 = load i64, ptr %out, align 8, !dbg !112, !tbaa !9
  ret i64 %out6, !dbg !112
}

declare i64 @Param.__field_get_name(i64)

define i64 @collect_async_names(i64 %0) !dbg !113 {
entry:
  %decls = alloca i64, align 8, !dbg !112
  store i64 %0, ptr %decls, align 8, !dbg !112
  %out = alloca i64, align 8, !dbg !116
  %call = call i64 @List.new(), !dbg !116
  store i64 %call, ptr %out, align 8, !dbg !116, !tbaa !9
    #dbg_declare(ptr %out, !115, !DIExpression(), !117)
  %decls1 = load i64, ptr %decls, align 8, !dbg !118, !tbaa !9
  %tlen = call i64 @__typed_list_len(i64 %decls1), !dbg !118
  %__iter_i = alloca i64, align 8, !dbg !118
  %d = alloca i64, align 8, !dbg !118
  store i64 0, ptr %__iter_i, align 8, !dbg !118
  br label %iter.cond, !dbg !118

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !118
  %cmp = icmp slt i64 %i, %tlen, !dbg !118
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !118

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !118
  %tget = call i64 @__typed_list_get_8(i64 %decls1, i64 %i.cur), !dbg !118
  store i64 %tget, ptr %d, align 8, !dbg !118
  %d2 = load i64, ptr %d, align 8, !dbg !118, !tbaa !9
  %match.res = alloca i64, align 8, !dbg !118
  store i64 0, ptr %match.res, align 8, !dbg !118
  %tag = and i64 %d2, 255, !dbg !118
  %match.cmp = icmp eq i64 %tag, 0, !dbg !118
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !118

iter.inc:                                         ; preds = %match.end
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !118
  %i.next = add i64 %i.inc, 1, !dbg !118
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !118
  br label %iter.cond, !dbg !118

iter.end:                                         ; preds = %iter.cond
  %out7 = load i64, ptr %out, align 8, !dbg !119, !tbaa !9
  ret i64 %out7, !dbg !119

match.end:                                        ; preds = %match.arm6, %merge
  %match.val = load i64, ptr %match.res, align 8, !dbg !118
  br label %iter.inc, !dbg !118

match.arm:                                        ; preds = %iter.body
  %payload = ashr i64 %d2, 8, !dbg !118
  %call3 = call i64 @is_async_fn(i64 %payload), !dbg !118
  %cond = trunc i64 %call3 to i1, !dbg !118
  br i1 %cond, label %then, label %else, !dbg !118

match.next:                                       ; preds = %iter.body
  br label %match.arm6, !dbg !118

then:                                             ; preds = %match.arm
  %out4 = load i64, ptr %out, align 8, !dbg !118, !tbaa !9
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !118
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !118
  %name = load i64, ptr %field, align 8, !dbg !118
  %call5 = call i64 @List.push(i64 %out4, i64 %name), !dbg !118
  br label %merge, !dbg !118

else:                                             ; preds = %match.arm
  br label %merge, !dbg !118

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call5, %then ], [ 0, %else ], !dbg !118
  store i64 %ifval, ptr %match.res, align 8, !dbg !118
  br label %match.end, !dbg !118

match.arm6:                                       ; preds = %match.next
  br label %match.end, !dbg !118
}

declare i64 @__typed_list_len(i64)

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @is_async_fn(i64)

define i64 @rewrite_expr(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !120 {
entry:
  %e = alloca i64, align 8, !dbg !119
  store i64 %0, ptr %e, align 8, !dbg !119
  %params = alloca i64, align 8, !dbg !119
  store i64 %1, ptr %params, align 8, !dbg !119
  %lifted = alloca i64, align 8, !dbg !119
  store i64 %2, ptr %lifted, align 8, !dbg !119
  %async_names = alloca i64, align 8, !dbg !119
  store i64 %3, ptr %async_names, align 8, !dbg !119
  %e1 = load i64, ptr %e, align 8, !dbg !119, !tbaa !9
  %match.res = alloca i64, align 8, !dbg !119
  store i64 0, ptr %match.res, align 8, !dbg !119
  %tag = and i64 %e1, 255, !dbg !119
  %match.cmp = icmp eq i64 %tag, 0, !dbg !119
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !119

match.end:                                        ; preds = %match.next787
  %match.val824 = load i64, ptr %match.res, align 8, !dbg !182
  ret i64 %match.val824, !dbg !182

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %e1, 8, !dbg !119
  %params2 = load i64, ptr %params, align 8, !dbg !119, !tbaa !9
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !119
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !119
  %name = load i64, ptr %field, align 8, !dbg !119
  %call = call i64 @names_contains(i64 %params2, i64 %name), !dbg !119
  %cond = trunc i64 %call to i1, !dbg !119
  br i1 %cond, label %then, label %else, !dbg !119

match.next:                                       ; preds = %entry
  %match.cmp35 = icmp eq i64 %tag, 1, !dbg !183
  br i1 %match.cmp35, label %match.arm34, label %match.next36, !dbg !183

then:                                             ; preds = %match.arm
  %s.ptr3 = inttoptr i64 %payload to ptr, !dbg !184
  %field4 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !184
  %name5 = load i64, ptr %field4, align 8, !dbg !184
  %call6 = call i64 @ast_arg_field_name(i64 %name5), !dbg !184
  %s.ptr7 = inttoptr i64 %payload to ptr, !dbg !184
  %field8 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !184
  %pos = load i64, ptr %field8, align 8, !dbg !184
  %call9 = call i64 @mk_frame_field(i64 %call6, i64 %pos), !dbg !184
  ret i64 %call9, !dbg !184

else:                                             ; preds = %match.arm
  br label %merge, !dbg !184

merge:                                            ; preds = %else
  %lifted10 = load i64, ptr %lifted, align 8, !dbg !184, !tbaa !9
  %s.ptr11 = inttoptr i64 %payload to ptr, !dbg !184
  %field12 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !184
  %name13 = load i64, ptr %field12, align 8, !dbg !184
  %call14 = call i64 @names_contains(i64 %lifted10, i64 %name13), !dbg !184
  %cond15 = trunc i64 %call14 to i1, !dbg !184
  br i1 %cond15, label %then16, label %else17, !dbg !184

then16:                                           ; preds = %merge
  %s.ptr19 = inttoptr i64 %payload to ptr, !dbg !185
  %field20 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr19, i32 0, i32 0, !dbg !185
  %name21 = load i64, ptr %field20, align 8, !dbg !185
  %s.ptr22 = inttoptr i64 %payload to ptr, !dbg !185
  %field23 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr22, i32 0, i32 1, !dbg !185
  %pos24 = load i64, ptr %field23, align 8, !dbg !185
  %call25 = call i64 @mk_frame_field(i64 %name21, i64 %pos24), !dbg !185
  ret i64 %call25, !dbg !185

else17:                                           ; preds = %merge
  br label %merge18, !dbg !185

merge18:                                          ; preds = %else17
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !183
  %s.ptr26 = inttoptr i64 %payload to ptr, !dbg !183
  %field27 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr26, i32 0, i32 0, !dbg !183
  %name28 = load i64, ptr %field27, align 8, !dbg !183
  %field29 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !183
  store i64 %name28, ptr %field29, align 8, !dbg !183
  %s.ptr30 = inttoptr i64 %payload to ptr, !dbg !183
  %field31 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr30, i32 0, i32 1, !dbg !183
  %pos32 = load i64, ptr %field31, align 8, !dbg !183
  %field33 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !183
  store i64 %pos32, ptr %field33, align 8, !dbg !183
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !183
  %shl = shl i64 %struct.i64, 8, !dbg !183
  %enum = or i64 %shl, 0, !dbg !183
  ret i64 %enum, !dbg !183

match.arm34:                                      ; preds = %match.next
  %payload37 = ashr i64 %e1, 8, !dbg !183
  %struct38 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !186
  %s.ptr39 = inttoptr i64 %payload37 to ptr, !dbg !186
  %field40 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr39, i32 0, i32 0, !dbg !186
  %value = load i64, ptr %field40, align 8, !dbg !186
  %field41 = getelementptr inbounds nuw { i64, i64 }, ptr %struct38, i32 0, i32 0, !dbg !186
  store i64 %value, ptr %field41, align 8, !dbg !186
  %s.ptr42 = inttoptr i64 %payload37 to ptr, !dbg !186
  %field43 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr42, i32 0, i32 1, !dbg !186
  %pos44 = load i64, ptr %field43, align 8, !dbg !186
  %field45 = getelementptr inbounds nuw { i64, i64 }, ptr %struct38, i32 0, i32 1, !dbg !186
  store i64 %pos44, ptr %field45, align 8, !dbg !186
  %struct.i6446 = ptrtoint ptr %struct38 to i64, !dbg !186
  %shl47 = shl i64 %struct.i6446, 8, !dbg !186
  %enum48 = or i64 %shl47, 1, !dbg !186
  ret i64 %enum48, !dbg !186

match.next36:                                     ; preds = %match.next
  %match.cmp50 = icmp eq i64 %tag, 2, !dbg !186
  br i1 %match.cmp50, label %match.arm49, label %match.next51, !dbg !186

match.arm49:                                      ; preds = %match.next36
  %payload52 = ashr i64 %e1, 8, !dbg !186
  %struct53 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !187
  %s.ptr54 = inttoptr i64 %payload52 to ptr, !dbg !187
  %field55 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr54, i32 0, i32 0, !dbg !187
  %value56 = load i64, ptr %field55, align 8, !dbg !187
  %field57 = getelementptr inbounds nuw { i64, i64 }, ptr %struct53, i32 0, i32 0, !dbg !187
  store i64 %value56, ptr %field57, align 8, !dbg !187
  %s.ptr58 = inttoptr i64 %payload52 to ptr, !dbg !187
  %field59 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr58, i32 0, i32 1, !dbg !187
  %pos60 = load i64, ptr %field59, align 8, !dbg !187
  %field61 = getelementptr inbounds nuw { i64, i64 }, ptr %struct53, i32 0, i32 1, !dbg !187
  store i64 %pos60, ptr %field61, align 8, !dbg !187
  %struct.i6462 = ptrtoint ptr %struct53 to i64, !dbg !187
  %shl63 = shl i64 %struct.i6462, 8, !dbg !187
  %enum64 = or i64 %shl63, 2, !dbg !187
  ret i64 %enum64, !dbg !187

match.next51:                                     ; preds = %match.next36
  %match.cmp66 = icmp eq i64 %tag, 3, !dbg !187
  br i1 %match.cmp66, label %match.arm65, label %match.next67, !dbg !187

match.arm65:                                      ; preds = %match.next51
  %payload68 = ashr i64 %e1, 8, !dbg !187
  %struct69 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !188
  %s.ptr70 = inttoptr i64 %payload68 to ptr, !dbg !188
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 0, !dbg !188
  %value72 = load i64, ptr %field71, align 8, !dbg !188
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct69, i32 0, i32 0, !dbg !188
  store i64 %value72, ptr %field73, align 8, !dbg !188
  %s.ptr74 = inttoptr i64 %payload68 to ptr, !dbg !188
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 1, !dbg !188
  %pos76 = load i64, ptr %field75, align 8, !dbg !188
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct69, i32 0, i32 1, !dbg !188
  store i64 %pos76, ptr %field77, align 8, !dbg !188
  %s.ptr78 = inttoptr i64 %payload68 to ptr, !dbg !188
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr78, i32 0, i32 2, !dbg !188
  %raw = load i64, ptr %field79, align 8, !dbg !188
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct69, i32 0, i32 2, !dbg !188
  store i64 %raw, ptr %field80, align 8, !dbg !188
  %s.ptr81 = inttoptr i64 %payload68 to ptr, !dbg !188
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 3, !dbg !188
  %multiline = load i64, ptr %field82, align 8, !dbg !188
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct69, i32 0, i32 3, !dbg !188
  store i64 %multiline, ptr %field83, align 8, !dbg !188
  %struct.i6484 = ptrtoint ptr %struct69 to i64, !dbg !188
  %shl85 = shl i64 %struct.i6484, 8, !dbg !188
  %enum86 = or i64 %shl85, 3, !dbg !188
  ret i64 %enum86, !dbg !188

match.next67:                                     ; preds = %match.next51
  %match.cmp88 = icmp eq i64 %tag, 24, !dbg !188
  br i1 %match.cmp88, label %match.arm87, label %match.next89, !dbg !188

match.arm87:                                      ; preds = %match.next67
  %payload90 = ashr i64 %e1, 8, !dbg !188
  %call91 = call i64 @InterpStrExpr.__field_get_parts(i64 %payload90), !dbg !189
  %old_parts = alloca i64, align 8, !dbg !189
  store i64 %call91, ptr %old_parts, align 8, !dbg !189
    #dbg_declare(ptr %old_parts, !122, !DIExpression(), !190)
  %call92 = call i64 @InterpStrExpr.__field_get_exprs(i64 %payload90), !dbg !191
  %old_exprs = alloca i64, align 8, !dbg !191
  store i64 %call92, ptr %old_exprs, align 8, !dbg !191
    #dbg_declare(ptr %old_exprs, !123, !DIExpression(), !192)
  %call93 = call i64 @InterpStrExpr.__field_get_pos(i64 %payload90), !dbg !193
  %istr_pos = alloca i64, align 8, !dbg !193
  store i64 %call93, ptr %istr_pos, align 8, !dbg !193
    #dbg_declare(ptr %istr_pos, !124, !DIExpression(), !194)
  %new_parts = alloca i64, align 8, !dbg !195
  %call94 = call i64 @List.new(), !dbg !195
  store i64 %call94, ptr %new_parts, align 8, !dbg !195, !tbaa !9
    #dbg_declare(ptr %new_parts, !125, !DIExpression(), !196)
  %pi = alloca i64, align 8, !dbg !197
  store i64 0, ptr %pi, align 8, !dbg !197, !tbaa !9
    #dbg_declare(ptr %pi, !126, !DIExpression(), !198)
  %call95 = call i64 @List.len(i64 %call91), !dbg !199
  %pn = alloca i64, align 8, !dbg !199
  store i64 %call95, ptr %pn, align 8, !dbg !199
    #dbg_declare(ptr %pn, !127, !DIExpression(), !200)
  br label %while.cond, !dbg !201

match.next89:                                     ; preds = %match.next67
  %match.cmp131 = icmp eq i64 %tag, 4, !dbg !202
  br i1 %match.cmp131, label %match.arm130, label %match.next132, !dbg !202

while.cond:                                       ; preds = %while.body, %match.arm87
  %pi96 = load i64, ptr %pi, align 8, !dbg !201, !tbaa !9
  %lt = icmp slt i64 %pi96, %call95, !dbg !201
  %lt.i64 = zext i1 %lt to i64, !dbg !201
  %cond97 = trunc i64 %lt.i64 to i1, !dbg !201
  br i1 %cond97, label %while.body, label %while.end, !dbg !201

while.body:                                       ; preds = %while.cond
  %new_parts98 = load i64, ptr %new_parts, align 8, !dbg !201, !tbaa !9
  %pi99 = load i64, ptr %pi, align 8, !dbg !201, !tbaa !9
  %idx = call i64 @List.__index(i64 %call91, i64 %pi99), !dbg !201
  %call100 = call i64 @List.push(i64 %new_parts98, i64 %idx), !dbg !201
  %pi101 = load i64, ptr %pi, align 8, !dbg !203, !tbaa !9
  %add = add i64 %pi101, 1, !dbg !203
  store i64 %add, ptr %pi, align 8, !dbg !203, !tbaa !9
  br label %while.cond, !dbg !203

while.end:                                        ; preds = %while.cond
  %new_exprs = alloca i64, align 8, !dbg !204
  %call102 = call i64 @List.new(), !dbg !204
  store i64 %call102, ptr %new_exprs, align 8, !dbg !204, !tbaa !9
    #dbg_declare(ptr %new_exprs, !128, !DIExpression(), !205)
  %call103 = call i64 @List.len(i64 %call92), !dbg !206
  %en = alloca i64, align 8, !dbg !206
  store i64 %call103, ptr %en, align 8, !dbg !206
    #dbg_declare(ptr %en, !129, !DIExpression(), !207)
  %ei = alloca i64, align 8, !dbg !208
  store i64 0, ptr %ei, align 8, !dbg !208, !tbaa !9
    #dbg_declare(ptr %ei, !130, !DIExpression(), !209)
  br label %while.cond104, !dbg !210

while.cond104:                                    ; preds = %while.body105, %while.end
  %ei107 = load i64, ptr %ei, align 8, !dbg !210, !tbaa !9
  %lt108 = icmp slt i64 %ei107, %call103, !dbg !210
  %lt.i64109 = zext i1 %lt108 to i64, !dbg !210
  %cond110 = trunc i64 %lt.i64109 to i1, !dbg !210
  br i1 %cond110, label %while.body105, label %while.end106, !dbg !210

while.body105:                                    ; preds = %while.cond104
  %ei111 = load i64, ptr %ei, align 8, !dbg !211, !tbaa !9
  %idx112 = call i64 @List.__index(i64 %call92, i64 %ei111), !dbg !211
  %old_e = alloca i64, align 8, !dbg !211
  store i64 %idx112, ptr %old_e, align 8, !dbg !211
    #dbg_declare(ptr %old_e, !131, !DIExpression(), !212)
  %new_exprs113 = load i64, ptr %new_exprs, align 8, !dbg !211, !tbaa !9
  %params114 = load i64, ptr %params, align 8, !dbg !211, !tbaa !9
  %lifted115 = load i64, ptr %lifted, align 8, !dbg !211, !tbaa !9
  %async_names116 = load i64, ptr %async_names, align 8, !dbg !211, !tbaa !9
  %call117 = call i64 @rewrite_expr(i64 %idx112, i64 %params114, i64 %lifted115, i64 %async_names116), !dbg !211
  %call118 = call i64 @List.push(i64 %new_exprs113, i64 %call117), !dbg !211
  %ei119 = load i64, ptr %ei, align 8, !dbg !213, !tbaa !9
  %add120 = add i64 %ei119, 1, !dbg !213
  store i64 %add120, ptr %ei, align 8, !dbg !213, !tbaa !9
  br label %while.cond104, !dbg !213

while.end106:                                     ; preds = %while.cond104
  %struct121 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !202
  %new_parts122 = load i64, ptr %new_parts, align 8, !dbg !202, !tbaa !9
  %field123 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct121, i32 0, i32 0, !dbg !202
  store i64 %new_parts122, ptr %field123, align 8, !dbg !202
  %new_exprs124 = load i64, ptr %new_exprs, align 8, !dbg !202, !tbaa !9
  %field125 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct121, i32 0, i32 1, !dbg !202
  store i64 %new_exprs124, ptr %field125, align 8, !dbg !202
  %field126 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct121, i32 0, i32 2, !dbg !202
  store i64 %call93, ptr %field126, align 8, !dbg !202
  %struct.i64127 = ptrtoint ptr %struct121 to i64, !dbg !202
  %shl128 = shl i64 %struct.i64127, 8, !dbg !202
  %enum129 = or i64 %shl128, 24, !dbg !202
  ret i64 %enum129, !dbg !202

match.arm130:                                     ; preds = %match.next89
  %payload133 = ashr i64 %e1, 8, !dbg !202
  %struct134 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !214
  %s.ptr135 = inttoptr i64 %payload133 to ptr, !dbg !214
  %field136 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr135, i32 0, i32 0, !dbg !214
  %value137 = load i64, ptr %field136, align 8, !dbg !214
  %field138 = getelementptr inbounds nuw { i64, i64 }, ptr %struct134, i32 0, i32 0, !dbg !214
  store i64 %value137, ptr %field138, align 8, !dbg !214
  %s.ptr139 = inttoptr i64 %payload133 to ptr, !dbg !214
  %field140 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr139, i32 0, i32 1, !dbg !214
  %pos141 = load i64, ptr %field140, align 8, !dbg !214
  %field142 = getelementptr inbounds nuw { i64, i64 }, ptr %struct134, i32 0, i32 1, !dbg !214
  store i64 %pos141, ptr %field142, align 8, !dbg !214
  %struct.i64143 = ptrtoint ptr %struct134 to i64, !dbg !214
  %shl144 = shl i64 %struct.i64143, 8, !dbg !214
  %enum145 = or i64 %shl144, 4, !dbg !214
  ret i64 %enum145, !dbg !214

match.next132:                                    ; preds = %match.next89
  %match.cmp147 = icmp eq i64 %tag, 5, !dbg !214
  br i1 %match.cmp147, label %match.arm146, label %match.next148, !dbg !214

match.arm146:                                     ; preds = %match.next132
  %payload149 = ashr i64 %e1, 8, !dbg !214
  %s.ptr150 = inttoptr i64 %payload149 to ptr, !dbg !215
  %field151 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr150, i32 0, i32 0, !dbg !215
  %left = load i64, ptr %field151, align 8, !dbg !215
  %params152 = load i64, ptr %params, align 8, !dbg !215, !tbaa !9
  %lifted153 = load i64, ptr %lifted, align 8, !dbg !215, !tbaa !9
  %async_names154 = load i64, ptr %async_names, align 8, !dbg !215, !tbaa !9
  %call155 = call i64 @rewrite_expr(i64 %left, i64 %params152, i64 %lifted153, i64 %async_names154), !dbg !215
  %nl = alloca i64, align 8, !dbg !215
  store i64 %call155, ptr %nl, align 8, !dbg !215
    #dbg_declare(ptr %nl, !132, !DIExpression(), !216)
  %s.ptr156 = inttoptr i64 %payload149 to ptr, !dbg !217
  %field157 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr156, i32 0, i32 3, !dbg !217
  %right = load i64, ptr %field157, align 8, !dbg !217
  %params158 = load i64, ptr %params, align 8, !dbg !217, !tbaa !9
  %lifted159 = load i64, ptr %lifted, align 8, !dbg !217, !tbaa !9
  %async_names160 = load i64, ptr %async_names, align 8, !dbg !217, !tbaa !9
  %call161 = call i64 @rewrite_expr(i64 %right, i64 %params158, i64 %lifted159, i64 %async_names160), !dbg !217
  %nr = alloca i64, align 8, !dbg !217
  store i64 %call161, ptr %nr, align 8, !dbg !217
    #dbg_declare(ptr %nr, !133, !DIExpression(), !218)
  %struct162 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !219
  %field163 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct162, i32 0, i32 0, !dbg !219
  store i64 %call155, ptr %field163, align 8, !dbg !219
  %s.ptr164 = inttoptr i64 %payload149 to ptr, !dbg !219
  %field165 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr164, i32 0, i32 1, !dbg !219
  %op = load i64, ptr %field165, align 8, !dbg !219
  %field166 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct162, i32 0, i32 1, !dbg !219
  store i64 %op, ptr %field166, align 8, !dbg !219
  %s.ptr167 = inttoptr i64 %payload149 to ptr, !dbg !219
  %field168 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr167, i32 0, i32 2, !dbg !219
  %op_pos = load i64, ptr %field168, align 8, !dbg !219
  %field169 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct162, i32 0, i32 2, !dbg !219
  store i64 %op_pos, ptr %field169, align 8, !dbg !219
  %field170 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct162, i32 0, i32 3, !dbg !219
  store i64 %call161, ptr %field170, align 8, !dbg !219
  %struct.i64171 = ptrtoint ptr %struct162 to i64, !dbg !219
  %shl172 = shl i64 %struct.i64171, 8, !dbg !219
  %enum173 = or i64 %shl172, 5, !dbg !219
  ret i64 %enum173, !dbg !219

match.next148:                                    ; preds = %match.next132
  %match.cmp175 = icmp eq i64 %tag, 6, !dbg !219
  br i1 %match.cmp175, label %match.arm174, label %match.next176, !dbg !219

match.arm174:                                     ; preds = %match.next148
  %payload177 = ashr i64 %e1, 8, !dbg !219
  %s.ptr178 = inttoptr i64 %payload177 to ptr, !dbg !220
  %field179 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr178, i32 0, i32 2, !dbg !220
  %x = load i64, ptr %field179, align 8, !dbg !220
  %params180 = load i64, ptr %params, align 8, !dbg !220, !tbaa !9
  %lifted181 = load i64, ptr %lifted, align 8, !dbg !220, !tbaa !9
  %async_names182 = load i64, ptr %async_names, align 8, !dbg !220, !tbaa !9
  %call183 = call i64 @rewrite_expr(i64 %x, i64 %params180, i64 %lifted181, i64 %async_names182), !dbg !220
  %nx = alloca i64, align 8, !dbg !220
  store i64 %call183, ptr %nx, align 8, !dbg !220
    #dbg_declare(ptr %nx, !134, !DIExpression(), !221)
  %struct184 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !222
  %s.ptr185 = inttoptr i64 %payload177 to ptr, !dbg !222
  %field186 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr185, i32 0, i32 0, !dbg !222
  %op187 = load i64, ptr %field186, align 8, !dbg !222
  %field188 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct184, i32 0, i32 0, !dbg !222
  store i64 %op187, ptr %field188, align 8, !dbg !222
  %s.ptr189 = inttoptr i64 %payload177 to ptr, !dbg !222
  %field190 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr189, i32 0, i32 1, !dbg !222
  %op_pos191 = load i64, ptr %field190, align 8, !dbg !222
  %field192 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct184, i32 0, i32 1, !dbg !222
  store i64 %op_pos191, ptr %field192, align 8, !dbg !222
  %field193 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct184, i32 0, i32 2, !dbg !222
  store i64 %call183, ptr %field193, align 8, !dbg !222
  %s.ptr194 = inttoptr i64 %payload177 to ptr, !dbg !222
  %field195 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr194, i32 0, i32 3, !dbg !222
  %is_mut = load i64, ptr %field195, align 8, !dbg !222
  %field196 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct184, i32 0, i32 3, !dbg !222
  store i64 %is_mut, ptr %field196, align 8, !dbg !222
  %struct.i64197 = ptrtoint ptr %struct184 to i64, !dbg !222
  %shl198 = shl i64 %struct.i64197, 8, !dbg !222
  %enum199 = or i64 %shl198, 6, !dbg !222
  ret i64 %enum199, !dbg !222

match.next176:                                    ; preds = %match.next148
  %match.cmp201 = icmp eq i64 %tag, 7, !dbg !222
  br i1 %match.cmp201, label %match.arm200, label %match.next202, !dbg !222

match.arm200:                                     ; preds = %match.next176
  %payload203 = ashr i64 %e1, 8, !dbg !222
  %new_func = alloca i64, align 8, !dbg !223
  %s.ptr204 = inttoptr i64 %payload203 to ptr, !dbg !223
  %field205 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr204, i32 0, i32 0, !dbg !223
  %func = load i64, ptr %field205, align 8, !dbg !223
  %params206 = load i64, ptr %params, align 8, !dbg !223, !tbaa !9
  %lifted207 = load i64, ptr %lifted, align 8, !dbg !223, !tbaa !9
  %async_names208 = load i64, ptr %async_names, align 8, !dbg !223, !tbaa !9
  %call209 = call i64 @rewrite_expr(i64 %func, i64 %params206, i64 %lifted207, i64 %async_names208), !dbg !223
  store i64 %call209, ptr %new_func, align 8, !dbg !223, !tbaa !9
    #dbg_declare(ptr %new_func, !135, !DIExpression(), !224)
  %s.ptr210 = inttoptr i64 %payload203 to ptr, !dbg !223
  %field211 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr210, i32 0, i32 0, !dbg !223
  %func212 = load i64, ptr %field211, align 8, !dbg !223
  %match.res213 = alloca i64, align 8, !dbg !223
  store i64 0, ptr %match.res213, align 8, !dbg !223
  %tag214 = and i64 %func212, 255, !dbg !223
  %match.cmp217 = icmp eq i64 %tag214, 0, !dbg !223
  br i1 %match.cmp217, label %match.arm216, label %match.next218, !dbg !223

match.next202:                                    ; preds = %match.next176
  %match.cmp272 = icmp eq i64 %tag, 8, !dbg !225
  br i1 %match.cmp272, label %match.arm271, label %match.next273, !dbg !225

match.end215:                                     ; preds = %match.arm237, %merge228
  %match.val = load i64, ptr %match.res213, align 8, !dbg !226
  %new_args = alloca i64, align 8, !dbg !227
  %call238 = call i64 @List.new(), !dbg !227
  store i64 %call238, ptr %new_args, align 8, !dbg !227, !tbaa !9
    #dbg_declare(ptr %new_args, !136, !DIExpression(), !228)
  %s.ptr239 = inttoptr i64 %payload203 to ptr, !dbg !229
  %field240 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr239, i32 0, i32 2, !dbg !229
  %args = load i64, ptr %field240, align 8, !dbg !229
  %call241 = call i64 @List.len(i64 %args), !dbg !229
  %i = alloca i64, align 8, !dbg !229
  store i64 0, ptr %i, align 8, !dbg !229
  br label %for.cond, !dbg !229

match.arm216:                                     ; preds = %match.arm200
  %payload219 = ashr i64 %func212, 8, !dbg !223
  %async_names220 = load i64, ptr %async_names, align 8, !dbg !223, !tbaa !9
  %s.ptr221 = inttoptr i64 %payload219 to ptr, !dbg !223
  %field222 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr221, i32 0, i32 0, !dbg !223
  %name223 = load i64, ptr %field222, align 8, !dbg !223
  %call224 = call i64 @names_contains(i64 %async_names220, i64 %name223), !dbg !223
  %cond225 = trunc i64 %call224 to i1, !dbg !223
  br i1 %cond225, label %then226, label %else227, !dbg !223

match.next218:                                    ; preds = %match.arm200
  br label %match.arm237, !dbg !226

then226:                                          ; preds = %match.arm216
  %s.ptr229 = inttoptr i64 %payload219 to ptr, !dbg !226
  %field230 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr229, i32 0, i32 0, !dbg !226
  %name231 = load i64, ptr %field230, align 8, !dbg !226
  %call232 = call i64 @ast_ctor_fn_name(i64 %name231), !dbg !226
  %s.ptr233 = inttoptr i64 %payload219 to ptr, !dbg !226
  %field234 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr233, i32 0, i32 1, !dbg !226
  %pos235 = load i64, ptr %field234, align 8, !dbg !226
  %call236 = call i64 @mk_ident(i64 %call232, i64 %pos235), !dbg !226
  store i64 %call236, ptr %new_func, align 8, !dbg !226, !tbaa !9
  br label %merge228, !dbg !226

else227:                                          ; preds = %match.arm216
  br label %merge228, !dbg !226

merge228:                                         ; preds = %else227, %then226
  %ifval = phi i64 [ %call236, %then226 ], [ 0, %else227 ], !dbg !226
  store i64 %ifval, ptr %match.res213, align 8, !dbg !226
  br label %match.end215, !dbg !226

match.arm237:                                     ; preds = %match.next218
  br label %match.end215, !dbg !226

for.cond:                                         ; preds = %for.inc, %match.end215
  %i242 = load i64, ptr %i, align 8, !dbg !229
  %cmp = icmp slt i64 %i242, %call241, !dbg !229
  br i1 %cmp, label %for.body, label %for.end, !dbg !229

for.body:                                         ; preds = %for.cond
  %s.ptr243 = inttoptr i64 %payload203 to ptr, !dbg !230
  %field244 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr243, i32 0, i32 2, !dbg !230
  %args245 = load i64, ptr %field244, align 8, !dbg !230
  %i246 = load i64, ptr %i, align 8, !dbg !230, !tbaa !9
  %idx247 = call i64 @List.__index(i64 %args245, i64 %i246), !dbg !230
  %a = alloca i64, align 8, !dbg !230
  store i64 %idx247, ptr %a, align 8, !dbg !230
    #dbg_declare(ptr %a, !137, !DIExpression(), !231)
  %new_args248 = load i64, ptr %new_args, align 8, !dbg !230, !tbaa !9
  %params249 = load i64, ptr %params, align 8, !dbg !230, !tbaa !9
  %lifted250 = load i64, ptr %lifted, align 8, !dbg !230, !tbaa !9
  %async_names251 = load i64, ptr %async_names, align 8, !dbg !230, !tbaa !9
  %call252 = call i64 @rewrite_expr(i64 %idx247, i64 %params249, i64 %lifted250, i64 %async_names251), !dbg !230
  %call253 = call i64 @List.push(i64 %new_args248, i64 %call252), !dbg !230
  br label %for.inc, !dbg !230

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !230
  %i.next = add i64 %i.cur, 1, !dbg !230
  store i64 %i.next, ptr %i, align 8, !dbg !230
  br label %for.cond, !dbg !230

for.end:                                          ; preds = %for.cond
  %struct254 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !225
  %new_func255 = load i64, ptr %new_func, align 8, !dbg !225, !tbaa !9
  %field256 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct254, i32 0, i32 0, !dbg !225
  store i64 %new_func255, ptr %field256, align 8, !dbg !225
  %s.ptr257 = inttoptr i64 %payload203 to ptr, !dbg !225
  %field258 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr257, i32 0, i32 1, !dbg !225
  %lp_pos = load i64, ptr %field258, align 8, !dbg !225
  %field259 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct254, i32 0, i32 1, !dbg !225
  store i64 %lp_pos, ptr %field259, align 8, !dbg !225
  %new_args260 = load i64, ptr %new_args, align 8, !dbg !225, !tbaa !9
  %field261 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct254, i32 0, i32 2, !dbg !225
  store i64 %new_args260, ptr %field261, align 8, !dbg !225
  %s.ptr262 = inttoptr i64 %payload203 to ptr, !dbg !225
  %field263 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr262, i32 0, i32 3, !dbg !225
  %rp_pos = load i64, ptr %field263, align 8, !dbg !225
  %field264 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct254, i32 0, i32 3, !dbg !225
  store i64 %rp_pos, ptr %field264, align 8, !dbg !225
  %s.ptr265 = inttoptr i64 %payload203 to ptr, !dbg !225
  %field266 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr265, i32 0, i32 4, !dbg !225
  %type_args = load i64, ptr %field266, align 8, !dbg !225
  %field267 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct254, i32 0, i32 4, !dbg !225
  store i64 %type_args, ptr %field267, align 8, !dbg !225
  %struct.i64268 = ptrtoint ptr %struct254 to i64, !dbg !225
  %shl269 = shl i64 %struct.i64268, 8, !dbg !225
  %enum270 = or i64 %shl269, 7, !dbg !225
  ret i64 %enum270, !dbg !225

match.arm271:                                     ; preds = %match.next202
  %payload274 = ashr i64 %e1, 8, !dbg !225
  %s.ptr275 = inttoptr i64 %payload274 to ptr, !dbg !232
  %field276 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr275, i32 0, i32 0, !dbg !232
  %x277 = load i64, ptr %field276, align 8, !dbg !232
  %params278 = load i64, ptr %params, align 8, !dbg !232, !tbaa !9
  %lifted279 = load i64, ptr %lifted, align 8, !dbg !232, !tbaa !9
  %async_names280 = load i64, ptr %async_names, align 8, !dbg !232, !tbaa !9
  %call281 = call i64 @rewrite_expr(i64 %x277, i64 %params278, i64 %lifted279, i64 %async_names280), !dbg !232
  %nx282 = alloca i64, align 8, !dbg !232
  store i64 %call281, ptr %nx282, align 8, !dbg !232
    #dbg_declare(ptr %nx282, !138, !DIExpression(), !233)
  %struct283 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !234
  %field284 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct283, i32 0, i32 0, !dbg !234
  store i64 %call281, ptr %field284, align 8, !dbg !234
  %s.ptr285 = inttoptr i64 %payload274 to ptr, !dbg !234
  %field286 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr285, i32 0, i32 1, !dbg !234
  %field287 = load i64, ptr %field286, align 8, !dbg !234
  %field288 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct283, i32 0, i32 1, !dbg !234
  store i64 %field287, ptr %field288, align 8, !dbg !234
  %s.ptr289 = inttoptr i64 %payload274 to ptr, !dbg !234
  %field290 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr289, i32 0, i32 2, !dbg !234
  %dot_pos = load i64, ptr %field290, align 8, !dbg !234
  %field291 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct283, i32 0, i32 2, !dbg !234
  store i64 %dot_pos, ptr %field291, align 8, !dbg !234
  %struct.i64292 = ptrtoint ptr %struct283 to i64, !dbg !234
  %shl293 = shl i64 %struct.i64292, 8, !dbg !234
  %enum294 = or i64 %shl293, 8, !dbg !234
  ret i64 %enum294, !dbg !234

match.next273:                                    ; preds = %match.next202
  %match.cmp296 = icmp eq i64 %tag, 9, !dbg !234
  br i1 %match.cmp296, label %match.arm295, label %match.next297, !dbg !234

match.arm295:                                     ; preds = %match.next273
  %payload298 = ashr i64 %e1, 8, !dbg !234
  %s.ptr299 = inttoptr i64 %payload298 to ptr, !dbg !235
  %field300 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr299, i32 0, i32 0, !dbg !235
  %x301 = load i64, ptr %field300, align 8, !dbg !235
  %params302 = load i64, ptr %params, align 8, !dbg !235, !tbaa !9
  %lifted303 = load i64, ptr %lifted, align 8, !dbg !235, !tbaa !9
  %async_names304 = load i64, ptr %async_names, align 8, !dbg !235, !tbaa !9
  %call305 = call i64 @rewrite_expr(i64 %x301, i64 %params302, i64 %lifted303, i64 %async_names304), !dbg !235
  %nx306 = alloca i64, align 8, !dbg !235
  store i64 %call305, ptr %nx306, align 8, !dbg !235
    #dbg_declare(ptr %nx306, !139, !DIExpression(), !236)
  %s.ptr307 = inttoptr i64 %payload298 to ptr, !dbg !237
  %field308 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr307, i32 0, i32 2, !dbg !237
  %index = load i64, ptr %field308, align 8, !dbg !237
  %params309 = load i64, ptr %params, align 8, !dbg !237, !tbaa !9
  %lifted310 = load i64, ptr %lifted, align 8, !dbg !237, !tbaa !9
  %async_names311 = load i64, ptr %async_names, align 8, !dbg !237, !tbaa !9
  %call312 = call i64 @rewrite_expr(i64 %index, i64 %params309, i64 %lifted310, i64 %async_names311), !dbg !237
  %ni = alloca i64, align 8, !dbg !237
  store i64 %call312, ptr %ni, align 8, !dbg !237
    #dbg_declare(ptr %ni, !140, !DIExpression(), !238)
  %struct313 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !239
  %field314 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct313, i32 0, i32 0, !dbg !239
  store i64 %call305, ptr %field314, align 8, !dbg !239
  %s.ptr315 = inttoptr i64 %payload298 to ptr, !dbg !239
  %field316 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr315, i32 0, i32 1, !dbg !239
  %lb_pos = load i64, ptr %field316, align 8, !dbg !239
  %field317 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct313, i32 0, i32 1, !dbg !239
  store i64 %lb_pos, ptr %field317, align 8, !dbg !239
  %field318 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct313, i32 0, i32 2, !dbg !239
  store i64 %call312, ptr %field318, align 8, !dbg !239
  %s.ptr319 = inttoptr i64 %payload298 to ptr, !dbg !239
  %field320 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr319, i32 0, i32 3, !dbg !239
  %rb_pos = load i64, ptr %field320, align 8, !dbg !239
  %field321 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct313, i32 0, i32 3, !dbg !239
  store i64 %rb_pos, ptr %field321, align 8, !dbg !239
  %struct.i64322 = ptrtoint ptr %struct313 to i64, !dbg !239
  %shl323 = shl i64 %struct.i64322, 8, !dbg !239
  %enum324 = or i64 %shl323, 9, !dbg !239
  ret i64 %enum324, !dbg !239

match.next297:                                    ; preds = %match.next273
  %match.cmp326 = icmp eq i64 %tag, 10, !dbg !239
  br i1 %match.cmp326, label %match.arm325, label %match.next327, !dbg !239

match.arm325:                                     ; preds = %match.next297
  %payload328 = ashr i64 %e1, 8, !dbg !239
  %s.ptr329 = inttoptr i64 %payload328 to ptr, !dbg !240
  %field330 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr329, i32 0, i32 0, !dbg !240
  %x331 = load i64, ptr %field330, align 8, !dbg !240
  %params332 = load i64, ptr %params, align 8, !dbg !240, !tbaa !9
  %lifted333 = load i64, ptr %lifted, align 8, !dbg !240, !tbaa !9
  %async_names334 = load i64, ptr %async_names, align 8, !dbg !240, !tbaa !9
  %call335 = call i64 @rewrite_expr(i64 %x331, i64 %params332, i64 %lifted333, i64 %async_names334), !dbg !240
  %nx336 = alloca i64, align 8, !dbg !240
  store i64 %call335, ptr %nx336, align 8, !dbg !240
    #dbg_declare(ptr %nx336, !141, !DIExpression(), !241)
  %nlo = alloca i64, align 8, !dbg !242
  %etag = call i64 @Option.None(), !dbg !242
  store i64 %etag, ptr %nlo, align 8, !dbg !242, !tbaa !9
    #dbg_declare(ptr %nlo, !142, !DIExpression(), !243)
  %s.ptr337 = inttoptr i64 %payload328 to ptr, !dbg !242
  %field338 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr337, i32 0, i32 2, !dbg !242
  %low = load i64, ptr %field338, align 8, !dbg !242
  %match.res339 = alloca i64, align 8, !dbg !242
  store i64 0, ptr %match.res339, align 8, !dbg !242
  %tag340 = and i64 %low, 255, !dbg !242
  %tag.val = call i64 @Option.Some(), !dbg !242
  %match.cmp343 = icmp eq i64 %tag340, %tag.val, !dbg !242
  br i1 %match.cmp343, label %match.arm342, label %match.next344, !dbg !242

match.next327:                                    ; preds = %match.next297
  %match.cmp397 = icmp eq i64 %tag, 11, !dbg !244
  br i1 %match.cmp397, label %match.arm396, label %match.next398, !dbg !244

match.end341:                                     ; preds = %match.arm353, %match.next344, %match.arm342
  %match.val356 = load i64, ptr %match.res339, align 8, !dbg !245
  %nhi = alloca i64, align 8, !dbg !246
  %etag357 = call i64 @Option.None(), !dbg !246
  store i64 %etag357, ptr %nhi, align 8, !dbg !246, !tbaa !9
    #dbg_declare(ptr %nhi, !143, !DIExpression(), !247)
  %s.ptr358 = inttoptr i64 %payload328 to ptr, !dbg !246
  %field359 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr358, i32 0, i32 3, !dbg !246
  %high = load i64, ptr %field359, align 8, !dbg !246
  %match.res360 = alloca i64, align 8, !dbg !246
  store i64 0, ptr %match.res360, align 8, !dbg !246
  %tag361 = and i64 %high, 255, !dbg !246
  %tag.val364 = call i64 @Option.Some(), !dbg !246
  %match.cmp365 = icmp eq i64 %tag361, %tag.val364, !dbg !246
  br i1 %match.cmp365, label %match.arm363, label %match.next366, !dbg !246

match.arm342:                                     ; preds = %match.arm325
  %payload345 = ashr i64 %low, 8, !dbg !242
  %tag346 = call i64 @Option.Some(), !dbg !245
  %params347 = load i64, ptr %params, align 8, !dbg !245, !tbaa !9
  %lifted348 = load i64, ptr %lifted, align 8, !dbg !245, !tbaa !9
  %async_names349 = load i64, ptr %async_names, align 8, !dbg !245, !tbaa !9
  %call350 = call i64 @rewrite_expr(i64 %payload345, i64 %params347, i64 %lifted348, i64 %async_names349), !dbg !245
  %shl351 = shl i64 %call350, 8, !dbg !245
  %enum352 = or i64 %shl351, %tag346, !dbg !245
  store i64 %enum352, ptr %nlo, align 8, !dbg !245, !tbaa !9
  store i64 %enum352, ptr %match.res339, align 8, !dbg !245
  br label %match.end341, !dbg !245

match.next344:                                    ; preds = %match.arm325
  %tag.val354 = call i64 @Option.None(), !dbg !245
  %match.cmp355 = icmp eq i64 %tag340, %tag.val354, !dbg !245
  br i1 %match.cmp355, label %match.arm353, label %match.end341, !dbg !245

match.arm353:                                     ; preds = %match.next344
  br label %match.end341, !dbg !245

match.end362:                                     ; preds = %match.arm375, %match.next366, %match.arm363
  %match.val378 = load i64, ptr %match.res360, align 8, !dbg !248
  %struct379 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !244
  %field380 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct379, i32 0, i32 0, !dbg !244
  store i64 %call335, ptr %field380, align 8, !dbg !244
  %s.ptr381 = inttoptr i64 %payload328 to ptr, !dbg !244
  %field382 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr381, i32 0, i32 1, !dbg !244
  %lb_pos383 = load i64, ptr %field382, align 8, !dbg !244
  %field384 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct379, i32 0, i32 1, !dbg !244
  store i64 %lb_pos383, ptr %field384, align 8, !dbg !244
  %nlo385 = load i64, ptr %nlo, align 8, !dbg !244, !tbaa !9
  %field386 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct379, i32 0, i32 2, !dbg !244
  store i64 %nlo385, ptr %field386, align 8, !dbg !244
  %nhi387 = load i64, ptr %nhi, align 8, !dbg !244, !tbaa !9
  %field388 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct379, i32 0, i32 3, !dbg !244
  store i64 %nhi387, ptr %field388, align 8, !dbg !244
  %s.ptr389 = inttoptr i64 %payload328 to ptr, !dbg !244
  %field390 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr389, i32 0, i32 4, !dbg !244
  %rb_pos391 = load i64, ptr %field390, align 8, !dbg !244
  %field392 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct379, i32 0, i32 4, !dbg !244
  store i64 %rb_pos391, ptr %field392, align 8, !dbg !244
  %struct.i64393 = ptrtoint ptr %struct379 to i64, !dbg !244
  %shl394 = shl i64 %struct.i64393, 8, !dbg !244
  %enum395 = or i64 %shl394, 10, !dbg !244
  ret i64 %enum395, !dbg !244

match.arm363:                                     ; preds = %match.end341
  %payload367 = ashr i64 %high, 8, !dbg !246
  %tag368 = call i64 @Option.Some(), !dbg !248
  %params369 = load i64, ptr %params, align 8, !dbg !248, !tbaa !9
  %lifted370 = load i64, ptr %lifted, align 8, !dbg !248, !tbaa !9
  %async_names371 = load i64, ptr %async_names, align 8, !dbg !248, !tbaa !9
  %call372 = call i64 @rewrite_expr(i64 %payload367, i64 %params369, i64 %lifted370, i64 %async_names371), !dbg !248
  %shl373 = shl i64 %call372, 8, !dbg !248
  %enum374 = or i64 %shl373, %tag368, !dbg !248
  store i64 %enum374, ptr %nhi, align 8, !dbg !248, !tbaa !9
  store i64 %enum374, ptr %match.res360, align 8, !dbg !248
  br label %match.end362, !dbg !248

match.next366:                                    ; preds = %match.end341
  %tag.val376 = call i64 @Option.None(), !dbg !248
  %match.cmp377 = icmp eq i64 %tag361, %tag.val376, !dbg !248
  br i1 %match.cmp377, label %match.arm375, label %match.end362, !dbg !248

match.arm375:                                     ; preds = %match.next366
  br label %match.end362, !dbg !248

match.arm396:                                     ; preds = %match.next327
  %payload399 = ashr i64 %e1, 8, !dbg !244
  %s.ptr400 = inttoptr i64 %payload399 to ptr, !dbg !249
  %field401 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr400, i32 0, i32 0, !dbg !249
  %x402 = load i64, ptr %field401, align 8, !dbg !249
  %params403 = load i64, ptr %params, align 8, !dbg !249, !tbaa !9
  %lifted404 = load i64, ptr %lifted, align 8, !dbg !249, !tbaa !9
  %async_names405 = load i64, ptr %async_names, align 8, !dbg !249, !tbaa !9
  %call406 = call i64 @rewrite_expr(i64 %x402, i64 %params403, i64 %lifted404, i64 %async_names405), !dbg !249
  %nx407 = alloca i64, align 8, !dbg !249
  store i64 %call406, ptr %nx407, align 8, !dbg !249
    #dbg_declare(ptr %nx407, !144, !DIExpression(), !250)
  %s.ptr408 = inttoptr i64 %payload399 to ptr, !dbg !251
  %field409 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr408, i32 0, i32 2, !dbg !251
  %hi = load i64, ptr %field409, align 8, !dbg !251
  %params410 = load i64, ptr %params, align 8, !dbg !251, !tbaa !9
  %lifted411 = load i64, ptr %lifted, align 8, !dbg !251, !tbaa !9
  %async_names412 = load i64, ptr %async_names, align 8, !dbg !251, !tbaa !9
  %call413 = call i64 @rewrite_expr(i64 %hi, i64 %params410, i64 %lifted411, i64 %async_names412), !dbg !251
  %nhi414 = alloca i64, align 8, !dbg !251
  store i64 %call413, ptr %nhi414, align 8, !dbg !251
    #dbg_declare(ptr %nhi414, !145, !DIExpression(), !252)
  %s.ptr415 = inttoptr i64 %payload399 to ptr, !dbg !253
  %field416 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr415, i32 0, i32 3, !dbg !253
  %lo = load i64, ptr %field416, align 8, !dbg !253
  %params417 = load i64, ptr %params, align 8, !dbg !253, !tbaa !9
  %lifted418 = load i64, ptr %lifted, align 8, !dbg !253, !tbaa !9
  %async_names419 = load i64, ptr %async_names, align 8, !dbg !253, !tbaa !9
  %call420 = call i64 @rewrite_expr(i64 %lo, i64 %params417, i64 %lifted418, i64 %async_names419), !dbg !253
  %nlo421 = alloca i64, align 8, !dbg !253
  store i64 %call420, ptr %nlo421, align 8, !dbg !253
    #dbg_declare(ptr %nlo421, !146, !DIExpression(), !254)
  %struct422 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !255
  %field423 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct422, i32 0, i32 0, !dbg !255
  store i64 %call406, ptr %field423, align 8, !dbg !255
  %s.ptr424 = inttoptr i64 %payload399 to ptr, !dbg !255
  %field425 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr424, i32 0, i32 1, !dbg !255
  %dot_pos426 = load i64, ptr %field425, align 8, !dbg !255
  %field427 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct422, i32 0, i32 1, !dbg !255
  store i64 %dot_pos426, ptr %field427, align 8, !dbg !255
  %field428 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct422, i32 0, i32 2, !dbg !255
  store i64 %call413, ptr %field428, align 8, !dbg !255
  %field429 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct422, i32 0, i32 3, !dbg !255
  store i64 %call420, ptr %field429, align 8, !dbg !255
  %struct.i64430 = ptrtoint ptr %struct422 to i64, !dbg !255
  %shl431 = shl i64 %struct.i64430, 8, !dbg !255
  %enum432 = or i64 %shl431, 11, !dbg !255
  ret i64 %enum432, !dbg !255

match.next398:                                    ; preds = %match.next327
  %match.cmp434 = icmp eq i64 %tag, 12, !dbg !255
  br i1 %match.cmp434, label %match.arm433, label %match.next435, !dbg !255

match.arm433:                                     ; preds = %match.next398
  %payload436 = ashr i64 %e1, 8, !dbg !255
  %s.ptr437 = inttoptr i64 %payload436 to ptr, !dbg !256
  %field438 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr437, i32 0, i32 0, !dbg !256
  %x439 = load i64, ptr %field438, align 8, !dbg !256
  %params440 = load i64, ptr %params, align 8, !dbg !256, !tbaa !9
  %lifted441 = load i64, ptr %lifted, align 8, !dbg !256, !tbaa !9
  %async_names442 = load i64, ptr %async_names, align 8, !dbg !256, !tbaa !9
  %call443 = call i64 @rewrite_expr(i64 %x439, i64 %params440, i64 %lifted441, i64 %async_names442), !dbg !256
  %nx444 = alloca i64, align 8, !dbg !256
  store i64 %call443, ptr %nx444, align 8, !dbg !256
    #dbg_declare(ptr %nx444, !147, !DIExpression(), !257)
  %struct445 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !258
  %field446 = getelementptr inbounds nuw { i64, i64 }, ptr %struct445, i32 0, i32 0, !dbg !258
  store i64 %call443, ptr %field446, align 8, !dbg !258
  %s.ptr447 = inttoptr i64 %payload436 to ptr, !dbg !258
  %field448 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr447, i32 0, i32 1, !dbg !258
  %pos449 = load i64, ptr %field448, align 8, !dbg !258
  %field450 = getelementptr inbounds nuw { i64, i64 }, ptr %struct445, i32 0, i32 1, !dbg !258
  store i64 %pos449, ptr %field450, align 8, !dbg !258
  %struct.i64451 = ptrtoint ptr %struct445 to i64, !dbg !258
  %shl452 = shl i64 %struct.i64451, 8, !dbg !258
  %enum453 = or i64 %shl452, 12, !dbg !258
  ret i64 %enum453, !dbg !258

match.next435:                                    ; preds = %match.next398
  %match.cmp455 = icmp eq i64 %tag, 13, !dbg !258
  br i1 %match.cmp455, label %match.arm454, label %match.next456, !dbg !258

match.arm454:                                     ; preds = %match.next435
  %payload457 = ashr i64 %e1, 8, !dbg !258
  %s.ptr458 = inttoptr i64 %payload457 to ptr, !dbg !259
  %field459 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr458, i32 0, i32 0, !dbg !259
  %x460 = load i64, ptr %field459, align 8, !dbg !259
  %params461 = load i64, ptr %params, align 8, !dbg !259, !tbaa !9
  %lifted462 = load i64, ptr %lifted, align 8, !dbg !259, !tbaa !9
  %async_names463 = load i64, ptr %async_names, align 8, !dbg !259, !tbaa !9
  %call464 = call i64 @rewrite_expr(i64 %x460, i64 %params461, i64 %lifted462, i64 %async_names463), !dbg !259
  %nx465 = alloca i64, align 8, !dbg !259
  store i64 %call464, ptr %nx465, align 8, !dbg !259
    #dbg_declare(ptr %nx465, !148, !DIExpression(), !260)
  %s.ptr466 = inttoptr i64 %payload457 to ptr, !dbg !261
  %field467 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr466, i32 0, i32 3, !dbg !261
  %default = load i64, ptr %field467, align 8, !dbg !261
  %params468 = load i64, ptr %params, align 8, !dbg !261, !tbaa !9
  %lifted469 = load i64, ptr %lifted, align 8, !dbg !261, !tbaa !9
  %async_names470 = load i64, ptr %async_names, align 8, !dbg !261, !tbaa !9
  %call471 = call i64 @rewrite_expr(i64 %default, i64 %params468, i64 %lifted469, i64 %async_names470), !dbg !261
  %nd = alloca i64, align 8, !dbg !261
  store i64 %call471, ptr %nd, align 8, !dbg !261
    #dbg_declare(ptr %nd, !149, !DIExpression(), !262)
  %struct472 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !263
  %field473 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct472, i32 0, i32 0, !dbg !263
  store i64 %call464, ptr %field473, align 8, !dbg !263
  %s.ptr474 = inttoptr i64 %payload457 to ptr, !dbg !263
  %field475 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr474, i32 0, i32 1, !dbg !263
  %op_pos476 = load i64, ptr %field475, align 8, !dbg !263
  %field477 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct472, i32 0, i32 1, !dbg !263
  store i64 %op_pos476, ptr %field477, align 8, !dbg !263
  %s.ptr478 = inttoptr i64 %payload457 to ptr, !dbg !263
  %field479 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr478, i32 0, i32 2, !dbg !263
  %is_or = load i64, ptr %field479, align 8, !dbg !263
  %field480 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct472, i32 0, i32 2, !dbg !263
  store i64 %is_or, ptr %field480, align 8, !dbg !263
  %field481 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct472, i32 0, i32 3, !dbg !263
  store i64 %call471, ptr %field481, align 8, !dbg !263
  %struct.i64482 = ptrtoint ptr %struct472 to i64, !dbg !263
  %shl483 = shl i64 %struct.i64482, 8, !dbg !263
  %enum484 = or i64 %shl483, 13, !dbg !263
  ret i64 %enum484, !dbg !263

match.next456:                                    ; preds = %match.next435
  %match.cmp486 = icmp eq i64 %tag, 14, !dbg !263
  br i1 %match.cmp486, label %match.arm485, label %match.next487, !dbg !263

match.arm485:                                     ; preds = %match.next456
  %payload488 = ashr i64 %e1, 8, !dbg !263
  %call489 = call i64 @StructLitExpr.__field_get_fields(i64 %payload488), !dbg !264
  %sl_fields = alloca i64, align 8, !dbg !264
  store i64 %call489, ptr %sl_fields, align 8, !dbg !264
    #dbg_declare(ptr %sl_fields, !150, !DIExpression(), !265)
  %new_fields = alloca i64, align 8, !dbg !266
  %call490 = call i64 @List.new(), !dbg !266
  store i64 %call490, ptr %new_fields, align 8, !dbg !266, !tbaa !9
    #dbg_declare(ptr %new_fields, !151, !DIExpression(), !267)
  %call491 = call i64 @List.len(i64 %call489), !dbg !268
  %i492 = alloca i64, align 8, !dbg !268
  store i64 0, ptr %i492, align 8, !dbg !268
  br label %for.cond493, !dbg !268

match.next487:                                    ; preds = %match.next456
  %match.cmp562 = icmp eq i64 %tag, 15, !dbg !269
  br i1 %match.cmp562, label %match.arm561, label %match.next563, !dbg !269

for.cond493:                                      ; preds = %for.inc495, %match.arm485
  %i497 = load i64, ptr %i492, align 8, !dbg !268
  %cmp498 = icmp slt i64 %i497, %call491, !dbg !268
  br i1 %cmp498, label %for.body494, label %for.end496, !dbg !268

for.body494:                                      ; preds = %for.cond493
  %i499 = load i64, ptr %i492, align 8, !dbg !270, !tbaa !9
  %idx500 = call i64 @List.__index(i64 %call489, i64 %i499), !dbg !270
  %fi = alloca i64, align 8, !dbg !270
  store i64 %idx500, ptr %fi, align 8, !dbg !270
    #dbg_declare(ptr %fi, !152, !DIExpression(), !271)
  %call501 = call i64 @FieldInit.__field_get_value(i64 %idx500), !dbg !272
  %fi_val = alloca i64, align 8, !dbg !272
  store i64 %call501, ptr %fi_val, align 8, !dbg !272
    #dbg_declare(ptr %fi_val, !153, !DIExpression(), !273)
  %params502 = load i64, ptr %params, align 8, !dbg !274, !tbaa !9
  %lifted503 = load i64, ptr %lifted, align 8, !dbg !274, !tbaa !9
  %async_names504 = load i64, ptr %async_names, align 8, !dbg !274, !tbaa !9
  %call505 = call i64 @rewrite_expr(i64 %call501, i64 %params502, i64 %lifted503, i64 %async_names504), !dbg !274
  %nv = alloca i64, align 8, !dbg !274
  store i64 %call505, ptr %nv, align 8, !dbg !274
    #dbg_declare(ptr %nv, !154, !DIExpression(), !275)
  %new_fields506 = load i64, ptr %new_fields, align 8, !dbg !274, !tbaa !9
  %struct507 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !274
  %call508 = call i64 @FieldInit.__field_get_name(i64 %idx500), !dbg !274
  %field509 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct507, i32 0, i32 0, !dbg !274
  store i64 %call508, ptr %field509, align 8, !dbg !274
  %call510 = call i64 @FieldInit.__field_get_pos(i64 %idx500), !dbg !274
  %field511 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct507, i32 0, i32 1, !dbg !274
  store i64 %call510, ptr %field511, align 8, !dbg !274
  %field512 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct507, i32 0, i32 2, !dbg !274
  store i64 %call505, ptr %field512, align 8, !dbg !274
  %struct.i64513 = ptrtoint ptr %struct507 to i64, !dbg !274
  %call514 = call i64 @List.push(i64 %new_fields506, i64 %struct.i64513), !dbg !274
  br label %for.inc495, !dbg !274

for.inc495:                                       ; preds = %for.body494
  %i.cur515 = load i64, ptr %i492, align 8, !dbg !274
  %i.next516 = add i64 %i.cur515, 1, !dbg !274
  store i64 %i.next516, ptr %i492, align 8, !dbg !274
  br label %for.cond493, !dbg !274

for.end496:                                       ; preds = %for.cond493
  %new_spread = alloca i64, align 8, !dbg !276
  %etag517 = call i64 @Option.None(), !dbg !276
  store i64 %etag517, ptr %new_spread, align 8, !dbg !276, !tbaa !9
    #dbg_declare(ptr %new_spread, !155, !DIExpression(), !277)
  %s.ptr518 = inttoptr i64 %payload488 to ptr, !dbg !276
  %field519 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr518, i32 0, i32 4, !dbg !276
  %spread = load i64, ptr %field519, align 8, !dbg !276
  %match.res520 = alloca i64, align 8, !dbg !276
  store i64 0, ptr %match.res520, align 8, !dbg !276
  %tag521 = and i64 %spread, 255, !dbg !276
  %tag.val524 = call i64 @Option.Some(), !dbg !276
  %match.cmp525 = icmp eq i64 %tag521, %tag.val524, !dbg !276
  br i1 %match.cmp525, label %match.arm523, label %match.next526, !dbg !276

match.end522:                                     ; preds = %match.arm535, %match.next526, %match.arm523
  %match.val538 = load i64, ptr %match.res520, align 8, !dbg !278
  %struct539 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !269
  %s.ptr540 = inttoptr i64 %payload488 to ptr, !dbg !269
  %field541 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr540, i32 0, i32 0, !dbg !269
  %type_name = load i64, ptr %field541, align 8, !dbg !269
  %field542 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct539, i32 0, i32 0, !dbg !269
  store i64 %type_name, ptr %field542, align 8, !dbg !269
  %s.ptr543 = inttoptr i64 %payload488 to ptr, !dbg !269
  %field544 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr543, i32 0, i32 1, !dbg !269
  %type_pos = load i64, ptr %field544, align 8, !dbg !269
  %field545 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct539, i32 0, i32 1, !dbg !269
  store i64 %type_pos, ptr %field545, align 8, !dbg !269
  %s.ptr546 = inttoptr i64 %payload488 to ptr, !dbg !269
  %field547 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr546, i32 0, i32 2, !dbg !269
  %lb_pos548 = load i64, ptr %field547, align 8, !dbg !269
  %field549 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct539, i32 0, i32 2, !dbg !269
  store i64 %lb_pos548, ptr %field549, align 8, !dbg !269
  %new_fields550 = load i64, ptr %new_fields, align 8, !dbg !269, !tbaa !9
  %field551 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct539, i32 0, i32 3, !dbg !269
  store i64 %new_fields550, ptr %field551, align 8, !dbg !269
  %new_spread552 = load i64, ptr %new_spread, align 8, !dbg !269, !tbaa !9
  %field553 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct539, i32 0, i32 4, !dbg !269
  store i64 %new_spread552, ptr %field553, align 8, !dbg !269
  %s.ptr554 = inttoptr i64 %payload488 to ptr, !dbg !269
  %field555 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr554, i32 0, i32 5, !dbg !269
  %rb_pos556 = load i64, ptr %field555, align 8, !dbg !269
  %field557 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct539, i32 0, i32 5, !dbg !269
  store i64 %rb_pos556, ptr %field557, align 8, !dbg !269
  %struct.i64558 = ptrtoint ptr %struct539 to i64, !dbg !269
  %shl559 = shl i64 %struct.i64558, 8, !dbg !269
  %enum560 = or i64 %shl559, 14, !dbg !269
  ret i64 %enum560, !dbg !269

match.arm523:                                     ; preds = %for.end496
  %payload527 = ashr i64 %spread, 8, !dbg !276
  %tag528 = call i64 @Option.Some(), !dbg !278
  %params529 = load i64, ptr %params, align 8, !dbg !278, !tbaa !9
  %lifted530 = load i64, ptr %lifted, align 8, !dbg !278, !tbaa !9
  %async_names531 = load i64, ptr %async_names, align 8, !dbg !278, !tbaa !9
  %call532 = call i64 @rewrite_expr(i64 %payload527, i64 %params529, i64 %lifted530, i64 %async_names531), !dbg !278
  %shl533 = shl i64 %call532, 8, !dbg !278
  %enum534 = or i64 %shl533, %tag528, !dbg !278
  store i64 %enum534, ptr %new_spread, align 8, !dbg !278, !tbaa !9
  store i64 %enum534, ptr %match.res520, align 8, !dbg !278
  br label %match.end522, !dbg !278

match.next526:                                    ; preds = %for.end496
  %tag.val536 = call i64 @Option.None(), !dbg !278
  %match.cmp537 = icmp eq i64 %tag521, %tag.val536, !dbg !278
  br i1 %match.cmp537, label %match.arm535, label %match.end522, !dbg !278

match.arm535:                                     ; preds = %match.next526
  br label %match.end522, !dbg !278

match.arm561:                                     ; preds = %match.next487
  %payload564 = ashr i64 %e1, 8, !dbg !269
  %new_elems = alloca i64, align 8, !dbg !279
  %call565 = call i64 @List.new(), !dbg !279
  store i64 %call565, ptr %new_elems, align 8, !dbg !279, !tbaa !9
    #dbg_declare(ptr %new_elems, !156, !DIExpression(), !280)
  %s.ptr566 = inttoptr i64 %payload564 to ptr, !dbg !281
  %field567 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr566, i32 0, i32 1, !dbg !281
  %elems = load i64, ptr %field567, align 8, !dbg !281
  %call568 = call i64 @List.len(i64 %elems), !dbg !281
  %i569 = alloca i64, align 8, !dbg !281
  store i64 0, ptr %i569, align 8, !dbg !281
  br label %for.cond570, !dbg !281

match.next563:                                    ; preds = %match.next487
  %match.cmp604 = icmp eq i64 %tag, 16, !dbg !282
  br i1 %match.cmp604, label %match.arm603, label %match.next605, !dbg !282

for.cond570:                                      ; preds = %for.inc572, %match.arm561
  %i574 = load i64, ptr %i569, align 8, !dbg !281
  %cmp575 = icmp slt i64 %i574, %call568, !dbg !281
  br i1 %cmp575, label %for.body571, label %for.end573, !dbg !281

for.body571:                                      ; preds = %for.cond570
  %s.ptr576 = inttoptr i64 %payload564 to ptr, !dbg !283
  %field577 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr576, i32 0, i32 1, !dbg !283
  %elems578 = load i64, ptr %field577, align 8, !dbg !283
  %i579 = load i64, ptr %i569, align 8, !dbg !283, !tbaa !9
  %idx580 = call i64 @List.__index(i64 %elems578, i64 %i579), !dbg !283
  %el = alloca i64, align 8, !dbg !283
  store i64 %idx580, ptr %el, align 8, !dbg !283
    #dbg_declare(ptr %el, !157, !DIExpression(), !284)
  %new_elems581 = load i64, ptr %new_elems, align 8, !dbg !283, !tbaa !9
  %params582 = load i64, ptr %params, align 8, !dbg !283, !tbaa !9
  %lifted583 = load i64, ptr %lifted, align 8, !dbg !283, !tbaa !9
  %async_names584 = load i64, ptr %async_names, align 8, !dbg !283, !tbaa !9
  %call585 = call i64 @rewrite_expr(i64 %idx580, i64 %params582, i64 %lifted583, i64 %async_names584), !dbg !283
  %call586 = call i64 @List.push(i64 %new_elems581, i64 %call585), !dbg !283
  br label %for.inc572, !dbg !283

for.inc572:                                       ; preds = %for.body571
  %i.cur587 = load i64, ptr %i569, align 8, !dbg !283
  %i.next588 = add i64 %i.cur587, 1, !dbg !283
  store i64 %i.next588, ptr %i569, align 8, !dbg !283
  br label %for.cond570, !dbg !283

for.end573:                                       ; preds = %for.cond570
  %struct589 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !282
  %s.ptr590 = inttoptr i64 %payload564 to ptr, !dbg !282
  %field591 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr590, i32 0, i32 0, !dbg !282
  %lb_pos592 = load i64, ptr %field591, align 8, !dbg !282
  %field593 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct589, i32 0, i32 0, !dbg !282
  store i64 %lb_pos592, ptr %field593, align 8, !dbg !282
  %new_elems594 = load i64, ptr %new_elems, align 8, !dbg !282, !tbaa !9
  %field595 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct589, i32 0, i32 1, !dbg !282
  store i64 %new_elems594, ptr %field595, align 8, !dbg !282
  %s.ptr596 = inttoptr i64 %payload564 to ptr, !dbg !282
  %field597 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr596, i32 0, i32 2, !dbg !282
  %rb_pos598 = load i64, ptr %field597, align 8, !dbg !282
  %field599 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct589, i32 0, i32 2, !dbg !282
  store i64 %rb_pos598, ptr %field599, align 8, !dbg !282
  %struct.i64600 = ptrtoint ptr %struct589 to i64, !dbg !282
  %shl601 = shl i64 %struct.i64600, 8, !dbg !282
  %enum602 = or i64 %shl601, 15, !dbg !282
  ret i64 %enum602, !dbg !282

match.arm603:                                     ; preds = %match.next563
  %payload606 = ashr i64 %e1, 8, !dbg !282
  %s.ptr607 = inttoptr i64 %payload606 to ptr, !dbg !285
  %field608 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr607, i32 0, i32 1, !dbg !285
  %cond609 = load i64, ptr %field608, align 8, !dbg !285
  %params610 = load i64, ptr %params, align 8, !dbg !285, !tbaa !9
  %lifted611 = load i64, ptr %lifted, align 8, !dbg !285, !tbaa !9
  %async_names612 = load i64, ptr %async_names, align 8, !dbg !285, !tbaa !9
  %call613 = call i64 @rewrite_expr(i64 %cond609, i64 %params610, i64 %lifted611, i64 %async_names612), !dbg !285
  %nc = alloca i64, align 8, !dbg !285
  store i64 %call613, ptr %nc, align 8, !dbg !285
    #dbg_declare(ptr %nc, !158, !DIExpression(), !286)
  %s.ptr614 = inttoptr i64 %payload606 to ptr, !dbg !287
  %field615 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr614, i32 0, i32 2, !dbg !287
  %then_block = load i64, ptr %field615, align 8, !dbg !287
  %params616 = load i64, ptr %params, align 8, !dbg !287, !tbaa !9
  %lifted617 = load i64, ptr %lifted, align 8, !dbg !287, !tbaa !9
  %async_names618 = load i64, ptr %async_names, align 8, !dbg !287, !tbaa !9
  %call619 = call i64 @rewrite_block(i64 %then_block, i64 %params616, i64 %lifted617, i64 %async_names618), !dbg !287
  %nb = alloca i64, align 8, !dbg !287
  store i64 %call619, ptr %nb, align 8, !dbg !287
    #dbg_declare(ptr %nb, !159, !DIExpression(), !288)
  %new_else = alloca i64, align 8, !dbg !289
  %etag620 = call i64 @Option.None(), !dbg !289
  store i64 %etag620, ptr %new_else, align 8, !dbg !289, !tbaa !9
    #dbg_declare(ptr %new_else, !160, !DIExpression(), !290)
  %s.ptr621 = inttoptr i64 %payload606 to ptr, !dbg !289
  %field622 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr621, i32 0, i32 3, !dbg !289
  %else_branch = load i64, ptr %field622, align 8, !dbg !289
  %match.res623 = alloca i64, align 8, !dbg !289
  store i64 0, ptr %match.res623, align 8, !dbg !289
  %tag624 = and i64 %else_branch, 255, !dbg !289
  %tag.val627 = call i64 @Option.Some(), !dbg !289
  %match.cmp628 = icmp eq i64 %tag624, %tag.val627, !dbg !289
  br i1 %match.cmp628, label %match.arm626, label %match.next629, !dbg !289

match.next605:                                    ; preds = %match.next563
  %match.cmp655 = icmp eq i64 %tag, 17, !dbg !291
  br i1 %match.cmp655, label %match.arm654, label %match.next656, !dbg !291

match.end625:                                     ; preds = %match.arm638, %match.next629, %match.arm626
  %match.val641 = load i64, ptr %match.res623, align 8, !dbg !292
  %struct642 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !291
  %s.ptr643 = inttoptr i64 %payload606 to ptr, !dbg !291
  %field644 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr643, i32 0, i32 0, !dbg !291
  %pos645 = load i64, ptr %field644, align 8, !dbg !291
  %field646 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct642, i32 0, i32 0, !dbg !291
  store i64 %pos645, ptr %field646, align 8, !dbg !291
  %field647 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct642, i32 0, i32 1, !dbg !291
  store i64 %call613, ptr %field647, align 8, !dbg !291
  %field648 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct642, i32 0, i32 2, !dbg !291
  store i64 %call619, ptr %field648, align 8, !dbg !291
  %new_else649 = load i64, ptr %new_else, align 8, !dbg !291, !tbaa !9
  %field650 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct642, i32 0, i32 3, !dbg !291
  store i64 %new_else649, ptr %field650, align 8, !dbg !291
  %struct.i64651 = ptrtoint ptr %struct642 to i64, !dbg !291
  %shl652 = shl i64 %struct.i64651, 8, !dbg !291
  %enum653 = or i64 %shl652, 16, !dbg !291
  ret i64 %enum653, !dbg !291

match.arm626:                                     ; preds = %match.arm603
  %payload630 = ashr i64 %else_branch, 8, !dbg !289
  %tag631 = call i64 @Option.Some(), !dbg !292
  %params632 = load i64, ptr %params, align 8, !dbg !292, !tbaa !9
  %lifted633 = load i64, ptr %lifted, align 8, !dbg !292, !tbaa !9
  %async_names634 = load i64, ptr %async_names, align 8, !dbg !292, !tbaa !9
  %call635 = call i64 @rewrite_expr(i64 %payload630, i64 %params632, i64 %lifted633, i64 %async_names634), !dbg !292
  %shl636 = shl i64 %call635, 8, !dbg !292
  %enum637 = or i64 %shl636, %tag631, !dbg !292
  store i64 %enum637, ptr %new_else, align 8, !dbg !292, !tbaa !9
  store i64 %enum637, ptr %match.res623, align 8, !dbg !292
  br label %match.end625, !dbg !292

match.next629:                                    ; preds = %match.arm603
  %tag.val639 = call i64 @Option.None(), !dbg !292
  %match.cmp640 = icmp eq i64 %tag624, %tag.val639, !dbg !292
  br i1 %match.cmp640, label %match.arm638, label %match.end625, !dbg !292

match.arm638:                                     ; preds = %match.next629
  br label %match.end625, !dbg !292

match.arm654:                                     ; preds = %match.next605
  %payload657 = ashr i64 %e1, 8, !dbg !291
  %s.ptr658 = inttoptr i64 %payload657 to ptr, !dbg !293
  %field659 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr658, i32 0, i32 1, !dbg !293
  %subject = load i64, ptr %field659, align 8, !dbg !293
  %params660 = load i64, ptr %params, align 8, !dbg !293, !tbaa !9
  %lifted661 = load i64, ptr %lifted, align 8, !dbg !293, !tbaa !9
  %async_names662 = load i64, ptr %async_names, align 8, !dbg !293, !tbaa !9
  %call663 = call i64 @rewrite_expr(i64 %subject, i64 %params660, i64 %lifted661, i64 %async_names662), !dbg !293
  %nsub = alloca i64, align 8, !dbg !293
  store i64 %call663, ptr %nsub, align 8, !dbg !293
    #dbg_declare(ptr %nsub, !161, !DIExpression(), !294)
  %new_arms = alloca i64, align 8, !dbg !295
  %call664 = call i64 @List.new(), !dbg !295
  store i64 %call664, ptr %new_arms, align 8, !dbg !295, !tbaa !9
    #dbg_declare(ptr %new_arms, !162, !DIExpression(), !296)
  %s.ptr665 = inttoptr i64 %payload657 to ptr, !dbg !297
  %field666 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr665, i32 0, i32 2, !dbg !297
  %arms = load i64, ptr %field666, align 8, !dbg !297
  %len = call i64 @List.len(i64 %arms), !dbg !297
  %__iter_i = alloca i64, align 8, !dbg !297
  %arm = alloca i64, align 8, !dbg !297
  store i64 0, ptr %__iter_i, align 8, !dbg !297
  br label %iter.cond, !dbg !297

match.next656:                                    ; preds = %match.next605
  %match.cmp703 = icmp eq i64 %tag, 18, !dbg !298
  br i1 %match.cmp703, label %match.arm702, label %match.next704, !dbg !298

iter.cond:                                        ; preds = %iter.inc, %match.arm654
  %i667 = load i64, ptr %__iter_i, align 8, !dbg !297
  %cmp668 = icmp slt i64 %i667, %len, !dbg !297
  br i1 %cmp668, label %iter.body, label %iter.end, !dbg !297

iter.body:                                        ; preds = %iter.cond
  %i.cur669 = load i64, ptr %__iter_i, align 8, !dbg !297
  %elem = call i64 @List.__index(i64 %arms, i64 %i.cur669), !dbg !297
  store i64 %elem, ptr %arm, align 8, !dbg !297
  %call670 = call i64 @List.new(), !dbg !299
  %empty = alloca i64, align 8, !dbg !299
  store i64 %call670, ptr %empty, align 8, !dbg !299
    #dbg_declare(ptr %empty, !163, !DIExpression(), !300)
  %arm671 = load i64, ptr %arm, align 8, !dbg !301, !tbaa !9
  %call672 = call i64 @MatchArm.__field_get_pattern(ptr %arm), !dbg !301
  %arm_pat = alloca i64, align 8, !dbg !301
  store i64 %call672, ptr %arm_pat, align 8, !dbg !301
    #dbg_declare(ptr %arm_pat, !164, !DIExpression(), !302)
  %arm673 = load i64, ptr %arm, align 8, !dbg !303, !tbaa !9
  %call674 = call i64 @MatchArm.__field_get_body(ptr %arm), !dbg !303
  %arm_body = alloca i64, align 8, !dbg !303
  store i64 %call674, ptr %arm_body, align 8, !dbg !303
    #dbg_declare(ptr %arm_body, !165, !DIExpression(), !304)
  %arm675 = load i64, ptr %arm, align 8, !dbg !305, !tbaa !9
  %call676 = call i64 @MatchArm.__field_get_arrow_pos(ptr %arm), !dbg !305
  %arm_arrow = alloca i64, align 8, !dbg !305
  store i64 %call676, ptr %arm_arrow, align 8, !dbg !305
    #dbg_declare(ptr %arm_arrow, !166, !DIExpression(), !306)
  %async_names677 = load i64, ptr %async_names, align 8, !dbg !307, !tbaa !9
  %call678 = call i64 @rewrite_expr(i64 %call672, i64 %call670, i64 %call670, i64 %async_names677), !dbg !307
  %npat = alloca i64, align 8, !dbg !307
  store i64 %call678, ptr %npat, align 8, !dbg !307
    #dbg_declare(ptr %npat, !167, !DIExpression(), !308)
  %params679 = load i64, ptr %params, align 8, !dbg !309, !tbaa !9
  %lifted680 = load i64, ptr %lifted, align 8, !dbg !309, !tbaa !9
  %async_names681 = load i64, ptr %async_names, align 8, !dbg !309, !tbaa !9
  %call682 = call i64 @rewrite_expr(i64 %call674, i64 %params679, i64 %lifted680, i64 %async_names681), !dbg !309
  %nbody = alloca i64, align 8, !dbg !309
  store i64 %call682, ptr %nbody, align 8, !dbg !309
    #dbg_declare(ptr %nbody, !168, !DIExpression(), !310)
  %new_arms683 = load i64, ptr %new_arms, align 8, !dbg !309, !tbaa !9
  %struct684 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !309
  %field685 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct684, i32 0, i32 0, !dbg !309
  store i64 %call678, ptr %field685, align 8, !dbg !309
  %field686 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct684, i32 0, i32 1, !dbg !309
  store i64 %call676, ptr %field686, align 8, !dbg !309
  %field687 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct684, i32 0, i32 2, !dbg !309
  store i64 %call682, ptr %field687, align 8, !dbg !309
  %struct.i64688 = ptrtoint ptr %struct684 to i64, !dbg !309
  %call689 = call i64 @List.push(i64 %new_arms683, i64 %struct.i64688), !dbg !309
  br label %iter.inc, !dbg !309

iter.inc:                                         ; preds = %iter.body
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !309
  %i.next690 = add i64 %i.inc, 1, !dbg !309
  store i64 %i.next690, ptr %__iter_i, align 8, !dbg !309
  br label %iter.cond, !dbg !309

iter.end:                                         ; preds = %iter.cond
  %struct691 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !298
  %s.ptr692 = inttoptr i64 %payload657 to ptr, !dbg !298
  %field693 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr692, i32 0, i32 0, !dbg !298
  %pos694 = load i64, ptr %field693, align 8, !dbg !298
  %field695 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct691, i32 0, i32 0, !dbg !298
  store i64 %pos694, ptr %field695, align 8, !dbg !298
  %field696 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct691, i32 0, i32 1, !dbg !298
  store i64 %call663, ptr %field696, align 8, !dbg !298
  %new_arms697 = load i64, ptr %new_arms, align 8, !dbg !298, !tbaa !9
  %field698 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct691, i32 0, i32 2, !dbg !298
  store i64 %new_arms697, ptr %field698, align 8, !dbg !298
  %struct.i64699 = ptrtoint ptr %struct691 to i64, !dbg !298
  %shl700 = shl i64 %struct.i64699, 8, !dbg !298
  %enum701 = or i64 %shl700, 17, !dbg !298
  ret i64 %enum701, !dbg !298

match.arm702:                                     ; preds = %match.next656
  %payload705 = ashr i64 %e1, 8, !dbg !298
  %params706 = load i64, ptr %params, align 8, !dbg !311, !tbaa !9
  %lifted707 = load i64, ptr %lifted, align 8, !dbg !311, !tbaa !9
  %async_names708 = load i64, ptr %async_names, align 8, !dbg !311, !tbaa !9
  %call709 = call i64 @rewrite_block(i64 %payload705, i64 %params706, i64 %lifted707, i64 %async_names708), !dbg !311
  %nb710 = alloca i64, align 8, !dbg !311
  store i64 %call709, ptr %nb710, align 8, !dbg !311
    #dbg_declare(ptr %nb710, !169, !DIExpression(), !312)
  %shl711 = shl i64 %call709, 8, !dbg !313
  %enum712 = or i64 %shl711, 18, !dbg !313
  ret i64 %enum712, !dbg !313

match.next704:                                    ; preds = %match.next656
  %match.cmp714 = icmp eq i64 %tag, 19, !dbg !313
  br i1 %match.cmp714, label %match.arm713, label %match.next715, !dbg !313

match.arm713:                                     ; preds = %match.next704
  %payload716 = ashr i64 %e1, 8, !dbg !313
  %call717 = call i64 @RangeExpr.__field_get_start(i64 %payload716), !dbg !314
  %r_start = alloca i64, align 8, !dbg !314
  store i64 %call717, ptr %r_start, align 8, !dbg !314
    #dbg_declare(ptr %r_start, !170, !DIExpression(), !315)
  %call718 = call i64 @RangeExpr.__field_get_end(i64 %payload716), !dbg !316
  %r_end = alloca i64, align 8, !dbg !316
  store i64 %call718, ptr %r_end, align 8, !dbg !316
    #dbg_declare(ptr %r_end, !171, !DIExpression(), !317)
  %call719 = call i64 @RangeExpr.__field_get_pos(i64 %payload716), !dbg !318
  %r_pos = alloca i64, align 8, !dbg !318
  store i64 %call719, ptr %r_pos, align 8, !dbg !318
    #dbg_declare(ptr %r_pos, !172, !DIExpression(), !319)
  %params720 = load i64, ptr %params, align 8, !dbg !320, !tbaa !9
  %lifted721 = load i64, ptr %lifted, align 8, !dbg !320, !tbaa !9
  %async_names722 = load i64, ptr %async_names, align 8, !dbg !320, !tbaa !9
  %call723 = call i64 @rewrite_expr(i64 %call717, i64 %params720, i64 %lifted721, i64 %async_names722), !dbg !320
  %ns = alloca i64, align 8, !dbg !320
  store i64 %call723, ptr %ns, align 8, !dbg !320
    #dbg_declare(ptr %ns, !173, !DIExpression(), !321)
  %params724 = load i64, ptr %params, align 8, !dbg !322, !tbaa !9
  %lifted725 = load i64, ptr %lifted, align 8, !dbg !322, !tbaa !9
  %async_names726 = load i64, ptr %async_names, align 8, !dbg !322, !tbaa !9
  %call727 = call i64 @rewrite_expr(i64 %call718, i64 %params724, i64 %lifted725, i64 %async_names726), !dbg !322
  %ne = alloca i64, align 8, !dbg !322
  store i64 %call727, ptr %ne, align 8, !dbg !322
    #dbg_declare(ptr %ne, !174, !DIExpression(), !323)
  %call728 = call i64 @RangeExpr.__field_get_inclusive(i64 %payload716), !dbg !324
  %rinc = alloca i64, align 8, !dbg !324
  store i64 %call728, ptr %rinc, align 8, !dbg !324
    #dbg_declare(ptr %rinc, !175, !DIExpression(), !325)
  %struct729 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !326
  %field730 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct729, i32 0, i32 0, !dbg !326
  store i64 %call723, ptr %field730, align 8, !dbg !326
  %field731 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct729, i32 0, i32 1, !dbg !326
  store i64 %call719, ptr %field731, align 8, !dbg !326
  %field732 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct729, i32 0, i32 2, !dbg !326
  store i64 %call728, ptr %field732, align 8, !dbg !326
  %field733 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct729, i32 0, i32 3, !dbg !326
  store i64 %call727, ptr %field733, align 8, !dbg !326
  %struct.i64734 = ptrtoint ptr %struct729 to i64, !dbg !326
  %shl735 = shl i64 %struct.i64734, 8, !dbg !326
  %enum736 = or i64 %shl735, 19, !dbg !326
  ret i64 %enum736, !dbg !326

match.next715:                                    ; preds = %match.next704
  %match.cmp738 = icmp eq i64 %tag, 20, !dbg !326
  br i1 %match.cmp738, label %match.arm737, label %match.next739, !dbg !326

match.arm737:                                     ; preds = %match.next715
  %payload740 = ashr i64 %e1, 8, !dbg !326
  %s.ptr741 = inttoptr i64 %payload740 to ptr, !dbg !327
  %field742 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr741, i32 0, i32 3, !dbg !327
  %body = load i64, ptr %field742, align 8, !dbg !327
  %params743 = load i64, ptr %params, align 8, !dbg !327, !tbaa !9
  %lifted744 = load i64, ptr %lifted, align 8, !dbg !327, !tbaa !9
  %async_names745 = load i64, ptr %async_names, align 8, !dbg !327, !tbaa !9
  %call746 = call i64 @rewrite_expr(i64 %body, i64 %params743, i64 %lifted744, i64 %async_names745), !dbg !327
  %nbody747 = alloca i64, align 8, !dbg !327
  store i64 %call746, ptr %nbody747, align 8, !dbg !327
    #dbg_declare(ptr %nbody747, !176, !DIExpression(), !328)
  %struct748 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !329
  %s.ptr749 = inttoptr i64 %payload740 to ptr, !dbg !329
  %field750 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr749, i32 0, i32 0, !dbg !329
  %pos751 = load i64, ptr %field750, align 8, !dbg !329
  %field752 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct748, i32 0, i32 0, !dbg !329
  store i64 %pos751, ptr %field752, align 8, !dbg !329
  %s.ptr753 = inttoptr i64 %payload740 to ptr, !dbg !329
  %field754 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr753, i32 0, i32 1, !dbg !329
  %params755 = load i64, ptr %field754, align 8, !dbg !329
  %field756 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct748, i32 0, i32 1, !dbg !329
  store i64 %params755, ptr %field756, align 8, !dbg !329
  %s.ptr757 = inttoptr i64 %payload740 to ptr, !dbg !329
  %field758 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr757, i32 0, i32 2, !dbg !329
  %ret_type = load i64, ptr %field758, align 8, !dbg !329
  %field759 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct748, i32 0, i32 2, !dbg !329
  store i64 %ret_type, ptr %field759, align 8, !dbg !329
  %field760 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct748, i32 0, i32 3, !dbg !329
  store i64 %call746, ptr %field760, align 8, !dbg !329
  %struct.i64761 = ptrtoint ptr %struct748 to i64, !dbg !329
  %shl762 = shl i64 %struct.i64761, 8, !dbg !329
  %enum763 = or i64 %shl762, 20, !dbg !329
  ret i64 %enum763, !dbg !329

match.next739:                                    ; preds = %match.next715
  %match.cmp765 = icmp eq i64 %tag, 21, !dbg !329
  br i1 %match.cmp765, label %match.arm764, label %match.next766, !dbg !329

match.arm764:                                     ; preds = %match.next739
  %payload767 = ashr i64 %e1, 8, !dbg !329
  %s.ptr768 = inttoptr i64 %payload767 to ptr, !dbg !330
  %field769 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr768, i32 0, i32 1, !dbg !330
  %x770 = load i64, ptr %field769, align 8, !dbg !330
  %params771 = load i64, ptr %params, align 8, !dbg !330, !tbaa !9
  %lifted772 = load i64, ptr %lifted, align 8, !dbg !330, !tbaa !9
  %async_names773 = load i64, ptr %async_names, align 8, !dbg !330, !tbaa !9
  %call774 = call i64 @rewrite_expr(i64 %x770, i64 %params771, i64 %lifted772, i64 %async_names773), !dbg !330
  %nx775 = alloca i64, align 8, !dbg !330
  store i64 %call774, ptr %nx775, align 8, !dbg !330
    #dbg_declare(ptr %nx775, !177, !DIExpression(), !331)
  %struct776 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !332
  %s.ptr777 = inttoptr i64 %payload767 to ptr, !dbg !332
  %field778 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr777, i32 0, i32 0, !dbg !332
  %pos779 = load i64, ptr %field778, align 8, !dbg !332
  %field780 = getelementptr inbounds nuw { i64, i64 }, ptr %struct776, i32 0, i32 0, !dbg !332
  store i64 %pos779, ptr %field780, align 8, !dbg !332
  %field781 = getelementptr inbounds nuw { i64, i64 }, ptr %struct776, i32 0, i32 1, !dbg !332
  store i64 %call774, ptr %field781, align 8, !dbg !332
  %struct.i64782 = ptrtoint ptr %struct776 to i64, !dbg !332
  %shl783 = shl i64 %struct.i64782, 8, !dbg !332
  %enum784 = or i64 %shl783, 21, !dbg !332
  ret i64 %enum784, !dbg !332

match.next766:                                    ; preds = %match.next739
  %match.cmp786 = icmp eq i64 %tag, 22, !dbg !332
  br i1 %match.cmp786, label %match.arm785, label %match.next787, !dbg !332

match.arm785:                                     ; preds = %match.next766
  %payload788 = ashr i64 %e1, 8, !dbg !332
  %s.ptr789 = inttoptr i64 %payload788 to ptr, !dbg !333
  %field790 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr789, i32 0, i32 2, !dbg !333
  %body791 = load i64, ptr %field790, align 8, !dbg !333
  %params792 = load i64, ptr %params, align 8, !dbg !333, !tbaa !9
  %lifted793 = load i64, ptr %lifted, align 8, !dbg !333, !tbaa !9
  %async_names794 = load i64, ptr %async_names, align 8, !dbg !333, !tbaa !9
  %call795 = call i64 @rewrite_block(i64 %body791, i64 %params792, i64 %lifted793, i64 %async_names794), !dbg !333
  %nb796 = alloca i64, align 8, !dbg !333
  store i64 %call795, ptr %nb796, align 8, !dbg !333
    #dbg_declare(ptr %nb796, !178, !DIExpression(), !334)
  %call797 = call i64 @UnsafeExpr.__field_get_reason(i64 %payload788), !dbg !335
  %ureason = alloca i64, align 8, !dbg !335
  store i64 %call797, ptr %ureason, align 8, !dbg !335
    #dbg_declare(ptr %ureason, !179, !DIExpression(), !336)
  %struct798 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !337
  %s.ptr799 = inttoptr i64 %payload788 to ptr, !dbg !337
  %field800 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr799, i32 0, i32 0, !dbg !337
  %pos801 = load i64, ptr %field800, align 8, !dbg !337
  %field802 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct798, i32 0, i32 0, !dbg !337
  store i64 %pos801, ptr %field802, align 8, !dbg !337
  %field803 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct798, i32 0, i32 1, !dbg !337
  store i64 %call797, ptr %field803, align 8, !dbg !337
  %field804 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct798, i32 0, i32 2, !dbg !337
  store i64 %call795, ptr %field804, align 8, !dbg !337
  %struct.i64805 = ptrtoint ptr %struct798 to i64, !dbg !337
  %shl806 = shl i64 %struct.i64805, 8, !dbg !337
  %enum807 = or i64 %shl806, 22, !dbg !337
  ret i64 %enum807, !dbg !337

match.next787:                                    ; preds = %match.next766
  %match.cmp809 = icmp eq i64 %tag, 23, !dbg !337
  br i1 %match.cmp809, label %match.arm808, label %match.end, !dbg !337

match.arm808:                                     ; preds = %match.next787
  %payload810 = ashr i64 %e1, 8, !dbg !337
  %call811 = call i64 @AwaitExpr.__field_get_inner(i64 %payload810), !dbg !338
  %inner_ref = alloca i64, align 8, !dbg !338
  store i64 %call811, ptr %inner_ref, align 8, !dbg !338
    #dbg_declare(ptr %inner_ref, !180, !DIExpression(), !339)
  %params812 = load i64, ptr %params, align 8, !dbg !340, !tbaa !9
  %lifted813 = load i64, ptr %lifted, align 8, !dbg !340, !tbaa !9
  %async_names814 = load i64, ptr %async_names, align 8, !dbg !340, !tbaa !9
  %call815 = call i64 @rewrite_expr(i64 %call811, i64 %params812, i64 %lifted813, i64 %async_names814), !dbg !340
  %ni816 = alloca i64, align 8, !dbg !340
  store i64 %call815, ptr %ni816, align 8, !dbg !340
    #dbg_declare(ptr %ni816, !181, !DIExpression(), !341)
  %struct817 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !182
  %field818 = getelementptr inbounds nuw { i64, i64 }, ptr %struct817, i32 0, i32 0, !dbg !182
  store i64 %call815, ptr %field818, align 8, !dbg !182
  %call819 = call i64 @AwaitExpr.__field_get_pos(i64 %payload810), !dbg !182
  %field820 = getelementptr inbounds nuw { i64, i64 }, ptr %struct817, i32 0, i32 1, !dbg !182
  store i64 %call819, ptr %field820, align 8, !dbg !182
  %struct.i64821 = ptrtoint ptr %struct817 to i64, !dbg !182
  %shl822 = shl i64 %struct.i64821, 8, !dbg !182
  %enum823 = or i64 %shl822, 23, !dbg !182
  ret i64 %enum823, !dbg !182
}

declare i64 @names_contains(i64, i64)

declare i64 @mk_frame_field(i64, i64)

declare i64 @ast_arg_field_name(i64)

declare noalias ptr @malloc(i32)

declare i64 @InterpStrExpr.__field_get_parts(i64)

declare i64 @InterpStrExpr.__field_get_exprs(i64)

declare i64 @InterpStrExpr.__field_get_pos(i64)

declare i64 @mk_ident(i64, i64)

declare i64 @ast_ctor_fn_name(i64)

declare i64 @StructLitExpr.__field_get_fields(i64)

declare i64 @FieldInit.__field_get_value(i64)

declare i64 @FieldInit.__field_get_name(i64)

declare i64 @FieldInit.__field_get_pos(i64)

define i64 @rewrite_block(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !342 {
entry:
  %b = alloca i64, align 8, !dbg !346
  store i64 %0, ptr %b, align 8, !dbg !346
  %params = alloca i64, align 8, !dbg !346
  store i64 %1, ptr %params, align 8, !dbg !346
  %lifted = alloca i64, align 8, !dbg !346
  store i64 %2, ptr %lifted, align 8, !dbg !346
  %async_names = alloca i64, align 8, !dbg !346
  store i64 %3, ptr %async_names, align 8, !dbg !346
  %out = alloca i64, align 8, !dbg !382
  %call = call i64 @List.new(), !dbg !382
  store i64 %call, ptr %out, align 8, !dbg !382, !tbaa !9
    #dbg_declare(ptr %out, !344, !DIExpression(), !383)
  %b1 = load i64, ptr %b, align 8, !dbg !384, !tbaa !9
  %s.ptr = inttoptr i64 %b1 to ptr, !dbg !384
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !384
  %stmts = load i64, ptr %field, align 8, !dbg !384
  %call2 = call i64 @List.len(i64 %stmts), !dbg !384
  %i = alloca i64, align 8, !dbg !384
  store i64 0, ptr %i, align 8, !dbg !384
  br label %for.cond, !dbg !384

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !384
  %cmp = icmp slt i64 %i3, %call2, !dbg !384
  br i1 %cmp, label %for.body, label %for.end, !dbg !384

for.body:                                         ; preds = %for.cond
  %b4 = load i64, ptr %b, align 8, !dbg !385, !tbaa !9
  %s.ptr5 = inttoptr i64 %b4 to ptr, !dbg !385
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !385
  %stmts7 = load i64, ptr %field6, align 8, !dbg !385
  %i8 = load i64, ptr %i, align 8, !dbg !385, !tbaa !9
  %idx = call i64 @List.__index(i64 %stmts7, i64 %i8), !dbg !385
  %s = alloca i64, align 8, !dbg !385
  store i64 %idx, ptr %s, align 8, !dbg !385
    #dbg_declare(ptr %s, !345, !DIExpression(), !386)
  %out9 = load i64, ptr %out, align 8, !dbg !385, !tbaa !9
  %params10 = load i64, ptr %params, align 8, !dbg !385, !tbaa !9
  %lifted11 = load i64, ptr %lifted, align 8, !dbg !385, !tbaa !9
  %async_names12 = load i64, ptr %async_names, align 8, !dbg !385, !tbaa !9
  %call13 = call i64 @rewrite_stmt(i64 %idx, i64 %params10, i64 %lifted11, i64 %async_names12), !dbg !385
  %call14 = call i64 @List.push(i64 %out9, i64 %call13), !dbg !385
  br label %for.inc, !dbg !385

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !385
  %i.next = add i64 %i.cur, 1, !dbg !385
  store i64 %i.next, ptr %i, align 8, !dbg !385
  br label %for.cond, !dbg !385

for.end:                                          ; preds = %for.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !387
  %out15 = load i64, ptr %out, align 8, !dbg !387, !tbaa !9
  %field16 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !387
  store i64 %out15, ptr %field16, align 8, !dbg !387
  %b17 = load i64, ptr %b, align 8, !dbg !387, !tbaa !9
  %s.ptr18 = inttoptr i64 %b17 to ptr, !dbg !387
  %field19 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 1, !dbg !387
  %lb_pos = load i64, ptr %field19, align 8, !dbg !387
  %field20 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !387
  store i64 %lb_pos, ptr %field20, align 8, !dbg !387
  %b21 = load i64, ptr %b, align 8, !dbg !387, !tbaa !9
  %s.ptr22 = inttoptr i64 %b21 to ptr, !dbg !387
  %field23 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 2, !dbg !387
  %rb_pos = load i64, ptr %field23, align 8, !dbg !387
  %field24 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !387
  store i64 %rb_pos, ptr %field24, align 8, !dbg !387
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !387
  ret i64 %struct.i64, !dbg !387
}

declare i64 @MatchArm.__field_get_pattern(i64)

declare i64 @MatchArm.__field_get_body(i64)

declare i64 @MatchArm.__field_get_arrow_pos(i64)

declare i64 @RangeExpr.__field_get_start(i64)

declare i64 @RangeExpr.__field_get_end(i64)

declare i64 @RangeExpr.__field_get_pos(i64)

declare i64 @RangeExpr.__field_get_inclusive(i64)

declare i64 @UnsafeExpr.__field_get_reason(i64)

declare i64 @AwaitExpr.__field_get_pos(i64)

define i64 @rewrite_stmt(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !347 {
entry:
  %s = alloca i64, align 8, !dbg !182
  store i64 %0, ptr %s, align 8, !dbg !182
  %params = alloca i64, align 8, !dbg !182
  store i64 %1, ptr %params, align 8, !dbg !182
  %lifted = alloca i64, align 8, !dbg !182
  store i64 %2, ptr %lifted, align 8, !dbg !182
  %async_names = alloca i64, align 8, !dbg !182
  store i64 %3, ptr %async_names, align 8, !dbg !182
  %s1 = load i64, ptr %s, align 8, !dbg !182, !tbaa !9
  %match.res = alloca i64, align 8, !dbg !182
  store i64 0, ptr %match.res, align 8, !dbg !182
  %tag = and i64 %s1, 255, !dbg !182
  %match.cmp = icmp eq i64 %tag, 0, !dbg !182
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !182

match.end:                                        ; preds = %match.next271, %match.end76, %match.end14
  %match.val309 = load i64, ptr %match.res, align 8, !dbg !346
  ret i64 %match.val309, !dbg !346

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %s1, 8, !dbg !182
  %call = call i64 @ExprStmt.__field_get_expr(i64 %payload), !dbg !388
  %orig_expr = alloca i64, align 8, !dbg !388
  store i64 %call, ptr %orig_expr, align 8, !dbg !388
    #dbg_declare(ptr %orig_expr, !349, !DIExpression(), !389)
  %params2 = load i64, ptr %params, align 8, !dbg !390, !tbaa !9
  %lifted3 = load i64, ptr %lifted, align 8, !dbg !390, !tbaa !9
  %async_names4 = load i64, ptr %async_names, align 8, !dbg !390, !tbaa !9
  %call5 = call i64 @rewrite_expr(i64 %call, i64 %params2, i64 %lifted3, i64 %async_names4), !dbg !390
  %ne = alloca i64, align 8, !dbg !390
  store i64 %call5, ptr %ne, align 8, !dbg !390
    #dbg_declare(ptr %ne, !350, !DIExpression(), !391)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !392
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !392
  store i64 %call5, ptr %field, align 8, !dbg !392
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !392
  %shl = shl i64 %struct.i64, 8, !dbg !392
  %enum = or i64 %shl, 0, !dbg !392
  ret i64 %enum, !dbg !392

match.next:                                       ; preds = %entry
  %match.cmp7 = icmp eq i64 %tag, 1, !dbg !392
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !392

match.arm6:                                       ; preds = %match.next
  %payload9 = ashr i64 %s1, 8, !dbg !392
  %call10 = call i64 @ReturnStmt.__field_get_value(i64 %payload9), !dbg !393
  %rv_opt = alloca i64, align 8, !dbg !393
  store i64 %call10, ptr %rv_opt, align 8, !dbg !393
    #dbg_declare(ptr %rv_opt, !351, !DIExpression(), !394)
  %call11 = call i64 @ReturnStmt.__field_get_pos(i64 %payload9), !dbg !395
  %rpos = alloca i64, align 8, !dbg !395
  store i64 %call11, ptr %rpos, align 8, !dbg !395
    #dbg_declare(ptr %rpos, !352, !DIExpression(), !396)
  %match.res12 = alloca i64, align 8, !dbg !395
  store i64 0, ptr %match.res12, align 8, !dbg !395
  %tag13 = and i64 %call10, 255, !dbg !395
  %tag.val = call i64 @Option.Some(), !dbg !395
  %match.cmp16 = icmp eq i64 %tag13, %tag.val, !dbg !395
  br i1 %match.cmp16, label %match.arm15, label %match.next17, !dbg !395

match.next8:                                      ; preds = %match.next
  %match.cmp42 = icmp eq i64 %tag, 2, !dbg !397
  br i1 %match.cmp42, label %match.arm41, label %match.next43, !dbg !397

match.end14:                                      ; preds = %match.next17
  %match.val = load i64, ptr %match.res12, align 8, !dbg !397
  store i64 %match.val, ptr %match.res, align 8, !dbg !397
  br label %match.end, !dbg !397

match.arm15:                                      ; preds = %match.arm6
  %payload18 = ashr i64 %call10, 8, !dbg !395
  %params19 = load i64, ptr %params, align 8, !dbg !398, !tbaa !9
  %lifted20 = load i64, ptr %lifted, align 8, !dbg !398, !tbaa !9
  %async_names21 = load i64, ptr %async_names, align 8, !dbg !398, !tbaa !9
  %call22 = call i64 @rewrite_expr(i64 %payload18, i64 %params19, i64 %lifted20, i64 %async_names21), !dbg !398
  %nv = alloca i64, align 8, !dbg !398
  store i64 %call22, ptr %nv, align 8, !dbg !398
    #dbg_declare(ptr %nv, !353, !DIExpression(), !399)
  %struct23 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !400
  %field24 = getelementptr inbounds nuw { i64, i64 }, ptr %struct23, i32 0, i32 0, !dbg !400
  store i64 %call11, ptr %field24, align 8, !dbg !400
  %tag25 = call i64 @Option.Some(), !dbg !400
  %shl26 = shl i64 %call22, 8, !dbg !400
  %enum27 = or i64 %shl26, %tag25, !dbg !400
  %field28 = getelementptr inbounds nuw { i64, i64 }, ptr %struct23, i32 0, i32 1, !dbg !400
  store i64 %enum27, ptr %field28, align 8, !dbg !400
  %struct.i6429 = ptrtoint ptr %struct23 to i64, !dbg !400
  %shl30 = shl i64 %struct.i6429, 8, !dbg !400
  %enum31 = or i64 %shl30, 1, !dbg !400
  ret i64 %enum31, !dbg !400

match.next17:                                     ; preds = %match.arm6
  %tag.val33 = call i64 @Option.None(), !dbg !400
  %match.cmp34 = icmp eq i64 %tag13, %tag.val33, !dbg !400
  br i1 %match.cmp34, label %match.arm32, label %match.end14, !dbg !400

match.arm32:                                      ; preds = %match.next17
  %struct35 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !397
  %field36 = getelementptr inbounds nuw { i64, i64 }, ptr %struct35, i32 0, i32 0, !dbg !397
  store i64 %call11, ptr %field36, align 8, !dbg !397
  %etag = call i64 @Option.None(), !dbg !397
  %field37 = getelementptr inbounds nuw { i64, i64 }, ptr %struct35, i32 0, i32 1, !dbg !397
  store i64 %etag, ptr %field37, align 8, !dbg !397
  %struct.i6438 = ptrtoint ptr %struct35 to i64, !dbg !397
  %shl39 = shl i64 %struct.i6438, 8, !dbg !397
  %enum40 = or i64 %shl39, 1, !dbg !397
  ret i64 %enum40, !dbg !397

match.arm41:                                      ; preds = %match.next8
  %payload44 = ashr i64 %s1, 8, !dbg !397
  %call45 = call i64 @AssignStmt.__field_get_target(i64 %payload44), !dbg !401
  %tgt = alloca i64, align 8, !dbg !401
  store i64 %call45, ptr %tgt, align 8, !dbg !401
    #dbg_declare(ptr %tgt, !354, !DIExpression(), !402)
  %call46 = call i64 @AssignStmt.__field_get_value(i64 %payload44), !dbg !403
  %val = alloca i64, align 8, !dbg !403
  store i64 %call46, ptr %val, align 8, !dbg !403
    #dbg_declare(ptr %val, !355, !DIExpression(), !404)
  %params47 = load i64, ptr %params, align 8, !dbg !405, !tbaa !9
  %lifted48 = load i64, ptr %lifted, align 8, !dbg !405, !tbaa !9
  %async_names49 = load i64, ptr %async_names, align 8, !dbg !405, !tbaa !9
  %call50 = call i64 @rewrite_expr(i64 %call45, i64 %params47, i64 %lifted48, i64 %async_names49), !dbg !405
  %nt = alloca i64, align 8, !dbg !405
  store i64 %call50, ptr %nt, align 8, !dbg !405
    #dbg_declare(ptr %nt, !356, !DIExpression(), !406)
  %params51 = load i64, ptr %params, align 8, !dbg !407, !tbaa !9
  %lifted52 = load i64, ptr %lifted, align 8, !dbg !407, !tbaa !9
  %async_names53 = load i64, ptr %async_names, align 8, !dbg !407, !tbaa !9
  %call54 = call i64 @rewrite_expr(i64 %call46, i64 %params51, i64 %lifted52, i64 %async_names53), !dbg !407
  %nv55 = alloca i64, align 8, !dbg !407
  store i64 %call54, ptr %nv55, align 8, !dbg !407
    #dbg_declare(ptr %nv55, !357, !DIExpression(), !408)
  %struct56 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !409
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct56, i32 0, i32 0, !dbg !409
  store i64 %call50, ptr %field57, align 8, !dbg !409
  %call58 = call i64 @AssignStmt.__field_get_op(i64 %payload44), !dbg !409
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct56, i32 0, i32 1, !dbg !409
  store i64 %call58, ptr %field59, align 8, !dbg !409
  %call60 = call i64 @AssignStmt.__field_get_op_pos(i64 %payload44), !dbg !409
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct56, i32 0, i32 2, !dbg !409
  store i64 %call60, ptr %field61, align 8, !dbg !409
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct56, i32 0, i32 3, !dbg !409
  store i64 %call54, ptr %field62, align 8, !dbg !409
  %struct.i6463 = ptrtoint ptr %struct56 to i64, !dbg !409
  %shl64 = shl i64 %struct.i6463, 8, !dbg !409
  %enum65 = or i64 %shl64, 2, !dbg !409
  ret i64 %enum65, !dbg !409

match.next43:                                     ; preds = %match.next8
  %match.cmp67 = icmp eq i64 %tag, 3, !dbg !409
  br i1 %match.cmp67, label %match.arm66, label %match.next68, !dbg !409

match.arm66:                                      ; preds = %match.next43
  %payload69 = ashr i64 %s1, 8, !dbg !409
  %call70 = call i64 @VarDeclStmt.__field_get_value(i64 %payload69), !dbg !410
  %vd_val = alloca i64, align 8, !dbg !410
  store i64 %call70, ptr %vd_val, align 8, !dbg !410
    #dbg_declare(ptr %vd_val, !358, !DIExpression(), !411)
  %call71 = call i64 @VarDeclStmt.__field_get_pos(i64 %payload69), !dbg !412
  %vd_pos = alloca i64, align 8, !dbg !412
  store i64 %call71, ptr %vd_pos, align 8, !dbg !412
    #dbg_declare(ptr %vd_pos, !359, !DIExpression(), !413)
  %call72 = call i64 @VarDeclStmt.__field_get_name(i64 %payload69), !dbg !414
  %vd_name = alloca i64, align 8, !dbg !414
  store i64 %call72, ptr %vd_name, align 8, !dbg !414
    #dbg_declare(ptr %vd_name, !360, !DIExpression(), !415)
  %call73 = call i64 @VarDeclStmt.__field_get_type_expr(i64 %payload69), !dbg !416
  %vd_te = alloca i64, align 8, !dbg !416
  store i64 %call73, ptr %vd_te, align 8, !dbg !416
    #dbg_declare(ptr %vd_te, !361, !DIExpression(), !417)
  %match.res74 = alloca i64, align 8, !dbg !416
  store i64 0, ptr %match.res74, align 8, !dbg !416
  %tag75 = and i64 %call70, 255, !dbg !416
  %tag.val78 = call i64 @Option.Some(), !dbg !416
  %match.cmp79 = icmp eq i64 %tag75, %tag.val78, !dbg !416
  br i1 %match.cmp79, label %match.arm77, label %match.next80, !dbg !416

match.next68:                                     ; preds = %match.next43
  %match.cmp112 = icmp eq i64 %tag, 4, !dbg !418
  br i1 %match.cmp112, label %match.arm111, label %match.next113, !dbg !418

match.end76:                                      ; preds = %match.next80
  %match.val110 = load i64, ptr %match.res74, align 8, !dbg !418
  store i64 %match.val110, ptr %match.res, align 8, !dbg !418
  br label %match.end, !dbg !418

match.arm77:                                      ; preds = %match.arm66
  %payload81 = ashr i64 %call70, 8, !dbg !416
  %params82 = load i64, ptr %params, align 8, !dbg !419, !tbaa !9
  %lifted83 = load i64, ptr %lifted, align 8, !dbg !419, !tbaa !9
  %async_names84 = load i64, ptr %async_names, align 8, !dbg !419, !tbaa !9
  %call85 = call i64 @rewrite_expr(i64 %payload81, i64 %params82, i64 %lifted83, i64 %async_names84), !dbg !419
  %nv86 = alloca i64, align 8, !dbg !419
  store i64 %call85, ptr %nv86, align 8, !dbg !419
    #dbg_declare(ptr %nv86, !362, !DIExpression(), !420)
  %struct87 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !421
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct87, i32 0, i32 0, !dbg !421
  store i64 %call71, ptr %field88, align 8, !dbg !421
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct87, i32 0, i32 1, !dbg !421
  store i64 %call72, ptr %field89, align 8, !dbg !421
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct87, i32 0, i32 2, !dbg !421
  store i64 %call73, ptr %field90, align 8, !dbg !421
  %tag91 = call i64 @Option.Some(), !dbg !421
  %shl92 = shl i64 %call85, 8, !dbg !421
  %enum93 = or i64 %shl92, %tag91, !dbg !421
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct87, i32 0, i32 3, !dbg !421
  store i64 %enum93, ptr %field94, align 8, !dbg !421
  %struct.i6495 = ptrtoint ptr %struct87 to i64, !dbg !421
  %shl96 = shl i64 %struct.i6495, 8, !dbg !421
  %enum97 = or i64 %shl96, 3, !dbg !421
  ret i64 %enum97, !dbg !421

match.next80:                                     ; preds = %match.arm66
  %tag.val99 = call i64 @Option.None(), !dbg !421
  %match.cmp100 = icmp eq i64 %tag75, %tag.val99, !dbg !421
  br i1 %match.cmp100, label %match.arm98, label %match.end76, !dbg !421

match.arm98:                                      ; preds = %match.next80
  %struct101 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !418
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct101, i32 0, i32 0, !dbg !418
  store i64 %call71, ptr %field102, align 8, !dbg !418
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct101, i32 0, i32 1, !dbg !418
  store i64 %call72, ptr %field103, align 8, !dbg !418
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct101, i32 0, i32 2, !dbg !418
  store i64 %call73, ptr %field104, align 8, !dbg !418
  %etag105 = call i64 @Option.None(), !dbg !418
  %field106 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct101, i32 0, i32 3, !dbg !418
  store i64 %etag105, ptr %field106, align 8, !dbg !418
  %struct.i64107 = ptrtoint ptr %struct101 to i64, !dbg !418
  %shl108 = shl i64 %struct.i64107, 8, !dbg !418
  %enum109 = or i64 %shl108, 3, !dbg !418
  ret i64 %enum109, !dbg !418

match.arm111:                                     ; preds = %match.next68
  %payload114 = ashr i64 %s1, 8, !dbg !418
  %call115 = call i64 @ConstDeclStmt.__field_get_value(i64 %payload114), !dbg !422
  %cd_val = alloca i64, align 8, !dbg !422
  store i64 %call115, ptr %cd_val, align 8, !dbg !422
    #dbg_declare(ptr %cd_val, !363, !DIExpression(), !423)
  %params116 = load i64, ptr %params, align 8, !dbg !424, !tbaa !9
  %lifted117 = load i64, ptr %lifted, align 8, !dbg !424, !tbaa !9
  %async_names118 = load i64, ptr %async_names, align 8, !dbg !424, !tbaa !9
  %call119 = call i64 @rewrite_expr(i64 %call115, i64 %params116, i64 %lifted117, i64 %async_names118), !dbg !424
  %nv120 = alloca i64, align 8, !dbg !424
  store i64 %call119, ptr %nv120, align 8, !dbg !424
    #dbg_declare(ptr %nv120, !364, !DIExpression(), !425)
  %struct121 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !426
  %call122 = call i64 @ConstDeclStmt.__field_get_pos(i64 %payload114), !dbg !426
  %field123 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct121, i32 0, i32 0, !dbg !426
  store i64 %call122, ptr %field123, align 8, !dbg !426
  %call124 = call i64 @ConstDeclStmt.__field_get_name(i64 %payload114), !dbg !426
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct121, i32 0, i32 1, !dbg !426
  store i64 %call124, ptr %field125, align 8, !dbg !426
  %call126 = call i64 @ConstDeclStmt.__field_get_type_expr(i64 %payload114), !dbg !426
  %field127 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct121, i32 0, i32 2, !dbg !426
  store i64 %call126, ptr %field127, align 8, !dbg !426
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct121, i32 0, i32 3, !dbg !426
  store i64 %call119, ptr %field128, align 8, !dbg !426
  %struct.i64129 = ptrtoint ptr %struct121 to i64, !dbg !426
  %shl130 = shl i64 %struct.i64129, 8, !dbg !426
  %enum131 = or i64 %shl130, 4, !dbg !426
  ret i64 %enum131, !dbg !426

match.next113:                                    ; preds = %match.next68
  %match.cmp133 = icmp eq i64 %tag, 5, !dbg !426
  br i1 %match.cmp133, label %match.arm132, label %match.next134, !dbg !426

match.arm132:                                     ; preds = %match.next113
  %payload135 = ashr i64 %s1, 8, !dbg !426
  %new_cond = alloca i64, align 8, !dbg !427
  %etag136 = call i64 @Option.None(), !dbg !427
  store i64 %etag136, ptr %new_cond, align 8, !dbg !427, !tbaa !9
    #dbg_declare(ptr %new_cond, !365, !DIExpression(), !428)
  %s.ptr = inttoptr i64 %payload135 to ptr, !dbg !427
  %field137 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !427
  %cond = load i64, ptr %field137, align 8, !dbg !427
  %match.res138 = alloca i64, align 8, !dbg !427
  store i64 0, ptr %match.res138, align 8, !dbg !427
  %tag139 = and i64 %cond, 255, !dbg !427
  %tag.val142 = call i64 @Option.Some(), !dbg !427
  %match.cmp143 = icmp eq i64 %tag139, %tag.val142, !dbg !427
  br i1 %match.cmp143, label %match.arm141, label %match.next144, !dbg !427

match.next134:                                    ; preds = %match.next113
  %match.cmp246 = icmp eq i64 %tag, 6, !dbg !429
  br i1 %match.cmp246, label %match.arm245, label %match.next247, !dbg !429

match.end140:                                     ; preds = %match.arm153, %match.next144, %match.arm141
  %match.val156 = load i64, ptr %match.res138, align 8, !dbg !430
  %new_iter = alloca i64, align 8, !dbg !431
  %etag157 = call i64 @Option.None(), !dbg !431
  store i64 %etag157, ptr %new_iter, align 8, !dbg !431, !tbaa !9
    #dbg_declare(ptr %new_iter, !366, !DIExpression(), !432)
  %s.ptr158 = inttoptr i64 %payload135 to ptr, !dbg !431
  %field159 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr158, i32 0, i32 1, !dbg !431
  %iter = load i64, ptr %field159, align 8, !dbg !431
  %match.res160 = alloca i64, align 8, !dbg !431
  store i64 0, ptr %match.res160, align 8, !dbg !431
  %tag161 = and i64 %iter, 255, !dbg !431
  %tag.val164 = call i64 @Option.Some(), !dbg !431
  %match.cmp165 = icmp eq i64 %tag161, %tag.val164, !dbg !431
  br i1 %match.cmp165, label %match.arm163, label %match.next166, !dbg !431

match.arm141:                                     ; preds = %match.arm132
  %payload145 = ashr i64 %cond, 8, !dbg !427
  %tag146 = call i64 @Option.Some(), !dbg !430
  %params147 = load i64, ptr %params, align 8, !dbg !430, !tbaa !9
  %lifted148 = load i64, ptr %lifted, align 8, !dbg !430, !tbaa !9
  %async_names149 = load i64, ptr %async_names, align 8, !dbg !430, !tbaa !9
  %call150 = call i64 @rewrite_expr(i64 %payload145, i64 %params147, i64 %lifted148, i64 %async_names149), !dbg !430
  %shl151 = shl i64 %call150, 8, !dbg !430
  %enum152 = or i64 %shl151, %tag146, !dbg !430
  store i64 %enum152, ptr %new_cond, align 8, !dbg !430, !tbaa !9
  store i64 %enum152, ptr %match.res138, align 8, !dbg !430
  br label %match.end140, !dbg !430

match.next144:                                    ; preds = %match.arm132
  %tag.val154 = call i64 @Option.None(), !dbg !430
  %match.cmp155 = icmp eq i64 %tag139, %tag.val154, !dbg !430
  br i1 %match.cmp155, label %match.arm153, label %match.end140, !dbg !430

match.arm153:                                     ; preds = %match.next144
  br label %match.end140, !dbg !430

match.end162:                                     ; preds = %match.arm183, %match.next166, %match.arm163
  %match.val186 = load i64, ptr %match.res160, align 8, !dbg !433
  %new_range = alloca i64, align 8, !dbg !434
  %etag187 = call i64 @Option.None(), !dbg !434
  store i64 %etag187, ptr %new_range, align 8, !dbg !434, !tbaa !9
    #dbg_declare(ptr %new_range, !371, !DIExpression(), !435)
  %s.ptr188 = inttoptr i64 %payload135 to ptr, !dbg !434
  %field189 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr188, i32 0, i32 2, !dbg !434
  %range = load i64, ptr %field189, align 8, !dbg !434
  %match.res190 = alloca i64, align 8, !dbg !434
  store i64 0, ptr %match.res190, align 8, !dbg !434
  %tag191 = and i64 %range, 255, !dbg !434
  %tag.val194 = call i64 @Option.Some(), !dbg !434
  %match.cmp195 = icmp eq i64 %tag191, %tag.val194, !dbg !434
  br i1 %match.cmp195, label %match.arm193, label %match.next196, !dbg !434

match.arm163:                                     ; preds = %match.end140
  %payload167 = ashr i64 %iter, 8, !dbg !431
  %call168 = call i64 @ForIter.__field_get_expr(i64 %payload167), !dbg !436
  %fi_expr = alloca i64, align 8, !dbg !436
  store i64 %call168, ptr %fi_expr, align 8, !dbg !436
    #dbg_declare(ptr %fi_expr, !367, !DIExpression(), !437)
  %call169 = call i64 @ForIter.__field_get_name(i64 %payload167), !dbg !438
  %fi_name = alloca i64, align 8, !dbg !438
  store i64 %call169, ptr %fi_name, align 8, !dbg !438
    #dbg_declare(ptr %fi_name, !368, !DIExpression(), !439)
  %call170 = call i64 @ForIter.__field_get_pos(i64 %payload167), !dbg !440
  %fi_pos = alloca i64, align 8, !dbg !440
  store i64 %call170, ptr %fi_pos, align 8, !dbg !440
    #dbg_declare(ptr %fi_pos, !369, !DIExpression(), !441)
  %params171 = load i64, ptr %params, align 8, !dbg !442, !tbaa !9
  %lifted172 = load i64, ptr %lifted, align 8, !dbg !442, !tbaa !9
  %async_names173 = load i64, ptr %async_names, align 8, !dbg !442, !tbaa !9
  %call174 = call i64 @rewrite_expr(i64 %call168, i64 %params171, i64 %lifted172, i64 %async_names173), !dbg !442
  %ie = alloca i64, align 8, !dbg !442
  store i64 %call174, ptr %ie, align 8, !dbg !442
    #dbg_declare(ptr %ie, !370, !DIExpression(), !443)
  %tag175 = call i64 @Option.Some(), !dbg !433
  %struct176 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !433
  %field177 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct176, i32 0, i32 0, !dbg !433
  store i64 %call169, ptr %field177, align 8, !dbg !433
  %field178 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct176, i32 0, i32 1, !dbg !433
  store i64 %call170, ptr %field178, align 8, !dbg !433
  %field179 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct176, i32 0, i32 2, !dbg !433
  store i64 %call174, ptr %field179, align 8, !dbg !433
  %struct.i64180 = ptrtoint ptr %struct176 to i64, !dbg !433
  %shl181 = shl i64 %struct.i64180, 8, !dbg !433
  %enum182 = or i64 %shl181, %tag175, !dbg !433
  store i64 %enum182, ptr %new_iter, align 8, !dbg !433, !tbaa !9
  store i64 %enum182, ptr %match.res160, align 8, !dbg !433
  br label %match.end162, !dbg !433

match.next166:                                    ; preds = %match.end140
  %tag.val184 = call i64 @Option.None(), !dbg !433
  %match.cmp185 = icmp eq i64 %tag161, %tag.val184, !dbg !433
  br i1 %match.cmp185, label %match.arm183, label %match.end162, !dbg !433

match.arm183:                                     ; preds = %match.next166
  br label %match.end162, !dbg !433

match.end192:                                     ; preds = %match.arm221, %match.next196, %match.arm193
  %match.val224 = load i64, ptr %match.res190, align 8, !dbg !444
  %s.ptr225 = inttoptr i64 %payload135 to ptr, !dbg !445
  %field226 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr225, i32 0, i32 4, !dbg !445
  %body = load i64, ptr %field226, align 8, !dbg !445
  %params227 = load i64, ptr %params, align 8, !dbg !445, !tbaa !9
  %lifted228 = load i64, ptr %lifted, align 8, !dbg !445, !tbaa !9
  %async_names229 = load i64, ptr %async_names, align 8, !dbg !445, !tbaa !9
  %call230 = call i64 @rewrite_block(i64 %body, i64 %params227, i64 %lifted228, i64 %async_names229), !dbg !445
  %nb = alloca i64, align 8, !dbg !445
  store i64 %call230, ptr %nb, align 8, !dbg !445
    #dbg_declare(ptr %nb, !379, !DIExpression(), !446)
  %struct231 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !429
  %s.ptr232 = inttoptr i64 %payload135 to ptr, !dbg !429
  %field233 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr232, i32 0, i32 0, !dbg !429
  %pos = load i64, ptr %field233, align 8, !dbg !429
  %field234 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct231, i32 0, i32 0, !dbg !429
  store i64 %pos, ptr %field234, align 8, !dbg !429
  %new_iter235 = load i64, ptr %new_iter, align 8, !dbg !429, !tbaa !9
  %field236 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct231, i32 0, i32 1, !dbg !429
  store i64 %new_iter235, ptr %field236, align 8, !dbg !429
  %new_range237 = load i64, ptr %new_range, align 8, !dbg !429, !tbaa !9
  %field238 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct231, i32 0, i32 2, !dbg !429
  store i64 %new_range237, ptr %field238, align 8, !dbg !429
  %new_cond239 = load i64, ptr %new_cond, align 8, !dbg !429, !tbaa !9
  %field240 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct231, i32 0, i32 3, !dbg !429
  store i64 %new_cond239, ptr %field240, align 8, !dbg !429
  %field241 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct231, i32 0, i32 4, !dbg !429
  store i64 %call230, ptr %field241, align 8, !dbg !429
  %struct.i64242 = ptrtoint ptr %struct231 to i64, !dbg !429
  %shl243 = shl i64 %struct.i64242, 8, !dbg !429
  %enum244 = or i64 %shl243, 5, !dbg !429
  ret i64 %enum244, !dbg !429

match.arm193:                                     ; preds = %match.end162
  %payload197 = ashr i64 %range, 8, !dbg !434
  %call198 = call i64 @ForRange.__field_get_start(i64 %payload197), !dbg !447
  %fr_start = alloca i64, align 8, !dbg !447
  store i64 %call198, ptr %fr_start, align 8, !dbg !447
    #dbg_declare(ptr %fr_start, !372, !DIExpression(), !448)
  %call199 = call i64 @ForRange.__field_get_end(i64 %payload197), !dbg !449
  %fr_end = alloca i64, align 8, !dbg !449
  store i64 %call199, ptr %fr_end, align 8, !dbg !449
    #dbg_declare(ptr %fr_end, !373, !DIExpression(), !450)
  %call200 = call i64 @ForRange.__field_get_name(i64 %payload197), !dbg !451
  %fr_name = alloca i64, align 8, !dbg !451
  store i64 %call200, ptr %fr_name, align 8, !dbg !451
    #dbg_declare(ptr %fr_name, !374, !DIExpression(), !452)
  %call201 = call i64 @ForRange.__field_get_pos(i64 %payload197), !dbg !453
  %fr_pos = alloca i64, align 8, !dbg !453
  store i64 %call201, ptr %fr_pos, align 8, !dbg !453
    #dbg_declare(ptr %fr_pos, !375, !DIExpression(), !454)
  %call202 = call i64 @ForRange.__field_get_inclusive(i64 %payload197), !dbg !455
  %fr_inc = alloca i64, align 8, !dbg !455
  store i64 %call202, ptr %fr_inc, align 8, !dbg !455
    #dbg_declare(ptr %fr_inc, !376, !DIExpression(), !456)
  %params203 = load i64, ptr %params, align 8, !dbg !457, !tbaa !9
  %lifted204 = load i64, ptr %lifted, align 8, !dbg !457, !tbaa !9
  %async_names205 = load i64, ptr %async_names, align 8, !dbg !457, !tbaa !9
  %call206 = call i64 @rewrite_expr(i64 %call198, i64 %params203, i64 %lifted204, i64 %async_names205), !dbg !457
  %rs = alloca i64, align 8, !dbg !457
  store i64 %call206, ptr %rs, align 8, !dbg !457
    #dbg_declare(ptr %rs, !377, !DIExpression(), !458)
  %params207 = load i64, ptr %params, align 8, !dbg !459, !tbaa !9
  %lifted208 = load i64, ptr %lifted, align 8, !dbg !459, !tbaa !9
  %async_names209 = load i64, ptr %async_names, align 8, !dbg !459, !tbaa !9
  %call210 = call i64 @rewrite_expr(i64 %call199, i64 %params207, i64 %lifted208, i64 %async_names209), !dbg !459
  %re = alloca i64, align 8, !dbg !459
  store i64 %call210, ptr %re, align 8, !dbg !459
    #dbg_declare(ptr %re, !378, !DIExpression(), !460)
  %tag211 = call i64 @Option.Some(), !dbg !444
  %struct212 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !444
  %field213 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct212, i32 0, i32 0, !dbg !444
  store i64 %call200, ptr %field213, align 8, !dbg !444
  %field214 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct212, i32 0, i32 1, !dbg !444
  store i64 %call201, ptr %field214, align 8, !dbg !444
  %field215 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct212, i32 0, i32 2, !dbg !444
  store i64 %call206, ptr %field215, align 8, !dbg !444
  %field216 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct212, i32 0, i32 3, !dbg !444
  store i64 %call210, ptr %field216, align 8, !dbg !444
  %field217 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct212, i32 0, i32 4, !dbg !444
  store i64 %call202, ptr %field217, align 8, !dbg !444
  %struct.i64218 = ptrtoint ptr %struct212 to i64, !dbg !444
  %shl219 = shl i64 %struct.i64218, 8, !dbg !444
  %enum220 = or i64 %shl219, %tag211, !dbg !444
  store i64 %enum220, ptr %new_range, align 8, !dbg !444, !tbaa !9
  store i64 %enum220, ptr %match.res190, align 8, !dbg !444
  br label %match.end192, !dbg !444

match.next196:                                    ; preds = %match.end162
  %tag.val222 = call i64 @Option.None(), !dbg !444
  %match.cmp223 = icmp eq i64 %tag191, %tag.val222, !dbg !444
  br i1 %match.cmp223, label %match.arm221, label %match.end192, !dbg !444

match.arm221:                                     ; preds = %match.next196
  br label %match.end192, !dbg !444

match.arm245:                                     ; preds = %match.next134
  %payload248 = ashr i64 %s1, 8, !dbg !429
  %struct249 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !461
  %s.ptr250 = inttoptr i64 %payload248 to ptr, !dbg !461
  %field251 = getelementptr inbounds nuw { i64 }, ptr %s.ptr250, i32 0, i32 0, !dbg !461
  %pos252 = load i64, ptr %field251, align 8, !dbg !461
  %field253 = getelementptr inbounds nuw { i64 }, ptr %struct249, i32 0, i32 0, !dbg !461
  store i64 %pos252, ptr %field253, align 8, !dbg !461
  %struct.i64254 = ptrtoint ptr %struct249 to i64, !dbg !461
  %shl255 = shl i64 %struct.i64254, 8, !dbg !461
  %enum256 = or i64 %shl255, 6, !dbg !461
  ret i64 %enum256, !dbg !461

match.next247:                                    ; preds = %match.next134
  %match.cmp258 = icmp eq i64 %tag, 7, !dbg !461
  br i1 %match.cmp258, label %match.arm257, label %match.next259, !dbg !461

match.arm257:                                     ; preds = %match.next247
  %payload260 = ashr i64 %s1, 8, !dbg !461
  %struct261 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !462
  %s.ptr262 = inttoptr i64 %payload260 to ptr, !dbg !462
  %field263 = getelementptr inbounds nuw { i64 }, ptr %s.ptr262, i32 0, i32 0, !dbg !462
  %pos264 = load i64, ptr %field263, align 8, !dbg !462
  %field265 = getelementptr inbounds nuw { i64 }, ptr %struct261, i32 0, i32 0, !dbg !462
  store i64 %pos264, ptr %field265, align 8, !dbg !462
  %struct.i64266 = ptrtoint ptr %struct261 to i64, !dbg !462
  %shl267 = shl i64 %struct.i64266, 8, !dbg !462
  %enum268 = or i64 %shl267, 7, !dbg !462
  ret i64 %enum268, !dbg !462

match.next259:                                    ; preds = %match.next247
  %match.cmp270 = icmp eq i64 %tag, 8, !dbg !462
  br i1 %match.cmp270, label %match.arm269, label %match.next271, !dbg !462

match.arm269:                                     ; preds = %match.next259
  %payload272 = ashr i64 %s1, 8, !dbg !462
  %s.ptr273 = inttoptr i64 %payload272 to ptr, !dbg !463
  %field274 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr273, i32 0, i32 1, !dbg !463
  %call275 = load i64, ptr %field274, align 8, !dbg !463
  %params276 = load i64, ptr %params, align 8, !dbg !463, !tbaa !9
  %lifted277 = load i64, ptr %lifted, align 8, !dbg !463, !tbaa !9
  %async_names278 = load i64, ptr %async_names, align 8, !dbg !463, !tbaa !9
  %call279 = call i64 @rewrite_expr(i64 %call275, i64 %params276, i64 %lifted277, i64 %async_names278), !dbg !463
  %nc = alloca i64, align 8, !dbg !463
  store i64 %call279, ptr %nc, align 8, !dbg !463
    #dbg_declare(ptr %nc, !380, !DIExpression(), !464)
  %struct280 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !465
  %s.ptr281 = inttoptr i64 %payload272 to ptr, !dbg !465
  %field282 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr281, i32 0, i32 0, !dbg !465
  %pos283 = load i64, ptr %field282, align 8, !dbg !465
  %field284 = getelementptr inbounds nuw { i64, i64 }, ptr %struct280, i32 0, i32 0, !dbg !465
  store i64 %pos283, ptr %field284, align 8, !dbg !465
  %field285 = getelementptr inbounds nuw { i64, i64 }, ptr %struct280, i32 0, i32 1, !dbg !465
  store i64 %call279, ptr %field285, align 8, !dbg !465
  %struct.i64286 = ptrtoint ptr %struct280 to i64, !dbg !465
  %shl287 = shl i64 %struct.i64286, 8, !dbg !465
  %enum288 = or i64 %shl287, 8, !dbg !465
  ret i64 %enum288, !dbg !465

match.next271:                                    ; preds = %match.next259
  %match.cmp290 = icmp eq i64 %tag, 9, !dbg !465
  br i1 %match.cmp290, label %match.arm289, label %match.end, !dbg !465

match.arm289:                                     ; preds = %match.next271
  %payload291 = ashr i64 %s1, 8, !dbg !465
  %s.ptr292 = inttoptr i64 %payload291 to ptr, !dbg !466
  %field293 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr292, i32 0, i32 1, !dbg !466
  %call294 = load i64, ptr %field293, align 8, !dbg !466
  %params295 = load i64, ptr %params, align 8, !dbg !466, !tbaa !9
  %lifted296 = load i64, ptr %lifted, align 8, !dbg !466, !tbaa !9
  %async_names297 = load i64, ptr %async_names, align 8, !dbg !466, !tbaa !9
  %call298 = call i64 @rewrite_expr(i64 %call294, i64 %params295, i64 %lifted296, i64 %async_names297), !dbg !466
  %nc299 = alloca i64, align 8, !dbg !466
  store i64 %call298, ptr %nc299, align 8, !dbg !466
    #dbg_declare(ptr %nc299, !381, !DIExpression(), !467)
  %struct300 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !346
  %s.ptr301 = inttoptr i64 %payload291 to ptr, !dbg !346
  %field302 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr301, i32 0, i32 0, !dbg !346
  %pos303 = load i64, ptr %field302, align 8, !dbg !346
  %field304 = getelementptr inbounds nuw { i64, i64 }, ptr %struct300, i32 0, i32 0, !dbg !346
  store i64 %pos303, ptr %field304, align 8, !dbg !346
  %field305 = getelementptr inbounds nuw { i64, i64 }, ptr %struct300, i32 0, i32 1, !dbg !346
  store i64 %call298, ptr %field305, align 8, !dbg !346
  %struct.i64306 = ptrtoint ptr %struct300 to i64, !dbg !346
  %shl307 = shl i64 %struct.i64306, 8, !dbg !346
  %enum308 = or i64 %shl307, 9, !dbg !346
  ret i64 %enum308, !dbg !346
}

declare i64 @ReturnStmt.__field_get_value(i64)

declare i64 @ReturnStmt.__field_get_pos(i64)

declare i64 @AssignStmt.__field_get_target(i64)

declare i64 @AssignStmt.__field_get_value(i64)

declare i64 @AssignStmt.__field_get_op(i64)

declare i64 @AssignStmt.__field_get_op_pos(i64)

declare i64 @VarDeclStmt.__field_get_pos(i64)

declare i64 @VarDeclStmt.__field_get_type_expr(i64)

declare i64 @ConstDeclStmt.__field_get_pos(i64)

declare i64 @ConstDeclStmt.__field_get_type_expr(i64)

declare i64 @ForIter.__field_get_expr(i64)

declare i64 @ForIter.__field_get_name(i64)

declare i64 @ForIter.__field_get_pos(i64)

declare i64 @ForRange.__field_get_start(i64)

declare i64 @ForRange.__field_get_end(i64)

declare i64 @ForRange.__field_get_name(i64)

declare i64 @ForRange.__field_get_pos(i64)

declare i64 @ForRange.__field_get_inclusive(i64)

define i64 @rewrite_sync_expr(i64 %0, i64 %1) !dbg !468 {
entry:
  %e = alloca i64, align 8, !dbg !387
  store i64 %0, ptr %e, align 8, !dbg !387
  %async_names = alloca i64, align 8, !dbg !387
  store i64 %1, ptr %async_names, align 8, !dbg !387
  %call = call i64 @List.new(), !dbg !471
  %empty = alloca i64, align 8, !dbg !471
  store i64 %call, ptr %empty, align 8, !dbg !471
    #dbg_declare(ptr %empty, !470, !DIExpression(), !472)
  %e1 = load i64, ptr %e, align 8, !dbg !473, !tbaa !9
  %async_names2 = load i64, ptr %async_names, align 8, !dbg !473, !tbaa !9
  %call3 = call i64 @rewrite_expr(i64 %e1, i64 %call, i64 %call, i64 %async_names2), !dbg !473
  ret i64 %call3, !dbg !473
}

define i64 @rewrite_sync_stmt(i64 %0, i64 %1) !dbg !474 {
entry:
  %s = alloca i64, align 8, !dbg !473
  store i64 %0, ptr %s, align 8, !dbg !473
  %async_names = alloca i64, align 8, !dbg !473
  store i64 %1, ptr %async_names, align 8, !dbg !473
  %call = call i64 @List.new(), !dbg !477
  %empty = alloca i64, align 8, !dbg !477
  store i64 %call, ptr %empty, align 8, !dbg !477
    #dbg_declare(ptr %empty, !476, !DIExpression(), !478)
  %s1 = load i64, ptr %s, align 8, !dbg !479, !tbaa !9
  %async_names2 = load i64, ptr %async_names, align 8, !dbg !479, !tbaa !9
  %call3 = call i64 @rewrite_stmt(i64 %s1, i64 %call, i64 %call, i64 %async_names2), !dbg !479
  ret i64 %call3, !dbg !479
}

define i64 @rewrite_sync_block(i64 %0, i64 %1) !dbg !480 {
entry:
  %b = alloca i64, align 8, !dbg !479
  store i64 %0, ptr %b, align 8, !dbg !479
  %async_names = alloca i64, align 8, !dbg !479
  store i64 %1, ptr %async_names, align 8, !dbg !479
  %call = call i64 @List.new(), !dbg !483
  %empty = alloca i64, align 8, !dbg !483
  store i64 %call, ptr %empty, align 8, !dbg !483
    #dbg_declare(ptr %empty, !482, !DIExpression(), !484)
  %b1 = load i64, ptr %b, align 8, !dbg !485, !tbaa !9
  %async_names2 = load i64, ptr %async_names, align 8, !dbg !485, !tbaa !9
  %call3 = call i64 @rewrite_block(i64 %b1, i64 %call, i64 %call, i64 %async_names2), !dbg !485
  ret i64 %call3, !dbg !485
}

define i64 @copy_expr(i64 %0) !dbg !486 {
entry:
  %e = alloca i64, align 8, !dbg !485
  store i64 %0, ptr %e, align 8, !dbg !485
  %call = call i64 @List.new(), !dbg !489
  %empty = alloca i64, align 8, !dbg !489
  store i64 %call, ptr %empty, align 8, !dbg !489
    #dbg_declare(ptr %empty, !488, !DIExpression(), !490)
  %e1 = load i64, ptr %e, align 8, !dbg !491, !tbaa !9
  %call2 = call i64 @rewrite_expr(i64 %e1, i64 %call, i64 %call, i64 %call), !dbg !491
  ret i64 %call2, !dbg !491
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/ast/async_rewrite.vl", directory: ".")
!2 = distinct !DISubprogram(name: "extract_await_inner", linkageName: "extract_await_inner", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8}
!6 = !DILocalVariable(name: "px", scope: !2, file: !1, line: 55, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "fx", scope: !2, file: !1, line: 64, type: !7)
!9 = !{!10, !10, i64 0}
!10 = !{!"vela_i64", !11, i64 0}
!11 = !{!"omnipotent_char", !12, i64 0}
!12 = !{!"Vela TBAA"}
!13 = !DILocation(line: 72, column: 16, scope: !2)
!14 = !DILocation(line: 52, column: 13, scope: !2)
!15 = !DILocation(line: 55, column: 13, scope: !2)
!16 = !DILocation(line: 55, scope: !2)
!17 = !DILocation(line: 60, column: 24, scope: !2)
!18 = !DILocation(line: 58, column: 21, scope: !2)
!19 = !DILocation(line: 64, column: 13, scope: !2)
!20 = !DILocation(line: 64, scope: !2)
!21 = !DILocation(line: 69, column: 24, scope: !2)
!22 = !DILocation(line: 67, column: 21, scope: !2)
!23 = distinct !DISubprogram(name: "expr_is_await_wrapper", linkageName: "expr_is_await_wrapper", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!24 = !DILocation(line: 79, column: 26, scope: !23)
!25 = !DILocation(line: 78, column: 29, scope: !23)
!26 = distinct !DISubprogram(name: "expr_is_propagate_await", linkageName: "expr_is_propagate_await", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !27)
!27 = !{!28}
!28 = !DILocalVariable(name: "px", scope: !26, file: !1, line: 86, type: !7)
!29 = !DILocation(line: 92, column: 16, scope: !26)
!30 = !DILocation(line: 86, column: 13, scope: !26)
!31 = !DILocation(line: 86, scope: !26)
!32 = !DILocation(line: 89, column: 24, scope: !26)
!33 = !DILocation(line: 88, column: 36, scope: !26)
!34 = distinct !DISubprogram(name: "expr_is_fallback_await", linkageName: "expr_is_fallback_await", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !35)
!35 = !{!36}
!36 = !DILocalVariable(name: "fx", scope: !34, file: !1, line: 99, type: !7)
!37 = !DILocation(line: 105, column: 16, scope: !34)
!38 = !DILocation(line: 99, column: 13, scope: !34)
!39 = !DILocation(line: 99, scope: !34)
!40 = !DILocation(line: 102, column: 24, scope: !34)
!41 = !DILocation(line: 101, column: 36, scope: !34)
!42 = distinct !DISubprogram(name: "is_await_binding_stmt", linkageName: "is_await_binding_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !43)
!43 = !{!44, !45}
!44 = !DILocalVariable(name: "v", scope: !42, file: !1, line: 116, type: !7)
!45 = !DILocalVariable(name: "vv", scope: !42, file: !1, line: 120, type: !7)
!46 = !DILocation(line: 126, column: 16, scope: !42)
!47 = !DILocation(line: 116, column: 13, scope: !42)
!48 = !DILocation(line: 116, scope: !42)
!49 = !DILocation(line: 117, column: 13, scope: !42)
!50 = !DILocation(line: 120, column: 13, scope: !42)
!51 = !DILocation(line: 120, scope: !42)
!52 = !DILocation(line: 123, column: 34, scope: !42)
!53 = !DILocation(line: 122, column: 37, scope: !42)
!54 = distinct !DISubprogram(name: "is_await_discard_stmt", linkageName: "is_await_discard_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !55)
!55 = !{!56}
!56 = !DILocalVariable(name: "e", scope: !54, file: !1, line: 133, type: !7)
!57 = !DILocation(line: 136, column: 16, scope: !54)
!58 = !DILocation(line: 133, column: 13, scope: !54)
!59 = !DILocation(line: 133, scope: !54)
!60 = !DILocation(line: 134, column: 13, scope: !54)
!61 = distinct !DISubprogram(name: "is_await_stmt", linkageName: "is_await_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!62 = !DILocation(line: 141, column: 35, scope: !61)
!63 = !DILocation(line: 142, column: 5, scope: !61)
!64 = distinct !DISubprogram(name: "count_awaits_top_level", linkageName: "count_awaits_top_level", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !65)
!65 = !{!66, !67}
!66 = !DILocalVariable(name: "n", scope: !64, file: !1, line: 146, type: !7)
!67 = !DILocalVariable(name: "s", scope: !64, file: !1, line: 148, type: !7)
!68 = !DILocation(line: 146, column: 5, scope: !64)
!69 = !DILocation(line: 146, scope: !64)
!70 = !DILocation(line: 147, column: 5, scope: !64)
!71 = !DILocation(line: 148, column: 9, scope: !64)
!72 = !DILocation(line: 148, scope: !64)
!73 = !DILocation(line: 149, column: 34, scope: !64)
!74 = !DILocation(line: 151, column: 5, scope: !64)
!75 = distinct !DISubprogram(name: "compute_lifted_locals", linkageName: "compute_lifted_locals", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !76)
!76 = !{!77, !78, !79, !80, !81, !82, !83, !84}
!77 = !DILocalVariable(name: "await_names", scope: !75, file: !1, line: 159, type: !7)
!78 = !DILocalVariable(name: "cv", scope: !75, file: !1, line: 163, type: !7)
!79 = !DILocalVariable(name: "vv", scope: !75, file: !1, line: 169, type: !7)
!80 = !DILocalVariable(name: "ee", scope: !75, file: !1, line: 180, type: !7)
!81 = !DILocalVariable(name: "lifted", scope: !75, file: !1, line: 191, type: !7)
!82 = !DILocalVariable(name: "total", scope: !75, file: !1, line: 192, type: !7)
!83 = !DILocalVariable(name: "k", scope: !75, file: !1, line: 194, type: !7)
!84 = !DILocalVariable(name: "nm", scope: !75, file: !1, line: 196, type: !7)
!85 = !DILocation(line: 159, column: 5, scope: !75)
!86 = !DILocation(line: 159, scope: !75)
!87 = !DILocation(line: 160, column: 5, scope: !75)
!88 = !DILocation(line: 180, column: 17, scope: !75)
!89 = !DILocation(line: 191, column: 5, scope: !75)
!90 = !DILocation(line: 191, scope: !75)
!91 = !DILocation(line: 192, column: 5, scope: !75)
!92 = !DILocation(line: 192, scope: !75)
!93 = !DILocation(line: 163, column: 17, scope: !75)
!94 = !DILocation(line: 163, scope: !75)
!95 = !DILocation(line: 169, column: 17, scope: !75)
!96 = !DILocation(line: 169, scope: !75)
!97 = !DILocation(line: 180, scope: !75)
!98 = !DILocation(line: 193, column: 21, scope: !75)
!99 = !DILocation(line: 194, column: 5, scope: !75)
!100 = !DILocation(line: 194, scope: !75)
!101 = !DILocation(line: 195, column: 5, scope: !75)
!102 = !DILocation(line: 196, column: 9, scope: !75)
!103 = !DILocation(line: 196, scope: !75)
!104 = !DILocation(line: 200, column: 5, scope: !75)
!105 = !DILocation(line: 198, column: 11, scope: !75)
!106 = distinct !DISubprogram(name: "collect_param_names", linkageName: "collect_param_names", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !107)
!107 = !{!108}
!108 = !DILocalVariable(name: "out", scope: !106, file: !1, line: 204, type: !7)
!109 = !DILocation(line: 204, column: 5, scope: !106)
!110 = !DILocation(line: 204, scope: !106)
!111 = !DILocation(line: 205, column: 5, scope: !106)
!112 = !DILocation(line: 208, column: 5, scope: !106)
!113 = distinct !DISubprogram(name: "collect_async_names", linkageName: "collect_async_names", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !114)
!114 = !{!115}
!115 = !DILocalVariable(name: "out", scope: !113, file: !1, line: 212, type: !7)
!116 = !DILocation(line: 212, column: 5, scope: !113)
!117 = !DILocation(line: 212, scope: !113)
!118 = !DILocation(line: 213, column: 5, scope: !113)
!119 = !DILocation(line: 221, column: 5, scope: !113)
!120 = distinct !DISubprogram(name: "rewrite_expr", linkageName: "rewrite_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !121)
!121 = !{!122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !142, !143, !144, !145, !146, !147, !148, !149, !150, !151, !152, !153, !154, !155, !156, !157, !158, !159, !160, !161, !162, !163, !164, !165, !166, !167, !168, !169, !170, !171, !172, !173, !174, !175, !176, !177, !178, !179, !180, !181}
!122 = !DILocalVariable(name: "old_parts", scope: !120, file: !1, line: 259, type: !7)
!123 = !DILocalVariable(name: "old_exprs", scope: !120, file: !1, line: 260, type: !7)
!124 = !DILocalVariable(name: "istr_pos", scope: !120, file: !1, line: 261, type: !7)
!125 = !DILocalVariable(name: "new_parts", scope: !120, file: !1, line: 262, type: !7)
!126 = !DILocalVariable(name: "pi", scope: !120, file: !1, line: 263, type: !7)
!127 = !DILocalVariable(name: "pn", scope: !120, file: !1, line: 264, type: !7)
!128 = !DILocalVariable(name: "new_exprs", scope: !120, file: !1, line: 269, type: !7)
!129 = !DILocalVariable(name: "en", scope: !120, file: !1, line: 270, type: !7)
!130 = !DILocalVariable(name: "ei", scope: !120, file: !1, line: 271, type: !7)
!131 = !DILocalVariable(name: "old_e", scope: !120, file: !1, line: 273, type: !7)
!132 = !DILocalVariable(name: "nl", scope: !120, file: !1, line: 285, type: !7)
!133 = !DILocalVariable(name: "nr", scope: !120, file: !1, line: 286, type: !7)
!134 = !DILocalVariable(name: "nx", scope: !120, file: !1, line: 292, type: !7)
!135 = !DILocalVariable(name: "new_func", scope: !120, file: !1, line: 298, type: !7)
!136 = !DILocalVariable(name: "new_args", scope: !120, file: !1, line: 307, type: !7)
!137 = !DILocalVariable(name: "a", scope: !120, file: !1, line: 309, type: !7)
!138 = !DILocalVariable(name: "nx", scope: !120, file: !1, line: 319, type: !7)
!139 = !DILocalVariable(name: "nx", scope: !120, file: !1, line: 325, type: !7)
!140 = !DILocalVariable(name: "ni", scope: !120, file: !1, line: 326, type: !7)
!141 = !DILocalVariable(name: "nx", scope: !120, file: !1, line: 332, type: !7)
!142 = !DILocalVariable(name: "nlo", scope: !120, file: !1, line: 333, type: !7)
!143 = !DILocalVariable(name: "nhi", scope: !120, file: !1, line: 340, type: !7)
!144 = !DILocalVariable(name: "nx", scope: !120, file: !1, line: 352, type: !7)
!145 = !DILocalVariable(name: "nhi", scope: !120, file: !1, line: 353, type: !7)
!146 = !DILocalVariable(name: "nlo", scope: !120, file: !1, line: 354, type: !7)
!147 = !DILocalVariable(name: "nx", scope: !120, file: !1, line: 360, type: !7)
!148 = !DILocalVariable(name: "nx", scope: !120, file: !1, line: 364, type: !7)
!149 = !DILocalVariable(name: "nd", scope: !120, file: !1, line: 365, type: !7)
!150 = !DILocalVariable(name: "sl_fields", scope: !120, file: !1, line: 371, type: !7)
!151 = !DILocalVariable(name: "new_fields", scope: !120, file: !1, line: 372, type: !7)
!152 = !DILocalVariable(name: "fi", scope: !120, file: !1, line: 374, type: !7)
!153 = !DILocalVariable(name: "fi_val", scope: !120, file: !1, line: 375, type: !7)
!154 = !DILocalVariable(name: "nv", scope: !120, file: !1, line: 376, type: !7)
!155 = !DILocalVariable(name: "new_spread", scope: !120, file: !1, line: 383, type: !7)
!156 = !DILocalVariable(name: "new_elems", scope: !120, file: !1, line: 398, type: !7)
!157 = !DILocalVariable(name: "el", scope: !120, file: !1, line: 400, type: !7)
!158 = !DILocalVariable(name: "nc", scope: !120, file: !1, line: 408, type: !7)
!159 = !DILocalVariable(name: "nb", scope: !120, file: !1, line: 409, type: !7)
!160 = !DILocalVariable(name: "new_else", scope: !120, file: !1, line: 410, type: !7)
!161 = !DILocalVariable(name: "nsub", scope: !120, file: !1, line: 424, type: !7)
!162 = !DILocalVariable(name: "new_arms", scope: !120, file: !1, line: 425, type: !7)
!163 = !DILocalVariable(name: "empty", scope: !120, file: !1, line: 431, type: !7)
!164 = !DILocalVariable(name: "arm_pat", scope: !120, file: !1, line: 432, type: !7)
!165 = !DILocalVariable(name: "arm_body", scope: !120, file: !1, line: 433, type: !7)
!166 = !DILocalVariable(name: "arm_arrow", scope: !120, file: !1, line: 434, type: !7)
!167 = !DILocalVariable(name: "npat", scope: !120, file: !1, line: 435, type: !7)
!168 = !DILocalVariable(name: "nbody", scope: !120, file: !1, line: 436, type: !7)
!169 = !DILocalVariable(name: "nb", scope: !120, file: !1, line: 446, type: !7)
!170 = !DILocalVariable(name: "r_start", scope: !120, file: !1, line: 454, type: !7)
!171 = !DILocalVariable(name: "r_end", scope: !120, file: !1, line: 455, type: !7)
!172 = !DILocalVariable(name: "r_pos", scope: !120, file: !1, line: 456, type: !7)
!173 = !DILocalVariable(name: "ns", scope: !120, file: !1, line: 457, type: !7)
!174 = !DILocalVariable(name: "ne", scope: !120, file: !1, line: 458, type: !7)
!175 = !DILocalVariable(name: "rinc", scope: !120, file: !1, line: 459, type: !7)
!176 = !DILocalVariable(name: "nbody", scope: !120, file: !1, line: 472, type: !7)
!177 = !DILocalVariable(name: "nx", scope: !120, file: !1, line: 479, type: !7)
!178 = !DILocalVariable(name: "nb", scope: !120, file: !1, line: 483, type: !7)
!179 = !DILocalVariable(name: "ureason", scope: !120, file: !1, line: 484, type: !7)
!180 = !DILocalVariable(name: "inner_ref", scope: !120, file: !1, line: 490, type: !7)
!181 = !DILocalVariable(name: "ni", scope: !120, file: !1, line: 491, type: !7)
!182 = !DILocation(line: 492, column: 13, scope: !120)
!183 = !DILocation(line: 244, column: 13, scope: !120)
!184 = !DILocation(line: 239, column: 17, scope: !120)
!185 = !DILocation(line: 242, column: 17, scope: !120)
!186 = !DILocation(line: 247, column: 13, scope: !120)
!187 = !DILocation(line: 250, column: 13, scope: !120)
!188 = !DILocation(line: 253, column: 13, scope: !120)
!189 = !DILocation(line: 259, column: 13, scope: !120)
!190 = !DILocation(line: 259, scope: !120)
!191 = !DILocation(line: 260, column: 13, scope: !120)
!192 = !DILocation(line: 260, scope: !120)
!193 = !DILocation(line: 261, column: 13, scope: !120)
!194 = !DILocation(line: 261, scope: !120)
!195 = !DILocation(line: 262, column: 13, scope: !120)
!196 = !DILocation(line: 262, scope: !120)
!197 = !DILocation(line: 263, column: 13, scope: !120)
!198 = !DILocation(line: 263, scope: !120)
!199 = !DILocation(line: 264, column: 13, scope: !120)
!200 = !DILocation(line: 264, scope: !120)
!201 = !DILocation(line: 265, column: 13, scope: !120)
!202 = !DILocation(line: 277, column: 13, scope: !120)
!203 = !DILocation(line: 267, column: 20, scope: !120)
!204 = !DILocation(line: 269, column: 13, scope: !120)
!205 = !DILocation(line: 269, scope: !120)
!206 = !DILocation(line: 270, column: 13, scope: !120)
!207 = !DILocation(line: 270, scope: !120)
!208 = !DILocation(line: 271, column: 13, scope: !120)
!209 = !DILocation(line: 271, scope: !120)
!210 = !DILocation(line: 272, column: 13, scope: !120)
!211 = !DILocation(line: 273, column: 17, scope: !120)
!212 = !DILocation(line: 273, scope: !120)
!213 = !DILocation(line: 275, column: 20, scope: !120)
!214 = !DILocation(line: 282, column: 13, scope: !120)
!215 = !DILocation(line: 285, column: 13, scope: !120)
!216 = !DILocation(line: 285, scope: !120)
!217 = !DILocation(line: 286, column: 13, scope: !120)
!218 = !DILocation(line: 286, scope: !120)
!219 = !DILocation(line: 287, column: 13, scope: !120)
!220 = !DILocation(line: 292, column: 13, scope: !120)
!221 = !DILocation(line: 292, scope: !120)
!222 = !DILocation(line: 293, column: 13, scope: !120)
!223 = !DILocation(line: 298, column: 13, scope: !120)
!224 = !DILocation(line: 298, scope: !120)
!225 = !DILocation(line: 312, column: 13, scope: !120)
!226 = !DILocation(line: 302, column: 34, scope: !120)
!227 = !DILocation(line: 307, column: 13, scope: !120)
!228 = !DILocation(line: 307, scope: !120)
!229 = !DILocation(line: 308, column: 13, scope: !120)
!230 = !DILocation(line: 309, column: 17, scope: !120)
!231 = !DILocation(line: 309, scope: !120)
!232 = !DILocation(line: 319, column: 13, scope: !120)
!233 = !DILocation(line: 319, scope: !120)
!234 = !DILocation(line: 320, column: 13, scope: !120)
!235 = !DILocation(line: 325, column: 13, scope: !120)
!236 = !DILocation(line: 325, scope: !120)
!237 = !DILocation(line: 326, column: 13, scope: !120)
!238 = !DILocation(line: 326, scope: !120)
!239 = !DILocation(line: 327, column: 13, scope: !120)
!240 = !DILocation(line: 332, column: 13, scope: !120)
!241 = !DILocation(line: 332, scope: !120)
!242 = !DILocation(line: 333, column: 13, scope: !120)
!243 = !DILocation(line: 333, scope: !120)
!244 = !DILocation(line: 347, column: 13, scope: !120)
!245 = !DILocation(line: 336, column: 25, scope: !120)
!246 = !DILocation(line: 340, column: 13, scope: !120)
!247 = !DILocation(line: 340, scope: !120)
!248 = !DILocation(line: 343, column: 25, scope: !120)
!249 = !DILocation(line: 352, column: 13, scope: !120)
!250 = !DILocation(line: 352, scope: !120)
!251 = !DILocation(line: 353, column: 13, scope: !120)
!252 = !DILocation(line: 353, scope: !120)
!253 = !DILocation(line: 354, column: 13, scope: !120)
!254 = !DILocation(line: 354, scope: !120)
!255 = !DILocation(line: 355, column: 13, scope: !120)
!256 = !DILocation(line: 360, column: 13, scope: !120)
!257 = !DILocation(line: 360, scope: !120)
!258 = !DILocation(line: 361, column: 13, scope: !120)
!259 = !DILocation(line: 364, column: 13, scope: !120)
!260 = !DILocation(line: 364, scope: !120)
!261 = !DILocation(line: 365, column: 13, scope: !120)
!262 = !DILocation(line: 365, scope: !120)
!263 = !DILocation(line: 366, column: 13, scope: !120)
!264 = !DILocation(line: 371, column: 13, scope: !120)
!265 = !DILocation(line: 371, scope: !120)
!266 = !DILocation(line: 372, column: 13, scope: !120)
!267 = !DILocation(line: 372, scope: !120)
!268 = !DILocation(line: 373, column: 13, scope: !120)
!269 = !DILocation(line: 391, column: 13, scope: !120)
!270 = !DILocation(line: 374, column: 17, scope: !120)
!271 = !DILocation(line: 374, scope: !120)
!272 = !DILocation(line: 375, column: 17, scope: !120)
!273 = !DILocation(line: 375, scope: !120)
!274 = !DILocation(line: 376, column: 17, scope: !120)
!275 = !DILocation(line: 376, scope: !120)
!276 = !DILocation(line: 383, column: 13, scope: !120)
!277 = !DILocation(line: 383, scope: !120)
!278 = !DILocation(line: 386, column: 32, scope: !120)
!279 = !DILocation(line: 398, column: 13, scope: !120)
!280 = !DILocation(line: 398, scope: !120)
!281 = !DILocation(line: 399, column: 13, scope: !120)
!282 = !DILocation(line: 403, column: 13, scope: !120)
!283 = !DILocation(line: 400, column: 17, scope: !120)
!284 = !DILocation(line: 400, scope: !120)
!285 = !DILocation(line: 408, column: 13, scope: !120)
!286 = !DILocation(line: 408, scope: !120)
!287 = !DILocation(line: 409, column: 13, scope: !120)
!288 = !DILocation(line: 409, scope: !120)
!289 = !DILocation(line: 410, column: 13, scope: !120)
!290 = !DILocation(line: 410, scope: !120)
!291 = !DILocation(line: 418, column: 13, scope: !120)
!292 = !DILocation(line: 413, column: 30, scope: !120)
!293 = !DILocation(line: 424, column: 13, scope: !120)
!294 = !DILocation(line: 424, scope: !120)
!295 = !DILocation(line: 425, column: 13, scope: !120)
!296 = !DILocation(line: 425, scope: !120)
!297 = !DILocation(line: 426, column: 13, scope: !120)
!298 = !DILocation(line: 441, column: 13, scope: !120)
!299 = !DILocation(line: 431, column: 17, scope: !120)
!300 = !DILocation(line: 431, scope: !120)
!301 = !DILocation(line: 432, column: 17, scope: !120)
!302 = !DILocation(line: 432, scope: !120)
!303 = !DILocation(line: 433, column: 17, scope: !120)
!304 = !DILocation(line: 433, scope: !120)
!305 = !DILocation(line: 434, column: 17, scope: !120)
!306 = !DILocation(line: 434, scope: !120)
!307 = !DILocation(line: 435, column: 17, scope: !120)
!308 = !DILocation(line: 435, scope: !120)
!309 = !DILocation(line: 436, column: 17, scope: !120)
!310 = !DILocation(line: 436, scope: !120)
!311 = !DILocation(line: 446, column: 13, scope: !120)
!312 = !DILocation(line: 446, scope: !120)
!313 = !DILocation(line: 447, column: 13, scope: !120)
!314 = !DILocation(line: 454, column: 13, scope: !120)
!315 = !DILocation(line: 454, scope: !120)
!316 = !DILocation(line: 455, column: 13, scope: !120)
!317 = !DILocation(line: 455, scope: !120)
!318 = !DILocation(line: 456, column: 13, scope: !120)
!319 = !DILocation(line: 456, scope: !120)
!320 = !DILocation(line: 457, column: 13, scope: !120)
!321 = !DILocation(line: 457, scope: !120)
!322 = !DILocation(line: 458, column: 13, scope: !120)
!323 = !DILocation(line: 458, scope: !120)
!324 = !DILocation(line: 459, column: 13, scope: !120)
!325 = !DILocation(line: 459, scope: !120)
!326 = !DILocation(line: 460, column: 13, scope: !120)
!327 = !DILocation(line: 472, column: 13, scope: !120)
!328 = !DILocation(line: 472, scope: !120)
!329 = !DILocation(line: 473, column: 13, scope: !120)
!330 = !DILocation(line: 479, column: 13, scope: !120)
!331 = !DILocation(line: 479, scope: !120)
!332 = !DILocation(line: 480, column: 13, scope: !120)
!333 = !DILocation(line: 483, column: 13, scope: !120)
!334 = !DILocation(line: 483, scope: !120)
!335 = !DILocation(line: 484, column: 13, scope: !120)
!336 = !DILocation(line: 484, scope: !120)
!337 = !DILocation(line: 485, column: 13, scope: !120)
!338 = !DILocation(line: 490, column: 13, scope: !120)
!339 = !DILocation(line: 490, scope: !120)
!340 = !DILocation(line: 491, column: 13, scope: !120)
!341 = !DILocation(line: 491, scope: !120)
!342 = distinct !DISubprogram(name: "rewrite_block", linkageName: "rewrite_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !343)
!343 = !{!344, !345}
!344 = !DILocalVariable(name: "out", scope: !342, file: !1, line: 634, type: !7)
!345 = !DILocalVariable(name: "s", scope: !342, file: !1, line: 636, type: !7)
!346 = !DILocation(line: 627, column: 13, scope: !347)
!347 = distinct !DISubprogram(name: "rewrite_stmt", linkageName: "rewrite_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !348)
!348 = !{!349, !350, !351, !352, !353, !354, !355, !356, !357, !358, !359, !360, !361, !362, !363, !364, !365, !366, !367, !368, !369, !370, !371, !372, !373, !374, !375, !376, !377, !378, !379, !380, !381}
!349 = !DILocalVariable(name: "orig_expr", scope: !347, file: !1, line: 503, type: !7)
!350 = !DILocalVariable(name: "ne", scope: !347, file: !1, line: 504, type: !7)
!351 = !DILocalVariable(name: "rv_opt", scope: !347, file: !1, line: 508, type: !7)
!352 = !DILocalVariable(name: "rpos", scope: !347, file: !1, line: 509, type: !7)
!353 = !DILocalVariable(name: "nv", scope: !347, file: !1, line: 512, type: !7)
!354 = !DILocalVariable(name: "tgt", scope: !347, file: !1, line: 525, type: !7)
!355 = !DILocalVariable(name: "val", scope: !347, file: !1, line: 526, type: !7)
!356 = !DILocalVariable(name: "nt", scope: !347, file: !1, line: 527, type: !7)
!357 = !DILocalVariable(name: "nv", scope: !347, file: !1, line: 528, type: !7)
!358 = !DILocalVariable(name: "vd_val", scope: !347, file: !1, line: 537, type: !7)
!359 = !DILocalVariable(name: "vd_pos", scope: !347, file: !1, line: 538, type: !7)
!360 = !DILocalVariable(name: "vd_name", scope: !347, file: !1, line: 539, type: !7)
!361 = !DILocalVariable(name: "vd_te", scope: !347, file: !1, line: 540, type: !7)
!362 = !DILocalVariable(name: "nv", scope: !347, file: !1, line: 543, type: !7)
!363 = !DILocalVariable(name: "cd_val", scope: !347, file: !1, line: 558, type: !7)
!364 = !DILocalVariable(name: "nv", scope: !347, file: !1, line: 559, type: !7)
!365 = !DILocalVariable(name: "new_cond", scope: !347, file: !1, line: 568, type: !7)
!366 = !DILocalVariable(name: "new_iter", scope: !347, file: !1, line: 576, type: !7)
!367 = !DILocalVariable(name: "fi_expr", scope: !347, file: !1, line: 582, type: !7)
!368 = !DILocalVariable(name: "fi_name", scope: !347, file: !1, line: 583, type: !7)
!369 = !DILocalVariable(name: "fi_pos", scope: !347, file: !1, line: 584, type: !7)
!370 = !DILocalVariable(name: "ie", scope: !347, file: !1, line: 585, type: !7)
!371 = !DILocalVariable(name: "new_range", scope: !347, file: !1, line: 592, type: !7)
!372 = !DILocalVariable(name: "fr_start", scope: !347, file: !1, line: 599, type: !7)
!373 = !DILocalVariable(name: "fr_end", scope: !347, file: !1, line: 600, type: !7)
!374 = !DILocalVariable(name: "fr_name", scope: !347, file: !1, line: 601, type: !7)
!375 = !DILocalVariable(name: "fr_pos", scope: !347, file: !1, line: 602, type: !7)
!376 = !DILocalVariable(name: "fr_inc", scope: !347, file: !1, line: 603, type: !7)
!377 = !DILocalVariable(name: "rs", scope: !347, file: !1, line: 604, type: !7)
!378 = !DILocalVariable(name: "re", scope: !347, file: !1, line: 605, type: !7)
!379 = !DILocalVariable(name: "nb", scope: !347, file: !1, line: 613, type: !7)
!380 = !DILocalVariable(name: "nc", scope: !347, file: !1, line: 622, type: !7)
!381 = !DILocalVariable(name: "nc", scope: !347, file: !1, line: 626, type: !7)
!382 = !DILocation(line: 634, column: 5, scope: !342)
!383 = !DILocation(line: 634, scope: !342)
!384 = !DILocation(line: 635, column: 5, scope: !342)
!385 = !DILocation(line: 636, column: 9, scope: !342)
!386 = !DILocation(line: 636, scope: !342)
!387 = !DILocation(line: 639, column: 5, scope: !342)
!388 = !DILocation(line: 503, column: 13, scope: !347)
!389 = !DILocation(line: 503, scope: !347)
!390 = !DILocation(line: 504, column: 13, scope: !347)
!391 = !DILocation(line: 504, scope: !347)
!392 = !DILocation(line: 505, column: 13, scope: !347)
!393 = !DILocation(line: 508, column: 13, scope: !347)
!394 = !DILocation(line: 508, scope: !347)
!395 = !DILocation(line: 509, column: 13, scope: !347)
!396 = !DILocation(line: 509, scope: !347)
!397 = !DILocation(line: 518, column: 21, scope: !347)
!398 = !DILocation(line: 512, column: 21, scope: !347)
!399 = !DILocation(line: 512, scope: !347)
!400 = !DILocation(line: 513, column: 21, scope: !347)
!401 = !DILocation(line: 525, column: 13, scope: !347)
!402 = !DILocation(line: 525, scope: !347)
!403 = !DILocation(line: 526, column: 13, scope: !347)
!404 = !DILocation(line: 526, scope: !347)
!405 = !DILocation(line: 527, column: 13, scope: !347)
!406 = !DILocation(line: 527, scope: !347)
!407 = !DILocation(line: 528, column: 13, scope: !347)
!408 = !DILocation(line: 528, scope: !347)
!409 = !DILocation(line: 529, column: 13, scope: !347)
!410 = !DILocation(line: 537, column: 13, scope: !347)
!411 = !DILocation(line: 537, scope: !347)
!412 = !DILocation(line: 538, column: 13, scope: !347)
!413 = !DILocation(line: 538, scope: !347)
!414 = !DILocation(line: 539, column: 13, scope: !347)
!415 = !DILocation(line: 539, scope: !347)
!416 = !DILocation(line: 540, column: 13, scope: !347)
!417 = !DILocation(line: 540, scope: !347)
!418 = !DILocation(line: 550, column: 21, scope: !347)
!419 = !DILocation(line: 543, column: 21, scope: !347)
!420 = !DILocation(line: 543, scope: !347)
!421 = !DILocation(line: 544, column: 21, scope: !347)
!422 = !DILocation(line: 558, column: 13, scope: !347)
!423 = !DILocation(line: 558, scope: !347)
!424 = !DILocation(line: 559, column: 13, scope: !347)
!425 = !DILocation(line: 559, scope: !347)
!426 = !DILocation(line: 560, column: 13, scope: !347)
!427 = !DILocation(line: 568, column: 13, scope: !347)
!428 = !DILocation(line: 568, scope: !347)
!429 = !DILocation(line: 614, column: 13, scope: !347)
!430 = !DILocation(line: 571, column: 30, scope: !347)
!431 = !DILocation(line: 576, column: 13, scope: !347)
!432 = !DILocation(line: 576, scope: !347)
!433 = !DILocation(line: 586, column: 30, scope: !347)
!434 = !DILocation(line: 592, column: 13, scope: !347)
!435 = !DILocation(line: 592, scope: !347)
!436 = !DILocation(line: 582, column: 21, scope: !347)
!437 = !DILocation(line: 582, scope: !347)
!438 = !DILocation(line: 583, column: 21, scope: !347)
!439 = !DILocation(line: 583, scope: !347)
!440 = !DILocation(line: 584, column: 21, scope: !347)
!441 = !DILocation(line: 584, scope: !347)
!442 = !DILocation(line: 585, column: 21, scope: !347)
!443 = !DILocation(line: 585, scope: !347)
!444 = !DILocation(line: 606, column: 31, scope: !347)
!445 = !DILocation(line: 613, column: 13, scope: !347)
!446 = !DILocation(line: 613, scope: !347)
!447 = !DILocation(line: 599, column: 21, scope: !347)
!448 = !DILocation(line: 599, scope: !347)
!449 = !DILocation(line: 600, column: 21, scope: !347)
!450 = !DILocation(line: 600, scope: !347)
!451 = !DILocation(line: 601, column: 21, scope: !347)
!452 = !DILocation(line: 601, scope: !347)
!453 = !DILocation(line: 602, column: 21, scope: !347)
!454 = !DILocation(line: 602, scope: !347)
!455 = !DILocation(line: 603, column: 21, scope: !347)
!456 = !DILocation(line: 603, scope: !347)
!457 = !DILocation(line: 604, column: 21, scope: !347)
!458 = !DILocation(line: 604, scope: !347)
!459 = !DILocation(line: 605, column: 21, scope: !347)
!460 = !DILocation(line: 605, scope: !347)
!461 = !DILocation(line: 619, column: 28, scope: !347)
!462 = !DILocation(line: 620, column: 31, scope: !347)
!463 = !DILocation(line: 622, column: 13, scope: !347)
!464 = !DILocation(line: 622, scope: !347)
!465 = !DILocation(line: 623, column: 13, scope: !347)
!466 = !DILocation(line: 626, column: 13, scope: !347)
!467 = !DILocation(line: 626, scope: !347)
!468 = distinct !DISubprogram(name: "rewrite_sync_expr", linkageName: "rewrite_sync_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !469)
!469 = !{!470}
!470 = !DILocalVariable(name: "empty", scope: !468, file: !1, line: 648, type: !7)
!471 = !DILocation(line: 648, column: 5, scope: !468)
!472 = !DILocation(line: 648, scope: !468)
!473 = !DILocation(line: 649, column: 5, scope: !468)
!474 = distinct !DISubprogram(name: "rewrite_sync_stmt", linkageName: "rewrite_sync_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !475)
!475 = !{!476}
!476 = !DILocalVariable(name: "empty", scope: !474, file: !1, line: 653, type: !7)
!477 = !DILocation(line: 653, column: 5, scope: !474)
!478 = !DILocation(line: 653, scope: !474)
!479 = !DILocation(line: 654, column: 5, scope: !474)
!480 = distinct !DISubprogram(name: "rewrite_sync_block", linkageName: "rewrite_sync_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !481)
!481 = !{!482}
!482 = !DILocalVariable(name: "empty", scope: !480, file: !1, line: 658, type: !7)
!483 = !DILocation(line: 658, column: 5, scope: !480)
!484 = !DILocation(line: 658, scope: !480)
!485 = !DILocation(line: 659, column: 5, scope: !480)
!486 = distinct !DISubprogram(name: "copy_expr", linkageName: "copy_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !487)
!487 = !{!488}
!488 = !DILocalVariable(name: "empty", scope: !486, file: !1, line: 663, type: !7)
!489 = !DILocation(line: 663, column: 5, scope: !486)
!490 = !DILocation(line: 663, scope: !486)
!491 = !DILocation(line: 664, column: 5, scope: !486)
