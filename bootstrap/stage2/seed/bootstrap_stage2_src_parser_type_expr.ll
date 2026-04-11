; ModuleID = 'bootstrap/stage2/src/parser/type_expr.vl'
source_filename = "bootstrap/stage2/src/parser/type_expr.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"function type parser exceeded step budget\00" }>
@.vstr.1 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"expected parameter type\00" }>
@.vstr.2 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.3 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.4 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"expected type name\00" }>
@.vstr.5 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.6 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"type argument parser exceeded step budget\00" }>
@.vstr.7 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"expected type argument\00" }>

define ptr @Parser.parse_type(ptr %0) !dbg !2 {
entry:
  %self = alloca ptr, align 8
  store ptr %0, ptr %self, align 8
  %self1 = load i64, ptr %self, align 8
  %etag = call i64 @TokenKind.Amp()
  %call = call i64 @Parser.check(i64 %self1, i64 %etag)
  %cond = trunc i64 %call to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !5
  %a.ptr = inttoptr i64 %self2 to ptr, !dbg !5
  %call3 = call i64 @Parser.parse_ref_type(ptr %a.ptr), !dbg !5
  %ret.ptr = inttoptr i64 %call3 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5

else:                                             ; preds = %entry
  br label %merge, !dbg !5

merge:                                            ; preds = %else
  %self4 = load i64, ptr %self, align 8, !dbg !5
  %etag5 = call i64 @TokenKind.LBracket(), !dbg !5
  %call6 = call i64 @Parser.check(i64 %self4, i64 %etag5), !dbg !5
  %cond7 = trunc i64 %call6 to i1, !dbg !5
  br i1 %cond7, label %then8, label %else9, !dbg !5

then8:                                            ; preds = %merge
  %self11 = load i64, ptr %self, align 8, !dbg !6
  %a.ptr12 = inttoptr i64 %self11 to ptr, !dbg !6
  %call13 = call i64 @Parser.parse_array_or_slice_type(ptr %a.ptr12), !dbg !6
  %ret.ptr14 = inttoptr i64 %call13 to ptr, !dbg !6
  ret ptr %ret.ptr14, !dbg !6

else9:                                            ; preds = %merge
  br label %merge10, !dbg !6

merge10:                                          ; preds = %else9
  %self15 = load i64, ptr %self, align 8, !dbg !6
  %etag16 = call i64 @TokenKind.KwFn(), !dbg !6
  %call17 = call i64 @Parser.check(i64 %self15, i64 %etag16), !dbg !6
  %cond18 = trunc i64 %call17 to i1, !dbg !6
  br i1 %cond18, label %then19, label %else20, !dbg !6

then19:                                           ; preds = %merge10
  %self22 = load i64, ptr %self, align 8, !dbg !7
  %a.ptr23 = inttoptr i64 %self22 to ptr, !dbg !7
  %call24 = call i64 @Parser.parse_func_type(ptr %a.ptr23), !dbg !7
  %ret.ptr25 = inttoptr i64 %call24 to ptr, !dbg !7
  ret ptr %ret.ptr25, !dbg !7

else20:                                           ; preds = %merge10
  br label %merge21, !dbg !7

merge21:                                          ; preds = %else20
  %self26 = load i64, ptr %self, align 8, !dbg !8
  %a.ptr27 = inttoptr i64 %self26 to ptr, !dbg !8
  %call28 = call i64 @Parser.parse_named_type(ptr %a.ptr27), !dbg !8
  %ret.ptr29 = inttoptr i64 %call28 to ptr, !dbg !8
  ret ptr %ret.ptr29, !dbg !8
}

declare i64 @Parser.check(i64, i64)

declare i64 @TokenKind.Amp()

define i64 @Parser.parse_ref_type(ptr %0) !dbg !9 {
entry:
  %self = alloca ptr, align 8, !dbg !8
  store ptr %0, ptr %self, align 8, !dbg !8
  %self1 = load i64, ptr %self, align 8, !dbg !17
  %call = call i64 @Parser.advance_pos(i64 %self1), !dbg !17
  %ref_pos = alloca i64, align 8, !dbg !17
  store i64 %call, ptr %ref_pos, align 8, !dbg !17
    #dbg_declare(ptr %ref_pos, !11, !DIExpression(), !18)
  %mutable = alloca i64, align 8, !dbg !19
  store i64 0, ptr %mutable, align 8, !dbg !19
    #dbg_declare(ptr %mutable, !13, !DIExpression(), !20)
  %self2 = load i64, ptr %self, align 8, !dbg !19
  %etag = call i64 @TokenKind.KwMut(), !dbg !19
  %call3 = call i64 @Parser.check(i64 %self2, i64 %etag), !dbg !19
  %cond = trunc i64 %call3 to i1, !dbg !19
  br i1 %cond, label %then, label %else, !dbg !19

then:                                             ; preds = %entry
  store i64 1, ptr %mutable, align 8, !dbg !21
  %self4 = load i64, ptr %self, align 8, !dbg !21
  %call5 = call i64 @Parser.advance(i64 %self4), !dbg !21
  br label %merge, !dbg !21

else:                                             ; preds = %entry
  br label %merge, !dbg !21

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call5, %then ], [ 0, %else ], !dbg !21
  %self6 = load i64, ptr %self, align 8, !dbg !21
  %etag7 = call i64 @TokenKind.LBracket(), !dbg !21
  %call8 = call i64 @Parser.check(i64 %self6, i64 %etag7), !dbg !21
  %cond9 = trunc i64 %call8 to i1, !dbg !21
  br i1 %cond9, label %then10, label %else11, !dbg !21

then10:                                           ; preds = %merge
  %self13 = load i64, ptr %self, align 8, !dbg !22
  %call14 = call i64 @Parser.advance_pos(i64 %self13), !dbg !22
  %bracket_pos = alloca i64, align 8, !dbg !22
  store i64 %call14, ptr %bracket_pos, align 8, !dbg !22
    #dbg_declare(ptr %bracket_pos, !14, !DIExpression(), !23)
  %self15 = load i64, ptr %self, align 8, !dbg !24
  %a.ptr = inttoptr i64 %self15 to ptr, !dbg !24
  %call16 = call ptr @Parser.parse_type(ptr %a.ptr), !dbg !24
  %r.i64 = ptrtoint ptr %call16 to i64, !dbg !24
  %elem = alloca i64, align 8, !dbg !24
  store i64 %r.i64, ptr %elem, align 8, !dbg !24
    #dbg_declare(ptr %elem, !15, !DIExpression(), !25)
  %self17 = load i64, ptr %self, align 8, !dbg !24
  %etag18 = call i64 @TokenKind.RBracket(), !dbg !24
  %call19 = call i64 @Parser.expect(i64 %self17, i64 %etag18), !dbg !24
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !26
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !26
  store i64 %call14, ptr %field, align 8, !dbg !26
  %mutable20 = load i64, ptr %mutable, align 8, !dbg !26
  %field21 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !26
  store i64 %mutable20, ptr %field21, align 8, !dbg !26
  %field22 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !26
  store i64 %r.i64, ptr %field22, align 8, !dbg !26
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !26
  %enum.ptr = call ptr @TypeExpr.Slice(i64 %struct.i64), !dbg !26
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !26
  ret i64 %enum.i64, !dbg !26

else11:                                           ; preds = %merge
  br label %merge12, !dbg !26

merge12:                                          ; preds = %else11
  %self23 = load i64, ptr %self, align 8, !dbg !27
  %a.ptr24 = inttoptr i64 %self23 to ptr, !dbg !27
  %call25 = call ptr @Parser.parse_type(ptr %a.ptr24), !dbg !27
  %r.i6426 = ptrtoint ptr %call25 to i64, !dbg !27
  %elem27 = alloca i64, align 8, !dbg !27
  store i64 %r.i6426, ptr %elem27, align 8, !dbg !27
    #dbg_declare(ptr %elem27, !16, !DIExpression(), !28)
  %struct28 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !29
  %field29 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct28, i32 0, i32 0, !dbg !29
  store i64 %call, ptr %field29, align 8, !dbg !29
  %mutable30 = load i64, ptr %mutable, align 8, !dbg !29
  %field31 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct28, i32 0, i32 1, !dbg !29
  store i64 %mutable30, ptr %field31, align 8, !dbg !29
  %field32 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct28, i32 0, i32 2, !dbg !29
  store i64 %r.i6426, ptr %field32, align 8, !dbg !29
  %struct.i6433 = ptrtoint ptr %struct28 to i64, !dbg !29
  %enum.ptr34 = call ptr @TypeExpr.Ref(i64 %struct.i6433), !dbg !29
  %enum.i6435 = ptrtoint ptr %enum.ptr34 to i64, !dbg !29
  ret i64 %enum.i6435, !dbg !29
}

declare i64 @TokenKind.LBracket()

define i64 @Parser.parse_array_or_slice_type(ptr %0) !dbg !30 {
entry:
  %self = alloca ptr, align 8, !dbg !29
  store ptr %0, ptr %self, align 8, !dbg !29
  %self1 = load i64, ptr %self, align 8, !dbg !35
  %call = call i64 @Parser.advance_pos(i64 %self1), !dbg !35
  %bracket_pos = alloca i64, align 8, !dbg !35
  store i64 %call, ptr %bracket_pos, align 8, !dbg !35
    #dbg_declare(ptr %bracket_pos, !32, !DIExpression(), !36)
  %self2 = load i64, ptr %self, align 8, !dbg !37
  %call3 = call i64 @Parser.parse_expr(i64 %self2), !dbg !37
  %size = alloca i64, align 8, !dbg !37
  store i64 %call3, ptr %size, align 8, !dbg !37
    #dbg_declare(ptr %size, !33, !DIExpression(), !38)
  %self4 = load i64, ptr %self, align 8, !dbg !37
  %etag = call i64 @TokenKind.RBracket(), !dbg !37
  %call5 = call i64 @Parser.expect(i64 %self4, i64 %etag), !dbg !37
  %self6 = load i64, ptr %self, align 8, !dbg !39
  %a.ptr = inttoptr i64 %self6 to ptr, !dbg !39
  %call7 = call ptr @Parser.parse_type(ptr %a.ptr), !dbg !39
  %r.i64 = ptrtoint ptr %call7 to i64, !dbg !39
  %elem = alloca i64, align 8, !dbg !39
  store i64 %r.i64, ptr %elem, align 8, !dbg !39
    #dbg_declare(ptr %elem, !34, !DIExpression(), !40)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !41
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !41
  store i64 %call, ptr %field, align 8, !dbg !41
  %field8 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !41
  store i64 %call3, ptr %field8, align 8, !dbg !41
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !41
  store i64 %r.i64, ptr %field9, align 8, !dbg !41
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !41
  %enum.ptr = call ptr @TypeExpr.Array(i64 %struct.i64), !dbg !41
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !41
  ret i64 %enum.i64, !dbg !41
}

declare i64 @TokenKind.KwFn()

define i64 @Parser.parse_func_type(ptr %0) !dbg !42 {
entry:
  %self = alloca ptr, align 8, !dbg !41
  store ptr %0, ptr %self, align 8, !dbg !41
  %self1 = load i64, ptr %self, align 8, !dbg !49
  %etag = call i64 @TokenKind.KwFn(), !dbg !49
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !49
  %fn_pos = alloca i64, align 8, !dbg !49
  store i64 %call, ptr %fn_pos, align 8, !dbg !49
    #dbg_declare(ptr %fn_pos, !44, !DIExpression(), !50)
  %self2 = load i64, ptr %self, align 8, !dbg !49
  %etag3 = call i64 @TokenKind.LParen(), !dbg !49
  %call4 = call i64 @Parser.expect(i64 %self2, i64 %etag3), !dbg !49
  %params = alloca i64, align 8, !dbg !51
  %call5 = call i64 @List.new(), !dbg !51
  store i64 %call5, ptr %params, align 8, !dbg !51
    #dbg_declare(ptr %params, !45, !DIExpression(), !52)
  %param_steps = alloca i64, align 8, !dbg !53
  store i64 0, ptr %param_steps, align 8, !dbg !53
    #dbg_declare(ptr %param_steps, !46, !DIExpression(), !54)
  br label %while.cond, !dbg !55

while.cond:                                       ; preds = %merge49, %entry
  %self6 = load i64, ptr %self, align 8, !dbg !55
  %etag7 = call i64 @TokenKind.RParen(), !dbg !55
  %call8 = call i64 @Parser.check(i64 %self6, i64 %etag7), !dbg !55
  %not.cmp = icmp eq i64 %call8, 0, !dbg !55
  %not = zext i1 %not.cmp to i64, !dbg !55
  %and.l = trunc i64 %not to i1, !dbg !55
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !55

while.body:                                       ; preds = %and.merge
  %param_steps13 = load i64, ptr %param_steps, align 8, !dbg !55
  %ge = icmp sge i64 %param_steps13, 512, !dbg !55
  %ge.i64 = zext i1 %ge to i64, !dbg !55
  %cond14 = trunc i64 %ge.i64 to i1, !dbg !55
  br i1 %cond14, label %then, label %else, !dbg !55

while.end:                                        ; preds = %then32, %then, %and.merge
  %self76 = load i64, ptr %self, align 8, !dbg !56
  %etag77 = call i64 @TokenKind.RParen(), !dbg !56
  %call78 = call i64 @Parser.expect(i64 %self76, i64 %etag77), !dbg !56
  %ret = alloca ptr, align 8, !dbg !57
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !57
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !57
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !57
  %field79 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !57
  store i64 %call, ptr %field79, align 8, !dbg !57
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !57
  %enum.ptr = call ptr @TypeExpr.Named(i64 %struct.i64), !dbg !57
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !57
  store i64 %enum.i64, ptr %ret, align 8, !dbg !57
    #dbg_declare(ptr %ret, !48, !DIExpression(), !58)
  %self80 = load i64, ptr %self, align 8, !dbg !57
  %etag81 = call i64 @TokenKind.Newline(), !dbg !57
  %call82 = call i64 @Parser.check(i64 %self80, i64 %etag81), !dbg !57
  %not.cmp83 = icmp eq i64 %call82, 0, !dbg !57
  %not84 = zext i1 %not.cmp83 to i64, !dbg !57
  %and.l85 = trunc i64 %not84 to i1, !dbg !57
  br i1 %and.l85, label %and.rhs86, label %and.merge87, !dbg !57

and.rhs:                                          ; preds = %while.cond
  %self9 = load i64, ptr %self, align 8, !dbg !55
  %call10 = call i64 @Parser.at_end(i64 %self9), !dbg !55
  %not.cmp11 = icmp eq i64 %call10, 0, !dbg !55
  %not12 = zext i1 %not.cmp11 to i64, !dbg !55
  %and.r = trunc i64 %not12 to i1, !dbg !55
  br label %and.merge, !dbg !55

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not12, %and.rhs ], !dbg !55
  %cond = trunc i64 %and to i1, !dbg !55
  br i1 %cond, label %while.body, label %while.end, !dbg !55

then:                                             ; preds = %while.body
  %self15 = load i64, ptr %self, align 8, !dbg !55
  %self16 = load i64, ptr %self, align 8, !dbg !55
  %call17 = call i64 @Parser.cur_pos(i64 %self16), !dbg !55
  %call18 = call i64 @Parser.error(i64 %self15, i64 %call17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !55
  br label %while.end, !dbg !59

else:                                             ; preds = %while.body
  br label %merge, !dbg !59

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !59
  %params19 = load i64, ptr %params, align 8, !dbg !59
  %call20 = call i64 @List.len(i64 %params19), !dbg !59
  %gt = icmp sgt i64 %call20, 0, !dbg !59
  %gt.i64 = zext i1 %gt to i64, !dbg !59
  %cond21 = trunc i64 %gt.i64 to i1, !dbg !59
  br i1 %cond21, label %then22, label %else23, !dbg !59

post.break:                                       ; No predecessors!
  br label %merge, !dbg !59

then22:                                           ; preds = %merge
  %self25 = load i64, ptr %self, align 8, !dbg !59
  %etag26 = call i64 @TokenKind.Comma(), !dbg !59
  %call27 = call i64 @Parser.expect(i64 %self25, i64 %etag26), !dbg !59
  %self28 = load i64, ptr %self, align 8, !dbg !59
  %etag29 = call i64 @TokenKind.RParen(), !dbg !59
  %call30 = call i64 @Parser.check(i64 %self28, i64 %etag29), !dbg !59
  %cond31 = trunc i64 %call30 to i1, !dbg !59
  br i1 %cond31, label %then32, label %else33, !dbg !59

else23:                                           ; preds = %merge
  br label %merge24, !dbg !60

merge24:                                          ; preds = %else23, %merge34
  %ifval37 = phi i64 [ %ifval36, %merge34 ], [ 0, %else23 ], !dbg !60
  %self38 = load i64, ptr %self, align 8, !dbg !61
  %xm.ptr = inttoptr i64 %self38 to ptr, !dbg !61
  %fget = call i64 @Parser.__field_get_pos(ptr %xm.ptr), !dbg !61
  %before = alloca i64, align 8, !dbg !61
  store i64 %fget, ptr %before, align 8, !dbg !61
    #dbg_declare(ptr %before, !47, !DIExpression(), !62)
  %params39 = load i64, ptr %params, align 8, !dbg !61
  %self40 = load i64, ptr %self, align 8, !dbg !61
  %a.ptr = inttoptr i64 %self40 to ptr, !dbg !61
  %call41 = call ptr @Parser.parse_type(ptr %a.ptr), !dbg !61
  %r.i64 = ptrtoint ptr %call41 to i64, !dbg !61
  %call42 = call i64 @List.push(i64 %params39, i64 %r.i64), !dbg !61
  %self43 = load i64, ptr %self, align 8, !dbg !61
  %xm.ptr44 = inttoptr i64 %self43 to ptr, !dbg !61
  %fget45 = call i64 @Parser.__field_get_pos(ptr %xm.ptr44), !dbg !61
  %eq = icmp eq i64 %fget45, %fget, !dbg !61
  %eq.i64 = zext i1 %eq to i64, !dbg !61
  %cond46 = trunc i64 %eq.i64 to i1, !dbg !61
  br i1 %cond46, label %then47, label %else48, !dbg !61

then32:                                           ; preds = %then22
  br label %while.end, !dbg !60

else33:                                           ; preds = %then22
  br label %merge34, !dbg !60

merge34:                                          ; preds = %else33, %post.break35
  %ifval36 = phi i64 [ 0, %post.break35 ], [ 0, %else33 ], !dbg !60
  br label %merge24, !dbg !60

post.break35:                                     ; No predecessors!
  br label %merge34, !dbg !60

then47:                                           ; preds = %merge24
  %self50 = load i64, ptr %self, align 8, !dbg !61
  %self51 = load i64, ptr %self, align 8, !dbg !61
  %call52 = call i64 @Parser.cur_pos(i64 %self51), !dbg !61
  %call53 = call i64 @Parser.error(i64 %self50, i64 %call52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !61
  %self54 = load i64, ptr %self, align 8, !dbg !61
  %call55 = call i64 @Parser.at_end(i64 %self54), !dbg !61
  %not.cmp56 = icmp eq i64 %call55, 0, !dbg !61
  %not57 = zext i1 %not.cmp56 to i64, !dbg !61
  %and.l58 = trunc i64 %not57 to i1, !dbg !61
  br i1 %and.l58, label %and.rhs59, label %and.merge60, !dbg !61

else48:                                           ; preds = %merge24
  br label %merge49, !dbg !61

merge49:                                          ; preds = %else48, %merge71
  %ifval75 = phi i64 [ %ifval74, %merge71 ], [ 0, %else48 ], !dbg !61
  %cur = load i64, ptr %param_steps, align 8, !dbg !56
  %addaug = add i64 %cur, 1, !dbg !56
  store i64 %addaug, ptr %param_steps, align 8, !dbg !56
  br label %while.cond, !dbg !56

and.rhs59:                                        ; preds = %then47
  %self61 = load i64, ptr %self, align 8, !dbg !61
  %etag62 = call i64 @TokenKind.RParen(), !dbg !61
  %call63 = call i64 @Parser.check(i64 %self61, i64 %etag62), !dbg !61
  %not.cmp64 = icmp eq i64 %call63, 0, !dbg !61
  %not65 = zext i1 %not.cmp64 to i64, !dbg !61
  %and.r66 = trunc i64 %not65 to i1, !dbg !61
  br label %and.merge60, !dbg !61

and.merge60:                                      ; preds = %and.rhs59, %then47
  %and67 = phi i64 [ 0, %then47 ], [ %not65, %and.rhs59 ], !dbg !61
  %cond68 = trunc i64 %and67 to i1, !dbg !61
  br i1 %cond68, label %then69, label %else70, !dbg !61

then69:                                           ; preds = %and.merge60
  %self72 = load i64, ptr %self, align 8, !dbg !61
  %call73 = call i64 @Parser.advance(i64 %self72), !dbg !61
  br label %merge71, !dbg !61

else70:                                           ; preds = %and.merge60
  br label %merge71, !dbg !61

merge71:                                          ; preds = %else70, %then69
  %ifval74 = phi i64 [ %call73, %then69 ], [ 0, %else70 ], !dbg !61
  br label %merge49, !dbg !61

and.rhs86:                                        ; preds = %while.end
  %self88 = load i64, ptr %self, align 8, !dbg !57
  %etag89 = call i64 @TokenKind.EOF(), !dbg !57
  %call90 = call i64 @Parser.check(i64 %self88, i64 %etag89), !dbg !57
  %not.cmp91 = icmp eq i64 %call90, 0, !dbg !57
  %not92 = zext i1 %not.cmp91 to i64, !dbg !57
  %and.r93 = trunc i64 %not92 to i1, !dbg !57
  br label %and.merge87, !dbg !57

and.merge87:                                      ; preds = %and.rhs86, %while.end
  %and94 = phi i64 [ 0, %while.end ], [ %not92, %and.rhs86 ], !dbg !57
  %and.l95 = trunc i64 %and94 to i1, !dbg !57
  br i1 %and.l95, label %and.rhs96, label %and.merge97, !dbg !57

and.rhs96:                                        ; preds = %and.merge87
  %self98 = load i64, ptr %self, align 8, !dbg !57
  %etag99 = call i64 @TokenKind.Comma(), !dbg !57
  %call100 = call i64 @Parser.check(i64 %self98, i64 %etag99), !dbg !57
  %not.cmp101 = icmp eq i64 %call100, 0, !dbg !57
  %not102 = zext i1 %not.cmp101 to i64, !dbg !57
  %and.r103 = trunc i64 %not102 to i1, !dbg !57
  br label %and.merge97, !dbg !57

and.merge97:                                      ; preds = %and.rhs96, %and.merge87
  %and104 = phi i64 [ 0, %and.merge87 ], [ %not102, %and.rhs96 ], !dbg !57
  %and.l105 = trunc i64 %and104 to i1, !dbg !57
  br i1 %and.l105, label %and.rhs106, label %and.merge107, !dbg !57

and.rhs106:                                       ; preds = %and.merge97
  %self108 = load i64, ptr %self, align 8, !dbg !57
  %etag109 = call i64 @TokenKind.RParen(), !dbg !57
  %call110 = call i64 @Parser.check(i64 %self108, i64 %etag109), !dbg !57
  %not.cmp111 = icmp eq i64 %call110, 0, !dbg !57
  %not112 = zext i1 %not.cmp111 to i64, !dbg !57
  %and.r113 = trunc i64 %not112 to i1, !dbg !57
  br label %and.merge107, !dbg !57

and.merge107:                                     ; preds = %and.rhs106, %and.merge97
  %and114 = phi i64 [ 0, %and.merge97 ], [ %not112, %and.rhs106 ], !dbg !57
  %and.l115 = trunc i64 %and114 to i1, !dbg !57
  br i1 %and.l115, label %and.rhs116, label %and.merge117, !dbg !57

and.rhs116:                                       ; preds = %and.merge107
  %self118 = load i64, ptr %self, align 8, !dbg !57
  %etag119 = call i64 @TokenKind.Gt(), !dbg !57
  %call120 = call i64 @Parser.check(i64 %self118, i64 %etag119), !dbg !57
  %not.cmp121 = icmp eq i64 %call120, 0, !dbg !57
  %not122 = zext i1 %not.cmp121 to i64, !dbg !57
  %and.r123 = trunc i64 %not122 to i1, !dbg !57
  br label %and.merge117, !dbg !57

and.merge117:                                     ; preds = %and.rhs116, %and.merge107
  %and124 = phi i64 [ 0, %and.merge107 ], [ %not122, %and.rhs116 ], !dbg !57
  %and.l125 = trunc i64 %and124 to i1, !dbg !57
  br i1 %and.l125, label %and.rhs126, label %and.merge127, !dbg !57

and.rhs126:                                       ; preds = %and.merge117
  %self128 = load i64, ptr %self, align 8, !dbg !57
  %etag129 = call i64 @TokenKind.RBracket(), !dbg !57
  %call130 = call i64 @Parser.check(i64 %self128, i64 %etag129), !dbg !57
  %not.cmp131 = icmp eq i64 %call130, 0, !dbg !57
  %not132 = zext i1 %not.cmp131 to i64, !dbg !57
  %and.r133 = trunc i64 %not132 to i1, !dbg !57
  br label %and.merge127, !dbg !57

and.merge127:                                     ; preds = %and.rhs126, %and.merge117
  %and134 = phi i64 [ 0, %and.merge117 ], [ %not132, %and.rhs126 ], !dbg !57
  %and.l135 = trunc i64 %and134 to i1, !dbg !57
  br i1 %and.l135, label %and.rhs136, label %and.merge137, !dbg !57

and.rhs136:                                       ; preds = %and.merge127
  %self138 = load i64, ptr %self, align 8, !dbg !57
  %etag139 = call i64 @TokenKind.RBrace(), !dbg !57
  %call140 = call i64 @Parser.check(i64 %self138, i64 %etag139), !dbg !57
  %not.cmp141 = icmp eq i64 %call140, 0, !dbg !57
  %not142 = zext i1 %not.cmp141 to i64, !dbg !57
  %and.r143 = trunc i64 %not142 to i1, !dbg !57
  br label %and.merge137, !dbg !57

and.merge137:                                     ; preds = %and.rhs136, %and.merge127
  %and144 = phi i64 [ 0, %and.merge127 ], [ %not142, %and.rhs136 ], !dbg !57
  %cond145 = trunc i64 %and144 to i1, !dbg !57
  br i1 %cond145, label %then146, label %else147, !dbg !57

then146:                                          ; preds = %and.merge137
  %self149 = load i64, ptr %self, align 8, !dbg !63
  %a.ptr150 = inttoptr i64 %self149 to ptr, !dbg !63
  %call151 = call ptr @Parser.parse_type(ptr %a.ptr150), !dbg !63
  %r.i64152 = ptrtoint ptr %call151 to i64, !dbg !63
  store i64 %r.i64152, ptr %ret, align 8, !dbg !63
  br label %merge148, !dbg !63

else147:                                          ; preds = %and.merge137
  br label %merge148, !dbg !63

merge148:                                         ; preds = %else147, %then146
  %ifval153 = phi i64 [ %r.i64152, %then146 ], [ 0, %else147 ], !dbg !63
  %struct154 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !64
  %field155 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct154, i32 0, i32 0, !dbg !64
  store i64 %call, ptr %field155, align 8, !dbg !64
  %params156 = load i64, ptr %params, align 8, !dbg !64
  %field157 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct154, i32 0, i32 1, !dbg !64
  store i64 %params156, ptr %field157, align 8, !dbg !64
  %ret158 = load ptr, ptr %ret, align 8, !dbg !64
  %v.i64 = ptrtoint ptr %ret158 to i64, !dbg !64
  %field159 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct154, i32 0, i32 2, !dbg !64
  store i64 %v.i64, ptr %field159, align 8, !dbg !64
  %struct.i64160 = ptrtoint ptr %struct154 to i64, !dbg !64
  %enum.ptr161 = call ptr @TypeExpr.Func(i64 %struct.i64160), !dbg !64
  %enum.i64162 = ptrtoint ptr %enum.ptr161 to i64, !dbg !64
  ret i64 %enum.i64162, !dbg !64
}

define i64 @Parser.parse_named_type(ptr %0) !dbg !65 {
entry:
  %self = alloca ptr, align 8, !dbg !64
  store ptr %0, ptr %self, align 8, !dbg !64
  %self1 = load i64, ptr %self, align 8, !dbg !73
  %call = call i64 @Parser.cur_pos(i64 %self1), !dbg !73
  %name_pos = alloca i64, align 8, !dbg !73
  store i64 %call, ptr %name_pos, align 8, !dbg !73
    #dbg_declare(ptr %name_pos, !67, !DIExpression(), !74)
  %self2 = load i64, ptr %self, align 8, !dbg !73
  %etag = call i64 @TokenKind.Ident(), !dbg !73
  %call3 = call i64 @Parser.check(i64 %self2, i64 %etag), !dbg !73
  %not.cmp = icmp eq i64 %call3, 0, !dbg !73
  %not = zext i1 %not.cmp to i64, !dbg !73
  %cond = trunc i64 %not to i1, !dbg !73
  br i1 %cond, label %then, label %else, !dbg !73

then:                                             ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !73
  %etag5 = call i64 @TokenKind.LBrace(), !dbg !73
  %call6 = call i64 @Parser.check(i64 %self4, i64 %etag5), !dbg !73
  %or.l = trunc i64 %call6 to i1, !dbg !73
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !73

else:                                             ; preds = %entry
  br label %merge, !dbg !75

merge:                                            ; preds = %else
  %self42 = load i64, ptr %self, align 8, !dbg !76
  %call43 = call i64 @Parser.cur(i64 %self42), !dbg !76
  %call44 = call i64 @Token.__field_get_lexeme(i64 %call43), !dbg !76
  %name = alloca i64, align 8, !dbg !76
  store i64 %call44, ptr %name, align 8, !dbg !76
    #dbg_declare(ptr %name, !68, !DIExpression(), !77)
  %call45 = call i64 @strlen(i64 %call44), !dbg !76
  %eq = icmp eq i64 %call45, 1, !dbg !76
  %eq.i64 = zext i1 %eq to i64, !dbg !76
  %and.l = trunc i64 %eq.i64 to i1, !dbg !76
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !76

or.rhs:                                           ; preds = %then
  %self7 = load i64, ptr %self, align 8, !dbg !73
  %etag8 = call i64 @TokenKind.Newline(), !dbg !73
  %call9 = call i64 @Parser.check(i64 %self7, i64 %etag8), !dbg !73
  br label %or.merge, !dbg !73

or.merge:                                         ; preds = %or.rhs, %then
  %or = phi i64 [ 1, %then ], [ %call9, %or.rhs ], !dbg !73
  %or.l10 = trunc i64 %or to i1, !dbg !73
  br i1 %or.l10, label %or.merge12, label %or.rhs11, !dbg !73

or.rhs11:                                         ; preds = %or.merge
  %self13 = load i64, ptr %self, align 8, !dbg !73
  %etag14 = call i64 @TokenKind.EOF(), !dbg !73
  %call15 = call i64 @Parser.check(i64 %self13, i64 %etag14), !dbg !73
  br label %or.merge12, !dbg !73

or.merge12:                                       ; preds = %or.rhs11, %or.merge
  %or16 = phi i64 [ 1, %or.merge ], [ %call15, %or.rhs11 ], !dbg !73
  %cond17 = trunc i64 %or16 to i1, !dbg !73
  br i1 %cond17, label %then18, label %else19, !dbg !73

then18:                                           ; preds = %or.merge12
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !78
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !78
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !78
  %field21 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !78
  store i64 %call, ptr %field21, align 8, !dbg !78
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !78
  %enum.ptr = call ptr @TypeExpr.Named(i64 %struct.i64), !dbg !78
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !78
  ret i64 %enum.i64, !dbg !78

else19:                                           ; preds = %or.merge12
  br label %merge20, !dbg !78

merge20:                                          ; preds = %else19
  %self22 = load i64, ptr %self, align 8, !dbg !78
  %self23 = load i64, ptr %self, align 8, !dbg !78
  %call24 = call i64 @Parser.cur_pos(i64 %self23), !dbg !78
  %call25 = call i64 @Parser.error(i64 %self22, i64 %call24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !78
  %self26 = load i64, ptr %self, align 8, !dbg !78
  %call27 = call i64 @Parser.at_end(i64 %self26), !dbg !78
  %not.cmp28 = icmp eq i64 %call27, 0, !dbg !78
  %not29 = zext i1 %not.cmp28 to i64, !dbg !78
  %cond30 = trunc i64 %not29 to i1, !dbg !78
  br i1 %cond30, label %then31, label %else32, !dbg !78

then31:                                           ; preds = %merge20
  %self34 = load i64, ptr %self, align 8, !dbg !78
  %call35 = call i64 @Parser.advance(i64 %self34), !dbg !78
  br label %merge33, !dbg !78

else32:                                           ; preds = %merge20
  br label %merge33, !dbg !78

merge33:                                          ; preds = %else32, %then31
  %ifval = phi i64 [ %call35, %then31 ], [ 0, %else32 ], !dbg !78
  %struct36 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !75
  %field37 = getelementptr inbounds nuw { i64, i64 }, ptr %struct36, i32 0, i32 0, !dbg !75
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field37, align 8, !dbg !75
  %field38 = getelementptr inbounds nuw { i64, i64 }, ptr %struct36, i32 0, i32 1, !dbg !75
  store i64 %call, ptr %field38, align 8, !dbg !75
  %struct.i6439 = ptrtoint ptr %struct36 to i64, !dbg !75
  %enum.ptr40 = call ptr @TypeExpr.Named(i64 %struct.i6439), !dbg !75
  %enum.i6441 = ptrtoint ptr %enum.ptr40 to i64, !dbg !75
  ret i64 %enum.i6441, !dbg !75

and.rhs:                                          ; preds = %merge
  %call46 = call i64 @byte_at(i64 %call44, i64 0), !dbg !76
  %eq47 = icmp eq i64 %call46, 95, !dbg !76
  %eq.i6448 = zext i1 %eq47 to i64, !dbg !76
  %and.r = trunc i64 %eq.i6448 to i1, !dbg !76
  br label %and.merge, !dbg !76

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %eq.i6448, %and.rhs ], !dbg !76
  %cond49 = trunc i64 %and to i1, !dbg !76
  br i1 %cond49, label %then50, label %else51, !dbg !76

then50:                                           ; preds = %and.merge
  %self53 = load i64, ptr %self, align 8, !dbg !76
  %call54 = call i64 @Parser.advance(i64 %self53), !dbg !76
  %etag55 = call ptr @TypeExpr.Infer(), !dbg !79
  %enum.i6456 = ptrtoint ptr %etag55 to i64, !dbg !79
  ret i64 %enum.i6456, !dbg !79

else51:                                           ; preds = %and.merge
  br label %merge52, !dbg !79

merge52:                                          ; preds = %else51
  %self57 = load i64, ptr %self, align 8, !dbg !80
  %call58 = call i64 @Parser.advance_lexeme(i64 %self57), !dbg !80
  %type_name = alloca i64, align 8, !dbg !80
  store i64 %call58, ptr %type_name, align 8, !dbg !80
    #dbg_declare(ptr %type_name, !69, !DIExpression(), !81)
  %self59 = load i64, ptr %self, align 8, !dbg !80
  %etag60 = call i64 @TokenKind.Lt(), !dbg !80
  %call61 = call i64 @Parser.check(i64 %self59, i64 %etag60), !dbg !80
  %cond62 = trunc i64 %call61 to i1, !dbg !80
  br i1 %cond62, label %then63, label %else64, !dbg !80

then63:                                           ; preds = %merge52
  %self66 = load i64, ptr %self, align 8, !dbg !80
  %call67 = call i64 @Parser.advance(i64 %self66), !dbg !80
  %args = alloca i64, align 8, !dbg !82
  %call68 = call i64 @List.new(), !dbg !82
  store i64 %call68, ptr %args, align 8, !dbg !82
    #dbg_declare(ptr %args, !70, !DIExpression(), !83)
  %arg_steps = alloca i64, align 8, !dbg !84
  store i64 0, ptr %arg_steps, align 8, !dbg !84
    #dbg_declare(ptr %arg_steps, !71, !DIExpression(), !85)
  br label %while.cond, !dbg !86

else64:                                           ; preds = %merge52
  br label %merge65, !dbg !87

merge65:                                          ; preds = %else64
  %struct164 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !88
  %field165 = getelementptr inbounds nuw { i64, i64 }, ptr %struct164, i32 0, i32 0, !dbg !88
  store i64 %call58, ptr %field165, align 8, !dbg !88
  %field166 = getelementptr inbounds nuw { i64, i64 }, ptr %struct164, i32 0, i32 1, !dbg !88
  store i64 %call, ptr %field166, align 8, !dbg !88
  %struct.i64167 = ptrtoint ptr %struct164 to i64, !dbg !88
  %enum.ptr168 = call ptr @TypeExpr.Named(i64 %struct.i64167), !dbg !88
  %enum.i64169 = ptrtoint ptr %enum.ptr168 to i64, !dbg !88
  ret i64 %enum.i64169, !dbg !88

while.cond:                                       ; preds = %merge126, %then63
  %self69 = load i64, ptr %self, align 8, !dbg !86
  %etag70 = call i64 @TokenKind.Gt(), !dbg !86
  %call71 = call i64 @Parser.check(i64 %self69, i64 %etag70), !dbg !86
  %not.cmp72 = icmp eq i64 %call71, 0, !dbg !86
  %not73 = zext i1 %not.cmp72 to i64, !dbg !86
  %and.l74 = trunc i64 %not73 to i1, !dbg !86
  br i1 %and.l74, label %and.rhs75, label %and.merge76, !dbg !86

while.body:                                       ; preds = %and.merge76
  %arg_steps84 = load i64, ptr %arg_steps, align 8, !dbg !86
  %ge = icmp sge i64 %arg_steps84, 512, !dbg !86
  %ge.i64 = zext i1 %ge to i64, !dbg !86
  %cond85 = trunc i64 %ge.i64 to i1, !dbg !86
  br i1 %cond85, label %then86, label %else87, !dbg !86

while.end:                                        ; preds = %then107, %then86, %and.merge76
  %self153 = load i64, ptr %self, align 8, !dbg !89
  %etag154 = call i64 @TokenKind.Gt(), !dbg !89
  %call155 = call i64 @Parser.expect(i64 %self153, i64 %etag154), !dbg !89
  %struct156 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !87
  %field157 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct156, i32 0, i32 0, !dbg !87
  store i64 %call58, ptr %field157, align 8, !dbg !87
  %field158 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct156, i32 0, i32 1, !dbg !87
  store i64 %call, ptr %field158, align 8, !dbg !87
  %args159 = load i64, ptr %args, align 8, !dbg !87
  %field160 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct156, i32 0, i32 2, !dbg !87
  store i64 %args159, ptr %field160, align 8, !dbg !87
  %struct.i64161 = ptrtoint ptr %struct156 to i64, !dbg !87
  %enum.ptr162 = call ptr @TypeExpr.Generic(i64 %struct.i64161), !dbg !87
  %enum.i64163 = ptrtoint ptr %enum.ptr162 to i64, !dbg !87
  ret i64 %enum.i64163, !dbg !87

and.rhs75:                                        ; preds = %while.cond
  %self77 = load i64, ptr %self, align 8, !dbg !86
  %call78 = call i64 @Parser.at_end(i64 %self77), !dbg !86
  %not.cmp79 = icmp eq i64 %call78, 0, !dbg !86
  %not80 = zext i1 %not.cmp79 to i64, !dbg !86
  %and.r81 = trunc i64 %not80 to i1, !dbg !86
  br label %and.merge76, !dbg !86

and.merge76:                                      ; preds = %and.rhs75, %while.cond
  %and82 = phi i64 [ 0, %while.cond ], [ %not80, %and.rhs75 ], !dbg !86
  %cond83 = trunc i64 %and82 to i1, !dbg !86
  br i1 %cond83, label %while.body, label %while.end, !dbg !86

then86:                                           ; preds = %while.body
  %self89 = load i64, ptr %self, align 8, !dbg !86
  %self90 = load i64, ptr %self, align 8, !dbg !86
  %call91 = call i64 @Parser.cur_pos(i64 %self90), !dbg !86
  %call92 = call i64 @Parser.error(i64 %self89, i64 %call91, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !86
  br label %while.end, !dbg !90

else87:                                           ; preds = %while.body
  br label %merge88, !dbg !90

merge88:                                          ; preds = %else87, %post.break
  %ifval93 = phi i64 [ 0, %post.break ], [ 0, %else87 ], !dbg !90
  %args94 = load i64, ptr %args, align 8, !dbg !90
  %call95 = call i64 @List.len(i64 %args94), !dbg !90
  %gt = icmp sgt i64 %call95, 0, !dbg !90
  %gt.i64 = zext i1 %gt to i64, !dbg !90
  %cond96 = trunc i64 %gt.i64 to i1, !dbg !90
  br i1 %cond96, label %then97, label %else98, !dbg !90

post.break:                                       ; No predecessors!
  br label %merge88, !dbg !90

then97:                                           ; preds = %merge88
  %self100 = load i64, ptr %self, align 8, !dbg !90
  %etag101 = call i64 @TokenKind.Comma(), !dbg !90
  %call102 = call i64 @Parser.expect(i64 %self100, i64 %etag101), !dbg !90
  %self103 = load i64, ptr %self, align 8, !dbg !90
  %etag104 = call i64 @TokenKind.Gt(), !dbg !90
  %call105 = call i64 @Parser.check(i64 %self103, i64 %etag104), !dbg !90
  %cond106 = trunc i64 %call105 to i1, !dbg !90
  br i1 %cond106, label %then107, label %else108, !dbg !90

else98:                                           ; preds = %merge88
  br label %merge99, !dbg !91

merge99:                                          ; preds = %else98, %merge109
  %ifval112 = phi i64 [ %ifval111, %merge109 ], [ 0, %else98 ], !dbg !91
  %self113 = load i64, ptr %self, align 8, !dbg !92
  %xm.ptr = inttoptr i64 %self113 to ptr, !dbg !92
  %fget = call i64 @Parser.__field_get_pos(ptr %xm.ptr), !dbg !92
  %before = alloca i64, align 8, !dbg !92
  store i64 %fget, ptr %before, align 8, !dbg !92
    #dbg_declare(ptr %before, !72, !DIExpression(), !93)
  %args114 = load i64, ptr %args, align 8, !dbg !92
  %self115 = load i64, ptr %self, align 8, !dbg !92
  %a.ptr = inttoptr i64 %self115 to ptr, !dbg !92
  %call116 = call ptr @Parser.parse_type(ptr %a.ptr), !dbg !92
  %r.i64 = ptrtoint ptr %call116 to i64, !dbg !92
  %call117 = call i64 @List.push(i64 %args114, i64 %r.i64), !dbg !92
  %self118 = load i64, ptr %self, align 8, !dbg !92
  %xm.ptr119 = inttoptr i64 %self118 to ptr, !dbg !92
  %fget120 = call i64 @Parser.__field_get_pos(ptr %xm.ptr119), !dbg !92
  %eq121 = icmp eq i64 %fget120, %fget, !dbg !92
  %eq.i64122 = zext i1 %eq121 to i64, !dbg !92
  %cond123 = trunc i64 %eq.i64122 to i1, !dbg !92
  br i1 %cond123, label %then124, label %else125, !dbg !92

then107:                                          ; preds = %then97
  br label %while.end, !dbg !91

else108:                                          ; preds = %then97
  br label %merge109, !dbg !91

merge109:                                         ; preds = %else108, %post.break110
  %ifval111 = phi i64 [ 0, %post.break110 ], [ 0, %else108 ], !dbg !91
  br label %merge99, !dbg !91

post.break110:                                    ; No predecessors!
  br label %merge109, !dbg !91

then124:                                          ; preds = %merge99
  %self127 = load i64, ptr %self, align 8, !dbg !92
  %self128 = load i64, ptr %self, align 8, !dbg !92
  %call129 = call i64 @Parser.cur_pos(i64 %self128), !dbg !92
  %call130 = call i64 @Parser.error(i64 %self127, i64 %call129, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !92
  %self131 = load i64, ptr %self, align 8, !dbg !92
  %call132 = call i64 @Parser.at_end(i64 %self131), !dbg !92
  %not.cmp133 = icmp eq i64 %call132, 0, !dbg !92
  %not134 = zext i1 %not.cmp133 to i64, !dbg !92
  %and.l135 = trunc i64 %not134 to i1, !dbg !92
  br i1 %and.l135, label %and.rhs136, label %and.merge137, !dbg !92

else125:                                          ; preds = %merge99
  br label %merge126, !dbg !92

merge126:                                         ; preds = %else125, %merge148
  %ifval152 = phi i64 [ %ifval151, %merge148 ], [ 0, %else125 ], !dbg !92
  %cur = load i64, ptr %arg_steps, align 8, !dbg !89
  %addaug = add i64 %cur, 1, !dbg !89
  store i64 %addaug, ptr %arg_steps, align 8, !dbg !89
  br label %while.cond, !dbg !89

and.rhs136:                                       ; preds = %then124
  %self138 = load i64, ptr %self, align 8, !dbg !92
  %etag139 = call i64 @TokenKind.Gt(), !dbg !92
  %call140 = call i64 @Parser.check(i64 %self138, i64 %etag139), !dbg !92
  %not.cmp141 = icmp eq i64 %call140, 0, !dbg !92
  %not142 = zext i1 %not.cmp141 to i64, !dbg !92
  %and.r143 = trunc i64 %not142 to i1, !dbg !92
  br label %and.merge137, !dbg !92

and.merge137:                                     ; preds = %and.rhs136, %then124
  %and144 = phi i64 [ 0, %then124 ], [ %not142, %and.rhs136 ], !dbg !92
  %cond145 = trunc i64 %and144 to i1, !dbg !92
  br i1 %cond145, label %then146, label %else147, !dbg !92

then146:                                          ; preds = %and.merge137
  %self149 = load i64, ptr %self, align 8, !dbg !92
  %call150 = call i64 @Parser.advance(i64 %self149), !dbg !92
  br label %merge148, !dbg !92

else147:                                          ; preds = %and.merge137
  br label %merge148, !dbg !92

merge148:                                         ; preds = %else147, %then146
  %ifval151 = phi i64 [ %call150, %then146 ], [ 0, %else147 ], !dbg !92
  br label %merge126, !dbg !92
}

declare i64 @Parser.advance_pos(i64)

declare i64 @TokenKind.KwMut()

declare i64 @Parser.advance(i64)

declare i64 @Parser.expect(i64, i64)

declare i64 @TokenKind.RBracket()

declare i64 @TypeExpr.Slice(i64)

declare noalias ptr @malloc(i32)

declare i64 @TypeExpr.Ref(i64)

declare i64 @Parser.parse_expr(i64)

declare i64 @TypeExpr.Array(i64)

declare i64 @Parser.expect_pos(i64, i64)

declare i64 @TokenKind.LParen()

declare i64 @List.new()

declare i64 @TokenKind.RParen()

declare i64 @Parser.at_end(i64)

declare i64 @Parser.error(i64, i64, i64)

declare i64 @Parser.cur_pos(i64)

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
!8 = !DILocation(line: 22, column: 9, scope: !2)
!9 = distinct !DISubprogram(name: "Parser.parse_ref_type", linkageName: "Parser.parse_ref_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !10)
!10 = !{!11, !13, !14, !15, !16}
!11 = !DILocalVariable(name: "ref_pos", scope: !9, file: !1, line: 26, type: !12)
!12 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!13 = !DILocalVariable(name: "mutable", scope: !9, file: !1, line: 27, type: !12)
!14 = !DILocalVariable(name: "bracket_pos", scope: !9, file: !1, line: 33, type: !12)
!15 = !DILocalVariable(name: "elem", scope: !9, file: !1, line: 34, type: !12)
!16 = !DILocalVariable(name: "elem", scope: !9, file: !1, line: 38, type: !12)
!17 = !DILocation(line: 26, column: 9, scope: !9)
!18 = !DILocation(line: 26, scope: !9)
!19 = !DILocation(line: 27, column: 9, scope: !9)
!20 = !DILocation(line: 27, scope: !9)
!21 = !DILocation(line: 29, column: 21, scope: !9)
!22 = !DILocation(line: 33, column: 13, scope: !9)
!23 = !DILocation(line: 33, scope: !9)
!24 = !DILocation(line: 34, column: 13, scope: !9)
!25 = !DILocation(line: 34, scope: !9)
!26 = !DILocation(line: 36, column: 13, scope: !9)
!27 = !DILocation(line: 38, column: 9, scope: !9)
!28 = !DILocation(line: 38, scope: !9)
!29 = !DILocation(line: 39, column: 9, scope: !9)
!30 = distinct !DISubprogram(name: "Parser.parse_array_or_slice_type", linkageName: "Parser.parse_array_or_slice_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !31)
!31 = !{!32, !33, !34}
!32 = !DILocalVariable(name: "bracket_pos", scope: !30, file: !1, line: 43, type: !12)
!33 = !DILocalVariable(name: "size", scope: !30, file: !1, line: 44, type: !12)
!34 = !DILocalVariable(name: "elem", scope: !30, file: !1, line: 46, type: !12)
!35 = !DILocation(line: 43, column: 9, scope: !30)
!36 = !DILocation(line: 43, scope: !30)
!37 = !DILocation(line: 44, column: 9, scope: !30)
!38 = !DILocation(line: 44, scope: !30)
!39 = !DILocation(line: 46, column: 9, scope: !30)
!40 = !DILocation(line: 46, scope: !30)
!41 = !DILocation(line: 47, column: 9, scope: !30)
!42 = distinct !DISubprogram(name: "Parser.parse_func_type", linkageName: "Parser.parse_func_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !43)
!43 = !{!44, !45, !46, !47, !48}
!44 = !DILocalVariable(name: "fn_pos", scope: !42, file: !1, line: 51, type: !12)
!45 = !DILocalVariable(name: "params", scope: !42, file: !1, line: 53, type: !12)
!46 = !DILocalVariable(name: "param_steps", scope: !42, file: !1, line: 54, type: !12)
!47 = !DILocalVariable(name: "before", scope: !42, file: !1, line: 66, type: !12)
!48 = !DILocalVariable(name: "ret", scope: !42, file: !1, line: 77, type: !12)
!49 = !DILocation(line: 51, column: 9, scope: !42)
!50 = !DILocation(line: 51, scope: !42)
!51 = !DILocation(line: 53, column: 9, scope: !42)
!52 = !DILocation(line: 53, scope: !42)
!53 = !DILocation(line: 54, column: 9, scope: !42)
!54 = !DILocation(line: 54, scope: !42)
!55 = !DILocation(line: 55, column: 9, scope: !42)
!56 = !DILocation(line: 74, column: 25, scope: !42)
!57 = !DILocation(line: 77, column: 9, scope: !42)
!58 = !DILocation(line: 77, scope: !42)
!59 = !DILocation(line: 58, column: 17, scope: !42)
!60 = !DILocation(line: 63, column: 21, scope: !42)
!61 = !DILocation(line: 66, column: 13, scope: !42)
!62 = !DILocation(line: 66, scope: !42)
!63 = !DILocation(line: 79, column: 17, scope: !42)
!64 = !DILocation(line: 81, column: 9, scope: !42)
!65 = distinct !DISubprogram(name: "Parser.parse_named_type", linkageName: "Parser.parse_named_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !66)
!66 = !{!67, !68, !69, !70, !71, !72}
!67 = !DILocalVariable(name: "name_pos", scope: !65, file: !1, line: 85, type: !12)
!68 = !DILocalVariable(name: "name", scope: !65, file: !1, line: 97, type: !12)
!69 = !DILocalVariable(name: "type_name", scope: !65, file: !1, line: 104, type: !12)
!70 = !DILocalVariable(name: "args", scope: !65, file: !1, line: 107, type: !12)
!71 = !DILocalVariable(name: "arg_steps", scope: !65, file: !1, line: 108, type: !12)
!72 = !DILocalVariable(name: "before", scope: !65, file: !1, line: 120, type: !12)
!73 = !DILocation(line: 85, column: 9, scope: !65)
!74 = !DILocation(line: 85, scope: !65)
!75 = !DILocation(line: 94, column: 13, scope: !65)
!76 = !DILocation(line: 97, column: 9, scope: !65)
!77 = !DILocation(line: 97, scope: !65)
!78 = !DILocation(line: 88, column: 17, scope: !65)
!79 = !DILocation(line: 101, column: 13, scope: !65)
!80 = !DILocation(line: 104, column: 9, scope: !65)
!81 = !DILocation(line: 104, scope: !65)
!82 = !DILocation(line: 107, column: 13, scope: !65)
!83 = !DILocation(line: 107, scope: !65)
!84 = !DILocation(line: 108, column: 13, scope: !65)
!85 = !DILocation(line: 108, scope: !65)
!86 = !DILocation(line: 109, column: 13, scope: !65)
!87 = !DILocation(line: 131, column: 13, scope: !65)
!88 = !DILocation(line: 133, column: 9, scope: !65)
!89 = !DILocation(line: 128, column: 27, scope: !65)
!90 = !DILocation(line: 112, column: 21, scope: !65)
!91 = !DILocation(line: 117, column: 25, scope: !65)
!92 = !DILocation(line: 120, column: 17, scope: !65)
!93 = !DILocation(line: 120, scope: !65)
