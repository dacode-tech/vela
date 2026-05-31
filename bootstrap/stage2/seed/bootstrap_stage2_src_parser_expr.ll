; ModuleID = 'bootstrap/stage2/src/parser/expr.vl'
source_filename = "bootstrap/stage2/src/parser/expr.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"postfix parser exceeded step budget\00" }>
@.vstr.1 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"call argument parser exceeded step budget\00" }>
@.vstr.2 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"undefined\00" }>
@.vstr.3 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"self\00" }>
@.vstr.4 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"expected expression, got \00" }>
@.vstr.5 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.6 = internal constant <{ i64, [53 x i8] }> <{ i64 52, [53 x i8] c"expression type argument parser exceeded step budget\00" }>
@.vstr.7 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"expected type argument\00" }>
@.vstr.8 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"struct literal parser exceeded step budget\00" }>
@.vstr.9 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"array literal parser exceeded step budget\00" }>
@.vstr.10 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"match parser exceeded step budget\00" }>
@.vstr.11 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.12 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"match arm parser made no progress\00" }>
@.vstr.13 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"closure parser exceeded step budget\00" }>
@.vstr.14 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.15 = internal constant <{ i64, [49 x i8] }> <{ i64 48, [49 x i8] c"expected \22reason\22 string literal after 'unsafe('\00" }>
@.vstr.16 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"expected '{' after unsafe(\22reason\22)\00" }>

declare i64 @__list_token_kind_at(i64, i64)

declare i64 @__token_list_len(i64)

declare i64 @strlen(i64)

declare i64 @byte_at(i64, i64)

define i64 @Parser.parse_expr(i64 %0) !dbg !2 {
entry:
  %self = alloca i64, align 8
  store i64 %0, ptr %self, align 8
  %self1 = load i64, ptr %self, align 8, !dbg !5, !tbaa !6
  %call = call i64 @Parser.parse_or_expr(i64 %self1), !dbg !5
  ret i64 %call, !dbg !5
}

define i64 @Parser.parse_or_expr(i64 %0) !dbg !10 {
entry:
  %self = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %self, align 8, !dbg !5
  %left = alloca i64, align 8, !dbg !16
  %self1 = load i64, ptr %self, align 8, !dbg !16, !tbaa !6
  %call = call i64 @Parser.parse_and_expr(i64 %self1), !dbg !16
  store i64 %call, ptr %left, align 8, !dbg !16, !tbaa !6
    #dbg_declare(ptr %left, !12, !DIExpression(), !17)
  br label %while.cond, !dbg !18

while.cond:                                       ; preds = %while.body, %entry
  %self2 = load i64, ptr %self, align 8, !dbg !18, !tbaa !6
  %call3 = call i64 @Parser.check(i64 %self2, i64 31), !dbg !18
  %cond = trunc i64 %call3 to i1, !dbg !18
  br i1 %cond, label %while.body, label %while.end, !dbg !18

while.body:                                       ; preds = %while.cond
  %self4 = load i64, ptr %self, align 8, !dbg !19, !tbaa !6
  %call5 = call i64 @Parser.advance_pos(i64 %self4), !dbg !19
  %op_pos = alloca i64, align 8, !dbg !19
  store i64 %call5, ptr %op_pos, align 8, !dbg !19
    #dbg_declare(ptr %op_pos, !14, !DIExpression(), !20)
  %self6 = load i64, ptr %self, align 8, !dbg !21, !tbaa !6
  %call7 = call i64 @Parser.parse_and_expr(i64 %self6), !dbg !21
  %right = alloca i64, align 8, !dbg !21
  store i64 %call7, ptr %right, align 8, !dbg !21
    #dbg_declare(ptr %right, !15, !DIExpression(), !22)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !23
  %left8 = load i64, ptr %left, align 8, !dbg !23, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !23
  store i64 %left8, ptr %field, align 8, !dbg !23
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !23
  store i64 31, ptr %field9, align 8, !dbg !23
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !23
  store i64 %call5, ptr %field10, align 8, !dbg !23
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !23
  store i64 %call7, ptr %field11, align 8, !dbg !23
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !23
  %shl = shl i64 %struct.i64, 8, !dbg !23
  %enum = or i64 %shl, 5, !dbg !23
  store i64 %enum, ptr %left, align 8, !dbg !23, !tbaa !6
  br label %while.cond, !dbg !23

while.end:                                        ; preds = %while.cond
  %left12 = load i64, ptr %left, align 8, !dbg !24, !tbaa !6
  ret i64 %left12, !dbg !24
}

define i64 @Parser.parse_and_expr(i64 %0) !dbg !25 {
entry:
  %self = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %self, align 8, !dbg !24
  %left = alloca i64, align 8, !dbg !30
  %self1 = load i64, ptr %self, align 8, !dbg !30, !tbaa !6
  %call = call i64 @Parser.parse_comparison(i64 %self1), !dbg !30
  store i64 %call, ptr %left, align 8, !dbg !30, !tbaa !6
    #dbg_declare(ptr %left, !27, !DIExpression(), !31)
  br label %while.cond, !dbg !32

while.cond:                                       ; preds = %while.body, %entry
  %self2 = load i64, ptr %self, align 8, !dbg !32, !tbaa !6
  %call3 = call i64 @Parser.check(i64 %self2, i64 30), !dbg !32
  %cond = trunc i64 %call3 to i1, !dbg !32
  br i1 %cond, label %while.body, label %while.end, !dbg !32

while.body:                                       ; preds = %while.cond
  %self4 = load i64, ptr %self, align 8, !dbg !33, !tbaa !6
  %call5 = call i64 @Parser.advance_pos(i64 %self4), !dbg !33
  %op_pos = alloca i64, align 8, !dbg !33
  store i64 %call5, ptr %op_pos, align 8, !dbg !33
    #dbg_declare(ptr %op_pos, !28, !DIExpression(), !34)
  %self6 = load i64, ptr %self, align 8, !dbg !35, !tbaa !6
  %call7 = call i64 @Parser.parse_comparison(i64 %self6), !dbg !35
  %right = alloca i64, align 8, !dbg !35
  store i64 %call7, ptr %right, align 8, !dbg !35
    #dbg_declare(ptr %right, !29, !DIExpression(), !36)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !37
  %left8 = load i64, ptr %left, align 8, !dbg !37, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !37
  store i64 %left8, ptr %field, align 8, !dbg !37
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !37
  store i64 30, ptr %field9, align 8, !dbg !37
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !37
  store i64 %call5, ptr %field10, align 8, !dbg !37
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !37
  store i64 %call7, ptr %field11, align 8, !dbg !37
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !37
  %shl = shl i64 %struct.i64, 8, !dbg !37
  %enum = or i64 %shl, 5, !dbg !37
  store i64 %enum, ptr %left, align 8, !dbg !37, !tbaa !6
  br label %while.cond, !dbg !37

while.end:                                        ; preds = %while.cond
  %left12 = load i64, ptr %left, align 8, !dbg !38, !tbaa !6
  ret i64 %left12, !dbg !38
}

declare i64 @Parser.check(i64, i64)

declare i64 @Parser.advance_pos(i64)

declare noalias ptr @malloc(i32)

define i64 @Parser.parse_comparison(i64 %0) !dbg !39 {
entry:
  %self = alloca i64, align 8, !dbg !38
  store i64 %0, ptr %self, align 8, !dbg !38
  %self1 = load i64, ptr %self, align 8, !dbg !45, !tbaa !6
  %call = call i64 @Parser.parse_bit_or(i64 %self1), !dbg !45
  %left = alloca i64, align 8, !dbg !45
  store i64 %call, ptr %left, align 8, !dbg !45
    #dbg_declare(ptr %left, !41, !DIExpression(), !46)
  %self2 = load i64, ptr %self, align 8, !dbg !45, !tbaa !6
  %call3 = call i64 @Parser.check(i64 %self2, i64 67), !dbg !45
  %or.l = trunc i64 %call3 to i1, !dbg !45
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !45

or.rhs:                                           ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !45, !tbaa !6
  %call5 = call i64 @Parser.check(i64 %self4, i64 68), !dbg !45
  br label %or.merge, !dbg !45

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %call5, %or.rhs ], !dbg !45
  %or.l6 = trunc i64 %or to i1, !dbg !45
  br i1 %or.l6, label %or.merge8, label %or.rhs7, !dbg !45

or.rhs7:                                          ; preds = %or.merge
  %self9 = load i64, ptr %self, align 8, !dbg !45, !tbaa !6
  %call10 = call i64 @Parser.check(i64 %self9, i64 69), !dbg !45
  br label %or.merge8, !dbg !45

or.merge8:                                        ; preds = %or.rhs7, %or.merge
  %or11 = phi i64 [ 1, %or.merge ], [ %call10, %or.rhs7 ], !dbg !45
  %or.l12 = trunc i64 %or11 to i1, !dbg !45
  br i1 %or.l12, label %or.merge14, label %or.rhs13, !dbg !45

or.rhs13:                                         ; preds = %or.merge8
  %self15 = load i64, ptr %self, align 8, !dbg !45, !tbaa !6
  %call16 = call i64 @Parser.check(i64 %self15, i64 70), !dbg !45
  br label %or.merge14, !dbg !45

or.merge14:                                       ; preds = %or.rhs13, %or.merge8
  %or17 = phi i64 [ 1, %or.merge8 ], [ %call16, %or.rhs13 ], !dbg !45
  %or.l18 = trunc i64 %or17 to i1, !dbg !45
  br i1 %or.l18, label %or.merge20, label %or.rhs19, !dbg !45

or.rhs19:                                         ; preds = %or.merge14
  %self21 = load i64, ptr %self, align 8, !dbg !45, !tbaa !6
  %call22 = call i64 @Parser.check(i64 %self21, i64 71), !dbg !45
  br label %or.merge20, !dbg !45

or.merge20:                                       ; preds = %or.rhs19, %or.merge14
  %or23 = phi i64 [ 1, %or.merge14 ], [ %call22, %or.rhs19 ], !dbg !45
  %or.l24 = trunc i64 %or23 to i1, !dbg !45
  br i1 %or.l24, label %or.merge26, label %or.rhs25, !dbg !45

or.rhs25:                                         ; preds = %or.merge20
  %self27 = load i64, ptr %self, align 8, !dbg !45, !tbaa !6
  %call28 = call i64 @Parser.check(i64 %self27, i64 72), !dbg !45
  br label %or.merge26, !dbg !45

or.merge26:                                       ; preds = %or.rhs25, %or.merge20
  %or29 = phi i64 [ 1, %or.merge20 ], [ %call28, %or.rhs25 ], !dbg !45
  %cond = trunc i64 %or29 to i1, !dbg !45
  br i1 %cond, label %then, label %else, !dbg !45

then:                                             ; preds = %or.merge26
  %self30 = load i64, ptr %self, align 8, !dbg !47, !tbaa !6
  %call31 = call i64 @Parser.cur_kind(i64 %self30), !dbg !47
  %op = alloca i64, align 8, !dbg !47
  store i64 %call31, ptr %op, align 8, !dbg !47
    #dbg_declare(ptr %op, !42, !DIExpression(), !48)
  %self32 = load i64, ptr %self, align 8, !dbg !49, !tbaa !6
  %call33 = call i64 @Parser.advance_pos(i64 %self32), !dbg !49
  %op_pos = alloca i64, align 8, !dbg !49
  store i64 %call33, ptr %op_pos, align 8, !dbg !49
    #dbg_declare(ptr %op_pos, !43, !DIExpression(), !50)
  %self34 = load i64, ptr %self, align 8, !dbg !51, !tbaa !6
  %call35 = call i64 @Parser.parse_bit_or(i64 %self34), !dbg !51
  %right = alloca i64, align 8, !dbg !51
  store i64 %call35, ptr %right, align 8, !dbg !51
    #dbg_declare(ptr %right, !44, !DIExpression(), !52)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !53
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !53
  store i64 %call, ptr %field, align 8, !dbg !53
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !53
  store i64 %call31, ptr %field36, align 8, !dbg !53
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !53
  store i64 %call33, ptr %field37, align 8, !dbg !53
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !53
  store i64 %call35, ptr %field38, align 8, !dbg !53
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !53
  %shl = shl i64 %struct.i64, 8, !dbg !53
  %enum = or i64 %shl, 5, !dbg !53
  ret i64 %enum, !dbg !53

else:                                             ; preds = %or.merge26
  br label %merge, !dbg !53

merge:                                            ; preds = %else
  ret i64 %call, !dbg !54
}

define i64 @Parser.parse_bit_or(i64 %0) !dbg !55 {
entry:
  %self = alloca i64, align 8, !dbg !54
  store i64 %0, ptr %self, align 8, !dbg !54
  %left = alloca i64, align 8, !dbg !60
  %self1 = load i64, ptr %self, align 8, !dbg !60, !tbaa !6
  %call = call i64 @Parser.parse_bit_xor(i64 %self1), !dbg !60
  store i64 %call, ptr %left, align 8, !dbg !60, !tbaa !6
    #dbg_declare(ptr %left, !57, !DIExpression(), !61)
  br label %while.cond, !dbg !62

while.cond:                                       ; preds = %while.body, %entry
  %self2 = load i64, ptr %self, align 8, !dbg !62, !tbaa !6
  %call3 = call i64 @Parser.check(i64 %self2, i64 79), !dbg !62
  %cond = trunc i64 %call3 to i1, !dbg !62
  br i1 %cond, label %while.body, label %while.end, !dbg !62

while.body:                                       ; preds = %while.cond
  %self4 = load i64, ptr %self, align 8, !dbg !63, !tbaa !6
  %call5 = call i64 @Parser.advance_pos(i64 %self4), !dbg !63
  %op_pos = alloca i64, align 8, !dbg !63
  store i64 %call5, ptr %op_pos, align 8, !dbg !63
    #dbg_declare(ptr %op_pos, !58, !DIExpression(), !64)
  %self6 = load i64, ptr %self, align 8, !dbg !65, !tbaa !6
  %call7 = call i64 @Parser.parse_bit_xor(i64 %self6), !dbg !65
  %right = alloca i64, align 8, !dbg !65
  store i64 %call7, ptr %right, align 8, !dbg !65
    #dbg_declare(ptr %right, !59, !DIExpression(), !66)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !67
  %left8 = load i64, ptr %left, align 8, !dbg !67, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !67
  store i64 %left8, ptr %field, align 8, !dbg !67
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !67
  store i64 79, ptr %field9, align 8, !dbg !67
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !67
  store i64 %call5, ptr %field10, align 8, !dbg !67
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !67
  store i64 %call7, ptr %field11, align 8, !dbg !67
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !67
  %shl = shl i64 %struct.i64, 8, !dbg !67
  %enum = or i64 %shl, 5, !dbg !67
  store i64 %enum, ptr %left, align 8, !dbg !67, !tbaa !6
  br label %while.cond, !dbg !67

while.end:                                        ; preds = %while.cond
  %left12 = load i64, ptr %left, align 8, !dbg !68, !tbaa !6
  ret i64 %left12, !dbg !68
}

declare i64 @Parser.cur_kind(i64)

define i64 @Parser.parse_bit_xor(i64 %0) !dbg !69 {
entry:
  %self = alloca i64, align 8, !dbg !68
  store i64 %0, ptr %self, align 8, !dbg !68
  %left = alloca i64, align 8, !dbg !74
  %self1 = load i64, ptr %self, align 8, !dbg !74, !tbaa !6
  %call = call i64 @Parser.parse_bit_and(i64 %self1), !dbg !74
  store i64 %call, ptr %left, align 8, !dbg !74, !tbaa !6
    #dbg_declare(ptr %left, !71, !DIExpression(), !75)
  br label %while.cond, !dbg !76

while.cond:                                       ; preds = %while.body, %entry
  %self2 = load i64, ptr %self, align 8, !dbg !76, !tbaa !6
  %call3 = call i64 @Parser.check(i64 %self2, i64 80), !dbg !76
  %cond = trunc i64 %call3 to i1, !dbg !76
  br i1 %cond, label %while.body, label %while.end, !dbg !76

while.body:                                       ; preds = %while.cond
  %self4 = load i64, ptr %self, align 8, !dbg !77, !tbaa !6
  %call5 = call i64 @Parser.advance_pos(i64 %self4), !dbg !77
  %op_pos = alloca i64, align 8, !dbg !77
  store i64 %call5, ptr %op_pos, align 8, !dbg !77
    #dbg_declare(ptr %op_pos, !72, !DIExpression(), !78)
  %self6 = load i64, ptr %self, align 8, !dbg !79, !tbaa !6
  %call7 = call i64 @Parser.parse_bit_and(i64 %self6), !dbg !79
  %right = alloca i64, align 8, !dbg !79
  store i64 %call7, ptr %right, align 8, !dbg !79
    #dbg_declare(ptr %right, !73, !DIExpression(), !80)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !81
  %left8 = load i64, ptr %left, align 8, !dbg !81, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !81
  store i64 %left8, ptr %field, align 8, !dbg !81
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !81
  store i64 80, ptr %field9, align 8, !dbg !81
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !81
  store i64 %call5, ptr %field10, align 8, !dbg !81
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !81
  store i64 %call7, ptr %field11, align 8, !dbg !81
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !81
  %shl = shl i64 %struct.i64, 8, !dbg !81
  %enum = or i64 %shl, 5, !dbg !81
  store i64 %enum, ptr %left, align 8, !dbg !81, !tbaa !6
  br label %while.cond, !dbg !81

while.end:                                        ; preds = %while.cond
  %left12 = load i64, ptr %left, align 8, !dbg !82, !tbaa !6
  ret i64 %left12, !dbg !82
}

define i64 @Parser.parse_bit_and(i64 %0) !dbg !83 {
entry:
  %self = alloca i64, align 8, !dbg !82
  store i64 %0, ptr %self, align 8, !dbg !82
  %left = alloca i64, align 8, !dbg !88
  %self1 = load i64, ptr %self, align 8, !dbg !88, !tbaa !6
  %call = call i64 @Parser.parse_shift(i64 %self1), !dbg !88
  store i64 %call, ptr %left, align 8, !dbg !88, !tbaa !6
    #dbg_declare(ptr %left, !85, !DIExpression(), !89)
  br label %while.cond, !dbg !90

while.cond:                                       ; preds = %while.body, %entry
  %self2 = load i64, ptr %self, align 8, !dbg !90, !tbaa !6
  %call3 = call i64 @Parser.check(i64 %self2, i64 78), !dbg !90
  %cond = trunc i64 %call3 to i1, !dbg !90
  br i1 %cond, label %while.body, label %while.end, !dbg !90

while.body:                                       ; preds = %while.cond
  %self4 = load i64, ptr %self, align 8, !dbg !91, !tbaa !6
  %call5 = call i64 @Parser.advance_pos(i64 %self4), !dbg !91
  %op_pos = alloca i64, align 8, !dbg !91
  store i64 %call5, ptr %op_pos, align 8, !dbg !91
    #dbg_declare(ptr %op_pos, !86, !DIExpression(), !92)
  %self6 = load i64, ptr %self, align 8, !dbg !93, !tbaa !6
  %call7 = call i64 @Parser.parse_shift(i64 %self6), !dbg !93
  %right = alloca i64, align 8, !dbg !93
  store i64 %call7, ptr %right, align 8, !dbg !93
    #dbg_declare(ptr %right, !87, !DIExpression(), !94)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !95
  %left8 = load i64, ptr %left, align 8, !dbg !95, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !95
  store i64 %left8, ptr %field, align 8, !dbg !95
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !95
  store i64 78, ptr %field9, align 8, !dbg !95
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !95
  store i64 %call5, ptr %field10, align 8, !dbg !95
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !95
  store i64 %call7, ptr %field11, align 8, !dbg !95
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !95
  %shl = shl i64 %struct.i64, 8, !dbg !95
  %enum = or i64 %shl, 5, !dbg !95
  store i64 %enum, ptr %left, align 8, !dbg !95, !tbaa !6
  br label %while.cond, !dbg !95

while.end:                                        ; preds = %while.cond
  %left12 = load i64, ptr %left, align 8, !dbg !96, !tbaa !6
  ret i64 %left12, !dbg !96
}

define i64 @Parser.parse_shift(i64 %0) !dbg !97 {
entry:
  %self = alloca i64, align 8, !dbg !96
  store i64 %0, ptr %self, align 8, !dbg !96
  %left = alloca i64, align 8, !dbg !103
  %self1 = load i64, ptr %self, align 8, !dbg !103, !tbaa !6
  %call = call i64 @Parser.parse_range_expr(i64 %self1), !dbg !103
  store i64 %call, ptr %left, align 8, !dbg !103, !tbaa !6
    #dbg_declare(ptr %left, !99, !DIExpression(), !104)
  br label %while.cond, !dbg !105

while.cond:                                       ; preds = %while.body, %entry
  %self2 = load i64, ptr %self, align 8, !dbg !105, !tbaa !6
  %call3 = call i64 @Parser.check(i64 %self2, i64 82), !dbg !105
  %or.l = trunc i64 %call3 to i1, !dbg !105
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !105

while.body:                                       ; preds = %or.merge
  %self6 = load i64, ptr %self, align 8, !dbg !106, !tbaa !6
  %call7 = call i64 @Parser.cur_kind(i64 %self6), !dbg !106
  %op = alloca i64, align 8, !dbg !106
  store i64 %call7, ptr %op, align 8, !dbg !106
    #dbg_declare(ptr %op, !100, !DIExpression(), !107)
  %self8 = load i64, ptr %self, align 8, !dbg !108, !tbaa !6
  %call9 = call i64 @Parser.advance_pos(i64 %self8), !dbg !108
  %op_pos = alloca i64, align 8, !dbg !108
  store i64 %call9, ptr %op_pos, align 8, !dbg !108
    #dbg_declare(ptr %op_pos, !101, !DIExpression(), !109)
  %self10 = load i64, ptr %self, align 8, !dbg !110, !tbaa !6
  %call11 = call i64 @Parser.parse_range_expr(i64 %self10), !dbg !110
  %right = alloca i64, align 8, !dbg !110
  store i64 %call11, ptr %right, align 8, !dbg !110
    #dbg_declare(ptr %right, !102, !DIExpression(), !111)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !112
  %left12 = load i64, ptr %left, align 8, !dbg !112, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !112
  store i64 %left12, ptr %field, align 8, !dbg !112
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !112
  store i64 %call7, ptr %field13, align 8, !dbg !112
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !112
  store i64 %call9, ptr %field14, align 8, !dbg !112
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !112
  store i64 %call11, ptr %field15, align 8, !dbg !112
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !112
  %shl = shl i64 %struct.i64, 8, !dbg !112
  %enum = or i64 %shl, 5, !dbg !112
  store i64 %enum, ptr %left, align 8, !dbg !112, !tbaa !6
  br label %while.cond, !dbg !112

while.end:                                        ; preds = %or.merge
  %left16 = load i64, ptr %left, align 8, !dbg !113, !tbaa !6
  ret i64 %left16, !dbg !113

or.rhs:                                           ; preds = %while.cond
  %self4 = load i64, ptr %self, align 8, !dbg !105, !tbaa !6
  %call5 = call i64 @Parser.check(i64 %self4, i64 83), !dbg !105
  br label %or.merge, !dbg !105

or.merge:                                         ; preds = %or.rhs, %while.cond
  %or = phi i64 [ 1, %while.cond ], [ %call5, %or.rhs ], !dbg !105
  %cond = trunc i64 %or to i1, !dbg !105
  br i1 %cond, label %while.body, label %while.end, !dbg !105
}

define i64 @Parser.parse_range_expr(i64 %0) !dbg !114 {
entry:
  %self = alloca i64, align 8, !dbg !113
  store i64 %0, ptr %self, align 8, !dbg !113
  %self1 = load i64, ptr %self, align 8, !dbg !120, !tbaa !6
  %call = call i64 @Parser.parse_add_sub(i64 %self1), !dbg !120
  %left = alloca i64, align 8, !dbg !120
  store i64 %call, ptr %left, align 8, !dbg !120
    #dbg_declare(ptr %left, !116, !DIExpression(), !121)
  %self2 = load i64, ptr %self, align 8, !dbg !120, !tbaa !6
  %call3 = call i64 @Parser.check(i64 %self2, i64 95), !dbg !120
  %or.l = trunc i64 %call3 to i1, !dbg !120
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !120

or.rhs:                                           ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !120, !tbaa !6
  %call5 = call i64 @Parser.check(i64 %self4, i64 96), !dbg !120
  br label %or.merge, !dbg !120

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %call5, %or.rhs ], !dbg !120
  %cond = trunc i64 %or to i1, !dbg !120
  br i1 %cond, label %then, label %else, !dbg !120

then:                                             ; preds = %or.merge
  %self6 = load i64, ptr %self, align 8, !dbg !122, !tbaa !6
  %call7 = call i64 @Parser.check(i64 %self6, i64 96), !dbg !122
  %inclusive = alloca i64, align 8, !dbg !122
  store i64 %call7, ptr %inclusive, align 8, !dbg !122
    #dbg_declare(ptr %inclusive, !117, !DIExpression(), !123)
  %self8 = load i64, ptr %self, align 8, !dbg !124, !tbaa !6
  %call9 = call i64 @Parser.advance_pos(i64 %self8), !dbg !124
  %pos = alloca i64, align 8, !dbg !124
  store i64 %call9, ptr %pos, align 8, !dbg !124
    #dbg_declare(ptr %pos, !118, !DIExpression(), !125)
  %self10 = load i64, ptr %self, align 8, !dbg !126, !tbaa !6
  %call11 = call i64 @Parser.parse_add_sub(i64 %self10), !dbg !126
  %right = alloca i64, align 8, !dbg !126
  store i64 %call11, ptr %right, align 8, !dbg !126
    #dbg_declare(ptr %right, !119, !DIExpression(), !127)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !128
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !128
  store i64 %call, ptr %field, align 8, !dbg !128
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !128
  store i64 %call9, ptr %field12, align 8, !dbg !128
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !128
  store i64 %call7, ptr %field13, align 8, !dbg !128
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !128
  store i64 %call11, ptr %field14, align 8, !dbg !128
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !128
  %shl = shl i64 %struct.i64, 8, !dbg !128
  %enum = or i64 %shl, 19, !dbg !128
  ret i64 %enum, !dbg !128

else:                                             ; preds = %or.merge
  br label %merge, !dbg !128

merge:                                            ; preds = %else
  ret i64 %call, !dbg !129
}

define i64 @Parser.parse_add_sub(i64 %0) !dbg !130 {
entry:
  %self = alloca i64, align 8, !dbg !129
  store i64 %0, ptr %self, align 8, !dbg !129
  %left = alloca i64, align 8, !dbg !136
  %self1 = load i64, ptr %self, align 8, !dbg !136, !tbaa !6
  %call = call i64 @Parser.parse_mul_div(i64 %self1), !dbg !136
  store i64 %call, ptr %left, align 8, !dbg !136, !tbaa !6
    #dbg_declare(ptr %left, !132, !DIExpression(), !137)
  br label %while.cond, !dbg !138

while.cond:                                       ; preds = %while.body, %entry
  %self2 = load i64, ptr %self, align 8, !dbg !138, !tbaa !6
  %call3 = call i64 @Parser.check(i64 %self2, i64 73), !dbg !138
  %or.l = trunc i64 %call3 to i1, !dbg !138
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !138

while.body:                                       ; preds = %or.merge26
  %self30 = load i64, ptr %self, align 8, !dbg !139, !tbaa !6
  %call31 = call i64 @Parser.cur_kind(i64 %self30), !dbg !139
  %op = alloca i64, align 8, !dbg !139
  store i64 %call31, ptr %op, align 8, !dbg !139
    #dbg_declare(ptr %op, !133, !DIExpression(), !140)
  %self32 = load i64, ptr %self, align 8, !dbg !141, !tbaa !6
  %call33 = call i64 @Parser.advance_pos(i64 %self32), !dbg !141
  %op_pos = alloca i64, align 8, !dbg !141
  store i64 %call33, ptr %op_pos, align 8, !dbg !141
    #dbg_declare(ptr %op_pos, !134, !DIExpression(), !142)
  %self34 = load i64, ptr %self, align 8, !dbg !143, !tbaa !6
  %call35 = call i64 @Parser.parse_mul_div(i64 %self34), !dbg !143
  %right = alloca i64, align 8, !dbg !143
  store i64 %call35, ptr %right, align 8, !dbg !143
    #dbg_declare(ptr %right, !135, !DIExpression(), !144)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !145
  %left36 = load i64, ptr %left, align 8, !dbg !145, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !145
  store i64 %left36, ptr %field, align 8, !dbg !145
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !145
  store i64 %call31, ptr %field37, align 8, !dbg !145
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !145
  store i64 %call33, ptr %field38, align 8, !dbg !145
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !145
  store i64 %call35, ptr %field39, align 8, !dbg !145
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !145
  %shl = shl i64 %struct.i64, 8, !dbg !145
  %enum = or i64 %shl, 5, !dbg !145
  store i64 %enum, ptr %left, align 8, !dbg !145, !tbaa !6
  br label %while.cond, !dbg !145

while.end:                                        ; preds = %or.merge26
  %left40 = load i64, ptr %left, align 8, !dbg !146, !tbaa !6
  ret i64 %left40, !dbg !146

or.rhs:                                           ; preds = %while.cond
  %self4 = load i64, ptr %self, align 8, !dbg !138, !tbaa !6
  %call5 = call i64 @Parser.check(i64 %self4, i64 74), !dbg !138
  br label %or.merge, !dbg !138

or.merge:                                         ; preds = %or.rhs, %while.cond
  %or = phi i64 [ 1, %while.cond ], [ %call5, %or.rhs ], !dbg !138
  %or.l6 = trunc i64 %or to i1, !dbg !138
  br i1 %or.l6, label %or.merge8, label %or.rhs7, !dbg !138

or.rhs7:                                          ; preds = %or.merge
  %self9 = load i64, ptr %self, align 8, !dbg !138, !tbaa !6
  %call10 = call i64 @Parser.check(i64 %self9, i64 98), !dbg !138
  br label %or.merge8, !dbg !138

or.merge8:                                        ; preds = %or.rhs7, %or.merge
  %or11 = phi i64 [ 1, %or.merge ], [ %call10, %or.rhs7 ], !dbg !138
  %or.l12 = trunc i64 %or11 to i1, !dbg !138
  br i1 %or.l12, label %or.merge14, label %or.rhs13, !dbg !138

or.rhs13:                                         ; preds = %or.merge8
  %self15 = load i64, ptr %self, align 8, !dbg !138, !tbaa !6
  %call16 = call i64 @Parser.check(i64 %self15, i64 99), !dbg !138
  br label %or.merge14, !dbg !138

or.merge14:                                       ; preds = %or.rhs13, %or.merge8
  %or17 = phi i64 [ 1, %or.merge8 ], [ %call16, %or.rhs13 ], !dbg !138
  %or.l18 = trunc i64 %or17 to i1, !dbg !138
  br i1 %or.l18, label %or.merge20, label %or.rhs19, !dbg !138

or.rhs19:                                         ; preds = %or.merge14
  %self21 = load i64, ptr %self, align 8, !dbg !138, !tbaa !6
  %call22 = call i64 @Parser.check(i64 %self21, i64 101), !dbg !138
  br label %or.merge20, !dbg !138

or.merge20:                                       ; preds = %or.rhs19, %or.merge14
  %or23 = phi i64 [ 1, %or.merge14 ], [ %call22, %or.rhs19 ], !dbg !138
  %or.l24 = trunc i64 %or23 to i1, !dbg !138
  br i1 %or.l24, label %or.merge26, label %or.rhs25, !dbg !138

or.rhs25:                                         ; preds = %or.merge20
  %self27 = load i64, ptr %self, align 8, !dbg !138, !tbaa !6
  %call28 = call i64 @Parser.check(i64 %self27, i64 102), !dbg !138
  br label %or.merge26, !dbg !138

or.merge26:                                       ; preds = %or.rhs25, %or.merge20
  %or29 = phi i64 [ 1, %or.merge20 ], [ %call28, %or.rhs25 ], !dbg !138
  %cond = trunc i64 %or29 to i1, !dbg !138
  br i1 %cond, label %while.body, label %while.end, !dbg !138
}

define i64 @Parser.parse_mul_div(i64 %0) !dbg !147 {
entry:
  %self = alloca i64, align 8, !dbg !146
  store i64 %0, ptr %self, align 8, !dbg !146
  %left = alloca i64, align 8, !dbg !153
  %self1 = load i64, ptr %self, align 8, !dbg !153, !tbaa !6
  %call = call i64 @Parser.parse_as_cast(i64 %self1), !dbg !153
  store i64 %call, ptr %left, align 8, !dbg !153, !tbaa !6
    #dbg_declare(ptr %left, !149, !DIExpression(), !154)
  br label %while.cond, !dbg !155

while.cond:                                       ; preds = %while.body, %entry
  %self2 = load i64, ptr %self, align 8, !dbg !155, !tbaa !6
  %call3 = call i64 @Parser.check(i64 %self2, i64 75), !dbg !155
  %or.l = trunc i64 %call3 to i1, !dbg !155
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !155

while.body:                                       ; preds = %or.merge20
  %self24 = load i64, ptr %self, align 8, !dbg !156, !tbaa !6
  %call25 = call i64 @Parser.cur_kind(i64 %self24), !dbg !156
  %op = alloca i64, align 8, !dbg !156
  store i64 %call25, ptr %op, align 8, !dbg !156
    #dbg_declare(ptr %op, !150, !DIExpression(), !157)
  %self26 = load i64, ptr %self, align 8, !dbg !158, !tbaa !6
  %call27 = call i64 @Parser.advance_pos(i64 %self26), !dbg !158
  %op_pos = alloca i64, align 8, !dbg !158
  store i64 %call27, ptr %op_pos, align 8, !dbg !158
    #dbg_declare(ptr %op_pos, !151, !DIExpression(), !159)
  %self28 = load i64, ptr %self, align 8, !dbg !160, !tbaa !6
  %call29 = call i64 @Parser.parse_as_cast(i64 %self28), !dbg !160
  %right = alloca i64, align 8, !dbg !160
  store i64 %call29, ptr %right, align 8, !dbg !160
    #dbg_declare(ptr %right, !152, !DIExpression(), !161)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !162
  %left30 = load i64, ptr %left, align 8, !dbg !162, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !162
  store i64 %left30, ptr %field, align 8, !dbg !162
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !162
  store i64 %call25, ptr %field31, align 8, !dbg !162
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !162
  store i64 %call27, ptr %field32, align 8, !dbg !162
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !162
  store i64 %call29, ptr %field33, align 8, !dbg !162
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !162
  %shl = shl i64 %struct.i64, 8, !dbg !162
  %enum = or i64 %shl, 5, !dbg !162
  store i64 %enum, ptr %left, align 8, !dbg !162, !tbaa !6
  br label %while.cond, !dbg !162

while.end:                                        ; preds = %or.merge20
  %left34 = load i64, ptr %left, align 8, !dbg !163, !tbaa !6
  ret i64 %left34, !dbg !163

or.rhs:                                           ; preds = %while.cond
  %self4 = load i64, ptr %self, align 8, !dbg !155, !tbaa !6
  %call5 = call i64 @Parser.check(i64 %self4, i64 76), !dbg !155
  br label %or.merge, !dbg !155

or.merge:                                         ; preds = %or.rhs, %while.cond
  %or = phi i64 [ 1, %while.cond ], [ %call5, %or.rhs ], !dbg !155
  %or.l6 = trunc i64 %or to i1, !dbg !155
  br i1 %or.l6, label %or.merge8, label %or.rhs7, !dbg !155

or.rhs7:                                          ; preds = %or.merge
  %self9 = load i64, ptr %self, align 8, !dbg !155, !tbaa !6
  %call10 = call i64 @Parser.check(i64 %self9, i64 77), !dbg !155
  br label %or.merge8, !dbg !155

or.merge8:                                        ; preds = %or.rhs7, %or.merge
  %or11 = phi i64 [ 1, %or.merge ], [ %call10, %or.rhs7 ], !dbg !155
  %or.l12 = trunc i64 %or11 to i1, !dbg !155
  br i1 %or.l12, label %or.merge14, label %or.rhs13, !dbg !155

or.rhs13:                                         ; preds = %or.merge8
  %self15 = load i64, ptr %self, align 8, !dbg !155, !tbaa !6
  %call16 = call i64 @Parser.check(i64 %self15, i64 100), !dbg !155
  br label %or.merge14, !dbg !155

or.merge14:                                       ; preds = %or.rhs13, %or.merge8
  %or17 = phi i64 [ 1, %or.merge8 ], [ %call16, %or.rhs13 ], !dbg !155
  %or.l18 = trunc i64 %or17 to i1, !dbg !155
  br i1 %or.l18, label %or.merge20, label %or.rhs19, !dbg !155

or.rhs19:                                         ; preds = %or.merge14
  %self21 = load i64, ptr %self, align 8, !dbg !155, !tbaa !6
  %call22 = call i64 @Parser.check(i64 %self21, i64 103), !dbg !155
  br label %or.merge20, !dbg !155

or.merge20:                                       ; preds = %or.rhs19, %or.merge14
  %or23 = phi i64 [ 1, %or.merge14 ], [ %call22, %or.rhs19 ], !dbg !155
  %cond = trunc i64 %or23 to i1, !dbg !155
  br i1 %cond, label %while.body, label %while.end, !dbg !155
}

define i64 @Parser.parse_as_cast(i64 %0) !dbg !164 {
entry:
  %self = alloca i64, align 8, !dbg !163
  store i64 %0, ptr %self, align 8, !dbg !163
  %left = alloca i64, align 8, !dbg !169
  %self1 = load i64, ptr %self, align 8, !dbg !169, !tbaa !6
  %call = call i64 @Parser.parse_unary(i64 %self1), !dbg !169
  store i64 %call, ptr %left, align 8, !dbg !169, !tbaa !6
    #dbg_declare(ptr %left, !166, !DIExpression(), !170)
  br label %while.cond, !dbg !171

while.cond:                                       ; preds = %while.body, %entry
  %self2 = load i64, ptr %self, align 8, !dbg !171, !tbaa !6
  %call3 = call i64 @Parser.check(i64 %self2, i64 51), !dbg !171
  %cond = trunc i64 %call3 to i1, !dbg !171
  br i1 %cond, label %while.body, label %while.end, !dbg !171

while.body:                                       ; preds = %while.cond
  %self4 = load i64, ptr %self, align 8, !dbg !172, !tbaa !6
  %call5 = call i64 @Parser.advance_pos(i64 %self4), !dbg !172
  %as_pos = alloca i64, align 8, !dbg !172
  store i64 %call5, ptr %as_pos, align 8, !dbg !172
    #dbg_declare(ptr %as_pos, !167, !DIExpression(), !173)
  %self6 = load i64, ptr %self, align 8, !dbg !174, !tbaa !6
  %call7 = call i64 @Parser.parse_type(i64 %self6), !dbg !174
  %target = alloca i64, align 8, !dbg !174
  store i64 %call7, ptr %target, align 8, !dbg !174
    #dbg_declare(ptr %target, !168, !DIExpression(), !175)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !176
  %left8 = load i64, ptr %left, align 8, !dbg !176, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !176
  store i64 %left8, ptr %field, align 8, !dbg !176
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !176
  store i64 %call7, ptr %field9, align 8, !dbg !176
  %field10 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !176
  store i64 %call5, ptr %field10, align 8, !dbg !176
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !176
  %shl = shl i64 %struct.i64, 8, !dbg !176
  %enum = or i64 %shl, 25, !dbg !176
  store i64 %enum, ptr %left, align 8, !dbg !176, !tbaa !6
  br label %while.cond, !dbg !176

while.end:                                        ; preds = %while.cond
  %left11 = load i64, ptr %left, align 8, !dbg !177, !tbaa !6
  ret i64 %left11, !dbg !177
}

define i64 @Parser.parse_unary(i64 %0) !dbg !178 {
entry:
  %self = alloca i64, align 8, !dbg !177
  store i64 %0, ptr %self, align 8, !dbg !177
  %self1 = load i64, ptr %self, align 8, !dbg !177, !tbaa !6
  %call = call i64 @Parser.check(i64 %self1, i64 74), !dbg !177
  %cond = trunc i64 %call to i1, !dbg !177
  br i1 %cond, label %then, label %else, !dbg !177

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !186, !tbaa !6
  %call3 = call i64 @Parser.advance_pos(i64 %self2), !dbg !186
  %op_pos = alloca i64, align 8, !dbg !186
  store i64 %call3, ptr %op_pos, align 8, !dbg !186
    #dbg_declare(ptr %op_pos, !180, !DIExpression(), !187)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !188
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !188
  store i64 74, ptr %field, align 8, !dbg !188
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !188
  store i64 %call3, ptr %field4, align 8, !dbg !188
  %self5 = load i64, ptr %self, align 8, !dbg !188, !tbaa !6
  %call6 = call i64 @Parser.parse_unary(i64 %self5), !dbg !188
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !188
  store i64 %call6, ptr %field7, align 8, !dbg !188
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !188
  %shl = shl i64 %struct.i64, 8, !dbg !188
  %enum = or i64 %shl, 6, !dbg !188
  ret i64 %enum, !dbg !188

else:                                             ; preds = %entry
  br label %merge, !dbg !188

merge:                                            ; preds = %else
  %self8 = load i64, ptr %self, align 8, !dbg !188, !tbaa !6
  %call9 = call i64 @Parser.check(i64 %self8, i64 32), !dbg !188
  %cond10 = trunc i64 %call9 to i1, !dbg !188
  br i1 %cond10, label %then11, label %else12, !dbg !188

then11:                                           ; preds = %merge
  %self14 = load i64, ptr %self, align 8, !dbg !189, !tbaa !6
  %call15 = call i64 @Parser.advance_pos(i64 %self14), !dbg !189
  %op_pos16 = alloca i64, align 8, !dbg !189
  store i64 %call15, ptr %op_pos16, align 8, !dbg !189
    #dbg_declare(ptr %op_pos16, !181, !DIExpression(), !190)
  %struct17 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !191
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct17, i32 0, i32 0, !dbg !191
  store i64 32, ptr %field18, align 8, !dbg !191
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct17, i32 0, i32 1, !dbg !191
  store i64 %call15, ptr %field19, align 8, !dbg !191
  %self20 = load i64, ptr %self, align 8, !dbg !191, !tbaa !6
  %call21 = call i64 @Parser.parse_unary(i64 %self20), !dbg !191
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct17, i32 0, i32 2, !dbg !191
  store i64 %call21, ptr %field22, align 8, !dbg !191
  %struct.i6423 = ptrtoint ptr %struct17 to i64, !dbg !191
  %shl24 = shl i64 %struct.i6423, 8, !dbg !191
  %enum25 = or i64 %shl24, 6, !dbg !191
  ret i64 %enum25, !dbg !191

else12:                                           ; preds = %merge
  br label %merge13, !dbg !191

merge13:                                          ; preds = %else12
  %self26 = load i64, ptr %self, align 8, !dbg !191, !tbaa !6
  %call27 = call i64 @Parser.check(i64 %self26, i64 81), !dbg !191
  %cond28 = trunc i64 %call27 to i1, !dbg !191
  br i1 %cond28, label %then29, label %else30, !dbg !191

then29:                                           ; preds = %merge13
  %self32 = load i64, ptr %self, align 8, !dbg !192, !tbaa !6
  %call33 = call i64 @Parser.advance_pos(i64 %self32), !dbg !192
  %op_pos34 = alloca i64, align 8, !dbg !192
  store i64 %call33, ptr %op_pos34, align 8, !dbg !192
    #dbg_declare(ptr %op_pos34, !182, !DIExpression(), !193)
  %struct35 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !194
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct35, i32 0, i32 0, !dbg !194
  store i64 81, ptr %field36, align 8, !dbg !194
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct35, i32 0, i32 1, !dbg !194
  store i64 %call33, ptr %field37, align 8, !dbg !194
  %self38 = load i64, ptr %self, align 8, !dbg !194, !tbaa !6
  %call39 = call i64 @Parser.parse_unary(i64 %self38), !dbg !194
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct35, i32 0, i32 2, !dbg !194
  store i64 %call39, ptr %field40, align 8, !dbg !194
  %struct.i6441 = ptrtoint ptr %struct35 to i64, !dbg !194
  %shl42 = shl i64 %struct.i6441, 8, !dbg !194
  %enum43 = or i64 %shl42, 6, !dbg !194
  ret i64 %enum43, !dbg !194

else30:                                           ; preds = %merge13
  br label %merge31, !dbg !194

merge31:                                          ; preds = %else30
  %self44 = load i64, ptr %self, align 8, !dbg !194, !tbaa !6
  %call45 = call i64 @Parser.check(i64 %self44, i64 78), !dbg !194
  %cond46 = trunc i64 %call45 to i1, !dbg !194
  br i1 %cond46, label %then47, label %else48, !dbg !194

then47:                                           ; preds = %merge31
  %self50 = load i64, ptr %self, align 8, !dbg !195, !tbaa !6
  %call51 = call i64 @Parser.advance_pos(i64 %self50), !dbg !195
  %op_pos52 = alloca i64, align 8, !dbg !195
  store i64 %call51, ptr %op_pos52, align 8, !dbg !195
    #dbg_declare(ptr %op_pos52, !183, !DIExpression(), !196)
  %is_mut = alloca i64, align 8, !dbg !197
  store i64 0, ptr %is_mut, align 8, !dbg !197, !tbaa !6
    #dbg_declare(ptr %is_mut, !184, !DIExpression(), !198)
  %self53 = load i64, ptr %self, align 8, !dbg !197, !tbaa !6
  %call54 = call i64 @Parser.check(i64 %self53, i64 36), !dbg !197
  %cond55 = trunc i64 %call54 to i1, !dbg !197
  br i1 %cond55, label %then56, label %else57, !dbg !197

else48:                                           ; preds = %merge31
  br label %merge49, !dbg !199

merge49:                                          ; preds = %else48
  %self72 = load i64, ptr %self, align 8, !dbg !199, !tbaa !6
  %call73 = call i64 @Parser.check(i64 %self72, i64 75), !dbg !199
  %cond74 = trunc i64 %call73 to i1, !dbg !199
  br i1 %cond74, label %then75, label %else76, !dbg !199

then56:                                           ; preds = %then47
  %self59 = load i64, ptr %self, align 8, !dbg !197, !tbaa !6
  %call60 = call i64 @Parser.advance(i64 %self59), !dbg !197
  store i64 1, ptr %is_mut, align 8, !dbg !200, !tbaa !6
  br label %merge58, !dbg !200

else57:                                           ; preds = %then47
  br label %merge58, !dbg !200

merge58:                                          ; preds = %else57, %then56
  %ifval = phi i64 [ 1, %then56 ], [ 0, %else57 ], !dbg !200
  %struct61 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !199
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 0, !dbg !199
  store i64 78, ptr %field62, align 8, !dbg !199
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 1, !dbg !199
  store i64 %call51, ptr %field63, align 8, !dbg !199
  %self64 = load i64, ptr %self, align 8, !dbg !199, !tbaa !6
  %call65 = call i64 @Parser.parse_unary(i64 %self64), !dbg !199
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 2, !dbg !199
  store i64 %call65, ptr %field66, align 8, !dbg !199
  %is_mut67 = load i64, ptr %is_mut, align 8, !dbg !199, !tbaa !6
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct61, i32 0, i32 3, !dbg !199
  store i64 %is_mut67, ptr %field68, align 8, !dbg !199
  %struct.i6469 = ptrtoint ptr %struct61 to i64, !dbg !199
  %shl70 = shl i64 %struct.i6469, 8, !dbg !199
  %enum71 = or i64 %shl70, 6, !dbg !199
  ret i64 %enum71, !dbg !199

then75:                                           ; preds = %merge49
  %self78 = load i64, ptr %self, align 8, !dbg !201, !tbaa !6
  %call79 = call i64 @Parser.advance_pos(i64 %self78), !dbg !201
  %op_pos80 = alloca i64, align 8, !dbg !201
  store i64 %call79, ptr %op_pos80, align 8, !dbg !201
    #dbg_declare(ptr %op_pos80, !185, !DIExpression(), !202)
  %struct81 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !203
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct81, i32 0, i32 0, !dbg !203
  store i64 75, ptr %field82, align 8, !dbg !203
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct81, i32 0, i32 1, !dbg !203
  store i64 %call79, ptr %field83, align 8, !dbg !203
  %self84 = load i64, ptr %self, align 8, !dbg !203, !tbaa !6
  %call85 = call i64 @Parser.parse_unary(i64 %self84), !dbg !203
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct81, i32 0, i32 2, !dbg !203
  store i64 %call85, ptr %field86, align 8, !dbg !203
  %struct.i6487 = ptrtoint ptr %struct81 to i64, !dbg !203
  %shl88 = shl i64 %struct.i6487, 8, !dbg !203
  %enum89 = or i64 %shl88, 6, !dbg !203
  ret i64 %enum89, !dbg !203

else76:                                           ; preds = %merge49
  br label %merge77, !dbg !203

merge77:                                          ; preds = %else76
  %self90 = load i64, ptr %self, align 8, !dbg !204, !tbaa !6
  %call91 = call i64 @Parser.parse_postfix(i64 %self90), !dbg !204
  ret i64 %call91, !dbg !204
}

declare i64 @Parser.parse_type(i64)

declare i64 @Parser.advance(i64)

define i64 @Parser.parse_postfix(i64 %0) !dbg !205 {
entry:
  %self = alloca i64, align 8, !dbg !204
  store i64 %0, ptr %self, align 8, !dbg !204
  %expr = alloca i64, align 8, !dbg !224
  %self1 = load i64, ptr %self, align 8, !dbg !224, !tbaa !6
  %call = call i64 @Parser.parse_primary(i64 %self1), !dbg !224
  store i64 %call, ptr %expr, align 8, !dbg !224, !tbaa !6
    #dbg_declare(ptr %expr, !207, !DIExpression(), !225)
  %steps = alloca i64, align 8, !dbg !226
  store i64 0, ptr %steps, align 8, !dbg !226, !tbaa !6
    #dbg_declare(ptr %steps, !208, !DIExpression(), !227)
  br label %while.cond, !dbg !228

while.cond:                                       ; preds = %merge12, %entry
  br i1 true, label %while.body, label %while.end, !dbg !228

while.body:                                       ; preds = %while.cond
  %steps2 = load i64, ptr %steps, align 8, !dbg !228, !tbaa !6
  %ge = icmp sge i64 %steps2, 4096, !dbg !228
  %ge.i64 = zext i1 %ge to i64, !dbg !228
  %cond = trunc i64 %ge.i64 to i1, !dbg !228
  br i1 %cond, label %then, label %else, !dbg !228

while.end:                                        ; preds = %else229, %then, %while.cond
  %expr248 = load i64, ptr %expr, align 8, !dbg !229, !tbaa !6
  ret i64 %expr248, !dbg !229

then:                                             ; preds = %while.body
  %self3 = load i64, ptr %self, align 8, !dbg !228, !tbaa !6
  %self4 = load i64, ptr %self, align 8, !dbg !228, !tbaa !6
  %call5 = call i64 @Parser.cur_pos(i64 %self4), !dbg !228
  %call6 = call i64 @Parser.error(i64 %self3, i64 %call5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !228
  br label %while.end, !dbg !230

else:                                             ; preds = %while.body
  br label %merge, !dbg !230

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !230
  %self7 = load i64, ptr %self, align 8, !dbg !230, !tbaa !6
  %call8 = call i64 @Parser.check(i64 %self7, i64 60), !dbg !230
  %cond9 = trunc i64 %call8 to i1, !dbg !230
  br i1 %cond9, label %then10, label %else11, !dbg !230

post.break:                                       ; No predecessors!
  br label %merge, !dbg !230

then10:                                           ; preds = %merge
  %self13 = load i64, ptr %self, align 8, !dbg !231, !tbaa !6
  %call14 = call i64 @Parser.advance_pos(i64 %self13), !dbg !231
  %dot = alloca i64, align 8, !dbg !231
  store i64 %call14, ptr %dot, align 8, !dbg !231
    #dbg_declare(ptr %dot, !209, !DIExpression(), !232)
  %self15 = load i64, ptr %self, align 8, !dbg !231, !tbaa !6
  %call16 = call i64 @Parser.check(i64 %self15, i64 57), !dbg !231
  %cond17 = trunc i64 %call16 to i1, !dbg !231
  br i1 %cond17, label %then18, label %else19, !dbg !231

else11:                                           ; preds = %merge
  %self47 = load i64, ptr %self, align 8, !dbg !233, !tbaa !6
  %call48 = call i64 @Parser.check(i64 %self47, i64 53), !dbg !233
  %cond49 = trunc i64 %call48 to i1, !dbg !233
  br i1 %cond49, label %then50, label %else51, !dbg !233

merge12:                                          ; preds = %merge52, %merge20
  %ifval245 = phi i64 [ %ifval46, %merge20 ], [ %ifval244, %merge52 ], !dbg !234
  %cur246 = load i64, ptr %steps, align 8, !dbg !235
  %addaug247 = add i64 %cur246, 1, !dbg !235
  store i64 %addaug247, ptr %steps, align 8, !dbg !235, !tbaa !6
  br label %while.cond, !dbg !235

then18:                                           ; preds = %then10
  %self21 = load i64, ptr %self, align 8, !dbg !231, !tbaa !6
  %call22 = call i64 @Parser.advance_pos(i64 %self21), !dbg !231
  %self23 = load i64, ptr %self, align 8, !dbg !236, !tbaa !6
  %call24 = call i64 @Parser.parse_expr(i64 %self23), !dbg !236
  %hi = alloca i64, align 8, !dbg !236
  store i64 %call24, ptr %hi, align 8, !dbg !236
    #dbg_declare(ptr %hi, !210, !DIExpression(), !237)
  %self25 = load i64, ptr %self, align 8, !dbg !236, !tbaa !6
  %call26 = call i64 @Parser.expect(i64 %self25, i64 61), !dbg !236
  %self27 = load i64, ptr %self, align 8, !dbg !238, !tbaa !6
  %call28 = call i64 @Parser.parse_expr(i64 %self27), !dbg !238
  %lo = alloca i64, align 8, !dbg !238
  store i64 %call28, ptr %lo, align 8, !dbg !238
    #dbg_declare(ptr %lo, !211, !DIExpression(), !239)
  %self29 = load i64, ptr %self, align 8, !dbg !238, !tbaa !6
  %call30 = call i64 @Parser.expect(i64 %self29, i64 58), !dbg !238
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !240
  %expr31 = load i64, ptr %expr, align 8, !dbg !240, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !240
  store i64 %expr31, ptr %field, align 8, !dbg !240
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !240
  store i64 %call14, ptr %field32, align 8, !dbg !240
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !240
  store i64 %call24, ptr %field33, align 8, !dbg !240
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !240
  store i64 %call28, ptr %field34, align 8, !dbg !240
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !240
  %shl = shl i64 %struct.i64, 8, !dbg !240
  %enum = or i64 %shl, 11, !dbg !240
  store i64 %enum, ptr %expr, align 8, !dbg !240, !tbaa !6
  br label %merge20, !dbg !240

else19:                                           ; preds = %then10
  %self35 = load i64, ptr %self, align 8, !dbg !241, !tbaa !6
  %call36 = call i64 @Parser.expect_lexeme(i64 %self35, i64 3), !dbg !241
  %field37 = alloca i64, align 8, !dbg !241
  store i64 %call36, ptr %field37, align 8, !dbg !241
    #dbg_declare(ptr %field37, !212, !DIExpression(), !242)
  %struct38 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !233
  %expr39 = load i64, ptr %expr, align 8, !dbg !233, !tbaa !6
  %field40 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct38, i32 0, i32 0, !dbg !233
  store i64 %expr39, ptr %field40, align 8, !dbg !233
  %field41 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct38, i32 0, i32 1, !dbg !233
  store i64 %call36, ptr %field41, align 8, !dbg !233
  %field42 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct38, i32 0, i32 2, !dbg !233
  store i64 %call14, ptr %field42, align 8, !dbg !233
  %struct.i6443 = ptrtoint ptr %struct38 to i64, !dbg !233
  %shl44 = shl i64 %struct.i6443, 8, !dbg !233
  %enum45 = or i64 %shl44, 8, !dbg !233
  store i64 %enum45, ptr %expr, align 8, !dbg !233, !tbaa !6
  br label %merge20, !dbg !233

merge20:                                          ; preds = %else19, %then18
  %ifval46 = phi i64 [ %enum, %then18 ], [ %enum45, %else19 ], !dbg !233
  br label %merge12, !dbg !233

then50:                                           ; preds = %else11
  %self53 = load i64, ptr %self, align 8, !dbg !243, !tbaa !6
  %call54 = call i64 @Parser.advance_pos(i64 %self53), !dbg !243
  %lp = alloca i64, align 8, !dbg !243
  store i64 %call54, ptr %lp, align 8, !dbg !243
    #dbg_declare(ptr %lp, !213, !DIExpression(), !244)
  %args = alloca i64, align 8, !dbg !245
  %call55 = call i64 @List.new(), !dbg !245
  store i64 %call55, ptr %args, align 8, !dbg !245, !tbaa !6
    #dbg_declare(ptr %args, !214, !DIExpression(), !246)
  %self56 = load i64, ptr %self, align 8, !dbg !245, !tbaa !6
  %call57 = call i64 @Parser.skip_newlines(i64 %self56), !dbg !245
  %arg_steps = alloca i64, align 8, !dbg !247
  store i64 0, ptr %arg_steps, align 8, !dbg !247, !tbaa !6
    #dbg_declare(ptr %arg_steps, !215, !DIExpression(), !248)
  br label %while.cond58, !dbg !249

else51:                                           ; preds = %else11
  %self125 = load i64, ptr %self, align 8, !dbg !250, !tbaa !6
  %call126 = call i64 @Parser.check(i64 %self125, i64 57), !dbg !250
  %cond127 = trunc i64 %call126 to i1, !dbg !250
  br i1 %cond127, label %then128, label %else129, !dbg !250

merge52:                                          ; preds = %merge130, %while.end60
  %ifval244 = phi i64 [ %enum124, %while.end60 ], [ %ifval243, %merge130 ], !dbg !234
  br label %merge12, !dbg !234

while.cond58:                                     ; preds = %merge86, %then50
  %self61 = load i64, ptr %self, align 8, !dbg !249, !tbaa !6
  %call62 = call i64 @Parser.check(i64 %self61, i64 54), !dbg !249
  %not.cmp = icmp eq i64 %call62, 0, !dbg !249
  %not = zext i1 %not.cmp to i64, !dbg !249
  %and.l = trunc i64 %not to i1, !dbg !249
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !249

while.body59:                                     ; preds = %and.merge
  %arg_steps68 = load i64, ptr %arg_steps, align 8, !dbg !249, !tbaa !6
  %ge69 = icmp sge i64 %arg_steps68, 2048, !dbg !249
  %ge.i6470 = zext i1 %ge69 to i64, !dbg !249
  %cond71 = trunc i64 %ge.i6470 to i1, !dbg !249
  br i1 %cond71, label %then72, label %else73, !dbg !249

while.end60:                                      ; preds = %then94, %then72, %and.merge
  %self106 = load i64, ptr %self, align 8, !dbg !251, !tbaa !6
  %call107 = call i64 @Parser.expect_pos(i64 %self106, i64 54), !dbg !251
  %rp = alloca i64, align 8, !dbg !251
  store i64 %call107, ptr %rp, align 8, !dbg !251
    #dbg_declare(ptr %rp, !216, !DIExpression(), !252)
  %self108 = load i64, ptr %self, align 8, !dbg !253, !tbaa !6
  %s.ptr = inttoptr i64 %self108 to ptr, !dbg !253
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !253
  %pending_type_args = load i64, ptr %field109, align 8, !dbg !253
  %call_targs = alloca i64, align 8, !dbg !253
  store i64 %pending_type_args, ptr %call_targs, align 8, !dbg !253
    #dbg_declare(ptr %call_targs, !217, !DIExpression(), !254)
  %call110 = call i64 @List.new(), !dbg !255
  %self111 = load i64, ptr %self, align 8, !dbg !255, !tbaa !6
  %s.ptr112 = inttoptr i64 %self111 to ptr, !dbg !255
  %field113 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr112, i32 0, i32 8, !dbg !255
  store i64 %call110, ptr %field113, align 8, !dbg !255
  %struct114 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !250
  %expr115 = load i64, ptr %expr, align 8, !dbg !250, !tbaa !6
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct114, i32 0, i32 0, !dbg !250
  store i64 %expr115, ptr %field116, align 8, !dbg !250
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct114, i32 0, i32 1, !dbg !250
  store i64 %call54, ptr %field117, align 8, !dbg !250
  %args118 = load i64, ptr %args, align 8, !dbg !250, !tbaa !6
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct114, i32 0, i32 2, !dbg !250
  store i64 %args118, ptr %field119, align 8, !dbg !250
  %field120 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct114, i32 0, i32 3, !dbg !250
  store i64 %call107, ptr %field120, align 8, !dbg !250
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct114, i32 0, i32 4, !dbg !250
  store i64 %pending_type_args, ptr %field121, align 8, !dbg !250
  %struct.i64122 = ptrtoint ptr %struct114 to i64, !dbg !250
  %shl123 = shl i64 %struct.i64122, 8, !dbg !250
  %enum124 = or i64 %shl123, 7, !dbg !250
  store i64 %enum124, ptr %expr, align 8, !dbg !250, !tbaa !6
  br label %merge52, !dbg !250

and.rhs:                                          ; preds = %while.cond58
  %self63 = load i64, ptr %self, align 8, !dbg !249, !tbaa !6
  %call64 = call i64 @Parser.at_end(i64 %self63), !dbg !249
  %not.cmp65 = icmp eq i64 %call64, 0, !dbg !249
  %not66 = zext i1 %not.cmp65 to i64, !dbg !249
  %and.r = trunc i64 %not66 to i1, !dbg !249
  br label %and.merge, !dbg !249

and.merge:                                        ; preds = %and.rhs, %while.cond58
  %and = phi i64 [ 0, %while.cond58 ], [ %not66, %and.rhs ], !dbg !249
  %cond67 = trunc i64 %and to i1, !dbg !249
  br i1 %cond67, label %while.body59, label %while.end60, !dbg !249

then72:                                           ; preds = %while.body59
  %self75 = load i64, ptr %self, align 8, !dbg !249, !tbaa !6
  %self76 = load i64, ptr %self, align 8, !dbg !249, !tbaa !6
  %call77 = call i64 @Parser.cur_pos(i64 %self76), !dbg !249
  %call78 = call i64 @Parser.error(i64 %self75, i64 %call77, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !249
  br label %while.end60, !dbg !256

else73:                                           ; preds = %while.body59
  br label %merge74, !dbg !256

merge74:                                          ; preds = %else73, %post.break79
  %ifval80 = phi i64 [ 0, %post.break79 ], [ 0, %else73 ], !dbg !256
  %args81 = load i64, ptr %args, align 8, !dbg !256, !tbaa !6
  %call82 = call i64 @List.len(i64 %args81), !dbg !256
  %gt = icmp sgt i64 %call82, 0, !dbg !256
  %gt.i64 = zext i1 %gt to i64, !dbg !256
  %cond83 = trunc i64 %gt.i64 to i1, !dbg !256
  br i1 %cond83, label %then84, label %else85, !dbg !256

post.break79:                                     ; No predecessors!
  br label %merge74, !dbg !256

then84:                                           ; preds = %merge74
  %self87 = load i64, ptr %self, align 8, !dbg !256, !tbaa !6
  %call88 = call i64 @Parser.expect(i64 %self87, i64 59), !dbg !256
  %self89 = load i64, ptr %self, align 8, !dbg !256, !tbaa !6
  %call90 = call i64 @Parser.skip_newlines(i64 %self89), !dbg !256
  %self91 = load i64, ptr %self, align 8, !dbg !256, !tbaa !6
  %call92 = call i64 @Parser.check(i64 %self91, i64 54), !dbg !256
  %cond93 = trunc i64 %call92 to i1, !dbg !256
  br i1 %cond93, label %then94, label %else95, !dbg !256

else85:                                           ; preds = %merge74
  br label %merge86, !dbg !257

merge86:                                          ; preds = %else85, %merge96
  %ifval99 = phi i64 [ %ifval98, %merge96 ], [ 0, %else85 ], !dbg !257
  %args100 = load i64, ptr %args, align 8, !dbg !257, !tbaa !6
  %self101 = load i64, ptr %self, align 8, !dbg !257, !tbaa !6
  %call102 = call i64 @Parser.parse_expr(i64 %self101), !dbg !257
  %call103 = call i64 @List.push(i64 %args100, i64 %call102), !dbg !257
  %self104 = load i64, ptr %self, align 8, !dbg !257, !tbaa !6
  %call105 = call i64 @Parser.skip_newlines(i64 %self104), !dbg !257
  %cur = load i64, ptr %arg_steps, align 8, !dbg !258
  %addaug = add i64 %cur, 1, !dbg !258
  store i64 %addaug, ptr %arg_steps, align 8, !dbg !258, !tbaa !6
  br label %while.cond58, !dbg !258

then94:                                           ; preds = %then84
  br label %while.end60, !dbg !257

else95:                                           ; preds = %then84
  br label %merge96, !dbg !257

merge96:                                          ; preds = %else95, %post.break97
  %ifval98 = phi i64 [ 0, %post.break97 ], [ 0, %else95 ], !dbg !257
  br label %merge86, !dbg !257

post.break97:                                     ; No predecessors!
  br label %merge96, !dbg !257

then128:                                          ; preds = %else51
  %self131 = load i64, ptr %self, align 8, !dbg !259, !tbaa !6
  %call132 = call i64 @Parser.advance_pos(i64 %self131), !dbg !259
  %lb = alloca i64, align 8, !dbg !259
  store i64 %call132, ptr %lb, align 8, !dbg !259
    #dbg_declare(ptr %lb, !218, !DIExpression(), !260)
  %self133 = load i64, ptr %self, align 8, !dbg !261, !tbaa !6
  %call134 = call i64 @Parser.parse_expr(i64 %self133), !dbg !261
  %index = alloca i64, align 8, !dbg !261
  store i64 %call134, ptr %index, align 8, !dbg !261
    #dbg_declare(ptr %index, !219, !DIExpression(), !262)
  %self135 = load i64, ptr %self, align 8, !dbg !263, !tbaa !6
  %call136 = call i64 @Parser.expect_pos(i64 %self135, i64 58), !dbg !263
  %rb = alloca i64, align 8, !dbg !263
  store i64 %call136, ptr %rb, align 8, !dbg !263
    #dbg_declare(ptr %rb, !220, !DIExpression(), !264)
  %struct137 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !265
  %expr138 = load i64, ptr %expr, align 8, !dbg !265, !tbaa !6
  %field139 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct137, i32 0, i32 0, !dbg !265
  store i64 %expr138, ptr %field139, align 8, !dbg !265
  %field140 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct137, i32 0, i32 1, !dbg !265
  store i64 %call132, ptr %field140, align 8, !dbg !265
  %field141 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct137, i32 0, i32 2, !dbg !265
  store i64 %call134, ptr %field141, align 8, !dbg !265
  %field142 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct137, i32 0, i32 3, !dbg !265
  store i64 %call136, ptr %field142, align 8, !dbg !265
  %struct.i64143 = ptrtoint ptr %struct137 to i64, !dbg !265
  %shl144 = shl i64 %struct.i64143, 8, !dbg !265
  %enum145 = or i64 %shl144, 9, !dbg !265
  store i64 %enum145, ptr %expr, align 8, !dbg !265, !tbaa !6
  br label %merge130, !dbg !265

else129:                                          ; preds = %else51
  %self146 = load i64, ptr %self, align 8, !dbg !265, !tbaa !6
  %call147 = call i64 @Parser.check(i64 %self146, i64 94), !dbg !265
  %cond148 = trunc i64 %call147 to i1, !dbg !265
  br i1 %cond148, label %then149, label %else150, !dbg !265

merge130:                                         ; preds = %merge151, %then128
  %ifval243 = phi i64 [ %enum145, %then128 ], [ %ifval242, %merge151 ], !dbg !234
  br label %merge52, !dbg !234

then149:                                          ; preds = %else129
  %self152 = load i64, ptr %self, align 8, !dbg !266, !tbaa !6
  %call153 = call i64 @Parser.advance_pos(i64 %self152), !dbg !266
  %q_pos = alloca i64, align 8, !dbg !266
  store i64 %call153, ptr %q_pos, align 8, !dbg !266
    #dbg_declare(ptr %q_pos, !221, !DIExpression(), !267)
  %self154 = load i64, ptr %self, align 8, !dbg !266, !tbaa !6
  %call155 = call i64 @Parser.check(i64 %self154, i64 2), !dbg !266
  %or.l = trunc i64 %call155 to i1, !dbg !266
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !266

else150:                                          ; preds = %else129
  %self225 = load i64, ptr %self, align 8, !dbg !268, !tbaa !6
  %call226 = call i64 @Parser.check(i64 %self225, i64 52), !dbg !268
  %cond227 = trunc i64 %call226 to i1, !dbg !268
  br i1 %cond227, label %then228, label %else229, !dbg !268

merge151:                                         ; preds = %merge230, %merge185
  %ifval242 = phi i64 [ %ifval224, %merge185 ], [ %ifval241, %merge230 ], !dbg !234
  br label %merge130, !dbg !234

or.rhs:                                           ; preds = %then149
  %self156 = load i64, ptr %self, align 8, !dbg !266, !tbaa !6
  %call157 = call i64 @Parser.check(i64 %self156, i64 56), !dbg !266
  br label %or.merge, !dbg !266

or.merge:                                         ; preds = %or.rhs, %then149
  %or = phi i64 [ 1, %then149 ], [ %call157, %or.rhs ], !dbg !266
  %or.l158 = trunc i64 %or to i1, !dbg !266
  br i1 %or.l158, label %or.merge160, label %or.rhs159, !dbg !266

or.rhs159:                                        ; preds = %or.merge
  %self161 = load i64, ptr %self, align 8, !dbg !266, !tbaa !6
  %call162 = call i64 @Parser.check(i64 %self161, i64 54), !dbg !266
  br label %or.merge160, !dbg !266

or.merge160:                                      ; preds = %or.rhs159, %or.merge
  %or163 = phi i64 [ 1, %or.merge ], [ %call162, %or.rhs159 ], !dbg !266
  %or.l164 = trunc i64 %or163 to i1, !dbg !266
  br i1 %or.l164, label %or.merge166, label %or.rhs165, !dbg !266

or.rhs165:                                        ; preds = %or.merge160
  %self167 = load i64, ptr %self, align 8, !dbg !266, !tbaa !6
  %call168 = call i64 @Parser.check(i64 %self167, i64 58), !dbg !266
  br label %or.merge166, !dbg !266

or.merge166:                                      ; preds = %or.rhs165, %or.merge160
  %or169 = phi i64 [ 1, %or.merge160 ], [ %call168, %or.rhs165 ], !dbg !266
  %or.l170 = trunc i64 %or169 to i1, !dbg !266
  br i1 %or.l170, label %or.merge172, label %or.rhs171, !dbg !266

or.rhs171:                                        ; preds = %or.merge166
  %self173 = load i64, ptr %self, align 8, !dbg !266, !tbaa !6
  %call174 = call i64 @Parser.check(i64 %self173, i64 59), !dbg !266
  br label %or.merge172, !dbg !266

or.merge172:                                      ; preds = %or.rhs171, %or.merge166
  %or175 = phi i64 [ 1, %or.merge166 ], [ %call174, %or.rhs171 ], !dbg !266
  %or.l176 = trunc i64 %or175 to i1, !dbg !266
  br i1 %or.l176, label %or.merge178, label %or.rhs177, !dbg !266

or.rhs177:                                        ; preds = %or.merge172
  %self179 = load i64, ptr %self, align 8, !dbg !266, !tbaa !6
  %call180 = call i64 @Parser.check(i64 %self179, i64 1), !dbg !266
  br label %or.merge178, !dbg !266

or.merge178:                                      ; preds = %or.rhs177, %or.merge172
  %or181 = phi i64 [ 1, %or.merge172 ], [ %call180, %or.rhs177 ], !dbg !266
  %cond182 = trunc i64 %or181 to i1, !dbg !266
  br i1 %cond182, label %then183, label %else184, !dbg !266

then183:                                          ; preds = %or.merge178
  %struct186 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !269
  %expr187 = load i64, ptr %expr, align 8, !dbg !269, !tbaa !6
  %field188 = getelementptr inbounds nuw { i64, i64 }, ptr %struct186, i32 0, i32 0, !dbg !269
  store i64 %expr187, ptr %field188, align 8, !dbg !269
  %field189 = getelementptr inbounds nuw { i64, i64 }, ptr %struct186, i32 0, i32 1, !dbg !269
  store i64 %call153, ptr %field189, align 8, !dbg !269
  %struct.i64190 = ptrtoint ptr %struct186 to i64, !dbg !269
  %shl191 = shl i64 %struct.i64190, 8, !dbg !269
  %enum192 = or i64 %shl191, 12, !dbg !269
  store i64 %enum192, ptr %expr, align 8, !dbg !269, !tbaa !6
  br label %merge185, !dbg !269

else184:                                          ; preds = %or.merge178
  %self193 = load i64, ptr %self, align 8, !dbg !269, !tbaa !6
  %call194 = call i64 @Parser.check(i64 %self193, i64 55), !dbg !269
  %cond195 = trunc i64 %call194 to i1, !dbg !269
  br i1 %cond195, label %then196, label %else197, !dbg !269

merge185:                                         ; preds = %merge198, %then183
  %ifval224 = phi i64 [ %enum192, %then183 ], [ %ifval223, %merge198 ], !dbg !268
  br label %merge151, !dbg !268

then196:                                          ; preds = %else184
  %self199 = load i64, ptr %self, align 8, !dbg !270, !tbaa !6
  %call200 = call i64 @Parser.parse_block(i64 %self199), !dbg !270
  %blk = alloca i64, align 8, !dbg !270
  store i64 %call200, ptr %blk, align 8, !dbg !270
    #dbg_declare(ptr %blk, !222, !DIExpression(), !271)
  %struct201 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !272
  %expr202 = load i64, ptr %expr, align 8, !dbg !272, !tbaa !6
  %field203 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct201, i32 0, i32 0, !dbg !272
  store i64 %expr202, ptr %field203, align 8, !dbg !272
  %field204 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct201, i32 0, i32 1, !dbg !272
  store i64 %call153, ptr %field204, align 8, !dbg !272
  %field205 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct201, i32 0, i32 2, !dbg !272
  store i64 0, ptr %field205, align 8, !dbg !272
  %shl206 = shl i64 %call200, 8, !dbg !272
  %enum207 = or i64 %shl206, 18, !dbg !272
  %field208 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct201, i32 0, i32 3, !dbg !272
  store i64 %enum207, ptr %field208, align 8, !dbg !272
  %struct.i64209 = ptrtoint ptr %struct201 to i64, !dbg !272
  %shl210 = shl i64 %struct.i64209, 8, !dbg !272
  %enum211 = or i64 %shl210, 13, !dbg !272
  store i64 %enum211, ptr %expr, align 8, !dbg !272, !tbaa !6
  br label %merge198, !dbg !272

else197:                                          ; preds = %else184
  %struct212 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !268
  %expr213 = load i64, ptr %expr, align 8, !dbg !268, !tbaa !6
  %field214 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct212, i32 0, i32 0, !dbg !268
  store i64 %expr213, ptr %field214, align 8, !dbg !268
  %field215 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct212, i32 0, i32 1, !dbg !268
  store i64 %call153, ptr %field215, align 8, !dbg !268
  %field216 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct212, i32 0, i32 2, !dbg !268
  store i64 0, ptr %field216, align 8, !dbg !268
  %self217 = load i64, ptr %self, align 8, !dbg !268, !tbaa !6
  %call218 = call i64 @Parser.parse_unary(i64 %self217), !dbg !268
  %field219 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct212, i32 0, i32 3, !dbg !268
  store i64 %call218, ptr %field219, align 8, !dbg !268
  %struct.i64220 = ptrtoint ptr %struct212 to i64, !dbg !268
  %shl221 = shl i64 %struct.i64220, 8, !dbg !268
  %enum222 = or i64 %shl221, 13, !dbg !268
  store i64 %enum222, ptr %expr, align 8, !dbg !268, !tbaa !6
  br label %merge198, !dbg !268

merge198:                                         ; preds = %else197, %then196
  %ifval223 = phi i64 [ %enum211, %then196 ], [ %enum222, %else197 ], !dbg !268
  br label %merge185, !dbg !268

then228:                                          ; preds = %else150
  %self231 = load i64, ptr %self, align 8, !dbg !273, !tbaa !6
  %call232 = call i64 @Parser.advance_pos(i64 %self231), !dbg !273
  %aw_pos = alloca i64, align 8, !dbg !273
  store i64 %call232, ptr %aw_pos, align 8, !dbg !273
    #dbg_declare(ptr %aw_pos, !223, !DIExpression(), !274)
  %struct233 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !275
  %expr234 = load i64, ptr %expr, align 8, !dbg !275, !tbaa !6
  %field235 = getelementptr inbounds nuw { i64, i64 }, ptr %struct233, i32 0, i32 0, !dbg !275
  store i64 %expr234, ptr %field235, align 8, !dbg !275
  %field236 = getelementptr inbounds nuw { i64, i64 }, ptr %struct233, i32 0, i32 1, !dbg !275
  store i64 %call232, ptr %field236, align 8, !dbg !275
  %struct.i64237 = ptrtoint ptr %struct233 to i64, !dbg !275
  %shl238 = shl i64 %struct.i64237, 8, !dbg !275
  %enum239 = or i64 %shl238, 23, !dbg !275
  store i64 %enum239, ptr %expr, align 8, !dbg !275, !tbaa !6
  br label %merge230, !dbg !275

else229:                                          ; preds = %else150
  br label %while.end, !dbg !234

merge230:                                         ; preds = %post.break240, %then228
  %ifval241 = phi i64 [ %enum239, %then228 ], [ 0, %post.break240 ], !dbg !234
  br label %merge151, !dbg !234

post.break240:                                    ; No predecessors!
  br label %merge230, !dbg !234
}

define i64 @Parser.parse_primary(i64 %0) !dbg !276 {
entry:
  %self = alloca i64, align 8, !dbg !229
  store i64 %0, ptr %self, align 8, !dbg !229
  %self1 = load i64, ptr %self, align 8, !dbg !284, !tbaa !6
  %call = call i64 @Parser.cur_pos(i64 %self1), !dbg !284
  %pos = alloca i64, align 8, !dbg !284
  store i64 %call, ptr %pos, align 8, !dbg !284
    #dbg_declare(ptr %pos, !278, !DIExpression(), !285)
  %self2 = load i64, ptr %self, align 8, !dbg !284, !tbaa !6
  %call3 = call i64 @Parser.check(i64 %self2, i64 4), !dbg !284
  %cond = trunc i64 %call3 to i1, !dbg !284
  br i1 %cond, label %then, label %else, !dbg !284

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !286
  %self4 = load i64, ptr %self, align 8, !dbg !286, !tbaa !6
  %call5 = call i64 @Parser.advance_lexeme(i64 %self4), !dbg !286
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !286
  store i64 %call5, ptr %field, align 8, !dbg !286
  %field6 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !286
  store i64 %call, ptr %field6, align 8, !dbg !286
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !286
  %shl = shl i64 %struct.i64, 8, !dbg !286
  %enum = or i64 %shl, 1, !dbg !286
  ret i64 %enum, !dbg !286

else:                                             ; preds = %entry
  br label %merge, !dbg !286

merge:                                            ; preds = %else
  %self7 = load i64, ptr %self, align 8, !dbg !286, !tbaa !6
  %call8 = call i64 @Parser.check(i64 %self7, i64 5), !dbg !286
  %cond9 = trunc i64 %call8 to i1, !dbg !286
  br i1 %cond9, label %then10, label %else11, !dbg !286

then10:                                           ; preds = %merge
  %struct13 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !287
  %self14 = load i64, ptr %self, align 8, !dbg !287, !tbaa !6
  %call15 = call i64 @Parser.advance_lexeme(i64 %self14), !dbg !287
  %field16 = getelementptr inbounds nuw { i64, i64 }, ptr %struct13, i32 0, i32 0, !dbg !287
  store i64 %call15, ptr %field16, align 8, !dbg !287
  %field17 = getelementptr inbounds nuw { i64, i64 }, ptr %struct13, i32 0, i32 1, !dbg !287
  store i64 %call, ptr %field17, align 8, !dbg !287
  %struct.i6418 = ptrtoint ptr %struct13 to i64, !dbg !287
  %shl19 = shl i64 %struct.i6418, 8, !dbg !287
  %enum20 = or i64 %shl19, 2, !dbg !287
  ret i64 %enum20, !dbg !287

else11:                                           ; preds = %merge
  br label %merge12, !dbg !287

merge12:                                          ; preds = %else11
  %self21 = load i64, ptr %self, align 8, !dbg !287, !tbaa !6
  %call22 = call i64 @Parser.check(i64 %self21, i64 6), !dbg !287
  %cond23 = trunc i64 %call22 to i1, !dbg !287
  br i1 %cond23, label %then24, label %else25, !dbg !287

then24:                                           ; preds = %merge12
  %self27 = load i64, ptr %self, align 8, !dbg !288, !tbaa !6
  %call28 = call i64 @Parser.advance_lexeme(i64 %self27), !dbg !288
  %lex = alloca i64, align 8, !dbg !288
  store i64 %call28, ptr %lex, align 8, !dbg !288
    #dbg_declare(ptr %lex, !279, !DIExpression(), !289)
  %self29 = load i64, ptr %self, align 8, !dbg !290, !tbaa !6
  %call30 = call i64 @Parser.parse_interp_string(i64 %self29, i64 %call28, i64 %call, i64 0), !dbg !290
  ret i64 %call30, !dbg !290

else25:                                           ; preds = %merge12
  br label %merge26, !dbg !290

merge26:                                          ; preds = %else25
  %self31 = load i64, ptr %self, align 8, !dbg !290, !tbaa !6
  %call32 = call i64 @Parser.check(i64 %self31, i64 7), !dbg !290
  %cond33 = trunc i64 %call32 to i1, !dbg !290
  br i1 %cond33, label %then34, label %else35, !dbg !290

then34:                                           ; preds = %merge26
  %struct37 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !291
  %self38 = load i64, ptr %self, align 8, !dbg !291, !tbaa !6
  %call39 = call i64 @Parser.advance_lexeme(i64 %self38), !dbg !291
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 0, !dbg !291
  store i64 %call39, ptr %field40, align 8, !dbg !291
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 1, !dbg !291
  store i64 %call, ptr %field41, align 8, !dbg !291
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 2, !dbg !291
  store i64 1, ptr %field42, align 8, !dbg !291
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct37, i32 0, i32 3, !dbg !291
  store i64 0, ptr %field43, align 8, !dbg !291
  %struct.i6444 = ptrtoint ptr %struct37 to i64, !dbg !291
  %shl45 = shl i64 %struct.i6444, 8, !dbg !291
  %enum46 = or i64 %shl45, 3, !dbg !291
  ret i64 %enum46, !dbg !291

else35:                                           ; preds = %merge26
  br label %merge36, !dbg !291

merge36:                                          ; preds = %else35
  %self47 = load i64, ptr %self, align 8, !dbg !291, !tbaa !6
  %call48 = call i64 @Parser.check(i64 %self47, i64 8), !dbg !291
  %cond49 = trunc i64 %call48 to i1, !dbg !291
  br i1 %cond49, label %then50, label %else51, !dbg !291

then50:                                           ; preds = %merge36
  %self53 = load i64, ptr %self, align 8, !dbg !292, !tbaa !6
  %call54 = call i64 @Parser.advance_lexeme(i64 %self53), !dbg !292
  %lex55 = alloca i64, align 8, !dbg !292
  store i64 %call54, ptr %lex55, align 8, !dbg !292
    #dbg_declare(ptr %lex55, !280, !DIExpression(), !293)
  %self56 = load i64, ptr %self, align 8, !dbg !294, !tbaa !6
  %call57 = call i64 @Parser.parse_interp_string(i64 %self56, i64 %call54, i64 %call, i64 1), !dbg !294
  ret i64 %call57, !dbg !294

else51:                                           ; preds = %merge36
  br label %merge52, !dbg !294

merge52:                                          ; preds = %else51
  %self58 = load i64, ptr %self, align 8, !dbg !294, !tbaa !6
  %call59 = call i64 @Parser.check(i64 %self58, i64 9), !dbg !294
  %cond60 = trunc i64 %call59 to i1, !dbg !294
  br i1 %cond60, label %then61, label %else62, !dbg !294

then61:                                           ; preds = %merge52
  %struct64 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !295
  %self65 = load i64, ptr %self, align 8, !dbg !295, !tbaa !6
  %call66 = call i64 @Parser.advance_lexeme(i64 %self65), !dbg !295
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct64, i32 0, i32 0, !dbg !295
  store i64 %call66, ptr %field67, align 8, !dbg !295
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct64, i32 0, i32 1, !dbg !295
  store i64 %call, ptr %field68, align 8, !dbg !295
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct64, i32 0, i32 2, !dbg !295
  store i64 1, ptr %field69, align 8, !dbg !295
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct64, i32 0, i32 3, !dbg !295
  store i64 1, ptr %field70, align 8, !dbg !295
  %struct.i6471 = ptrtoint ptr %struct64 to i64, !dbg !295
  %shl72 = shl i64 %struct.i6471, 8, !dbg !295
  %enum73 = or i64 %shl72, 3, !dbg !295
  ret i64 %enum73, !dbg !295

else62:                                           ; preds = %merge52
  br label %merge63, !dbg !295

merge63:                                          ; preds = %else62
  %self74 = load i64, ptr %self, align 8, !dbg !295, !tbaa !6
  %call75 = call i64 @Parser.check(i64 %self74, i64 33), !dbg !295
  %cond76 = trunc i64 %call75 to i1, !dbg !295
  br i1 %cond76, label %then77, label %else78, !dbg !295

then77:                                           ; preds = %merge63
  %self80 = load i64, ptr %self, align 8, !dbg !295, !tbaa !6
  %call81 = call i64 @Parser.advance(i64 %self80), !dbg !295
  %struct82 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !296
  %field83 = getelementptr inbounds nuw { i64, i64 }, ptr %struct82, i32 0, i32 0, !dbg !296
  store i64 1, ptr %field83, align 8, !dbg !296
  %field84 = getelementptr inbounds nuw { i64, i64 }, ptr %struct82, i32 0, i32 1, !dbg !296
  store i64 %call, ptr %field84, align 8, !dbg !296
  %struct.i6485 = ptrtoint ptr %struct82 to i64, !dbg !296
  %shl86 = shl i64 %struct.i6485, 8, !dbg !296
  %enum87 = or i64 %shl86, 4, !dbg !296
  ret i64 %enum87, !dbg !296

else78:                                           ; preds = %merge63
  br label %merge79, !dbg !296

merge79:                                          ; preds = %else78
  %self88 = load i64, ptr %self, align 8, !dbg !296, !tbaa !6
  %call89 = call i64 @Parser.check(i64 %self88, i64 34), !dbg !296
  %cond90 = trunc i64 %call89 to i1, !dbg !296
  br i1 %cond90, label %then91, label %else92, !dbg !296

then91:                                           ; preds = %merge79
  %self94 = load i64, ptr %self, align 8, !dbg !296, !tbaa !6
  %call95 = call i64 @Parser.advance(i64 %self94), !dbg !296
  %struct96 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !297
  %field97 = getelementptr inbounds nuw { i64, i64 }, ptr %struct96, i32 0, i32 0, !dbg !297
  store i64 0, ptr %field97, align 8, !dbg !297
  %field98 = getelementptr inbounds nuw { i64, i64 }, ptr %struct96, i32 0, i32 1, !dbg !297
  store i64 %call, ptr %field98, align 8, !dbg !297
  %struct.i6499 = ptrtoint ptr %struct96 to i64, !dbg !297
  %shl100 = shl i64 %struct.i6499, 8, !dbg !297
  %enum101 = or i64 %shl100, 4, !dbg !297
  ret i64 %enum101, !dbg !297

else92:                                           ; preds = %merge79
  br label %merge93, !dbg !297

merge93:                                          ; preds = %else92
  %self102 = load i64, ptr %self, align 8, !dbg !297, !tbaa !6
  %call103 = call i64 @Parser.check(i64 %self102, i64 35), !dbg !297
  %cond104 = trunc i64 %call103 to i1, !dbg !297
  br i1 %cond104, label %then105, label %else106, !dbg !297

then105:                                          ; preds = %merge93
  %self108 = load i64, ptr %self, align 8, !dbg !297, !tbaa !6
  %call109 = call i64 @Parser.advance(i64 %self108), !dbg !297
  %struct110 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !298
  %field111 = getelementptr inbounds nuw { i64, i64 }, ptr %struct110, i32 0, i32 0, !dbg !298
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field111, align 8, !dbg !298
  %field112 = getelementptr inbounds nuw { i64, i64 }, ptr %struct110, i32 0, i32 1, !dbg !298
  store i64 %call, ptr %field112, align 8, !dbg !298
  %struct.i64113 = ptrtoint ptr %struct110 to i64, !dbg !298
  %shl114 = shl i64 %struct.i64113, 8, !dbg !298
  %enum115 = or i64 %shl114, 0, !dbg !298
  ret i64 %enum115, !dbg !298

else106:                                          ; preds = %merge93
  br label %merge107, !dbg !298

merge107:                                         ; preds = %else106
  %self116 = load i64, ptr %self, align 8, !dbg !298, !tbaa !6
  %call117 = call i64 @Parser.check(i64 %self116, i64 41), !dbg !298
  %cond118 = trunc i64 %call117 to i1, !dbg !298
  br i1 %cond118, label %then119, label %else120, !dbg !298

then119:                                          ; preds = %merge107
  %self122 = load i64, ptr %self, align 8, !dbg !298, !tbaa !6
  %call123 = call i64 @Parser.advance(i64 %self122), !dbg !298
  %struct124 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !299
  %field125 = getelementptr inbounds nuw { i64, i64 }, ptr %struct124, i32 0, i32 0, !dbg !299
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field125, align 8, !dbg !299
  %field126 = getelementptr inbounds nuw { i64, i64 }, ptr %struct124, i32 0, i32 1, !dbg !299
  store i64 %call, ptr %field126, align 8, !dbg !299
  %struct.i64127 = ptrtoint ptr %struct124 to i64, !dbg !299
  %shl128 = shl i64 %struct.i64127, 8, !dbg !299
  %enum129 = or i64 %shl128, 0, !dbg !299
  ret i64 %enum129, !dbg !299

else120:                                          ; preds = %merge107
  br label %merge121, !dbg !299

merge121:                                         ; preds = %else120
  %self130 = load i64, ptr %self, align 8, !dbg !299, !tbaa !6
  %call131 = call i64 @Parser.check(i64 %self130, i64 3), !dbg !299
  %cond132 = trunc i64 %call131 to i1, !dbg !299
  br i1 %cond132, label %then133, label %else134, !dbg !299

then133:                                          ; preds = %merge121
  %self136 = load i64, ptr %self, align 8, !dbg !300, !tbaa !6
  %call137 = call i64 @Parser.advance_lexeme(i64 %self136), !dbg !300
  %name = alloca i64, align 8, !dbg !300
  store i64 %call137, ptr %name, align 8, !dbg !300
    #dbg_declare(ptr %name, !281, !DIExpression(), !301)
  %self138 = load i64, ptr %self, align 8, !dbg !300, !tbaa !6
  %call139 = call i64 @Parser.maybe_consume_expr_type_args(i64 %self138, i64 %call137), !dbg !300
  %self140 = load i64, ptr %self, align 8, !dbg !300, !tbaa !6
  %call141 = call i64 @Parser.check(i64 %self140, i64 55), !dbg !300
  %and.l = trunc i64 %call141 to i1, !dbg !300
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !300

else134:                                          ; preds = %merge121
  br label %merge135, !dbg !302

merge135:                                         ; preds = %else134
  %self156 = load i64, ptr %self, align 8, !dbg !302, !tbaa !6
  %call157 = call i64 @Parser.check(i64 %self156, i64 53), !dbg !302
  %cond158 = trunc i64 %call157 to i1, !dbg !302
  br i1 %cond158, label %then159, label %else160, !dbg !302

and.rhs:                                          ; preds = %then133
  %self142 = load i64, ptr %self, align 8, !dbg !300, !tbaa !6
  %call143 = call i64 @Parser.looks_like_struct_literal_body(i64 %self142), !dbg !300
  %and.r = trunc i64 %call143 to i1, !dbg !300
  br label %and.merge, !dbg !300

and.merge:                                        ; preds = %and.rhs, %then133
  %and = phi i64 [ 0, %then133 ], [ %call143, %and.rhs ], !dbg !300
  %cond144 = trunc i64 %and to i1, !dbg !300
  br i1 %cond144, label %then145, label %else146, !dbg !300

then145:                                          ; preds = %and.merge
  %self148 = load i64, ptr %self, align 8, !dbg !303, !tbaa !6
  %call149 = call i64 @Parser.parse_struct_literal(i64 %self148, i64 %call137, i64 %call), !dbg !303
  ret i64 %call149, !dbg !303

else146:                                          ; preds = %and.merge
  br label %merge147, !dbg !303

merge147:                                         ; preds = %else146
  %struct150 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !302
  %field151 = getelementptr inbounds nuw { i64, i64 }, ptr %struct150, i32 0, i32 0, !dbg !302
  store i64 %call137, ptr %field151, align 8, !dbg !302
  %field152 = getelementptr inbounds nuw { i64, i64 }, ptr %struct150, i32 0, i32 1, !dbg !302
  store i64 %call, ptr %field152, align 8, !dbg !302
  %struct.i64153 = ptrtoint ptr %struct150 to i64, !dbg !302
  %shl154 = shl i64 %struct.i64153, 8, !dbg !302
  %enum155 = or i64 %shl154, 0, !dbg !302
  ret i64 %enum155, !dbg !302

then159:                                          ; preds = %merge135
  %self162 = load i64, ptr %self, align 8, !dbg !302, !tbaa !6
  %call163 = call i64 @Parser.advance(i64 %self162), !dbg !302
  %self164 = load i64, ptr %self, align 8, !dbg !302, !tbaa !6
  %call165 = call i64 @Parser.skip_newlines(i64 %self164), !dbg !302
  %self166 = load i64, ptr %self, align 8, !dbg !304, !tbaa !6
  %call167 = call i64 @Parser.parse_expr(i64 %self166), !dbg !304
  %inner = alloca i64, align 8, !dbg !304
  store i64 %call167, ptr %inner, align 8, !dbg !304
    #dbg_declare(ptr %inner, !282, !DIExpression(), !305)
  %self168 = load i64, ptr %self, align 8, !dbg !304, !tbaa !6
  %call169 = call i64 @Parser.skip_newlines(i64 %self168), !dbg !304
  %self170 = load i64, ptr %self, align 8, !dbg !304, !tbaa !6
  %call171 = call i64 @Parser.expect(i64 %self170, i64 54), !dbg !304
  ret i64 %call167, !dbg !306

else160:                                          ; preds = %merge135
  br label %merge161, !dbg !306

merge161:                                         ; preds = %else160
  %self172 = load i64, ptr %self, align 8, !dbg !306, !tbaa !6
  %call173 = call i64 @Parser.check(i64 %self172, i64 57), !dbg !306
  %cond174 = trunc i64 %call173 to i1, !dbg !306
  br i1 %cond174, label %then175, label %else176, !dbg !306

then175:                                          ; preds = %merge161
  %self178 = load i64, ptr %self, align 8, !dbg !307, !tbaa !6
  %call179 = call i64 @Parser.parse_array_literal(i64 %self178), !dbg !307
  ret i64 %call179, !dbg !307

else176:                                          ; preds = %merge161
  br label %merge177, !dbg !307

merge177:                                         ; preds = %else176
  %self180 = load i64, ptr %self, align 8, !dbg !307, !tbaa !6
  %call181 = call i64 @Parser.check(i64 %self180, i64 20), !dbg !307
  %cond182 = trunc i64 %call181 to i1, !dbg !307
  br i1 %cond182, label %then183, label %else184, !dbg !307

then183:                                          ; preds = %merge177
  %self186 = load i64, ptr %self, align 8, !dbg !308, !tbaa !6
  %call187 = call i64 @Parser.parse_if_expr(i64 %self186), !dbg !308
  ret i64 %call187, !dbg !308

else184:                                          ; preds = %merge177
  br label %merge185, !dbg !308

merge185:                                         ; preds = %else184
  %self188 = load i64, ptr %self, align 8, !dbg !308, !tbaa !6
  %call189 = call i64 @Parser.check(i64 %self188, i64 22), !dbg !308
  %cond190 = trunc i64 %call189 to i1, !dbg !308
  br i1 %cond190, label %then191, label %else192, !dbg !308

then191:                                          ; preds = %merge185
  %self194 = load i64, ptr %self, align 8, !dbg !309, !tbaa !6
  %call195 = call i64 @Parser.parse_match_expr(i64 %self194), !dbg !309
  ret i64 %call195, !dbg !309

else192:                                          ; preds = %merge185
  br label %merge193, !dbg !309

merge193:                                         ; preds = %else192
  %self196 = load i64, ptr %self, align 8, !dbg !309, !tbaa !6
  %call197 = call i64 @Parser.check(i64 %self196, i64 45), !dbg !309
  %cond198 = trunc i64 %call197 to i1, !dbg !309
  br i1 %cond198, label %then199, label %else200, !dbg !309

then199:                                          ; preds = %merge193
  %self202 = load i64, ptr %self, align 8, !dbg !310, !tbaa !6
  %call203 = call i64 @Parser.parse_unsafe_expr(i64 %self202), !dbg !310
  ret i64 %call203, !dbg !310

else200:                                          ; preds = %merge193
  br label %merge201, !dbg !310

merge201:                                         ; preds = %else200
  %self204 = load i64, ptr %self, align 8, !dbg !310, !tbaa !6
  %call205 = call i64 @Parser.check(i64 %self204, i64 79), !dbg !310
  %cond206 = trunc i64 %call205 to i1, !dbg !310
  br i1 %cond206, label %then207, label %else208, !dbg !310

then207:                                          ; preds = %merge201
  %self210 = load i64, ptr %self, align 8, !dbg !311, !tbaa !6
  %call211 = call i64 @Parser.parse_closure(i64 %self210), !dbg !311
  ret i64 %call211, !dbg !311

else208:                                          ; preds = %merge201
  br label %merge209, !dbg !311

merge209:                                         ; preds = %else208
  %self212 = load i64, ptr %self, align 8, !dbg !311, !tbaa !6
  %call213 = call i64 @Parser.check(i64 %self212, i64 65), !dbg !311
  %cond214 = trunc i64 %call213 to i1, !dbg !311
  br i1 %cond214, label %then215, label %else216, !dbg !311

then215:                                          ; preds = %merge209
  %self218 = load i64, ptr %self, align 8, !dbg !312, !tbaa !6
  %call219 = call i64 @Parser.advance_pos(i64 %self218), !dbg !312
  %spread_pos = alloca i64, align 8, !dbg !312
  store i64 %call219, ptr %spread_pos, align 8, !dbg !312
    #dbg_declare(ptr %spread_pos, !283, !DIExpression(), !313)
  %struct220 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !314
  %field221 = getelementptr inbounds nuw { i64, i64 }, ptr %struct220, i32 0, i32 0, !dbg !314
  store i64 %call219, ptr %field221, align 8, !dbg !314
  %self222 = load i64, ptr %self, align 8, !dbg !314, !tbaa !6
  %call223 = call i64 @Parser.parse_expr(i64 %self222), !dbg !314
  %field224 = getelementptr inbounds nuw { i64, i64 }, ptr %struct220, i32 0, i32 1, !dbg !314
  store i64 %call223, ptr %field224, align 8, !dbg !314
  %struct.i64225 = ptrtoint ptr %struct220 to i64, !dbg !314
  %shl226 = shl i64 %struct.i64225, 8, !dbg !314
  %enum227 = or i64 %shl226, 21, !dbg !314
  ret i64 %enum227, !dbg !314

else216:                                          ; preds = %merge209
  br label %merge217, !dbg !314

merge217:                                         ; preds = %else216
  %self228 = load i64, ptr %self, align 8, !dbg !314, !tbaa !6
  %self229 = load i64, ptr %self, align 8, !dbg !314, !tbaa !6
  %call230 = call i64 @Parser.cur_kind(i64 %self229), !dbg !314
  %call231 = call i64 @token_name(i64 %call230), !dbg !314
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %call231), !dbg !314
  %call232 = call i64 @Parser.error(i64 %self228, i64 %call, i64 %concat), !dbg !314
  %self233 = load i64, ptr %self, align 8, !dbg !314, !tbaa !6
  %call234 = call i64 @Parser.at_end(i64 %self233), !dbg !314
  %not.cmp = icmp eq i64 %call234, 0, !dbg !314
  %not = zext i1 %not.cmp to i64, !dbg !314
  %cond235 = trunc i64 %not to i1, !dbg !314
  br i1 %cond235, label %then236, label %else237, !dbg !314

then236:                                          ; preds = %merge217
  %self239 = load i64, ptr %self, align 8, !dbg !314, !tbaa !6
  %call240 = call i64 @Parser.advance(i64 %self239), !dbg !314
  br label %merge238, !dbg !314

else237:                                          ; preds = %merge217
  br label %merge238, !dbg !314

merge238:                                         ; preds = %else237, %then236
  %ifval = phi i64 [ %call240, %then236 ], [ 0, %else237 ], !dbg !314
  %struct241 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !315
  %field242 = getelementptr inbounds nuw { i64, i64 }, ptr %struct241, i32 0, i32 0, !dbg !315
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field242, align 8, !dbg !315
  %field243 = getelementptr inbounds nuw { i64, i64 }, ptr %struct241, i32 0, i32 1, !dbg !315
  store i64 %call, ptr %field243, align 8, !dbg !315
  %struct.i64244 = ptrtoint ptr %struct241 to i64, !dbg !315
  %shl245 = shl i64 %struct.i64244, 8, !dbg !315
  %enum246 = or i64 %shl245, 0, !dbg !315
  ret i64 %enum246, !dbg !315
}

declare i64 @Parser.error(i64, i64, i64)

declare i64 @Parser.cur_pos(i64)

declare i64 @Parser.expect(i64, i64)

declare i64 @Parser.expect_lexeme(i64, i64)

declare i64 @List.new()

declare i64 @Parser.skip_newlines(i64)

declare i64 @Parser.at_end(i64)

declare i64 @List.len(i64)

declare i64 @List.push(i64, i64)

declare i64 @Parser.expect_pos(i64, i64)

declare i64 @Parser.parse_block(i64)

declare i64 @Parser.advance_lexeme(i64)

declare i64 @Parser.parse_interp_string(i64, i64, i64, i64)

define i64 @Parser.maybe_consume_expr_type_args(i64 %0, i64 %1) !dbg !316 {
entry:
  %self = alloca i64, align 8, !dbg !329
  store i64 %0, ptr %self, align 8, !dbg !329
  %_name = alloca i64, align 8, !dbg !329
  store i64 %1, ptr %_name, align 8, !dbg !329
  %self1 = load i64, ptr %self, align 8, !dbg !329, !tbaa !6
  %call = call i64 @Parser.check(i64 %self1, i64 69), !dbg !329
  %not.cmp = icmp eq i64 %call, 0, !dbg !329
  %not = zext i1 %not.cmp to i64, !dbg !329
  %cond = trunc i64 %not to i1, !dbg !329
  br i1 %cond, label %then, label %else, !dbg !329

then:                                             ; preds = %entry
  ret i64 0, !dbg !337

else:                                             ; preds = %entry
  br label %merge, !dbg !337

merge:                                            ; preds = %else
  %self2 = load i64, ptr %self, align 8, !dbg !338, !tbaa !6
  %s.ptr = inttoptr i64 %self2 to ptr, !dbg !338
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !338
  %tokens = load i64, ptr %field, align 8, !dbg !338
  %call3 = call i64 @__token_list_len(i64 %tokens), !dbg !338
  %toks_len = alloca i64, align 8, !dbg !338
  store i64 %call3, ptr %toks_len, align 8, !dbg !338
    #dbg_declare(ptr %toks_len, !318, !DIExpression(), !339)
  %probe = alloca i64, align 8, !dbg !340
  %self4 = load i64, ptr %self, align 8, !dbg !340, !tbaa !6
  %s.ptr5 = inttoptr i64 %self4 to ptr, !dbg !340
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !340
  %pos = load i64, ptr %field6, align 8, !dbg !340
  store i64 %pos, ptr %probe, align 8, !dbg !340, !tbaa !6
    #dbg_declare(ptr %probe, !319, !DIExpression(), !341)
  %depth = alloca i64, align 8, !dbg !342
  store i64 0, ptr %depth, align 8, !dbg !342, !tbaa !6
    #dbg_declare(ptr %depth, !320, !DIExpression(), !343)
  %should_consume = alloca i64, align 8, !dbg !344
  store i64 0, ptr %should_consume, align 8, !dbg !344, !tbaa !6
    #dbg_declare(ptr %should_consume, !321, !DIExpression(), !345)
  %steps = alloca i64, align 8, !dbg !346
  store i64 0, ptr %steps, align 8, !dbg !346, !tbaa !6
    #dbg_declare(ptr %steps, !322, !DIExpression(), !347)
  br label %while.cond, !dbg !348

while.cond:                                       ; preds = %merge20, %merge
  %probe7 = load i64, ptr %probe, align 8, !dbg !348, !tbaa !6
  %lt = icmp slt i64 %probe7, %call3, !dbg !348
  %lt.i64 = zext i1 %lt to i64, !dbg !348
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !348
  br i1 %cond8, label %while.body, label %while.end, !dbg !348

while.body:                                       ; preds = %while.cond
  %steps9 = load i64, ptr %steps, align 8, !dbg !348, !tbaa !6
  %ge = icmp sge i64 %steps9, 1024, !dbg !348
  %ge.i64 = zext i1 %ge to i64, !dbg !348
  %cond10 = trunc i64 %ge.i64 to i1, !dbg !348
  br i1 %cond10, label %then11, label %else12, !dbg !348

while.end:                                        ; preds = %then136, %merge123, %then78, %merge64, %then33, %then11, %while.cond
  %should_consume148 = load i64, ptr %should_consume, align 8, !dbg !349, !tbaa !6
  %not.cmp149 = icmp eq i64 %should_consume148, 0, !dbg !349
  %not150 = zext i1 %not.cmp149 to i64, !dbg !349
  %cond151 = trunc i64 %not150 to i1, !dbg !349
  br i1 %cond151, label %then152, label %else153, !dbg !349

then11:                                           ; preds = %while.body
  br label %while.end, !dbg !350

else12:                                           ; preds = %while.body
  br label %merge13, !dbg !350

merge13:                                          ; preds = %else12, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else12 ], !dbg !350
  %self14 = load i64, ptr %self, align 8, !dbg !351, !tbaa !6
  %probe15 = load i64, ptr %probe, align 8, !dbg !351, !tbaa !6
  %call16 = call i64 @Parser.token_kind_at(i64 %self14, i64 %probe15), !dbg !351
  %k = alloca i64, align 8, !dbg !351
  store i64 %call16, ptr %k, align 8, !dbg !351
    #dbg_declare(ptr %k, !323, !DIExpression(), !352)
  %eq = icmp eq i64 %call16, 69, !dbg !351
  %eq.i64 = zext i1 %eq to i64, !dbg !351
  %cond17 = trunc i64 %eq.i64 to i1, !dbg !351
  br i1 %cond17, label %then18, label %else19, !dbg !351

post.break:                                       ; No predecessors!
  br label %merge13, !dbg !350

then18:                                           ; preds = %merge13
  %cur = load i64, ptr %depth, align 8, !dbg !353
  %addaug = add i64 %cur, 1, !dbg !353
  store i64 %addaug, ptr %depth, align 8, !dbg !353, !tbaa !6
  %cur21 = load i64, ptr %probe, align 8, !dbg !354
  %addaug22 = add i64 %cur21, 1, !dbg !354
  store i64 %addaug22, ptr %probe, align 8, !dbg !354, !tbaa !6
  br label %merge20, !dbg !354

else19:                                           ; preds = %merge13
  %eq23 = icmp eq i64 %call16, 70, !dbg !354
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !354
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !354
  br i1 %cond25, label %then26, label %else27, !dbg !354

merge20:                                          ; preds = %merge28, %then18
  %ifval145 = phi i64 [ 1, %then18 ], [ %ifval144, %merge28 ], !dbg !355
  %cur146 = load i64, ptr %steps, align 8, !dbg !349
  %addaug147 = add i64 %cur146, 1, !dbg !349
  store i64 %addaug147, ptr %steps, align 8, !dbg !349, !tbaa !6
  br label %while.cond, !dbg !349

then26:                                           ; preds = %else19
  %depth29 = load i64, ptr %depth, align 8, !dbg !354, !tbaa !6
  %eq30 = icmp eq i64 %depth29, 0, !dbg !354
  %eq.i6431 = zext i1 %eq30 to i64, !dbg !354
  %cond32 = trunc i64 %eq.i6431 to i1, !dbg !354
  br i1 %cond32, label %then33, label %else34, !dbg !354

else27:                                           ; preds = %else19
  %eq68 = icmp eq i64 %call16, 83, !dbg !356
  %eq.i6469 = zext i1 %eq68 to i64, !dbg !356
  %cond70 = trunc i64 %eq.i6469 to i1, !dbg !356
  br i1 %cond70, label %then71, label %else72, !dbg !356

merge28:                                          ; preds = %merge73, %merge47
  %ifval144 = phi i64 [ %ifval67, %merge47 ], [ %ifval143, %merge73 ], !dbg !355
  br label %merge20, !dbg !355

then33:                                           ; preds = %then26
  br label %while.end, !dbg !357

else34:                                           ; preds = %then26
  br label %merge35, !dbg !357

merge35:                                          ; preds = %else34, %post.break36
  %ifval37 = phi i64 [ 0, %post.break36 ], [ 0, %else34 ], !dbg !357
  %cur38 = load i64, ptr %depth, align 8, !dbg !358
  %subaug = sub i64 %cur38, 1, !dbg !358
  store i64 %subaug, ptr %depth, align 8, !dbg !358, !tbaa !6
  %cur39 = load i64, ptr %probe, align 8, !dbg !359
  %addaug40 = add i64 %cur39, 1, !dbg !359
  store i64 %addaug40, ptr %probe, align 8, !dbg !359, !tbaa !6
  %depth41 = load i64, ptr %depth, align 8, !dbg !359, !tbaa !6
  %eq42 = icmp eq i64 %depth41, 0, !dbg !359
  %eq.i6443 = zext i1 %eq42 to i64, !dbg !359
  %cond44 = trunc i64 %eq.i6443 to i1, !dbg !359
  br i1 %cond44, label %then45, label %else46, !dbg !359

post.break36:                                     ; No predecessors!
  br label %merge35, !dbg !357

then45:                                           ; preds = %merge35
  %self48 = load i64, ptr %self, align 8, !dbg !360, !tbaa !6
  %probe49 = load i64, ptr %probe, align 8, !dbg !360, !tbaa !6
  %call50 = call i64 @Parser.token_kind_at(i64 %self48, i64 %probe49), !dbg !360
  %next = alloca i64, align 8, !dbg !360
  store i64 %call50, ptr %next, align 8, !dbg !360
    #dbg_declare(ptr %next, !324, !DIExpression(), !361)
  %eq51 = icmp eq i64 %call50, 60, !dbg !360
  %eq.i6452 = zext i1 %eq51 to i64, !dbg !360
  %or.l = trunc i64 %eq.i6452 to i1, !dbg !360
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !360

else46:                                           ; preds = %merge35
  br label %merge47, !dbg !356

merge47:                                          ; preds = %else46, %post.break66
  %ifval67 = phi i64 [ 0, %post.break66 ], [ 0, %else46 ], !dbg !356
  br label %merge28, !dbg !356

or.rhs:                                           ; preds = %then45
  %eq53 = icmp eq i64 %call50, 53, !dbg !360
  %eq.i6454 = zext i1 %eq53 to i64, !dbg !360
  br label %or.merge, !dbg !360

or.merge:                                         ; preds = %or.rhs, %then45
  %or = phi i64 [ 1, %then45 ], [ %eq.i6454, %or.rhs ], !dbg !360
  %or.l55 = trunc i64 %or to i1, !dbg !360
  br i1 %or.l55, label %or.merge57, label %or.rhs56, !dbg !360

or.rhs56:                                         ; preds = %or.merge
  %eq58 = icmp eq i64 %call50, 55, !dbg !360
  %eq.i6459 = zext i1 %eq58 to i64, !dbg !360
  br label %or.merge57, !dbg !360

or.merge57:                                       ; preds = %or.rhs56, %or.merge
  %or60 = phi i64 [ 1, %or.merge ], [ %eq.i6459, %or.rhs56 ], !dbg !360
  %cond61 = trunc i64 %or60 to i1, !dbg !360
  br i1 %cond61, label %then62, label %else63, !dbg !360

then62:                                           ; preds = %or.merge57
  store i64 1, ptr %should_consume, align 8, !dbg !362, !tbaa !6
  br label %merge64, !dbg !362

else63:                                           ; preds = %or.merge57
  br label %merge64, !dbg !362

merge64:                                          ; preds = %else63, %then62
  %ifval65 = phi i64 [ 1, %then62 ], [ 0, %else63 ], !dbg !362
  br label %while.end, !dbg !356

post.break66:                                     ; No predecessors!
  br label %merge47, !dbg !356

then71:                                           ; preds = %else27
  %depth74 = load i64, ptr %depth, align 8, !dbg !356, !tbaa !6
  %eq75 = icmp eq i64 %depth74, 0, !dbg !356
  %eq.i6476 = zext i1 %eq75 to i64, !dbg !356
  %cond77 = trunc i64 %eq.i6476 to i1, !dbg !356
  br i1 %cond77, label %then78, label %else79, !dbg !356

else72:                                           ; preds = %else27
  %eq127 = icmp eq i64 %call16, 2, !dbg !363
  %eq.i64128 = zext i1 %eq127 to i64, !dbg !363
  %or.l129 = trunc i64 %eq.i64128 to i1, !dbg !363
  br i1 %or.l129, label %or.merge131, label %or.rhs130, !dbg !363

merge73:                                          ; preds = %merge138, %merge101
  %ifval143 = phi i64 [ %ifval126, %merge101 ], [ %ifval142, %merge138 ], !dbg !355
  br label %merge28, !dbg !355

then78:                                           ; preds = %then71
  br label %while.end, !dbg !364

else79:                                           ; preds = %then71
  br label %merge80, !dbg !364

merge80:                                          ; preds = %else79, %post.break81
  %ifval82 = phi i64 [ 0, %post.break81 ], [ 0, %else79 ], !dbg !364
  %depth83 = load i64, ptr %depth, align 8, !dbg !364, !tbaa !6
  %ge84 = icmp sge i64 %depth83, 2, !dbg !364
  %ge.i6485 = zext i1 %ge84 to i64, !dbg !364
  %cond86 = trunc i64 %ge.i6485 to i1, !dbg !364
  br i1 %cond86, label %then87, label %else88, !dbg !364

post.break81:                                     ; No predecessors!
  br label %merge80, !dbg !364

then87:                                           ; preds = %merge80
  %cur90 = load i64, ptr %depth, align 8, !dbg !365
  %subaug91 = sub i64 %cur90, 2, !dbg !365
  store i64 %subaug91, ptr %depth, align 8, !dbg !365, !tbaa !6
  br label %merge89, !dbg !365

else88:                                           ; preds = %merge80
  store i64 0, ptr %depth, align 8, !dbg !366, !tbaa !6
  br label %merge89, !dbg !366

merge89:                                          ; preds = %else88, %then87
  %ifval92 = phi i64 [ 2, %then87 ], [ 0, %else88 ], !dbg !366
  %cur93 = load i64, ptr %probe, align 8, !dbg !367
  %addaug94 = add i64 %cur93, 1, !dbg !367
  store i64 %addaug94, ptr %probe, align 8, !dbg !367, !tbaa !6
  %depth95 = load i64, ptr %depth, align 8, !dbg !367, !tbaa !6
  %eq96 = icmp eq i64 %depth95, 0, !dbg !367
  %eq.i6497 = zext i1 %eq96 to i64, !dbg !367
  %cond98 = trunc i64 %eq.i6497 to i1, !dbg !367
  br i1 %cond98, label %then99, label %else100, !dbg !367

then99:                                           ; preds = %merge89
  %self102 = load i64, ptr %self, align 8, !dbg !368, !tbaa !6
  %probe103 = load i64, ptr %probe, align 8, !dbg !368, !tbaa !6
  %call104 = call i64 @Parser.token_kind_at(i64 %self102, i64 %probe103), !dbg !368
  %next105 = alloca i64, align 8, !dbg !368
  store i64 %call104, ptr %next105, align 8, !dbg !368
    #dbg_declare(ptr %next105, !325, !DIExpression(), !369)
  %eq106 = icmp eq i64 %call104, 60, !dbg !368
  %eq.i64107 = zext i1 %eq106 to i64, !dbg !368
  %or.l108 = trunc i64 %eq.i64107 to i1, !dbg !368
  br i1 %or.l108, label %or.merge110, label %or.rhs109, !dbg !368

else100:                                          ; preds = %merge89
  br label %merge101, !dbg !363

merge101:                                         ; preds = %else100, %post.break125
  %ifval126 = phi i64 [ 0, %post.break125 ], [ 0, %else100 ], !dbg !363
  br label %merge73, !dbg !363

or.rhs109:                                        ; preds = %then99
  %eq111 = icmp eq i64 %call104, 53, !dbg !368
  %eq.i64112 = zext i1 %eq111 to i64, !dbg !368
  br label %or.merge110, !dbg !368

or.merge110:                                      ; preds = %or.rhs109, %then99
  %or113 = phi i64 [ 1, %then99 ], [ %eq.i64112, %or.rhs109 ], !dbg !368
  %or.l114 = trunc i64 %or113 to i1, !dbg !368
  br i1 %or.l114, label %or.merge116, label %or.rhs115, !dbg !368

or.rhs115:                                        ; preds = %or.merge110
  %eq117 = icmp eq i64 %call104, 55, !dbg !368
  %eq.i64118 = zext i1 %eq117 to i64, !dbg !368
  br label %or.merge116, !dbg !368

or.merge116:                                      ; preds = %or.rhs115, %or.merge110
  %or119 = phi i64 [ 1, %or.merge110 ], [ %eq.i64118, %or.rhs115 ], !dbg !368
  %cond120 = trunc i64 %or119 to i1, !dbg !368
  br i1 %cond120, label %then121, label %else122, !dbg !368

then121:                                          ; preds = %or.merge116
  store i64 1, ptr %should_consume, align 8, !dbg !370, !tbaa !6
  br label %merge123, !dbg !370

else122:                                          ; preds = %or.merge116
  br label %merge123, !dbg !370

merge123:                                         ; preds = %else122, %then121
  %ifval124 = phi i64 [ 1, %then121 ], [ 0, %else122 ], !dbg !370
  br label %while.end, !dbg !363

post.break125:                                    ; No predecessors!
  br label %merge101, !dbg !363

or.rhs130:                                        ; preds = %else72
  %eq132 = icmp eq i64 %call16, 1, !dbg !363
  %eq.i64133 = zext i1 %eq132 to i64, !dbg !363
  br label %or.merge131, !dbg !363

or.merge131:                                      ; preds = %or.rhs130, %else72
  %or134 = phi i64 [ 1, %else72 ], [ %eq.i64133, %or.rhs130 ], !dbg !363
  %cond135 = trunc i64 %or134 to i1, !dbg !363
  br i1 %cond135, label %then136, label %else137, !dbg !363

then136:                                          ; preds = %or.merge131
  br label %while.end, !dbg !371

else137:                                          ; preds = %or.merge131
  %cur140 = load i64, ptr %probe, align 8, !dbg !355
  %addaug141 = add i64 %cur140, 1, !dbg !355
  store i64 %addaug141, ptr %probe, align 8, !dbg !355, !tbaa !6
  br label %merge138, !dbg !355

merge138:                                         ; preds = %else137, %post.break139
  %ifval142 = phi i64 [ 0, %post.break139 ], [ 1, %else137 ], !dbg !355
  br label %merge73, !dbg !355

post.break139:                                    ; No predecessors!
  br label %merge138, !dbg !371

then152:                                          ; preds = %while.end
  ret i64 0, !dbg !372

else153:                                          ; preds = %while.end
  br label %merge154, !dbg !372

merge154:                                         ; preds = %else153
  %self155 = load i64, ptr %self, align 8, !dbg !372, !tbaa !6
  %call156 = call i64 @Parser.expect(i64 %self155, i64 69), !dbg !372
  %targs = alloca i64, align 8, !dbg !373
  %call157 = call i64 @List.new(), !dbg !373
  store i64 %call157, ptr %targs, align 8, !dbg !373, !tbaa !6
    #dbg_declare(ptr %targs, !326, !DIExpression(), !374)
  %arg_steps = alloca i64, align 8, !dbg !375
  store i64 0, ptr %arg_steps, align 8, !dbg !375, !tbaa !6
    #dbg_declare(ptr %arg_steps, !327, !DIExpression(), !376)
  br label %while.cond158, !dbg !377

while.cond158:                                    ; preds = %merge217, %merge154
  %self161 = load i64, ptr %self, align 8, !dbg !377, !tbaa !6
  %call162 = call i64 @Parser.check(i64 %self161, i64 70), !dbg !377
  %not.cmp163 = icmp eq i64 %call162, 0, !dbg !377
  %not164 = zext i1 %not.cmp163 to i64, !dbg !377
  %and.l = trunc i64 %not164 to i1, !dbg !377
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !377

while.body159:                                    ; preds = %and.merge
  %arg_steps170 = load i64, ptr %arg_steps, align 8, !dbg !377, !tbaa !6
  %ge171 = icmp sge i64 %arg_steps170, 512, !dbg !377
  %ge.i64172 = zext i1 %ge171 to i64, !dbg !377
  %cond173 = trunc i64 %ge.i64172 to i1, !dbg !377
  br i1 %cond173, label %then174, label %else175, !dbg !377

while.end160:                                     ; preds = %then194, %then174, %and.merge
  %self245 = load i64, ptr %self, align 8, !dbg !378, !tbaa !6
  %call246 = call i64 @Parser.expect(i64 %self245, i64 70), !dbg !378
  %targs247 = load i64, ptr %targs, align 8, !dbg !379, !tbaa !6
  %self248 = load i64, ptr %self, align 8, !dbg !379, !tbaa !6
  %s.ptr249 = inttoptr i64 %self248 to ptr, !dbg !379
  %field250 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr249, i32 0, i32 8, !dbg !379
  store i64 %targs247, ptr %field250, align 8, !dbg !379
  ret i64 %targs247, !dbg !379

and.rhs:                                          ; preds = %while.cond158
  %self165 = load i64, ptr %self, align 8, !dbg !377, !tbaa !6
  %call166 = call i64 @Parser.at_end(i64 %self165), !dbg !377
  %not.cmp167 = icmp eq i64 %call166, 0, !dbg !377
  %not168 = zext i1 %not.cmp167 to i64, !dbg !377
  %and.r = trunc i64 %not168 to i1, !dbg !377
  br label %and.merge, !dbg !377

and.merge:                                        ; preds = %and.rhs, %while.cond158
  %and = phi i64 [ 0, %while.cond158 ], [ %not168, %and.rhs ], !dbg !377
  %cond169 = trunc i64 %and to i1, !dbg !377
  br i1 %cond169, label %while.body159, label %while.end160, !dbg !377

then174:                                          ; preds = %while.body159
  %self177 = load i64, ptr %self, align 8, !dbg !377, !tbaa !6
  %self178 = load i64, ptr %self, align 8, !dbg !377, !tbaa !6
  %call179 = call i64 @Parser.cur_pos(i64 %self178), !dbg !377
  %call180 = call i64 @Parser.error(i64 %self177, i64 %call179, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [53 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !377
  br label %while.end160, !dbg !380

else175:                                          ; preds = %while.body159
  br label %merge176, !dbg !380

merge176:                                         ; preds = %else175, %post.break181
  %ifval182 = phi i64 [ 0, %post.break181 ], [ 0, %else175 ], !dbg !380
  %targs183 = load i64, ptr %targs, align 8, !dbg !380, !tbaa !6
  %call184 = call i64 @List.len(i64 %targs183), !dbg !380
  %gt = icmp sgt i64 %call184, 0, !dbg !380
  %gt.i64 = zext i1 %gt to i64, !dbg !380
  %cond185 = trunc i64 %gt.i64 to i1, !dbg !380
  br i1 %cond185, label %then186, label %else187, !dbg !380

post.break181:                                    ; No predecessors!
  br label %merge176, !dbg !380

then186:                                          ; preds = %merge176
  %self189 = load i64, ptr %self, align 8, !dbg !380, !tbaa !6
  %call190 = call i64 @Parser.expect(i64 %self189, i64 59), !dbg !380
  %self191 = load i64, ptr %self, align 8, !dbg !380, !tbaa !6
  %call192 = call i64 @Parser.check(i64 %self191, i64 70), !dbg !380
  %cond193 = trunc i64 %call192 to i1, !dbg !380
  br i1 %cond193, label %then194, label %else195, !dbg !380

else187:                                          ; preds = %merge176
  br label %merge188, !dbg !381

merge188:                                         ; preds = %else187, %merge196
  %ifval199 = phi i64 [ %ifval198, %merge196 ], [ 0, %else187 ], !dbg !381
  %self200 = load i64, ptr %self, align 8, !dbg !382, !tbaa !6
  %s.ptr201 = inttoptr i64 %self200 to ptr, !dbg !382
  %field202 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr201, i32 0, i32 1, !dbg !382
  %pos203 = load i64, ptr %field202, align 8, !dbg !382
  %before = alloca i64, align 8, !dbg !382
  store i64 %pos203, ptr %before, align 8, !dbg !382
    #dbg_declare(ptr %before, !328, !DIExpression(), !383)
  %targs204 = load i64, ptr %targs, align 8, !dbg !382, !tbaa !6
  %self205 = load i64, ptr %self, align 8, !dbg !382, !tbaa !6
  %call206 = call i64 @Parser.parse_type(i64 %self205), !dbg !382
  %call207 = call i64 @List.push(i64 %targs204, i64 %call206), !dbg !382
  %self208 = load i64, ptr %self, align 8, !dbg !382, !tbaa !6
  %s.ptr209 = inttoptr i64 %self208 to ptr, !dbg !382
  %field210 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr209, i32 0, i32 1, !dbg !382
  %pos211 = load i64, ptr %field210, align 8, !dbg !382
  %eq212 = icmp eq i64 %pos211, %pos203, !dbg !382
  %eq.i64213 = zext i1 %eq212 to i64, !dbg !382
  %cond214 = trunc i64 %eq.i64213 to i1, !dbg !382
  br i1 %cond214, label %then215, label %else216, !dbg !382

then194:                                          ; preds = %then186
  br label %while.end160, !dbg !381

else195:                                          ; preds = %then186
  br label %merge196, !dbg !381

merge196:                                         ; preds = %else195, %post.break197
  %ifval198 = phi i64 [ 0, %post.break197 ], [ 0, %else195 ], !dbg !381
  br label %merge188, !dbg !381

post.break197:                                    ; No predecessors!
  br label %merge196, !dbg !381

then215:                                          ; preds = %merge188
  %self218 = load i64, ptr %self, align 8, !dbg !382, !tbaa !6
  %self219 = load i64, ptr %self, align 8, !dbg !382, !tbaa !6
  %call220 = call i64 @Parser.cur_pos(i64 %self219), !dbg !382
  %call221 = call i64 @Parser.error(i64 %self218, i64 %call220, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !382
  %self222 = load i64, ptr %self, align 8, !dbg !382, !tbaa !6
  %call223 = call i64 @Parser.at_end(i64 %self222), !dbg !382
  %not.cmp224 = icmp eq i64 %call223, 0, !dbg !382
  %not225 = zext i1 %not.cmp224 to i64, !dbg !382
  %and.l226 = trunc i64 %not225 to i1, !dbg !382
  br i1 %and.l226, label %and.rhs227, label %and.merge228, !dbg !382

else216:                                          ; preds = %merge188
  br label %merge217, !dbg !382

merge217:                                         ; preds = %else216, %merge238
  %ifval242 = phi i64 [ %ifval241, %merge238 ], [ 0, %else216 ], !dbg !382
  %cur243 = load i64, ptr %arg_steps, align 8, !dbg !378
  %addaug244 = add i64 %cur243, 1, !dbg !378
  store i64 %addaug244, ptr %arg_steps, align 8, !dbg !378, !tbaa !6
  br label %while.cond158, !dbg !378

and.rhs227:                                       ; preds = %then215
  %self229 = load i64, ptr %self, align 8, !dbg !382, !tbaa !6
  %call230 = call i64 @Parser.check(i64 %self229, i64 70), !dbg !382
  %not.cmp231 = icmp eq i64 %call230, 0, !dbg !382
  %not232 = zext i1 %not.cmp231 to i64, !dbg !382
  %and.r233 = trunc i64 %not232 to i1, !dbg !382
  br label %and.merge228, !dbg !382

and.merge228:                                     ; preds = %and.rhs227, %then215
  %and234 = phi i64 [ 0, %then215 ], [ %not232, %and.rhs227 ], !dbg !382
  %cond235 = trunc i64 %and234 to i1, !dbg !382
  br i1 %cond235, label %then236, label %else237, !dbg !382

then236:                                          ; preds = %and.merge228
  %self239 = load i64, ptr %self, align 8, !dbg !382, !tbaa !6
  %call240 = call i64 @Parser.advance(i64 %self239), !dbg !382
  br label %merge238, !dbg !382

else237:                                          ; preds = %and.merge228
  br label %merge238, !dbg !382

merge238:                                         ; preds = %else237, %then236
  %ifval241 = phi i64 [ %call240, %then236 ], [ 0, %else237 ], !dbg !382
  br label %merge217, !dbg !382
}

define i64 @Parser.looks_like_struct_literal_body(i64 %0) !dbg !330 {
entry:
  %self = alloca i64, align 8, !dbg !384
  store i64 %0, ptr %self, align 8, !dbg !384
  %self1 = load i64, ptr %self, align 8, !dbg !388, !tbaa !6
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !388
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !388
  %tokens = load i64, ptr %field, align 8, !dbg !388
  %call = call i64 @__token_list_len(i64 %tokens), !dbg !388
  %toks_len = alloca i64, align 8, !dbg !388
  store i64 %call, ptr %toks_len, align 8, !dbg !388
    #dbg_declare(ptr %toks_len, !332, !DIExpression(), !389)
  %i = alloca i64, align 8, !dbg !390
  %self2 = load i64, ptr %self, align 8, !dbg !390, !tbaa !6
  %s.ptr3 = inttoptr i64 %self2 to ptr, !dbg !390
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !390
  %pos = load i64, ptr %field4, align 8, !dbg !390
  %add = add i64 %pos, 1, !dbg !390
  store i64 %add, ptr %i, align 8, !dbg !390, !tbaa !6
    #dbg_declare(ptr %i, !333, !DIExpression(), !391)
  %steps = alloca i64, align 8, !dbg !392
  store i64 0, ptr %steps, align 8, !dbg !392, !tbaa !6
    #dbg_declare(ptr %steps, !334, !DIExpression(), !393)
  br label %while.cond, !dbg !394

while.cond:                                       ; preds = %merge, %entry
  %i5 = load i64, ptr %i, align 8, !dbg !394, !tbaa !6
  %lt = icmp slt i64 %i5, %call, !dbg !394
  %lt.i64 = zext i1 %lt to i64, !dbg !394
  %and.l = trunc i64 %lt.i64 to i1, !dbg !394
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !394

while.body:                                       ; preds = %and.merge
  %steps9 = load i64, ptr %steps, align 8, !dbg !394, !tbaa !6
  %ge = icmp sge i64 %steps9, 256, !dbg !394
  %ge.i64 = zext i1 %ge to i64, !dbg !394
  %cond10 = trunc i64 %ge.i64 to i1, !dbg !394
  br i1 %cond10, label %then, label %else, !dbg !394

while.end:                                        ; preds = %and.merge
  %i13 = load i64, ptr %i, align 8, !dbg !395, !tbaa !6
  %ge14 = icmp sge i64 %i13, %call, !dbg !395
  %ge.i6415 = zext i1 %ge14 to i64, !dbg !395
  %cond16 = trunc i64 %ge.i6415 to i1, !dbg !395
  br i1 %cond16, label %then17, label %else18, !dbg !395

and.rhs:                                          ; preds = %while.cond
  %self6 = load i64, ptr %self, align 8, !dbg !394, !tbaa !6
  %i7 = load i64, ptr %i, align 8, !dbg !394, !tbaa !6
  %call8 = call i64 @Parser.token_kind_at(i64 %self6, i64 %i7), !dbg !394
  %eq = icmp eq i64 %call8, 2, !dbg !394
  %eq.i64 = zext i1 %eq to i64, !dbg !394
  %and.r = trunc i64 %eq.i64 to i1, !dbg !394
  br label %and.merge, !dbg !394

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %eq.i64, %and.rhs ], !dbg !394
  %cond = trunc i64 %and to i1, !dbg !394
  br i1 %cond, label %while.body, label %while.end, !dbg !394

then:                                             ; preds = %while.body
  ret i64 0, !dbg !396

else:                                             ; preds = %while.body
  br label %merge, !dbg !396

merge:                                            ; preds = %else
  %cur = load i64, ptr %i, align 8, !dbg !397
  %addaug = add i64 %cur, 1, !dbg !397
  store i64 %addaug, ptr %i, align 8, !dbg !397, !tbaa !6
  %cur11 = load i64, ptr %steps, align 8, !dbg !395
  %addaug12 = add i64 %cur11, 1, !dbg !395
  store i64 %addaug12, ptr %steps, align 8, !dbg !395, !tbaa !6
  br label %while.cond, !dbg !395

then17:                                           ; preds = %while.end
  ret i64 0, !dbg !398

else18:                                           ; preds = %while.end
  br label %merge19, !dbg !398

merge19:                                          ; preds = %else18
  %self20 = load i64, ptr %self, align 8, !dbg !399, !tbaa !6
  %i21 = load i64, ptr %i, align 8, !dbg !399, !tbaa !6
  %call22 = call i64 @Parser.token_kind_at(i64 %self20, i64 %i21), !dbg !399
  %k0 = alloca i64, align 8, !dbg !399
  store i64 %call22, ptr %k0, align 8, !dbg !399
    #dbg_declare(ptr %k0, !335, !DIExpression(), !400)
  %eq23 = icmp eq i64 %call22, 65, !dbg !399
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !399
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !399
  br i1 %cond25, label %then26, label %else27, !dbg !399

then26:                                           ; preds = %merge19
  ret i64 1, !dbg !401

else27:                                           ; preds = %merge19
  br label %merge28, !dbg !401

merge28:                                          ; preds = %else27
  %eq29 = icmp eq i64 %call22, 3, !dbg !401
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !401
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !401
  br i1 %cond31, label %then32, label %else33, !dbg !401

then32:                                           ; preds = %merge28
  %j = alloca i64, align 8, !dbg !402
  %i35 = load i64, ptr %i, align 8, !dbg !402, !tbaa !6
  %add36 = add i64 %i35, 1, !dbg !402
  store i64 %add36, ptr %j, align 8, !dbg !402, !tbaa !6
    #dbg_declare(ptr %j, !336, !DIExpression(), !403)
  store i64 0, ptr %steps, align 8, !dbg !404, !tbaa !6
  br label %while.cond37, !dbg !405

else33:                                           ; preds = %merge28
  br label %merge34, !dbg !406

merge34:                                          ; preds = %else33, %merge81
  %ifval = phi i64 [ 0, %merge81 ], [ 0, %else33 ], !dbg !406
  ret i64 0, !dbg !329

while.cond37:                                     ; preds = %merge60, %then32
  %j40 = load i64, ptr %j, align 8, !dbg !405, !tbaa !6
  %lt41 = icmp slt i64 %j40, %call, !dbg !405
  %lt.i6442 = zext i1 %lt41 to i64, !dbg !405
  %and.l43 = trunc i64 %lt.i6442 to i1, !dbg !405
  br i1 %and.l43, label %and.rhs44, label %and.merge45, !dbg !405

while.body38:                                     ; preds = %and.merge45
  %steps54 = load i64, ptr %steps, align 8, !dbg !405, !tbaa !6
  %ge55 = icmp sge i64 %steps54, 256, !dbg !405
  %ge.i6456 = zext i1 %ge55 to i64, !dbg !405
  %cond57 = trunc i64 %ge.i6456 to i1, !dbg !405
  br i1 %cond57, label %then58, label %else59, !dbg !405

while.end39:                                      ; preds = %and.merge45
  %j65 = load i64, ptr %j, align 8, !dbg !407, !tbaa !6
  %lt66 = icmp slt i64 %j65, %call, !dbg !407
  %lt.i6467 = zext i1 %lt66 to i64, !dbg !407
  %and.l68 = trunc i64 %lt.i6467 to i1, !dbg !407
  br i1 %and.l68, label %and.rhs69, label %and.merge70, !dbg !407

and.rhs44:                                        ; preds = %while.cond37
  %self46 = load i64, ptr %self, align 8, !dbg !405, !tbaa !6
  %j47 = load i64, ptr %j, align 8, !dbg !405, !tbaa !6
  %call48 = call i64 @Parser.token_kind_at(i64 %self46, i64 %j47), !dbg !405
  %eq49 = icmp eq i64 %call48, 2, !dbg !405
  %eq.i6450 = zext i1 %eq49 to i64, !dbg !405
  %and.r51 = trunc i64 %eq.i6450 to i1, !dbg !405
  br label %and.merge45, !dbg !405

and.merge45:                                      ; preds = %and.rhs44, %while.cond37
  %and52 = phi i64 [ 0, %while.cond37 ], [ %eq.i6450, %and.rhs44 ], !dbg !405
  %cond53 = trunc i64 %and52 to i1, !dbg !405
  br i1 %cond53, label %while.body38, label %while.end39, !dbg !405

then58:                                           ; preds = %while.body38
  ret i64 0, !dbg !408

else59:                                           ; preds = %while.body38
  br label %merge60, !dbg !408

merge60:                                          ; preds = %else59
  %cur61 = load i64, ptr %j, align 8, !dbg !409
  %addaug62 = add i64 %cur61, 1, !dbg !409
  store i64 %addaug62, ptr %j, align 8, !dbg !409, !tbaa !6
  %cur63 = load i64, ptr %steps, align 8, !dbg !407
  %addaug64 = add i64 %cur63, 1, !dbg !407
  store i64 %addaug64, ptr %steps, align 8, !dbg !407, !tbaa !6
  br label %while.cond37, !dbg !407

and.rhs69:                                        ; preds = %while.end39
  %self71 = load i64, ptr %self, align 8, !dbg !407, !tbaa !6
  %j72 = load i64, ptr %j, align 8, !dbg !407, !tbaa !6
  %call73 = call i64 @Parser.token_kind_at(i64 %self71, i64 %j72), !dbg !407
  %eq74 = icmp eq i64 %call73, 61, !dbg !407
  %eq.i6475 = zext i1 %eq74 to i64, !dbg !407
  %and.r76 = trunc i64 %eq.i6475 to i1, !dbg !407
  br label %and.merge70, !dbg !407

and.merge70:                                      ; preds = %and.rhs69, %while.end39
  %and77 = phi i64 [ 0, %while.end39 ], [ %eq.i6475, %and.rhs69 ], !dbg !407
  %cond78 = trunc i64 %and77 to i1, !dbg !407
  br i1 %cond78, label %then79, label %else80, !dbg !407

then79:                                           ; preds = %and.merge70
  ret i64 1, !dbg !406

else80:                                           ; preds = %and.merge70
  br label %merge81, !dbg !406

merge81:                                          ; preds = %else80
  br label %merge34, !dbg !406
}

define i64 @Parser.parse_struct_literal(i64 %0, i64 %1, i64 %2) !dbg !410 {
entry:
  %self = alloca i64, align 8, !dbg !419
  store i64 %0, ptr %self, align 8, !dbg !419
  %name = alloca i64, align 8, !dbg !419
  store i64 %1, ptr %name, align 8, !dbg !419
  %name_pos = alloca i64, align 8, !dbg !419
  store i64 %2, ptr %name_pos, align 8, !dbg !419
  %self1 = load i64, ptr %self, align 8, !dbg !421, !tbaa !6
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 55), !dbg !421
  %lb = alloca i64, align 8, !dbg !421
  store i64 %call, ptr %lb, align 8, !dbg !421
    #dbg_declare(ptr %lb, !412, !DIExpression(), !422)
  %self2 = load i64, ptr %self, align 8, !dbg !421, !tbaa !6
  %call3 = call i64 @Parser.skip_newlines(i64 %self2), !dbg !421
  %fields = alloca i64, align 8, !dbg !423
  %call4 = call i64 @List.new(), !dbg !423
  store i64 %call4, ptr %fields, align 8, !dbg !423, !tbaa !6
    #dbg_declare(ptr %fields, !413, !DIExpression(), !424)
  %spread = alloca i64, align 8, !dbg !425
  %etag = call i64 @Option.None(), !dbg !425
  store i64 %etag, ptr %spread, align 8, !dbg !425, !tbaa !6
    #dbg_declare(ptr %spread, !414, !DIExpression(), !426)
  %steps = alloca i64, align 8, !dbg !427
  store i64 0, ptr %steps, align 8, !dbg !427, !tbaa !6
    #dbg_declare(ptr %steps, !415, !DIExpression(), !428)
  br label %while.cond, !dbg !429

while.cond:                                       ; preds = %merge57, %entry
  %self5 = load i64, ptr %self, align 8, !dbg !429, !tbaa !6
  %call6 = call i64 @Parser.check(i64 %self5, i64 56), !dbg !429
  %not.cmp = icmp eq i64 %call6, 0, !dbg !429
  %not = zext i1 %not.cmp to i64, !dbg !429
  %and.l = trunc i64 %not to i1, !dbg !429
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !429

while.body:                                       ; preds = %and.merge
  %steps11 = load i64, ptr %steps, align 8, !dbg !429, !tbaa !6
  %ge = icmp sge i64 %steps11, 2048, !dbg !429
  %ge.i64 = zext i1 %ge to i64, !dbg !429
  %cond12 = trunc i64 %ge.i64 to i1, !dbg !429
  br i1 %cond12, label %then, label %else, !dbg !429

while.end:                                        ; preds = %then22, %then, %and.merge
  %self63 = load i64, ptr %self, align 8, !dbg !430, !tbaa !6
  %call64 = call i64 @Parser.expect_pos(i64 %self63, i64 56), !dbg !430
  %rb = alloca i64, align 8, !dbg !430
  store i64 %call64, ptr %rb, align 8, !dbg !430
    #dbg_declare(ptr %rb, !418, !DIExpression(), !431)
  %struct65 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !432
  %name66 = load i64, ptr %name, align 8, !dbg !432, !tbaa !6
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 0, !dbg !432
  store i64 %name66, ptr %field67, align 8, !dbg !432
  %name_pos68 = load i64, ptr %name_pos, align 8, !dbg !432, !tbaa !6
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 1, !dbg !432
  store i64 %name_pos68, ptr %field69, align 8, !dbg !432
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 2, !dbg !432
  store i64 %call, ptr %field70, align 8, !dbg !432
  %fields71 = load i64, ptr %fields, align 8, !dbg !432, !tbaa !6
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 3, !dbg !432
  store i64 %fields71, ptr %field72, align 8, !dbg !432
  %spread73 = load i64, ptr %spread, align 8, !dbg !432, !tbaa !6
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 4, !dbg !432
  store i64 %spread73, ptr %field74, align 8, !dbg !432
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct65, i32 0, i32 5, !dbg !432
  store i64 %call64, ptr %field75, align 8, !dbg !432
  %struct.i6476 = ptrtoint ptr %struct65 to i64, !dbg !432
  %shl77 = shl i64 %struct.i6476, 8, !dbg !432
  %enum78 = or i64 %shl77, 14, !dbg !432
  ret i64 %enum78, !dbg !432

and.rhs:                                          ; preds = %while.cond
  %self7 = load i64, ptr %self, align 8, !dbg !429, !tbaa !6
  %call8 = call i64 @Parser.at_end(i64 %self7), !dbg !429
  %not.cmp9 = icmp eq i64 %call8, 0, !dbg !429
  %not10 = zext i1 %not.cmp9 to i64, !dbg !429
  %and.r = trunc i64 %not10 to i1, !dbg !429
  br label %and.merge, !dbg !429

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not10, %and.rhs ], !dbg !429
  %cond = trunc i64 %and to i1, !dbg !429
  br i1 %cond, label %while.body, label %while.end, !dbg !429

then:                                             ; preds = %while.body
  %self13 = load i64, ptr %self, align 8, !dbg !429, !tbaa !6
  %self14 = load i64, ptr %self, align 8, !dbg !429, !tbaa !6
  %call15 = call i64 @Parser.cur_pos(i64 %self14), !dbg !429
  %call16 = call i64 @Parser.error(i64 %self13, i64 %call15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !429
  br label %while.end, !dbg !433

else:                                             ; preds = %while.body
  br label %merge, !dbg !433

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !433
  %self17 = load i64, ptr %self, align 8, !dbg !433, !tbaa !6
  %call18 = call i64 @Parser.skip_newlines(i64 %self17), !dbg !433
  %self19 = load i64, ptr %self, align 8, !dbg !433, !tbaa !6
  %call20 = call i64 @Parser.check(i64 %self19, i64 56), !dbg !433
  %cond21 = trunc i64 %call20 to i1, !dbg !433
  br i1 %cond21, label %then22, label %else23, !dbg !433

post.break:                                       ; No predecessors!
  br label %merge, !dbg !433

then22:                                           ; preds = %merge
  br label %while.end, !dbg !434

else23:                                           ; preds = %merge
  br label %merge24, !dbg !434

merge24:                                          ; preds = %else23, %post.break25
  %ifval26 = phi i64 [ 0, %post.break25 ], [ 0, %else23 ], !dbg !434
  %self27 = load i64, ptr %self, align 8, !dbg !434, !tbaa !6
  %call28 = call i64 @Parser.check(i64 %self27, i64 65), !dbg !434
  %cond29 = trunc i64 %call28 to i1, !dbg !434
  br i1 %cond29, label %then30, label %else31, !dbg !434

post.break25:                                     ; No predecessors!
  br label %merge24, !dbg !434

then30:                                           ; preds = %merge24
  %self33 = load i64, ptr %self, align 8, !dbg !434, !tbaa !6
  %call34 = call i64 @Parser.advance(i64 %self33), !dbg !434
  %tag = call i64 @Option.Some(), !dbg !435
  %self35 = load i64, ptr %self, align 8, !dbg !435, !tbaa !6
  %call36 = call i64 @Parser.parse_expr(i64 %self35), !dbg !435
  %shl = shl i64 %call36, 8, !dbg !435
  %enum = or i64 %shl, %tag, !dbg !435
  store i64 %enum, ptr %spread, align 8, !dbg !435, !tbaa !6
  br label %merge32, !dbg !435

else31:                                           ; preds = %merge24
  %self37 = load i64, ptr %self, align 8, !dbg !436, !tbaa !6
  %call38 = call i64 @Parser.cur_pos(i64 %self37), !dbg !436
  %f_pos = alloca i64, align 8, !dbg !436
  store i64 %call38, ptr %f_pos, align 8, !dbg !436
    #dbg_declare(ptr %f_pos, !416, !DIExpression(), !437)
  %self39 = load i64, ptr %self, align 8, !dbg !438, !tbaa !6
  %call40 = call i64 @Parser.expect_lexeme(i64 %self39, i64 3), !dbg !438
  %f_name = alloca i64, align 8, !dbg !438
  store i64 %call40, ptr %f_name, align 8, !dbg !438
    #dbg_declare(ptr %f_name, !417, !DIExpression(), !439)
  %self41 = load i64, ptr %self, align 8, !dbg !438, !tbaa !6
  %call42 = call i64 @Parser.expect(i64 %self41, i64 61), !dbg !438
  %fields43 = load i64, ptr %fields, align 8, !dbg !438, !tbaa !6
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !438
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !438
  store i64 %call40, ptr %field, align 8, !dbg !438
  %field44 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !438
  store i64 %call38, ptr %field44, align 8, !dbg !438
  %self45 = load i64, ptr %self, align 8, !dbg !438, !tbaa !6
  %call46 = call i64 @Parser.parse_expr(i64 %self45), !dbg !438
  %field47 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !438
  store i64 %call46, ptr %field47, align 8, !dbg !438
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !438
  %call48 = call i64 @List.push(i64 %fields43, i64 %struct.i64), !dbg !438
  br label %merge32, !dbg !438

merge32:                                          ; preds = %else31, %then30
  %ifval49 = phi i64 [ %enum, %then30 ], [ %call48, %else31 ], !dbg !438
  %self50 = load i64, ptr %self, align 8, !dbg !438, !tbaa !6
  %call51 = call i64 @Parser.skip_newlines(i64 %self50), !dbg !438
  %self52 = load i64, ptr %self, align 8, !dbg !438, !tbaa !6
  %call53 = call i64 @Parser.check(i64 %self52, i64 59), !dbg !438
  %cond54 = trunc i64 %call53 to i1, !dbg !438
  br i1 %cond54, label %then55, label %else56, !dbg !438

then55:                                           ; preds = %merge32
  %self58 = load i64, ptr %self, align 8, !dbg !438, !tbaa !6
  %call59 = call i64 @Parser.advance(i64 %self58), !dbg !438
  br label %merge57, !dbg !438

else56:                                           ; preds = %merge32
  br label %merge57, !dbg !438

merge57:                                          ; preds = %else56, %then55
  %ifval60 = phi i64 [ %call59, %then55 ], [ 0, %else56 ], !dbg !438
  %self61 = load i64, ptr %self, align 8, !dbg !438, !tbaa !6
  %call62 = call i64 @Parser.skip_newlines(i64 %self61), !dbg !438
  %cur = load i64, ptr %steps, align 8, !dbg !440
  %addaug = add i64 %cur, 1, !dbg !440
  store i64 %addaug, ptr %steps, align 8, !dbg !440, !tbaa !6
  br label %while.cond, !dbg !440
}

define i64 @Parser.parse_array_literal(i64 %0) !dbg !441 {
entry:
  %self = alloca i64, align 8, !dbg !432
  store i64 %0, ptr %self, align 8, !dbg !432
  %self1 = load i64, ptr %self, align 8, !dbg !447, !tbaa !6
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 57), !dbg !447
  %lb = alloca i64, align 8, !dbg !447
  store i64 %call, ptr %lb, align 8, !dbg !447
    #dbg_declare(ptr %lb, !443, !DIExpression(), !448)
  %elems = alloca i64, align 8, !dbg !449
  %call2 = call i64 @List.new(), !dbg !449
  store i64 %call2, ptr %elems, align 8, !dbg !449, !tbaa !6
    #dbg_declare(ptr %elems, !444, !DIExpression(), !450)
  %self3 = load i64, ptr %self, align 8, !dbg !449, !tbaa !6
  %call4 = call i64 @Parser.skip_newlines(i64 %self3), !dbg !449
  %steps = alloca i64, align 8, !dbg !451
  store i64 0, ptr %steps, align 8, !dbg !451, !tbaa !6
    #dbg_declare(ptr %steps, !445, !DIExpression(), !452)
  br label %while.cond, !dbg !453

while.cond:                                       ; preds = %merge22, %entry
  %self5 = load i64, ptr %self, align 8, !dbg !453, !tbaa !6
  %call6 = call i64 @Parser.check(i64 %self5, i64 58), !dbg !453
  %not.cmp = icmp eq i64 %call6, 0, !dbg !453
  %not = zext i1 %not.cmp to i64, !dbg !453
  %and.l = trunc i64 %not to i1, !dbg !453
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !453

while.body:                                       ; preds = %and.merge
  %steps11 = load i64, ptr %steps, align 8, !dbg !453, !tbaa !6
  %ge = icmp sge i64 %steps11, 2048, !dbg !453
  %ge.i64 = zext i1 %ge to i64, !dbg !453
  %cond12 = trunc i64 %ge.i64 to i1, !dbg !453
  br i1 %cond12, label %then, label %else, !dbg !453

while.end:                                        ; preds = %then30, %then, %and.merge
  %self42 = load i64, ptr %self, align 8, !dbg !454, !tbaa !6
  %call43 = call i64 @Parser.expect_pos(i64 %self42, i64 58), !dbg !454
  %rb = alloca i64, align 8, !dbg !454
  store i64 %call43, ptr %rb, align 8, !dbg !454
    #dbg_declare(ptr %rb, !446, !DIExpression(), !455)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !456
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !456
  store i64 %call, ptr %field, align 8, !dbg !456
  %elems44 = load i64, ptr %elems, align 8, !dbg !456, !tbaa !6
  %field45 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !456
  store i64 %elems44, ptr %field45, align 8, !dbg !456
  %field46 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !456
  store i64 %call43, ptr %field46, align 8, !dbg !456
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !456
  %shl = shl i64 %struct.i64, 8, !dbg !456
  %enum = or i64 %shl, 15, !dbg !456
  ret i64 %enum, !dbg !456

and.rhs:                                          ; preds = %while.cond
  %self7 = load i64, ptr %self, align 8, !dbg !453, !tbaa !6
  %call8 = call i64 @Parser.at_end(i64 %self7), !dbg !453
  %not.cmp9 = icmp eq i64 %call8, 0, !dbg !453
  %not10 = zext i1 %not.cmp9 to i64, !dbg !453
  %and.r = trunc i64 %not10 to i1, !dbg !453
  br label %and.merge, !dbg !453

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not10, %and.rhs ], !dbg !453
  %cond = trunc i64 %and to i1, !dbg !453
  br i1 %cond, label %while.body, label %while.end, !dbg !453

then:                                             ; preds = %while.body
  %self13 = load i64, ptr %self, align 8, !dbg !453, !tbaa !6
  %self14 = load i64, ptr %self, align 8, !dbg !453, !tbaa !6
  %call15 = call i64 @Parser.cur_pos(i64 %self14), !dbg !453
  %call16 = call i64 @Parser.error(i64 %self13, i64 %call15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !453
  br label %while.end, !dbg !457

else:                                             ; preds = %while.body
  br label %merge, !dbg !457

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !457
  %elems17 = load i64, ptr %elems, align 8, !dbg !457, !tbaa !6
  %call18 = call i64 @List.len(i64 %elems17), !dbg !457
  %gt = icmp sgt i64 %call18, 0, !dbg !457
  %gt.i64 = zext i1 %gt to i64, !dbg !457
  %cond19 = trunc i64 %gt.i64 to i1, !dbg !457
  br i1 %cond19, label %then20, label %else21, !dbg !457

post.break:                                       ; No predecessors!
  br label %merge, !dbg !457

then20:                                           ; preds = %merge
  %self23 = load i64, ptr %self, align 8, !dbg !457, !tbaa !6
  %call24 = call i64 @Parser.expect(i64 %self23, i64 59), !dbg !457
  %self25 = load i64, ptr %self, align 8, !dbg !457, !tbaa !6
  %call26 = call i64 @Parser.skip_newlines(i64 %self25), !dbg !457
  %self27 = load i64, ptr %self, align 8, !dbg !457, !tbaa !6
  %call28 = call i64 @Parser.check(i64 %self27, i64 58), !dbg !457
  %cond29 = trunc i64 %call28 to i1, !dbg !457
  br i1 %cond29, label %then30, label %else31, !dbg !457

else21:                                           ; preds = %merge
  br label %merge22, !dbg !458

merge22:                                          ; preds = %else21, %merge32
  %ifval35 = phi i64 [ %ifval34, %merge32 ], [ 0, %else21 ], !dbg !458
  %elems36 = load i64, ptr %elems, align 8, !dbg !458, !tbaa !6
  %self37 = load i64, ptr %self, align 8, !dbg !458, !tbaa !6
  %call38 = call i64 @Parser.parse_expr(i64 %self37), !dbg !458
  %call39 = call i64 @List.push(i64 %elems36, i64 %call38), !dbg !458
  %self40 = load i64, ptr %self, align 8, !dbg !458, !tbaa !6
  %call41 = call i64 @Parser.skip_newlines(i64 %self40), !dbg !458
  %cur = load i64, ptr %steps, align 8, !dbg !459
  %addaug = add i64 %cur, 1, !dbg !459
  store i64 %addaug, ptr %steps, align 8, !dbg !459, !tbaa !6
  br label %while.cond, !dbg !459

then30:                                           ; preds = %then20
  br label %while.end, !dbg !458

else31:                                           ; preds = %then20
  br label %merge32, !dbg !458

merge32:                                          ; preds = %else31, %post.break33
  %ifval34 = phi i64 [ 0, %post.break33 ], [ 0, %else31 ], !dbg !458
  br label %merge22, !dbg !458

post.break33:                                     ; No predecessors!
  br label %merge32, !dbg !458
}

define i64 @Parser.parse_if_expr(i64 %0) !dbg !460 {
entry:
  %self = alloca i64, align 8, !dbg !456
  store i64 %0, ptr %self, align 8, !dbg !456
  %self1 = load i64, ptr %self, align 8, !dbg !466, !tbaa !6
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 20), !dbg !466
  %if_pos = alloca i64, align 8, !dbg !466
  store i64 %call, ptr %if_pos, align 8, !dbg !466
    #dbg_declare(ptr %if_pos, !462, !DIExpression(), !467)
  %self2 = load i64, ptr %self, align 8, !dbg !468, !tbaa !6
  %call3 = call i64 @Parser.parse_expr(i64 %self2), !dbg !468
  %cond = alloca i64, align 8, !dbg !468
  store i64 %call3, ptr %cond, align 8, !dbg !468
    #dbg_declare(ptr %cond, !463, !DIExpression(), !469)
  %self4 = load i64, ptr %self, align 8, !dbg !468, !tbaa !6
  %call5 = call i64 @Parser.skip_newlines(i64 %self4), !dbg !468
  %self6 = load i64, ptr %self, align 8, !dbg !470, !tbaa !6
  %call7 = call i64 @Parser.parse_block(i64 %self6), !dbg !470
  %then_block = alloca i64, align 8, !dbg !470
  store i64 %call7, ptr %then_block, align 8, !dbg !470
    #dbg_declare(ptr %then_block, !464, !DIExpression(), !471)
  %else_branch = alloca i64, align 8, !dbg !472
  %etag = call i64 @Option.None(), !dbg !472
  store i64 %etag, ptr %else_branch, align 8, !dbg !472, !tbaa !6
    #dbg_declare(ptr %else_branch, !465, !DIExpression(), !473)
  %self8 = load i64, ptr %self, align 8, !dbg !472, !tbaa !6
  %call9 = call i64 @Parser.skip_newlines(i64 %self8), !dbg !472
  %self10 = load i64, ptr %self, align 8, !dbg !472, !tbaa !6
  %call11 = call i64 @Parser.check(i64 %self10, i64 21), !dbg !472
  %cond12 = trunc i64 %call11 to i1, !dbg !472
  br i1 %cond12, label %then, label %else, !dbg !472

then:                                             ; preds = %entry
  %self13 = load i64, ptr %self, align 8, !dbg !472, !tbaa !6
  %call14 = call i64 @Parser.advance(i64 %self13), !dbg !472
  %self15 = load i64, ptr %self, align 8, !dbg !472, !tbaa !6
  %call16 = call i64 @Parser.skip_newlines(i64 %self15), !dbg !472
  %self17 = load i64, ptr %self, align 8, !dbg !472, !tbaa !6
  %call18 = call i64 @Parser.check(i64 %self17, i64 20), !dbg !472
  %cond19 = trunc i64 %call18 to i1, !dbg !472
  br i1 %cond19, label %then20, label %else21, !dbg !472

else:                                             ; preds = %entry
  br label %merge, !dbg !474

merge:                                            ; preds = %else, %merge22
  %ifval32 = phi i64 [ %ifval, %merge22 ], [ 0, %else ], !dbg !474
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !475
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !475
  store i64 %call, ptr %field, align 8, !dbg !475
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !475
  store i64 %call3, ptr %field33, align 8, !dbg !475
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !475
  store i64 %call7, ptr %field34, align 8, !dbg !475
  %else_branch35 = load i64, ptr %else_branch, align 8, !dbg !475, !tbaa !6
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !475
  store i64 %else_branch35, ptr %field36, align 8, !dbg !475
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !475
  %shl37 = shl i64 %struct.i64, 8, !dbg !475
  %enum38 = or i64 %shl37, 16, !dbg !475
  ret i64 %enum38, !dbg !475

then20:                                           ; preds = %then
  %tag = call i64 @Option.Some(), !dbg !476
  %self23 = load i64, ptr %self, align 8, !dbg !476, !tbaa !6
  %call24 = call i64 @Parser.parse_if_expr(i64 %self23), !dbg !476
  %shl = shl i64 %call24, 8, !dbg !476
  %enum = or i64 %shl, %tag, !dbg !476
  store i64 %enum, ptr %else_branch, align 8, !dbg !476, !tbaa !6
  br label %merge22, !dbg !476

else21:                                           ; preds = %then
  %tag25 = call i64 @Option.Some(), !dbg !474
  %self26 = load i64, ptr %self, align 8, !dbg !474, !tbaa !6
  %call27 = call i64 @Parser.parse_block(i64 %self26), !dbg !474
  %shl28 = shl i64 %call27, 8, !dbg !474
  %enum29 = or i64 %shl28, 18, !dbg !474
  %shl30 = shl i64 %enum29, 8, !dbg !474
  %enum31 = or i64 %shl30, %tag25, !dbg !474
  store i64 %enum31, ptr %else_branch, align 8, !dbg !474, !tbaa !6
  br label %merge22, !dbg !474

merge22:                                          ; preds = %else21, %then20
  %ifval = phi i64 [ %enum, %then20 ], [ %enum31, %else21 ], !dbg !474
  br label %merge, !dbg !474
}

define i64 @Parser.parse_match_expr(i64 %0) !dbg !477 {
entry:
  %self = alloca i64, align 8, !dbg !475
  store i64 %0, ptr %self, align 8, !dbg !475
  %self1 = load i64, ptr %self, align 8, !dbg !489, !tbaa !6
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 22), !dbg !489
  %match_pos = alloca i64, align 8, !dbg !489
  store i64 %call, ptr %match_pos, align 8, !dbg !489
    #dbg_declare(ptr %match_pos, !479, !DIExpression(), !490)
  %self2 = load i64, ptr %self, align 8, !dbg !491, !tbaa !6
  %call3 = call i64 @Parser.parse_expr(i64 %self2), !dbg !491
  %subject = alloca i64, align 8, !dbg !491
  store i64 %call3, ptr %subject, align 8, !dbg !491
    #dbg_declare(ptr %subject, !480, !DIExpression(), !492)
  %self4 = load i64, ptr %self, align 8, !dbg !491, !tbaa !6
  %call5 = call i64 @Parser.skip_newlines(i64 %self4), !dbg !491
  %self6 = load i64, ptr %self, align 8, !dbg !491, !tbaa !6
  %call7 = call i64 @Parser.expect(i64 %self6, i64 55), !dbg !491
  %self8 = load i64, ptr %self, align 8, !dbg !491, !tbaa !6
  %call9 = call i64 @Parser.skip_newlines(i64 %self8), !dbg !491
  %arms = alloca i64, align 8, !dbg !493
  %call10 = call i64 @List.new(), !dbg !493
  store i64 %call10, ptr %arms, align 8, !dbg !493, !tbaa !6
    #dbg_declare(ptr %arms, !481, !DIExpression(), !494)
  %arm_steps = alloca i64, align 8, !dbg !495
  store i64 0, ptr %arm_steps, align 8, !dbg !495, !tbaa !6
    #dbg_declare(ptr %arm_steps, !482, !DIExpression(), !496)
  br label %while.cond, !dbg !497

while.cond:                                       ; preds = %merge132, %entry
  %self11 = load i64, ptr %self, align 8, !dbg !497, !tbaa !6
  %call12 = call i64 @Parser.check(i64 %self11, i64 56), !dbg !497
  %not.cmp = icmp eq i64 %call12, 0, !dbg !497
  %not = zext i1 %not.cmp to i64, !dbg !497
  %and.l = trunc i64 %not to i1, !dbg !497
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !497

while.body:                                       ; preds = %and.merge
  %arm_steps17 = load i64, ptr %arm_steps, align 8, !dbg !497, !tbaa !6
  %ge = icmp sge i64 %arm_steps17, 4096, !dbg !497
  %ge.i64 = zext i1 %ge to i64, !dbg !497
  %cond18 = trunc i64 %ge.i64 to i1, !dbg !497
  br i1 %cond18, label %then, label %else, !dbg !497

while.end:                                        ; preds = %then29, %then, %and.merge
  %self149 = load i64, ptr %self, align 8, !dbg !498, !tbaa !6
  %call150 = call i64 @Parser.expect(i64 %self149, i64 56), !dbg !498
  %struct151 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !499
  %field152 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct151, i32 0, i32 0, !dbg !499
  store i64 %call, ptr %field152, align 8, !dbg !499
  %field153 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct151, i32 0, i32 1, !dbg !499
  store i64 %call3, ptr %field153, align 8, !dbg !499
  %arms154 = load i64, ptr %arms, align 8, !dbg !499, !tbaa !6
  %field155 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct151, i32 0, i32 2, !dbg !499
  store i64 %arms154, ptr %field155, align 8, !dbg !499
  %struct.i64156 = ptrtoint ptr %struct151 to i64, !dbg !499
  %shl157 = shl i64 %struct.i64156, 8, !dbg !499
  %enum158 = or i64 %shl157, 17, !dbg !499
  ret i64 %enum158, !dbg !499

and.rhs:                                          ; preds = %while.cond
  %self13 = load i64, ptr %self, align 8, !dbg !497, !tbaa !6
  %call14 = call i64 @Parser.at_end(i64 %self13), !dbg !497
  %not.cmp15 = icmp eq i64 %call14, 0, !dbg !497
  %not16 = zext i1 %not.cmp15 to i64, !dbg !497
  %and.r = trunc i64 %not16 to i1, !dbg !497
  br label %and.merge, !dbg !497

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not16, %and.rhs ], !dbg !497
  %cond = trunc i64 %and to i1, !dbg !497
  br i1 %cond, label %while.body, label %while.end, !dbg !497

then:                                             ; preds = %while.body
  %self19 = load i64, ptr %self, align 8, !dbg !497, !tbaa !6
  %self20 = load i64, ptr %self, align 8, !dbg !497, !tbaa !6
  %call21 = call i64 @Parser.cur_pos(i64 %self20), !dbg !497
  %call22 = call i64 @Parser.error(i64 %self19, i64 %call21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !497
  br label %while.end, !dbg !500

else:                                             ; preds = %while.body
  br label %merge, !dbg !500

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !500
  %self23 = load i64, ptr %self, align 8, !dbg !501, !tbaa !6
  %s.ptr = inttoptr i64 %self23 to ptr, !dbg !501
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !501
  %pos = load i64, ptr %field, align 8, !dbg !501
  %before = alloca i64, align 8, !dbg !501
  store i64 %pos, ptr %before, align 8, !dbg !501
    #dbg_declare(ptr %before, !483, !DIExpression(), !502)
  %self24 = load i64, ptr %self, align 8, !dbg !501, !tbaa !6
  %call25 = call i64 @Parser.skip_newlines(i64 %self24), !dbg !501
  %self26 = load i64, ptr %self, align 8, !dbg !501, !tbaa !6
  %call27 = call i64 @Parser.check(i64 %self26, i64 56), !dbg !501
  %cond28 = trunc i64 %call27 to i1, !dbg !501
  br i1 %cond28, label %then29, label %else30, !dbg !501

post.break:                                       ; No predecessors!
  br label %merge, !dbg !500

then29:                                           ; preds = %merge
  br label %while.end, !dbg !503

else30:                                           ; preds = %merge
  br label %merge31, !dbg !503

merge31:                                          ; preds = %else30, %post.break32
  %ifval33 = phi i64 [ 0, %post.break32 ], [ 0, %else30 ], !dbg !503
  %self34 = load i64, ptr %self, align 8, !dbg !504, !tbaa !6
  %call35 = call i64 @Parser.parse_pattern(i64 %self34), !dbg !504
  %pattern = alloca i64, align 8, !dbg !504
  store i64 %call35, ptr %pattern, align 8, !dbg !504
    #dbg_declare(ptr %pattern, !484, !DIExpression(), !505)
  %arrow_pos = alloca i64, align 8, !dbg !506
  %self36 = load i64, ptr %self, align 8, !dbg !506, !tbaa !6
  %call37 = call i64 @Parser.cur_pos(i64 %self36), !dbg !506
  store i64 %call37, ptr %arrow_pos, align 8, !dbg !506, !tbaa !6
    #dbg_declare(ptr %arrow_pos, !485, !DIExpression(), !507)
  %self38 = load i64, ptr %self, align 8, !dbg !506, !tbaa !6
  %call39 = call i64 @Parser.check(i64 %self38, i64 64), !dbg !506
  %cond40 = trunc i64 %call39 to i1, !dbg !506
  br i1 %cond40, label %then41, label %else42, !dbg !506

post.break32:                                     ; No predecessors!
  br label %merge31, !dbg !503

then41:                                           ; preds = %merge31
  %self44 = load i64, ptr %self, align 8, !dbg !508, !tbaa !6
  %call45 = call i64 @Parser.advance_pos(i64 %self44), !dbg !508
  store i64 %call45, ptr %arrow_pos, align 8, !dbg !508, !tbaa !6
  br label %merge43, !dbg !508

else42:                                           ; preds = %merge31
  %self46 = load i64, ptr %self, align 8, !dbg !508, !tbaa !6
  %call47 = call i64 @Parser.check(i64 %self46, i64 66), !dbg !508
  %and.l48 = trunc i64 %call47 to i1, !dbg !508
  br i1 %and.l48, label %and.rhs49, label %and.merge50, !dbg !508

merge43:                                          ; preds = %merge58, %then41
  %ifval66 = phi i64 [ %call45, %then41 ], [ %ifval65, %merge58 ], !dbg !509
  %body = alloca i64, align 8, !dbg !510
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !510
  %field67 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !510
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %field67, align 8, !dbg !510
  %self68 = load i64, ptr %self, align 8, !dbg !510, !tbaa !6
  %call69 = call i64 @Parser.cur_pos(i64 %self68), !dbg !510
  %field70 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !510
  store i64 %call69, ptr %field70, align 8, !dbg !510
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !510
  %shl = shl i64 %struct.i64, 8, !dbg !510
  %enum = or i64 %shl, 0, !dbg !510
  store i64 %enum, ptr %body, align 8, !dbg !510, !tbaa !6
    #dbg_declare(ptr %body, !486, !DIExpression(), !511)
  %consumed_newline = alloca i64, align 8, !dbg !512
  store i64 0, ptr %consumed_newline, align 8, !dbg !512, !tbaa !6
    #dbg_declare(ptr %consumed_newline, !487, !DIExpression(), !513)
  %self71 = load i64, ptr %self, align 8, !dbg !512, !tbaa !6
  %call72 = call i64 @Parser.check(i64 %self71, i64 55), !dbg !512
  %cond73 = trunc i64 %call72 to i1, !dbg !512
  br i1 %cond73, label %then74, label %else75, !dbg !512

and.rhs49:                                        ; preds = %else42
  %self51 = load i64, ptr %self, align 8, !dbg !508, !tbaa !6
  %call52 = call i64 @Parser.peek_kind(i64 %self51), !dbg !508
  %eq = icmp eq i64 %call52, 70, !dbg !508
  %eq.i64 = zext i1 %eq to i64, !dbg !508
  %and.r53 = trunc i64 %eq.i64 to i1, !dbg !508
  br label %and.merge50, !dbg !508

and.merge50:                                      ; preds = %and.rhs49, %else42
  %and54 = phi i64 [ 0, %else42 ], [ %eq.i64, %and.rhs49 ], !dbg !508
  %cond55 = trunc i64 %and54 to i1, !dbg !508
  br i1 %cond55, label %then56, label %else57, !dbg !508

then56:                                           ; preds = %and.merge50
  %self59 = load i64, ptr %self, align 8, !dbg !514, !tbaa !6
  %call60 = call i64 @Parser.advance_pos(i64 %self59), !dbg !514
  store i64 %call60, ptr %arrow_pos, align 8, !dbg !514, !tbaa !6
  %self61 = load i64, ptr %self, align 8, !dbg !514, !tbaa !6
  %call62 = call i64 @Parser.expect(i64 %self61, i64 70), !dbg !514
  br label %merge58, !dbg !514

else57:                                           ; preds = %and.merge50
  %self63 = load i64, ptr %self, align 8, !dbg !509, !tbaa !6
  %call64 = call i64 @Parser.expect_pos(i64 %self63, i64 64), !dbg !509
  store i64 %call64, ptr %arrow_pos, align 8, !dbg !509, !tbaa !6
  br label %merge58, !dbg !509

merge58:                                          ; preds = %else57, %then56
  %ifval65 = phi i64 [ %call62, %then56 ], [ %call64, %else57 ], !dbg !509
  br label %merge43, !dbg !509

then74:                                           ; preds = %merge43
  %self77 = load i64, ptr %self, align 8, !dbg !515, !tbaa !6
  %call78 = call i64 @Parser.parse_block(i64 %self77), !dbg !515
  %shl79 = shl i64 %call78, 8, !dbg !515
  %enum80 = or i64 %shl79, 18, !dbg !515
  store i64 %enum80, ptr %body, align 8, !dbg !515, !tbaa !6
  br label %merge76, !dbg !515

else75:                                           ; preds = %merge43
  %self81 = load i64, ptr %self, align 8, !dbg !515, !tbaa !6
  %call82 = call i64 @Parser.check(i64 %self81, i64 19), !dbg !515
  %cond83 = trunc i64 %call82 to i1, !dbg !515
  br i1 %cond83, label %then84, label %else85, !dbg !515

merge76:                                          ; preds = %merge86, %then74
  %ifval105 = phi i64 [ %enum80, %then74 ], [ %ifval104, %merge86 ], !dbg !516
  %arms106 = load i64, ptr %arms, align 8, !dbg !516, !tbaa !6
  %struct107 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !516
  %field108 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct107, i32 0, i32 0, !dbg !516
  store i64 %call35, ptr %field108, align 8, !dbg !516
  %arrow_pos109 = load i64, ptr %arrow_pos, align 8, !dbg !516, !tbaa !6
  %field110 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct107, i32 0, i32 1, !dbg !516
  store i64 %arrow_pos109, ptr %field110, align 8, !dbg !516
  %body111 = load i64, ptr %body, align 8, !dbg !516, !tbaa !6
  %field112 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct107, i32 0, i32 2, !dbg !516
  store i64 %body111, ptr %field112, align 8, !dbg !516
  %struct.i64113 = ptrtoint ptr %struct107 to i64, !dbg !516
  %call114 = call i64 @List.push(i64 %arms106, i64 %struct.i64113), !dbg !516
  %consumed_newline115 = load i64, ptr %consumed_newline, align 8, !dbg !516, !tbaa !6
  %not.cmp116 = icmp eq i64 %consumed_newline115, 0, !dbg !516
  %not117 = zext i1 %not.cmp116 to i64, !dbg !516
  %cond118 = trunc i64 %not117 to i1, !dbg !516
  br i1 %cond118, label %then119, label %else120, !dbg !516

then84:                                           ; preds = %else75
  %stmts = alloca i64, align 8, !dbg !517
  %call87 = call i64 @List.new(), !dbg !517
  store i64 %call87, ptr %stmts, align 8, !dbg !517, !tbaa !6
    #dbg_declare(ptr %stmts, !488, !DIExpression(), !518)
  %stmts88 = load i64, ptr %stmts, align 8, !dbg !517, !tbaa !6
  %self89 = load i64, ptr %self, align 8, !dbg !517, !tbaa !6
  %call90 = call i64 @Parser.parse_return_stmt(i64 %self89), !dbg !517
  %call91 = call i64 @List.push(i64 %stmts88, i64 %call90), !dbg !517
  %struct92 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !519
  %stmts93 = load i64, ptr %stmts, align 8, !dbg !519, !tbaa !6
  %field94 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct92, i32 0, i32 0, !dbg !519
  store i64 %stmts93, ptr %field94, align 8, !dbg !519
  %arrow_pos95 = load i64, ptr %arrow_pos, align 8, !dbg !519, !tbaa !6
  %field96 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct92, i32 0, i32 1, !dbg !519
  store i64 %arrow_pos95, ptr %field96, align 8, !dbg !519
  %arrow_pos97 = load i64, ptr %arrow_pos, align 8, !dbg !519, !tbaa !6
  %field98 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct92, i32 0, i32 2, !dbg !519
  store i64 %arrow_pos97, ptr %field98, align 8, !dbg !519
  %struct.i6499 = ptrtoint ptr %struct92 to i64, !dbg !519
  %shl100 = shl i64 %struct.i6499, 8, !dbg !519
  %enum101 = or i64 %shl100, 18, !dbg !519
  store i64 %enum101, ptr %body, align 8, !dbg !519, !tbaa !6
  store i64 1, ptr %consumed_newline, align 8, !dbg !520, !tbaa !6
  br label %merge86, !dbg !520

else85:                                           ; preds = %else75
  %self102 = load i64, ptr %self, align 8, !dbg !516, !tbaa !6
  %call103 = call i64 @Parser.parse_expr(i64 %self102), !dbg !516
  store i64 %call103, ptr %body, align 8, !dbg !516, !tbaa !6
  br label %merge86, !dbg !516

merge86:                                          ; preds = %else85, %then84
  %ifval104 = phi i64 [ 1, %then84 ], [ %call103, %else85 ], !dbg !516
  br label %merge76, !dbg !516

then119:                                          ; preds = %merge76
  %self122 = load i64, ptr %self, align 8, !dbg !516, !tbaa !6
  %call123 = call i64 @Parser.expect_newline(i64 %self122), !dbg !516
  br label %merge121, !dbg !516

else120:                                          ; preds = %merge76
  br label %merge121, !dbg !516

merge121:                                         ; preds = %else120, %then119
  %ifval124 = phi i64 [ %call123, %then119 ], [ 0, %else120 ], !dbg !516
  %self125 = load i64, ptr %self, align 8, !dbg !516, !tbaa !6
  %s.ptr126 = inttoptr i64 %self125 to ptr, !dbg !516
  %field127 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr126, i32 0, i32 1, !dbg !516
  %pos128 = load i64, ptr %field127, align 8, !dbg !516
  %le = icmp sle i64 %pos128, %pos, !dbg !516
  %le.i64 = zext i1 %le to i64, !dbg !516
  %cond129 = trunc i64 %le.i64 to i1, !dbg !516
  br i1 %cond129, label %then130, label %else131, !dbg !516

then130:                                          ; preds = %merge121
  %self133 = load i64, ptr %self, align 8, !dbg !516, !tbaa !6
  %self134 = load i64, ptr %self, align 8, !dbg !516, !tbaa !6
  %call135 = call i64 @Parser.cur_pos(i64 %self134), !dbg !516
  %call136 = call i64 @Parser.error(i64 %self133, i64 %call135, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !516
  %self137 = load i64, ptr %self, align 8, !dbg !516, !tbaa !6
  %call138 = call i64 @Parser.at_end(i64 %self137), !dbg !516
  %not.cmp139 = icmp eq i64 %call138, 0, !dbg !516
  %not140 = zext i1 %not.cmp139 to i64, !dbg !516
  %cond141 = trunc i64 %not140 to i1, !dbg !516
  br i1 %cond141, label %then142, label %else143, !dbg !516

else131:                                          ; preds = %merge121
  br label %merge132, !dbg !516

merge132:                                         ; preds = %else131, %merge144
  %ifval148 = phi i64 [ %ifval147, %merge144 ], [ 0, %else131 ], !dbg !516
  %cur = load i64, ptr %arm_steps, align 8, !dbg !498
  %addaug = add i64 %cur, 1, !dbg !498
  store i64 %addaug, ptr %arm_steps, align 8, !dbg !498, !tbaa !6
  br label %while.cond, !dbg !498

then142:                                          ; preds = %then130
  %self145 = load i64, ptr %self, align 8, !dbg !516, !tbaa !6
  %call146 = call i64 @Parser.advance(i64 %self145), !dbg !516
  br label %merge144, !dbg !516

else143:                                          ; preds = %then130
  br label %merge144, !dbg !516

merge144:                                         ; preds = %else143, %then142
  %ifval147 = phi i64 [ %call146, %then142 ], [ 0, %else143 ], !dbg !516
  br label %merge132, !dbg !516
}

define i64 @Parser.parse_unsafe_expr(i64 %0) !dbg !521 {
entry:
  %self = alloca i64, align 8, !dbg !526
  store i64 %0, ptr %self, align 8, !dbg !526
  %self1 = load i64, ptr %self, align 8, !dbg !535, !tbaa !6
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 45), !dbg !535
  %kw_pos = alloca i64, align 8, !dbg !535
  store i64 %call, ptr %kw_pos, align 8, !dbg !535
    #dbg_declare(ptr %kw_pos, !523, !DIExpression(), !536)
  %self2 = load i64, ptr %self, align 8, !dbg !535, !tbaa !6
  %call3 = call i64 @Parser.expect(i64 %self2, i64 53), !dbg !535
  %reason = alloca i64, align 8, !dbg !537
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %reason, align 8, !dbg !537, !tbaa !6
    #dbg_declare(ptr %reason, !524, !DIExpression(), !538)
  %self4 = load i64, ptr %self, align 8, !dbg !537, !tbaa !6
  %call5 = call i64 @Parser.check(i64 %self4, i64 6), !dbg !537
  %cond = trunc i64 %call5 to i1, !dbg !537
  br i1 %cond, label %then, label %else, !dbg !537

then:                                             ; preds = %entry
  %self6 = load i64, ptr %self, align 8, !dbg !539, !tbaa !6
  %call7 = call i64 @Parser.advance_lexeme(i64 %self6), !dbg !539
  store i64 %call7, ptr %reason, align 8, !dbg !539, !tbaa !6
  br label %merge, !dbg !539

else:                                             ; preds = %entry
  %self8 = load i64, ptr %self, align 8, !dbg !539, !tbaa !6
  %self9 = load i64, ptr %self, align 8, !dbg !539, !tbaa !6
  %call10 = call i64 @Parser.cur_pos(i64 %self9), !dbg !539
  %call11 = call i64 @Parser.error(i64 %self8, i64 %call10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !539
  br label %merge, !dbg !539

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call7, %then ], [ %call11, %else ], !dbg !539
  %self12 = load i64, ptr %self, align 8, !dbg !539, !tbaa !6
  %call13 = call i64 @Parser.expect(i64 %self12, i64 54), !dbg !539
  %self14 = load i64, ptr %self, align 8, !dbg !539, !tbaa !6
  %call15 = call i64 @Parser.skip_newlines(i64 %self14), !dbg !539
  %self16 = load i64, ptr %self, align 8, !dbg !539, !tbaa !6
  %call17 = call i64 @Parser.check(i64 %self16, i64 55), !dbg !539
  %not.cmp = icmp eq i64 %call17, 0, !dbg !539
  %not = zext i1 %not.cmp to i64, !dbg !539
  %cond18 = trunc i64 %not to i1, !dbg !539
  br i1 %cond18, label %then19, label %else20, !dbg !539

then19:                                           ; preds = %merge
  %self22 = load i64, ptr %self, align 8, !dbg !539, !tbaa !6
  %self23 = load i64, ptr %self, align 8, !dbg !539, !tbaa !6
  %call24 = call i64 @Parser.cur_pos(i64 %self23), !dbg !539
  %call25 = call i64 @Parser.error(i64 %self22, i64 %call24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !539
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !540
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !540
  store i64 %call, ptr %field, align 8, !dbg !540
  %reason26 = load i64, ptr %reason, align 8, !dbg !540, !tbaa !6
  %field27 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !540
  store i64 %reason26, ptr %field27, align 8, !dbg !540
  %struct28 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !540
  %call29 = call i64 @List.new(), !dbg !540
  %field30 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct28, i32 0, i32 0, !dbg !540
  store i64 %call29, ptr %field30, align 8, !dbg !540
  %field31 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct28, i32 0, i32 1, !dbg !540
  store i64 %call, ptr %field31, align 8, !dbg !540
  %field32 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct28, i32 0, i32 2, !dbg !540
  store i64 %call, ptr %field32, align 8, !dbg !540
  %struct.i64 = ptrtoint ptr %struct28 to i64, !dbg !540
  %field33 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !540
  store i64 %struct.i64, ptr %field33, align 8, !dbg !540
  %struct.i6434 = ptrtoint ptr %struct to i64, !dbg !540
  %shl = shl i64 %struct.i6434, 8, !dbg !540
  %enum = or i64 %shl, 22, !dbg !540
  ret i64 %enum, !dbg !540

else20:                                           ; preds = %merge
  br label %merge21, !dbg !540

merge21:                                          ; preds = %else20
  %self35 = load i64, ptr %self, align 8, !dbg !541, !tbaa !6
  %call36 = call i64 @Parser.parse_block(i64 %self35), !dbg !541
  %body = alloca i64, align 8, !dbg !541
  store i64 %call36, ptr %body, align 8, !dbg !541
    #dbg_declare(ptr %body, !525, !DIExpression(), !542)
  %struct37 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !543
  %field38 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct37, i32 0, i32 0, !dbg !543
  store i64 %call, ptr %field38, align 8, !dbg !543
  %reason39 = load i64, ptr %reason, align 8, !dbg !543, !tbaa !6
  %field40 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct37, i32 0, i32 1, !dbg !543
  store i64 %reason39, ptr %field40, align 8, !dbg !543
  %field41 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct37, i32 0, i32 2, !dbg !543
  store i64 %call36, ptr %field41, align 8, !dbg !543
  %struct.i6442 = ptrtoint ptr %struct37 to i64, !dbg !543
  %shl43 = shl i64 %struct.i6442, 8, !dbg !543
  %enum44 = or i64 %shl43, 22, !dbg !543
  ret i64 %enum44, !dbg !543
}

define i64 @Parser.parse_closure(i64 %0) !dbg !527 {
entry:
  %self = alloca i64, align 8, !dbg !499
  store i64 %0, ptr %self, align 8, !dbg !499
  %self1 = load i64, ptr %self, align 8, !dbg !544, !tbaa !6
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 79), !dbg !544
  %pipe_pos = alloca i64, align 8, !dbg !544
  store i64 %call, ptr %pipe_pos, align 8, !dbg !544
    #dbg_declare(ptr %pipe_pos, !529, !DIExpression(), !545)
  %params = alloca i64, align 8, !dbg !546
  %call2 = call i64 @List.new(), !dbg !546
  store i64 %call2, ptr %params, align 8, !dbg !546, !tbaa !6
    #dbg_declare(ptr %params, !530, !DIExpression(), !547)
  %steps = alloca i64, align 8, !dbg !548
  store i64 0, ptr %steps, align 8, !dbg !548, !tbaa !6
    #dbg_declare(ptr %steps, !531, !DIExpression(), !549)
  br label %while.cond, !dbg !550

while.cond:                                       ; preds = %merge43, %entry
  %self3 = load i64, ptr %self, align 8, !dbg !550, !tbaa !6
  %call4 = call i64 @Parser.check(i64 %self3, i64 79), !dbg !550
  %not.cmp = icmp eq i64 %call4, 0, !dbg !550
  %not = zext i1 %not.cmp to i64, !dbg !550
  %and.l = trunc i64 %not to i1, !dbg !550
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !550

while.body:                                       ; preds = %and.merge
  %steps9 = load i64, ptr %steps, align 8, !dbg !550, !tbaa !6
  %ge = icmp sge i64 %steps9, 1024, !dbg !550
  %ge.i64 = zext i1 %ge to i64, !dbg !550
  %cond10 = trunc i64 %ge.i64 to i1, !dbg !550
  br i1 %cond10, label %then, label %else, !dbg !550

while.end:                                        ; preds = %then28, %then, %and.merge
  %self56 = load i64, ptr %self, align 8, !dbg !551, !tbaa !6
  %call57 = call i64 @Parser.expect(i64 %self56, i64 79), !dbg !551
  %struct58 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !526
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct58, i32 0, i32 0, !dbg !526
  store i64 %call, ptr %field59, align 8, !dbg !526
  %params60 = load i64, ptr %params, align 8, !dbg !526, !tbaa !6
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct58, i32 0, i32 1, !dbg !526
  store i64 %params60, ptr %field61, align 8, !dbg !526
  %etag62 = call i64 @Option.None(), !dbg !526
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct58, i32 0, i32 2, !dbg !526
  store i64 %etag62, ptr %field63, align 8, !dbg !526
  %self64 = load i64, ptr %self, align 8, !dbg !526, !tbaa !6
  %call65 = call i64 @Parser.parse_expr(i64 %self64), !dbg !526
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct58, i32 0, i32 3, !dbg !526
  store i64 %call65, ptr %field66, align 8, !dbg !526
  %struct.i6467 = ptrtoint ptr %struct58 to i64, !dbg !526
  %shl68 = shl i64 %struct.i6467, 8, !dbg !526
  %enum69 = or i64 %shl68, 20, !dbg !526
  ret i64 %enum69, !dbg !526

and.rhs:                                          ; preds = %while.cond
  %self5 = load i64, ptr %self, align 8, !dbg !550, !tbaa !6
  %call6 = call i64 @Parser.at_end(i64 %self5), !dbg !550
  %not.cmp7 = icmp eq i64 %call6, 0, !dbg !550
  %not8 = zext i1 %not.cmp7 to i64, !dbg !550
  %and.r = trunc i64 %not8 to i1, !dbg !550
  br label %and.merge, !dbg !550

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not8, %and.rhs ], !dbg !550
  %cond = trunc i64 %and to i1, !dbg !550
  br i1 %cond, label %while.body, label %while.end, !dbg !550

then:                                             ; preds = %while.body
  %self11 = load i64, ptr %self, align 8, !dbg !550, !tbaa !6
  %self12 = load i64, ptr %self, align 8, !dbg !550, !tbaa !6
  %call13 = call i64 @Parser.cur_pos(i64 %self12), !dbg !550
  %call14 = call i64 @Parser.error(i64 %self11, i64 %call13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !550
  br label %while.end, !dbg !552

else:                                             ; preds = %while.body
  br label %merge, !dbg !552

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !552
  %params15 = load i64, ptr %params, align 8, !dbg !552, !tbaa !6
  %call16 = call i64 @List.len(i64 %params15), !dbg !552
  %gt = icmp sgt i64 %call16, 0, !dbg !552
  %gt.i64 = zext i1 %gt to i64, !dbg !552
  %cond17 = trunc i64 %gt.i64 to i1, !dbg !552
  br i1 %cond17, label %then18, label %else19, !dbg !552

post.break:                                       ; No predecessors!
  br label %merge, !dbg !552

then18:                                           ; preds = %merge
  %self21 = load i64, ptr %self, align 8, !dbg !552, !tbaa !6
  %call22 = call i64 @Parser.expect(i64 %self21, i64 59), !dbg !552
  %self23 = load i64, ptr %self, align 8, !dbg !552, !tbaa !6
  %call24 = call i64 @Parser.skip_newlines(i64 %self23), !dbg !552
  %self25 = load i64, ptr %self, align 8, !dbg !552, !tbaa !6
  %call26 = call i64 @Parser.check(i64 %self25, i64 79), !dbg !552
  %cond27 = trunc i64 %call26 to i1, !dbg !552
  br i1 %cond27, label %then28, label %else29, !dbg !552

else19:                                           ; preds = %merge
  br label %merge20, !dbg !553

merge20:                                          ; preds = %else19, %merge30
  %ifval33 = phi i64 [ %ifval32, %merge30 ], [ 0, %else19 ], !dbg !553
  %self34 = load i64, ptr %self, align 8, !dbg !554, !tbaa !6
  %call35 = call i64 @Parser.cur_pos(i64 %self34), !dbg !554
  %p_pos = alloca i64, align 8, !dbg !554
  store i64 %call35, ptr %p_pos, align 8, !dbg !554
    #dbg_declare(ptr %p_pos, !532, !DIExpression(), !555)
  %self36 = load i64, ptr %self, align 8, !dbg !556, !tbaa !6
  %call37 = call i64 @Parser.expect_lexeme(i64 %self36, i64 3), !dbg !556
  %p_name = alloca i64, align 8, !dbg !556
  store i64 %call37, ptr %p_name, align 8, !dbg !556
    #dbg_declare(ptr %p_name, !533, !DIExpression(), !557)
  %p_type = alloca i64, align 8, !dbg !558
  %etag = call i64 @Option.None(), !dbg !558
  store i64 %etag, ptr %p_type, align 8, !dbg !558, !tbaa !6
    #dbg_declare(ptr %p_type, !534, !DIExpression(), !559)
  %self38 = load i64, ptr %self, align 8, !dbg !558, !tbaa !6
  %call39 = call i64 @Parser.check(i64 %self38, i64 61), !dbg !558
  %cond40 = trunc i64 %call39 to i1, !dbg !558
  br i1 %cond40, label %then41, label %else42, !dbg !558

then28:                                           ; preds = %then18
  br label %while.end, !dbg !553

else29:                                           ; preds = %then18
  br label %merge30, !dbg !553

merge30:                                          ; preds = %else29, %post.break31
  %ifval32 = phi i64 [ 0, %post.break31 ], [ 0, %else29 ], !dbg !553
  br label %merge20, !dbg !553

post.break31:                                     ; No predecessors!
  br label %merge30, !dbg !553

then41:                                           ; preds = %merge20
  %self44 = load i64, ptr %self, align 8, !dbg !558, !tbaa !6
  %call45 = call i64 @Parser.advance(i64 %self44), !dbg !558
  %tag = call i64 @Option.Some(), !dbg !560
  %self46 = load i64, ptr %self, align 8, !dbg !560, !tbaa !6
  %call47 = call i64 @Parser.parse_type(i64 %self46), !dbg !560
  %shl = shl i64 %call47, 8, !dbg !560
  %enum = or i64 %shl, %tag, !dbg !560
  store i64 %enum, ptr %p_type, align 8, !dbg !560, !tbaa !6
  br label %merge43, !dbg !560

else42:                                           ; preds = %merge20
  br label %merge43, !dbg !560

merge43:                                          ; preds = %else42, %then41
  %ifval48 = phi i64 [ %enum, %then41 ], [ 0, %else42 ], !dbg !560
  %params49 = load i64, ptr %params, align 8, !dbg !560, !tbaa !6
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !560
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !560
  store i64 %call37, ptr %field, align 8, !dbg !560
  %field50 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !560
  store i64 %call35, ptr %field50, align 8, !dbg !560
  %p_type51 = load i64, ptr %p_type, align 8, !dbg !560, !tbaa !6
  %field52 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !560
  store i64 %p_type51, ptr %field52, align 8, !dbg !560
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !560
  %call53 = call i64 @List.push(i64 %params49, i64 %struct.i64), !dbg !560
  %self54 = load i64, ptr %self, align 8, !dbg !560, !tbaa !6
  %call55 = call i64 @Parser.skip_newlines(i64 %self54), !dbg !560
  %cur = load i64, ptr %steps, align 8, !dbg !551
  %addaug = add i64 %cur, 1, !dbg !551
  store i64 %addaug, ptr %steps, align 8, !dbg !551, !tbaa !6
  br label %while.cond, !dbg !551
}

declare i64 @token_name(i64)

declare i64 @__vela_string_concat(i64, i64)

define i64 @Parser.is_type_like_name(i64 %0, i64 %1) !dbg !385 {
entry:
  %self = alloca i64, align 8, !dbg !315
  store i64 %0, ptr %self, align 8, !dbg !315
  %name = alloca i64, align 8, !dbg !315
  store i64 %1, ptr %name, align 8, !dbg !315
  %name1 = load i64, ptr %name, align 8, !dbg !315, !tbaa !6
  %call = call i64 @strlen(i64 %name1), !dbg !315
  %eq = icmp eq i64 %call, 0, !dbg !315
  %eq.i64 = zext i1 %eq to i64, !dbg !315
  %cond = trunc i64 %eq.i64 to i1, !dbg !315
  br i1 %cond, label %then, label %else, !dbg !315

then:                                             ; preds = %entry
  ret i64 0, !dbg !561

else:                                             ; preds = %entry
  br label %merge, !dbg !561

merge:                                            ; preds = %else
  %name2 = load i64, ptr %name, align 8, !dbg !562, !tbaa !6
  %call3 = call i64 @byte_at(i64 %name2, i64 0), !dbg !562
  %c0 = alloca i64, align 8, !dbg !562
  store i64 %call3, ptr %c0, align 8, !dbg !562
    #dbg_declare(ptr %c0, !387, !DIExpression(), !563)
  %ge = icmp sge i64 %call3, 65, !dbg !562
  %ge.i64 = zext i1 %ge to i64, !dbg !562
  %and.l = trunc i64 %ge.i64 to i1, !dbg !562
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !562

and.rhs:                                          ; preds = %merge
  %le = icmp sle i64 %call3, 90, !dbg !562
  %le.i64 = zext i1 %le to i64, !dbg !562
  %and.r = trunc i64 %le.i64 to i1, !dbg !562
  br label %and.merge, !dbg !562

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %le.i64, %and.rhs ], !dbg !562
  %cond4 = trunc i64 %and to i1, !dbg !562
  br i1 %cond4, label %then5, label %else6, !dbg !562

then5:                                            ; preds = %and.merge
  ret i64 1, !dbg !564

else6:                                            ; preds = %and.merge
  br label %merge7, !dbg !564

merge7:                                           ; preds = %else6
  %name8 = load i64, ptr %name, align 8, !dbg !564, !tbaa !6
  %call9 = call i64 @strlen(i64 %name8), !dbg !564
  %ne = icmp ne i64 %call9, 6, !dbg !564
  %ne.i64 = zext i1 %ne to i64, !dbg !564
  %cond10 = trunc i64 %ne.i64 to i1, !dbg !564
  br i1 %cond10, label %then11, label %else12, !dbg !564

then11:                                           ; preds = %merge7
  ret i64 0, !dbg !565

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !565

merge13:                                          ; preds = %else12
  %name14 = load i64, ptr %name, align 8, !dbg !384, !tbaa !6
  %call15 = call i64 @byte_at(i64 %name14, i64 0), !dbg !384
  %eq16 = icmp eq i64 %call15, 115, !dbg !384
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !384
  %and.l18 = trunc i64 %eq.i6417 to i1, !dbg !384
  br i1 %and.l18, label %and.rhs19, label %and.merge20, !dbg !384

and.rhs19:                                        ; preds = %merge13
  %name21 = load i64, ptr %name, align 8, !dbg !384, !tbaa !6
  %call22 = call i64 @byte_at(i64 %name21, i64 1), !dbg !384
  %eq23 = icmp eq i64 %call22, 116, !dbg !384
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !384
  %and.r25 = trunc i64 %eq.i6424 to i1, !dbg !384
  br label %and.merge20, !dbg !384

and.merge20:                                      ; preds = %and.rhs19, %merge13
  %and26 = phi i64 [ 0, %merge13 ], [ %eq.i6424, %and.rhs19 ], !dbg !384
  %and.l27 = trunc i64 %and26 to i1, !dbg !384
  br i1 %and.l27, label %and.rhs28, label %and.merge29, !dbg !384

and.rhs28:                                        ; preds = %and.merge20
  %name30 = load i64, ptr %name, align 8, !dbg !384, !tbaa !6
  %call31 = call i64 @byte_at(i64 %name30, i64 2), !dbg !384
  %eq32 = icmp eq i64 %call31, 114, !dbg !384
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !384
  %and.r34 = trunc i64 %eq.i6433 to i1, !dbg !384
  br label %and.merge29, !dbg !384

and.merge29:                                      ; preds = %and.rhs28, %and.merge20
  %and35 = phi i64 [ 0, %and.merge20 ], [ %eq.i6433, %and.rhs28 ], !dbg !384
  %and.l36 = trunc i64 %and35 to i1, !dbg !384
  br i1 %and.l36, label %and.rhs37, label %and.merge38, !dbg !384

and.rhs37:                                        ; preds = %and.merge29
  %name39 = load i64, ptr %name, align 8, !dbg !384, !tbaa !6
  %call40 = call i64 @byte_at(i64 %name39, i64 3), !dbg !384
  %eq41 = icmp eq i64 %call40, 105, !dbg !384
  %eq.i6442 = zext i1 %eq41 to i64, !dbg !384
  %and.r43 = trunc i64 %eq.i6442 to i1, !dbg !384
  br label %and.merge38, !dbg !384

and.merge38:                                      ; preds = %and.rhs37, %and.merge29
  %and44 = phi i64 [ 0, %and.merge29 ], [ %eq.i6442, %and.rhs37 ], !dbg !384
  %and.l45 = trunc i64 %and44 to i1, !dbg !384
  br i1 %and.l45, label %and.rhs46, label %and.merge47, !dbg !384

and.rhs46:                                        ; preds = %and.merge38
  %name48 = load i64, ptr %name, align 8, !dbg !384, !tbaa !6
  %call49 = call i64 @byte_at(i64 %name48, i64 4), !dbg !384
  %eq50 = icmp eq i64 %call49, 110, !dbg !384
  %eq.i6451 = zext i1 %eq50 to i64, !dbg !384
  %and.r52 = trunc i64 %eq.i6451 to i1, !dbg !384
  br label %and.merge47, !dbg !384

and.merge47:                                      ; preds = %and.rhs46, %and.merge38
  %and53 = phi i64 [ 0, %and.merge38 ], [ %eq.i6451, %and.rhs46 ], !dbg !384
  %and.l54 = trunc i64 %and53 to i1, !dbg !384
  br i1 %and.l54, label %and.rhs55, label %and.merge56, !dbg !384

and.rhs55:                                        ; preds = %and.merge47
  %name57 = load i64, ptr %name, align 8, !dbg !384, !tbaa !6
  %call58 = call i64 @byte_at(i64 %name57, i64 5), !dbg !384
  %eq59 = icmp eq i64 %call58, 103, !dbg !384
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !384
  %and.r61 = trunc i64 %eq.i6460 to i1, !dbg !384
  br label %and.merge56, !dbg !384

and.merge56:                                      ; preds = %and.rhs55, %and.merge47
  %and62 = phi i64 [ 0, %and.merge47 ], [ %eq.i6460, %and.rhs55 ], !dbg !384
  ret i64 %and62, !dbg !384
}

define i64 @Parser.token_kind_at(i64 %0, i64 %1) !dbg !420 {
entry:
  %self = alloca i64, align 8, !dbg !379
  store i64 %0, ptr %self, align 8, !dbg !379
  %i = alloca i64, align 8, !dbg !379
  store i64 %1, ptr %i, align 8, !dbg !379
  %i1 = load i64, ptr %i, align 8, !dbg !379, !tbaa !6
  %self2 = load i64, ptr %self, align 8, !dbg !379, !tbaa !6
  %s.ptr = inttoptr i64 %self2 to ptr, !dbg !379
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !379
  %tokens = load i64, ptr %field, align 8, !dbg !379
  %call = call i64 @__token_list_len(i64 %tokens), !dbg !379
  %ge = icmp sge i64 %i1, %call, !dbg !379
  %ge.i64 = zext i1 %ge to i64, !dbg !379
  %cond = trunc i64 %ge.i64 to i1, !dbg !379
  br i1 %cond, label %then, label %else, !dbg !379

then:                                             ; preds = %entry
  ret i64 1, !dbg !566

else:                                             ; preds = %entry
  br label %merge, !dbg !566

merge:                                            ; preds = %else
  %self3 = load i64, ptr %self, align 8, !dbg !419, !tbaa !6
  %s.ptr4 = inttoptr i64 %self3 to ptr, !dbg !419
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !419
  %tokens6 = load i64, ptr %field5, align 8, !dbg !419
  %i7 = load i64, ptr %i, align 8, !dbg !419, !tbaa !6
  %call8 = call i64 @__list_token_kind_at(i64 %tokens6, i64 %i7), !dbg !419
  ret i64 %call8, !dbg !419
}

declare i64 @Option.None()

declare i64 @Option.Some()

declare i64 @Parser.parse_pattern(i64)

declare i64 @Parser.peek_kind(i64)

declare i64 @Parser.parse_return_stmt(i64)

declare i64 @Parser.expect_newline(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/parser/expr.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Parser.parse_expr", linkageName: "Parser.parse_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 22, column: 9, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "Parser.parse_or_expr", linkageName: "Parser.parse_or_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !11)
!11 = !{!12, !14, !15}
!12 = !DILocalVariable(name: "left", scope: !10, file: !1, line: 26, type: !13)
!13 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!14 = !DILocalVariable(name: "op_pos", scope: !10, file: !1, line: 28, type: !13)
!15 = !DILocalVariable(name: "right", scope: !10, file: !1, line: 29, type: !13)
!16 = !DILocation(line: 26, column: 9, scope: !10)
!17 = !DILocation(line: 26, scope: !10)
!18 = !DILocation(line: 27, column: 9, scope: !10)
!19 = !DILocation(line: 28, column: 13, scope: !10)
!20 = !DILocation(line: 28, scope: !10)
!21 = !DILocation(line: 29, column: 13, scope: !10)
!22 = !DILocation(line: 29, scope: !10)
!23 = !DILocation(line: 30, column: 18, scope: !10)
!24 = !DILocation(line: 32, column: 9, scope: !10)
!25 = distinct !DISubprogram(name: "Parser.parse_and_expr", linkageName: "Parser.parse_and_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !26)
!26 = !{!27, !28, !29}
!27 = !DILocalVariable(name: "left", scope: !25, file: !1, line: 36, type: !13)
!28 = !DILocalVariable(name: "op_pos", scope: !25, file: !1, line: 38, type: !13)
!29 = !DILocalVariable(name: "right", scope: !25, file: !1, line: 39, type: !13)
!30 = !DILocation(line: 36, column: 9, scope: !25)
!31 = !DILocation(line: 36, scope: !25)
!32 = !DILocation(line: 37, column: 9, scope: !25)
!33 = !DILocation(line: 38, column: 13, scope: !25)
!34 = !DILocation(line: 38, scope: !25)
!35 = !DILocation(line: 39, column: 13, scope: !25)
!36 = !DILocation(line: 39, scope: !25)
!37 = !DILocation(line: 40, column: 18, scope: !25)
!38 = !DILocation(line: 42, column: 9, scope: !25)
!39 = distinct !DISubprogram(name: "Parser.parse_comparison", linkageName: "Parser.parse_comparison", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !40)
!40 = !{!41, !42, !43, !44}
!41 = !DILocalVariable(name: "left", scope: !39, file: !1, line: 46, type: !13)
!42 = !DILocalVariable(name: "op", scope: !39, file: !1, line: 48, type: !13)
!43 = !DILocalVariable(name: "op_pos", scope: !39, file: !1, line: 49, type: !13)
!44 = !DILocalVariable(name: "right", scope: !39, file: !1, line: 50, type: !13)
!45 = !DILocation(line: 46, column: 9, scope: !39)
!46 = !DILocation(line: 46, scope: !39)
!47 = !DILocation(line: 48, column: 13, scope: !39)
!48 = !DILocation(line: 48, scope: !39)
!49 = !DILocation(line: 49, column: 13, scope: !39)
!50 = !DILocation(line: 49, scope: !39)
!51 = !DILocation(line: 50, column: 13, scope: !39)
!52 = !DILocation(line: 50, scope: !39)
!53 = !DILocation(line: 51, column: 13, scope: !39)
!54 = !DILocation(line: 53, column: 9, scope: !39)
!55 = distinct !DISubprogram(name: "Parser.parse_bit_or", linkageName: "Parser.parse_bit_or", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !56)
!56 = !{!57, !58, !59}
!57 = !DILocalVariable(name: "left", scope: !55, file: !1, line: 57, type: !13)
!58 = !DILocalVariable(name: "op_pos", scope: !55, file: !1, line: 59, type: !13)
!59 = !DILocalVariable(name: "right", scope: !55, file: !1, line: 60, type: !13)
!60 = !DILocation(line: 57, column: 9, scope: !55)
!61 = !DILocation(line: 57, scope: !55)
!62 = !DILocation(line: 58, column: 9, scope: !55)
!63 = !DILocation(line: 59, column: 13, scope: !55)
!64 = !DILocation(line: 59, scope: !55)
!65 = !DILocation(line: 60, column: 13, scope: !55)
!66 = !DILocation(line: 60, scope: !55)
!67 = !DILocation(line: 61, column: 18, scope: !55)
!68 = !DILocation(line: 63, column: 9, scope: !55)
!69 = distinct !DISubprogram(name: "Parser.parse_bit_xor", linkageName: "Parser.parse_bit_xor", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !70)
!70 = !{!71, !72, !73}
!71 = !DILocalVariable(name: "left", scope: !69, file: !1, line: 67, type: !13)
!72 = !DILocalVariable(name: "op_pos", scope: !69, file: !1, line: 69, type: !13)
!73 = !DILocalVariable(name: "right", scope: !69, file: !1, line: 70, type: !13)
!74 = !DILocation(line: 67, column: 9, scope: !69)
!75 = !DILocation(line: 67, scope: !69)
!76 = !DILocation(line: 68, column: 9, scope: !69)
!77 = !DILocation(line: 69, column: 13, scope: !69)
!78 = !DILocation(line: 69, scope: !69)
!79 = !DILocation(line: 70, column: 13, scope: !69)
!80 = !DILocation(line: 70, scope: !69)
!81 = !DILocation(line: 71, column: 18, scope: !69)
!82 = !DILocation(line: 73, column: 9, scope: !69)
!83 = distinct !DISubprogram(name: "Parser.parse_bit_and", linkageName: "Parser.parse_bit_and", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !84)
!84 = !{!85, !86, !87}
!85 = !DILocalVariable(name: "left", scope: !83, file: !1, line: 77, type: !13)
!86 = !DILocalVariable(name: "op_pos", scope: !83, file: !1, line: 79, type: !13)
!87 = !DILocalVariable(name: "right", scope: !83, file: !1, line: 80, type: !13)
!88 = !DILocation(line: 77, column: 9, scope: !83)
!89 = !DILocation(line: 77, scope: !83)
!90 = !DILocation(line: 78, column: 9, scope: !83)
!91 = !DILocation(line: 79, column: 13, scope: !83)
!92 = !DILocation(line: 79, scope: !83)
!93 = !DILocation(line: 80, column: 13, scope: !83)
!94 = !DILocation(line: 80, scope: !83)
!95 = !DILocation(line: 81, column: 18, scope: !83)
!96 = !DILocation(line: 83, column: 9, scope: !83)
!97 = distinct !DISubprogram(name: "Parser.parse_shift", linkageName: "Parser.parse_shift", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !98)
!98 = !{!99, !100, !101, !102}
!99 = !DILocalVariable(name: "left", scope: !97, file: !1, line: 87, type: !13)
!100 = !DILocalVariable(name: "op", scope: !97, file: !1, line: 89, type: !13)
!101 = !DILocalVariable(name: "op_pos", scope: !97, file: !1, line: 90, type: !13)
!102 = !DILocalVariable(name: "right", scope: !97, file: !1, line: 91, type: !13)
!103 = !DILocation(line: 87, column: 9, scope: !97)
!104 = !DILocation(line: 87, scope: !97)
!105 = !DILocation(line: 88, column: 9, scope: !97)
!106 = !DILocation(line: 89, column: 13, scope: !97)
!107 = !DILocation(line: 89, scope: !97)
!108 = !DILocation(line: 90, column: 13, scope: !97)
!109 = !DILocation(line: 90, scope: !97)
!110 = !DILocation(line: 91, column: 13, scope: !97)
!111 = !DILocation(line: 91, scope: !97)
!112 = !DILocation(line: 92, column: 18, scope: !97)
!113 = !DILocation(line: 94, column: 9, scope: !97)
!114 = distinct !DISubprogram(name: "Parser.parse_range_expr", linkageName: "Parser.parse_range_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !115)
!115 = !{!116, !117, !118, !119}
!116 = !DILocalVariable(name: "left", scope: !114, file: !1, line: 98, type: !13)
!117 = !DILocalVariable(name: "inclusive", scope: !114, file: !1, line: 100, type: !13)
!118 = !DILocalVariable(name: "pos", scope: !114, file: !1, line: 101, type: !13)
!119 = !DILocalVariable(name: "right", scope: !114, file: !1, line: 102, type: !13)
!120 = !DILocation(line: 98, column: 9, scope: !114)
!121 = !DILocation(line: 98, scope: !114)
!122 = !DILocation(line: 100, column: 13, scope: !114)
!123 = !DILocation(line: 100, scope: !114)
!124 = !DILocation(line: 101, column: 13, scope: !114)
!125 = !DILocation(line: 101, scope: !114)
!126 = !DILocation(line: 102, column: 13, scope: !114)
!127 = !DILocation(line: 102, scope: !114)
!128 = !DILocation(line: 103, column: 13, scope: !114)
!129 = !DILocation(line: 105, column: 9, scope: !114)
!130 = distinct !DISubprogram(name: "Parser.parse_add_sub", linkageName: "Parser.parse_add_sub", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !131)
!131 = !{!132, !133, !134, !135}
!132 = !DILocalVariable(name: "left", scope: !130, file: !1, line: 109, type: !13)
!133 = !DILocalVariable(name: "op", scope: !130, file: !1, line: 111, type: !13)
!134 = !DILocalVariable(name: "op_pos", scope: !130, file: !1, line: 112, type: !13)
!135 = !DILocalVariable(name: "right", scope: !130, file: !1, line: 113, type: !13)
!136 = !DILocation(line: 109, column: 9, scope: !130)
!137 = !DILocation(line: 109, scope: !130)
!138 = !DILocation(line: 110, column: 9, scope: !130)
!139 = !DILocation(line: 111, column: 13, scope: !130)
!140 = !DILocation(line: 111, scope: !130)
!141 = !DILocation(line: 112, column: 13, scope: !130)
!142 = !DILocation(line: 112, scope: !130)
!143 = !DILocation(line: 113, column: 13, scope: !130)
!144 = !DILocation(line: 113, scope: !130)
!145 = !DILocation(line: 114, column: 18, scope: !130)
!146 = !DILocation(line: 116, column: 9, scope: !130)
!147 = distinct !DISubprogram(name: "Parser.parse_mul_div", linkageName: "Parser.parse_mul_div", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !148)
!148 = !{!149, !150, !151, !152}
!149 = !DILocalVariable(name: "left", scope: !147, file: !1, line: 120, type: !13)
!150 = !DILocalVariable(name: "op", scope: !147, file: !1, line: 122, type: !13)
!151 = !DILocalVariable(name: "op_pos", scope: !147, file: !1, line: 123, type: !13)
!152 = !DILocalVariable(name: "right", scope: !147, file: !1, line: 124, type: !13)
!153 = !DILocation(line: 120, column: 9, scope: !147)
!154 = !DILocation(line: 120, scope: !147)
!155 = !DILocation(line: 121, column: 9, scope: !147)
!156 = !DILocation(line: 122, column: 13, scope: !147)
!157 = !DILocation(line: 122, scope: !147)
!158 = !DILocation(line: 123, column: 13, scope: !147)
!159 = !DILocation(line: 123, scope: !147)
!160 = !DILocation(line: 124, column: 13, scope: !147)
!161 = !DILocation(line: 124, scope: !147)
!162 = !DILocation(line: 125, column: 18, scope: !147)
!163 = !DILocation(line: 127, column: 9, scope: !147)
!164 = distinct !DISubprogram(name: "Parser.parse_as_cast", linkageName: "Parser.parse_as_cast", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !165)
!165 = !{!166, !167, !168}
!166 = !DILocalVariable(name: "left", scope: !164, file: !1, line: 131, type: !13)
!167 = !DILocalVariable(name: "as_pos", scope: !164, file: !1, line: 133, type: !13)
!168 = !DILocalVariable(name: "target", scope: !164, file: !1, line: 134, type: !13)
!169 = !DILocation(line: 131, column: 9, scope: !164)
!170 = !DILocation(line: 131, scope: !164)
!171 = !DILocation(line: 132, column: 9, scope: !164)
!172 = !DILocation(line: 133, column: 13, scope: !164)
!173 = !DILocation(line: 133, scope: !164)
!174 = !DILocation(line: 134, column: 13, scope: !164)
!175 = !DILocation(line: 134, scope: !164)
!176 = !DILocation(line: 135, column: 18, scope: !164)
!177 = !DILocation(line: 137, column: 9, scope: !164)
!178 = distinct !DISubprogram(name: "Parser.parse_unary", linkageName: "Parser.parse_unary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !179)
!179 = !{!180, !181, !182, !183, !184, !185}
!180 = !DILocalVariable(name: "op_pos", scope: !178, file: !1, line: 142, type: !13)
!181 = !DILocalVariable(name: "op_pos", scope: !178, file: !1, line: 146, type: !13)
!182 = !DILocalVariable(name: "op_pos", scope: !178, file: !1, line: 150, type: !13)
!183 = !DILocalVariable(name: "op_pos", scope: !178, file: !1, line: 154, type: !13)
!184 = !DILocalVariable(name: "is_mut", scope: !178, file: !1, line: 155, type: !13)
!185 = !DILocalVariable(name: "op_pos", scope: !178, file: !1, line: 163, type: !13)
!186 = !DILocation(line: 142, column: 13, scope: !178)
!187 = !DILocation(line: 142, scope: !178)
!188 = !DILocation(line: 143, column: 13, scope: !178)
!189 = !DILocation(line: 146, column: 13, scope: !178)
!190 = !DILocation(line: 146, scope: !178)
!191 = !DILocation(line: 147, column: 13, scope: !178)
!192 = !DILocation(line: 150, column: 13, scope: !178)
!193 = !DILocation(line: 150, scope: !178)
!194 = !DILocation(line: 151, column: 13, scope: !178)
!195 = !DILocation(line: 154, column: 13, scope: !178)
!196 = !DILocation(line: 154, scope: !178)
!197 = !DILocation(line: 155, column: 13, scope: !178)
!198 = !DILocation(line: 155, scope: !178)
!199 = !DILocation(line: 160, column: 13, scope: !178)
!200 = !DILocation(line: 158, column: 24, scope: !178)
!201 = !DILocation(line: 163, column: 13, scope: !178)
!202 = !DILocation(line: 163, scope: !178)
!203 = !DILocation(line: 164, column: 13, scope: !178)
!204 = !DILocation(line: 166, column: 9, scope: !178)
!205 = distinct !DISubprogram(name: "Parser.parse_postfix", linkageName: "Parser.parse_postfix", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !206)
!206 = !{!207, !208, !209, !210, !211, !212, !213, !214, !215, !216, !217, !218, !219, !220, !221, !222, !223}
!207 = !DILocalVariable(name: "expr", scope: !205, file: !1, line: 170, type: !13)
!208 = !DILocalVariable(name: "steps", scope: !205, file: !1, line: 171, type: !13)
!209 = !DILocalVariable(name: "dot", scope: !205, file: !1, line: 178, type: !13)
!210 = !DILocalVariable(name: "hi", scope: !205, file: !1, line: 182, type: !13)
!211 = !DILocalVariable(name: "lo", scope: !205, file: !1, line: 184, type: !13)
!212 = !DILocalVariable(name: "field", scope: !205, file: !1, line: 188, type: !13)
!213 = !DILocalVariable(name: "lp", scope: !205, file: !1, line: 192, type: !13)
!214 = !DILocalVariable(name: "args", scope: !205, file: !1, line: 193, type: !13)
!215 = !DILocalVariable(name: "arg_steps", scope: !205, file: !1, line: 195, type: !13)
!216 = !DILocalVariable(name: "rp", scope: !205, file: !1, line: 212, type: !13)
!217 = !DILocalVariable(name: "call_targs", scope: !205, file: !1, line: 213, type: !13)
!218 = !DILocalVariable(name: "lb", scope: !205, file: !1, line: 217, type: !13)
!219 = !DILocalVariable(name: "index", scope: !205, file: !1, line: 218, type: !13)
!220 = !DILocalVariable(name: "rb", scope: !205, file: !1, line: 219, type: !13)
!221 = !DILocalVariable(name: "q_pos", scope: !205, file: !1, line: 222, type: !13)
!222 = !DILocalVariable(name: "blk", scope: !205, file: !1, line: 226, type: !13)
!223 = !DILocalVariable(name: "aw_pos", scope: !205, file: !1, line: 234, type: !13)
!224 = !DILocation(line: 170, column: 9, scope: !205)
!225 = !DILocation(line: 170, scope: !205)
!226 = !DILocation(line: 171, column: 9, scope: !205)
!227 = !DILocation(line: 171, scope: !205)
!228 = !DILocation(line: 172, column: 9, scope: !205)
!229 = !DILocation(line: 241, column: 9, scope: !205)
!230 = !DILocation(line: 175, column: 17, scope: !205)
!231 = !DILocation(line: 178, column: 17, scope: !205)
!232 = !DILocation(line: 178, scope: !205)
!233 = !DILocation(line: 189, column: 26, scope: !205)
!234 = !DILocation(line: 237, column: 17, scope: !205)
!235 = !DILocation(line: 239, column: 19, scope: !205)
!236 = !DILocation(line: 182, column: 21, scope: !205)
!237 = !DILocation(line: 182, scope: !205)
!238 = !DILocation(line: 184, column: 21, scope: !205)
!239 = !DILocation(line: 184, scope: !205)
!240 = !DILocation(line: 186, column: 26, scope: !205)
!241 = !DILocation(line: 188, column: 21, scope: !205)
!242 = !DILocation(line: 188, scope: !205)
!243 = !DILocation(line: 192, column: 17, scope: !205)
!244 = !DILocation(line: 192, scope: !205)
!245 = !DILocation(line: 193, column: 17, scope: !205)
!246 = !DILocation(line: 193, scope: !205)
!247 = !DILocation(line: 195, column: 17, scope: !205)
!248 = !DILocation(line: 195, scope: !205)
!249 = !DILocation(line: 196, column: 17, scope: !205)
!250 = !DILocation(line: 215, column: 22, scope: !205)
!251 = !DILocation(line: 212, column: 17, scope: !205)
!252 = !DILocation(line: 212, scope: !205)
!253 = !DILocation(line: 213, column: 17, scope: !205)
!254 = !DILocation(line: 213, scope: !205)
!255 = !DILocation(line: 214, column: 40, scope: !205)
!256 = !DILocation(line: 199, column: 25, scope: !205)
!257 = !DILocation(line: 205, column: 29, scope: !205)
!258 = !DILocation(line: 210, column: 31, scope: !205)
!259 = !DILocation(line: 217, column: 17, scope: !205)
!260 = !DILocation(line: 217, scope: !205)
!261 = !DILocation(line: 218, column: 17, scope: !205)
!262 = !DILocation(line: 218, scope: !205)
!263 = !DILocation(line: 219, column: 17, scope: !205)
!264 = !DILocation(line: 219, scope: !205)
!265 = !DILocation(line: 220, column: 22, scope: !205)
!266 = !DILocation(line: 222, column: 17, scope: !205)
!267 = !DILocation(line: 222, scope: !205)
!268 = !DILocation(line: 230, column: 26, scope: !205)
!269 = !DILocation(line: 224, column: 26, scope: !205)
!270 = !DILocation(line: 226, column: 21, scope: !205)
!271 = !DILocation(line: 226, scope: !205)
!272 = !DILocation(line: 227, column: 26, scope: !205)
!273 = !DILocation(line: 234, column: 17, scope: !205)
!274 = !DILocation(line: 234, scope: !205)
!275 = !DILocation(line: 235, column: 22, scope: !205)
!276 = distinct !DISubprogram(name: "Parser.parse_primary", linkageName: "Parser.parse_primary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !277)
!277 = !{!278, !279, !280, !281, !282, !283}
!278 = !DILocalVariable(name: "pos", scope: !276, file: !1, line: 245, type: !13)
!279 = !DILocalVariable(name: "lex", scope: !276, file: !1, line: 253, type: !13)
!280 = !DILocalVariable(name: "lex", scope: !276, file: !1, line: 260, type: !13)
!281 = !DILocalVariable(name: "name", scope: !276, file: !1, line: 283, type: !13)
!282 = !DILocalVariable(name: "inner", scope: !276, file: !1, line: 293, type: !13)
!283 = !DILocalVariable(name: "spread_pos", scope: !276, file: !1, line: 314, type: !13)
!284 = !DILocation(line: 245, column: 9, scope: !276)
!285 = !DILocation(line: 245, scope: !276)
!286 = !DILocation(line: 247, column: 13, scope: !276)
!287 = !DILocation(line: 250, column: 13, scope: !276)
!288 = !DILocation(line: 253, column: 13, scope: !276)
!289 = !DILocation(line: 253, scope: !276)
!290 = !DILocation(line: 254, column: 13, scope: !276)
!291 = !DILocation(line: 257, column: 13, scope: !276)
!292 = !DILocation(line: 260, column: 13, scope: !276)
!293 = !DILocation(line: 260, scope: !276)
!294 = !DILocation(line: 261, column: 13, scope: !276)
!295 = !DILocation(line: 264, column: 13, scope: !276)
!296 = !DILocation(line: 268, column: 13, scope: !276)
!297 = !DILocation(line: 272, column: 13, scope: !276)
!298 = !DILocation(line: 276, column: 13, scope: !276)
!299 = !DILocation(line: 280, column: 13, scope: !276)
!300 = !DILocation(line: 283, column: 13, scope: !276)
!301 = !DILocation(line: 283, scope: !276)
!302 = !DILocation(line: 288, column: 13, scope: !276)
!303 = !DILocation(line: 286, column: 17, scope: !276)
!304 = !DILocation(line: 293, column: 13, scope: !276)
!305 = !DILocation(line: 293, scope: !276)
!306 = !DILocation(line: 296, column: 13, scope: !276)
!307 = !DILocation(line: 299, column: 13, scope: !276)
!308 = !DILocation(line: 302, column: 13, scope: !276)
!309 = !DILocation(line: 305, column: 13, scope: !276)
!310 = !DILocation(line: 308, column: 13, scope: !276)
!311 = !DILocation(line: 311, column: 13, scope: !276)
!312 = !DILocation(line: 314, column: 13, scope: !276)
!313 = !DILocation(line: 314, scope: !276)
!314 = !DILocation(line: 315, column: 13, scope: !276)
!315 = !DILocation(line: 321, column: 9, scope: !276)
!316 = distinct !DISubprogram(name: "Parser.maybe_consume_expr_type_args", linkageName: "Parser.maybe_consume_expr_type_args", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !317)
!317 = !{!318, !319, !320, !321, !322, !323, !324, !325, !326, !327, !328}
!318 = !DILocalVariable(name: "toks_len", scope: !316, file: !1, line: 378, type: !13)
!319 = !DILocalVariable(name: "probe", scope: !316, file: !1, line: 379, type: !13)
!320 = !DILocalVariable(name: "depth", scope: !316, file: !1, line: 380, type: !13)
!321 = !DILocalVariable(name: "should_consume", scope: !316, file: !1, line: 381, type: !13)
!322 = !DILocalVariable(name: "steps", scope: !316, file: !1, line: 382, type: !13)
!323 = !DILocalVariable(name: "k", scope: !316, file: !1, line: 387, type: !13)
!324 = !DILocalVariable(name: "next", scope: !316, file: !1, line: 398, type: !13)
!325 = !DILocalVariable(name: "next", scope: !316, file: !1, line: 415, type: !13)
!326 = !DILocalVariable(name: "targs", scope: !316, file: !1, line: 434, type: !13)
!327 = !DILocalVariable(name: "arg_steps", scope: !316, file: !1, line: 435, type: !13)
!328 = !DILocalVariable(name: "before", scope: !316, file: !1, line: 447, type: !13)
!329 = !DILocation(line: 371, column: 9, scope: !330)
!330 = distinct !DISubprogram(name: "Parser.looks_like_struct_literal_body", linkageName: "Parser.looks_like_struct_literal_body", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !331)
!331 = !{!332, !333, !334, !335, !336}
!332 = !DILocalVariable(name: "toks_len", scope: !330, file: !1, line: 340, type: !13)
!333 = !DILocalVariable(name: "i", scope: !330, file: !1, line: 341, type: !13)
!334 = !DILocalVariable(name: "steps", scope: !330, file: !1, line: 342, type: !13)
!335 = !DILocalVariable(name: "k0", scope: !330, file: !1, line: 353, type: !13)
!336 = !DILocalVariable(name: "j", scope: !330, file: !1, line: 358, type: !13)
!337 = !DILocation(line: 376, column: 13, scope: !316)
!338 = !DILocation(line: 378, column: 9, scope: !316)
!339 = !DILocation(line: 378, scope: !316)
!340 = !DILocation(line: 379, column: 9, scope: !316)
!341 = !DILocation(line: 379, scope: !316)
!342 = !DILocation(line: 380, column: 9, scope: !316)
!343 = !DILocation(line: 380, scope: !316)
!344 = !DILocation(line: 381, column: 9, scope: !316)
!345 = !DILocation(line: 381, scope: !316)
!346 = !DILocation(line: 382, column: 9, scope: !316)
!347 = !DILocation(line: 382, scope: !316)
!348 = !DILocation(line: 383, column: 9, scope: !316)
!349 = !DILocation(line: 426, column: 19, scope: !316)
!350 = !DILocation(line: 385, column: 17, scope: !316)
!351 = !DILocation(line: 387, column: 13, scope: !316)
!352 = !DILocation(line: 387, scope: !316)
!353 = !DILocation(line: 389, column: 23, scope: !316)
!354 = !DILocation(line: 390, column: 23, scope: !316)
!355 = !DILocation(line: 424, column: 23, scope: !316)
!356 = !DILocation(line: 402, column: 21, scope: !316)
!357 = !DILocation(line: 393, column: 21, scope: !316)
!358 = !DILocation(line: 395, column: 23, scope: !316)
!359 = !DILocation(line: 396, column: 23, scope: !316)
!360 = !DILocation(line: 398, column: 21, scope: !316)
!361 = !DILocation(line: 398, scope: !316)
!362 = !DILocation(line: 400, column: 40, scope: !316)
!363 = !DILocation(line: 419, column: 21, scope: !316)
!364 = !DILocation(line: 406, column: 21, scope: !316)
!365 = !DILocation(line: 409, column: 27, scope: !316)
!366 = !DILocation(line: 411, column: 27, scope: !316)
!367 = !DILocation(line: 413, column: 23, scope: !316)
!368 = !DILocation(line: 415, column: 21, scope: !316)
!369 = !DILocation(line: 415, scope: !316)
!370 = !DILocation(line: 417, column: 40, scope: !316)
!371 = !DILocation(line: 422, column: 17, scope: !316)
!372 = !DILocation(line: 429, column: 13, scope: !316)
!373 = !DILocation(line: 434, column: 9, scope: !316)
!374 = !DILocation(line: 434, scope: !316)
!375 = !DILocation(line: 435, column: 9, scope: !316)
!376 = !DILocation(line: 435, scope: !316)
!377 = !DILocation(line: 436, column: 9, scope: !316)
!378 = !DILocation(line: 455, column: 23, scope: !316)
!379 = !DILocation(line: 458, column: 32, scope: !316)
!380 = !DILocation(line: 439, column: 17, scope: !316)
!381 = !DILocation(line: 444, column: 21, scope: !316)
!382 = !DILocation(line: 447, column: 13, scope: !316)
!383 = !DILocation(line: 447, scope: !316)
!384 = !DILocation(line: 336, column: 9, scope: !385)
!385 = distinct !DISubprogram(name: "Parser.is_type_like_name", linkageName: "Parser.is_type_like_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !386)
!386 = !{!387}
!387 = !DILocalVariable(name: "c0", scope: !385, file: !1, line: 328, type: !13)
!388 = !DILocation(line: 340, column: 9, scope: !330)
!389 = !DILocation(line: 340, scope: !330)
!390 = !DILocation(line: 341, column: 9, scope: !330)
!391 = !DILocation(line: 341, scope: !330)
!392 = !DILocation(line: 342, column: 9, scope: !330)
!393 = !DILocation(line: 342, scope: !330)
!394 = !DILocation(line: 343, column: 9, scope: !330)
!395 = !DILocation(line: 348, column: 19, scope: !330)
!396 = !DILocation(line: 345, column: 17, scope: !330)
!397 = !DILocation(line: 347, column: 15, scope: !330)
!398 = !DILocation(line: 351, column: 13, scope: !330)
!399 = !DILocation(line: 353, column: 9, scope: !330)
!400 = !DILocation(line: 353, scope: !330)
!401 = !DILocation(line: 355, column: 13, scope: !330)
!402 = !DILocation(line: 358, column: 13, scope: !330)
!403 = !DILocation(line: 358, scope: !330)
!404 = !DILocation(line: 359, column: 19, scope: !330)
!405 = !DILocation(line: 360, column: 13, scope: !330)
!406 = !DILocation(line: 368, column: 17, scope: !330)
!407 = !DILocation(line: 365, column: 23, scope: !330)
!408 = !DILocation(line: 362, column: 21, scope: !330)
!409 = !DILocation(line: 364, column: 19, scope: !330)
!410 = distinct !DISubprogram(name: "Parser.parse_struct_literal", linkageName: "Parser.parse_struct_literal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !411)
!411 = !{!412, !413, !414, !415, !416, !417, !418}
!412 = !DILocalVariable(name: "lb", scope: !410, file: !1, line: 469, type: !13)
!413 = !DILocalVariable(name: "fields", scope: !410, file: !1, line: 471, type: !13)
!414 = !DILocalVariable(name: "spread", scope: !410, file: !1, line: 472, type: !13)
!415 = !DILocalVariable(name: "steps", scope: !410, file: !1, line: 473, type: !13)
!416 = !DILocalVariable(name: "f_pos", scope: !410, file: !1, line: 487, type: !13)
!417 = !DILocalVariable(name: "f_name", scope: !410, file: !1, line: 488, type: !13)
!418 = !DILocalVariable(name: "rb", scope: !410, file: !1, line: 499, type: !13)
!419 = !DILocation(line: 465, column: 9, scope: !420)
!420 = distinct !DISubprogram(name: "Parser.token_kind_at", linkageName: "Parser.token_kind_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!421 = !DILocation(line: 469, column: 9, scope: !410)
!422 = !DILocation(line: 469, scope: !410)
!423 = !DILocation(line: 471, column: 9, scope: !410)
!424 = !DILocation(line: 471, scope: !410)
!425 = !DILocation(line: 472, column: 9, scope: !410)
!426 = !DILocation(line: 472, scope: !410)
!427 = !DILocation(line: 473, column: 9, scope: !410)
!428 = !DILocation(line: 473, scope: !410)
!429 = !DILocation(line: 474, column: 9, scope: !410)
!430 = !DILocation(line: 499, column: 9, scope: !410)
!431 = !DILocation(line: 499, scope: !410)
!432 = !DILocation(line: 500, column: 9, scope: !410)
!433 = !DILocation(line: 477, column: 17, scope: !410)
!434 = !DILocation(line: 481, column: 17, scope: !410)
!435 = !DILocation(line: 485, column: 24, scope: !410)
!436 = !DILocation(line: 487, column: 17, scope: !410)
!437 = !DILocation(line: 487, scope: !410)
!438 = !DILocation(line: 488, column: 17, scope: !410)
!439 = !DILocation(line: 488, scope: !410)
!440 = !DILocation(line: 497, column: 19, scope: !410)
!441 = distinct !DISubprogram(name: "Parser.parse_array_literal", linkageName: "Parser.parse_array_literal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !442)
!442 = !{!443, !444, !445, !446}
!443 = !DILocalVariable(name: "lb", scope: !441, file: !1, line: 504, type: !13)
!444 = !DILocalVariable(name: "elems", scope: !441, file: !1, line: 505, type: !13)
!445 = !DILocalVariable(name: "steps", scope: !441, file: !1, line: 507, type: !13)
!446 = !DILocalVariable(name: "rb", scope: !441, file: !1, line: 524, type: !13)
!447 = !DILocation(line: 504, column: 9, scope: !441)
!448 = !DILocation(line: 504, scope: !441)
!449 = !DILocation(line: 505, column: 9, scope: !441)
!450 = !DILocation(line: 505, scope: !441)
!451 = !DILocation(line: 507, column: 9, scope: !441)
!452 = !DILocation(line: 507, scope: !441)
!453 = !DILocation(line: 508, column: 9, scope: !441)
!454 = !DILocation(line: 524, column: 9, scope: !441)
!455 = !DILocation(line: 524, scope: !441)
!456 = !DILocation(line: 525, column: 9, scope: !441)
!457 = !DILocation(line: 511, column: 17, scope: !441)
!458 = !DILocation(line: 517, column: 21, scope: !441)
!459 = !DILocation(line: 522, column: 19, scope: !441)
!460 = distinct !DISubprogram(name: "Parser.parse_if_expr", linkageName: "Parser.parse_if_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !461)
!461 = !{!462, !463, !464, !465}
!462 = !DILocalVariable(name: "if_pos", scope: !460, file: !1, line: 529, type: !13)
!463 = !DILocalVariable(name: "cond", scope: !460, file: !1, line: 530, type: !13)
!464 = !DILocalVariable(name: "then_block", scope: !460, file: !1, line: 532, type: !13)
!465 = !DILocalVariable(name: "else_branch", scope: !460, file: !1, line: 533, type: !13)
!466 = !DILocation(line: 529, column: 9, scope: !460)
!467 = !DILocation(line: 529, scope: !460)
!468 = !DILocation(line: 530, column: 9, scope: !460)
!469 = !DILocation(line: 530, scope: !460)
!470 = !DILocation(line: 532, column: 9, scope: !460)
!471 = !DILocation(line: 532, scope: !460)
!472 = !DILocation(line: 533, column: 9, scope: !460)
!473 = !DILocation(line: 533, scope: !460)
!474 = !DILocation(line: 541, column: 29, scope: !460)
!475 = !DILocation(line: 544, column: 9, scope: !460)
!476 = !DILocation(line: 539, column: 29, scope: !460)
!477 = distinct !DISubprogram(name: "Parser.parse_match_expr", linkageName: "Parser.parse_match_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !478)
!478 = !{!479, !480, !481, !482, !483, !484, !485, !486, !487, !488}
!479 = !DILocalVariable(name: "match_pos", scope: !477, file: !1, line: 548, type: !13)
!480 = !DILocalVariable(name: "subject", scope: !477, file: !1, line: 549, type: !13)
!481 = !DILocalVariable(name: "arms", scope: !477, file: !1, line: 553, type: !13)
!482 = !DILocalVariable(name: "arm_steps", scope: !477, file: !1, line: 554, type: !13)
!483 = !DILocalVariable(name: "before", scope: !477, file: !1, line: 560, type: !13)
!484 = !DILocalVariable(name: "pattern", scope: !477, file: !1, line: 565, type: !13)
!485 = !DILocalVariable(name: "arrow_pos", scope: !477, file: !1, line: 566, type: !13)
!486 = !DILocalVariable(name: "body", scope: !477, file: !1, line: 575, type: !13)
!487 = !DILocalVariable(name: "consumed_newline", scope: !477, file: !1, line: 576, type: !13)
!488 = !DILocalVariable(name: "stmts", scope: !477, file: !1, line: 580, type: !13)
!489 = !DILocation(line: 548, column: 9, scope: !477)
!490 = !DILocation(line: 548, scope: !477)
!491 = !DILocation(line: 549, column: 9, scope: !477)
!492 = !DILocation(line: 549, scope: !477)
!493 = !DILocation(line: 553, column: 9, scope: !477)
!494 = !DILocation(line: 553, scope: !477)
!495 = !DILocation(line: 554, column: 9, scope: !477)
!496 = !DILocation(line: 554, scope: !477)
!497 = !DILocation(line: 555, column: 9, scope: !477)
!498 = !DILocation(line: 597, column: 23, scope: !477)
!499 = !DILocation(line: 600, column: 9, scope: !477)
!500 = !DILocation(line: 558, column: 17, scope: !477)
!501 = !DILocation(line: 560, column: 13, scope: !477)
!502 = !DILocation(line: 560, scope: !477)
!503 = !DILocation(line: 563, column: 17, scope: !477)
!504 = !DILocation(line: 565, column: 13, scope: !477)
!505 = !DILocation(line: 565, scope: !477)
!506 = !DILocation(line: 566, column: 13, scope: !477)
!507 = !DILocation(line: 566, scope: !477)
!508 = !DILocation(line: 568, column: 27, scope: !477)
!509 = !DILocation(line: 573, column: 27, scope: !477)
!510 = !DILocation(line: 575, column: 13, scope: !477)
!511 = !DILocation(line: 575, scope: !477)
!512 = !DILocation(line: 576, column: 13, scope: !477)
!513 = !DILocation(line: 576, scope: !477)
!514 = !DILocation(line: 570, column: 27, scope: !477)
!515 = !DILocation(line: 578, column: 22, scope: !477)
!516 = !DILocation(line: 585, column: 22, scope: !477)
!517 = !DILocation(line: 580, column: 17, scope: !477)
!518 = !DILocation(line: 580, scope: !477)
!519 = !DILocation(line: 582, column: 22, scope: !477)
!520 = !DILocation(line: 583, column: 34, scope: !477)
!521 = distinct !DISubprogram(name: "Parser.parse_unsafe_expr", linkageName: "Parser.parse_unsafe_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !522)
!522 = !{!523, !524, !525}
!523 = !DILocalVariable(name: "kw_pos", scope: !521, file: !1, line: 635, type: !13)
!524 = !DILocalVariable(name: "reason", scope: !521, file: !1, line: 637, type: !13)
!525 = !DILocalVariable(name: "body", scope: !521, file: !1, line: 653, type: !13)
!526 = !DILocation(line: 631, column: 9, scope: !527)
!527 = distinct !DISubprogram(name: "Parser.parse_closure", linkageName: "Parser.parse_closure", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !528)
!528 = !{!529, !530, !531, !532, !533, !534}
!529 = !DILocalVariable(name: "pipe_pos", scope: !527, file: !1, line: 604, type: !13)
!530 = !DILocalVariable(name: "params", scope: !527, file: !1, line: 605, type: !13)
!531 = !DILocalVariable(name: "steps", scope: !527, file: !1, line: 606, type: !13)
!532 = !DILocalVariable(name: "p_pos", scope: !527, file: !1, line: 619, type: !13)
!533 = !DILocalVariable(name: "p_name", scope: !527, file: !1, line: 620, type: !13)
!534 = !DILocalVariable(name: "p_type", scope: !527, file: !1, line: 621, type: !13)
!535 = !DILocation(line: 635, column: 9, scope: !521)
!536 = !DILocation(line: 635, scope: !521)
!537 = !DILocation(line: 637, column: 9, scope: !521)
!538 = !DILocation(line: 637, scope: !521)
!539 = !DILocation(line: 639, column: 20, scope: !521)
!540 = !DILocation(line: 647, column: 13, scope: !521)
!541 = !DILocation(line: 653, column: 9, scope: !521)
!542 = !DILocation(line: 653, scope: !521)
!543 = !DILocation(line: 654, column: 9, scope: !521)
!544 = !DILocation(line: 604, column: 9, scope: !527)
!545 = !DILocation(line: 604, scope: !527)
!546 = !DILocation(line: 605, column: 9, scope: !527)
!547 = !DILocation(line: 605, scope: !527)
!548 = !DILocation(line: 606, column: 9, scope: !527)
!549 = !DILocation(line: 606, scope: !527)
!550 = !DILocation(line: 607, column: 9, scope: !527)
!551 = !DILocation(line: 628, column: 19, scope: !527)
!552 = !DILocation(line: 610, column: 17, scope: !527)
!553 = !DILocation(line: 616, column: 21, scope: !527)
!554 = !DILocation(line: 619, column: 13, scope: !527)
!555 = !DILocation(line: 619, scope: !527)
!556 = !DILocation(line: 620, column: 13, scope: !527)
!557 = !DILocation(line: 620, scope: !527)
!558 = !DILocation(line: 621, column: 13, scope: !527)
!559 = !DILocation(line: 621, scope: !527)
!560 = !DILocation(line: 624, column: 24, scope: !527)
!561 = !DILocation(line: 326, column: 13, scope: !385)
!562 = !DILocation(line: 328, column: 9, scope: !385)
!563 = !DILocation(line: 328, scope: !385)
!564 = !DILocation(line: 330, column: 13, scope: !385)
!565 = !DILocation(line: 334, column: 13, scope: !385)
!566 = !DILocation(line: 463, column: 13, scope: !420)
