; ModuleID = 'bootstrap/stage2/src/tools/fmt/style.vl'
source_filename = "bootstrap/stage2/src/tools/fmt/style.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"use \00" }>
@.vstr.5 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"use std.\00" }>
@.vstr.6 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"use vendor.\00" }>
@.vstr.7 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"use ext.\00" }>
@.vstr.8 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"keep\00" }>
@.vstr.9 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"indent\00" }>
@.vstr.10 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"trim-trailing\00" }>
@.vstr.11 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"sort-imports\00" }>
@.vstr.12 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"normalize-braces\00" }>
@.vstr.13 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"add-trailing-newline\00" }>
@.vstr.14 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"remove-blank-lines\00" }>
@.vstr.15 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>

declare i64 @println(i64)

declare i64 @__vela_string_concat(i64, i64)

define internal i64 @scat_s(i64 %0, i64 %1) !dbg !2 {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 8
  %b = alloca i64, align 8
  store i64 %1, ptr %b, align 8
  %a1 = load i64, ptr %a, align 8, !dbg !5, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !5, !tbaa !6
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !5
  ret i64 %call, !dbg !5
}

define internal i64 @ends_with(i64 %0, i64 %1) !dbg !10 {
entry:
  %s = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %s, align 8, !dbg !5
  %p = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %p, align 8, !dbg !5
  %s1 = load i64, ptr %s, align 8, !dbg !5, !tbaa !6
  %call = call i64 @len(i64 %s1), !dbg !5
  %p2 = load i64, ptr %p, align 8, !dbg !5, !tbaa !6
  %call3 = call i64 @len(i64 %p2), !dbg !5
  %lt = icmp slt i64 %call, %call3, !dbg !5
  %lt.i64 = zext i1 %lt to i64, !dbg !5
  %cond = trunc i64 %lt.i64 to i1, !dbg !5
  br i1 %cond, label %then, label %else, !dbg !5

then:                                             ; preds = %entry
  ret i64 0, !dbg !15

else:                                             ; preds = %entry
  br label %merge, !dbg !15

merge:                                            ; preds = %else
  %s4 = load i64, ptr %s, align 8, !dbg !16, !tbaa !6
  %call5 = call i64 @len(i64 %s4), !dbg !16
  %p6 = load i64, ptr %p, align 8, !dbg !16, !tbaa !6
  %call7 = call i64 @len(i64 %p6), !dbg !16
  %sub = sub i64 %call5, %call7, !dbg !16
  %off = alloca i64, align 8, !dbg !16
  store i64 %sub, ptr %off, align 8, !dbg !16
    #dbg_declare(ptr %off, !12, !DIExpression(), !17)
  %i = alloca i64, align 8, !dbg !18
  store i64 0, ptr %i, align 8, !dbg !18, !tbaa !6
    #dbg_declare(ptr %i, !14, !DIExpression(), !19)
  br label %while.cond, !dbg !20

while.cond:                                       ; preds = %merge22, %merge
  %i8 = load i64, ptr %i, align 8, !dbg !20, !tbaa !6
  %p9 = load i64, ptr %p, align 8, !dbg !20, !tbaa !6
  %call10 = call i64 @len(i64 %p9), !dbg !20
  %lt11 = icmp slt i64 %i8, %call10, !dbg !20
  %lt.i6412 = zext i1 %lt11 to i64, !dbg !20
  %cond13 = trunc i64 %lt.i6412 to i1, !dbg !20
  br i1 %cond13, label %while.body, label %while.end, !dbg !20

while.body:                                       ; preds = %while.cond
  %s14 = load i64, ptr %s, align 8, !dbg !20, !tbaa !6
  %i15 = load i64, ptr %i, align 8, !dbg !20, !tbaa !6
  %add = add i64 %sub, %i15, !dbg !20
  %chr = call i64 @byte_at(i64 %s14, i64 %add), !dbg !20
  %p16 = load i64, ptr %p, align 8, !dbg !20, !tbaa !6
  %i17 = load i64, ptr %i, align 8, !dbg !20, !tbaa !6
  %chr18 = call i64 @byte_at(i64 %p16, i64 %i17), !dbg !20
  %ne = icmp ne i64 %chr, %chr18, !dbg !20
  %ne.i64 = zext i1 %ne to i64, !dbg !20
  %cond19 = trunc i64 %ne.i64 to i1, !dbg !20
  br i1 %cond19, label %then20, label %else21, !dbg !20

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !21

then20:                                           ; preds = %while.body
  ret i64 0, !dbg !22

else21:                                           ; preds = %while.body
  br label %merge22, !dbg !22

merge22:                                          ; preds = %else21
  %i23 = load i64, ptr %i, align 8, !dbg !23, !tbaa !6
  %add24 = add i64 %i23, 1, !dbg !23
  store i64 %add24, ptr %i, align 8, !dbg !23, !tbaa !6
  br label %while.cond, !dbg !23
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define internal i64 @skip_ws(i64 %0) !dbg !24 {
entry:
  %line = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %line, align 8, !dbg !21
  %i = alloca i64, align 8, !dbg !28
  store i64 0, ptr %i, align 8, !dbg !28, !tbaa !6
    #dbg_declare(ptr %i, !26, !DIExpression(), !29)
  br label %while.cond, !dbg !30

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !30, !tbaa !6
  %line2 = load i64, ptr %line, align 8, !dbg !30, !tbaa !6
  %call = call i64 @len(i64 %line2), !dbg !30
  %lt = icmp slt i64 %i1, %call, !dbg !30
  %lt.i64 = zext i1 %lt to i64, !dbg !30
  %cond = trunc i64 %lt.i64 to i1, !dbg !30
  br i1 %cond, label %while.body, label %while.end, !dbg !30

while.body:                                       ; preds = %while.cond
  %line3 = load i64, ptr %line, align 8, !dbg !31, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !31, !tbaa !6
  %chr = call i64 @byte_at(i64 %line3, i64 %i4), !dbg !31
  %b = alloca i64, align 8, !dbg !31
  store i64 %chr, ptr %b, align 8, !dbg !31
    #dbg_declare(ptr %b, !27, !DIExpression(), !32)
  %ne = icmp ne i64 %chr, 32, !dbg !31
  %ne.i64 = zext i1 %ne to i64, !dbg !31
  %and.l = trunc i64 %ne.i64 to i1, !dbg !31
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !31

while.end:                                        ; preds = %while.cond
  %i10 = load i64, ptr %i, align 8, !dbg !33, !tbaa !6
  ret i64 %i10, !dbg !33

and.rhs:                                          ; preds = %while.body
  %ne5 = icmp ne i64 %chr, 9, !dbg !31
  %ne.i646 = zext i1 %ne5 to i64, !dbg !31
  %and.r = trunc i64 %ne.i646 to i1, !dbg !31
  br label %and.merge, !dbg !31

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %ne.i646, %and.rhs ], !dbg !31
  %cond7 = trunc i64 %and to i1, !dbg !31
  br i1 %cond7, label %then, label %else, !dbg !31

then:                                             ; preds = %and.merge
  %i8 = load i64, ptr %i, align 8, !dbg !34, !tbaa !6
  ret i64 %i8, !dbg !34

else:                                             ; preds = %and.merge
  br label %merge, !dbg !34

merge:                                            ; preds = %else
  %i9 = load i64, ptr %i, align 8, !dbg !35, !tbaa !6
  %add = add i64 %i9, 1, !dbg !35
  store i64 %add, ptr %i, align 8, !dbg !35, !tbaa !6
  br label %while.cond, !dbg !35
}

define internal i64 @last_nonws(i64 %0) !dbg !36 {
entry:
  %line = alloca i64, align 8, !dbg !33
  store i64 %0, ptr %line, align 8, !dbg !33
  %end = alloca i64, align 8, !dbg !40
  %line1 = load i64, ptr %line, align 8, !dbg !40, !tbaa !6
  %call = call i64 @len(i64 %line1), !dbg !40
  store i64 %call, ptr %end, align 8, !dbg !40, !tbaa !6
    #dbg_declare(ptr %end, !38, !DIExpression(), !41)
  br label %while.cond, !dbg !42

while.cond:                                       ; preds = %merge, %entry
  %end2 = load i64, ptr %end, align 8, !dbg !42, !tbaa !6
  %gt = icmp sgt i64 %end2, 0, !dbg !42
  %gt.i64 = zext i1 %gt to i64, !dbg !42
  %cond = trunc i64 %gt.i64 to i1, !dbg !42
  br i1 %cond, label %while.body, label %while.end, !dbg !42

while.body:                                       ; preds = %while.cond
  %line3 = load i64, ptr %line, align 8, !dbg !43, !tbaa !6
  %end4 = load i64, ptr %end, align 8, !dbg !43, !tbaa !6
  %sub = sub i64 %end4, 1, !dbg !43
  %chr = call i64 @byte_at(i64 %line3, i64 %sub), !dbg !43
  %b = alloca i64, align 8, !dbg !43
  store i64 %chr, ptr %b, align 8, !dbg !43
    #dbg_declare(ptr %b, !39, !DIExpression(), !44)
  %ne = icmp ne i64 %chr, 32, !dbg !43
  %ne.i64 = zext i1 %ne to i64, !dbg !43
  %and.l = trunc i64 %ne.i64 to i1, !dbg !43
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !43

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !45

and.rhs:                                          ; preds = %while.body
  %ne5 = icmp ne i64 %chr, 9, !dbg !43
  %ne.i646 = zext i1 %ne5 to i64, !dbg !43
  %and.r = trunc i64 %ne.i646 to i1, !dbg !43
  br label %and.merge, !dbg !43

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %ne.i646, %and.rhs ], !dbg !43
  %and.l7 = trunc i64 %and to i1, !dbg !43
  br i1 %and.l7, label %and.rhs8, label %and.merge9, !dbg !43

and.rhs8:                                         ; preds = %and.merge
  %ne10 = icmp ne i64 %chr, 13, !dbg !43
  %ne.i6411 = zext i1 %ne10 to i64, !dbg !43
  %and.r12 = trunc i64 %ne.i6411 to i1, !dbg !43
  br label %and.merge9, !dbg !43

and.merge9:                                       ; preds = %and.rhs8, %and.merge
  %and13 = phi i64 [ 0, %and.merge ], [ %ne.i6411, %and.rhs8 ], !dbg !43
  %cond14 = trunc i64 %and13 to i1, !dbg !43
  br i1 %cond14, label %then, label %else, !dbg !43

then:                                             ; preds = %and.merge9
  %end15 = load i64, ptr %end, align 8, !dbg !46, !tbaa !6
  ret i64 %end15, !dbg !46

else:                                             ; preds = %and.merge9
  br label %merge, !dbg !46

merge:                                            ; preds = %else
  %end16 = load i64, ptr %end, align 8, !dbg !47, !tbaa !6
  %sub17 = sub i64 %end16, 1, !dbg !47
  store i64 %sub17, ptr %end, align 8, !dbg !47, !tbaa !6
  br label %while.cond, !dbg !47
}

define i64 @FormatConfig.__field_get_indent_width(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !45
  %indent_width = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %indent_width, !dbg !45
}

define i64 @FormatConfig.__field_set_indent_width(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @FormatConfig.__field_get_max_line_width(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !45
  %max_line_width = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %max_line_width, !dbg !45
}

define i64 @FormatConfig.__field_set_max_line_width(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @FormatConfig.__field_get_trailing_newline(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !45
  %trailing_newline = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %trailing_newline, !dbg !45
}

define i64 @FormatConfig.__field_set_trailing_newline(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @FormatConfig.__field_get_trim_trailing_ws(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !45
  %trim_trailing_ws = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %trim_trailing_ws, !dbg !45
}

define i64 @FormatConfig.__field_set_trim_trailing_ws(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @FormatConfig.__field_get_brace_style(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !45
  %brace_style = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %brace_style, !dbg !45
}

define i64 @FormatConfig.__field_set_brace_style(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @FormatConfig.__field_get_sort_imports(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !45
  %sort_imports = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %sort_imports, !dbg !45
}

define i64 @FormatConfig.__field_set_sort_imports(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @FormatToken.Indent() {
entry:
  ret i64 0, !dbg !45
}

define i64 @FormatToken.Dedent() {
entry:
  ret i64 1, !dbg !45
}

define i64 @FormatToken.Newline() {
entry:
  ret i64 2, !dbg !45
}

define i64 @FormatToken.Space() {
entry:
  ret i64 3, !dbg !45
}

define i64 @FormatToken.Text() {
entry:
  ret i64 4, !dbg !45
}

define i64 @FormatToken.LineComment() {
entry:
  ret i64 5, !dbg !45
}

define i64 @FormatToken.BlockComment() {
entry:
  ret i64 6, !dbg !45
}

define i64 @FormatToken.StringLiteral() {
entry:
  ret i64 7, !dbg !45
}

define i64 @FormatToken.RawString() {
entry:
  ret i64 8, !dbg !45
}

define i64 @FormatLine.__field_get_indent_level(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !45
  %indent_level = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %indent_level, !dbg !45
}

define i64 @FormatLine.__field_set_indent_level(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @FormatLine.__field_get_tokens(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !45
  %tokens = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %tokens, !dbg !45
}

define i64 @FormatLine.__field_set_tokens(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @FormatLine.__field_get_is_blank(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !45
  %is_blank = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %is_blank, !dbg !45
}

define i64 @FormatLine.__field_set_is_blank(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @FormatLine.__field_get_is_comment(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !45
  %is_comment = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %is_comment, !dbg !45
}

define i64 @FormatLine.__field_set_is_comment(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @FormatLine.__field_get_original_line_num(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !45
  %original_line_num = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %original_line_num, !dbg !45
}

define i64 @FormatLine.__field_set_original_line_num(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @ImportGroup.__field_get_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !45
  %kind = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %kind, !dbg !45
}

define i64 @ImportGroup.__field_set_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @ImportGroup.__field_get_lines(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !45
  %lines = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %lines, !dbg !45
}

define i64 @ImportGroup.__field_set_lines(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @ImportGroup.__field_get_sorted(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !45
  %sorted = load i64, ptr %f.ptr, align 8, !dbg !45
  ret i64 %sorted, !dbg !45
}

define i64 @ImportGroup.__field_set_sorted(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !45
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !45
  store i64 %1, ptr %f.ptr, align 8, !dbg !45
  ret i64 0, !dbg !45
}

define i64 @FormatAction.ActKeep() {
entry:
  ret i64 0, !dbg !45
}

define i64 @FormatAction.ActIndent() {
entry:
  ret i64 1, !dbg !45
}

define i64 @FormatAction.ActTrimTrailing() {
entry:
  ret i64 2, !dbg !45
}

define i64 @FormatAction.ActSortImports() {
entry:
  ret i64 3, !dbg !45
}

define i64 @FormatAction.ActNormalizeBraces() {
entry:
  ret i64 4, !dbg !45
}

define i64 @FormatAction.ActAddTrailingNL() {
entry:
  ret i64 5, !dbg !45
}

define i64 @FormatAction.ActRemoveBlankLines() {
entry:
  ret i64 6, !dbg !45
}

define i64 @default_format_config() !dbg !48 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !49
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !49
  store i64 4, ptr %field, align 8, !dbg !49
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !49
  store i64 100, ptr %field1, align 8, !dbg !49
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !49
  store i64 1, ptr %field2, align 8, !dbg !49
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !49
  store i64 1, ptr %field3, align 8, !dbg !49
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !49
  store i64 0, ptr %field4, align 8, !dbg !49
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !49
  store i64 1, ptr %field5, align 8, !dbg !49
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !49
  ret i64 %struct.i64, !dbg !49
}

declare noalias ptr @malloc(i32)

define i64 @make_indent(i64 %0, i64 %1) !dbg !50 {
entry:
  %level = alloca i64, align 8, !dbg !49
  store i64 %0, ptr %level, align 8, !dbg !49
  %width = alloca i64, align 8, !dbg !49
  store i64 %1, ptr %width, align 8, !dbg !49
  %level1 = load i64, ptr %level, align 8, !dbg !55, !tbaa !6
  %width2 = load i64, ptr %width, align 8, !dbg !55, !tbaa !6
  %mul = mul i64 %level1, %width2, !dbg !55
  %total = alloca i64, align 8, !dbg !55
  store i64 %mul, ptr %total, align 8, !dbg !55
    #dbg_declare(ptr %total, !52, !DIExpression(), !56)
  %result = alloca i64, align 8, !dbg !57
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !57, !tbaa !6
    #dbg_declare(ptr %result, !53, !DIExpression(), !58)
  %i = alloca i64, align 8, !dbg !59
  store i64 0, ptr %i, align 8, !dbg !59, !tbaa !6
    #dbg_declare(ptr %i, !54, !DIExpression(), !60)
  br label %while.cond, !dbg !61

while.cond:                                       ; preds = %while.body, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !61, !tbaa !6
  %lt = icmp slt i64 %i3, %mul, !dbg !61
  %lt.i64 = zext i1 %lt to i64, !dbg !61
  %cond = trunc i64 %lt.i64 to i1, !dbg !61
  br i1 %cond, label %while.body, label %while.end, !dbg !61

while.body:                                       ; preds = %while.cond
  %result4 = load i64, ptr %result, align 8, !dbg !62, !tbaa !6
  %call = call i64 @scat_s(i64 %result4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !62
  store i64 %call, ptr %result, align 8, !dbg !62, !tbaa !6
  %i5 = load i64, ptr %i, align 8, !dbg !63, !tbaa !6
  %add = add i64 %i5, 1, !dbg !63
  store i64 %add, ptr %i, align 8, !dbg !63, !tbaa !6
  br label %while.cond, !dbg !63

while.end:                                        ; preds = %while.cond
  %result6 = load i64, ptr %result, align 8, !dbg !64, !tbaa !6
  ret i64 %result6, !dbg !64
}

define i64 @count_indent(i64 %0) !dbg !65 {
entry:
  %line = alloca i64, align 8, !dbg !64
  store i64 %0, ptr %line, align 8, !dbg !64
  %count = alloca i64, align 8, !dbg !70
  store i64 0, ptr %count, align 8, !dbg !70, !tbaa !6
    #dbg_declare(ptr %count, !67, !DIExpression(), !71)
  %i = alloca i64, align 8, !dbg !72
  store i64 0, ptr %i, align 8, !dbg !72, !tbaa !6
    #dbg_declare(ptr %i, !68, !DIExpression(), !73)
  br label %while.cond, !dbg !74

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !74, !tbaa !6
  %line2 = load i64, ptr %line, align 8, !dbg !74, !tbaa !6
  %call = call i64 @len(i64 %line2), !dbg !74
  %lt = icmp slt i64 %i1, %call, !dbg !74
  %lt.i64 = zext i1 %lt to i64, !dbg !74
  %cond = trunc i64 %lt.i64 to i1, !dbg !74
  br i1 %cond, label %while.body, label %while.end, !dbg !74

while.body:                                       ; preds = %while.cond
  %line3 = load i64, ptr %line, align 8, !dbg !75, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !75, !tbaa !6
  %chr = call i64 @byte_at(i64 %line3, i64 %i4), !dbg !75
  %b = alloca i64, align 8, !dbg !75
  store i64 %chr, ptr %b, align 8, !dbg !75
    #dbg_declare(ptr %b, !69, !DIExpression(), !76)
  %eq = icmp eq i64 %chr, 32, !dbg !75
  %eq.i64 = zext i1 %eq to i64, !dbg !75
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !75
  br i1 %cond5, label %then, label %else, !dbg !75

while.end:                                        ; preds = %while.cond
  %count18 = load i64, ptr %count, align 8, !dbg !77, !tbaa !6
  ret i64 %count18, !dbg !77

then:                                             ; preds = %while.body
  %count6 = load i64, ptr %count, align 8, !dbg !78, !tbaa !6
  %add = add i64 %count6, 1, !dbg !78
  store i64 %add, ptr %count, align 8, !dbg !78, !tbaa !6
  br label %merge, !dbg !78

else:                                             ; preds = %while.body
  %eq7 = icmp eq i64 %chr, 9, !dbg !78
  %eq.i648 = zext i1 %eq7 to i64, !dbg !78
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !78
  br i1 %cond9, label %then10, label %else11, !dbg !78

merge:                                            ; preds = %merge12, %then
  %ifval = phi i64 [ %add, %then ], [ %add14, %merge12 ], !dbg !79
  %i16 = load i64, ptr %i, align 8, !dbg !80, !tbaa !6
  %add17 = add i64 %i16, 1, !dbg !80
  store i64 %add17, ptr %i, align 8, !dbg !80, !tbaa !6
  br label %while.cond, !dbg !80

then10:                                           ; preds = %else
  %count13 = load i64, ptr %count, align 8, !dbg !81, !tbaa !6
  %add14 = add i64 %count13, 4, !dbg !81
  store i64 %add14, ptr %count, align 8, !dbg !81, !tbaa !6
  br label %merge12, !dbg !81

else11:                                           ; preds = %else
  %count15 = load i64, ptr %count, align 8, !dbg !79, !tbaa !6
  ret i64 %count15, !dbg !79

merge12:                                          ; preds = %then10
  br label %merge, !dbg !79
}

define i64 @trim_trailing_whitespace(i64 %0) !dbg !82 {
entry:
  %line = alloca i64, align 8, !dbg !77
  store i64 %0, ptr %line, align 8, !dbg !77
  %line1 = load i64, ptr %line, align 8, !dbg !77, !tbaa !6
  %call = call i64 @len(i64 %line1), !dbg !77
  %eq = icmp eq i64 %call, 0, !dbg !77
  %eq.i64 = zext i1 %eq to i64, !dbg !77
  %cond = trunc i64 %eq.i64 to i1, !dbg !77
  br i1 %cond, label %then, label %else, !dbg !77

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !85

else:                                             ; preds = %entry
  br label %merge, !dbg !85

merge:                                            ; preds = %else
  %line2 = load i64, ptr %line, align 8, !dbg !86, !tbaa !6
  %call3 = call i64 @last_nonws(i64 %line2), !dbg !86
  %end = alloca i64, align 8, !dbg !86
  store i64 %call3, ptr %end, align 8, !dbg !86
    #dbg_declare(ptr %end, !84, !DIExpression(), !87)
  %eq4 = icmp eq i64 %call3, 0, !dbg !86
  %eq.i645 = zext i1 %eq4 to i64, !dbg !86
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !86
  br i1 %cond6, label %then7, label %else8, !dbg !86

then7:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !88

else8:                                            ; preds = %merge
  br label %merge9, !dbg !88

merge9:                                           ; preds = %else8
  %line10 = load i64, ptr %line, align 8, !dbg !88, !tbaa !6
  %call11 = call i64 @len(i64 %line10), !dbg !88
  %eq12 = icmp eq i64 %call3, %call11, !dbg !88
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !88
  %cond14 = trunc i64 %eq.i6413 to i1, !dbg !88
  br i1 %cond14, label %then15, label %else16, !dbg !88

then15:                                           ; preds = %merge9
  %line18 = load i64, ptr %line, align 8, !dbg !89, !tbaa !6
  ret i64 %line18, !dbg !89

else16:                                           ; preds = %merge9
  br label %merge17, !dbg !89

merge17:                                          ; preds = %else16
  %line19 = load i64, ptr %line, align 8, !dbg !90, !tbaa !6
  %call20 = call i64 @slice(i64 %line19, i64 0, i64 %call3), !dbg !90
  ret i64 %call20, !dbg !90
}

declare i64 @slice(i64, i64, i64)

define i64 @is_blank_line(i64 %0) !dbg !91 {
entry:
  %line = alloca i64, align 8, !dbg !90
  store i64 %0, ptr %line, align 8, !dbg !90
  %i = alloca i64, align 8, !dbg !95
  store i64 0, ptr %i, align 8, !dbg !95, !tbaa !6
    #dbg_declare(ptr %i, !93, !DIExpression(), !96)
  br label %while.cond, !dbg !97

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !97, !tbaa !6
  %line2 = load i64, ptr %line, align 8, !dbg !97, !tbaa !6
  %call = call i64 @len(i64 %line2), !dbg !97
  %lt = icmp slt i64 %i1, %call, !dbg !97
  %lt.i64 = zext i1 %lt to i64, !dbg !97
  %cond = trunc i64 %lt.i64 to i1, !dbg !97
  br i1 %cond, label %while.body, label %while.end, !dbg !97

while.body:                                       ; preds = %while.cond
  %line3 = load i64, ptr %line, align 8, !dbg !98, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !98, !tbaa !6
  %chr = call i64 @byte_at(i64 %line3, i64 %i4), !dbg !98
  %b = alloca i64, align 8, !dbg !98
  store i64 %chr, ptr %b, align 8, !dbg !98
    #dbg_declare(ptr %b, !94, !DIExpression(), !99)
  %ne = icmp ne i64 %chr, 32, !dbg !98
  %ne.i64 = zext i1 %ne to i64, !dbg !98
  %and.l = trunc i64 %ne.i64 to i1, !dbg !98
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !98

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !100

and.rhs:                                          ; preds = %while.body
  %ne5 = icmp ne i64 %chr, 9, !dbg !98
  %ne.i646 = zext i1 %ne5 to i64, !dbg !98
  %and.r = trunc i64 %ne.i646 to i1, !dbg !98
  br label %and.merge, !dbg !98

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %ne.i646, %and.rhs ], !dbg !98
  %and.l7 = trunc i64 %and to i1, !dbg !98
  br i1 %and.l7, label %and.rhs8, label %and.merge9, !dbg !98

and.rhs8:                                         ; preds = %and.merge
  %ne10 = icmp ne i64 %chr, 13, !dbg !98
  %ne.i6411 = zext i1 %ne10 to i64, !dbg !98
  %and.r12 = trunc i64 %ne.i6411 to i1, !dbg !98
  br label %and.merge9, !dbg !98

and.merge9:                                       ; preds = %and.rhs8, %and.merge
  %and13 = phi i64 [ 0, %and.merge ], [ %ne.i6411, %and.rhs8 ], !dbg !98
  %and.l14 = trunc i64 %and13 to i1, !dbg !98
  br i1 %and.l14, label %and.rhs15, label %and.merge16, !dbg !98

and.rhs15:                                        ; preds = %and.merge9
  %ne17 = icmp ne i64 %chr, 10, !dbg !98
  %ne.i6418 = zext i1 %ne17 to i64, !dbg !98
  %and.r19 = trunc i64 %ne.i6418 to i1, !dbg !98
  br label %and.merge16, !dbg !98

and.merge16:                                      ; preds = %and.rhs15, %and.merge9
  %and20 = phi i64 [ 0, %and.merge9 ], [ %ne.i6418, %and.rhs15 ], !dbg !98
  %cond21 = trunc i64 %and20 to i1, !dbg !98
  br i1 %cond21, label %then, label %else, !dbg !98

then:                                             ; preds = %and.merge16
  ret i64 0, !dbg !101

else:                                             ; preds = %and.merge16
  br label %merge, !dbg !101

merge:                                            ; preds = %else
  %i22 = load i64, ptr %i, align 8, !dbg !102, !tbaa !6
  %add = add i64 %i22, 1, !dbg !102
  store i64 %add, ptr %i, align 8, !dbg !102, !tbaa !6
  br label %while.cond, !dbg !102
}

define i64 @is_comment_line(i64 %0) !dbg !103 {
entry:
  %line = alloca i64, align 8, !dbg !100
  store i64 %0, ptr %line, align 8, !dbg !100
  %line1 = load i64, ptr %line, align 8, !dbg !106, !tbaa !6
  %call = call i64 @skip_ws(i64 %line1), !dbg !106
  %s = alloca i64, align 8, !dbg !106
  store i64 %call, ptr %s, align 8, !dbg !106
    #dbg_declare(ptr %s, !105, !DIExpression(), !107)
  %add = add i64 %call, 1, !dbg !106
  %line2 = load i64, ptr %line, align 8, !dbg !106, !tbaa !6
  %call3 = call i64 @len(i64 %line2), !dbg !106
  %lt = icmp slt i64 %add, %call3, !dbg !106
  %lt.i64 = zext i1 %lt to i64, !dbg !106
  %cond = trunc i64 %lt.i64 to i1, !dbg !106
  br i1 %cond, label %then, label %else, !dbg !106

then:                                             ; preds = %entry
  %line4 = load i64, ptr %line, align 8, !dbg !106, !tbaa !6
  %chr = call i64 @byte_at(i64 %line4, i64 %call), !dbg !106
  %eq = icmp eq i64 %chr, 47, !dbg !106
  %eq.i64 = zext i1 %eq to i64, !dbg !106
  %and.l = trunc i64 %eq.i64 to i1, !dbg !106
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !106

else:                                             ; preds = %entry
  br label %merge, !dbg !108

merge:                                            ; preds = %else, %merge13
  %ifval = phi i64 [ 0, %merge13 ], [ 0, %else ], !dbg !108
  ret i64 0, !dbg !109

and.rhs:                                          ; preds = %then
  %line5 = load i64, ptr %line, align 8, !dbg !106, !tbaa !6
  %add6 = add i64 %call, 1, !dbg !106
  %chr7 = call i64 @byte_at(i64 %line5, i64 %add6), !dbg !106
  %eq8 = icmp eq i64 %chr7, 47, !dbg !106
  %eq.i649 = zext i1 %eq8 to i64, !dbg !106
  %and.r = trunc i64 %eq.i649 to i1, !dbg !106
  br label %and.merge, !dbg !106

and.merge:                                        ; preds = %and.rhs, %then
  %and = phi i64 [ 0, %then ], [ %eq.i649, %and.rhs ], !dbg !106
  %cond10 = trunc i64 %and to i1, !dbg !106
  br i1 %cond10, label %then11, label %else12, !dbg !106

then11:                                           ; preds = %and.merge
  ret i64 1, !dbg !108

else12:                                           ; preds = %and.merge
  br label %merge13, !dbg !108

merge13:                                          ; preds = %else12
  br label %merge, !dbg !108
}

define i64 @is_block_comment_start(i64 %0) !dbg !110 {
entry:
  %line = alloca i64, align 8, !dbg !109
  store i64 %0, ptr %line, align 8, !dbg !109
  %i = alloca i64, align 8, !dbg !113
  store i64 0, ptr %i, align 8, !dbg !113, !tbaa !6
    #dbg_declare(ptr %i, !112, !DIExpression(), !114)
  br label %while.cond, !dbg !115

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !115, !tbaa !6
  %add = add i64 %i1, 1, !dbg !115
  %line2 = load i64, ptr %line, align 8, !dbg !115, !tbaa !6
  %call = call i64 @len(i64 %line2), !dbg !115
  %lt = icmp slt i64 %add, %call, !dbg !115
  %lt.i64 = zext i1 %lt to i64, !dbg !115
  %cond = trunc i64 %lt.i64 to i1, !dbg !115
  br i1 %cond, label %while.body, label %while.end, !dbg !115

while.body:                                       ; preds = %while.cond
  %line3 = load i64, ptr %line, align 8, !dbg !115, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !115, !tbaa !6
  %chr = call i64 @byte_at(i64 %line3, i64 %i4), !dbg !115
  %eq = icmp eq i64 %chr, 47, !dbg !115
  %eq.i64 = zext i1 %eq to i64, !dbg !115
  %and.l = trunc i64 %eq.i64 to i1, !dbg !115
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !115

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !116

and.rhs:                                          ; preds = %while.body
  %line5 = load i64, ptr %line, align 8, !dbg !115, !tbaa !6
  %i6 = load i64, ptr %i, align 8, !dbg !115, !tbaa !6
  %add7 = add i64 %i6, 1, !dbg !115
  %chr8 = call i64 @byte_at(i64 %line5, i64 %add7), !dbg !115
  %eq9 = icmp eq i64 %chr8, 42, !dbg !115
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !115
  %and.r = trunc i64 %eq.i6410 to i1, !dbg !115
  br label %and.merge, !dbg !115

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %eq.i6410, %and.rhs ], !dbg !115
  %cond11 = trunc i64 %and to i1, !dbg !115
  br i1 %cond11, label %then, label %else, !dbg !115

then:                                             ; preds = %and.merge
  ret i64 1, !dbg !117

else:                                             ; preds = %and.merge
  br label %merge, !dbg !117

merge:                                            ; preds = %else
  %i12 = load i64, ptr %i, align 8, !dbg !118, !tbaa !6
  %add13 = add i64 %i12, 1, !dbg !118
  store i64 %add13, ptr %i, align 8, !dbg !118, !tbaa !6
  br label %while.cond, !dbg !118
}

define i64 @is_block_comment_end(i64 %0) !dbg !119 {
entry:
  %line = alloca i64, align 8, !dbg !116
  store i64 %0, ptr %line, align 8, !dbg !116
  %i = alloca i64, align 8, !dbg !122
  store i64 0, ptr %i, align 8, !dbg !122, !tbaa !6
    #dbg_declare(ptr %i, !121, !DIExpression(), !123)
  br label %while.cond, !dbg !124

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !124, !tbaa !6
  %add = add i64 %i1, 1, !dbg !124
  %line2 = load i64, ptr %line, align 8, !dbg !124, !tbaa !6
  %call = call i64 @len(i64 %line2), !dbg !124
  %lt = icmp slt i64 %add, %call, !dbg !124
  %lt.i64 = zext i1 %lt to i64, !dbg !124
  %cond = trunc i64 %lt.i64 to i1, !dbg !124
  br i1 %cond, label %while.body, label %while.end, !dbg !124

while.body:                                       ; preds = %while.cond
  %line3 = load i64, ptr %line, align 8, !dbg !124, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !124, !tbaa !6
  %chr = call i64 @byte_at(i64 %line3, i64 %i4), !dbg !124
  %eq = icmp eq i64 %chr, 42, !dbg !124
  %eq.i64 = zext i1 %eq to i64, !dbg !124
  %and.l = trunc i64 %eq.i64 to i1, !dbg !124
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !124

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !125

and.rhs:                                          ; preds = %while.body
  %line5 = load i64, ptr %line, align 8, !dbg !124, !tbaa !6
  %i6 = load i64, ptr %i, align 8, !dbg !124, !tbaa !6
  %add7 = add i64 %i6, 1, !dbg !124
  %chr8 = call i64 @byte_at(i64 %line5, i64 %add7), !dbg !124
  %eq9 = icmp eq i64 %chr8, 47, !dbg !124
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !124
  %and.r = trunc i64 %eq.i6410 to i1, !dbg !124
  br label %and.merge, !dbg !124

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %eq.i6410, %and.rhs ], !dbg !124
  %cond11 = trunc i64 %and to i1, !dbg !124
  br i1 %cond11, label %then, label %else, !dbg !124

then:                                             ; preds = %and.merge
  ret i64 1, !dbg !126

else:                                             ; preds = %and.merge
  br label %merge, !dbg !126

merge:                                            ; preds = %else
  %i12 = load i64, ptr %i, align 8, !dbg !127, !tbaa !6
  %add13 = add i64 %i12, 1, !dbg !127
  store i64 %add13, ptr %i, align 8, !dbg !127, !tbaa !6
  br label %while.cond, !dbg !127
}

define i64 @is_import_line(i64 %0) !dbg !128 {
entry:
  %line = alloca i64, align 8, !dbg !125
  store i64 %0, ptr %line, align 8, !dbg !125
  %line1 = load i64, ptr %line, align 8, !dbg !132, !tbaa !6
  %call = call i64 @skip_ws(i64 %line1), !dbg !132
  %s = alloca i64, align 8, !dbg !132
  store i64 %call, ptr %s, align 8, !dbg !132
    #dbg_declare(ptr %s, !130, !DIExpression(), !133)
  %line2 = load i64, ptr %line, align 8, !dbg !132, !tbaa !6
  %call3 = call i64 @len(i64 %line2), !dbg !132
  %ge = icmp sge i64 %call, %call3, !dbg !132
  %ge.i64 = zext i1 %ge to i64, !dbg !132
  %cond = trunc i64 %ge.i64 to i1, !dbg !132
  br i1 %cond, label %then, label %else, !dbg !132

then:                                             ; preds = %entry
  ret i64 0, !dbg !134

else:                                             ; preds = %entry
  br label %merge, !dbg !134

merge:                                            ; preds = %else
  %line4 = load i64, ptr %line, align 8, !dbg !135, !tbaa !6
  %line5 = load i64, ptr %line, align 8, !dbg !135, !tbaa !6
  %call6 = call i64 @len(i64 %line5), !dbg !135
  %call7 = call i64 @slice(i64 %line4, i64 %call, i64 %call6), !dbg !135
  %rest = alloca i64, align 8, !dbg !135
  store i64 %call7, ptr %rest, align 8, !dbg !135
    #dbg_declare(ptr %rest, !131, !DIExpression(), !136)
  %call8 = call i64 @starts_with(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !137
  ret i64 %call8, !dbg !137
}

declare i64 @starts_with(i64, i64)

define i64 @classify_import(i64 %0) !dbg !138 {
entry:
  %line = alloca i64, align 8, !dbg !137
  store i64 %0, ptr %line, align 8, !dbg !137
  %line1 = load i64, ptr %line, align 8, !dbg !142, !tbaa !6
  %call = call i64 @skip_ws(i64 %line1), !dbg !142
  %s = alloca i64, align 8, !dbg !142
  store i64 %call, ptr %s, align 8, !dbg !142
    #dbg_declare(ptr %s, !140, !DIExpression(), !143)
  %line2 = load i64, ptr %line, align 8, !dbg !142, !tbaa !6
  %call3 = call i64 @len(i64 %line2), !dbg !142
  %ge = icmp sge i64 %call, %call3, !dbg !142
  %ge.i64 = zext i1 %ge to i64, !dbg !142
  %cond = trunc i64 %ge.i64 to i1, !dbg !142
  br i1 %cond, label %then, label %else, !dbg !142

then:                                             ; preds = %entry
  ret i64 2, !dbg !144

else:                                             ; preds = %entry
  br label %merge, !dbg !144

merge:                                            ; preds = %else
  %line4 = load i64, ptr %line, align 8, !dbg !145, !tbaa !6
  %line5 = load i64, ptr %line, align 8, !dbg !145, !tbaa !6
  %call6 = call i64 @len(i64 %line5), !dbg !145
  %call7 = call i64 @slice(i64 %line4, i64 %call, i64 %call6), !dbg !145
  %rest = alloca i64, align 8, !dbg !145
  store i64 %call7, ptr %rest, align 8, !dbg !145
    #dbg_declare(ptr %rest, !141, !DIExpression(), !146)
  %call8 = call i64 @starts_with(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !145
  %cond9 = trunc i64 %call8 to i1, !dbg !145
  br i1 %cond9, label %then10, label %else11, !dbg !145

then10:                                           ; preds = %merge
  ret i64 0, !dbg !147

else11:                                           ; preds = %merge
  br label %merge12, !dbg !147

merge12:                                          ; preds = %else11
  %call13 = call i64 @starts_with(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !147
  %cond14 = trunc i64 %call13 to i1, !dbg !147
  br i1 %cond14, label %then15, label %else16, !dbg !147

then15:                                           ; preds = %merge12
  ret i64 1, !dbg !148

else16:                                           ; preds = %merge12
  br label %merge17, !dbg !148

merge17:                                          ; preds = %else16
  %call18 = call i64 @starts_with(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !148
  %cond19 = trunc i64 %call18 to i1, !dbg !148
  br i1 %cond19, label %then20, label %else21, !dbg !148

then20:                                           ; preds = %merge17
  ret i64 1, !dbg !149

else21:                                           ; preds = %merge17
  br label %merge22, !dbg !149

merge22:                                          ; preds = %else21
  ret i64 2, !dbg !150
}

define i64 @should_indent_after(i64 %0) !dbg !151 {
entry:
  %line = alloca i64, align 8, !dbg !150
  store i64 %0, ptr %line, align 8, !dbg !150
  %line1 = load i64, ptr %line, align 8, !dbg !155, !tbaa !6
  %call = call i64 @last_nonws(i64 %line1), !dbg !155
  %end = alloca i64, align 8, !dbg !155
  store i64 %call, ptr %end, align 8, !dbg !155
    #dbg_declare(ptr %end, !153, !DIExpression(), !156)
  %eq = icmp eq i64 %call, 0, !dbg !155
  %eq.i64 = zext i1 %eq to i64, !dbg !155
  %cond = trunc i64 %eq.i64 to i1, !dbg !155
  br i1 %cond, label %then, label %else, !dbg !155

then:                                             ; preds = %entry
  ret i64 0, !dbg !157

else:                                             ; preds = %entry
  br label %merge, !dbg !157

merge:                                            ; preds = %else
  %line2 = load i64, ptr %line, align 8, !dbg !158, !tbaa !6
  %sub = sub i64 %call, 1, !dbg !158
  %chr = call i64 @byte_at(i64 %line2, i64 %sub), !dbg !158
  %b = alloca i64, align 8, !dbg !158
  store i64 %chr, ptr %b, align 8, !dbg !158
    #dbg_declare(ptr %b, !154, !DIExpression(), !159)
  %eq3 = icmp eq i64 %chr, 123, !dbg !158
  %eq.i644 = zext i1 %eq3 to i64, !dbg !158
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !158
  br i1 %cond5, label %then6, label %else7, !dbg !158

then6:                                            ; preds = %merge
  ret i64 1, !dbg !160

else7:                                            ; preds = %merge
  br label %merge8, !dbg !160

merge8:                                           ; preds = %else7
  %eq9 = icmp eq i64 %chr, 40, !dbg !160
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !160
  %cond11 = trunc i64 %eq.i6410 to i1, !dbg !160
  br i1 %cond11, label %then12, label %else13, !dbg !160

then12:                                           ; preds = %merge8
  ret i64 1, !dbg !161

else13:                                           ; preds = %merge8
  br label %merge14, !dbg !161

merge14:                                          ; preds = %else13
  ret i64 0, !dbg !162
}

define i64 @should_dedent_before(i64 %0) !dbg !163 {
entry:
  %line = alloca i64, align 8, !dbg !162
  store i64 %0, ptr %line, align 8, !dbg !162
  %line1 = load i64, ptr %line, align 8, !dbg !167, !tbaa !6
  %call = call i64 @skip_ws(i64 %line1), !dbg !167
  %s = alloca i64, align 8, !dbg !167
  store i64 %call, ptr %s, align 8, !dbg !167
    #dbg_declare(ptr %s, !165, !DIExpression(), !168)
  %line2 = load i64, ptr %line, align 8, !dbg !167, !tbaa !6
  %call3 = call i64 @len(i64 %line2), !dbg !167
  %ge = icmp sge i64 %call, %call3, !dbg !167
  %ge.i64 = zext i1 %ge to i64, !dbg !167
  %cond = trunc i64 %ge.i64 to i1, !dbg !167
  br i1 %cond, label %then, label %else, !dbg !167

then:                                             ; preds = %entry
  ret i64 0, !dbg !169

else:                                             ; preds = %entry
  br label %merge, !dbg !169

merge:                                            ; preds = %else
  %line4 = load i64, ptr %line, align 8, !dbg !170, !tbaa !6
  %chr = call i64 @byte_at(i64 %line4, i64 %call), !dbg !170
  %b = alloca i64, align 8, !dbg !170
  store i64 %chr, ptr %b, align 8, !dbg !170
    #dbg_declare(ptr %b, !166, !DIExpression(), !171)
  %eq = icmp eq i64 %chr, 125, !dbg !170
  %eq.i64 = zext i1 %eq to i64, !dbg !170
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !170
  br i1 %cond5, label %then6, label %else7, !dbg !170

then6:                                            ; preds = %merge
  ret i64 1, !dbg !172

else7:                                            ; preds = %merge
  br label %merge8, !dbg !172

merge8:                                           ; preds = %else7
  %eq9 = icmp eq i64 %chr, 41, !dbg !172
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !172
  %cond11 = trunc i64 %eq.i6410 to i1, !dbg !172
  br i1 %cond11, label %then12, label %else13, !dbg !172

then12:                                           ; preds = %merge8
  ret i64 1, !dbg !173

else13:                                           ; preds = %merge8
  br label %merge14, !dbg !173

merge14:                                          ; preds = %else13
  ret i64 0, !dbg !174
}

define i64 @needs_space_before_brace(i64 %0) !dbg !175 {
entry:
  %line = alloca i64, align 8, !dbg !174
  store i64 %0, ptr %line, align 8, !dbg !174
  %i = alloca i64, align 8, !dbg !179
  store i64 0, ptr %i, align 8, !dbg !179, !tbaa !6
    #dbg_declare(ptr %i, !177, !DIExpression(), !180)
  br label %while.cond, !dbg !181

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !181, !tbaa !6
  %line2 = load i64, ptr %line, align 8, !dbg !181, !tbaa !6
  %call = call i64 @len(i64 %line2), !dbg !181
  %lt = icmp slt i64 %i1, %call, !dbg !181
  %lt.i64 = zext i1 %lt to i64, !dbg !181
  %cond = trunc i64 %lt.i64 to i1, !dbg !181
  br i1 %cond, label %while.body, label %while.end, !dbg !181

while.body:                                       ; preds = %while.cond
  %line3 = load i64, ptr %line, align 8, !dbg !181, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !181, !tbaa !6
  %chr = call i64 @byte_at(i64 %line3, i64 %i4), !dbg !181
  %eq = icmp eq i64 %chr, 123, !dbg !181
  %eq.i64 = zext i1 %eq to i64, !dbg !181
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !181
  br i1 %cond5, label %then, label %else, !dbg !181

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !182

then:                                             ; preds = %while.body
  %i6 = load i64, ptr %i, align 8, !dbg !181, !tbaa !6
  %gt = icmp sgt i64 %i6, 0, !dbg !181
  %gt.i64 = zext i1 %gt to i64, !dbg !181
  %cond7 = trunc i64 %gt.i64 to i1, !dbg !181
  br i1 %cond7, label %then8, label %else9, !dbg !181

else:                                             ; preds = %while.body
  br label %merge, !dbg !183

merge:                                            ; preds = %else, %merge10
  %ifval20 = phi i64 [ %ifval, %merge10 ], [ 0, %else ], !dbg !183
  %i21 = load i64, ptr %i, align 8, !dbg !184, !tbaa !6
  %add = add i64 %i21, 1, !dbg !184
  store i64 %add, ptr %i, align 8, !dbg !184, !tbaa !6
  br label %while.cond, !dbg !184

then8:                                            ; preds = %then
  %line11 = load i64, ptr %line, align 8, !dbg !185, !tbaa !6
  %i12 = load i64, ptr %i, align 8, !dbg !185, !tbaa !6
  %sub = sub i64 %i12, 1, !dbg !185
  %chr13 = call i64 @byte_at(i64 %line11, i64 %sub), !dbg !185
  %prev = alloca i64, align 8, !dbg !185
  store i64 %chr13, ptr %prev, align 8, !dbg !185
    #dbg_declare(ptr %prev, !178, !DIExpression(), !186)
  %ne = icmp ne i64 %chr13, 32, !dbg !185
  %ne.i64 = zext i1 %ne to i64, !dbg !185
  %and.l = trunc i64 %ne.i64 to i1, !dbg !185
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !185

else9:                                            ; preds = %then
  br label %merge10, !dbg !183

merge10:                                          ; preds = %else9, %merge19
  %ifval = phi i64 [ 0, %merge19 ], [ 0, %else9 ], !dbg !183
  br label %merge, !dbg !183

and.rhs:                                          ; preds = %then8
  %ne14 = icmp ne i64 %chr13, 9, !dbg !185
  %ne.i6415 = zext i1 %ne14 to i64, !dbg !185
  %and.r = trunc i64 %ne.i6415 to i1, !dbg !185
  br label %and.merge, !dbg !185

and.merge:                                        ; preds = %and.rhs, %then8
  %and = phi i64 [ 0, %then8 ], [ %ne.i6415, %and.rhs ], !dbg !185
  %cond16 = trunc i64 %and to i1, !dbg !185
  br i1 %cond16, label %then17, label %else18, !dbg !185

then17:                                           ; preds = %and.merge
  ret i64 1, !dbg !183

else18:                                           ; preds = %and.merge
  br label %merge19, !dbg !183

merge19:                                          ; preds = %else18
  br label %merge10, !dbg !183
}

define i64 @format_action_name(i64 %0) !dbg !187 {
entry:
  %action = alloca i64, align 8, !dbg !182
  store i64 %0, ptr %action, align 8, !dbg !182
  %action1 = load i64, ptr %action, align 8, !dbg !182, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !182
  store i64 0, ptr %match.res, align 8, !dbg !182
  %tag = and i64 %action1, 255, !dbg !182
  %match.cmp = icmp eq i64 %tag, 0, !dbg !182
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !182

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !188
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !189

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !190

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !190
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !190

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !191

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !191
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !191

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !192

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !192
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !192

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !193

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !193
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !193

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !194

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !194
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !194

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !195

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !195
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !195

match.arm17:                                      ; preds = %match.next16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !188
}

define i64 @new_format_line(i64 %0) !dbg !196 {
entry:
  %line_num = alloca i64, align 8, !dbg !189
  store i64 %0, ptr %line_num, align 8, !dbg !189
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !197
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !197
  store i64 0, ptr %field, align 8, !dbg !197
  %call = call i64 @List.new(), !dbg !197
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !197
  store i64 %call, ptr %field1, align 8, !dbg !197
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !197
  store i64 1, ptr %field2, align 8, !dbg !197
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !197
  store i64 0, ptr %field3, align 8, !dbg !197
  %line_num4 = load i64, ptr %line_num, align 8, !dbg !197, !tbaa !6
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !197
  store i64 %line_num4, ptr %field5, align 8, !dbg !197
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !197
  ret i64 %struct.i64, !dbg !197
}

declare i64 @List.new()

define i64 @new_import_group(i64 %0) !dbg !198 {
entry:
  %kind = alloca i64, align 8, !dbg !197
  store i64 %0, ptr %kind, align 8, !dbg !197
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !199
  %kind1 = load i64, ptr %kind, align 8, !dbg !199, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !199
  store i64 %kind1, ptr %field, align 8, !dbg !199
  %call = call i64 @List.new(), !dbg !199
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !199
  store i64 %call, ptr %field2, align 8, !dbg !199
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !199
  store i64 0, ptr %field3, align 8, !dbg !199
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !199
  ret i64 %struct.i64, !dbg !199
}

define i64 @max_consecutive_blank_lines() !dbg !200 {
entry:
  ret i64 1, !dbg !201
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/fmt/style.vl", directory: ".")
!2 = distinct !DISubprogram(name: "scat_s", linkageName: "scat_s", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 9, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "ends_with", linkageName: "ends_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !11)
!11 = !{!12, !14}
!12 = !DILocalVariable(name: "off", scope: !10, file: !1, line: 14, type: !13)
!13 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!14 = !DILocalVariable(name: "i", scope: !10, file: !1, line: 15, type: !13)
!15 = !DILocation(line: 13, column: 28, scope: !10)
!16 = !DILocation(line: 14, column: 5, scope: !10)
!17 = !DILocation(line: 14, scope: !10)
!18 = !DILocation(line: 15, column: 5, scope: !10)
!19 = !DILocation(line: 15, scope: !10)
!20 = !DILocation(line: 16, column: 5, scope: !10)
!21 = !DILocation(line: 20, column: 5, scope: !10)
!22 = !DILocation(line: 17, column: 33, scope: !10)
!23 = !DILocation(line: 18, column: 11, scope: !10)
!24 = distinct !DISubprogram(name: "skip_ws", linkageName: "skip_ws", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !25)
!25 = !{!26, !27}
!26 = !DILocalVariable(name: "i", scope: !24, file: !1, line: 25, type: !13)
!27 = !DILocalVariable(name: "b", scope: !24, file: !1, line: 27, type: !13)
!28 = !DILocation(line: 25, column: 5, scope: !24)
!29 = !DILocation(line: 25, scope: !24)
!30 = !DILocation(line: 26, column: 5, scope: !24)
!31 = !DILocation(line: 27, column: 9, scope: !24)
!32 = !DILocation(line: 27, scope: !24)
!33 = !DILocation(line: 31, column: 5, scope: !24)
!34 = !DILocation(line: 28, column: 33, scope: !24)
!35 = !DILocation(line: 29, column: 11, scope: !24)
!36 = distinct !DISubprogram(name: "last_nonws", linkageName: "last_nonws", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !37)
!37 = !{!38, !39}
!38 = !DILocalVariable(name: "end", scope: !36, file: !1, line: 36, type: !13)
!39 = !DILocalVariable(name: "b", scope: !36, file: !1, line: 38, type: !13)
!40 = !DILocation(line: 36, column: 5, scope: !36)
!41 = !DILocation(line: 36, scope: !36)
!42 = !DILocation(line: 37, column: 5, scope: !36)
!43 = !DILocation(line: 38, column: 9, scope: !36)
!44 = !DILocation(line: 38, scope: !36)
!45 = !DILocation(line: 42, column: 5, scope: !36)
!46 = !DILocation(line: 39, column: 45, scope: !36)
!47 = !DILocation(line: 40, column: 13, scope: !36)
!48 = distinct !DISubprogram(name: "default_format_config", linkageName: "default_format_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = !DILocation(line: 95, column: 5, scope: !48)
!50 = distinct !DISubprogram(name: "make_indent", linkageName: "make_indent", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !51)
!51 = !{!52, !53, !54}
!52 = !DILocalVariable(name: "total", scope: !50, file: !1, line: 106, type: !13)
!53 = !DILocalVariable(name: "result", scope: !50, file: !1, line: 107, type: !13)
!54 = !DILocalVariable(name: "i", scope: !50, file: !1, line: 108, type: !13)
!55 = !DILocation(line: 106, column: 5, scope: !50)
!56 = !DILocation(line: 106, scope: !50)
!57 = !DILocation(line: 107, column: 5, scope: !50)
!58 = !DILocation(line: 107, scope: !50)
!59 = !DILocation(line: 108, column: 5, scope: !50)
!60 = !DILocation(line: 108, scope: !50)
!61 = !DILocation(line: 109, column: 5, scope: !50)
!62 = !DILocation(line: 110, column: 16, scope: !50)
!63 = !DILocation(line: 111, column: 11, scope: !50)
!64 = !DILocation(line: 113, column: 5, scope: !50)
!65 = distinct !DISubprogram(name: "count_indent", linkageName: "count_indent", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !66)
!66 = !{!67, !68, !69}
!67 = !DILocalVariable(name: "count", scope: !65, file: !1, line: 117, type: !13)
!68 = !DILocalVariable(name: "i", scope: !65, file: !1, line: 118, type: !13)
!69 = !DILocalVariable(name: "b", scope: !65, file: !1, line: 120, type: !13)
!70 = !DILocation(line: 117, column: 5, scope: !65)
!71 = !DILocation(line: 117, scope: !65)
!72 = !DILocation(line: 118, column: 5, scope: !65)
!73 = !DILocation(line: 118, scope: !65)
!74 = !DILocation(line: 119, column: 5, scope: !65)
!75 = !DILocation(line: 120, column: 9, scope: !65)
!76 = !DILocation(line: 120, scope: !65)
!77 = !DILocation(line: 126, column: 5, scope: !65)
!78 = !DILocation(line: 121, column: 28, scope: !65)
!79 = !DILocation(line: 123, column: 16, scope: !65)
!80 = !DILocation(line: 124, column: 11, scope: !65)
!81 = !DILocation(line: 122, column: 32, scope: !65)
!82 = distinct !DISubprogram(name: "trim_trailing_whitespace", linkageName: "trim_trailing_whitespace", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !83)
!83 = !{!84}
!84 = !DILocalVariable(name: "end", scope: !82, file: !1, line: 131, type: !13)
!85 = !DILocation(line: 130, column: 26, scope: !82)
!86 = !DILocation(line: 131, column: 5, scope: !82)
!87 = !DILocation(line: 131, scope: !82)
!88 = !DILocation(line: 132, column: 19, scope: !82)
!89 = !DILocation(line: 133, column: 28, scope: !82)
!90 = !DILocation(line: 134, column: 5, scope: !82)
!91 = distinct !DISubprogram(name: "is_blank_line", linkageName: "is_blank_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !92)
!92 = !{!93, !94}
!93 = !DILocalVariable(name: "i", scope: !91, file: !1, line: 138, type: !13)
!94 = !DILocalVariable(name: "b", scope: !91, file: !1, line: 140, type: !13)
!95 = !DILocation(line: 138, column: 5, scope: !91)
!96 = !DILocation(line: 138, scope: !91)
!97 = !DILocation(line: 139, column: 5, scope: !91)
!98 = !DILocation(line: 140, column: 9, scope: !91)
!99 = !DILocation(line: 140, scope: !91)
!100 = !DILocation(line: 144, column: 5, scope: !91)
!101 = !DILocation(line: 141, column: 57, scope: !91)
!102 = !DILocation(line: 142, column: 11, scope: !91)
!103 = distinct !DISubprogram(name: "is_comment_line", linkageName: "is_comment_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !104)
!104 = !{!105}
!105 = !DILocalVariable(name: "s", scope: !103, file: !1, line: 149, type: !13)
!106 = !DILocation(line: 149, column: 5, scope: !103)
!107 = !DILocation(line: 149, scope: !103)
!108 = !DILocation(line: 151, column: 50, scope: !103)
!109 = !DILocation(line: 153, column: 5, scope: !103)
!110 = distinct !DISubprogram(name: "is_block_comment_start", linkageName: "is_block_comment_start", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !111)
!111 = !{!112}
!112 = !DILocalVariable(name: "i", scope: !110, file: !1, line: 158, type: !13)
!113 = !DILocation(line: 158, column: 5, scope: !110)
!114 = !DILocation(line: 158, scope: !110)
!115 = !DILocation(line: 159, column: 5, scope: !110)
!116 = !DILocation(line: 163, column: 5, scope: !110)
!117 = !DILocation(line: 160, column: 50, scope: !110)
!118 = !DILocation(line: 161, column: 11, scope: !110)
!119 = distinct !DISubprogram(name: "is_block_comment_end", linkageName: "is_block_comment_end", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !120)
!120 = !{!121}
!121 = !DILocalVariable(name: "i", scope: !119, file: !1, line: 168, type: !13)
!122 = !DILocation(line: 168, column: 5, scope: !119)
!123 = !DILocation(line: 168, scope: !119)
!124 = !DILocation(line: 169, column: 5, scope: !119)
!125 = !DILocation(line: 173, column: 5, scope: !119)
!126 = !DILocation(line: 170, column: 50, scope: !119)
!127 = !DILocation(line: 171, column: 11, scope: !119)
!128 = distinct !DISubprogram(name: "is_import_line", linkageName: "is_import_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !129)
!129 = !{!130, !131}
!130 = !DILocalVariable(name: "s", scope: !128, file: !1, line: 177, type: !13)
!131 = !DILocalVariable(name: "rest", scope: !128, file: !1, line: 179, type: !13)
!132 = !DILocation(line: 177, column: 5, scope: !128)
!133 = !DILocation(line: 177, scope: !128)
!134 = !DILocation(line: 178, column: 26, scope: !128)
!135 = !DILocation(line: 179, column: 5, scope: !128)
!136 = !DILocation(line: 179, scope: !128)
!137 = !DILocation(line: 180, column: 5, scope: !128)
!138 = distinct !DISubprogram(name: "classify_import", linkageName: "classify_import", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !139)
!139 = !{!140, !141}
!140 = !DILocalVariable(name: "s", scope: !138, file: !1, line: 185, type: !13)
!141 = !DILocalVariable(name: "rest", scope: !138, file: !1, line: 187, type: !13)
!142 = !DILocation(line: 185, column: 5, scope: !138)
!143 = !DILocation(line: 185, scope: !138)
!144 = !DILocation(line: 186, column: 26, scope: !138)
!145 = !DILocation(line: 187, column: 5, scope: !138)
!146 = !DILocation(line: 187, scope: !138)
!147 = !DILocation(line: 188, column: 40, scope: !138)
!148 = !DILocation(line: 189, column: 43, scope: !138)
!149 = !DILocation(line: 190, column: 40, scope: !138)
!150 = !DILocation(line: 191, column: 5, scope: !138)
!151 = distinct !DISubprogram(name: "should_indent_after", linkageName: "should_indent_after", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !152)
!152 = !{!153, !154}
!153 = !DILocalVariable(name: "end", scope: !151, file: !1, line: 196, type: !13)
!154 = !DILocalVariable(name: "b", scope: !151, file: !1, line: 198, type: !13)
!155 = !DILocation(line: 196, column: 5, scope: !151)
!156 = !DILocation(line: 196, scope: !151)
!157 = !DILocation(line: 197, column: 19, scope: !151)
!158 = !DILocation(line: 198, column: 5, scope: !151)
!159 = !DILocation(line: 198, scope: !151)
!160 = !DILocation(line: 199, column: 19, scope: !151)
!161 = !DILocation(line: 200, column: 18, scope: !151)
!162 = !DILocation(line: 201, column: 5, scope: !151)
!163 = distinct !DISubprogram(name: "should_dedent_before", linkageName: "should_dedent_before", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !164)
!164 = !{!165, !166}
!165 = !DILocalVariable(name: "s", scope: !163, file: !1, line: 206, type: !13)
!166 = !DILocalVariable(name: "b", scope: !163, file: !1, line: 208, type: !13)
!167 = !DILocation(line: 206, column: 5, scope: !163)
!168 = !DILocation(line: 206, scope: !163)
!169 = !DILocation(line: 207, column: 26, scope: !163)
!170 = !DILocation(line: 208, column: 5, scope: !163)
!171 = !DILocation(line: 208, scope: !163)
!172 = !DILocation(line: 209, column: 19, scope: !163)
!173 = !DILocation(line: 210, column: 18, scope: !163)
!174 = !DILocation(line: 211, column: 5, scope: !163)
!175 = distinct !DISubprogram(name: "needs_space_before_brace", linkageName: "needs_space_before_brace", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !176)
!176 = !{!177, !178}
!177 = !DILocalVariable(name: "i", scope: !175, file: !1, line: 216, type: !13)
!178 = !DILocalVariable(name: "prev", scope: !175, file: !1, line: 220, type: !13)
!179 = !DILocation(line: 216, column: 5, scope: !175)
!180 = !DILocation(line: 216, scope: !175)
!181 = !DILocation(line: 217, column: 5, scope: !175)
!182 = !DILocation(line: 226, column: 5, scope: !175)
!183 = !DILocation(line: 221, column: 47, scope: !175)
!184 = !DILocation(line: 224, column: 11, scope: !175)
!185 = !DILocation(line: 220, column: 17, scope: !175)
!186 = !DILocation(line: 220, scope: !175)
!187 = distinct !DISubprogram(name: "format_action_name", linkageName: "format_action_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!188 = !DILocation(line: 237, column: 47, scope: !187)
!189 = !DILocation(line: 239, column: 5, scope: !187)
!190 = !DILocation(line: 231, column: 35, scope: !187)
!191 = !DILocation(line: 232, column: 37, scope: !187)
!192 = !DILocation(line: 233, column: 43, scope: !187)
!193 = !DILocation(line: 234, column: 42, scope: !187)
!194 = !DILocation(line: 235, column: 46, scope: !187)
!195 = !DILocation(line: 236, column: 44, scope: !187)
!196 = distinct !DISubprogram(name: "new_format_line", linkageName: "new_format_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!197 = !DILocation(line: 243, column: 5, scope: !196)
!198 = distinct !DISubprogram(name: "new_import_group", linkageName: "new_import_group", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!199 = !DILocation(line: 253, column: 5, scope: !198)
!200 = distinct !DISubprogram(name: "max_consecutive_blank_lines", linkageName: "max_consecutive_blank_lines", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!201 = !DILocation(line: 261, column: 5, scope: !200)
