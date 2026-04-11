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
  %r.i64 = ptrtoint ptr %call3 to i64, !dbg !12
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !12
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
  %r.i64 = ptrtoint ptr %call7 to i64, !dbg !172
  %field8 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !172
  store i64 %r.i64, ptr %field8, align 8, !dbg !172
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
  %r.i6426 = ptrtoint ptr %call25 to i64, !dbg !175
  %field27 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct19, i32 0, i32 2, !dbg !175
  store i64 %r.i6426, ptr %field27, align 8, !dbg !175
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
  %r.i6448 = ptrtoint ptr %call47 to i64, !dbg !178
  %field49 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct41, i32 0, i32 2, !dbg !178
  store i64 %r.i6448, ptr %field49, align 8, !dbg !178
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
  %r.i6479 = ptrtoint ptr %call78 to i64, !dbg !183
  %field80 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct72, i32 0, i32 2, !dbg !183
  store i64 %r.i6479, ptr %field80, align 8, !dbg !183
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
  %r.i64102 = ptrtoint ptr %call101 to i64, !dbg !187
  %field103 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct95, i32 0, i32 2, !dbg !187
  store i64 %r.i64102, ptr %field103, align 8, !dbg !187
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
  %expr = alloca ptr, align 8, !dbg !204
  %self1 = load i64, ptr %self, align 8, !dbg !204
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !204
  %call = call i64 @Parser.parse_primary(ptr %a.ptr), !dbg !204
  store i64 %call, ptr %expr, align 8, !dbg !204
    #dbg_declare(ptr %expr, !191, !DIExpression(), !205)
  %steps = alloca i64, align 8, !dbg !206
  store i64 0, ptr %steps, align 8, !dbg !206
    #dbg_declare(ptr %steps, !192, !DIExpression(), !207)
  br label %while.cond, !dbg !208

while.cond:                                       ; preds = %merge12, %entry
  br i1 true, label %while.body, label %while.end, !dbg !208

while.body:                                       ; preds = %while.cond
  %steps2 = load i64, ptr %steps, align 8, !dbg !208
  %ge = icmp sge i64 %steps2, 4096, !dbg !208
  %ge.i64 = zext i1 %ge to i64, !dbg !208
  %cond = trunc i64 %ge.i64 to i1, !dbg !208
  br i1 %cond, label %then, label %else, !dbg !208

while.end:                                        ; preds = %else133, %then, %while.cond
  %expr227 = load ptr, ptr %expr, align 8, !dbg !209
  %v.i64228 = ptrtoint ptr %expr227 to i64, !dbg !209
  ret i64 %v.i64228, !dbg !209

then:                                             ; preds = %while.body
  %self3 = load i64, ptr %self, align 8, !dbg !208
  %self4 = load i64, ptr %self, align 8, !dbg !208
  %call5 = call i64 @Parser.cur_pos(i64 %self4), !dbg !208
  %call6 = call i64 @Parser.error(i64 %self3, i64 %call5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !208
  br label %while.end, !dbg !210

else:                                             ; preds = %while.body
  br label %merge, !dbg !210

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !210
  %self7 = load i64, ptr %self, align 8, !dbg !210
  %etag = call i64 @TokenKind.Dot(), !dbg !210
  %call8 = call i64 @Parser.check(i64 %self7, i64 %etag), !dbg !210
  %cond9 = trunc i64 %call8 to i1, !dbg !210
  br i1 %cond9, label %then10, label %else11, !dbg !210

post.break:                                       ; No predecessors!
  br label %merge, !dbg !210

then10:                                           ; preds = %merge
  %self13 = load i64, ptr %self, align 8, !dbg !211
  %call14 = call i64 @Parser.advance_pos(i64 %self13), !dbg !211
  %dot = alloca i64, align 8, !dbg !211
  store i64 %call14, ptr %dot, align 8, !dbg !211
    #dbg_declare(ptr %dot, !193, !DIExpression(), !212)
  %self15 = load i64, ptr %self, align 8, !dbg !213
  %etag16 = call i64 @TokenKind.Ident(), !dbg !213
  %call17 = call i64 @Parser.expect_lexeme(i64 %self15, i64 %etag16), !dbg !213
  %field = alloca i64, align 8, !dbg !213
  store i64 %call17, ptr %field, align 8, !dbg !213
    #dbg_declare(ptr %field, !194, !DIExpression(), !214)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !215
  %expr18 = load ptr, ptr %expr, align 8, !dbg !215
  %v.i64 = ptrtoint ptr %expr18 to i64, !dbg !215
  %field19 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !215
  store i64 %v.i64, ptr %field19, align 8, !dbg !215
  %field20 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !215
  store i64 %call17, ptr %field20, align 8, !dbg !215
  %field21 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !215
  store i64 %call14, ptr %field21, align 8, !dbg !215
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !215
  %enum.ptr = call ptr @Expr.Field(i64 %struct.i64), !dbg !215
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !215
  store i64 %enum.i64, ptr %expr, align 8, !dbg !215
  br label %merge12, !dbg !215

else11:                                           ; preds = %merge
  %self22 = load i64, ptr %self, align 8, !dbg !215
  %etag23 = call i64 @TokenKind.LParen(), !dbg !215
  %call24 = call i64 @Parser.check(i64 %self22, i64 %etag23), !dbg !215
  %cond25 = trunc i64 %call24 to i1, !dbg !215
  br i1 %cond25, label %then26, label %else27, !dbg !215

merge12:                                          ; preds = %merge28, %then10
  %ifval224 = phi i64 [ %enum.i64, %then10 ], [ %ifval223, %merge28 ], !dbg !216
  %cur225 = load i64, ptr %steps, align 8, !dbg !217
  %addaug226 = add i64 %cur225, 1, !dbg !217
  store i64 %addaug226, ptr %steps, align 8, !dbg !217
  br label %while.cond, !dbg !217

then26:                                           ; preds = %else11
  %self29 = load i64, ptr %self, align 8, !dbg !218
  %call30 = call i64 @Parser.advance_pos(i64 %self29), !dbg !218
  %lp = alloca i64, align 8, !dbg !218
  store i64 %call30, ptr %lp, align 8, !dbg !218
    #dbg_declare(ptr %lp, !195, !DIExpression(), !219)
  %args = alloca i64, align 8, !dbg !220
  %call31 = call i64 @List.new(), !dbg !220
  store i64 %call31, ptr %args, align 8, !dbg !220
    #dbg_declare(ptr %args, !196, !DIExpression(), !221)
  %self32 = load i64, ptr %self, align 8, !dbg !220
  %call33 = call i64 @Parser.skip_newlines(i64 %self32), !dbg !220
  %arg_steps = alloca i64, align 8, !dbg !222
  store i64 0, ptr %arg_steps, align 8, !dbg !222
    #dbg_declare(ptr %arg_steps, !197, !DIExpression(), !223)
  br label %while.cond34, !dbg !224

else27:                                           ; preds = %else11
  %self102 = load i64, ptr %self, align 8, !dbg !225
  %etag103 = call i64 @TokenKind.LBracket(), !dbg !225
  %call104 = call i64 @Parser.check(i64 %self102, i64 %etag103), !dbg !225
  %cond105 = trunc i64 %call104 to i1, !dbg !225
  br i1 %cond105, label %then106, label %else107, !dbg !225

merge28:                                          ; preds = %merge108, %while.end36
  %ifval223 = phi i64 [ %enum.i64101, %while.end36 ], [ %ifval222, %merge108 ], !dbg !216
  br label %merge12, !dbg !216

while.cond34:                                     ; preds = %merge63, %then26
  %self37 = load i64, ptr %self, align 8, !dbg !224
  %etag38 = call i64 @TokenKind.RParen(), !dbg !224
  %call39 = call i64 @Parser.check(i64 %self37, i64 %etag38), !dbg !224
  %not.cmp = icmp eq i64 %call39, 0, !dbg !224
  %not = zext i1 %not.cmp to i64, !dbg !224
  %and.l = trunc i64 %not to i1, !dbg !224
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !224

while.body35:                                     ; preds = %and.merge
  %arg_steps45 = load i64, ptr %arg_steps, align 8, !dbg !224
  %ge46 = icmp sge i64 %arg_steps45, 2048, !dbg !224
  %ge.i6447 = zext i1 %ge46 to i64, !dbg !224
  %cond48 = trunc i64 %ge.i6447 to i1, !dbg !224
  br i1 %cond48, label %then49, label %else50, !dbg !224

while.end36:                                      ; preds = %then73, %then49, %and.merge
  %self86 = load i64, ptr %self, align 8, !dbg !226
  %etag87 = call i64 @TokenKind.RParen(), !dbg !226
  %call88 = call i64 @Parser.expect_pos(i64 %self86, i64 %etag87), !dbg !226
  %rp = alloca i64, align 8, !dbg !226
  store i64 %call88, ptr %rp, align 8, !dbg !226
    #dbg_declare(ptr %rp, !198, !DIExpression(), !227)
  %struct89 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !225
  %expr90 = load ptr, ptr %expr, align 8, !dbg !225
  %v.i6491 = ptrtoint ptr %expr90 to i64, !dbg !225
  %field92 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct89, i32 0, i32 0, !dbg !225
  store i64 %v.i6491, ptr %field92, align 8, !dbg !225
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct89, i32 0, i32 1, !dbg !225
  store i64 %call30, ptr %field93, align 8, !dbg !225
  %args94 = load i64, ptr %args, align 8, !dbg !225
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct89, i32 0, i32 2, !dbg !225
  store i64 %args94, ptr %field95, align 8, !dbg !225
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct89, i32 0, i32 3, !dbg !225
  store i64 %call88, ptr %field96, align 8, !dbg !225
  %call97 = call i64 @List.new(), !dbg !225
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct89, i32 0, i32 4, !dbg !225
  store i64 %call97, ptr %field98, align 8, !dbg !225
  %struct.i6499 = ptrtoint ptr %struct89 to i64, !dbg !225
  %enum.ptr100 = call ptr @Expr.Call(i64 %struct.i6499), !dbg !225
  %enum.i64101 = ptrtoint ptr %enum.ptr100 to i64, !dbg !225
  store i64 %enum.i64101, ptr %expr, align 8, !dbg !225
  br label %merge28, !dbg !225

and.rhs:                                          ; preds = %while.cond34
  %self40 = load i64, ptr %self, align 8, !dbg !224
  %call41 = call i64 @Parser.at_end(i64 %self40), !dbg !224
  %not.cmp42 = icmp eq i64 %call41, 0, !dbg !224
  %not43 = zext i1 %not.cmp42 to i64, !dbg !224
  %and.r = trunc i64 %not43 to i1, !dbg !224
  br label %and.merge, !dbg !224

and.merge:                                        ; preds = %and.rhs, %while.cond34
  %and = phi i64 [ 0, %while.cond34 ], [ %not43, %and.rhs ], !dbg !224
  %cond44 = trunc i64 %and to i1, !dbg !224
  br i1 %cond44, label %while.body35, label %while.end36, !dbg !224

then49:                                           ; preds = %while.body35
  %self52 = load i64, ptr %self, align 8, !dbg !224
  %self53 = load i64, ptr %self, align 8, !dbg !224
  %call54 = call i64 @Parser.cur_pos(i64 %self53), !dbg !224
  %call55 = call i64 @Parser.error(i64 %self52, i64 %call54, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !224
  br label %while.end36, !dbg !228

else50:                                           ; preds = %while.body35
  br label %merge51, !dbg !228

merge51:                                          ; preds = %else50, %post.break56
  %ifval57 = phi i64 [ 0, %post.break56 ], [ 0, %else50 ], !dbg !228
  %args58 = load i64, ptr %args, align 8, !dbg !228
  %call59 = call i64 @List.len(i64 %args58), !dbg !228
  %gt = icmp sgt i64 %call59, 0, !dbg !228
  %gt.i64 = zext i1 %gt to i64, !dbg !228
  %cond60 = trunc i64 %gt.i64 to i1, !dbg !228
  br i1 %cond60, label %then61, label %else62, !dbg !228

post.break56:                                     ; No predecessors!
  br label %merge51, !dbg !228

then61:                                           ; preds = %merge51
  %self64 = load i64, ptr %self, align 8, !dbg !228
  %etag65 = call i64 @TokenKind.Comma(), !dbg !228
  %call66 = call i64 @Parser.expect(i64 %self64, i64 %etag65), !dbg !228
  %self67 = load i64, ptr %self, align 8, !dbg !228
  %call68 = call i64 @Parser.skip_newlines(i64 %self67), !dbg !228
  %self69 = load i64, ptr %self, align 8, !dbg !228
  %etag70 = call i64 @TokenKind.RParen(), !dbg !228
  %call71 = call i64 @Parser.check(i64 %self69, i64 %etag70), !dbg !228
  %cond72 = trunc i64 %call71 to i1, !dbg !228
  br i1 %cond72, label %then73, label %else74, !dbg !228

else62:                                           ; preds = %merge51
  br label %merge63, !dbg !229

merge63:                                          ; preds = %else62, %merge75
  %ifval78 = phi i64 [ %ifval77, %merge75 ], [ 0, %else62 ], !dbg !229
  %args79 = load i64, ptr %args, align 8, !dbg !229
  %self80 = load i64, ptr %self, align 8, !dbg !229
  %a.ptr81 = inttoptr i64 %self80 to ptr, !dbg !229
  %call82 = call ptr @Parser.parse_expr(ptr %a.ptr81), !dbg !229
  %r.i64 = ptrtoint ptr %call82 to i64, !dbg !229
  %call83 = call i64 @List.push(i64 %args79, i64 %r.i64), !dbg !229
  %self84 = load i64, ptr %self, align 8, !dbg !229
  %call85 = call i64 @Parser.skip_newlines(i64 %self84), !dbg !229
  %cur = load i64, ptr %arg_steps, align 8, !dbg !230
  %addaug = add i64 %cur, 1, !dbg !230
  store i64 %addaug, ptr %arg_steps, align 8, !dbg !230
  br label %while.cond34, !dbg !230

then73:                                           ; preds = %then61
  br label %while.end36, !dbg !229

else74:                                           ; preds = %then61
  br label %merge75, !dbg !229

merge75:                                          ; preds = %else74, %post.break76
  %ifval77 = phi i64 [ 0, %post.break76 ], [ 0, %else74 ], !dbg !229
  br label %merge63, !dbg !229

post.break76:                                     ; No predecessors!
  br label %merge75, !dbg !229

then106:                                          ; preds = %else27
  %self109 = load i64, ptr %self, align 8, !dbg !231
  %call110 = call i64 @Parser.advance_pos(i64 %self109), !dbg !231
  %lb = alloca i64, align 8, !dbg !231
  store i64 %call110, ptr %lb, align 8, !dbg !231
    #dbg_declare(ptr %lb, !199, !DIExpression(), !232)
  %self111 = load i64, ptr %self, align 8, !dbg !233
  %a.ptr112 = inttoptr i64 %self111 to ptr, !dbg !233
  %call113 = call ptr @Parser.parse_expr(ptr %a.ptr112), !dbg !233
  %r.i64114 = ptrtoint ptr %call113 to i64, !dbg !233
  %index = alloca i64, align 8, !dbg !233
  store i64 %r.i64114, ptr %index, align 8, !dbg !233
    #dbg_declare(ptr %index, !200, !DIExpression(), !234)
  %self115 = load i64, ptr %self, align 8, !dbg !235
  %etag116 = call i64 @TokenKind.RBracket(), !dbg !235
  %call117 = call i64 @Parser.expect_pos(i64 %self115, i64 %etag116), !dbg !235
  %rb = alloca i64, align 8, !dbg !235
  store i64 %call117, ptr %rb, align 8, !dbg !235
    #dbg_declare(ptr %rb, !201, !DIExpression(), !236)
  %struct118 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !237
  %expr119 = load ptr, ptr %expr, align 8, !dbg !237
  %v.i64120 = ptrtoint ptr %expr119 to i64, !dbg !237
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct118, i32 0, i32 0, !dbg !237
  store i64 %v.i64120, ptr %field121, align 8, !dbg !237
  %field122 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct118, i32 0, i32 1, !dbg !237
  store i64 %call110, ptr %field122, align 8, !dbg !237
  %field123 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct118, i32 0, i32 2, !dbg !237
  store i64 %r.i64114, ptr %field123, align 8, !dbg !237
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct118, i32 0, i32 3, !dbg !237
  store i64 %call117, ptr %field124, align 8, !dbg !237
  %struct.i64125 = ptrtoint ptr %struct118 to i64, !dbg !237
  %enum.ptr126 = call ptr @Expr.Index(i64 %struct.i64125), !dbg !237
  %enum.i64127 = ptrtoint ptr %enum.ptr126 to i64, !dbg !237
  store i64 %enum.i64127, ptr %expr, align 8, !dbg !237
  br label %merge108, !dbg !237

else107:                                          ; preds = %else27
  %self128 = load i64, ptr %self, align 8, !dbg !237
  %etag129 = call i64 @TokenKind.Question2(), !dbg !237
  %call130 = call i64 @Parser.check(i64 %self128, i64 %etag129), !dbg !237
  %cond131 = trunc i64 %call130 to i1, !dbg !237
  br i1 %cond131, label %then132, label %else133, !dbg !237

merge108:                                         ; preds = %merge134, %then106
  %ifval222 = phi i64 [ %enum.i64127, %then106 ], [ %ifval221, %merge134 ], !dbg !216
  br label %merge28, !dbg !216

then132:                                          ; preds = %else107
  %self135 = load i64, ptr %self, align 8, !dbg !238
  %call136 = call i64 @Parser.advance_pos(i64 %self135), !dbg !238
  %q_pos = alloca i64, align 8, !dbg !238
  store i64 %call136, ptr %q_pos, align 8, !dbg !238
    #dbg_declare(ptr %q_pos, !202, !DIExpression(), !239)
  %self137 = load i64, ptr %self, align 8, !dbg !238
  %etag138 = call i64 @TokenKind.Newline(), !dbg !238
  %call139 = call i64 @Parser.check(i64 %self137, i64 %etag138), !dbg !238
  %or.l = trunc i64 %call139 to i1, !dbg !238
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !238

else133:                                          ; preds = %else107
  br label %while.end, !dbg !216

merge134:                                         ; preds = %post.break220, %merge174
  %ifval221 = phi i64 [ %ifval219, %merge174 ], [ 0, %post.break220 ], !dbg !216
  br label %merge108, !dbg !216

or.rhs:                                           ; preds = %then132
  %self140 = load i64, ptr %self, align 8, !dbg !238
  %etag141 = call i64 @TokenKind.RBrace(), !dbg !238
  %call142 = call i64 @Parser.check(i64 %self140, i64 %etag141), !dbg !238
  br label %or.merge, !dbg !238

or.merge:                                         ; preds = %or.rhs, %then132
  %or = phi i64 [ 1, %then132 ], [ %call142, %or.rhs ], !dbg !238
  %or.l143 = trunc i64 %or to i1, !dbg !238
  br i1 %or.l143, label %or.merge145, label %or.rhs144, !dbg !238

or.rhs144:                                        ; preds = %or.merge
  %self146 = load i64, ptr %self, align 8, !dbg !238
  %etag147 = call i64 @TokenKind.RParen(), !dbg !238
  %call148 = call i64 @Parser.check(i64 %self146, i64 %etag147), !dbg !238
  br label %or.merge145, !dbg !238

or.merge145:                                      ; preds = %or.rhs144, %or.merge
  %or149 = phi i64 [ 1, %or.merge ], [ %call148, %or.rhs144 ], !dbg !238
  %or.l150 = trunc i64 %or149 to i1, !dbg !238
  br i1 %or.l150, label %or.merge152, label %or.rhs151, !dbg !238

or.rhs151:                                        ; preds = %or.merge145
  %self153 = load i64, ptr %self, align 8, !dbg !238
  %etag154 = call i64 @TokenKind.RBracket(), !dbg !238
  %call155 = call i64 @Parser.check(i64 %self153, i64 %etag154), !dbg !238
  br label %or.merge152, !dbg !238

or.merge152:                                      ; preds = %or.rhs151, %or.merge145
  %or156 = phi i64 [ 1, %or.merge145 ], [ %call155, %or.rhs151 ], !dbg !238
  %or.l157 = trunc i64 %or156 to i1, !dbg !238
  br i1 %or.l157, label %or.merge159, label %or.rhs158, !dbg !238

or.rhs158:                                        ; preds = %or.merge152
  %self160 = load i64, ptr %self, align 8, !dbg !238
  %etag161 = call i64 @TokenKind.Comma(), !dbg !238
  %call162 = call i64 @Parser.check(i64 %self160, i64 %etag161), !dbg !238
  br label %or.merge159, !dbg !238

or.merge159:                                      ; preds = %or.rhs158, %or.merge152
  %or163 = phi i64 [ 1, %or.merge152 ], [ %call162, %or.rhs158 ], !dbg !238
  %or.l164 = trunc i64 %or163 to i1, !dbg !238
  br i1 %or.l164, label %or.merge166, label %or.rhs165, !dbg !238

or.rhs165:                                        ; preds = %or.merge159
  %self167 = load i64, ptr %self, align 8, !dbg !238
  %etag168 = call i64 @TokenKind.EOF(), !dbg !238
  %call169 = call i64 @Parser.check(i64 %self167, i64 %etag168), !dbg !238
  br label %or.merge166, !dbg !238

or.merge166:                                      ; preds = %or.rhs165, %or.merge159
  %or170 = phi i64 [ 1, %or.merge159 ], [ %call169, %or.rhs165 ], !dbg !238
  %cond171 = trunc i64 %or170 to i1, !dbg !238
  br i1 %cond171, label %then172, label %else173, !dbg !238

then172:                                          ; preds = %or.merge166
  %struct175 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !240
  %expr176 = load ptr, ptr %expr, align 8, !dbg !240
  %v.i64177 = ptrtoint ptr %expr176 to i64, !dbg !240
  %field178 = getelementptr inbounds nuw { i64, i64 }, ptr %struct175, i32 0, i32 0, !dbg !240
  store i64 %v.i64177, ptr %field178, align 8, !dbg !240
  %field179 = getelementptr inbounds nuw { i64, i64 }, ptr %struct175, i32 0, i32 1, !dbg !240
  store i64 %call136, ptr %field179, align 8, !dbg !240
  %struct.i64180 = ptrtoint ptr %struct175 to i64, !dbg !240
  %enum.ptr181 = call ptr @Expr.Propagate(i64 %struct.i64180), !dbg !240
  %enum.i64182 = ptrtoint ptr %enum.ptr181 to i64, !dbg !240
  store i64 %enum.i64182, ptr %expr, align 8, !dbg !240
  br label %merge174, !dbg !240

else173:                                          ; preds = %or.merge166
  %self183 = load i64, ptr %self, align 8, !dbg !240
  %etag184 = call i64 @TokenKind.LBrace(), !dbg !240
  %call185 = call i64 @Parser.check(i64 %self183, i64 %etag184), !dbg !240
  %cond186 = trunc i64 %call185 to i1, !dbg !240
  br i1 %cond186, label %then187, label %else188, !dbg !240

merge174:                                         ; preds = %merge189, %then172
  %ifval219 = phi i64 [ %enum.i64182, %then172 ], [ %ifval218, %merge189 ], !dbg !241
  br label %merge134, !dbg !241

then187:                                          ; preds = %else173
  %self190 = load i64, ptr %self, align 8, !dbg !242
  %call191 = call i64 @Parser.parse_block(i64 %self190), !dbg !242
  %blk = alloca i64, align 8, !dbg !242
  store i64 %call191, ptr %blk, align 8, !dbg !242
    #dbg_declare(ptr %blk, !203, !DIExpression(), !243)
  %struct192 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !244
  %expr193 = load ptr, ptr %expr, align 8, !dbg !244
  %v.i64194 = ptrtoint ptr %expr193 to i64, !dbg !244
  %field195 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct192, i32 0, i32 0, !dbg !244
  store i64 %v.i64194, ptr %field195, align 8, !dbg !244
  %field196 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct192, i32 0, i32 1, !dbg !244
  store i64 %call136, ptr %field196, align 8, !dbg !244
  %field197 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct192, i32 0, i32 2, !dbg !244
  store i64 0, ptr %field197, align 8, !dbg !244
  %enum.ptr198 = call ptr @Expr.Block(i64 %call191), !dbg !244
  %enum.i64199 = ptrtoint ptr %enum.ptr198 to i64, !dbg !244
  %field200 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct192, i32 0, i32 3, !dbg !244
  store i64 %enum.i64199, ptr %field200, align 8, !dbg !244
  %struct.i64201 = ptrtoint ptr %struct192 to i64, !dbg !244
  %enum.ptr202 = call ptr @Expr.Fallback(i64 %struct.i64201), !dbg !244
  %enum.i64203 = ptrtoint ptr %enum.ptr202 to i64, !dbg !244
  store i64 %enum.i64203, ptr %expr, align 8, !dbg !244
  br label %merge189, !dbg !244

else188:                                          ; preds = %else173
  %struct204 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !241
  %expr205 = load ptr, ptr %expr, align 8, !dbg !241
  %v.i64206 = ptrtoint ptr %expr205 to i64, !dbg !241
  %field207 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct204, i32 0, i32 0, !dbg !241
  store i64 %v.i64206, ptr %field207, align 8, !dbg !241
  %field208 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct204, i32 0, i32 1, !dbg !241
  store i64 %call136, ptr %field208, align 8, !dbg !241
  %field209 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct204, i32 0, i32 2, !dbg !241
  store i64 0, ptr %field209, align 8, !dbg !241
  %self210 = load i64, ptr %self, align 8, !dbg !241
  %a.ptr211 = inttoptr i64 %self210 to ptr, !dbg !241
  %call212 = call ptr @Parser.parse_unary(ptr %a.ptr211), !dbg !241
  %r.i64213 = ptrtoint ptr %call212 to i64, !dbg !241
  %field214 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct204, i32 0, i32 3, !dbg !241
  store i64 %r.i64213, ptr %field214, align 8, !dbg !241
  %struct.i64215 = ptrtoint ptr %struct204 to i64, !dbg !241
  %enum.ptr216 = call ptr @Expr.Fallback(i64 %struct.i64215), !dbg !241
  %enum.i64217 = ptrtoint ptr %enum.ptr216 to i64, !dbg !241
  store i64 %enum.i64217, ptr %expr, align 8, !dbg !241
  br label %merge189, !dbg !241

merge189:                                         ; preds = %else188, %then187
  %ifval218 = phi i64 [ %enum.i64203, %then187 ], [ %enum.i64217, %else188 ], !dbg !241
  br label %merge174, !dbg !241

post.break220:                                    ; No predecessors!
  br label %merge134, !dbg !216
}

define i64 @Parser.parse_primary(ptr %0) !dbg !245 {
entry:
  %self = alloca ptr, align 8, !dbg !209
  store ptr %0, ptr %self, align 8, !dbg !209
  %self1 = load i64, ptr %self, align 8, !dbg !251
  %call = call i64 @Parser.cur_pos(i64 %self1), !dbg !251
  %pos = alloca i64, align 8, !dbg !251
  store i64 %call, ptr %pos, align 8, !dbg !251
    #dbg_declare(ptr %pos, !247, !DIExpression(), !252)
  %self2 = load i64, ptr %self, align 8, !dbg !251
  %etag = call i64 @TokenKind.IntLit(), !dbg !251
  %call3 = call i64 @Parser.check(i64 %self2, i64 %etag), !dbg !251
  %cond = trunc i64 %call3 to i1, !dbg !251
  br i1 %cond, label %then, label %else, !dbg !251

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !253
  %self4 = load i64, ptr %self, align 8, !dbg !253
  %call5 = call i64 @Parser.advance_lexeme(i64 %self4), !dbg !253
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !253
  store i64 %call5, ptr %field, align 8, !dbg !253
  %field6 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !253
  store i64 %call, ptr %field6, align 8, !dbg !253
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !253
  %enum.ptr = call ptr @Expr.IntLit(i64 %struct.i64), !dbg !253
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !253
  ret i64 %enum.i64, !dbg !253

else:                                             ; preds = %entry
  br label %merge, !dbg !253

merge:                                            ; preds = %else
  %self7 = load i64, ptr %self, align 8, !dbg !253
  %etag8 = call i64 @TokenKind.FloatLit(), !dbg !253
  %call9 = call i64 @Parser.check(i64 %self7, i64 %etag8), !dbg !253
  %cond10 = trunc i64 %call9 to i1, !dbg !253
  br i1 %cond10, label %then11, label %else12, !dbg !253

then11:                                           ; preds = %merge
  %struct14 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !254
  %self15 = load i64, ptr %self, align 8, !dbg !254
  %call16 = call i64 @Parser.advance_lexeme(i64 %self15), !dbg !254
  %field17 = getelementptr inbounds nuw { i64, i64 }, ptr %struct14, i32 0, i32 0, !dbg !254
  store i64 %call16, ptr %field17, align 8, !dbg !254
  %field18 = getelementptr inbounds nuw { i64, i64 }, ptr %struct14, i32 0, i32 1, !dbg !254
  store i64 %call, ptr %field18, align 8, !dbg !254
  %struct.i6419 = ptrtoint ptr %struct14 to i64, !dbg !254
  %enum.ptr20 = call ptr @Expr.FloatLit(i64 %struct.i6419), !dbg !254
  %enum.i6421 = ptrtoint ptr %enum.ptr20 to i64, !dbg !254
  ret i64 %enum.i6421, !dbg !254

else12:                                           ; preds = %merge
  br label %merge13, !dbg !254

merge13:                                          ; preds = %else12
  %self22 = load i64, ptr %self, align 8, !dbg !254
  %etag23 = call i64 @TokenKind.StringLit(), !dbg !254
  %call24 = call i64 @Parser.check(i64 %self22, i64 %etag23), !dbg !254
  %cond25 = trunc i64 %call24 to i1, !dbg !254
  br i1 %cond25, label %then26, label %else27, !dbg !254

then26:                                           ; preds = %merge13
  %struct29 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !255
  %self30 = load i64, ptr %self, align 8, !dbg !255
  %call31 = call i64 @Parser.advance_lexeme(i64 %self30), !dbg !255
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct29, i32 0, i32 0, !dbg !255
  store i64 %call31, ptr %field32, align 8, !dbg !255
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct29, i32 0, i32 1, !dbg !255
  store i64 %call, ptr %field33, align 8, !dbg !255
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct29, i32 0, i32 2, !dbg !255
  store i64 0, ptr %field34, align 8, !dbg !255
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct29, i32 0, i32 3, !dbg !255
  store i64 0, ptr %field35, align 8, !dbg !255
  %struct.i6436 = ptrtoint ptr %struct29 to i64, !dbg !255
  %enum.ptr37 = call ptr @Expr.StringLit(i64 %struct.i6436), !dbg !255
  %enum.i6438 = ptrtoint ptr %enum.ptr37 to i64, !dbg !255
  ret i64 %enum.i6438, !dbg !255

else27:                                           ; preds = %merge13
  br label %merge28, !dbg !255

merge28:                                          ; preds = %else27
  %self39 = load i64, ptr %self, align 8, !dbg !255
  %etag40 = call i64 @TokenKind.RawStringLit(), !dbg !255
  %call41 = call i64 @Parser.check(i64 %self39, i64 %etag40), !dbg !255
  %cond42 = trunc i64 %call41 to i1, !dbg !255
  br i1 %cond42, label %then43, label %else44, !dbg !255

then43:                                           ; preds = %merge28
  %struct46 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !256
  %self47 = load i64, ptr %self, align 8, !dbg !256
  %call48 = call i64 @Parser.advance_lexeme(i64 %self47), !dbg !256
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct46, i32 0, i32 0, !dbg !256
  store i64 %call48, ptr %field49, align 8, !dbg !256
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct46, i32 0, i32 1, !dbg !256
  store i64 %call, ptr %field50, align 8, !dbg !256
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct46, i32 0, i32 2, !dbg !256
  store i64 1, ptr %field51, align 8, !dbg !256
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct46, i32 0, i32 3, !dbg !256
  store i64 0, ptr %field52, align 8, !dbg !256
  %struct.i6453 = ptrtoint ptr %struct46 to i64, !dbg !256
  %enum.ptr54 = call ptr @Expr.StringLit(i64 %struct.i6453), !dbg !256
  %enum.i6455 = ptrtoint ptr %enum.ptr54 to i64, !dbg !256
  ret i64 %enum.i6455, !dbg !256

else44:                                           ; preds = %merge28
  br label %merge45, !dbg !256

merge45:                                          ; preds = %else44
  %self56 = load i64, ptr %self, align 8, !dbg !256
  %etag57 = call i64 @TokenKind.MultiLineStringLit(), !dbg !256
  %call58 = call i64 @Parser.check(i64 %self56, i64 %etag57), !dbg !256
  %cond59 = trunc i64 %call58 to i1, !dbg !256
  br i1 %cond59, label %then60, label %else61, !dbg !256

then60:                                           ; preds = %merge45
  %struct63 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !257
  %self64 = load i64, ptr %self, align 8, !dbg !257
  %call65 = call i64 @Parser.advance_lexeme(i64 %self64), !dbg !257
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct63, i32 0, i32 0, !dbg !257
  store i64 %call65, ptr %field66, align 8, !dbg !257
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct63, i32 0, i32 1, !dbg !257
  store i64 %call, ptr %field67, align 8, !dbg !257
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct63, i32 0, i32 2, !dbg !257
  store i64 0, ptr %field68, align 8, !dbg !257
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct63, i32 0, i32 3, !dbg !257
  store i64 1, ptr %field69, align 8, !dbg !257
  %struct.i6470 = ptrtoint ptr %struct63 to i64, !dbg !257
  %enum.ptr71 = call ptr @Expr.StringLit(i64 %struct.i6470), !dbg !257
  %enum.i6472 = ptrtoint ptr %enum.ptr71 to i64, !dbg !257
  ret i64 %enum.i6472, !dbg !257

else61:                                           ; preds = %merge45
  br label %merge62, !dbg !257

merge62:                                          ; preds = %else61
  %self73 = load i64, ptr %self, align 8, !dbg !257
  %etag74 = call i64 @TokenKind.MultiLineRawStringLit(), !dbg !257
  %call75 = call i64 @Parser.check(i64 %self73, i64 %etag74), !dbg !257
  %cond76 = trunc i64 %call75 to i1, !dbg !257
  br i1 %cond76, label %then77, label %else78, !dbg !257

then77:                                           ; preds = %merge62
  %struct80 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !258
  %self81 = load i64, ptr %self, align 8, !dbg !258
  %call82 = call i64 @Parser.advance_lexeme(i64 %self81), !dbg !258
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct80, i32 0, i32 0, !dbg !258
  store i64 %call82, ptr %field83, align 8, !dbg !258
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct80, i32 0, i32 1, !dbg !258
  store i64 %call, ptr %field84, align 8, !dbg !258
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct80, i32 0, i32 2, !dbg !258
  store i64 1, ptr %field85, align 8, !dbg !258
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct80, i32 0, i32 3, !dbg !258
  store i64 1, ptr %field86, align 8, !dbg !258
  %struct.i6487 = ptrtoint ptr %struct80 to i64, !dbg !258
  %enum.ptr88 = call ptr @Expr.StringLit(i64 %struct.i6487), !dbg !258
  %enum.i6489 = ptrtoint ptr %enum.ptr88 to i64, !dbg !258
  ret i64 %enum.i6489, !dbg !258

else78:                                           ; preds = %merge62
  br label %merge79, !dbg !258

merge79:                                          ; preds = %else78
  %self90 = load i64, ptr %self, align 8, !dbg !258
  %etag91 = call i64 @TokenKind.KwTrue(), !dbg !258
  %call92 = call i64 @Parser.check(i64 %self90, i64 %etag91), !dbg !258
  %cond93 = trunc i64 %call92 to i1, !dbg !258
  br i1 %cond93, label %then94, label %else95, !dbg !258

then94:                                           ; preds = %merge79
  %self97 = load i64, ptr %self, align 8, !dbg !258
  %call98 = call i64 @Parser.advance(i64 %self97), !dbg !258
  %struct99 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !259
  %field100 = getelementptr inbounds nuw { i64, i64 }, ptr %struct99, i32 0, i32 0, !dbg !259
  store i64 1, ptr %field100, align 8, !dbg !259
  %field101 = getelementptr inbounds nuw { i64, i64 }, ptr %struct99, i32 0, i32 1, !dbg !259
  store i64 %call, ptr %field101, align 8, !dbg !259
  %struct.i64102 = ptrtoint ptr %struct99 to i64, !dbg !259
  %enum.ptr103 = call ptr @Expr.BoolLit(i64 %struct.i64102), !dbg !259
  %enum.i64104 = ptrtoint ptr %enum.ptr103 to i64, !dbg !259
  ret i64 %enum.i64104, !dbg !259

else95:                                           ; preds = %merge79
  br label %merge96, !dbg !259

merge96:                                          ; preds = %else95
  %self105 = load i64, ptr %self, align 8, !dbg !259
  %etag106 = call i64 @TokenKind.KwFalse(), !dbg !259
  %call107 = call i64 @Parser.check(i64 %self105, i64 %etag106), !dbg !259
  %cond108 = trunc i64 %call107 to i1, !dbg !259
  br i1 %cond108, label %then109, label %else110, !dbg !259

then109:                                          ; preds = %merge96
  %self112 = load i64, ptr %self, align 8, !dbg !259
  %call113 = call i64 @Parser.advance(i64 %self112), !dbg !259
  %struct114 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !260
  %field115 = getelementptr inbounds nuw { i64, i64 }, ptr %struct114, i32 0, i32 0, !dbg !260
  store i64 0, ptr %field115, align 8, !dbg !260
  %field116 = getelementptr inbounds nuw { i64, i64 }, ptr %struct114, i32 0, i32 1, !dbg !260
  store i64 %call, ptr %field116, align 8, !dbg !260
  %struct.i64117 = ptrtoint ptr %struct114 to i64, !dbg !260
  %enum.ptr118 = call ptr @Expr.BoolLit(i64 %struct.i64117), !dbg !260
  %enum.i64119 = ptrtoint ptr %enum.ptr118 to i64, !dbg !260
  ret i64 %enum.i64119, !dbg !260

else110:                                          ; preds = %merge96
  br label %merge111, !dbg !260

merge111:                                         ; preds = %else110
  %self120 = load i64, ptr %self, align 8, !dbg !260
  %etag121 = call i64 @TokenKind.KwUndefined(), !dbg !260
  %call122 = call i64 @Parser.check(i64 %self120, i64 %etag121), !dbg !260
  %cond123 = trunc i64 %call122 to i1, !dbg !260
  br i1 %cond123, label %then124, label %else125, !dbg !260

then124:                                          ; preds = %merge111
  %self127 = load i64, ptr %self, align 8, !dbg !260
  %call128 = call i64 @Parser.advance(i64 %self127), !dbg !260
  %struct129 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !261
  %field130 = getelementptr inbounds nuw { i64, i64 }, ptr %struct129, i32 0, i32 0, !dbg !261
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field130, align 8, !dbg !261
  %field131 = getelementptr inbounds nuw { i64, i64 }, ptr %struct129, i32 0, i32 1, !dbg !261
  store i64 %call, ptr %field131, align 8, !dbg !261
  %struct.i64132 = ptrtoint ptr %struct129 to i64, !dbg !261
  %enum.ptr133 = call ptr @Expr.Ident(i64 %struct.i64132), !dbg !261
  %enum.i64134 = ptrtoint ptr %enum.ptr133 to i64, !dbg !261
  ret i64 %enum.i64134, !dbg !261

else125:                                          ; preds = %merge111
  br label %merge126, !dbg !261

merge126:                                         ; preds = %else125
  %self135 = load i64, ptr %self, align 8, !dbg !261
  %etag136 = call i64 @TokenKind.KwSelf(), !dbg !261
  %call137 = call i64 @Parser.check(i64 %self135, i64 %etag136), !dbg !261
  %cond138 = trunc i64 %call137 to i1, !dbg !261
  br i1 %cond138, label %then139, label %else140, !dbg !261

then139:                                          ; preds = %merge126
  %self142 = load i64, ptr %self, align 8, !dbg !261
  %call143 = call i64 @Parser.advance(i64 %self142), !dbg !261
  %struct144 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !262
  %field145 = getelementptr inbounds nuw { i64, i64 }, ptr %struct144, i32 0, i32 0, !dbg !262
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field145, align 8, !dbg !262
  %field146 = getelementptr inbounds nuw { i64, i64 }, ptr %struct144, i32 0, i32 1, !dbg !262
  store i64 %call, ptr %field146, align 8, !dbg !262
  %struct.i64147 = ptrtoint ptr %struct144 to i64, !dbg !262
  %enum.ptr148 = call ptr @Expr.Ident(i64 %struct.i64147), !dbg !262
  %enum.i64149 = ptrtoint ptr %enum.ptr148 to i64, !dbg !262
  ret i64 %enum.i64149, !dbg !262

else140:                                          ; preds = %merge126
  br label %merge141, !dbg !262

merge141:                                         ; preds = %else140
  %self150 = load i64, ptr %self, align 8, !dbg !262
  %etag151 = call i64 @TokenKind.Ident(), !dbg !262
  %call152 = call i64 @Parser.check(i64 %self150, i64 %etag151), !dbg !262
  %cond153 = trunc i64 %call152 to i1, !dbg !262
  br i1 %cond153, label %then154, label %else155, !dbg !262

then154:                                          ; preds = %merge141
  %self157 = load i64, ptr %self, align 8, !dbg !263
  %call158 = call i64 @Parser.advance_lexeme(i64 %self157), !dbg !263
  %name = alloca i64, align 8, !dbg !263
  store i64 %call158, ptr %name, align 8, !dbg !263
    #dbg_declare(ptr %name, !248, !DIExpression(), !264)
  %self159 = load i64, ptr %self, align 8, !dbg !263
  %a.ptr = inttoptr i64 %self159 to ptr, !dbg !263
  %a.ptr160 = inttoptr i64 %call158 to ptr, !dbg !263
  call void @Parser.maybe_consume_expr_type_args(ptr %a.ptr, ptr %a.ptr160), !dbg !263
  %self161 = load i64, ptr %self, align 8, !dbg !263
  %etag162 = call i64 @TokenKind.LBrace(), !dbg !263
  %call163 = call i64 @Parser.check(i64 %self161, i64 %etag162), !dbg !263
  %and.l = trunc i64 %call163 to i1, !dbg !263
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !263

else155:                                          ; preds = %merge141
  br label %merge156, !dbg !265

merge156:                                         ; preds = %else155
  %self182 = load i64, ptr %self, align 8, !dbg !265
  %etag183 = call i64 @TokenKind.LParen(), !dbg !265
  %call184 = call i64 @Parser.check(i64 %self182, i64 %etag183), !dbg !265
  %cond185 = trunc i64 %call184 to i1, !dbg !265
  br i1 %cond185, label %then186, label %else187, !dbg !265

and.rhs:                                          ; preds = %then154
  %self164 = load i64, ptr %self, align 8, !dbg !263
  %a.ptr165 = inttoptr i64 %self164 to ptr, !dbg !263
  %call166 = call i1 @Parser.looks_like_struct_literal_body(ptr %a.ptr165), !dbg !263
  %p.i64 = zext i1 %call166 to i64, !dbg !263
  %and.r = trunc i64 %p.i64 to i1, !dbg !263
  br label %and.merge, !dbg !263

and.merge:                                        ; preds = %and.rhs, %then154
  %and = phi i64 [ 0, %then154 ], [ %p.i64, %and.rhs ], !dbg !263
  %cond167 = trunc i64 %and to i1, !dbg !263
  br i1 %cond167, label %then168, label %else169, !dbg !263

then168:                                          ; preds = %and.merge
  %self171 = load i64, ptr %self, align 8, !dbg !266
  %a.ptr172 = inttoptr i64 %self171 to ptr, !dbg !266
  %a.ptr173 = inttoptr i64 %call158 to ptr, !dbg !266
  %a.ptr174 = inttoptr i64 %call to ptr, !dbg !266
  %call175 = call i64 @Parser.parse_struct_literal(ptr %a.ptr172, ptr %a.ptr173, ptr %a.ptr174), !dbg !266
  ret i64 %call175, !dbg !266

else169:                                          ; preds = %and.merge
  br label %merge170, !dbg !266

merge170:                                         ; preds = %else169
  %struct176 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !265
  %field177 = getelementptr inbounds nuw { i64, i64 }, ptr %struct176, i32 0, i32 0, !dbg !265
  store i64 %call158, ptr %field177, align 8, !dbg !265
  %field178 = getelementptr inbounds nuw { i64, i64 }, ptr %struct176, i32 0, i32 1, !dbg !265
  store i64 %call, ptr %field178, align 8, !dbg !265
  %struct.i64179 = ptrtoint ptr %struct176 to i64, !dbg !265
  %enum.ptr180 = call ptr @Expr.Ident(i64 %struct.i64179), !dbg !265
  %enum.i64181 = ptrtoint ptr %enum.ptr180 to i64, !dbg !265
  ret i64 %enum.i64181, !dbg !265

then186:                                          ; preds = %merge156
  %self189 = load i64, ptr %self, align 8, !dbg !265
  %call190 = call i64 @Parser.advance(i64 %self189), !dbg !265
  %self191 = load i64, ptr %self, align 8, !dbg !265
  %call192 = call i64 @Parser.skip_newlines(i64 %self191), !dbg !265
  %self193 = load i64, ptr %self, align 8, !dbg !267
  %a.ptr194 = inttoptr i64 %self193 to ptr, !dbg !267
  %call195 = call ptr @Parser.parse_expr(ptr %a.ptr194), !dbg !267
  %r.i64 = ptrtoint ptr %call195 to i64, !dbg !267
  %inner = alloca i64, align 8, !dbg !267
  store i64 %r.i64, ptr %inner, align 8, !dbg !267
    #dbg_declare(ptr %inner, !249, !DIExpression(), !268)
  %self196 = load i64, ptr %self, align 8, !dbg !267
  %call197 = call i64 @Parser.skip_newlines(i64 %self196), !dbg !267
  %self198 = load i64, ptr %self, align 8, !dbg !267
  %etag199 = call i64 @TokenKind.RParen(), !dbg !267
  %call200 = call i64 @Parser.expect(i64 %self198, i64 %etag199), !dbg !267
  ret i64 %r.i64, !dbg !269

else187:                                          ; preds = %merge156
  br label %merge188, !dbg !269

merge188:                                         ; preds = %else187
  %self201 = load i64, ptr %self, align 8, !dbg !269
  %etag202 = call i64 @TokenKind.LBracket(), !dbg !269
  %call203 = call i64 @Parser.check(i64 %self201, i64 %etag202), !dbg !269
  %cond204 = trunc i64 %call203 to i1, !dbg !269
  br i1 %cond204, label %then205, label %else206, !dbg !269

then205:                                          ; preds = %merge188
  %self208 = load i64, ptr %self, align 8, !dbg !270
  %a.ptr209 = inttoptr i64 %self208 to ptr, !dbg !270
  %call210 = call i64 @Parser.parse_array_literal(ptr %a.ptr209), !dbg !270
  ret i64 %call210, !dbg !270

else206:                                          ; preds = %merge188
  br label %merge207, !dbg !270

merge207:                                         ; preds = %else206
  %self211 = load i64, ptr %self, align 8, !dbg !270
  %etag212 = call i64 @TokenKind.KwIf(), !dbg !270
  %call213 = call i64 @Parser.check(i64 %self211, i64 %etag212), !dbg !270
  %cond214 = trunc i64 %call213 to i1, !dbg !270
  br i1 %cond214, label %then215, label %else216, !dbg !270

then215:                                          ; preds = %merge207
  %self218 = load i64, ptr %self, align 8, !dbg !271
  %a.ptr219 = inttoptr i64 %self218 to ptr, !dbg !271
  %call220 = call i64 @Parser.parse_if_expr(ptr %a.ptr219), !dbg !271
  ret i64 %call220, !dbg !271

else216:                                          ; preds = %merge207
  br label %merge217, !dbg !271

merge217:                                         ; preds = %else216
  %self221 = load i64, ptr %self, align 8, !dbg !271
  %etag222 = call i64 @TokenKind.KwMatch(), !dbg !271
  %call223 = call i64 @Parser.check(i64 %self221, i64 %etag222), !dbg !271
  %cond224 = trunc i64 %call223 to i1, !dbg !271
  br i1 %cond224, label %then225, label %else226, !dbg !271

then225:                                          ; preds = %merge217
  %self228 = load i64, ptr %self, align 8, !dbg !272
  %a.ptr229 = inttoptr i64 %self228 to ptr, !dbg !272
  %call230 = call i64 @Parser.parse_match_expr(ptr %a.ptr229), !dbg !272
  ret i64 %call230, !dbg !272

else226:                                          ; preds = %merge217
  br label %merge227, !dbg !272

merge227:                                         ; preds = %else226
  %self231 = load i64, ptr %self, align 8, !dbg !272
  %etag232 = call i64 @TokenKind.Pipe(), !dbg !272
  %call233 = call i64 @Parser.check(i64 %self231, i64 %etag232), !dbg !272
  %cond234 = trunc i64 %call233 to i1, !dbg !272
  br i1 %cond234, label %then235, label %else236, !dbg !272

then235:                                          ; preds = %merge227
  %self238 = load i64, ptr %self, align 8, !dbg !273
  %a.ptr239 = inttoptr i64 %self238 to ptr, !dbg !273
  %call240 = call i64 @Parser.parse_closure(ptr %a.ptr239), !dbg !273
  ret i64 %call240, !dbg !273

else236:                                          ; preds = %merge227
  br label %merge237, !dbg !273

merge237:                                         ; preds = %else236
  %self241 = load i64, ptr %self, align 8, !dbg !273
  %etag242 = call i64 @TokenKind.DotDotDot(), !dbg !273
  %call243 = call i64 @Parser.check(i64 %self241, i64 %etag242), !dbg !273
  %cond244 = trunc i64 %call243 to i1, !dbg !273
  br i1 %cond244, label %then245, label %else246, !dbg !273

then245:                                          ; preds = %merge237
  %self248 = load i64, ptr %self, align 8, !dbg !274
  %call249 = call i64 @Parser.advance_pos(i64 %self248), !dbg !274
  %spread_pos = alloca i64, align 8, !dbg !274
  store i64 %call249, ptr %spread_pos, align 8, !dbg !274
    #dbg_declare(ptr %spread_pos, !250, !DIExpression(), !275)
  %struct250 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !276
  %field251 = getelementptr inbounds nuw { i64, i64 }, ptr %struct250, i32 0, i32 0, !dbg !276
  store i64 %call249, ptr %field251, align 8, !dbg !276
  %self252 = load i64, ptr %self, align 8, !dbg !276
  %a.ptr253 = inttoptr i64 %self252 to ptr, !dbg !276
  %call254 = call ptr @Parser.parse_expr(ptr %a.ptr253), !dbg !276
  %r.i64255 = ptrtoint ptr %call254 to i64, !dbg !276
  %field256 = getelementptr inbounds nuw { i64, i64 }, ptr %struct250, i32 0, i32 1, !dbg !276
  store i64 %r.i64255, ptr %field256, align 8, !dbg !276
  %struct.i64257 = ptrtoint ptr %struct250 to i64, !dbg !276
  %enum.ptr258 = call ptr @Expr.Spread(i64 %struct.i64257), !dbg !276
  %enum.i64259 = ptrtoint ptr %enum.ptr258 to i64, !dbg !276
  ret i64 %enum.i64259, !dbg !276

else246:                                          ; preds = %merge237
  br label %merge247, !dbg !276

merge247:                                         ; preds = %else246
  %self260 = load i64, ptr %self, align 8, !dbg !276
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !276
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !276
  %call261 = call i64 @Parser.error(i64 %self260, i64 %call, i64 %concat.i64), !dbg !276
  %self262 = load i64, ptr %self, align 8, !dbg !276
  %call263 = call i64 @Parser.at_end(i64 %self262), !dbg !276
  %not.cmp = icmp eq i64 %call263, 0, !dbg !276
  %not = zext i1 %not.cmp to i64, !dbg !276
  %cond264 = trunc i64 %not to i1, !dbg !276
  br i1 %cond264, label %then265, label %else266, !dbg !276

then265:                                          ; preds = %merge247
  %self268 = load i64, ptr %self, align 8, !dbg !276
  %call269 = call i64 @Parser.advance(i64 %self268), !dbg !276
  br label %merge267, !dbg !276

else266:                                          ; preds = %merge247
  br label %merge267, !dbg !276

merge267:                                         ; preds = %else266, %then265
  %ifval = phi i64 [ %call269, %then265 ], [ 0, %else266 ], !dbg !276
  %struct270 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !277
  %field271 = getelementptr inbounds nuw { i64, i64 }, ptr %struct270, i32 0, i32 0, !dbg !277
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %field271, align 8, !dbg !277
  %field272 = getelementptr inbounds nuw { i64, i64 }, ptr %struct270, i32 0, i32 1, !dbg !277
  store i64 %call, ptr %field272, align 8, !dbg !277
  %struct.i64273 = ptrtoint ptr %struct270 to i64, !dbg !277
  %enum.ptr274 = call ptr @Expr.Ident(i64 %struct.i64273), !dbg !277
  %enum.i64275 = ptrtoint ptr %enum.ptr274 to i64, !dbg !277
  ret i64 %enum.i64275, !dbg !277
}

declare i64 @Parser.error(i64, i64, i64)

declare i64 @Parser.cur_pos(i64)

declare i64 @TokenKind.Dot()

declare i64 @Parser.expect_lexeme(i64, i64)

declare i64 @TokenKind.Ident()

declare i64 @Expr.Field(i64)

declare i64 @TokenKind.LParen()

declare i64 @List.new()

declare i64 @TokenKind.RParen()

declare i64 @Parser.at_end(i64)

declare i64 @List.len(i64)

declare i64 @Parser.expect(i64, i64)

declare i64 @TokenKind.Comma()

declare i64 @List.push(i64, i64)

declare i64 @Parser.expect_pos(i64, i64)

declare i64 @Expr.Call(i64)

declare i64 @TokenKind.LBracket()

declare i64 @TokenKind.RBracket()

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

define void @Parser.maybe_consume_expr_type_args(ptr %0, ptr %1) !dbg !278 {
entry:
  %self = alloca ptr, align 8, !dbg !288
  store ptr %0, ptr %self, align 8, !dbg !288
  %_name = alloca ptr, align 8, !dbg !288
  store ptr %1, ptr %_name, align 8, !dbg !288
  %self1 = load i64, ptr %self, align 8, !dbg !288
  %etag = call i64 @TokenKind.Lt(), !dbg !288
  %call = call i64 @Parser.check(i64 %self1, i64 %etag), !dbg !288
  %not.cmp = icmp eq i64 %call, 0, !dbg !288
  %not = zext i1 %not.cmp to i64, !dbg !288
  %cond = trunc i64 %not to i1, !dbg !288
  br i1 %cond, label %then, label %else, !dbg !288

then:                                             ; preds = %entry
  ret void, !dbg !296

else:                                             ; preds = %entry
  br label %merge, !dbg !296

merge:                                            ; preds = %else
  %self2 = load i64, ptr %self, align 8, !dbg !297
  %xm.ptr = inttoptr i64 %self2 to ptr, !dbg !297
  %fget = call i64 @Parser.__field_get_tokens(ptr %xm.ptr), !dbg !297
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !297
  %call3 = call i64 @__token_list_len(ptr %a.ptr), !dbg !297
  %toks_len = alloca i64, align 8, !dbg !297
  store i64 %call3, ptr %toks_len, align 8, !dbg !297
    #dbg_declare(ptr %toks_len, !280, !DIExpression(), !298)
  %probe = alloca i64, align 8, !dbg !299
  %self4 = load i64, ptr %self, align 8, !dbg !299
  %xm.ptr5 = inttoptr i64 %self4 to ptr, !dbg !299
  %fget6 = call i64 @Parser.__field_get_pos(ptr %xm.ptr5), !dbg !299
  store i64 %fget6, ptr %probe, align 8, !dbg !299
    #dbg_declare(ptr %probe, !281, !DIExpression(), !300)
  %depth = alloca i64, align 8, !dbg !301
  store i64 0, ptr %depth, align 8, !dbg !301
    #dbg_declare(ptr %depth, !282, !DIExpression(), !302)
  %should_consume = alloca i64, align 8, !dbg !303
  store i64 0, ptr %should_consume, align 8, !dbg !303
    #dbg_declare(ptr %should_consume, !283, !DIExpression(), !304)
  %steps = alloca i64, align 8, !dbg !305
  store i64 0, ptr %steps, align 8, !dbg !305
    #dbg_declare(ptr %steps, !284, !DIExpression(), !306)
  br label %while.cond, !dbg !307

while.cond:                                       ; preds = %merge22, %merge
  %probe7 = load i64, ptr %probe, align 8, !dbg !307
  %lt = icmp slt i64 %probe7, %call3, !dbg !307
  %lt.i64 = zext i1 %lt to i64, !dbg !307
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !307
  br i1 %cond8, label %while.body, label %while.end, !dbg !307

while.body:                                       ; preds = %while.cond
  %steps9 = load i64, ptr %steps, align 8, !dbg !307
  %ge = icmp sge i64 %steps9, 1024, !dbg !307
  %ge.i64 = zext i1 %ge to i64, !dbg !307
  %cond10 = trunc i64 %ge.i64 to i1, !dbg !307
  br i1 %cond10, label %then11, label %else12, !dbg !307

while.end:                                        ; preds = %then150, %merge135, %then86, %merge71, %then36, %then11, %while.cond
  %should_consume162 = load i64, ptr %should_consume, align 8, !dbg !308
  %not.cmp163 = icmp eq i64 %should_consume162, 0, !dbg !308
  %not164 = zext i1 %not.cmp163 to i64, !dbg !308
  %cond165 = trunc i64 %not164 to i1, !dbg !308
  br i1 %cond165, label %then166, label %else167, !dbg !308

then11:                                           ; preds = %while.body
  br label %while.end, !dbg !309

else12:                                           ; preds = %while.body
  br label %merge13, !dbg !309

merge13:                                          ; preds = %else12, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else12 ], !dbg !309
  %self14 = load i64, ptr %self, align 8, !dbg !310
  %probe15 = load i64, ptr %probe, align 8, !dbg !310
  %a.ptr16 = inttoptr i64 %self14 to ptr, !dbg !310
  %call17 = call i64 @Parser.token_kind_at(ptr %a.ptr16, i64 %probe15), !dbg !310
  %k = alloca i64, align 8, !dbg !310
  store i64 %call17, ptr %k, align 8, !dbg !310
    #dbg_declare(ptr %k, !285, !DIExpression(), !311)
  %etag18 = call i64 @TokenKind.Lt(), !dbg !310
  %eq = icmp eq i64 %call17, %etag18, !dbg !310
  %eq.i64 = zext i1 %eq to i64, !dbg !310
  %cond19 = trunc i64 %eq.i64 to i1, !dbg !310
  br i1 %cond19, label %then20, label %else21, !dbg !310

post.break:                                       ; No predecessors!
  br label %merge13, !dbg !309

then20:                                           ; preds = %merge13
  %cur = load i64, ptr %depth, align 8, !dbg !312
  %addaug = add i64 %cur, 1, !dbg !312
  store i64 %addaug, ptr %depth, align 8, !dbg !312
  %cur23 = load i64, ptr %probe, align 8, !dbg !313
  %addaug24 = add i64 %cur23, 1, !dbg !313
  store i64 %addaug24, ptr %probe, align 8, !dbg !313
  br label %merge22, !dbg !313

else21:                                           ; preds = %merge13
  %etag25 = call i64 @TokenKind.Gt(), !dbg !313
  %eq26 = icmp eq i64 %call17, %etag25, !dbg !313
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !313
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !313
  br i1 %cond28, label %then29, label %else30, !dbg !313

merge22:                                          ; preds = %merge31, %then20
  %ifval159 = phi i64 [ 1, %then20 ], [ %ifval158, %merge31 ], !dbg !314
  %cur160 = load i64, ptr %steps, align 8, !dbg !308
  %addaug161 = add i64 %cur160, 1, !dbg !308
  store i64 %addaug161, ptr %steps, align 8, !dbg !308
  br label %while.cond, !dbg !308

then29:                                           ; preds = %else21
  %depth32 = load i64, ptr %depth, align 8, !dbg !313
  %eq33 = icmp eq i64 %depth32, 0, !dbg !313
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !313
  %cond35 = trunc i64 %eq.i6434 to i1, !dbg !313
  br i1 %cond35, label %then36, label %else37, !dbg !313

else30:                                           ; preds = %else21
  %etag75 = call i64 @TokenKind.Shr(), !dbg !315
  %eq76 = icmp eq i64 %call17, %etag75, !dbg !315
  %eq.i6477 = zext i1 %eq76 to i64, !dbg !315
  %cond78 = trunc i64 %eq.i6477 to i1, !dbg !315
  br i1 %cond78, label %then79, label %else80, !dbg !315

merge31:                                          ; preds = %merge81, %merge50
  %ifval158 = phi i64 [ %ifval74, %merge50 ], [ %ifval157, %merge81 ], !dbg !314
  br label %merge22, !dbg !314

then36:                                           ; preds = %then29
  br label %while.end, !dbg !316

else37:                                           ; preds = %then29
  br label %merge38, !dbg !316

merge38:                                          ; preds = %else37, %post.break39
  %ifval40 = phi i64 [ 0, %post.break39 ], [ 0, %else37 ], !dbg !316
  %cur41 = load i64, ptr %depth, align 8, !dbg !317
  %subaug = sub i64 %cur41, 1, !dbg !317
  store i64 %subaug, ptr %depth, align 8, !dbg !317
  %cur42 = load i64, ptr %probe, align 8, !dbg !318
  %addaug43 = add i64 %cur42, 1, !dbg !318
  store i64 %addaug43, ptr %probe, align 8, !dbg !318
  %depth44 = load i64, ptr %depth, align 8, !dbg !318
  %eq45 = icmp eq i64 %depth44, 0, !dbg !318
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !318
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !318
  br i1 %cond47, label %then48, label %else49, !dbg !318

post.break39:                                     ; No predecessors!
  br label %merge38, !dbg !316

then48:                                           ; preds = %merge38
  %self51 = load i64, ptr %self, align 8, !dbg !319
  %probe52 = load i64, ptr %probe, align 8, !dbg !319
  %a.ptr53 = inttoptr i64 %self51 to ptr, !dbg !319
  %call54 = call i64 @Parser.token_kind_at(ptr %a.ptr53, i64 %probe52), !dbg !319
  %next = alloca i64, align 8, !dbg !319
  store i64 %call54, ptr %next, align 8, !dbg !319
    #dbg_declare(ptr %next, !286, !DIExpression(), !320)
  %etag55 = call i64 @TokenKind.Dot(), !dbg !319
  %eq56 = icmp eq i64 %call54, %etag55, !dbg !319
  %eq.i6457 = zext i1 %eq56 to i64, !dbg !319
  %or.l = trunc i64 %eq.i6457 to i1, !dbg !319
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !319

else49:                                           ; preds = %merge38
  br label %merge50, !dbg !315

merge50:                                          ; preds = %else49, %post.break73
  %ifval74 = phi i64 [ 0, %post.break73 ], [ 0, %else49 ], !dbg !315
  br label %merge31, !dbg !315

or.rhs:                                           ; preds = %then48
  %etag58 = call i64 @TokenKind.LParen(), !dbg !319
  %eq59 = icmp eq i64 %call54, %etag58, !dbg !319
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !319
  br label %or.merge, !dbg !319

or.merge:                                         ; preds = %or.rhs, %then48
  %or = phi i64 [ 1, %then48 ], [ %eq.i6460, %or.rhs ], !dbg !319
  %or.l61 = trunc i64 %or to i1, !dbg !319
  br i1 %or.l61, label %or.merge63, label %or.rhs62, !dbg !319

or.rhs62:                                         ; preds = %or.merge
  %etag64 = call i64 @TokenKind.LBrace(), !dbg !319
  %eq65 = icmp eq i64 %call54, %etag64, !dbg !319
  %eq.i6466 = zext i1 %eq65 to i64, !dbg !319
  br label %or.merge63, !dbg !319

or.merge63:                                       ; preds = %or.rhs62, %or.merge
  %or67 = phi i64 [ 1, %or.merge ], [ %eq.i6466, %or.rhs62 ], !dbg !319
  %cond68 = trunc i64 %or67 to i1, !dbg !319
  br i1 %cond68, label %then69, label %else70, !dbg !319

then69:                                           ; preds = %or.merge63
  store i64 1, ptr %should_consume, align 8, !dbg !321
  br label %merge71, !dbg !321

else70:                                           ; preds = %or.merge63
  br label %merge71, !dbg !321

merge71:                                          ; preds = %else70, %then69
  %ifval72 = phi i64 [ 1, %then69 ], [ 0, %else70 ], !dbg !321
  br label %while.end, !dbg !315

post.break73:                                     ; No predecessors!
  br label %merge50, !dbg !315

then79:                                           ; preds = %else30
  %depth82 = load i64, ptr %depth, align 8, !dbg !315
  %eq83 = icmp eq i64 %depth82, 0, !dbg !315
  %eq.i6484 = zext i1 %eq83 to i64, !dbg !315
  %cond85 = trunc i64 %eq.i6484 to i1, !dbg !315
  br i1 %cond85, label %then86, label %else87, !dbg !315

else80:                                           ; preds = %else30
  %etag139 = call i64 @TokenKind.Newline(), !dbg !322
  %eq140 = icmp eq i64 %call17, %etag139, !dbg !322
  %eq.i64141 = zext i1 %eq140 to i64, !dbg !322
  %or.l142 = trunc i64 %eq.i64141 to i1, !dbg !322
  br i1 %or.l142, label %or.merge144, label %or.rhs143, !dbg !322

merge81:                                          ; preds = %merge152, %merge109
  %ifval157 = phi i64 [ %ifval138, %merge109 ], [ %ifval156, %merge152 ], !dbg !314
  br label %merge31, !dbg !314

then86:                                           ; preds = %then79
  br label %while.end, !dbg !323

else87:                                           ; preds = %then79
  br label %merge88, !dbg !323

merge88:                                          ; preds = %else87, %post.break89
  %ifval90 = phi i64 [ 0, %post.break89 ], [ 0, %else87 ], !dbg !323
  %depth91 = load i64, ptr %depth, align 8, !dbg !323
  %ge92 = icmp sge i64 %depth91, 2, !dbg !323
  %ge.i6493 = zext i1 %ge92 to i64, !dbg !323
  %cond94 = trunc i64 %ge.i6493 to i1, !dbg !323
  br i1 %cond94, label %then95, label %else96, !dbg !323

post.break89:                                     ; No predecessors!
  br label %merge88, !dbg !323

then95:                                           ; preds = %merge88
  %cur98 = load i64, ptr %depth, align 8, !dbg !324
  %subaug99 = sub i64 %cur98, 2, !dbg !324
  store i64 %subaug99, ptr %depth, align 8, !dbg !324
  br label %merge97, !dbg !324

else96:                                           ; preds = %merge88
  store i64 0, ptr %depth, align 8, !dbg !325
  br label %merge97, !dbg !325

merge97:                                          ; preds = %else96, %then95
  %ifval100 = phi i64 [ 2, %then95 ], [ 0, %else96 ], !dbg !325
  %cur101 = load i64, ptr %probe, align 8, !dbg !326
  %addaug102 = add i64 %cur101, 1, !dbg !326
  store i64 %addaug102, ptr %probe, align 8, !dbg !326
  %depth103 = load i64, ptr %depth, align 8, !dbg !326
  %eq104 = icmp eq i64 %depth103, 0, !dbg !326
  %eq.i64105 = zext i1 %eq104 to i64, !dbg !326
  %cond106 = trunc i64 %eq.i64105 to i1, !dbg !326
  br i1 %cond106, label %then107, label %else108, !dbg !326

then107:                                          ; preds = %merge97
  %self110 = load i64, ptr %self, align 8, !dbg !327
  %probe111 = load i64, ptr %probe, align 8, !dbg !327
  %a.ptr112 = inttoptr i64 %self110 to ptr, !dbg !327
  %call113 = call i64 @Parser.token_kind_at(ptr %a.ptr112, i64 %probe111), !dbg !327
  %next114 = alloca i64, align 8, !dbg !327
  store i64 %call113, ptr %next114, align 8, !dbg !327
    #dbg_declare(ptr %next114, !287, !DIExpression(), !328)
  %etag115 = call i64 @TokenKind.Dot(), !dbg !327
  %eq116 = icmp eq i64 %call113, %etag115, !dbg !327
  %eq.i64117 = zext i1 %eq116 to i64, !dbg !327
  %or.l118 = trunc i64 %eq.i64117 to i1, !dbg !327
  br i1 %or.l118, label %or.merge120, label %or.rhs119, !dbg !327

else108:                                          ; preds = %merge97
  br label %merge109, !dbg !322

merge109:                                         ; preds = %else108, %post.break137
  %ifval138 = phi i64 [ 0, %post.break137 ], [ 0, %else108 ], !dbg !322
  br label %merge81, !dbg !322

or.rhs119:                                        ; preds = %then107
  %etag121 = call i64 @TokenKind.LParen(), !dbg !327
  %eq122 = icmp eq i64 %call113, %etag121, !dbg !327
  %eq.i64123 = zext i1 %eq122 to i64, !dbg !327
  br label %or.merge120, !dbg !327

or.merge120:                                      ; preds = %or.rhs119, %then107
  %or124 = phi i64 [ 1, %then107 ], [ %eq.i64123, %or.rhs119 ], !dbg !327
  %or.l125 = trunc i64 %or124 to i1, !dbg !327
  br i1 %or.l125, label %or.merge127, label %or.rhs126, !dbg !327

or.rhs126:                                        ; preds = %or.merge120
  %etag128 = call i64 @TokenKind.LBrace(), !dbg !327
  %eq129 = icmp eq i64 %call113, %etag128, !dbg !327
  %eq.i64130 = zext i1 %eq129 to i64, !dbg !327
  br label %or.merge127, !dbg !327

or.merge127:                                      ; preds = %or.rhs126, %or.merge120
  %or131 = phi i64 [ 1, %or.merge120 ], [ %eq.i64130, %or.rhs126 ], !dbg !327
  %cond132 = trunc i64 %or131 to i1, !dbg !327
  br i1 %cond132, label %then133, label %else134, !dbg !327

then133:                                          ; preds = %or.merge127
  store i64 1, ptr %should_consume, align 8, !dbg !329
  br label %merge135, !dbg !329

else134:                                          ; preds = %or.merge127
  br label %merge135, !dbg !329

merge135:                                         ; preds = %else134, %then133
  %ifval136 = phi i64 [ 1, %then133 ], [ 0, %else134 ], !dbg !329
  br label %while.end, !dbg !322

post.break137:                                    ; No predecessors!
  br label %merge109, !dbg !322

or.rhs143:                                        ; preds = %else80
  %etag145 = call i64 @TokenKind.EOF(), !dbg !322
  %eq146 = icmp eq i64 %call17, %etag145, !dbg !322
  %eq.i64147 = zext i1 %eq146 to i64, !dbg !322
  br label %or.merge144, !dbg !322

or.merge144:                                      ; preds = %or.rhs143, %else80
  %or148 = phi i64 [ 1, %else80 ], [ %eq.i64147, %or.rhs143 ], !dbg !322
  %cond149 = trunc i64 %or148 to i1, !dbg !322
  br i1 %cond149, label %then150, label %else151, !dbg !322

then150:                                          ; preds = %or.merge144
  br label %while.end, !dbg !330

else151:                                          ; preds = %or.merge144
  %cur154 = load i64, ptr %probe, align 8, !dbg !314
  %addaug155 = add i64 %cur154, 1, !dbg !314
  store i64 %addaug155, ptr %probe, align 8, !dbg !314
  br label %merge152, !dbg !314

merge152:                                         ; preds = %else151, %post.break153
  %ifval156 = phi i64 [ 0, %post.break153 ], [ 1, %else151 ], !dbg !314
  br label %merge81, !dbg !314

post.break153:                                    ; No predecessors!
  br label %merge152, !dbg !330

then166:                                          ; preds = %while.end
  ret void, !dbg !331

else167:                                          ; preds = %while.end
  br label %merge168, !dbg !331

merge168:                                         ; preds = %else167
  store i64 0, ptr %depth, align 8, !dbg !332
  store i64 0, ptr %steps, align 8, !dbg !333
  br label %while.cond169, !dbg !334

while.cond169:                                    ; preds = %merge196, %merge168
  %self172 = load i64, ptr %self, align 8, !dbg !334
  %call173 = call i64 @Parser.at_end(i64 %self172), !dbg !334
  %not.cmp174 = icmp eq i64 %call173, 0, !dbg !334
  %not175 = zext i1 %not.cmp174 to i64, !dbg !334
  %cond176 = trunc i64 %not175 to i1, !dbg !334
  br i1 %cond176, label %while.body170, label %while.end171, !dbg !334

while.body170:                                    ; preds = %while.cond169
  %steps177 = load i64, ptr %steps, align 8, !dbg !334
  %ge178 = icmp sge i64 %steps177, 1024, !dbg !334
  %ge.i64179 = zext i1 %ge178 to i64, !dbg !334
  %cond180 = trunc i64 %ge.i64179 to i1, !dbg !334
  br i1 %cond180, label %then181, label %else182, !dbg !334

while.end171:                                     ; preds = %then260, %merge243, %then241, %then225, %then212, %then181, %while.cond169
  ret void, !dbg !335

then181:                                          ; preds = %while.body170
  %self184 = load i64, ptr %self, align 8, !dbg !334
  %self185 = load i64, ptr %self, align 8, !dbg !334
  %call186 = call i64 @Parser.cur_pos(i64 %self185), !dbg !334
  %call187 = call i64 @Parser.error(i64 %self184, i64 %call186, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [53 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !334
  br label %while.end171, !dbg !336

else182:                                          ; preds = %while.body170
  br label %merge183, !dbg !336

merge183:                                         ; preds = %else182, %post.break188
  %ifval189 = phi i64 [ 0, %post.break188 ], [ 0, %else182 ], !dbg !336
  %self190 = load i64, ptr %self, align 8, !dbg !336
  %etag191 = call i64 @TokenKind.Lt(), !dbg !336
  %call192 = call i64 @Parser.check(i64 %self190, i64 %etag191), !dbg !336
  %cond193 = trunc i64 %call192 to i1, !dbg !336
  br i1 %cond193, label %then194, label %else195, !dbg !336

post.break188:                                    ; No predecessors!
  br label %merge183, !dbg !336

then194:                                          ; preds = %merge183
  %cur197 = load i64, ptr %depth, align 8, !dbg !337
  %addaug198 = add i64 %cur197, 1, !dbg !337
  store i64 %addaug198, ptr %depth, align 8, !dbg !337
  %self199 = load i64, ptr %self, align 8, !dbg !337
  %call200 = call i64 @Parser.advance(i64 %self199), !dbg !337
  br label %merge196, !dbg !337

else195:                                          ; preds = %merge183
  %self201 = load i64, ptr %self, align 8, !dbg !337
  %etag202 = call i64 @TokenKind.Gt(), !dbg !337
  %call203 = call i64 @Parser.check(i64 %self201, i64 %etag202), !dbg !337
  %cond204 = trunc i64 %call203 to i1, !dbg !337
  br i1 %cond204, label %then205, label %else206, !dbg !337

merge196:                                         ; preds = %merge207, %then194
  %ifval269 = phi i64 [ %call200, %then194 ], [ %ifval268, %merge207 ], !dbg !338
  %cur270 = load i64, ptr %steps, align 8, !dbg !335
  %addaug271 = add i64 %cur270, 1, !dbg !335
  store i64 %addaug271, ptr %steps, align 8, !dbg !335
  br label %while.cond169, !dbg !335

then205:                                          ; preds = %else195
  %depth208 = load i64, ptr %depth, align 8, !dbg !337
  %eq209 = icmp eq i64 %depth208, 0, !dbg !337
  %eq.i64210 = zext i1 %eq209 to i64, !dbg !337
  %cond211 = trunc i64 %eq.i64210 to i1, !dbg !337
  br i1 %cond211, label %then212, label %else213, !dbg !337

else206:                                          ; preds = %else195
  %self230 = load i64, ptr %self, align 8, !dbg !339
  %etag231 = call i64 @TokenKind.Shr(), !dbg !339
  %call232 = call i64 @Parser.check(i64 %self230, i64 %etag231), !dbg !339
  %cond233 = trunc i64 %call232 to i1, !dbg !339
  br i1 %cond233, label %then234, label %else235, !dbg !339

merge207:                                         ; preds = %merge236, %merge227
  %ifval268 = phi i64 [ %ifval229, %merge227 ], [ %ifval267, %merge236 ], !dbg !338
  br label %merge196, !dbg !338

then212:                                          ; preds = %then205
  br label %while.end171, !dbg !340

else213:                                          ; preds = %then205
  br label %merge214, !dbg !340

merge214:                                         ; preds = %else213, %post.break215
  %ifval216 = phi i64 [ 0, %post.break215 ], [ 0, %else213 ], !dbg !340
  %cur217 = load i64, ptr %depth, align 8, !dbg !341
  %subaug218 = sub i64 %cur217, 1, !dbg !341
  store i64 %subaug218, ptr %depth, align 8, !dbg !341
  %self219 = load i64, ptr %self, align 8, !dbg !341
  %call220 = call i64 @Parser.advance(i64 %self219), !dbg !341
  %depth221 = load i64, ptr %depth, align 8, !dbg !341
  %eq222 = icmp eq i64 %depth221, 0, !dbg !341
  %eq.i64223 = zext i1 %eq222 to i64, !dbg !341
  %cond224 = trunc i64 %eq.i64223 to i1, !dbg !341
  br i1 %cond224, label %then225, label %else226, !dbg !341

post.break215:                                    ; No predecessors!
  br label %merge214, !dbg !340

then225:                                          ; preds = %merge214
  br label %while.end171, !dbg !339

else226:                                          ; preds = %merge214
  br label %merge227, !dbg !339

merge227:                                         ; preds = %else226, %post.break228
  %ifval229 = phi i64 [ 0, %post.break228 ], [ 0, %else226 ], !dbg !339
  br label %merge207, !dbg !339

post.break228:                                    ; No predecessors!
  br label %merge227, !dbg !339

then234:                                          ; preds = %else206
  %depth237 = load i64, ptr %depth, align 8, !dbg !339
  %eq238 = icmp eq i64 %depth237, 0, !dbg !339
  %eq.i64239 = zext i1 %eq238 to i64, !dbg !339
  %cond240 = trunc i64 %eq.i64239 to i1, !dbg !339
  br i1 %cond240, label %then241, label %else242, !dbg !339

else235:                                          ; preds = %else206
  %self249 = load i64, ptr %self, align 8, !dbg !342
  %etag250 = call i64 @TokenKind.Newline(), !dbg !342
  %call251 = call i64 @Parser.check(i64 %self249, i64 %etag250), !dbg !342
  %or.l252 = trunc i64 %call251 to i1, !dbg !342
  br i1 %or.l252, label %or.merge254, label %or.rhs253, !dbg !342

merge236:                                         ; preds = %merge262, %post.break248
  %ifval267 = phi i64 [ 0, %post.break248 ], [ %ifval266, %merge262 ], !dbg !338
  br label %merge207, !dbg !338

then241:                                          ; preds = %then234
  br label %while.end171, !dbg !343

else242:                                          ; preds = %then234
  br label %merge243, !dbg !343

merge243:                                         ; preds = %else242, %post.break244
  %ifval245 = phi i64 [ 0, %post.break244 ], [ 0, %else242 ], !dbg !343
  %self246 = load i64, ptr %self, align 8, !dbg !343
  %call247 = call i64 @Parser.advance(i64 %self246), !dbg !343
  br label %while.end171, !dbg !342

post.break244:                                    ; No predecessors!
  br label %merge243, !dbg !343

post.break248:                                    ; No predecessors!
  br label %merge236, !dbg !342

or.rhs253:                                        ; preds = %else235
  %self255 = load i64, ptr %self, align 8, !dbg !342
  %etag256 = call i64 @TokenKind.EOF(), !dbg !342
  %call257 = call i64 @Parser.check(i64 %self255, i64 %etag256), !dbg !342
  br label %or.merge254, !dbg !342

or.merge254:                                      ; preds = %or.rhs253, %else235
  %or258 = phi i64 [ 1, %else235 ], [ %call257, %or.rhs253 ], !dbg !342
  %cond259 = trunc i64 %or258 to i1, !dbg !342
  br i1 %cond259, label %then260, label %else261, !dbg !342

then260:                                          ; preds = %or.merge254
  br label %while.end171, !dbg !338

else261:                                          ; preds = %or.merge254
  %self264 = load i64, ptr %self, align 8, !dbg !338
  %call265 = call i64 @Parser.advance(i64 %self264), !dbg !338
  br label %merge262, !dbg !338

merge262:                                         ; preds = %else261, %post.break263
  %ifval266 = phi i64 [ 0, %post.break263 ], [ %call265, %else261 ], !dbg !338
  br label %merge236, !dbg !338

post.break263:                                    ; No predecessors!
  br label %merge262, !dbg !338
}

define i1 @Parser.looks_like_struct_literal_body(ptr %0) !dbg !289 {
entry:
  %self = alloca ptr, align 8, !dbg !344
  store ptr %0, ptr %self, align 8, !dbg !344
  %self1 = load i64, ptr %self, align 8, !dbg !348
  %xm.ptr = inttoptr i64 %self1 to ptr, !dbg !348
  %fget = call i64 @Parser.__field_get_tokens(ptr %xm.ptr), !dbg !348
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !348
  %call = call i64 @__token_list_len(ptr %a.ptr), !dbg !348
  %toks_len = alloca i64, align 8, !dbg !348
  store i64 %call, ptr %toks_len, align 8, !dbg !348
    #dbg_declare(ptr %toks_len, !291, !DIExpression(), !349)
  %i = alloca i64, align 8, !dbg !350
  %self2 = load i64, ptr %self, align 8, !dbg !350
  %xm.ptr3 = inttoptr i64 %self2 to ptr, !dbg !350
  %fget4 = call i64 @Parser.__field_get_pos(ptr %xm.ptr3), !dbg !350
  %add = add i64 %fget4, 1, !dbg !350
  store i64 %add, ptr %i, align 8, !dbg !350
    #dbg_declare(ptr %i, !292, !DIExpression(), !351)
  %steps = alloca i64, align 8, !dbg !352
  store i64 0, ptr %steps, align 8, !dbg !352
    #dbg_declare(ptr %steps, !293, !DIExpression(), !353)
  br label %while.cond, !dbg !354

while.cond:                                       ; preds = %merge, %entry
  %i5 = load i64, ptr %i, align 8, !dbg !354
  %lt = icmp slt i64 %i5, %call, !dbg !354
  %lt.i64 = zext i1 %lt to i64, !dbg !354
  %and.l = trunc i64 %lt.i64 to i1, !dbg !354
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !354

while.body:                                       ; preds = %and.merge
  %steps10 = load i64, ptr %steps, align 8, !dbg !354
  %ge = icmp sge i64 %steps10, 256, !dbg !354
  %ge.i64 = zext i1 %ge to i64, !dbg !354
  %cond11 = trunc i64 %ge.i64 to i1, !dbg !354
  br i1 %cond11, label %then, label %else, !dbg !354

while.end:                                        ; preds = %and.merge
  %i14 = load i64, ptr %i, align 8, !dbg !355
  %ge15 = icmp sge i64 %i14, %call, !dbg !355
  %ge.i6416 = zext i1 %ge15 to i64, !dbg !355
  %cond17 = trunc i64 %ge.i6416 to i1, !dbg !355
  br i1 %cond17, label %then18, label %else19, !dbg !355

and.rhs:                                          ; preds = %while.cond
  %self6 = load i64, ptr %self, align 8, !dbg !354
  %i7 = load i64, ptr %i, align 8, !dbg !354
  %a.ptr8 = inttoptr i64 %self6 to ptr, !dbg !354
  %call9 = call i64 @Parser.token_kind_at(ptr %a.ptr8, i64 %i7), !dbg !354
  %etag = call i64 @TokenKind.Newline(), !dbg !354
  %eq = icmp eq i64 %call9, %etag, !dbg !354
  %eq.i64 = zext i1 %eq to i64, !dbg !354
  %and.r = trunc i64 %eq.i64 to i1, !dbg !354
  br label %and.merge, !dbg !354

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %eq.i64, %and.rhs ], !dbg !354
  %cond = trunc i64 %and to i1, !dbg !354
  br i1 %cond, label %while.body, label %while.end, !dbg !354

then:                                             ; preds = %while.body
  ret i1 false, !dbg !356

else:                                             ; preds = %while.body
  br label %merge, !dbg !356

merge:                                            ; preds = %else
  %cur = load i64, ptr %i, align 8, !dbg !357
  %addaug = add i64 %cur, 1, !dbg !357
  store i64 %addaug, ptr %i, align 8, !dbg !357
  %cur12 = load i64, ptr %steps, align 8, !dbg !355
  %addaug13 = add i64 %cur12, 1, !dbg !355
  store i64 %addaug13, ptr %steps, align 8, !dbg !355
  br label %while.cond, !dbg !355

then18:                                           ; preds = %while.end
  ret i1 false, !dbg !358

else19:                                           ; preds = %while.end
  br label %merge20, !dbg !358

merge20:                                          ; preds = %else19
  %self21 = load i64, ptr %self, align 8, !dbg !359
  %i22 = load i64, ptr %i, align 8, !dbg !359
  %a.ptr23 = inttoptr i64 %self21 to ptr, !dbg !359
  %call24 = call i64 @Parser.token_kind_at(ptr %a.ptr23, i64 %i22), !dbg !359
  %k0 = alloca i64, align 8, !dbg !359
  store i64 %call24, ptr %k0, align 8, !dbg !359
    #dbg_declare(ptr %k0, !294, !DIExpression(), !360)
  %etag25 = call i64 @TokenKind.DotDotDot(), !dbg !359
  %eq26 = icmp eq i64 %call24, %etag25, !dbg !359
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !359
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !359
  br i1 %cond28, label %then29, label %else30, !dbg !359

then29:                                           ; preds = %merge20
  ret i1 true, !dbg !361

else30:                                           ; preds = %merge20
  br label %merge31, !dbg !361

merge31:                                          ; preds = %else30
  %etag32 = call i64 @TokenKind.Ident(), !dbg !361
  %eq33 = icmp eq i64 %call24, %etag32, !dbg !361
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !361
  %cond35 = trunc i64 %eq.i6434 to i1, !dbg !361
  br i1 %cond35, label %then36, label %else37, !dbg !361

then36:                                           ; preds = %merge31
  %j = alloca i64, align 8, !dbg !362
  %i39 = load i64, ptr %i, align 8, !dbg !362
  %add40 = add i64 %i39, 1, !dbg !362
  store i64 %add40, ptr %j, align 8, !dbg !362
    #dbg_declare(ptr %j, !295, !DIExpression(), !363)
  store i64 0, ptr %steps, align 8, !dbg !364
  br label %while.cond41, !dbg !365

else37:                                           ; preds = %merge31
  br label %merge38, !dbg !366

merge38:                                          ; preds = %else37, %merge89
  %ifval = phi i64 [ 0, %merge89 ], [ 0, %else37 ], !dbg !366
  ret i1 false, !dbg !288

while.cond41:                                     ; preds = %merge66, %then36
  %j44 = load i64, ptr %j, align 8, !dbg !365
  %lt45 = icmp slt i64 %j44, %call, !dbg !365
  %lt.i6446 = zext i1 %lt45 to i64, !dbg !365
  %and.l47 = trunc i64 %lt.i6446 to i1, !dbg !365
  br i1 %and.l47, label %and.rhs48, label %and.merge49, !dbg !365

while.body42:                                     ; preds = %and.merge49
  %steps60 = load i64, ptr %steps, align 8, !dbg !365
  %ge61 = icmp sge i64 %steps60, 256, !dbg !365
  %ge.i6462 = zext i1 %ge61 to i64, !dbg !365
  %cond63 = trunc i64 %ge.i6462 to i1, !dbg !365
  br i1 %cond63, label %then64, label %else65, !dbg !365

while.end43:                                      ; preds = %and.merge49
  %j71 = load i64, ptr %j, align 8, !dbg !367
  %lt72 = icmp slt i64 %j71, %call, !dbg !367
  %lt.i6473 = zext i1 %lt72 to i64, !dbg !367
  %and.l74 = trunc i64 %lt.i6473 to i1, !dbg !367
  br i1 %and.l74, label %and.rhs75, label %and.merge76, !dbg !367

and.rhs48:                                        ; preds = %while.cond41
  %self50 = load i64, ptr %self, align 8, !dbg !365
  %j51 = load i64, ptr %j, align 8, !dbg !365
  %a.ptr52 = inttoptr i64 %self50 to ptr, !dbg !365
  %call53 = call i64 @Parser.token_kind_at(ptr %a.ptr52, i64 %j51), !dbg !365
  %etag54 = call i64 @TokenKind.Newline(), !dbg !365
  %eq55 = icmp eq i64 %call53, %etag54, !dbg !365
  %eq.i6456 = zext i1 %eq55 to i64, !dbg !365
  %and.r57 = trunc i64 %eq.i6456 to i1, !dbg !365
  br label %and.merge49, !dbg !365

and.merge49:                                      ; preds = %and.rhs48, %while.cond41
  %and58 = phi i64 [ 0, %while.cond41 ], [ %eq.i6456, %and.rhs48 ], !dbg !365
  %cond59 = trunc i64 %and58 to i1, !dbg !365
  br i1 %cond59, label %while.body42, label %while.end43, !dbg !365

then64:                                           ; preds = %while.body42
  ret i1 false, !dbg !368

else65:                                           ; preds = %while.body42
  br label %merge66, !dbg !368

merge66:                                          ; preds = %else65
  %cur67 = load i64, ptr %j, align 8, !dbg !369
  %addaug68 = add i64 %cur67, 1, !dbg !369
  store i64 %addaug68, ptr %j, align 8, !dbg !369
  %cur69 = load i64, ptr %steps, align 8, !dbg !367
  %addaug70 = add i64 %cur69, 1, !dbg !367
  store i64 %addaug70, ptr %steps, align 8, !dbg !367
  br label %while.cond41, !dbg !367

and.rhs75:                                        ; preds = %while.end43
  %self77 = load i64, ptr %self, align 8, !dbg !367
  %j78 = load i64, ptr %j, align 8, !dbg !367
  %a.ptr79 = inttoptr i64 %self77 to ptr, !dbg !367
  %call80 = call i64 @Parser.token_kind_at(ptr %a.ptr79, i64 %j78), !dbg !367
  %etag81 = call i64 @TokenKind.Colon(), !dbg !367
  %eq82 = icmp eq i64 %call80, %etag81, !dbg !367
  %eq.i6483 = zext i1 %eq82 to i64, !dbg !367
  %and.r84 = trunc i64 %eq.i6483 to i1, !dbg !367
  br label %and.merge76, !dbg !367

and.merge76:                                      ; preds = %and.rhs75, %while.end43
  %and85 = phi i64 [ 0, %while.end43 ], [ %eq.i6483, %and.rhs75 ], !dbg !367
  %cond86 = trunc i64 %and85 to i1, !dbg !367
  br i1 %cond86, label %then87, label %else88, !dbg !367

then87:                                           ; preds = %and.merge76
  ret i1 true, !dbg !366

else88:                                           ; preds = %and.merge76
  br label %merge89, !dbg !366

merge89:                                          ; preds = %else88
  br label %merge38, !dbg !366
}

define i64 @Parser.parse_struct_literal(ptr %0, ptr %1, i64 %2) !dbg !370 {
entry:
  %self = alloca ptr, align 8, !dbg !379
  store ptr %0, ptr %self, align 8, !dbg !379
  %name = alloca ptr, align 8, !dbg !379
  store ptr %1, ptr %name, align 8, !dbg !379
  %name_pos = alloca i64, align 8, !dbg !379
  store i64 %2, ptr %name_pos, align 8, !dbg !379
  %self1 = load i64, ptr %self, align 8, !dbg !381
  %etag = call i64 @TokenKind.LBrace(), !dbg !381
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !381
  %lb = alloca i64, align 8, !dbg !381
  store i64 %call, ptr %lb, align 8, !dbg !381
    #dbg_declare(ptr %lb, !372, !DIExpression(), !382)
  %self2 = load i64, ptr %self, align 8, !dbg !381
  %call3 = call i64 @Parser.skip_newlines(i64 %self2), !dbg !381
  %fields = alloca i64, align 8, !dbg !383
  %call4 = call i64 @List.new(), !dbg !383
  store i64 %call4, ptr %fields, align 8, !dbg !383
    #dbg_declare(ptr %fields, !373, !DIExpression(), !384)
  %spread = alloca i64, align 8, !dbg !385
  %etag5 = call i64 @Option.None(), !dbg !385
  store i64 %etag5, ptr %spread, align 8, !dbg !385
    #dbg_declare(ptr %spread, !374, !DIExpression(), !386)
  %steps = alloca i64, align 8, !dbg !387
  store i64 0, ptr %steps, align 8, !dbg !387
    #dbg_declare(ptr %steps, !375, !DIExpression(), !388)
  br label %while.cond, !dbg !389

while.cond:                                       ; preds = %merge66, %entry
  %self6 = load i64, ptr %self, align 8, !dbg !389
  %etag7 = call i64 @TokenKind.RBrace(), !dbg !389
  %call8 = call i64 @Parser.check(i64 %self6, i64 %etag7), !dbg !389
  %not.cmp = icmp eq i64 %call8, 0, !dbg !389
  %not = zext i1 %not.cmp to i64, !dbg !389
  %and.l = trunc i64 %not to i1, !dbg !389
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !389

while.body:                                       ; preds = %and.merge
  %steps13 = load i64, ptr %steps, align 8, !dbg !389
  %ge = icmp sge i64 %steps13, 2048, !dbg !389
  %ge.i64 = zext i1 %ge to i64, !dbg !389
  %cond14 = trunc i64 %ge.i64 to i1, !dbg !389
  br i1 %cond14, label %then, label %else, !dbg !389

while.end:                                        ; preds = %then25, %then, %and.merge
  %self72 = load i64, ptr %self, align 8, !dbg !390
  %etag73 = call i64 @TokenKind.RBrace(), !dbg !390
  %call74 = call i64 @Parser.expect_pos(i64 %self72, i64 %etag73), !dbg !390
  %rb = alloca i64, align 8, !dbg !390
  store i64 %call74, ptr %rb, align 8, !dbg !390
    #dbg_declare(ptr %rb, !378, !DIExpression(), !391)
  %struct75 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !392
  %name76 = load ptr, ptr %name, align 8, !dbg !392
  %v.i64 = ptrtoint ptr %name76 to i64, !dbg !392
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct75, i32 0, i32 0, !dbg !392
  store i64 %v.i64, ptr %field77, align 8, !dbg !392
  %name_pos78 = load i64, ptr %name_pos, align 8, !dbg !392
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct75, i32 0, i32 1, !dbg !392
  store i64 %name_pos78, ptr %field79, align 8, !dbg !392
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct75, i32 0, i32 2, !dbg !392
  store i64 %call, ptr %field80, align 8, !dbg !392
  %fields81 = load i64, ptr %fields, align 8, !dbg !392
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct75, i32 0, i32 3, !dbg !392
  store i64 %fields81, ptr %field82, align 8, !dbg !392
  %spread83 = load i64, ptr %spread, align 8, !dbg !392
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct75, i32 0, i32 4, !dbg !392
  store i64 %spread83, ptr %field84, align 8, !dbg !392
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct75, i32 0, i32 5, !dbg !392
  store i64 %call74, ptr %field85, align 8, !dbg !392
  %struct.i6486 = ptrtoint ptr %struct75 to i64, !dbg !392
  %enum.ptr = call ptr @Expr.StructLiteral(i64 %struct.i6486), !dbg !392
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !392
  ret i64 %enum.i64, !dbg !392

and.rhs:                                          ; preds = %while.cond
  %self9 = load i64, ptr %self, align 8, !dbg !389
  %call10 = call i64 @Parser.at_end(i64 %self9), !dbg !389
  %not.cmp11 = icmp eq i64 %call10, 0, !dbg !389
  %not12 = zext i1 %not.cmp11 to i64, !dbg !389
  %and.r = trunc i64 %not12 to i1, !dbg !389
  br label %and.merge, !dbg !389

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not12, %and.rhs ], !dbg !389
  %cond = trunc i64 %and to i1, !dbg !389
  br i1 %cond, label %while.body, label %while.end, !dbg !389

then:                                             ; preds = %while.body
  %self15 = load i64, ptr %self, align 8, !dbg !389
  %self16 = load i64, ptr %self, align 8, !dbg !389
  %call17 = call i64 @Parser.cur_pos(i64 %self16), !dbg !389
  %call18 = call i64 @Parser.error(i64 %self15, i64 %call17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !389
  br label %while.end, !dbg !393

else:                                             ; preds = %while.body
  br label %merge, !dbg !393

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !393
  %self19 = load i64, ptr %self, align 8, !dbg !393
  %call20 = call i64 @Parser.skip_newlines(i64 %self19), !dbg !393
  %self21 = load i64, ptr %self, align 8, !dbg !393
  %etag22 = call i64 @TokenKind.RBrace(), !dbg !393
  %call23 = call i64 @Parser.check(i64 %self21, i64 %etag22), !dbg !393
  %cond24 = trunc i64 %call23 to i1, !dbg !393
  br i1 %cond24, label %then25, label %else26, !dbg !393

post.break:                                       ; No predecessors!
  br label %merge, !dbg !393

then25:                                           ; preds = %merge
  br label %while.end, !dbg !394

else26:                                           ; preds = %merge
  br label %merge27, !dbg !394

merge27:                                          ; preds = %else26, %post.break28
  %ifval29 = phi i64 [ 0, %post.break28 ], [ 0, %else26 ], !dbg !394
  %self30 = load i64, ptr %self, align 8, !dbg !394
  %etag31 = call i64 @TokenKind.DotDotDot(), !dbg !394
  %call32 = call i64 @Parser.check(i64 %self30, i64 %etag31), !dbg !394
  %cond33 = trunc i64 %call32 to i1, !dbg !394
  br i1 %cond33, label %then34, label %else35, !dbg !394

post.break28:                                     ; No predecessors!
  br label %merge27, !dbg !394

then34:                                           ; preds = %merge27
  %self37 = load i64, ptr %self, align 8, !dbg !394
  %call38 = call i64 @Parser.advance(i64 %self37), !dbg !394
  %tag = call i64 @Option.Some(), !dbg !395
  %self39 = load i64, ptr %self, align 8, !dbg !395
  %a.ptr = inttoptr i64 %self39 to ptr, !dbg !395
  %call40 = call ptr @Parser.parse_expr(ptr %a.ptr), !dbg !395
  %r.i64 = ptrtoint ptr %call40 to i64, !dbg !395
  %shl = shl i64 %r.i64, 8, !dbg !395
  %enum = or i64 %shl, %tag, !dbg !395
  store i64 %enum, ptr %spread, align 8, !dbg !395
  br label %merge36, !dbg !395

else35:                                           ; preds = %merge27
  %self41 = load i64, ptr %self, align 8, !dbg !396
  %call42 = call i64 @Parser.cur_pos(i64 %self41), !dbg !396
  %f_pos = alloca i64, align 8, !dbg !396
  store i64 %call42, ptr %f_pos, align 8, !dbg !396
    #dbg_declare(ptr %f_pos, !376, !DIExpression(), !397)
  %self43 = load i64, ptr %self, align 8, !dbg !398
  %etag44 = call i64 @TokenKind.Ident(), !dbg !398
  %call45 = call i64 @Parser.expect_lexeme(i64 %self43, i64 %etag44), !dbg !398
  %f_name = alloca i64, align 8, !dbg !398
  store i64 %call45, ptr %f_name, align 8, !dbg !398
    #dbg_declare(ptr %f_name, !377, !DIExpression(), !399)
  %self46 = load i64, ptr %self, align 8, !dbg !398
  %etag47 = call i64 @TokenKind.Colon(), !dbg !398
  %call48 = call i64 @Parser.expect(i64 %self46, i64 %etag47), !dbg !398
  %fields49 = load i64, ptr %fields, align 8, !dbg !398
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !398
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !398
  store i64 %call45, ptr %field, align 8, !dbg !398
  %field50 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !398
  store i64 %call42, ptr %field50, align 8, !dbg !398
  %self51 = load i64, ptr %self, align 8, !dbg !398
  %a.ptr52 = inttoptr i64 %self51 to ptr, !dbg !398
  %call53 = call ptr @Parser.parse_expr(ptr %a.ptr52), !dbg !398
  %r.i6454 = ptrtoint ptr %call53 to i64, !dbg !398
  %field55 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !398
  store i64 %r.i6454, ptr %field55, align 8, !dbg !398
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !398
  %call56 = call i64 @List.push(i64 %fields49, i64 %struct.i64), !dbg !398
  br label %merge36, !dbg !398

merge36:                                          ; preds = %else35, %then34
  %ifval57 = phi i64 [ %enum, %then34 ], [ %call56, %else35 ], !dbg !398
  %self58 = load i64, ptr %self, align 8, !dbg !398
  %call59 = call i64 @Parser.skip_newlines(i64 %self58), !dbg !398
  %self60 = load i64, ptr %self, align 8, !dbg !398
  %etag61 = call i64 @TokenKind.Comma(), !dbg !398
  %call62 = call i64 @Parser.check(i64 %self60, i64 %etag61), !dbg !398
  %cond63 = trunc i64 %call62 to i1, !dbg !398
  br i1 %cond63, label %then64, label %else65, !dbg !398

then64:                                           ; preds = %merge36
  %self67 = load i64, ptr %self, align 8, !dbg !398
  %call68 = call i64 @Parser.advance(i64 %self67), !dbg !398
  br label %merge66, !dbg !398

else65:                                           ; preds = %merge36
  br label %merge66, !dbg !398

merge66:                                          ; preds = %else65, %then64
  %ifval69 = phi i64 [ %call68, %then64 ], [ 0, %else65 ], !dbg !398
  %self70 = load i64, ptr %self, align 8, !dbg !398
  %call71 = call i64 @Parser.skip_newlines(i64 %self70), !dbg !398
  %cur = load i64, ptr %steps, align 8, !dbg !400
  %addaug = add i64 %cur, 1, !dbg !400
  store i64 %addaug, ptr %steps, align 8, !dbg !400
  br label %while.cond, !dbg !400
}

define i64 @Parser.parse_array_literal(ptr %0) !dbg !401 {
entry:
  %self = alloca ptr, align 8, !dbg !392
  store ptr %0, ptr %self, align 8, !dbg !392
  %self1 = load i64, ptr %self, align 8, !dbg !407
  %etag = call i64 @TokenKind.LBracket(), !dbg !407
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !407
  %lb = alloca i64, align 8, !dbg !407
  store i64 %call, ptr %lb, align 8, !dbg !407
    #dbg_declare(ptr %lb, !403, !DIExpression(), !408)
  %elems = alloca i64, align 8, !dbg !409
  %call2 = call i64 @List.new(), !dbg !409
  store i64 %call2, ptr %elems, align 8, !dbg !409
    #dbg_declare(ptr %elems, !404, !DIExpression(), !410)
  %self3 = load i64, ptr %self, align 8, !dbg !409
  %call4 = call i64 @Parser.skip_newlines(i64 %self3), !dbg !409
  %steps = alloca i64, align 8, !dbg !411
  store i64 0, ptr %steps, align 8, !dbg !411
    #dbg_declare(ptr %steps, !405, !DIExpression(), !412)
  br label %while.cond, !dbg !413

while.cond:                                       ; preds = %merge23, %entry
  %self5 = load i64, ptr %self, align 8, !dbg !413
  %etag6 = call i64 @TokenKind.RBracket(), !dbg !413
  %call7 = call i64 @Parser.check(i64 %self5, i64 %etag6), !dbg !413
  %not.cmp = icmp eq i64 %call7, 0, !dbg !413
  %not = zext i1 %not.cmp to i64, !dbg !413
  %and.l = trunc i64 %not to i1, !dbg !413
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !413

while.body:                                       ; preds = %and.merge
  %steps12 = load i64, ptr %steps, align 8, !dbg !413
  %ge = icmp sge i64 %steps12, 2048, !dbg !413
  %ge.i64 = zext i1 %ge to i64, !dbg !413
  %cond13 = trunc i64 %ge.i64 to i1, !dbg !413
  br i1 %cond13, label %then, label %else, !dbg !413

while.end:                                        ; preds = %then33, %then, %and.merge
  %self45 = load i64, ptr %self, align 8, !dbg !414
  %etag46 = call i64 @TokenKind.RBracket(), !dbg !414
  %call47 = call i64 @Parser.expect_pos(i64 %self45, i64 %etag46), !dbg !414
  %rb = alloca i64, align 8, !dbg !414
  store i64 %call47, ptr %rb, align 8, !dbg !414
    #dbg_declare(ptr %rb, !406, !DIExpression(), !415)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !416
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !416
  store i64 %call, ptr %field, align 8, !dbg !416
  %elems48 = load i64, ptr %elems, align 8, !dbg !416
  %field49 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !416
  store i64 %elems48, ptr %field49, align 8, !dbg !416
  %field50 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !416
  store i64 %call47, ptr %field50, align 8, !dbg !416
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !416
  %enum.ptr = call ptr @Expr.ArrayLiteral(i64 %struct.i64), !dbg !416
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !416
  ret i64 %enum.i64, !dbg !416

and.rhs:                                          ; preds = %while.cond
  %self8 = load i64, ptr %self, align 8, !dbg !413
  %call9 = call i64 @Parser.at_end(i64 %self8), !dbg !413
  %not.cmp10 = icmp eq i64 %call9, 0, !dbg !413
  %not11 = zext i1 %not.cmp10 to i64, !dbg !413
  %and.r = trunc i64 %not11 to i1, !dbg !413
  br label %and.merge, !dbg !413

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not11, %and.rhs ], !dbg !413
  %cond = trunc i64 %and to i1, !dbg !413
  br i1 %cond, label %while.body, label %while.end, !dbg !413

then:                                             ; preds = %while.body
  %self14 = load i64, ptr %self, align 8, !dbg !413
  %self15 = load i64, ptr %self, align 8, !dbg !413
  %call16 = call i64 @Parser.cur_pos(i64 %self15), !dbg !413
  %call17 = call i64 @Parser.error(i64 %self14, i64 %call16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !413
  br label %while.end, !dbg !417

else:                                             ; preds = %while.body
  br label %merge, !dbg !417

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !417
  %elems18 = load i64, ptr %elems, align 8, !dbg !417
  %call19 = call i64 @List.len(i64 %elems18), !dbg !417
  %gt = icmp sgt i64 %call19, 0, !dbg !417
  %gt.i64 = zext i1 %gt to i64, !dbg !417
  %cond20 = trunc i64 %gt.i64 to i1, !dbg !417
  br i1 %cond20, label %then21, label %else22, !dbg !417

post.break:                                       ; No predecessors!
  br label %merge, !dbg !417

then21:                                           ; preds = %merge
  %self24 = load i64, ptr %self, align 8, !dbg !417
  %etag25 = call i64 @TokenKind.Comma(), !dbg !417
  %call26 = call i64 @Parser.expect(i64 %self24, i64 %etag25), !dbg !417
  %self27 = load i64, ptr %self, align 8, !dbg !417
  %call28 = call i64 @Parser.skip_newlines(i64 %self27), !dbg !417
  %self29 = load i64, ptr %self, align 8, !dbg !417
  %etag30 = call i64 @TokenKind.RBracket(), !dbg !417
  %call31 = call i64 @Parser.check(i64 %self29, i64 %etag30), !dbg !417
  %cond32 = trunc i64 %call31 to i1, !dbg !417
  br i1 %cond32, label %then33, label %else34, !dbg !417

else22:                                           ; preds = %merge
  br label %merge23, !dbg !418

merge23:                                          ; preds = %else22, %merge35
  %ifval38 = phi i64 [ %ifval37, %merge35 ], [ 0, %else22 ], !dbg !418
  %elems39 = load i64, ptr %elems, align 8, !dbg !418
  %self40 = load i64, ptr %self, align 8, !dbg !418
  %a.ptr = inttoptr i64 %self40 to ptr, !dbg !418
  %call41 = call ptr @Parser.parse_expr(ptr %a.ptr), !dbg !418
  %r.i64 = ptrtoint ptr %call41 to i64, !dbg !418
  %call42 = call i64 @List.push(i64 %elems39, i64 %r.i64), !dbg !418
  %self43 = load i64, ptr %self, align 8, !dbg !418
  %call44 = call i64 @Parser.skip_newlines(i64 %self43), !dbg !418
  %cur = load i64, ptr %steps, align 8, !dbg !419
  %addaug = add i64 %cur, 1, !dbg !419
  store i64 %addaug, ptr %steps, align 8, !dbg !419
  br label %while.cond, !dbg !419

then33:                                           ; preds = %then21
  br label %while.end, !dbg !418

else34:                                           ; preds = %then21
  br label %merge35, !dbg !418

merge35:                                          ; preds = %else34, %post.break36
  %ifval37 = phi i64 [ 0, %post.break36 ], [ 0, %else34 ], !dbg !418
  br label %merge23, !dbg !418

post.break36:                                     ; No predecessors!
  br label %merge35, !dbg !418
}

declare i64 @TokenKind.KwIf()

define i64 @Parser.parse_if_expr(ptr %0) !dbg !420 {
entry:
  %self = alloca ptr, align 8, !dbg !416
  store ptr %0, ptr %self, align 8, !dbg !416
  %self1 = load i64, ptr %self, align 8, !dbg !426
  %etag = call i64 @TokenKind.KwIf(), !dbg !426
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !426
  %if_pos = alloca i64, align 8, !dbg !426
  store i64 %call, ptr %if_pos, align 8, !dbg !426
    #dbg_declare(ptr %if_pos, !422, !DIExpression(), !427)
  %self2 = load i64, ptr %self, align 8, !dbg !428
  %a.ptr = inttoptr i64 %self2 to ptr, !dbg !428
  %call3 = call ptr @Parser.parse_expr(ptr %a.ptr), !dbg !428
  %r.i64 = ptrtoint ptr %call3 to i64, !dbg !428
  %cond = alloca i64, align 8, !dbg !428
  store i64 %r.i64, ptr %cond, align 8, !dbg !428
    #dbg_declare(ptr %cond, !423, !DIExpression(), !429)
  %self4 = load i64, ptr %self, align 8, !dbg !428
  %call5 = call i64 @Parser.skip_newlines(i64 %self4), !dbg !428
  %self6 = load i64, ptr %self, align 8, !dbg !430
  %call7 = call i64 @Parser.parse_block(i64 %self6), !dbg !430
  %then_block = alloca i64, align 8, !dbg !430
  store i64 %call7, ptr %then_block, align 8, !dbg !430
    #dbg_declare(ptr %then_block, !424, !DIExpression(), !431)
  %else_branch = alloca i64, align 8, !dbg !432
  %etag8 = call i64 @Option.None(), !dbg !432
  store i64 %etag8, ptr %else_branch, align 8, !dbg !432
    #dbg_declare(ptr %else_branch, !425, !DIExpression(), !433)
  %self9 = load i64, ptr %self, align 8, !dbg !432
  %call10 = call i64 @Parser.skip_newlines(i64 %self9), !dbg !432
  %self11 = load i64, ptr %self, align 8, !dbg !432
  %etag12 = call i64 @TokenKind.KwElse(), !dbg !432
  %call13 = call i64 @Parser.check(i64 %self11, i64 %etag12), !dbg !432
  %cond14 = trunc i64 %call13 to i1, !dbg !432
  br i1 %cond14, label %then, label %else, !dbg !432

then:                                             ; preds = %entry
  %self15 = load i64, ptr %self, align 8, !dbg !432
  %call16 = call i64 @Parser.advance(i64 %self15), !dbg !432
  %self17 = load i64, ptr %self, align 8, !dbg !432
  %call18 = call i64 @Parser.skip_newlines(i64 %self17), !dbg !432
  %self19 = load i64, ptr %self, align 8, !dbg !432
  %etag20 = call i64 @TokenKind.KwIf(), !dbg !432
  %call21 = call i64 @Parser.check(i64 %self19, i64 %etag20), !dbg !432
  %cond22 = trunc i64 %call21 to i1, !dbg !432
  br i1 %cond22, label %then23, label %else24, !dbg !432

else:                                             ; preds = %entry
  br label %merge, !dbg !434

merge:                                            ; preds = %else, %merge25
  %ifval35 = phi i64 [ %ifval, %merge25 ], [ 0, %else ], !dbg !434
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !435
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !435
  store i64 %call, ptr %field, align 8, !dbg !435
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !435
  store i64 %r.i64, ptr %field36, align 8, !dbg !435
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !435
  store i64 %call7, ptr %field37, align 8, !dbg !435
  %else_branch38 = load i64, ptr %else_branch, align 8, !dbg !435
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !435
  store i64 %else_branch38, ptr %field39, align 8, !dbg !435
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !435
  %enum.ptr40 = call ptr @Expr.If(i64 %struct.i64), !dbg !435
  %enum.i6441 = ptrtoint ptr %enum.ptr40 to i64, !dbg !435
  ret i64 %enum.i6441, !dbg !435

then23:                                           ; preds = %then
  %tag = call i64 @Option.Some(), !dbg !436
  %self26 = load i64, ptr %self, align 8, !dbg !436
  %a.ptr27 = inttoptr i64 %self26 to ptr, !dbg !436
  %call28 = call ptr @Parser.parse_if_expr(ptr %a.ptr27), !dbg !436
  %r.i6429 = ptrtoint ptr %call28 to i64, !dbg !436
  %shl = shl i64 %r.i6429, 8, !dbg !436
  %enum = or i64 %shl, %tag, !dbg !436
  store i64 %enum, ptr %else_branch, align 8, !dbg !436
  br label %merge25, !dbg !436

else24:                                           ; preds = %then
  %tag30 = call i64 @Option.Some(), !dbg !434
  %self31 = load i64, ptr %self, align 8, !dbg !434
  %call32 = call i64 @Parser.parse_block(i64 %self31), !dbg !434
  %enum.ptr = call ptr @Expr.Block(i64 %call32), !dbg !434
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !434
  %shl33 = shl i64 %enum.i64, 8, !dbg !434
  %enum34 = or i64 %shl33, %tag30, !dbg !434
  store i64 %enum34, ptr %else_branch, align 8, !dbg !434
  br label %merge25, !dbg !434

merge25:                                          ; preds = %else24, %then23
  %ifval = phi i64 [ %enum, %then23 ], [ %enum34, %else24 ], !dbg !434
  br label %merge, !dbg !434
}

declare i64 @TokenKind.KwMatch()

define i64 @Parser.parse_match_expr(ptr %0) !dbg !437 {
entry:
  %self = alloca ptr, align 8, !dbg !435
  store ptr %0, ptr %self, align 8, !dbg !435
  %self1 = load i64, ptr %self, align 8, !dbg !449
  %etag = call i64 @TokenKind.KwMatch(), !dbg !449
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !449
  %match_pos = alloca i64, align 8, !dbg !449
  store i64 %call, ptr %match_pos, align 8, !dbg !449
    #dbg_declare(ptr %match_pos, !439, !DIExpression(), !450)
  %self2 = load i64, ptr %self, align 8, !dbg !451
  %a.ptr = inttoptr i64 %self2 to ptr, !dbg !451
  %call3 = call ptr @Parser.parse_expr(ptr %a.ptr), !dbg !451
  %r.i64 = ptrtoint ptr %call3 to i64, !dbg !451
  %subject = alloca i64, align 8, !dbg !451
  store i64 %r.i64, ptr %subject, align 8, !dbg !451
    #dbg_declare(ptr %subject, !440, !DIExpression(), !452)
  %self4 = load i64, ptr %self, align 8, !dbg !451
  %call5 = call i64 @Parser.skip_newlines(i64 %self4), !dbg !451
  %self6 = load i64, ptr %self, align 8, !dbg !451
  %etag7 = call i64 @TokenKind.LBrace(), !dbg !451
  %call8 = call i64 @Parser.expect(i64 %self6, i64 %etag7), !dbg !451
  %self9 = load i64, ptr %self, align 8, !dbg !451
  %call10 = call i64 @Parser.skip_newlines(i64 %self9), !dbg !451
  %arms = alloca i64, align 8, !dbg !453
  %call11 = call i64 @List.new(), !dbg !453
  store i64 %call11, ptr %arms, align 8, !dbg !453
    #dbg_declare(ptr %arms, !441, !DIExpression(), !454)
  %arm_steps = alloca i64, align 8, !dbg !455
  store i64 0, ptr %arm_steps, align 8, !dbg !455
    #dbg_declare(ptr %arm_steps, !442, !DIExpression(), !456)
  br label %while.cond, !dbg !457

while.cond:                                       ; preds = %merge142, %entry
  %self12 = load i64, ptr %self, align 8, !dbg !457
  %etag13 = call i64 @TokenKind.RBrace(), !dbg !457
  %call14 = call i64 @Parser.check(i64 %self12, i64 %etag13), !dbg !457
  %not.cmp = icmp eq i64 %call14, 0, !dbg !457
  %not = zext i1 %not.cmp to i64, !dbg !457
  %and.l = trunc i64 %not to i1, !dbg !457
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !457

while.body:                                       ; preds = %and.merge
  %arm_steps19 = load i64, ptr %arm_steps, align 8, !dbg !457
  %ge = icmp sge i64 %arm_steps19, 4096, !dbg !457
  %ge.i64 = zext i1 %ge to i64, !dbg !457
  %cond20 = trunc i64 %ge.i64 to i1, !dbg !457
  br i1 %cond20, label %then, label %else, !dbg !457

while.end:                                        ; preds = %then32, %then, %and.merge
  %self159 = load i64, ptr %self, align 8, !dbg !458
  %etag160 = call i64 @TokenKind.RBrace(), !dbg !458
  %call161 = call i64 @Parser.expect(i64 %self159, i64 %etag160), !dbg !458
  %struct162 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !459
  %field163 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct162, i32 0, i32 0, !dbg !459
  store i64 %call, ptr %field163, align 8, !dbg !459
  %field164 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct162, i32 0, i32 1, !dbg !459
  store i64 %r.i64, ptr %field164, align 8, !dbg !459
  %arms165 = load i64, ptr %arms, align 8, !dbg !459
  %field166 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct162, i32 0, i32 2, !dbg !459
  store i64 %arms165, ptr %field166, align 8, !dbg !459
  %struct.i64167 = ptrtoint ptr %struct162 to i64, !dbg !459
  %enum.ptr168 = call ptr @Expr.Match(i64 %struct.i64167), !dbg !459
  %enum.i64169 = ptrtoint ptr %enum.ptr168 to i64, !dbg !459
  ret i64 %enum.i64169, !dbg !459

and.rhs:                                          ; preds = %while.cond
  %self15 = load i64, ptr %self, align 8, !dbg !457
  %call16 = call i64 @Parser.at_end(i64 %self15), !dbg !457
  %not.cmp17 = icmp eq i64 %call16, 0, !dbg !457
  %not18 = zext i1 %not.cmp17 to i64, !dbg !457
  %and.r = trunc i64 %not18 to i1, !dbg !457
  br label %and.merge, !dbg !457

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not18, %and.rhs ], !dbg !457
  %cond = trunc i64 %and to i1, !dbg !457
  br i1 %cond, label %while.body, label %while.end, !dbg !457

then:                                             ; preds = %while.body
  %self21 = load i64, ptr %self, align 8, !dbg !457
  %self22 = load i64, ptr %self, align 8, !dbg !457
  %call23 = call i64 @Parser.cur_pos(i64 %self22), !dbg !457
  %call24 = call i64 @Parser.error(i64 %self21, i64 %call23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !457
  br label %while.end, !dbg !460

else:                                             ; preds = %while.body
  br label %merge, !dbg !460

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !460
  %self25 = load i64, ptr %self, align 8, !dbg !461
  %xm.ptr = inttoptr i64 %self25 to ptr, !dbg !461
  %fget = call i64 @Parser.__field_get_pos(ptr %xm.ptr), !dbg !461
  %before = alloca i64, align 8, !dbg !461
  store i64 %fget, ptr %before, align 8, !dbg !461
    #dbg_declare(ptr %before, !443, !DIExpression(), !462)
  %self26 = load i64, ptr %self, align 8, !dbg !461
  %call27 = call i64 @Parser.skip_newlines(i64 %self26), !dbg !461
  %self28 = load i64, ptr %self, align 8, !dbg !461
  %etag29 = call i64 @TokenKind.RBrace(), !dbg !461
  %call30 = call i64 @Parser.check(i64 %self28, i64 %etag29), !dbg !461
  %cond31 = trunc i64 %call30 to i1, !dbg !461
  br i1 %cond31, label %then32, label %else33, !dbg !461

post.break:                                       ; No predecessors!
  br label %merge, !dbg !460

then32:                                           ; preds = %merge
  br label %while.end, !dbg !463

else33:                                           ; preds = %merge
  br label %merge34, !dbg !463

merge34:                                          ; preds = %else33, %post.break35
  %ifval36 = phi i64 [ 0, %post.break35 ], [ 0, %else33 ], !dbg !463
  %self37 = load i64, ptr %self, align 8, !dbg !464
  %call38 = call i64 @Parser.parse_pattern(i64 %self37), !dbg !464
  %pattern = alloca i64, align 8, !dbg !464
  store i64 %call38, ptr %pattern, align 8, !dbg !464
    #dbg_declare(ptr %pattern, !444, !DIExpression(), !465)
  %arrow_pos = alloca i64, align 8, !dbg !466
  %self39 = load i64, ptr %self, align 8, !dbg !466
  %call40 = call i64 @Parser.cur_pos(i64 %self39), !dbg !466
  store i64 %call40, ptr %arrow_pos, align 8, !dbg !466
    #dbg_declare(ptr %arrow_pos, !445, !DIExpression(), !467)
  %self41 = load i64, ptr %self, align 8, !dbg !466
  %etag42 = call i64 @TokenKind.FatArrow(), !dbg !466
  %call43 = call i64 @Parser.check(i64 %self41, i64 %etag42), !dbg !466
  %cond44 = trunc i64 %call43 to i1, !dbg !466
  br i1 %cond44, label %then45, label %else46, !dbg !466

post.break35:                                     ; No predecessors!
  br label %merge34, !dbg !463

then45:                                           ; preds = %merge34
  %self48 = load i64, ptr %self, align 8, !dbg !468
  %call49 = call i64 @Parser.advance_pos(i64 %self48), !dbg !468
  store i64 %call49, ptr %arrow_pos, align 8, !dbg !468
  br label %merge47, !dbg !468

else46:                                           ; preds = %merge34
  %self50 = load i64, ptr %self, align 8, !dbg !468
  %etag51 = call i64 @TokenKind.Assign(), !dbg !468
  %call52 = call i64 @Parser.check(i64 %self50, i64 %etag51), !dbg !468
  %and.l53 = trunc i64 %call52 to i1, !dbg !468
  br i1 %and.l53, label %and.rhs54, label %and.merge55, !dbg !468

merge47:                                          ; preds = %merge64, %then45
  %ifval74 = phi i64 [ %call49, %then45 ], [ %ifval73, %merge64 ], !dbg !469
  %body = alloca ptr, align 8, !dbg !470
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !470
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !470
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !470
  %self75 = load i64, ptr %self, align 8, !dbg !470
  %call76 = call i64 @Parser.cur_pos(i64 %self75), !dbg !470
  %field77 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !470
  store i64 %call76, ptr %field77, align 8, !dbg !470
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !470
  %enum.ptr = call ptr @Expr.Ident(i64 %struct.i64), !dbg !470
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !470
  store i64 %enum.i64, ptr %body, align 8, !dbg !470
    #dbg_declare(ptr %body, !446, !DIExpression(), !471)
  %consumed_newline = alloca i64, align 8, !dbg !472
  store i64 0, ptr %consumed_newline, align 8, !dbg !472
    #dbg_declare(ptr %consumed_newline, !447, !DIExpression(), !473)
  %self78 = load i64, ptr %self, align 8, !dbg !472
  %etag79 = call i64 @TokenKind.LBrace(), !dbg !472
  %call80 = call i64 @Parser.check(i64 %self78, i64 %etag79), !dbg !472
  %cond81 = trunc i64 %call80 to i1, !dbg !472
  br i1 %cond81, label %then82, label %else83, !dbg !472

and.rhs54:                                        ; preds = %else46
  %self56 = load i64, ptr %self, align 8, !dbg !468
  %call57 = call i64 @Parser.peek_kind(i64 %self56), !dbg !468
  %etag58 = call i64 @TokenKind.Gt(), !dbg !468
  %eq = icmp eq i64 %call57, %etag58, !dbg !468
  %eq.i64 = zext i1 %eq to i64, !dbg !468
  %and.r59 = trunc i64 %eq.i64 to i1, !dbg !468
  br label %and.merge55, !dbg !468

and.merge55:                                      ; preds = %and.rhs54, %else46
  %and60 = phi i64 [ 0, %else46 ], [ %eq.i64, %and.rhs54 ], !dbg !468
  %cond61 = trunc i64 %and60 to i1, !dbg !468
  br i1 %cond61, label %then62, label %else63, !dbg !468

then62:                                           ; preds = %and.merge55
  %self65 = load i64, ptr %self, align 8, !dbg !474
  %call66 = call i64 @Parser.advance_pos(i64 %self65), !dbg !474
  store i64 %call66, ptr %arrow_pos, align 8, !dbg !474
  %self67 = load i64, ptr %self, align 8, !dbg !474
  %etag68 = call i64 @TokenKind.Gt(), !dbg !474
  %call69 = call i64 @Parser.expect(i64 %self67, i64 %etag68), !dbg !474
  br label %merge64, !dbg !474

else63:                                           ; preds = %and.merge55
  %self70 = load i64, ptr %self, align 8, !dbg !469
  %etag71 = call i64 @TokenKind.FatArrow(), !dbg !469
  %call72 = call i64 @Parser.expect_pos(i64 %self70, i64 %etag71), !dbg !469
  store i64 %call72, ptr %arrow_pos, align 8, !dbg !469
  br label %merge64, !dbg !469

merge64:                                          ; preds = %else63, %then62
  %ifval73 = phi i64 [ %call69, %then62 ], [ %call72, %else63 ], !dbg !469
  br label %merge47, !dbg !469

then82:                                           ; preds = %merge47
  %self85 = load i64, ptr %self, align 8, !dbg !475
  %call86 = call i64 @Parser.parse_block(i64 %self85), !dbg !475
  %enum.ptr87 = call ptr @Expr.Block(i64 %call86), !dbg !475
  %enum.i6488 = ptrtoint ptr %enum.ptr87 to i64, !dbg !475
  store i64 %enum.i6488, ptr %body, align 8, !dbg !475
  br label %merge84, !dbg !475

else83:                                           ; preds = %merge47
  %self89 = load i64, ptr %self, align 8, !dbg !475
  %etag90 = call i64 @TokenKind.KwReturn(), !dbg !475
  %call91 = call i64 @Parser.check(i64 %self89, i64 %etag90), !dbg !475
  %cond92 = trunc i64 %call91 to i1, !dbg !475
  br i1 %cond92, label %then93, label %else94, !dbg !475

merge84:                                          ; preds = %merge95, %then82
  %ifval116 = phi i64 [ %enum.i6488, %then82 ], [ %ifval115, %merge95 ], !dbg !476
  %arms117 = load i64, ptr %arms, align 8, !dbg !476
  %struct118 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !476
  %field119 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct118, i32 0, i32 0, !dbg !476
  store i64 %call38, ptr %field119, align 8, !dbg !476
  %arrow_pos120 = load i64, ptr %arrow_pos, align 8, !dbg !476
  %field121 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct118, i32 0, i32 1, !dbg !476
  store i64 %arrow_pos120, ptr %field121, align 8, !dbg !476
  %body122 = load ptr, ptr %body, align 8, !dbg !476
  %v.i64 = ptrtoint ptr %body122 to i64, !dbg !476
  %field123 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct118, i32 0, i32 2, !dbg !476
  store i64 %v.i64, ptr %field123, align 8, !dbg !476
  %struct.i64124 = ptrtoint ptr %struct118 to i64, !dbg !476
  %call125 = call i64 @List.push(i64 %arms117, i64 %struct.i64124), !dbg !476
  %consumed_newline126 = load i64, ptr %consumed_newline, align 8, !dbg !476
  %not.cmp127 = icmp eq i64 %consumed_newline126, 0, !dbg !476
  %not128 = zext i1 %not.cmp127 to i64, !dbg !476
  %cond129 = trunc i64 %not128 to i1, !dbg !476
  br i1 %cond129, label %then130, label %else131, !dbg !476

then93:                                           ; preds = %else83
  %stmts = alloca i64, align 8, !dbg !477
  %call96 = call i64 @List.new(), !dbg !477
  store i64 %call96, ptr %stmts, align 8, !dbg !477
    #dbg_declare(ptr %stmts, !448, !DIExpression(), !478)
  %stmts97 = load i64, ptr %stmts, align 8, !dbg !477
  %self98 = load i64, ptr %self, align 8, !dbg !477
  %call99 = call i64 @Parser.parse_return_stmt(i64 %self98), !dbg !477
  %call100 = call i64 @List.push(i64 %stmts97, i64 %call99), !dbg !477
  %struct101 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !479
  %stmts102 = load i64, ptr %stmts, align 8, !dbg !479
  %field103 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct101, i32 0, i32 0, !dbg !479
  store i64 %stmts102, ptr %field103, align 8, !dbg !479
  %arrow_pos104 = load i64, ptr %arrow_pos, align 8, !dbg !479
  %field105 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct101, i32 0, i32 1, !dbg !479
  store i64 %arrow_pos104, ptr %field105, align 8, !dbg !479
  %arrow_pos106 = load i64, ptr %arrow_pos, align 8, !dbg !479
  %field107 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct101, i32 0, i32 2, !dbg !479
  store i64 %arrow_pos106, ptr %field107, align 8, !dbg !479
  %struct.i64108 = ptrtoint ptr %struct101 to i64, !dbg !479
  %enum.ptr109 = call ptr @Expr.Block(i64 %struct.i64108), !dbg !479
  %enum.i64110 = ptrtoint ptr %enum.ptr109 to i64, !dbg !479
  store i64 %enum.i64110, ptr %body, align 8, !dbg !479
  store i64 1, ptr %consumed_newline, align 8, !dbg !480
  br label %merge95, !dbg !480

else94:                                           ; preds = %else83
  %self111 = load i64, ptr %self, align 8, !dbg !476
  %a.ptr112 = inttoptr i64 %self111 to ptr, !dbg !476
  %call113 = call ptr @Parser.parse_expr(ptr %a.ptr112), !dbg !476
  %r.i64114 = ptrtoint ptr %call113 to i64, !dbg !476
  store i64 %r.i64114, ptr %body, align 8, !dbg !476
  br label %merge95, !dbg !476

merge95:                                          ; preds = %else94, %then93
  %ifval115 = phi i64 [ 1, %then93 ], [ %r.i64114, %else94 ], !dbg !476
  br label %merge84, !dbg !476

then130:                                          ; preds = %merge84
  %self133 = load i64, ptr %self, align 8, !dbg !476
  %call134 = call i64 @Parser.expect_newline(i64 %self133), !dbg !476
  br label %merge132, !dbg !476

else131:                                          ; preds = %merge84
  br label %merge132, !dbg !476

merge132:                                         ; preds = %else131, %then130
  %ifval135 = phi i64 [ %call134, %then130 ], [ 0, %else131 ], !dbg !476
  %self136 = load i64, ptr %self, align 8, !dbg !476
  %xm.ptr137 = inttoptr i64 %self136 to ptr, !dbg !476
  %fget138 = call i64 @Parser.__field_get_pos(ptr %xm.ptr137), !dbg !476
  %le = icmp sle i64 %fget138, %fget, !dbg !476
  %le.i64 = zext i1 %le to i64, !dbg !476
  %cond139 = trunc i64 %le.i64 to i1, !dbg !476
  br i1 %cond139, label %then140, label %else141, !dbg !476

then140:                                          ; preds = %merge132
  %self143 = load i64, ptr %self, align 8, !dbg !476
  %self144 = load i64, ptr %self, align 8, !dbg !476
  %call145 = call i64 @Parser.cur_pos(i64 %self144), !dbg !476
  %call146 = call i64 @Parser.error(i64 %self143, i64 %call145, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !476
  %self147 = load i64, ptr %self, align 8, !dbg !476
  %call148 = call i64 @Parser.at_end(i64 %self147), !dbg !476
  %not.cmp149 = icmp eq i64 %call148, 0, !dbg !476
  %not150 = zext i1 %not.cmp149 to i64, !dbg !476
  %cond151 = trunc i64 %not150 to i1, !dbg !476
  br i1 %cond151, label %then152, label %else153, !dbg !476

else141:                                          ; preds = %merge132
  br label %merge142, !dbg !476

merge142:                                         ; preds = %else141, %merge154
  %ifval158 = phi i64 [ %ifval157, %merge154 ], [ 0, %else141 ], !dbg !476
  %cur = load i64, ptr %arm_steps, align 8, !dbg !458
  %addaug = add i64 %cur, 1, !dbg !458
  store i64 %addaug, ptr %arm_steps, align 8, !dbg !458
  br label %while.cond, !dbg !458

then152:                                          ; preds = %then140
  %self155 = load i64, ptr %self, align 8, !dbg !476
  %call156 = call i64 @Parser.advance(i64 %self155), !dbg !476
  br label %merge154, !dbg !476

else153:                                          ; preds = %then140
  br label %merge154, !dbg !476

merge154:                                         ; preds = %else153, %then152
  %ifval157 = phi i64 [ %call156, %then152 ], [ 0, %else153 ], !dbg !476
  br label %merge142, !dbg !476
}

define i64 @Parser.parse_closure(ptr %0) !dbg !481 {
entry:
  %self = alloca ptr, align 8, !dbg !459
  store ptr %0, ptr %self, align 8, !dbg !459
  %self1 = load i64, ptr %self, align 8, !dbg !489
  %etag = call i64 @TokenKind.Pipe(), !dbg !489
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !489
  %pipe_pos = alloca i64, align 8, !dbg !489
  store i64 %call, ptr %pipe_pos, align 8, !dbg !489
    #dbg_declare(ptr %pipe_pos, !483, !DIExpression(), !490)
  %params = alloca i64, align 8, !dbg !491
  %call2 = call i64 @List.new(), !dbg !491
  store i64 %call2, ptr %params, align 8, !dbg !491
    #dbg_declare(ptr %params, !484, !DIExpression(), !492)
  %steps = alloca i64, align 8, !dbg !493
  store i64 0, ptr %steps, align 8, !dbg !493
    #dbg_declare(ptr %steps, !485, !DIExpression(), !494)
  br label %while.cond, !dbg !495

while.cond:                                       ; preds = %merge49, %entry
  %self3 = load i64, ptr %self, align 8, !dbg !495
  %etag4 = call i64 @TokenKind.Pipe(), !dbg !495
  %call5 = call i64 @Parser.check(i64 %self3, i64 %etag4), !dbg !495
  %not.cmp = icmp eq i64 %call5, 0, !dbg !495
  %not = zext i1 %not.cmp to i64, !dbg !495
  %and.l = trunc i64 %not to i1, !dbg !495
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !495

while.body:                                       ; preds = %and.merge
  %steps10 = load i64, ptr %steps, align 8, !dbg !495
  %ge = icmp sge i64 %steps10, 1024, !dbg !495
  %ge.i64 = zext i1 %ge to i64, !dbg !495
  %cond11 = trunc i64 %ge.i64 to i1, !dbg !495
  br i1 %cond11, label %then, label %else, !dbg !495

while.end:                                        ; preds = %then31, %then, %and.merge
  %self62 = load i64, ptr %self, align 8, !dbg !496
  %etag63 = call i64 @TokenKind.Pipe(), !dbg !496
  %call64 = call i64 @Parser.expect(i64 %self62, i64 %etag63), !dbg !496
  %struct65 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !497
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 0, !dbg !497
  store i64 %call, ptr %field66, align 8, !dbg !497
  %params67 = load i64, ptr %params, align 8, !dbg !497
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 1, !dbg !497
  store i64 %params67, ptr %field68, align 8, !dbg !497
  %etag69 = call i64 @Option.None(), !dbg !497
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 2, !dbg !497
  store i64 %etag69, ptr %field70, align 8, !dbg !497
  %self71 = load i64, ptr %self, align 8, !dbg !497
  %a.ptr = inttoptr i64 %self71 to ptr, !dbg !497
  %call72 = call ptr @Parser.parse_expr(ptr %a.ptr), !dbg !497
  %r.i64 = ptrtoint ptr %call72 to i64, !dbg !497
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 3, !dbg !497
  store i64 %r.i64, ptr %field73, align 8, !dbg !497
  %struct.i6474 = ptrtoint ptr %struct65 to i64, !dbg !497
  %enum.ptr = call ptr @Expr.Closure(i64 %struct.i6474), !dbg !497
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !497
  ret i64 %enum.i64, !dbg !497

and.rhs:                                          ; preds = %while.cond
  %self6 = load i64, ptr %self, align 8, !dbg !495
  %call7 = call i64 @Parser.at_end(i64 %self6), !dbg !495
  %not.cmp8 = icmp eq i64 %call7, 0, !dbg !495
  %not9 = zext i1 %not.cmp8 to i64, !dbg !495
  %and.r = trunc i64 %not9 to i1, !dbg !495
  br label %and.merge, !dbg !495

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not9, %and.rhs ], !dbg !495
  %cond = trunc i64 %and to i1, !dbg !495
  br i1 %cond, label %while.body, label %while.end, !dbg !495

then:                                             ; preds = %while.body
  %self12 = load i64, ptr %self, align 8, !dbg !495
  %self13 = load i64, ptr %self, align 8, !dbg !495
  %call14 = call i64 @Parser.cur_pos(i64 %self13), !dbg !495
  %call15 = call i64 @Parser.error(i64 %self12, i64 %call14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !495
  br label %while.end, !dbg !498

else:                                             ; preds = %while.body
  br label %merge, !dbg !498

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !498
  %params16 = load i64, ptr %params, align 8, !dbg !498
  %call17 = call i64 @List.len(i64 %params16), !dbg !498
  %gt = icmp sgt i64 %call17, 0, !dbg !498
  %gt.i64 = zext i1 %gt to i64, !dbg !498
  %cond18 = trunc i64 %gt.i64 to i1, !dbg !498
  br i1 %cond18, label %then19, label %else20, !dbg !498

post.break:                                       ; No predecessors!
  br label %merge, !dbg !498

then19:                                           ; preds = %merge
  %self22 = load i64, ptr %self, align 8, !dbg !498
  %etag23 = call i64 @TokenKind.Comma(), !dbg !498
  %call24 = call i64 @Parser.expect(i64 %self22, i64 %etag23), !dbg !498
  %self25 = load i64, ptr %self, align 8, !dbg !498
  %call26 = call i64 @Parser.skip_newlines(i64 %self25), !dbg !498
  %self27 = load i64, ptr %self, align 8, !dbg !498
  %etag28 = call i64 @TokenKind.Pipe(), !dbg !498
  %call29 = call i64 @Parser.check(i64 %self27, i64 %etag28), !dbg !498
  %cond30 = trunc i64 %call29 to i1, !dbg !498
  br i1 %cond30, label %then31, label %else32, !dbg !498

else20:                                           ; preds = %merge
  br label %merge21, !dbg !499

merge21:                                          ; preds = %else20, %merge33
  %ifval36 = phi i64 [ %ifval35, %merge33 ], [ 0, %else20 ], !dbg !499
  %self37 = load i64, ptr %self, align 8, !dbg !500
  %call38 = call i64 @Parser.cur_pos(i64 %self37), !dbg !500
  %p_pos = alloca i64, align 8, !dbg !500
  store i64 %call38, ptr %p_pos, align 8, !dbg !500
    #dbg_declare(ptr %p_pos, !486, !DIExpression(), !501)
  %self39 = load i64, ptr %self, align 8, !dbg !502
  %etag40 = call i64 @TokenKind.Ident(), !dbg !502
  %call41 = call i64 @Parser.expect_lexeme(i64 %self39, i64 %etag40), !dbg !502
  %p_name = alloca i64, align 8, !dbg !502
  store i64 %call41, ptr %p_name, align 8, !dbg !502
    #dbg_declare(ptr %p_name, !487, !DIExpression(), !503)
  %p_type = alloca i64, align 8, !dbg !504
  %etag42 = call i64 @Option.None(), !dbg !504
  store i64 %etag42, ptr %p_type, align 8, !dbg !504
    #dbg_declare(ptr %p_type, !488, !DIExpression(), !505)
  %self43 = load i64, ptr %self, align 8, !dbg !504
  %etag44 = call i64 @TokenKind.Colon(), !dbg !504
  %call45 = call i64 @Parser.check(i64 %self43, i64 %etag44), !dbg !504
  %cond46 = trunc i64 %call45 to i1, !dbg !504
  br i1 %cond46, label %then47, label %else48, !dbg !504

then31:                                           ; preds = %then19
  br label %while.end, !dbg !499

else32:                                           ; preds = %then19
  br label %merge33, !dbg !499

merge33:                                          ; preds = %else32, %post.break34
  %ifval35 = phi i64 [ 0, %post.break34 ], [ 0, %else32 ], !dbg !499
  br label %merge21, !dbg !499

post.break34:                                     ; No predecessors!
  br label %merge33, !dbg !499

then47:                                           ; preds = %merge21
  %self50 = load i64, ptr %self, align 8, !dbg !504
  %call51 = call i64 @Parser.advance(i64 %self50), !dbg !504
  %tag = call i64 @Option.Some(), !dbg !506
  %self52 = load i64, ptr %self, align 8, !dbg !506
  %call53 = call i64 @Parser.parse_type(i64 %self52), !dbg !506
  %shl = shl i64 %call53, 8, !dbg !506
  %enum = or i64 %shl, %tag, !dbg !506
  store i64 %enum, ptr %p_type, align 8, !dbg !506
  br label %merge49, !dbg !506

else48:                                           ; preds = %merge21
  br label %merge49, !dbg !506

merge49:                                          ; preds = %else48, %then47
  %ifval54 = phi i64 [ %enum, %then47 ], [ 0, %else48 ], !dbg !506
  %params55 = load i64, ptr %params, align 8, !dbg !506
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !506
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !506
  store i64 %call41, ptr %field, align 8, !dbg !506
  %field56 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !506
  store i64 %call38, ptr %field56, align 8, !dbg !506
  %p_type57 = load i64, ptr %p_type, align 8, !dbg !506
  %field58 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !506
  store i64 %p_type57, ptr %field58, align 8, !dbg !506
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !506
  %call59 = call i64 @List.push(i64 %params55, i64 %struct.i64), !dbg !506
  %self60 = load i64, ptr %self, align 8, !dbg !506
  %call61 = call i64 @Parser.skip_newlines(i64 %self60), !dbg !506
  %cur = load i64, ptr %steps, align 8, !dbg !496
  %addaug = add i64 %cur, 1, !dbg !496
  store i64 %addaug, ptr %steps, align 8, !dbg !496
  br label %while.cond, !dbg !496
}

declare i64 @TokenKind.DotDotDot()

declare i64 @Expr.Spread(i64)

declare ptr @__vela_string_concat(ptr, ptr)

define i1 @Parser.is_type_like_name(ptr %0, ptr %1) !dbg !345 {
entry:
  %self = alloca ptr, align 8, !dbg !277
  store ptr %0, ptr %self, align 8, !dbg !277
  %name = alloca ptr, align 8, !dbg !277
  store ptr %1, ptr %name, align 8, !dbg !277
  %name1 = load ptr, ptr %name, align 8, !dbg !277
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !277
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !277
  %call = call i64 @strlen(ptr %a.ptr), !dbg !277
  %eq = icmp eq i64 %call, 0, !dbg !277
  %eq.i64 = zext i1 %eq to i64, !dbg !277
  %cond = trunc i64 %eq.i64 to i1, !dbg !277
  br i1 %cond, label %then, label %else, !dbg !277

then:                                             ; preds = %entry
  ret i1 false, !dbg !507

else:                                             ; preds = %entry
  br label %merge, !dbg !507

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !508
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !508
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !508
  %call5 = call i64 @byte_at(ptr %a.ptr4, i64 0), !dbg !508
  %c0 = alloca i64, align 8, !dbg !508
  store i64 %call5, ptr %c0, align 8, !dbg !508
    #dbg_declare(ptr %c0, !347, !DIExpression(), !509)
  %ge = icmp sge i64 %call5, 65, !dbg !508
  %ge.i64 = zext i1 %ge to i64, !dbg !508
  %and.l = trunc i64 %ge.i64 to i1, !dbg !508
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !508

and.rhs:                                          ; preds = %merge
  %le = icmp sle i64 %call5, 90, !dbg !508
  %le.i64 = zext i1 %le to i64, !dbg !508
  %and.r = trunc i64 %le.i64 to i1, !dbg !508
  br label %and.merge, !dbg !508

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %le.i64, %and.rhs ], !dbg !508
  %cond6 = trunc i64 %and to i1, !dbg !508
  br i1 %cond6, label %then7, label %else8, !dbg !508

then7:                                            ; preds = %and.merge
  ret i1 true, !dbg !510

else8:                                            ; preds = %and.merge
  br label %merge9, !dbg !510

merge9:                                           ; preds = %else8
  %name10 = load ptr, ptr %name, align 8, !dbg !510
  %v.i6411 = ptrtoint ptr %name10 to i64, !dbg !510
  %a.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !510
  %call13 = call i64 @strlen(ptr %a.ptr12), !dbg !510
  %ne = icmp ne i64 %call13, 6, !dbg !510
  %ne.i64 = zext i1 %ne to i64, !dbg !510
  %cond14 = trunc i64 %ne.i64 to i1, !dbg !510
  br i1 %cond14, label %then15, label %else16, !dbg !510

then15:                                           ; preds = %merge9
  ret i1 false, !dbg !511

else16:                                           ; preds = %merge9
  br label %merge17, !dbg !511

merge17:                                          ; preds = %else16
  %name18 = load ptr, ptr %name, align 8, !dbg !344
  %v.i6419 = ptrtoint ptr %name18 to i64, !dbg !344
  %a.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !344
  %call21 = call i64 @byte_at(ptr %a.ptr20, i64 0), !dbg !344
  %eq22 = icmp eq i64 %call21, 115, !dbg !344
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !344
  %and.l24 = trunc i64 %eq.i6423 to i1, !dbg !344
  br i1 %and.l24, label %and.rhs25, label %and.merge26, !dbg !344

and.rhs25:                                        ; preds = %merge17
  %name27 = load ptr, ptr %name, align 8, !dbg !344
  %v.i6428 = ptrtoint ptr %name27 to i64, !dbg !344
  %a.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !344
  %call30 = call i64 @byte_at(ptr %a.ptr29, i64 1), !dbg !344
  %eq31 = icmp eq i64 %call30, 116, !dbg !344
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !344
  %and.r33 = trunc i64 %eq.i6432 to i1, !dbg !344
  br label %and.merge26, !dbg !344

and.merge26:                                      ; preds = %and.rhs25, %merge17
  %and34 = phi i64 [ 0, %merge17 ], [ %eq.i6432, %and.rhs25 ], !dbg !344
  %and.l35 = trunc i64 %and34 to i1, !dbg !344
  br i1 %and.l35, label %and.rhs36, label %and.merge37, !dbg !344

and.rhs36:                                        ; preds = %and.merge26
  %name38 = load ptr, ptr %name, align 8, !dbg !344
  %v.i6439 = ptrtoint ptr %name38 to i64, !dbg !344
  %a.ptr40 = inttoptr i64 %v.i6439 to ptr, !dbg !344
  %call41 = call i64 @byte_at(ptr %a.ptr40, i64 2), !dbg !344
  %eq42 = icmp eq i64 %call41, 114, !dbg !344
  %eq.i6443 = zext i1 %eq42 to i64, !dbg !344
  %and.r44 = trunc i64 %eq.i6443 to i1, !dbg !344
  br label %and.merge37, !dbg !344

and.merge37:                                      ; preds = %and.rhs36, %and.merge26
  %and45 = phi i64 [ 0, %and.merge26 ], [ %eq.i6443, %and.rhs36 ], !dbg !344
  %and.l46 = trunc i64 %and45 to i1, !dbg !344
  br i1 %and.l46, label %and.rhs47, label %and.merge48, !dbg !344

and.rhs47:                                        ; preds = %and.merge37
  %name49 = load ptr, ptr %name, align 8, !dbg !344
  %v.i6450 = ptrtoint ptr %name49 to i64, !dbg !344
  %a.ptr51 = inttoptr i64 %v.i6450 to ptr, !dbg !344
  %call52 = call i64 @byte_at(ptr %a.ptr51, i64 3), !dbg !344
  %eq53 = icmp eq i64 %call52, 105, !dbg !344
  %eq.i6454 = zext i1 %eq53 to i64, !dbg !344
  %and.r55 = trunc i64 %eq.i6454 to i1, !dbg !344
  br label %and.merge48, !dbg !344

and.merge48:                                      ; preds = %and.rhs47, %and.merge37
  %and56 = phi i64 [ 0, %and.merge37 ], [ %eq.i6454, %and.rhs47 ], !dbg !344
  %and.l57 = trunc i64 %and56 to i1, !dbg !344
  br i1 %and.l57, label %and.rhs58, label %and.merge59, !dbg !344

and.rhs58:                                        ; preds = %and.merge48
  %name60 = load ptr, ptr %name, align 8, !dbg !344
  %v.i6461 = ptrtoint ptr %name60 to i64, !dbg !344
  %a.ptr62 = inttoptr i64 %v.i6461 to ptr, !dbg !344
  %call63 = call i64 @byte_at(ptr %a.ptr62, i64 4), !dbg !344
  %eq64 = icmp eq i64 %call63, 110, !dbg !344
  %eq.i6465 = zext i1 %eq64 to i64, !dbg !344
  %and.r66 = trunc i64 %eq.i6465 to i1, !dbg !344
  br label %and.merge59, !dbg !344

and.merge59:                                      ; preds = %and.rhs58, %and.merge48
  %and67 = phi i64 [ 0, %and.merge48 ], [ %eq.i6465, %and.rhs58 ], !dbg !344
  %and.l68 = trunc i64 %and67 to i1, !dbg !344
  br i1 %and.l68, label %and.rhs69, label %and.merge70, !dbg !344

and.rhs69:                                        ; preds = %and.merge59
  %name71 = load ptr, ptr %name, align 8, !dbg !344
  %v.i6472 = ptrtoint ptr %name71 to i64, !dbg !344
  %a.ptr73 = inttoptr i64 %v.i6472 to ptr, !dbg !344
  %call74 = call i64 @byte_at(ptr %a.ptr73, i64 5), !dbg !344
  %eq75 = icmp eq i64 %call74, 103, !dbg !344
  %eq.i6476 = zext i1 %eq75 to i64, !dbg !344
  %and.r77 = trunc i64 %eq.i6476 to i1, !dbg !344
  br label %and.merge70, !dbg !344

and.merge70:                                      ; preds = %and.rhs69, %and.merge59
  %and78 = phi i64 [ 0, %and.merge59 ], [ %eq.i6476, %and.rhs69 ], !dbg !344
  %r.i1 = trunc i64 %and78 to i1, !dbg !344
  ret i1 %r.i1, !dbg !344
}

declare i64 @Parser.__field_get_tokens(i64)

declare i64 @Parser.__field_get_pos(i64)

define i64 @Parser.token_kind_at(ptr %0, i64 %1) !dbg !380 {
entry:
  %self = alloca ptr, align 8, !dbg !335
  store ptr %0, ptr %self, align 8, !dbg !335
  %i = alloca i64, align 8, !dbg !335
  store i64 %1, ptr %i, align 8, !dbg !335
  %i1 = load i64, ptr %i, align 8, !dbg !335
  %self2 = load i64, ptr %self, align 8, !dbg !335
  %xm.ptr = inttoptr i64 %self2 to ptr, !dbg !335
  %fget = call i64 @Parser.__field_get_tokens(ptr %xm.ptr), !dbg !335
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !335
  %call = call i64 @__token_list_len(ptr %a.ptr), !dbg !335
  %ge = icmp sge i64 %i1, %call, !dbg !335
  %ge.i64 = zext i1 %ge to i64, !dbg !335
  %cond = trunc i64 %ge.i64 to i1, !dbg !335
  br i1 %cond, label %then, label %else, !dbg !335

then:                                             ; preds = %entry
  %etag = call i64 @TokenKind.EOF(), !dbg !512
  ret i64 %etag, !dbg !512

else:                                             ; preds = %entry
  br label %merge, !dbg !512

merge:                                            ; preds = %else
  %self3 = load i64, ptr %self, align 8, !dbg !379
  %xm.ptr4 = inttoptr i64 %self3 to ptr, !dbg !379
  %fget5 = call i64 @Parser.__field_get_tokens(ptr %xm.ptr4), !dbg !379
  %i6 = load i64, ptr %i, align 8, !dbg !379
  %a.ptr7 = inttoptr i64 %fget5 to ptr, !dbg !379
  %call8 = call i64 @__list_token_kind_at(ptr %a.ptr7, i64 %i6), !dbg !379
  ret i64 %call8, !dbg !379
}

declare i64 @TokenKind.Colon()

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

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/parser/expr.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Parser.parse_expr", linkageName: "Parser.parse_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 21, column: 9, scope: !2)
!6 = distinct !DISubprogram(name: "Parser.parse_or_expr", linkageName: "Parser.parse_or_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8, !10, !11}
!8 = !DILocalVariable(name: "left", scope: !6, file: !1, line: 30, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocalVariable(name: "op_pos", scope: !6, file: !1, line: 32, type: !9)
!11 = !DILocalVariable(name: "right", scope: !6, file: !1, line: 33, type: !9)
!12 = !DILocation(line: 26, column: 9, scope: !13)
!13 = distinct !DISubprogram(name: "Parser.parse_interpolation_expr", linkageName: "Parser.parse_interpolation_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!14 = !DILocation(line: 30, column: 9, scope: !6)
!15 = !DILocation(line: 30, scope: !6)
!16 = !DILocation(line: 31, column: 9, scope: !6)
!17 = !DILocation(line: 32, column: 13, scope: !6)
!18 = !DILocation(line: 32, scope: !6)
!19 = !DILocation(line: 33, column: 13, scope: !6)
!20 = !DILocation(line: 33, scope: !6)
!21 = !DILocation(line: 34, column: 18, scope: !6)
!22 = !DILocation(line: 36, column: 9, scope: !6)
!23 = distinct !DISubprogram(name: "Parser.parse_and_expr", linkageName: "Parser.parse_and_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !24)
!24 = !{!25, !26, !27}
!25 = !DILocalVariable(name: "left", scope: !23, file: !1, line: 40, type: !9)
!26 = !DILocalVariable(name: "op_pos", scope: !23, file: !1, line: 42, type: !9)
!27 = !DILocalVariable(name: "right", scope: !23, file: !1, line: 43, type: !9)
!28 = !DILocation(line: 40, column: 9, scope: !23)
!29 = !DILocation(line: 40, scope: !23)
!30 = !DILocation(line: 41, column: 9, scope: !23)
!31 = !DILocation(line: 42, column: 13, scope: !23)
!32 = !DILocation(line: 42, scope: !23)
!33 = !DILocation(line: 43, column: 13, scope: !23)
!34 = !DILocation(line: 43, scope: !23)
!35 = !DILocation(line: 44, column: 18, scope: !23)
!36 = !DILocation(line: 46, column: 9, scope: !23)
!37 = distinct !DISubprogram(name: "Parser.parse_comparison", linkageName: "Parser.parse_comparison", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !38)
!38 = !{!39, !40, !41, !42}
!39 = !DILocalVariable(name: "left", scope: !37, file: !1, line: 50, type: !9)
!40 = !DILocalVariable(name: "op", scope: !37, file: !1, line: 52, type: !9)
!41 = !DILocalVariable(name: "op_pos", scope: !37, file: !1, line: 53, type: !9)
!42 = !DILocalVariable(name: "right", scope: !37, file: !1, line: 54, type: !9)
!43 = !DILocation(line: 50, column: 9, scope: !37)
!44 = !DILocation(line: 50, scope: !37)
!45 = !DILocation(line: 52, column: 13, scope: !37)
!46 = !DILocation(line: 52, scope: !37)
!47 = !DILocation(line: 53, column: 13, scope: !37)
!48 = !DILocation(line: 53, scope: !37)
!49 = !DILocation(line: 54, column: 13, scope: !37)
!50 = !DILocation(line: 54, scope: !37)
!51 = !DILocation(line: 55, column: 13, scope: !37)
!52 = !DILocation(line: 57, column: 9, scope: !37)
!53 = distinct !DISubprogram(name: "Parser.parse_bit_or", linkageName: "Parser.parse_bit_or", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !54)
!54 = !{!55, !56, !57}
!55 = !DILocalVariable(name: "left", scope: !53, file: !1, line: 61, type: !9)
!56 = !DILocalVariable(name: "op_pos", scope: !53, file: !1, line: 63, type: !9)
!57 = !DILocalVariable(name: "right", scope: !53, file: !1, line: 64, type: !9)
!58 = !DILocation(line: 61, column: 9, scope: !53)
!59 = !DILocation(line: 61, scope: !53)
!60 = !DILocation(line: 62, column: 9, scope: !53)
!61 = !DILocation(line: 63, column: 13, scope: !53)
!62 = !DILocation(line: 63, scope: !53)
!63 = !DILocation(line: 64, column: 13, scope: !53)
!64 = !DILocation(line: 64, scope: !53)
!65 = !DILocation(line: 65, column: 18, scope: !53)
!66 = !DILocation(line: 67, column: 9, scope: !53)
!67 = distinct !DISubprogram(name: "Parser.parse_bit_xor", linkageName: "Parser.parse_bit_xor", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !68)
!68 = !{!69, !70, !71}
!69 = !DILocalVariable(name: "left", scope: !67, file: !1, line: 71, type: !9)
!70 = !DILocalVariable(name: "op_pos", scope: !67, file: !1, line: 73, type: !9)
!71 = !DILocalVariable(name: "right", scope: !67, file: !1, line: 74, type: !9)
!72 = !DILocation(line: 71, column: 9, scope: !67)
!73 = !DILocation(line: 71, scope: !67)
!74 = !DILocation(line: 72, column: 9, scope: !67)
!75 = !DILocation(line: 73, column: 13, scope: !67)
!76 = !DILocation(line: 73, scope: !67)
!77 = !DILocation(line: 74, column: 13, scope: !67)
!78 = !DILocation(line: 74, scope: !67)
!79 = !DILocation(line: 75, column: 18, scope: !67)
!80 = !DILocation(line: 77, column: 9, scope: !67)
!81 = distinct !DISubprogram(name: "Parser.parse_bit_and", linkageName: "Parser.parse_bit_and", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !82)
!82 = !{!83, !84, !85}
!83 = !DILocalVariable(name: "left", scope: !81, file: !1, line: 81, type: !9)
!84 = !DILocalVariable(name: "op_pos", scope: !81, file: !1, line: 83, type: !9)
!85 = !DILocalVariable(name: "right", scope: !81, file: !1, line: 84, type: !9)
!86 = !DILocation(line: 81, column: 9, scope: !81)
!87 = !DILocation(line: 81, scope: !81)
!88 = !DILocation(line: 82, column: 9, scope: !81)
!89 = !DILocation(line: 83, column: 13, scope: !81)
!90 = !DILocation(line: 83, scope: !81)
!91 = !DILocation(line: 84, column: 13, scope: !81)
!92 = !DILocation(line: 84, scope: !81)
!93 = !DILocation(line: 85, column: 18, scope: !81)
!94 = !DILocation(line: 87, column: 9, scope: !81)
!95 = distinct !DISubprogram(name: "Parser.parse_shift", linkageName: "Parser.parse_shift", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !96)
!96 = !{!97, !98, !99, !100}
!97 = !DILocalVariable(name: "left", scope: !95, file: !1, line: 91, type: !9)
!98 = !DILocalVariable(name: "op", scope: !95, file: !1, line: 93, type: !9)
!99 = !DILocalVariable(name: "op_pos", scope: !95, file: !1, line: 94, type: !9)
!100 = !DILocalVariable(name: "right", scope: !95, file: !1, line: 95, type: !9)
!101 = !DILocation(line: 91, column: 9, scope: !95)
!102 = !DILocation(line: 91, scope: !95)
!103 = !DILocation(line: 92, column: 9, scope: !95)
!104 = !DILocation(line: 93, column: 13, scope: !95)
!105 = !DILocation(line: 93, scope: !95)
!106 = !DILocation(line: 94, column: 13, scope: !95)
!107 = !DILocation(line: 94, scope: !95)
!108 = !DILocation(line: 95, column: 13, scope: !95)
!109 = !DILocation(line: 95, scope: !95)
!110 = !DILocation(line: 96, column: 18, scope: !95)
!111 = !DILocation(line: 98, column: 9, scope: !95)
!112 = distinct !DISubprogram(name: "Parser.parse_range_expr", linkageName: "Parser.parse_range_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !113)
!113 = !{!114, !115, !116, !117}
!114 = !DILocalVariable(name: "left", scope: !112, file: !1, line: 102, type: !9)
!115 = !DILocalVariable(name: "inclusive", scope: !112, file: !1, line: 104, type: !9)
!116 = !DILocalVariable(name: "pos", scope: !112, file: !1, line: 105, type: !9)
!117 = !DILocalVariable(name: "right", scope: !112, file: !1, line: 106, type: !9)
!118 = !DILocation(line: 102, column: 9, scope: !112)
!119 = !DILocation(line: 102, scope: !112)
!120 = !DILocation(line: 104, column: 13, scope: !112)
!121 = !DILocation(line: 104, scope: !112)
!122 = !DILocation(line: 105, column: 13, scope: !112)
!123 = !DILocation(line: 105, scope: !112)
!124 = !DILocation(line: 106, column: 13, scope: !112)
!125 = !DILocation(line: 106, scope: !112)
!126 = !DILocation(line: 107, column: 13, scope: !112)
!127 = !DILocation(line: 109, column: 9, scope: !112)
!128 = distinct !DISubprogram(name: "Parser.parse_add_sub", linkageName: "Parser.parse_add_sub", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !129)
!129 = !{!130, !131, !132, !133}
!130 = !DILocalVariable(name: "left", scope: !128, file: !1, line: 113, type: !9)
!131 = !DILocalVariable(name: "op", scope: !128, file: !1, line: 115, type: !9)
!132 = !DILocalVariable(name: "op_pos", scope: !128, file: !1, line: 116, type: !9)
!133 = !DILocalVariable(name: "right", scope: !128, file: !1, line: 117, type: !9)
!134 = !DILocation(line: 113, column: 9, scope: !128)
!135 = !DILocation(line: 113, scope: !128)
!136 = !DILocation(line: 114, column: 9, scope: !128)
!137 = !DILocation(line: 115, column: 13, scope: !128)
!138 = !DILocation(line: 115, scope: !128)
!139 = !DILocation(line: 116, column: 13, scope: !128)
!140 = !DILocation(line: 116, scope: !128)
!141 = !DILocation(line: 117, column: 13, scope: !128)
!142 = !DILocation(line: 117, scope: !128)
!143 = !DILocation(line: 118, column: 18, scope: !128)
!144 = !DILocation(line: 120, column: 9, scope: !128)
!145 = distinct !DISubprogram(name: "Parser.parse_mul_div", linkageName: "Parser.parse_mul_div", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !146)
!146 = !{!147, !148, !149, !150}
!147 = !DILocalVariable(name: "left", scope: !145, file: !1, line: 124, type: !9)
!148 = !DILocalVariable(name: "op", scope: !145, file: !1, line: 126, type: !9)
!149 = !DILocalVariable(name: "op_pos", scope: !145, file: !1, line: 127, type: !9)
!150 = !DILocalVariable(name: "right", scope: !145, file: !1, line: 128, type: !9)
!151 = !DILocation(line: 124, column: 9, scope: !145)
!152 = !DILocation(line: 124, scope: !145)
!153 = !DILocation(line: 125, column: 9, scope: !145)
!154 = !DILocation(line: 126, column: 13, scope: !145)
!155 = !DILocation(line: 126, scope: !145)
!156 = !DILocation(line: 127, column: 13, scope: !145)
!157 = !DILocation(line: 127, scope: !145)
!158 = !DILocation(line: 128, column: 13, scope: !145)
!159 = !DILocation(line: 128, scope: !145)
!160 = !DILocation(line: 129, column: 18, scope: !145)
!161 = !DILocation(line: 131, column: 9, scope: !145)
!162 = distinct !DISubprogram(name: "Parser.parse_unary", linkageName: "Parser.parse_unary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !163)
!163 = !{!164, !165, !166, !167, !168, !169}
!164 = !DILocalVariable(name: "op_pos", scope: !162, file: !1, line: 136, type: !9)
!165 = !DILocalVariable(name: "op_pos", scope: !162, file: !1, line: 140, type: !9)
!166 = !DILocalVariable(name: "op_pos", scope: !162, file: !1, line: 144, type: !9)
!167 = !DILocalVariable(name: "op_pos", scope: !162, file: !1, line: 148, type: !9)
!168 = !DILocalVariable(name: "is_mut", scope: !162, file: !1, line: 149, type: !9)
!169 = !DILocalVariable(name: "op_pos", scope: !162, file: !1, line: 157, type: !9)
!170 = !DILocation(line: 136, column: 13, scope: !162)
!171 = !DILocation(line: 136, scope: !162)
!172 = !DILocation(line: 137, column: 13, scope: !162)
!173 = !DILocation(line: 140, column: 13, scope: !162)
!174 = !DILocation(line: 140, scope: !162)
!175 = !DILocation(line: 141, column: 13, scope: !162)
!176 = !DILocation(line: 144, column: 13, scope: !162)
!177 = !DILocation(line: 144, scope: !162)
!178 = !DILocation(line: 145, column: 13, scope: !162)
!179 = !DILocation(line: 148, column: 13, scope: !162)
!180 = !DILocation(line: 148, scope: !162)
!181 = !DILocation(line: 149, column: 13, scope: !162)
!182 = !DILocation(line: 149, scope: !162)
!183 = !DILocation(line: 154, column: 13, scope: !162)
!184 = !DILocation(line: 152, column: 24, scope: !162)
!185 = !DILocation(line: 157, column: 13, scope: !162)
!186 = !DILocation(line: 157, scope: !162)
!187 = !DILocation(line: 158, column: 13, scope: !162)
!188 = !DILocation(line: 160, column: 9, scope: !162)
!189 = distinct !DISubprogram(name: "Parser.parse_postfix", linkageName: "Parser.parse_postfix", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !190)
!190 = !{!191, !192, !193, !194, !195, !196, !197, !198, !199, !200, !201, !202, !203}
!191 = !DILocalVariable(name: "expr", scope: !189, file: !1, line: 164, type: !9)
!192 = !DILocalVariable(name: "steps", scope: !189, file: !1, line: 165, type: !9)
!193 = !DILocalVariable(name: "dot", scope: !189, file: !1, line: 172, type: !9)
!194 = !DILocalVariable(name: "field", scope: !189, file: !1, line: 173, type: !9)
!195 = !DILocalVariable(name: "lp", scope: !189, file: !1, line: 176, type: !9)
!196 = !DILocalVariable(name: "args", scope: !189, file: !1, line: 177, type: !9)
!197 = !DILocalVariable(name: "arg_steps", scope: !189, file: !1, line: 179, type: !9)
!198 = !DILocalVariable(name: "rp", scope: !189, file: !1, line: 196, type: !9)
!199 = !DILocalVariable(name: "lb", scope: !189, file: !1, line: 199, type: !9)
!200 = !DILocalVariable(name: "index", scope: !189, file: !1, line: 200, type: !9)
!201 = !DILocalVariable(name: "rb", scope: !189, file: !1, line: 201, type: !9)
!202 = !DILocalVariable(name: "q_pos", scope: !189, file: !1, line: 204, type: !9)
!203 = !DILocalVariable(name: "blk", scope: !189, file: !1, line: 208, type: !9)
!204 = !DILocation(line: 164, column: 9, scope: !189)
!205 = !DILocation(line: 164, scope: !189)
!206 = !DILocation(line: 165, column: 9, scope: !189)
!207 = !DILocation(line: 165, scope: !189)
!208 = !DILocation(line: 166, column: 9, scope: !189)
!209 = !DILocation(line: 219, column: 9, scope: !189)
!210 = !DILocation(line: 169, column: 17, scope: !189)
!211 = !DILocation(line: 172, column: 17, scope: !189)
!212 = !DILocation(line: 172, scope: !189)
!213 = !DILocation(line: 173, column: 17, scope: !189)
!214 = !DILocation(line: 173, scope: !189)
!215 = !DILocation(line: 174, column: 22, scope: !189)
!216 = !DILocation(line: 215, column: 17, scope: !189)
!217 = !DILocation(line: 217, column: 19, scope: !189)
!218 = !DILocation(line: 176, column: 17, scope: !189)
!219 = !DILocation(line: 176, scope: !189)
!220 = !DILocation(line: 177, column: 17, scope: !189)
!221 = !DILocation(line: 177, scope: !189)
!222 = !DILocation(line: 179, column: 17, scope: !189)
!223 = !DILocation(line: 179, scope: !189)
!224 = !DILocation(line: 180, column: 17, scope: !189)
!225 = !DILocation(line: 197, column: 22, scope: !189)
!226 = !DILocation(line: 196, column: 17, scope: !189)
!227 = !DILocation(line: 196, scope: !189)
!228 = !DILocation(line: 183, column: 25, scope: !189)
!229 = !DILocation(line: 189, column: 29, scope: !189)
!230 = !DILocation(line: 194, column: 31, scope: !189)
!231 = !DILocation(line: 199, column: 17, scope: !189)
!232 = !DILocation(line: 199, scope: !189)
!233 = !DILocation(line: 200, column: 17, scope: !189)
!234 = !DILocation(line: 200, scope: !189)
!235 = !DILocation(line: 201, column: 17, scope: !189)
!236 = !DILocation(line: 201, scope: !189)
!237 = !DILocation(line: 202, column: 22, scope: !189)
!238 = !DILocation(line: 204, column: 17, scope: !189)
!239 = !DILocation(line: 204, scope: !189)
!240 = !DILocation(line: 206, column: 26, scope: !189)
!241 = !DILocation(line: 212, column: 26, scope: !189)
!242 = !DILocation(line: 208, column: 21, scope: !189)
!243 = !DILocation(line: 208, scope: !189)
!244 = !DILocation(line: 209, column: 26, scope: !189)
!245 = distinct !DISubprogram(name: "Parser.parse_primary", linkageName: "Parser.parse_primary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !246)
!246 = !{!247, !248, !249, !250}
!247 = !DILocalVariable(name: "pos", scope: !245, file: !1, line: 223, type: !9)
!248 = !DILocalVariable(name: "name", scope: !245, file: !1, line: 259, type: !9)
!249 = !DILocalVariable(name: "inner", scope: !245, file: !1, line: 269, type: !9)
!250 = !DILocalVariable(name: "spread_pos", scope: !245, file: !1, line: 287, type: !9)
!251 = !DILocation(line: 223, column: 9, scope: !245)
!252 = !DILocation(line: 223, scope: !245)
!253 = !DILocation(line: 225, column: 13, scope: !245)
!254 = !DILocation(line: 228, column: 13, scope: !245)
!255 = !DILocation(line: 231, column: 13, scope: !245)
!256 = !DILocation(line: 234, column: 13, scope: !245)
!257 = !DILocation(line: 237, column: 13, scope: !245)
!258 = !DILocation(line: 240, column: 13, scope: !245)
!259 = !DILocation(line: 244, column: 13, scope: !245)
!260 = !DILocation(line: 248, column: 13, scope: !245)
!261 = !DILocation(line: 252, column: 13, scope: !245)
!262 = !DILocation(line: 256, column: 13, scope: !245)
!263 = !DILocation(line: 259, column: 13, scope: !245)
!264 = !DILocation(line: 259, scope: !245)
!265 = !DILocation(line: 264, column: 13, scope: !245)
!266 = !DILocation(line: 262, column: 17, scope: !245)
!267 = !DILocation(line: 269, column: 13, scope: !245)
!268 = !DILocation(line: 269, scope: !245)
!269 = !DILocation(line: 272, column: 13, scope: !245)
!270 = !DILocation(line: 275, column: 13, scope: !245)
!271 = !DILocation(line: 278, column: 13, scope: !245)
!272 = !DILocation(line: 281, column: 13, scope: !245)
!273 = !DILocation(line: 284, column: 13, scope: !245)
!274 = !DILocation(line: 287, column: 13, scope: !245)
!275 = !DILocation(line: 287, scope: !245)
!276 = !DILocation(line: 288, column: 13, scope: !245)
!277 = !DILocation(line: 294, column: 9, scope: !245)
!278 = distinct !DISubprogram(name: "Parser.maybe_consume_expr_type_args", linkageName: "Parser.maybe_consume_expr_type_args", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !279)
!279 = !{!280, !281, !282, !283, !284, !285, !286, !287}
!280 = !DILocalVariable(name: "toks_len", scope: !278, file: !1, line: 351, type: !9)
!281 = !DILocalVariable(name: "probe", scope: !278, file: !1, line: 352, type: !9)
!282 = !DILocalVariable(name: "depth", scope: !278, file: !1, line: 353, type: !9)
!283 = !DILocalVariable(name: "should_consume", scope: !278, file: !1, line: 354, type: !9)
!284 = !DILocalVariable(name: "steps", scope: !278, file: !1, line: 355, type: !9)
!285 = !DILocalVariable(name: "k", scope: !278, file: !1, line: 360, type: !9)
!286 = !DILocalVariable(name: "next", scope: !278, file: !1, line: 371, type: !9)
!287 = !DILocalVariable(name: "next", scope: !278, file: !1, line: 388, type: !9)
!288 = !DILocation(line: 344, column: 9, scope: !289)
!289 = distinct !DISubprogram(name: "Parser.looks_like_struct_literal_body", linkageName: "Parser.looks_like_struct_literal_body", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !290)
!290 = !{!291, !292, !293, !294, !295}
!291 = !DILocalVariable(name: "toks_len", scope: !289, file: !1, line: 313, type: !9)
!292 = !DILocalVariable(name: "i", scope: !289, file: !1, line: 314, type: !9)
!293 = !DILocalVariable(name: "steps", scope: !289, file: !1, line: 315, type: !9)
!294 = !DILocalVariable(name: "k0", scope: !289, file: !1, line: 326, type: !9)
!295 = !DILocalVariable(name: "j", scope: !289, file: !1, line: 331, type: !9)
!296 = !DILocation(line: 349, column: 13, scope: !278)
!297 = !DILocation(line: 351, column: 9, scope: !278)
!298 = !DILocation(line: 351, scope: !278)
!299 = !DILocation(line: 352, column: 9, scope: !278)
!300 = !DILocation(line: 352, scope: !278)
!301 = !DILocation(line: 353, column: 9, scope: !278)
!302 = !DILocation(line: 353, scope: !278)
!303 = !DILocation(line: 354, column: 9, scope: !278)
!304 = !DILocation(line: 354, scope: !278)
!305 = !DILocation(line: 355, column: 9, scope: !278)
!306 = !DILocation(line: 355, scope: !278)
!307 = !DILocation(line: 356, column: 9, scope: !278)
!308 = !DILocation(line: 399, column: 19, scope: !278)
!309 = !DILocation(line: 358, column: 17, scope: !278)
!310 = !DILocation(line: 360, column: 13, scope: !278)
!311 = !DILocation(line: 360, scope: !278)
!312 = !DILocation(line: 362, column: 23, scope: !278)
!313 = !DILocation(line: 363, column: 23, scope: !278)
!314 = !DILocation(line: 397, column: 23, scope: !278)
!315 = !DILocation(line: 375, column: 21, scope: !278)
!316 = !DILocation(line: 366, column: 21, scope: !278)
!317 = !DILocation(line: 368, column: 23, scope: !278)
!318 = !DILocation(line: 369, column: 23, scope: !278)
!319 = !DILocation(line: 371, column: 21, scope: !278)
!320 = !DILocation(line: 371, scope: !278)
!321 = !DILocation(line: 373, column: 40, scope: !278)
!322 = !DILocation(line: 392, column: 21, scope: !278)
!323 = !DILocation(line: 379, column: 21, scope: !278)
!324 = !DILocation(line: 382, column: 27, scope: !278)
!325 = !DILocation(line: 384, column: 27, scope: !278)
!326 = !DILocation(line: 386, column: 23, scope: !278)
!327 = !DILocation(line: 388, column: 21, scope: !278)
!328 = !DILocation(line: 388, scope: !278)
!329 = !DILocation(line: 390, column: 40, scope: !278)
!330 = !DILocation(line: 395, column: 17, scope: !278)
!331 = !DILocation(line: 402, column: 13, scope: !278)
!332 = !DILocation(line: 405, column: 15, scope: !278)
!333 = !DILocation(line: 406, column: 15, scope: !278)
!334 = !DILocation(line: 407, column: 9, scope: !278)
!335 = !DILocation(line: 435, column: 19, scope: !278)
!336 = !DILocation(line: 410, column: 17, scope: !278)
!337 = !DILocation(line: 413, column: 23, scope: !278)
!338 = !DILocation(line: 431, column: 17, scope: !278)
!339 = !DILocation(line: 422, column: 21, scope: !278)
!340 = !DILocation(line: 417, column: 21, scope: !278)
!341 = !DILocation(line: 419, column: 23, scope: !278)
!342 = !DILocation(line: 429, column: 17, scope: !278)
!343 = !DILocation(line: 426, column: 21, scope: !278)
!344 = !DILocation(line: 309, column: 9, scope: !345)
!345 = distinct !DISubprogram(name: "Parser.is_type_like_name", linkageName: "Parser.is_type_like_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !346)
!346 = !{!347}
!347 = !DILocalVariable(name: "c0", scope: !345, file: !1, line: 301, type: !9)
!348 = !DILocation(line: 313, column: 9, scope: !289)
!349 = !DILocation(line: 313, scope: !289)
!350 = !DILocation(line: 314, column: 9, scope: !289)
!351 = !DILocation(line: 314, scope: !289)
!352 = !DILocation(line: 315, column: 9, scope: !289)
!353 = !DILocation(line: 315, scope: !289)
!354 = !DILocation(line: 316, column: 9, scope: !289)
!355 = !DILocation(line: 321, column: 19, scope: !289)
!356 = !DILocation(line: 318, column: 17, scope: !289)
!357 = !DILocation(line: 320, column: 15, scope: !289)
!358 = !DILocation(line: 324, column: 13, scope: !289)
!359 = !DILocation(line: 326, column: 9, scope: !289)
!360 = !DILocation(line: 326, scope: !289)
!361 = !DILocation(line: 328, column: 13, scope: !289)
!362 = !DILocation(line: 331, column: 13, scope: !289)
!363 = !DILocation(line: 331, scope: !289)
!364 = !DILocation(line: 332, column: 19, scope: !289)
!365 = !DILocation(line: 333, column: 13, scope: !289)
!366 = !DILocation(line: 341, column: 17, scope: !289)
!367 = !DILocation(line: 338, column: 23, scope: !289)
!368 = !DILocation(line: 335, column: 21, scope: !289)
!369 = !DILocation(line: 337, column: 19, scope: !289)
!370 = distinct !DISubprogram(name: "Parser.parse_struct_literal", linkageName: "Parser.parse_struct_literal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !371)
!371 = !{!372, !373, !374, !375, !376, !377, !378}
!372 = !DILocalVariable(name: "lb", scope: !370, file: !1, line: 447, type: !9)
!373 = !DILocalVariable(name: "fields", scope: !370, file: !1, line: 449, type: !9)
!374 = !DILocalVariable(name: "spread", scope: !370, file: !1, line: 450, type: !9)
!375 = !DILocalVariable(name: "steps", scope: !370, file: !1, line: 451, type: !9)
!376 = !DILocalVariable(name: "f_pos", scope: !370, file: !1, line: 465, type: !9)
!377 = !DILocalVariable(name: "f_name", scope: !370, file: !1, line: 466, type: !9)
!378 = !DILocalVariable(name: "rb", scope: !370, file: !1, line: 477, type: !9)
!379 = !DILocation(line: 443, column: 9, scope: !380)
!380 = distinct !DISubprogram(name: "Parser.token_kind_at", linkageName: "Parser.token_kind_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!381 = !DILocation(line: 447, column: 9, scope: !370)
!382 = !DILocation(line: 447, scope: !370)
!383 = !DILocation(line: 449, column: 9, scope: !370)
!384 = !DILocation(line: 449, scope: !370)
!385 = !DILocation(line: 450, column: 9, scope: !370)
!386 = !DILocation(line: 450, scope: !370)
!387 = !DILocation(line: 451, column: 9, scope: !370)
!388 = !DILocation(line: 451, scope: !370)
!389 = !DILocation(line: 452, column: 9, scope: !370)
!390 = !DILocation(line: 477, column: 9, scope: !370)
!391 = !DILocation(line: 477, scope: !370)
!392 = !DILocation(line: 478, column: 9, scope: !370)
!393 = !DILocation(line: 455, column: 17, scope: !370)
!394 = !DILocation(line: 459, column: 17, scope: !370)
!395 = !DILocation(line: 463, column: 24, scope: !370)
!396 = !DILocation(line: 465, column: 17, scope: !370)
!397 = !DILocation(line: 465, scope: !370)
!398 = !DILocation(line: 466, column: 17, scope: !370)
!399 = !DILocation(line: 466, scope: !370)
!400 = !DILocation(line: 475, column: 19, scope: !370)
!401 = distinct !DISubprogram(name: "Parser.parse_array_literal", linkageName: "Parser.parse_array_literal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !402)
!402 = !{!403, !404, !405, !406}
!403 = !DILocalVariable(name: "lb", scope: !401, file: !1, line: 482, type: !9)
!404 = !DILocalVariable(name: "elems", scope: !401, file: !1, line: 483, type: !9)
!405 = !DILocalVariable(name: "steps", scope: !401, file: !1, line: 485, type: !9)
!406 = !DILocalVariable(name: "rb", scope: !401, file: !1, line: 502, type: !9)
!407 = !DILocation(line: 482, column: 9, scope: !401)
!408 = !DILocation(line: 482, scope: !401)
!409 = !DILocation(line: 483, column: 9, scope: !401)
!410 = !DILocation(line: 483, scope: !401)
!411 = !DILocation(line: 485, column: 9, scope: !401)
!412 = !DILocation(line: 485, scope: !401)
!413 = !DILocation(line: 486, column: 9, scope: !401)
!414 = !DILocation(line: 502, column: 9, scope: !401)
!415 = !DILocation(line: 502, scope: !401)
!416 = !DILocation(line: 503, column: 9, scope: !401)
!417 = !DILocation(line: 489, column: 17, scope: !401)
!418 = !DILocation(line: 495, column: 21, scope: !401)
!419 = !DILocation(line: 500, column: 19, scope: !401)
!420 = distinct !DISubprogram(name: "Parser.parse_if_expr", linkageName: "Parser.parse_if_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !421)
!421 = !{!422, !423, !424, !425}
!422 = !DILocalVariable(name: "if_pos", scope: !420, file: !1, line: 507, type: !9)
!423 = !DILocalVariable(name: "cond", scope: !420, file: !1, line: 508, type: !9)
!424 = !DILocalVariable(name: "then_block", scope: !420, file: !1, line: 510, type: !9)
!425 = !DILocalVariable(name: "else_branch", scope: !420, file: !1, line: 511, type: !9)
!426 = !DILocation(line: 507, column: 9, scope: !420)
!427 = !DILocation(line: 507, scope: !420)
!428 = !DILocation(line: 508, column: 9, scope: !420)
!429 = !DILocation(line: 508, scope: !420)
!430 = !DILocation(line: 510, column: 9, scope: !420)
!431 = !DILocation(line: 510, scope: !420)
!432 = !DILocation(line: 511, column: 9, scope: !420)
!433 = !DILocation(line: 511, scope: !420)
!434 = !DILocation(line: 519, column: 29, scope: !420)
!435 = !DILocation(line: 522, column: 9, scope: !420)
!436 = !DILocation(line: 517, column: 29, scope: !420)
!437 = distinct !DISubprogram(name: "Parser.parse_match_expr", linkageName: "Parser.parse_match_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !438)
!438 = !{!439, !440, !441, !442, !443, !444, !445, !446, !447, !448}
!439 = !DILocalVariable(name: "match_pos", scope: !437, file: !1, line: 526, type: !9)
!440 = !DILocalVariable(name: "subject", scope: !437, file: !1, line: 527, type: !9)
!441 = !DILocalVariable(name: "arms", scope: !437, file: !1, line: 531, type: !9)
!442 = !DILocalVariable(name: "arm_steps", scope: !437, file: !1, line: 532, type: !9)
!443 = !DILocalVariable(name: "before", scope: !437, file: !1, line: 538, type: !9)
!444 = !DILocalVariable(name: "pattern", scope: !437, file: !1, line: 543, type: !9)
!445 = !DILocalVariable(name: "arrow_pos", scope: !437, file: !1, line: 544, type: !9)
!446 = !DILocalVariable(name: "body", scope: !437, file: !1, line: 553, type: !9)
!447 = !DILocalVariable(name: "consumed_newline", scope: !437, file: !1, line: 554, type: !9)
!448 = !DILocalVariable(name: "stmts", scope: !437, file: !1, line: 558, type: !9)
!449 = !DILocation(line: 526, column: 9, scope: !437)
!450 = !DILocation(line: 526, scope: !437)
!451 = !DILocation(line: 527, column: 9, scope: !437)
!452 = !DILocation(line: 527, scope: !437)
!453 = !DILocation(line: 531, column: 9, scope: !437)
!454 = !DILocation(line: 531, scope: !437)
!455 = !DILocation(line: 532, column: 9, scope: !437)
!456 = !DILocation(line: 532, scope: !437)
!457 = !DILocation(line: 533, column: 9, scope: !437)
!458 = !DILocation(line: 575, column: 23, scope: !437)
!459 = !DILocation(line: 578, column: 9, scope: !437)
!460 = !DILocation(line: 536, column: 17, scope: !437)
!461 = !DILocation(line: 538, column: 13, scope: !437)
!462 = !DILocation(line: 538, scope: !437)
!463 = !DILocation(line: 541, column: 17, scope: !437)
!464 = !DILocation(line: 543, column: 13, scope: !437)
!465 = !DILocation(line: 543, scope: !437)
!466 = !DILocation(line: 544, column: 13, scope: !437)
!467 = !DILocation(line: 544, scope: !437)
!468 = !DILocation(line: 546, column: 27, scope: !437)
!469 = !DILocation(line: 551, column: 27, scope: !437)
!470 = !DILocation(line: 553, column: 13, scope: !437)
!471 = !DILocation(line: 553, scope: !437)
!472 = !DILocation(line: 554, column: 13, scope: !437)
!473 = !DILocation(line: 554, scope: !437)
!474 = !DILocation(line: 548, column: 27, scope: !437)
!475 = !DILocation(line: 556, column: 22, scope: !437)
!476 = !DILocation(line: 563, column: 22, scope: !437)
!477 = !DILocation(line: 558, column: 17, scope: !437)
!478 = !DILocation(line: 558, scope: !437)
!479 = !DILocation(line: 560, column: 22, scope: !437)
!480 = !DILocation(line: 561, column: 34, scope: !437)
!481 = distinct !DISubprogram(name: "Parser.parse_closure", linkageName: "Parser.parse_closure", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !482)
!482 = !{!483, !484, !485, !486, !487, !488}
!483 = !DILocalVariable(name: "pipe_pos", scope: !481, file: !1, line: 582, type: !9)
!484 = !DILocalVariable(name: "params", scope: !481, file: !1, line: 583, type: !9)
!485 = !DILocalVariable(name: "steps", scope: !481, file: !1, line: 584, type: !9)
!486 = !DILocalVariable(name: "p_pos", scope: !481, file: !1, line: 597, type: !9)
!487 = !DILocalVariable(name: "p_name", scope: !481, file: !1, line: 598, type: !9)
!488 = !DILocalVariable(name: "p_type", scope: !481, file: !1, line: 599, type: !9)
!489 = !DILocation(line: 582, column: 9, scope: !481)
!490 = !DILocation(line: 582, scope: !481)
!491 = !DILocation(line: 583, column: 9, scope: !481)
!492 = !DILocation(line: 583, scope: !481)
!493 = !DILocation(line: 584, column: 9, scope: !481)
!494 = !DILocation(line: 584, scope: !481)
!495 = !DILocation(line: 585, column: 9, scope: !481)
!496 = !DILocation(line: 606, column: 19, scope: !481)
!497 = !DILocation(line: 609, column: 9, scope: !481)
!498 = !DILocation(line: 588, column: 17, scope: !481)
!499 = !DILocation(line: 594, column: 21, scope: !481)
!500 = !DILocation(line: 597, column: 13, scope: !481)
!501 = !DILocation(line: 597, scope: !481)
!502 = !DILocation(line: 598, column: 13, scope: !481)
!503 = !DILocation(line: 598, scope: !481)
!504 = !DILocation(line: 599, column: 13, scope: !481)
!505 = !DILocation(line: 599, scope: !481)
!506 = !DILocation(line: 602, column: 24, scope: !481)
!507 = !DILocation(line: 299, column: 13, scope: !345)
!508 = !DILocation(line: 301, column: 9, scope: !345)
!509 = !DILocation(line: 301, scope: !345)
!510 = !DILocation(line: 303, column: 13, scope: !345)
!511 = !DILocation(line: 307, column: 13, scope: !345)
!512 = !DILocation(line: 441, column: 13, scope: !380)
