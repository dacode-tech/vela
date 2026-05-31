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

define i64 @Parser.parse_type(i64 %0) !dbg !2 {
entry:
  %self = alloca i64, align 8
  store i64 %0, ptr %self, align 8
  %self1 = load i64, ptr %self, align 8, !tbaa !5
  %call = call i64 @Parser.check(i64 %self1, i64 75)
  %cond = trunc i64 %call to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !9, !tbaa !5
  %call3 = call i64 @Parser.parse_raw_ptr_type(i64 %self2), !dbg !9
  ret i64 %call3, !dbg !9

else:                                             ; preds = %entry
  br label %merge, !dbg !9

merge:                                            ; preds = %else
  %self4 = load i64, ptr %self, align 8, !dbg !9, !tbaa !5
  %call5 = call i64 @Parser.check(i64 %self4, i64 78), !dbg !9
  %cond6 = trunc i64 %call5 to i1, !dbg !9
  br i1 %cond6, label %then7, label %else8, !dbg !9

then7:                                            ; preds = %merge
  %self10 = load i64, ptr %self, align 8, !dbg !10, !tbaa !5
  %call11 = call i64 @Parser.parse_ref_type(i64 %self10), !dbg !10
  ret i64 %call11, !dbg !10

else8:                                            ; preds = %merge
  br label %merge9, !dbg !10

merge9:                                           ; preds = %else8
  %self12 = load i64, ptr %self, align 8, !dbg !10, !tbaa !5
  %call13 = call i64 @Parser.check(i64 %self12, i64 57), !dbg !10
  %cond14 = trunc i64 %call13 to i1, !dbg !10
  br i1 %cond14, label %then15, label %else16, !dbg !10

then15:                                           ; preds = %merge9
  %self18 = load i64, ptr %self, align 8, !dbg !11, !tbaa !5
  %call19 = call i64 @Parser.parse_array_or_slice_type(i64 %self18), !dbg !11
  ret i64 %call19, !dbg !11

else16:                                           ; preds = %merge9
  br label %merge17, !dbg !11

merge17:                                          ; preds = %else16
  %self20 = load i64, ptr %self, align 8, !dbg !11, !tbaa !5
  %call21 = call i64 @Parser.check(i64 %self20, i64 10), !dbg !11
  %cond22 = trunc i64 %call21 to i1, !dbg !11
  br i1 %cond22, label %then23, label %else24, !dbg !11

then23:                                           ; preds = %merge17
  %self26 = load i64, ptr %self, align 8, !dbg !12, !tbaa !5
  %call27 = call i64 @Parser.parse_func_type(i64 %self26), !dbg !12
  ret i64 %call27, !dbg !12

else24:                                           ; preds = %merge17
  br label %merge25, !dbg !12

merge25:                                          ; preds = %else24
  %self28 = load i64, ptr %self, align 8, !dbg !13, !tbaa !5
  %call29 = call i64 @Parser.parse_named_type(i64 %self28), !dbg !13
  ret i64 %call29, !dbg !13
}

declare i64 @Parser.check(i64, i64)

define i64 @Parser.parse_raw_ptr_type(i64 %0) !dbg !14 {
entry:
  %self = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %self, align 8, !dbg !13
  %self1 = load i64, ptr %self, align 8, !dbg !20, !tbaa !5
  %call = call i64 @Parser.advance_pos(i64 %self1), !dbg !20
  %star_pos = alloca i64, align 8, !dbg !20
  store i64 %call, ptr %star_pos, align 8, !dbg !20
    #dbg_declare(ptr %star_pos, !16, !DIExpression(), !21)
  %mutable = alloca i64, align 8, !dbg !22
  store i64 0, ptr %mutable, align 8, !dbg !22, !tbaa !5
    #dbg_declare(ptr %mutable, !18, !DIExpression(), !23)
  %self2 = load i64, ptr %self, align 8, !dbg !22, !tbaa !5
  %call3 = call i64 @Parser.check(i64 %self2, i64 36), !dbg !22
  %cond = trunc i64 %call3 to i1, !dbg !22
  br i1 %cond, label %then, label %else, !dbg !22

then:                                             ; preds = %entry
  store i64 1, ptr %mutable, align 8, !dbg !24, !tbaa !5
  %self4 = load i64, ptr %self, align 8, !dbg !24, !tbaa !5
  %call5 = call i64 @Parser.advance(i64 %self4), !dbg !24
  br label %merge, !dbg !24

else:                                             ; preds = %entry
  %self6 = load i64, ptr %self, align 8, !dbg !24, !tbaa !5
  %call7 = call i64 @Parser.check(i64 %self6, i64 11), !dbg !24
  %cond8 = trunc i64 %call7 to i1, !dbg !24
  br i1 %cond8, label %then9, label %else10, !dbg !24

merge:                                            ; preds = %merge11, %then
  %ifval18 = phi i64 [ %call5, %then ], [ %ifval, %merge11 ], !dbg !24
  %self19 = load i64, ptr %self, align 8, !dbg !25, !tbaa !5
  %call20 = call i64 @Parser.parse_type(i64 %self19), !dbg !25
  %elem = alloca i64, align 8, !dbg !25
  store i64 %call20, ptr %elem, align 8, !dbg !25
    #dbg_declare(ptr %elem, !19, !DIExpression(), !26)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !27
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !27
  store i64 %call, ptr %field, align 8, !dbg !27
  %mutable21 = load i64, ptr %mutable, align 8, !dbg !27, !tbaa !5
  %field22 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !27
  store i64 %mutable21, ptr %field22, align 8, !dbg !27
  %field23 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !27
  store i64 %call20, ptr %field23, align 8, !dbg !27
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !27
  %shl = shl i64 %struct.i64, 8, !dbg !27
  %enum = or i64 %shl, 3, !dbg !27
  ret i64 %enum, !dbg !27

then9:                                            ; preds = %else
  %self12 = load i64, ptr %self, align 8, !dbg !24, !tbaa !5
  %call13 = call i64 @Parser.advance(i64 %self12), !dbg !24
  br label %merge11, !dbg !24

else10:                                           ; preds = %else
  %self14 = load i64, ptr %self, align 8, !dbg !24, !tbaa !5
  %self15 = load i64, ptr %self, align 8, !dbg !24, !tbaa !5
  %call16 = call i64 @Parser.cur_pos(i64 %self15), !dbg !24
  %call17 = call i64 @Parser.error(i64 %self14, i64 %call16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [56 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !24
  br label %merge11, !dbg !24

merge11:                                          ; preds = %else10, %then9
  %ifval = phi i64 [ %call13, %then9 ], [ %call17, %else10 ], !dbg !24
  br label %merge, !dbg !24
}

define i64 @Parser.parse_ref_type(i64 %0) !dbg !28 {
entry:
  %self = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %self, align 8, !dbg !27
  %self1 = load i64, ptr %self, align 8, !dbg !35, !tbaa !5
  %call = call i64 @Parser.advance_pos(i64 %self1), !dbg !35
  %ref_pos = alloca i64, align 8, !dbg !35
  store i64 %call, ptr %ref_pos, align 8, !dbg !35
    #dbg_declare(ptr %ref_pos, !30, !DIExpression(), !36)
  %mutable = alloca i64, align 8, !dbg !37
  store i64 0, ptr %mutable, align 8, !dbg !37, !tbaa !5
    #dbg_declare(ptr %mutable, !31, !DIExpression(), !38)
  %self2 = load i64, ptr %self, align 8, !dbg !37, !tbaa !5
  %call3 = call i64 @Parser.check(i64 %self2, i64 36), !dbg !37
  %cond = trunc i64 %call3 to i1, !dbg !37
  br i1 %cond, label %then, label %else, !dbg !37

then:                                             ; preds = %entry
  store i64 1, ptr %mutable, align 8, !dbg !39, !tbaa !5
  %self4 = load i64, ptr %self, align 8, !dbg !39, !tbaa !5
  %call5 = call i64 @Parser.advance(i64 %self4), !dbg !39
  br label %merge, !dbg !39

else:                                             ; preds = %entry
  br label %merge, !dbg !39

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call5, %then ], [ 0, %else ], !dbg !39
  %self6 = load i64, ptr %self, align 8, !dbg !39, !tbaa !5
  %call7 = call i64 @Parser.check(i64 %self6, i64 57), !dbg !39
  %cond8 = trunc i64 %call7 to i1, !dbg !39
  br i1 %cond8, label %then9, label %else10, !dbg !39

then9:                                            ; preds = %merge
  %self12 = load i64, ptr %self, align 8, !dbg !40, !tbaa !5
  %call13 = call i64 @Parser.advance_pos(i64 %self12), !dbg !40
  %bracket_pos = alloca i64, align 8, !dbg !40
  store i64 %call13, ptr %bracket_pos, align 8, !dbg !40
    #dbg_declare(ptr %bracket_pos, !32, !DIExpression(), !41)
  %self14 = load i64, ptr %self, align 8, !dbg !42, !tbaa !5
  %call15 = call i64 @Parser.parse_type(i64 %self14), !dbg !42
  %elem = alloca i64, align 8, !dbg !42
  store i64 %call15, ptr %elem, align 8, !dbg !42
    #dbg_declare(ptr %elem, !33, !DIExpression(), !43)
  %self16 = load i64, ptr %self, align 8, !dbg !42, !tbaa !5
  %call17 = call i64 @Parser.expect(i64 %self16, i64 58), !dbg !42
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !44
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !44
  store i64 %call13, ptr %field, align 8, !dbg !44
  %mutable18 = load i64, ptr %mutable, align 8, !dbg !44, !tbaa !5
  %field19 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !44
  store i64 %mutable18, ptr %field19, align 8, !dbg !44
  %field20 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !44
  store i64 %call15, ptr %field20, align 8, !dbg !44
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !44
  %shl = shl i64 %struct.i64, 8, !dbg !44
  %enum = or i64 %shl, 4, !dbg !44
  ret i64 %enum, !dbg !44

else10:                                           ; preds = %merge
  br label %merge11, !dbg !44

merge11:                                          ; preds = %else10
  %self21 = load i64, ptr %self, align 8, !dbg !45, !tbaa !5
  %call22 = call i64 @Parser.parse_type(i64 %self21), !dbg !45
  %elem23 = alloca i64, align 8, !dbg !45
  store i64 %call22, ptr %elem23, align 8, !dbg !45
    #dbg_declare(ptr %elem23, !34, !DIExpression(), !46)
  %struct24 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !47
  %field25 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct24, i32 0, i32 0, !dbg !47
  store i64 %call, ptr %field25, align 8, !dbg !47
  %mutable26 = load i64, ptr %mutable, align 8, !dbg !47, !tbaa !5
  %field27 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct24, i32 0, i32 1, !dbg !47
  store i64 %mutable26, ptr %field27, align 8, !dbg !47
  %field28 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct24, i32 0, i32 2, !dbg !47
  store i64 %call22, ptr %field28, align 8, !dbg !47
  %struct.i6429 = ptrtoint ptr %struct24 to i64, !dbg !47
  %shl30 = shl i64 %struct.i6429, 8, !dbg !47
  %enum31 = or i64 %shl30, 2, !dbg !47
  ret i64 %enum31, !dbg !47
}

define i64 @Parser.parse_array_or_slice_type(i64 %0) !dbg !48 {
entry:
  %self = alloca i64, align 8, !dbg !47
  store i64 %0, ptr %self, align 8, !dbg !47
  %self1 = load i64, ptr %self, align 8, !dbg !53, !tbaa !5
  %call = call i64 @Parser.advance_pos(i64 %self1), !dbg !53
  %bracket_pos = alloca i64, align 8, !dbg !53
  store i64 %call, ptr %bracket_pos, align 8, !dbg !53
    #dbg_declare(ptr %bracket_pos, !50, !DIExpression(), !54)
  %self2 = load i64, ptr %self, align 8, !dbg !55, !tbaa !5
  %call3 = call i64 @Parser.parse_expr(i64 %self2), !dbg !55
  %size = alloca i64, align 8, !dbg !55
  store i64 %call3, ptr %size, align 8, !dbg !55
    #dbg_declare(ptr %size, !51, !DIExpression(), !56)
  %self4 = load i64, ptr %self, align 8, !dbg !55, !tbaa !5
  %call5 = call i64 @Parser.expect(i64 %self4, i64 58), !dbg !55
  %self6 = load i64, ptr %self, align 8, !dbg !57, !tbaa !5
  %call7 = call i64 @Parser.parse_type(i64 %self6), !dbg !57
  %elem = alloca i64, align 8, !dbg !57
  store i64 %call7, ptr %elem, align 8, !dbg !57
    #dbg_declare(ptr %elem, !52, !DIExpression(), !58)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !59
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !59
  store i64 %call, ptr %field, align 8, !dbg !59
  %field8 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !59
  store i64 %call3, ptr %field8, align 8, !dbg !59
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !59
  store i64 %call7, ptr %field9, align 8, !dbg !59
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !59
  %shl = shl i64 %struct.i64, 8, !dbg !59
  %enum = or i64 %shl, 5, !dbg !59
  ret i64 %enum, !dbg !59
}

define i64 @Parser.parse_func_type(i64 %0) !dbg !60 {
entry:
  %self = alloca i64, align 8, !dbg !59
  store i64 %0, ptr %self, align 8, !dbg !59
  %self1 = load i64, ptr %self, align 8, !dbg !67, !tbaa !5
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 10), !dbg !67
  %fn_pos = alloca i64, align 8, !dbg !67
  store i64 %call, ptr %fn_pos, align 8, !dbg !67
    #dbg_declare(ptr %fn_pos, !62, !DIExpression(), !68)
  %self2 = load i64, ptr %self, align 8, !dbg !67, !tbaa !5
  %call3 = call i64 @Parser.expect(i64 %self2, i64 53), !dbg !67
  %params = alloca i64, align 8, !dbg !69
  %call4 = call i64 @List.new(), !dbg !69
  store i64 %call4, ptr %params, align 8, !dbg !69, !tbaa !5
    #dbg_declare(ptr %params, !63, !DIExpression(), !70)
  %param_steps = alloca i64, align 8, !dbg !71
  store i64 0, ptr %param_steps, align 8, !dbg !71, !tbaa !5
    #dbg_declare(ptr %param_steps, !64, !DIExpression(), !72)
  br label %while.cond, !dbg !73

while.cond:                                       ; preds = %merge46, %entry
  %self5 = load i64, ptr %self, align 8, !dbg !73, !tbaa !5
  %call6 = call i64 @Parser.check(i64 %self5, i64 54), !dbg !73
  %not.cmp = icmp eq i64 %call6, 0, !dbg !73
  %not = zext i1 %not.cmp to i64, !dbg !73
  %and.l = trunc i64 %not to i1, !dbg !73
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !73

while.body:                                       ; preds = %and.merge
  %param_steps11 = load i64, ptr %param_steps, align 8, !dbg !73, !tbaa !5
  %ge = icmp sge i64 %param_steps11, 512, !dbg !73
  %ge.i64 = zext i1 %ge to i64, !dbg !73
  %cond12 = trunc i64 %ge.i64 to i1, !dbg !73
  br i1 %cond12, label %then, label %else, !dbg !73

while.end:                                        ; preds = %then28, %then, %and.merge
  %self72 = load i64, ptr %self, align 8, !dbg !74, !tbaa !5
  %call73 = call i64 @Parser.expect(i64 %self72, i64 54), !dbg !74
  %ret = alloca i64, align 8, !dbg !75
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !75
  %field74 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !75
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field74, align 8, !dbg !75
  %field75 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !75
  store i64 %call, ptr %field75, align 8, !dbg !75
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !75
  %shl = shl i64 %struct.i64, 8, !dbg !75
  %enum = or i64 %shl, 0, !dbg !75
  store i64 %enum, ptr %ret, align 8, !dbg !75, !tbaa !5
    #dbg_declare(ptr %ret, !66, !DIExpression(), !76)
  %self76 = load i64, ptr %self, align 8, !dbg !75, !tbaa !5
  %call77 = call i64 @Parser.check(i64 %self76, i64 2), !dbg !75
  %not.cmp78 = icmp eq i64 %call77, 0, !dbg !75
  %not79 = zext i1 %not.cmp78 to i64, !dbg !75
  %and.l80 = trunc i64 %not79 to i1, !dbg !75
  br i1 %and.l80, label %and.rhs81, label %and.merge82, !dbg !75

and.rhs:                                          ; preds = %while.cond
  %self7 = load i64, ptr %self, align 8, !dbg !73, !tbaa !5
  %call8 = call i64 @Parser.at_end(i64 %self7), !dbg !73
  %not.cmp9 = icmp eq i64 %call8, 0, !dbg !73
  %not10 = zext i1 %not.cmp9 to i64, !dbg !73
  %and.r = trunc i64 %not10 to i1, !dbg !73
  br label %and.merge, !dbg !73

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not10, %and.rhs ], !dbg !73
  %cond = trunc i64 %and to i1, !dbg !73
  br i1 %cond, label %while.body, label %while.end, !dbg !73

then:                                             ; preds = %while.body
  %self13 = load i64, ptr %self, align 8, !dbg !73, !tbaa !5
  %self14 = load i64, ptr %self, align 8, !dbg !73, !tbaa !5
  %call15 = call i64 @Parser.cur_pos(i64 %self14), !dbg !73
  %call16 = call i64 @Parser.error(i64 %self13, i64 %call15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !73
  br label %while.end, !dbg !77

else:                                             ; preds = %while.body
  br label %merge, !dbg !77

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !77
  %params17 = load i64, ptr %params, align 8, !dbg !77, !tbaa !5
  %call18 = call i64 @List.len(i64 %params17), !dbg !77
  %gt = icmp sgt i64 %call18, 0, !dbg !77
  %gt.i64 = zext i1 %gt to i64, !dbg !77
  %cond19 = trunc i64 %gt.i64 to i1, !dbg !77
  br i1 %cond19, label %then20, label %else21, !dbg !77

post.break:                                       ; No predecessors!
  br label %merge, !dbg !77

then20:                                           ; preds = %merge
  %self23 = load i64, ptr %self, align 8, !dbg !77, !tbaa !5
  %call24 = call i64 @Parser.expect(i64 %self23, i64 59), !dbg !77
  %self25 = load i64, ptr %self, align 8, !dbg !77, !tbaa !5
  %call26 = call i64 @Parser.check(i64 %self25, i64 54), !dbg !77
  %cond27 = trunc i64 %call26 to i1, !dbg !77
  br i1 %cond27, label %then28, label %else29, !dbg !77

else21:                                           ; preds = %merge
  br label %merge22, !dbg !78

merge22:                                          ; preds = %else21, %merge30
  %ifval33 = phi i64 [ %ifval32, %merge30 ], [ 0, %else21 ], !dbg !78
  %self34 = load i64, ptr %self, align 8, !dbg !79, !tbaa !5
  %s.ptr = inttoptr i64 %self34 to ptr, !dbg !79
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !79
  %pos = load i64, ptr %field, align 8, !dbg !79
  %before = alloca i64, align 8, !dbg !79
  store i64 %pos, ptr %before, align 8, !dbg !79
    #dbg_declare(ptr %before, !65, !DIExpression(), !80)
  %params35 = load i64, ptr %params, align 8, !dbg !79, !tbaa !5
  %self36 = load i64, ptr %self, align 8, !dbg !79, !tbaa !5
  %call37 = call i64 @Parser.parse_type(i64 %self36), !dbg !79
  %call38 = call i64 @List.push(i64 %params35, i64 %call37), !dbg !79
  %self39 = load i64, ptr %self, align 8, !dbg !79, !tbaa !5
  %s.ptr40 = inttoptr i64 %self39 to ptr, !dbg !79
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 1, !dbg !79
  %pos42 = load i64, ptr %field41, align 8, !dbg !79
  %eq = icmp eq i64 %pos42, %pos, !dbg !79
  %eq.i64 = zext i1 %eq to i64, !dbg !79
  %cond43 = trunc i64 %eq.i64 to i1, !dbg !79
  br i1 %cond43, label %then44, label %else45, !dbg !79

then28:                                           ; preds = %then20
  br label %while.end, !dbg !78

else29:                                           ; preds = %then20
  br label %merge30, !dbg !78

merge30:                                          ; preds = %else29, %post.break31
  %ifval32 = phi i64 [ 0, %post.break31 ], [ 0, %else29 ], !dbg !78
  br label %merge22, !dbg !78

post.break31:                                     ; No predecessors!
  br label %merge30, !dbg !78

then44:                                           ; preds = %merge22
  %self47 = load i64, ptr %self, align 8, !dbg !79, !tbaa !5
  %self48 = load i64, ptr %self, align 8, !dbg !79, !tbaa !5
  %call49 = call i64 @Parser.cur_pos(i64 %self48), !dbg !79
  %call50 = call i64 @Parser.error(i64 %self47, i64 %call49, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !79
  %self51 = load i64, ptr %self, align 8, !dbg !79, !tbaa !5
  %call52 = call i64 @Parser.at_end(i64 %self51), !dbg !79
  %not.cmp53 = icmp eq i64 %call52, 0, !dbg !79
  %not54 = zext i1 %not.cmp53 to i64, !dbg !79
  %and.l55 = trunc i64 %not54 to i1, !dbg !79
  br i1 %and.l55, label %and.rhs56, label %and.merge57, !dbg !79

else45:                                           ; preds = %merge22
  br label %merge46, !dbg !79

merge46:                                          ; preds = %else45, %merge67
  %ifval71 = phi i64 [ %ifval70, %merge67 ], [ 0, %else45 ], !dbg !79
  %cur = load i64, ptr %param_steps, align 8, !dbg !74
  %addaug = add i64 %cur, 1, !dbg !74
  store i64 %addaug, ptr %param_steps, align 8, !dbg !74, !tbaa !5
  br label %while.cond, !dbg !74

and.rhs56:                                        ; preds = %then44
  %self58 = load i64, ptr %self, align 8, !dbg !79, !tbaa !5
  %call59 = call i64 @Parser.check(i64 %self58, i64 54), !dbg !79
  %not.cmp60 = icmp eq i64 %call59, 0, !dbg !79
  %not61 = zext i1 %not.cmp60 to i64, !dbg !79
  %and.r62 = trunc i64 %not61 to i1, !dbg !79
  br label %and.merge57, !dbg !79

and.merge57:                                      ; preds = %and.rhs56, %then44
  %and63 = phi i64 [ 0, %then44 ], [ %not61, %and.rhs56 ], !dbg !79
  %cond64 = trunc i64 %and63 to i1, !dbg !79
  br i1 %cond64, label %then65, label %else66, !dbg !79

then65:                                           ; preds = %and.merge57
  %self68 = load i64, ptr %self, align 8, !dbg !79, !tbaa !5
  %call69 = call i64 @Parser.advance(i64 %self68), !dbg !79
  br label %merge67, !dbg !79

else66:                                           ; preds = %and.merge57
  br label %merge67, !dbg !79

merge67:                                          ; preds = %else66, %then65
  %ifval70 = phi i64 [ %call69, %then65 ], [ 0, %else66 ], !dbg !79
  br label %merge46, !dbg !79

and.rhs81:                                        ; preds = %while.end
  %self83 = load i64, ptr %self, align 8, !dbg !75, !tbaa !5
  %call84 = call i64 @Parser.check(i64 %self83, i64 1), !dbg !75
  %not.cmp85 = icmp eq i64 %call84, 0, !dbg !75
  %not86 = zext i1 %not.cmp85 to i64, !dbg !75
  %and.r87 = trunc i64 %not86 to i1, !dbg !75
  br label %and.merge82, !dbg !75

and.merge82:                                      ; preds = %and.rhs81, %while.end
  %and88 = phi i64 [ 0, %while.end ], [ %not86, %and.rhs81 ], !dbg !75
  %and.l89 = trunc i64 %and88 to i1, !dbg !75
  br i1 %and.l89, label %and.rhs90, label %and.merge91, !dbg !75

and.rhs90:                                        ; preds = %and.merge82
  %self92 = load i64, ptr %self, align 8, !dbg !75, !tbaa !5
  %call93 = call i64 @Parser.check(i64 %self92, i64 59), !dbg !75
  %not.cmp94 = icmp eq i64 %call93, 0, !dbg !75
  %not95 = zext i1 %not.cmp94 to i64, !dbg !75
  %and.r96 = trunc i64 %not95 to i1, !dbg !75
  br label %and.merge91, !dbg !75

and.merge91:                                      ; preds = %and.rhs90, %and.merge82
  %and97 = phi i64 [ 0, %and.merge82 ], [ %not95, %and.rhs90 ], !dbg !75
  %and.l98 = trunc i64 %and97 to i1, !dbg !75
  br i1 %and.l98, label %and.rhs99, label %and.merge100, !dbg !75

and.rhs99:                                        ; preds = %and.merge91
  %self101 = load i64, ptr %self, align 8, !dbg !75, !tbaa !5
  %call102 = call i64 @Parser.check(i64 %self101, i64 54), !dbg !75
  %not.cmp103 = icmp eq i64 %call102, 0, !dbg !75
  %not104 = zext i1 %not.cmp103 to i64, !dbg !75
  %and.r105 = trunc i64 %not104 to i1, !dbg !75
  br label %and.merge100, !dbg !75

and.merge100:                                     ; preds = %and.rhs99, %and.merge91
  %and106 = phi i64 [ 0, %and.merge91 ], [ %not104, %and.rhs99 ], !dbg !75
  %and.l107 = trunc i64 %and106 to i1, !dbg !75
  br i1 %and.l107, label %and.rhs108, label %and.merge109, !dbg !75

and.rhs108:                                       ; preds = %and.merge100
  %self110 = load i64, ptr %self, align 8, !dbg !75, !tbaa !5
  %call111 = call i64 @Parser.check(i64 %self110, i64 70), !dbg !75
  %not.cmp112 = icmp eq i64 %call111, 0, !dbg !75
  %not113 = zext i1 %not.cmp112 to i64, !dbg !75
  %and.r114 = trunc i64 %not113 to i1, !dbg !75
  br label %and.merge109, !dbg !75

and.merge109:                                     ; preds = %and.rhs108, %and.merge100
  %and115 = phi i64 [ 0, %and.merge100 ], [ %not113, %and.rhs108 ], !dbg !75
  %and.l116 = trunc i64 %and115 to i1, !dbg !75
  br i1 %and.l116, label %and.rhs117, label %and.merge118, !dbg !75

and.rhs117:                                       ; preds = %and.merge109
  %self119 = load i64, ptr %self, align 8, !dbg !75, !tbaa !5
  %call120 = call i64 @Parser.check(i64 %self119, i64 58), !dbg !75
  %not.cmp121 = icmp eq i64 %call120, 0, !dbg !75
  %not122 = zext i1 %not.cmp121 to i64, !dbg !75
  %and.r123 = trunc i64 %not122 to i1, !dbg !75
  br label %and.merge118, !dbg !75

and.merge118:                                     ; preds = %and.rhs117, %and.merge109
  %and124 = phi i64 [ 0, %and.merge109 ], [ %not122, %and.rhs117 ], !dbg !75
  %and.l125 = trunc i64 %and124 to i1, !dbg !75
  br i1 %and.l125, label %and.rhs126, label %and.merge127, !dbg !75

and.rhs126:                                       ; preds = %and.merge118
  %self128 = load i64, ptr %self, align 8, !dbg !75, !tbaa !5
  %call129 = call i64 @Parser.check(i64 %self128, i64 56), !dbg !75
  %not.cmp130 = icmp eq i64 %call129, 0, !dbg !75
  %not131 = zext i1 %not.cmp130 to i64, !dbg !75
  %and.r132 = trunc i64 %not131 to i1, !dbg !75
  br label %and.merge127, !dbg !75

and.merge127:                                     ; preds = %and.rhs126, %and.merge118
  %and133 = phi i64 [ 0, %and.merge118 ], [ %not131, %and.rhs126 ], !dbg !75
  %cond134 = trunc i64 %and133 to i1, !dbg !75
  br i1 %cond134, label %then135, label %else136, !dbg !75

then135:                                          ; preds = %and.merge127
  %self138 = load i64, ptr %self, align 8, !dbg !81, !tbaa !5
  %call139 = call i64 @Parser.parse_type(i64 %self138), !dbg !81
  store i64 %call139, ptr %ret, align 8, !dbg !81, !tbaa !5
  br label %merge137, !dbg !81

else136:                                          ; preds = %and.merge127
  br label %merge137, !dbg !81

merge137:                                         ; preds = %else136, %then135
  %ifval140 = phi i64 [ %call139, %then135 ], [ 0, %else136 ], !dbg !81
  %struct141 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !82
  %field142 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct141, i32 0, i32 0, !dbg !82
  store i64 %call, ptr %field142, align 8, !dbg !82
  %params143 = load i64, ptr %params, align 8, !dbg !82, !tbaa !5
  %field144 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct141, i32 0, i32 1, !dbg !82
  store i64 %params143, ptr %field144, align 8, !dbg !82
  %ret145 = load i64, ptr %ret, align 8, !dbg !82, !tbaa !5
  %field146 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct141, i32 0, i32 2, !dbg !82
  store i64 %ret145, ptr %field146, align 8, !dbg !82
  %struct.i64147 = ptrtoint ptr %struct141 to i64, !dbg !82
  %shl148 = shl i64 %struct.i64147, 8, !dbg !82
  %enum149 = or i64 %shl148, 6, !dbg !82
  ret i64 %enum149, !dbg !82
}

define i64 @Parser.parse_named_type(i64 %0) !dbg !83 {
entry:
  %self = alloca i64, align 8, !dbg !82
  store i64 %0, ptr %self, align 8, !dbg !82
  %self1 = load i64, ptr %self, align 8, !dbg !91, !tbaa !5
  %call = call i64 @Parser.cur_pos(i64 %self1), !dbg !91
  %name_pos = alloca i64, align 8, !dbg !91
  store i64 %call, ptr %name_pos, align 8, !dbg !91
    #dbg_declare(ptr %name_pos, !85, !DIExpression(), !92)
  %self2 = load i64, ptr %self, align 8, !dbg !91, !tbaa !5
  %call3 = call i64 @Parser.check(i64 %self2, i64 3), !dbg !91
  %not.cmp = icmp eq i64 %call3, 0, !dbg !91
  %not = zext i1 %not.cmp to i64, !dbg !91
  %cond = trunc i64 %not to i1, !dbg !91
  br i1 %cond, label %then, label %else, !dbg !91

then:                                             ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !91, !tbaa !5
  %call5 = call i64 @Parser.check(i64 %self4, i64 55), !dbg !91
  %or.l = trunc i64 %call5 to i1, !dbg !91
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !91

else:                                             ; preds = %entry
  br label %merge, !dbg !93

merge:                                            ; preds = %else
  %self39 = load i64, ptr %self, align 8, !dbg !94, !tbaa !5
  %call40 = call i64 @Parser.cur(i64 %self39), !dbg !94
  %call41 = call i64 @Token.__field_get_lexeme(i64 %call40), !dbg !94
  %name = alloca i64, align 8, !dbg !94
  store i64 %call41, ptr %name, align 8, !dbg !94
    #dbg_declare(ptr %name, !86, !DIExpression(), !95)
  %call42 = call i64 @strlen(i64 %call41), !dbg !94
  %eq = icmp eq i64 %call42, 1, !dbg !94
  %eq.i64 = zext i1 %eq to i64, !dbg !94
  %and.l = trunc i64 %eq.i64 to i1, !dbg !94
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !94

or.rhs:                                           ; preds = %then
  %self6 = load i64, ptr %self, align 8, !dbg !91, !tbaa !5
  %call7 = call i64 @Parser.check(i64 %self6, i64 2), !dbg !91
  br label %or.merge, !dbg !91

or.merge:                                         ; preds = %or.rhs, %then
  %or = phi i64 [ 1, %then ], [ %call7, %or.rhs ], !dbg !91
  %or.l8 = trunc i64 %or to i1, !dbg !91
  br i1 %or.l8, label %or.merge10, label %or.rhs9, !dbg !91

or.rhs9:                                          ; preds = %or.merge
  %self11 = load i64, ptr %self, align 8, !dbg !91, !tbaa !5
  %call12 = call i64 @Parser.check(i64 %self11, i64 1), !dbg !91
  br label %or.merge10, !dbg !91

or.merge10:                                       ; preds = %or.rhs9, %or.merge
  %or13 = phi i64 [ 1, %or.merge ], [ %call12, %or.rhs9 ], !dbg !91
  %cond14 = trunc i64 %or13 to i1, !dbg !91
  br i1 %cond14, label %then15, label %else16, !dbg !91

then15:                                           ; preds = %or.merge10
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !96
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !96
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !96
  %field18 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !96
  store i64 %call, ptr %field18, align 8, !dbg !96
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !96
  %shl = shl i64 %struct.i64, 8, !dbg !96
  %enum = or i64 %shl, 0, !dbg !96
  ret i64 %enum, !dbg !96

else16:                                           ; preds = %or.merge10
  br label %merge17, !dbg !96

merge17:                                          ; preds = %else16
  %self19 = load i64, ptr %self, align 8, !dbg !96, !tbaa !5
  %self20 = load i64, ptr %self, align 8, !dbg !96, !tbaa !5
  %call21 = call i64 @Parser.cur_pos(i64 %self20), !dbg !96
  %call22 = call i64 @Parser.error(i64 %self19, i64 %call21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !96
  %self23 = load i64, ptr %self, align 8, !dbg !96, !tbaa !5
  %call24 = call i64 @Parser.at_end(i64 %self23), !dbg !96
  %not.cmp25 = icmp eq i64 %call24, 0, !dbg !96
  %not26 = zext i1 %not.cmp25 to i64, !dbg !96
  %cond27 = trunc i64 %not26 to i1, !dbg !96
  br i1 %cond27, label %then28, label %else29, !dbg !96

then28:                                           ; preds = %merge17
  %self31 = load i64, ptr %self, align 8, !dbg !96, !tbaa !5
  %call32 = call i64 @Parser.advance(i64 %self31), !dbg !96
  br label %merge30, !dbg !96

else29:                                           ; preds = %merge17
  br label %merge30, !dbg !96

merge30:                                          ; preds = %else29, %then28
  %ifval = phi i64 [ %call32, %then28 ], [ 0, %else29 ], !dbg !96
  %struct33 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !93
  %field34 = getelementptr inbounds nuw { i64, i64 }, ptr %struct33, i32 0, i32 0, !dbg !93
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %field34, align 8, !dbg !93
  %field35 = getelementptr inbounds nuw { i64, i64 }, ptr %struct33, i32 0, i32 1, !dbg !93
  store i64 %call, ptr %field35, align 8, !dbg !93
  %struct.i6436 = ptrtoint ptr %struct33 to i64, !dbg !93
  %shl37 = shl i64 %struct.i6436, 8, !dbg !93
  %enum38 = or i64 %shl37, 0, !dbg !93
  ret i64 %enum38, !dbg !93

and.rhs:                                          ; preds = %merge
  %call43 = call i64 @byte_at(i64 %call41, i64 0), !dbg !94
  %eq44 = icmp eq i64 %call43, 95, !dbg !94
  %eq.i6445 = zext i1 %eq44 to i64, !dbg !94
  %and.r = trunc i64 %eq.i6445 to i1, !dbg !94
  br label %and.merge, !dbg !94

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %eq.i6445, %and.rhs ], !dbg !94
  %cond46 = trunc i64 %and to i1, !dbg !94
  br i1 %cond46, label %then47, label %else48, !dbg !94

then47:                                           ; preds = %and.merge
  %self50 = load i64, ptr %self, align 8, !dbg !94, !tbaa !5
  %call51 = call i64 @Parser.advance(i64 %self50), !dbg !94
  ret i64 7, !dbg !97

else48:                                           ; preds = %and.merge
  br label %merge49, !dbg !97

merge49:                                          ; preds = %else48
  %self52 = load i64, ptr %self, align 8, !dbg !98, !tbaa !5
  %call53 = call i64 @Parser.advance_lexeme(i64 %self52), !dbg !98
  %type_name = alloca i64, align 8, !dbg !98
  store i64 %call53, ptr %type_name, align 8, !dbg !98
    #dbg_declare(ptr %type_name, !87, !DIExpression(), !99)
  %self54 = load i64, ptr %self, align 8, !dbg !98, !tbaa !5
  %call55 = call i64 @Parser.check(i64 %self54, i64 69), !dbg !98
  %cond56 = trunc i64 %call55 to i1, !dbg !98
  br i1 %cond56, label %then57, label %else58, !dbg !98

then57:                                           ; preds = %merge49
  %self60 = load i64, ptr %self, align 8, !dbg !98, !tbaa !5
  %call61 = call i64 @Parser.advance(i64 %self60), !dbg !98
  %args = alloca i64, align 8, !dbg !100
  %call62 = call i64 @List.new(), !dbg !100
  store i64 %call62, ptr %args, align 8, !dbg !100, !tbaa !5
    #dbg_declare(ptr %args, !88, !DIExpression(), !101)
  %arg_steps = alloca i64, align 8, !dbg !102
  store i64 0, ptr %arg_steps, align 8, !dbg !102, !tbaa !5
    #dbg_declare(ptr %arg_steps, !89, !DIExpression(), !103)
  br label %while.cond, !dbg !104

else58:                                           ; preds = %merge49
  br label %merge59, !dbg !105

merge59:                                          ; preds = %else58
  %struct155 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !106
  %field156 = getelementptr inbounds nuw { i64, i64 }, ptr %struct155, i32 0, i32 0, !dbg !106
  store i64 %call53, ptr %field156, align 8, !dbg !106
  %field157 = getelementptr inbounds nuw { i64, i64 }, ptr %struct155, i32 0, i32 1, !dbg !106
  store i64 %call, ptr %field157, align 8, !dbg !106
  %struct.i64158 = ptrtoint ptr %struct155 to i64, !dbg !106
  %shl159 = shl i64 %struct.i64158, 8, !dbg !106
  %enum160 = or i64 %shl159, 0, !dbg !106
  ret i64 %enum160, !dbg !106

while.cond:                                       ; preds = %merge119, %then57
  %self63 = load i64, ptr %self, align 8, !dbg !104, !tbaa !5
  %call64 = call i64 @Parser.check(i64 %self63, i64 70), !dbg !104
  %not.cmp65 = icmp eq i64 %call64, 0, !dbg !104
  %not66 = zext i1 %not.cmp65 to i64, !dbg !104
  %and.l67 = trunc i64 %not66 to i1, !dbg !104
  br i1 %and.l67, label %and.rhs68, label %and.merge69, !dbg !104

while.body:                                       ; preds = %and.merge69
  %arg_steps77 = load i64, ptr %arg_steps, align 8, !dbg !104, !tbaa !5
  %ge = icmp sge i64 %arg_steps77, 512, !dbg !104
  %ge.i64 = zext i1 %ge to i64, !dbg !104
  %cond78 = trunc i64 %ge.i64 to i1, !dbg !104
  br i1 %cond78, label %then79, label %else80, !dbg !104

while.end:                                        ; preds = %then98, %then79, %and.merge69
  %self145 = load i64, ptr %self, align 8, !dbg !107, !tbaa !5
  %call146 = call i64 @Parser.expect(i64 %self145, i64 70), !dbg !107
  %struct147 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !105
  %field148 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct147, i32 0, i32 0, !dbg !105
  store i64 %call53, ptr %field148, align 8, !dbg !105
  %field149 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct147, i32 0, i32 1, !dbg !105
  store i64 %call, ptr %field149, align 8, !dbg !105
  %args150 = load i64, ptr %args, align 8, !dbg !105, !tbaa !5
  %field151 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct147, i32 0, i32 2, !dbg !105
  store i64 %args150, ptr %field151, align 8, !dbg !105
  %struct.i64152 = ptrtoint ptr %struct147 to i64, !dbg !105
  %shl153 = shl i64 %struct.i64152, 8, !dbg !105
  %enum154 = or i64 %shl153, 1, !dbg !105
  ret i64 %enum154, !dbg !105

and.rhs68:                                        ; preds = %while.cond
  %self70 = load i64, ptr %self, align 8, !dbg !104, !tbaa !5
  %call71 = call i64 @Parser.at_end(i64 %self70), !dbg !104
  %not.cmp72 = icmp eq i64 %call71, 0, !dbg !104
  %not73 = zext i1 %not.cmp72 to i64, !dbg !104
  %and.r74 = trunc i64 %not73 to i1, !dbg !104
  br label %and.merge69, !dbg !104

and.merge69:                                      ; preds = %and.rhs68, %while.cond
  %and75 = phi i64 [ 0, %while.cond ], [ %not73, %and.rhs68 ], !dbg !104
  %cond76 = trunc i64 %and75 to i1, !dbg !104
  br i1 %cond76, label %while.body, label %while.end, !dbg !104

then79:                                           ; preds = %while.body
  %self82 = load i64, ptr %self, align 8, !dbg !104, !tbaa !5
  %self83 = load i64, ptr %self, align 8, !dbg !104, !tbaa !5
  %call84 = call i64 @Parser.cur_pos(i64 %self83), !dbg !104
  %call85 = call i64 @Parser.error(i64 %self82, i64 %call84, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !104
  br label %while.end, !dbg !108

else80:                                           ; preds = %while.body
  br label %merge81, !dbg !108

merge81:                                          ; preds = %else80, %post.break
  %ifval86 = phi i64 [ 0, %post.break ], [ 0, %else80 ], !dbg !108
  %args87 = load i64, ptr %args, align 8, !dbg !108, !tbaa !5
  %call88 = call i64 @List.len(i64 %args87), !dbg !108
  %gt = icmp sgt i64 %call88, 0, !dbg !108
  %gt.i64 = zext i1 %gt to i64, !dbg !108
  %cond89 = trunc i64 %gt.i64 to i1, !dbg !108
  br i1 %cond89, label %then90, label %else91, !dbg !108

post.break:                                       ; No predecessors!
  br label %merge81, !dbg !108

then90:                                           ; preds = %merge81
  %self93 = load i64, ptr %self, align 8, !dbg !108, !tbaa !5
  %call94 = call i64 @Parser.expect(i64 %self93, i64 59), !dbg !108
  %self95 = load i64, ptr %self, align 8, !dbg !108, !tbaa !5
  %call96 = call i64 @Parser.check(i64 %self95, i64 70), !dbg !108
  %cond97 = trunc i64 %call96 to i1, !dbg !108
  br i1 %cond97, label %then98, label %else99, !dbg !108

else91:                                           ; preds = %merge81
  br label %merge92, !dbg !109

merge92:                                          ; preds = %else91, %merge100
  %ifval103 = phi i64 [ %ifval102, %merge100 ], [ 0, %else91 ], !dbg !109
  %self104 = load i64, ptr %self, align 8, !dbg !110, !tbaa !5
  %s.ptr = inttoptr i64 %self104 to ptr, !dbg !110
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !110
  %pos = load i64, ptr %field105, align 8, !dbg !110
  %before = alloca i64, align 8, !dbg !110
  store i64 %pos, ptr %before, align 8, !dbg !110
    #dbg_declare(ptr %before, !90, !DIExpression(), !111)
  %args106 = load i64, ptr %args, align 8, !dbg !110, !tbaa !5
  %self107 = load i64, ptr %self, align 8, !dbg !110, !tbaa !5
  %call108 = call i64 @Parser.parse_type(i64 %self107), !dbg !110
  %call109 = call i64 @List.push(i64 %args106, i64 %call108), !dbg !110
  %self110 = load i64, ptr %self, align 8, !dbg !110, !tbaa !5
  %s.ptr111 = inttoptr i64 %self110 to ptr, !dbg !110
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr111, i32 0, i32 1, !dbg !110
  %pos113 = load i64, ptr %field112, align 8, !dbg !110
  %eq114 = icmp eq i64 %pos113, %pos, !dbg !110
  %eq.i64115 = zext i1 %eq114 to i64, !dbg !110
  %cond116 = trunc i64 %eq.i64115 to i1, !dbg !110
  br i1 %cond116, label %then117, label %else118, !dbg !110

then98:                                           ; preds = %then90
  br label %while.end, !dbg !109

else99:                                           ; preds = %then90
  br label %merge100, !dbg !109

merge100:                                         ; preds = %else99, %post.break101
  %ifval102 = phi i64 [ 0, %post.break101 ], [ 0, %else99 ], !dbg !109
  br label %merge92, !dbg !109

post.break101:                                    ; No predecessors!
  br label %merge100, !dbg !109

then117:                                          ; preds = %merge92
  %self120 = load i64, ptr %self, align 8, !dbg !110, !tbaa !5
  %self121 = load i64, ptr %self, align 8, !dbg !110, !tbaa !5
  %call122 = call i64 @Parser.cur_pos(i64 %self121), !dbg !110
  %call123 = call i64 @Parser.error(i64 %self120, i64 %call122, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !110
  %self124 = load i64, ptr %self, align 8, !dbg !110, !tbaa !5
  %call125 = call i64 @Parser.at_end(i64 %self124), !dbg !110
  %not.cmp126 = icmp eq i64 %call125, 0, !dbg !110
  %not127 = zext i1 %not.cmp126 to i64, !dbg !110
  %and.l128 = trunc i64 %not127 to i1, !dbg !110
  br i1 %and.l128, label %and.rhs129, label %and.merge130, !dbg !110

else118:                                          ; preds = %merge92
  br label %merge119, !dbg !110

merge119:                                         ; preds = %else118, %merge140
  %ifval144 = phi i64 [ %ifval143, %merge140 ], [ 0, %else118 ], !dbg !110
  %cur = load i64, ptr %arg_steps, align 8, !dbg !107
  %addaug = add i64 %cur, 1, !dbg !107
  store i64 %addaug, ptr %arg_steps, align 8, !dbg !107, !tbaa !5
  br label %while.cond, !dbg !107

and.rhs129:                                       ; preds = %then117
  %self131 = load i64, ptr %self, align 8, !dbg !110, !tbaa !5
  %call132 = call i64 @Parser.check(i64 %self131, i64 70), !dbg !110
  %not.cmp133 = icmp eq i64 %call132, 0, !dbg !110
  %not134 = zext i1 %not.cmp133 to i64, !dbg !110
  %and.r135 = trunc i64 %not134 to i1, !dbg !110
  br label %and.merge130, !dbg !110

and.merge130:                                     ; preds = %and.rhs129, %then117
  %and136 = phi i64 [ 0, %then117 ], [ %not134, %and.rhs129 ], !dbg !110
  %cond137 = trunc i64 %and136 to i1, !dbg !110
  br i1 %cond137, label %then138, label %else139, !dbg !110

then138:                                          ; preds = %and.merge130
  %self141 = load i64, ptr %self, align 8, !dbg !110, !tbaa !5
  %call142 = call i64 @Parser.advance(i64 %self141), !dbg !110
  br label %merge140, !dbg !110

else139:                                          ; preds = %and.merge130
  br label %merge140, !dbg !110

merge140:                                         ; preds = %else139, %then138
  %ifval143 = phi i64 [ %call142, %then138 ], [ 0, %else139 ], !dbg !110
  br label %merge119, !dbg !110
}

declare i64 @Parser.advance_pos(i64)

declare i64 @Parser.advance(i64)

declare i64 @Parser.error(i64, i64, i64)

declare i64 @Parser.cur_pos(i64)

declare noalias ptr @malloc(i32)

declare i64 @Parser.expect(i64, i64)

declare i64 @Parser.parse_expr(i64)

declare i64 @Parser.expect_pos(i64, i64)

declare i64 @List.new()

declare i64 @Parser.at_end(i64)

declare i64 @List.len(i64)

declare i64 @List.push(i64, i64)

declare i64 @Token.__field_get_lexeme(i64)

declare i64 @Parser.cur(i64)

declare i64 @strlen(i64)

declare i64 @byte_at(i64, i64)

declare i64 @Parser.advance_lexeme(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/parser/type_expr.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Parser.parse_type", linkageName: "Parser.parse_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 14, column: 13, scope: !2)
!10 = !DILocation(line: 17, column: 13, scope: !2)
!11 = !DILocation(line: 20, column: 13, scope: !2)
!12 = !DILocation(line: 23, column: 13, scope: !2)
!13 = !DILocation(line: 25, column: 9, scope: !2)
!14 = distinct !DISubprogram(name: "Parser.parse_raw_ptr_type", linkageName: "Parser.parse_raw_ptr_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !15)
!15 = !{!16, !18, !19}
!16 = !DILocalVariable(name: "star_pos", scope: !14, file: !1, line: 29, type: !17)
!17 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!18 = !DILocalVariable(name: "mutable", scope: !14, file: !1, line: 30, type: !17)
!19 = !DILocalVariable(name: "elem", scope: !14, file: !1, line: 39, type: !17)
!20 = !DILocation(line: 29, column: 9, scope: !14)
!21 = !DILocation(line: 29, scope: !14)
!22 = !DILocation(line: 30, column: 9, scope: !14)
!23 = !DILocation(line: 30, scope: !14)
!24 = !DILocation(line: 32, column: 21, scope: !14)
!25 = !DILocation(line: 39, column: 9, scope: !14)
!26 = !DILocation(line: 39, scope: !14)
!27 = !DILocation(line: 40, column: 9, scope: !14)
!28 = distinct !DISubprogram(name: "Parser.parse_ref_type", linkageName: "Parser.parse_ref_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !29)
!29 = !{!30, !31, !32, !33, !34}
!30 = !DILocalVariable(name: "ref_pos", scope: !28, file: !1, line: 44, type: !17)
!31 = !DILocalVariable(name: "mutable", scope: !28, file: !1, line: 45, type: !17)
!32 = !DILocalVariable(name: "bracket_pos", scope: !28, file: !1, line: 51, type: !17)
!33 = !DILocalVariable(name: "elem", scope: !28, file: !1, line: 52, type: !17)
!34 = !DILocalVariable(name: "elem", scope: !28, file: !1, line: 56, type: !17)
!35 = !DILocation(line: 44, column: 9, scope: !28)
!36 = !DILocation(line: 44, scope: !28)
!37 = !DILocation(line: 45, column: 9, scope: !28)
!38 = !DILocation(line: 45, scope: !28)
!39 = !DILocation(line: 47, column: 21, scope: !28)
!40 = !DILocation(line: 51, column: 13, scope: !28)
!41 = !DILocation(line: 51, scope: !28)
!42 = !DILocation(line: 52, column: 13, scope: !28)
!43 = !DILocation(line: 52, scope: !28)
!44 = !DILocation(line: 54, column: 13, scope: !28)
!45 = !DILocation(line: 56, column: 9, scope: !28)
!46 = !DILocation(line: 56, scope: !28)
!47 = !DILocation(line: 57, column: 9, scope: !28)
!48 = distinct !DISubprogram(name: "Parser.parse_array_or_slice_type", linkageName: "Parser.parse_array_or_slice_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !49)
!49 = !{!50, !51, !52}
!50 = !DILocalVariable(name: "bracket_pos", scope: !48, file: !1, line: 61, type: !17)
!51 = !DILocalVariable(name: "size", scope: !48, file: !1, line: 62, type: !17)
!52 = !DILocalVariable(name: "elem", scope: !48, file: !1, line: 64, type: !17)
!53 = !DILocation(line: 61, column: 9, scope: !48)
!54 = !DILocation(line: 61, scope: !48)
!55 = !DILocation(line: 62, column: 9, scope: !48)
!56 = !DILocation(line: 62, scope: !48)
!57 = !DILocation(line: 64, column: 9, scope: !48)
!58 = !DILocation(line: 64, scope: !48)
!59 = !DILocation(line: 65, column: 9, scope: !48)
!60 = distinct !DISubprogram(name: "Parser.parse_func_type", linkageName: "Parser.parse_func_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !61)
!61 = !{!62, !63, !64, !65, !66}
!62 = !DILocalVariable(name: "fn_pos", scope: !60, file: !1, line: 69, type: !17)
!63 = !DILocalVariable(name: "params", scope: !60, file: !1, line: 71, type: !17)
!64 = !DILocalVariable(name: "param_steps", scope: !60, file: !1, line: 72, type: !17)
!65 = !DILocalVariable(name: "before", scope: !60, file: !1, line: 84, type: !17)
!66 = !DILocalVariable(name: "ret", scope: !60, file: !1, line: 95, type: !17)
!67 = !DILocation(line: 69, column: 9, scope: !60)
!68 = !DILocation(line: 69, scope: !60)
!69 = !DILocation(line: 71, column: 9, scope: !60)
!70 = !DILocation(line: 71, scope: !60)
!71 = !DILocation(line: 72, column: 9, scope: !60)
!72 = !DILocation(line: 72, scope: !60)
!73 = !DILocation(line: 73, column: 9, scope: !60)
!74 = !DILocation(line: 92, column: 25, scope: !60)
!75 = !DILocation(line: 95, column: 9, scope: !60)
!76 = !DILocation(line: 95, scope: !60)
!77 = !DILocation(line: 76, column: 17, scope: !60)
!78 = !DILocation(line: 81, column: 21, scope: !60)
!79 = !DILocation(line: 84, column: 13, scope: !60)
!80 = !DILocation(line: 84, scope: !60)
!81 = !DILocation(line: 97, column: 17, scope: !60)
!82 = !DILocation(line: 99, column: 9, scope: !60)
!83 = distinct !DISubprogram(name: "Parser.parse_named_type", linkageName: "Parser.parse_named_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !84)
!84 = !{!85, !86, !87, !88, !89, !90}
!85 = !DILocalVariable(name: "name_pos", scope: !83, file: !1, line: 103, type: !17)
!86 = !DILocalVariable(name: "name", scope: !83, file: !1, line: 115, type: !17)
!87 = !DILocalVariable(name: "type_name", scope: !83, file: !1, line: 122, type: !17)
!88 = !DILocalVariable(name: "args", scope: !83, file: !1, line: 125, type: !17)
!89 = !DILocalVariable(name: "arg_steps", scope: !83, file: !1, line: 126, type: !17)
!90 = !DILocalVariable(name: "before", scope: !83, file: !1, line: 138, type: !17)
!91 = !DILocation(line: 103, column: 9, scope: !83)
!92 = !DILocation(line: 103, scope: !83)
!93 = !DILocation(line: 112, column: 13, scope: !83)
!94 = !DILocation(line: 115, column: 9, scope: !83)
!95 = !DILocation(line: 115, scope: !83)
!96 = !DILocation(line: 106, column: 17, scope: !83)
!97 = !DILocation(line: 119, column: 13, scope: !83)
!98 = !DILocation(line: 122, column: 9, scope: !83)
!99 = !DILocation(line: 122, scope: !83)
!100 = !DILocation(line: 125, column: 13, scope: !83)
!101 = !DILocation(line: 125, scope: !83)
!102 = !DILocation(line: 126, column: 13, scope: !83)
!103 = !DILocation(line: 126, scope: !83)
!104 = !DILocation(line: 127, column: 13, scope: !83)
!105 = !DILocation(line: 149, column: 13, scope: !83)
!106 = !DILocation(line: 151, column: 9, scope: !83)
!107 = !DILocation(line: 146, column: 27, scope: !83)
!108 = !DILocation(line: 130, column: 21, scope: !83)
!109 = !DILocation(line: 135, column: 25, scope: !83)
!110 = !DILocation(line: 138, column: 17, scope: !83)
!111 = !DILocation(line: 138, scope: !83)
