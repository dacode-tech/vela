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

declare void @println(ptr)

declare ptr @__vela_string_concat(ptr, ptr)

define internal ptr @scat_s(ptr %0, ptr %1) !dbg !2 {
entry:
  %a = alloca ptr, align 8
  store ptr %0, ptr %a, align 8
  %b = alloca ptr, align 8
  store ptr %1, ptr %b, align 8
  %a1 = load ptr, ptr %a, align 8, !dbg !5
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !5
  %b2 = load ptr, ptr %b, align 8, !dbg !5
  %v.i643 = ptrtoint ptr %b2 to i64, !dbg !5
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !5
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !5
  %call = call ptr @__vela_string_concat(ptr %a.ptr, ptr %a.ptr4), !dbg !5
  %r.i64 = ptrtoint ptr %call to i64, !dbg !5
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

define internal i1 @ends_with(ptr %0, ptr %1) !dbg !6 {
entry:
  %s = alloca ptr, align 8, !dbg !5
  store ptr %0, ptr %s, align 8, !dbg !5
  %p = alloca ptr, align 8, !dbg !5
  store ptr %1, ptr %p, align 8, !dbg !5
  %s1 = load ptr, ptr %s, align 8, !dbg !5
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !5
  %call = call i64 @len(i64 %v.i64), !dbg !5
  %p2 = load ptr, ptr %p, align 8, !dbg !5
  %v.i643 = ptrtoint ptr %p2 to i64, !dbg !5
  %call4 = call i64 @len(i64 %v.i643), !dbg !5
  %lt = icmp slt i64 %call, %call4, !dbg !5
  %lt.i64 = zext i1 %lt to i64, !dbg !5
  %cond = trunc i64 %lt.i64 to i1, !dbg !5
  br i1 %cond, label %then, label %else, !dbg !5

then:                                             ; preds = %entry
  ret i1 false, !dbg !11

else:                                             ; preds = %entry
  br label %merge, !dbg !11

merge:                                            ; preds = %else
  %s5 = load ptr, ptr %s, align 8, !dbg !12
  %v.i646 = ptrtoint ptr %s5 to i64, !dbg !12
  %call7 = call i64 @len(i64 %v.i646), !dbg !12
  %p8 = load ptr, ptr %p, align 8, !dbg !12
  %v.i649 = ptrtoint ptr %p8 to i64, !dbg !12
  %call10 = call i64 @len(i64 %v.i649), !dbg !12
  %sub = sub i64 %call7, %call10, !dbg !12
  %off = alloca i64, align 8, !dbg !12
  store i64 %sub, ptr %off, align 8, !dbg !12
    #dbg_declare(ptr %off, !8, !DIExpression(), !13)
  %i = alloca i64, align 8, !dbg !14
  store i64 0, ptr %i, align 8, !dbg !14
    #dbg_declare(ptr %i, !10, !DIExpression(), !15)
  br label %while.cond, !dbg !16

while.cond:                                       ; preds = %merge28, %merge
  %i11 = load i64, ptr %i, align 8, !dbg !16
  %p12 = load ptr, ptr %p, align 8, !dbg !16
  %v.i6413 = ptrtoint ptr %p12 to i64, !dbg !16
  %call14 = call i64 @len(i64 %v.i6413), !dbg !16
  %lt15 = icmp slt i64 %i11, %call14, !dbg !16
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !16
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !16
  br i1 %cond17, label %while.body, label %while.end, !dbg !16

while.body:                                       ; preds = %while.cond
  %s18 = load ptr, ptr %s, align 8, !dbg !16
  %v.i6419 = ptrtoint ptr %s18 to i64, !dbg !16
  %i20 = load i64, ptr %i, align 8, !dbg !16
  %add = add i64 %sub, %i20, !dbg !16
  %chr = call i64 @byte_at(i64 %v.i6419, i64 %add), !dbg !16
  %p21 = load ptr, ptr %p, align 8, !dbg !16
  %v.i6422 = ptrtoint ptr %p21 to i64, !dbg !16
  %i23 = load i64, ptr %i, align 8, !dbg !16
  %chr24 = call i64 @byte_at(i64 %v.i6422, i64 %i23), !dbg !16
  %ne = icmp ne i64 %chr, %chr24, !dbg !16
  %ne.i64 = zext i1 %ne to i64, !dbg !16
  %cond25 = trunc i64 %ne.i64 to i1, !dbg !16
  br i1 %cond25, label %then26, label %else27, !dbg !16

while.end:                                        ; preds = %while.cond
  ret i1 true, !dbg !17

then26:                                           ; preds = %while.body
  ret i1 false, !dbg !18

else27:                                           ; preds = %while.body
  br label %merge28, !dbg !18

merge28:                                          ; preds = %else27
  %i29 = load i64, ptr %i, align 8, !dbg !19
  %add30 = add i64 %i29, 1, !dbg !19
  store i64 %add30, ptr %i, align 8, !dbg !19
  br label %while.cond, !dbg !19
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

define internal i64 @skip_ws(ptr %0) !dbg !20 {
entry:
  %line = alloca ptr, align 8, !dbg !17
  store ptr %0, ptr %line, align 8, !dbg !17
  %i = alloca i64, align 8, !dbg !24
  store i64 0, ptr %i, align 8, !dbg !24
    #dbg_declare(ptr %i, !22, !DIExpression(), !25)
  br label %while.cond, !dbg !26

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !26
  %line2 = load ptr, ptr %line, align 8, !dbg !26
  %v.i64 = ptrtoint ptr %line2 to i64, !dbg !26
  %call = call i64 @len(i64 %v.i64), !dbg !26
  %lt = icmp slt i64 %i1, %call, !dbg !26
  %lt.i64 = zext i1 %lt to i64, !dbg !26
  %cond = trunc i64 %lt.i64 to i1, !dbg !26
  br i1 %cond, label %while.body, label %while.end, !dbg !26

while.body:                                       ; preds = %while.cond
  %line3 = load ptr, ptr %line, align 8, !dbg !27
  %v.i644 = ptrtoint ptr %line3 to i64, !dbg !27
  %i5 = load i64, ptr %i, align 8, !dbg !27
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !27
  %b = alloca i64, align 8, !dbg !27
  store i64 %chr, ptr %b, align 8, !dbg !27
    #dbg_declare(ptr %b, !23, !DIExpression(), !28)
  %ne = icmp ne i64 %chr, 32, !dbg !27
  %ne.i64 = zext i1 %ne to i64, !dbg !27
  %and.l = trunc i64 %ne.i64 to i1, !dbg !27
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !27

while.end:                                        ; preds = %while.cond
  %i11 = load i64, ptr %i, align 8, !dbg !29
  ret i64 %i11, !dbg !29

and.rhs:                                          ; preds = %while.body
  %ne6 = icmp ne i64 %chr, 9, !dbg !27
  %ne.i647 = zext i1 %ne6 to i64, !dbg !27
  %and.r = trunc i64 %ne.i647 to i1, !dbg !27
  br label %and.merge, !dbg !27

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %ne.i647, %and.rhs ], !dbg !27
  %cond8 = trunc i64 %and to i1, !dbg !27
  br i1 %cond8, label %then, label %else, !dbg !27

then:                                             ; preds = %and.merge
  %i9 = load i64, ptr %i, align 8, !dbg !30
  ret i64 %i9, !dbg !30

else:                                             ; preds = %and.merge
  br label %merge, !dbg !30

merge:                                            ; preds = %else
  %i10 = load i64, ptr %i, align 8, !dbg !31
  %add = add i64 %i10, 1, !dbg !31
  store i64 %add, ptr %i, align 8, !dbg !31
  br label %while.cond, !dbg !31
}

define internal i64 @last_nonws(ptr %0) !dbg !32 {
entry:
  %line = alloca ptr, align 8, !dbg !29
  store ptr %0, ptr %line, align 8, !dbg !29
  %end = alloca i64, align 8, !dbg !36
  %line1 = load ptr, ptr %line, align 8, !dbg !36
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !36
  %call = call i64 @len(i64 %v.i64), !dbg !36
  store i64 %call, ptr %end, align 8, !dbg !36
    #dbg_declare(ptr %end, !34, !DIExpression(), !37)
  br label %while.cond, !dbg !38

while.cond:                                       ; preds = %merge, %entry
  %end2 = load i64, ptr %end, align 8, !dbg !38
  %gt = icmp sgt i64 %end2, 0, !dbg !38
  %gt.i64 = zext i1 %gt to i64, !dbg !38
  %cond = trunc i64 %gt.i64 to i1, !dbg !38
  br i1 %cond, label %while.body, label %while.end, !dbg !38

while.body:                                       ; preds = %while.cond
  %line3 = load ptr, ptr %line, align 8, !dbg !39
  %v.i644 = ptrtoint ptr %line3 to i64, !dbg !39
  %end5 = load i64, ptr %end, align 8, !dbg !39
  %sub = sub i64 %end5, 1, !dbg !39
  %chr = call i64 @byte_at(i64 %v.i644, i64 %sub), !dbg !39
  %b = alloca i64, align 8, !dbg !39
  store i64 %chr, ptr %b, align 8, !dbg !39
    #dbg_declare(ptr %b, !35, !DIExpression(), !40)
  %ne = icmp ne i64 %chr, 32, !dbg !39
  %ne.i64 = zext i1 %ne to i64, !dbg !39
  %and.l = trunc i64 %ne.i64 to i1, !dbg !39
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !39

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !41

and.rhs:                                          ; preds = %while.body
  %ne6 = icmp ne i64 %chr, 9, !dbg !39
  %ne.i647 = zext i1 %ne6 to i64, !dbg !39
  %and.r = trunc i64 %ne.i647 to i1, !dbg !39
  br label %and.merge, !dbg !39

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %ne.i647, %and.rhs ], !dbg !39
  %and.l8 = trunc i64 %and to i1, !dbg !39
  br i1 %and.l8, label %and.rhs9, label %and.merge10, !dbg !39

and.rhs9:                                         ; preds = %and.merge
  %ne11 = icmp ne i64 %chr, 13, !dbg !39
  %ne.i6412 = zext i1 %ne11 to i64, !dbg !39
  %and.r13 = trunc i64 %ne.i6412 to i1, !dbg !39
  br label %and.merge10, !dbg !39

and.merge10:                                      ; preds = %and.rhs9, %and.merge
  %and14 = phi i64 [ 0, %and.merge ], [ %ne.i6412, %and.rhs9 ], !dbg !39
  %cond15 = trunc i64 %and14 to i1, !dbg !39
  br i1 %cond15, label %then, label %else, !dbg !39

then:                                             ; preds = %and.merge10
  %end16 = load i64, ptr %end, align 8, !dbg !42
  ret i64 %end16, !dbg !42

else:                                             ; preds = %and.merge10
  br label %merge, !dbg !42

merge:                                            ; preds = %else
  %end17 = load i64, ptr %end, align 8, !dbg !43
  %sub18 = sub i64 %end17, 1, !dbg !43
  store i64 %sub18, ptr %end, align 8, !dbg !43
  br label %while.cond, !dbg !43
}

define i64 @FormatConfig.__field_get_indent_width(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !41
  %indent_width = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %indent_width, !dbg !41
}

define i64 @FormatConfig.__field_set_indent_width(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define i64 @FormatConfig.__field_get_max_line_width(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !41
  %max_line_width = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %max_line_width, !dbg !41
}

define i64 @FormatConfig.__field_set_max_line_width(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define i64 @FormatConfig.__field_get_trailing_newline(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !41
  %trailing_newline = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %trailing_newline, !dbg !41
}

define i64 @FormatConfig.__field_set_trailing_newline(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define i64 @FormatConfig.__field_get_trim_trailing_ws(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !41
  %trim_trailing_ws = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %trim_trailing_ws, !dbg !41
}

define i64 @FormatConfig.__field_set_trim_trailing_ws(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define i64 @FormatConfig.__field_get_brace_style(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !41
  %brace_style = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %brace_style, !dbg !41
}

define i64 @FormatConfig.__field_set_brace_style(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define i64 @FormatConfig.__field_get_sort_imports(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !41
  %sort_imports = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %sort_imports, !dbg !41
}

define i64 @FormatConfig.__field_set_sort_imports(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define i64 @FormatToken.Indent() {
entry:
  ret i64 0, !dbg !41
}

define i64 @FormatToken.Dedent() {
entry:
  ret i64 1, !dbg !41
}

define i64 @FormatToken.Newline() {
entry:
  ret i64 2, !dbg !41
}

define i64 @FormatToken.Space() {
entry:
  ret i64 3, !dbg !41
}

define i64 @FormatToken.Text() {
entry:
  ret i64 4, !dbg !41
}

define i64 @FormatToken.LineComment() {
entry:
  ret i64 5, !dbg !41
}

define i64 @FormatToken.BlockComment() {
entry:
  ret i64 6, !dbg !41
}

define i64 @FormatToken.StringLiteral() {
entry:
  ret i64 7, !dbg !41
}

define i64 @FormatToken.RawString() {
entry:
  ret i64 8, !dbg !41
}

define i64 @FormatLine.__field_get_indent_level(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !41
  %indent_level = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %indent_level, !dbg !41
}

define i64 @FormatLine.__field_set_indent_level(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define i64 @FormatLine.__field_get_tokens(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !41
  %tokens = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %tokens, !dbg !41
}

define i64 @FormatLine.__field_set_tokens(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define i64 @FormatLine.__field_get_is_blank(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !41
  %is_blank = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %is_blank, !dbg !41
}

define i64 @FormatLine.__field_set_is_blank(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define i64 @FormatLine.__field_get_is_comment(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !41
  %is_comment = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %is_comment, !dbg !41
}

define i64 @FormatLine.__field_set_is_comment(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define i64 @FormatLine.__field_get_original_line_num(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !41
  %original_line_num = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %original_line_num, !dbg !41
}

define i64 @FormatLine.__field_set_original_line_num(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define i64 @ImportGroup.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !41
  %kind = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %kind, !dbg !41
}

define i64 @ImportGroup.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define i64 @ImportGroup.__field_get_lines(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !41
  %lines = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %lines, !dbg !41
}

define i64 @ImportGroup.__field_set_lines(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define i64 @ImportGroup.__field_get_sorted(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !41
  %sorted = load i64, ptr %f.ptr, align 8, !dbg !41
  ret i64 %sorted, !dbg !41
}

define i64 @ImportGroup.__field_set_sorted(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !41
  store i64 %1, ptr %f.ptr, align 8, !dbg !41
  ret i64 0, !dbg !41
}

define i64 @FormatAction.ActKeep() {
entry:
  ret i64 0, !dbg !41
}

define i64 @FormatAction.ActIndent() {
entry:
  ret i64 1, !dbg !41
}

define i64 @FormatAction.ActTrimTrailing() {
entry:
  ret i64 2, !dbg !41
}

define i64 @FormatAction.ActSortImports() {
entry:
  ret i64 3, !dbg !41
}

define i64 @FormatAction.ActNormalizeBraces() {
entry:
  ret i64 4, !dbg !41
}

define i64 @FormatAction.ActAddTrailingNL() {
entry:
  ret i64 5, !dbg !41
}

define i64 @FormatAction.ActRemoveBlankLines() {
entry:
  ret i64 6, !dbg !41
}

define ptr @default_format_config() !dbg !44 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !45
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !45
  store i64 4, ptr %field, align 8, !dbg !45
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !45
  store i64 100, ptr %field1, align 8, !dbg !45
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !45
  store i64 1, ptr %field2, align 8, !dbg !45
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !45
  store i64 1, ptr %field3, align 8, !dbg !45
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !45
  store i64 0, ptr %field4, align 8, !dbg !45
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !45
  store i64 1, ptr %field5, align 8, !dbg !45
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !45
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !45
  ret ptr %ret.ptr, !dbg !45
}

declare noalias ptr @malloc(i32)

define ptr @make_indent(i64 %0, i64 %1) !dbg !46 {
entry:
  %level = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %level, align 8, !dbg !45
  %width = alloca i64, align 8, !dbg !45
  store i64 %1, ptr %width, align 8, !dbg !45
  %level1 = load i64, ptr %level, align 8, !dbg !51
  %width2 = load i64, ptr %width, align 8, !dbg !51
  %mul = mul i64 %level1, %width2, !dbg !51
  %total = alloca i64, align 8, !dbg !51
  store i64 %mul, ptr %total, align 8, !dbg !51
    #dbg_declare(ptr %total, !48, !DIExpression(), !52)
  %result = alloca ptr, align 8, !dbg !53
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !53
    #dbg_declare(ptr %result, !49, !DIExpression(), !54)
  %i = alloca i64, align 8, !dbg !55
  store i64 0, ptr %i, align 8, !dbg !55
    #dbg_declare(ptr %i, !50, !DIExpression(), !56)
  br label %while.cond, !dbg !57

while.cond:                                       ; preds = %while.body, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !57
  %lt = icmp slt i64 %i3, %mul, !dbg !57
  %lt.i64 = zext i1 %lt to i64, !dbg !57
  %cond = trunc i64 %lt.i64 to i1, !dbg !57
  br i1 %cond, label %while.body, label %while.end, !dbg !57

while.body:                                       ; preds = %while.cond
  %result4 = load ptr, ptr %result, align 8, !dbg !58
  %v.i64 = ptrtoint ptr %result4 to i64, !dbg !58
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !58
  %call = call ptr @scat_s(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr)), !dbg !58
  %r.i64 = ptrtoint ptr %call to i64, !dbg !58
  store i64 %r.i64, ptr %result, align 8, !dbg !58
  %i5 = load i64, ptr %i, align 8, !dbg !59
  %add = add i64 %i5, 1, !dbg !59
  store i64 %add, ptr %i, align 8, !dbg !59
  br label %while.cond, !dbg !59

while.end:                                        ; preds = %while.cond
  %result6 = load ptr, ptr %result, align 8, !dbg !60
  %v.i647 = ptrtoint ptr %result6 to i64, !dbg !60
  %ret.ptr = inttoptr i64 %v.i647 to ptr, !dbg !60
  ret ptr %ret.ptr, !dbg !60
}

define i64 @count_indent(ptr %0) !dbg !61 {
entry:
  %line = alloca ptr, align 8, !dbg !60
  store ptr %0, ptr %line, align 8, !dbg !60
  %count = alloca i64, align 8, !dbg !66
  store i64 0, ptr %count, align 8, !dbg !66
    #dbg_declare(ptr %count, !63, !DIExpression(), !67)
  %i = alloca i64, align 8, !dbg !68
  store i64 0, ptr %i, align 8, !dbg !68
    #dbg_declare(ptr %i, !64, !DIExpression(), !69)
  br label %while.cond, !dbg !70

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !70
  %line2 = load ptr, ptr %line, align 8, !dbg !70
  %v.i64 = ptrtoint ptr %line2 to i64, !dbg !70
  %call = call i64 @len(i64 %v.i64), !dbg !70
  %lt = icmp slt i64 %i1, %call, !dbg !70
  %lt.i64 = zext i1 %lt to i64, !dbg !70
  %cond = trunc i64 %lt.i64 to i1, !dbg !70
  br i1 %cond, label %while.body, label %while.end, !dbg !70

while.body:                                       ; preds = %while.cond
  %line3 = load ptr, ptr %line, align 8, !dbg !71
  %v.i644 = ptrtoint ptr %line3 to i64, !dbg !71
  %i5 = load i64, ptr %i, align 8, !dbg !71
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !71
  %b = alloca i64, align 8, !dbg !71
  store i64 %chr, ptr %b, align 8, !dbg !71
    #dbg_declare(ptr %b, !65, !DIExpression(), !72)
  %eq = icmp eq i64 %chr, 32, !dbg !71
  %eq.i64 = zext i1 %eq to i64, !dbg !71
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !71
  br i1 %cond6, label %then, label %else, !dbg !71

while.end:                                        ; preds = %while.cond
  %count19 = load i64, ptr %count, align 8, !dbg !73
  ret i64 %count19, !dbg !73

then:                                             ; preds = %while.body
  %count7 = load i64, ptr %count, align 8, !dbg !74
  %add = add i64 %count7, 1, !dbg !74
  store i64 %add, ptr %count, align 8, !dbg !74
  br label %merge, !dbg !74

else:                                             ; preds = %while.body
  %eq8 = icmp eq i64 %chr, 9, !dbg !74
  %eq.i649 = zext i1 %eq8 to i64, !dbg !74
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !74
  br i1 %cond10, label %then11, label %else12, !dbg !74

merge:                                            ; preds = %merge13, %then
  %ifval = phi i64 [ %add, %then ], [ %add15, %merge13 ], !dbg !75
  %i17 = load i64, ptr %i, align 8, !dbg !76
  %add18 = add i64 %i17, 1, !dbg !76
  store i64 %add18, ptr %i, align 8, !dbg !76
  br label %while.cond, !dbg !76

then11:                                           ; preds = %else
  %count14 = load i64, ptr %count, align 8, !dbg !77
  %add15 = add i64 %count14, 4, !dbg !77
  store i64 %add15, ptr %count, align 8, !dbg !77
  br label %merge13, !dbg !77

else12:                                           ; preds = %else
  %count16 = load i64, ptr %count, align 8, !dbg !75
  ret i64 %count16, !dbg !75

merge13:                                          ; preds = %then11
  br label %merge, !dbg !75
}

define ptr @trim_trailing_whitespace(ptr %0) !dbg !78 {
entry:
  %line = alloca ptr, align 8, !dbg !73
  store ptr %0, ptr %line, align 8, !dbg !73
  %line1 = load ptr, ptr %line, align 8, !dbg !73
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !73
  %call = call i64 @len(i64 %v.i64), !dbg !73
  %eq = icmp eq i64 %call, 0, !dbg !73
  %eq.i64 = zext i1 %eq to i64, !dbg !73
  %cond = trunc i64 %eq.i64 to i1, !dbg !73
  br i1 %cond, label %then, label %else, !dbg !73

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !81

else:                                             ; preds = %entry
  br label %merge, !dbg !81

merge:                                            ; preds = %else
  %line2 = load ptr, ptr %line, align 8, !dbg !82
  %v.i643 = ptrtoint ptr %line2 to i64, !dbg !82
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !82
  %call4 = call i64 @last_nonws(ptr %a.ptr), !dbg !82
  %end = alloca i64, align 8, !dbg !82
  store i64 %call4, ptr %end, align 8, !dbg !82
    #dbg_declare(ptr %end, !80, !DIExpression(), !83)
  %eq5 = icmp eq i64 %call4, 0, !dbg !82
  %eq.i646 = zext i1 %eq5 to i64, !dbg !82
  %cond7 = trunc i64 %eq.i646 to i1, !dbg !82
  br i1 %cond7, label %then8, label %else9, !dbg !82

then8:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !84

else9:                                            ; preds = %merge
  br label %merge10, !dbg !84

merge10:                                          ; preds = %else9
  %line11 = load ptr, ptr %line, align 8, !dbg !84
  %v.i6412 = ptrtoint ptr %line11 to i64, !dbg !84
  %call13 = call i64 @len(i64 %v.i6412), !dbg !84
  %eq14 = icmp eq i64 %call4, %call13, !dbg !84
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !84
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !84
  br i1 %cond16, label %then17, label %else18, !dbg !84

then17:                                           ; preds = %merge10
  %line20 = load ptr, ptr %line, align 8, !dbg !85
  %v.i6421 = ptrtoint ptr %line20 to i64, !dbg !85
  %ret.ptr = inttoptr i64 %v.i6421 to ptr, !dbg !85
  ret ptr %ret.ptr, !dbg !85

else18:                                           ; preds = %merge10
  br label %merge19, !dbg !85

merge19:                                          ; preds = %else18
  %line22 = load ptr, ptr %line, align 8, !dbg !86
  %v.i6423 = ptrtoint ptr %line22 to i64, !dbg !86
  %call24 = call ptr @slice(i64 %v.i6423, i64 0, i64 %call4), !dbg !86
  %r.i64 = ptrtoint ptr %call24 to i64, !dbg !86
  %ret.ptr25 = inttoptr i64 %r.i64 to ptr, !dbg !86
  ret ptr %ret.ptr25, !dbg !86
}

declare ptr @slice(ptr, i64, i64)

define i1 @is_blank_line(ptr %0) !dbg !87 {
entry:
  %line = alloca ptr, align 8, !dbg !86
  store ptr %0, ptr %line, align 8, !dbg !86
  %i = alloca i64, align 8, !dbg !91
  store i64 0, ptr %i, align 8, !dbg !91
    #dbg_declare(ptr %i, !89, !DIExpression(), !92)
  br label %while.cond, !dbg !93

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !93
  %line2 = load ptr, ptr %line, align 8, !dbg !93
  %v.i64 = ptrtoint ptr %line2 to i64, !dbg !93
  %call = call i64 @len(i64 %v.i64), !dbg !93
  %lt = icmp slt i64 %i1, %call, !dbg !93
  %lt.i64 = zext i1 %lt to i64, !dbg !93
  %cond = trunc i64 %lt.i64 to i1, !dbg !93
  br i1 %cond, label %while.body, label %while.end, !dbg !93

while.body:                                       ; preds = %while.cond
  %line3 = load ptr, ptr %line, align 8, !dbg !94
  %v.i644 = ptrtoint ptr %line3 to i64, !dbg !94
  %i5 = load i64, ptr %i, align 8, !dbg !94
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !94
  %b = alloca i64, align 8, !dbg !94
  store i64 %chr, ptr %b, align 8, !dbg !94
    #dbg_declare(ptr %b, !90, !DIExpression(), !95)
  %ne = icmp ne i64 %chr, 32, !dbg !94
  %ne.i64 = zext i1 %ne to i64, !dbg !94
  %and.l = trunc i64 %ne.i64 to i1, !dbg !94
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !94

while.end:                                        ; preds = %while.cond
  ret i1 true, !dbg !96

and.rhs:                                          ; preds = %while.body
  %ne6 = icmp ne i64 %chr, 9, !dbg !94
  %ne.i647 = zext i1 %ne6 to i64, !dbg !94
  %and.r = trunc i64 %ne.i647 to i1, !dbg !94
  br label %and.merge, !dbg !94

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %ne.i647, %and.rhs ], !dbg !94
  %and.l8 = trunc i64 %and to i1, !dbg !94
  br i1 %and.l8, label %and.rhs9, label %and.merge10, !dbg !94

and.rhs9:                                         ; preds = %and.merge
  %ne11 = icmp ne i64 %chr, 13, !dbg !94
  %ne.i6412 = zext i1 %ne11 to i64, !dbg !94
  %and.r13 = trunc i64 %ne.i6412 to i1, !dbg !94
  br label %and.merge10, !dbg !94

and.merge10:                                      ; preds = %and.rhs9, %and.merge
  %and14 = phi i64 [ 0, %and.merge ], [ %ne.i6412, %and.rhs9 ], !dbg !94
  %and.l15 = trunc i64 %and14 to i1, !dbg !94
  br i1 %and.l15, label %and.rhs16, label %and.merge17, !dbg !94

and.rhs16:                                        ; preds = %and.merge10
  %ne18 = icmp ne i64 %chr, 10, !dbg !94
  %ne.i6419 = zext i1 %ne18 to i64, !dbg !94
  %and.r20 = trunc i64 %ne.i6419 to i1, !dbg !94
  br label %and.merge17, !dbg !94

and.merge17:                                      ; preds = %and.rhs16, %and.merge10
  %and21 = phi i64 [ 0, %and.merge10 ], [ %ne.i6419, %and.rhs16 ], !dbg !94
  %cond22 = trunc i64 %and21 to i1, !dbg !94
  br i1 %cond22, label %then, label %else, !dbg !94

then:                                             ; preds = %and.merge17
  ret i1 false, !dbg !97

else:                                             ; preds = %and.merge17
  br label %merge, !dbg !97

merge:                                            ; preds = %else
  %i23 = load i64, ptr %i, align 8, !dbg !98
  %add = add i64 %i23, 1, !dbg !98
  store i64 %add, ptr %i, align 8, !dbg !98
  br label %while.cond, !dbg !98
}

define i1 @is_comment_line(ptr %0) !dbg !99 {
entry:
  %line = alloca ptr, align 8, !dbg !96
  store ptr %0, ptr %line, align 8, !dbg !96
  %line1 = load ptr, ptr %line, align 8, !dbg !102
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !102
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !102
  %call = call i64 @skip_ws(ptr %a.ptr), !dbg !102
  %s = alloca i64, align 8, !dbg !102
  store i64 %call, ptr %s, align 8, !dbg !102
    #dbg_declare(ptr %s, !101, !DIExpression(), !103)
  %add = add i64 %call, 1, !dbg !102
  %line2 = load ptr, ptr %line, align 8, !dbg !102
  %v.i643 = ptrtoint ptr %line2 to i64, !dbg !102
  %call4 = call i64 @len(i64 %v.i643), !dbg !102
  %lt = icmp slt i64 %add, %call4, !dbg !102
  %lt.i64 = zext i1 %lt to i64, !dbg !102
  %cond = trunc i64 %lt.i64 to i1, !dbg !102
  br i1 %cond, label %then, label %else, !dbg !102

then:                                             ; preds = %entry
  %line5 = load ptr, ptr %line, align 8, !dbg !102
  %v.i646 = ptrtoint ptr %line5 to i64, !dbg !102
  %chr = call i64 @byte_at(i64 %v.i646, i64 %call), !dbg !102
  %eq = icmp eq i64 %chr, 47, !dbg !102
  %eq.i64 = zext i1 %eq to i64, !dbg !102
  %and.l = trunc i64 %eq.i64 to i1, !dbg !102
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !102

else:                                             ; preds = %entry
  br label %merge, !dbg !104

merge:                                            ; preds = %else, %merge16
  %ifval = phi i64 [ 0, %merge16 ], [ 0, %else ], !dbg !104
  ret i1 false, !dbg !105

and.rhs:                                          ; preds = %then
  %line7 = load ptr, ptr %line, align 8, !dbg !102
  %v.i648 = ptrtoint ptr %line7 to i64, !dbg !102
  %add9 = add i64 %call, 1, !dbg !102
  %chr10 = call i64 @byte_at(i64 %v.i648, i64 %add9), !dbg !102
  %eq11 = icmp eq i64 %chr10, 47, !dbg !102
  %eq.i6412 = zext i1 %eq11 to i64, !dbg !102
  %and.r = trunc i64 %eq.i6412 to i1, !dbg !102
  br label %and.merge, !dbg !102

and.merge:                                        ; preds = %and.rhs, %then
  %and = phi i64 [ 0, %then ], [ %eq.i6412, %and.rhs ], !dbg !102
  %cond13 = trunc i64 %and to i1, !dbg !102
  br i1 %cond13, label %then14, label %else15, !dbg !102

then14:                                           ; preds = %and.merge
  ret i1 true, !dbg !104

else15:                                           ; preds = %and.merge
  br label %merge16, !dbg !104

merge16:                                          ; preds = %else15
  br label %merge, !dbg !104
}

define i1 @is_block_comment_start(ptr %0) !dbg !106 {
entry:
  %line = alloca ptr, align 8, !dbg !105
  store ptr %0, ptr %line, align 8, !dbg !105
  %i = alloca i64, align 8, !dbg !109
  store i64 0, ptr %i, align 8, !dbg !109
    #dbg_declare(ptr %i, !108, !DIExpression(), !110)
  br label %while.cond, !dbg !111

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !111
  %add = add i64 %i1, 1, !dbg !111
  %line2 = load ptr, ptr %line, align 8, !dbg !111
  %v.i64 = ptrtoint ptr %line2 to i64, !dbg !111
  %call = call i64 @len(i64 %v.i64), !dbg !111
  %lt = icmp slt i64 %add, %call, !dbg !111
  %lt.i64 = zext i1 %lt to i64, !dbg !111
  %cond = trunc i64 %lt.i64 to i1, !dbg !111
  br i1 %cond, label %while.body, label %while.end, !dbg !111

while.body:                                       ; preds = %while.cond
  %line3 = load ptr, ptr %line, align 8, !dbg !111
  %v.i644 = ptrtoint ptr %line3 to i64, !dbg !111
  %i5 = load i64, ptr %i, align 8, !dbg !111
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !111
  %eq = icmp eq i64 %chr, 47, !dbg !111
  %eq.i64 = zext i1 %eq to i64, !dbg !111
  %and.l = trunc i64 %eq.i64 to i1, !dbg !111
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !111

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !112

and.rhs:                                          ; preds = %while.body
  %line6 = load ptr, ptr %line, align 8, !dbg !111
  %v.i647 = ptrtoint ptr %line6 to i64, !dbg !111
  %i8 = load i64, ptr %i, align 8, !dbg !111
  %add9 = add i64 %i8, 1, !dbg !111
  %chr10 = call i64 @byte_at(i64 %v.i647, i64 %add9), !dbg !111
  %eq11 = icmp eq i64 %chr10, 42, !dbg !111
  %eq.i6412 = zext i1 %eq11 to i64, !dbg !111
  %and.r = trunc i64 %eq.i6412 to i1, !dbg !111
  br label %and.merge, !dbg !111

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %eq.i6412, %and.rhs ], !dbg !111
  %cond13 = trunc i64 %and to i1, !dbg !111
  br i1 %cond13, label %then, label %else, !dbg !111

then:                                             ; preds = %and.merge
  ret i1 true, !dbg !113

else:                                             ; preds = %and.merge
  br label %merge, !dbg !113

merge:                                            ; preds = %else
  %i14 = load i64, ptr %i, align 8, !dbg !114
  %add15 = add i64 %i14, 1, !dbg !114
  store i64 %add15, ptr %i, align 8, !dbg !114
  br label %while.cond, !dbg !114
}

define i1 @is_block_comment_end(ptr %0) !dbg !115 {
entry:
  %line = alloca ptr, align 8, !dbg !112
  store ptr %0, ptr %line, align 8, !dbg !112
  %i = alloca i64, align 8, !dbg !118
  store i64 0, ptr %i, align 8, !dbg !118
    #dbg_declare(ptr %i, !117, !DIExpression(), !119)
  br label %while.cond, !dbg !120

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !120
  %add = add i64 %i1, 1, !dbg !120
  %line2 = load ptr, ptr %line, align 8, !dbg !120
  %v.i64 = ptrtoint ptr %line2 to i64, !dbg !120
  %call = call i64 @len(i64 %v.i64), !dbg !120
  %lt = icmp slt i64 %add, %call, !dbg !120
  %lt.i64 = zext i1 %lt to i64, !dbg !120
  %cond = trunc i64 %lt.i64 to i1, !dbg !120
  br i1 %cond, label %while.body, label %while.end, !dbg !120

while.body:                                       ; preds = %while.cond
  %line3 = load ptr, ptr %line, align 8, !dbg !120
  %v.i644 = ptrtoint ptr %line3 to i64, !dbg !120
  %i5 = load i64, ptr %i, align 8, !dbg !120
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !120
  %eq = icmp eq i64 %chr, 42, !dbg !120
  %eq.i64 = zext i1 %eq to i64, !dbg !120
  %and.l = trunc i64 %eq.i64 to i1, !dbg !120
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !120

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !121

and.rhs:                                          ; preds = %while.body
  %line6 = load ptr, ptr %line, align 8, !dbg !120
  %v.i647 = ptrtoint ptr %line6 to i64, !dbg !120
  %i8 = load i64, ptr %i, align 8, !dbg !120
  %add9 = add i64 %i8, 1, !dbg !120
  %chr10 = call i64 @byte_at(i64 %v.i647, i64 %add9), !dbg !120
  %eq11 = icmp eq i64 %chr10, 47, !dbg !120
  %eq.i6412 = zext i1 %eq11 to i64, !dbg !120
  %and.r = trunc i64 %eq.i6412 to i1, !dbg !120
  br label %and.merge, !dbg !120

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %eq.i6412, %and.rhs ], !dbg !120
  %cond13 = trunc i64 %and to i1, !dbg !120
  br i1 %cond13, label %then, label %else, !dbg !120

then:                                             ; preds = %and.merge
  ret i1 true, !dbg !122

else:                                             ; preds = %and.merge
  br label %merge, !dbg !122

merge:                                            ; preds = %else
  %i14 = load i64, ptr %i, align 8, !dbg !123
  %add15 = add i64 %i14, 1, !dbg !123
  store i64 %add15, ptr %i, align 8, !dbg !123
  br label %while.cond, !dbg !123
}

define i1 @is_import_line(ptr %0) !dbg !124 {
entry:
  %line = alloca ptr, align 8, !dbg !121
  store ptr %0, ptr %line, align 8, !dbg !121
  %line1 = load ptr, ptr %line, align 8, !dbg !128
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !128
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !128
  %call = call i64 @skip_ws(ptr %a.ptr), !dbg !128
  %s = alloca i64, align 8, !dbg !128
  store i64 %call, ptr %s, align 8, !dbg !128
    #dbg_declare(ptr %s, !126, !DIExpression(), !129)
  %line2 = load ptr, ptr %line, align 8, !dbg !128
  %v.i643 = ptrtoint ptr %line2 to i64, !dbg !128
  %call4 = call i64 @len(i64 %v.i643), !dbg !128
  %ge = icmp sge i64 %call, %call4, !dbg !128
  %ge.i64 = zext i1 %ge to i64, !dbg !128
  %cond = trunc i64 %ge.i64 to i1, !dbg !128
  br i1 %cond, label %then, label %else, !dbg !128

then:                                             ; preds = %entry
  ret i1 false, !dbg !130

else:                                             ; preds = %entry
  br label %merge, !dbg !130

merge:                                            ; preds = %else
  %line5 = load ptr, ptr %line, align 8, !dbg !131
  %v.i646 = ptrtoint ptr %line5 to i64, !dbg !131
  %line7 = load ptr, ptr %line, align 8, !dbg !131
  %v.i648 = ptrtoint ptr %line7 to i64, !dbg !131
  %call9 = call i64 @len(i64 %v.i648), !dbg !131
  %call10 = call ptr @slice(i64 %v.i646, i64 %call, i64 %call9), !dbg !131
  %r.i64 = ptrtoint ptr %call10 to i64, !dbg !131
  %rest = alloca i64, align 8, !dbg !131
  store i64 %r.i64, ptr %rest, align 8, !dbg !131
    #dbg_declare(ptr %rest, !127, !DIExpression(), !132)
  %call11 = call i64 @starts_with(i64 %r.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !133
  %r.i1 = trunc i64 %call11 to i1, !dbg !133
  ret i1 %r.i1, !dbg !133
}

declare i64 @starts_with(i64, i64)

define i64 @classify_import(ptr %0) !dbg !134 {
entry:
  %line = alloca ptr, align 8, !dbg !133
  store ptr %0, ptr %line, align 8, !dbg !133
  %line1 = load ptr, ptr %line, align 8, !dbg !138
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !138
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !138
  %call = call i64 @skip_ws(ptr %a.ptr), !dbg !138
  %s = alloca i64, align 8, !dbg !138
  store i64 %call, ptr %s, align 8, !dbg !138
    #dbg_declare(ptr %s, !136, !DIExpression(), !139)
  %line2 = load ptr, ptr %line, align 8, !dbg !138
  %v.i643 = ptrtoint ptr %line2 to i64, !dbg !138
  %call4 = call i64 @len(i64 %v.i643), !dbg !138
  %ge = icmp sge i64 %call, %call4, !dbg !138
  %ge.i64 = zext i1 %ge to i64, !dbg !138
  %cond = trunc i64 %ge.i64 to i1, !dbg !138
  br i1 %cond, label %then, label %else, !dbg !138

then:                                             ; preds = %entry
  ret i64 2, !dbg !140

else:                                             ; preds = %entry
  br label %merge, !dbg !140

merge:                                            ; preds = %else
  %line5 = load ptr, ptr %line, align 8, !dbg !141
  %v.i646 = ptrtoint ptr %line5 to i64, !dbg !141
  %line7 = load ptr, ptr %line, align 8, !dbg !141
  %v.i648 = ptrtoint ptr %line7 to i64, !dbg !141
  %call9 = call i64 @len(i64 %v.i648), !dbg !141
  %call10 = call ptr @slice(i64 %v.i646, i64 %call, i64 %call9), !dbg !141
  %r.i64 = ptrtoint ptr %call10 to i64, !dbg !141
  %rest = alloca i64, align 8, !dbg !141
  store i64 %r.i64, ptr %rest, align 8, !dbg !141
    #dbg_declare(ptr %rest, !137, !DIExpression(), !142)
  %call11 = call i64 @starts_with(i64 %r.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !141
  %cond12 = trunc i64 %call11 to i1, !dbg !141
  br i1 %cond12, label %then13, label %else14, !dbg !141

then13:                                           ; preds = %merge
  ret i64 0, !dbg !143

else14:                                           ; preds = %merge
  br label %merge15, !dbg !143

merge15:                                          ; preds = %else14
  %call16 = call i64 @starts_with(i64 %r.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !143
  %cond17 = trunc i64 %call16 to i1, !dbg !143
  br i1 %cond17, label %then18, label %else19, !dbg !143

then18:                                           ; preds = %merge15
  ret i64 1, !dbg !144

else19:                                           ; preds = %merge15
  br label %merge20, !dbg !144

merge20:                                          ; preds = %else19
  %call21 = call i64 @starts_with(i64 %r.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !144
  %cond22 = trunc i64 %call21 to i1, !dbg !144
  br i1 %cond22, label %then23, label %else24, !dbg !144

then23:                                           ; preds = %merge20
  ret i64 1, !dbg !145

else24:                                           ; preds = %merge20
  br label %merge25, !dbg !145

merge25:                                          ; preds = %else24
  ret i64 2, !dbg !146
}

define i1 @should_indent_after(ptr %0) !dbg !147 {
entry:
  %line = alloca ptr, align 8, !dbg !146
  store ptr %0, ptr %line, align 8, !dbg !146
  %line1 = load ptr, ptr %line, align 8, !dbg !151
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !151
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !151
  %call = call i64 @last_nonws(ptr %a.ptr), !dbg !151
  %end = alloca i64, align 8, !dbg !151
  store i64 %call, ptr %end, align 8, !dbg !151
    #dbg_declare(ptr %end, !149, !DIExpression(), !152)
  %eq = icmp eq i64 %call, 0, !dbg !151
  %eq.i64 = zext i1 %eq to i64, !dbg !151
  %cond = trunc i64 %eq.i64 to i1, !dbg !151
  br i1 %cond, label %then, label %else, !dbg !151

then:                                             ; preds = %entry
  ret i1 false, !dbg !153

else:                                             ; preds = %entry
  br label %merge, !dbg !153

merge:                                            ; preds = %else
  %line2 = load ptr, ptr %line, align 8, !dbg !154
  %v.i643 = ptrtoint ptr %line2 to i64, !dbg !154
  %sub = sub i64 %call, 1, !dbg !154
  %chr = call i64 @byte_at(i64 %v.i643, i64 %sub), !dbg !154
  %b = alloca i64, align 8, !dbg !154
  store i64 %chr, ptr %b, align 8, !dbg !154
    #dbg_declare(ptr %b, !150, !DIExpression(), !155)
  %eq4 = icmp eq i64 %chr, 123, !dbg !154
  %eq.i645 = zext i1 %eq4 to i64, !dbg !154
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !154
  br i1 %cond6, label %then7, label %else8, !dbg !154

then7:                                            ; preds = %merge
  ret i1 true, !dbg !156

else8:                                            ; preds = %merge
  br label %merge9, !dbg !156

merge9:                                           ; preds = %else8
  %eq10 = icmp eq i64 %chr, 40, !dbg !156
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !156
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !156
  br i1 %cond12, label %then13, label %else14, !dbg !156

then13:                                           ; preds = %merge9
  ret i1 true, !dbg !157

else14:                                           ; preds = %merge9
  br label %merge15, !dbg !157

merge15:                                          ; preds = %else14
  ret i1 false, !dbg !158
}

define i1 @should_dedent_before(ptr %0) !dbg !159 {
entry:
  %line = alloca ptr, align 8, !dbg !158
  store ptr %0, ptr %line, align 8, !dbg !158
  %line1 = load ptr, ptr %line, align 8, !dbg !163
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !163
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !163
  %call = call i64 @skip_ws(ptr %a.ptr), !dbg !163
  %s = alloca i64, align 8, !dbg !163
  store i64 %call, ptr %s, align 8, !dbg !163
    #dbg_declare(ptr %s, !161, !DIExpression(), !164)
  %line2 = load ptr, ptr %line, align 8, !dbg !163
  %v.i643 = ptrtoint ptr %line2 to i64, !dbg !163
  %call4 = call i64 @len(i64 %v.i643), !dbg !163
  %ge = icmp sge i64 %call, %call4, !dbg !163
  %ge.i64 = zext i1 %ge to i64, !dbg !163
  %cond = trunc i64 %ge.i64 to i1, !dbg !163
  br i1 %cond, label %then, label %else, !dbg !163

then:                                             ; preds = %entry
  ret i1 false, !dbg !165

else:                                             ; preds = %entry
  br label %merge, !dbg !165

merge:                                            ; preds = %else
  %line5 = load ptr, ptr %line, align 8, !dbg !166
  %v.i646 = ptrtoint ptr %line5 to i64, !dbg !166
  %chr = call i64 @byte_at(i64 %v.i646, i64 %call), !dbg !166
  %b = alloca i64, align 8, !dbg !166
  store i64 %chr, ptr %b, align 8, !dbg !166
    #dbg_declare(ptr %b, !162, !DIExpression(), !167)
  %eq = icmp eq i64 %chr, 125, !dbg !166
  %eq.i64 = zext i1 %eq to i64, !dbg !166
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !166
  br i1 %cond7, label %then8, label %else9, !dbg !166

then8:                                            ; preds = %merge
  ret i1 true, !dbg !168

else9:                                            ; preds = %merge
  br label %merge10, !dbg !168

merge10:                                          ; preds = %else9
  %eq11 = icmp eq i64 %chr, 41, !dbg !168
  %eq.i6412 = zext i1 %eq11 to i64, !dbg !168
  %cond13 = trunc i64 %eq.i6412 to i1, !dbg !168
  br i1 %cond13, label %then14, label %else15, !dbg !168

then14:                                           ; preds = %merge10
  ret i1 true, !dbg !169

else15:                                           ; preds = %merge10
  br label %merge16, !dbg !169

merge16:                                          ; preds = %else15
  ret i1 false, !dbg !170
}

define i1 @needs_space_before_brace(ptr %0) !dbg !171 {
entry:
  %line = alloca ptr, align 8, !dbg !170
  store ptr %0, ptr %line, align 8, !dbg !170
  %i = alloca i64, align 8, !dbg !175
  store i64 0, ptr %i, align 8, !dbg !175
    #dbg_declare(ptr %i, !173, !DIExpression(), !176)
  br label %while.cond, !dbg !177

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !177
  %line2 = load ptr, ptr %line, align 8, !dbg !177
  %v.i64 = ptrtoint ptr %line2 to i64, !dbg !177
  %call = call i64 @len(i64 %v.i64), !dbg !177
  %lt = icmp slt i64 %i1, %call, !dbg !177
  %lt.i64 = zext i1 %lt to i64, !dbg !177
  %cond = trunc i64 %lt.i64 to i1, !dbg !177
  br i1 %cond, label %while.body, label %while.end, !dbg !177

while.body:                                       ; preds = %while.cond
  %line3 = load ptr, ptr %line, align 8, !dbg !177
  %v.i644 = ptrtoint ptr %line3 to i64, !dbg !177
  %i5 = load i64, ptr %i, align 8, !dbg !177
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !177
  %eq = icmp eq i64 %chr, 123, !dbg !177
  %eq.i64 = zext i1 %eq to i64, !dbg !177
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !177
  br i1 %cond6, label %then, label %else, !dbg !177

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !178

then:                                             ; preds = %while.body
  %i7 = load i64, ptr %i, align 8, !dbg !177
  %gt = icmp sgt i64 %i7, 0, !dbg !177
  %gt.i64 = zext i1 %gt to i64, !dbg !177
  %cond8 = trunc i64 %gt.i64 to i1, !dbg !177
  br i1 %cond8, label %then9, label %else10, !dbg !177

else:                                             ; preds = %while.body
  br label %merge, !dbg !179

merge:                                            ; preds = %else, %merge11
  %ifval22 = phi i64 [ %ifval, %merge11 ], [ 0, %else ], !dbg !179
  %i23 = load i64, ptr %i, align 8, !dbg !180
  %add = add i64 %i23, 1, !dbg !180
  store i64 %add, ptr %i, align 8, !dbg !180
  br label %while.cond, !dbg !180

then9:                                            ; preds = %then
  %line12 = load ptr, ptr %line, align 8, !dbg !181
  %v.i6413 = ptrtoint ptr %line12 to i64, !dbg !181
  %i14 = load i64, ptr %i, align 8, !dbg !181
  %sub = sub i64 %i14, 1, !dbg !181
  %chr15 = call i64 @byte_at(i64 %v.i6413, i64 %sub), !dbg !181
  %prev = alloca i64, align 8, !dbg !181
  store i64 %chr15, ptr %prev, align 8, !dbg !181
    #dbg_declare(ptr %prev, !174, !DIExpression(), !182)
  %ne = icmp ne i64 %chr15, 32, !dbg !181
  %ne.i64 = zext i1 %ne to i64, !dbg !181
  %and.l = trunc i64 %ne.i64 to i1, !dbg !181
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !181

else10:                                           ; preds = %then
  br label %merge11, !dbg !179

merge11:                                          ; preds = %else10, %merge21
  %ifval = phi i64 [ 0, %merge21 ], [ 0, %else10 ], !dbg !179
  br label %merge, !dbg !179

and.rhs:                                          ; preds = %then9
  %ne16 = icmp ne i64 %chr15, 9, !dbg !181
  %ne.i6417 = zext i1 %ne16 to i64, !dbg !181
  %and.r = trunc i64 %ne.i6417 to i1, !dbg !181
  br label %and.merge, !dbg !181

and.merge:                                        ; preds = %and.rhs, %then9
  %and = phi i64 [ 0, %then9 ], [ %ne.i6417, %and.rhs ], !dbg !181
  %cond18 = trunc i64 %and to i1, !dbg !181
  br i1 %cond18, label %then19, label %else20, !dbg !181

then19:                                           ; preds = %and.merge
  ret i1 true, !dbg !179

else20:                                           ; preds = %and.merge
  br label %merge21, !dbg !179

merge21:                                          ; preds = %else20
  br label %merge11, !dbg !179
}

define ptr @format_action_name(i64 %0) !dbg !183 {
entry:
  %action = alloca i64, align 8, !dbg !178
  store i64 %0, ptr %action, align 8, !dbg !178
  %action1 = load i64, ptr %action, align 8, !dbg !178
  %match.res = alloca i64, align 8, !dbg !178
  store i64 0, ptr %match.res, align 8, !dbg !178
  %tag = and i64 %action1, 255, !dbg !178
  %match.cmp = icmp eq i64 %tag, 0, !dbg !178
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !178

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !184
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !185

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !186

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !186
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !186

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !187

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !187
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !187

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !188

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !188
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !188

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !189

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !189
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !189

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !190

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !190
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !190

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !191

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !191
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !191

match.arm17:                                      ; preds = %match.next16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !184
}

define ptr @new_format_line(i64 %0) !dbg !192 {
entry:
  %line_num = alloca i64, align 8, !dbg !185
  store i64 %0, ptr %line_num, align 8, !dbg !185
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !193
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !193
  store i64 0, ptr %field, align 8, !dbg !193
  %call = call i64 @List.new(), !dbg !193
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !193
  store i64 %call, ptr %field1, align 8, !dbg !193
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !193
  store i64 1, ptr %field2, align 8, !dbg !193
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !193
  store i64 0, ptr %field3, align 8, !dbg !193
  %line_num4 = load i64, ptr %line_num, align 8, !dbg !193
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !193
  store i64 %line_num4, ptr %field5, align 8, !dbg !193
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !193
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !193
  ret ptr %ret.ptr, !dbg !193
}

declare i64 @List.new()

define ptr @new_import_group(i64 %0) !dbg !194 {
entry:
  %kind = alloca i64, align 8, !dbg !193
  store i64 %0, ptr %kind, align 8, !dbg !193
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !195
  %kind1 = load i64, ptr %kind, align 8, !dbg !195
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !195
  store i64 %kind1, ptr %field, align 8, !dbg !195
  %call = call i64 @List.new(), !dbg !195
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !195
  store i64 %call, ptr %field2, align 8, !dbg !195
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !195
  store i64 0, ptr %field3, align 8, !dbg !195
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !195
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !195
  ret ptr %ret.ptr, !dbg !195
}

define i64 @max_consecutive_blank_lines() !dbg !196 {
entry:
  ret i64 1, !dbg !197
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/fmt/style.vl", directory: ".")
!2 = distinct !DISubprogram(name: "scat_s", linkageName: "scat_s", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 9, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "ends_with", linkageName: "ends_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8, !10}
!8 = !DILocalVariable(name: "off", scope: !6, file: !1, line: 14, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocalVariable(name: "i", scope: !6, file: !1, line: 15, type: !9)
!11 = !DILocation(line: 13, column: 28, scope: !6)
!12 = !DILocation(line: 14, column: 5, scope: !6)
!13 = !DILocation(line: 14, scope: !6)
!14 = !DILocation(line: 15, column: 5, scope: !6)
!15 = !DILocation(line: 15, scope: !6)
!16 = !DILocation(line: 16, column: 5, scope: !6)
!17 = !DILocation(line: 20, column: 5, scope: !6)
!18 = !DILocation(line: 17, column: 33, scope: !6)
!19 = !DILocation(line: 18, column: 11, scope: !6)
!20 = distinct !DISubprogram(name: "skip_ws", linkageName: "skip_ws", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !21)
!21 = !{!22, !23}
!22 = !DILocalVariable(name: "i", scope: !20, file: !1, line: 25, type: !9)
!23 = !DILocalVariable(name: "b", scope: !20, file: !1, line: 27, type: !9)
!24 = !DILocation(line: 25, column: 5, scope: !20)
!25 = !DILocation(line: 25, scope: !20)
!26 = !DILocation(line: 26, column: 5, scope: !20)
!27 = !DILocation(line: 27, column: 9, scope: !20)
!28 = !DILocation(line: 27, scope: !20)
!29 = !DILocation(line: 31, column: 5, scope: !20)
!30 = !DILocation(line: 28, column: 33, scope: !20)
!31 = !DILocation(line: 29, column: 11, scope: !20)
!32 = distinct !DISubprogram(name: "last_nonws", linkageName: "last_nonws", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !33)
!33 = !{!34, !35}
!34 = !DILocalVariable(name: "end", scope: !32, file: !1, line: 36, type: !9)
!35 = !DILocalVariable(name: "b", scope: !32, file: !1, line: 38, type: !9)
!36 = !DILocation(line: 36, column: 5, scope: !32)
!37 = !DILocation(line: 36, scope: !32)
!38 = !DILocation(line: 37, column: 5, scope: !32)
!39 = !DILocation(line: 38, column: 9, scope: !32)
!40 = !DILocation(line: 38, scope: !32)
!41 = !DILocation(line: 42, column: 5, scope: !32)
!42 = !DILocation(line: 39, column: 45, scope: !32)
!43 = !DILocation(line: 40, column: 13, scope: !32)
!44 = distinct !DISubprogram(name: "default_format_config", linkageName: "default_format_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 95, column: 5, scope: !44)
!46 = distinct !DISubprogram(name: "make_indent", linkageName: "make_indent", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !47)
!47 = !{!48, !49, !50}
!48 = !DILocalVariable(name: "total", scope: !46, file: !1, line: 106, type: !9)
!49 = !DILocalVariable(name: "result", scope: !46, file: !1, line: 107, type: !9)
!50 = !DILocalVariable(name: "i", scope: !46, file: !1, line: 108, type: !9)
!51 = !DILocation(line: 106, column: 5, scope: !46)
!52 = !DILocation(line: 106, scope: !46)
!53 = !DILocation(line: 107, column: 5, scope: !46)
!54 = !DILocation(line: 107, scope: !46)
!55 = !DILocation(line: 108, column: 5, scope: !46)
!56 = !DILocation(line: 108, scope: !46)
!57 = !DILocation(line: 109, column: 5, scope: !46)
!58 = !DILocation(line: 110, column: 16, scope: !46)
!59 = !DILocation(line: 111, column: 11, scope: !46)
!60 = !DILocation(line: 113, column: 5, scope: !46)
!61 = distinct !DISubprogram(name: "count_indent", linkageName: "count_indent", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !62)
!62 = !{!63, !64, !65}
!63 = !DILocalVariable(name: "count", scope: !61, file: !1, line: 117, type: !9)
!64 = !DILocalVariable(name: "i", scope: !61, file: !1, line: 118, type: !9)
!65 = !DILocalVariable(name: "b", scope: !61, file: !1, line: 120, type: !9)
!66 = !DILocation(line: 117, column: 5, scope: !61)
!67 = !DILocation(line: 117, scope: !61)
!68 = !DILocation(line: 118, column: 5, scope: !61)
!69 = !DILocation(line: 118, scope: !61)
!70 = !DILocation(line: 119, column: 5, scope: !61)
!71 = !DILocation(line: 120, column: 9, scope: !61)
!72 = !DILocation(line: 120, scope: !61)
!73 = !DILocation(line: 126, column: 5, scope: !61)
!74 = !DILocation(line: 121, column: 28, scope: !61)
!75 = !DILocation(line: 123, column: 16, scope: !61)
!76 = !DILocation(line: 124, column: 11, scope: !61)
!77 = !DILocation(line: 122, column: 32, scope: !61)
!78 = distinct !DISubprogram(name: "trim_trailing_whitespace", linkageName: "trim_trailing_whitespace", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !79)
!79 = !{!80}
!80 = !DILocalVariable(name: "end", scope: !78, file: !1, line: 131, type: !9)
!81 = !DILocation(line: 130, column: 26, scope: !78)
!82 = !DILocation(line: 131, column: 5, scope: !78)
!83 = !DILocation(line: 131, scope: !78)
!84 = !DILocation(line: 132, column: 19, scope: !78)
!85 = !DILocation(line: 133, column: 28, scope: !78)
!86 = !DILocation(line: 134, column: 5, scope: !78)
!87 = distinct !DISubprogram(name: "is_blank_line", linkageName: "is_blank_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !88)
!88 = !{!89, !90}
!89 = !DILocalVariable(name: "i", scope: !87, file: !1, line: 138, type: !9)
!90 = !DILocalVariable(name: "b", scope: !87, file: !1, line: 140, type: !9)
!91 = !DILocation(line: 138, column: 5, scope: !87)
!92 = !DILocation(line: 138, scope: !87)
!93 = !DILocation(line: 139, column: 5, scope: !87)
!94 = !DILocation(line: 140, column: 9, scope: !87)
!95 = !DILocation(line: 140, scope: !87)
!96 = !DILocation(line: 144, column: 5, scope: !87)
!97 = !DILocation(line: 141, column: 57, scope: !87)
!98 = !DILocation(line: 142, column: 11, scope: !87)
!99 = distinct !DISubprogram(name: "is_comment_line", linkageName: "is_comment_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !100)
!100 = !{!101}
!101 = !DILocalVariable(name: "s", scope: !99, file: !1, line: 149, type: !9)
!102 = !DILocation(line: 149, column: 5, scope: !99)
!103 = !DILocation(line: 149, scope: !99)
!104 = !DILocation(line: 151, column: 50, scope: !99)
!105 = !DILocation(line: 153, column: 5, scope: !99)
!106 = distinct !DISubprogram(name: "is_block_comment_start", linkageName: "is_block_comment_start", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !107)
!107 = !{!108}
!108 = !DILocalVariable(name: "i", scope: !106, file: !1, line: 158, type: !9)
!109 = !DILocation(line: 158, column: 5, scope: !106)
!110 = !DILocation(line: 158, scope: !106)
!111 = !DILocation(line: 159, column: 5, scope: !106)
!112 = !DILocation(line: 163, column: 5, scope: !106)
!113 = !DILocation(line: 160, column: 50, scope: !106)
!114 = !DILocation(line: 161, column: 11, scope: !106)
!115 = distinct !DISubprogram(name: "is_block_comment_end", linkageName: "is_block_comment_end", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !116)
!116 = !{!117}
!117 = !DILocalVariable(name: "i", scope: !115, file: !1, line: 168, type: !9)
!118 = !DILocation(line: 168, column: 5, scope: !115)
!119 = !DILocation(line: 168, scope: !115)
!120 = !DILocation(line: 169, column: 5, scope: !115)
!121 = !DILocation(line: 173, column: 5, scope: !115)
!122 = !DILocation(line: 170, column: 50, scope: !115)
!123 = !DILocation(line: 171, column: 11, scope: !115)
!124 = distinct !DISubprogram(name: "is_import_line", linkageName: "is_import_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !125)
!125 = !{!126, !127}
!126 = !DILocalVariable(name: "s", scope: !124, file: !1, line: 177, type: !9)
!127 = !DILocalVariable(name: "rest", scope: !124, file: !1, line: 179, type: !9)
!128 = !DILocation(line: 177, column: 5, scope: !124)
!129 = !DILocation(line: 177, scope: !124)
!130 = !DILocation(line: 178, column: 26, scope: !124)
!131 = !DILocation(line: 179, column: 5, scope: !124)
!132 = !DILocation(line: 179, scope: !124)
!133 = !DILocation(line: 180, column: 5, scope: !124)
!134 = distinct !DISubprogram(name: "classify_import", linkageName: "classify_import", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !135)
!135 = !{!136, !137}
!136 = !DILocalVariable(name: "s", scope: !134, file: !1, line: 185, type: !9)
!137 = !DILocalVariable(name: "rest", scope: !134, file: !1, line: 187, type: !9)
!138 = !DILocation(line: 185, column: 5, scope: !134)
!139 = !DILocation(line: 185, scope: !134)
!140 = !DILocation(line: 186, column: 26, scope: !134)
!141 = !DILocation(line: 187, column: 5, scope: !134)
!142 = !DILocation(line: 187, scope: !134)
!143 = !DILocation(line: 188, column: 40, scope: !134)
!144 = !DILocation(line: 189, column: 43, scope: !134)
!145 = !DILocation(line: 190, column: 40, scope: !134)
!146 = !DILocation(line: 191, column: 5, scope: !134)
!147 = distinct !DISubprogram(name: "should_indent_after", linkageName: "should_indent_after", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !148)
!148 = !{!149, !150}
!149 = !DILocalVariable(name: "end", scope: !147, file: !1, line: 196, type: !9)
!150 = !DILocalVariable(name: "b", scope: !147, file: !1, line: 198, type: !9)
!151 = !DILocation(line: 196, column: 5, scope: !147)
!152 = !DILocation(line: 196, scope: !147)
!153 = !DILocation(line: 197, column: 19, scope: !147)
!154 = !DILocation(line: 198, column: 5, scope: !147)
!155 = !DILocation(line: 198, scope: !147)
!156 = !DILocation(line: 199, column: 19, scope: !147)
!157 = !DILocation(line: 200, column: 18, scope: !147)
!158 = !DILocation(line: 201, column: 5, scope: !147)
!159 = distinct !DISubprogram(name: "should_dedent_before", linkageName: "should_dedent_before", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !160)
!160 = !{!161, !162}
!161 = !DILocalVariable(name: "s", scope: !159, file: !1, line: 206, type: !9)
!162 = !DILocalVariable(name: "b", scope: !159, file: !1, line: 208, type: !9)
!163 = !DILocation(line: 206, column: 5, scope: !159)
!164 = !DILocation(line: 206, scope: !159)
!165 = !DILocation(line: 207, column: 26, scope: !159)
!166 = !DILocation(line: 208, column: 5, scope: !159)
!167 = !DILocation(line: 208, scope: !159)
!168 = !DILocation(line: 209, column: 19, scope: !159)
!169 = !DILocation(line: 210, column: 18, scope: !159)
!170 = !DILocation(line: 211, column: 5, scope: !159)
!171 = distinct !DISubprogram(name: "needs_space_before_brace", linkageName: "needs_space_before_brace", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !172)
!172 = !{!173, !174}
!173 = !DILocalVariable(name: "i", scope: !171, file: !1, line: 216, type: !9)
!174 = !DILocalVariable(name: "prev", scope: !171, file: !1, line: 220, type: !9)
!175 = !DILocation(line: 216, column: 5, scope: !171)
!176 = !DILocation(line: 216, scope: !171)
!177 = !DILocation(line: 217, column: 5, scope: !171)
!178 = !DILocation(line: 226, column: 5, scope: !171)
!179 = !DILocation(line: 221, column: 47, scope: !171)
!180 = !DILocation(line: 224, column: 11, scope: !171)
!181 = !DILocation(line: 220, column: 17, scope: !171)
!182 = !DILocation(line: 220, scope: !171)
!183 = distinct !DISubprogram(name: "format_action_name", linkageName: "format_action_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!184 = !DILocation(line: 237, column: 47, scope: !183)
!185 = !DILocation(line: 239, column: 5, scope: !183)
!186 = !DILocation(line: 231, column: 35, scope: !183)
!187 = !DILocation(line: 232, column: 37, scope: !183)
!188 = !DILocation(line: 233, column: 43, scope: !183)
!189 = !DILocation(line: 234, column: 42, scope: !183)
!190 = !DILocation(line: 235, column: 46, scope: !183)
!191 = !DILocation(line: 236, column: 44, scope: !183)
!192 = distinct !DISubprogram(name: "new_format_line", linkageName: "new_format_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!193 = !DILocation(line: 243, column: 5, scope: !192)
!194 = distinct !DISubprogram(name: "new_import_group", linkageName: "new_import_group", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!195 = !DILocation(line: 253, column: 5, scope: !194)
!196 = distinct !DISubprogram(name: "max_consecutive_blank_lines", linkageName: "max_consecutive_blank_lines", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!197 = !DILocation(line: 261, column: 5, scope: !196)
