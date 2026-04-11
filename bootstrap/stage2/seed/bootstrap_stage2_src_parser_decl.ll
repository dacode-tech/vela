; ModuleID = 'bootstrap/stage2/src/parser/decl.vl'
source_filename = "bootstrap/stage2/src/parser/decl.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"type argument parser exceeded step budget\00" }>
@.vstr.1 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"expected type argument\00" }>
@.vstr.2 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"feature\00" }>
@.vstr.3 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"struct\00" }>
@.vstr.4 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"enum\00" }>
@.vstr.5 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"impl\00" }>
@.vstr.6 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"trait\00" }>
@.vstr.7 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"use\00" }>
@.vstr.8 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"test\00" }>
@.vstr.9 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"type\00" }>
@.vstr.10 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"const\00" }>
@.vstr.11 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"var\00" }>
@.vstr.12 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"expected declaration, got \00" }>
@.vstr.13 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"token_name(self.cur_kind())}\00" }>
@.vstr.14 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"expected annotation name after @\00" }>
@.vstr.15 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.16 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"feature\00" }>
@.vstr.17 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"must_use\00" }>
@.vstr.18 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"deprecated\00" }>
@.vstr.19 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"inline\00" }>
@.vstr.20 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"unknown annotation\00" }>
@.vstr.21 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.22 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"expected feature name string\00" }>
@.vstr.23 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.24 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"expected keyword argument\00" }>
@.vstr.25 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"default\00" }>
@.vstr.26 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"expected true or false for default\00" }>
@.vstr.27 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"desc\00" }>
@.vstr.28 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"expected string for desc\00" }>
@.vstr.29 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"requires\00" }>
@.vstr.30 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"expected string in requires list\00" }>
@.vstr.31 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"unknown @feature argument: \00" }>
@.vstr.32 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.33 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"expected function name\00" }>
@.vstr.34 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"expected '(' after function name\00" }>
@.vstr.35 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"expected ')' after parameters\00" }>
@.vstr.36 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"expected return type\00" }>
@.vstr.37 = internal constant <{ i64, [50 x i8] }> <{ i64 49, [50 x i8] c"annotations are not supported on this declaration\00" }>
@.vstr.38 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.39 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"expected struct name\00" }>
@.vstr.40 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.41 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"struct parser exceeded step budget\00" }>
@.vstr.42 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"missing '\00" }>
@.vstr.43 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"' before declaration\00" }>
@.vstr.44 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.45 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"expected field type\00" }>
@.vstr.46 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"expected ':' after field name\00" }>
@.vstr.47 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"expected struct field or method\00" }>
@.vstr.48 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"struct parser made no progress\00" }>
@.vstr.49 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"expected '\00" }>
@.vstr.50 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"' to close struct\00" }>
@.vstr.51 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.52 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"expected enum name\00" }>
@.vstr.53 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.54 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"enum parser exceeded step budget\00" }>
@.vstr.55 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"missing '\00" }>
@.vstr.56 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"' before declaration\00" }>
@.vstr.57 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"expected enum variant name\00" }>
@.vstr.58 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"enum tuple parser exceeded step budget\00" }>
@.vstr.59 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"expected enum variant type\00" }>
@.vstr.60 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"enum parser made no progress\00" }>
@.vstr.61 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"expected '\00" }>
@.vstr.62 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"' to close enum\00" }>

declare i64 @strlen(ptr)

declare i64 @byte_at(ptr, i64)

declare i64 @str_eq(ptr, ptr)

define ptr @Parser.parse_string_content(ptr %0) !dbg !2 {
entry:
  %self = alloca ptr, align 8
  store ptr %0, ptr %self, align 8
  %self1 = load i64, ptr %self, align 8, !dbg !5
  %call = call i64 @Parser.advance_lexeme(i64 %self1), !dbg !5
  %ret.ptr = inttoptr i64 %call to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare i64 @Parser.advance_lexeme(i64)

define i64 @Parser.empty_block(ptr %0, i64 %1) !dbg !6 {
entry:
  %self = alloca ptr, align 8, !dbg !5
  store ptr %0, ptr %self, align 8, !dbg !5
  %pos = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %pos, align 8, !dbg !5
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !7
  %call = call i64 @List.new(), !dbg !7
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !7
  store i64 %call, ptr %field, align 8, !dbg !7
  %pos1 = load i64, ptr %pos, align 8, !dbg !7
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !7
  store i64 %pos1, ptr %field2, align 8, !dbg !7
  %pos3 = load i64, ptr %pos, align 8, !dbg !7
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !7
  store i64 %pos3, ptr %field4, align 8, !dbg !7
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !7
  ret i64 %struct.i64, !dbg !7
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define i64 @Parser.empty_use_decl(ptr %0, i64 %1) !dbg !8 {
entry:
  %self = alloca ptr, align 8, !dbg !7
  store ptr %0, ptr %self, align 8, !dbg !7
  %pos = alloca i64, align 8, !dbg !7
  store i64 %1, ptr %pos, align 8, !dbg !7
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !9
  %pos1 = load i64, ptr %pos, align 8, !dbg !9
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !9
  store i64 %pos1, ptr %field, align 8, !dbg !9
  %call = call i64 @List.new(), !dbg !9
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !9
  store i64 %call, ptr %field2, align 8, !dbg !9
  %call3 = call i64 @List.new(), !dbg !9
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !9
  store i64 %call3, ptr %field4, align 8, !dbg !9
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !9
  ret i64 %struct.i64, !dbg !9
}

define void @Parser.skip_type_args(ptr %0) !dbg !10 {
entry:
  %self = alloca ptr, align 8, !dbg !9
  store ptr %0, ptr %self, align 8, !dbg !9
  %self1 = load i64, ptr %self, align 8, !dbg !9
  %etag = call i64 @TokenKind.Lt(), !dbg !9
  %call = call i64 @Parser.check(i64 %self1, i64 %etag), !dbg !9
  %not.cmp = icmp eq i64 %call, 0, !dbg !9
  %not = zext i1 %not.cmp to i64, !dbg !9
  %cond = trunc i64 %not to i1, !dbg !9
  br i1 %cond, label %then, label %else, !dbg !9

then:                                             ; preds = %entry
  ret void, !dbg !14

else:                                             ; preds = %entry
  br label %merge, !dbg !14

merge:                                            ; preds = %else
  %self2 = load i64, ptr %self, align 8, !dbg !14
  %call3 = call i64 @Parser.advance(i64 %self2), !dbg !14
  %steps = alloca i64, align 8, !dbg !15
  store i64 0, ptr %steps, align 8, !dbg !15
    #dbg_declare(ptr %steps, !12, !DIExpression(), !16)
  br label %while.cond, !dbg !17

while.cond:                                       ; preds = %merge46, %merge
  %self4 = load i64, ptr %self, align 8, !dbg !17
  %etag5 = call i64 @TokenKind.Gt(), !dbg !17
  %call6 = call i64 @Parser.check(i64 %self4, i64 %etag5), !dbg !17
  %not.cmp7 = icmp eq i64 %call6, 0, !dbg !17
  %not8 = zext i1 %not.cmp7 to i64, !dbg !17
  %and.l = trunc i64 %not8 to i1, !dbg !17
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !17

while.body:                                       ; preds = %and.merge
  %steps14 = load i64, ptr %steps, align 8, !dbg !17
  %ge = icmp sge i64 %steps14, 256, !dbg !17
  %ge.i64 = zext i1 %ge to i64, !dbg !17
  %cond15 = trunc i64 %ge.i64 to i1, !dbg !17
  br i1 %cond15, label %then16, label %else17, !dbg !17

while.end:                                        ; preds = %then35, %then16, %and.merge
  %self65 = load i64, ptr %self, align 8, !dbg !18
  %etag66 = call i64 @TokenKind.Gt(), !dbg !18
  %call67 = call i64 @Parser.expect(i64 %self65, i64 %etag66), !dbg !18
  ret void, !dbg !18

and.rhs:                                          ; preds = %while.cond
  %self9 = load i64, ptr %self, align 8, !dbg !17
  %call10 = call i64 @Parser.at_end(i64 %self9), !dbg !17
  %not.cmp11 = icmp eq i64 %call10, 0, !dbg !17
  %not12 = zext i1 %not.cmp11 to i64, !dbg !17
  %and.r = trunc i64 %not12 to i1, !dbg !17
  br label %and.merge, !dbg !17

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not12, %and.rhs ], !dbg !17
  %cond13 = trunc i64 %and to i1, !dbg !17
  br i1 %cond13, label %while.body, label %while.end, !dbg !17

then16:                                           ; preds = %while.body
  %self19 = load i64, ptr %self, align 8, !dbg !17
  %self20 = load i64, ptr %self, align 8, !dbg !17
  %call21 = call i64 @Parser.cur_pos(i64 %self20), !dbg !17
  %call22 = call i64 @Parser.error(i64 %self19, i64 %call21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !17
  br label %while.end, !dbg !19

else17:                                           ; preds = %while.body
  br label %merge18, !dbg !19

merge18:                                          ; preds = %else17, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else17 ], !dbg !19
  %steps23 = load i64, ptr %steps, align 8, !dbg !19
  %gt = icmp sgt i64 %steps23, 0, !dbg !19
  %gt.i64 = zext i1 %gt to i64, !dbg !19
  %cond24 = trunc i64 %gt.i64 to i1, !dbg !19
  br i1 %cond24, label %then25, label %else26, !dbg !19

post.break:                                       ; No predecessors!
  br label %merge18, !dbg !19

then25:                                           ; preds = %merge18
  %self28 = load i64, ptr %self, align 8, !dbg !19
  %etag29 = call i64 @TokenKind.Comma(), !dbg !19
  %call30 = call i64 @Parser.expect(i64 %self28, i64 %etag29), !dbg !19
  %self31 = load i64, ptr %self, align 8, !dbg !19
  %etag32 = call i64 @TokenKind.Gt(), !dbg !19
  %call33 = call i64 @Parser.check(i64 %self31, i64 %etag32), !dbg !19
  %cond34 = trunc i64 %call33 to i1, !dbg !19
  br i1 %cond34, label %then35, label %else36, !dbg !19

else26:                                           ; preds = %merge18
  br label %merge27, !dbg !20

merge27:                                          ; preds = %else26, %merge37
  %ifval40 = phi i64 [ %ifval39, %merge37 ], [ 0, %else26 ], !dbg !20
  %self41 = load i64, ptr %self, align 8, !dbg !20
  %call42 = call i64 @Parser.is_type_start_token(i64 %self41), !dbg !20
  %cond43 = trunc i64 %call42 to i1, !dbg !20
  br i1 %cond43, label %then44, label %else45, !dbg !20

then35:                                           ; preds = %then25
  br label %while.end, !dbg !20

else36:                                           ; preds = %then25
  br label %merge37, !dbg !20

merge37:                                          ; preds = %else36, %post.break38
  %ifval39 = phi i64 [ 0, %post.break38 ], [ 0, %else36 ], !dbg !20
  br label %merge27, !dbg !20

post.break38:                                     ; No predecessors!
  br label %merge37, !dbg !20

then44:                                           ; preds = %merge27
  %self47 = load i64, ptr %self, align 8, !dbg !20
  %call48 = call i64 @Parser.parse_type(i64 %self47), !dbg !20
  br label %merge46, !dbg !20

else45:                                           ; preds = %merge27
  %self49 = load i64, ptr %self, align 8, !dbg !20
  %self50 = load i64, ptr %self, align 8, !dbg !20
  %call51 = call i64 @Parser.cur_pos(i64 %self50), !dbg !20
  %call52 = call i64 @Parser.error(i64 %self49, i64 %call51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !20
  %self53 = load i64, ptr %self, align 8, !dbg !20
  %call54 = call i64 @Parser.at_end(i64 %self53), !dbg !20
  %not.cmp55 = icmp eq i64 %call54, 0, !dbg !20
  %not56 = zext i1 %not.cmp55 to i64, !dbg !20
  %cond57 = trunc i64 %not56 to i1, !dbg !20
  br i1 %cond57, label %then58, label %else59, !dbg !20

merge46:                                          ; preds = %merge60, %then44
  %ifval64 = phi i64 [ %call48, %then44 ], [ %ifval63, %merge60 ], !dbg !20
  %cur = load i64, ptr %steps, align 8, !dbg !18
  %addaug = add i64 %cur, 1, !dbg !18
  store i64 %addaug, ptr %steps, align 8, !dbg !18
  br label %while.cond, !dbg !18

then58:                                           ; preds = %else45
  %self61 = load i64, ptr %self, align 8, !dbg !20
  %call62 = call i64 @Parser.advance(i64 %self61), !dbg !20
  br label %merge60, !dbg !20

else59:                                           ; preds = %else45
  br label %merge60, !dbg !20

merge60:                                          ; preds = %else59, %then58
  %ifval63 = phi i64 [ %call62, %then58 ], [ 0, %else59 ], !dbg !20
  br label %merge46, !dbg !20
}

declare i64 @Parser.check(i64, i64)

declare i64 @TokenKind.Lt()

declare i64 @Parser.advance(i64)

declare i64 @TokenKind.Gt()

declare i64 @Parser.at_end(i64)

declare i64 @Parser.error(i64, i64, i64)

declare i64 @Parser.cur_pos(i64)

declare i64 @Parser.expect(i64, i64)

declare i64 @TokenKind.Comma()

declare i64 @Parser.is_type_start_token(i64)

declare i64 @Parser.parse_type(i64)

define ptr @Parser.parse_decl(ptr %0) !dbg !21 {
entry:
  %self = alloca ptr, align 8, !dbg !18
  store ptr %0, ptr %self, align 8, !dbg !18
  %self1 = load i64, ptr %self, align 8, !dbg !28
  %call = call i64 @Parser.cur_pos(i64 %self1), !dbg !28
  %start = alloca i64, align 8, !dbg !28
  store i64 %call, ptr %start, align 8, !dbg !28
    #dbg_declare(ptr %start, !23, !DIExpression(), !29)
  %has_annotations = alloca i64, align 8, !dbg !30
  store i64 0, ptr %has_annotations, align 8, !dbg !30
    #dbg_declare(ptr %has_annotations, !24, !DIExpression(), !31)
  br label %while.cond, !dbg !32

while.cond:                                       ; preds = %merge, %entry
  %self2 = load i64, ptr %self, align 8, !dbg !32
  %etag = call i64 @TokenKind.At(), !dbg !32
  %call3 = call i64 @Parser.check(i64 %self2, i64 %etag), !dbg !32
  %and.l = trunc i64 %call3 to i1, !dbg !32
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !32

while.body:                                       ; preds = %and.merge
  store i64 1, ptr %has_annotations, align 8, !dbg !33
  %self6 = load i64, ptr %self, align 8, !dbg !34
  %a.ptr = inttoptr i64 %self6 to ptr, !dbg !34
  %call7 = call ptr @Parser.parse_simple_annotation(ptr %a.ptr), !dbg !34
  %r.i64 = ptrtoint ptr %call7 to i64, !dbg !34
  %ann = alloca i64, align 8, !dbg !34
  store i64 %r.i64, ptr %ann, align 8, !dbg !34
    #dbg_declare(ptr %ann, !25, !DIExpression(), !35)
  %a.ptr8 = inttoptr i64 %r.i64 to ptr, !dbg !34
  %call9 = call i64 @str_eq(ptr %a.ptr8, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !34
  %eq = icmp eq i64 %call9, 1, !dbg !34
  %eq.i64 = zext i1 %eq to i64, !dbg !34
  %cond10 = trunc i64 %eq.i64 to i1, !dbg !34
  br i1 %cond10, label %then, label %else, !dbg !34

while.end:                                        ; preds = %and.merge
  %is_pub = alloca i64, align 8, !dbg !36
  store i64 0, ptr %is_pub, align 8, !dbg !36
    #dbg_declare(ptr %is_pub, !26, !DIExpression(), !37)
  %self19 = load i64, ptr %self, align 8, !dbg !36
  %etag20 = call i64 @TokenKind.KwPub(), !dbg !36
  %call21 = call i64 @Parser.check(i64 %self19, i64 %etag20), !dbg !36
  %cond22 = trunc i64 %call21 to i1, !dbg !36
  br i1 %cond22, label %then23, label %else24, !dbg !36

and.rhs:                                          ; preds = %while.cond
  %self4 = load i64, ptr %self, align 8, !dbg !32
  %call5 = call i64 @Parser.at_end(i64 %self4), !dbg !32
  %not.cmp = icmp eq i64 %call5, 0, !dbg !32
  %not = zext i1 %not.cmp to i64, !dbg !32
  %and.r = trunc i64 %not to i1, !dbg !32
  br label %and.merge, !dbg !32

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not, %and.rhs ], !dbg !32
  %cond = trunc i64 %and to i1, !dbg !32
  br i1 %cond, label %while.body, label %while.end, !dbg !32

then:                                             ; preds = %while.body
  %self11 = load i64, ptr %self, align 8, !dbg !38
  %a.ptr12 = inttoptr i64 %self11 to ptr, !dbg !38
  %a.ptr13 = inttoptr i64 %call to ptr, !dbg !38
  %call14 = call i64 @Parser.parse_feature_decl(ptr %a.ptr12, ptr %a.ptr13), !dbg !38
  %enum.ptr = call ptr @Decl.Feature(i64 %call14), !dbg !38
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !38
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !38
  ret ptr %ret.ptr, !dbg !38

else:                                             ; preds = %while.body
  br label %merge, !dbg !38

merge:                                            ; preds = %else
  %self15 = load i64, ptr %self, align 8, !dbg !38
  %xm.ptr = inttoptr i64 %self15 to ptr, !dbg !38
  %fget = call i64 @Parser.__field_get_pending_annotations(ptr %xm.ptr), !dbg !38
  %call16 = call i64 @List.push(i64 %fget, i64 %r.i64), !dbg !38
  %self17 = load i64, ptr %self, align 8, !dbg !38
  %call18 = call i64 @Parser.skip_newlines(i64 %self17), !dbg !38
  br label %while.cond, !dbg !38

then23:                                           ; preds = %while.end
  store i64 1, ptr %is_pub, align 8, !dbg !39
  %self26 = load i64, ptr %self, align 8, !dbg !39
  %call27 = call i64 @Parser.advance(i64 %self26), !dbg !39
  br label %merge25, !dbg !39

else24:                                           ; preds = %while.end
  br label %merge25, !dbg !39

merge25:                                          ; preds = %else24, %then23
  %ifval = phi i64 [ %call27, %then23 ], [ 0, %else24 ], !dbg !39
  %effect = alloca i64, align 8, !dbg !40
  %etag28 = call i64 @Option.None(), !dbg !40
  store i64 %etag28, ptr %effect, align 8, !dbg !40
    #dbg_declare(ptr %effect, !27, !DIExpression(), !41)
  %self29 = load i64, ptr %self, align 8, !dbg !40
  %call30 = call i64 @Parser.is_effect_ident(i64 %self29), !dbg !40
  %and.l31 = trunc i64 %call30 to i1, !dbg !40
  br i1 %and.l31, label %and.rhs32, label %and.merge33, !dbg !40

and.rhs32:                                        ; preds = %merge25
  %self34 = load i64, ptr %self, align 8, !dbg !40
  %call35 = call i64 @Parser.peek_kind(i64 %self34), !dbg !40
  %etag36 = call i64 @TokenKind.KwFn(), !dbg !40
  %eq37 = icmp eq i64 %call35, %etag36, !dbg !40
  %eq.i6438 = zext i1 %eq37 to i64, !dbg !40
  %and.r39 = trunc i64 %eq.i6438 to i1, !dbg !40
  br label %and.merge33, !dbg !40

and.merge33:                                      ; preds = %and.rhs32, %merge25
  %and40 = phi i64 [ 0, %merge25 ], [ %eq.i6438, %and.rhs32 ], !dbg !40
  %cond41 = trunc i64 %and40 to i1, !dbg !40
  br i1 %cond41, label %then42, label %else43, !dbg !40

then42:                                           ; preds = %and.merge33
  %tag = call i64 @Option.Some(), !dbg !42
  %self45 = load i64, ptr %self, align 8, !dbg !42
  %call46 = call i64 @Parser.advance_lexeme(i64 %self45), !dbg !42
  %shl = shl i64 %call46, 8, !dbg !42
  %enum = or i64 %shl, %tag, !dbg !42
  store i64 %enum, ptr %effect, align 8, !dbg !42
  br label %merge44, !dbg !42

else43:                                           ; preds = %and.merge33
  br label %merge44, !dbg !42

merge44:                                          ; preds = %else43, %then42
  %ifval47 = phi i64 [ %enum, %then42 ], [ 0, %else43 ], !dbg !42
  %self48 = load i64, ptr %self, align 8, !dbg !42
  %etag49 = call i64 @TokenKind.KwFn(), !dbg !42
  %call50 = call i64 @Parser.check(i64 %self48, i64 %etag49), !dbg !42
  %cond51 = trunc i64 %call50 to i1, !dbg !42
  br i1 %cond51, label %then52, label %else53, !dbg !42

then52:                                           ; preds = %merge44
  %self55 = load i64, ptr %self, align 8, !dbg !43
  %is_pub56 = load i64, ptr %is_pub, align 8, !dbg !43
  %effect57 = load i64, ptr %effect, align 8, !dbg !43
  %a.ptr58 = inttoptr i64 %self55 to ptr, !dbg !43
  %a.i1 = trunc i64 %is_pub56 to i1, !dbg !43
  %a.ptr59 = inttoptr i64 %effect57 to ptr, !dbg !43
  %call60 = call i64 @Parser.parse_fn_decl(ptr %a.ptr58, i1 %a.i1, ptr %a.ptr59), !dbg !43
  %enum.ptr61 = call ptr @Decl.Fn(i64 %call60), !dbg !43
  %enum.i6462 = ptrtoint ptr %enum.ptr61 to i64, !dbg !43
  %ret.ptr63 = inttoptr i64 %enum.i6462 to ptr, !dbg !43
  ret ptr %ret.ptr63, !dbg !43

else53:                                           ; preds = %merge44
  %self64 = load i64, ptr %self, align 8, !dbg !43
  %etag65 = call i64 @TokenKind.KwStruct(), !dbg !43
  %call66 = call i64 @Parser.check(i64 %self64, i64 %etag65), !dbg !43
  %cond67 = trunc i64 %call66 to i1, !dbg !43
  br i1 %cond67, label %then68, label %else69, !dbg !43

merge54:                                          ; preds = %merge70
  %call254 = call i64 @List.new(), !dbg !44
  %self255 = load i64, ptr %self, align 8, !dbg !44
  %fset = call i64 @Parser.__field_set_pending_annotations(i64 %self255, i64 %call254), !dbg !44
  %self256 = load i64, ptr %self, align 8, !dbg !44
  %self257 = load i64, ptr %self, align 8, !dbg !44
  %call258 = call i64 @Parser.cur_pos(i64 %self257), !dbg !44
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !44
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !44
  %call259 = call i64 @Parser.error(i64 %self256, i64 %call258, i64 %concat.i64), !dbg !44
  %self260 = load i64, ptr %self, align 8, !dbg !44
  %call261 = call i64 @Parser.at_end(i64 %self260), !dbg !44
  %not.cmp262 = icmp eq i64 %call261, 0, !dbg !44
  %not263 = zext i1 %not.cmp262 to i64, !dbg !44
  %cond264 = trunc i64 %not263 to i1, !dbg !44
  br i1 %cond264, label %then265, label %else266, !dbg !44

then68:                                           ; preds = %else53
  %has_annotations71 = load i64, ptr %has_annotations, align 8, !dbg !43
  %cond72 = trunc i64 %has_annotations71 to i1, !dbg !43
  br i1 %cond72, label %then73, label %else74, !dbg !43

else69:                                           ; preds = %else53
  %self87 = load i64, ptr %self, align 8, !dbg !45
  %etag88 = call i64 @TokenKind.KwEnum(), !dbg !45
  %call89 = call i64 @Parser.check(i64 %self87, i64 %etag88), !dbg !45
  %cond90 = trunc i64 %call89 to i1, !dbg !45
  br i1 %cond90, label %then91, label %else92, !dbg !45

merge70:                                          ; preds = %merge93
  br label %merge54, !dbg !46

then73:                                           ; preds = %then68
  %self76 = load i64, ptr %self, align 8, !dbg !43
  %a.ptr77 = inttoptr i64 %self76 to ptr, !dbg !43
  call void @Parser.warn_unsupported_annotations(ptr %a.ptr77, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !43
  br label %merge75, !dbg !43

else74:                                           ; preds = %then68
  br label %merge75, !dbg !43

merge75:                                          ; preds = %else74, %then73
  %ifval78 = phi i64 [ 0, %then73 ], [ 0, %else74 ], !dbg !43
  %self79 = load i64, ptr %self, align 8, !dbg !45
  %is_pub80 = load i64, ptr %is_pub, align 8, !dbg !45
  %a.ptr81 = inttoptr i64 %self79 to ptr, !dbg !45
  %a.i182 = trunc i64 %is_pub80 to i1, !dbg !45
  %call83 = call i64 @Parser.parse_struct_decl(ptr %a.ptr81, i1 %a.i182), !dbg !45
  %enum.ptr84 = call ptr @Decl.Struct(i64 %call83), !dbg !45
  %enum.i6485 = ptrtoint ptr %enum.ptr84 to i64, !dbg !45
  %ret.ptr86 = inttoptr i64 %enum.i6485 to ptr, !dbg !45
  ret ptr %ret.ptr86, !dbg !45

then91:                                           ; preds = %else69
  %has_annotations94 = load i64, ptr %has_annotations, align 8, !dbg !45
  %cond95 = trunc i64 %has_annotations94 to i1, !dbg !45
  br i1 %cond95, label %then96, label %else97, !dbg !45

else92:                                           ; preds = %else69
  %self110 = load i64, ptr %self, align 8, !dbg !47
  %etag111 = call i64 @TokenKind.KwImpl(), !dbg !47
  %call112 = call i64 @Parser.check(i64 %self110, i64 %etag111), !dbg !47
  %cond113 = trunc i64 %call112 to i1, !dbg !47
  br i1 %cond113, label %then114, label %else115, !dbg !47

merge93:                                          ; preds = %merge116
  br label %merge70, !dbg !46

then96:                                           ; preds = %then91
  %self99 = load i64, ptr %self, align 8, !dbg !45
  %a.ptr100 = inttoptr i64 %self99 to ptr, !dbg !45
  call void @Parser.warn_unsupported_annotations(ptr %a.ptr100, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !45
  br label %merge98, !dbg !45

else97:                                           ; preds = %then91
  br label %merge98, !dbg !45

merge98:                                          ; preds = %else97, %then96
  %ifval101 = phi i64 [ 0, %then96 ], [ 0, %else97 ], !dbg !45
  %self102 = load i64, ptr %self, align 8, !dbg !47
  %is_pub103 = load i64, ptr %is_pub, align 8, !dbg !47
  %a.ptr104 = inttoptr i64 %self102 to ptr, !dbg !47
  %a.i1105 = trunc i64 %is_pub103 to i1, !dbg !47
  %call106 = call i64 @Parser.parse_enum_decl(ptr %a.ptr104, i1 %a.i1105), !dbg !47
  %enum.ptr107 = call ptr @Decl.Enum(i64 %call106), !dbg !47
  %enum.i64108 = ptrtoint ptr %enum.ptr107 to i64, !dbg !47
  %ret.ptr109 = inttoptr i64 %enum.i64108 to ptr, !dbg !47
  ret ptr %ret.ptr109, !dbg !47

then114:                                          ; preds = %else92
  %has_annotations117 = load i64, ptr %has_annotations, align 8, !dbg !47
  %cond118 = trunc i64 %has_annotations117 to i1, !dbg !47
  br i1 %cond118, label %then119, label %else120, !dbg !47

else115:                                          ; preds = %else92
  %self130 = load i64, ptr %self, align 8, !dbg !48
  %etag131 = call i64 @TokenKind.KwTrait(), !dbg !48
  %call132 = call i64 @Parser.check(i64 %self130, i64 %etag131), !dbg !48
  %cond133 = trunc i64 %call132 to i1, !dbg !48
  br i1 %cond133, label %then134, label %else135, !dbg !48

merge116:                                         ; preds = %merge136
  br label %merge93, !dbg !46

then119:                                          ; preds = %then114
  %self122 = load i64, ptr %self, align 8, !dbg !47
  %a.ptr123 = inttoptr i64 %self122 to ptr, !dbg !47
  call void @Parser.warn_unsupported_annotations(ptr %a.ptr123, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !47
  br label %merge121, !dbg !47

else120:                                          ; preds = %then114
  br label %merge121, !dbg !47

merge121:                                         ; preds = %else120, %then119
  %ifval124 = phi i64 [ 0, %then119 ], [ 0, %else120 ], !dbg !47
  %self125 = load i64, ptr %self, align 8, !dbg !48
  %call126 = call i64 @Parser.parse_impl_decl(i64 %self125), !dbg !48
  %enum.ptr127 = call ptr @Decl.Impl(i64 %call126), !dbg !48
  %enum.i64128 = ptrtoint ptr %enum.ptr127 to i64, !dbg !48
  %ret.ptr129 = inttoptr i64 %enum.i64128 to ptr, !dbg !48
  ret ptr %ret.ptr129, !dbg !48

then134:                                          ; preds = %else115
  %has_annotations137 = load i64, ptr %has_annotations, align 8, !dbg !48
  %cond138 = trunc i64 %has_annotations137 to i1, !dbg !48
  br i1 %cond138, label %then139, label %else140, !dbg !48

else135:                                          ; preds = %else115
  %self151 = load i64, ptr %self, align 8, !dbg !49
  %etag152 = call i64 @TokenKind.KwUse(), !dbg !49
  %call153 = call i64 @Parser.check(i64 %self151, i64 %etag152), !dbg !49
  %cond154 = trunc i64 %call153 to i1, !dbg !49
  br i1 %cond154, label %then155, label %else156, !dbg !49

merge136:                                         ; preds = %merge157
  br label %merge116, !dbg !46

then139:                                          ; preds = %then134
  %self142 = load i64, ptr %self, align 8, !dbg !48
  %a.ptr143 = inttoptr i64 %self142 to ptr, !dbg !48
  call void @Parser.warn_unsupported_annotations(ptr %a.ptr143, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !48
  br label %merge141, !dbg !48

else140:                                          ; preds = %then134
  br label %merge141, !dbg !48

merge141:                                         ; preds = %else140, %then139
  %ifval144 = phi i64 [ 0, %then139 ], [ 0, %else140 ], !dbg !48
  %self145 = load i64, ptr %self, align 8, !dbg !49
  %is_pub146 = load i64, ptr %is_pub, align 8, !dbg !49
  %call147 = call i64 @Parser.parse_trait_decl(i64 %self145, i64 %is_pub146), !dbg !49
  %enum.ptr148 = call ptr @Decl.Trait(i64 %call147), !dbg !49
  %enum.i64149 = ptrtoint ptr %enum.ptr148 to i64, !dbg !49
  %ret.ptr150 = inttoptr i64 %enum.i64149 to ptr, !dbg !49
  ret ptr %ret.ptr150, !dbg !49

then155:                                          ; preds = %else135
  %has_annotations158 = load i64, ptr %has_annotations, align 8, !dbg !49
  %cond159 = trunc i64 %has_annotations158 to i1, !dbg !49
  br i1 %cond159, label %then160, label %else161, !dbg !49

else156:                                          ; preds = %else135
  %self171 = load i64, ptr %self, align 8, !dbg !50
  %etag172 = call i64 @TokenKind.KwTest(), !dbg !50
  %call173 = call i64 @Parser.check(i64 %self171, i64 %etag172), !dbg !50
  %cond174 = trunc i64 %call173 to i1, !dbg !50
  br i1 %cond174, label %then175, label %else176, !dbg !50

merge157:                                         ; preds = %merge177
  br label %merge136, !dbg !46

then160:                                          ; preds = %then155
  %self163 = load i64, ptr %self, align 8, !dbg !49
  %a.ptr164 = inttoptr i64 %self163 to ptr, !dbg !49
  call void @Parser.warn_unsupported_annotations(ptr %a.ptr164, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !49
  br label %merge162, !dbg !49

else161:                                          ; preds = %then155
  br label %merge162, !dbg !49

merge162:                                         ; preds = %else161, %then160
  %ifval165 = phi i64 [ 0, %then160 ], [ 0, %else161 ], !dbg !49
  %self166 = load i64, ptr %self, align 8, !dbg !50
  %call167 = call i64 @Parser.parse_use_decl(i64 %self166), !dbg !50
  %enum.ptr168 = call ptr @Decl.Use(i64 %call167), !dbg !50
  %enum.i64169 = ptrtoint ptr %enum.ptr168 to i64, !dbg !50
  %ret.ptr170 = inttoptr i64 %enum.i64169 to ptr, !dbg !50
  ret ptr %ret.ptr170, !dbg !50

then175:                                          ; preds = %else156
  %has_annotations178 = load i64, ptr %has_annotations, align 8, !dbg !50
  %cond179 = trunc i64 %has_annotations178 to i1, !dbg !50
  br i1 %cond179, label %then180, label %else181, !dbg !50

else176:                                          ; preds = %else156
  %self191 = load i64, ptr %self, align 8, !dbg !51
  %etag192 = call i64 @TokenKind.KwType(), !dbg !51
  %call193 = call i64 @Parser.check(i64 %self191, i64 %etag192), !dbg !51
  %cond194 = trunc i64 %call193 to i1, !dbg !51
  br i1 %cond194, label %then195, label %else196, !dbg !51

merge177:                                         ; preds = %merge197
  br label %merge157, !dbg !46

then180:                                          ; preds = %then175
  %self183 = load i64, ptr %self, align 8, !dbg !50
  %a.ptr184 = inttoptr i64 %self183 to ptr, !dbg !50
  call void @Parser.warn_unsupported_annotations(ptr %a.ptr184, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !50
  br label %merge182, !dbg !50

else181:                                          ; preds = %then175
  br label %merge182, !dbg !50

merge182:                                         ; preds = %else181, %then180
  %ifval185 = phi i64 [ 0, %then180 ], [ 0, %else181 ], !dbg !50
  %self186 = load i64, ptr %self, align 8, !dbg !51
  %call187 = call i64 @Parser.parse_test_decl(i64 %self186), !dbg !51
  %enum.ptr188 = call ptr @Decl.Test(i64 %call187), !dbg !51
  %enum.i64189 = ptrtoint ptr %enum.ptr188 to i64, !dbg !51
  %ret.ptr190 = inttoptr i64 %enum.i64189 to ptr, !dbg !51
  ret ptr %ret.ptr190, !dbg !51

then195:                                          ; preds = %else176
  %has_annotations198 = load i64, ptr %has_annotations, align 8, !dbg !51
  %cond199 = trunc i64 %has_annotations198 to i1, !dbg !51
  br i1 %cond199, label %then200, label %else201, !dbg !51

else196:                                          ; preds = %else176
  %self212 = load i64, ptr %self, align 8, !dbg !52
  %etag213 = call i64 @TokenKind.KwConst(), !dbg !52
  %call214 = call i64 @Parser.check(i64 %self212, i64 %etag213), !dbg !52
  %cond215 = trunc i64 %call214 to i1, !dbg !52
  br i1 %cond215, label %then216, label %else217, !dbg !52

merge197:                                         ; preds = %merge218
  br label %merge177, !dbg !46

then200:                                          ; preds = %then195
  %self203 = load i64, ptr %self, align 8, !dbg !51
  %a.ptr204 = inttoptr i64 %self203 to ptr, !dbg !51
  call void @Parser.warn_unsupported_annotations(ptr %a.ptr204, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !51
  br label %merge202, !dbg !51

else201:                                          ; preds = %then195
  br label %merge202, !dbg !51

merge202:                                         ; preds = %else201, %then200
  %ifval205 = phi i64 [ 0, %then200 ], [ 0, %else201 ], !dbg !51
  %self206 = load i64, ptr %self, align 8, !dbg !52
  %is_pub207 = load i64, ptr %is_pub, align 8, !dbg !52
  %call208 = call i64 @Parser.parse_type_alias(i64 %self206, i64 %is_pub207), !dbg !52
  %enum.ptr209 = call ptr @Decl.TypeAlias(i64 %call208), !dbg !52
  %enum.i64210 = ptrtoint ptr %enum.ptr209 to i64, !dbg !52
  %ret.ptr211 = inttoptr i64 %enum.i64210 to ptr, !dbg !52
  ret ptr %ret.ptr211, !dbg !52

then216:                                          ; preds = %else196
  %has_annotations219 = load i64, ptr %has_annotations, align 8, !dbg !52
  %cond220 = trunc i64 %has_annotations219 to i1, !dbg !52
  br i1 %cond220, label %then221, label %else222, !dbg !52

else217:                                          ; preds = %else196
  %self233 = load i64, ptr %self, align 8, !dbg !53
  %etag234 = call i64 @TokenKind.KwVar(), !dbg !53
  %call235 = call i64 @Parser.check(i64 %self233, i64 %etag234), !dbg !53
  %cond236 = trunc i64 %call235 to i1, !dbg !53
  br i1 %cond236, label %then237, label %else238, !dbg !53

merge218:                                         ; preds = %merge239
  br label %merge197, !dbg !46

then221:                                          ; preds = %then216
  %self224 = load i64, ptr %self, align 8, !dbg !52
  %a.ptr225 = inttoptr i64 %self224 to ptr, !dbg !52
  call void @Parser.warn_unsupported_annotations(ptr %a.ptr225, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !52
  br label %merge223, !dbg !52

else222:                                          ; preds = %then216
  br label %merge223, !dbg !52

merge223:                                         ; preds = %else222, %then221
  %ifval226 = phi i64 [ 0, %then221 ], [ 0, %else222 ], !dbg !52
  %self227 = load i64, ptr %self, align 8, !dbg !53
  %is_pub228 = load i64, ptr %is_pub, align 8, !dbg !53
  %call229 = call i64 @Parser.parse_module_const(i64 %self227, i64 %is_pub228), !dbg !53
  %enum.ptr230 = call ptr @Decl.Const(i64 %call229), !dbg !53
  %enum.i64231 = ptrtoint ptr %enum.ptr230 to i64, !dbg !53
  %ret.ptr232 = inttoptr i64 %enum.i64231 to ptr, !dbg !53
  ret ptr %ret.ptr232, !dbg !53

then237:                                          ; preds = %else217
  %has_annotations240 = load i64, ptr %has_annotations, align 8, !dbg !53
  %cond241 = trunc i64 %has_annotations240 to i1, !dbg !53
  br i1 %cond241, label %then242, label %else243, !dbg !53

else238:                                          ; preds = %else217
  br label %merge239, !dbg !46

merge239:                                         ; preds = %else238
  br label %merge218, !dbg !46

then242:                                          ; preds = %then237
  %self245 = load i64, ptr %self, align 8, !dbg !53
  %a.ptr246 = inttoptr i64 %self245 to ptr, !dbg !53
  call void @Parser.warn_unsupported_annotations(ptr %a.ptr246, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !53
  br label %merge244, !dbg !53

else243:                                          ; preds = %then237
  br label %merge244, !dbg !53

merge244:                                         ; preds = %else243, %then242
  %ifval247 = phi i64 [ 0, %then242 ], [ 0, %else243 ], !dbg !53
  %self248 = load i64, ptr %self, align 8, !dbg !46
  %is_pub249 = load i64, ptr %is_pub, align 8, !dbg !46
  %call250 = call i64 @Parser.parse_module_var(i64 %self248, i64 %is_pub249), !dbg !46
  %enum.ptr251 = call ptr @Decl.Var(i64 %call250), !dbg !46
  %enum.i64252 = ptrtoint ptr %enum.ptr251 to i64, !dbg !46
  %ret.ptr253 = inttoptr i64 %enum.i64252 to ptr, !dbg !46
  ret ptr %ret.ptr253, !dbg !46

then265:                                          ; preds = %merge54
  %self268 = load i64, ptr %self, align 8, !dbg !44
  %call269 = call i64 @Parser.advance(i64 %self268), !dbg !44
  br label %merge267, !dbg !44

else266:                                          ; preds = %merge54
  br label %merge267, !dbg !44

merge267:                                         ; preds = %else266, %then265
  %ifval270 = phi i64 [ %call269, %then265 ], [ 0, %else266 ], !dbg !44
  %self271 = load i64, ptr %self, align 8, !dbg !54
  %a.ptr272 = inttoptr i64 %self271 to ptr, !dbg !54
  %a.ptr273 = inttoptr i64 %call to ptr, !dbg !54
  %call274 = call i64 @Parser.empty_use_decl(ptr %a.ptr272, ptr %a.ptr273), !dbg !54
  %enum.ptr275 = call ptr @Decl.Use(i64 %call274), !dbg !54
  %enum.i64276 = ptrtoint ptr %enum.ptr275 to i64, !dbg !54
  %ret.ptr277 = inttoptr i64 %enum.i64276 to ptr, !dbg !54
  ret ptr %ret.ptr277, !dbg !54
}

declare i64 @TokenKind.At()

define ptr @Parser.parse_simple_annotation(ptr %0) !dbg !55 {
entry:
  %self = alloca ptr, align 8, !dbg !54
  store ptr %0, ptr %self, align 8, !dbg !54
  %self1 = load i64, ptr %self, align 8, !dbg !59
  %etag = call i64 @TokenKind.At(), !dbg !59
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !59
  %at_pos = alloca i64, align 8, !dbg !59
  store i64 %call, ptr %at_pos, align 8, !dbg !59
    #dbg_declare(ptr %at_pos, !57, !DIExpression(), !60)
  %self2 = load i64, ptr %self, align 8, !dbg !59
  %etag3 = call i64 @TokenKind.Ident(), !dbg !59
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !59
  %not.cmp = icmp eq i64 %call4, 0, !dbg !59
  %not = zext i1 %not.cmp to i64, !dbg !59
  %cond = trunc i64 %not to i1, !dbg !59
  br i1 %cond, label %then, label %else, !dbg !59

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !59
  %call6 = call i64 @Parser.error(i64 %self5, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !59
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !61

else:                                             ; preds = %entry
  br label %merge, !dbg !61

merge:                                            ; preds = %else
  %self7 = load i64, ptr %self, align 8, !dbg !62
  %call8 = call i64 @Parser.advance_lexeme(i64 %self7), !dbg !62
  %name = alloca i64, align 8, !dbg !62
  store i64 %call8, ptr %name, align 8, !dbg !62
    #dbg_declare(ptr %name, !58, !DIExpression(), !63)
  %a.ptr = inttoptr i64 %call8 to ptr, !dbg !62
  %call9 = call i64 @str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !62
  %eq = icmp eq i64 %call9, 1, !dbg !62
  %eq.i64 = zext i1 %eq to i64, !dbg !62
  %cond10 = trunc i64 %eq.i64 to i1, !dbg !62
  br i1 %cond10, label %then11, label %else12, !dbg !62

then11:                                           ; preds = %merge
  %ret.ptr = inttoptr i64 %call8 to ptr, !dbg !64
  ret ptr %ret.ptr, !dbg !64

else12:                                           ; preds = %merge
  br label %merge13, !dbg !64

merge13:                                          ; preds = %else12
  %a.ptr14 = inttoptr i64 %call8 to ptr, !dbg !64
  %call15 = call i64 @str_eq(ptr %a.ptr14, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !64
  %eq16 = icmp eq i64 %call15, 0, !dbg !64
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !64
  %cond18 = trunc i64 %eq.i6417 to i1, !dbg !64
  br i1 %cond18, label %then19, label %else20, !dbg !64

then19:                                           ; preds = %merge13
  %a.ptr22 = inttoptr i64 %call8 to ptr, !dbg !64
  %call23 = call i64 @str_eq(ptr %a.ptr22, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !64
  %eq24 = icmp eq i64 %call23, 0, !dbg !64
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !64
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !64
  br i1 %cond26, label %then27, label %else28, !dbg !64

else20:                                           ; preds = %merge13
  br label %merge21, !dbg !64

merge21:                                          ; preds = %else20, %merge29
  %ifval41 = phi i64 [ %ifval40, %merge29 ], [ 0, %else20 ], !dbg !64
  %self42 = load i64, ptr %self, align 8, !dbg !64
  %etag43 = call i64 @TokenKind.LParen(), !dbg !64
  %call44 = call i64 @Parser.check(i64 %self42, i64 %etag43), !dbg !64
  %cond45 = trunc i64 %call44 to i1, !dbg !64
  br i1 %cond45, label %then46, label %else47, !dbg !64

then27:                                           ; preds = %then19
  %a.ptr30 = inttoptr i64 %call8 to ptr, !dbg !64
  %call31 = call i64 @str_eq(ptr %a.ptr30, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !64
  %eq32 = icmp eq i64 %call31, 0, !dbg !64
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !64
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !64
  br i1 %cond34, label %then35, label %else36, !dbg !64

else28:                                           ; preds = %then19
  br label %merge29, !dbg !64

merge29:                                          ; preds = %else28, %merge37
  %ifval40 = phi i64 [ %ifval, %merge37 ], [ 0, %else28 ], !dbg !64
  br label %merge21, !dbg !64

then35:                                           ; preds = %then27
  %self38 = load i64, ptr %self, align 8, !dbg !64
  %call39 = call i64 @Parser.error(i64 %self38, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !64
  br label %merge37, !dbg !64

else36:                                           ; preds = %then27
  br label %merge37, !dbg !64

merge37:                                          ; preds = %else36, %then35
  %ifval = phi i64 [ %call39, %then35 ], [ 0, %else36 ], !dbg !64
  br label %merge29, !dbg !64

then46:                                           ; preds = %merge21
  %self49 = load i64, ptr %self, align 8, !dbg !64
  %call50 = call i64 @Parser.advance(i64 %self49), !dbg !64
  br label %while.cond, !dbg !65

else47:                                           ; preds = %merge21
  br label %merge48, !dbg !65

merge48:                                          ; preds = %else47, %merge69
  %ifval73 = phi i64 [ %ifval72, %merge69 ], [ 0, %else47 ], !dbg !65
  %ret.ptr74 = inttoptr i64 %call8 to ptr, !dbg !66
  ret ptr %ret.ptr74, !dbg !66

while.cond:                                       ; preds = %while.body, %then46
  %self51 = load i64, ptr %self, align 8, !dbg !65
  %etag52 = call i64 @TokenKind.RParen(), !dbg !65
  %call53 = call i64 @Parser.check(i64 %self51, i64 %etag52), !dbg !65
  %not.cmp54 = icmp eq i64 %call53, 0, !dbg !65
  %not55 = zext i1 %not.cmp54 to i64, !dbg !65
  %and.l = trunc i64 %not55 to i1, !dbg !65
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !65

while.body:                                       ; preds = %and.merge
  %self61 = load i64, ptr %self, align 8, !dbg !65
  %call62 = call i64 @Parser.advance(i64 %self61), !dbg !65
  br label %while.cond, !dbg !65

while.end:                                        ; preds = %and.merge
  %self63 = load i64, ptr %self, align 8, !dbg !65
  %etag64 = call i64 @TokenKind.RParen(), !dbg !65
  %call65 = call i64 @Parser.check(i64 %self63, i64 %etag64), !dbg !65
  %cond66 = trunc i64 %call65 to i1, !dbg !65
  br i1 %cond66, label %then67, label %else68, !dbg !65

and.rhs:                                          ; preds = %while.cond
  %self56 = load i64, ptr %self, align 8, !dbg !65
  %call57 = call i64 @Parser.at_end(i64 %self56), !dbg !65
  %not.cmp58 = icmp eq i64 %call57, 0, !dbg !65
  %not59 = zext i1 %not.cmp58 to i64, !dbg !65
  %and.r = trunc i64 %not59 to i1, !dbg !65
  br label %and.merge, !dbg !65

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not59, %and.rhs ], !dbg !65
  %cond60 = trunc i64 %and to i1, !dbg !65
  br i1 %cond60, label %while.body, label %while.end, !dbg !65

then67:                                           ; preds = %while.end
  %self70 = load i64, ptr %self, align 8, !dbg !65
  %call71 = call i64 @Parser.advance(i64 %self70), !dbg !65
  br label %merge69, !dbg !65

else68:                                           ; preds = %while.end
  br label %merge69, !dbg !65

merge69:                                          ; preds = %else68, %then67
  %ifval72 = phi i64 [ %call71, %then67 ], [ 0, %else68 ], !dbg !65
  br label %merge48, !dbg !65
}

declare i64 @Decl.Feature(i64)

define i64 @Parser.parse_feature_decl(ptr %0, i64 %1) !dbg !67 {
entry:
  %self = alloca ptr, align 8, !dbg !66
  store ptr %0, ptr %self, align 8, !dbg !66
  %pos = alloca i64, align 8, !dbg !66
  store i64 %1, ptr %pos, align 8, !dbg !66
  %self1 = load i64, ptr %self, align 8, !dbg !66
  %etag = call i64 @TokenKind.LParen(), !dbg !66
  %call = call i64 @Parser.expect(i64 %self1, i64 %etag), !dbg !66
  %feat_name = alloca ptr, align 8, !dbg !74
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), ptr %feat_name, align 8, !dbg !74
    #dbg_declare(ptr %feat_name, !69, !DIExpression(), !75)
  %self2 = load i64, ptr %self, align 8, !dbg !74
  %etag3 = call i64 @TokenKind.StringLit(), !dbg !74
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !74
  %cond = trunc i64 %call4 to i1, !dbg !74
  br i1 %cond, label %then, label %else, !dbg !74

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !76
  %a.ptr = inttoptr i64 %self5 to ptr, !dbg !76
  %call6 = call ptr @Parser.parse_string_content(ptr %a.ptr), !dbg !76
  %r.i64 = ptrtoint ptr %call6 to i64, !dbg !76
  store i64 %r.i64, ptr %feat_name, align 8, !dbg !76
  br label %merge, !dbg !76

else:                                             ; preds = %entry
  %self7 = load i64, ptr %self, align 8, !dbg !76
  %self8 = load i64, ptr %self, align 8, !dbg !76
  %call9 = call i64 @Parser.cur_pos(i64 %self8), !dbg !76
  %call10 = call i64 @Parser.error(i64 %self7, i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !76
  br label %merge, !dbg !76

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %r.i64, %then ], [ %call10, %else ], !dbg !76
  %default_val = alloca i64, align 8, !dbg !77
  store i64 0, ptr %default_val, align 8, !dbg !77
    #dbg_declare(ptr %default_val, !70, !DIExpression(), !78)
  %description = alloca ptr, align 8, !dbg !79
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %description, align 8, !dbg !79
    #dbg_declare(ptr %description, !71, !DIExpression(), !80)
  %requires = alloca i64, align 8, !dbg !81
  %call11 = call i64 @List.new(), !dbg !81
  store i64 %call11, ptr %requires, align 8, !dbg !81
    #dbg_declare(ptr %requires, !72, !DIExpression(), !82)
  br label %while.cond, !dbg !83

while.cond:                                       ; preds = %merge53, %merge
  %self12 = load i64, ptr %self, align 8, !dbg !83
  %etag13 = call i64 @TokenKind.Comma(), !dbg !83
  %call14 = call i64 @Parser.check(i64 %self12, i64 %etag13), !dbg !83
  %and.l = trunc i64 %call14 to i1, !dbg !83
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !83

while.body:                                       ; preds = %and.merge
  %self18 = load i64, ptr %self, align 8, !dbg !83
  %call19 = call i64 @Parser.advance(i64 %self18), !dbg !83
  %self20 = load i64, ptr %self, align 8, !dbg !83
  %etag21 = call i64 @TokenKind.RParen(), !dbg !83
  %call22 = call i64 @Parser.check(i64 %self20, i64 %etag21), !dbg !83
  %cond23 = trunc i64 %call22 to i1, !dbg !83
  br i1 %cond23, label %then24, label %else25, !dbg !83

while.end:                                        ; preds = %then34, %then24, %and.merge
  %self170 = load i64, ptr %self, align 8, !dbg !84
  %etag171 = call i64 @TokenKind.RParen(), !dbg !84
  %call172 = call i64 @Parser.expect(i64 %self170, i64 %etag171), !dbg !84
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !85
  %pos173 = load i64, ptr %pos, align 8, !dbg !85
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !85
  store i64 %pos173, ptr %field, align 8, !dbg !85
  %feat_name174 = load ptr, ptr %feat_name, align 8, !dbg !85
  %v.i64 = ptrtoint ptr %feat_name174 to i64, !dbg !85
  %field175 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !85
  store i64 %v.i64, ptr %field175, align 8, !dbg !85
  %default_val176 = load i64, ptr %default_val, align 8, !dbg !85
  %field177 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !85
  store i64 %default_val176, ptr %field177, align 8, !dbg !85
  %description178 = load ptr, ptr %description, align 8, !dbg !85
  %v.i64179 = ptrtoint ptr %description178 to i64, !dbg !85
  %field180 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !85
  store i64 %v.i64179, ptr %field180, align 8, !dbg !85
  %requires181 = load i64, ptr %requires, align 8, !dbg !85
  %field182 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !85
  store i64 %requires181, ptr %field182, align 8, !dbg !85
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !85
  ret i64 %struct.i64, !dbg !85

and.rhs:                                          ; preds = %while.cond
  %self15 = load i64, ptr %self, align 8, !dbg !83
  %call16 = call i64 @Parser.at_end(i64 %self15), !dbg !83
  %not.cmp = icmp eq i64 %call16, 0, !dbg !83
  %not = zext i1 %not.cmp to i64, !dbg !83
  %and.r = trunc i64 %not to i1, !dbg !83
  br label %and.merge, !dbg !83

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not, %and.rhs ], !dbg !83
  %cond17 = trunc i64 %and to i1, !dbg !83
  br i1 %cond17, label %while.body, label %while.end, !dbg !83

then24:                                           ; preds = %while.body
  br label %while.end, !dbg !86

else25:                                           ; preds = %while.body
  br label %merge26, !dbg !86

merge26:                                          ; preds = %else25, %post.break
  %ifval27 = phi i64 [ 0, %post.break ], [ 0, %else25 ], !dbg !86
  %self28 = load i64, ptr %self, align 8, !dbg !86
  %etag29 = call i64 @TokenKind.Ident(), !dbg !86
  %call30 = call i64 @Parser.check(i64 %self28, i64 %etag29), !dbg !86
  %not.cmp31 = icmp eq i64 %call30, 0, !dbg !86
  %not32 = zext i1 %not.cmp31 to i64, !dbg !86
  %cond33 = trunc i64 %not32 to i1, !dbg !86
  br i1 %cond33, label %then34, label %else35, !dbg !86

post.break:                                       ; No predecessors!
  br label %merge26, !dbg !86

then34:                                           ; preds = %merge26
  %self37 = load i64, ptr %self, align 8, !dbg !86
  %self38 = load i64, ptr %self, align 8, !dbg !86
  %call39 = call i64 @Parser.cur_pos(i64 %self38), !dbg !86
  %call40 = call i64 @Parser.error(i64 %self37, i64 %call39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !86
  br label %while.end, !dbg !87

else35:                                           ; preds = %merge26
  br label %merge36, !dbg !87

merge36:                                          ; preds = %else35, %post.break41
  %ifval42 = phi i64 [ 0, %post.break41 ], [ 0, %else35 ], !dbg !87
  %self43 = load i64, ptr %self, align 8, !dbg !88
  %call44 = call i64 @Parser.advance_lexeme(i64 %self43), !dbg !88
  %key = alloca i64, align 8, !dbg !88
  store i64 %call44, ptr %key, align 8, !dbg !88
    #dbg_declare(ptr %key, !73, !DIExpression(), !89)
  %self45 = load i64, ptr %self, align 8, !dbg !88
  %etag46 = call i64 @TokenKind.Assign(), !dbg !88
  %call47 = call i64 @Parser.expect(i64 %self45, i64 %etag46), !dbg !88
  %a.ptr48 = inttoptr i64 %call44 to ptr, !dbg !88
  %call49 = call i64 @str_eq(ptr %a.ptr48, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !88
  %eq = icmp eq i64 %call49, 1, !dbg !88
  %eq.i64 = zext i1 %eq to i64, !dbg !88
  %cond50 = trunc i64 %eq.i64 to i1, !dbg !88
  br i1 %cond50, label %then51, label %else52, !dbg !88

post.break41:                                     ; No predecessors!
  br label %merge36, !dbg !87

then51:                                           ; preds = %merge36
  %self54 = load i64, ptr %self, align 8, !dbg !88
  %etag55 = call i64 @TokenKind.KwTrue(), !dbg !88
  %call56 = call i64 @Parser.check(i64 %self54, i64 %etag55), !dbg !88
  %cond57 = trunc i64 %call56 to i1, !dbg !88
  br i1 %cond57, label %then58, label %else59, !dbg !88

else52:                                           ; preds = %merge36
  %a.ptr78 = inttoptr i64 %call44 to ptr, !dbg !90
  %call79 = call i64 @str_eq(ptr %a.ptr78, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr)), !dbg !90
  %eq80 = icmp eq i64 %call79, 1, !dbg !90
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !90
  %cond82 = trunc i64 %eq.i6481 to i1, !dbg !90
  br i1 %cond82, label %then83, label %else84, !dbg !90

merge53:                                          ; preds = %merge85, %merge60
  %ifval169 = phi i64 [ %ifval77, %merge60 ], [ %ifval168, %merge85 ], !dbg !84
  br label %while.cond, !dbg !84

then58:                                           ; preds = %then51
  store i64 1, ptr %default_val, align 8, !dbg !91
  %self61 = load i64, ptr %self, align 8, !dbg !91
  %call62 = call i64 @Parser.advance(i64 %self61), !dbg !91
  br label %merge60, !dbg !91

else59:                                           ; preds = %then51
  %self63 = load i64, ptr %self, align 8, !dbg !91
  %etag64 = call i64 @TokenKind.KwFalse(), !dbg !91
  %call65 = call i64 @Parser.check(i64 %self63, i64 %etag64), !dbg !91
  %cond66 = trunc i64 %call65 to i1, !dbg !91
  br i1 %cond66, label %then67, label %else68, !dbg !91

merge60:                                          ; preds = %merge69, %then58
  %ifval77 = phi i64 [ %call62, %then58 ], [ %ifval76, %merge69 ], !dbg !90
  br label %merge53, !dbg !90

then67:                                           ; preds = %else59
  store i64 0, ptr %default_val, align 8, !dbg !90
  %self70 = load i64, ptr %self, align 8, !dbg !90
  %call71 = call i64 @Parser.advance(i64 %self70), !dbg !90
  br label %merge69, !dbg !90

else68:                                           ; preds = %else59
  %self72 = load i64, ptr %self, align 8, !dbg !90
  %self73 = load i64, ptr %self, align 8, !dbg !90
  %call74 = call i64 @Parser.cur_pos(i64 %self73), !dbg !90
  %call75 = call i64 @Parser.error(i64 %self72, i64 %call74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !90
  br label %merge69, !dbg !90

merge69:                                          ; preds = %else68, %then67
  %ifval76 = phi i64 [ %call71, %then67 ], [ %call75, %else68 ], !dbg !90
  br label %merge60, !dbg !90

then83:                                           ; preds = %else52
  %self86 = load i64, ptr %self, align 8, !dbg !90
  %etag87 = call i64 @TokenKind.StringLit(), !dbg !90
  %call88 = call i64 @Parser.check(i64 %self86, i64 %etag87), !dbg !90
  %cond89 = trunc i64 %call88 to i1, !dbg !90
  br i1 %cond89, label %then90, label %else91, !dbg !90

else84:                                           ; preds = %else52
  %a.ptr102 = inttoptr i64 %call44 to ptr, !dbg !92
  %call103 = call i64 @str_eq(ptr %a.ptr102, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !92
  %eq104 = icmp eq i64 %call103, 1, !dbg !92
  %eq.i64105 = zext i1 %eq104 to i64, !dbg !92
  %cond106 = trunc i64 %eq.i64105 to i1, !dbg !92
  br i1 %cond106, label %then107, label %else108, !dbg !92

merge85:                                          ; preds = %merge109, %merge92
  %ifval168 = phi i64 [ %ifval101, %merge92 ], [ %ifval167, %merge109 ], !dbg !84
  br label %merge53, !dbg !84

then90:                                           ; preds = %then83
  %self93 = load i64, ptr %self, align 8, !dbg !92
  %a.ptr94 = inttoptr i64 %self93 to ptr, !dbg !92
  %call95 = call ptr @Parser.parse_string_content(ptr %a.ptr94), !dbg !92
  %r.i6496 = ptrtoint ptr %call95 to i64, !dbg !92
  store i64 %r.i6496, ptr %description, align 8, !dbg !92
  br label %merge92, !dbg !92

else91:                                           ; preds = %then83
  %self97 = load i64, ptr %self, align 8, !dbg !92
  %self98 = load i64, ptr %self, align 8, !dbg !92
  %call99 = call i64 @Parser.cur_pos(i64 %self98), !dbg !92
  %call100 = call i64 @Parser.error(i64 %self97, i64 %call99, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !92
  br label %merge92, !dbg !92

merge92:                                          ; preds = %else91, %then90
  %ifval101 = phi i64 [ %r.i6496, %then90 ], [ %call100, %else91 ], !dbg !92
  br label %merge85, !dbg !92

then107:                                          ; preds = %else84
  %self110 = load i64, ptr %self, align 8, !dbg !92
  %etag111 = call i64 @TokenKind.LBracket(), !dbg !92
  %call112 = call i64 @Parser.expect(i64 %self110, i64 %etag111), !dbg !92
  br label %while.cond113, !dbg !93

else108:                                          ; preds = %else84
  %self163 = load i64, ptr %self, align 8, !dbg !84
  %self164 = load i64, ptr %self, align 8, !dbg !84
  %call165 = call i64 @Parser.cur_pos(i64 %self164), !dbg !84
  %istr = call ptr @__vela_i64_to_string(i64 %call44), !dbg !84
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !84
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !84
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !84
  %call166 = call i64 @Parser.error(i64 %self163, i64 %call165, i64 %concat.i64), !dbg !84
  br label %merge109, !dbg !84

merge109:                                         ; preds = %else108, %while.end115
  %ifval167 = phi i64 [ %call162, %while.end115 ], [ %call166, %else108 ], !dbg !84
  br label %merge85, !dbg !84

while.cond113:                                    ; preds = %merge156, %then107
  %self116 = load i64, ptr %self, align 8, !dbg !93
  %etag117 = call i64 @TokenKind.RBracket(), !dbg !93
  %call118 = call i64 @Parser.check(i64 %self116, i64 %etag117), !dbg !93
  %not.cmp119 = icmp eq i64 %call118, 0, !dbg !93
  %not120 = zext i1 %not.cmp119 to i64, !dbg !93
  %and.l121 = trunc i64 %not120 to i1, !dbg !93
  br i1 %and.l121, label %and.rhs122, label %and.merge123, !dbg !93

while.body114:                                    ; preds = %and.merge123
  %self131 = load i64, ptr %self, align 8, !dbg !93
  %etag132 = call i64 @TokenKind.StringLit(), !dbg !93
  %call133 = call i64 @Parser.check(i64 %self131, i64 %etag132), !dbg !93
  %cond134 = trunc i64 %call133 to i1, !dbg !93
  br i1 %cond134, label %then135, label %else136, !dbg !93

while.end115:                                     ; preds = %else136, %and.merge123
  %self160 = load i64, ptr %self, align 8, !dbg !84
  %etag161 = call i64 @TokenKind.RBracket(), !dbg !84
  %call162 = call i64 @Parser.expect(i64 %self160, i64 %etag161), !dbg !84
  br label %merge109, !dbg !84

and.rhs122:                                       ; preds = %while.cond113
  %self124 = load i64, ptr %self, align 8, !dbg !93
  %call125 = call i64 @Parser.at_end(i64 %self124), !dbg !93
  %not.cmp126 = icmp eq i64 %call125, 0, !dbg !93
  %not127 = zext i1 %not.cmp126 to i64, !dbg !93
  %and.r128 = trunc i64 %not127 to i1, !dbg !93
  br label %and.merge123, !dbg !93

and.merge123:                                     ; preds = %and.rhs122, %while.cond113
  %and129 = phi i64 [ 0, %while.cond113 ], [ %not127, %and.rhs122 ], !dbg !93
  %cond130 = trunc i64 %and129 to i1, !dbg !93
  br i1 %cond130, label %while.body114, label %while.end115, !dbg !93

then135:                                          ; preds = %while.body114
  %requires138 = load i64, ptr %requires, align 8, !dbg !93
  %self139 = load i64, ptr %self, align 8, !dbg !93
  %a.ptr140 = inttoptr i64 %self139 to ptr, !dbg !93
  %call141 = call ptr @Parser.parse_string_content(ptr %a.ptr140), !dbg !93
  %r.i64142 = ptrtoint ptr %call141 to i64, !dbg !93
  %call143 = call i64 @List.push(i64 %requires138, i64 %r.i64142), !dbg !93
  br label %merge137, !dbg !93

else136:                                          ; preds = %while.body114
  %self144 = load i64, ptr %self, align 8, !dbg !93
  %self145 = load i64, ptr %self, align 8, !dbg !93
  %call146 = call i64 @Parser.cur_pos(i64 %self145), !dbg !93
  %call147 = call i64 @Parser.error(i64 %self144, i64 %call146, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !93
  br label %while.end115, !dbg !84

merge137:                                         ; preds = %post.break148, %then135
  %ifval149 = phi i64 [ %call143, %then135 ], [ 0, %post.break148 ], !dbg !84
  %self150 = load i64, ptr %self, align 8, !dbg !84
  %etag151 = call i64 @TokenKind.Comma(), !dbg !84
  %call152 = call i64 @Parser.check(i64 %self150, i64 %etag151), !dbg !84
  %cond153 = trunc i64 %call152 to i1, !dbg !84
  br i1 %cond153, label %then154, label %else155, !dbg !84

post.break148:                                    ; No predecessors!
  br label %merge137, !dbg !84

then154:                                          ; preds = %merge137
  %self157 = load i64, ptr %self, align 8, !dbg !84
  %call158 = call i64 @Parser.advance(i64 %self157), !dbg !84
  br label %merge156, !dbg !84

else155:                                          ; preds = %merge137
  br label %merge156, !dbg !84

merge156:                                         ; preds = %else155, %then154
  %ifval159 = phi i64 [ %call158, %then154 ], [ 0, %else155 ], !dbg !84
  br label %while.cond113, !dbg !84
}

declare i64 @List.push(i64, i64)

declare i64 @Parser.__field_get_pending_annotations(i64)

declare i64 @Parser.skip_newlines(i64)

declare i64 @TokenKind.KwPub()

declare i64 @Option.None()

declare i64 @Parser.is_effect_ident(i64)

declare i64 @Parser.peek_kind(i64)

declare i64 @TokenKind.KwFn()

declare i64 @Option.Some()

declare i64 @Decl.Fn(i64)

define i64 @Parser.parse_fn_decl(ptr %0, i1 %1, ptr %2) !dbg !94 {
entry:
  %self = alloca ptr, align 8, !dbg !85
  store ptr %0, ptr %self, align 8, !dbg !85
  %is_pub = alloca i64, align 8, !dbg !85
  %p.i64 = zext i1 %1 to i64, !dbg !85
  store i64 %p.i64, ptr %is_pub, align 8, !dbg !85
  %effect = alloca i64, align 8, !dbg !85
  store ptr %2, ptr %effect, align 8, !dbg !85
  %self1 = load i64, ptr %self, align 8, !dbg !107
  %etag = call i64 @TokenKind.KwFn(), !dbg !107
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !107
  %fn_pos = alloca i64, align 8, !dbg !107
  store i64 %call, ptr %fn_pos, align 8, !dbg !107
    #dbg_declare(ptr %fn_pos, !96, !DIExpression(), !108)
  %name = alloca ptr, align 8, !dbg !109
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !109
    #dbg_declare(ptr %name, !97, !DIExpression(), !110)
  %self2 = load i64, ptr %self, align 8, !dbg !109
  %etag3 = call i64 @TokenKind.Ident(), !dbg !109
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !109
  %cond = trunc i64 %call4 to i1, !dbg !109
  br i1 %cond, label %then, label %else, !dbg !109

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !111
  %call6 = call i64 @Parser.advance_lexeme(i64 %self5), !dbg !111
  store i64 %call6, ptr %name, align 8, !dbg !111
  br label %merge, !dbg !111

else:                                             ; preds = %entry
  %self7 = load i64, ptr %self, align 8, !dbg !111
  %self8 = load i64, ptr %self, align 8, !dbg !111
  %call9 = call i64 @Parser.cur_pos(i64 %self8), !dbg !111
  %call10 = call i64 @Parser.error(i64 %self7, i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !111
  br label %merge, !dbg !111

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ %call10, %else ], !dbg !111
  %self11 = load i64, ptr %self, align 8, !dbg !112
  %call12 = call i64 @Parser.parse_type_params(i64 %self11), !dbg !112
  %type_params = alloca i64, align 8, !dbg !112
  store i64 %call12, ptr %type_params, align 8, !dbg !112
    #dbg_declare(ptr %type_params, !98, !DIExpression(), !113)
  %params = alloca i64, align 8, !dbg !114
  %call13 = call i64 @List.new(), !dbg !114
  store i64 %call13, ptr %params, align 8, !dbg !114
    #dbg_declare(ptr %params, !99, !DIExpression(), !115)
  %self14 = load i64, ptr %self, align 8, !dbg !114
  %etag15 = call i64 @TokenKind.LParen(), !dbg !114
  %call16 = call i64 @Parser.check(i64 %self14, i64 %etag15), !dbg !114
  %cond17 = trunc i64 %call16 to i1, !dbg !114
  br i1 %cond17, label %then18, label %else19, !dbg !114

then18:                                           ; preds = %merge
  %self21 = load i64, ptr %self, align 8, !dbg !114
  %call22 = call i64 @Parser.advance(i64 %self21), !dbg !114
  %self23 = load i64, ptr %self, align 8, !dbg !116
  %call24 = call i64 @Parser.parse_params(i64 %self23), !dbg !116
  store i64 %call24, ptr %params, align 8, !dbg !116
  br label %merge20, !dbg !116

else19:                                           ; preds = %merge
  %self25 = load i64, ptr %self, align 8, !dbg !116
  %self26 = load i64, ptr %self, align 8, !dbg !116
  %call27 = call i64 @Parser.cur_pos(i64 %self26), !dbg !116
  %call28 = call i64 @Parser.error(i64 %self25, i64 %call27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !116
  %open_steps = alloca i64, align 8, !dbg !117
  store i64 0, ptr %open_steps, align 8, !dbg !117
    #dbg_declare(ptr %open_steps, !100, !DIExpression(), !118)
  br label %while.cond, !dbg !119

merge20:                                          ; preds = %merge81, %then18
  %ifval87 = phi i64 [ %call24, %then18 ], [ %ifval86, %merge81 ], !dbg !120
  %self88 = load i64, ptr %self, align 8, !dbg !120
  %etag89 = call i64 @TokenKind.RParen(), !dbg !120
  %call90 = call i64 @Parser.check(i64 %self88, i64 %etag89), !dbg !120
  %cond91 = trunc i64 %call90 to i1, !dbg !120
  br i1 %cond91, label %then92, label %else93, !dbg !120

while.cond:                                       ; preds = %while.body, %else19
  %self29 = load i64, ptr %self, align 8, !dbg !119
  %call30 = call i64 @Parser.at_end(i64 %self29), !dbg !119
  %not.cmp = icmp eq i64 %call30, 0, !dbg !119
  %not = zext i1 %not.cmp to i64, !dbg !119
  %and.l = trunc i64 %not to i1, !dbg !119
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !119

while.body:                                       ; preds = %and.merge68
  %self73 = load i64, ptr %self, align 8, !dbg !119
  %call74 = call i64 @Parser.advance(i64 %self73), !dbg !119
  %cur = load i64, ptr %open_steps, align 8, !dbg !121
  %addaug = add i64 %cur, 1, !dbg !121
  store i64 %addaug, ptr %open_steps, align 8, !dbg !121
  br label %while.cond, !dbg !121

while.end:                                        ; preds = %and.merge68
  %self75 = load i64, ptr %self, align 8, !dbg !121
  %etag76 = call i64 @TokenKind.LParen(), !dbg !121
  %call77 = call i64 @Parser.check(i64 %self75, i64 %etag76), !dbg !121
  %cond78 = trunc i64 %call77 to i1, !dbg !121
  br i1 %cond78, label %then79, label %else80, !dbg !121

and.rhs:                                          ; preds = %while.cond
  %self31 = load i64, ptr %self, align 8, !dbg !119
  %etag32 = call i64 @TokenKind.LParen(), !dbg !119
  %call33 = call i64 @Parser.check(i64 %self31, i64 %etag32), !dbg !119
  %not.cmp34 = icmp eq i64 %call33, 0, !dbg !119
  %not35 = zext i1 %not.cmp34 to i64, !dbg !119
  %and.r = trunc i64 %not35 to i1, !dbg !119
  br label %and.merge, !dbg !119

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not35, %and.rhs ], !dbg !119
  %and.l36 = trunc i64 %and to i1, !dbg !119
  br i1 %and.l36, label %and.rhs37, label %and.merge38, !dbg !119

and.rhs37:                                        ; preds = %and.merge
  %self39 = load i64, ptr %self, align 8, !dbg !119
  %etag40 = call i64 @TokenKind.LBrace(), !dbg !119
  %call41 = call i64 @Parser.check(i64 %self39, i64 %etag40), !dbg !119
  %not.cmp42 = icmp eq i64 %call41, 0, !dbg !119
  %not43 = zext i1 %not.cmp42 to i64, !dbg !119
  %and.r44 = trunc i64 %not43 to i1, !dbg !119
  br label %and.merge38, !dbg !119

and.merge38:                                      ; preds = %and.rhs37, %and.merge
  %and45 = phi i64 [ 0, %and.merge ], [ %not43, %and.rhs37 ], !dbg !119
  %and.l46 = trunc i64 %and45 to i1, !dbg !119
  br i1 %and.l46, label %and.rhs47, label %and.merge48, !dbg !119

and.rhs47:                                        ; preds = %and.merge38
  %self49 = load i64, ptr %self, align 8, !dbg !119
  %etag50 = call i64 @TokenKind.Newline(), !dbg !119
  %call51 = call i64 @Parser.check(i64 %self49, i64 %etag50), !dbg !119
  %not.cmp52 = icmp eq i64 %call51, 0, !dbg !119
  %not53 = zext i1 %not.cmp52 to i64, !dbg !119
  %and.r54 = trunc i64 %not53 to i1, !dbg !119
  br label %and.merge48, !dbg !119

and.merge48:                                      ; preds = %and.rhs47, %and.merge38
  %and55 = phi i64 [ 0, %and.merge38 ], [ %not53, %and.rhs47 ], !dbg !119
  %and.l56 = trunc i64 %and55 to i1, !dbg !119
  br i1 %and.l56, label %and.rhs57, label %and.merge58, !dbg !119

and.rhs57:                                        ; preds = %and.merge48
  %self59 = load i64, ptr %self, align 8, !dbg !119
  %etag60 = call i64 @TokenKind.KwWhere(), !dbg !119
  %call61 = call i64 @Parser.check(i64 %self59, i64 %etag60), !dbg !119
  %not.cmp62 = icmp eq i64 %call61, 0, !dbg !119
  %not63 = zext i1 %not.cmp62 to i64, !dbg !119
  %and.r64 = trunc i64 %not63 to i1, !dbg !119
  br label %and.merge58, !dbg !119

and.merge58:                                      ; preds = %and.rhs57, %and.merge48
  %and65 = phi i64 [ 0, %and.merge48 ], [ %not63, %and.rhs57 ], !dbg !119
  %and.l66 = trunc i64 %and65 to i1, !dbg !119
  br i1 %and.l66, label %and.rhs67, label %and.merge68, !dbg !119

and.rhs67:                                        ; preds = %and.merge58
  %open_steps69 = load i64, ptr %open_steps, align 8, !dbg !119
  %lt = icmp slt i64 %open_steps69, 512, !dbg !119
  %lt.i64 = zext i1 %lt to i64, !dbg !119
  %and.r70 = trunc i64 %lt.i64 to i1, !dbg !119
  br label %and.merge68, !dbg !119

and.merge68:                                      ; preds = %and.rhs67, %and.merge58
  %and71 = phi i64 [ 0, %and.merge58 ], [ %lt.i64, %and.rhs67 ], !dbg !119
  %cond72 = trunc i64 %and71 to i1, !dbg !119
  br i1 %cond72, label %while.body, label %while.end, !dbg !119

then79:                                           ; preds = %while.end
  %self82 = load i64, ptr %self, align 8, !dbg !121
  %call83 = call i64 @Parser.advance(i64 %self82), !dbg !121
  %self84 = load i64, ptr %self, align 8, !dbg !120
  %call85 = call i64 @Parser.parse_params(i64 %self84), !dbg !120
  store i64 %call85, ptr %params, align 8, !dbg !120
  br label %merge81, !dbg !120

else80:                                           ; preds = %while.end
  br label %merge81, !dbg !120

merge81:                                          ; preds = %else80, %then79
  %ifval86 = phi i64 [ %call85, %then79 ], [ 0, %else80 ], !dbg !120
  br label %merge20, !dbg !120

then92:                                           ; preds = %merge20
  %self95 = load i64, ptr %self, align 8, !dbg !120
  %call96 = call i64 @Parser.advance(i64 %self95), !dbg !120
  br label %merge94, !dbg !120

else93:                                           ; preds = %merge20
  %self97 = load i64, ptr %self, align 8, !dbg !120
  %call98 = call i64 @Parser.at_end(i64 %self97), !dbg !120
  %not.cmp99 = icmp eq i64 %call98, 0, !dbg !120
  %not100 = zext i1 %not.cmp99 to i64, !dbg !120
  %and.l101 = trunc i64 %not100 to i1, !dbg !120
  br i1 %and.l101, label %and.rhs102, label %and.merge103, !dbg !120

merge94:                                          ; preds = %merge134, %then92
  %ifval210 = phi i64 [ %call96, %then92 ], [ %ifval209, %merge134 ], !dbg !122
  %ret_type = alloca i64, align 8, !dbg !123
  %etag211 = call i64 @Option.None(), !dbg !123
  store i64 %etag211, ptr %ret_type, align 8, !dbg !123
    #dbg_declare(ptr %ret_type, !102, !DIExpression(), !124)
  %self212 = load i64, ptr %self, align 8, !dbg !123
  %etag213 = call i64 @TokenKind.LBrace(), !dbg !123
  %call214 = call i64 @Parser.check(i64 %self212, i64 %etag213), !dbg !123
  %not.cmp215 = icmp eq i64 %call214, 0, !dbg !123
  %not216 = zext i1 %not.cmp215 to i64, !dbg !123
  %and.l217 = trunc i64 %not216 to i1, !dbg !123
  br i1 %and.l217, label %and.rhs218, label %and.merge219, !dbg !123

and.rhs102:                                       ; preds = %else93
  %self104 = load i64, ptr %self, align 8, !dbg !120
  %etag105 = call i64 @TokenKind.LBrace(), !dbg !120
  %call106 = call i64 @Parser.check(i64 %self104, i64 %etag105), !dbg !120
  %not.cmp107 = icmp eq i64 %call106, 0, !dbg !120
  %not108 = zext i1 %not.cmp107 to i64, !dbg !120
  %and.r109 = trunc i64 %not108 to i1, !dbg !120
  br label %and.merge103, !dbg !120

and.merge103:                                     ; preds = %and.rhs102, %else93
  %and110 = phi i64 [ 0, %else93 ], [ %not108, %and.rhs102 ], !dbg !120
  %and.l111 = trunc i64 %and110 to i1, !dbg !120
  br i1 %and.l111, label %and.rhs112, label %and.merge113, !dbg !120

and.rhs112:                                       ; preds = %and.merge103
  %self114 = load i64, ptr %self, align 8, !dbg !120
  %etag115 = call i64 @TokenKind.Newline(), !dbg !120
  %call116 = call i64 @Parser.check(i64 %self114, i64 %etag115), !dbg !120
  %not.cmp117 = icmp eq i64 %call116, 0, !dbg !120
  %not118 = zext i1 %not.cmp117 to i64, !dbg !120
  %and.r119 = trunc i64 %not118 to i1, !dbg !120
  br label %and.merge113, !dbg !120

and.merge113:                                     ; preds = %and.rhs112, %and.merge103
  %and120 = phi i64 [ 0, %and.merge103 ], [ %not118, %and.rhs112 ], !dbg !120
  %and.l121 = trunc i64 %and120 to i1, !dbg !120
  br i1 %and.l121, label %and.rhs122, label %and.merge123, !dbg !120

and.rhs122:                                       ; preds = %and.merge113
  %self124 = load i64, ptr %self, align 8, !dbg !120
  %etag125 = call i64 @TokenKind.KwWhere(), !dbg !120
  %call126 = call i64 @Parser.check(i64 %self124, i64 %etag125), !dbg !120
  %not.cmp127 = icmp eq i64 %call126, 0, !dbg !120
  %not128 = zext i1 %not.cmp127 to i64, !dbg !120
  %and.r129 = trunc i64 %not128 to i1, !dbg !120
  br label %and.merge123, !dbg !120

and.merge123:                                     ; preds = %and.rhs122, %and.merge113
  %and130 = phi i64 [ 0, %and.merge113 ], [ %not128, %and.rhs122 ], !dbg !120
  %cond131 = trunc i64 %and130 to i1, !dbg !120
  br i1 %cond131, label %then132, label %else133, !dbg !120

then132:                                          ; preds = %and.merge123
  %self135 = load i64, ptr %self, align 8, !dbg !120
  %self136 = load i64, ptr %self, align 8, !dbg !120
  %call137 = call i64 @Parser.cur_pos(i64 %self136), !dbg !120
  %call138 = call i64 @Parser.error(i64 %self135, i64 %call137, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !120
  %close_steps = alloca i64, align 8, !dbg !125
  store i64 0, ptr %close_steps, align 8, !dbg !125
    #dbg_declare(ptr %close_steps, !101, !DIExpression(), !126)
  br label %while.cond139, !dbg !127

else133:                                          ; preds = %and.merge123
  br label %merge134, !dbg !122

merge134:                                         ; preds = %else133, %merge205
  %ifval209 = phi i64 [ %ifval208, %merge205 ], [ 0, %else133 ], !dbg !122
  br label %merge94, !dbg !122

while.cond139:                                    ; preds = %while.body140, %then132
  %self142 = load i64, ptr %self, align 8, !dbg !127
  %call143 = call i64 @Parser.at_end(i64 %self142), !dbg !127
  %not.cmp144 = icmp eq i64 %call143, 0, !dbg !127
  %not145 = zext i1 %not.cmp144 to i64, !dbg !127
  %and.l146 = trunc i64 %not145 to i1, !dbg !127
  br i1 %and.l146, label %and.rhs147, label %and.merge148, !dbg !127

while.body140:                                    ; preds = %and.merge188
  %self195 = load i64, ptr %self, align 8, !dbg !127
  %call196 = call i64 @Parser.advance(i64 %self195), !dbg !127
  %cur197 = load i64, ptr %close_steps, align 8, !dbg !122
  %addaug198 = add i64 %cur197, 1, !dbg !122
  store i64 %addaug198, ptr %close_steps, align 8, !dbg !122
  br label %while.cond139, !dbg !122

while.end141:                                     ; preds = %and.merge188
  %self199 = load i64, ptr %self, align 8, !dbg !122
  %etag200 = call i64 @TokenKind.RParen(), !dbg !122
  %call201 = call i64 @Parser.check(i64 %self199, i64 %etag200), !dbg !122
  %cond202 = trunc i64 %call201 to i1, !dbg !122
  br i1 %cond202, label %then203, label %else204, !dbg !122

and.rhs147:                                       ; preds = %while.cond139
  %self149 = load i64, ptr %self, align 8, !dbg !127
  %etag150 = call i64 @TokenKind.RParen(), !dbg !127
  %call151 = call i64 @Parser.check(i64 %self149, i64 %etag150), !dbg !127
  %not.cmp152 = icmp eq i64 %call151, 0, !dbg !127
  %not153 = zext i1 %not.cmp152 to i64, !dbg !127
  %and.r154 = trunc i64 %not153 to i1, !dbg !127
  br label %and.merge148, !dbg !127

and.merge148:                                     ; preds = %and.rhs147, %while.cond139
  %and155 = phi i64 [ 0, %while.cond139 ], [ %not153, %and.rhs147 ], !dbg !127
  %and.l156 = trunc i64 %and155 to i1, !dbg !127
  br i1 %and.l156, label %and.rhs157, label %and.merge158, !dbg !127

and.rhs157:                                       ; preds = %and.merge148
  %self159 = load i64, ptr %self, align 8, !dbg !127
  %etag160 = call i64 @TokenKind.LBrace(), !dbg !127
  %call161 = call i64 @Parser.check(i64 %self159, i64 %etag160), !dbg !127
  %not.cmp162 = icmp eq i64 %call161, 0, !dbg !127
  %not163 = zext i1 %not.cmp162 to i64, !dbg !127
  %and.r164 = trunc i64 %not163 to i1, !dbg !127
  br label %and.merge158, !dbg !127

and.merge158:                                     ; preds = %and.rhs157, %and.merge148
  %and165 = phi i64 [ 0, %and.merge148 ], [ %not163, %and.rhs157 ], !dbg !127
  %and.l166 = trunc i64 %and165 to i1, !dbg !127
  br i1 %and.l166, label %and.rhs167, label %and.merge168, !dbg !127

and.rhs167:                                       ; preds = %and.merge158
  %self169 = load i64, ptr %self, align 8, !dbg !127
  %etag170 = call i64 @TokenKind.Newline(), !dbg !127
  %call171 = call i64 @Parser.check(i64 %self169, i64 %etag170), !dbg !127
  %not.cmp172 = icmp eq i64 %call171, 0, !dbg !127
  %not173 = zext i1 %not.cmp172 to i64, !dbg !127
  %and.r174 = trunc i64 %not173 to i1, !dbg !127
  br label %and.merge168, !dbg !127

and.merge168:                                     ; preds = %and.rhs167, %and.merge158
  %and175 = phi i64 [ 0, %and.merge158 ], [ %not173, %and.rhs167 ], !dbg !127
  %and.l176 = trunc i64 %and175 to i1, !dbg !127
  br i1 %and.l176, label %and.rhs177, label %and.merge178, !dbg !127

and.rhs177:                                       ; preds = %and.merge168
  %self179 = load i64, ptr %self, align 8, !dbg !127
  %etag180 = call i64 @TokenKind.KwWhere(), !dbg !127
  %call181 = call i64 @Parser.check(i64 %self179, i64 %etag180), !dbg !127
  %not.cmp182 = icmp eq i64 %call181, 0, !dbg !127
  %not183 = zext i1 %not.cmp182 to i64, !dbg !127
  %and.r184 = trunc i64 %not183 to i1, !dbg !127
  br label %and.merge178, !dbg !127

and.merge178:                                     ; preds = %and.rhs177, %and.merge168
  %and185 = phi i64 [ 0, %and.merge168 ], [ %not183, %and.rhs177 ], !dbg !127
  %and.l186 = trunc i64 %and185 to i1, !dbg !127
  br i1 %and.l186, label %and.rhs187, label %and.merge188, !dbg !127

and.rhs187:                                       ; preds = %and.merge178
  %close_steps189 = load i64, ptr %close_steps, align 8, !dbg !127
  %lt190 = icmp slt i64 %close_steps189, 512, !dbg !127
  %lt.i64191 = zext i1 %lt190 to i64, !dbg !127
  %and.r192 = trunc i64 %lt.i64191 to i1, !dbg !127
  br label %and.merge188, !dbg !127

and.merge188:                                     ; preds = %and.rhs187, %and.merge178
  %and193 = phi i64 [ 0, %and.merge178 ], [ %lt.i64191, %and.rhs187 ], !dbg !127
  %cond194 = trunc i64 %and193 to i1, !dbg !127
  br i1 %cond194, label %while.body140, label %while.end141, !dbg !127

then203:                                          ; preds = %while.end141
  %self206 = load i64, ptr %self, align 8, !dbg !122
  %call207 = call i64 @Parser.advance(i64 %self206), !dbg !122
  br label %merge205, !dbg !122

else204:                                          ; preds = %while.end141
  br label %merge205, !dbg !122

merge205:                                         ; preds = %else204, %then203
  %ifval208 = phi i64 [ %call207, %then203 ], [ 0, %else204 ], !dbg !122
  br label %merge134, !dbg !122

and.rhs218:                                       ; preds = %merge94
  %self220 = load i64, ptr %self, align 8, !dbg !123
  %etag221 = call i64 @TokenKind.Newline(), !dbg !123
  %call222 = call i64 @Parser.check(i64 %self220, i64 %etag221), !dbg !123
  %not.cmp223 = icmp eq i64 %call222, 0, !dbg !123
  %not224 = zext i1 %not.cmp223 to i64, !dbg !123
  %and.r225 = trunc i64 %not224 to i1, !dbg !123
  br label %and.merge219, !dbg !123

and.merge219:                                     ; preds = %and.rhs218, %merge94
  %and226 = phi i64 [ 0, %merge94 ], [ %not224, %and.rhs218 ], !dbg !123
  %and.l227 = trunc i64 %and226 to i1, !dbg !123
  br i1 %and.l227, label %and.rhs228, label %and.merge229, !dbg !123

and.rhs228:                                       ; preds = %and.merge219
  %self230 = load i64, ptr %self, align 8, !dbg !123
  %etag231 = call i64 @TokenKind.EOF(), !dbg !123
  %call232 = call i64 @Parser.check(i64 %self230, i64 %etag231), !dbg !123
  %not.cmp233 = icmp eq i64 %call232, 0, !dbg !123
  %not234 = zext i1 %not.cmp233 to i64, !dbg !123
  %and.r235 = trunc i64 %not234 to i1, !dbg !123
  br label %and.merge229, !dbg !123

and.merge229:                                     ; preds = %and.rhs228, %and.merge219
  %and236 = phi i64 [ 0, %and.merge219 ], [ %not234, %and.rhs228 ], !dbg !123
  %and.l237 = trunc i64 %and236 to i1, !dbg !123
  br i1 %and.l237, label %and.rhs238, label %and.merge239, !dbg !123

and.rhs238:                                       ; preds = %and.merge229
  %self240 = load i64, ptr %self, align 8, !dbg !123
  %etag241 = call i64 @TokenKind.KwWhere(), !dbg !123
  %call242 = call i64 @Parser.check(i64 %self240, i64 %etag241), !dbg !123
  %not.cmp243 = icmp eq i64 %call242, 0, !dbg !123
  %not244 = zext i1 %not.cmp243 to i64, !dbg !123
  %and.r245 = trunc i64 %not244 to i1, !dbg !123
  br label %and.merge239, !dbg !123

and.merge239:                                     ; preds = %and.rhs238, %and.merge229
  %and246 = phi i64 [ 0, %and.merge229 ], [ %not244, %and.rhs238 ], !dbg !123
  %cond247 = trunc i64 %and246 to i1, !dbg !123
  br i1 %cond247, label %then248, label %else249, !dbg !123

then248:                                          ; preds = %and.merge239
  %self251 = load i64, ptr %self, align 8, !dbg !123
  %call252 = call i64 @Parser.is_type_start_token(i64 %self251), !dbg !123
  %cond253 = trunc i64 %call252 to i1, !dbg !123
  br i1 %cond253, label %then254, label %else255, !dbg !123

else249:                                          ; preds = %and.merge239
  br label %merge250, !dbg !128

merge250:                                         ; preds = %else249, %merge256
  %ifval284 = phi i64 [ %ifval283, %merge256 ], [ 0, %else249 ], !dbg !128
  %where_clauses = alloca i64, align 8, !dbg !129
  %call285 = call i64 @List.new(), !dbg !129
  store i64 %call285, ptr %where_clauses, align 8, !dbg !129
    #dbg_declare(ptr %where_clauses, !103, !DIExpression(), !130)
  %self286 = load i64, ptr %self, align 8, !dbg !129
  %etag287 = call i64 @TokenKind.KwWhere(), !dbg !129
  %call288 = call i64 @Parser.check(i64 %self286, i64 %etag287), !dbg !129
  %cond289 = trunc i64 %call288 to i1, !dbg !129
  br i1 %cond289, label %then290, label %else291, !dbg !129

then254:                                          ; preds = %then248
  %tag = call i64 @Option.Some(), !dbg !128
  %self257 = load i64, ptr %self, align 8, !dbg !128
  %call258 = call i64 @Parser.parse_type(i64 %self257), !dbg !128
  %shl = shl i64 %call258, 8, !dbg !128
  %enum = or i64 %shl, %tag, !dbg !128
  store i64 %enum, ptr %ret_type, align 8, !dbg !128
  br label %merge256, !dbg !128

else255:                                          ; preds = %then248
  %self259 = load i64, ptr %self, align 8, !dbg !128
  %self260 = load i64, ptr %self, align 8, !dbg !128
  %call261 = call i64 @Parser.cur_pos(i64 %self260), !dbg !128
  %call262 = call i64 @Parser.error(i64 %self259, i64 %call261, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !128
  %self263 = load i64, ptr %self, align 8, !dbg !128
  %call264 = call i64 @Parser.at_end(i64 %self263), !dbg !128
  %not.cmp265 = icmp eq i64 %call264, 0, !dbg !128
  %not266 = zext i1 %not.cmp265 to i64, !dbg !128
  %and.l267 = trunc i64 %not266 to i1, !dbg !128
  br i1 %and.l267, label %and.rhs268, label %and.merge269, !dbg !128

merge256:                                         ; preds = %merge279, %then254
  %ifval283 = phi i64 [ %enum, %then254 ], [ %ifval282, %merge279 ], !dbg !128
  br label %merge250, !dbg !128

and.rhs268:                                       ; preds = %else255
  %self270 = load i64, ptr %self, align 8, !dbg !128
  %call271 = call i64 @Parser.is_decl_start(i64 %self270), !dbg !128
  %not.cmp272 = icmp eq i64 %call271, 0, !dbg !128
  %not273 = zext i1 %not.cmp272 to i64, !dbg !128
  %and.r274 = trunc i64 %not273 to i1, !dbg !128
  br label %and.merge269, !dbg !128

and.merge269:                                     ; preds = %and.rhs268, %else255
  %and275 = phi i64 [ 0, %else255 ], [ %not273, %and.rhs268 ], !dbg !128
  %cond276 = trunc i64 %and275 to i1, !dbg !128
  br i1 %cond276, label %then277, label %else278, !dbg !128

then277:                                          ; preds = %and.merge269
  %self280 = load i64, ptr %self, align 8, !dbg !128
  %call281 = call i64 @Parser.advance(i64 %self280), !dbg !128
  br label %merge279, !dbg !128

else278:                                          ; preds = %and.merge269
  br label %merge279, !dbg !128

merge279:                                         ; preds = %else278, %then277
  %ifval282 = phi i64 [ %call281, %then277 ], [ 0, %else278 ], !dbg !128
  br label %merge256, !dbg !128

then290:                                          ; preds = %merge250
  %self293 = load i64, ptr %self, align 8, !dbg !131
  %call294 = call i64 @Parser.parse_where_clauses(i64 %self293), !dbg !131
  store i64 %call294, ptr %where_clauses, align 8, !dbg !131
  br label %merge292, !dbg !131

else291:                                          ; preds = %merge250
  br label %merge292, !dbg !131

merge292:                                         ; preds = %else291, %then290
  %ifval295 = phi i64 [ %call294, %then290 ], [ 0, %else291 ], !dbg !131
  %self296 = load i64, ptr %self, align 8, !dbg !131
  %call297 = call i64 @Parser.skip_newlines(i64 %self296), !dbg !131
  %has_body = alloca i64, align 8, !dbg !132
  store i64 0, ptr %has_body, align 8, !dbg !132
    #dbg_declare(ptr %has_body, !104, !DIExpression(), !133)
  %body_block = alloca i64, align 8, !dbg !134
  %self298 = load i64, ptr %self, align 8, !dbg !134
  %a.ptr = inttoptr i64 %self298 to ptr, !dbg !134
  %a.ptr299 = inttoptr i64 %call to ptr, !dbg !134
  %call300 = call i64 @Parser.empty_block(ptr %a.ptr, ptr %a.ptr299), !dbg !134
  store i64 %call300, ptr %body_block, align 8, !dbg !134
    #dbg_declare(ptr %body_block, !105, !DIExpression(), !135)
  %body = alloca i64, align 8, !dbg !136
  %etag301 = call i64 @Option.None(), !dbg !136
  store i64 %etag301, ptr %body, align 8, !dbg !136
    #dbg_declare(ptr %body, !106, !DIExpression(), !137)
  %self302 = load i64, ptr %self, align 8, !dbg !136
  %etag303 = call i64 @TokenKind.LBrace(), !dbg !136
  %call304 = call i64 @Parser.check(i64 %self302, i64 %etag303), !dbg !136
  %cond305 = trunc i64 %call304 to i1, !dbg !136
  br i1 %cond305, label %then306, label %else307, !dbg !136

then306:                                          ; preds = %merge292
  %self309 = load i64, ptr %self, align 8, !dbg !138
  %call310 = call i64 @Parser.parse_block(i64 %self309), !dbg !138
  store i64 %call310, ptr %body_block, align 8, !dbg !138
  store i64 1, ptr %has_body, align 8, !dbg !139
  %tag311 = call i64 @Option.Some(), !dbg !140
  %body_block312 = load i64, ptr %body_block, align 8, !dbg !140
  %shl313 = shl i64 %body_block312, 8, !dbg !140
  %enum314 = or i64 %shl313, %tag311, !dbg !140
  store i64 %enum314, ptr %body, align 8, !dbg !140
  br label %merge308, !dbg !140

else307:                                          ; preds = %merge292
  br label %merge308, !dbg !140

merge308:                                         ; preds = %else307, %then306
  %ifval315 = phi i64 [ %enum314, %then306 ], [ 0, %else307 ], !dbg !140
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !141
  %is_pub316 = load i64, ptr %is_pub, align 8, !dbg !141
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !141
  store i64 %is_pub316, ptr %field, align 8, !dbg !141
  %field317 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !141
  store i64 %call, ptr %field317, align 8, !dbg !141
  %name318 = load ptr, ptr %name, align 8, !dbg !141
  %v.i64 = ptrtoint ptr %name318 to i64, !dbg !141
  %field319 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !141
  store i64 %v.i64, ptr %field319, align 8, !dbg !141
  %field320 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !141
  store i64 %call12, ptr %field320, align 8, !dbg !141
  %params321 = load i64, ptr %params, align 8, !dbg !141
  %field322 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !141
  store i64 %params321, ptr %field322, align 8, !dbg !141
  %ret_type323 = load i64, ptr %ret_type, align 8, !dbg !141
  %field324 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !141
  store i64 %ret_type323, ptr %field324, align 8, !dbg !141
  %where_clauses325 = load i64, ptr %where_clauses, align 8, !dbg !141
  %field326 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !141
  store i64 %where_clauses325, ptr %field326, align 8, !dbg !141
  %has_body327 = load i64, ptr %has_body, align 8, !dbg !141
  %field328 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !141
  store i64 %has_body327, ptr %field328, align 8, !dbg !141
  %body_block329 = load i64, ptr %body_block, align 8, !dbg !141
  %field330 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !141
  store i64 %body_block329, ptr %field330, align 8, !dbg !141
  %body331 = load i64, ptr %body, align 8, !dbg !141
  %field332 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !141
  store i64 %body331, ptr %field332, align 8, !dbg !141
  %effect333 = load i64, ptr %effect, align 8, !dbg !141
  %field334 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !141
  store i64 %effect333, ptr %field334, align 8, !dbg !141
  %self335 = load i64, ptr %self, align 8, !dbg !141
  %a.ptr336 = inttoptr i64 %self335 to ptr, !dbg !141
  %call337 = call ptr @Parser.consume_annotations(ptr %a.ptr336), !dbg !141
  %r.i64 = ptrtoint ptr %call337 to i64, !dbg !141
  %field338 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !141
  store i64 %r.i64, ptr %field338, align 8, !dbg !141
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !141
  ret i64 %struct.i64, !dbg !141
}

declare i64 @TokenKind.KwStruct()

define void @Parser.warn_unsupported_annotations(ptr %0, ptr %1) !dbg !142 {
entry:
  %self = alloca ptr, align 8, !dbg !143
  store ptr %0, ptr %self, align 8, !dbg !143
  %kind = alloca ptr, align 8, !dbg !143
  store ptr %1, ptr %kind, align 8, !dbg !143
  %self1 = load i64, ptr %self, align 8, !dbg !143
  %xm.ptr = inttoptr i64 %self1 to ptr, !dbg !143
  %fget = call i64 @Parser.__field_get_pending_annotations(ptr %xm.ptr), !dbg !143
  %call = call i64 @List.len(i64 %fget), !dbg !143
  %gt = icmp sgt i64 %call, 0, !dbg !143
  %gt.i64 = zext i1 %gt to i64, !dbg !143
  %cond = trunc i64 %gt.i64 to i1, !dbg !143
  br i1 %cond, label %then, label %else, !dbg !143

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !143
  %self3 = load i64, ptr %self, align 8, !dbg !143
  %call4 = call i64 @Parser.cur_pos(i64 %self3), !dbg !143
  %call5 = call i64 @Parser.error(i64 %self2, i64 %call4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !143
  %call6 = call i64 @List.new(), !dbg !147
  %self7 = load i64, ptr %self, align 8, !dbg !147
  %fset = call i64 @Parser.__field_set_pending_annotations(i64 %self7, i64 %call6), !dbg !147
  br label %merge, !dbg !147

else:                                             ; preds = %entry
  br label %merge, !dbg !147

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ 0, %else ], !dbg !147
  ret void, !dbg !147
}

declare i64 @Decl.Struct(i64)

define i64 @Parser.parse_struct_decl(ptr %0, i1 %1) !dbg !148 {
entry:
  %self = alloca ptr, align 8, !dbg !147
  store ptr %0, ptr %self, align 8, !dbg !147
  %is_pub = alloca i64, align 8, !dbg !147
  %p.i64 = zext i1 %1 to i64, !dbg !147
  store i64 %p.i64, ptr %is_pub, align 8, !dbg !147
  %self1 = load i64, ptr %self, align 8, !dbg !165
  %etag = call i64 @TokenKind.KwStruct(), !dbg !165
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !165
  %struct_pos = alloca i64, align 8, !dbg !165
  store i64 %call, ptr %struct_pos, align 8, !dbg !165
    #dbg_declare(ptr %struct_pos, !150, !DIExpression(), !166)
  %name = alloca ptr, align 8, !dbg !167
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !167
    #dbg_declare(ptr %name, !151, !DIExpression(), !168)
  %self2 = load i64, ptr %self, align 8, !dbg !167
  %etag3 = call i64 @TokenKind.Ident(), !dbg !167
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !167
  %cond = trunc i64 %call4 to i1, !dbg !167
  br i1 %cond, label %then, label %else, !dbg !167

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !169
  %call6 = call i64 @Parser.advance_lexeme(i64 %self5), !dbg !169
  store i64 %call6, ptr %name, align 8, !dbg !169
  br label %merge, !dbg !169

else:                                             ; preds = %entry
  %self7 = load i64, ptr %self, align 8, !dbg !169
  %self8 = load i64, ptr %self, align 8, !dbg !169
  %call9 = call i64 @Parser.cur_pos(i64 %self8), !dbg !169
  %call10 = call i64 @Parser.error(i64 %self7, i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !169
  br label %merge, !dbg !169

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ %call10, %else ], !dbg !169
  %self11 = load i64, ptr %self, align 8, !dbg !170
  %call12 = call i64 @Parser.parse_type_params(i64 %self11), !dbg !170
  %type_params = alloca i64, align 8, !dbg !170
  store i64 %call12, ptr %type_params, align 8, !dbg !170
    #dbg_declare(ptr %type_params, !152, !DIExpression(), !171)
  %self13 = load i64, ptr %self, align 8, !dbg !170
  %call14 = call i64 @Parser.skip_newlines(i64 %self13), !dbg !170
  %self15 = load i64, ptr %self, align 8, !dbg !170
  %etag16 = call i64 @TokenKind.LBrace(), !dbg !170
  %call17 = call i64 @Parser.expect(i64 %self15, i64 %etag16), !dbg !170
  %self18 = load i64, ptr %self, align 8, !dbg !170
  %call19 = call i64 @Parser.skip_newlines(i64 %self18), !dbg !170
  %fields = alloca i64, align 8, !dbg !172
  %call20 = call i64 @List.new(), !dbg !172
  store i64 %call20, ptr %fields, align 8, !dbg !172
    #dbg_declare(ptr %fields, !153, !DIExpression(), !173)
  %methods = alloca i64, align 8, !dbg !174
  %call21 = call i64 @List.new(), !dbg !174
  store i64 %call21, ptr %methods, align 8, !dbg !174
    #dbg_declare(ptr %methods, !154, !DIExpression(), !175)
  %embeds = alloca i64, align 8, !dbg !176
  %call22 = call i64 @List.new(), !dbg !176
  store i64 %call22, ptr %embeds, align 8, !dbg !176
    #dbg_declare(ptr %embeds, !155, !DIExpression(), !177)
  %rb = alloca i64, align 8, !dbg !178
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !178
    #dbg_declare(ptr %rb, !156, !DIExpression(), !179)
  %steps = alloca i64, align 8, !dbg !180
  store i64 0, ptr %steps, align 8, !dbg !180
    #dbg_declare(ptr %steps, !157, !DIExpression(), !181)
  br label %while.cond, !dbg !182

while.cond:                                       ; preds = %merge294, %merge
  %self23 = load i64, ptr %self, align 8, !dbg !182
  %call24 = call i64 @Parser.at_end(i64 %self23), !dbg !182
  %not.cmp = icmp eq i64 %call24, 0, !dbg !182
  %not = zext i1 %not.cmp to i64, !dbg !182
  %cond25 = trunc i64 %not to i1, !dbg !182
  br i1 %cond25, label %while.body, label %while.end, !dbg !182

while.body:                                       ; preds = %while.cond
  %steps26 = load i64, ptr %steps, align 8, !dbg !182
  %ge = icmp sge i64 %steps26, 4096, !dbg !182
  %ge.i64 = zext i1 %ge to i64, !dbg !182
  %cond27 = trunc i64 %ge.i64 to i1, !dbg !182
  br i1 %cond27, label %then28, label %else29, !dbg !182

while.end:                                        ; preds = %then92, %then42, %then28, %while.cond
  %self311 = load i64, ptr %self, align 8, !dbg !183
  %etag312 = call i64 @TokenKind.RBrace(), !dbg !183
  %call313 = call i64 @Parser.check(i64 %self311, i64 %etag312), !dbg !183
  %cond314 = trunc i64 %call313 to i1, !dbg !183
  br i1 %cond314, label %then315, label %else316, !dbg !183

then28:                                           ; preds = %while.body
  %self31 = load i64, ptr %self, align 8, !dbg !182
  %self32 = load i64, ptr %self, align 8, !dbg !182
  %call33 = call i64 @Parser.cur_pos(i64 %self32), !dbg !182
  %call34 = call i64 @Parser.error(i64 %self31, i64 %call33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !182
  br label %while.end, !dbg !184

else29:                                           ; preds = %while.body
  br label %merge30, !dbg !184

merge30:                                          ; preds = %else29, %post.break
  %ifval35 = phi i64 [ 0, %post.break ], [ 0, %else29 ], !dbg !184
  %cur = load i64, ptr %steps, align 8, !dbg !185
  %addaug = add i64 %cur, 1, !dbg !185
  store i64 %addaug, ptr %steps, align 8, !dbg !185
  %self36 = load i64, ptr %self, align 8, !dbg !185
  %call37 = call i64 @Parser.skip_newlines(i64 %self36), !dbg !185
  %self38 = load i64, ptr %self, align 8, !dbg !185
  %etag39 = call i64 @TokenKind.RBrace(), !dbg !185
  %call40 = call i64 @Parser.check(i64 %self38, i64 %etag39), !dbg !185
  %cond41 = trunc i64 %call40 to i1, !dbg !185
  br i1 %cond41, label %then42, label %else43, !dbg !185

post.break:                                       ; No predecessors!
  br label %merge30, !dbg !184

then42:                                           ; preds = %merge30
  br label %while.end, !dbg !186

else43:                                           ; preds = %merge30
  br label %merge44, !dbg !186

merge44:                                          ; preds = %else43, %post.break45
  %ifval46 = phi i64 [ 0, %post.break45 ], [ 0, %else43 ], !dbg !186
  %self47 = load i64, ptr %self, align 8, !dbg !186
  %call48 = call i64 @Parser.is_decl_start(i64 %self47), !dbg !186
  %and.l = trunc i64 %call48 to i1, !dbg !186
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !186

post.break45:                                     ; No predecessors!
  br label %merge44, !dbg !186

and.rhs:                                          ; preds = %merge44
  %self49 = load i64, ptr %self, align 8, !dbg !186
  %etag50 = call i64 @TokenKind.KwFn(), !dbg !186
  %call51 = call i64 @Parser.check(i64 %self49, i64 %etag50), !dbg !186
  %not.cmp52 = icmp eq i64 %call51, 0, !dbg !186
  %not53 = zext i1 %not.cmp52 to i64, !dbg !186
  %and.r = trunc i64 %not53 to i1, !dbg !186
  br label %and.merge, !dbg !186

and.merge:                                        ; preds = %and.rhs, %merge44
  %and = phi i64 [ 0, %merge44 ], [ %not53, %and.rhs ], !dbg !186
  %and.l54 = trunc i64 %and to i1, !dbg !186
  br i1 %and.l54, label %and.rhs55, label %and.merge56, !dbg !186

and.rhs55:                                        ; preds = %and.merge
  %self57 = load i64, ptr %self, align 8, !dbg !186
  %etag58 = call i64 @TokenKind.KwPub(), !dbg !186
  %call59 = call i64 @Parser.check(i64 %self57, i64 %etag58), !dbg !186
  %and.l60 = trunc i64 %call59 to i1, !dbg !186
  br i1 %and.l60, label %and.rhs61, label %and.merge62, !dbg !186

and.merge56:                                      ; preds = %and.merge62, %and.merge
  %and71 = phi i64 [ 0, %and.merge ], [ %not69, %and.merge62 ], !dbg !186
  %and.l72 = trunc i64 %and71 to i1, !dbg !186
  br i1 %and.l72, label %and.rhs73, label %and.merge74, !dbg !186

and.rhs61:                                        ; preds = %and.rhs55
  %self63 = load i64, ptr %self, align 8, !dbg !186
  %call64 = call i64 @Parser.peek_kind(i64 %self63), !dbg !186
  %etag65 = call i64 @TokenKind.KwFn(), !dbg !186
  %eq = icmp eq i64 %call64, %etag65, !dbg !186
  %eq.i64 = zext i1 %eq to i64, !dbg !186
  %and.r66 = trunc i64 %eq.i64 to i1, !dbg !186
  br label %and.merge62, !dbg !186

and.merge62:                                      ; preds = %and.rhs61, %and.rhs55
  %and67 = phi i64 [ 0, %and.rhs55 ], [ %eq.i64, %and.rhs61 ], !dbg !186
  %not.cmp68 = icmp eq i64 %and67, 0, !dbg !186
  %not69 = zext i1 %not.cmp68 to i64, !dbg !186
  %and.r70 = trunc i64 %not69 to i1, !dbg !186
  br label %and.merge56, !dbg !186

and.rhs73:                                        ; preds = %and.merge56
  %self75 = load i64, ptr %self, align 8, !dbg !186
  %call76 = call i64 @Parser.is_effect_ident(i64 %self75), !dbg !186
  %and.l77 = trunc i64 %call76 to i1, !dbg !186
  br i1 %and.l77, label %and.rhs78, label %and.merge79, !dbg !186

and.merge74:                                      ; preds = %and.merge79, %and.merge56
  %and90 = phi i64 [ 0, %and.merge56 ], [ %not88, %and.merge79 ], !dbg !186
  %cond91 = trunc i64 %and90 to i1, !dbg !186
  br i1 %cond91, label %then92, label %else93, !dbg !186

and.rhs78:                                        ; preds = %and.rhs73
  %self80 = load i64, ptr %self, align 8, !dbg !186
  %call81 = call i64 @Parser.peek_kind(i64 %self80), !dbg !186
  %etag82 = call i64 @TokenKind.KwFn(), !dbg !186
  %eq83 = icmp eq i64 %call81, %etag82, !dbg !186
  %eq.i6484 = zext i1 %eq83 to i64, !dbg !186
  %and.r85 = trunc i64 %eq.i6484 to i1, !dbg !186
  br label %and.merge79, !dbg !186

and.merge79:                                      ; preds = %and.rhs78, %and.rhs73
  %and86 = phi i64 [ 0, %and.rhs73 ], [ %eq.i6484, %and.rhs78 ], !dbg !186
  %not.cmp87 = icmp eq i64 %and86, 0, !dbg !186
  %not88 = zext i1 %not.cmp87 to i64, !dbg !186
  %and.r89 = trunc i64 %not88 to i1, !dbg !186
  br label %and.merge74, !dbg !186

then92:                                           ; preds = %and.merge74
  %self95 = load i64, ptr %self, align 8, !dbg !186
  %self96 = load i64, ptr %self, align 8, !dbg !186
  %call97 = call i64 @Parser.cur_pos(i64 %self96), !dbg !186
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !186
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !186
  %concat98 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !186
  %concat.i6499 = ptrtoint ptr %concat98 to i64, !dbg !186
  %call100 = call i64 @Parser.error(i64 %self95, i64 %call97, i64 %concat.i6499), !dbg !186
  br label %while.end, !dbg !187

else93:                                           ; preds = %and.merge74
  br label %merge94, !dbg !187

merge94:                                          ; preds = %else93, %post.break101
  %ifval102 = phi i64 [ 0, %post.break101 ], [ 0, %else93 ], !dbg !187
  %self103 = load i64, ptr %self, align 8, !dbg !188
  %xm.ptr = inttoptr i64 %self103 to ptr, !dbg !188
  %fget = call i64 @Parser.__field_get_pos(ptr %xm.ptr), !dbg !188
  %before = alloca i64, align 8, !dbg !188
  store i64 %fget, ptr %before, align 8, !dbg !188
    #dbg_declare(ptr %before, !158, !DIExpression(), !189)
  %member_pub = alloca i64, align 8, !dbg !190
  store i64 0, ptr %member_pub, align 8, !dbg !190
    #dbg_declare(ptr %member_pub, !159, !DIExpression(), !191)
  %self104 = load i64, ptr %self, align 8, !dbg !190
  %etag105 = call i64 @TokenKind.KwPub(), !dbg !190
  %call106 = call i64 @Parser.check(i64 %self104, i64 %etag105), !dbg !190
  %cond107 = trunc i64 %call106 to i1, !dbg !190
  br i1 %cond107, label %then108, label %else109, !dbg !190

post.break101:                                    ; No predecessors!
  br label %merge94, !dbg !187

then108:                                          ; preds = %merge94
  store i64 1, ptr %member_pub, align 8, !dbg !192
  %self111 = load i64, ptr %self, align 8, !dbg !192
  %call112 = call i64 @Parser.advance(i64 %self111), !dbg !192
  br label %merge110, !dbg !192

else109:                                          ; preds = %merge94
  br label %merge110, !dbg !192

merge110:                                         ; preds = %else109, %then108
  %ifval113 = phi i64 [ %call112, %then108 ], [ 0, %else109 ], !dbg !192
  %self114 = load i64, ptr %self, align 8, !dbg !192
  %etag115 = call i64 @TokenKind.KwFn(), !dbg !192
  %call116 = call i64 @Parser.check(i64 %self114, i64 %etag115), !dbg !192
  %cond117 = trunc i64 %call116 to i1, !dbg !192
  br i1 %cond117, label %then118, label %else119, !dbg !192

then118:                                          ; preds = %merge110
  %methods121 = load i64, ptr %methods, align 8, !dbg !192
  %self122 = load i64, ptr %self, align 8, !dbg !192
  %member_pub123 = load i64, ptr %member_pub, align 8, !dbg !192
  %etag124 = call i64 @Option.None(), !dbg !192
  %a.ptr = inttoptr i64 %self122 to ptr, !dbg !192
  %a.i1 = trunc i64 %member_pub123 to i1, !dbg !192
  %a.ptr125 = inttoptr i64 %etag124 to ptr, !dbg !192
  %call126 = call i64 @Parser.parse_fn_decl(ptr %a.ptr, i1 %a.i1, ptr %a.ptr125), !dbg !192
  %call127 = call i64 @List.push(i64 %methods121, i64 %call126), !dbg !192
  br label %merge120, !dbg !192

else119:                                          ; preds = %merge110
  %self128 = load i64, ptr %self, align 8, !dbg !192
  %call129 = call i64 @Parser.is_effect_ident(i64 %self128), !dbg !192
  %and.l130 = trunc i64 %call129 to i1, !dbg !192
  br i1 %and.l130, label %and.rhs131, label %and.merge132, !dbg !192

merge120:                                         ; preds = %merge143, %then118
  %ifval285 = phi i64 [ %call127, %then118 ], [ %ifval284, %merge143 ], !dbg !183
  %self286 = load i64, ptr %self, align 8, !dbg !183
  %xm.ptr287 = inttoptr i64 %self286 to ptr, !dbg !183
  %fget288 = call i64 @Parser.__field_get_pos(ptr %xm.ptr287), !dbg !183
  %eq289 = icmp eq i64 %fget288, %fget, !dbg !183
  %eq.i64290 = zext i1 %eq289 to i64, !dbg !183
  %cond291 = trunc i64 %eq.i64290 to i1, !dbg !183
  br i1 %cond291, label %then292, label %else293, !dbg !183

and.rhs131:                                       ; preds = %else119
  %self133 = load i64, ptr %self, align 8, !dbg !192
  %call134 = call i64 @Parser.peek_kind(i64 %self133), !dbg !192
  %etag135 = call i64 @TokenKind.KwFn(), !dbg !192
  %eq136 = icmp eq i64 %call134, %etag135, !dbg !192
  %eq.i64137 = zext i1 %eq136 to i64, !dbg !192
  %and.r138 = trunc i64 %eq.i64137 to i1, !dbg !192
  br label %and.merge132, !dbg !192

and.merge132:                                     ; preds = %and.rhs131, %else119
  %and139 = phi i64 [ 0, %else119 ], [ %eq.i64137, %and.rhs131 ], !dbg !192
  %cond140 = trunc i64 %and139 to i1, !dbg !192
  br i1 %cond140, label %then141, label %else142, !dbg !192

then141:                                          ; preds = %and.merge132
  %self144 = load i64, ptr %self, align 8, !dbg !193
  %call145 = call i64 @Parser.advance_lexeme(i64 %self144), !dbg !193
  %eff_name = alloca i64, align 8, !dbg !193
  store i64 %call145, ptr %eff_name, align 8, !dbg !193
    #dbg_declare(ptr %eff_name, !160, !DIExpression(), !194)
  %methods146 = load i64, ptr %methods, align 8, !dbg !193
  %self147 = load i64, ptr %self, align 8, !dbg !193
  %member_pub148 = load i64, ptr %member_pub, align 8, !dbg !193
  %tag = call i64 @Option.Some(), !dbg !193
  %shl = shl i64 %call145, 8, !dbg !193
  %enum = or i64 %shl, %tag, !dbg !193
  %a.ptr149 = inttoptr i64 %self147 to ptr, !dbg !193
  %a.i1150 = trunc i64 %member_pub148 to i1, !dbg !193
  %a.ptr151 = inttoptr i64 %enum to ptr, !dbg !193
  %call152 = call i64 @Parser.parse_fn_decl(ptr %a.ptr149, i1 %a.i1150, ptr %a.ptr151), !dbg !193
  %call153 = call i64 @List.push(i64 %methods146, i64 %call152), !dbg !193
  br label %merge143, !dbg !193

else142:                                          ; preds = %and.merge132
  %self154 = load i64, ptr %self, align 8, !dbg !193
  %etag155 = call i64 @TokenKind.Ident(), !dbg !193
  %call156 = call i64 @Parser.check(i64 %self154, i64 %etag155), !dbg !193
  %cond157 = trunc i64 %call156 to i1, !dbg !193
  br i1 %cond157, label %then158, label %else159, !dbg !193

merge143:                                         ; preds = %merge160, %then141
  %ifval284 = phi i64 [ %call153, %then141 ], [ %ifval283, %merge160 ], !dbg !183
  br label %merge120, !dbg !183

then158:                                          ; preds = %else142
  %self161 = load i64, ptr %self, align 8, !dbg !195
  %call162 = call i64 @Parser.cur_pos(i64 %self161), !dbg !195
  %field_pos = alloca i64, align 8, !dbg !195
  store i64 %call162, ptr %field_pos, align 8, !dbg !195
    #dbg_declare(ptr %field_pos, !161, !DIExpression(), !196)
  %self163 = load i64, ptr %self, align 8, !dbg !197
  %call164 = call i64 @Parser.advance_lexeme(i64 %self163), !dbg !197
  %field_name = alloca i64, align 8, !dbg !197
  store i64 %call164, ptr %field_name, align 8, !dbg !197
    #dbg_declare(ptr %field_name, !162, !DIExpression(), !198)
  %field_type = alloca ptr, align 8, !dbg !199
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !199
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !199
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !199
  %field165 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !199
  store i64 %call162, ptr %field165, align 8, !dbg !199
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !199
  %enum.ptr = call ptr @TypeExpr.Named(i64 %struct.i64), !dbg !199
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !199
  store i64 %enum.i64, ptr %field_type, align 8, !dbg !199
    #dbg_declare(ptr %field_type, !163, !DIExpression(), !200)
  %self166 = load i64, ptr %self, align 8, !dbg !199
  %etag167 = call i64 @TokenKind.Colon(), !dbg !199
  %call168 = call i64 @Parser.check(i64 %self166, i64 %etag167), !dbg !199
  %cond169 = trunc i64 %call168 to i1, !dbg !199
  br i1 %cond169, label %then170, label %else171, !dbg !199

else159:                                          ; preds = %else142
  %self230 = load i64, ptr %self, align 8, !dbg !201
  %self231 = load i64, ptr %self, align 8, !dbg !201
  %call232 = call i64 @Parser.cur_pos(i64 %self231), !dbg !201
  %call233 = call i64 @Parser.error(i64 %self230, i64 %call232, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !201
  br label %while.cond234, !dbg !183

merge160:                                         ; preds = %merge279, %merge209
  %ifval283 = phi i64 [ %call229, %merge209 ], [ %ifval282, %merge279 ], !dbg !183
  br label %merge143, !dbg !183

then170:                                          ; preds = %then158
  %self173 = load i64, ptr %self, align 8, !dbg !199
  %call174 = call i64 @Parser.advance(i64 %self173), !dbg !199
  %self175 = load i64, ptr %self, align 8, !dbg !199
  %call176 = call i64 @Parser.is_type_start_token(i64 %self175), !dbg !199
  %cond177 = trunc i64 %call176 to i1, !dbg !199
  br i1 %cond177, label %then178, label %else179, !dbg !199

else171:                                          ; preds = %then158
  %self188 = load i64, ptr %self, align 8, !dbg !202
  %self189 = load i64, ptr %self, align 8, !dbg !202
  %call190 = call i64 @Parser.cur_pos(i64 %self189), !dbg !202
  %call191 = call i64 @Parser.error(i64 %self188, i64 %call190, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !202
  %self192 = load i64, ptr %self, align 8, !dbg !202
  %call193 = call i64 @Parser.is_type_start_token(i64 %self192), !dbg !202
  %cond194 = trunc i64 %call193 to i1, !dbg !202
  br i1 %cond194, label %then195, label %else196, !dbg !202

merge172:                                         ; preds = %merge197, %merge180
  %ifval201 = phi i64 [ %ifval187, %merge180 ], [ %ifval200, %merge197 ], !dbg !203
  %default_value = alloca i64, align 8, !dbg !204
  %etag202 = call i64 @Option.None(), !dbg !204
  store i64 %etag202, ptr %default_value, align 8, !dbg !204
    #dbg_declare(ptr %default_value, !164, !DIExpression(), !205)
  %self203 = load i64, ptr %self, align 8, !dbg !204
  %etag204 = call i64 @TokenKind.Assign(), !dbg !204
  %call205 = call i64 @Parser.check(i64 %self203, i64 %etag204), !dbg !204
  %cond206 = trunc i64 %call205 to i1, !dbg !204
  br i1 %cond206, label %then207, label %else208, !dbg !204

then178:                                          ; preds = %then170
  %self181 = load i64, ptr %self, align 8, !dbg !202
  %call182 = call i64 @Parser.parse_type(i64 %self181), !dbg !202
  store i64 %call182, ptr %field_type, align 8, !dbg !202
  br label %merge180, !dbg !202

else179:                                          ; preds = %then170
  %self183 = load i64, ptr %self, align 8, !dbg !202
  %self184 = load i64, ptr %self, align 8, !dbg !202
  %call185 = call i64 @Parser.cur_pos(i64 %self184), !dbg !202
  %call186 = call i64 @Parser.error(i64 %self183, i64 %call185, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !202
  br label %merge180, !dbg !202

merge180:                                         ; preds = %else179, %then178
  %ifval187 = phi i64 [ %call182, %then178 ], [ %call186, %else179 ], !dbg !202
  br label %merge172, !dbg !202

then195:                                          ; preds = %else171
  %self198 = load i64, ptr %self, align 8, !dbg !203
  %call199 = call i64 @Parser.parse_type(i64 %self198), !dbg !203
  store i64 %call199, ptr %field_type, align 8, !dbg !203
  br label %merge197, !dbg !203

else196:                                          ; preds = %else171
  br label %merge197, !dbg !203

merge197:                                         ; preds = %else196, %then195
  %ifval200 = phi i64 [ %call199, %then195 ], [ 0, %else196 ], !dbg !203
  br label %merge172, !dbg !203

then207:                                          ; preds = %merge172
  %self210 = load i64, ptr %self, align 8, !dbg !204
  %call211 = call i64 @Parser.advance(i64 %self210), !dbg !204
  %tag212 = call i64 @Option.Some(), !dbg !201
  %self213 = load i64, ptr %self, align 8, !dbg !201
  %call214 = call i64 @Parser.parse_expr(i64 %self213), !dbg !201
  %shl215 = shl i64 %call214, 8, !dbg !201
  %enum216 = or i64 %shl215, %tag212, !dbg !201
  store i64 %enum216, ptr %default_value, align 8, !dbg !201
  br label %merge209, !dbg !201

else208:                                          ; preds = %merge172
  br label %merge209, !dbg !201

merge209:                                         ; preds = %else208, %then207
  %ifval217 = phi i64 [ %enum216, %then207 ], [ 0, %else208 ], !dbg !201
  %fields218 = load i64, ptr %fields, align 8, !dbg !201
  %struct219 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !201
  %field220 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct219, i32 0, i32 0, !dbg !201
  store i64 %call164, ptr %field220, align 8, !dbg !201
  %field221 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct219, i32 0, i32 1, !dbg !201
  store i64 %call162, ptr %field221, align 8, !dbg !201
  %field_type222 = load ptr, ptr %field_type, align 8, !dbg !201
  %v.i64 = ptrtoint ptr %field_type222 to i64, !dbg !201
  %field223 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct219, i32 0, i32 2, !dbg !201
  store i64 %v.i64, ptr %field223, align 8, !dbg !201
  %default_value224 = load i64, ptr %default_value, align 8, !dbg !201
  %field225 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct219, i32 0, i32 3, !dbg !201
  store i64 %default_value224, ptr %field225, align 8, !dbg !201
  %struct.i64226 = ptrtoint ptr %struct219 to i64, !dbg !201
  %call227 = call i64 @List.push(i64 %fields218, i64 %struct.i64226), !dbg !201
  %self228 = load i64, ptr %self, align 8, !dbg !201
  %call229 = call i64 @Parser.expect_newline(i64 %self228), !dbg !201
  br label %merge160, !dbg !201

while.cond234:                                    ; preds = %while.body235, %else159
  %self237 = load i64, ptr %self, align 8, !dbg !183
  %call238 = call i64 @Parser.at_end(i64 %self237), !dbg !183
  %not.cmp239 = icmp eq i64 %call238, 0, !dbg !183
  %not240 = zext i1 %not.cmp239 to i64, !dbg !183
  %and.l241 = trunc i64 %not240 to i1, !dbg !183
  br i1 %and.l241, label %and.rhs242, label %and.merge243, !dbg !183

while.body235:                                    ; preds = %and.merge263
  %self271 = load i64, ptr %self, align 8, !dbg !183
  %call272 = call i64 @Parser.advance(i64 %self271), !dbg !183
  br label %while.cond234, !dbg !183

while.end236:                                     ; preds = %and.merge263
  %self273 = load i64, ptr %self, align 8, !dbg !183
  %etag274 = call i64 @TokenKind.Newline(), !dbg !183
  %call275 = call i64 @Parser.check(i64 %self273, i64 %etag274), !dbg !183
  %cond276 = trunc i64 %call275 to i1, !dbg !183
  br i1 %cond276, label %then277, label %else278, !dbg !183

and.rhs242:                                       ; preds = %while.cond234
  %self244 = load i64, ptr %self, align 8, !dbg !183
  %etag245 = call i64 @TokenKind.Newline(), !dbg !183
  %call246 = call i64 @Parser.check(i64 %self244, i64 %etag245), !dbg !183
  %not.cmp247 = icmp eq i64 %call246, 0, !dbg !183
  %not248 = zext i1 %not.cmp247 to i64, !dbg !183
  %and.r249 = trunc i64 %not248 to i1, !dbg !183
  br label %and.merge243, !dbg !183

and.merge243:                                     ; preds = %and.rhs242, %while.cond234
  %and250 = phi i64 [ 0, %while.cond234 ], [ %not248, %and.rhs242 ], !dbg !183
  %and.l251 = trunc i64 %and250 to i1, !dbg !183
  br i1 %and.l251, label %and.rhs252, label %and.merge253, !dbg !183

and.rhs252:                                       ; preds = %and.merge243
  %self254 = load i64, ptr %self, align 8, !dbg !183
  %etag255 = call i64 @TokenKind.RBrace(), !dbg !183
  %call256 = call i64 @Parser.check(i64 %self254, i64 %etag255), !dbg !183
  %not.cmp257 = icmp eq i64 %call256, 0, !dbg !183
  %not258 = zext i1 %not.cmp257 to i64, !dbg !183
  %and.r259 = trunc i64 %not258 to i1, !dbg !183
  br label %and.merge253, !dbg !183

and.merge253:                                     ; preds = %and.rhs252, %and.merge243
  %and260 = phi i64 [ 0, %and.merge243 ], [ %not258, %and.rhs252 ], !dbg !183
  %and.l261 = trunc i64 %and260 to i1, !dbg !183
  br i1 %and.l261, label %and.rhs262, label %and.merge263, !dbg !183

and.rhs262:                                       ; preds = %and.merge253
  %self264 = load i64, ptr %self, align 8, !dbg !183
  %call265 = call i64 @Parser.is_decl_start(i64 %self264), !dbg !183
  %not.cmp266 = icmp eq i64 %call265, 0, !dbg !183
  %not267 = zext i1 %not.cmp266 to i64, !dbg !183
  %and.r268 = trunc i64 %not267 to i1, !dbg !183
  br label %and.merge263, !dbg !183

and.merge263:                                     ; preds = %and.rhs262, %and.merge253
  %and269 = phi i64 [ 0, %and.merge253 ], [ %not267, %and.rhs262 ], !dbg !183
  %cond270 = trunc i64 %and269 to i1, !dbg !183
  br i1 %cond270, label %while.body235, label %while.end236, !dbg !183

then277:                                          ; preds = %while.end236
  %self280 = load i64, ptr %self, align 8, !dbg !183
  %call281 = call i64 @Parser.advance(i64 %self280), !dbg !183
  br label %merge279, !dbg !183

else278:                                          ; preds = %while.end236
  br label %merge279, !dbg !183

merge279:                                         ; preds = %else278, %then277
  %ifval282 = phi i64 [ %call281, %then277 ], [ 0, %else278 ], !dbg !183
  br label %merge160, !dbg !183

then292:                                          ; preds = %merge120
  %self295 = load i64, ptr %self, align 8, !dbg !183
  %self296 = load i64, ptr %self, align 8, !dbg !183
  %call297 = call i64 @Parser.cur_pos(i64 %self296), !dbg !183
  %call298 = call i64 @Parser.error(i64 %self295, i64 %call297, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !183
  %self299 = load i64, ptr %self, align 8, !dbg !183
  %call300 = call i64 @Parser.at_end(i64 %self299), !dbg !183
  %not.cmp301 = icmp eq i64 %call300, 0, !dbg !183
  %not302 = zext i1 %not.cmp301 to i64, !dbg !183
  %cond303 = trunc i64 %not302 to i1, !dbg !183
  br i1 %cond303, label %then304, label %else305, !dbg !183

else293:                                          ; preds = %merge120
  br label %merge294, !dbg !183

merge294:                                         ; preds = %else293, %merge306
  %ifval310 = phi i64 [ %ifval309, %merge306 ], [ 0, %else293 ], !dbg !183
  br label %while.cond, !dbg !183

then304:                                          ; preds = %then292
  %self307 = load i64, ptr %self, align 8, !dbg !183
  %call308 = call i64 @Parser.advance(i64 %self307), !dbg !183
  br label %merge306, !dbg !183

else305:                                          ; preds = %then292
  br label %merge306, !dbg !183

merge306:                                         ; preds = %else305, %then304
  %ifval309 = phi i64 [ %call308, %then304 ], [ 0, %else305 ], !dbg !183
  br label %merge294, !dbg !183

then315:                                          ; preds = %while.end
  %self318 = load i64, ptr %self, align 8, !dbg !183
  %call319 = call i64 @Parser.advance(i64 %self318), !dbg !183
  br label %merge317, !dbg !183

else316:                                          ; preds = %while.end
  %self320 = load i64, ptr %self, align 8, !dbg !183
  %call321 = call i64 @Parser.at_end(i64 %self320), !dbg !183
  %cond322 = trunc i64 %call321 to i1, !dbg !183
  br i1 %cond322, label %then323, label %else324, !dbg !183

merge317:                                         ; preds = %merge325, %then315
  %ifval333 = phi i64 [ %call319, %then315 ], [ %ifval332, %merge325 ], !dbg !183
  %struct334 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !206
  %is_pub335 = load i64, ptr %is_pub, align 8, !dbg !206
  %field336 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct334, i32 0, i32 0, !dbg !206
  store i64 %is_pub335, ptr %field336, align 8, !dbg !206
  %field337 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct334, i32 0, i32 1, !dbg !206
  store i64 %call, ptr %field337, align 8, !dbg !206
  %name338 = load ptr, ptr %name, align 8, !dbg !206
  %v.i64339 = ptrtoint ptr %name338 to i64, !dbg !206
  %field340 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct334, i32 0, i32 2, !dbg !206
  store i64 %v.i64339, ptr %field340, align 8, !dbg !206
  %field341 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct334, i32 0, i32 3, !dbg !206
  store i64 %call12, ptr %field341, align 8, !dbg !206
  %fields342 = load i64, ptr %fields, align 8, !dbg !206
  %field343 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct334, i32 0, i32 4, !dbg !206
  store i64 %fields342, ptr %field343, align 8, !dbg !206
  %methods344 = load i64, ptr %methods, align 8, !dbg !206
  %field345 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct334, i32 0, i32 5, !dbg !206
  store i64 %methods344, ptr %field345, align 8, !dbg !206
  %embeds346 = load i64, ptr %embeds, align 8, !dbg !206
  %field347 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct334, i32 0, i32 6, !dbg !206
  store i64 %embeds346, ptr %field347, align 8, !dbg !206
  %struct.i64348 = ptrtoint ptr %struct334 to i64, !dbg !206
  ret i64 %struct.i64348, !dbg !206

then323:                                          ; preds = %else316
  %self326 = load i64, ptr %self, align 8, !dbg !183
  %concat327 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !183
  %concat.i64328 = ptrtoint ptr %concat327 to i64, !dbg !183
  %concat329 = call ptr @__vela_string_concat(i64 %concat.i64328, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !183
  %concat.i64330 = ptrtoint ptr %concat329 to i64, !dbg !183
  %call331 = call i64 @Parser.error(i64 %self326, i64 %call, i64 %concat.i64330), !dbg !183
  br label %merge325, !dbg !183

else324:                                          ; preds = %else316
  br label %merge325, !dbg !183

merge325:                                         ; preds = %else324, %then323
  %ifval332 = phi i64 [ %call331, %then323 ], [ 0, %else324 ], !dbg !183
  br label %merge317, !dbg !183
}

declare i64 @TokenKind.KwEnum()

declare i64 @Decl.Enum(i64)

define i64 @Parser.parse_enum_decl(ptr %0, i1 %1) !dbg !207 {
entry:
  %self = alloca ptr, align 8, !dbg !206
  store ptr %0, ptr %self, align 8, !dbg !206
  %is_pub = alloca i64, align 8, !dbg !206
  %p.i64 = zext i1 %1 to i64, !dbg !206
  store i64 %p.i64, ptr %is_pub, align 8, !dbg !206
  %self1 = load i64, ptr %self, align 8, !dbg !220
  %etag = call i64 @TokenKind.KwEnum(), !dbg !220
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !220
  %enum_pos = alloca i64, align 8, !dbg !220
  store i64 %call, ptr %enum_pos, align 8, !dbg !220
    #dbg_declare(ptr %enum_pos, !209, !DIExpression(), !221)
  %name = alloca ptr, align 8, !dbg !222
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !222
    #dbg_declare(ptr %name, !210, !DIExpression(), !223)
  %self2 = load i64, ptr %self, align 8, !dbg !222
  %etag3 = call i64 @TokenKind.Ident(), !dbg !222
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !222
  %cond = trunc i64 %call4 to i1, !dbg !222
  br i1 %cond, label %then, label %else, !dbg !222

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !224
  %call6 = call i64 @Parser.advance_lexeme(i64 %self5), !dbg !224
  store i64 %call6, ptr %name, align 8, !dbg !224
  br label %merge, !dbg !224

else:                                             ; preds = %entry
  %self7 = load i64, ptr %self, align 8, !dbg !224
  %self8 = load i64, ptr %self, align 8, !dbg !224
  %call9 = call i64 @Parser.cur_pos(i64 %self8), !dbg !224
  %call10 = call i64 @Parser.error(i64 %self7, i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !224
  br label %merge, !dbg !224

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ %call10, %else ], !dbg !224
  %self11 = load i64, ptr %self, align 8, !dbg !225
  %call12 = call i64 @Parser.parse_type_params(i64 %self11), !dbg !225
  %type_params = alloca i64, align 8, !dbg !225
  store i64 %call12, ptr %type_params, align 8, !dbg !225
    #dbg_declare(ptr %type_params, !211, !DIExpression(), !226)
  %self13 = load i64, ptr %self, align 8, !dbg !225
  %call14 = call i64 @Parser.skip_newlines(i64 %self13), !dbg !225
  %self15 = load i64, ptr %self, align 8, !dbg !225
  %etag16 = call i64 @TokenKind.LBrace(), !dbg !225
  %call17 = call i64 @Parser.expect(i64 %self15, i64 %etag16), !dbg !225
  %self18 = load i64, ptr %self, align 8, !dbg !225
  %call19 = call i64 @Parser.skip_newlines(i64 %self18), !dbg !225
  %variants = alloca i64, align 8, !dbg !227
  %call20 = call i64 @List.new(), !dbg !227
  store i64 %call20, ptr %variants, align 8, !dbg !227
    #dbg_declare(ptr %variants, !212, !DIExpression(), !228)
  %rb = alloca i64, align 8, !dbg !229
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !229
    #dbg_declare(ptr %rb, !213, !DIExpression(), !230)
  %steps = alloca i64, align 8, !dbg !231
  store i64 0, ptr %steps, align 8, !dbg !231
    #dbg_declare(ptr %steps, !214, !DIExpression(), !232)
  br label %while.cond, !dbg !233

while.cond:                                       ; preds = %merge248, %merge132, %merge
  %self21 = load i64, ptr %self, align 8, !dbg !233
  %call22 = call i64 @Parser.at_end(i64 %self21), !dbg !233
  %not.cmp = icmp eq i64 %call22, 0, !dbg !233
  %not = zext i1 %not.cmp to i64, !dbg !233
  %cond23 = trunc i64 %not to i1, !dbg !233
  br i1 %cond23, label %while.body, label %while.end, !dbg !233

while.body:                                       ; preds = %while.cond
  %steps24 = load i64, ptr %steps, align 8, !dbg !233
  %ge = icmp sge i64 %steps24, 20000, !dbg !233
  %ge.i64 = zext i1 %ge to i64, !dbg !233
  %cond25 = trunc i64 %ge.i64 to i1, !dbg !233
  br i1 %cond25, label %then26, label %else27, !dbg !233

while.end:                                        ; preds = %then48, %then40, %then26, %while.cond
  %self265 = load i64, ptr %self, align 8, !dbg !234
  %etag266 = call i64 @TokenKind.RBrace(), !dbg !234
  %call267 = call i64 @Parser.check(i64 %self265, i64 %etag266), !dbg !234
  %cond268 = trunc i64 %call267 to i1, !dbg !234
  br i1 %cond268, label %then269, label %else270, !dbg !234

then26:                                           ; preds = %while.body
  %self29 = load i64, ptr %self, align 8, !dbg !233
  %self30 = load i64, ptr %self, align 8, !dbg !233
  %call31 = call i64 @Parser.cur_pos(i64 %self30), !dbg !233
  %call32 = call i64 @Parser.error(i64 %self29, i64 %call31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !233
  br label %while.end, !dbg !235

else27:                                           ; preds = %while.body
  br label %merge28, !dbg !235

merge28:                                          ; preds = %else27, %post.break
  %ifval33 = phi i64 [ 0, %post.break ], [ 0, %else27 ], !dbg !235
  %cur = load i64, ptr %steps, align 8, !dbg !236
  %addaug = add i64 %cur, 1, !dbg !236
  store i64 %addaug, ptr %steps, align 8, !dbg !236
  %self34 = load i64, ptr %self, align 8, !dbg !236
  %call35 = call i64 @Parser.skip_newlines(i64 %self34), !dbg !236
  %self36 = load i64, ptr %self, align 8, !dbg !236
  %etag37 = call i64 @TokenKind.RBrace(), !dbg !236
  %call38 = call i64 @Parser.check(i64 %self36, i64 %etag37), !dbg !236
  %cond39 = trunc i64 %call38 to i1, !dbg !236
  br i1 %cond39, label %then40, label %else41, !dbg !236

post.break:                                       ; No predecessors!
  br label %merge28, !dbg !235

then40:                                           ; preds = %merge28
  br label %while.end, !dbg !237

else41:                                           ; preds = %merge28
  br label %merge42, !dbg !237

merge42:                                          ; preds = %else41, %post.break43
  %ifval44 = phi i64 [ 0, %post.break43 ], [ 0, %else41 ], !dbg !237
  %self45 = load i64, ptr %self, align 8, !dbg !237
  %call46 = call i64 @Parser.is_decl_start(i64 %self45), !dbg !237
  %cond47 = trunc i64 %call46 to i1, !dbg !237
  br i1 %cond47, label %then48, label %else49, !dbg !237

post.break43:                                     ; No predecessors!
  br label %merge42, !dbg !237

then48:                                           ; preds = %merge42
  %self51 = load i64, ptr %self, align 8, !dbg !237
  %self52 = load i64, ptr %self, align 8, !dbg !237
  %call53 = call i64 @Parser.cur_pos(i64 %self52), !dbg !237
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !237
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !237
  %concat54 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !237
  %concat.i6455 = ptrtoint ptr %concat54 to i64, !dbg !237
  %call56 = call i64 @Parser.error(i64 %self51, i64 %call53, i64 %concat.i6455), !dbg !237
  br label %while.end, !dbg !238

else49:                                           ; preds = %merge42
  br label %merge50, !dbg !238

merge50:                                          ; preds = %else49, %post.break57
  %ifval58 = phi i64 [ 0, %post.break57 ], [ 0, %else49 ], !dbg !238
  %self59 = load i64, ptr %self, align 8, !dbg !239
  %xm.ptr = inttoptr i64 %self59 to ptr, !dbg !239
  %fget = call i64 @Parser.__field_get_pos(ptr %xm.ptr), !dbg !239
  %before = alloca i64, align 8, !dbg !239
  store i64 %fget, ptr %before, align 8, !dbg !239
    #dbg_declare(ptr %before, !215, !DIExpression(), !240)
  %self60 = load i64, ptr %self, align 8, !dbg !239
  %etag61 = call i64 @TokenKind.Ident(), !dbg !239
  %call62 = call i64 @Parser.check(i64 %self60, i64 %etag61), !dbg !239
  %not.cmp63 = icmp eq i64 %call62, 0, !dbg !239
  %not64 = zext i1 %not.cmp63 to i64, !dbg !239
  %cond65 = trunc i64 %not64 to i1, !dbg !239
  br i1 %cond65, label %then66, label %else67, !dbg !239

post.break57:                                     ; No predecessors!
  br label %merge50, !dbg !238

then66:                                           ; preds = %merge50
  %self69 = load i64, ptr %self, align 8, !dbg !239
  %self70 = load i64, ptr %self, align 8, !dbg !239
  %call71 = call i64 @Parser.cur_pos(i64 %self70), !dbg !239
  %call72 = call i64 @Parser.error(i64 %self69, i64 %call71, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !239
  br label %while.cond73, !dbg !241

else67:                                           ; preds = %merge50
  br label %merge68, !dbg !242

merge68:                                          ; preds = %else67, %post.cont
  %ifval136 = phi i64 [ 0, %post.cont ], [ 0, %else67 ], !dbg !242
  %self137 = load i64, ptr %self, align 8, !dbg !243
  %call138 = call i64 @Parser.cur_pos(i64 %self137), !dbg !243
  %variant_pos = alloca i64, align 8, !dbg !243
  store i64 %call138, ptr %variant_pos, align 8, !dbg !243
    #dbg_declare(ptr %variant_pos, !216, !DIExpression(), !244)
  %self139 = load i64, ptr %self, align 8, !dbg !245
  %call140 = call i64 @Parser.advance_lexeme(i64 %self139), !dbg !245
  %variant_name = alloca i64, align 8, !dbg !245
  store i64 %call140, ptr %variant_name, align 8, !dbg !245
    #dbg_declare(ptr %variant_name, !217, !DIExpression(), !246)
  %types = alloca i64, align 8, !dbg !247
  %call141 = call i64 @List.new(), !dbg !247
  store i64 %call141, ptr %types, align 8, !dbg !247
    #dbg_declare(ptr %types, !218, !DIExpression(), !248)
  %self142 = load i64, ptr %self, align 8, !dbg !247
  %etag143 = call i64 @TokenKind.LParen(), !dbg !247
  %call144 = call i64 @Parser.check(i64 %self142, i64 %etag143), !dbg !247
  %cond145 = trunc i64 %call144 to i1, !dbg !247
  br i1 %cond145, label %then146, label %else147, !dbg !247

while.cond73:                                     ; preds = %while.body74, %then66
  %self76 = load i64, ptr %self, align 8, !dbg !241
  %call77 = call i64 @Parser.at_end(i64 %self76), !dbg !241
  %not.cmp78 = icmp eq i64 %call77, 0, !dbg !241
  %not79 = zext i1 %not.cmp78 to i64, !dbg !241
  %and.l = trunc i64 %not79 to i1, !dbg !241
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !241

while.body74:                                     ; preds = %and.merge97
  %self105 = load i64, ptr %self, align 8, !dbg !241
  %call106 = call i64 @Parser.advance(i64 %self105), !dbg !241
  br label %while.cond73, !dbg !241

while.end75:                                      ; preds = %and.merge97
  %self107 = load i64, ptr %self, align 8, !dbg !241
  %etag108 = call i64 @TokenKind.Newline(), !dbg !241
  %call109 = call i64 @Parser.check(i64 %self107, i64 %etag108), !dbg !241
  %cond110 = trunc i64 %call109 to i1, !dbg !241
  br i1 %cond110, label %then111, label %else112, !dbg !241

and.rhs:                                          ; preds = %while.cond73
  %self80 = load i64, ptr %self, align 8, !dbg !241
  %etag81 = call i64 @TokenKind.Newline(), !dbg !241
  %call82 = call i64 @Parser.check(i64 %self80, i64 %etag81), !dbg !241
  %not.cmp83 = icmp eq i64 %call82, 0, !dbg !241
  %not84 = zext i1 %not.cmp83 to i64, !dbg !241
  %and.r = trunc i64 %not84 to i1, !dbg !241
  br label %and.merge, !dbg !241

and.merge:                                        ; preds = %and.rhs, %while.cond73
  %and = phi i64 [ 0, %while.cond73 ], [ %not84, %and.rhs ], !dbg !241
  %and.l85 = trunc i64 %and to i1, !dbg !241
  br i1 %and.l85, label %and.rhs86, label %and.merge87, !dbg !241

and.rhs86:                                        ; preds = %and.merge
  %self88 = load i64, ptr %self, align 8, !dbg !241
  %etag89 = call i64 @TokenKind.RBrace(), !dbg !241
  %call90 = call i64 @Parser.check(i64 %self88, i64 %etag89), !dbg !241
  %not.cmp91 = icmp eq i64 %call90, 0, !dbg !241
  %not92 = zext i1 %not.cmp91 to i64, !dbg !241
  %and.r93 = trunc i64 %not92 to i1, !dbg !241
  br label %and.merge87, !dbg !241

and.merge87:                                      ; preds = %and.rhs86, %and.merge
  %and94 = phi i64 [ 0, %and.merge ], [ %not92, %and.rhs86 ], !dbg !241
  %and.l95 = trunc i64 %and94 to i1, !dbg !241
  br i1 %and.l95, label %and.rhs96, label %and.merge97, !dbg !241

and.rhs96:                                        ; preds = %and.merge87
  %self98 = load i64, ptr %self, align 8, !dbg !241
  %call99 = call i64 @Parser.is_decl_start(i64 %self98), !dbg !241
  %not.cmp100 = icmp eq i64 %call99, 0, !dbg !241
  %not101 = zext i1 %not.cmp100 to i64, !dbg !241
  %and.r102 = trunc i64 %not101 to i1, !dbg !241
  br label %and.merge97, !dbg !241

and.merge97:                                      ; preds = %and.rhs96, %and.merge87
  %and103 = phi i64 [ 0, %and.merge87 ], [ %not101, %and.rhs96 ], !dbg !241
  %cond104 = trunc i64 %and103 to i1, !dbg !241
  br i1 %cond104, label %while.body74, label %while.end75, !dbg !241

then111:                                          ; preds = %while.end75
  %self114 = load i64, ptr %self, align 8, !dbg !241
  %call115 = call i64 @Parser.advance(i64 %self114), !dbg !241
  br label %merge113, !dbg !241

else112:                                          ; preds = %while.end75
  br label %merge113, !dbg !241

merge113:                                         ; preds = %else112, %then111
  %ifval116 = phi i64 [ %call115, %then111 ], [ 0, %else112 ], !dbg !241
  %self117 = load i64, ptr %self, align 8, !dbg !241
  %xm.ptr118 = inttoptr i64 %self117 to ptr, !dbg !241
  %fget119 = call i64 @Parser.__field_get_pos(ptr %xm.ptr118), !dbg !241
  %eq = icmp eq i64 %fget119, %fget, !dbg !241
  %eq.i64 = zext i1 %eq to i64, !dbg !241
  %and.l120 = trunc i64 %eq.i64 to i1, !dbg !241
  br i1 %and.l120, label %and.rhs121, label %and.merge122, !dbg !241

and.rhs121:                                       ; preds = %merge113
  %self123 = load i64, ptr %self, align 8, !dbg !241
  %call124 = call i64 @Parser.at_end(i64 %self123), !dbg !241
  %not.cmp125 = icmp eq i64 %call124, 0, !dbg !241
  %not126 = zext i1 %not.cmp125 to i64, !dbg !241
  %and.r127 = trunc i64 %not126 to i1, !dbg !241
  br label %and.merge122, !dbg !241

and.merge122:                                     ; preds = %and.rhs121, %merge113
  %and128 = phi i64 [ 0, %merge113 ], [ %not126, %and.rhs121 ], !dbg !241
  %cond129 = trunc i64 %and128 to i1, !dbg !241
  br i1 %cond129, label %then130, label %else131, !dbg !241

then130:                                          ; preds = %and.merge122
  %self133 = load i64, ptr %self, align 8, !dbg !241
  %call134 = call i64 @Parser.advance(i64 %self133), !dbg !241
  br label %merge132, !dbg !241

else131:                                          ; preds = %and.merge122
  br label %merge132, !dbg !241

merge132:                                         ; preds = %else131, %then130
  %ifval135 = phi i64 [ %call134, %then130 ], [ 0, %else131 ], !dbg !241
  br label %while.cond, !dbg !242

post.cont:                                        ; No predecessors!
  br label %merge68, !dbg !242

then146:                                          ; preds = %merge68
  %self149 = load i64, ptr %self, align 8, !dbg !247
  %call150 = call i64 @Parser.advance(i64 %self149), !dbg !247
  %tuple_steps = alloca i64, align 8, !dbg !249
  store i64 0, ptr %tuple_steps, align 8, !dbg !249
    #dbg_declare(ptr %tuple_steps, !219, !DIExpression(), !250)
  br label %while.cond151, !dbg !251

else147:                                          ; preds = %merge68
  br label %merge148, !dbg !234

merge148:                                         ; preds = %else147, %while.end153
  %ifval232 = phi i64 [ %call231, %while.end153 ], [ 0, %else147 ], !dbg !234
  %variants233 = load i64, ptr %variants, align 8, !dbg !234
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !234
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !234
  store i64 %call140, ptr %field, align 8, !dbg !234
  %field234 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !234
  store i64 %call138, ptr %field234, align 8, !dbg !234
  %types235 = load i64, ptr %types, align 8, !dbg !234
  %field236 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !234
  store i64 %types235, ptr %field236, align 8, !dbg !234
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !234
  %call237 = call i64 @List.push(i64 %variants233, i64 %struct.i64), !dbg !234
  %self238 = load i64, ptr %self, align 8, !dbg !234
  %call239 = call i64 @Parser.expect_newline(i64 %self238), !dbg !234
  %self240 = load i64, ptr %self, align 8, !dbg !234
  %xm.ptr241 = inttoptr i64 %self240 to ptr, !dbg !234
  %fget242 = call i64 @Parser.__field_get_pos(ptr %xm.ptr241), !dbg !234
  %eq243 = icmp eq i64 %fget242, %fget, !dbg !234
  %eq.i64244 = zext i1 %eq243 to i64, !dbg !234
  %cond245 = trunc i64 %eq.i64244 to i1, !dbg !234
  br i1 %cond245, label %then246, label %else247, !dbg !234

while.cond151:                                    ; preds = %merge208, %then146
  %self154 = load i64, ptr %self, align 8, !dbg !251
  %etag155 = call i64 @TokenKind.RParen(), !dbg !251
  %call156 = call i64 @Parser.check(i64 %self154, i64 %etag155), !dbg !251
  %not.cmp157 = icmp eq i64 %call156, 0, !dbg !251
  %not158 = zext i1 %not.cmp157 to i64, !dbg !251
  %and.l159 = trunc i64 %not158 to i1, !dbg !251
  br i1 %and.l159, label %and.rhs160, label %and.merge161, !dbg !251

while.body152:                                    ; preds = %and.merge161
  %tuple_steps169 = load i64, ptr %tuple_steps, align 8, !dbg !251
  %ge170 = icmp sge i64 %tuple_steps169, 512, !dbg !251
  %ge.i64171 = zext i1 %ge170 to i64, !dbg !251
  %cond172 = trunc i64 %ge.i64171 to i1, !dbg !251
  br i1 %cond172, label %then173, label %else174, !dbg !251

while.end153:                                     ; preds = %then197, %then173, %and.merge161
  %self229 = load i64, ptr %self, align 8, !dbg !234
  %etag230 = call i64 @TokenKind.RParen(), !dbg !234
  %call231 = call i64 @Parser.expect(i64 %self229, i64 %etag230), !dbg !234
  br label %merge148, !dbg !234

and.rhs160:                                       ; preds = %while.cond151
  %self162 = load i64, ptr %self, align 8, !dbg !251
  %call163 = call i64 @Parser.at_end(i64 %self162), !dbg !251
  %not.cmp164 = icmp eq i64 %call163, 0, !dbg !251
  %not165 = zext i1 %not.cmp164 to i64, !dbg !251
  %and.r166 = trunc i64 %not165 to i1, !dbg !251
  br label %and.merge161, !dbg !251

and.merge161:                                     ; preds = %and.rhs160, %while.cond151
  %and167 = phi i64 [ 0, %while.cond151 ], [ %not165, %and.rhs160 ], !dbg !251
  %cond168 = trunc i64 %and167 to i1, !dbg !251
  br i1 %cond168, label %while.body152, label %while.end153, !dbg !251

then173:                                          ; preds = %while.body152
  %self176 = load i64, ptr %self, align 8, !dbg !251
  %self177 = load i64, ptr %self, align 8, !dbg !251
  %call178 = call i64 @Parser.cur_pos(i64 %self177), !dbg !251
  %call179 = call i64 @Parser.error(i64 %self176, i64 %call178, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !251
  br label %while.end153, !dbg !252

else174:                                          ; preds = %while.body152
  br label %merge175, !dbg !252

merge175:                                         ; preds = %else174, %post.break180
  %ifval181 = phi i64 [ 0, %post.break180 ], [ 0, %else174 ], !dbg !252
  %cur182 = load i64, ptr %tuple_steps, align 8, !dbg !253
  %addaug183 = add i64 %cur182, 1, !dbg !253
  store i64 %addaug183, ptr %tuple_steps, align 8, !dbg !253
  %types184 = load i64, ptr %types, align 8, !dbg !253
  %call185 = call i64 @List.len(i64 %types184), !dbg !253
  %gt = icmp sgt i64 %call185, 0, !dbg !253
  %gt.i64 = zext i1 %gt to i64, !dbg !253
  %cond186 = trunc i64 %gt.i64 to i1, !dbg !253
  br i1 %cond186, label %then187, label %else188, !dbg !253

post.break180:                                    ; No predecessors!
  br label %merge175, !dbg !252

then187:                                          ; preds = %merge175
  %self190 = load i64, ptr %self, align 8, !dbg !253
  %etag191 = call i64 @TokenKind.Comma(), !dbg !253
  %call192 = call i64 @Parser.expect(i64 %self190, i64 %etag191), !dbg !253
  %self193 = load i64, ptr %self, align 8, !dbg !253
  %etag194 = call i64 @TokenKind.RParen(), !dbg !253
  %call195 = call i64 @Parser.check(i64 %self193, i64 %etag194), !dbg !253
  %cond196 = trunc i64 %call195 to i1, !dbg !253
  br i1 %cond196, label %then197, label %else198, !dbg !253

else188:                                          ; preds = %merge175
  br label %merge189, !dbg !234

merge189:                                         ; preds = %else188, %merge199
  %ifval202 = phi i64 [ %ifval201, %merge199 ], [ 0, %else188 ], !dbg !234
  %self203 = load i64, ptr %self, align 8, !dbg !234
  %call204 = call i64 @Parser.is_type_start_token(i64 %self203), !dbg !234
  %cond205 = trunc i64 %call204 to i1, !dbg !234
  br i1 %cond205, label %then206, label %else207, !dbg !234

then197:                                          ; preds = %then187
  br label %while.end153, !dbg !234

else198:                                          ; preds = %then187
  br label %merge199, !dbg !234

merge199:                                         ; preds = %else198, %post.break200
  %ifval201 = phi i64 [ 0, %post.break200 ], [ 0, %else198 ], !dbg !234
  br label %merge189, !dbg !234

post.break200:                                    ; No predecessors!
  br label %merge199, !dbg !234

then206:                                          ; preds = %merge189
  %types209 = load i64, ptr %types, align 8, !dbg !234
  %self210 = load i64, ptr %self, align 8, !dbg !234
  %call211 = call i64 @Parser.parse_type(i64 %self210), !dbg !234
  %call212 = call i64 @List.push(i64 %types209, i64 %call211), !dbg !234
  br label %merge208, !dbg !234

else207:                                          ; preds = %merge189
  %self213 = load i64, ptr %self, align 8, !dbg !234
  %self214 = load i64, ptr %self, align 8, !dbg !234
  %call215 = call i64 @Parser.cur_pos(i64 %self214), !dbg !234
  %call216 = call i64 @Parser.error(i64 %self213, i64 %call215, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !234
  %self217 = load i64, ptr %self, align 8, !dbg !234
  %call218 = call i64 @Parser.at_end(i64 %self217), !dbg !234
  %not.cmp219 = icmp eq i64 %call218, 0, !dbg !234
  %not220 = zext i1 %not.cmp219 to i64, !dbg !234
  %cond221 = trunc i64 %not220 to i1, !dbg !234
  br i1 %cond221, label %then222, label %else223, !dbg !234

merge208:                                         ; preds = %merge224, %then206
  %ifval228 = phi i64 [ %call212, %then206 ], [ %ifval227, %merge224 ], !dbg !234
  br label %while.cond151, !dbg !234

then222:                                          ; preds = %else207
  %self225 = load i64, ptr %self, align 8, !dbg !234
  %call226 = call i64 @Parser.advance(i64 %self225), !dbg !234
  br label %merge224, !dbg !234

else223:                                          ; preds = %else207
  br label %merge224, !dbg !234

merge224:                                         ; preds = %else223, %then222
  %ifval227 = phi i64 [ %call226, %then222 ], [ 0, %else223 ], !dbg !234
  br label %merge208, !dbg !234

then246:                                          ; preds = %merge148
  %self249 = load i64, ptr %self, align 8, !dbg !234
  %self250 = load i64, ptr %self, align 8, !dbg !234
  %call251 = call i64 @Parser.cur_pos(i64 %self250), !dbg !234
  %call252 = call i64 @Parser.error(i64 %self249, i64 %call251, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !234
  %self253 = load i64, ptr %self, align 8, !dbg !234
  %call254 = call i64 @Parser.at_end(i64 %self253), !dbg !234
  %not.cmp255 = icmp eq i64 %call254, 0, !dbg !234
  %not256 = zext i1 %not.cmp255 to i64, !dbg !234
  %cond257 = trunc i64 %not256 to i1, !dbg !234
  br i1 %cond257, label %then258, label %else259, !dbg !234

else247:                                          ; preds = %merge148
  br label %merge248, !dbg !234

merge248:                                         ; preds = %else247, %merge260
  %ifval264 = phi i64 [ %ifval263, %merge260 ], [ 0, %else247 ], !dbg !234
  br label %while.cond, !dbg !234

then258:                                          ; preds = %then246
  %self261 = load i64, ptr %self, align 8, !dbg !234
  %call262 = call i64 @Parser.advance(i64 %self261), !dbg !234
  br label %merge260, !dbg !234

else259:                                          ; preds = %then246
  br label %merge260, !dbg !234

merge260:                                         ; preds = %else259, %then258
  %ifval263 = phi i64 [ %call262, %then258 ], [ 0, %else259 ], !dbg !234
  br label %merge248, !dbg !234

then269:                                          ; preds = %while.end
  %self272 = load i64, ptr %self, align 8, !dbg !234
  %call273 = call i64 @Parser.advance(i64 %self272), !dbg !234
  br label %merge271, !dbg !234

else270:                                          ; preds = %while.end
  %self274 = load i64, ptr %self, align 8, !dbg !234
  %call275 = call i64 @Parser.at_end(i64 %self274), !dbg !234
  %cond276 = trunc i64 %call275 to i1, !dbg !234
  br i1 %cond276, label %then277, label %else278, !dbg !234

merge271:                                         ; preds = %merge279, %then269
  %ifval287 = phi i64 [ %call273, %then269 ], [ %ifval286, %merge279 ], !dbg !234
  %struct288 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !254
  %is_pub289 = load i64, ptr %is_pub, align 8, !dbg !254
  %field290 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct288, i32 0, i32 0, !dbg !254
  store i64 %is_pub289, ptr %field290, align 8, !dbg !254
  %field291 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct288, i32 0, i32 1, !dbg !254
  store i64 %call, ptr %field291, align 8, !dbg !254
  %name292 = load ptr, ptr %name, align 8, !dbg !254
  %v.i64 = ptrtoint ptr %name292 to i64, !dbg !254
  %field293 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct288, i32 0, i32 2, !dbg !254
  store i64 %v.i64, ptr %field293, align 8, !dbg !254
  %field294 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct288, i32 0, i32 3, !dbg !254
  store i64 %call12, ptr %field294, align 8, !dbg !254
  %variants295 = load i64, ptr %variants, align 8, !dbg !254
  %field296 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct288, i32 0, i32 4, !dbg !254
  store i64 %variants295, ptr %field296, align 8, !dbg !254
  %struct.i64297 = ptrtoint ptr %struct288 to i64, !dbg !254
  ret i64 %struct.i64297, !dbg !254

then277:                                          ; preds = %else270
  %self280 = load i64, ptr %self, align 8, !dbg !234
  %concat281 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !234
  %concat.i64282 = ptrtoint ptr %concat281 to i64, !dbg !234
  %concat283 = call ptr @__vela_string_concat(i64 %concat.i64282, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !234
  %concat.i64284 = ptrtoint ptr %concat283 to i64, !dbg !234
  %call285 = call i64 @Parser.error(i64 %self280, i64 %call, i64 %concat.i64284), !dbg !234
  br label %merge279, !dbg !234

else278:                                          ; preds = %else270
  br label %merge279, !dbg !234

merge279:                                         ; preds = %else278, %then277
  %ifval286 = phi i64 [ %call285, %then277 ], [ 0, %else278 ], !dbg !234
  br label %merge271, !dbg !234
}

declare i64 @TokenKind.KwImpl()

declare i64 @Decl.Impl(i64)

declare i64 @Parser.parse_impl_decl(i64)

declare i64 @TokenKind.KwTrait()

declare i64 @Decl.Trait(i64)

declare i64 @Parser.parse_trait_decl(i64, i64)

declare i64 @TokenKind.KwUse()

declare i64 @Decl.Use(i64)

declare i64 @Parser.parse_use_decl(i64)

declare i64 @TokenKind.KwTest()

declare i64 @Decl.Test(i64)

declare i64 @Parser.parse_test_decl(i64)

declare i64 @TokenKind.KwType()

declare i64 @Decl.TypeAlias(i64)

declare i64 @Parser.parse_type_alias(i64, i64)

declare i64 @TokenKind.KwConst()

declare i64 @Decl.Const(i64)

declare i64 @Parser.parse_module_const(i64, i64)

declare i64 @TokenKind.KwVar()

declare i64 @Decl.Var(i64)

declare i64 @Parser.parse_module_var(i64, i64)

declare i64 @Parser.__field_set_pending_annotations(i64, i64)

declare ptr @__vela_string_concat(ptr, ptr)

declare i64 @Parser.expect_pos(i64, i64)

declare i64 @TokenKind.Ident()

declare i64 @TokenKind.LParen()

declare i64 @TokenKind.RParen()

declare i64 @TokenKind.StringLit()

declare i64 @TokenKind.Assign()

declare i64 @TokenKind.KwTrue()

declare i64 @TokenKind.KwFalse()

declare i64 @TokenKind.LBracket()

declare i64 @TokenKind.RBracket()

declare ptr @__vela_i64_to_string(i64)

declare i64 @Parser.parse_type_params(i64)

declare i64 @Parser.parse_params(i64)

declare i64 @TokenKind.LBrace()

declare i64 @TokenKind.Newline()

declare i64 @TokenKind.KwWhere()

declare i64 @TokenKind.EOF()

declare i64 @Parser.is_decl_start(i64)

declare i64 @Parser.parse_where_clauses(i64)

declare i64 @Parser.parse_block(i64)

define ptr @Parser.consume_annotations(ptr %0) !dbg !144 {
entry:
  %self = alloca ptr, align 8, !dbg !141
  store ptr %0, ptr %self, align 8, !dbg !141
  %self1 = load i64, ptr %self, align 8, !dbg !255
  %xm.ptr = inttoptr i64 %self1 to ptr, !dbg !255
  %fget = call i64 @Parser.__field_get_pending_annotations(ptr %xm.ptr), !dbg !255
  %anns = alloca i64, align 8, !dbg !255
  store i64 %fget, ptr %anns, align 8, !dbg !255
    #dbg_declare(ptr %anns, !146, !DIExpression(), !256)
  %call = call i64 @List.new(), !dbg !257
  %self2 = load i64, ptr %self, align 8, !dbg !257
  %fset = call i64 @Parser.__field_set_pending_annotations(i64 %self2, i64 %call), !dbg !257
  %ret.ptr = inttoptr i64 %fget to ptr, !dbg !143
  ret ptr %ret.ptr, !dbg !143
}

declare i64 @List.len(i64)

declare i64 @TokenKind.RBrace()

declare i64 @Parser.__field_get_pos(i64)

declare i64 @TypeExpr.Named(i64)

declare i64 @TokenKind.Colon()

declare i64 @Parser.parse_expr(i64)

declare i64 @Parser.expect_newline(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/parser/decl.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Parser.parse_string_content", linkageName: "Parser.parse_string_content", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 20, column: 9, scope: !2)
!6 = distinct !DISubprogram(name: "Parser.empty_block", linkageName: "Parser.empty_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 24, column: 9, scope: !6)
!8 = distinct !DISubprogram(name: "Parser.empty_use_decl", linkageName: "Parser.empty_use_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!9 = !DILocation(line: 28, column: 9, scope: !8)
!10 = distinct !DISubprogram(name: "Parser.skip_type_args", linkageName: "Parser.skip_type_args", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !11)
!11 = !{!12}
!12 = !DILocalVariable(name: "steps", scope: !10, file: !1, line: 36, type: !13)
!13 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!14 = !DILocation(line: 33, column: 13, scope: !10)
!15 = !DILocation(line: 36, column: 9, scope: !10)
!16 = !DILocation(line: 36, scope: !10)
!17 = !DILocation(line: 37, column: 9, scope: !10)
!18 = !DILocation(line: 56, column: 19, scope: !10)
!19 = !DILocation(line: 40, column: 17, scope: !10)
!20 = !DILocation(line: 45, column: 21, scope: !10)
!21 = distinct !DISubprogram(name: "Parser.parse_decl", linkageName: "Parser.parse_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !22)
!22 = !{!23, !24, !25, !26, !27}
!23 = !DILocalVariable(name: "start", scope: !21, file: !1, line: 62, type: !13)
!24 = !DILocalVariable(name: "has_annotations", scope: !21, file: !1, line: 67, type: !13)
!25 = !DILocalVariable(name: "ann", scope: !21, file: !1, line: 70, type: !13)
!26 = !DILocalVariable(name: "is_pub", scope: !21, file: !1, line: 78, type: !13)
!27 = !DILocalVariable(name: "effect", scope: !21, file: !1, line: 85, type: !13)
!28 = !DILocation(line: 62, column: 9, scope: !21)
!29 = !DILocation(line: 62, scope: !21)
!30 = !DILocation(line: 67, column: 9, scope: !21)
!31 = !DILocation(line: 67, scope: !21)
!32 = !DILocation(line: 68, column: 9, scope: !21)
!33 = !DILocation(line: 69, column: 29, scope: !21)
!34 = !DILocation(line: 70, column: 13, scope: !21)
!35 = !DILocation(line: 70, scope: !21)
!36 = !DILocation(line: 78, column: 9, scope: !21)
!37 = !DILocation(line: 78, scope: !21)
!38 = !DILocation(line: 72, column: 17, scope: !21)
!39 = !DILocation(line: 80, column: 20, scope: !21)
!40 = !DILocation(line: 85, column: 9, scope: !21)
!41 = !DILocation(line: 85, scope: !21)
!42 = !DILocation(line: 87, column: 20, scope: !21)
!43 = !DILocation(line: 91, column: 13, scope: !21)
!44 = !DILocation(line: 121, column: 34, scope: !21)
!45 = !DILocation(line: 94, column: 13, scope: !21)
!46 = !DILocation(line: 118, column: 13, scope: !21)
!47 = !DILocation(line: 97, column: 13, scope: !21)
!48 = !DILocation(line: 100, column: 13, scope: !21)
!49 = !DILocation(line: 103, column: 13, scope: !21)
!50 = !DILocation(line: 106, column: 13, scope: !21)
!51 = !DILocation(line: 109, column: 13, scope: !21)
!52 = !DILocation(line: 112, column: 13, scope: !21)
!53 = !DILocation(line: 115, column: 13, scope: !21)
!54 = !DILocation(line: 126, column: 9, scope: !21)
!55 = distinct !DISubprogram(name: "Parser.parse_simple_annotation", linkageName: "Parser.parse_simple_annotation", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !56)
!56 = !{!57, !58}
!57 = !DILocalVariable(name: "at_pos", scope: !55, file: !1, line: 133, type: !13)
!58 = !DILocalVariable(name: "name", scope: !55, file: !1, line: 138, type: !13)
!59 = !DILocation(line: 133, column: 9, scope: !55)
!60 = !DILocation(line: 133, scope: !55)
!61 = !DILocation(line: 136, column: 13, scope: !55)
!62 = !DILocation(line: 138, column: 9, scope: !55)
!63 = !DILocation(line: 138, scope: !55)
!64 = !DILocation(line: 141, column: 13, scope: !55)
!65 = !DILocation(line: 154, column: 13, scope: !55)
!66 = !DILocation(line: 159, column: 9, scope: !55)
!67 = distinct !DISubprogram(name: "Parser.parse_feature_decl", linkageName: "Parser.parse_feature_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !68)
!68 = !{!69, !70, !71, !72, !73}
!69 = !DILocalVariable(name: "feat_name", scope: !67, file: !1, line: 165, type: !13)
!70 = !DILocalVariable(name: "default_val", scope: !67, file: !1, line: 171, type: !13)
!71 = !DILocalVariable(name: "description", scope: !67, file: !1, line: 172, type: !13)
!72 = !DILocalVariable(name: "requires", scope: !67, file: !1, line: 173, type: !13)
!73 = !DILocalVariable(name: "key", scope: !67, file: !1, line: 182, type: !13)
!74 = !DILocation(line: 165, column: 9, scope: !67)
!75 = !DILocation(line: 165, scope: !67)
!76 = !DILocation(line: 167, column: 23, scope: !67)
!77 = !DILocation(line: 171, column: 9, scope: !67)
!78 = !DILocation(line: 171, scope: !67)
!79 = !DILocation(line: 172, column: 9, scope: !67)
!80 = !DILocation(line: 172, scope: !67)
!81 = !DILocation(line: 173, column: 9, scope: !67)
!82 = !DILocation(line: 173, scope: !67)
!83 = !DILocation(line: 175, column: 9, scope: !67)
!84 = !DILocation(line: 207, column: 25, scope: !67)
!85 = !DILocation(line: 219, column: 9, scope: !67)
!86 = !DILocation(line: 177, column: 47, scope: !67)
!87 = !DILocation(line: 180, column: 17, scope: !67)
!88 = !DILocation(line: 182, column: 13, scope: !67)
!89 = !DILocation(line: 182, scope: !67)
!90 = !DILocation(line: 189, column: 33, scope: !67)
!91 = !DILocation(line: 186, column: 33, scope: !67)
!92 = !DILocation(line: 196, column: 33, scope: !67)
!93 = !DILocation(line: 202, column: 17, scope: !67)
!94 = distinct !DISubprogram(name: "Parser.parse_fn_decl", linkageName: "Parser.parse_fn_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !95)
!95 = !{!96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106}
!96 = !DILocalVariable(name: "fn_pos", scope: !94, file: !1, line: 223, type: !13)
!97 = !DILocalVariable(name: "name", scope: !94, file: !1, line: 224, type: !13)
!98 = !DILocalVariable(name: "type_params", scope: !94, file: !1, line: 231, type: !13)
!99 = !DILocalVariable(name: "params", scope: !94, file: !1, line: 232, type: !13)
!100 = !DILocalVariable(name: "open_steps", scope: !94, file: !1, line: 238, type: !13)
!101 = !DILocalVariable(name: "close_steps", scope: !94, file: !1, line: 253, type: !13)
!102 = !DILocalVariable(name: "ret_type", scope: !94, file: !1, line: 263, type: !13)
!103 = !DILocalVariable(name: "where_clauses", scope: !94, file: !1, line: 275, type: !13)
!104 = !DILocalVariable(name: "has_body", scope: !94, file: !1, line: 281, type: !13)
!105 = !DILocalVariable(name: "body_block", scope: !94, file: !1, line: 282, type: !13)
!106 = !DILocalVariable(name: "body", scope: !94, file: !1, line: 283, type: !13)
!107 = !DILocation(line: 223, column: 9, scope: !94)
!108 = !DILocation(line: 223, scope: !94)
!109 = !DILocation(line: 224, column: 9, scope: !94)
!110 = !DILocation(line: 224, scope: !94)
!111 = !DILocation(line: 226, column: 18, scope: !94)
!112 = !DILocation(line: 231, column: 9, scope: !94)
!113 = !DILocation(line: 231, scope: !94)
!114 = !DILocation(line: 232, column: 9, scope: !94)
!115 = !DILocation(line: 232, scope: !94)
!116 = !DILocation(line: 235, column: 20, scope: !94)
!117 = !DILocation(line: 238, column: 13, scope: !94)
!118 = !DILocation(line: 238, scope: !94)
!119 = !DILocation(line: 239, column: 13, scope: !94)
!120 = !DILocation(line: 245, column: 24, scope: !94)
!121 = !DILocation(line: 241, column: 28, scope: !94)
!122 = !DILocation(line: 256, column: 29, scope: !94)
!123 = !DILocation(line: 263, column: 9, scope: !94)
!124 = !DILocation(line: 263, scope: !94)
!125 = !DILocation(line: 253, column: 13, scope: !94)
!126 = !DILocation(line: 253, scope: !94)
!127 = !DILocation(line: 254, column: 13, scope: !94)
!128 = !DILocation(line: 266, column: 26, scope: !94)
!129 = !DILocation(line: 275, column: 9, scope: !94)
!130 = !DILocation(line: 275, scope: !94)
!131 = !DILocation(line: 277, column: 27, scope: !94)
!132 = !DILocation(line: 281, column: 9, scope: !94)
!133 = !DILocation(line: 281, scope: !94)
!134 = !DILocation(line: 282, column: 9, scope: !94)
!135 = !DILocation(line: 282, scope: !94)
!136 = !DILocation(line: 283, column: 9, scope: !94)
!137 = !DILocation(line: 283, scope: !94)
!138 = !DILocation(line: 285, column: 24, scope: !94)
!139 = !DILocation(line: 286, column: 22, scope: !94)
!140 = !DILocation(line: 287, column: 18, scope: !94)
!141 = !DILocation(line: 290, column: 9, scope: !94)
!142 = distinct !DISubprogram(name: "Parser.warn_unsupported_annotations", linkageName: "Parser.warn_unsupported_annotations", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!143 = !DILocation(line: 310, column: 9, scope: !144)
!144 = distinct !DISubprogram(name: "Parser.consume_annotations", linkageName: "Parser.consume_annotations", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !145)
!145 = !{!146}
!146 = !DILocalVariable(name: "anns", scope: !144, file: !1, line: 308, type: !13)
!147 = !DILocation(line: 317, column: 38, scope: !142)
!148 = distinct !DISubprogram(name: "Parser.parse_struct_decl", linkageName: "Parser.parse_struct_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !149)
!149 = !{!150, !151, !152, !153, !154, !155, !156, !157, !158, !159, !160, !161, !162, !163, !164}
!150 = !DILocalVariable(name: "struct_pos", scope: !148, file: !1, line: 322, type: !13)
!151 = !DILocalVariable(name: "name", scope: !148, file: !1, line: 323, type: !13)
!152 = !DILocalVariable(name: "type_params", scope: !148, file: !1, line: 329, type: !13)
!153 = !DILocalVariable(name: "fields", scope: !148, file: !1, line: 334, type: !13)
!154 = !DILocalVariable(name: "methods", scope: !148, file: !1, line: 335, type: !13)
!155 = !DILocalVariable(name: "embeds", scope: !148, file: !1, line: 336, type: !13)
!156 = !DILocalVariable(name: "rb", scope: !148, file: !1, line: 337, type: !13)
!157 = !DILocalVariable(name: "steps", scope: !148, file: !1, line: 338, type: !13)
!158 = !DILocalVariable(name: "before", scope: !148, file: !1, line: 354, type: !13)
!159 = !DILocalVariable(name: "member_pub", scope: !148, file: !1, line: 355, type: !13)
!160 = !DILocalVariable(name: "eff_name", scope: !148, file: !1, line: 365, type: !13)
!161 = !DILocalVariable(name: "field_pos", scope: !148, file: !1, line: 368, type: !13)
!162 = !DILocalVariable(name: "field_name", scope: !148, file: !1, line: 369, type: !13)
!163 = !DILocalVariable(name: "field_type", scope: !148, file: !1, line: 370, type: !13)
!164 = !DILocalVariable(name: "default_value", scope: !148, file: !1, line: 384, type: !13)
!165 = !DILocation(line: 322, column: 9, scope: !148)
!166 = !DILocation(line: 322, scope: !148)
!167 = !DILocation(line: 323, column: 9, scope: !148)
!168 = !DILocation(line: 323, scope: !148)
!169 = !DILocation(line: 325, column: 18, scope: !148)
!170 = !DILocation(line: 329, column: 9, scope: !148)
!171 = !DILocation(line: 329, scope: !148)
!172 = !DILocation(line: 334, column: 9, scope: !148)
!173 = !DILocation(line: 334, scope: !148)
!174 = !DILocation(line: 335, column: 9, scope: !148)
!175 = !DILocation(line: 335, scope: !148)
!176 = !DILocation(line: 336, column: 9, scope: !148)
!177 = !DILocation(line: 336, scope: !148)
!178 = !DILocation(line: 337, column: 9, scope: !148)
!179 = !DILocation(line: 337, scope: !148)
!180 = !DILocation(line: 338, column: 9, scope: !148)
!181 = !DILocation(line: 338, scope: !148)
!182 = !DILocation(line: 339, column: 9, scope: !148)
!183 = !DILocation(line: 398, column: 17, scope: !148)
!184 = !DILocation(line: 342, column: 17, scope: !148)
!185 = !DILocation(line: 344, column: 19, scope: !148)
!186 = !DILocation(line: 347, column: 17, scope: !148)
!187 = !DILocation(line: 351, column: 17, scope: !148)
!188 = !DILocation(line: 354, column: 13, scope: !148)
!189 = !DILocation(line: 354, scope: !148)
!190 = !DILocation(line: 355, column: 13, scope: !148)
!191 = !DILocation(line: 355, scope: !148)
!192 = !DILocation(line: 357, column: 28, scope: !148)
!193 = !DILocation(line: 365, column: 17, scope: !148)
!194 = !DILocation(line: 365, scope: !148)
!195 = !DILocation(line: 368, column: 17, scope: !148)
!196 = !DILocation(line: 368, scope: !148)
!197 = !DILocation(line: 369, column: 17, scope: !148)
!198 = !DILocation(line: 369, scope: !148)
!199 = !DILocation(line: 370, column: 17, scope: !148)
!200 = !DILocation(line: 370, scope: !148)
!201 = !DILocation(line: 387, column: 35, scope: !148)
!202 = !DILocation(line: 374, column: 36, scope: !148)
!203 = !DILocation(line: 381, column: 36, scope: !148)
!204 = !DILocation(line: 384, column: 17, scope: !148)
!205 = !DILocation(line: 384, scope: !148)
!206 = !DILocation(line: 420, column: 9, scope: !148)
!207 = distinct !DISubprogram(name: "Parser.parse_enum_decl", linkageName: "Parser.parse_enum_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !208)
!208 = !{!209, !210, !211, !212, !213, !214, !215, !216, !217, !218, !219}
!209 = !DILocalVariable(name: "enum_pos", scope: !207, file: !1, line: 432, type: !13)
!210 = !DILocalVariable(name: "name", scope: !207, file: !1, line: 433, type: !13)
!211 = !DILocalVariable(name: "type_params", scope: !207, file: !1, line: 439, type: !13)
!212 = !DILocalVariable(name: "variants", scope: !207, file: !1, line: 444, type: !13)
!213 = !DILocalVariable(name: "rb", scope: !207, file: !1, line: 445, type: !13)
!214 = !DILocalVariable(name: "steps", scope: !207, file: !1, line: 446, type: !13)
!215 = !DILocalVariable(name: "before", scope: !207, file: !1, line: 462, type: !13)
!216 = !DILocalVariable(name: "variant_pos", scope: !207, file: !1, line: 477, type: !13)
!217 = !DILocalVariable(name: "variant_name", scope: !207, file: !1, line: 478, type: !13)
!218 = !DILocalVariable(name: "types", scope: !207, file: !1, line: 479, type: !13)
!219 = !DILocalVariable(name: "tuple_steps", scope: !207, file: !1, line: 482, type: !13)
!220 = !DILocation(line: 432, column: 9, scope: !207)
!221 = !DILocation(line: 432, scope: !207)
!222 = !DILocation(line: 433, column: 9, scope: !207)
!223 = !DILocation(line: 433, scope: !207)
!224 = !DILocation(line: 435, column: 18, scope: !207)
!225 = !DILocation(line: 439, column: 9, scope: !207)
!226 = !DILocation(line: 439, scope: !207)
!227 = !DILocation(line: 444, column: 9, scope: !207)
!228 = !DILocation(line: 444, scope: !207)
!229 = !DILocation(line: 445, column: 9, scope: !207)
!230 = !DILocation(line: 445, scope: !207)
!231 = !DILocation(line: 446, column: 9, scope: !207)
!232 = !DILocation(line: 446, scope: !207)
!233 = !DILocation(line: 447, column: 9, scope: !207)
!234 = !DILocation(line: 492, column: 29, scope: !207)
!235 = !DILocation(line: 450, column: 17, scope: !207)
!236 = !DILocation(line: 452, column: 19, scope: !207)
!237 = !DILocation(line: 455, column: 17, scope: !207)
!238 = !DILocation(line: 459, column: 17, scope: !207)
!239 = !DILocation(line: 462, column: 13, scope: !207)
!240 = !DILocation(line: 462, scope: !207)
!241 = !DILocation(line: 465, column: 17, scope: !207)
!242 = !DILocation(line: 474, column: 17, scope: !207)
!243 = !DILocation(line: 477, column: 13, scope: !207)
!244 = !DILocation(line: 477, scope: !207)
!245 = !DILocation(line: 478, column: 13, scope: !207)
!246 = !DILocation(line: 478, scope: !207)
!247 = !DILocation(line: 479, column: 13, scope: !207)
!248 = !DILocation(line: 479, scope: !207)
!249 = !DILocation(line: 482, column: 17, scope: !207)
!250 = !DILocation(line: 482, scope: !207)
!251 = !DILocation(line: 483, column: 17, scope: !207)
!252 = !DILocation(line: 486, column: 25, scope: !207)
!253 = !DILocation(line: 488, column: 33, scope: !207)
!254 = !DILocation(line: 523, column: 9, scope: !207)
!255 = !DILocation(line: 308, column: 9, scope: !144)
!256 = !DILocation(line: 308, scope: !144)
!257 = !DILocation(line: 309, column: 34, scope: !144)
