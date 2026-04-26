; ModuleID = 'bootstrap/stage2/src/parser/decl.vl'
source_filename = "bootstrap/stage2/src/parser/decl.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"type argument parser exceeded step budget\00" }>
@.vstr.1 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"expected type argument\00" }>
@.vstr.2 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"feature\00" }>
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"struct\00" }>
@.vstr.5 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"enum\00" }>
@.vstr.6 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"bitfield\00" }>
@.vstr.7 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"register\00" }>
@.vstr.8 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"periph\00" }>
@.vstr.9 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"impl\00" }>
@.vstr.10 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"trait\00" }>
@.vstr.11 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"use\00" }>
@.vstr.12 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"test\00" }>
@.vstr.13 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"type\00" }>
@.vstr.14 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"const\00" }>
@.vstr.15 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"var\00" }>
@.vstr.16 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"expected declaration, got \00" }>
@.vstr.17 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"token_name(self.cur_kind())}\00" }>
@.vstr.18 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.19 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"expected function name\00" }>
@.vstr.20 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"expected '(' after function name\00" }>
@.vstr.21 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"expected ')' after parameters\00" }>
@.vstr.22 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"expected return type\00" }>
@.vstr.23 = internal constant <{ i64, [50 x i8] }> <{ i64 49, [50 x i8] c"annotations are not supported on this declaration\00" }>
@.vstr.24 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.25 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"expected struct name\00" }>
@.vstr.26 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.27 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"struct parser exceeded step budget\00" }>
@.vstr.28 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"missing '\00" }>
@.vstr.29 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"' before declaration\00" }>
@.vstr.30 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.31 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"expected field type\00" }>
@.vstr.32 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"expected ':' after field name\00" }>
@.vstr.33 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"expected struct field or method\00" }>
@.vstr.34 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"struct parser made no progress\00" }>
@.vstr.35 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"expected '\00" }>
@.vstr.36 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"' to close struct\00" }>
@.vstr.37 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.38 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"expected enum name\00" }>
@.vstr.39 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.40 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"enum parser exceeded step budget\00" }>
@.vstr.41 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"missing '\00" }>
@.vstr.42 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"' before declaration\00" }>
@.vstr.43 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"expected enum variant name\00" }>
@.vstr.44 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"enum tuple parser exceeded step budget\00" }>
@.vstr.45 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"expected enum variant type\00" }>
@.vstr.46 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"enum parser made no progress\00" }>
@.vstr.47 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"expected '\00" }>
@.vstr.48 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"' to close enum\00" }>
@.vstr.49 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.50 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"expected bitfield name\00" }>
@.vstr.51 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.52 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"expected backing type after ':'\00" }>
@.vstr.53 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"expected ':' after bitfield name\00" }>
@.vstr.54 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.55 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"bitfield parser exceeded step budget\00" }>
@.vstr.56 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"missing '\00" }>
@.vstr.57 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"' before declaration\00" }>
@.vstr.58 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.59 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"expected field name\00" }>
@.vstr.60 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"expected low bit index after ':'\00" }>
@.vstr.61 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"expected bit index\00" }>
@.vstr.62 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"expected '\00" }>
@.vstr.63 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"' to close bitfield\00" }>
@.vstr.64 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"isolated:\00" }>
@.vstr.65 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"duplicate isolated annotation on foreign block\00" }>
@.vstr.66 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"capabilities:\00" }>
@.vstr.67 = internal constant <{ i64, [51 x i8] }> <{ i64 50, [51 x i8] c"duplicate capabilities annotation on foreign block\00" }>
@.vstr.68 = internal constant <{ i64, [75 x i8] }> <{ i64 74, [75 x i8] c"annotation not supported on foreign block (only isolated and capabilities)\00" }>
@.vstr.69 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"C\00" }>
@.vstr.70 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"expected ABI string after 'foreign' (e.g. \22C\22)\00" }>
@.vstr.71 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"C\00" }>
@.vstr.72 = internal constant <{ i64, [55 x i8] }> <{ i64 54, [55 x i8] c"only \22C\22 ABI is currently supported for foreign blocks\00" }>
@.vstr.73 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.74 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"link\00" }>
@.vstr.75 = internal constant <{ i64, [46 x i8] }> <{ i64 45, [46 x i8] c"expected library name string inside link(...)\00" }>
@.vstr.76 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"foreign block parser exceeded step budget\00" }>
@.vstr.77 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"expected 'fn' inside foreign block\00" }>
@.vstr.78 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.79 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"expected foreign function name\00" }>

declare i64 @str_eq(ptr, ptr)

declare i64 @strlen(ptr)

declare i64 @byte_at(ptr, i64)

define internal i1 @__fb_str_starts_with(ptr %0, ptr %1) !dbg !2 {
entry:
  %s = alloca ptr, align 8
  store ptr %0, ptr %s, align 8
  %prefix = alloca ptr, align 8
  store ptr %1, ptr %prefix, align 8
  %s1 = load ptr, ptr %s, align 8, !dbg !10
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !10
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !10
  %call = call i64 @strlen(ptr %a.ptr), !dbg !10
  %slen = alloca i64, align 8, !dbg !10
  store i64 %call, ptr %slen, align 8, !dbg !10
    #dbg_declare(ptr %slen, !6, !DIExpression(), !11)
  %prefix2 = load ptr, ptr %prefix, align 8, !dbg !12
  %v.i643 = ptrtoint ptr %prefix2 to i64, !dbg !12
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !12
  %call5 = call i64 @strlen(ptr %a.ptr4), !dbg !12
  %plen = alloca i64, align 8, !dbg !12
  store i64 %call5, ptr %plen, align 8, !dbg !12
    #dbg_declare(ptr %plen, !8, !DIExpression(), !13)
  %lt = icmp slt i64 %call, %call5, !dbg !12
  %lt.i64 = zext i1 %lt to i64, !dbg !12
  %cond = trunc i64 %lt.i64 to i1, !dbg !12
  br i1 %cond, label %then, label %else, !dbg !12

then:                                             ; preds = %entry
  ret i1 false, !dbg !14

else:                                             ; preds = %entry
  br label %merge, !dbg !14

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !15
  store i64 0, ptr %i, align 8, !dbg !15
    #dbg_declare(ptr %i, !9, !DIExpression(), !16)
  br label %while.cond, !dbg !17

while.cond:                                       ; preds = %merge23, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !17
  %lt7 = icmp slt i64 %i6, %call5, !dbg !17
  %lt.i648 = zext i1 %lt7 to i64, !dbg !17
  %cond9 = trunc i64 %lt.i648 to i1, !dbg !17
  br i1 %cond9, label %while.body, label %while.end, !dbg !17

while.body:                                       ; preds = %while.cond
  %s10 = load ptr, ptr %s, align 8, !dbg !17
  %v.i6411 = ptrtoint ptr %s10 to i64, !dbg !17
  %i12 = load i64, ptr %i, align 8, !dbg !17
  %a.ptr13 = inttoptr i64 %v.i6411 to ptr, !dbg !17
  %call14 = call i64 @byte_at(ptr %a.ptr13, i64 %i12), !dbg !17
  %prefix15 = load ptr, ptr %prefix, align 8, !dbg !17
  %v.i6416 = ptrtoint ptr %prefix15 to i64, !dbg !17
  %i17 = load i64, ptr %i, align 8, !dbg !17
  %a.ptr18 = inttoptr i64 %v.i6416 to ptr, !dbg !17
  %call19 = call i64 @byte_at(ptr %a.ptr18, i64 %i17), !dbg !17
  %ne = icmp ne i64 %call14, %call19, !dbg !17
  %ne.i64 = zext i1 %ne to i64, !dbg !17
  %cond20 = trunc i64 %ne.i64 to i1, !dbg !17
  br i1 %cond20, label %then21, label %else22, !dbg !17

while.end:                                        ; preds = %while.cond
  ret i1 true, !dbg !18

then21:                                           ; preds = %while.body
  ret i1 false, !dbg !19

else22:                                           ; preds = %while.body
  br label %merge23, !dbg !19

merge23:                                          ; preds = %else22
  %i24 = load i64, ptr %i, align 8, !dbg !20
  %add = add i64 %i24, 1, !dbg !20
  store i64 %add, ptr %i, align 8, !dbg !20
  br label %while.cond, !dbg !20
}

define ptr @Parser.parse_string_content(ptr %0) !dbg !21 {
entry:
  %self = alloca ptr, align 8, !dbg !18
  store ptr %0, ptr %self, align 8, !dbg !18
  %self1 = load i64, ptr %self, align 8, !dbg !22
  %call = call i64 @Parser.advance_lexeme(i64 %self1), !dbg !22
  %ret.ptr = inttoptr i64 %call to ptr, !dbg !22
  ret ptr %ret.ptr, !dbg !22
}

declare i64 @Parser.advance_lexeme(i64)

define i64 @Parser.empty_block(ptr %0, i64 %1) !dbg !23 {
entry:
  %self = alloca ptr, align 8, !dbg !22
  store ptr %0, ptr %self, align 8, !dbg !22
  %pos = alloca i64, align 8, !dbg !22
  store i64 %1, ptr %pos, align 8, !dbg !22
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !24
  %call = call i64 @List.new(), !dbg !24
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !24
  store i64 %call, ptr %field, align 8, !dbg !24
  %pos1 = load i64, ptr %pos, align 8, !dbg !24
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !24
  store i64 %pos1, ptr %field2, align 8, !dbg !24
  %pos3 = load i64, ptr %pos, align 8, !dbg !24
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !24
  store i64 %pos3, ptr %field4, align 8, !dbg !24
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !24
  ret i64 %struct.i64, !dbg !24
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define i64 @Parser.empty_use_decl(ptr %0, i64 %1) !dbg !25 {
entry:
  %self = alloca ptr, align 8, !dbg !24
  store ptr %0, ptr %self, align 8, !dbg !24
  %pos = alloca i64, align 8, !dbg !24
  store i64 %1, ptr %pos, align 8, !dbg !24
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !26
  %pos1 = load i64, ptr %pos, align 8, !dbg !26
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !26
  store i64 %pos1, ptr %field, align 8, !dbg !26
  %call = call i64 @List.new(), !dbg !26
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !26
  store i64 %call, ptr %field2, align 8, !dbg !26
  %call3 = call i64 @List.new(), !dbg !26
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !26
  store i64 %call3, ptr %field4, align 8, !dbg !26
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !26
  ret i64 %struct.i64, !dbg !26
}

define void @Parser.skip_type_args(ptr %0) !dbg !27 {
entry:
  %self = alloca ptr, align 8, !dbg !26
  store ptr %0, ptr %self, align 8, !dbg !26
  %self1 = load i64, ptr %self, align 8, !dbg !26
  %etag = call i64 @TokenKind.Lt(), !dbg !26
  %call = call i64 @Parser.check(i64 %self1, i64 %etag), !dbg !26
  %not.cmp = icmp eq i64 %call, 0, !dbg !26
  %not = zext i1 %not.cmp to i64, !dbg !26
  %cond = trunc i64 %not to i1, !dbg !26
  br i1 %cond, label %then, label %else, !dbg !26

then:                                             ; preds = %entry
  ret void, !dbg !30

else:                                             ; preds = %entry
  br label %merge, !dbg !30

merge:                                            ; preds = %else
  %self2 = load i64, ptr %self, align 8, !dbg !30
  %call3 = call i64 @Parser.advance(i64 %self2), !dbg !30
  %steps = alloca i64, align 8, !dbg !31
  store i64 0, ptr %steps, align 8, !dbg !31
    #dbg_declare(ptr %steps, !29, !DIExpression(), !32)
  br label %while.cond, !dbg !33

while.cond:                                       ; preds = %merge46, %merge
  %self4 = load i64, ptr %self, align 8, !dbg !33
  %etag5 = call i64 @TokenKind.Gt(), !dbg !33
  %call6 = call i64 @Parser.check(i64 %self4, i64 %etag5), !dbg !33
  %not.cmp7 = icmp eq i64 %call6, 0, !dbg !33
  %not8 = zext i1 %not.cmp7 to i64, !dbg !33
  %and.l = trunc i64 %not8 to i1, !dbg !33
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !33

while.body:                                       ; preds = %and.merge
  %steps14 = load i64, ptr %steps, align 8, !dbg !33
  %ge = icmp sge i64 %steps14, 256, !dbg !33
  %ge.i64 = zext i1 %ge to i64, !dbg !33
  %cond15 = trunc i64 %ge.i64 to i1, !dbg !33
  br i1 %cond15, label %then16, label %else17, !dbg !33

while.end:                                        ; preds = %then35, %then16, %and.merge
  %self65 = load i64, ptr %self, align 8, !dbg !34
  %etag66 = call i64 @TokenKind.Gt(), !dbg !34
  %call67 = call i64 @Parser.expect(i64 %self65, i64 %etag66), !dbg !34
  ret void, !dbg !34

and.rhs:                                          ; preds = %while.cond
  %self9 = load i64, ptr %self, align 8, !dbg !33
  %call10 = call i64 @Parser.at_end(i64 %self9), !dbg !33
  %not.cmp11 = icmp eq i64 %call10, 0, !dbg !33
  %not12 = zext i1 %not.cmp11 to i64, !dbg !33
  %and.r = trunc i64 %not12 to i1, !dbg !33
  br label %and.merge, !dbg !33

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not12, %and.rhs ], !dbg !33
  %cond13 = trunc i64 %and to i1, !dbg !33
  br i1 %cond13, label %while.body, label %while.end, !dbg !33

then16:                                           ; preds = %while.body
  %self19 = load i64, ptr %self, align 8, !dbg !33
  %self20 = load i64, ptr %self, align 8, !dbg !33
  %call21 = call i64 @Parser.cur_pos(i64 %self20), !dbg !33
  %call22 = call i64 @Parser.error(i64 %self19, i64 %call21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !33
  br label %while.end, !dbg !35

else17:                                           ; preds = %while.body
  br label %merge18, !dbg !35

merge18:                                          ; preds = %else17, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else17 ], !dbg !35
  %steps23 = load i64, ptr %steps, align 8, !dbg !35
  %gt = icmp sgt i64 %steps23, 0, !dbg !35
  %gt.i64 = zext i1 %gt to i64, !dbg !35
  %cond24 = trunc i64 %gt.i64 to i1, !dbg !35
  br i1 %cond24, label %then25, label %else26, !dbg !35

post.break:                                       ; No predecessors!
  br label %merge18, !dbg !35

then25:                                           ; preds = %merge18
  %self28 = load i64, ptr %self, align 8, !dbg !35
  %etag29 = call i64 @TokenKind.Comma(), !dbg !35
  %call30 = call i64 @Parser.expect(i64 %self28, i64 %etag29), !dbg !35
  %self31 = load i64, ptr %self, align 8, !dbg !35
  %etag32 = call i64 @TokenKind.Gt(), !dbg !35
  %call33 = call i64 @Parser.check(i64 %self31, i64 %etag32), !dbg !35
  %cond34 = trunc i64 %call33 to i1, !dbg !35
  br i1 %cond34, label %then35, label %else36, !dbg !35

else26:                                           ; preds = %merge18
  br label %merge27, !dbg !36

merge27:                                          ; preds = %else26, %merge37
  %ifval40 = phi i64 [ %ifval39, %merge37 ], [ 0, %else26 ], !dbg !36
  %self41 = load i64, ptr %self, align 8, !dbg !36
  %call42 = call i64 @Parser.is_type_start_token(i64 %self41), !dbg !36
  %cond43 = trunc i64 %call42 to i1, !dbg !36
  br i1 %cond43, label %then44, label %else45, !dbg !36

then35:                                           ; preds = %then25
  br label %while.end, !dbg !36

else36:                                           ; preds = %then25
  br label %merge37, !dbg !36

merge37:                                          ; preds = %else36, %post.break38
  %ifval39 = phi i64 [ 0, %post.break38 ], [ 0, %else36 ], !dbg !36
  br label %merge27, !dbg !36

post.break38:                                     ; No predecessors!
  br label %merge37, !dbg !36

then44:                                           ; preds = %merge27
  %self47 = load i64, ptr %self, align 8, !dbg !36
  %call48 = call i64 @Parser.parse_type(i64 %self47), !dbg !36
  br label %merge46, !dbg !36

else45:                                           ; preds = %merge27
  %self49 = load i64, ptr %self, align 8, !dbg !36
  %self50 = load i64, ptr %self, align 8, !dbg !36
  %call51 = call i64 @Parser.cur_pos(i64 %self50), !dbg !36
  %call52 = call i64 @Parser.error(i64 %self49, i64 %call51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !36
  %self53 = load i64, ptr %self, align 8, !dbg !36
  %call54 = call i64 @Parser.at_end(i64 %self53), !dbg !36
  %not.cmp55 = icmp eq i64 %call54, 0, !dbg !36
  %not56 = zext i1 %not.cmp55 to i64, !dbg !36
  %cond57 = trunc i64 %not56 to i1, !dbg !36
  br i1 %cond57, label %then58, label %else59, !dbg !36

merge46:                                          ; preds = %merge60, %then44
  %ifval64 = phi i64 [ %call48, %then44 ], [ %ifval63, %merge60 ], !dbg !36
  %cur = load i64, ptr %steps, align 8, !dbg !34
  %addaug = add i64 %cur, 1, !dbg !34
  store i64 %addaug, ptr %steps, align 8, !dbg !34
  br label %while.cond, !dbg !34

then58:                                           ; preds = %else45
  %self61 = load i64, ptr %self, align 8, !dbg !36
  %call62 = call i64 @Parser.advance(i64 %self61), !dbg !36
  br label %merge60, !dbg !36

else59:                                           ; preds = %else45
  br label %merge60, !dbg !36

merge60:                                          ; preds = %else59, %then58
  %ifval63 = phi i64 [ %call62, %then58 ], [ 0, %else59 ], !dbg !36
  br label %merge46, !dbg !36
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

define ptr @Parser.parse_decl(ptr %0) !dbg !37 {
entry:
  %self = alloca ptr, align 8, !dbg !34
  store ptr %0, ptr %self, align 8, !dbg !34
  %self1 = load i64, ptr %self, align 8, !dbg !44
  %call = call i64 @Parser.cur_pos(i64 %self1), !dbg !44
  %start = alloca i64, align 8, !dbg !44
  store i64 %call, ptr %start, align 8, !dbg !44
    #dbg_declare(ptr %start, !39, !DIExpression(), !45)
  %has_annotations = alloca i64, align 8, !dbg !46
  store i64 0, ptr %has_annotations, align 8, !dbg !46
    #dbg_declare(ptr %has_annotations, !40, !DIExpression(), !47)
  br label %while.cond, !dbg !48

while.cond:                                       ; preds = %merge19, %entry
  %self2 = load i64, ptr %self, align 8, !dbg !48
  %etag = call i64 @TokenKind.At(), !dbg !48
  %call3 = call i64 @Parser.check(i64 %self2, i64 %etag), !dbg !48
  %and.l = trunc i64 %call3 to i1, !dbg !48
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !48

while.body:                                       ; preds = %and.merge
  store i64 1, ptr %has_annotations, align 8, !dbg !49
  %self6 = load i64, ptr %self, align 8, !dbg !50
  %call7 = call i64 @Parser.parse_simple_annotation(i64 %self6), !dbg !50
  %ann = alloca i64, align 8, !dbg !50
  store i64 %call7, ptr %ann, align 8, !dbg !50
    #dbg_declare(ptr %ann, !41, !DIExpression(), !51)
  %a.ptr = inttoptr i64 %call7 to ptr, !dbg !50
  %call8 = call i64 @str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !50
  %eq = icmp eq i64 %call8, 1, !dbg !50
  %eq.i64 = zext i1 %eq to i64, !dbg !50
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !50
  br i1 %cond9, label %then, label %else, !dbg !50

while.end:                                        ; preds = %and.merge
  %is_pub = alloca i64, align 8, !dbg !52
  store i64 0, ptr %is_pub, align 8, !dbg !52
    #dbg_declare(ptr %is_pub, !42, !DIExpression(), !53)
  %self24 = load i64, ptr %self, align 8, !dbg !52
  %etag25 = call i64 @TokenKind.KwPub(), !dbg !52
  %call26 = call i64 @Parser.check(i64 %self24, i64 %etag25), !dbg !52
  %cond27 = trunc i64 %call26 to i1, !dbg !52
  br i1 %cond27, label %then28, label %else29, !dbg !52

and.rhs:                                          ; preds = %while.cond
  %self4 = load i64, ptr %self, align 8, !dbg !48
  %call5 = call i64 @Parser.at_end(i64 %self4), !dbg !48
  %not.cmp = icmp eq i64 %call5, 0, !dbg !48
  %not = zext i1 %not.cmp to i64, !dbg !48
  %and.r = trunc i64 %not to i1, !dbg !48
  br label %and.merge, !dbg !48

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not, %and.rhs ], !dbg !48
  %cond = trunc i64 %and to i1, !dbg !48
  br i1 %cond, label %while.body, label %while.end, !dbg !48

then:                                             ; preds = %while.body
  %self10 = load i64, ptr %self, align 8, !dbg !54
  %call11 = call i64 @Parser.parse_feature_decl(i64 %self10, i64 %call), !dbg !54
  %enum.ptr = call ptr @Decl.Feature(i64 %call11), !dbg !54
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !54
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !54
  ret ptr %ret.ptr, !dbg !54

else:                                             ; preds = %while.body
  br label %merge, !dbg !54

merge:                                            ; preds = %else
  %a.ptr12 = inttoptr i64 %call7 to ptr, !dbg !54
  %call13 = call i64 @str_eq(ptr %a.ptr12, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !54
  %eq14 = icmp eq i64 %call13, 0, !dbg !54
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !54
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !54
  br i1 %cond16, label %then17, label %else18, !dbg !54

then17:                                           ; preds = %merge
  %self20 = load i64, ptr %self, align 8, !dbg !54
  %xm.ptr = inttoptr i64 %self20 to ptr, !dbg !54
  %fget = call i64 @Parser.__field_get_pending_annotations(ptr %xm.ptr), !dbg !54
  %call21 = call i64 @List.push(i64 %fget, i64 %call7), !dbg !54
  br label %merge19, !dbg !54

else18:                                           ; preds = %merge
  br label %merge19, !dbg !54

merge19:                                          ; preds = %else18, %then17
  %ifval = phi i64 [ %call21, %then17 ], [ 0, %else18 ], !dbg !54
  %self22 = load i64, ptr %self, align 8, !dbg !54
  %call23 = call i64 @Parser.skip_newlines(i64 %self22), !dbg !54
  br label %while.cond, !dbg !54

then28:                                           ; preds = %while.end
  store i64 1, ptr %is_pub, align 8, !dbg !55
  %self31 = load i64, ptr %self, align 8, !dbg !55
  %call32 = call i64 @Parser.advance(i64 %self31), !dbg !55
  br label %merge30, !dbg !55

else29:                                           ; preds = %while.end
  br label %merge30, !dbg !55

merge30:                                          ; preds = %else29, %then28
  %ifval33 = phi i64 [ %call32, %then28 ], [ 0, %else29 ], !dbg !55
  %effect = alloca i64, align 8, !dbg !56
  %etag34 = call i64 @Option.None(), !dbg !56
  store i64 %etag34, ptr %effect, align 8, !dbg !56
    #dbg_declare(ptr %effect, !43, !DIExpression(), !57)
  %self35 = load i64, ptr %self, align 8, !dbg !56
  %call36 = call i64 @Parser.is_effect_ident(i64 %self35), !dbg !56
  %and.l37 = trunc i64 %call36 to i1, !dbg !56
  br i1 %and.l37, label %and.rhs38, label %and.merge39, !dbg !56

and.rhs38:                                        ; preds = %merge30
  %self40 = load i64, ptr %self, align 8, !dbg !56
  %call41 = call i64 @Parser.peek_kind(i64 %self40), !dbg !56
  %etag42 = call i64 @TokenKind.KwFn(), !dbg !56
  %eq43 = icmp eq i64 %call41, %etag42, !dbg !56
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !56
  %and.r45 = trunc i64 %eq.i6444 to i1, !dbg !56
  br label %and.merge39, !dbg !56

and.merge39:                                      ; preds = %and.rhs38, %merge30
  %and46 = phi i64 [ 0, %merge30 ], [ %eq.i6444, %and.rhs38 ], !dbg !56
  %cond47 = trunc i64 %and46 to i1, !dbg !56
  br i1 %cond47, label %then48, label %else49, !dbg !56

then48:                                           ; preds = %and.merge39
  %tag = call i64 @Option.Some(), !dbg !58
  %self51 = load i64, ptr %self, align 8, !dbg !58
  %call52 = call i64 @Parser.advance_lexeme(i64 %self51), !dbg !58
  %shl = shl i64 %call52, 8, !dbg !58
  %enum = or i64 %shl, %tag, !dbg !58
  store i64 %enum, ptr %effect, align 8, !dbg !58
  br label %merge50, !dbg !58

else49:                                           ; preds = %and.merge39
  br label %merge50, !dbg !58

merge50:                                          ; preds = %else49, %then48
  %ifval53 = phi i64 [ %enum, %then48 ], [ 0, %else49 ], !dbg !58
  %self54 = load i64, ptr %self, align 8, !dbg !58
  %etag55 = call i64 @TokenKind.KwFn(), !dbg !58
  %call56 = call i64 @Parser.check(i64 %self54, i64 %etag55), !dbg !58
  %cond57 = trunc i64 %call56 to i1, !dbg !58
  br i1 %cond57, label %then58, label %else59, !dbg !58

then58:                                           ; preds = %merge50
  %self61 = load i64, ptr %self, align 8, !dbg !59
  %is_pub62 = load i64, ptr %is_pub, align 8, !dbg !59
  %effect63 = load i64, ptr %effect, align 8, !dbg !59
  %a.ptr64 = inttoptr i64 %self61 to ptr, !dbg !59
  %a.i1 = trunc i64 %is_pub62 to i1, !dbg !59
  %a.ptr65 = inttoptr i64 %effect63 to ptr, !dbg !59
  %call66 = call i64 @Parser.parse_fn_decl(ptr %a.ptr64, i1 %a.i1, ptr %a.ptr65), !dbg !59
  %enum.ptr67 = call ptr @Decl.Fn(i64 %call66), !dbg !59
  %enum.i6468 = ptrtoint ptr %enum.ptr67 to i64, !dbg !59
  %ret.ptr69 = inttoptr i64 %enum.i6468 to ptr, !dbg !59
  ret ptr %ret.ptr69, !dbg !59

else59:                                           ; preds = %merge50
  %self70 = load i64, ptr %self, align 8, !dbg !59
  %etag71 = call i64 @TokenKind.KwStruct(), !dbg !59
  %call72 = call i64 @Parser.check(i64 %self70, i64 %etag71), !dbg !59
  %cond73 = trunc i64 %call72 to i1, !dbg !59
  br i1 %cond73, label %then74, label %else75, !dbg !59

merge60:                                          ; preds = %merge76
  %call339 = call i64 @List.new(), !dbg !60
  %self340 = load i64, ptr %self, align 8, !dbg !60
  %xm.ptr341 = inttoptr i64 %self340 to ptr, !dbg !60
  %fset = call i64 @Parser.__field_set_pending_annotations(ptr %xm.ptr341, i64 %call339), !dbg !60
  %self342 = load i64, ptr %self, align 8, !dbg !60
  %self343 = load i64, ptr %self, align 8, !dbg !60
  %call344 = call i64 @Parser.cur_pos(i64 %self343), !dbg !60
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !60
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !60
  %call345 = call i64 @Parser.error(i64 %self342, i64 %call344, i64 %concat.i64), !dbg !60
  %self346 = load i64, ptr %self, align 8, !dbg !60
  %call347 = call i64 @Parser.at_end(i64 %self346), !dbg !60
  %not.cmp348 = icmp eq i64 %call347, 0, !dbg !60
  %not349 = zext i1 %not.cmp348 to i64, !dbg !60
  %cond350 = trunc i64 %not349 to i1, !dbg !60
  br i1 %cond350, label %then351, label %else352, !dbg !60

then74:                                           ; preds = %else59
  %has_annotations77 = load i64, ptr %has_annotations, align 8, !dbg !59
  %cond78 = trunc i64 %has_annotations77 to i1, !dbg !59
  br i1 %cond78, label %then79, label %else80, !dbg !59

else75:                                           ; preds = %else59
  %self93 = load i64, ptr %self, align 8, !dbg !61
  %etag94 = call i64 @TokenKind.KwEnum(), !dbg !61
  %call95 = call i64 @Parser.check(i64 %self93, i64 %etag94), !dbg !61
  %cond96 = trunc i64 %call95 to i1, !dbg !61
  br i1 %cond96, label %then97, label %else98, !dbg !61

merge76:                                          ; preds = %merge99
  br label %merge60, !dbg !62

then79:                                           ; preds = %then74
  %self82 = load i64, ptr %self, align 8, !dbg !59
  %a.ptr83 = inttoptr i64 %self82 to ptr, !dbg !59
  call void @Parser.warn_unsupported_annotations(ptr %a.ptr83, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !59
  br label %merge81, !dbg !59

else80:                                           ; preds = %then74
  br label %merge81, !dbg !59

merge81:                                          ; preds = %else80, %then79
  %ifval84 = phi i64 [ 0, %then79 ], [ 0, %else80 ], !dbg !59
  %self85 = load i64, ptr %self, align 8, !dbg !61
  %is_pub86 = load i64, ptr %is_pub, align 8, !dbg !61
  %a.ptr87 = inttoptr i64 %self85 to ptr, !dbg !61
  %a.i188 = trunc i64 %is_pub86 to i1, !dbg !61
  %call89 = call i64 @Parser.parse_struct_decl(ptr %a.ptr87, i1 %a.i188), !dbg !61
  %enum.ptr90 = call ptr @Decl.Struct(i64 %call89), !dbg !61
  %enum.i6491 = ptrtoint ptr %enum.ptr90 to i64, !dbg !61
  %ret.ptr92 = inttoptr i64 %enum.i6491 to ptr, !dbg !61
  ret ptr %ret.ptr92, !dbg !61

then97:                                           ; preds = %else75
  %has_annotations100 = load i64, ptr %has_annotations, align 8, !dbg !61
  %cond101 = trunc i64 %has_annotations100 to i1, !dbg !61
  br i1 %cond101, label %then102, label %else103, !dbg !61

else98:                                           ; preds = %else75
  %self116 = load i64, ptr %self, align 8, !dbg !63
  %etag117 = call i64 @TokenKind.KwBitfield(), !dbg !63
  %call118 = call i64 @Parser.check(i64 %self116, i64 %etag117), !dbg !63
  %cond119 = trunc i64 %call118 to i1, !dbg !63
  br i1 %cond119, label %then120, label %else121, !dbg !63

merge99:                                          ; preds = %merge122
  br label %merge76, !dbg !62

then102:                                          ; preds = %then97
  %self105 = load i64, ptr %self, align 8, !dbg !61
  %a.ptr106 = inttoptr i64 %self105 to ptr, !dbg !61
  call void @Parser.warn_unsupported_annotations(ptr %a.ptr106, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !61
  br label %merge104, !dbg !61

else103:                                          ; preds = %then97
  br label %merge104, !dbg !61

merge104:                                         ; preds = %else103, %then102
  %ifval107 = phi i64 [ 0, %then102 ], [ 0, %else103 ], !dbg !61
  %self108 = load i64, ptr %self, align 8, !dbg !63
  %is_pub109 = load i64, ptr %is_pub, align 8, !dbg !63
  %a.ptr110 = inttoptr i64 %self108 to ptr, !dbg !63
  %a.i1111 = trunc i64 %is_pub109 to i1, !dbg !63
  %call112 = call i64 @Parser.parse_enum_decl(ptr %a.ptr110, i1 %a.i1111), !dbg !63
  %enum.ptr113 = call ptr @Decl.Enum(i64 %call112), !dbg !63
  %enum.i64114 = ptrtoint ptr %enum.ptr113 to i64, !dbg !63
  %ret.ptr115 = inttoptr i64 %enum.i64114 to ptr, !dbg !63
  ret ptr %ret.ptr115, !dbg !63

then120:                                          ; preds = %else98
  %has_annotations123 = load i64, ptr %has_annotations, align 8, !dbg !63
  %cond124 = trunc i64 %has_annotations123 to i1, !dbg !63
  br i1 %cond124, label %then125, label %else126, !dbg !63

else121:                                          ; preds = %else98
  %self139 = load i64, ptr %self, align 8, !dbg !64
  %etag140 = call i64 @TokenKind.KwRegister(), !dbg !64
  %call141 = call i64 @Parser.check(i64 %self139, i64 %etag140), !dbg !64
  %cond142 = trunc i64 %call141 to i1, !dbg !64
  br i1 %cond142, label %then143, label %else144, !dbg !64

merge122:                                         ; preds = %merge145
  br label %merge99, !dbg !62

then125:                                          ; preds = %then120
  %self128 = load i64, ptr %self, align 8, !dbg !63
  %a.ptr129 = inttoptr i64 %self128 to ptr, !dbg !63
  call void @Parser.warn_unsupported_annotations(ptr %a.ptr129, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !63
  br label %merge127, !dbg !63

else126:                                          ; preds = %then120
  br label %merge127, !dbg !63

merge127:                                         ; preds = %else126, %then125
  %ifval130 = phi i64 [ 0, %then125 ], [ 0, %else126 ], !dbg !63
  %self131 = load i64, ptr %self, align 8, !dbg !64
  %is_pub132 = load i64, ptr %is_pub, align 8, !dbg !64
  %a.ptr133 = inttoptr i64 %self131 to ptr, !dbg !64
  %a.i1134 = trunc i64 %is_pub132 to i1, !dbg !64
  %call135 = call i64 @Parser.parse_bitfield_decl(ptr %a.ptr133, i1 %a.i1134), !dbg !64
  %enum.ptr136 = call ptr @Decl.Bitfield(i64 %call135), !dbg !64
  %enum.i64137 = ptrtoint ptr %enum.ptr136 to i64, !dbg !64
  %ret.ptr138 = inttoptr i64 %enum.i64137 to ptr, !dbg !64
  ret ptr %ret.ptr138, !dbg !64

then143:                                          ; preds = %else121
  %has_annotations146 = load i64, ptr %has_annotations, align 8, !dbg !64
  %cond147 = trunc i64 %has_annotations146 to i1, !dbg !64
  br i1 %cond147, label %then148, label %else149, !dbg !64

else144:                                          ; preds = %else121
  %self160 = load i64, ptr %self, align 8, !dbg !65
  %etag161 = call i64 @TokenKind.KwPeriph(), !dbg !65
  %call162 = call i64 @Parser.check(i64 %self160, i64 %etag161), !dbg !65
  %cond163 = trunc i64 %call162 to i1, !dbg !65
  br i1 %cond163, label %then164, label %else165, !dbg !65

merge145:                                         ; preds = %merge166
  br label %merge122, !dbg !62

then148:                                          ; preds = %then143
  %self151 = load i64, ptr %self, align 8, !dbg !64
  %a.ptr152 = inttoptr i64 %self151 to ptr, !dbg !64
  call void @Parser.warn_unsupported_annotations(ptr %a.ptr152, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !64
  br label %merge150, !dbg !64

else149:                                          ; preds = %then143
  br label %merge150, !dbg !64

merge150:                                         ; preds = %else149, %then148
  %ifval153 = phi i64 [ 0, %then148 ], [ 0, %else149 ], !dbg !64
  %self154 = load i64, ptr %self, align 8, !dbg !65
  %is_pub155 = load i64, ptr %is_pub, align 8, !dbg !65
  %call156 = call i64 @Parser.parse_register_decl(i64 %self154, i64 %is_pub155), !dbg !65
  %enum.ptr157 = call ptr @Decl.Register(i64 %call156), !dbg !65
  %enum.i64158 = ptrtoint ptr %enum.ptr157 to i64, !dbg !65
  %ret.ptr159 = inttoptr i64 %enum.i64158 to ptr, !dbg !65
  ret ptr %ret.ptr159, !dbg !65

then164:                                          ; preds = %else144
  %has_annotations167 = load i64, ptr %has_annotations, align 8, !dbg !65
  %cond168 = trunc i64 %has_annotations167 to i1, !dbg !65
  br i1 %cond168, label %then169, label %else170, !dbg !65

else165:                                          ; preds = %else144
  %self181 = load i64, ptr %self, align 8, !dbg !66
  %etag182 = call i64 @TokenKind.KwImpl(), !dbg !66
  %call183 = call i64 @Parser.check(i64 %self181, i64 %etag182), !dbg !66
  %cond184 = trunc i64 %call183 to i1, !dbg !66
  br i1 %cond184, label %then185, label %else186, !dbg !66

merge166:                                         ; preds = %merge187
  br label %merge145, !dbg !62

then169:                                          ; preds = %then164
  %self172 = load i64, ptr %self, align 8, !dbg !65
  %a.ptr173 = inttoptr i64 %self172 to ptr, !dbg !65
  call void @Parser.warn_unsupported_annotations(ptr %a.ptr173, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !65
  br label %merge171, !dbg !65

else170:                                          ; preds = %then164
  br label %merge171, !dbg !65

merge171:                                         ; preds = %else170, %then169
  %ifval174 = phi i64 [ 0, %then169 ], [ 0, %else170 ], !dbg !65
  %self175 = load i64, ptr %self, align 8, !dbg !66
  %is_pub176 = load i64, ptr %is_pub, align 8, !dbg !66
  %call177 = call i64 @Parser.parse_periph_decl(i64 %self175, i64 %is_pub176), !dbg !66
  %enum.ptr178 = call ptr @Decl.Periph(i64 %call177), !dbg !66
  %enum.i64179 = ptrtoint ptr %enum.ptr178 to i64, !dbg !66
  %ret.ptr180 = inttoptr i64 %enum.i64179 to ptr, !dbg !66
  ret ptr %ret.ptr180, !dbg !66

then185:                                          ; preds = %else165
  %has_annotations188 = load i64, ptr %has_annotations, align 8, !dbg !66
  %cond189 = trunc i64 %has_annotations188 to i1, !dbg !66
  br i1 %cond189, label %then190, label %else191, !dbg !66

else186:                                          ; preds = %else165
  %self201 = load i64, ptr %self, align 8, !dbg !67
  %etag202 = call i64 @TokenKind.KwTrait(), !dbg !67
  %call203 = call i64 @Parser.check(i64 %self201, i64 %etag202), !dbg !67
  %cond204 = trunc i64 %call203 to i1, !dbg !67
  br i1 %cond204, label %then205, label %else206, !dbg !67

merge187:                                         ; preds = %merge207
  br label %merge166, !dbg !62

then190:                                          ; preds = %then185
  %self193 = load i64, ptr %self, align 8, !dbg !66
  %a.ptr194 = inttoptr i64 %self193 to ptr, !dbg !66
  call void @Parser.warn_unsupported_annotations(ptr %a.ptr194, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !66
  br label %merge192, !dbg !66

else191:                                          ; preds = %then185
  br label %merge192, !dbg !66

merge192:                                         ; preds = %else191, %then190
  %ifval195 = phi i64 [ 0, %then190 ], [ 0, %else191 ], !dbg !66
  %self196 = load i64, ptr %self, align 8, !dbg !67
  %call197 = call i64 @Parser.parse_impl_decl(i64 %self196), !dbg !67
  %enum.ptr198 = call ptr @Decl.Impl(i64 %call197), !dbg !67
  %enum.i64199 = ptrtoint ptr %enum.ptr198 to i64, !dbg !67
  %ret.ptr200 = inttoptr i64 %enum.i64199 to ptr, !dbg !67
  ret ptr %ret.ptr200, !dbg !67

then205:                                          ; preds = %else186
  %has_annotations208 = load i64, ptr %has_annotations, align 8, !dbg !67
  %cond209 = trunc i64 %has_annotations208 to i1, !dbg !67
  br i1 %cond209, label %then210, label %else211, !dbg !67

else206:                                          ; preds = %else186
  %self222 = load i64, ptr %self, align 8, !dbg !68
  %etag223 = call i64 @TokenKind.KwUse(), !dbg !68
  %call224 = call i64 @Parser.check(i64 %self222, i64 %etag223), !dbg !68
  %cond225 = trunc i64 %call224 to i1, !dbg !68
  br i1 %cond225, label %then226, label %else227, !dbg !68

merge207:                                         ; preds = %merge228
  br label %merge187, !dbg !62

then210:                                          ; preds = %then205
  %self213 = load i64, ptr %self, align 8, !dbg !67
  %a.ptr214 = inttoptr i64 %self213 to ptr, !dbg !67
  call void @Parser.warn_unsupported_annotations(ptr %a.ptr214, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !67
  br label %merge212, !dbg !67

else211:                                          ; preds = %then205
  br label %merge212, !dbg !67

merge212:                                         ; preds = %else211, %then210
  %ifval215 = phi i64 [ 0, %then210 ], [ 0, %else211 ], !dbg !67
  %self216 = load i64, ptr %self, align 8, !dbg !68
  %is_pub217 = load i64, ptr %is_pub, align 8, !dbg !68
  %call218 = call i64 @Parser.parse_trait_decl(i64 %self216, i64 %is_pub217), !dbg !68
  %enum.ptr219 = call ptr @Decl.Trait(i64 %call218), !dbg !68
  %enum.i64220 = ptrtoint ptr %enum.ptr219 to i64, !dbg !68
  %ret.ptr221 = inttoptr i64 %enum.i64220 to ptr, !dbg !68
  ret ptr %ret.ptr221, !dbg !68

then226:                                          ; preds = %else206
  %has_annotations229 = load i64, ptr %has_annotations, align 8, !dbg !68
  %cond230 = trunc i64 %has_annotations229 to i1, !dbg !68
  br i1 %cond230, label %then231, label %else232, !dbg !68

else227:                                          ; preds = %else206
  %self242 = load i64, ptr %self, align 8, !dbg !69
  %etag243 = call i64 @TokenKind.KwTest(), !dbg !69
  %call244 = call i64 @Parser.check(i64 %self242, i64 %etag243), !dbg !69
  %cond245 = trunc i64 %call244 to i1, !dbg !69
  br i1 %cond245, label %then246, label %else247, !dbg !69

merge228:                                         ; preds = %merge248
  br label %merge207, !dbg !62

then231:                                          ; preds = %then226
  %self234 = load i64, ptr %self, align 8, !dbg !68
  %a.ptr235 = inttoptr i64 %self234 to ptr, !dbg !68
  call void @Parser.warn_unsupported_annotations(ptr %a.ptr235, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !68
  br label %merge233, !dbg !68

else232:                                          ; preds = %then226
  br label %merge233, !dbg !68

merge233:                                         ; preds = %else232, %then231
  %ifval236 = phi i64 [ 0, %then231 ], [ 0, %else232 ], !dbg !68
  %self237 = load i64, ptr %self, align 8, !dbg !69
  %call238 = call i64 @Parser.parse_use_decl(i64 %self237), !dbg !69
  %enum.ptr239 = call ptr @Decl.Use(i64 %call238), !dbg !69
  %enum.i64240 = ptrtoint ptr %enum.ptr239 to i64, !dbg !69
  %ret.ptr241 = inttoptr i64 %enum.i64240 to ptr, !dbg !69
  ret ptr %ret.ptr241, !dbg !69

then246:                                          ; preds = %else227
  %has_annotations249 = load i64, ptr %has_annotations, align 8, !dbg !69
  %cond250 = trunc i64 %has_annotations249 to i1, !dbg !69
  br i1 %cond250, label %then251, label %else252, !dbg !69

else247:                                          ; preds = %else227
  %self262 = load i64, ptr %self, align 8, !dbg !70
  %etag263 = call i64 @TokenKind.KwType(), !dbg !70
  %call264 = call i64 @Parser.check(i64 %self262, i64 %etag263), !dbg !70
  %cond265 = trunc i64 %call264 to i1, !dbg !70
  br i1 %cond265, label %then266, label %else267, !dbg !70

merge248:                                         ; preds = %merge268
  br label %merge228, !dbg !62

then251:                                          ; preds = %then246
  %self254 = load i64, ptr %self, align 8, !dbg !69
  %a.ptr255 = inttoptr i64 %self254 to ptr, !dbg !69
  call void @Parser.warn_unsupported_annotations(ptr %a.ptr255, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !69
  br label %merge253, !dbg !69

else252:                                          ; preds = %then246
  br label %merge253, !dbg !69

merge253:                                         ; preds = %else252, %then251
  %ifval256 = phi i64 [ 0, %then251 ], [ 0, %else252 ], !dbg !69
  %self257 = load i64, ptr %self, align 8, !dbg !70
  %call258 = call i64 @Parser.parse_test_decl(i64 %self257), !dbg !70
  %enum.ptr259 = call ptr @Decl.Test(i64 %call258), !dbg !70
  %enum.i64260 = ptrtoint ptr %enum.ptr259 to i64, !dbg !70
  %ret.ptr261 = inttoptr i64 %enum.i64260 to ptr, !dbg !70
  ret ptr %ret.ptr261, !dbg !70

then266:                                          ; preds = %else247
  %has_annotations269 = load i64, ptr %has_annotations, align 8, !dbg !70
  %cond270 = trunc i64 %has_annotations269 to i1, !dbg !70
  br i1 %cond270, label %then271, label %else272, !dbg !70

else267:                                          ; preds = %else247
  %self283 = load i64, ptr %self, align 8, !dbg !71
  %etag284 = call i64 @TokenKind.KwConst(), !dbg !71
  %call285 = call i64 @Parser.check(i64 %self283, i64 %etag284), !dbg !71
  %cond286 = trunc i64 %call285 to i1, !dbg !71
  br i1 %cond286, label %then287, label %else288, !dbg !71

merge268:                                         ; preds = %merge289
  br label %merge248, !dbg !62

then271:                                          ; preds = %then266
  %self274 = load i64, ptr %self, align 8, !dbg !70
  %a.ptr275 = inttoptr i64 %self274 to ptr, !dbg !70
  call void @Parser.warn_unsupported_annotations(ptr %a.ptr275, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !70
  br label %merge273, !dbg !70

else272:                                          ; preds = %then266
  br label %merge273, !dbg !70

merge273:                                         ; preds = %else272, %then271
  %ifval276 = phi i64 [ 0, %then271 ], [ 0, %else272 ], !dbg !70
  %self277 = load i64, ptr %self, align 8, !dbg !71
  %is_pub278 = load i64, ptr %is_pub, align 8, !dbg !71
  %call279 = call i64 @Parser.parse_type_alias(i64 %self277, i64 %is_pub278), !dbg !71
  %enum.ptr280 = call ptr @Decl.TypeAlias(i64 %call279), !dbg !71
  %enum.i64281 = ptrtoint ptr %enum.ptr280 to i64, !dbg !71
  %ret.ptr282 = inttoptr i64 %enum.i64281 to ptr, !dbg !71
  ret ptr %ret.ptr282, !dbg !71

then287:                                          ; preds = %else267
  %has_annotations290 = load i64, ptr %has_annotations, align 8, !dbg !71
  %cond291 = trunc i64 %has_annotations290 to i1, !dbg !71
  br i1 %cond291, label %then292, label %else293, !dbg !71

else288:                                          ; preds = %else267
  %self304 = load i64, ptr %self, align 8, !dbg !72
  %etag305 = call i64 @TokenKind.KwVar(), !dbg !72
  %call306 = call i64 @Parser.check(i64 %self304, i64 %etag305), !dbg !72
  %cond307 = trunc i64 %call306 to i1, !dbg !72
  br i1 %cond307, label %then308, label %else309, !dbg !72

merge289:                                         ; preds = %merge310
  br label %merge268, !dbg !62

then292:                                          ; preds = %then287
  %self295 = load i64, ptr %self, align 8, !dbg !71
  %a.ptr296 = inttoptr i64 %self295 to ptr, !dbg !71
  call void @Parser.warn_unsupported_annotations(ptr %a.ptr296, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !71
  br label %merge294, !dbg !71

else293:                                          ; preds = %then287
  br label %merge294, !dbg !71

merge294:                                         ; preds = %else293, %then292
  %ifval297 = phi i64 [ 0, %then292 ], [ 0, %else293 ], !dbg !71
  %self298 = load i64, ptr %self, align 8, !dbg !72
  %is_pub299 = load i64, ptr %is_pub, align 8, !dbg !72
  %call300 = call i64 @Parser.parse_module_const(i64 %self298, i64 %is_pub299), !dbg !72
  %enum.ptr301 = call ptr @Decl.Const(i64 %call300), !dbg !72
  %enum.i64302 = ptrtoint ptr %enum.ptr301 to i64, !dbg !72
  %ret.ptr303 = inttoptr i64 %enum.i64302 to ptr, !dbg !72
  ret ptr %ret.ptr303, !dbg !72

then308:                                          ; preds = %else288
  %has_annotations311 = load i64, ptr %has_annotations, align 8, !dbg !72
  %cond312 = trunc i64 %has_annotations311 to i1, !dbg !72
  br i1 %cond312, label %then313, label %else314, !dbg !72

else309:                                          ; preds = %else288
  %self325 = load i64, ptr %self, align 8, !dbg !73
  %etag326 = call i64 @TokenKind.KwForeign(), !dbg !73
  %call327 = call i64 @Parser.check(i64 %self325, i64 %etag326), !dbg !73
  %cond328 = trunc i64 %call327 to i1, !dbg !73
  br i1 %cond328, label %then329, label %else330, !dbg !73

merge310:                                         ; preds = %merge331
  br label %merge289, !dbg !62

then313:                                          ; preds = %then308
  %self316 = load i64, ptr %self, align 8, !dbg !72
  %a.ptr317 = inttoptr i64 %self316 to ptr, !dbg !72
  call void @Parser.warn_unsupported_annotations(ptr %a.ptr317, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !72
  br label %merge315, !dbg !72

else314:                                          ; preds = %then308
  br label %merge315, !dbg !72

merge315:                                         ; preds = %else314, %then313
  %ifval318 = phi i64 [ 0, %then313 ], [ 0, %else314 ], !dbg !72
  %self319 = load i64, ptr %self, align 8, !dbg !73
  %is_pub320 = load i64, ptr %is_pub, align 8, !dbg !73
  %call321 = call i64 @Parser.parse_module_var(i64 %self319, i64 %is_pub320), !dbg !73
  %enum.ptr322 = call ptr @Decl.Var(i64 %call321), !dbg !73
  %enum.i64323 = ptrtoint ptr %enum.ptr322 to i64, !dbg !73
  %ret.ptr324 = inttoptr i64 %enum.i64323 to ptr, !dbg !73
  ret ptr %ret.ptr324, !dbg !73

then329:                                          ; preds = %else309
  %self332 = load i64, ptr %self, align 8, !dbg !62
  %a.ptr333 = inttoptr i64 %self332 to ptr, !dbg !62
  %a.ptr334 = inttoptr i64 %call to ptr, !dbg !62
  %call335 = call i64 @Parser.parse_foreign_block(ptr %a.ptr333, ptr %a.ptr334), !dbg !62
  %enum.ptr336 = call ptr @Decl.ForeignBlock(i64 %call335), !dbg !62
  %enum.i64337 = ptrtoint ptr %enum.ptr336 to i64, !dbg !62
  %ret.ptr338 = inttoptr i64 %enum.i64337 to ptr, !dbg !62
  ret ptr %ret.ptr338, !dbg !62

else330:                                          ; preds = %else309
  br label %merge331, !dbg !62

merge331:                                         ; preds = %else330
  br label %merge310, !dbg !62

then351:                                          ; preds = %merge60
  %self354 = load i64, ptr %self, align 8, !dbg !60
  %call355 = call i64 @Parser.advance(i64 %self354), !dbg !60
  br label %merge353, !dbg !60

else352:                                          ; preds = %merge60
  br label %merge353, !dbg !60

merge353:                                         ; preds = %else352, %then351
  %ifval356 = phi i64 [ %call355, %then351 ], [ 0, %else352 ], !dbg !60
  %self357 = load i64, ptr %self, align 8, !dbg !74
  %a.ptr358 = inttoptr i64 %self357 to ptr, !dbg !74
  %a.ptr359 = inttoptr i64 %call to ptr, !dbg !74
  %call360 = call i64 @Parser.empty_use_decl(ptr %a.ptr358, ptr %a.ptr359), !dbg !74
  %enum.ptr361 = call ptr @Decl.Use(i64 %call360), !dbg !74
  %enum.i64362 = ptrtoint ptr %enum.ptr361 to i64, !dbg !74
  %ret.ptr363 = inttoptr i64 %enum.i64362 to ptr, !dbg !74
  ret ptr %ret.ptr363, !dbg !74
}

declare i64 @TokenKind.At()

declare i64 @Parser.parse_simple_annotation(i64)

declare i64 @Decl.Feature(i64)

declare i64 @Parser.parse_feature_decl(i64, i64)

declare i64 @List.push(i64, i64)

declare i64 @Parser.__field_get_pending_annotations(i64)

declare i64 @Parser.skip_newlines(i64)

declare i64 @TokenKind.KwPub()

declare i64 @Option.None()

declare i64 @Parser.is_effect_ident(i64)

declare i64 @Parser.peek_kind(i64)

declare i64 @TokenKind.KwFn()

declare i64 @Option.Some()

declare ptr @Decl.Fn(i64)

define i64 @Parser.parse_fn_decl(ptr %0, i1 %1, ptr %2) !dbg !75 {
entry:
  %self = alloca ptr, align 8, !dbg !74
  store ptr %0, ptr %self, align 8, !dbg !74
  %is_pub = alloca i64, align 8, !dbg !74
  %p.nat = zext i1 %1 to i64, !dbg !74
  store i64 %p.nat, ptr %is_pub, align 8, !dbg !74
  %effect = alloca i64, align 8, !dbg !74
  store ptr %2, ptr %effect, align 8, !dbg !74
  %self1 = load i64, ptr %self, align 8, !dbg !88
  %etag = call i64 @TokenKind.KwFn(), !dbg !88
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !88
  %fn_pos = alloca i64, align 8, !dbg !88
  store i64 %call, ptr %fn_pos, align 8, !dbg !88
    #dbg_declare(ptr %fn_pos, !77, !DIExpression(), !89)
  %name = alloca ptr, align 8, !dbg !90
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !90
    #dbg_declare(ptr %name, !78, !DIExpression(), !91)
  %self2 = load i64, ptr %self, align 8, !dbg !90
  %etag3 = call i64 @TokenKind.Ident(), !dbg !90
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !90
  %cond = trunc i64 %call4 to i1, !dbg !90
  br i1 %cond, label %then, label %else, !dbg !90

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !92
  %call6 = call i64 @Parser.advance_lexeme(i64 %self5), !dbg !92
  store i64 %call6, ptr %name, align 8, !dbg !92
  br label %merge, !dbg !92

else:                                             ; preds = %entry
  %self7 = load i64, ptr %self, align 8, !dbg !92
  %self8 = load i64, ptr %self, align 8, !dbg !92
  %call9 = call i64 @Parser.cur_pos(i64 %self8), !dbg !92
  %call10 = call i64 @Parser.error(i64 %self7, i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !92
  br label %merge, !dbg !92

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ %call10, %else ], !dbg !92
  %self11 = load i64, ptr %self, align 8, !dbg !93
  %call12 = call i64 @Parser.parse_type_params(i64 %self11), !dbg !93
  %type_params = alloca i64, align 8, !dbg !93
  store i64 %call12, ptr %type_params, align 8, !dbg !93
    #dbg_declare(ptr %type_params, !79, !DIExpression(), !94)
  %params = alloca i64, align 8, !dbg !95
  %call13 = call i64 @List.new(), !dbg !95
  store i64 %call13, ptr %params, align 8, !dbg !95
    #dbg_declare(ptr %params, !80, !DIExpression(), !96)
  %self14 = load i64, ptr %self, align 8, !dbg !95
  %etag15 = call i64 @TokenKind.LParen(), !dbg !95
  %call16 = call i64 @Parser.check(i64 %self14, i64 %etag15), !dbg !95
  %cond17 = trunc i64 %call16 to i1, !dbg !95
  br i1 %cond17, label %then18, label %else19, !dbg !95

then18:                                           ; preds = %merge
  %self21 = load i64, ptr %self, align 8, !dbg !95
  %call22 = call i64 @Parser.advance(i64 %self21), !dbg !95
  %self23 = load i64, ptr %self, align 8, !dbg !97
  %call24 = call i64 @Parser.parse_params(i64 %self23), !dbg !97
  store i64 %call24, ptr %params, align 8, !dbg !97
  br label %merge20, !dbg !97

else19:                                           ; preds = %merge
  %self25 = load i64, ptr %self, align 8, !dbg !97
  %self26 = load i64, ptr %self, align 8, !dbg !97
  %call27 = call i64 @Parser.cur_pos(i64 %self26), !dbg !97
  %call28 = call i64 @Parser.error(i64 %self25, i64 %call27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !97
  %open_steps = alloca i64, align 8, !dbg !98
  store i64 0, ptr %open_steps, align 8, !dbg !98
    #dbg_declare(ptr %open_steps, !81, !DIExpression(), !99)
  br label %while.cond, !dbg !100

merge20:                                          ; preds = %merge81, %then18
  %ifval87 = phi i64 [ %call24, %then18 ], [ %ifval86, %merge81 ], !dbg !101
  %self88 = load i64, ptr %self, align 8, !dbg !101
  %etag89 = call i64 @TokenKind.RParen(), !dbg !101
  %call90 = call i64 @Parser.check(i64 %self88, i64 %etag89), !dbg !101
  %cond91 = trunc i64 %call90 to i1, !dbg !101
  br i1 %cond91, label %then92, label %else93, !dbg !101

while.cond:                                       ; preds = %while.body, %else19
  %self29 = load i64, ptr %self, align 8, !dbg !100
  %call30 = call i64 @Parser.at_end(i64 %self29), !dbg !100
  %not.cmp = icmp eq i64 %call30, 0, !dbg !100
  %not = zext i1 %not.cmp to i64, !dbg !100
  %and.l = trunc i64 %not to i1, !dbg !100
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !100

while.body:                                       ; preds = %and.merge68
  %self73 = load i64, ptr %self, align 8, !dbg !100
  %call74 = call i64 @Parser.advance(i64 %self73), !dbg !100
  %cur = load i64, ptr %open_steps, align 8, !dbg !102
  %addaug = add i64 %cur, 1, !dbg !102
  store i64 %addaug, ptr %open_steps, align 8, !dbg !102
  br label %while.cond, !dbg !102

while.end:                                        ; preds = %and.merge68
  %self75 = load i64, ptr %self, align 8, !dbg !102
  %etag76 = call i64 @TokenKind.LParen(), !dbg !102
  %call77 = call i64 @Parser.check(i64 %self75, i64 %etag76), !dbg !102
  %cond78 = trunc i64 %call77 to i1, !dbg !102
  br i1 %cond78, label %then79, label %else80, !dbg !102

and.rhs:                                          ; preds = %while.cond
  %self31 = load i64, ptr %self, align 8, !dbg !100
  %etag32 = call i64 @TokenKind.LParen(), !dbg !100
  %call33 = call i64 @Parser.check(i64 %self31, i64 %etag32), !dbg !100
  %not.cmp34 = icmp eq i64 %call33, 0, !dbg !100
  %not35 = zext i1 %not.cmp34 to i64, !dbg !100
  %and.r = trunc i64 %not35 to i1, !dbg !100
  br label %and.merge, !dbg !100

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not35, %and.rhs ], !dbg !100
  %and.l36 = trunc i64 %and to i1, !dbg !100
  br i1 %and.l36, label %and.rhs37, label %and.merge38, !dbg !100

and.rhs37:                                        ; preds = %and.merge
  %self39 = load i64, ptr %self, align 8, !dbg !100
  %etag40 = call i64 @TokenKind.LBrace(), !dbg !100
  %call41 = call i64 @Parser.check(i64 %self39, i64 %etag40), !dbg !100
  %not.cmp42 = icmp eq i64 %call41, 0, !dbg !100
  %not43 = zext i1 %not.cmp42 to i64, !dbg !100
  %and.r44 = trunc i64 %not43 to i1, !dbg !100
  br label %and.merge38, !dbg !100

and.merge38:                                      ; preds = %and.rhs37, %and.merge
  %and45 = phi i64 [ 0, %and.merge ], [ %not43, %and.rhs37 ], !dbg !100
  %and.l46 = trunc i64 %and45 to i1, !dbg !100
  br i1 %and.l46, label %and.rhs47, label %and.merge48, !dbg !100

and.rhs47:                                        ; preds = %and.merge38
  %self49 = load i64, ptr %self, align 8, !dbg !100
  %etag50 = call i64 @TokenKind.Newline(), !dbg !100
  %call51 = call i64 @Parser.check(i64 %self49, i64 %etag50), !dbg !100
  %not.cmp52 = icmp eq i64 %call51, 0, !dbg !100
  %not53 = zext i1 %not.cmp52 to i64, !dbg !100
  %and.r54 = trunc i64 %not53 to i1, !dbg !100
  br label %and.merge48, !dbg !100

and.merge48:                                      ; preds = %and.rhs47, %and.merge38
  %and55 = phi i64 [ 0, %and.merge38 ], [ %not53, %and.rhs47 ], !dbg !100
  %and.l56 = trunc i64 %and55 to i1, !dbg !100
  br i1 %and.l56, label %and.rhs57, label %and.merge58, !dbg !100

and.rhs57:                                        ; preds = %and.merge48
  %self59 = load i64, ptr %self, align 8, !dbg !100
  %etag60 = call i64 @TokenKind.KwWhere(), !dbg !100
  %call61 = call i64 @Parser.check(i64 %self59, i64 %etag60), !dbg !100
  %not.cmp62 = icmp eq i64 %call61, 0, !dbg !100
  %not63 = zext i1 %not.cmp62 to i64, !dbg !100
  %and.r64 = trunc i64 %not63 to i1, !dbg !100
  br label %and.merge58, !dbg !100

and.merge58:                                      ; preds = %and.rhs57, %and.merge48
  %and65 = phi i64 [ 0, %and.merge48 ], [ %not63, %and.rhs57 ], !dbg !100
  %and.l66 = trunc i64 %and65 to i1, !dbg !100
  br i1 %and.l66, label %and.rhs67, label %and.merge68, !dbg !100

and.rhs67:                                        ; preds = %and.merge58
  %open_steps69 = load i64, ptr %open_steps, align 8, !dbg !100
  %lt = icmp slt i64 %open_steps69, 512, !dbg !100
  %lt.i64 = zext i1 %lt to i64, !dbg !100
  %and.r70 = trunc i64 %lt.i64 to i1, !dbg !100
  br label %and.merge68, !dbg !100

and.merge68:                                      ; preds = %and.rhs67, %and.merge58
  %and71 = phi i64 [ 0, %and.merge58 ], [ %lt.i64, %and.rhs67 ], !dbg !100
  %cond72 = trunc i64 %and71 to i1, !dbg !100
  br i1 %cond72, label %while.body, label %while.end, !dbg !100

then79:                                           ; preds = %while.end
  %self82 = load i64, ptr %self, align 8, !dbg !102
  %call83 = call i64 @Parser.advance(i64 %self82), !dbg !102
  %self84 = load i64, ptr %self, align 8, !dbg !101
  %call85 = call i64 @Parser.parse_params(i64 %self84), !dbg !101
  store i64 %call85, ptr %params, align 8, !dbg !101
  br label %merge81, !dbg !101

else80:                                           ; preds = %while.end
  br label %merge81, !dbg !101

merge81:                                          ; preds = %else80, %then79
  %ifval86 = phi i64 [ %call85, %then79 ], [ 0, %else80 ], !dbg !101
  br label %merge20, !dbg !101

then92:                                           ; preds = %merge20
  %self95 = load i64, ptr %self, align 8, !dbg !101
  %call96 = call i64 @Parser.advance(i64 %self95), !dbg !101
  br label %merge94, !dbg !101

else93:                                           ; preds = %merge20
  %self97 = load i64, ptr %self, align 8, !dbg !101
  %call98 = call i64 @Parser.at_end(i64 %self97), !dbg !101
  %not.cmp99 = icmp eq i64 %call98, 0, !dbg !101
  %not100 = zext i1 %not.cmp99 to i64, !dbg !101
  %and.l101 = trunc i64 %not100 to i1, !dbg !101
  br i1 %and.l101, label %and.rhs102, label %and.merge103, !dbg !101

merge94:                                          ; preds = %merge134, %then92
  %ifval210 = phi i64 [ %call96, %then92 ], [ %ifval209, %merge134 ], !dbg !103
  %ret_type = alloca i64, align 8, !dbg !104
  %etag211 = call i64 @Option.None(), !dbg !104
  store i64 %etag211, ptr %ret_type, align 8, !dbg !104
    #dbg_declare(ptr %ret_type, !83, !DIExpression(), !105)
  %self212 = load i64, ptr %self, align 8, !dbg !104
  %etag213 = call i64 @TokenKind.LBrace(), !dbg !104
  %call214 = call i64 @Parser.check(i64 %self212, i64 %etag213), !dbg !104
  %not.cmp215 = icmp eq i64 %call214, 0, !dbg !104
  %not216 = zext i1 %not.cmp215 to i64, !dbg !104
  %and.l217 = trunc i64 %not216 to i1, !dbg !104
  br i1 %and.l217, label %and.rhs218, label %and.merge219, !dbg !104

and.rhs102:                                       ; preds = %else93
  %self104 = load i64, ptr %self, align 8, !dbg !101
  %etag105 = call i64 @TokenKind.LBrace(), !dbg !101
  %call106 = call i64 @Parser.check(i64 %self104, i64 %etag105), !dbg !101
  %not.cmp107 = icmp eq i64 %call106, 0, !dbg !101
  %not108 = zext i1 %not.cmp107 to i64, !dbg !101
  %and.r109 = trunc i64 %not108 to i1, !dbg !101
  br label %and.merge103, !dbg !101

and.merge103:                                     ; preds = %and.rhs102, %else93
  %and110 = phi i64 [ 0, %else93 ], [ %not108, %and.rhs102 ], !dbg !101
  %and.l111 = trunc i64 %and110 to i1, !dbg !101
  br i1 %and.l111, label %and.rhs112, label %and.merge113, !dbg !101

and.rhs112:                                       ; preds = %and.merge103
  %self114 = load i64, ptr %self, align 8, !dbg !101
  %etag115 = call i64 @TokenKind.Newline(), !dbg !101
  %call116 = call i64 @Parser.check(i64 %self114, i64 %etag115), !dbg !101
  %not.cmp117 = icmp eq i64 %call116, 0, !dbg !101
  %not118 = zext i1 %not.cmp117 to i64, !dbg !101
  %and.r119 = trunc i64 %not118 to i1, !dbg !101
  br label %and.merge113, !dbg !101

and.merge113:                                     ; preds = %and.rhs112, %and.merge103
  %and120 = phi i64 [ 0, %and.merge103 ], [ %not118, %and.rhs112 ], !dbg !101
  %and.l121 = trunc i64 %and120 to i1, !dbg !101
  br i1 %and.l121, label %and.rhs122, label %and.merge123, !dbg !101

and.rhs122:                                       ; preds = %and.merge113
  %self124 = load i64, ptr %self, align 8, !dbg !101
  %etag125 = call i64 @TokenKind.KwWhere(), !dbg !101
  %call126 = call i64 @Parser.check(i64 %self124, i64 %etag125), !dbg !101
  %not.cmp127 = icmp eq i64 %call126, 0, !dbg !101
  %not128 = zext i1 %not.cmp127 to i64, !dbg !101
  %and.r129 = trunc i64 %not128 to i1, !dbg !101
  br label %and.merge123, !dbg !101

and.merge123:                                     ; preds = %and.rhs122, %and.merge113
  %and130 = phi i64 [ 0, %and.merge113 ], [ %not128, %and.rhs122 ], !dbg !101
  %cond131 = trunc i64 %and130 to i1, !dbg !101
  br i1 %cond131, label %then132, label %else133, !dbg !101

then132:                                          ; preds = %and.merge123
  %self135 = load i64, ptr %self, align 8, !dbg !101
  %self136 = load i64, ptr %self, align 8, !dbg !101
  %call137 = call i64 @Parser.cur_pos(i64 %self136), !dbg !101
  %call138 = call i64 @Parser.error(i64 %self135, i64 %call137, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !101
  %close_steps = alloca i64, align 8, !dbg !106
  store i64 0, ptr %close_steps, align 8, !dbg !106
    #dbg_declare(ptr %close_steps, !82, !DIExpression(), !107)
  br label %while.cond139, !dbg !108

else133:                                          ; preds = %and.merge123
  br label %merge134, !dbg !103

merge134:                                         ; preds = %else133, %merge205
  %ifval209 = phi i64 [ %ifval208, %merge205 ], [ 0, %else133 ], !dbg !103
  br label %merge94, !dbg !103

while.cond139:                                    ; preds = %while.body140, %then132
  %self142 = load i64, ptr %self, align 8, !dbg !108
  %call143 = call i64 @Parser.at_end(i64 %self142), !dbg !108
  %not.cmp144 = icmp eq i64 %call143, 0, !dbg !108
  %not145 = zext i1 %not.cmp144 to i64, !dbg !108
  %and.l146 = trunc i64 %not145 to i1, !dbg !108
  br i1 %and.l146, label %and.rhs147, label %and.merge148, !dbg !108

while.body140:                                    ; preds = %and.merge188
  %self195 = load i64, ptr %self, align 8, !dbg !108
  %call196 = call i64 @Parser.advance(i64 %self195), !dbg !108
  %cur197 = load i64, ptr %close_steps, align 8, !dbg !103
  %addaug198 = add i64 %cur197, 1, !dbg !103
  store i64 %addaug198, ptr %close_steps, align 8, !dbg !103
  br label %while.cond139, !dbg !103

while.end141:                                     ; preds = %and.merge188
  %self199 = load i64, ptr %self, align 8, !dbg !103
  %etag200 = call i64 @TokenKind.RParen(), !dbg !103
  %call201 = call i64 @Parser.check(i64 %self199, i64 %etag200), !dbg !103
  %cond202 = trunc i64 %call201 to i1, !dbg !103
  br i1 %cond202, label %then203, label %else204, !dbg !103

and.rhs147:                                       ; preds = %while.cond139
  %self149 = load i64, ptr %self, align 8, !dbg !108
  %etag150 = call i64 @TokenKind.RParen(), !dbg !108
  %call151 = call i64 @Parser.check(i64 %self149, i64 %etag150), !dbg !108
  %not.cmp152 = icmp eq i64 %call151, 0, !dbg !108
  %not153 = zext i1 %not.cmp152 to i64, !dbg !108
  %and.r154 = trunc i64 %not153 to i1, !dbg !108
  br label %and.merge148, !dbg !108

and.merge148:                                     ; preds = %and.rhs147, %while.cond139
  %and155 = phi i64 [ 0, %while.cond139 ], [ %not153, %and.rhs147 ], !dbg !108
  %and.l156 = trunc i64 %and155 to i1, !dbg !108
  br i1 %and.l156, label %and.rhs157, label %and.merge158, !dbg !108

and.rhs157:                                       ; preds = %and.merge148
  %self159 = load i64, ptr %self, align 8, !dbg !108
  %etag160 = call i64 @TokenKind.LBrace(), !dbg !108
  %call161 = call i64 @Parser.check(i64 %self159, i64 %etag160), !dbg !108
  %not.cmp162 = icmp eq i64 %call161, 0, !dbg !108
  %not163 = zext i1 %not.cmp162 to i64, !dbg !108
  %and.r164 = trunc i64 %not163 to i1, !dbg !108
  br label %and.merge158, !dbg !108

and.merge158:                                     ; preds = %and.rhs157, %and.merge148
  %and165 = phi i64 [ 0, %and.merge148 ], [ %not163, %and.rhs157 ], !dbg !108
  %and.l166 = trunc i64 %and165 to i1, !dbg !108
  br i1 %and.l166, label %and.rhs167, label %and.merge168, !dbg !108

and.rhs167:                                       ; preds = %and.merge158
  %self169 = load i64, ptr %self, align 8, !dbg !108
  %etag170 = call i64 @TokenKind.Newline(), !dbg !108
  %call171 = call i64 @Parser.check(i64 %self169, i64 %etag170), !dbg !108
  %not.cmp172 = icmp eq i64 %call171, 0, !dbg !108
  %not173 = zext i1 %not.cmp172 to i64, !dbg !108
  %and.r174 = trunc i64 %not173 to i1, !dbg !108
  br label %and.merge168, !dbg !108

and.merge168:                                     ; preds = %and.rhs167, %and.merge158
  %and175 = phi i64 [ 0, %and.merge158 ], [ %not173, %and.rhs167 ], !dbg !108
  %and.l176 = trunc i64 %and175 to i1, !dbg !108
  br i1 %and.l176, label %and.rhs177, label %and.merge178, !dbg !108

and.rhs177:                                       ; preds = %and.merge168
  %self179 = load i64, ptr %self, align 8, !dbg !108
  %etag180 = call i64 @TokenKind.KwWhere(), !dbg !108
  %call181 = call i64 @Parser.check(i64 %self179, i64 %etag180), !dbg !108
  %not.cmp182 = icmp eq i64 %call181, 0, !dbg !108
  %not183 = zext i1 %not.cmp182 to i64, !dbg !108
  %and.r184 = trunc i64 %not183 to i1, !dbg !108
  br label %and.merge178, !dbg !108

and.merge178:                                     ; preds = %and.rhs177, %and.merge168
  %and185 = phi i64 [ 0, %and.merge168 ], [ %not183, %and.rhs177 ], !dbg !108
  %and.l186 = trunc i64 %and185 to i1, !dbg !108
  br i1 %and.l186, label %and.rhs187, label %and.merge188, !dbg !108

and.rhs187:                                       ; preds = %and.merge178
  %close_steps189 = load i64, ptr %close_steps, align 8, !dbg !108
  %lt190 = icmp slt i64 %close_steps189, 512, !dbg !108
  %lt.i64191 = zext i1 %lt190 to i64, !dbg !108
  %and.r192 = trunc i64 %lt.i64191 to i1, !dbg !108
  br label %and.merge188, !dbg !108

and.merge188:                                     ; preds = %and.rhs187, %and.merge178
  %and193 = phi i64 [ 0, %and.merge178 ], [ %lt.i64191, %and.rhs187 ], !dbg !108
  %cond194 = trunc i64 %and193 to i1, !dbg !108
  br i1 %cond194, label %while.body140, label %while.end141, !dbg !108

then203:                                          ; preds = %while.end141
  %self206 = load i64, ptr %self, align 8, !dbg !103
  %call207 = call i64 @Parser.advance(i64 %self206), !dbg !103
  br label %merge205, !dbg !103

else204:                                          ; preds = %while.end141
  br label %merge205, !dbg !103

merge205:                                         ; preds = %else204, %then203
  %ifval208 = phi i64 [ %call207, %then203 ], [ 0, %else204 ], !dbg !103
  br label %merge134, !dbg !103

and.rhs218:                                       ; preds = %merge94
  %self220 = load i64, ptr %self, align 8, !dbg !104
  %etag221 = call i64 @TokenKind.Newline(), !dbg !104
  %call222 = call i64 @Parser.check(i64 %self220, i64 %etag221), !dbg !104
  %not.cmp223 = icmp eq i64 %call222, 0, !dbg !104
  %not224 = zext i1 %not.cmp223 to i64, !dbg !104
  %and.r225 = trunc i64 %not224 to i1, !dbg !104
  br label %and.merge219, !dbg !104

and.merge219:                                     ; preds = %and.rhs218, %merge94
  %and226 = phi i64 [ 0, %merge94 ], [ %not224, %and.rhs218 ], !dbg !104
  %and.l227 = trunc i64 %and226 to i1, !dbg !104
  br i1 %and.l227, label %and.rhs228, label %and.merge229, !dbg !104

and.rhs228:                                       ; preds = %and.merge219
  %self230 = load i64, ptr %self, align 8, !dbg !104
  %etag231 = call i64 @TokenKind.EOF(), !dbg !104
  %call232 = call i64 @Parser.check(i64 %self230, i64 %etag231), !dbg !104
  %not.cmp233 = icmp eq i64 %call232, 0, !dbg !104
  %not234 = zext i1 %not.cmp233 to i64, !dbg !104
  %and.r235 = trunc i64 %not234 to i1, !dbg !104
  br label %and.merge229, !dbg !104

and.merge229:                                     ; preds = %and.rhs228, %and.merge219
  %and236 = phi i64 [ 0, %and.merge219 ], [ %not234, %and.rhs228 ], !dbg !104
  %and.l237 = trunc i64 %and236 to i1, !dbg !104
  br i1 %and.l237, label %and.rhs238, label %and.merge239, !dbg !104

and.rhs238:                                       ; preds = %and.merge229
  %self240 = load i64, ptr %self, align 8, !dbg !104
  %etag241 = call i64 @TokenKind.KwWhere(), !dbg !104
  %call242 = call i64 @Parser.check(i64 %self240, i64 %etag241), !dbg !104
  %not.cmp243 = icmp eq i64 %call242, 0, !dbg !104
  %not244 = zext i1 %not.cmp243 to i64, !dbg !104
  %and.r245 = trunc i64 %not244 to i1, !dbg !104
  br label %and.merge239, !dbg !104

and.merge239:                                     ; preds = %and.rhs238, %and.merge229
  %and246 = phi i64 [ 0, %and.merge229 ], [ %not244, %and.rhs238 ], !dbg !104
  %cond247 = trunc i64 %and246 to i1, !dbg !104
  br i1 %cond247, label %then248, label %else249, !dbg !104

then248:                                          ; preds = %and.merge239
  %self251 = load i64, ptr %self, align 8, !dbg !104
  %call252 = call i64 @Parser.is_type_start_token(i64 %self251), !dbg !104
  %cond253 = trunc i64 %call252 to i1, !dbg !104
  br i1 %cond253, label %then254, label %else255, !dbg !104

else249:                                          ; preds = %and.merge239
  br label %merge250, !dbg !109

merge250:                                         ; preds = %else249, %merge256
  %ifval284 = phi i64 [ %ifval283, %merge256 ], [ 0, %else249 ], !dbg !109
  %where_clauses = alloca i64, align 8, !dbg !110
  %call285 = call i64 @List.new(), !dbg !110
  store i64 %call285, ptr %where_clauses, align 8, !dbg !110
    #dbg_declare(ptr %where_clauses, !84, !DIExpression(), !111)
  %self286 = load i64, ptr %self, align 8, !dbg !110
  %etag287 = call i64 @TokenKind.KwWhere(), !dbg !110
  %call288 = call i64 @Parser.check(i64 %self286, i64 %etag287), !dbg !110
  %cond289 = trunc i64 %call288 to i1, !dbg !110
  br i1 %cond289, label %then290, label %else291, !dbg !110

then254:                                          ; preds = %then248
  %tag = call i64 @Option.Some(), !dbg !109
  %self257 = load i64, ptr %self, align 8, !dbg !109
  %call258 = call i64 @Parser.parse_type(i64 %self257), !dbg !109
  %shl = shl i64 %call258, 8, !dbg !109
  %enum = or i64 %shl, %tag, !dbg !109
  store i64 %enum, ptr %ret_type, align 8, !dbg !109
  br label %merge256, !dbg !109

else255:                                          ; preds = %then248
  %self259 = load i64, ptr %self, align 8, !dbg !109
  %self260 = load i64, ptr %self, align 8, !dbg !109
  %call261 = call i64 @Parser.cur_pos(i64 %self260), !dbg !109
  %call262 = call i64 @Parser.error(i64 %self259, i64 %call261, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !109
  %self263 = load i64, ptr %self, align 8, !dbg !109
  %call264 = call i64 @Parser.at_end(i64 %self263), !dbg !109
  %not.cmp265 = icmp eq i64 %call264, 0, !dbg !109
  %not266 = zext i1 %not.cmp265 to i64, !dbg !109
  %and.l267 = trunc i64 %not266 to i1, !dbg !109
  br i1 %and.l267, label %and.rhs268, label %and.merge269, !dbg !109

merge256:                                         ; preds = %merge279, %then254
  %ifval283 = phi i64 [ %enum, %then254 ], [ %ifval282, %merge279 ], !dbg !109
  br label %merge250, !dbg !109

and.rhs268:                                       ; preds = %else255
  %self270 = load i64, ptr %self, align 8, !dbg !109
  %call271 = call i64 @Parser.is_decl_start(i64 %self270), !dbg !109
  %not.cmp272 = icmp eq i64 %call271, 0, !dbg !109
  %not273 = zext i1 %not.cmp272 to i64, !dbg !109
  %and.r274 = trunc i64 %not273 to i1, !dbg !109
  br label %and.merge269, !dbg !109

and.merge269:                                     ; preds = %and.rhs268, %else255
  %and275 = phi i64 [ 0, %else255 ], [ %not273, %and.rhs268 ], !dbg !109
  %cond276 = trunc i64 %and275 to i1, !dbg !109
  br i1 %cond276, label %then277, label %else278, !dbg !109

then277:                                          ; preds = %and.merge269
  %self280 = load i64, ptr %self, align 8, !dbg !109
  %call281 = call i64 @Parser.advance(i64 %self280), !dbg !109
  br label %merge279, !dbg !109

else278:                                          ; preds = %and.merge269
  br label %merge279, !dbg !109

merge279:                                         ; preds = %else278, %then277
  %ifval282 = phi i64 [ %call281, %then277 ], [ 0, %else278 ], !dbg !109
  br label %merge256, !dbg !109

then290:                                          ; preds = %merge250
  %self293 = load i64, ptr %self, align 8, !dbg !112
  %call294 = call i64 @Parser.parse_where_clauses(i64 %self293), !dbg !112
  store i64 %call294, ptr %where_clauses, align 8, !dbg !112
  br label %merge292, !dbg !112

else291:                                          ; preds = %merge250
  br label %merge292, !dbg !112

merge292:                                         ; preds = %else291, %then290
  %ifval295 = phi i64 [ %call294, %then290 ], [ 0, %else291 ], !dbg !112
  %self296 = load i64, ptr %self, align 8, !dbg !112
  %call297 = call i64 @Parser.skip_newlines(i64 %self296), !dbg !112
  %has_body = alloca i64, align 8, !dbg !113
  store i64 0, ptr %has_body, align 8, !dbg !113
    #dbg_declare(ptr %has_body, !85, !DIExpression(), !114)
  %body_block = alloca i64, align 8, !dbg !115
  %self298 = load i64, ptr %self, align 8, !dbg !115
  %a.ptr = inttoptr i64 %self298 to ptr, !dbg !115
  %a.ptr299 = inttoptr i64 %call to ptr, !dbg !115
  %call300 = call i64 @Parser.empty_block(ptr %a.ptr, ptr %a.ptr299), !dbg !115
  store i64 %call300, ptr %body_block, align 8, !dbg !115
    #dbg_declare(ptr %body_block, !86, !DIExpression(), !116)
  %body = alloca i64, align 8, !dbg !117
  %etag301 = call i64 @Option.None(), !dbg !117
  store i64 %etag301, ptr %body, align 8, !dbg !117
    #dbg_declare(ptr %body, !87, !DIExpression(), !118)
  %self302 = load i64, ptr %self, align 8, !dbg !117
  %etag303 = call i64 @TokenKind.LBrace(), !dbg !117
  %call304 = call i64 @Parser.check(i64 %self302, i64 %etag303), !dbg !117
  %cond305 = trunc i64 %call304 to i1, !dbg !117
  br i1 %cond305, label %then306, label %else307, !dbg !117

then306:                                          ; preds = %merge292
  %self309 = load i64, ptr %self, align 8, !dbg !119
  %call310 = call i64 @Parser.parse_block(i64 %self309), !dbg !119
  store i64 %call310, ptr %body_block, align 8, !dbg !119
  store i64 1, ptr %has_body, align 8, !dbg !120
  %self311 = load i64, ptr %self, align 8, !dbg !121
  %body_block312 = load i64, ptr %body_block, align 8, !dbg !121
  %call313 = call i64 @Parser.inject_sandbox_installs(i64 %self311, i64 %body_block312, i64 %call), !dbg !121
  store i64 %call313, ptr %body_block, align 8, !dbg !121
  %tag314 = call i64 @Option.Some(), !dbg !122
  %body_block315 = load i64, ptr %body_block, align 8, !dbg !122
  %shl316 = shl i64 %body_block315, 8, !dbg !122
  %enum317 = or i64 %shl316, %tag314, !dbg !122
  store i64 %enum317, ptr %body, align 8, !dbg !122
  br label %merge308, !dbg !122

else307:                                          ; preds = %merge292
  br label %merge308, !dbg !122

merge308:                                         ; preds = %else307, %then306
  %ifval318 = phi i64 [ %enum317, %then306 ], [ 0, %else307 ], !dbg !122
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !123
  %is_pub319 = load i64, ptr %is_pub, align 8, !dbg !123
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !123
  store i64 %is_pub319, ptr %field, align 8, !dbg !123
  %field320 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !123
  store i64 %call, ptr %field320, align 8, !dbg !123
  %name321 = load ptr, ptr %name, align 8, !dbg !123
  %v.i64 = ptrtoint ptr %name321 to i64, !dbg !123
  %field322 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !123
  store i64 %v.i64, ptr %field322, align 8, !dbg !123
  %field323 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !123
  store i64 %call12, ptr %field323, align 8, !dbg !123
  %params324 = load i64, ptr %params, align 8, !dbg !123
  %field325 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !123
  store i64 %params324, ptr %field325, align 8, !dbg !123
  %ret_type326 = load i64, ptr %ret_type, align 8, !dbg !123
  %field327 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !123
  store i64 %ret_type326, ptr %field327, align 8, !dbg !123
  %where_clauses328 = load i64, ptr %where_clauses, align 8, !dbg !123
  %field329 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !123
  store i64 %where_clauses328, ptr %field329, align 8, !dbg !123
  %has_body330 = load i64, ptr %has_body, align 8, !dbg !123
  %field331 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !123
  store i64 %has_body330, ptr %field331, align 8, !dbg !123
  %body_block332 = load i64, ptr %body_block, align 8, !dbg !123
  %field333 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !123
  store i64 %body_block332, ptr %field333, align 8, !dbg !123
  %body334 = load i64, ptr %body, align 8, !dbg !123
  %field335 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !123
  store i64 %body334, ptr %field335, align 8, !dbg !123
  %effect336 = load i64, ptr %effect, align 8, !dbg !123
  %field337 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !123
  store i64 %effect336, ptr %field337, align 8, !dbg !123
  %self338 = load i64, ptr %self, align 8, !dbg !123
  %a.ptr339 = inttoptr i64 %self338 to ptr, !dbg !123
  %call340 = call ptr @Parser.consume_annotations(ptr %a.ptr339), !dbg !123
  %r.nat = ptrtoint ptr %call340 to i64, !dbg !123
  %field341 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !123
  store i64 %r.nat, ptr %field341, align 8, !dbg !123
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !123
  ret i64 %struct.i64, !dbg !123
}

declare i64 @TokenKind.KwStruct()

define void @Parser.warn_unsupported_annotations(ptr %0, ptr %1) !dbg !124 {
entry:
  %self = alloca ptr, align 8, !dbg !125
  store ptr %0, ptr %self, align 8, !dbg !125
  %kind = alloca ptr, align 8, !dbg !125
  store ptr %1, ptr %kind, align 8, !dbg !125
  %self1 = load i64, ptr %self, align 8, !dbg !125
  %xm.ptr = inttoptr i64 %self1 to ptr, !dbg !125
  %fget = call i64 @Parser.__field_get_pending_annotations(ptr %xm.ptr), !dbg !125
  %call = call i64 @List.len(i64 %fget), !dbg !125
  %gt = icmp sgt i64 %call, 0, !dbg !125
  %gt.i64 = zext i1 %gt to i64, !dbg !125
  %cond = trunc i64 %gt.i64 to i1, !dbg !125
  br i1 %cond, label %then, label %else, !dbg !125

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !125
  %self3 = load i64, ptr %self, align 8, !dbg !125
  %call4 = call i64 @Parser.cur_pos(i64 %self3), !dbg !125
  %call5 = call i64 @Parser.error(i64 %self2, i64 %call4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !125
  %call6 = call i64 @List.new(), !dbg !129
  %self7 = load i64, ptr %self, align 8, !dbg !129
  %xm.ptr8 = inttoptr i64 %self7 to ptr, !dbg !129
  %fset = call i64 @Parser.__field_set_pending_annotations(ptr %xm.ptr8, i64 %call6), !dbg !129
  br label %merge, !dbg !129

else:                                             ; preds = %entry
  br label %merge, !dbg !129

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ 0, %else ], !dbg !129
  ret void, !dbg !129
}

declare ptr @Decl.Struct(i64)

define i64 @Parser.parse_struct_decl(ptr %0, i1 %1) !dbg !130 {
entry:
  %self = alloca ptr, align 8, !dbg !129
  store ptr %0, ptr %self, align 8, !dbg !129
  %is_pub = alloca i64, align 8, !dbg !129
  %p.nat = zext i1 %1 to i64, !dbg !129
  store i64 %p.nat, ptr %is_pub, align 8, !dbg !129
  %self1 = load i64, ptr %self, align 8, !dbg !147
  %etag = call i64 @TokenKind.KwStruct(), !dbg !147
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !147
  %struct_pos = alloca i64, align 8, !dbg !147
  store i64 %call, ptr %struct_pos, align 8, !dbg !147
    #dbg_declare(ptr %struct_pos, !132, !DIExpression(), !148)
  %name = alloca ptr, align 8, !dbg !149
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !149
    #dbg_declare(ptr %name, !133, !DIExpression(), !150)
  %self2 = load i64, ptr %self, align 8, !dbg !149
  %etag3 = call i64 @TokenKind.Ident(), !dbg !149
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !149
  %cond = trunc i64 %call4 to i1, !dbg !149
  br i1 %cond, label %then, label %else, !dbg !149

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !151
  %call6 = call i64 @Parser.advance_lexeme(i64 %self5), !dbg !151
  store i64 %call6, ptr %name, align 8, !dbg !151
  br label %merge, !dbg !151

else:                                             ; preds = %entry
  %self7 = load i64, ptr %self, align 8, !dbg !151
  %self8 = load i64, ptr %self, align 8, !dbg !151
  %call9 = call i64 @Parser.cur_pos(i64 %self8), !dbg !151
  %call10 = call i64 @Parser.error(i64 %self7, i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !151
  br label %merge, !dbg !151

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ %call10, %else ], !dbg !151
  %self11 = load i64, ptr %self, align 8, !dbg !152
  %call12 = call i64 @Parser.parse_type_params(i64 %self11), !dbg !152
  %type_params = alloca i64, align 8, !dbg !152
  store i64 %call12, ptr %type_params, align 8, !dbg !152
    #dbg_declare(ptr %type_params, !134, !DIExpression(), !153)
  %self13 = load i64, ptr %self, align 8, !dbg !152
  %call14 = call i64 @Parser.skip_newlines(i64 %self13), !dbg !152
  %self15 = load i64, ptr %self, align 8, !dbg !152
  %etag16 = call i64 @TokenKind.LBrace(), !dbg !152
  %call17 = call i64 @Parser.expect(i64 %self15, i64 %etag16), !dbg !152
  %self18 = load i64, ptr %self, align 8, !dbg !152
  %call19 = call i64 @Parser.skip_newlines(i64 %self18), !dbg !152
  %fields = alloca i64, align 8, !dbg !154
  %call20 = call i64 @List.new(), !dbg !154
  store i64 %call20, ptr %fields, align 8, !dbg !154
    #dbg_declare(ptr %fields, !135, !DIExpression(), !155)
  %methods = alloca i64, align 8, !dbg !156
  %call21 = call i64 @List.new(), !dbg !156
  store i64 %call21, ptr %methods, align 8, !dbg !156
    #dbg_declare(ptr %methods, !136, !DIExpression(), !157)
  %embeds = alloca i64, align 8, !dbg !158
  %call22 = call i64 @List.new(), !dbg !158
  store i64 %call22, ptr %embeds, align 8, !dbg !158
    #dbg_declare(ptr %embeds, !137, !DIExpression(), !159)
  %rb = alloca i64, align 8, !dbg !160
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !160
    #dbg_declare(ptr %rb, !138, !DIExpression(), !161)
  %steps = alloca i64, align 8, !dbg !162
  store i64 0, ptr %steps, align 8, !dbg !162
    #dbg_declare(ptr %steps, !139, !DIExpression(), !163)
  br label %while.cond, !dbg !164

while.cond:                                       ; preds = %merge294, %merge
  %self23 = load i64, ptr %self, align 8, !dbg !164
  %call24 = call i64 @Parser.at_end(i64 %self23), !dbg !164
  %not.cmp = icmp eq i64 %call24, 0, !dbg !164
  %not = zext i1 %not.cmp to i64, !dbg !164
  %cond25 = trunc i64 %not to i1, !dbg !164
  br i1 %cond25, label %while.body, label %while.end, !dbg !164

while.body:                                       ; preds = %while.cond
  %steps26 = load i64, ptr %steps, align 8, !dbg !164
  %ge = icmp sge i64 %steps26, 4096, !dbg !164
  %ge.i64 = zext i1 %ge to i64, !dbg !164
  %cond27 = trunc i64 %ge.i64 to i1, !dbg !164
  br i1 %cond27, label %then28, label %else29, !dbg !164

while.end:                                        ; preds = %then92, %then42, %then28, %while.cond
  %self311 = load i64, ptr %self, align 8, !dbg !165
  %etag312 = call i64 @TokenKind.RBrace(), !dbg !165
  %call313 = call i64 @Parser.check(i64 %self311, i64 %etag312), !dbg !165
  %cond314 = trunc i64 %call313 to i1, !dbg !165
  br i1 %cond314, label %then315, label %else316, !dbg !165

then28:                                           ; preds = %while.body
  %self31 = load i64, ptr %self, align 8, !dbg !164
  %self32 = load i64, ptr %self, align 8, !dbg !164
  %call33 = call i64 @Parser.cur_pos(i64 %self32), !dbg !164
  %call34 = call i64 @Parser.error(i64 %self31, i64 %call33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !164
  br label %while.end, !dbg !166

else29:                                           ; preds = %while.body
  br label %merge30, !dbg !166

merge30:                                          ; preds = %else29, %post.break
  %ifval35 = phi i64 [ 0, %post.break ], [ 0, %else29 ], !dbg !166
  %cur = load i64, ptr %steps, align 8, !dbg !167
  %addaug = add i64 %cur, 1, !dbg !167
  store i64 %addaug, ptr %steps, align 8, !dbg !167
  %self36 = load i64, ptr %self, align 8, !dbg !167
  %call37 = call i64 @Parser.skip_newlines(i64 %self36), !dbg !167
  %self38 = load i64, ptr %self, align 8, !dbg !167
  %etag39 = call i64 @TokenKind.RBrace(), !dbg !167
  %call40 = call i64 @Parser.check(i64 %self38, i64 %etag39), !dbg !167
  %cond41 = trunc i64 %call40 to i1, !dbg !167
  br i1 %cond41, label %then42, label %else43, !dbg !167

post.break:                                       ; No predecessors!
  br label %merge30, !dbg !166

then42:                                           ; preds = %merge30
  br label %while.end, !dbg !168

else43:                                           ; preds = %merge30
  br label %merge44, !dbg !168

merge44:                                          ; preds = %else43, %post.break45
  %ifval46 = phi i64 [ 0, %post.break45 ], [ 0, %else43 ], !dbg !168
  %self47 = load i64, ptr %self, align 8, !dbg !168
  %call48 = call i64 @Parser.is_decl_start(i64 %self47), !dbg !168
  %and.l = trunc i64 %call48 to i1, !dbg !168
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !168

post.break45:                                     ; No predecessors!
  br label %merge44, !dbg !168

and.rhs:                                          ; preds = %merge44
  %self49 = load i64, ptr %self, align 8, !dbg !168
  %etag50 = call i64 @TokenKind.KwFn(), !dbg !168
  %call51 = call i64 @Parser.check(i64 %self49, i64 %etag50), !dbg !168
  %not.cmp52 = icmp eq i64 %call51, 0, !dbg !168
  %not53 = zext i1 %not.cmp52 to i64, !dbg !168
  %and.r = trunc i64 %not53 to i1, !dbg !168
  br label %and.merge, !dbg !168

and.merge:                                        ; preds = %and.rhs, %merge44
  %and = phi i64 [ 0, %merge44 ], [ %not53, %and.rhs ], !dbg !168
  %and.l54 = trunc i64 %and to i1, !dbg !168
  br i1 %and.l54, label %and.rhs55, label %and.merge56, !dbg !168

and.rhs55:                                        ; preds = %and.merge
  %self57 = load i64, ptr %self, align 8, !dbg !168
  %etag58 = call i64 @TokenKind.KwPub(), !dbg !168
  %call59 = call i64 @Parser.check(i64 %self57, i64 %etag58), !dbg !168
  %and.l60 = trunc i64 %call59 to i1, !dbg !168
  br i1 %and.l60, label %and.rhs61, label %and.merge62, !dbg !168

and.merge56:                                      ; preds = %and.merge62, %and.merge
  %and71 = phi i64 [ 0, %and.merge ], [ %not69, %and.merge62 ], !dbg !168
  %and.l72 = trunc i64 %and71 to i1, !dbg !168
  br i1 %and.l72, label %and.rhs73, label %and.merge74, !dbg !168

and.rhs61:                                        ; preds = %and.rhs55
  %self63 = load i64, ptr %self, align 8, !dbg !168
  %call64 = call i64 @Parser.peek_kind(i64 %self63), !dbg !168
  %etag65 = call i64 @TokenKind.KwFn(), !dbg !168
  %eq = icmp eq i64 %call64, %etag65, !dbg !168
  %eq.i64 = zext i1 %eq to i64, !dbg !168
  %and.r66 = trunc i64 %eq.i64 to i1, !dbg !168
  br label %and.merge62, !dbg !168

and.merge62:                                      ; preds = %and.rhs61, %and.rhs55
  %and67 = phi i64 [ 0, %and.rhs55 ], [ %eq.i64, %and.rhs61 ], !dbg !168
  %not.cmp68 = icmp eq i64 %and67, 0, !dbg !168
  %not69 = zext i1 %not.cmp68 to i64, !dbg !168
  %and.r70 = trunc i64 %not69 to i1, !dbg !168
  br label %and.merge56, !dbg !168

and.rhs73:                                        ; preds = %and.merge56
  %self75 = load i64, ptr %self, align 8, !dbg !168
  %call76 = call i64 @Parser.is_effect_ident(i64 %self75), !dbg !168
  %and.l77 = trunc i64 %call76 to i1, !dbg !168
  br i1 %and.l77, label %and.rhs78, label %and.merge79, !dbg !168

and.merge74:                                      ; preds = %and.merge79, %and.merge56
  %and90 = phi i64 [ 0, %and.merge56 ], [ %not88, %and.merge79 ], !dbg !168
  %cond91 = trunc i64 %and90 to i1, !dbg !168
  br i1 %cond91, label %then92, label %else93, !dbg !168

and.rhs78:                                        ; preds = %and.rhs73
  %self80 = load i64, ptr %self, align 8, !dbg !168
  %call81 = call i64 @Parser.peek_kind(i64 %self80), !dbg !168
  %etag82 = call i64 @TokenKind.KwFn(), !dbg !168
  %eq83 = icmp eq i64 %call81, %etag82, !dbg !168
  %eq.i6484 = zext i1 %eq83 to i64, !dbg !168
  %and.r85 = trunc i64 %eq.i6484 to i1, !dbg !168
  br label %and.merge79, !dbg !168

and.merge79:                                      ; preds = %and.rhs78, %and.rhs73
  %and86 = phi i64 [ 0, %and.rhs73 ], [ %eq.i6484, %and.rhs78 ], !dbg !168
  %not.cmp87 = icmp eq i64 %and86, 0, !dbg !168
  %not88 = zext i1 %not.cmp87 to i64, !dbg !168
  %and.r89 = trunc i64 %not88 to i1, !dbg !168
  br label %and.merge74, !dbg !168

then92:                                           ; preds = %and.merge74
  %self95 = load i64, ptr %self, align 8, !dbg !168
  %self96 = load i64, ptr %self, align 8, !dbg !168
  %call97 = call i64 @Parser.cur_pos(i64 %self96), !dbg !168
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !168
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !168
  %concat98 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !168
  %concat.i6499 = ptrtoint ptr %concat98 to i64, !dbg !168
  %call100 = call i64 @Parser.error(i64 %self95, i64 %call97, i64 %concat.i6499), !dbg !168
  br label %while.end, !dbg !169

else93:                                           ; preds = %and.merge74
  br label %merge94, !dbg !169

merge94:                                          ; preds = %else93, %post.break101
  %ifval102 = phi i64 [ 0, %post.break101 ], [ 0, %else93 ], !dbg !169
  %self103 = load i64, ptr %self, align 8, !dbg !170
  %xm.ptr = inttoptr i64 %self103 to ptr, !dbg !170
  %fget = call i64 @Parser.__field_get_pos(ptr %xm.ptr), !dbg !170
  %before = alloca i64, align 8, !dbg !170
  store i64 %fget, ptr %before, align 8, !dbg !170
    #dbg_declare(ptr %before, !140, !DIExpression(), !171)
  %member_pub = alloca i64, align 8, !dbg !172
  store i64 0, ptr %member_pub, align 8, !dbg !172
    #dbg_declare(ptr %member_pub, !141, !DIExpression(), !173)
  %self104 = load i64, ptr %self, align 8, !dbg !172
  %etag105 = call i64 @TokenKind.KwPub(), !dbg !172
  %call106 = call i64 @Parser.check(i64 %self104, i64 %etag105), !dbg !172
  %cond107 = trunc i64 %call106 to i1, !dbg !172
  br i1 %cond107, label %then108, label %else109, !dbg !172

post.break101:                                    ; No predecessors!
  br label %merge94, !dbg !169

then108:                                          ; preds = %merge94
  store i64 1, ptr %member_pub, align 8, !dbg !174
  %self111 = load i64, ptr %self, align 8, !dbg !174
  %call112 = call i64 @Parser.advance(i64 %self111), !dbg !174
  br label %merge110, !dbg !174

else109:                                          ; preds = %merge94
  br label %merge110, !dbg !174

merge110:                                         ; preds = %else109, %then108
  %ifval113 = phi i64 [ %call112, %then108 ], [ 0, %else109 ], !dbg !174
  %self114 = load i64, ptr %self, align 8, !dbg !174
  %etag115 = call i64 @TokenKind.KwFn(), !dbg !174
  %call116 = call i64 @Parser.check(i64 %self114, i64 %etag115), !dbg !174
  %cond117 = trunc i64 %call116 to i1, !dbg !174
  br i1 %cond117, label %then118, label %else119, !dbg !174

then118:                                          ; preds = %merge110
  %methods121 = load i64, ptr %methods, align 8, !dbg !174
  %self122 = load i64, ptr %self, align 8, !dbg !174
  %member_pub123 = load i64, ptr %member_pub, align 8, !dbg !174
  %etag124 = call i64 @Option.None(), !dbg !174
  %a.ptr = inttoptr i64 %self122 to ptr, !dbg !174
  %a.i1 = trunc i64 %member_pub123 to i1, !dbg !174
  %a.ptr125 = inttoptr i64 %etag124 to ptr, !dbg !174
  %call126 = call i64 @Parser.parse_fn_decl(ptr %a.ptr, i1 %a.i1, ptr %a.ptr125), !dbg !174
  %call127 = call i64 @List.push(i64 %methods121, i64 %call126), !dbg !174
  br label %merge120, !dbg !174

else119:                                          ; preds = %merge110
  %self128 = load i64, ptr %self, align 8, !dbg !174
  %call129 = call i64 @Parser.is_effect_ident(i64 %self128), !dbg !174
  %and.l130 = trunc i64 %call129 to i1, !dbg !174
  br i1 %and.l130, label %and.rhs131, label %and.merge132, !dbg !174

merge120:                                         ; preds = %merge143, %then118
  %ifval285 = phi i64 [ %call127, %then118 ], [ %ifval284, %merge143 ], !dbg !165
  %self286 = load i64, ptr %self, align 8, !dbg !165
  %xm.ptr287 = inttoptr i64 %self286 to ptr, !dbg !165
  %fget288 = call i64 @Parser.__field_get_pos(ptr %xm.ptr287), !dbg !165
  %eq289 = icmp eq i64 %fget288, %fget, !dbg !165
  %eq.i64290 = zext i1 %eq289 to i64, !dbg !165
  %cond291 = trunc i64 %eq.i64290 to i1, !dbg !165
  br i1 %cond291, label %then292, label %else293, !dbg !165

and.rhs131:                                       ; preds = %else119
  %self133 = load i64, ptr %self, align 8, !dbg !174
  %call134 = call i64 @Parser.peek_kind(i64 %self133), !dbg !174
  %etag135 = call i64 @TokenKind.KwFn(), !dbg !174
  %eq136 = icmp eq i64 %call134, %etag135, !dbg !174
  %eq.i64137 = zext i1 %eq136 to i64, !dbg !174
  %and.r138 = trunc i64 %eq.i64137 to i1, !dbg !174
  br label %and.merge132, !dbg !174

and.merge132:                                     ; preds = %and.rhs131, %else119
  %and139 = phi i64 [ 0, %else119 ], [ %eq.i64137, %and.rhs131 ], !dbg !174
  %cond140 = trunc i64 %and139 to i1, !dbg !174
  br i1 %cond140, label %then141, label %else142, !dbg !174

then141:                                          ; preds = %and.merge132
  %self144 = load i64, ptr %self, align 8, !dbg !175
  %call145 = call i64 @Parser.advance_lexeme(i64 %self144), !dbg !175
  %eff_name = alloca i64, align 8, !dbg !175
  store i64 %call145, ptr %eff_name, align 8, !dbg !175
    #dbg_declare(ptr %eff_name, !142, !DIExpression(), !176)
  %methods146 = load i64, ptr %methods, align 8, !dbg !175
  %self147 = load i64, ptr %self, align 8, !dbg !175
  %member_pub148 = load i64, ptr %member_pub, align 8, !dbg !175
  %tag = call i64 @Option.Some(), !dbg !175
  %shl = shl i64 %call145, 8, !dbg !175
  %enum = or i64 %shl, %tag, !dbg !175
  %a.ptr149 = inttoptr i64 %self147 to ptr, !dbg !175
  %a.i1150 = trunc i64 %member_pub148 to i1, !dbg !175
  %a.ptr151 = inttoptr i64 %enum to ptr, !dbg !175
  %call152 = call i64 @Parser.parse_fn_decl(ptr %a.ptr149, i1 %a.i1150, ptr %a.ptr151), !dbg !175
  %call153 = call i64 @List.push(i64 %methods146, i64 %call152), !dbg !175
  br label %merge143, !dbg !175

else142:                                          ; preds = %and.merge132
  %self154 = load i64, ptr %self, align 8, !dbg !175
  %etag155 = call i64 @TokenKind.Ident(), !dbg !175
  %call156 = call i64 @Parser.check(i64 %self154, i64 %etag155), !dbg !175
  %cond157 = trunc i64 %call156 to i1, !dbg !175
  br i1 %cond157, label %then158, label %else159, !dbg !175

merge143:                                         ; preds = %merge160, %then141
  %ifval284 = phi i64 [ %call153, %then141 ], [ %ifval283, %merge160 ], !dbg !165
  br label %merge120, !dbg !165

then158:                                          ; preds = %else142
  %self161 = load i64, ptr %self, align 8, !dbg !177
  %call162 = call i64 @Parser.cur_pos(i64 %self161), !dbg !177
  %field_pos = alloca i64, align 8, !dbg !177
  store i64 %call162, ptr %field_pos, align 8, !dbg !177
    #dbg_declare(ptr %field_pos, !143, !DIExpression(), !178)
  %self163 = load i64, ptr %self, align 8, !dbg !179
  %call164 = call i64 @Parser.advance_lexeme(i64 %self163), !dbg !179
  %field_name = alloca i64, align 8, !dbg !179
  store i64 %call164, ptr %field_name, align 8, !dbg !179
    #dbg_declare(ptr %field_name, !144, !DIExpression(), !180)
  %field_type = alloca ptr, align 8, !dbg !181
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !181
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !181
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !181
  %field165 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !181
  store i64 %call162, ptr %field165, align 8, !dbg !181
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !181
  %enum.ptr = call ptr @TypeExpr.Named(i64 %struct.i64), !dbg !181
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !181
  store i64 %enum.i64, ptr %field_type, align 8, !dbg !181
    #dbg_declare(ptr %field_type, !145, !DIExpression(), !182)
  %self166 = load i64, ptr %self, align 8, !dbg !181
  %etag167 = call i64 @TokenKind.Colon(), !dbg !181
  %call168 = call i64 @Parser.check(i64 %self166, i64 %etag167), !dbg !181
  %cond169 = trunc i64 %call168 to i1, !dbg !181
  br i1 %cond169, label %then170, label %else171, !dbg !181

else159:                                          ; preds = %else142
  %self230 = load i64, ptr %self, align 8, !dbg !183
  %self231 = load i64, ptr %self, align 8, !dbg !183
  %call232 = call i64 @Parser.cur_pos(i64 %self231), !dbg !183
  %call233 = call i64 @Parser.error(i64 %self230, i64 %call232, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !183
  br label %while.cond234, !dbg !165

merge160:                                         ; preds = %merge279, %merge209
  %ifval283 = phi i64 [ %call229, %merge209 ], [ %ifval282, %merge279 ], !dbg !165
  br label %merge143, !dbg !165

then170:                                          ; preds = %then158
  %self173 = load i64, ptr %self, align 8, !dbg !181
  %call174 = call i64 @Parser.advance(i64 %self173), !dbg !181
  %self175 = load i64, ptr %self, align 8, !dbg !181
  %call176 = call i64 @Parser.is_type_start_token(i64 %self175), !dbg !181
  %cond177 = trunc i64 %call176 to i1, !dbg !181
  br i1 %cond177, label %then178, label %else179, !dbg !181

else171:                                          ; preds = %then158
  %self188 = load i64, ptr %self, align 8, !dbg !184
  %self189 = load i64, ptr %self, align 8, !dbg !184
  %call190 = call i64 @Parser.cur_pos(i64 %self189), !dbg !184
  %call191 = call i64 @Parser.error(i64 %self188, i64 %call190, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !184
  %self192 = load i64, ptr %self, align 8, !dbg !184
  %call193 = call i64 @Parser.is_type_start_token(i64 %self192), !dbg !184
  %cond194 = trunc i64 %call193 to i1, !dbg !184
  br i1 %cond194, label %then195, label %else196, !dbg !184

merge172:                                         ; preds = %merge197, %merge180
  %ifval201 = phi i64 [ %ifval187, %merge180 ], [ %ifval200, %merge197 ], !dbg !185
  %default_value = alloca i64, align 8, !dbg !186
  %etag202 = call i64 @Option.None(), !dbg !186
  store i64 %etag202, ptr %default_value, align 8, !dbg !186
    #dbg_declare(ptr %default_value, !146, !DIExpression(), !187)
  %self203 = load i64, ptr %self, align 8, !dbg !186
  %etag204 = call i64 @TokenKind.Assign(), !dbg !186
  %call205 = call i64 @Parser.check(i64 %self203, i64 %etag204), !dbg !186
  %cond206 = trunc i64 %call205 to i1, !dbg !186
  br i1 %cond206, label %then207, label %else208, !dbg !186

then178:                                          ; preds = %then170
  %self181 = load i64, ptr %self, align 8, !dbg !184
  %call182 = call i64 @Parser.parse_type(i64 %self181), !dbg !184
  store i64 %call182, ptr %field_type, align 8, !dbg !184
  br label %merge180, !dbg !184

else179:                                          ; preds = %then170
  %self183 = load i64, ptr %self, align 8, !dbg !184
  %self184 = load i64, ptr %self, align 8, !dbg !184
  %call185 = call i64 @Parser.cur_pos(i64 %self184), !dbg !184
  %call186 = call i64 @Parser.error(i64 %self183, i64 %call185, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !184
  br label %merge180, !dbg !184

merge180:                                         ; preds = %else179, %then178
  %ifval187 = phi i64 [ %call182, %then178 ], [ %call186, %else179 ], !dbg !184
  br label %merge172, !dbg !184

then195:                                          ; preds = %else171
  %self198 = load i64, ptr %self, align 8, !dbg !185
  %call199 = call i64 @Parser.parse_type(i64 %self198), !dbg !185
  store i64 %call199, ptr %field_type, align 8, !dbg !185
  br label %merge197, !dbg !185

else196:                                          ; preds = %else171
  br label %merge197, !dbg !185

merge197:                                         ; preds = %else196, %then195
  %ifval200 = phi i64 [ %call199, %then195 ], [ 0, %else196 ], !dbg !185
  br label %merge172, !dbg !185

then207:                                          ; preds = %merge172
  %self210 = load i64, ptr %self, align 8, !dbg !186
  %call211 = call i64 @Parser.advance(i64 %self210), !dbg !186
  %tag212 = call i64 @Option.Some(), !dbg !183
  %self213 = load i64, ptr %self, align 8, !dbg !183
  %call214 = call i64 @Parser.parse_expr(i64 %self213), !dbg !183
  %shl215 = shl i64 %call214, 8, !dbg !183
  %enum216 = or i64 %shl215, %tag212, !dbg !183
  store i64 %enum216, ptr %default_value, align 8, !dbg !183
  br label %merge209, !dbg !183

else208:                                          ; preds = %merge172
  br label %merge209, !dbg !183

merge209:                                         ; preds = %else208, %then207
  %ifval217 = phi i64 [ %enum216, %then207 ], [ 0, %else208 ], !dbg !183
  %fields218 = load i64, ptr %fields, align 8, !dbg !183
  %struct219 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !183
  %field220 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct219, i32 0, i32 0, !dbg !183
  store i64 %call164, ptr %field220, align 8, !dbg !183
  %field221 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct219, i32 0, i32 1, !dbg !183
  store i64 %call162, ptr %field221, align 8, !dbg !183
  %field_type222 = load ptr, ptr %field_type, align 8, !dbg !183
  %v.i64 = ptrtoint ptr %field_type222 to i64, !dbg !183
  %field223 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct219, i32 0, i32 2, !dbg !183
  store i64 %v.i64, ptr %field223, align 8, !dbg !183
  %default_value224 = load i64, ptr %default_value, align 8, !dbg !183
  %field225 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct219, i32 0, i32 3, !dbg !183
  store i64 %default_value224, ptr %field225, align 8, !dbg !183
  %struct.i64226 = ptrtoint ptr %struct219 to i64, !dbg !183
  %call227 = call i64 @List.push(i64 %fields218, i64 %struct.i64226), !dbg !183
  %self228 = load i64, ptr %self, align 8, !dbg !183
  %call229 = call i64 @Parser.expect_newline(i64 %self228), !dbg !183
  br label %merge160, !dbg !183

while.cond234:                                    ; preds = %while.body235, %else159
  %self237 = load i64, ptr %self, align 8, !dbg !165
  %call238 = call i64 @Parser.at_end(i64 %self237), !dbg !165
  %not.cmp239 = icmp eq i64 %call238, 0, !dbg !165
  %not240 = zext i1 %not.cmp239 to i64, !dbg !165
  %and.l241 = trunc i64 %not240 to i1, !dbg !165
  br i1 %and.l241, label %and.rhs242, label %and.merge243, !dbg !165

while.body235:                                    ; preds = %and.merge263
  %self271 = load i64, ptr %self, align 8, !dbg !165
  %call272 = call i64 @Parser.advance(i64 %self271), !dbg !165
  br label %while.cond234, !dbg !165

while.end236:                                     ; preds = %and.merge263
  %self273 = load i64, ptr %self, align 8, !dbg !165
  %etag274 = call i64 @TokenKind.Newline(), !dbg !165
  %call275 = call i64 @Parser.check(i64 %self273, i64 %etag274), !dbg !165
  %cond276 = trunc i64 %call275 to i1, !dbg !165
  br i1 %cond276, label %then277, label %else278, !dbg !165

and.rhs242:                                       ; preds = %while.cond234
  %self244 = load i64, ptr %self, align 8, !dbg !165
  %etag245 = call i64 @TokenKind.Newline(), !dbg !165
  %call246 = call i64 @Parser.check(i64 %self244, i64 %etag245), !dbg !165
  %not.cmp247 = icmp eq i64 %call246, 0, !dbg !165
  %not248 = zext i1 %not.cmp247 to i64, !dbg !165
  %and.r249 = trunc i64 %not248 to i1, !dbg !165
  br label %and.merge243, !dbg !165

and.merge243:                                     ; preds = %and.rhs242, %while.cond234
  %and250 = phi i64 [ 0, %while.cond234 ], [ %not248, %and.rhs242 ], !dbg !165
  %and.l251 = trunc i64 %and250 to i1, !dbg !165
  br i1 %and.l251, label %and.rhs252, label %and.merge253, !dbg !165

and.rhs252:                                       ; preds = %and.merge243
  %self254 = load i64, ptr %self, align 8, !dbg !165
  %etag255 = call i64 @TokenKind.RBrace(), !dbg !165
  %call256 = call i64 @Parser.check(i64 %self254, i64 %etag255), !dbg !165
  %not.cmp257 = icmp eq i64 %call256, 0, !dbg !165
  %not258 = zext i1 %not.cmp257 to i64, !dbg !165
  %and.r259 = trunc i64 %not258 to i1, !dbg !165
  br label %and.merge253, !dbg !165

and.merge253:                                     ; preds = %and.rhs252, %and.merge243
  %and260 = phi i64 [ 0, %and.merge243 ], [ %not258, %and.rhs252 ], !dbg !165
  %and.l261 = trunc i64 %and260 to i1, !dbg !165
  br i1 %and.l261, label %and.rhs262, label %and.merge263, !dbg !165

and.rhs262:                                       ; preds = %and.merge253
  %self264 = load i64, ptr %self, align 8, !dbg !165
  %call265 = call i64 @Parser.is_decl_start(i64 %self264), !dbg !165
  %not.cmp266 = icmp eq i64 %call265, 0, !dbg !165
  %not267 = zext i1 %not.cmp266 to i64, !dbg !165
  %and.r268 = trunc i64 %not267 to i1, !dbg !165
  br label %and.merge263, !dbg !165

and.merge263:                                     ; preds = %and.rhs262, %and.merge253
  %and269 = phi i64 [ 0, %and.merge253 ], [ %not267, %and.rhs262 ], !dbg !165
  %cond270 = trunc i64 %and269 to i1, !dbg !165
  br i1 %cond270, label %while.body235, label %while.end236, !dbg !165

then277:                                          ; preds = %while.end236
  %self280 = load i64, ptr %self, align 8, !dbg !165
  %call281 = call i64 @Parser.advance(i64 %self280), !dbg !165
  br label %merge279, !dbg !165

else278:                                          ; preds = %while.end236
  br label %merge279, !dbg !165

merge279:                                         ; preds = %else278, %then277
  %ifval282 = phi i64 [ %call281, %then277 ], [ 0, %else278 ], !dbg !165
  br label %merge160, !dbg !165

then292:                                          ; preds = %merge120
  %self295 = load i64, ptr %self, align 8, !dbg !165
  %self296 = load i64, ptr %self, align 8, !dbg !165
  %call297 = call i64 @Parser.cur_pos(i64 %self296), !dbg !165
  %call298 = call i64 @Parser.error(i64 %self295, i64 %call297, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !165
  %self299 = load i64, ptr %self, align 8, !dbg !165
  %call300 = call i64 @Parser.at_end(i64 %self299), !dbg !165
  %not.cmp301 = icmp eq i64 %call300, 0, !dbg !165
  %not302 = zext i1 %not.cmp301 to i64, !dbg !165
  %cond303 = trunc i64 %not302 to i1, !dbg !165
  br i1 %cond303, label %then304, label %else305, !dbg !165

else293:                                          ; preds = %merge120
  br label %merge294, !dbg !165

merge294:                                         ; preds = %else293, %merge306
  %ifval310 = phi i64 [ %ifval309, %merge306 ], [ 0, %else293 ], !dbg !165
  br label %while.cond, !dbg !165

then304:                                          ; preds = %then292
  %self307 = load i64, ptr %self, align 8, !dbg !165
  %call308 = call i64 @Parser.advance(i64 %self307), !dbg !165
  br label %merge306, !dbg !165

else305:                                          ; preds = %then292
  br label %merge306, !dbg !165

merge306:                                         ; preds = %else305, %then304
  %ifval309 = phi i64 [ %call308, %then304 ], [ 0, %else305 ], !dbg !165
  br label %merge294, !dbg !165

then315:                                          ; preds = %while.end
  %self318 = load i64, ptr %self, align 8, !dbg !165
  %call319 = call i64 @Parser.advance(i64 %self318), !dbg !165
  br label %merge317, !dbg !165

else316:                                          ; preds = %while.end
  %self320 = load i64, ptr %self, align 8, !dbg !165
  %call321 = call i64 @Parser.at_end(i64 %self320), !dbg !165
  %cond322 = trunc i64 %call321 to i1, !dbg !165
  br i1 %cond322, label %then323, label %else324, !dbg !165

merge317:                                         ; preds = %merge325, %then315
  %ifval333 = phi i64 [ %call319, %then315 ], [ %ifval332, %merge325 ], !dbg !165
  %struct334 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !188
  %is_pub335 = load i64, ptr %is_pub, align 8, !dbg !188
  %field336 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct334, i32 0, i32 0, !dbg !188
  store i64 %is_pub335, ptr %field336, align 8, !dbg !188
  %field337 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct334, i32 0, i32 1, !dbg !188
  store i64 %call, ptr %field337, align 8, !dbg !188
  %name338 = load ptr, ptr %name, align 8, !dbg !188
  %v.i64339 = ptrtoint ptr %name338 to i64, !dbg !188
  %field340 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct334, i32 0, i32 2, !dbg !188
  store i64 %v.i64339, ptr %field340, align 8, !dbg !188
  %field341 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct334, i32 0, i32 3, !dbg !188
  store i64 %call12, ptr %field341, align 8, !dbg !188
  %fields342 = load i64, ptr %fields, align 8, !dbg !188
  %field343 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct334, i32 0, i32 4, !dbg !188
  store i64 %fields342, ptr %field343, align 8, !dbg !188
  %methods344 = load i64, ptr %methods, align 8, !dbg !188
  %field345 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct334, i32 0, i32 5, !dbg !188
  store i64 %methods344, ptr %field345, align 8, !dbg !188
  %embeds346 = load i64, ptr %embeds, align 8, !dbg !188
  %field347 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct334, i32 0, i32 6, !dbg !188
  store i64 %embeds346, ptr %field347, align 8, !dbg !188
  %struct.i64348 = ptrtoint ptr %struct334 to i64, !dbg !188
  ret i64 %struct.i64348, !dbg !188

then323:                                          ; preds = %else316
  %self326 = load i64, ptr %self, align 8, !dbg !165
  %concat327 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !165
  %concat.i64328 = ptrtoint ptr %concat327 to i64, !dbg !165
  %concat329 = call ptr @__vela_string_concat(i64 %concat.i64328, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !165
  %concat.i64330 = ptrtoint ptr %concat329 to i64, !dbg !165
  %call331 = call i64 @Parser.error(i64 %self326, i64 %call, i64 %concat.i64330), !dbg !165
  br label %merge325, !dbg !165

else324:                                          ; preds = %else316
  br label %merge325, !dbg !165

merge325:                                         ; preds = %else324, %then323
  %ifval332 = phi i64 [ %call331, %then323 ], [ 0, %else324 ], !dbg !165
  br label %merge317, !dbg !165
}

declare i64 @TokenKind.KwEnum()

declare ptr @Decl.Enum(i64)

define i64 @Parser.parse_enum_decl(ptr %0, i1 %1) !dbg !189 {
entry:
  %self = alloca ptr, align 8, !dbg !188
  store ptr %0, ptr %self, align 8, !dbg !188
  %is_pub = alloca i64, align 8, !dbg !188
  %p.nat = zext i1 %1 to i64, !dbg !188
  store i64 %p.nat, ptr %is_pub, align 8, !dbg !188
  %self1 = load i64, ptr %self, align 8, !dbg !202
  %etag = call i64 @TokenKind.KwEnum(), !dbg !202
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !202
  %enum_pos = alloca i64, align 8, !dbg !202
  store i64 %call, ptr %enum_pos, align 8, !dbg !202
    #dbg_declare(ptr %enum_pos, !191, !DIExpression(), !203)
  %name = alloca ptr, align 8, !dbg !204
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !204
    #dbg_declare(ptr %name, !192, !DIExpression(), !205)
  %self2 = load i64, ptr %self, align 8, !dbg !204
  %etag3 = call i64 @TokenKind.Ident(), !dbg !204
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !204
  %cond = trunc i64 %call4 to i1, !dbg !204
  br i1 %cond, label %then, label %else, !dbg !204

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !206
  %call6 = call i64 @Parser.advance_lexeme(i64 %self5), !dbg !206
  store i64 %call6, ptr %name, align 8, !dbg !206
  br label %merge, !dbg !206

else:                                             ; preds = %entry
  %self7 = load i64, ptr %self, align 8, !dbg !206
  %self8 = load i64, ptr %self, align 8, !dbg !206
  %call9 = call i64 @Parser.cur_pos(i64 %self8), !dbg !206
  %call10 = call i64 @Parser.error(i64 %self7, i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !206
  br label %merge, !dbg !206

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ %call10, %else ], !dbg !206
  %self11 = load i64, ptr %self, align 8, !dbg !207
  %call12 = call i64 @Parser.parse_type_params(i64 %self11), !dbg !207
  %type_params = alloca i64, align 8, !dbg !207
  store i64 %call12, ptr %type_params, align 8, !dbg !207
    #dbg_declare(ptr %type_params, !193, !DIExpression(), !208)
  %self13 = load i64, ptr %self, align 8, !dbg !207
  %call14 = call i64 @Parser.skip_newlines(i64 %self13), !dbg !207
  %self15 = load i64, ptr %self, align 8, !dbg !207
  %etag16 = call i64 @TokenKind.LBrace(), !dbg !207
  %call17 = call i64 @Parser.expect(i64 %self15, i64 %etag16), !dbg !207
  %self18 = load i64, ptr %self, align 8, !dbg !207
  %call19 = call i64 @Parser.skip_newlines(i64 %self18), !dbg !207
  %variants = alloca i64, align 8, !dbg !209
  %call20 = call i64 @List.new(), !dbg !209
  store i64 %call20, ptr %variants, align 8, !dbg !209
    #dbg_declare(ptr %variants, !194, !DIExpression(), !210)
  %rb = alloca i64, align 8, !dbg !211
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !211
    #dbg_declare(ptr %rb, !195, !DIExpression(), !212)
  %steps = alloca i64, align 8, !dbg !213
  store i64 0, ptr %steps, align 8, !dbg !213
    #dbg_declare(ptr %steps, !196, !DIExpression(), !214)
  br label %while.cond, !dbg !215

while.cond:                                       ; preds = %merge248, %merge132, %merge
  %self21 = load i64, ptr %self, align 8, !dbg !215
  %call22 = call i64 @Parser.at_end(i64 %self21), !dbg !215
  %not.cmp = icmp eq i64 %call22, 0, !dbg !215
  %not = zext i1 %not.cmp to i64, !dbg !215
  %cond23 = trunc i64 %not to i1, !dbg !215
  br i1 %cond23, label %while.body, label %while.end, !dbg !215

while.body:                                       ; preds = %while.cond
  %steps24 = load i64, ptr %steps, align 8, !dbg !215
  %ge = icmp sge i64 %steps24, 20000, !dbg !215
  %ge.i64 = zext i1 %ge to i64, !dbg !215
  %cond25 = trunc i64 %ge.i64 to i1, !dbg !215
  br i1 %cond25, label %then26, label %else27, !dbg !215

while.end:                                        ; preds = %then48, %then40, %then26, %while.cond
  %self265 = load i64, ptr %self, align 8, !dbg !216
  %etag266 = call i64 @TokenKind.RBrace(), !dbg !216
  %call267 = call i64 @Parser.check(i64 %self265, i64 %etag266), !dbg !216
  %cond268 = trunc i64 %call267 to i1, !dbg !216
  br i1 %cond268, label %then269, label %else270, !dbg !216

then26:                                           ; preds = %while.body
  %self29 = load i64, ptr %self, align 8, !dbg !215
  %self30 = load i64, ptr %self, align 8, !dbg !215
  %call31 = call i64 @Parser.cur_pos(i64 %self30), !dbg !215
  %call32 = call i64 @Parser.error(i64 %self29, i64 %call31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !215
  br label %while.end, !dbg !217

else27:                                           ; preds = %while.body
  br label %merge28, !dbg !217

merge28:                                          ; preds = %else27, %post.break
  %ifval33 = phi i64 [ 0, %post.break ], [ 0, %else27 ], !dbg !217
  %cur = load i64, ptr %steps, align 8, !dbg !218
  %addaug = add i64 %cur, 1, !dbg !218
  store i64 %addaug, ptr %steps, align 8, !dbg !218
  %self34 = load i64, ptr %self, align 8, !dbg !218
  %call35 = call i64 @Parser.skip_newlines(i64 %self34), !dbg !218
  %self36 = load i64, ptr %self, align 8, !dbg !218
  %etag37 = call i64 @TokenKind.RBrace(), !dbg !218
  %call38 = call i64 @Parser.check(i64 %self36, i64 %etag37), !dbg !218
  %cond39 = trunc i64 %call38 to i1, !dbg !218
  br i1 %cond39, label %then40, label %else41, !dbg !218

post.break:                                       ; No predecessors!
  br label %merge28, !dbg !217

then40:                                           ; preds = %merge28
  br label %while.end, !dbg !219

else41:                                           ; preds = %merge28
  br label %merge42, !dbg !219

merge42:                                          ; preds = %else41, %post.break43
  %ifval44 = phi i64 [ 0, %post.break43 ], [ 0, %else41 ], !dbg !219
  %self45 = load i64, ptr %self, align 8, !dbg !219
  %call46 = call i64 @Parser.is_decl_start(i64 %self45), !dbg !219
  %cond47 = trunc i64 %call46 to i1, !dbg !219
  br i1 %cond47, label %then48, label %else49, !dbg !219

post.break43:                                     ; No predecessors!
  br label %merge42, !dbg !219

then48:                                           ; preds = %merge42
  %self51 = load i64, ptr %self, align 8, !dbg !219
  %self52 = load i64, ptr %self, align 8, !dbg !219
  %call53 = call i64 @Parser.cur_pos(i64 %self52), !dbg !219
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !219
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !219
  %concat54 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !219
  %concat.i6455 = ptrtoint ptr %concat54 to i64, !dbg !219
  %call56 = call i64 @Parser.error(i64 %self51, i64 %call53, i64 %concat.i6455), !dbg !219
  br label %while.end, !dbg !220

else49:                                           ; preds = %merge42
  br label %merge50, !dbg !220

merge50:                                          ; preds = %else49, %post.break57
  %ifval58 = phi i64 [ 0, %post.break57 ], [ 0, %else49 ], !dbg !220
  %self59 = load i64, ptr %self, align 8, !dbg !221
  %xm.ptr = inttoptr i64 %self59 to ptr, !dbg !221
  %fget = call i64 @Parser.__field_get_pos(ptr %xm.ptr), !dbg !221
  %before = alloca i64, align 8, !dbg !221
  store i64 %fget, ptr %before, align 8, !dbg !221
    #dbg_declare(ptr %before, !197, !DIExpression(), !222)
  %self60 = load i64, ptr %self, align 8, !dbg !221
  %etag61 = call i64 @TokenKind.Ident(), !dbg !221
  %call62 = call i64 @Parser.check(i64 %self60, i64 %etag61), !dbg !221
  %not.cmp63 = icmp eq i64 %call62, 0, !dbg !221
  %not64 = zext i1 %not.cmp63 to i64, !dbg !221
  %cond65 = trunc i64 %not64 to i1, !dbg !221
  br i1 %cond65, label %then66, label %else67, !dbg !221

post.break57:                                     ; No predecessors!
  br label %merge50, !dbg !220

then66:                                           ; preds = %merge50
  %self69 = load i64, ptr %self, align 8, !dbg !221
  %self70 = load i64, ptr %self, align 8, !dbg !221
  %call71 = call i64 @Parser.cur_pos(i64 %self70), !dbg !221
  %call72 = call i64 @Parser.error(i64 %self69, i64 %call71, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !221
  br label %while.cond73, !dbg !223

else67:                                           ; preds = %merge50
  br label %merge68, !dbg !224

merge68:                                          ; preds = %else67, %post.cont
  %ifval136 = phi i64 [ 0, %post.cont ], [ 0, %else67 ], !dbg !224
  %self137 = load i64, ptr %self, align 8, !dbg !225
  %call138 = call i64 @Parser.cur_pos(i64 %self137), !dbg !225
  %variant_pos = alloca i64, align 8, !dbg !225
  store i64 %call138, ptr %variant_pos, align 8, !dbg !225
    #dbg_declare(ptr %variant_pos, !198, !DIExpression(), !226)
  %self139 = load i64, ptr %self, align 8, !dbg !227
  %call140 = call i64 @Parser.advance_lexeme(i64 %self139), !dbg !227
  %variant_name = alloca i64, align 8, !dbg !227
  store i64 %call140, ptr %variant_name, align 8, !dbg !227
    #dbg_declare(ptr %variant_name, !199, !DIExpression(), !228)
  %types = alloca i64, align 8, !dbg !229
  %call141 = call i64 @List.new(), !dbg !229
  store i64 %call141, ptr %types, align 8, !dbg !229
    #dbg_declare(ptr %types, !200, !DIExpression(), !230)
  %self142 = load i64, ptr %self, align 8, !dbg !229
  %etag143 = call i64 @TokenKind.LParen(), !dbg !229
  %call144 = call i64 @Parser.check(i64 %self142, i64 %etag143), !dbg !229
  %cond145 = trunc i64 %call144 to i1, !dbg !229
  br i1 %cond145, label %then146, label %else147, !dbg !229

while.cond73:                                     ; preds = %while.body74, %then66
  %self76 = load i64, ptr %self, align 8, !dbg !223
  %call77 = call i64 @Parser.at_end(i64 %self76), !dbg !223
  %not.cmp78 = icmp eq i64 %call77, 0, !dbg !223
  %not79 = zext i1 %not.cmp78 to i64, !dbg !223
  %and.l = trunc i64 %not79 to i1, !dbg !223
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !223

while.body74:                                     ; preds = %and.merge97
  %self105 = load i64, ptr %self, align 8, !dbg !223
  %call106 = call i64 @Parser.advance(i64 %self105), !dbg !223
  br label %while.cond73, !dbg !223

while.end75:                                      ; preds = %and.merge97
  %self107 = load i64, ptr %self, align 8, !dbg !223
  %etag108 = call i64 @TokenKind.Newline(), !dbg !223
  %call109 = call i64 @Parser.check(i64 %self107, i64 %etag108), !dbg !223
  %cond110 = trunc i64 %call109 to i1, !dbg !223
  br i1 %cond110, label %then111, label %else112, !dbg !223

and.rhs:                                          ; preds = %while.cond73
  %self80 = load i64, ptr %self, align 8, !dbg !223
  %etag81 = call i64 @TokenKind.Newline(), !dbg !223
  %call82 = call i64 @Parser.check(i64 %self80, i64 %etag81), !dbg !223
  %not.cmp83 = icmp eq i64 %call82, 0, !dbg !223
  %not84 = zext i1 %not.cmp83 to i64, !dbg !223
  %and.r = trunc i64 %not84 to i1, !dbg !223
  br label %and.merge, !dbg !223

and.merge:                                        ; preds = %and.rhs, %while.cond73
  %and = phi i64 [ 0, %while.cond73 ], [ %not84, %and.rhs ], !dbg !223
  %and.l85 = trunc i64 %and to i1, !dbg !223
  br i1 %and.l85, label %and.rhs86, label %and.merge87, !dbg !223

and.rhs86:                                        ; preds = %and.merge
  %self88 = load i64, ptr %self, align 8, !dbg !223
  %etag89 = call i64 @TokenKind.RBrace(), !dbg !223
  %call90 = call i64 @Parser.check(i64 %self88, i64 %etag89), !dbg !223
  %not.cmp91 = icmp eq i64 %call90, 0, !dbg !223
  %not92 = zext i1 %not.cmp91 to i64, !dbg !223
  %and.r93 = trunc i64 %not92 to i1, !dbg !223
  br label %and.merge87, !dbg !223

and.merge87:                                      ; preds = %and.rhs86, %and.merge
  %and94 = phi i64 [ 0, %and.merge ], [ %not92, %and.rhs86 ], !dbg !223
  %and.l95 = trunc i64 %and94 to i1, !dbg !223
  br i1 %and.l95, label %and.rhs96, label %and.merge97, !dbg !223

and.rhs96:                                        ; preds = %and.merge87
  %self98 = load i64, ptr %self, align 8, !dbg !223
  %call99 = call i64 @Parser.is_decl_start(i64 %self98), !dbg !223
  %not.cmp100 = icmp eq i64 %call99, 0, !dbg !223
  %not101 = zext i1 %not.cmp100 to i64, !dbg !223
  %and.r102 = trunc i64 %not101 to i1, !dbg !223
  br label %and.merge97, !dbg !223

and.merge97:                                      ; preds = %and.rhs96, %and.merge87
  %and103 = phi i64 [ 0, %and.merge87 ], [ %not101, %and.rhs96 ], !dbg !223
  %cond104 = trunc i64 %and103 to i1, !dbg !223
  br i1 %cond104, label %while.body74, label %while.end75, !dbg !223

then111:                                          ; preds = %while.end75
  %self114 = load i64, ptr %self, align 8, !dbg !223
  %call115 = call i64 @Parser.advance(i64 %self114), !dbg !223
  br label %merge113, !dbg !223

else112:                                          ; preds = %while.end75
  br label %merge113, !dbg !223

merge113:                                         ; preds = %else112, %then111
  %ifval116 = phi i64 [ %call115, %then111 ], [ 0, %else112 ], !dbg !223
  %self117 = load i64, ptr %self, align 8, !dbg !223
  %xm.ptr118 = inttoptr i64 %self117 to ptr, !dbg !223
  %fget119 = call i64 @Parser.__field_get_pos(ptr %xm.ptr118), !dbg !223
  %eq = icmp eq i64 %fget119, %fget, !dbg !223
  %eq.i64 = zext i1 %eq to i64, !dbg !223
  %and.l120 = trunc i64 %eq.i64 to i1, !dbg !223
  br i1 %and.l120, label %and.rhs121, label %and.merge122, !dbg !223

and.rhs121:                                       ; preds = %merge113
  %self123 = load i64, ptr %self, align 8, !dbg !223
  %call124 = call i64 @Parser.at_end(i64 %self123), !dbg !223
  %not.cmp125 = icmp eq i64 %call124, 0, !dbg !223
  %not126 = zext i1 %not.cmp125 to i64, !dbg !223
  %and.r127 = trunc i64 %not126 to i1, !dbg !223
  br label %and.merge122, !dbg !223

and.merge122:                                     ; preds = %and.rhs121, %merge113
  %and128 = phi i64 [ 0, %merge113 ], [ %not126, %and.rhs121 ], !dbg !223
  %cond129 = trunc i64 %and128 to i1, !dbg !223
  br i1 %cond129, label %then130, label %else131, !dbg !223

then130:                                          ; preds = %and.merge122
  %self133 = load i64, ptr %self, align 8, !dbg !223
  %call134 = call i64 @Parser.advance(i64 %self133), !dbg !223
  br label %merge132, !dbg !223

else131:                                          ; preds = %and.merge122
  br label %merge132, !dbg !223

merge132:                                         ; preds = %else131, %then130
  %ifval135 = phi i64 [ %call134, %then130 ], [ 0, %else131 ], !dbg !223
  br label %while.cond, !dbg !224

post.cont:                                        ; No predecessors!
  br label %merge68, !dbg !224

then146:                                          ; preds = %merge68
  %self149 = load i64, ptr %self, align 8, !dbg !229
  %call150 = call i64 @Parser.advance(i64 %self149), !dbg !229
  %tuple_steps = alloca i64, align 8, !dbg !231
  store i64 0, ptr %tuple_steps, align 8, !dbg !231
    #dbg_declare(ptr %tuple_steps, !201, !DIExpression(), !232)
  br label %while.cond151, !dbg !233

else147:                                          ; preds = %merge68
  br label %merge148, !dbg !216

merge148:                                         ; preds = %else147, %while.end153
  %ifval232 = phi i64 [ %call231, %while.end153 ], [ 0, %else147 ], !dbg !216
  %variants233 = load i64, ptr %variants, align 8, !dbg !216
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !216
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !216
  store i64 %call140, ptr %field, align 8, !dbg !216
  %field234 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !216
  store i64 %call138, ptr %field234, align 8, !dbg !216
  %types235 = load i64, ptr %types, align 8, !dbg !216
  %field236 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !216
  store i64 %types235, ptr %field236, align 8, !dbg !216
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !216
  %call237 = call i64 @List.push(i64 %variants233, i64 %struct.i64), !dbg !216
  %self238 = load i64, ptr %self, align 8, !dbg !216
  %call239 = call i64 @Parser.expect_newline(i64 %self238), !dbg !216
  %self240 = load i64, ptr %self, align 8, !dbg !216
  %xm.ptr241 = inttoptr i64 %self240 to ptr, !dbg !216
  %fget242 = call i64 @Parser.__field_get_pos(ptr %xm.ptr241), !dbg !216
  %eq243 = icmp eq i64 %fget242, %fget, !dbg !216
  %eq.i64244 = zext i1 %eq243 to i64, !dbg !216
  %cond245 = trunc i64 %eq.i64244 to i1, !dbg !216
  br i1 %cond245, label %then246, label %else247, !dbg !216

while.cond151:                                    ; preds = %merge208, %then146
  %self154 = load i64, ptr %self, align 8, !dbg !233
  %etag155 = call i64 @TokenKind.RParen(), !dbg !233
  %call156 = call i64 @Parser.check(i64 %self154, i64 %etag155), !dbg !233
  %not.cmp157 = icmp eq i64 %call156, 0, !dbg !233
  %not158 = zext i1 %not.cmp157 to i64, !dbg !233
  %and.l159 = trunc i64 %not158 to i1, !dbg !233
  br i1 %and.l159, label %and.rhs160, label %and.merge161, !dbg !233

while.body152:                                    ; preds = %and.merge161
  %tuple_steps169 = load i64, ptr %tuple_steps, align 8, !dbg !233
  %ge170 = icmp sge i64 %tuple_steps169, 512, !dbg !233
  %ge.i64171 = zext i1 %ge170 to i64, !dbg !233
  %cond172 = trunc i64 %ge.i64171 to i1, !dbg !233
  br i1 %cond172, label %then173, label %else174, !dbg !233

while.end153:                                     ; preds = %then197, %then173, %and.merge161
  %self229 = load i64, ptr %self, align 8, !dbg !216
  %etag230 = call i64 @TokenKind.RParen(), !dbg !216
  %call231 = call i64 @Parser.expect(i64 %self229, i64 %etag230), !dbg !216
  br label %merge148, !dbg !216

and.rhs160:                                       ; preds = %while.cond151
  %self162 = load i64, ptr %self, align 8, !dbg !233
  %call163 = call i64 @Parser.at_end(i64 %self162), !dbg !233
  %not.cmp164 = icmp eq i64 %call163, 0, !dbg !233
  %not165 = zext i1 %not.cmp164 to i64, !dbg !233
  %and.r166 = trunc i64 %not165 to i1, !dbg !233
  br label %and.merge161, !dbg !233

and.merge161:                                     ; preds = %and.rhs160, %while.cond151
  %and167 = phi i64 [ 0, %while.cond151 ], [ %not165, %and.rhs160 ], !dbg !233
  %cond168 = trunc i64 %and167 to i1, !dbg !233
  br i1 %cond168, label %while.body152, label %while.end153, !dbg !233

then173:                                          ; preds = %while.body152
  %self176 = load i64, ptr %self, align 8, !dbg !233
  %self177 = load i64, ptr %self, align 8, !dbg !233
  %call178 = call i64 @Parser.cur_pos(i64 %self177), !dbg !233
  %call179 = call i64 @Parser.error(i64 %self176, i64 %call178, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !233
  br label %while.end153, !dbg !234

else174:                                          ; preds = %while.body152
  br label %merge175, !dbg !234

merge175:                                         ; preds = %else174, %post.break180
  %ifval181 = phi i64 [ 0, %post.break180 ], [ 0, %else174 ], !dbg !234
  %cur182 = load i64, ptr %tuple_steps, align 8, !dbg !235
  %addaug183 = add i64 %cur182, 1, !dbg !235
  store i64 %addaug183, ptr %tuple_steps, align 8, !dbg !235
  %types184 = load i64, ptr %types, align 8, !dbg !235
  %call185 = call i64 @List.len(i64 %types184), !dbg !235
  %gt = icmp sgt i64 %call185, 0, !dbg !235
  %gt.i64 = zext i1 %gt to i64, !dbg !235
  %cond186 = trunc i64 %gt.i64 to i1, !dbg !235
  br i1 %cond186, label %then187, label %else188, !dbg !235

post.break180:                                    ; No predecessors!
  br label %merge175, !dbg !234

then187:                                          ; preds = %merge175
  %self190 = load i64, ptr %self, align 8, !dbg !235
  %etag191 = call i64 @TokenKind.Comma(), !dbg !235
  %call192 = call i64 @Parser.expect(i64 %self190, i64 %etag191), !dbg !235
  %self193 = load i64, ptr %self, align 8, !dbg !235
  %etag194 = call i64 @TokenKind.RParen(), !dbg !235
  %call195 = call i64 @Parser.check(i64 %self193, i64 %etag194), !dbg !235
  %cond196 = trunc i64 %call195 to i1, !dbg !235
  br i1 %cond196, label %then197, label %else198, !dbg !235

else188:                                          ; preds = %merge175
  br label %merge189, !dbg !216

merge189:                                         ; preds = %else188, %merge199
  %ifval202 = phi i64 [ %ifval201, %merge199 ], [ 0, %else188 ], !dbg !216
  %self203 = load i64, ptr %self, align 8, !dbg !216
  %call204 = call i64 @Parser.is_type_start_token(i64 %self203), !dbg !216
  %cond205 = trunc i64 %call204 to i1, !dbg !216
  br i1 %cond205, label %then206, label %else207, !dbg !216

then197:                                          ; preds = %then187
  br label %while.end153, !dbg !216

else198:                                          ; preds = %then187
  br label %merge199, !dbg !216

merge199:                                         ; preds = %else198, %post.break200
  %ifval201 = phi i64 [ 0, %post.break200 ], [ 0, %else198 ], !dbg !216
  br label %merge189, !dbg !216

post.break200:                                    ; No predecessors!
  br label %merge199, !dbg !216

then206:                                          ; preds = %merge189
  %types209 = load i64, ptr %types, align 8, !dbg !216
  %self210 = load i64, ptr %self, align 8, !dbg !216
  %call211 = call i64 @Parser.parse_type(i64 %self210), !dbg !216
  %call212 = call i64 @List.push(i64 %types209, i64 %call211), !dbg !216
  br label %merge208, !dbg !216

else207:                                          ; preds = %merge189
  %self213 = load i64, ptr %self, align 8, !dbg !216
  %self214 = load i64, ptr %self, align 8, !dbg !216
  %call215 = call i64 @Parser.cur_pos(i64 %self214), !dbg !216
  %call216 = call i64 @Parser.error(i64 %self213, i64 %call215, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !216
  %self217 = load i64, ptr %self, align 8, !dbg !216
  %call218 = call i64 @Parser.at_end(i64 %self217), !dbg !216
  %not.cmp219 = icmp eq i64 %call218, 0, !dbg !216
  %not220 = zext i1 %not.cmp219 to i64, !dbg !216
  %cond221 = trunc i64 %not220 to i1, !dbg !216
  br i1 %cond221, label %then222, label %else223, !dbg !216

merge208:                                         ; preds = %merge224, %then206
  %ifval228 = phi i64 [ %call212, %then206 ], [ %ifval227, %merge224 ], !dbg !216
  br label %while.cond151, !dbg !216

then222:                                          ; preds = %else207
  %self225 = load i64, ptr %self, align 8, !dbg !216
  %call226 = call i64 @Parser.advance(i64 %self225), !dbg !216
  br label %merge224, !dbg !216

else223:                                          ; preds = %else207
  br label %merge224, !dbg !216

merge224:                                         ; preds = %else223, %then222
  %ifval227 = phi i64 [ %call226, %then222 ], [ 0, %else223 ], !dbg !216
  br label %merge208, !dbg !216

then246:                                          ; preds = %merge148
  %self249 = load i64, ptr %self, align 8, !dbg !216
  %self250 = load i64, ptr %self, align 8, !dbg !216
  %call251 = call i64 @Parser.cur_pos(i64 %self250), !dbg !216
  %call252 = call i64 @Parser.error(i64 %self249, i64 %call251, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !216
  %self253 = load i64, ptr %self, align 8, !dbg !216
  %call254 = call i64 @Parser.at_end(i64 %self253), !dbg !216
  %not.cmp255 = icmp eq i64 %call254, 0, !dbg !216
  %not256 = zext i1 %not.cmp255 to i64, !dbg !216
  %cond257 = trunc i64 %not256 to i1, !dbg !216
  br i1 %cond257, label %then258, label %else259, !dbg !216

else247:                                          ; preds = %merge148
  br label %merge248, !dbg !216

merge248:                                         ; preds = %else247, %merge260
  %ifval264 = phi i64 [ %ifval263, %merge260 ], [ 0, %else247 ], !dbg !216
  br label %while.cond, !dbg !216

then258:                                          ; preds = %then246
  %self261 = load i64, ptr %self, align 8, !dbg !216
  %call262 = call i64 @Parser.advance(i64 %self261), !dbg !216
  br label %merge260, !dbg !216

else259:                                          ; preds = %then246
  br label %merge260, !dbg !216

merge260:                                         ; preds = %else259, %then258
  %ifval263 = phi i64 [ %call262, %then258 ], [ 0, %else259 ], !dbg !216
  br label %merge248, !dbg !216

then269:                                          ; preds = %while.end
  %self272 = load i64, ptr %self, align 8, !dbg !216
  %call273 = call i64 @Parser.advance(i64 %self272), !dbg !216
  br label %merge271, !dbg !216

else270:                                          ; preds = %while.end
  %self274 = load i64, ptr %self, align 8, !dbg !216
  %call275 = call i64 @Parser.at_end(i64 %self274), !dbg !216
  %cond276 = trunc i64 %call275 to i1, !dbg !216
  br i1 %cond276, label %then277, label %else278, !dbg !216

merge271:                                         ; preds = %merge279, %then269
  %ifval287 = phi i64 [ %call273, %then269 ], [ %ifval286, %merge279 ], !dbg !216
  %struct288 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !236
  %is_pub289 = load i64, ptr %is_pub, align 8, !dbg !236
  %field290 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct288, i32 0, i32 0, !dbg !236
  store i64 %is_pub289, ptr %field290, align 8, !dbg !236
  %field291 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct288, i32 0, i32 1, !dbg !236
  store i64 %call, ptr %field291, align 8, !dbg !236
  %name292 = load ptr, ptr %name, align 8, !dbg !236
  %v.i64 = ptrtoint ptr %name292 to i64, !dbg !236
  %field293 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct288, i32 0, i32 2, !dbg !236
  store i64 %v.i64, ptr %field293, align 8, !dbg !236
  %field294 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct288, i32 0, i32 3, !dbg !236
  store i64 %call12, ptr %field294, align 8, !dbg !236
  %variants295 = load i64, ptr %variants, align 8, !dbg !236
  %field296 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct288, i32 0, i32 4, !dbg !236
  store i64 %variants295, ptr %field296, align 8, !dbg !236
  %struct.i64297 = ptrtoint ptr %struct288 to i64, !dbg !236
  ret i64 %struct.i64297, !dbg !236

then277:                                          ; preds = %else270
  %self280 = load i64, ptr %self, align 8, !dbg !216
  %concat281 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !216
  %concat.i64282 = ptrtoint ptr %concat281 to i64, !dbg !216
  %concat283 = call ptr @__vela_string_concat(i64 %concat.i64282, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !216
  %concat.i64284 = ptrtoint ptr %concat283 to i64, !dbg !216
  %call285 = call i64 @Parser.error(i64 %self280, i64 %call, i64 %concat.i64284), !dbg !216
  br label %merge279, !dbg !216

else278:                                          ; preds = %else270
  br label %merge279, !dbg !216

merge279:                                         ; preds = %else278, %then277
  %ifval286 = phi i64 [ %call285, %then277 ], [ 0, %else278 ], !dbg !216
  br label %merge271, !dbg !216
}

declare i64 @TokenKind.KwBitfield()

declare i64 @Decl.Bitfield(i64)

define i64 @Parser.parse_bitfield_decl(ptr %0, i1 %1) !dbg !237 {
entry:
  %self = alloca ptr, align 8, !dbg !236
  store ptr %0, ptr %self, align 8, !dbg !236
  %is_pub = alloca i64, align 8, !dbg !236
  %p.nat = zext i1 %1 to i64, !dbg !236
  store i64 %p.nat, ptr %is_pub, align 8, !dbg !236
  %self1 = load i64, ptr %self, align 8, !dbg !251
  %etag = call i64 @TokenKind.KwBitfield(), !dbg !251
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !251
  %bf_pos = alloca i64, align 8, !dbg !251
  store i64 %call, ptr %bf_pos, align 8, !dbg !251
    #dbg_declare(ptr %bf_pos, !239, !DIExpression(), !252)
  %name = alloca ptr, align 8, !dbg !253
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !253
    #dbg_declare(ptr %name, !240, !DIExpression(), !254)
  %self2 = load i64, ptr %self, align 8, !dbg !253
  %etag3 = call i64 @TokenKind.Ident(), !dbg !253
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !253
  %cond = trunc i64 %call4 to i1, !dbg !253
  br i1 %cond, label %then, label %else, !dbg !253

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !255
  %call6 = call i64 @Parser.advance_lexeme(i64 %self5), !dbg !255
  store i64 %call6, ptr %name, align 8, !dbg !255
  br label %merge, !dbg !255

else:                                             ; preds = %entry
  %self7 = load i64, ptr %self, align 8, !dbg !255
  %self8 = load i64, ptr %self, align 8, !dbg !255
  %call9 = call i64 @Parser.cur_pos(i64 %self8), !dbg !255
  %call10 = call i64 @Parser.error(i64 %self7, i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !255
  br label %merge, !dbg !255

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ %call10, %else ], !dbg !255
  %backing = alloca ptr, align 8, !dbg !256
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), ptr %backing, align 8, !dbg !256
    #dbg_declare(ptr %backing, !241, !DIExpression(), !257)
  %self11 = load i64, ptr %self, align 8, !dbg !256
  %etag12 = call i64 @TokenKind.Colon(), !dbg !256
  %call13 = call i64 @Parser.check(i64 %self11, i64 %etag12), !dbg !256
  %cond14 = trunc i64 %call13 to i1, !dbg !256
  br i1 %cond14, label %then15, label %else16, !dbg !256

then15:                                           ; preds = %merge
  %self18 = load i64, ptr %self, align 8, !dbg !256
  %call19 = call i64 @Parser.advance(i64 %self18), !dbg !256
  %self20 = load i64, ptr %self, align 8, !dbg !256
  %etag21 = call i64 @TokenKind.Ident(), !dbg !256
  %call22 = call i64 @Parser.check(i64 %self20, i64 %etag21), !dbg !256
  %cond23 = trunc i64 %call22 to i1, !dbg !256
  br i1 %cond23, label %then24, label %else25, !dbg !256

else16:                                           ; preds = %merge
  %self34 = load i64, ptr %self, align 8, !dbg !258
  %self35 = load i64, ptr %self, align 8, !dbg !258
  %call36 = call i64 @Parser.cur_pos(i64 %self35), !dbg !258
  %call37 = call i64 @Parser.error(i64 %self34, i64 %call36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !258
  br label %merge17, !dbg !258

merge17:                                          ; preds = %else16, %merge26
  %ifval38 = phi i64 [ %ifval33, %merge26 ], [ %call37, %else16 ], !dbg !258
  %self39 = load i64, ptr %self, align 8, !dbg !258
  %call40 = call i64 @Parser.skip_newlines(i64 %self39), !dbg !258
  %self41 = load i64, ptr %self, align 8, !dbg !258
  %etag42 = call i64 @TokenKind.LBrace(), !dbg !258
  %call43 = call i64 @Parser.expect(i64 %self41, i64 %etag42), !dbg !258
  %self44 = load i64, ptr %self, align 8, !dbg !258
  %call45 = call i64 @Parser.skip_newlines(i64 %self44), !dbg !258
  %fields = alloca i64, align 8, !dbg !259
  %call46 = call i64 @List.new(), !dbg !259
  store i64 %call46, ptr %fields, align 8, !dbg !259
    #dbg_declare(ptr %fields, !242, !DIExpression(), !260)
  %rb = alloca i64, align 8, !dbg !261
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !261
    #dbg_declare(ptr %rb, !243, !DIExpression(), !262)
  %steps = alloca i64, align 8, !dbg !263
  store i64 0, ptr %steps, align 8, !dbg !263
    #dbg_declare(ptr %steps, !244, !DIExpression(), !264)
  br label %while.cond, !dbg !265

then24:                                           ; preds = %then15
  %self27 = load i64, ptr %self, align 8, !dbg !258
  %call28 = call i64 @Parser.advance_lexeme(i64 %self27), !dbg !258
  store i64 %call28, ptr %backing, align 8, !dbg !258
  br label %merge26, !dbg !258

else25:                                           ; preds = %then15
  %self29 = load i64, ptr %self, align 8, !dbg !258
  %self30 = load i64, ptr %self, align 8, !dbg !258
  %call31 = call i64 @Parser.cur_pos(i64 %self30), !dbg !258
  %call32 = call i64 @Parser.error(i64 %self29, i64 %call31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !258
  br label %merge26, !dbg !258

merge26:                                          ; preds = %else25, %then24
  %ifval33 = phi i64 [ %call28, %then24 ], [ %call32, %else25 ], !dbg !258
  br label %merge17, !dbg !258

while.cond:                                       ; preds = %merge148, %merge131, %merge17
  %self47 = load i64, ptr %self, align 8, !dbg !265
  %call48 = call i64 @Parser.at_end(i64 %self47), !dbg !265
  %not.cmp = icmp eq i64 %call48, 0, !dbg !265
  %not = zext i1 %not.cmp to i64, !dbg !265
  %cond49 = trunc i64 %not to i1, !dbg !265
  br i1 %cond49, label %while.body, label %while.end, !dbg !265

while.body:                                       ; preds = %while.cond
  %steps50 = load i64, ptr %steps, align 8, !dbg !265
  %ge = icmp sge i64 %steps50, 10000, !dbg !265
  %ge.i64 = zext i1 %ge to i64, !dbg !265
  %cond51 = trunc i64 %ge.i64 to i1, !dbg !265
  br i1 %cond51, label %then52, label %else53, !dbg !265

while.end:                                        ; preds = %then74, %then66, %then52, %while.cond
  %self198 = load i64, ptr %self, align 8, !dbg !266
  %etag199 = call i64 @TokenKind.RBrace(), !dbg !266
  %call200 = call i64 @Parser.check(i64 %self198, i64 %etag199), !dbg !266
  %cond201 = trunc i64 %call200 to i1, !dbg !266
  br i1 %cond201, label %then202, label %else203, !dbg !266

then52:                                           ; preds = %while.body
  %self55 = load i64, ptr %self, align 8, !dbg !265
  %self56 = load i64, ptr %self, align 8, !dbg !265
  %call57 = call i64 @Parser.cur_pos(i64 %self56), !dbg !265
  %call58 = call i64 @Parser.error(i64 %self55, i64 %call57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !265
  br label %while.end, !dbg !267

else53:                                           ; preds = %while.body
  br label %merge54, !dbg !267

merge54:                                          ; preds = %else53, %post.break
  %ifval59 = phi i64 [ 0, %post.break ], [ 0, %else53 ], !dbg !267
  %cur = load i64, ptr %steps, align 8, !dbg !268
  %addaug = add i64 %cur, 1, !dbg !268
  store i64 %addaug, ptr %steps, align 8, !dbg !268
  %self60 = load i64, ptr %self, align 8, !dbg !268
  %call61 = call i64 @Parser.skip_newlines(i64 %self60), !dbg !268
  %self62 = load i64, ptr %self, align 8, !dbg !268
  %etag63 = call i64 @TokenKind.RBrace(), !dbg !268
  %call64 = call i64 @Parser.check(i64 %self62, i64 %etag63), !dbg !268
  %cond65 = trunc i64 %call64 to i1, !dbg !268
  br i1 %cond65, label %then66, label %else67, !dbg !268

post.break:                                       ; No predecessors!
  br label %merge54, !dbg !267

then66:                                           ; preds = %merge54
  br label %while.end, !dbg !269

else67:                                           ; preds = %merge54
  br label %merge68, !dbg !269

merge68:                                          ; preds = %else67, %post.break69
  %ifval70 = phi i64 [ 0, %post.break69 ], [ 0, %else67 ], !dbg !269
  %self71 = load i64, ptr %self, align 8, !dbg !269
  %call72 = call i64 @Parser.is_decl_start(i64 %self71), !dbg !269
  %cond73 = trunc i64 %call72 to i1, !dbg !269
  br i1 %cond73, label %then74, label %else75, !dbg !269

post.break69:                                     ; No predecessors!
  br label %merge68, !dbg !269

then74:                                           ; preds = %merge68
  %self77 = load i64, ptr %self, align 8, !dbg !269
  %self78 = load i64, ptr %self, align 8, !dbg !269
  %call79 = call i64 @Parser.cur_pos(i64 %self78), !dbg !269
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !269
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !269
  %concat80 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !269
  %concat.i6481 = ptrtoint ptr %concat80 to i64, !dbg !269
  %call82 = call i64 @Parser.error(i64 %self77, i64 %call79, i64 %concat.i6481), !dbg !269
  br label %while.end, !dbg !270

else75:                                           ; preds = %merge68
  br label %merge76, !dbg !270

merge76:                                          ; preds = %else75, %post.break83
  %ifval84 = phi i64 [ 0, %post.break83 ], [ 0, %else75 ], !dbg !270
  %self85 = load i64, ptr %self, align 8, !dbg !271
  %call86 = call i64 @Parser.cur_pos(i64 %self85), !dbg !271
  %field_pos = alloca i64, align 8, !dbg !271
  store i64 %call86, ptr %field_pos, align 8, !dbg !271
    #dbg_declare(ptr %field_pos, !245, !DIExpression(), !272)
  %field_name = alloca ptr, align 8, !dbg !273
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64), ptr %field_name, align 8, !dbg !273
    #dbg_declare(ptr %field_name, !246, !DIExpression(), !274)
  %self87 = load i64, ptr %self, align 8, !dbg !273
  %etag88 = call i64 @TokenKind.Ident(), !dbg !273
  %call89 = call i64 @Parser.check(i64 %self87, i64 %etag88), !dbg !273
  %cond90 = trunc i64 %call89 to i1, !dbg !273
  br i1 %cond90, label %then91, label %else92, !dbg !273

post.break83:                                     ; No predecessors!
  br label %merge76, !dbg !270

then91:                                           ; preds = %merge76
  %self94 = load i64, ptr %self, align 8, !dbg !275
  %call95 = call i64 @Parser.advance_lexeme(i64 %self94), !dbg !275
  store i64 %call95, ptr %field_name, align 8, !dbg !275
  br label %merge93, !dbg !275

else92:                                           ; preds = %merge76
  %self96 = load i64, ptr %self, align 8, !dbg !275
  %self97 = load i64, ptr %self, align 8, !dbg !275
  %call98 = call i64 @Parser.cur_pos(i64 %self97), !dbg !275
  %call99 = call i64 @Parser.error(i64 %self96, i64 %call98, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !275
  br label %while.cond100, !dbg !276

merge93:                                          ; preds = %post.cont, %then91
  %ifval135 = phi i64 [ %call95, %then91 ], [ 0, %post.cont ], !dbg !277
  %self136 = load i64, ptr %self, align 8, !dbg !277
  %etag137 = call i64 @TokenKind.Colon(), !dbg !277
  %call138 = call i64 @Parser.expect(i64 %self136, i64 %etag137), !dbg !277
  %self139 = load i64, ptr %self, align 8, !dbg !277
  %etag140 = call i64 @TokenKind.LBracket(), !dbg !277
  %call141 = call i64 @Parser.expect(i64 %self139, i64 %etag140), !dbg !277
  %hi = alloca i64, align 8, !dbg !278
  store i64 0, ptr %hi, align 8, !dbg !278
    #dbg_declare(ptr %hi, !247, !DIExpression(), !279)
  %lo = alloca i64, align 8, !dbg !280
  store i64 0, ptr %lo, align 8, !dbg !280
    #dbg_declare(ptr %lo, !248, !DIExpression(), !281)
  %self142 = load i64, ptr %self, align 8, !dbg !280
  %etag143 = call i64 @TokenKind.IntLit(), !dbg !280
  %call144 = call i64 @Parser.check(i64 %self142, i64 %etag143), !dbg !280
  %cond145 = trunc i64 %call144 to i1, !dbg !280
  br i1 %cond145, label %then146, label %else147, !dbg !280

while.cond100:                                    ; preds = %while.body101, %else92
  %self103 = load i64, ptr %self, align 8, !dbg !276
  %call104 = call i64 @Parser.at_end(i64 %self103), !dbg !276
  %not.cmp105 = icmp eq i64 %call104, 0, !dbg !276
  %not106 = zext i1 %not.cmp105 to i64, !dbg !276
  %and.l = trunc i64 %not106 to i1, !dbg !276
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !276

while.body101:                                    ; preds = %and.merge114
  %self123 = load i64, ptr %self, align 8, !dbg !276
  %call124 = call i64 @Parser.advance(i64 %self123), !dbg !276
  br label %while.cond100, !dbg !276

while.end102:                                     ; preds = %and.merge114
  %self125 = load i64, ptr %self, align 8, !dbg !276
  %etag126 = call i64 @TokenKind.Newline(), !dbg !276
  %call127 = call i64 @Parser.check(i64 %self125, i64 %etag126), !dbg !276
  %cond128 = trunc i64 %call127 to i1, !dbg !276
  br i1 %cond128, label %then129, label %else130, !dbg !276

and.rhs:                                          ; preds = %while.cond100
  %self107 = load i64, ptr %self, align 8, !dbg !276
  %etag108 = call i64 @TokenKind.Newline(), !dbg !276
  %call109 = call i64 @Parser.check(i64 %self107, i64 %etag108), !dbg !276
  %not.cmp110 = icmp eq i64 %call109, 0, !dbg !276
  %not111 = zext i1 %not.cmp110 to i64, !dbg !276
  %and.r = trunc i64 %not111 to i1, !dbg !276
  br label %and.merge, !dbg !276

and.merge:                                        ; preds = %and.rhs, %while.cond100
  %and = phi i64 [ 0, %while.cond100 ], [ %not111, %and.rhs ], !dbg !276
  %and.l112 = trunc i64 %and to i1, !dbg !276
  br i1 %and.l112, label %and.rhs113, label %and.merge114, !dbg !276

and.rhs113:                                       ; preds = %and.merge
  %self115 = load i64, ptr %self, align 8, !dbg !276
  %etag116 = call i64 @TokenKind.RBrace(), !dbg !276
  %call117 = call i64 @Parser.check(i64 %self115, i64 %etag116), !dbg !276
  %not.cmp118 = icmp eq i64 %call117, 0, !dbg !276
  %not119 = zext i1 %not.cmp118 to i64, !dbg !276
  %and.r120 = trunc i64 %not119 to i1, !dbg !276
  br label %and.merge114, !dbg !276

and.merge114:                                     ; preds = %and.rhs113, %and.merge
  %and121 = phi i64 [ 0, %and.merge ], [ %not119, %and.rhs113 ], !dbg !276
  %cond122 = trunc i64 %and121 to i1, !dbg !276
  br i1 %cond122, label %while.body101, label %while.end102, !dbg !276

then129:                                          ; preds = %while.end102
  %self132 = load i64, ptr %self, align 8, !dbg !276
  %call133 = call i64 @Parser.advance(i64 %self132), !dbg !276
  br label %merge131, !dbg !276

else130:                                          ; preds = %while.end102
  br label %merge131, !dbg !276

merge131:                                         ; preds = %else130, %then129
  %ifval134 = phi i64 [ %call133, %then129 ], [ 0, %else130 ], !dbg !276
  br label %while.cond, !dbg !277

post.cont:                                        ; No predecessors!
  br label %merge93, !dbg !277

then146:                                          ; preds = %merge93
  %self149 = load i64, ptr %self, align 8, !dbg !282
  %call150 = call i64 @Parser.advance_lexeme(i64 %self149), !dbg !282
  %hi_lit = alloca i64, align 8, !dbg !282
  store i64 %call150, ptr %hi_lit, align 8, !dbg !282
    #dbg_declare(ptr %hi_lit, !249, !DIExpression(), !283)
  %self151 = load i64, ptr %self, align 8, !dbg !284
  %call152 = call i64 @Parser.parse_int_literal(i64 %self151, i64 %call150), !dbg !284
  store i64 %call152, ptr %hi, align 8, !dbg !284
  %self153 = load i64, ptr %self, align 8, !dbg !284
  %etag154 = call i64 @TokenKind.Colon(), !dbg !284
  %call155 = call i64 @Parser.check(i64 %self153, i64 %etag154), !dbg !284
  %cond156 = trunc i64 %call155 to i1, !dbg !284
  br i1 %cond156, label %then157, label %else158, !dbg !284

else147:                                          ; preds = %merge93
  %self180 = load i64, ptr %self, align 8, !dbg !266
  %self181 = load i64, ptr %self, align 8, !dbg !266
  %call182 = call i64 @Parser.cur_pos(i64 %self181), !dbg !266
  %call183 = call i64 @Parser.error(i64 %self180, i64 %call182, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !266
  br label %merge148, !dbg !266

merge148:                                         ; preds = %else147, %merge159
  %ifval184 = phi i64 [ %ifval179, %merge159 ], [ %call183, %else147 ], !dbg !266
  %self185 = load i64, ptr %self, align 8, !dbg !266
  %etag186 = call i64 @TokenKind.RBracket(), !dbg !266
  %call187 = call i64 @Parser.expect(i64 %self185, i64 %etag186), !dbg !266
  %fields188 = load i64, ptr %fields, align 8, !dbg !266
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !266
  %field_name189 = load ptr, ptr %field_name, align 8, !dbg !266
  %v.i64 = ptrtoint ptr %field_name189 to i64, !dbg !266
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !266
  store i64 %v.i64, ptr %field, align 8, !dbg !266
  %field190 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !266
  store i64 %call86, ptr %field190, align 8, !dbg !266
  %hi191 = load i64, ptr %hi, align 8, !dbg !266
  %field192 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !266
  store i64 %hi191, ptr %field192, align 8, !dbg !266
  %lo193 = load i64, ptr %lo, align 8, !dbg !266
  %field194 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !266
  store i64 %lo193, ptr %field194, align 8, !dbg !266
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !266
  %call195 = call i64 @List.push(i64 %fields188, i64 %struct.i64), !dbg !266
  %self196 = load i64, ptr %self, align 8, !dbg !266
  %call197 = call i64 @Parser.expect_newline(i64 %self196), !dbg !266
  br label %while.cond, !dbg !266

then157:                                          ; preds = %then146
  %self160 = load i64, ptr %self, align 8, !dbg !284
  %call161 = call i64 @Parser.advance(i64 %self160), !dbg !284
  %self162 = load i64, ptr %self, align 8, !dbg !284
  %etag163 = call i64 @TokenKind.IntLit(), !dbg !284
  %call164 = call i64 @Parser.check(i64 %self162, i64 %etag163), !dbg !284
  %cond165 = trunc i64 %call164 to i1, !dbg !284
  br i1 %cond165, label %then166, label %else167, !dbg !284

else158:                                          ; preds = %then146
  %hi178 = load i64, ptr %hi, align 8, !dbg !266
  store i64 %hi178, ptr %lo, align 8, !dbg !266
  br label %merge159, !dbg !266

merge159:                                         ; preds = %else158, %merge168
  %ifval179 = phi i64 [ %ifval177, %merge168 ], [ %hi178, %else158 ], !dbg !266
  br label %merge148, !dbg !266

then166:                                          ; preds = %then157
  %self169 = load i64, ptr %self, align 8, !dbg !285
  %call170 = call i64 @Parser.advance_lexeme(i64 %self169), !dbg !285
  %lo_lit = alloca i64, align 8, !dbg !285
  store i64 %call170, ptr %lo_lit, align 8, !dbg !285
    #dbg_declare(ptr %lo_lit, !250, !DIExpression(), !286)
  %self171 = load i64, ptr %self, align 8, !dbg !287
  %call172 = call i64 @Parser.parse_int_literal(i64 %self171, i64 %call170), !dbg !287
  store i64 %call172, ptr %lo, align 8, !dbg !287
  br label %merge168, !dbg !287

else167:                                          ; preds = %then157
  %self173 = load i64, ptr %self, align 8, !dbg !287
  %self174 = load i64, ptr %self, align 8, !dbg !287
  %call175 = call i64 @Parser.cur_pos(i64 %self174), !dbg !287
  %call176 = call i64 @Parser.error(i64 %self173, i64 %call175, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !287
  br label %merge168, !dbg !287

merge168:                                         ; preds = %else167, %then166
  %ifval177 = phi i64 [ %call172, %then166 ], [ %call176, %else167 ], !dbg !287
  br label %merge159, !dbg !287

then202:                                          ; preds = %while.end
  %self205 = load i64, ptr %self, align 8, !dbg !266
  %call206 = call i64 @Parser.advance(i64 %self205), !dbg !266
  br label %merge204, !dbg !266

else203:                                          ; preds = %while.end
  %self207 = load i64, ptr %self, align 8, !dbg !266
  %call208 = call i64 @Parser.at_end(i64 %self207), !dbg !266
  %cond209 = trunc i64 %call208 to i1, !dbg !266
  br i1 %cond209, label %then210, label %else211, !dbg !266

merge204:                                         ; preds = %merge212, %then202
  %ifval220 = phi i64 [ %call206, %then202 ], [ %ifval219, %merge212 ], !dbg !266
  %struct221 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !288
  %is_pub222 = load i64, ptr %is_pub, align 8, !dbg !288
  %field223 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct221, i32 0, i32 0, !dbg !288
  store i64 %is_pub222, ptr %field223, align 8, !dbg !288
  %field224 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct221, i32 0, i32 1, !dbg !288
  store i64 %call, ptr %field224, align 8, !dbg !288
  %name225 = load ptr, ptr %name, align 8, !dbg !288
  %v.i64226 = ptrtoint ptr %name225 to i64, !dbg !288
  %field227 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct221, i32 0, i32 2, !dbg !288
  store i64 %v.i64226, ptr %field227, align 8, !dbg !288
  %backing228 = load ptr, ptr %backing, align 8, !dbg !288
  %v.i64229 = ptrtoint ptr %backing228 to i64, !dbg !288
  %field230 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct221, i32 0, i32 3, !dbg !288
  store i64 %v.i64229, ptr %field230, align 8, !dbg !288
  %fields231 = load i64, ptr %fields, align 8, !dbg !288
  %field232 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct221, i32 0, i32 4, !dbg !288
  store i64 %fields231, ptr %field232, align 8, !dbg !288
  %struct.i64233 = ptrtoint ptr %struct221 to i64, !dbg !288
  ret i64 %struct.i64233, !dbg !288

then210:                                          ; preds = %else203
  %self213 = load i64, ptr %self, align 8, !dbg !266
  %concat214 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !266
  %concat.i64215 = ptrtoint ptr %concat214 to i64, !dbg !266
  %concat216 = call ptr @__vela_string_concat(i64 %concat.i64215, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !266
  %concat.i64217 = ptrtoint ptr %concat216 to i64, !dbg !266
  %call218 = call i64 @Parser.error(i64 %self213, i64 %call, i64 %concat.i64217), !dbg !266
  br label %merge212, !dbg !266

else211:                                          ; preds = %else203
  br label %merge212, !dbg !266

merge212:                                         ; preds = %else211, %then210
  %ifval219 = phi i64 [ %call218, %then210 ], [ 0, %else211 ], !dbg !266
  br label %merge204, !dbg !266
}

declare i64 @TokenKind.KwRegister()

declare i64 @Decl.Register(i64)

declare i64 @Parser.parse_register_decl(i64, i64)

declare i64 @TokenKind.KwPeriph()

declare i64 @Decl.Periph(i64)

declare i64 @Parser.parse_periph_decl(i64, i64)

declare i64 @TokenKind.KwImpl()

declare ptr @Decl.Impl(i64)

declare i64 @Parser.parse_impl_decl(i64)

declare i64 @TokenKind.KwTrait()

declare ptr @Decl.Trait(i64)

declare i64 @Parser.parse_trait_decl(i64, i64)

declare i64 @TokenKind.KwUse()

declare ptr @Decl.Use(i64)

declare i64 @Parser.parse_use_decl(i64)

declare i64 @TokenKind.KwTest()

declare ptr @Decl.Test(i64)

declare i64 @Parser.parse_test_decl(i64)

declare i64 @TokenKind.KwType()

declare ptr @Decl.TypeAlias(i64)

declare i64 @Parser.parse_type_alias(i64, i64)

declare i64 @TokenKind.KwConst()

declare ptr @Decl.Const(i64)

declare i64 @Parser.parse_module_const(i64, i64)

declare i64 @TokenKind.KwVar()

declare ptr @Decl.Var(i64)

declare i64 @Parser.parse_module_var(i64, i64)

declare i64 @TokenKind.KwForeign()

declare i64 @Decl.ForeignBlock(i64)

define i64 @Parser.parse_foreign_block(ptr %0, i64 %1) !dbg !289 {
entry:
  %self = alloca ptr, align 8, !dbg !288
  store ptr %0, ptr %self, align 8, !dbg !288
  %start = alloca i64, align 8, !dbg !288
  store i64 %1, ptr %start, align 8, !dbg !288
  %self1 = load i64, ptr %self, align 8, !dbg !303
  %a.ptr = inttoptr i64 %self1 to ptr, !dbg !303
  %call = call ptr @Parser.consume_annotations(ptr %a.ptr), !dbg !303
  %r.nat = ptrtoint ptr %call to i64, !dbg !303
  %raw_anns = alloca i64, align 8, !dbg !303
  store i64 %r.nat, ptr %raw_anns, align 8, !dbg !303
    #dbg_declare(ptr %raw_anns, !291, !DIExpression(), !304)
  %annotations = alloca i64, align 8, !dbg !305
  %call2 = call i64 @List.new(), !dbg !305
  store i64 %call2, ptr %annotations, align 8, !dbg !305
    #dbg_declare(ptr %annotations, !292, !DIExpression(), !306)
  %seen_isolated = alloca i64, align 8, !dbg !307
  store i64 0, ptr %seen_isolated, align 8, !dbg !307
    #dbg_declare(ptr %seen_isolated, !293, !DIExpression(), !308)
  %seen_capabilities = alloca i64, align 8, !dbg !309
  store i64 0, ptr %seen_capabilities, align 8, !dbg !309
    #dbg_declare(ptr %seen_capabilities, !294, !DIExpression(), !310)
  %call3 = call i64 @List.len(i64 %r.nat), !dbg !311
  %ann_count = alloca i64, align 8, !dbg !311
  store i64 %call3, ptr %ann_count, align 8, !dbg !311
    #dbg_declare(ptr %ann_count, !295, !DIExpression(), !312)
  %ai = alloca i64, align 8, !dbg !313
  store i64 0, ptr %ai, align 8, !dbg !313
    #dbg_declare(ptr %ai, !296, !DIExpression(), !314)
  br label %while.cond, !dbg !315

while.cond:                                       ; preds = %merge, %entry
  %ai4 = load i64, ptr %ai, align 8, !dbg !315
  %lt = icmp slt i64 %ai4, %call3, !dbg !315
  %lt.i64 = zext i1 %lt to i64, !dbg !315
  %cond = trunc i64 %lt.i64 to i1, !dbg !315
  br i1 %cond, label %while.body, label %while.end, !dbg !315

while.body:                                       ; preds = %while.cond
  %ai5 = load i64, ptr %ai, align 8, !dbg !316
  %idx = call i64 @List.__index(i64 %r.nat, i64 %ai5), !dbg !316
  %ann = alloca i64, align 8, !dbg !316
  store i64 %idx, ptr %ann, align 8, !dbg !316
    #dbg_declare(ptr %ann, !297, !DIExpression(), !317)
  %a.ptr6 = inttoptr i64 %idx to ptr, !dbg !316
  %call7 = call i1 @__fb_str_starts_with(ptr %a.ptr6, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr)), !dbg !316
  %p.nat = zext i1 %call7 to i64, !dbg !316
  %cond8 = trunc i64 %p.nat to i1, !dbg !316
  br i1 %cond8, label %then, label %else, !dbg !316

while.end:                                        ; preds = %while.cond
  %self43 = load i64, ptr %self, align 8, !dbg !318
  %etag = call i64 @TokenKind.KwForeign(), !dbg !318
  %call44 = call i64 @Parser.expect(i64 %self43, i64 %etag), !dbg !318
  %abi = alloca ptr, align 8, !dbg !319
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64), ptr %abi, align 8, !dbg !319
    #dbg_declare(ptr %abi, !298, !DIExpression(), !320)
  %self45 = load i64, ptr %self, align 8, !dbg !319
  %etag46 = call i64 @TokenKind.StringLit(), !dbg !319
  %call47 = call i64 @Parser.check(i64 %self45, i64 %etag46), !dbg !319
  %cond48 = trunc i64 %call47 to i1, !dbg !319
  br i1 %cond48, label %then49, label %else50, !dbg !319

then:                                             ; preds = %while.body
  %seen_isolated9 = load i64, ptr %seen_isolated, align 8, !dbg !316
  %cond10 = trunc i64 %seen_isolated9 to i1, !dbg !316
  br i1 %cond10, label %then11, label %else12, !dbg !316

else:                                             ; preds = %while.body
  %a.ptr19 = inttoptr i64 %idx to ptr, !dbg !321
  %call20 = call i1 @__fb_str_starts_with(ptr %a.ptr19, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64) to ptr)), !dbg !321
  %p.nat21 = zext i1 %call20 to i64, !dbg !321
  %cond22 = trunc i64 %p.nat21 to i1, !dbg !321
  br i1 %cond22, label %then23, label %else24, !dbg !321

merge:                                            ; preds = %merge25, %merge13
  %ifval41 = phi i64 [ %ifval, %merge13 ], [ %ifval40, %merge25 ], !dbg !322
  %ai42 = load i64, ptr %ai, align 8, !dbg !318
  %add = add i64 %ai42, 1, !dbg !318
  store i64 %add, ptr %ai, align 8, !dbg !318
  br label %while.cond, !dbg !318

then11:                                           ; preds = %then
  %self14 = load i64, ptr %self, align 8, !dbg !316
  %start15 = load i64, ptr %start, align 8, !dbg !316
  %call16 = call i64 @Parser.error(i64 %self14, i64 %start15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !316
  br label %merge13, !dbg !316

else12:                                           ; preds = %then
  %annotations17 = load i64, ptr %annotations, align 8, !dbg !316
  %call18 = call i64 @List.push(i64 %annotations17, i64 %idx), !dbg !316
  store i64 1, ptr %seen_isolated, align 8, !dbg !321
  br label %merge13, !dbg !321

merge13:                                          ; preds = %else12, %then11
  %ifval = phi i64 [ %call16, %then11 ], [ 1, %else12 ], !dbg !321
  br label %merge, !dbg !321

then23:                                           ; preds = %else
  %seen_capabilities26 = load i64, ptr %seen_capabilities, align 8, !dbg !321
  %cond27 = trunc i64 %seen_capabilities26 to i1, !dbg !321
  br i1 %cond27, label %then28, label %else29, !dbg !321

else24:                                           ; preds = %else
  %self37 = load i64, ptr %self, align 8, !dbg !322
  %start38 = load i64, ptr %start, align 8, !dbg !322
  %call39 = call i64 @Parser.error(i64 %self37, i64 %start38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [75 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !322
  br label %merge25, !dbg !322

merge25:                                          ; preds = %else24, %merge30
  %ifval40 = phi i64 [ %ifval36, %merge30 ], [ %call39, %else24 ], !dbg !322
  br label %merge, !dbg !322

then28:                                           ; preds = %then23
  %self31 = load i64, ptr %self, align 8, !dbg !321
  %start32 = load i64, ptr %start, align 8, !dbg !321
  %call33 = call i64 @Parser.error(i64 %self31, i64 %start32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !321
  br label %merge30, !dbg !321

else29:                                           ; preds = %then23
  %annotations34 = load i64, ptr %annotations, align 8, !dbg !321
  %call35 = call i64 @List.push(i64 %annotations34, i64 %idx), !dbg !321
  store i64 1, ptr %seen_capabilities, align 8, !dbg !322
  br label %merge30, !dbg !322

merge30:                                          ; preds = %else29, %then28
  %ifval36 = phi i64 [ %call33, %then28 ], [ 1, %else29 ], !dbg !322
  br label %merge25, !dbg !322

then49:                                           ; preds = %while.end
  %self52 = load i64, ptr %self, align 8, !dbg !323
  %call53 = call i64 @Parser.advance_lexeme(i64 %self52), !dbg !323
  store i64 %call53, ptr %abi, align 8, !dbg !323
  br label %merge51, !dbg !323

else50:                                           ; preds = %while.end
  %self54 = load i64, ptr %self, align 8, !dbg !323
  %self55 = load i64, ptr %self, align 8, !dbg !323
  %call56 = call i64 @Parser.cur_pos(i64 %self55), !dbg !323
  %call57 = call i64 @Parser.error(i64 %self54, i64 %call56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !323
  br label %merge51, !dbg !323

merge51:                                          ; preds = %else50, %then49
  %ifval58 = phi i64 [ %call53, %then49 ], [ %call57, %else50 ], !dbg !323
  %abi59 = load ptr, ptr %abi, align 8, !dbg !323
  %v.i64 = ptrtoint ptr %abi59 to i64, !dbg !323
  %a.ptr60 = inttoptr i64 %v.i64 to ptr, !dbg !323
  %call61 = call i64 @str_eq(ptr %a.ptr60, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64) to ptr)), !dbg !323
  %eq = icmp eq i64 %call61, 0, !dbg !323
  %eq.i64 = zext i1 %eq to i64, !dbg !323
  %cond62 = trunc i64 %eq.i64 to i1, !dbg !323
  br i1 %cond62, label %then63, label %else64, !dbg !323

then63:                                           ; preds = %merge51
  %self66 = load i64, ptr %self, align 8, !dbg !323
  %start67 = load i64, ptr %start, align 8, !dbg !323
  %call68 = call i64 @Parser.error(i64 %self66, i64 %start67, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [55 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !323
  br label %merge65, !dbg !323

else64:                                           ; preds = %merge51
  br label %merge65, !dbg !323

merge65:                                          ; preds = %else64, %then63
  %ifval69 = phi i64 [ %call68, %then63 ], [ 0, %else64 ], !dbg !323
  %link_lib = alloca ptr, align 8, !dbg !324
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64), ptr %link_lib, align 8, !dbg !324
    #dbg_declare(ptr %link_lib, !299, !DIExpression(), !325)
  %self70 = load i64, ptr %self, align 8, !dbg !324
  %call71 = call i64 @Parser.skip_newlines(i64 %self70), !dbg !324
  %self72 = load i64, ptr %self, align 8, !dbg !324
  %etag73 = call i64 @TokenKind.Ident(), !dbg !324
  %call74 = call i64 @Parser.check(i64 %self72, i64 %etag73), !dbg !324
  %cond75 = trunc i64 %call74 to i1, !dbg !324
  br i1 %cond75, label %then76, label %else77, !dbg !324

then76:                                           ; preds = %merge65
  %self79 = load i64, ptr %self, align 8, !dbg !326
  %call80 = call i64 @Parser.cur(i64 %self79), !dbg !326
  %call81 = call i64 @Token.__field_get_lexeme(i64 %call80), !dbg !326
  %lex = alloca i64, align 8, !dbg !326
  store i64 %call81, ptr %lex, align 8, !dbg !326
    #dbg_declare(ptr %lex, !300, !DIExpression(), !327)
  %a.ptr82 = inttoptr i64 %call81 to ptr, !dbg !326
  %call83 = call i64 @str_eq(ptr %a.ptr82, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64) to ptr)), !dbg !326
  %cond84 = trunc i64 %call83 to i1, !dbg !326
  br i1 %cond84, label %then85, label %else86, !dbg !326

else77:                                           ; preds = %merge65
  br label %merge78, !dbg !328

merge78:                                          ; preds = %else77, %merge87
  %ifval111 = phi i64 [ %ifval110, %merge87 ], [ 0, %else77 ], !dbg !328
  %self112 = load i64, ptr %self, align 8, !dbg !328
  %call113 = call i64 @Parser.skip_newlines(i64 %self112), !dbg !328
  %self114 = load i64, ptr %self, align 8, !dbg !328
  %etag115 = call i64 @TokenKind.LBrace(), !dbg !328
  %call116 = call i64 @Parser.expect(i64 %self114, i64 %etag115), !dbg !328
  %self117 = load i64, ptr %self, align 8, !dbg !328
  %call118 = call i64 @Parser.skip_newlines(i64 %self117), !dbg !328
  %funcs = alloca i64, align 8, !dbg !329
  %call119 = call i64 @List.new(), !dbg !329
  store i64 %call119, ptr %funcs, align 8, !dbg !329
    #dbg_declare(ptr %funcs, !301, !DIExpression(), !330)
  %steps = alloca i64, align 8, !dbg !331
  store i64 0, ptr %steps, align 8, !dbg !331
    #dbg_declare(ptr %steps, !302, !DIExpression(), !332)
  br label %while.cond120, !dbg !333

then85:                                           ; preds = %then76
  %self88 = load i64, ptr %self, align 8, !dbg !326
  %call89 = call i64 @Parser.advance(i64 %self88), !dbg !326
  %self90 = load i64, ptr %self, align 8, !dbg !326
  %etag91 = call i64 @TokenKind.LParen(), !dbg !326
  %call92 = call i64 @Parser.expect(i64 %self90, i64 %etag91), !dbg !326
  %self93 = load i64, ptr %self, align 8, !dbg !326
  %etag94 = call i64 @TokenKind.StringLit(), !dbg !326
  %call95 = call i64 @Parser.check(i64 %self93, i64 %etag94), !dbg !326
  %cond96 = trunc i64 %call95 to i1, !dbg !326
  br i1 %cond96, label %then97, label %else98, !dbg !326

else86:                                           ; preds = %then76
  br label %merge87, !dbg !328

merge87:                                          ; preds = %else86, %merge99
  %ifval110 = phi i64 [ %call109, %merge99 ], [ 0, %else86 ], !dbg !328
  br label %merge78, !dbg !328

then97:                                           ; preds = %then85
  %self100 = load i64, ptr %self, align 8, !dbg !328
  %call101 = call i64 @Parser.advance_lexeme(i64 %self100), !dbg !328
  store i64 %call101, ptr %link_lib, align 8, !dbg !328
  br label %merge99, !dbg !328

else98:                                           ; preds = %then85
  %self102 = load i64, ptr %self, align 8, !dbg !328
  %self103 = load i64, ptr %self, align 8, !dbg !328
  %call104 = call i64 @Parser.cur_pos(i64 %self103), !dbg !328
  %call105 = call i64 @Parser.error(i64 %self102, i64 %call104, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !328
  br label %merge99, !dbg !328

merge99:                                          ; preds = %else98, %then97
  %ifval106 = phi i64 [ %call101, %then97 ], [ %call105, %else98 ], !dbg !328
  %self107 = load i64, ptr %self, align 8, !dbg !328
  %etag108 = call i64 @TokenKind.RParen(), !dbg !328
  %call109 = call i64 @Parser.expect(i64 %self107, i64 %etag108), !dbg !328
  br label %merge87, !dbg !328

while.cond120:                                    ; preds = %merge147, %merge78
  %self123 = load i64, ptr %self, align 8, !dbg !333
  %etag124 = call i64 @TokenKind.RBrace(), !dbg !333
  %call125 = call i64 @Parser.check(i64 %self123, i64 %etag124), !dbg !333
  %not.cmp = icmp eq i64 %call125, 0, !dbg !333
  %not = zext i1 %not.cmp to i64, !dbg !333
  %and.l = trunc i64 %not to i1, !dbg !333
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !333

while.body121:                                    ; preds = %and.merge
  %steps131 = load i64, ptr %steps, align 8, !dbg !333
  %ge = icmp sge i64 %steps131, 1024, !dbg !333
  %ge.i64 = zext i1 %ge to i64, !dbg !333
  %cond132 = trunc i64 %ge.i64 to i1, !dbg !333
  br i1 %cond132, label %then133, label %else134, !dbg !333

while.end122:                                     ; preds = %then133, %and.merge
  %self171 = load i64, ptr %self, align 8, !dbg !334
  %etag172 = call i64 @TokenKind.RBrace(), !dbg !334
  %call173 = call i64 @Parser.expect(i64 %self171, i64 %etag172), !dbg !334
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !335
  %start174 = load i64, ptr %start, align 8, !dbg !335
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !335
  store i64 %start174, ptr %field, align 8, !dbg !335
  %abi175 = load ptr, ptr %abi, align 8, !dbg !335
  %v.i64176 = ptrtoint ptr %abi175 to i64, !dbg !335
  %field177 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !335
  store i64 %v.i64176, ptr %field177, align 8, !dbg !335
  %link_lib178 = load ptr, ptr %link_lib, align 8, !dbg !335
  %v.i64179 = ptrtoint ptr %link_lib178 to i64, !dbg !335
  %field180 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !335
  store i64 %v.i64179, ptr %field180, align 8, !dbg !335
  %funcs181 = load i64, ptr %funcs, align 8, !dbg !335
  %field182 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !335
  store i64 %funcs181, ptr %field182, align 8, !dbg !335
  %annotations183 = load i64, ptr %annotations, align 8, !dbg !335
  %field184 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !335
  store i64 %annotations183, ptr %field184, align 8, !dbg !335
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !335
  ret i64 %struct.i64, !dbg !335

and.rhs:                                          ; preds = %while.cond120
  %self126 = load i64, ptr %self, align 8, !dbg !333
  %call127 = call i64 @Parser.at_end(i64 %self126), !dbg !333
  %not.cmp128 = icmp eq i64 %call127, 0, !dbg !333
  %not129 = zext i1 %not.cmp128 to i64, !dbg !333
  %and.r = trunc i64 %not129 to i1, !dbg !333
  br label %and.merge, !dbg !333

and.merge:                                        ; preds = %and.rhs, %while.cond120
  %and = phi i64 [ 0, %while.cond120 ], [ %not129, %and.rhs ], !dbg !333
  %cond130 = trunc i64 %and to i1, !dbg !333
  br i1 %cond130, label %while.body121, label %while.end122, !dbg !333

then133:                                          ; preds = %while.body121
  %self136 = load i64, ptr %self, align 8, !dbg !333
  %self137 = load i64, ptr %self, align 8, !dbg !333
  %call138 = call i64 @Parser.cur_pos(i64 %self137), !dbg !333
  %call139 = call i64 @Parser.error(i64 %self136, i64 %call138, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !333
  br label %while.end122, !dbg !336

else134:                                          ; preds = %while.body121
  br label %merge135, !dbg !336

merge135:                                         ; preds = %else134, %post.break
  %ifval140 = phi i64 [ 0, %post.break ], [ 0, %else134 ], !dbg !336
  %self141 = load i64, ptr %self, align 8, !dbg !336
  %etag142 = call i64 @TokenKind.KwFn(), !dbg !336
  %call143 = call i64 @Parser.check(i64 %self141, i64 %etag142), !dbg !336
  %cond144 = trunc i64 %call143 to i1, !dbg !336
  br i1 %cond144, label %then145, label %else146, !dbg !336

post.break:                                       ; No predecessors!
  br label %merge135, !dbg !336

then145:                                          ; preds = %merge135
  %funcs148 = load i64, ptr %funcs, align 8, !dbg !336
  %self149 = load i64, ptr %self, align 8, !dbg !336
  %a.ptr150 = inttoptr i64 %self149 to ptr, !dbg !336
  %call151 = call i64 @Parser.parse_foreign_fn_sig(ptr %a.ptr150), !dbg !336
  %call152 = call i64 @List.push(i64 %funcs148, i64 %call151), !dbg !336
  br label %merge147, !dbg !336

else146:                                          ; preds = %merge135
  %self153 = load i64, ptr %self, align 8, !dbg !336
  %self154 = load i64, ptr %self, align 8, !dbg !336
  %call155 = call i64 @Parser.cur_pos(i64 %self154), !dbg !336
  %call156 = call i64 @Parser.error(i64 %self153, i64 %call155, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !336
  %self157 = load i64, ptr %self, align 8, !dbg !336
  %call158 = call i64 @Parser.at_end(i64 %self157), !dbg !336
  %not.cmp159 = icmp eq i64 %call158, 0, !dbg !336
  %not160 = zext i1 %not.cmp159 to i64, !dbg !336
  %cond161 = trunc i64 %not160 to i1, !dbg !336
  br i1 %cond161, label %then162, label %else163, !dbg !336

merge147:                                         ; preds = %merge164, %then145
  %ifval168 = phi i64 [ %call152, %then145 ], [ %ifval167, %merge164 ], !dbg !336
  %self169 = load i64, ptr %self, align 8, !dbg !336
  %call170 = call i64 @Parser.skip_newlines(i64 %self169), !dbg !336
  %cur = load i64, ptr %steps, align 8, !dbg !334
  %addaug = add i64 %cur, 1, !dbg !334
  store i64 %addaug, ptr %steps, align 8, !dbg !334
  br label %while.cond120, !dbg !334

then162:                                          ; preds = %else146
  %self165 = load i64, ptr %self, align 8, !dbg !336
  %call166 = call i64 @Parser.advance(i64 %self165), !dbg !336
  br label %merge164, !dbg !336

else163:                                          ; preds = %else146
  br label %merge164, !dbg !336

merge164:                                         ; preds = %else163, %then162
  %ifval167 = phi i64 [ %call166, %then162 ], [ 0, %else163 ], !dbg !336
  br label %merge147, !dbg !336
}

declare i64 @Parser.__field_set_pending_annotations(i64, i64)

declare ptr @__vela_string_concat(ptr, ptr)

declare i64 @Parser.expect_pos(i64, i64)

declare i64 @TokenKind.Ident()

declare i64 @Parser.parse_type_params(i64)

declare i64 @TokenKind.LParen()

declare i64 @Parser.parse_params(i64)

declare i64 @TokenKind.LBrace()

declare i64 @TokenKind.Newline()

declare i64 @TokenKind.KwWhere()

declare i64 @TokenKind.RParen()

declare i64 @TokenKind.EOF()

declare i64 @Parser.is_decl_start(i64)

declare i64 @Parser.parse_where_clauses(i64)

declare i64 @Parser.parse_block(i64)

declare i64 @Parser.inject_sandbox_installs(i64, i64, i64)

define ptr @Parser.consume_annotations(ptr %0) !dbg !126 {
entry:
  %self = alloca ptr, align 8, !dbg !123
  store ptr %0, ptr %self, align 8, !dbg !123
  %self1 = load i64, ptr %self, align 8, !dbg !337
  %xm.ptr = inttoptr i64 %self1 to ptr, !dbg !337
  %fget = call i64 @Parser.__field_get_pending_annotations(ptr %xm.ptr), !dbg !337
  %anns = alloca i64, align 8, !dbg !337
  store i64 %fget, ptr %anns, align 8, !dbg !337
    #dbg_declare(ptr %anns, !128, !DIExpression(), !338)
  %call = call i64 @List.new(), !dbg !339
  %self2 = load i64, ptr %self, align 8, !dbg !339
  %xm.ptr3 = inttoptr i64 %self2 to ptr, !dbg !339
  %fset = call i64 @Parser.__field_set_pending_annotations(ptr %xm.ptr3, i64 %call), !dbg !339
  %ret.ptr = inttoptr i64 %fget to ptr, !dbg !125
  ret ptr %ret.ptr, !dbg !125
}

declare i64 @List.len(i64)

declare i64 @TokenKind.RBrace()

declare i64 @Parser.__field_get_pos(i64)

declare ptr @TypeExpr.Named(i64)

declare i64 @TokenKind.Colon()

declare i64 @TokenKind.Assign()

declare i64 @Parser.parse_expr(i64)

declare i64 @Parser.expect_newline(i64)

declare i64 @TokenKind.LBracket()

declare i64 @TokenKind.IntLit()

declare i64 @Parser.parse_int_literal(i64, i64)

declare i64 @TokenKind.RBracket()

declare i64 @List.__index(i64, i64)

declare i64 @TokenKind.StringLit()

declare i64 @Token.__field_get_lexeme(i64)

declare i64 @Parser.cur(i64)

define i64 @Parser.parse_foreign_fn_sig(ptr %0) !dbg !340 {
entry:
  %self = alloca ptr, align 8, !dbg !335
  store ptr %0, ptr %self, align 8, !dbg !335
  %self1 = load i64, ptr %self, align 8, !dbg !346
  %etag = call i64 @TokenKind.KwFn(), !dbg !346
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 %etag), !dbg !346
  %fn_pos = alloca i64, align 8, !dbg !346
  store i64 %call, ptr %fn_pos, align 8, !dbg !346
    #dbg_declare(ptr %fn_pos, !342, !DIExpression(), !347)
  %name = alloca ptr, align 8, !dbg !348
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !348
    #dbg_declare(ptr %name, !343, !DIExpression(), !349)
  %self2 = load i64, ptr %self, align 8, !dbg !348
  %etag3 = call i64 @TokenKind.Ident(), !dbg !348
  %call4 = call i64 @Parser.check(i64 %self2, i64 %etag3), !dbg !348
  %cond = trunc i64 %call4 to i1, !dbg !348
  br i1 %cond, label %then, label %else, !dbg !348

then:                                             ; preds = %entry
  %self5 = load i64, ptr %self, align 8, !dbg !350
  %call6 = call i64 @Parser.advance_lexeme(i64 %self5), !dbg !350
  store i64 %call6, ptr %name, align 8, !dbg !350
  br label %merge, !dbg !350

else:                                             ; preds = %entry
  %self7 = load i64, ptr %self, align 8, !dbg !350
  %self8 = load i64, ptr %self, align 8, !dbg !350
  %call9 = call i64 @Parser.cur_pos(i64 %self8), !dbg !350
  %call10 = call i64 @Parser.error(i64 %self7, i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !350
  br label %merge, !dbg !350

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ %call10, %else ], !dbg !350
  %self11 = load i64, ptr %self, align 8, !dbg !350
  %etag12 = call i64 @TokenKind.LParen(), !dbg !350
  %call13 = call i64 @Parser.expect(i64 %self11, i64 %etag12), !dbg !350
  %self14 = load i64, ptr %self, align 8, !dbg !351
  %call15 = call i64 @Parser.parse_params(i64 %self14), !dbg !351
  %params = alloca i64, align 8, !dbg !351
  store i64 %call15, ptr %params, align 8, !dbg !351
    #dbg_declare(ptr %params, !344, !DIExpression(), !352)
  %self16 = load i64, ptr %self, align 8, !dbg !351
  %etag17 = call i64 @TokenKind.RParen(), !dbg !351
  %call18 = call i64 @Parser.check(i64 %self16, i64 %etag17), !dbg !351
  %cond19 = trunc i64 %call18 to i1, !dbg !351
  br i1 %cond19, label %then20, label %else21, !dbg !351

then20:                                           ; preds = %merge
  %self23 = load i64, ptr %self, align 8, !dbg !351
  %call24 = call i64 @Parser.advance(i64 %self23), !dbg !351
  br label %merge22, !dbg !351

else21:                                           ; preds = %merge
  br label %merge22, !dbg !351

merge22:                                          ; preds = %else21, %then20
  %ifval25 = phi i64 [ %call24, %then20 ], [ 0, %else21 ], !dbg !351
  %ret_type = alloca i64, align 8, !dbg !353
  %etag26 = call i64 @Option.None(), !dbg !353
  store i64 %etag26, ptr %ret_type, align 8, !dbg !353
    #dbg_declare(ptr %ret_type, !345, !DIExpression(), !354)
  %self27 = load i64, ptr %self, align 8, !dbg !353
  %etag28 = call i64 @TokenKind.Newline(), !dbg !353
  %call29 = call i64 @Parser.check(i64 %self27, i64 %etag28), !dbg !353
  %not.cmp = icmp eq i64 %call29, 0, !dbg !353
  %not = zext i1 %not.cmp to i64, !dbg !353
  %and.l = trunc i64 %not to i1, !dbg !353
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !353

and.rhs:                                          ; preds = %merge22
  %self30 = load i64, ptr %self, align 8, !dbg !353
  %etag31 = call i64 @TokenKind.EOF(), !dbg !353
  %call32 = call i64 @Parser.check(i64 %self30, i64 %etag31), !dbg !353
  %not.cmp33 = icmp eq i64 %call32, 0, !dbg !353
  %not34 = zext i1 %not.cmp33 to i64, !dbg !353
  %and.r = trunc i64 %not34 to i1, !dbg !353
  br label %and.merge, !dbg !353

and.merge:                                        ; preds = %and.rhs, %merge22
  %and = phi i64 [ 0, %merge22 ], [ %not34, %and.rhs ], !dbg !353
  %and.l35 = trunc i64 %and to i1, !dbg !353
  br i1 %and.l35, label %and.rhs36, label %and.merge37, !dbg !353

and.rhs36:                                        ; preds = %and.merge
  %self38 = load i64, ptr %self, align 8, !dbg !353
  %etag39 = call i64 @TokenKind.RBrace(), !dbg !353
  %call40 = call i64 @Parser.check(i64 %self38, i64 %etag39), !dbg !353
  %not.cmp41 = icmp eq i64 %call40, 0, !dbg !353
  %not42 = zext i1 %not.cmp41 to i64, !dbg !353
  %and.r43 = trunc i64 %not42 to i1, !dbg !353
  br label %and.merge37, !dbg !353

and.merge37:                                      ; preds = %and.rhs36, %and.merge
  %and44 = phi i64 [ 0, %and.merge ], [ %not42, %and.rhs36 ], !dbg !353
  %cond45 = trunc i64 %and44 to i1, !dbg !353
  br i1 %cond45, label %then46, label %else47, !dbg !353

then46:                                           ; preds = %and.merge37
  %self49 = load i64, ptr %self, align 8, !dbg !353
  %call50 = call i64 @Parser.is_type_start_token(i64 %self49), !dbg !353
  %cond51 = trunc i64 %call50 to i1, !dbg !353
  br i1 %cond51, label %then52, label %else53, !dbg !353

else47:                                           ; preds = %and.merge37
  br label %merge48, !dbg !355

merge48:                                          ; preds = %else47, %merge54
  %ifval58 = phi i64 [ %ifval57, %merge54 ], [ 0, %else47 ], !dbg !355
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !356
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !356
  store i64 %call, ptr %field, align 8, !dbg !356
  %name59 = load ptr, ptr %name, align 8, !dbg !356
  %v.i64 = ptrtoint ptr %name59 to i64, !dbg !356
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !356
  store i64 %v.i64, ptr %field60, align 8, !dbg !356
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !356
  store i64 %call15, ptr %field61, align 8, !dbg !356
  %ret_type62 = load i64, ptr %ret_type, align 8, !dbg !356
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !356
  store i64 %ret_type62, ptr %field63, align 8, !dbg !356
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !356
  ret i64 %struct.i64, !dbg !356

then52:                                           ; preds = %then46
  %tag = call i64 @Option.Some(), !dbg !355
  %self55 = load i64, ptr %self, align 8, !dbg !355
  %call56 = call i64 @Parser.parse_type(i64 %self55), !dbg !355
  %shl = shl i64 %call56, 8, !dbg !355
  %enum = or i64 %shl, %tag, !dbg !355
  store i64 %enum, ptr %ret_type, align 8, !dbg !355
  br label %merge54, !dbg !355

else53:                                           ; preds = %then46
  br label %merge54, !dbg !355

merge54:                                          ; preds = %else53, %then52
  %ifval57 = phi i64 [ %enum, %then52 ], [ 0, %else53 ], !dbg !355
  br label %merge48, !dbg !355
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/parser/decl.vl", directory: ".")
!2 = distinct !DISubprogram(name: "__fb_str_starts_with", linkageName: "__fb_str_starts_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9}
!6 = !DILocalVariable(name: "slen", scope: !2, file: !1, line: 20, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "plen", scope: !2, file: !1, line: 21, type: !7)
!9 = !DILocalVariable(name: "i", scope: !2, file: !1, line: 23, type: !7)
!10 = !DILocation(line: 20, column: 5, scope: !2)
!11 = !DILocation(line: 20, scope: !2)
!12 = !DILocation(line: 21, column: 5, scope: !2)
!13 = !DILocation(line: 21, scope: !2)
!14 = !DILocation(line: 22, column: 22, scope: !2)
!15 = !DILocation(line: 23, column: 5, scope: !2)
!16 = !DILocation(line: 23, scope: !2)
!17 = !DILocation(line: 24, column: 5, scope: !2)
!18 = !DILocation(line: 28, column: 5, scope: !2)
!19 = !DILocation(line: 25, column: 50, scope: !2)
!20 = !DILocation(line: 26, column: 11, scope: !2)
!21 = distinct !DISubprogram(name: "Parser.parse_string_content", linkageName: "Parser.parse_string_content", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!22 = !DILocation(line: 35, column: 9, scope: !21)
!23 = distinct !DISubprogram(name: "Parser.empty_block", linkageName: "Parser.empty_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!24 = !DILocation(line: 39, column: 9, scope: !23)
!25 = distinct !DISubprogram(name: "Parser.empty_use_decl", linkageName: "Parser.empty_use_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 43, column: 9, scope: !25)
!27 = distinct !DISubprogram(name: "Parser.skip_type_args", linkageName: "Parser.skip_type_args", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !28)
!28 = !{!29}
!29 = !DILocalVariable(name: "steps", scope: !27, file: !1, line: 51, type: !7)
!30 = !DILocation(line: 48, column: 13, scope: !27)
!31 = !DILocation(line: 51, column: 9, scope: !27)
!32 = !DILocation(line: 51, scope: !27)
!33 = !DILocation(line: 52, column: 9, scope: !27)
!34 = !DILocation(line: 71, column: 19, scope: !27)
!35 = !DILocation(line: 55, column: 17, scope: !27)
!36 = !DILocation(line: 60, column: 21, scope: !27)
!37 = distinct !DISubprogram(name: "Parser.parse_decl", linkageName: "Parser.parse_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !38)
!38 = !{!39, !40, !41, !42, !43}
!39 = !DILocalVariable(name: "start", scope: !37, file: !1, line: 77, type: !7)
!40 = !DILocalVariable(name: "has_annotations", scope: !37, file: !1, line: 82, type: !7)
!41 = !DILocalVariable(name: "ann", scope: !37, file: !1, line: 85, type: !7)
!42 = !DILocalVariable(name: "is_pub", scope: !37, file: !1, line: 98, type: !7)
!43 = !DILocalVariable(name: "effect", scope: !37, file: !1, line: 105, type: !7)
!44 = !DILocation(line: 77, column: 9, scope: !37)
!45 = !DILocation(line: 77, scope: !37)
!46 = !DILocation(line: 82, column: 9, scope: !37)
!47 = !DILocation(line: 82, scope: !37)
!48 = !DILocation(line: 83, column: 9, scope: !37)
!49 = !DILocation(line: 84, column: 29, scope: !37)
!50 = !DILocation(line: 85, column: 13, scope: !37)
!51 = !DILocation(line: 85, scope: !37)
!52 = !DILocation(line: 98, column: 9, scope: !37)
!53 = !DILocation(line: 98, scope: !37)
!54 = !DILocation(line: 87, column: 17, scope: !37)
!55 = !DILocation(line: 100, column: 20, scope: !37)
!56 = !DILocation(line: 105, column: 9, scope: !37)
!57 = !DILocation(line: 105, scope: !37)
!58 = !DILocation(line: 107, column: 20, scope: !37)
!59 = !DILocation(line: 111, column: 13, scope: !37)
!60 = !DILocation(line: 155, column: 34, scope: !37)
!61 = !DILocation(line: 114, column: 13, scope: !37)
!62 = !DILocation(line: 152, column: 13, scope: !37)
!63 = !DILocation(line: 117, column: 13, scope: !37)
!64 = !DILocation(line: 120, column: 13, scope: !37)
!65 = !DILocation(line: 123, column: 13, scope: !37)
!66 = !DILocation(line: 126, column: 13, scope: !37)
!67 = !DILocation(line: 129, column: 13, scope: !37)
!68 = !DILocation(line: 132, column: 13, scope: !37)
!69 = !DILocation(line: 135, column: 13, scope: !37)
!70 = !DILocation(line: 138, column: 13, scope: !37)
!71 = !DILocation(line: 141, column: 13, scope: !37)
!72 = !DILocation(line: 144, column: 13, scope: !37)
!73 = !DILocation(line: 147, column: 13, scope: !37)
!74 = !DILocation(line: 160, column: 9, scope: !37)
!75 = distinct !DISubprogram(name: "Parser.parse_fn_decl", linkageName: "Parser.parse_fn_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !76)
!76 = !{!77, !78, !79, !80, !81, !82, !83, !84, !85, !86, !87}
!77 = !DILocalVariable(name: "fn_pos", scope: !75, file: !1, line: 168, type: !7)
!78 = !DILocalVariable(name: "name", scope: !75, file: !1, line: 169, type: !7)
!79 = !DILocalVariable(name: "type_params", scope: !75, file: !1, line: 176, type: !7)
!80 = !DILocalVariable(name: "params", scope: !75, file: !1, line: 177, type: !7)
!81 = !DILocalVariable(name: "open_steps", scope: !75, file: !1, line: 183, type: !7)
!82 = !DILocalVariable(name: "close_steps", scope: !75, file: !1, line: 198, type: !7)
!83 = !DILocalVariable(name: "ret_type", scope: !75, file: !1, line: 208, type: !7)
!84 = !DILocalVariable(name: "where_clauses", scope: !75, file: !1, line: 220, type: !7)
!85 = !DILocalVariable(name: "has_body", scope: !75, file: !1, line: 226, type: !7)
!86 = !DILocalVariable(name: "body_block", scope: !75, file: !1, line: 227, type: !7)
!87 = !DILocalVariable(name: "body", scope: !75, file: !1, line: 228, type: !7)
!88 = !DILocation(line: 168, column: 9, scope: !75)
!89 = !DILocation(line: 168, scope: !75)
!90 = !DILocation(line: 169, column: 9, scope: !75)
!91 = !DILocation(line: 169, scope: !75)
!92 = !DILocation(line: 171, column: 18, scope: !75)
!93 = !DILocation(line: 176, column: 9, scope: !75)
!94 = !DILocation(line: 176, scope: !75)
!95 = !DILocation(line: 177, column: 9, scope: !75)
!96 = !DILocation(line: 177, scope: !75)
!97 = !DILocation(line: 180, column: 20, scope: !75)
!98 = !DILocation(line: 183, column: 13, scope: !75)
!99 = !DILocation(line: 183, scope: !75)
!100 = !DILocation(line: 184, column: 13, scope: !75)
!101 = !DILocation(line: 190, column: 24, scope: !75)
!102 = !DILocation(line: 186, column: 28, scope: !75)
!103 = !DILocation(line: 201, column: 29, scope: !75)
!104 = !DILocation(line: 208, column: 9, scope: !75)
!105 = !DILocation(line: 208, scope: !75)
!106 = !DILocation(line: 198, column: 13, scope: !75)
!107 = !DILocation(line: 198, scope: !75)
!108 = !DILocation(line: 199, column: 13, scope: !75)
!109 = !DILocation(line: 211, column: 26, scope: !75)
!110 = !DILocation(line: 220, column: 9, scope: !75)
!111 = !DILocation(line: 220, scope: !75)
!112 = !DILocation(line: 222, column: 27, scope: !75)
!113 = !DILocation(line: 226, column: 9, scope: !75)
!114 = !DILocation(line: 226, scope: !75)
!115 = !DILocation(line: 227, column: 9, scope: !75)
!116 = !DILocation(line: 227, scope: !75)
!117 = !DILocation(line: 228, column: 9, scope: !75)
!118 = !DILocation(line: 228, scope: !75)
!119 = !DILocation(line: 230, column: 24, scope: !75)
!120 = !DILocation(line: 231, column: 22, scope: !75)
!121 = !DILocation(line: 237, column: 24, scope: !75)
!122 = !DILocation(line: 238, column: 18, scope: !75)
!123 = !DILocation(line: 241, column: 9, scope: !75)
!124 = distinct !DISubprogram(name: "Parser.warn_unsupported_annotations", linkageName: "Parser.warn_unsupported_annotations", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!125 = !DILocation(line: 261, column: 9, scope: !126)
!126 = distinct !DISubprogram(name: "Parser.consume_annotations", linkageName: "Parser.consume_annotations", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !127)
!127 = !{!128}
!128 = !DILocalVariable(name: "anns", scope: !126, file: !1, line: 259, type: !7)
!129 = !DILocation(line: 272, column: 38, scope: !124)
!130 = distinct !DISubprogram(name: "Parser.parse_struct_decl", linkageName: "Parser.parse_struct_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !131)
!131 = !{!132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !142, !143, !144, !145, !146}
!132 = !DILocalVariable(name: "struct_pos", scope: !130, file: !1, line: 277, type: !7)
!133 = !DILocalVariable(name: "name", scope: !130, file: !1, line: 278, type: !7)
!134 = !DILocalVariable(name: "type_params", scope: !130, file: !1, line: 284, type: !7)
!135 = !DILocalVariable(name: "fields", scope: !130, file: !1, line: 289, type: !7)
!136 = !DILocalVariable(name: "methods", scope: !130, file: !1, line: 290, type: !7)
!137 = !DILocalVariable(name: "embeds", scope: !130, file: !1, line: 291, type: !7)
!138 = !DILocalVariable(name: "rb", scope: !130, file: !1, line: 292, type: !7)
!139 = !DILocalVariable(name: "steps", scope: !130, file: !1, line: 293, type: !7)
!140 = !DILocalVariable(name: "before", scope: !130, file: !1, line: 309, type: !7)
!141 = !DILocalVariable(name: "member_pub", scope: !130, file: !1, line: 310, type: !7)
!142 = !DILocalVariable(name: "eff_name", scope: !130, file: !1, line: 320, type: !7)
!143 = !DILocalVariable(name: "field_pos", scope: !130, file: !1, line: 323, type: !7)
!144 = !DILocalVariable(name: "field_name", scope: !130, file: !1, line: 324, type: !7)
!145 = !DILocalVariable(name: "field_type", scope: !130, file: !1, line: 325, type: !7)
!146 = !DILocalVariable(name: "default_value", scope: !130, file: !1, line: 339, type: !7)
!147 = !DILocation(line: 277, column: 9, scope: !130)
!148 = !DILocation(line: 277, scope: !130)
!149 = !DILocation(line: 278, column: 9, scope: !130)
!150 = !DILocation(line: 278, scope: !130)
!151 = !DILocation(line: 280, column: 18, scope: !130)
!152 = !DILocation(line: 284, column: 9, scope: !130)
!153 = !DILocation(line: 284, scope: !130)
!154 = !DILocation(line: 289, column: 9, scope: !130)
!155 = !DILocation(line: 289, scope: !130)
!156 = !DILocation(line: 290, column: 9, scope: !130)
!157 = !DILocation(line: 290, scope: !130)
!158 = !DILocation(line: 291, column: 9, scope: !130)
!159 = !DILocation(line: 291, scope: !130)
!160 = !DILocation(line: 292, column: 9, scope: !130)
!161 = !DILocation(line: 292, scope: !130)
!162 = !DILocation(line: 293, column: 9, scope: !130)
!163 = !DILocation(line: 293, scope: !130)
!164 = !DILocation(line: 294, column: 9, scope: !130)
!165 = !DILocation(line: 353, column: 17, scope: !130)
!166 = !DILocation(line: 297, column: 17, scope: !130)
!167 = !DILocation(line: 299, column: 19, scope: !130)
!168 = !DILocation(line: 302, column: 17, scope: !130)
!169 = !DILocation(line: 306, column: 17, scope: !130)
!170 = !DILocation(line: 309, column: 13, scope: !130)
!171 = !DILocation(line: 309, scope: !130)
!172 = !DILocation(line: 310, column: 13, scope: !130)
!173 = !DILocation(line: 310, scope: !130)
!174 = !DILocation(line: 312, column: 28, scope: !130)
!175 = !DILocation(line: 320, column: 17, scope: !130)
!176 = !DILocation(line: 320, scope: !130)
!177 = !DILocation(line: 323, column: 17, scope: !130)
!178 = !DILocation(line: 323, scope: !130)
!179 = !DILocation(line: 324, column: 17, scope: !130)
!180 = !DILocation(line: 324, scope: !130)
!181 = !DILocation(line: 325, column: 17, scope: !130)
!182 = !DILocation(line: 325, scope: !130)
!183 = !DILocation(line: 342, column: 35, scope: !130)
!184 = !DILocation(line: 329, column: 36, scope: !130)
!185 = !DILocation(line: 336, column: 36, scope: !130)
!186 = !DILocation(line: 339, column: 17, scope: !130)
!187 = !DILocation(line: 339, scope: !130)
!188 = !DILocation(line: 375, column: 9, scope: !130)
!189 = distinct !DISubprogram(name: "Parser.parse_enum_decl", linkageName: "Parser.parse_enum_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !190)
!190 = !{!191, !192, !193, !194, !195, !196, !197, !198, !199, !200, !201}
!191 = !DILocalVariable(name: "enum_pos", scope: !189, file: !1, line: 387, type: !7)
!192 = !DILocalVariable(name: "name", scope: !189, file: !1, line: 388, type: !7)
!193 = !DILocalVariable(name: "type_params", scope: !189, file: !1, line: 394, type: !7)
!194 = !DILocalVariable(name: "variants", scope: !189, file: !1, line: 399, type: !7)
!195 = !DILocalVariable(name: "rb", scope: !189, file: !1, line: 400, type: !7)
!196 = !DILocalVariable(name: "steps", scope: !189, file: !1, line: 401, type: !7)
!197 = !DILocalVariable(name: "before", scope: !189, file: !1, line: 417, type: !7)
!198 = !DILocalVariable(name: "variant_pos", scope: !189, file: !1, line: 432, type: !7)
!199 = !DILocalVariable(name: "variant_name", scope: !189, file: !1, line: 433, type: !7)
!200 = !DILocalVariable(name: "types", scope: !189, file: !1, line: 434, type: !7)
!201 = !DILocalVariable(name: "tuple_steps", scope: !189, file: !1, line: 437, type: !7)
!202 = !DILocation(line: 387, column: 9, scope: !189)
!203 = !DILocation(line: 387, scope: !189)
!204 = !DILocation(line: 388, column: 9, scope: !189)
!205 = !DILocation(line: 388, scope: !189)
!206 = !DILocation(line: 390, column: 18, scope: !189)
!207 = !DILocation(line: 394, column: 9, scope: !189)
!208 = !DILocation(line: 394, scope: !189)
!209 = !DILocation(line: 399, column: 9, scope: !189)
!210 = !DILocation(line: 399, scope: !189)
!211 = !DILocation(line: 400, column: 9, scope: !189)
!212 = !DILocation(line: 400, scope: !189)
!213 = !DILocation(line: 401, column: 9, scope: !189)
!214 = !DILocation(line: 401, scope: !189)
!215 = !DILocation(line: 402, column: 9, scope: !189)
!216 = !DILocation(line: 447, column: 29, scope: !189)
!217 = !DILocation(line: 405, column: 17, scope: !189)
!218 = !DILocation(line: 407, column: 19, scope: !189)
!219 = !DILocation(line: 410, column: 17, scope: !189)
!220 = !DILocation(line: 414, column: 17, scope: !189)
!221 = !DILocation(line: 417, column: 13, scope: !189)
!222 = !DILocation(line: 417, scope: !189)
!223 = !DILocation(line: 420, column: 17, scope: !189)
!224 = !DILocation(line: 429, column: 17, scope: !189)
!225 = !DILocation(line: 432, column: 13, scope: !189)
!226 = !DILocation(line: 432, scope: !189)
!227 = !DILocation(line: 433, column: 13, scope: !189)
!228 = !DILocation(line: 433, scope: !189)
!229 = !DILocation(line: 434, column: 13, scope: !189)
!230 = !DILocation(line: 434, scope: !189)
!231 = !DILocation(line: 437, column: 17, scope: !189)
!232 = !DILocation(line: 437, scope: !189)
!233 = !DILocation(line: 438, column: 17, scope: !189)
!234 = !DILocation(line: 441, column: 25, scope: !189)
!235 = !DILocation(line: 443, column: 33, scope: !189)
!236 = !DILocation(line: 478, column: 9, scope: !189)
!237 = distinct !DISubprogram(name: "Parser.parse_bitfield_decl", linkageName: "Parser.parse_bitfield_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !238)
!238 = !{!239, !240, !241, !242, !243, !244, !245, !246, !247, !248, !249, !250}
!239 = !DILocalVariable(name: "bf_pos", scope: !237, file: !1, line: 493, type: !7)
!240 = !DILocalVariable(name: "name", scope: !237, file: !1, line: 494, type: !7)
!241 = !DILocalVariable(name: "backing", scope: !237, file: !1, line: 502, type: !7)
!242 = !DILocalVariable(name: "fields", scope: !237, file: !1, line: 518, type: !7)
!243 = !DILocalVariable(name: "rb", scope: !237, file: !1, line: 519, type: !7)
!244 = !DILocalVariable(name: "steps", scope: !237, file: !1, line: 520, type: !7)
!245 = !DILocalVariable(name: "field_pos", scope: !237, file: !1, line: 536, type: !7)
!246 = !DILocalVariable(name: "field_name", scope: !237, file: !1, line: 537, type: !7)
!247 = !DILocalVariable(name: "hi", scope: !237, file: !1, line: 553, type: !7)
!248 = !DILocalVariable(name: "lo", scope: !237, file: !1, line: 554, type: !7)
!249 = !DILocalVariable(name: "hi_lit", scope: !237, file: !1, line: 556, type: !7)
!250 = !DILocalVariable(name: "lo_lit", scope: !237, file: !1, line: 561, type: !7)
!251 = !DILocation(line: 493, column: 9, scope: !237)
!252 = !DILocation(line: 493, scope: !237)
!253 = !DILocation(line: 494, column: 9, scope: !237)
!254 = !DILocation(line: 494, scope: !237)
!255 = !DILocation(line: 496, column: 18, scope: !237)
!256 = !DILocation(line: 502, column: 9, scope: !237)
!257 = !DILocation(line: 502, scope: !237)
!258 = !DILocation(line: 506, column: 25, scope: !237)
!259 = !DILocation(line: 518, column: 9, scope: !237)
!260 = !DILocation(line: 518, scope: !237)
!261 = !DILocation(line: 519, column: 9, scope: !237)
!262 = !DILocation(line: 519, scope: !237)
!263 = !DILocation(line: 520, column: 9, scope: !237)
!264 = !DILocation(line: 520, scope: !237)
!265 = !DILocation(line: 521, column: 9, scope: !237)
!266 = !DILocation(line: 568, column: 24, scope: !237)
!267 = !DILocation(line: 524, column: 17, scope: !237)
!268 = !DILocation(line: 526, column: 19, scope: !237)
!269 = !DILocation(line: 529, column: 17, scope: !237)
!270 = !DILocation(line: 533, column: 17, scope: !237)
!271 = !DILocation(line: 536, column: 13, scope: !237)
!272 = !DILocation(line: 536, scope: !237)
!273 = !DILocation(line: 537, column: 13, scope: !237)
!274 = !DILocation(line: 537, scope: !237)
!275 = !DILocation(line: 539, column: 28, scope: !237)
!276 = !DILocation(line: 542, column: 17, scope: !237)
!277 = !DILocation(line: 546, column: 17, scope: !237)
!278 = !DILocation(line: 553, column: 13, scope: !237)
!279 = !DILocation(line: 553, scope: !237)
!280 = !DILocation(line: 554, column: 13, scope: !237)
!281 = !DILocation(line: 554, scope: !237)
!282 = !DILocation(line: 556, column: 17, scope: !237)
!283 = !DILocation(line: 556, scope: !237)
!284 = !DILocation(line: 557, column: 20, scope: !237)
!285 = !DILocation(line: 561, column: 25, scope: !237)
!286 = !DILocation(line: 561, scope: !237)
!287 = !DILocation(line: 562, column: 28, scope: !237)
!288 = !DILocation(line: 585, column: 9, scope: !237)
!289 = distinct !DISubprogram(name: "Parser.parse_foreign_block", linkageName: "Parser.parse_foreign_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !290)
!290 = !{!291, !292, !293, !294, !295, !296, !297, !298, !299, !300, !301, !302}
!291 = !DILocalVariable(name: "raw_anns", scope: !289, file: !1, line: 603, type: !7)
!292 = !DILocalVariable(name: "annotations", scope: !289, file: !1, line: 604, type: !7)
!293 = !DILocalVariable(name: "seen_isolated", scope: !289, file: !1, line: 605, type: !7)
!294 = !DILocalVariable(name: "seen_capabilities", scope: !289, file: !1, line: 606, type: !7)
!295 = !DILocalVariable(name: "ann_count", scope: !289, file: !1, line: 607, type: !7)
!296 = !DILocalVariable(name: "ai", scope: !289, file: !1, line: 608, type: !7)
!297 = !DILocalVariable(name: "ann", scope: !289, file: !1, line: 610, type: !7)
!298 = !DILocalVariable(name: "abi", scope: !289, file: !1, line: 633, type: !7)
!299 = !DILocalVariable(name: "link_lib", scope: !289, file: !1, line: 643, type: !7)
!300 = !DILocalVariable(name: "lex", scope: !289, file: !1, line: 646, type: !7)
!301 = !DILocalVariable(name: "funcs", scope: !289, file: !1, line: 663, type: !7)
!302 = !DILocalVariable(name: "steps", scope: !289, file: !1, line: 664, type: !7)
!303 = !DILocation(line: 603, column: 9, scope: !289)
!304 = !DILocation(line: 603, scope: !289)
!305 = !DILocation(line: 604, column: 9, scope: !289)
!306 = !DILocation(line: 604, scope: !289)
!307 = !DILocation(line: 605, column: 9, scope: !289)
!308 = !DILocation(line: 605, scope: !289)
!309 = !DILocation(line: 606, column: 9, scope: !289)
!310 = !DILocation(line: 606, scope: !289)
!311 = !DILocation(line: 607, column: 9, scope: !289)
!312 = !DILocation(line: 607, scope: !289)
!313 = !DILocation(line: 608, column: 9, scope: !289)
!314 = !DILocation(line: 608, scope: !289)
!315 = !DILocation(line: 609, column: 9, scope: !289)
!316 = !DILocation(line: 610, column: 13, scope: !289)
!317 = !DILocation(line: 610, scope: !289)
!318 = !DILocation(line: 628, column: 16, scope: !289)
!319 = !DILocation(line: 633, column: 9, scope: !289)
!320 = !DILocation(line: 633, scope: !289)
!321 = !DILocation(line: 616, column: 35, scope: !289)
!322 = !DILocation(line: 623, column: 39, scope: !289)
!323 = !DILocation(line: 635, column: 17, scope: !289)
!324 = !DILocation(line: 643, column: 9, scope: !289)
!325 = !DILocation(line: 643, scope: !289)
!326 = !DILocation(line: 646, column: 13, scope: !289)
!327 = !DILocation(line: 646, scope: !289)
!328 = !DILocation(line: 651, column: 30, scope: !289)
!329 = !DILocation(line: 663, column: 9, scope: !289)
!330 = !DILocation(line: 663, scope: !289)
!331 = !DILocation(line: 664, column: 9, scope: !289)
!332 = !DILocation(line: 664, scope: !289)
!333 = !DILocation(line: 665, column: 9, scope: !289)
!334 = !DILocation(line: 679, column: 19, scope: !289)
!335 = !DILocation(line: 683, column: 9, scope: !289)
!336 = !DILocation(line: 668, column: 17, scope: !289)
!337 = !DILocation(line: 259, column: 9, scope: !126)
!338 = !DILocation(line: 259, scope: !126)
!339 = !DILocation(line: 260, column: 34, scope: !126)
!340 = distinct !DISubprogram(name: "Parser.parse_foreign_fn_sig", linkageName: "Parser.parse_foreign_fn_sig", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !341)
!341 = !{!342, !343, !344, !345}
!342 = !DILocalVariable(name: "fn_pos", scope: !340, file: !1, line: 693, type: !7)
!343 = !DILocalVariable(name: "name", scope: !340, file: !1, line: 694, type: !7)
!344 = !DILocalVariable(name: "params", scope: !340, file: !1, line: 701, type: !7)
!345 = !DILocalVariable(name: "ret_type", scope: !340, file: !1, line: 706, type: !7)
!346 = !DILocation(line: 693, column: 9, scope: !340)
!347 = !DILocation(line: 693, scope: !340)
!348 = !DILocation(line: 694, column: 9, scope: !340)
!349 = !DILocation(line: 694, scope: !340)
!350 = !DILocation(line: 696, column: 18, scope: !340)
!351 = !DILocation(line: 701, column: 9, scope: !340)
!352 = !DILocation(line: 701, scope: !340)
!353 = !DILocation(line: 706, column: 9, scope: !340)
!354 = !DILocation(line: 706, scope: !340)
!355 = !DILocation(line: 709, column: 26, scope: !340)
!356 = !DILocation(line: 712, column: 9, scope: !340)
