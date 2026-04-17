; ModuleID = 'bootstrap/stage2/src/parser/decl.vl'
source_filename = "bootstrap/stage2/src/parser/decl.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"type argument parser exceeded step budget\00" }>
@.vstr.1 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"expected type argument\00" }>
@.vstr.2 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"feature\00" }>
@.vstr.3 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"struct\00" }>
@.vstr.4 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"enum\00" }>
@.vstr.5 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"bitfield\00" }>
@.vstr.6 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"register\00" }>
@.vstr.7 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"periph\00" }>
@.vstr.8 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"impl\00" }>
@.vstr.9 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"trait\00" }>
@.vstr.10 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"use\00" }>
@.vstr.11 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"test\00" }>
@.vstr.12 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"type\00" }>
@.vstr.13 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"const\00" }>
@.vstr.14 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"var\00" }>
@.vstr.15 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"expected declaration, got \00" }>
@.vstr.16 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"token_name(self.cur_kind())}\00" }>
@.vstr.17 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"expected annotation name after @\00" }>
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"feature\00" }>
@.vstr.20 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"must_use\00" }>
@.vstr.21 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"deprecated\00" }>
@.vstr.22 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"inline\00" }>
@.vstr.23 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"naked\00" }>
@.vstr.24 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.25 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"link_section\00" }>
@.vstr.26 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"trust\00" }>
@.vstr.27 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"interrupt\00" }>
@.vstr.28 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"stackless\00" }>
@.vstr.29 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"registers\00" }>
@.vstr.30 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"unknown annotation\00" }>
@.vstr.31 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"link_section\00" }>
@.vstr.32 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"link_section:\00" }>
@.vstr.33 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.34 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"expected feature name string\00" }>
@.vstr.35 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.36 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"expected keyword argument\00" }>
@.vstr.37 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"default\00" }>
@.vstr.38 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"expected true or false for default\00" }>
@.vstr.39 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"desc\00" }>
@.vstr.40 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"expected string for desc\00" }>
@.vstr.41 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"requires\00" }>
@.vstr.42 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"expected string in requires list\00" }>
@.vstr.43 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"unknown @feature argument: \00" }>
@.vstr.44 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.45 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"expected function name\00" }>
@.vstr.46 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"expected '(' after function name\00" }>
@.vstr.47 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"expected ')' after parameters\00" }>
@.vstr.48 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"expected return type\00" }>
@.vstr.49 = internal constant <{ i64, [50 x i8] }> <{ i64 49, [50 x i8] c"annotations are not supported on this declaration\00" }>
@.vstr.50 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.51 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"expected struct name\00" }>
@.vstr.52 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.53 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"struct parser exceeded step budget\00" }>
@.vstr.54 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"missing '\00" }>
@.vstr.55 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"' before declaration\00" }>
@.vstr.56 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.57 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"expected field type\00" }>
@.vstr.58 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"expected ':' after field name\00" }>
@.vstr.59 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"expected struct field or method\00" }>
@.vstr.60 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"struct parser made no progress\00" }>
@.vstr.61 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"expected '\00" }>
@.vstr.62 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"' to close struct\00" }>
@.vstr.63 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.64 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"expected enum name\00" }>
@.vstr.65 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.66 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"enum parser exceeded step budget\00" }>
@.vstr.67 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"missing '\00" }>
@.vstr.68 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"' before declaration\00" }>
@.vstr.69 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"expected enum variant name\00" }>
@.vstr.70 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"enum tuple parser exceeded step budget\00" }>
@.vstr.71 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"expected enum variant type\00" }>
@.vstr.72 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"enum parser made no progress\00" }>
@.vstr.73 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"expected '\00" }>
@.vstr.74 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"' to close enum\00" }>
@.vstr.75 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.76 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"expected bitfield name\00" }>
@.vstr.77 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.78 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"expected backing type after ':'\00" }>
@.vstr.79 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"expected ':' after bitfield name\00" }>
@.vstr.80 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.81 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"bitfield parser exceeded step budget\00" }>
@.vstr.82 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"missing '\00" }>
@.vstr.83 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"' before declaration\00" }>
@.vstr.84 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.85 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"expected field name\00" }>
@.vstr.86 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"expected low bit index after ':'\00" }>
@.vstr.87 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"expected bit index\00" }>
@.vstr.88 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"expected '\00" }>
@.vstr.89 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"' to close bitfield\00" }>

declare i64 @strlen(ptr)

declare i64 @byte_at(ptr, i64)

declare i64 @str_eq(ptr, ptr)

declare ptr @__vela_string_concat(ptr, ptr)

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
  %r.nat = ptrtoint ptr %call7 to i64, !dbg !34
  %ann = alloca i64, align 8, !dbg !34
  store i64 %r.nat, ptr %ann, align 8, !dbg !34
    #dbg_declare(ptr %ann, !25, !DIExpression(), !35)
  %a.ptr8 = inttoptr i64 %r.nat to ptr, !dbg !34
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
  %call16 = call i64 @List.push(i64 %fget, i64 %r.nat), !dbg !38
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
  %call319 = call i64 @List.new(), !dbg !44
  %self320 = load i64, ptr %self, align 8, !dbg !44
  %fset = call i64 @Parser.__field_set_pending_annotations(i64 %self320, i64 %call319), !dbg !44
  %self321 = load i64, ptr %self, align 8, !dbg !44
  %self322 = load i64, ptr %self, align 8, !dbg !44
  %call323 = call i64 @Parser.cur_pos(i64 %self322), !dbg !44
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !44
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !44
  %call324 = call i64 @Parser.error(i64 %self321, i64 %call323, i64 %concat.i64), !dbg !44
  %self325 = load i64, ptr %self, align 8, !dbg !44
  %call326 = call i64 @Parser.at_end(i64 %self325), !dbg !44
  %not.cmp327 = icmp eq i64 %call326, 0, !dbg !44
  %not328 = zext i1 %not.cmp327 to i64, !dbg !44
  %cond329 = trunc i64 %not328 to i1, !dbg !44
  br i1 %cond329, label %then330, label %else331, !dbg !44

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
  %etag111 = call i64 @TokenKind.KwBitfield(), !dbg !47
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
  %self133 = load i64, ptr %self, align 8, !dbg !48
  %etag134 = call i64 @TokenKind.KwRegister(), !dbg !48
  %call135 = call i64 @Parser.check(i64 %self133, i64 %etag134), !dbg !48
  %cond136 = trunc i64 %call135 to i1, !dbg !48
  br i1 %cond136, label %then137, label %else138, !dbg !48

merge116:                                         ; preds = %merge139
  br label %merge93, !dbg !46

then119:                                          ; preds = %then114
  %self122 = load i64, ptr %self, align 8, !dbg !47
  %a.ptr123 = inttoptr i64 %self122 to ptr, !dbg !47
  call void @Parser.warn_unsupported_annotations(ptr %a.ptr123, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !47
  br label %merge121, !dbg !47

else120:                                          ; preds = %then114
  br label %merge121, !dbg !47

merge121:                                         ; preds = %else120, %then119
  %ifval124 = phi i64 [ 0, %then119 ], [ 0, %else120 ], !dbg !47
  %self125 = load i64, ptr %self, align 8, !dbg !48
  %is_pub126 = load i64, ptr %is_pub, align 8, !dbg !48
  %a.ptr127 = inttoptr i64 %self125 to ptr, !dbg !48
  %a.i1128 = trunc i64 %is_pub126 to i1, !dbg !48
  %call129 = call i64 @Parser.parse_bitfield_decl(ptr %a.ptr127, i1 %a.i1128), !dbg !48
  %enum.ptr130 = call ptr @Decl.Bitfield(i64 %call129), !dbg !48
  %enum.i64131 = ptrtoint ptr %enum.ptr130 to i64, !dbg !48
  %ret.ptr132 = inttoptr i64 %enum.i64131 to ptr, !dbg !48
  ret ptr %ret.ptr132, !dbg !48

then137:                                          ; preds = %else115
  %has_annotations140 = load i64, ptr %has_annotations, align 8, !dbg !48
  %cond141 = trunc i64 %has_annotations140 to i1, !dbg !48
  br i1 %cond141, label %then142, label %else143, !dbg !48

else138:                                          ; preds = %else115
  %self154 = load i64, ptr %self, align 8, !dbg !49
  %etag155 = call i64 @TokenKind.KwPeriph(), !dbg !49
  %call156 = call i64 @Parser.check(i64 %self154, i64 %etag155), !dbg !49
  %cond157 = trunc i64 %call156 to i1, !dbg !49
  br i1 %cond157, label %then158, label %else159, !dbg !49

merge139:                                         ; preds = %merge160
  br label %merge116, !dbg !46

then142:                                          ; preds = %then137
  %self145 = load i64, ptr %self, align 8, !dbg !48
  %a.ptr146 = inttoptr i64 %self145 to ptr, !dbg !48
  call void @Parser.warn_unsupported_annotations(ptr %a.ptr146, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !48
  br label %merge144, !dbg !48

else143:                                          ; preds = %then137
  br label %merge144, !dbg !48

merge144:                                         ; preds = %else143, %then142
  %ifval147 = phi i64 [ 0, %then142 ], [ 0, %else143 ], !dbg !48
  %self148 = load i64, ptr %self, align 8, !dbg !49
  %is_pub149 = load i64, ptr %is_pub, align 8, !dbg !49
  %call150 = call i64 @Parser.parse_register_decl(i64 %self148, i64 %is_pub149), !dbg !49
  %enum.ptr151 = call ptr @Decl.Register(i64 %call150), !dbg !49
  %enum.i64152 = ptrtoint ptr %enum.ptr151 to i64, !dbg !49
  %ret.ptr153 = inttoptr i64 %enum.i64152 to ptr, !dbg !49
  ret ptr %ret.ptr153, !dbg !49

then158:                                          ; preds = %else138
  %has_annotations161 = load i64, ptr %has_annotations, align 8, !dbg !49
  %cond162 = trunc i64 %has_annotations161 to i1, !dbg !49
  br i1 %cond162, label %then163, label %else164, !dbg !49

else159:                                          ; preds = %else138
  %self175 = load i64, ptr %self, align 8, !dbg !50
  %etag176 = call i64 @TokenKind.KwImpl(), !dbg !50
  %call177 = call i64 @Parser.check(i64 %self175, i64 %etag176), !dbg !50
  %cond178 = trunc i64 %call177 to i1, !dbg !50
  br i1 %cond178, label %then179, label %else180, !dbg !50

merge160:                                         ; preds = %merge181
  br label %merge139, !dbg !46

then163:                                          ; preds = %then158
  %self166 = load i64, ptr %self, align 8, !dbg !49
  %a.ptr167 = inttoptr i64 %self166 to ptr, !dbg !49
  call void @Parser.warn_unsupported_annotations(ptr %a.ptr167, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !49
  br label %merge165, !dbg !49

else164:                                          ; preds = %then158
  br label %merge165, !dbg !49

merge165:                                         ; preds = %else164, %then163
  %ifval168 = phi i64 [ 0, %then163 ], [ 0, %else164 ], !dbg !49
  %self169 = load i64, ptr %self, align 8, !dbg !50
  %is_pub170 = load i64, ptr %is_pub, align 8, !dbg !50
  %call171 = call i64 @Parser.parse_periph_decl(i64 %self169, i64 %is_pub170), !dbg !50
  %enum.ptr172 = call ptr @Decl.Periph(i64 %call171), !dbg !50
  %enum.i64173 = ptrtoint ptr %enum.ptr172 to i64, !dbg !50
  %ret.ptr174 = inttoptr i64 %enum.i64173 to ptr, !dbg !50
  ret ptr %ret.ptr174, !dbg !50

then179:                                          ; preds = %else159
  %has_annotations182 = load i64, ptr %has_annotations, align 8, !dbg !50
  %cond183 = trunc i64 %has_annotations182 to i1, !dbg !50
  br i1 %cond183, label %then184, label %else185, !dbg !50

else180:                                          ; preds = %else159
  %self195 = load i64, ptr %self, align 8, !dbg !51
  %etag196 = call i64 @TokenKind.KwTrait(), !dbg !51
  %call197 = call i64 @Parser.check(i64 %self195, i64 %etag196), !dbg !51
  %cond198 = trunc i64 %call197 to i1, !dbg !51
  br i1 %cond198, label %then199, label %else200, !dbg !51

merge181:                                         ; preds = %merge201
  br label %merge160, !dbg !46

then184:                                          ; preds = %then179
  %self187 = load i64, ptr %self, align 8, !dbg !50
  %a.ptr188 = inttoptr i64 %self187 to ptr, !dbg !50
  call void @Parser.warn_unsupported_annotations(ptr %a.ptr188, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !50
  br label %merge186, !dbg !50

else185:                                          ; preds = %then179
  br label %merge186, !dbg !50

merge186:                                         ; preds = %else185, %then184
  %ifval189 = phi i64 [ 0, %then184 ], [ 0, %else185 ], !dbg !50
  %self190 = load i64, ptr %self, align 8, !dbg !51
  %call191 = call i64 @Parser.parse_impl_decl(i64 %self190), !dbg !51
  %enum.ptr192 = call ptr @Decl.Impl(i64 %call191), !dbg !51
  %enum.i64193 = ptrtoint ptr %enum.ptr192 to i64, !dbg !51
  %ret.ptr194 = inttoptr i64 %enum.i64193 to ptr, !dbg !51
  ret ptr %ret.ptr194, !dbg !51

then199:                                          ; preds = %else180
  %has_annotations202 = load i64, ptr %has_annotations, align 8, !dbg !51
  %cond203 = trunc i64 %has_annotations202 to i1, !dbg !51
  br i1 %cond203, label %then204, label %else205, !dbg !51

else200:                                          ; preds = %else180
  %self216 = load i64, ptr %self, align 8, !dbg !52
  %etag217 = call i64 @TokenKind.KwUse(), !dbg !52
  %call218 = call i64 @Parser.check(i64 %self216, i64 %etag217), !dbg !52
  %cond219 = trunc i64 %call218 to i1, !dbg !52
  br i1 %cond219, label %then220, label %else221, !dbg !52

merge201:                                         ; preds = %merge222
  br label %merge181, !dbg !46

then204:                                          ; preds = %then199
  %self207 = load i64, ptr %self, align 8, !dbg !51
  %a.ptr208 = inttoptr i64 %self207 to ptr, !dbg !51
  call void @Parser.warn_unsupported_annotations(ptr %a.ptr208, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !51
  br label %merge206, !dbg !51

else205:                                          ; preds = %then199
  br label %merge206, !dbg !51

merge206:                                         ; preds = %else205, %then204
  %ifval209 = phi i64 [ 0, %then204 ], [ 0, %else205 ], !dbg !51
  %self210 = load i64, ptr %self, align 8, !dbg !52
  %is_pub211 = load i64, ptr %is_pub, align 8, !dbg !52
  %call212 = call i64 @Parser.parse_trait_decl(i64 %self210, i64 %is_pub211), !dbg !52
  %enum.ptr213 = call ptr @Decl.Trait(i64 %call212), !dbg !52
  %enum.i64214 = ptrtoint ptr %enum.ptr213 to i64, !dbg !52
  %ret.ptr215 = inttoptr i64 %enum.i64214 to ptr, !dbg !52
  ret ptr %ret.ptr215, !dbg !52

then220:                                          ; preds = %else200
  %has_annotations223 = load i64, ptr %has_annotations, align 8, !dbg !52
  %cond224 = trunc i64 %has_annotations223 to i1, !dbg !52
  br i1 %cond224, label %then225, label %else226, !dbg !52

else221:                                          ; preds = %else200
  %self236 = load i64, ptr %self, align 8, !dbg !53
  %etag237 = call i64 @TokenKind.KwTest(), !dbg !53
  %call238 = call i64 @Parser.check(i64 %self236, i64 %etag237), !dbg !53
  %cond239 = trunc i64 %call238 to i1, !dbg !53
  br i1 %cond239, label %then240, label %else241, !dbg !53

merge222:                                         ; preds = %merge242
  br label %merge201, !dbg !46

then225:                                          ; preds = %then220
  %self228 = load i64, ptr %self, align 8, !dbg !52
  %a.ptr229 = inttoptr i64 %self228 to ptr, !dbg !52
  call void @Parser.warn_unsupported_annotations(ptr %a.ptr229, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !52
  br label %merge227, !dbg !52

else226:                                          ; preds = %then220
  br label %merge227, !dbg !52

merge227:                                         ; preds = %else226, %then225
  %ifval230 = phi i64 [ 0, %then225 ], [ 0, %else226 ], !dbg !52
  %self231 = load i64, ptr %self, align 8, !dbg !53
  %call232 = call i64 @Parser.parse_use_decl(i64 %self231), !dbg !53
  %enum.ptr233 = call ptr @Decl.Use(i64 %call232), !dbg !53
  %enum.i64234 = ptrtoint ptr %enum.ptr233 to i64, !dbg !53
  %ret.ptr235 = inttoptr i64 %enum.i64234 to ptr, !dbg !53
  ret ptr %ret.ptr235, !dbg !53

then240:                                          ; preds = %else221
  %has_annotations243 = load i64, ptr %has_annotations, align 8, !dbg !53
  %cond244 = trunc i64 %has_annotations243 to i1, !dbg !53
  br i1 %cond244, label %then245, label %else246, !dbg !53

else241:                                          ; preds = %else221
  %self256 = load i64, ptr %self, align 8, !dbg !54
  %etag257 = call i64 @TokenKind.KwType(), !dbg !54
  %call258 = call i64 @Parser.check(i64 %self256, i64 %etag257), !dbg !54
  %cond259 = trunc i64 %call258 to i1, !dbg !54
  br i1 %cond259, label %then260, label %else261, !dbg !54

merge242:                                         ; preds = %merge262
  br label %merge222, !dbg !46

then245:                                          ; preds = %then240
  %self248 = load i64, ptr %self, align 8, !dbg !53
  %a.ptr249 = inttoptr i64 %self248 to ptr, !dbg !53
  call void @Parser.warn_unsupported_annotations(ptr %a.ptr249, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !53
  br label %merge247, !dbg !53

else246:                                          ; preds = %then240
  br label %merge247, !dbg !53

merge247:                                         ; preds = %else246, %then245
  %ifval250 = phi i64 [ 0, %then245 ], [ 0, %else246 ], !dbg !53
  %self251 = load i64, ptr %self, align 8, !dbg !54
  %call252 = call i64 @Parser.parse_test_decl(i64 %self251), !dbg !54
  %enum.ptr253 = call ptr @Decl.Test(i64 %call252), !dbg !54
  %enum.i64254 = ptrtoint ptr %enum.ptr253 to i64, !dbg !54
  %ret.ptr255 = inttoptr i64 %enum.i64254 to ptr, !dbg !54
  ret ptr %ret.ptr255, !dbg !54

then260:                                          ; preds = %else241
  %has_annotations263 = load i64, ptr %has_annotations, align 8, !dbg !54
  %cond264 = trunc i64 %has_annotations263 to i1, !dbg !54
  br i1 %cond264, label %then265, label %else266, !dbg !54

else261:                                          ; preds = %else241
  %self277 = load i64, ptr %self, align 8, !dbg !55
  %etag278 = call i64 @TokenKind.KwConst(), !dbg !55
  %call279 = call i64 @Parser.check(i64 %self277, i64 %etag278), !dbg !55
  %cond280 = trunc i64 %call279 to i1, !dbg !55
  br i1 %cond280, label %then281, label %else282, !dbg !55

merge262:                                         ; preds = %merge283
  br label %merge242, !dbg !46

then265:                                          ; preds = %then260
  %self268 = load i64, ptr %self, align 8, !dbg !54
  %a.ptr269 = inttoptr i64 %self268 to ptr, !dbg !54
  call void @Parser.warn_unsupported_annotations(ptr %a.ptr269, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !54
  br label %merge267, !dbg !54

else266:                                          ; preds = %then260
  br label %merge267, !dbg !54

merge267:                                         ; preds = %else266, %then265
  %ifval270 = phi i64 [ 0, %then265 ], [ 0, %else266 ], !dbg !54
  %self271 = load i64, ptr %self, align 8, !dbg !55
  %is_pub272 = load i64, ptr %is_pub, align 8, !dbg !55
  %call273 = call i64 @Parser.parse_type_alias(i64 %self271, i64 %is_pub272), !dbg !55
  %enum.ptr274 = call ptr @Decl.TypeAlias(i64 %call273), !dbg !55
  %enum.i64275 = ptrtoint ptr %enum.ptr274 to i64, !dbg !55
  %ret.ptr276 = inttoptr i64 %enum.i64275 to ptr, !dbg !55
  ret ptr %ret.ptr276, !dbg !55

then281:                                          ; preds = %else261
  %has_annotations284 = load i64, ptr %has_annotations, align 8, !dbg !55
  %cond285 = trunc i64 %has_annotations284 to i1, !dbg !55
  br i1 %cond285, label %then286, label %else287, !dbg !55

else282:                                          ; preds = %else261
  %self298 = load i64, ptr %self, align 8, !dbg !56
  %etag299 = call i64 @TokenKind.KwVar(), !dbg !56
  %call300 = call i64 @Parser.check(i64 %self298, i64 %etag299), !dbg !56
  %cond301 = trunc i64 %call300 to i1, !dbg !56
  br i1 %cond301, label %then302, label %else303, !dbg !56

merge283:                                         ; preds = %merge304
  br label %merge262, !dbg !46

then286:                                          ; preds = %then281
  %self289 = load i64, ptr %self, align 8, !dbg !55
  %a.ptr290 = inttoptr i64 %self289 to ptr, !dbg !55
  call void @Parser.warn_unsupported_annotations(ptr %a.ptr290, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !55
  br label %merge288, !dbg !55

else287:                                          ; preds = %then281
  br label %merge288, !dbg !55

merge288:                                         ; preds = %else287, %then286
  %ifval291 = phi i64 [ 0, %then286 ], [ 0, %else287 ], !dbg !55
  %self292 = load i64, ptr %self, align 8, !dbg !56
  %is_pub293 = load i64, ptr %is_pub, align 8, !dbg !56
  %call294 = call i64 @Parser.parse_module_const(i64 %self292, i64 %is_pub293), !dbg !56
  %enum.ptr295 = call ptr @Decl.Const(i64 %call294), !dbg !56
  %enum.i64296 = ptrtoint ptr %enum.ptr295 to i64, !dbg !56
  %ret.ptr297 = inttoptr i64 %enum.i64296 to ptr, !dbg !56
  ret ptr %ret.ptr297, !dbg !56

then302:                                          ; preds = %else282
  %has_annotations305 = load i64, ptr %has_annotations, align 8, !dbg !56
  %cond306 = trunc i64 %has_annotations305 to i1, !dbg !56
  br i1 %cond306, label %then307, label %else308, !dbg !56

else303:                                          ; preds = %else282
  br label %merge304, !dbg !46

merge304:                                         ; preds = %else303
  br label %merge283, !dbg !46

then307:                                          ; preds = %then302
  %self310 = load i64, ptr %self, align 8, !dbg !56
  %a.ptr311 = inttoptr i64 %self310 to ptr, !dbg !56
  call void @Parser.warn_unsupported_annotations(ptr %a.ptr311, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !56
  br label %merge309, !dbg !56

else308:                                          ; preds = %then302
  br label %merge309, !dbg !56

merge309:                                         ; preds = %else308, %then307
  %ifval312 = phi i64 [ 0, %then307 ], [ 0, %else308 ], !dbg !56
  %self313 = load i64, ptr %self, align 8, !dbg !46
  %is_pub314 = load i64, ptr %is_pub, align 8, !dbg !46
  %call315 = call i64 @Parser.parse_module_var(i64 %self313, i64 %is_pub314), !dbg !46
  %enum.ptr316 = call ptr @Decl.Var(i64 %call315), !dbg !46
  %enum.i64317 = ptrtoint ptr %enum.ptr316 to i64, !dbg !46
  %ret.ptr318 = inttoptr i64 %enum.i64317 to ptr, !dbg !46
  ret ptr %ret.ptr318, !dbg !46

then330:                                          ; preds = %merge54
  %self333 = load i64, ptr %self, align 8, !dbg !44
  %call334 = call i64 @Parser.advance(i64 %self333), !dbg !44
  br label %merge332, !dbg !44

else331:                                          ; preds = %merge54
  br label %merge332, !dbg !44

merge332:                                         ; preds = %else331, %then330
  %ifval335 = phi i64 [ %call334, %then330 ], [ 0, %else331 ], !dbg !44
  %self336 = load i64, ptr %self, align 8, !dbg !57
  %a.ptr337 = inttoptr i64 %self336 to ptr, !dbg !57
  %a.ptr338 = inttoptr i64 %call to ptr, !dbg !57
  %call339 = call i64 @Parser.empty_use_decl(ptr %a.ptr337, ptr %a.ptr338), !dbg !57
  %enum.ptr340 = call ptr @Decl.Use(i64 %call339), !dbg !57
  %enum.i64341 = ptrtoint ptr %enum.ptr340 to i64, !dbg !57
  %ret.ptr342 = inttoptr i64 %enum.i64341 to ptr, !dbg !57
  ret ptr %ret.ptr342, !dbg !57
}

declare i64 @TokenKind.At()

define ptr @Parser.parse_simple_annotation(ptr %0) !dbg !58 {
entry:
  %self = alloca ptr, align 8, !dbg !57
  store ptr %0, ptr %self, align 8, !dbg !57
  %self1 = load i64, ptr %self, align 8, !dbg !63
  %etag = call i64 @TokenKind.At(), !dbg !63
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !63
  %at_pos = alloca i64, align 8, !dbg !63
  store i64 %call, ptr %at_pos, align 8, !dbg !63
    #dbg_declare(ptr %at_pos, !60, !DIExpression(), !64)
  %self2 = load i64, ptr %self, align 8, !dbg !63
  %etag3 = call i64 @TokenKind.Ident(), !dbg !63
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !63
  %not.cmp = icmp eq i64 %call4, 0, !dbg !63
  %not = zext i1 %not.cmp to i64, !dbg !63
  %cond = trunc i64 %not to i1, !dbg !63
  br i1 %cond, label %then, label %else, !dbg !63

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !63
  %call6 = call i64 @Parser.error(i64 %self5, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !63
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !65

else:                                             ; preds = %entry
  br label %merge, !dbg !65

merge:                                            ; preds = %else
  %self7 = load i64, ptr %self, align 8, !dbg !66
  %call8 = call i64 @Parser.advance_lexeme(i64 %self7), !dbg !66
  %name = alloca i64, align 8, !dbg !66
  store i64 %call8, ptr %name, align 8, !dbg !66
    #dbg_declare(ptr %name, !61, !DIExpression(), !67)
  %a.ptr = inttoptr i64 %call8 to ptr, !dbg !66
  %call9 = call i64 @str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !66
  %eq = icmp eq i64 %call9, 1, !dbg !66
  %eq.i64 = zext i1 %eq to i64, !dbg !66
  %cond10 = trunc i64 %eq.i64 to i1, !dbg !66
  br i1 %cond10, label %then11, label %else12, !dbg !66

then11:                                           ; preds = %merge
  %ret.ptr = inttoptr i64 %call8 to ptr, !dbg !68
  ret ptr %ret.ptr, !dbg !68

else12:                                           ; preds = %merge
  br label %merge13, !dbg !68

merge13:                                          ; preds = %else12
  %a.ptr14 = inttoptr i64 %call8 to ptr, !dbg !68
  %call15 = call i64 @str_eq(ptr %a.ptr14, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !68
  %eq16 = icmp eq i64 %call15, 0, !dbg !68
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !68
  %cond18 = trunc i64 %eq.i6417 to i1, !dbg !68
  br i1 %cond18, label %then19, label %else20, !dbg !68

then19:                                           ; preds = %merge13
  %a.ptr22 = inttoptr i64 %call8 to ptr, !dbg !68
  %call23 = call i64 @str_eq(ptr %a.ptr22, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !68
  %eq24 = icmp eq i64 %call23, 0, !dbg !68
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !68
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !68
  br i1 %cond26, label %then27, label %else28, !dbg !68

else20:                                           ; preds = %merge13
  br label %merge21, !dbg !68

merge21:                                          ; preds = %else20, %merge29
  %ifval104 = phi i64 [ %ifval103, %merge29 ], [ 0, %else20 ], !dbg !68
  %a.ptr105 = inttoptr i64 %call8 to ptr, !dbg !68
  %call106 = call i64 @str_eq(ptr %a.ptr105, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !68
  %eq107 = icmp eq i64 %call106, 1, !dbg !68
  %eq.i64108 = zext i1 %eq107 to i64, !dbg !68
  %cond109 = trunc i64 %eq.i64108 to i1, !dbg !68
  br i1 %cond109, label %then110, label %else111, !dbg !68

then27:                                           ; preds = %then19
  %a.ptr30 = inttoptr i64 %call8 to ptr, !dbg !68
  %call31 = call i64 @str_eq(ptr %a.ptr30, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr)), !dbg !68
  %eq32 = icmp eq i64 %call31, 0, !dbg !68
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !68
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !68
  br i1 %cond34, label %then35, label %else36, !dbg !68

else28:                                           ; preds = %then19
  br label %merge29, !dbg !68

merge29:                                          ; preds = %else28, %merge37
  %ifval103 = phi i64 [ %ifval102, %merge37 ], [ 0, %else28 ], !dbg !68
  br label %merge21, !dbg !68

then35:                                           ; preds = %then27
  %a.ptr38 = inttoptr i64 %call8 to ptr, !dbg !68
  %call39 = call i64 @str_eq(ptr %a.ptr38, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr)), !dbg !68
  %eq40 = icmp eq i64 %call39, 0, !dbg !68
  %eq.i6441 = zext i1 %eq40 to i64, !dbg !68
  %cond42 = trunc i64 %eq.i6441 to i1, !dbg !68
  br i1 %cond42, label %then43, label %else44, !dbg !68

else36:                                           ; preds = %then27
  br label %merge37, !dbg !68

merge37:                                          ; preds = %else36, %merge45
  %ifval102 = phi i64 [ %ifval101, %merge45 ], [ 0, %else36 ], !dbg !68
  br label %merge29, !dbg !68

then43:                                           ; preds = %then35
  %a.ptr46 = inttoptr i64 %call8 to ptr, !dbg !68
  %call47 = call i64 @str_eq(ptr %a.ptr46, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr)), !dbg !68
  %eq48 = icmp eq i64 %call47, 0, !dbg !68
  %eq.i6449 = zext i1 %eq48 to i64, !dbg !68
  %cond50 = trunc i64 %eq.i6449 to i1, !dbg !68
  br i1 %cond50, label %then51, label %else52, !dbg !68

else44:                                           ; preds = %then35
  br label %merge45, !dbg !68

merge45:                                          ; preds = %else44, %merge53
  %ifval101 = phi i64 [ %ifval100, %merge53 ], [ 0, %else44 ], !dbg !68
  br label %merge37, !dbg !68

then51:                                           ; preds = %then43
  %a.ptr54 = inttoptr i64 %call8 to ptr, !dbg !68
  %call55 = call i64 @str_eq(ptr %a.ptr54, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !68
  %eq56 = icmp eq i64 %call55, 0, !dbg !68
  %eq.i6457 = zext i1 %eq56 to i64, !dbg !68
  %cond58 = trunc i64 %eq.i6457 to i1, !dbg !68
  br i1 %cond58, label %then59, label %else60, !dbg !68

else52:                                           ; preds = %then43
  br label %merge53, !dbg !68

merge53:                                          ; preds = %else52, %merge61
  %ifval100 = phi i64 [ %ifval99, %merge61 ], [ 0, %else52 ], !dbg !68
  br label %merge45, !dbg !68

then59:                                           ; preds = %then51
  %a.ptr62 = inttoptr i64 %call8 to ptr, !dbg !68
  %call63 = call i64 @str_eq(ptr %a.ptr62, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !68
  %eq64 = icmp eq i64 %call63, 0, !dbg !68
  %eq.i6465 = zext i1 %eq64 to i64, !dbg !68
  %cond66 = trunc i64 %eq.i6465 to i1, !dbg !68
  br i1 %cond66, label %then67, label %else68, !dbg !68

else60:                                           ; preds = %then51
  br label %merge61, !dbg !68

merge61:                                          ; preds = %else60, %merge69
  %ifval99 = phi i64 [ %ifval98, %merge69 ], [ 0, %else60 ], !dbg !68
  br label %merge53, !dbg !68

then67:                                           ; preds = %then59
  %a.ptr70 = inttoptr i64 %call8 to ptr, !dbg !68
  %call71 = call i64 @str_eq(ptr %a.ptr70, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr)), !dbg !68
  %eq72 = icmp eq i64 %call71, 0, !dbg !68
  %eq.i6473 = zext i1 %eq72 to i64, !dbg !68
  %cond74 = trunc i64 %eq.i6473 to i1, !dbg !68
  br i1 %cond74, label %then75, label %else76, !dbg !68

else68:                                           ; preds = %then59
  br label %merge69, !dbg !68

merge69:                                          ; preds = %else68, %merge77
  %ifval98 = phi i64 [ %ifval97, %merge77 ], [ 0, %else68 ], !dbg !68
  br label %merge61, !dbg !68

then75:                                           ; preds = %then67
  %a.ptr78 = inttoptr i64 %call8 to ptr, !dbg !68
  %call79 = call i64 @str_eq(ptr %a.ptr78, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !68
  %eq80 = icmp eq i64 %call79, 0, !dbg !68
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !68
  %cond82 = trunc i64 %eq.i6481 to i1, !dbg !68
  br i1 %cond82, label %then83, label %else84, !dbg !68

else76:                                           ; preds = %then67
  br label %merge77, !dbg !68

merge77:                                          ; preds = %else76, %merge85
  %ifval97 = phi i64 [ %ifval96, %merge85 ], [ 0, %else76 ], !dbg !68
  br label %merge69, !dbg !68

then83:                                           ; preds = %then75
  %a.ptr86 = inttoptr i64 %call8 to ptr, !dbg !68
  %call87 = call i64 @str_eq(ptr %a.ptr86, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !68
  %eq88 = icmp eq i64 %call87, 0, !dbg !68
  %eq.i6489 = zext i1 %eq88 to i64, !dbg !68
  %cond90 = trunc i64 %eq.i6489 to i1, !dbg !68
  br i1 %cond90, label %then91, label %else92, !dbg !68

else84:                                           ; preds = %then75
  br label %merge85, !dbg !68

merge85:                                          ; preds = %else84, %merge93
  %ifval96 = phi i64 [ %ifval, %merge93 ], [ 0, %else84 ], !dbg !68
  br label %merge77, !dbg !68

then91:                                           ; preds = %then83
  %self94 = load i64, ptr %self, align 8, !dbg !68
  %call95 = call i64 @Parser.error(i64 %self94, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !68
  br label %merge93, !dbg !68

else92:                                           ; preds = %then83
  br label %merge93, !dbg !68

merge93:                                          ; preds = %else92, %then91
  %ifval = phi i64 [ %call95, %then91 ], [ 0, %else92 ], !dbg !68
  br label %merge85, !dbg !68

then110:                                          ; preds = %merge21
  %self113 = load i64, ptr %self, align 8, !dbg !68
  %etag114 = call i64 @TokenKind.LParen(), !dbg !68
  %call115 = call i64 @Parser.check(i64 %self113, i64 %etag114), !dbg !68
  %cond116 = trunc i64 %call115 to i1, !dbg !68
  br i1 %cond116, label %then117, label %else118, !dbg !68

else111:                                          ; preds = %merge21
  br label %merge112, !dbg !69

merge112:                                         ; preds = %else111
  %self170 = load i64, ptr %self, align 8, !dbg !69
  %etag171 = call i64 @TokenKind.LParen(), !dbg !69
  %call172 = call i64 @Parser.check(i64 %self170, i64 %etag171), !dbg !69
  %cond173 = trunc i64 %call172 to i1, !dbg !69
  br i1 %cond173, label %then174, label %else175, !dbg !69

then117:                                          ; preds = %then110
  %self120 = load i64, ptr %self, align 8, !dbg !68
  %call121 = call i64 @Parser.advance(i64 %self120), !dbg !68
  %self122 = load i64, ptr %self, align 8, !dbg !68
  %etag123 = call i64 @TokenKind.StringLit(), !dbg !68
  %call124 = call i64 @Parser.check(i64 %self122, i64 %etag123), !dbg !68
  %cond125 = trunc i64 %call124 to i1, !dbg !68
  br i1 %cond125, label %then126, label %else127, !dbg !68

else118:                                          ; preds = %then110
  br label %merge119, !dbg !70

merge119:                                         ; preds = %else118, %merge164
  %ifval168 = phi i64 [ %ifval167, %merge164 ], [ 0, %else118 ], !dbg !70
  %ret.ptr169 = inttoptr i64 %call8 to ptr, !dbg !69
  ret ptr %ret.ptr169, !dbg !69

then126:                                          ; preds = %then117
  %self129 = load i64, ptr %self, align 8, !dbg !71
  %a.ptr130 = inttoptr i64 %self129 to ptr, !dbg !71
  %call131 = call ptr @Parser.parse_string_content(ptr %a.ptr130), !dbg !71
  %r.nat = ptrtoint ptr %call131 to i64, !dbg !71
  %section = alloca i64, align 8, !dbg !71
  store i64 %r.nat, ptr %section, align 8, !dbg !71
    #dbg_declare(ptr %section, !62, !DIExpression(), !72)
  %self132 = load i64, ptr %self, align 8, !dbg !71
  %etag133 = call i64 @TokenKind.RParen(), !dbg !71
  %call134 = call i64 @Parser.check(i64 %self132, i64 %etag133), !dbg !71
  %cond135 = trunc i64 %call134 to i1, !dbg !71
  br i1 %cond135, label %then136, label %else137, !dbg !71

else127:                                          ; preds = %then117
  br label %merge128, !dbg !73

merge128:                                         ; preds = %else127
  br label %while.cond, !dbg !70

then136:                                          ; preds = %then126
  %self139 = load i64, ptr %self, align 8, !dbg !71
  %call140 = call i64 @Parser.advance(i64 %self139), !dbg !71
  br label %merge138, !dbg !71

else137:                                          ; preds = %then126
  br label %merge138, !dbg !71

merge138:                                         ; preds = %else137, %then136
  %ifval141 = phi i64 [ %call140, %then136 ], [ 0, %else137 ], !dbg !71
  %a.ptr142 = inttoptr i64 %r.nat to ptr, !dbg !73
  %call143 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), ptr %a.ptr142), !dbg !73
  %r.nat144 = ptrtoint ptr %call143 to i64, !dbg !73
  %ret.ptr145 = inttoptr i64 %r.nat144 to ptr, !dbg !73
  ret ptr %ret.ptr145, !dbg !73

while.cond:                                       ; preds = %while.body, %merge128
  %self146 = load i64, ptr %self, align 8, !dbg !70
  %etag147 = call i64 @TokenKind.RParen(), !dbg !70
  %call148 = call i64 @Parser.check(i64 %self146, i64 %etag147), !dbg !70
  %not.cmp149 = icmp eq i64 %call148, 0, !dbg !70
  %not150 = zext i1 %not.cmp149 to i64, !dbg !70
  %and.l = trunc i64 %not150 to i1, !dbg !70
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !70

while.body:                                       ; preds = %and.merge
  %self156 = load i64, ptr %self, align 8, !dbg !70
  %call157 = call i64 @Parser.advance(i64 %self156), !dbg !70
  br label %while.cond, !dbg !70

while.end:                                        ; preds = %and.merge
  %self158 = load i64, ptr %self, align 8, !dbg !70
  %etag159 = call i64 @TokenKind.RParen(), !dbg !70
  %call160 = call i64 @Parser.check(i64 %self158, i64 %etag159), !dbg !70
  %cond161 = trunc i64 %call160 to i1, !dbg !70
  br i1 %cond161, label %then162, label %else163, !dbg !70

and.rhs:                                          ; preds = %while.cond
  %self151 = load i64, ptr %self, align 8, !dbg !70
  %call152 = call i64 @Parser.at_end(i64 %self151), !dbg !70
  %not.cmp153 = icmp eq i64 %call152, 0, !dbg !70
  %not154 = zext i1 %not.cmp153 to i64, !dbg !70
  %and.r = trunc i64 %not154 to i1, !dbg !70
  br label %and.merge, !dbg !70

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not154, %and.rhs ], !dbg !70
  %cond155 = trunc i64 %and to i1, !dbg !70
  br i1 %cond155, label %while.body, label %while.end, !dbg !70

then162:                                          ; preds = %while.end
  %self165 = load i64, ptr %self, align 8, !dbg !70
  %call166 = call i64 @Parser.advance(i64 %self165), !dbg !70
  br label %merge164, !dbg !70

else163:                                          ; preds = %while.end
  br label %merge164, !dbg !70

merge164:                                         ; preds = %else163, %then162
  %ifval167 = phi i64 [ %call166, %then162 ], [ 0, %else163 ], !dbg !70
  br label %merge119, !dbg !70

then174:                                          ; preds = %merge112
  %self177 = load i64, ptr %self, align 8, !dbg !69
  %call178 = call i64 @Parser.advance(i64 %self177), !dbg !69
  br label %while.cond179, !dbg !74

else175:                                          ; preds = %merge112
  br label %merge176, !dbg !74

merge176:                                         ; preds = %else175, %merge205
  %ifval209 = phi i64 [ %ifval208, %merge205 ], [ 0, %else175 ], !dbg !74
  %ret.ptr210 = inttoptr i64 %call8 to ptr, !dbg !75
  ret ptr %ret.ptr210, !dbg !75

while.cond179:                                    ; preds = %while.body180, %then174
  %self182 = load i64, ptr %self, align 8, !dbg !74
  %etag183 = call i64 @TokenKind.RParen(), !dbg !74
  %call184 = call i64 @Parser.check(i64 %self182, i64 %etag183), !dbg !74
  %not.cmp185 = icmp eq i64 %call184, 0, !dbg !74
  %not186 = zext i1 %not.cmp185 to i64, !dbg !74
  %and.l187 = trunc i64 %not186 to i1, !dbg !74
  br i1 %and.l187, label %and.rhs188, label %and.merge189, !dbg !74

while.body180:                                    ; preds = %and.merge189
  %self197 = load i64, ptr %self, align 8, !dbg !74
  %call198 = call i64 @Parser.advance(i64 %self197), !dbg !74
  br label %while.cond179, !dbg !74

while.end181:                                     ; preds = %and.merge189
  %self199 = load i64, ptr %self, align 8, !dbg !74
  %etag200 = call i64 @TokenKind.RParen(), !dbg !74
  %call201 = call i64 @Parser.check(i64 %self199, i64 %etag200), !dbg !74
  %cond202 = trunc i64 %call201 to i1, !dbg !74
  br i1 %cond202, label %then203, label %else204, !dbg !74

and.rhs188:                                       ; preds = %while.cond179
  %self190 = load i64, ptr %self, align 8, !dbg !74
  %call191 = call i64 @Parser.at_end(i64 %self190), !dbg !74
  %not.cmp192 = icmp eq i64 %call191, 0, !dbg !74
  %not193 = zext i1 %not.cmp192 to i64, !dbg !74
  %and.r194 = trunc i64 %not193 to i1, !dbg !74
  br label %and.merge189, !dbg !74

and.merge189:                                     ; preds = %and.rhs188, %while.cond179
  %and195 = phi i64 [ 0, %while.cond179 ], [ %not193, %and.rhs188 ], !dbg !74
  %cond196 = trunc i64 %and195 to i1, !dbg !74
  br i1 %cond196, label %while.body180, label %while.end181, !dbg !74

then203:                                          ; preds = %while.end181
  %self206 = load i64, ptr %self, align 8, !dbg !74
  %call207 = call i64 @Parser.advance(i64 %self206), !dbg !74
  br label %merge205, !dbg !74

else204:                                          ; preds = %while.end181
  br label %merge205, !dbg !74

merge205:                                         ; preds = %else204, %then203
  %ifval208 = phi i64 [ %call207, %then203 ], [ 0, %else204 ], !dbg !74
  br label %merge176, !dbg !74
}

declare i64 @Decl.Feature(i64)

define i64 @Parser.parse_feature_decl(ptr %0, i64 %1) !dbg !76 {
entry:
  %self = alloca ptr, align 8, !dbg !75
  store ptr %0, ptr %self, align 8, !dbg !75
  %pos = alloca i64, align 8, !dbg !75
  store i64 %1, ptr %pos, align 8, !dbg !75
  %self1 = load i64, ptr %self, align 8, !dbg !75
  %etag = call i64 @TokenKind.LParen(), !dbg !75
  %call = call i64 @Parser.expect(i64 %self1, i64 %etag), !dbg !75
  %feat_name = alloca ptr, align 8, !dbg !83
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), ptr %feat_name, align 8, !dbg !83
    #dbg_declare(ptr %feat_name, !78, !DIExpression(), !84)
  %self2 = load i64, ptr %self, align 8, !dbg !83
  %etag3 = call i64 @TokenKind.StringLit(), !dbg !83
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !83
  %cond = trunc i64 %call4 to i1, !dbg !83
  br i1 %cond, label %then, label %else, !dbg !83

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !85
  %a.ptr = inttoptr i64 %self5 to ptr, !dbg !85
  %call6 = call ptr @Parser.parse_string_content(ptr %a.ptr), !dbg !85
  %r.nat = ptrtoint ptr %call6 to i64, !dbg !85
  store i64 %r.nat, ptr %feat_name, align 8, !dbg !85
  br label %merge, !dbg !85

else:                                             ; preds = %entry
  %self7 = load i64, ptr %self, align 8, !dbg !85
  %self8 = load i64, ptr %self, align 8, !dbg !85
  %call9 = call i64 @Parser.cur_pos(i64 %self8), !dbg !85
  %call10 = call i64 @Parser.error(i64 %self7, i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !85
  br label %merge, !dbg !85

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %r.nat, %then ], [ %call10, %else ], !dbg !85
  %default_val = alloca i64, align 8, !dbg !86
  store i64 0, ptr %default_val, align 8, !dbg !86
    #dbg_declare(ptr %default_val, !79, !DIExpression(), !87)
  %description = alloca ptr, align 8, !dbg !88
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), ptr %description, align 8, !dbg !88
    #dbg_declare(ptr %description, !80, !DIExpression(), !89)
  %requires = alloca i64, align 8, !dbg !90
  %call11 = call i64 @List.new(), !dbg !90
  store i64 %call11, ptr %requires, align 8, !dbg !90
    #dbg_declare(ptr %requires, !81, !DIExpression(), !91)
  br label %while.cond, !dbg !92

while.cond:                                       ; preds = %merge53, %merge
  %self12 = load i64, ptr %self, align 8, !dbg !92
  %etag13 = call i64 @TokenKind.Comma(), !dbg !92
  %call14 = call i64 @Parser.check(i64 %self12, i64 %etag13), !dbg !92
  %and.l = trunc i64 %call14 to i1, !dbg !92
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !92

while.body:                                       ; preds = %and.merge
  %self18 = load i64, ptr %self, align 8, !dbg !92
  %call19 = call i64 @Parser.advance(i64 %self18), !dbg !92
  %self20 = load i64, ptr %self, align 8, !dbg !92
  %etag21 = call i64 @TokenKind.RParen(), !dbg !92
  %call22 = call i64 @Parser.check(i64 %self20, i64 %etag21), !dbg !92
  %cond23 = trunc i64 %call22 to i1, !dbg !92
  br i1 %cond23, label %then24, label %else25, !dbg !92

while.end:                                        ; preds = %then34, %then24, %and.merge
  %self170 = load i64, ptr %self, align 8, !dbg !93
  %etag171 = call i64 @TokenKind.RParen(), !dbg !93
  %call172 = call i64 @Parser.expect(i64 %self170, i64 %etag171), !dbg !93
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !94
  %pos173 = load i64, ptr %pos, align 8, !dbg !94
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !94
  store i64 %pos173, ptr %field, align 8, !dbg !94
  %feat_name174 = load ptr, ptr %feat_name, align 8, !dbg !94
  %v.i64 = ptrtoint ptr %feat_name174 to i64, !dbg !94
  %field175 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !94
  store i64 %v.i64, ptr %field175, align 8, !dbg !94
  %default_val176 = load i64, ptr %default_val, align 8, !dbg !94
  %field177 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !94
  store i64 %default_val176, ptr %field177, align 8, !dbg !94
  %description178 = load ptr, ptr %description, align 8, !dbg !94
  %v.i64179 = ptrtoint ptr %description178 to i64, !dbg !94
  %field180 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !94
  store i64 %v.i64179, ptr %field180, align 8, !dbg !94
  %requires181 = load i64, ptr %requires, align 8, !dbg !94
  %field182 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !94
  store i64 %requires181, ptr %field182, align 8, !dbg !94
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !94
  ret i64 %struct.i64, !dbg !94

and.rhs:                                          ; preds = %while.cond
  %self15 = load i64, ptr %self, align 8, !dbg !92
  %call16 = call i64 @Parser.at_end(i64 %self15), !dbg !92
  %not.cmp = icmp eq i64 %call16, 0, !dbg !92
  %not = zext i1 %not.cmp to i64, !dbg !92
  %and.r = trunc i64 %not to i1, !dbg !92
  br label %and.merge, !dbg !92

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not, %and.rhs ], !dbg !92
  %cond17 = trunc i64 %and to i1, !dbg !92
  br i1 %cond17, label %while.body, label %while.end, !dbg !92

then24:                                           ; preds = %while.body
  br label %while.end, !dbg !95

else25:                                           ; preds = %while.body
  br label %merge26, !dbg !95

merge26:                                          ; preds = %else25, %post.break
  %ifval27 = phi i64 [ 0, %post.break ], [ 0, %else25 ], !dbg !95
  %self28 = load i64, ptr %self, align 8, !dbg !95
  %etag29 = call i64 @TokenKind.Ident(), !dbg !95
  %call30 = call i64 @Parser.check(i64 %self28, i64 %etag29), !dbg !95
  %not.cmp31 = icmp eq i64 %call30, 0, !dbg !95
  %not32 = zext i1 %not.cmp31 to i64, !dbg !95
  %cond33 = trunc i64 %not32 to i1, !dbg !95
  br i1 %cond33, label %then34, label %else35, !dbg !95

post.break:                                       ; No predecessors!
  br label %merge26, !dbg !95

then34:                                           ; preds = %merge26
  %self37 = load i64, ptr %self, align 8, !dbg !95
  %self38 = load i64, ptr %self, align 8, !dbg !95
  %call39 = call i64 @Parser.cur_pos(i64 %self38), !dbg !95
  %call40 = call i64 @Parser.error(i64 %self37, i64 %call39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !95
  br label %while.end, !dbg !96

else35:                                           ; preds = %merge26
  br label %merge36, !dbg !96

merge36:                                          ; preds = %else35, %post.break41
  %ifval42 = phi i64 [ 0, %post.break41 ], [ 0, %else35 ], !dbg !96
  %self43 = load i64, ptr %self, align 8, !dbg !97
  %call44 = call i64 @Parser.advance_lexeme(i64 %self43), !dbg !97
  %key = alloca i64, align 8, !dbg !97
  store i64 %call44, ptr %key, align 8, !dbg !97
    #dbg_declare(ptr %key, !82, !DIExpression(), !98)
  %self45 = load i64, ptr %self, align 8, !dbg !97
  %etag46 = call i64 @TokenKind.Assign(), !dbg !97
  %call47 = call i64 @Parser.expect(i64 %self45, i64 %etag46), !dbg !97
  %a.ptr48 = inttoptr i64 %call44 to ptr, !dbg !97
  %call49 = call i64 @str_eq(ptr %a.ptr48, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr)), !dbg !97
  %eq = icmp eq i64 %call49, 1, !dbg !97
  %eq.i64 = zext i1 %eq to i64, !dbg !97
  %cond50 = trunc i64 %eq.i64 to i1, !dbg !97
  br i1 %cond50, label %then51, label %else52, !dbg !97

post.break41:                                     ; No predecessors!
  br label %merge36, !dbg !96

then51:                                           ; preds = %merge36
  %self54 = load i64, ptr %self, align 8, !dbg !97
  %etag55 = call i64 @TokenKind.KwTrue(), !dbg !97
  %call56 = call i64 @Parser.check(i64 %self54, i64 %etag55), !dbg !97
  %cond57 = trunc i64 %call56 to i1, !dbg !97
  br i1 %cond57, label %then58, label %else59, !dbg !97

else52:                                           ; preds = %merge36
  %a.ptr78 = inttoptr i64 %call44 to ptr, !dbg !99
  %call79 = call i64 @str_eq(ptr %a.ptr78, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr)), !dbg !99
  %eq80 = icmp eq i64 %call79, 1, !dbg !99
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !99
  %cond82 = trunc i64 %eq.i6481 to i1, !dbg !99
  br i1 %cond82, label %then83, label %else84, !dbg !99

merge53:                                          ; preds = %merge85, %merge60
  %ifval169 = phi i64 [ %ifval77, %merge60 ], [ %ifval168, %merge85 ], !dbg !93
  br label %while.cond, !dbg !93

then58:                                           ; preds = %then51
  store i64 1, ptr %default_val, align 8, !dbg !100
  %self61 = load i64, ptr %self, align 8, !dbg !100
  %call62 = call i64 @Parser.advance(i64 %self61), !dbg !100
  br label %merge60, !dbg !100

else59:                                           ; preds = %then51
  %self63 = load i64, ptr %self, align 8, !dbg !100
  %etag64 = call i64 @TokenKind.KwFalse(), !dbg !100
  %call65 = call i64 @Parser.check(i64 %self63, i64 %etag64), !dbg !100
  %cond66 = trunc i64 %call65 to i1, !dbg !100
  br i1 %cond66, label %then67, label %else68, !dbg !100

merge60:                                          ; preds = %merge69, %then58
  %ifval77 = phi i64 [ %call62, %then58 ], [ %ifval76, %merge69 ], !dbg !99
  br label %merge53, !dbg !99

then67:                                           ; preds = %else59
  store i64 0, ptr %default_val, align 8, !dbg !99
  %self70 = load i64, ptr %self, align 8, !dbg !99
  %call71 = call i64 @Parser.advance(i64 %self70), !dbg !99
  br label %merge69, !dbg !99

else68:                                           ; preds = %else59
  %self72 = load i64, ptr %self, align 8, !dbg !99
  %self73 = load i64, ptr %self, align 8, !dbg !99
  %call74 = call i64 @Parser.cur_pos(i64 %self73), !dbg !99
  %call75 = call i64 @Parser.error(i64 %self72, i64 %call74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !99
  br label %merge69, !dbg !99

merge69:                                          ; preds = %else68, %then67
  %ifval76 = phi i64 [ %call71, %then67 ], [ %call75, %else68 ], !dbg !99
  br label %merge60, !dbg !99

then83:                                           ; preds = %else52
  %self86 = load i64, ptr %self, align 8, !dbg !99
  %etag87 = call i64 @TokenKind.StringLit(), !dbg !99
  %call88 = call i64 @Parser.check(i64 %self86, i64 %etag87), !dbg !99
  %cond89 = trunc i64 %call88 to i1, !dbg !99
  br i1 %cond89, label %then90, label %else91, !dbg !99

else84:                                           ; preds = %else52
  %a.ptr102 = inttoptr i64 %call44 to ptr, !dbg !101
  %call103 = call i64 @str_eq(ptr %a.ptr102, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr)), !dbg !101
  %eq104 = icmp eq i64 %call103, 1, !dbg !101
  %eq.i64105 = zext i1 %eq104 to i64, !dbg !101
  %cond106 = trunc i64 %eq.i64105 to i1, !dbg !101
  br i1 %cond106, label %then107, label %else108, !dbg !101

merge85:                                          ; preds = %merge109, %merge92
  %ifval168 = phi i64 [ %ifval101, %merge92 ], [ %ifval167, %merge109 ], !dbg !93
  br label %merge53, !dbg !93

then90:                                           ; preds = %then83
  %self93 = load i64, ptr %self, align 8, !dbg !101
  %a.ptr94 = inttoptr i64 %self93 to ptr, !dbg !101
  %call95 = call ptr @Parser.parse_string_content(ptr %a.ptr94), !dbg !101
  %r.nat96 = ptrtoint ptr %call95 to i64, !dbg !101
  store i64 %r.nat96, ptr %description, align 8, !dbg !101
  br label %merge92, !dbg !101

else91:                                           ; preds = %then83
  %self97 = load i64, ptr %self, align 8, !dbg !101
  %self98 = load i64, ptr %self, align 8, !dbg !101
  %call99 = call i64 @Parser.cur_pos(i64 %self98), !dbg !101
  %call100 = call i64 @Parser.error(i64 %self97, i64 %call99, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !101
  br label %merge92, !dbg !101

merge92:                                          ; preds = %else91, %then90
  %ifval101 = phi i64 [ %r.nat96, %then90 ], [ %call100, %else91 ], !dbg !101
  br label %merge85, !dbg !101

then107:                                          ; preds = %else84
  %self110 = load i64, ptr %self, align 8, !dbg !101
  %etag111 = call i64 @TokenKind.LBracket(), !dbg !101
  %call112 = call i64 @Parser.expect(i64 %self110, i64 %etag111), !dbg !101
  br label %while.cond113, !dbg !102

else108:                                          ; preds = %else84
  %self163 = load i64, ptr %self, align 8, !dbg !93
  %self164 = load i64, ptr %self, align 8, !dbg !93
  %call165 = call i64 @Parser.cur_pos(i64 %self164), !dbg !93
  %istr = call ptr @__vela_i64_to_string(i64 %call44), !dbg !93
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !93
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !93
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !93
  %call166 = call i64 @Parser.error(i64 %self163, i64 %call165, i64 %concat.i64), !dbg !93
  br label %merge109, !dbg !93

merge109:                                         ; preds = %else108, %while.end115
  %ifval167 = phi i64 [ %call162, %while.end115 ], [ %call166, %else108 ], !dbg !93
  br label %merge85, !dbg !93

while.cond113:                                    ; preds = %merge156, %then107
  %self116 = load i64, ptr %self, align 8, !dbg !102
  %etag117 = call i64 @TokenKind.RBracket(), !dbg !102
  %call118 = call i64 @Parser.check(i64 %self116, i64 %etag117), !dbg !102
  %not.cmp119 = icmp eq i64 %call118, 0, !dbg !102
  %not120 = zext i1 %not.cmp119 to i64, !dbg !102
  %and.l121 = trunc i64 %not120 to i1, !dbg !102
  br i1 %and.l121, label %and.rhs122, label %and.merge123, !dbg !102

while.body114:                                    ; preds = %and.merge123
  %self131 = load i64, ptr %self, align 8, !dbg !102
  %etag132 = call i64 @TokenKind.StringLit(), !dbg !102
  %call133 = call i64 @Parser.check(i64 %self131, i64 %etag132), !dbg !102
  %cond134 = trunc i64 %call133 to i1, !dbg !102
  br i1 %cond134, label %then135, label %else136, !dbg !102

while.end115:                                     ; preds = %else136, %and.merge123
  %self160 = load i64, ptr %self, align 8, !dbg !93
  %etag161 = call i64 @TokenKind.RBracket(), !dbg !93
  %call162 = call i64 @Parser.expect(i64 %self160, i64 %etag161), !dbg !93
  br label %merge109, !dbg !93

and.rhs122:                                       ; preds = %while.cond113
  %self124 = load i64, ptr %self, align 8, !dbg !102
  %call125 = call i64 @Parser.at_end(i64 %self124), !dbg !102
  %not.cmp126 = icmp eq i64 %call125, 0, !dbg !102
  %not127 = zext i1 %not.cmp126 to i64, !dbg !102
  %and.r128 = trunc i64 %not127 to i1, !dbg !102
  br label %and.merge123, !dbg !102

and.merge123:                                     ; preds = %and.rhs122, %while.cond113
  %and129 = phi i64 [ 0, %while.cond113 ], [ %not127, %and.rhs122 ], !dbg !102
  %cond130 = trunc i64 %and129 to i1, !dbg !102
  br i1 %cond130, label %while.body114, label %while.end115, !dbg !102

then135:                                          ; preds = %while.body114
  %requires138 = load i64, ptr %requires, align 8, !dbg !102
  %self139 = load i64, ptr %self, align 8, !dbg !102
  %a.ptr140 = inttoptr i64 %self139 to ptr, !dbg !102
  %call141 = call ptr @Parser.parse_string_content(ptr %a.ptr140), !dbg !102
  %r.nat142 = ptrtoint ptr %call141 to i64, !dbg !102
  %call143 = call i64 @List.push(i64 %requires138, i64 %r.nat142), !dbg !102
  br label %merge137, !dbg !102

else136:                                          ; preds = %while.body114
  %self144 = load i64, ptr %self, align 8, !dbg !102
  %self145 = load i64, ptr %self, align 8, !dbg !102
  %call146 = call i64 @Parser.cur_pos(i64 %self145), !dbg !102
  %call147 = call i64 @Parser.error(i64 %self144, i64 %call146, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !102
  br label %while.end115, !dbg !93

merge137:                                         ; preds = %post.break148, %then135
  %ifval149 = phi i64 [ %call143, %then135 ], [ 0, %post.break148 ], !dbg !93
  %self150 = load i64, ptr %self, align 8, !dbg !93
  %etag151 = call i64 @TokenKind.Comma(), !dbg !93
  %call152 = call i64 @Parser.check(i64 %self150, i64 %etag151), !dbg !93
  %cond153 = trunc i64 %call152 to i1, !dbg !93
  br i1 %cond153, label %then154, label %else155, !dbg !93

post.break148:                                    ; No predecessors!
  br label %merge137, !dbg !93

then154:                                          ; preds = %merge137
  %self157 = load i64, ptr %self, align 8, !dbg !93
  %call158 = call i64 @Parser.advance(i64 %self157), !dbg !93
  br label %merge156, !dbg !93

else155:                                          ; preds = %merge137
  br label %merge156, !dbg !93

merge156:                                         ; preds = %else155, %then154
  %ifval159 = phi i64 [ %call158, %then154 ], [ 0, %else155 ], !dbg !93
  br label %while.cond113, !dbg !93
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

define i64 @Parser.parse_fn_decl(ptr %0, i1 %1, ptr %2) !dbg !103 {
entry:
  %self = alloca ptr, align 8, !dbg !94
  store ptr %0, ptr %self, align 8, !dbg !94
  %is_pub = alloca i64, align 8, !dbg !94
  %p.nat = zext i1 %1 to i64, !dbg !94
  store i64 %p.nat, ptr %is_pub, align 8, !dbg !94
  %effect = alloca i64, align 8, !dbg !94
  store ptr %2, ptr %effect, align 8, !dbg !94
  %self1 = load i64, ptr %self, align 8, !dbg !116
  %etag = call i64 @TokenKind.KwFn(), !dbg !116
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !116
  %fn_pos = alloca i64, align 8, !dbg !116
  store i64 %call, ptr %fn_pos, align 8, !dbg !116
    #dbg_declare(ptr %fn_pos, !105, !DIExpression(), !117)
  %name = alloca ptr, align 8, !dbg !118
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !118
    #dbg_declare(ptr %name, !106, !DIExpression(), !119)
  %self2 = load i64, ptr %self, align 8, !dbg !118
  %etag3 = call i64 @TokenKind.Ident(), !dbg !118
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !118
  %cond = trunc i64 %call4 to i1, !dbg !118
  br i1 %cond, label %then, label %else, !dbg !118

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !120
  %call6 = call i64 @Parser.advance_lexeme(i64 %self5), !dbg !120
  store i64 %call6, ptr %name, align 8, !dbg !120
  br label %merge, !dbg !120

else:                                             ; preds = %entry
  %self7 = load i64, ptr %self, align 8, !dbg !120
  %self8 = load i64, ptr %self, align 8, !dbg !120
  %call9 = call i64 @Parser.cur_pos(i64 %self8), !dbg !120
  %call10 = call i64 @Parser.error(i64 %self7, i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !120
  br label %merge, !dbg !120

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ %call10, %else ], !dbg !120
  %self11 = load i64, ptr %self, align 8, !dbg !121
  %call12 = call i64 @Parser.parse_type_params(i64 %self11), !dbg !121
  %type_params = alloca i64, align 8, !dbg !121
  store i64 %call12, ptr %type_params, align 8, !dbg !121
    #dbg_declare(ptr %type_params, !107, !DIExpression(), !122)
  %params = alloca i64, align 8, !dbg !123
  %call13 = call i64 @List.new(), !dbg !123
  store i64 %call13, ptr %params, align 8, !dbg !123
    #dbg_declare(ptr %params, !108, !DIExpression(), !124)
  %self14 = load i64, ptr %self, align 8, !dbg !123
  %etag15 = call i64 @TokenKind.LParen(), !dbg !123
  %call16 = call i64 @Parser.check(i64 %self14, i64 %etag15), !dbg !123
  %cond17 = trunc i64 %call16 to i1, !dbg !123
  br i1 %cond17, label %then18, label %else19, !dbg !123

then18:                                           ; preds = %merge
  %self21 = load i64, ptr %self, align 8, !dbg !123
  %call22 = call i64 @Parser.advance(i64 %self21), !dbg !123
  %self23 = load i64, ptr %self, align 8, !dbg !125
  %call24 = call i64 @Parser.parse_params(i64 %self23), !dbg !125
  store i64 %call24, ptr %params, align 8, !dbg !125
  br label %merge20, !dbg !125

else19:                                           ; preds = %merge
  %self25 = load i64, ptr %self, align 8, !dbg !125
  %self26 = load i64, ptr %self, align 8, !dbg !125
  %call27 = call i64 @Parser.cur_pos(i64 %self26), !dbg !125
  %call28 = call i64 @Parser.error(i64 %self25, i64 %call27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !125
  %open_steps = alloca i64, align 8, !dbg !126
  store i64 0, ptr %open_steps, align 8, !dbg !126
    #dbg_declare(ptr %open_steps, !109, !DIExpression(), !127)
  br label %while.cond, !dbg !128

merge20:                                          ; preds = %merge81, %then18
  %ifval87 = phi i64 [ %call24, %then18 ], [ %ifval86, %merge81 ], !dbg !129
  %self88 = load i64, ptr %self, align 8, !dbg !129
  %etag89 = call i64 @TokenKind.RParen(), !dbg !129
  %call90 = call i64 @Parser.check(i64 %self88, i64 %etag89), !dbg !129
  %cond91 = trunc i64 %call90 to i1, !dbg !129
  br i1 %cond91, label %then92, label %else93, !dbg !129

while.cond:                                       ; preds = %while.body, %else19
  %self29 = load i64, ptr %self, align 8, !dbg !128
  %call30 = call i64 @Parser.at_end(i64 %self29), !dbg !128
  %not.cmp = icmp eq i64 %call30, 0, !dbg !128
  %not = zext i1 %not.cmp to i64, !dbg !128
  %and.l = trunc i64 %not to i1, !dbg !128
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !128

while.body:                                       ; preds = %and.merge68
  %self73 = load i64, ptr %self, align 8, !dbg !128
  %call74 = call i64 @Parser.advance(i64 %self73), !dbg !128
  %cur = load i64, ptr %open_steps, align 8, !dbg !130
  %addaug = add i64 %cur, 1, !dbg !130
  store i64 %addaug, ptr %open_steps, align 8, !dbg !130
  br label %while.cond, !dbg !130

while.end:                                        ; preds = %and.merge68
  %self75 = load i64, ptr %self, align 8, !dbg !130
  %etag76 = call i64 @TokenKind.LParen(), !dbg !130
  %call77 = call i64 @Parser.check(i64 %self75, i64 %etag76), !dbg !130
  %cond78 = trunc i64 %call77 to i1, !dbg !130
  br i1 %cond78, label %then79, label %else80, !dbg !130

and.rhs:                                          ; preds = %while.cond
  %self31 = load i64, ptr %self, align 8, !dbg !128
  %etag32 = call i64 @TokenKind.LParen(), !dbg !128
  %call33 = call i64 @Parser.check(i64 %self31, i64 %etag32), !dbg !128
  %not.cmp34 = icmp eq i64 %call33, 0, !dbg !128
  %not35 = zext i1 %not.cmp34 to i64, !dbg !128
  %and.r = trunc i64 %not35 to i1, !dbg !128
  br label %and.merge, !dbg !128

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not35, %and.rhs ], !dbg !128
  %and.l36 = trunc i64 %and to i1, !dbg !128
  br i1 %and.l36, label %and.rhs37, label %and.merge38, !dbg !128

and.rhs37:                                        ; preds = %and.merge
  %self39 = load i64, ptr %self, align 8, !dbg !128
  %etag40 = call i64 @TokenKind.LBrace(), !dbg !128
  %call41 = call i64 @Parser.check(i64 %self39, i64 %etag40), !dbg !128
  %not.cmp42 = icmp eq i64 %call41, 0, !dbg !128
  %not43 = zext i1 %not.cmp42 to i64, !dbg !128
  %and.r44 = trunc i64 %not43 to i1, !dbg !128
  br label %and.merge38, !dbg !128

and.merge38:                                      ; preds = %and.rhs37, %and.merge
  %and45 = phi i64 [ 0, %and.merge ], [ %not43, %and.rhs37 ], !dbg !128
  %and.l46 = trunc i64 %and45 to i1, !dbg !128
  br i1 %and.l46, label %and.rhs47, label %and.merge48, !dbg !128

and.rhs47:                                        ; preds = %and.merge38
  %self49 = load i64, ptr %self, align 8, !dbg !128
  %etag50 = call i64 @TokenKind.Newline(), !dbg !128
  %call51 = call i64 @Parser.check(i64 %self49, i64 %etag50), !dbg !128
  %not.cmp52 = icmp eq i64 %call51, 0, !dbg !128
  %not53 = zext i1 %not.cmp52 to i64, !dbg !128
  %and.r54 = trunc i64 %not53 to i1, !dbg !128
  br label %and.merge48, !dbg !128

and.merge48:                                      ; preds = %and.rhs47, %and.merge38
  %and55 = phi i64 [ 0, %and.merge38 ], [ %not53, %and.rhs47 ], !dbg !128
  %and.l56 = trunc i64 %and55 to i1, !dbg !128
  br i1 %and.l56, label %and.rhs57, label %and.merge58, !dbg !128

and.rhs57:                                        ; preds = %and.merge48
  %self59 = load i64, ptr %self, align 8, !dbg !128
  %etag60 = call i64 @TokenKind.KwWhere(), !dbg !128
  %call61 = call i64 @Parser.check(i64 %self59, i64 %etag60), !dbg !128
  %not.cmp62 = icmp eq i64 %call61, 0, !dbg !128
  %not63 = zext i1 %not.cmp62 to i64, !dbg !128
  %and.r64 = trunc i64 %not63 to i1, !dbg !128
  br label %and.merge58, !dbg !128

and.merge58:                                      ; preds = %and.rhs57, %and.merge48
  %and65 = phi i64 [ 0, %and.merge48 ], [ %not63, %and.rhs57 ], !dbg !128
  %and.l66 = trunc i64 %and65 to i1, !dbg !128
  br i1 %and.l66, label %and.rhs67, label %and.merge68, !dbg !128

and.rhs67:                                        ; preds = %and.merge58
  %open_steps69 = load i64, ptr %open_steps, align 8, !dbg !128
  %lt = icmp slt i64 %open_steps69, 512, !dbg !128
  %lt.i64 = zext i1 %lt to i64, !dbg !128
  %and.r70 = trunc i64 %lt.i64 to i1, !dbg !128
  br label %and.merge68, !dbg !128

and.merge68:                                      ; preds = %and.rhs67, %and.merge58
  %and71 = phi i64 [ 0, %and.merge58 ], [ %lt.i64, %and.rhs67 ], !dbg !128
  %cond72 = trunc i64 %and71 to i1, !dbg !128
  br i1 %cond72, label %while.body, label %while.end, !dbg !128

then79:                                           ; preds = %while.end
  %self82 = load i64, ptr %self, align 8, !dbg !130
  %call83 = call i64 @Parser.advance(i64 %self82), !dbg !130
  %self84 = load i64, ptr %self, align 8, !dbg !129
  %call85 = call i64 @Parser.parse_params(i64 %self84), !dbg !129
  store i64 %call85, ptr %params, align 8, !dbg !129
  br label %merge81, !dbg !129

else80:                                           ; preds = %while.end
  br label %merge81, !dbg !129

merge81:                                          ; preds = %else80, %then79
  %ifval86 = phi i64 [ %call85, %then79 ], [ 0, %else80 ], !dbg !129
  br label %merge20, !dbg !129

then92:                                           ; preds = %merge20
  %self95 = load i64, ptr %self, align 8, !dbg !129
  %call96 = call i64 @Parser.advance(i64 %self95), !dbg !129
  br label %merge94, !dbg !129

else93:                                           ; preds = %merge20
  %self97 = load i64, ptr %self, align 8, !dbg !129
  %call98 = call i64 @Parser.at_end(i64 %self97), !dbg !129
  %not.cmp99 = icmp eq i64 %call98, 0, !dbg !129
  %not100 = zext i1 %not.cmp99 to i64, !dbg !129
  %and.l101 = trunc i64 %not100 to i1, !dbg !129
  br i1 %and.l101, label %and.rhs102, label %and.merge103, !dbg !129

merge94:                                          ; preds = %merge134, %then92
  %ifval210 = phi i64 [ %call96, %then92 ], [ %ifval209, %merge134 ], !dbg !131
  %ret_type = alloca i64, align 8, !dbg !132
  %etag211 = call i64 @Option.None(), !dbg !132
  store i64 %etag211, ptr %ret_type, align 8, !dbg !132
    #dbg_declare(ptr %ret_type, !111, !DIExpression(), !133)
  %self212 = load i64, ptr %self, align 8, !dbg !132
  %etag213 = call i64 @TokenKind.LBrace(), !dbg !132
  %call214 = call i64 @Parser.check(i64 %self212, i64 %etag213), !dbg !132
  %not.cmp215 = icmp eq i64 %call214, 0, !dbg !132
  %not216 = zext i1 %not.cmp215 to i64, !dbg !132
  %and.l217 = trunc i64 %not216 to i1, !dbg !132
  br i1 %and.l217, label %and.rhs218, label %and.merge219, !dbg !132

and.rhs102:                                       ; preds = %else93
  %self104 = load i64, ptr %self, align 8, !dbg !129
  %etag105 = call i64 @TokenKind.LBrace(), !dbg !129
  %call106 = call i64 @Parser.check(i64 %self104, i64 %etag105), !dbg !129
  %not.cmp107 = icmp eq i64 %call106, 0, !dbg !129
  %not108 = zext i1 %not.cmp107 to i64, !dbg !129
  %and.r109 = trunc i64 %not108 to i1, !dbg !129
  br label %and.merge103, !dbg !129

and.merge103:                                     ; preds = %and.rhs102, %else93
  %and110 = phi i64 [ 0, %else93 ], [ %not108, %and.rhs102 ], !dbg !129
  %and.l111 = trunc i64 %and110 to i1, !dbg !129
  br i1 %and.l111, label %and.rhs112, label %and.merge113, !dbg !129

and.rhs112:                                       ; preds = %and.merge103
  %self114 = load i64, ptr %self, align 8, !dbg !129
  %etag115 = call i64 @TokenKind.Newline(), !dbg !129
  %call116 = call i64 @Parser.check(i64 %self114, i64 %etag115), !dbg !129
  %not.cmp117 = icmp eq i64 %call116, 0, !dbg !129
  %not118 = zext i1 %not.cmp117 to i64, !dbg !129
  %and.r119 = trunc i64 %not118 to i1, !dbg !129
  br label %and.merge113, !dbg !129

and.merge113:                                     ; preds = %and.rhs112, %and.merge103
  %and120 = phi i64 [ 0, %and.merge103 ], [ %not118, %and.rhs112 ], !dbg !129
  %and.l121 = trunc i64 %and120 to i1, !dbg !129
  br i1 %and.l121, label %and.rhs122, label %and.merge123, !dbg !129

and.rhs122:                                       ; preds = %and.merge113
  %self124 = load i64, ptr %self, align 8, !dbg !129
  %etag125 = call i64 @TokenKind.KwWhere(), !dbg !129
  %call126 = call i64 @Parser.check(i64 %self124, i64 %etag125), !dbg !129
  %not.cmp127 = icmp eq i64 %call126, 0, !dbg !129
  %not128 = zext i1 %not.cmp127 to i64, !dbg !129
  %and.r129 = trunc i64 %not128 to i1, !dbg !129
  br label %and.merge123, !dbg !129

and.merge123:                                     ; preds = %and.rhs122, %and.merge113
  %and130 = phi i64 [ 0, %and.merge113 ], [ %not128, %and.rhs122 ], !dbg !129
  %cond131 = trunc i64 %and130 to i1, !dbg !129
  br i1 %cond131, label %then132, label %else133, !dbg !129

then132:                                          ; preds = %and.merge123
  %self135 = load i64, ptr %self, align 8, !dbg !129
  %self136 = load i64, ptr %self, align 8, !dbg !129
  %call137 = call i64 @Parser.cur_pos(i64 %self136), !dbg !129
  %call138 = call i64 @Parser.error(i64 %self135, i64 %call137, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !129
  %close_steps = alloca i64, align 8, !dbg !134
  store i64 0, ptr %close_steps, align 8, !dbg !134
    #dbg_declare(ptr %close_steps, !110, !DIExpression(), !135)
  br label %while.cond139, !dbg !136

else133:                                          ; preds = %and.merge123
  br label %merge134, !dbg !131

merge134:                                         ; preds = %else133, %merge205
  %ifval209 = phi i64 [ %ifval208, %merge205 ], [ 0, %else133 ], !dbg !131
  br label %merge94, !dbg !131

while.cond139:                                    ; preds = %while.body140, %then132
  %self142 = load i64, ptr %self, align 8, !dbg !136
  %call143 = call i64 @Parser.at_end(i64 %self142), !dbg !136
  %not.cmp144 = icmp eq i64 %call143, 0, !dbg !136
  %not145 = zext i1 %not.cmp144 to i64, !dbg !136
  %and.l146 = trunc i64 %not145 to i1, !dbg !136
  br i1 %and.l146, label %and.rhs147, label %and.merge148, !dbg !136

while.body140:                                    ; preds = %and.merge188
  %self195 = load i64, ptr %self, align 8, !dbg !136
  %call196 = call i64 @Parser.advance(i64 %self195), !dbg !136
  %cur197 = load i64, ptr %close_steps, align 8, !dbg !131
  %addaug198 = add i64 %cur197, 1, !dbg !131
  store i64 %addaug198, ptr %close_steps, align 8, !dbg !131
  br label %while.cond139, !dbg !131

while.end141:                                     ; preds = %and.merge188
  %self199 = load i64, ptr %self, align 8, !dbg !131
  %etag200 = call i64 @TokenKind.RParen(), !dbg !131
  %call201 = call i64 @Parser.check(i64 %self199, i64 %etag200), !dbg !131
  %cond202 = trunc i64 %call201 to i1, !dbg !131
  br i1 %cond202, label %then203, label %else204, !dbg !131

and.rhs147:                                       ; preds = %while.cond139
  %self149 = load i64, ptr %self, align 8, !dbg !136
  %etag150 = call i64 @TokenKind.RParen(), !dbg !136
  %call151 = call i64 @Parser.check(i64 %self149, i64 %etag150), !dbg !136
  %not.cmp152 = icmp eq i64 %call151, 0, !dbg !136
  %not153 = zext i1 %not.cmp152 to i64, !dbg !136
  %and.r154 = trunc i64 %not153 to i1, !dbg !136
  br label %and.merge148, !dbg !136

and.merge148:                                     ; preds = %and.rhs147, %while.cond139
  %and155 = phi i64 [ 0, %while.cond139 ], [ %not153, %and.rhs147 ], !dbg !136
  %and.l156 = trunc i64 %and155 to i1, !dbg !136
  br i1 %and.l156, label %and.rhs157, label %and.merge158, !dbg !136

and.rhs157:                                       ; preds = %and.merge148
  %self159 = load i64, ptr %self, align 8, !dbg !136
  %etag160 = call i64 @TokenKind.LBrace(), !dbg !136
  %call161 = call i64 @Parser.check(i64 %self159, i64 %etag160), !dbg !136
  %not.cmp162 = icmp eq i64 %call161, 0, !dbg !136
  %not163 = zext i1 %not.cmp162 to i64, !dbg !136
  %and.r164 = trunc i64 %not163 to i1, !dbg !136
  br label %and.merge158, !dbg !136

and.merge158:                                     ; preds = %and.rhs157, %and.merge148
  %and165 = phi i64 [ 0, %and.merge148 ], [ %not163, %and.rhs157 ], !dbg !136
  %and.l166 = trunc i64 %and165 to i1, !dbg !136
  br i1 %and.l166, label %and.rhs167, label %and.merge168, !dbg !136

and.rhs167:                                       ; preds = %and.merge158
  %self169 = load i64, ptr %self, align 8, !dbg !136
  %etag170 = call i64 @TokenKind.Newline(), !dbg !136
  %call171 = call i64 @Parser.check(i64 %self169, i64 %etag170), !dbg !136
  %not.cmp172 = icmp eq i64 %call171, 0, !dbg !136
  %not173 = zext i1 %not.cmp172 to i64, !dbg !136
  %and.r174 = trunc i64 %not173 to i1, !dbg !136
  br label %and.merge168, !dbg !136

and.merge168:                                     ; preds = %and.rhs167, %and.merge158
  %and175 = phi i64 [ 0, %and.merge158 ], [ %not173, %and.rhs167 ], !dbg !136
  %and.l176 = trunc i64 %and175 to i1, !dbg !136
  br i1 %and.l176, label %and.rhs177, label %and.merge178, !dbg !136

and.rhs177:                                       ; preds = %and.merge168
  %self179 = load i64, ptr %self, align 8, !dbg !136
  %etag180 = call i64 @TokenKind.KwWhere(), !dbg !136
  %call181 = call i64 @Parser.check(i64 %self179, i64 %etag180), !dbg !136
  %not.cmp182 = icmp eq i64 %call181, 0, !dbg !136
  %not183 = zext i1 %not.cmp182 to i64, !dbg !136
  %and.r184 = trunc i64 %not183 to i1, !dbg !136
  br label %and.merge178, !dbg !136

and.merge178:                                     ; preds = %and.rhs177, %and.merge168
  %and185 = phi i64 [ 0, %and.merge168 ], [ %not183, %and.rhs177 ], !dbg !136
  %and.l186 = trunc i64 %and185 to i1, !dbg !136
  br i1 %and.l186, label %and.rhs187, label %and.merge188, !dbg !136

and.rhs187:                                       ; preds = %and.merge178
  %close_steps189 = load i64, ptr %close_steps, align 8, !dbg !136
  %lt190 = icmp slt i64 %close_steps189, 512, !dbg !136
  %lt.i64191 = zext i1 %lt190 to i64, !dbg !136
  %and.r192 = trunc i64 %lt.i64191 to i1, !dbg !136
  br label %and.merge188, !dbg !136

and.merge188:                                     ; preds = %and.rhs187, %and.merge178
  %and193 = phi i64 [ 0, %and.merge178 ], [ %lt.i64191, %and.rhs187 ], !dbg !136
  %cond194 = trunc i64 %and193 to i1, !dbg !136
  br i1 %cond194, label %while.body140, label %while.end141, !dbg !136

then203:                                          ; preds = %while.end141
  %self206 = load i64, ptr %self, align 8, !dbg !131
  %call207 = call i64 @Parser.advance(i64 %self206), !dbg !131
  br label %merge205, !dbg !131

else204:                                          ; preds = %while.end141
  br label %merge205, !dbg !131

merge205:                                         ; preds = %else204, %then203
  %ifval208 = phi i64 [ %call207, %then203 ], [ 0, %else204 ], !dbg !131
  br label %merge134, !dbg !131

and.rhs218:                                       ; preds = %merge94
  %self220 = load i64, ptr %self, align 8, !dbg !132
  %etag221 = call i64 @TokenKind.Newline(), !dbg !132
  %call222 = call i64 @Parser.check(i64 %self220, i64 %etag221), !dbg !132
  %not.cmp223 = icmp eq i64 %call222, 0, !dbg !132
  %not224 = zext i1 %not.cmp223 to i64, !dbg !132
  %and.r225 = trunc i64 %not224 to i1, !dbg !132
  br label %and.merge219, !dbg !132

and.merge219:                                     ; preds = %and.rhs218, %merge94
  %and226 = phi i64 [ 0, %merge94 ], [ %not224, %and.rhs218 ], !dbg !132
  %and.l227 = trunc i64 %and226 to i1, !dbg !132
  br i1 %and.l227, label %and.rhs228, label %and.merge229, !dbg !132

and.rhs228:                                       ; preds = %and.merge219
  %self230 = load i64, ptr %self, align 8, !dbg !132
  %etag231 = call i64 @TokenKind.EOF(), !dbg !132
  %call232 = call i64 @Parser.check(i64 %self230, i64 %etag231), !dbg !132
  %not.cmp233 = icmp eq i64 %call232, 0, !dbg !132
  %not234 = zext i1 %not.cmp233 to i64, !dbg !132
  %and.r235 = trunc i64 %not234 to i1, !dbg !132
  br label %and.merge229, !dbg !132

and.merge229:                                     ; preds = %and.rhs228, %and.merge219
  %and236 = phi i64 [ 0, %and.merge219 ], [ %not234, %and.rhs228 ], !dbg !132
  %and.l237 = trunc i64 %and236 to i1, !dbg !132
  br i1 %and.l237, label %and.rhs238, label %and.merge239, !dbg !132

and.rhs238:                                       ; preds = %and.merge229
  %self240 = load i64, ptr %self, align 8, !dbg !132
  %etag241 = call i64 @TokenKind.KwWhere(), !dbg !132
  %call242 = call i64 @Parser.check(i64 %self240, i64 %etag241), !dbg !132
  %not.cmp243 = icmp eq i64 %call242, 0, !dbg !132
  %not244 = zext i1 %not.cmp243 to i64, !dbg !132
  %and.r245 = trunc i64 %not244 to i1, !dbg !132
  br label %and.merge239, !dbg !132

and.merge239:                                     ; preds = %and.rhs238, %and.merge229
  %and246 = phi i64 [ 0, %and.merge229 ], [ %not244, %and.rhs238 ], !dbg !132
  %cond247 = trunc i64 %and246 to i1, !dbg !132
  br i1 %cond247, label %then248, label %else249, !dbg !132

then248:                                          ; preds = %and.merge239
  %self251 = load i64, ptr %self, align 8, !dbg !132
  %call252 = call i64 @Parser.is_type_start_token(i64 %self251), !dbg !132
  %cond253 = trunc i64 %call252 to i1, !dbg !132
  br i1 %cond253, label %then254, label %else255, !dbg !132

else249:                                          ; preds = %and.merge239
  br label %merge250, !dbg !137

merge250:                                         ; preds = %else249, %merge256
  %ifval284 = phi i64 [ %ifval283, %merge256 ], [ 0, %else249 ], !dbg !137
  %where_clauses = alloca i64, align 8, !dbg !138
  %call285 = call i64 @List.new(), !dbg !138
  store i64 %call285, ptr %where_clauses, align 8, !dbg !138
    #dbg_declare(ptr %where_clauses, !112, !DIExpression(), !139)
  %self286 = load i64, ptr %self, align 8, !dbg !138
  %etag287 = call i64 @TokenKind.KwWhere(), !dbg !138
  %call288 = call i64 @Parser.check(i64 %self286, i64 %etag287), !dbg !138
  %cond289 = trunc i64 %call288 to i1, !dbg !138
  br i1 %cond289, label %then290, label %else291, !dbg !138

then254:                                          ; preds = %then248
  %tag = call i64 @Option.Some(), !dbg !137
  %self257 = load i64, ptr %self, align 8, !dbg !137
  %call258 = call i64 @Parser.parse_type(i64 %self257), !dbg !137
  %shl = shl i64 %call258, 8, !dbg !137
  %enum = or i64 %shl, %tag, !dbg !137
  store i64 %enum, ptr %ret_type, align 8, !dbg !137
  br label %merge256, !dbg !137

else255:                                          ; preds = %then248
  %self259 = load i64, ptr %self, align 8, !dbg !137
  %self260 = load i64, ptr %self, align 8, !dbg !137
  %call261 = call i64 @Parser.cur_pos(i64 %self260), !dbg !137
  %call262 = call i64 @Parser.error(i64 %self259, i64 %call261, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !137
  %self263 = load i64, ptr %self, align 8, !dbg !137
  %call264 = call i64 @Parser.at_end(i64 %self263), !dbg !137
  %not.cmp265 = icmp eq i64 %call264, 0, !dbg !137
  %not266 = zext i1 %not.cmp265 to i64, !dbg !137
  %and.l267 = trunc i64 %not266 to i1, !dbg !137
  br i1 %and.l267, label %and.rhs268, label %and.merge269, !dbg !137

merge256:                                         ; preds = %merge279, %then254
  %ifval283 = phi i64 [ %enum, %then254 ], [ %ifval282, %merge279 ], !dbg !137
  br label %merge250, !dbg !137

and.rhs268:                                       ; preds = %else255
  %self270 = load i64, ptr %self, align 8, !dbg !137
  %call271 = call i64 @Parser.is_decl_start(i64 %self270), !dbg !137
  %not.cmp272 = icmp eq i64 %call271, 0, !dbg !137
  %not273 = zext i1 %not.cmp272 to i64, !dbg !137
  %and.r274 = trunc i64 %not273 to i1, !dbg !137
  br label %and.merge269, !dbg !137

and.merge269:                                     ; preds = %and.rhs268, %else255
  %and275 = phi i64 [ 0, %else255 ], [ %not273, %and.rhs268 ], !dbg !137
  %cond276 = trunc i64 %and275 to i1, !dbg !137
  br i1 %cond276, label %then277, label %else278, !dbg !137

then277:                                          ; preds = %and.merge269
  %self280 = load i64, ptr %self, align 8, !dbg !137
  %call281 = call i64 @Parser.advance(i64 %self280), !dbg !137
  br label %merge279, !dbg !137

else278:                                          ; preds = %and.merge269
  br label %merge279, !dbg !137

merge279:                                         ; preds = %else278, %then277
  %ifval282 = phi i64 [ %call281, %then277 ], [ 0, %else278 ], !dbg !137
  br label %merge256, !dbg !137

then290:                                          ; preds = %merge250
  %self293 = load i64, ptr %self, align 8, !dbg !140
  %call294 = call i64 @Parser.parse_where_clauses(i64 %self293), !dbg !140
  store i64 %call294, ptr %where_clauses, align 8, !dbg !140
  br label %merge292, !dbg !140

else291:                                          ; preds = %merge250
  br label %merge292, !dbg !140

merge292:                                         ; preds = %else291, %then290
  %ifval295 = phi i64 [ %call294, %then290 ], [ 0, %else291 ], !dbg !140
  %self296 = load i64, ptr %self, align 8, !dbg !140
  %call297 = call i64 @Parser.skip_newlines(i64 %self296), !dbg !140
  %has_body = alloca i64, align 8, !dbg !141
  store i64 0, ptr %has_body, align 8, !dbg !141
    #dbg_declare(ptr %has_body, !113, !DIExpression(), !142)
  %body_block = alloca i64, align 8, !dbg !143
  %self298 = load i64, ptr %self, align 8, !dbg !143
  %a.ptr = inttoptr i64 %self298 to ptr, !dbg !143
  %a.ptr299 = inttoptr i64 %call to ptr, !dbg !143
  %call300 = call i64 @Parser.empty_block(ptr %a.ptr, ptr %a.ptr299), !dbg !143
  store i64 %call300, ptr %body_block, align 8, !dbg !143
    #dbg_declare(ptr %body_block, !114, !DIExpression(), !144)
  %body = alloca i64, align 8, !dbg !145
  %etag301 = call i64 @Option.None(), !dbg !145
  store i64 %etag301, ptr %body, align 8, !dbg !145
    #dbg_declare(ptr %body, !115, !DIExpression(), !146)
  %self302 = load i64, ptr %self, align 8, !dbg !145
  %etag303 = call i64 @TokenKind.LBrace(), !dbg !145
  %call304 = call i64 @Parser.check(i64 %self302, i64 %etag303), !dbg !145
  %cond305 = trunc i64 %call304 to i1, !dbg !145
  br i1 %cond305, label %then306, label %else307, !dbg !145

then306:                                          ; preds = %merge292
  %self309 = load i64, ptr %self, align 8, !dbg !147
  %call310 = call i64 @Parser.parse_block(i64 %self309), !dbg !147
  store i64 %call310, ptr %body_block, align 8, !dbg !147
  store i64 1, ptr %has_body, align 8, !dbg !148
  %tag311 = call i64 @Option.Some(), !dbg !149
  %body_block312 = load i64, ptr %body_block, align 8, !dbg !149
  %shl313 = shl i64 %body_block312, 8, !dbg !149
  %enum314 = or i64 %shl313, %tag311, !dbg !149
  store i64 %enum314, ptr %body, align 8, !dbg !149
  br label %merge308, !dbg !149

else307:                                          ; preds = %merge292
  br label %merge308, !dbg !149

merge308:                                         ; preds = %else307, %then306
  %ifval315 = phi i64 [ %enum314, %then306 ], [ 0, %else307 ], !dbg !149
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !150
  %is_pub316 = load i64, ptr %is_pub, align 8, !dbg !150
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !150
  store i64 %is_pub316, ptr %field, align 8, !dbg !150
  %field317 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !150
  store i64 %call, ptr %field317, align 8, !dbg !150
  %name318 = load ptr, ptr %name, align 8, !dbg !150
  %v.i64 = ptrtoint ptr %name318 to i64, !dbg !150
  %field319 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !150
  store i64 %v.i64, ptr %field319, align 8, !dbg !150
  %field320 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !150
  store i64 %call12, ptr %field320, align 8, !dbg !150
  %params321 = load i64, ptr %params, align 8, !dbg !150
  %field322 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !150
  store i64 %params321, ptr %field322, align 8, !dbg !150
  %ret_type323 = load i64, ptr %ret_type, align 8, !dbg !150
  %field324 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !150
  store i64 %ret_type323, ptr %field324, align 8, !dbg !150
  %where_clauses325 = load i64, ptr %where_clauses, align 8, !dbg !150
  %field326 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !150
  store i64 %where_clauses325, ptr %field326, align 8, !dbg !150
  %has_body327 = load i64, ptr %has_body, align 8, !dbg !150
  %field328 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !150
  store i64 %has_body327, ptr %field328, align 8, !dbg !150
  %body_block329 = load i64, ptr %body_block, align 8, !dbg !150
  %field330 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !150
  store i64 %body_block329, ptr %field330, align 8, !dbg !150
  %body331 = load i64, ptr %body, align 8, !dbg !150
  %field332 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !150
  store i64 %body331, ptr %field332, align 8, !dbg !150
  %effect333 = load i64, ptr %effect, align 8, !dbg !150
  %field334 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !150
  store i64 %effect333, ptr %field334, align 8, !dbg !150
  %self335 = load i64, ptr %self, align 8, !dbg !150
  %a.ptr336 = inttoptr i64 %self335 to ptr, !dbg !150
  %call337 = call ptr @Parser.consume_annotations(ptr %a.ptr336), !dbg !150
  %r.nat = ptrtoint ptr %call337 to i64, !dbg !150
  %field338 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !150
  store i64 %r.nat, ptr %field338, align 8, !dbg !150
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !150
  ret i64 %struct.i64, !dbg !150
}

declare i64 @TokenKind.KwStruct()

define void @Parser.warn_unsupported_annotations(ptr %0, ptr %1) !dbg !151 {
entry:
  %self = alloca ptr, align 8, !dbg !152
  store ptr %0, ptr %self, align 8, !dbg !152
  %kind = alloca ptr, align 8, !dbg !152
  store ptr %1, ptr %kind, align 8, !dbg !152
  %self1 = load i64, ptr %self, align 8, !dbg !152
  %xm.ptr = inttoptr i64 %self1 to ptr, !dbg !152
  %fget = call i64 @Parser.__field_get_pending_annotations(ptr %xm.ptr), !dbg !152
  %call = call i64 @List.len(i64 %fget), !dbg !152
  %gt = icmp sgt i64 %call, 0, !dbg !152
  %gt.i64 = zext i1 %gt to i64, !dbg !152
  %cond = trunc i64 %gt.i64 to i1, !dbg !152
  br i1 %cond, label %then, label %else, !dbg !152

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !152
  %self3 = load i64, ptr %self, align 8, !dbg !152
  %call4 = call i64 @Parser.cur_pos(i64 %self3), !dbg !152
  %call5 = call i64 @Parser.error(i64 %self2, i64 %call4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !152
  %call6 = call i64 @List.new(), !dbg !156
  %self7 = load i64, ptr %self, align 8, !dbg !156
  %fset = call i64 @Parser.__field_set_pending_annotations(i64 %self7, i64 %call6), !dbg !156
  br label %merge, !dbg !156

else:                                             ; preds = %entry
  br label %merge, !dbg !156

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ 0, %else ], !dbg !156
  ret void, !dbg !156
}

declare i64 @Decl.Struct(i64)

define i64 @Parser.parse_struct_decl(ptr %0, i1 %1) !dbg !157 {
entry:
  %self = alloca ptr, align 8, !dbg !156
  store ptr %0, ptr %self, align 8, !dbg !156
  %is_pub = alloca i64, align 8, !dbg !156
  %p.nat = zext i1 %1 to i64, !dbg !156
  store i64 %p.nat, ptr %is_pub, align 8, !dbg !156
  %self1 = load i64, ptr %self, align 8, !dbg !174
  %etag = call i64 @TokenKind.KwStruct(), !dbg !174
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !174
  %struct_pos = alloca i64, align 8, !dbg !174
  store i64 %call, ptr %struct_pos, align 8, !dbg !174
    #dbg_declare(ptr %struct_pos, !159, !DIExpression(), !175)
  %name = alloca ptr, align 8, !dbg !176
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !176
    #dbg_declare(ptr %name, !160, !DIExpression(), !177)
  %self2 = load i64, ptr %self, align 8, !dbg !176
  %etag3 = call i64 @TokenKind.Ident(), !dbg !176
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !176
  %cond = trunc i64 %call4 to i1, !dbg !176
  br i1 %cond, label %then, label %else, !dbg !176

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !178
  %call6 = call i64 @Parser.advance_lexeme(i64 %self5), !dbg !178
  store i64 %call6, ptr %name, align 8, !dbg !178
  br label %merge, !dbg !178

else:                                             ; preds = %entry
  %self7 = load i64, ptr %self, align 8, !dbg !178
  %self8 = load i64, ptr %self, align 8, !dbg !178
  %call9 = call i64 @Parser.cur_pos(i64 %self8), !dbg !178
  %call10 = call i64 @Parser.error(i64 %self7, i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !178
  br label %merge, !dbg !178

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ %call10, %else ], !dbg !178
  %self11 = load i64, ptr %self, align 8, !dbg !179
  %call12 = call i64 @Parser.parse_type_params(i64 %self11), !dbg !179
  %type_params = alloca i64, align 8, !dbg !179
  store i64 %call12, ptr %type_params, align 8, !dbg !179
    #dbg_declare(ptr %type_params, !161, !DIExpression(), !180)
  %self13 = load i64, ptr %self, align 8, !dbg !179
  %call14 = call i64 @Parser.skip_newlines(i64 %self13), !dbg !179
  %self15 = load i64, ptr %self, align 8, !dbg !179
  %etag16 = call i64 @TokenKind.LBrace(), !dbg !179
  %call17 = call i64 @Parser.expect(i64 %self15, i64 %etag16), !dbg !179
  %self18 = load i64, ptr %self, align 8, !dbg !179
  %call19 = call i64 @Parser.skip_newlines(i64 %self18), !dbg !179
  %fields = alloca i64, align 8, !dbg !181
  %call20 = call i64 @List.new(), !dbg !181
  store i64 %call20, ptr %fields, align 8, !dbg !181
    #dbg_declare(ptr %fields, !162, !DIExpression(), !182)
  %methods = alloca i64, align 8, !dbg !183
  %call21 = call i64 @List.new(), !dbg !183
  store i64 %call21, ptr %methods, align 8, !dbg !183
    #dbg_declare(ptr %methods, !163, !DIExpression(), !184)
  %embeds = alloca i64, align 8, !dbg !185
  %call22 = call i64 @List.new(), !dbg !185
  store i64 %call22, ptr %embeds, align 8, !dbg !185
    #dbg_declare(ptr %embeds, !164, !DIExpression(), !186)
  %rb = alloca i64, align 8, !dbg !187
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !187
    #dbg_declare(ptr %rb, !165, !DIExpression(), !188)
  %steps = alloca i64, align 8, !dbg !189
  store i64 0, ptr %steps, align 8, !dbg !189
    #dbg_declare(ptr %steps, !166, !DIExpression(), !190)
  br label %while.cond, !dbg !191

while.cond:                                       ; preds = %merge294, %merge
  %self23 = load i64, ptr %self, align 8, !dbg !191
  %call24 = call i64 @Parser.at_end(i64 %self23), !dbg !191
  %not.cmp = icmp eq i64 %call24, 0, !dbg !191
  %not = zext i1 %not.cmp to i64, !dbg !191
  %cond25 = trunc i64 %not to i1, !dbg !191
  br i1 %cond25, label %while.body, label %while.end, !dbg !191

while.body:                                       ; preds = %while.cond
  %steps26 = load i64, ptr %steps, align 8, !dbg !191
  %ge = icmp sge i64 %steps26, 4096, !dbg !191
  %ge.i64 = zext i1 %ge to i64, !dbg !191
  %cond27 = trunc i64 %ge.i64 to i1, !dbg !191
  br i1 %cond27, label %then28, label %else29, !dbg !191

while.end:                                        ; preds = %then92, %then42, %then28, %while.cond
  %self311 = load i64, ptr %self, align 8, !dbg !192
  %etag312 = call i64 @TokenKind.RBrace(), !dbg !192
  %call313 = call i64 @Parser.check(i64 %self311, i64 %etag312), !dbg !192
  %cond314 = trunc i64 %call313 to i1, !dbg !192
  br i1 %cond314, label %then315, label %else316, !dbg !192

then28:                                           ; preds = %while.body
  %self31 = load i64, ptr %self, align 8, !dbg !191
  %self32 = load i64, ptr %self, align 8, !dbg !191
  %call33 = call i64 @Parser.cur_pos(i64 %self32), !dbg !191
  %call34 = call i64 @Parser.error(i64 %self31, i64 %call33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !191
  br label %while.end, !dbg !193

else29:                                           ; preds = %while.body
  br label %merge30, !dbg !193

merge30:                                          ; preds = %else29, %post.break
  %ifval35 = phi i64 [ 0, %post.break ], [ 0, %else29 ], !dbg !193
  %cur = load i64, ptr %steps, align 8, !dbg !194
  %addaug = add i64 %cur, 1, !dbg !194
  store i64 %addaug, ptr %steps, align 8, !dbg !194
  %self36 = load i64, ptr %self, align 8, !dbg !194
  %call37 = call i64 @Parser.skip_newlines(i64 %self36), !dbg !194
  %self38 = load i64, ptr %self, align 8, !dbg !194
  %etag39 = call i64 @TokenKind.RBrace(), !dbg !194
  %call40 = call i64 @Parser.check(i64 %self38, i64 %etag39), !dbg !194
  %cond41 = trunc i64 %call40 to i1, !dbg !194
  br i1 %cond41, label %then42, label %else43, !dbg !194

post.break:                                       ; No predecessors!
  br label %merge30, !dbg !193

then42:                                           ; preds = %merge30
  br label %while.end, !dbg !195

else43:                                           ; preds = %merge30
  br label %merge44, !dbg !195

merge44:                                          ; preds = %else43, %post.break45
  %ifval46 = phi i64 [ 0, %post.break45 ], [ 0, %else43 ], !dbg !195
  %self47 = load i64, ptr %self, align 8, !dbg !195
  %call48 = call i64 @Parser.is_decl_start(i64 %self47), !dbg !195
  %and.l = trunc i64 %call48 to i1, !dbg !195
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !195

post.break45:                                     ; No predecessors!
  br label %merge44, !dbg !195

and.rhs:                                          ; preds = %merge44
  %self49 = load i64, ptr %self, align 8, !dbg !195
  %etag50 = call i64 @TokenKind.KwFn(), !dbg !195
  %call51 = call i64 @Parser.check(i64 %self49, i64 %etag50), !dbg !195
  %not.cmp52 = icmp eq i64 %call51, 0, !dbg !195
  %not53 = zext i1 %not.cmp52 to i64, !dbg !195
  %and.r = trunc i64 %not53 to i1, !dbg !195
  br label %and.merge, !dbg !195

and.merge:                                        ; preds = %and.rhs, %merge44
  %and = phi i64 [ 0, %merge44 ], [ %not53, %and.rhs ], !dbg !195
  %and.l54 = trunc i64 %and to i1, !dbg !195
  br i1 %and.l54, label %and.rhs55, label %and.merge56, !dbg !195

and.rhs55:                                        ; preds = %and.merge
  %self57 = load i64, ptr %self, align 8, !dbg !195
  %etag58 = call i64 @TokenKind.KwPub(), !dbg !195
  %call59 = call i64 @Parser.check(i64 %self57, i64 %etag58), !dbg !195
  %and.l60 = trunc i64 %call59 to i1, !dbg !195
  br i1 %and.l60, label %and.rhs61, label %and.merge62, !dbg !195

and.merge56:                                      ; preds = %and.merge62, %and.merge
  %and71 = phi i64 [ 0, %and.merge ], [ %not69, %and.merge62 ], !dbg !195
  %and.l72 = trunc i64 %and71 to i1, !dbg !195
  br i1 %and.l72, label %and.rhs73, label %and.merge74, !dbg !195

and.rhs61:                                        ; preds = %and.rhs55
  %self63 = load i64, ptr %self, align 8, !dbg !195
  %call64 = call i64 @Parser.peek_kind(i64 %self63), !dbg !195
  %etag65 = call i64 @TokenKind.KwFn(), !dbg !195
  %eq = icmp eq i64 %call64, %etag65, !dbg !195
  %eq.i64 = zext i1 %eq to i64, !dbg !195
  %and.r66 = trunc i64 %eq.i64 to i1, !dbg !195
  br label %and.merge62, !dbg !195

and.merge62:                                      ; preds = %and.rhs61, %and.rhs55
  %and67 = phi i64 [ 0, %and.rhs55 ], [ %eq.i64, %and.rhs61 ], !dbg !195
  %not.cmp68 = icmp eq i64 %and67, 0, !dbg !195
  %not69 = zext i1 %not.cmp68 to i64, !dbg !195
  %and.r70 = trunc i64 %not69 to i1, !dbg !195
  br label %and.merge56, !dbg !195

and.rhs73:                                        ; preds = %and.merge56
  %self75 = load i64, ptr %self, align 8, !dbg !195
  %call76 = call i64 @Parser.is_effect_ident(i64 %self75), !dbg !195
  %and.l77 = trunc i64 %call76 to i1, !dbg !195
  br i1 %and.l77, label %and.rhs78, label %and.merge79, !dbg !195

and.merge74:                                      ; preds = %and.merge79, %and.merge56
  %and90 = phi i64 [ 0, %and.merge56 ], [ %not88, %and.merge79 ], !dbg !195
  %cond91 = trunc i64 %and90 to i1, !dbg !195
  br i1 %cond91, label %then92, label %else93, !dbg !195

and.rhs78:                                        ; preds = %and.rhs73
  %self80 = load i64, ptr %self, align 8, !dbg !195
  %call81 = call i64 @Parser.peek_kind(i64 %self80), !dbg !195
  %etag82 = call i64 @TokenKind.KwFn(), !dbg !195
  %eq83 = icmp eq i64 %call81, %etag82, !dbg !195
  %eq.i6484 = zext i1 %eq83 to i64, !dbg !195
  %and.r85 = trunc i64 %eq.i6484 to i1, !dbg !195
  br label %and.merge79, !dbg !195

and.merge79:                                      ; preds = %and.rhs78, %and.rhs73
  %and86 = phi i64 [ 0, %and.rhs73 ], [ %eq.i6484, %and.rhs78 ], !dbg !195
  %not.cmp87 = icmp eq i64 %and86, 0, !dbg !195
  %not88 = zext i1 %not.cmp87 to i64, !dbg !195
  %and.r89 = trunc i64 %not88 to i1, !dbg !195
  br label %and.merge74, !dbg !195

then92:                                           ; preds = %and.merge74
  %self95 = load i64, ptr %self, align 8, !dbg !195
  %self96 = load i64, ptr %self, align 8, !dbg !195
  %call97 = call i64 @Parser.cur_pos(i64 %self96), !dbg !195
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !195
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !195
  %concat98 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !195
  %concat.i6499 = ptrtoint ptr %concat98 to i64, !dbg !195
  %call100 = call i64 @Parser.error(i64 %self95, i64 %call97, i64 %concat.i6499), !dbg !195
  br label %while.end, !dbg !196

else93:                                           ; preds = %and.merge74
  br label %merge94, !dbg !196

merge94:                                          ; preds = %else93, %post.break101
  %ifval102 = phi i64 [ 0, %post.break101 ], [ 0, %else93 ], !dbg !196
  %self103 = load i64, ptr %self, align 8, !dbg !197
  %xm.ptr = inttoptr i64 %self103 to ptr, !dbg !197
  %fget = call i64 @Parser.__field_get_pos(ptr %xm.ptr), !dbg !197
  %before = alloca i64, align 8, !dbg !197
  store i64 %fget, ptr %before, align 8, !dbg !197
    #dbg_declare(ptr %before, !167, !DIExpression(), !198)
  %member_pub = alloca i64, align 8, !dbg !199
  store i64 0, ptr %member_pub, align 8, !dbg !199
    #dbg_declare(ptr %member_pub, !168, !DIExpression(), !200)
  %self104 = load i64, ptr %self, align 8, !dbg !199
  %etag105 = call i64 @TokenKind.KwPub(), !dbg !199
  %call106 = call i64 @Parser.check(i64 %self104, i64 %etag105), !dbg !199
  %cond107 = trunc i64 %call106 to i1, !dbg !199
  br i1 %cond107, label %then108, label %else109, !dbg !199

post.break101:                                    ; No predecessors!
  br label %merge94, !dbg !196

then108:                                          ; preds = %merge94
  store i64 1, ptr %member_pub, align 8, !dbg !201
  %self111 = load i64, ptr %self, align 8, !dbg !201
  %call112 = call i64 @Parser.advance(i64 %self111), !dbg !201
  br label %merge110, !dbg !201

else109:                                          ; preds = %merge94
  br label %merge110, !dbg !201

merge110:                                         ; preds = %else109, %then108
  %ifval113 = phi i64 [ %call112, %then108 ], [ 0, %else109 ], !dbg !201
  %self114 = load i64, ptr %self, align 8, !dbg !201
  %etag115 = call i64 @TokenKind.KwFn(), !dbg !201
  %call116 = call i64 @Parser.check(i64 %self114, i64 %etag115), !dbg !201
  %cond117 = trunc i64 %call116 to i1, !dbg !201
  br i1 %cond117, label %then118, label %else119, !dbg !201

then118:                                          ; preds = %merge110
  %methods121 = load i64, ptr %methods, align 8, !dbg !201
  %self122 = load i64, ptr %self, align 8, !dbg !201
  %member_pub123 = load i64, ptr %member_pub, align 8, !dbg !201
  %etag124 = call i64 @Option.None(), !dbg !201
  %a.ptr = inttoptr i64 %self122 to ptr, !dbg !201
  %a.i1 = trunc i64 %member_pub123 to i1, !dbg !201
  %a.ptr125 = inttoptr i64 %etag124 to ptr, !dbg !201
  %call126 = call i64 @Parser.parse_fn_decl(ptr %a.ptr, i1 %a.i1, ptr %a.ptr125), !dbg !201
  %call127 = call i64 @List.push(i64 %methods121, i64 %call126), !dbg !201
  br label %merge120, !dbg !201

else119:                                          ; preds = %merge110
  %self128 = load i64, ptr %self, align 8, !dbg !201
  %call129 = call i64 @Parser.is_effect_ident(i64 %self128), !dbg !201
  %and.l130 = trunc i64 %call129 to i1, !dbg !201
  br i1 %and.l130, label %and.rhs131, label %and.merge132, !dbg !201

merge120:                                         ; preds = %merge143, %then118
  %ifval285 = phi i64 [ %call127, %then118 ], [ %ifval284, %merge143 ], !dbg !192
  %self286 = load i64, ptr %self, align 8, !dbg !192
  %xm.ptr287 = inttoptr i64 %self286 to ptr, !dbg !192
  %fget288 = call i64 @Parser.__field_get_pos(ptr %xm.ptr287), !dbg !192
  %eq289 = icmp eq i64 %fget288, %fget, !dbg !192
  %eq.i64290 = zext i1 %eq289 to i64, !dbg !192
  %cond291 = trunc i64 %eq.i64290 to i1, !dbg !192
  br i1 %cond291, label %then292, label %else293, !dbg !192

and.rhs131:                                       ; preds = %else119
  %self133 = load i64, ptr %self, align 8, !dbg !201
  %call134 = call i64 @Parser.peek_kind(i64 %self133), !dbg !201
  %etag135 = call i64 @TokenKind.KwFn(), !dbg !201
  %eq136 = icmp eq i64 %call134, %etag135, !dbg !201
  %eq.i64137 = zext i1 %eq136 to i64, !dbg !201
  %and.r138 = trunc i64 %eq.i64137 to i1, !dbg !201
  br label %and.merge132, !dbg !201

and.merge132:                                     ; preds = %and.rhs131, %else119
  %and139 = phi i64 [ 0, %else119 ], [ %eq.i64137, %and.rhs131 ], !dbg !201
  %cond140 = trunc i64 %and139 to i1, !dbg !201
  br i1 %cond140, label %then141, label %else142, !dbg !201

then141:                                          ; preds = %and.merge132
  %self144 = load i64, ptr %self, align 8, !dbg !202
  %call145 = call i64 @Parser.advance_lexeme(i64 %self144), !dbg !202
  %eff_name = alloca i64, align 8, !dbg !202
  store i64 %call145, ptr %eff_name, align 8, !dbg !202
    #dbg_declare(ptr %eff_name, !169, !DIExpression(), !203)
  %methods146 = load i64, ptr %methods, align 8, !dbg !202
  %self147 = load i64, ptr %self, align 8, !dbg !202
  %member_pub148 = load i64, ptr %member_pub, align 8, !dbg !202
  %tag = call i64 @Option.Some(), !dbg !202
  %shl = shl i64 %call145, 8, !dbg !202
  %enum = or i64 %shl, %tag, !dbg !202
  %a.ptr149 = inttoptr i64 %self147 to ptr, !dbg !202
  %a.i1150 = trunc i64 %member_pub148 to i1, !dbg !202
  %a.ptr151 = inttoptr i64 %enum to ptr, !dbg !202
  %call152 = call i64 @Parser.parse_fn_decl(ptr %a.ptr149, i1 %a.i1150, ptr %a.ptr151), !dbg !202
  %call153 = call i64 @List.push(i64 %methods146, i64 %call152), !dbg !202
  br label %merge143, !dbg !202

else142:                                          ; preds = %and.merge132
  %self154 = load i64, ptr %self, align 8, !dbg !202
  %etag155 = call i64 @TokenKind.Ident(), !dbg !202
  %call156 = call i64 @Parser.check(i64 %self154, i64 %etag155), !dbg !202
  %cond157 = trunc i64 %call156 to i1, !dbg !202
  br i1 %cond157, label %then158, label %else159, !dbg !202

merge143:                                         ; preds = %merge160, %then141
  %ifval284 = phi i64 [ %call153, %then141 ], [ %ifval283, %merge160 ], !dbg !192
  br label %merge120, !dbg !192

then158:                                          ; preds = %else142
  %self161 = load i64, ptr %self, align 8, !dbg !204
  %call162 = call i64 @Parser.cur_pos(i64 %self161), !dbg !204
  %field_pos = alloca i64, align 8, !dbg !204
  store i64 %call162, ptr %field_pos, align 8, !dbg !204
    #dbg_declare(ptr %field_pos, !170, !DIExpression(), !205)
  %self163 = load i64, ptr %self, align 8, !dbg !206
  %call164 = call i64 @Parser.advance_lexeme(i64 %self163), !dbg !206
  %field_name = alloca i64, align 8, !dbg !206
  store i64 %call164, ptr %field_name, align 8, !dbg !206
    #dbg_declare(ptr %field_name, !171, !DIExpression(), !207)
  %field_type = alloca ptr, align 8, !dbg !208
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !208
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !208
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !208
  %field165 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !208
  store i64 %call162, ptr %field165, align 8, !dbg !208
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !208
  %enum.ptr = call ptr @TypeExpr.Named(i64 %struct.i64), !dbg !208
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !208
  store i64 %enum.i64, ptr %field_type, align 8, !dbg !208
    #dbg_declare(ptr %field_type, !172, !DIExpression(), !209)
  %self166 = load i64, ptr %self, align 8, !dbg !208
  %etag167 = call i64 @TokenKind.Colon(), !dbg !208
  %call168 = call i64 @Parser.check(i64 %self166, i64 %etag167), !dbg !208
  %cond169 = trunc i64 %call168 to i1, !dbg !208
  br i1 %cond169, label %then170, label %else171, !dbg !208

else159:                                          ; preds = %else142
  %self230 = load i64, ptr %self, align 8, !dbg !210
  %self231 = load i64, ptr %self, align 8, !dbg !210
  %call232 = call i64 @Parser.cur_pos(i64 %self231), !dbg !210
  %call233 = call i64 @Parser.error(i64 %self230, i64 %call232, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !210
  br label %while.cond234, !dbg !192

merge160:                                         ; preds = %merge279, %merge209
  %ifval283 = phi i64 [ %call229, %merge209 ], [ %ifval282, %merge279 ], !dbg !192
  br label %merge143, !dbg !192

then170:                                          ; preds = %then158
  %self173 = load i64, ptr %self, align 8, !dbg !208
  %call174 = call i64 @Parser.advance(i64 %self173), !dbg !208
  %self175 = load i64, ptr %self, align 8, !dbg !208
  %call176 = call i64 @Parser.is_type_start_token(i64 %self175), !dbg !208
  %cond177 = trunc i64 %call176 to i1, !dbg !208
  br i1 %cond177, label %then178, label %else179, !dbg !208

else171:                                          ; preds = %then158
  %self188 = load i64, ptr %self, align 8, !dbg !211
  %self189 = load i64, ptr %self, align 8, !dbg !211
  %call190 = call i64 @Parser.cur_pos(i64 %self189), !dbg !211
  %call191 = call i64 @Parser.error(i64 %self188, i64 %call190, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !211
  %self192 = load i64, ptr %self, align 8, !dbg !211
  %call193 = call i64 @Parser.is_type_start_token(i64 %self192), !dbg !211
  %cond194 = trunc i64 %call193 to i1, !dbg !211
  br i1 %cond194, label %then195, label %else196, !dbg !211

merge172:                                         ; preds = %merge197, %merge180
  %ifval201 = phi i64 [ %ifval187, %merge180 ], [ %ifval200, %merge197 ], !dbg !212
  %default_value = alloca i64, align 8, !dbg !213
  %etag202 = call i64 @Option.None(), !dbg !213
  store i64 %etag202, ptr %default_value, align 8, !dbg !213
    #dbg_declare(ptr %default_value, !173, !DIExpression(), !214)
  %self203 = load i64, ptr %self, align 8, !dbg !213
  %etag204 = call i64 @TokenKind.Assign(), !dbg !213
  %call205 = call i64 @Parser.check(i64 %self203, i64 %etag204), !dbg !213
  %cond206 = trunc i64 %call205 to i1, !dbg !213
  br i1 %cond206, label %then207, label %else208, !dbg !213

then178:                                          ; preds = %then170
  %self181 = load i64, ptr %self, align 8, !dbg !211
  %call182 = call i64 @Parser.parse_type(i64 %self181), !dbg !211
  store i64 %call182, ptr %field_type, align 8, !dbg !211
  br label %merge180, !dbg !211

else179:                                          ; preds = %then170
  %self183 = load i64, ptr %self, align 8, !dbg !211
  %self184 = load i64, ptr %self, align 8, !dbg !211
  %call185 = call i64 @Parser.cur_pos(i64 %self184), !dbg !211
  %call186 = call i64 @Parser.error(i64 %self183, i64 %call185, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !211
  br label %merge180, !dbg !211

merge180:                                         ; preds = %else179, %then178
  %ifval187 = phi i64 [ %call182, %then178 ], [ %call186, %else179 ], !dbg !211
  br label %merge172, !dbg !211

then195:                                          ; preds = %else171
  %self198 = load i64, ptr %self, align 8, !dbg !212
  %call199 = call i64 @Parser.parse_type(i64 %self198), !dbg !212
  store i64 %call199, ptr %field_type, align 8, !dbg !212
  br label %merge197, !dbg !212

else196:                                          ; preds = %else171
  br label %merge197, !dbg !212

merge197:                                         ; preds = %else196, %then195
  %ifval200 = phi i64 [ %call199, %then195 ], [ 0, %else196 ], !dbg !212
  br label %merge172, !dbg !212

then207:                                          ; preds = %merge172
  %self210 = load i64, ptr %self, align 8, !dbg !213
  %call211 = call i64 @Parser.advance(i64 %self210), !dbg !213
  %tag212 = call i64 @Option.Some(), !dbg !210
  %self213 = load i64, ptr %self, align 8, !dbg !210
  %call214 = call i64 @Parser.parse_expr(i64 %self213), !dbg !210
  %shl215 = shl i64 %call214, 8, !dbg !210
  %enum216 = or i64 %shl215, %tag212, !dbg !210
  store i64 %enum216, ptr %default_value, align 8, !dbg !210
  br label %merge209, !dbg !210

else208:                                          ; preds = %merge172
  br label %merge209, !dbg !210

merge209:                                         ; preds = %else208, %then207
  %ifval217 = phi i64 [ %enum216, %then207 ], [ 0, %else208 ], !dbg !210
  %fields218 = load i64, ptr %fields, align 8, !dbg !210
  %struct219 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !210
  %field220 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct219, i32 0, i32 0, !dbg !210
  store i64 %call164, ptr %field220, align 8, !dbg !210
  %field221 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct219, i32 0, i32 1, !dbg !210
  store i64 %call162, ptr %field221, align 8, !dbg !210
  %field_type222 = load ptr, ptr %field_type, align 8, !dbg !210
  %v.i64 = ptrtoint ptr %field_type222 to i64, !dbg !210
  %field223 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct219, i32 0, i32 2, !dbg !210
  store i64 %v.i64, ptr %field223, align 8, !dbg !210
  %default_value224 = load i64, ptr %default_value, align 8, !dbg !210
  %field225 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct219, i32 0, i32 3, !dbg !210
  store i64 %default_value224, ptr %field225, align 8, !dbg !210
  %struct.i64226 = ptrtoint ptr %struct219 to i64, !dbg !210
  %call227 = call i64 @List.push(i64 %fields218, i64 %struct.i64226), !dbg !210
  %self228 = load i64, ptr %self, align 8, !dbg !210
  %call229 = call i64 @Parser.expect_newline(i64 %self228), !dbg !210
  br label %merge160, !dbg !210

while.cond234:                                    ; preds = %while.body235, %else159
  %self237 = load i64, ptr %self, align 8, !dbg !192
  %call238 = call i64 @Parser.at_end(i64 %self237), !dbg !192
  %not.cmp239 = icmp eq i64 %call238, 0, !dbg !192
  %not240 = zext i1 %not.cmp239 to i64, !dbg !192
  %and.l241 = trunc i64 %not240 to i1, !dbg !192
  br i1 %and.l241, label %and.rhs242, label %and.merge243, !dbg !192

while.body235:                                    ; preds = %and.merge263
  %self271 = load i64, ptr %self, align 8, !dbg !192
  %call272 = call i64 @Parser.advance(i64 %self271), !dbg !192
  br label %while.cond234, !dbg !192

while.end236:                                     ; preds = %and.merge263
  %self273 = load i64, ptr %self, align 8, !dbg !192
  %etag274 = call i64 @TokenKind.Newline(), !dbg !192
  %call275 = call i64 @Parser.check(i64 %self273, i64 %etag274), !dbg !192
  %cond276 = trunc i64 %call275 to i1, !dbg !192
  br i1 %cond276, label %then277, label %else278, !dbg !192

and.rhs242:                                       ; preds = %while.cond234
  %self244 = load i64, ptr %self, align 8, !dbg !192
  %etag245 = call i64 @TokenKind.Newline(), !dbg !192
  %call246 = call i64 @Parser.check(i64 %self244, i64 %etag245), !dbg !192
  %not.cmp247 = icmp eq i64 %call246, 0, !dbg !192
  %not248 = zext i1 %not.cmp247 to i64, !dbg !192
  %and.r249 = trunc i64 %not248 to i1, !dbg !192
  br label %and.merge243, !dbg !192

and.merge243:                                     ; preds = %and.rhs242, %while.cond234
  %and250 = phi i64 [ 0, %while.cond234 ], [ %not248, %and.rhs242 ], !dbg !192
  %and.l251 = trunc i64 %and250 to i1, !dbg !192
  br i1 %and.l251, label %and.rhs252, label %and.merge253, !dbg !192

and.rhs252:                                       ; preds = %and.merge243
  %self254 = load i64, ptr %self, align 8, !dbg !192
  %etag255 = call i64 @TokenKind.RBrace(), !dbg !192
  %call256 = call i64 @Parser.check(i64 %self254, i64 %etag255), !dbg !192
  %not.cmp257 = icmp eq i64 %call256, 0, !dbg !192
  %not258 = zext i1 %not.cmp257 to i64, !dbg !192
  %and.r259 = trunc i64 %not258 to i1, !dbg !192
  br label %and.merge253, !dbg !192

and.merge253:                                     ; preds = %and.rhs252, %and.merge243
  %and260 = phi i64 [ 0, %and.merge243 ], [ %not258, %and.rhs252 ], !dbg !192
  %and.l261 = trunc i64 %and260 to i1, !dbg !192
  br i1 %and.l261, label %and.rhs262, label %and.merge263, !dbg !192

and.rhs262:                                       ; preds = %and.merge253
  %self264 = load i64, ptr %self, align 8, !dbg !192
  %call265 = call i64 @Parser.is_decl_start(i64 %self264), !dbg !192
  %not.cmp266 = icmp eq i64 %call265, 0, !dbg !192
  %not267 = zext i1 %not.cmp266 to i64, !dbg !192
  %and.r268 = trunc i64 %not267 to i1, !dbg !192
  br label %and.merge263, !dbg !192

and.merge263:                                     ; preds = %and.rhs262, %and.merge253
  %and269 = phi i64 [ 0, %and.merge253 ], [ %not267, %and.rhs262 ], !dbg !192
  %cond270 = trunc i64 %and269 to i1, !dbg !192
  br i1 %cond270, label %while.body235, label %while.end236, !dbg !192

then277:                                          ; preds = %while.end236
  %self280 = load i64, ptr %self, align 8, !dbg !192
  %call281 = call i64 @Parser.advance(i64 %self280), !dbg !192
  br label %merge279, !dbg !192

else278:                                          ; preds = %while.end236
  br label %merge279, !dbg !192

merge279:                                         ; preds = %else278, %then277
  %ifval282 = phi i64 [ %call281, %then277 ], [ 0, %else278 ], !dbg !192
  br label %merge160, !dbg !192

then292:                                          ; preds = %merge120
  %self295 = load i64, ptr %self, align 8, !dbg !192
  %self296 = load i64, ptr %self, align 8, !dbg !192
  %call297 = call i64 @Parser.cur_pos(i64 %self296), !dbg !192
  %call298 = call i64 @Parser.error(i64 %self295, i64 %call297, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !192
  %self299 = load i64, ptr %self, align 8, !dbg !192
  %call300 = call i64 @Parser.at_end(i64 %self299), !dbg !192
  %not.cmp301 = icmp eq i64 %call300, 0, !dbg !192
  %not302 = zext i1 %not.cmp301 to i64, !dbg !192
  %cond303 = trunc i64 %not302 to i1, !dbg !192
  br i1 %cond303, label %then304, label %else305, !dbg !192

else293:                                          ; preds = %merge120
  br label %merge294, !dbg !192

merge294:                                         ; preds = %else293, %merge306
  %ifval310 = phi i64 [ %ifval309, %merge306 ], [ 0, %else293 ], !dbg !192
  br label %while.cond, !dbg !192

then304:                                          ; preds = %then292
  %self307 = load i64, ptr %self, align 8, !dbg !192
  %call308 = call i64 @Parser.advance(i64 %self307), !dbg !192
  br label %merge306, !dbg !192

else305:                                          ; preds = %then292
  br label %merge306, !dbg !192

merge306:                                         ; preds = %else305, %then304
  %ifval309 = phi i64 [ %call308, %then304 ], [ 0, %else305 ], !dbg !192
  br label %merge294, !dbg !192

then315:                                          ; preds = %while.end
  %self318 = load i64, ptr %self, align 8, !dbg !192
  %call319 = call i64 @Parser.advance(i64 %self318), !dbg !192
  br label %merge317, !dbg !192

else316:                                          ; preds = %while.end
  %self320 = load i64, ptr %self, align 8, !dbg !192
  %call321 = call i64 @Parser.at_end(i64 %self320), !dbg !192
  %cond322 = trunc i64 %call321 to i1, !dbg !192
  br i1 %cond322, label %then323, label %else324, !dbg !192

merge317:                                         ; preds = %merge325, %then315
  %ifval333 = phi i64 [ %call319, %then315 ], [ %ifval332, %merge325 ], !dbg !192
  %struct334 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !215
  %is_pub335 = load i64, ptr %is_pub, align 8, !dbg !215
  %field336 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct334, i32 0, i32 0, !dbg !215
  store i64 %is_pub335, ptr %field336, align 8, !dbg !215
  %field337 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct334, i32 0, i32 1, !dbg !215
  store i64 %call, ptr %field337, align 8, !dbg !215
  %name338 = load ptr, ptr %name, align 8, !dbg !215
  %v.i64339 = ptrtoint ptr %name338 to i64, !dbg !215
  %field340 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct334, i32 0, i32 2, !dbg !215
  store i64 %v.i64339, ptr %field340, align 8, !dbg !215
  %field341 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct334, i32 0, i32 3, !dbg !215
  store i64 %call12, ptr %field341, align 8, !dbg !215
  %fields342 = load i64, ptr %fields, align 8, !dbg !215
  %field343 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct334, i32 0, i32 4, !dbg !215
  store i64 %fields342, ptr %field343, align 8, !dbg !215
  %methods344 = load i64, ptr %methods, align 8, !dbg !215
  %field345 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct334, i32 0, i32 5, !dbg !215
  store i64 %methods344, ptr %field345, align 8, !dbg !215
  %embeds346 = load i64, ptr %embeds, align 8, !dbg !215
  %field347 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct334, i32 0, i32 6, !dbg !215
  store i64 %embeds346, ptr %field347, align 8, !dbg !215
  %struct.i64348 = ptrtoint ptr %struct334 to i64, !dbg !215
  ret i64 %struct.i64348, !dbg !215

then323:                                          ; preds = %else316
  %self326 = load i64, ptr %self, align 8, !dbg !192
  %concat327 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !192
  %concat.i64328 = ptrtoint ptr %concat327 to i64, !dbg !192
  %concat329 = call ptr @__vela_string_concat(i64 %concat.i64328, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !192
  %concat.i64330 = ptrtoint ptr %concat329 to i64, !dbg !192
  %call331 = call i64 @Parser.error(i64 %self326, i64 %call, i64 %concat.i64330), !dbg !192
  br label %merge325, !dbg !192

else324:                                          ; preds = %else316
  br label %merge325, !dbg !192

merge325:                                         ; preds = %else324, %then323
  %ifval332 = phi i64 [ %call331, %then323 ], [ 0, %else324 ], !dbg !192
  br label %merge317, !dbg !192
}

declare i64 @TokenKind.KwEnum()

declare i64 @Decl.Enum(i64)

define i64 @Parser.parse_enum_decl(ptr %0, i1 %1) !dbg !216 {
entry:
  %self = alloca ptr, align 8, !dbg !215
  store ptr %0, ptr %self, align 8, !dbg !215
  %is_pub = alloca i64, align 8, !dbg !215
  %p.nat = zext i1 %1 to i64, !dbg !215
  store i64 %p.nat, ptr %is_pub, align 8, !dbg !215
  %self1 = load i64, ptr %self, align 8, !dbg !229
  %etag = call i64 @TokenKind.KwEnum(), !dbg !229
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !229
  %enum_pos = alloca i64, align 8, !dbg !229
  store i64 %call, ptr %enum_pos, align 8, !dbg !229
    #dbg_declare(ptr %enum_pos, !218, !DIExpression(), !230)
  %name = alloca ptr, align 8, !dbg !231
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !231
    #dbg_declare(ptr %name, !219, !DIExpression(), !232)
  %self2 = load i64, ptr %self, align 8, !dbg !231
  %etag3 = call i64 @TokenKind.Ident(), !dbg !231
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !231
  %cond = trunc i64 %call4 to i1, !dbg !231
  br i1 %cond, label %then, label %else, !dbg !231

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !233
  %call6 = call i64 @Parser.advance_lexeme(i64 %self5), !dbg !233
  store i64 %call6, ptr %name, align 8, !dbg !233
  br label %merge, !dbg !233

else:                                             ; preds = %entry
  %self7 = load i64, ptr %self, align 8, !dbg !233
  %self8 = load i64, ptr %self, align 8, !dbg !233
  %call9 = call i64 @Parser.cur_pos(i64 %self8), !dbg !233
  %call10 = call i64 @Parser.error(i64 %self7, i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !233
  br label %merge, !dbg !233

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ %call10, %else ], !dbg !233
  %self11 = load i64, ptr %self, align 8, !dbg !234
  %call12 = call i64 @Parser.parse_type_params(i64 %self11), !dbg !234
  %type_params = alloca i64, align 8, !dbg !234
  store i64 %call12, ptr %type_params, align 8, !dbg !234
    #dbg_declare(ptr %type_params, !220, !DIExpression(), !235)
  %self13 = load i64, ptr %self, align 8, !dbg !234
  %call14 = call i64 @Parser.skip_newlines(i64 %self13), !dbg !234
  %self15 = load i64, ptr %self, align 8, !dbg !234
  %etag16 = call i64 @TokenKind.LBrace(), !dbg !234
  %call17 = call i64 @Parser.expect(i64 %self15, i64 %etag16), !dbg !234
  %self18 = load i64, ptr %self, align 8, !dbg !234
  %call19 = call i64 @Parser.skip_newlines(i64 %self18), !dbg !234
  %variants = alloca i64, align 8, !dbg !236
  %call20 = call i64 @List.new(), !dbg !236
  store i64 %call20, ptr %variants, align 8, !dbg !236
    #dbg_declare(ptr %variants, !221, !DIExpression(), !237)
  %rb = alloca i64, align 8, !dbg !238
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !238
    #dbg_declare(ptr %rb, !222, !DIExpression(), !239)
  %steps = alloca i64, align 8, !dbg !240
  store i64 0, ptr %steps, align 8, !dbg !240
    #dbg_declare(ptr %steps, !223, !DIExpression(), !241)
  br label %while.cond, !dbg !242

while.cond:                                       ; preds = %merge248, %merge132, %merge
  %self21 = load i64, ptr %self, align 8, !dbg !242
  %call22 = call i64 @Parser.at_end(i64 %self21), !dbg !242
  %not.cmp = icmp eq i64 %call22, 0, !dbg !242
  %not = zext i1 %not.cmp to i64, !dbg !242
  %cond23 = trunc i64 %not to i1, !dbg !242
  br i1 %cond23, label %while.body, label %while.end, !dbg !242

while.body:                                       ; preds = %while.cond
  %steps24 = load i64, ptr %steps, align 8, !dbg !242
  %ge = icmp sge i64 %steps24, 20000, !dbg !242
  %ge.i64 = zext i1 %ge to i64, !dbg !242
  %cond25 = trunc i64 %ge.i64 to i1, !dbg !242
  br i1 %cond25, label %then26, label %else27, !dbg !242

while.end:                                        ; preds = %then48, %then40, %then26, %while.cond
  %self265 = load i64, ptr %self, align 8, !dbg !243
  %etag266 = call i64 @TokenKind.RBrace(), !dbg !243
  %call267 = call i64 @Parser.check(i64 %self265, i64 %etag266), !dbg !243
  %cond268 = trunc i64 %call267 to i1, !dbg !243
  br i1 %cond268, label %then269, label %else270, !dbg !243

then26:                                           ; preds = %while.body
  %self29 = load i64, ptr %self, align 8, !dbg !242
  %self30 = load i64, ptr %self, align 8, !dbg !242
  %call31 = call i64 @Parser.cur_pos(i64 %self30), !dbg !242
  %call32 = call i64 @Parser.error(i64 %self29, i64 %call31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !242
  br label %while.end, !dbg !244

else27:                                           ; preds = %while.body
  br label %merge28, !dbg !244

merge28:                                          ; preds = %else27, %post.break
  %ifval33 = phi i64 [ 0, %post.break ], [ 0, %else27 ], !dbg !244
  %cur = load i64, ptr %steps, align 8, !dbg !245
  %addaug = add i64 %cur, 1, !dbg !245
  store i64 %addaug, ptr %steps, align 8, !dbg !245
  %self34 = load i64, ptr %self, align 8, !dbg !245
  %call35 = call i64 @Parser.skip_newlines(i64 %self34), !dbg !245
  %self36 = load i64, ptr %self, align 8, !dbg !245
  %etag37 = call i64 @TokenKind.RBrace(), !dbg !245
  %call38 = call i64 @Parser.check(i64 %self36, i64 %etag37), !dbg !245
  %cond39 = trunc i64 %call38 to i1, !dbg !245
  br i1 %cond39, label %then40, label %else41, !dbg !245

post.break:                                       ; No predecessors!
  br label %merge28, !dbg !244

then40:                                           ; preds = %merge28
  br label %while.end, !dbg !246

else41:                                           ; preds = %merge28
  br label %merge42, !dbg !246

merge42:                                          ; preds = %else41, %post.break43
  %ifval44 = phi i64 [ 0, %post.break43 ], [ 0, %else41 ], !dbg !246
  %self45 = load i64, ptr %self, align 8, !dbg !246
  %call46 = call i64 @Parser.is_decl_start(i64 %self45), !dbg !246
  %cond47 = trunc i64 %call46 to i1, !dbg !246
  br i1 %cond47, label %then48, label %else49, !dbg !246

post.break43:                                     ; No predecessors!
  br label %merge42, !dbg !246

then48:                                           ; preds = %merge42
  %self51 = load i64, ptr %self, align 8, !dbg !246
  %self52 = load i64, ptr %self, align 8, !dbg !246
  %call53 = call i64 @Parser.cur_pos(i64 %self52), !dbg !246
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !246
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !246
  %concat54 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !246
  %concat.i6455 = ptrtoint ptr %concat54 to i64, !dbg !246
  %call56 = call i64 @Parser.error(i64 %self51, i64 %call53, i64 %concat.i6455), !dbg !246
  br label %while.end, !dbg !247

else49:                                           ; preds = %merge42
  br label %merge50, !dbg !247

merge50:                                          ; preds = %else49, %post.break57
  %ifval58 = phi i64 [ 0, %post.break57 ], [ 0, %else49 ], !dbg !247
  %self59 = load i64, ptr %self, align 8, !dbg !248
  %xm.ptr = inttoptr i64 %self59 to ptr, !dbg !248
  %fget = call i64 @Parser.__field_get_pos(ptr %xm.ptr), !dbg !248
  %before = alloca i64, align 8, !dbg !248
  store i64 %fget, ptr %before, align 8, !dbg !248
    #dbg_declare(ptr %before, !224, !DIExpression(), !249)
  %self60 = load i64, ptr %self, align 8, !dbg !248
  %etag61 = call i64 @TokenKind.Ident(), !dbg !248
  %call62 = call i64 @Parser.check(i64 %self60, i64 %etag61), !dbg !248
  %not.cmp63 = icmp eq i64 %call62, 0, !dbg !248
  %not64 = zext i1 %not.cmp63 to i64, !dbg !248
  %cond65 = trunc i64 %not64 to i1, !dbg !248
  br i1 %cond65, label %then66, label %else67, !dbg !248

post.break57:                                     ; No predecessors!
  br label %merge50, !dbg !247

then66:                                           ; preds = %merge50
  %self69 = load i64, ptr %self, align 8, !dbg !248
  %self70 = load i64, ptr %self, align 8, !dbg !248
  %call71 = call i64 @Parser.cur_pos(i64 %self70), !dbg !248
  %call72 = call i64 @Parser.error(i64 %self69, i64 %call71, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !248
  br label %while.cond73, !dbg !250

else67:                                           ; preds = %merge50
  br label %merge68, !dbg !251

merge68:                                          ; preds = %else67, %post.cont
  %ifval136 = phi i64 [ 0, %post.cont ], [ 0, %else67 ], !dbg !251
  %self137 = load i64, ptr %self, align 8, !dbg !252
  %call138 = call i64 @Parser.cur_pos(i64 %self137), !dbg !252
  %variant_pos = alloca i64, align 8, !dbg !252
  store i64 %call138, ptr %variant_pos, align 8, !dbg !252
    #dbg_declare(ptr %variant_pos, !225, !DIExpression(), !253)
  %self139 = load i64, ptr %self, align 8, !dbg !254
  %call140 = call i64 @Parser.advance_lexeme(i64 %self139), !dbg !254
  %variant_name = alloca i64, align 8, !dbg !254
  store i64 %call140, ptr %variant_name, align 8, !dbg !254
    #dbg_declare(ptr %variant_name, !226, !DIExpression(), !255)
  %types = alloca i64, align 8, !dbg !256
  %call141 = call i64 @List.new(), !dbg !256
  store i64 %call141, ptr %types, align 8, !dbg !256
    #dbg_declare(ptr %types, !227, !DIExpression(), !257)
  %self142 = load i64, ptr %self, align 8, !dbg !256
  %etag143 = call i64 @TokenKind.LParen(), !dbg !256
  %call144 = call i64 @Parser.check(i64 %self142, i64 %etag143), !dbg !256
  %cond145 = trunc i64 %call144 to i1, !dbg !256
  br i1 %cond145, label %then146, label %else147, !dbg !256

while.cond73:                                     ; preds = %while.body74, %then66
  %self76 = load i64, ptr %self, align 8, !dbg !250
  %call77 = call i64 @Parser.at_end(i64 %self76), !dbg !250
  %not.cmp78 = icmp eq i64 %call77, 0, !dbg !250
  %not79 = zext i1 %not.cmp78 to i64, !dbg !250
  %and.l = trunc i64 %not79 to i1, !dbg !250
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !250

while.body74:                                     ; preds = %and.merge97
  %self105 = load i64, ptr %self, align 8, !dbg !250
  %call106 = call i64 @Parser.advance(i64 %self105), !dbg !250
  br label %while.cond73, !dbg !250

while.end75:                                      ; preds = %and.merge97
  %self107 = load i64, ptr %self, align 8, !dbg !250
  %etag108 = call i64 @TokenKind.Newline(), !dbg !250
  %call109 = call i64 @Parser.check(i64 %self107, i64 %etag108), !dbg !250
  %cond110 = trunc i64 %call109 to i1, !dbg !250
  br i1 %cond110, label %then111, label %else112, !dbg !250

and.rhs:                                          ; preds = %while.cond73
  %self80 = load i64, ptr %self, align 8, !dbg !250
  %etag81 = call i64 @TokenKind.Newline(), !dbg !250
  %call82 = call i64 @Parser.check(i64 %self80, i64 %etag81), !dbg !250
  %not.cmp83 = icmp eq i64 %call82, 0, !dbg !250
  %not84 = zext i1 %not.cmp83 to i64, !dbg !250
  %and.r = trunc i64 %not84 to i1, !dbg !250
  br label %and.merge, !dbg !250

and.merge:                                        ; preds = %and.rhs, %while.cond73
  %and = phi i64 [ 0, %while.cond73 ], [ %not84, %and.rhs ], !dbg !250
  %and.l85 = trunc i64 %and to i1, !dbg !250
  br i1 %and.l85, label %and.rhs86, label %and.merge87, !dbg !250

and.rhs86:                                        ; preds = %and.merge
  %self88 = load i64, ptr %self, align 8, !dbg !250
  %etag89 = call i64 @TokenKind.RBrace(), !dbg !250
  %call90 = call i64 @Parser.check(i64 %self88, i64 %etag89), !dbg !250
  %not.cmp91 = icmp eq i64 %call90, 0, !dbg !250
  %not92 = zext i1 %not.cmp91 to i64, !dbg !250
  %and.r93 = trunc i64 %not92 to i1, !dbg !250
  br label %and.merge87, !dbg !250

and.merge87:                                      ; preds = %and.rhs86, %and.merge
  %and94 = phi i64 [ 0, %and.merge ], [ %not92, %and.rhs86 ], !dbg !250
  %and.l95 = trunc i64 %and94 to i1, !dbg !250
  br i1 %and.l95, label %and.rhs96, label %and.merge97, !dbg !250

and.rhs96:                                        ; preds = %and.merge87
  %self98 = load i64, ptr %self, align 8, !dbg !250
  %call99 = call i64 @Parser.is_decl_start(i64 %self98), !dbg !250
  %not.cmp100 = icmp eq i64 %call99, 0, !dbg !250
  %not101 = zext i1 %not.cmp100 to i64, !dbg !250
  %and.r102 = trunc i64 %not101 to i1, !dbg !250
  br label %and.merge97, !dbg !250

and.merge97:                                      ; preds = %and.rhs96, %and.merge87
  %and103 = phi i64 [ 0, %and.merge87 ], [ %not101, %and.rhs96 ], !dbg !250
  %cond104 = trunc i64 %and103 to i1, !dbg !250
  br i1 %cond104, label %while.body74, label %while.end75, !dbg !250

then111:                                          ; preds = %while.end75
  %self114 = load i64, ptr %self, align 8, !dbg !250
  %call115 = call i64 @Parser.advance(i64 %self114), !dbg !250
  br label %merge113, !dbg !250

else112:                                          ; preds = %while.end75
  br label %merge113, !dbg !250

merge113:                                         ; preds = %else112, %then111
  %ifval116 = phi i64 [ %call115, %then111 ], [ 0, %else112 ], !dbg !250
  %self117 = load i64, ptr %self, align 8, !dbg !250
  %xm.ptr118 = inttoptr i64 %self117 to ptr, !dbg !250
  %fget119 = call i64 @Parser.__field_get_pos(ptr %xm.ptr118), !dbg !250
  %eq = icmp eq i64 %fget119, %fget, !dbg !250
  %eq.i64 = zext i1 %eq to i64, !dbg !250
  %and.l120 = trunc i64 %eq.i64 to i1, !dbg !250
  br i1 %and.l120, label %and.rhs121, label %and.merge122, !dbg !250

and.rhs121:                                       ; preds = %merge113
  %self123 = load i64, ptr %self, align 8, !dbg !250
  %call124 = call i64 @Parser.at_end(i64 %self123), !dbg !250
  %not.cmp125 = icmp eq i64 %call124, 0, !dbg !250
  %not126 = zext i1 %not.cmp125 to i64, !dbg !250
  %and.r127 = trunc i64 %not126 to i1, !dbg !250
  br label %and.merge122, !dbg !250

and.merge122:                                     ; preds = %and.rhs121, %merge113
  %and128 = phi i64 [ 0, %merge113 ], [ %not126, %and.rhs121 ], !dbg !250
  %cond129 = trunc i64 %and128 to i1, !dbg !250
  br i1 %cond129, label %then130, label %else131, !dbg !250

then130:                                          ; preds = %and.merge122
  %self133 = load i64, ptr %self, align 8, !dbg !250
  %call134 = call i64 @Parser.advance(i64 %self133), !dbg !250
  br label %merge132, !dbg !250

else131:                                          ; preds = %and.merge122
  br label %merge132, !dbg !250

merge132:                                         ; preds = %else131, %then130
  %ifval135 = phi i64 [ %call134, %then130 ], [ 0, %else131 ], !dbg !250
  br label %while.cond, !dbg !251

post.cont:                                        ; No predecessors!
  br label %merge68, !dbg !251

then146:                                          ; preds = %merge68
  %self149 = load i64, ptr %self, align 8, !dbg !256
  %call150 = call i64 @Parser.advance(i64 %self149), !dbg !256
  %tuple_steps = alloca i64, align 8, !dbg !258
  store i64 0, ptr %tuple_steps, align 8, !dbg !258
    #dbg_declare(ptr %tuple_steps, !228, !DIExpression(), !259)
  br label %while.cond151, !dbg !260

else147:                                          ; preds = %merge68
  br label %merge148, !dbg !243

merge148:                                         ; preds = %else147, %while.end153
  %ifval232 = phi i64 [ %call231, %while.end153 ], [ 0, %else147 ], !dbg !243
  %variants233 = load i64, ptr %variants, align 8, !dbg !243
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !243
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !243
  store i64 %call140, ptr %field, align 8, !dbg !243
  %field234 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !243
  store i64 %call138, ptr %field234, align 8, !dbg !243
  %types235 = load i64, ptr %types, align 8, !dbg !243
  %field236 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !243
  store i64 %types235, ptr %field236, align 8, !dbg !243
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !243
  %call237 = call i64 @List.push(i64 %variants233, i64 %struct.i64), !dbg !243
  %self238 = load i64, ptr %self, align 8, !dbg !243
  %call239 = call i64 @Parser.expect_newline(i64 %self238), !dbg !243
  %self240 = load i64, ptr %self, align 8, !dbg !243
  %xm.ptr241 = inttoptr i64 %self240 to ptr, !dbg !243
  %fget242 = call i64 @Parser.__field_get_pos(ptr %xm.ptr241), !dbg !243
  %eq243 = icmp eq i64 %fget242, %fget, !dbg !243
  %eq.i64244 = zext i1 %eq243 to i64, !dbg !243
  %cond245 = trunc i64 %eq.i64244 to i1, !dbg !243
  br i1 %cond245, label %then246, label %else247, !dbg !243

while.cond151:                                    ; preds = %merge208, %then146
  %self154 = load i64, ptr %self, align 8, !dbg !260
  %etag155 = call i64 @TokenKind.RParen(), !dbg !260
  %call156 = call i64 @Parser.check(i64 %self154, i64 %etag155), !dbg !260
  %not.cmp157 = icmp eq i64 %call156, 0, !dbg !260
  %not158 = zext i1 %not.cmp157 to i64, !dbg !260
  %and.l159 = trunc i64 %not158 to i1, !dbg !260
  br i1 %and.l159, label %and.rhs160, label %and.merge161, !dbg !260

while.body152:                                    ; preds = %and.merge161
  %tuple_steps169 = load i64, ptr %tuple_steps, align 8, !dbg !260
  %ge170 = icmp sge i64 %tuple_steps169, 512, !dbg !260
  %ge.i64171 = zext i1 %ge170 to i64, !dbg !260
  %cond172 = trunc i64 %ge.i64171 to i1, !dbg !260
  br i1 %cond172, label %then173, label %else174, !dbg !260

while.end153:                                     ; preds = %then197, %then173, %and.merge161
  %self229 = load i64, ptr %self, align 8, !dbg !243
  %etag230 = call i64 @TokenKind.RParen(), !dbg !243
  %call231 = call i64 @Parser.expect(i64 %self229, i64 %etag230), !dbg !243
  br label %merge148, !dbg !243

and.rhs160:                                       ; preds = %while.cond151
  %self162 = load i64, ptr %self, align 8, !dbg !260
  %call163 = call i64 @Parser.at_end(i64 %self162), !dbg !260
  %not.cmp164 = icmp eq i64 %call163, 0, !dbg !260
  %not165 = zext i1 %not.cmp164 to i64, !dbg !260
  %and.r166 = trunc i64 %not165 to i1, !dbg !260
  br label %and.merge161, !dbg !260

and.merge161:                                     ; preds = %and.rhs160, %while.cond151
  %and167 = phi i64 [ 0, %while.cond151 ], [ %not165, %and.rhs160 ], !dbg !260
  %cond168 = trunc i64 %and167 to i1, !dbg !260
  br i1 %cond168, label %while.body152, label %while.end153, !dbg !260

then173:                                          ; preds = %while.body152
  %self176 = load i64, ptr %self, align 8, !dbg !260
  %self177 = load i64, ptr %self, align 8, !dbg !260
  %call178 = call i64 @Parser.cur_pos(i64 %self177), !dbg !260
  %call179 = call i64 @Parser.error(i64 %self176, i64 %call178, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !260
  br label %while.end153, !dbg !261

else174:                                          ; preds = %while.body152
  br label %merge175, !dbg !261

merge175:                                         ; preds = %else174, %post.break180
  %ifval181 = phi i64 [ 0, %post.break180 ], [ 0, %else174 ], !dbg !261
  %cur182 = load i64, ptr %tuple_steps, align 8, !dbg !262
  %addaug183 = add i64 %cur182, 1, !dbg !262
  store i64 %addaug183, ptr %tuple_steps, align 8, !dbg !262
  %types184 = load i64, ptr %types, align 8, !dbg !262
  %call185 = call i64 @List.len(i64 %types184), !dbg !262
  %gt = icmp sgt i64 %call185, 0, !dbg !262
  %gt.i64 = zext i1 %gt to i64, !dbg !262
  %cond186 = trunc i64 %gt.i64 to i1, !dbg !262
  br i1 %cond186, label %then187, label %else188, !dbg !262

post.break180:                                    ; No predecessors!
  br label %merge175, !dbg !261

then187:                                          ; preds = %merge175
  %self190 = load i64, ptr %self, align 8, !dbg !262
  %etag191 = call i64 @TokenKind.Comma(), !dbg !262
  %call192 = call i64 @Parser.expect(i64 %self190, i64 %etag191), !dbg !262
  %self193 = load i64, ptr %self, align 8, !dbg !262
  %etag194 = call i64 @TokenKind.RParen(), !dbg !262
  %call195 = call i64 @Parser.check(i64 %self193, i64 %etag194), !dbg !262
  %cond196 = trunc i64 %call195 to i1, !dbg !262
  br i1 %cond196, label %then197, label %else198, !dbg !262

else188:                                          ; preds = %merge175
  br label %merge189, !dbg !243

merge189:                                         ; preds = %else188, %merge199
  %ifval202 = phi i64 [ %ifval201, %merge199 ], [ 0, %else188 ], !dbg !243
  %self203 = load i64, ptr %self, align 8, !dbg !243
  %call204 = call i64 @Parser.is_type_start_token(i64 %self203), !dbg !243
  %cond205 = trunc i64 %call204 to i1, !dbg !243
  br i1 %cond205, label %then206, label %else207, !dbg !243

then197:                                          ; preds = %then187
  br label %while.end153, !dbg !243

else198:                                          ; preds = %then187
  br label %merge199, !dbg !243

merge199:                                         ; preds = %else198, %post.break200
  %ifval201 = phi i64 [ 0, %post.break200 ], [ 0, %else198 ], !dbg !243
  br label %merge189, !dbg !243

post.break200:                                    ; No predecessors!
  br label %merge199, !dbg !243

then206:                                          ; preds = %merge189
  %types209 = load i64, ptr %types, align 8, !dbg !243
  %self210 = load i64, ptr %self, align 8, !dbg !243
  %call211 = call i64 @Parser.parse_type(i64 %self210), !dbg !243
  %call212 = call i64 @List.push(i64 %types209, i64 %call211), !dbg !243
  br label %merge208, !dbg !243

else207:                                          ; preds = %merge189
  %self213 = load i64, ptr %self, align 8, !dbg !243
  %self214 = load i64, ptr %self, align 8, !dbg !243
  %call215 = call i64 @Parser.cur_pos(i64 %self214), !dbg !243
  %call216 = call i64 @Parser.error(i64 %self213, i64 %call215, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !243
  %self217 = load i64, ptr %self, align 8, !dbg !243
  %call218 = call i64 @Parser.at_end(i64 %self217), !dbg !243
  %not.cmp219 = icmp eq i64 %call218, 0, !dbg !243
  %not220 = zext i1 %not.cmp219 to i64, !dbg !243
  %cond221 = trunc i64 %not220 to i1, !dbg !243
  br i1 %cond221, label %then222, label %else223, !dbg !243

merge208:                                         ; preds = %merge224, %then206
  %ifval228 = phi i64 [ %call212, %then206 ], [ %ifval227, %merge224 ], !dbg !243
  br label %while.cond151, !dbg !243

then222:                                          ; preds = %else207
  %self225 = load i64, ptr %self, align 8, !dbg !243
  %call226 = call i64 @Parser.advance(i64 %self225), !dbg !243
  br label %merge224, !dbg !243

else223:                                          ; preds = %else207
  br label %merge224, !dbg !243

merge224:                                         ; preds = %else223, %then222
  %ifval227 = phi i64 [ %call226, %then222 ], [ 0, %else223 ], !dbg !243
  br label %merge208, !dbg !243

then246:                                          ; preds = %merge148
  %self249 = load i64, ptr %self, align 8, !dbg !243
  %self250 = load i64, ptr %self, align 8, !dbg !243
  %call251 = call i64 @Parser.cur_pos(i64 %self250), !dbg !243
  %call252 = call i64 @Parser.error(i64 %self249, i64 %call251, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !243
  %self253 = load i64, ptr %self, align 8, !dbg !243
  %call254 = call i64 @Parser.at_end(i64 %self253), !dbg !243
  %not.cmp255 = icmp eq i64 %call254, 0, !dbg !243
  %not256 = zext i1 %not.cmp255 to i64, !dbg !243
  %cond257 = trunc i64 %not256 to i1, !dbg !243
  br i1 %cond257, label %then258, label %else259, !dbg !243

else247:                                          ; preds = %merge148
  br label %merge248, !dbg !243

merge248:                                         ; preds = %else247, %merge260
  %ifval264 = phi i64 [ %ifval263, %merge260 ], [ 0, %else247 ], !dbg !243
  br label %while.cond, !dbg !243

then258:                                          ; preds = %then246
  %self261 = load i64, ptr %self, align 8, !dbg !243
  %call262 = call i64 @Parser.advance(i64 %self261), !dbg !243
  br label %merge260, !dbg !243

else259:                                          ; preds = %then246
  br label %merge260, !dbg !243

merge260:                                         ; preds = %else259, %then258
  %ifval263 = phi i64 [ %call262, %then258 ], [ 0, %else259 ], !dbg !243
  br label %merge248, !dbg !243

then269:                                          ; preds = %while.end
  %self272 = load i64, ptr %self, align 8, !dbg !243
  %call273 = call i64 @Parser.advance(i64 %self272), !dbg !243
  br label %merge271, !dbg !243

else270:                                          ; preds = %while.end
  %self274 = load i64, ptr %self, align 8, !dbg !243
  %call275 = call i64 @Parser.at_end(i64 %self274), !dbg !243
  %cond276 = trunc i64 %call275 to i1, !dbg !243
  br i1 %cond276, label %then277, label %else278, !dbg !243

merge271:                                         ; preds = %merge279, %then269
  %ifval287 = phi i64 [ %call273, %then269 ], [ %ifval286, %merge279 ], !dbg !243
  %struct288 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !263
  %is_pub289 = load i64, ptr %is_pub, align 8, !dbg !263
  %field290 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct288, i32 0, i32 0, !dbg !263
  store i64 %is_pub289, ptr %field290, align 8, !dbg !263
  %field291 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct288, i32 0, i32 1, !dbg !263
  store i64 %call, ptr %field291, align 8, !dbg !263
  %name292 = load ptr, ptr %name, align 8, !dbg !263
  %v.i64 = ptrtoint ptr %name292 to i64, !dbg !263
  %field293 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct288, i32 0, i32 2, !dbg !263
  store i64 %v.i64, ptr %field293, align 8, !dbg !263
  %field294 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct288, i32 0, i32 3, !dbg !263
  store i64 %call12, ptr %field294, align 8, !dbg !263
  %variants295 = load i64, ptr %variants, align 8, !dbg !263
  %field296 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct288, i32 0, i32 4, !dbg !263
  store i64 %variants295, ptr %field296, align 8, !dbg !263
  %struct.i64297 = ptrtoint ptr %struct288 to i64, !dbg !263
  ret i64 %struct.i64297, !dbg !263

then277:                                          ; preds = %else270
  %self280 = load i64, ptr %self, align 8, !dbg !243
  %concat281 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !243
  %concat.i64282 = ptrtoint ptr %concat281 to i64, !dbg !243
  %concat283 = call ptr @__vela_string_concat(i64 %concat.i64282, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !243
  %concat.i64284 = ptrtoint ptr %concat283 to i64, !dbg !243
  %call285 = call i64 @Parser.error(i64 %self280, i64 %call, i64 %concat.i64284), !dbg !243
  br label %merge279, !dbg !243

else278:                                          ; preds = %else270
  br label %merge279, !dbg !243

merge279:                                         ; preds = %else278, %then277
  %ifval286 = phi i64 [ %call285, %then277 ], [ 0, %else278 ], !dbg !243
  br label %merge271, !dbg !243
}

declare i64 @TokenKind.KwBitfield()

declare i64 @Decl.Bitfield(i64)

define i64 @Parser.parse_bitfield_decl(ptr %0, i1 %1) !dbg !264 {
entry:
  %self = alloca ptr, align 8, !dbg !263
  store ptr %0, ptr %self, align 8, !dbg !263
  %is_pub = alloca i64, align 8, !dbg !263
  %p.nat = zext i1 %1 to i64, !dbg !263
  store i64 %p.nat, ptr %is_pub, align 8, !dbg !263
  %self1 = load i64, ptr %self, align 8, !dbg !278
  %etag = call i64 @TokenKind.KwBitfield(), !dbg !278
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !278
  %bf_pos = alloca i64, align 8, !dbg !278
  store i64 %call, ptr %bf_pos, align 8, !dbg !278
    #dbg_declare(ptr %bf_pos, !266, !DIExpression(), !279)
  %name = alloca ptr, align 8, !dbg !280
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !280
    #dbg_declare(ptr %name, !267, !DIExpression(), !281)
  %self2 = load i64, ptr %self, align 8, !dbg !280
  %etag3 = call i64 @TokenKind.Ident(), !dbg !280
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !280
  %cond = trunc i64 %call4 to i1, !dbg !280
  br i1 %cond, label %then, label %else, !dbg !280

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !282
  %call6 = call i64 @Parser.advance_lexeme(i64 %self5), !dbg !282
  store i64 %call6, ptr %name, align 8, !dbg !282
  br label %merge, !dbg !282

else:                                             ; preds = %entry
  %self7 = load i64, ptr %self, align 8, !dbg !282
  %self8 = load i64, ptr %self, align 8, !dbg !282
  %call9 = call i64 @Parser.cur_pos(i64 %self8), !dbg !282
  %call10 = call i64 @Parser.error(i64 %self7, i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !282
  br label %merge, !dbg !282

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ %call10, %else ], !dbg !282
  %backing = alloca ptr, align 8, !dbg !283
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64), ptr %backing, align 8, !dbg !283
    #dbg_declare(ptr %backing, !268, !DIExpression(), !284)
  %self11 = load i64, ptr %self, align 8, !dbg !283
  %etag12 = call i64 @TokenKind.Colon(), !dbg !283
  %call13 = call i64 @Parser.check(i64 %self11, i64 %etag12), !dbg !283
  %cond14 = trunc i64 %call13 to i1, !dbg !283
  br i1 %cond14, label %then15, label %else16, !dbg !283

then15:                                           ; preds = %merge
  %self18 = load i64, ptr %self, align 8, !dbg !283
  %call19 = call i64 @Parser.advance(i64 %self18), !dbg !283
  %self20 = load i64, ptr %self, align 8, !dbg !283
  %etag21 = call i64 @TokenKind.Ident(), !dbg !283
  %call22 = call i64 @Parser.check(i64 %self20, i64 %etag21), !dbg !283
  %cond23 = trunc i64 %call22 to i1, !dbg !283
  br i1 %cond23, label %then24, label %else25, !dbg !283

else16:                                           ; preds = %merge
  %self34 = load i64, ptr %self, align 8, !dbg !285
  %self35 = load i64, ptr %self, align 8, !dbg !285
  %call36 = call i64 @Parser.cur_pos(i64 %self35), !dbg !285
  %call37 = call i64 @Parser.error(i64 %self34, i64 %call36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !285
  br label %merge17, !dbg !285

merge17:                                          ; preds = %else16, %merge26
  %ifval38 = phi i64 [ %ifval33, %merge26 ], [ %call37, %else16 ], !dbg !285
  %self39 = load i64, ptr %self, align 8, !dbg !285
  %call40 = call i64 @Parser.skip_newlines(i64 %self39), !dbg !285
  %self41 = load i64, ptr %self, align 8, !dbg !285
  %etag42 = call i64 @TokenKind.LBrace(), !dbg !285
  %call43 = call i64 @Parser.expect(i64 %self41, i64 %etag42), !dbg !285
  %self44 = load i64, ptr %self, align 8, !dbg !285
  %call45 = call i64 @Parser.skip_newlines(i64 %self44), !dbg !285
  %fields = alloca i64, align 8, !dbg !286
  %call46 = call i64 @List.new(), !dbg !286
  store i64 %call46, ptr %fields, align 8, !dbg !286
    #dbg_declare(ptr %fields, !269, !DIExpression(), !287)
  %rb = alloca i64, align 8, !dbg !288
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !288
    #dbg_declare(ptr %rb, !270, !DIExpression(), !289)
  %steps = alloca i64, align 8, !dbg !290
  store i64 0, ptr %steps, align 8, !dbg !290
    #dbg_declare(ptr %steps, !271, !DIExpression(), !291)
  br label %while.cond, !dbg !292

then24:                                           ; preds = %then15
  %self27 = load i64, ptr %self, align 8, !dbg !285
  %call28 = call i64 @Parser.advance_lexeme(i64 %self27), !dbg !285
  store i64 %call28, ptr %backing, align 8, !dbg !285
  br label %merge26, !dbg !285

else25:                                           ; preds = %then15
  %self29 = load i64, ptr %self, align 8, !dbg !285
  %self30 = load i64, ptr %self, align 8, !dbg !285
  %call31 = call i64 @Parser.cur_pos(i64 %self30), !dbg !285
  %call32 = call i64 @Parser.error(i64 %self29, i64 %call31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !285
  br label %merge26, !dbg !285

merge26:                                          ; preds = %else25, %then24
  %ifval33 = phi i64 [ %call28, %then24 ], [ %call32, %else25 ], !dbg !285
  br label %merge17, !dbg !285

while.cond:                                       ; preds = %merge148, %merge131, %merge17
  %self47 = load i64, ptr %self, align 8, !dbg !292
  %call48 = call i64 @Parser.at_end(i64 %self47), !dbg !292
  %not.cmp = icmp eq i64 %call48, 0, !dbg !292
  %not = zext i1 %not.cmp to i64, !dbg !292
  %cond49 = trunc i64 %not to i1, !dbg !292
  br i1 %cond49, label %while.body, label %while.end, !dbg !292

while.body:                                       ; preds = %while.cond
  %steps50 = load i64, ptr %steps, align 8, !dbg !292
  %ge = icmp sge i64 %steps50, 10000, !dbg !292
  %ge.i64 = zext i1 %ge to i64, !dbg !292
  %cond51 = trunc i64 %ge.i64 to i1, !dbg !292
  br i1 %cond51, label %then52, label %else53, !dbg !292

while.end:                                        ; preds = %then74, %then66, %then52, %while.cond
  %self198 = load i64, ptr %self, align 8, !dbg !293
  %etag199 = call i64 @TokenKind.RBrace(), !dbg !293
  %call200 = call i64 @Parser.check(i64 %self198, i64 %etag199), !dbg !293
  %cond201 = trunc i64 %call200 to i1, !dbg !293
  br i1 %cond201, label %then202, label %else203, !dbg !293

then52:                                           ; preds = %while.body
  %self55 = load i64, ptr %self, align 8, !dbg !292
  %self56 = load i64, ptr %self, align 8, !dbg !292
  %call57 = call i64 @Parser.cur_pos(i64 %self56), !dbg !292
  %call58 = call i64 @Parser.error(i64 %self55, i64 %call57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !292
  br label %while.end, !dbg !294

else53:                                           ; preds = %while.body
  br label %merge54, !dbg !294

merge54:                                          ; preds = %else53, %post.break
  %ifval59 = phi i64 [ 0, %post.break ], [ 0, %else53 ], !dbg !294
  %cur = load i64, ptr %steps, align 8, !dbg !295
  %addaug = add i64 %cur, 1, !dbg !295
  store i64 %addaug, ptr %steps, align 8, !dbg !295
  %self60 = load i64, ptr %self, align 8, !dbg !295
  %call61 = call i64 @Parser.skip_newlines(i64 %self60), !dbg !295
  %self62 = load i64, ptr %self, align 8, !dbg !295
  %etag63 = call i64 @TokenKind.RBrace(), !dbg !295
  %call64 = call i64 @Parser.check(i64 %self62, i64 %etag63), !dbg !295
  %cond65 = trunc i64 %call64 to i1, !dbg !295
  br i1 %cond65, label %then66, label %else67, !dbg !295

post.break:                                       ; No predecessors!
  br label %merge54, !dbg !294

then66:                                           ; preds = %merge54
  br label %while.end, !dbg !296

else67:                                           ; preds = %merge54
  br label %merge68, !dbg !296

merge68:                                          ; preds = %else67, %post.break69
  %ifval70 = phi i64 [ 0, %post.break69 ], [ 0, %else67 ], !dbg !296
  %self71 = load i64, ptr %self, align 8, !dbg !296
  %call72 = call i64 @Parser.is_decl_start(i64 %self71), !dbg !296
  %cond73 = trunc i64 %call72 to i1, !dbg !296
  br i1 %cond73, label %then74, label %else75, !dbg !296

post.break69:                                     ; No predecessors!
  br label %merge68, !dbg !296

then74:                                           ; preds = %merge68
  %self77 = load i64, ptr %self, align 8, !dbg !296
  %self78 = load i64, ptr %self, align 8, !dbg !296
  %call79 = call i64 @Parser.cur_pos(i64 %self78), !dbg !296
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !296
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !296
  %concat80 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !296
  %concat.i6481 = ptrtoint ptr %concat80 to i64, !dbg !296
  %call82 = call i64 @Parser.error(i64 %self77, i64 %call79, i64 %concat.i6481), !dbg !296
  br label %while.end, !dbg !297

else75:                                           ; preds = %merge68
  br label %merge76, !dbg !297

merge76:                                          ; preds = %else75, %post.break83
  %ifval84 = phi i64 [ 0, %post.break83 ], [ 0, %else75 ], !dbg !297
  %self85 = load i64, ptr %self, align 8, !dbg !298
  %call86 = call i64 @Parser.cur_pos(i64 %self85), !dbg !298
  %field_pos = alloca i64, align 8, !dbg !298
  store i64 %call86, ptr %field_pos, align 8, !dbg !298
    #dbg_declare(ptr %field_pos, !272, !DIExpression(), !299)
  %field_name = alloca ptr, align 8, !dbg !300
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64), ptr %field_name, align 8, !dbg !300
    #dbg_declare(ptr %field_name, !273, !DIExpression(), !301)
  %self87 = load i64, ptr %self, align 8, !dbg !300
  %etag88 = call i64 @TokenKind.Ident(), !dbg !300
  %call89 = call i64 @Parser.check(i64 %self87, i64 %etag88), !dbg !300
  %cond90 = trunc i64 %call89 to i1, !dbg !300
  br i1 %cond90, label %then91, label %else92, !dbg !300

post.break83:                                     ; No predecessors!
  br label %merge76, !dbg !297

then91:                                           ; preds = %merge76
  %self94 = load i64, ptr %self, align 8, !dbg !302
  %call95 = call i64 @Parser.advance_lexeme(i64 %self94), !dbg !302
  store i64 %call95, ptr %field_name, align 8, !dbg !302
  br label %merge93, !dbg !302

else92:                                           ; preds = %merge76
  %self96 = load i64, ptr %self, align 8, !dbg !302
  %self97 = load i64, ptr %self, align 8, !dbg !302
  %call98 = call i64 @Parser.cur_pos(i64 %self97), !dbg !302
  %call99 = call i64 @Parser.error(i64 %self96, i64 %call98, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !302
  br label %while.cond100, !dbg !303

merge93:                                          ; preds = %post.cont, %then91
  %ifval135 = phi i64 [ %call95, %then91 ], [ 0, %post.cont ], !dbg !304
  %self136 = load i64, ptr %self, align 8, !dbg !304
  %etag137 = call i64 @TokenKind.Colon(), !dbg !304
  %call138 = call i64 @Parser.expect(i64 %self136, i64 %etag137), !dbg !304
  %self139 = load i64, ptr %self, align 8, !dbg !304
  %etag140 = call i64 @TokenKind.LBracket(), !dbg !304
  %call141 = call i64 @Parser.expect(i64 %self139, i64 %etag140), !dbg !304
  %hi = alloca i64, align 8, !dbg !305
  store i64 0, ptr %hi, align 8, !dbg !305
    #dbg_declare(ptr %hi, !274, !DIExpression(), !306)
  %lo = alloca i64, align 8, !dbg !307
  store i64 0, ptr %lo, align 8, !dbg !307
    #dbg_declare(ptr %lo, !275, !DIExpression(), !308)
  %self142 = load i64, ptr %self, align 8, !dbg !307
  %etag143 = call i64 @TokenKind.IntLit(), !dbg !307
  %call144 = call i64 @Parser.check(i64 %self142, i64 %etag143), !dbg !307
  %cond145 = trunc i64 %call144 to i1, !dbg !307
  br i1 %cond145, label %then146, label %else147, !dbg !307

while.cond100:                                    ; preds = %while.body101, %else92
  %self103 = load i64, ptr %self, align 8, !dbg !303
  %call104 = call i64 @Parser.at_end(i64 %self103), !dbg !303
  %not.cmp105 = icmp eq i64 %call104, 0, !dbg !303
  %not106 = zext i1 %not.cmp105 to i64, !dbg !303
  %and.l = trunc i64 %not106 to i1, !dbg !303
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !303

while.body101:                                    ; preds = %and.merge114
  %self123 = load i64, ptr %self, align 8, !dbg !303
  %call124 = call i64 @Parser.advance(i64 %self123), !dbg !303
  br label %while.cond100, !dbg !303

while.end102:                                     ; preds = %and.merge114
  %self125 = load i64, ptr %self, align 8, !dbg !303
  %etag126 = call i64 @TokenKind.Newline(), !dbg !303
  %call127 = call i64 @Parser.check(i64 %self125, i64 %etag126), !dbg !303
  %cond128 = trunc i64 %call127 to i1, !dbg !303
  br i1 %cond128, label %then129, label %else130, !dbg !303

and.rhs:                                          ; preds = %while.cond100
  %self107 = load i64, ptr %self, align 8, !dbg !303
  %etag108 = call i64 @TokenKind.Newline(), !dbg !303
  %call109 = call i64 @Parser.check(i64 %self107, i64 %etag108), !dbg !303
  %not.cmp110 = icmp eq i64 %call109, 0, !dbg !303
  %not111 = zext i1 %not.cmp110 to i64, !dbg !303
  %and.r = trunc i64 %not111 to i1, !dbg !303
  br label %and.merge, !dbg !303

and.merge:                                        ; preds = %and.rhs, %while.cond100
  %and = phi i64 [ 0, %while.cond100 ], [ %not111, %and.rhs ], !dbg !303
  %and.l112 = trunc i64 %and to i1, !dbg !303
  br i1 %and.l112, label %and.rhs113, label %and.merge114, !dbg !303

and.rhs113:                                       ; preds = %and.merge
  %self115 = load i64, ptr %self, align 8, !dbg !303
  %etag116 = call i64 @TokenKind.RBrace(), !dbg !303
  %call117 = call i64 @Parser.check(i64 %self115, i64 %etag116), !dbg !303
  %not.cmp118 = icmp eq i64 %call117, 0, !dbg !303
  %not119 = zext i1 %not.cmp118 to i64, !dbg !303
  %and.r120 = trunc i64 %not119 to i1, !dbg !303
  br label %and.merge114, !dbg !303

and.merge114:                                     ; preds = %and.rhs113, %and.merge
  %and121 = phi i64 [ 0, %and.merge ], [ %not119, %and.rhs113 ], !dbg !303
  %cond122 = trunc i64 %and121 to i1, !dbg !303
  br i1 %cond122, label %while.body101, label %while.end102, !dbg !303

then129:                                          ; preds = %while.end102
  %self132 = load i64, ptr %self, align 8, !dbg !303
  %call133 = call i64 @Parser.advance(i64 %self132), !dbg !303
  br label %merge131, !dbg !303

else130:                                          ; preds = %while.end102
  br label %merge131, !dbg !303

merge131:                                         ; preds = %else130, %then129
  %ifval134 = phi i64 [ %call133, %then129 ], [ 0, %else130 ], !dbg !303
  br label %while.cond, !dbg !304

post.cont:                                        ; No predecessors!
  br label %merge93, !dbg !304

then146:                                          ; preds = %merge93
  %self149 = load i64, ptr %self, align 8, !dbg !309
  %call150 = call i64 @Parser.advance_lexeme(i64 %self149), !dbg !309
  %hi_lit = alloca i64, align 8, !dbg !309
  store i64 %call150, ptr %hi_lit, align 8, !dbg !309
    #dbg_declare(ptr %hi_lit, !276, !DIExpression(), !310)
  %self151 = load i64, ptr %self, align 8, !dbg !311
  %call152 = call i64 @Parser.parse_int_literal(i64 %self151, i64 %call150), !dbg !311
  store i64 %call152, ptr %hi, align 8, !dbg !311
  %self153 = load i64, ptr %self, align 8, !dbg !311
  %etag154 = call i64 @TokenKind.Colon(), !dbg !311
  %call155 = call i64 @Parser.check(i64 %self153, i64 %etag154), !dbg !311
  %cond156 = trunc i64 %call155 to i1, !dbg !311
  br i1 %cond156, label %then157, label %else158, !dbg !311

else147:                                          ; preds = %merge93
  %self180 = load i64, ptr %self, align 8, !dbg !293
  %self181 = load i64, ptr %self, align 8, !dbg !293
  %call182 = call i64 @Parser.cur_pos(i64 %self181), !dbg !293
  %call183 = call i64 @Parser.error(i64 %self180, i64 %call182, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !293
  br label %merge148, !dbg !293

merge148:                                         ; preds = %else147, %merge159
  %ifval184 = phi i64 [ %ifval179, %merge159 ], [ %call183, %else147 ], !dbg !293
  %self185 = load i64, ptr %self, align 8, !dbg !293
  %etag186 = call i64 @TokenKind.RBracket(), !dbg !293
  %call187 = call i64 @Parser.expect(i64 %self185, i64 %etag186), !dbg !293
  %fields188 = load i64, ptr %fields, align 8, !dbg !293
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !293
  %field_name189 = load ptr, ptr %field_name, align 8, !dbg !293
  %v.i64 = ptrtoint ptr %field_name189 to i64, !dbg !293
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !293
  store i64 %v.i64, ptr %field, align 8, !dbg !293
  %field190 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !293
  store i64 %call86, ptr %field190, align 8, !dbg !293
  %hi191 = load i64, ptr %hi, align 8, !dbg !293
  %field192 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !293
  store i64 %hi191, ptr %field192, align 8, !dbg !293
  %lo193 = load i64, ptr %lo, align 8, !dbg !293
  %field194 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !293
  store i64 %lo193, ptr %field194, align 8, !dbg !293
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !293
  %call195 = call i64 @List.push(i64 %fields188, i64 %struct.i64), !dbg !293
  %self196 = load i64, ptr %self, align 8, !dbg !293
  %call197 = call i64 @Parser.expect_newline(i64 %self196), !dbg !293
  br label %while.cond, !dbg !293

then157:                                          ; preds = %then146
  %self160 = load i64, ptr %self, align 8, !dbg !311
  %call161 = call i64 @Parser.advance(i64 %self160), !dbg !311
  %self162 = load i64, ptr %self, align 8, !dbg !311
  %etag163 = call i64 @TokenKind.IntLit(), !dbg !311
  %call164 = call i64 @Parser.check(i64 %self162, i64 %etag163), !dbg !311
  %cond165 = trunc i64 %call164 to i1, !dbg !311
  br i1 %cond165, label %then166, label %else167, !dbg !311

else158:                                          ; preds = %then146
  %hi178 = load i64, ptr %hi, align 8, !dbg !293
  store i64 %hi178, ptr %lo, align 8, !dbg !293
  br label %merge159, !dbg !293

merge159:                                         ; preds = %else158, %merge168
  %ifval179 = phi i64 [ %ifval177, %merge168 ], [ %hi178, %else158 ], !dbg !293
  br label %merge148, !dbg !293

then166:                                          ; preds = %then157
  %self169 = load i64, ptr %self, align 8, !dbg !312
  %call170 = call i64 @Parser.advance_lexeme(i64 %self169), !dbg !312
  %lo_lit = alloca i64, align 8, !dbg !312
  store i64 %call170, ptr %lo_lit, align 8, !dbg !312
    #dbg_declare(ptr %lo_lit, !277, !DIExpression(), !313)
  %self171 = load i64, ptr %self, align 8, !dbg !314
  %call172 = call i64 @Parser.parse_int_literal(i64 %self171, i64 %call170), !dbg !314
  store i64 %call172, ptr %lo, align 8, !dbg !314
  br label %merge168, !dbg !314

else167:                                          ; preds = %then157
  %self173 = load i64, ptr %self, align 8, !dbg !314
  %self174 = load i64, ptr %self, align 8, !dbg !314
  %call175 = call i64 @Parser.cur_pos(i64 %self174), !dbg !314
  %call176 = call i64 @Parser.error(i64 %self173, i64 %call175, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !314
  br label %merge168, !dbg !314

merge168:                                         ; preds = %else167, %then166
  %ifval177 = phi i64 [ %call172, %then166 ], [ %call176, %else167 ], !dbg !314
  br label %merge159, !dbg !314

then202:                                          ; preds = %while.end
  %self205 = load i64, ptr %self, align 8, !dbg !293
  %call206 = call i64 @Parser.advance(i64 %self205), !dbg !293
  br label %merge204, !dbg !293

else203:                                          ; preds = %while.end
  %self207 = load i64, ptr %self, align 8, !dbg !293
  %call208 = call i64 @Parser.at_end(i64 %self207), !dbg !293
  %cond209 = trunc i64 %call208 to i1, !dbg !293
  br i1 %cond209, label %then210, label %else211, !dbg !293

merge204:                                         ; preds = %merge212, %then202
  %ifval220 = phi i64 [ %call206, %then202 ], [ %ifval219, %merge212 ], !dbg !293
  %struct221 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !315
  %is_pub222 = load i64, ptr %is_pub, align 8, !dbg !315
  %field223 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct221, i32 0, i32 0, !dbg !315
  store i64 %is_pub222, ptr %field223, align 8, !dbg !315
  %field224 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct221, i32 0, i32 1, !dbg !315
  store i64 %call, ptr %field224, align 8, !dbg !315
  %name225 = load ptr, ptr %name, align 8, !dbg !315
  %v.i64226 = ptrtoint ptr %name225 to i64, !dbg !315
  %field227 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct221, i32 0, i32 2, !dbg !315
  store i64 %v.i64226, ptr %field227, align 8, !dbg !315
  %backing228 = load ptr, ptr %backing, align 8, !dbg !315
  %v.i64229 = ptrtoint ptr %backing228 to i64, !dbg !315
  %field230 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct221, i32 0, i32 3, !dbg !315
  store i64 %v.i64229, ptr %field230, align 8, !dbg !315
  %fields231 = load i64, ptr %fields, align 8, !dbg !315
  %field232 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct221, i32 0, i32 4, !dbg !315
  store i64 %fields231, ptr %field232, align 8, !dbg !315
  %struct.i64233 = ptrtoint ptr %struct221 to i64, !dbg !315
  ret i64 %struct.i64233, !dbg !315

then210:                                          ; preds = %else203
  %self213 = load i64, ptr %self, align 8, !dbg !293
  %concat214 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !293
  %concat.i64215 = ptrtoint ptr %concat214 to i64, !dbg !293
  %concat216 = call ptr @__vela_string_concat(i64 %concat.i64215, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !293
  %concat.i64217 = ptrtoint ptr %concat216 to i64, !dbg !293
  %call218 = call i64 @Parser.error(i64 %self213, i64 %call, i64 %concat.i64217), !dbg !293
  br label %merge212, !dbg !293

else211:                                          ; preds = %else203
  br label %merge212, !dbg !293

merge212:                                         ; preds = %else211, %then210
  %ifval219 = phi i64 [ %call218, %then210 ], [ 0, %else211 ], !dbg !293
  br label %merge204, !dbg !293
}

declare i64 @TokenKind.KwRegister()

declare i64 @Decl.Register(i64)

declare i64 @Parser.parse_register_decl(i64, i64)

declare i64 @TokenKind.KwPeriph()

declare i64 @Decl.Periph(i64)

declare i64 @Parser.parse_periph_decl(i64, i64)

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

declare i64 @Parser.expect_pos(i64, i64)

declare i64 @TokenKind.Ident()

declare i64 @TokenKind.LParen()

declare i64 @TokenKind.StringLit()

declare i64 @TokenKind.RParen()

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

define ptr @Parser.consume_annotations(ptr %0) !dbg !153 {
entry:
  %self = alloca ptr, align 8, !dbg !150
  store ptr %0, ptr %self, align 8, !dbg !150
  %self1 = load i64, ptr %self, align 8, !dbg !316
  %xm.ptr = inttoptr i64 %self1 to ptr, !dbg !316
  %fget = call i64 @Parser.__field_get_pending_annotations(ptr %xm.ptr), !dbg !316
  %anns = alloca i64, align 8, !dbg !316
  store i64 %fget, ptr %anns, align 8, !dbg !316
    #dbg_declare(ptr %anns, !155, !DIExpression(), !317)
  %call = call i64 @List.new(), !dbg !318
  %self2 = load i64, ptr %self, align 8, !dbg !318
  %fset = call i64 @Parser.__field_set_pending_annotations(i64 %self2, i64 %call), !dbg !318
  %ret.ptr = inttoptr i64 %fget to ptr, !dbg !152
  ret ptr %ret.ptr, !dbg !152
}

declare i64 @List.len(i64)

declare i64 @TokenKind.RBrace()

declare i64 @Parser.__field_get_pos(i64)

declare i64 @TypeExpr.Named(i64)

declare i64 @TokenKind.Colon()

declare i64 @Parser.parse_expr(i64)

declare i64 @Parser.expect_newline(i64)

declare i64 @TokenKind.IntLit()

declare i64 @Parser.parse_int_literal(i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/parser/decl.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Parser.parse_string_content", linkageName: "Parser.parse_string_content", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 21, column: 9, scope: !2)
!6 = distinct !DISubprogram(name: "Parser.empty_block", linkageName: "Parser.empty_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 25, column: 9, scope: !6)
!8 = distinct !DISubprogram(name: "Parser.empty_use_decl", linkageName: "Parser.empty_use_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!9 = !DILocation(line: 29, column: 9, scope: !8)
!10 = distinct !DISubprogram(name: "Parser.skip_type_args", linkageName: "Parser.skip_type_args", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !11)
!11 = !{!12}
!12 = !DILocalVariable(name: "steps", scope: !10, file: !1, line: 37, type: !13)
!13 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!14 = !DILocation(line: 34, column: 13, scope: !10)
!15 = !DILocation(line: 37, column: 9, scope: !10)
!16 = !DILocation(line: 37, scope: !10)
!17 = !DILocation(line: 38, column: 9, scope: !10)
!18 = !DILocation(line: 57, column: 19, scope: !10)
!19 = !DILocation(line: 41, column: 17, scope: !10)
!20 = !DILocation(line: 46, column: 21, scope: !10)
!21 = distinct !DISubprogram(name: "Parser.parse_decl", linkageName: "Parser.parse_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !22)
!22 = !{!23, !24, !25, !26, !27}
!23 = !DILocalVariable(name: "start", scope: !21, file: !1, line: 63, type: !13)
!24 = !DILocalVariable(name: "has_annotations", scope: !21, file: !1, line: 68, type: !13)
!25 = !DILocalVariable(name: "ann", scope: !21, file: !1, line: 71, type: !13)
!26 = !DILocalVariable(name: "is_pub", scope: !21, file: !1, line: 79, type: !13)
!27 = !DILocalVariable(name: "effect", scope: !21, file: !1, line: 86, type: !13)
!28 = !DILocation(line: 63, column: 9, scope: !21)
!29 = !DILocation(line: 63, scope: !21)
!30 = !DILocation(line: 68, column: 9, scope: !21)
!31 = !DILocation(line: 68, scope: !21)
!32 = !DILocation(line: 69, column: 9, scope: !21)
!33 = !DILocation(line: 70, column: 29, scope: !21)
!34 = !DILocation(line: 71, column: 13, scope: !21)
!35 = !DILocation(line: 71, scope: !21)
!36 = !DILocation(line: 79, column: 9, scope: !21)
!37 = !DILocation(line: 79, scope: !21)
!38 = !DILocation(line: 73, column: 17, scope: !21)
!39 = !DILocation(line: 81, column: 20, scope: !21)
!40 = !DILocation(line: 86, column: 9, scope: !21)
!41 = !DILocation(line: 86, scope: !21)
!42 = !DILocation(line: 88, column: 20, scope: !21)
!43 = !DILocation(line: 92, column: 13, scope: !21)
!44 = !DILocation(line: 131, column: 34, scope: !21)
!45 = !DILocation(line: 95, column: 13, scope: !21)
!46 = !DILocation(line: 128, column: 13, scope: !21)
!47 = !DILocation(line: 98, column: 13, scope: !21)
!48 = !DILocation(line: 101, column: 13, scope: !21)
!49 = !DILocation(line: 104, column: 13, scope: !21)
!50 = !DILocation(line: 107, column: 13, scope: !21)
!51 = !DILocation(line: 110, column: 13, scope: !21)
!52 = !DILocation(line: 113, column: 13, scope: !21)
!53 = !DILocation(line: 116, column: 13, scope: !21)
!54 = !DILocation(line: 119, column: 13, scope: !21)
!55 = !DILocation(line: 122, column: 13, scope: !21)
!56 = !DILocation(line: 125, column: 13, scope: !21)
!57 = !DILocation(line: 136, column: 9, scope: !21)
!58 = distinct !DISubprogram(name: "Parser.parse_simple_annotation", linkageName: "Parser.parse_simple_annotation", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !59)
!59 = !{!60, !61, !62}
!60 = !DILocalVariable(name: "at_pos", scope: !58, file: !1, line: 144, type: !13)
!61 = !DILocalVariable(name: "name", scope: !58, file: !1, line: 149, type: !13)
!62 = !DILocalVariable(name: "section", scope: !58, file: !1, line: 181, type: !13)
!63 = !DILocation(line: 144, column: 9, scope: !58)
!64 = !DILocation(line: 144, scope: !58)
!65 = !DILocation(line: 147, column: 13, scope: !58)
!66 = !DILocation(line: 149, column: 9, scope: !58)
!67 = !DILocation(line: 149, scope: !58)
!68 = !DILocation(line: 152, column: 13, scope: !58)
!69 = !DILocation(line: 191, column: 13, scope: !58)
!70 = !DILocation(line: 186, column: 17, scope: !58)
!71 = !DILocation(line: 181, column: 21, scope: !58)
!72 = !DILocation(line: 181, scope: !58)
!73 = !DILocation(line: 183, column: 21, scope: !58)
!74 = !DILocation(line: 196, column: 13, scope: !58)
!75 = !DILocation(line: 201, column: 9, scope: !58)
!76 = distinct !DISubprogram(name: "Parser.parse_feature_decl", linkageName: "Parser.parse_feature_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !77)
!77 = !{!78, !79, !80, !81, !82}
!78 = !DILocalVariable(name: "feat_name", scope: !76, file: !1, line: 207, type: !13)
!79 = !DILocalVariable(name: "default_val", scope: !76, file: !1, line: 213, type: !13)
!80 = !DILocalVariable(name: "description", scope: !76, file: !1, line: 214, type: !13)
!81 = !DILocalVariable(name: "requires", scope: !76, file: !1, line: 215, type: !13)
!82 = !DILocalVariable(name: "key", scope: !76, file: !1, line: 224, type: !13)
!83 = !DILocation(line: 207, column: 9, scope: !76)
!84 = !DILocation(line: 207, scope: !76)
!85 = !DILocation(line: 209, column: 23, scope: !76)
!86 = !DILocation(line: 213, column: 9, scope: !76)
!87 = !DILocation(line: 213, scope: !76)
!88 = !DILocation(line: 214, column: 9, scope: !76)
!89 = !DILocation(line: 214, scope: !76)
!90 = !DILocation(line: 215, column: 9, scope: !76)
!91 = !DILocation(line: 215, scope: !76)
!92 = !DILocation(line: 217, column: 9, scope: !76)
!93 = !DILocation(line: 249, column: 25, scope: !76)
!94 = !DILocation(line: 261, column: 9, scope: !76)
!95 = !DILocation(line: 219, column: 47, scope: !76)
!96 = !DILocation(line: 222, column: 17, scope: !76)
!97 = !DILocation(line: 224, column: 13, scope: !76)
!98 = !DILocation(line: 224, scope: !76)
!99 = !DILocation(line: 231, column: 33, scope: !76)
!100 = !DILocation(line: 228, column: 33, scope: !76)
!101 = !DILocation(line: 238, column: 33, scope: !76)
!102 = !DILocation(line: 244, column: 17, scope: !76)
!103 = distinct !DISubprogram(name: "Parser.parse_fn_decl", linkageName: "Parser.parse_fn_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !104)
!104 = !{!105, !106, !107, !108, !109, !110, !111, !112, !113, !114, !115}
!105 = !DILocalVariable(name: "fn_pos", scope: !103, file: !1, line: 265, type: !13)
!106 = !DILocalVariable(name: "name", scope: !103, file: !1, line: 266, type: !13)
!107 = !DILocalVariable(name: "type_params", scope: !103, file: !1, line: 273, type: !13)
!108 = !DILocalVariable(name: "params", scope: !103, file: !1, line: 274, type: !13)
!109 = !DILocalVariable(name: "open_steps", scope: !103, file: !1, line: 280, type: !13)
!110 = !DILocalVariable(name: "close_steps", scope: !103, file: !1, line: 295, type: !13)
!111 = !DILocalVariable(name: "ret_type", scope: !103, file: !1, line: 305, type: !13)
!112 = !DILocalVariable(name: "where_clauses", scope: !103, file: !1, line: 317, type: !13)
!113 = !DILocalVariable(name: "has_body", scope: !103, file: !1, line: 323, type: !13)
!114 = !DILocalVariable(name: "body_block", scope: !103, file: !1, line: 324, type: !13)
!115 = !DILocalVariable(name: "body", scope: !103, file: !1, line: 325, type: !13)
!116 = !DILocation(line: 265, column: 9, scope: !103)
!117 = !DILocation(line: 265, scope: !103)
!118 = !DILocation(line: 266, column: 9, scope: !103)
!119 = !DILocation(line: 266, scope: !103)
!120 = !DILocation(line: 268, column: 18, scope: !103)
!121 = !DILocation(line: 273, column: 9, scope: !103)
!122 = !DILocation(line: 273, scope: !103)
!123 = !DILocation(line: 274, column: 9, scope: !103)
!124 = !DILocation(line: 274, scope: !103)
!125 = !DILocation(line: 277, column: 20, scope: !103)
!126 = !DILocation(line: 280, column: 13, scope: !103)
!127 = !DILocation(line: 280, scope: !103)
!128 = !DILocation(line: 281, column: 13, scope: !103)
!129 = !DILocation(line: 287, column: 24, scope: !103)
!130 = !DILocation(line: 283, column: 28, scope: !103)
!131 = !DILocation(line: 298, column: 29, scope: !103)
!132 = !DILocation(line: 305, column: 9, scope: !103)
!133 = !DILocation(line: 305, scope: !103)
!134 = !DILocation(line: 295, column: 13, scope: !103)
!135 = !DILocation(line: 295, scope: !103)
!136 = !DILocation(line: 296, column: 13, scope: !103)
!137 = !DILocation(line: 308, column: 26, scope: !103)
!138 = !DILocation(line: 317, column: 9, scope: !103)
!139 = !DILocation(line: 317, scope: !103)
!140 = !DILocation(line: 319, column: 27, scope: !103)
!141 = !DILocation(line: 323, column: 9, scope: !103)
!142 = !DILocation(line: 323, scope: !103)
!143 = !DILocation(line: 324, column: 9, scope: !103)
!144 = !DILocation(line: 324, scope: !103)
!145 = !DILocation(line: 325, column: 9, scope: !103)
!146 = !DILocation(line: 325, scope: !103)
!147 = !DILocation(line: 327, column: 24, scope: !103)
!148 = !DILocation(line: 328, column: 22, scope: !103)
!149 = !DILocation(line: 329, column: 18, scope: !103)
!150 = !DILocation(line: 332, column: 9, scope: !103)
!151 = distinct !DISubprogram(name: "Parser.warn_unsupported_annotations", linkageName: "Parser.warn_unsupported_annotations", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!152 = !DILocation(line: 352, column: 9, scope: !153)
!153 = distinct !DISubprogram(name: "Parser.consume_annotations", linkageName: "Parser.consume_annotations", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !154)
!154 = !{!155}
!155 = !DILocalVariable(name: "anns", scope: !153, file: !1, line: 350, type: !13)
!156 = !DILocation(line: 359, column: 38, scope: !151)
!157 = distinct !DISubprogram(name: "Parser.parse_struct_decl", linkageName: "Parser.parse_struct_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !158)
!158 = !{!159, !160, !161, !162, !163, !164, !165, !166, !167, !168, !169, !170, !171, !172, !173}
!159 = !DILocalVariable(name: "struct_pos", scope: !157, file: !1, line: 364, type: !13)
!160 = !DILocalVariable(name: "name", scope: !157, file: !1, line: 365, type: !13)
!161 = !DILocalVariable(name: "type_params", scope: !157, file: !1, line: 371, type: !13)
!162 = !DILocalVariable(name: "fields", scope: !157, file: !1, line: 376, type: !13)
!163 = !DILocalVariable(name: "methods", scope: !157, file: !1, line: 377, type: !13)
!164 = !DILocalVariable(name: "embeds", scope: !157, file: !1, line: 378, type: !13)
!165 = !DILocalVariable(name: "rb", scope: !157, file: !1, line: 379, type: !13)
!166 = !DILocalVariable(name: "steps", scope: !157, file: !1, line: 380, type: !13)
!167 = !DILocalVariable(name: "before", scope: !157, file: !1, line: 396, type: !13)
!168 = !DILocalVariable(name: "member_pub", scope: !157, file: !1, line: 397, type: !13)
!169 = !DILocalVariable(name: "eff_name", scope: !157, file: !1, line: 407, type: !13)
!170 = !DILocalVariable(name: "field_pos", scope: !157, file: !1, line: 410, type: !13)
!171 = !DILocalVariable(name: "field_name", scope: !157, file: !1, line: 411, type: !13)
!172 = !DILocalVariable(name: "field_type", scope: !157, file: !1, line: 412, type: !13)
!173 = !DILocalVariable(name: "default_value", scope: !157, file: !1, line: 426, type: !13)
!174 = !DILocation(line: 364, column: 9, scope: !157)
!175 = !DILocation(line: 364, scope: !157)
!176 = !DILocation(line: 365, column: 9, scope: !157)
!177 = !DILocation(line: 365, scope: !157)
!178 = !DILocation(line: 367, column: 18, scope: !157)
!179 = !DILocation(line: 371, column: 9, scope: !157)
!180 = !DILocation(line: 371, scope: !157)
!181 = !DILocation(line: 376, column: 9, scope: !157)
!182 = !DILocation(line: 376, scope: !157)
!183 = !DILocation(line: 377, column: 9, scope: !157)
!184 = !DILocation(line: 377, scope: !157)
!185 = !DILocation(line: 378, column: 9, scope: !157)
!186 = !DILocation(line: 378, scope: !157)
!187 = !DILocation(line: 379, column: 9, scope: !157)
!188 = !DILocation(line: 379, scope: !157)
!189 = !DILocation(line: 380, column: 9, scope: !157)
!190 = !DILocation(line: 380, scope: !157)
!191 = !DILocation(line: 381, column: 9, scope: !157)
!192 = !DILocation(line: 440, column: 17, scope: !157)
!193 = !DILocation(line: 384, column: 17, scope: !157)
!194 = !DILocation(line: 386, column: 19, scope: !157)
!195 = !DILocation(line: 389, column: 17, scope: !157)
!196 = !DILocation(line: 393, column: 17, scope: !157)
!197 = !DILocation(line: 396, column: 13, scope: !157)
!198 = !DILocation(line: 396, scope: !157)
!199 = !DILocation(line: 397, column: 13, scope: !157)
!200 = !DILocation(line: 397, scope: !157)
!201 = !DILocation(line: 399, column: 28, scope: !157)
!202 = !DILocation(line: 407, column: 17, scope: !157)
!203 = !DILocation(line: 407, scope: !157)
!204 = !DILocation(line: 410, column: 17, scope: !157)
!205 = !DILocation(line: 410, scope: !157)
!206 = !DILocation(line: 411, column: 17, scope: !157)
!207 = !DILocation(line: 411, scope: !157)
!208 = !DILocation(line: 412, column: 17, scope: !157)
!209 = !DILocation(line: 412, scope: !157)
!210 = !DILocation(line: 429, column: 35, scope: !157)
!211 = !DILocation(line: 416, column: 36, scope: !157)
!212 = !DILocation(line: 423, column: 36, scope: !157)
!213 = !DILocation(line: 426, column: 17, scope: !157)
!214 = !DILocation(line: 426, scope: !157)
!215 = !DILocation(line: 462, column: 9, scope: !157)
!216 = distinct !DISubprogram(name: "Parser.parse_enum_decl", linkageName: "Parser.parse_enum_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !217)
!217 = !{!218, !219, !220, !221, !222, !223, !224, !225, !226, !227, !228}
!218 = !DILocalVariable(name: "enum_pos", scope: !216, file: !1, line: 474, type: !13)
!219 = !DILocalVariable(name: "name", scope: !216, file: !1, line: 475, type: !13)
!220 = !DILocalVariable(name: "type_params", scope: !216, file: !1, line: 481, type: !13)
!221 = !DILocalVariable(name: "variants", scope: !216, file: !1, line: 486, type: !13)
!222 = !DILocalVariable(name: "rb", scope: !216, file: !1, line: 487, type: !13)
!223 = !DILocalVariable(name: "steps", scope: !216, file: !1, line: 488, type: !13)
!224 = !DILocalVariable(name: "before", scope: !216, file: !1, line: 504, type: !13)
!225 = !DILocalVariable(name: "variant_pos", scope: !216, file: !1, line: 519, type: !13)
!226 = !DILocalVariable(name: "variant_name", scope: !216, file: !1, line: 520, type: !13)
!227 = !DILocalVariable(name: "types", scope: !216, file: !1, line: 521, type: !13)
!228 = !DILocalVariable(name: "tuple_steps", scope: !216, file: !1, line: 524, type: !13)
!229 = !DILocation(line: 474, column: 9, scope: !216)
!230 = !DILocation(line: 474, scope: !216)
!231 = !DILocation(line: 475, column: 9, scope: !216)
!232 = !DILocation(line: 475, scope: !216)
!233 = !DILocation(line: 477, column: 18, scope: !216)
!234 = !DILocation(line: 481, column: 9, scope: !216)
!235 = !DILocation(line: 481, scope: !216)
!236 = !DILocation(line: 486, column: 9, scope: !216)
!237 = !DILocation(line: 486, scope: !216)
!238 = !DILocation(line: 487, column: 9, scope: !216)
!239 = !DILocation(line: 487, scope: !216)
!240 = !DILocation(line: 488, column: 9, scope: !216)
!241 = !DILocation(line: 488, scope: !216)
!242 = !DILocation(line: 489, column: 9, scope: !216)
!243 = !DILocation(line: 534, column: 29, scope: !216)
!244 = !DILocation(line: 492, column: 17, scope: !216)
!245 = !DILocation(line: 494, column: 19, scope: !216)
!246 = !DILocation(line: 497, column: 17, scope: !216)
!247 = !DILocation(line: 501, column: 17, scope: !216)
!248 = !DILocation(line: 504, column: 13, scope: !216)
!249 = !DILocation(line: 504, scope: !216)
!250 = !DILocation(line: 507, column: 17, scope: !216)
!251 = !DILocation(line: 516, column: 17, scope: !216)
!252 = !DILocation(line: 519, column: 13, scope: !216)
!253 = !DILocation(line: 519, scope: !216)
!254 = !DILocation(line: 520, column: 13, scope: !216)
!255 = !DILocation(line: 520, scope: !216)
!256 = !DILocation(line: 521, column: 13, scope: !216)
!257 = !DILocation(line: 521, scope: !216)
!258 = !DILocation(line: 524, column: 17, scope: !216)
!259 = !DILocation(line: 524, scope: !216)
!260 = !DILocation(line: 525, column: 17, scope: !216)
!261 = !DILocation(line: 528, column: 25, scope: !216)
!262 = !DILocation(line: 530, column: 33, scope: !216)
!263 = !DILocation(line: 565, column: 9, scope: !216)
!264 = distinct !DISubprogram(name: "Parser.parse_bitfield_decl", linkageName: "Parser.parse_bitfield_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !265)
!265 = !{!266, !267, !268, !269, !270, !271, !272, !273, !274, !275, !276, !277}
!266 = !DILocalVariable(name: "bf_pos", scope: !264, file: !1, line: 580, type: !13)
!267 = !DILocalVariable(name: "name", scope: !264, file: !1, line: 581, type: !13)
!268 = !DILocalVariable(name: "backing", scope: !264, file: !1, line: 589, type: !13)
!269 = !DILocalVariable(name: "fields", scope: !264, file: !1, line: 605, type: !13)
!270 = !DILocalVariable(name: "rb", scope: !264, file: !1, line: 606, type: !13)
!271 = !DILocalVariable(name: "steps", scope: !264, file: !1, line: 607, type: !13)
!272 = !DILocalVariable(name: "field_pos", scope: !264, file: !1, line: 623, type: !13)
!273 = !DILocalVariable(name: "field_name", scope: !264, file: !1, line: 624, type: !13)
!274 = !DILocalVariable(name: "hi", scope: !264, file: !1, line: 640, type: !13)
!275 = !DILocalVariable(name: "lo", scope: !264, file: !1, line: 641, type: !13)
!276 = !DILocalVariable(name: "hi_lit", scope: !264, file: !1, line: 643, type: !13)
!277 = !DILocalVariable(name: "lo_lit", scope: !264, file: !1, line: 648, type: !13)
!278 = !DILocation(line: 580, column: 9, scope: !264)
!279 = !DILocation(line: 580, scope: !264)
!280 = !DILocation(line: 581, column: 9, scope: !264)
!281 = !DILocation(line: 581, scope: !264)
!282 = !DILocation(line: 583, column: 18, scope: !264)
!283 = !DILocation(line: 589, column: 9, scope: !264)
!284 = !DILocation(line: 589, scope: !264)
!285 = !DILocation(line: 593, column: 25, scope: !264)
!286 = !DILocation(line: 605, column: 9, scope: !264)
!287 = !DILocation(line: 605, scope: !264)
!288 = !DILocation(line: 606, column: 9, scope: !264)
!289 = !DILocation(line: 606, scope: !264)
!290 = !DILocation(line: 607, column: 9, scope: !264)
!291 = !DILocation(line: 607, scope: !264)
!292 = !DILocation(line: 608, column: 9, scope: !264)
!293 = !DILocation(line: 655, column: 24, scope: !264)
!294 = !DILocation(line: 611, column: 17, scope: !264)
!295 = !DILocation(line: 613, column: 19, scope: !264)
!296 = !DILocation(line: 616, column: 17, scope: !264)
!297 = !DILocation(line: 620, column: 17, scope: !264)
!298 = !DILocation(line: 623, column: 13, scope: !264)
!299 = !DILocation(line: 623, scope: !264)
!300 = !DILocation(line: 624, column: 13, scope: !264)
!301 = !DILocation(line: 624, scope: !264)
!302 = !DILocation(line: 626, column: 28, scope: !264)
!303 = !DILocation(line: 629, column: 17, scope: !264)
!304 = !DILocation(line: 633, column: 17, scope: !264)
!305 = !DILocation(line: 640, column: 13, scope: !264)
!306 = !DILocation(line: 640, scope: !264)
!307 = !DILocation(line: 641, column: 13, scope: !264)
!308 = !DILocation(line: 641, scope: !264)
!309 = !DILocation(line: 643, column: 17, scope: !264)
!310 = !DILocation(line: 643, scope: !264)
!311 = !DILocation(line: 644, column: 20, scope: !264)
!312 = !DILocation(line: 648, column: 25, scope: !264)
!313 = !DILocation(line: 648, scope: !264)
!314 = !DILocation(line: 649, column: 28, scope: !264)
!315 = !DILocation(line: 672, column: 9, scope: !264)
!316 = !DILocation(line: 350, column: 9, scope: !153)
!317 = !DILocation(line: 350, scope: !153)
!318 = !DILocation(line: 351, column: 34, scope: !153)
