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
@.vstr.15 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"foreign\00" }>
@.vstr.16 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"expected declaration, got \00" }>
@.vstr.17 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"token_name(self.cur_kind())}\00" }>
@.vstr.18 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"expected annotation name after @\00" }>
@.vstr.19 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.20 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"feature\00" }>
@.vstr.21 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"must_use\00" }>
@.vstr.22 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"deprecated\00" }>
@.vstr.23 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"inline\00" }>
@.vstr.24 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"naked\00" }>
@.vstr.25 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.26 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"link_section\00" }>
@.vstr.27 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"trust\00" }>
@.vstr.28 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"interrupt\00" }>
@.vstr.29 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"stackless\00" }>
@.vstr.30 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"registers\00" }>
@.vstr.31 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"unknown annotation\00" }>
@.vstr.32 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"link_section\00" }>
@.vstr.33 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"link_section:\00" }>
@.vstr.34 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.35 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"expected feature name string\00" }>
@.vstr.36 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.37 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"expected keyword argument\00" }>
@.vstr.38 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"default\00" }>
@.vstr.39 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"expected true or false for default\00" }>
@.vstr.40 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"desc\00" }>
@.vstr.41 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"expected string for desc\00" }>
@.vstr.42 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"requires\00" }>
@.vstr.43 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"expected string in requires list\00" }>
@.vstr.44 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"unknown @feature argument: \00" }>
@.vstr.45 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.46 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"expected function name\00" }>
@.vstr.47 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"expected '(' after function name\00" }>
@.vstr.48 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"expected ')' after parameters\00" }>
@.vstr.49 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"expected return type\00" }>
@.vstr.50 = internal constant <{ i64, [50 x i8] }> <{ i64 49, [50 x i8] c"annotations are not supported on this declaration\00" }>
@.vstr.51 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.52 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"expected struct name\00" }>
@.vstr.53 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.54 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"struct parser exceeded step budget\00" }>
@.vstr.55 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"missing '\00" }>
@.vstr.56 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"' before declaration\00" }>
@.vstr.57 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.58 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"expected field type\00" }>
@.vstr.59 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"expected ':' after field name\00" }>
@.vstr.60 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"expected struct field or method\00" }>
@.vstr.61 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"struct parser made no progress\00" }>
@.vstr.62 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"expected '\00" }>
@.vstr.63 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"' to close struct\00" }>
@.vstr.64 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.65 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"expected enum name\00" }>
@.vstr.66 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.67 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"enum parser exceeded step budget\00" }>
@.vstr.68 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"missing '\00" }>
@.vstr.69 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"' before declaration\00" }>
@.vstr.70 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"expected enum variant name\00" }>
@.vstr.71 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"enum tuple parser exceeded step budget\00" }>
@.vstr.72 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"expected enum variant type\00" }>
@.vstr.73 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"enum parser made no progress\00" }>
@.vstr.74 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"expected '\00" }>
@.vstr.75 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"' to close enum\00" }>
@.vstr.76 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.77 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"expected bitfield name\00" }>
@.vstr.78 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.79 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"expected backing type after ':'\00" }>
@.vstr.80 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"expected ':' after bitfield name\00" }>
@.vstr.81 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.82 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"bitfield parser exceeded step budget\00" }>
@.vstr.83 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"missing '\00" }>
@.vstr.84 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"' before declaration\00" }>
@.vstr.85 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.86 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"expected field name\00" }>
@.vstr.87 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"expected low bit index after ':'\00" }>
@.vstr.88 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"expected bit index\00" }>
@.vstr.89 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"expected '\00" }>
@.vstr.90 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"' to close bitfield\00" }>
@.vstr.91 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"C\00" }>
@.vstr.92 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"expected ABI string after 'foreign' (e.g. \22C\22)\00" }>
@.vstr.93 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"C\00" }>
@.vstr.94 = internal constant <{ i64, [55 x i8] }> <{ i64 54, [55 x i8] c"only \22C\22 ABI is currently supported for foreign blocks\00" }>
@.vstr.95 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.96 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"link\00" }>
@.vstr.97 = internal constant <{ i64, [46 x i8] }> <{ i64 45, [46 x i8] c"expected library name string inside link(...)\00" }>
@.vstr.98 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"foreign block parser exceeded step budget\00" }>
@.vstr.99 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"expected 'fn' inside foreign block\00" }>
@.vstr.100 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.101 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"expected foreign function name\00" }>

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
  %call341 = call i64 @List.new(), !dbg !44
  %self342 = load i64, ptr %self, align 8, !dbg !44
  %fset = call i64 @Parser.__field_set_pending_annotations(i64 %self342, i64 %call341), !dbg !44
  %self343 = load i64, ptr %self, align 8, !dbg !44
  %self344 = load i64, ptr %self, align 8, !dbg !44
  %call345 = call i64 @Parser.cur_pos(i64 %self344), !dbg !44
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !44
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !44
  %call346 = call i64 @Parser.error(i64 %self343, i64 %call345, i64 %concat.i64), !dbg !44
  %self347 = load i64, ptr %self, align 8, !dbg !44
  %call348 = call i64 @Parser.at_end(i64 %self347), !dbg !44
  %not.cmp349 = icmp eq i64 %call348, 0, !dbg !44
  %not350 = zext i1 %not.cmp349 to i64, !dbg !44
  %cond351 = trunc i64 %not350 to i1, !dbg !44
  br i1 %cond351, label %then352, label %else353, !dbg !44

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
  %self319 = load i64, ptr %self, align 8, !dbg !57
  %etag320 = call i64 @TokenKind.KwForeign(), !dbg !57
  %call321 = call i64 @Parser.check(i64 %self319, i64 %etag320), !dbg !57
  %cond322 = trunc i64 %call321 to i1, !dbg !57
  br i1 %cond322, label %then323, label %else324, !dbg !57

merge304:                                         ; preds = %merge325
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
  %self313 = load i64, ptr %self, align 8, !dbg !57
  %is_pub314 = load i64, ptr %is_pub, align 8, !dbg !57
  %call315 = call i64 @Parser.parse_module_var(i64 %self313, i64 %is_pub314), !dbg !57
  %enum.ptr316 = call ptr @Decl.Var(i64 %call315), !dbg !57
  %enum.i64317 = ptrtoint ptr %enum.ptr316 to i64, !dbg !57
  %ret.ptr318 = inttoptr i64 %enum.i64317 to ptr, !dbg !57
  ret ptr %ret.ptr318, !dbg !57

then323:                                          ; preds = %else303
  %has_annotations326 = load i64, ptr %has_annotations, align 8, !dbg !57
  %cond327 = trunc i64 %has_annotations326 to i1, !dbg !57
  br i1 %cond327, label %then328, label %else329, !dbg !57

else324:                                          ; preds = %else303
  br label %merge325, !dbg !46

merge325:                                         ; preds = %else324
  br label %merge304, !dbg !46

then328:                                          ; preds = %then323
  %self331 = load i64, ptr %self, align 8, !dbg !57
  %a.ptr332 = inttoptr i64 %self331 to ptr, !dbg !57
  call void @Parser.warn_unsupported_annotations(ptr %a.ptr332, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !57
  br label %merge330, !dbg !57

else329:                                          ; preds = %then323
  br label %merge330, !dbg !57

merge330:                                         ; preds = %else329, %then328
  %ifval333 = phi i64 [ 0, %then328 ], [ 0, %else329 ], !dbg !57
  %self334 = load i64, ptr %self, align 8, !dbg !46
  %a.ptr335 = inttoptr i64 %self334 to ptr, !dbg !46
  %a.ptr336 = inttoptr i64 %call to ptr, !dbg !46
  %call337 = call i64 @Parser.parse_foreign_block(ptr %a.ptr335, ptr %a.ptr336), !dbg !46
  %enum.ptr338 = call ptr @Decl.ForeignBlock(i64 %call337), !dbg !46
  %enum.i64339 = ptrtoint ptr %enum.ptr338 to i64, !dbg !46
  %ret.ptr340 = inttoptr i64 %enum.i64339 to ptr, !dbg !46
  ret ptr %ret.ptr340, !dbg !46

then352:                                          ; preds = %merge54
  %self355 = load i64, ptr %self, align 8, !dbg !44
  %call356 = call i64 @Parser.advance(i64 %self355), !dbg !44
  br label %merge354, !dbg !44

else353:                                          ; preds = %merge54
  br label %merge354, !dbg !44

merge354:                                         ; preds = %else353, %then352
  %ifval357 = phi i64 [ %call356, %then352 ], [ 0, %else353 ], !dbg !44
  %self358 = load i64, ptr %self, align 8, !dbg !58
  %a.ptr359 = inttoptr i64 %self358 to ptr, !dbg !58
  %a.ptr360 = inttoptr i64 %call to ptr, !dbg !58
  %call361 = call i64 @Parser.empty_use_decl(ptr %a.ptr359, ptr %a.ptr360), !dbg !58
  %enum.ptr362 = call ptr @Decl.Use(i64 %call361), !dbg !58
  %enum.i64363 = ptrtoint ptr %enum.ptr362 to i64, !dbg !58
  %ret.ptr364 = inttoptr i64 %enum.i64363 to ptr, !dbg !58
  ret ptr %ret.ptr364, !dbg !58
}

declare i64 @TokenKind.At()

define ptr @Parser.parse_simple_annotation(ptr %0) !dbg !59 {
entry:
  %self = alloca ptr, align 8, !dbg !58
  store ptr %0, ptr %self, align 8, !dbg !58
  %self1 = load i64, ptr %self, align 8, !dbg !64
  %etag = call i64 @TokenKind.At(), !dbg !64
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !64
  %at_pos = alloca i64, align 8, !dbg !64
  store i64 %call, ptr %at_pos, align 8, !dbg !64
    #dbg_declare(ptr %at_pos, !61, !DIExpression(), !65)
  %self2 = load i64, ptr %self, align 8, !dbg !64
  %etag3 = call i64 @TokenKind.Ident(), !dbg !64
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !64
  %not.cmp = icmp eq i64 %call4, 0, !dbg !64
  %not = zext i1 %not.cmp to i64, !dbg !64
  %cond = trunc i64 %not to i1, !dbg !64
  br i1 %cond, label %then, label %else, !dbg !64

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !64
  %call6 = call i64 @Parser.error(i64 %self5, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !64
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !66

else:                                             ; preds = %entry
  br label %merge, !dbg !66

merge:                                            ; preds = %else
  %self7 = load i64, ptr %self, align 8, !dbg !67
  %call8 = call i64 @Parser.advance_lexeme(i64 %self7), !dbg !67
  %name = alloca i64, align 8, !dbg !67
  store i64 %call8, ptr %name, align 8, !dbg !67
    #dbg_declare(ptr %name, !62, !DIExpression(), !68)
  %a.ptr = inttoptr i64 %call8 to ptr, !dbg !67
  %call9 = call i64 @str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !67
  %eq = icmp eq i64 %call9, 1, !dbg !67
  %eq.i64 = zext i1 %eq to i64, !dbg !67
  %cond10 = trunc i64 %eq.i64 to i1, !dbg !67
  br i1 %cond10, label %then11, label %else12, !dbg !67

then11:                                           ; preds = %merge
  %ret.ptr = inttoptr i64 %call8 to ptr, !dbg !69
  ret ptr %ret.ptr, !dbg !69

else12:                                           ; preds = %merge
  br label %merge13, !dbg !69

merge13:                                          ; preds = %else12
  %a.ptr14 = inttoptr i64 %call8 to ptr, !dbg !69
  %call15 = call i64 @str_eq(ptr %a.ptr14, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !69
  %eq16 = icmp eq i64 %call15, 0, !dbg !69
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !69
  %cond18 = trunc i64 %eq.i6417 to i1, !dbg !69
  br i1 %cond18, label %then19, label %else20, !dbg !69

then19:                                           ; preds = %merge13
  %a.ptr22 = inttoptr i64 %call8 to ptr, !dbg !69
  %call23 = call i64 @str_eq(ptr %a.ptr22, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr)), !dbg !69
  %eq24 = icmp eq i64 %call23, 0, !dbg !69
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !69
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !69
  br i1 %cond26, label %then27, label %else28, !dbg !69

else20:                                           ; preds = %merge13
  br label %merge21, !dbg !69

merge21:                                          ; preds = %else20, %merge29
  %ifval104 = phi i64 [ %ifval103, %merge29 ], [ 0, %else20 ], !dbg !69
  %a.ptr105 = inttoptr i64 %call8 to ptr, !dbg !69
  %call106 = call i64 @str_eq(ptr %a.ptr105, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr)), !dbg !69
  %eq107 = icmp eq i64 %call106, 1, !dbg !69
  %eq.i64108 = zext i1 %eq107 to i64, !dbg !69
  %cond109 = trunc i64 %eq.i64108 to i1, !dbg !69
  br i1 %cond109, label %then110, label %else111, !dbg !69

then27:                                           ; preds = %then19
  %a.ptr30 = inttoptr i64 %call8 to ptr, !dbg !69
  %call31 = call i64 @str_eq(ptr %a.ptr30, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr)), !dbg !69
  %eq32 = icmp eq i64 %call31, 0, !dbg !69
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !69
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !69
  br i1 %cond34, label %then35, label %else36, !dbg !69

else28:                                           ; preds = %then19
  br label %merge29, !dbg !69

merge29:                                          ; preds = %else28, %merge37
  %ifval103 = phi i64 [ %ifval102, %merge37 ], [ 0, %else28 ], !dbg !69
  br label %merge21, !dbg !69

then35:                                           ; preds = %then27
  %a.ptr38 = inttoptr i64 %call8 to ptr, !dbg !69
  %call39 = call i64 @str_eq(ptr %a.ptr38, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr)), !dbg !69
  %eq40 = icmp eq i64 %call39, 0, !dbg !69
  %eq.i6441 = zext i1 %eq40 to i64, !dbg !69
  %cond42 = trunc i64 %eq.i6441 to i1, !dbg !69
  br i1 %cond42, label %then43, label %else44, !dbg !69

else36:                                           ; preds = %then27
  br label %merge37, !dbg !69

merge37:                                          ; preds = %else36, %merge45
  %ifval102 = phi i64 [ %ifval101, %merge45 ], [ 0, %else36 ], !dbg !69
  br label %merge29, !dbg !69

then43:                                           ; preds = %then35
  %a.ptr46 = inttoptr i64 %call8 to ptr, !dbg !69
  %call47 = call i64 @str_eq(ptr %a.ptr46, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !69
  %eq48 = icmp eq i64 %call47, 0, !dbg !69
  %eq.i6449 = zext i1 %eq48 to i64, !dbg !69
  %cond50 = trunc i64 %eq.i6449 to i1, !dbg !69
  br i1 %cond50, label %then51, label %else52, !dbg !69

else44:                                           ; preds = %then35
  br label %merge45, !dbg !69

merge45:                                          ; preds = %else44, %merge53
  %ifval101 = phi i64 [ %ifval100, %merge53 ], [ 0, %else44 ], !dbg !69
  br label %merge37, !dbg !69

then51:                                           ; preds = %then43
  %a.ptr54 = inttoptr i64 %call8 to ptr, !dbg !69
  %call55 = call i64 @str_eq(ptr %a.ptr54, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !69
  %eq56 = icmp eq i64 %call55, 0, !dbg !69
  %eq.i6457 = zext i1 %eq56 to i64, !dbg !69
  %cond58 = trunc i64 %eq.i6457 to i1, !dbg !69
  br i1 %cond58, label %then59, label %else60, !dbg !69

else52:                                           ; preds = %then43
  br label %merge53, !dbg !69

merge53:                                          ; preds = %else52, %merge61
  %ifval100 = phi i64 [ %ifval99, %merge61 ], [ 0, %else52 ], !dbg !69
  br label %merge45, !dbg !69

then59:                                           ; preds = %then51
  %a.ptr62 = inttoptr i64 %call8 to ptr, !dbg !69
  %call63 = call i64 @str_eq(ptr %a.ptr62, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr)), !dbg !69
  %eq64 = icmp eq i64 %call63, 0, !dbg !69
  %eq.i6465 = zext i1 %eq64 to i64, !dbg !69
  %cond66 = trunc i64 %eq.i6465 to i1, !dbg !69
  br i1 %cond66, label %then67, label %else68, !dbg !69

else60:                                           ; preds = %then51
  br label %merge61, !dbg !69

merge61:                                          ; preds = %else60, %merge69
  %ifval99 = phi i64 [ %ifval98, %merge69 ], [ 0, %else60 ], !dbg !69
  br label %merge53, !dbg !69

then67:                                           ; preds = %then59
  %a.ptr70 = inttoptr i64 %call8 to ptr, !dbg !69
  %call71 = call i64 @str_eq(ptr %a.ptr70, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !69
  %eq72 = icmp eq i64 %call71, 0, !dbg !69
  %eq.i6473 = zext i1 %eq72 to i64, !dbg !69
  %cond74 = trunc i64 %eq.i6473 to i1, !dbg !69
  br i1 %cond74, label %then75, label %else76, !dbg !69

else68:                                           ; preds = %then59
  br label %merge69, !dbg !69

merge69:                                          ; preds = %else68, %merge77
  %ifval98 = phi i64 [ %ifval97, %merge77 ], [ 0, %else68 ], !dbg !69
  br label %merge61, !dbg !69

then75:                                           ; preds = %then67
  %a.ptr78 = inttoptr i64 %call8 to ptr, !dbg !69
  %call79 = call i64 @str_eq(ptr %a.ptr78, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !69
  %eq80 = icmp eq i64 %call79, 0, !dbg !69
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !69
  %cond82 = trunc i64 %eq.i6481 to i1, !dbg !69
  br i1 %cond82, label %then83, label %else84, !dbg !69

else76:                                           ; preds = %then67
  br label %merge77, !dbg !69

merge77:                                          ; preds = %else76, %merge85
  %ifval97 = phi i64 [ %ifval96, %merge85 ], [ 0, %else76 ], !dbg !69
  br label %merge69, !dbg !69

then83:                                           ; preds = %then75
  %a.ptr86 = inttoptr i64 %call8 to ptr, !dbg !69
  %call87 = call i64 @str_eq(ptr %a.ptr86, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr)), !dbg !69
  %eq88 = icmp eq i64 %call87, 0, !dbg !69
  %eq.i6489 = zext i1 %eq88 to i64, !dbg !69
  %cond90 = trunc i64 %eq.i6489 to i1, !dbg !69
  br i1 %cond90, label %then91, label %else92, !dbg !69

else84:                                           ; preds = %then75
  br label %merge85, !dbg !69

merge85:                                          ; preds = %else84, %merge93
  %ifval96 = phi i64 [ %ifval, %merge93 ], [ 0, %else84 ], !dbg !69
  br label %merge77, !dbg !69

then91:                                           ; preds = %then83
  %self94 = load i64, ptr %self, align 8, !dbg !69
  %call95 = call i64 @Parser.error(i64 %self94, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !69
  br label %merge93, !dbg !69

else92:                                           ; preds = %then83
  br label %merge93, !dbg !69

merge93:                                          ; preds = %else92, %then91
  %ifval = phi i64 [ %call95, %then91 ], [ 0, %else92 ], !dbg !69
  br label %merge85, !dbg !69

then110:                                          ; preds = %merge21
  %self113 = load i64, ptr %self, align 8, !dbg !69
  %etag114 = call i64 @TokenKind.LParen(), !dbg !69
  %call115 = call i64 @Parser.check(i64 %self113, i64 %etag114), !dbg !69
  %cond116 = trunc i64 %call115 to i1, !dbg !69
  br i1 %cond116, label %then117, label %else118, !dbg !69

else111:                                          ; preds = %merge21
  br label %merge112, !dbg !70

merge112:                                         ; preds = %else111
  %self170 = load i64, ptr %self, align 8, !dbg !70
  %etag171 = call i64 @TokenKind.LParen(), !dbg !70
  %call172 = call i64 @Parser.check(i64 %self170, i64 %etag171), !dbg !70
  %cond173 = trunc i64 %call172 to i1, !dbg !70
  br i1 %cond173, label %then174, label %else175, !dbg !70

then117:                                          ; preds = %then110
  %self120 = load i64, ptr %self, align 8, !dbg !69
  %call121 = call i64 @Parser.advance(i64 %self120), !dbg !69
  %self122 = load i64, ptr %self, align 8, !dbg !69
  %etag123 = call i64 @TokenKind.StringLit(), !dbg !69
  %call124 = call i64 @Parser.check(i64 %self122, i64 %etag123), !dbg !69
  %cond125 = trunc i64 %call124 to i1, !dbg !69
  br i1 %cond125, label %then126, label %else127, !dbg !69

else118:                                          ; preds = %then110
  br label %merge119, !dbg !71

merge119:                                         ; preds = %else118, %merge164
  %ifval168 = phi i64 [ %ifval167, %merge164 ], [ 0, %else118 ], !dbg !71
  %ret.ptr169 = inttoptr i64 %call8 to ptr, !dbg !70
  ret ptr %ret.ptr169, !dbg !70

then126:                                          ; preds = %then117
  %self129 = load i64, ptr %self, align 8, !dbg !72
  %a.ptr130 = inttoptr i64 %self129 to ptr, !dbg !72
  %call131 = call ptr @Parser.parse_string_content(ptr %a.ptr130), !dbg !72
  %r.nat = ptrtoint ptr %call131 to i64, !dbg !72
  %section = alloca i64, align 8, !dbg !72
  store i64 %r.nat, ptr %section, align 8, !dbg !72
    #dbg_declare(ptr %section, !63, !DIExpression(), !73)
  %self132 = load i64, ptr %self, align 8, !dbg !72
  %etag133 = call i64 @TokenKind.RParen(), !dbg !72
  %call134 = call i64 @Parser.check(i64 %self132, i64 %etag133), !dbg !72
  %cond135 = trunc i64 %call134 to i1, !dbg !72
  br i1 %cond135, label %then136, label %else137, !dbg !72

else127:                                          ; preds = %then117
  br label %merge128, !dbg !74

merge128:                                         ; preds = %else127
  br label %while.cond, !dbg !71

then136:                                          ; preds = %then126
  %self139 = load i64, ptr %self, align 8, !dbg !72
  %call140 = call i64 @Parser.advance(i64 %self139), !dbg !72
  br label %merge138, !dbg !72

else137:                                          ; preds = %then126
  br label %merge138, !dbg !72

merge138:                                         ; preds = %else137, %then136
  %ifval141 = phi i64 [ %call140, %then136 ], [ 0, %else137 ], !dbg !72
  %a.ptr142 = inttoptr i64 %r.nat to ptr, !dbg !74
  %call143 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), ptr %a.ptr142), !dbg !74
  %r.nat144 = ptrtoint ptr %call143 to i64, !dbg !74
  %ret.ptr145 = inttoptr i64 %r.nat144 to ptr, !dbg !74
  ret ptr %ret.ptr145, !dbg !74

while.cond:                                       ; preds = %while.body, %merge128
  %self146 = load i64, ptr %self, align 8, !dbg !71
  %etag147 = call i64 @TokenKind.RParen(), !dbg !71
  %call148 = call i64 @Parser.check(i64 %self146, i64 %etag147), !dbg !71
  %not.cmp149 = icmp eq i64 %call148, 0, !dbg !71
  %not150 = zext i1 %not.cmp149 to i64, !dbg !71
  %and.l = trunc i64 %not150 to i1, !dbg !71
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !71

while.body:                                       ; preds = %and.merge
  %self156 = load i64, ptr %self, align 8, !dbg !71
  %call157 = call i64 @Parser.advance(i64 %self156), !dbg !71
  br label %while.cond, !dbg !71

while.end:                                        ; preds = %and.merge
  %self158 = load i64, ptr %self, align 8, !dbg !71
  %etag159 = call i64 @TokenKind.RParen(), !dbg !71
  %call160 = call i64 @Parser.check(i64 %self158, i64 %etag159), !dbg !71
  %cond161 = trunc i64 %call160 to i1, !dbg !71
  br i1 %cond161, label %then162, label %else163, !dbg !71

and.rhs:                                          ; preds = %while.cond
  %self151 = load i64, ptr %self, align 8, !dbg !71
  %call152 = call i64 @Parser.at_end(i64 %self151), !dbg !71
  %not.cmp153 = icmp eq i64 %call152, 0, !dbg !71
  %not154 = zext i1 %not.cmp153 to i64, !dbg !71
  %and.r = trunc i64 %not154 to i1, !dbg !71
  br label %and.merge, !dbg !71

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not154, %and.rhs ], !dbg !71
  %cond155 = trunc i64 %and to i1, !dbg !71
  br i1 %cond155, label %while.body, label %while.end, !dbg !71

then162:                                          ; preds = %while.end
  %self165 = load i64, ptr %self, align 8, !dbg !71
  %call166 = call i64 @Parser.advance(i64 %self165), !dbg !71
  br label %merge164, !dbg !71

else163:                                          ; preds = %while.end
  br label %merge164, !dbg !71

merge164:                                         ; preds = %else163, %then162
  %ifval167 = phi i64 [ %call166, %then162 ], [ 0, %else163 ], !dbg !71
  br label %merge119, !dbg !71

then174:                                          ; preds = %merge112
  %self177 = load i64, ptr %self, align 8, !dbg !70
  %call178 = call i64 @Parser.advance(i64 %self177), !dbg !70
  br label %while.cond179, !dbg !75

else175:                                          ; preds = %merge112
  br label %merge176, !dbg !75

merge176:                                         ; preds = %else175, %merge205
  %ifval209 = phi i64 [ %ifval208, %merge205 ], [ 0, %else175 ], !dbg !75
  %ret.ptr210 = inttoptr i64 %call8 to ptr, !dbg !76
  ret ptr %ret.ptr210, !dbg !76

while.cond179:                                    ; preds = %while.body180, %then174
  %self182 = load i64, ptr %self, align 8, !dbg !75
  %etag183 = call i64 @TokenKind.RParen(), !dbg !75
  %call184 = call i64 @Parser.check(i64 %self182, i64 %etag183), !dbg !75
  %not.cmp185 = icmp eq i64 %call184, 0, !dbg !75
  %not186 = zext i1 %not.cmp185 to i64, !dbg !75
  %and.l187 = trunc i64 %not186 to i1, !dbg !75
  br i1 %and.l187, label %and.rhs188, label %and.merge189, !dbg !75

while.body180:                                    ; preds = %and.merge189
  %self197 = load i64, ptr %self, align 8, !dbg !75
  %call198 = call i64 @Parser.advance(i64 %self197), !dbg !75
  br label %while.cond179, !dbg !75

while.end181:                                     ; preds = %and.merge189
  %self199 = load i64, ptr %self, align 8, !dbg !75
  %etag200 = call i64 @TokenKind.RParen(), !dbg !75
  %call201 = call i64 @Parser.check(i64 %self199, i64 %etag200), !dbg !75
  %cond202 = trunc i64 %call201 to i1, !dbg !75
  br i1 %cond202, label %then203, label %else204, !dbg !75

and.rhs188:                                       ; preds = %while.cond179
  %self190 = load i64, ptr %self, align 8, !dbg !75
  %call191 = call i64 @Parser.at_end(i64 %self190), !dbg !75
  %not.cmp192 = icmp eq i64 %call191, 0, !dbg !75
  %not193 = zext i1 %not.cmp192 to i64, !dbg !75
  %and.r194 = trunc i64 %not193 to i1, !dbg !75
  br label %and.merge189, !dbg !75

and.merge189:                                     ; preds = %and.rhs188, %while.cond179
  %and195 = phi i64 [ 0, %while.cond179 ], [ %not193, %and.rhs188 ], !dbg !75
  %cond196 = trunc i64 %and195 to i1, !dbg !75
  br i1 %cond196, label %while.body180, label %while.end181, !dbg !75

then203:                                          ; preds = %while.end181
  %self206 = load i64, ptr %self, align 8, !dbg !75
  %call207 = call i64 @Parser.advance(i64 %self206), !dbg !75
  br label %merge205, !dbg !75

else204:                                          ; preds = %while.end181
  br label %merge205, !dbg !75

merge205:                                         ; preds = %else204, %then203
  %ifval208 = phi i64 [ %call207, %then203 ], [ 0, %else204 ], !dbg !75
  br label %merge176, !dbg !75
}

declare i64 @Decl.Feature(i64)

define i64 @Parser.parse_feature_decl(ptr %0, i64 %1) !dbg !77 {
entry:
  %self = alloca ptr, align 8, !dbg !76
  store ptr %0, ptr %self, align 8, !dbg !76
  %pos = alloca i64, align 8, !dbg !76
  store i64 %1, ptr %pos, align 8, !dbg !76
  %self1 = load i64, ptr %self, align 8, !dbg !76
  %etag = call i64 @TokenKind.LParen(), !dbg !76
  %call = call i64 @Parser.expect(i64 %self1, i64 %etag), !dbg !76
  %feat_name = alloca ptr, align 8, !dbg !84
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), ptr %feat_name, align 8, !dbg !84
    #dbg_declare(ptr %feat_name, !79, !DIExpression(), !85)
  %self2 = load i64, ptr %self, align 8, !dbg !84
  %etag3 = call i64 @TokenKind.StringLit(), !dbg !84
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !84
  %cond = trunc i64 %call4 to i1, !dbg !84
  br i1 %cond, label %then, label %else, !dbg !84

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !86
  %a.ptr = inttoptr i64 %self5 to ptr, !dbg !86
  %call6 = call ptr @Parser.parse_string_content(ptr %a.ptr), !dbg !86
  %r.nat = ptrtoint ptr %call6 to i64, !dbg !86
  store i64 %r.nat, ptr %feat_name, align 8, !dbg !86
  br label %merge, !dbg !86

else:                                             ; preds = %entry
  %self7 = load i64, ptr %self, align 8, !dbg !86
  %self8 = load i64, ptr %self, align 8, !dbg !86
  %call9 = call i64 @Parser.cur_pos(i64 %self8), !dbg !86
  %call10 = call i64 @Parser.error(i64 %self7, i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !86
  br label %merge, !dbg !86

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %r.nat, %then ], [ %call10, %else ], !dbg !86
  %default_val = alloca i64, align 8, !dbg !87
  store i64 0, ptr %default_val, align 8, !dbg !87
    #dbg_declare(ptr %default_val, !80, !DIExpression(), !88)
  %description = alloca ptr, align 8, !dbg !89
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), ptr %description, align 8, !dbg !89
    #dbg_declare(ptr %description, !81, !DIExpression(), !90)
  %requires = alloca i64, align 8, !dbg !91
  %call11 = call i64 @List.new(), !dbg !91
  store i64 %call11, ptr %requires, align 8, !dbg !91
    #dbg_declare(ptr %requires, !82, !DIExpression(), !92)
  br label %while.cond, !dbg !93

while.cond:                                       ; preds = %merge53, %merge
  %self12 = load i64, ptr %self, align 8, !dbg !93
  %etag13 = call i64 @TokenKind.Comma(), !dbg !93
  %call14 = call i64 @Parser.check(i64 %self12, i64 %etag13), !dbg !93
  %and.l = trunc i64 %call14 to i1, !dbg !93
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !93

while.body:                                       ; preds = %and.merge
  %self18 = load i64, ptr %self, align 8, !dbg !93
  %call19 = call i64 @Parser.advance(i64 %self18), !dbg !93
  %self20 = load i64, ptr %self, align 8, !dbg !93
  %etag21 = call i64 @TokenKind.RParen(), !dbg !93
  %call22 = call i64 @Parser.check(i64 %self20, i64 %etag21), !dbg !93
  %cond23 = trunc i64 %call22 to i1, !dbg !93
  br i1 %cond23, label %then24, label %else25, !dbg !93

while.end:                                        ; preds = %then34, %then24, %and.merge
  %self170 = load i64, ptr %self, align 8, !dbg !94
  %etag171 = call i64 @TokenKind.RParen(), !dbg !94
  %call172 = call i64 @Parser.expect(i64 %self170, i64 %etag171), !dbg !94
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !95
  %pos173 = load i64, ptr %pos, align 8, !dbg !95
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !95
  store i64 %pos173, ptr %field, align 8, !dbg !95
  %feat_name174 = load ptr, ptr %feat_name, align 8, !dbg !95
  %v.i64 = ptrtoint ptr %feat_name174 to i64, !dbg !95
  %field175 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !95
  store i64 %v.i64, ptr %field175, align 8, !dbg !95
  %default_val176 = load i64, ptr %default_val, align 8, !dbg !95
  %field177 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !95
  store i64 %default_val176, ptr %field177, align 8, !dbg !95
  %description178 = load ptr, ptr %description, align 8, !dbg !95
  %v.i64179 = ptrtoint ptr %description178 to i64, !dbg !95
  %field180 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !95
  store i64 %v.i64179, ptr %field180, align 8, !dbg !95
  %requires181 = load i64, ptr %requires, align 8, !dbg !95
  %field182 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !95
  store i64 %requires181, ptr %field182, align 8, !dbg !95
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !95
  ret i64 %struct.i64, !dbg !95

and.rhs:                                          ; preds = %while.cond
  %self15 = load i64, ptr %self, align 8, !dbg !93
  %call16 = call i64 @Parser.at_end(i64 %self15), !dbg !93
  %not.cmp = icmp eq i64 %call16, 0, !dbg !93
  %not = zext i1 %not.cmp to i64, !dbg !93
  %and.r = trunc i64 %not to i1, !dbg !93
  br label %and.merge, !dbg !93

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not, %and.rhs ], !dbg !93
  %cond17 = trunc i64 %and to i1, !dbg !93
  br i1 %cond17, label %while.body, label %while.end, !dbg !93

then24:                                           ; preds = %while.body
  br label %while.end, !dbg !96

else25:                                           ; preds = %while.body
  br label %merge26, !dbg !96

merge26:                                          ; preds = %else25, %post.break
  %ifval27 = phi i64 [ 0, %post.break ], [ 0, %else25 ], !dbg !96
  %self28 = load i64, ptr %self, align 8, !dbg !96
  %etag29 = call i64 @TokenKind.Ident(), !dbg !96
  %call30 = call i64 @Parser.check(i64 %self28, i64 %etag29), !dbg !96
  %not.cmp31 = icmp eq i64 %call30, 0, !dbg !96
  %not32 = zext i1 %not.cmp31 to i64, !dbg !96
  %cond33 = trunc i64 %not32 to i1, !dbg !96
  br i1 %cond33, label %then34, label %else35, !dbg !96

post.break:                                       ; No predecessors!
  br label %merge26, !dbg !96

then34:                                           ; preds = %merge26
  %self37 = load i64, ptr %self, align 8, !dbg !96
  %self38 = load i64, ptr %self, align 8, !dbg !96
  %call39 = call i64 @Parser.cur_pos(i64 %self38), !dbg !96
  %call40 = call i64 @Parser.error(i64 %self37, i64 %call39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !96
  br label %while.end, !dbg !97

else35:                                           ; preds = %merge26
  br label %merge36, !dbg !97

merge36:                                          ; preds = %else35, %post.break41
  %ifval42 = phi i64 [ 0, %post.break41 ], [ 0, %else35 ], !dbg !97
  %self43 = load i64, ptr %self, align 8, !dbg !98
  %call44 = call i64 @Parser.advance_lexeme(i64 %self43), !dbg !98
  %key = alloca i64, align 8, !dbg !98
  store i64 %call44, ptr %key, align 8, !dbg !98
    #dbg_declare(ptr %key, !83, !DIExpression(), !99)
  %self45 = load i64, ptr %self, align 8, !dbg !98
  %etag46 = call i64 @TokenKind.Assign(), !dbg !98
  %call47 = call i64 @Parser.expect(i64 %self45, i64 %etag46), !dbg !98
  %a.ptr48 = inttoptr i64 %call44 to ptr, !dbg !98
  %call49 = call i64 @str_eq(ptr %a.ptr48, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr)), !dbg !98
  %eq = icmp eq i64 %call49, 1, !dbg !98
  %eq.i64 = zext i1 %eq to i64, !dbg !98
  %cond50 = trunc i64 %eq.i64 to i1, !dbg !98
  br i1 %cond50, label %then51, label %else52, !dbg !98

post.break41:                                     ; No predecessors!
  br label %merge36, !dbg !97

then51:                                           ; preds = %merge36
  %self54 = load i64, ptr %self, align 8, !dbg !98
  %etag55 = call i64 @TokenKind.KwTrue(), !dbg !98
  %call56 = call i64 @Parser.check(i64 %self54, i64 %etag55), !dbg !98
  %cond57 = trunc i64 %call56 to i1, !dbg !98
  br i1 %cond57, label %then58, label %else59, !dbg !98

else52:                                           ; preds = %merge36
  %a.ptr78 = inttoptr i64 %call44 to ptr, !dbg !100
  %call79 = call i64 @str_eq(ptr %a.ptr78, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr)), !dbg !100
  %eq80 = icmp eq i64 %call79, 1, !dbg !100
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !100
  %cond82 = trunc i64 %eq.i6481 to i1, !dbg !100
  br i1 %cond82, label %then83, label %else84, !dbg !100

merge53:                                          ; preds = %merge85, %merge60
  %ifval169 = phi i64 [ %ifval77, %merge60 ], [ %ifval168, %merge85 ], !dbg !94
  br label %while.cond, !dbg !94

then58:                                           ; preds = %then51
  store i64 1, ptr %default_val, align 8, !dbg !101
  %self61 = load i64, ptr %self, align 8, !dbg !101
  %call62 = call i64 @Parser.advance(i64 %self61), !dbg !101
  br label %merge60, !dbg !101

else59:                                           ; preds = %then51
  %self63 = load i64, ptr %self, align 8, !dbg !101
  %etag64 = call i64 @TokenKind.KwFalse(), !dbg !101
  %call65 = call i64 @Parser.check(i64 %self63, i64 %etag64), !dbg !101
  %cond66 = trunc i64 %call65 to i1, !dbg !101
  br i1 %cond66, label %then67, label %else68, !dbg !101

merge60:                                          ; preds = %merge69, %then58
  %ifval77 = phi i64 [ %call62, %then58 ], [ %ifval76, %merge69 ], !dbg !100
  br label %merge53, !dbg !100

then67:                                           ; preds = %else59
  store i64 0, ptr %default_val, align 8, !dbg !100
  %self70 = load i64, ptr %self, align 8, !dbg !100
  %call71 = call i64 @Parser.advance(i64 %self70), !dbg !100
  br label %merge69, !dbg !100

else68:                                           ; preds = %else59
  %self72 = load i64, ptr %self, align 8, !dbg !100
  %self73 = load i64, ptr %self, align 8, !dbg !100
  %call74 = call i64 @Parser.cur_pos(i64 %self73), !dbg !100
  %call75 = call i64 @Parser.error(i64 %self72, i64 %call74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !100
  br label %merge69, !dbg !100

merge69:                                          ; preds = %else68, %then67
  %ifval76 = phi i64 [ %call71, %then67 ], [ %call75, %else68 ], !dbg !100
  br label %merge60, !dbg !100

then83:                                           ; preds = %else52
  %self86 = load i64, ptr %self, align 8, !dbg !100
  %etag87 = call i64 @TokenKind.StringLit(), !dbg !100
  %call88 = call i64 @Parser.check(i64 %self86, i64 %etag87), !dbg !100
  %cond89 = trunc i64 %call88 to i1, !dbg !100
  br i1 %cond89, label %then90, label %else91, !dbg !100

else84:                                           ; preds = %else52
  %a.ptr102 = inttoptr i64 %call44 to ptr, !dbg !102
  %call103 = call i64 @str_eq(ptr %a.ptr102, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr)), !dbg !102
  %eq104 = icmp eq i64 %call103, 1, !dbg !102
  %eq.i64105 = zext i1 %eq104 to i64, !dbg !102
  %cond106 = trunc i64 %eq.i64105 to i1, !dbg !102
  br i1 %cond106, label %then107, label %else108, !dbg !102

merge85:                                          ; preds = %merge109, %merge92
  %ifval168 = phi i64 [ %ifval101, %merge92 ], [ %ifval167, %merge109 ], !dbg !94
  br label %merge53, !dbg !94

then90:                                           ; preds = %then83
  %self93 = load i64, ptr %self, align 8, !dbg !102
  %a.ptr94 = inttoptr i64 %self93 to ptr, !dbg !102
  %call95 = call ptr @Parser.parse_string_content(ptr %a.ptr94), !dbg !102
  %r.nat96 = ptrtoint ptr %call95 to i64, !dbg !102
  store i64 %r.nat96, ptr %description, align 8, !dbg !102
  br label %merge92, !dbg !102

else91:                                           ; preds = %then83
  %self97 = load i64, ptr %self, align 8, !dbg !102
  %self98 = load i64, ptr %self, align 8, !dbg !102
  %call99 = call i64 @Parser.cur_pos(i64 %self98), !dbg !102
  %call100 = call i64 @Parser.error(i64 %self97, i64 %call99, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !102
  br label %merge92, !dbg !102

merge92:                                          ; preds = %else91, %then90
  %ifval101 = phi i64 [ %r.nat96, %then90 ], [ %call100, %else91 ], !dbg !102
  br label %merge85, !dbg !102

then107:                                          ; preds = %else84
  %self110 = load i64, ptr %self, align 8, !dbg !102
  %etag111 = call i64 @TokenKind.LBracket(), !dbg !102
  %call112 = call i64 @Parser.expect(i64 %self110, i64 %etag111), !dbg !102
  br label %while.cond113, !dbg !103

else108:                                          ; preds = %else84
  %self163 = load i64, ptr %self, align 8, !dbg !94
  %self164 = load i64, ptr %self, align 8, !dbg !94
  %call165 = call i64 @Parser.cur_pos(i64 %self164), !dbg !94
  %istr = call ptr @__vela_i64_to_string(i64 %call44), !dbg !94
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !94
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !94
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !94
  %call166 = call i64 @Parser.error(i64 %self163, i64 %call165, i64 %concat.i64), !dbg !94
  br label %merge109, !dbg !94

merge109:                                         ; preds = %else108, %while.end115
  %ifval167 = phi i64 [ %call162, %while.end115 ], [ %call166, %else108 ], !dbg !94
  br label %merge85, !dbg !94

while.cond113:                                    ; preds = %merge156, %then107
  %self116 = load i64, ptr %self, align 8, !dbg !103
  %etag117 = call i64 @TokenKind.RBracket(), !dbg !103
  %call118 = call i64 @Parser.check(i64 %self116, i64 %etag117), !dbg !103
  %not.cmp119 = icmp eq i64 %call118, 0, !dbg !103
  %not120 = zext i1 %not.cmp119 to i64, !dbg !103
  %and.l121 = trunc i64 %not120 to i1, !dbg !103
  br i1 %and.l121, label %and.rhs122, label %and.merge123, !dbg !103

while.body114:                                    ; preds = %and.merge123
  %self131 = load i64, ptr %self, align 8, !dbg !103
  %etag132 = call i64 @TokenKind.StringLit(), !dbg !103
  %call133 = call i64 @Parser.check(i64 %self131, i64 %etag132), !dbg !103
  %cond134 = trunc i64 %call133 to i1, !dbg !103
  br i1 %cond134, label %then135, label %else136, !dbg !103

while.end115:                                     ; preds = %else136, %and.merge123
  %self160 = load i64, ptr %self, align 8, !dbg !94
  %etag161 = call i64 @TokenKind.RBracket(), !dbg !94
  %call162 = call i64 @Parser.expect(i64 %self160, i64 %etag161), !dbg !94
  br label %merge109, !dbg !94

and.rhs122:                                       ; preds = %while.cond113
  %self124 = load i64, ptr %self, align 8, !dbg !103
  %call125 = call i64 @Parser.at_end(i64 %self124), !dbg !103
  %not.cmp126 = icmp eq i64 %call125, 0, !dbg !103
  %not127 = zext i1 %not.cmp126 to i64, !dbg !103
  %and.r128 = trunc i64 %not127 to i1, !dbg !103
  br label %and.merge123, !dbg !103

and.merge123:                                     ; preds = %and.rhs122, %while.cond113
  %and129 = phi i64 [ 0, %while.cond113 ], [ %not127, %and.rhs122 ], !dbg !103
  %cond130 = trunc i64 %and129 to i1, !dbg !103
  br i1 %cond130, label %while.body114, label %while.end115, !dbg !103

then135:                                          ; preds = %while.body114
  %requires138 = load i64, ptr %requires, align 8, !dbg !103
  %self139 = load i64, ptr %self, align 8, !dbg !103
  %a.ptr140 = inttoptr i64 %self139 to ptr, !dbg !103
  %call141 = call ptr @Parser.parse_string_content(ptr %a.ptr140), !dbg !103
  %r.nat142 = ptrtoint ptr %call141 to i64, !dbg !103
  %call143 = call i64 @List.push(i64 %requires138, i64 %r.nat142), !dbg !103
  br label %merge137, !dbg !103

else136:                                          ; preds = %while.body114
  %self144 = load i64, ptr %self, align 8, !dbg !103
  %self145 = load i64, ptr %self, align 8, !dbg !103
  %call146 = call i64 @Parser.cur_pos(i64 %self145), !dbg !103
  %call147 = call i64 @Parser.error(i64 %self144, i64 %call146, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !103
  br label %while.end115, !dbg !94

merge137:                                         ; preds = %post.break148, %then135
  %ifval149 = phi i64 [ %call143, %then135 ], [ 0, %post.break148 ], !dbg !94
  %self150 = load i64, ptr %self, align 8, !dbg !94
  %etag151 = call i64 @TokenKind.Comma(), !dbg !94
  %call152 = call i64 @Parser.check(i64 %self150, i64 %etag151), !dbg !94
  %cond153 = trunc i64 %call152 to i1, !dbg !94
  br i1 %cond153, label %then154, label %else155, !dbg !94

post.break148:                                    ; No predecessors!
  br label %merge137, !dbg !94

then154:                                          ; preds = %merge137
  %self157 = load i64, ptr %self, align 8, !dbg !94
  %call158 = call i64 @Parser.advance(i64 %self157), !dbg !94
  br label %merge156, !dbg !94

else155:                                          ; preds = %merge137
  br label %merge156, !dbg !94

merge156:                                         ; preds = %else155, %then154
  %ifval159 = phi i64 [ %call158, %then154 ], [ 0, %else155 ], !dbg !94
  br label %while.cond113, !dbg !94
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

define i64 @Parser.parse_fn_decl(ptr %0, i1 %1, ptr %2) !dbg !104 {
entry:
  %self = alloca ptr, align 8, !dbg !95
  store ptr %0, ptr %self, align 8, !dbg !95
  %is_pub = alloca i64, align 8, !dbg !95
  %p.nat = zext i1 %1 to i64, !dbg !95
  store i64 %p.nat, ptr %is_pub, align 8, !dbg !95
  %effect = alloca i64, align 8, !dbg !95
  store ptr %2, ptr %effect, align 8, !dbg !95
  %self1 = load i64, ptr %self, align 8, !dbg !117
  %etag = call i64 @TokenKind.KwFn(), !dbg !117
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !117
  %fn_pos = alloca i64, align 8, !dbg !117
  store i64 %call, ptr %fn_pos, align 8, !dbg !117
    #dbg_declare(ptr %fn_pos, !106, !DIExpression(), !118)
  %name = alloca ptr, align 8, !dbg !119
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !119
    #dbg_declare(ptr %name, !107, !DIExpression(), !120)
  %self2 = load i64, ptr %self, align 8, !dbg !119
  %etag3 = call i64 @TokenKind.Ident(), !dbg !119
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !119
  %cond = trunc i64 %call4 to i1, !dbg !119
  br i1 %cond, label %then, label %else, !dbg !119

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !121
  %call6 = call i64 @Parser.advance_lexeme(i64 %self5), !dbg !121
  store i64 %call6, ptr %name, align 8, !dbg !121
  br label %merge, !dbg !121

else:                                             ; preds = %entry
  %self7 = load i64, ptr %self, align 8, !dbg !121
  %self8 = load i64, ptr %self, align 8, !dbg !121
  %call9 = call i64 @Parser.cur_pos(i64 %self8), !dbg !121
  %call10 = call i64 @Parser.error(i64 %self7, i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !121
  br label %merge, !dbg !121

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ %call10, %else ], !dbg !121
  %self11 = load i64, ptr %self, align 8, !dbg !122
  %call12 = call i64 @Parser.parse_type_params(i64 %self11), !dbg !122
  %type_params = alloca i64, align 8, !dbg !122
  store i64 %call12, ptr %type_params, align 8, !dbg !122
    #dbg_declare(ptr %type_params, !108, !DIExpression(), !123)
  %params = alloca i64, align 8, !dbg !124
  %call13 = call i64 @List.new(), !dbg !124
  store i64 %call13, ptr %params, align 8, !dbg !124
    #dbg_declare(ptr %params, !109, !DIExpression(), !125)
  %self14 = load i64, ptr %self, align 8, !dbg !124
  %etag15 = call i64 @TokenKind.LParen(), !dbg !124
  %call16 = call i64 @Parser.check(i64 %self14, i64 %etag15), !dbg !124
  %cond17 = trunc i64 %call16 to i1, !dbg !124
  br i1 %cond17, label %then18, label %else19, !dbg !124

then18:                                           ; preds = %merge
  %self21 = load i64, ptr %self, align 8, !dbg !124
  %call22 = call i64 @Parser.advance(i64 %self21), !dbg !124
  %self23 = load i64, ptr %self, align 8, !dbg !126
  %call24 = call i64 @Parser.parse_params(i64 %self23), !dbg !126
  store i64 %call24, ptr %params, align 8, !dbg !126
  br label %merge20, !dbg !126

else19:                                           ; preds = %merge
  %self25 = load i64, ptr %self, align 8, !dbg !126
  %self26 = load i64, ptr %self, align 8, !dbg !126
  %call27 = call i64 @Parser.cur_pos(i64 %self26), !dbg !126
  %call28 = call i64 @Parser.error(i64 %self25, i64 %call27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !126
  %open_steps = alloca i64, align 8, !dbg !127
  store i64 0, ptr %open_steps, align 8, !dbg !127
    #dbg_declare(ptr %open_steps, !110, !DIExpression(), !128)
  br label %while.cond, !dbg !129

merge20:                                          ; preds = %merge81, %then18
  %ifval87 = phi i64 [ %call24, %then18 ], [ %ifval86, %merge81 ], !dbg !130
  %self88 = load i64, ptr %self, align 8, !dbg !130
  %etag89 = call i64 @TokenKind.RParen(), !dbg !130
  %call90 = call i64 @Parser.check(i64 %self88, i64 %etag89), !dbg !130
  %cond91 = trunc i64 %call90 to i1, !dbg !130
  br i1 %cond91, label %then92, label %else93, !dbg !130

while.cond:                                       ; preds = %while.body, %else19
  %self29 = load i64, ptr %self, align 8, !dbg !129
  %call30 = call i64 @Parser.at_end(i64 %self29), !dbg !129
  %not.cmp = icmp eq i64 %call30, 0, !dbg !129
  %not = zext i1 %not.cmp to i64, !dbg !129
  %and.l = trunc i64 %not to i1, !dbg !129
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !129

while.body:                                       ; preds = %and.merge68
  %self73 = load i64, ptr %self, align 8, !dbg !129
  %call74 = call i64 @Parser.advance(i64 %self73), !dbg !129
  %cur = load i64, ptr %open_steps, align 8, !dbg !131
  %addaug = add i64 %cur, 1, !dbg !131
  store i64 %addaug, ptr %open_steps, align 8, !dbg !131
  br label %while.cond, !dbg !131

while.end:                                        ; preds = %and.merge68
  %self75 = load i64, ptr %self, align 8, !dbg !131
  %etag76 = call i64 @TokenKind.LParen(), !dbg !131
  %call77 = call i64 @Parser.check(i64 %self75, i64 %etag76), !dbg !131
  %cond78 = trunc i64 %call77 to i1, !dbg !131
  br i1 %cond78, label %then79, label %else80, !dbg !131

and.rhs:                                          ; preds = %while.cond
  %self31 = load i64, ptr %self, align 8, !dbg !129
  %etag32 = call i64 @TokenKind.LParen(), !dbg !129
  %call33 = call i64 @Parser.check(i64 %self31, i64 %etag32), !dbg !129
  %not.cmp34 = icmp eq i64 %call33, 0, !dbg !129
  %not35 = zext i1 %not.cmp34 to i64, !dbg !129
  %and.r = trunc i64 %not35 to i1, !dbg !129
  br label %and.merge, !dbg !129

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not35, %and.rhs ], !dbg !129
  %and.l36 = trunc i64 %and to i1, !dbg !129
  br i1 %and.l36, label %and.rhs37, label %and.merge38, !dbg !129

and.rhs37:                                        ; preds = %and.merge
  %self39 = load i64, ptr %self, align 8, !dbg !129
  %etag40 = call i64 @TokenKind.LBrace(), !dbg !129
  %call41 = call i64 @Parser.check(i64 %self39, i64 %etag40), !dbg !129
  %not.cmp42 = icmp eq i64 %call41, 0, !dbg !129
  %not43 = zext i1 %not.cmp42 to i64, !dbg !129
  %and.r44 = trunc i64 %not43 to i1, !dbg !129
  br label %and.merge38, !dbg !129

and.merge38:                                      ; preds = %and.rhs37, %and.merge
  %and45 = phi i64 [ 0, %and.merge ], [ %not43, %and.rhs37 ], !dbg !129
  %and.l46 = trunc i64 %and45 to i1, !dbg !129
  br i1 %and.l46, label %and.rhs47, label %and.merge48, !dbg !129

and.rhs47:                                        ; preds = %and.merge38
  %self49 = load i64, ptr %self, align 8, !dbg !129
  %etag50 = call i64 @TokenKind.Newline(), !dbg !129
  %call51 = call i64 @Parser.check(i64 %self49, i64 %etag50), !dbg !129
  %not.cmp52 = icmp eq i64 %call51, 0, !dbg !129
  %not53 = zext i1 %not.cmp52 to i64, !dbg !129
  %and.r54 = trunc i64 %not53 to i1, !dbg !129
  br label %and.merge48, !dbg !129

and.merge48:                                      ; preds = %and.rhs47, %and.merge38
  %and55 = phi i64 [ 0, %and.merge38 ], [ %not53, %and.rhs47 ], !dbg !129
  %and.l56 = trunc i64 %and55 to i1, !dbg !129
  br i1 %and.l56, label %and.rhs57, label %and.merge58, !dbg !129

and.rhs57:                                        ; preds = %and.merge48
  %self59 = load i64, ptr %self, align 8, !dbg !129
  %etag60 = call i64 @TokenKind.KwWhere(), !dbg !129
  %call61 = call i64 @Parser.check(i64 %self59, i64 %etag60), !dbg !129
  %not.cmp62 = icmp eq i64 %call61, 0, !dbg !129
  %not63 = zext i1 %not.cmp62 to i64, !dbg !129
  %and.r64 = trunc i64 %not63 to i1, !dbg !129
  br label %and.merge58, !dbg !129

and.merge58:                                      ; preds = %and.rhs57, %and.merge48
  %and65 = phi i64 [ 0, %and.merge48 ], [ %not63, %and.rhs57 ], !dbg !129
  %and.l66 = trunc i64 %and65 to i1, !dbg !129
  br i1 %and.l66, label %and.rhs67, label %and.merge68, !dbg !129

and.rhs67:                                        ; preds = %and.merge58
  %open_steps69 = load i64, ptr %open_steps, align 8, !dbg !129
  %lt = icmp slt i64 %open_steps69, 512, !dbg !129
  %lt.i64 = zext i1 %lt to i64, !dbg !129
  %and.r70 = trunc i64 %lt.i64 to i1, !dbg !129
  br label %and.merge68, !dbg !129

and.merge68:                                      ; preds = %and.rhs67, %and.merge58
  %and71 = phi i64 [ 0, %and.merge58 ], [ %lt.i64, %and.rhs67 ], !dbg !129
  %cond72 = trunc i64 %and71 to i1, !dbg !129
  br i1 %cond72, label %while.body, label %while.end, !dbg !129

then79:                                           ; preds = %while.end
  %self82 = load i64, ptr %self, align 8, !dbg !131
  %call83 = call i64 @Parser.advance(i64 %self82), !dbg !131
  %self84 = load i64, ptr %self, align 8, !dbg !130
  %call85 = call i64 @Parser.parse_params(i64 %self84), !dbg !130
  store i64 %call85, ptr %params, align 8, !dbg !130
  br label %merge81, !dbg !130

else80:                                           ; preds = %while.end
  br label %merge81, !dbg !130

merge81:                                          ; preds = %else80, %then79
  %ifval86 = phi i64 [ %call85, %then79 ], [ 0, %else80 ], !dbg !130
  br label %merge20, !dbg !130

then92:                                           ; preds = %merge20
  %self95 = load i64, ptr %self, align 8, !dbg !130
  %call96 = call i64 @Parser.advance(i64 %self95), !dbg !130
  br label %merge94, !dbg !130

else93:                                           ; preds = %merge20
  %self97 = load i64, ptr %self, align 8, !dbg !130
  %call98 = call i64 @Parser.at_end(i64 %self97), !dbg !130
  %not.cmp99 = icmp eq i64 %call98, 0, !dbg !130
  %not100 = zext i1 %not.cmp99 to i64, !dbg !130
  %and.l101 = trunc i64 %not100 to i1, !dbg !130
  br i1 %and.l101, label %and.rhs102, label %and.merge103, !dbg !130

merge94:                                          ; preds = %merge134, %then92
  %ifval210 = phi i64 [ %call96, %then92 ], [ %ifval209, %merge134 ], !dbg !132
  %ret_type = alloca i64, align 8, !dbg !133
  %etag211 = call i64 @Option.None(), !dbg !133
  store i64 %etag211, ptr %ret_type, align 8, !dbg !133
    #dbg_declare(ptr %ret_type, !112, !DIExpression(), !134)
  %self212 = load i64, ptr %self, align 8, !dbg !133
  %etag213 = call i64 @TokenKind.LBrace(), !dbg !133
  %call214 = call i64 @Parser.check(i64 %self212, i64 %etag213), !dbg !133
  %not.cmp215 = icmp eq i64 %call214, 0, !dbg !133
  %not216 = zext i1 %not.cmp215 to i64, !dbg !133
  %and.l217 = trunc i64 %not216 to i1, !dbg !133
  br i1 %and.l217, label %and.rhs218, label %and.merge219, !dbg !133

and.rhs102:                                       ; preds = %else93
  %self104 = load i64, ptr %self, align 8, !dbg !130
  %etag105 = call i64 @TokenKind.LBrace(), !dbg !130
  %call106 = call i64 @Parser.check(i64 %self104, i64 %etag105), !dbg !130
  %not.cmp107 = icmp eq i64 %call106, 0, !dbg !130
  %not108 = zext i1 %not.cmp107 to i64, !dbg !130
  %and.r109 = trunc i64 %not108 to i1, !dbg !130
  br label %and.merge103, !dbg !130

and.merge103:                                     ; preds = %and.rhs102, %else93
  %and110 = phi i64 [ 0, %else93 ], [ %not108, %and.rhs102 ], !dbg !130
  %and.l111 = trunc i64 %and110 to i1, !dbg !130
  br i1 %and.l111, label %and.rhs112, label %and.merge113, !dbg !130

and.rhs112:                                       ; preds = %and.merge103
  %self114 = load i64, ptr %self, align 8, !dbg !130
  %etag115 = call i64 @TokenKind.Newline(), !dbg !130
  %call116 = call i64 @Parser.check(i64 %self114, i64 %etag115), !dbg !130
  %not.cmp117 = icmp eq i64 %call116, 0, !dbg !130
  %not118 = zext i1 %not.cmp117 to i64, !dbg !130
  %and.r119 = trunc i64 %not118 to i1, !dbg !130
  br label %and.merge113, !dbg !130

and.merge113:                                     ; preds = %and.rhs112, %and.merge103
  %and120 = phi i64 [ 0, %and.merge103 ], [ %not118, %and.rhs112 ], !dbg !130
  %and.l121 = trunc i64 %and120 to i1, !dbg !130
  br i1 %and.l121, label %and.rhs122, label %and.merge123, !dbg !130

and.rhs122:                                       ; preds = %and.merge113
  %self124 = load i64, ptr %self, align 8, !dbg !130
  %etag125 = call i64 @TokenKind.KwWhere(), !dbg !130
  %call126 = call i64 @Parser.check(i64 %self124, i64 %etag125), !dbg !130
  %not.cmp127 = icmp eq i64 %call126, 0, !dbg !130
  %not128 = zext i1 %not.cmp127 to i64, !dbg !130
  %and.r129 = trunc i64 %not128 to i1, !dbg !130
  br label %and.merge123, !dbg !130

and.merge123:                                     ; preds = %and.rhs122, %and.merge113
  %and130 = phi i64 [ 0, %and.merge113 ], [ %not128, %and.rhs122 ], !dbg !130
  %cond131 = trunc i64 %and130 to i1, !dbg !130
  br i1 %cond131, label %then132, label %else133, !dbg !130

then132:                                          ; preds = %and.merge123
  %self135 = load i64, ptr %self, align 8, !dbg !130
  %self136 = load i64, ptr %self, align 8, !dbg !130
  %call137 = call i64 @Parser.cur_pos(i64 %self136), !dbg !130
  %call138 = call i64 @Parser.error(i64 %self135, i64 %call137, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !130
  %close_steps = alloca i64, align 8, !dbg !135
  store i64 0, ptr %close_steps, align 8, !dbg !135
    #dbg_declare(ptr %close_steps, !111, !DIExpression(), !136)
  br label %while.cond139, !dbg !137

else133:                                          ; preds = %and.merge123
  br label %merge134, !dbg !132

merge134:                                         ; preds = %else133, %merge205
  %ifval209 = phi i64 [ %ifval208, %merge205 ], [ 0, %else133 ], !dbg !132
  br label %merge94, !dbg !132

while.cond139:                                    ; preds = %while.body140, %then132
  %self142 = load i64, ptr %self, align 8, !dbg !137
  %call143 = call i64 @Parser.at_end(i64 %self142), !dbg !137
  %not.cmp144 = icmp eq i64 %call143, 0, !dbg !137
  %not145 = zext i1 %not.cmp144 to i64, !dbg !137
  %and.l146 = trunc i64 %not145 to i1, !dbg !137
  br i1 %and.l146, label %and.rhs147, label %and.merge148, !dbg !137

while.body140:                                    ; preds = %and.merge188
  %self195 = load i64, ptr %self, align 8, !dbg !137
  %call196 = call i64 @Parser.advance(i64 %self195), !dbg !137
  %cur197 = load i64, ptr %close_steps, align 8, !dbg !132
  %addaug198 = add i64 %cur197, 1, !dbg !132
  store i64 %addaug198, ptr %close_steps, align 8, !dbg !132
  br label %while.cond139, !dbg !132

while.end141:                                     ; preds = %and.merge188
  %self199 = load i64, ptr %self, align 8, !dbg !132
  %etag200 = call i64 @TokenKind.RParen(), !dbg !132
  %call201 = call i64 @Parser.check(i64 %self199, i64 %etag200), !dbg !132
  %cond202 = trunc i64 %call201 to i1, !dbg !132
  br i1 %cond202, label %then203, label %else204, !dbg !132

and.rhs147:                                       ; preds = %while.cond139
  %self149 = load i64, ptr %self, align 8, !dbg !137
  %etag150 = call i64 @TokenKind.RParen(), !dbg !137
  %call151 = call i64 @Parser.check(i64 %self149, i64 %etag150), !dbg !137
  %not.cmp152 = icmp eq i64 %call151, 0, !dbg !137
  %not153 = zext i1 %not.cmp152 to i64, !dbg !137
  %and.r154 = trunc i64 %not153 to i1, !dbg !137
  br label %and.merge148, !dbg !137

and.merge148:                                     ; preds = %and.rhs147, %while.cond139
  %and155 = phi i64 [ 0, %while.cond139 ], [ %not153, %and.rhs147 ], !dbg !137
  %and.l156 = trunc i64 %and155 to i1, !dbg !137
  br i1 %and.l156, label %and.rhs157, label %and.merge158, !dbg !137

and.rhs157:                                       ; preds = %and.merge148
  %self159 = load i64, ptr %self, align 8, !dbg !137
  %etag160 = call i64 @TokenKind.LBrace(), !dbg !137
  %call161 = call i64 @Parser.check(i64 %self159, i64 %etag160), !dbg !137
  %not.cmp162 = icmp eq i64 %call161, 0, !dbg !137
  %not163 = zext i1 %not.cmp162 to i64, !dbg !137
  %and.r164 = trunc i64 %not163 to i1, !dbg !137
  br label %and.merge158, !dbg !137

and.merge158:                                     ; preds = %and.rhs157, %and.merge148
  %and165 = phi i64 [ 0, %and.merge148 ], [ %not163, %and.rhs157 ], !dbg !137
  %and.l166 = trunc i64 %and165 to i1, !dbg !137
  br i1 %and.l166, label %and.rhs167, label %and.merge168, !dbg !137

and.rhs167:                                       ; preds = %and.merge158
  %self169 = load i64, ptr %self, align 8, !dbg !137
  %etag170 = call i64 @TokenKind.Newline(), !dbg !137
  %call171 = call i64 @Parser.check(i64 %self169, i64 %etag170), !dbg !137
  %not.cmp172 = icmp eq i64 %call171, 0, !dbg !137
  %not173 = zext i1 %not.cmp172 to i64, !dbg !137
  %and.r174 = trunc i64 %not173 to i1, !dbg !137
  br label %and.merge168, !dbg !137

and.merge168:                                     ; preds = %and.rhs167, %and.merge158
  %and175 = phi i64 [ 0, %and.merge158 ], [ %not173, %and.rhs167 ], !dbg !137
  %and.l176 = trunc i64 %and175 to i1, !dbg !137
  br i1 %and.l176, label %and.rhs177, label %and.merge178, !dbg !137

and.rhs177:                                       ; preds = %and.merge168
  %self179 = load i64, ptr %self, align 8, !dbg !137
  %etag180 = call i64 @TokenKind.KwWhere(), !dbg !137
  %call181 = call i64 @Parser.check(i64 %self179, i64 %etag180), !dbg !137
  %not.cmp182 = icmp eq i64 %call181, 0, !dbg !137
  %not183 = zext i1 %not.cmp182 to i64, !dbg !137
  %and.r184 = trunc i64 %not183 to i1, !dbg !137
  br label %and.merge178, !dbg !137

and.merge178:                                     ; preds = %and.rhs177, %and.merge168
  %and185 = phi i64 [ 0, %and.merge168 ], [ %not183, %and.rhs177 ], !dbg !137
  %and.l186 = trunc i64 %and185 to i1, !dbg !137
  br i1 %and.l186, label %and.rhs187, label %and.merge188, !dbg !137

and.rhs187:                                       ; preds = %and.merge178
  %close_steps189 = load i64, ptr %close_steps, align 8, !dbg !137
  %lt190 = icmp slt i64 %close_steps189, 512, !dbg !137
  %lt.i64191 = zext i1 %lt190 to i64, !dbg !137
  %and.r192 = trunc i64 %lt.i64191 to i1, !dbg !137
  br label %and.merge188, !dbg !137

and.merge188:                                     ; preds = %and.rhs187, %and.merge178
  %and193 = phi i64 [ 0, %and.merge178 ], [ %lt.i64191, %and.rhs187 ], !dbg !137
  %cond194 = trunc i64 %and193 to i1, !dbg !137
  br i1 %cond194, label %while.body140, label %while.end141, !dbg !137

then203:                                          ; preds = %while.end141
  %self206 = load i64, ptr %self, align 8, !dbg !132
  %call207 = call i64 @Parser.advance(i64 %self206), !dbg !132
  br label %merge205, !dbg !132

else204:                                          ; preds = %while.end141
  br label %merge205, !dbg !132

merge205:                                         ; preds = %else204, %then203
  %ifval208 = phi i64 [ %call207, %then203 ], [ 0, %else204 ], !dbg !132
  br label %merge134, !dbg !132

and.rhs218:                                       ; preds = %merge94
  %self220 = load i64, ptr %self, align 8, !dbg !133
  %etag221 = call i64 @TokenKind.Newline(), !dbg !133
  %call222 = call i64 @Parser.check(i64 %self220, i64 %etag221), !dbg !133
  %not.cmp223 = icmp eq i64 %call222, 0, !dbg !133
  %not224 = zext i1 %not.cmp223 to i64, !dbg !133
  %and.r225 = trunc i64 %not224 to i1, !dbg !133
  br label %and.merge219, !dbg !133

and.merge219:                                     ; preds = %and.rhs218, %merge94
  %and226 = phi i64 [ 0, %merge94 ], [ %not224, %and.rhs218 ], !dbg !133
  %and.l227 = trunc i64 %and226 to i1, !dbg !133
  br i1 %and.l227, label %and.rhs228, label %and.merge229, !dbg !133

and.rhs228:                                       ; preds = %and.merge219
  %self230 = load i64, ptr %self, align 8, !dbg !133
  %etag231 = call i64 @TokenKind.EOF(), !dbg !133
  %call232 = call i64 @Parser.check(i64 %self230, i64 %etag231), !dbg !133
  %not.cmp233 = icmp eq i64 %call232, 0, !dbg !133
  %not234 = zext i1 %not.cmp233 to i64, !dbg !133
  %and.r235 = trunc i64 %not234 to i1, !dbg !133
  br label %and.merge229, !dbg !133

and.merge229:                                     ; preds = %and.rhs228, %and.merge219
  %and236 = phi i64 [ 0, %and.merge219 ], [ %not234, %and.rhs228 ], !dbg !133
  %and.l237 = trunc i64 %and236 to i1, !dbg !133
  br i1 %and.l237, label %and.rhs238, label %and.merge239, !dbg !133

and.rhs238:                                       ; preds = %and.merge229
  %self240 = load i64, ptr %self, align 8, !dbg !133
  %etag241 = call i64 @TokenKind.KwWhere(), !dbg !133
  %call242 = call i64 @Parser.check(i64 %self240, i64 %etag241), !dbg !133
  %not.cmp243 = icmp eq i64 %call242, 0, !dbg !133
  %not244 = zext i1 %not.cmp243 to i64, !dbg !133
  %and.r245 = trunc i64 %not244 to i1, !dbg !133
  br label %and.merge239, !dbg !133

and.merge239:                                     ; preds = %and.rhs238, %and.merge229
  %and246 = phi i64 [ 0, %and.merge229 ], [ %not244, %and.rhs238 ], !dbg !133
  %cond247 = trunc i64 %and246 to i1, !dbg !133
  br i1 %cond247, label %then248, label %else249, !dbg !133

then248:                                          ; preds = %and.merge239
  %self251 = load i64, ptr %self, align 8, !dbg !133
  %call252 = call i64 @Parser.is_type_start_token(i64 %self251), !dbg !133
  %cond253 = trunc i64 %call252 to i1, !dbg !133
  br i1 %cond253, label %then254, label %else255, !dbg !133

else249:                                          ; preds = %and.merge239
  br label %merge250, !dbg !138

merge250:                                         ; preds = %else249, %merge256
  %ifval284 = phi i64 [ %ifval283, %merge256 ], [ 0, %else249 ], !dbg !138
  %where_clauses = alloca i64, align 8, !dbg !139
  %call285 = call i64 @List.new(), !dbg !139
  store i64 %call285, ptr %where_clauses, align 8, !dbg !139
    #dbg_declare(ptr %where_clauses, !113, !DIExpression(), !140)
  %self286 = load i64, ptr %self, align 8, !dbg !139
  %etag287 = call i64 @TokenKind.KwWhere(), !dbg !139
  %call288 = call i64 @Parser.check(i64 %self286, i64 %etag287), !dbg !139
  %cond289 = trunc i64 %call288 to i1, !dbg !139
  br i1 %cond289, label %then290, label %else291, !dbg !139

then254:                                          ; preds = %then248
  %tag = call i64 @Option.Some(), !dbg !138
  %self257 = load i64, ptr %self, align 8, !dbg !138
  %call258 = call i64 @Parser.parse_type(i64 %self257), !dbg !138
  %shl = shl i64 %call258, 8, !dbg !138
  %enum = or i64 %shl, %tag, !dbg !138
  store i64 %enum, ptr %ret_type, align 8, !dbg !138
  br label %merge256, !dbg !138

else255:                                          ; preds = %then248
  %self259 = load i64, ptr %self, align 8, !dbg !138
  %self260 = load i64, ptr %self, align 8, !dbg !138
  %call261 = call i64 @Parser.cur_pos(i64 %self260), !dbg !138
  %call262 = call i64 @Parser.error(i64 %self259, i64 %call261, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !138
  %self263 = load i64, ptr %self, align 8, !dbg !138
  %call264 = call i64 @Parser.at_end(i64 %self263), !dbg !138
  %not.cmp265 = icmp eq i64 %call264, 0, !dbg !138
  %not266 = zext i1 %not.cmp265 to i64, !dbg !138
  %and.l267 = trunc i64 %not266 to i1, !dbg !138
  br i1 %and.l267, label %and.rhs268, label %and.merge269, !dbg !138

merge256:                                         ; preds = %merge279, %then254
  %ifval283 = phi i64 [ %enum, %then254 ], [ %ifval282, %merge279 ], !dbg !138
  br label %merge250, !dbg !138

and.rhs268:                                       ; preds = %else255
  %self270 = load i64, ptr %self, align 8, !dbg !138
  %call271 = call i64 @Parser.is_decl_start(i64 %self270), !dbg !138
  %not.cmp272 = icmp eq i64 %call271, 0, !dbg !138
  %not273 = zext i1 %not.cmp272 to i64, !dbg !138
  %and.r274 = trunc i64 %not273 to i1, !dbg !138
  br label %and.merge269, !dbg !138

and.merge269:                                     ; preds = %and.rhs268, %else255
  %and275 = phi i64 [ 0, %else255 ], [ %not273, %and.rhs268 ], !dbg !138
  %cond276 = trunc i64 %and275 to i1, !dbg !138
  br i1 %cond276, label %then277, label %else278, !dbg !138

then277:                                          ; preds = %and.merge269
  %self280 = load i64, ptr %self, align 8, !dbg !138
  %call281 = call i64 @Parser.advance(i64 %self280), !dbg !138
  br label %merge279, !dbg !138

else278:                                          ; preds = %and.merge269
  br label %merge279, !dbg !138

merge279:                                         ; preds = %else278, %then277
  %ifval282 = phi i64 [ %call281, %then277 ], [ 0, %else278 ], !dbg !138
  br label %merge256, !dbg !138

then290:                                          ; preds = %merge250
  %self293 = load i64, ptr %self, align 8, !dbg !141
  %call294 = call i64 @Parser.parse_where_clauses(i64 %self293), !dbg !141
  store i64 %call294, ptr %where_clauses, align 8, !dbg !141
  br label %merge292, !dbg !141

else291:                                          ; preds = %merge250
  br label %merge292, !dbg !141

merge292:                                         ; preds = %else291, %then290
  %ifval295 = phi i64 [ %call294, %then290 ], [ 0, %else291 ], !dbg !141
  %self296 = load i64, ptr %self, align 8, !dbg !141
  %call297 = call i64 @Parser.skip_newlines(i64 %self296), !dbg !141
  %has_body = alloca i64, align 8, !dbg !142
  store i64 0, ptr %has_body, align 8, !dbg !142
    #dbg_declare(ptr %has_body, !114, !DIExpression(), !143)
  %body_block = alloca i64, align 8, !dbg !144
  %self298 = load i64, ptr %self, align 8, !dbg !144
  %a.ptr = inttoptr i64 %self298 to ptr, !dbg !144
  %a.ptr299 = inttoptr i64 %call to ptr, !dbg !144
  %call300 = call i64 @Parser.empty_block(ptr %a.ptr, ptr %a.ptr299), !dbg !144
  store i64 %call300, ptr %body_block, align 8, !dbg !144
    #dbg_declare(ptr %body_block, !115, !DIExpression(), !145)
  %body = alloca i64, align 8, !dbg !146
  %etag301 = call i64 @Option.None(), !dbg !146
  store i64 %etag301, ptr %body, align 8, !dbg !146
    #dbg_declare(ptr %body, !116, !DIExpression(), !147)
  %self302 = load i64, ptr %self, align 8, !dbg !146
  %etag303 = call i64 @TokenKind.LBrace(), !dbg !146
  %call304 = call i64 @Parser.check(i64 %self302, i64 %etag303), !dbg !146
  %cond305 = trunc i64 %call304 to i1, !dbg !146
  br i1 %cond305, label %then306, label %else307, !dbg !146

then306:                                          ; preds = %merge292
  %self309 = load i64, ptr %self, align 8, !dbg !148
  %call310 = call i64 @Parser.parse_block(i64 %self309), !dbg !148
  store i64 %call310, ptr %body_block, align 8, !dbg !148
  store i64 1, ptr %has_body, align 8, !dbg !149
  %tag311 = call i64 @Option.Some(), !dbg !150
  %body_block312 = load i64, ptr %body_block, align 8, !dbg !150
  %shl313 = shl i64 %body_block312, 8, !dbg !150
  %enum314 = or i64 %shl313, %tag311, !dbg !150
  store i64 %enum314, ptr %body, align 8, !dbg !150
  br label %merge308, !dbg !150

else307:                                          ; preds = %merge292
  br label %merge308, !dbg !150

merge308:                                         ; preds = %else307, %then306
  %ifval315 = phi i64 [ %enum314, %then306 ], [ 0, %else307 ], !dbg !150
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !151
  %is_pub316 = load i64, ptr %is_pub, align 8, !dbg !151
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !151
  store i64 %is_pub316, ptr %field, align 8, !dbg !151
  %field317 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !151
  store i64 %call, ptr %field317, align 8, !dbg !151
  %name318 = load ptr, ptr %name, align 8, !dbg !151
  %v.i64 = ptrtoint ptr %name318 to i64, !dbg !151
  %field319 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !151
  store i64 %v.i64, ptr %field319, align 8, !dbg !151
  %field320 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !151
  store i64 %call12, ptr %field320, align 8, !dbg !151
  %params321 = load i64, ptr %params, align 8, !dbg !151
  %field322 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !151
  store i64 %params321, ptr %field322, align 8, !dbg !151
  %ret_type323 = load i64, ptr %ret_type, align 8, !dbg !151
  %field324 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !151
  store i64 %ret_type323, ptr %field324, align 8, !dbg !151
  %where_clauses325 = load i64, ptr %where_clauses, align 8, !dbg !151
  %field326 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !151
  store i64 %where_clauses325, ptr %field326, align 8, !dbg !151
  %has_body327 = load i64, ptr %has_body, align 8, !dbg !151
  %field328 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !151
  store i64 %has_body327, ptr %field328, align 8, !dbg !151
  %body_block329 = load i64, ptr %body_block, align 8, !dbg !151
  %field330 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !151
  store i64 %body_block329, ptr %field330, align 8, !dbg !151
  %body331 = load i64, ptr %body, align 8, !dbg !151
  %field332 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !151
  store i64 %body331, ptr %field332, align 8, !dbg !151
  %effect333 = load i64, ptr %effect, align 8, !dbg !151
  %field334 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !151
  store i64 %effect333, ptr %field334, align 8, !dbg !151
  %self335 = load i64, ptr %self, align 8, !dbg !151
  %a.ptr336 = inttoptr i64 %self335 to ptr, !dbg !151
  %call337 = call ptr @Parser.consume_annotations(ptr %a.ptr336), !dbg !151
  %r.nat = ptrtoint ptr %call337 to i64, !dbg !151
  %field338 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !151
  store i64 %r.nat, ptr %field338, align 8, !dbg !151
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !151
  ret i64 %struct.i64, !dbg !151
}

declare i64 @TokenKind.KwStruct()

define void @Parser.warn_unsupported_annotations(ptr %0, ptr %1) !dbg !152 {
entry:
  %self = alloca ptr, align 8, !dbg !153
  store ptr %0, ptr %self, align 8, !dbg !153
  %kind = alloca ptr, align 8, !dbg !153
  store ptr %1, ptr %kind, align 8, !dbg !153
  %self1 = load i64, ptr %self, align 8, !dbg !153
  %xm.ptr = inttoptr i64 %self1 to ptr, !dbg !153
  %fget = call i64 @Parser.__field_get_pending_annotations(ptr %xm.ptr), !dbg !153
  %call = call i64 @List.len(i64 %fget), !dbg !153
  %gt = icmp sgt i64 %call, 0, !dbg !153
  %gt.i64 = zext i1 %gt to i64, !dbg !153
  %cond = trunc i64 %gt.i64 to i1, !dbg !153
  br i1 %cond, label %then, label %else, !dbg !153

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !153
  %self3 = load i64, ptr %self, align 8, !dbg !153
  %call4 = call i64 @Parser.cur_pos(i64 %self3), !dbg !153
  %call5 = call i64 @Parser.error(i64 %self2, i64 %call4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !153
  %call6 = call i64 @List.new(), !dbg !157
  %self7 = load i64, ptr %self, align 8, !dbg !157
  %fset = call i64 @Parser.__field_set_pending_annotations(i64 %self7, i64 %call6), !dbg !157
  br label %merge, !dbg !157

else:                                             ; preds = %entry
  br label %merge, !dbg !157

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ 0, %else ], !dbg !157
  ret void, !dbg !157
}

declare i64 @Decl.Struct(i64)

define i64 @Parser.parse_struct_decl(ptr %0, i1 %1) !dbg !158 {
entry:
  %self = alloca ptr, align 8, !dbg !157
  store ptr %0, ptr %self, align 8, !dbg !157
  %is_pub = alloca i64, align 8, !dbg !157
  %p.nat = zext i1 %1 to i64, !dbg !157
  store i64 %p.nat, ptr %is_pub, align 8, !dbg !157
  %self1 = load i64, ptr %self, align 8, !dbg !175
  %etag = call i64 @TokenKind.KwStruct(), !dbg !175
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !175
  %struct_pos = alloca i64, align 8, !dbg !175
  store i64 %call, ptr %struct_pos, align 8, !dbg !175
    #dbg_declare(ptr %struct_pos, !160, !DIExpression(), !176)
  %name = alloca ptr, align 8, !dbg !177
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !177
    #dbg_declare(ptr %name, !161, !DIExpression(), !178)
  %self2 = load i64, ptr %self, align 8, !dbg !177
  %etag3 = call i64 @TokenKind.Ident(), !dbg !177
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !177
  %cond = trunc i64 %call4 to i1, !dbg !177
  br i1 %cond, label %then, label %else, !dbg !177

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !179
  %call6 = call i64 @Parser.advance_lexeme(i64 %self5), !dbg !179
  store i64 %call6, ptr %name, align 8, !dbg !179
  br label %merge, !dbg !179

else:                                             ; preds = %entry
  %self7 = load i64, ptr %self, align 8, !dbg !179
  %self8 = load i64, ptr %self, align 8, !dbg !179
  %call9 = call i64 @Parser.cur_pos(i64 %self8), !dbg !179
  %call10 = call i64 @Parser.error(i64 %self7, i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !179
  br label %merge, !dbg !179

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ %call10, %else ], !dbg !179
  %self11 = load i64, ptr %self, align 8, !dbg !180
  %call12 = call i64 @Parser.parse_type_params(i64 %self11), !dbg !180
  %type_params = alloca i64, align 8, !dbg !180
  store i64 %call12, ptr %type_params, align 8, !dbg !180
    #dbg_declare(ptr %type_params, !162, !DIExpression(), !181)
  %self13 = load i64, ptr %self, align 8, !dbg !180
  %call14 = call i64 @Parser.skip_newlines(i64 %self13), !dbg !180
  %self15 = load i64, ptr %self, align 8, !dbg !180
  %etag16 = call i64 @TokenKind.LBrace(), !dbg !180
  %call17 = call i64 @Parser.expect(i64 %self15, i64 %etag16), !dbg !180
  %self18 = load i64, ptr %self, align 8, !dbg !180
  %call19 = call i64 @Parser.skip_newlines(i64 %self18), !dbg !180
  %fields = alloca i64, align 8, !dbg !182
  %call20 = call i64 @List.new(), !dbg !182
  store i64 %call20, ptr %fields, align 8, !dbg !182
    #dbg_declare(ptr %fields, !163, !DIExpression(), !183)
  %methods = alloca i64, align 8, !dbg !184
  %call21 = call i64 @List.new(), !dbg !184
  store i64 %call21, ptr %methods, align 8, !dbg !184
    #dbg_declare(ptr %methods, !164, !DIExpression(), !185)
  %embeds = alloca i64, align 8, !dbg !186
  %call22 = call i64 @List.new(), !dbg !186
  store i64 %call22, ptr %embeds, align 8, !dbg !186
    #dbg_declare(ptr %embeds, !165, !DIExpression(), !187)
  %rb = alloca i64, align 8, !dbg !188
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !188
    #dbg_declare(ptr %rb, !166, !DIExpression(), !189)
  %steps = alloca i64, align 8, !dbg !190
  store i64 0, ptr %steps, align 8, !dbg !190
    #dbg_declare(ptr %steps, !167, !DIExpression(), !191)
  br label %while.cond, !dbg !192

while.cond:                                       ; preds = %merge294, %merge
  %self23 = load i64, ptr %self, align 8, !dbg !192
  %call24 = call i64 @Parser.at_end(i64 %self23), !dbg !192
  %not.cmp = icmp eq i64 %call24, 0, !dbg !192
  %not = zext i1 %not.cmp to i64, !dbg !192
  %cond25 = trunc i64 %not to i1, !dbg !192
  br i1 %cond25, label %while.body, label %while.end, !dbg !192

while.body:                                       ; preds = %while.cond
  %steps26 = load i64, ptr %steps, align 8, !dbg !192
  %ge = icmp sge i64 %steps26, 4096, !dbg !192
  %ge.i64 = zext i1 %ge to i64, !dbg !192
  %cond27 = trunc i64 %ge.i64 to i1, !dbg !192
  br i1 %cond27, label %then28, label %else29, !dbg !192

while.end:                                        ; preds = %then92, %then42, %then28, %while.cond
  %self311 = load i64, ptr %self, align 8, !dbg !193
  %etag312 = call i64 @TokenKind.RBrace(), !dbg !193
  %call313 = call i64 @Parser.check(i64 %self311, i64 %etag312), !dbg !193
  %cond314 = trunc i64 %call313 to i1, !dbg !193
  br i1 %cond314, label %then315, label %else316, !dbg !193

then28:                                           ; preds = %while.body
  %self31 = load i64, ptr %self, align 8, !dbg !192
  %self32 = load i64, ptr %self, align 8, !dbg !192
  %call33 = call i64 @Parser.cur_pos(i64 %self32), !dbg !192
  %call34 = call i64 @Parser.error(i64 %self31, i64 %call33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !192
  br label %while.end, !dbg !194

else29:                                           ; preds = %while.body
  br label %merge30, !dbg !194

merge30:                                          ; preds = %else29, %post.break
  %ifval35 = phi i64 [ 0, %post.break ], [ 0, %else29 ], !dbg !194
  %cur = load i64, ptr %steps, align 8, !dbg !195
  %addaug = add i64 %cur, 1, !dbg !195
  store i64 %addaug, ptr %steps, align 8, !dbg !195
  %self36 = load i64, ptr %self, align 8, !dbg !195
  %call37 = call i64 @Parser.skip_newlines(i64 %self36), !dbg !195
  %self38 = load i64, ptr %self, align 8, !dbg !195
  %etag39 = call i64 @TokenKind.RBrace(), !dbg !195
  %call40 = call i64 @Parser.check(i64 %self38, i64 %etag39), !dbg !195
  %cond41 = trunc i64 %call40 to i1, !dbg !195
  br i1 %cond41, label %then42, label %else43, !dbg !195

post.break:                                       ; No predecessors!
  br label %merge30, !dbg !194

then42:                                           ; preds = %merge30
  br label %while.end, !dbg !196

else43:                                           ; preds = %merge30
  br label %merge44, !dbg !196

merge44:                                          ; preds = %else43, %post.break45
  %ifval46 = phi i64 [ 0, %post.break45 ], [ 0, %else43 ], !dbg !196
  %self47 = load i64, ptr %self, align 8, !dbg !196
  %call48 = call i64 @Parser.is_decl_start(i64 %self47), !dbg !196
  %and.l = trunc i64 %call48 to i1, !dbg !196
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !196

post.break45:                                     ; No predecessors!
  br label %merge44, !dbg !196

and.rhs:                                          ; preds = %merge44
  %self49 = load i64, ptr %self, align 8, !dbg !196
  %etag50 = call i64 @TokenKind.KwFn(), !dbg !196
  %call51 = call i64 @Parser.check(i64 %self49, i64 %etag50), !dbg !196
  %not.cmp52 = icmp eq i64 %call51, 0, !dbg !196
  %not53 = zext i1 %not.cmp52 to i64, !dbg !196
  %and.r = trunc i64 %not53 to i1, !dbg !196
  br label %and.merge, !dbg !196

and.merge:                                        ; preds = %and.rhs, %merge44
  %and = phi i64 [ 0, %merge44 ], [ %not53, %and.rhs ], !dbg !196
  %and.l54 = trunc i64 %and to i1, !dbg !196
  br i1 %and.l54, label %and.rhs55, label %and.merge56, !dbg !196

and.rhs55:                                        ; preds = %and.merge
  %self57 = load i64, ptr %self, align 8, !dbg !196
  %etag58 = call i64 @TokenKind.KwPub(), !dbg !196
  %call59 = call i64 @Parser.check(i64 %self57, i64 %etag58), !dbg !196
  %and.l60 = trunc i64 %call59 to i1, !dbg !196
  br i1 %and.l60, label %and.rhs61, label %and.merge62, !dbg !196

and.merge56:                                      ; preds = %and.merge62, %and.merge
  %and71 = phi i64 [ 0, %and.merge ], [ %not69, %and.merge62 ], !dbg !196
  %and.l72 = trunc i64 %and71 to i1, !dbg !196
  br i1 %and.l72, label %and.rhs73, label %and.merge74, !dbg !196

and.rhs61:                                        ; preds = %and.rhs55
  %self63 = load i64, ptr %self, align 8, !dbg !196
  %call64 = call i64 @Parser.peek_kind(i64 %self63), !dbg !196
  %etag65 = call i64 @TokenKind.KwFn(), !dbg !196
  %eq = icmp eq i64 %call64, %etag65, !dbg !196
  %eq.i64 = zext i1 %eq to i64, !dbg !196
  %and.r66 = trunc i64 %eq.i64 to i1, !dbg !196
  br label %and.merge62, !dbg !196

and.merge62:                                      ; preds = %and.rhs61, %and.rhs55
  %and67 = phi i64 [ 0, %and.rhs55 ], [ %eq.i64, %and.rhs61 ], !dbg !196
  %not.cmp68 = icmp eq i64 %and67, 0, !dbg !196
  %not69 = zext i1 %not.cmp68 to i64, !dbg !196
  %and.r70 = trunc i64 %not69 to i1, !dbg !196
  br label %and.merge56, !dbg !196

and.rhs73:                                        ; preds = %and.merge56
  %self75 = load i64, ptr %self, align 8, !dbg !196
  %call76 = call i64 @Parser.is_effect_ident(i64 %self75), !dbg !196
  %and.l77 = trunc i64 %call76 to i1, !dbg !196
  br i1 %and.l77, label %and.rhs78, label %and.merge79, !dbg !196

and.merge74:                                      ; preds = %and.merge79, %and.merge56
  %and90 = phi i64 [ 0, %and.merge56 ], [ %not88, %and.merge79 ], !dbg !196
  %cond91 = trunc i64 %and90 to i1, !dbg !196
  br i1 %cond91, label %then92, label %else93, !dbg !196

and.rhs78:                                        ; preds = %and.rhs73
  %self80 = load i64, ptr %self, align 8, !dbg !196
  %call81 = call i64 @Parser.peek_kind(i64 %self80), !dbg !196
  %etag82 = call i64 @TokenKind.KwFn(), !dbg !196
  %eq83 = icmp eq i64 %call81, %etag82, !dbg !196
  %eq.i6484 = zext i1 %eq83 to i64, !dbg !196
  %and.r85 = trunc i64 %eq.i6484 to i1, !dbg !196
  br label %and.merge79, !dbg !196

and.merge79:                                      ; preds = %and.rhs78, %and.rhs73
  %and86 = phi i64 [ 0, %and.rhs73 ], [ %eq.i6484, %and.rhs78 ], !dbg !196
  %not.cmp87 = icmp eq i64 %and86, 0, !dbg !196
  %not88 = zext i1 %not.cmp87 to i64, !dbg !196
  %and.r89 = trunc i64 %not88 to i1, !dbg !196
  br label %and.merge74, !dbg !196

then92:                                           ; preds = %and.merge74
  %self95 = load i64, ptr %self, align 8, !dbg !196
  %self96 = load i64, ptr %self, align 8, !dbg !196
  %call97 = call i64 @Parser.cur_pos(i64 %self96), !dbg !196
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !196
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !196
  %concat98 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !196
  %concat.i6499 = ptrtoint ptr %concat98 to i64, !dbg !196
  %call100 = call i64 @Parser.error(i64 %self95, i64 %call97, i64 %concat.i6499), !dbg !196
  br label %while.end, !dbg !197

else93:                                           ; preds = %and.merge74
  br label %merge94, !dbg !197

merge94:                                          ; preds = %else93, %post.break101
  %ifval102 = phi i64 [ 0, %post.break101 ], [ 0, %else93 ], !dbg !197
  %self103 = load i64, ptr %self, align 8, !dbg !198
  %xm.ptr = inttoptr i64 %self103 to ptr, !dbg !198
  %fget = call i64 @Parser.__field_get_pos(ptr %xm.ptr), !dbg !198
  %before = alloca i64, align 8, !dbg !198
  store i64 %fget, ptr %before, align 8, !dbg !198
    #dbg_declare(ptr %before, !168, !DIExpression(), !199)
  %member_pub = alloca i64, align 8, !dbg !200
  store i64 0, ptr %member_pub, align 8, !dbg !200
    #dbg_declare(ptr %member_pub, !169, !DIExpression(), !201)
  %self104 = load i64, ptr %self, align 8, !dbg !200
  %etag105 = call i64 @TokenKind.KwPub(), !dbg !200
  %call106 = call i64 @Parser.check(i64 %self104, i64 %etag105), !dbg !200
  %cond107 = trunc i64 %call106 to i1, !dbg !200
  br i1 %cond107, label %then108, label %else109, !dbg !200

post.break101:                                    ; No predecessors!
  br label %merge94, !dbg !197

then108:                                          ; preds = %merge94
  store i64 1, ptr %member_pub, align 8, !dbg !202
  %self111 = load i64, ptr %self, align 8, !dbg !202
  %call112 = call i64 @Parser.advance(i64 %self111), !dbg !202
  br label %merge110, !dbg !202

else109:                                          ; preds = %merge94
  br label %merge110, !dbg !202

merge110:                                         ; preds = %else109, %then108
  %ifval113 = phi i64 [ %call112, %then108 ], [ 0, %else109 ], !dbg !202
  %self114 = load i64, ptr %self, align 8, !dbg !202
  %etag115 = call i64 @TokenKind.KwFn(), !dbg !202
  %call116 = call i64 @Parser.check(i64 %self114, i64 %etag115), !dbg !202
  %cond117 = trunc i64 %call116 to i1, !dbg !202
  br i1 %cond117, label %then118, label %else119, !dbg !202

then118:                                          ; preds = %merge110
  %methods121 = load i64, ptr %methods, align 8, !dbg !202
  %self122 = load i64, ptr %self, align 8, !dbg !202
  %member_pub123 = load i64, ptr %member_pub, align 8, !dbg !202
  %etag124 = call i64 @Option.None(), !dbg !202
  %a.ptr = inttoptr i64 %self122 to ptr, !dbg !202
  %a.i1 = trunc i64 %member_pub123 to i1, !dbg !202
  %a.ptr125 = inttoptr i64 %etag124 to ptr, !dbg !202
  %call126 = call i64 @Parser.parse_fn_decl(ptr %a.ptr, i1 %a.i1, ptr %a.ptr125), !dbg !202
  %call127 = call i64 @List.push(i64 %methods121, i64 %call126), !dbg !202
  br label %merge120, !dbg !202

else119:                                          ; preds = %merge110
  %self128 = load i64, ptr %self, align 8, !dbg !202
  %call129 = call i64 @Parser.is_effect_ident(i64 %self128), !dbg !202
  %and.l130 = trunc i64 %call129 to i1, !dbg !202
  br i1 %and.l130, label %and.rhs131, label %and.merge132, !dbg !202

merge120:                                         ; preds = %merge143, %then118
  %ifval285 = phi i64 [ %call127, %then118 ], [ %ifval284, %merge143 ], !dbg !193
  %self286 = load i64, ptr %self, align 8, !dbg !193
  %xm.ptr287 = inttoptr i64 %self286 to ptr, !dbg !193
  %fget288 = call i64 @Parser.__field_get_pos(ptr %xm.ptr287), !dbg !193
  %eq289 = icmp eq i64 %fget288, %fget, !dbg !193
  %eq.i64290 = zext i1 %eq289 to i64, !dbg !193
  %cond291 = trunc i64 %eq.i64290 to i1, !dbg !193
  br i1 %cond291, label %then292, label %else293, !dbg !193

and.rhs131:                                       ; preds = %else119
  %self133 = load i64, ptr %self, align 8, !dbg !202
  %call134 = call i64 @Parser.peek_kind(i64 %self133), !dbg !202
  %etag135 = call i64 @TokenKind.KwFn(), !dbg !202
  %eq136 = icmp eq i64 %call134, %etag135, !dbg !202
  %eq.i64137 = zext i1 %eq136 to i64, !dbg !202
  %and.r138 = trunc i64 %eq.i64137 to i1, !dbg !202
  br label %and.merge132, !dbg !202

and.merge132:                                     ; preds = %and.rhs131, %else119
  %and139 = phi i64 [ 0, %else119 ], [ %eq.i64137, %and.rhs131 ], !dbg !202
  %cond140 = trunc i64 %and139 to i1, !dbg !202
  br i1 %cond140, label %then141, label %else142, !dbg !202

then141:                                          ; preds = %and.merge132
  %self144 = load i64, ptr %self, align 8, !dbg !203
  %call145 = call i64 @Parser.advance_lexeme(i64 %self144), !dbg !203
  %eff_name = alloca i64, align 8, !dbg !203
  store i64 %call145, ptr %eff_name, align 8, !dbg !203
    #dbg_declare(ptr %eff_name, !170, !DIExpression(), !204)
  %methods146 = load i64, ptr %methods, align 8, !dbg !203
  %self147 = load i64, ptr %self, align 8, !dbg !203
  %member_pub148 = load i64, ptr %member_pub, align 8, !dbg !203
  %tag = call i64 @Option.Some(), !dbg !203
  %shl = shl i64 %call145, 8, !dbg !203
  %enum = or i64 %shl, %tag, !dbg !203
  %a.ptr149 = inttoptr i64 %self147 to ptr, !dbg !203
  %a.i1150 = trunc i64 %member_pub148 to i1, !dbg !203
  %a.ptr151 = inttoptr i64 %enum to ptr, !dbg !203
  %call152 = call i64 @Parser.parse_fn_decl(ptr %a.ptr149, i1 %a.i1150, ptr %a.ptr151), !dbg !203
  %call153 = call i64 @List.push(i64 %methods146, i64 %call152), !dbg !203
  br label %merge143, !dbg !203

else142:                                          ; preds = %and.merge132
  %self154 = load i64, ptr %self, align 8, !dbg !203
  %etag155 = call i64 @TokenKind.Ident(), !dbg !203
  %call156 = call i64 @Parser.check(i64 %self154, i64 %etag155), !dbg !203
  %cond157 = trunc i64 %call156 to i1, !dbg !203
  br i1 %cond157, label %then158, label %else159, !dbg !203

merge143:                                         ; preds = %merge160, %then141
  %ifval284 = phi i64 [ %call153, %then141 ], [ %ifval283, %merge160 ], !dbg !193
  br label %merge120, !dbg !193

then158:                                          ; preds = %else142
  %self161 = load i64, ptr %self, align 8, !dbg !205
  %call162 = call i64 @Parser.cur_pos(i64 %self161), !dbg !205
  %field_pos = alloca i64, align 8, !dbg !205
  store i64 %call162, ptr %field_pos, align 8, !dbg !205
    #dbg_declare(ptr %field_pos, !171, !DIExpression(), !206)
  %self163 = load i64, ptr %self, align 8, !dbg !207
  %call164 = call i64 @Parser.advance_lexeme(i64 %self163), !dbg !207
  %field_name = alloca i64, align 8, !dbg !207
  store i64 %call164, ptr %field_name, align 8, !dbg !207
    #dbg_declare(ptr %field_name, !172, !DIExpression(), !208)
  %field_type = alloca ptr, align 8, !dbg !209
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !209
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !209
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !209
  %field165 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !209
  store i64 %call162, ptr %field165, align 8, !dbg !209
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !209
  %enum.ptr = call ptr @TypeExpr.Named(i64 %struct.i64), !dbg !209
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !209
  store i64 %enum.i64, ptr %field_type, align 8, !dbg !209
    #dbg_declare(ptr %field_type, !173, !DIExpression(), !210)
  %self166 = load i64, ptr %self, align 8, !dbg !209
  %etag167 = call i64 @TokenKind.Colon(), !dbg !209
  %call168 = call i64 @Parser.check(i64 %self166, i64 %etag167), !dbg !209
  %cond169 = trunc i64 %call168 to i1, !dbg !209
  br i1 %cond169, label %then170, label %else171, !dbg !209

else159:                                          ; preds = %else142
  %self230 = load i64, ptr %self, align 8, !dbg !211
  %self231 = load i64, ptr %self, align 8, !dbg !211
  %call232 = call i64 @Parser.cur_pos(i64 %self231), !dbg !211
  %call233 = call i64 @Parser.error(i64 %self230, i64 %call232, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !211
  br label %while.cond234, !dbg !193

merge160:                                         ; preds = %merge279, %merge209
  %ifval283 = phi i64 [ %call229, %merge209 ], [ %ifval282, %merge279 ], !dbg !193
  br label %merge143, !dbg !193

then170:                                          ; preds = %then158
  %self173 = load i64, ptr %self, align 8, !dbg !209
  %call174 = call i64 @Parser.advance(i64 %self173), !dbg !209
  %self175 = load i64, ptr %self, align 8, !dbg !209
  %call176 = call i64 @Parser.is_type_start_token(i64 %self175), !dbg !209
  %cond177 = trunc i64 %call176 to i1, !dbg !209
  br i1 %cond177, label %then178, label %else179, !dbg !209

else171:                                          ; preds = %then158
  %self188 = load i64, ptr %self, align 8, !dbg !212
  %self189 = load i64, ptr %self, align 8, !dbg !212
  %call190 = call i64 @Parser.cur_pos(i64 %self189), !dbg !212
  %call191 = call i64 @Parser.error(i64 %self188, i64 %call190, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !212
  %self192 = load i64, ptr %self, align 8, !dbg !212
  %call193 = call i64 @Parser.is_type_start_token(i64 %self192), !dbg !212
  %cond194 = trunc i64 %call193 to i1, !dbg !212
  br i1 %cond194, label %then195, label %else196, !dbg !212

merge172:                                         ; preds = %merge197, %merge180
  %ifval201 = phi i64 [ %ifval187, %merge180 ], [ %ifval200, %merge197 ], !dbg !213
  %default_value = alloca i64, align 8, !dbg !214
  %etag202 = call i64 @Option.None(), !dbg !214
  store i64 %etag202, ptr %default_value, align 8, !dbg !214
    #dbg_declare(ptr %default_value, !174, !DIExpression(), !215)
  %self203 = load i64, ptr %self, align 8, !dbg !214
  %etag204 = call i64 @TokenKind.Assign(), !dbg !214
  %call205 = call i64 @Parser.check(i64 %self203, i64 %etag204), !dbg !214
  %cond206 = trunc i64 %call205 to i1, !dbg !214
  br i1 %cond206, label %then207, label %else208, !dbg !214

then178:                                          ; preds = %then170
  %self181 = load i64, ptr %self, align 8, !dbg !212
  %call182 = call i64 @Parser.parse_type(i64 %self181), !dbg !212
  store i64 %call182, ptr %field_type, align 8, !dbg !212
  br label %merge180, !dbg !212

else179:                                          ; preds = %then170
  %self183 = load i64, ptr %self, align 8, !dbg !212
  %self184 = load i64, ptr %self, align 8, !dbg !212
  %call185 = call i64 @Parser.cur_pos(i64 %self184), !dbg !212
  %call186 = call i64 @Parser.error(i64 %self183, i64 %call185, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !212
  br label %merge180, !dbg !212

merge180:                                         ; preds = %else179, %then178
  %ifval187 = phi i64 [ %call182, %then178 ], [ %call186, %else179 ], !dbg !212
  br label %merge172, !dbg !212

then195:                                          ; preds = %else171
  %self198 = load i64, ptr %self, align 8, !dbg !213
  %call199 = call i64 @Parser.parse_type(i64 %self198), !dbg !213
  store i64 %call199, ptr %field_type, align 8, !dbg !213
  br label %merge197, !dbg !213

else196:                                          ; preds = %else171
  br label %merge197, !dbg !213

merge197:                                         ; preds = %else196, %then195
  %ifval200 = phi i64 [ %call199, %then195 ], [ 0, %else196 ], !dbg !213
  br label %merge172, !dbg !213

then207:                                          ; preds = %merge172
  %self210 = load i64, ptr %self, align 8, !dbg !214
  %call211 = call i64 @Parser.advance(i64 %self210), !dbg !214
  %tag212 = call i64 @Option.Some(), !dbg !211
  %self213 = load i64, ptr %self, align 8, !dbg !211
  %call214 = call i64 @Parser.parse_expr(i64 %self213), !dbg !211
  %shl215 = shl i64 %call214, 8, !dbg !211
  %enum216 = or i64 %shl215, %tag212, !dbg !211
  store i64 %enum216, ptr %default_value, align 8, !dbg !211
  br label %merge209, !dbg !211

else208:                                          ; preds = %merge172
  br label %merge209, !dbg !211

merge209:                                         ; preds = %else208, %then207
  %ifval217 = phi i64 [ %enum216, %then207 ], [ 0, %else208 ], !dbg !211
  %fields218 = load i64, ptr %fields, align 8, !dbg !211
  %struct219 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !211
  %field220 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct219, i32 0, i32 0, !dbg !211
  store i64 %call164, ptr %field220, align 8, !dbg !211
  %field221 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct219, i32 0, i32 1, !dbg !211
  store i64 %call162, ptr %field221, align 8, !dbg !211
  %field_type222 = load ptr, ptr %field_type, align 8, !dbg !211
  %v.i64 = ptrtoint ptr %field_type222 to i64, !dbg !211
  %field223 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct219, i32 0, i32 2, !dbg !211
  store i64 %v.i64, ptr %field223, align 8, !dbg !211
  %default_value224 = load i64, ptr %default_value, align 8, !dbg !211
  %field225 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct219, i32 0, i32 3, !dbg !211
  store i64 %default_value224, ptr %field225, align 8, !dbg !211
  %struct.i64226 = ptrtoint ptr %struct219 to i64, !dbg !211
  %call227 = call i64 @List.push(i64 %fields218, i64 %struct.i64226), !dbg !211
  %self228 = load i64, ptr %self, align 8, !dbg !211
  %call229 = call i64 @Parser.expect_newline(i64 %self228), !dbg !211
  br label %merge160, !dbg !211

while.cond234:                                    ; preds = %while.body235, %else159
  %self237 = load i64, ptr %self, align 8, !dbg !193
  %call238 = call i64 @Parser.at_end(i64 %self237), !dbg !193
  %not.cmp239 = icmp eq i64 %call238, 0, !dbg !193
  %not240 = zext i1 %not.cmp239 to i64, !dbg !193
  %and.l241 = trunc i64 %not240 to i1, !dbg !193
  br i1 %and.l241, label %and.rhs242, label %and.merge243, !dbg !193

while.body235:                                    ; preds = %and.merge263
  %self271 = load i64, ptr %self, align 8, !dbg !193
  %call272 = call i64 @Parser.advance(i64 %self271), !dbg !193
  br label %while.cond234, !dbg !193

while.end236:                                     ; preds = %and.merge263
  %self273 = load i64, ptr %self, align 8, !dbg !193
  %etag274 = call i64 @TokenKind.Newline(), !dbg !193
  %call275 = call i64 @Parser.check(i64 %self273, i64 %etag274), !dbg !193
  %cond276 = trunc i64 %call275 to i1, !dbg !193
  br i1 %cond276, label %then277, label %else278, !dbg !193

and.rhs242:                                       ; preds = %while.cond234
  %self244 = load i64, ptr %self, align 8, !dbg !193
  %etag245 = call i64 @TokenKind.Newline(), !dbg !193
  %call246 = call i64 @Parser.check(i64 %self244, i64 %etag245), !dbg !193
  %not.cmp247 = icmp eq i64 %call246, 0, !dbg !193
  %not248 = zext i1 %not.cmp247 to i64, !dbg !193
  %and.r249 = trunc i64 %not248 to i1, !dbg !193
  br label %and.merge243, !dbg !193

and.merge243:                                     ; preds = %and.rhs242, %while.cond234
  %and250 = phi i64 [ 0, %while.cond234 ], [ %not248, %and.rhs242 ], !dbg !193
  %and.l251 = trunc i64 %and250 to i1, !dbg !193
  br i1 %and.l251, label %and.rhs252, label %and.merge253, !dbg !193

and.rhs252:                                       ; preds = %and.merge243
  %self254 = load i64, ptr %self, align 8, !dbg !193
  %etag255 = call i64 @TokenKind.RBrace(), !dbg !193
  %call256 = call i64 @Parser.check(i64 %self254, i64 %etag255), !dbg !193
  %not.cmp257 = icmp eq i64 %call256, 0, !dbg !193
  %not258 = zext i1 %not.cmp257 to i64, !dbg !193
  %and.r259 = trunc i64 %not258 to i1, !dbg !193
  br label %and.merge253, !dbg !193

and.merge253:                                     ; preds = %and.rhs252, %and.merge243
  %and260 = phi i64 [ 0, %and.merge243 ], [ %not258, %and.rhs252 ], !dbg !193
  %and.l261 = trunc i64 %and260 to i1, !dbg !193
  br i1 %and.l261, label %and.rhs262, label %and.merge263, !dbg !193

and.rhs262:                                       ; preds = %and.merge253
  %self264 = load i64, ptr %self, align 8, !dbg !193
  %call265 = call i64 @Parser.is_decl_start(i64 %self264), !dbg !193
  %not.cmp266 = icmp eq i64 %call265, 0, !dbg !193
  %not267 = zext i1 %not.cmp266 to i64, !dbg !193
  %and.r268 = trunc i64 %not267 to i1, !dbg !193
  br label %and.merge263, !dbg !193

and.merge263:                                     ; preds = %and.rhs262, %and.merge253
  %and269 = phi i64 [ 0, %and.merge253 ], [ %not267, %and.rhs262 ], !dbg !193
  %cond270 = trunc i64 %and269 to i1, !dbg !193
  br i1 %cond270, label %while.body235, label %while.end236, !dbg !193

then277:                                          ; preds = %while.end236
  %self280 = load i64, ptr %self, align 8, !dbg !193
  %call281 = call i64 @Parser.advance(i64 %self280), !dbg !193
  br label %merge279, !dbg !193

else278:                                          ; preds = %while.end236
  br label %merge279, !dbg !193

merge279:                                         ; preds = %else278, %then277
  %ifval282 = phi i64 [ %call281, %then277 ], [ 0, %else278 ], !dbg !193
  br label %merge160, !dbg !193

then292:                                          ; preds = %merge120
  %self295 = load i64, ptr %self, align 8, !dbg !193
  %self296 = load i64, ptr %self, align 8, !dbg !193
  %call297 = call i64 @Parser.cur_pos(i64 %self296), !dbg !193
  %call298 = call i64 @Parser.error(i64 %self295, i64 %call297, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !193
  %self299 = load i64, ptr %self, align 8, !dbg !193
  %call300 = call i64 @Parser.at_end(i64 %self299), !dbg !193
  %not.cmp301 = icmp eq i64 %call300, 0, !dbg !193
  %not302 = zext i1 %not.cmp301 to i64, !dbg !193
  %cond303 = trunc i64 %not302 to i1, !dbg !193
  br i1 %cond303, label %then304, label %else305, !dbg !193

else293:                                          ; preds = %merge120
  br label %merge294, !dbg !193

merge294:                                         ; preds = %else293, %merge306
  %ifval310 = phi i64 [ %ifval309, %merge306 ], [ 0, %else293 ], !dbg !193
  br label %while.cond, !dbg !193

then304:                                          ; preds = %then292
  %self307 = load i64, ptr %self, align 8, !dbg !193
  %call308 = call i64 @Parser.advance(i64 %self307), !dbg !193
  br label %merge306, !dbg !193

else305:                                          ; preds = %then292
  br label %merge306, !dbg !193

merge306:                                         ; preds = %else305, %then304
  %ifval309 = phi i64 [ %call308, %then304 ], [ 0, %else305 ], !dbg !193
  br label %merge294, !dbg !193

then315:                                          ; preds = %while.end
  %self318 = load i64, ptr %self, align 8, !dbg !193
  %call319 = call i64 @Parser.advance(i64 %self318), !dbg !193
  br label %merge317, !dbg !193

else316:                                          ; preds = %while.end
  %self320 = load i64, ptr %self, align 8, !dbg !193
  %call321 = call i64 @Parser.at_end(i64 %self320), !dbg !193
  %cond322 = trunc i64 %call321 to i1, !dbg !193
  br i1 %cond322, label %then323, label %else324, !dbg !193

merge317:                                         ; preds = %merge325, %then315
  %ifval333 = phi i64 [ %call319, %then315 ], [ %ifval332, %merge325 ], !dbg !193
  %struct334 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !216
  %is_pub335 = load i64, ptr %is_pub, align 8, !dbg !216
  %field336 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct334, i32 0, i32 0, !dbg !216
  store i64 %is_pub335, ptr %field336, align 8, !dbg !216
  %field337 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct334, i32 0, i32 1, !dbg !216
  store i64 %call, ptr %field337, align 8, !dbg !216
  %name338 = load ptr, ptr %name, align 8, !dbg !216
  %v.i64339 = ptrtoint ptr %name338 to i64, !dbg !216
  %field340 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct334, i32 0, i32 2, !dbg !216
  store i64 %v.i64339, ptr %field340, align 8, !dbg !216
  %field341 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct334, i32 0, i32 3, !dbg !216
  store i64 %call12, ptr %field341, align 8, !dbg !216
  %fields342 = load i64, ptr %fields, align 8, !dbg !216
  %field343 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct334, i32 0, i32 4, !dbg !216
  store i64 %fields342, ptr %field343, align 8, !dbg !216
  %methods344 = load i64, ptr %methods, align 8, !dbg !216
  %field345 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct334, i32 0, i32 5, !dbg !216
  store i64 %methods344, ptr %field345, align 8, !dbg !216
  %embeds346 = load i64, ptr %embeds, align 8, !dbg !216
  %field347 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct334, i32 0, i32 6, !dbg !216
  store i64 %embeds346, ptr %field347, align 8, !dbg !216
  %struct.i64348 = ptrtoint ptr %struct334 to i64, !dbg !216
  ret i64 %struct.i64348, !dbg !216

then323:                                          ; preds = %else316
  %self326 = load i64, ptr %self, align 8, !dbg !193
  %concat327 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !193
  %concat.i64328 = ptrtoint ptr %concat327 to i64, !dbg !193
  %concat329 = call ptr @__vela_string_concat(i64 %concat.i64328, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !193
  %concat.i64330 = ptrtoint ptr %concat329 to i64, !dbg !193
  %call331 = call i64 @Parser.error(i64 %self326, i64 %call, i64 %concat.i64330), !dbg !193
  br label %merge325, !dbg !193

else324:                                          ; preds = %else316
  br label %merge325, !dbg !193

merge325:                                         ; preds = %else324, %then323
  %ifval332 = phi i64 [ %call331, %then323 ], [ 0, %else324 ], !dbg !193
  br label %merge317, !dbg !193
}

declare i64 @TokenKind.KwEnum()

declare i64 @Decl.Enum(i64)

define i64 @Parser.parse_enum_decl(ptr %0, i1 %1) !dbg !217 {
entry:
  %self = alloca ptr, align 8, !dbg !216
  store ptr %0, ptr %self, align 8, !dbg !216
  %is_pub = alloca i64, align 8, !dbg !216
  %p.nat = zext i1 %1 to i64, !dbg !216
  store i64 %p.nat, ptr %is_pub, align 8, !dbg !216
  %self1 = load i64, ptr %self, align 8, !dbg !230
  %etag = call i64 @TokenKind.KwEnum(), !dbg !230
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !230
  %enum_pos = alloca i64, align 8, !dbg !230
  store i64 %call, ptr %enum_pos, align 8, !dbg !230
    #dbg_declare(ptr %enum_pos, !219, !DIExpression(), !231)
  %name = alloca ptr, align 8, !dbg !232
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !232
    #dbg_declare(ptr %name, !220, !DIExpression(), !233)
  %self2 = load i64, ptr %self, align 8, !dbg !232
  %etag3 = call i64 @TokenKind.Ident(), !dbg !232
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !232
  %cond = trunc i64 %call4 to i1, !dbg !232
  br i1 %cond, label %then, label %else, !dbg !232

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !234
  %call6 = call i64 @Parser.advance_lexeme(i64 %self5), !dbg !234
  store i64 %call6, ptr %name, align 8, !dbg !234
  br label %merge, !dbg !234

else:                                             ; preds = %entry
  %self7 = load i64, ptr %self, align 8, !dbg !234
  %self8 = load i64, ptr %self, align 8, !dbg !234
  %call9 = call i64 @Parser.cur_pos(i64 %self8), !dbg !234
  %call10 = call i64 @Parser.error(i64 %self7, i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !234
  br label %merge, !dbg !234

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ %call10, %else ], !dbg !234
  %self11 = load i64, ptr %self, align 8, !dbg !235
  %call12 = call i64 @Parser.parse_type_params(i64 %self11), !dbg !235
  %type_params = alloca i64, align 8, !dbg !235
  store i64 %call12, ptr %type_params, align 8, !dbg !235
    #dbg_declare(ptr %type_params, !221, !DIExpression(), !236)
  %self13 = load i64, ptr %self, align 8, !dbg !235
  %call14 = call i64 @Parser.skip_newlines(i64 %self13), !dbg !235
  %self15 = load i64, ptr %self, align 8, !dbg !235
  %etag16 = call i64 @TokenKind.LBrace(), !dbg !235
  %call17 = call i64 @Parser.expect(i64 %self15, i64 %etag16), !dbg !235
  %self18 = load i64, ptr %self, align 8, !dbg !235
  %call19 = call i64 @Parser.skip_newlines(i64 %self18), !dbg !235
  %variants = alloca i64, align 8, !dbg !237
  %call20 = call i64 @List.new(), !dbg !237
  store i64 %call20, ptr %variants, align 8, !dbg !237
    #dbg_declare(ptr %variants, !222, !DIExpression(), !238)
  %rb = alloca i64, align 8, !dbg !239
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !239
    #dbg_declare(ptr %rb, !223, !DIExpression(), !240)
  %steps = alloca i64, align 8, !dbg !241
  store i64 0, ptr %steps, align 8, !dbg !241
    #dbg_declare(ptr %steps, !224, !DIExpression(), !242)
  br label %while.cond, !dbg !243

while.cond:                                       ; preds = %merge248, %merge132, %merge
  %self21 = load i64, ptr %self, align 8, !dbg !243
  %call22 = call i64 @Parser.at_end(i64 %self21), !dbg !243
  %not.cmp = icmp eq i64 %call22, 0, !dbg !243
  %not = zext i1 %not.cmp to i64, !dbg !243
  %cond23 = trunc i64 %not to i1, !dbg !243
  br i1 %cond23, label %while.body, label %while.end, !dbg !243

while.body:                                       ; preds = %while.cond
  %steps24 = load i64, ptr %steps, align 8, !dbg !243
  %ge = icmp sge i64 %steps24, 20000, !dbg !243
  %ge.i64 = zext i1 %ge to i64, !dbg !243
  %cond25 = trunc i64 %ge.i64 to i1, !dbg !243
  br i1 %cond25, label %then26, label %else27, !dbg !243

while.end:                                        ; preds = %then48, %then40, %then26, %while.cond
  %self265 = load i64, ptr %self, align 8, !dbg !244
  %etag266 = call i64 @TokenKind.RBrace(), !dbg !244
  %call267 = call i64 @Parser.check(i64 %self265, i64 %etag266), !dbg !244
  %cond268 = trunc i64 %call267 to i1, !dbg !244
  br i1 %cond268, label %then269, label %else270, !dbg !244

then26:                                           ; preds = %while.body
  %self29 = load i64, ptr %self, align 8, !dbg !243
  %self30 = load i64, ptr %self, align 8, !dbg !243
  %call31 = call i64 @Parser.cur_pos(i64 %self30), !dbg !243
  %call32 = call i64 @Parser.error(i64 %self29, i64 %call31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !243
  br label %while.end, !dbg !245

else27:                                           ; preds = %while.body
  br label %merge28, !dbg !245

merge28:                                          ; preds = %else27, %post.break
  %ifval33 = phi i64 [ 0, %post.break ], [ 0, %else27 ], !dbg !245
  %cur = load i64, ptr %steps, align 8, !dbg !246
  %addaug = add i64 %cur, 1, !dbg !246
  store i64 %addaug, ptr %steps, align 8, !dbg !246
  %self34 = load i64, ptr %self, align 8, !dbg !246
  %call35 = call i64 @Parser.skip_newlines(i64 %self34), !dbg !246
  %self36 = load i64, ptr %self, align 8, !dbg !246
  %etag37 = call i64 @TokenKind.RBrace(), !dbg !246
  %call38 = call i64 @Parser.check(i64 %self36, i64 %etag37), !dbg !246
  %cond39 = trunc i64 %call38 to i1, !dbg !246
  br i1 %cond39, label %then40, label %else41, !dbg !246

post.break:                                       ; No predecessors!
  br label %merge28, !dbg !245

then40:                                           ; preds = %merge28
  br label %while.end, !dbg !247

else41:                                           ; preds = %merge28
  br label %merge42, !dbg !247

merge42:                                          ; preds = %else41, %post.break43
  %ifval44 = phi i64 [ 0, %post.break43 ], [ 0, %else41 ], !dbg !247
  %self45 = load i64, ptr %self, align 8, !dbg !247
  %call46 = call i64 @Parser.is_decl_start(i64 %self45), !dbg !247
  %cond47 = trunc i64 %call46 to i1, !dbg !247
  br i1 %cond47, label %then48, label %else49, !dbg !247

post.break43:                                     ; No predecessors!
  br label %merge42, !dbg !247

then48:                                           ; preds = %merge42
  %self51 = load i64, ptr %self, align 8, !dbg !247
  %self52 = load i64, ptr %self, align 8, !dbg !247
  %call53 = call i64 @Parser.cur_pos(i64 %self52), !dbg !247
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !247
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !247
  %concat54 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !247
  %concat.i6455 = ptrtoint ptr %concat54 to i64, !dbg !247
  %call56 = call i64 @Parser.error(i64 %self51, i64 %call53, i64 %concat.i6455), !dbg !247
  br label %while.end, !dbg !248

else49:                                           ; preds = %merge42
  br label %merge50, !dbg !248

merge50:                                          ; preds = %else49, %post.break57
  %ifval58 = phi i64 [ 0, %post.break57 ], [ 0, %else49 ], !dbg !248
  %self59 = load i64, ptr %self, align 8, !dbg !249
  %xm.ptr = inttoptr i64 %self59 to ptr, !dbg !249
  %fget = call i64 @Parser.__field_get_pos(ptr %xm.ptr), !dbg !249
  %before = alloca i64, align 8, !dbg !249
  store i64 %fget, ptr %before, align 8, !dbg !249
    #dbg_declare(ptr %before, !225, !DIExpression(), !250)
  %self60 = load i64, ptr %self, align 8, !dbg !249
  %etag61 = call i64 @TokenKind.Ident(), !dbg !249
  %call62 = call i64 @Parser.check(i64 %self60, i64 %etag61), !dbg !249
  %not.cmp63 = icmp eq i64 %call62, 0, !dbg !249
  %not64 = zext i1 %not.cmp63 to i64, !dbg !249
  %cond65 = trunc i64 %not64 to i1, !dbg !249
  br i1 %cond65, label %then66, label %else67, !dbg !249

post.break57:                                     ; No predecessors!
  br label %merge50, !dbg !248

then66:                                           ; preds = %merge50
  %self69 = load i64, ptr %self, align 8, !dbg !249
  %self70 = load i64, ptr %self, align 8, !dbg !249
  %call71 = call i64 @Parser.cur_pos(i64 %self70), !dbg !249
  %call72 = call i64 @Parser.error(i64 %self69, i64 %call71, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !249
  br label %while.cond73, !dbg !251

else67:                                           ; preds = %merge50
  br label %merge68, !dbg !252

merge68:                                          ; preds = %else67, %post.cont
  %ifval136 = phi i64 [ 0, %post.cont ], [ 0, %else67 ], !dbg !252
  %self137 = load i64, ptr %self, align 8, !dbg !253
  %call138 = call i64 @Parser.cur_pos(i64 %self137), !dbg !253
  %variant_pos = alloca i64, align 8, !dbg !253
  store i64 %call138, ptr %variant_pos, align 8, !dbg !253
    #dbg_declare(ptr %variant_pos, !226, !DIExpression(), !254)
  %self139 = load i64, ptr %self, align 8, !dbg !255
  %call140 = call i64 @Parser.advance_lexeme(i64 %self139), !dbg !255
  %variant_name = alloca i64, align 8, !dbg !255
  store i64 %call140, ptr %variant_name, align 8, !dbg !255
    #dbg_declare(ptr %variant_name, !227, !DIExpression(), !256)
  %types = alloca i64, align 8, !dbg !257
  %call141 = call i64 @List.new(), !dbg !257
  store i64 %call141, ptr %types, align 8, !dbg !257
    #dbg_declare(ptr %types, !228, !DIExpression(), !258)
  %self142 = load i64, ptr %self, align 8, !dbg !257
  %etag143 = call i64 @TokenKind.LParen(), !dbg !257
  %call144 = call i64 @Parser.check(i64 %self142, i64 %etag143), !dbg !257
  %cond145 = trunc i64 %call144 to i1, !dbg !257
  br i1 %cond145, label %then146, label %else147, !dbg !257

while.cond73:                                     ; preds = %while.body74, %then66
  %self76 = load i64, ptr %self, align 8, !dbg !251
  %call77 = call i64 @Parser.at_end(i64 %self76), !dbg !251
  %not.cmp78 = icmp eq i64 %call77, 0, !dbg !251
  %not79 = zext i1 %not.cmp78 to i64, !dbg !251
  %and.l = trunc i64 %not79 to i1, !dbg !251
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !251

while.body74:                                     ; preds = %and.merge97
  %self105 = load i64, ptr %self, align 8, !dbg !251
  %call106 = call i64 @Parser.advance(i64 %self105), !dbg !251
  br label %while.cond73, !dbg !251

while.end75:                                      ; preds = %and.merge97
  %self107 = load i64, ptr %self, align 8, !dbg !251
  %etag108 = call i64 @TokenKind.Newline(), !dbg !251
  %call109 = call i64 @Parser.check(i64 %self107, i64 %etag108), !dbg !251
  %cond110 = trunc i64 %call109 to i1, !dbg !251
  br i1 %cond110, label %then111, label %else112, !dbg !251

and.rhs:                                          ; preds = %while.cond73
  %self80 = load i64, ptr %self, align 8, !dbg !251
  %etag81 = call i64 @TokenKind.Newline(), !dbg !251
  %call82 = call i64 @Parser.check(i64 %self80, i64 %etag81), !dbg !251
  %not.cmp83 = icmp eq i64 %call82, 0, !dbg !251
  %not84 = zext i1 %not.cmp83 to i64, !dbg !251
  %and.r = trunc i64 %not84 to i1, !dbg !251
  br label %and.merge, !dbg !251

and.merge:                                        ; preds = %and.rhs, %while.cond73
  %and = phi i64 [ 0, %while.cond73 ], [ %not84, %and.rhs ], !dbg !251
  %and.l85 = trunc i64 %and to i1, !dbg !251
  br i1 %and.l85, label %and.rhs86, label %and.merge87, !dbg !251

and.rhs86:                                        ; preds = %and.merge
  %self88 = load i64, ptr %self, align 8, !dbg !251
  %etag89 = call i64 @TokenKind.RBrace(), !dbg !251
  %call90 = call i64 @Parser.check(i64 %self88, i64 %etag89), !dbg !251
  %not.cmp91 = icmp eq i64 %call90, 0, !dbg !251
  %not92 = zext i1 %not.cmp91 to i64, !dbg !251
  %and.r93 = trunc i64 %not92 to i1, !dbg !251
  br label %and.merge87, !dbg !251

and.merge87:                                      ; preds = %and.rhs86, %and.merge
  %and94 = phi i64 [ 0, %and.merge ], [ %not92, %and.rhs86 ], !dbg !251
  %and.l95 = trunc i64 %and94 to i1, !dbg !251
  br i1 %and.l95, label %and.rhs96, label %and.merge97, !dbg !251

and.rhs96:                                        ; preds = %and.merge87
  %self98 = load i64, ptr %self, align 8, !dbg !251
  %call99 = call i64 @Parser.is_decl_start(i64 %self98), !dbg !251
  %not.cmp100 = icmp eq i64 %call99, 0, !dbg !251
  %not101 = zext i1 %not.cmp100 to i64, !dbg !251
  %and.r102 = trunc i64 %not101 to i1, !dbg !251
  br label %and.merge97, !dbg !251

and.merge97:                                      ; preds = %and.rhs96, %and.merge87
  %and103 = phi i64 [ 0, %and.merge87 ], [ %not101, %and.rhs96 ], !dbg !251
  %cond104 = trunc i64 %and103 to i1, !dbg !251
  br i1 %cond104, label %while.body74, label %while.end75, !dbg !251

then111:                                          ; preds = %while.end75
  %self114 = load i64, ptr %self, align 8, !dbg !251
  %call115 = call i64 @Parser.advance(i64 %self114), !dbg !251
  br label %merge113, !dbg !251

else112:                                          ; preds = %while.end75
  br label %merge113, !dbg !251

merge113:                                         ; preds = %else112, %then111
  %ifval116 = phi i64 [ %call115, %then111 ], [ 0, %else112 ], !dbg !251
  %self117 = load i64, ptr %self, align 8, !dbg !251
  %xm.ptr118 = inttoptr i64 %self117 to ptr, !dbg !251
  %fget119 = call i64 @Parser.__field_get_pos(ptr %xm.ptr118), !dbg !251
  %eq = icmp eq i64 %fget119, %fget, !dbg !251
  %eq.i64 = zext i1 %eq to i64, !dbg !251
  %and.l120 = trunc i64 %eq.i64 to i1, !dbg !251
  br i1 %and.l120, label %and.rhs121, label %and.merge122, !dbg !251

and.rhs121:                                       ; preds = %merge113
  %self123 = load i64, ptr %self, align 8, !dbg !251
  %call124 = call i64 @Parser.at_end(i64 %self123), !dbg !251
  %not.cmp125 = icmp eq i64 %call124, 0, !dbg !251
  %not126 = zext i1 %not.cmp125 to i64, !dbg !251
  %and.r127 = trunc i64 %not126 to i1, !dbg !251
  br label %and.merge122, !dbg !251

and.merge122:                                     ; preds = %and.rhs121, %merge113
  %and128 = phi i64 [ 0, %merge113 ], [ %not126, %and.rhs121 ], !dbg !251
  %cond129 = trunc i64 %and128 to i1, !dbg !251
  br i1 %cond129, label %then130, label %else131, !dbg !251

then130:                                          ; preds = %and.merge122
  %self133 = load i64, ptr %self, align 8, !dbg !251
  %call134 = call i64 @Parser.advance(i64 %self133), !dbg !251
  br label %merge132, !dbg !251

else131:                                          ; preds = %and.merge122
  br label %merge132, !dbg !251

merge132:                                         ; preds = %else131, %then130
  %ifval135 = phi i64 [ %call134, %then130 ], [ 0, %else131 ], !dbg !251
  br label %while.cond, !dbg !252

post.cont:                                        ; No predecessors!
  br label %merge68, !dbg !252

then146:                                          ; preds = %merge68
  %self149 = load i64, ptr %self, align 8, !dbg !257
  %call150 = call i64 @Parser.advance(i64 %self149), !dbg !257
  %tuple_steps = alloca i64, align 8, !dbg !259
  store i64 0, ptr %tuple_steps, align 8, !dbg !259
    #dbg_declare(ptr %tuple_steps, !229, !DIExpression(), !260)
  br label %while.cond151, !dbg !261

else147:                                          ; preds = %merge68
  br label %merge148, !dbg !244

merge148:                                         ; preds = %else147, %while.end153
  %ifval232 = phi i64 [ %call231, %while.end153 ], [ 0, %else147 ], !dbg !244
  %variants233 = load i64, ptr %variants, align 8, !dbg !244
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !244
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !244
  store i64 %call140, ptr %field, align 8, !dbg !244
  %field234 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !244
  store i64 %call138, ptr %field234, align 8, !dbg !244
  %types235 = load i64, ptr %types, align 8, !dbg !244
  %field236 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !244
  store i64 %types235, ptr %field236, align 8, !dbg !244
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !244
  %call237 = call i64 @List.push(i64 %variants233, i64 %struct.i64), !dbg !244
  %self238 = load i64, ptr %self, align 8, !dbg !244
  %call239 = call i64 @Parser.expect_newline(i64 %self238), !dbg !244
  %self240 = load i64, ptr %self, align 8, !dbg !244
  %xm.ptr241 = inttoptr i64 %self240 to ptr, !dbg !244
  %fget242 = call i64 @Parser.__field_get_pos(ptr %xm.ptr241), !dbg !244
  %eq243 = icmp eq i64 %fget242, %fget, !dbg !244
  %eq.i64244 = zext i1 %eq243 to i64, !dbg !244
  %cond245 = trunc i64 %eq.i64244 to i1, !dbg !244
  br i1 %cond245, label %then246, label %else247, !dbg !244

while.cond151:                                    ; preds = %merge208, %then146
  %self154 = load i64, ptr %self, align 8, !dbg !261
  %etag155 = call i64 @TokenKind.RParen(), !dbg !261
  %call156 = call i64 @Parser.check(i64 %self154, i64 %etag155), !dbg !261
  %not.cmp157 = icmp eq i64 %call156, 0, !dbg !261
  %not158 = zext i1 %not.cmp157 to i64, !dbg !261
  %and.l159 = trunc i64 %not158 to i1, !dbg !261
  br i1 %and.l159, label %and.rhs160, label %and.merge161, !dbg !261

while.body152:                                    ; preds = %and.merge161
  %tuple_steps169 = load i64, ptr %tuple_steps, align 8, !dbg !261
  %ge170 = icmp sge i64 %tuple_steps169, 512, !dbg !261
  %ge.i64171 = zext i1 %ge170 to i64, !dbg !261
  %cond172 = trunc i64 %ge.i64171 to i1, !dbg !261
  br i1 %cond172, label %then173, label %else174, !dbg !261

while.end153:                                     ; preds = %then197, %then173, %and.merge161
  %self229 = load i64, ptr %self, align 8, !dbg !244
  %etag230 = call i64 @TokenKind.RParen(), !dbg !244
  %call231 = call i64 @Parser.expect(i64 %self229, i64 %etag230), !dbg !244
  br label %merge148, !dbg !244

and.rhs160:                                       ; preds = %while.cond151
  %self162 = load i64, ptr %self, align 8, !dbg !261
  %call163 = call i64 @Parser.at_end(i64 %self162), !dbg !261
  %not.cmp164 = icmp eq i64 %call163, 0, !dbg !261
  %not165 = zext i1 %not.cmp164 to i64, !dbg !261
  %and.r166 = trunc i64 %not165 to i1, !dbg !261
  br label %and.merge161, !dbg !261

and.merge161:                                     ; preds = %and.rhs160, %while.cond151
  %and167 = phi i64 [ 0, %while.cond151 ], [ %not165, %and.rhs160 ], !dbg !261
  %cond168 = trunc i64 %and167 to i1, !dbg !261
  br i1 %cond168, label %while.body152, label %while.end153, !dbg !261

then173:                                          ; preds = %while.body152
  %self176 = load i64, ptr %self, align 8, !dbg !261
  %self177 = load i64, ptr %self, align 8, !dbg !261
  %call178 = call i64 @Parser.cur_pos(i64 %self177), !dbg !261
  %call179 = call i64 @Parser.error(i64 %self176, i64 %call178, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !261
  br label %while.end153, !dbg !262

else174:                                          ; preds = %while.body152
  br label %merge175, !dbg !262

merge175:                                         ; preds = %else174, %post.break180
  %ifval181 = phi i64 [ 0, %post.break180 ], [ 0, %else174 ], !dbg !262
  %cur182 = load i64, ptr %tuple_steps, align 8, !dbg !263
  %addaug183 = add i64 %cur182, 1, !dbg !263
  store i64 %addaug183, ptr %tuple_steps, align 8, !dbg !263
  %types184 = load i64, ptr %types, align 8, !dbg !263
  %call185 = call i64 @List.len(i64 %types184), !dbg !263
  %gt = icmp sgt i64 %call185, 0, !dbg !263
  %gt.i64 = zext i1 %gt to i64, !dbg !263
  %cond186 = trunc i64 %gt.i64 to i1, !dbg !263
  br i1 %cond186, label %then187, label %else188, !dbg !263

post.break180:                                    ; No predecessors!
  br label %merge175, !dbg !262

then187:                                          ; preds = %merge175
  %self190 = load i64, ptr %self, align 8, !dbg !263
  %etag191 = call i64 @TokenKind.Comma(), !dbg !263
  %call192 = call i64 @Parser.expect(i64 %self190, i64 %etag191), !dbg !263
  %self193 = load i64, ptr %self, align 8, !dbg !263
  %etag194 = call i64 @TokenKind.RParen(), !dbg !263
  %call195 = call i64 @Parser.check(i64 %self193, i64 %etag194), !dbg !263
  %cond196 = trunc i64 %call195 to i1, !dbg !263
  br i1 %cond196, label %then197, label %else198, !dbg !263

else188:                                          ; preds = %merge175
  br label %merge189, !dbg !244

merge189:                                         ; preds = %else188, %merge199
  %ifval202 = phi i64 [ %ifval201, %merge199 ], [ 0, %else188 ], !dbg !244
  %self203 = load i64, ptr %self, align 8, !dbg !244
  %call204 = call i64 @Parser.is_type_start_token(i64 %self203), !dbg !244
  %cond205 = trunc i64 %call204 to i1, !dbg !244
  br i1 %cond205, label %then206, label %else207, !dbg !244

then197:                                          ; preds = %then187
  br label %while.end153, !dbg !244

else198:                                          ; preds = %then187
  br label %merge199, !dbg !244

merge199:                                         ; preds = %else198, %post.break200
  %ifval201 = phi i64 [ 0, %post.break200 ], [ 0, %else198 ], !dbg !244
  br label %merge189, !dbg !244

post.break200:                                    ; No predecessors!
  br label %merge199, !dbg !244

then206:                                          ; preds = %merge189
  %types209 = load i64, ptr %types, align 8, !dbg !244
  %self210 = load i64, ptr %self, align 8, !dbg !244
  %call211 = call i64 @Parser.parse_type(i64 %self210), !dbg !244
  %call212 = call i64 @List.push(i64 %types209, i64 %call211), !dbg !244
  br label %merge208, !dbg !244

else207:                                          ; preds = %merge189
  %self213 = load i64, ptr %self, align 8, !dbg !244
  %self214 = load i64, ptr %self, align 8, !dbg !244
  %call215 = call i64 @Parser.cur_pos(i64 %self214), !dbg !244
  %call216 = call i64 @Parser.error(i64 %self213, i64 %call215, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !244
  %self217 = load i64, ptr %self, align 8, !dbg !244
  %call218 = call i64 @Parser.at_end(i64 %self217), !dbg !244
  %not.cmp219 = icmp eq i64 %call218, 0, !dbg !244
  %not220 = zext i1 %not.cmp219 to i64, !dbg !244
  %cond221 = trunc i64 %not220 to i1, !dbg !244
  br i1 %cond221, label %then222, label %else223, !dbg !244

merge208:                                         ; preds = %merge224, %then206
  %ifval228 = phi i64 [ %call212, %then206 ], [ %ifval227, %merge224 ], !dbg !244
  br label %while.cond151, !dbg !244

then222:                                          ; preds = %else207
  %self225 = load i64, ptr %self, align 8, !dbg !244
  %call226 = call i64 @Parser.advance(i64 %self225), !dbg !244
  br label %merge224, !dbg !244

else223:                                          ; preds = %else207
  br label %merge224, !dbg !244

merge224:                                         ; preds = %else223, %then222
  %ifval227 = phi i64 [ %call226, %then222 ], [ 0, %else223 ], !dbg !244
  br label %merge208, !dbg !244

then246:                                          ; preds = %merge148
  %self249 = load i64, ptr %self, align 8, !dbg !244
  %self250 = load i64, ptr %self, align 8, !dbg !244
  %call251 = call i64 @Parser.cur_pos(i64 %self250), !dbg !244
  %call252 = call i64 @Parser.error(i64 %self249, i64 %call251, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !244
  %self253 = load i64, ptr %self, align 8, !dbg !244
  %call254 = call i64 @Parser.at_end(i64 %self253), !dbg !244
  %not.cmp255 = icmp eq i64 %call254, 0, !dbg !244
  %not256 = zext i1 %not.cmp255 to i64, !dbg !244
  %cond257 = trunc i64 %not256 to i1, !dbg !244
  br i1 %cond257, label %then258, label %else259, !dbg !244

else247:                                          ; preds = %merge148
  br label %merge248, !dbg !244

merge248:                                         ; preds = %else247, %merge260
  %ifval264 = phi i64 [ %ifval263, %merge260 ], [ 0, %else247 ], !dbg !244
  br label %while.cond, !dbg !244

then258:                                          ; preds = %then246
  %self261 = load i64, ptr %self, align 8, !dbg !244
  %call262 = call i64 @Parser.advance(i64 %self261), !dbg !244
  br label %merge260, !dbg !244

else259:                                          ; preds = %then246
  br label %merge260, !dbg !244

merge260:                                         ; preds = %else259, %then258
  %ifval263 = phi i64 [ %call262, %then258 ], [ 0, %else259 ], !dbg !244
  br label %merge248, !dbg !244

then269:                                          ; preds = %while.end
  %self272 = load i64, ptr %self, align 8, !dbg !244
  %call273 = call i64 @Parser.advance(i64 %self272), !dbg !244
  br label %merge271, !dbg !244

else270:                                          ; preds = %while.end
  %self274 = load i64, ptr %self, align 8, !dbg !244
  %call275 = call i64 @Parser.at_end(i64 %self274), !dbg !244
  %cond276 = trunc i64 %call275 to i1, !dbg !244
  br i1 %cond276, label %then277, label %else278, !dbg !244

merge271:                                         ; preds = %merge279, %then269
  %ifval287 = phi i64 [ %call273, %then269 ], [ %ifval286, %merge279 ], !dbg !244
  %struct288 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !264
  %is_pub289 = load i64, ptr %is_pub, align 8, !dbg !264
  %field290 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct288, i32 0, i32 0, !dbg !264
  store i64 %is_pub289, ptr %field290, align 8, !dbg !264
  %field291 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct288, i32 0, i32 1, !dbg !264
  store i64 %call, ptr %field291, align 8, !dbg !264
  %name292 = load ptr, ptr %name, align 8, !dbg !264
  %v.i64 = ptrtoint ptr %name292 to i64, !dbg !264
  %field293 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct288, i32 0, i32 2, !dbg !264
  store i64 %v.i64, ptr %field293, align 8, !dbg !264
  %field294 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct288, i32 0, i32 3, !dbg !264
  store i64 %call12, ptr %field294, align 8, !dbg !264
  %variants295 = load i64, ptr %variants, align 8, !dbg !264
  %field296 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct288, i32 0, i32 4, !dbg !264
  store i64 %variants295, ptr %field296, align 8, !dbg !264
  %struct.i64297 = ptrtoint ptr %struct288 to i64, !dbg !264
  ret i64 %struct.i64297, !dbg !264

then277:                                          ; preds = %else270
  %self280 = load i64, ptr %self, align 8, !dbg !244
  %concat281 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !244
  %concat.i64282 = ptrtoint ptr %concat281 to i64, !dbg !244
  %concat283 = call ptr @__vela_string_concat(i64 %concat.i64282, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !244
  %concat.i64284 = ptrtoint ptr %concat283 to i64, !dbg !244
  %call285 = call i64 @Parser.error(i64 %self280, i64 %call, i64 %concat.i64284), !dbg !244
  br label %merge279, !dbg !244

else278:                                          ; preds = %else270
  br label %merge279, !dbg !244

merge279:                                         ; preds = %else278, %then277
  %ifval286 = phi i64 [ %call285, %then277 ], [ 0, %else278 ], !dbg !244
  br label %merge271, !dbg !244
}

declare i64 @TokenKind.KwBitfield()

declare i64 @Decl.Bitfield(i64)

define i64 @Parser.parse_bitfield_decl(ptr %0, i1 %1) !dbg !265 {
entry:
  %self = alloca ptr, align 8, !dbg !264
  store ptr %0, ptr %self, align 8, !dbg !264
  %is_pub = alloca i64, align 8, !dbg !264
  %p.nat = zext i1 %1 to i64, !dbg !264
  store i64 %p.nat, ptr %is_pub, align 8, !dbg !264
  %self1 = load i64, ptr %self, align 8, !dbg !279
  %etag = call i64 @TokenKind.KwBitfield(), !dbg !279
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !279
  %bf_pos = alloca i64, align 8, !dbg !279
  store i64 %call, ptr %bf_pos, align 8, !dbg !279
    #dbg_declare(ptr %bf_pos, !267, !DIExpression(), !280)
  %name = alloca ptr, align 8, !dbg !281
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !281
    #dbg_declare(ptr %name, !268, !DIExpression(), !282)
  %self2 = load i64, ptr %self, align 8, !dbg !281
  %etag3 = call i64 @TokenKind.Ident(), !dbg !281
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !281
  %cond = trunc i64 %call4 to i1, !dbg !281
  br i1 %cond, label %then, label %else, !dbg !281

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !283
  %call6 = call i64 @Parser.advance_lexeme(i64 %self5), !dbg !283
  store i64 %call6, ptr %name, align 8, !dbg !283
  br label %merge, !dbg !283

else:                                             ; preds = %entry
  %self7 = load i64, ptr %self, align 8, !dbg !283
  %self8 = load i64, ptr %self, align 8, !dbg !283
  %call9 = call i64 @Parser.cur_pos(i64 %self8), !dbg !283
  %call10 = call i64 @Parser.error(i64 %self7, i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !283
  br label %merge, !dbg !283

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ %call10, %else ], !dbg !283
  %backing = alloca ptr, align 8, !dbg !284
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64), ptr %backing, align 8, !dbg !284
    #dbg_declare(ptr %backing, !269, !DIExpression(), !285)
  %self11 = load i64, ptr %self, align 8, !dbg !284
  %etag12 = call i64 @TokenKind.Colon(), !dbg !284
  %call13 = call i64 @Parser.check(i64 %self11, i64 %etag12), !dbg !284
  %cond14 = trunc i64 %call13 to i1, !dbg !284
  br i1 %cond14, label %then15, label %else16, !dbg !284

then15:                                           ; preds = %merge
  %self18 = load i64, ptr %self, align 8, !dbg !284
  %call19 = call i64 @Parser.advance(i64 %self18), !dbg !284
  %self20 = load i64, ptr %self, align 8, !dbg !284
  %etag21 = call i64 @TokenKind.Ident(), !dbg !284
  %call22 = call i64 @Parser.check(i64 %self20, i64 %etag21), !dbg !284
  %cond23 = trunc i64 %call22 to i1, !dbg !284
  br i1 %cond23, label %then24, label %else25, !dbg !284

else16:                                           ; preds = %merge
  %self34 = load i64, ptr %self, align 8, !dbg !286
  %self35 = load i64, ptr %self, align 8, !dbg !286
  %call36 = call i64 @Parser.cur_pos(i64 %self35), !dbg !286
  %call37 = call i64 @Parser.error(i64 %self34, i64 %call36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !286
  br label %merge17, !dbg !286

merge17:                                          ; preds = %else16, %merge26
  %ifval38 = phi i64 [ %ifval33, %merge26 ], [ %call37, %else16 ], !dbg !286
  %self39 = load i64, ptr %self, align 8, !dbg !286
  %call40 = call i64 @Parser.skip_newlines(i64 %self39), !dbg !286
  %self41 = load i64, ptr %self, align 8, !dbg !286
  %etag42 = call i64 @TokenKind.LBrace(), !dbg !286
  %call43 = call i64 @Parser.expect(i64 %self41, i64 %etag42), !dbg !286
  %self44 = load i64, ptr %self, align 8, !dbg !286
  %call45 = call i64 @Parser.skip_newlines(i64 %self44), !dbg !286
  %fields = alloca i64, align 8, !dbg !287
  %call46 = call i64 @List.new(), !dbg !287
  store i64 %call46, ptr %fields, align 8, !dbg !287
    #dbg_declare(ptr %fields, !270, !DIExpression(), !288)
  %rb = alloca i64, align 8, !dbg !289
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !289
    #dbg_declare(ptr %rb, !271, !DIExpression(), !290)
  %steps = alloca i64, align 8, !dbg !291
  store i64 0, ptr %steps, align 8, !dbg !291
    #dbg_declare(ptr %steps, !272, !DIExpression(), !292)
  br label %while.cond, !dbg !293

then24:                                           ; preds = %then15
  %self27 = load i64, ptr %self, align 8, !dbg !286
  %call28 = call i64 @Parser.advance_lexeme(i64 %self27), !dbg !286
  store i64 %call28, ptr %backing, align 8, !dbg !286
  br label %merge26, !dbg !286

else25:                                           ; preds = %then15
  %self29 = load i64, ptr %self, align 8, !dbg !286
  %self30 = load i64, ptr %self, align 8, !dbg !286
  %call31 = call i64 @Parser.cur_pos(i64 %self30), !dbg !286
  %call32 = call i64 @Parser.error(i64 %self29, i64 %call31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !286
  br label %merge26, !dbg !286

merge26:                                          ; preds = %else25, %then24
  %ifval33 = phi i64 [ %call28, %then24 ], [ %call32, %else25 ], !dbg !286
  br label %merge17, !dbg !286

while.cond:                                       ; preds = %merge148, %merge131, %merge17
  %self47 = load i64, ptr %self, align 8, !dbg !293
  %call48 = call i64 @Parser.at_end(i64 %self47), !dbg !293
  %not.cmp = icmp eq i64 %call48, 0, !dbg !293
  %not = zext i1 %not.cmp to i64, !dbg !293
  %cond49 = trunc i64 %not to i1, !dbg !293
  br i1 %cond49, label %while.body, label %while.end, !dbg !293

while.body:                                       ; preds = %while.cond
  %steps50 = load i64, ptr %steps, align 8, !dbg !293
  %ge = icmp sge i64 %steps50, 10000, !dbg !293
  %ge.i64 = zext i1 %ge to i64, !dbg !293
  %cond51 = trunc i64 %ge.i64 to i1, !dbg !293
  br i1 %cond51, label %then52, label %else53, !dbg !293

while.end:                                        ; preds = %then74, %then66, %then52, %while.cond
  %self198 = load i64, ptr %self, align 8, !dbg !294
  %etag199 = call i64 @TokenKind.RBrace(), !dbg !294
  %call200 = call i64 @Parser.check(i64 %self198, i64 %etag199), !dbg !294
  %cond201 = trunc i64 %call200 to i1, !dbg !294
  br i1 %cond201, label %then202, label %else203, !dbg !294

then52:                                           ; preds = %while.body
  %self55 = load i64, ptr %self, align 8, !dbg !293
  %self56 = load i64, ptr %self, align 8, !dbg !293
  %call57 = call i64 @Parser.cur_pos(i64 %self56), !dbg !293
  %call58 = call i64 @Parser.error(i64 %self55, i64 %call57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !293
  br label %while.end, !dbg !295

else53:                                           ; preds = %while.body
  br label %merge54, !dbg !295

merge54:                                          ; preds = %else53, %post.break
  %ifval59 = phi i64 [ 0, %post.break ], [ 0, %else53 ], !dbg !295
  %cur = load i64, ptr %steps, align 8, !dbg !296
  %addaug = add i64 %cur, 1, !dbg !296
  store i64 %addaug, ptr %steps, align 8, !dbg !296
  %self60 = load i64, ptr %self, align 8, !dbg !296
  %call61 = call i64 @Parser.skip_newlines(i64 %self60), !dbg !296
  %self62 = load i64, ptr %self, align 8, !dbg !296
  %etag63 = call i64 @TokenKind.RBrace(), !dbg !296
  %call64 = call i64 @Parser.check(i64 %self62, i64 %etag63), !dbg !296
  %cond65 = trunc i64 %call64 to i1, !dbg !296
  br i1 %cond65, label %then66, label %else67, !dbg !296

post.break:                                       ; No predecessors!
  br label %merge54, !dbg !295

then66:                                           ; preds = %merge54
  br label %while.end, !dbg !297

else67:                                           ; preds = %merge54
  br label %merge68, !dbg !297

merge68:                                          ; preds = %else67, %post.break69
  %ifval70 = phi i64 [ 0, %post.break69 ], [ 0, %else67 ], !dbg !297
  %self71 = load i64, ptr %self, align 8, !dbg !297
  %call72 = call i64 @Parser.is_decl_start(i64 %self71), !dbg !297
  %cond73 = trunc i64 %call72 to i1, !dbg !297
  br i1 %cond73, label %then74, label %else75, !dbg !297

post.break69:                                     ; No predecessors!
  br label %merge68, !dbg !297

then74:                                           ; preds = %merge68
  %self77 = load i64, ptr %self, align 8, !dbg !297
  %self78 = load i64, ptr %self, align 8, !dbg !297
  %call79 = call i64 @Parser.cur_pos(i64 %self78), !dbg !297
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !297
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !297
  %concat80 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !297
  %concat.i6481 = ptrtoint ptr %concat80 to i64, !dbg !297
  %call82 = call i64 @Parser.error(i64 %self77, i64 %call79, i64 %concat.i6481), !dbg !297
  br label %while.end, !dbg !298

else75:                                           ; preds = %merge68
  br label %merge76, !dbg !298

merge76:                                          ; preds = %else75, %post.break83
  %ifval84 = phi i64 [ 0, %post.break83 ], [ 0, %else75 ], !dbg !298
  %self85 = load i64, ptr %self, align 8, !dbg !299
  %call86 = call i64 @Parser.cur_pos(i64 %self85), !dbg !299
  %field_pos = alloca i64, align 8, !dbg !299
  store i64 %call86, ptr %field_pos, align 8, !dbg !299
    #dbg_declare(ptr %field_pos, !273, !DIExpression(), !300)
  %field_name = alloca ptr, align 8, !dbg !301
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64), ptr %field_name, align 8, !dbg !301
    #dbg_declare(ptr %field_name, !274, !DIExpression(), !302)
  %self87 = load i64, ptr %self, align 8, !dbg !301
  %etag88 = call i64 @TokenKind.Ident(), !dbg !301
  %call89 = call i64 @Parser.check(i64 %self87, i64 %etag88), !dbg !301
  %cond90 = trunc i64 %call89 to i1, !dbg !301
  br i1 %cond90, label %then91, label %else92, !dbg !301

post.break83:                                     ; No predecessors!
  br label %merge76, !dbg !298

then91:                                           ; preds = %merge76
  %self94 = load i64, ptr %self, align 8, !dbg !303
  %call95 = call i64 @Parser.advance_lexeme(i64 %self94), !dbg !303
  store i64 %call95, ptr %field_name, align 8, !dbg !303
  br label %merge93, !dbg !303

else92:                                           ; preds = %merge76
  %self96 = load i64, ptr %self, align 8, !dbg !303
  %self97 = load i64, ptr %self, align 8, !dbg !303
  %call98 = call i64 @Parser.cur_pos(i64 %self97), !dbg !303
  %call99 = call i64 @Parser.error(i64 %self96, i64 %call98, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !303
  br label %while.cond100, !dbg !304

merge93:                                          ; preds = %post.cont, %then91
  %ifval135 = phi i64 [ %call95, %then91 ], [ 0, %post.cont ], !dbg !305
  %self136 = load i64, ptr %self, align 8, !dbg !305
  %etag137 = call i64 @TokenKind.Colon(), !dbg !305
  %call138 = call i64 @Parser.expect(i64 %self136, i64 %etag137), !dbg !305
  %self139 = load i64, ptr %self, align 8, !dbg !305
  %etag140 = call i64 @TokenKind.LBracket(), !dbg !305
  %call141 = call i64 @Parser.expect(i64 %self139, i64 %etag140), !dbg !305
  %hi = alloca i64, align 8, !dbg !306
  store i64 0, ptr %hi, align 8, !dbg !306
    #dbg_declare(ptr %hi, !275, !DIExpression(), !307)
  %lo = alloca i64, align 8, !dbg !308
  store i64 0, ptr %lo, align 8, !dbg !308
    #dbg_declare(ptr %lo, !276, !DIExpression(), !309)
  %self142 = load i64, ptr %self, align 8, !dbg !308
  %etag143 = call i64 @TokenKind.IntLit(), !dbg !308
  %call144 = call i64 @Parser.check(i64 %self142, i64 %etag143), !dbg !308
  %cond145 = trunc i64 %call144 to i1, !dbg !308
  br i1 %cond145, label %then146, label %else147, !dbg !308

while.cond100:                                    ; preds = %while.body101, %else92
  %self103 = load i64, ptr %self, align 8, !dbg !304
  %call104 = call i64 @Parser.at_end(i64 %self103), !dbg !304
  %not.cmp105 = icmp eq i64 %call104, 0, !dbg !304
  %not106 = zext i1 %not.cmp105 to i64, !dbg !304
  %and.l = trunc i64 %not106 to i1, !dbg !304
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !304

while.body101:                                    ; preds = %and.merge114
  %self123 = load i64, ptr %self, align 8, !dbg !304
  %call124 = call i64 @Parser.advance(i64 %self123), !dbg !304
  br label %while.cond100, !dbg !304

while.end102:                                     ; preds = %and.merge114
  %self125 = load i64, ptr %self, align 8, !dbg !304
  %etag126 = call i64 @TokenKind.Newline(), !dbg !304
  %call127 = call i64 @Parser.check(i64 %self125, i64 %etag126), !dbg !304
  %cond128 = trunc i64 %call127 to i1, !dbg !304
  br i1 %cond128, label %then129, label %else130, !dbg !304

and.rhs:                                          ; preds = %while.cond100
  %self107 = load i64, ptr %self, align 8, !dbg !304
  %etag108 = call i64 @TokenKind.Newline(), !dbg !304
  %call109 = call i64 @Parser.check(i64 %self107, i64 %etag108), !dbg !304
  %not.cmp110 = icmp eq i64 %call109, 0, !dbg !304
  %not111 = zext i1 %not.cmp110 to i64, !dbg !304
  %and.r = trunc i64 %not111 to i1, !dbg !304
  br label %and.merge, !dbg !304

and.merge:                                        ; preds = %and.rhs, %while.cond100
  %and = phi i64 [ 0, %while.cond100 ], [ %not111, %and.rhs ], !dbg !304
  %and.l112 = trunc i64 %and to i1, !dbg !304
  br i1 %and.l112, label %and.rhs113, label %and.merge114, !dbg !304

and.rhs113:                                       ; preds = %and.merge
  %self115 = load i64, ptr %self, align 8, !dbg !304
  %etag116 = call i64 @TokenKind.RBrace(), !dbg !304
  %call117 = call i64 @Parser.check(i64 %self115, i64 %etag116), !dbg !304
  %not.cmp118 = icmp eq i64 %call117, 0, !dbg !304
  %not119 = zext i1 %not.cmp118 to i64, !dbg !304
  %and.r120 = trunc i64 %not119 to i1, !dbg !304
  br label %and.merge114, !dbg !304

and.merge114:                                     ; preds = %and.rhs113, %and.merge
  %and121 = phi i64 [ 0, %and.merge ], [ %not119, %and.rhs113 ], !dbg !304
  %cond122 = trunc i64 %and121 to i1, !dbg !304
  br i1 %cond122, label %while.body101, label %while.end102, !dbg !304

then129:                                          ; preds = %while.end102
  %self132 = load i64, ptr %self, align 8, !dbg !304
  %call133 = call i64 @Parser.advance(i64 %self132), !dbg !304
  br label %merge131, !dbg !304

else130:                                          ; preds = %while.end102
  br label %merge131, !dbg !304

merge131:                                         ; preds = %else130, %then129
  %ifval134 = phi i64 [ %call133, %then129 ], [ 0, %else130 ], !dbg !304
  br label %while.cond, !dbg !305

post.cont:                                        ; No predecessors!
  br label %merge93, !dbg !305

then146:                                          ; preds = %merge93
  %self149 = load i64, ptr %self, align 8, !dbg !310
  %call150 = call i64 @Parser.advance_lexeme(i64 %self149), !dbg !310
  %hi_lit = alloca i64, align 8, !dbg !310
  store i64 %call150, ptr %hi_lit, align 8, !dbg !310
    #dbg_declare(ptr %hi_lit, !277, !DIExpression(), !311)
  %self151 = load i64, ptr %self, align 8, !dbg !312
  %call152 = call i64 @Parser.parse_int_literal(i64 %self151, i64 %call150), !dbg !312
  store i64 %call152, ptr %hi, align 8, !dbg !312
  %self153 = load i64, ptr %self, align 8, !dbg !312
  %etag154 = call i64 @TokenKind.Colon(), !dbg !312
  %call155 = call i64 @Parser.check(i64 %self153, i64 %etag154), !dbg !312
  %cond156 = trunc i64 %call155 to i1, !dbg !312
  br i1 %cond156, label %then157, label %else158, !dbg !312

else147:                                          ; preds = %merge93
  %self180 = load i64, ptr %self, align 8, !dbg !294
  %self181 = load i64, ptr %self, align 8, !dbg !294
  %call182 = call i64 @Parser.cur_pos(i64 %self181), !dbg !294
  %call183 = call i64 @Parser.error(i64 %self180, i64 %call182, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !294
  br label %merge148, !dbg !294

merge148:                                         ; preds = %else147, %merge159
  %ifval184 = phi i64 [ %ifval179, %merge159 ], [ %call183, %else147 ], !dbg !294
  %self185 = load i64, ptr %self, align 8, !dbg !294
  %etag186 = call i64 @TokenKind.RBracket(), !dbg !294
  %call187 = call i64 @Parser.expect(i64 %self185, i64 %etag186), !dbg !294
  %fields188 = load i64, ptr %fields, align 8, !dbg !294
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !294
  %field_name189 = load ptr, ptr %field_name, align 8, !dbg !294
  %v.i64 = ptrtoint ptr %field_name189 to i64, !dbg !294
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !294
  store i64 %v.i64, ptr %field, align 8, !dbg !294
  %field190 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !294
  store i64 %call86, ptr %field190, align 8, !dbg !294
  %hi191 = load i64, ptr %hi, align 8, !dbg !294
  %field192 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !294
  store i64 %hi191, ptr %field192, align 8, !dbg !294
  %lo193 = load i64, ptr %lo, align 8, !dbg !294
  %field194 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !294
  store i64 %lo193, ptr %field194, align 8, !dbg !294
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !294
  %call195 = call i64 @List.push(i64 %fields188, i64 %struct.i64), !dbg !294
  %self196 = load i64, ptr %self, align 8, !dbg !294
  %call197 = call i64 @Parser.expect_newline(i64 %self196), !dbg !294
  br label %while.cond, !dbg !294

then157:                                          ; preds = %then146
  %self160 = load i64, ptr %self, align 8, !dbg !312
  %call161 = call i64 @Parser.advance(i64 %self160), !dbg !312
  %self162 = load i64, ptr %self, align 8, !dbg !312
  %etag163 = call i64 @TokenKind.IntLit(), !dbg !312
  %call164 = call i64 @Parser.check(i64 %self162, i64 %etag163), !dbg !312
  %cond165 = trunc i64 %call164 to i1, !dbg !312
  br i1 %cond165, label %then166, label %else167, !dbg !312

else158:                                          ; preds = %then146
  %hi178 = load i64, ptr %hi, align 8, !dbg !294
  store i64 %hi178, ptr %lo, align 8, !dbg !294
  br label %merge159, !dbg !294

merge159:                                         ; preds = %else158, %merge168
  %ifval179 = phi i64 [ %ifval177, %merge168 ], [ %hi178, %else158 ], !dbg !294
  br label %merge148, !dbg !294

then166:                                          ; preds = %then157
  %self169 = load i64, ptr %self, align 8, !dbg !313
  %call170 = call i64 @Parser.advance_lexeme(i64 %self169), !dbg !313
  %lo_lit = alloca i64, align 8, !dbg !313
  store i64 %call170, ptr %lo_lit, align 8, !dbg !313
    #dbg_declare(ptr %lo_lit, !278, !DIExpression(), !314)
  %self171 = load i64, ptr %self, align 8, !dbg !315
  %call172 = call i64 @Parser.parse_int_literal(i64 %self171, i64 %call170), !dbg !315
  store i64 %call172, ptr %lo, align 8, !dbg !315
  br label %merge168, !dbg !315

else167:                                          ; preds = %then157
  %self173 = load i64, ptr %self, align 8, !dbg !315
  %self174 = load i64, ptr %self, align 8, !dbg !315
  %call175 = call i64 @Parser.cur_pos(i64 %self174), !dbg !315
  %call176 = call i64 @Parser.error(i64 %self173, i64 %call175, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !315
  br label %merge168, !dbg !315

merge168:                                         ; preds = %else167, %then166
  %ifval177 = phi i64 [ %call172, %then166 ], [ %call176, %else167 ], !dbg !315
  br label %merge159, !dbg !315

then202:                                          ; preds = %while.end
  %self205 = load i64, ptr %self, align 8, !dbg !294
  %call206 = call i64 @Parser.advance(i64 %self205), !dbg !294
  br label %merge204, !dbg !294

else203:                                          ; preds = %while.end
  %self207 = load i64, ptr %self, align 8, !dbg !294
  %call208 = call i64 @Parser.at_end(i64 %self207), !dbg !294
  %cond209 = trunc i64 %call208 to i1, !dbg !294
  br i1 %cond209, label %then210, label %else211, !dbg !294

merge204:                                         ; preds = %merge212, %then202
  %ifval220 = phi i64 [ %call206, %then202 ], [ %ifval219, %merge212 ], !dbg !294
  %struct221 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !316
  %is_pub222 = load i64, ptr %is_pub, align 8, !dbg !316
  %field223 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct221, i32 0, i32 0, !dbg !316
  store i64 %is_pub222, ptr %field223, align 8, !dbg !316
  %field224 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct221, i32 0, i32 1, !dbg !316
  store i64 %call, ptr %field224, align 8, !dbg !316
  %name225 = load ptr, ptr %name, align 8, !dbg !316
  %v.i64226 = ptrtoint ptr %name225 to i64, !dbg !316
  %field227 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct221, i32 0, i32 2, !dbg !316
  store i64 %v.i64226, ptr %field227, align 8, !dbg !316
  %backing228 = load ptr, ptr %backing, align 8, !dbg !316
  %v.i64229 = ptrtoint ptr %backing228 to i64, !dbg !316
  %field230 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct221, i32 0, i32 3, !dbg !316
  store i64 %v.i64229, ptr %field230, align 8, !dbg !316
  %fields231 = load i64, ptr %fields, align 8, !dbg !316
  %field232 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct221, i32 0, i32 4, !dbg !316
  store i64 %fields231, ptr %field232, align 8, !dbg !316
  %struct.i64233 = ptrtoint ptr %struct221 to i64, !dbg !316
  ret i64 %struct.i64233, !dbg !316

then210:                                          ; preds = %else203
  %self213 = load i64, ptr %self, align 8, !dbg !294
  %concat214 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !294
  %concat.i64215 = ptrtoint ptr %concat214 to i64, !dbg !294
  %concat216 = call ptr @__vela_string_concat(i64 %concat.i64215, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !294
  %concat.i64217 = ptrtoint ptr %concat216 to i64, !dbg !294
  %call218 = call i64 @Parser.error(i64 %self213, i64 %call, i64 %concat.i64217), !dbg !294
  br label %merge212, !dbg !294

else211:                                          ; preds = %else203
  br label %merge212, !dbg !294

merge212:                                         ; preds = %else211, %then210
  %ifval219 = phi i64 [ %call218, %then210 ], [ 0, %else211 ], !dbg !294
  br label %merge204, !dbg !294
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

declare i64 @TokenKind.KwForeign()

declare i64 @Decl.ForeignBlock(i64)

define i64 @Parser.parse_foreign_block(ptr %0, i64 %1) !dbg !317 {
entry:
  %self = alloca ptr, align 8, !dbg !316
  store ptr %0, ptr %self, align 8, !dbg !316
  %start = alloca i64, align 8, !dbg !316
  store i64 %1, ptr %start, align 8, !dbg !316
  %self1 = load i64, ptr %self, align 8, !dbg !316
  %etag = call i64 @TokenKind.KwForeign(), !dbg !316
  %call = call i64 @Parser.expect(i64 %self1, i64 %etag), !dbg !316
  %abi = alloca ptr, align 8, !dbg !324
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64), ptr %abi, align 8, !dbg !324
    #dbg_declare(ptr %abi, !319, !DIExpression(), !325)
  %self2 = load i64, ptr %self, align 8, !dbg !324
  %etag3 = call i64 @TokenKind.StringLit(), !dbg !324
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !324
  %cond = trunc i64 %call4 to i1, !dbg !324
  br i1 %cond, label %then, label %else, !dbg !324

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !326
  %call6 = call i64 @Parser.advance_lexeme(i64 %self5), !dbg !326
  store i64 %call6, ptr %abi, align 8, !dbg !326
  br label %merge, !dbg !326

else:                                             ; preds = %entry
  %self7 = load i64, ptr %self, align 8, !dbg !326
  %self8 = load i64, ptr %self, align 8, !dbg !326
  %call9 = call i64 @Parser.cur_pos(i64 %self8), !dbg !326
  %call10 = call i64 @Parser.error(i64 %self7, i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !326
  br label %merge, !dbg !326

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ %call10, %else ], !dbg !326
  %abi11 = load ptr, ptr %abi, align 8, !dbg !326
  %v.i64 = ptrtoint ptr %abi11 to i64, !dbg !326
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !326
  %call12 = call i64 @str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64) to ptr)), !dbg !326
  %eq = icmp eq i64 %call12, 0, !dbg !326
  %eq.i64 = zext i1 %eq to i64, !dbg !326
  %cond13 = trunc i64 %eq.i64 to i1, !dbg !326
  br i1 %cond13, label %then14, label %else15, !dbg !326

then14:                                           ; preds = %merge
  %self17 = load i64, ptr %self, align 8, !dbg !326
  %start18 = load i64, ptr %start, align 8, !dbg !326
  %call19 = call i64 @Parser.error(i64 %self17, i64 %start18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [55 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64)), !dbg !326
  br label %merge16, !dbg !326

else15:                                           ; preds = %merge
  br label %merge16, !dbg !326

merge16:                                          ; preds = %else15, %then14
  %ifval20 = phi i64 [ %call19, %then14 ], [ 0, %else15 ], !dbg !326
  %link_lib = alloca ptr, align 8, !dbg !327
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64), ptr %link_lib, align 8, !dbg !327
    #dbg_declare(ptr %link_lib, !320, !DIExpression(), !328)
  %self21 = load i64, ptr %self, align 8, !dbg !327
  %call22 = call i64 @Parser.skip_newlines(i64 %self21), !dbg !327
  %self23 = load i64, ptr %self, align 8, !dbg !327
  %etag24 = call i64 @TokenKind.Ident(), !dbg !327
  %call25 = call i64 @Parser.check(i64 %self23, i64 %etag24), !dbg !327
  %cond26 = trunc i64 %call25 to i1, !dbg !327
  br i1 %cond26, label %then27, label %else28, !dbg !327

then27:                                           ; preds = %merge16
  %self30 = load i64, ptr %self, align 8, !dbg !329
  %call31 = call i64 @Parser.cur(i64 %self30), !dbg !329
  %call32 = call i64 @Token.__field_get_lexeme(i64 %call31), !dbg !329
  %lex = alloca i64, align 8, !dbg !329
  store i64 %call32, ptr %lex, align 8, !dbg !329
    #dbg_declare(ptr %lex, !321, !DIExpression(), !330)
  %a.ptr33 = inttoptr i64 %call32 to ptr, !dbg !329
  %call34 = call i64 @str_eq(ptr %a.ptr33, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64) to ptr)), !dbg !329
  %cond35 = trunc i64 %call34 to i1, !dbg !329
  br i1 %cond35, label %then36, label %else37, !dbg !329

else28:                                           ; preds = %merge16
  br label %merge29, !dbg !331

merge29:                                          ; preds = %else28, %merge38
  %ifval62 = phi i64 [ %ifval61, %merge38 ], [ 0, %else28 ], !dbg !331
  %self63 = load i64, ptr %self, align 8, !dbg !331
  %call64 = call i64 @Parser.skip_newlines(i64 %self63), !dbg !331
  %self65 = load i64, ptr %self, align 8, !dbg !331
  %etag66 = call i64 @TokenKind.LBrace(), !dbg !331
  %call67 = call i64 @Parser.expect(i64 %self65, i64 %etag66), !dbg !331
  %self68 = load i64, ptr %self, align 8, !dbg !331
  %call69 = call i64 @Parser.skip_newlines(i64 %self68), !dbg !331
  %funcs = alloca i64, align 8, !dbg !332
  %call70 = call i64 @List.new(), !dbg !332
  store i64 %call70, ptr %funcs, align 8, !dbg !332
    #dbg_declare(ptr %funcs, !322, !DIExpression(), !333)
  %steps = alloca i64, align 8, !dbg !334
  store i64 0, ptr %steps, align 8, !dbg !334
    #dbg_declare(ptr %steps, !323, !DIExpression(), !335)
  br label %while.cond, !dbg !336

then36:                                           ; preds = %then27
  %self39 = load i64, ptr %self, align 8, !dbg !329
  %call40 = call i64 @Parser.advance(i64 %self39), !dbg !329
  %self41 = load i64, ptr %self, align 8, !dbg !329
  %etag42 = call i64 @TokenKind.LParen(), !dbg !329
  %call43 = call i64 @Parser.expect(i64 %self41, i64 %etag42), !dbg !329
  %self44 = load i64, ptr %self, align 8, !dbg !329
  %etag45 = call i64 @TokenKind.StringLit(), !dbg !329
  %call46 = call i64 @Parser.check(i64 %self44, i64 %etag45), !dbg !329
  %cond47 = trunc i64 %call46 to i1, !dbg !329
  br i1 %cond47, label %then48, label %else49, !dbg !329

else37:                                           ; preds = %then27
  br label %merge38, !dbg !331

merge38:                                          ; preds = %else37, %merge50
  %ifval61 = phi i64 [ %call60, %merge50 ], [ 0, %else37 ], !dbg !331
  br label %merge29, !dbg !331

then48:                                           ; preds = %then36
  %self51 = load i64, ptr %self, align 8, !dbg !331
  %call52 = call i64 @Parser.advance_lexeme(i64 %self51), !dbg !331
  store i64 %call52, ptr %link_lib, align 8, !dbg !331
  br label %merge50, !dbg !331

else49:                                           ; preds = %then36
  %self53 = load i64, ptr %self, align 8, !dbg !331
  %self54 = load i64, ptr %self, align 8, !dbg !331
  %call55 = call i64 @Parser.cur_pos(i64 %self54), !dbg !331
  %call56 = call i64 @Parser.error(i64 %self53, i64 %call55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64)), !dbg !331
  br label %merge50, !dbg !331

merge50:                                          ; preds = %else49, %then48
  %ifval57 = phi i64 [ %call52, %then48 ], [ %call56, %else49 ], !dbg !331
  %self58 = load i64, ptr %self, align 8, !dbg !331
  %etag59 = call i64 @TokenKind.RParen(), !dbg !331
  %call60 = call i64 @Parser.expect(i64 %self58, i64 %etag59), !dbg !331
  br label %merge38, !dbg !331

while.cond:                                       ; preds = %merge95, %merge29
  %self71 = load i64, ptr %self, align 8, !dbg !336
  %etag72 = call i64 @TokenKind.RBrace(), !dbg !336
  %call73 = call i64 @Parser.check(i64 %self71, i64 %etag72), !dbg !336
  %not.cmp = icmp eq i64 %call73, 0, !dbg !336
  %not = zext i1 %not.cmp to i64, !dbg !336
  %and.l = trunc i64 %not to i1, !dbg !336
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !336

while.body:                                       ; preds = %and.merge
  %steps79 = load i64, ptr %steps, align 8, !dbg !336
  %ge = icmp sge i64 %steps79, 1024, !dbg !336
  %ge.i64 = zext i1 %ge to i64, !dbg !336
  %cond80 = trunc i64 %ge.i64 to i1, !dbg !336
  br i1 %cond80, label %then81, label %else82, !dbg !336

while.end:                                        ; preds = %then81, %and.merge
  %self119 = load i64, ptr %self, align 8, !dbg !337
  %etag120 = call i64 @TokenKind.RBrace(), !dbg !337
  %call121 = call i64 @Parser.expect(i64 %self119, i64 %etag120), !dbg !337
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !338
  %start122 = load i64, ptr %start, align 8, !dbg !338
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !338
  store i64 %start122, ptr %field, align 8, !dbg !338
  %abi123 = load ptr, ptr %abi, align 8, !dbg !338
  %v.i64124 = ptrtoint ptr %abi123 to i64, !dbg !338
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !338
  store i64 %v.i64124, ptr %field125, align 8, !dbg !338
  %link_lib126 = load ptr, ptr %link_lib, align 8, !dbg !338
  %v.i64127 = ptrtoint ptr %link_lib126 to i64, !dbg !338
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !338
  store i64 %v.i64127, ptr %field128, align 8, !dbg !338
  %funcs129 = load i64, ptr %funcs, align 8, !dbg !338
  %field130 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !338
  store i64 %funcs129, ptr %field130, align 8, !dbg !338
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !338
  ret i64 %struct.i64, !dbg !338

and.rhs:                                          ; preds = %while.cond
  %self74 = load i64, ptr %self, align 8, !dbg !336
  %call75 = call i64 @Parser.at_end(i64 %self74), !dbg !336
  %not.cmp76 = icmp eq i64 %call75, 0, !dbg !336
  %not77 = zext i1 %not.cmp76 to i64, !dbg !336
  %and.r = trunc i64 %not77 to i1, !dbg !336
  br label %and.merge, !dbg !336

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not77, %and.rhs ], !dbg !336
  %cond78 = trunc i64 %and to i1, !dbg !336
  br i1 %cond78, label %while.body, label %while.end, !dbg !336

then81:                                           ; preds = %while.body
  %self84 = load i64, ptr %self, align 8, !dbg !336
  %self85 = load i64, ptr %self, align 8, !dbg !336
  %call86 = call i64 @Parser.cur_pos(i64 %self85), !dbg !336
  %call87 = call i64 @Parser.error(i64 %self84, i64 %call86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64)), !dbg !336
  br label %while.end, !dbg !339

else82:                                           ; preds = %while.body
  br label %merge83, !dbg !339

merge83:                                          ; preds = %else82, %post.break
  %ifval88 = phi i64 [ 0, %post.break ], [ 0, %else82 ], !dbg !339
  %self89 = load i64, ptr %self, align 8, !dbg !339
  %etag90 = call i64 @TokenKind.KwFn(), !dbg !339
  %call91 = call i64 @Parser.check(i64 %self89, i64 %etag90), !dbg !339
  %cond92 = trunc i64 %call91 to i1, !dbg !339
  br i1 %cond92, label %then93, label %else94, !dbg !339

post.break:                                       ; No predecessors!
  br label %merge83, !dbg !339

then93:                                           ; preds = %merge83
  %funcs96 = load i64, ptr %funcs, align 8, !dbg !339
  %self97 = load i64, ptr %self, align 8, !dbg !339
  %a.ptr98 = inttoptr i64 %self97 to ptr, !dbg !339
  %call99 = call i64 @Parser.parse_foreign_fn_sig(ptr %a.ptr98), !dbg !339
  %call100 = call i64 @List.push(i64 %funcs96, i64 %call99), !dbg !339
  br label %merge95, !dbg !339

else94:                                           ; preds = %merge83
  %self101 = load i64, ptr %self, align 8, !dbg !339
  %self102 = load i64, ptr %self, align 8, !dbg !339
  %call103 = call i64 @Parser.cur_pos(i64 %self102), !dbg !339
  %call104 = call i64 @Parser.error(i64 %self101, i64 %call103, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64)), !dbg !339
  %self105 = load i64, ptr %self, align 8, !dbg !339
  %call106 = call i64 @Parser.at_end(i64 %self105), !dbg !339
  %not.cmp107 = icmp eq i64 %call106, 0, !dbg !339
  %not108 = zext i1 %not.cmp107 to i64, !dbg !339
  %cond109 = trunc i64 %not108 to i1, !dbg !339
  br i1 %cond109, label %then110, label %else111, !dbg !339

merge95:                                          ; preds = %merge112, %then93
  %ifval116 = phi i64 [ %call100, %then93 ], [ %ifval115, %merge112 ], !dbg !339
  %self117 = load i64, ptr %self, align 8, !dbg !339
  %call118 = call i64 @Parser.skip_newlines(i64 %self117), !dbg !339
  %cur = load i64, ptr %steps, align 8, !dbg !337
  %addaug = add i64 %cur, 1, !dbg !337
  store i64 %addaug, ptr %steps, align 8, !dbg !337
  br label %while.cond, !dbg !337

then110:                                          ; preds = %else94
  %self113 = load i64, ptr %self, align 8, !dbg !339
  %call114 = call i64 @Parser.advance(i64 %self113), !dbg !339
  br label %merge112, !dbg !339

else111:                                          ; preds = %else94
  br label %merge112, !dbg !339

merge112:                                         ; preds = %else111, %then110
  %ifval115 = phi i64 [ %call114, %then110 ], [ 0, %else111 ], !dbg !339
  br label %merge95, !dbg !339
}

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

define ptr @Parser.consume_annotations(ptr %0) !dbg !154 {
entry:
  %self = alloca ptr, align 8, !dbg !151
  store ptr %0, ptr %self, align 8, !dbg !151
  %self1 = load i64, ptr %self, align 8, !dbg !340
  %xm.ptr = inttoptr i64 %self1 to ptr, !dbg !340
  %fget = call i64 @Parser.__field_get_pending_annotations(ptr %xm.ptr), !dbg !340
  %anns = alloca i64, align 8, !dbg !340
  store i64 %fget, ptr %anns, align 8, !dbg !340
    #dbg_declare(ptr %anns, !156, !DIExpression(), !341)
  %call = call i64 @List.new(), !dbg !342
  %self2 = load i64, ptr %self, align 8, !dbg !342
  %fset = call i64 @Parser.__field_set_pending_annotations(i64 %self2, i64 %call), !dbg !342
  %ret.ptr = inttoptr i64 %fget to ptr, !dbg !153
  ret ptr %ret.ptr, !dbg !153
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

declare i64 @Token.__field_get_lexeme(i64)

declare i64 @Parser.cur(i64)

define i64 @Parser.parse_foreign_fn_sig(ptr %0) !dbg !343 {
entry:
  %self = alloca ptr, align 8, !dbg !338
  store ptr %0, ptr %self, align 8, !dbg !338
  %self1 = load i64, ptr %self, align 8, !dbg !349
  %etag = call i64 @TokenKind.KwFn(), !dbg !349
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !349
  %fn_pos = alloca i64, align 8, !dbg !349
  store i64 %call, ptr %fn_pos, align 8, !dbg !349
    #dbg_declare(ptr %fn_pos, !345, !DIExpression(), !350)
  %name = alloca ptr, align 8, !dbg !351
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !351
    #dbg_declare(ptr %name, !346, !DIExpression(), !352)
  %self2 = load i64, ptr %self, align 8, !dbg !351
  %etag3 = call i64 @TokenKind.Ident(), !dbg !351
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !351
  %cond = trunc i64 %call4 to i1, !dbg !351
  br i1 %cond, label %then, label %else, !dbg !351

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !353
  %call6 = call i64 @Parser.advance_lexeme(i64 %self5), !dbg !353
  store i64 %call6, ptr %name, align 8, !dbg !353
  br label %merge, !dbg !353

else:                                             ; preds = %entry
  %self7 = load i64, ptr %self, align 8, !dbg !353
  %self8 = load i64, ptr %self, align 8, !dbg !353
  %call9 = call i64 @Parser.cur_pos(i64 %self8), !dbg !353
  %call10 = call i64 @Parser.error(i64 %self7, i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64)), !dbg !353
  br label %merge, !dbg !353

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ %call10, %else ], !dbg !353
  %self11 = load i64, ptr %self, align 8, !dbg !353
  %etag12 = call i64 @TokenKind.LParen(), !dbg !353
  %call13 = call i64 @Parser.expect(i64 %self11, i64 %etag12), !dbg !353
  %self14 = load i64, ptr %self, align 8, !dbg !354
  %call15 = call i64 @Parser.parse_params(i64 %self14), !dbg !354
  %params = alloca i64, align 8, !dbg !354
  store i64 %call15, ptr %params, align 8, !dbg !354
    #dbg_declare(ptr %params, !347, !DIExpression(), !355)
  %self16 = load i64, ptr %self, align 8, !dbg !354
  %etag17 = call i64 @TokenKind.RParen(), !dbg !354
  %call18 = call i64 @Parser.check(i64 %self16, i64 %etag17), !dbg !354
  %cond19 = trunc i64 %call18 to i1, !dbg !354
  br i1 %cond19, label %then20, label %else21, !dbg !354

then20:                                           ; preds = %merge
  %self23 = load i64, ptr %self, align 8, !dbg !354
  %call24 = call i64 @Parser.advance(i64 %self23), !dbg !354
  br label %merge22, !dbg !354

else21:                                           ; preds = %merge
  br label %merge22, !dbg !354

merge22:                                          ; preds = %else21, %then20
  %ifval25 = phi i64 [ %call24, %then20 ], [ 0, %else21 ], !dbg !354
  %ret_type = alloca i64, align 8, !dbg !356
  %etag26 = call i64 @Option.None(), !dbg !356
  store i64 %etag26, ptr %ret_type, align 8, !dbg !356
    #dbg_declare(ptr %ret_type, !348, !DIExpression(), !357)
  %self27 = load i64, ptr %self, align 8, !dbg !356
  %etag28 = call i64 @TokenKind.Newline(), !dbg !356
  %call29 = call i64 @Parser.check(i64 %self27, i64 %etag28), !dbg !356
  %not.cmp = icmp eq i64 %call29, 0, !dbg !356
  %not = zext i1 %not.cmp to i64, !dbg !356
  %and.l = trunc i64 %not to i1, !dbg !356
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !356

and.rhs:                                          ; preds = %merge22
  %self30 = load i64, ptr %self, align 8, !dbg !356
  %etag31 = call i64 @TokenKind.EOF(), !dbg !356
  %call32 = call i64 @Parser.check(i64 %self30, i64 %etag31), !dbg !356
  %not.cmp33 = icmp eq i64 %call32, 0, !dbg !356
  %not34 = zext i1 %not.cmp33 to i64, !dbg !356
  %and.r = trunc i64 %not34 to i1, !dbg !356
  br label %and.merge, !dbg !356

and.merge:                                        ; preds = %and.rhs, %merge22
  %and = phi i64 [ 0, %merge22 ], [ %not34, %and.rhs ], !dbg !356
  %and.l35 = trunc i64 %and to i1, !dbg !356
  br i1 %and.l35, label %and.rhs36, label %and.merge37, !dbg !356

and.rhs36:                                        ; preds = %and.merge
  %self38 = load i64, ptr %self, align 8, !dbg !356
  %etag39 = call i64 @TokenKind.RBrace(), !dbg !356
  %call40 = call i64 @Parser.check(i64 %self38, i64 %etag39), !dbg !356
  %not.cmp41 = icmp eq i64 %call40, 0, !dbg !356
  %not42 = zext i1 %not.cmp41 to i64, !dbg !356
  %and.r43 = trunc i64 %not42 to i1, !dbg !356
  br label %and.merge37, !dbg !356

and.merge37:                                      ; preds = %and.rhs36, %and.merge
  %and44 = phi i64 [ 0, %and.merge ], [ %not42, %and.rhs36 ], !dbg !356
  %cond45 = trunc i64 %and44 to i1, !dbg !356
  br i1 %cond45, label %then46, label %else47, !dbg !356

then46:                                           ; preds = %and.merge37
  %self49 = load i64, ptr %self, align 8, !dbg !356
  %call50 = call i64 @Parser.is_type_start_token(i64 %self49), !dbg !356
  %cond51 = trunc i64 %call50 to i1, !dbg !356
  br i1 %cond51, label %then52, label %else53, !dbg !356

else47:                                           ; preds = %and.merge37
  br label %merge48, !dbg !358

merge48:                                          ; preds = %else47, %merge54
  %ifval58 = phi i64 [ %ifval57, %merge54 ], [ 0, %else47 ], !dbg !358
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !359
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !359
  store i64 %call, ptr %field, align 8, !dbg !359
  %name59 = load ptr, ptr %name, align 8, !dbg !359
  %v.i64 = ptrtoint ptr %name59 to i64, !dbg !359
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !359
  store i64 %v.i64, ptr %field60, align 8, !dbg !359
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !359
  store i64 %call15, ptr %field61, align 8, !dbg !359
  %ret_type62 = load i64, ptr %ret_type, align 8, !dbg !359
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !359
  store i64 %ret_type62, ptr %field63, align 8, !dbg !359
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !359
  ret i64 %struct.i64, !dbg !359

then52:                                           ; preds = %then46
  %tag = call i64 @Option.Some(), !dbg !358
  %self55 = load i64, ptr %self, align 8, !dbg !358
  %call56 = call i64 @Parser.parse_type(i64 %self55), !dbg !358
  %shl = shl i64 %call56, 8, !dbg !358
  %enum = or i64 %shl, %tag, !dbg !358
  store i64 %enum, ptr %ret_type, align 8, !dbg !358
  br label %merge54, !dbg !358

else53:                                           ; preds = %then46
  br label %merge54, !dbg !358

merge54:                                          ; preds = %else53, %then52
  %ifval57 = phi i64 [ %enum, %then52 ], [ 0, %else53 ], !dbg !358
  br label %merge48, !dbg !358
}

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
!44 = !DILocation(line: 134, column: 34, scope: !21)
!45 = !DILocation(line: 95, column: 13, scope: !21)
!46 = !DILocation(line: 131, column: 13, scope: !21)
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
!57 = !DILocation(line: 128, column: 13, scope: !21)
!58 = !DILocation(line: 139, column: 9, scope: !21)
!59 = distinct !DISubprogram(name: "Parser.parse_simple_annotation", linkageName: "Parser.parse_simple_annotation", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !60)
!60 = !{!61, !62, !63}
!61 = !DILocalVariable(name: "at_pos", scope: !59, file: !1, line: 147, type: !13)
!62 = !DILocalVariable(name: "name", scope: !59, file: !1, line: 152, type: !13)
!63 = !DILocalVariable(name: "section", scope: !59, file: !1, line: 184, type: !13)
!64 = !DILocation(line: 147, column: 9, scope: !59)
!65 = !DILocation(line: 147, scope: !59)
!66 = !DILocation(line: 150, column: 13, scope: !59)
!67 = !DILocation(line: 152, column: 9, scope: !59)
!68 = !DILocation(line: 152, scope: !59)
!69 = !DILocation(line: 155, column: 13, scope: !59)
!70 = !DILocation(line: 194, column: 13, scope: !59)
!71 = !DILocation(line: 189, column: 17, scope: !59)
!72 = !DILocation(line: 184, column: 21, scope: !59)
!73 = !DILocation(line: 184, scope: !59)
!74 = !DILocation(line: 186, column: 21, scope: !59)
!75 = !DILocation(line: 199, column: 13, scope: !59)
!76 = !DILocation(line: 204, column: 9, scope: !59)
!77 = distinct !DISubprogram(name: "Parser.parse_feature_decl", linkageName: "Parser.parse_feature_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !78)
!78 = !{!79, !80, !81, !82, !83}
!79 = !DILocalVariable(name: "feat_name", scope: !77, file: !1, line: 210, type: !13)
!80 = !DILocalVariable(name: "default_val", scope: !77, file: !1, line: 216, type: !13)
!81 = !DILocalVariable(name: "description", scope: !77, file: !1, line: 217, type: !13)
!82 = !DILocalVariable(name: "requires", scope: !77, file: !1, line: 218, type: !13)
!83 = !DILocalVariable(name: "key", scope: !77, file: !1, line: 227, type: !13)
!84 = !DILocation(line: 210, column: 9, scope: !77)
!85 = !DILocation(line: 210, scope: !77)
!86 = !DILocation(line: 212, column: 23, scope: !77)
!87 = !DILocation(line: 216, column: 9, scope: !77)
!88 = !DILocation(line: 216, scope: !77)
!89 = !DILocation(line: 217, column: 9, scope: !77)
!90 = !DILocation(line: 217, scope: !77)
!91 = !DILocation(line: 218, column: 9, scope: !77)
!92 = !DILocation(line: 218, scope: !77)
!93 = !DILocation(line: 220, column: 9, scope: !77)
!94 = !DILocation(line: 252, column: 25, scope: !77)
!95 = !DILocation(line: 264, column: 9, scope: !77)
!96 = !DILocation(line: 222, column: 47, scope: !77)
!97 = !DILocation(line: 225, column: 17, scope: !77)
!98 = !DILocation(line: 227, column: 13, scope: !77)
!99 = !DILocation(line: 227, scope: !77)
!100 = !DILocation(line: 234, column: 33, scope: !77)
!101 = !DILocation(line: 231, column: 33, scope: !77)
!102 = !DILocation(line: 241, column: 33, scope: !77)
!103 = !DILocation(line: 247, column: 17, scope: !77)
!104 = distinct !DISubprogram(name: "Parser.parse_fn_decl", linkageName: "Parser.parse_fn_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !105)
!105 = !{!106, !107, !108, !109, !110, !111, !112, !113, !114, !115, !116}
!106 = !DILocalVariable(name: "fn_pos", scope: !104, file: !1, line: 268, type: !13)
!107 = !DILocalVariable(name: "name", scope: !104, file: !1, line: 269, type: !13)
!108 = !DILocalVariable(name: "type_params", scope: !104, file: !1, line: 276, type: !13)
!109 = !DILocalVariable(name: "params", scope: !104, file: !1, line: 277, type: !13)
!110 = !DILocalVariable(name: "open_steps", scope: !104, file: !1, line: 283, type: !13)
!111 = !DILocalVariable(name: "close_steps", scope: !104, file: !1, line: 298, type: !13)
!112 = !DILocalVariable(name: "ret_type", scope: !104, file: !1, line: 308, type: !13)
!113 = !DILocalVariable(name: "where_clauses", scope: !104, file: !1, line: 320, type: !13)
!114 = !DILocalVariable(name: "has_body", scope: !104, file: !1, line: 326, type: !13)
!115 = !DILocalVariable(name: "body_block", scope: !104, file: !1, line: 327, type: !13)
!116 = !DILocalVariable(name: "body", scope: !104, file: !1, line: 328, type: !13)
!117 = !DILocation(line: 268, column: 9, scope: !104)
!118 = !DILocation(line: 268, scope: !104)
!119 = !DILocation(line: 269, column: 9, scope: !104)
!120 = !DILocation(line: 269, scope: !104)
!121 = !DILocation(line: 271, column: 18, scope: !104)
!122 = !DILocation(line: 276, column: 9, scope: !104)
!123 = !DILocation(line: 276, scope: !104)
!124 = !DILocation(line: 277, column: 9, scope: !104)
!125 = !DILocation(line: 277, scope: !104)
!126 = !DILocation(line: 280, column: 20, scope: !104)
!127 = !DILocation(line: 283, column: 13, scope: !104)
!128 = !DILocation(line: 283, scope: !104)
!129 = !DILocation(line: 284, column: 13, scope: !104)
!130 = !DILocation(line: 290, column: 24, scope: !104)
!131 = !DILocation(line: 286, column: 28, scope: !104)
!132 = !DILocation(line: 301, column: 29, scope: !104)
!133 = !DILocation(line: 308, column: 9, scope: !104)
!134 = !DILocation(line: 308, scope: !104)
!135 = !DILocation(line: 298, column: 13, scope: !104)
!136 = !DILocation(line: 298, scope: !104)
!137 = !DILocation(line: 299, column: 13, scope: !104)
!138 = !DILocation(line: 311, column: 26, scope: !104)
!139 = !DILocation(line: 320, column: 9, scope: !104)
!140 = !DILocation(line: 320, scope: !104)
!141 = !DILocation(line: 322, column: 27, scope: !104)
!142 = !DILocation(line: 326, column: 9, scope: !104)
!143 = !DILocation(line: 326, scope: !104)
!144 = !DILocation(line: 327, column: 9, scope: !104)
!145 = !DILocation(line: 327, scope: !104)
!146 = !DILocation(line: 328, column: 9, scope: !104)
!147 = !DILocation(line: 328, scope: !104)
!148 = !DILocation(line: 330, column: 24, scope: !104)
!149 = !DILocation(line: 331, column: 22, scope: !104)
!150 = !DILocation(line: 332, column: 18, scope: !104)
!151 = !DILocation(line: 335, column: 9, scope: !104)
!152 = distinct !DISubprogram(name: "Parser.warn_unsupported_annotations", linkageName: "Parser.warn_unsupported_annotations", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!153 = !DILocation(line: 355, column: 9, scope: !154)
!154 = distinct !DISubprogram(name: "Parser.consume_annotations", linkageName: "Parser.consume_annotations", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !155)
!155 = !{!156}
!156 = !DILocalVariable(name: "anns", scope: !154, file: !1, line: 353, type: !13)
!157 = !DILocation(line: 362, column: 38, scope: !152)
!158 = distinct !DISubprogram(name: "Parser.parse_struct_decl", linkageName: "Parser.parse_struct_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !159)
!159 = !{!160, !161, !162, !163, !164, !165, !166, !167, !168, !169, !170, !171, !172, !173, !174}
!160 = !DILocalVariable(name: "struct_pos", scope: !158, file: !1, line: 367, type: !13)
!161 = !DILocalVariable(name: "name", scope: !158, file: !1, line: 368, type: !13)
!162 = !DILocalVariable(name: "type_params", scope: !158, file: !1, line: 374, type: !13)
!163 = !DILocalVariable(name: "fields", scope: !158, file: !1, line: 379, type: !13)
!164 = !DILocalVariable(name: "methods", scope: !158, file: !1, line: 380, type: !13)
!165 = !DILocalVariable(name: "embeds", scope: !158, file: !1, line: 381, type: !13)
!166 = !DILocalVariable(name: "rb", scope: !158, file: !1, line: 382, type: !13)
!167 = !DILocalVariable(name: "steps", scope: !158, file: !1, line: 383, type: !13)
!168 = !DILocalVariable(name: "before", scope: !158, file: !1, line: 399, type: !13)
!169 = !DILocalVariable(name: "member_pub", scope: !158, file: !1, line: 400, type: !13)
!170 = !DILocalVariable(name: "eff_name", scope: !158, file: !1, line: 410, type: !13)
!171 = !DILocalVariable(name: "field_pos", scope: !158, file: !1, line: 413, type: !13)
!172 = !DILocalVariable(name: "field_name", scope: !158, file: !1, line: 414, type: !13)
!173 = !DILocalVariable(name: "field_type", scope: !158, file: !1, line: 415, type: !13)
!174 = !DILocalVariable(name: "default_value", scope: !158, file: !1, line: 429, type: !13)
!175 = !DILocation(line: 367, column: 9, scope: !158)
!176 = !DILocation(line: 367, scope: !158)
!177 = !DILocation(line: 368, column: 9, scope: !158)
!178 = !DILocation(line: 368, scope: !158)
!179 = !DILocation(line: 370, column: 18, scope: !158)
!180 = !DILocation(line: 374, column: 9, scope: !158)
!181 = !DILocation(line: 374, scope: !158)
!182 = !DILocation(line: 379, column: 9, scope: !158)
!183 = !DILocation(line: 379, scope: !158)
!184 = !DILocation(line: 380, column: 9, scope: !158)
!185 = !DILocation(line: 380, scope: !158)
!186 = !DILocation(line: 381, column: 9, scope: !158)
!187 = !DILocation(line: 381, scope: !158)
!188 = !DILocation(line: 382, column: 9, scope: !158)
!189 = !DILocation(line: 382, scope: !158)
!190 = !DILocation(line: 383, column: 9, scope: !158)
!191 = !DILocation(line: 383, scope: !158)
!192 = !DILocation(line: 384, column: 9, scope: !158)
!193 = !DILocation(line: 443, column: 17, scope: !158)
!194 = !DILocation(line: 387, column: 17, scope: !158)
!195 = !DILocation(line: 389, column: 19, scope: !158)
!196 = !DILocation(line: 392, column: 17, scope: !158)
!197 = !DILocation(line: 396, column: 17, scope: !158)
!198 = !DILocation(line: 399, column: 13, scope: !158)
!199 = !DILocation(line: 399, scope: !158)
!200 = !DILocation(line: 400, column: 13, scope: !158)
!201 = !DILocation(line: 400, scope: !158)
!202 = !DILocation(line: 402, column: 28, scope: !158)
!203 = !DILocation(line: 410, column: 17, scope: !158)
!204 = !DILocation(line: 410, scope: !158)
!205 = !DILocation(line: 413, column: 17, scope: !158)
!206 = !DILocation(line: 413, scope: !158)
!207 = !DILocation(line: 414, column: 17, scope: !158)
!208 = !DILocation(line: 414, scope: !158)
!209 = !DILocation(line: 415, column: 17, scope: !158)
!210 = !DILocation(line: 415, scope: !158)
!211 = !DILocation(line: 432, column: 35, scope: !158)
!212 = !DILocation(line: 419, column: 36, scope: !158)
!213 = !DILocation(line: 426, column: 36, scope: !158)
!214 = !DILocation(line: 429, column: 17, scope: !158)
!215 = !DILocation(line: 429, scope: !158)
!216 = !DILocation(line: 465, column: 9, scope: !158)
!217 = distinct !DISubprogram(name: "Parser.parse_enum_decl", linkageName: "Parser.parse_enum_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !218)
!218 = !{!219, !220, !221, !222, !223, !224, !225, !226, !227, !228, !229}
!219 = !DILocalVariable(name: "enum_pos", scope: !217, file: !1, line: 477, type: !13)
!220 = !DILocalVariable(name: "name", scope: !217, file: !1, line: 478, type: !13)
!221 = !DILocalVariable(name: "type_params", scope: !217, file: !1, line: 484, type: !13)
!222 = !DILocalVariable(name: "variants", scope: !217, file: !1, line: 489, type: !13)
!223 = !DILocalVariable(name: "rb", scope: !217, file: !1, line: 490, type: !13)
!224 = !DILocalVariable(name: "steps", scope: !217, file: !1, line: 491, type: !13)
!225 = !DILocalVariable(name: "before", scope: !217, file: !1, line: 507, type: !13)
!226 = !DILocalVariable(name: "variant_pos", scope: !217, file: !1, line: 522, type: !13)
!227 = !DILocalVariable(name: "variant_name", scope: !217, file: !1, line: 523, type: !13)
!228 = !DILocalVariable(name: "types", scope: !217, file: !1, line: 524, type: !13)
!229 = !DILocalVariable(name: "tuple_steps", scope: !217, file: !1, line: 527, type: !13)
!230 = !DILocation(line: 477, column: 9, scope: !217)
!231 = !DILocation(line: 477, scope: !217)
!232 = !DILocation(line: 478, column: 9, scope: !217)
!233 = !DILocation(line: 478, scope: !217)
!234 = !DILocation(line: 480, column: 18, scope: !217)
!235 = !DILocation(line: 484, column: 9, scope: !217)
!236 = !DILocation(line: 484, scope: !217)
!237 = !DILocation(line: 489, column: 9, scope: !217)
!238 = !DILocation(line: 489, scope: !217)
!239 = !DILocation(line: 490, column: 9, scope: !217)
!240 = !DILocation(line: 490, scope: !217)
!241 = !DILocation(line: 491, column: 9, scope: !217)
!242 = !DILocation(line: 491, scope: !217)
!243 = !DILocation(line: 492, column: 9, scope: !217)
!244 = !DILocation(line: 537, column: 29, scope: !217)
!245 = !DILocation(line: 495, column: 17, scope: !217)
!246 = !DILocation(line: 497, column: 19, scope: !217)
!247 = !DILocation(line: 500, column: 17, scope: !217)
!248 = !DILocation(line: 504, column: 17, scope: !217)
!249 = !DILocation(line: 507, column: 13, scope: !217)
!250 = !DILocation(line: 507, scope: !217)
!251 = !DILocation(line: 510, column: 17, scope: !217)
!252 = !DILocation(line: 519, column: 17, scope: !217)
!253 = !DILocation(line: 522, column: 13, scope: !217)
!254 = !DILocation(line: 522, scope: !217)
!255 = !DILocation(line: 523, column: 13, scope: !217)
!256 = !DILocation(line: 523, scope: !217)
!257 = !DILocation(line: 524, column: 13, scope: !217)
!258 = !DILocation(line: 524, scope: !217)
!259 = !DILocation(line: 527, column: 17, scope: !217)
!260 = !DILocation(line: 527, scope: !217)
!261 = !DILocation(line: 528, column: 17, scope: !217)
!262 = !DILocation(line: 531, column: 25, scope: !217)
!263 = !DILocation(line: 533, column: 33, scope: !217)
!264 = !DILocation(line: 568, column: 9, scope: !217)
!265 = distinct !DISubprogram(name: "Parser.parse_bitfield_decl", linkageName: "Parser.parse_bitfield_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !266)
!266 = !{!267, !268, !269, !270, !271, !272, !273, !274, !275, !276, !277, !278}
!267 = !DILocalVariable(name: "bf_pos", scope: !265, file: !1, line: 583, type: !13)
!268 = !DILocalVariable(name: "name", scope: !265, file: !1, line: 584, type: !13)
!269 = !DILocalVariable(name: "backing", scope: !265, file: !1, line: 592, type: !13)
!270 = !DILocalVariable(name: "fields", scope: !265, file: !1, line: 608, type: !13)
!271 = !DILocalVariable(name: "rb", scope: !265, file: !1, line: 609, type: !13)
!272 = !DILocalVariable(name: "steps", scope: !265, file: !1, line: 610, type: !13)
!273 = !DILocalVariable(name: "field_pos", scope: !265, file: !1, line: 626, type: !13)
!274 = !DILocalVariable(name: "field_name", scope: !265, file: !1, line: 627, type: !13)
!275 = !DILocalVariable(name: "hi", scope: !265, file: !1, line: 643, type: !13)
!276 = !DILocalVariable(name: "lo", scope: !265, file: !1, line: 644, type: !13)
!277 = !DILocalVariable(name: "hi_lit", scope: !265, file: !1, line: 646, type: !13)
!278 = !DILocalVariable(name: "lo_lit", scope: !265, file: !1, line: 651, type: !13)
!279 = !DILocation(line: 583, column: 9, scope: !265)
!280 = !DILocation(line: 583, scope: !265)
!281 = !DILocation(line: 584, column: 9, scope: !265)
!282 = !DILocation(line: 584, scope: !265)
!283 = !DILocation(line: 586, column: 18, scope: !265)
!284 = !DILocation(line: 592, column: 9, scope: !265)
!285 = !DILocation(line: 592, scope: !265)
!286 = !DILocation(line: 596, column: 25, scope: !265)
!287 = !DILocation(line: 608, column: 9, scope: !265)
!288 = !DILocation(line: 608, scope: !265)
!289 = !DILocation(line: 609, column: 9, scope: !265)
!290 = !DILocation(line: 609, scope: !265)
!291 = !DILocation(line: 610, column: 9, scope: !265)
!292 = !DILocation(line: 610, scope: !265)
!293 = !DILocation(line: 611, column: 9, scope: !265)
!294 = !DILocation(line: 658, column: 24, scope: !265)
!295 = !DILocation(line: 614, column: 17, scope: !265)
!296 = !DILocation(line: 616, column: 19, scope: !265)
!297 = !DILocation(line: 619, column: 17, scope: !265)
!298 = !DILocation(line: 623, column: 17, scope: !265)
!299 = !DILocation(line: 626, column: 13, scope: !265)
!300 = !DILocation(line: 626, scope: !265)
!301 = !DILocation(line: 627, column: 13, scope: !265)
!302 = !DILocation(line: 627, scope: !265)
!303 = !DILocation(line: 629, column: 28, scope: !265)
!304 = !DILocation(line: 632, column: 17, scope: !265)
!305 = !DILocation(line: 636, column: 17, scope: !265)
!306 = !DILocation(line: 643, column: 13, scope: !265)
!307 = !DILocation(line: 643, scope: !265)
!308 = !DILocation(line: 644, column: 13, scope: !265)
!309 = !DILocation(line: 644, scope: !265)
!310 = !DILocation(line: 646, column: 17, scope: !265)
!311 = !DILocation(line: 646, scope: !265)
!312 = !DILocation(line: 647, column: 20, scope: !265)
!313 = !DILocation(line: 651, column: 25, scope: !265)
!314 = !DILocation(line: 651, scope: !265)
!315 = !DILocation(line: 652, column: 28, scope: !265)
!316 = !DILocation(line: 675, column: 9, scope: !265)
!317 = distinct !DISubprogram(name: "Parser.parse_foreign_block", linkageName: "Parser.parse_foreign_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !318)
!318 = !{!319, !320, !321, !322, !323}
!319 = !DILocalVariable(name: "abi", scope: !317, file: !1, line: 690, type: !13)
!320 = !DILocalVariable(name: "link_lib", scope: !317, file: !1, line: 700, type: !13)
!321 = !DILocalVariable(name: "lex", scope: !317, file: !1, line: 703, type: !13)
!322 = !DILocalVariable(name: "funcs", scope: !317, file: !1, line: 720, type: !13)
!323 = !DILocalVariable(name: "steps", scope: !317, file: !1, line: 721, type: !13)
!324 = !DILocation(line: 690, column: 9, scope: !317)
!325 = !DILocation(line: 690, scope: !317)
!326 = !DILocation(line: 692, column: 17, scope: !317)
!327 = !DILocation(line: 700, column: 9, scope: !317)
!328 = !DILocation(line: 700, scope: !317)
!329 = !DILocation(line: 703, column: 13, scope: !317)
!330 = !DILocation(line: 703, scope: !317)
!331 = !DILocation(line: 708, column: 30, scope: !317)
!332 = !DILocation(line: 720, column: 9, scope: !317)
!333 = !DILocation(line: 720, scope: !317)
!334 = !DILocation(line: 721, column: 9, scope: !317)
!335 = !DILocation(line: 721, scope: !317)
!336 = !DILocation(line: 722, column: 9, scope: !317)
!337 = !DILocation(line: 736, column: 19, scope: !317)
!338 = !DILocation(line: 740, column: 9, scope: !317)
!339 = !DILocation(line: 725, column: 17, scope: !317)
!340 = !DILocation(line: 353, column: 9, scope: !154)
!341 = !DILocation(line: 353, scope: !154)
!342 = !DILocation(line: 354, column: 34, scope: !154)
!343 = distinct !DISubprogram(name: "Parser.parse_foreign_fn_sig", linkageName: "Parser.parse_foreign_fn_sig", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !344)
!344 = !{!345, !346, !347, !348}
!345 = !DILocalVariable(name: "fn_pos", scope: !343, file: !1, line: 749, type: !13)
!346 = !DILocalVariable(name: "name", scope: !343, file: !1, line: 750, type: !13)
!347 = !DILocalVariable(name: "params", scope: !343, file: !1, line: 757, type: !13)
!348 = !DILocalVariable(name: "ret_type", scope: !343, file: !1, line: 762, type: !13)
!349 = !DILocation(line: 749, column: 9, scope: !343)
!350 = !DILocation(line: 749, scope: !343)
!351 = !DILocation(line: 750, column: 9, scope: !343)
!352 = !DILocation(line: 750, scope: !343)
!353 = !DILocation(line: 752, column: 18, scope: !343)
!354 = !DILocation(line: 757, column: 9, scope: !343)
!355 = !DILocation(line: 757, scope: !343)
!356 = !DILocation(line: 762, column: 9, scope: !343)
!357 = !DILocation(line: 762, scope: !343)
!358 = !DILocation(line: 765, column: 26, scope: !343)
!359 = !DILocation(line: 768, column: 9, scope: !343)
