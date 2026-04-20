; ModuleID = 'bootstrap/stage2/src/parser/expr.vl'
source_filename = "bootstrap/stage2/src/parser/expr.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"postfix parser exceeded step budget\00" }>
@.vstr.1 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"call argument parser exceeded step budget\00" }>
@.vstr.2 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"undefined\00" }>
@.vstr.3 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"self\00" }>
@.vstr.4 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"expected expression, got \00" }>
@.vstr.5 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"token_name(self.cur_kind())}\00" }>
@.vstr.6 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.7 = internal constant <{ i64, [53 x i8] }> <{ i64 52, [53 x i8] c"expression type argument parser exceeded step budget\00" }>
@.vstr.8 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"struct literal parser exceeded step budget\00" }>
@.vstr.9 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"array literal parser exceeded step budget\00" }>
@.vstr.10 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"match parser exceeded step budget\00" }>
@.vstr.11 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.12 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"match arm parser made no progress\00" }>
@.vstr.13 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"closure parser exceeded step budget\00" }>
@.vstr.14 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.15 = internal constant <{ i64, [49 x i8] }> <{ i64 48, [49 x i8] c"expected \22reason\22 string literal after 'unsafe('\00" }>
@.vstr.16 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"expected '\00" }>
@.vstr.17 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"' after unsafe(\22reason\22)\00" }>

declare i64 @__list_token_kind_at(ptr, i64)

declare i64 @__token_list_len(ptr)

declare i64 @strlen(ptr)

declare i64 @byte_at(ptr, i64)

define ptr @Parser.parse_expr(ptr %0) !dbg !2 {
entry:
  %self = alloca ptr, align 8
  store ptr %0, ptr %self, align 8
  %self1 = load i64, ptr %self, align 8, !dbg !5
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !5
  %call = call i64 @Parser.parse_or_expr(ptr %a.ptr), !dbg !5
  %ret.ptr = inttoptr i64 %call to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

define i64 @Parser.parse_or_expr(ptr %0) !dbg !6 {
entry:
  %self = alloca ptr, align 8, !dbg !12
  store ptr %0, ptr %self, align 8, !dbg !12
  %left = alloca ptr, align 8, !dbg !14
  %self1 = load i64, ptr %self, align 8, !dbg !14
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !14
  %call = call i64 @Parser.parse_and_expr(ptr %a.ptr), !dbg !14
  store i64 %call, ptr %left, align 8, !dbg !14
    #dbg_declare(ptr %left, !8, !DIExpression(), !15)
  br label %while.cond, !dbg !16

while.cond:                                       ; preds = %while.body, %entry
  %self2 = load i64, ptr %self, align 8, !dbg !16
  %etag = call i64 @TokenKind.KwOr(), !dbg !16
  %call3 = call i64 @Parser.check(i64 %self2, i64 %etag), !dbg !16
  %cond = trunc i64 %call3 to i1, !dbg !16
  br i1 %cond, label %while.body, label %while.end, !dbg !16

while.body:                                       ; preds = %while.cond
  %self4 = load i64, ptr %self, align 8, !dbg !17
  %call5 = call i64 @Parser.advance_pos(i64 %self4), !dbg !17
  %op_pos = alloca i64, align 8, !dbg !17
  store i64 %call5, ptr %op_pos, align 8, !dbg !17
    #dbg_declare(ptr %op_pos, !10, !DIExpression(), !18)
  %self6 = load i64, ptr %self, align 8, !dbg !19
  %a.ptr7 = inttoptr i64 %self6 to ptr, !dbg !19
  %call8 = call i64 @Parser.parse_and_expr(ptr %a.ptr7), !dbg !19
  %right = alloca i64, align 8, !dbg !19
  store i64 %call8, ptr %right, align 8, !dbg !19
    #dbg_declare(ptr %right, !11, !DIExpression(), !20)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !21
  %left9 = load ptr, ptr %left, align 8, !dbg !21
  %v.i64 = ptrtoint ptr %left9 to i64, !dbg !21
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !21
  store i64 %v.i64, ptr %field, align 8, !dbg !21
  %etag10 = call i64 @TokenKind.KwOr(), !dbg !21
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !21
  store i64 %etag10, ptr %field11, align 8, !dbg !21
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !21
  store i64 %call5, ptr %field12, align 8, !dbg !21
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !21
  store i64 %call8, ptr %field13, align 8, !dbg !21
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !21
  %enum.ptr = call ptr @Expr.Binary(i64 %struct.i64), !dbg !21
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !21
  store i64 %enum.i64, ptr %left, align 8, !dbg !21
  br label %while.cond, !dbg !21

while.end:                                        ; preds = %while.cond
  %left14 = load ptr, ptr %left, align 8, !dbg !22
  %v.i6415 = ptrtoint ptr %left14 to i64, !dbg !22
  ret i64 %v.i6415, !dbg !22
}

define ptr @Parser.parse_interpolation_expr(ptr %0) !dbg !13 {
entry:
  %self = alloca ptr, align 8, !dbg !5
  store ptr %0, ptr %self, align 8, !dbg !5
  %self1 = load i64, ptr %self, align 8, !dbg !5
  %call = call i64 @Parser.skip_newlines(i64 %self1), !dbg !5
  %self2 = load i64, ptr %self, align 8, !dbg !12
  %a.ptr = inttoptr i64 %self2 to ptr, !dbg !12
  %call3 = call ptr @Parser.parse_expr(ptr %a.ptr), !dbg !12
  %r.nat = ptrtoint ptr %call3 to i64, !dbg !12
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !12
  ret ptr %ret.ptr, !dbg !12
}

declare i64 @Parser.skip_newlines(i64)

define i64 @Parser.parse_and_expr(ptr %0) !dbg !23 {
entry:
  %self = alloca ptr, align 8, !dbg !22
  store ptr %0, ptr %self, align 8, !dbg !22
  %left = alloca ptr, align 8, !dbg !28
  %self1 = load i64, ptr %self, align 8, !dbg !28
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !28
  %call = call i64 @Parser.parse_comparison(ptr %a.ptr), !dbg !28
  store i64 %call, ptr %left, align 8, !dbg !28
    #dbg_declare(ptr %left, !25, !DIExpression(), !29)
  br label %while.cond, !dbg !30

while.cond:                                       ; preds = %while.body, %entry
  %self2 = load i64, ptr %self, align 8, !dbg !30
  %etag = call i64 @TokenKind.KwAnd(), !dbg !30
  %call3 = call i64 @Parser.check(i64 %self2, i64 %etag), !dbg !30
  %cond = trunc i64 %call3 to i1, !dbg !30
  br i1 %cond, label %while.body, label %while.end, !dbg !30

while.body:                                       ; preds = %while.cond
  %self4 = load i64, ptr %self, align 8, !dbg !31
  %call5 = call i64 @Parser.advance_pos(i64 %self4), !dbg !31
  %op_pos = alloca i64, align 8, !dbg !31
  store i64 %call5, ptr %op_pos, align 8, !dbg !31
    #dbg_declare(ptr %op_pos, !26, !DIExpression(), !32)
  %self6 = load i64, ptr %self, align 8, !dbg !33
  %a.ptr7 = inttoptr i64 %self6 to ptr, !dbg !33
  %call8 = call i64 @Parser.parse_comparison(ptr %a.ptr7), !dbg !33
  %right = alloca i64, align 8, !dbg !33
  store i64 %call8, ptr %right, align 8, !dbg !33
    #dbg_declare(ptr %right, !27, !DIExpression(), !34)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !35
  %left9 = load ptr, ptr %left, align 8, !dbg !35
  %v.i64 = ptrtoint ptr %left9 to i64, !dbg !35
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !35
  store i64 %v.i64, ptr %field, align 8, !dbg !35
  %etag10 = call i64 @TokenKind.KwAnd(), !dbg !35
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !35
  store i64 %etag10, ptr %field11, align 8, !dbg !35
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !35
  store i64 %call5, ptr %field12, align 8, !dbg !35
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !35
  store i64 %call8, ptr %field13, align 8, !dbg !35
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !35
  %enum.ptr = call ptr @Expr.Binary(i64 %struct.i64), !dbg !35
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !35
  store i64 %enum.i64, ptr %left, align 8, !dbg !35
  br label %while.cond, !dbg !35

while.end:                                        ; preds = %while.cond
  %left14 = load ptr, ptr %left, align 8, !dbg !36
  %v.i6415 = ptrtoint ptr %left14 to i64, !dbg !36
  ret i64 %v.i6415, !dbg !36
}

declare i64 @Parser.check(i64, i64)

declare i64 @TokenKind.KwOr()

declare i64 @Parser.advance_pos(i64)

declare i64 @Expr.Binary(i64)

declare noalias ptr @malloc(i32)

define i64 @Parser.parse_comparison(ptr %0) !dbg !37 {
entry:
  %self = alloca ptr, align 8, !dbg !36
  store ptr %0, ptr %self, align 8, !dbg !36
  %self1 = load i64, ptr %self, align 8, !dbg !43
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !43
  %call = call i64 @Parser.parse_bit_or(ptr %a.ptr), !dbg !43
  %left = alloca i64, align 8, !dbg !43
  store i64 %call, ptr %left, align 8, !dbg !43
    #dbg_declare(ptr %left, !39, !DIExpression(), !44)
  %self2 = load i64, ptr %self, align 8, !dbg !43
  %etag = call i64 @TokenKind.Eq(), !dbg !43
  %call3 = call i64 @Parser.check(i64 %self2, i64 %etag), !dbg !43
  %or.l = trunc i64 %call3 to i1, !dbg !43
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !43

or.rhs:                                           ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !43
  %etag5 = call i64 @TokenKind.NotEq(), !dbg !43
  %call6 = call i64 @Parser.check(i64 %self4, i64 %etag5), !dbg !43
  br label %or.merge, !dbg !43

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %call6, %or.rhs ], !dbg !43
  %or.l7 = trunc i64 %or to i1, !dbg !43
  br i1 %or.l7, label %or.merge9, label %or.rhs8, !dbg !43

or.rhs8:                                          ; preds = %or.merge
  %self10 = load i64, ptr %self, align 8, !dbg !43
  %etag11 = call i64 @TokenKind.Lt(), !dbg !43
  %call12 = call i64 @Parser.check(i64 %self10, i64 %etag11), !dbg !43
  br label %or.merge9, !dbg !43

or.merge9:                                        ; preds = %or.rhs8, %or.merge
  %or13 = phi i64 [ 1, %or.merge ], [ %call12, %or.rhs8 ], !dbg !43
  %or.l14 = trunc i64 %or13 to i1, !dbg !43
  br i1 %or.l14, label %or.merge16, label %or.rhs15, !dbg !43

or.rhs15:                                         ; preds = %or.merge9
  %self17 = load i64, ptr %self, align 8, !dbg !43
  %etag18 = call i64 @TokenKind.Gt(), !dbg !43
  %call19 = call i64 @Parser.check(i64 %self17, i64 %etag18), !dbg !43
  br label %or.merge16, !dbg !43

or.merge16:                                       ; preds = %or.rhs15, %or.merge9
  %or20 = phi i64 [ 1, %or.merge9 ], [ %call19, %or.rhs15 ], !dbg !43
  %or.l21 = trunc i64 %or20 to i1, !dbg !43
  br i1 %or.l21, label %or.merge23, label %or.rhs22, !dbg !43

or.rhs22:                                         ; preds = %or.merge16
  %self24 = load i64, ptr %self, align 8, !dbg !43
  %etag25 = call i64 @TokenKind.LtEq(), !dbg !43
  %call26 = call i64 @Parser.check(i64 %self24, i64 %etag25), !dbg !43
  br label %or.merge23, !dbg !43

or.merge23:                                       ; preds = %or.rhs22, %or.merge16
  %or27 = phi i64 [ 1, %or.merge16 ], [ %call26, %or.rhs22 ], !dbg !43
  %or.l28 = trunc i64 %or27 to i1, !dbg !43
  br i1 %or.l28, label %or.merge30, label %or.rhs29, !dbg !43

or.rhs29:                                         ; preds = %or.merge23
  %self31 = load i64, ptr %self, align 8, !dbg !43
  %etag32 = call i64 @TokenKind.GtEq(), !dbg !43
  %call33 = call i64 @Parser.check(i64 %self31, i64 %etag32), !dbg !43
  br label %or.merge30, !dbg !43

or.merge30:                                       ; preds = %or.rhs29, %or.merge23
  %or34 = phi i64 [ 1, %or.merge23 ], [ %call33, %or.rhs29 ], !dbg !43
  %cond = trunc i64 %or34 to i1, !dbg !43
  br i1 %cond, label %then, label %else, !dbg !43

then:                                             ; preds = %or.merge30
  %self35 = load i64, ptr %self, align 8, !dbg !45
  %call36 = call i64 @Parser.cur_kind(i64 %self35), !dbg !45
  %op = alloca i64, align 8, !dbg !45
  store i64 %call36, ptr %op, align 8, !dbg !45
    #dbg_declare(ptr %op, !40, !DIExpression(), !46)
  %self37 = load i64, ptr %self, align 8, !dbg !47
  %call38 = call i64 @Parser.advance_pos(i64 %self37), !dbg !47
  %op_pos = alloca i64, align 8, !dbg !47
  store i64 %call38, ptr %op_pos, align 8, !dbg !47
    #dbg_declare(ptr %op_pos, !41, !DIExpression(), !48)
  %self39 = load i64, ptr %self, align 8, !dbg !49
  %a.ptr40 = inttoptr i64 %self39 to ptr, !dbg !49
  %call41 = call i64 @Parser.parse_bit_or(ptr %a.ptr40), !dbg !49
  %right = alloca i64, align 8, !dbg !49
  store i64 %call41, ptr %right, align 8, !dbg !49
    #dbg_declare(ptr %right, !42, !DIExpression(), !50)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !51
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !51
  store i64 %call, ptr %field, align 8, !dbg !51
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !51
  store i64 %call36, ptr %field42, align 8, !dbg !51
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !51
  store i64 %call38, ptr %field43, align 8, !dbg !51
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !51
  store i64 %call41, ptr %field44, align 8, !dbg !51
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !51
  %enum.ptr = call ptr @Expr.Binary(i64 %struct.i64), !dbg !51
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !51
  ret i64 %enum.i64, !dbg !51

else:                                             ; preds = %or.merge30
  br label %merge, !dbg !51

merge:                                            ; preds = %else
  ret i64 %call, !dbg !52
}

declare i64 @TokenKind.KwAnd()

define i64 @Parser.parse_bit_or(ptr %0) !dbg !53 {
entry:
  %self = alloca ptr, align 8, !dbg !52
  store ptr %0, ptr %self, align 8, !dbg !52
  %left = alloca ptr, align 8, !dbg !58
  %self1 = load i64, ptr %self, align 8, !dbg !58
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !58
  %call = call i64 @Parser.parse_bit_xor(ptr %a.ptr), !dbg !58
  store i64 %call, ptr %left, align 8, !dbg !58
    #dbg_declare(ptr %left, !55, !DIExpression(), !59)
  br label %while.cond, !dbg !60

while.cond:                                       ; preds = %while.body, %entry
  %self2 = load i64, ptr %self, align 8, !dbg !60
  %etag = call i64 @TokenKind.Pipe(), !dbg !60
  %call3 = call i64 @Parser.check(i64 %self2, i64 %etag), !dbg !60
  %cond = trunc i64 %call3 to i1, !dbg !60
  br i1 %cond, label %while.body, label %while.end, !dbg !60

while.body:                                       ; preds = %while.cond
  %self4 = load i64, ptr %self, align 8, !dbg !61
  %call5 = call i64 @Parser.advance_pos(i64 %self4), !dbg !61
  %op_pos = alloca i64, align 8, !dbg !61
  store i64 %call5, ptr %op_pos, align 8, !dbg !61
    #dbg_declare(ptr %op_pos, !56, !DIExpression(), !62)
  %self6 = load i64, ptr %self, align 8, !dbg !63
  %a.ptr7 = inttoptr i64 %self6 to ptr, !dbg !63
  %call8 = call i64 @Parser.parse_bit_xor(ptr %a.ptr7), !dbg !63
  %right = alloca i64, align 8, !dbg !63
  store i64 %call8, ptr %right, align 8, !dbg !63
    #dbg_declare(ptr %right, !57, !DIExpression(), !64)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !65
  %left9 = load ptr, ptr %left, align 8, !dbg !65
  %v.i64 = ptrtoint ptr %left9 to i64, !dbg !65
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !65
  store i64 %v.i64, ptr %field, align 8, !dbg !65
  %etag10 = call i64 @TokenKind.Pipe(), !dbg !65
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !65
  store i64 %etag10, ptr %field11, align 8, !dbg !65
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !65
  store i64 %call5, ptr %field12, align 8, !dbg !65
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !65
  store i64 %call8, ptr %field13, align 8, !dbg !65
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !65
  %enum.ptr = call ptr @Expr.Binary(i64 %struct.i64), !dbg !65
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !65
  store i64 %enum.i64, ptr %left, align 8, !dbg !65
  br label %while.cond, !dbg !65

while.end:                                        ; preds = %while.cond
  %left14 = load ptr, ptr %left, align 8, !dbg !66
  %v.i6415 = ptrtoint ptr %left14 to i64, !dbg !66
  ret i64 %v.i6415, !dbg !66
}

declare i64 @TokenKind.Eq()

declare i64 @TokenKind.NotEq()

declare i64 @TokenKind.Lt()

declare i64 @TokenKind.Gt()

declare i64 @TokenKind.LtEq()

declare i64 @TokenKind.GtEq()

declare i64 @Parser.cur_kind(i64)

define i64 @Parser.parse_bit_xor(ptr %0) !dbg !67 {
entry:
  %self = alloca ptr, align 8, !dbg !66
  store ptr %0, ptr %self, align 8, !dbg !66
  %left = alloca ptr, align 8, !dbg !72
  %self1 = load i64, ptr %self, align 8, !dbg !72
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !72
  %call = call i64 @Parser.parse_bit_and(ptr %a.ptr), !dbg !72
  store i64 %call, ptr %left, align 8, !dbg !72
    #dbg_declare(ptr %left, !69, !DIExpression(), !73)
  br label %while.cond, !dbg !74

while.cond:                                       ; preds = %while.body, %entry
  %self2 = load i64, ptr %self, align 8, !dbg !74
  %etag = call i64 @TokenKind.Caret(), !dbg !74
  %call3 = call i64 @Parser.check(i64 %self2, i64 %etag), !dbg !74
  %cond = trunc i64 %call3 to i1, !dbg !74
  br i1 %cond, label %while.body, label %while.end, !dbg !74

while.body:                                       ; preds = %while.cond
  %self4 = load i64, ptr %self, align 8, !dbg !75
  %call5 = call i64 @Parser.advance_pos(i64 %self4), !dbg !75
  %op_pos = alloca i64, align 8, !dbg !75
  store i64 %call5, ptr %op_pos, align 8, !dbg !75
    #dbg_declare(ptr %op_pos, !70, !DIExpression(), !76)
  %self6 = load i64, ptr %self, align 8, !dbg !77
  %a.ptr7 = inttoptr i64 %self6 to ptr, !dbg !77
  %call8 = call i64 @Parser.parse_bit_and(ptr %a.ptr7), !dbg !77
  %right = alloca i64, align 8, !dbg !77
  store i64 %call8, ptr %right, align 8, !dbg !77
    #dbg_declare(ptr %right, !71, !DIExpression(), !78)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !79
  %left9 = load ptr, ptr %left, align 8, !dbg !79
  %v.i64 = ptrtoint ptr %left9 to i64, !dbg !79
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !79
  store i64 %v.i64, ptr %field, align 8, !dbg !79
  %etag10 = call i64 @TokenKind.Caret(), !dbg !79
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !79
  store i64 %etag10, ptr %field11, align 8, !dbg !79
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !79
  store i64 %call5, ptr %field12, align 8, !dbg !79
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !79
  store i64 %call8, ptr %field13, align 8, !dbg !79
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !79
  %enum.ptr = call ptr @Expr.Binary(i64 %struct.i64), !dbg !79
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !79
  store i64 %enum.i64, ptr %left, align 8, !dbg !79
  br label %while.cond, !dbg !79

while.end:                                        ; preds = %while.cond
  %left14 = load ptr, ptr %left, align 8, !dbg !80
  %v.i6415 = ptrtoint ptr %left14 to i64, !dbg !80
  ret i64 %v.i6415, !dbg !80
}

declare i64 @TokenKind.Pipe()

define i64 @Parser.parse_bit_and(ptr %0) !dbg !81 {
entry:
  %self = alloca ptr, align 8, !dbg !80
  store ptr %0, ptr %self, align 8, !dbg !80
  %left = alloca ptr, align 8, !dbg !86
  %self1 = load i64, ptr %self, align 8, !dbg !86
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !86
  %call = call i64 @Parser.parse_shift(ptr %a.ptr), !dbg !86
  store i64 %call, ptr %left, align 8, !dbg !86
    #dbg_declare(ptr %left, !83, !DIExpression(), !87)
  br label %while.cond, !dbg !88

while.cond:                                       ; preds = %while.body, %entry
  %self2 = load i64, ptr %self, align 8, !dbg !88
  %etag = call i64 @TokenKind.Amp(), !dbg !88
  %call3 = call i64 @Parser.check(i64 %self2, i64 %etag), !dbg !88
  %cond = trunc i64 %call3 to i1, !dbg !88
  br i1 %cond, label %while.body, label %while.end, !dbg !88

while.body:                                       ; preds = %while.cond
  %self4 = load i64, ptr %self, align 8, !dbg !89
  %call5 = call i64 @Parser.advance_pos(i64 %self4), !dbg !89
  %op_pos = alloca i64, align 8, !dbg !89
  store i64 %call5, ptr %op_pos, align 8, !dbg !89
    #dbg_declare(ptr %op_pos, !84, !DIExpression(), !90)
  %self6 = load i64, ptr %self, align 8, !dbg !91
  %a.ptr7 = inttoptr i64 %self6 to ptr, !dbg !91
  %call8 = call i64 @Parser.parse_shift(ptr %a.ptr7), !dbg !91
  %right = alloca i64, align 8, !dbg !91
  store i64 %call8, ptr %right, align 8, !dbg !91
    #dbg_declare(ptr %right, !85, !DIExpression(), !92)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !93
  %left9 = load ptr, ptr %left, align 8, !dbg !93
  %v.i64 = ptrtoint ptr %left9 to i64, !dbg !93
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !93
  store i64 %v.i64, ptr %field, align 8, !dbg !93
  %etag10 = call i64 @TokenKind.Amp(), !dbg !93
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !93
  store i64 %etag10, ptr %field11, align 8, !dbg !93
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !93
  store i64 %call5, ptr %field12, align 8, !dbg !93
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !93
  store i64 %call8, ptr %field13, align 8, !dbg !93
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !93
  %enum.ptr = call ptr @Expr.Binary(i64 %struct.i64), !dbg !93
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !93
  store i64 %enum.i64, ptr %left, align 8, !dbg !93
  br label %while.cond, !dbg !93

while.end:                                        ; preds = %while.cond
  %left14 = load ptr, ptr %left, align 8, !dbg !94
  %v.i6415 = ptrtoint ptr %left14 to i64, !dbg !94
  ret i64 %v.i6415, !dbg !94
}

declare i64 @TokenKind.Caret()

define i64 @Parser.parse_shift(ptr %0) !dbg !95 {
entry:
  %self = alloca ptr, align 8, !dbg !94
  store ptr %0, ptr %self, align 8, !dbg !94
  %left = alloca ptr, align 8, !dbg !101
  %self1 = load i64, ptr %self, align 8, !dbg !101
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !101
  %call = call i64 @Parser.parse_range_expr(ptr %a.ptr), !dbg !101
  store i64 %call, ptr %left, align 8, !dbg !101
    #dbg_declare(ptr %left, !97, !DIExpression(), !102)
  br label %while.cond, !dbg !103

while.cond:                                       ; preds = %while.body, %entry
  %self2 = load i64, ptr %self, align 8, !dbg !103
  %etag = call i64 @TokenKind.Shl(), !dbg !103
  %call3 = call i64 @Parser.check(i64 %self2, i64 %etag), !dbg !103
  %or.l = trunc i64 %call3 to i1, !dbg !103
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !103

while.body:                                       ; preds = %or.merge
  %self7 = load i64, ptr %self, align 8, !dbg !104
  %call8 = call i64 @Parser.cur_kind(i64 %self7), !dbg !104
  %op = alloca i64, align 8, !dbg !104
  store i64 %call8, ptr %op, align 8, !dbg !104
    #dbg_declare(ptr %op, !98, !DIExpression(), !105)
  %self9 = load i64, ptr %self, align 8, !dbg !106
  %call10 = call i64 @Parser.advance_pos(i64 %self9), !dbg !106
  %op_pos = alloca i64, align 8, !dbg !106
  store i64 %call10, ptr %op_pos, align 8, !dbg !106
    #dbg_declare(ptr %op_pos, !99, !DIExpression(), !107)
  %self11 = load i64, ptr %self, align 8, !dbg !108
  %a.ptr12 = inttoptr i64 %self11 to ptr, !dbg !108
  %call13 = call i64 @Parser.parse_range_expr(ptr %a.ptr12), !dbg !108
  %right = alloca i64, align 8, !dbg !108
  store i64 %call13, ptr %right, align 8, !dbg !108
    #dbg_declare(ptr %right, !100, !DIExpression(), !109)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !110
  %left14 = load ptr, ptr %left, align 8, !dbg !110
  %v.i64 = ptrtoint ptr %left14 to i64, !dbg !110
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !110
  store i64 %v.i64, ptr %field, align 8, !dbg !110
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !110
  store i64 %call8, ptr %field15, align 8, !dbg !110
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !110
  store i64 %call10, ptr %field16, align 8, !dbg !110
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !110
  store i64 %call13, ptr %field17, align 8, !dbg !110
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !110
  %enum.ptr = call ptr @Expr.Binary(i64 %struct.i64), !dbg !110
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !110
  store i64 %enum.i64, ptr %left, align 8, !dbg !110
  br label %while.cond, !dbg !110

while.end:                                        ; preds = %or.merge
  %left18 = load ptr, ptr %left, align 8, !dbg !111
  %v.i6419 = ptrtoint ptr %left18 to i64, !dbg !111
  ret i64 %v.i6419, !dbg !111

or.rhs:                                           ; preds = %while.cond
  %self4 = load i64, ptr %self, align 8, !dbg !103
  %etag5 = call i64 @TokenKind.Shr(), !dbg !103
  %call6 = call i64 @Parser.check(i64 %self4, i64 %etag5), !dbg !103
  br label %or.merge, !dbg !103

or.merge:                                         ; preds = %or.rhs, %while.cond
  %or = phi i64 [ 1, %while.cond ], [ %call6, %or.rhs ], !dbg !103
  %cond = trunc i64 %or to i1, !dbg !103
  br i1 %cond, label %while.body, label %while.end, !dbg !103
}

declare i64 @TokenKind.Amp()

define i64 @Parser.parse_range_expr(ptr %0) !dbg !112 {
entry:
  %self = alloca ptr, align 8, !dbg !111
  store ptr %0, ptr %self, align 8, !dbg !111
  %self1 = load i64, ptr %self, align 8, !dbg !118
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !118
  %call = call i64 @Parser.parse_add_sub(ptr %a.ptr), !dbg !118
  %left = alloca i64, align 8, !dbg !118
  store i64 %call, ptr %left, align 8, !dbg !118
    #dbg_declare(ptr %left, !114, !DIExpression(), !119)
  %self2 = load i64, ptr %self, align 8, !dbg !118
  %etag = call i64 @TokenKind.DotDot(), !dbg !118
  %call3 = call i64 @Parser.check(i64 %self2, i64 %etag), !dbg !118
  %or.l = trunc i64 %call3 to i1, !dbg !118
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !118

or.rhs:                                           ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !118
  %etag5 = call i64 @TokenKind.DotDotEq(), !dbg !118
  %call6 = call i64 @Parser.check(i64 %self4, i64 %etag5), !dbg !118
  br label %or.merge, !dbg !118

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %call6, %or.rhs ], !dbg !118
  %cond = trunc i64 %or to i1, !dbg !118
  br i1 %cond, label %then, label %else, !dbg !118

then:                                             ; preds = %or.merge
  %self7 = load i64, ptr %self, align 8, !dbg !120
  %etag8 = call i64 @TokenKind.DotDotEq(), !dbg !120
  %call9 = call i64 @Parser.check(i64 %self7, i64 %etag8), !dbg !120
  %inclusive = alloca i64, align 8, !dbg !120
  store i64 %call9, ptr %inclusive, align 8, !dbg !120
    #dbg_declare(ptr %inclusive, !115, !DIExpression(), !121)
  %self10 = load i64, ptr %self, align 8, !dbg !122
  %call11 = call i64 @Parser.advance_pos(i64 %self10), !dbg !122
  %pos = alloca i64, align 8, !dbg !122
  store i64 %call11, ptr %pos, align 8, !dbg !122
    #dbg_declare(ptr %pos, !116, !DIExpression(), !123)
  %self12 = load i64, ptr %self, align 8, !dbg !124
  %a.ptr13 = inttoptr i64 %self12 to ptr, !dbg !124
  %call14 = call i64 @Parser.parse_add_sub(ptr %a.ptr13), !dbg !124
  %right = alloca i64, align 8, !dbg !124
  store i64 %call14, ptr %right, align 8, !dbg !124
    #dbg_declare(ptr %right, !117, !DIExpression(), !125)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !126
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !126
  store i64 %call, ptr %field, align 8, !dbg !126
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !126
  store i64 %call11, ptr %field15, align 8, !dbg !126
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !126
  store i64 %call9, ptr %field16, align 8, !dbg !126
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !126
  store i64 %call14, ptr %field17, align 8, !dbg !126
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !126
  %enum.ptr = call ptr @Expr.Range(i64 %struct.i64), !dbg !126
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !126
  ret i64 %enum.i64, !dbg !126

else:                                             ; preds = %or.merge
  br label %merge, !dbg !126

merge:                                            ; preds = %else
  ret i64 %call, !dbg !127
}

declare i64 @TokenKind.Shl()

declare i64 @TokenKind.Shr()

define i64 @Parser.parse_add_sub(ptr %0) !dbg !128 {
entry:
  %self = alloca ptr, align 8, !dbg !127
  store ptr %0, ptr %self, align 8, !dbg !127
  %left = alloca ptr, align 8, !dbg !134
  %self1 = load i64, ptr %self, align 8, !dbg !134
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !134
  %call = call i64 @Parser.parse_mul_div(ptr %a.ptr), !dbg !134
  store i64 %call, ptr %left, align 8, !dbg !134
    #dbg_declare(ptr %left, !130, !DIExpression(), !135)
  br label %while.cond, !dbg !136

while.cond:                                       ; preds = %while.body, %entry
  %self2 = load i64, ptr %self, align 8, !dbg !136
  %etag = call i64 @TokenKind.Plus(), !dbg !136
  %call3 = call i64 @Parser.check(i64 %self2, i64 %etag), !dbg !136
  %or.l = trunc i64 %call3 to i1, !dbg !136
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !136

while.body:                                       ; preds = %or.merge30
  %self35 = load i64, ptr %self, align 8, !dbg !137
  %call36 = call i64 @Parser.cur_kind(i64 %self35), !dbg !137
  %op = alloca i64, align 8, !dbg !137
  store i64 %call36, ptr %op, align 8, !dbg !137
    #dbg_declare(ptr %op, !131, !DIExpression(), !138)
  %self37 = load i64, ptr %self, align 8, !dbg !139
  %call38 = call i64 @Parser.advance_pos(i64 %self37), !dbg !139
  %op_pos = alloca i64, align 8, !dbg !139
  store i64 %call38, ptr %op_pos, align 8, !dbg !139
    #dbg_declare(ptr %op_pos, !132, !DIExpression(), !140)
  %self39 = load i64, ptr %self, align 8, !dbg !141
  %a.ptr40 = inttoptr i64 %self39 to ptr, !dbg !141
  %call41 = call i64 @Parser.parse_mul_div(ptr %a.ptr40), !dbg !141
  %right = alloca i64, align 8, !dbg !141
  store i64 %call41, ptr %right, align 8, !dbg !141
    #dbg_declare(ptr %right, !133, !DIExpression(), !142)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !143
  %left42 = load ptr, ptr %left, align 8, !dbg !143
  %v.i64 = ptrtoint ptr %left42 to i64, !dbg !143
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !143
  store i64 %v.i64, ptr %field, align 8, !dbg !143
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !143
  store i64 %call36, ptr %field43, align 8, !dbg !143
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !143
  store i64 %call38, ptr %field44, align 8, !dbg !143
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !143
  store i64 %call41, ptr %field45, align 8, !dbg !143
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !143
  %enum.ptr = call ptr @Expr.Binary(i64 %struct.i64), !dbg !143
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !143
  store i64 %enum.i64, ptr %left, align 8, !dbg !143
  br label %while.cond, !dbg !143

while.end:                                        ; preds = %or.merge30
  %left46 = load ptr, ptr %left, align 8, !dbg !144
  %v.i6447 = ptrtoint ptr %left46 to i64, !dbg !144
  ret i64 %v.i6447, !dbg !144

or.rhs:                                           ; preds = %while.cond
  %self4 = load i64, ptr %self, align 8, !dbg !136
  %etag5 = call i64 @TokenKind.Minus(), !dbg !136
  %call6 = call i64 @Parser.check(i64 %self4, i64 %etag5), !dbg !136
  br label %or.merge, !dbg !136

or.merge:                                         ; preds = %or.rhs, %while.cond
  %or = phi i64 [ 1, %while.cond ], [ %call6, %or.rhs ], !dbg !136
  %or.l7 = trunc i64 %or to i1, !dbg !136
  br i1 %or.l7, label %or.merge9, label %or.rhs8, !dbg !136

or.rhs8:                                          ; preds = %or.merge
  %self10 = load i64, ptr %self, align 8, !dbg !136
  %etag11 = call i64 @TokenKind.PlusPercent(), !dbg !136
  %call12 = call i64 @Parser.check(i64 %self10, i64 %etag11), !dbg !136
  br label %or.merge9, !dbg !136

or.merge9:                                        ; preds = %or.rhs8, %or.merge
  %or13 = phi i64 [ 1, %or.merge ], [ %call12, %or.rhs8 ], !dbg !136
  %or.l14 = trunc i64 %or13 to i1, !dbg !136
  br i1 %or.l14, label %or.merge16, label %or.rhs15, !dbg !136

or.rhs15:                                         ; preds = %or.merge9
  %self17 = load i64, ptr %self, align 8, !dbg !136
  %etag18 = call i64 @TokenKind.MinusPercent(), !dbg !136
  %call19 = call i64 @Parser.check(i64 %self17, i64 %etag18), !dbg !136
  br label %or.merge16, !dbg !136

or.merge16:                                       ; preds = %or.rhs15, %or.merge9
  %or20 = phi i64 [ 1, %or.merge9 ], [ %call19, %or.rhs15 ], !dbg !136
  %or.l21 = trunc i64 %or20 to i1, !dbg !136
  br i1 %or.l21, label %or.merge23, label %or.rhs22, !dbg !136

or.rhs22:                                         ; preds = %or.merge16
  %self24 = load i64, ptr %self, align 8, !dbg !136
  %etag25 = call i64 @TokenKind.PlusPipe(), !dbg !136
  %call26 = call i64 @Parser.check(i64 %self24, i64 %etag25), !dbg !136
  br label %or.merge23, !dbg !136

or.merge23:                                       ; preds = %or.rhs22, %or.merge16
  %or27 = phi i64 [ 1, %or.merge16 ], [ %call26, %or.rhs22 ], !dbg !136
  %or.l28 = trunc i64 %or27 to i1, !dbg !136
  br i1 %or.l28, label %or.merge30, label %or.rhs29, !dbg !136

or.rhs29:                                         ; preds = %or.merge23
  %self31 = load i64, ptr %self, align 8, !dbg !136
  %etag32 = call i64 @TokenKind.MinusPipe(), !dbg !136
  %call33 = call i64 @Parser.check(i64 %self31, i64 %etag32), !dbg !136
  br label %or.merge30, !dbg !136

or.merge30:                                       ; preds = %or.rhs29, %or.merge23
  %or34 = phi i64 [ 1, %or.merge23 ], [ %call33, %or.rhs29 ], !dbg !136
  %cond = trunc i64 %or34 to i1, !dbg !136
  br i1 %cond, label %while.body, label %while.end, !dbg !136
}

declare i64 @TokenKind.DotDot()

declare i64 @TokenKind.DotDotEq()

declare i64 @Expr.Range(i64)

define i64 @Parser.parse_mul_div(ptr %0) !dbg !145 {
entry:
  %self = alloca ptr, align 8, !dbg !144
  store ptr %0, ptr %self, align 8, !dbg !144
  %left = alloca ptr, align 8, !dbg !151
  %self1 = load i64, ptr %self, align 8, !dbg !151
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !151
  %call = call i64 @Parser.parse_unary(ptr %a.ptr), !dbg !151
  store i64 %call, ptr %left, align 8, !dbg !151
    #dbg_declare(ptr %left, !147, !DIExpression(), !152)
  br label %while.cond, !dbg !153

while.cond:                                       ; preds = %while.body, %entry
  %self2 = load i64, ptr %self, align 8, !dbg !153
  %etag = call i64 @TokenKind.Star(), !dbg !153
  %call3 = call i64 @Parser.check(i64 %self2, i64 %etag), !dbg !153
  %or.l = trunc i64 %call3 to i1, !dbg !153
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !153

while.body:                                       ; preds = %or.merge23
  %self28 = load i64, ptr %self, align 8, !dbg !154
  %call29 = call i64 @Parser.cur_kind(i64 %self28), !dbg !154
  %op = alloca i64, align 8, !dbg !154
  store i64 %call29, ptr %op, align 8, !dbg !154
    #dbg_declare(ptr %op, !148, !DIExpression(), !155)
  %self30 = load i64, ptr %self, align 8, !dbg !156
  %call31 = call i64 @Parser.advance_pos(i64 %self30), !dbg !156
  %op_pos = alloca i64, align 8, !dbg !156
  store i64 %call31, ptr %op_pos, align 8, !dbg !156
    #dbg_declare(ptr %op_pos, !149, !DIExpression(), !157)
  %self32 = load i64, ptr %self, align 8, !dbg !158
  %a.ptr33 = inttoptr i64 %self32 to ptr, !dbg !158
  %call34 = call i64 @Parser.parse_unary(ptr %a.ptr33), !dbg !158
  %right = alloca i64, align 8, !dbg !158
  store i64 %call34, ptr %right, align 8, !dbg !158
    #dbg_declare(ptr %right, !150, !DIExpression(), !159)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !160
  %left35 = load ptr, ptr %left, align 8, !dbg !160
  %v.i64 = ptrtoint ptr %left35 to i64, !dbg !160
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !160
  store i64 %v.i64, ptr %field, align 8, !dbg !160
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !160
  store i64 %call29, ptr %field36, align 8, !dbg !160
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !160
  store i64 %call31, ptr %field37, align 8, !dbg !160
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !160
  store i64 %call34, ptr %field38, align 8, !dbg !160
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !160
  %enum.ptr = call ptr @Expr.Binary(i64 %struct.i64), !dbg !160
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !160
  store i64 %enum.i64, ptr %left, align 8, !dbg !160
  br label %while.cond, !dbg !160

while.end:                                        ; preds = %or.merge23
  %left39 = load ptr, ptr %left, align 8, !dbg !161
  %v.i6440 = ptrtoint ptr %left39 to i64, !dbg !161
  ret i64 %v.i6440, !dbg !161

or.rhs:                                           ; preds = %while.cond
  %self4 = load i64, ptr %self, align 8, !dbg !153
  %etag5 = call i64 @TokenKind.Slash(), !dbg !153
  %call6 = call i64 @Parser.check(i64 %self4, i64 %etag5), !dbg !153
  br label %or.merge, !dbg !153

or.merge:                                         ; preds = %or.rhs, %while.cond
  %or = phi i64 [ 1, %while.cond ], [ %call6, %or.rhs ], !dbg !153
  %or.l7 = trunc i64 %or to i1, !dbg !153
  br i1 %or.l7, label %or.merge9, label %or.rhs8, !dbg !153

or.rhs8:                                          ; preds = %or.merge
  %self10 = load i64, ptr %self, align 8, !dbg !153
  %etag11 = call i64 @TokenKind.Percent(), !dbg !153
  %call12 = call i64 @Parser.check(i64 %self10, i64 %etag11), !dbg !153
  br label %or.merge9, !dbg !153

or.merge9:                                        ; preds = %or.rhs8, %or.merge
  %or13 = phi i64 [ 1, %or.merge ], [ %call12, %or.rhs8 ], !dbg !153
  %or.l14 = trunc i64 %or13 to i1, !dbg !153
  br i1 %or.l14, label %or.merge16, label %or.rhs15, !dbg !153

or.rhs15:                                         ; preds = %or.merge9
  %self17 = load i64, ptr %self, align 8, !dbg !153
  %etag18 = call i64 @TokenKind.StarPercent(), !dbg !153
  %call19 = call i64 @Parser.check(i64 %self17, i64 %etag18), !dbg !153
  br label %or.merge16, !dbg !153

or.merge16:                                       ; preds = %or.rhs15, %or.merge9
  %or20 = phi i64 [ 1, %or.merge9 ], [ %call19, %or.rhs15 ], !dbg !153
  %or.l21 = trunc i64 %or20 to i1, !dbg !153
  br i1 %or.l21, label %or.merge23, label %or.rhs22, !dbg !153

or.rhs22:                                         ; preds = %or.merge16
  %self24 = load i64, ptr %self, align 8, !dbg !153
  %etag25 = call i64 @TokenKind.StarPipe(), !dbg !153
  %call26 = call i64 @Parser.check(i64 %self24, i64 %etag25), !dbg !153
  br label %or.merge23, !dbg !153

or.merge23:                                       ; preds = %or.rhs22, %or.merge16
  %or27 = phi i64 [ 1, %or.merge16 ], [ %call26, %or.rhs22 ], !dbg !153
  %cond = trunc i64 %or27 to i1, !dbg !153
  br i1 %cond, label %while.body, label %while.end, !dbg !153
}

declare i64 @TokenKind.Plus()

declare i64 @TokenKind.Minus()

declare i64 @TokenKind.PlusPercent()

declare i64 @TokenKind.MinusPercent()

declare i64 @TokenKind.PlusPipe()

declare i64 @TokenKind.MinusPipe()

define i64 @Parser.parse_unary(ptr %0) !dbg !162 {
entry:
  %self = alloca ptr, align 8, !dbg !161
  store ptr %0, ptr %self, align 8, !dbg !161
  %self1 = load i64, ptr %self, align 8, !dbg !161
  %etag = call i64 @TokenKind.Minus(), !dbg !161
  %call = call i64 @Parser.check(i64 %self1, i64 %etag), !dbg !161
  %cond = trunc i64 %call to i1, !dbg !161
  br i1 %cond, label %then, label %else, !dbg !161

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !170
  %call3 = call i64 @Parser.advance_pos(i64 %self2), !dbg !170
  %op_pos = alloca i64, align 8, !dbg !170
  store i64 %call3, ptr %op_pos, align 8, !dbg !170
    #dbg_declare(ptr %op_pos, !164, !DIExpression(), !171)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !172
  %etag4 = call i64 @TokenKind.Minus(), !dbg !172
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !172
  store i64 %etag4, ptr %field, align 8, !dbg !172
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !172
  store i64 %call3, ptr %field5, align 8, !dbg !172
  %self6 = load i64, ptr %self, align 8, !dbg !172
  %a.ptr = inttoptr i64 %self6 to ptr, !dbg !172
  %call7 = call ptr @Parser.parse_unary(ptr %a.ptr), !dbg !172
  %r.nat = ptrtoint ptr %call7 to i64, !dbg !172
  %field8 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !172
  store i64 %r.nat, ptr %field8, align 8, !dbg !172
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !172
  %enum.ptr = call ptr @Expr.Unary(i64 %struct.i64), !dbg !172
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !172
  ret i64 %enum.i64, !dbg !172

else:                                             ; preds = %entry
  br label %merge, !dbg !172

merge:                                            ; preds = %else
  %self9 = load i64, ptr %self, align 8, !dbg !172
  %etag10 = call i64 @TokenKind.KwNot(), !dbg !172
  %call11 = call i64 @Parser.check(i64 %self9, i64 %etag10), !dbg !172
  %cond12 = trunc i64 %call11 to i1, !dbg !172
  br i1 %cond12, label %then13, label %else14, !dbg !172

then13:                                           ; preds = %merge
  %self16 = load i64, ptr %self, align 8, !dbg !173
  %call17 = call i64 @Parser.advance_pos(i64 %self16), !dbg !173
  %op_pos18 = alloca i64, align 8, !dbg !173
  store i64 %call17, ptr %op_pos18, align 8, !dbg !173
    #dbg_declare(ptr %op_pos18, !165, !DIExpression(), !174)
  %struct19 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !175
  %etag20 = call i64 @TokenKind.KwNot(), !dbg !175
  %field21 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct19, i32 0, i32 0, !dbg !175
  store i64 %etag20, ptr %field21, align 8, !dbg !175
  %field22 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct19, i32 0, i32 1, !dbg !175
  store i64 %call17, ptr %field22, align 8, !dbg !175
  %self23 = load i64, ptr %self, align 8, !dbg !175
  %a.ptr24 = inttoptr i64 %self23 to ptr, !dbg !175
  %call25 = call ptr @Parser.parse_unary(ptr %a.ptr24), !dbg !175
  %r.nat26 = ptrtoint ptr %call25 to i64, !dbg !175
  %field27 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct19, i32 0, i32 2, !dbg !175
  store i64 %r.nat26, ptr %field27, align 8, !dbg !175
  %struct.i6428 = ptrtoint ptr %struct19 to i64, !dbg !175
  %enum.ptr29 = call ptr @Expr.Unary(i64 %struct.i6428), !dbg !175
  %enum.i6430 = ptrtoint ptr %enum.ptr29 to i64, !dbg !175
  ret i64 %enum.i6430, !dbg !175

else14:                                           ; preds = %merge
  br label %merge15, !dbg !175

merge15:                                          ; preds = %else14
  %self31 = load i64, ptr %self, align 8, !dbg !175
  %etag32 = call i64 @TokenKind.Tilde(), !dbg !175
  %call33 = call i64 @Parser.check(i64 %self31, i64 %etag32), !dbg !175
  %cond34 = trunc i64 %call33 to i1, !dbg !175
  br i1 %cond34, label %then35, label %else36, !dbg !175

then35:                                           ; preds = %merge15
  %self38 = load i64, ptr %self, align 8, !dbg !176
  %call39 = call i64 @Parser.advance_pos(i64 %self38), !dbg !176
  %op_pos40 = alloca i64, align 8, !dbg !176
  store i64 %call39, ptr %op_pos40, align 8, !dbg !176
    #dbg_declare(ptr %op_pos40, !166, !DIExpression(), !177)
  %struct41 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !178
  %etag42 = call i64 @TokenKind.Tilde(), !dbg !178
  %field43 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct41, i32 0, i32 0, !dbg !178
  store i64 %etag42, ptr %field43, align 8, !dbg !178
  %field44 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct41, i32 0, i32 1, !dbg !178
  store i64 %call39, ptr %field44, align 8, !dbg !178
  %self45 = load i64, ptr %self, align 8, !dbg !178
  %a.ptr46 = inttoptr i64 %self45 to ptr, !dbg !178
  %call47 = call ptr @Parser.parse_unary(ptr %a.ptr46), !dbg !178
  %r.nat48 = ptrtoint ptr %call47 to i64, !dbg !178
  %field49 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct41, i32 0, i32 2, !dbg !178
  store i64 %r.nat48, ptr %field49, align 8, !dbg !178
  %struct.i6450 = ptrtoint ptr %struct41 to i64, !dbg !178
  %enum.ptr51 = call ptr @Expr.Unary(i64 %struct.i6450), !dbg !178
  %enum.i6452 = ptrtoint ptr %enum.ptr51 to i64, !dbg !178
  ret i64 %enum.i6452, !dbg !178

else36:                                           ; preds = %merge15
  br label %merge37, !dbg !178

merge37:                                          ; preds = %else36
  %self53 = load i64, ptr %self, align 8, !dbg !178
  %etag54 = call i64 @TokenKind.Amp(), !dbg !178
  %call55 = call i64 @Parser.check(i64 %self53, i64 %etag54), !dbg !178
  %cond56 = trunc i64 %call55 to i1, !dbg !178
  br i1 %cond56, label %then57, label %else58, !dbg !178

then57:                                           ; preds = %merge37
  %self60 = load i64, ptr %self, align 8, !dbg !179
  %call61 = call i64 @Parser.advance_pos(i64 %self60), !dbg !179
  %op_pos62 = alloca i64, align 8, !dbg !179
  store i64 %call61, ptr %op_pos62, align 8, !dbg !179
    #dbg_declare(ptr %op_pos62, !167, !DIExpression(), !180)
  %is_mut = alloca i64, align 8, !dbg !181
  store i64 0, ptr %is_mut, align 8, !dbg !181
    #dbg_declare(ptr %is_mut, !168, !DIExpression(), !182)
  %self63 = load i64, ptr %self, align 8, !dbg !181
  %etag64 = call i64 @TokenKind.KwMut(), !dbg !181
  %call65 = call i64 @Parser.check(i64 %self63, i64 %etag64), !dbg !181
  %cond66 = trunc i64 %call65 to i1, !dbg !181
  br i1 %cond66, label %then67, label %else68, !dbg !181

else58:                                           ; preds = %merge37
  br label %merge59, !dbg !183

merge59:                                          ; preds = %else58
  %self85 = load i64, ptr %self, align 8, !dbg !183
  %etag86 = call i64 @TokenKind.Star(), !dbg !183
  %call87 = call i64 @Parser.check(i64 %self85, i64 %etag86), !dbg !183
  %cond88 = trunc i64 %call87 to i1, !dbg !183
  br i1 %cond88, label %then89, label %else90, !dbg !183

then67:                                           ; preds = %then57
  %self70 = load i64, ptr %self, align 8, !dbg !181
  %call71 = call i64 @Parser.advance(i64 %self70), !dbg !181
  store i64 1, ptr %is_mut, align 8, !dbg !184
  br label %merge69, !dbg !184

else68:                                           ; preds = %then57
  br label %merge69, !dbg !184

merge69:                                          ; preds = %else68, %then67
  %ifval = phi i64 [ 1, %then67 ], [ 0, %else68 ], !dbg !184
  %struct72 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !183
  %etag73 = call i64 @TokenKind.Amp(), !dbg !183
  %field74 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct72, i32 0, i32 0, !dbg !183
  store i64 %etag73, ptr %field74, align 8, !dbg !183
  %field75 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct72, i32 0, i32 1, !dbg !183
  store i64 %call61, ptr %field75, align 8, !dbg !183
  %self76 = load i64, ptr %self, align 8, !dbg !183
  %a.ptr77 = inttoptr i64 %self76 to ptr, !dbg !183
  %call78 = call ptr @Parser.parse_unary(ptr %a.ptr77), !dbg !183
  %r.nat79 = ptrtoint ptr %call78 to i64, !dbg !183
  %field80 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct72, i32 0, i32 2, !dbg !183
  store i64 %r.nat79, ptr %field80, align 8, !dbg !183
  %is_mut81 = load i64, ptr %is_mut, align 8, !dbg !183
  %struct.i6482 = ptrtoint ptr %struct72 to i64, !dbg !183
  %enum.ptr83 = call ptr @Expr.Unary(i64 %struct.i6482), !dbg !183
  %enum.i6484 = ptrtoint ptr %enum.ptr83 to i64, !dbg !183
  ret i64 %enum.i6484, !dbg !183

then89:                                           ; preds = %merge59
  %self92 = load i64, ptr %self, align 8, !dbg !185
  %call93 = call i64 @Parser.advance_pos(i64 %self92), !dbg !185
  %op_pos94 = alloca i64, align 8, !dbg !185
  store i64 %call93, ptr %op_pos94, align 8, !dbg !185
    #dbg_declare(ptr %op_pos94, !169, !DIExpression(), !186)
  %struct95 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !187
  %etag96 = call i64 @TokenKind.Star(), !dbg !187
  %field97 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct95, i32 0, i32 0, !dbg !187
  store i64 %etag96, ptr %field97, align 8, !dbg !187
  %field98 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct95, i32 0, i32 1, !dbg !187
  store i64 %call93, ptr %field98, align 8, !dbg !187
  %self99 = load i64, ptr %self, align 8, !dbg !187
  %a.ptr100 = inttoptr i64 %self99 to ptr, !dbg !187
  %call101 = call ptr @Parser.parse_unary(ptr %a.ptr100), !dbg !187
  %r.nat102 = ptrtoint ptr %call101 to i64, !dbg !187
  %field103 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct95, i32 0, i32 2, !dbg !187
  store i64 %r.nat102, ptr %field103, align 8, !dbg !187
  %struct.i64104 = ptrtoint ptr %struct95 to i64, !dbg !187
  %enum.ptr105 = call ptr @Expr.Unary(i64 %struct.i64104), !dbg !187
  %enum.i64106 = ptrtoint ptr %enum.ptr105 to i64, !dbg !187
  ret i64 %enum.i64106, !dbg !187

else90:                                           ; preds = %merge59
  br label %merge91, !dbg !187

merge91:                                          ; preds = %else90
  %self107 = load i64, ptr %self, align 8, !dbg !188
  %a.ptr108 = inttoptr i64 %self107 to ptr, !dbg !188
  %call109 = call i64 @Parser.parse_postfix(ptr %a.ptr108), !dbg !188
  ret i64 %call109, !dbg !188
}

declare i64 @TokenKind.Star()

declare i64 @TokenKind.Slash()

declare i64 @TokenKind.Percent()

declare i64 @TokenKind.StarPercent()

declare i64 @TokenKind.StarPipe()

declare i64 @Expr.Unary(i64)

declare i64 @TokenKind.KwNot()

declare i64 @TokenKind.Tilde()

declare i64 @TokenKind.KwMut()

declare i64 @Parser.advance(i64)

define i64 @Parser.parse_postfix(ptr %0) !dbg !189 {
entry:
  %self = alloca ptr, align 8, !dbg !188
  store ptr %0, ptr %self, align 8, !dbg !188
  %expr = alloca ptr, align 8, !dbg !207
  %self1 = load i64, ptr %self, align 8, !dbg !207
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !207
  %call = call i64 @Parser.parse_primary(ptr %a.ptr), !dbg !207
  store i64 %call, ptr %expr, align 8, !dbg !207
    #dbg_declare(ptr %expr, !191, !DIExpression(), !208)
  %steps = alloca i64, align 8, !dbg !209
  store i64 0, ptr %steps, align 8, !dbg !209
    #dbg_declare(ptr %steps, !192, !DIExpression(), !210)
  br label %while.cond, !dbg !211

while.cond:                                       ; preds = %merge12, %entry
  br i1 true, label %while.body, label %while.end, !dbg !211

while.body:                                       ; preds = %while.cond
  %steps2 = load i64, ptr %steps, align 8, !dbg !211
  %ge = icmp sge i64 %steps2, 4096, !dbg !211
  %ge.i64 = zext i1 %ge to i64, !dbg !211
  %cond = trunc i64 %ge.i64 to i1, !dbg !211
  br i1 %cond, label %then, label %else, !dbg !211

while.end:                                        ; preds = %else259, %then, %while.cond
  %expr279 = load ptr, ptr %expr, align 8, !dbg !212
  %v.i64280 = ptrtoint ptr %expr279 to i64, !dbg !212
  ret i64 %v.i64280, !dbg !212

then:                                             ; preds = %while.body
  %self3 = load i64, ptr %self, align 8, !dbg !211
  %self4 = load i64, ptr %self, align 8, !dbg !211
  %call5 = call i64 @Parser.cur_pos(i64 %self4), !dbg !211
  %call6 = call i64 @Parser.error(i64 %self3, i64 %call5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !211
  br label %while.end, !dbg !213

else:                                             ; preds = %while.body
  br label %merge, !dbg !213

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !213
  %self7 = load i64, ptr %self, align 8, !dbg !213
  %etag = call i64 @TokenKind.Dot(), !dbg !213
  %call8 = call i64 @Parser.check(i64 %self7, i64 %etag), !dbg !213
  %cond9 = trunc i64 %call8 to i1, !dbg !213
  br i1 %cond9, label %then10, label %else11, !dbg !213

post.break:                                       ; No predecessors!
  br label %merge, !dbg !213

then10:                                           ; preds = %merge
  %self13 = load i64, ptr %self, align 8, !dbg !214
  %call14 = call i64 @Parser.advance_pos(i64 %self13), !dbg !214
  %dot = alloca i64, align 8, !dbg !214
  store i64 %call14, ptr %dot, align 8, !dbg !214
    #dbg_declare(ptr %dot, !193, !DIExpression(), !215)
  %self15 = load i64, ptr %self, align 8, !dbg !214
  %etag16 = call i64 @TokenKind.LBracket(), !dbg !214
  %call17 = call i64 @Parser.check(i64 %self15, i64 %etag16), !dbg !214
  %cond18 = trunc i64 %call17 to i1, !dbg !214
  br i1 %cond18, label %then19, label %else20, !dbg !214

else11:                                           ; preds = %merge
  %self55 = load i64, ptr %self, align 8, !dbg !216
  %etag56 = call i64 @TokenKind.LParen(), !dbg !216
  %call57 = call i64 @Parser.check(i64 %self55, i64 %etag56), !dbg !216
  %cond58 = trunc i64 %call57 to i1, !dbg !216
  br i1 %cond58, label %then59, label %else60, !dbg !216

merge12:                                          ; preds = %merge61, %merge21
  %ifval276 = phi i64 [ %ifval54, %merge21 ], [ %ifval275, %merge61 ], !dbg !217
  %cur277 = load i64, ptr %steps, align 8, !dbg !218
  %addaug278 = add i64 %cur277, 1, !dbg !218
  store i64 %addaug278, ptr %steps, align 8, !dbg !218
  br label %while.cond, !dbg !218

then19:                                           ; preds = %then10
  %self22 = load i64, ptr %self, align 8, !dbg !214
  %call23 = call i64 @Parser.advance_pos(i64 %self22), !dbg !214
  %self24 = load i64, ptr %self, align 8, !dbg !219
  %a.ptr25 = inttoptr i64 %self24 to ptr, !dbg !219
  %call26 = call ptr @Parser.parse_expr(ptr %a.ptr25), !dbg !219
  %r.nat = ptrtoint ptr %call26 to i64, !dbg !219
  %hi = alloca i64, align 8, !dbg !219
  store i64 %r.nat, ptr %hi, align 8, !dbg !219
    #dbg_declare(ptr %hi, !194, !DIExpression(), !220)
  %self27 = load i64, ptr %self, align 8, !dbg !219
  %etag28 = call i64 @TokenKind.Colon(), !dbg !219
  %call29 = call i64 @Parser.expect(i64 %self27, i64 %etag28), !dbg !219
  %self30 = load i64, ptr %self, align 8, !dbg !221
  %a.ptr31 = inttoptr i64 %self30 to ptr, !dbg !221
  %call32 = call ptr @Parser.parse_expr(ptr %a.ptr31), !dbg !221
  %r.nat33 = ptrtoint ptr %call32 to i64, !dbg !221
  %lo = alloca i64, align 8, !dbg !221
  store i64 %r.nat33, ptr %lo, align 8, !dbg !221
    #dbg_declare(ptr %lo, !195, !DIExpression(), !222)
  %self34 = load i64, ptr %self, align 8, !dbg !221
  %etag35 = call i64 @TokenKind.RBracket(), !dbg !221
  %call36 = call i64 @Parser.expect(i64 %self34, i64 %etag35), !dbg !221
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !223
  %expr37 = load ptr, ptr %expr, align 8, !dbg !223
  %v.i64 = ptrtoint ptr %expr37 to i64, !dbg !223
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !223
  store i64 %v.i64, ptr %field, align 8, !dbg !223
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !223
  store i64 %call14, ptr %field38, align 8, !dbg !223
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !223
  store i64 %r.nat, ptr %field39, align 8, !dbg !223
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !223
  store i64 %r.nat33, ptr %field40, align 8, !dbg !223
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !223
  %enum.ptr = call ptr @Expr.BitSlice(i64 %struct.i64), !dbg !223
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !223
  store i64 %enum.i64, ptr %expr, align 8, !dbg !223
  br label %merge21, !dbg !223

else20:                                           ; preds = %then10
  %self41 = load i64, ptr %self, align 8, !dbg !224
  %etag42 = call i64 @TokenKind.Ident(), !dbg !224
  %call43 = call i64 @Parser.expect_lexeme(i64 %self41, i64 %etag42), !dbg !224
  %field44 = alloca i64, align 8, !dbg !224
  store i64 %call43, ptr %field44, align 8, !dbg !224
    #dbg_declare(ptr %field44, !196, !DIExpression(), !225)
  %struct45 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !216
  %expr46 = load ptr, ptr %expr, align 8, !dbg !216
  %v.i6447 = ptrtoint ptr %expr46 to i64, !dbg !216
  %field48 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct45, i32 0, i32 0, !dbg !216
  store i64 %v.i6447, ptr %field48, align 8, !dbg !216
  %field49 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct45, i32 0, i32 1, !dbg !216
  store i64 %call43, ptr %field49, align 8, !dbg !216
  %field50 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct45, i32 0, i32 2, !dbg !216
  store i64 %call14, ptr %field50, align 8, !dbg !216
  %struct.i6451 = ptrtoint ptr %struct45 to i64, !dbg !216
  %enum.ptr52 = call ptr @Expr.Field(i64 %struct.i6451), !dbg !216
  %enum.i6453 = ptrtoint ptr %enum.ptr52 to i64, !dbg !216
  store i64 %enum.i6453, ptr %expr, align 8, !dbg !216
  br label %merge21, !dbg !216

merge21:                                          ; preds = %else20, %then19
  %ifval54 = phi i64 [ %enum.i64, %then19 ], [ %enum.i6453, %else20 ], !dbg !216
  br label %merge12, !dbg !216

then59:                                           ; preds = %else11
  %self62 = load i64, ptr %self, align 8, !dbg !226
  %call63 = call i64 @Parser.advance_pos(i64 %self62), !dbg !226
  %lp = alloca i64, align 8, !dbg !226
  store i64 %call63, ptr %lp, align 8, !dbg !226
    #dbg_declare(ptr %lp, !197, !DIExpression(), !227)
  %args = alloca i64, align 8, !dbg !228
  %call64 = call i64 @List.new(), !dbg !228
  store i64 %call64, ptr %args, align 8, !dbg !228
    #dbg_declare(ptr %args, !198, !DIExpression(), !229)
  %self65 = load i64, ptr %self, align 8, !dbg !228
  %call66 = call i64 @Parser.skip_newlines(i64 %self65), !dbg !228
  %arg_steps = alloca i64, align 8, !dbg !230
  store i64 0, ptr %arg_steps, align 8, !dbg !230
    #dbg_declare(ptr %arg_steps, !199, !DIExpression(), !231)
  br label %while.cond67, !dbg !232

else60:                                           ; preds = %else11
  %self136 = load i64, ptr %self, align 8, !dbg !233
  %etag137 = call i64 @TokenKind.LBracket(), !dbg !233
  %call138 = call i64 @Parser.check(i64 %self136, i64 %etag137), !dbg !233
  %cond139 = trunc i64 %call138 to i1, !dbg !233
  br i1 %cond139, label %then140, label %else141, !dbg !233

merge61:                                          ; preds = %merge142, %while.end69
  %ifval275 = phi i64 [ %enum.i64135, %while.end69 ], [ %ifval274, %merge142 ], !dbg !217
  br label %merge12, !dbg !217

while.cond67:                                     ; preds = %merge96, %then59
  %self70 = load i64, ptr %self, align 8, !dbg !232
  %etag71 = call i64 @TokenKind.RParen(), !dbg !232
  %call72 = call i64 @Parser.check(i64 %self70, i64 %etag71), !dbg !232
  %not.cmp = icmp eq i64 %call72, 0, !dbg !232
  %not = zext i1 %not.cmp to i64, !dbg !232
  %and.l = trunc i64 %not to i1, !dbg !232
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !232

while.body68:                                     ; preds = %and.merge
  %arg_steps78 = load i64, ptr %arg_steps, align 8, !dbg !232
  %ge79 = icmp sge i64 %arg_steps78, 2048, !dbg !232
  %ge.i6480 = zext i1 %ge79 to i64, !dbg !232
  %cond81 = trunc i64 %ge.i6480 to i1, !dbg !232
  br i1 %cond81, label %then82, label %else83, !dbg !232

while.end69:                                      ; preds = %then106, %then82, %and.merge
  %self120 = load i64, ptr %self, align 8, !dbg !234
  %etag121 = call i64 @TokenKind.RParen(), !dbg !234
  %call122 = call i64 @Parser.expect_pos(i64 %self120, i64 %etag121), !dbg !234
  %rp = alloca i64, align 8, !dbg !234
  store i64 %call122, ptr %rp, align 8, !dbg !234
    #dbg_declare(ptr %rp, !200, !DIExpression(), !235)
  %struct123 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !233
  %expr124 = load ptr, ptr %expr, align 8, !dbg !233
  %v.i64125 = ptrtoint ptr %expr124 to i64, !dbg !233
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct123, i32 0, i32 0, !dbg !233
  store i64 %v.i64125, ptr %field126, align 8, !dbg !233
  %field127 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct123, i32 0, i32 1, !dbg !233
  store i64 %call63, ptr %field127, align 8, !dbg !233
  %args128 = load i64, ptr %args, align 8, !dbg !233
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct123, i32 0, i32 2, !dbg !233
  store i64 %args128, ptr %field129, align 8, !dbg !233
  %field130 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct123, i32 0, i32 3, !dbg !233
  store i64 %call122, ptr %field130, align 8, !dbg !233
  %call131 = call i64 @List.new(), !dbg !233
  %field132 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct123, i32 0, i32 4, !dbg !233
  store i64 %call131, ptr %field132, align 8, !dbg !233
  %struct.i64133 = ptrtoint ptr %struct123 to i64, !dbg !233
  %enum.ptr134 = call ptr @Expr.Call(i64 %struct.i64133), !dbg !233
  %enum.i64135 = ptrtoint ptr %enum.ptr134 to i64, !dbg !233
  store i64 %enum.i64135, ptr %expr, align 8, !dbg !233
  br label %merge61, !dbg !233

and.rhs:                                          ; preds = %while.cond67
  %self73 = load i64, ptr %self, align 8, !dbg !232
  %call74 = call i64 @Parser.at_end(i64 %self73), !dbg !232
  %not.cmp75 = icmp eq i64 %call74, 0, !dbg !232
  %not76 = zext i1 %not.cmp75 to i64, !dbg !232
  %and.r = trunc i64 %not76 to i1, !dbg !232
  br label %and.merge, !dbg !232

and.merge:                                        ; preds = %and.rhs, %while.cond67
  %and = phi i64 [ 0, %while.cond67 ], [ %not76, %and.rhs ], !dbg !232
  %cond77 = trunc i64 %and to i1, !dbg !232
  br i1 %cond77, label %while.body68, label %while.end69, !dbg !232

then82:                                           ; preds = %while.body68
  %self85 = load i64, ptr %self, align 8, !dbg !232
  %self86 = load i64, ptr %self, align 8, !dbg !232
  %call87 = call i64 @Parser.cur_pos(i64 %self86), !dbg !232
  %call88 = call i64 @Parser.error(i64 %self85, i64 %call87, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !232
  br label %while.end69, !dbg !236

else83:                                           ; preds = %while.body68
  br label %merge84, !dbg !236

merge84:                                          ; preds = %else83, %post.break89
  %ifval90 = phi i64 [ 0, %post.break89 ], [ 0, %else83 ], !dbg !236
  %args91 = load i64, ptr %args, align 8, !dbg !236
  %call92 = call i64 @List.len(i64 %args91), !dbg !236
  %gt = icmp sgt i64 %call92, 0, !dbg !236
  %gt.i64 = zext i1 %gt to i64, !dbg !236
  %cond93 = trunc i64 %gt.i64 to i1, !dbg !236
  br i1 %cond93, label %then94, label %else95, !dbg !236

post.break89:                                     ; No predecessors!
  br label %merge84, !dbg !236

then94:                                           ; preds = %merge84
  %self97 = load i64, ptr %self, align 8, !dbg !236
  %etag98 = call i64 @TokenKind.Comma(), !dbg !236
  %call99 = call i64 @Parser.expect(i64 %self97, i64 %etag98), !dbg !236
  %self100 = load i64, ptr %self, align 8, !dbg !236
  %call101 = call i64 @Parser.skip_newlines(i64 %self100), !dbg !236
  %self102 = load i64, ptr %self, align 8, !dbg !236
  %etag103 = call i64 @TokenKind.RParen(), !dbg !236
  %call104 = call i64 @Parser.check(i64 %self102, i64 %etag103), !dbg !236
  %cond105 = trunc i64 %call104 to i1, !dbg !236
  br i1 %cond105, label %then106, label %else107, !dbg !236

else95:                                           ; preds = %merge84
  br label %merge96, !dbg !237

merge96:                                          ; preds = %else95, %merge108
  %ifval111 = phi i64 [ %ifval110, %merge108 ], [ 0, %else95 ], !dbg !237
  %args112 = load i64, ptr %args, align 8, !dbg !237
  %self113 = load i64, ptr %self, align 8, !dbg !237
  %a.ptr114 = inttoptr i64 %self113 to ptr, !dbg !237
  %call115 = call ptr @Parser.parse_expr(ptr %a.ptr114), !dbg !237
  %r.nat116 = ptrtoint ptr %call115 to i64, !dbg !237
  %call117 = call i64 @List.push(i64 %args112, i64 %r.nat116), !dbg !237
  %self118 = load i64, ptr %self, align 8, !dbg !237
  %call119 = call i64 @Parser.skip_newlines(i64 %self118), !dbg !237
  %cur = load i64, ptr %arg_steps, align 8, !dbg !238
  %addaug = add i64 %cur, 1, !dbg !238
  store i64 %addaug, ptr %arg_steps, align 8, !dbg !238
  br label %while.cond67, !dbg !238

then106:                                          ; preds = %then94
  br label %while.end69, !dbg !237

else107:                                          ; preds = %then94
  br label %merge108, !dbg !237

merge108:                                         ; preds = %else107, %post.break109
  %ifval110 = phi i64 [ 0, %post.break109 ], [ 0, %else107 ], !dbg !237
  br label %merge96, !dbg !237

post.break109:                                    ; No predecessors!
  br label %merge108, !dbg !237

then140:                                          ; preds = %else60
  %self143 = load i64, ptr %self, align 8, !dbg !239
  %call144 = call i64 @Parser.advance_pos(i64 %self143), !dbg !239
  %lb = alloca i64, align 8, !dbg !239
  store i64 %call144, ptr %lb, align 8, !dbg !239
    #dbg_declare(ptr %lb, !201, !DIExpression(), !240)
  %self145 = load i64, ptr %self, align 8, !dbg !241
  %a.ptr146 = inttoptr i64 %self145 to ptr, !dbg !241
  %call147 = call ptr @Parser.parse_expr(ptr %a.ptr146), !dbg !241
  %r.nat148 = ptrtoint ptr %call147 to i64, !dbg !241
  %index = alloca i64, align 8, !dbg !241
  store i64 %r.nat148, ptr %index, align 8, !dbg !241
    #dbg_declare(ptr %index, !202, !DIExpression(), !242)
  %self149 = load i64, ptr %self, align 8, !dbg !243
  %etag150 = call i64 @TokenKind.RBracket(), !dbg !243
  %call151 = call i64 @Parser.expect_pos(i64 %self149, i64 %etag150), !dbg !243
  %rb = alloca i64, align 8, !dbg !243
  store i64 %call151, ptr %rb, align 8, !dbg !243
    #dbg_declare(ptr %rb, !203, !DIExpression(), !244)
  %struct152 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !245
  %expr153 = load ptr, ptr %expr, align 8, !dbg !245
  %v.i64154 = ptrtoint ptr %expr153 to i64, !dbg !245
  %field155 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct152, i32 0, i32 0, !dbg !245
  store i64 %v.i64154, ptr %field155, align 8, !dbg !245
  %field156 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct152, i32 0, i32 1, !dbg !245
  store i64 %call144, ptr %field156, align 8, !dbg !245
  %field157 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct152, i32 0, i32 2, !dbg !245
  store i64 %r.nat148, ptr %field157, align 8, !dbg !245
  %field158 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct152, i32 0, i32 3, !dbg !245
  store i64 %call151, ptr %field158, align 8, !dbg !245
  %struct.i64159 = ptrtoint ptr %struct152 to i64, !dbg !245
  %enum.ptr160 = call ptr @Expr.Index(i64 %struct.i64159), !dbg !245
  %enum.i64161 = ptrtoint ptr %enum.ptr160 to i64, !dbg !245
  store i64 %enum.i64161, ptr %expr, align 8, !dbg !245
  br label %merge142, !dbg !245

else141:                                          ; preds = %else60
  %self162 = load i64, ptr %self, align 8, !dbg !245
  %etag163 = call i64 @TokenKind.Question2(), !dbg !245
  %call164 = call i64 @Parser.check(i64 %self162, i64 %etag163), !dbg !245
  %cond165 = trunc i64 %call164 to i1, !dbg !245
  br i1 %cond165, label %then166, label %else167, !dbg !245

merge142:                                         ; preds = %merge168, %then140
  %ifval274 = phi i64 [ %enum.i64161, %then140 ], [ %ifval273, %merge168 ], !dbg !217
  br label %merge61, !dbg !217

then166:                                          ; preds = %else141
  %self169 = load i64, ptr %self, align 8, !dbg !246
  %call170 = call i64 @Parser.advance_pos(i64 %self169), !dbg !246
  %q_pos = alloca i64, align 8, !dbg !246
  store i64 %call170, ptr %q_pos, align 8, !dbg !246
    #dbg_declare(ptr %q_pos, !204, !DIExpression(), !247)
  %self171 = load i64, ptr %self, align 8, !dbg !246
  %etag172 = call i64 @TokenKind.Newline(), !dbg !246
  %call173 = call i64 @Parser.check(i64 %self171, i64 %etag172), !dbg !246
  %or.l = trunc i64 %call173 to i1, !dbg !246
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !246

else167:                                          ; preds = %else141
  %self254 = load i64, ptr %self, align 8, !dbg !248
  %etag255 = call i64 @TokenKind.KwAwait(), !dbg !248
  %call256 = call i64 @Parser.check(i64 %self254, i64 %etag255), !dbg !248
  %cond257 = trunc i64 %call256 to i1, !dbg !248
  br i1 %cond257, label %then258, label %else259, !dbg !248

merge168:                                         ; preds = %merge260, %merge208
  %ifval273 = phi i64 [ %ifval253, %merge208 ], [ %ifval272, %merge260 ], !dbg !217
  br label %merge142, !dbg !217

or.rhs:                                           ; preds = %then166
  %self174 = load i64, ptr %self, align 8, !dbg !246
  %etag175 = call i64 @TokenKind.RBrace(), !dbg !246
  %call176 = call i64 @Parser.check(i64 %self174, i64 %etag175), !dbg !246
  br label %or.merge, !dbg !246

or.merge:                                         ; preds = %or.rhs, %then166
  %or = phi i64 [ 1, %then166 ], [ %call176, %or.rhs ], !dbg !246
  %or.l177 = trunc i64 %or to i1, !dbg !246
  br i1 %or.l177, label %or.merge179, label %or.rhs178, !dbg !246

or.rhs178:                                        ; preds = %or.merge
  %self180 = load i64, ptr %self, align 8, !dbg !246
  %etag181 = call i64 @TokenKind.RParen(), !dbg !246
  %call182 = call i64 @Parser.check(i64 %self180, i64 %etag181), !dbg !246
  br label %or.merge179, !dbg !246

or.merge179:                                      ; preds = %or.rhs178, %or.merge
  %or183 = phi i64 [ 1, %or.merge ], [ %call182, %or.rhs178 ], !dbg !246
  %or.l184 = trunc i64 %or183 to i1, !dbg !246
  br i1 %or.l184, label %or.merge186, label %or.rhs185, !dbg !246

or.rhs185:                                        ; preds = %or.merge179
  %self187 = load i64, ptr %self, align 8, !dbg !246
  %etag188 = call i64 @TokenKind.RBracket(), !dbg !246
  %call189 = call i64 @Parser.check(i64 %self187, i64 %etag188), !dbg !246
  br label %or.merge186, !dbg !246

or.merge186:                                      ; preds = %or.rhs185, %or.merge179
  %or190 = phi i64 [ 1, %or.merge179 ], [ %call189, %or.rhs185 ], !dbg !246
  %or.l191 = trunc i64 %or190 to i1, !dbg !246
  br i1 %or.l191, label %or.merge193, label %or.rhs192, !dbg !246

or.rhs192:                                        ; preds = %or.merge186
  %self194 = load i64, ptr %self, align 8, !dbg !246
  %etag195 = call i64 @TokenKind.Comma(), !dbg !246
  %call196 = call i64 @Parser.check(i64 %self194, i64 %etag195), !dbg !246
  br label %or.merge193, !dbg !246

or.merge193:                                      ; preds = %or.rhs192, %or.merge186
  %or197 = phi i64 [ 1, %or.merge186 ], [ %call196, %or.rhs192 ], !dbg !246
  %or.l198 = trunc i64 %or197 to i1, !dbg !246
  br i1 %or.l198, label %or.merge200, label %or.rhs199, !dbg !246

or.rhs199:                                        ; preds = %or.merge193
  %self201 = load i64, ptr %self, align 8, !dbg !246
  %etag202 = call i64 @TokenKind.EOF(), !dbg !246
  %call203 = call i64 @Parser.check(i64 %self201, i64 %etag202), !dbg !246
  br label %or.merge200, !dbg !246

or.merge200:                                      ; preds = %or.rhs199, %or.merge193
  %or204 = phi i64 [ 1, %or.merge193 ], [ %call203, %or.rhs199 ], !dbg !246
  %cond205 = trunc i64 %or204 to i1, !dbg !246
  br i1 %cond205, label %then206, label %else207, !dbg !246

then206:                                          ; preds = %or.merge200
  %struct209 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !249
  %expr210 = load ptr, ptr %expr, align 8, !dbg !249
  %v.i64211 = ptrtoint ptr %expr210 to i64, !dbg !249
  %field212 = getelementptr inbounds nuw { i64, i64 }, ptr %struct209, i32 0, i32 0, !dbg !249
  store i64 %v.i64211, ptr %field212, align 8, !dbg !249
  %field213 = getelementptr inbounds nuw { i64, i64 }, ptr %struct209, i32 0, i32 1, !dbg !249
  store i64 %call170, ptr %field213, align 8, !dbg !249
  %struct.i64214 = ptrtoint ptr %struct209 to i64, !dbg !249
  %enum.ptr215 = call ptr @Expr.Propagate(i64 %struct.i64214), !dbg !249
  %enum.i64216 = ptrtoint ptr %enum.ptr215 to i64, !dbg !249
  store i64 %enum.i64216, ptr %expr, align 8, !dbg !249
  br label %merge208, !dbg !249

else207:                                          ; preds = %or.merge200
  %self217 = load i64, ptr %self, align 8, !dbg !249
  %etag218 = call i64 @TokenKind.LBrace(), !dbg !249
  %call219 = call i64 @Parser.check(i64 %self217, i64 %etag218), !dbg !249
  %cond220 = trunc i64 %call219 to i1, !dbg !249
  br i1 %cond220, label %then221, label %else222, !dbg !249

merge208:                                         ; preds = %merge223, %then206
  %ifval253 = phi i64 [ %enum.i64216, %then206 ], [ %ifval252, %merge223 ], !dbg !248
  br label %merge168, !dbg !248

then221:                                          ; preds = %else207
  %self224 = load i64, ptr %self, align 8, !dbg !250
  %call225 = call i64 @Parser.parse_block(i64 %self224), !dbg !250
  %blk = alloca i64, align 8, !dbg !250
  store i64 %call225, ptr %blk, align 8, !dbg !250
    #dbg_declare(ptr %blk, !205, !DIExpression(), !251)
  %struct226 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !252
  %expr227 = load ptr, ptr %expr, align 8, !dbg !252
  %v.i64228 = ptrtoint ptr %expr227 to i64, !dbg !252
  %field229 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct226, i32 0, i32 0, !dbg !252
  store i64 %v.i64228, ptr %field229, align 8, !dbg !252
  %field230 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct226, i32 0, i32 1, !dbg !252
  store i64 %call170, ptr %field230, align 8, !dbg !252
  %field231 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct226, i32 0, i32 2, !dbg !252
  store i64 0, ptr %field231, align 8, !dbg !252
  %enum.ptr232 = call ptr @Expr.Block(i64 %call225), !dbg !252
  %enum.i64233 = ptrtoint ptr %enum.ptr232 to i64, !dbg !252
  %field234 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct226, i32 0, i32 3, !dbg !252
  store i64 %enum.i64233, ptr %field234, align 8, !dbg !252
  %struct.i64235 = ptrtoint ptr %struct226 to i64, !dbg !252
  %enum.ptr236 = call ptr @Expr.Fallback(i64 %struct.i64235), !dbg !252
  %enum.i64237 = ptrtoint ptr %enum.ptr236 to i64, !dbg !252
  store i64 %enum.i64237, ptr %expr, align 8, !dbg !252
  br label %merge223, !dbg !252

else222:                                          ; preds = %else207
  %struct238 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !248
  %expr239 = load ptr, ptr %expr, align 8, !dbg !248
  %v.i64240 = ptrtoint ptr %expr239 to i64, !dbg !248
  %field241 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct238, i32 0, i32 0, !dbg !248
  store i64 %v.i64240, ptr %field241, align 8, !dbg !248
  %field242 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct238, i32 0, i32 1, !dbg !248
  store i64 %call170, ptr %field242, align 8, !dbg !248
  %field243 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct238, i32 0, i32 2, !dbg !248
  store i64 0, ptr %field243, align 8, !dbg !248
  %self244 = load i64, ptr %self, align 8, !dbg !248
  %a.ptr245 = inttoptr i64 %self244 to ptr, !dbg !248
  %call246 = call ptr @Parser.parse_unary(ptr %a.ptr245), !dbg !248
  %r.nat247 = ptrtoint ptr %call246 to i64, !dbg !248
  %field248 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct238, i32 0, i32 3, !dbg !248
  store i64 %r.nat247, ptr %field248, align 8, !dbg !248
  %struct.i64249 = ptrtoint ptr %struct238 to i64, !dbg !248
  %enum.ptr250 = call ptr @Expr.Fallback(i64 %struct.i64249), !dbg !248
  %enum.i64251 = ptrtoint ptr %enum.ptr250 to i64, !dbg !248
  store i64 %enum.i64251, ptr %expr, align 8, !dbg !248
  br label %merge223, !dbg !248

merge223:                                         ; preds = %else222, %then221
  %ifval252 = phi i64 [ %enum.i64237, %then221 ], [ %enum.i64251, %else222 ], !dbg !248
  br label %merge208, !dbg !248

then258:                                          ; preds = %else167
  %self261 = load i64, ptr %self, align 8, !dbg !253
  %call262 = call i64 @Parser.advance_pos(i64 %self261), !dbg !253
  %aw_pos = alloca i64, align 8, !dbg !253
  store i64 %call262, ptr %aw_pos, align 8, !dbg !253
    #dbg_declare(ptr %aw_pos, !206, !DIExpression(), !254)
  %struct263 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !255
  %expr264 = load ptr, ptr %expr, align 8, !dbg !255
  %v.i64265 = ptrtoint ptr %expr264 to i64, !dbg !255
  %field266 = getelementptr inbounds nuw { i64, i64 }, ptr %struct263, i32 0, i32 0, !dbg !255
  store i64 %v.i64265, ptr %field266, align 8, !dbg !255
  %field267 = getelementptr inbounds nuw { i64, i64 }, ptr %struct263, i32 0, i32 1, !dbg !255
  store i64 %call262, ptr %field267, align 8, !dbg !255
  %struct.i64268 = ptrtoint ptr %struct263 to i64, !dbg !255
  %enum.ptr269 = call ptr @Expr.Await(i64 %struct.i64268), !dbg !255
  %enum.i64270 = ptrtoint ptr %enum.ptr269 to i64, !dbg !255
  store i64 %enum.i64270, ptr %expr, align 8, !dbg !255
  br label %merge260, !dbg !255

else259:                                          ; preds = %else167
  br label %while.end, !dbg !217

merge260:                                         ; preds = %post.break271, %then258
  %ifval272 = phi i64 [ %enum.i64270, %then258 ], [ 0, %post.break271 ], !dbg !217
  br label %merge168, !dbg !217

post.break271:                                    ; No predecessors!
  br label %merge260, !dbg !217
}

define i64 @Parser.parse_primary(ptr %0) !dbg !256 {
entry:
  %self = alloca ptr, align 8, !dbg !212
  store ptr %0, ptr %self, align 8, !dbg !212
  %self1 = load i64, ptr %self, align 8, !dbg !262
  %call = call i64 @Parser.cur_pos(i64 %self1), !dbg !262
  %pos = alloca i64, align 8, !dbg !262
  store i64 %call, ptr %pos, align 8, !dbg !262
    #dbg_declare(ptr %pos, !258, !DIExpression(), !263)
  %self2 = load i64, ptr %self, align 8, !dbg !262
  %etag = call i64 @TokenKind.IntLit(), !dbg !262
  %call3 = call i64 @Parser.check(i64 %self2, i64 %etag), !dbg !262
  %cond = trunc i64 %call3 to i1, !dbg !262
  br i1 %cond, label %then, label %else, !dbg !262

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !264
  %self4 = load i64, ptr %self, align 8, !dbg !264
  %call5 = call i64 @Parser.advance_lexeme(i64 %self4), !dbg !264
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !264
  store i64 %call5, ptr %field, align 8, !dbg !264
  %field6 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !264
  store i64 %call, ptr %field6, align 8, !dbg !264
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !264
  %enum.ptr = call ptr @Expr.IntLit(i64 %struct.i64), !dbg !264
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !264
  ret i64 %enum.i64, !dbg !264

else:                                             ; preds = %entry
  br label %merge, !dbg !264

merge:                                            ; preds = %else
  %self7 = load i64, ptr %self, align 8, !dbg !264
  %etag8 = call i64 @TokenKind.FloatLit(), !dbg !264
  %call9 = call i64 @Parser.check(i64 %self7, i64 %etag8), !dbg !264
  %cond10 = trunc i64 %call9 to i1, !dbg !264
  br i1 %cond10, label %then11, label %else12, !dbg !264

then11:                                           ; preds = %merge
  %struct14 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !265
  %self15 = load i64, ptr %self, align 8, !dbg !265
  %call16 = call i64 @Parser.advance_lexeme(i64 %self15), !dbg !265
  %field17 = getelementptr inbounds nuw { i64, i64 }, ptr %struct14, i32 0, i32 0, !dbg !265
  store i64 %call16, ptr %field17, align 8, !dbg !265
  %field18 = getelementptr inbounds nuw { i64, i64 }, ptr %struct14, i32 0, i32 1, !dbg !265
  store i64 %call, ptr %field18, align 8, !dbg !265
  %struct.i6419 = ptrtoint ptr %struct14 to i64, !dbg !265
  %enum.ptr20 = call ptr @Expr.FloatLit(i64 %struct.i6419), !dbg !265
  %enum.i6421 = ptrtoint ptr %enum.ptr20 to i64, !dbg !265
  ret i64 %enum.i6421, !dbg !265

else12:                                           ; preds = %merge
  br label %merge13, !dbg !265

merge13:                                          ; preds = %else12
  %self22 = load i64, ptr %self, align 8, !dbg !265
  %etag23 = call i64 @TokenKind.StringLit(), !dbg !265
  %call24 = call i64 @Parser.check(i64 %self22, i64 %etag23), !dbg !265
  %cond25 = trunc i64 %call24 to i1, !dbg !265
  br i1 %cond25, label %then26, label %else27, !dbg !265

then26:                                           ; preds = %merge13
  %struct29 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !266
  %self30 = load i64, ptr %self, align 8, !dbg !266
  %call31 = call i64 @Parser.advance_lexeme(i64 %self30), !dbg !266
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct29, i32 0, i32 0, !dbg !266
  store i64 %call31, ptr %field32, align 8, !dbg !266
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct29, i32 0, i32 1, !dbg !266
  store i64 %call, ptr %field33, align 8, !dbg !266
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct29, i32 0, i32 2, !dbg !266
  store i64 0, ptr %field34, align 8, !dbg !266
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct29, i32 0, i32 3, !dbg !266
  store i64 0, ptr %field35, align 8, !dbg !266
  %struct.i6436 = ptrtoint ptr %struct29 to i64, !dbg !266
  %enum.ptr37 = call ptr @Expr.StringLit(i64 %struct.i6436), !dbg !266
  %enum.i6438 = ptrtoint ptr %enum.ptr37 to i64, !dbg !266
  ret i64 %enum.i6438, !dbg !266

else27:                                           ; preds = %merge13
  br label %merge28, !dbg !266

merge28:                                          ; preds = %else27
  %self39 = load i64, ptr %self, align 8, !dbg !266
  %etag40 = call i64 @TokenKind.RawStringLit(), !dbg !266
  %call41 = call i64 @Parser.check(i64 %self39, i64 %etag40), !dbg !266
  %cond42 = trunc i64 %call41 to i1, !dbg !266
  br i1 %cond42, label %then43, label %else44, !dbg !266

then43:                                           ; preds = %merge28
  %struct46 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !267
  %self47 = load i64, ptr %self, align 8, !dbg !267
  %call48 = call i64 @Parser.advance_lexeme(i64 %self47), !dbg !267
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct46, i32 0, i32 0, !dbg !267
  store i64 %call48, ptr %field49, align 8, !dbg !267
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct46, i32 0, i32 1, !dbg !267
  store i64 %call, ptr %field50, align 8, !dbg !267
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct46, i32 0, i32 2, !dbg !267
  store i64 1, ptr %field51, align 8, !dbg !267
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct46, i32 0, i32 3, !dbg !267
  store i64 0, ptr %field52, align 8, !dbg !267
  %struct.i6453 = ptrtoint ptr %struct46 to i64, !dbg !267
  %enum.ptr54 = call ptr @Expr.StringLit(i64 %struct.i6453), !dbg !267
  %enum.i6455 = ptrtoint ptr %enum.ptr54 to i64, !dbg !267
  ret i64 %enum.i6455, !dbg !267

else44:                                           ; preds = %merge28
  br label %merge45, !dbg !267

merge45:                                          ; preds = %else44
  %self56 = load i64, ptr %self, align 8, !dbg !267
  %etag57 = call i64 @TokenKind.MultiLineStringLit(), !dbg !267
  %call58 = call i64 @Parser.check(i64 %self56, i64 %etag57), !dbg !267
  %cond59 = trunc i64 %call58 to i1, !dbg !267
  br i1 %cond59, label %then60, label %else61, !dbg !267

then60:                                           ; preds = %merge45
  %struct63 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !268
  %self64 = load i64, ptr %self, align 8, !dbg !268
  %call65 = call i64 @Parser.advance_lexeme(i64 %self64), !dbg !268
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct63, i32 0, i32 0, !dbg !268
  store i64 %call65, ptr %field66, align 8, !dbg !268
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct63, i32 0, i32 1, !dbg !268
  store i64 %call, ptr %field67, align 8, !dbg !268
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct63, i32 0, i32 2, !dbg !268
  store i64 0, ptr %field68, align 8, !dbg !268
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct63, i32 0, i32 3, !dbg !268
  store i64 1, ptr %field69, align 8, !dbg !268
  %struct.i6470 = ptrtoint ptr %struct63 to i64, !dbg !268
  %enum.ptr71 = call ptr @Expr.StringLit(i64 %struct.i6470), !dbg !268
  %enum.i6472 = ptrtoint ptr %enum.ptr71 to i64, !dbg !268
  ret i64 %enum.i6472, !dbg !268

else61:                                           ; preds = %merge45
  br label %merge62, !dbg !268

merge62:                                          ; preds = %else61
  %self73 = load i64, ptr %self, align 8, !dbg !268
  %etag74 = call i64 @TokenKind.MultiLineRawStringLit(), !dbg !268
  %call75 = call i64 @Parser.check(i64 %self73, i64 %etag74), !dbg !268
  %cond76 = trunc i64 %call75 to i1, !dbg !268
  br i1 %cond76, label %then77, label %else78, !dbg !268

then77:                                           ; preds = %merge62
  %struct80 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !269
  %self81 = load i64, ptr %self, align 8, !dbg !269
  %call82 = call i64 @Parser.advance_lexeme(i64 %self81), !dbg !269
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct80, i32 0, i32 0, !dbg !269
  store i64 %call82, ptr %field83, align 8, !dbg !269
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct80, i32 0, i32 1, !dbg !269
  store i64 %call, ptr %field84, align 8, !dbg !269
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct80, i32 0, i32 2, !dbg !269
  store i64 1, ptr %field85, align 8, !dbg !269
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct80, i32 0, i32 3, !dbg !269
  store i64 1, ptr %field86, align 8, !dbg !269
  %struct.i6487 = ptrtoint ptr %struct80 to i64, !dbg !269
  %enum.ptr88 = call ptr @Expr.StringLit(i64 %struct.i6487), !dbg !269
  %enum.i6489 = ptrtoint ptr %enum.ptr88 to i64, !dbg !269
  ret i64 %enum.i6489, !dbg !269

else78:                                           ; preds = %merge62
  br label %merge79, !dbg !269

merge79:                                          ; preds = %else78
  %self90 = load i64, ptr %self, align 8, !dbg !269
  %etag91 = call i64 @TokenKind.KwTrue(), !dbg !269
  %call92 = call i64 @Parser.check(i64 %self90, i64 %etag91), !dbg !269
  %cond93 = trunc i64 %call92 to i1, !dbg !269
  br i1 %cond93, label %then94, label %else95, !dbg !269

then94:                                           ; preds = %merge79
  %self97 = load i64, ptr %self, align 8, !dbg !269
  %call98 = call i64 @Parser.advance(i64 %self97), !dbg !269
  %struct99 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !270
  %field100 = getelementptr inbounds nuw { i64, i64 }, ptr %struct99, i32 0, i32 0, !dbg !270
  store i64 1, ptr %field100, align 8, !dbg !270
  %field101 = getelementptr inbounds nuw { i64, i64 }, ptr %struct99, i32 0, i32 1, !dbg !270
  store i64 %call, ptr %field101, align 8, !dbg !270
  %struct.i64102 = ptrtoint ptr %struct99 to i64, !dbg !270
  %enum.ptr103 = call ptr @Expr.BoolLit(i64 %struct.i64102), !dbg !270
  %enum.i64104 = ptrtoint ptr %enum.ptr103 to i64, !dbg !270
  ret i64 %enum.i64104, !dbg !270

else95:                                           ; preds = %merge79
  br label %merge96, !dbg !270

merge96:                                          ; preds = %else95
  %self105 = load i64, ptr %self, align 8, !dbg !270
  %etag106 = call i64 @TokenKind.KwFalse(), !dbg !270
  %call107 = call i64 @Parser.check(i64 %self105, i64 %etag106), !dbg !270
  %cond108 = trunc i64 %call107 to i1, !dbg !270
  br i1 %cond108, label %then109, label %else110, !dbg !270

then109:                                          ; preds = %merge96
  %self112 = load i64, ptr %self, align 8, !dbg !270
  %call113 = call i64 @Parser.advance(i64 %self112), !dbg !270
  %struct114 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !271
  %field115 = getelementptr inbounds nuw { i64, i64 }, ptr %struct114, i32 0, i32 0, !dbg !271
  store i64 0, ptr %field115, align 8, !dbg !271
  %field116 = getelementptr inbounds nuw { i64, i64 }, ptr %struct114, i32 0, i32 1, !dbg !271
  store i64 %call, ptr %field116, align 8, !dbg !271
  %struct.i64117 = ptrtoint ptr %struct114 to i64, !dbg !271
  %enum.ptr118 = call ptr @Expr.BoolLit(i64 %struct.i64117), !dbg !271
  %enum.i64119 = ptrtoint ptr %enum.ptr118 to i64, !dbg !271
  ret i64 %enum.i64119, !dbg !271

else110:                                          ; preds = %merge96
  br label %merge111, !dbg !271

merge111:                                         ; preds = %else110
  %self120 = load i64, ptr %self, align 8, !dbg !271
  %etag121 = call i64 @TokenKind.KwUndefined(), !dbg !271
  %call122 = call i64 @Parser.check(i64 %self120, i64 %etag121), !dbg !271
  %cond123 = trunc i64 %call122 to i1, !dbg !271
  br i1 %cond123, label %then124, label %else125, !dbg !271

then124:                                          ; preds = %merge111
  %self127 = load i64, ptr %self, align 8, !dbg !271
  %call128 = call i64 @Parser.advance(i64 %self127), !dbg !271
  %struct129 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !272
  %field130 = getelementptr inbounds nuw { i64, i64 }, ptr %struct129, i32 0, i32 0, !dbg !272
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field130, align 8, !dbg !272
  %field131 = getelementptr inbounds nuw { i64, i64 }, ptr %struct129, i32 0, i32 1, !dbg !272
  store i64 %call, ptr %field131, align 8, !dbg !272
  %struct.i64132 = ptrtoint ptr %struct129 to i64, !dbg !272
  %enum.ptr133 = call ptr @Expr.Ident(i64 %struct.i64132), !dbg !272
  %enum.i64134 = ptrtoint ptr %enum.ptr133 to i64, !dbg !272
  ret i64 %enum.i64134, !dbg !272

else125:                                          ; preds = %merge111
  br label %merge126, !dbg !272

merge126:                                         ; preds = %else125
  %self135 = load i64, ptr %self, align 8, !dbg !272
  %etag136 = call i64 @TokenKind.KwSelf(), !dbg !272
  %call137 = call i64 @Parser.check(i64 %self135, i64 %etag136), !dbg !272
  %cond138 = trunc i64 %call137 to i1, !dbg !272
  br i1 %cond138, label %then139, label %else140, !dbg !272

then139:                                          ; preds = %merge126
  %self142 = load i64, ptr %self, align 8, !dbg !272
  %call143 = call i64 @Parser.advance(i64 %self142), !dbg !272
  %struct144 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !273
  %field145 = getelementptr inbounds nuw { i64, i64 }, ptr %struct144, i32 0, i32 0, !dbg !273
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field145, align 8, !dbg !273
  %field146 = getelementptr inbounds nuw { i64, i64 }, ptr %struct144, i32 0, i32 1, !dbg !273
  store i64 %call, ptr %field146, align 8, !dbg !273
  %struct.i64147 = ptrtoint ptr %struct144 to i64, !dbg !273
  %enum.ptr148 = call ptr @Expr.Ident(i64 %struct.i64147), !dbg !273
  %enum.i64149 = ptrtoint ptr %enum.ptr148 to i64, !dbg !273
  ret i64 %enum.i64149, !dbg !273

else140:                                          ; preds = %merge126
  br label %merge141, !dbg !273

merge141:                                         ; preds = %else140
  %self150 = load i64, ptr %self, align 8, !dbg !273
  %etag151 = call i64 @TokenKind.Ident(), !dbg !273
  %call152 = call i64 @Parser.check(i64 %self150, i64 %etag151), !dbg !273
  %cond153 = trunc i64 %call152 to i1, !dbg !273
  br i1 %cond153, label %then154, label %else155, !dbg !273

then154:                                          ; preds = %merge141
  %self157 = load i64, ptr %self, align 8, !dbg !274
  %call158 = call i64 @Parser.advance_lexeme(i64 %self157), !dbg !274
  %name = alloca i64, align 8, !dbg !274
  store i64 %call158, ptr %name, align 8, !dbg !274
    #dbg_declare(ptr %name, !259, !DIExpression(), !275)
  %self159 = load i64, ptr %self, align 8, !dbg !274
  %a.ptr = inttoptr i64 %self159 to ptr, !dbg !274
  %a.ptr160 = inttoptr i64 %call158 to ptr, !dbg !274
  call void @Parser.maybe_consume_expr_type_args(ptr %a.ptr, ptr %a.ptr160), !dbg !274
  %self161 = load i64, ptr %self, align 8, !dbg !274
  %etag162 = call i64 @TokenKind.LBrace(), !dbg !274
  %call163 = call i64 @Parser.check(i64 %self161, i64 %etag162), !dbg !274
  %and.l = trunc i64 %call163 to i1, !dbg !274
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !274

else155:                                          ; preds = %merge141
  br label %merge156, !dbg !276

merge156:                                         ; preds = %else155
  %self182 = load i64, ptr %self, align 8, !dbg !276
  %etag183 = call i64 @TokenKind.LParen(), !dbg !276
  %call184 = call i64 @Parser.check(i64 %self182, i64 %etag183), !dbg !276
  %cond185 = trunc i64 %call184 to i1, !dbg !276
  br i1 %cond185, label %then186, label %else187, !dbg !276

and.rhs:                                          ; preds = %then154
  %self164 = load i64, ptr %self, align 8, !dbg !274
  %a.ptr165 = inttoptr i64 %self164 to ptr, !dbg !274
  %call166 = call i1 @Parser.looks_like_struct_literal_body(ptr %a.ptr165), !dbg !274
  %p.nat = zext i1 %call166 to i64, !dbg !274
  %and.r = trunc i64 %p.nat to i1, !dbg !274
  br label %and.merge, !dbg !274

and.merge:                                        ; preds = %and.rhs, %then154
  %and = phi i64 [ 0, %then154 ], [ %p.nat, %and.rhs ], !dbg !274
  %cond167 = trunc i64 %and to i1, !dbg !274
  br i1 %cond167, label %then168, label %else169, !dbg !274

then168:                                          ; preds = %and.merge
  %self171 = load i64, ptr %self, align 8, !dbg !277
  %a.ptr172 = inttoptr i64 %self171 to ptr, !dbg !277
  %a.ptr173 = inttoptr i64 %call158 to ptr, !dbg !277
  %a.ptr174 = inttoptr i64 %call to ptr, !dbg !277
  %call175 = call i64 @Parser.parse_struct_literal(ptr %a.ptr172, ptr %a.ptr173, ptr %a.ptr174), !dbg !277
  ret i64 %call175, !dbg !277

else169:                                          ; preds = %and.merge
  br label %merge170, !dbg !277

merge170:                                         ; preds = %else169
  %struct176 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !276
  %field177 = getelementptr inbounds nuw { i64, i64 }, ptr %struct176, i32 0, i32 0, !dbg !276
  store i64 %call158, ptr %field177, align 8, !dbg !276
  %field178 = getelementptr inbounds nuw { i64, i64 }, ptr %struct176, i32 0, i32 1, !dbg !276
  store i64 %call, ptr %field178, align 8, !dbg !276
  %struct.i64179 = ptrtoint ptr %struct176 to i64, !dbg !276
  %enum.ptr180 = call ptr @Expr.Ident(i64 %struct.i64179), !dbg !276
  %enum.i64181 = ptrtoint ptr %enum.ptr180 to i64, !dbg !276
  ret i64 %enum.i64181, !dbg !276

then186:                                          ; preds = %merge156
  %self189 = load i64, ptr %self, align 8, !dbg !276
  %call190 = call i64 @Parser.advance(i64 %self189), !dbg !276
  %self191 = load i64, ptr %self, align 8, !dbg !276
  %call192 = call i64 @Parser.skip_newlines(i64 %self191), !dbg !276
  %self193 = load i64, ptr %self, align 8, !dbg !278
  %a.ptr194 = inttoptr i64 %self193 to ptr, !dbg !278
  %call195 = call ptr @Parser.parse_expr(ptr %a.ptr194), !dbg !278
  %r.nat = ptrtoint ptr %call195 to i64, !dbg !278
  %inner = alloca i64, align 8, !dbg !278
  store i64 %r.nat, ptr %inner, align 8, !dbg !278
    #dbg_declare(ptr %inner, !260, !DIExpression(), !279)
  %self196 = load i64, ptr %self, align 8, !dbg !278
  %call197 = call i64 @Parser.skip_newlines(i64 %self196), !dbg !278
  %self198 = load i64, ptr %self, align 8, !dbg !278
  %etag199 = call i64 @TokenKind.RParen(), !dbg !278
  %call200 = call i64 @Parser.expect(i64 %self198, i64 %etag199), !dbg !278
  ret i64 %r.nat, !dbg !280

else187:                                          ; preds = %merge156
  br label %merge188, !dbg !280

merge188:                                         ; preds = %else187
  %self201 = load i64, ptr %self, align 8, !dbg !280
  %etag202 = call i64 @TokenKind.LBracket(), !dbg !280
  %call203 = call i64 @Parser.check(i64 %self201, i64 %etag202), !dbg !280
  %cond204 = trunc i64 %call203 to i1, !dbg !280
  br i1 %cond204, label %then205, label %else206, !dbg !280

then205:                                          ; preds = %merge188
  %self208 = load i64, ptr %self, align 8, !dbg !281
  %a.ptr209 = inttoptr i64 %self208 to ptr, !dbg !281
  %call210 = call i64 @Parser.parse_array_literal(ptr %a.ptr209), !dbg !281
  ret i64 %call210, !dbg !281

else206:                                          ; preds = %merge188
  br label %merge207, !dbg !281

merge207:                                         ; preds = %else206
  %self211 = load i64, ptr %self, align 8, !dbg !281
  %etag212 = call i64 @TokenKind.KwIf(), !dbg !281
  %call213 = call i64 @Parser.check(i64 %self211, i64 %etag212), !dbg !281
  %cond214 = trunc i64 %call213 to i1, !dbg !281
  br i1 %cond214, label %then215, label %else216, !dbg !281

then215:                                          ; preds = %merge207
  %self218 = load i64, ptr %self, align 8, !dbg !282
  %a.ptr219 = inttoptr i64 %self218 to ptr, !dbg !282
  %call220 = call i64 @Parser.parse_if_expr(ptr %a.ptr219), !dbg !282
  ret i64 %call220, !dbg !282

else216:                                          ; preds = %merge207
  br label %merge217, !dbg !282

merge217:                                         ; preds = %else216
  %self221 = load i64, ptr %self, align 8, !dbg !282
  %etag222 = call i64 @TokenKind.KwMatch(), !dbg !282
  %call223 = call i64 @Parser.check(i64 %self221, i64 %etag222), !dbg !282
  %cond224 = trunc i64 %call223 to i1, !dbg !282
  br i1 %cond224, label %then225, label %else226, !dbg !282

then225:                                          ; preds = %merge217
  %self228 = load i64, ptr %self, align 8, !dbg !283
  %a.ptr229 = inttoptr i64 %self228 to ptr, !dbg !283
  %call230 = call i64 @Parser.parse_match_expr(ptr %a.ptr229), !dbg !283
  ret i64 %call230, !dbg !283

else226:                                          ; preds = %merge217
  br label %merge227, !dbg !283

merge227:                                         ; preds = %else226
  %self231 = load i64, ptr %self, align 8, !dbg !283
  %etag232 = call i64 @TokenKind.KwUnsafe(), !dbg !283
  %call233 = call i64 @Parser.check(i64 %self231, i64 %etag232), !dbg !283
  %cond234 = trunc i64 %call233 to i1, !dbg !283
  br i1 %cond234, label %then235, label %else236, !dbg !283

then235:                                          ; preds = %merge227
  %self238 = load i64, ptr %self, align 8, !dbg !284
  %a.ptr239 = inttoptr i64 %self238 to ptr, !dbg !284
  %call240 = call i64 @Parser.parse_unsafe_expr(ptr %a.ptr239), !dbg !284
  ret i64 %call240, !dbg !284

else236:                                          ; preds = %merge227
  br label %merge237, !dbg !284

merge237:                                         ; preds = %else236
  %self241 = load i64, ptr %self, align 8, !dbg !284
  %etag242 = call i64 @TokenKind.Pipe(), !dbg !284
  %call243 = call i64 @Parser.check(i64 %self241, i64 %etag242), !dbg !284
  %cond244 = trunc i64 %call243 to i1, !dbg !284
  br i1 %cond244, label %then245, label %else246, !dbg !284

then245:                                          ; preds = %merge237
  %self248 = load i64, ptr %self, align 8, !dbg !285
  %a.ptr249 = inttoptr i64 %self248 to ptr, !dbg !285
  %call250 = call i64 @Parser.parse_closure(ptr %a.ptr249), !dbg !285
  ret i64 %call250, !dbg !285

else246:                                          ; preds = %merge237
  br label %merge247, !dbg !285

merge247:                                         ; preds = %else246
  %self251 = load i64, ptr %self, align 8, !dbg !285
  %etag252 = call i64 @TokenKind.DotDotDot(), !dbg !285
  %call253 = call i64 @Parser.check(i64 %self251, i64 %etag252), !dbg !285
  %cond254 = trunc i64 %call253 to i1, !dbg !285
  br i1 %cond254, label %then255, label %else256, !dbg !285

then255:                                          ; preds = %merge247
  %self258 = load i64, ptr %self, align 8, !dbg !286
  %call259 = call i64 @Parser.advance_pos(i64 %self258), !dbg !286
  %spread_pos = alloca i64, align 8, !dbg !286
  store i64 %call259, ptr %spread_pos, align 8, !dbg !286
    #dbg_declare(ptr %spread_pos, !261, !DIExpression(), !287)
  %struct260 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !288
  %field261 = getelementptr inbounds nuw { i64, i64 }, ptr %struct260, i32 0, i32 0, !dbg !288
  store i64 %call259, ptr %field261, align 8, !dbg !288
  %self262 = load i64, ptr %self, align 8, !dbg !288
  %a.ptr263 = inttoptr i64 %self262 to ptr, !dbg !288
  %call264 = call ptr @Parser.parse_expr(ptr %a.ptr263), !dbg !288
  %r.nat265 = ptrtoint ptr %call264 to i64, !dbg !288
  %field266 = getelementptr inbounds nuw { i64, i64 }, ptr %struct260, i32 0, i32 1, !dbg !288
  store i64 %r.nat265, ptr %field266, align 8, !dbg !288
  %struct.i64267 = ptrtoint ptr %struct260 to i64, !dbg !288
  %enum.ptr268 = call ptr @Expr.Spread(i64 %struct.i64267), !dbg !288
  %enum.i64269 = ptrtoint ptr %enum.ptr268 to i64, !dbg !288
  ret i64 %enum.i64269, !dbg !288

else256:                                          ; preds = %merge247
  br label %merge257, !dbg !288

merge257:                                         ; preds = %else256
  %self270 = load i64, ptr %self, align 8, !dbg !288
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !288
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !288
  %call271 = call i64 @Parser.error(i64 %self270, i64 %call, i64 %concat.i64), !dbg !288
  %self272 = load i64, ptr %self, align 8, !dbg !288
  %call273 = call i64 @Parser.at_end(i64 %self272), !dbg !288
  %not.cmp = icmp eq i64 %call273, 0, !dbg !288
  %not = zext i1 %not.cmp to i64, !dbg !288
  %cond274 = trunc i64 %not to i1, !dbg !288
  br i1 %cond274, label %then275, label %else276, !dbg !288

then275:                                          ; preds = %merge257
  %self278 = load i64, ptr %self, align 8, !dbg !288
  %call279 = call i64 @Parser.advance(i64 %self278), !dbg !288
  br label %merge277, !dbg !288

else276:                                          ; preds = %merge257
  br label %merge277, !dbg !288

merge277:                                         ; preds = %else276, %then275
  %ifval = phi i64 [ %call279, %then275 ], [ 0, %else276 ], !dbg !288
  %struct280 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !289
  %field281 = getelementptr inbounds nuw { i64, i64 }, ptr %struct280, i32 0, i32 0, !dbg !289
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %field281, align 8, !dbg !289
  %field282 = getelementptr inbounds nuw { i64, i64 }, ptr %struct280, i32 0, i32 1, !dbg !289
  store i64 %call, ptr %field282, align 8, !dbg !289
  %struct.i64283 = ptrtoint ptr %struct280 to i64, !dbg !289
  %enum.ptr284 = call ptr @Expr.Ident(i64 %struct.i64283), !dbg !289
  %enum.i64285 = ptrtoint ptr %enum.ptr284 to i64, !dbg !289
  ret i64 %enum.i64285, !dbg !289
}

declare i64 @Parser.error(i64, i64, i64)

declare i64 @Parser.cur_pos(i64)

declare i64 @TokenKind.Dot()

declare i64 @TokenKind.LBracket()

declare i64 @Parser.expect(i64, i64)

declare i64 @TokenKind.Colon()

declare i64 @TokenKind.RBracket()

declare i64 @Expr.BitSlice(i64)

declare i64 @Parser.expect_lexeme(i64, i64)

declare i64 @TokenKind.Ident()

declare i64 @Expr.Field(i64)

declare i64 @TokenKind.LParen()

declare i64 @List.new()

declare i64 @TokenKind.RParen()

declare i64 @Parser.at_end(i64)

declare i64 @List.len(i64)

declare i64 @TokenKind.Comma()

declare i64 @List.push(i64, i64)

declare i64 @Parser.expect_pos(i64, i64)

declare i64 @Expr.Call(i64)

declare i64 @Expr.Index(i64)

declare i64 @TokenKind.Question2()

declare i64 @TokenKind.Newline()

declare i64 @TokenKind.RBrace()

declare i64 @TokenKind.EOF()

declare i64 @Expr.Propagate(i64)

declare i64 @TokenKind.LBrace()

declare i64 @Parser.parse_block(i64)

declare i64 @Expr.Fallback(i64)

declare i64 @Expr.Block(i64)

declare i64 @TokenKind.KwAwait()

declare i64 @Expr.Await(i64)

declare i64 @TokenKind.IntLit()

declare i64 @Expr.IntLit(i64)

declare i64 @Parser.advance_lexeme(i64)

declare i64 @TokenKind.FloatLit()

declare i64 @Expr.FloatLit(i64)

declare i64 @TokenKind.StringLit()

declare i64 @Expr.StringLit(i64)

declare i64 @TokenKind.RawStringLit()

declare i64 @TokenKind.MultiLineStringLit()

declare i64 @TokenKind.MultiLineRawStringLit()

declare i64 @TokenKind.KwTrue()

declare i64 @Expr.BoolLit(i64)

declare i64 @TokenKind.KwFalse()

declare i64 @TokenKind.KwUndefined()

declare i64 @Expr.Ident(i64)

declare i64 @TokenKind.KwSelf()

define void @Parser.maybe_consume_expr_type_args(ptr %0, ptr %1) !dbg !290 {
entry:
  %self = alloca ptr, align 8, !dbg !300
  store ptr %0, ptr %self, align 8, !dbg !300
  %_name = alloca ptr, align 8, !dbg !300
  store ptr %1, ptr %_name, align 8, !dbg !300
  %self1 = load i64, ptr %self, align 8, !dbg !300
  %etag = call i64 @TokenKind.Lt(), !dbg !300
  %call = call i64 @Parser.check(i64 %self1, i64 %etag), !dbg !300
  %not.cmp = icmp eq i64 %call, 0, !dbg !300
  %not = zext i1 %not.cmp to i64, !dbg !300
  %cond = trunc i64 %not to i1, !dbg !300
  br i1 %cond, label %then, label %else, !dbg !300

then:                                             ; preds = %entry
  ret void, !dbg !308

else:                                             ; preds = %entry
  br label %merge, !dbg !308

merge:                                            ; preds = %else
  %self2 = load i64, ptr %self, align 8, !dbg !309
  %xm.ptr = inttoptr i64 %self2 to ptr, !dbg !309
  %fget = call i64 @Parser.__field_get_tokens(ptr %xm.ptr), !dbg !309
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !309
  %call3 = call i64 @__token_list_len(ptr %a.ptr), !dbg !309
  %toks_len = alloca i64, align 8, !dbg !309
  store i64 %call3, ptr %toks_len, align 8, !dbg !309
    #dbg_declare(ptr %toks_len, !292, !DIExpression(), !310)
  %probe = alloca i64, align 8, !dbg !311
  %self4 = load i64, ptr %self, align 8, !dbg !311
  %xm.ptr5 = inttoptr i64 %self4 to ptr, !dbg !311
  %fget6 = call i64 @Parser.__field_get_pos(ptr %xm.ptr5), !dbg !311
  store i64 %fget6, ptr %probe, align 8, !dbg !311
    #dbg_declare(ptr %probe, !293, !DIExpression(), !312)
  %depth = alloca i64, align 8, !dbg !313
  store i64 0, ptr %depth, align 8, !dbg !313
    #dbg_declare(ptr %depth, !294, !DIExpression(), !314)
  %should_consume = alloca i64, align 8, !dbg !315
  store i64 0, ptr %should_consume, align 8, !dbg !315
    #dbg_declare(ptr %should_consume, !295, !DIExpression(), !316)
  %steps = alloca i64, align 8, !dbg !317
  store i64 0, ptr %steps, align 8, !dbg !317
    #dbg_declare(ptr %steps, !296, !DIExpression(), !318)
  br label %while.cond, !dbg !319

while.cond:                                       ; preds = %merge22, %merge
  %probe7 = load i64, ptr %probe, align 8, !dbg !319
  %lt = icmp slt i64 %probe7, %call3, !dbg !319
  %lt.i64 = zext i1 %lt to i64, !dbg !319
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !319
  br i1 %cond8, label %while.body, label %while.end, !dbg !319

while.body:                                       ; preds = %while.cond
  %steps9 = load i64, ptr %steps, align 8, !dbg !319
  %ge = icmp sge i64 %steps9, 1024, !dbg !319
  %ge.i64 = zext i1 %ge to i64, !dbg !319
  %cond10 = trunc i64 %ge.i64 to i1, !dbg !319
  br i1 %cond10, label %then11, label %else12, !dbg !319

while.end:                                        ; preds = %then150, %merge135, %then86, %merge71, %then36, %then11, %while.cond
  %should_consume162 = load i64, ptr %should_consume, align 8, !dbg !320
  %not.cmp163 = icmp eq i64 %should_consume162, 0, !dbg !320
  %not164 = zext i1 %not.cmp163 to i64, !dbg !320
  %cond165 = trunc i64 %not164 to i1, !dbg !320
  br i1 %cond165, label %then166, label %else167, !dbg !320

then11:                                           ; preds = %while.body
  br label %while.end, !dbg !321

else12:                                           ; preds = %while.body
  br label %merge13, !dbg !321

merge13:                                          ; preds = %else12, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else12 ], !dbg !321
  %self14 = load i64, ptr %self, align 8, !dbg !322
  %probe15 = load i64, ptr %probe, align 8, !dbg !322
  %a.ptr16 = inttoptr i64 %self14 to ptr, !dbg !322
  %call17 = call i64 @Parser.token_kind_at(ptr %a.ptr16, i64 %probe15), !dbg !322
  %k = alloca i64, align 8, !dbg !322
  store i64 %call17, ptr %k, align 8, !dbg !322
    #dbg_declare(ptr %k, !297, !DIExpression(), !323)
  %etag18 = call i64 @TokenKind.Lt(), !dbg !322
  %eq = icmp eq i64 %call17, %etag18, !dbg !322
  %eq.i64 = zext i1 %eq to i64, !dbg !322
  %cond19 = trunc i64 %eq.i64 to i1, !dbg !322
  br i1 %cond19, label %then20, label %else21, !dbg !322

post.break:                                       ; No predecessors!
  br label %merge13, !dbg !321

then20:                                           ; preds = %merge13
  %cur = load i64, ptr %depth, align 8, !dbg !324
  %addaug = add i64 %cur, 1, !dbg !324
  store i64 %addaug, ptr %depth, align 8, !dbg !324
  %cur23 = load i64, ptr %probe, align 8, !dbg !325
  %addaug24 = add i64 %cur23, 1, !dbg !325
  store i64 %addaug24, ptr %probe, align 8, !dbg !325
  br label %merge22, !dbg !325

else21:                                           ; preds = %merge13
  %etag25 = call i64 @TokenKind.Gt(), !dbg !325
  %eq26 = icmp eq i64 %call17, %etag25, !dbg !325
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !325
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !325
  br i1 %cond28, label %then29, label %else30, !dbg !325

merge22:                                          ; preds = %merge31, %then20
  %ifval159 = phi i64 [ 1, %then20 ], [ %ifval158, %merge31 ], !dbg !326
  %cur160 = load i64, ptr %steps, align 8, !dbg !320
  %addaug161 = add i64 %cur160, 1, !dbg !320
  store i64 %addaug161, ptr %steps, align 8, !dbg !320
  br label %while.cond, !dbg !320

then29:                                           ; preds = %else21
  %depth32 = load i64, ptr %depth, align 8, !dbg !325
  %eq33 = icmp eq i64 %depth32, 0, !dbg !325
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !325
  %cond35 = trunc i64 %eq.i6434 to i1, !dbg !325
  br i1 %cond35, label %then36, label %else37, !dbg !325

else30:                                           ; preds = %else21
  %etag75 = call i64 @TokenKind.Shr(), !dbg !327
  %eq76 = icmp eq i64 %call17, %etag75, !dbg !327
  %eq.i6477 = zext i1 %eq76 to i64, !dbg !327
  %cond78 = trunc i64 %eq.i6477 to i1, !dbg !327
  br i1 %cond78, label %then79, label %else80, !dbg !327

merge31:                                          ; preds = %merge81, %merge50
  %ifval158 = phi i64 [ %ifval74, %merge50 ], [ %ifval157, %merge81 ], !dbg !326
  br label %merge22, !dbg !326

then36:                                           ; preds = %then29
  br label %while.end, !dbg !328

else37:                                           ; preds = %then29
  br label %merge38, !dbg !328

merge38:                                          ; preds = %else37, %post.break39
  %ifval40 = phi i64 [ 0, %post.break39 ], [ 0, %else37 ], !dbg !328
  %cur41 = load i64, ptr %depth, align 8, !dbg !329
  %subaug = sub i64 %cur41, 1, !dbg !329
  store i64 %subaug, ptr %depth, align 8, !dbg !329
  %cur42 = load i64, ptr %probe, align 8, !dbg !330
  %addaug43 = add i64 %cur42, 1, !dbg !330
  store i64 %addaug43, ptr %probe, align 8, !dbg !330
  %depth44 = load i64, ptr %depth, align 8, !dbg !330
  %eq45 = icmp eq i64 %depth44, 0, !dbg !330
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !330
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !330
  br i1 %cond47, label %then48, label %else49, !dbg !330

post.break39:                                     ; No predecessors!
  br label %merge38, !dbg !328

then48:                                           ; preds = %merge38
  %self51 = load i64, ptr %self, align 8, !dbg !331
  %probe52 = load i64, ptr %probe, align 8, !dbg !331
  %a.ptr53 = inttoptr i64 %self51 to ptr, !dbg !331
  %call54 = call i64 @Parser.token_kind_at(ptr %a.ptr53, i64 %probe52), !dbg !331
  %next = alloca i64, align 8, !dbg !331
  store i64 %call54, ptr %next, align 8, !dbg !331
    #dbg_declare(ptr %next, !298, !DIExpression(), !332)
  %etag55 = call i64 @TokenKind.Dot(), !dbg !331
  %eq56 = icmp eq i64 %call54, %etag55, !dbg !331
  %eq.i6457 = zext i1 %eq56 to i64, !dbg !331
  %or.l = trunc i64 %eq.i6457 to i1, !dbg !331
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !331

else49:                                           ; preds = %merge38
  br label %merge50, !dbg !327

merge50:                                          ; preds = %else49, %post.break73
  %ifval74 = phi i64 [ 0, %post.break73 ], [ 0, %else49 ], !dbg !327
  br label %merge31, !dbg !327

or.rhs:                                           ; preds = %then48
  %etag58 = call i64 @TokenKind.LParen(), !dbg !331
  %eq59 = icmp eq i64 %call54, %etag58, !dbg !331
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !331
  br label %or.merge, !dbg !331

or.merge:                                         ; preds = %or.rhs, %then48
  %or = phi i64 [ 1, %then48 ], [ %eq.i6460, %or.rhs ], !dbg !331
  %or.l61 = trunc i64 %or to i1, !dbg !331
  br i1 %or.l61, label %or.merge63, label %or.rhs62, !dbg !331

or.rhs62:                                         ; preds = %or.merge
  %etag64 = call i64 @TokenKind.LBrace(), !dbg !331
  %eq65 = icmp eq i64 %call54, %etag64, !dbg !331
  %eq.i6466 = zext i1 %eq65 to i64, !dbg !331
  br label %or.merge63, !dbg !331

or.merge63:                                       ; preds = %or.rhs62, %or.merge
  %or67 = phi i64 [ 1, %or.merge ], [ %eq.i6466, %or.rhs62 ], !dbg !331
  %cond68 = trunc i64 %or67 to i1, !dbg !331
  br i1 %cond68, label %then69, label %else70, !dbg !331

then69:                                           ; preds = %or.merge63
  store i64 1, ptr %should_consume, align 8, !dbg !333
  br label %merge71, !dbg !333

else70:                                           ; preds = %or.merge63
  br label %merge71, !dbg !333

merge71:                                          ; preds = %else70, %then69
  %ifval72 = phi i64 [ 1, %then69 ], [ 0, %else70 ], !dbg !333
  br label %while.end, !dbg !327

post.break73:                                     ; No predecessors!
  br label %merge50, !dbg !327

then79:                                           ; preds = %else30
  %depth82 = load i64, ptr %depth, align 8, !dbg !327
  %eq83 = icmp eq i64 %depth82, 0, !dbg !327
  %eq.i6484 = zext i1 %eq83 to i64, !dbg !327
  %cond85 = trunc i64 %eq.i6484 to i1, !dbg !327
  br i1 %cond85, label %then86, label %else87, !dbg !327

else80:                                           ; preds = %else30
  %etag139 = call i64 @TokenKind.Newline(), !dbg !334
  %eq140 = icmp eq i64 %call17, %etag139, !dbg !334
  %eq.i64141 = zext i1 %eq140 to i64, !dbg !334
  %or.l142 = trunc i64 %eq.i64141 to i1, !dbg !334
  br i1 %or.l142, label %or.merge144, label %or.rhs143, !dbg !334

merge81:                                          ; preds = %merge152, %merge109
  %ifval157 = phi i64 [ %ifval138, %merge109 ], [ %ifval156, %merge152 ], !dbg !326
  br label %merge31, !dbg !326

then86:                                           ; preds = %then79
  br label %while.end, !dbg !335

else87:                                           ; preds = %then79
  br label %merge88, !dbg !335

merge88:                                          ; preds = %else87, %post.break89
  %ifval90 = phi i64 [ 0, %post.break89 ], [ 0, %else87 ], !dbg !335
  %depth91 = load i64, ptr %depth, align 8, !dbg !335
  %ge92 = icmp sge i64 %depth91, 2, !dbg !335
  %ge.i6493 = zext i1 %ge92 to i64, !dbg !335
  %cond94 = trunc i64 %ge.i6493 to i1, !dbg !335
  br i1 %cond94, label %then95, label %else96, !dbg !335

post.break89:                                     ; No predecessors!
  br label %merge88, !dbg !335

then95:                                           ; preds = %merge88
  %cur98 = load i64, ptr %depth, align 8, !dbg !336
  %subaug99 = sub i64 %cur98, 2, !dbg !336
  store i64 %subaug99, ptr %depth, align 8, !dbg !336
  br label %merge97, !dbg !336

else96:                                           ; preds = %merge88
  store i64 0, ptr %depth, align 8, !dbg !337
  br label %merge97, !dbg !337

merge97:                                          ; preds = %else96, %then95
  %ifval100 = phi i64 [ 2, %then95 ], [ 0, %else96 ], !dbg !337
  %cur101 = load i64, ptr %probe, align 8, !dbg !338
  %addaug102 = add i64 %cur101, 1, !dbg !338
  store i64 %addaug102, ptr %probe, align 8, !dbg !338
  %depth103 = load i64, ptr %depth, align 8, !dbg !338
  %eq104 = icmp eq i64 %depth103, 0, !dbg !338
  %eq.i64105 = zext i1 %eq104 to i64, !dbg !338
  %cond106 = trunc i64 %eq.i64105 to i1, !dbg !338
  br i1 %cond106, label %then107, label %else108, !dbg !338

then107:                                          ; preds = %merge97
  %self110 = load i64, ptr %self, align 8, !dbg !339
  %probe111 = load i64, ptr %probe, align 8, !dbg !339
  %a.ptr112 = inttoptr i64 %self110 to ptr, !dbg !339
  %call113 = call i64 @Parser.token_kind_at(ptr %a.ptr112, i64 %probe111), !dbg !339
  %next114 = alloca i64, align 8, !dbg !339
  store i64 %call113, ptr %next114, align 8, !dbg !339
    #dbg_declare(ptr %next114, !299, !DIExpression(), !340)
  %etag115 = call i64 @TokenKind.Dot(), !dbg !339
  %eq116 = icmp eq i64 %call113, %etag115, !dbg !339
  %eq.i64117 = zext i1 %eq116 to i64, !dbg !339
  %or.l118 = trunc i64 %eq.i64117 to i1, !dbg !339
  br i1 %or.l118, label %or.merge120, label %or.rhs119, !dbg !339

else108:                                          ; preds = %merge97
  br label %merge109, !dbg !334

merge109:                                         ; preds = %else108, %post.break137
  %ifval138 = phi i64 [ 0, %post.break137 ], [ 0, %else108 ], !dbg !334
  br label %merge81, !dbg !334

or.rhs119:                                        ; preds = %then107
  %etag121 = call i64 @TokenKind.LParen(), !dbg !339
  %eq122 = icmp eq i64 %call113, %etag121, !dbg !339
  %eq.i64123 = zext i1 %eq122 to i64, !dbg !339
  br label %or.merge120, !dbg !339

or.merge120:                                      ; preds = %or.rhs119, %then107
  %or124 = phi i64 [ 1, %then107 ], [ %eq.i64123, %or.rhs119 ], !dbg !339
  %or.l125 = trunc i64 %or124 to i1, !dbg !339
  br i1 %or.l125, label %or.merge127, label %or.rhs126, !dbg !339

or.rhs126:                                        ; preds = %or.merge120
  %etag128 = call i64 @TokenKind.LBrace(), !dbg !339
  %eq129 = icmp eq i64 %call113, %etag128, !dbg !339
  %eq.i64130 = zext i1 %eq129 to i64, !dbg !339
  br label %or.merge127, !dbg !339

or.merge127:                                      ; preds = %or.rhs126, %or.merge120
  %or131 = phi i64 [ 1, %or.merge120 ], [ %eq.i64130, %or.rhs126 ], !dbg !339
  %cond132 = trunc i64 %or131 to i1, !dbg !339
  br i1 %cond132, label %then133, label %else134, !dbg !339

then133:                                          ; preds = %or.merge127
  store i64 1, ptr %should_consume, align 8, !dbg !341
  br label %merge135, !dbg !341

else134:                                          ; preds = %or.merge127
  br label %merge135, !dbg !341

merge135:                                         ; preds = %else134, %then133
  %ifval136 = phi i64 [ 1, %then133 ], [ 0, %else134 ], !dbg !341
  br label %while.end, !dbg !334

post.break137:                                    ; No predecessors!
  br label %merge109, !dbg !334

or.rhs143:                                        ; preds = %else80
  %etag145 = call i64 @TokenKind.EOF(), !dbg !334
  %eq146 = icmp eq i64 %call17, %etag145, !dbg !334
  %eq.i64147 = zext i1 %eq146 to i64, !dbg !334
  br label %or.merge144, !dbg !334

or.merge144:                                      ; preds = %or.rhs143, %else80
  %or148 = phi i64 [ 1, %else80 ], [ %eq.i64147, %or.rhs143 ], !dbg !334
  %cond149 = trunc i64 %or148 to i1, !dbg !334
  br i1 %cond149, label %then150, label %else151, !dbg !334

then150:                                          ; preds = %or.merge144
  br label %while.end, !dbg !342

else151:                                          ; preds = %or.merge144
  %cur154 = load i64, ptr %probe, align 8, !dbg !326
  %addaug155 = add i64 %cur154, 1, !dbg !326
  store i64 %addaug155, ptr %probe, align 8, !dbg !326
  br label %merge152, !dbg !326

merge152:                                         ; preds = %else151, %post.break153
  %ifval156 = phi i64 [ 0, %post.break153 ], [ 1, %else151 ], !dbg !326
  br label %merge81, !dbg !326

post.break153:                                    ; No predecessors!
  br label %merge152, !dbg !342

then166:                                          ; preds = %while.end
  ret void, !dbg !343

else167:                                          ; preds = %while.end
  br label %merge168, !dbg !343

merge168:                                         ; preds = %else167
  store i64 0, ptr %depth, align 8, !dbg !344
  store i64 0, ptr %steps, align 8, !dbg !345
  br label %while.cond169, !dbg !346

while.cond169:                                    ; preds = %merge196, %merge168
  %self172 = load i64, ptr %self, align 8, !dbg !346
  %call173 = call i64 @Parser.at_end(i64 %self172), !dbg !346
  %not.cmp174 = icmp eq i64 %call173, 0, !dbg !346
  %not175 = zext i1 %not.cmp174 to i64, !dbg !346
  %cond176 = trunc i64 %not175 to i1, !dbg !346
  br i1 %cond176, label %while.body170, label %while.end171, !dbg !346

while.body170:                                    ; preds = %while.cond169
  %steps177 = load i64, ptr %steps, align 8, !dbg !346
  %ge178 = icmp sge i64 %steps177, 1024, !dbg !346
  %ge.i64179 = zext i1 %ge178 to i64, !dbg !346
  %cond180 = trunc i64 %ge.i64179 to i1, !dbg !346
  br i1 %cond180, label %then181, label %else182, !dbg !346

while.end171:                                     ; preds = %then260, %merge243, %then241, %then225, %then212, %then181, %while.cond169
  ret void, !dbg !347

then181:                                          ; preds = %while.body170
  %self184 = load i64, ptr %self, align 8, !dbg !346
  %self185 = load i64, ptr %self, align 8, !dbg !346
  %call186 = call i64 @Parser.cur_pos(i64 %self185), !dbg !346
  %call187 = call i64 @Parser.error(i64 %self184, i64 %call186, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [53 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !346
  br label %while.end171, !dbg !348

else182:                                          ; preds = %while.body170
  br label %merge183, !dbg !348

merge183:                                         ; preds = %else182, %post.break188
  %ifval189 = phi i64 [ 0, %post.break188 ], [ 0, %else182 ], !dbg !348
  %self190 = load i64, ptr %self, align 8, !dbg !348
  %etag191 = call i64 @TokenKind.Lt(), !dbg !348
  %call192 = call i64 @Parser.check(i64 %self190, i64 %etag191), !dbg !348
  %cond193 = trunc i64 %call192 to i1, !dbg !348
  br i1 %cond193, label %then194, label %else195, !dbg !348

post.break188:                                    ; No predecessors!
  br label %merge183, !dbg !348

then194:                                          ; preds = %merge183
  %cur197 = load i64, ptr %depth, align 8, !dbg !349
  %addaug198 = add i64 %cur197, 1, !dbg !349
  store i64 %addaug198, ptr %depth, align 8, !dbg !349
  %self199 = load i64, ptr %self, align 8, !dbg !349
  %call200 = call i64 @Parser.advance(i64 %self199), !dbg !349
  br label %merge196, !dbg !349

else195:                                          ; preds = %merge183
  %self201 = load i64, ptr %self, align 8, !dbg !349
  %etag202 = call i64 @TokenKind.Gt(), !dbg !349
  %call203 = call i64 @Parser.check(i64 %self201, i64 %etag202), !dbg !349
  %cond204 = trunc i64 %call203 to i1, !dbg !349
  br i1 %cond204, label %then205, label %else206, !dbg !349

merge196:                                         ; preds = %merge207, %then194
  %ifval269 = phi i64 [ %call200, %then194 ], [ %ifval268, %merge207 ], !dbg !350
  %cur270 = load i64, ptr %steps, align 8, !dbg !347
  %addaug271 = add i64 %cur270, 1, !dbg !347
  store i64 %addaug271, ptr %steps, align 8, !dbg !347
  br label %while.cond169, !dbg !347

then205:                                          ; preds = %else195
  %depth208 = load i64, ptr %depth, align 8, !dbg !349
  %eq209 = icmp eq i64 %depth208, 0, !dbg !349
  %eq.i64210 = zext i1 %eq209 to i64, !dbg !349
  %cond211 = trunc i64 %eq.i64210 to i1, !dbg !349
  br i1 %cond211, label %then212, label %else213, !dbg !349

else206:                                          ; preds = %else195
  %self230 = load i64, ptr %self, align 8, !dbg !351
  %etag231 = call i64 @TokenKind.Shr(), !dbg !351
  %call232 = call i64 @Parser.check(i64 %self230, i64 %etag231), !dbg !351
  %cond233 = trunc i64 %call232 to i1, !dbg !351
  br i1 %cond233, label %then234, label %else235, !dbg !351

merge207:                                         ; preds = %merge236, %merge227
  %ifval268 = phi i64 [ %ifval229, %merge227 ], [ %ifval267, %merge236 ], !dbg !350
  br label %merge196, !dbg !350

then212:                                          ; preds = %then205
  br label %while.end171, !dbg !352

else213:                                          ; preds = %then205
  br label %merge214, !dbg !352

merge214:                                         ; preds = %else213, %post.break215
  %ifval216 = phi i64 [ 0, %post.break215 ], [ 0, %else213 ], !dbg !352
  %cur217 = load i64, ptr %depth, align 8, !dbg !353
  %subaug218 = sub i64 %cur217, 1, !dbg !353
  store i64 %subaug218, ptr %depth, align 8, !dbg !353
  %self219 = load i64, ptr %self, align 8, !dbg !353
  %call220 = call i64 @Parser.advance(i64 %self219), !dbg !353
  %depth221 = load i64, ptr %depth, align 8, !dbg !353
  %eq222 = icmp eq i64 %depth221, 0, !dbg !353
  %eq.i64223 = zext i1 %eq222 to i64, !dbg !353
  %cond224 = trunc i64 %eq.i64223 to i1, !dbg !353
  br i1 %cond224, label %then225, label %else226, !dbg !353

post.break215:                                    ; No predecessors!
  br label %merge214, !dbg !352

then225:                                          ; preds = %merge214
  br label %while.end171, !dbg !351

else226:                                          ; preds = %merge214
  br label %merge227, !dbg !351

merge227:                                         ; preds = %else226, %post.break228
  %ifval229 = phi i64 [ 0, %post.break228 ], [ 0, %else226 ], !dbg !351
  br label %merge207, !dbg !351

post.break228:                                    ; No predecessors!
  br label %merge227, !dbg !351

then234:                                          ; preds = %else206
  %depth237 = load i64, ptr %depth, align 8, !dbg !351
  %eq238 = icmp eq i64 %depth237, 0, !dbg !351
  %eq.i64239 = zext i1 %eq238 to i64, !dbg !351
  %cond240 = trunc i64 %eq.i64239 to i1, !dbg !351
  br i1 %cond240, label %then241, label %else242, !dbg !351

else235:                                          ; preds = %else206
  %self249 = load i64, ptr %self, align 8, !dbg !354
  %etag250 = call i64 @TokenKind.Newline(), !dbg !354
  %call251 = call i64 @Parser.check(i64 %self249, i64 %etag250), !dbg !354
  %or.l252 = trunc i64 %call251 to i1, !dbg !354
  br i1 %or.l252, label %or.merge254, label %or.rhs253, !dbg !354

merge236:                                         ; preds = %merge262, %post.break248
  %ifval267 = phi i64 [ 0, %post.break248 ], [ %ifval266, %merge262 ], !dbg !350
  br label %merge207, !dbg !350

then241:                                          ; preds = %then234
  br label %while.end171, !dbg !355

else242:                                          ; preds = %then234
  br label %merge243, !dbg !355

merge243:                                         ; preds = %else242, %post.break244
  %ifval245 = phi i64 [ 0, %post.break244 ], [ 0, %else242 ], !dbg !355
  %self246 = load i64, ptr %self, align 8, !dbg !355
  %call247 = call i64 @Parser.advance(i64 %self246), !dbg !355
  br label %while.end171, !dbg !354

post.break244:                                    ; No predecessors!
  br label %merge243, !dbg !355

post.break248:                                    ; No predecessors!
  br label %merge236, !dbg !354

or.rhs253:                                        ; preds = %else235
  %self255 = load i64, ptr %self, align 8, !dbg !354
  %etag256 = call i64 @TokenKind.EOF(), !dbg !354
  %call257 = call i64 @Parser.check(i64 %self255, i64 %etag256), !dbg !354
  br label %or.merge254, !dbg !354

or.merge254:                                      ; preds = %or.rhs253, %else235
  %or258 = phi i64 [ 1, %else235 ], [ %call257, %or.rhs253 ], !dbg !354
  %cond259 = trunc i64 %or258 to i1, !dbg !354
  br i1 %cond259, label %then260, label %else261, !dbg !354

then260:                                          ; preds = %or.merge254
  br label %while.end171, !dbg !350

else261:                                          ; preds = %or.merge254
  %self264 = load i64, ptr %self, align 8, !dbg !350
  %call265 = call i64 @Parser.advance(i64 %self264), !dbg !350
  br label %merge262, !dbg !350

merge262:                                         ; preds = %else261, %post.break263
  %ifval266 = phi i64 [ 0, %post.break263 ], [ %call265, %else261 ], !dbg !350
  br label %merge236, !dbg !350

post.break263:                                    ; No predecessors!
  br label %merge262, !dbg !350
}

define i1 @Parser.looks_like_struct_literal_body(ptr %0) !dbg !301 {
entry:
  %self = alloca ptr, align 8, !dbg !356
  store ptr %0, ptr %self, align 8, !dbg !356
  %self1 = load i64, ptr %self, align 8, !dbg !360
  %xm.ptr = inttoptr i64 %self1 to ptr, !dbg !360
  %fget = call i64 @Parser.__field_get_tokens(ptr %xm.ptr), !dbg !360
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !360
  %call = call i64 @__token_list_len(ptr %a.ptr), !dbg !360
  %toks_len = alloca i64, align 8, !dbg !360
  store i64 %call, ptr %toks_len, align 8, !dbg !360
    #dbg_declare(ptr %toks_len, !303, !DIExpression(), !361)
  %i = alloca i64, align 8, !dbg !362
  %self2 = load i64, ptr %self, align 8, !dbg !362
  %xm.ptr3 = inttoptr i64 %self2 to ptr, !dbg !362
  %fget4 = call i64 @Parser.__field_get_pos(ptr %xm.ptr3), !dbg !362
  %add = add i64 %fget4, 1, !dbg !362
  store i64 %add, ptr %i, align 8, !dbg !362
    #dbg_declare(ptr %i, !304, !DIExpression(), !363)
  %steps = alloca i64, align 8, !dbg !364
  store i64 0, ptr %steps, align 8, !dbg !364
    #dbg_declare(ptr %steps, !305, !DIExpression(), !365)
  br label %while.cond, !dbg !366

while.cond:                                       ; preds = %merge, %entry
  %i5 = load i64, ptr %i, align 8, !dbg !366
  %lt = icmp slt i64 %i5, %call, !dbg !366
  %lt.i64 = zext i1 %lt to i64, !dbg !366
  %and.l = trunc i64 %lt.i64 to i1, !dbg !366
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !366

while.body:                                       ; preds = %and.merge
  %steps10 = load i64, ptr %steps, align 8, !dbg !366
  %ge = icmp sge i64 %steps10, 256, !dbg !366
  %ge.i64 = zext i1 %ge to i64, !dbg !366
  %cond11 = trunc i64 %ge.i64 to i1, !dbg !366
  br i1 %cond11, label %then, label %else, !dbg !366

while.end:                                        ; preds = %and.merge
  %i14 = load i64, ptr %i, align 8, !dbg !367
  %ge15 = icmp sge i64 %i14, %call, !dbg !367
  %ge.i6416 = zext i1 %ge15 to i64, !dbg !367
  %cond17 = trunc i64 %ge.i6416 to i1, !dbg !367
  br i1 %cond17, label %then18, label %else19, !dbg !367

and.rhs:                                          ; preds = %while.cond
  %self6 = load i64, ptr %self, align 8, !dbg !366
  %i7 = load i64, ptr %i, align 8, !dbg !366
  %a.ptr8 = inttoptr i64 %self6 to ptr, !dbg !366
  %call9 = call i64 @Parser.token_kind_at(ptr %a.ptr8, i64 %i7), !dbg !366
  %etag = call i64 @TokenKind.Newline(), !dbg !366
  %eq = icmp eq i64 %call9, %etag, !dbg !366
  %eq.i64 = zext i1 %eq to i64, !dbg !366
  %and.r = trunc i64 %eq.i64 to i1, !dbg !366
  br label %and.merge, !dbg !366

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %eq.i64, %and.rhs ], !dbg !366
  %cond = trunc i64 %and to i1, !dbg !366
  br i1 %cond, label %while.body, label %while.end, !dbg !366

then:                                             ; preds = %while.body
  ret i1 false, !dbg !368

else:                                             ; preds = %while.body
  br label %merge, !dbg !368

merge:                                            ; preds = %else
  %cur = load i64, ptr %i, align 8, !dbg !369
  %addaug = add i64 %cur, 1, !dbg !369
  store i64 %addaug, ptr %i, align 8, !dbg !369
  %cur12 = load i64, ptr %steps, align 8, !dbg !367
  %addaug13 = add i64 %cur12, 1, !dbg !367
  store i64 %addaug13, ptr %steps, align 8, !dbg !367
  br label %while.cond, !dbg !367

then18:                                           ; preds = %while.end
  ret i1 false, !dbg !370

else19:                                           ; preds = %while.end
  br label %merge20, !dbg !370

merge20:                                          ; preds = %else19
  %self21 = load i64, ptr %self, align 8, !dbg !371
  %i22 = load i64, ptr %i, align 8, !dbg !371
  %a.ptr23 = inttoptr i64 %self21 to ptr, !dbg !371
  %call24 = call i64 @Parser.token_kind_at(ptr %a.ptr23, i64 %i22), !dbg !371
  %k0 = alloca i64, align 8, !dbg !371
  store i64 %call24, ptr %k0, align 8, !dbg !371
    #dbg_declare(ptr %k0, !306, !DIExpression(), !372)
  %etag25 = call i64 @TokenKind.DotDotDot(), !dbg !371
  %eq26 = icmp eq i64 %call24, %etag25, !dbg !371
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !371
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !371
  br i1 %cond28, label %then29, label %else30, !dbg !371

then29:                                           ; preds = %merge20
  ret i1 true, !dbg !373

else30:                                           ; preds = %merge20
  br label %merge31, !dbg !373

merge31:                                          ; preds = %else30
  %etag32 = call i64 @TokenKind.Ident(), !dbg !373
  %eq33 = icmp eq i64 %call24, %etag32, !dbg !373
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !373
  %cond35 = trunc i64 %eq.i6434 to i1, !dbg !373
  br i1 %cond35, label %then36, label %else37, !dbg !373

then36:                                           ; preds = %merge31
  %j = alloca i64, align 8, !dbg !374
  %i39 = load i64, ptr %i, align 8, !dbg !374
  %add40 = add i64 %i39, 1, !dbg !374
  store i64 %add40, ptr %j, align 8, !dbg !374
    #dbg_declare(ptr %j, !307, !DIExpression(), !375)
  store i64 0, ptr %steps, align 8, !dbg !376
  br label %while.cond41, !dbg !377

else37:                                           ; preds = %merge31
  br label %merge38, !dbg !378

merge38:                                          ; preds = %else37, %merge89
  %ifval = phi i64 [ 0, %merge89 ], [ 0, %else37 ], !dbg !378
  ret i1 false, !dbg !300

while.cond41:                                     ; preds = %merge66, %then36
  %j44 = load i64, ptr %j, align 8, !dbg !377
  %lt45 = icmp slt i64 %j44, %call, !dbg !377
  %lt.i6446 = zext i1 %lt45 to i64, !dbg !377
  %and.l47 = trunc i64 %lt.i6446 to i1, !dbg !377
  br i1 %and.l47, label %and.rhs48, label %and.merge49, !dbg !377

while.body42:                                     ; preds = %and.merge49
  %steps60 = load i64, ptr %steps, align 8, !dbg !377
  %ge61 = icmp sge i64 %steps60, 256, !dbg !377
  %ge.i6462 = zext i1 %ge61 to i64, !dbg !377
  %cond63 = trunc i64 %ge.i6462 to i1, !dbg !377
  br i1 %cond63, label %then64, label %else65, !dbg !377

while.end43:                                      ; preds = %and.merge49
  %j71 = load i64, ptr %j, align 8, !dbg !379
  %lt72 = icmp slt i64 %j71, %call, !dbg !379
  %lt.i6473 = zext i1 %lt72 to i64, !dbg !379
  %and.l74 = trunc i64 %lt.i6473 to i1, !dbg !379
  br i1 %and.l74, label %and.rhs75, label %and.merge76, !dbg !379

and.rhs48:                                        ; preds = %while.cond41
  %self50 = load i64, ptr %self, align 8, !dbg !377
  %j51 = load i64, ptr %j, align 8, !dbg !377
  %a.ptr52 = inttoptr i64 %self50 to ptr, !dbg !377
  %call53 = call i64 @Parser.token_kind_at(ptr %a.ptr52, i64 %j51), !dbg !377
  %etag54 = call i64 @TokenKind.Newline(), !dbg !377
  %eq55 = icmp eq i64 %call53, %etag54, !dbg !377
  %eq.i6456 = zext i1 %eq55 to i64, !dbg !377
  %and.r57 = trunc i64 %eq.i6456 to i1, !dbg !377
  br label %and.merge49, !dbg !377

and.merge49:                                      ; preds = %and.rhs48, %while.cond41
  %and58 = phi i64 [ 0, %while.cond41 ], [ %eq.i6456, %and.rhs48 ], !dbg !377
  %cond59 = trunc i64 %and58 to i1, !dbg !377
  br i1 %cond59, label %while.body42, label %while.end43, !dbg !377

then64:                                           ; preds = %while.body42
  ret i1 false, !dbg !380

else65:                                           ; preds = %while.body42
  br label %merge66, !dbg !380

merge66:                                          ; preds = %else65
  %cur67 = load i64, ptr %j, align 8, !dbg !381
  %addaug68 = add i64 %cur67, 1, !dbg !381
  store i64 %addaug68, ptr %j, align 8, !dbg !381
  %cur69 = load i64, ptr %steps, align 8, !dbg !379
  %addaug70 = add i64 %cur69, 1, !dbg !379
  store i64 %addaug70, ptr %steps, align 8, !dbg !379
  br label %while.cond41, !dbg !379

and.rhs75:                                        ; preds = %while.end43
  %self77 = load i64, ptr %self, align 8, !dbg !379
  %j78 = load i64, ptr %j, align 8, !dbg !379
  %a.ptr79 = inttoptr i64 %self77 to ptr, !dbg !379
  %call80 = call i64 @Parser.token_kind_at(ptr %a.ptr79, i64 %j78), !dbg !379
  %etag81 = call i64 @TokenKind.Colon(), !dbg !379
  %eq82 = icmp eq i64 %call80, %etag81, !dbg !379
  %eq.i6483 = zext i1 %eq82 to i64, !dbg !379
  %and.r84 = trunc i64 %eq.i6483 to i1, !dbg !379
  br label %and.merge76, !dbg !379

and.merge76:                                      ; preds = %and.rhs75, %while.end43
  %and85 = phi i64 [ 0, %while.end43 ], [ %eq.i6483, %and.rhs75 ], !dbg !379
  %cond86 = trunc i64 %and85 to i1, !dbg !379
  br i1 %cond86, label %then87, label %else88, !dbg !379

then87:                                           ; preds = %and.merge76
  ret i1 true, !dbg !378

else88:                                           ; preds = %and.merge76
  br label %merge89, !dbg !378

merge89:                                          ; preds = %else88
  br label %merge38, !dbg !378
}

define i64 @Parser.parse_struct_literal(ptr %0, ptr %1, i64 %2) !dbg !382 {
entry:
  %self = alloca ptr, align 8, !dbg !391
  store ptr %0, ptr %self, align 8, !dbg !391
  %name = alloca ptr, align 8, !dbg !391
  store ptr %1, ptr %name, align 8, !dbg !391
  %name_pos = alloca i64, align 8, !dbg !391
  store i64 %2, ptr %name_pos, align 8, !dbg !391
  %self1 = load i64, ptr %self, align 8, !dbg !393
  %etag = call i64 @TokenKind.LBrace(), !dbg !393
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !393
  %lb = alloca i64, align 8, !dbg !393
  store i64 %call, ptr %lb, align 8, !dbg !393
    #dbg_declare(ptr %lb, !384, !DIExpression(), !394)
  %self2 = load i64, ptr %self, align 8, !dbg !393
  %call3 = call i64 @Parser.skip_newlines(i64 %self2), !dbg !393
  %fields = alloca i64, align 8, !dbg !395
  %call4 = call i64 @List.new(), !dbg !395
  store i64 %call4, ptr %fields, align 8, !dbg !395
    #dbg_declare(ptr %fields, !385, !DIExpression(), !396)
  %spread = alloca i64, align 8, !dbg !397
  %etag5 = call i64 @Option.None(), !dbg !397
  store i64 %etag5, ptr %spread, align 8, !dbg !397
    #dbg_declare(ptr %spread, !386, !DIExpression(), !398)
  %steps = alloca i64, align 8, !dbg !399
  store i64 0, ptr %steps, align 8, !dbg !399
    #dbg_declare(ptr %steps, !387, !DIExpression(), !400)
  br label %while.cond, !dbg !401

while.cond:                                       ; preds = %merge66, %entry
  %self6 = load i64, ptr %self, align 8, !dbg !401
  %etag7 = call i64 @TokenKind.RBrace(), !dbg !401
  %call8 = call i64 @Parser.check(i64 %self6, i64 %etag7), !dbg !401
  %not.cmp = icmp eq i64 %call8, 0, !dbg !401
  %not = zext i1 %not.cmp to i64, !dbg !401
  %and.l = trunc i64 %not to i1, !dbg !401
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !401

while.body:                                       ; preds = %and.merge
  %steps13 = load i64, ptr %steps, align 8, !dbg !401
  %ge = icmp sge i64 %steps13, 2048, !dbg !401
  %ge.i64 = zext i1 %ge to i64, !dbg !401
  %cond14 = trunc i64 %ge.i64 to i1, !dbg !401
  br i1 %cond14, label %then, label %else, !dbg !401

while.end:                                        ; preds = %then25, %then, %and.merge
  %self72 = load i64, ptr %self, align 8, !dbg !402
  %etag73 = call i64 @TokenKind.RBrace(), !dbg !402
  %call74 = call i64 @Parser.expect_pos(i64 %self72, i64 %etag73), !dbg !402
  %rb = alloca i64, align 8, !dbg !402
  store i64 %call74, ptr %rb, align 8, !dbg !402
    #dbg_declare(ptr %rb, !390, !DIExpression(), !403)
  %struct75 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !404
  %name76 = load ptr, ptr %name, align 8, !dbg !404
  %v.i64 = ptrtoint ptr %name76 to i64, !dbg !404
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct75, i32 0, i32 0, !dbg !404
  store i64 %v.i64, ptr %field77, align 8, !dbg !404
  %name_pos78 = load i64, ptr %name_pos, align 8, !dbg !404
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct75, i32 0, i32 1, !dbg !404
  store i64 %name_pos78, ptr %field79, align 8, !dbg !404
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct75, i32 0, i32 2, !dbg !404
  store i64 %call, ptr %field80, align 8, !dbg !404
  %fields81 = load i64, ptr %fields, align 8, !dbg !404
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct75, i32 0, i32 3, !dbg !404
  store i64 %fields81, ptr %field82, align 8, !dbg !404
  %spread83 = load i64, ptr %spread, align 8, !dbg !404
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct75, i32 0, i32 4, !dbg !404
  store i64 %spread83, ptr %field84, align 8, !dbg !404
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct75, i32 0, i32 5, !dbg !404
  store i64 %call74, ptr %field85, align 8, !dbg !404
  %struct.i6486 = ptrtoint ptr %struct75 to i64, !dbg !404
  %enum.ptr = call ptr @Expr.StructLiteral(i64 %struct.i6486), !dbg !404
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !404
  ret i64 %enum.i64, !dbg !404

and.rhs:                                          ; preds = %while.cond
  %self9 = load i64, ptr %self, align 8, !dbg !401
  %call10 = call i64 @Parser.at_end(i64 %self9), !dbg !401
  %not.cmp11 = icmp eq i64 %call10, 0, !dbg !401
  %not12 = zext i1 %not.cmp11 to i64, !dbg !401
  %and.r = trunc i64 %not12 to i1, !dbg !401
  br label %and.merge, !dbg !401

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not12, %and.rhs ], !dbg !401
  %cond = trunc i64 %and to i1, !dbg !401
  br i1 %cond, label %while.body, label %while.end, !dbg !401

then:                                             ; preds = %while.body
  %self15 = load i64, ptr %self, align 8, !dbg !401
  %self16 = load i64, ptr %self, align 8, !dbg !401
  %call17 = call i64 @Parser.cur_pos(i64 %self16), !dbg !401
  %call18 = call i64 @Parser.error(i64 %self15, i64 %call17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !401
  br label %while.end, !dbg !405

else:                                             ; preds = %while.body
  br label %merge, !dbg !405

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !405
  %self19 = load i64, ptr %self, align 8, !dbg !405
  %call20 = call i64 @Parser.skip_newlines(i64 %self19), !dbg !405
  %self21 = load i64, ptr %self, align 8, !dbg !405
  %etag22 = call i64 @TokenKind.RBrace(), !dbg !405
  %call23 = call i64 @Parser.check(i64 %self21, i64 %etag22), !dbg !405
  %cond24 = trunc i64 %call23 to i1, !dbg !405
  br i1 %cond24, label %then25, label %else26, !dbg !405

post.break:                                       ; No predecessors!
  br label %merge, !dbg !405

then25:                                           ; preds = %merge
  br label %while.end, !dbg !406

else26:                                           ; preds = %merge
  br label %merge27, !dbg !406

merge27:                                          ; preds = %else26, %post.break28
  %ifval29 = phi i64 [ 0, %post.break28 ], [ 0, %else26 ], !dbg !406
  %self30 = load i64, ptr %self, align 8, !dbg !406
  %etag31 = call i64 @TokenKind.DotDotDot(), !dbg !406
  %call32 = call i64 @Parser.check(i64 %self30, i64 %etag31), !dbg !406
  %cond33 = trunc i64 %call32 to i1, !dbg !406
  br i1 %cond33, label %then34, label %else35, !dbg !406

post.break28:                                     ; No predecessors!
  br label %merge27, !dbg !406

then34:                                           ; preds = %merge27
  %self37 = load i64, ptr %self, align 8, !dbg !406
  %call38 = call i64 @Parser.advance(i64 %self37), !dbg !406
  %tag = call i64 @Option.Some(), !dbg !407
  %self39 = load i64, ptr %self, align 8, !dbg !407
  %a.ptr = inttoptr i64 %self39 to ptr, !dbg !407
  %call40 = call ptr @Parser.parse_expr(ptr %a.ptr), !dbg !407
  %r.nat = ptrtoint ptr %call40 to i64, !dbg !407
  %shl = shl i64 %r.nat, 8, !dbg !407
  %enum = or i64 %shl, %tag, !dbg !407
  store i64 %enum, ptr %spread, align 8, !dbg !407
  br label %merge36, !dbg !407

else35:                                           ; preds = %merge27
  %self41 = load i64, ptr %self, align 8, !dbg !408
  %call42 = call i64 @Parser.cur_pos(i64 %self41), !dbg !408
  %f_pos = alloca i64, align 8, !dbg !408
  store i64 %call42, ptr %f_pos, align 8, !dbg !408
    #dbg_declare(ptr %f_pos, !388, !DIExpression(), !409)
  %self43 = load i64, ptr %self, align 8, !dbg !410
  %etag44 = call i64 @TokenKind.Ident(), !dbg !410
  %call45 = call i64 @Parser.expect_lexeme(i64 %self43, i64 %etag44), !dbg !410
  %f_name = alloca i64, align 8, !dbg !410
  store i64 %call45, ptr %f_name, align 8, !dbg !410
    #dbg_declare(ptr %f_name, !389, !DIExpression(), !411)
  %self46 = load i64, ptr %self, align 8, !dbg !410
  %etag47 = call i64 @TokenKind.Colon(), !dbg !410
  %call48 = call i64 @Parser.expect(i64 %self46, i64 %etag47), !dbg !410
  %fields49 = load i64, ptr %fields, align 8, !dbg !410
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !410
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !410
  store i64 %call45, ptr %field, align 8, !dbg !410
  %field50 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !410
  store i64 %call42, ptr %field50, align 8, !dbg !410
  %self51 = load i64, ptr %self, align 8, !dbg !410
  %a.ptr52 = inttoptr i64 %self51 to ptr, !dbg !410
  %call53 = call ptr @Parser.parse_expr(ptr %a.ptr52), !dbg !410
  %r.nat54 = ptrtoint ptr %call53 to i64, !dbg !410
  %field55 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !410
  store i64 %r.nat54, ptr %field55, align 8, !dbg !410
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !410
  %call56 = call i64 @List.push(i64 %fields49, i64 %struct.i64), !dbg !410
  br label %merge36, !dbg !410

merge36:                                          ; preds = %else35, %then34
  %ifval57 = phi i64 [ %enum, %then34 ], [ %call56, %else35 ], !dbg !410
  %self58 = load i64, ptr %self, align 8, !dbg !410
  %call59 = call i64 @Parser.skip_newlines(i64 %self58), !dbg !410
  %self60 = load i64, ptr %self, align 8, !dbg !410
  %etag61 = call i64 @TokenKind.Comma(), !dbg !410
  %call62 = call i64 @Parser.check(i64 %self60, i64 %etag61), !dbg !410
  %cond63 = trunc i64 %call62 to i1, !dbg !410
  br i1 %cond63, label %then64, label %else65, !dbg !410

then64:                                           ; preds = %merge36
  %self67 = load i64, ptr %self, align 8, !dbg !410
  %call68 = call i64 @Parser.advance(i64 %self67), !dbg !410
  br label %merge66, !dbg !410

else65:                                           ; preds = %merge36
  br label %merge66, !dbg !410

merge66:                                          ; preds = %else65, %then64
  %ifval69 = phi i64 [ %call68, %then64 ], [ 0, %else65 ], !dbg !410
  %self70 = load i64, ptr %self, align 8, !dbg !410
  %call71 = call i64 @Parser.skip_newlines(i64 %self70), !dbg !410
  %cur = load i64, ptr %steps, align 8, !dbg !412
  %addaug = add i64 %cur, 1, !dbg !412
  store i64 %addaug, ptr %steps, align 8, !dbg !412
  br label %while.cond, !dbg !412
}

define i64 @Parser.parse_array_literal(ptr %0) !dbg !413 {
entry:
  %self = alloca ptr, align 8, !dbg !404
  store ptr %0, ptr %self, align 8, !dbg !404
  %self1 = load i64, ptr %self, align 8, !dbg !419
  %etag = call i64 @TokenKind.LBracket(), !dbg !419
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !419
  %lb = alloca i64, align 8, !dbg !419
  store i64 %call, ptr %lb, align 8, !dbg !419
    #dbg_declare(ptr %lb, !415, !DIExpression(), !420)
  %elems = alloca i64, align 8, !dbg !421
  %call2 = call i64 @List.new(), !dbg !421
  store i64 %call2, ptr %elems, align 8, !dbg !421
    #dbg_declare(ptr %elems, !416, !DIExpression(), !422)
  %self3 = load i64, ptr %self, align 8, !dbg !421
  %call4 = call i64 @Parser.skip_newlines(i64 %self3), !dbg !421
  %steps = alloca i64, align 8, !dbg !423
  store i64 0, ptr %steps, align 8, !dbg !423
    #dbg_declare(ptr %steps, !417, !DIExpression(), !424)
  br label %while.cond, !dbg !425

while.cond:                                       ; preds = %merge23, %entry
  %self5 = load i64, ptr %self, align 8, !dbg !425
  %etag6 = call i64 @TokenKind.RBracket(), !dbg !425
  %call7 = call i64 @Parser.check(i64 %self5, i64 %etag6), !dbg !425
  %not.cmp = icmp eq i64 %call7, 0, !dbg !425
  %not = zext i1 %not.cmp to i64, !dbg !425
  %and.l = trunc i64 %not to i1, !dbg !425
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !425

while.body:                                       ; preds = %and.merge
  %steps12 = load i64, ptr %steps, align 8, !dbg !425
  %ge = icmp sge i64 %steps12, 2048, !dbg !425
  %ge.i64 = zext i1 %ge to i64, !dbg !425
  %cond13 = trunc i64 %ge.i64 to i1, !dbg !425
  br i1 %cond13, label %then, label %else, !dbg !425

while.end:                                        ; preds = %then33, %then, %and.merge
  %self45 = load i64, ptr %self, align 8, !dbg !426
  %etag46 = call i64 @TokenKind.RBracket(), !dbg !426
  %call47 = call i64 @Parser.expect_pos(i64 %self45, i64 %etag46), !dbg !426
  %rb = alloca i64, align 8, !dbg !426
  store i64 %call47, ptr %rb, align 8, !dbg !426
    #dbg_declare(ptr %rb, !418, !DIExpression(), !427)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !428
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !428
  store i64 %call, ptr %field, align 8, !dbg !428
  %elems48 = load i64, ptr %elems, align 8, !dbg !428
  %field49 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !428
  store i64 %elems48, ptr %field49, align 8, !dbg !428
  %field50 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !428
  store i64 %call47, ptr %field50, align 8, !dbg !428
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !428
  %enum.ptr = call ptr @Expr.ArrayLiteral(i64 %struct.i64), !dbg !428
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !428
  ret i64 %enum.i64, !dbg !428

and.rhs:                                          ; preds = %while.cond
  %self8 = load i64, ptr %self, align 8, !dbg !425
  %call9 = call i64 @Parser.at_end(i64 %self8), !dbg !425
  %not.cmp10 = icmp eq i64 %call9, 0, !dbg !425
  %not11 = zext i1 %not.cmp10 to i64, !dbg !425
  %and.r = trunc i64 %not11 to i1, !dbg !425
  br label %and.merge, !dbg !425

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not11, %and.rhs ], !dbg !425
  %cond = trunc i64 %and to i1, !dbg !425
  br i1 %cond, label %while.body, label %while.end, !dbg !425

then:                                             ; preds = %while.body
  %self14 = load i64, ptr %self, align 8, !dbg !425
  %self15 = load i64, ptr %self, align 8, !dbg !425
  %call16 = call i64 @Parser.cur_pos(i64 %self15), !dbg !425
  %call17 = call i64 @Parser.error(i64 %self14, i64 %call16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !425
  br label %while.end, !dbg !429

else:                                             ; preds = %while.body
  br label %merge, !dbg !429

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !429
  %elems18 = load i64, ptr %elems, align 8, !dbg !429
  %call19 = call i64 @List.len(i64 %elems18), !dbg !429
  %gt = icmp sgt i64 %call19, 0, !dbg !429
  %gt.i64 = zext i1 %gt to i64, !dbg !429
  %cond20 = trunc i64 %gt.i64 to i1, !dbg !429
  br i1 %cond20, label %then21, label %else22, !dbg !429

post.break:                                       ; No predecessors!
  br label %merge, !dbg !429

then21:                                           ; preds = %merge
  %self24 = load i64, ptr %self, align 8, !dbg !429
  %etag25 = call i64 @TokenKind.Comma(), !dbg !429
  %call26 = call i64 @Parser.expect(i64 %self24, i64 %etag25), !dbg !429
  %self27 = load i64, ptr %self, align 8, !dbg !429
  %call28 = call i64 @Parser.skip_newlines(i64 %self27), !dbg !429
  %self29 = load i64, ptr %self, align 8, !dbg !429
  %etag30 = call i64 @TokenKind.RBracket(), !dbg !429
  %call31 = call i64 @Parser.check(i64 %self29, i64 %etag30), !dbg !429
  %cond32 = trunc i64 %call31 to i1, !dbg !429
  br i1 %cond32, label %then33, label %else34, !dbg !429

else22:                                           ; preds = %merge
  br label %merge23, !dbg !430

merge23:                                          ; preds = %else22, %merge35
  %ifval38 = phi i64 [ %ifval37, %merge35 ], [ 0, %else22 ], !dbg !430
  %elems39 = load i64, ptr %elems, align 8, !dbg !430
  %self40 = load i64, ptr %self, align 8, !dbg !430
  %a.ptr = inttoptr i64 %self40 to ptr, !dbg !430
  %call41 = call ptr @Parser.parse_expr(ptr %a.ptr), !dbg !430
  %r.nat = ptrtoint ptr %call41 to i64, !dbg !430
  %call42 = call i64 @List.push(i64 %elems39, i64 %r.nat), !dbg !430
  %self43 = load i64, ptr %self, align 8, !dbg !430
  %call44 = call i64 @Parser.skip_newlines(i64 %self43), !dbg !430
  %cur = load i64, ptr %steps, align 8, !dbg !431
  %addaug = add i64 %cur, 1, !dbg !431
  store i64 %addaug, ptr %steps, align 8, !dbg !431
  br label %while.cond, !dbg !431

then33:                                           ; preds = %then21
  br label %while.end, !dbg !430

else34:                                           ; preds = %then21
  br label %merge35, !dbg !430

merge35:                                          ; preds = %else34, %post.break36
  %ifval37 = phi i64 [ 0, %post.break36 ], [ 0, %else34 ], !dbg !430
  br label %merge23, !dbg !430

post.break36:                                     ; No predecessors!
  br label %merge35, !dbg !430
}

declare i64 @TokenKind.KwIf()

define i64 @Parser.parse_if_expr(ptr %0) !dbg !432 {
entry:
  %self = alloca ptr, align 8, !dbg !428
  store ptr %0, ptr %self, align 8, !dbg !428
  %self1 = load i64, ptr %self, align 8, !dbg !438
  %etag = call i64 @TokenKind.KwIf(), !dbg !438
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !438
  %if_pos = alloca i64, align 8, !dbg !438
  store i64 %call, ptr %if_pos, align 8, !dbg !438
    #dbg_declare(ptr %if_pos, !434, !DIExpression(), !439)
  %self2 = load i64, ptr %self, align 8, !dbg !440
  %a.ptr = inttoptr i64 %self2 to ptr, !dbg !440
  %call3 = call ptr @Parser.parse_expr(ptr %a.ptr), !dbg !440
  %r.nat = ptrtoint ptr %call3 to i64, !dbg !440
  %cond = alloca i64, align 8, !dbg !440
  store i64 %r.nat, ptr %cond, align 8, !dbg !440
    #dbg_declare(ptr %cond, !435, !DIExpression(), !441)
  %self4 = load i64, ptr %self, align 8, !dbg !440
  %call5 = call i64 @Parser.skip_newlines(i64 %self4), !dbg !440
  %self6 = load i64, ptr %self, align 8, !dbg !442
  %call7 = call i64 @Parser.parse_block(i64 %self6), !dbg !442
  %then_block = alloca i64, align 8, !dbg !442
  store i64 %call7, ptr %then_block, align 8, !dbg !442
    #dbg_declare(ptr %then_block, !436, !DIExpression(), !443)
  %else_branch = alloca i64, align 8, !dbg !444
  %etag8 = call i64 @Option.None(), !dbg !444
  store i64 %etag8, ptr %else_branch, align 8, !dbg !444
    #dbg_declare(ptr %else_branch, !437, !DIExpression(), !445)
  %self9 = load i64, ptr %self, align 8, !dbg !444
  %call10 = call i64 @Parser.skip_newlines(i64 %self9), !dbg !444
  %self11 = load i64, ptr %self, align 8, !dbg !444
  %etag12 = call i64 @TokenKind.KwElse(), !dbg !444
  %call13 = call i64 @Parser.check(i64 %self11, i64 %etag12), !dbg !444
  %cond14 = trunc i64 %call13 to i1, !dbg !444
  br i1 %cond14, label %then, label %else, !dbg !444

then:                                             ; preds = %entry
  %self15 = load i64, ptr %self, align 8, !dbg !444
  %call16 = call i64 @Parser.advance(i64 %self15), !dbg !444
  %self17 = load i64, ptr %self, align 8, !dbg !444
  %call18 = call i64 @Parser.skip_newlines(i64 %self17), !dbg !444
  %self19 = load i64, ptr %self, align 8, !dbg !444
  %etag20 = call i64 @TokenKind.KwIf(), !dbg !444
  %call21 = call i64 @Parser.check(i64 %self19, i64 %etag20), !dbg !444
  %cond22 = trunc i64 %call21 to i1, !dbg !444
  br i1 %cond22, label %then23, label %else24, !dbg !444

else:                                             ; preds = %entry
  br label %merge, !dbg !446

merge:                                            ; preds = %else, %merge25
  %ifval35 = phi i64 [ %ifval, %merge25 ], [ 0, %else ], !dbg !446
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !447
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !447
  store i64 %call, ptr %field, align 8, !dbg !447
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !447
  store i64 %r.nat, ptr %field36, align 8, !dbg !447
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !447
  store i64 %call7, ptr %field37, align 8, !dbg !447
  %else_branch38 = load i64, ptr %else_branch, align 8, !dbg !447
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !447
  store i64 %else_branch38, ptr %field39, align 8, !dbg !447
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !447
  %enum.ptr40 = call ptr @Expr.If(i64 %struct.i64), !dbg !447
  %enum.i6441 = ptrtoint ptr %enum.ptr40 to i64, !dbg !447
  ret i64 %enum.i6441, !dbg !447

then23:                                           ; preds = %then
  %tag = call i64 @Option.Some(), !dbg !448
  %self26 = load i64, ptr %self, align 8, !dbg !448
  %a.ptr27 = inttoptr i64 %self26 to ptr, !dbg !448
  %call28 = call ptr @Parser.parse_if_expr(ptr %a.ptr27), !dbg !448
  %r.nat29 = ptrtoint ptr %call28 to i64, !dbg !448
  %shl = shl i64 %r.nat29, 8, !dbg !448
  %enum = or i64 %shl, %tag, !dbg !448
  store i64 %enum, ptr %else_branch, align 8, !dbg !448
  br label %merge25, !dbg !448

else24:                                           ; preds = %then
  %tag30 = call i64 @Option.Some(), !dbg !446
  %self31 = load i64, ptr %self, align 8, !dbg !446
  %call32 = call i64 @Parser.parse_block(i64 %self31), !dbg !446
  %enum.ptr = call ptr @Expr.Block(i64 %call32), !dbg !446
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !446
  %shl33 = shl i64 %enum.i64, 8, !dbg !446
  %enum34 = or i64 %shl33, %tag30, !dbg !446
  store i64 %enum34, ptr %else_branch, align 8, !dbg !446
  br label %merge25, !dbg !446

merge25:                                          ; preds = %else24, %then23
  %ifval = phi i64 [ %enum, %then23 ], [ %enum34, %else24 ], !dbg !446
  br label %merge, !dbg !446
}

declare i64 @TokenKind.KwMatch()

define i64 @Parser.parse_match_expr(ptr %0) !dbg !449 {
entry:
  %self = alloca ptr, align 8, !dbg !447
  store ptr %0, ptr %self, align 8, !dbg !447
  %self1 = load i64, ptr %self, align 8, !dbg !461
  %etag = call i64 @TokenKind.KwMatch(), !dbg !461
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !461
  %match_pos = alloca i64, align 8, !dbg !461
  store i64 %call, ptr %match_pos, align 8, !dbg !461
    #dbg_declare(ptr %match_pos, !451, !DIExpression(), !462)
  %self2 = load i64, ptr %self, align 8, !dbg !463
  %a.ptr = inttoptr i64 %self2 to ptr, !dbg !463
  %call3 = call ptr @Parser.parse_expr(ptr %a.ptr), !dbg !463
  %r.nat = ptrtoint ptr %call3 to i64, !dbg !463
  %subject = alloca i64, align 8, !dbg !463
  store i64 %r.nat, ptr %subject, align 8, !dbg !463
    #dbg_declare(ptr %subject, !452, !DIExpression(), !464)
  %self4 = load i64, ptr %self, align 8, !dbg !463
  %call5 = call i64 @Parser.skip_newlines(i64 %self4), !dbg !463
  %self6 = load i64, ptr %self, align 8, !dbg !463
  %etag7 = call i64 @TokenKind.LBrace(), !dbg !463
  %call8 = call i64 @Parser.expect(i64 %self6, i64 %etag7), !dbg !463
  %self9 = load i64, ptr %self, align 8, !dbg !463
  %call10 = call i64 @Parser.skip_newlines(i64 %self9), !dbg !463
  %arms = alloca i64, align 8, !dbg !465
  %call11 = call i64 @List.new(), !dbg !465
  store i64 %call11, ptr %arms, align 8, !dbg !465
    #dbg_declare(ptr %arms, !453, !DIExpression(), !466)
  %arm_steps = alloca i64, align 8, !dbg !467
  store i64 0, ptr %arm_steps, align 8, !dbg !467
    #dbg_declare(ptr %arm_steps, !454, !DIExpression(), !468)
  br label %while.cond, !dbg !469

while.cond:                                       ; preds = %merge142, %entry
  %self12 = load i64, ptr %self, align 8, !dbg !469
  %etag13 = call i64 @TokenKind.RBrace(), !dbg !469
  %call14 = call i64 @Parser.check(i64 %self12, i64 %etag13), !dbg !469
  %not.cmp = icmp eq i64 %call14, 0, !dbg !469
  %not = zext i1 %not.cmp to i64, !dbg !469
  %and.l = trunc i64 %not to i1, !dbg !469
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !469

while.body:                                       ; preds = %and.merge
  %arm_steps19 = load i64, ptr %arm_steps, align 8, !dbg !469
  %ge = icmp sge i64 %arm_steps19, 4096, !dbg !469
  %ge.i64 = zext i1 %ge to i64, !dbg !469
  %cond20 = trunc i64 %ge.i64 to i1, !dbg !469
  br i1 %cond20, label %then, label %else, !dbg !469

while.end:                                        ; preds = %then32, %then, %and.merge
  %self159 = load i64, ptr %self, align 8, !dbg !470
  %etag160 = call i64 @TokenKind.RBrace(), !dbg !470
  %call161 = call i64 @Parser.expect(i64 %self159, i64 %etag160), !dbg !470
  %struct162 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !471
  %field163 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct162, i32 0, i32 0, !dbg !471
  store i64 %call, ptr %field163, align 8, !dbg !471
  %field164 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct162, i32 0, i32 1, !dbg !471
  store i64 %r.nat, ptr %field164, align 8, !dbg !471
  %arms165 = load i64, ptr %arms, align 8, !dbg !471
  %field166 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct162, i32 0, i32 2, !dbg !471
  store i64 %arms165, ptr %field166, align 8, !dbg !471
  %struct.i64167 = ptrtoint ptr %struct162 to i64, !dbg !471
  %enum.ptr168 = call ptr @Expr.Match(i64 %struct.i64167), !dbg !471
  %enum.i64169 = ptrtoint ptr %enum.ptr168 to i64, !dbg !471
  ret i64 %enum.i64169, !dbg !471

and.rhs:                                          ; preds = %while.cond
  %self15 = load i64, ptr %self, align 8, !dbg !469
  %call16 = call i64 @Parser.at_end(i64 %self15), !dbg !469
  %not.cmp17 = icmp eq i64 %call16, 0, !dbg !469
  %not18 = zext i1 %not.cmp17 to i64, !dbg !469
  %and.r = trunc i64 %not18 to i1, !dbg !469
  br label %and.merge, !dbg !469

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not18, %and.rhs ], !dbg !469
  %cond = trunc i64 %and to i1, !dbg !469
  br i1 %cond, label %while.body, label %while.end, !dbg !469

then:                                             ; preds = %while.body
  %self21 = load i64, ptr %self, align 8, !dbg !469
  %self22 = load i64, ptr %self, align 8, !dbg !469
  %call23 = call i64 @Parser.cur_pos(i64 %self22), !dbg !469
  %call24 = call i64 @Parser.error(i64 %self21, i64 %call23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !469
  br label %while.end, !dbg !472

else:                                             ; preds = %while.body
  br label %merge, !dbg !472

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !472
  %self25 = load i64, ptr %self, align 8, !dbg !473
  %xm.ptr = inttoptr i64 %self25 to ptr, !dbg !473
  %fget = call i64 @Parser.__field_get_pos(ptr %xm.ptr), !dbg !473
  %before = alloca i64, align 8, !dbg !473
  store i64 %fget, ptr %before, align 8, !dbg !473
    #dbg_declare(ptr %before, !455, !DIExpression(), !474)
  %self26 = load i64, ptr %self, align 8, !dbg !473
  %call27 = call i64 @Parser.skip_newlines(i64 %self26), !dbg !473
  %self28 = load i64, ptr %self, align 8, !dbg !473
  %etag29 = call i64 @TokenKind.RBrace(), !dbg !473
  %call30 = call i64 @Parser.check(i64 %self28, i64 %etag29), !dbg !473
  %cond31 = trunc i64 %call30 to i1, !dbg !473
  br i1 %cond31, label %then32, label %else33, !dbg !473

post.break:                                       ; No predecessors!
  br label %merge, !dbg !472

then32:                                           ; preds = %merge
  br label %while.end, !dbg !475

else33:                                           ; preds = %merge
  br label %merge34, !dbg !475

merge34:                                          ; preds = %else33, %post.break35
  %ifval36 = phi i64 [ 0, %post.break35 ], [ 0, %else33 ], !dbg !475
  %self37 = load i64, ptr %self, align 8, !dbg !476
  %call38 = call i64 @Parser.parse_pattern(i64 %self37), !dbg !476
  %pattern = alloca i64, align 8, !dbg !476
  store i64 %call38, ptr %pattern, align 8, !dbg !476
    #dbg_declare(ptr %pattern, !456, !DIExpression(), !477)
  %arrow_pos = alloca i64, align 8, !dbg !478
  %self39 = load i64, ptr %self, align 8, !dbg !478
  %call40 = call i64 @Parser.cur_pos(i64 %self39), !dbg !478
  store i64 %call40, ptr %arrow_pos, align 8, !dbg !478
    #dbg_declare(ptr %arrow_pos, !457, !DIExpression(), !479)
  %self41 = load i64, ptr %self, align 8, !dbg !478
  %etag42 = call i64 @TokenKind.FatArrow(), !dbg !478
  %call43 = call i64 @Parser.check(i64 %self41, i64 %etag42), !dbg !478
  %cond44 = trunc i64 %call43 to i1, !dbg !478
  br i1 %cond44, label %then45, label %else46, !dbg !478

post.break35:                                     ; No predecessors!
  br label %merge34, !dbg !475

then45:                                           ; preds = %merge34
  %self48 = load i64, ptr %self, align 8, !dbg !480
  %call49 = call i64 @Parser.advance_pos(i64 %self48), !dbg !480
  store i64 %call49, ptr %arrow_pos, align 8, !dbg !480
  br label %merge47, !dbg !480

else46:                                           ; preds = %merge34
  %self50 = load i64, ptr %self, align 8, !dbg !480
  %etag51 = call i64 @TokenKind.Assign(), !dbg !480
  %call52 = call i64 @Parser.check(i64 %self50, i64 %etag51), !dbg !480
  %and.l53 = trunc i64 %call52 to i1, !dbg !480
  br i1 %and.l53, label %and.rhs54, label %and.merge55, !dbg !480

merge47:                                          ; preds = %merge64, %then45
  %ifval74 = phi i64 [ %call49, %then45 ], [ %ifval73, %merge64 ], !dbg !481
  %body = alloca ptr, align 8, !dbg !482
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !482
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !482
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !482
  %self75 = load i64, ptr %self, align 8, !dbg !482
  %call76 = call i64 @Parser.cur_pos(i64 %self75), !dbg !482
  %field77 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !482
  store i64 %call76, ptr %field77, align 8, !dbg !482
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !482
  %enum.ptr = call ptr @Expr.Ident(i64 %struct.i64), !dbg !482
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !482
  store i64 %enum.i64, ptr %body, align 8, !dbg !482
    #dbg_declare(ptr %body, !458, !DIExpression(), !483)
  %consumed_newline = alloca i64, align 8, !dbg !484
  store i64 0, ptr %consumed_newline, align 8, !dbg !484
    #dbg_declare(ptr %consumed_newline, !459, !DIExpression(), !485)
  %self78 = load i64, ptr %self, align 8, !dbg !484
  %etag79 = call i64 @TokenKind.LBrace(), !dbg !484
  %call80 = call i64 @Parser.check(i64 %self78, i64 %etag79), !dbg !484
  %cond81 = trunc i64 %call80 to i1, !dbg !484
  br i1 %cond81, label %then82, label %else83, !dbg !484

and.rhs54:                                        ; preds = %else46
  %self56 = load i64, ptr %self, align 8, !dbg !480
  %call57 = call i64 @Parser.peek_kind(i64 %self56), !dbg !480
  %etag58 = call i64 @TokenKind.Gt(), !dbg !480
  %eq = icmp eq i64 %call57, %etag58, !dbg !480
  %eq.i64 = zext i1 %eq to i64, !dbg !480
  %and.r59 = trunc i64 %eq.i64 to i1, !dbg !480
  br label %and.merge55, !dbg !480

and.merge55:                                      ; preds = %and.rhs54, %else46
  %and60 = phi i64 [ 0, %else46 ], [ %eq.i64, %and.rhs54 ], !dbg !480
  %cond61 = trunc i64 %and60 to i1, !dbg !480
  br i1 %cond61, label %then62, label %else63, !dbg !480

then62:                                           ; preds = %and.merge55
  %self65 = load i64, ptr %self, align 8, !dbg !486
  %call66 = call i64 @Parser.advance_pos(i64 %self65), !dbg !486
  store i64 %call66, ptr %arrow_pos, align 8, !dbg !486
  %self67 = load i64, ptr %self, align 8, !dbg !486
  %etag68 = call i64 @TokenKind.Gt(), !dbg !486
  %call69 = call i64 @Parser.expect(i64 %self67, i64 %etag68), !dbg !486
  br label %merge64, !dbg !486

else63:                                           ; preds = %and.merge55
  %self70 = load i64, ptr %self, align 8, !dbg !481
  %etag71 = call i64 @TokenKind.FatArrow(), !dbg !481
  %call72 = call i64 @Parser.expect_pos(i64 %self70, i64 %etag71), !dbg !481
  store i64 %call72, ptr %arrow_pos, align 8, !dbg !481
  br label %merge64, !dbg !481

merge64:                                          ; preds = %else63, %then62
  %ifval73 = phi i64 [ %call69, %then62 ], [ %call72, %else63 ], !dbg !481
  br label %merge47, !dbg !481

then82:                                           ; preds = %merge47
  %self85 = load i64, ptr %self, align 8, !dbg !487
  %call86 = call i64 @Parser.parse_block(i64 %self85), !dbg !487
  %enum.ptr87 = call ptr @Expr.Block(i64 %call86), !dbg !487
  %enum.i6488 = ptrtoint ptr %enum.ptr87 to i64, !dbg !487
  store i64 %enum.i6488, ptr %body, align 8, !dbg !487
  br label %merge84, !dbg !487

else83:                                           ; preds = %merge47
  %self89 = load i64, ptr %self, align 8, !dbg !487
  %etag90 = call i64 @TokenKind.KwReturn(), !dbg !487
  %call91 = call i64 @Parser.check(i64 %self89, i64 %etag90), !dbg !487
  %cond92 = trunc i64 %call91 to i1, !dbg !487
  br i1 %cond92, label %then93, label %else94, !dbg !487

merge84:                                          ; preds = %merge95, %then82
  %ifval116 = phi i64 [ %enum.i6488, %then82 ], [ %ifval115, %merge95 ], !dbg !488
  %arms117 = load i64, ptr %arms, align 8, !dbg !488
  %struct118 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !488
  %field119 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct118, i32 0, i32 0, !dbg !488
  store i64 %call38, ptr %field119, align 8, !dbg !488
  %arrow_pos120 = load i64, ptr %arrow_pos, align 8, !dbg !488
  %field121 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct118, i32 0, i32 1, !dbg !488
  store i64 %arrow_pos120, ptr %field121, align 8, !dbg !488
  %body122 = load ptr, ptr %body, align 8, !dbg !488
  %v.i64 = ptrtoint ptr %body122 to i64, !dbg !488
  %field123 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct118, i32 0, i32 2, !dbg !488
  store i64 %v.i64, ptr %field123, align 8, !dbg !488
  %struct.i64124 = ptrtoint ptr %struct118 to i64, !dbg !488
  %call125 = call i64 @List.push(i64 %arms117, i64 %struct.i64124), !dbg !488
  %consumed_newline126 = load i64, ptr %consumed_newline, align 8, !dbg !488
  %not.cmp127 = icmp eq i64 %consumed_newline126, 0, !dbg !488
  %not128 = zext i1 %not.cmp127 to i64, !dbg !488
  %cond129 = trunc i64 %not128 to i1, !dbg !488
  br i1 %cond129, label %then130, label %else131, !dbg !488

then93:                                           ; preds = %else83
  %stmts = alloca i64, align 8, !dbg !489
  %call96 = call i64 @List.new(), !dbg !489
  store i64 %call96, ptr %stmts, align 8, !dbg !489
    #dbg_declare(ptr %stmts, !460, !DIExpression(), !490)
  %stmts97 = load i64, ptr %stmts, align 8, !dbg !489
  %self98 = load i64, ptr %self, align 8, !dbg !489
  %call99 = call i64 @Parser.parse_return_stmt(i64 %self98), !dbg !489
  %call100 = call i64 @List.push(i64 %stmts97, i64 %call99), !dbg !489
  %struct101 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !491
  %stmts102 = load i64, ptr %stmts, align 8, !dbg !491
  %field103 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct101, i32 0, i32 0, !dbg !491
  store i64 %stmts102, ptr %field103, align 8, !dbg !491
  %arrow_pos104 = load i64, ptr %arrow_pos, align 8, !dbg !491
  %field105 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct101, i32 0, i32 1, !dbg !491
  store i64 %arrow_pos104, ptr %field105, align 8, !dbg !491
  %arrow_pos106 = load i64, ptr %arrow_pos, align 8, !dbg !491
  %field107 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct101, i32 0, i32 2, !dbg !491
  store i64 %arrow_pos106, ptr %field107, align 8, !dbg !491
  %struct.i64108 = ptrtoint ptr %struct101 to i64, !dbg !491
  %enum.ptr109 = call ptr @Expr.Block(i64 %struct.i64108), !dbg !491
  %enum.i64110 = ptrtoint ptr %enum.ptr109 to i64, !dbg !491
  store i64 %enum.i64110, ptr %body, align 8, !dbg !491
  store i64 1, ptr %consumed_newline, align 8, !dbg !492
  br label %merge95, !dbg !492

else94:                                           ; preds = %else83
  %self111 = load i64, ptr %self, align 8, !dbg !488
  %a.ptr112 = inttoptr i64 %self111 to ptr, !dbg !488
  %call113 = call ptr @Parser.parse_expr(ptr %a.ptr112), !dbg !488
  %r.nat114 = ptrtoint ptr %call113 to i64, !dbg !488
  store i64 %r.nat114, ptr %body, align 8, !dbg !488
  br label %merge95, !dbg !488

merge95:                                          ; preds = %else94, %then93
  %ifval115 = phi i64 [ 1, %then93 ], [ %r.nat114, %else94 ], !dbg !488
  br label %merge84, !dbg !488

then130:                                          ; preds = %merge84
  %self133 = load i64, ptr %self, align 8, !dbg !488
  %call134 = call i64 @Parser.expect_newline(i64 %self133), !dbg !488
  br label %merge132, !dbg !488

else131:                                          ; preds = %merge84
  br label %merge132, !dbg !488

merge132:                                         ; preds = %else131, %then130
  %ifval135 = phi i64 [ %call134, %then130 ], [ 0, %else131 ], !dbg !488
  %self136 = load i64, ptr %self, align 8, !dbg !488
  %xm.ptr137 = inttoptr i64 %self136 to ptr, !dbg !488
  %fget138 = call i64 @Parser.__field_get_pos(ptr %xm.ptr137), !dbg !488
  %le = icmp sle i64 %fget138, %fget, !dbg !488
  %le.i64 = zext i1 %le to i64, !dbg !488
  %cond139 = trunc i64 %le.i64 to i1, !dbg !488
  br i1 %cond139, label %then140, label %else141, !dbg !488

then140:                                          ; preds = %merge132
  %self143 = load i64, ptr %self, align 8, !dbg !488
  %self144 = load i64, ptr %self, align 8, !dbg !488
  %call145 = call i64 @Parser.cur_pos(i64 %self144), !dbg !488
  %call146 = call i64 @Parser.error(i64 %self143, i64 %call145, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !488
  %self147 = load i64, ptr %self, align 8, !dbg !488
  %call148 = call i64 @Parser.at_end(i64 %self147), !dbg !488
  %not.cmp149 = icmp eq i64 %call148, 0, !dbg !488
  %not150 = zext i1 %not.cmp149 to i64, !dbg !488
  %cond151 = trunc i64 %not150 to i1, !dbg !488
  br i1 %cond151, label %then152, label %else153, !dbg !488

else141:                                          ; preds = %merge132
  br label %merge142, !dbg !488

merge142:                                         ; preds = %else141, %merge154
  %ifval158 = phi i64 [ %ifval157, %merge154 ], [ 0, %else141 ], !dbg !488
  %cur = load i64, ptr %arm_steps, align 8, !dbg !470
  %addaug = add i64 %cur, 1, !dbg !470
  store i64 %addaug, ptr %arm_steps, align 8, !dbg !470
  br label %while.cond, !dbg !470

then152:                                          ; preds = %then140
  %self155 = load i64, ptr %self, align 8, !dbg !488
  %call156 = call i64 @Parser.advance(i64 %self155), !dbg !488
  br label %merge154, !dbg !488

else153:                                          ; preds = %then140
  br label %merge154, !dbg !488

merge154:                                         ; preds = %else153, %then152
  %ifval157 = phi i64 [ %call156, %then152 ], [ 0, %else153 ], !dbg !488
  br label %merge142, !dbg !488
}

declare i64 @TokenKind.KwUnsafe()

define i64 @Parser.parse_unsafe_expr(ptr %0) !dbg !493 {
entry:
  %self = alloca ptr, align 8, !dbg !498
  store ptr %0, ptr %self, align 8, !dbg !498
  %self1 = load i64, ptr %self, align 8, !dbg !507
  %etag = call i64 @TokenKind.KwUnsafe(), !dbg !507
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !507
  %kw_pos = alloca i64, align 8, !dbg !507
  store i64 %call, ptr %kw_pos, align 8, !dbg !507
    #dbg_declare(ptr %kw_pos, !495, !DIExpression(), !508)
  %self2 = load i64, ptr %self, align 8, !dbg !507
  %etag3 = call i64 @TokenKind.LParen(), !dbg !507
  %call4 = call i64 @Parser.expect(i64 %self2, i64 %etag3), !dbg !507
  %reason = alloca ptr, align 8, !dbg !509
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %reason, align 8, !dbg !509
    #dbg_declare(ptr %reason, !496, !DIExpression(), !510)
  %self5 = load i64, ptr %self, align 8, !dbg !509
  %etag6 = call i64 @TokenKind.StringLit(), !dbg !509
  %call7 = call i64 @Parser.check(i64 %self5, i64 %etag6), !dbg !509
  %cond = trunc i64 %call7 to i1, !dbg !509
  br i1 %cond, label %then, label %else, !dbg !509

then:                                             ; preds = %entry
  %self8 = load i64, ptr %self, align 8, !dbg !511
  %call9 = call i64 @Parser.advance_lexeme(i64 %self8), !dbg !511
  store i64 %call9, ptr %reason, align 8, !dbg !511
  br label %merge, !dbg !511

else:                                             ; preds = %entry
  %self10 = load i64, ptr %self, align 8, !dbg !511
  %self11 = load i64, ptr %self, align 8, !dbg !511
  %call12 = call i64 @Parser.cur_pos(i64 %self11), !dbg !511
  %call13 = call i64 @Parser.error(i64 %self10, i64 %call12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !511
  br label %merge, !dbg !511

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call9, %then ], [ %call13, %else ], !dbg !511
  %self14 = load i64, ptr %self, align 8, !dbg !511
  %etag15 = call i64 @TokenKind.RParen(), !dbg !511
  %call16 = call i64 @Parser.expect(i64 %self14, i64 %etag15), !dbg !511
  %self17 = load i64, ptr %self, align 8, !dbg !511
  %call18 = call i64 @Parser.skip_newlines(i64 %self17), !dbg !511
  %self19 = load i64, ptr %self, align 8, !dbg !511
  %etag20 = call i64 @TokenKind.LBrace(), !dbg !511
  %call21 = call i64 @Parser.check(i64 %self19, i64 %etag20), !dbg !511
  %not.cmp = icmp eq i64 %call21, 0, !dbg !511
  %not = zext i1 %not.cmp to i64, !dbg !511
  %cond22 = trunc i64 %not to i1, !dbg !511
  br i1 %cond22, label %then23, label %else24, !dbg !511

then23:                                           ; preds = %merge
  %self26 = load i64, ptr %self, align 8, !dbg !511
  %self27 = load i64, ptr %self, align 8, !dbg !511
  %call28 = call i64 @Parser.cur_pos(i64 %self27), !dbg !511
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !511
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !511
  %call29 = call i64 @Parser.error(i64 %self26, i64 %call28, i64 %concat.i64), !dbg !511
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !512
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !512
  store i64 %call, ptr %field, align 8, !dbg !512
  %reason30 = load ptr, ptr %reason, align 8, !dbg !512
  %v.i64 = ptrtoint ptr %reason30 to i64, !dbg !512
  %field31 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !512
  store i64 %v.i64, ptr %field31, align 8, !dbg !512
  %struct32 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !512
  %call33 = call i64 @List.new(), !dbg !512
  %field34 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 0, !dbg !512
  store i64 %call33, ptr %field34, align 8, !dbg !512
  %field35 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 1, !dbg !512
  store i64 %call, ptr %field35, align 8, !dbg !512
  %field36 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 2, !dbg !512
  store i64 %call, ptr %field36, align 8, !dbg !512
  %struct.i64 = ptrtoint ptr %struct32 to i64, !dbg !512
  %field37 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !512
  store i64 %struct.i64, ptr %field37, align 8, !dbg !512
  %struct.i6438 = ptrtoint ptr %struct to i64, !dbg !512
  %enum.ptr = call ptr @Expr.Unsafe(i64 %struct.i6438), !dbg !512
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !512
  ret i64 %enum.i64, !dbg !512

else24:                                           ; preds = %merge
  br label %merge25, !dbg !512

merge25:                                          ; preds = %else24
  %self39 = load i64, ptr %self, align 8, !dbg !513
  %call40 = call i64 @Parser.parse_block(i64 %self39), !dbg !513
  %body = alloca i64, align 8, !dbg !513
  store i64 %call40, ptr %body, align 8, !dbg !513
    #dbg_declare(ptr %body, !497, !DIExpression(), !514)
  %struct41 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !515
  %field42 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct41, i32 0, i32 0, !dbg !515
  store i64 %call, ptr %field42, align 8, !dbg !515
  %reason43 = load ptr, ptr %reason, align 8, !dbg !515
  %v.i6444 = ptrtoint ptr %reason43 to i64, !dbg !515
  %field45 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct41, i32 0, i32 1, !dbg !515
  store i64 %v.i6444, ptr %field45, align 8, !dbg !515
  %field46 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct41, i32 0, i32 2, !dbg !515
  store i64 %call40, ptr %field46, align 8, !dbg !515
  %struct.i6447 = ptrtoint ptr %struct41 to i64, !dbg !515
  %enum.ptr48 = call ptr @Expr.Unsafe(i64 %struct.i6447), !dbg !515
  %enum.i6449 = ptrtoint ptr %enum.ptr48 to i64, !dbg !515
  ret i64 %enum.i6449, !dbg !515
}

define i64 @Parser.parse_closure(ptr %0) !dbg !499 {
entry:
  %self = alloca ptr, align 8, !dbg !471
  store ptr %0, ptr %self, align 8, !dbg !471
  %self1 = load i64, ptr %self, align 8, !dbg !516
  %etag = call i64 @TokenKind.Pipe(), !dbg !516
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !516
  %pipe_pos = alloca i64, align 8, !dbg !516
  store i64 %call, ptr %pipe_pos, align 8, !dbg !516
    #dbg_declare(ptr %pipe_pos, !501, !DIExpression(), !517)
  %params = alloca i64, align 8, !dbg !518
  %call2 = call i64 @List.new(), !dbg !518
  store i64 %call2, ptr %params, align 8, !dbg !518
    #dbg_declare(ptr %params, !502, !DIExpression(), !519)
  %steps = alloca i64, align 8, !dbg !520
  store i64 0, ptr %steps, align 8, !dbg !520
    #dbg_declare(ptr %steps, !503, !DIExpression(), !521)
  br label %while.cond, !dbg !522

while.cond:                                       ; preds = %merge49, %entry
  %self3 = load i64, ptr %self, align 8, !dbg !522
  %etag4 = call i64 @TokenKind.Pipe(), !dbg !522
  %call5 = call i64 @Parser.check(i64 %self3, i64 %etag4), !dbg !522
  %not.cmp = icmp eq i64 %call5, 0, !dbg !522
  %not = zext i1 %not.cmp to i64, !dbg !522
  %and.l = trunc i64 %not to i1, !dbg !522
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !522

while.body:                                       ; preds = %and.merge
  %steps10 = load i64, ptr %steps, align 8, !dbg !522
  %ge = icmp sge i64 %steps10, 1024, !dbg !522
  %ge.i64 = zext i1 %ge to i64, !dbg !522
  %cond11 = trunc i64 %ge.i64 to i1, !dbg !522
  br i1 %cond11, label %then, label %else, !dbg !522

while.end:                                        ; preds = %then31, %then, %and.merge
  %self62 = load i64, ptr %self, align 8, !dbg !523
  %etag63 = call i64 @TokenKind.Pipe(), !dbg !523
  %call64 = call i64 @Parser.expect(i64 %self62, i64 %etag63), !dbg !523
  %struct65 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !498
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 0, !dbg !498
  store i64 %call, ptr %field66, align 8, !dbg !498
  %params67 = load i64, ptr %params, align 8, !dbg !498
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 1, !dbg !498
  store i64 %params67, ptr %field68, align 8, !dbg !498
  %etag69 = call i64 @Option.None(), !dbg !498
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 2, !dbg !498
  store i64 %etag69, ptr %field70, align 8, !dbg !498
  %self71 = load i64, ptr %self, align 8, !dbg !498
  %a.ptr = inttoptr i64 %self71 to ptr, !dbg !498
  %call72 = call ptr @Parser.parse_expr(ptr %a.ptr), !dbg !498
  %r.nat = ptrtoint ptr %call72 to i64, !dbg !498
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 3, !dbg !498
  store i64 %r.nat, ptr %field73, align 8, !dbg !498
  %struct.i6474 = ptrtoint ptr %struct65 to i64, !dbg !498
  %enum.ptr = call ptr @Expr.Closure(i64 %struct.i6474), !dbg !498
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !498
  ret i64 %enum.i64, !dbg !498

and.rhs:                                          ; preds = %while.cond
  %self6 = load i64, ptr %self, align 8, !dbg !522
  %call7 = call i64 @Parser.at_end(i64 %self6), !dbg !522
  %not.cmp8 = icmp eq i64 %call7, 0, !dbg !522
  %not9 = zext i1 %not.cmp8 to i64, !dbg !522
  %and.r = trunc i64 %not9 to i1, !dbg !522
  br label %and.merge, !dbg !522

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not9, %and.rhs ], !dbg !522
  %cond = trunc i64 %and to i1, !dbg !522
  br i1 %cond, label %while.body, label %while.end, !dbg !522

then:                                             ; preds = %while.body
  %self12 = load i64, ptr %self, align 8, !dbg !522
  %self13 = load i64, ptr %self, align 8, !dbg !522
  %call14 = call i64 @Parser.cur_pos(i64 %self13), !dbg !522
  %call15 = call i64 @Parser.error(i64 %self12, i64 %call14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !522
  br label %while.end, !dbg !524

else:                                             ; preds = %while.body
  br label %merge, !dbg !524

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !524
  %params16 = load i64, ptr %params, align 8, !dbg !524
  %call17 = call i64 @List.len(i64 %params16), !dbg !524
  %gt = icmp sgt i64 %call17, 0, !dbg !524
  %gt.i64 = zext i1 %gt to i64, !dbg !524
  %cond18 = trunc i64 %gt.i64 to i1, !dbg !524
  br i1 %cond18, label %then19, label %else20, !dbg !524

post.break:                                       ; No predecessors!
  br label %merge, !dbg !524

then19:                                           ; preds = %merge
  %self22 = load i64, ptr %self, align 8, !dbg !524
  %etag23 = call i64 @TokenKind.Comma(), !dbg !524
  %call24 = call i64 @Parser.expect(i64 %self22, i64 %etag23), !dbg !524
  %self25 = load i64, ptr %self, align 8, !dbg !524
  %call26 = call i64 @Parser.skip_newlines(i64 %self25), !dbg !524
  %self27 = load i64, ptr %self, align 8, !dbg !524
  %etag28 = call i64 @TokenKind.Pipe(), !dbg !524
  %call29 = call i64 @Parser.check(i64 %self27, i64 %etag28), !dbg !524
  %cond30 = trunc i64 %call29 to i1, !dbg !524
  br i1 %cond30, label %then31, label %else32, !dbg !524

else20:                                           ; preds = %merge
  br label %merge21, !dbg !525

merge21:                                          ; preds = %else20, %merge33
  %ifval36 = phi i64 [ %ifval35, %merge33 ], [ 0, %else20 ], !dbg !525
  %self37 = load i64, ptr %self, align 8, !dbg !526
  %call38 = call i64 @Parser.cur_pos(i64 %self37), !dbg !526
  %p_pos = alloca i64, align 8, !dbg !526
  store i64 %call38, ptr %p_pos, align 8, !dbg !526
    #dbg_declare(ptr %p_pos, !504, !DIExpression(), !527)
  %self39 = load i64, ptr %self, align 8, !dbg !528
  %etag40 = call i64 @TokenKind.Ident(), !dbg !528
  %call41 = call i64 @Parser.expect_lexeme(i64 %self39, i64 %etag40), !dbg !528
  %p_name = alloca i64, align 8, !dbg !528
  store i64 %call41, ptr %p_name, align 8, !dbg !528
    #dbg_declare(ptr %p_name, !505, !DIExpression(), !529)
  %p_type = alloca i64, align 8, !dbg !530
  %etag42 = call i64 @Option.None(), !dbg !530
  store i64 %etag42, ptr %p_type, align 8, !dbg !530
    #dbg_declare(ptr %p_type, !506, !DIExpression(), !531)
  %self43 = load i64, ptr %self, align 8, !dbg !530
  %etag44 = call i64 @TokenKind.Colon(), !dbg !530
  %call45 = call i64 @Parser.check(i64 %self43, i64 %etag44), !dbg !530
  %cond46 = trunc i64 %call45 to i1, !dbg !530
  br i1 %cond46, label %then47, label %else48, !dbg !530

then31:                                           ; preds = %then19
  br label %while.end, !dbg !525

else32:                                           ; preds = %then19
  br label %merge33, !dbg !525

merge33:                                          ; preds = %else32, %post.break34
  %ifval35 = phi i64 [ 0, %post.break34 ], [ 0, %else32 ], !dbg !525
  br label %merge21, !dbg !525

post.break34:                                     ; No predecessors!
  br label %merge33, !dbg !525

then47:                                           ; preds = %merge21
  %self50 = load i64, ptr %self, align 8, !dbg !530
  %call51 = call i64 @Parser.advance(i64 %self50), !dbg !530
  %tag = call i64 @Option.Some(), !dbg !532
  %self52 = load i64, ptr %self, align 8, !dbg !532
  %call53 = call i64 @Parser.parse_type(i64 %self52), !dbg !532
  %shl = shl i64 %call53, 8, !dbg !532
  %enum = or i64 %shl, %tag, !dbg !532
  store i64 %enum, ptr %p_type, align 8, !dbg !532
  br label %merge49, !dbg !532

else48:                                           ; preds = %merge21
  br label %merge49, !dbg !532

merge49:                                          ; preds = %else48, %then47
  %ifval54 = phi i64 [ %enum, %then47 ], [ 0, %else48 ], !dbg !532
  %params55 = load i64, ptr %params, align 8, !dbg !532
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !532
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !532
  store i64 %call41, ptr %field, align 8, !dbg !532
  %field56 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !532
  store i64 %call38, ptr %field56, align 8, !dbg !532
  %p_type57 = load i64, ptr %p_type, align 8, !dbg !532
  %field58 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !532
  store i64 %p_type57, ptr %field58, align 8, !dbg !532
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !532
  %call59 = call i64 @List.push(i64 %params55, i64 %struct.i64), !dbg !532
  %self60 = load i64, ptr %self, align 8, !dbg !532
  %call61 = call i64 @Parser.skip_newlines(i64 %self60), !dbg !532
  %cur = load i64, ptr %steps, align 8, !dbg !523
  %addaug = add i64 %cur, 1, !dbg !523
  store i64 %addaug, ptr %steps, align 8, !dbg !523
  br label %while.cond, !dbg !523
}

declare i64 @TokenKind.DotDotDot()

declare i64 @Expr.Spread(i64)

declare ptr @__vela_string_concat(ptr, ptr)

define i1 @Parser.is_type_like_name(ptr %0, ptr %1) !dbg !357 {
entry:
  %self = alloca ptr, align 8, !dbg !289
  store ptr %0, ptr %self, align 8, !dbg !289
  %name = alloca ptr, align 8, !dbg !289
  store ptr %1, ptr %name, align 8, !dbg !289
  %name1 = load ptr, ptr %name, align 8, !dbg !289
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !289
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !289
  %call = call i64 @strlen(ptr %a.ptr), !dbg !289
  %eq = icmp eq i64 %call, 0, !dbg !289
  %eq.i64 = zext i1 %eq to i64, !dbg !289
  %cond = trunc i64 %eq.i64 to i1, !dbg !289
  br i1 %cond, label %then, label %else, !dbg !289

then:                                             ; preds = %entry
  ret i1 false, !dbg !533

else:                                             ; preds = %entry
  br label %merge, !dbg !533

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !534
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !534
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !534
  %call5 = call i64 @byte_at(ptr %a.ptr4, i64 0), !dbg !534
  %c0 = alloca i64, align 8, !dbg !534
  store i64 %call5, ptr %c0, align 8, !dbg !534
    #dbg_declare(ptr %c0, !359, !DIExpression(), !535)
  %ge = icmp sge i64 %call5, 65, !dbg !534
  %ge.i64 = zext i1 %ge to i64, !dbg !534
  %and.l = trunc i64 %ge.i64 to i1, !dbg !534
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !534

and.rhs:                                          ; preds = %merge
  %le = icmp sle i64 %call5, 90, !dbg !534
  %le.i64 = zext i1 %le to i64, !dbg !534
  %and.r = trunc i64 %le.i64 to i1, !dbg !534
  br label %and.merge, !dbg !534

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %le.i64, %and.rhs ], !dbg !534
  %cond6 = trunc i64 %and to i1, !dbg !534
  br i1 %cond6, label %then7, label %else8, !dbg !534

then7:                                            ; preds = %and.merge
  ret i1 true, !dbg !536

else8:                                            ; preds = %and.merge
  br label %merge9, !dbg !536

merge9:                                           ; preds = %else8
  %name10 = load ptr, ptr %name, align 8, !dbg !536
  %v.i6411 = ptrtoint ptr %name10 to i64, !dbg !536
  %a.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !536
  %call13 = call i64 @strlen(ptr %a.ptr12), !dbg !536
  %ne = icmp ne i64 %call13, 6, !dbg !536
  %ne.i64 = zext i1 %ne to i64, !dbg !536
  %cond14 = trunc i64 %ne.i64 to i1, !dbg !536
  br i1 %cond14, label %then15, label %else16, !dbg !536

then15:                                           ; preds = %merge9
  ret i1 false, !dbg !537

else16:                                           ; preds = %merge9
  br label %merge17, !dbg !537

merge17:                                          ; preds = %else16
  %name18 = load ptr, ptr %name, align 8, !dbg !356
  %v.i6419 = ptrtoint ptr %name18 to i64, !dbg !356
  %a.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !356
  %call21 = call i64 @byte_at(ptr %a.ptr20, i64 0), !dbg !356
  %eq22 = icmp eq i64 %call21, 115, !dbg !356
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !356
  %and.l24 = trunc i64 %eq.i6423 to i1, !dbg !356
  br i1 %and.l24, label %and.rhs25, label %and.merge26, !dbg !356

and.rhs25:                                        ; preds = %merge17
  %name27 = load ptr, ptr %name, align 8, !dbg !356
  %v.i6428 = ptrtoint ptr %name27 to i64, !dbg !356
  %a.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !356
  %call30 = call i64 @byte_at(ptr %a.ptr29, i64 1), !dbg !356
  %eq31 = icmp eq i64 %call30, 116, !dbg !356
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !356
  %and.r33 = trunc i64 %eq.i6432 to i1, !dbg !356
  br label %and.merge26, !dbg !356

and.merge26:                                      ; preds = %and.rhs25, %merge17
  %and34 = phi i64 [ 0, %merge17 ], [ %eq.i6432, %and.rhs25 ], !dbg !356
  %and.l35 = trunc i64 %and34 to i1, !dbg !356
  br i1 %and.l35, label %and.rhs36, label %and.merge37, !dbg !356

and.rhs36:                                        ; preds = %and.merge26
  %name38 = load ptr, ptr %name, align 8, !dbg !356
  %v.i6439 = ptrtoint ptr %name38 to i64, !dbg !356
  %a.ptr40 = inttoptr i64 %v.i6439 to ptr, !dbg !356
  %call41 = call i64 @byte_at(ptr %a.ptr40, i64 2), !dbg !356
  %eq42 = icmp eq i64 %call41, 114, !dbg !356
  %eq.i6443 = zext i1 %eq42 to i64, !dbg !356
  %and.r44 = trunc i64 %eq.i6443 to i1, !dbg !356
  br label %and.merge37, !dbg !356

and.merge37:                                      ; preds = %and.rhs36, %and.merge26
  %and45 = phi i64 [ 0, %and.merge26 ], [ %eq.i6443, %and.rhs36 ], !dbg !356
  %and.l46 = trunc i64 %and45 to i1, !dbg !356
  br i1 %and.l46, label %and.rhs47, label %and.merge48, !dbg !356

and.rhs47:                                        ; preds = %and.merge37
  %name49 = load ptr, ptr %name, align 8, !dbg !356
  %v.i6450 = ptrtoint ptr %name49 to i64, !dbg !356
  %a.ptr51 = inttoptr i64 %v.i6450 to ptr, !dbg !356
  %call52 = call i64 @byte_at(ptr %a.ptr51, i64 3), !dbg !356
  %eq53 = icmp eq i64 %call52, 105, !dbg !356
  %eq.i6454 = zext i1 %eq53 to i64, !dbg !356
  %and.r55 = trunc i64 %eq.i6454 to i1, !dbg !356
  br label %and.merge48, !dbg !356

and.merge48:                                      ; preds = %and.rhs47, %and.merge37
  %and56 = phi i64 [ 0, %and.merge37 ], [ %eq.i6454, %and.rhs47 ], !dbg !356
  %and.l57 = trunc i64 %and56 to i1, !dbg !356
  br i1 %and.l57, label %and.rhs58, label %and.merge59, !dbg !356

and.rhs58:                                        ; preds = %and.merge48
  %name60 = load ptr, ptr %name, align 8, !dbg !356
  %v.i6461 = ptrtoint ptr %name60 to i64, !dbg !356
  %a.ptr62 = inttoptr i64 %v.i6461 to ptr, !dbg !356
  %call63 = call i64 @byte_at(ptr %a.ptr62, i64 4), !dbg !356
  %eq64 = icmp eq i64 %call63, 110, !dbg !356
  %eq.i6465 = zext i1 %eq64 to i64, !dbg !356
  %and.r66 = trunc i64 %eq.i6465 to i1, !dbg !356
  br label %and.merge59, !dbg !356

and.merge59:                                      ; preds = %and.rhs58, %and.merge48
  %and67 = phi i64 [ 0, %and.merge48 ], [ %eq.i6465, %and.rhs58 ], !dbg !356
  %and.l68 = trunc i64 %and67 to i1, !dbg !356
  br i1 %and.l68, label %and.rhs69, label %and.merge70, !dbg !356

and.rhs69:                                        ; preds = %and.merge59
  %name71 = load ptr, ptr %name, align 8, !dbg !356
  %v.i6472 = ptrtoint ptr %name71 to i64, !dbg !356
  %a.ptr73 = inttoptr i64 %v.i6472 to ptr, !dbg !356
  %call74 = call i64 @byte_at(ptr %a.ptr73, i64 5), !dbg !356
  %eq75 = icmp eq i64 %call74, 103, !dbg !356
  %eq.i6476 = zext i1 %eq75 to i64, !dbg !356
  %and.r77 = trunc i64 %eq.i6476 to i1, !dbg !356
  br label %and.merge70, !dbg !356

and.merge70:                                      ; preds = %and.rhs69, %and.merge59
  %and78 = phi i64 [ 0, %and.merge59 ], [ %eq.i6476, %and.rhs69 ], !dbg !356
  %r.i1 = trunc i64 %and78 to i1, !dbg !356
  ret i1 %r.i1, !dbg !356
}

declare i64 @Parser.__field_get_tokens(i64)

declare i64 @Parser.__field_get_pos(i64)

define i64 @Parser.token_kind_at(ptr %0, i64 %1) !dbg !392 {
entry:
  %self = alloca ptr, align 8, !dbg !347
  store ptr %0, ptr %self, align 8, !dbg !347
  %i = alloca i64, align 8, !dbg !347
  store i64 %1, ptr %i, align 8, !dbg !347
  %i1 = load i64, ptr %i, align 8, !dbg !347
  %self2 = load i64, ptr %self, align 8, !dbg !347
  %xm.ptr = inttoptr i64 %self2 to ptr, !dbg !347
  %fget = call i64 @Parser.__field_get_tokens(ptr %xm.ptr), !dbg !347
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !347
  %call = call i64 @__token_list_len(ptr %a.ptr), !dbg !347
  %ge = icmp sge i64 %i1, %call, !dbg !347
  %ge.i64 = zext i1 %ge to i64, !dbg !347
  %cond = trunc i64 %ge.i64 to i1, !dbg !347
  br i1 %cond, label %then, label %else, !dbg !347

then:                                             ; preds = %entry
  %etag = call i64 @TokenKind.EOF(), !dbg !538
  ret i64 %etag, !dbg !538

else:                                             ; preds = %entry
  br label %merge, !dbg !538

merge:                                            ; preds = %else
  %self3 = load i64, ptr %self, align 8, !dbg !391
  %xm.ptr4 = inttoptr i64 %self3 to ptr, !dbg !391
  %fget5 = call i64 @Parser.__field_get_tokens(ptr %xm.ptr4), !dbg !391
  %i6 = load i64, ptr %i, align 8, !dbg !391
  %a.ptr7 = inttoptr i64 %fget5 to ptr, !dbg !391
  %call8 = call i64 @__list_token_kind_at(ptr %a.ptr7, i64 %i6), !dbg !391
  ret i64 %call8, !dbg !391
}

declare i64 @Option.None()

declare i64 @Option.Some()

declare i64 @Expr.StructLiteral(i64)

declare i64 @Expr.ArrayLiteral(i64)

declare i64 @TokenKind.KwElse()

declare i64 @Expr.If(i64)

declare i64 @Parser.parse_pattern(i64)

declare i64 @TokenKind.FatArrow()

declare i64 @TokenKind.Assign()

declare i64 @Parser.peek_kind(i64)

declare i64 @TokenKind.KwReturn()

declare i64 @Parser.parse_return_stmt(i64)

declare i64 @Parser.expect_newline(i64)

declare i64 @Expr.Match(i64)

declare i64 @Parser.parse_type(i64)

declare i64 @Expr.Closure(i64)

declare i64 @Expr.Unsafe(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/parser/expr.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Parser.parse_expr", linkageName: "Parser.parse_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 22, column: 9, scope: !2)
!6 = distinct !DISubprogram(name: "Parser.parse_or_expr", linkageName: "Parser.parse_or_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8, !10, !11}
!8 = !DILocalVariable(name: "left", scope: !6, file: !1, line: 31, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocalVariable(name: "op_pos", scope: !6, file: !1, line: 33, type: !9)
!11 = !DILocalVariable(name: "right", scope: !6, file: !1, line: 34, type: !9)
!12 = !DILocation(line: 27, column: 9, scope: !13)
!13 = distinct !DISubprogram(name: "Parser.parse_interpolation_expr", linkageName: "Parser.parse_interpolation_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!14 = !DILocation(line: 31, column: 9, scope: !6)
!15 = !DILocation(line: 31, scope: !6)
!16 = !DILocation(line: 32, column: 9, scope: !6)
!17 = !DILocation(line: 33, column: 13, scope: !6)
!18 = !DILocation(line: 33, scope: !6)
!19 = !DILocation(line: 34, column: 13, scope: !6)
!20 = !DILocation(line: 34, scope: !6)
!21 = !DILocation(line: 35, column: 18, scope: !6)
!22 = !DILocation(line: 37, column: 9, scope: !6)
!23 = distinct !DISubprogram(name: "Parser.parse_and_expr", linkageName: "Parser.parse_and_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !24)
!24 = !{!25, !26, !27}
!25 = !DILocalVariable(name: "left", scope: !23, file: !1, line: 41, type: !9)
!26 = !DILocalVariable(name: "op_pos", scope: !23, file: !1, line: 43, type: !9)
!27 = !DILocalVariable(name: "right", scope: !23, file: !1, line: 44, type: !9)
!28 = !DILocation(line: 41, column: 9, scope: !23)
!29 = !DILocation(line: 41, scope: !23)
!30 = !DILocation(line: 42, column: 9, scope: !23)
!31 = !DILocation(line: 43, column: 13, scope: !23)
!32 = !DILocation(line: 43, scope: !23)
!33 = !DILocation(line: 44, column: 13, scope: !23)
!34 = !DILocation(line: 44, scope: !23)
!35 = !DILocation(line: 45, column: 18, scope: !23)
!36 = !DILocation(line: 47, column: 9, scope: !23)
!37 = distinct !DISubprogram(name: "Parser.parse_comparison", linkageName: "Parser.parse_comparison", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !38)
!38 = !{!39, !40, !41, !42}
!39 = !DILocalVariable(name: "left", scope: !37, file: !1, line: 51, type: !9)
!40 = !DILocalVariable(name: "op", scope: !37, file: !1, line: 53, type: !9)
!41 = !DILocalVariable(name: "op_pos", scope: !37, file: !1, line: 54, type: !9)
!42 = !DILocalVariable(name: "right", scope: !37, file: !1, line: 55, type: !9)
!43 = !DILocation(line: 51, column: 9, scope: !37)
!44 = !DILocation(line: 51, scope: !37)
!45 = !DILocation(line: 53, column: 13, scope: !37)
!46 = !DILocation(line: 53, scope: !37)
!47 = !DILocation(line: 54, column: 13, scope: !37)
!48 = !DILocation(line: 54, scope: !37)
!49 = !DILocation(line: 55, column: 13, scope: !37)
!50 = !DILocation(line: 55, scope: !37)
!51 = !DILocation(line: 56, column: 13, scope: !37)
!52 = !DILocation(line: 58, column: 9, scope: !37)
!53 = distinct !DISubprogram(name: "Parser.parse_bit_or", linkageName: "Parser.parse_bit_or", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !54)
!54 = !{!55, !56, !57}
!55 = !DILocalVariable(name: "left", scope: !53, file: !1, line: 62, type: !9)
!56 = !DILocalVariable(name: "op_pos", scope: !53, file: !1, line: 64, type: !9)
!57 = !DILocalVariable(name: "right", scope: !53, file: !1, line: 65, type: !9)
!58 = !DILocation(line: 62, column: 9, scope: !53)
!59 = !DILocation(line: 62, scope: !53)
!60 = !DILocation(line: 63, column: 9, scope: !53)
!61 = !DILocation(line: 64, column: 13, scope: !53)
!62 = !DILocation(line: 64, scope: !53)
!63 = !DILocation(line: 65, column: 13, scope: !53)
!64 = !DILocation(line: 65, scope: !53)
!65 = !DILocation(line: 66, column: 18, scope: !53)
!66 = !DILocation(line: 68, column: 9, scope: !53)
!67 = distinct !DISubprogram(name: "Parser.parse_bit_xor", linkageName: "Parser.parse_bit_xor", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !68)
!68 = !{!69, !70, !71}
!69 = !DILocalVariable(name: "left", scope: !67, file: !1, line: 72, type: !9)
!70 = !DILocalVariable(name: "op_pos", scope: !67, file: !1, line: 74, type: !9)
!71 = !DILocalVariable(name: "right", scope: !67, file: !1, line: 75, type: !9)
!72 = !DILocation(line: 72, column: 9, scope: !67)
!73 = !DILocation(line: 72, scope: !67)
!74 = !DILocation(line: 73, column: 9, scope: !67)
!75 = !DILocation(line: 74, column: 13, scope: !67)
!76 = !DILocation(line: 74, scope: !67)
!77 = !DILocation(line: 75, column: 13, scope: !67)
!78 = !DILocation(line: 75, scope: !67)
!79 = !DILocation(line: 76, column: 18, scope: !67)
!80 = !DILocation(line: 78, column: 9, scope: !67)
!81 = distinct !DISubprogram(name: "Parser.parse_bit_and", linkageName: "Parser.parse_bit_and", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !82)
!82 = !{!83, !84, !85}
!83 = !DILocalVariable(name: "left", scope: !81, file: !1, line: 82, type: !9)
!84 = !DILocalVariable(name: "op_pos", scope: !81, file: !1, line: 84, type: !9)
!85 = !DILocalVariable(name: "right", scope: !81, file: !1, line: 85, type: !9)
!86 = !DILocation(line: 82, column: 9, scope: !81)
!87 = !DILocation(line: 82, scope: !81)
!88 = !DILocation(line: 83, column: 9, scope: !81)
!89 = !DILocation(line: 84, column: 13, scope: !81)
!90 = !DILocation(line: 84, scope: !81)
!91 = !DILocation(line: 85, column: 13, scope: !81)
!92 = !DILocation(line: 85, scope: !81)
!93 = !DILocation(line: 86, column: 18, scope: !81)
!94 = !DILocation(line: 88, column: 9, scope: !81)
!95 = distinct !DISubprogram(name: "Parser.parse_shift", linkageName: "Parser.parse_shift", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !96)
!96 = !{!97, !98, !99, !100}
!97 = !DILocalVariable(name: "left", scope: !95, file: !1, line: 92, type: !9)
!98 = !DILocalVariable(name: "op", scope: !95, file: !1, line: 94, type: !9)
!99 = !DILocalVariable(name: "op_pos", scope: !95, file: !1, line: 95, type: !9)
!100 = !DILocalVariable(name: "right", scope: !95, file: !1, line: 96, type: !9)
!101 = !DILocation(line: 92, column: 9, scope: !95)
!102 = !DILocation(line: 92, scope: !95)
!103 = !DILocation(line: 93, column: 9, scope: !95)
!104 = !DILocation(line: 94, column: 13, scope: !95)
!105 = !DILocation(line: 94, scope: !95)
!106 = !DILocation(line: 95, column: 13, scope: !95)
!107 = !DILocation(line: 95, scope: !95)
!108 = !DILocation(line: 96, column: 13, scope: !95)
!109 = !DILocation(line: 96, scope: !95)
!110 = !DILocation(line: 97, column: 18, scope: !95)
!111 = !DILocation(line: 99, column: 9, scope: !95)
!112 = distinct !DISubprogram(name: "Parser.parse_range_expr", linkageName: "Parser.parse_range_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !113)
!113 = !{!114, !115, !116, !117}
!114 = !DILocalVariable(name: "left", scope: !112, file: !1, line: 103, type: !9)
!115 = !DILocalVariable(name: "inclusive", scope: !112, file: !1, line: 105, type: !9)
!116 = !DILocalVariable(name: "pos", scope: !112, file: !1, line: 106, type: !9)
!117 = !DILocalVariable(name: "right", scope: !112, file: !1, line: 107, type: !9)
!118 = !DILocation(line: 103, column: 9, scope: !112)
!119 = !DILocation(line: 103, scope: !112)
!120 = !DILocation(line: 105, column: 13, scope: !112)
!121 = !DILocation(line: 105, scope: !112)
!122 = !DILocation(line: 106, column: 13, scope: !112)
!123 = !DILocation(line: 106, scope: !112)
!124 = !DILocation(line: 107, column: 13, scope: !112)
!125 = !DILocation(line: 107, scope: !112)
!126 = !DILocation(line: 108, column: 13, scope: !112)
!127 = !DILocation(line: 110, column: 9, scope: !112)
!128 = distinct !DISubprogram(name: "Parser.parse_add_sub", linkageName: "Parser.parse_add_sub", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !129)
!129 = !{!130, !131, !132, !133}
!130 = !DILocalVariable(name: "left", scope: !128, file: !1, line: 114, type: !9)
!131 = !DILocalVariable(name: "op", scope: !128, file: !1, line: 116, type: !9)
!132 = !DILocalVariable(name: "op_pos", scope: !128, file: !1, line: 117, type: !9)
!133 = !DILocalVariable(name: "right", scope: !128, file: !1, line: 118, type: !9)
!134 = !DILocation(line: 114, column: 9, scope: !128)
!135 = !DILocation(line: 114, scope: !128)
!136 = !DILocation(line: 115, column: 9, scope: !128)
!137 = !DILocation(line: 116, column: 13, scope: !128)
!138 = !DILocation(line: 116, scope: !128)
!139 = !DILocation(line: 117, column: 13, scope: !128)
!140 = !DILocation(line: 117, scope: !128)
!141 = !DILocation(line: 118, column: 13, scope: !128)
!142 = !DILocation(line: 118, scope: !128)
!143 = !DILocation(line: 119, column: 18, scope: !128)
!144 = !DILocation(line: 121, column: 9, scope: !128)
!145 = distinct !DISubprogram(name: "Parser.parse_mul_div", linkageName: "Parser.parse_mul_div", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !146)
!146 = !{!147, !148, !149, !150}
!147 = !DILocalVariable(name: "left", scope: !145, file: !1, line: 125, type: !9)
!148 = !DILocalVariable(name: "op", scope: !145, file: !1, line: 127, type: !9)
!149 = !DILocalVariable(name: "op_pos", scope: !145, file: !1, line: 128, type: !9)
!150 = !DILocalVariable(name: "right", scope: !145, file: !1, line: 129, type: !9)
!151 = !DILocation(line: 125, column: 9, scope: !145)
!152 = !DILocation(line: 125, scope: !145)
!153 = !DILocation(line: 126, column: 9, scope: !145)
!154 = !DILocation(line: 127, column: 13, scope: !145)
!155 = !DILocation(line: 127, scope: !145)
!156 = !DILocation(line: 128, column: 13, scope: !145)
!157 = !DILocation(line: 128, scope: !145)
!158 = !DILocation(line: 129, column: 13, scope: !145)
!159 = !DILocation(line: 129, scope: !145)
!160 = !DILocation(line: 130, column: 18, scope: !145)
!161 = !DILocation(line: 132, column: 9, scope: !145)
!162 = distinct !DISubprogram(name: "Parser.parse_unary", linkageName: "Parser.parse_unary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !163)
!163 = !{!164, !165, !166, !167, !168, !169}
!164 = !DILocalVariable(name: "op_pos", scope: !162, file: !1, line: 137, type: !9)
!165 = !DILocalVariable(name: "op_pos", scope: !162, file: !1, line: 141, type: !9)
!166 = !DILocalVariable(name: "op_pos", scope: !162, file: !1, line: 145, type: !9)
!167 = !DILocalVariable(name: "op_pos", scope: !162, file: !1, line: 149, type: !9)
!168 = !DILocalVariable(name: "is_mut", scope: !162, file: !1, line: 150, type: !9)
!169 = !DILocalVariable(name: "op_pos", scope: !162, file: !1, line: 158, type: !9)
!170 = !DILocation(line: 137, column: 13, scope: !162)
!171 = !DILocation(line: 137, scope: !162)
!172 = !DILocation(line: 138, column: 13, scope: !162)
!173 = !DILocation(line: 141, column: 13, scope: !162)
!174 = !DILocation(line: 141, scope: !162)
!175 = !DILocation(line: 142, column: 13, scope: !162)
!176 = !DILocation(line: 145, column: 13, scope: !162)
!177 = !DILocation(line: 145, scope: !162)
!178 = !DILocation(line: 146, column: 13, scope: !162)
!179 = !DILocation(line: 149, column: 13, scope: !162)
!180 = !DILocation(line: 149, scope: !162)
!181 = !DILocation(line: 150, column: 13, scope: !162)
!182 = !DILocation(line: 150, scope: !162)
!183 = !DILocation(line: 155, column: 13, scope: !162)
!184 = !DILocation(line: 153, column: 24, scope: !162)
!185 = !DILocation(line: 158, column: 13, scope: !162)
!186 = !DILocation(line: 158, scope: !162)
!187 = !DILocation(line: 159, column: 13, scope: !162)
!188 = !DILocation(line: 161, column: 9, scope: !162)
!189 = distinct !DISubprogram(name: "Parser.parse_postfix", linkageName: "Parser.parse_postfix", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !190)
!190 = !{!191, !192, !193, !194, !195, !196, !197, !198, !199, !200, !201, !202, !203, !204, !205, !206}
!191 = !DILocalVariable(name: "expr", scope: !189, file: !1, line: 165, type: !9)
!192 = !DILocalVariable(name: "steps", scope: !189, file: !1, line: 166, type: !9)
!193 = !DILocalVariable(name: "dot", scope: !189, file: !1, line: 173, type: !9)
!194 = !DILocalVariable(name: "hi", scope: !189, file: !1, line: 177, type: !9)
!195 = !DILocalVariable(name: "lo", scope: !189, file: !1, line: 179, type: !9)
!196 = !DILocalVariable(name: "field", scope: !189, file: !1, line: 183, type: !9)
!197 = !DILocalVariable(name: "lp", scope: !189, file: !1, line: 187, type: !9)
!198 = !DILocalVariable(name: "args", scope: !189, file: !1, line: 188, type: !9)
!199 = !DILocalVariable(name: "arg_steps", scope: !189, file: !1, line: 190, type: !9)
!200 = !DILocalVariable(name: "rp", scope: !189, file: !1, line: 207, type: !9)
!201 = !DILocalVariable(name: "lb", scope: !189, file: !1, line: 210, type: !9)
!202 = !DILocalVariable(name: "index", scope: !189, file: !1, line: 211, type: !9)
!203 = !DILocalVariable(name: "rb", scope: !189, file: !1, line: 212, type: !9)
!204 = !DILocalVariable(name: "q_pos", scope: !189, file: !1, line: 215, type: !9)
!205 = !DILocalVariable(name: "blk", scope: !189, file: !1, line: 219, type: !9)
!206 = !DILocalVariable(name: "aw_pos", scope: !189, file: !1, line: 227, type: !9)
!207 = !DILocation(line: 165, column: 9, scope: !189)
!208 = !DILocation(line: 165, scope: !189)
!209 = !DILocation(line: 166, column: 9, scope: !189)
!210 = !DILocation(line: 166, scope: !189)
!211 = !DILocation(line: 167, column: 9, scope: !189)
!212 = !DILocation(line: 234, column: 9, scope: !189)
!213 = !DILocation(line: 170, column: 17, scope: !189)
!214 = !DILocation(line: 173, column: 17, scope: !189)
!215 = !DILocation(line: 173, scope: !189)
!216 = !DILocation(line: 184, column: 26, scope: !189)
!217 = !DILocation(line: 230, column: 17, scope: !189)
!218 = !DILocation(line: 232, column: 19, scope: !189)
!219 = !DILocation(line: 177, column: 21, scope: !189)
!220 = !DILocation(line: 177, scope: !189)
!221 = !DILocation(line: 179, column: 21, scope: !189)
!222 = !DILocation(line: 179, scope: !189)
!223 = !DILocation(line: 181, column: 26, scope: !189)
!224 = !DILocation(line: 183, column: 21, scope: !189)
!225 = !DILocation(line: 183, scope: !189)
!226 = !DILocation(line: 187, column: 17, scope: !189)
!227 = !DILocation(line: 187, scope: !189)
!228 = !DILocation(line: 188, column: 17, scope: !189)
!229 = !DILocation(line: 188, scope: !189)
!230 = !DILocation(line: 190, column: 17, scope: !189)
!231 = !DILocation(line: 190, scope: !189)
!232 = !DILocation(line: 191, column: 17, scope: !189)
!233 = !DILocation(line: 208, column: 22, scope: !189)
!234 = !DILocation(line: 207, column: 17, scope: !189)
!235 = !DILocation(line: 207, scope: !189)
!236 = !DILocation(line: 194, column: 25, scope: !189)
!237 = !DILocation(line: 200, column: 29, scope: !189)
!238 = !DILocation(line: 205, column: 31, scope: !189)
!239 = !DILocation(line: 210, column: 17, scope: !189)
!240 = !DILocation(line: 210, scope: !189)
!241 = !DILocation(line: 211, column: 17, scope: !189)
!242 = !DILocation(line: 211, scope: !189)
!243 = !DILocation(line: 212, column: 17, scope: !189)
!244 = !DILocation(line: 212, scope: !189)
!245 = !DILocation(line: 213, column: 22, scope: !189)
!246 = !DILocation(line: 215, column: 17, scope: !189)
!247 = !DILocation(line: 215, scope: !189)
!248 = !DILocation(line: 223, column: 26, scope: !189)
!249 = !DILocation(line: 217, column: 26, scope: !189)
!250 = !DILocation(line: 219, column: 21, scope: !189)
!251 = !DILocation(line: 219, scope: !189)
!252 = !DILocation(line: 220, column: 26, scope: !189)
!253 = !DILocation(line: 227, column: 17, scope: !189)
!254 = !DILocation(line: 227, scope: !189)
!255 = !DILocation(line: 228, column: 22, scope: !189)
!256 = distinct !DISubprogram(name: "Parser.parse_primary", linkageName: "Parser.parse_primary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !257)
!257 = !{!258, !259, !260, !261}
!258 = !DILocalVariable(name: "pos", scope: !256, file: !1, line: 238, type: !9)
!259 = !DILocalVariable(name: "name", scope: !256, file: !1, line: 274, type: !9)
!260 = !DILocalVariable(name: "inner", scope: !256, file: !1, line: 284, type: !9)
!261 = !DILocalVariable(name: "spread_pos", scope: !256, file: !1, line: 305, type: !9)
!262 = !DILocation(line: 238, column: 9, scope: !256)
!263 = !DILocation(line: 238, scope: !256)
!264 = !DILocation(line: 240, column: 13, scope: !256)
!265 = !DILocation(line: 243, column: 13, scope: !256)
!266 = !DILocation(line: 246, column: 13, scope: !256)
!267 = !DILocation(line: 249, column: 13, scope: !256)
!268 = !DILocation(line: 252, column: 13, scope: !256)
!269 = !DILocation(line: 255, column: 13, scope: !256)
!270 = !DILocation(line: 259, column: 13, scope: !256)
!271 = !DILocation(line: 263, column: 13, scope: !256)
!272 = !DILocation(line: 267, column: 13, scope: !256)
!273 = !DILocation(line: 271, column: 13, scope: !256)
!274 = !DILocation(line: 274, column: 13, scope: !256)
!275 = !DILocation(line: 274, scope: !256)
!276 = !DILocation(line: 279, column: 13, scope: !256)
!277 = !DILocation(line: 277, column: 17, scope: !256)
!278 = !DILocation(line: 284, column: 13, scope: !256)
!279 = !DILocation(line: 284, scope: !256)
!280 = !DILocation(line: 287, column: 13, scope: !256)
!281 = !DILocation(line: 290, column: 13, scope: !256)
!282 = !DILocation(line: 293, column: 13, scope: !256)
!283 = !DILocation(line: 296, column: 13, scope: !256)
!284 = !DILocation(line: 299, column: 13, scope: !256)
!285 = !DILocation(line: 302, column: 13, scope: !256)
!286 = !DILocation(line: 305, column: 13, scope: !256)
!287 = !DILocation(line: 305, scope: !256)
!288 = !DILocation(line: 306, column: 13, scope: !256)
!289 = !DILocation(line: 312, column: 9, scope: !256)
!290 = distinct !DISubprogram(name: "Parser.maybe_consume_expr_type_args", linkageName: "Parser.maybe_consume_expr_type_args", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !291)
!291 = !{!292, !293, !294, !295, !296, !297, !298, !299}
!292 = !DILocalVariable(name: "toks_len", scope: !290, file: !1, line: 369, type: !9)
!293 = !DILocalVariable(name: "probe", scope: !290, file: !1, line: 370, type: !9)
!294 = !DILocalVariable(name: "depth", scope: !290, file: !1, line: 371, type: !9)
!295 = !DILocalVariable(name: "should_consume", scope: !290, file: !1, line: 372, type: !9)
!296 = !DILocalVariable(name: "steps", scope: !290, file: !1, line: 373, type: !9)
!297 = !DILocalVariable(name: "k", scope: !290, file: !1, line: 378, type: !9)
!298 = !DILocalVariable(name: "next", scope: !290, file: !1, line: 389, type: !9)
!299 = !DILocalVariable(name: "next", scope: !290, file: !1, line: 406, type: !9)
!300 = !DILocation(line: 362, column: 9, scope: !301)
!301 = distinct !DISubprogram(name: "Parser.looks_like_struct_literal_body", linkageName: "Parser.looks_like_struct_literal_body", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !302)
!302 = !{!303, !304, !305, !306, !307}
!303 = !DILocalVariable(name: "toks_len", scope: !301, file: !1, line: 331, type: !9)
!304 = !DILocalVariable(name: "i", scope: !301, file: !1, line: 332, type: !9)
!305 = !DILocalVariable(name: "steps", scope: !301, file: !1, line: 333, type: !9)
!306 = !DILocalVariable(name: "k0", scope: !301, file: !1, line: 344, type: !9)
!307 = !DILocalVariable(name: "j", scope: !301, file: !1, line: 349, type: !9)
!308 = !DILocation(line: 367, column: 13, scope: !290)
!309 = !DILocation(line: 369, column: 9, scope: !290)
!310 = !DILocation(line: 369, scope: !290)
!311 = !DILocation(line: 370, column: 9, scope: !290)
!312 = !DILocation(line: 370, scope: !290)
!313 = !DILocation(line: 371, column: 9, scope: !290)
!314 = !DILocation(line: 371, scope: !290)
!315 = !DILocation(line: 372, column: 9, scope: !290)
!316 = !DILocation(line: 372, scope: !290)
!317 = !DILocation(line: 373, column: 9, scope: !290)
!318 = !DILocation(line: 373, scope: !290)
!319 = !DILocation(line: 374, column: 9, scope: !290)
!320 = !DILocation(line: 417, column: 19, scope: !290)
!321 = !DILocation(line: 376, column: 17, scope: !290)
!322 = !DILocation(line: 378, column: 13, scope: !290)
!323 = !DILocation(line: 378, scope: !290)
!324 = !DILocation(line: 380, column: 23, scope: !290)
!325 = !DILocation(line: 381, column: 23, scope: !290)
!326 = !DILocation(line: 415, column: 23, scope: !290)
!327 = !DILocation(line: 393, column: 21, scope: !290)
!328 = !DILocation(line: 384, column: 21, scope: !290)
!329 = !DILocation(line: 386, column: 23, scope: !290)
!330 = !DILocation(line: 387, column: 23, scope: !290)
!331 = !DILocation(line: 389, column: 21, scope: !290)
!332 = !DILocation(line: 389, scope: !290)
!333 = !DILocation(line: 391, column: 40, scope: !290)
!334 = !DILocation(line: 410, column: 21, scope: !290)
!335 = !DILocation(line: 397, column: 21, scope: !290)
!336 = !DILocation(line: 400, column: 27, scope: !290)
!337 = !DILocation(line: 402, column: 27, scope: !290)
!338 = !DILocation(line: 404, column: 23, scope: !290)
!339 = !DILocation(line: 406, column: 21, scope: !290)
!340 = !DILocation(line: 406, scope: !290)
!341 = !DILocation(line: 408, column: 40, scope: !290)
!342 = !DILocation(line: 413, column: 17, scope: !290)
!343 = !DILocation(line: 420, column: 13, scope: !290)
!344 = !DILocation(line: 423, column: 15, scope: !290)
!345 = !DILocation(line: 424, column: 15, scope: !290)
!346 = !DILocation(line: 425, column: 9, scope: !290)
!347 = !DILocation(line: 453, column: 19, scope: !290)
!348 = !DILocation(line: 428, column: 17, scope: !290)
!349 = !DILocation(line: 431, column: 23, scope: !290)
!350 = !DILocation(line: 449, column: 17, scope: !290)
!351 = !DILocation(line: 440, column: 21, scope: !290)
!352 = !DILocation(line: 435, column: 21, scope: !290)
!353 = !DILocation(line: 437, column: 23, scope: !290)
!354 = !DILocation(line: 447, column: 17, scope: !290)
!355 = !DILocation(line: 444, column: 21, scope: !290)
!356 = !DILocation(line: 327, column: 9, scope: !357)
!357 = distinct !DISubprogram(name: "Parser.is_type_like_name", linkageName: "Parser.is_type_like_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !358)
!358 = !{!359}
!359 = !DILocalVariable(name: "c0", scope: !357, file: !1, line: 319, type: !9)
!360 = !DILocation(line: 331, column: 9, scope: !301)
!361 = !DILocation(line: 331, scope: !301)
!362 = !DILocation(line: 332, column: 9, scope: !301)
!363 = !DILocation(line: 332, scope: !301)
!364 = !DILocation(line: 333, column: 9, scope: !301)
!365 = !DILocation(line: 333, scope: !301)
!366 = !DILocation(line: 334, column: 9, scope: !301)
!367 = !DILocation(line: 339, column: 19, scope: !301)
!368 = !DILocation(line: 336, column: 17, scope: !301)
!369 = !DILocation(line: 338, column: 15, scope: !301)
!370 = !DILocation(line: 342, column: 13, scope: !301)
!371 = !DILocation(line: 344, column: 9, scope: !301)
!372 = !DILocation(line: 344, scope: !301)
!373 = !DILocation(line: 346, column: 13, scope: !301)
!374 = !DILocation(line: 349, column: 13, scope: !301)
!375 = !DILocation(line: 349, scope: !301)
!376 = !DILocation(line: 350, column: 19, scope: !301)
!377 = !DILocation(line: 351, column: 13, scope: !301)
!378 = !DILocation(line: 359, column: 17, scope: !301)
!379 = !DILocation(line: 356, column: 23, scope: !301)
!380 = !DILocation(line: 353, column: 21, scope: !301)
!381 = !DILocation(line: 355, column: 19, scope: !301)
!382 = distinct !DISubprogram(name: "Parser.parse_struct_literal", linkageName: "Parser.parse_struct_literal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !383)
!383 = !{!384, !385, !386, !387, !388, !389, !390}
!384 = !DILocalVariable(name: "lb", scope: !382, file: !1, line: 465, type: !9)
!385 = !DILocalVariable(name: "fields", scope: !382, file: !1, line: 467, type: !9)
!386 = !DILocalVariable(name: "spread", scope: !382, file: !1, line: 468, type: !9)
!387 = !DILocalVariable(name: "steps", scope: !382, file: !1, line: 469, type: !9)
!388 = !DILocalVariable(name: "f_pos", scope: !382, file: !1, line: 483, type: !9)
!389 = !DILocalVariable(name: "f_name", scope: !382, file: !1, line: 484, type: !9)
!390 = !DILocalVariable(name: "rb", scope: !382, file: !1, line: 495, type: !9)
!391 = !DILocation(line: 461, column: 9, scope: !392)
!392 = distinct !DISubprogram(name: "Parser.token_kind_at", linkageName: "Parser.token_kind_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!393 = !DILocation(line: 465, column: 9, scope: !382)
!394 = !DILocation(line: 465, scope: !382)
!395 = !DILocation(line: 467, column: 9, scope: !382)
!396 = !DILocation(line: 467, scope: !382)
!397 = !DILocation(line: 468, column: 9, scope: !382)
!398 = !DILocation(line: 468, scope: !382)
!399 = !DILocation(line: 469, column: 9, scope: !382)
!400 = !DILocation(line: 469, scope: !382)
!401 = !DILocation(line: 470, column: 9, scope: !382)
!402 = !DILocation(line: 495, column: 9, scope: !382)
!403 = !DILocation(line: 495, scope: !382)
!404 = !DILocation(line: 496, column: 9, scope: !382)
!405 = !DILocation(line: 473, column: 17, scope: !382)
!406 = !DILocation(line: 477, column: 17, scope: !382)
!407 = !DILocation(line: 481, column: 24, scope: !382)
!408 = !DILocation(line: 483, column: 17, scope: !382)
!409 = !DILocation(line: 483, scope: !382)
!410 = !DILocation(line: 484, column: 17, scope: !382)
!411 = !DILocation(line: 484, scope: !382)
!412 = !DILocation(line: 493, column: 19, scope: !382)
!413 = distinct !DISubprogram(name: "Parser.parse_array_literal", linkageName: "Parser.parse_array_literal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !414)
!414 = !{!415, !416, !417, !418}
!415 = !DILocalVariable(name: "lb", scope: !413, file: !1, line: 500, type: !9)
!416 = !DILocalVariable(name: "elems", scope: !413, file: !1, line: 501, type: !9)
!417 = !DILocalVariable(name: "steps", scope: !413, file: !1, line: 503, type: !9)
!418 = !DILocalVariable(name: "rb", scope: !413, file: !1, line: 520, type: !9)
!419 = !DILocation(line: 500, column: 9, scope: !413)
!420 = !DILocation(line: 500, scope: !413)
!421 = !DILocation(line: 501, column: 9, scope: !413)
!422 = !DILocation(line: 501, scope: !413)
!423 = !DILocation(line: 503, column: 9, scope: !413)
!424 = !DILocation(line: 503, scope: !413)
!425 = !DILocation(line: 504, column: 9, scope: !413)
!426 = !DILocation(line: 520, column: 9, scope: !413)
!427 = !DILocation(line: 520, scope: !413)
!428 = !DILocation(line: 521, column: 9, scope: !413)
!429 = !DILocation(line: 507, column: 17, scope: !413)
!430 = !DILocation(line: 513, column: 21, scope: !413)
!431 = !DILocation(line: 518, column: 19, scope: !413)
!432 = distinct !DISubprogram(name: "Parser.parse_if_expr", linkageName: "Parser.parse_if_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !433)
!433 = !{!434, !435, !436, !437}
!434 = !DILocalVariable(name: "if_pos", scope: !432, file: !1, line: 525, type: !9)
!435 = !DILocalVariable(name: "cond", scope: !432, file: !1, line: 526, type: !9)
!436 = !DILocalVariable(name: "then_block", scope: !432, file: !1, line: 528, type: !9)
!437 = !DILocalVariable(name: "else_branch", scope: !432, file: !1, line: 529, type: !9)
!438 = !DILocation(line: 525, column: 9, scope: !432)
!439 = !DILocation(line: 525, scope: !432)
!440 = !DILocation(line: 526, column: 9, scope: !432)
!441 = !DILocation(line: 526, scope: !432)
!442 = !DILocation(line: 528, column: 9, scope: !432)
!443 = !DILocation(line: 528, scope: !432)
!444 = !DILocation(line: 529, column: 9, scope: !432)
!445 = !DILocation(line: 529, scope: !432)
!446 = !DILocation(line: 537, column: 29, scope: !432)
!447 = !DILocation(line: 540, column: 9, scope: !432)
!448 = !DILocation(line: 535, column: 29, scope: !432)
!449 = distinct !DISubprogram(name: "Parser.parse_match_expr", linkageName: "Parser.parse_match_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !450)
!450 = !{!451, !452, !453, !454, !455, !456, !457, !458, !459, !460}
!451 = !DILocalVariable(name: "match_pos", scope: !449, file: !1, line: 544, type: !9)
!452 = !DILocalVariable(name: "subject", scope: !449, file: !1, line: 545, type: !9)
!453 = !DILocalVariable(name: "arms", scope: !449, file: !1, line: 549, type: !9)
!454 = !DILocalVariable(name: "arm_steps", scope: !449, file: !1, line: 550, type: !9)
!455 = !DILocalVariable(name: "before", scope: !449, file: !1, line: 556, type: !9)
!456 = !DILocalVariable(name: "pattern", scope: !449, file: !1, line: 561, type: !9)
!457 = !DILocalVariable(name: "arrow_pos", scope: !449, file: !1, line: 562, type: !9)
!458 = !DILocalVariable(name: "body", scope: !449, file: !1, line: 571, type: !9)
!459 = !DILocalVariable(name: "consumed_newline", scope: !449, file: !1, line: 572, type: !9)
!460 = !DILocalVariable(name: "stmts", scope: !449, file: !1, line: 576, type: !9)
!461 = !DILocation(line: 544, column: 9, scope: !449)
!462 = !DILocation(line: 544, scope: !449)
!463 = !DILocation(line: 545, column: 9, scope: !449)
!464 = !DILocation(line: 545, scope: !449)
!465 = !DILocation(line: 549, column: 9, scope: !449)
!466 = !DILocation(line: 549, scope: !449)
!467 = !DILocation(line: 550, column: 9, scope: !449)
!468 = !DILocation(line: 550, scope: !449)
!469 = !DILocation(line: 551, column: 9, scope: !449)
!470 = !DILocation(line: 593, column: 23, scope: !449)
!471 = !DILocation(line: 596, column: 9, scope: !449)
!472 = !DILocation(line: 554, column: 17, scope: !449)
!473 = !DILocation(line: 556, column: 13, scope: !449)
!474 = !DILocation(line: 556, scope: !449)
!475 = !DILocation(line: 559, column: 17, scope: !449)
!476 = !DILocation(line: 561, column: 13, scope: !449)
!477 = !DILocation(line: 561, scope: !449)
!478 = !DILocation(line: 562, column: 13, scope: !449)
!479 = !DILocation(line: 562, scope: !449)
!480 = !DILocation(line: 564, column: 27, scope: !449)
!481 = !DILocation(line: 569, column: 27, scope: !449)
!482 = !DILocation(line: 571, column: 13, scope: !449)
!483 = !DILocation(line: 571, scope: !449)
!484 = !DILocation(line: 572, column: 13, scope: !449)
!485 = !DILocation(line: 572, scope: !449)
!486 = !DILocation(line: 566, column: 27, scope: !449)
!487 = !DILocation(line: 574, column: 22, scope: !449)
!488 = !DILocation(line: 581, column: 22, scope: !449)
!489 = !DILocation(line: 576, column: 17, scope: !449)
!490 = !DILocation(line: 576, scope: !449)
!491 = !DILocation(line: 578, column: 22, scope: !449)
!492 = !DILocation(line: 579, column: 34, scope: !449)
!493 = distinct !DISubprogram(name: "Parser.parse_unsafe_expr", linkageName: "Parser.parse_unsafe_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !494)
!494 = !{!495, !496, !497}
!495 = !DILocalVariable(name: "kw_pos", scope: !493, file: !1, line: 631, type: !9)
!496 = !DILocalVariable(name: "reason", scope: !493, file: !1, line: 633, type: !9)
!497 = !DILocalVariable(name: "body", scope: !493, file: !1, line: 649, type: !9)
!498 = !DILocation(line: 627, column: 9, scope: !499)
!499 = distinct !DISubprogram(name: "Parser.parse_closure", linkageName: "Parser.parse_closure", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !500)
!500 = !{!501, !502, !503, !504, !505, !506}
!501 = !DILocalVariable(name: "pipe_pos", scope: !499, file: !1, line: 600, type: !9)
!502 = !DILocalVariable(name: "params", scope: !499, file: !1, line: 601, type: !9)
!503 = !DILocalVariable(name: "steps", scope: !499, file: !1, line: 602, type: !9)
!504 = !DILocalVariable(name: "p_pos", scope: !499, file: !1, line: 615, type: !9)
!505 = !DILocalVariable(name: "p_name", scope: !499, file: !1, line: 616, type: !9)
!506 = !DILocalVariable(name: "p_type", scope: !499, file: !1, line: 617, type: !9)
!507 = !DILocation(line: 631, column: 9, scope: !493)
!508 = !DILocation(line: 631, scope: !493)
!509 = !DILocation(line: 633, column: 9, scope: !493)
!510 = !DILocation(line: 633, scope: !493)
!511 = !DILocation(line: 635, column: 20, scope: !493)
!512 = !DILocation(line: 643, column: 13, scope: !493)
!513 = !DILocation(line: 649, column: 9, scope: !493)
!514 = !DILocation(line: 649, scope: !493)
!515 = !DILocation(line: 650, column: 9, scope: !493)
!516 = !DILocation(line: 600, column: 9, scope: !499)
!517 = !DILocation(line: 600, scope: !499)
!518 = !DILocation(line: 601, column: 9, scope: !499)
!519 = !DILocation(line: 601, scope: !499)
!520 = !DILocation(line: 602, column: 9, scope: !499)
!521 = !DILocation(line: 602, scope: !499)
!522 = !DILocation(line: 603, column: 9, scope: !499)
!523 = !DILocation(line: 624, column: 19, scope: !499)
!524 = !DILocation(line: 606, column: 17, scope: !499)
!525 = !DILocation(line: 612, column: 21, scope: !499)
!526 = !DILocation(line: 615, column: 13, scope: !499)
!527 = !DILocation(line: 615, scope: !499)
!528 = !DILocation(line: 616, column: 13, scope: !499)
!529 = !DILocation(line: 616, scope: !499)
!530 = !DILocation(line: 617, column: 13, scope: !499)
!531 = !DILocation(line: 617, scope: !499)
!532 = !DILocation(line: 620, column: 24, scope: !499)
!533 = !DILocation(line: 317, column: 13, scope: !357)
!534 = !DILocation(line: 319, column: 9, scope: !357)
!535 = !DILocation(line: 319, scope: !357)
!536 = !DILocation(line: 321, column: 13, scope: !357)
!537 = !DILocation(line: 325, column: 13, scope: !357)
!538 = !DILocation(line: 459, column: 13, scope: !392)
