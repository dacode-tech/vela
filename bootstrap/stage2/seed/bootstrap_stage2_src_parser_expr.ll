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
  %expr = alloca ptr, align 8, !dbg !206
  %self1 = load i64, ptr %self, align 8, !dbg !206
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !206
  %call = call i64 @Parser.parse_primary(ptr %a.ptr), !dbg !206
  store i64 %call, ptr %expr, align 8, !dbg !206
    #dbg_declare(ptr %expr, !191, !DIExpression(), !207)
  %steps = alloca i64, align 8, !dbg !208
  store i64 0, ptr %steps, align 8, !dbg !208
    #dbg_declare(ptr %steps, !192, !DIExpression(), !209)
  br label %while.cond, !dbg !210

while.cond:                                       ; preds = %merge12, %entry
  br i1 true, label %while.body, label %while.end, !dbg !210

while.body:                                       ; preds = %while.cond
  %steps2 = load i64, ptr %steps, align 8, !dbg !210
  %ge = icmp sge i64 %steps2, 4096, !dbg !210
  %ge.i64 = zext i1 %ge to i64, !dbg !210
  %cond = trunc i64 %ge.i64 to i1, !dbg !210
  br i1 %cond, label %then, label %else, !dbg !210

while.end:                                        ; preds = %else167, %then, %while.cond
  %expr261 = load ptr, ptr %expr, align 8, !dbg !211
  %v.i64262 = ptrtoint ptr %expr261 to i64, !dbg !211
  ret i64 %v.i64262, !dbg !211

then:                                             ; preds = %while.body
  %self3 = load i64, ptr %self, align 8, !dbg !210
  %self4 = load i64, ptr %self, align 8, !dbg !210
  %call5 = call i64 @Parser.cur_pos(i64 %self4), !dbg !210
  %call6 = call i64 @Parser.error(i64 %self3, i64 %call5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !210
  br label %while.end, !dbg !212

else:                                             ; preds = %while.body
  br label %merge, !dbg !212

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !212
  %self7 = load i64, ptr %self, align 8, !dbg !212
  %etag = call i64 @TokenKind.Dot(), !dbg !212
  %call8 = call i64 @Parser.check(i64 %self7, i64 %etag), !dbg !212
  %cond9 = trunc i64 %call8 to i1, !dbg !212
  br i1 %cond9, label %then10, label %else11, !dbg !212

post.break:                                       ; No predecessors!
  br label %merge, !dbg !212

then10:                                           ; preds = %merge
  %self13 = load i64, ptr %self, align 8, !dbg !213
  %call14 = call i64 @Parser.advance_pos(i64 %self13), !dbg !213
  %dot = alloca i64, align 8, !dbg !213
  store i64 %call14, ptr %dot, align 8, !dbg !213
    #dbg_declare(ptr %dot, !193, !DIExpression(), !214)
  %self15 = load i64, ptr %self, align 8, !dbg !213
  %etag16 = call i64 @TokenKind.LBracket(), !dbg !213
  %call17 = call i64 @Parser.check(i64 %self15, i64 %etag16), !dbg !213
  %cond18 = trunc i64 %call17 to i1, !dbg !213
  br i1 %cond18, label %then19, label %else20, !dbg !213

else11:                                           ; preds = %merge
  %self55 = load i64, ptr %self, align 8, !dbg !215
  %etag56 = call i64 @TokenKind.LParen(), !dbg !215
  %call57 = call i64 @Parser.check(i64 %self55, i64 %etag56), !dbg !215
  %cond58 = trunc i64 %call57 to i1, !dbg !215
  br i1 %cond58, label %then59, label %else60, !dbg !215

merge12:                                          ; preds = %merge61, %merge21
  %ifval258 = phi i64 [ %ifval54, %merge21 ], [ %ifval257, %merge61 ], !dbg !216
  %cur259 = load i64, ptr %steps, align 8, !dbg !217
  %addaug260 = add i64 %cur259, 1, !dbg !217
  store i64 %addaug260, ptr %steps, align 8, !dbg !217
  br label %while.cond, !dbg !217

then19:                                           ; preds = %then10
  %self22 = load i64, ptr %self, align 8, !dbg !213
  %call23 = call i64 @Parser.advance_pos(i64 %self22), !dbg !213
  %self24 = load i64, ptr %self, align 8, !dbg !218
  %a.ptr25 = inttoptr i64 %self24 to ptr, !dbg !218
  %call26 = call ptr @Parser.parse_expr(ptr %a.ptr25), !dbg !218
  %r.nat = ptrtoint ptr %call26 to i64, !dbg !218
  %hi = alloca i64, align 8, !dbg !218
  store i64 %r.nat, ptr %hi, align 8, !dbg !218
    #dbg_declare(ptr %hi, !194, !DIExpression(), !219)
  %self27 = load i64, ptr %self, align 8, !dbg !218
  %etag28 = call i64 @TokenKind.Colon(), !dbg !218
  %call29 = call i64 @Parser.expect(i64 %self27, i64 %etag28), !dbg !218
  %self30 = load i64, ptr %self, align 8, !dbg !220
  %a.ptr31 = inttoptr i64 %self30 to ptr, !dbg !220
  %call32 = call ptr @Parser.parse_expr(ptr %a.ptr31), !dbg !220
  %r.nat33 = ptrtoint ptr %call32 to i64, !dbg !220
  %lo = alloca i64, align 8, !dbg !220
  store i64 %r.nat33, ptr %lo, align 8, !dbg !220
    #dbg_declare(ptr %lo, !195, !DIExpression(), !221)
  %self34 = load i64, ptr %self, align 8, !dbg !220
  %etag35 = call i64 @TokenKind.RBracket(), !dbg !220
  %call36 = call i64 @Parser.expect(i64 %self34, i64 %etag35), !dbg !220
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !222
  %expr37 = load ptr, ptr %expr, align 8, !dbg !222
  %v.i64 = ptrtoint ptr %expr37 to i64, !dbg !222
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !222
  store i64 %v.i64, ptr %field, align 8, !dbg !222
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !222
  store i64 %call14, ptr %field38, align 8, !dbg !222
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !222
  store i64 %r.nat, ptr %field39, align 8, !dbg !222
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !222
  store i64 %r.nat33, ptr %field40, align 8, !dbg !222
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !222
  %enum.ptr = call ptr @Expr.BitSlice(i64 %struct.i64), !dbg !222
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !222
  store i64 %enum.i64, ptr %expr, align 8, !dbg !222
  br label %merge21, !dbg !222

else20:                                           ; preds = %then10
  %self41 = load i64, ptr %self, align 8, !dbg !223
  %etag42 = call i64 @TokenKind.Ident(), !dbg !223
  %call43 = call i64 @Parser.expect_lexeme(i64 %self41, i64 %etag42), !dbg !223
  %field44 = alloca i64, align 8, !dbg !223
  store i64 %call43, ptr %field44, align 8, !dbg !223
    #dbg_declare(ptr %field44, !196, !DIExpression(), !224)
  %struct45 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !215
  %expr46 = load ptr, ptr %expr, align 8, !dbg !215
  %v.i6447 = ptrtoint ptr %expr46 to i64, !dbg !215
  %field48 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct45, i32 0, i32 0, !dbg !215
  store i64 %v.i6447, ptr %field48, align 8, !dbg !215
  %field49 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct45, i32 0, i32 1, !dbg !215
  store i64 %call43, ptr %field49, align 8, !dbg !215
  %field50 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct45, i32 0, i32 2, !dbg !215
  store i64 %call14, ptr %field50, align 8, !dbg !215
  %struct.i6451 = ptrtoint ptr %struct45 to i64, !dbg !215
  %enum.ptr52 = call ptr @Expr.Field(i64 %struct.i6451), !dbg !215
  %enum.i6453 = ptrtoint ptr %enum.ptr52 to i64, !dbg !215
  store i64 %enum.i6453, ptr %expr, align 8, !dbg !215
  br label %merge21, !dbg !215

merge21:                                          ; preds = %else20, %then19
  %ifval54 = phi i64 [ %enum.i64, %then19 ], [ %enum.i6453, %else20 ], !dbg !215
  br label %merge12, !dbg !215

then59:                                           ; preds = %else11
  %self62 = load i64, ptr %self, align 8, !dbg !225
  %call63 = call i64 @Parser.advance_pos(i64 %self62), !dbg !225
  %lp = alloca i64, align 8, !dbg !225
  store i64 %call63, ptr %lp, align 8, !dbg !225
    #dbg_declare(ptr %lp, !197, !DIExpression(), !226)
  %args = alloca i64, align 8, !dbg !227
  %call64 = call i64 @List.new(), !dbg !227
  store i64 %call64, ptr %args, align 8, !dbg !227
    #dbg_declare(ptr %args, !198, !DIExpression(), !228)
  %self65 = load i64, ptr %self, align 8, !dbg !227
  %call66 = call i64 @Parser.skip_newlines(i64 %self65), !dbg !227
  %arg_steps = alloca i64, align 8, !dbg !229
  store i64 0, ptr %arg_steps, align 8, !dbg !229
    #dbg_declare(ptr %arg_steps, !199, !DIExpression(), !230)
  br label %while.cond67, !dbg !231

else60:                                           ; preds = %else11
  %self136 = load i64, ptr %self, align 8, !dbg !232
  %etag137 = call i64 @TokenKind.LBracket(), !dbg !232
  %call138 = call i64 @Parser.check(i64 %self136, i64 %etag137), !dbg !232
  %cond139 = trunc i64 %call138 to i1, !dbg !232
  br i1 %cond139, label %then140, label %else141, !dbg !232

merge61:                                          ; preds = %merge142, %while.end69
  %ifval257 = phi i64 [ %enum.i64135, %while.end69 ], [ %ifval256, %merge142 ], !dbg !216
  br label %merge12, !dbg !216

while.cond67:                                     ; preds = %merge96, %then59
  %self70 = load i64, ptr %self, align 8, !dbg !231
  %etag71 = call i64 @TokenKind.RParen(), !dbg !231
  %call72 = call i64 @Parser.check(i64 %self70, i64 %etag71), !dbg !231
  %not.cmp = icmp eq i64 %call72, 0, !dbg !231
  %not = zext i1 %not.cmp to i64, !dbg !231
  %and.l = trunc i64 %not to i1, !dbg !231
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !231

while.body68:                                     ; preds = %and.merge
  %arg_steps78 = load i64, ptr %arg_steps, align 8, !dbg !231
  %ge79 = icmp sge i64 %arg_steps78, 2048, !dbg !231
  %ge.i6480 = zext i1 %ge79 to i64, !dbg !231
  %cond81 = trunc i64 %ge.i6480 to i1, !dbg !231
  br i1 %cond81, label %then82, label %else83, !dbg !231

while.end69:                                      ; preds = %then106, %then82, %and.merge
  %self120 = load i64, ptr %self, align 8, !dbg !233
  %etag121 = call i64 @TokenKind.RParen(), !dbg !233
  %call122 = call i64 @Parser.expect_pos(i64 %self120, i64 %etag121), !dbg !233
  %rp = alloca i64, align 8, !dbg !233
  store i64 %call122, ptr %rp, align 8, !dbg !233
    #dbg_declare(ptr %rp, !200, !DIExpression(), !234)
  %struct123 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !232
  %expr124 = load ptr, ptr %expr, align 8, !dbg !232
  %v.i64125 = ptrtoint ptr %expr124 to i64, !dbg !232
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct123, i32 0, i32 0, !dbg !232
  store i64 %v.i64125, ptr %field126, align 8, !dbg !232
  %field127 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct123, i32 0, i32 1, !dbg !232
  store i64 %call63, ptr %field127, align 8, !dbg !232
  %args128 = load i64, ptr %args, align 8, !dbg !232
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct123, i32 0, i32 2, !dbg !232
  store i64 %args128, ptr %field129, align 8, !dbg !232
  %field130 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct123, i32 0, i32 3, !dbg !232
  store i64 %call122, ptr %field130, align 8, !dbg !232
  %call131 = call i64 @List.new(), !dbg !232
  %field132 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct123, i32 0, i32 4, !dbg !232
  store i64 %call131, ptr %field132, align 8, !dbg !232
  %struct.i64133 = ptrtoint ptr %struct123 to i64, !dbg !232
  %enum.ptr134 = call ptr @Expr.Call(i64 %struct.i64133), !dbg !232
  %enum.i64135 = ptrtoint ptr %enum.ptr134 to i64, !dbg !232
  store i64 %enum.i64135, ptr %expr, align 8, !dbg !232
  br label %merge61, !dbg !232

and.rhs:                                          ; preds = %while.cond67
  %self73 = load i64, ptr %self, align 8, !dbg !231
  %call74 = call i64 @Parser.at_end(i64 %self73), !dbg !231
  %not.cmp75 = icmp eq i64 %call74, 0, !dbg !231
  %not76 = zext i1 %not.cmp75 to i64, !dbg !231
  %and.r = trunc i64 %not76 to i1, !dbg !231
  br label %and.merge, !dbg !231

and.merge:                                        ; preds = %and.rhs, %while.cond67
  %and = phi i64 [ 0, %while.cond67 ], [ %not76, %and.rhs ], !dbg !231
  %cond77 = trunc i64 %and to i1, !dbg !231
  br i1 %cond77, label %while.body68, label %while.end69, !dbg !231

then82:                                           ; preds = %while.body68
  %self85 = load i64, ptr %self, align 8, !dbg !231
  %self86 = load i64, ptr %self, align 8, !dbg !231
  %call87 = call i64 @Parser.cur_pos(i64 %self86), !dbg !231
  %call88 = call i64 @Parser.error(i64 %self85, i64 %call87, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !231
  br label %while.end69, !dbg !235

else83:                                           ; preds = %while.body68
  br label %merge84, !dbg !235

merge84:                                          ; preds = %else83, %post.break89
  %ifval90 = phi i64 [ 0, %post.break89 ], [ 0, %else83 ], !dbg !235
  %args91 = load i64, ptr %args, align 8, !dbg !235
  %call92 = call i64 @List.len(i64 %args91), !dbg !235
  %gt = icmp sgt i64 %call92, 0, !dbg !235
  %gt.i64 = zext i1 %gt to i64, !dbg !235
  %cond93 = trunc i64 %gt.i64 to i1, !dbg !235
  br i1 %cond93, label %then94, label %else95, !dbg !235

post.break89:                                     ; No predecessors!
  br label %merge84, !dbg !235

then94:                                           ; preds = %merge84
  %self97 = load i64, ptr %self, align 8, !dbg !235
  %etag98 = call i64 @TokenKind.Comma(), !dbg !235
  %call99 = call i64 @Parser.expect(i64 %self97, i64 %etag98), !dbg !235
  %self100 = load i64, ptr %self, align 8, !dbg !235
  %call101 = call i64 @Parser.skip_newlines(i64 %self100), !dbg !235
  %self102 = load i64, ptr %self, align 8, !dbg !235
  %etag103 = call i64 @TokenKind.RParen(), !dbg !235
  %call104 = call i64 @Parser.check(i64 %self102, i64 %etag103), !dbg !235
  %cond105 = trunc i64 %call104 to i1, !dbg !235
  br i1 %cond105, label %then106, label %else107, !dbg !235

else95:                                           ; preds = %merge84
  br label %merge96, !dbg !236

merge96:                                          ; preds = %else95, %merge108
  %ifval111 = phi i64 [ %ifval110, %merge108 ], [ 0, %else95 ], !dbg !236
  %args112 = load i64, ptr %args, align 8, !dbg !236
  %self113 = load i64, ptr %self, align 8, !dbg !236
  %a.ptr114 = inttoptr i64 %self113 to ptr, !dbg !236
  %call115 = call ptr @Parser.parse_expr(ptr %a.ptr114), !dbg !236
  %r.nat116 = ptrtoint ptr %call115 to i64, !dbg !236
  %call117 = call i64 @List.push(i64 %args112, i64 %r.nat116), !dbg !236
  %self118 = load i64, ptr %self, align 8, !dbg !236
  %call119 = call i64 @Parser.skip_newlines(i64 %self118), !dbg !236
  %cur = load i64, ptr %arg_steps, align 8, !dbg !237
  %addaug = add i64 %cur, 1, !dbg !237
  store i64 %addaug, ptr %arg_steps, align 8, !dbg !237
  br label %while.cond67, !dbg !237

then106:                                          ; preds = %then94
  br label %while.end69, !dbg !236

else107:                                          ; preds = %then94
  br label %merge108, !dbg !236

merge108:                                         ; preds = %else107, %post.break109
  %ifval110 = phi i64 [ 0, %post.break109 ], [ 0, %else107 ], !dbg !236
  br label %merge96, !dbg !236

post.break109:                                    ; No predecessors!
  br label %merge108, !dbg !236

then140:                                          ; preds = %else60
  %self143 = load i64, ptr %self, align 8, !dbg !238
  %call144 = call i64 @Parser.advance_pos(i64 %self143), !dbg !238
  %lb = alloca i64, align 8, !dbg !238
  store i64 %call144, ptr %lb, align 8, !dbg !238
    #dbg_declare(ptr %lb, !201, !DIExpression(), !239)
  %self145 = load i64, ptr %self, align 8, !dbg !240
  %a.ptr146 = inttoptr i64 %self145 to ptr, !dbg !240
  %call147 = call ptr @Parser.parse_expr(ptr %a.ptr146), !dbg !240
  %r.nat148 = ptrtoint ptr %call147 to i64, !dbg !240
  %index = alloca i64, align 8, !dbg !240
  store i64 %r.nat148, ptr %index, align 8, !dbg !240
    #dbg_declare(ptr %index, !202, !DIExpression(), !241)
  %self149 = load i64, ptr %self, align 8, !dbg !242
  %etag150 = call i64 @TokenKind.RBracket(), !dbg !242
  %call151 = call i64 @Parser.expect_pos(i64 %self149, i64 %etag150), !dbg !242
  %rb = alloca i64, align 8, !dbg !242
  store i64 %call151, ptr %rb, align 8, !dbg !242
    #dbg_declare(ptr %rb, !203, !DIExpression(), !243)
  %struct152 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !244
  %expr153 = load ptr, ptr %expr, align 8, !dbg !244
  %v.i64154 = ptrtoint ptr %expr153 to i64, !dbg !244
  %field155 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct152, i32 0, i32 0, !dbg !244
  store i64 %v.i64154, ptr %field155, align 8, !dbg !244
  %field156 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct152, i32 0, i32 1, !dbg !244
  store i64 %call144, ptr %field156, align 8, !dbg !244
  %field157 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct152, i32 0, i32 2, !dbg !244
  store i64 %r.nat148, ptr %field157, align 8, !dbg !244
  %field158 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct152, i32 0, i32 3, !dbg !244
  store i64 %call151, ptr %field158, align 8, !dbg !244
  %struct.i64159 = ptrtoint ptr %struct152 to i64, !dbg !244
  %enum.ptr160 = call ptr @Expr.Index(i64 %struct.i64159), !dbg !244
  %enum.i64161 = ptrtoint ptr %enum.ptr160 to i64, !dbg !244
  store i64 %enum.i64161, ptr %expr, align 8, !dbg !244
  br label %merge142, !dbg !244

else141:                                          ; preds = %else60
  %self162 = load i64, ptr %self, align 8, !dbg !244
  %etag163 = call i64 @TokenKind.Question2(), !dbg !244
  %call164 = call i64 @Parser.check(i64 %self162, i64 %etag163), !dbg !244
  %cond165 = trunc i64 %call164 to i1, !dbg !244
  br i1 %cond165, label %then166, label %else167, !dbg !244

merge142:                                         ; preds = %merge168, %then140
  %ifval256 = phi i64 [ %enum.i64161, %then140 ], [ %ifval255, %merge168 ], !dbg !216
  br label %merge61, !dbg !216

then166:                                          ; preds = %else141
  %self169 = load i64, ptr %self, align 8, !dbg !245
  %call170 = call i64 @Parser.advance_pos(i64 %self169), !dbg !245
  %q_pos = alloca i64, align 8, !dbg !245
  store i64 %call170, ptr %q_pos, align 8, !dbg !245
    #dbg_declare(ptr %q_pos, !204, !DIExpression(), !246)
  %self171 = load i64, ptr %self, align 8, !dbg !245
  %etag172 = call i64 @TokenKind.Newline(), !dbg !245
  %call173 = call i64 @Parser.check(i64 %self171, i64 %etag172), !dbg !245
  %or.l = trunc i64 %call173 to i1, !dbg !245
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !245

else167:                                          ; preds = %else141
  br label %while.end, !dbg !216

merge168:                                         ; preds = %post.break254, %merge208
  %ifval255 = phi i64 [ %ifval253, %merge208 ], [ 0, %post.break254 ], !dbg !216
  br label %merge142, !dbg !216

or.rhs:                                           ; preds = %then166
  %self174 = load i64, ptr %self, align 8, !dbg !245
  %etag175 = call i64 @TokenKind.RBrace(), !dbg !245
  %call176 = call i64 @Parser.check(i64 %self174, i64 %etag175), !dbg !245
  br label %or.merge, !dbg !245

or.merge:                                         ; preds = %or.rhs, %then166
  %or = phi i64 [ 1, %then166 ], [ %call176, %or.rhs ], !dbg !245
  %or.l177 = trunc i64 %or to i1, !dbg !245
  br i1 %or.l177, label %or.merge179, label %or.rhs178, !dbg !245

or.rhs178:                                        ; preds = %or.merge
  %self180 = load i64, ptr %self, align 8, !dbg !245
  %etag181 = call i64 @TokenKind.RParen(), !dbg !245
  %call182 = call i64 @Parser.check(i64 %self180, i64 %etag181), !dbg !245
  br label %or.merge179, !dbg !245

or.merge179:                                      ; preds = %or.rhs178, %or.merge
  %or183 = phi i64 [ 1, %or.merge ], [ %call182, %or.rhs178 ], !dbg !245
  %or.l184 = trunc i64 %or183 to i1, !dbg !245
  br i1 %or.l184, label %or.merge186, label %or.rhs185, !dbg !245

or.rhs185:                                        ; preds = %or.merge179
  %self187 = load i64, ptr %self, align 8, !dbg !245
  %etag188 = call i64 @TokenKind.RBracket(), !dbg !245
  %call189 = call i64 @Parser.check(i64 %self187, i64 %etag188), !dbg !245
  br label %or.merge186, !dbg !245

or.merge186:                                      ; preds = %or.rhs185, %or.merge179
  %or190 = phi i64 [ 1, %or.merge179 ], [ %call189, %or.rhs185 ], !dbg !245
  %or.l191 = trunc i64 %or190 to i1, !dbg !245
  br i1 %or.l191, label %or.merge193, label %or.rhs192, !dbg !245

or.rhs192:                                        ; preds = %or.merge186
  %self194 = load i64, ptr %self, align 8, !dbg !245
  %etag195 = call i64 @TokenKind.Comma(), !dbg !245
  %call196 = call i64 @Parser.check(i64 %self194, i64 %etag195), !dbg !245
  br label %or.merge193, !dbg !245

or.merge193:                                      ; preds = %or.rhs192, %or.merge186
  %or197 = phi i64 [ 1, %or.merge186 ], [ %call196, %or.rhs192 ], !dbg !245
  %or.l198 = trunc i64 %or197 to i1, !dbg !245
  br i1 %or.l198, label %or.merge200, label %or.rhs199, !dbg !245

or.rhs199:                                        ; preds = %or.merge193
  %self201 = load i64, ptr %self, align 8, !dbg !245
  %etag202 = call i64 @TokenKind.EOF(), !dbg !245
  %call203 = call i64 @Parser.check(i64 %self201, i64 %etag202), !dbg !245
  br label %or.merge200, !dbg !245

or.merge200:                                      ; preds = %or.rhs199, %or.merge193
  %or204 = phi i64 [ 1, %or.merge193 ], [ %call203, %or.rhs199 ], !dbg !245
  %cond205 = trunc i64 %or204 to i1, !dbg !245
  br i1 %cond205, label %then206, label %else207, !dbg !245

then206:                                          ; preds = %or.merge200
  %struct209 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !247
  %expr210 = load ptr, ptr %expr, align 8, !dbg !247
  %v.i64211 = ptrtoint ptr %expr210 to i64, !dbg !247
  %field212 = getelementptr inbounds nuw { i64, i64 }, ptr %struct209, i32 0, i32 0, !dbg !247
  store i64 %v.i64211, ptr %field212, align 8, !dbg !247
  %field213 = getelementptr inbounds nuw { i64, i64 }, ptr %struct209, i32 0, i32 1, !dbg !247
  store i64 %call170, ptr %field213, align 8, !dbg !247
  %struct.i64214 = ptrtoint ptr %struct209 to i64, !dbg !247
  %enum.ptr215 = call ptr @Expr.Propagate(i64 %struct.i64214), !dbg !247
  %enum.i64216 = ptrtoint ptr %enum.ptr215 to i64, !dbg !247
  store i64 %enum.i64216, ptr %expr, align 8, !dbg !247
  br label %merge208, !dbg !247

else207:                                          ; preds = %or.merge200
  %self217 = load i64, ptr %self, align 8, !dbg !247
  %etag218 = call i64 @TokenKind.LBrace(), !dbg !247
  %call219 = call i64 @Parser.check(i64 %self217, i64 %etag218), !dbg !247
  %cond220 = trunc i64 %call219 to i1, !dbg !247
  br i1 %cond220, label %then221, label %else222, !dbg !247

merge208:                                         ; preds = %merge223, %then206
  %ifval253 = phi i64 [ %enum.i64216, %then206 ], [ %ifval252, %merge223 ], !dbg !248
  br label %merge168, !dbg !248

then221:                                          ; preds = %else207
  %self224 = load i64, ptr %self, align 8, !dbg !249
  %call225 = call i64 @Parser.parse_block(i64 %self224), !dbg !249
  %blk = alloca i64, align 8, !dbg !249
  store i64 %call225, ptr %blk, align 8, !dbg !249
    #dbg_declare(ptr %blk, !205, !DIExpression(), !250)
  %struct226 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !251
  %expr227 = load ptr, ptr %expr, align 8, !dbg !251
  %v.i64228 = ptrtoint ptr %expr227 to i64, !dbg !251
  %field229 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct226, i32 0, i32 0, !dbg !251
  store i64 %v.i64228, ptr %field229, align 8, !dbg !251
  %field230 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct226, i32 0, i32 1, !dbg !251
  store i64 %call170, ptr %field230, align 8, !dbg !251
  %field231 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct226, i32 0, i32 2, !dbg !251
  store i64 0, ptr %field231, align 8, !dbg !251
  %enum.ptr232 = call ptr @Expr.Block(i64 %call225), !dbg !251
  %enum.i64233 = ptrtoint ptr %enum.ptr232 to i64, !dbg !251
  %field234 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct226, i32 0, i32 3, !dbg !251
  store i64 %enum.i64233, ptr %field234, align 8, !dbg !251
  %struct.i64235 = ptrtoint ptr %struct226 to i64, !dbg !251
  %enum.ptr236 = call ptr @Expr.Fallback(i64 %struct.i64235), !dbg !251
  %enum.i64237 = ptrtoint ptr %enum.ptr236 to i64, !dbg !251
  store i64 %enum.i64237, ptr %expr, align 8, !dbg !251
  br label %merge223, !dbg !251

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

post.break254:                                    ; No predecessors!
  br label %merge168, !dbg !216
}

define i64 @Parser.parse_primary(ptr %0) !dbg !252 {
entry:
  %self = alloca ptr, align 8, !dbg !211
  store ptr %0, ptr %self, align 8, !dbg !211
  %self1 = load i64, ptr %self, align 8, !dbg !258
  %call = call i64 @Parser.cur_pos(i64 %self1), !dbg !258
  %pos = alloca i64, align 8, !dbg !258
  store i64 %call, ptr %pos, align 8, !dbg !258
    #dbg_declare(ptr %pos, !254, !DIExpression(), !259)
  %self2 = load i64, ptr %self, align 8, !dbg !258
  %etag = call i64 @TokenKind.IntLit(), !dbg !258
  %call3 = call i64 @Parser.check(i64 %self2, i64 %etag), !dbg !258
  %cond = trunc i64 %call3 to i1, !dbg !258
  br i1 %cond, label %then, label %else, !dbg !258

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !260
  %self4 = load i64, ptr %self, align 8, !dbg !260
  %call5 = call i64 @Parser.advance_lexeme(i64 %self4), !dbg !260
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !260
  store i64 %call5, ptr %field, align 8, !dbg !260
  %field6 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !260
  store i64 %call, ptr %field6, align 8, !dbg !260
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !260
  %enum.ptr = call ptr @Expr.IntLit(i64 %struct.i64), !dbg !260
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !260
  ret i64 %enum.i64, !dbg !260

else:                                             ; preds = %entry
  br label %merge, !dbg !260

merge:                                            ; preds = %else
  %self7 = load i64, ptr %self, align 8, !dbg !260
  %etag8 = call i64 @TokenKind.FloatLit(), !dbg !260
  %call9 = call i64 @Parser.check(i64 %self7, i64 %etag8), !dbg !260
  %cond10 = trunc i64 %call9 to i1, !dbg !260
  br i1 %cond10, label %then11, label %else12, !dbg !260

then11:                                           ; preds = %merge
  %struct14 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !261
  %self15 = load i64, ptr %self, align 8, !dbg !261
  %call16 = call i64 @Parser.advance_lexeme(i64 %self15), !dbg !261
  %field17 = getelementptr inbounds nuw { i64, i64 }, ptr %struct14, i32 0, i32 0, !dbg !261
  store i64 %call16, ptr %field17, align 8, !dbg !261
  %field18 = getelementptr inbounds nuw { i64, i64 }, ptr %struct14, i32 0, i32 1, !dbg !261
  store i64 %call, ptr %field18, align 8, !dbg !261
  %struct.i6419 = ptrtoint ptr %struct14 to i64, !dbg !261
  %enum.ptr20 = call ptr @Expr.FloatLit(i64 %struct.i6419), !dbg !261
  %enum.i6421 = ptrtoint ptr %enum.ptr20 to i64, !dbg !261
  ret i64 %enum.i6421, !dbg !261

else12:                                           ; preds = %merge
  br label %merge13, !dbg !261

merge13:                                          ; preds = %else12
  %self22 = load i64, ptr %self, align 8, !dbg !261
  %etag23 = call i64 @TokenKind.StringLit(), !dbg !261
  %call24 = call i64 @Parser.check(i64 %self22, i64 %etag23), !dbg !261
  %cond25 = trunc i64 %call24 to i1, !dbg !261
  br i1 %cond25, label %then26, label %else27, !dbg !261

then26:                                           ; preds = %merge13
  %struct29 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !262
  %self30 = load i64, ptr %self, align 8, !dbg !262
  %call31 = call i64 @Parser.advance_lexeme(i64 %self30), !dbg !262
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct29, i32 0, i32 0, !dbg !262
  store i64 %call31, ptr %field32, align 8, !dbg !262
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct29, i32 0, i32 1, !dbg !262
  store i64 %call, ptr %field33, align 8, !dbg !262
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct29, i32 0, i32 2, !dbg !262
  store i64 0, ptr %field34, align 8, !dbg !262
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct29, i32 0, i32 3, !dbg !262
  store i64 0, ptr %field35, align 8, !dbg !262
  %struct.i6436 = ptrtoint ptr %struct29 to i64, !dbg !262
  %enum.ptr37 = call ptr @Expr.StringLit(i64 %struct.i6436), !dbg !262
  %enum.i6438 = ptrtoint ptr %enum.ptr37 to i64, !dbg !262
  ret i64 %enum.i6438, !dbg !262

else27:                                           ; preds = %merge13
  br label %merge28, !dbg !262

merge28:                                          ; preds = %else27
  %self39 = load i64, ptr %self, align 8, !dbg !262
  %etag40 = call i64 @TokenKind.RawStringLit(), !dbg !262
  %call41 = call i64 @Parser.check(i64 %self39, i64 %etag40), !dbg !262
  %cond42 = trunc i64 %call41 to i1, !dbg !262
  br i1 %cond42, label %then43, label %else44, !dbg !262

then43:                                           ; preds = %merge28
  %struct46 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !263
  %self47 = load i64, ptr %self, align 8, !dbg !263
  %call48 = call i64 @Parser.advance_lexeme(i64 %self47), !dbg !263
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct46, i32 0, i32 0, !dbg !263
  store i64 %call48, ptr %field49, align 8, !dbg !263
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct46, i32 0, i32 1, !dbg !263
  store i64 %call, ptr %field50, align 8, !dbg !263
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct46, i32 0, i32 2, !dbg !263
  store i64 1, ptr %field51, align 8, !dbg !263
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct46, i32 0, i32 3, !dbg !263
  store i64 0, ptr %field52, align 8, !dbg !263
  %struct.i6453 = ptrtoint ptr %struct46 to i64, !dbg !263
  %enum.ptr54 = call ptr @Expr.StringLit(i64 %struct.i6453), !dbg !263
  %enum.i6455 = ptrtoint ptr %enum.ptr54 to i64, !dbg !263
  ret i64 %enum.i6455, !dbg !263

else44:                                           ; preds = %merge28
  br label %merge45, !dbg !263

merge45:                                          ; preds = %else44
  %self56 = load i64, ptr %self, align 8, !dbg !263
  %etag57 = call i64 @TokenKind.MultiLineStringLit(), !dbg !263
  %call58 = call i64 @Parser.check(i64 %self56, i64 %etag57), !dbg !263
  %cond59 = trunc i64 %call58 to i1, !dbg !263
  br i1 %cond59, label %then60, label %else61, !dbg !263

then60:                                           ; preds = %merge45
  %struct63 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !264
  %self64 = load i64, ptr %self, align 8, !dbg !264
  %call65 = call i64 @Parser.advance_lexeme(i64 %self64), !dbg !264
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct63, i32 0, i32 0, !dbg !264
  store i64 %call65, ptr %field66, align 8, !dbg !264
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct63, i32 0, i32 1, !dbg !264
  store i64 %call, ptr %field67, align 8, !dbg !264
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct63, i32 0, i32 2, !dbg !264
  store i64 0, ptr %field68, align 8, !dbg !264
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct63, i32 0, i32 3, !dbg !264
  store i64 1, ptr %field69, align 8, !dbg !264
  %struct.i6470 = ptrtoint ptr %struct63 to i64, !dbg !264
  %enum.ptr71 = call ptr @Expr.StringLit(i64 %struct.i6470), !dbg !264
  %enum.i6472 = ptrtoint ptr %enum.ptr71 to i64, !dbg !264
  ret i64 %enum.i6472, !dbg !264

else61:                                           ; preds = %merge45
  br label %merge62, !dbg !264

merge62:                                          ; preds = %else61
  %self73 = load i64, ptr %self, align 8, !dbg !264
  %etag74 = call i64 @TokenKind.MultiLineRawStringLit(), !dbg !264
  %call75 = call i64 @Parser.check(i64 %self73, i64 %etag74), !dbg !264
  %cond76 = trunc i64 %call75 to i1, !dbg !264
  br i1 %cond76, label %then77, label %else78, !dbg !264

then77:                                           ; preds = %merge62
  %struct80 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !265
  %self81 = load i64, ptr %self, align 8, !dbg !265
  %call82 = call i64 @Parser.advance_lexeme(i64 %self81), !dbg !265
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct80, i32 0, i32 0, !dbg !265
  store i64 %call82, ptr %field83, align 8, !dbg !265
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct80, i32 0, i32 1, !dbg !265
  store i64 %call, ptr %field84, align 8, !dbg !265
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct80, i32 0, i32 2, !dbg !265
  store i64 1, ptr %field85, align 8, !dbg !265
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct80, i32 0, i32 3, !dbg !265
  store i64 1, ptr %field86, align 8, !dbg !265
  %struct.i6487 = ptrtoint ptr %struct80 to i64, !dbg !265
  %enum.ptr88 = call ptr @Expr.StringLit(i64 %struct.i6487), !dbg !265
  %enum.i6489 = ptrtoint ptr %enum.ptr88 to i64, !dbg !265
  ret i64 %enum.i6489, !dbg !265

else78:                                           ; preds = %merge62
  br label %merge79, !dbg !265

merge79:                                          ; preds = %else78
  %self90 = load i64, ptr %self, align 8, !dbg !265
  %etag91 = call i64 @TokenKind.KwTrue(), !dbg !265
  %call92 = call i64 @Parser.check(i64 %self90, i64 %etag91), !dbg !265
  %cond93 = trunc i64 %call92 to i1, !dbg !265
  br i1 %cond93, label %then94, label %else95, !dbg !265

then94:                                           ; preds = %merge79
  %self97 = load i64, ptr %self, align 8, !dbg !265
  %call98 = call i64 @Parser.advance(i64 %self97), !dbg !265
  %struct99 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !266
  %field100 = getelementptr inbounds nuw { i64, i64 }, ptr %struct99, i32 0, i32 0, !dbg !266
  store i64 1, ptr %field100, align 8, !dbg !266
  %field101 = getelementptr inbounds nuw { i64, i64 }, ptr %struct99, i32 0, i32 1, !dbg !266
  store i64 %call, ptr %field101, align 8, !dbg !266
  %struct.i64102 = ptrtoint ptr %struct99 to i64, !dbg !266
  %enum.ptr103 = call ptr @Expr.BoolLit(i64 %struct.i64102), !dbg !266
  %enum.i64104 = ptrtoint ptr %enum.ptr103 to i64, !dbg !266
  ret i64 %enum.i64104, !dbg !266

else95:                                           ; preds = %merge79
  br label %merge96, !dbg !266

merge96:                                          ; preds = %else95
  %self105 = load i64, ptr %self, align 8, !dbg !266
  %etag106 = call i64 @TokenKind.KwFalse(), !dbg !266
  %call107 = call i64 @Parser.check(i64 %self105, i64 %etag106), !dbg !266
  %cond108 = trunc i64 %call107 to i1, !dbg !266
  br i1 %cond108, label %then109, label %else110, !dbg !266

then109:                                          ; preds = %merge96
  %self112 = load i64, ptr %self, align 8, !dbg !266
  %call113 = call i64 @Parser.advance(i64 %self112), !dbg !266
  %struct114 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !267
  %field115 = getelementptr inbounds nuw { i64, i64 }, ptr %struct114, i32 0, i32 0, !dbg !267
  store i64 0, ptr %field115, align 8, !dbg !267
  %field116 = getelementptr inbounds nuw { i64, i64 }, ptr %struct114, i32 0, i32 1, !dbg !267
  store i64 %call, ptr %field116, align 8, !dbg !267
  %struct.i64117 = ptrtoint ptr %struct114 to i64, !dbg !267
  %enum.ptr118 = call ptr @Expr.BoolLit(i64 %struct.i64117), !dbg !267
  %enum.i64119 = ptrtoint ptr %enum.ptr118 to i64, !dbg !267
  ret i64 %enum.i64119, !dbg !267

else110:                                          ; preds = %merge96
  br label %merge111, !dbg !267

merge111:                                         ; preds = %else110
  %self120 = load i64, ptr %self, align 8, !dbg !267
  %etag121 = call i64 @TokenKind.KwUndefined(), !dbg !267
  %call122 = call i64 @Parser.check(i64 %self120, i64 %etag121), !dbg !267
  %cond123 = trunc i64 %call122 to i1, !dbg !267
  br i1 %cond123, label %then124, label %else125, !dbg !267

then124:                                          ; preds = %merge111
  %self127 = load i64, ptr %self, align 8, !dbg !267
  %call128 = call i64 @Parser.advance(i64 %self127), !dbg !267
  %struct129 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !268
  %field130 = getelementptr inbounds nuw { i64, i64 }, ptr %struct129, i32 0, i32 0, !dbg !268
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field130, align 8, !dbg !268
  %field131 = getelementptr inbounds nuw { i64, i64 }, ptr %struct129, i32 0, i32 1, !dbg !268
  store i64 %call, ptr %field131, align 8, !dbg !268
  %struct.i64132 = ptrtoint ptr %struct129 to i64, !dbg !268
  %enum.ptr133 = call ptr @Expr.Ident(i64 %struct.i64132), !dbg !268
  %enum.i64134 = ptrtoint ptr %enum.ptr133 to i64, !dbg !268
  ret i64 %enum.i64134, !dbg !268

else125:                                          ; preds = %merge111
  br label %merge126, !dbg !268

merge126:                                         ; preds = %else125
  %self135 = load i64, ptr %self, align 8, !dbg !268
  %etag136 = call i64 @TokenKind.KwSelf(), !dbg !268
  %call137 = call i64 @Parser.check(i64 %self135, i64 %etag136), !dbg !268
  %cond138 = trunc i64 %call137 to i1, !dbg !268
  br i1 %cond138, label %then139, label %else140, !dbg !268

then139:                                          ; preds = %merge126
  %self142 = load i64, ptr %self, align 8, !dbg !268
  %call143 = call i64 @Parser.advance(i64 %self142), !dbg !268
  %struct144 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !269
  %field145 = getelementptr inbounds nuw { i64, i64 }, ptr %struct144, i32 0, i32 0, !dbg !269
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field145, align 8, !dbg !269
  %field146 = getelementptr inbounds nuw { i64, i64 }, ptr %struct144, i32 0, i32 1, !dbg !269
  store i64 %call, ptr %field146, align 8, !dbg !269
  %struct.i64147 = ptrtoint ptr %struct144 to i64, !dbg !269
  %enum.ptr148 = call ptr @Expr.Ident(i64 %struct.i64147), !dbg !269
  %enum.i64149 = ptrtoint ptr %enum.ptr148 to i64, !dbg !269
  ret i64 %enum.i64149, !dbg !269

else140:                                          ; preds = %merge126
  br label %merge141, !dbg !269

merge141:                                         ; preds = %else140
  %self150 = load i64, ptr %self, align 8, !dbg !269
  %etag151 = call i64 @TokenKind.Ident(), !dbg !269
  %call152 = call i64 @Parser.check(i64 %self150, i64 %etag151), !dbg !269
  %cond153 = trunc i64 %call152 to i1, !dbg !269
  br i1 %cond153, label %then154, label %else155, !dbg !269

then154:                                          ; preds = %merge141
  %self157 = load i64, ptr %self, align 8, !dbg !270
  %call158 = call i64 @Parser.advance_lexeme(i64 %self157), !dbg !270
  %name = alloca i64, align 8, !dbg !270
  store i64 %call158, ptr %name, align 8, !dbg !270
    #dbg_declare(ptr %name, !255, !DIExpression(), !271)
  %self159 = load i64, ptr %self, align 8, !dbg !270
  %a.ptr = inttoptr i64 %self159 to ptr, !dbg !270
  %a.ptr160 = inttoptr i64 %call158 to ptr, !dbg !270
  call void @Parser.maybe_consume_expr_type_args(ptr %a.ptr, ptr %a.ptr160), !dbg !270
  %self161 = load i64, ptr %self, align 8, !dbg !270
  %etag162 = call i64 @TokenKind.LBrace(), !dbg !270
  %call163 = call i64 @Parser.check(i64 %self161, i64 %etag162), !dbg !270
  %and.l = trunc i64 %call163 to i1, !dbg !270
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !270

else155:                                          ; preds = %merge141
  br label %merge156, !dbg !272

merge156:                                         ; preds = %else155
  %self182 = load i64, ptr %self, align 8, !dbg !272
  %etag183 = call i64 @TokenKind.LParen(), !dbg !272
  %call184 = call i64 @Parser.check(i64 %self182, i64 %etag183), !dbg !272
  %cond185 = trunc i64 %call184 to i1, !dbg !272
  br i1 %cond185, label %then186, label %else187, !dbg !272

and.rhs:                                          ; preds = %then154
  %self164 = load i64, ptr %self, align 8, !dbg !270
  %a.ptr165 = inttoptr i64 %self164 to ptr, !dbg !270
  %call166 = call i1 @Parser.looks_like_struct_literal_body(ptr %a.ptr165), !dbg !270
  %p.nat = zext i1 %call166 to i64, !dbg !270
  %and.r = trunc i64 %p.nat to i1, !dbg !270
  br label %and.merge, !dbg !270

and.merge:                                        ; preds = %and.rhs, %then154
  %and = phi i64 [ 0, %then154 ], [ %p.nat, %and.rhs ], !dbg !270
  %cond167 = trunc i64 %and to i1, !dbg !270
  br i1 %cond167, label %then168, label %else169, !dbg !270

then168:                                          ; preds = %and.merge
  %self171 = load i64, ptr %self, align 8, !dbg !273
  %a.ptr172 = inttoptr i64 %self171 to ptr, !dbg !273
  %a.ptr173 = inttoptr i64 %call158 to ptr, !dbg !273
  %a.ptr174 = inttoptr i64 %call to ptr, !dbg !273
  %call175 = call i64 @Parser.parse_struct_literal(ptr %a.ptr172, ptr %a.ptr173, ptr %a.ptr174), !dbg !273
  ret i64 %call175, !dbg !273

else169:                                          ; preds = %and.merge
  br label %merge170, !dbg !273

merge170:                                         ; preds = %else169
  %struct176 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !272
  %field177 = getelementptr inbounds nuw { i64, i64 }, ptr %struct176, i32 0, i32 0, !dbg !272
  store i64 %call158, ptr %field177, align 8, !dbg !272
  %field178 = getelementptr inbounds nuw { i64, i64 }, ptr %struct176, i32 0, i32 1, !dbg !272
  store i64 %call, ptr %field178, align 8, !dbg !272
  %struct.i64179 = ptrtoint ptr %struct176 to i64, !dbg !272
  %enum.ptr180 = call ptr @Expr.Ident(i64 %struct.i64179), !dbg !272
  %enum.i64181 = ptrtoint ptr %enum.ptr180 to i64, !dbg !272
  ret i64 %enum.i64181, !dbg !272

then186:                                          ; preds = %merge156
  %self189 = load i64, ptr %self, align 8, !dbg !272
  %call190 = call i64 @Parser.advance(i64 %self189), !dbg !272
  %self191 = load i64, ptr %self, align 8, !dbg !272
  %call192 = call i64 @Parser.skip_newlines(i64 %self191), !dbg !272
  %self193 = load i64, ptr %self, align 8, !dbg !274
  %a.ptr194 = inttoptr i64 %self193 to ptr, !dbg !274
  %call195 = call ptr @Parser.parse_expr(ptr %a.ptr194), !dbg !274
  %r.nat = ptrtoint ptr %call195 to i64, !dbg !274
  %inner = alloca i64, align 8, !dbg !274
  store i64 %r.nat, ptr %inner, align 8, !dbg !274
    #dbg_declare(ptr %inner, !256, !DIExpression(), !275)
  %self196 = load i64, ptr %self, align 8, !dbg !274
  %call197 = call i64 @Parser.skip_newlines(i64 %self196), !dbg !274
  %self198 = load i64, ptr %self, align 8, !dbg !274
  %etag199 = call i64 @TokenKind.RParen(), !dbg !274
  %call200 = call i64 @Parser.expect(i64 %self198, i64 %etag199), !dbg !274
  ret i64 %r.nat, !dbg !276

else187:                                          ; preds = %merge156
  br label %merge188, !dbg !276

merge188:                                         ; preds = %else187
  %self201 = load i64, ptr %self, align 8, !dbg !276
  %etag202 = call i64 @TokenKind.LBracket(), !dbg !276
  %call203 = call i64 @Parser.check(i64 %self201, i64 %etag202), !dbg !276
  %cond204 = trunc i64 %call203 to i1, !dbg !276
  br i1 %cond204, label %then205, label %else206, !dbg !276

then205:                                          ; preds = %merge188
  %self208 = load i64, ptr %self, align 8, !dbg !277
  %a.ptr209 = inttoptr i64 %self208 to ptr, !dbg !277
  %call210 = call i64 @Parser.parse_array_literal(ptr %a.ptr209), !dbg !277
  ret i64 %call210, !dbg !277

else206:                                          ; preds = %merge188
  br label %merge207, !dbg !277

merge207:                                         ; preds = %else206
  %self211 = load i64, ptr %self, align 8, !dbg !277
  %etag212 = call i64 @TokenKind.KwIf(), !dbg !277
  %call213 = call i64 @Parser.check(i64 %self211, i64 %etag212), !dbg !277
  %cond214 = trunc i64 %call213 to i1, !dbg !277
  br i1 %cond214, label %then215, label %else216, !dbg !277

then215:                                          ; preds = %merge207
  %self218 = load i64, ptr %self, align 8, !dbg !278
  %a.ptr219 = inttoptr i64 %self218 to ptr, !dbg !278
  %call220 = call i64 @Parser.parse_if_expr(ptr %a.ptr219), !dbg !278
  ret i64 %call220, !dbg !278

else216:                                          ; preds = %merge207
  br label %merge217, !dbg !278

merge217:                                         ; preds = %else216
  %self221 = load i64, ptr %self, align 8, !dbg !278
  %etag222 = call i64 @TokenKind.KwMatch(), !dbg !278
  %call223 = call i64 @Parser.check(i64 %self221, i64 %etag222), !dbg !278
  %cond224 = trunc i64 %call223 to i1, !dbg !278
  br i1 %cond224, label %then225, label %else226, !dbg !278

then225:                                          ; preds = %merge217
  %self228 = load i64, ptr %self, align 8, !dbg !279
  %a.ptr229 = inttoptr i64 %self228 to ptr, !dbg !279
  %call230 = call i64 @Parser.parse_match_expr(ptr %a.ptr229), !dbg !279
  ret i64 %call230, !dbg !279

else226:                                          ; preds = %merge217
  br label %merge227, !dbg !279

merge227:                                         ; preds = %else226
  %self231 = load i64, ptr %self, align 8, !dbg !279
  %etag232 = call i64 @TokenKind.Pipe(), !dbg !279
  %call233 = call i64 @Parser.check(i64 %self231, i64 %etag232), !dbg !279
  %cond234 = trunc i64 %call233 to i1, !dbg !279
  br i1 %cond234, label %then235, label %else236, !dbg !279

then235:                                          ; preds = %merge227
  %self238 = load i64, ptr %self, align 8, !dbg !280
  %a.ptr239 = inttoptr i64 %self238 to ptr, !dbg !280
  %call240 = call i64 @Parser.parse_closure(ptr %a.ptr239), !dbg !280
  ret i64 %call240, !dbg !280

else236:                                          ; preds = %merge227
  br label %merge237, !dbg !280

merge237:                                         ; preds = %else236
  %self241 = load i64, ptr %self, align 8, !dbg !280
  %etag242 = call i64 @TokenKind.DotDotDot(), !dbg !280
  %call243 = call i64 @Parser.check(i64 %self241, i64 %etag242), !dbg !280
  %cond244 = trunc i64 %call243 to i1, !dbg !280
  br i1 %cond244, label %then245, label %else246, !dbg !280

then245:                                          ; preds = %merge237
  %self248 = load i64, ptr %self, align 8, !dbg !281
  %call249 = call i64 @Parser.advance_pos(i64 %self248), !dbg !281
  %spread_pos = alloca i64, align 8, !dbg !281
  store i64 %call249, ptr %spread_pos, align 8, !dbg !281
    #dbg_declare(ptr %spread_pos, !257, !DIExpression(), !282)
  %struct250 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !283
  %field251 = getelementptr inbounds nuw { i64, i64 }, ptr %struct250, i32 0, i32 0, !dbg !283
  store i64 %call249, ptr %field251, align 8, !dbg !283
  %self252 = load i64, ptr %self, align 8, !dbg !283
  %a.ptr253 = inttoptr i64 %self252 to ptr, !dbg !283
  %call254 = call ptr @Parser.parse_expr(ptr %a.ptr253), !dbg !283
  %r.nat255 = ptrtoint ptr %call254 to i64, !dbg !283
  %field256 = getelementptr inbounds nuw { i64, i64 }, ptr %struct250, i32 0, i32 1, !dbg !283
  store i64 %r.nat255, ptr %field256, align 8, !dbg !283
  %struct.i64257 = ptrtoint ptr %struct250 to i64, !dbg !283
  %enum.ptr258 = call ptr @Expr.Spread(i64 %struct.i64257), !dbg !283
  %enum.i64259 = ptrtoint ptr %enum.ptr258 to i64, !dbg !283
  ret i64 %enum.i64259, !dbg !283

else246:                                          ; preds = %merge237
  br label %merge247, !dbg !283

merge247:                                         ; preds = %else246
  %self260 = load i64, ptr %self, align 8, !dbg !283
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !283
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !283
  %call261 = call i64 @Parser.error(i64 %self260, i64 %call, i64 %concat.i64), !dbg !283
  %self262 = load i64, ptr %self, align 8, !dbg !283
  %call263 = call i64 @Parser.at_end(i64 %self262), !dbg !283
  %not.cmp = icmp eq i64 %call263, 0, !dbg !283
  %not = zext i1 %not.cmp to i64, !dbg !283
  %cond264 = trunc i64 %not to i1, !dbg !283
  br i1 %cond264, label %then265, label %else266, !dbg !283

then265:                                          ; preds = %merge247
  %self268 = load i64, ptr %self, align 8, !dbg !283
  %call269 = call i64 @Parser.advance(i64 %self268), !dbg !283
  br label %merge267, !dbg !283

else266:                                          ; preds = %merge247
  br label %merge267, !dbg !283

merge267:                                         ; preds = %else266, %then265
  %ifval = phi i64 [ %call269, %then265 ], [ 0, %else266 ], !dbg !283
  %struct270 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !284
  %field271 = getelementptr inbounds nuw { i64, i64 }, ptr %struct270, i32 0, i32 0, !dbg !284
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %field271, align 8, !dbg !284
  %field272 = getelementptr inbounds nuw { i64, i64 }, ptr %struct270, i32 0, i32 1, !dbg !284
  store i64 %call, ptr %field272, align 8, !dbg !284
  %struct.i64273 = ptrtoint ptr %struct270 to i64, !dbg !284
  %enum.ptr274 = call ptr @Expr.Ident(i64 %struct.i64273), !dbg !284
  %enum.i64275 = ptrtoint ptr %enum.ptr274 to i64, !dbg !284
  ret i64 %enum.i64275, !dbg !284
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

define void @Parser.maybe_consume_expr_type_args(ptr %0, ptr %1) !dbg !285 {
entry:
  %self = alloca ptr, align 8, !dbg !295
  store ptr %0, ptr %self, align 8, !dbg !295
  %_name = alloca ptr, align 8, !dbg !295
  store ptr %1, ptr %_name, align 8, !dbg !295
  %self1 = load i64, ptr %self, align 8, !dbg !295
  %etag = call i64 @TokenKind.Lt(), !dbg !295
  %call = call i64 @Parser.check(i64 %self1, i64 %etag), !dbg !295
  %not.cmp = icmp eq i64 %call, 0, !dbg !295
  %not = zext i1 %not.cmp to i64, !dbg !295
  %cond = trunc i64 %not to i1, !dbg !295
  br i1 %cond, label %then, label %else, !dbg !295

then:                                             ; preds = %entry
  ret void, !dbg !303

else:                                             ; preds = %entry
  br label %merge, !dbg !303

merge:                                            ; preds = %else
  %self2 = load i64, ptr %self, align 8, !dbg !304
  %xm.ptr = inttoptr i64 %self2 to ptr, !dbg !304
  %fget = call i64 @Parser.__field_get_tokens(ptr %xm.ptr), !dbg !304
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !304
  %call3 = call i64 @__token_list_len(ptr %a.ptr), !dbg !304
  %toks_len = alloca i64, align 8, !dbg !304
  store i64 %call3, ptr %toks_len, align 8, !dbg !304
    #dbg_declare(ptr %toks_len, !287, !DIExpression(), !305)
  %probe = alloca i64, align 8, !dbg !306
  %self4 = load i64, ptr %self, align 8, !dbg !306
  %xm.ptr5 = inttoptr i64 %self4 to ptr, !dbg !306
  %fget6 = call i64 @Parser.__field_get_pos(ptr %xm.ptr5), !dbg !306
  store i64 %fget6, ptr %probe, align 8, !dbg !306
    #dbg_declare(ptr %probe, !288, !DIExpression(), !307)
  %depth = alloca i64, align 8, !dbg !308
  store i64 0, ptr %depth, align 8, !dbg !308
    #dbg_declare(ptr %depth, !289, !DIExpression(), !309)
  %should_consume = alloca i64, align 8, !dbg !310
  store i64 0, ptr %should_consume, align 8, !dbg !310
    #dbg_declare(ptr %should_consume, !290, !DIExpression(), !311)
  %steps = alloca i64, align 8, !dbg !312
  store i64 0, ptr %steps, align 8, !dbg !312
    #dbg_declare(ptr %steps, !291, !DIExpression(), !313)
  br label %while.cond, !dbg !314

while.cond:                                       ; preds = %merge22, %merge
  %probe7 = load i64, ptr %probe, align 8, !dbg !314
  %lt = icmp slt i64 %probe7, %call3, !dbg !314
  %lt.i64 = zext i1 %lt to i64, !dbg !314
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !314
  br i1 %cond8, label %while.body, label %while.end, !dbg !314

while.body:                                       ; preds = %while.cond
  %steps9 = load i64, ptr %steps, align 8, !dbg !314
  %ge = icmp sge i64 %steps9, 1024, !dbg !314
  %ge.i64 = zext i1 %ge to i64, !dbg !314
  %cond10 = trunc i64 %ge.i64 to i1, !dbg !314
  br i1 %cond10, label %then11, label %else12, !dbg !314

while.end:                                        ; preds = %then150, %merge135, %then86, %merge71, %then36, %then11, %while.cond
  %should_consume162 = load i64, ptr %should_consume, align 8, !dbg !315
  %not.cmp163 = icmp eq i64 %should_consume162, 0, !dbg !315
  %not164 = zext i1 %not.cmp163 to i64, !dbg !315
  %cond165 = trunc i64 %not164 to i1, !dbg !315
  br i1 %cond165, label %then166, label %else167, !dbg !315

then11:                                           ; preds = %while.body
  br label %while.end, !dbg !316

else12:                                           ; preds = %while.body
  br label %merge13, !dbg !316

merge13:                                          ; preds = %else12, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else12 ], !dbg !316
  %self14 = load i64, ptr %self, align 8, !dbg !317
  %probe15 = load i64, ptr %probe, align 8, !dbg !317
  %a.ptr16 = inttoptr i64 %self14 to ptr, !dbg !317
  %call17 = call i64 @Parser.token_kind_at(ptr %a.ptr16, i64 %probe15), !dbg !317
  %k = alloca i64, align 8, !dbg !317
  store i64 %call17, ptr %k, align 8, !dbg !317
    #dbg_declare(ptr %k, !292, !DIExpression(), !318)
  %etag18 = call i64 @TokenKind.Lt(), !dbg !317
  %eq = icmp eq i64 %call17, %etag18, !dbg !317
  %eq.i64 = zext i1 %eq to i64, !dbg !317
  %cond19 = trunc i64 %eq.i64 to i1, !dbg !317
  br i1 %cond19, label %then20, label %else21, !dbg !317

post.break:                                       ; No predecessors!
  br label %merge13, !dbg !316

then20:                                           ; preds = %merge13
  %cur = load i64, ptr %depth, align 8, !dbg !319
  %addaug = add i64 %cur, 1, !dbg !319
  store i64 %addaug, ptr %depth, align 8, !dbg !319
  %cur23 = load i64, ptr %probe, align 8, !dbg !320
  %addaug24 = add i64 %cur23, 1, !dbg !320
  store i64 %addaug24, ptr %probe, align 8, !dbg !320
  br label %merge22, !dbg !320

else21:                                           ; preds = %merge13
  %etag25 = call i64 @TokenKind.Gt(), !dbg !320
  %eq26 = icmp eq i64 %call17, %etag25, !dbg !320
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !320
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !320
  br i1 %cond28, label %then29, label %else30, !dbg !320

merge22:                                          ; preds = %merge31, %then20
  %ifval159 = phi i64 [ 1, %then20 ], [ %ifval158, %merge31 ], !dbg !321
  %cur160 = load i64, ptr %steps, align 8, !dbg !315
  %addaug161 = add i64 %cur160, 1, !dbg !315
  store i64 %addaug161, ptr %steps, align 8, !dbg !315
  br label %while.cond, !dbg !315

then29:                                           ; preds = %else21
  %depth32 = load i64, ptr %depth, align 8, !dbg !320
  %eq33 = icmp eq i64 %depth32, 0, !dbg !320
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !320
  %cond35 = trunc i64 %eq.i6434 to i1, !dbg !320
  br i1 %cond35, label %then36, label %else37, !dbg !320

else30:                                           ; preds = %else21
  %etag75 = call i64 @TokenKind.Shr(), !dbg !322
  %eq76 = icmp eq i64 %call17, %etag75, !dbg !322
  %eq.i6477 = zext i1 %eq76 to i64, !dbg !322
  %cond78 = trunc i64 %eq.i6477 to i1, !dbg !322
  br i1 %cond78, label %then79, label %else80, !dbg !322

merge31:                                          ; preds = %merge81, %merge50
  %ifval158 = phi i64 [ %ifval74, %merge50 ], [ %ifval157, %merge81 ], !dbg !321
  br label %merge22, !dbg !321

then36:                                           ; preds = %then29
  br label %while.end, !dbg !323

else37:                                           ; preds = %then29
  br label %merge38, !dbg !323

merge38:                                          ; preds = %else37, %post.break39
  %ifval40 = phi i64 [ 0, %post.break39 ], [ 0, %else37 ], !dbg !323
  %cur41 = load i64, ptr %depth, align 8, !dbg !324
  %subaug = sub i64 %cur41, 1, !dbg !324
  store i64 %subaug, ptr %depth, align 8, !dbg !324
  %cur42 = load i64, ptr %probe, align 8, !dbg !325
  %addaug43 = add i64 %cur42, 1, !dbg !325
  store i64 %addaug43, ptr %probe, align 8, !dbg !325
  %depth44 = load i64, ptr %depth, align 8, !dbg !325
  %eq45 = icmp eq i64 %depth44, 0, !dbg !325
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !325
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !325
  br i1 %cond47, label %then48, label %else49, !dbg !325

post.break39:                                     ; No predecessors!
  br label %merge38, !dbg !323

then48:                                           ; preds = %merge38
  %self51 = load i64, ptr %self, align 8, !dbg !326
  %probe52 = load i64, ptr %probe, align 8, !dbg !326
  %a.ptr53 = inttoptr i64 %self51 to ptr, !dbg !326
  %call54 = call i64 @Parser.token_kind_at(ptr %a.ptr53, i64 %probe52), !dbg !326
  %next = alloca i64, align 8, !dbg !326
  store i64 %call54, ptr %next, align 8, !dbg !326
    #dbg_declare(ptr %next, !293, !DIExpression(), !327)
  %etag55 = call i64 @TokenKind.Dot(), !dbg !326
  %eq56 = icmp eq i64 %call54, %etag55, !dbg !326
  %eq.i6457 = zext i1 %eq56 to i64, !dbg !326
  %or.l = trunc i64 %eq.i6457 to i1, !dbg !326
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !326

else49:                                           ; preds = %merge38
  br label %merge50, !dbg !322

merge50:                                          ; preds = %else49, %post.break73
  %ifval74 = phi i64 [ 0, %post.break73 ], [ 0, %else49 ], !dbg !322
  br label %merge31, !dbg !322

or.rhs:                                           ; preds = %then48
  %etag58 = call i64 @TokenKind.LParen(), !dbg !326
  %eq59 = icmp eq i64 %call54, %etag58, !dbg !326
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !326
  br label %or.merge, !dbg !326

or.merge:                                         ; preds = %or.rhs, %then48
  %or = phi i64 [ 1, %then48 ], [ %eq.i6460, %or.rhs ], !dbg !326
  %or.l61 = trunc i64 %or to i1, !dbg !326
  br i1 %or.l61, label %or.merge63, label %or.rhs62, !dbg !326

or.rhs62:                                         ; preds = %or.merge
  %etag64 = call i64 @TokenKind.LBrace(), !dbg !326
  %eq65 = icmp eq i64 %call54, %etag64, !dbg !326
  %eq.i6466 = zext i1 %eq65 to i64, !dbg !326
  br label %or.merge63, !dbg !326

or.merge63:                                       ; preds = %or.rhs62, %or.merge
  %or67 = phi i64 [ 1, %or.merge ], [ %eq.i6466, %or.rhs62 ], !dbg !326
  %cond68 = trunc i64 %or67 to i1, !dbg !326
  br i1 %cond68, label %then69, label %else70, !dbg !326

then69:                                           ; preds = %or.merge63
  store i64 1, ptr %should_consume, align 8, !dbg !328
  br label %merge71, !dbg !328

else70:                                           ; preds = %or.merge63
  br label %merge71, !dbg !328

merge71:                                          ; preds = %else70, %then69
  %ifval72 = phi i64 [ 1, %then69 ], [ 0, %else70 ], !dbg !328
  br label %while.end, !dbg !322

post.break73:                                     ; No predecessors!
  br label %merge50, !dbg !322

then79:                                           ; preds = %else30
  %depth82 = load i64, ptr %depth, align 8, !dbg !322
  %eq83 = icmp eq i64 %depth82, 0, !dbg !322
  %eq.i6484 = zext i1 %eq83 to i64, !dbg !322
  %cond85 = trunc i64 %eq.i6484 to i1, !dbg !322
  br i1 %cond85, label %then86, label %else87, !dbg !322

else80:                                           ; preds = %else30
  %etag139 = call i64 @TokenKind.Newline(), !dbg !329
  %eq140 = icmp eq i64 %call17, %etag139, !dbg !329
  %eq.i64141 = zext i1 %eq140 to i64, !dbg !329
  %or.l142 = trunc i64 %eq.i64141 to i1, !dbg !329
  br i1 %or.l142, label %or.merge144, label %or.rhs143, !dbg !329

merge81:                                          ; preds = %merge152, %merge109
  %ifval157 = phi i64 [ %ifval138, %merge109 ], [ %ifval156, %merge152 ], !dbg !321
  br label %merge31, !dbg !321

then86:                                           ; preds = %then79
  br label %while.end, !dbg !330

else87:                                           ; preds = %then79
  br label %merge88, !dbg !330

merge88:                                          ; preds = %else87, %post.break89
  %ifval90 = phi i64 [ 0, %post.break89 ], [ 0, %else87 ], !dbg !330
  %depth91 = load i64, ptr %depth, align 8, !dbg !330
  %ge92 = icmp sge i64 %depth91, 2, !dbg !330
  %ge.i6493 = zext i1 %ge92 to i64, !dbg !330
  %cond94 = trunc i64 %ge.i6493 to i1, !dbg !330
  br i1 %cond94, label %then95, label %else96, !dbg !330

post.break89:                                     ; No predecessors!
  br label %merge88, !dbg !330

then95:                                           ; preds = %merge88
  %cur98 = load i64, ptr %depth, align 8, !dbg !331
  %subaug99 = sub i64 %cur98, 2, !dbg !331
  store i64 %subaug99, ptr %depth, align 8, !dbg !331
  br label %merge97, !dbg !331

else96:                                           ; preds = %merge88
  store i64 0, ptr %depth, align 8, !dbg !332
  br label %merge97, !dbg !332

merge97:                                          ; preds = %else96, %then95
  %ifval100 = phi i64 [ 2, %then95 ], [ 0, %else96 ], !dbg !332
  %cur101 = load i64, ptr %probe, align 8, !dbg !333
  %addaug102 = add i64 %cur101, 1, !dbg !333
  store i64 %addaug102, ptr %probe, align 8, !dbg !333
  %depth103 = load i64, ptr %depth, align 8, !dbg !333
  %eq104 = icmp eq i64 %depth103, 0, !dbg !333
  %eq.i64105 = zext i1 %eq104 to i64, !dbg !333
  %cond106 = trunc i64 %eq.i64105 to i1, !dbg !333
  br i1 %cond106, label %then107, label %else108, !dbg !333

then107:                                          ; preds = %merge97
  %self110 = load i64, ptr %self, align 8, !dbg !334
  %probe111 = load i64, ptr %probe, align 8, !dbg !334
  %a.ptr112 = inttoptr i64 %self110 to ptr, !dbg !334
  %call113 = call i64 @Parser.token_kind_at(ptr %a.ptr112, i64 %probe111), !dbg !334
  %next114 = alloca i64, align 8, !dbg !334
  store i64 %call113, ptr %next114, align 8, !dbg !334
    #dbg_declare(ptr %next114, !294, !DIExpression(), !335)
  %etag115 = call i64 @TokenKind.Dot(), !dbg !334
  %eq116 = icmp eq i64 %call113, %etag115, !dbg !334
  %eq.i64117 = zext i1 %eq116 to i64, !dbg !334
  %or.l118 = trunc i64 %eq.i64117 to i1, !dbg !334
  br i1 %or.l118, label %or.merge120, label %or.rhs119, !dbg !334

else108:                                          ; preds = %merge97
  br label %merge109, !dbg !329

merge109:                                         ; preds = %else108, %post.break137
  %ifval138 = phi i64 [ 0, %post.break137 ], [ 0, %else108 ], !dbg !329
  br label %merge81, !dbg !329

or.rhs119:                                        ; preds = %then107
  %etag121 = call i64 @TokenKind.LParen(), !dbg !334
  %eq122 = icmp eq i64 %call113, %etag121, !dbg !334
  %eq.i64123 = zext i1 %eq122 to i64, !dbg !334
  br label %or.merge120, !dbg !334

or.merge120:                                      ; preds = %or.rhs119, %then107
  %or124 = phi i64 [ 1, %then107 ], [ %eq.i64123, %or.rhs119 ], !dbg !334
  %or.l125 = trunc i64 %or124 to i1, !dbg !334
  br i1 %or.l125, label %or.merge127, label %or.rhs126, !dbg !334

or.rhs126:                                        ; preds = %or.merge120
  %etag128 = call i64 @TokenKind.LBrace(), !dbg !334
  %eq129 = icmp eq i64 %call113, %etag128, !dbg !334
  %eq.i64130 = zext i1 %eq129 to i64, !dbg !334
  br label %or.merge127, !dbg !334

or.merge127:                                      ; preds = %or.rhs126, %or.merge120
  %or131 = phi i64 [ 1, %or.merge120 ], [ %eq.i64130, %or.rhs126 ], !dbg !334
  %cond132 = trunc i64 %or131 to i1, !dbg !334
  br i1 %cond132, label %then133, label %else134, !dbg !334

then133:                                          ; preds = %or.merge127
  store i64 1, ptr %should_consume, align 8, !dbg !336
  br label %merge135, !dbg !336

else134:                                          ; preds = %or.merge127
  br label %merge135, !dbg !336

merge135:                                         ; preds = %else134, %then133
  %ifval136 = phi i64 [ 1, %then133 ], [ 0, %else134 ], !dbg !336
  br label %while.end, !dbg !329

post.break137:                                    ; No predecessors!
  br label %merge109, !dbg !329

or.rhs143:                                        ; preds = %else80
  %etag145 = call i64 @TokenKind.EOF(), !dbg !329
  %eq146 = icmp eq i64 %call17, %etag145, !dbg !329
  %eq.i64147 = zext i1 %eq146 to i64, !dbg !329
  br label %or.merge144, !dbg !329

or.merge144:                                      ; preds = %or.rhs143, %else80
  %or148 = phi i64 [ 1, %else80 ], [ %eq.i64147, %or.rhs143 ], !dbg !329
  %cond149 = trunc i64 %or148 to i1, !dbg !329
  br i1 %cond149, label %then150, label %else151, !dbg !329

then150:                                          ; preds = %or.merge144
  br label %while.end, !dbg !337

else151:                                          ; preds = %or.merge144
  %cur154 = load i64, ptr %probe, align 8, !dbg !321
  %addaug155 = add i64 %cur154, 1, !dbg !321
  store i64 %addaug155, ptr %probe, align 8, !dbg !321
  br label %merge152, !dbg !321

merge152:                                         ; preds = %else151, %post.break153
  %ifval156 = phi i64 [ 0, %post.break153 ], [ 1, %else151 ], !dbg !321
  br label %merge81, !dbg !321

post.break153:                                    ; No predecessors!
  br label %merge152, !dbg !337

then166:                                          ; preds = %while.end
  ret void, !dbg !338

else167:                                          ; preds = %while.end
  br label %merge168, !dbg !338

merge168:                                         ; preds = %else167
  store i64 0, ptr %depth, align 8, !dbg !339
  store i64 0, ptr %steps, align 8, !dbg !340
  br label %while.cond169, !dbg !341

while.cond169:                                    ; preds = %merge196, %merge168
  %self172 = load i64, ptr %self, align 8, !dbg !341
  %call173 = call i64 @Parser.at_end(i64 %self172), !dbg !341
  %not.cmp174 = icmp eq i64 %call173, 0, !dbg !341
  %not175 = zext i1 %not.cmp174 to i64, !dbg !341
  %cond176 = trunc i64 %not175 to i1, !dbg !341
  br i1 %cond176, label %while.body170, label %while.end171, !dbg !341

while.body170:                                    ; preds = %while.cond169
  %steps177 = load i64, ptr %steps, align 8, !dbg !341
  %ge178 = icmp sge i64 %steps177, 1024, !dbg !341
  %ge.i64179 = zext i1 %ge178 to i64, !dbg !341
  %cond180 = trunc i64 %ge.i64179 to i1, !dbg !341
  br i1 %cond180, label %then181, label %else182, !dbg !341

while.end171:                                     ; preds = %then260, %merge243, %then241, %then225, %then212, %then181, %while.cond169
  ret void, !dbg !342

then181:                                          ; preds = %while.body170
  %self184 = load i64, ptr %self, align 8, !dbg !341
  %self185 = load i64, ptr %self, align 8, !dbg !341
  %call186 = call i64 @Parser.cur_pos(i64 %self185), !dbg !341
  %call187 = call i64 @Parser.error(i64 %self184, i64 %call186, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [53 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !341
  br label %while.end171, !dbg !343

else182:                                          ; preds = %while.body170
  br label %merge183, !dbg !343

merge183:                                         ; preds = %else182, %post.break188
  %ifval189 = phi i64 [ 0, %post.break188 ], [ 0, %else182 ], !dbg !343
  %self190 = load i64, ptr %self, align 8, !dbg !343
  %etag191 = call i64 @TokenKind.Lt(), !dbg !343
  %call192 = call i64 @Parser.check(i64 %self190, i64 %etag191), !dbg !343
  %cond193 = trunc i64 %call192 to i1, !dbg !343
  br i1 %cond193, label %then194, label %else195, !dbg !343

post.break188:                                    ; No predecessors!
  br label %merge183, !dbg !343

then194:                                          ; preds = %merge183
  %cur197 = load i64, ptr %depth, align 8, !dbg !344
  %addaug198 = add i64 %cur197, 1, !dbg !344
  store i64 %addaug198, ptr %depth, align 8, !dbg !344
  %self199 = load i64, ptr %self, align 8, !dbg !344
  %call200 = call i64 @Parser.advance(i64 %self199), !dbg !344
  br label %merge196, !dbg !344

else195:                                          ; preds = %merge183
  %self201 = load i64, ptr %self, align 8, !dbg !344
  %etag202 = call i64 @TokenKind.Gt(), !dbg !344
  %call203 = call i64 @Parser.check(i64 %self201, i64 %etag202), !dbg !344
  %cond204 = trunc i64 %call203 to i1, !dbg !344
  br i1 %cond204, label %then205, label %else206, !dbg !344

merge196:                                         ; preds = %merge207, %then194
  %ifval269 = phi i64 [ %call200, %then194 ], [ %ifval268, %merge207 ], !dbg !345
  %cur270 = load i64, ptr %steps, align 8, !dbg !342
  %addaug271 = add i64 %cur270, 1, !dbg !342
  store i64 %addaug271, ptr %steps, align 8, !dbg !342
  br label %while.cond169, !dbg !342

then205:                                          ; preds = %else195
  %depth208 = load i64, ptr %depth, align 8, !dbg !344
  %eq209 = icmp eq i64 %depth208, 0, !dbg !344
  %eq.i64210 = zext i1 %eq209 to i64, !dbg !344
  %cond211 = trunc i64 %eq.i64210 to i1, !dbg !344
  br i1 %cond211, label %then212, label %else213, !dbg !344

else206:                                          ; preds = %else195
  %self230 = load i64, ptr %self, align 8, !dbg !346
  %etag231 = call i64 @TokenKind.Shr(), !dbg !346
  %call232 = call i64 @Parser.check(i64 %self230, i64 %etag231), !dbg !346
  %cond233 = trunc i64 %call232 to i1, !dbg !346
  br i1 %cond233, label %then234, label %else235, !dbg !346

merge207:                                         ; preds = %merge236, %merge227
  %ifval268 = phi i64 [ %ifval229, %merge227 ], [ %ifval267, %merge236 ], !dbg !345
  br label %merge196, !dbg !345

then212:                                          ; preds = %then205
  br label %while.end171, !dbg !347

else213:                                          ; preds = %then205
  br label %merge214, !dbg !347

merge214:                                         ; preds = %else213, %post.break215
  %ifval216 = phi i64 [ 0, %post.break215 ], [ 0, %else213 ], !dbg !347
  %cur217 = load i64, ptr %depth, align 8, !dbg !348
  %subaug218 = sub i64 %cur217, 1, !dbg !348
  store i64 %subaug218, ptr %depth, align 8, !dbg !348
  %self219 = load i64, ptr %self, align 8, !dbg !348
  %call220 = call i64 @Parser.advance(i64 %self219), !dbg !348
  %depth221 = load i64, ptr %depth, align 8, !dbg !348
  %eq222 = icmp eq i64 %depth221, 0, !dbg !348
  %eq.i64223 = zext i1 %eq222 to i64, !dbg !348
  %cond224 = trunc i64 %eq.i64223 to i1, !dbg !348
  br i1 %cond224, label %then225, label %else226, !dbg !348

post.break215:                                    ; No predecessors!
  br label %merge214, !dbg !347

then225:                                          ; preds = %merge214
  br label %while.end171, !dbg !346

else226:                                          ; preds = %merge214
  br label %merge227, !dbg !346

merge227:                                         ; preds = %else226, %post.break228
  %ifval229 = phi i64 [ 0, %post.break228 ], [ 0, %else226 ], !dbg !346
  br label %merge207, !dbg !346

post.break228:                                    ; No predecessors!
  br label %merge227, !dbg !346

then234:                                          ; preds = %else206
  %depth237 = load i64, ptr %depth, align 8, !dbg !346
  %eq238 = icmp eq i64 %depth237, 0, !dbg !346
  %eq.i64239 = zext i1 %eq238 to i64, !dbg !346
  %cond240 = trunc i64 %eq.i64239 to i1, !dbg !346
  br i1 %cond240, label %then241, label %else242, !dbg !346

else235:                                          ; preds = %else206
  %self249 = load i64, ptr %self, align 8, !dbg !349
  %etag250 = call i64 @TokenKind.Newline(), !dbg !349
  %call251 = call i64 @Parser.check(i64 %self249, i64 %etag250), !dbg !349
  %or.l252 = trunc i64 %call251 to i1, !dbg !349
  br i1 %or.l252, label %or.merge254, label %or.rhs253, !dbg !349

merge236:                                         ; preds = %merge262, %post.break248
  %ifval267 = phi i64 [ 0, %post.break248 ], [ %ifval266, %merge262 ], !dbg !345
  br label %merge207, !dbg !345

then241:                                          ; preds = %then234
  br label %while.end171, !dbg !350

else242:                                          ; preds = %then234
  br label %merge243, !dbg !350

merge243:                                         ; preds = %else242, %post.break244
  %ifval245 = phi i64 [ 0, %post.break244 ], [ 0, %else242 ], !dbg !350
  %self246 = load i64, ptr %self, align 8, !dbg !350
  %call247 = call i64 @Parser.advance(i64 %self246), !dbg !350
  br label %while.end171, !dbg !349

post.break244:                                    ; No predecessors!
  br label %merge243, !dbg !350

post.break248:                                    ; No predecessors!
  br label %merge236, !dbg !349

or.rhs253:                                        ; preds = %else235
  %self255 = load i64, ptr %self, align 8, !dbg !349
  %etag256 = call i64 @TokenKind.EOF(), !dbg !349
  %call257 = call i64 @Parser.check(i64 %self255, i64 %etag256), !dbg !349
  br label %or.merge254, !dbg !349

or.merge254:                                      ; preds = %or.rhs253, %else235
  %or258 = phi i64 [ 1, %else235 ], [ %call257, %or.rhs253 ], !dbg !349
  %cond259 = trunc i64 %or258 to i1, !dbg !349
  br i1 %cond259, label %then260, label %else261, !dbg !349

then260:                                          ; preds = %or.merge254
  br label %while.end171, !dbg !345

else261:                                          ; preds = %or.merge254
  %self264 = load i64, ptr %self, align 8, !dbg !345
  %call265 = call i64 @Parser.advance(i64 %self264), !dbg !345
  br label %merge262, !dbg !345

merge262:                                         ; preds = %else261, %post.break263
  %ifval266 = phi i64 [ 0, %post.break263 ], [ %call265, %else261 ], !dbg !345
  br label %merge236, !dbg !345

post.break263:                                    ; No predecessors!
  br label %merge262, !dbg !345
}

define i1 @Parser.looks_like_struct_literal_body(ptr %0) !dbg !296 {
entry:
  %self = alloca ptr, align 8, !dbg !351
  store ptr %0, ptr %self, align 8, !dbg !351
  %self1 = load i64, ptr %self, align 8, !dbg !355
  %xm.ptr = inttoptr i64 %self1 to ptr, !dbg !355
  %fget = call i64 @Parser.__field_get_tokens(ptr %xm.ptr), !dbg !355
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !355
  %call = call i64 @__token_list_len(ptr %a.ptr), !dbg !355
  %toks_len = alloca i64, align 8, !dbg !355
  store i64 %call, ptr %toks_len, align 8, !dbg !355
    #dbg_declare(ptr %toks_len, !298, !DIExpression(), !356)
  %i = alloca i64, align 8, !dbg !357
  %self2 = load i64, ptr %self, align 8, !dbg !357
  %xm.ptr3 = inttoptr i64 %self2 to ptr, !dbg !357
  %fget4 = call i64 @Parser.__field_get_pos(ptr %xm.ptr3), !dbg !357
  %add = add i64 %fget4, 1, !dbg !357
  store i64 %add, ptr %i, align 8, !dbg !357
    #dbg_declare(ptr %i, !299, !DIExpression(), !358)
  %steps = alloca i64, align 8, !dbg !359
  store i64 0, ptr %steps, align 8, !dbg !359
    #dbg_declare(ptr %steps, !300, !DIExpression(), !360)
  br label %while.cond, !dbg !361

while.cond:                                       ; preds = %merge, %entry
  %i5 = load i64, ptr %i, align 8, !dbg !361
  %lt = icmp slt i64 %i5, %call, !dbg !361
  %lt.i64 = zext i1 %lt to i64, !dbg !361
  %and.l = trunc i64 %lt.i64 to i1, !dbg !361
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !361

while.body:                                       ; preds = %and.merge
  %steps10 = load i64, ptr %steps, align 8, !dbg !361
  %ge = icmp sge i64 %steps10, 256, !dbg !361
  %ge.i64 = zext i1 %ge to i64, !dbg !361
  %cond11 = trunc i64 %ge.i64 to i1, !dbg !361
  br i1 %cond11, label %then, label %else, !dbg !361

while.end:                                        ; preds = %and.merge
  %i14 = load i64, ptr %i, align 8, !dbg !362
  %ge15 = icmp sge i64 %i14, %call, !dbg !362
  %ge.i6416 = zext i1 %ge15 to i64, !dbg !362
  %cond17 = trunc i64 %ge.i6416 to i1, !dbg !362
  br i1 %cond17, label %then18, label %else19, !dbg !362

and.rhs:                                          ; preds = %while.cond
  %self6 = load i64, ptr %self, align 8, !dbg !361
  %i7 = load i64, ptr %i, align 8, !dbg !361
  %a.ptr8 = inttoptr i64 %self6 to ptr, !dbg !361
  %call9 = call i64 @Parser.token_kind_at(ptr %a.ptr8, i64 %i7), !dbg !361
  %etag = call i64 @TokenKind.Newline(), !dbg !361
  %eq = icmp eq i64 %call9, %etag, !dbg !361
  %eq.i64 = zext i1 %eq to i64, !dbg !361
  %and.r = trunc i64 %eq.i64 to i1, !dbg !361
  br label %and.merge, !dbg !361

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %eq.i64, %and.rhs ], !dbg !361
  %cond = trunc i64 %and to i1, !dbg !361
  br i1 %cond, label %while.body, label %while.end, !dbg !361

then:                                             ; preds = %while.body
  ret i1 false, !dbg !363

else:                                             ; preds = %while.body
  br label %merge, !dbg !363

merge:                                            ; preds = %else
  %cur = load i64, ptr %i, align 8, !dbg !364
  %addaug = add i64 %cur, 1, !dbg !364
  store i64 %addaug, ptr %i, align 8, !dbg !364
  %cur12 = load i64, ptr %steps, align 8, !dbg !362
  %addaug13 = add i64 %cur12, 1, !dbg !362
  store i64 %addaug13, ptr %steps, align 8, !dbg !362
  br label %while.cond, !dbg !362

then18:                                           ; preds = %while.end
  ret i1 false, !dbg !365

else19:                                           ; preds = %while.end
  br label %merge20, !dbg !365

merge20:                                          ; preds = %else19
  %self21 = load i64, ptr %self, align 8, !dbg !366
  %i22 = load i64, ptr %i, align 8, !dbg !366
  %a.ptr23 = inttoptr i64 %self21 to ptr, !dbg !366
  %call24 = call i64 @Parser.token_kind_at(ptr %a.ptr23, i64 %i22), !dbg !366
  %k0 = alloca i64, align 8, !dbg !366
  store i64 %call24, ptr %k0, align 8, !dbg !366
    #dbg_declare(ptr %k0, !301, !DIExpression(), !367)
  %etag25 = call i64 @TokenKind.DotDotDot(), !dbg !366
  %eq26 = icmp eq i64 %call24, %etag25, !dbg !366
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !366
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !366
  br i1 %cond28, label %then29, label %else30, !dbg !366

then29:                                           ; preds = %merge20
  ret i1 true, !dbg !368

else30:                                           ; preds = %merge20
  br label %merge31, !dbg !368

merge31:                                          ; preds = %else30
  %etag32 = call i64 @TokenKind.Ident(), !dbg !368
  %eq33 = icmp eq i64 %call24, %etag32, !dbg !368
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !368
  %cond35 = trunc i64 %eq.i6434 to i1, !dbg !368
  br i1 %cond35, label %then36, label %else37, !dbg !368

then36:                                           ; preds = %merge31
  %j = alloca i64, align 8, !dbg !369
  %i39 = load i64, ptr %i, align 8, !dbg !369
  %add40 = add i64 %i39, 1, !dbg !369
  store i64 %add40, ptr %j, align 8, !dbg !369
    #dbg_declare(ptr %j, !302, !DIExpression(), !370)
  store i64 0, ptr %steps, align 8, !dbg !371
  br label %while.cond41, !dbg !372

else37:                                           ; preds = %merge31
  br label %merge38, !dbg !373

merge38:                                          ; preds = %else37, %merge89
  %ifval = phi i64 [ 0, %merge89 ], [ 0, %else37 ], !dbg !373
  ret i1 false, !dbg !295

while.cond41:                                     ; preds = %merge66, %then36
  %j44 = load i64, ptr %j, align 8, !dbg !372
  %lt45 = icmp slt i64 %j44, %call, !dbg !372
  %lt.i6446 = zext i1 %lt45 to i64, !dbg !372
  %and.l47 = trunc i64 %lt.i6446 to i1, !dbg !372
  br i1 %and.l47, label %and.rhs48, label %and.merge49, !dbg !372

while.body42:                                     ; preds = %and.merge49
  %steps60 = load i64, ptr %steps, align 8, !dbg !372
  %ge61 = icmp sge i64 %steps60, 256, !dbg !372
  %ge.i6462 = zext i1 %ge61 to i64, !dbg !372
  %cond63 = trunc i64 %ge.i6462 to i1, !dbg !372
  br i1 %cond63, label %then64, label %else65, !dbg !372

while.end43:                                      ; preds = %and.merge49
  %j71 = load i64, ptr %j, align 8, !dbg !374
  %lt72 = icmp slt i64 %j71, %call, !dbg !374
  %lt.i6473 = zext i1 %lt72 to i64, !dbg !374
  %and.l74 = trunc i64 %lt.i6473 to i1, !dbg !374
  br i1 %and.l74, label %and.rhs75, label %and.merge76, !dbg !374

and.rhs48:                                        ; preds = %while.cond41
  %self50 = load i64, ptr %self, align 8, !dbg !372
  %j51 = load i64, ptr %j, align 8, !dbg !372
  %a.ptr52 = inttoptr i64 %self50 to ptr, !dbg !372
  %call53 = call i64 @Parser.token_kind_at(ptr %a.ptr52, i64 %j51), !dbg !372
  %etag54 = call i64 @TokenKind.Newline(), !dbg !372
  %eq55 = icmp eq i64 %call53, %etag54, !dbg !372
  %eq.i6456 = zext i1 %eq55 to i64, !dbg !372
  %and.r57 = trunc i64 %eq.i6456 to i1, !dbg !372
  br label %and.merge49, !dbg !372

and.merge49:                                      ; preds = %and.rhs48, %while.cond41
  %and58 = phi i64 [ 0, %while.cond41 ], [ %eq.i6456, %and.rhs48 ], !dbg !372
  %cond59 = trunc i64 %and58 to i1, !dbg !372
  br i1 %cond59, label %while.body42, label %while.end43, !dbg !372

then64:                                           ; preds = %while.body42
  ret i1 false, !dbg !375

else65:                                           ; preds = %while.body42
  br label %merge66, !dbg !375

merge66:                                          ; preds = %else65
  %cur67 = load i64, ptr %j, align 8, !dbg !376
  %addaug68 = add i64 %cur67, 1, !dbg !376
  store i64 %addaug68, ptr %j, align 8, !dbg !376
  %cur69 = load i64, ptr %steps, align 8, !dbg !374
  %addaug70 = add i64 %cur69, 1, !dbg !374
  store i64 %addaug70, ptr %steps, align 8, !dbg !374
  br label %while.cond41, !dbg !374

and.rhs75:                                        ; preds = %while.end43
  %self77 = load i64, ptr %self, align 8, !dbg !374
  %j78 = load i64, ptr %j, align 8, !dbg !374
  %a.ptr79 = inttoptr i64 %self77 to ptr, !dbg !374
  %call80 = call i64 @Parser.token_kind_at(ptr %a.ptr79, i64 %j78), !dbg !374
  %etag81 = call i64 @TokenKind.Colon(), !dbg !374
  %eq82 = icmp eq i64 %call80, %etag81, !dbg !374
  %eq.i6483 = zext i1 %eq82 to i64, !dbg !374
  %and.r84 = trunc i64 %eq.i6483 to i1, !dbg !374
  br label %and.merge76, !dbg !374

and.merge76:                                      ; preds = %and.rhs75, %while.end43
  %and85 = phi i64 [ 0, %while.end43 ], [ %eq.i6483, %and.rhs75 ], !dbg !374
  %cond86 = trunc i64 %and85 to i1, !dbg !374
  br i1 %cond86, label %then87, label %else88, !dbg !374

then87:                                           ; preds = %and.merge76
  ret i1 true, !dbg !373

else88:                                           ; preds = %and.merge76
  br label %merge89, !dbg !373

merge89:                                          ; preds = %else88
  br label %merge38, !dbg !373
}

define i64 @Parser.parse_struct_literal(ptr %0, ptr %1, i64 %2) !dbg !377 {
entry:
  %self = alloca ptr, align 8, !dbg !386
  store ptr %0, ptr %self, align 8, !dbg !386
  %name = alloca ptr, align 8, !dbg !386
  store ptr %1, ptr %name, align 8, !dbg !386
  %name_pos = alloca i64, align 8, !dbg !386
  store i64 %2, ptr %name_pos, align 8, !dbg !386
  %self1 = load i64, ptr %self, align 8, !dbg !388
  %etag = call i64 @TokenKind.LBrace(), !dbg !388
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !388
  %lb = alloca i64, align 8, !dbg !388
  store i64 %call, ptr %lb, align 8, !dbg !388
    #dbg_declare(ptr %lb, !379, !DIExpression(), !389)
  %self2 = load i64, ptr %self, align 8, !dbg !388
  %call3 = call i64 @Parser.skip_newlines(i64 %self2), !dbg !388
  %fields = alloca i64, align 8, !dbg !390
  %call4 = call i64 @List.new(), !dbg !390
  store i64 %call4, ptr %fields, align 8, !dbg !390
    #dbg_declare(ptr %fields, !380, !DIExpression(), !391)
  %spread = alloca i64, align 8, !dbg !392
  %etag5 = call i64 @Option.None(), !dbg !392
  store i64 %etag5, ptr %spread, align 8, !dbg !392
    #dbg_declare(ptr %spread, !381, !DIExpression(), !393)
  %steps = alloca i64, align 8, !dbg !394
  store i64 0, ptr %steps, align 8, !dbg !394
    #dbg_declare(ptr %steps, !382, !DIExpression(), !395)
  br label %while.cond, !dbg !396

while.cond:                                       ; preds = %merge66, %entry
  %self6 = load i64, ptr %self, align 8, !dbg !396
  %etag7 = call i64 @TokenKind.RBrace(), !dbg !396
  %call8 = call i64 @Parser.check(i64 %self6, i64 %etag7), !dbg !396
  %not.cmp = icmp eq i64 %call8, 0, !dbg !396
  %not = zext i1 %not.cmp to i64, !dbg !396
  %and.l = trunc i64 %not to i1, !dbg !396
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !396

while.body:                                       ; preds = %and.merge
  %steps13 = load i64, ptr %steps, align 8, !dbg !396
  %ge = icmp sge i64 %steps13, 2048, !dbg !396
  %ge.i64 = zext i1 %ge to i64, !dbg !396
  %cond14 = trunc i64 %ge.i64 to i1, !dbg !396
  br i1 %cond14, label %then, label %else, !dbg !396

while.end:                                        ; preds = %then25, %then, %and.merge
  %self72 = load i64, ptr %self, align 8, !dbg !397
  %etag73 = call i64 @TokenKind.RBrace(), !dbg !397
  %call74 = call i64 @Parser.expect_pos(i64 %self72, i64 %etag73), !dbg !397
  %rb = alloca i64, align 8, !dbg !397
  store i64 %call74, ptr %rb, align 8, !dbg !397
    #dbg_declare(ptr %rb, !385, !DIExpression(), !398)
  %struct75 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !399
  %name76 = load ptr, ptr %name, align 8, !dbg !399
  %v.i64 = ptrtoint ptr %name76 to i64, !dbg !399
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct75, i32 0, i32 0, !dbg !399
  store i64 %v.i64, ptr %field77, align 8, !dbg !399
  %name_pos78 = load i64, ptr %name_pos, align 8, !dbg !399
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct75, i32 0, i32 1, !dbg !399
  store i64 %name_pos78, ptr %field79, align 8, !dbg !399
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct75, i32 0, i32 2, !dbg !399
  store i64 %call, ptr %field80, align 8, !dbg !399
  %fields81 = load i64, ptr %fields, align 8, !dbg !399
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct75, i32 0, i32 3, !dbg !399
  store i64 %fields81, ptr %field82, align 8, !dbg !399
  %spread83 = load i64, ptr %spread, align 8, !dbg !399
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct75, i32 0, i32 4, !dbg !399
  store i64 %spread83, ptr %field84, align 8, !dbg !399
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct75, i32 0, i32 5, !dbg !399
  store i64 %call74, ptr %field85, align 8, !dbg !399
  %struct.i6486 = ptrtoint ptr %struct75 to i64, !dbg !399
  %enum.ptr = call ptr @Expr.StructLiteral(i64 %struct.i6486), !dbg !399
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !399
  ret i64 %enum.i64, !dbg !399

and.rhs:                                          ; preds = %while.cond
  %self9 = load i64, ptr %self, align 8, !dbg !396
  %call10 = call i64 @Parser.at_end(i64 %self9), !dbg !396
  %not.cmp11 = icmp eq i64 %call10, 0, !dbg !396
  %not12 = zext i1 %not.cmp11 to i64, !dbg !396
  %and.r = trunc i64 %not12 to i1, !dbg !396
  br label %and.merge, !dbg !396

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not12, %and.rhs ], !dbg !396
  %cond = trunc i64 %and to i1, !dbg !396
  br i1 %cond, label %while.body, label %while.end, !dbg !396

then:                                             ; preds = %while.body
  %self15 = load i64, ptr %self, align 8, !dbg !396
  %self16 = load i64, ptr %self, align 8, !dbg !396
  %call17 = call i64 @Parser.cur_pos(i64 %self16), !dbg !396
  %call18 = call i64 @Parser.error(i64 %self15, i64 %call17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !396
  br label %while.end, !dbg !400

else:                                             ; preds = %while.body
  br label %merge, !dbg !400

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !400
  %self19 = load i64, ptr %self, align 8, !dbg !400
  %call20 = call i64 @Parser.skip_newlines(i64 %self19), !dbg !400
  %self21 = load i64, ptr %self, align 8, !dbg !400
  %etag22 = call i64 @TokenKind.RBrace(), !dbg !400
  %call23 = call i64 @Parser.check(i64 %self21, i64 %etag22), !dbg !400
  %cond24 = trunc i64 %call23 to i1, !dbg !400
  br i1 %cond24, label %then25, label %else26, !dbg !400

post.break:                                       ; No predecessors!
  br label %merge, !dbg !400

then25:                                           ; preds = %merge
  br label %while.end, !dbg !401

else26:                                           ; preds = %merge
  br label %merge27, !dbg !401

merge27:                                          ; preds = %else26, %post.break28
  %ifval29 = phi i64 [ 0, %post.break28 ], [ 0, %else26 ], !dbg !401
  %self30 = load i64, ptr %self, align 8, !dbg !401
  %etag31 = call i64 @TokenKind.DotDotDot(), !dbg !401
  %call32 = call i64 @Parser.check(i64 %self30, i64 %etag31), !dbg !401
  %cond33 = trunc i64 %call32 to i1, !dbg !401
  br i1 %cond33, label %then34, label %else35, !dbg !401

post.break28:                                     ; No predecessors!
  br label %merge27, !dbg !401

then34:                                           ; preds = %merge27
  %self37 = load i64, ptr %self, align 8, !dbg !401
  %call38 = call i64 @Parser.advance(i64 %self37), !dbg !401
  %tag = call i64 @Option.Some(), !dbg !402
  %self39 = load i64, ptr %self, align 8, !dbg !402
  %a.ptr = inttoptr i64 %self39 to ptr, !dbg !402
  %call40 = call ptr @Parser.parse_expr(ptr %a.ptr), !dbg !402
  %r.nat = ptrtoint ptr %call40 to i64, !dbg !402
  %shl = shl i64 %r.nat, 8, !dbg !402
  %enum = or i64 %shl, %tag, !dbg !402
  store i64 %enum, ptr %spread, align 8, !dbg !402
  br label %merge36, !dbg !402

else35:                                           ; preds = %merge27
  %self41 = load i64, ptr %self, align 8, !dbg !403
  %call42 = call i64 @Parser.cur_pos(i64 %self41), !dbg !403
  %f_pos = alloca i64, align 8, !dbg !403
  store i64 %call42, ptr %f_pos, align 8, !dbg !403
    #dbg_declare(ptr %f_pos, !383, !DIExpression(), !404)
  %self43 = load i64, ptr %self, align 8, !dbg !405
  %etag44 = call i64 @TokenKind.Ident(), !dbg !405
  %call45 = call i64 @Parser.expect_lexeme(i64 %self43, i64 %etag44), !dbg !405
  %f_name = alloca i64, align 8, !dbg !405
  store i64 %call45, ptr %f_name, align 8, !dbg !405
    #dbg_declare(ptr %f_name, !384, !DIExpression(), !406)
  %self46 = load i64, ptr %self, align 8, !dbg !405
  %etag47 = call i64 @TokenKind.Colon(), !dbg !405
  %call48 = call i64 @Parser.expect(i64 %self46, i64 %etag47), !dbg !405
  %fields49 = load i64, ptr %fields, align 8, !dbg !405
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !405
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !405
  store i64 %call45, ptr %field, align 8, !dbg !405
  %field50 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !405
  store i64 %call42, ptr %field50, align 8, !dbg !405
  %self51 = load i64, ptr %self, align 8, !dbg !405
  %a.ptr52 = inttoptr i64 %self51 to ptr, !dbg !405
  %call53 = call ptr @Parser.parse_expr(ptr %a.ptr52), !dbg !405
  %r.nat54 = ptrtoint ptr %call53 to i64, !dbg !405
  %field55 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !405
  store i64 %r.nat54, ptr %field55, align 8, !dbg !405
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !405
  %call56 = call i64 @List.push(i64 %fields49, i64 %struct.i64), !dbg !405
  br label %merge36, !dbg !405

merge36:                                          ; preds = %else35, %then34
  %ifval57 = phi i64 [ %enum, %then34 ], [ %call56, %else35 ], !dbg !405
  %self58 = load i64, ptr %self, align 8, !dbg !405
  %call59 = call i64 @Parser.skip_newlines(i64 %self58), !dbg !405
  %self60 = load i64, ptr %self, align 8, !dbg !405
  %etag61 = call i64 @TokenKind.Comma(), !dbg !405
  %call62 = call i64 @Parser.check(i64 %self60, i64 %etag61), !dbg !405
  %cond63 = trunc i64 %call62 to i1, !dbg !405
  br i1 %cond63, label %then64, label %else65, !dbg !405

then64:                                           ; preds = %merge36
  %self67 = load i64, ptr %self, align 8, !dbg !405
  %call68 = call i64 @Parser.advance(i64 %self67), !dbg !405
  br label %merge66, !dbg !405

else65:                                           ; preds = %merge36
  br label %merge66, !dbg !405

merge66:                                          ; preds = %else65, %then64
  %ifval69 = phi i64 [ %call68, %then64 ], [ 0, %else65 ], !dbg !405
  %self70 = load i64, ptr %self, align 8, !dbg !405
  %call71 = call i64 @Parser.skip_newlines(i64 %self70), !dbg !405
  %cur = load i64, ptr %steps, align 8, !dbg !407
  %addaug = add i64 %cur, 1, !dbg !407
  store i64 %addaug, ptr %steps, align 8, !dbg !407
  br label %while.cond, !dbg !407
}

define i64 @Parser.parse_array_literal(ptr %0) !dbg !408 {
entry:
  %self = alloca ptr, align 8, !dbg !399
  store ptr %0, ptr %self, align 8, !dbg !399
  %self1 = load i64, ptr %self, align 8, !dbg !414
  %etag = call i64 @TokenKind.LBracket(), !dbg !414
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !414
  %lb = alloca i64, align 8, !dbg !414
  store i64 %call, ptr %lb, align 8, !dbg !414
    #dbg_declare(ptr %lb, !410, !DIExpression(), !415)
  %elems = alloca i64, align 8, !dbg !416
  %call2 = call i64 @List.new(), !dbg !416
  store i64 %call2, ptr %elems, align 8, !dbg !416
    #dbg_declare(ptr %elems, !411, !DIExpression(), !417)
  %self3 = load i64, ptr %self, align 8, !dbg !416
  %call4 = call i64 @Parser.skip_newlines(i64 %self3), !dbg !416
  %steps = alloca i64, align 8, !dbg !418
  store i64 0, ptr %steps, align 8, !dbg !418
    #dbg_declare(ptr %steps, !412, !DIExpression(), !419)
  br label %while.cond, !dbg !420

while.cond:                                       ; preds = %merge23, %entry
  %self5 = load i64, ptr %self, align 8, !dbg !420
  %etag6 = call i64 @TokenKind.RBracket(), !dbg !420
  %call7 = call i64 @Parser.check(i64 %self5, i64 %etag6), !dbg !420
  %not.cmp = icmp eq i64 %call7, 0, !dbg !420
  %not = zext i1 %not.cmp to i64, !dbg !420
  %and.l = trunc i64 %not to i1, !dbg !420
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !420

while.body:                                       ; preds = %and.merge
  %steps12 = load i64, ptr %steps, align 8, !dbg !420
  %ge = icmp sge i64 %steps12, 2048, !dbg !420
  %ge.i64 = zext i1 %ge to i64, !dbg !420
  %cond13 = trunc i64 %ge.i64 to i1, !dbg !420
  br i1 %cond13, label %then, label %else, !dbg !420

while.end:                                        ; preds = %then33, %then, %and.merge
  %self45 = load i64, ptr %self, align 8, !dbg !421
  %etag46 = call i64 @TokenKind.RBracket(), !dbg !421
  %call47 = call i64 @Parser.expect_pos(i64 %self45, i64 %etag46), !dbg !421
  %rb = alloca i64, align 8, !dbg !421
  store i64 %call47, ptr %rb, align 8, !dbg !421
    #dbg_declare(ptr %rb, !413, !DIExpression(), !422)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !423
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !423
  store i64 %call, ptr %field, align 8, !dbg !423
  %elems48 = load i64, ptr %elems, align 8, !dbg !423
  %field49 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !423
  store i64 %elems48, ptr %field49, align 8, !dbg !423
  %field50 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !423
  store i64 %call47, ptr %field50, align 8, !dbg !423
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !423
  %enum.ptr = call ptr @Expr.ArrayLiteral(i64 %struct.i64), !dbg !423
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !423
  ret i64 %enum.i64, !dbg !423

and.rhs:                                          ; preds = %while.cond
  %self8 = load i64, ptr %self, align 8, !dbg !420
  %call9 = call i64 @Parser.at_end(i64 %self8), !dbg !420
  %not.cmp10 = icmp eq i64 %call9, 0, !dbg !420
  %not11 = zext i1 %not.cmp10 to i64, !dbg !420
  %and.r = trunc i64 %not11 to i1, !dbg !420
  br label %and.merge, !dbg !420

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not11, %and.rhs ], !dbg !420
  %cond = trunc i64 %and to i1, !dbg !420
  br i1 %cond, label %while.body, label %while.end, !dbg !420

then:                                             ; preds = %while.body
  %self14 = load i64, ptr %self, align 8, !dbg !420
  %self15 = load i64, ptr %self, align 8, !dbg !420
  %call16 = call i64 @Parser.cur_pos(i64 %self15), !dbg !420
  %call17 = call i64 @Parser.error(i64 %self14, i64 %call16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !420
  br label %while.end, !dbg !424

else:                                             ; preds = %while.body
  br label %merge, !dbg !424

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !424
  %elems18 = load i64, ptr %elems, align 8, !dbg !424
  %call19 = call i64 @List.len(i64 %elems18), !dbg !424
  %gt = icmp sgt i64 %call19, 0, !dbg !424
  %gt.i64 = zext i1 %gt to i64, !dbg !424
  %cond20 = trunc i64 %gt.i64 to i1, !dbg !424
  br i1 %cond20, label %then21, label %else22, !dbg !424

post.break:                                       ; No predecessors!
  br label %merge, !dbg !424

then21:                                           ; preds = %merge
  %self24 = load i64, ptr %self, align 8, !dbg !424
  %etag25 = call i64 @TokenKind.Comma(), !dbg !424
  %call26 = call i64 @Parser.expect(i64 %self24, i64 %etag25), !dbg !424
  %self27 = load i64, ptr %self, align 8, !dbg !424
  %call28 = call i64 @Parser.skip_newlines(i64 %self27), !dbg !424
  %self29 = load i64, ptr %self, align 8, !dbg !424
  %etag30 = call i64 @TokenKind.RBracket(), !dbg !424
  %call31 = call i64 @Parser.check(i64 %self29, i64 %etag30), !dbg !424
  %cond32 = trunc i64 %call31 to i1, !dbg !424
  br i1 %cond32, label %then33, label %else34, !dbg !424

else22:                                           ; preds = %merge
  br label %merge23, !dbg !425

merge23:                                          ; preds = %else22, %merge35
  %ifval38 = phi i64 [ %ifval37, %merge35 ], [ 0, %else22 ], !dbg !425
  %elems39 = load i64, ptr %elems, align 8, !dbg !425
  %self40 = load i64, ptr %self, align 8, !dbg !425
  %a.ptr = inttoptr i64 %self40 to ptr, !dbg !425
  %call41 = call ptr @Parser.parse_expr(ptr %a.ptr), !dbg !425
  %r.nat = ptrtoint ptr %call41 to i64, !dbg !425
  %call42 = call i64 @List.push(i64 %elems39, i64 %r.nat), !dbg !425
  %self43 = load i64, ptr %self, align 8, !dbg !425
  %call44 = call i64 @Parser.skip_newlines(i64 %self43), !dbg !425
  %cur = load i64, ptr %steps, align 8, !dbg !426
  %addaug = add i64 %cur, 1, !dbg !426
  store i64 %addaug, ptr %steps, align 8, !dbg !426
  br label %while.cond, !dbg !426

then33:                                           ; preds = %then21
  br label %while.end, !dbg !425

else34:                                           ; preds = %then21
  br label %merge35, !dbg !425

merge35:                                          ; preds = %else34, %post.break36
  %ifval37 = phi i64 [ 0, %post.break36 ], [ 0, %else34 ], !dbg !425
  br label %merge23, !dbg !425

post.break36:                                     ; No predecessors!
  br label %merge35, !dbg !425
}

declare i64 @TokenKind.KwIf()

define i64 @Parser.parse_if_expr(ptr %0) !dbg !427 {
entry:
  %self = alloca ptr, align 8, !dbg !423
  store ptr %0, ptr %self, align 8, !dbg !423
  %self1 = load i64, ptr %self, align 8, !dbg !433
  %etag = call i64 @TokenKind.KwIf(), !dbg !433
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !433
  %if_pos = alloca i64, align 8, !dbg !433
  store i64 %call, ptr %if_pos, align 8, !dbg !433
    #dbg_declare(ptr %if_pos, !429, !DIExpression(), !434)
  %self2 = load i64, ptr %self, align 8, !dbg !435
  %a.ptr = inttoptr i64 %self2 to ptr, !dbg !435
  %call3 = call ptr @Parser.parse_expr(ptr %a.ptr), !dbg !435
  %r.nat = ptrtoint ptr %call3 to i64, !dbg !435
  %cond = alloca i64, align 8, !dbg !435
  store i64 %r.nat, ptr %cond, align 8, !dbg !435
    #dbg_declare(ptr %cond, !430, !DIExpression(), !436)
  %self4 = load i64, ptr %self, align 8, !dbg !435
  %call5 = call i64 @Parser.skip_newlines(i64 %self4), !dbg !435
  %self6 = load i64, ptr %self, align 8, !dbg !437
  %call7 = call i64 @Parser.parse_block(i64 %self6), !dbg !437
  %then_block = alloca i64, align 8, !dbg !437
  store i64 %call7, ptr %then_block, align 8, !dbg !437
    #dbg_declare(ptr %then_block, !431, !DIExpression(), !438)
  %else_branch = alloca i64, align 8, !dbg !439
  %etag8 = call i64 @Option.None(), !dbg !439
  store i64 %etag8, ptr %else_branch, align 8, !dbg !439
    #dbg_declare(ptr %else_branch, !432, !DIExpression(), !440)
  %self9 = load i64, ptr %self, align 8, !dbg !439
  %call10 = call i64 @Parser.skip_newlines(i64 %self9), !dbg !439
  %self11 = load i64, ptr %self, align 8, !dbg !439
  %etag12 = call i64 @TokenKind.KwElse(), !dbg !439
  %call13 = call i64 @Parser.check(i64 %self11, i64 %etag12), !dbg !439
  %cond14 = trunc i64 %call13 to i1, !dbg !439
  br i1 %cond14, label %then, label %else, !dbg !439

then:                                             ; preds = %entry
  %self15 = load i64, ptr %self, align 8, !dbg !439
  %call16 = call i64 @Parser.advance(i64 %self15), !dbg !439
  %self17 = load i64, ptr %self, align 8, !dbg !439
  %call18 = call i64 @Parser.skip_newlines(i64 %self17), !dbg !439
  %self19 = load i64, ptr %self, align 8, !dbg !439
  %etag20 = call i64 @TokenKind.KwIf(), !dbg !439
  %call21 = call i64 @Parser.check(i64 %self19, i64 %etag20), !dbg !439
  %cond22 = trunc i64 %call21 to i1, !dbg !439
  br i1 %cond22, label %then23, label %else24, !dbg !439

else:                                             ; preds = %entry
  br label %merge, !dbg !441

merge:                                            ; preds = %else, %merge25
  %ifval35 = phi i64 [ %ifval, %merge25 ], [ 0, %else ], !dbg !441
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !442
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !442
  store i64 %call, ptr %field, align 8, !dbg !442
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !442
  store i64 %r.nat, ptr %field36, align 8, !dbg !442
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !442
  store i64 %call7, ptr %field37, align 8, !dbg !442
  %else_branch38 = load i64, ptr %else_branch, align 8, !dbg !442
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !442
  store i64 %else_branch38, ptr %field39, align 8, !dbg !442
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !442
  %enum.ptr40 = call ptr @Expr.If(i64 %struct.i64), !dbg !442
  %enum.i6441 = ptrtoint ptr %enum.ptr40 to i64, !dbg !442
  ret i64 %enum.i6441, !dbg !442

then23:                                           ; preds = %then
  %tag = call i64 @Option.Some(), !dbg !443
  %self26 = load i64, ptr %self, align 8, !dbg !443
  %a.ptr27 = inttoptr i64 %self26 to ptr, !dbg !443
  %call28 = call ptr @Parser.parse_if_expr(ptr %a.ptr27), !dbg !443
  %r.nat29 = ptrtoint ptr %call28 to i64, !dbg !443
  %shl = shl i64 %r.nat29, 8, !dbg !443
  %enum = or i64 %shl, %tag, !dbg !443
  store i64 %enum, ptr %else_branch, align 8, !dbg !443
  br label %merge25, !dbg !443

else24:                                           ; preds = %then
  %tag30 = call i64 @Option.Some(), !dbg !441
  %self31 = load i64, ptr %self, align 8, !dbg !441
  %call32 = call i64 @Parser.parse_block(i64 %self31), !dbg !441
  %enum.ptr = call ptr @Expr.Block(i64 %call32), !dbg !441
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !441
  %shl33 = shl i64 %enum.i64, 8, !dbg !441
  %enum34 = or i64 %shl33, %tag30, !dbg !441
  store i64 %enum34, ptr %else_branch, align 8, !dbg !441
  br label %merge25, !dbg !441

merge25:                                          ; preds = %else24, %then23
  %ifval = phi i64 [ %enum, %then23 ], [ %enum34, %else24 ], !dbg !441
  br label %merge, !dbg !441
}

declare i64 @TokenKind.KwMatch()

define i64 @Parser.parse_match_expr(ptr %0) !dbg !444 {
entry:
  %self = alloca ptr, align 8, !dbg !442
  store ptr %0, ptr %self, align 8, !dbg !442
  %self1 = load i64, ptr %self, align 8, !dbg !456
  %etag = call i64 @TokenKind.KwMatch(), !dbg !456
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !456
  %match_pos = alloca i64, align 8, !dbg !456
  store i64 %call, ptr %match_pos, align 8, !dbg !456
    #dbg_declare(ptr %match_pos, !446, !DIExpression(), !457)
  %self2 = load i64, ptr %self, align 8, !dbg !458
  %a.ptr = inttoptr i64 %self2 to ptr, !dbg !458
  %call3 = call ptr @Parser.parse_expr(ptr %a.ptr), !dbg !458
  %r.nat = ptrtoint ptr %call3 to i64, !dbg !458
  %subject = alloca i64, align 8, !dbg !458
  store i64 %r.nat, ptr %subject, align 8, !dbg !458
    #dbg_declare(ptr %subject, !447, !DIExpression(), !459)
  %self4 = load i64, ptr %self, align 8, !dbg !458
  %call5 = call i64 @Parser.skip_newlines(i64 %self4), !dbg !458
  %self6 = load i64, ptr %self, align 8, !dbg !458
  %etag7 = call i64 @TokenKind.LBrace(), !dbg !458
  %call8 = call i64 @Parser.expect(i64 %self6, i64 %etag7), !dbg !458
  %self9 = load i64, ptr %self, align 8, !dbg !458
  %call10 = call i64 @Parser.skip_newlines(i64 %self9), !dbg !458
  %arms = alloca i64, align 8, !dbg !460
  %call11 = call i64 @List.new(), !dbg !460
  store i64 %call11, ptr %arms, align 8, !dbg !460
    #dbg_declare(ptr %arms, !448, !DIExpression(), !461)
  %arm_steps = alloca i64, align 8, !dbg !462
  store i64 0, ptr %arm_steps, align 8, !dbg !462
    #dbg_declare(ptr %arm_steps, !449, !DIExpression(), !463)
  br label %while.cond, !dbg !464

while.cond:                                       ; preds = %merge142, %entry
  %self12 = load i64, ptr %self, align 8, !dbg !464
  %etag13 = call i64 @TokenKind.RBrace(), !dbg !464
  %call14 = call i64 @Parser.check(i64 %self12, i64 %etag13), !dbg !464
  %not.cmp = icmp eq i64 %call14, 0, !dbg !464
  %not = zext i1 %not.cmp to i64, !dbg !464
  %and.l = trunc i64 %not to i1, !dbg !464
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !464

while.body:                                       ; preds = %and.merge
  %arm_steps19 = load i64, ptr %arm_steps, align 8, !dbg !464
  %ge = icmp sge i64 %arm_steps19, 4096, !dbg !464
  %ge.i64 = zext i1 %ge to i64, !dbg !464
  %cond20 = trunc i64 %ge.i64 to i1, !dbg !464
  br i1 %cond20, label %then, label %else, !dbg !464

while.end:                                        ; preds = %then32, %then, %and.merge
  %self159 = load i64, ptr %self, align 8, !dbg !465
  %etag160 = call i64 @TokenKind.RBrace(), !dbg !465
  %call161 = call i64 @Parser.expect(i64 %self159, i64 %etag160), !dbg !465
  %struct162 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !466
  %field163 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct162, i32 0, i32 0, !dbg !466
  store i64 %call, ptr %field163, align 8, !dbg !466
  %field164 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct162, i32 0, i32 1, !dbg !466
  store i64 %r.nat, ptr %field164, align 8, !dbg !466
  %arms165 = load i64, ptr %arms, align 8, !dbg !466
  %field166 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct162, i32 0, i32 2, !dbg !466
  store i64 %arms165, ptr %field166, align 8, !dbg !466
  %struct.i64167 = ptrtoint ptr %struct162 to i64, !dbg !466
  %enum.ptr168 = call ptr @Expr.Match(i64 %struct.i64167), !dbg !466
  %enum.i64169 = ptrtoint ptr %enum.ptr168 to i64, !dbg !466
  ret i64 %enum.i64169, !dbg !466

and.rhs:                                          ; preds = %while.cond
  %self15 = load i64, ptr %self, align 8, !dbg !464
  %call16 = call i64 @Parser.at_end(i64 %self15), !dbg !464
  %not.cmp17 = icmp eq i64 %call16, 0, !dbg !464
  %not18 = zext i1 %not.cmp17 to i64, !dbg !464
  %and.r = trunc i64 %not18 to i1, !dbg !464
  br label %and.merge, !dbg !464

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not18, %and.rhs ], !dbg !464
  %cond = trunc i64 %and to i1, !dbg !464
  br i1 %cond, label %while.body, label %while.end, !dbg !464

then:                                             ; preds = %while.body
  %self21 = load i64, ptr %self, align 8, !dbg !464
  %self22 = load i64, ptr %self, align 8, !dbg !464
  %call23 = call i64 @Parser.cur_pos(i64 %self22), !dbg !464
  %call24 = call i64 @Parser.error(i64 %self21, i64 %call23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !464
  br label %while.end, !dbg !467

else:                                             ; preds = %while.body
  br label %merge, !dbg !467

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !467
  %self25 = load i64, ptr %self, align 8, !dbg !468
  %xm.ptr = inttoptr i64 %self25 to ptr, !dbg !468
  %fget = call i64 @Parser.__field_get_pos(ptr %xm.ptr), !dbg !468
  %before = alloca i64, align 8, !dbg !468
  store i64 %fget, ptr %before, align 8, !dbg !468
    #dbg_declare(ptr %before, !450, !DIExpression(), !469)
  %self26 = load i64, ptr %self, align 8, !dbg !468
  %call27 = call i64 @Parser.skip_newlines(i64 %self26), !dbg !468
  %self28 = load i64, ptr %self, align 8, !dbg !468
  %etag29 = call i64 @TokenKind.RBrace(), !dbg !468
  %call30 = call i64 @Parser.check(i64 %self28, i64 %etag29), !dbg !468
  %cond31 = trunc i64 %call30 to i1, !dbg !468
  br i1 %cond31, label %then32, label %else33, !dbg !468

post.break:                                       ; No predecessors!
  br label %merge, !dbg !467

then32:                                           ; preds = %merge
  br label %while.end, !dbg !470

else33:                                           ; preds = %merge
  br label %merge34, !dbg !470

merge34:                                          ; preds = %else33, %post.break35
  %ifval36 = phi i64 [ 0, %post.break35 ], [ 0, %else33 ], !dbg !470
  %self37 = load i64, ptr %self, align 8, !dbg !471
  %call38 = call i64 @Parser.parse_pattern(i64 %self37), !dbg !471
  %pattern = alloca i64, align 8, !dbg !471
  store i64 %call38, ptr %pattern, align 8, !dbg !471
    #dbg_declare(ptr %pattern, !451, !DIExpression(), !472)
  %arrow_pos = alloca i64, align 8, !dbg !473
  %self39 = load i64, ptr %self, align 8, !dbg !473
  %call40 = call i64 @Parser.cur_pos(i64 %self39), !dbg !473
  store i64 %call40, ptr %arrow_pos, align 8, !dbg !473
    #dbg_declare(ptr %arrow_pos, !452, !DIExpression(), !474)
  %self41 = load i64, ptr %self, align 8, !dbg !473
  %etag42 = call i64 @TokenKind.FatArrow(), !dbg !473
  %call43 = call i64 @Parser.check(i64 %self41, i64 %etag42), !dbg !473
  %cond44 = trunc i64 %call43 to i1, !dbg !473
  br i1 %cond44, label %then45, label %else46, !dbg !473

post.break35:                                     ; No predecessors!
  br label %merge34, !dbg !470

then45:                                           ; preds = %merge34
  %self48 = load i64, ptr %self, align 8, !dbg !475
  %call49 = call i64 @Parser.advance_pos(i64 %self48), !dbg !475
  store i64 %call49, ptr %arrow_pos, align 8, !dbg !475
  br label %merge47, !dbg !475

else46:                                           ; preds = %merge34
  %self50 = load i64, ptr %self, align 8, !dbg !475
  %etag51 = call i64 @TokenKind.Assign(), !dbg !475
  %call52 = call i64 @Parser.check(i64 %self50, i64 %etag51), !dbg !475
  %and.l53 = trunc i64 %call52 to i1, !dbg !475
  br i1 %and.l53, label %and.rhs54, label %and.merge55, !dbg !475

merge47:                                          ; preds = %merge64, %then45
  %ifval74 = phi i64 [ %call49, %then45 ], [ %ifval73, %merge64 ], !dbg !476
  %body = alloca ptr, align 8, !dbg !477
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !477
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !477
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !477
  %self75 = load i64, ptr %self, align 8, !dbg !477
  %call76 = call i64 @Parser.cur_pos(i64 %self75), !dbg !477
  %field77 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !477
  store i64 %call76, ptr %field77, align 8, !dbg !477
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !477
  %enum.ptr = call ptr @Expr.Ident(i64 %struct.i64), !dbg !477
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !477
  store i64 %enum.i64, ptr %body, align 8, !dbg !477
    #dbg_declare(ptr %body, !453, !DIExpression(), !478)
  %consumed_newline = alloca i64, align 8, !dbg !479
  store i64 0, ptr %consumed_newline, align 8, !dbg !479
    #dbg_declare(ptr %consumed_newline, !454, !DIExpression(), !480)
  %self78 = load i64, ptr %self, align 8, !dbg !479
  %etag79 = call i64 @TokenKind.LBrace(), !dbg !479
  %call80 = call i64 @Parser.check(i64 %self78, i64 %etag79), !dbg !479
  %cond81 = trunc i64 %call80 to i1, !dbg !479
  br i1 %cond81, label %then82, label %else83, !dbg !479

and.rhs54:                                        ; preds = %else46
  %self56 = load i64, ptr %self, align 8, !dbg !475
  %call57 = call i64 @Parser.peek_kind(i64 %self56), !dbg !475
  %etag58 = call i64 @TokenKind.Gt(), !dbg !475
  %eq = icmp eq i64 %call57, %etag58, !dbg !475
  %eq.i64 = zext i1 %eq to i64, !dbg !475
  %and.r59 = trunc i64 %eq.i64 to i1, !dbg !475
  br label %and.merge55, !dbg !475

and.merge55:                                      ; preds = %and.rhs54, %else46
  %and60 = phi i64 [ 0, %else46 ], [ %eq.i64, %and.rhs54 ], !dbg !475
  %cond61 = trunc i64 %and60 to i1, !dbg !475
  br i1 %cond61, label %then62, label %else63, !dbg !475

then62:                                           ; preds = %and.merge55
  %self65 = load i64, ptr %self, align 8, !dbg !481
  %call66 = call i64 @Parser.advance_pos(i64 %self65), !dbg !481
  store i64 %call66, ptr %arrow_pos, align 8, !dbg !481
  %self67 = load i64, ptr %self, align 8, !dbg !481
  %etag68 = call i64 @TokenKind.Gt(), !dbg !481
  %call69 = call i64 @Parser.expect(i64 %self67, i64 %etag68), !dbg !481
  br label %merge64, !dbg !481

else63:                                           ; preds = %and.merge55
  %self70 = load i64, ptr %self, align 8, !dbg !476
  %etag71 = call i64 @TokenKind.FatArrow(), !dbg !476
  %call72 = call i64 @Parser.expect_pos(i64 %self70, i64 %etag71), !dbg !476
  store i64 %call72, ptr %arrow_pos, align 8, !dbg !476
  br label %merge64, !dbg !476

merge64:                                          ; preds = %else63, %then62
  %ifval73 = phi i64 [ %call69, %then62 ], [ %call72, %else63 ], !dbg !476
  br label %merge47, !dbg !476

then82:                                           ; preds = %merge47
  %self85 = load i64, ptr %self, align 8, !dbg !482
  %call86 = call i64 @Parser.parse_block(i64 %self85), !dbg !482
  %enum.ptr87 = call ptr @Expr.Block(i64 %call86), !dbg !482
  %enum.i6488 = ptrtoint ptr %enum.ptr87 to i64, !dbg !482
  store i64 %enum.i6488, ptr %body, align 8, !dbg !482
  br label %merge84, !dbg !482

else83:                                           ; preds = %merge47
  %self89 = load i64, ptr %self, align 8, !dbg !482
  %etag90 = call i64 @TokenKind.KwReturn(), !dbg !482
  %call91 = call i64 @Parser.check(i64 %self89, i64 %etag90), !dbg !482
  %cond92 = trunc i64 %call91 to i1, !dbg !482
  br i1 %cond92, label %then93, label %else94, !dbg !482

merge84:                                          ; preds = %merge95, %then82
  %ifval116 = phi i64 [ %enum.i6488, %then82 ], [ %ifval115, %merge95 ], !dbg !483
  %arms117 = load i64, ptr %arms, align 8, !dbg !483
  %struct118 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !483
  %field119 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct118, i32 0, i32 0, !dbg !483
  store i64 %call38, ptr %field119, align 8, !dbg !483
  %arrow_pos120 = load i64, ptr %arrow_pos, align 8, !dbg !483
  %field121 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct118, i32 0, i32 1, !dbg !483
  store i64 %arrow_pos120, ptr %field121, align 8, !dbg !483
  %body122 = load ptr, ptr %body, align 8, !dbg !483
  %v.i64 = ptrtoint ptr %body122 to i64, !dbg !483
  %field123 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct118, i32 0, i32 2, !dbg !483
  store i64 %v.i64, ptr %field123, align 8, !dbg !483
  %struct.i64124 = ptrtoint ptr %struct118 to i64, !dbg !483
  %call125 = call i64 @List.push(i64 %arms117, i64 %struct.i64124), !dbg !483
  %consumed_newline126 = load i64, ptr %consumed_newline, align 8, !dbg !483
  %not.cmp127 = icmp eq i64 %consumed_newline126, 0, !dbg !483
  %not128 = zext i1 %not.cmp127 to i64, !dbg !483
  %cond129 = trunc i64 %not128 to i1, !dbg !483
  br i1 %cond129, label %then130, label %else131, !dbg !483

then93:                                           ; preds = %else83
  %stmts = alloca i64, align 8, !dbg !484
  %call96 = call i64 @List.new(), !dbg !484
  store i64 %call96, ptr %stmts, align 8, !dbg !484
    #dbg_declare(ptr %stmts, !455, !DIExpression(), !485)
  %stmts97 = load i64, ptr %stmts, align 8, !dbg !484
  %self98 = load i64, ptr %self, align 8, !dbg !484
  %call99 = call i64 @Parser.parse_return_stmt(i64 %self98), !dbg !484
  %call100 = call i64 @List.push(i64 %stmts97, i64 %call99), !dbg !484
  %struct101 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !486
  %stmts102 = load i64, ptr %stmts, align 8, !dbg !486
  %field103 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct101, i32 0, i32 0, !dbg !486
  store i64 %stmts102, ptr %field103, align 8, !dbg !486
  %arrow_pos104 = load i64, ptr %arrow_pos, align 8, !dbg !486
  %field105 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct101, i32 0, i32 1, !dbg !486
  store i64 %arrow_pos104, ptr %field105, align 8, !dbg !486
  %arrow_pos106 = load i64, ptr %arrow_pos, align 8, !dbg !486
  %field107 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct101, i32 0, i32 2, !dbg !486
  store i64 %arrow_pos106, ptr %field107, align 8, !dbg !486
  %struct.i64108 = ptrtoint ptr %struct101 to i64, !dbg !486
  %enum.ptr109 = call ptr @Expr.Block(i64 %struct.i64108), !dbg !486
  %enum.i64110 = ptrtoint ptr %enum.ptr109 to i64, !dbg !486
  store i64 %enum.i64110, ptr %body, align 8, !dbg !486
  store i64 1, ptr %consumed_newline, align 8, !dbg !487
  br label %merge95, !dbg !487

else94:                                           ; preds = %else83
  %self111 = load i64, ptr %self, align 8, !dbg !483
  %a.ptr112 = inttoptr i64 %self111 to ptr, !dbg !483
  %call113 = call ptr @Parser.parse_expr(ptr %a.ptr112), !dbg !483
  %r.nat114 = ptrtoint ptr %call113 to i64, !dbg !483
  store i64 %r.nat114, ptr %body, align 8, !dbg !483
  br label %merge95, !dbg !483

merge95:                                          ; preds = %else94, %then93
  %ifval115 = phi i64 [ 1, %then93 ], [ %r.nat114, %else94 ], !dbg !483
  br label %merge84, !dbg !483

then130:                                          ; preds = %merge84
  %self133 = load i64, ptr %self, align 8, !dbg !483
  %call134 = call i64 @Parser.expect_newline(i64 %self133), !dbg !483
  br label %merge132, !dbg !483

else131:                                          ; preds = %merge84
  br label %merge132, !dbg !483

merge132:                                         ; preds = %else131, %then130
  %ifval135 = phi i64 [ %call134, %then130 ], [ 0, %else131 ], !dbg !483
  %self136 = load i64, ptr %self, align 8, !dbg !483
  %xm.ptr137 = inttoptr i64 %self136 to ptr, !dbg !483
  %fget138 = call i64 @Parser.__field_get_pos(ptr %xm.ptr137), !dbg !483
  %le = icmp sle i64 %fget138, %fget, !dbg !483
  %le.i64 = zext i1 %le to i64, !dbg !483
  %cond139 = trunc i64 %le.i64 to i1, !dbg !483
  br i1 %cond139, label %then140, label %else141, !dbg !483

then140:                                          ; preds = %merge132
  %self143 = load i64, ptr %self, align 8, !dbg !483
  %self144 = load i64, ptr %self, align 8, !dbg !483
  %call145 = call i64 @Parser.cur_pos(i64 %self144), !dbg !483
  %call146 = call i64 @Parser.error(i64 %self143, i64 %call145, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !483
  %self147 = load i64, ptr %self, align 8, !dbg !483
  %call148 = call i64 @Parser.at_end(i64 %self147), !dbg !483
  %not.cmp149 = icmp eq i64 %call148, 0, !dbg !483
  %not150 = zext i1 %not.cmp149 to i64, !dbg !483
  %cond151 = trunc i64 %not150 to i1, !dbg !483
  br i1 %cond151, label %then152, label %else153, !dbg !483

else141:                                          ; preds = %merge132
  br label %merge142, !dbg !483

merge142:                                         ; preds = %else141, %merge154
  %ifval158 = phi i64 [ %ifval157, %merge154 ], [ 0, %else141 ], !dbg !483
  %cur = load i64, ptr %arm_steps, align 8, !dbg !465
  %addaug = add i64 %cur, 1, !dbg !465
  store i64 %addaug, ptr %arm_steps, align 8, !dbg !465
  br label %while.cond, !dbg !465

then152:                                          ; preds = %then140
  %self155 = load i64, ptr %self, align 8, !dbg !483
  %call156 = call i64 @Parser.advance(i64 %self155), !dbg !483
  br label %merge154, !dbg !483

else153:                                          ; preds = %then140
  br label %merge154, !dbg !483

merge154:                                         ; preds = %else153, %then152
  %ifval157 = phi i64 [ %call156, %then152 ], [ 0, %else153 ], !dbg !483
  br label %merge142, !dbg !483
}

define i64 @Parser.parse_closure(ptr %0) !dbg !488 {
entry:
  %self = alloca ptr, align 8, !dbg !466
  store ptr %0, ptr %self, align 8, !dbg !466
  %self1 = load i64, ptr %self, align 8, !dbg !496
  %etag = call i64 @TokenKind.Pipe(), !dbg !496
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !496
  %pipe_pos = alloca i64, align 8, !dbg !496
  store i64 %call, ptr %pipe_pos, align 8, !dbg !496
    #dbg_declare(ptr %pipe_pos, !490, !DIExpression(), !497)
  %params = alloca i64, align 8, !dbg !498
  %call2 = call i64 @List.new(), !dbg !498
  store i64 %call2, ptr %params, align 8, !dbg !498
    #dbg_declare(ptr %params, !491, !DIExpression(), !499)
  %steps = alloca i64, align 8, !dbg !500
  store i64 0, ptr %steps, align 8, !dbg !500
    #dbg_declare(ptr %steps, !492, !DIExpression(), !501)
  br label %while.cond, !dbg !502

while.cond:                                       ; preds = %merge49, %entry
  %self3 = load i64, ptr %self, align 8, !dbg !502
  %etag4 = call i64 @TokenKind.Pipe(), !dbg !502
  %call5 = call i64 @Parser.check(i64 %self3, i64 %etag4), !dbg !502
  %not.cmp = icmp eq i64 %call5, 0, !dbg !502
  %not = zext i1 %not.cmp to i64, !dbg !502
  %and.l = trunc i64 %not to i1, !dbg !502
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !502

while.body:                                       ; preds = %and.merge
  %steps10 = load i64, ptr %steps, align 8, !dbg !502
  %ge = icmp sge i64 %steps10, 1024, !dbg !502
  %ge.i64 = zext i1 %ge to i64, !dbg !502
  %cond11 = trunc i64 %ge.i64 to i1, !dbg !502
  br i1 %cond11, label %then, label %else, !dbg !502

while.end:                                        ; preds = %then31, %then, %and.merge
  %self62 = load i64, ptr %self, align 8, !dbg !503
  %etag63 = call i64 @TokenKind.Pipe(), !dbg !503
  %call64 = call i64 @Parser.expect(i64 %self62, i64 %etag63), !dbg !503
  %struct65 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !504
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 0, !dbg !504
  store i64 %call, ptr %field66, align 8, !dbg !504
  %params67 = load i64, ptr %params, align 8, !dbg !504
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 1, !dbg !504
  store i64 %params67, ptr %field68, align 8, !dbg !504
  %etag69 = call i64 @Option.None(), !dbg !504
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 2, !dbg !504
  store i64 %etag69, ptr %field70, align 8, !dbg !504
  %self71 = load i64, ptr %self, align 8, !dbg !504
  %a.ptr = inttoptr i64 %self71 to ptr, !dbg !504
  %call72 = call ptr @Parser.parse_expr(ptr %a.ptr), !dbg !504
  %r.nat = ptrtoint ptr %call72 to i64, !dbg !504
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 3, !dbg !504
  store i64 %r.nat, ptr %field73, align 8, !dbg !504
  %struct.i6474 = ptrtoint ptr %struct65 to i64, !dbg !504
  %enum.ptr = call ptr @Expr.Closure(i64 %struct.i6474), !dbg !504
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !504
  ret i64 %enum.i64, !dbg !504

and.rhs:                                          ; preds = %while.cond
  %self6 = load i64, ptr %self, align 8, !dbg !502
  %call7 = call i64 @Parser.at_end(i64 %self6), !dbg !502
  %not.cmp8 = icmp eq i64 %call7, 0, !dbg !502
  %not9 = zext i1 %not.cmp8 to i64, !dbg !502
  %and.r = trunc i64 %not9 to i1, !dbg !502
  br label %and.merge, !dbg !502

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not9, %and.rhs ], !dbg !502
  %cond = trunc i64 %and to i1, !dbg !502
  br i1 %cond, label %while.body, label %while.end, !dbg !502

then:                                             ; preds = %while.body
  %self12 = load i64, ptr %self, align 8, !dbg !502
  %self13 = load i64, ptr %self, align 8, !dbg !502
  %call14 = call i64 @Parser.cur_pos(i64 %self13), !dbg !502
  %call15 = call i64 @Parser.error(i64 %self12, i64 %call14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !502
  br label %while.end, !dbg !505

else:                                             ; preds = %while.body
  br label %merge, !dbg !505

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !505
  %params16 = load i64, ptr %params, align 8, !dbg !505
  %call17 = call i64 @List.len(i64 %params16), !dbg !505
  %gt = icmp sgt i64 %call17, 0, !dbg !505
  %gt.i64 = zext i1 %gt to i64, !dbg !505
  %cond18 = trunc i64 %gt.i64 to i1, !dbg !505
  br i1 %cond18, label %then19, label %else20, !dbg !505

post.break:                                       ; No predecessors!
  br label %merge, !dbg !505

then19:                                           ; preds = %merge
  %self22 = load i64, ptr %self, align 8, !dbg !505
  %etag23 = call i64 @TokenKind.Comma(), !dbg !505
  %call24 = call i64 @Parser.expect(i64 %self22, i64 %etag23), !dbg !505
  %self25 = load i64, ptr %self, align 8, !dbg !505
  %call26 = call i64 @Parser.skip_newlines(i64 %self25), !dbg !505
  %self27 = load i64, ptr %self, align 8, !dbg !505
  %etag28 = call i64 @TokenKind.Pipe(), !dbg !505
  %call29 = call i64 @Parser.check(i64 %self27, i64 %etag28), !dbg !505
  %cond30 = trunc i64 %call29 to i1, !dbg !505
  br i1 %cond30, label %then31, label %else32, !dbg !505

else20:                                           ; preds = %merge
  br label %merge21, !dbg !506

merge21:                                          ; preds = %else20, %merge33
  %ifval36 = phi i64 [ %ifval35, %merge33 ], [ 0, %else20 ], !dbg !506
  %self37 = load i64, ptr %self, align 8, !dbg !507
  %call38 = call i64 @Parser.cur_pos(i64 %self37), !dbg !507
  %p_pos = alloca i64, align 8, !dbg !507
  store i64 %call38, ptr %p_pos, align 8, !dbg !507
    #dbg_declare(ptr %p_pos, !493, !DIExpression(), !508)
  %self39 = load i64, ptr %self, align 8, !dbg !509
  %etag40 = call i64 @TokenKind.Ident(), !dbg !509
  %call41 = call i64 @Parser.expect_lexeme(i64 %self39, i64 %etag40), !dbg !509
  %p_name = alloca i64, align 8, !dbg !509
  store i64 %call41, ptr %p_name, align 8, !dbg !509
    #dbg_declare(ptr %p_name, !494, !DIExpression(), !510)
  %p_type = alloca i64, align 8, !dbg !511
  %etag42 = call i64 @Option.None(), !dbg !511
  store i64 %etag42, ptr %p_type, align 8, !dbg !511
    #dbg_declare(ptr %p_type, !495, !DIExpression(), !512)
  %self43 = load i64, ptr %self, align 8, !dbg !511
  %etag44 = call i64 @TokenKind.Colon(), !dbg !511
  %call45 = call i64 @Parser.check(i64 %self43, i64 %etag44), !dbg !511
  %cond46 = trunc i64 %call45 to i1, !dbg !511
  br i1 %cond46, label %then47, label %else48, !dbg !511

then31:                                           ; preds = %then19
  br label %while.end, !dbg !506

else32:                                           ; preds = %then19
  br label %merge33, !dbg !506

merge33:                                          ; preds = %else32, %post.break34
  %ifval35 = phi i64 [ 0, %post.break34 ], [ 0, %else32 ], !dbg !506
  br label %merge21, !dbg !506

post.break34:                                     ; No predecessors!
  br label %merge33, !dbg !506

then47:                                           ; preds = %merge21
  %self50 = load i64, ptr %self, align 8, !dbg !511
  %call51 = call i64 @Parser.advance(i64 %self50), !dbg !511
  %tag = call i64 @Option.Some(), !dbg !513
  %self52 = load i64, ptr %self, align 8, !dbg !513
  %call53 = call i64 @Parser.parse_type(i64 %self52), !dbg !513
  %shl = shl i64 %call53, 8, !dbg !513
  %enum = or i64 %shl, %tag, !dbg !513
  store i64 %enum, ptr %p_type, align 8, !dbg !513
  br label %merge49, !dbg !513

else48:                                           ; preds = %merge21
  br label %merge49, !dbg !513

merge49:                                          ; preds = %else48, %then47
  %ifval54 = phi i64 [ %enum, %then47 ], [ 0, %else48 ], !dbg !513
  %params55 = load i64, ptr %params, align 8, !dbg !513
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !513
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !513
  store i64 %call41, ptr %field, align 8, !dbg !513
  %field56 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !513
  store i64 %call38, ptr %field56, align 8, !dbg !513
  %p_type57 = load i64, ptr %p_type, align 8, !dbg !513
  %field58 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !513
  store i64 %p_type57, ptr %field58, align 8, !dbg !513
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !513
  %call59 = call i64 @List.push(i64 %params55, i64 %struct.i64), !dbg !513
  %self60 = load i64, ptr %self, align 8, !dbg !513
  %call61 = call i64 @Parser.skip_newlines(i64 %self60), !dbg !513
  %cur = load i64, ptr %steps, align 8, !dbg !503
  %addaug = add i64 %cur, 1, !dbg !503
  store i64 %addaug, ptr %steps, align 8, !dbg !503
  br label %while.cond, !dbg !503
}

declare i64 @TokenKind.DotDotDot()

declare i64 @Expr.Spread(i64)

declare ptr @__vela_string_concat(ptr, ptr)

define i1 @Parser.is_type_like_name(ptr %0, ptr %1) !dbg !352 {
entry:
  %self = alloca ptr, align 8, !dbg !284
  store ptr %0, ptr %self, align 8, !dbg !284
  %name = alloca ptr, align 8, !dbg !284
  store ptr %1, ptr %name, align 8, !dbg !284
  %name1 = load ptr, ptr %name, align 8, !dbg !284
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !284
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !284
  %call = call i64 @strlen(ptr %a.ptr), !dbg !284
  %eq = icmp eq i64 %call, 0, !dbg !284
  %eq.i64 = zext i1 %eq to i64, !dbg !284
  %cond = trunc i64 %eq.i64 to i1, !dbg !284
  br i1 %cond, label %then, label %else, !dbg !284

then:                                             ; preds = %entry
  ret i1 false, !dbg !514

else:                                             ; preds = %entry
  br label %merge, !dbg !514

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !515
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !515
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !515
  %call5 = call i64 @byte_at(ptr %a.ptr4, i64 0), !dbg !515
  %c0 = alloca i64, align 8, !dbg !515
  store i64 %call5, ptr %c0, align 8, !dbg !515
    #dbg_declare(ptr %c0, !354, !DIExpression(), !516)
  %ge = icmp sge i64 %call5, 65, !dbg !515
  %ge.i64 = zext i1 %ge to i64, !dbg !515
  %and.l = trunc i64 %ge.i64 to i1, !dbg !515
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !515

and.rhs:                                          ; preds = %merge
  %le = icmp sle i64 %call5, 90, !dbg !515
  %le.i64 = zext i1 %le to i64, !dbg !515
  %and.r = trunc i64 %le.i64 to i1, !dbg !515
  br label %and.merge, !dbg !515

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %le.i64, %and.rhs ], !dbg !515
  %cond6 = trunc i64 %and to i1, !dbg !515
  br i1 %cond6, label %then7, label %else8, !dbg !515

then7:                                            ; preds = %and.merge
  ret i1 true, !dbg !517

else8:                                            ; preds = %and.merge
  br label %merge9, !dbg !517

merge9:                                           ; preds = %else8
  %name10 = load ptr, ptr %name, align 8, !dbg !517
  %v.i6411 = ptrtoint ptr %name10 to i64, !dbg !517
  %a.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !517
  %call13 = call i64 @strlen(ptr %a.ptr12), !dbg !517
  %ne = icmp ne i64 %call13, 6, !dbg !517
  %ne.i64 = zext i1 %ne to i64, !dbg !517
  %cond14 = trunc i64 %ne.i64 to i1, !dbg !517
  br i1 %cond14, label %then15, label %else16, !dbg !517

then15:                                           ; preds = %merge9
  ret i1 false, !dbg !518

else16:                                           ; preds = %merge9
  br label %merge17, !dbg !518

merge17:                                          ; preds = %else16
  %name18 = load ptr, ptr %name, align 8, !dbg !351
  %v.i6419 = ptrtoint ptr %name18 to i64, !dbg !351
  %a.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !351
  %call21 = call i64 @byte_at(ptr %a.ptr20, i64 0), !dbg !351
  %eq22 = icmp eq i64 %call21, 115, !dbg !351
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !351
  %and.l24 = trunc i64 %eq.i6423 to i1, !dbg !351
  br i1 %and.l24, label %and.rhs25, label %and.merge26, !dbg !351

and.rhs25:                                        ; preds = %merge17
  %name27 = load ptr, ptr %name, align 8, !dbg !351
  %v.i6428 = ptrtoint ptr %name27 to i64, !dbg !351
  %a.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !351
  %call30 = call i64 @byte_at(ptr %a.ptr29, i64 1), !dbg !351
  %eq31 = icmp eq i64 %call30, 116, !dbg !351
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !351
  %and.r33 = trunc i64 %eq.i6432 to i1, !dbg !351
  br label %and.merge26, !dbg !351

and.merge26:                                      ; preds = %and.rhs25, %merge17
  %and34 = phi i64 [ 0, %merge17 ], [ %eq.i6432, %and.rhs25 ], !dbg !351
  %and.l35 = trunc i64 %and34 to i1, !dbg !351
  br i1 %and.l35, label %and.rhs36, label %and.merge37, !dbg !351

and.rhs36:                                        ; preds = %and.merge26
  %name38 = load ptr, ptr %name, align 8, !dbg !351
  %v.i6439 = ptrtoint ptr %name38 to i64, !dbg !351
  %a.ptr40 = inttoptr i64 %v.i6439 to ptr, !dbg !351
  %call41 = call i64 @byte_at(ptr %a.ptr40, i64 2), !dbg !351
  %eq42 = icmp eq i64 %call41, 114, !dbg !351
  %eq.i6443 = zext i1 %eq42 to i64, !dbg !351
  %and.r44 = trunc i64 %eq.i6443 to i1, !dbg !351
  br label %and.merge37, !dbg !351

and.merge37:                                      ; preds = %and.rhs36, %and.merge26
  %and45 = phi i64 [ 0, %and.merge26 ], [ %eq.i6443, %and.rhs36 ], !dbg !351
  %and.l46 = trunc i64 %and45 to i1, !dbg !351
  br i1 %and.l46, label %and.rhs47, label %and.merge48, !dbg !351

and.rhs47:                                        ; preds = %and.merge37
  %name49 = load ptr, ptr %name, align 8, !dbg !351
  %v.i6450 = ptrtoint ptr %name49 to i64, !dbg !351
  %a.ptr51 = inttoptr i64 %v.i6450 to ptr, !dbg !351
  %call52 = call i64 @byte_at(ptr %a.ptr51, i64 3), !dbg !351
  %eq53 = icmp eq i64 %call52, 105, !dbg !351
  %eq.i6454 = zext i1 %eq53 to i64, !dbg !351
  %and.r55 = trunc i64 %eq.i6454 to i1, !dbg !351
  br label %and.merge48, !dbg !351

and.merge48:                                      ; preds = %and.rhs47, %and.merge37
  %and56 = phi i64 [ 0, %and.merge37 ], [ %eq.i6454, %and.rhs47 ], !dbg !351
  %and.l57 = trunc i64 %and56 to i1, !dbg !351
  br i1 %and.l57, label %and.rhs58, label %and.merge59, !dbg !351

and.rhs58:                                        ; preds = %and.merge48
  %name60 = load ptr, ptr %name, align 8, !dbg !351
  %v.i6461 = ptrtoint ptr %name60 to i64, !dbg !351
  %a.ptr62 = inttoptr i64 %v.i6461 to ptr, !dbg !351
  %call63 = call i64 @byte_at(ptr %a.ptr62, i64 4), !dbg !351
  %eq64 = icmp eq i64 %call63, 110, !dbg !351
  %eq.i6465 = zext i1 %eq64 to i64, !dbg !351
  %and.r66 = trunc i64 %eq.i6465 to i1, !dbg !351
  br label %and.merge59, !dbg !351

and.merge59:                                      ; preds = %and.rhs58, %and.merge48
  %and67 = phi i64 [ 0, %and.merge48 ], [ %eq.i6465, %and.rhs58 ], !dbg !351
  %and.l68 = trunc i64 %and67 to i1, !dbg !351
  br i1 %and.l68, label %and.rhs69, label %and.merge70, !dbg !351

and.rhs69:                                        ; preds = %and.merge59
  %name71 = load ptr, ptr %name, align 8, !dbg !351
  %v.i6472 = ptrtoint ptr %name71 to i64, !dbg !351
  %a.ptr73 = inttoptr i64 %v.i6472 to ptr, !dbg !351
  %call74 = call i64 @byte_at(ptr %a.ptr73, i64 5), !dbg !351
  %eq75 = icmp eq i64 %call74, 103, !dbg !351
  %eq.i6476 = zext i1 %eq75 to i64, !dbg !351
  %and.r77 = trunc i64 %eq.i6476 to i1, !dbg !351
  br label %and.merge70, !dbg !351

and.merge70:                                      ; preds = %and.rhs69, %and.merge59
  %and78 = phi i64 [ 0, %and.merge59 ], [ %eq.i6476, %and.rhs69 ], !dbg !351
  %r.i1 = trunc i64 %and78 to i1, !dbg !351
  ret i1 %r.i1, !dbg !351
}

declare i64 @Parser.__field_get_tokens(i64)

declare i64 @Parser.__field_get_pos(i64)

define i64 @Parser.token_kind_at(ptr %0, i64 %1) !dbg !387 {
entry:
  %self = alloca ptr, align 8, !dbg !342
  store ptr %0, ptr %self, align 8, !dbg !342
  %i = alloca i64, align 8, !dbg !342
  store i64 %1, ptr %i, align 8, !dbg !342
  %i1 = load i64, ptr %i, align 8, !dbg !342
  %self2 = load i64, ptr %self, align 8, !dbg !342
  %xm.ptr = inttoptr i64 %self2 to ptr, !dbg !342
  %fget = call i64 @Parser.__field_get_tokens(ptr %xm.ptr), !dbg !342
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !342
  %call = call i64 @__token_list_len(ptr %a.ptr), !dbg !342
  %ge = icmp sge i64 %i1, %call, !dbg !342
  %ge.i64 = zext i1 %ge to i64, !dbg !342
  %cond = trunc i64 %ge.i64 to i1, !dbg !342
  br i1 %cond, label %then, label %else, !dbg !342

then:                                             ; preds = %entry
  %etag = call i64 @TokenKind.EOF(), !dbg !519
  ret i64 %etag, !dbg !519

else:                                             ; preds = %entry
  br label %merge, !dbg !519

merge:                                            ; preds = %else
  %self3 = load i64, ptr %self, align 8, !dbg !386
  %xm.ptr4 = inttoptr i64 %self3 to ptr, !dbg !386
  %fget5 = call i64 @Parser.__field_get_tokens(ptr %xm.ptr4), !dbg !386
  %i6 = load i64, ptr %i, align 8, !dbg !386
  %a.ptr7 = inttoptr i64 %fget5 to ptr, !dbg !386
  %call8 = call i64 @__list_token_kind_at(ptr %a.ptr7, i64 %i6), !dbg !386
  ret i64 %call8, !dbg !386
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
!190 = !{!191, !192, !193, !194, !195, !196, !197, !198, !199, !200, !201, !202, !203, !204, !205}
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
!206 = !DILocation(line: 165, column: 9, scope: !189)
!207 = !DILocation(line: 165, scope: !189)
!208 = !DILocation(line: 166, column: 9, scope: !189)
!209 = !DILocation(line: 166, scope: !189)
!210 = !DILocation(line: 167, column: 9, scope: !189)
!211 = !DILocation(line: 230, column: 9, scope: !189)
!212 = !DILocation(line: 170, column: 17, scope: !189)
!213 = !DILocation(line: 173, column: 17, scope: !189)
!214 = !DILocation(line: 173, scope: !189)
!215 = !DILocation(line: 184, column: 26, scope: !189)
!216 = !DILocation(line: 226, column: 17, scope: !189)
!217 = !DILocation(line: 228, column: 19, scope: !189)
!218 = !DILocation(line: 177, column: 21, scope: !189)
!219 = !DILocation(line: 177, scope: !189)
!220 = !DILocation(line: 179, column: 21, scope: !189)
!221 = !DILocation(line: 179, scope: !189)
!222 = !DILocation(line: 181, column: 26, scope: !189)
!223 = !DILocation(line: 183, column: 21, scope: !189)
!224 = !DILocation(line: 183, scope: !189)
!225 = !DILocation(line: 187, column: 17, scope: !189)
!226 = !DILocation(line: 187, scope: !189)
!227 = !DILocation(line: 188, column: 17, scope: !189)
!228 = !DILocation(line: 188, scope: !189)
!229 = !DILocation(line: 190, column: 17, scope: !189)
!230 = !DILocation(line: 190, scope: !189)
!231 = !DILocation(line: 191, column: 17, scope: !189)
!232 = !DILocation(line: 208, column: 22, scope: !189)
!233 = !DILocation(line: 207, column: 17, scope: !189)
!234 = !DILocation(line: 207, scope: !189)
!235 = !DILocation(line: 194, column: 25, scope: !189)
!236 = !DILocation(line: 200, column: 29, scope: !189)
!237 = !DILocation(line: 205, column: 31, scope: !189)
!238 = !DILocation(line: 210, column: 17, scope: !189)
!239 = !DILocation(line: 210, scope: !189)
!240 = !DILocation(line: 211, column: 17, scope: !189)
!241 = !DILocation(line: 211, scope: !189)
!242 = !DILocation(line: 212, column: 17, scope: !189)
!243 = !DILocation(line: 212, scope: !189)
!244 = !DILocation(line: 213, column: 22, scope: !189)
!245 = !DILocation(line: 215, column: 17, scope: !189)
!246 = !DILocation(line: 215, scope: !189)
!247 = !DILocation(line: 217, column: 26, scope: !189)
!248 = !DILocation(line: 223, column: 26, scope: !189)
!249 = !DILocation(line: 219, column: 21, scope: !189)
!250 = !DILocation(line: 219, scope: !189)
!251 = !DILocation(line: 220, column: 26, scope: !189)
!252 = distinct !DISubprogram(name: "Parser.parse_primary", linkageName: "Parser.parse_primary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !253)
!253 = !{!254, !255, !256, !257}
!254 = !DILocalVariable(name: "pos", scope: !252, file: !1, line: 234, type: !9)
!255 = !DILocalVariable(name: "name", scope: !252, file: !1, line: 270, type: !9)
!256 = !DILocalVariable(name: "inner", scope: !252, file: !1, line: 280, type: !9)
!257 = !DILocalVariable(name: "spread_pos", scope: !252, file: !1, line: 298, type: !9)
!258 = !DILocation(line: 234, column: 9, scope: !252)
!259 = !DILocation(line: 234, scope: !252)
!260 = !DILocation(line: 236, column: 13, scope: !252)
!261 = !DILocation(line: 239, column: 13, scope: !252)
!262 = !DILocation(line: 242, column: 13, scope: !252)
!263 = !DILocation(line: 245, column: 13, scope: !252)
!264 = !DILocation(line: 248, column: 13, scope: !252)
!265 = !DILocation(line: 251, column: 13, scope: !252)
!266 = !DILocation(line: 255, column: 13, scope: !252)
!267 = !DILocation(line: 259, column: 13, scope: !252)
!268 = !DILocation(line: 263, column: 13, scope: !252)
!269 = !DILocation(line: 267, column: 13, scope: !252)
!270 = !DILocation(line: 270, column: 13, scope: !252)
!271 = !DILocation(line: 270, scope: !252)
!272 = !DILocation(line: 275, column: 13, scope: !252)
!273 = !DILocation(line: 273, column: 17, scope: !252)
!274 = !DILocation(line: 280, column: 13, scope: !252)
!275 = !DILocation(line: 280, scope: !252)
!276 = !DILocation(line: 283, column: 13, scope: !252)
!277 = !DILocation(line: 286, column: 13, scope: !252)
!278 = !DILocation(line: 289, column: 13, scope: !252)
!279 = !DILocation(line: 292, column: 13, scope: !252)
!280 = !DILocation(line: 295, column: 13, scope: !252)
!281 = !DILocation(line: 298, column: 13, scope: !252)
!282 = !DILocation(line: 298, scope: !252)
!283 = !DILocation(line: 299, column: 13, scope: !252)
!284 = !DILocation(line: 305, column: 9, scope: !252)
!285 = distinct !DISubprogram(name: "Parser.maybe_consume_expr_type_args", linkageName: "Parser.maybe_consume_expr_type_args", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !286)
!286 = !{!287, !288, !289, !290, !291, !292, !293, !294}
!287 = !DILocalVariable(name: "toks_len", scope: !285, file: !1, line: 362, type: !9)
!288 = !DILocalVariable(name: "probe", scope: !285, file: !1, line: 363, type: !9)
!289 = !DILocalVariable(name: "depth", scope: !285, file: !1, line: 364, type: !9)
!290 = !DILocalVariable(name: "should_consume", scope: !285, file: !1, line: 365, type: !9)
!291 = !DILocalVariable(name: "steps", scope: !285, file: !1, line: 366, type: !9)
!292 = !DILocalVariable(name: "k", scope: !285, file: !1, line: 371, type: !9)
!293 = !DILocalVariable(name: "next", scope: !285, file: !1, line: 382, type: !9)
!294 = !DILocalVariable(name: "next", scope: !285, file: !1, line: 399, type: !9)
!295 = !DILocation(line: 355, column: 9, scope: !296)
!296 = distinct !DISubprogram(name: "Parser.looks_like_struct_literal_body", linkageName: "Parser.looks_like_struct_literal_body", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !297)
!297 = !{!298, !299, !300, !301, !302}
!298 = !DILocalVariable(name: "toks_len", scope: !296, file: !1, line: 324, type: !9)
!299 = !DILocalVariable(name: "i", scope: !296, file: !1, line: 325, type: !9)
!300 = !DILocalVariable(name: "steps", scope: !296, file: !1, line: 326, type: !9)
!301 = !DILocalVariable(name: "k0", scope: !296, file: !1, line: 337, type: !9)
!302 = !DILocalVariable(name: "j", scope: !296, file: !1, line: 342, type: !9)
!303 = !DILocation(line: 360, column: 13, scope: !285)
!304 = !DILocation(line: 362, column: 9, scope: !285)
!305 = !DILocation(line: 362, scope: !285)
!306 = !DILocation(line: 363, column: 9, scope: !285)
!307 = !DILocation(line: 363, scope: !285)
!308 = !DILocation(line: 364, column: 9, scope: !285)
!309 = !DILocation(line: 364, scope: !285)
!310 = !DILocation(line: 365, column: 9, scope: !285)
!311 = !DILocation(line: 365, scope: !285)
!312 = !DILocation(line: 366, column: 9, scope: !285)
!313 = !DILocation(line: 366, scope: !285)
!314 = !DILocation(line: 367, column: 9, scope: !285)
!315 = !DILocation(line: 410, column: 19, scope: !285)
!316 = !DILocation(line: 369, column: 17, scope: !285)
!317 = !DILocation(line: 371, column: 13, scope: !285)
!318 = !DILocation(line: 371, scope: !285)
!319 = !DILocation(line: 373, column: 23, scope: !285)
!320 = !DILocation(line: 374, column: 23, scope: !285)
!321 = !DILocation(line: 408, column: 23, scope: !285)
!322 = !DILocation(line: 386, column: 21, scope: !285)
!323 = !DILocation(line: 377, column: 21, scope: !285)
!324 = !DILocation(line: 379, column: 23, scope: !285)
!325 = !DILocation(line: 380, column: 23, scope: !285)
!326 = !DILocation(line: 382, column: 21, scope: !285)
!327 = !DILocation(line: 382, scope: !285)
!328 = !DILocation(line: 384, column: 40, scope: !285)
!329 = !DILocation(line: 403, column: 21, scope: !285)
!330 = !DILocation(line: 390, column: 21, scope: !285)
!331 = !DILocation(line: 393, column: 27, scope: !285)
!332 = !DILocation(line: 395, column: 27, scope: !285)
!333 = !DILocation(line: 397, column: 23, scope: !285)
!334 = !DILocation(line: 399, column: 21, scope: !285)
!335 = !DILocation(line: 399, scope: !285)
!336 = !DILocation(line: 401, column: 40, scope: !285)
!337 = !DILocation(line: 406, column: 17, scope: !285)
!338 = !DILocation(line: 413, column: 13, scope: !285)
!339 = !DILocation(line: 416, column: 15, scope: !285)
!340 = !DILocation(line: 417, column: 15, scope: !285)
!341 = !DILocation(line: 418, column: 9, scope: !285)
!342 = !DILocation(line: 446, column: 19, scope: !285)
!343 = !DILocation(line: 421, column: 17, scope: !285)
!344 = !DILocation(line: 424, column: 23, scope: !285)
!345 = !DILocation(line: 442, column: 17, scope: !285)
!346 = !DILocation(line: 433, column: 21, scope: !285)
!347 = !DILocation(line: 428, column: 21, scope: !285)
!348 = !DILocation(line: 430, column: 23, scope: !285)
!349 = !DILocation(line: 440, column: 17, scope: !285)
!350 = !DILocation(line: 437, column: 21, scope: !285)
!351 = !DILocation(line: 320, column: 9, scope: !352)
!352 = distinct !DISubprogram(name: "Parser.is_type_like_name", linkageName: "Parser.is_type_like_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !353)
!353 = !{!354}
!354 = !DILocalVariable(name: "c0", scope: !352, file: !1, line: 312, type: !9)
!355 = !DILocation(line: 324, column: 9, scope: !296)
!356 = !DILocation(line: 324, scope: !296)
!357 = !DILocation(line: 325, column: 9, scope: !296)
!358 = !DILocation(line: 325, scope: !296)
!359 = !DILocation(line: 326, column: 9, scope: !296)
!360 = !DILocation(line: 326, scope: !296)
!361 = !DILocation(line: 327, column: 9, scope: !296)
!362 = !DILocation(line: 332, column: 19, scope: !296)
!363 = !DILocation(line: 329, column: 17, scope: !296)
!364 = !DILocation(line: 331, column: 15, scope: !296)
!365 = !DILocation(line: 335, column: 13, scope: !296)
!366 = !DILocation(line: 337, column: 9, scope: !296)
!367 = !DILocation(line: 337, scope: !296)
!368 = !DILocation(line: 339, column: 13, scope: !296)
!369 = !DILocation(line: 342, column: 13, scope: !296)
!370 = !DILocation(line: 342, scope: !296)
!371 = !DILocation(line: 343, column: 19, scope: !296)
!372 = !DILocation(line: 344, column: 13, scope: !296)
!373 = !DILocation(line: 352, column: 17, scope: !296)
!374 = !DILocation(line: 349, column: 23, scope: !296)
!375 = !DILocation(line: 346, column: 21, scope: !296)
!376 = !DILocation(line: 348, column: 19, scope: !296)
!377 = distinct !DISubprogram(name: "Parser.parse_struct_literal", linkageName: "Parser.parse_struct_literal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !378)
!378 = !{!379, !380, !381, !382, !383, !384, !385}
!379 = !DILocalVariable(name: "lb", scope: !377, file: !1, line: 458, type: !9)
!380 = !DILocalVariable(name: "fields", scope: !377, file: !1, line: 460, type: !9)
!381 = !DILocalVariable(name: "spread", scope: !377, file: !1, line: 461, type: !9)
!382 = !DILocalVariable(name: "steps", scope: !377, file: !1, line: 462, type: !9)
!383 = !DILocalVariable(name: "f_pos", scope: !377, file: !1, line: 476, type: !9)
!384 = !DILocalVariable(name: "f_name", scope: !377, file: !1, line: 477, type: !9)
!385 = !DILocalVariable(name: "rb", scope: !377, file: !1, line: 488, type: !9)
!386 = !DILocation(line: 454, column: 9, scope: !387)
!387 = distinct !DISubprogram(name: "Parser.token_kind_at", linkageName: "Parser.token_kind_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!388 = !DILocation(line: 458, column: 9, scope: !377)
!389 = !DILocation(line: 458, scope: !377)
!390 = !DILocation(line: 460, column: 9, scope: !377)
!391 = !DILocation(line: 460, scope: !377)
!392 = !DILocation(line: 461, column: 9, scope: !377)
!393 = !DILocation(line: 461, scope: !377)
!394 = !DILocation(line: 462, column: 9, scope: !377)
!395 = !DILocation(line: 462, scope: !377)
!396 = !DILocation(line: 463, column: 9, scope: !377)
!397 = !DILocation(line: 488, column: 9, scope: !377)
!398 = !DILocation(line: 488, scope: !377)
!399 = !DILocation(line: 489, column: 9, scope: !377)
!400 = !DILocation(line: 466, column: 17, scope: !377)
!401 = !DILocation(line: 470, column: 17, scope: !377)
!402 = !DILocation(line: 474, column: 24, scope: !377)
!403 = !DILocation(line: 476, column: 17, scope: !377)
!404 = !DILocation(line: 476, scope: !377)
!405 = !DILocation(line: 477, column: 17, scope: !377)
!406 = !DILocation(line: 477, scope: !377)
!407 = !DILocation(line: 486, column: 19, scope: !377)
!408 = distinct !DISubprogram(name: "Parser.parse_array_literal", linkageName: "Parser.parse_array_literal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !409)
!409 = !{!410, !411, !412, !413}
!410 = !DILocalVariable(name: "lb", scope: !408, file: !1, line: 493, type: !9)
!411 = !DILocalVariable(name: "elems", scope: !408, file: !1, line: 494, type: !9)
!412 = !DILocalVariable(name: "steps", scope: !408, file: !1, line: 496, type: !9)
!413 = !DILocalVariable(name: "rb", scope: !408, file: !1, line: 513, type: !9)
!414 = !DILocation(line: 493, column: 9, scope: !408)
!415 = !DILocation(line: 493, scope: !408)
!416 = !DILocation(line: 494, column: 9, scope: !408)
!417 = !DILocation(line: 494, scope: !408)
!418 = !DILocation(line: 496, column: 9, scope: !408)
!419 = !DILocation(line: 496, scope: !408)
!420 = !DILocation(line: 497, column: 9, scope: !408)
!421 = !DILocation(line: 513, column: 9, scope: !408)
!422 = !DILocation(line: 513, scope: !408)
!423 = !DILocation(line: 514, column: 9, scope: !408)
!424 = !DILocation(line: 500, column: 17, scope: !408)
!425 = !DILocation(line: 506, column: 21, scope: !408)
!426 = !DILocation(line: 511, column: 19, scope: !408)
!427 = distinct !DISubprogram(name: "Parser.parse_if_expr", linkageName: "Parser.parse_if_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !428)
!428 = !{!429, !430, !431, !432}
!429 = !DILocalVariable(name: "if_pos", scope: !427, file: !1, line: 518, type: !9)
!430 = !DILocalVariable(name: "cond", scope: !427, file: !1, line: 519, type: !9)
!431 = !DILocalVariable(name: "then_block", scope: !427, file: !1, line: 521, type: !9)
!432 = !DILocalVariable(name: "else_branch", scope: !427, file: !1, line: 522, type: !9)
!433 = !DILocation(line: 518, column: 9, scope: !427)
!434 = !DILocation(line: 518, scope: !427)
!435 = !DILocation(line: 519, column: 9, scope: !427)
!436 = !DILocation(line: 519, scope: !427)
!437 = !DILocation(line: 521, column: 9, scope: !427)
!438 = !DILocation(line: 521, scope: !427)
!439 = !DILocation(line: 522, column: 9, scope: !427)
!440 = !DILocation(line: 522, scope: !427)
!441 = !DILocation(line: 530, column: 29, scope: !427)
!442 = !DILocation(line: 533, column: 9, scope: !427)
!443 = !DILocation(line: 528, column: 29, scope: !427)
!444 = distinct !DISubprogram(name: "Parser.parse_match_expr", linkageName: "Parser.parse_match_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !445)
!445 = !{!446, !447, !448, !449, !450, !451, !452, !453, !454, !455}
!446 = !DILocalVariable(name: "match_pos", scope: !444, file: !1, line: 537, type: !9)
!447 = !DILocalVariable(name: "subject", scope: !444, file: !1, line: 538, type: !9)
!448 = !DILocalVariable(name: "arms", scope: !444, file: !1, line: 542, type: !9)
!449 = !DILocalVariable(name: "arm_steps", scope: !444, file: !1, line: 543, type: !9)
!450 = !DILocalVariable(name: "before", scope: !444, file: !1, line: 549, type: !9)
!451 = !DILocalVariable(name: "pattern", scope: !444, file: !1, line: 554, type: !9)
!452 = !DILocalVariable(name: "arrow_pos", scope: !444, file: !1, line: 555, type: !9)
!453 = !DILocalVariable(name: "body", scope: !444, file: !1, line: 564, type: !9)
!454 = !DILocalVariable(name: "consumed_newline", scope: !444, file: !1, line: 565, type: !9)
!455 = !DILocalVariable(name: "stmts", scope: !444, file: !1, line: 569, type: !9)
!456 = !DILocation(line: 537, column: 9, scope: !444)
!457 = !DILocation(line: 537, scope: !444)
!458 = !DILocation(line: 538, column: 9, scope: !444)
!459 = !DILocation(line: 538, scope: !444)
!460 = !DILocation(line: 542, column: 9, scope: !444)
!461 = !DILocation(line: 542, scope: !444)
!462 = !DILocation(line: 543, column: 9, scope: !444)
!463 = !DILocation(line: 543, scope: !444)
!464 = !DILocation(line: 544, column: 9, scope: !444)
!465 = !DILocation(line: 586, column: 23, scope: !444)
!466 = !DILocation(line: 589, column: 9, scope: !444)
!467 = !DILocation(line: 547, column: 17, scope: !444)
!468 = !DILocation(line: 549, column: 13, scope: !444)
!469 = !DILocation(line: 549, scope: !444)
!470 = !DILocation(line: 552, column: 17, scope: !444)
!471 = !DILocation(line: 554, column: 13, scope: !444)
!472 = !DILocation(line: 554, scope: !444)
!473 = !DILocation(line: 555, column: 13, scope: !444)
!474 = !DILocation(line: 555, scope: !444)
!475 = !DILocation(line: 557, column: 27, scope: !444)
!476 = !DILocation(line: 562, column: 27, scope: !444)
!477 = !DILocation(line: 564, column: 13, scope: !444)
!478 = !DILocation(line: 564, scope: !444)
!479 = !DILocation(line: 565, column: 13, scope: !444)
!480 = !DILocation(line: 565, scope: !444)
!481 = !DILocation(line: 559, column: 27, scope: !444)
!482 = !DILocation(line: 567, column: 22, scope: !444)
!483 = !DILocation(line: 574, column: 22, scope: !444)
!484 = !DILocation(line: 569, column: 17, scope: !444)
!485 = !DILocation(line: 569, scope: !444)
!486 = !DILocation(line: 571, column: 22, scope: !444)
!487 = !DILocation(line: 572, column: 34, scope: !444)
!488 = distinct !DISubprogram(name: "Parser.parse_closure", linkageName: "Parser.parse_closure", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !489)
!489 = !{!490, !491, !492, !493, !494, !495}
!490 = !DILocalVariable(name: "pipe_pos", scope: !488, file: !1, line: 593, type: !9)
!491 = !DILocalVariable(name: "params", scope: !488, file: !1, line: 594, type: !9)
!492 = !DILocalVariable(name: "steps", scope: !488, file: !1, line: 595, type: !9)
!493 = !DILocalVariable(name: "p_pos", scope: !488, file: !1, line: 608, type: !9)
!494 = !DILocalVariable(name: "p_name", scope: !488, file: !1, line: 609, type: !9)
!495 = !DILocalVariable(name: "p_type", scope: !488, file: !1, line: 610, type: !9)
!496 = !DILocation(line: 593, column: 9, scope: !488)
!497 = !DILocation(line: 593, scope: !488)
!498 = !DILocation(line: 594, column: 9, scope: !488)
!499 = !DILocation(line: 594, scope: !488)
!500 = !DILocation(line: 595, column: 9, scope: !488)
!501 = !DILocation(line: 595, scope: !488)
!502 = !DILocation(line: 596, column: 9, scope: !488)
!503 = !DILocation(line: 617, column: 19, scope: !488)
!504 = !DILocation(line: 620, column: 9, scope: !488)
!505 = !DILocation(line: 599, column: 17, scope: !488)
!506 = !DILocation(line: 605, column: 21, scope: !488)
!507 = !DILocation(line: 608, column: 13, scope: !488)
!508 = !DILocation(line: 608, scope: !488)
!509 = !DILocation(line: 609, column: 13, scope: !488)
!510 = !DILocation(line: 609, scope: !488)
!511 = !DILocation(line: 610, column: 13, scope: !488)
!512 = !DILocation(line: 610, scope: !488)
!513 = !DILocation(line: 613, column: 24, scope: !488)
!514 = !DILocation(line: 310, column: 13, scope: !352)
!515 = !DILocation(line: 312, column: 9, scope: !352)
!516 = !DILocation(line: 312, scope: !352)
!517 = !DILocation(line: 314, column: 13, scope: !352)
!518 = !DILocation(line: 318, column: 13, scope: !352)
!519 = !DILocation(line: 452, column: 13, scope: !387)
