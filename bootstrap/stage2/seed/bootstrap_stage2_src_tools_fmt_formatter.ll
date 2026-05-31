; ModuleID = 'bootstrap/stage2/src/tools/fmt/formatter.vl'
source_filename = "bootstrap/stage2/src/tools/fmt/formatter.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.4 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.5 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"   \00" }>
@.vstr.6 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"    \00" }>
@.vstr.7 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"     \00" }>
@.vstr.8 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"      \00" }>
@.vstr.9 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"       \00" }>
@.vstr.10 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"        \00" }>
@.vstr.11 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"         \00" }>
@.vstr.12 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"          \00" }>
@.vstr.13 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"           \00" }>
@.vstr.14 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"            \00" }>
@.vstr.15 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"             \00" }>
@.vstr.16 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"              \00" }>
@.vstr.17 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"               \00" }>
@.vstr.18 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"                \00" }>
@.vstr.19 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"                 \00" }>
@.vstr.20 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"                  \00" }>
@.vstr.21 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"                   \00" }>
@.vstr.22 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"                    \00" }>
@.vstr.23 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"                     \00" }>
@.vstr.24 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"                      \00" }>
@.vstr.25 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"                       \00" }>
@.vstr.26 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"                        \00" }>
@.vstr.27 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"                         \00" }>
@.vstr.28 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"                          \00" }>
@.vstr.29 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"                           \00" }>
@.vstr.30 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"                            \00" }>
@.vstr.31 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"                             \00" }>
@.vstr.32 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"                              \00" }>
@.vstr.33 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"                               \00" }>
@.vstr.34 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"                                \00" }>
@.vstr.35 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"                                 \00" }>
@.vstr.36 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"                                  \00" }>
@.vstr.37 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"                                   \00" }>
@.vstr.38 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"                                    \00" }>
@.vstr.39 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"                                     \00" }>
@.vstr.40 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"                                      \00" }>
@.vstr.41 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"                                       \00" }>
@.vstr.42 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"                                        \00" }>
@.vstr.43 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"                                        \00" }>
@.vstr.44 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.45 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.46 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.47 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.48 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.49 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.50 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"write\00" }>
@.vstr.51 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"check\00" }>
@.vstr.52 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"diff\00" }>
@.vstr.53 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.54 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.55 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.56 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.57 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.58 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.59 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.60 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.61 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.62 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @println(i64)

declare i64 @eprintln(i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @fmt_newline_str()

define internal i64 @scat(i64 %0, i64 %1) !dbg !2 {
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

define internal i64 @skip_ws(i64 %0) !dbg !10 {
entry:
  %line = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %line, align 8, !dbg !5
  %i = alloca i64, align 8, !dbg !14
  store i64 0, ptr %i, align 8, !dbg !14, !tbaa !6
    #dbg_declare(ptr %i, !12, !DIExpression(), !15)
  br label %while.cond, !dbg !16

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !16, !tbaa !6
  %line2 = load i64, ptr %line, align 8, !dbg !16, !tbaa !6
  %call = call i64 @len(i64 %line2), !dbg !16
  %lt = icmp slt i64 %i1, %call, !dbg !16
  %lt.i64 = zext i1 %lt to i64, !dbg !16
  %cond = trunc i64 %lt.i64 to i1, !dbg !16
  br i1 %cond, label %while.body, label %while.end, !dbg !16

while.body:                                       ; preds = %while.cond
  %line3 = load i64, ptr %line, align 8, !dbg !16, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !16, !tbaa !6
  %chr = call i64 @byte_at(i64 %line3, i64 %i4), !dbg !16
  %ne = icmp ne i64 %chr, 32, !dbg !16
  %ne.i64 = zext i1 %ne to i64, !dbg !16
  %and.l = trunc i64 %ne.i64 to i1, !dbg !16
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !16

while.end:                                        ; preds = %while.cond
  %i13 = load i64, ptr %i, align 8, !dbg !17, !tbaa !6
  ret i64 %i13, !dbg !17

and.rhs:                                          ; preds = %while.body
  %line5 = load i64, ptr %line, align 8, !dbg !16, !tbaa !6
  %i6 = load i64, ptr %i, align 8, !dbg !16, !tbaa !6
  %chr7 = call i64 @byte_at(i64 %line5, i64 %i6), !dbg !16
  %ne8 = icmp ne i64 %chr7, 9, !dbg !16
  %ne.i649 = zext i1 %ne8 to i64, !dbg !16
  %and.r = trunc i64 %ne.i649 to i1, !dbg !16
  br label %and.merge, !dbg !16

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %ne.i649, %and.rhs ], !dbg !16
  %cond10 = trunc i64 %and to i1, !dbg !16
  br i1 %cond10, label %then, label %else, !dbg !16

then:                                             ; preds = %and.merge
  %i11 = load i64, ptr %i, align 8, !dbg !18, !tbaa !6
  ret i64 %i11, !dbg !18

else:                                             ; preds = %and.merge
  br label %merge, !dbg !18

merge:                                            ; preds = %else
  %i12 = load i64, ptr %i, align 8, !dbg !19, !tbaa !6
  %add = add i64 %i12, 1, !dbg !19
  store i64 %add, ptr %i, align 8, !dbg !19, !tbaa !6
  br label %while.cond, !dbg !19
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define internal i64 @last_nonws(i64 %0) !dbg !20 {
entry:
  %line = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %line, align 8, !dbg !17
  %end = alloca i64, align 8, !dbg !24
  %line1 = load i64, ptr %line, align 8, !dbg !24, !tbaa !6
  %call = call i64 @len(i64 %line1), !dbg !24
  store i64 %call, ptr %end, align 8, !dbg !24, !tbaa !6
    #dbg_declare(ptr %end, !22, !DIExpression(), !25)
  br label %while.cond, !dbg !26

while.cond:                                       ; preds = %merge, %entry
  %end2 = load i64, ptr %end, align 8, !dbg !26, !tbaa !6
  %gt = icmp sgt i64 %end2, 0, !dbg !26
  %gt.i64 = zext i1 %gt to i64, !dbg !26
  %cond = trunc i64 %gt.i64 to i1, !dbg !26
  br i1 %cond, label %while.body, label %while.end, !dbg !26

while.body:                                       ; preds = %while.cond
  %line3 = load i64, ptr %line, align 8, !dbg !27, !tbaa !6
  %end4 = load i64, ptr %end, align 8, !dbg !27, !tbaa !6
  %sub = sub i64 %end4, 1, !dbg !27
  %chr = call i64 @byte_at(i64 %line3, i64 %sub), !dbg !27
  %b = alloca i64, align 8, !dbg !27
  store i64 %chr, ptr %b, align 8, !dbg !27
    #dbg_declare(ptr %b, !23, !DIExpression(), !28)
  %ne = icmp ne i64 %chr, 32, !dbg !27
  %ne.i64 = zext i1 %ne to i64, !dbg !27
  %and.l = trunc i64 %ne.i64 to i1, !dbg !27
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !27

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !29

and.rhs:                                          ; preds = %while.body
  %ne5 = icmp ne i64 %chr, 9, !dbg !27
  %ne.i646 = zext i1 %ne5 to i64, !dbg !27
  %and.r = trunc i64 %ne.i646 to i1, !dbg !27
  br label %and.merge, !dbg !27

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %ne.i646, %and.rhs ], !dbg !27
  %and.l7 = trunc i64 %and to i1, !dbg !27
  br i1 %and.l7, label %and.rhs8, label %and.merge9, !dbg !27

and.rhs8:                                         ; preds = %and.merge
  %ne10 = icmp ne i64 %chr, 13, !dbg !27
  %ne.i6411 = zext i1 %ne10 to i64, !dbg !27
  %and.r12 = trunc i64 %ne.i6411 to i1, !dbg !27
  br label %and.merge9, !dbg !27

and.merge9:                                       ; preds = %and.rhs8, %and.merge
  %and13 = phi i64 [ 0, %and.merge ], [ %ne.i6411, %and.rhs8 ], !dbg !27
  %cond14 = trunc i64 %and13 to i1, !dbg !27
  br i1 %cond14, label %then, label %else, !dbg !27

then:                                             ; preds = %and.merge9
  %end15 = load i64, ptr %end, align 8, !dbg !30, !tbaa !6
  ret i64 %end15, !dbg !30

else:                                             ; preds = %and.merge9
  br label %merge, !dbg !30

merge:                                            ; preds = %else
  %end16 = load i64, ptr %end, align 8, !dbg !31, !tbaa !6
  %sub17 = sub i64 %end16, 1, !dbg !31
  store i64 %sub17, ptr %end, align 8, !dbg !31, !tbaa !6
  br label %while.cond, !dbg !31
}

define internal i64 @is_all_ws(i64 %0) !dbg !32 {
entry:
  %line = alloca i64, align 8, !dbg !29
  store i64 %0, ptr %line, align 8, !dbg !29
  %line1 = load i64, ptr %line, align 8, !dbg !35, !tbaa !6
  %call = call i64 @len(i64 %line1), !dbg !35
  %i = alloca i64, align 8, !dbg !35
  store i64 0, ptr %i, align 8, !dbg !35
  br label %for.cond, !dbg !35

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !35
  %cmp = icmp slt i64 %i2, %call, !dbg !35
  br i1 %cmp, label %for.body, label %for.end, !dbg !35

for.body:                                         ; preds = %for.cond
  %line3 = load i64, ptr %line, align 8, !dbg !36, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !36, !tbaa !6
  %chr = call i64 @byte_at(i64 %line3, i64 %i4), !dbg !36
  %b = alloca i64, align 8, !dbg !36
  store i64 %chr, ptr %b, align 8, !dbg !36
    #dbg_declare(ptr %b, !34, !DIExpression(), !37)
  %ne = icmp ne i64 %chr, 32, !dbg !36
  %ne.i64 = zext i1 %ne to i64, !dbg !36
  %and.l = trunc i64 %ne.i64 to i1, !dbg !36
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !36

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !38
  %i.next = add i64 %i.cur, 1, !dbg !38
  store i64 %i.next, ptr %i, align 8, !dbg !38
  br label %for.cond, !dbg !38

for.end:                                          ; preds = %for.cond
  ret i64 1, !dbg !39

and.rhs:                                          ; preds = %for.body
  %ne5 = icmp ne i64 %chr, 9, !dbg !36
  %ne.i646 = zext i1 %ne5 to i64, !dbg !36
  %and.r = trunc i64 %ne.i646 to i1, !dbg !36
  br label %and.merge, !dbg !36

and.merge:                                        ; preds = %and.rhs, %for.body
  %and = phi i64 [ 0, %for.body ], [ %ne.i646, %and.rhs ], !dbg !36
  %and.l7 = trunc i64 %and to i1, !dbg !36
  br i1 %and.l7, label %and.rhs8, label %and.merge9, !dbg !36

and.rhs8:                                         ; preds = %and.merge
  %ne10 = icmp ne i64 %chr, 13, !dbg !36
  %ne.i6411 = zext i1 %ne10 to i64, !dbg !36
  %and.r12 = trunc i64 %ne.i6411 to i1, !dbg !36
  br label %and.merge9, !dbg !36

and.merge9:                                       ; preds = %and.rhs8, %and.merge
  %and13 = phi i64 [ 0, %and.merge ], [ %ne.i6411, %and.rhs8 ], !dbg !36
  %and.l14 = trunc i64 %and13 to i1, !dbg !36
  br i1 %and.l14, label %and.rhs15, label %and.merge16, !dbg !36

and.rhs15:                                        ; preds = %and.merge9
  %ne17 = icmp ne i64 %chr, 10, !dbg !36
  %ne.i6418 = zext i1 %ne17 to i64, !dbg !36
  %and.r19 = trunc i64 %ne.i6418 to i1, !dbg !36
  br label %and.merge16, !dbg !36

and.merge16:                                      ; preds = %and.rhs15, %and.merge9
  %and20 = phi i64 [ 0, %and.merge9 ], [ %ne.i6418, %and.rhs15 ], !dbg !36
  %cond = trunc i64 %and20 to i1, !dbg !36
  br i1 %cond, label %then, label %else, !dbg !36

then:                                             ; preds = %and.merge16
  ret i64 0, !dbg !38

else:                                             ; preds = %and.merge16
  br label %merge, !dbg !38

merge:                                            ; preds = %else
  br label %for.inc, !dbg !38
}

define i64 @FormatResult.__field_get_output(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !39
  %output = load i64, ptr %f.ptr, align 8, !dbg !39
  ret i64 %output, !dbg !39
}

define i64 @FormatResult.__field_set_output(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !39
  store i64 %1, ptr %f.ptr, align 8, !dbg !39
  ret i64 0, !dbg !39
}

define i64 @FormatResult.__field_get_changed(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !39
  %changed = load i64, ptr %f.ptr, align 8, !dbg !39
  ret i64 %changed, !dbg !39
}

define i64 @FormatResult.__field_set_changed(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !39
  store i64 %1, ptr %f.ptr, align 8, !dbg !39
  ret i64 0, !dbg !39
}

define i64 @FormatResult.__field_get_lines_changed(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !39
  %lines_changed = load i64, ptr %f.ptr, align 8, !dbg !39
  ret i64 %lines_changed, !dbg !39
}

define i64 @FormatResult.__field_set_lines_changed(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !39
  store i64 %1, ptr %f.ptr, align 8, !dbg !39
  ret i64 0, !dbg !39
}

define i64 @FormatResult.__field_get_error_message(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !39
  %error_message = load i64, ptr %f.ptr, align 8, !dbg !39
  ret i64 %error_message, !dbg !39
}

define i64 @FormatResult.__field_set_error_message(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !39
  store i64 %1, ptr %f.ptr, align 8, !dbg !39
  ret i64 0, !dbg !39
}

define i64 @FormatterState.__field_get_indent_level(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !39
  %indent_level = load i64, ptr %f.ptr, align 8, !dbg !39
  ret i64 %indent_level, !dbg !39
}

define i64 @FormatterState.__field_set_indent_level(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !39
  store i64 %1, ptr %f.ptr, align 8, !dbg !39
  ret i64 0, !dbg !39
}

define i64 @FormatterState.__field_get_in_block_comment(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !39
  %in_block_comment = load i64, ptr %f.ptr, align 8, !dbg !39
  ret i64 %in_block_comment, !dbg !39
}

define i64 @FormatterState.__field_set_in_block_comment(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !39
  store i64 %1, ptr %f.ptr, align 8, !dbg !39
  ret i64 0, !dbg !39
}

define i64 @FormatterState.__field_get_comment_depth(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !39
  %comment_depth = load i64, ptr %f.ptr, align 8, !dbg !39
  ret i64 %comment_depth, !dbg !39
}

define i64 @FormatterState.__field_set_comment_depth(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !39
  store i64 %1, ptr %f.ptr, align 8, !dbg !39
  ret i64 0, !dbg !39
}

define i64 @FormatterState.__field_get_in_string(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !39
  %in_string = load i64, ptr %f.ptr, align 8, !dbg !39
  ret i64 %in_string, !dbg !39
}

define i64 @FormatterState.__field_set_in_string(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !39
  store i64 %1, ptr %f.ptr, align 8, !dbg !39
  ret i64 0, !dbg !39
}

define i64 @FormatterState.__field_get_in_raw_string(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !39
  %in_raw_string = load i64, ptr %f.ptr, align 8, !dbg !39
  ret i64 %in_raw_string, !dbg !39
}

define i64 @FormatterState.__field_set_in_raw_string(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !39
  store i64 %1, ptr %f.ptr, align 8, !dbg !39
  ret i64 0, !dbg !39
}

define i64 @FormatterState.__field_get_in_triple_string(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !39
  %in_triple_string = load i64, ptr %f.ptr, align 8, !dbg !39
  ret i64 %in_triple_string, !dbg !39
}

define i64 @FormatterState.__field_set_in_triple_string(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !39
  store i64 %1, ptr %f.ptr, align 8, !dbg !39
  ret i64 0, !dbg !39
}

define i64 @FormatterState.__field_get_prev_was_blank(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !39
  %prev_was_blank = load i64, ptr %f.ptr, align 8, !dbg !39
  ret i64 %prev_was_blank, !dbg !39
}

define i64 @FormatterState.__field_set_prev_was_blank(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !39
  store i64 %1, ptr %f.ptr, align 8, !dbg !39
  ret i64 0, !dbg !39
}

define i64 @FormatterState.__field_get_import_block_start(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !39
  %import_block_start = load i64, ptr %f.ptr, align 8, !dbg !39
  ret i64 %import_block_start, !dbg !39
}

define i64 @FormatterState.__field_set_import_block_start(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !39
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !39
  store i64 %1, ptr %f.ptr, align 8, !dbg !39
  ret i64 0, !dbg !39
}

define i64 @FormatMode.FmtWrite() {
entry:
  ret i64 0, !dbg !39
}

define i64 @FormatMode.FmtCheck() {
entry:
  ret i64 1, !dbg !39
}

define i64 @FormatMode.FmtDiff() {
entry:
  ret i64 2, !dbg !39
}

define i64 @new_formatter_state() !dbg !40 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !41
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !41
  store i64 0, ptr %field, align 8, !dbg !41
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !41
  store i64 0, ptr %field1, align 8, !dbg !41
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !41
  store i64 0, ptr %field2, align 8, !dbg !41
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !41
  store i64 0, ptr %field3, align 8, !dbg !41
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !41
  store i64 0, ptr %field4, align 8, !dbg !41
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !41
  store i64 0, ptr %field5, align 8, !dbg !41
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !41
  store i64 0, ptr %field6, align 8, !dbg !41
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !41
  store i64 -1, ptr %field7, align 8, !dbg !41
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !41
  ret i64 %struct.i64, !dbg !41
}

declare noalias ptr @malloc(i32)

define i64 @new_format_result() !dbg !42 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !43
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !43
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !43
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !43
  store i64 0, ptr %field1, align 8, !dbg !43
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !43
  store i64 0, ptr %field2, align 8, !dbg !43
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !43
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field3, align 8, !dbg !43
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !43
  ret i64 %struct.i64, !dbg !43
}

define internal i64 @build_indent(i64 %0, i64 %1) !dbg !44 {
entry:
  %level = alloca i64, align 8, !dbg !43
  store i64 %0, ptr %level, align 8, !dbg !43
  %width = alloca i64, align 8, !dbg !43
  store i64 %1, ptr %width, align 8, !dbg !43
  %level1 = load i64, ptr %level, align 8, !dbg !47, !tbaa !6
  %width2 = load i64, ptr %width, align 8, !dbg !47, !tbaa !6
  %mul = mul i64 %level1, %width2, !dbg !47
  %total = alloca i64, align 8, !dbg !47
  store i64 %mul, ptr %total, align 8, !dbg !47
    #dbg_declare(ptr %total, !46, !DIExpression(), !48)
  %le = icmp sle i64 %mul, 0, !dbg !47
  %le.i64 = zext i1 %le to i64, !dbg !47
  %cond = trunc i64 %le.i64 to i1, !dbg !47
  br i1 %cond, label %then, label %else, !dbg !47

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !49

else:                                             ; preds = %entry
  br label %merge, !dbg !49

merge:                                            ; preds = %else
  %eq = icmp eq i64 %mul, 1, !dbg !49
  %eq.i64 = zext i1 %eq to i64, !dbg !49
  %cond3 = trunc i64 %eq.i64 to i1, !dbg !49
  br i1 %cond3, label %then4, label %else5, !dbg !49

then4:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !50

else5:                                            ; preds = %merge
  br label %merge6, !dbg !50

merge6:                                           ; preds = %else5
  %eq7 = icmp eq i64 %mul, 2, !dbg !50
  %eq.i648 = zext i1 %eq7 to i64, !dbg !50
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !50
  br i1 %cond9, label %then10, label %else11, !dbg !50

then10:                                           ; preds = %merge6
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !51

else11:                                           ; preds = %merge6
  br label %merge12, !dbg !51

merge12:                                          ; preds = %else11
  %eq13 = icmp eq i64 %mul, 3, !dbg !51
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !51
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !51
  br i1 %cond15, label %then16, label %else17, !dbg !51

then16:                                           ; preds = %merge12
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !52

else17:                                           ; preds = %merge12
  br label %merge18, !dbg !52

merge18:                                          ; preds = %else17
  %eq19 = icmp eq i64 %mul, 4, !dbg !52
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !52
  %cond21 = trunc i64 %eq.i6420 to i1, !dbg !52
  br i1 %cond21, label %then22, label %else23, !dbg !52

then22:                                           ; preds = %merge18
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !53

else23:                                           ; preds = %merge18
  br label %merge24, !dbg !53

merge24:                                          ; preds = %else23
  %eq25 = icmp eq i64 %mul, 5, !dbg !53
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !53
  %cond27 = trunc i64 %eq.i6426 to i1, !dbg !53
  br i1 %cond27, label %then28, label %else29, !dbg !53

then28:                                           ; preds = %merge24
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !54

else29:                                           ; preds = %merge24
  br label %merge30, !dbg !54

merge30:                                          ; preds = %else29
  %eq31 = icmp eq i64 %mul, 6, !dbg !54
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !54
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !54
  br i1 %cond33, label %then34, label %else35, !dbg !54

then34:                                           ; preds = %merge30
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !55

else35:                                           ; preds = %merge30
  br label %merge36, !dbg !55

merge36:                                          ; preds = %else35
  %eq37 = icmp eq i64 %mul, 7, !dbg !55
  %eq.i6438 = zext i1 %eq37 to i64, !dbg !55
  %cond39 = trunc i64 %eq.i6438 to i1, !dbg !55
  br i1 %cond39, label %then40, label %else41, !dbg !55

then40:                                           ; preds = %merge36
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !56

else41:                                           ; preds = %merge36
  br label %merge42, !dbg !56

merge42:                                          ; preds = %else41
  %eq43 = icmp eq i64 %mul, 8, !dbg !56
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !56
  %cond45 = trunc i64 %eq.i6444 to i1, !dbg !56
  br i1 %cond45, label %then46, label %else47, !dbg !56

then46:                                           ; preds = %merge42
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !57

else47:                                           ; preds = %merge42
  br label %merge48, !dbg !57

merge48:                                          ; preds = %else47
  %eq49 = icmp eq i64 %mul, 9, !dbg !57
  %eq.i6450 = zext i1 %eq49 to i64, !dbg !57
  %cond51 = trunc i64 %eq.i6450 to i1, !dbg !57
  br i1 %cond51, label %then52, label %else53, !dbg !57

then52:                                           ; preds = %merge48
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !58

else53:                                           ; preds = %merge48
  br label %merge54, !dbg !58

merge54:                                          ; preds = %else53
  %eq55 = icmp eq i64 %mul, 10, !dbg !58
  %eq.i6456 = zext i1 %eq55 to i64, !dbg !58
  %cond57 = trunc i64 %eq.i6456 to i1, !dbg !58
  br i1 %cond57, label %then58, label %else59, !dbg !58

then58:                                           ; preds = %merge54
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !59

else59:                                           ; preds = %merge54
  br label %merge60, !dbg !59

merge60:                                          ; preds = %else59
  %eq61 = icmp eq i64 %mul, 11, !dbg !59
  %eq.i6462 = zext i1 %eq61 to i64, !dbg !59
  %cond63 = trunc i64 %eq.i6462 to i1, !dbg !59
  br i1 %cond63, label %then64, label %else65, !dbg !59

then64:                                           ; preds = %merge60
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !60

else65:                                           ; preds = %merge60
  br label %merge66, !dbg !60

merge66:                                          ; preds = %else65
  %eq67 = icmp eq i64 %mul, 12, !dbg !60
  %eq.i6468 = zext i1 %eq67 to i64, !dbg !60
  %cond69 = trunc i64 %eq.i6468 to i1, !dbg !60
  br i1 %cond69, label %then70, label %else71, !dbg !60

then70:                                           ; preds = %merge66
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !61

else71:                                           ; preds = %merge66
  br label %merge72, !dbg !61

merge72:                                          ; preds = %else71
  %eq73 = icmp eq i64 %mul, 13, !dbg !61
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !61
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !61
  br i1 %cond75, label %then76, label %else77, !dbg !61

then76:                                           ; preds = %merge72
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !62

else77:                                           ; preds = %merge72
  br label %merge78, !dbg !62

merge78:                                          ; preds = %else77
  %eq79 = icmp eq i64 %mul, 14, !dbg !62
  %eq.i6480 = zext i1 %eq79 to i64, !dbg !62
  %cond81 = trunc i64 %eq.i6480 to i1, !dbg !62
  br i1 %cond81, label %then82, label %else83, !dbg !62

then82:                                           ; preds = %merge78
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !63

else83:                                           ; preds = %merge78
  br label %merge84, !dbg !63

merge84:                                          ; preds = %else83
  %eq85 = icmp eq i64 %mul, 15, !dbg !63
  %eq.i6486 = zext i1 %eq85 to i64, !dbg !63
  %cond87 = trunc i64 %eq.i6486 to i1, !dbg !63
  br i1 %cond87, label %then88, label %else89, !dbg !63

then88:                                           ; preds = %merge84
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !64

else89:                                           ; preds = %merge84
  br label %merge90, !dbg !64

merge90:                                          ; preds = %else89
  %eq91 = icmp eq i64 %mul, 16, !dbg !64
  %eq.i6492 = zext i1 %eq91 to i64, !dbg !64
  %cond93 = trunc i64 %eq.i6492 to i1, !dbg !64
  br i1 %cond93, label %then94, label %else95, !dbg !64

then94:                                           ; preds = %merge90
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !65

else95:                                           ; preds = %merge90
  br label %merge96, !dbg !65

merge96:                                          ; preds = %else95
  %eq97 = icmp eq i64 %mul, 17, !dbg !65
  %eq.i6498 = zext i1 %eq97 to i64, !dbg !65
  %cond99 = trunc i64 %eq.i6498 to i1, !dbg !65
  br i1 %cond99, label %then100, label %else101, !dbg !65

then100:                                          ; preds = %merge96
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !66

else101:                                          ; preds = %merge96
  br label %merge102, !dbg !66

merge102:                                         ; preds = %else101
  %eq103 = icmp eq i64 %mul, 18, !dbg !66
  %eq.i64104 = zext i1 %eq103 to i64, !dbg !66
  %cond105 = trunc i64 %eq.i64104 to i1, !dbg !66
  br i1 %cond105, label %then106, label %else107, !dbg !66

then106:                                          ; preds = %merge102
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), !dbg !67

else107:                                          ; preds = %merge102
  br label %merge108, !dbg !67

merge108:                                         ; preds = %else107
  %eq109 = icmp eq i64 %mul, 19, !dbg !67
  %eq.i64110 = zext i1 %eq109 to i64, !dbg !67
  %cond111 = trunc i64 %eq.i64110 to i1, !dbg !67
  br i1 %cond111, label %then112, label %else113, !dbg !67

then112:                                          ; preds = %merge108
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !68

else113:                                          ; preds = %merge108
  br label %merge114, !dbg !68

merge114:                                         ; preds = %else113
  %eq115 = icmp eq i64 %mul, 20, !dbg !68
  %eq.i64116 = zext i1 %eq115 to i64, !dbg !68
  %cond117 = trunc i64 %eq.i64116 to i1, !dbg !68
  br i1 %cond117, label %then118, label %else119, !dbg !68

then118:                                          ; preds = %merge114
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), !dbg !69

else119:                                          ; preds = %merge114
  br label %merge120, !dbg !69

merge120:                                         ; preds = %else119
  %eq121 = icmp eq i64 %mul, 21, !dbg !69
  %eq.i64122 = zext i1 %eq121 to i64, !dbg !69
  %cond123 = trunc i64 %eq.i64122 to i1, !dbg !69
  br i1 %cond123, label %then124, label %else125, !dbg !69

then124:                                          ; preds = %merge120
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), !dbg !70

else125:                                          ; preds = %merge120
  br label %merge126, !dbg !70

merge126:                                         ; preds = %else125
  %eq127 = icmp eq i64 %mul, 22, !dbg !70
  %eq.i64128 = zext i1 %eq127 to i64, !dbg !70
  %cond129 = trunc i64 %eq.i64128 to i1, !dbg !70
  br i1 %cond129, label %then130, label %else131, !dbg !70

then130:                                          ; preds = %merge126
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), !dbg !71

else131:                                          ; preds = %merge126
  br label %merge132, !dbg !71

merge132:                                         ; preds = %else131
  %eq133 = icmp eq i64 %mul, 23, !dbg !71
  %eq.i64134 = zext i1 %eq133 to i64, !dbg !71
  %cond135 = trunc i64 %eq.i64134 to i1, !dbg !71
  br i1 %cond135, label %then136, label %else137, !dbg !71

then136:                                          ; preds = %merge132
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), !dbg !72

else137:                                          ; preds = %merge132
  br label %merge138, !dbg !72

merge138:                                         ; preds = %else137
  %eq139 = icmp eq i64 %mul, 24, !dbg !72
  %eq.i64140 = zext i1 %eq139 to i64, !dbg !72
  %cond141 = trunc i64 %eq.i64140 to i1, !dbg !72
  br i1 %cond141, label %then142, label %else143, !dbg !72

then142:                                          ; preds = %merge138
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), !dbg !73

else143:                                          ; preds = %merge138
  br label %merge144, !dbg !73

merge144:                                         ; preds = %else143
  %eq145 = icmp eq i64 %mul, 25, !dbg !73
  %eq.i64146 = zext i1 %eq145 to i64, !dbg !73
  %cond147 = trunc i64 %eq.i64146 to i1, !dbg !73
  br i1 %cond147, label %then148, label %else149, !dbg !73

then148:                                          ; preds = %merge144
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), !dbg !74

else149:                                          ; preds = %merge144
  br label %merge150, !dbg !74

merge150:                                         ; preds = %else149
  %eq151 = icmp eq i64 %mul, 26, !dbg !74
  %eq.i64152 = zext i1 %eq151 to i64, !dbg !74
  %cond153 = trunc i64 %eq.i64152 to i1, !dbg !74
  br i1 %cond153, label %then154, label %else155, !dbg !74

then154:                                          ; preds = %merge150
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), !dbg !75

else155:                                          ; preds = %merge150
  br label %merge156, !dbg !75

merge156:                                         ; preds = %else155
  %eq157 = icmp eq i64 %mul, 27, !dbg !75
  %eq.i64158 = zext i1 %eq157 to i64, !dbg !75
  %cond159 = trunc i64 %eq.i64158 to i1, !dbg !75
  br i1 %cond159, label %then160, label %else161, !dbg !75

then160:                                          ; preds = %merge156
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), !dbg !76

else161:                                          ; preds = %merge156
  br label %merge162, !dbg !76

merge162:                                         ; preds = %else161
  %eq163 = icmp eq i64 %mul, 28, !dbg !76
  %eq.i64164 = zext i1 %eq163 to i64, !dbg !76
  %cond165 = trunc i64 %eq.i64164 to i1, !dbg !76
  br i1 %cond165, label %then166, label %else167, !dbg !76

then166:                                          ; preds = %merge162
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), !dbg !77

else167:                                          ; preds = %merge162
  br label %merge168, !dbg !77

merge168:                                         ; preds = %else167
  %eq169 = icmp eq i64 %mul, 29, !dbg !77
  %eq.i64170 = zext i1 %eq169 to i64, !dbg !77
  %cond171 = trunc i64 %eq.i64170 to i1, !dbg !77
  br i1 %cond171, label %then172, label %else173, !dbg !77

then172:                                          ; preds = %merge168
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), !dbg !78

else173:                                          ; preds = %merge168
  br label %merge174, !dbg !78

merge174:                                         ; preds = %else173
  %eq175 = icmp eq i64 %mul, 30, !dbg !78
  %eq.i64176 = zext i1 %eq175 to i64, !dbg !78
  %cond177 = trunc i64 %eq.i64176 to i1, !dbg !78
  br i1 %cond177, label %then178, label %else179, !dbg !78

then178:                                          ; preds = %merge174
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), !dbg !79

else179:                                          ; preds = %merge174
  br label %merge180, !dbg !79

merge180:                                         ; preds = %else179
  %eq181 = icmp eq i64 %mul, 31, !dbg !79
  %eq.i64182 = zext i1 %eq181 to i64, !dbg !79
  %cond183 = trunc i64 %eq.i64182 to i1, !dbg !79
  br i1 %cond183, label %then184, label %else185, !dbg !79

then184:                                          ; preds = %merge180
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), !dbg !80

else185:                                          ; preds = %merge180
  br label %merge186, !dbg !80

merge186:                                         ; preds = %else185
  %eq187 = icmp eq i64 %mul, 32, !dbg !80
  %eq.i64188 = zext i1 %eq187 to i64, !dbg !80
  %cond189 = trunc i64 %eq.i64188 to i1, !dbg !80
  br i1 %cond189, label %then190, label %else191, !dbg !80

then190:                                          ; preds = %merge186
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), !dbg !81

else191:                                          ; preds = %merge186
  br label %merge192, !dbg !81

merge192:                                         ; preds = %else191
  %eq193 = icmp eq i64 %mul, 33, !dbg !81
  %eq.i64194 = zext i1 %eq193 to i64, !dbg !81
  %cond195 = trunc i64 %eq.i64194 to i1, !dbg !81
  br i1 %cond195, label %then196, label %else197, !dbg !81

then196:                                          ; preds = %merge192
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), !dbg !82

else197:                                          ; preds = %merge192
  br label %merge198, !dbg !82

merge198:                                         ; preds = %else197
  %eq199 = icmp eq i64 %mul, 34, !dbg !82
  %eq.i64200 = zext i1 %eq199 to i64, !dbg !82
  %cond201 = trunc i64 %eq.i64200 to i1, !dbg !82
  br i1 %cond201, label %then202, label %else203, !dbg !82

then202:                                          ; preds = %merge198
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), !dbg !83

else203:                                          ; preds = %merge198
  br label %merge204, !dbg !83

merge204:                                         ; preds = %else203
  %eq205 = icmp eq i64 %mul, 35, !dbg !83
  %eq.i64206 = zext i1 %eq205 to i64, !dbg !83
  %cond207 = trunc i64 %eq.i64206 to i1, !dbg !83
  br i1 %cond207, label %then208, label %else209, !dbg !83

then208:                                          ; preds = %merge204
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), !dbg !84

else209:                                          ; preds = %merge204
  br label %merge210, !dbg !84

merge210:                                         ; preds = %else209
  %eq211 = icmp eq i64 %mul, 36, !dbg !84
  %eq.i64212 = zext i1 %eq211 to i64, !dbg !84
  %cond213 = trunc i64 %eq.i64212 to i1, !dbg !84
  br i1 %cond213, label %then214, label %else215, !dbg !84

then214:                                          ; preds = %merge210
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), !dbg !85

else215:                                          ; preds = %merge210
  br label %merge216, !dbg !85

merge216:                                         ; preds = %else215
  %eq217 = icmp eq i64 %mul, 37, !dbg !85
  %eq.i64218 = zext i1 %eq217 to i64, !dbg !85
  %cond219 = trunc i64 %eq.i64218 to i1, !dbg !85
  br i1 %cond219, label %then220, label %else221, !dbg !85

then220:                                          ; preds = %merge216
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), !dbg !86

else221:                                          ; preds = %merge216
  br label %merge222, !dbg !86

merge222:                                         ; preds = %else221
  %eq223 = icmp eq i64 %mul, 38, !dbg !86
  %eq.i64224 = zext i1 %eq223 to i64, !dbg !86
  %cond225 = trunc i64 %eq.i64224 to i1, !dbg !86
  br i1 %cond225, label %then226, label %else227, !dbg !86

then226:                                          ; preds = %merge222
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), !dbg !87

else227:                                          ; preds = %merge222
  br label %merge228, !dbg !87

merge228:                                         ; preds = %else227
  %eq229 = icmp eq i64 %mul, 39, !dbg !87
  %eq.i64230 = zext i1 %eq229 to i64, !dbg !87
  %cond231 = trunc i64 %eq.i64230 to i1, !dbg !87
  br i1 %cond231, label %then232, label %else233, !dbg !87

then232:                                          ; preds = %merge228
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), !dbg !88

else233:                                          ; preds = %merge228
  br label %merge234, !dbg !88

merge234:                                         ; preds = %else233
  %eq235 = icmp eq i64 %mul, 40, !dbg !88
  %eq.i64236 = zext i1 %eq235 to i64, !dbg !88
  %cond237 = trunc i64 %eq.i64236 to i1, !dbg !88
  br i1 %cond237, label %then238, label %else239, !dbg !88

then238:                                          ; preds = %merge234
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), !dbg !89

else239:                                          ; preds = %merge234
  br label %merge240, !dbg !89

merge240:                                         ; preds = %else239
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), !dbg !90
}

define internal i64 @trim_trailing(i64 %0) !dbg !91 {
entry:
  %line = alloca i64, align 8, !dbg !90
  store i64 %0, ptr %line, align 8, !dbg !90
  %line1 = load i64, ptr %line, align 8, !dbg !94, !tbaa !6
  %call = call i64 @last_nonws(i64 %line1), !dbg !94
  %end = alloca i64, align 8, !dbg !94
  store i64 %call, ptr %end, align 8, !dbg !94
    #dbg_declare(ptr %end, !93, !DIExpression(), !95)
  %eq = icmp eq i64 %call, 0, !dbg !94
  %eq.i64 = zext i1 %eq to i64, !dbg !94
  %cond = trunc i64 %eq.i64 to i1, !dbg !94
  br i1 %cond, label %then, label %else, !dbg !94

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), !dbg !96

else:                                             ; preds = %entry
  br label %merge, !dbg !96

merge:                                            ; preds = %else
  %line2 = load i64, ptr %line, align 8, !dbg !96, !tbaa !6
  %call3 = call i64 @len(i64 %line2), !dbg !96
  %eq4 = icmp eq i64 %call, %call3, !dbg !96
  %eq.i645 = zext i1 %eq4 to i64, !dbg !96
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !96
  br i1 %cond6, label %then7, label %else8, !dbg !96

then7:                                            ; preds = %merge
  %line10 = load i64, ptr %line, align 8, !dbg !97, !tbaa !6
  ret i64 %line10, !dbg !97

else8:                                            ; preds = %merge
  br label %merge9, !dbg !97

merge9:                                           ; preds = %else8
  %line11 = load i64, ptr %line, align 8, !dbg !98, !tbaa !6
  %call12 = call i64 @slice(i64 %line11, i64 0, i64 %call), !dbg !98
  ret i64 %call12, !dbg !98
}

declare i64 @slice(i64, i64, i64)

define internal i64 @line_opens_block(i64 %0) !dbg !99 {
entry:
  %line = alloca i64, align 8, !dbg !98
  store i64 %0, ptr %line, align 8, !dbg !98
  %eff = alloca i64, align 8, !dbg !107
  %line1 = load i64, ptr %line, align 8, !dbg !107, !tbaa !6
  %call = call i64 @len(i64 %line1), !dbg !107
  store i64 %call, ptr %eff, align 8, !dbg !107, !tbaa !6
    #dbg_declare(ptr %eff, !101, !DIExpression(), !108)
  %j = alloca i64, align 8, !dbg !109
  store i64 0, ptr %j, align 8, !dbg !109, !tbaa !6
    #dbg_declare(ptr %j, !102, !DIExpression(), !110)
  %qs = alloca i64, align 8, !dbg !111
  store i64 0, ptr %qs, align 8, !dbg !111, !tbaa !6
    #dbg_declare(ptr %qs, !103, !DIExpression(), !112)
  br label %while.cond, !dbg !113

while.cond:                                       ; preds = %merge, %entry
  %j2 = load i64, ptr %j, align 8, !dbg !113, !tbaa !6
  %add = add i64 %j2, 1, !dbg !113
  %eff3 = load i64, ptr %eff, align 8, !dbg !113, !tbaa !6
  %lt = icmp slt i64 %add, %eff3, !dbg !113
  %lt.i64 = zext i1 %lt to i64, !dbg !113
  %cond = trunc i64 %lt.i64 to i1, !dbg !113
  br i1 %cond, label %while.body, label %while.end, !dbg !113

while.body:                                       ; preds = %while.cond
  %line4 = load i64, ptr %line, align 8, !dbg !114, !tbaa !6
  %j5 = load i64, ptr %j, align 8, !dbg !114, !tbaa !6
  %chr = call i64 @byte_at(i64 %line4, i64 %j5), !dbg !114
  %c = alloca i64, align 8, !dbg !114
  store i64 %chr, ptr %c, align 8, !dbg !114
    #dbg_declare(ptr %c, !104, !DIExpression(), !115)
  %qs6 = load i64, ptr %qs, align 8, !dbg !114, !tbaa !6
  %and.l = trunc i64 %qs6 to i1, !dbg !114
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !114

while.end:                                        ; preds = %while.cond
  %line65 = load i64, ptr %line, align 8, !dbg !116, !tbaa !6
  %eff66 = load i64, ptr %eff, align 8, !dbg !116, !tbaa !6
  %call67 = call i64 @slice(i64 %line65, i64 0, i64 %eff66), !dbg !116
  %call68 = call i64 @last_nonws(i64 %call67), !dbg !116
  %end = alloca i64, align 8, !dbg !116
  store i64 %call68, ptr %end, align 8, !dbg !116
    #dbg_declare(ptr %end, !105, !DIExpression(), !117)
  %eq69 = icmp eq i64 %call68, 0, !dbg !116
  %eq.i6470 = zext i1 %eq69 to i64, !dbg !116
  %cond71 = trunc i64 %eq.i6470 to i1, !dbg !116
  br i1 %cond71, label %then72, label %else73, !dbg !116

and.rhs:                                          ; preds = %while.body
  %eq = icmp eq i64 %chr, 92, !dbg !114
  %eq.i64 = zext i1 %eq to i64, !dbg !114
  %and.r = trunc i64 %eq.i64 to i1, !dbg !114
  br label %and.merge, !dbg !114

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %eq.i64, %and.rhs ], !dbg !114
  %cond7 = trunc i64 %and to i1, !dbg !114
  br i1 %cond7, label %then, label %else, !dbg !114

then:                                             ; preds = %and.merge
  %j8 = load i64, ptr %j, align 8, !dbg !118, !tbaa !6
  %add9 = add i64 %j8, 1, !dbg !118
  store i64 %add9, ptr %j, align 8, !dbg !118, !tbaa !6
  br label %merge, !dbg !118

else:                                             ; preds = %and.merge
  %qs10 = load i64, ptr %qs, align 8, !dbg !118, !tbaa !6
  %and.l11 = trunc i64 %qs10 to i1, !dbg !118
  br i1 %and.l11, label %and.rhs12, label %and.merge13, !dbg !118

merge:                                            ; preds = %merge21, %then
  %ifval62 = phi i64 [ %add9, %then ], [ %ifval61, %merge21 ], !dbg !119
  %j63 = load i64, ptr %j, align 8, !dbg !120, !tbaa !6
  %add64 = add i64 %j63, 1, !dbg !120
  store i64 %add64, ptr %j, align 8, !dbg !120, !tbaa !6
  br label %while.cond, !dbg !120

and.rhs12:                                        ; preds = %else
  %eq14 = icmp eq i64 %chr, 34, !dbg !118
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !118
  %and.r16 = trunc i64 %eq.i6415 to i1, !dbg !118
  br label %and.merge13, !dbg !118

and.merge13:                                      ; preds = %and.rhs12, %else
  %and17 = phi i64 [ 0, %else ], [ %eq.i6415, %and.rhs12 ], !dbg !118
  %cond18 = trunc i64 %and17 to i1, !dbg !118
  br i1 %cond18, label %then19, label %else20, !dbg !118

then19:                                           ; preds = %and.merge13
  store i64 0, ptr %qs, align 8, !dbg !121, !tbaa !6
  br label %merge21, !dbg !121

else20:                                           ; preds = %and.merge13
  %qs22 = load i64, ptr %qs, align 8, !dbg !121, !tbaa !6
  %not.cmp = icmp eq i64 %qs22, 0, !dbg !121
  %not = zext i1 %not.cmp to i64, !dbg !121
  %and.l23 = trunc i64 %not to i1, !dbg !121
  br i1 %and.l23, label %and.rhs24, label %and.merge25, !dbg !121

merge21:                                          ; preds = %merge33, %then19
  %ifval61 = phi i64 [ 0, %then19 ], [ %ifval60, %merge33 ], !dbg !119
  br label %merge, !dbg !119

and.rhs24:                                        ; preds = %else20
  %eq26 = icmp eq i64 %chr, 34, !dbg !121
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !121
  %and.r28 = trunc i64 %eq.i6427 to i1, !dbg !121
  br label %and.merge25, !dbg !121

and.merge25:                                      ; preds = %and.rhs24, %else20
  %and29 = phi i64 [ 0, %else20 ], [ %eq.i6427, %and.rhs24 ], !dbg !121
  %cond30 = trunc i64 %and29 to i1, !dbg !121
  br i1 %cond30, label %then31, label %else32, !dbg !121

then31:                                           ; preds = %and.merge25
  store i64 1, ptr %qs, align 8, !dbg !122, !tbaa !6
  br label %merge33, !dbg !122

else32:                                           ; preds = %and.merge25
  %qs34 = load i64, ptr %qs, align 8, !dbg !122, !tbaa !6
  %not.cmp35 = icmp eq i64 %qs34, 0, !dbg !122
  %not36 = zext i1 %not.cmp35 to i64, !dbg !122
  %and.l37 = trunc i64 %not36 to i1, !dbg !122
  br i1 %and.l37, label %and.rhs38, label %and.merge39, !dbg !122

merge33:                                          ; preds = %merge58, %then31
  %ifval60 = phi i64 [ 1, %then31 ], [ %ifval, %merge58 ], !dbg !119
  br label %merge21, !dbg !119

and.rhs38:                                        ; preds = %else32
  %eq40 = icmp eq i64 %chr, 47, !dbg !122
  %eq.i6441 = zext i1 %eq40 to i64, !dbg !122
  %and.r42 = trunc i64 %eq.i6441 to i1, !dbg !122
  br label %and.merge39, !dbg !122

and.merge39:                                      ; preds = %and.rhs38, %else32
  %and43 = phi i64 [ 0, %else32 ], [ %eq.i6441, %and.rhs38 ], !dbg !122
  %and.l44 = trunc i64 %and43 to i1, !dbg !122
  br i1 %and.l44, label %and.rhs45, label %and.merge46, !dbg !122

and.rhs45:                                        ; preds = %and.merge39
  %line47 = load i64, ptr %line, align 8, !dbg !122, !tbaa !6
  %j48 = load i64, ptr %j, align 8, !dbg !122, !tbaa !6
  %add49 = add i64 %j48, 1, !dbg !122
  %chr50 = call i64 @byte_at(i64 %line47, i64 %add49), !dbg !122
  %eq51 = icmp eq i64 %chr50, 47, !dbg !122
  %eq.i6452 = zext i1 %eq51 to i64, !dbg !122
  %and.r53 = trunc i64 %eq.i6452 to i1, !dbg !122
  br label %and.merge46, !dbg !122

and.merge46:                                      ; preds = %and.rhs45, %and.merge39
  %and54 = phi i64 [ 0, %and.merge39 ], [ %eq.i6452, %and.rhs45 ], !dbg !122
  %cond55 = trunc i64 %and54 to i1, !dbg !122
  br i1 %cond55, label %then56, label %else57, !dbg !122

then56:                                           ; preds = %and.merge46
  %j59 = load i64, ptr %j, align 8, !dbg !119, !tbaa !6
  store i64 %j59, ptr %eff, align 8, !dbg !119, !tbaa !6
  br label %merge58, !dbg !119

else57:                                           ; preds = %and.merge46
  br label %merge58, !dbg !119

merge58:                                          ; preds = %else57, %then56
  %ifval = phi i64 [ %j59, %then56 ], [ 0, %else57 ], !dbg !119
  br label %merge33, !dbg !119

then72:                                           ; preds = %while.end
  ret i64 0, !dbg !123

else73:                                           ; preds = %while.end
  br label %merge74, !dbg !123

merge74:                                          ; preds = %else73
  %line75 = load i64, ptr %line, align 8, !dbg !124, !tbaa !6
  %sub = sub i64 %call68, 1, !dbg !124
  %chr76 = call i64 @byte_at(i64 %line75, i64 %sub), !dbg !124
  %b = alloca i64, align 8, !dbg !124
  store i64 %chr76, ptr %b, align 8, !dbg !124
    #dbg_declare(ptr %b, !106, !DIExpression(), !125)
  %eq77 = icmp eq i64 %chr76, 123, !dbg !124
  %eq.i6478 = zext i1 %eq77 to i64, !dbg !124
  %or.l = trunc i64 %eq.i6478 to i1, !dbg !124
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !124

or.rhs:                                           ; preds = %merge74
  %eq79 = icmp eq i64 %chr76, 40, !dbg !124
  %eq.i6480 = zext i1 %eq79 to i64, !dbg !124
  br label %or.merge, !dbg !124

or.merge:                                         ; preds = %or.rhs, %merge74
  %or = phi i64 [ 1, %merge74 ], [ %eq.i6480, %or.rhs ], !dbg !124
  %cond81 = trunc i64 %or to i1, !dbg !124
  br i1 %cond81, label %then82, label %else83, !dbg !124

then82:                                           ; preds = %or.merge
  ret i64 1, !dbg !126

else83:                                           ; preds = %or.merge
  br label %merge84, !dbg !126

merge84:                                          ; preds = %else83
  ret i64 0, !dbg !127
}

define internal i64 @line_closes_block(i64 %0) !dbg !128 {
entry:
  %line = alloca i64, align 8, !dbg !127
  store i64 %0, ptr %line, align 8, !dbg !127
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
  %chr = call i64 @byte_at(i64 %line4, i64 %call), !dbg !135
  %b = alloca i64, align 8, !dbg !135
  store i64 %chr, ptr %b, align 8, !dbg !135
    #dbg_declare(ptr %b, !131, !DIExpression(), !136)
  %eq = icmp eq i64 %chr, 125, !dbg !135
  %eq.i64 = zext i1 %eq to i64, !dbg !135
  %or.l = trunc i64 %eq.i64 to i1, !dbg !135
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !135

or.rhs:                                           ; preds = %merge
  %eq5 = icmp eq i64 %chr, 41, !dbg !135
  %eq.i646 = zext i1 %eq5 to i64, !dbg !135
  br label %or.merge, !dbg !135

or.merge:                                         ; preds = %or.rhs, %merge
  %or = phi i64 [ 1, %merge ], [ %eq.i646, %or.rhs ], !dbg !135
  %cond7 = trunc i64 %or to i1, !dbg !135
  br i1 %cond7, label %then8, label %else9, !dbg !135

then8:                                            ; preds = %or.merge
  ret i64 1, !dbg !137

else9:                                            ; preds = %or.merge
  br label %merge10, !dbg !137

merge10:                                          ; preds = %else9
  ret i64 0, !dbg !138
}

define internal i64 @strip_leading(i64 %0) !dbg !139 {
entry:
  %line = alloca i64, align 8, !dbg !138
  store i64 %0, ptr %line, align 8, !dbg !138
  %line1 = load i64, ptr %line, align 8, !dbg !142, !tbaa !6
  %call = call i64 @skip_ws(i64 %line1), !dbg !142
  %s = alloca i64, align 8, !dbg !142
  store i64 %call, ptr %s, align 8, !dbg !142
    #dbg_declare(ptr %s, !141, !DIExpression(), !143)
  %line2 = load i64, ptr %line, align 8, !dbg !142, !tbaa !6
  %call3 = call i64 @len(i64 %line2), !dbg !142
  %ge = icmp sge i64 %call, %call3, !dbg !142
  %ge.i64 = zext i1 %ge to i64, !dbg !142
  %cond = trunc i64 %ge.i64 to i1, !dbg !142
  br i1 %cond, label %then, label %else, !dbg !142

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), !dbg !144

else:                                             ; preds = %entry
  br label %merge, !dbg !144

merge:                                            ; preds = %else
  %line4 = load i64, ptr %line, align 8, !dbg !145, !tbaa !6
  %line5 = load i64, ptr %line, align 8, !dbg !145, !tbaa !6
  %call6 = call i64 @len(i64 %line5), !dbg !145
  %call7 = call i64 @slice(i64 %line4, i64 %call, i64 %call6), !dbg !145
  ret i64 %call7, !dbg !145
}

define internal i64 @split_lines(i64 %0) !dbg !146 {
entry:
  %source = alloca i64, align 8, !dbg !145
  store i64 %0, ptr %source, align 8, !dbg !145
  %lines = alloca i64, align 8, !dbg !151
  %call = call i64 @List.new(), !dbg !151
  store i64 %call, ptr %lines, align 8, !dbg !151, !tbaa !6
    #dbg_declare(ptr %lines, !148, !DIExpression(), !152)
  %start = alloca i64, align 8, !dbg !153
  store i64 0, ptr %start, align 8, !dbg !153, !tbaa !6
    #dbg_declare(ptr %start, !149, !DIExpression(), !154)
  %i = alloca i64, align 8, !dbg !155
  store i64 0, ptr %i, align 8, !dbg !155, !tbaa !6
    #dbg_declare(ptr %i, !150, !DIExpression(), !156)
  br label %while.cond, !dbg !157

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !157, !tbaa !6
  %source2 = load i64, ptr %source, align 8, !dbg !157, !tbaa !6
  %call3 = call i64 @len(i64 %source2), !dbg !157
  %lt = icmp slt i64 %i1, %call3, !dbg !157
  %lt.i64 = zext i1 %lt to i64, !dbg !157
  %cond = trunc i64 %lt.i64 to i1, !dbg !157
  br i1 %cond, label %while.body, label %while.end, !dbg !157

while.body:                                       ; preds = %while.cond
  %source4 = load i64, ptr %source, align 8, !dbg !157, !tbaa !6
  %i5 = load i64, ptr %i, align 8, !dbg !157, !tbaa !6
  %chr = call i64 @byte_at(i64 %source4, i64 %i5), !dbg !157
  %eq = icmp eq i64 %chr, 10, !dbg !157
  %eq.i64 = zext i1 %eq to i64, !dbg !157
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !157
  br i1 %cond6, label %then, label %else, !dbg !157

while.end:                                        ; preds = %while.cond
  %start16 = load i64, ptr %start, align 8, !dbg !158, !tbaa !6
  %source17 = load i64, ptr %source, align 8, !dbg !158, !tbaa !6
  %call18 = call i64 @len(i64 %source17), !dbg !158
  %le = icmp sle i64 %start16, %call18, !dbg !158
  %le.i64 = zext i1 %le to i64, !dbg !158
  %cond19 = trunc i64 %le.i64 to i1, !dbg !158
  br i1 %cond19, label %then20, label %else21, !dbg !158

then:                                             ; preds = %while.body
  %lines7 = load i64, ptr %lines, align 8, !dbg !157, !tbaa !6
  %source8 = load i64, ptr %source, align 8, !dbg !157, !tbaa !6
  %start9 = load i64, ptr %start, align 8, !dbg !157, !tbaa !6
  %i10 = load i64, ptr %i, align 8, !dbg !157, !tbaa !6
  %call11 = call i64 @slice(i64 %source8, i64 %start9, i64 %i10), !dbg !157
  %call12 = call i64 @List.push(i64 %lines7, i64 %call11), !dbg !157
  %i13 = load i64, ptr %i, align 8, !dbg !159, !tbaa !6
  %add = add i64 %i13, 1, !dbg !159
  store i64 %add, ptr %start, align 8, !dbg !159, !tbaa !6
  br label %merge, !dbg !159

else:                                             ; preds = %while.body
  br label %merge, !dbg !159

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !159
  %i14 = load i64, ptr %i, align 8, !dbg !158, !tbaa !6
  %add15 = add i64 %i14, 1, !dbg !158
  store i64 %add15, ptr %i, align 8, !dbg !158, !tbaa !6
  br label %while.cond, !dbg !158

then20:                                           ; preds = %while.end
  %lines23 = load i64, ptr %lines, align 8, !dbg !158, !tbaa !6
  %source24 = load i64, ptr %source, align 8, !dbg !158, !tbaa !6
  %start25 = load i64, ptr %start, align 8, !dbg !158, !tbaa !6
  %source26 = load i64, ptr %source, align 8, !dbg !158, !tbaa !6
  %call27 = call i64 @len(i64 %source26), !dbg !158
  %call28 = call i64 @slice(i64 %source24, i64 %start25, i64 %call27), !dbg !158
  %call29 = call i64 @List.push(i64 %lines23, i64 %call28), !dbg !158
  br label %merge22, !dbg !158

else21:                                           ; preds = %while.end
  br label %merge22, !dbg !158

merge22:                                          ; preds = %else21, %then20
  %ifval30 = phi i64 [ %call29, %then20 ], [ 0, %else21 ], !dbg !158
  %lines31 = load i64, ptr %lines, align 8, !dbg !160, !tbaa !6
  ret i64 %lines31, !dbg !160
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

define internal i64 @join_lines(i64 %0) !dbg !161 {
entry:
  %lines = alloca i64, align 8, !dbg !160
  store i64 %0, ptr %lines, align 8, !dbg !160
  %lines1 = load i64, ptr %lines, align 8, !dbg !160, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %lines1), !dbg !160
  %eq = icmp eq i64 %tlen, 0, !dbg !160
  %eq.i64 = zext i1 %eq to i64, !dbg !160
  %cond = trunc i64 %eq.i64 to i1, !dbg !160
  br i1 %cond, label %then, label %else, !dbg !160

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), !dbg !166

else:                                             ; preds = %entry
  br label %merge, !dbg !166

merge:                                            ; preds = %else
  %call = call i64 @fmt_newline_str(), !dbg !167
  %nl = alloca i64, align 8, !dbg !167
  store i64 %call, ptr %nl, align 8, !dbg !167
    #dbg_declare(ptr %nl, !163, !DIExpression(), !168)
  %result = alloca i64, align 8, !dbg !169
  %lines2 = load i64, ptr %lines, align 8, !dbg !169, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %lines2, i64 0), !dbg !169
  store i64 %tget, ptr %result, align 8, !dbg !169, !tbaa !6
    #dbg_declare(ptr %result, !164, !DIExpression(), !170)
  %i = alloca i64, align 8, !dbg !171
  store i64 1, ptr %i, align 8, !dbg !171, !tbaa !6
    #dbg_declare(ptr %i, !165, !DIExpression(), !172)
  br label %while.cond, !dbg !173

while.cond:                                       ; preds = %while.body, %merge
  %i3 = load i64, ptr %i, align 8, !dbg !173, !tbaa !6
  %lines4 = load i64, ptr %lines, align 8, !dbg !173, !tbaa !6
  %tlen5 = call i64 @__typed_list_len(i64 %lines4), !dbg !173
  %lt = icmp slt i64 %i3, %tlen5, !dbg !173
  %lt.i64 = zext i1 %lt to i64, !dbg !173
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !173
  br i1 %cond6, label %while.body, label %while.end, !dbg !173

while.body:                                       ; preds = %while.cond
  %result7 = load i64, ptr %result, align 8, !dbg !174, !tbaa !6
  %call8 = call i64 @scat(i64 %result7, i64 %call), !dbg !174
  %lines9 = load i64, ptr %lines, align 8, !dbg !174, !tbaa !6
  %i10 = load i64, ptr %i, align 8, !dbg !174, !tbaa !6
  %tget11 = call i64 @__typed_list_get_8(i64 %lines9, i64 %i10), !dbg !174
  %call12 = call i64 @scat(i64 %call8, i64 %tget11), !dbg !174
  store i64 %call12, ptr %result, align 8, !dbg !174, !tbaa !6
  %i13 = load i64, ptr %i, align 8, !dbg !175, !tbaa !6
  %add = add i64 %i13, 1, !dbg !175
  store i64 %add, ptr %i, align 8, !dbg !175, !tbaa !6
  br label %while.cond, !dbg !175

while.end:                                        ; preds = %while.cond
  %result14 = load i64, ptr %result, align 8, !dbg !176, !tbaa !6
  ret i64 %result14, !dbg !176
}

declare i64 @__typed_list_len(i64)

declare i64 @__typed_list_get_8(i64, i64)

define i64 @format_line(i64 %0, i64 %1, i64 %2) !dbg !177 {
entry:
  %state = alloca i64, align 8, !dbg !176
  store i64 %0, ptr %state, align 8, !dbg !176
  %line = alloca i64, align 8, !dbg !176
  store i64 %1, ptr %line, align 8, !dbg !176
  %config = alloca i64, align 8, !dbg !176
  store i64 %2, ptr %config, align 8, !dbg !176
  %state1 = load i64, ptr %state, align 8, !dbg !176, !tbaa !6
  %s.ptr = inttoptr i64 %state1 to ptr, !dbg !176
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !176
  %in_block_comment = load i64, ptr %field, align 8, !dbg !176
  %cond = trunc i64 %in_block_comment to i1, !dbg !176
  br i1 %cond, label %then, label %else, !dbg !176

then:                                             ; preds = %entry
  %state2 = load i64, ptr %state, align 8, !dbg !176, !tbaa !6
  %line3 = load i64, ptr %line, align 8, !dbg !176, !tbaa !6
  %call = call i64 @detect_comment_state(i64 %state2, i64 %line3), !dbg !176
  %config4 = load i64, ptr %config, align 8, !dbg !176, !tbaa !6
  %s.ptr5 = inttoptr i64 %config4 to ptr, !dbg !176
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 3, !dbg !176
  %trim_trailing_ws = load i64, ptr %field6, align 8, !dbg !176
  %cond7 = trunc i64 %trim_trailing_ws to i1, !dbg !176
  br i1 %cond7, label %then8, label %else9, !dbg !176

else:                                             ; preds = %entry
  br label %merge, !dbg !183

merge:                                            ; preds = %else
  %state14 = load i64, ptr %state, align 8, !dbg !183, !tbaa !6
  %s.ptr15 = inttoptr i64 %state14 to ptr, !dbg !183
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 5, !dbg !183
  %in_triple_string = load i64, ptr %field16, align 8, !dbg !183
  %cond17 = trunc i64 %in_triple_string to i1, !dbg !183
  br i1 %cond17, label %then18, label %else19, !dbg !183

then8:                                            ; preds = %then
  %line11 = load i64, ptr %line, align 8, !dbg !184, !tbaa !6
  %call12 = call i64 @trim_trailing(i64 %line11), !dbg !184
  ret i64 %call12, !dbg !184

else9:                                            ; preds = %then
  br label %merge10, !dbg !184

merge10:                                          ; preds = %else9
  %line13 = load i64, ptr %line, align 8, !dbg !183, !tbaa !6
  ret i64 %line13, !dbg !183

then18:                                           ; preds = %merge
  %state21 = load i64, ptr %state, align 8, !dbg !183, !tbaa !6
  %line22 = load i64, ptr %line, align 8, !dbg !183, !tbaa !6
  %call23 = call i64 @detect_string_state(i64 %state21, i64 %line22), !dbg !183
  %line24 = load i64, ptr %line, align 8, !dbg !185, !tbaa !6
  ret i64 %line24, !dbg !185

else19:                                           ; preds = %merge
  br label %merge20, !dbg !185

merge20:                                          ; preds = %else19
  %state25 = load i64, ptr %state, align 8, !dbg !185, !tbaa !6
  %line26 = load i64, ptr %line, align 8, !dbg !185, !tbaa !6
  %call27 = call i64 @detect_string_state(i64 %state25, i64 %line26), !dbg !185
  %state28 = load i64, ptr %state, align 8, !dbg !185, !tbaa !6
  %line29 = load i64, ptr %line, align 8, !dbg !185, !tbaa !6
  %call30 = call i64 @detect_comment_state(i64 %state28, i64 %line29), !dbg !185
  %state31 = load i64, ptr %state, align 8, !dbg !185, !tbaa !6
  %s.ptr32 = inttoptr i64 %state31 to ptr, !dbg !185
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 1, !dbg !185
  %in_block_comment34 = load i64, ptr %field33, align 8, !dbg !185
  %or.l = trunc i64 %in_block_comment34 to i1, !dbg !185
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !185

or.rhs:                                           ; preds = %merge20
  %state35 = load i64, ptr %state, align 8, !dbg !185, !tbaa !6
  %s.ptr36 = inttoptr i64 %state35 to ptr, !dbg !185
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 5, !dbg !185
  %in_triple_string38 = load i64, ptr %field37, align 8, !dbg !185
  br label %or.merge, !dbg !185

or.merge:                                         ; preds = %or.rhs, %merge20
  %or = phi i64 [ 1, %merge20 ], [ %in_triple_string38, %or.rhs ], !dbg !185
  %cond39 = trunc i64 %or to i1, !dbg !185
  br i1 %cond39, label %then40, label %else41, !dbg !185

then40:                                           ; preds = %or.merge
  %line43 = load i64, ptr %line, align 8, !dbg !185, !tbaa !6
  %call44 = call i64 @is_all_ws(i64 %line43), !dbg !185
  %cond45 = trunc i64 %call44 to i1, !dbg !185
  br i1 %cond45, label %then46, label %else47, !dbg !185

else41:                                           ; preds = %or.merge
  br label %merge42, !dbg !186

merge42:                                          ; preds = %else41
  %line70 = load i64, ptr %line, align 8, !dbg !186, !tbaa !6
  %call71 = call i64 @is_all_ws(i64 %line70), !dbg !186
  %cond72 = trunc i64 %call71 to i1, !dbg !186
  br i1 %cond72, label %then73, label %else74, !dbg !186

then46:                                           ; preds = %then40
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), !dbg !187

else47:                                           ; preds = %then40
  br label %merge48, !dbg !187

merge48:                                          ; preds = %else47
  %r = alloca i64, align 8, !dbg !188
  %state49 = load i64, ptr %state, align 8, !dbg !188, !tbaa !6
  %s.ptr50 = inttoptr i64 %state49 to ptr, !dbg !188
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 0, !dbg !188
  %indent_level = load i64, ptr %field51, align 8, !dbg !188
  %config52 = load i64, ptr %config, align 8, !dbg !188, !tbaa !6
  %s.ptr53 = inttoptr i64 %config52 to ptr, !dbg !188
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 0, !dbg !188
  %indent_width = load i64, ptr %field54, align 8, !dbg !188
  %call55 = call i64 @build_indent(i64 %indent_level, i64 %indent_width), !dbg !188
  %line56 = load i64, ptr %line, align 8, !dbg !188, !tbaa !6
  %call57 = call i64 @strip_leading(i64 %line56), !dbg !188
  %call58 = call i64 @scat(i64 %call55, i64 %call57), !dbg !188
  store i64 %call58, ptr %r, align 8, !dbg !188, !tbaa !6
    #dbg_declare(ptr %r, !179, !DIExpression(), !189)
  %config59 = load i64, ptr %config, align 8, !dbg !188, !tbaa !6
  %s.ptr60 = inttoptr i64 %config59 to ptr, !dbg !188
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 3, !dbg !188
  %trim_trailing_ws62 = load i64, ptr %field61, align 8, !dbg !188
  %cond63 = trunc i64 %trim_trailing_ws62 to i1, !dbg !188
  br i1 %cond63, label %then64, label %else65, !dbg !188

then64:                                           ; preds = %merge48
  %r67 = load i64, ptr %r, align 8, !dbg !190, !tbaa !6
  %call68 = call i64 @trim_trailing(i64 %r67), !dbg !190
  store i64 %call68, ptr %r, align 8, !dbg !190, !tbaa !6
  br label %merge66, !dbg !190

else65:                                           ; preds = %merge48
  br label %merge66, !dbg !190

merge66:                                          ; preds = %else65, %then64
  %ifval = phi i64 [ %call68, %then64 ], [ 0, %else65 ], !dbg !190
  %r69 = load i64, ptr %r, align 8, !dbg !186, !tbaa !6
  ret i64 %r69, !dbg !186

then73:                                           ; preds = %merge42
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), !dbg !191

else74:                                           ; preds = %merge42
  br label %merge75, !dbg !191

merge75:                                          ; preds = %else74
  %line76 = load i64, ptr %line, align 8, !dbg !192, !tbaa !6
  %call77 = call i64 @strip_leading(i64 %line76), !dbg !192
  %content = alloca i64, align 8, !dbg !192
  store i64 %call77, ptr %content, align 8, !dbg !192
    #dbg_declare(ptr %content, !180, !DIExpression(), !193)
  %line78 = load i64, ptr %line, align 8, !dbg !192, !tbaa !6
  %call79 = call i64 @line_closes_block(i64 %line78), !dbg !192
  %cond80 = trunc i64 %call79 to i1, !dbg !192
  br i1 %cond80, label %then81, label %else82, !dbg !192

then81:                                           ; preds = %merge75
  %state84 = load i64, ptr %state, align 8, !dbg !192, !tbaa !6
  %s.ptr85 = inttoptr i64 %state84 to ptr, !dbg !192
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr85, i32 0, i32 0, !dbg !192
  %indent_level87 = load i64, ptr %field86, align 8, !dbg !192
  %gt = icmp sgt i64 %indent_level87, 0, !dbg !192
  %gt.i64 = zext i1 %gt to i64, !dbg !192
  %cond88 = trunc i64 %gt.i64 to i1, !dbg !192
  br i1 %cond88, label %then89, label %else90, !dbg !192

else82:                                           ; preds = %merge75
  br label %merge83, !dbg !194

merge83:                                          ; preds = %else82, %merge91
  %ifval100 = phi i64 [ %ifval99, %merge91 ], [ 0, %else82 ], !dbg !194
  %state101 = load i64, ptr %state, align 8, !dbg !195, !tbaa !6
  %s.ptr102 = inttoptr i64 %state101 to ptr, !dbg !195
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr102, i32 0, i32 0, !dbg !195
  %indent_level104 = load i64, ptr %field103, align 8, !dbg !195
  %config105 = load i64, ptr %config, align 8, !dbg !195, !tbaa !6
  %s.ptr106 = inttoptr i64 %config105 to ptr, !dbg !195
  %field107 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr106, i32 0, i32 0, !dbg !195
  %indent_width108 = load i64, ptr %field107, align 8, !dbg !195
  %call109 = call i64 @build_indent(i64 %indent_level104, i64 %indent_width108), !dbg !195
  %indent = alloca i64, align 8, !dbg !195
  store i64 %call109, ptr %indent, align 8, !dbg !195
    #dbg_declare(ptr %indent, !181, !DIExpression(), !196)
  %result = alloca i64, align 8, !dbg !197
  %call110 = call i64 @scat(i64 %call109, i64 %call77), !dbg !197
  store i64 %call110, ptr %result, align 8, !dbg !197, !tbaa !6
    #dbg_declare(ptr %result, !182, !DIExpression(), !198)
  %config111 = load i64, ptr %config, align 8, !dbg !197, !tbaa !6
  %s.ptr112 = inttoptr i64 %config111 to ptr, !dbg !197
  %field113 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr112, i32 0, i32 3, !dbg !197
  %trim_trailing_ws114 = load i64, ptr %field113, align 8, !dbg !197
  %cond115 = trunc i64 %trim_trailing_ws114 to i1, !dbg !197
  br i1 %cond115, label %then116, label %else117, !dbg !197

then89:                                           ; preds = %then81
  %state92 = load i64, ptr %state, align 8, !dbg !194, !tbaa !6
  %s.ptr93 = inttoptr i64 %state92 to ptr, !dbg !194
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr93, i32 0, i32 0, !dbg !194
  %indent_level95 = load i64, ptr %field94, align 8, !dbg !194
  %sub = sub i64 %indent_level95, 1, !dbg !194
  %state96 = load i64, ptr %state, align 8, !dbg !194, !tbaa !6
  %s.ptr97 = inttoptr i64 %state96 to ptr, !dbg !194
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr97, i32 0, i32 0, !dbg !194
  store i64 %sub, ptr %field98, align 8, !dbg !194
  br label %merge91, !dbg !194

else90:                                           ; preds = %then81
  br label %merge91, !dbg !194

merge91:                                          ; preds = %else90, %then89
  %ifval99 = phi i64 [ %sub, %then89 ], [ 0, %else90 ], !dbg !194
  br label %merge83, !dbg !194

then116:                                          ; preds = %merge83
  %result119 = load i64, ptr %result, align 8, !dbg !199, !tbaa !6
  %call120 = call i64 @trim_trailing(i64 %result119), !dbg !199
  store i64 %call120, ptr %result, align 8, !dbg !199, !tbaa !6
  br label %merge118, !dbg !199

else117:                                          ; preds = %merge83
  br label %merge118, !dbg !199

merge118:                                         ; preds = %else117, %then116
  %ifval121 = phi i64 [ %call120, %then116 ], [ 0, %else117 ], !dbg !199
  %line122 = load i64, ptr %line, align 8, !dbg !199, !tbaa !6
  %call123 = call i64 @line_opens_block(i64 %line122), !dbg !199
  %cond124 = trunc i64 %call123 to i1, !dbg !199
  br i1 %cond124, label %then125, label %else126, !dbg !199

then125:                                          ; preds = %merge118
  %state128 = load i64, ptr %state, align 8, !dbg !200, !tbaa !6
  %s.ptr129 = inttoptr i64 %state128 to ptr, !dbg !200
  %field130 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr129, i32 0, i32 0, !dbg !200
  %indent_level131 = load i64, ptr %field130, align 8, !dbg !200
  %add = add i64 %indent_level131, 1, !dbg !200
  %state132 = load i64, ptr %state, align 8, !dbg !200, !tbaa !6
  %s.ptr133 = inttoptr i64 %state132 to ptr, !dbg !200
  %field134 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr133, i32 0, i32 0, !dbg !200
  store i64 %add, ptr %field134, align 8, !dbg !200
  br label %merge127, !dbg !200

else126:                                          ; preds = %merge118
  br label %merge127, !dbg !200

merge127:                                         ; preds = %else126, %then125
  %ifval135 = phi i64 [ %add, %then125 ], [ 0, %else126 ], !dbg !200
  %result136 = load i64, ptr %result, align 8, !dbg !201, !tbaa !6
  ret i64 %result136, !dbg !201
}

define i64 @detect_comment_state(i64 %0, i64 %1) !dbg !202 {
entry:
  %state = alloca i64, align 8, !dbg !208
  store i64 %0, ptr %state, align 8, !dbg !208
  %line = alloca i64, align 8, !dbg !208
  store i64 %1, ptr %line, align 8, !dbg !208
  %state1 = load i64, ptr %state, align 8, !dbg !208, !tbaa !6
  %s.ptr = inttoptr i64 %state1 to ptr, !dbg !208
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !208
  %in_triple_string = load i64, ptr %field, align 8, !dbg !208
  %cond = trunc i64 %in_triple_string to i1, !dbg !208
  br i1 %cond, label %then, label %else, !dbg !208

then:                                             ; preds = %entry
  ret i64 0, !dbg !213

else:                                             ; preds = %entry
  br label %merge, !dbg !213

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !214
  store i64 0, ptr %i, align 8, !dbg !214, !tbaa !6
    #dbg_declare(ptr %i, !204, !DIExpression(), !215)
  %in_str = alloca i64, align 8, !dbg !216
  %state2 = load i64, ptr %state, align 8, !dbg !216, !tbaa !6
  %s.ptr3 = inttoptr i64 %state2 to ptr, !dbg !216
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !216
  %in_string = load i64, ptr %field4, align 8, !dbg !216
  store i64 %in_string, ptr %in_str, align 8, !dbg !216, !tbaa !6
    #dbg_declare(ptr %in_str, !205, !DIExpression(), !217)
  br label %while.cond, !dbg !218

while.cond:                                       ; preds = %merge18, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !218, !tbaa !6
  %add = add i64 %i5, 1, !dbg !218
  %line6 = load i64, ptr %line, align 8, !dbg !218, !tbaa !6
  %call = call i64 @len(i64 %line6), !dbg !218
  %lt = icmp slt i64 %add, %call, !dbg !218
  %lt.i64 = zext i1 %lt to i64, !dbg !218
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !218
  br i1 %cond7, label %while.body, label %while.end, !dbg !218

while.body:                                       ; preds = %while.cond
  %line8 = load i64, ptr %line, align 8, !dbg !219, !tbaa !6
  %i9 = load i64, ptr %i, align 8, !dbg !219, !tbaa !6
  %chr = call i64 @byte_at(i64 %line8, i64 %i9), !dbg !219
  %b0 = alloca i64, align 8, !dbg !219
  store i64 %chr, ptr %b0, align 8, !dbg !219
    #dbg_declare(ptr %b0, !206, !DIExpression(), !220)
  %line10 = load i64, ptr %line, align 8, !dbg !221, !tbaa !6
  %i11 = load i64, ptr %i, align 8, !dbg !221, !tbaa !6
  %add12 = add i64 %i11, 1, !dbg !221
  %chr13 = call i64 @byte_at(i64 %line10, i64 %add12), !dbg !221
  %b1 = alloca i64, align 8, !dbg !221
  store i64 %chr13, ptr %b1, align 8, !dbg !221
    #dbg_declare(ptr %b1, !207, !DIExpression(), !222)
  %in_str14 = load i64, ptr %in_str, align 8, !dbg !221, !tbaa !6
  %and.l = trunc i64 %in_str14 to i1, !dbg !221
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !221

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !223

and.rhs:                                          ; preds = %while.body
  %eq = icmp eq i64 %chr, 92, !dbg !221
  %eq.i64 = zext i1 %eq to i64, !dbg !221
  %and.r = trunc i64 %eq.i64 to i1, !dbg !221
  br label %and.merge, !dbg !221

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %eq.i64, %and.rhs ], !dbg !221
  %cond15 = trunc i64 %and to i1, !dbg !221
  br i1 %cond15, label %then16, label %else17, !dbg !221

then16:                                           ; preds = %and.merge
  %i19 = load i64, ptr %i, align 8, !dbg !224, !tbaa !6
  %add20 = add i64 %i19, 1, !dbg !224
  store i64 %add20, ptr %i, align 8, !dbg !224, !tbaa !6
  br label %merge18, !dbg !224

else17:                                           ; preds = %and.merge
  %in_str21 = load i64, ptr %in_str, align 8, !dbg !224, !tbaa !6
  %and.l22 = trunc i64 %in_str21 to i1, !dbg !224
  br i1 %and.l22, label %and.rhs23, label %and.merge24, !dbg !224

merge18:                                          ; preds = %merge32, %then16
  %ifval133 = phi i64 [ %add20, %then16 ], [ %ifval132, %merge32 ], !dbg !225
  %i134 = load i64, ptr %i, align 8, !dbg !223, !tbaa !6
  %add135 = add i64 %i134, 1, !dbg !223
  store i64 %add135, ptr %i, align 8, !dbg !223, !tbaa !6
  br label %while.cond, !dbg !223

and.rhs23:                                        ; preds = %else17
  %eq25 = icmp eq i64 %chr, 34, !dbg !224
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !224
  %and.r27 = trunc i64 %eq.i6426 to i1, !dbg !224
  br label %and.merge24, !dbg !224

and.merge24:                                      ; preds = %and.rhs23, %else17
  %and28 = phi i64 [ 0, %else17 ], [ %eq.i6426, %and.rhs23 ], !dbg !224
  %cond29 = trunc i64 %and28 to i1, !dbg !224
  br i1 %cond29, label %then30, label %else31, !dbg !224

then30:                                           ; preds = %and.merge24
  store i64 0, ptr %in_str, align 8, !dbg !226, !tbaa !6
  br label %merge32, !dbg !226

else31:                                           ; preds = %and.merge24
  %in_str33 = load i64, ptr %in_str, align 8, !dbg !226, !tbaa !6
  %cond34 = trunc i64 %in_str33 to i1, !dbg !226
  br i1 %cond34, label %then35, label %else36, !dbg !226

merge32:                                          ; preds = %merge37, %then30
  %ifval132 = phi i64 [ 0, %then30 ], [ %ifval131, %merge37 ], !dbg !225
  br label %merge18, !dbg !225

then35:                                           ; preds = %else31
  %i38 = load i64, ptr %i, align 8, !dbg !227, !tbaa !6
  %add39 = add i64 %i38, 0, !dbg !227
  store i64 %add39, ptr %i, align 8, !dbg !227, !tbaa !6
  br label %merge37, !dbg !227

else36:                                           ; preds = %else31
  %eq40 = icmp eq i64 %chr, 34, !dbg !227
  %eq.i6441 = zext i1 %eq40 to i64, !dbg !227
  %cond42 = trunc i64 %eq.i6441 to i1, !dbg !227
  br i1 %cond42, label %then43, label %else44, !dbg !227

merge37:                                          ; preds = %merge45, %then35
  %ifval131 = phi i64 [ %add39, %then35 ], [ %ifval130, %merge45 ], !dbg !225
  br label %merge32, !dbg !225

then43:                                           ; preds = %else36
  store i64 1, ptr %in_str, align 8, !dbg !228, !tbaa !6
  br label %merge45, !dbg !228

else44:                                           ; preds = %else36
  %eq46 = icmp eq i64 %chr, 47, !dbg !228
  %eq.i6447 = zext i1 %eq46 to i64, !dbg !228
  %and.l48 = trunc i64 %eq.i6447 to i1, !dbg !228
  br i1 %and.l48, label %and.rhs49, label %and.merge50, !dbg !228

merge45:                                          ; preds = %merge58, %then43
  %ifval130 = phi i64 [ 1, %then43 ], [ %ifval129, %merge58 ], !dbg !225
  br label %merge37, !dbg !225

and.rhs49:                                        ; preds = %else44
  %eq51 = icmp eq i64 %chr13, 42, !dbg !228
  %eq.i6452 = zext i1 %eq51 to i64, !dbg !228
  %and.r53 = trunc i64 %eq.i6452 to i1, !dbg !228
  br label %and.merge50, !dbg !228

and.merge50:                                      ; preds = %and.rhs49, %else44
  %and54 = phi i64 [ 0, %else44 ], [ %eq.i6452, %and.rhs49 ], !dbg !228
  %cond55 = trunc i64 %and54 to i1, !dbg !228
  br i1 %cond55, label %then56, label %else57, !dbg !228

then56:                                           ; preds = %and.merge50
  %state59 = load i64, ptr %state, align 8, !dbg !229, !tbaa !6
  %s.ptr60 = inttoptr i64 %state59 to ptr, !dbg !229
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 2, !dbg !229
  %comment_depth = load i64, ptr %field61, align 8, !dbg !229
  %add62 = add i64 %comment_depth, 1, !dbg !229
  %state63 = load i64, ptr %state, align 8, !dbg !229, !tbaa !6
  %s.ptr64 = inttoptr i64 %state63 to ptr, !dbg !229
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 2, !dbg !229
  store i64 %add62, ptr %field65, align 8, !dbg !229
  %state66 = load i64, ptr %state, align 8, !dbg !230, !tbaa !6
  %s.ptr67 = inttoptr i64 %state66 to ptr, !dbg !230
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr67, i32 0, i32 1, !dbg !230
  store i64 1, ptr %field68, align 8, !dbg !230
  %i69 = load i64, ptr %i, align 8, !dbg !231, !tbaa !6
  %add70 = add i64 %i69, 1, !dbg !231
  store i64 %add70, ptr %i, align 8, !dbg !231, !tbaa !6
  br label %merge58, !dbg !231

else57:                                           ; preds = %and.merge50
  %eq71 = icmp eq i64 %chr, 42, !dbg !231
  %eq.i6472 = zext i1 %eq71 to i64, !dbg !231
  %and.l73 = trunc i64 %eq.i6472 to i1, !dbg !231
  br i1 %and.l73, label %and.rhs74, label %and.merge75, !dbg !231

merge58:                                          ; preds = %merge83, %then56
  %ifval129 = phi i64 [ %add70, %then56 ], [ %ifval128, %merge83 ], !dbg !225
  br label %merge45, !dbg !225

and.rhs74:                                        ; preds = %else57
  %eq76 = icmp eq i64 %chr13, 47, !dbg !231
  %eq.i6477 = zext i1 %eq76 to i64, !dbg !231
  %and.r78 = trunc i64 %eq.i6477 to i1, !dbg !231
  br label %and.merge75, !dbg !231

and.merge75:                                      ; preds = %and.rhs74, %else57
  %and79 = phi i64 [ 0, %else57 ], [ %eq.i6477, %and.rhs74 ], !dbg !231
  %cond80 = trunc i64 %and79 to i1, !dbg !231
  br i1 %cond80, label %then81, label %else82, !dbg !231

then81:                                           ; preds = %and.merge75
  %state84 = load i64, ptr %state, align 8, !dbg !231, !tbaa !6
  %s.ptr85 = inttoptr i64 %state84 to ptr, !dbg !231
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr85, i32 0, i32 2, !dbg !231
  %comment_depth87 = load i64, ptr %field86, align 8, !dbg !231
  %gt = icmp sgt i64 %comment_depth87, 0, !dbg !231
  %gt.i64 = zext i1 %gt to i64, !dbg !231
  %cond88 = trunc i64 %gt.i64 to i1, !dbg !231
  br i1 %cond88, label %then89, label %else90, !dbg !231

else82:                                           ; preds = %and.merge75
  %eq115 = icmp eq i64 %chr, 47, !dbg !232
  %eq.i64116 = zext i1 %eq115 to i64, !dbg !232
  %and.l117 = trunc i64 %eq.i64116 to i1, !dbg !232
  br i1 %and.l117, label %and.rhs118, label %and.merge119, !dbg !232

merge83:                                          ; preds = %merge127, %merge108
  %ifval128 = phi i64 [ %add114, %merge108 ], [ 0, %merge127 ], !dbg !225
  br label %merge58, !dbg !225

then89:                                           ; preds = %then81
  %state92 = load i64, ptr %state, align 8, !dbg !233, !tbaa !6
  %s.ptr93 = inttoptr i64 %state92 to ptr, !dbg !233
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr93, i32 0, i32 2, !dbg !233
  %comment_depth95 = load i64, ptr %field94, align 8, !dbg !233
  %sub = sub i64 %comment_depth95, 1, !dbg !233
  %state96 = load i64, ptr %state, align 8, !dbg !233, !tbaa !6
  %s.ptr97 = inttoptr i64 %state96 to ptr, !dbg !233
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr97, i32 0, i32 2, !dbg !233
  store i64 %sub, ptr %field98, align 8, !dbg !233
  br label %merge91, !dbg !233

else90:                                           ; preds = %then81
  br label %merge91, !dbg !233

merge91:                                          ; preds = %else90, %then89
  %ifval = phi i64 [ %sub, %then89 ], [ 0, %else90 ], !dbg !233
  %state99 = load i64, ptr %state, align 8, !dbg !233, !tbaa !6
  %s.ptr100 = inttoptr i64 %state99 to ptr, !dbg !233
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr100, i32 0, i32 2, !dbg !233
  %comment_depth102 = load i64, ptr %field101, align 8, !dbg !233
  %eq103 = icmp eq i64 %comment_depth102, 0, !dbg !233
  %eq.i64104 = zext i1 %eq103 to i64, !dbg !233
  %cond105 = trunc i64 %eq.i64104 to i1, !dbg !233
  br i1 %cond105, label %then106, label %else107, !dbg !233

then106:                                          ; preds = %merge91
  %state109 = load i64, ptr %state, align 8, !dbg !234, !tbaa !6
  %s.ptr110 = inttoptr i64 %state109 to ptr, !dbg !234
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr110, i32 0, i32 1, !dbg !234
  store i64 0, ptr %field111, align 8, !dbg !234
  br label %merge108, !dbg !234

else107:                                          ; preds = %merge91
  br label %merge108, !dbg !234

merge108:                                         ; preds = %else107, %then106
  %ifval112 = phi i64 [ 0, %then106 ], [ 0, %else107 ], !dbg !234
  %i113 = load i64, ptr %i, align 8, !dbg !232, !tbaa !6
  %add114 = add i64 %i113, 1, !dbg !232
  store i64 %add114, ptr %i, align 8, !dbg !232, !tbaa !6
  br label %merge83, !dbg !232

and.rhs118:                                       ; preds = %else82
  %eq120 = icmp eq i64 %chr13, 47, !dbg !232
  %eq.i64121 = zext i1 %eq120 to i64, !dbg !232
  %and.r122 = trunc i64 %eq.i64121 to i1, !dbg !232
  br label %and.merge119, !dbg !232

and.merge119:                                     ; preds = %and.rhs118, %else82
  %and123 = phi i64 [ 0, %else82 ], [ %eq.i64121, %and.rhs118 ], !dbg !232
  %cond124 = trunc i64 %and123 to i1, !dbg !232
  br i1 %cond124, label %then125, label %else126, !dbg !232

then125:                                          ; preds = %and.merge119
  ret i64 0, !dbg !225

else126:                                          ; preds = %and.merge119
  br label %merge127, !dbg !225

merge127:                                         ; preds = %else126
  br label %merge83, !dbg !225
}

define i64 @detect_string_state(i64 %0, i64 %1) !dbg !209 {
entry:
  %state = alloca i64, align 8, !dbg !235
  store i64 %0, ptr %state, align 8, !dbg !235
  %line = alloca i64, align 8, !dbg !235
  store i64 %1, ptr %line, align 8, !dbg !235
  %i = alloca i64, align 8, !dbg !240
  store i64 0, ptr %i, align 8, !dbg !240, !tbaa !6
    #dbg_declare(ptr %i, !211, !DIExpression(), !241)
  br label %while.cond, !dbg !242

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !242, !tbaa !6
  %line2 = load i64, ptr %line, align 8, !dbg !242, !tbaa !6
  %call = call i64 @len(i64 %line2), !dbg !242
  %lt = icmp slt i64 %i1, %call, !dbg !242
  %lt.i64 = zext i1 %lt to i64, !dbg !242
  %cond = trunc i64 %lt.i64 to i1, !dbg !242
  br i1 %cond, label %while.body, label %while.end, !dbg !242

while.body:                                       ; preds = %while.cond
  %line3 = load i64, ptr %line, align 8, !dbg !243, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !243, !tbaa !6
  %chr = call i64 @byte_at(i64 %line3, i64 %i4), !dbg !243
  %b = alloca i64, align 8, !dbg !243
  store i64 %chr, ptr %b, align 8, !dbg !243
    #dbg_declare(ptr %b, !212, !DIExpression(), !244)
  %state5 = load i64, ptr %state, align 8, !dbg !243, !tbaa !6
  %s.ptr = inttoptr i64 %state5 to ptr, !dbg !243
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !243
  %in_triple_string = load i64, ptr %field, align 8, !dbg !243
  %cond6 = trunc i64 %in_triple_string to i1, !dbg !243
  br i1 %cond6, label %then, label %else, !dbg !243

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !208

then:                                             ; preds = %while.body
  %eq = icmp eq i64 %chr, 34, !dbg !243
  %eq.i64 = zext i1 %eq to i64, !dbg !243
  %and.l = trunc i64 %eq.i64 to i1, !dbg !243
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !243

else:                                             ; preds = %while.body
  %state53 = load i64, ptr %state, align 8, !dbg !245, !tbaa !6
  %s.ptr54 = inttoptr i64 %state53 to ptr, !dbg !245
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 4, !dbg !245
  %in_raw_string = load i64, ptr %field55, align 8, !dbg !245
  %cond56 = trunc i64 %in_raw_string to i1, !dbg !245
  br i1 %cond56, label %then57, label %else58, !dbg !245

merge:                                            ; preds = %merge59, %merge15
  %ifval241 = phi i64 [ %ifval52, %merge15 ], [ %ifval240, %merge59 ], !dbg !208
  br label %while.cond, !dbg !208

and.rhs:                                          ; preds = %then
  %i7 = load i64, ptr %i, align 8, !dbg !243, !tbaa !6
  %add = add i64 %i7, 2, !dbg !243
  %line8 = load i64, ptr %line, align 8, !dbg !243, !tbaa !6
  %call9 = call i64 @len(i64 %line8), !dbg !243
  %lt10 = icmp slt i64 %add, %call9, !dbg !243
  %lt.i6411 = zext i1 %lt10 to i64, !dbg !243
  %and.r = trunc i64 %lt.i6411 to i1, !dbg !243
  br label %and.merge, !dbg !243

and.merge:                                        ; preds = %and.rhs, %then
  %and = phi i64 [ 0, %then ], [ %lt.i6411, %and.rhs ], !dbg !243
  %cond12 = trunc i64 %and to i1, !dbg !243
  br i1 %cond12, label %then13, label %else14, !dbg !243

then13:                                           ; preds = %and.merge
  %line16 = load i64, ptr %line, align 8, !dbg !243, !tbaa !6
  %i17 = load i64, ptr %i, align 8, !dbg !243, !tbaa !6
  %add18 = add i64 %i17, 1, !dbg !243
  %chr19 = call i64 @byte_at(i64 %line16, i64 %add18), !dbg !243
  %eq20 = icmp eq i64 %chr19, 34, !dbg !243
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !243
  %and.l22 = trunc i64 %eq.i6421 to i1, !dbg !243
  br i1 %and.l22, label %and.rhs23, label %and.merge24, !dbg !243

else14:                                           ; preds = %and.merge
  %i50 = load i64, ptr %i, align 8, !dbg !245, !tbaa !6
  %add51 = add i64 %i50, 1, !dbg !245
  store i64 %add51, ptr %i, align 8, !dbg !245, !tbaa !6
  br label %merge15, !dbg !245

merge15:                                          ; preds = %else14, %merge36
  %ifval52 = phi i64 [ %ifval, %merge36 ], [ %add51, %else14 ], !dbg !245
  br label %merge, !dbg !245

and.rhs23:                                        ; preds = %then13
  %line25 = load i64, ptr %line, align 8, !dbg !243, !tbaa !6
  %i26 = load i64, ptr %i, align 8, !dbg !243, !tbaa !6
  %add27 = add i64 %i26, 2, !dbg !243
  %chr28 = call i64 @byte_at(i64 %line25, i64 %add27), !dbg !243
  %eq29 = icmp eq i64 %chr28, 34, !dbg !243
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !243
  %and.r31 = trunc i64 %eq.i6430 to i1, !dbg !243
  br label %and.merge24, !dbg !243

and.merge24:                                      ; preds = %and.rhs23, %then13
  %and32 = phi i64 [ 0, %then13 ], [ %eq.i6430, %and.rhs23 ], !dbg !243
  %cond33 = trunc i64 %and32 to i1, !dbg !243
  br i1 %cond33, label %then34, label %else35, !dbg !243

then34:                                           ; preds = %and.merge24
  %state37 = load i64, ptr %state, align 8, !dbg !246, !tbaa !6
  %s.ptr38 = inttoptr i64 %state37 to ptr, !dbg !246
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 5, !dbg !246
  store i64 0, ptr %field39, align 8, !dbg !246
  %state40 = load i64, ptr %state, align 8, !dbg !247, !tbaa !6
  %s.ptr41 = inttoptr i64 %state40 to ptr, !dbg !247
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 3, !dbg !247
  store i64 0, ptr %field42, align 8, !dbg !247
  %state43 = load i64, ptr %state, align 8, !dbg !248, !tbaa !6
  %s.ptr44 = inttoptr i64 %state43 to ptr, !dbg !248
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 4, !dbg !248
  store i64 0, ptr %field45, align 8, !dbg !248
  %i46 = load i64, ptr %i, align 8, !dbg !249, !tbaa !6
  %add47 = add i64 %i46, 3, !dbg !249
  store i64 %add47, ptr %i, align 8, !dbg !249, !tbaa !6
  br label %merge36, !dbg !249

else35:                                           ; preds = %and.merge24
  %i48 = load i64, ptr %i, align 8, !dbg !250, !tbaa !6
  %add49 = add i64 %i48, 1, !dbg !250
  store i64 %add49, ptr %i, align 8, !dbg !250, !tbaa !6
  br label %merge36, !dbg !250

merge36:                                          ; preds = %else35, %then34
  %ifval = phi i64 [ %add47, %then34 ], [ %add49, %else35 ], !dbg !250
  br label %merge15, !dbg !250

then57:                                           ; preds = %else
  %eq60 = icmp eq i64 %chr, 34, !dbg !245
  %eq.i6461 = zext i1 %eq60 to i64, !dbg !245
  %cond62 = trunc i64 %eq.i6461 to i1, !dbg !245
  br i1 %cond62, label %then63, label %else64, !dbg !245

else58:                                           ; preds = %else
  %state75 = load i64, ptr %state, align 8, !dbg !251, !tbaa !6
  %s.ptr76 = inttoptr i64 %state75 to ptr, !dbg !251
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 3, !dbg !251
  %in_string = load i64, ptr %field77, align 8, !dbg !251
  %cond78 = trunc i64 %in_string to i1, !dbg !251
  br i1 %cond78, label %then79, label %else80, !dbg !251

merge59:                                          ; preds = %merge81, %merge65
  %ifval240 = phi i64 [ %add74, %merge65 ], [ %ifval239, %merge81 ], !dbg !208
  br label %merge, !dbg !208

then63:                                           ; preds = %then57
  %state66 = load i64, ptr %state, align 8, !dbg !252, !tbaa !6
  %s.ptr67 = inttoptr i64 %state66 to ptr, !dbg !252
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr67, i32 0, i32 4, !dbg !252
  store i64 0, ptr %field68, align 8, !dbg !252
  %state69 = load i64, ptr %state, align 8, !dbg !253, !tbaa !6
  %s.ptr70 = inttoptr i64 %state69 to ptr, !dbg !253
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 3, !dbg !253
  store i64 0, ptr %field71, align 8, !dbg !253
  br label %merge65, !dbg !253

else64:                                           ; preds = %then57
  br label %merge65, !dbg !253

merge65:                                          ; preds = %else64, %then63
  %ifval72 = phi i64 [ 0, %then63 ], [ 0, %else64 ], !dbg !253
  %i73 = load i64, ptr %i, align 8, !dbg !251, !tbaa !6
  %add74 = add i64 %i73, 1, !dbg !251
  store i64 %add74, ptr %i, align 8, !dbg !251, !tbaa !6
  br label %merge59, !dbg !251

then79:                                           ; preds = %else58
  %eq82 = icmp eq i64 %chr, 92, !dbg !251
  %eq.i6483 = zext i1 %eq82 to i64, !dbg !251
  %cond84 = trunc i64 %eq.i6483 to i1, !dbg !251
  br i1 %cond84, label %then85, label %else86, !dbg !251

else80:                                           ; preds = %else58
  %eq105 = icmp eq i64 %chr, 114, !dbg !254
  %eq.i64106 = zext i1 %eq105 to i64, !dbg !254
  %and.l107 = trunc i64 %eq.i64106 to i1, !dbg !254
  br i1 %and.l107, label %and.rhs108, label %and.merge109, !dbg !254

merge81:                                          ; preds = %merge132, %merge87
  %ifval239 = phi i64 [ %ifval104, %merge87 ], [ %ifval238, %merge132 ], !dbg !208
  br label %merge59, !dbg !208

then85:                                           ; preds = %then79
  %i88 = load i64, ptr %i, align 8, !dbg !255, !tbaa !6
  %add89 = add i64 %i88, 2, !dbg !255
  store i64 %add89, ptr %i, align 8, !dbg !255, !tbaa !6
  br label %merge87, !dbg !255

else86:                                           ; preds = %then79
  %eq90 = icmp eq i64 %chr, 34, !dbg !255
  %eq.i6491 = zext i1 %eq90 to i64, !dbg !255
  %cond92 = trunc i64 %eq.i6491 to i1, !dbg !255
  br i1 %cond92, label %then93, label %else94, !dbg !255

merge87:                                          ; preds = %merge95, %then85
  %ifval104 = phi i64 [ %add89, %then85 ], [ %ifval103, %merge95 ], !dbg !254
  br label %merge81, !dbg !254

then93:                                           ; preds = %else86
  %state96 = load i64, ptr %state, align 8, !dbg !256, !tbaa !6
  %s.ptr97 = inttoptr i64 %state96 to ptr, !dbg !256
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr97, i32 0, i32 3, !dbg !256
  store i64 0, ptr %field98, align 8, !dbg !256
  %i99 = load i64, ptr %i, align 8, !dbg !257, !tbaa !6
  %add100 = add i64 %i99, 1, !dbg !257
  store i64 %add100, ptr %i, align 8, !dbg !257, !tbaa !6
  br label %merge95, !dbg !257

else94:                                           ; preds = %else86
  %i101 = load i64, ptr %i, align 8, !dbg !254, !tbaa !6
  %add102 = add i64 %i101, 1, !dbg !254
  store i64 %add102, ptr %i, align 8, !dbg !254, !tbaa !6
  br label %merge95, !dbg !254

merge95:                                          ; preds = %else94, %then93
  %ifval103 = phi i64 [ %add100, %then93 ], [ %add102, %else94 ], !dbg !254
  br label %merge87, !dbg !254

and.rhs108:                                       ; preds = %else80
  %i110 = load i64, ptr %i, align 8, !dbg !254, !tbaa !6
  %add111 = add i64 %i110, 1, !dbg !254
  %line112 = load i64, ptr %line, align 8, !dbg !254, !tbaa !6
  %call113 = call i64 @len(i64 %line112), !dbg !254
  %lt114 = icmp slt i64 %add111, %call113, !dbg !254
  %lt.i64115 = zext i1 %lt114 to i64, !dbg !254
  %and.r116 = trunc i64 %lt.i64115 to i1, !dbg !254
  br label %and.merge109, !dbg !254

and.merge109:                                     ; preds = %and.rhs108, %else80
  %and117 = phi i64 [ 0, %else80 ], [ %lt.i64115, %and.rhs108 ], !dbg !254
  %and.l118 = trunc i64 %and117 to i1, !dbg !254
  br i1 %and.l118, label %and.rhs119, label %and.merge120, !dbg !254

and.rhs119:                                       ; preds = %and.merge109
  %line121 = load i64, ptr %line, align 8, !dbg !254, !tbaa !6
  %i122 = load i64, ptr %i, align 8, !dbg !254, !tbaa !6
  %add123 = add i64 %i122, 1, !dbg !254
  %chr124 = call i64 @byte_at(i64 %line121, i64 %add123), !dbg !254
  %eq125 = icmp eq i64 %chr124, 34, !dbg !254
  %eq.i64126 = zext i1 %eq125 to i64, !dbg !254
  %and.r127 = trunc i64 %eq.i64126 to i1, !dbg !254
  br label %and.merge120, !dbg !254

and.merge120:                                     ; preds = %and.rhs119, %and.merge109
  %and128 = phi i64 [ 0, %and.merge109 ], [ %eq.i64126, %and.rhs119 ], !dbg !254
  %cond129 = trunc i64 %and128 to i1, !dbg !254
  br i1 %cond129, label %then130, label %else131, !dbg !254

then130:                                          ; preds = %and.merge120
  %state133 = load i64, ptr %state, align 8, !dbg !258, !tbaa !6
  %s.ptr134 = inttoptr i64 %state133 to ptr, !dbg !258
  %field135 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr134, i32 0, i32 4, !dbg !258
  store i64 1, ptr %field135, align 8, !dbg !258
  %state136 = load i64, ptr %state, align 8, !dbg !259, !tbaa !6
  %s.ptr137 = inttoptr i64 %state136 to ptr, !dbg !259
  %field138 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr137, i32 0, i32 3, !dbg !259
  store i64 1, ptr %field138, align 8, !dbg !259
  %i139 = load i64, ptr %i, align 8, !dbg !260, !tbaa !6
  %add140 = add i64 %i139, 2, !dbg !260
  store i64 %add140, ptr %i, align 8, !dbg !260, !tbaa !6
  %i141 = load i64, ptr %i, align 8, !dbg !260, !tbaa !6
  %add142 = add i64 %i141, 1, !dbg !260
  %line143 = load i64, ptr %line, align 8, !dbg !260, !tbaa !6
  %call144 = call i64 @len(i64 %line143), !dbg !260
  %lt145 = icmp slt i64 %add142, %call144, !dbg !260
  %lt.i64146 = zext i1 %lt145 to i64, !dbg !260
  %cond147 = trunc i64 %lt.i64146 to i1, !dbg !260
  br i1 %cond147, label %then148, label %else149, !dbg !260

else131:                                          ; preds = %and.merge120
  %eq178 = icmp eq i64 %chr, 34, !dbg !261
  %eq.i64179 = zext i1 %eq178 to i64, !dbg !261
  %cond180 = trunc i64 %eq.i64179 to i1, !dbg !261
  br i1 %cond180, label %then181, label %else182, !dbg !261

merge132:                                         ; preds = %merge183, %merge150
  %ifval238 = phi i64 [ %ifval177, %merge150 ], [ %ifval237, %merge183 ], !dbg !208
  br label %merge81, !dbg !208

then148:                                          ; preds = %then130
  %line151 = load i64, ptr %line, align 8, !dbg !260, !tbaa !6
  %i152 = load i64, ptr %i, align 8, !dbg !260, !tbaa !6
  %chr153 = call i64 @byte_at(i64 %line151, i64 %i152), !dbg !260
  %eq154 = icmp eq i64 %chr153, 34, !dbg !260
  %eq.i64155 = zext i1 %eq154 to i64, !dbg !260
  %and.l156 = trunc i64 %eq.i64155 to i1, !dbg !260
  br i1 %and.l156, label %and.rhs157, label %and.merge158, !dbg !260

else149:                                          ; preds = %then130
  br label %merge150, !dbg !261

merge150:                                         ; preds = %else149, %merge170
  %ifval177 = phi i64 [ %ifval176, %merge170 ], [ 0, %else149 ], !dbg !261
  br label %merge132, !dbg !261

and.rhs157:                                       ; preds = %then148
  %line159 = load i64, ptr %line, align 8, !dbg !260, !tbaa !6
  %i160 = load i64, ptr %i, align 8, !dbg !260, !tbaa !6
  %add161 = add i64 %i160, 1, !dbg !260
  %chr162 = call i64 @byte_at(i64 %line159, i64 %add161), !dbg !260
  %eq163 = icmp eq i64 %chr162, 34, !dbg !260
  %eq.i64164 = zext i1 %eq163 to i64, !dbg !260
  %and.r165 = trunc i64 %eq.i64164 to i1, !dbg !260
  br label %and.merge158, !dbg !260

and.merge158:                                     ; preds = %and.rhs157, %then148
  %and166 = phi i64 [ 0, %then148 ], [ %eq.i64164, %and.rhs157 ], !dbg !260
  %cond167 = trunc i64 %and166 to i1, !dbg !260
  br i1 %cond167, label %then168, label %else169, !dbg !260

then168:                                          ; preds = %and.merge158
  %state171 = load i64, ptr %state, align 8, !dbg !262, !tbaa !6
  %s.ptr172 = inttoptr i64 %state171 to ptr, !dbg !262
  %field173 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr172, i32 0, i32 5, !dbg !262
  store i64 1, ptr %field173, align 8, !dbg !262
  %i174 = load i64, ptr %i, align 8, !dbg !261, !tbaa !6
  %add175 = add i64 %i174, 2, !dbg !261
  store i64 %add175, ptr %i, align 8, !dbg !261, !tbaa !6
  br label %merge170, !dbg !261

else169:                                          ; preds = %and.merge158
  br label %merge170, !dbg !261

merge170:                                         ; preds = %else169, %then168
  %ifval176 = phi i64 [ %add175, %then168 ], [ 0, %else169 ], !dbg !261
  br label %merge150, !dbg !261

then181:                                          ; preds = %else131
  %i184 = load i64, ptr %i, align 8, !dbg !261, !tbaa !6
  %add185 = add i64 %i184, 2, !dbg !261
  %line186 = load i64, ptr %line, align 8, !dbg !261, !tbaa !6
  %call187 = call i64 @len(i64 %line186), !dbg !261
  %lt188 = icmp slt i64 %add185, %call187, !dbg !261
  %lt.i64189 = zext i1 %lt188 to i64, !dbg !261
  %cond190 = trunc i64 %lt.i64189 to i1, !dbg !261
  br i1 %cond190, label %then191, label %else192, !dbg !261

else182:                                          ; preds = %else131
  %i235 = load i64, ptr %i, align 8, !dbg !208, !tbaa !6
  %add236 = add i64 %i235, 1, !dbg !208
  store i64 %add236, ptr %i, align 8, !dbg !208, !tbaa !6
  br label %merge183, !dbg !208

merge183:                                         ; preds = %else182, %merge193
  %ifval237 = phi i64 [ %ifval234, %merge193 ], [ %add236, %else182 ], !dbg !208
  br label %merge132, !dbg !208

then191:                                          ; preds = %then181
  %line194 = load i64, ptr %line, align 8, !dbg !261, !tbaa !6
  %i195 = load i64, ptr %i, align 8, !dbg !261, !tbaa !6
  %add196 = add i64 %i195, 1, !dbg !261
  %chr197 = call i64 @byte_at(i64 %line194, i64 %add196), !dbg !261
  %eq198 = icmp eq i64 %chr197, 34, !dbg !261
  %eq.i64199 = zext i1 %eq198 to i64, !dbg !261
  %and.l200 = trunc i64 %eq.i64199 to i1, !dbg !261
  br i1 %and.l200, label %and.rhs201, label %and.merge202, !dbg !261

else192:                                          ; preds = %then181
  %state229 = load i64, ptr %state, align 8, !dbg !263, !tbaa !6
  %s.ptr230 = inttoptr i64 %state229 to ptr, !dbg !263
  %field231 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr230, i32 0, i32 3, !dbg !263
  store i64 1, ptr %field231, align 8, !dbg !263
  %i232 = load i64, ptr %i, align 8, !dbg !264, !tbaa !6
  %add233 = add i64 %i232, 1, !dbg !264
  store i64 %add233, ptr %i, align 8, !dbg !264, !tbaa !6
  br label %merge193, !dbg !264

merge193:                                         ; preds = %else192, %merge214
  %ifval234 = phi i64 [ %ifval228, %merge214 ], [ %add233, %else192 ], !dbg !264
  br label %merge183, !dbg !264

and.rhs201:                                       ; preds = %then191
  %line203 = load i64, ptr %line, align 8, !dbg !261, !tbaa !6
  %i204 = load i64, ptr %i, align 8, !dbg !261, !tbaa !6
  %add205 = add i64 %i204, 2, !dbg !261
  %chr206 = call i64 @byte_at(i64 %line203, i64 %add205), !dbg !261
  %eq207 = icmp eq i64 %chr206, 34, !dbg !261
  %eq.i64208 = zext i1 %eq207 to i64, !dbg !261
  %and.r209 = trunc i64 %eq.i64208 to i1, !dbg !261
  br label %and.merge202, !dbg !261

and.merge202:                                     ; preds = %and.rhs201, %then191
  %and210 = phi i64 [ 0, %then191 ], [ %eq.i64208, %and.rhs201 ], !dbg !261
  %cond211 = trunc i64 %and210 to i1, !dbg !261
  br i1 %cond211, label %then212, label %else213, !dbg !261

then212:                                          ; preds = %and.merge202
  %state215 = load i64, ptr %state, align 8, !dbg !265, !tbaa !6
  %s.ptr216 = inttoptr i64 %state215 to ptr, !dbg !265
  %field217 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr216, i32 0, i32 5, !dbg !265
  store i64 1, ptr %field217, align 8, !dbg !265
  %state218 = load i64, ptr %state, align 8, !dbg !266, !tbaa !6
  %s.ptr219 = inttoptr i64 %state218 to ptr, !dbg !266
  %field220 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr219, i32 0, i32 3, !dbg !266
  store i64 1, ptr %field220, align 8, !dbg !266
  %i221 = load i64, ptr %i, align 8, !dbg !267, !tbaa !6
  %add222 = add i64 %i221, 3, !dbg !267
  store i64 %add222, ptr %i, align 8, !dbg !267, !tbaa !6
  br label %merge214, !dbg !267

else213:                                          ; preds = %and.merge202
  %state223 = load i64, ptr %state, align 8, !dbg !268, !tbaa !6
  %s.ptr224 = inttoptr i64 %state223 to ptr, !dbg !268
  %field225 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr224, i32 0, i32 3, !dbg !268
  store i64 1, ptr %field225, align 8, !dbg !268
  %i226 = load i64, ptr %i, align 8, !dbg !269, !tbaa !6
  %add227 = add i64 %i226, 1, !dbg !269
  store i64 %add227, ptr %i, align 8, !dbg !269, !tbaa !6
  br label %merge214, !dbg !269

merge214:                                         ; preds = %else213, %then212
  %ifval228 = phi i64 [ %add222, %then212 ], [ %add227, %else213 ], !dbg !269
  br label %merge193, !dbg !269
}

define i64 @process_indent(i64 %0, i64 %1, i64 %2) !dbg !236 {
entry:
  %state = alloca i64, align 8, !dbg !201
  store i64 %0, ptr %state, align 8, !dbg !201
  %line = alloca i64, align 8, !dbg !201
  store i64 %1, ptr %line, align 8, !dbg !201
  %width = alloca i64, align 8, !dbg !201
  store i64 %2, ptr %width, align 8, !dbg !201
  %line1 = load i64, ptr %line, align 8, !dbg !201, !tbaa !6
  %call = call i64 @is_all_ws(i64 %line1), !dbg !201
  %cond = trunc i64 %call to i1, !dbg !201
  br i1 %cond, label %then, label %else, !dbg !201

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), !dbg !270

else:                                             ; preds = %entry
  br label %merge, !dbg !270

merge:                                            ; preds = %else
  %line2 = load i64, ptr %line, align 8, !dbg !271, !tbaa !6
  %call3 = call i64 @strip_leading(i64 %line2), !dbg !271
  %content = alloca i64, align 8, !dbg !271
  store i64 %call3, ptr %content, align 8, !dbg !271
    #dbg_declare(ptr %content, !238, !DIExpression(), !272)
  %line4 = load i64, ptr %line, align 8, !dbg !271, !tbaa !6
  %call5 = call i64 @line_closes_block(i64 %line4), !dbg !271
  %cond6 = trunc i64 %call5 to i1, !dbg !271
  br i1 %cond6, label %then7, label %else8, !dbg !271

then7:                                            ; preds = %merge
  %state10 = load i64, ptr %state, align 8, !dbg !271, !tbaa !6
  %s.ptr = inttoptr i64 %state10 to ptr, !dbg !271
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !271
  %indent_level = load i64, ptr %field, align 8, !dbg !271
  %gt = icmp sgt i64 %indent_level, 0, !dbg !271
  %gt.i64 = zext i1 %gt to i64, !dbg !271
  %cond11 = trunc i64 %gt.i64 to i1, !dbg !271
  br i1 %cond11, label %then12, label %else13, !dbg !271

else8:                                            ; preds = %merge
  br label %merge9, !dbg !273

merge9:                                           ; preds = %else8, %merge14
  %ifval22 = phi i64 [ %ifval, %merge14 ], [ 0, %else8 ], !dbg !273
  %state23 = load i64, ptr %state, align 8, !dbg !274, !tbaa !6
  %s.ptr24 = inttoptr i64 %state23 to ptr, !dbg !274
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 0, !dbg !274
  %indent_level26 = load i64, ptr %field25, align 8, !dbg !274
  %width27 = load i64, ptr %width, align 8, !dbg !274, !tbaa !6
  %call28 = call i64 @build_indent(i64 %indent_level26, i64 %width27), !dbg !274
  %indent = alloca i64, align 8, !dbg !274
  store i64 %call28, ptr %indent, align 8, !dbg !274
    #dbg_declare(ptr %indent, !239, !DIExpression(), !275)
  %line29 = load i64, ptr %line, align 8, !dbg !274, !tbaa !6
  %call30 = call i64 @line_opens_block(i64 %line29), !dbg !274
  %cond31 = trunc i64 %call30 to i1, !dbg !274
  br i1 %cond31, label %then32, label %else33, !dbg !274

then12:                                           ; preds = %then7
  %state15 = load i64, ptr %state, align 8, !dbg !273, !tbaa !6
  %s.ptr16 = inttoptr i64 %state15 to ptr, !dbg !273
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 0, !dbg !273
  %indent_level18 = load i64, ptr %field17, align 8, !dbg !273
  %sub = sub i64 %indent_level18, 1, !dbg !273
  %state19 = load i64, ptr %state, align 8, !dbg !273, !tbaa !6
  %s.ptr20 = inttoptr i64 %state19 to ptr, !dbg !273
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 0, !dbg !273
  store i64 %sub, ptr %field21, align 8, !dbg !273
  br label %merge14, !dbg !273

else13:                                           ; preds = %then7
  br label %merge14, !dbg !273

merge14:                                          ; preds = %else13, %then12
  %ifval = phi i64 [ %sub, %then12 ], [ 0, %else13 ], !dbg !273
  br label %merge9, !dbg !273

then32:                                           ; preds = %merge9
  %state35 = load i64, ptr %state, align 8, !dbg !276, !tbaa !6
  %s.ptr36 = inttoptr i64 %state35 to ptr, !dbg !276
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 0, !dbg !276
  %indent_level38 = load i64, ptr %field37, align 8, !dbg !276
  %add = add i64 %indent_level38, 1, !dbg !276
  %state39 = load i64, ptr %state, align 8, !dbg !276, !tbaa !6
  %s.ptr40 = inttoptr i64 %state39 to ptr, !dbg !276
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 0, !dbg !276
  store i64 %add, ptr %field41, align 8, !dbg !276
  br label %merge34, !dbg !276

else33:                                           ; preds = %merge9
  br label %merge34, !dbg !276

merge34:                                          ; preds = %else33, %then32
  %ifval42 = phi i64 [ %add, %then32 ], [ 0, %else33 ], !dbg !276
  %call43 = call i64 @scat(i64 %call28, i64 %call3), !dbg !235
  ret i64 %call43, !dbg !235
}

define i64 @collapse_blank_lines(i64 %0, i64 %1) !dbg !277 {
entry:
  %state = alloca i64, align 8, !dbg !223
  store i64 %0, ptr %state, align 8, !dbg !223
  %line = alloca i64, align 8, !dbg !223
  store i64 %1, ptr %line, align 8, !dbg !223
  %line1 = load i64, ptr %line, align 8, !dbg !280, !tbaa !6
  %call = call i64 @is_all_ws(i64 %line1), !dbg !280
  %blank = alloca i64, align 8, !dbg !280
  store i64 %call, ptr %blank, align 8, !dbg !280
    #dbg_declare(ptr %blank, !279, !DIExpression(), !281)
  %cond = trunc i64 %call to i1, !dbg !280
  br i1 %cond, label %then, label %else, !dbg !280

then:                                             ; preds = %entry
  %state2 = load i64, ptr %state, align 8, !dbg !280, !tbaa !6
  %s.ptr = inttoptr i64 %state2 to ptr, !dbg !280
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !280
  %prev_was_blank = load i64, ptr %field, align 8, !dbg !280
  %cond3 = trunc i64 %prev_was_blank to i1, !dbg !280
  br i1 %cond3, label %then4, label %else5, !dbg !280

else:                                             ; preds = %entry
  br label %merge, !dbg !282

merge:                                            ; preds = %else
  %state10 = load i64, ptr %state, align 8, !dbg !283, !tbaa !6
  %s.ptr11 = inttoptr i64 %state10 to ptr, !dbg !283
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 6, !dbg !283
  store i64 0, ptr %field12, align 8, !dbg !283
  ret i64 1, !dbg !284

then4:                                            ; preds = %then
  ret i64 0, !dbg !285

else5:                                            ; preds = %then
  br label %merge6, !dbg !285

merge6:                                           ; preds = %else5
  %state7 = load i64, ptr %state, align 8, !dbg !286, !tbaa !6
  %s.ptr8 = inttoptr i64 %state7 to ptr, !dbg !286
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 6, !dbg !286
  store i64 1, ptr %field9, align 8, !dbg !286
  ret i64 1, !dbg !282
}

define i64 @ensure_trailing_newline(i64 %0) !dbg !287 {
entry:
  %source = alloca i64, align 8, !dbg !284
  store i64 %0, ptr %source, align 8, !dbg !284
  %call = call i64 @fmt_newline_str(), !dbg !290
  %nl = alloca i64, align 8, !dbg !290
  store i64 %call, ptr %nl, align 8, !dbg !290
    #dbg_declare(ptr %nl, !289, !DIExpression(), !291)
  %source1 = load i64, ptr %source, align 8, !dbg !290, !tbaa !6
  %call2 = call i64 @len(i64 %source1), !dbg !290
  %eq = icmp eq i64 %call2, 0, !dbg !290
  %eq.i64 = zext i1 %eq to i64, !dbg !290
  %cond = trunc i64 %eq.i64 to i1, !dbg !290
  br i1 %cond, label %then, label %else, !dbg !290

then:                                             ; preds = %entry
  ret i64 %call, !dbg !292

else:                                             ; preds = %entry
  br label %merge, !dbg !292

merge:                                            ; preds = %else
  %source3 = load i64, ptr %source, align 8, !dbg !292, !tbaa !6
  %source4 = load i64, ptr %source, align 8, !dbg !292, !tbaa !6
  %call5 = call i64 @len(i64 %source4), !dbg !292
  %sub = sub i64 %call5, 1, !dbg !292
  %chr = call i64 @byte_at(i64 %source3, i64 %sub), !dbg !292
  %eq6 = icmp eq i64 %chr, 10, !dbg !292
  %eq.i647 = zext i1 %eq6 to i64, !dbg !292
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !292
  br i1 %cond8, label %then9, label %else10, !dbg !292

then9:                                            ; preds = %merge
  %source12 = load i64, ptr %source, align 8, !dbg !293, !tbaa !6
  ret i64 %source12, !dbg !293

else10:                                           ; preds = %merge
  br label %merge11, !dbg !293

merge11:                                          ; preds = %else10
  %source13 = load i64, ptr %source, align 8, !dbg !294, !tbaa !6
  %call14 = call i64 @scat(i64 %source13, i64 %call), !dbg !294
  ret i64 %call14, !dbg !294
}

define i64 @format_mode_name(i64 %0) !dbg !295 {
entry:
  %mode = alloca i64, align 8, !dbg !294
  store i64 %0, ptr %mode, align 8, !dbg !294
  %mode1 = load i64, ptr %mode, align 8, !dbg !294, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !294
  store i64 0, ptr %match.res, align 8, !dbg !294
  %tag = and i64 %mode1, 255, !dbg !294
  %match.cmp = icmp eq i64 %tag, 0, !dbg !294
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !294

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !296
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), !dbg !297

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), !dbg !298

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !298
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !298

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), !dbg !299

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !299
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !299

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), !dbg !296
}

define i64 @count_changes(i64 %0, i64 %1) !dbg !300 {
entry:
  %original = alloca i64, align 8, !dbg !297
  store i64 %0, ptr %original, align 8, !dbg !297
  %formatted = alloca i64, align 8, !dbg !297
  store i64 %1, ptr %formatted, align 8, !dbg !297
  %original1 = load i64, ptr %original, align 8, !dbg !307, !tbaa !6
  %call = call i64 @split_lines(i64 %original1), !dbg !307
  %orig_lines = alloca i64, align 8, !dbg !307
  store i64 %call, ptr %orig_lines, align 8, !dbg !307
    #dbg_declare(ptr %orig_lines, !302, !DIExpression(), !308)
  %formatted2 = load i64, ptr %formatted, align 8, !dbg !309, !tbaa !6
  %call3 = call i64 @split_lines(i64 %formatted2), !dbg !309
  %fmt_lines = alloca i64, align 8, !dbg !309
  store i64 %call3, ptr %fmt_lines, align 8, !dbg !309
    #dbg_declare(ptr %fmt_lines, !303, !DIExpression(), !310)
  %changes = alloca i64, align 8, !dbg !311
  store i64 0, ptr %changes, align 8, !dbg !311, !tbaa !6
    #dbg_declare(ptr %changes, !304, !DIExpression(), !312)
  %max_len = alloca i64, align 8, !dbg !313
  %call4 = call i64 @List.len(i64 %call), !dbg !313
  store i64 %call4, ptr %max_len, align 8, !dbg !313, !tbaa !6
    #dbg_declare(ptr %max_len, !305, !DIExpression(), !314)
  %call5 = call i64 @List.len(i64 %call3), !dbg !313
  %max_len6 = load i64, ptr %max_len, align 8, !dbg !313, !tbaa !6
  %gt = icmp sgt i64 %call5, %max_len6, !dbg !313
  %gt.i64 = zext i1 %gt to i64, !dbg !313
  %cond = trunc i64 %gt.i64 to i1, !dbg !313
  br i1 %cond, label %then, label %else, !dbg !313

then:                                             ; preds = %entry
  %call7 = call i64 @List.len(i64 %call3), !dbg !315
  store i64 %call7, ptr %max_len, align 8, !dbg !315, !tbaa !6
  br label %merge, !dbg !315

else:                                             ; preds = %entry
  br label %merge, !dbg !315

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call7, %then ], [ 0, %else ], !dbg !315
  %i = alloca i64, align 8, !dbg !316
  store i64 0, ptr %i, align 8, !dbg !316, !tbaa !6
    #dbg_declare(ptr %i, !306, !DIExpression(), !317)
  br label %while.cond, !dbg !318

while.cond:                                       ; preds = %merge16, %merge
  %i8 = load i64, ptr %i, align 8, !dbg !318, !tbaa !6
  %max_len9 = load i64, ptr %max_len, align 8, !dbg !318, !tbaa !6
  %lt = icmp slt i64 %i8, %max_len9, !dbg !318
  %lt.i64 = zext i1 %lt to i64, !dbg !318
  %cond10 = trunc i64 %lt.i64 to i1, !dbg !318
  br i1 %cond10, label %while.body, label %while.end, !dbg !318

while.body:                                       ; preds = %while.cond
  %i11 = load i64, ptr %i, align 8, !dbg !318, !tbaa !6
  %call12 = call i64 @List.len(i64 %call), !dbg !318
  %ge = icmp sge i64 %i11, %call12, !dbg !318
  %ge.i64 = zext i1 %ge to i64, !dbg !318
  %cond13 = trunc i64 %ge.i64 to i1, !dbg !318
  br i1 %cond13, label %then14, label %else15, !dbg !318

while.end:                                        ; preds = %while.cond
  %changes42 = load i64, ptr %changes, align 8, !dbg !319, !tbaa !6
  ret i64 %changes42, !dbg !319

then14:                                           ; preds = %while.body
  %changes17 = load i64, ptr %changes, align 8, !dbg !320, !tbaa !6
  %add = add i64 %changes17, 1, !dbg !320
  store i64 %add, ptr %changes, align 8, !dbg !320, !tbaa !6
  br label %merge16, !dbg !320

else15:                                           ; preds = %while.body
  %i18 = load i64, ptr %i, align 8, !dbg !320, !tbaa !6
  %call19 = call i64 @List.len(i64 %call3), !dbg !320
  %ge20 = icmp sge i64 %i18, %call19, !dbg !320
  %ge.i6421 = zext i1 %ge20 to i64, !dbg !320
  %cond22 = trunc i64 %ge.i6421 to i1, !dbg !320
  br i1 %cond22, label %then23, label %else24, !dbg !320

merge16:                                          ; preds = %merge25, %then14
  %ifval39 = phi i64 [ %add, %then14 ], [ %ifval38, %merge25 ], !dbg !321
  %i40 = load i64, ptr %i, align 8, !dbg !322, !tbaa !6
  %add41 = add i64 %i40, 1, !dbg !322
  store i64 %add41, ptr %i, align 8, !dbg !322, !tbaa !6
  br label %while.cond, !dbg !322

then23:                                           ; preds = %else15
  %changes26 = load i64, ptr %changes, align 8, !dbg !323, !tbaa !6
  %add27 = add i64 %changes26, 1, !dbg !323
  store i64 %add27, ptr %changes, align 8, !dbg !323, !tbaa !6
  br label %merge25, !dbg !323

else24:                                           ; preds = %else15
  %i28 = load i64, ptr %i, align 8, !dbg !323, !tbaa !6
  %idx = call i64 @List.__index(i64 %call, i64 %i28), !dbg !323
  %i29 = load i64, ptr %i, align 8, !dbg !323, !tbaa !6
  %idx30 = call i64 @List.__index(i64 %call3, i64 %i29), !dbg !323
  %ne = icmp ne i64 %idx, %idx30, !dbg !323
  %ne.i64 = zext i1 %ne to i64, !dbg !323
  %cond31 = trunc i64 %ne.i64 to i1, !dbg !323
  br i1 %cond31, label %then32, label %else33, !dbg !323

merge25:                                          ; preds = %merge34, %then23
  %ifval38 = phi i64 [ %add27, %then23 ], [ %ifval37, %merge34 ], !dbg !321
  br label %merge16, !dbg !321

then32:                                           ; preds = %else24
  %changes35 = load i64, ptr %changes, align 8, !dbg !321, !tbaa !6
  %add36 = add i64 %changes35, 1, !dbg !321
  store i64 %add36, ptr %changes, align 8, !dbg !321, !tbaa !6
  br label %merge34, !dbg !321

else33:                                           ; preds = %else24
  br label %merge34, !dbg !321

merge34:                                          ; preds = %else33, %then32
  %ifval37 = phi i64 [ %add36, %then32 ], [ 0, %else33 ], !dbg !321
  br label %merge25, !dbg !321
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define i64 @validate_format_result(i64 %0) !dbg !324 {
entry:
  %result = alloca i64, align 8, !dbg !319
  store i64 %0, ptr %result, align 8, !dbg !319
  %result1 = load i64, ptr %result, align 8, !dbg !319, !tbaa !6
  %s.ptr = inttoptr i64 %result1 to ptr, !dbg !319
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !319
  %lines_changed = load i64, ptr %field, align 8, !dbg !319
  %lt = icmp slt i64 %lines_changed, 0, !dbg !319
  %lt.i64 = zext i1 %lt to i64, !dbg !319
  %cond = trunc i64 %lt.i64 to i1, !dbg !319
  br i1 %cond, label %then, label %else, !dbg !319

then:                                             ; preds = %entry
  ret i64 0, !dbg !325

else:                                             ; preds = %entry
  br label %merge, !dbg !325

merge:                                            ; preds = %else
  %result2 = load i64, ptr %result, align 8, !dbg !325, !tbaa !6
  %s.ptr3 = inttoptr i64 %result2 to ptr, !dbg !325
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !325
  %changed = load i64, ptr %field4, align 8, !dbg !325
  %and.l = trunc i64 %changed to i1, !dbg !325
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !325

and.rhs:                                          ; preds = %merge
  %result5 = load i64, ptr %result, align 8, !dbg !325, !tbaa !6
  %s.ptr6 = inttoptr i64 %result5 to ptr, !dbg !325
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !325
  %lines_changed8 = load i64, ptr %field7, align 8, !dbg !325
  %eq = icmp eq i64 %lines_changed8, 0, !dbg !325
  %eq.i64 = zext i1 %eq to i64, !dbg !325
  %and.r = trunc i64 %eq.i64 to i1, !dbg !325
  br label %and.merge, !dbg !325

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %eq.i64, %and.rhs ], !dbg !325
  %and.l9 = trunc i64 %and to i1, !dbg !325
  br i1 %and.l9, label %and.rhs10, label %and.merge11, !dbg !325

and.rhs10:                                        ; preds = %and.merge
  %result12 = load i64, ptr %result, align 8, !dbg !325, !tbaa !6
  %s.ptr13 = inttoptr i64 %result12 to ptr, !dbg !325
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 3, !dbg !325
  %error_message = load i64, ptr %field14, align 8, !dbg !325
  %streq = call i64 @str_eq(i64 %error_message, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !325
  %and.r15 = trunc i64 %streq to i1, !dbg !325
  br label %and.merge11, !dbg !325

and.merge11:                                      ; preds = %and.rhs10, %and.merge
  %and16 = phi i64 [ 0, %and.merge ], [ %streq, %and.rhs10 ], !dbg !325
  %cond17 = trunc i64 %and16 to i1, !dbg !325
  br i1 %cond17, label %then18, label %else19, !dbg !325

then18:                                           ; preds = %and.merge11
  ret i64 0, !dbg !326

else19:                                           ; preds = %and.merge11
  br label %merge20, !dbg !326

merge20:                                          ; preds = %else19
  ret i64 1, !dbg !327
}

declare i64 @str_eq(i64, i64)

define i64 @format_source(i64 %0) !dbg !328 {
entry:
  %source = alloca i64, align 8, !dbg !327
  store i64 %0, ptr %source, align 8, !dbg !327
  %result = alloca i64, align 8, !dbg !340
  %call = call i64 @new_format_result(), !dbg !340
  store i64 %call, ptr %result, align 8, !dbg !340, !tbaa !6
    #dbg_declare(ptr %result, !330, !DIExpression(), !341)
  %source1 = load i64, ptr %source, align 8, !dbg !340, !tbaa !6
  %call2 = call i64 @len(i64 %source1), !dbg !340
  %eq = icmp eq i64 %call2, 0, !dbg !340
  %eq.i64 = zext i1 %eq to i64, !dbg !340
  %cond = trunc i64 %eq.i64 to i1, !dbg !340
  br i1 %cond, label %then, label %else, !dbg !340

then:                                             ; preds = %entry
  %result3 = load i64, ptr %result, align 8, !dbg !342, !tbaa !6
  %s.ptr = inttoptr i64 %result3 to ptr, !dbg !342
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !342
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !342
  %result4 = load i64, ptr %result, align 8, !dbg !343, !tbaa !6
  %s.ptr5 = inttoptr i64 %result4 to ptr, !dbg !343
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !343
  store i64 1, ptr %field6, align 8, !dbg !343
  %result7 = load i64, ptr %result, align 8, !dbg !344, !tbaa !6
  %s.ptr8 = inttoptr i64 %result7 to ptr, !dbg !344
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !344
  store i64 1, ptr %field9, align 8, !dbg !344
  %result10 = load i64, ptr %result, align 8, !dbg !345, !tbaa !6
  ret i64 %result10, !dbg !345

else:                                             ; preds = %entry
  br label %merge, !dbg !345

merge:                                            ; preds = %else
  %state = alloca i64, align 8, !dbg !346
  %call11 = call i64 @new_formatter_state(), !dbg !346
  store i64 %call11, ptr %state, align 8, !dbg !346, !tbaa !6
    #dbg_declare(ptr %state, !331, !DIExpression(), !347)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !348
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !348
  store i64 4, ptr %field12, align 8, !dbg !348
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !348
  store i64 100, ptr %field13, align 8, !dbg !348
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !348
  store i64 1, ptr %field14, align 8, !dbg !348
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !348
  store i64 1, ptr %field15, align 8, !dbg !348
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !348
  store i64 0, ptr %field16, align 8, !dbg !348
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !348
  store i64 1, ptr %field17, align 8, !dbg !348
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !348
  %config = alloca i64, align 8, !dbg !348
  store i64 %struct.i64, ptr %config, align 8, !dbg !348
    #dbg_declare(ptr %config, !332, !DIExpression(), !349)
  %source18 = load i64, ptr %source, align 8, !dbg !350, !tbaa !6
  %call19 = call i64 @split_lines(i64 %source18), !dbg !350
  %lines = alloca i64, align 8, !dbg !350
  store i64 %call19, ptr %lines, align 8, !dbg !350
    #dbg_declare(ptr %lines, !333, !DIExpression(), !351)
  %out_lines = alloca i64, align 8, !dbg !352
  %call20 = call i64 @List.new(), !dbg !352
  store i64 %call20, ptr %out_lines, align 8, !dbg !352, !tbaa !6
    #dbg_declare(ptr %out_lines, !334, !DIExpression(), !353)
  %i = alloca i64, align 8, !dbg !354
  store i64 0, ptr %i, align 8, !dbg !354, !tbaa !6
    #dbg_declare(ptr %i, !335, !DIExpression(), !355)
  br label %while.cond, !dbg !356

while.cond:                                       ; preds = %merge34, %merge
  %i21 = load i64, ptr %i, align 8, !dbg !356, !tbaa !6
  %call22 = call i64 @List.len(i64 %call19), !dbg !356
  %lt = icmp slt i64 %i21, %call22, !dbg !356
  %lt.i64 = zext i1 %lt to i64, !dbg !356
  %cond23 = trunc i64 %lt.i64 to i1, !dbg !356
  br i1 %cond23, label %while.body, label %while.end, !dbg !356

while.body:                                       ; preds = %while.cond
  %i24 = load i64, ptr %i, align 8, !dbg !357, !tbaa !6
  %idx = call i64 @List.__index(i64 %call19, i64 %i24), !dbg !357
  %line = alloca i64, align 8, !dbg !357
  store i64 %idx, ptr %line, align 8, !dbg !357
    #dbg_declare(ptr %line, !336, !DIExpression(), !358)
  %state25 = load i64, ptr %state, align 8, !dbg !357, !tbaa !6
  %s.ptr26 = inttoptr i64 %state25 to ptr, !dbg !357
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 5, !dbg !357
  %in_triple_string = load i64, ptr %field27, align 8, !dbg !357
  %or.l = trunc i64 %in_triple_string to i1, !dbg !357
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !357

while.end:                                        ; preds = %while.cond
  %output = alloca i64, align 8, !dbg !359
  %out_lines61 = load i64, ptr %out_lines, align 8, !dbg !359, !tbaa !6
  %call62 = call i64 @join_lines(i64 %out_lines61), !dbg !359
  store i64 %call62, ptr %output, align 8, !dbg !359, !tbaa !6
    #dbg_declare(ptr %output, !338, !DIExpression(), !360)
  %output63 = load i64, ptr %output, align 8, !dbg !361, !tbaa !6
  %call64 = call i64 @ensure_trailing_newline(i64 %output63), !dbg !361
  store i64 %call64, ptr %output, align 8, !dbg !361, !tbaa !6
  %source65 = load i64, ptr %source, align 8, !dbg !362, !tbaa !6
  %output66 = load i64, ptr %output, align 8, !dbg !362, !tbaa !6
  %call67 = call i64 @count_changes(i64 %source65, i64 %output66), !dbg !362
  %changes = alloca i64, align 8, !dbg !362
  store i64 %call67, ptr %changes, align 8, !dbg !362
    #dbg_declare(ptr %changes, !339, !DIExpression(), !363)
  %output68 = load i64, ptr %output, align 8, !dbg !364, !tbaa !6
  %result69 = load i64, ptr %result, align 8, !dbg !364, !tbaa !6
  %s.ptr70 = inttoptr i64 %result69 to ptr, !dbg !364
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 0, !dbg !364
  store i64 %output68, ptr %field71, align 8, !dbg !364
  %result72 = load i64, ptr %result, align 8, !dbg !365, !tbaa !6
  %s.ptr73 = inttoptr i64 %result72 to ptr, !dbg !365
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 2, !dbg !365
  store i64 %call67, ptr %field74, align 8, !dbg !365
  %gt = icmp sgt i64 %call67, 0, !dbg !365
  %gt.i64 = zext i1 %gt to i64, !dbg !365
  %cond75 = trunc i64 %gt.i64 to i1, !dbg !365
  br i1 %cond75, label %then76, label %else77, !dbg !365

or.rhs:                                           ; preds = %while.body
  %state28 = load i64, ptr %state, align 8, !dbg !357, !tbaa !6
  %s.ptr29 = inttoptr i64 %state28 to ptr, !dbg !357
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 1, !dbg !357
  %in_block_comment = load i64, ptr %field30, align 8, !dbg !357
  br label %or.merge, !dbg !357

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %in_block_comment, %or.rhs ], !dbg !357
  %cond31 = trunc i64 %or to i1, !dbg !357
  br i1 %cond31, label %then32, label %else33, !dbg !357

then32:                                           ; preds = %or.merge
  %out_lines35 = load i64, ptr %out_lines, align 8, !dbg !357, !tbaa !6
  %state36 = load i64, ptr %state, align 8, !dbg !357, !tbaa !6
  %ref = load ptr, ptr %state, align 8, !dbg !357, !tbaa !366
  %call37 = call i64 @format_line(ptr %ref, i64 %idx, i64 %struct.i64), !dbg !357
  %call38 = call i64 @List.push(i64 %out_lines35, i64 %call37), !dbg !357
  br label %merge34, !dbg !357

else33:                                           ; preds = %or.merge
  %state39 = load i64, ptr %state, align 8, !dbg !368, !tbaa !6
  %ref40 = load ptr, ptr %state, align 8, !dbg !368, !tbaa !366
  %call41 = call i64 @collapse_blank_lines(ptr %ref40, i64 %idx), !dbg !368
  %keep = alloca i64, align 8, !dbg !368
  store i64 %call41, ptr %keep, align 8, !dbg !368
    #dbg_declare(ptr %keep, !337, !DIExpression(), !369)
  %cond42 = trunc i64 %call41 to i1, !dbg !368
  br i1 %cond42, label %then43, label %else44, !dbg !368

merge34:                                          ; preds = %merge45, %then32
  %ifval59 = phi i64 [ %call38, %then32 ], [ %ifval58, %merge45 ], !dbg !368
  %i60 = load i64, ptr %i, align 8, !dbg !370, !tbaa !6
  %add = add i64 %i60, 1, !dbg !370
  store i64 %add, ptr %i, align 8, !dbg !370, !tbaa !6
  br label %while.cond, !dbg !370

then43:                                           ; preds = %else33
  %call46 = call i64 @is_all_ws(i64 %idx), !dbg !368
  %cond47 = trunc i64 %call46 to i1, !dbg !368
  br i1 %cond47, label %then48, label %else49, !dbg !368

else44:                                           ; preds = %else33
  br label %merge45, !dbg !368

merge45:                                          ; preds = %else44, %merge50
  %ifval58 = phi i64 [ %ifval, %merge50 ], [ 0, %else44 ], !dbg !368
  br label %merge34, !dbg !368

then48:                                           ; preds = %then43
  %out_lines51 = load i64, ptr %out_lines, align 8, !dbg !368, !tbaa !6
  %call52 = call i64 @List.push(i64 %out_lines51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !368
  br label %merge50, !dbg !368

else49:                                           ; preds = %then43
  %out_lines53 = load i64, ptr %out_lines, align 8, !dbg !368, !tbaa !6
  %state54 = load i64, ptr %state, align 8, !dbg !368, !tbaa !6
  %ref55 = load ptr, ptr %state, align 8, !dbg !368, !tbaa !366
  %call56 = call i64 @format_line(ptr %ref55, i64 %idx, i64 %struct.i64), !dbg !368
  %call57 = call i64 @List.push(i64 %out_lines53, i64 %call56), !dbg !368
  br label %merge50, !dbg !368

merge50:                                          ; preds = %else49, %then48
  %ifval = phi i64 [ %call52, %then48 ], [ %call57, %else49 ], !dbg !368
  br label %merge45, !dbg !368

then76:                                           ; preds = %while.end
  %result79 = load i64, ptr %result, align 8, !dbg !371, !tbaa !6
  %s.ptr80 = inttoptr i64 %result79 to ptr, !dbg !371
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr80, i32 0, i32 1, !dbg !371
  store i64 1, ptr %field81, align 8, !dbg !371
  br label %merge78, !dbg !371

else77:                                           ; preds = %while.end
  br label %merge78, !dbg !371

merge78:                                          ; preds = %else77, %then76
  %ifval82 = phi i64 [ 1, %then76 ], [ 0, %else77 ], !dbg !371
  %result83 = load i64, ptr %result, align 8, !dbg !372, !tbaa !6
  ret i64 %result83, !dbg !372
}

define i64 @fmt_format(i64 %0) !dbg !373 {
entry:
  %source = alloca i64, align 8, !dbg !372
  store i64 %0, ptr %source, align 8, !dbg !372
  %source1 = load i64, ptr %source, align 8, !dbg !393, !tbaa !6
  %call = call i64 @len(i64 %source1), !dbg !393
  %slen = alloca i64, align 8, !dbg !393
  store i64 %call, ptr %slen, align 8, !dbg !393
    #dbg_declare(ptr %slen, !375, !DIExpression(), !394)
  %call2 = call i64 @fmt_newline_str(), !dbg !395
  %nl = alloca i64, align 8, !dbg !395
  store i64 %call2, ptr %nl, align 8, !dbg !395
    #dbg_declare(ptr %nl, !376, !DIExpression(), !396)
  %eq = icmp eq i64 %call, 0, !dbg !395
  %eq.i64 = zext i1 %eq to i64, !dbg !395
  %cond = trunc i64 %eq.i64 to i1, !dbg !395
  br i1 %cond, label %then, label %else, !dbg !395

then:                                             ; preds = %entry
  ret i64 %call2, !dbg !397

else:                                             ; preds = %entry
  br label %merge, !dbg !397

merge:                                            ; preds = %else
  %state = alloca i64, align 8, !dbg !398
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !398
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !398
  store i64 0, ptr %field, align 8, !dbg !398
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !398
  store i64 0, ptr %field3, align 8, !dbg !398
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !398
  store i64 0, ptr %field4, align 8, !dbg !398
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !398
  store i64 0, ptr %field5, align 8, !dbg !398
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !398
  store i64 0, ptr %field6, align 8, !dbg !398
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !398
  store i64 0, ptr %field7, align 8, !dbg !398
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !398
  store i64 0, ptr %field8, align 8, !dbg !398
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !398
  store i64 -1, ptr %field9, align 8, !dbg !398
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !398
  store i64 %struct.i64, ptr %state, align 8, !dbg !398, !tbaa !6
    #dbg_declare(ptr %state, !377, !DIExpression(), !399)
  %indent_lvl = alloca i64, align 8, !dbg !400
  store i64 0, ptr %indent_lvl, align 8, !dbg !400, !tbaa !6
    #dbg_declare(ptr %indent_lvl, !378, !DIExpression(), !401)
  %output = alloca i64, align 8, !dbg !402
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), ptr %output, align 8, !dbg !402, !tbaa !6
    #dbg_declare(ptr %output, !379, !DIExpression(), !403)
  %start = alloca i64, align 8, !dbg !404
  store i64 0, ptr %start, align 8, !dbg !404, !tbaa !6
    #dbg_declare(ptr %start, !380, !DIExpression(), !405)
  %first = alloca i64, align 8, !dbg !406
  store i64 1, ptr %first, align 8, !dbg !406, !tbaa !6
    #dbg_declare(ptr %first, !381, !DIExpression(), !407)
  %prev_blank = alloca i64, align 8, !dbg !408
  store i64 0, ptr %prev_blank, align 8, !dbg !408, !tbaa !6
    #dbg_declare(ptr %prev_blank, !382, !DIExpression(), !409)
  %i = alloca i64, align 8, !dbg !410
  store i64 0, ptr %i, align 8, !dbg !410, !tbaa !6
    #dbg_declare(ptr %i, !383, !DIExpression(), !411)
  br label %while.cond, !dbg !412

while.cond:                                       ; preds = %merge19, %merge
  %i10 = load i64, ptr %i, align 8, !dbg !412, !tbaa !6
  %lt = icmp slt i64 %i10, %call, !dbg !412
  %lt.i64 = zext i1 %lt to i64, !dbg !412
  %cond11 = trunc i64 %lt.i64 to i1, !dbg !412
  br i1 %cond11, label %while.body, label %while.end, !dbg !412

while.body:                                       ; preds = %while.cond
  %source12 = load i64, ptr %source, align 8, !dbg !412, !tbaa !6
  %i13 = load i64, ptr %i, align 8, !dbg !412, !tbaa !6
  %chr = call i64 @byte_at(i64 %source12, i64 %i13), !dbg !412
  %eq14 = icmp eq i64 %chr, 10, !dbg !412
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !412
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !412
  br i1 %cond16, label %then17, label %else18, !dbg !412

while.end:                                        ; preds = %while.cond
  %start127 = load i64, ptr %start, align 8, !dbg !413, !tbaa !6
  %lt128 = icmp slt i64 %start127, %call, !dbg !413
  %lt.i64129 = zext i1 %lt128 to i64, !dbg !413
  %cond130 = trunc i64 %lt.i64129 to i1, !dbg !413
  br i1 %cond130, label %then131, label %else132, !dbg !413

then17:                                           ; preds = %while.body
  %source20 = load i64, ptr %source, align 8, !dbg !414, !tbaa !6
  %start21 = load i64, ptr %start, align 8, !dbg !414, !tbaa !6
  %i22 = load i64, ptr %i, align 8, !dbg !414, !tbaa !6
  %call23 = call i64 @slice(i64 %source20, i64 %start21, i64 %i22), !dbg !414
  %line = alloca i64, align 8, !dbg !414
  store i64 %call23, ptr %line, align 8, !dbg !414
    #dbg_declare(ptr %line, !384, !DIExpression(), !415)
  %state24 = load i64, ptr %state, align 8, !dbg !416, !tbaa !6
  %ref = load ptr, ptr %state, align 8, !dbg !416, !tbaa !366
  %call25 = call i64 @fmt_process_line(ptr %ref, i64 %call23), !dbg !416
  %content = alloca i64, align 8, !dbg !416
  store i64 %call25, ptr %content, align 8, !dbg !416
    #dbg_declare(ptr %content, !385, !DIExpression(), !417)
  %streq = call i64 @str_eq(i64 %call25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !416
  %cond26 = trunc i64 %streq to i1, !dbg !416
  br i1 %cond26, label %then27, label %else28, !dbg !416

else18:                                           ; preds = %while.body
  %i124 = load i64, ptr %i, align 8, !dbg !413, !tbaa !6
  %add125 = add i64 %i124, 1, !dbg !413
  store i64 %add125, ptr %i, align 8, !dbg !413, !tbaa !6
  br label %merge19, !dbg !413

merge19:                                          ; preds = %else18, %merge29
  %ifval126 = phi i64 [ %ifval123, %merge29 ], [ %add125, %else18 ], !dbg !413
  br label %while.cond, !dbg !413

then27:                                           ; preds = %then17
  %prev_blank30 = load i64, ptr %prev_blank, align 8, !dbg !416, !tbaa !6
  %not.cmp = icmp eq i64 %prev_blank30, 0, !dbg !416
  %not = zext i1 %not.cmp to i64, !dbg !416
  %cond31 = trunc i64 %not to i1, !dbg !416
  br i1 %cond31, label %then32, label %else33, !dbg !416

else28:                                           ; preds = %then17
  store i64 0, ptr %prev_blank, align 8, !dbg !418, !tbaa !6
  %state48 = load i64, ptr %state, align 8, !dbg !418, !tbaa !6
  %s.ptr = inttoptr i64 %state48 to ptr, !dbg !418
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !418
  %in_triple_string = load i64, ptr %field49, align 8, !dbg !418
  %or.l = trunc i64 %in_triple_string to i1, !dbg !418
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !418

merge29:                                          ; preds = %merge56, %merge34
  %ifval123 = phi i64 [ %add47, %merge34 ], [ %ifval122, %merge56 ], !dbg !419
  br label %merge19, !dbg !419

then32:                                           ; preds = %then27
  store i64 1, ptr %prev_blank, align 8, !dbg !420, !tbaa !6
  %first35 = load i64, ptr %first, align 8, !dbg !420, !tbaa !6
  %not.cmp36 = icmp eq i64 %first35, 0, !dbg !420
  %not37 = zext i1 %not.cmp36 to i64, !dbg !420
  %cond38 = trunc i64 %not37 to i1, !dbg !420
  br i1 %cond38, label %then39, label %else40, !dbg !420

else33:                                           ; preds = %then27
  br label %merge34, !dbg !421

merge34:                                          ; preds = %else33, %merge41
  %ifval44 = phi i64 [ %ifval, %merge41 ], [ 0, %else33 ], !dbg !421
  %i45 = load i64, ptr %i, align 8, !dbg !422, !tbaa !6
  %add = add i64 %i45, 1, !dbg !422
  store i64 %add, ptr %start, align 8, !dbg !422, !tbaa !6
  %i46 = load i64, ptr %i, align 8, !dbg !423, !tbaa !6
  %add47 = add i64 %i46, 1, !dbg !423
  store i64 %add47, ptr %i, align 8, !dbg !423, !tbaa !6
  br label %merge29, !dbg !423

then39:                                           ; preds = %then32
  %output42 = load i64, ptr %output, align 8, !dbg !421, !tbaa !6
  %call43 = call i64 @scat(i64 %output42, i64 %call2), !dbg !421
  store i64 %call43, ptr %output, align 8, !dbg !421, !tbaa !6
  br label %merge41, !dbg !421

else40:                                           ; preds = %then32
  br label %merge41, !dbg !421

merge41:                                          ; preds = %else40, %then39
  %ifval = phi i64 [ %call43, %then39 ], [ 0, %else40 ], !dbg !421
  br label %merge34, !dbg !421

or.rhs:                                           ; preds = %else28
  %state50 = load i64, ptr %state, align 8, !dbg !418, !tbaa !6
  %s.ptr51 = inttoptr i64 %state50 to ptr, !dbg !418
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 1, !dbg !418
  %in_block_comment = load i64, ptr %field52, align 8, !dbg !418
  br label %or.merge, !dbg !418

or.merge:                                         ; preds = %or.rhs, %else28
  %or = phi i64 [ 1, %else28 ], [ %in_block_comment, %or.rhs ], !dbg !418
  %cond53 = trunc i64 %or to i1, !dbg !418
  br i1 %cond53, label %then54, label %else55, !dbg !418

then54:                                           ; preds = %or.merge
  %first57 = load i64, ptr %first, align 8, !dbg !418, !tbaa !6
  %cond58 = trunc i64 %first57 to i1, !dbg !418
  br i1 %cond58, label %then59, label %else60, !dbg !418

else55:                                           ; preds = %or.merge
  %call70 = call i64 @line_closes_block(i64 %call23), !dbg !424
  %cond71 = trunc i64 %call70 to i1, !dbg !424
  br i1 %cond71, label %then72, label %else73, !dbg !424

merge56:                                          ; preds = %merge111, %merge61
  %ifval122 = phi i64 [ %add69, %merge61 ], [ %add121, %merge111 ], !dbg !419
  br label %merge29, !dbg !419

then59:                                           ; preds = %then54
  store i64 %call25, ptr %output, align 8, !dbg !425, !tbaa !6
  store i64 0, ptr %first, align 8, !dbg !426, !tbaa !6
  br label %merge61, !dbg !426

else60:                                           ; preds = %then54
  %output62 = load i64, ptr %output, align 8, !dbg !427, !tbaa !6
  %call63 = call i64 @scat(i64 %output62, i64 %call2), !dbg !427
  %call64 = call i64 @scat(i64 %call63, i64 %call25), !dbg !427
  store i64 %call64, ptr %output, align 8, !dbg !427, !tbaa !6
  br label %merge61, !dbg !427

merge61:                                          ; preds = %else60, %then59
  %ifval65 = phi i64 [ 0, %then59 ], [ %call64, %else60 ], !dbg !427
  %i66 = load i64, ptr %i, align 8, !dbg !428, !tbaa !6
  %add67 = add i64 %i66, 1, !dbg !428
  store i64 %add67, ptr %start, align 8, !dbg !428, !tbaa !6
  %i68 = load i64, ptr %i, align 8, !dbg !424, !tbaa !6
  %add69 = add i64 %i68, 1, !dbg !424
  store i64 %add69, ptr %i, align 8, !dbg !424, !tbaa !6
  br label %merge56, !dbg !424

then72:                                           ; preds = %else55
  %indent_lvl75 = load i64, ptr %indent_lvl, align 8, !dbg !424, !tbaa !6
  %gt = icmp sgt i64 %indent_lvl75, 0, !dbg !424
  %gt.i64 = zext i1 %gt to i64, !dbg !424
  %cond76 = trunc i64 %gt.i64 to i1, !dbg !424
  br i1 %cond76, label %then77, label %else78, !dbg !424

else73:                                           ; preds = %else55
  br label %merge74, !dbg !429

merge74:                                          ; preds = %else73, %merge79
  %ifval82 = phi i64 [ %ifval81, %merge79 ], [ 0, %else73 ], !dbg !429
  %indent_lvl83 = load i64, ptr %indent_lvl, align 8, !dbg !430, !tbaa !6
  %cur_indent = alloca i64, align 8, !dbg !430
  store i64 %indent_lvl83, ptr %cur_indent, align 8, !dbg !430
    #dbg_declare(ptr %cur_indent, !386, !DIExpression(), !431)
  %call84 = call i64 @line_opens_block(i64 %call23), !dbg !430
  %cond85 = trunc i64 %call84 to i1, !dbg !430
  br i1 %cond85, label %then86, label %else87, !dbg !430

then77:                                           ; preds = %then72
  %indent_lvl80 = load i64, ptr %indent_lvl, align 8, !dbg !429, !tbaa !6
  %sub = sub i64 %indent_lvl80, 1, !dbg !429
  store i64 %sub, ptr %indent_lvl, align 8, !dbg !429, !tbaa !6
  br label %merge79, !dbg !429

else78:                                           ; preds = %then72
  br label %merge79, !dbg !429

merge79:                                          ; preds = %else78, %then77
  %ifval81 = phi i64 [ %sub, %then77 ], [ 0, %else78 ], !dbg !429
  br label %merge74, !dbg !429

then86:                                           ; preds = %merge74
  %indent_lvl89 = load i64, ptr %indent_lvl, align 8, !dbg !432, !tbaa !6
  %add90 = add i64 %indent_lvl89, 1, !dbg !432
  store i64 %add90, ptr %indent_lvl, align 8, !dbg !432, !tbaa !6
  br label %merge88, !dbg !432

else87:                                           ; preds = %merge74
  br label %merge88, !dbg !432

merge88:                                          ; preds = %else87, %then86
  %ifval91 = phi i64 [ %add90, %then86 ], [ 0, %else87 ], !dbg !432
  %formatted = alloca i64, align 8, !dbg !433
  store i64 %call25, ptr %formatted, align 8, !dbg !433, !tbaa !6
    #dbg_declare(ptr %formatted, !387, !DIExpression(), !434)
  %gt92 = icmp sgt i64 %indent_lvl83, 0, !dbg !433
  %gt.i6493 = zext i1 %gt92 to i64, !dbg !433
  %cond94 = trunc i64 %gt.i6493 to i1, !dbg !433
  br i1 %cond94, label %then95, label %else96, !dbg !433

then95:                                           ; preds = %merge88
  %streq98 = call i64 @str_eq(i64 %call25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !433
  %strne.cmp = icmp eq i64 %streq98, 0, !dbg !433
  %strne = zext i1 %strne.cmp to i64, !dbg !433
  %cond99 = trunc i64 %strne to i1, !dbg !433
  br i1 %cond99, label %then100, label %else101, !dbg !433

else96:                                           ; preds = %merge88
  br label %merge97, !dbg !435

merge97:                                          ; preds = %else96, %merge102
  %ifval106 = phi i64 [ %ifval105, %merge102 ], [ 0, %else96 ], !dbg !435
  %first107 = load i64, ptr %first, align 8, !dbg !435, !tbaa !6
  %cond108 = trunc i64 %first107 to i1, !dbg !435
  br i1 %cond108, label %then109, label %else110, !dbg !435

then100:                                          ; preds = %then95
  %call103 = call i64 @build_indent(i64 %indent_lvl83, i64 4), !dbg !436
  %indent = alloca i64, align 8, !dbg !436
  store i64 %call103, ptr %indent, align 8, !dbg !436
    #dbg_declare(ptr %indent, !388, !DIExpression(), !437)
  %call104 = call i64 @scat(i64 %call103, i64 %call25), !dbg !435
  store i64 %call104, ptr %formatted, align 8, !dbg !435, !tbaa !6
  br label %merge102, !dbg !435

else101:                                          ; preds = %then95
  br label %merge102, !dbg !435

merge102:                                         ; preds = %else101, %then100
  %ifval105 = phi i64 [ %call104, %then100 ], [ 0, %else101 ], !dbg !435
  br label %merge97, !dbg !435

then109:                                          ; preds = %merge97
  %formatted112 = load i64, ptr %formatted, align 8, !dbg !438, !tbaa !6
  store i64 %formatted112, ptr %output, align 8, !dbg !438, !tbaa !6
  store i64 0, ptr %first, align 8, !dbg !439, !tbaa !6
  br label %merge111, !dbg !439

else110:                                          ; preds = %merge97
  %output113 = load i64, ptr %output, align 8, !dbg !440, !tbaa !6
  %call114 = call i64 @scat(i64 %output113, i64 %call2), !dbg !440
  %formatted115 = load i64, ptr %formatted, align 8, !dbg !440, !tbaa !6
  %call116 = call i64 @scat(i64 %call114, i64 %formatted115), !dbg !440
  store i64 %call116, ptr %output, align 8, !dbg !440, !tbaa !6
  br label %merge111, !dbg !440

merge111:                                         ; preds = %else110, %then109
  %ifval117 = phi i64 [ 0, %then109 ], [ %call116, %else110 ], !dbg !440
  %i118 = load i64, ptr %i, align 8, !dbg !441, !tbaa !6
  %add119 = add i64 %i118, 1, !dbg !441
  store i64 %add119, ptr %start, align 8, !dbg !441, !tbaa !6
  %i120 = load i64, ptr %i, align 8, !dbg !419, !tbaa !6
  %add121 = add i64 %i120, 1, !dbg !419
  store i64 %add121, ptr %i, align 8, !dbg !419, !tbaa !6
  br label %merge56, !dbg !419

then131:                                          ; preds = %while.end
  %source134 = load i64, ptr %source, align 8, !dbg !442, !tbaa !6
  %start135 = load i64, ptr %start, align 8, !dbg !442, !tbaa !6
  %call136 = call i64 @slice(i64 %source134, i64 %start135, i64 %call), !dbg !442
  %line137 = alloca i64, align 8, !dbg !442
  store i64 %call136, ptr %line137, align 8, !dbg !442
    #dbg_declare(ptr %line137, !389, !DIExpression(), !443)
  %state138 = load i64, ptr %state, align 8, !dbg !444, !tbaa !6
  %ref139 = load ptr, ptr %state, align 8, !dbg !444, !tbaa !366
  %call140 = call i64 @fmt_process_line(ptr %ref139, i64 %call136), !dbg !444
  %content141 = alloca i64, align 8, !dbg !444
  store i64 %call140, ptr %content141, align 8, !dbg !444
    #dbg_declare(ptr %content141, !390, !DIExpression(), !445)
  %streq142 = call i64 @str_eq(i64 %call140, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !444
  %strne.cmp143 = icmp eq i64 %streq142, 0, !dbg !444
  %strne144 = zext i1 %strne.cmp143 to i64, !dbg !444
  %cond145 = trunc i64 %strne144 to i1, !dbg !444
  br i1 %cond145, label %then146, label %else147, !dbg !444

else132:                                          ; preds = %while.end
  br label %merge133, !dbg !446

merge133:                                         ; preds = %else132, %merge148
  %ifval216 = phi i64 [ %ifval215, %merge148 ], [ 0, %else132 ], !dbg !446
  %output217 = load i64, ptr %output, align 8, !dbg !446, !tbaa !6
  %call218 = call i64 @len(i64 %output217), !dbg !446
  %eq219 = icmp eq i64 %call218, 0, !dbg !446
  %eq.i64220 = zext i1 %eq219 to i64, !dbg !446
  %cond221 = trunc i64 %eq.i64220 to i1, !dbg !446
  br i1 %cond221, label %then222, label %else223, !dbg !446

then146:                                          ; preds = %then131
  %state149 = load i64, ptr %state, align 8, !dbg !444, !tbaa !6
  %s.ptr150 = inttoptr i64 %state149 to ptr, !dbg !444
  %field151 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr150, i32 0, i32 5, !dbg !444
  %in_triple_string152 = load i64, ptr %field151, align 8, !dbg !444
  %or.l153 = trunc i64 %in_triple_string152 to i1, !dbg !444
  br i1 %or.l153, label %or.merge155, label %or.rhs154, !dbg !444

else147:                                          ; preds = %then131
  br label %merge148, !dbg !446

merge148:                                         ; preds = %else147, %merge164
  %ifval215 = phi i64 [ %ifval214, %merge164 ], [ 0, %else147 ], !dbg !446
  br label %merge133, !dbg !446

or.rhs154:                                        ; preds = %then146
  %state156 = load i64, ptr %state, align 8, !dbg !444, !tbaa !6
  %s.ptr157 = inttoptr i64 %state156 to ptr, !dbg !444
  %field158 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr157, i32 0, i32 1, !dbg !444
  %in_block_comment159 = load i64, ptr %field158, align 8, !dbg !444
  br label %or.merge155, !dbg !444

or.merge155:                                      ; preds = %or.rhs154, %then146
  %or160 = phi i64 [ 1, %then146 ], [ %in_block_comment159, %or.rhs154 ], !dbg !444
  %cond161 = trunc i64 %or160 to i1, !dbg !444
  br i1 %cond161, label %then162, label %else163, !dbg !444

then162:                                          ; preds = %or.merge155
  %first165 = load i64, ptr %first, align 8, !dbg !444, !tbaa !6
  %cond166 = trunc i64 %first165 to i1, !dbg !444
  br i1 %cond166, label %then167, label %else168, !dbg !444

else163:                                          ; preds = %or.merge155
  %call174 = call i64 @line_closes_block(i64 %call136), !dbg !447
  %cond175 = trunc i64 %call174 to i1, !dbg !447
  br i1 %cond175, label %then176, label %else177, !dbg !447

merge164:                                         ; preds = %merge207, %merge169
  %ifval214 = phi i64 [ %ifval173, %merge169 ], [ %ifval213, %merge207 ], !dbg !446
  br label %merge148, !dbg !446

then167:                                          ; preds = %then162
  store i64 %call140, ptr %output, align 8, !dbg !448, !tbaa !6
  br label %merge169, !dbg !448

else168:                                          ; preds = %then162
  %output170 = load i64, ptr %output, align 8, !dbg !447, !tbaa !6
  %call171 = call i64 @scat(i64 %output170, i64 %call2), !dbg !447
  %call172 = call i64 @scat(i64 %call171, i64 %call140), !dbg !447
  store i64 %call172, ptr %output, align 8, !dbg !447, !tbaa !6
  br label %merge169, !dbg !447

merge169:                                         ; preds = %else168, %then167
  %ifval173 = phi i64 [ %call140, %then167 ], [ %call172, %else168 ], !dbg !447
  br label %merge164, !dbg !447

then176:                                          ; preds = %else163
  %indent_lvl179 = load i64, ptr %indent_lvl, align 8, !dbg !447, !tbaa !6
  %gt180 = icmp sgt i64 %indent_lvl179, 0, !dbg !447
  %gt.i64181 = zext i1 %gt180 to i64, !dbg !447
  %cond182 = trunc i64 %gt.i64181 to i1, !dbg !447
  br i1 %cond182, label %then183, label %else184, !dbg !447

else177:                                          ; preds = %else163
  br label %merge178, !dbg !449

merge178:                                         ; preds = %else177, %merge185
  %ifval189 = phi i64 [ %ifval188, %merge185 ], [ 0, %else177 ], !dbg !449
  %formatted190 = alloca i64, align 8, !dbg !450
  store i64 %call140, ptr %formatted190, align 8, !dbg !450, !tbaa !6
    #dbg_declare(ptr %formatted190, !391, !DIExpression(), !451)
  %indent_lvl191 = load i64, ptr %indent_lvl, align 8, !dbg !450, !tbaa !6
  %gt192 = icmp sgt i64 %indent_lvl191, 0, !dbg !450
  %gt.i64193 = zext i1 %gt192 to i64, !dbg !450
  %cond194 = trunc i64 %gt.i64193 to i1, !dbg !450
  br i1 %cond194, label %then195, label %else196, !dbg !450

then183:                                          ; preds = %then176
  %indent_lvl186 = load i64, ptr %indent_lvl, align 8, !dbg !449, !tbaa !6
  %sub187 = sub i64 %indent_lvl186, 1, !dbg !449
  store i64 %sub187, ptr %indent_lvl, align 8, !dbg !449, !tbaa !6
  br label %merge185, !dbg !449

else184:                                          ; preds = %then176
  br label %merge185, !dbg !449

merge185:                                         ; preds = %else184, %then183
  %ifval188 = phi i64 [ %sub187, %then183 ], [ 0, %else184 ], !dbg !449
  br label %merge178, !dbg !449

then195:                                          ; preds = %merge178
  %indent_lvl198 = load i64, ptr %indent_lvl, align 8, !dbg !452, !tbaa !6
  %call199 = call i64 @build_indent(i64 %indent_lvl198, i64 4), !dbg !452
  %indent200 = alloca i64, align 8, !dbg !452
  store i64 %call199, ptr %indent200, align 8, !dbg !452
    #dbg_declare(ptr %indent200, !392, !DIExpression(), !453)
  %call201 = call i64 @scat(i64 %call199, i64 %call140), !dbg !454
  store i64 %call201, ptr %formatted190, align 8, !dbg !454, !tbaa !6
  br label %merge197, !dbg !454

else196:                                          ; preds = %merge178
  br label %merge197, !dbg !454

merge197:                                         ; preds = %else196, %then195
  %ifval202 = phi i64 [ %call201, %then195 ], [ 0, %else196 ], !dbg !454
  %first203 = load i64, ptr %first, align 8, !dbg !454, !tbaa !6
  %cond204 = trunc i64 %first203 to i1, !dbg !454
  br i1 %cond204, label %then205, label %else206, !dbg !454

then205:                                          ; preds = %merge197
  %formatted208 = load i64, ptr %formatted190, align 8, !dbg !455, !tbaa !6
  store i64 %formatted208, ptr %output, align 8, !dbg !455, !tbaa !6
  br label %merge207, !dbg !455

else206:                                          ; preds = %merge197
  %output209 = load i64, ptr %output, align 8, !dbg !446, !tbaa !6
  %call210 = call i64 @scat(i64 %output209, i64 %call2), !dbg !446
  %formatted211 = load i64, ptr %formatted190, align 8, !dbg !446, !tbaa !6
  %call212 = call i64 @scat(i64 %call210, i64 %formatted211), !dbg !446
  store i64 %call212, ptr %output, align 8, !dbg !446, !tbaa !6
  br label %merge207, !dbg !446

merge207:                                         ; preds = %else206, %then205
  %ifval213 = phi i64 [ %formatted208, %then205 ], [ %call212, %else206 ], !dbg !446
  br label %merge164, !dbg !446

then222:                                          ; preds = %merge133
  ret i64 %call2, !dbg !456

else223:                                          ; preds = %merge133
  br label %merge224, !dbg !456

merge224:                                         ; preds = %else223
  %output225 = load i64, ptr %output, align 8, !dbg !456, !tbaa !6
  %output226 = load i64, ptr %output, align 8, !dbg !456, !tbaa !6
  %call227 = call i64 @len(i64 %output226), !dbg !456
  %sub228 = sub i64 %call227, 1, !dbg !456
  %chr229 = call i64 @byte_at(i64 %output225, i64 %sub228), !dbg !456
  %ne = icmp ne i64 %chr229, 10, !dbg !456
  %ne.i64 = zext i1 %ne to i64, !dbg !456
  %cond230 = trunc i64 %ne.i64 to i1, !dbg !456
  br i1 %cond230, label %then231, label %else232, !dbg !456

then231:                                          ; preds = %merge224
  %output234 = load i64, ptr %output, align 8, !dbg !457, !tbaa !6
  %call235 = call i64 @scat(i64 %output234, i64 %call2), !dbg !457
  store i64 %call235, ptr %output, align 8, !dbg !457, !tbaa !6
  br label %merge233, !dbg !457

else232:                                          ; preds = %merge224
  br label %merge233, !dbg !457

merge233:                                         ; preds = %else232, %then231
  %ifval236 = phi i64 [ %call235, %then231 ], [ 0, %else232 ], !dbg !457
  %output237 = load i64, ptr %output, align 8, !dbg !458, !tbaa !6
  ret i64 %output237, !dbg !458
}

define internal i64 @fmt_process_line(i64 %0, i64 %1) !dbg !459 {
entry:
  %state = alloca i64, align 8, !dbg !458
  store i64 %0, ptr %state, align 8, !dbg !458
  %line = alloca i64, align 8, !dbg !458
  store i64 %1, ptr %line, align 8, !dbg !458
  %state1 = load i64, ptr %state, align 8, !dbg !458, !tbaa !6
  %s.ptr = inttoptr i64 %state1 to ptr, !dbg !458
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !458
  %in_triple_string = load i64, ptr %field, align 8, !dbg !458
  %or.l = trunc i64 %in_triple_string to i1, !dbg !458
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !458

or.rhs:                                           ; preds = %entry
  %state2 = load i64, ptr %state, align 8, !dbg !458, !tbaa !6
  %s.ptr3 = inttoptr i64 %state2 to ptr, !dbg !458
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !458
  %in_block_comment = load i64, ptr %field4, align 8, !dbg !458
  br label %or.merge, !dbg !458

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %in_block_comment, %or.rhs ], !dbg !458
  %cond = trunc i64 %or to i1, !dbg !458
  br i1 %cond, label %then, label %else, !dbg !458

then:                                             ; preds = %or.merge
  %state5 = load i64, ptr %state, align 8, !dbg !458, !tbaa !6
  %line6 = load i64, ptr %line, align 8, !dbg !458, !tbaa !6
  %call = call i64 @detect_string_state(i64 %state5, i64 %line6), !dbg !458
  %state7 = load i64, ptr %state, align 8, !dbg !458, !tbaa !6
  %line8 = load i64, ptr %line, align 8, !dbg !458, !tbaa !6
  %call9 = call i64 @detect_comment_state(i64 %state7, i64 %line8), !dbg !458
  %state10 = load i64, ptr %state, align 8, !dbg !460, !tbaa !6
  %s.ptr11 = inttoptr i64 %state10 to ptr, !dbg !460
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 6, !dbg !460
  store i64 0, ptr %field12, align 8, !dbg !460
  %line13 = load i64, ptr %line, align 8, !dbg !461, !tbaa !6
  ret i64 %line13, !dbg !461

else:                                             ; preds = %or.merge
  br label %merge, !dbg !461

merge:                                            ; preds = %else
  %line14 = load i64, ptr %line, align 8, !dbg !461, !tbaa !6
  %call15 = call i64 @is_all_ws(i64 %line14), !dbg !461
  %cond16 = trunc i64 %call15 to i1, !dbg !461
  br i1 %cond16, label %then17, label %else18, !dbg !461

then17:                                           ; preds = %merge
  %state20 = load i64, ptr %state, align 8, !dbg !461, !tbaa !6
  %s.ptr21 = inttoptr i64 %state20 to ptr, !dbg !461
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 6, !dbg !461
  %prev_was_blank = load i64, ptr %field22, align 8, !dbg !461
  %cond23 = trunc i64 %prev_was_blank to i1, !dbg !461
  br i1 %cond23, label %then24, label %else25, !dbg !461

else18:                                           ; preds = %merge
  br label %merge19, !dbg !462

merge19:                                          ; preds = %else18
  %state30 = load i64, ptr %state, align 8, !dbg !463, !tbaa !6
  %s.ptr31 = inttoptr i64 %state30 to ptr, !dbg !463
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 6, !dbg !463
  store i64 0, ptr %field32, align 8, !dbg !463
  %state33 = load i64, ptr %state, align 8, !dbg !463, !tbaa !6
  %line34 = load i64, ptr %line, align 8, !dbg !463, !tbaa !6
  %call35 = call i64 @detect_string_state(i64 %state33, i64 %line34), !dbg !463
  %state36 = load i64, ptr %state, align 8, !dbg !463, !tbaa !6
  %line37 = load i64, ptr %line, align 8, !dbg !463, !tbaa !6
  %call38 = call i64 @detect_comment_state(i64 %state36, i64 %line37), !dbg !463
  %line39 = load i64, ptr %line, align 8, !dbg !464, !tbaa !6
  %call40 = call i64 @strip_leading(i64 %line39), !dbg !464
  ret i64 %call40, !dbg !464

then24:                                           ; preds = %then17
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64), !dbg !465

else25:                                           ; preds = %then17
  br label %merge26, !dbg !465

merge26:                                          ; preds = %else25
  %state27 = load i64, ptr %state, align 8, !dbg !466, !tbaa !6
  %s.ptr28 = inttoptr i64 %state27 to ptr, !dbg !466
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 6, !dbg !466
  store i64 1, ptr %field29, align 8, !dbg !466
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64), !dbg !462
}

define i64 @fmt_changed(i64 %0, i64 %1) !dbg !467 {
entry:
  %original = alloca i64, align 8, !dbg !464
  store i64 %0, ptr %original, align 8, !dbg !464
  %formatted = alloca i64, align 8, !dbg !464
  store i64 %1, ptr %formatted, align 8, !dbg !464
  %original1 = load i64, ptr %original, align 8, !dbg !464, !tbaa !6
  %call = call i64 @len(i64 %original1), !dbg !464
  %formatted2 = load i64, ptr %formatted, align 8, !dbg !464, !tbaa !6
  %call3 = call i64 @len(i64 %formatted2), !dbg !464
  %ne = icmp ne i64 %call, %call3, !dbg !464
  %ne.i64 = zext i1 %ne to i64, !dbg !464
  %cond = trunc i64 %ne.i64 to i1, !dbg !464
  br i1 %cond, label %then, label %else, !dbg !464

then:                                             ; preds = %entry
  ret i64 1, !dbg !468

else:                                             ; preds = %entry
  br label %merge, !dbg !468

merge:                                            ; preds = %else
  %original4 = load i64, ptr %original, align 8, !dbg !469, !tbaa !6
  %formatted5 = load i64, ptr %formatted, align 8, !dbg !469, !tbaa !6
  %streq = call i64 @str_eq(i64 %original4, i64 %formatted5), !dbg !469
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !469
  %strne = zext i1 %strne.cmp to i64, !dbg !469
  ret i64 %strne, !dbg !469
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/fmt/formatter.vl", directory: ".")
!2 = distinct !DISubprogram(name: "scat", linkageName: "scat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 8, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "skip_ws", linkageName: "skip_ws", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !11)
!11 = !{!12}
!12 = !DILocalVariable(name: "i", scope: !10, file: !1, line: 12, type: !13)
!13 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!14 = !DILocation(line: 12, column: 5, scope: !10)
!15 = !DILocation(line: 12, scope: !10)
!16 = !DILocation(line: 13, column: 5, scope: !10)
!17 = !DILocation(line: 17, column: 5, scope: !10)
!18 = !DILocation(line: 14, column: 45, scope: !10)
!19 = !DILocation(line: 15, column: 11, scope: !10)
!20 = distinct !DISubprogram(name: "last_nonws", linkageName: "last_nonws", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !21)
!21 = !{!22, !23}
!22 = !DILocalVariable(name: "end", scope: !20, file: !1, line: 21, type: !13)
!23 = !DILocalVariable(name: "b", scope: !20, file: !1, line: 23, type: !13)
!24 = !DILocation(line: 21, column: 5, scope: !20)
!25 = !DILocation(line: 21, scope: !20)
!26 = !DILocation(line: 22, column: 5, scope: !20)
!27 = !DILocation(line: 23, column: 9, scope: !20)
!28 = !DILocation(line: 23, scope: !20)
!29 = !DILocation(line: 27, column: 5, scope: !20)
!30 = !DILocation(line: 24, column: 45, scope: !20)
!31 = !DILocation(line: 25, column: 13, scope: !20)
!32 = distinct !DISubprogram(name: "is_all_ws", linkageName: "is_all_ws", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !33)
!33 = !{!34}
!34 = !DILocalVariable(name: "b", scope: !32, file: !1, line: 32, type: !13)
!35 = !DILocation(line: 31, column: 5, scope: !32)
!36 = !DILocation(line: 32, column: 9, scope: !32)
!37 = !DILocation(line: 32, scope: !32)
!38 = !DILocation(line: 33, column: 57, scope: !32)
!39 = !DILocation(line: 35, column: 5, scope: !32)
!40 = distinct !DISubprogram(name: "new_formatter_state", linkageName: "new_formatter_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 63, column: 5, scope: !40)
!42 = distinct !DISubprogram(name: "new_format_result", linkageName: "new_format_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 76, column: 5, scope: !42)
!44 = distinct !DISubprogram(name: "build_indent", linkageName: "build_indent", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !45)
!45 = !{!46}
!46 = !DILocalVariable(name: "total", scope: !44, file: !1, line: 88, type: !13)
!47 = !DILocation(line: 88, column: 5, scope: !44)
!48 = !DILocation(line: 88, scope: !44)
!49 = !DILocation(line: 89, column: 21, scope: !44)
!50 = !DILocation(line: 90, column: 21, scope: !44)
!51 = !DILocation(line: 91, column: 21, scope: !44)
!52 = !DILocation(line: 92, column: 21, scope: !44)
!53 = !DILocation(line: 93, column: 21, scope: !44)
!54 = !DILocation(line: 94, column: 21, scope: !44)
!55 = !DILocation(line: 95, column: 21, scope: !44)
!56 = !DILocation(line: 96, column: 21, scope: !44)
!57 = !DILocation(line: 97, column: 21, scope: !44)
!58 = !DILocation(line: 98, column: 21, scope: !44)
!59 = !DILocation(line: 99, column: 22, scope: !44)
!60 = !DILocation(line: 100, column: 22, scope: !44)
!61 = !DILocation(line: 101, column: 22, scope: !44)
!62 = !DILocation(line: 102, column: 22, scope: !44)
!63 = !DILocation(line: 103, column: 22, scope: !44)
!64 = !DILocation(line: 104, column: 22, scope: !44)
!65 = !DILocation(line: 105, column: 22, scope: !44)
!66 = !DILocation(line: 106, column: 22, scope: !44)
!67 = !DILocation(line: 107, column: 22, scope: !44)
!68 = !DILocation(line: 108, column: 22, scope: !44)
!69 = !DILocation(line: 109, column: 22, scope: !44)
!70 = !DILocation(line: 110, column: 22, scope: !44)
!71 = !DILocation(line: 111, column: 22, scope: !44)
!72 = !DILocation(line: 112, column: 22, scope: !44)
!73 = !DILocation(line: 113, column: 22, scope: !44)
!74 = !DILocation(line: 114, column: 22, scope: !44)
!75 = !DILocation(line: 115, column: 22, scope: !44)
!76 = !DILocation(line: 116, column: 22, scope: !44)
!77 = !DILocation(line: 117, column: 22, scope: !44)
!78 = !DILocation(line: 118, column: 22, scope: !44)
!79 = !DILocation(line: 119, column: 22, scope: !44)
!80 = !DILocation(line: 120, column: 22, scope: !44)
!81 = !DILocation(line: 121, column: 22, scope: !44)
!82 = !DILocation(line: 122, column: 22, scope: !44)
!83 = !DILocation(line: 123, column: 22, scope: !44)
!84 = !DILocation(line: 124, column: 22, scope: !44)
!85 = !DILocation(line: 125, column: 22, scope: !44)
!86 = !DILocation(line: 126, column: 22, scope: !44)
!87 = !DILocation(line: 127, column: 22, scope: !44)
!88 = !DILocation(line: 128, column: 22, scope: !44)
!89 = !DILocation(line: 129, column: 22, scope: !44)
!90 = !DILocation(line: 131, column: 5, scope: !44)
!91 = distinct !DISubprogram(name: "trim_trailing", linkageName: "trim_trailing", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !92)
!92 = !{!93}
!93 = !DILocalVariable(name: "end", scope: !91, file: !1, line: 135, type: !13)
!94 = !DILocation(line: 135, column: 5, scope: !91)
!95 = !DILocation(line: 135, scope: !91)
!96 = !DILocation(line: 136, column: 19, scope: !91)
!97 = !DILocation(line: 137, column: 28, scope: !91)
!98 = !DILocation(line: 138, column: 5, scope: !91)
!99 = distinct !DISubprogram(name: "line_opens_block", linkageName: "line_opens_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !100)
!100 = !{!101, !102, !103, !104, !105, !106}
!101 = !DILocalVariable(name: "eff", scope: !99, file: !1, line: 142, type: !13)
!102 = !DILocalVariable(name: "j", scope: !99, file: !1, line: 143, type: !13)
!103 = !DILocalVariable(name: "qs", scope: !99, file: !1, line: 144, type: !13)
!104 = !DILocalVariable(name: "c", scope: !99, file: !1, line: 146, type: !13)
!105 = !DILocalVariable(name: "end", scope: !99, file: !1, line: 153, type: !13)
!106 = !DILocalVariable(name: "b", scope: !99, file: !1, line: 155, type: !13)
!107 = !DILocation(line: 142, column: 5, scope: !99)
!108 = !DILocation(line: 142, scope: !99)
!109 = !DILocation(line: 143, column: 5, scope: !99)
!110 = !DILocation(line: 143, scope: !99)
!111 = !DILocation(line: 144, column: 5, scope: !99)
!112 = !DILocation(line: 144, scope: !99)
!113 = !DILocation(line: 145, column: 5, scope: !99)
!114 = !DILocation(line: 146, column: 9, scope: !99)
!115 = !DILocation(line: 146, scope: !99)
!116 = !DILocation(line: 153, column: 5, scope: !99)
!117 = !DILocation(line: 153, scope: !99)
!118 = !DILocation(line: 147, column: 31, scope: !99)
!119 = !DILocation(line: 150, column: 64, scope: !99)
!120 = !DILocation(line: 151, column: 11, scope: !99)
!121 = !DILocation(line: 148, column: 37, scope: !99)
!122 = !DILocation(line: 149, column: 41, scope: !99)
!123 = !DILocation(line: 154, column: 19, scope: !99)
!124 = !DILocation(line: 155, column: 5, scope: !99)
!125 = !DILocation(line: 155, scope: !99)
!126 = !DILocation(line: 156, column: 30, scope: !99)
!127 = !DILocation(line: 157, column: 5, scope: !99)
!128 = distinct !DISubprogram(name: "line_closes_block", linkageName: "line_closes_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !129)
!129 = !{!130, !131}
!130 = !DILocalVariable(name: "s", scope: !128, file: !1, line: 161, type: !13)
!131 = !DILocalVariable(name: "b", scope: !128, file: !1, line: 163, type: !13)
!132 = !DILocation(line: 161, column: 5, scope: !128)
!133 = !DILocation(line: 161, scope: !128)
!134 = !DILocation(line: 162, column: 26, scope: !128)
!135 = !DILocation(line: 163, column: 5, scope: !128)
!136 = !DILocation(line: 163, scope: !128)
!137 = !DILocation(line: 164, column: 30, scope: !128)
!138 = !DILocation(line: 165, column: 5, scope: !128)
!139 = distinct !DISubprogram(name: "strip_leading", linkageName: "strip_leading", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !140)
!140 = !{!141}
!141 = !DILocalVariable(name: "s", scope: !139, file: !1, line: 169, type: !13)
!142 = !DILocation(line: 169, column: 5, scope: !139)
!143 = !DILocation(line: 169, scope: !139)
!144 = !DILocation(line: 170, column: 26, scope: !139)
!145 = !DILocation(line: 171, column: 5, scope: !139)
!146 = distinct !DISubprogram(name: "split_lines", linkageName: "split_lines", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !147)
!147 = !{!148, !149, !150}
!148 = !DILocalVariable(name: "lines", scope: !146, file: !1, line: 175, type: !13)
!149 = !DILocalVariable(name: "start", scope: !146, file: !1, line: 176, type: !13)
!150 = !DILocalVariable(name: "i", scope: !146, file: !1, line: 177, type: !13)
!151 = !DILocation(line: 175, column: 5, scope: !146)
!152 = !DILocation(line: 175, scope: !146)
!153 = !DILocation(line: 176, column: 5, scope: !146)
!154 = !DILocation(line: 176, scope: !146)
!155 = !DILocation(line: 177, column: 5, scope: !146)
!156 = !DILocation(line: 177, scope: !146)
!157 = !DILocation(line: 178, column: 5, scope: !146)
!158 = !DILocation(line: 183, column: 11, scope: !146)
!159 = !DILocation(line: 181, column: 19, scope: !146)
!160 = !DILocation(line: 186, column: 5, scope: !146)
!161 = distinct !DISubprogram(name: "join_lines", linkageName: "join_lines", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !162)
!162 = !{!163, !164, !165}
!163 = !DILocalVariable(name: "nl", scope: !161, file: !1, line: 191, type: !13)
!164 = !DILocalVariable(name: "result", scope: !161, file: !1, line: 192, type: !13)
!165 = !DILocalVariable(name: "i", scope: !161, file: !1, line: 193, type: !13)
!166 = !DILocation(line: 190, column: 27, scope: !161)
!167 = !DILocation(line: 191, column: 5, scope: !161)
!168 = !DILocation(line: 191, scope: !161)
!169 = !DILocation(line: 192, column: 5, scope: !161)
!170 = !DILocation(line: 192, scope: !161)
!171 = !DILocation(line: 193, column: 5, scope: !161)
!172 = !DILocation(line: 193, scope: !161)
!173 = !DILocation(line: 194, column: 5, scope: !161)
!174 = !DILocation(line: 195, column: 16, scope: !161)
!175 = !DILocation(line: 196, column: 11, scope: !161)
!176 = !DILocation(line: 198, column: 5, scope: !161)
!177 = distinct !DISubprogram(name: "format_line", linkageName: "format_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !178)
!178 = !{!179, !180, !181, !182}
!179 = !DILocalVariable(name: "r", scope: !177, file: !1, line: 215, type: !13)
!180 = !DILocalVariable(name: "content", scope: !177, file: !1, line: 220, type: !13)
!181 = !DILocalVariable(name: "indent", scope: !177, file: !1, line: 224, type: !13)
!182 = !DILocalVariable(name: "result", scope: !177, file: !1, line: 225, type: !13)
!183 = !DILocation(line: 205, column: 9, scope: !177)
!184 = !DILocation(line: 204, column: 38, scope: !177)
!185 = !DILocation(line: 209, column: 9, scope: !177)
!186 = !DILocation(line: 217, column: 9, scope: !177)
!187 = !DILocation(line: 214, column: 30, scope: !177)
!188 = !DILocation(line: 215, column: 9, scope: !177)
!189 = !DILocation(line: 215, scope: !177)
!190 = !DILocation(line: 216, column: 40, scope: !177)
!191 = !DILocation(line: 219, column: 26, scope: !177)
!192 = !DILocation(line: 220, column: 5, scope: !177)
!193 = !DILocation(line: 220, scope: !177)
!194 = !DILocation(line: 222, column: 56, scope: !177)
!195 = !DILocation(line: 224, column: 5, scope: !177)
!196 = !DILocation(line: 224, scope: !177)
!197 = !DILocation(line: 225, column: 5, scope: !177)
!198 = !DILocation(line: 225, scope: !177)
!199 = !DILocation(line: 226, column: 41, scope: !177)
!200 = !DILocation(line: 227, column: 52, scope: !177)
!201 = !DILocation(line: 228, column: 5, scope: !177)
!202 = distinct !DISubprogram(name: "detect_comment_state", linkageName: "detect_comment_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !203)
!203 = !{!204, !205, !206, !207}
!204 = !DILocalVariable(name: "i", scope: !202, file: !1, line: 299, type: !13)
!205 = !DILocalVariable(name: "in_str", scope: !202, file: !1, line: 300, type: !13)
!206 = !DILocalVariable(name: "b0", scope: !202, file: !1, line: 302, type: !13)
!207 = !DILocalVariable(name: "b1", scope: !202, file: !1, line: 303, type: !13)
!208 = !DILocation(line: 292, column: 24, scope: !209)
!209 = distinct !DISubprogram(name: "detect_string_state", linkageName: "detect_string_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !210)
!210 = !{!211, !212}
!211 = !DILocalVariable(name: "i", scope: !209, file: !1, line: 243, type: !13)
!212 = !DILocalVariable(name: "b", scope: !209, file: !1, line: 245, type: !13)
!213 = !DILocation(line: 298, column: 33, scope: !202)
!214 = !DILocation(line: 299, column: 5, scope: !202)
!215 = !DILocation(line: 299, scope: !202)
!216 = !DILocation(line: 300, column: 5, scope: !202)
!217 = !DILocation(line: 300, scope: !202)
!218 = !DILocation(line: 301, column: 5, scope: !202)
!219 = !DILocation(line: 302, column: 9, scope: !202)
!220 = !DILocation(line: 302, scope: !202)
!221 = !DILocation(line: 303, column: 9, scope: !202)
!222 = !DILocation(line: 303, scope: !202)
!223 = !DILocation(line: 317, column: 11, scope: !202)
!224 = !DILocation(line: 304, column: 36, scope: !202)
!225 = !DILocation(line: 316, column: 43, scope: !202)
!226 = !DILocation(line: 305, column: 46, scope: !202)
!227 = !DILocation(line: 306, column: 28, scope: !202)
!228 = !DILocation(line: 307, column: 35, scope: !202)
!229 = !DILocation(line: 309, column: 33, scope: !202)
!230 = !DILocation(line: 310, column: 36, scope: !202)
!231 = !DILocation(line: 311, column: 15, scope: !202)
!232 = !DILocation(line: 315, column: 15, scope: !202)
!233 = !DILocation(line: 313, column: 62, scope: !202)
!234 = !DILocation(line: 314, column: 66, scope: !202)
!235 = !DILocation(line: 239, column: 5, scope: !236)
!236 = distinct !DISubprogram(name: "process_indent", linkageName: "process_indent", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !237)
!237 = !{!238, !239}
!238 = !DILocalVariable(name: "content", scope: !236, file: !1, line: 233, type: !13)
!239 = !DILocalVariable(name: "indent", scope: !236, file: !1, line: 237, type: !13)
!240 = !DILocation(line: 243, column: 5, scope: !209)
!241 = !DILocation(line: 243, scope: !209)
!242 = !DILocation(line: 244, column: 5, scope: !209)
!243 = !DILocation(line: 245, column: 9, scope: !209)
!244 = !DILocation(line: 245, scope: !209)
!245 = !DILocation(line: 254, column: 24, scope: !209)
!246 = !DILocation(line: 249, column: 44, scope: !209)
!247 = !DILocation(line: 250, column: 37, scope: !209)
!248 = !DILocation(line: 251, column: 41, scope: !209)
!249 = !DILocation(line: 252, column: 23, scope: !209)
!250 = !DILocation(line: 253, column: 28, scope: !209)
!251 = !DILocation(line: 260, column: 15, scope: !209)
!252 = !DILocation(line: 257, column: 37, scope: !209)
!253 = !DILocation(line: 258, column: 33, scope: !209)
!254 = !DILocation(line: 266, column: 24, scope: !209)
!255 = !DILocation(line: 262, column: 28, scope: !209)
!256 = !DILocation(line: 264, column: 33, scope: !209)
!257 = !DILocation(line: 265, column: 19, scope: !209)
!258 = !DILocation(line: 269, column: 37, scope: !209)
!259 = !DILocation(line: 270, column: 33, scope: !209)
!260 = !DILocation(line: 271, column: 19, scope: !209)
!261 = !DILocation(line: 275, column: 27, scope: !209)
!262 = !DILocation(line: 274, column: 48, scope: !209)
!263 = !DILocation(line: 289, column: 37, scope: !209)
!264 = !DILocation(line: 290, column: 23, scope: !209)
!265 = !DILocation(line: 281, column: 48, scope: !209)
!266 = !DILocation(line: 282, column: 41, scope: !209)
!267 = !DILocation(line: 283, column: 27, scope: !209)
!268 = !DILocation(line: 285, column: 41, scope: !209)
!269 = !DILocation(line: 286, column: 27, scope: !209)
!270 = !DILocation(line: 232, column: 26, scope: !236)
!271 = !DILocation(line: 233, column: 5, scope: !236)
!272 = !DILocation(line: 233, scope: !236)
!273 = !DILocation(line: 235, column: 56, scope: !236)
!274 = !DILocation(line: 237, column: 5, scope: !236)
!275 = !DILocation(line: 237, scope: !236)
!276 = !DILocation(line: 238, column: 52, scope: !236)
!277 = distinct !DISubprogram(name: "collapse_blank_lines", linkageName: "collapse_blank_lines", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !278)
!278 = !{!279}
!279 = !DILocalVariable(name: "blank", scope: !277, file: !1, line: 322, type: !13)
!280 = !DILocation(line: 322, column: 5, scope: !277)
!281 = !DILocation(line: 322, scope: !277)
!282 = !DILocation(line: 326, column: 9, scope: !277)
!283 = !DILocation(line: 328, column: 26, scope: !277)
!284 = !DILocation(line: 329, column: 5, scope: !277)
!285 = !DILocation(line: 324, column: 35, scope: !277)
!286 = !DILocation(line: 325, column: 30, scope: !277)
!287 = distinct !DISubprogram(name: "ensure_trailing_newline", linkageName: "ensure_trailing_newline", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !288)
!288 = !{!289}
!289 = !DILocalVariable(name: "nl", scope: !287, file: !1, line: 333, type: !13)
!290 = !DILocation(line: 333, column: 5, scope: !287)
!291 = !DILocation(line: 333, scope: !287)
!292 = !DILocation(line: 334, column: 28, scope: !287)
!293 = !DILocation(line: 335, column: 41, scope: !287)
!294 = !DILocation(line: 336, column: 5, scope: !287)
!295 = distinct !DISubprogram(name: "format_mode_name", linkageName: "format_mode_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!296 = !DILocation(line: 343, column: 33, scope: !295)
!297 = !DILocation(line: 345, column: 5, scope: !295)
!298 = !DILocation(line: 341, column: 34, scope: !295)
!299 = !DILocation(line: 342, column: 34, scope: !295)
!300 = distinct !DISubprogram(name: "count_changes", linkageName: "count_changes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !301)
!301 = !{!302, !303, !304, !305, !306}
!302 = !DILocalVariable(name: "orig_lines", scope: !300, file: !1, line: 349, type: !13)
!303 = !DILocalVariable(name: "fmt_lines", scope: !300, file: !1, line: 350, type: !13)
!304 = !DILocalVariable(name: "changes", scope: !300, file: !1, line: 351, type: !13)
!305 = !DILocalVariable(name: "max_len", scope: !300, file: !1, line: 352, type: !13)
!306 = !DILocalVariable(name: "i", scope: !300, file: !1, line: 354, type: !13)
!307 = !DILocation(line: 349, column: 5, scope: !300)
!308 = !DILocation(line: 349, scope: !300)
!309 = !DILocation(line: 350, column: 5, scope: !300)
!310 = !DILocation(line: 350, scope: !300)
!311 = !DILocation(line: 351, column: 5, scope: !300)
!312 = !DILocation(line: 351, scope: !300)
!313 = !DILocation(line: 352, column: 5, scope: !300)
!314 = !DILocation(line: 352, scope: !300)
!315 = !DILocation(line: 353, column: 44, scope: !300)
!316 = !DILocation(line: 354, column: 5, scope: !300)
!317 = !DILocation(line: 354, scope: !300)
!318 = !DILocation(line: 355, column: 5, scope: !300)
!319 = !DILocation(line: 361, column: 5, scope: !300)
!320 = !DILocation(line: 356, column: 44, scope: !300)
!321 = !DILocation(line: 358, column: 57, scope: !300)
!322 = !DILocation(line: 359, column: 11, scope: !300)
!323 = !DILocation(line: 357, column: 48, scope: !300)
!324 = distinct !DISubprogram(name: "validate_format_result", linkageName: "validate_format_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!325 = !DILocation(line: 365, column: 35, scope: !324)
!326 = !DILocation(line: 366, column: 86, scope: !324)
!327 = !DILocation(line: 367, column: 5, scope: !324)
!328 = distinct !DISubprogram(name: "format_source", linkageName: "format_source", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !329)
!329 = !{!330, !331, !332, !333, !334, !335, !336, !337, !338, !339}
!330 = !DILocalVariable(name: "result", scope: !328, file: !1, line: 371, type: !13)
!331 = !DILocalVariable(name: "state", scope: !328, file: !1, line: 378, type: !13)
!332 = !DILocalVariable(name: "config", scope: !328, file: !1, line: 379, type: !13)
!333 = !DILocalVariable(name: "lines", scope: !328, file: !1, line: 387, type: !13)
!334 = !DILocalVariable(name: "out_lines", scope: !328, file: !1, line: 388, type: !13)
!335 = !DILocalVariable(name: "i", scope: !328, file: !1, line: 389, type: !13)
!336 = !DILocalVariable(name: "line", scope: !328, file: !1, line: 391, type: !13)
!337 = !DILocalVariable(name: "keep", scope: !328, file: !1, line: 395, type: !13)
!338 = !DILocalVariable(name: "output", scope: !328, file: !1, line: 403, type: !13)
!339 = !DILocalVariable(name: "changes", scope: !328, file: !1, line: 405, type: !13)
!340 = !DILocation(line: 371, column: 5, scope: !328)
!341 = !DILocation(line: 371, scope: !328)
!342 = !DILocation(line: 373, column: 23, scope: !328)
!343 = !DILocation(line: 374, column: 24, scope: !328)
!344 = !DILocation(line: 375, column: 30, scope: !328)
!345 = !DILocation(line: 376, column: 9, scope: !328)
!346 = !DILocation(line: 378, column: 5, scope: !328)
!347 = !DILocation(line: 378, scope: !328)
!348 = !DILocation(line: 379, column: 5, scope: !328)
!349 = !DILocation(line: 379, scope: !328)
!350 = !DILocation(line: 387, column: 5, scope: !328)
!351 = !DILocation(line: 387, scope: !328)
!352 = !DILocation(line: 388, column: 5, scope: !328)
!353 = !DILocation(line: 388, scope: !328)
!354 = !DILocation(line: 389, column: 5, scope: !328)
!355 = !DILocation(line: 389, scope: !328)
!356 = !DILocation(line: 390, column: 5, scope: !328)
!357 = !DILocation(line: 391, column: 9, scope: !328)
!358 = !DILocation(line: 391, scope: !328)
!359 = !DILocation(line: 403, column: 5, scope: !328)
!360 = !DILocation(line: 403, scope: !328)
!361 = !DILocation(line: 404, column: 12, scope: !328)
!362 = !DILocation(line: 405, column: 5, scope: !328)
!363 = !DILocation(line: 405, scope: !328)
!364 = !DILocation(line: 406, column: 19, scope: !328)
!365 = !DILocation(line: 407, column: 26, scope: !328)
!366 = !{!367, !367, i64 0}
!367 = !{!"vela_ptr", !8, i64 0}
!368 = !DILocation(line: 395, column: 13, scope: !328)
!369 = !DILocation(line: 395, scope: !328)
!370 = !DILocation(line: 401, column: 11, scope: !328)
!371 = !DILocation(line: 408, column: 37, scope: !328)
!372 = !DILocation(line: 409, column: 5, scope: !328)
!373 = distinct !DISubprogram(name: "fmt_format", linkageName: "fmt_format", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !374)
!374 = !{!375, !376, !377, !378, !379, !380, !381, !382, !383, !384, !385, !386, !387, !388, !389, !390, !391, !392}
!375 = !DILocalVariable(name: "slen", scope: !373, file: !1, line: 416, type: !13)
!376 = !DILocalVariable(name: "nl", scope: !373, file: !1, line: 417, type: !13)
!377 = !DILocalVariable(name: "state", scope: !373, file: !1, line: 420, type: !13)
!378 = !DILocalVariable(name: "indent_lvl", scope: !373, file: !1, line: 432, type: !13)
!379 = !DILocalVariable(name: "output", scope: !373, file: !1, line: 433, type: !13)
!380 = !DILocalVariable(name: "start", scope: !373, file: !1, line: 434, type: !13)
!381 = !DILocalVariable(name: "first", scope: !373, file: !1, line: 435, type: !13)
!382 = !DILocalVariable(name: "prev_blank", scope: !373, file: !1, line: 436, type: !13)
!383 = !DILocalVariable(name: "i", scope: !373, file: !1, line: 437, type: !13)
!384 = !DILocalVariable(name: "line", scope: !373, file: !1, line: 440, type: !13)
!385 = !DILocalVariable(name: "content", scope: !373, file: !1, line: 441, type: !13)
!386 = !DILocalVariable(name: "cur_indent", scope: !373, file: !1, line: 472, type: !13)
!387 = !DILocalVariable(name: "formatted", scope: !373, file: !1, line: 476, type: !13)
!388 = !DILocalVariable(name: "indent", scope: !373, file: !1, line: 479, type: !13)
!389 = !DILocalVariable(name: "line", scope: !373, file: !1, line: 499, type: !13)
!390 = !DILocalVariable(name: "content", scope: !373, file: !1, line: 500, type: !13)
!391 = !DILocalVariable(name: "formatted", scope: !373, file: !1, line: 515, type: !13)
!392 = !DILocalVariable(name: "indent", scope: !373, file: !1, line: 517, type: !13)
!393 = !DILocation(line: 416, column: 5, scope: !373)
!394 = !DILocation(line: 416, scope: !373)
!395 = !DILocation(line: 417, column: 5, scope: !373)
!396 = !DILocation(line: 417, scope: !373)
!397 = !DILocation(line: 418, column: 20, scope: !373)
!398 = !DILocation(line: 420, column: 5, scope: !373)
!399 = !DILocation(line: 420, scope: !373)
!400 = !DILocation(line: 432, column: 5, scope: !373)
!401 = !DILocation(line: 432, scope: !373)
!402 = !DILocation(line: 433, column: 5, scope: !373)
!403 = !DILocation(line: 433, scope: !373)
!404 = !DILocation(line: 434, column: 5, scope: !373)
!405 = !DILocation(line: 434, scope: !373)
!406 = !DILocation(line: 435, column: 5, scope: !373)
!407 = !DILocation(line: 435, scope: !373)
!408 = !DILocation(line: 436, column: 5, scope: !373)
!409 = !DILocation(line: 436, scope: !373)
!410 = !DILocation(line: 437, column: 5, scope: !373)
!411 = !DILocation(line: 437, scope: !373)
!412 = !DILocation(line: 438, column: 5, scope: !373)
!413 = !DILocation(line: 494, column: 15, scope: !373)
!414 = !DILocation(line: 440, column: 13, scope: !373)
!415 = !DILocation(line: 440, scope: !373)
!416 = !DILocation(line: 441, column: 13, scope: !373)
!417 = !DILocation(line: 441, scope: !373)
!418 = !DILocation(line: 454, column: 28, scope: !373)
!419 = !DILocation(line: 490, column: 19, scope: !373)
!420 = !DILocation(line: 445, column: 32, scope: !373)
!421 = !DILocation(line: 447, column: 32, scope: !373)
!422 = !DILocation(line: 450, column: 23, scope: !373)
!423 = !DILocation(line: 451, column: 19, scope: !373)
!424 = !DILocation(line: 465, column: 23, scope: !373)
!425 = !DILocation(line: 459, column: 32, scope: !373)
!426 = !DILocation(line: 460, column: 31, scope: !373)
!427 = !DILocation(line: 462, column: 32, scope: !373)
!428 = !DILocation(line: 464, column: 27, scope: !373)
!429 = !DILocation(line: 469, column: 36, scope: !373)
!430 = !DILocation(line: 472, column: 17, scope: !373)
!431 = !DILocation(line: 472, scope: !373)
!432 = !DILocation(line: 474, column: 32, scope: !373)
!433 = !DILocation(line: 476, column: 17, scope: !373)
!434 = !DILocation(line: 476, scope: !373)
!435 = !DILocation(line: 480, column: 35, scope: !373)
!436 = !DILocation(line: 479, column: 25, scope: !373)
!437 = !DILocation(line: 479, scope: !373)
!438 = !DILocation(line: 484, column: 28, scope: !373)
!439 = !DILocation(line: 485, column: 27, scope: !373)
!440 = !DILocation(line: 487, column: 28, scope: !373)
!441 = !DILocation(line: 489, column: 23, scope: !373)
!442 = !DILocation(line: 499, column: 9, scope: !373)
!443 = !DILocation(line: 499, scope: !373)
!444 = !DILocation(line: 500, column: 9, scope: !373)
!445 = !DILocation(line: 500, scope: !373)
!446 = !DILocation(line: 523, column: 24, scope: !373)
!447 = !DILocation(line: 507, column: 28, scope: !373)
!448 = !DILocation(line: 505, column: 28, scope: !373)
!449 = !DILocation(line: 512, column: 32, scope: !373)
!450 = !DILocation(line: 515, column: 13, scope: !373)
!451 = !DILocation(line: 515, scope: !373)
!452 = !DILocation(line: 517, column: 17, scope: !373)
!453 = !DILocation(line: 517, scope: !373)
!454 = !DILocation(line: 518, column: 27, scope: !373)
!455 = !DILocation(line: 521, column: 24, scope: !373)
!456 = !DILocation(line: 531, column: 9, scope: !373)
!457 = !DILocation(line: 534, column: 16, scope: !373)
!458 = !DILocation(line: 536, column: 5, scope: !373)
!459 = distinct !DISubprogram(name: "fmt_process_line", linkageName: "fmt_process_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!460 = !DILocation(line: 543, column: 30, scope: !459)
!461 = !DILocation(line: 544, column: 9, scope: !459)
!462 = !DILocation(line: 549, column: 9, scope: !459)
!463 = !DILocation(line: 551, column: 26, scope: !459)
!464 = !DILocation(line: 554, column: 5, scope: !459)
!465 = !DILocation(line: 547, column: 35, scope: !459)
!466 = !DILocation(line: 548, column: 30, scope: !459)
!467 = distinct !DISubprogram(name: "fmt_changed", linkageName: "fmt_changed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!468 = !DILocation(line: 558, column: 44, scope: !467)
!469 = !DILocation(line: 559, column: 5, scope: !467)
