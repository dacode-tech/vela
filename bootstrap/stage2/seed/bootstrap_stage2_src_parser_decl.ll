; ModuleID = 'bootstrap/stage2/src/parser/decl.vl'
source_filename = "bootstrap/stage2/src/parser/decl.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"type argument parser exceeded step budget\00" }>
@.vstr.1 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"expected type argument\00" }>
@.vstr.2 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"feature\00" }>
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"packed\00" }>
@.vstr.5 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"big\00" }>
@.vstr.6 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"little\00" }>
@.vstr.7 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"native\00" }>
@.vstr.8 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"align:\00" }>
@.vstr.9 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"size:\00" }>
@.vstr.10 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"enum\00" }>
@.vstr.11 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"bitfield\00" }>
@.vstr.12 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"register\00" }>
@.vstr.13 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"periph\00" }>
@.vstr.14 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"impl\00" }>
@.vstr.15 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"trait\00" }>
@.vstr.16 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"use\00" }>
@.vstr.17 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"test\00" }>
@.vstr.18 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"type\00" }>
@.vstr.19 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"const\00" }>
@.vstr.20 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"var\00" }>
@.vstr.21 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"expected declaration, got \00" }>
@.vstr.22 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.23 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"expected function name\00" }>
@.vstr.24 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"expected '(' after function name\00" }>
@.vstr.25 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"expected ')' after parameters\00" }>
@.vstr.26 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"expected return type\00" }>
@.vstr.27 = internal constant <{ i64, [50 x i8] }> <{ i64 49, [50 x i8] c"annotations are not supported on this declaration\00" }>
@.vstr.28 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.29 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"expected struct name\00" }>
@.vstr.30 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.31 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"struct parser exceeded step budget\00" }>
@.vstr.32 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"missing '\00" }>
@.vstr.33 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"' before declaration\00" }>
@.vstr.34 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.35 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"expected field type\00" }>
@.vstr.36 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"expected ':' after field name\00" }>
@.vstr.37 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"expected struct field or method\00" }>
@.vstr.38 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"struct parser made no progress\00" }>
@.vstr.39 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"expected '\00" }>
@.vstr.40 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"' to close struct\00" }>
@.vstr.41 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.42 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"expected enum name\00" }>
@.vstr.43 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.44 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"enum parser exceeded step budget\00" }>
@.vstr.45 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"missing '\00" }>
@.vstr.46 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"' before declaration\00" }>
@.vstr.47 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"expected enum variant name\00" }>
@.vstr.48 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"enum tuple parser exceeded step budget\00" }>
@.vstr.49 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"expected enum variant type\00" }>
@.vstr.50 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"enum parser made no progress\00" }>
@.vstr.51 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"expected '\00" }>
@.vstr.52 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"' to close enum\00" }>
@.vstr.53 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.54 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"expected bitfield name\00" }>
@.vstr.55 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.56 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"expected backing type after ':'\00" }>
@.vstr.57 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"expected ':' after bitfield name\00" }>
@.vstr.58 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.59 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"bitfield parser exceeded step budget\00" }>
@.vstr.60 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"missing '\00" }>
@.vstr.61 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"' before declaration\00" }>
@.vstr.62 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.63 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"expected field name\00" }>
@.vstr.64 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"expected low bit index after ':'\00" }>
@.vstr.65 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"expected bit index\00" }>
@.vstr.66 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"expected '\00" }>
@.vstr.67 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"' to close bitfield\00" }>
@.vstr.68 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"isolated:\00" }>
@.vstr.69 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"duplicate isolated annotation on foreign block\00" }>
@.vstr.70 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"capabilities:\00" }>
@.vstr.71 = internal constant <{ i64, [51 x i8] }> <{ i64 50, [51 x i8] c"duplicate capabilities annotation on foreign block\00" }>
@.vstr.72 = internal constant <{ i64, [75 x i8] }> <{ i64 74, [75 x i8] c"annotation not supported on foreign block (only isolated and capabilities)\00" }>
@.vstr.73 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"C\00" }>
@.vstr.74 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"expected ABI string after 'foreign' (e.g. \22C\22)\00" }>
@.vstr.75 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"C\00" }>
@.vstr.76 = internal constant <{ i64, [55 x i8] }> <{ i64 54, [55 x i8] c"only \22C\22 ABI is currently supported for foreign blocks\00" }>
@.vstr.77 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.78 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"link\00" }>
@.vstr.79 = internal constant <{ i64, [46 x i8] }> <{ i64 45, [46 x i8] c"expected library name string inside link(...)\00" }>
@.vstr.80 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"foreign block parser exceeded step budget\00" }>
@.vstr.81 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"expected 'fn' inside foreign block\00" }>
@.vstr.82 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.83 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"expected foreign function name\00" }>

declare i64 @str_eq(i64, i64)

declare i64 @strlen(i64)

declare i64 @byte_at(i64, i64)

define internal i64 @__fb_str_starts_with(i64 %0, i64 %1) !dbg !2 {
entry:
  %s = alloca i64, align 8
  store i64 %0, ptr %s, align 8
  %prefix = alloca i64, align 8
  store i64 %1, ptr %prefix, align 8
  %s1 = load i64, ptr %s, align 8, !dbg !10, !tbaa !11
  %call = call i64 @strlen(i64 %s1), !dbg !10
  %slen = alloca i64, align 8, !dbg !10
  store i64 %call, ptr %slen, align 8, !dbg !10
    #dbg_declare(ptr %slen, !6, !DIExpression(), !15)
  %prefix2 = load i64, ptr %prefix, align 8, !dbg !16, !tbaa !11
  %call3 = call i64 @strlen(i64 %prefix2), !dbg !16
  %plen = alloca i64, align 8, !dbg !16
  store i64 %call3, ptr %plen, align 8, !dbg !16
    #dbg_declare(ptr %plen, !8, !DIExpression(), !17)
  %lt = icmp slt i64 %call, %call3, !dbg !16
  %lt.i64 = zext i1 %lt to i64, !dbg !16
  %cond = trunc i64 %lt.i64 to i1, !dbg !16
  br i1 %cond, label %then, label %else, !dbg !16

then:                                             ; preds = %entry
  ret i64 0, !dbg !18

else:                                             ; preds = %entry
  br label %merge, !dbg !18

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !19
  store i64 0, ptr %i, align 8, !dbg !19, !tbaa !11
    #dbg_declare(ptr %i, !9, !DIExpression(), !20)
  br label %while.cond, !dbg !21

while.cond:                                       ; preds = %merge17, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !21, !tbaa !11
  %lt5 = icmp slt i64 %i4, %call3, !dbg !21
  %lt.i646 = zext i1 %lt5 to i64, !dbg !21
  %cond7 = trunc i64 %lt.i646 to i1, !dbg !21
  br i1 %cond7, label %while.body, label %while.end, !dbg !21

while.body:                                       ; preds = %while.cond
  %s8 = load i64, ptr %s, align 8, !dbg !21, !tbaa !11
  %i9 = load i64, ptr %i, align 8, !dbg !21, !tbaa !11
  %call10 = call i64 @byte_at(i64 %s8, i64 %i9), !dbg !21
  %prefix11 = load i64, ptr %prefix, align 8, !dbg !21, !tbaa !11
  %i12 = load i64, ptr %i, align 8, !dbg !21, !tbaa !11
  %call13 = call i64 @byte_at(i64 %prefix11, i64 %i12), !dbg !21
  %ne = icmp ne i64 %call10, %call13, !dbg !21
  %ne.i64 = zext i1 %ne to i64, !dbg !21
  %cond14 = trunc i64 %ne.i64 to i1, !dbg !21
  br i1 %cond14, label %then15, label %else16, !dbg !21

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !22

then15:                                           ; preds = %while.body
  ret i64 0, !dbg !23

else16:                                           ; preds = %while.body
  br label %merge17, !dbg !23

merge17:                                          ; preds = %else16
  %i18 = load i64, ptr %i, align 8, !dbg !24, !tbaa !11
  %add = add i64 %i18, 1, !dbg !24
  store i64 %add, ptr %i, align 8, !dbg !24, !tbaa !11
  br label %while.cond, !dbg !24
}

define i64 @Parser.parse_string_content(i64 %0) !dbg !25 {
entry:
  %self = alloca i64, align 8, !dbg !22
  store i64 %0, ptr %self, align 8, !dbg !22
  %self1 = load i64, ptr %self, align 8, !dbg !26, !tbaa !11
  %call = call i64 @Parser.advance_lexeme(i64 %self1), !dbg !26
  ret i64 %call, !dbg !26
}

declare i64 @Parser.advance_lexeme(i64)

define i64 @Parser.empty_block(i64 %0, i64 %1) !dbg !27 {
entry:
  %self = alloca i64, align 8, !dbg !26
  store i64 %0, ptr %self, align 8, !dbg !26
  %pos = alloca i64, align 8, !dbg !26
  store i64 %1, ptr %pos, align 8, !dbg !26
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !28
  %call = call i64 @List.new(), !dbg !28
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !28
  store i64 %call, ptr %field, align 8, !dbg !28
  %pos1 = load i64, ptr %pos, align 8, !dbg !28, !tbaa !11
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !28
  store i64 %pos1, ptr %field2, align 8, !dbg !28
  %pos3 = load i64, ptr %pos, align 8, !dbg !28, !tbaa !11
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !28
  store i64 %pos3, ptr %field4, align 8, !dbg !28
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !28
  ret i64 %struct.i64, !dbg !28
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define i64 @Parser.empty_use_decl(i64 %0, i64 %1) !dbg !29 {
entry:
  %self = alloca i64, align 8, !dbg !28
  store i64 %0, ptr %self, align 8, !dbg !28
  %pos = alloca i64, align 8, !dbg !28
  store i64 %1, ptr %pos, align 8, !dbg !28
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !30
  %pos1 = load i64, ptr %pos, align 8, !dbg !30, !tbaa !11
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !30
  store i64 %pos1, ptr %field, align 8, !dbg !30
  %call = call i64 @List.new(), !dbg !30
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !30
  store i64 %call, ptr %field2, align 8, !dbg !30
  %call3 = call i64 @List.new(), !dbg !30
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !30
  store i64 %call3, ptr %field4, align 8, !dbg !30
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !30
  ret i64 %struct.i64, !dbg !30
}

define i64 @Parser.skip_type_args(i64 %0) !dbg !31 {
entry:
  %self = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %self, align 8, !dbg !30
  %self1 = load i64, ptr %self, align 8, !dbg !30, !tbaa !11
  %call = call i64 @Parser.check(i64 %self1, i64 69), !dbg !30
  %not.cmp = icmp eq i64 %call, 0, !dbg !30
  %not = zext i1 %not.cmp to i64, !dbg !30
  %cond = trunc i64 %not to i1, !dbg !30
  br i1 %cond, label %then, label %else, !dbg !30

then:                                             ; preds = %entry
  ret i64 0, !dbg !34

else:                                             ; preds = %entry
  br label %merge, !dbg !34

merge:                                            ; preds = %else
  %self2 = load i64, ptr %self, align 8, !dbg !34, !tbaa !11
  %call3 = call i64 @Parser.advance(i64 %self2), !dbg !34
  %steps = alloca i64, align 8, !dbg !35
  store i64 0, ptr %steps, align 8, !dbg !35, !tbaa !11
    #dbg_declare(ptr %steps, !33, !DIExpression(), !36)
  br label %while.cond, !dbg !37

while.cond:                                       ; preds = %merge43, %merge
  %self4 = load i64, ptr %self, align 8, !dbg !37, !tbaa !11
  %call5 = call i64 @Parser.check(i64 %self4, i64 70), !dbg !37
  %not.cmp6 = icmp eq i64 %call5, 0, !dbg !37
  %not7 = zext i1 %not.cmp6 to i64, !dbg !37
  %and.l = trunc i64 %not7 to i1, !dbg !37
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !37

while.body:                                       ; preds = %and.merge
  %steps13 = load i64, ptr %steps, align 8, !dbg !37, !tbaa !11
  %ge = icmp sge i64 %steps13, 256, !dbg !37
  %ge.i64 = zext i1 %ge to i64, !dbg !37
  %cond14 = trunc i64 %ge.i64 to i1, !dbg !37
  br i1 %cond14, label %then15, label %else16, !dbg !37

while.end:                                        ; preds = %then32, %then15, %and.merge
  %self62 = load i64, ptr %self, align 8, !dbg !38, !tbaa !11
  %call63 = call i64 @Parser.expect(i64 %self62, i64 70), !dbg !38
  ret i64 %call63, !dbg !38

and.rhs:                                          ; preds = %while.cond
  %self8 = load i64, ptr %self, align 8, !dbg !37, !tbaa !11
  %call9 = call i64 @Parser.at_end(i64 %self8), !dbg !37
  %not.cmp10 = icmp eq i64 %call9, 0, !dbg !37
  %not11 = zext i1 %not.cmp10 to i64, !dbg !37
  %and.r = trunc i64 %not11 to i1, !dbg !37
  br label %and.merge, !dbg !37

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not11, %and.rhs ], !dbg !37
  %cond12 = trunc i64 %and to i1, !dbg !37
  br i1 %cond12, label %while.body, label %while.end, !dbg !37

then15:                                           ; preds = %while.body
  %self18 = load i64, ptr %self, align 8, !dbg !37, !tbaa !11
  %self19 = load i64, ptr %self, align 8, !dbg !37, !tbaa !11
  %call20 = call i64 @Parser.cur_pos(i64 %self19), !dbg !37
  %call21 = call i64 @Parser.error(i64 %self18, i64 %call20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !37
  br label %while.end, !dbg !39

else16:                                           ; preds = %while.body
  br label %merge17, !dbg !39

merge17:                                          ; preds = %else16, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else16 ], !dbg !39
  %steps22 = load i64, ptr %steps, align 8, !dbg !39, !tbaa !11
  %gt = icmp sgt i64 %steps22, 0, !dbg !39
  %gt.i64 = zext i1 %gt to i64, !dbg !39
  %cond23 = trunc i64 %gt.i64 to i1, !dbg !39
  br i1 %cond23, label %then24, label %else25, !dbg !39

post.break:                                       ; No predecessors!
  br label %merge17, !dbg !39

then24:                                           ; preds = %merge17
  %self27 = load i64, ptr %self, align 8, !dbg !39, !tbaa !11
  %call28 = call i64 @Parser.expect(i64 %self27, i64 59), !dbg !39
  %self29 = load i64, ptr %self, align 8, !dbg !39, !tbaa !11
  %call30 = call i64 @Parser.check(i64 %self29, i64 70), !dbg !39
  %cond31 = trunc i64 %call30 to i1, !dbg !39
  br i1 %cond31, label %then32, label %else33, !dbg !39

else25:                                           ; preds = %merge17
  br label %merge26, !dbg !40

merge26:                                          ; preds = %else25, %merge34
  %ifval37 = phi i64 [ %ifval36, %merge34 ], [ 0, %else25 ], !dbg !40
  %self38 = load i64, ptr %self, align 8, !dbg !40, !tbaa !11
  %call39 = call i64 @Parser.is_type_start_token(i64 %self38), !dbg !40
  %cond40 = trunc i64 %call39 to i1, !dbg !40
  br i1 %cond40, label %then41, label %else42, !dbg !40

then32:                                           ; preds = %then24
  br label %while.end, !dbg !40

else33:                                           ; preds = %then24
  br label %merge34, !dbg !40

merge34:                                          ; preds = %else33, %post.break35
  %ifval36 = phi i64 [ 0, %post.break35 ], [ 0, %else33 ], !dbg !40
  br label %merge26, !dbg !40

post.break35:                                     ; No predecessors!
  br label %merge34, !dbg !40

then41:                                           ; preds = %merge26
  %self44 = load i64, ptr %self, align 8, !dbg !40, !tbaa !11
  %call45 = call i64 @Parser.parse_type(i64 %self44), !dbg !40
  br label %merge43, !dbg !40

else42:                                           ; preds = %merge26
  %self46 = load i64, ptr %self, align 8, !dbg !40, !tbaa !11
  %self47 = load i64, ptr %self, align 8, !dbg !40, !tbaa !11
  %call48 = call i64 @Parser.cur_pos(i64 %self47), !dbg !40
  %call49 = call i64 @Parser.error(i64 %self46, i64 %call48, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !40
  %self50 = load i64, ptr %self, align 8, !dbg !40, !tbaa !11
  %call51 = call i64 @Parser.at_end(i64 %self50), !dbg !40
  %not.cmp52 = icmp eq i64 %call51, 0, !dbg !40
  %not53 = zext i1 %not.cmp52 to i64, !dbg !40
  %cond54 = trunc i64 %not53 to i1, !dbg !40
  br i1 %cond54, label %then55, label %else56, !dbg !40

merge43:                                          ; preds = %merge57, %then41
  %ifval61 = phi i64 [ %call45, %then41 ], [ %ifval60, %merge57 ], !dbg !40
  %cur = load i64, ptr %steps, align 8, !dbg !38
  %addaug = add i64 %cur, 1, !dbg !38
  store i64 %addaug, ptr %steps, align 8, !dbg !38, !tbaa !11
  br label %while.cond, !dbg !38

then55:                                           ; preds = %else42
  %self58 = load i64, ptr %self, align 8, !dbg !40, !tbaa !11
  %call59 = call i64 @Parser.advance(i64 %self58), !dbg !40
  br label %merge57, !dbg !40

else56:                                           ; preds = %else42
  br label %merge57, !dbg !40

merge57:                                          ; preds = %else56, %then55
  %ifval60 = phi i64 [ %call59, %then55 ], [ 0, %else56 ], !dbg !40
  br label %merge43, !dbg !40
}

declare i64 @Parser.check(i64, i64)

declare i64 @Parser.advance(i64)

declare i64 @Parser.at_end(i64)

declare i64 @Parser.error(i64, i64, i64)

declare i64 @Parser.cur_pos(i64)

declare i64 @Parser.expect(i64, i64)

declare i64 @Parser.is_type_start_token(i64)

declare i64 @Parser.parse_type(i64)

define i64 @Parser.parse_decl(i64 %0) !dbg !41 {
entry:
  %self = alloca i64, align 8, !dbg !38
  store i64 %0, ptr %self, align 8, !dbg !38
  %self1 = load i64, ptr %self, align 8, !dbg !55, !tbaa !11
  %call = call i64 @Parser.cur_pos(i64 %self1), !dbg !55
  %start = alloca i64, align 8, !dbg !55
  store i64 %call, ptr %start, align 8, !dbg !55
    #dbg_declare(ptr %start, !43, !DIExpression(), !56)
  %has_annotations = alloca i64, align 8, !dbg !57
  store i64 0, ptr %has_annotations, align 8, !dbg !57, !tbaa !11
    #dbg_declare(ptr %has_annotations, !44, !DIExpression(), !58)
  br label %while.cond, !dbg !59

while.cond:                                       ; preds = %merge18, %entry
  %self2 = load i64, ptr %self, align 8, !dbg !59, !tbaa !11
  %call3 = call i64 @Parser.check(i64 %self2, i64 97), !dbg !59
  %and.l = trunc i64 %call3 to i1, !dbg !59
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !59

while.body:                                       ; preds = %and.merge
  store i64 1, ptr %has_annotations, align 8, !dbg !60, !tbaa !11
  %self6 = load i64, ptr %self, align 8, !dbg !61, !tbaa !11
  %call7 = call i64 @Parser.parse_simple_annotation(i64 %self6), !dbg !61
  %ann = alloca i64, align 8, !dbg !61
  store i64 %call7, ptr %ann, align 8, !dbg !61
    #dbg_declare(ptr %ann, !45, !DIExpression(), !62)
  %call8 = call i64 @str_eq(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !61
  %eq = icmp eq i64 %call8, 1, !dbg !61
  %eq.i64 = zext i1 %eq to i64, !dbg !61
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !61
  br i1 %cond9, label %then, label %else, !dbg !61

while.end:                                        ; preds = %and.merge
  %is_pub = alloca i64, align 8, !dbg !63
  store i64 0, ptr %is_pub, align 8, !dbg !63, !tbaa !11
    #dbg_declare(ptr %is_pub, !46, !DIExpression(), !64)
  %self23 = load i64, ptr %self, align 8, !dbg !63, !tbaa !11
  %call24 = call i64 @Parser.check(i64 %self23, i64 18), !dbg !63
  %cond25 = trunc i64 %call24 to i1, !dbg !63
  br i1 %cond25, label %then26, label %else27, !dbg !63

and.rhs:                                          ; preds = %while.cond
  %self4 = load i64, ptr %self, align 8, !dbg !59, !tbaa !11
  %call5 = call i64 @Parser.at_end(i64 %self4), !dbg !59
  %not.cmp = icmp eq i64 %call5, 0, !dbg !59
  %not = zext i1 %not.cmp to i64, !dbg !59
  %and.r = trunc i64 %not to i1, !dbg !59
  br label %and.merge, !dbg !59

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not, %and.rhs ], !dbg !59
  %cond = trunc i64 %and to i1, !dbg !59
  br i1 %cond, label %while.body, label %while.end, !dbg !59

then:                                             ; preds = %while.body
  %self10 = load i64, ptr %self, align 8, !dbg !65, !tbaa !11
  %call11 = call i64 @Parser.parse_feature_decl(i64 %self10, i64 %call), !dbg !65
  %shl = shl i64 %call11, 8, !dbg !65
  %enum = or i64 %shl, 13, !dbg !65
  ret i64 %enum, !dbg !65

else:                                             ; preds = %while.body
  br label %merge, !dbg !65

merge:                                            ; preds = %else
  %call12 = call i64 @str_eq(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !65
  %eq13 = icmp eq i64 %call12, 0, !dbg !65
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !65
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !65
  br i1 %cond15, label %then16, label %else17, !dbg !65

then16:                                           ; preds = %merge
  %self19 = load i64, ptr %self, align 8, !dbg !65, !tbaa !11
  %s.ptr = inttoptr i64 %self19 to ptr, !dbg !65
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !65
  %pending_annotations = load i64, ptr %field, align 8, !dbg !65
  %call20 = call i64 @List.push(i64 %pending_annotations, i64 %call7), !dbg !65
  br label %merge18, !dbg !65

else17:                                           ; preds = %merge
  br label %merge18, !dbg !65

merge18:                                          ; preds = %else17, %then16
  %ifval = phi i64 [ %call20, %then16 ], [ 0, %else17 ], !dbg !65
  %self21 = load i64, ptr %self, align 8, !dbg !65, !tbaa !11
  %call22 = call i64 @Parser.skip_newlines(i64 %self21), !dbg !65
  br label %while.cond, !dbg !65

then26:                                           ; preds = %while.end
  store i64 1, ptr %is_pub, align 8, !dbg !66, !tbaa !11
  %self29 = load i64, ptr %self, align 8, !dbg !66, !tbaa !11
  %call30 = call i64 @Parser.advance(i64 %self29), !dbg !66
  br label %merge28, !dbg !66

else27:                                           ; preds = %while.end
  br label %merge28, !dbg !66

merge28:                                          ; preds = %else27, %then26
  %ifval31 = phi i64 [ %call30, %then26 ], [ 0, %else27 ], !dbg !66
  %effect = alloca i64, align 8, !dbg !67
  %etag = call i64 @Option.None(), !dbg !67
  store i64 %etag, ptr %effect, align 8, !dbg !67, !tbaa !11
    #dbg_declare(ptr %effect, !47, !DIExpression(), !68)
  %self32 = load i64, ptr %self, align 8, !dbg !67, !tbaa !11
  %call33 = call i64 @Parser.is_effect_ident(i64 %self32), !dbg !67
  %and.l34 = trunc i64 %call33 to i1, !dbg !67
  br i1 %and.l34, label %and.rhs35, label %and.merge36, !dbg !67

and.rhs35:                                        ; preds = %merge28
  %self37 = load i64, ptr %self, align 8, !dbg !67, !tbaa !11
  %call38 = call i64 @Parser.peek_kind(i64 %self37), !dbg !67
  %eq39 = icmp eq i64 %call38, 10, !dbg !67
  %eq.i6440 = zext i1 %eq39 to i64, !dbg !67
  %and.r41 = trunc i64 %eq.i6440 to i1, !dbg !67
  br label %and.merge36, !dbg !67

and.merge36:                                      ; preds = %and.rhs35, %merge28
  %and42 = phi i64 [ 0, %merge28 ], [ %eq.i6440, %and.rhs35 ], !dbg !67
  %cond43 = trunc i64 %and42 to i1, !dbg !67
  br i1 %cond43, label %then44, label %else45, !dbg !67

then44:                                           ; preds = %and.merge36
  %tag = call i64 @Option.Some(), !dbg !69
  %self47 = load i64, ptr %self, align 8, !dbg !69, !tbaa !11
  %call48 = call i64 @Parser.advance_lexeme(i64 %self47), !dbg !69
  %shl49 = shl i64 %call48, 8, !dbg !69
  %enum50 = or i64 %shl49, %tag, !dbg !69
  store i64 %enum50, ptr %effect, align 8, !dbg !69, !tbaa !11
  br label %merge46, !dbg !69

else45:                                           ; preds = %and.merge36
  br label %merge46, !dbg !69

merge46:                                          ; preds = %else45, %then44
  %ifval51 = phi i64 [ %enum50, %then44 ], [ 0, %else45 ], !dbg !69
  %self52 = load i64, ptr %self, align 8, !dbg !69, !tbaa !11
  %call53 = call i64 @Parser.check(i64 %self52, i64 10), !dbg !69
  %cond54 = trunc i64 %call53 to i1, !dbg !69
  br i1 %cond54, label %then55, label %else56, !dbg !69

then55:                                           ; preds = %merge46
  %self58 = load i64, ptr %self, align 8, !dbg !70, !tbaa !11
  %is_pub59 = load i64, ptr %is_pub, align 8, !dbg !70, !tbaa !11
  %effect60 = load i64, ptr %effect, align 8, !dbg !70, !tbaa !11
  %call61 = call i64 @Parser.parse_fn_decl(i64 %self58, i64 %is_pub59, i64 %effect60), !dbg !70
  %shl62 = shl i64 %call61, 8, !dbg !70
  %enum63 = or i64 %shl62, 0, !dbg !70
  ret i64 %enum63, !dbg !70

else56:                                           ; preds = %merge46
  %self64 = load i64, ptr %self, align 8, !dbg !70, !tbaa !11
  %call65 = call i64 @Parser.check(i64 %self64, i64 13), !dbg !70
  %cond66 = trunc i64 %call65 to i1, !dbg !70
  br i1 %cond66, label %then67, label %else68, !dbg !70

merge57:                                          ; preds = %merge69
  %call416 = call i64 @List.new(), !dbg !71
  %self417 = load i64, ptr %self, align 8, !dbg !71, !tbaa !11
  %s.ptr418 = inttoptr i64 %self417 to ptr, !dbg !71
  %field419 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr418, i32 0, i32 7, !dbg !71
  store i64 %call416, ptr %field419, align 8, !dbg !71
  %self420 = load i64, ptr %self, align 8, !dbg !71, !tbaa !11
  %self421 = load i64, ptr %self, align 8, !dbg !71, !tbaa !11
  %call422 = call i64 @Parser.cur_pos(i64 %self421), !dbg !71
  %self423 = load i64, ptr %self, align 8, !dbg !71, !tbaa !11
  %call424 = call i64 @Parser.cur_kind(i64 %self423), !dbg !71
  %call425 = call i64 @token_name(i64 %call424), !dbg !71
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 %call425), !dbg !71
  %call426 = call i64 @Parser.error(i64 %self420, i64 %call422, i64 %concat), !dbg !71
  %self427 = load i64, ptr %self, align 8, !dbg !71, !tbaa !11
  %call428 = call i64 @Parser.at_end(i64 %self427), !dbg !71
  %not.cmp429 = icmp eq i64 %call428, 0, !dbg !71
  %not430 = zext i1 %not.cmp429 to i64, !dbg !71
  %cond431 = trunc i64 %not430 to i1, !dbg !71
  br i1 %cond431, label %then432, label %else433, !dbg !71

then67:                                           ; preds = %else56
  %is_packed = alloca i64, align 8, !dbg !72
  store i64 0, ptr %is_packed, align 8, !dbg !72, !tbaa !11
    #dbg_declare(ptr %is_packed, !48, !DIExpression(), !73)
  %endianness = alloca i64, align 8, !dbg !74
  store i64 0, ptr %endianness, align 8, !dbg !74, !tbaa !11
    #dbg_declare(ptr %endianness, !49, !DIExpression(), !75)
  %alignment = alloca i64, align 8, !dbg !76
  store i64 0, ptr %alignment, align 8, !dbg !76, !tbaa !11
    #dbg_declare(ptr %alignment, !50, !DIExpression(), !77)
  %size_assert = alloca i64, align 8, !dbg !78
  store i64 0, ptr %size_assert, align 8, !dbg !78, !tbaa !11
    #dbg_declare(ptr %size_assert, !51, !DIExpression(), !79)
  %has_annotations70 = load i64, ptr %has_annotations, align 8, !dbg !78, !tbaa !11
  %cond71 = trunc i64 %has_annotations70 to i1, !dbg !78
  br i1 %cond71, label %then72, label %else73, !dbg !78

else68:                                           ; preds = %else56
  %self200 = load i64, ptr %self, align 8, !dbg !80, !tbaa !11
  %call201 = call i64 @Parser.check(i64 %self200, i64 14), !dbg !80
  %cond202 = trunc i64 %call201 to i1, !dbg !80
  br i1 %cond202, label %then203, label %else204, !dbg !80

merge69:                                          ; preds = %merge205
  br label %merge57, !dbg !81

then72:                                           ; preds = %then67
  %ai = alloca i64, align 8, !dbg !82
  store i64 0, ptr %ai, align 8, !dbg !82, !tbaa !11
    #dbg_declare(ptr %ai, !52, !DIExpression(), !83)
  %self75 = load i64, ptr %self, align 8, !dbg !84, !tbaa !11
  %s.ptr76 = inttoptr i64 %self75 to ptr, !dbg !84
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 7, !dbg !84
  %pending_annotations78 = load i64, ptr %field77, align 8, !dbg !84
  %call79 = call i64 @List.len(i64 %pending_annotations78), !dbg !84
  %ann_count = alloca i64, align 8, !dbg !84
  store i64 %call79, ptr %ann_count, align 8, !dbg !84
    #dbg_declare(ptr %ann_count, !53, !DIExpression(), !85)
  br label %while.cond80, !dbg !86

else73:                                           ; preds = %then67
  br label %merge74, !dbg !87

merge74:                                          ; preds = %else73, %while.end82
  %ifval182 = phi i64 [ 0, %while.end82 ], [ 0, %else73 ], !dbg !87
  %self183 = load i64, ptr %self, align 8, !dbg !88, !tbaa !11
  %s.ptr184 = inttoptr i64 %self183 to ptr, !dbg !88
  %field185 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr184, i32 0, i32 7, !dbg !88
  %pending_annotations186 = load i64, ptr %field185, align 8, !dbg !88
  %struct_annotations = alloca i64, align 8, !dbg !88
  store i64 %pending_annotations186, ptr %struct_annotations, align 8, !dbg !88
    #dbg_declare(ptr %struct_annotations, !54, !DIExpression(), !89)
  %call187 = call i64 @List.new(), !dbg !90
  %self188 = load i64, ptr %self, align 8, !dbg !90, !tbaa !11
  %s.ptr189 = inttoptr i64 %self188 to ptr, !dbg !90
  %field190 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr189, i32 0, i32 7, !dbg !90
  store i64 %call187, ptr %field190, align 8, !dbg !90
  %self191 = load i64, ptr %self, align 8, !dbg !80, !tbaa !11
  %is_pub192 = load i64, ptr %is_pub, align 8, !dbg !80, !tbaa !11
  %is_packed193 = load i64, ptr %is_packed, align 8, !dbg !80, !tbaa !11
  %endianness194 = load i64, ptr %endianness, align 8, !dbg !80, !tbaa !11
  %alignment195 = load i64, ptr %alignment, align 8, !dbg !80, !tbaa !11
  %size_assert196 = load i64, ptr %size_assert, align 8, !dbg !80, !tbaa !11
  %call197 = call i64 @Parser.parse_struct_decl_full(i64 %self191, i64 %is_pub192, i64 %is_packed193, i64 %endianness194, i64 %alignment195, i64 %size_assert196, i64 %pending_annotations186), !dbg !80
  %shl198 = shl i64 %call197, 8, !dbg !80
  %enum199 = or i64 %shl198, 1, !dbg !80
  ret i64 %enum199, !dbg !80

while.cond80:                                     ; preds = %merge172, %then72
  %ai83 = load i64, ptr %ai, align 8, !dbg !86, !tbaa !11
  %lt = icmp slt i64 %ai83, %call79, !dbg !86
  %lt.i64 = zext i1 %lt to i64, !dbg !86
  %cond84 = trunc i64 %lt.i64 to i1, !dbg !86
  br i1 %cond84, label %while.body81, label %while.end82, !dbg !86

while.body81:                                     ; preds = %while.cond80
  %self85 = load i64, ptr %self, align 8, !dbg !86, !tbaa !11
  %s.ptr86 = inttoptr i64 %self85 to ptr, !dbg !86
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr86, i32 0, i32 7, !dbg !86
  %pending_annotations88 = load i64, ptr %field87, align 8, !dbg !86
  %ai89 = load i64, ptr %ai, align 8, !dbg !86, !tbaa !11
  %idx = call i64 @List.__index(i64 %pending_annotations88, i64 %ai89), !dbg !86
  %call90 = call i64 @str_eq(i64 %idx, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !86
  %eq91 = icmp eq i64 %call90, 1, !dbg !86
  %eq.i6492 = zext i1 %eq91 to i64, !dbg !86
  %cond93 = trunc i64 %eq.i6492 to i1, !dbg !86
  br i1 %cond93, label %then94, label %else95, !dbg !86

while.end82:                                      ; preds = %while.cond80
  br label %merge74, !dbg !87

then94:                                           ; preds = %while.body81
  store i64 1, ptr %is_packed, align 8, !dbg !91, !tbaa !11
  br label %merge96, !dbg !91

else95:                                           ; preds = %while.body81
  br label %merge96, !dbg !91

merge96:                                          ; preds = %else95, %then94
  %ifval97 = phi i64 [ 1, %then94 ], [ 0, %else95 ], !dbg !91
  %self98 = load i64, ptr %self, align 8, !dbg !91, !tbaa !11
  %s.ptr99 = inttoptr i64 %self98 to ptr, !dbg !91
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr99, i32 0, i32 7, !dbg !91
  %pending_annotations101 = load i64, ptr %field100, align 8, !dbg !91
  %ai102 = load i64, ptr %ai, align 8, !dbg !91, !tbaa !11
  %idx103 = call i64 @List.__index(i64 %pending_annotations101, i64 %ai102), !dbg !91
  %call104 = call i64 @str_eq(i64 %idx103, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !91
  %eq105 = icmp eq i64 %call104, 1, !dbg !91
  %eq.i64106 = zext i1 %eq105 to i64, !dbg !91
  %cond107 = trunc i64 %eq.i64106 to i1, !dbg !91
  br i1 %cond107, label %then108, label %else109, !dbg !91

then108:                                          ; preds = %merge96
  store i64 1, ptr %endianness, align 8, !dbg !92, !tbaa !11
  br label %merge110, !dbg !92

else109:                                          ; preds = %merge96
  br label %merge110, !dbg !92

merge110:                                         ; preds = %else109, %then108
  %ifval111 = phi i64 [ 1, %then108 ], [ 0, %else109 ], !dbg !92
  %self112 = load i64, ptr %self, align 8, !dbg !92, !tbaa !11
  %s.ptr113 = inttoptr i64 %self112 to ptr, !dbg !92
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr113, i32 0, i32 7, !dbg !92
  %pending_annotations115 = load i64, ptr %field114, align 8, !dbg !92
  %ai116 = load i64, ptr %ai, align 8, !dbg !92, !tbaa !11
  %idx117 = call i64 @List.__index(i64 %pending_annotations115, i64 %ai116), !dbg !92
  %call118 = call i64 @str_eq(i64 %idx117, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !92
  %eq119 = icmp eq i64 %call118, 1, !dbg !92
  %eq.i64120 = zext i1 %eq119 to i64, !dbg !92
  %cond121 = trunc i64 %eq.i64120 to i1, !dbg !92
  br i1 %cond121, label %then122, label %else123, !dbg !92

then122:                                          ; preds = %merge110
  store i64 2, ptr %endianness, align 8, !dbg !93, !tbaa !11
  br label %merge124, !dbg !93

else123:                                          ; preds = %merge110
  br label %merge124, !dbg !93

merge124:                                         ; preds = %else123, %then122
  %ifval125 = phi i64 [ 2, %then122 ], [ 0, %else123 ], !dbg !93
  %self126 = load i64, ptr %self, align 8, !dbg !93, !tbaa !11
  %s.ptr127 = inttoptr i64 %self126 to ptr, !dbg !93
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr127, i32 0, i32 7, !dbg !93
  %pending_annotations129 = load i64, ptr %field128, align 8, !dbg !93
  %ai130 = load i64, ptr %ai, align 8, !dbg !93, !tbaa !11
  %idx131 = call i64 @List.__index(i64 %pending_annotations129, i64 %ai130), !dbg !93
  %call132 = call i64 @str_eq(i64 %idx131, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !93
  %eq133 = icmp eq i64 %call132, 1, !dbg !93
  %eq.i64134 = zext i1 %eq133 to i64, !dbg !93
  %cond135 = trunc i64 %eq.i64134 to i1, !dbg !93
  br i1 %cond135, label %then136, label %else137, !dbg !93

then136:                                          ; preds = %merge124
  store i64 0, ptr %endianness, align 8, !dbg !94, !tbaa !11
  br label %merge138, !dbg !94

else137:                                          ; preds = %merge124
  br label %merge138, !dbg !94

merge138:                                         ; preds = %else137, %then136
  %ifval139 = phi i64 [ 0, %then136 ], [ 0, %else137 ], !dbg !94
  %self140 = load i64, ptr %self, align 8, !dbg !94, !tbaa !11
  %self141 = load i64, ptr %self, align 8, !dbg !94, !tbaa !11
  %s.ptr142 = inttoptr i64 %self141 to ptr, !dbg !94
  %field143 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr142, i32 0, i32 7, !dbg !94
  %pending_annotations144 = load i64, ptr %field143, align 8, !dbg !94
  %ai145 = load i64, ptr %ai, align 8, !dbg !94, !tbaa !11
  %idx146 = call i64 @List.__index(i64 %pending_annotations144, i64 %ai145), !dbg !94
  %call147 = call i64 @Parser.annotation_starts_with(i64 %self140, i64 %idx146, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !94
  %cond148 = trunc i64 %call147 to i1, !dbg !94
  br i1 %cond148, label %then149, label %else150, !dbg !94

then149:                                          ; preds = %merge138
  %self152 = load i64, ptr %self, align 8, !dbg !95, !tbaa !11
  %self153 = load i64, ptr %self, align 8, !dbg !95, !tbaa !11
  %s.ptr154 = inttoptr i64 %self153 to ptr, !dbg !95
  %field155 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr154, i32 0, i32 7, !dbg !95
  %pending_annotations156 = load i64, ptr %field155, align 8, !dbg !95
  %ai157 = load i64, ptr %ai, align 8, !dbg !95, !tbaa !11
  %idx158 = call i64 @List.__index(i64 %pending_annotations156, i64 %ai157), !dbg !95
  %call159 = call i64 @Parser.extract_annotation_int(i64 %self152, i64 %idx158, i64 6), !dbg !95
  store i64 %call159, ptr %alignment, align 8, !dbg !95, !tbaa !11
  br label %merge151, !dbg !95

else150:                                          ; preds = %merge138
  br label %merge151, !dbg !95

merge151:                                         ; preds = %else150, %then149
  %ifval160 = phi i64 [ %call159, %then149 ], [ 0, %else150 ], !dbg !95
  %self161 = load i64, ptr %self, align 8, !dbg !95, !tbaa !11
  %self162 = load i64, ptr %self, align 8, !dbg !95, !tbaa !11
  %s.ptr163 = inttoptr i64 %self162 to ptr, !dbg !95
  %field164 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr163, i32 0, i32 7, !dbg !95
  %pending_annotations165 = load i64, ptr %field164, align 8, !dbg !95
  %ai166 = load i64, ptr %ai, align 8, !dbg !95, !tbaa !11
  %idx167 = call i64 @List.__index(i64 %pending_annotations165, i64 %ai166), !dbg !95
  %call168 = call i64 @Parser.annotation_starts_with(i64 %self161, i64 %idx167, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !95
  %cond169 = trunc i64 %call168 to i1, !dbg !95
  br i1 %cond169, label %then170, label %else171, !dbg !95

then170:                                          ; preds = %merge151
  %self173 = load i64, ptr %self, align 8, !dbg !96, !tbaa !11
  %self174 = load i64, ptr %self, align 8, !dbg !96, !tbaa !11
  %s.ptr175 = inttoptr i64 %self174 to ptr, !dbg !96
  %field176 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr175, i32 0, i32 7, !dbg !96
  %pending_annotations177 = load i64, ptr %field176, align 8, !dbg !96
  %ai178 = load i64, ptr %ai, align 8, !dbg !96, !tbaa !11
  %idx179 = call i64 @List.__index(i64 %pending_annotations177, i64 %ai178), !dbg !96
  %call180 = call i64 @Parser.extract_annotation_int(i64 %self173, i64 %idx179, i64 5), !dbg !96
  store i64 %call180, ptr %size_assert, align 8, !dbg !96, !tbaa !11
  br label %merge172, !dbg !96

else171:                                          ; preds = %merge151
  br label %merge172, !dbg !96

merge172:                                         ; preds = %else171, %then170
  %ifval181 = phi i64 [ %call180, %then170 ], [ 0, %else171 ], !dbg !96
  %cur = load i64, ptr %ai, align 8, !dbg !87
  %addaug = add i64 %cur, 1, !dbg !87
  store i64 %addaug, ptr %ai, align 8, !dbg !87, !tbaa !11
  br label %while.cond80, !dbg !87

then203:                                          ; preds = %else68
  %has_annotations206 = load i64, ptr %has_annotations, align 8, !dbg !80, !tbaa !11
  %cond207 = trunc i64 %has_annotations206 to i1, !dbg !80
  br i1 %cond207, label %then208, label %else209, !dbg !80

else204:                                          ; preds = %else68
  %self219 = load i64, ptr %self, align 8, !dbg !97, !tbaa !11
  %call220 = call i64 @Parser.check(i64 %self219, i64 15), !dbg !97
  %cond221 = trunc i64 %call220 to i1, !dbg !97
  br i1 %cond221, label %then222, label %else223, !dbg !97

merge205:                                         ; preds = %merge224
  br label %merge69, !dbg !81

then208:                                          ; preds = %then203
  %self211 = load i64, ptr %self, align 8, !dbg !80, !tbaa !11
  %call212 = call i64 @Parser.warn_unsupported_annotations(i64 %self211, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !80
  br label %merge210, !dbg !80

else209:                                          ; preds = %then203
  br label %merge210, !dbg !80

merge210:                                         ; preds = %else209, %then208
  %ifval213 = phi i64 [ %call212, %then208 ], [ 0, %else209 ], !dbg !80
  %self214 = load i64, ptr %self, align 8, !dbg !97, !tbaa !11
  %is_pub215 = load i64, ptr %is_pub, align 8, !dbg !97, !tbaa !11
  %call216 = call i64 @Parser.parse_enum_decl(i64 %self214, i64 %is_pub215), !dbg !97
  %shl217 = shl i64 %call216, 8, !dbg !97
  %enum218 = or i64 %shl217, 2, !dbg !97
  ret i64 %enum218, !dbg !97

then222:                                          ; preds = %else204
  %has_annotations225 = load i64, ptr %has_annotations, align 8, !dbg !97, !tbaa !11
  %cond226 = trunc i64 %has_annotations225 to i1, !dbg !97
  br i1 %cond226, label %then227, label %else228, !dbg !97

else223:                                          ; preds = %else204
  %self238 = load i64, ptr %self, align 8, !dbg !98, !tbaa !11
  %call239 = call i64 @Parser.check(i64 %self238, i64 16), !dbg !98
  %cond240 = trunc i64 %call239 to i1, !dbg !98
  br i1 %cond240, label %then241, label %else242, !dbg !98

merge224:                                         ; preds = %merge243
  br label %merge205, !dbg !81

then227:                                          ; preds = %then222
  %self230 = load i64, ptr %self, align 8, !dbg !97, !tbaa !11
  %call231 = call i64 @Parser.warn_unsupported_annotations(i64 %self230, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !97
  br label %merge229, !dbg !97

else228:                                          ; preds = %then222
  br label %merge229, !dbg !97

merge229:                                         ; preds = %else228, %then227
  %ifval232 = phi i64 [ %call231, %then227 ], [ 0, %else228 ], !dbg !97
  %self233 = load i64, ptr %self, align 8, !dbg !98, !tbaa !11
  %is_pub234 = load i64, ptr %is_pub, align 8, !dbg !98, !tbaa !11
  %call235 = call i64 @Parser.parse_bitfield_decl(i64 %self233, i64 %is_pub234), !dbg !98
  %shl236 = shl i64 %call235, 8, !dbg !98
  %enum237 = or i64 %shl236, 3, !dbg !98
  ret i64 %enum237, !dbg !98

then241:                                          ; preds = %else223
  %has_annotations244 = load i64, ptr %has_annotations, align 8, !dbg !98, !tbaa !11
  %cond245 = trunc i64 %has_annotations244 to i1, !dbg !98
  br i1 %cond245, label %then246, label %else247, !dbg !98

else242:                                          ; preds = %else223
  %self257 = load i64, ptr %self, align 8, !dbg !99, !tbaa !11
  %call258 = call i64 @Parser.check(i64 %self257, i64 17), !dbg !99
  %cond259 = trunc i64 %call258 to i1, !dbg !99
  br i1 %cond259, label %then260, label %else261, !dbg !99

merge243:                                         ; preds = %merge262
  br label %merge224, !dbg !81

then246:                                          ; preds = %then241
  %self249 = load i64, ptr %self, align 8, !dbg !98, !tbaa !11
  %call250 = call i64 @Parser.warn_unsupported_annotations(i64 %self249, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !98
  br label %merge248, !dbg !98

else247:                                          ; preds = %then241
  br label %merge248, !dbg !98

merge248:                                         ; preds = %else247, %then246
  %ifval251 = phi i64 [ %call250, %then246 ], [ 0, %else247 ], !dbg !98
  %self252 = load i64, ptr %self, align 8, !dbg !99, !tbaa !11
  %is_pub253 = load i64, ptr %is_pub, align 8, !dbg !99, !tbaa !11
  %call254 = call i64 @Parser.parse_register_decl(i64 %self252, i64 %is_pub253), !dbg !99
  %shl255 = shl i64 %call254, 8, !dbg !99
  %enum256 = or i64 %shl255, 4, !dbg !99
  ret i64 %enum256, !dbg !99

then260:                                          ; preds = %else242
  %has_annotations263 = load i64, ptr %has_annotations, align 8, !dbg !99, !tbaa !11
  %cond264 = trunc i64 %has_annotations263 to i1, !dbg !99
  br i1 %cond264, label %then265, label %else266, !dbg !99

else261:                                          ; preds = %else242
  %self276 = load i64, ptr %self, align 8, !dbg !100, !tbaa !11
  %call277 = call i64 @Parser.check(i64 %self276, i64 37), !dbg !100
  %cond278 = trunc i64 %call277 to i1, !dbg !100
  br i1 %cond278, label %then279, label %else280, !dbg !100

merge262:                                         ; preds = %merge281
  br label %merge243, !dbg !81

then265:                                          ; preds = %then260
  %self268 = load i64, ptr %self, align 8, !dbg !99, !tbaa !11
  %call269 = call i64 @Parser.warn_unsupported_annotations(i64 %self268, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !99
  br label %merge267, !dbg !99

else266:                                          ; preds = %then260
  br label %merge267, !dbg !99

merge267:                                         ; preds = %else266, %then265
  %ifval270 = phi i64 [ %call269, %then265 ], [ 0, %else266 ], !dbg !99
  %self271 = load i64, ptr %self, align 8, !dbg !100, !tbaa !11
  %is_pub272 = load i64, ptr %is_pub, align 8, !dbg !100, !tbaa !11
  %call273 = call i64 @Parser.parse_periph_decl(i64 %self271, i64 %is_pub272), !dbg !100
  %shl274 = shl i64 %call273, 8, !dbg !100
  %enum275 = or i64 %shl274, 5, !dbg !100
  ret i64 %enum275, !dbg !100

then279:                                          ; preds = %else261
  %has_annotations282 = load i64, ptr %has_annotations, align 8, !dbg !100, !tbaa !11
  %cond283 = trunc i64 %has_annotations282 to i1, !dbg !100
  br i1 %cond283, label %then284, label %else285, !dbg !100

else280:                                          ; preds = %else261
  %self294 = load i64, ptr %self, align 8, !dbg !101, !tbaa !11
  %call295 = call i64 @Parser.check(i64 %self294, i64 43), !dbg !101
  %cond296 = trunc i64 %call295 to i1, !dbg !101
  br i1 %cond296, label %then297, label %else298, !dbg !101

merge281:                                         ; preds = %merge299
  br label %merge262, !dbg !81

then284:                                          ; preds = %then279
  %self287 = load i64, ptr %self, align 8, !dbg !100, !tbaa !11
  %call288 = call i64 @Parser.warn_unsupported_annotations(i64 %self287, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !100
  br label %merge286, !dbg !100

else285:                                          ; preds = %then279
  br label %merge286, !dbg !100

merge286:                                         ; preds = %else285, %then284
  %ifval289 = phi i64 [ %call288, %then284 ], [ 0, %else285 ], !dbg !100
  %self290 = load i64, ptr %self, align 8, !dbg !101, !tbaa !11
  %call291 = call i64 @Parser.parse_impl_decl(i64 %self290), !dbg !101
  %shl292 = shl i64 %call291, 8, !dbg !101
  %enum293 = or i64 %shl292, 6, !dbg !101
  ret i64 %enum293, !dbg !101

then297:                                          ; preds = %else280
  %has_annotations300 = load i64, ptr %has_annotations, align 8, !dbg !101, !tbaa !11
  %cond301 = trunc i64 %has_annotations300 to i1, !dbg !101
  br i1 %cond301, label %then302, label %else303, !dbg !101

else298:                                          ; preds = %else280
  %self313 = load i64, ptr %self, align 8, !dbg !102, !tbaa !11
  %call314 = call i64 @Parser.check(i64 %self313, i64 29), !dbg !102
  %cond315 = trunc i64 %call314 to i1, !dbg !102
  br i1 %cond315, label %then316, label %else317, !dbg !102

merge299:                                         ; preds = %merge318
  br label %merge281, !dbg !81

then302:                                          ; preds = %then297
  %self305 = load i64, ptr %self, align 8, !dbg !101, !tbaa !11
  %call306 = call i64 @Parser.warn_unsupported_annotations(i64 %self305, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !101
  br label %merge304, !dbg !101

else303:                                          ; preds = %then297
  br label %merge304, !dbg !101

merge304:                                         ; preds = %else303, %then302
  %ifval307 = phi i64 [ %call306, %then302 ], [ 0, %else303 ], !dbg !101
  %self308 = load i64, ptr %self, align 8, !dbg !102, !tbaa !11
  %is_pub309 = load i64, ptr %is_pub, align 8, !dbg !102, !tbaa !11
  %call310 = call i64 @Parser.parse_trait_decl(i64 %self308, i64 %is_pub309), !dbg !102
  %shl311 = shl i64 %call310, 8, !dbg !102
  %enum312 = or i64 %shl311, 7, !dbg !102
  ret i64 %enum312, !dbg !102

then316:                                          ; preds = %else298
  %has_annotations319 = load i64, ptr %has_annotations, align 8, !dbg !102, !tbaa !11
  %cond320 = trunc i64 %has_annotations319 to i1, !dbg !102
  br i1 %cond320, label %then321, label %else322, !dbg !102

else317:                                          ; preds = %else298
  %self331 = load i64, ptr %self, align 8, !dbg !103, !tbaa !11
  %call332 = call i64 @Parser.check(i64 %self331, i64 42), !dbg !103
  %cond333 = trunc i64 %call332 to i1, !dbg !103
  br i1 %cond333, label %then334, label %else335, !dbg !103

merge318:                                         ; preds = %merge336
  br label %merge299, !dbg !81

then321:                                          ; preds = %then316
  %self324 = load i64, ptr %self, align 8, !dbg !102, !tbaa !11
  %call325 = call i64 @Parser.warn_unsupported_annotations(i64 %self324, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !102
  br label %merge323, !dbg !102

else322:                                          ; preds = %then316
  br label %merge323, !dbg !102

merge323:                                         ; preds = %else322, %then321
  %ifval326 = phi i64 [ %call325, %then321 ], [ 0, %else322 ], !dbg !102
  %self327 = load i64, ptr %self, align 8, !dbg !103, !tbaa !11
  %call328 = call i64 @Parser.parse_use_decl(i64 %self327), !dbg !103
  %shl329 = shl i64 %call328, 8, !dbg !103
  %enum330 = or i64 %shl329, 8, !dbg !103
  ret i64 %enum330, !dbg !103

then334:                                          ; preds = %else317
  %has_annotations337 = load i64, ptr %has_annotations, align 8, !dbg !103, !tbaa !11
  %cond338 = trunc i64 %has_annotations337 to i1, !dbg !103
  br i1 %cond338, label %then339, label %else340, !dbg !103

else335:                                          ; preds = %else317
  %self349 = load i64, ptr %self, align 8, !dbg !104, !tbaa !11
  %call350 = call i64 @Parser.check(i64 %self349, i64 44), !dbg !104
  %cond351 = trunc i64 %call350 to i1, !dbg !104
  br i1 %cond351, label %then352, label %else353, !dbg !104

merge336:                                         ; preds = %merge354
  br label %merge318, !dbg !81

then339:                                          ; preds = %then334
  %self342 = load i64, ptr %self, align 8, !dbg !103, !tbaa !11
  %call343 = call i64 @Parser.warn_unsupported_annotations(i64 %self342, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !103
  br label %merge341, !dbg !103

else340:                                          ; preds = %then334
  br label %merge341, !dbg !103

merge341:                                         ; preds = %else340, %then339
  %ifval344 = phi i64 [ %call343, %then339 ], [ 0, %else340 ], !dbg !103
  %self345 = load i64, ptr %self, align 8, !dbg !104, !tbaa !11
  %call346 = call i64 @Parser.parse_test_decl(i64 %self345), !dbg !104
  %shl347 = shl i64 %call346, 8, !dbg !104
  %enum348 = or i64 %shl347, 9, !dbg !104
  ret i64 %enum348, !dbg !104

then352:                                          ; preds = %else335
  %has_annotations355 = load i64, ptr %has_annotations, align 8, !dbg !104, !tbaa !11
  %cond356 = trunc i64 %has_annotations355 to i1, !dbg !104
  br i1 %cond356, label %then357, label %else358, !dbg !104

else353:                                          ; preds = %else335
  %self368 = load i64, ptr %self, align 8, !dbg !105, !tbaa !11
  %call369 = call i64 @Parser.check(i64 %self368, i64 11), !dbg !105
  %cond370 = trunc i64 %call369 to i1, !dbg !105
  br i1 %cond370, label %then371, label %else372, !dbg !105

merge354:                                         ; preds = %merge373
  br label %merge336, !dbg !81

then357:                                          ; preds = %then352
  %self360 = load i64, ptr %self, align 8, !dbg !104, !tbaa !11
  %call361 = call i64 @Parser.warn_unsupported_annotations(i64 %self360, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !104
  br label %merge359, !dbg !104

else358:                                          ; preds = %then352
  br label %merge359, !dbg !104

merge359:                                         ; preds = %else358, %then357
  %ifval362 = phi i64 [ %call361, %then357 ], [ 0, %else358 ], !dbg !104
  %self363 = load i64, ptr %self, align 8, !dbg !105, !tbaa !11
  %is_pub364 = load i64, ptr %is_pub, align 8, !dbg !105, !tbaa !11
  %call365 = call i64 @Parser.parse_type_alias(i64 %self363, i64 %is_pub364), !dbg !105
  %shl366 = shl i64 %call365, 8, !dbg !105
  %enum367 = or i64 %shl366, 10, !dbg !105
  ret i64 %enum367, !dbg !105

then371:                                          ; preds = %else353
  %has_annotations374 = load i64, ptr %has_annotations, align 8, !dbg !105, !tbaa !11
  %cond375 = trunc i64 %has_annotations374 to i1, !dbg !105
  br i1 %cond375, label %then376, label %else377, !dbg !105

else372:                                          ; preds = %else353
  %self387 = load i64, ptr %self, align 8, !dbg !106, !tbaa !11
  %call388 = call i64 @Parser.check(i64 %self387, i64 12), !dbg !106
  %cond389 = trunc i64 %call388 to i1, !dbg !106
  br i1 %cond389, label %then390, label %else391, !dbg !106

merge373:                                         ; preds = %merge392
  br label %merge354, !dbg !81

then376:                                          ; preds = %then371
  %self379 = load i64, ptr %self, align 8, !dbg !105, !tbaa !11
  %call380 = call i64 @Parser.warn_unsupported_annotations(i64 %self379, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !105
  br label %merge378, !dbg !105

else377:                                          ; preds = %then371
  br label %merge378, !dbg !105

merge378:                                         ; preds = %else377, %then376
  %ifval381 = phi i64 [ %call380, %then376 ], [ 0, %else377 ], !dbg !105
  %self382 = load i64, ptr %self, align 8, !dbg !106, !tbaa !11
  %is_pub383 = load i64, ptr %is_pub, align 8, !dbg !106, !tbaa !11
  %call384 = call i64 @Parser.parse_module_const(i64 %self382, i64 %is_pub383), !dbg !106
  %shl385 = shl i64 %call384, 8, !dbg !106
  %enum386 = or i64 %shl385, 11, !dbg !106
  ret i64 %enum386, !dbg !106

then390:                                          ; preds = %else372
  %has_annotations393 = load i64, ptr %has_annotations, align 8, !dbg !106, !tbaa !11
  %cond394 = trunc i64 %has_annotations393 to i1, !dbg !106
  br i1 %cond394, label %then395, label %else396, !dbg !106

else391:                                          ; preds = %else372
  %self406 = load i64, ptr %self, align 8, !dbg !107, !tbaa !11
  %call407 = call i64 @Parser.check(i64 %self406, i64 39), !dbg !107
  %cond408 = trunc i64 %call407 to i1, !dbg !107
  br i1 %cond408, label %then409, label %else410, !dbg !107

merge392:                                         ; preds = %merge411
  br label %merge373, !dbg !81

then395:                                          ; preds = %then390
  %self398 = load i64, ptr %self, align 8, !dbg !106, !tbaa !11
  %call399 = call i64 @Parser.warn_unsupported_annotations(i64 %self398, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !106
  br label %merge397, !dbg !106

else396:                                          ; preds = %then390
  br label %merge397, !dbg !106

merge397:                                         ; preds = %else396, %then395
  %ifval400 = phi i64 [ %call399, %then395 ], [ 0, %else396 ], !dbg !106
  %self401 = load i64, ptr %self, align 8, !dbg !107, !tbaa !11
  %is_pub402 = load i64, ptr %is_pub, align 8, !dbg !107, !tbaa !11
  %call403 = call i64 @Parser.parse_module_var(i64 %self401, i64 %is_pub402), !dbg !107
  %shl404 = shl i64 %call403, 8, !dbg !107
  %enum405 = or i64 %shl404, 12, !dbg !107
  ret i64 %enum405, !dbg !107

then409:                                          ; preds = %else391
  %self412 = load i64, ptr %self, align 8, !dbg !81, !tbaa !11
  %call413 = call i64 @Parser.parse_foreign_block(i64 %self412, i64 %call), !dbg !81
  %shl414 = shl i64 %call413, 8, !dbg !81
  %enum415 = or i64 %shl414, 14, !dbg !81
  ret i64 %enum415, !dbg !81

else410:                                          ; preds = %else391
  br label %merge411, !dbg !81

merge411:                                         ; preds = %else410
  br label %merge392, !dbg !81

then432:                                          ; preds = %merge57
  %self435 = load i64, ptr %self, align 8, !dbg !71, !tbaa !11
  %call436 = call i64 @Parser.advance(i64 %self435), !dbg !71
  br label %merge434, !dbg !71

else433:                                          ; preds = %merge57
  br label %merge434, !dbg !71

merge434:                                         ; preds = %else433, %then432
  %ifval437 = phi i64 [ %call436, %then432 ], [ 0, %else433 ], !dbg !71
  %self438 = load i64, ptr %self, align 8, !dbg !108, !tbaa !11
  %call439 = call i64 @Parser.empty_use_decl(i64 %self438, i64 %call), !dbg !108
  %shl440 = shl i64 %call439, 8, !dbg !108
  %enum441 = or i64 %shl440, 8, !dbg !108
  ret i64 %enum441, !dbg !108
}

declare i64 @Parser.parse_simple_annotation(i64)

declare i64 @Parser.parse_feature_decl(i64, i64)

declare i64 @List.push(i64, i64)

declare i64 @Parser.skip_newlines(i64)

declare i64 @Option.None()

declare i64 @Parser.is_effect_ident(i64)

declare i64 @Parser.peek_kind(i64)

declare i64 @Option.Some()

define i64 @Parser.parse_fn_decl(i64 %0, i64 %1, i64 %2) !dbg !109 {
entry:
  %self = alloca i64, align 8, !dbg !108
  store i64 %0, ptr %self, align 8, !dbg !108
  %is_pub = alloca i64, align 8, !dbg !108
  store i64 %1, ptr %is_pub, align 8, !dbg !108
  %effect = alloca i64, align 8, !dbg !108
  store i64 %2, ptr %effect, align 8, !dbg !108
  %self1 = load i64, ptr %self, align 8, !dbg !122, !tbaa !11
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 10), !dbg !122
  %fn_pos = alloca i64, align 8, !dbg !122
  store i64 %call, ptr %fn_pos, align 8, !dbg !122
    #dbg_declare(ptr %fn_pos, !111, !DIExpression(), !123)
  %name = alloca i64, align 8, !dbg !124
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !124, !tbaa !11
    #dbg_declare(ptr %name, !112, !DIExpression(), !125)
  %self2 = load i64, ptr %self, align 8, !dbg !124, !tbaa !11
  %call3 = call i64 @Parser.check(i64 %self2, i64 3), !dbg !124
  %cond = trunc i64 %call3 to i1, !dbg !124
  br i1 %cond, label %then, label %else, !dbg !124

then:                                             ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !126, !tbaa !11
  %call5 = call i64 @Parser.advance_lexeme(i64 %self4), !dbg !126
  store i64 %call5, ptr %name, align 8, !dbg !126, !tbaa !11
  br label %merge, !dbg !126

else:                                             ; preds = %entry
  %self6 = load i64, ptr %self, align 8, !dbg !126, !tbaa !11
  %self7 = load i64, ptr %self, align 8, !dbg !126, !tbaa !11
  %call8 = call i64 @Parser.cur_pos(i64 %self7), !dbg !126
  %call9 = call i64 @Parser.error(i64 %self6, i64 %call8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !126
  br label %merge, !dbg !126

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call5, %then ], [ %call9, %else ], !dbg !126
  %self10 = load i64, ptr %self, align 8, !dbg !127, !tbaa !11
  %call11 = call i64 @Parser.parse_type_params(i64 %self10), !dbg !127
  %type_params = alloca i64, align 8, !dbg !127
  store i64 %call11, ptr %type_params, align 8, !dbg !127
    #dbg_declare(ptr %type_params, !113, !DIExpression(), !128)
  %params = alloca i64, align 8, !dbg !129
  %call12 = call i64 @List.new(), !dbg !129
  store i64 %call12, ptr %params, align 8, !dbg !129, !tbaa !11
    #dbg_declare(ptr %params, !114, !DIExpression(), !130)
  %self13 = load i64, ptr %self, align 8, !dbg !129, !tbaa !11
  %call14 = call i64 @Parser.check(i64 %self13, i64 53), !dbg !129
  %cond15 = trunc i64 %call14 to i1, !dbg !129
  br i1 %cond15, label %then16, label %else17, !dbg !129

then16:                                           ; preds = %merge
  %self19 = load i64, ptr %self, align 8, !dbg !129, !tbaa !11
  %call20 = call i64 @Parser.advance(i64 %self19), !dbg !129
  %self21 = load i64, ptr %self, align 8, !dbg !131, !tbaa !11
  %call22 = call i64 @Parser.parse_params(i64 %self21), !dbg !131
  store i64 %call22, ptr %params, align 8, !dbg !131, !tbaa !11
  br label %merge18, !dbg !131

else17:                                           ; preds = %merge
  %self23 = load i64, ptr %self, align 8, !dbg !131, !tbaa !11
  %self24 = load i64, ptr %self, align 8, !dbg !131, !tbaa !11
  %call25 = call i64 @Parser.cur_pos(i64 %self24), !dbg !131
  %call26 = call i64 @Parser.error(i64 %self23, i64 %call25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !131
  %open_steps = alloca i64, align 8, !dbg !132
  store i64 0, ptr %open_steps, align 8, !dbg !132, !tbaa !11
    #dbg_declare(ptr %open_steps, !115, !DIExpression(), !133)
  br label %while.cond, !dbg !134

merge18:                                          ; preds = %merge74, %then16
  %ifval80 = phi i64 [ %call22, %then16 ], [ %ifval79, %merge74 ], !dbg !135
  %self81 = load i64, ptr %self, align 8, !dbg !135, !tbaa !11
  %call82 = call i64 @Parser.check(i64 %self81, i64 54), !dbg !135
  %cond83 = trunc i64 %call82 to i1, !dbg !135
  br i1 %cond83, label %then84, label %else85, !dbg !135

while.cond:                                       ; preds = %while.body, %else17
  %self27 = load i64, ptr %self, align 8, !dbg !134, !tbaa !11
  %call28 = call i64 @Parser.at_end(i64 %self27), !dbg !134
  %not.cmp = icmp eq i64 %call28, 0, !dbg !134
  %not = zext i1 %not.cmp to i64, !dbg !134
  %and.l = trunc i64 %not to i1, !dbg !134
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !134

while.body:                                       ; preds = %and.merge62
  %self67 = load i64, ptr %self, align 8, !dbg !134, !tbaa !11
  %call68 = call i64 @Parser.advance(i64 %self67), !dbg !134
  %cur = load i64, ptr %open_steps, align 8, !dbg !136
  %addaug = add i64 %cur, 1, !dbg !136
  store i64 %addaug, ptr %open_steps, align 8, !dbg !136, !tbaa !11
  br label %while.cond, !dbg !136

while.end:                                        ; preds = %and.merge62
  %self69 = load i64, ptr %self, align 8, !dbg !136, !tbaa !11
  %call70 = call i64 @Parser.check(i64 %self69, i64 53), !dbg !136
  %cond71 = trunc i64 %call70 to i1, !dbg !136
  br i1 %cond71, label %then72, label %else73, !dbg !136

and.rhs:                                          ; preds = %while.cond
  %self29 = load i64, ptr %self, align 8, !dbg !134, !tbaa !11
  %call30 = call i64 @Parser.check(i64 %self29, i64 53), !dbg !134
  %not.cmp31 = icmp eq i64 %call30, 0, !dbg !134
  %not32 = zext i1 %not.cmp31 to i64, !dbg !134
  %and.r = trunc i64 %not32 to i1, !dbg !134
  br label %and.merge, !dbg !134

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not32, %and.rhs ], !dbg !134
  %and.l33 = trunc i64 %and to i1, !dbg !134
  br i1 %and.l33, label %and.rhs34, label %and.merge35, !dbg !134

and.rhs34:                                        ; preds = %and.merge
  %self36 = load i64, ptr %self, align 8, !dbg !134, !tbaa !11
  %call37 = call i64 @Parser.check(i64 %self36, i64 55), !dbg !134
  %not.cmp38 = icmp eq i64 %call37, 0, !dbg !134
  %not39 = zext i1 %not.cmp38 to i64, !dbg !134
  %and.r40 = trunc i64 %not39 to i1, !dbg !134
  br label %and.merge35, !dbg !134

and.merge35:                                      ; preds = %and.rhs34, %and.merge
  %and41 = phi i64 [ 0, %and.merge ], [ %not39, %and.rhs34 ], !dbg !134
  %and.l42 = trunc i64 %and41 to i1, !dbg !134
  br i1 %and.l42, label %and.rhs43, label %and.merge44, !dbg !134

and.rhs43:                                        ; preds = %and.merge35
  %self45 = load i64, ptr %self, align 8, !dbg !134, !tbaa !11
  %call46 = call i64 @Parser.check(i64 %self45, i64 2), !dbg !134
  %not.cmp47 = icmp eq i64 %call46, 0, !dbg !134
  %not48 = zext i1 %not.cmp47 to i64, !dbg !134
  %and.r49 = trunc i64 %not48 to i1, !dbg !134
  br label %and.merge44, !dbg !134

and.merge44:                                      ; preds = %and.rhs43, %and.merge35
  %and50 = phi i64 [ 0, %and.merge35 ], [ %not48, %and.rhs43 ], !dbg !134
  %and.l51 = trunc i64 %and50 to i1, !dbg !134
  br i1 %and.l51, label %and.rhs52, label %and.merge53, !dbg !134

and.rhs52:                                        ; preds = %and.merge44
  %self54 = load i64, ptr %self, align 8, !dbg !134, !tbaa !11
  %call55 = call i64 @Parser.check(i64 %self54, i64 46), !dbg !134
  %not.cmp56 = icmp eq i64 %call55, 0, !dbg !134
  %not57 = zext i1 %not.cmp56 to i64, !dbg !134
  %and.r58 = trunc i64 %not57 to i1, !dbg !134
  br label %and.merge53, !dbg !134

and.merge53:                                      ; preds = %and.rhs52, %and.merge44
  %and59 = phi i64 [ 0, %and.merge44 ], [ %not57, %and.rhs52 ], !dbg !134
  %and.l60 = trunc i64 %and59 to i1, !dbg !134
  br i1 %and.l60, label %and.rhs61, label %and.merge62, !dbg !134

and.rhs61:                                        ; preds = %and.merge53
  %open_steps63 = load i64, ptr %open_steps, align 8, !dbg !134, !tbaa !11
  %lt = icmp slt i64 %open_steps63, 512, !dbg !134
  %lt.i64 = zext i1 %lt to i64, !dbg !134
  %and.r64 = trunc i64 %lt.i64 to i1, !dbg !134
  br label %and.merge62, !dbg !134

and.merge62:                                      ; preds = %and.rhs61, %and.merge53
  %and65 = phi i64 [ 0, %and.merge53 ], [ %lt.i64, %and.rhs61 ], !dbg !134
  %cond66 = trunc i64 %and65 to i1, !dbg !134
  br i1 %cond66, label %while.body, label %while.end, !dbg !134

then72:                                           ; preds = %while.end
  %self75 = load i64, ptr %self, align 8, !dbg !136, !tbaa !11
  %call76 = call i64 @Parser.advance(i64 %self75), !dbg !136
  %self77 = load i64, ptr %self, align 8, !dbg !135, !tbaa !11
  %call78 = call i64 @Parser.parse_params(i64 %self77), !dbg !135
  store i64 %call78, ptr %params, align 8, !dbg !135, !tbaa !11
  br label %merge74, !dbg !135

else73:                                           ; preds = %while.end
  br label %merge74, !dbg !135

merge74:                                          ; preds = %else73, %then72
  %ifval79 = phi i64 [ %call78, %then72 ], [ 0, %else73 ], !dbg !135
  br label %merge18, !dbg !135

then84:                                           ; preds = %merge18
  %self87 = load i64, ptr %self, align 8, !dbg !135, !tbaa !11
  %call88 = call i64 @Parser.advance(i64 %self87), !dbg !135
  br label %merge86, !dbg !135

else85:                                           ; preds = %merge18
  %self89 = load i64, ptr %self, align 8, !dbg !135, !tbaa !11
  %call90 = call i64 @Parser.at_end(i64 %self89), !dbg !135
  %not.cmp91 = icmp eq i64 %call90, 0, !dbg !135
  %not92 = zext i1 %not.cmp91 to i64, !dbg !135
  %and.l93 = trunc i64 %not92 to i1, !dbg !135
  br i1 %and.l93, label %and.rhs94, label %and.merge95, !dbg !135

merge86:                                          ; preds = %merge123, %then84
  %ifval194 = phi i64 [ %call88, %then84 ], [ %ifval193, %merge123 ], !dbg !137
  %ret_type = alloca i64, align 8, !dbg !138
  %etag = call i64 @Option.None(), !dbg !138
  store i64 %etag, ptr %ret_type, align 8, !dbg !138, !tbaa !11
    #dbg_declare(ptr %ret_type, !117, !DIExpression(), !139)
  %self195 = load i64, ptr %self, align 8, !dbg !138, !tbaa !11
  %call196 = call i64 @Parser.check(i64 %self195, i64 55), !dbg !138
  %not.cmp197 = icmp eq i64 %call196, 0, !dbg !138
  %not198 = zext i1 %not.cmp197 to i64, !dbg !138
  %and.l199 = trunc i64 %not198 to i1, !dbg !138
  br i1 %and.l199, label %and.rhs200, label %and.merge201, !dbg !138

and.rhs94:                                        ; preds = %else85
  %self96 = load i64, ptr %self, align 8, !dbg !135, !tbaa !11
  %call97 = call i64 @Parser.check(i64 %self96, i64 55), !dbg !135
  %not.cmp98 = icmp eq i64 %call97, 0, !dbg !135
  %not99 = zext i1 %not.cmp98 to i64, !dbg !135
  %and.r100 = trunc i64 %not99 to i1, !dbg !135
  br label %and.merge95, !dbg !135

and.merge95:                                      ; preds = %and.rhs94, %else85
  %and101 = phi i64 [ 0, %else85 ], [ %not99, %and.rhs94 ], !dbg !135
  %and.l102 = trunc i64 %and101 to i1, !dbg !135
  br i1 %and.l102, label %and.rhs103, label %and.merge104, !dbg !135

and.rhs103:                                       ; preds = %and.merge95
  %self105 = load i64, ptr %self, align 8, !dbg !135, !tbaa !11
  %call106 = call i64 @Parser.check(i64 %self105, i64 2), !dbg !135
  %not.cmp107 = icmp eq i64 %call106, 0, !dbg !135
  %not108 = zext i1 %not.cmp107 to i64, !dbg !135
  %and.r109 = trunc i64 %not108 to i1, !dbg !135
  br label %and.merge104, !dbg !135

and.merge104:                                     ; preds = %and.rhs103, %and.merge95
  %and110 = phi i64 [ 0, %and.merge95 ], [ %not108, %and.rhs103 ], !dbg !135
  %and.l111 = trunc i64 %and110 to i1, !dbg !135
  br i1 %and.l111, label %and.rhs112, label %and.merge113, !dbg !135

and.rhs112:                                       ; preds = %and.merge104
  %self114 = load i64, ptr %self, align 8, !dbg !135, !tbaa !11
  %call115 = call i64 @Parser.check(i64 %self114, i64 46), !dbg !135
  %not.cmp116 = icmp eq i64 %call115, 0, !dbg !135
  %not117 = zext i1 %not.cmp116 to i64, !dbg !135
  %and.r118 = trunc i64 %not117 to i1, !dbg !135
  br label %and.merge113, !dbg !135

and.merge113:                                     ; preds = %and.rhs112, %and.merge104
  %and119 = phi i64 [ 0, %and.merge104 ], [ %not117, %and.rhs112 ], !dbg !135
  %cond120 = trunc i64 %and119 to i1, !dbg !135
  br i1 %cond120, label %then121, label %else122, !dbg !135

then121:                                          ; preds = %and.merge113
  %self124 = load i64, ptr %self, align 8, !dbg !135, !tbaa !11
  %self125 = load i64, ptr %self, align 8, !dbg !135, !tbaa !11
  %call126 = call i64 @Parser.cur_pos(i64 %self125), !dbg !135
  %call127 = call i64 @Parser.error(i64 %self124, i64 %call126, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !135
  %close_steps = alloca i64, align 8, !dbg !140
  store i64 0, ptr %close_steps, align 8, !dbg !140, !tbaa !11
    #dbg_declare(ptr %close_steps, !116, !DIExpression(), !141)
  br label %while.cond128, !dbg !142

else122:                                          ; preds = %and.merge113
  br label %merge123, !dbg !137

merge123:                                         ; preds = %else122, %merge189
  %ifval193 = phi i64 [ %ifval192, %merge189 ], [ 0, %else122 ], !dbg !137
  br label %merge86, !dbg !137

while.cond128:                                    ; preds = %while.body129, %then121
  %self131 = load i64, ptr %self, align 8, !dbg !142, !tbaa !11
  %call132 = call i64 @Parser.at_end(i64 %self131), !dbg !142
  %not.cmp133 = icmp eq i64 %call132, 0, !dbg !142
  %not134 = zext i1 %not.cmp133 to i64, !dbg !142
  %and.l135 = trunc i64 %not134 to i1, !dbg !142
  br i1 %and.l135, label %and.rhs136, label %and.merge137, !dbg !142

while.body129:                                    ; preds = %and.merge173
  %self180 = load i64, ptr %self, align 8, !dbg !142, !tbaa !11
  %call181 = call i64 @Parser.advance(i64 %self180), !dbg !142
  %cur182 = load i64, ptr %close_steps, align 8, !dbg !137
  %addaug183 = add i64 %cur182, 1, !dbg !137
  store i64 %addaug183, ptr %close_steps, align 8, !dbg !137, !tbaa !11
  br label %while.cond128, !dbg !137

while.end130:                                     ; preds = %and.merge173
  %self184 = load i64, ptr %self, align 8, !dbg !137, !tbaa !11
  %call185 = call i64 @Parser.check(i64 %self184, i64 54), !dbg !137
  %cond186 = trunc i64 %call185 to i1, !dbg !137
  br i1 %cond186, label %then187, label %else188, !dbg !137

and.rhs136:                                       ; preds = %while.cond128
  %self138 = load i64, ptr %self, align 8, !dbg !142, !tbaa !11
  %call139 = call i64 @Parser.check(i64 %self138, i64 54), !dbg !142
  %not.cmp140 = icmp eq i64 %call139, 0, !dbg !142
  %not141 = zext i1 %not.cmp140 to i64, !dbg !142
  %and.r142 = trunc i64 %not141 to i1, !dbg !142
  br label %and.merge137, !dbg !142

and.merge137:                                     ; preds = %and.rhs136, %while.cond128
  %and143 = phi i64 [ 0, %while.cond128 ], [ %not141, %and.rhs136 ], !dbg !142
  %and.l144 = trunc i64 %and143 to i1, !dbg !142
  br i1 %and.l144, label %and.rhs145, label %and.merge146, !dbg !142

and.rhs145:                                       ; preds = %and.merge137
  %self147 = load i64, ptr %self, align 8, !dbg !142, !tbaa !11
  %call148 = call i64 @Parser.check(i64 %self147, i64 55), !dbg !142
  %not.cmp149 = icmp eq i64 %call148, 0, !dbg !142
  %not150 = zext i1 %not.cmp149 to i64, !dbg !142
  %and.r151 = trunc i64 %not150 to i1, !dbg !142
  br label %and.merge146, !dbg !142

and.merge146:                                     ; preds = %and.rhs145, %and.merge137
  %and152 = phi i64 [ 0, %and.merge137 ], [ %not150, %and.rhs145 ], !dbg !142
  %and.l153 = trunc i64 %and152 to i1, !dbg !142
  br i1 %and.l153, label %and.rhs154, label %and.merge155, !dbg !142

and.rhs154:                                       ; preds = %and.merge146
  %self156 = load i64, ptr %self, align 8, !dbg !142, !tbaa !11
  %call157 = call i64 @Parser.check(i64 %self156, i64 2), !dbg !142
  %not.cmp158 = icmp eq i64 %call157, 0, !dbg !142
  %not159 = zext i1 %not.cmp158 to i64, !dbg !142
  %and.r160 = trunc i64 %not159 to i1, !dbg !142
  br label %and.merge155, !dbg !142

and.merge155:                                     ; preds = %and.rhs154, %and.merge146
  %and161 = phi i64 [ 0, %and.merge146 ], [ %not159, %and.rhs154 ], !dbg !142
  %and.l162 = trunc i64 %and161 to i1, !dbg !142
  br i1 %and.l162, label %and.rhs163, label %and.merge164, !dbg !142

and.rhs163:                                       ; preds = %and.merge155
  %self165 = load i64, ptr %self, align 8, !dbg !142, !tbaa !11
  %call166 = call i64 @Parser.check(i64 %self165, i64 46), !dbg !142
  %not.cmp167 = icmp eq i64 %call166, 0, !dbg !142
  %not168 = zext i1 %not.cmp167 to i64, !dbg !142
  %and.r169 = trunc i64 %not168 to i1, !dbg !142
  br label %and.merge164, !dbg !142

and.merge164:                                     ; preds = %and.rhs163, %and.merge155
  %and170 = phi i64 [ 0, %and.merge155 ], [ %not168, %and.rhs163 ], !dbg !142
  %and.l171 = trunc i64 %and170 to i1, !dbg !142
  br i1 %and.l171, label %and.rhs172, label %and.merge173, !dbg !142

and.rhs172:                                       ; preds = %and.merge164
  %close_steps174 = load i64, ptr %close_steps, align 8, !dbg !142, !tbaa !11
  %lt175 = icmp slt i64 %close_steps174, 512, !dbg !142
  %lt.i64176 = zext i1 %lt175 to i64, !dbg !142
  %and.r177 = trunc i64 %lt.i64176 to i1, !dbg !142
  br label %and.merge173, !dbg !142

and.merge173:                                     ; preds = %and.rhs172, %and.merge164
  %and178 = phi i64 [ 0, %and.merge164 ], [ %lt.i64176, %and.rhs172 ], !dbg !142
  %cond179 = trunc i64 %and178 to i1, !dbg !142
  br i1 %cond179, label %while.body129, label %while.end130, !dbg !142

then187:                                          ; preds = %while.end130
  %self190 = load i64, ptr %self, align 8, !dbg !137, !tbaa !11
  %call191 = call i64 @Parser.advance(i64 %self190), !dbg !137
  br label %merge189, !dbg !137

else188:                                          ; preds = %while.end130
  br label %merge189, !dbg !137

merge189:                                         ; preds = %else188, %then187
  %ifval192 = phi i64 [ %call191, %then187 ], [ 0, %else188 ], !dbg !137
  br label %merge123, !dbg !137

and.rhs200:                                       ; preds = %merge86
  %self202 = load i64, ptr %self, align 8, !dbg !138, !tbaa !11
  %call203 = call i64 @Parser.check(i64 %self202, i64 2), !dbg !138
  %not.cmp204 = icmp eq i64 %call203, 0, !dbg !138
  %not205 = zext i1 %not.cmp204 to i64, !dbg !138
  %and.r206 = trunc i64 %not205 to i1, !dbg !138
  br label %and.merge201, !dbg !138

and.merge201:                                     ; preds = %and.rhs200, %merge86
  %and207 = phi i64 [ 0, %merge86 ], [ %not205, %and.rhs200 ], !dbg !138
  %and.l208 = trunc i64 %and207 to i1, !dbg !138
  br i1 %and.l208, label %and.rhs209, label %and.merge210, !dbg !138

and.rhs209:                                       ; preds = %and.merge201
  %self211 = load i64, ptr %self, align 8, !dbg !138, !tbaa !11
  %call212 = call i64 @Parser.check(i64 %self211, i64 1), !dbg !138
  %not.cmp213 = icmp eq i64 %call212, 0, !dbg !138
  %not214 = zext i1 %not.cmp213 to i64, !dbg !138
  %and.r215 = trunc i64 %not214 to i1, !dbg !138
  br label %and.merge210, !dbg !138

and.merge210:                                     ; preds = %and.rhs209, %and.merge201
  %and216 = phi i64 [ 0, %and.merge201 ], [ %not214, %and.rhs209 ], !dbg !138
  %and.l217 = trunc i64 %and216 to i1, !dbg !138
  br i1 %and.l217, label %and.rhs218, label %and.merge219, !dbg !138

and.rhs218:                                       ; preds = %and.merge210
  %self220 = load i64, ptr %self, align 8, !dbg !138, !tbaa !11
  %call221 = call i64 @Parser.check(i64 %self220, i64 46), !dbg !138
  %not.cmp222 = icmp eq i64 %call221, 0, !dbg !138
  %not223 = zext i1 %not.cmp222 to i64, !dbg !138
  %and.r224 = trunc i64 %not223 to i1, !dbg !138
  br label %and.merge219, !dbg !138

and.merge219:                                     ; preds = %and.rhs218, %and.merge210
  %and225 = phi i64 [ 0, %and.merge210 ], [ %not223, %and.rhs218 ], !dbg !138
  %cond226 = trunc i64 %and225 to i1, !dbg !138
  br i1 %cond226, label %then227, label %else228, !dbg !138

then227:                                          ; preds = %and.merge219
  %self230 = load i64, ptr %self, align 8, !dbg !138, !tbaa !11
  %call231 = call i64 @Parser.is_type_start_token(i64 %self230), !dbg !138
  %cond232 = trunc i64 %call231 to i1, !dbg !138
  br i1 %cond232, label %then233, label %else234, !dbg !138

else228:                                          ; preds = %and.merge219
  br label %merge229, !dbg !143

merge229:                                         ; preds = %else228, %merge235
  %ifval263 = phi i64 [ %ifval262, %merge235 ], [ 0, %else228 ], !dbg !143
  %where_clauses = alloca i64, align 8, !dbg !144
  %call264 = call i64 @List.new(), !dbg !144
  store i64 %call264, ptr %where_clauses, align 8, !dbg !144, !tbaa !11
    #dbg_declare(ptr %where_clauses, !118, !DIExpression(), !145)
  %self265 = load i64, ptr %self, align 8, !dbg !144, !tbaa !11
  %call266 = call i64 @Parser.check(i64 %self265, i64 46), !dbg !144
  %cond267 = trunc i64 %call266 to i1, !dbg !144
  br i1 %cond267, label %then268, label %else269, !dbg !144

then233:                                          ; preds = %then227
  %tag = call i64 @Option.Some(), !dbg !143
  %self236 = load i64, ptr %self, align 8, !dbg !143, !tbaa !11
  %call237 = call i64 @Parser.parse_type(i64 %self236), !dbg !143
  %shl = shl i64 %call237, 8, !dbg !143
  %enum = or i64 %shl, %tag, !dbg !143
  store i64 %enum, ptr %ret_type, align 8, !dbg !143, !tbaa !11
  br label %merge235, !dbg !143

else234:                                          ; preds = %then227
  %self238 = load i64, ptr %self, align 8, !dbg !143, !tbaa !11
  %self239 = load i64, ptr %self, align 8, !dbg !143, !tbaa !11
  %call240 = call i64 @Parser.cur_pos(i64 %self239), !dbg !143
  %call241 = call i64 @Parser.error(i64 %self238, i64 %call240, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !143
  %self242 = load i64, ptr %self, align 8, !dbg !143, !tbaa !11
  %call243 = call i64 @Parser.at_end(i64 %self242), !dbg !143
  %not.cmp244 = icmp eq i64 %call243, 0, !dbg !143
  %not245 = zext i1 %not.cmp244 to i64, !dbg !143
  %and.l246 = trunc i64 %not245 to i1, !dbg !143
  br i1 %and.l246, label %and.rhs247, label %and.merge248, !dbg !143

merge235:                                         ; preds = %merge258, %then233
  %ifval262 = phi i64 [ %enum, %then233 ], [ %ifval261, %merge258 ], !dbg !143
  br label %merge229, !dbg !143

and.rhs247:                                       ; preds = %else234
  %self249 = load i64, ptr %self, align 8, !dbg !143, !tbaa !11
  %call250 = call i64 @Parser.is_decl_start(i64 %self249), !dbg !143
  %not.cmp251 = icmp eq i64 %call250, 0, !dbg !143
  %not252 = zext i1 %not.cmp251 to i64, !dbg !143
  %and.r253 = trunc i64 %not252 to i1, !dbg !143
  br label %and.merge248, !dbg !143

and.merge248:                                     ; preds = %and.rhs247, %else234
  %and254 = phi i64 [ 0, %else234 ], [ %not252, %and.rhs247 ], !dbg !143
  %cond255 = trunc i64 %and254 to i1, !dbg !143
  br i1 %cond255, label %then256, label %else257, !dbg !143

then256:                                          ; preds = %and.merge248
  %self259 = load i64, ptr %self, align 8, !dbg !143, !tbaa !11
  %call260 = call i64 @Parser.advance(i64 %self259), !dbg !143
  br label %merge258, !dbg !143

else257:                                          ; preds = %and.merge248
  br label %merge258, !dbg !143

merge258:                                         ; preds = %else257, %then256
  %ifval261 = phi i64 [ %call260, %then256 ], [ 0, %else257 ], !dbg !143
  br label %merge235, !dbg !143

then268:                                          ; preds = %merge229
  %self271 = load i64, ptr %self, align 8, !dbg !146, !tbaa !11
  %call272 = call i64 @Parser.parse_where_clauses(i64 %self271), !dbg !146
  store i64 %call272, ptr %where_clauses, align 8, !dbg !146, !tbaa !11
  br label %merge270, !dbg !146

else269:                                          ; preds = %merge229
  br label %merge270, !dbg !146

merge270:                                         ; preds = %else269, %then268
  %ifval273 = phi i64 [ %call272, %then268 ], [ 0, %else269 ], !dbg !146
  %self274 = load i64, ptr %self, align 8, !dbg !146, !tbaa !11
  %call275 = call i64 @Parser.skip_newlines(i64 %self274), !dbg !146
  %has_body = alloca i64, align 8, !dbg !147
  store i64 0, ptr %has_body, align 8, !dbg !147, !tbaa !11
    #dbg_declare(ptr %has_body, !119, !DIExpression(), !148)
  %body_block = alloca i64, align 8, !dbg !149
  %self276 = load i64, ptr %self, align 8, !dbg !149, !tbaa !11
  %call277 = call i64 @Parser.empty_block(i64 %self276, i64 %call), !dbg !149
  store i64 %call277, ptr %body_block, align 8, !dbg !149, !tbaa !11
    #dbg_declare(ptr %body_block, !120, !DIExpression(), !150)
  %body = alloca i64, align 8, !dbg !151
  %etag278 = call i64 @Option.None(), !dbg !151
  store i64 %etag278, ptr %body, align 8, !dbg !151, !tbaa !11
    #dbg_declare(ptr %body, !121, !DIExpression(), !152)
  %self279 = load i64, ptr %self, align 8, !dbg !151, !tbaa !11
  %call280 = call i64 @Parser.check(i64 %self279, i64 55), !dbg !151
  %cond281 = trunc i64 %call280 to i1, !dbg !151
  br i1 %cond281, label %then282, label %else283, !dbg !151

then282:                                          ; preds = %merge270
  %self285 = load i64, ptr %self, align 8, !dbg !153, !tbaa !11
  %call286 = call i64 @Parser.parse_block(i64 %self285), !dbg !153
  store i64 %call286, ptr %body_block, align 8, !dbg !153, !tbaa !11
  store i64 1, ptr %has_body, align 8, !dbg !154, !tbaa !11
  %self287 = load i64, ptr %self, align 8, !dbg !155, !tbaa !11
  %body_block288 = load i64, ptr %body_block, align 8, !dbg !155, !tbaa !11
  %call289 = call i64 @Parser.inject_sandbox_installs(i64 %self287, i64 %body_block288, i64 %call), !dbg !155
  store i64 %call289, ptr %body_block, align 8, !dbg !155, !tbaa !11
  %tag290 = call i64 @Option.Some(), !dbg !156
  %body_block291 = load i64, ptr %body_block, align 8, !dbg !156, !tbaa !11
  %shl292 = shl i64 %body_block291, 8, !dbg !156
  %enum293 = or i64 %shl292, %tag290, !dbg !156
  store i64 %enum293, ptr %body, align 8, !dbg !156, !tbaa !11
  br label %merge284, !dbg !156

else283:                                          ; preds = %merge270
  br label %merge284, !dbg !156

merge284:                                         ; preds = %else283, %then282
  %ifval294 = phi i64 [ %enum293, %then282 ], [ 0, %else283 ], !dbg !156
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !157
  %is_pub295 = load i64, ptr %is_pub, align 8, !dbg !157, !tbaa !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !157
  store i64 %is_pub295, ptr %field, align 8, !dbg !157
  %field296 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !157
  store i64 %call, ptr %field296, align 8, !dbg !157
  %name297 = load i64, ptr %name, align 8, !dbg !157, !tbaa !11
  %field298 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !157
  store i64 %name297, ptr %field298, align 8, !dbg !157
  %field299 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !157
  store i64 %call11, ptr %field299, align 8, !dbg !157
  %params300 = load i64, ptr %params, align 8, !dbg !157, !tbaa !11
  %field301 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !157
  store i64 %params300, ptr %field301, align 8, !dbg !157
  %ret_type302 = load i64, ptr %ret_type, align 8, !dbg !157, !tbaa !11
  %field303 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !157
  store i64 %ret_type302, ptr %field303, align 8, !dbg !157
  %where_clauses304 = load i64, ptr %where_clauses, align 8, !dbg !157, !tbaa !11
  %field305 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !157
  store i64 %where_clauses304, ptr %field305, align 8, !dbg !157
  %has_body306 = load i64, ptr %has_body, align 8, !dbg !157, !tbaa !11
  %field307 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !157
  store i64 %has_body306, ptr %field307, align 8, !dbg !157
  %body_block308 = load i64, ptr %body_block, align 8, !dbg !157, !tbaa !11
  %field309 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !157
  store i64 %body_block308, ptr %field309, align 8, !dbg !157
  %body310 = load i64, ptr %body, align 8, !dbg !157, !tbaa !11
  %field311 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !157
  store i64 %body310, ptr %field311, align 8, !dbg !157
  %effect312 = load i64, ptr %effect, align 8, !dbg !157, !tbaa !11
  %field313 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !157
  store i64 %effect312, ptr %field313, align 8, !dbg !157
  %self314 = load i64, ptr %self, align 8, !dbg !157, !tbaa !11
  %call315 = call i64 @Parser.consume_annotations(i64 %self314), !dbg !157
  %field316 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !157
  store i64 %call315, ptr %field316, align 8, !dbg !157
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !157
  ret i64 %struct.i64, !dbg !157
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @Parser.annotation_starts_with(i64, i64, i64)

declare i64 @Parser.extract_annotation_int(i64, i64, i64)

define i64 @Parser.parse_struct_decl_full(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6) !dbg !158 {
entry:
  %self = alloca i64, align 8, !dbg !175
  store i64 %0, ptr %self, align 8, !dbg !175
  %is_pub = alloca i64, align 8, !dbg !175
  store i64 %1, ptr %is_pub, align 8, !dbg !175
  %packed = alloca i64, align 8, !dbg !175
  store i64 %2, ptr %packed, align 8, !dbg !175
  %endianness = alloca i64, align 8, !dbg !175
  store i64 %3, ptr %endianness, align 8, !dbg !175
  %alignment = alloca i64, align 8, !dbg !175
  store i64 %4, ptr %alignment, align 8, !dbg !175
  %size_assert = alloca i64, align 8, !dbg !175
  store i64 %5, ptr %size_assert, align 8, !dbg !175
  %annotations = alloca i64, align 8, !dbg !175
  store i64 %6, ptr %annotations, align 8, !dbg !175
  %self1 = load i64, ptr %self, align 8, !dbg !177, !tbaa !11
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 13), !dbg !177
  %struct_pos = alloca i64, align 8, !dbg !177
  store i64 %call, ptr %struct_pos, align 8, !dbg !177
    #dbg_declare(ptr %struct_pos, !160, !DIExpression(), !178)
  %name = alloca i64, align 8, !dbg !179
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !179, !tbaa !11
    #dbg_declare(ptr %name, !161, !DIExpression(), !180)
  %self2 = load i64, ptr %self, align 8, !dbg !179, !tbaa !11
  %call3 = call i64 @Parser.check(i64 %self2, i64 3), !dbg !179
  %cond = trunc i64 %call3 to i1, !dbg !179
  br i1 %cond, label %then, label %else, !dbg !179

then:                                             ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !181, !tbaa !11
  %call5 = call i64 @Parser.advance_lexeme(i64 %self4), !dbg !181
  store i64 %call5, ptr %name, align 8, !dbg !181, !tbaa !11
  br label %merge, !dbg !181

else:                                             ; preds = %entry
  %self6 = load i64, ptr %self, align 8, !dbg !181, !tbaa !11
  %self7 = load i64, ptr %self, align 8, !dbg !181, !tbaa !11
  %call8 = call i64 @Parser.cur_pos(i64 %self7), !dbg !181
  %call9 = call i64 @Parser.error(i64 %self6, i64 %call8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !181
  br label %merge, !dbg !181

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call5, %then ], [ %call9, %else ], !dbg !181
  %self10 = load i64, ptr %self, align 8, !dbg !182, !tbaa !11
  %call11 = call i64 @Parser.parse_type_params(i64 %self10), !dbg !182
  %type_params = alloca i64, align 8, !dbg !182
  store i64 %call11, ptr %type_params, align 8, !dbg !182
    #dbg_declare(ptr %type_params, !162, !DIExpression(), !183)
  %self12 = load i64, ptr %self, align 8, !dbg !182, !tbaa !11
  %call13 = call i64 @Parser.skip_newlines(i64 %self12), !dbg !182
  %self14 = load i64, ptr %self, align 8, !dbg !182, !tbaa !11
  %call15 = call i64 @Parser.expect(i64 %self14, i64 55), !dbg !182
  %self16 = load i64, ptr %self, align 8, !dbg !182, !tbaa !11
  %call17 = call i64 @Parser.skip_newlines(i64 %self16), !dbg !182
  %fields = alloca i64, align 8, !dbg !184
  %call18 = call i64 @List.new(), !dbg !184
  store i64 %call18, ptr %fields, align 8, !dbg !184, !tbaa !11
    #dbg_declare(ptr %fields, !163, !DIExpression(), !185)
  %methods = alloca i64, align 8, !dbg !186
  %call19 = call i64 @List.new(), !dbg !186
  store i64 %call19, ptr %methods, align 8, !dbg !186, !tbaa !11
    #dbg_declare(ptr %methods, !164, !DIExpression(), !187)
  %embeds = alloca i64, align 8, !dbg !188
  %call20 = call i64 @List.new(), !dbg !188
  store i64 %call20, ptr %embeds, align 8, !dbg !188, !tbaa !11
    #dbg_declare(ptr %embeds, !165, !DIExpression(), !189)
  %rb = alloca i64, align 8, !dbg !190
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !190
    #dbg_declare(ptr %rb, !166, !DIExpression(), !191)
  %steps = alloca i64, align 8, !dbg !192
  store i64 0, ptr %steps, align 8, !dbg !192, !tbaa !11
    #dbg_declare(ptr %steps, !167, !DIExpression(), !193)
  br label %while.cond, !dbg !194

while.cond:                                       ; preds = %merge287, %merge
  %self21 = load i64, ptr %self, align 8, !dbg !194, !tbaa !11
  %call22 = call i64 @Parser.at_end(i64 %self21), !dbg !194
  %not.cmp = icmp eq i64 %call22, 0, !dbg !194
  %not = zext i1 %not.cmp to i64, !dbg !194
  %cond23 = trunc i64 %not to i1, !dbg !194
  br i1 %cond23, label %while.body, label %while.end, !dbg !194

while.body:                                       ; preds = %while.cond
  %steps24 = load i64, ptr %steps, align 8, !dbg !194, !tbaa !11
  %ge = icmp sge i64 %steps24, 4096, !dbg !194
  %ge.i64 = zext i1 %ge to i64, !dbg !194
  %cond25 = trunc i64 %ge.i64 to i1, !dbg !194
  br i1 %cond25, label %then26, label %else27, !dbg !194

while.end:                                        ; preds = %then85, %then39, %then26, %while.cond
  %self304 = load i64, ptr %self, align 8, !dbg !195, !tbaa !11
  %call305 = call i64 @Parser.check(i64 %self304, i64 56), !dbg !195
  %cond306 = trunc i64 %call305 to i1, !dbg !195
  br i1 %cond306, label %then307, label %else308, !dbg !195

then26:                                           ; preds = %while.body
  %self29 = load i64, ptr %self, align 8, !dbg !194, !tbaa !11
  %self30 = load i64, ptr %self, align 8, !dbg !194, !tbaa !11
  %call31 = call i64 @Parser.cur_pos(i64 %self30), !dbg !194
  %call32 = call i64 @Parser.error(i64 %self29, i64 %call31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !194
  br label %while.end, !dbg !196

else27:                                           ; preds = %while.body
  br label %merge28, !dbg !196

merge28:                                          ; preds = %else27, %post.break
  %ifval33 = phi i64 [ 0, %post.break ], [ 0, %else27 ], !dbg !196
  %cur = load i64, ptr %steps, align 8, !dbg !197
  %addaug = add i64 %cur, 1, !dbg !197
  store i64 %addaug, ptr %steps, align 8, !dbg !197, !tbaa !11
  %self34 = load i64, ptr %self, align 8, !dbg !197, !tbaa !11
  %call35 = call i64 @Parser.skip_newlines(i64 %self34), !dbg !197
  %self36 = load i64, ptr %self, align 8, !dbg !197, !tbaa !11
  %call37 = call i64 @Parser.check(i64 %self36, i64 56), !dbg !197
  %cond38 = trunc i64 %call37 to i1, !dbg !197
  br i1 %cond38, label %then39, label %else40, !dbg !197

post.break:                                       ; No predecessors!
  br label %merge28, !dbg !196

then39:                                           ; preds = %merge28
  br label %while.end, !dbg !198

else40:                                           ; preds = %merge28
  br label %merge41, !dbg !198

merge41:                                          ; preds = %else40, %post.break42
  %ifval43 = phi i64 [ 0, %post.break42 ], [ 0, %else40 ], !dbg !198
  %self44 = load i64, ptr %self, align 8, !dbg !198, !tbaa !11
  %call45 = call i64 @Parser.is_decl_start(i64 %self44), !dbg !198
  %and.l = trunc i64 %call45 to i1, !dbg !198
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !198

post.break42:                                     ; No predecessors!
  br label %merge41, !dbg !198

and.rhs:                                          ; preds = %merge41
  %self46 = load i64, ptr %self, align 8, !dbg !198, !tbaa !11
  %call47 = call i64 @Parser.check(i64 %self46, i64 10), !dbg !198
  %not.cmp48 = icmp eq i64 %call47, 0, !dbg !198
  %not49 = zext i1 %not.cmp48 to i64, !dbg !198
  %and.r = trunc i64 %not49 to i1, !dbg !198
  br label %and.merge, !dbg !198

and.merge:                                        ; preds = %and.rhs, %merge41
  %and = phi i64 [ 0, %merge41 ], [ %not49, %and.rhs ], !dbg !198
  %and.l50 = trunc i64 %and to i1, !dbg !198
  br i1 %and.l50, label %and.rhs51, label %and.merge52, !dbg !198

and.rhs51:                                        ; preds = %and.merge
  %self53 = load i64, ptr %self, align 8, !dbg !198, !tbaa !11
  %call54 = call i64 @Parser.check(i64 %self53, i64 18), !dbg !198
  %and.l55 = trunc i64 %call54 to i1, !dbg !198
  br i1 %and.l55, label %and.rhs56, label %and.merge57, !dbg !198

and.merge52:                                      ; preds = %and.merge57, %and.merge
  %and65 = phi i64 [ 0, %and.merge ], [ %not63, %and.merge57 ], !dbg !198
  %and.l66 = trunc i64 %and65 to i1, !dbg !198
  br i1 %and.l66, label %and.rhs67, label %and.merge68, !dbg !198

and.rhs56:                                        ; preds = %and.rhs51
  %self58 = load i64, ptr %self, align 8, !dbg !198, !tbaa !11
  %call59 = call i64 @Parser.peek_kind(i64 %self58), !dbg !198
  %eq = icmp eq i64 %call59, 10, !dbg !198
  %eq.i64 = zext i1 %eq to i64, !dbg !198
  %and.r60 = trunc i64 %eq.i64 to i1, !dbg !198
  br label %and.merge57, !dbg !198

and.merge57:                                      ; preds = %and.rhs56, %and.rhs51
  %and61 = phi i64 [ 0, %and.rhs51 ], [ %eq.i64, %and.rhs56 ], !dbg !198
  %not.cmp62 = icmp eq i64 %and61, 0, !dbg !198
  %not63 = zext i1 %not.cmp62 to i64, !dbg !198
  %and.r64 = trunc i64 %not63 to i1, !dbg !198
  br label %and.merge52, !dbg !198

and.rhs67:                                        ; preds = %and.merge52
  %self69 = load i64, ptr %self, align 8, !dbg !198, !tbaa !11
  %call70 = call i64 @Parser.is_effect_ident(i64 %self69), !dbg !198
  %and.l71 = trunc i64 %call70 to i1, !dbg !198
  br i1 %and.l71, label %and.rhs72, label %and.merge73, !dbg !198

and.merge68:                                      ; preds = %and.merge73, %and.merge52
  %and83 = phi i64 [ 0, %and.merge52 ], [ %not81, %and.merge73 ], !dbg !198
  %cond84 = trunc i64 %and83 to i1, !dbg !198
  br i1 %cond84, label %then85, label %else86, !dbg !198

and.rhs72:                                        ; preds = %and.rhs67
  %self74 = load i64, ptr %self, align 8, !dbg !198, !tbaa !11
  %call75 = call i64 @Parser.peek_kind(i64 %self74), !dbg !198
  %eq76 = icmp eq i64 %call75, 10, !dbg !198
  %eq.i6477 = zext i1 %eq76 to i64, !dbg !198
  %and.r78 = trunc i64 %eq.i6477 to i1, !dbg !198
  br label %and.merge73, !dbg !198

and.merge73:                                      ; preds = %and.rhs72, %and.rhs67
  %and79 = phi i64 [ 0, %and.rhs67 ], [ %eq.i6477, %and.rhs72 ], !dbg !198
  %not.cmp80 = icmp eq i64 %and79, 0, !dbg !198
  %not81 = zext i1 %not.cmp80 to i64, !dbg !198
  %and.r82 = trunc i64 %not81 to i1, !dbg !198
  br label %and.merge68, !dbg !198

then85:                                           ; preds = %and.merge68
  %self88 = load i64, ptr %self, align 8, !dbg !198, !tbaa !11
  %self89 = load i64, ptr %self, align 8, !dbg !198, !tbaa !11
  %call90 = call i64 @Parser.cur_pos(i64 %self89), !dbg !198
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !198
  %concat91 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !198
  %call92 = call i64 @Parser.error(i64 %self88, i64 %call90, i64 %concat91), !dbg !198
  br label %while.end, !dbg !199

else86:                                           ; preds = %and.merge68
  br label %merge87, !dbg !199

merge87:                                          ; preds = %else86, %post.break93
  %ifval94 = phi i64 [ 0, %post.break93 ], [ 0, %else86 ], !dbg !199
  %self95 = load i64, ptr %self, align 8, !dbg !200, !tbaa !11
  %s.ptr = inttoptr i64 %self95 to ptr, !dbg !200
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !200
  %pos = load i64, ptr %field, align 8, !dbg !200
  %before = alloca i64, align 8, !dbg !200
  store i64 %pos, ptr %before, align 8, !dbg !200
    #dbg_declare(ptr %before, !168, !DIExpression(), !201)
  %member_pub = alloca i64, align 8, !dbg !202
  store i64 0, ptr %member_pub, align 8, !dbg !202, !tbaa !11
    #dbg_declare(ptr %member_pub, !169, !DIExpression(), !203)
  %self96 = load i64, ptr %self, align 8, !dbg !202, !tbaa !11
  %call97 = call i64 @Parser.check(i64 %self96, i64 18), !dbg !202
  %cond98 = trunc i64 %call97 to i1, !dbg !202
  br i1 %cond98, label %then99, label %else100, !dbg !202

post.break93:                                     ; No predecessors!
  br label %merge87, !dbg !199

then99:                                           ; preds = %merge87
  store i64 1, ptr %member_pub, align 8, !dbg !204, !tbaa !11
  %self102 = load i64, ptr %self, align 8, !dbg !204, !tbaa !11
  %call103 = call i64 @Parser.advance(i64 %self102), !dbg !204
  br label %merge101, !dbg !204

else100:                                          ; preds = %merge87
  br label %merge101, !dbg !204

merge101:                                         ; preds = %else100, %then99
  %ifval104 = phi i64 [ %call103, %then99 ], [ 0, %else100 ], !dbg !204
  %self105 = load i64, ptr %self, align 8, !dbg !204, !tbaa !11
  %call106 = call i64 @Parser.check(i64 %self105, i64 10), !dbg !204
  %cond107 = trunc i64 %call106 to i1, !dbg !204
  br i1 %cond107, label %then108, label %else109, !dbg !204

then108:                                          ; preds = %merge101
  %methods111 = load i64, ptr %methods, align 8, !dbg !204, !tbaa !11
  %self112 = load i64, ptr %self, align 8, !dbg !204, !tbaa !11
  %member_pub113 = load i64, ptr %member_pub, align 8, !dbg !204, !tbaa !11
  %etag = call i64 @Option.None(), !dbg !204
  %call114 = call i64 @Parser.parse_fn_decl(i64 %self112, i64 %member_pub113, i64 %etag), !dbg !204
  %call115 = call i64 @List.push(i64 %methods111, i64 %call114), !dbg !204
  br label %merge110, !dbg !204

else109:                                          ; preds = %merge101
  %self116 = load i64, ptr %self, align 8, !dbg !204, !tbaa !11
  %call117 = call i64 @Parser.is_effect_ident(i64 %self116), !dbg !204
  %and.l118 = trunc i64 %call117 to i1, !dbg !204
  br i1 %and.l118, label %and.rhs119, label %and.merge120, !dbg !204

merge110:                                         ; preds = %merge130, %then108
  %ifval277 = phi i64 [ %call115, %then108 ], [ %ifval276, %merge130 ], !dbg !195
  %self278 = load i64, ptr %self, align 8, !dbg !195, !tbaa !11
  %s.ptr279 = inttoptr i64 %self278 to ptr, !dbg !195
  %field280 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr279, i32 0, i32 1, !dbg !195
  %pos281 = load i64, ptr %field280, align 8, !dbg !195
  %eq282 = icmp eq i64 %pos281, %pos, !dbg !195
  %eq.i64283 = zext i1 %eq282 to i64, !dbg !195
  %cond284 = trunc i64 %eq.i64283 to i1, !dbg !195
  br i1 %cond284, label %then285, label %else286, !dbg !195

and.rhs119:                                       ; preds = %else109
  %self121 = load i64, ptr %self, align 8, !dbg !204, !tbaa !11
  %call122 = call i64 @Parser.peek_kind(i64 %self121), !dbg !204
  %eq123 = icmp eq i64 %call122, 10, !dbg !204
  %eq.i64124 = zext i1 %eq123 to i64, !dbg !204
  %and.r125 = trunc i64 %eq.i64124 to i1, !dbg !204
  br label %and.merge120, !dbg !204

and.merge120:                                     ; preds = %and.rhs119, %else109
  %and126 = phi i64 [ 0, %else109 ], [ %eq.i64124, %and.rhs119 ], !dbg !204
  %cond127 = trunc i64 %and126 to i1, !dbg !204
  br i1 %cond127, label %then128, label %else129, !dbg !204

then128:                                          ; preds = %and.merge120
  %self131 = load i64, ptr %self, align 8, !dbg !205, !tbaa !11
  %call132 = call i64 @Parser.advance_lexeme(i64 %self131), !dbg !205
  %eff_name = alloca i64, align 8, !dbg !205
  store i64 %call132, ptr %eff_name, align 8, !dbg !205
    #dbg_declare(ptr %eff_name, !170, !DIExpression(), !206)
  %methods133 = load i64, ptr %methods, align 8, !dbg !205, !tbaa !11
  %self134 = load i64, ptr %self, align 8, !dbg !205, !tbaa !11
  %member_pub135 = load i64, ptr %member_pub, align 8, !dbg !205, !tbaa !11
  %tag = call i64 @Option.Some(), !dbg !205
  %shl = shl i64 %call132, 8, !dbg !205
  %enum = or i64 %shl, %tag, !dbg !205
  %call136 = call i64 @Parser.parse_fn_decl(i64 %self134, i64 %member_pub135, i64 %enum), !dbg !205
  %call137 = call i64 @List.push(i64 %methods133, i64 %call136), !dbg !205
  br label %merge130, !dbg !205

else129:                                          ; preds = %and.merge120
  %self138 = load i64, ptr %self, align 8, !dbg !205, !tbaa !11
  %call139 = call i64 @Parser.check(i64 %self138, i64 3), !dbg !205
  %cond140 = trunc i64 %call139 to i1, !dbg !205
  br i1 %cond140, label %then141, label %else142, !dbg !205

merge130:                                         ; preds = %merge143, %then128
  %ifval276 = phi i64 [ %call137, %then128 ], [ %ifval275, %merge143 ], !dbg !195
  br label %merge110, !dbg !195

then141:                                          ; preds = %else129
  %self144 = load i64, ptr %self, align 8, !dbg !207, !tbaa !11
  %call145 = call i64 @Parser.cur_pos(i64 %self144), !dbg !207
  %field_pos = alloca i64, align 8, !dbg !207
  store i64 %call145, ptr %field_pos, align 8, !dbg !207
    #dbg_declare(ptr %field_pos, !171, !DIExpression(), !208)
  %self146 = load i64, ptr %self, align 8, !dbg !209, !tbaa !11
  %call147 = call i64 @Parser.advance_lexeme(i64 %self146), !dbg !209
  %field_name = alloca i64, align 8, !dbg !209
  store i64 %call147, ptr %field_name, align 8, !dbg !209
    #dbg_declare(ptr %field_name, !172, !DIExpression(), !210)
  %field_type = alloca i64, align 8, !dbg !211
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !211
  %field148 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !211
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), ptr %field148, align 8, !dbg !211
  %field149 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !211
  store i64 %call145, ptr %field149, align 8, !dbg !211
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !211
  %shl150 = shl i64 %struct.i64, 8, !dbg !211
  %enum151 = or i64 %shl150, 0, !dbg !211
  store i64 %enum151, ptr %field_type, align 8, !dbg !211, !tbaa !11
    #dbg_declare(ptr %field_type, !173, !DIExpression(), !212)
  %self152 = load i64, ptr %self, align 8, !dbg !211, !tbaa !11
  %call153 = call i64 @Parser.check(i64 %self152, i64 61), !dbg !211
  %cond154 = trunc i64 %call153 to i1, !dbg !211
  br i1 %cond154, label %then155, label %else156, !dbg !211

else142:                                          ; preds = %else129
  %self225 = load i64, ptr %self, align 8, !dbg !213, !tbaa !11
  %self226 = load i64, ptr %self, align 8, !dbg !213, !tbaa !11
  %call227 = call i64 @Parser.cur_pos(i64 %self226), !dbg !213
  %call228 = call i64 @Parser.error(i64 %self225, i64 %call227, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !213
  br label %while.cond229, !dbg !195

merge143:                                         ; preds = %merge271, %merge217
  %ifval275 = phi i64 [ %ifval224, %merge217 ], [ %ifval274, %merge271 ], !dbg !195
  br label %merge130, !dbg !195

then155:                                          ; preds = %then141
  %self158 = load i64, ptr %self, align 8, !dbg !211, !tbaa !11
  %call159 = call i64 @Parser.advance(i64 %self158), !dbg !211
  %self160 = load i64, ptr %self, align 8, !dbg !211, !tbaa !11
  %call161 = call i64 @Parser.is_type_start_token(i64 %self160), !dbg !211
  %cond162 = trunc i64 %call161 to i1, !dbg !211
  br i1 %cond162, label %then163, label %else164, !dbg !211

else156:                                          ; preds = %then141
  %self173 = load i64, ptr %self, align 8, !dbg !214, !tbaa !11
  %self174 = load i64, ptr %self, align 8, !dbg !214, !tbaa !11
  %call175 = call i64 @Parser.cur_pos(i64 %self174), !dbg !214
  %call176 = call i64 @Parser.error(i64 %self173, i64 %call175, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !214
  %self177 = load i64, ptr %self, align 8, !dbg !214, !tbaa !11
  %call178 = call i64 @Parser.is_type_start_token(i64 %self177), !dbg !214
  %cond179 = trunc i64 %call178 to i1, !dbg !214
  br i1 %cond179, label %then180, label %else181, !dbg !214

merge157:                                         ; preds = %merge182, %merge165
  %ifval186 = phi i64 [ %ifval172, %merge165 ], [ %ifval185, %merge182 ], !dbg !215
  %default_value = alloca i64, align 8, !dbg !216
  %etag187 = call i64 @Option.None(), !dbg !216
  store i64 %etag187, ptr %default_value, align 8, !dbg !216, !tbaa !11
    #dbg_declare(ptr %default_value, !174, !DIExpression(), !217)
  %self188 = load i64, ptr %self, align 8, !dbg !216, !tbaa !11
  %call189 = call i64 @Parser.check(i64 %self188, i64 66), !dbg !216
  %cond190 = trunc i64 %call189 to i1, !dbg !216
  br i1 %cond190, label %then191, label %else192, !dbg !216

then163:                                          ; preds = %then155
  %self166 = load i64, ptr %self, align 8, !dbg !214, !tbaa !11
  %call167 = call i64 @Parser.parse_type(i64 %self166), !dbg !214
  store i64 %call167, ptr %field_type, align 8, !dbg !214, !tbaa !11
  br label %merge165, !dbg !214

else164:                                          ; preds = %then155
  %self168 = load i64, ptr %self, align 8, !dbg !214, !tbaa !11
  %self169 = load i64, ptr %self, align 8, !dbg !214, !tbaa !11
  %call170 = call i64 @Parser.cur_pos(i64 %self169), !dbg !214
  %call171 = call i64 @Parser.error(i64 %self168, i64 %call170, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !214
  br label %merge165, !dbg !214

merge165:                                         ; preds = %else164, %then163
  %ifval172 = phi i64 [ %call167, %then163 ], [ %call171, %else164 ], !dbg !214
  br label %merge157, !dbg !214

then180:                                          ; preds = %else156
  %self183 = load i64, ptr %self, align 8, !dbg !215, !tbaa !11
  %call184 = call i64 @Parser.parse_type(i64 %self183), !dbg !215
  store i64 %call184, ptr %field_type, align 8, !dbg !215, !tbaa !11
  br label %merge182, !dbg !215

else181:                                          ; preds = %else156
  br label %merge182, !dbg !215

merge182:                                         ; preds = %else181, %then180
  %ifval185 = phi i64 [ %call184, %then180 ], [ 0, %else181 ], !dbg !215
  br label %merge157, !dbg !215

then191:                                          ; preds = %merge157
  %self194 = load i64, ptr %self, align 8, !dbg !216, !tbaa !11
  %call195 = call i64 @Parser.advance(i64 %self194), !dbg !216
  %tag196 = call i64 @Option.Some(), !dbg !213
  %self197 = load i64, ptr %self, align 8, !dbg !213, !tbaa !11
  %call198 = call i64 @Parser.parse_expr(i64 %self197), !dbg !213
  %shl199 = shl i64 %call198, 8, !dbg !213
  %enum200 = or i64 %shl199, %tag196, !dbg !213
  store i64 %enum200, ptr %default_value, align 8, !dbg !213, !tbaa !11
  br label %merge193, !dbg !213

else192:                                          ; preds = %merge157
  br label %merge193, !dbg !213

merge193:                                         ; preds = %else192, %then191
  %ifval201 = phi i64 [ %enum200, %then191 ], [ 0, %else192 ], !dbg !213
  %fields202 = load i64, ptr %fields, align 8, !dbg !213, !tbaa !11
  %struct203 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !213
  %field204 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct203, i32 0, i32 0, !dbg !213
  store i64 %call147, ptr %field204, align 8, !dbg !213
  %field205 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct203, i32 0, i32 1, !dbg !213
  store i64 %call145, ptr %field205, align 8, !dbg !213
  %field_type206 = load i64, ptr %field_type, align 8, !dbg !213, !tbaa !11
  %field207 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct203, i32 0, i32 2, !dbg !213
  store i64 %field_type206, ptr %field207, align 8, !dbg !213
  %default_value208 = load i64, ptr %default_value, align 8, !dbg !213, !tbaa !11
  %field209 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct203, i32 0, i32 3, !dbg !213
  store i64 %default_value208, ptr %field209, align 8, !dbg !213
  %struct.i64210 = ptrtoint ptr %struct203 to i64, !dbg !213
  %call211 = call i64 @List.push(i64 %fields202, i64 %struct.i64210), !dbg !213
  %self212 = load i64, ptr %self, align 8, !dbg !213, !tbaa !11
  %call213 = call i64 @Parser.check(i64 %self212, i64 59), !dbg !213
  %cond214 = trunc i64 %call213 to i1, !dbg !213
  br i1 %cond214, label %then215, label %else216, !dbg !213

then215:                                          ; preds = %merge193
  %self218 = load i64, ptr %self, align 8, !dbg !213, !tbaa !11
  %call219 = call i64 @Parser.advance(i64 %self218), !dbg !213
  %self220 = load i64, ptr %self, align 8, !dbg !213, !tbaa !11
  %call221 = call i64 @Parser.skip_newlines(i64 %self220), !dbg !213
  br label %merge217, !dbg !213

else216:                                          ; preds = %merge193
  %self222 = load i64, ptr %self, align 8, !dbg !213, !tbaa !11
  %call223 = call i64 @Parser.expect_newline(i64 %self222), !dbg !213
  br label %merge217, !dbg !213

merge217:                                         ; preds = %else216, %then215
  %ifval224 = phi i64 [ %call221, %then215 ], [ %call223, %else216 ], !dbg !213
  br label %merge143, !dbg !213

while.cond229:                                    ; preds = %while.body230, %else142
  %self232 = load i64, ptr %self, align 8, !dbg !195, !tbaa !11
  %call233 = call i64 @Parser.at_end(i64 %self232), !dbg !195
  %not.cmp234 = icmp eq i64 %call233, 0, !dbg !195
  %not235 = zext i1 %not.cmp234 to i64, !dbg !195
  %and.l236 = trunc i64 %not235 to i1, !dbg !195
  br i1 %and.l236, label %and.rhs237, label %and.merge238, !dbg !195

while.body230:                                    ; preds = %and.merge256
  %self264 = load i64, ptr %self, align 8, !dbg !195, !tbaa !11
  %call265 = call i64 @Parser.advance(i64 %self264), !dbg !195
  br label %while.cond229, !dbg !195

while.end231:                                     ; preds = %and.merge256
  %self266 = load i64, ptr %self, align 8, !dbg !195, !tbaa !11
  %call267 = call i64 @Parser.check(i64 %self266, i64 2), !dbg !195
  %cond268 = trunc i64 %call267 to i1, !dbg !195
  br i1 %cond268, label %then269, label %else270, !dbg !195

and.rhs237:                                       ; preds = %while.cond229
  %self239 = load i64, ptr %self, align 8, !dbg !195, !tbaa !11
  %call240 = call i64 @Parser.check(i64 %self239, i64 2), !dbg !195
  %not.cmp241 = icmp eq i64 %call240, 0, !dbg !195
  %not242 = zext i1 %not.cmp241 to i64, !dbg !195
  %and.r243 = trunc i64 %not242 to i1, !dbg !195
  br label %and.merge238, !dbg !195

and.merge238:                                     ; preds = %and.rhs237, %while.cond229
  %and244 = phi i64 [ 0, %while.cond229 ], [ %not242, %and.rhs237 ], !dbg !195
  %and.l245 = trunc i64 %and244 to i1, !dbg !195
  br i1 %and.l245, label %and.rhs246, label %and.merge247, !dbg !195

and.rhs246:                                       ; preds = %and.merge238
  %self248 = load i64, ptr %self, align 8, !dbg !195, !tbaa !11
  %call249 = call i64 @Parser.check(i64 %self248, i64 56), !dbg !195
  %not.cmp250 = icmp eq i64 %call249, 0, !dbg !195
  %not251 = zext i1 %not.cmp250 to i64, !dbg !195
  %and.r252 = trunc i64 %not251 to i1, !dbg !195
  br label %and.merge247, !dbg !195

and.merge247:                                     ; preds = %and.rhs246, %and.merge238
  %and253 = phi i64 [ 0, %and.merge238 ], [ %not251, %and.rhs246 ], !dbg !195
  %and.l254 = trunc i64 %and253 to i1, !dbg !195
  br i1 %and.l254, label %and.rhs255, label %and.merge256, !dbg !195

and.rhs255:                                       ; preds = %and.merge247
  %self257 = load i64, ptr %self, align 8, !dbg !195, !tbaa !11
  %call258 = call i64 @Parser.is_decl_start(i64 %self257), !dbg !195
  %not.cmp259 = icmp eq i64 %call258, 0, !dbg !195
  %not260 = zext i1 %not.cmp259 to i64, !dbg !195
  %and.r261 = trunc i64 %not260 to i1, !dbg !195
  br label %and.merge256, !dbg !195

and.merge256:                                     ; preds = %and.rhs255, %and.merge247
  %and262 = phi i64 [ 0, %and.merge247 ], [ %not260, %and.rhs255 ], !dbg !195
  %cond263 = trunc i64 %and262 to i1, !dbg !195
  br i1 %cond263, label %while.body230, label %while.end231, !dbg !195

then269:                                          ; preds = %while.end231
  %self272 = load i64, ptr %self, align 8, !dbg !195, !tbaa !11
  %call273 = call i64 @Parser.advance(i64 %self272), !dbg !195
  br label %merge271, !dbg !195

else270:                                          ; preds = %while.end231
  br label %merge271, !dbg !195

merge271:                                         ; preds = %else270, %then269
  %ifval274 = phi i64 [ %call273, %then269 ], [ 0, %else270 ], !dbg !195
  br label %merge143, !dbg !195

then285:                                          ; preds = %merge110
  %self288 = load i64, ptr %self, align 8, !dbg !195, !tbaa !11
  %self289 = load i64, ptr %self, align 8, !dbg !195, !tbaa !11
  %call290 = call i64 @Parser.cur_pos(i64 %self289), !dbg !195
  %call291 = call i64 @Parser.error(i64 %self288, i64 %call290, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !195
  %self292 = load i64, ptr %self, align 8, !dbg !195, !tbaa !11
  %call293 = call i64 @Parser.at_end(i64 %self292), !dbg !195
  %not.cmp294 = icmp eq i64 %call293, 0, !dbg !195
  %not295 = zext i1 %not.cmp294 to i64, !dbg !195
  %cond296 = trunc i64 %not295 to i1, !dbg !195
  br i1 %cond296, label %then297, label %else298, !dbg !195

else286:                                          ; preds = %merge110
  br label %merge287, !dbg !195

merge287:                                         ; preds = %else286, %merge299
  %ifval303 = phi i64 [ %ifval302, %merge299 ], [ 0, %else286 ], !dbg !195
  br label %while.cond, !dbg !195

then297:                                          ; preds = %then285
  %self300 = load i64, ptr %self, align 8, !dbg !195, !tbaa !11
  %call301 = call i64 @Parser.advance(i64 %self300), !dbg !195
  br label %merge299, !dbg !195

else298:                                          ; preds = %then285
  br label %merge299, !dbg !195

merge299:                                         ; preds = %else298, %then297
  %ifval302 = phi i64 [ %call301, %then297 ], [ 0, %else298 ], !dbg !195
  br label %merge287, !dbg !195

then307:                                          ; preds = %while.end
  %self310 = load i64, ptr %self, align 8, !dbg !195, !tbaa !11
  %call311 = call i64 @Parser.advance(i64 %self310), !dbg !195
  br label %merge309, !dbg !195

else308:                                          ; preds = %while.end
  %self312 = load i64, ptr %self, align 8, !dbg !195, !tbaa !11
  %call313 = call i64 @Parser.at_end(i64 %self312), !dbg !195
  %cond314 = trunc i64 %call313 to i1, !dbg !195
  br i1 %cond314, label %then315, label %else316, !dbg !195

merge309:                                         ; preds = %merge317, %then307
  %ifval323 = phi i64 [ %call311, %then307 ], [ %ifval322, %merge317 ], !dbg !195
  %struct324 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !218
  %is_pub325 = load i64, ptr %is_pub, align 8, !dbg !218, !tbaa !11
  %field326 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct324, i32 0, i32 0, !dbg !218
  store i64 %is_pub325, ptr %field326, align 8, !dbg !218
  %field327 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct324, i32 0, i32 1, !dbg !218
  store i64 %call, ptr %field327, align 8, !dbg !218
  %name328 = load i64, ptr %name, align 8, !dbg !218, !tbaa !11
  %field329 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct324, i32 0, i32 2, !dbg !218
  store i64 %name328, ptr %field329, align 8, !dbg !218
  %field330 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct324, i32 0, i32 3, !dbg !218
  store i64 %call11, ptr %field330, align 8, !dbg !218
  %fields331 = load i64, ptr %fields, align 8, !dbg !218, !tbaa !11
  %field332 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct324, i32 0, i32 4, !dbg !218
  store i64 %fields331, ptr %field332, align 8, !dbg !218
  %methods333 = load i64, ptr %methods, align 8, !dbg !218, !tbaa !11
  %field334 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct324, i32 0, i32 5, !dbg !218
  store i64 %methods333, ptr %field334, align 8, !dbg !218
  %embeds335 = load i64, ptr %embeds, align 8, !dbg !218, !tbaa !11
  %field336 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct324, i32 0, i32 6, !dbg !218
  store i64 %embeds335, ptr %field336, align 8, !dbg !218
  %packed337 = load i64, ptr %packed, align 8, !dbg !218, !tbaa !11
  %field338 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct324, i32 0, i32 7, !dbg !218
  store i64 %packed337, ptr %field338, align 8, !dbg !218
  %endianness339 = load i64, ptr %endianness, align 8, !dbg !218, !tbaa !11
  %field340 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct324, i32 0, i32 8, !dbg !218
  store i64 %endianness339, ptr %field340, align 8, !dbg !218
  %alignment341 = load i64, ptr %alignment, align 8, !dbg !218, !tbaa !11
  %field342 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct324, i32 0, i32 9, !dbg !218
  store i64 %alignment341, ptr %field342, align 8, !dbg !218
  %size_assert343 = load i64, ptr %size_assert, align 8, !dbg !218, !tbaa !11
  %field344 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct324, i32 0, i32 10, !dbg !218
  store i64 %size_assert343, ptr %field344, align 8, !dbg !218
  %annotations345 = load i64, ptr %annotations, align 8, !dbg !218, !tbaa !11
  %field346 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct324, i32 0, i32 11, !dbg !218
  store i64 %annotations345, ptr %field346, align 8, !dbg !218
  %struct.i64347 = ptrtoint ptr %struct324 to i64, !dbg !218
  ret i64 %struct.i64347, !dbg !218

then315:                                          ; preds = %else308
  %self318 = load i64, ptr %self, align 8, !dbg !195, !tbaa !11
  %concat319 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !195
  %concat320 = call i64 @__vela_string_concat(i64 %concat319, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !195
  %call321 = call i64 @Parser.error(i64 %self318, i64 %call, i64 %concat320), !dbg !195
  br label %merge317, !dbg !195

else316:                                          ; preds = %else308
  br label %merge317, !dbg !195

merge317:                                         ; preds = %else316, %then315
  %ifval322 = phi i64 [ %call321, %then315 ], [ 0, %else316 ], !dbg !195
  br label %merge309, !dbg !195
}

define i64 @Parser.warn_unsupported_annotations(i64 %0, i64 %1) !dbg !219 {
entry:
  %self = alloca i64, align 8, !dbg !220
  store i64 %0, ptr %self, align 8, !dbg !220
  %kind = alloca i64, align 8, !dbg !220
  store i64 %1, ptr %kind, align 8, !dbg !220
  %self1 = load i64, ptr %self, align 8, !dbg !220, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !220
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !220
  %pending_annotations = load i64, ptr %field, align 8, !dbg !220
  %call = call i64 @List.len(i64 %pending_annotations), !dbg !220
  %gt = icmp sgt i64 %call, 0, !dbg !220
  %gt.i64 = zext i1 %gt to i64, !dbg !220
  %cond = trunc i64 %gt.i64 to i1, !dbg !220
  br i1 %cond, label %then, label %else, !dbg !220

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !220, !tbaa !11
  %self3 = load i64, ptr %self, align 8, !dbg !220, !tbaa !11
  %call4 = call i64 @Parser.cur_pos(i64 %self3), !dbg !220
  %call5 = call i64 @Parser.error(i64 %self2, i64 %call4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !220
  %call6 = call i64 @List.new(), !dbg !224
  %self7 = load i64, ptr %self, align 8, !dbg !224, !tbaa !11
  %s.ptr8 = inttoptr i64 %self7 to ptr, !dbg !224
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 7, !dbg !224
  store i64 %call6, ptr %field9, align 8, !dbg !224
  br label %merge, !dbg !224

else:                                             ; preds = %entry
  br label %merge, !dbg !224

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ 0, %else ], !dbg !224
  ret i64 %ifval, !dbg !224
}

define i64 @Parser.parse_enum_decl(i64 %0, i64 %1) !dbg !225 {
entry:
  %self = alloca i64, align 8, !dbg !218
  store i64 %0, ptr %self, align 8, !dbg !218
  %is_pub = alloca i64, align 8, !dbg !218
  store i64 %1, ptr %is_pub, align 8, !dbg !218
  %self1 = load i64, ptr %self, align 8, !dbg !238, !tbaa !11
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 14), !dbg !238
  %enum_pos = alloca i64, align 8, !dbg !238
  store i64 %call, ptr %enum_pos, align 8, !dbg !238
    #dbg_declare(ptr %enum_pos, !227, !DIExpression(), !239)
  %name = alloca i64, align 8, !dbg !240
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !240, !tbaa !11
    #dbg_declare(ptr %name, !228, !DIExpression(), !241)
  %self2 = load i64, ptr %self, align 8, !dbg !240, !tbaa !11
  %call3 = call i64 @Parser.check(i64 %self2, i64 3), !dbg !240
  %cond = trunc i64 %call3 to i1, !dbg !240
  br i1 %cond, label %then, label %else, !dbg !240

then:                                             ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !242, !tbaa !11
  %call5 = call i64 @Parser.advance_lexeme(i64 %self4), !dbg !242
  store i64 %call5, ptr %name, align 8, !dbg !242, !tbaa !11
  br label %merge, !dbg !242

else:                                             ; preds = %entry
  %self6 = load i64, ptr %self, align 8, !dbg !242, !tbaa !11
  %self7 = load i64, ptr %self, align 8, !dbg !242, !tbaa !11
  %call8 = call i64 @Parser.cur_pos(i64 %self7), !dbg !242
  %call9 = call i64 @Parser.error(i64 %self6, i64 %call8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !242
  br label %merge, !dbg !242

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call5, %then ], [ %call9, %else ], !dbg !242
  %self10 = load i64, ptr %self, align 8, !dbg !243, !tbaa !11
  %call11 = call i64 @Parser.parse_type_params(i64 %self10), !dbg !243
  %type_params = alloca i64, align 8, !dbg !243
  store i64 %call11, ptr %type_params, align 8, !dbg !243
    #dbg_declare(ptr %type_params, !229, !DIExpression(), !244)
  %self12 = load i64, ptr %self, align 8, !dbg !243, !tbaa !11
  %call13 = call i64 @Parser.skip_newlines(i64 %self12), !dbg !243
  %self14 = load i64, ptr %self, align 8, !dbg !243, !tbaa !11
  %call15 = call i64 @Parser.expect(i64 %self14, i64 55), !dbg !243
  %self16 = load i64, ptr %self, align 8, !dbg !243, !tbaa !11
  %call17 = call i64 @Parser.skip_newlines(i64 %self16), !dbg !243
  %variants = alloca i64, align 8, !dbg !245
  %call18 = call i64 @List.new(), !dbg !245
  store i64 %call18, ptr %variants, align 8, !dbg !245, !tbaa !11
    #dbg_declare(ptr %variants, !230, !DIExpression(), !246)
  %rb = alloca i64, align 8, !dbg !247
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !247
    #dbg_declare(ptr %rb, !231, !DIExpression(), !248)
  %steps = alloca i64, align 8, !dbg !249
  store i64 0, ptr %steps, align 8, !dbg !249, !tbaa !11
    #dbg_declare(ptr %steps, !232, !DIExpression(), !250)
  br label %while.cond, !dbg !251

while.cond:                                       ; preds = %merge249, %merge125, %merge
  %self19 = load i64, ptr %self, align 8, !dbg !251, !tbaa !11
  %call20 = call i64 @Parser.at_end(i64 %self19), !dbg !251
  %not.cmp = icmp eq i64 %call20, 0, !dbg !251
  %not = zext i1 %not.cmp to i64, !dbg !251
  %cond21 = trunc i64 %not to i1, !dbg !251
  br i1 %cond21, label %while.body, label %while.end, !dbg !251

while.body:                                       ; preds = %while.cond
  %steps22 = load i64, ptr %steps, align 8, !dbg !251, !tbaa !11
  %ge = icmp sge i64 %steps22, 20000, !dbg !251
  %ge.i64 = zext i1 %ge to i64, !dbg !251
  %cond23 = trunc i64 %ge.i64 to i1, !dbg !251
  br i1 %cond23, label %then24, label %else25, !dbg !251

while.end:                                        ; preds = %then45, %then37, %then24, %while.cond
  %self266 = load i64, ptr %self, align 8, !dbg !252, !tbaa !11
  %call267 = call i64 @Parser.check(i64 %self266, i64 56), !dbg !252
  %cond268 = trunc i64 %call267 to i1, !dbg !252
  br i1 %cond268, label %then269, label %else270, !dbg !252

then24:                                           ; preds = %while.body
  %self27 = load i64, ptr %self, align 8, !dbg !251, !tbaa !11
  %self28 = load i64, ptr %self, align 8, !dbg !251, !tbaa !11
  %call29 = call i64 @Parser.cur_pos(i64 %self28), !dbg !251
  %call30 = call i64 @Parser.error(i64 %self27, i64 %call29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !251
  br label %while.end, !dbg !253

else25:                                           ; preds = %while.body
  br label %merge26, !dbg !253

merge26:                                          ; preds = %else25, %post.break
  %ifval31 = phi i64 [ 0, %post.break ], [ 0, %else25 ], !dbg !253
  %cur = load i64, ptr %steps, align 8, !dbg !254
  %addaug = add i64 %cur, 1, !dbg !254
  store i64 %addaug, ptr %steps, align 8, !dbg !254, !tbaa !11
  %self32 = load i64, ptr %self, align 8, !dbg !254, !tbaa !11
  %call33 = call i64 @Parser.skip_newlines(i64 %self32), !dbg !254
  %self34 = load i64, ptr %self, align 8, !dbg !254, !tbaa !11
  %call35 = call i64 @Parser.check(i64 %self34, i64 56), !dbg !254
  %cond36 = trunc i64 %call35 to i1, !dbg !254
  br i1 %cond36, label %then37, label %else38, !dbg !254

post.break:                                       ; No predecessors!
  br label %merge26, !dbg !253

then37:                                           ; preds = %merge26
  br label %while.end, !dbg !255

else38:                                           ; preds = %merge26
  br label %merge39, !dbg !255

merge39:                                          ; preds = %else38, %post.break40
  %ifval41 = phi i64 [ 0, %post.break40 ], [ 0, %else38 ], !dbg !255
  %self42 = load i64, ptr %self, align 8, !dbg !255, !tbaa !11
  %call43 = call i64 @Parser.is_decl_start(i64 %self42), !dbg !255
  %cond44 = trunc i64 %call43 to i1, !dbg !255
  br i1 %cond44, label %then45, label %else46, !dbg !255

post.break40:                                     ; No predecessors!
  br label %merge39, !dbg !255

then45:                                           ; preds = %merge39
  %self48 = load i64, ptr %self, align 8, !dbg !255, !tbaa !11
  %self49 = load i64, ptr %self, align 8, !dbg !255, !tbaa !11
  %call50 = call i64 @Parser.cur_pos(i64 %self49), !dbg !255
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !255
  %concat51 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !255
  %call52 = call i64 @Parser.error(i64 %self48, i64 %call50, i64 %concat51), !dbg !255
  br label %while.end, !dbg !256

else46:                                           ; preds = %merge39
  br label %merge47, !dbg !256

merge47:                                          ; preds = %else46, %post.break53
  %ifval54 = phi i64 [ 0, %post.break53 ], [ 0, %else46 ], !dbg !256
  %self55 = load i64, ptr %self, align 8, !dbg !257, !tbaa !11
  %s.ptr = inttoptr i64 %self55 to ptr, !dbg !257
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !257
  %pos = load i64, ptr %field, align 8, !dbg !257
  %before = alloca i64, align 8, !dbg !257
  store i64 %pos, ptr %before, align 8, !dbg !257
    #dbg_declare(ptr %before, !233, !DIExpression(), !258)
  %self56 = load i64, ptr %self, align 8, !dbg !257, !tbaa !11
  %call57 = call i64 @Parser.check(i64 %self56, i64 3), !dbg !257
  %not.cmp58 = icmp eq i64 %call57, 0, !dbg !257
  %not59 = zext i1 %not.cmp58 to i64, !dbg !257
  %cond60 = trunc i64 %not59 to i1, !dbg !257
  br i1 %cond60, label %then61, label %else62, !dbg !257

post.break53:                                     ; No predecessors!
  br label %merge47, !dbg !256

then61:                                           ; preds = %merge47
  %self64 = load i64, ptr %self, align 8, !dbg !257, !tbaa !11
  %self65 = load i64, ptr %self, align 8, !dbg !257, !tbaa !11
  %call66 = call i64 @Parser.cur_pos(i64 %self65), !dbg !257
  %call67 = call i64 @Parser.error(i64 %self64, i64 %call66, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !257
  br label %while.cond68, !dbg !259

else62:                                           ; preds = %merge47
  br label %merge63, !dbg !260

merge63:                                          ; preds = %else62, %post.cont
  %ifval129 = phi i64 [ 0, %post.cont ], [ 0, %else62 ], !dbg !260
  %self130 = load i64, ptr %self, align 8, !dbg !261, !tbaa !11
  %call131 = call i64 @Parser.cur_pos(i64 %self130), !dbg !261
  %variant_pos = alloca i64, align 8, !dbg !261
  store i64 %call131, ptr %variant_pos, align 8, !dbg !261
    #dbg_declare(ptr %variant_pos, !234, !DIExpression(), !262)
  %self132 = load i64, ptr %self, align 8, !dbg !263, !tbaa !11
  %call133 = call i64 @Parser.advance_lexeme(i64 %self132), !dbg !263
  %variant_name = alloca i64, align 8, !dbg !263
  store i64 %call133, ptr %variant_name, align 8, !dbg !263
    #dbg_declare(ptr %variant_name, !235, !DIExpression(), !264)
  %types = alloca i64, align 8, !dbg !265
  %call134 = call i64 @List.new(), !dbg !265
  store i64 %call134, ptr %types, align 8, !dbg !265, !tbaa !11
    #dbg_declare(ptr %types, !236, !DIExpression(), !266)
  %self135 = load i64, ptr %self, align 8, !dbg !265, !tbaa !11
  %call136 = call i64 @Parser.check(i64 %self135, i64 53), !dbg !265
  %cond137 = trunc i64 %call136 to i1, !dbg !265
  br i1 %cond137, label %then138, label %else139, !dbg !265

while.cond68:                                     ; preds = %while.body69, %then61
  %self71 = load i64, ptr %self, align 8, !dbg !259, !tbaa !11
  %call72 = call i64 @Parser.at_end(i64 %self71), !dbg !259
  %not.cmp73 = icmp eq i64 %call72, 0, !dbg !259
  %not74 = zext i1 %not.cmp73 to i64, !dbg !259
  %and.l = trunc i64 %not74 to i1, !dbg !259
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !259

while.body69:                                     ; preds = %and.merge90
  %self98 = load i64, ptr %self, align 8, !dbg !259, !tbaa !11
  %call99 = call i64 @Parser.advance(i64 %self98), !dbg !259
  br label %while.cond68, !dbg !259

while.end70:                                      ; preds = %and.merge90
  %self100 = load i64, ptr %self, align 8, !dbg !259, !tbaa !11
  %call101 = call i64 @Parser.check(i64 %self100, i64 2), !dbg !259
  %cond102 = trunc i64 %call101 to i1, !dbg !259
  br i1 %cond102, label %then103, label %else104, !dbg !259

and.rhs:                                          ; preds = %while.cond68
  %self75 = load i64, ptr %self, align 8, !dbg !259, !tbaa !11
  %call76 = call i64 @Parser.check(i64 %self75, i64 2), !dbg !259
  %not.cmp77 = icmp eq i64 %call76, 0, !dbg !259
  %not78 = zext i1 %not.cmp77 to i64, !dbg !259
  %and.r = trunc i64 %not78 to i1, !dbg !259
  br label %and.merge, !dbg !259

and.merge:                                        ; preds = %and.rhs, %while.cond68
  %and = phi i64 [ 0, %while.cond68 ], [ %not78, %and.rhs ], !dbg !259
  %and.l79 = trunc i64 %and to i1, !dbg !259
  br i1 %and.l79, label %and.rhs80, label %and.merge81, !dbg !259

and.rhs80:                                        ; preds = %and.merge
  %self82 = load i64, ptr %self, align 8, !dbg !259, !tbaa !11
  %call83 = call i64 @Parser.check(i64 %self82, i64 56), !dbg !259
  %not.cmp84 = icmp eq i64 %call83, 0, !dbg !259
  %not85 = zext i1 %not.cmp84 to i64, !dbg !259
  %and.r86 = trunc i64 %not85 to i1, !dbg !259
  br label %and.merge81, !dbg !259

and.merge81:                                      ; preds = %and.rhs80, %and.merge
  %and87 = phi i64 [ 0, %and.merge ], [ %not85, %and.rhs80 ], !dbg !259
  %and.l88 = trunc i64 %and87 to i1, !dbg !259
  br i1 %and.l88, label %and.rhs89, label %and.merge90, !dbg !259

and.rhs89:                                        ; preds = %and.merge81
  %self91 = load i64, ptr %self, align 8, !dbg !259, !tbaa !11
  %call92 = call i64 @Parser.is_decl_start(i64 %self91), !dbg !259
  %not.cmp93 = icmp eq i64 %call92, 0, !dbg !259
  %not94 = zext i1 %not.cmp93 to i64, !dbg !259
  %and.r95 = trunc i64 %not94 to i1, !dbg !259
  br label %and.merge90, !dbg !259

and.merge90:                                      ; preds = %and.rhs89, %and.merge81
  %and96 = phi i64 [ 0, %and.merge81 ], [ %not94, %and.rhs89 ], !dbg !259
  %cond97 = trunc i64 %and96 to i1, !dbg !259
  br i1 %cond97, label %while.body69, label %while.end70, !dbg !259

then103:                                          ; preds = %while.end70
  %self106 = load i64, ptr %self, align 8, !dbg !259, !tbaa !11
  %call107 = call i64 @Parser.advance(i64 %self106), !dbg !259
  br label %merge105, !dbg !259

else104:                                          ; preds = %while.end70
  br label %merge105, !dbg !259

merge105:                                         ; preds = %else104, %then103
  %ifval108 = phi i64 [ %call107, %then103 ], [ 0, %else104 ], !dbg !259
  %self109 = load i64, ptr %self, align 8, !dbg !259, !tbaa !11
  %s.ptr110 = inttoptr i64 %self109 to ptr, !dbg !259
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr110, i32 0, i32 1, !dbg !259
  %pos112 = load i64, ptr %field111, align 8, !dbg !259
  %eq = icmp eq i64 %pos112, %pos, !dbg !259
  %eq.i64 = zext i1 %eq to i64, !dbg !259
  %and.l113 = trunc i64 %eq.i64 to i1, !dbg !259
  br i1 %and.l113, label %and.rhs114, label %and.merge115, !dbg !259

and.rhs114:                                       ; preds = %merge105
  %self116 = load i64, ptr %self, align 8, !dbg !259, !tbaa !11
  %call117 = call i64 @Parser.at_end(i64 %self116), !dbg !259
  %not.cmp118 = icmp eq i64 %call117, 0, !dbg !259
  %not119 = zext i1 %not.cmp118 to i64, !dbg !259
  %and.r120 = trunc i64 %not119 to i1, !dbg !259
  br label %and.merge115, !dbg !259

and.merge115:                                     ; preds = %and.rhs114, %merge105
  %and121 = phi i64 [ 0, %merge105 ], [ %not119, %and.rhs114 ], !dbg !259
  %cond122 = trunc i64 %and121 to i1, !dbg !259
  br i1 %cond122, label %then123, label %else124, !dbg !259

then123:                                          ; preds = %and.merge115
  %self126 = load i64, ptr %self, align 8, !dbg !259, !tbaa !11
  %call127 = call i64 @Parser.advance(i64 %self126), !dbg !259
  br label %merge125, !dbg !259

else124:                                          ; preds = %and.merge115
  br label %merge125, !dbg !259

merge125:                                         ; preds = %else124, %then123
  %ifval128 = phi i64 [ %call127, %then123 ], [ 0, %else124 ], !dbg !259
  br label %while.cond, !dbg !260

post.cont:                                        ; No predecessors!
  br label %merge63, !dbg !260

then138:                                          ; preds = %merge63
  %self141 = load i64, ptr %self, align 8, !dbg !265, !tbaa !11
  %call142 = call i64 @Parser.advance(i64 %self141), !dbg !265
  %tuple_steps = alloca i64, align 8, !dbg !267
  store i64 0, ptr %tuple_steps, align 8, !dbg !267, !tbaa !11
    #dbg_declare(ptr %tuple_steps, !237, !DIExpression(), !268)
  br label %while.cond143, !dbg !269

else139:                                          ; preds = %merge63
  br label %merge140, !dbg !252

merge140:                                         ; preds = %else139, %while.end145
  %ifval220 = phi i64 [ %call219, %while.end145 ], [ 0, %else139 ], !dbg !252
  %variants221 = load i64, ptr %variants, align 8, !dbg !252, !tbaa !11
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !252
  %field222 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !252
  store i64 %call133, ptr %field222, align 8, !dbg !252
  %field223 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !252
  store i64 %call131, ptr %field223, align 8, !dbg !252
  %types224 = load i64, ptr %types, align 8, !dbg !252, !tbaa !11
  %field225 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !252
  store i64 %types224, ptr %field225, align 8, !dbg !252
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !252
  %call226 = call i64 @List.push(i64 %variants221, i64 %struct.i64), !dbg !252
  %self227 = load i64, ptr %self, align 8, !dbg !252, !tbaa !11
  %call228 = call i64 @Parser.check(i64 %self227, i64 59), !dbg !252
  %cond229 = trunc i64 %call228 to i1, !dbg !252
  br i1 %cond229, label %then230, label %else231, !dbg !252

while.cond143:                                    ; preds = %merge197, %then138
  %self146 = load i64, ptr %self, align 8, !dbg !269, !tbaa !11
  %call147 = call i64 @Parser.check(i64 %self146, i64 54), !dbg !269
  %not.cmp148 = icmp eq i64 %call147, 0, !dbg !269
  %not149 = zext i1 %not.cmp148 to i64, !dbg !269
  %and.l150 = trunc i64 %not149 to i1, !dbg !269
  br i1 %and.l150, label %and.rhs151, label %and.merge152, !dbg !269

while.body144:                                    ; preds = %and.merge152
  %tuple_steps160 = load i64, ptr %tuple_steps, align 8, !dbg !269, !tbaa !11
  %ge161 = icmp sge i64 %tuple_steps160, 512, !dbg !269
  %ge.i64162 = zext i1 %ge161 to i64, !dbg !269
  %cond163 = trunc i64 %ge.i64162 to i1, !dbg !269
  br i1 %cond163, label %then164, label %else165, !dbg !269

while.end145:                                     ; preds = %then186, %then164, %and.merge152
  %self218 = load i64, ptr %self, align 8, !dbg !252, !tbaa !11
  %call219 = call i64 @Parser.expect(i64 %self218, i64 54), !dbg !252
  br label %merge140, !dbg !252

and.rhs151:                                       ; preds = %while.cond143
  %self153 = load i64, ptr %self, align 8, !dbg !269, !tbaa !11
  %call154 = call i64 @Parser.at_end(i64 %self153), !dbg !269
  %not.cmp155 = icmp eq i64 %call154, 0, !dbg !269
  %not156 = zext i1 %not.cmp155 to i64, !dbg !269
  %and.r157 = trunc i64 %not156 to i1, !dbg !269
  br label %and.merge152, !dbg !269

and.merge152:                                     ; preds = %and.rhs151, %while.cond143
  %and158 = phi i64 [ 0, %while.cond143 ], [ %not156, %and.rhs151 ], !dbg !269
  %cond159 = trunc i64 %and158 to i1, !dbg !269
  br i1 %cond159, label %while.body144, label %while.end145, !dbg !269

then164:                                          ; preds = %while.body144
  %self167 = load i64, ptr %self, align 8, !dbg !269, !tbaa !11
  %self168 = load i64, ptr %self, align 8, !dbg !269, !tbaa !11
  %call169 = call i64 @Parser.cur_pos(i64 %self168), !dbg !269
  %call170 = call i64 @Parser.error(i64 %self167, i64 %call169, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !269
  br label %while.end145, !dbg !270

else165:                                          ; preds = %while.body144
  br label %merge166, !dbg !270

merge166:                                         ; preds = %else165, %post.break171
  %ifval172 = phi i64 [ 0, %post.break171 ], [ 0, %else165 ], !dbg !270
  %cur173 = load i64, ptr %tuple_steps, align 8, !dbg !271
  %addaug174 = add i64 %cur173, 1, !dbg !271
  store i64 %addaug174, ptr %tuple_steps, align 8, !dbg !271, !tbaa !11
  %types175 = load i64, ptr %types, align 8, !dbg !271, !tbaa !11
  %call176 = call i64 @List.len(i64 %types175), !dbg !271
  %gt = icmp sgt i64 %call176, 0, !dbg !271
  %gt.i64 = zext i1 %gt to i64, !dbg !271
  %cond177 = trunc i64 %gt.i64 to i1, !dbg !271
  br i1 %cond177, label %then178, label %else179, !dbg !271

post.break171:                                    ; No predecessors!
  br label %merge166, !dbg !270

then178:                                          ; preds = %merge166
  %self181 = load i64, ptr %self, align 8, !dbg !271, !tbaa !11
  %call182 = call i64 @Parser.expect(i64 %self181, i64 59), !dbg !271
  %self183 = load i64, ptr %self, align 8, !dbg !271, !tbaa !11
  %call184 = call i64 @Parser.check(i64 %self183, i64 54), !dbg !271
  %cond185 = trunc i64 %call184 to i1, !dbg !271
  br i1 %cond185, label %then186, label %else187, !dbg !271

else179:                                          ; preds = %merge166
  br label %merge180, !dbg !252

merge180:                                         ; preds = %else179, %merge188
  %ifval191 = phi i64 [ %ifval190, %merge188 ], [ 0, %else179 ], !dbg !252
  %self192 = load i64, ptr %self, align 8, !dbg !252, !tbaa !11
  %call193 = call i64 @Parser.is_type_start_token(i64 %self192), !dbg !252
  %cond194 = trunc i64 %call193 to i1, !dbg !252
  br i1 %cond194, label %then195, label %else196, !dbg !252

then186:                                          ; preds = %then178
  br label %while.end145, !dbg !252

else187:                                          ; preds = %then178
  br label %merge188, !dbg !252

merge188:                                         ; preds = %else187, %post.break189
  %ifval190 = phi i64 [ 0, %post.break189 ], [ 0, %else187 ], !dbg !252
  br label %merge180, !dbg !252

post.break189:                                    ; No predecessors!
  br label %merge188, !dbg !252

then195:                                          ; preds = %merge180
  %types198 = load i64, ptr %types, align 8, !dbg !252, !tbaa !11
  %self199 = load i64, ptr %self, align 8, !dbg !252, !tbaa !11
  %call200 = call i64 @Parser.parse_type(i64 %self199), !dbg !252
  %call201 = call i64 @List.push(i64 %types198, i64 %call200), !dbg !252
  br label %merge197, !dbg !252

else196:                                          ; preds = %merge180
  %self202 = load i64, ptr %self, align 8, !dbg !252, !tbaa !11
  %self203 = load i64, ptr %self, align 8, !dbg !252, !tbaa !11
  %call204 = call i64 @Parser.cur_pos(i64 %self203), !dbg !252
  %call205 = call i64 @Parser.error(i64 %self202, i64 %call204, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !252
  %self206 = load i64, ptr %self, align 8, !dbg !252, !tbaa !11
  %call207 = call i64 @Parser.at_end(i64 %self206), !dbg !252
  %not.cmp208 = icmp eq i64 %call207, 0, !dbg !252
  %not209 = zext i1 %not.cmp208 to i64, !dbg !252
  %cond210 = trunc i64 %not209 to i1, !dbg !252
  br i1 %cond210, label %then211, label %else212, !dbg !252

merge197:                                         ; preds = %merge213, %then195
  %ifval217 = phi i64 [ %call201, %then195 ], [ %ifval216, %merge213 ], !dbg !252
  br label %while.cond143, !dbg !252

then211:                                          ; preds = %else196
  %self214 = load i64, ptr %self, align 8, !dbg !252, !tbaa !11
  %call215 = call i64 @Parser.advance(i64 %self214), !dbg !252
  br label %merge213, !dbg !252

else212:                                          ; preds = %else196
  br label %merge213, !dbg !252

merge213:                                         ; preds = %else212, %then211
  %ifval216 = phi i64 [ %call215, %then211 ], [ 0, %else212 ], !dbg !252
  br label %merge197, !dbg !252

then230:                                          ; preds = %merge140
  %self233 = load i64, ptr %self, align 8, !dbg !252, !tbaa !11
  %call234 = call i64 @Parser.advance(i64 %self233), !dbg !252
  %self235 = load i64, ptr %self, align 8, !dbg !252, !tbaa !11
  %call236 = call i64 @Parser.skip_newlines(i64 %self235), !dbg !252
  br label %merge232, !dbg !252

else231:                                          ; preds = %merge140
  %self237 = load i64, ptr %self, align 8, !dbg !252, !tbaa !11
  %call238 = call i64 @Parser.expect_newline(i64 %self237), !dbg !252
  br label %merge232, !dbg !252

merge232:                                         ; preds = %else231, %then230
  %ifval239 = phi i64 [ %call236, %then230 ], [ %call238, %else231 ], !dbg !252
  %self240 = load i64, ptr %self, align 8, !dbg !252, !tbaa !11
  %s.ptr241 = inttoptr i64 %self240 to ptr, !dbg !252
  %field242 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr241, i32 0, i32 1, !dbg !252
  %pos243 = load i64, ptr %field242, align 8, !dbg !252
  %eq244 = icmp eq i64 %pos243, %pos, !dbg !252
  %eq.i64245 = zext i1 %eq244 to i64, !dbg !252
  %cond246 = trunc i64 %eq.i64245 to i1, !dbg !252
  br i1 %cond246, label %then247, label %else248, !dbg !252

then247:                                          ; preds = %merge232
  %self250 = load i64, ptr %self, align 8, !dbg !252, !tbaa !11
  %self251 = load i64, ptr %self, align 8, !dbg !252, !tbaa !11
  %call252 = call i64 @Parser.cur_pos(i64 %self251), !dbg !252
  %call253 = call i64 @Parser.error(i64 %self250, i64 %call252, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !252
  %self254 = load i64, ptr %self, align 8, !dbg !252, !tbaa !11
  %call255 = call i64 @Parser.at_end(i64 %self254), !dbg !252
  %not.cmp256 = icmp eq i64 %call255, 0, !dbg !252
  %not257 = zext i1 %not.cmp256 to i64, !dbg !252
  %cond258 = trunc i64 %not257 to i1, !dbg !252
  br i1 %cond258, label %then259, label %else260, !dbg !252

else248:                                          ; preds = %merge232
  br label %merge249, !dbg !252

merge249:                                         ; preds = %else248, %merge261
  %ifval265 = phi i64 [ %ifval264, %merge261 ], [ 0, %else248 ], !dbg !252
  br label %while.cond, !dbg !252

then259:                                          ; preds = %then247
  %self262 = load i64, ptr %self, align 8, !dbg !252, !tbaa !11
  %call263 = call i64 @Parser.advance(i64 %self262), !dbg !252
  br label %merge261, !dbg !252

else260:                                          ; preds = %then247
  br label %merge261, !dbg !252

merge261:                                         ; preds = %else260, %then259
  %ifval264 = phi i64 [ %call263, %then259 ], [ 0, %else260 ], !dbg !252
  br label %merge249, !dbg !252

then269:                                          ; preds = %while.end
  %self272 = load i64, ptr %self, align 8, !dbg !252, !tbaa !11
  %call273 = call i64 @Parser.advance(i64 %self272), !dbg !252
  br label %merge271, !dbg !252

else270:                                          ; preds = %while.end
  %self274 = load i64, ptr %self, align 8, !dbg !252, !tbaa !11
  %call275 = call i64 @Parser.at_end(i64 %self274), !dbg !252
  %cond276 = trunc i64 %call275 to i1, !dbg !252
  br i1 %cond276, label %then277, label %else278, !dbg !252

merge271:                                         ; preds = %merge279, %then269
  %ifval285 = phi i64 [ %call273, %then269 ], [ %ifval284, %merge279 ], !dbg !252
  %struct286 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !272
  %is_pub287 = load i64, ptr %is_pub, align 8, !dbg !272, !tbaa !11
  %field288 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct286, i32 0, i32 0, !dbg !272
  store i64 %is_pub287, ptr %field288, align 8, !dbg !272
  %field289 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct286, i32 0, i32 1, !dbg !272
  store i64 %call, ptr %field289, align 8, !dbg !272
  %name290 = load i64, ptr %name, align 8, !dbg !272, !tbaa !11
  %field291 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct286, i32 0, i32 2, !dbg !272
  store i64 %name290, ptr %field291, align 8, !dbg !272
  %field292 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct286, i32 0, i32 3, !dbg !272
  store i64 %call11, ptr %field292, align 8, !dbg !272
  %variants293 = load i64, ptr %variants, align 8, !dbg !272, !tbaa !11
  %field294 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct286, i32 0, i32 4, !dbg !272
  store i64 %variants293, ptr %field294, align 8, !dbg !272
  %struct.i64295 = ptrtoint ptr %struct286 to i64, !dbg !272
  ret i64 %struct.i64295, !dbg !272

then277:                                          ; preds = %else270
  %self280 = load i64, ptr %self, align 8, !dbg !252, !tbaa !11
  %concat281 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !252
  %concat282 = call i64 @__vela_string_concat(i64 %concat281, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !252
  %call283 = call i64 @Parser.error(i64 %self280, i64 %call, i64 %concat282), !dbg !252
  br label %merge279, !dbg !252

else278:                                          ; preds = %else270
  br label %merge279, !dbg !252

merge279:                                         ; preds = %else278, %then277
  %ifval284 = phi i64 [ %call283, %then277 ], [ 0, %else278 ], !dbg !252
  br label %merge271, !dbg !252
}

define i64 @Parser.parse_bitfield_decl(i64 %0, i64 %1) !dbg !273 {
entry:
  %self = alloca i64, align 8, !dbg !272
  store i64 %0, ptr %self, align 8, !dbg !272
  %is_pub = alloca i64, align 8, !dbg !272
  store i64 %1, ptr %is_pub, align 8, !dbg !272
  %self1 = load i64, ptr %self, align 8, !dbg !287, !tbaa !11
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 15), !dbg !287
  %bf_pos = alloca i64, align 8, !dbg !287
  store i64 %call, ptr %bf_pos, align 8, !dbg !287
    #dbg_declare(ptr %bf_pos, !275, !DIExpression(), !288)
  %name = alloca i64, align 8, !dbg !289
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !289, !tbaa !11
    #dbg_declare(ptr %name, !276, !DIExpression(), !290)
  %self2 = load i64, ptr %self, align 8, !dbg !289, !tbaa !11
  %call3 = call i64 @Parser.check(i64 %self2, i64 3), !dbg !289
  %cond = trunc i64 %call3 to i1, !dbg !289
  br i1 %cond, label %then, label %else, !dbg !289

then:                                             ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !291, !tbaa !11
  %call5 = call i64 @Parser.advance_lexeme(i64 %self4), !dbg !291
  store i64 %call5, ptr %name, align 8, !dbg !291, !tbaa !11
  br label %merge, !dbg !291

else:                                             ; preds = %entry
  %self6 = load i64, ptr %self, align 8, !dbg !291, !tbaa !11
  %self7 = load i64, ptr %self, align 8, !dbg !291, !tbaa !11
  %call8 = call i64 @Parser.cur_pos(i64 %self7), !dbg !291
  %call9 = call i64 @Parser.error(i64 %self6, i64 %call8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !291
  br label %merge, !dbg !291

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call5, %then ], [ %call9, %else ], !dbg !291
  %backing = alloca i64, align 8, !dbg !292
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), ptr %backing, align 8, !dbg !292, !tbaa !11
    #dbg_declare(ptr %backing, !277, !DIExpression(), !293)
  %self10 = load i64, ptr %self, align 8, !dbg !292, !tbaa !11
  %call11 = call i64 @Parser.check(i64 %self10, i64 61), !dbg !292
  %cond12 = trunc i64 %call11 to i1, !dbg !292
  br i1 %cond12, label %then13, label %else14, !dbg !292

then13:                                           ; preds = %merge
  %self16 = load i64, ptr %self, align 8, !dbg !292, !tbaa !11
  %call17 = call i64 @Parser.advance(i64 %self16), !dbg !292
  %self18 = load i64, ptr %self, align 8, !dbg !292, !tbaa !11
  %call19 = call i64 @Parser.check(i64 %self18, i64 3), !dbg !292
  %cond20 = trunc i64 %call19 to i1, !dbg !292
  br i1 %cond20, label %then21, label %else22, !dbg !292

else14:                                           ; preds = %merge
  %self31 = load i64, ptr %self, align 8, !dbg !294, !tbaa !11
  %self32 = load i64, ptr %self, align 8, !dbg !294, !tbaa !11
  %call33 = call i64 @Parser.cur_pos(i64 %self32), !dbg !294
  %call34 = call i64 @Parser.error(i64 %self31, i64 %call33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !294
  br label %merge15, !dbg !294

merge15:                                          ; preds = %else14, %merge23
  %ifval35 = phi i64 [ %ifval30, %merge23 ], [ %call34, %else14 ], !dbg !294
  %self36 = load i64, ptr %self, align 8, !dbg !294, !tbaa !11
  %call37 = call i64 @Parser.skip_newlines(i64 %self36), !dbg !294
  %self38 = load i64, ptr %self, align 8, !dbg !294, !tbaa !11
  %call39 = call i64 @Parser.expect(i64 %self38, i64 55), !dbg !294
  %self40 = load i64, ptr %self, align 8, !dbg !294, !tbaa !11
  %call41 = call i64 @Parser.skip_newlines(i64 %self40), !dbg !294
  %fields = alloca i64, align 8, !dbg !295
  %call42 = call i64 @List.new(), !dbg !295
  store i64 %call42, ptr %fields, align 8, !dbg !295, !tbaa !11
    #dbg_declare(ptr %fields, !278, !DIExpression(), !296)
  %rb = alloca i64, align 8, !dbg !297
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !297
    #dbg_declare(ptr %rb, !279, !DIExpression(), !298)
  %steps = alloca i64, align 8, !dbg !299
  store i64 0, ptr %steps, align 8, !dbg !299, !tbaa !11
    #dbg_declare(ptr %steps, !280, !DIExpression(), !300)
  br label %while.cond, !dbg !301

then21:                                           ; preds = %then13
  %self24 = load i64, ptr %self, align 8, !dbg !294, !tbaa !11
  %call25 = call i64 @Parser.advance_lexeme(i64 %self24), !dbg !294
  store i64 %call25, ptr %backing, align 8, !dbg !294, !tbaa !11
  br label %merge23, !dbg !294

else22:                                           ; preds = %then13
  %self26 = load i64, ptr %self, align 8, !dbg !294, !tbaa !11
  %self27 = load i64, ptr %self, align 8, !dbg !294, !tbaa !11
  %call28 = call i64 @Parser.cur_pos(i64 %self27), !dbg !294
  %call29 = call i64 @Parser.error(i64 %self26, i64 %call28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !294
  br label %merge23, !dbg !294

merge23:                                          ; preds = %else22, %then21
  %ifval30 = phi i64 [ %call25, %then21 ], [ %call29, %else22 ], !dbg !294
  br label %merge15, !dbg !294

while.cond:                                       ; preds = %merge135, %merge121, %merge15
  %self43 = load i64, ptr %self, align 8, !dbg !301, !tbaa !11
  %call44 = call i64 @Parser.at_end(i64 %self43), !dbg !301
  %not.cmp = icmp eq i64 %call44, 0, !dbg !301
  %not = zext i1 %not.cmp to i64, !dbg !301
  %cond45 = trunc i64 %not to i1, !dbg !301
  br i1 %cond45, label %while.body, label %while.end, !dbg !301

while.body:                                       ; preds = %while.cond
  %steps46 = load i64, ptr %steps, align 8, !dbg !301, !tbaa !11
  %ge = icmp sge i64 %steps46, 10000, !dbg !301
  %ge.i64 = zext i1 %ge to i64, !dbg !301
  %cond47 = trunc i64 %ge.i64 to i1, !dbg !301
  br i1 %cond47, label %then48, label %else49, !dbg !301

while.end:                                        ; preds = %then69, %then61, %then48, %while.cond
  %self182 = load i64, ptr %self, align 8, !dbg !302, !tbaa !11
  %call183 = call i64 @Parser.check(i64 %self182, i64 56), !dbg !302
  %cond184 = trunc i64 %call183 to i1, !dbg !302
  br i1 %cond184, label %then185, label %else186, !dbg !302

then48:                                           ; preds = %while.body
  %self51 = load i64, ptr %self, align 8, !dbg !301, !tbaa !11
  %self52 = load i64, ptr %self, align 8, !dbg !301, !tbaa !11
  %call53 = call i64 @Parser.cur_pos(i64 %self52), !dbg !301
  %call54 = call i64 @Parser.error(i64 %self51, i64 %call53, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !301
  br label %while.end, !dbg !303

else49:                                           ; preds = %while.body
  br label %merge50, !dbg !303

merge50:                                          ; preds = %else49, %post.break
  %ifval55 = phi i64 [ 0, %post.break ], [ 0, %else49 ], !dbg !303
  %cur = load i64, ptr %steps, align 8, !dbg !304
  %addaug = add i64 %cur, 1, !dbg !304
  store i64 %addaug, ptr %steps, align 8, !dbg !304, !tbaa !11
  %self56 = load i64, ptr %self, align 8, !dbg !304, !tbaa !11
  %call57 = call i64 @Parser.skip_newlines(i64 %self56), !dbg !304
  %self58 = load i64, ptr %self, align 8, !dbg !304, !tbaa !11
  %call59 = call i64 @Parser.check(i64 %self58, i64 56), !dbg !304
  %cond60 = trunc i64 %call59 to i1, !dbg !304
  br i1 %cond60, label %then61, label %else62, !dbg !304

post.break:                                       ; No predecessors!
  br label %merge50, !dbg !303

then61:                                           ; preds = %merge50
  br label %while.end, !dbg !305

else62:                                           ; preds = %merge50
  br label %merge63, !dbg !305

merge63:                                          ; preds = %else62, %post.break64
  %ifval65 = phi i64 [ 0, %post.break64 ], [ 0, %else62 ], !dbg !305
  %self66 = load i64, ptr %self, align 8, !dbg !305, !tbaa !11
  %call67 = call i64 @Parser.is_decl_start(i64 %self66), !dbg !305
  %cond68 = trunc i64 %call67 to i1, !dbg !305
  br i1 %cond68, label %then69, label %else70, !dbg !305

post.break64:                                     ; No predecessors!
  br label %merge63, !dbg !305

then69:                                           ; preds = %merge63
  %self72 = load i64, ptr %self, align 8, !dbg !305, !tbaa !11
  %self73 = load i64, ptr %self, align 8, !dbg !305, !tbaa !11
  %call74 = call i64 @Parser.cur_pos(i64 %self73), !dbg !305
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !305
  %concat75 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !305
  %call76 = call i64 @Parser.error(i64 %self72, i64 %call74, i64 %concat75), !dbg !305
  br label %while.end, !dbg !306

else70:                                           ; preds = %merge63
  br label %merge71, !dbg !306

merge71:                                          ; preds = %else70, %post.break77
  %ifval78 = phi i64 [ 0, %post.break77 ], [ 0, %else70 ], !dbg !306
  %self79 = load i64, ptr %self, align 8, !dbg !307, !tbaa !11
  %call80 = call i64 @Parser.cur_pos(i64 %self79), !dbg !307
  %field_pos = alloca i64, align 8, !dbg !307
  store i64 %call80, ptr %field_pos, align 8, !dbg !307
    #dbg_declare(ptr %field_pos, !281, !DIExpression(), !308)
  %field_name = alloca i64, align 8, !dbg !309
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64), ptr %field_name, align 8, !dbg !309, !tbaa !11
    #dbg_declare(ptr %field_name, !282, !DIExpression(), !310)
  %self81 = load i64, ptr %self, align 8, !dbg !309, !tbaa !11
  %call82 = call i64 @Parser.check(i64 %self81, i64 3), !dbg !309
  %cond83 = trunc i64 %call82 to i1, !dbg !309
  br i1 %cond83, label %then84, label %else85, !dbg !309

post.break77:                                     ; No predecessors!
  br label %merge71, !dbg !306

then84:                                           ; preds = %merge71
  %self87 = load i64, ptr %self, align 8, !dbg !311, !tbaa !11
  %call88 = call i64 @Parser.advance_lexeme(i64 %self87), !dbg !311
  store i64 %call88, ptr %field_name, align 8, !dbg !311, !tbaa !11
  br label %merge86, !dbg !311

else85:                                           ; preds = %merge71
  %self89 = load i64, ptr %self, align 8, !dbg !311, !tbaa !11
  %self90 = load i64, ptr %self, align 8, !dbg !311, !tbaa !11
  %call91 = call i64 @Parser.cur_pos(i64 %self90), !dbg !311
  %call92 = call i64 @Parser.error(i64 %self89, i64 %call91, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !311
  br label %while.cond93, !dbg !312

merge86:                                          ; preds = %post.cont, %then84
  %ifval125 = phi i64 [ %call88, %then84 ], [ 0, %post.cont ], !dbg !313
  %self126 = load i64, ptr %self, align 8, !dbg !313, !tbaa !11
  %call127 = call i64 @Parser.expect(i64 %self126, i64 61), !dbg !313
  %self128 = load i64, ptr %self, align 8, !dbg !313, !tbaa !11
  %call129 = call i64 @Parser.expect(i64 %self128, i64 57), !dbg !313
  %hi = alloca i64, align 8, !dbg !314
  store i64 0, ptr %hi, align 8, !dbg !314, !tbaa !11
    #dbg_declare(ptr %hi, !283, !DIExpression(), !315)
  %lo = alloca i64, align 8, !dbg !316
  store i64 0, ptr %lo, align 8, !dbg !316, !tbaa !11
    #dbg_declare(ptr %lo, !284, !DIExpression(), !317)
  %self130 = load i64, ptr %self, align 8, !dbg !316, !tbaa !11
  %call131 = call i64 @Parser.check(i64 %self130, i64 4), !dbg !316
  %cond132 = trunc i64 %call131 to i1, !dbg !316
  br i1 %cond132, label %then133, label %else134, !dbg !316

while.cond93:                                     ; preds = %while.body94, %else85
  %self96 = load i64, ptr %self, align 8, !dbg !312, !tbaa !11
  %call97 = call i64 @Parser.at_end(i64 %self96), !dbg !312
  %not.cmp98 = icmp eq i64 %call97, 0, !dbg !312
  %not99 = zext i1 %not.cmp98 to i64, !dbg !312
  %and.l = trunc i64 %not99 to i1, !dbg !312
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !312

while.body94:                                     ; preds = %and.merge106
  %self114 = load i64, ptr %self, align 8, !dbg !312, !tbaa !11
  %call115 = call i64 @Parser.advance(i64 %self114), !dbg !312
  br label %while.cond93, !dbg !312

while.end95:                                      ; preds = %and.merge106
  %self116 = load i64, ptr %self, align 8, !dbg !312, !tbaa !11
  %call117 = call i64 @Parser.check(i64 %self116, i64 2), !dbg !312
  %cond118 = trunc i64 %call117 to i1, !dbg !312
  br i1 %cond118, label %then119, label %else120, !dbg !312

and.rhs:                                          ; preds = %while.cond93
  %self100 = load i64, ptr %self, align 8, !dbg !312, !tbaa !11
  %call101 = call i64 @Parser.check(i64 %self100, i64 2), !dbg !312
  %not.cmp102 = icmp eq i64 %call101, 0, !dbg !312
  %not103 = zext i1 %not.cmp102 to i64, !dbg !312
  %and.r = trunc i64 %not103 to i1, !dbg !312
  br label %and.merge, !dbg !312

and.merge:                                        ; preds = %and.rhs, %while.cond93
  %and = phi i64 [ 0, %while.cond93 ], [ %not103, %and.rhs ], !dbg !312
  %and.l104 = trunc i64 %and to i1, !dbg !312
  br i1 %and.l104, label %and.rhs105, label %and.merge106, !dbg !312

and.rhs105:                                       ; preds = %and.merge
  %self107 = load i64, ptr %self, align 8, !dbg !312, !tbaa !11
  %call108 = call i64 @Parser.check(i64 %self107, i64 56), !dbg !312
  %not.cmp109 = icmp eq i64 %call108, 0, !dbg !312
  %not110 = zext i1 %not.cmp109 to i64, !dbg !312
  %and.r111 = trunc i64 %not110 to i1, !dbg !312
  br label %and.merge106, !dbg !312

and.merge106:                                     ; preds = %and.rhs105, %and.merge
  %and112 = phi i64 [ 0, %and.merge ], [ %not110, %and.rhs105 ], !dbg !312
  %cond113 = trunc i64 %and112 to i1, !dbg !312
  br i1 %cond113, label %while.body94, label %while.end95, !dbg !312

then119:                                          ; preds = %while.end95
  %self122 = load i64, ptr %self, align 8, !dbg !312, !tbaa !11
  %call123 = call i64 @Parser.advance(i64 %self122), !dbg !312
  br label %merge121, !dbg !312

else120:                                          ; preds = %while.end95
  br label %merge121, !dbg !312

merge121:                                         ; preds = %else120, %then119
  %ifval124 = phi i64 [ %call123, %then119 ], [ 0, %else120 ], !dbg !312
  br label %while.cond, !dbg !313

post.cont:                                        ; No predecessors!
  br label %merge86, !dbg !313

then133:                                          ; preds = %merge86
  %self136 = load i64, ptr %self, align 8, !dbg !318, !tbaa !11
  %call137 = call i64 @Parser.advance_lexeme(i64 %self136), !dbg !318
  %hi_lit = alloca i64, align 8, !dbg !318
  store i64 %call137, ptr %hi_lit, align 8, !dbg !318
    #dbg_declare(ptr %hi_lit, !285, !DIExpression(), !319)
  %self138 = load i64, ptr %self, align 8, !dbg !320, !tbaa !11
  %call139 = call i64 @Parser.parse_int_literal(i64 %self138, i64 %call137), !dbg !320
  store i64 %call139, ptr %hi, align 8, !dbg !320, !tbaa !11
  %self140 = load i64, ptr %self, align 8, !dbg !320, !tbaa !11
  %call141 = call i64 @Parser.check(i64 %self140, i64 61), !dbg !320
  %cond142 = trunc i64 %call141 to i1, !dbg !320
  br i1 %cond142, label %then143, label %else144, !dbg !320

else134:                                          ; preds = %merge86
  %self165 = load i64, ptr %self, align 8, !dbg !302, !tbaa !11
  %self166 = load i64, ptr %self, align 8, !dbg !302, !tbaa !11
  %call167 = call i64 @Parser.cur_pos(i64 %self166), !dbg !302
  %call168 = call i64 @Parser.error(i64 %self165, i64 %call167, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !302
  br label %merge135, !dbg !302

merge135:                                         ; preds = %else134, %merge145
  %ifval169 = phi i64 [ %ifval164, %merge145 ], [ %call168, %else134 ], !dbg !302
  %self170 = load i64, ptr %self, align 8, !dbg !302, !tbaa !11
  %call171 = call i64 @Parser.expect(i64 %self170, i64 58), !dbg !302
  %fields172 = load i64, ptr %fields, align 8, !dbg !302, !tbaa !11
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !302
  %field_name173 = load i64, ptr %field_name, align 8, !dbg !302, !tbaa !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !302
  store i64 %field_name173, ptr %field, align 8, !dbg !302
  %field174 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !302
  store i64 %call80, ptr %field174, align 8, !dbg !302
  %hi175 = load i64, ptr %hi, align 8, !dbg !302, !tbaa !11
  %field176 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !302
  store i64 %hi175, ptr %field176, align 8, !dbg !302
  %lo177 = load i64, ptr %lo, align 8, !dbg !302, !tbaa !11
  %field178 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !302
  store i64 %lo177, ptr %field178, align 8, !dbg !302
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !302
  %call179 = call i64 @List.push(i64 %fields172, i64 %struct.i64), !dbg !302
  %self180 = load i64, ptr %self, align 8, !dbg !302, !tbaa !11
  %call181 = call i64 @Parser.expect_newline(i64 %self180), !dbg !302
  br label %while.cond, !dbg !302

then143:                                          ; preds = %then133
  %self146 = load i64, ptr %self, align 8, !dbg !320, !tbaa !11
  %call147 = call i64 @Parser.advance(i64 %self146), !dbg !320
  %self148 = load i64, ptr %self, align 8, !dbg !320, !tbaa !11
  %call149 = call i64 @Parser.check(i64 %self148, i64 4), !dbg !320
  %cond150 = trunc i64 %call149 to i1, !dbg !320
  br i1 %cond150, label %then151, label %else152, !dbg !320

else144:                                          ; preds = %then133
  %hi163 = load i64, ptr %hi, align 8, !dbg !302, !tbaa !11
  store i64 %hi163, ptr %lo, align 8, !dbg !302, !tbaa !11
  br label %merge145, !dbg !302

merge145:                                         ; preds = %else144, %merge153
  %ifval164 = phi i64 [ %ifval162, %merge153 ], [ %hi163, %else144 ], !dbg !302
  br label %merge135, !dbg !302

then151:                                          ; preds = %then143
  %self154 = load i64, ptr %self, align 8, !dbg !321, !tbaa !11
  %call155 = call i64 @Parser.advance_lexeme(i64 %self154), !dbg !321
  %lo_lit = alloca i64, align 8, !dbg !321
  store i64 %call155, ptr %lo_lit, align 8, !dbg !321
    #dbg_declare(ptr %lo_lit, !286, !DIExpression(), !322)
  %self156 = load i64, ptr %self, align 8, !dbg !323, !tbaa !11
  %call157 = call i64 @Parser.parse_int_literal(i64 %self156, i64 %call155), !dbg !323
  store i64 %call157, ptr %lo, align 8, !dbg !323, !tbaa !11
  br label %merge153, !dbg !323

else152:                                          ; preds = %then143
  %self158 = load i64, ptr %self, align 8, !dbg !323, !tbaa !11
  %self159 = load i64, ptr %self, align 8, !dbg !323, !tbaa !11
  %call160 = call i64 @Parser.cur_pos(i64 %self159), !dbg !323
  %call161 = call i64 @Parser.error(i64 %self158, i64 %call160, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !323
  br label %merge153, !dbg !323

merge153:                                         ; preds = %else152, %then151
  %ifval162 = phi i64 [ %call157, %then151 ], [ %call161, %else152 ], !dbg !323
  br label %merge145, !dbg !323

then185:                                          ; preds = %while.end
  %self188 = load i64, ptr %self, align 8, !dbg !302, !tbaa !11
  %call189 = call i64 @Parser.advance(i64 %self188), !dbg !302
  br label %merge187, !dbg !302

else186:                                          ; preds = %while.end
  %self190 = load i64, ptr %self, align 8, !dbg !302, !tbaa !11
  %call191 = call i64 @Parser.at_end(i64 %self190), !dbg !302
  %cond192 = trunc i64 %call191 to i1, !dbg !302
  br i1 %cond192, label %then193, label %else194, !dbg !302

merge187:                                         ; preds = %merge195, %then185
  %ifval201 = phi i64 [ %call189, %then185 ], [ %ifval200, %merge195 ], !dbg !302
  %struct202 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !324
  %is_pub203 = load i64, ptr %is_pub, align 8, !dbg !324, !tbaa !11
  %field204 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct202, i32 0, i32 0, !dbg !324
  store i64 %is_pub203, ptr %field204, align 8, !dbg !324
  %field205 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct202, i32 0, i32 1, !dbg !324
  store i64 %call, ptr %field205, align 8, !dbg !324
  %name206 = load i64, ptr %name, align 8, !dbg !324, !tbaa !11
  %field207 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct202, i32 0, i32 2, !dbg !324
  store i64 %name206, ptr %field207, align 8, !dbg !324
  %backing208 = load i64, ptr %backing, align 8, !dbg !324, !tbaa !11
  %field209 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct202, i32 0, i32 3, !dbg !324
  store i64 %backing208, ptr %field209, align 8, !dbg !324
  %fields210 = load i64, ptr %fields, align 8, !dbg !324, !tbaa !11
  %field211 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct202, i32 0, i32 4, !dbg !324
  store i64 %fields210, ptr %field211, align 8, !dbg !324
  %struct.i64212 = ptrtoint ptr %struct202 to i64, !dbg !324
  ret i64 %struct.i64212, !dbg !324

then193:                                          ; preds = %else186
  %self196 = load i64, ptr %self, align 8, !dbg !302, !tbaa !11
  %concat197 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !302
  %concat198 = call i64 @__vela_string_concat(i64 %concat197, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !302
  %call199 = call i64 @Parser.error(i64 %self196, i64 %call, i64 %concat198), !dbg !302
  br label %merge195, !dbg !302

else194:                                          ; preds = %else186
  br label %merge195, !dbg !302

merge195:                                         ; preds = %else194, %then193
  %ifval200 = phi i64 [ %call199, %then193 ], [ 0, %else194 ], !dbg !302
  br label %merge187, !dbg !302
}

declare i64 @Parser.parse_register_decl(i64, i64)

declare i64 @Parser.parse_periph_decl(i64, i64)

declare i64 @Parser.parse_impl_decl(i64)

declare i64 @Parser.parse_trait_decl(i64, i64)

declare i64 @Parser.parse_use_decl(i64)

declare i64 @Parser.parse_test_decl(i64)

declare i64 @Parser.parse_type_alias(i64, i64)

declare i64 @Parser.parse_module_const(i64, i64)

declare i64 @Parser.parse_module_var(i64, i64)

define i64 @Parser.parse_foreign_block(i64 %0, i64 %1) !dbg !325 {
entry:
  %self = alloca i64, align 8, !dbg !324
  store i64 %0, ptr %self, align 8, !dbg !324
  %start = alloca i64, align 8, !dbg !324
  store i64 %1, ptr %start, align 8, !dbg !324
  %self1 = load i64, ptr %self, align 8, !dbg !339, !tbaa !11
  %call = call i64 @Parser.consume_annotations(i64 %self1), !dbg !339
  %raw_anns = alloca i64, align 8, !dbg !339
  store i64 %call, ptr %raw_anns, align 8, !dbg !339
    #dbg_declare(ptr %raw_anns, !327, !DIExpression(), !340)
  %annotations = alloca i64, align 8, !dbg !341
  %call2 = call i64 @List.new(), !dbg !341
  store i64 %call2, ptr %annotations, align 8, !dbg !341, !tbaa !11
    #dbg_declare(ptr %annotations, !328, !DIExpression(), !342)
  %seen_isolated = alloca i64, align 8, !dbg !343
  store i64 0, ptr %seen_isolated, align 8, !dbg !343, !tbaa !11
    #dbg_declare(ptr %seen_isolated, !329, !DIExpression(), !344)
  %seen_capabilities = alloca i64, align 8, !dbg !345
  store i64 0, ptr %seen_capabilities, align 8, !dbg !345, !tbaa !11
    #dbg_declare(ptr %seen_capabilities, !330, !DIExpression(), !346)
  %call3 = call i64 @List.len(i64 %call), !dbg !347
  %ann_count = alloca i64, align 8, !dbg !347
  store i64 %call3, ptr %ann_count, align 8, !dbg !347
    #dbg_declare(ptr %ann_count, !331, !DIExpression(), !348)
  %ai = alloca i64, align 8, !dbg !349
  store i64 0, ptr %ai, align 8, !dbg !349, !tbaa !11
    #dbg_declare(ptr %ai, !332, !DIExpression(), !350)
  br label %while.cond, !dbg !351

while.cond:                                       ; preds = %merge, %entry
  %ai4 = load i64, ptr %ai, align 8, !dbg !351, !tbaa !11
  %lt = icmp slt i64 %ai4, %call3, !dbg !351
  %lt.i64 = zext i1 %lt to i64, !dbg !351
  %cond = trunc i64 %lt.i64 to i1, !dbg !351
  br i1 %cond, label %while.body, label %while.end, !dbg !351

while.body:                                       ; preds = %while.cond
  %ai5 = load i64, ptr %ai, align 8, !dbg !352, !tbaa !11
  %idx = call i64 @List.__index(i64 %call, i64 %ai5), !dbg !352
  %ann = alloca i64, align 8, !dbg !352
  store i64 %idx, ptr %ann, align 8, !dbg !352
    #dbg_declare(ptr %ann, !333, !DIExpression(), !353)
  %call6 = call i64 @__fb_str_starts_with(i64 %idx, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !352
  %cond7 = trunc i64 %call6 to i1, !dbg !352
  br i1 %cond7, label %then, label %else, !dbg !352

while.end:                                        ; preds = %while.cond
  %self40 = load i64, ptr %self, align 8, !dbg !354, !tbaa !11
  %call41 = call i64 @Parser.expect(i64 %self40, i64 39), !dbg !354
  %abi = alloca i64, align 8, !dbg !355
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64), ptr %abi, align 8, !dbg !355, !tbaa !11
    #dbg_declare(ptr %abi, !334, !DIExpression(), !356)
  %self42 = load i64, ptr %self, align 8, !dbg !355, !tbaa !11
  %call43 = call i64 @Parser.check(i64 %self42, i64 6), !dbg !355
  %cond44 = trunc i64 %call43 to i1, !dbg !355
  br i1 %cond44, label %then45, label %else46, !dbg !355

then:                                             ; preds = %while.body
  %seen_isolated8 = load i64, ptr %seen_isolated, align 8, !dbg !352, !tbaa !11
  %cond9 = trunc i64 %seen_isolated8 to i1, !dbg !352
  br i1 %cond9, label %then10, label %else11, !dbg !352

else:                                             ; preds = %while.body
  %call18 = call i64 @__fb_str_starts_with(i64 %idx, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !357
  %cond19 = trunc i64 %call18 to i1, !dbg !357
  br i1 %cond19, label %then20, label %else21, !dbg !357

merge:                                            ; preds = %merge22, %merge12
  %ifval38 = phi i64 [ %ifval, %merge12 ], [ %ifval37, %merge22 ], !dbg !358
  %ai39 = load i64, ptr %ai, align 8, !dbg !354, !tbaa !11
  %add = add i64 %ai39, 1, !dbg !354
  store i64 %add, ptr %ai, align 8, !dbg !354, !tbaa !11
  br label %while.cond, !dbg !354

then10:                                           ; preds = %then
  %self13 = load i64, ptr %self, align 8, !dbg !352, !tbaa !11
  %start14 = load i64, ptr %start, align 8, !dbg !352, !tbaa !11
  %call15 = call i64 @Parser.error(i64 %self13, i64 %start14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !352
  br label %merge12, !dbg !352

else11:                                           ; preds = %then
  %annotations16 = load i64, ptr %annotations, align 8, !dbg !352, !tbaa !11
  %call17 = call i64 @List.push(i64 %annotations16, i64 %idx), !dbg !352
  store i64 1, ptr %seen_isolated, align 8, !dbg !357, !tbaa !11
  br label %merge12, !dbg !357

merge12:                                          ; preds = %else11, %then10
  %ifval = phi i64 [ %call15, %then10 ], [ 1, %else11 ], !dbg !357
  br label %merge, !dbg !357

then20:                                           ; preds = %else
  %seen_capabilities23 = load i64, ptr %seen_capabilities, align 8, !dbg !357, !tbaa !11
  %cond24 = trunc i64 %seen_capabilities23 to i1, !dbg !357
  br i1 %cond24, label %then25, label %else26, !dbg !357

else21:                                           ; preds = %else
  %self34 = load i64, ptr %self, align 8, !dbg !358, !tbaa !11
  %start35 = load i64, ptr %start, align 8, !dbg !358, !tbaa !11
  %call36 = call i64 @Parser.error(i64 %self34, i64 %start35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [75 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !358
  br label %merge22, !dbg !358

merge22:                                          ; preds = %else21, %merge27
  %ifval37 = phi i64 [ %ifval33, %merge27 ], [ %call36, %else21 ], !dbg !358
  br label %merge, !dbg !358

then25:                                           ; preds = %then20
  %self28 = load i64, ptr %self, align 8, !dbg !357, !tbaa !11
  %start29 = load i64, ptr %start, align 8, !dbg !357, !tbaa !11
  %call30 = call i64 @Parser.error(i64 %self28, i64 %start29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !357
  br label %merge27, !dbg !357

else26:                                           ; preds = %then20
  %annotations31 = load i64, ptr %annotations, align 8, !dbg !357, !tbaa !11
  %call32 = call i64 @List.push(i64 %annotations31, i64 %idx), !dbg !357
  store i64 1, ptr %seen_capabilities, align 8, !dbg !358, !tbaa !11
  br label %merge27, !dbg !358

merge27:                                          ; preds = %else26, %then25
  %ifval33 = phi i64 [ %call30, %then25 ], [ 1, %else26 ], !dbg !358
  br label %merge22, !dbg !358

then45:                                           ; preds = %while.end
  %self48 = load i64, ptr %self, align 8, !dbg !359, !tbaa !11
  %call49 = call i64 @Parser.advance_lexeme(i64 %self48), !dbg !359
  store i64 %call49, ptr %abi, align 8, !dbg !359, !tbaa !11
  br label %merge47, !dbg !359

else46:                                           ; preds = %while.end
  %self50 = load i64, ptr %self, align 8, !dbg !359, !tbaa !11
  %self51 = load i64, ptr %self, align 8, !dbg !359, !tbaa !11
  %call52 = call i64 @Parser.cur_pos(i64 %self51), !dbg !359
  %call53 = call i64 @Parser.error(i64 %self50, i64 %call52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !359
  br label %merge47, !dbg !359

merge47:                                          ; preds = %else46, %then45
  %ifval54 = phi i64 [ %call49, %then45 ], [ %call53, %else46 ], !dbg !359
  %abi55 = load i64, ptr %abi, align 8, !dbg !359, !tbaa !11
  %call56 = call i64 @str_eq(i64 %abi55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !359
  %eq = icmp eq i64 %call56, 0, !dbg !359
  %eq.i64 = zext i1 %eq to i64, !dbg !359
  %cond57 = trunc i64 %eq.i64 to i1, !dbg !359
  br i1 %cond57, label %then58, label %else59, !dbg !359

then58:                                           ; preds = %merge47
  %self61 = load i64, ptr %self, align 8, !dbg !359, !tbaa !11
  %start62 = load i64, ptr %start, align 8, !dbg !359, !tbaa !11
  %call63 = call i64 @Parser.error(i64 %self61, i64 %start62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [55 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !359
  br label %merge60, !dbg !359

else59:                                           ; preds = %merge47
  br label %merge60, !dbg !359

merge60:                                          ; preds = %else59, %then58
  %ifval64 = phi i64 [ %call63, %then58 ], [ 0, %else59 ], !dbg !359
  %link_lib = alloca i64, align 8, !dbg !360
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64), ptr %link_lib, align 8, !dbg !360, !tbaa !11
    #dbg_declare(ptr %link_lib, !335, !DIExpression(), !361)
  %self65 = load i64, ptr %self, align 8, !dbg !360, !tbaa !11
  %call66 = call i64 @Parser.skip_newlines(i64 %self65), !dbg !360
  %self67 = load i64, ptr %self, align 8, !dbg !360, !tbaa !11
  %call68 = call i64 @Parser.check(i64 %self67, i64 3), !dbg !360
  %cond69 = trunc i64 %call68 to i1, !dbg !360
  br i1 %cond69, label %then70, label %else71, !dbg !360

then70:                                           ; preds = %merge60
  %self73 = load i64, ptr %self, align 8, !dbg !362, !tbaa !11
  %call74 = call i64 @Parser.cur(i64 %self73), !dbg !362
  %call75 = call i64 @Token.__field_get_lexeme(i64 %call74), !dbg !362
  %lex = alloca i64, align 8, !dbg !362
  store i64 %call75, ptr %lex, align 8, !dbg !362
    #dbg_declare(ptr %lex, !336, !DIExpression(), !363)
  %call76 = call i64 @str_eq(i64 %call75, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !362
  %cond77 = trunc i64 %call76 to i1, !dbg !362
  br i1 %cond77, label %then78, label %else79, !dbg !362

else71:                                           ; preds = %merge60
  br label %merge72, !dbg !364

merge72:                                          ; preds = %else71, %merge80
  %ifval101 = phi i64 [ %ifval100, %merge80 ], [ 0, %else71 ], !dbg !364
  %self102 = load i64, ptr %self, align 8, !dbg !364, !tbaa !11
  %call103 = call i64 @Parser.skip_newlines(i64 %self102), !dbg !364
  %self104 = load i64, ptr %self, align 8, !dbg !364, !tbaa !11
  %call105 = call i64 @Parser.expect(i64 %self104, i64 55), !dbg !364
  %self106 = load i64, ptr %self, align 8, !dbg !364, !tbaa !11
  %call107 = call i64 @Parser.skip_newlines(i64 %self106), !dbg !364
  %funcs = alloca i64, align 8, !dbg !365
  %call108 = call i64 @List.new(), !dbg !365
  store i64 %call108, ptr %funcs, align 8, !dbg !365, !tbaa !11
    #dbg_declare(ptr %funcs, !337, !DIExpression(), !366)
  %steps = alloca i64, align 8, !dbg !367
  store i64 0, ptr %steps, align 8, !dbg !367, !tbaa !11
    #dbg_declare(ptr %steps, !338, !DIExpression(), !368)
  br label %while.cond109, !dbg !369

then78:                                           ; preds = %then70
  %self81 = load i64, ptr %self, align 8, !dbg !362, !tbaa !11
  %call82 = call i64 @Parser.advance(i64 %self81), !dbg !362
  %self83 = load i64, ptr %self, align 8, !dbg !362, !tbaa !11
  %call84 = call i64 @Parser.expect(i64 %self83, i64 53), !dbg !362
  %self85 = load i64, ptr %self, align 8, !dbg !362, !tbaa !11
  %call86 = call i64 @Parser.check(i64 %self85, i64 6), !dbg !362
  %cond87 = trunc i64 %call86 to i1, !dbg !362
  br i1 %cond87, label %then88, label %else89, !dbg !362

else79:                                           ; preds = %then70
  br label %merge80, !dbg !364

merge80:                                          ; preds = %else79, %merge90
  %ifval100 = phi i64 [ %call99, %merge90 ], [ 0, %else79 ], !dbg !364
  br label %merge72, !dbg !364

then88:                                           ; preds = %then78
  %self91 = load i64, ptr %self, align 8, !dbg !364, !tbaa !11
  %call92 = call i64 @Parser.advance_lexeme(i64 %self91), !dbg !364
  store i64 %call92, ptr %link_lib, align 8, !dbg !364, !tbaa !11
  br label %merge90, !dbg !364

else89:                                           ; preds = %then78
  %self93 = load i64, ptr %self, align 8, !dbg !364, !tbaa !11
  %self94 = load i64, ptr %self, align 8, !dbg !364, !tbaa !11
  %call95 = call i64 @Parser.cur_pos(i64 %self94), !dbg !364
  %call96 = call i64 @Parser.error(i64 %self93, i64 %call95, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !364
  br label %merge90, !dbg !364

merge90:                                          ; preds = %else89, %then88
  %ifval97 = phi i64 [ %call92, %then88 ], [ %call96, %else89 ], !dbg !364
  %self98 = load i64, ptr %self, align 8, !dbg !364, !tbaa !11
  %call99 = call i64 @Parser.expect(i64 %self98, i64 54), !dbg !364
  br label %merge80, !dbg !364

while.cond109:                                    ; preds = %merge134, %merge72
  %self112 = load i64, ptr %self, align 8, !dbg !369, !tbaa !11
  %call113 = call i64 @Parser.check(i64 %self112, i64 56), !dbg !369
  %not.cmp = icmp eq i64 %call113, 0, !dbg !369
  %not = zext i1 %not.cmp to i64, !dbg !369
  %and.l = trunc i64 %not to i1, !dbg !369
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !369

while.body110:                                    ; preds = %and.merge
  %steps119 = load i64, ptr %steps, align 8, !dbg !369, !tbaa !11
  %ge = icmp sge i64 %steps119, 1024, !dbg !369
  %ge.i64 = zext i1 %ge to i64, !dbg !369
  %cond120 = trunc i64 %ge.i64 to i1, !dbg !369
  br i1 %cond120, label %then121, label %else122, !dbg !369

while.end111:                                     ; preds = %then121, %and.merge
  %self157 = load i64, ptr %self, align 8, !dbg !370, !tbaa !11
  %call158 = call i64 @Parser.expect(i64 %self157, i64 56), !dbg !370
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !371
  %start159 = load i64, ptr %start, align 8, !dbg !371, !tbaa !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !371
  store i64 %start159, ptr %field, align 8, !dbg !371
  %abi160 = load i64, ptr %abi, align 8, !dbg !371, !tbaa !11
  %field161 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !371
  store i64 %abi160, ptr %field161, align 8, !dbg !371
  %link_lib162 = load i64, ptr %link_lib, align 8, !dbg !371, !tbaa !11
  %field163 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !371
  store i64 %link_lib162, ptr %field163, align 8, !dbg !371
  %funcs164 = load i64, ptr %funcs, align 8, !dbg !371, !tbaa !11
  %field165 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !371
  store i64 %funcs164, ptr %field165, align 8, !dbg !371
  %annotations166 = load i64, ptr %annotations, align 8, !dbg !371, !tbaa !11
  %field167 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !371
  store i64 %annotations166, ptr %field167, align 8, !dbg !371
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !371
  ret i64 %struct.i64, !dbg !371

and.rhs:                                          ; preds = %while.cond109
  %self114 = load i64, ptr %self, align 8, !dbg !369, !tbaa !11
  %call115 = call i64 @Parser.at_end(i64 %self114), !dbg !369
  %not.cmp116 = icmp eq i64 %call115, 0, !dbg !369
  %not117 = zext i1 %not.cmp116 to i64, !dbg !369
  %and.r = trunc i64 %not117 to i1, !dbg !369
  br label %and.merge, !dbg !369

and.merge:                                        ; preds = %and.rhs, %while.cond109
  %and = phi i64 [ 0, %while.cond109 ], [ %not117, %and.rhs ], !dbg !369
  %cond118 = trunc i64 %and to i1, !dbg !369
  br i1 %cond118, label %while.body110, label %while.end111, !dbg !369

then121:                                          ; preds = %while.body110
  %self124 = load i64, ptr %self, align 8, !dbg !369, !tbaa !11
  %self125 = load i64, ptr %self, align 8, !dbg !369, !tbaa !11
  %call126 = call i64 @Parser.cur_pos(i64 %self125), !dbg !369
  %call127 = call i64 @Parser.error(i64 %self124, i64 %call126, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !369
  br label %while.end111, !dbg !372

else122:                                          ; preds = %while.body110
  br label %merge123, !dbg !372

merge123:                                         ; preds = %else122, %post.break
  %ifval128 = phi i64 [ 0, %post.break ], [ 0, %else122 ], !dbg !372
  %self129 = load i64, ptr %self, align 8, !dbg !372, !tbaa !11
  %call130 = call i64 @Parser.check(i64 %self129, i64 10), !dbg !372
  %cond131 = trunc i64 %call130 to i1, !dbg !372
  br i1 %cond131, label %then132, label %else133, !dbg !372

post.break:                                       ; No predecessors!
  br label %merge123, !dbg !372

then132:                                          ; preds = %merge123
  %funcs135 = load i64, ptr %funcs, align 8, !dbg !372, !tbaa !11
  %self136 = load i64, ptr %self, align 8, !dbg !372, !tbaa !11
  %call137 = call i64 @Parser.parse_foreign_fn_sig(i64 %self136), !dbg !372
  %call138 = call i64 @List.push(i64 %funcs135, i64 %call137), !dbg !372
  br label %merge134, !dbg !372

else133:                                          ; preds = %merge123
  %self139 = load i64, ptr %self, align 8, !dbg !372, !tbaa !11
  %self140 = load i64, ptr %self, align 8, !dbg !372, !tbaa !11
  %call141 = call i64 @Parser.cur_pos(i64 %self140), !dbg !372
  %call142 = call i64 @Parser.error(i64 %self139, i64 %call141, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !372
  %self143 = load i64, ptr %self, align 8, !dbg !372, !tbaa !11
  %call144 = call i64 @Parser.at_end(i64 %self143), !dbg !372
  %not.cmp145 = icmp eq i64 %call144, 0, !dbg !372
  %not146 = zext i1 %not.cmp145 to i64, !dbg !372
  %cond147 = trunc i64 %not146 to i1, !dbg !372
  br i1 %cond147, label %then148, label %else149, !dbg !372

merge134:                                         ; preds = %merge150, %then132
  %ifval154 = phi i64 [ %call138, %then132 ], [ %ifval153, %merge150 ], !dbg !372
  %self155 = load i64, ptr %self, align 8, !dbg !372, !tbaa !11
  %call156 = call i64 @Parser.skip_newlines(i64 %self155), !dbg !372
  %cur = load i64, ptr %steps, align 8, !dbg !370
  %addaug = add i64 %cur, 1, !dbg !370
  store i64 %addaug, ptr %steps, align 8, !dbg !370, !tbaa !11
  br label %while.cond109, !dbg !370

then148:                                          ; preds = %else133
  %self151 = load i64, ptr %self, align 8, !dbg !372, !tbaa !11
  %call152 = call i64 @Parser.advance(i64 %self151), !dbg !372
  br label %merge150, !dbg !372

else149:                                          ; preds = %else133
  br label %merge150, !dbg !372

merge150:                                         ; preds = %else149, %then148
  %ifval153 = phi i64 [ %call152, %then148 ], [ 0, %else149 ], !dbg !372
  br label %merge134, !dbg !372
}

declare i64 @token_name(i64)

declare i64 @Parser.cur_kind(i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @Parser.expect_pos(i64, i64)

declare i64 @Parser.parse_type_params(i64)

declare i64 @Parser.parse_params(i64)

declare i64 @Parser.is_decl_start(i64)

declare i64 @Parser.parse_where_clauses(i64)

declare i64 @Parser.parse_block(i64)

declare i64 @Parser.inject_sandbox_installs(i64, i64, i64)

define i64 @Parser.consume_annotations(i64 %0) !dbg !221 {
entry:
  %self = alloca i64, align 8, !dbg !157
  store i64 %0, ptr %self, align 8, !dbg !157
  %self1 = load i64, ptr %self, align 8, !dbg !373, !tbaa !11
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !373
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !373
  %pending_annotations = load i64, ptr %field, align 8, !dbg !373
  %anns = alloca i64, align 8, !dbg !373
  store i64 %pending_annotations, ptr %anns, align 8, !dbg !373
    #dbg_declare(ptr %anns, !223, !DIExpression(), !374)
  %call = call i64 @List.new(), !dbg !375
  %self2 = load i64, ptr %self, align 8, !dbg !375, !tbaa !11
  %s.ptr3 = inttoptr i64 %self2 to ptr, !dbg !375
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 7, !dbg !375
  store i64 %call, ptr %field4, align 8, !dbg !375
  ret i64 %pending_annotations, !dbg !220
}

define i64 @Parser.parse_struct_decl(i64 %0, i64 %1, i64 %2) !dbg !176 {
entry:
  %self = alloca i64, align 8, !dbg !224
  store i64 %0, ptr %self, align 8, !dbg !224
  %is_pub = alloca i64, align 8, !dbg !224
  store i64 %1, ptr %is_pub, align 8, !dbg !224
  %packed = alloca i64, align 8, !dbg !224
  store i64 %2, ptr %packed, align 8, !dbg !224
  %self1 = load i64, ptr %self, align 8, !dbg !175, !tbaa !11
  %is_pub2 = load i64, ptr %is_pub, align 8, !dbg !175, !tbaa !11
  %packed3 = load i64, ptr %packed, align 8, !dbg !175, !tbaa !11
  %call = call i64 @List.new(), !dbg !175
  %call4 = call i64 @Parser.parse_struct_decl_full(i64 %self1, i64 %is_pub2, i64 %packed3, i64 0, i64 0, i64 0, i64 %call), !dbg !175
  ret i64 %call4, !dbg !175
}

declare i64 @Parser.parse_expr(i64)

declare i64 @Parser.expect_newline(i64)

declare i64 @Parser.parse_int_literal(i64, i64)

declare i64 @Token.__field_get_lexeme(i64)

declare i64 @Parser.cur(i64)

define i64 @Parser.parse_foreign_fn_sig(i64 %0) !dbg !376 {
entry:
  %self = alloca i64, align 8, !dbg !371
  store i64 %0, ptr %self, align 8, !dbg !371
  %self1 = load i64, ptr %self, align 8, !dbg !382, !tbaa !11
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 10), !dbg !382
  %fn_pos = alloca i64, align 8, !dbg !382
  store i64 %call, ptr %fn_pos, align 8, !dbg !382
    #dbg_declare(ptr %fn_pos, !378, !DIExpression(), !383)
  %name = alloca i64, align 8, !dbg !384
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !384, !tbaa !11
    #dbg_declare(ptr %name, !379, !DIExpression(), !385)
  %self2 = load i64, ptr %self, align 8, !dbg !384, !tbaa !11
  %call3 = call i64 @Parser.check(i64 %self2, i64 3), !dbg !384
  %cond = trunc i64 %call3 to i1, !dbg !384
  br i1 %cond, label %then, label %else, !dbg !384

then:                                             ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !386, !tbaa !11
  %call5 = call i64 @Parser.advance_lexeme(i64 %self4), !dbg !386
  store i64 %call5, ptr %name, align 8, !dbg !386, !tbaa !11
  br label %merge, !dbg !386

else:                                             ; preds = %entry
  %self6 = load i64, ptr %self, align 8, !dbg !386, !tbaa !11
  %self7 = load i64, ptr %self, align 8, !dbg !386, !tbaa !11
  %call8 = call i64 @Parser.cur_pos(i64 %self7), !dbg !386
  %call9 = call i64 @Parser.error(i64 %self6, i64 %call8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !386
  br label %merge, !dbg !386

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call5, %then ], [ %call9, %else ], !dbg !386
  %self10 = load i64, ptr %self, align 8, !dbg !386, !tbaa !11
  %call11 = call i64 @Parser.expect(i64 %self10, i64 53), !dbg !386
  %self12 = load i64, ptr %self, align 8, !dbg !387, !tbaa !11
  %call13 = call i64 @Parser.parse_params(i64 %self12), !dbg !387
  %params = alloca i64, align 8, !dbg !387
  store i64 %call13, ptr %params, align 8, !dbg !387
    #dbg_declare(ptr %params, !380, !DIExpression(), !388)
  %self14 = load i64, ptr %self, align 8, !dbg !387, !tbaa !11
  %call15 = call i64 @Parser.check(i64 %self14, i64 54), !dbg !387
  %cond16 = trunc i64 %call15 to i1, !dbg !387
  br i1 %cond16, label %then17, label %else18, !dbg !387

then17:                                           ; preds = %merge
  %self20 = load i64, ptr %self, align 8, !dbg !387, !tbaa !11
  %call21 = call i64 @Parser.advance(i64 %self20), !dbg !387
  br label %merge19, !dbg !387

else18:                                           ; preds = %merge
  br label %merge19, !dbg !387

merge19:                                          ; preds = %else18, %then17
  %ifval22 = phi i64 [ %call21, %then17 ], [ 0, %else18 ], !dbg !387
  %ret_type = alloca i64, align 8, !dbg !389
  %etag = call i64 @Option.None(), !dbg !389
  store i64 %etag, ptr %ret_type, align 8, !dbg !389, !tbaa !11
    #dbg_declare(ptr %ret_type, !381, !DIExpression(), !390)
  %self23 = load i64, ptr %self, align 8, !dbg !389, !tbaa !11
  %call24 = call i64 @Parser.check(i64 %self23, i64 2), !dbg !389
  %not.cmp = icmp eq i64 %call24, 0, !dbg !389
  %not = zext i1 %not.cmp to i64, !dbg !389
  %and.l = trunc i64 %not to i1, !dbg !389
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !389

and.rhs:                                          ; preds = %merge19
  %self25 = load i64, ptr %self, align 8, !dbg !389, !tbaa !11
  %call26 = call i64 @Parser.check(i64 %self25, i64 1), !dbg !389
  %not.cmp27 = icmp eq i64 %call26, 0, !dbg !389
  %not28 = zext i1 %not.cmp27 to i64, !dbg !389
  %and.r = trunc i64 %not28 to i1, !dbg !389
  br label %and.merge, !dbg !389

and.merge:                                        ; preds = %and.rhs, %merge19
  %and = phi i64 [ 0, %merge19 ], [ %not28, %and.rhs ], !dbg !389
  %and.l29 = trunc i64 %and to i1, !dbg !389
  br i1 %and.l29, label %and.rhs30, label %and.merge31, !dbg !389

and.rhs30:                                        ; preds = %and.merge
  %self32 = load i64, ptr %self, align 8, !dbg !389, !tbaa !11
  %call33 = call i64 @Parser.check(i64 %self32, i64 56), !dbg !389
  %not.cmp34 = icmp eq i64 %call33, 0, !dbg !389
  %not35 = zext i1 %not.cmp34 to i64, !dbg !389
  %and.r36 = trunc i64 %not35 to i1, !dbg !389
  br label %and.merge31, !dbg !389

and.merge31:                                      ; preds = %and.rhs30, %and.merge
  %and37 = phi i64 [ 0, %and.merge ], [ %not35, %and.rhs30 ], !dbg !389
  %cond38 = trunc i64 %and37 to i1, !dbg !389
  br i1 %cond38, label %then39, label %else40, !dbg !389

then39:                                           ; preds = %and.merge31
  %self42 = load i64, ptr %self, align 8, !dbg !389, !tbaa !11
  %call43 = call i64 @Parser.is_type_start_token(i64 %self42), !dbg !389
  %cond44 = trunc i64 %call43 to i1, !dbg !389
  br i1 %cond44, label %then45, label %else46, !dbg !389

else40:                                           ; preds = %and.merge31
  br label %merge41, !dbg !391

merge41:                                          ; preds = %else40, %merge47
  %ifval51 = phi i64 [ %ifval50, %merge47 ], [ 0, %else40 ], !dbg !391
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !392
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !392
  store i64 %call, ptr %field, align 8, !dbg !392
  %name52 = load i64, ptr %name, align 8, !dbg !392, !tbaa !11
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !392
  store i64 %name52, ptr %field53, align 8, !dbg !392
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !392
  store i64 %call13, ptr %field54, align 8, !dbg !392
  %ret_type55 = load i64, ptr %ret_type, align 8, !dbg !392, !tbaa !11
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !392
  store i64 %ret_type55, ptr %field56, align 8, !dbg !392
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !392
  ret i64 %struct.i64, !dbg !392

then45:                                           ; preds = %then39
  %tag = call i64 @Option.Some(), !dbg !391
  %self48 = load i64, ptr %self, align 8, !dbg !391, !tbaa !11
  %call49 = call i64 @Parser.parse_type(i64 %self48), !dbg !391
  %shl = shl i64 %call49, 8, !dbg !391
  %enum = or i64 %shl, %tag, !dbg !391
  store i64 %enum, ptr %ret_type, align 8, !dbg !391, !tbaa !11
  br label %merge47, !dbg !391

else46:                                           ; preds = %then39
  br label %merge47, !dbg !391

merge47:                                          ; preds = %else46, %then45
  %ifval50 = phi i64 [ %enum, %then45 ], [ 0, %else46 ], !dbg !391
  br label %merge41, !dbg !391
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
!11 = !{!12, !12, i64 0}
!12 = !{!"vela_i64", !13, i64 0}
!13 = !{!"omnipotent_char", !14, i64 0}
!14 = !{!"Vela TBAA"}
!15 = !DILocation(line: 20, scope: !2)
!16 = !DILocation(line: 21, column: 5, scope: !2)
!17 = !DILocation(line: 21, scope: !2)
!18 = !DILocation(line: 22, column: 22, scope: !2)
!19 = !DILocation(line: 23, column: 5, scope: !2)
!20 = !DILocation(line: 23, scope: !2)
!21 = !DILocation(line: 24, column: 5, scope: !2)
!22 = !DILocation(line: 28, column: 5, scope: !2)
!23 = !DILocation(line: 25, column: 50, scope: !2)
!24 = !DILocation(line: 26, column: 11, scope: !2)
!25 = distinct !DISubprogram(name: "Parser.parse_string_content", linkageName: "Parser.parse_string_content", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 35, column: 9, scope: !25)
!27 = distinct !DISubprogram(name: "Parser.empty_block", linkageName: "Parser.empty_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!28 = !DILocation(line: 39, column: 9, scope: !27)
!29 = distinct !DISubprogram(name: "Parser.empty_use_decl", linkageName: "Parser.empty_use_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 43, column: 9, scope: !29)
!31 = distinct !DISubprogram(name: "Parser.skip_type_args", linkageName: "Parser.skip_type_args", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !32)
!32 = !{!33}
!33 = !DILocalVariable(name: "steps", scope: !31, file: !1, line: 51, type: !7)
!34 = !DILocation(line: 48, column: 13, scope: !31)
!35 = !DILocation(line: 51, column: 9, scope: !31)
!36 = !DILocation(line: 51, scope: !31)
!37 = !DILocation(line: 52, column: 9, scope: !31)
!38 = !DILocation(line: 71, column: 19, scope: !31)
!39 = !DILocation(line: 55, column: 17, scope: !31)
!40 = !DILocation(line: 60, column: 21, scope: !31)
!41 = distinct !DISubprogram(name: "Parser.parse_decl", linkageName: "Parser.parse_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !42)
!42 = !{!43, !44, !45, !46, !47, !48, !49, !50, !51, !52, !53, !54}
!43 = !DILocalVariable(name: "start", scope: !41, file: !1, line: 77, type: !7)
!44 = !DILocalVariable(name: "has_annotations", scope: !41, file: !1, line: 82, type: !7)
!45 = !DILocalVariable(name: "ann", scope: !41, file: !1, line: 85, type: !7)
!46 = !DILocalVariable(name: "is_pub", scope: !41, file: !1, line: 98, type: !7)
!47 = !DILocalVariable(name: "effect", scope: !41, file: !1, line: 105, type: !7)
!48 = !DILocalVariable(name: "is_packed", scope: !41, file: !1, line: 114, type: !7)
!49 = !DILocalVariable(name: "endianness", scope: !41, file: !1, line: 115, type: !7)
!50 = !DILocalVariable(name: "alignment", scope: !41, file: !1, line: 116, type: !7)
!51 = !DILocalVariable(name: "size_assert", scope: !41, file: !1, line: 117, type: !7)
!52 = !DILocalVariable(name: "ai", scope: !41, file: !1, line: 119, type: !7)
!53 = !DILocalVariable(name: "ann_count", scope: !41, file: !1, line: 120, type: !7)
!54 = !DILocalVariable(name: "struct_annotations", scope: !41, file: !1, line: 143, type: !7)
!55 = !DILocation(line: 77, column: 9, scope: !41)
!56 = !DILocation(line: 77, scope: !41)
!57 = !DILocation(line: 82, column: 9, scope: !41)
!58 = !DILocation(line: 82, scope: !41)
!59 = !DILocation(line: 83, column: 9, scope: !41)
!60 = !DILocation(line: 84, column: 29, scope: !41)
!61 = !DILocation(line: 85, column: 13, scope: !41)
!62 = !DILocation(line: 85, scope: !41)
!63 = !DILocation(line: 98, column: 9, scope: !41)
!64 = !DILocation(line: 98, scope: !41)
!65 = !DILocation(line: 87, column: 17, scope: !41)
!66 = !DILocation(line: 100, column: 20, scope: !41)
!67 = !DILocation(line: 105, column: 9, scope: !41)
!68 = !DILocation(line: 105, scope: !41)
!69 = !DILocation(line: 107, column: 20, scope: !41)
!70 = !DILocation(line: 111, column: 13, scope: !41)
!71 = !DILocation(line: 186, column: 34, scope: !41)
!72 = !DILocation(line: 114, column: 13, scope: !41)
!73 = !DILocation(line: 114, scope: !41)
!74 = !DILocation(line: 115, column: 13, scope: !41)
!75 = !DILocation(line: 115, scope: !41)
!76 = !DILocation(line: 116, column: 13, scope: !41)
!77 = !DILocation(line: 116, scope: !41)
!78 = !DILocation(line: 117, column: 13, scope: !41)
!79 = !DILocation(line: 117, scope: !41)
!80 = !DILocation(line: 145, column: 13, scope: !41)
!81 = !DILocation(line: 183, column: 13, scope: !41)
!82 = !DILocation(line: 119, column: 17, scope: !41)
!83 = !DILocation(line: 119, scope: !41)
!84 = !DILocation(line: 120, column: 17, scope: !41)
!85 = !DILocation(line: 120, scope: !41)
!86 = !DILocation(line: 121, column: 17, scope: !41)
!87 = !DILocation(line: 140, column: 24, scope: !41)
!88 = !DILocation(line: 143, column: 13, scope: !41)
!89 = !DILocation(line: 143, scope: !41)
!90 = !DILocation(line: 144, column: 38, scope: !41)
!91 = !DILocation(line: 123, column: 35, scope: !41)
!92 = !DILocation(line: 126, column: 36, scope: !41)
!93 = !DILocation(line: 129, column: 36, scope: !41)
!94 = !DILocation(line: 132, column: 36, scope: !41)
!95 = !DILocation(line: 135, column: 35, scope: !41)
!96 = !DILocation(line: 138, column: 37, scope: !41)
!97 = !DILocation(line: 148, column: 13, scope: !41)
!98 = !DILocation(line: 151, column: 13, scope: !41)
!99 = !DILocation(line: 154, column: 13, scope: !41)
!100 = !DILocation(line: 157, column: 13, scope: !41)
!101 = !DILocation(line: 160, column: 13, scope: !41)
!102 = !DILocation(line: 163, column: 13, scope: !41)
!103 = !DILocation(line: 166, column: 13, scope: !41)
!104 = !DILocation(line: 169, column: 13, scope: !41)
!105 = !DILocation(line: 172, column: 13, scope: !41)
!106 = !DILocation(line: 175, column: 13, scope: !41)
!107 = !DILocation(line: 178, column: 13, scope: !41)
!108 = !DILocation(line: 191, column: 9, scope: !41)
!109 = distinct !DISubprogram(name: "Parser.parse_fn_decl", linkageName: "Parser.parse_fn_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !110)
!110 = !{!111, !112, !113, !114, !115, !116, !117, !118, !119, !120, !121}
!111 = !DILocalVariable(name: "fn_pos", scope: !109, file: !1, line: 199, type: !7)
!112 = !DILocalVariable(name: "name", scope: !109, file: !1, line: 200, type: !7)
!113 = !DILocalVariable(name: "type_params", scope: !109, file: !1, line: 207, type: !7)
!114 = !DILocalVariable(name: "params", scope: !109, file: !1, line: 208, type: !7)
!115 = !DILocalVariable(name: "open_steps", scope: !109, file: !1, line: 214, type: !7)
!116 = !DILocalVariable(name: "close_steps", scope: !109, file: !1, line: 229, type: !7)
!117 = !DILocalVariable(name: "ret_type", scope: !109, file: !1, line: 239, type: !7)
!118 = !DILocalVariable(name: "where_clauses", scope: !109, file: !1, line: 251, type: !7)
!119 = !DILocalVariable(name: "has_body", scope: !109, file: !1, line: 257, type: !7)
!120 = !DILocalVariable(name: "body_block", scope: !109, file: !1, line: 258, type: !7)
!121 = !DILocalVariable(name: "body", scope: !109, file: !1, line: 259, type: !7)
!122 = !DILocation(line: 199, column: 9, scope: !109)
!123 = !DILocation(line: 199, scope: !109)
!124 = !DILocation(line: 200, column: 9, scope: !109)
!125 = !DILocation(line: 200, scope: !109)
!126 = !DILocation(line: 202, column: 18, scope: !109)
!127 = !DILocation(line: 207, column: 9, scope: !109)
!128 = !DILocation(line: 207, scope: !109)
!129 = !DILocation(line: 208, column: 9, scope: !109)
!130 = !DILocation(line: 208, scope: !109)
!131 = !DILocation(line: 211, column: 20, scope: !109)
!132 = !DILocation(line: 214, column: 13, scope: !109)
!133 = !DILocation(line: 214, scope: !109)
!134 = !DILocation(line: 215, column: 13, scope: !109)
!135 = !DILocation(line: 221, column: 24, scope: !109)
!136 = !DILocation(line: 217, column: 28, scope: !109)
!137 = !DILocation(line: 232, column: 29, scope: !109)
!138 = !DILocation(line: 239, column: 9, scope: !109)
!139 = !DILocation(line: 239, scope: !109)
!140 = !DILocation(line: 229, column: 13, scope: !109)
!141 = !DILocation(line: 229, scope: !109)
!142 = !DILocation(line: 230, column: 13, scope: !109)
!143 = !DILocation(line: 242, column: 26, scope: !109)
!144 = !DILocation(line: 251, column: 9, scope: !109)
!145 = !DILocation(line: 251, scope: !109)
!146 = !DILocation(line: 253, column: 27, scope: !109)
!147 = !DILocation(line: 257, column: 9, scope: !109)
!148 = !DILocation(line: 257, scope: !109)
!149 = !DILocation(line: 258, column: 9, scope: !109)
!150 = !DILocation(line: 258, scope: !109)
!151 = !DILocation(line: 259, column: 9, scope: !109)
!152 = !DILocation(line: 259, scope: !109)
!153 = !DILocation(line: 261, column: 24, scope: !109)
!154 = !DILocation(line: 262, column: 22, scope: !109)
!155 = !DILocation(line: 268, column: 24, scope: !109)
!156 = !DILocation(line: 269, column: 18, scope: !109)
!157 = !DILocation(line: 272, column: 9, scope: !109)
!158 = distinct !DISubprogram(name: "Parser.parse_struct_decl_full", linkageName: "Parser.parse_struct_decl_full", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !159)
!159 = !{!160, !161, !162, !163, !164, !165, !166, !167, !168, !169, !170, !171, !172, !173, !174}
!160 = !DILocalVariable(name: "struct_pos", scope: !158, file: !1, line: 312, type: !7)
!161 = !DILocalVariable(name: "name", scope: !158, file: !1, line: 313, type: !7)
!162 = !DILocalVariable(name: "type_params", scope: !158, file: !1, line: 319, type: !7)
!163 = !DILocalVariable(name: "fields", scope: !158, file: !1, line: 324, type: !7)
!164 = !DILocalVariable(name: "methods", scope: !158, file: !1, line: 325, type: !7)
!165 = !DILocalVariable(name: "embeds", scope: !158, file: !1, line: 326, type: !7)
!166 = !DILocalVariable(name: "rb", scope: !158, file: !1, line: 327, type: !7)
!167 = !DILocalVariable(name: "steps", scope: !158, file: !1, line: 328, type: !7)
!168 = !DILocalVariable(name: "before", scope: !158, file: !1, line: 344, type: !7)
!169 = !DILocalVariable(name: "member_pub", scope: !158, file: !1, line: 345, type: !7)
!170 = !DILocalVariable(name: "eff_name", scope: !158, file: !1, line: 355, type: !7)
!171 = !DILocalVariable(name: "field_pos", scope: !158, file: !1, line: 358, type: !7)
!172 = !DILocalVariable(name: "field_name", scope: !158, file: !1, line: 359, type: !7)
!173 = !DILocalVariable(name: "field_type", scope: !158, file: !1, line: 360, type: !7)
!174 = !DILocalVariable(name: "default_value", scope: !158, file: !1, line: 374, type: !7)
!175 = !DILocation(line: 308, column: 9, scope: !176)
!176 = distinct !DISubprogram(name: "Parser.parse_struct_decl", linkageName: "Parser.parse_struct_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!177 = !DILocation(line: 312, column: 9, scope: !158)
!178 = !DILocation(line: 312, scope: !158)
!179 = !DILocation(line: 313, column: 9, scope: !158)
!180 = !DILocation(line: 313, scope: !158)
!181 = !DILocation(line: 315, column: 18, scope: !158)
!182 = !DILocation(line: 319, column: 9, scope: !158)
!183 = !DILocation(line: 319, scope: !158)
!184 = !DILocation(line: 324, column: 9, scope: !158)
!185 = !DILocation(line: 324, scope: !158)
!186 = !DILocation(line: 325, column: 9, scope: !158)
!187 = !DILocation(line: 325, scope: !158)
!188 = !DILocation(line: 326, column: 9, scope: !158)
!189 = !DILocation(line: 326, scope: !158)
!190 = !DILocation(line: 327, column: 9, scope: !158)
!191 = !DILocation(line: 327, scope: !158)
!192 = !DILocation(line: 328, column: 9, scope: !158)
!193 = !DILocation(line: 328, scope: !158)
!194 = !DILocation(line: 329, column: 9, scope: !158)
!195 = !DILocation(line: 394, column: 17, scope: !158)
!196 = !DILocation(line: 332, column: 17, scope: !158)
!197 = !DILocation(line: 334, column: 19, scope: !158)
!198 = !DILocation(line: 337, column: 17, scope: !158)
!199 = !DILocation(line: 341, column: 17, scope: !158)
!200 = !DILocation(line: 344, column: 13, scope: !158)
!201 = !DILocation(line: 344, scope: !158)
!202 = !DILocation(line: 345, column: 13, scope: !158)
!203 = !DILocation(line: 345, scope: !158)
!204 = !DILocation(line: 347, column: 28, scope: !158)
!205 = !DILocation(line: 355, column: 17, scope: !158)
!206 = !DILocation(line: 355, scope: !158)
!207 = !DILocation(line: 358, column: 17, scope: !158)
!208 = !DILocation(line: 358, scope: !158)
!209 = !DILocation(line: 359, column: 17, scope: !158)
!210 = !DILocation(line: 359, scope: !158)
!211 = !DILocation(line: 360, column: 17, scope: !158)
!212 = !DILocation(line: 360, scope: !158)
!213 = !DILocation(line: 377, column: 35, scope: !158)
!214 = !DILocation(line: 364, column: 36, scope: !158)
!215 = !DILocation(line: 371, column: 36, scope: !158)
!216 = !DILocation(line: 374, column: 17, scope: !158)
!217 = !DILocation(line: 374, scope: !158)
!218 = !DILocation(line: 416, column: 9, scope: !158)
!219 = distinct !DISubprogram(name: "Parser.warn_unsupported_annotations", linkageName: "Parser.warn_unsupported_annotations", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!220 = !DILocation(line: 292, column: 9, scope: !221)
!221 = distinct !DISubprogram(name: "Parser.consume_annotations", linkageName: "Parser.consume_annotations", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !222)
!222 = !{!223}
!223 = !DILocalVariable(name: "anns", scope: !221, file: !1, line: 290, type: !7)
!224 = !DILocation(line: 303, column: 38, scope: !219)
!225 = distinct !DISubprogram(name: "Parser.parse_enum_decl", linkageName: "Parser.parse_enum_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !226)
!226 = !{!227, !228, !229, !230, !231, !232, !233, !234, !235, !236, !237}
!227 = !DILocalVariable(name: "enum_pos", scope: !225, file: !1, line: 433, type: !7)
!228 = !DILocalVariable(name: "name", scope: !225, file: !1, line: 434, type: !7)
!229 = !DILocalVariable(name: "type_params", scope: !225, file: !1, line: 440, type: !7)
!230 = !DILocalVariable(name: "variants", scope: !225, file: !1, line: 445, type: !7)
!231 = !DILocalVariable(name: "rb", scope: !225, file: !1, line: 446, type: !7)
!232 = !DILocalVariable(name: "steps", scope: !225, file: !1, line: 447, type: !7)
!233 = !DILocalVariable(name: "before", scope: !225, file: !1, line: 463, type: !7)
!234 = !DILocalVariable(name: "variant_pos", scope: !225, file: !1, line: 478, type: !7)
!235 = !DILocalVariable(name: "variant_name", scope: !225, file: !1, line: 479, type: !7)
!236 = !DILocalVariable(name: "types", scope: !225, file: !1, line: 480, type: !7)
!237 = !DILocalVariable(name: "tuple_steps", scope: !225, file: !1, line: 483, type: !7)
!238 = !DILocation(line: 433, column: 9, scope: !225)
!239 = !DILocation(line: 433, scope: !225)
!240 = !DILocation(line: 434, column: 9, scope: !225)
!241 = !DILocation(line: 434, scope: !225)
!242 = !DILocation(line: 436, column: 18, scope: !225)
!243 = !DILocation(line: 440, column: 9, scope: !225)
!244 = !DILocation(line: 440, scope: !225)
!245 = !DILocation(line: 445, column: 9, scope: !225)
!246 = !DILocation(line: 445, scope: !225)
!247 = !DILocation(line: 446, column: 9, scope: !225)
!248 = !DILocation(line: 446, scope: !225)
!249 = !DILocation(line: 447, column: 9, scope: !225)
!250 = !DILocation(line: 447, scope: !225)
!251 = !DILocation(line: 448, column: 9, scope: !225)
!252 = !DILocation(line: 493, column: 29, scope: !225)
!253 = !DILocation(line: 451, column: 17, scope: !225)
!254 = !DILocation(line: 453, column: 19, scope: !225)
!255 = !DILocation(line: 456, column: 17, scope: !225)
!256 = !DILocation(line: 460, column: 17, scope: !225)
!257 = !DILocation(line: 463, column: 13, scope: !225)
!258 = !DILocation(line: 463, scope: !225)
!259 = !DILocation(line: 466, column: 17, scope: !225)
!260 = !DILocation(line: 475, column: 17, scope: !225)
!261 = !DILocation(line: 478, column: 13, scope: !225)
!262 = !DILocation(line: 478, scope: !225)
!263 = !DILocation(line: 479, column: 13, scope: !225)
!264 = !DILocation(line: 479, scope: !225)
!265 = !DILocation(line: 480, column: 13, scope: !225)
!266 = !DILocation(line: 480, scope: !225)
!267 = !DILocation(line: 483, column: 17, scope: !225)
!268 = !DILocation(line: 483, scope: !225)
!269 = !DILocation(line: 484, column: 17, scope: !225)
!270 = !DILocation(line: 487, column: 25, scope: !225)
!271 = !DILocation(line: 489, column: 33, scope: !225)
!272 = !DILocation(line: 530, column: 9, scope: !225)
!273 = distinct !DISubprogram(name: "Parser.parse_bitfield_decl", linkageName: "Parser.parse_bitfield_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !274)
!274 = !{!275, !276, !277, !278, !279, !280, !281, !282, !283, !284, !285, !286}
!275 = !DILocalVariable(name: "bf_pos", scope: !273, file: !1, line: 545, type: !7)
!276 = !DILocalVariable(name: "name", scope: !273, file: !1, line: 546, type: !7)
!277 = !DILocalVariable(name: "backing", scope: !273, file: !1, line: 554, type: !7)
!278 = !DILocalVariable(name: "fields", scope: !273, file: !1, line: 570, type: !7)
!279 = !DILocalVariable(name: "rb", scope: !273, file: !1, line: 571, type: !7)
!280 = !DILocalVariable(name: "steps", scope: !273, file: !1, line: 572, type: !7)
!281 = !DILocalVariable(name: "field_pos", scope: !273, file: !1, line: 588, type: !7)
!282 = !DILocalVariable(name: "field_name", scope: !273, file: !1, line: 589, type: !7)
!283 = !DILocalVariable(name: "hi", scope: !273, file: !1, line: 605, type: !7)
!284 = !DILocalVariable(name: "lo", scope: !273, file: !1, line: 606, type: !7)
!285 = !DILocalVariable(name: "hi_lit", scope: !273, file: !1, line: 608, type: !7)
!286 = !DILocalVariable(name: "lo_lit", scope: !273, file: !1, line: 613, type: !7)
!287 = !DILocation(line: 545, column: 9, scope: !273)
!288 = !DILocation(line: 545, scope: !273)
!289 = !DILocation(line: 546, column: 9, scope: !273)
!290 = !DILocation(line: 546, scope: !273)
!291 = !DILocation(line: 548, column: 18, scope: !273)
!292 = !DILocation(line: 554, column: 9, scope: !273)
!293 = !DILocation(line: 554, scope: !273)
!294 = !DILocation(line: 558, column: 25, scope: !273)
!295 = !DILocation(line: 570, column: 9, scope: !273)
!296 = !DILocation(line: 570, scope: !273)
!297 = !DILocation(line: 571, column: 9, scope: !273)
!298 = !DILocation(line: 571, scope: !273)
!299 = !DILocation(line: 572, column: 9, scope: !273)
!300 = !DILocation(line: 572, scope: !273)
!301 = !DILocation(line: 573, column: 9, scope: !273)
!302 = !DILocation(line: 620, column: 24, scope: !273)
!303 = !DILocation(line: 576, column: 17, scope: !273)
!304 = !DILocation(line: 578, column: 19, scope: !273)
!305 = !DILocation(line: 581, column: 17, scope: !273)
!306 = !DILocation(line: 585, column: 17, scope: !273)
!307 = !DILocation(line: 588, column: 13, scope: !273)
!308 = !DILocation(line: 588, scope: !273)
!309 = !DILocation(line: 589, column: 13, scope: !273)
!310 = !DILocation(line: 589, scope: !273)
!311 = !DILocation(line: 591, column: 28, scope: !273)
!312 = !DILocation(line: 594, column: 17, scope: !273)
!313 = !DILocation(line: 598, column: 17, scope: !273)
!314 = !DILocation(line: 605, column: 13, scope: !273)
!315 = !DILocation(line: 605, scope: !273)
!316 = !DILocation(line: 606, column: 13, scope: !273)
!317 = !DILocation(line: 606, scope: !273)
!318 = !DILocation(line: 608, column: 17, scope: !273)
!319 = !DILocation(line: 608, scope: !273)
!320 = !DILocation(line: 609, column: 20, scope: !273)
!321 = !DILocation(line: 613, column: 25, scope: !273)
!322 = !DILocation(line: 613, scope: !273)
!323 = !DILocation(line: 614, column: 28, scope: !273)
!324 = !DILocation(line: 637, column: 9, scope: !273)
!325 = distinct !DISubprogram(name: "Parser.parse_foreign_block", linkageName: "Parser.parse_foreign_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !326)
!326 = !{!327, !328, !329, !330, !331, !332, !333, !334, !335, !336, !337, !338}
!327 = !DILocalVariable(name: "raw_anns", scope: !325, file: !1, line: 655, type: !7)
!328 = !DILocalVariable(name: "annotations", scope: !325, file: !1, line: 656, type: !7)
!329 = !DILocalVariable(name: "seen_isolated", scope: !325, file: !1, line: 657, type: !7)
!330 = !DILocalVariable(name: "seen_capabilities", scope: !325, file: !1, line: 658, type: !7)
!331 = !DILocalVariable(name: "ann_count", scope: !325, file: !1, line: 659, type: !7)
!332 = !DILocalVariable(name: "ai", scope: !325, file: !1, line: 660, type: !7)
!333 = !DILocalVariable(name: "ann", scope: !325, file: !1, line: 662, type: !7)
!334 = !DILocalVariable(name: "abi", scope: !325, file: !1, line: 685, type: !7)
!335 = !DILocalVariable(name: "link_lib", scope: !325, file: !1, line: 695, type: !7)
!336 = !DILocalVariable(name: "lex", scope: !325, file: !1, line: 698, type: !7)
!337 = !DILocalVariable(name: "funcs", scope: !325, file: !1, line: 715, type: !7)
!338 = !DILocalVariable(name: "steps", scope: !325, file: !1, line: 716, type: !7)
!339 = !DILocation(line: 655, column: 9, scope: !325)
!340 = !DILocation(line: 655, scope: !325)
!341 = !DILocation(line: 656, column: 9, scope: !325)
!342 = !DILocation(line: 656, scope: !325)
!343 = !DILocation(line: 657, column: 9, scope: !325)
!344 = !DILocation(line: 657, scope: !325)
!345 = !DILocation(line: 658, column: 9, scope: !325)
!346 = !DILocation(line: 658, scope: !325)
!347 = !DILocation(line: 659, column: 9, scope: !325)
!348 = !DILocation(line: 659, scope: !325)
!349 = !DILocation(line: 660, column: 9, scope: !325)
!350 = !DILocation(line: 660, scope: !325)
!351 = !DILocation(line: 661, column: 9, scope: !325)
!352 = !DILocation(line: 662, column: 13, scope: !325)
!353 = !DILocation(line: 662, scope: !325)
!354 = !DILocation(line: 680, column: 16, scope: !325)
!355 = !DILocation(line: 685, column: 9, scope: !325)
!356 = !DILocation(line: 685, scope: !325)
!357 = !DILocation(line: 668, column: 35, scope: !325)
!358 = !DILocation(line: 675, column: 39, scope: !325)
!359 = !DILocation(line: 687, column: 17, scope: !325)
!360 = !DILocation(line: 695, column: 9, scope: !325)
!361 = !DILocation(line: 695, scope: !325)
!362 = !DILocation(line: 698, column: 13, scope: !325)
!363 = !DILocation(line: 698, scope: !325)
!364 = !DILocation(line: 703, column: 30, scope: !325)
!365 = !DILocation(line: 715, column: 9, scope: !325)
!366 = !DILocation(line: 715, scope: !325)
!367 = !DILocation(line: 716, column: 9, scope: !325)
!368 = !DILocation(line: 716, scope: !325)
!369 = !DILocation(line: 717, column: 9, scope: !325)
!370 = !DILocation(line: 731, column: 19, scope: !325)
!371 = !DILocation(line: 735, column: 9, scope: !325)
!372 = !DILocation(line: 720, column: 17, scope: !325)
!373 = !DILocation(line: 290, column: 9, scope: !221)
!374 = !DILocation(line: 290, scope: !221)
!375 = !DILocation(line: 291, column: 34, scope: !221)
!376 = distinct !DISubprogram(name: "Parser.parse_foreign_fn_sig", linkageName: "Parser.parse_foreign_fn_sig", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !377)
!377 = !{!378, !379, !380, !381}
!378 = !DILocalVariable(name: "fn_pos", scope: !376, file: !1, line: 745, type: !7)
!379 = !DILocalVariable(name: "name", scope: !376, file: !1, line: 746, type: !7)
!380 = !DILocalVariable(name: "params", scope: !376, file: !1, line: 753, type: !7)
!381 = !DILocalVariable(name: "ret_type", scope: !376, file: !1, line: 758, type: !7)
!382 = !DILocation(line: 745, column: 9, scope: !376)
!383 = !DILocation(line: 745, scope: !376)
!384 = !DILocation(line: 746, column: 9, scope: !376)
!385 = !DILocation(line: 746, scope: !376)
!386 = !DILocation(line: 748, column: 18, scope: !376)
!387 = !DILocation(line: 753, column: 9, scope: !376)
!388 = !DILocation(line: 753, scope: !376)
!389 = !DILocation(line: 758, column: 9, scope: !376)
!390 = !DILocation(line: 758, scope: !376)
!391 = !DILocation(line: 761, column: 26, scope: !376)
!392 = !DILocation(line: 764, column: 9, scope: !376)
