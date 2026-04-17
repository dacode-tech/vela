; ModuleID = 'bootstrap/stage2/src/parser/type_expr.vl'
source_filename = "bootstrap/stage2/src/parser/type_expr.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [56 x i8] }> <{ i64 55, [56 x i8] c"expected 'const' or 'mut' after '*' in raw pointer type\00" }>
@.vstr.1 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"function type parser exceeded step budget\00" }>
@.vstr.2 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"expected parameter type\00" }>
@.vstr.3 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.4 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.5 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"expected type name\00" }>
@.vstr.6 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.7 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"type argument parser exceeded step budget\00" }>
@.vstr.8 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"expected type argument\00" }>

define ptr @Parser.parse_type(ptr %0) !dbg !2 {
entry:
  %self = alloca ptr, align 8
  store ptr %0, ptr %self, align 8
  %self1 = load i64, ptr %self, align 8
  %etag = call i64 @TokenKind.Star()
  %call = call i64 @Parser.check(i64 %self1, i64 %etag)
  %cond = trunc i64 %call to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !5
  %a.ptr = inttoptr i64 %self2 to ptr, !dbg !5
  %call3 = call i64 @Parser.parse_raw_ptr_type(ptr %a.ptr), !dbg !5
  %ret.ptr = inttoptr i64 %call3 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5

else:                                             ; preds = %entry
  br label %merge, !dbg !5

merge:                                            ; preds = %else
  %self4 = load i64, ptr %self, align 8, !dbg !5
  %etag5 = call i64 @TokenKind.Amp(), !dbg !5
  %call6 = call i64 @Parser.check(i64 %self4, i64 %etag5), !dbg !5
  %cond7 = trunc i64 %call6 to i1, !dbg !5
  br i1 %cond7, label %then8, label %else9, !dbg !5

then8:                                            ; preds = %merge
  %self11 = load i64, ptr %self, align 8, !dbg !6
  %a.ptr12 = inttoptr i64 %self11 to ptr, !dbg !6
  %call13 = call i64 @Parser.parse_ref_type(ptr %a.ptr12), !dbg !6
  %ret.ptr14 = inttoptr i64 %call13 to ptr, !dbg !6
  ret ptr %ret.ptr14, !dbg !6

else9:                                            ; preds = %merge
  br label %merge10, !dbg !6

merge10:                                          ; preds = %else9
  %self15 = load i64, ptr %self, align 8, !dbg !6
  %etag16 = call i64 @TokenKind.LBracket(), !dbg !6
  %call17 = call i64 @Parser.check(i64 %self15, i64 %etag16), !dbg !6
  %cond18 = trunc i64 %call17 to i1, !dbg !6
  br i1 %cond18, label %then19, label %else20, !dbg !6

then19:                                           ; preds = %merge10
  %self22 = load i64, ptr %self, align 8, !dbg !7
  %a.ptr23 = inttoptr i64 %self22 to ptr, !dbg !7
  %call24 = call i64 @Parser.parse_array_or_slice_type(ptr %a.ptr23), !dbg !7
  %ret.ptr25 = inttoptr i64 %call24 to ptr, !dbg !7
  ret ptr %ret.ptr25, !dbg !7

else20:                                           ; preds = %merge10
  br label %merge21, !dbg !7

merge21:                                          ; preds = %else20
  %self26 = load i64, ptr %self, align 8, !dbg !7
  %etag27 = call i64 @TokenKind.KwFn(), !dbg !7
  %call28 = call i64 @Parser.check(i64 %self26, i64 %etag27), !dbg !7
  %cond29 = trunc i64 %call28 to i1, !dbg !7
  br i1 %cond29, label %then30, label %else31, !dbg !7

then30:                                           ; preds = %merge21
  %self33 = load i64, ptr %self, align 8, !dbg !8
  %a.ptr34 = inttoptr i64 %self33 to ptr, !dbg !8
  %call35 = call i64 @Parser.parse_func_type(ptr %a.ptr34), !dbg !8
  %ret.ptr36 = inttoptr i64 %call35 to ptr, !dbg !8
  ret ptr %ret.ptr36, !dbg !8

else31:                                           ; preds = %merge21
  br label %merge32, !dbg !8

merge32:                                          ; preds = %else31
  %self37 = load i64, ptr %self, align 8, !dbg !9
  %a.ptr38 = inttoptr i64 %self37 to ptr, !dbg !9
  %call39 = call i64 @Parser.parse_named_type(ptr %a.ptr38), !dbg !9
  %ret.ptr40 = inttoptr i64 %call39 to ptr, !dbg !9
  ret ptr %ret.ptr40, !dbg !9
}

declare i64 @Parser.check(i64, i64)

declare i64 @TokenKind.Star()

define i64 @Parser.parse_raw_ptr_type(ptr %0) !dbg !10 {
entry:
  %self = alloca ptr, align 8, !dbg !9
  store ptr %0, ptr %self, align 8, !dbg !9
  %self1 = load i64, ptr %self, align 8, !dbg !16
  %call = call i64 @Parser.advance_pos(i64 %self1), !dbg !16
  %star_pos = alloca i64, align 8, !dbg !16
  store i64 %call, ptr %star_pos, align 8, !dbg !16
    #dbg_declare(ptr %star_pos, !12, !DIExpression(), !17)
  %mutable = alloca i64, align 8, !dbg !18
  store i64 0, ptr %mutable, align 8, !dbg !18
    #dbg_declare(ptr %mutable, !14, !DIExpression(), !19)
  %self2 = load i64, ptr %self, align 8, !dbg !18
  %etag = call i64 @TokenKind.KwMut(), !dbg !18
  %call3 = call i64 @Parser.check(i64 %self2, i64 %etag), !dbg !18
  %cond = trunc i64 %call3 to i1, !dbg !18
  br i1 %cond, label %then, label %else, !dbg !18

then:                                             ; preds = %entry
  store i64 1, ptr %mutable, align 8, !dbg !20
  %self4 = load i64, ptr %self, align 8, !dbg !20
  %call5 = call i64 @Parser.advance(i64 %self4), !dbg !20
  br label %merge, !dbg !20

else:                                             ; preds = %entry
  %self6 = load i64, ptr %self, align 8, !dbg !20
  %etag7 = call i64 @TokenKind.KwConst(), !dbg !20
  %call8 = call i64 @Parser.check(i64 %self6, i64 %etag7), !dbg !20
  %cond9 = trunc i64 %call8 to i1, !dbg !20
  br i1 %cond9, label %then10, label %else11, !dbg !20

merge:                                            ; preds = %merge12, %then
  %ifval19 = phi i64 [ %call5, %then ], [ %ifval, %merge12 ], !dbg !20
  %self20 = load i64, ptr %self, align 8, !dbg !21
  %a.ptr = inttoptr i64 %self20 to ptr, !dbg !21
  %call21 = call ptr @Parser.parse_type(ptr %a.ptr), !dbg !21
  %r.nat = ptrtoint ptr %call21 to i64, !dbg !21
  %elem = alloca i64, align 8, !dbg !21
  store i64 %r.nat, ptr %elem, align 8, !dbg !21
    #dbg_declare(ptr %elem, !15, !DIExpression(), !22)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !23
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !23
  store i64 %call, ptr %field, align 8, !dbg !23
  %mutable22 = load i64, ptr %mutable, align 8, !dbg !23
  %field23 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !23
  store i64 %mutable22, ptr %field23, align 8, !dbg !23
  %field24 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !23
  store i64 %r.nat, ptr %field24, align 8, !dbg !23
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !23
  %enum.ptr = call ptr @TypeExpr.RawPtr(i64 %struct.i64), !dbg !23
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !23
  ret i64 %enum.i64, !dbg !23

then10:                                           ; preds = %else
  %self13 = load i64, ptr %self, align 8, !dbg !20
  %call14 = call i64 @Parser.advance(i64 %self13), !dbg !20
  br label %merge12, !dbg !20

else11:                                           ; preds = %else
  %self15 = load i64, ptr %self, align 8, !dbg !20
  %self16 = load i64, ptr %self, align 8, !dbg !20
  %call17 = call i64 @Parser.cur_pos(i64 %self16), !dbg !20
  %call18 = call i64 @Parser.error(i64 %self15, i64 %call17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [56 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !20
  br label %merge12, !dbg !20

merge12:                                          ; preds = %else11, %then10
  %ifval = phi i64 [ %call14, %then10 ], [ %call18, %else11 ], !dbg !20
  br label %merge, !dbg !20
}

declare i64 @TokenKind.Amp()

define i64 @Parser.parse_ref_type(ptr %0) !dbg !24 {
entry:
  %self = alloca ptr, align 8, !dbg !23
  store ptr %0, ptr %self, align 8, !dbg !23
  %self1 = load i64, ptr %self, align 8, !dbg !31
  %call = call i64 @Parser.advance_pos(i64 %self1), !dbg !31
  %ref_pos = alloca i64, align 8, !dbg !31
  store i64 %call, ptr %ref_pos, align 8, !dbg !31
    #dbg_declare(ptr %ref_pos, !26, !DIExpression(), !32)
  %mutable = alloca i64, align 8, !dbg !33
  store i64 0, ptr %mutable, align 8, !dbg !33
    #dbg_declare(ptr %mutable, !27, !DIExpression(), !34)
  %self2 = load i64, ptr %self, align 8, !dbg !33
  %etag = call i64 @TokenKind.KwMut(), !dbg !33
  %call3 = call i64 @Parser.check(i64 %self2, i64 %etag), !dbg !33
  %cond = trunc i64 %call3 to i1, !dbg !33
  br i1 %cond, label %then, label %else, !dbg !33

then:                                             ; preds = %entry
  store i64 1, ptr %mutable, align 8, !dbg !35
  %self4 = load i64, ptr %self, align 8, !dbg !35
  %call5 = call i64 @Parser.advance(i64 %self4), !dbg !35
  br label %merge, !dbg !35

else:                                             ; preds = %entry
  br label %merge, !dbg !35

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call5, %then ], [ 0, %else ], !dbg !35
  %self6 = load i64, ptr %self, align 8, !dbg !35
  %etag7 = call i64 @TokenKind.LBracket(), !dbg !35
  %call8 = call i64 @Parser.check(i64 %self6, i64 %etag7), !dbg !35
  %cond9 = trunc i64 %call8 to i1, !dbg !35
  br i1 %cond9, label %then10, label %else11, !dbg !35

then10:                                           ; preds = %merge
  %self13 = load i64, ptr %self, align 8, !dbg !36
  %call14 = call i64 @Parser.advance_pos(i64 %self13), !dbg !36
  %bracket_pos = alloca i64, align 8, !dbg !36
  store i64 %call14, ptr %bracket_pos, align 8, !dbg !36
    #dbg_declare(ptr %bracket_pos, !28, !DIExpression(), !37)
  %self15 = load i64, ptr %self, align 8, !dbg !38
  %a.ptr = inttoptr i64 %self15 to ptr, !dbg !38
  %call16 = call ptr @Parser.parse_type(ptr %a.ptr), !dbg !38
  %r.nat = ptrtoint ptr %call16 to i64, !dbg !38
  %elem = alloca i64, align 8, !dbg !38
  store i64 %r.nat, ptr %elem, align 8, !dbg !38
    #dbg_declare(ptr %elem, !29, !DIExpression(), !39)
  %self17 = load i64, ptr %self, align 8, !dbg !38
  %etag18 = call i64 @TokenKind.RBracket(), !dbg !38
  %call19 = call i64 @Parser.expect(i64 %self17, i64 %etag18), !dbg !38
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !40
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !40
  store i64 %call14, ptr %field, align 8, !dbg !40
  %mutable20 = load i64, ptr %mutable, align 8, !dbg !40
  %field21 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !40
  store i64 %mutable20, ptr %field21, align 8, !dbg !40
  %field22 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !40
  store i64 %r.nat, ptr %field22, align 8, !dbg !40
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !40
  %enum.ptr = call ptr @TypeExpr.Slice(i64 %struct.i64), !dbg !40
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !40
  ret i64 %enum.i64, !dbg !40

else11:                                           ; preds = %merge
  br label %merge12, !dbg !40

merge12:                                          ; preds = %else11
  %self23 = load i64, ptr %self, align 8, !dbg !41
  %a.ptr24 = inttoptr i64 %self23 to ptr, !dbg !41
  %call25 = call ptr @Parser.parse_type(ptr %a.ptr24), !dbg !41
  %r.nat26 = ptrtoint ptr %call25 to i64, !dbg !41
  %elem27 = alloca i64, align 8, !dbg !41
  store i64 %r.nat26, ptr %elem27, align 8, !dbg !41
    #dbg_declare(ptr %elem27, !30, !DIExpression(), !42)
  %struct28 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !43
  %field29 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct28, i32 0, i32 0, !dbg !43
  store i64 %call, ptr %field29, align 8, !dbg !43
  %mutable30 = load i64, ptr %mutable, align 8, !dbg !43
  %field31 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct28, i32 0, i32 1, !dbg !43
  store i64 %mutable30, ptr %field31, align 8, !dbg !43
  %field32 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct28, i32 0, i32 2, !dbg !43
  store i64 %r.nat26, ptr %field32, align 8, !dbg !43
  %struct.i6433 = ptrtoint ptr %struct28 to i64, !dbg !43
  %enum.ptr34 = call ptr @TypeExpr.Ref(i64 %struct.i6433), !dbg !43
  %enum.i6435 = ptrtoint ptr %enum.ptr34 to i64, !dbg !43
  ret i64 %enum.i6435, !dbg !43
}

declare i64 @TokenKind.LBracket()

define i64 @Parser.parse_array_or_slice_type(ptr %0) !dbg !44 {
entry:
  %self = alloca ptr, align 8, !dbg !43
  store ptr %0, ptr %self, align 8, !dbg !43
  %self1 = load i64, ptr %self, align 8, !dbg !49
  %call = call i64 @Parser.advance_pos(i64 %self1), !dbg !49
  %bracket_pos = alloca i64, align 8, !dbg !49
  store i64 %call, ptr %bracket_pos, align 8, !dbg !49
    #dbg_declare(ptr %bracket_pos, !46, !DIExpression(), !50)
  %self2 = load i64, ptr %self, align 8, !dbg !51
  %call3 = call i64 @Parser.parse_expr(i64 %self2), !dbg !51
  %size = alloca i64, align 8, !dbg !51
  store i64 %call3, ptr %size, align 8, !dbg !51
    #dbg_declare(ptr %size, !47, !DIExpression(), !52)
  %self4 = load i64, ptr %self, align 8, !dbg !51
  %etag = call i64 @TokenKind.RBracket(), !dbg !51
  %call5 = call i64 @Parser.expect(i64 %self4, i64 %etag), !dbg !51
  %self6 = load i64, ptr %self, align 8, !dbg !53
  %a.ptr = inttoptr i64 %self6 to ptr, !dbg !53
  %call7 = call ptr @Parser.parse_type(ptr %a.ptr), !dbg !53
  %r.nat = ptrtoint ptr %call7 to i64, !dbg !53
  %elem = alloca i64, align 8, !dbg !53
  store i64 %r.nat, ptr %elem, align 8, !dbg !53
    #dbg_declare(ptr %elem, !48, !DIExpression(), !54)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !55
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !55
  store i64 %call, ptr %field, align 8, !dbg !55
  %field8 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !55
  store i64 %call3, ptr %field8, align 8, !dbg !55
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !55
  store i64 %r.nat, ptr %field9, align 8, !dbg !55
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !55
  %enum.ptr = call ptr @TypeExpr.Array(i64 %struct.i64), !dbg !55
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !55
  ret i64 %enum.i64, !dbg !55
}

declare i64 @TokenKind.KwFn()

define i64 @Parser.parse_func_type(ptr %0) !dbg !56 {
entry:
  %self = alloca ptr, align 8, !dbg !55
  store ptr %0, ptr %self, align 8, !dbg !55
  %self1 = load i64, ptr %self, align 8, !dbg !63
  %etag = call i64 @TokenKind.KwFn(), !dbg !63
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !63
  %fn_pos = alloca i64, align 8, !dbg !63
  store i64 %call, ptr %fn_pos, align 8, !dbg !63
    #dbg_declare(ptr %fn_pos, !58, !DIExpression(), !64)
  %self2 = load i64, ptr %self, align 8, !dbg !63
  %etag3 = call i64 @TokenKind.LParen(), !dbg !63
  %call4 = call i64 @Parser.expect(i64 %self2, i64 %etag3), !dbg !63
  %params = alloca i64, align 8, !dbg !65
  %call5 = call i64 @List.new(), !dbg !65
  store i64 %call5, ptr %params, align 8, !dbg !65
    #dbg_declare(ptr %params, !59, !DIExpression(), !66)
  %param_steps = alloca i64, align 8, !dbg !67
  store i64 0, ptr %param_steps, align 8, !dbg !67
    #dbg_declare(ptr %param_steps, !60, !DIExpression(), !68)
  br label %while.cond, !dbg !69

while.cond:                                       ; preds = %merge49, %entry
  %self6 = load i64, ptr %self, align 8, !dbg !69
  %etag7 = call i64 @TokenKind.RParen(), !dbg !69
  %call8 = call i64 @Parser.check(i64 %self6, i64 %etag7), !dbg !69
  %not.cmp = icmp eq i64 %call8, 0, !dbg !69
  %not = zext i1 %not.cmp to i64, !dbg !69
  %and.l = trunc i64 %not to i1, !dbg !69
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !69

while.body:                                       ; preds = %and.merge
  %param_steps13 = load i64, ptr %param_steps, align 8, !dbg !69
  %ge = icmp sge i64 %param_steps13, 512, !dbg !69
  %ge.i64 = zext i1 %ge to i64, !dbg !69
  %cond14 = trunc i64 %ge.i64 to i1, !dbg !69
  br i1 %cond14, label %then, label %else, !dbg !69

while.end:                                        ; preds = %then32, %then, %and.merge
  %self76 = load i64, ptr %self, align 8, !dbg !70
  %etag77 = call i64 @TokenKind.RParen(), !dbg !70
  %call78 = call i64 @Parser.expect(i64 %self76, i64 %etag77), !dbg !70
  %ret = alloca ptr, align 8, !dbg !71
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !71
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !71
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !71
  %field79 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !71
  store i64 %call, ptr %field79, align 8, !dbg !71
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !71
  %enum.ptr = call ptr @TypeExpr.Named(i64 %struct.i64), !dbg !71
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !71
  store i64 %enum.i64, ptr %ret, align 8, !dbg !71
    #dbg_declare(ptr %ret, !62, !DIExpression(), !72)
  %self80 = load i64, ptr %self, align 8, !dbg !71
  %etag81 = call i64 @TokenKind.Newline(), !dbg !71
  %call82 = call i64 @Parser.check(i64 %self80, i64 %etag81), !dbg !71
  %not.cmp83 = icmp eq i64 %call82, 0, !dbg !71
  %not84 = zext i1 %not.cmp83 to i64, !dbg !71
  %and.l85 = trunc i64 %not84 to i1, !dbg !71
  br i1 %and.l85, label %and.rhs86, label %and.merge87, !dbg !71

and.rhs:                                          ; preds = %while.cond
  %self9 = load i64, ptr %self, align 8, !dbg !69
  %call10 = call i64 @Parser.at_end(i64 %self9), !dbg !69
  %not.cmp11 = icmp eq i64 %call10, 0, !dbg !69
  %not12 = zext i1 %not.cmp11 to i64, !dbg !69
  %and.r = trunc i64 %not12 to i1, !dbg !69
  br label %and.merge, !dbg !69

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not12, %and.rhs ], !dbg !69
  %cond = trunc i64 %and to i1, !dbg !69
  br i1 %cond, label %while.body, label %while.end, !dbg !69

then:                                             ; preds = %while.body
  %self15 = load i64, ptr %self, align 8, !dbg !69
  %self16 = load i64, ptr %self, align 8, !dbg !69
  %call17 = call i64 @Parser.cur_pos(i64 %self16), !dbg !69
  %call18 = call i64 @Parser.error(i64 %self15, i64 %call17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !69
  br label %while.end, !dbg !73

else:                                             ; preds = %while.body
  br label %merge, !dbg !73

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !73
  %params19 = load i64, ptr %params, align 8, !dbg !73
  %call20 = call i64 @List.len(i64 %params19), !dbg !73
  %gt = icmp sgt i64 %call20, 0, !dbg !73
  %gt.i64 = zext i1 %gt to i64, !dbg !73
  %cond21 = trunc i64 %gt.i64 to i1, !dbg !73
  br i1 %cond21, label %then22, label %else23, !dbg !73

post.break:                                       ; No predecessors!
  br label %merge, !dbg !73

then22:                                           ; preds = %merge
  %self25 = load i64, ptr %self, align 8, !dbg !73
  %etag26 = call i64 @TokenKind.Comma(), !dbg !73
  %call27 = call i64 @Parser.expect(i64 %self25, i64 %etag26), !dbg !73
  %self28 = load i64, ptr %self, align 8, !dbg !73
  %etag29 = call i64 @TokenKind.RParen(), !dbg !73
  %call30 = call i64 @Parser.check(i64 %self28, i64 %etag29), !dbg !73
  %cond31 = trunc i64 %call30 to i1, !dbg !73
  br i1 %cond31, label %then32, label %else33, !dbg !73

else23:                                           ; preds = %merge
  br label %merge24, !dbg !74

merge24:                                          ; preds = %else23, %merge34
  %ifval37 = phi i64 [ %ifval36, %merge34 ], [ 0, %else23 ], !dbg !74
  %self38 = load i64, ptr %self, align 8, !dbg !75
  %xm.ptr = inttoptr i64 %self38 to ptr, !dbg !75
  %fget = call i64 @Parser.__field_get_pos(ptr %xm.ptr), !dbg !75
  %before = alloca i64, align 8, !dbg !75
  store i64 %fget, ptr %before, align 8, !dbg !75
    #dbg_declare(ptr %before, !61, !DIExpression(), !76)
  %params39 = load i64, ptr %params, align 8, !dbg !75
  %self40 = load i64, ptr %self, align 8, !dbg !75
  %a.ptr = inttoptr i64 %self40 to ptr, !dbg !75
  %call41 = call ptr @Parser.parse_type(ptr %a.ptr), !dbg !75
  %r.nat = ptrtoint ptr %call41 to i64, !dbg !75
  %call42 = call i64 @List.push(i64 %params39, i64 %r.nat), !dbg !75
  %self43 = load i64, ptr %self, align 8, !dbg !75
  %xm.ptr44 = inttoptr i64 %self43 to ptr, !dbg !75
  %fget45 = call i64 @Parser.__field_get_pos(ptr %xm.ptr44), !dbg !75
  %eq = icmp eq i64 %fget45, %fget, !dbg !75
  %eq.i64 = zext i1 %eq to i64, !dbg !75
  %cond46 = trunc i64 %eq.i64 to i1, !dbg !75
  br i1 %cond46, label %then47, label %else48, !dbg !75

then32:                                           ; preds = %then22
  br label %while.end, !dbg !74

else33:                                           ; preds = %then22
  br label %merge34, !dbg !74

merge34:                                          ; preds = %else33, %post.break35
  %ifval36 = phi i64 [ 0, %post.break35 ], [ 0, %else33 ], !dbg !74
  br label %merge24, !dbg !74

post.break35:                                     ; No predecessors!
  br label %merge34, !dbg !74

then47:                                           ; preds = %merge24
  %self50 = load i64, ptr %self, align 8, !dbg !75
  %self51 = load i64, ptr %self, align 8, !dbg !75
  %call52 = call i64 @Parser.cur_pos(i64 %self51), !dbg !75
  %call53 = call i64 @Parser.error(i64 %self50, i64 %call52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !75
  %self54 = load i64, ptr %self, align 8, !dbg !75
  %call55 = call i64 @Parser.at_end(i64 %self54), !dbg !75
  %not.cmp56 = icmp eq i64 %call55, 0, !dbg !75
  %not57 = zext i1 %not.cmp56 to i64, !dbg !75
  %and.l58 = trunc i64 %not57 to i1, !dbg !75
  br i1 %and.l58, label %and.rhs59, label %and.merge60, !dbg !75

else48:                                           ; preds = %merge24
  br label %merge49, !dbg !75

merge49:                                          ; preds = %else48, %merge71
  %ifval75 = phi i64 [ %ifval74, %merge71 ], [ 0, %else48 ], !dbg !75
  %cur = load i64, ptr %param_steps, align 8, !dbg !70
  %addaug = add i64 %cur, 1, !dbg !70
  store i64 %addaug, ptr %param_steps, align 8, !dbg !70
  br label %while.cond, !dbg !70

and.rhs59:                                        ; preds = %then47
  %self61 = load i64, ptr %self, align 8, !dbg !75
  %etag62 = call i64 @TokenKind.RParen(), !dbg !75
  %call63 = call i64 @Parser.check(i64 %self61, i64 %etag62), !dbg !75
  %not.cmp64 = icmp eq i64 %call63, 0, !dbg !75
  %not65 = zext i1 %not.cmp64 to i64, !dbg !75
  %and.r66 = trunc i64 %not65 to i1, !dbg !75
  br label %and.merge60, !dbg !75

and.merge60:                                      ; preds = %and.rhs59, %then47
  %and67 = phi i64 [ 0, %then47 ], [ %not65, %and.rhs59 ], !dbg !75
  %cond68 = trunc i64 %and67 to i1, !dbg !75
  br i1 %cond68, label %then69, label %else70, !dbg !75

then69:                                           ; preds = %and.merge60
  %self72 = load i64, ptr %self, align 8, !dbg !75
  %call73 = call i64 @Parser.advance(i64 %self72), !dbg !75
  br label %merge71, !dbg !75

else70:                                           ; preds = %and.merge60
  br label %merge71, !dbg !75

merge71:                                          ; preds = %else70, %then69
  %ifval74 = phi i64 [ %call73, %then69 ], [ 0, %else70 ], !dbg !75
  br label %merge49, !dbg !75

and.rhs86:                                        ; preds = %while.end
  %self88 = load i64, ptr %self, align 8, !dbg !71
  %etag89 = call i64 @TokenKind.EOF(), !dbg !71
  %call90 = call i64 @Parser.check(i64 %self88, i64 %etag89), !dbg !71
  %not.cmp91 = icmp eq i64 %call90, 0, !dbg !71
  %not92 = zext i1 %not.cmp91 to i64, !dbg !71
  %and.r93 = trunc i64 %not92 to i1, !dbg !71
  br label %and.merge87, !dbg !71

and.merge87:                                      ; preds = %and.rhs86, %while.end
  %and94 = phi i64 [ 0, %while.end ], [ %not92, %and.rhs86 ], !dbg !71
  %and.l95 = trunc i64 %and94 to i1, !dbg !71
  br i1 %and.l95, label %and.rhs96, label %and.merge97, !dbg !71

and.rhs96:                                        ; preds = %and.merge87
  %self98 = load i64, ptr %self, align 8, !dbg !71
  %etag99 = call i64 @TokenKind.Comma(), !dbg !71
  %call100 = call i64 @Parser.check(i64 %self98, i64 %etag99), !dbg !71
  %not.cmp101 = icmp eq i64 %call100, 0, !dbg !71
  %not102 = zext i1 %not.cmp101 to i64, !dbg !71
  %and.r103 = trunc i64 %not102 to i1, !dbg !71
  br label %and.merge97, !dbg !71

and.merge97:                                      ; preds = %and.rhs96, %and.merge87
  %and104 = phi i64 [ 0, %and.merge87 ], [ %not102, %and.rhs96 ], !dbg !71
  %and.l105 = trunc i64 %and104 to i1, !dbg !71
  br i1 %and.l105, label %and.rhs106, label %and.merge107, !dbg !71

and.rhs106:                                       ; preds = %and.merge97
  %self108 = load i64, ptr %self, align 8, !dbg !71
  %etag109 = call i64 @TokenKind.RParen(), !dbg !71
  %call110 = call i64 @Parser.check(i64 %self108, i64 %etag109), !dbg !71
  %not.cmp111 = icmp eq i64 %call110, 0, !dbg !71
  %not112 = zext i1 %not.cmp111 to i64, !dbg !71
  %and.r113 = trunc i64 %not112 to i1, !dbg !71
  br label %and.merge107, !dbg !71

and.merge107:                                     ; preds = %and.rhs106, %and.merge97
  %and114 = phi i64 [ 0, %and.merge97 ], [ %not112, %and.rhs106 ], !dbg !71
  %and.l115 = trunc i64 %and114 to i1, !dbg !71
  br i1 %and.l115, label %and.rhs116, label %and.merge117, !dbg !71

and.rhs116:                                       ; preds = %and.merge107
  %self118 = load i64, ptr %self, align 8, !dbg !71
  %etag119 = call i64 @TokenKind.Gt(), !dbg !71
  %call120 = call i64 @Parser.check(i64 %self118, i64 %etag119), !dbg !71
  %not.cmp121 = icmp eq i64 %call120, 0, !dbg !71
  %not122 = zext i1 %not.cmp121 to i64, !dbg !71
  %and.r123 = trunc i64 %not122 to i1, !dbg !71
  br label %and.merge117, !dbg !71

and.merge117:                                     ; preds = %and.rhs116, %and.merge107
  %and124 = phi i64 [ 0, %and.merge107 ], [ %not122, %and.rhs116 ], !dbg !71
  %and.l125 = trunc i64 %and124 to i1, !dbg !71
  br i1 %and.l125, label %and.rhs126, label %and.merge127, !dbg !71

and.rhs126:                                       ; preds = %and.merge117
  %self128 = load i64, ptr %self, align 8, !dbg !71
  %etag129 = call i64 @TokenKind.RBracket(), !dbg !71
  %call130 = call i64 @Parser.check(i64 %self128, i64 %etag129), !dbg !71
  %not.cmp131 = icmp eq i64 %call130, 0, !dbg !71
  %not132 = zext i1 %not.cmp131 to i64, !dbg !71
  %and.r133 = trunc i64 %not132 to i1, !dbg !71
  br label %and.merge127, !dbg !71

and.merge127:                                     ; preds = %and.rhs126, %and.merge117
  %and134 = phi i64 [ 0, %and.merge117 ], [ %not132, %and.rhs126 ], !dbg !71
  %and.l135 = trunc i64 %and134 to i1, !dbg !71
  br i1 %and.l135, label %and.rhs136, label %and.merge137, !dbg !71

and.rhs136:                                       ; preds = %and.merge127
  %self138 = load i64, ptr %self, align 8, !dbg !71
  %etag139 = call i64 @TokenKind.RBrace(), !dbg !71
  %call140 = call i64 @Parser.check(i64 %self138, i64 %etag139), !dbg !71
  %not.cmp141 = icmp eq i64 %call140, 0, !dbg !71
  %not142 = zext i1 %not.cmp141 to i64, !dbg !71
  %and.r143 = trunc i64 %not142 to i1, !dbg !71
  br label %and.merge137, !dbg !71

and.merge137:                                     ; preds = %and.rhs136, %and.merge127
  %and144 = phi i64 [ 0, %and.merge127 ], [ %not142, %and.rhs136 ], !dbg !71
  %cond145 = trunc i64 %and144 to i1, !dbg !71
  br i1 %cond145, label %then146, label %else147, !dbg !71

then146:                                          ; preds = %and.merge137
  %self149 = load i64, ptr %self, align 8, !dbg !77
  %a.ptr150 = inttoptr i64 %self149 to ptr, !dbg !77
  %call151 = call ptr @Parser.parse_type(ptr %a.ptr150), !dbg !77
  %r.nat152 = ptrtoint ptr %call151 to i64, !dbg !77
  store i64 %r.nat152, ptr %ret, align 8, !dbg !77
  br label %merge148, !dbg !77

else147:                                          ; preds = %and.merge137
  br label %merge148, !dbg !77

merge148:                                         ; preds = %else147, %then146
  %ifval153 = phi i64 [ %r.nat152, %then146 ], [ 0, %else147 ], !dbg !77
  %struct154 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !78
  %field155 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct154, i32 0, i32 0, !dbg !78
  store i64 %call, ptr %field155, align 8, !dbg !78
  %params156 = load i64, ptr %params, align 8, !dbg !78
  %field157 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct154, i32 0, i32 1, !dbg !78
  store i64 %params156, ptr %field157, align 8, !dbg !78
  %ret158 = load ptr, ptr %ret, align 8, !dbg !78
  %v.i64 = ptrtoint ptr %ret158 to i64, !dbg !78
  %field159 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct154, i32 0, i32 2, !dbg !78
  store i64 %v.i64, ptr %field159, align 8, !dbg !78
  %struct.i64160 = ptrtoint ptr %struct154 to i64, !dbg !78
  %enum.ptr161 = call ptr @TypeExpr.Func(i64 %struct.i64160), !dbg !78
  %enum.i64162 = ptrtoint ptr %enum.ptr161 to i64, !dbg !78
  ret i64 %enum.i64162, !dbg !78
}

define i64 @Parser.parse_named_type(ptr %0) !dbg !79 {
entry:
  %self = alloca ptr, align 8, !dbg !78
  store ptr %0, ptr %self, align 8, !dbg !78
  %self1 = load i64, ptr %self, align 8, !dbg !87
  %call = call i64 @Parser.cur_pos(i64 %self1), !dbg !87
  %name_pos = alloca i64, align 8, !dbg !87
  store i64 %call, ptr %name_pos, align 8, !dbg !87
    #dbg_declare(ptr %name_pos, !81, !DIExpression(), !88)
  %self2 = load i64, ptr %self, align 8, !dbg !87
  %etag = call i64 @TokenKind.Ident(), !dbg !87
  %call3 = call i64 @Parser.check(i64 %self2, i64 %etag), !dbg !87
  %not.cmp = icmp eq i64 %call3, 0, !dbg !87
  %not = zext i1 %not.cmp to i64, !dbg !87
  %cond = trunc i64 %not to i1, !dbg !87
  br i1 %cond, label %then, label %else, !dbg !87

then:                                             ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !87
  %etag5 = call i64 @TokenKind.LBrace(), !dbg !87
  %call6 = call i64 @Parser.check(i64 %self4, i64 %etag5), !dbg !87
  %or.l = trunc i64 %call6 to i1, !dbg !87
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !87

else:                                             ; preds = %entry
  br label %merge, !dbg !89

merge:                                            ; preds = %else
  %self42 = load i64, ptr %self, align 8, !dbg !90
  %call43 = call i64 @Parser.cur(i64 %self42), !dbg !90
  %call44 = call i64 @Token.__field_get_lexeme(i64 %call43), !dbg !90
  %name = alloca i64, align 8, !dbg !90
  store i64 %call44, ptr %name, align 8, !dbg !90
    #dbg_declare(ptr %name, !82, !DIExpression(), !91)
  %call45 = call i64 @strlen(i64 %call44), !dbg !90
  %eq = icmp eq i64 %call45, 1, !dbg !90
  %eq.i64 = zext i1 %eq to i64, !dbg !90
  %and.l = trunc i64 %eq.i64 to i1, !dbg !90
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !90

or.rhs:                                           ; preds = %then
  %self7 = load i64, ptr %self, align 8, !dbg !87
  %etag8 = call i64 @TokenKind.Newline(), !dbg !87
  %call9 = call i64 @Parser.check(i64 %self7, i64 %etag8), !dbg !87
  br label %or.merge, !dbg !87

or.merge:                                         ; preds = %or.rhs, %then
  %or = phi i64 [ 1, %then ], [ %call9, %or.rhs ], !dbg !87
  %or.l10 = trunc i64 %or to i1, !dbg !87
  br i1 %or.l10, label %or.merge12, label %or.rhs11, !dbg !87

or.rhs11:                                         ; preds = %or.merge
  %self13 = load i64, ptr %self, align 8, !dbg !87
  %etag14 = call i64 @TokenKind.EOF(), !dbg !87
  %call15 = call i64 @Parser.check(i64 %self13, i64 %etag14), !dbg !87
  br label %or.merge12, !dbg !87

or.merge12:                                       ; preds = %or.rhs11, %or.merge
  %or16 = phi i64 [ 1, %or.merge ], [ %call15, %or.rhs11 ], !dbg !87
  %cond17 = trunc i64 %or16 to i1, !dbg !87
  br i1 %cond17, label %then18, label %else19, !dbg !87

then18:                                           ; preds = %or.merge12
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !92
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !92
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !92
  %field21 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !92
  store i64 %call, ptr %field21, align 8, !dbg !92
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !92
  %enum.ptr = call ptr @TypeExpr.Named(i64 %struct.i64), !dbg !92
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !92
  ret i64 %enum.i64, !dbg !92

else19:                                           ; preds = %or.merge12
  br label %merge20, !dbg !92

merge20:                                          ; preds = %else19
  %self22 = load i64, ptr %self, align 8, !dbg !92
  %self23 = load i64, ptr %self, align 8, !dbg !92
  %call24 = call i64 @Parser.cur_pos(i64 %self23), !dbg !92
  %call25 = call i64 @Parser.error(i64 %self22, i64 %call24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !92
  %self26 = load i64, ptr %self, align 8, !dbg !92
  %call27 = call i64 @Parser.at_end(i64 %self26), !dbg !92
  %not.cmp28 = icmp eq i64 %call27, 0, !dbg !92
  %not29 = zext i1 %not.cmp28 to i64, !dbg !92
  %cond30 = trunc i64 %not29 to i1, !dbg !92
  br i1 %cond30, label %then31, label %else32, !dbg !92

then31:                                           ; preds = %merge20
  %self34 = load i64, ptr %self, align 8, !dbg !92
  %call35 = call i64 @Parser.advance(i64 %self34), !dbg !92
  br label %merge33, !dbg !92

else32:                                           ; preds = %merge20
  br label %merge33, !dbg !92

merge33:                                          ; preds = %else32, %then31
  %ifval = phi i64 [ %call35, %then31 ], [ 0, %else32 ], !dbg !92
  %struct36 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !89
  %field37 = getelementptr inbounds nuw { i64, i64 }, ptr %struct36, i32 0, i32 0, !dbg !89
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %field37, align 8, !dbg !89
  %field38 = getelementptr inbounds nuw { i64, i64 }, ptr %struct36, i32 0, i32 1, !dbg !89
  store i64 %call, ptr %field38, align 8, !dbg !89
  %struct.i6439 = ptrtoint ptr %struct36 to i64, !dbg !89
  %enum.ptr40 = call ptr @TypeExpr.Named(i64 %struct.i6439), !dbg !89
  %enum.i6441 = ptrtoint ptr %enum.ptr40 to i64, !dbg !89
  ret i64 %enum.i6441, !dbg !89

and.rhs:                                          ; preds = %merge
  %call46 = call i64 @byte_at(i64 %call44, i64 0), !dbg !90
  %eq47 = icmp eq i64 %call46, 95, !dbg !90
  %eq.i6448 = zext i1 %eq47 to i64, !dbg !90
  %and.r = trunc i64 %eq.i6448 to i1, !dbg !90
  br label %and.merge, !dbg !90

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %eq.i6448, %and.rhs ], !dbg !90
  %cond49 = trunc i64 %and to i1, !dbg !90
  br i1 %cond49, label %then50, label %else51, !dbg !90

then50:                                           ; preds = %and.merge
  %self53 = load i64, ptr %self, align 8, !dbg !90
  %call54 = call i64 @Parser.advance(i64 %self53), !dbg !90
  %etag55 = call ptr @TypeExpr.Infer(), !dbg !93
  %enum.i6456 = ptrtoint ptr %etag55 to i64, !dbg !93
  ret i64 %enum.i6456, !dbg !93

else51:                                           ; preds = %and.merge
  br label %merge52, !dbg !93

merge52:                                          ; preds = %else51
  %self57 = load i64, ptr %self, align 8, !dbg !94
  %call58 = call i64 @Parser.advance_lexeme(i64 %self57), !dbg !94
  %type_name = alloca i64, align 8, !dbg !94
  store i64 %call58, ptr %type_name, align 8, !dbg !94
    #dbg_declare(ptr %type_name, !83, !DIExpression(), !95)
  %self59 = load i64, ptr %self, align 8, !dbg !94
  %etag60 = call i64 @TokenKind.Lt(), !dbg !94
  %call61 = call i64 @Parser.check(i64 %self59, i64 %etag60), !dbg !94
  %cond62 = trunc i64 %call61 to i1, !dbg !94
  br i1 %cond62, label %then63, label %else64, !dbg !94

then63:                                           ; preds = %merge52
  %self66 = load i64, ptr %self, align 8, !dbg !94
  %call67 = call i64 @Parser.advance(i64 %self66), !dbg !94
  %args = alloca i64, align 8, !dbg !96
  %call68 = call i64 @List.new(), !dbg !96
  store i64 %call68, ptr %args, align 8, !dbg !96
    #dbg_declare(ptr %args, !84, !DIExpression(), !97)
  %arg_steps = alloca i64, align 8, !dbg !98
  store i64 0, ptr %arg_steps, align 8, !dbg !98
    #dbg_declare(ptr %arg_steps, !85, !DIExpression(), !99)
  br label %while.cond, !dbg !100

else64:                                           ; preds = %merge52
  br label %merge65, !dbg !101

merge65:                                          ; preds = %else64
  %struct164 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !102
  %field165 = getelementptr inbounds nuw { i64, i64 }, ptr %struct164, i32 0, i32 0, !dbg !102
  store i64 %call58, ptr %field165, align 8, !dbg !102
  %field166 = getelementptr inbounds nuw { i64, i64 }, ptr %struct164, i32 0, i32 1, !dbg !102
  store i64 %call, ptr %field166, align 8, !dbg !102
  %struct.i64167 = ptrtoint ptr %struct164 to i64, !dbg !102
  %enum.ptr168 = call ptr @TypeExpr.Named(i64 %struct.i64167), !dbg !102
  %enum.i64169 = ptrtoint ptr %enum.ptr168 to i64, !dbg !102
  ret i64 %enum.i64169, !dbg !102

while.cond:                                       ; preds = %merge126, %then63
  %self69 = load i64, ptr %self, align 8, !dbg !100
  %etag70 = call i64 @TokenKind.Gt(), !dbg !100
  %call71 = call i64 @Parser.check(i64 %self69, i64 %etag70), !dbg !100
  %not.cmp72 = icmp eq i64 %call71, 0, !dbg !100
  %not73 = zext i1 %not.cmp72 to i64, !dbg !100
  %and.l74 = trunc i64 %not73 to i1, !dbg !100
  br i1 %and.l74, label %and.rhs75, label %and.merge76, !dbg !100

while.body:                                       ; preds = %and.merge76
  %arg_steps84 = load i64, ptr %arg_steps, align 8, !dbg !100
  %ge = icmp sge i64 %arg_steps84, 512, !dbg !100
  %ge.i64 = zext i1 %ge to i64, !dbg !100
  %cond85 = trunc i64 %ge.i64 to i1, !dbg !100
  br i1 %cond85, label %then86, label %else87, !dbg !100

while.end:                                        ; preds = %then107, %then86, %and.merge76
  %self153 = load i64, ptr %self, align 8, !dbg !103
  %etag154 = call i64 @TokenKind.Gt(), !dbg !103
  %call155 = call i64 @Parser.expect(i64 %self153, i64 %etag154), !dbg !103
  %struct156 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !101
  %field157 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct156, i32 0, i32 0, !dbg !101
  store i64 %call58, ptr %field157, align 8, !dbg !101
  %field158 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct156, i32 0, i32 1, !dbg !101
  store i64 %call, ptr %field158, align 8, !dbg !101
  %args159 = load i64, ptr %args, align 8, !dbg !101
  %field160 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct156, i32 0, i32 2, !dbg !101
  store i64 %args159, ptr %field160, align 8, !dbg !101
  %struct.i64161 = ptrtoint ptr %struct156 to i64, !dbg !101
  %enum.ptr162 = call ptr @TypeExpr.Generic(i64 %struct.i64161), !dbg !101
  %enum.i64163 = ptrtoint ptr %enum.ptr162 to i64, !dbg !101
  ret i64 %enum.i64163, !dbg !101

and.rhs75:                                        ; preds = %while.cond
  %self77 = load i64, ptr %self, align 8, !dbg !100
  %call78 = call i64 @Parser.at_end(i64 %self77), !dbg !100
  %not.cmp79 = icmp eq i64 %call78, 0, !dbg !100
  %not80 = zext i1 %not.cmp79 to i64, !dbg !100
  %and.r81 = trunc i64 %not80 to i1, !dbg !100
  br label %and.merge76, !dbg !100

and.merge76:                                      ; preds = %and.rhs75, %while.cond
  %and82 = phi i64 [ 0, %while.cond ], [ %not80, %and.rhs75 ], !dbg !100
  %cond83 = trunc i64 %and82 to i1, !dbg !100
  br i1 %cond83, label %while.body, label %while.end, !dbg !100

then86:                                           ; preds = %while.body
  %self89 = load i64, ptr %self, align 8, !dbg !100
  %self90 = load i64, ptr %self, align 8, !dbg !100
  %call91 = call i64 @Parser.cur_pos(i64 %self90), !dbg !100
  %call92 = call i64 @Parser.error(i64 %self89, i64 %call91, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !100
  br label %while.end, !dbg !104

else87:                                           ; preds = %while.body
  br label %merge88, !dbg !104

merge88:                                          ; preds = %else87, %post.break
  %ifval93 = phi i64 [ 0, %post.break ], [ 0, %else87 ], !dbg !104
  %args94 = load i64, ptr %args, align 8, !dbg !104
  %call95 = call i64 @List.len(i64 %args94), !dbg !104
  %gt = icmp sgt i64 %call95, 0, !dbg !104
  %gt.i64 = zext i1 %gt to i64, !dbg !104
  %cond96 = trunc i64 %gt.i64 to i1, !dbg !104
  br i1 %cond96, label %then97, label %else98, !dbg !104

post.break:                                       ; No predecessors!
  br label %merge88, !dbg !104

then97:                                           ; preds = %merge88
  %self100 = load i64, ptr %self, align 8, !dbg !104
  %etag101 = call i64 @TokenKind.Comma(), !dbg !104
  %call102 = call i64 @Parser.expect(i64 %self100, i64 %etag101), !dbg !104
  %self103 = load i64, ptr %self, align 8, !dbg !104
  %etag104 = call i64 @TokenKind.Gt(), !dbg !104
  %call105 = call i64 @Parser.check(i64 %self103, i64 %etag104), !dbg !104
  %cond106 = trunc i64 %call105 to i1, !dbg !104
  br i1 %cond106, label %then107, label %else108, !dbg !104

else98:                                           ; preds = %merge88
  br label %merge99, !dbg !105

merge99:                                          ; preds = %else98, %merge109
  %ifval112 = phi i64 [ %ifval111, %merge109 ], [ 0, %else98 ], !dbg !105
  %self113 = load i64, ptr %self, align 8, !dbg !106
  %xm.ptr = inttoptr i64 %self113 to ptr, !dbg !106
  %fget = call i64 @Parser.__field_get_pos(ptr %xm.ptr), !dbg !106
  %before = alloca i64, align 8, !dbg !106
  store i64 %fget, ptr %before, align 8, !dbg !106
    #dbg_declare(ptr %before, !86, !DIExpression(), !107)
  %args114 = load i64, ptr %args, align 8, !dbg !106
  %self115 = load i64, ptr %self, align 8, !dbg !106
  %a.ptr = inttoptr i64 %self115 to ptr, !dbg !106
  %call116 = call ptr @Parser.parse_type(ptr %a.ptr), !dbg !106
  %r.nat = ptrtoint ptr %call116 to i64, !dbg !106
  %call117 = call i64 @List.push(i64 %args114, i64 %r.nat), !dbg !106
  %self118 = load i64, ptr %self, align 8, !dbg !106
  %xm.ptr119 = inttoptr i64 %self118 to ptr, !dbg !106
  %fget120 = call i64 @Parser.__field_get_pos(ptr %xm.ptr119), !dbg !106
  %eq121 = icmp eq i64 %fget120, %fget, !dbg !106
  %eq.i64122 = zext i1 %eq121 to i64, !dbg !106
  %cond123 = trunc i64 %eq.i64122 to i1, !dbg !106
  br i1 %cond123, label %then124, label %else125, !dbg !106

then107:                                          ; preds = %then97
  br label %while.end, !dbg !105

else108:                                          ; preds = %then97
  br label %merge109, !dbg !105

merge109:                                         ; preds = %else108, %post.break110
  %ifval111 = phi i64 [ 0, %post.break110 ], [ 0, %else108 ], !dbg !105
  br label %merge99, !dbg !105

post.break110:                                    ; No predecessors!
  br label %merge109, !dbg !105

then124:                                          ; preds = %merge99
  %self127 = load i64, ptr %self, align 8, !dbg !106
  %self128 = load i64, ptr %self, align 8, !dbg !106
  %call129 = call i64 @Parser.cur_pos(i64 %self128), !dbg !106
  %call130 = call i64 @Parser.error(i64 %self127, i64 %call129, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !106
  %self131 = load i64, ptr %self, align 8, !dbg !106
  %call132 = call i64 @Parser.at_end(i64 %self131), !dbg !106
  %not.cmp133 = icmp eq i64 %call132, 0, !dbg !106
  %not134 = zext i1 %not.cmp133 to i64, !dbg !106
  %and.l135 = trunc i64 %not134 to i1, !dbg !106
  br i1 %and.l135, label %and.rhs136, label %and.merge137, !dbg !106

else125:                                          ; preds = %merge99
  br label %merge126, !dbg !106

merge126:                                         ; preds = %else125, %merge148
  %ifval152 = phi i64 [ %ifval151, %merge148 ], [ 0, %else125 ], !dbg !106
  %cur = load i64, ptr %arg_steps, align 8, !dbg !103
  %addaug = add i64 %cur, 1, !dbg !103
  store i64 %addaug, ptr %arg_steps, align 8, !dbg !103
  br label %while.cond, !dbg !103

and.rhs136:                                       ; preds = %then124
  %self138 = load i64, ptr %self, align 8, !dbg !106
  %etag139 = call i64 @TokenKind.Gt(), !dbg !106
  %call140 = call i64 @Parser.check(i64 %self138, i64 %etag139), !dbg !106
  %not.cmp141 = icmp eq i64 %call140, 0, !dbg !106
  %not142 = zext i1 %not.cmp141 to i64, !dbg !106
  %and.r143 = trunc i64 %not142 to i1, !dbg !106
  br label %and.merge137, !dbg !106

and.merge137:                                     ; preds = %and.rhs136, %then124
  %and144 = phi i64 [ 0, %then124 ], [ %not142, %and.rhs136 ], !dbg !106
  %cond145 = trunc i64 %and144 to i1, !dbg !106
  br i1 %cond145, label %then146, label %else147, !dbg !106

then146:                                          ; preds = %and.merge137
  %self149 = load i64, ptr %self, align 8, !dbg !106
  %call150 = call i64 @Parser.advance(i64 %self149), !dbg !106
  br label %merge148, !dbg !106

else147:                                          ; preds = %and.merge137
  br label %merge148, !dbg !106

merge148:                                         ; preds = %else147, %then146
  %ifval151 = phi i64 [ %call150, %then146 ], [ 0, %else147 ], !dbg !106
  br label %merge126, !dbg !106
}

declare i64 @Parser.advance_pos(i64)

declare i64 @TokenKind.KwMut()

declare i64 @Parser.advance(i64)

declare i64 @TokenKind.KwConst()

declare i64 @Parser.error(i64, i64, i64)

declare i64 @Parser.cur_pos(i64)

declare i64 @TypeExpr.RawPtr(i64)

declare noalias ptr @malloc(i32)

declare i64 @Parser.expect(i64, i64)

declare i64 @TokenKind.RBracket()

declare i64 @TypeExpr.Slice(i64)

declare i64 @TypeExpr.Ref(i64)

declare i64 @Parser.parse_expr(i64)

declare i64 @TypeExpr.Array(i64)

declare i64 @Parser.expect_pos(i64, i64)

declare i64 @TokenKind.LParen()

declare i64 @List.new()

declare i64 @TokenKind.RParen()

declare i64 @Parser.at_end(i64)

declare i64 @List.len(i64)

declare i64 @TokenKind.Comma()

declare i64 @Parser.__field_get_pos(i64)

declare i64 @List.push(i64, i64)

declare i64 @TypeExpr.Named(i64)

declare i64 @TokenKind.Newline()

declare i64 @TokenKind.EOF()

declare i64 @TokenKind.Gt()

declare i64 @TokenKind.RBrace()

declare i64 @TypeExpr.Func(i64)

declare i64 @TokenKind.Ident()

declare i64 @TokenKind.LBrace()

declare i64 @Token.__field_get_lexeme(i64)

declare i64 @Parser.cur(i64)

declare i64 @strlen(ptr)

declare i64 @byte_at(ptr, i64)

declare ptr @TypeExpr.Infer()

declare i64 @Parser.advance_lexeme(i64)

declare i64 @TokenKind.Lt()

declare i64 @TypeExpr.Generic(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/parser/type_expr.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Parser.parse_type", linkageName: "Parser.parse_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 14, column: 13, scope: !2)
!6 = !DILocation(line: 17, column: 13, scope: !2)
!7 = !DILocation(line: 20, column: 13, scope: !2)
!8 = !DILocation(line: 23, column: 13, scope: !2)
!9 = !DILocation(line: 25, column: 9, scope: !2)
!10 = distinct !DISubprogram(name: "Parser.parse_raw_ptr_type", linkageName: "Parser.parse_raw_ptr_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !11)
!11 = !{!12, !14, !15}
!12 = !DILocalVariable(name: "star_pos", scope: !10, file: !1, line: 29, type: !13)
!13 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!14 = !DILocalVariable(name: "mutable", scope: !10, file: !1, line: 30, type: !13)
!15 = !DILocalVariable(name: "elem", scope: !10, file: !1, line: 39, type: !13)
!16 = !DILocation(line: 29, column: 9, scope: !10)
!17 = !DILocation(line: 29, scope: !10)
!18 = !DILocation(line: 30, column: 9, scope: !10)
!19 = !DILocation(line: 30, scope: !10)
!20 = !DILocation(line: 32, column: 21, scope: !10)
!21 = !DILocation(line: 39, column: 9, scope: !10)
!22 = !DILocation(line: 39, scope: !10)
!23 = !DILocation(line: 40, column: 9, scope: !10)
!24 = distinct !DISubprogram(name: "Parser.parse_ref_type", linkageName: "Parser.parse_ref_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !25)
!25 = !{!26, !27, !28, !29, !30}
!26 = !DILocalVariable(name: "ref_pos", scope: !24, file: !1, line: 44, type: !13)
!27 = !DILocalVariable(name: "mutable", scope: !24, file: !1, line: 45, type: !13)
!28 = !DILocalVariable(name: "bracket_pos", scope: !24, file: !1, line: 51, type: !13)
!29 = !DILocalVariable(name: "elem", scope: !24, file: !1, line: 52, type: !13)
!30 = !DILocalVariable(name: "elem", scope: !24, file: !1, line: 56, type: !13)
!31 = !DILocation(line: 44, column: 9, scope: !24)
!32 = !DILocation(line: 44, scope: !24)
!33 = !DILocation(line: 45, column: 9, scope: !24)
!34 = !DILocation(line: 45, scope: !24)
!35 = !DILocation(line: 47, column: 21, scope: !24)
!36 = !DILocation(line: 51, column: 13, scope: !24)
!37 = !DILocation(line: 51, scope: !24)
!38 = !DILocation(line: 52, column: 13, scope: !24)
!39 = !DILocation(line: 52, scope: !24)
!40 = !DILocation(line: 54, column: 13, scope: !24)
!41 = !DILocation(line: 56, column: 9, scope: !24)
!42 = !DILocation(line: 56, scope: !24)
!43 = !DILocation(line: 57, column: 9, scope: !24)
!44 = distinct !DISubprogram(name: "Parser.parse_array_or_slice_type", linkageName: "Parser.parse_array_or_slice_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !45)
!45 = !{!46, !47, !48}
!46 = !DILocalVariable(name: "bracket_pos", scope: !44, file: !1, line: 61, type: !13)
!47 = !DILocalVariable(name: "size", scope: !44, file: !1, line: 62, type: !13)
!48 = !DILocalVariable(name: "elem", scope: !44, file: !1, line: 64, type: !13)
!49 = !DILocation(line: 61, column: 9, scope: !44)
!50 = !DILocation(line: 61, scope: !44)
!51 = !DILocation(line: 62, column: 9, scope: !44)
!52 = !DILocation(line: 62, scope: !44)
!53 = !DILocation(line: 64, column: 9, scope: !44)
!54 = !DILocation(line: 64, scope: !44)
!55 = !DILocation(line: 65, column: 9, scope: !44)
!56 = distinct !DISubprogram(name: "Parser.parse_func_type", linkageName: "Parser.parse_func_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !57)
!57 = !{!58, !59, !60, !61, !62}
!58 = !DILocalVariable(name: "fn_pos", scope: !56, file: !1, line: 69, type: !13)
!59 = !DILocalVariable(name: "params", scope: !56, file: !1, line: 71, type: !13)
!60 = !DILocalVariable(name: "param_steps", scope: !56, file: !1, line: 72, type: !13)
!61 = !DILocalVariable(name: "before", scope: !56, file: !1, line: 84, type: !13)
!62 = !DILocalVariable(name: "ret", scope: !56, file: !1, line: 95, type: !13)
!63 = !DILocation(line: 69, column: 9, scope: !56)
!64 = !DILocation(line: 69, scope: !56)
!65 = !DILocation(line: 71, column: 9, scope: !56)
!66 = !DILocation(line: 71, scope: !56)
!67 = !DILocation(line: 72, column: 9, scope: !56)
!68 = !DILocation(line: 72, scope: !56)
!69 = !DILocation(line: 73, column: 9, scope: !56)
!70 = !DILocation(line: 92, column: 25, scope: !56)
!71 = !DILocation(line: 95, column: 9, scope: !56)
!72 = !DILocation(line: 95, scope: !56)
!73 = !DILocation(line: 76, column: 17, scope: !56)
!74 = !DILocation(line: 81, column: 21, scope: !56)
!75 = !DILocation(line: 84, column: 13, scope: !56)
!76 = !DILocation(line: 84, scope: !56)
!77 = !DILocation(line: 97, column: 17, scope: !56)
!78 = !DILocation(line: 99, column: 9, scope: !56)
!79 = distinct !DISubprogram(name: "Parser.parse_named_type", linkageName: "Parser.parse_named_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !80)
!80 = !{!81, !82, !83, !84, !85, !86}
!81 = !DILocalVariable(name: "name_pos", scope: !79, file: !1, line: 103, type: !13)
!82 = !DILocalVariable(name: "name", scope: !79, file: !1, line: 115, type: !13)
!83 = !DILocalVariable(name: "type_name", scope: !79, file: !1, line: 122, type: !13)
!84 = !DILocalVariable(name: "args", scope: !79, file: !1, line: 125, type: !13)
!85 = !DILocalVariable(name: "arg_steps", scope: !79, file: !1, line: 126, type: !13)
!86 = !DILocalVariable(name: "before", scope: !79, file: !1, line: 138, type: !13)
!87 = !DILocation(line: 103, column: 9, scope: !79)
!88 = !DILocation(line: 103, scope: !79)
!89 = !DILocation(line: 112, column: 13, scope: !79)
!90 = !DILocation(line: 115, column: 9, scope: !79)
!91 = !DILocation(line: 115, scope: !79)
!92 = !DILocation(line: 106, column: 17, scope: !79)
!93 = !DILocation(line: 119, column: 13, scope: !79)
!94 = !DILocation(line: 122, column: 9, scope: !79)
!95 = !DILocation(line: 122, scope: !79)
!96 = !DILocation(line: 125, column: 13, scope: !79)
!97 = !DILocation(line: 125, scope: !79)
!98 = !DILocation(line: 126, column: 13, scope: !79)
!99 = !DILocation(line: 126, scope: !79)
!100 = !DILocation(line: 127, column: 13, scope: !79)
!101 = !DILocation(line: 149, column: 13, scope: !79)
!102 = !DILocation(line: 151, column: 9, scope: !79)
!103 = !DILocation(line: 146, column: 27, scope: !79)
!104 = !DILocation(line: 130, column: 21, scope: !79)
!105 = !DILocation(line: 135, column: 25, scope: !79)
!106 = !DILocation(line: 138, column: 17, scope: !79)
!107 = !DILocation(line: 138, scope: !79)
