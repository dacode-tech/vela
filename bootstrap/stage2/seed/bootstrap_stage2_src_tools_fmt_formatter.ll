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

declare void @println(ptr)

declare void @eprintln(ptr)

declare ptr @__vela_string_concat(ptr, ptr)

declare ptr @fmt_newline_str()

define internal ptr @scat(ptr %0, ptr %1) !dbg !2 {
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
  %r.nat = ptrtoint ptr %call to i64, !dbg !5
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

define internal i64 @skip_ws(ptr %0) !dbg !6 {
entry:
  %line = alloca ptr, align 8, !dbg !5
  store ptr %0, ptr %line, align 8, !dbg !5
  %i = alloca i64, align 8, !dbg !10
  store i64 0, ptr %i, align 8, !dbg !10
    #dbg_declare(ptr %i, !8, !DIExpression(), !11)
  br label %while.cond, !dbg !12

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !12
  %line2 = load ptr, ptr %line, align 8, !dbg !12
  %v.i64 = ptrtoint ptr %line2 to i64, !dbg !12
  %call = call i64 @len(i64 %v.i64), !dbg !12
  %lt = icmp slt i64 %i1, %call, !dbg !12
  %lt.i64 = zext i1 %lt to i64, !dbg !12
  %cond = trunc i64 %lt.i64 to i1, !dbg !12
  br i1 %cond, label %while.body, label %while.end, !dbg !12

while.body:                                       ; preds = %while.cond
  %line3 = load ptr, ptr %line, align 8, !dbg !12
  %v.i644 = ptrtoint ptr %line3 to i64, !dbg !12
  %i5 = load i64, ptr %i, align 8, !dbg !12
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !12
  %ne = icmp ne i64 %chr, 32, !dbg !12
  %ne.i64 = zext i1 %ne to i64, !dbg !12
  %and.l = trunc i64 %ne.i64 to i1, !dbg !12
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !12

while.end:                                        ; preds = %while.cond
  %i15 = load i64, ptr %i, align 8, !dbg !13
  ret i64 %i15, !dbg !13

and.rhs:                                          ; preds = %while.body
  %line6 = load ptr, ptr %line, align 8, !dbg !12
  %v.i647 = ptrtoint ptr %line6 to i64, !dbg !12
  %i8 = load i64, ptr %i, align 8, !dbg !12
  %chr9 = call i64 @byte_at(i64 %v.i647, i64 %i8), !dbg !12
  %ne10 = icmp ne i64 %chr9, 9, !dbg !12
  %ne.i6411 = zext i1 %ne10 to i64, !dbg !12
  %and.r = trunc i64 %ne.i6411 to i1, !dbg !12
  br label %and.merge, !dbg !12

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %ne.i6411, %and.rhs ], !dbg !12
  %cond12 = trunc i64 %and to i1, !dbg !12
  br i1 %cond12, label %then, label %else, !dbg !12

then:                                             ; preds = %and.merge
  %i13 = load i64, ptr %i, align 8, !dbg !14
  ret i64 %i13, !dbg !14

else:                                             ; preds = %and.merge
  br label %merge, !dbg !14

merge:                                            ; preds = %else
  %i14 = load i64, ptr %i, align 8, !dbg !15
  %add = add i64 %i14, 1, !dbg !15
  store i64 %add, ptr %i, align 8, !dbg !15
  br label %while.cond, !dbg !15
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

define internal i64 @last_nonws(ptr %0) !dbg !16 {
entry:
  %line = alloca ptr, align 8, !dbg !13
  store ptr %0, ptr %line, align 8, !dbg !13
  %end = alloca i64, align 8, !dbg !20
  %line1 = load ptr, ptr %line, align 8, !dbg !20
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !20
  %call = call i64 @len(i64 %v.i64), !dbg !20
  store i64 %call, ptr %end, align 8, !dbg !20
    #dbg_declare(ptr %end, !18, !DIExpression(), !21)
  br label %while.cond, !dbg !22

while.cond:                                       ; preds = %merge, %entry
  %end2 = load i64, ptr %end, align 8, !dbg !22
  %gt = icmp sgt i64 %end2, 0, !dbg !22
  %gt.i64 = zext i1 %gt to i64, !dbg !22
  %cond = trunc i64 %gt.i64 to i1, !dbg !22
  br i1 %cond, label %while.body, label %while.end, !dbg !22

while.body:                                       ; preds = %while.cond
  %line3 = load ptr, ptr %line, align 8, !dbg !23
  %v.i644 = ptrtoint ptr %line3 to i64, !dbg !23
  %end5 = load i64, ptr %end, align 8, !dbg !23
  %sub = sub i64 %end5, 1, !dbg !23
  %chr = call i64 @byte_at(i64 %v.i644, i64 %sub), !dbg !23
  %b = alloca i64, align 8, !dbg !23
  store i64 %chr, ptr %b, align 8, !dbg !23
    #dbg_declare(ptr %b, !19, !DIExpression(), !24)
  %ne = icmp ne i64 %chr, 32, !dbg !23
  %ne.i64 = zext i1 %ne to i64, !dbg !23
  %and.l = trunc i64 %ne.i64 to i1, !dbg !23
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !23

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !25

and.rhs:                                          ; preds = %while.body
  %ne6 = icmp ne i64 %chr, 9, !dbg !23
  %ne.i647 = zext i1 %ne6 to i64, !dbg !23
  %and.r = trunc i64 %ne.i647 to i1, !dbg !23
  br label %and.merge, !dbg !23

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %ne.i647, %and.rhs ], !dbg !23
  %and.l8 = trunc i64 %and to i1, !dbg !23
  br i1 %and.l8, label %and.rhs9, label %and.merge10, !dbg !23

and.rhs9:                                         ; preds = %and.merge
  %ne11 = icmp ne i64 %chr, 13, !dbg !23
  %ne.i6412 = zext i1 %ne11 to i64, !dbg !23
  %and.r13 = trunc i64 %ne.i6412 to i1, !dbg !23
  br label %and.merge10, !dbg !23

and.merge10:                                      ; preds = %and.rhs9, %and.merge
  %and14 = phi i64 [ 0, %and.merge ], [ %ne.i6412, %and.rhs9 ], !dbg !23
  %cond15 = trunc i64 %and14 to i1, !dbg !23
  br i1 %cond15, label %then, label %else, !dbg !23

then:                                             ; preds = %and.merge10
  %end16 = load i64, ptr %end, align 8, !dbg !26
  ret i64 %end16, !dbg !26

else:                                             ; preds = %and.merge10
  br label %merge, !dbg !26

merge:                                            ; preds = %else
  %end17 = load i64, ptr %end, align 8, !dbg !27
  %sub18 = sub i64 %end17, 1, !dbg !27
  store i64 %sub18, ptr %end, align 8, !dbg !27
  br label %while.cond, !dbg !27
}

define internal i1 @is_all_ws(ptr %0) !dbg !28 {
entry:
  %line = alloca ptr, align 8, !dbg !25
  store ptr %0, ptr %line, align 8, !dbg !25
  %line1 = load ptr, ptr %line, align 8, !dbg !31
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !31
  %call = call i64 @len(i64 %v.i64), !dbg !31
  %i = alloca i64, align 8, !dbg !31
  store i64 0, ptr %i, align 8, !dbg !31
  br label %for.cond, !dbg !31

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !31
  %cmp = icmp slt i64 %i2, %call, !dbg !31
  br i1 %cmp, label %for.body, label %for.end, !dbg !31

for.body:                                         ; preds = %for.cond
  %line3 = load ptr, ptr %line, align 8, !dbg !32
  %v.i644 = ptrtoint ptr %line3 to i64, !dbg !32
  %i5 = load i64, ptr %i, align 8, !dbg !32
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !32
  %b = alloca i64, align 8, !dbg !32
  store i64 %chr, ptr %b, align 8, !dbg !32
    #dbg_declare(ptr %b, !30, !DIExpression(), !33)
  %ne = icmp ne i64 %chr, 32, !dbg !32
  %ne.i64 = zext i1 %ne to i64, !dbg !32
  %and.l = trunc i64 %ne.i64 to i1, !dbg !32
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !32

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !34
  %i.next = add i64 %i.cur, 1, !dbg !34
  store i64 %i.next, ptr %i, align 8, !dbg !34
  br label %for.cond, !dbg !34

for.end:                                          ; preds = %for.cond
  ret i1 true, !dbg !35

and.rhs:                                          ; preds = %for.body
  %ne6 = icmp ne i64 %chr, 9, !dbg !32
  %ne.i647 = zext i1 %ne6 to i64, !dbg !32
  %and.r = trunc i64 %ne.i647 to i1, !dbg !32
  br label %and.merge, !dbg !32

and.merge:                                        ; preds = %and.rhs, %for.body
  %and = phi i64 [ 0, %for.body ], [ %ne.i647, %and.rhs ], !dbg !32
  %and.l8 = trunc i64 %and to i1, !dbg !32
  br i1 %and.l8, label %and.rhs9, label %and.merge10, !dbg !32

and.rhs9:                                         ; preds = %and.merge
  %ne11 = icmp ne i64 %chr, 13, !dbg !32
  %ne.i6412 = zext i1 %ne11 to i64, !dbg !32
  %and.r13 = trunc i64 %ne.i6412 to i1, !dbg !32
  br label %and.merge10, !dbg !32

and.merge10:                                      ; preds = %and.rhs9, %and.merge
  %and14 = phi i64 [ 0, %and.merge ], [ %ne.i6412, %and.rhs9 ], !dbg !32
  %and.l15 = trunc i64 %and14 to i1, !dbg !32
  br i1 %and.l15, label %and.rhs16, label %and.merge17, !dbg !32

and.rhs16:                                        ; preds = %and.merge10
  %ne18 = icmp ne i64 %chr, 10, !dbg !32
  %ne.i6419 = zext i1 %ne18 to i64, !dbg !32
  %and.r20 = trunc i64 %ne.i6419 to i1, !dbg !32
  br label %and.merge17, !dbg !32

and.merge17:                                      ; preds = %and.rhs16, %and.merge10
  %and21 = phi i64 [ 0, %and.merge10 ], [ %ne.i6419, %and.rhs16 ], !dbg !32
  %cond = trunc i64 %and21 to i1, !dbg !32
  br i1 %cond, label %then, label %else, !dbg !32

then:                                             ; preds = %and.merge17
  ret i1 false, !dbg !34

else:                                             ; preds = %and.merge17
  br label %merge, !dbg !34

merge:                                            ; preds = %else
  br label %for.inc, !dbg !34
}

define i64 @FormatResult.__field_get_output(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !35
  %output = load i64, ptr %f.ptr, align 8, !dbg !35
  ret i64 %output, !dbg !35
}

define i64 @FormatResult.__field_set_output(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !35
  store i64 %1, ptr %f.ptr, align 8, !dbg !35
  ret i64 0, !dbg !35
}

define i64 @FormatResult.__field_get_changed(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !35
  %changed = load i64, ptr %f.ptr, align 8, !dbg !35
  ret i64 %changed, !dbg !35
}

define i64 @FormatResult.__field_set_changed(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !35
  store i64 %1, ptr %f.ptr, align 8, !dbg !35
  ret i64 0, !dbg !35
}

define i64 @FormatResult.__field_get_lines_changed(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !35
  %lines_changed = load i64, ptr %f.ptr, align 8, !dbg !35
  ret i64 %lines_changed, !dbg !35
}

define i64 @FormatResult.__field_set_lines_changed(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !35
  store i64 %1, ptr %f.ptr, align 8, !dbg !35
  ret i64 0, !dbg !35
}

define i64 @FormatResult.__field_get_error_message(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !35
  %error_message = load i64, ptr %f.ptr, align 8, !dbg !35
  ret i64 %error_message, !dbg !35
}

define i64 @FormatResult.__field_set_error_message(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !35
  store i64 %1, ptr %f.ptr, align 8, !dbg !35
  ret i64 0, !dbg !35
}

define i64 @FormatterState.__field_get_indent_level(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !35
  %indent_level = load i64, ptr %f.ptr, align 8, !dbg !35
  ret i64 %indent_level, !dbg !35
}

define i64 @FormatterState.__field_set_indent_level(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !35
  store i64 %1, ptr %f.ptr, align 8, !dbg !35
  ret i64 0, !dbg !35
}

define i64 @FormatterState.__field_get_in_block_comment(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !35
  %in_block_comment = load i64, ptr %f.ptr, align 8, !dbg !35
  ret i64 %in_block_comment, !dbg !35
}

define i64 @FormatterState.__field_set_in_block_comment(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !35
  store i64 %1, ptr %f.ptr, align 8, !dbg !35
  ret i64 0, !dbg !35
}

define i64 @FormatterState.__field_get_comment_depth(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !35
  %comment_depth = load i64, ptr %f.ptr, align 8, !dbg !35
  ret i64 %comment_depth, !dbg !35
}

define i64 @FormatterState.__field_set_comment_depth(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !35
  store i64 %1, ptr %f.ptr, align 8, !dbg !35
  ret i64 0, !dbg !35
}

define i64 @FormatterState.__field_get_in_string(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !35
  %in_string = load i64, ptr %f.ptr, align 8, !dbg !35
  ret i64 %in_string, !dbg !35
}

define i64 @FormatterState.__field_set_in_string(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !35
  store i64 %1, ptr %f.ptr, align 8, !dbg !35
  ret i64 0, !dbg !35
}

define i64 @FormatterState.__field_get_in_raw_string(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !35
  %in_raw_string = load i64, ptr %f.ptr, align 8, !dbg !35
  ret i64 %in_raw_string, !dbg !35
}

define i64 @FormatterState.__field_set_in_raw_string(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !35
  store i64 %1, ptr %f.ptr, align 8, !dbg !35
  ret i64 0, !dbg !35
}

define i64 @FormatterState.__field_get_in_triple_string(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !35
  %in_triple_string = load i64, ptr %f.ptr, align 8, !dbg !35
  ret i64 %in_triple_string, !dbg !35
}

define i64 @FormatterState.__field_set_in_triple_string(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !35
  store i64 %1, ptr %f.ptr, align 8, !dbg !35
  ret i64 0, !dbg !35
}

define i64 @FormatterState.__field_get_prev_was_blank(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !35
  %prev_was_blank = load i64, ptr %f.ptr, align 8, !dbg !35
  ret i64 %prev_was_blank, !dbg !35
}

define i64 @FormatterState.__field_set_prev_was_blank(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !35
  store i64 %1, ptr %f.ptr, align 8, !dbg !35
  ret i64 0, !dbg !35
}

define i64 @FormatterState.__field_get_import_block_start(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !35
  %import_block_start = load i64, ptr %f.ptr, align 8, !dbg !35
  ret i64 %import_block_start, !dbg !35
}

define i64 @FormatterState.__field_set_import_block_start(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !35
  store i64 %1, ptr %f.ptr, align 8, !dbg !35
  ret i64 0, !dbg !35
}

define i64 @FormatMode.FmtWrite() {
entry:
  ret i64 0, !dbg !35
}

define i64 @FormatMode.FmtCheck() {
entry:
  ret i64 1, !dbg !35
}

define i64 @FormatMode.FmtDiff() {
entry:
  ret i64 2, !dbg !35
}

define ptr @new_formatter_state() !dbg !36 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !37
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !37
  store i64 0, ptr %field, align 8, !dbg !37
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !37
  store i64 0, ptr %field1, align 8, !dbg !37
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !37
  store i64 0, ptr %field2, align 8, !dbg !37
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !37
  store i64 0, ptr %field3, align 8, !dbg !37
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !37
  store i64 0, ptr %field4, align 8, !dbg !37
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !37
  store i64 0, ptr %field5, align 8, !dbg !37
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !37
  store i64 0, ptr %field6, align 8, !dbg !37
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !37
  store i64 -1, ptr %field7, align 8, !dbg !37
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !37
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !37
  ret ptr %ret.ptr, !dbg !37
}

declare noalias ptr @malloc(i32)

define ptr @new_format_result() !dbg !38 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !39
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !39
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !39
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !39
  store i64 0, ptr %field1, align 8, !dbg !39
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !39
  store i64 0, ptr %field2, align 8, !dbg !39
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !39
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field3, align 8, !dbg !39
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !39
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !39
  ret ptr %ret.ptr, !dbg !39
}

define internal ptr @build_indent(i64 %0, i64 %1) !dbg !40 {
entry:
  %level = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %level, align 8, !dbg !39
  %width = alloca i64, align 8, !dbg !39
  store i64 %1, ptr %width, align 8, !dbg !39
  %level1 = load i64, ptr %level, align 8, !dbg !43
  %width2 = load i64, ptr %width, align 8, !dbg !43
  %mul = mul i64 %level1, %width2, !dbg !43
  %total = alloca i64, align 8, !dbg !43
  store i64 %mul, ptr %total, align 8, !dbg !43
    #dbg_declare(ptr %total, !42, !DIExpression(), !44)
  %le = icmp sle i64 %mul, 0, !dbg !43
  %le.i64 = zext i1 %le to i64, !dbg !43
  %cond = trunc i64 %le.i64 to i1, !dbg !43
  br i1 %cond, label %then, label %else, !dbg !43

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !45

else:                                             ; preds = %entry
  br label %merge, !dbg !45

merge:                                            ; preds = %else
  %eq = icmp eq i64 %mul, 1, !dbg !45
  %eq.i64 = zext i1 %eq to i64, !dbg !45
  %cond3 = trunc i64 %eq.i64 to i1, !dbg !45
  br i1 %cond3, label %then4, label %else5, !dbg !45

then4:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !46

else5:                                            ; preds = %merge
  br label %merge6, !dbg !46

merge6:                                           ; preds = %else5
  %eq7 = icmp eq i64 %mul, 2, !dbg !46
  %eq.i648 = zext i1 %eq7 to i64, !dbg !46
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !46
  br i1 %cond9, label %then10, label %else11, !dbg !46

then10:                                           ; preds = %merge6
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !47

else11:                                           ; preds = %merge6
  br label %merge12, !dbg !47

merge12:                                          ; preds = %else11
  %eq13 = icmp eq i64 %mul, 3, !dbg !47
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !47
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !47
  br i1 %cond15, label %then16, label %else17, !dbg !47

then16:                                           ; preds = %merge12
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !48

else17:                                           ; preds = %merge12
  br label %merge18, !dbg !48

merge18:                                          ; preds = %else17
  %eq19 = icmp eq i64 %mul, 4, !dbg !48
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !48
  %cond21 = trunc i64 %eq.i6420 to i1, !dbg !48
  br i1 %cond21, label %then22, label %else23, !dbg !48

then22:                                           ; preds = %merge18
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !49

else23:                                           ; preds = %merge18
  br label %merge24, !dbg !49

merge24:                                          ; preds = %else23
  %eq25 = icmp eq i64 %mul, 5, !dbg !49
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !49
  %cond27 = trunc i64 %eq.i6426 to i1, !dbg !49
  br i1 %cond27, label %then28, label %else29, !dbg !49

then28:                                           ; preds = %merge24
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !50

else29:                                           ; preds = %merge24
  br label %merge30, !dbg !50

merge30:                                          ; preds = %else29
  %eq31 = icmp eq i64 %mul, 6, !dbg !50
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !50
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !50
  br i1 %cond33, label %then34, label %else35, !dbg !50

then34:                                           ; preds = %merge30
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !51

else35:                                           ; preds = %merge30
  br label %merge36, !dbg !51

merge36:                                          ; preds = %else35
  %eq37 = icmp eq i64 %mul, 7, !dbg !51
  %eq.i6438 = zext i1 %eq37 to i64, !dbg !51
  %cond39 = trunc i64 %eq.i6438 to i1, !dbg !51
  br i1 %cond39, label %then40, label %else41, !dbg !51

then40:                                           ; preds = %merge36
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !52

else41:                                           ; preds = %merge36
  br label %merge42, !dbg !52

merge42:                                          ; preds = %else41
  %eq43 = icmp eq i64 %mul, 8, !dbg !52
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !52
  %cond45 = trunc i64 %eq.i6444 to i1, !dbg !52
  br i1 %cond45, label %then46, label %else47, !dbg !52

then46:                                           ; preds = %merge42
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !53

else47:                                           ; preds = %merge42
  br label %merge48, !dbg !53

merge48:                                          ; preds = %else47
  %eq49 = icmp eq i64 %mul, 9, !dbg !53
  %eq.i6450 = zext i1 %eq49 to i64, !dbg !53
  %cond51 = trunc i64 %eq.i6450 to i1, !dbg !53
  br i1 %cond51, label %then52, label %else53, !dbg !53

then52:                                           ; preds = %merge48
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !54

else53:                                           ; preds = %merge48
  br label %merge54, !dbg !54

merge54:                                          ; preds = %else53
  %eq55 = icmp eq i64 %mul, 10, !dbg !54
  %eq.i6456 = zext i1 %eq55 to i64, !dbg !54
  %cond57 = trunc i64 %eq.i6456 to i1, !dbg !54
  br i1 %cond57, label %then58, label %else59, !dbg !54

then58:                                           ; preds = %merge54
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !55

else59:                                           ; preds = %merge54
  br label %merge60, !dbg !55

merge60:                                          ; preds = %else59
  %eq61 = icmp eq i64 %mul, 11, !dbg !55
  %eq.i6462 = zext i1 %eq61 to i64, !dbg !55
  %cond63 = trunc i64 %eq.i6462 to i1, !dbg !55
  br i1 %cond63, label %then64, label %else65, !dbg !55

then64:                                           ; preds = %merge60
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !56

else65:                                           ; preds = %merge60
  br label %merge66, !dbg !56

merge66:                                          ; preds = %else65
  %eq67 = icmp eq i64 %mul, 12, !dbg !56
  %eq.i6468 = zext i1 %eq67 to i64, !dbg !56
  %cond69 = trunc i64 %eq.i6468 to i1, !dbg !56
  br i1 %cond69, label %then70, label %else71, !dbg !56

then70:                                           ; preds = %merge66
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !57

else71:                                           ; preds = %merge66
  br label %merge72, !dbg !57

merge72:                                          ; preds = %else71
  %eq73 = icmp eq i64 %mul, 13, !dbg !57
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !57
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !57
  br i1 %cond75, label %then76, label %else77, !dbg !57

then76:                                           ; preds = %merge72
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !58

else77:                                           ; preds = %merge72
  br label %merge78, !dbg !58

merge78:                                          ; preds = %else77
  %eq79 = icmp eq i64 %mul, 14, !dbg !58
  %eq.i6480 = zext i1 %eq79 to i64, !dbg !58
  %cond81 = trunc i64 %eq.i6480 to i1, !dbg !58
  br i1 %cond81, label %then82, label %else83, !dbg !58

then82:                                           ; preds = %merge78
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !59

else83:                                           ; preds = %merge78
  br label %merge84, !dbg !59

merge84:                                          ; preds = %else83
  %eq85 = icmp eq i64 %mul, 15, !dbg !59
  %eq.i6486 = zext i1 %eq85 to i64, !dbg !59
  %cond87 = trunc i64 %eq.i6486 to i1, !dbg !59
  br i1 %cond87, label %then88, label %else89, !dbg !59

then88:                                           ; preds = %merge84
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !60

else89:                                           ; preds = %merge84
  br label %merge90, !dbg !60

merge90:                                          ; preds = %else89
  %eq91 = icmp eq i64 %mul, 16, !dbg !60
  %eq.i6492 = zext i1 %eq91 to i64, !dbg !60
  %cond93 = trunc i64 %eq.i6492 to i1, !dbg !60
  br i1 %cond93, label %then94, label %else95, !dbg !60

then94:                                           ; preds = %merge90
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !61

else95:                                           ; preds = %merge90
  br label %merge96, !dbg !61

merge96:                                          ; preds = %else95
  %eq97 = icmp eq i64 %mul, 17, !dbg !61
  %eq.i6498 = zext i1 %eq97 to i64, !dbg !61
  %cond99 = trunc i64 %eq.i6498 to i1, !dbg !61
  br i1 %cond99, label %then100, label %else101, !dbg !61

then100:                                          ; preds = %merge96
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !62

else101:                                          ; preds = %merge96
  br label %merge102, !dbg !62

merge102:                                         ; preds = %else101
  %eq103 = icmp eq i64 %mul, 18, !dbg !62
  %eq.i64104 = zext i1 %eq103 to i64, !dbg !62
  %cond105 = trunc i64 %eq.i64104 to i1, !dbg !62
  br i1 %cond105, label %then106, label %else107, !dbg !62

then106:                                          ; preds = %merge102
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), !dbg !63

else107:                                          ; preds = %merge102
  br label %merge108, !dbg !63

merge108:                                         ; preds = %else107
  %eq109 = icmp eq i64 %mul, 19, !dbg !63
  %eq.i64110 = zext i1 %eq109 to i64, !dbg !63
  %cond111 = trunc i64 %eq.i64110 to i1, !dbg !63
  br i1 %cond111, label %then112, label %else113, !dbg !63

then112:                                          ; preds = %merge108
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !64

else113:                                          ; preds = %merge108
  br label %merge114, !dbg !64

merge114:                                         ; preds = %else113
  %eq115 = icmp eq i64 %mul, 20, !dbg !64
  %eq.i64116 = zext i1 %eq115 to i64, !dbg !64
  %cond117 = trunc i64 %eq.i64116 to i1, !dbg !64
  br i1 %cond117, label %then118, label %else119, !dbg !64

then118:                                          ; preds = %merge114
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !65

else119:                                          ; preds = %merge114
  br label %merge120, !dbg !65

merge120:                                         ; preds = %else119
  %eq121 = icmp eq i64 %mul, 21, !dbg !65
  %eq.i64122 = zext i1 %eq121 to i64, !dbg !65
  %cond123 = trunc i64 %eq.i64122 to i1, !dbg !65
  br i1 %cond123, label %then124, label %else125, !dbg !65

then124:                                          ; preds = %merge120
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !66

else125:                                          ; preds = %merge120
  br label %merge126, !dbg !66

merge126:                                         ; preds = %else125
  %eq127 = icmp eq i64 %mul, 22, !dbg !66
  %eq.i64128 = zext i1 %eq127 to i64, !dbg !66
  %cond129 = trunc i64 %eq.i64128 to i1, !dbg !66
  br i1 %cond129, label %then130, label %else131, !dbg !66

then130:                                          ; preds = %merge126
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !67

else131:                                          ; preds = %merge126
  br label %merge132, !dbg !67

merge132:                                         ; preds = %else131
  %eq133 = icmp eq i64 %mul, 23, !dbg !67
  %eq.i64134 = zext i1 %eq133 to i64, !dbg !67
  %cond135 = trunc i64 %eq.i64134 to i1, !dbg !67
  br i1 %cond135, label %then136, label %else137, !dbg !67

then136:                                          ; preds = %merge132
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), !dbg !68

else137:                                          ; preds = %merge132
  br label %merge138, !dbg !68

merge138:                                         ; preds = %else137
  %eq139 = icmp eq i64 %mul, 24, !dbg !68
  %eq.i64140 = zext i1 %eq139 to i64, !dbg !68
  %cond141 = trunc i64 %eq.i64140 to i1, !dbg !68
  br i1 %cond141, label %then142, label %else143, !dbg !68

then142:                                          ; preds = %merge138
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !69

else143:                                          ; preds = %merge138
  br label %merge144, !dbg !69

merge144:                                         ; preds = %else143
  %eq145 = icmp eq i64 %mul, 25, !dbg !69
  %eq.i64146 = zext i1 %eq145 to i64, !dbg !69
  %cond147 = trunc i64 %eq.i64146 to i1, !dbg !69
  br i1 %cond147, label %then148, label %else149, !dbg !69

then148:                                          ; preds = %merge144
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), !dbg !70

else149:                                          ; preds = %merge144
  br label %merge150, !dbg !70

merge150:                                         ; preds = %else149
  %eq151 = icmp eq i64 %mul, 26, !dbg !70
  %eq.i64152 = zext i1 %eq151 to i64, !dbg !70
  %cond153 = trunc i64 %eq.i64152 to i1, !dbg !70
  br i1 %cond153, label %then154, label %else155, !dbg !70

then154:                                          ; preds = %merge150
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), !dbg !71

else155:                                          ; preds = %merge150
  br label %merge156, !dbg !71

merge156:                                         ; preds = %else155
  %eq157 = icmp eq i64 %mul, 27, !dbg !71
  %eq.i64158 = zext i1 %eq157 to i64, !dbg !71
  %cond159 = trunc i64 %eq.i64158 to i1, !dbg !71
  br i1 %cond159, label %then160, label %else161, !dbg !71

then160:                                          ; preds = %merge156
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), !dbg !72

else161:                                          ; preds = %merge156
  br label %merge162, !dbg !72

merge162:                                         ; preds = %else161
  %eq163 = icmp eq i64 %mul, 28, !dbg !72
  %eq.i64164 = zext i1 %eq163 to i64, !dbg !72
  %cond165 = trunc i64 %eq.i64164 to i1, !dbg !72
  br i1 %cond165, label %then166, label %else167, !dbg !72

then166:                                          ; preds = %merge162
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), !dbg !73

else167:                                          ; preds = %merge162
  br label %merge168, !dbg !73

merge168:                                         ; preds = %else167
  %eq169 = icmp eq i64 %mul, 29, !dbg !73
  %eq.i64170 = zext i1 %eq169 to i64, !dbg !73
  %cond171 = trunc i64 %eq.i64170 to i1, !dbg !73
  br i1 %cond171, label %then172, label %else173, !dbg !73

then172:                                          ; preds = %merge168
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), !dbg !74

else173:                                          ; preds = %merge168
  br label %merge174, !dbg !74

merge174:                                         ; preds = %else173
  %eq175 = icmp eq i64 %mul, 30, !dbg !74
  %eq.i64176 = zext i1 %eq175 to i64, !dbg !74
  %cond177 = trunc i64 %eq.i64176 to i1, !dbg !74
  br i1 %cond177, label %then178, label %else179, !dbg !74

then178:                                          ; preds = %merge174
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), !dbg !75

else179:                                          ; preds = %merge174
  br label %merge180, !dbg !75

merge180:                                         ; preds = %else179
  %eq181 = icmp eq i64 %mul, 31, !dbg !75
  %eq.i64182 = zext i1 %eq181 to i64, !dbg !75
  %cond183 = trunc i64 %eq.i64182 to i1, !dbg !75
  br i1 %cond183, label %then184, label %else185, !dbg !75

then184:                                          ; preds = %merge180
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), !dbg !76

else185:                                          ; preds = %merge180
  br label %merge186, !dbg !76

merge186:                                         ; preds = %else185
  %eq187 = icmp eq i64 %mul, 32, !dbg !76
  %eq.i64188 = zext i1 %eq187 to i64, !dbg !76
  %cond189 = trunc i64 %eq.i64188 to i1, !dbg !76
  br i1 %cond189, label %then190, label %else191, !dbg !76

then190:                                          ; preds = %merge186
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), !dbg !77

else191:                                          ; preds = %merge186
  br label %merge192, !dbg !77

merge192:                                         ; preds = %else191
  %eq193 = icmp eq i64 %mul, 33, !dbg !77
  %eq.i64194 = zext i1 %eq193 to i64, !dbg !77
  %cond195 = trunc i64 %eq.i64194 to i1, !dbg !77
  br i1 %cond195, label %then196, label %else197, !dbg !77

then196:                                          ; preds = %merge192
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), !dbg !78

else197:                                          ; preds = %merge192
  br label %merge198, !dbg !78

merge198:                                         ; preds = %else197
  %eq199 = icmp eq i64 %mul, 34, !dbg !78
  %eq.i64200 = zext i1 %eq199 to i64, !dbg !78
  %cond201 = trunc i64 %eq.i64200 to i1, !dbg !78
  br i1 %cond201, label %then202, label %else203, !dbg !78

then202:                                          ; preds = %merge198
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), !dbg !79

else203:                                          ; preds = %merge198
  br label %merge204, !dbg !79

merge204:                                         ; preds = %else203
  %eq205 = icmp eq i64 %mul, 35, !dbg !79
  %eq.i64206 = zext i1 %eq205 to i64, !dbg !79
  %cond207 = trunc i64 %eq.i64206 to i1, !dbg !79
  br i1 %cond207, label %then208, label %else209, !dbg !79

then208:                                          ; preds = %merge204
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), !dbg !80

else209:                                          ; preds = %merge204
  br label %merge210, !dbg !80

merge210:                                         ; preds = %else209
  %eq211 = icmp eq i64 %mul, 36, !dbg !80
  %eq.i64212 = zext i1 %eq211 to i64, !dbg !80
  %cond213 = trunc i64 %eq.i64212 to i1, !dbg !80
  br i1 %cond213, label %then214, label %else215, !dbg !80

then214:                                          ; preds = %merge210
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), !dbg !81

else215:                                          ; preds = %merge210
  br label %merge216, !dbg !81

merge216:                                         ; preds = %else215
  %eq217 = icmp eq i64 %mul, 37, !dbg !81
  %eq.i64218 = zext i1 %eq217 to i64, !dbg !81
  %cond219 = trunc i64 %eq.i64218 to i1, !dbg !81
  br i1 %cond219, label %then220, label %else221, !dbg !81

then220:                                          ; preds = %merge216
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), !dbg !82

else221:                                          ; preds = %merge216
  br label %merge222, !dbg !82

merge222:                                         ; preds = %else221
  %eq223 = icmp eq i64 %mul, 38, !dbg !82
  %eq.i64224 = zext i1 %eq223 to i64, !dbg !82
  %cond225 = trunc i64 %eq.i64224 to i1, !dbg !82
  br i1 %cond225, label %then226, label %else227, !dbg !82

then226:                                          ; preds = %merge222
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), !dbg !83

else227:                                          ; preds = %merge222
  br label %merge228, !dbg !83

merge228:                                         ; preds = %else227
  %eq229 = icmp eq i64 %mul, 39, !dbg !83
  %eq.i64230 = zext i1 %eq229 to i64, !dbg !83
  %cond231 = trunc i64 %eq.i64230 to i1, !dbg !83
  br i1 %cond231, label %then232, label %else233, !dbg !83

then232:                                          ; preds = %merge228
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr), !dbg !84

else233:                                          ; preds = %merge228
  br label %merge234, !dbg !84

merge234:                                         ; preds = %else233
  %eq235 = icmp eq i64 %mul, 40, !dbg !84
  %eq.i64236 = zext i1 %eq235 to i64, !dbg !84
  %cond237 = trunc i64 %eq.i64236 to i1, !dbg !84
  br i1 %cond237, label %then238, label %else239, !dbg !84

then238:                                          ; preds = %merge234
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), !dbg !85

else239:                                          ; preds = %merge234
  br label %merge240, !dbg !85

merge240:                                         ; preds = %else239
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr), !dbg !86
}

define internal ptr @trim_trailing(ptr %0) !dbg !87 {
entry:
  %line = alloca ptr, align 8, !dbg !86
  store ptr %0, ptr %line, align 8, !dbg !86
  %line1 = load ptr, ptr %line, align 8, !dbg !90
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !90
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !90
  %call = call i64 @last_nonws(ptr %a.ptr), !dbg !90
  %end = alloca i64, align 8, !dbg !90
  store i64 %call, ptr %end, align 8, !dbg !90
    #dbg_declare(ptr %end, !89, !DIExpression(), !91)
  %eq = icmp eq i64 %call, 0, !dbg !90
  %eq.i64 = zext i1 %eq to i64, !dbg !90
  %cond = trunc i64 %eq.i64 to i1, !dbg !90
  br i1 %cond, label %then, label %else, !dbg !90

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr), !dbg !92

else:                                             ; preds = %entry
  br label %merge, !dbg !92

merge:                                            ; preds = %else
  %line2 = load ptr, ptr %line, align 8, !dbg !92
  %v.i643 = ptrtoint ptr %line2 to i64, !dbg !92
  %call4 = call i64 @len(i64 %v.i643), !dbg !92
  %eq5 = icmp eq i64 %call, %call4, !dbg !92
  %eq.i646 = zext i1 %eq5 to i64, !dbg !92
  %cond7 = trunc i64 %eq.i646 to i1, !dbg !92
  br i1 %cond7, label %then8, label %else9, !dbg !92

then8:                                            ; preds = %merge
  %line11 = load ptr, ptr %line, align 8, !dbg !93
  %v.i6412 = ptrtoint ptr %line11 to i64, !dbg !93
  %ret.ptr = inttoptr i64 %v.i6412 to ptr, !dbg !93
  ret ptr %ret.ptr, !dbg !93

else9:                                            ; preds = %merge
  br label %merge10, !dbg !93

merge10:                                          ; preds = %else9
  %line13 = load ptr, ptr %line, align 8, !dbg !94
  %v.i6414 = ptrtoint ptr %line13 to i64, !dbg !94
  %call15 = call ptr @slice(i64 %v.i6414, i64 0, i64 %call), !dbg !94
  %r.nat = ptrtoint ptr %call15 to i64, !dbg !94
  %ret.ptr16 = inttoptr i64 %r.nat to ptr, !dbg !94
  ret ptr %ret.ptr16, !dbg !94
}

declare ptr @slice(ptr, i64, i64)

define internal i1 @line_opens_block(ptr %0) !dbg !95 {
entry:
  %line = alloca ptr, align 8, !dbg !94
  store ptr %0, ptr %line, align 8, !dbg !94
  %eff = alloca i64, align 8, !dbg !103
  %line1 = load ptr, ptr %line, align 8, !dbg !103
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !103
  %call = call i64 @len(i64 %v.i64), !dbg !103
  store i64 %call, ptr %eff, align 8, !dbg !103
    #dbg_declare(ptr %eff, !97, !DIExpression(), !104)
  %j = alloca i64, align 8, !dbg !105
  store i64 0, ptr %j, align 8, !dbg !105
    #dbg_declare(ptr %j, !98, !DIExpression(), !106)
  %qs = alloca i64, align 8, !dbg !107
  store i64 0, ptr %qs, align 8, !dbg !107
    #dbg_declare(ptr %qs, !99, !DIExpression(), !108)
  br label %while.cond, !dbg !109

while.cond:                                       ; preds = %merge, %entry
  %j2 = load i64, ptr %j, align 8, !dbg !109
  %add = add i64 %j2, 1, !dbg !109
  %eff3 = load i64, ptr %eff, align 8, !dbg !109
  %lt = icmp slt i64 %add, %eff3, !dbg !109
  %lt.i64 = zext i1 %lt to i64, !dbg !109
  %cond = trunc i64 %lt.i64 to i1, !dbg !109
  br i1 %cond, label %while.body, label %while.end, !dbg !109

while.body:                                       ; preds = %while.cond
  %line4 = load ptr, ptr %line, align 8, !dbg !110
  %v.i645 = ptrtoint ptr %line4 to i64, !dbg !110
  %j6 = load i64, ptr %j, align 8, !dbg !110
  %chr = call i64 @byte_at(i64 %v.i645, i64 %j6), !dbg !110
  %c = alloca i64, align 8, !dbg !110
  store i64 %chr, ptr %c, align 8, !dbg !110
    #dbg_declare(ptr %c, !100, !DIExpression(), !111)
  %qs7 = load i64, ptr %qs, align 8, !dbg !110
  %and.l = trunc i64 %qs7 to i1, !dbg !110
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !110

while.end:                                        ; preds = %while.cond
  %line67 = load ptr, ptr %line, align 8, !dbg !112
  %v.i6468 = ptrtoint ptr %line67 to i64, !dbg !112
  %eff69 = load i64, ptr %eff, align 8, !dbg !112
  %call70 = call ptr @slice(i64 %v.i6468, i64 0, i64 %eff69), !dbg !112
  %r.nat = ptrtoint ptr %call70 to i64, !dbg !112
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !112
  %call71 = call i64 @last_nonws(ptr %a.ptr), !dbg !112
  %end = alloca i64, align 8, !dbg !112
  store i64 %call71, ptr %end, align 8, !dbg !112
    #dbg_declare(ptr %end, !101, !DIExpression(), !113)
  %eq72 = icmp eq i64 %call71, 0, !dbg !112
  %eq.i6473 = zext i1 %eq72 to i64, !dbg !112
  %cond74 = trunc i64 %eq.i6473 to i1, !dbg !112
  br i1 %cond74, label %then75, label %else76, !dbg !112

and.rhs:                                          ; preds = %while.body
  %eq = icmp eq i64 %chr, 92, !dbg !110
  %eq.i64 = zext i1 %eq to i64, !dbg !110
  %and.r = trunc i64 %eq.i64 to i1, !dbg !110
  br label %and.merge, !dbg !110

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %eq.i64, %and.rhs ], !dbg !110
  %cond8 = trunc i64 %and to i1, !dbg !110
  br i1 %cond8, label %then, label %else, !dbg !110

then:                                             ; preds = %and.merge
  %j9 = load i64, ptr %j, align 8, !dbg !114
  %add10 = add i64 %j9, 1, !dbg !114
  store i64 %add10, ptr %j, align 8, !dbg !114
  br label %merge, !dbg !114

else:                                             ; preds = %and.merge
  %qs11 = load i64, ptr %qs, align 8, !dbg !114
  %and.l12 = trunc i64 %qs11 to i1, !dbg !114
  br i1 %and.l12, label %and.rhs13, label %and.merge14, !dbg !114

merge:                                            ; preds = %merge22, %then
  %ifval64 = phi i64 [ %add10, %then ], [ %ifval63, %merge22 ], !dbg !115
  %j65 = load i64, ptr %j, align 8, !dbg !116
  %add66 = add i64 %j65, 1, !dbg !116
  store i64 %add66, ptr %j, align 8, !dbg !116
  br label %while.cond, !dbg !116

and.rhs13:                                        ; preds = %else
  %eq15 = icmp eq i64 %chr, 34, !dbg !114
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !114
  %and.r17 = trunc i64 %eq.i6416 to i1, !dbg !114
  br label %and.merge14, !dbg !114

and.merge14:                                      ; preds = %and.rhs13, %else
  %and18 = phi i64 [ 0, %else ], [ %eq.i6416, %and.rhs13 ], !dbg !114
  %cond19 = trunc i64 %and18 to i1, !dbg !114
  br i1 %cond19, label %then20, label %else21, !dbg !114

then20:                                           ; preds = %and.merge14
  store i64 0, ptr %qs, align 8, !dbg !117
  br label %merge22, !dbg !117

else21:                                           ; preds = %and.merge14
  %qs23 = load i64, ptr %qs, align 8, !dbg !117
  %not.cmp = icmp eq i64 %qs23, 0, !dbg !117
  %not = zext i1 %not.cmp to i64, !dbg !117
  %and.l24 = trunc i64 %not to i1, !dbg !117
  br i1 %and.l24, label %and.rhs25, label %and.merge26, !dbg !117

merge22:                                          ; preds = %merge34, %then20
  %ifval63 = phi i64 [ 0, %then20 ], [ %ifval62, %merge34 ], !dbg !115
  br label %merge, !dbg !115

and.rhs25:                                        ; preds = %else21
  %eq27 = icmp eq i64 %chr, 34, !dbg !117
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !117
  %and.r29 = trunc i64 %eq.i6428 to i1, !dbg !117
  br label %and.merge26, !dbg !117

and.merge26:                                      ; preds = %and.rhs25, %else21
  %and30 = phi i64 [ 0, %else21 ], [ %eq.i6428, %and.rhs25 ], !dbg !117
  %cond31 = trunc i64 %and30 to i1, !dbg !117
  br i1 %cond31, label %then32, label %else33, !dbg !117

then32:                                           ; preds = %and.merge26
  store i64 1, ptr %qs, align 8, !dbg !118
  br label %merge34, !dbg !118

else33:                                           ; preds = %and.merge26
  %qs35 = load i64, ptr %qs, align 8, !dbg !118
  %not.cmp36 = icmp eq i64 %qs35, 0, !dbg !118
  %not37 = zext i1 %not.cmp36 to i64, !dbg !118
  %and.l38 = trunc i64 %not37 to i1, !dbg !118
  br i1 %and.l38, label %and.rhs39, label %and.merge40, !dbg !118

merge34:                                          ; preds = %merge60, %then32
  %ifval62 = phi i64 [ 1, %then32 ], [ %ifval, %merge60 ], !dbg !115
  br label %merge22, !dbg !115

and.rhs39:                                        ; preds = %else33
  %eq41 = icmp eq i64 %chr, 47, !dbg !118
  %eq.i6442 = zext i1 %eq41 to i64, !dbg !118
  %and.r43 = trunc i64 %eq.i6442 to i1, !dbg !118
  br label %and.merge40, !dbg !118

and.merge40:                                      ; preds = %and.rhs39, %else33
  %and44 = phi i64 [ 0, %else33 ], [ %eq.i6442, %and.rhs39 ], !dbg !118
  %and.l45 = trunc i64 %and44 to i1, !dbg !118
  br i1 %and.l45, label %and.rhs46, label %and.merge47, !dbg !118

and.rhs46:                                        ; preds = %and.merge40
  %line48 = load ptr, ptr %line, align 8, !dbg !118
  %v.i6449 = ptrtoint ptr %line48 to i64, !dbg !118
  %j50 = load i64, ptr %j, align 8, !dbg !118
  %add51 = add i64 %j50, 1, !dbg !118
  %chr52 = call i64 @byte_at(i64 %v.i6449, i64 %add51), !dbg !118
  %eq53 = icmp eq i64 %chr52, 47, !dbg !118
  %eq.i6454 = zext i1 %eq53 to i64, !dbg !118
  %and.r55 = trunc i64 %eq.i6454 to i1, !dbg !118
  br label %and.merge47, !dbg !118

and.merge47:                                      ; preds = %and.rhs46, %and.merge40
  %and56 = phi i64 [ 0, %and.merge40 ], [ %eq.i6454, %and.rhs46 ], !dbg !118
  %cond57 = trunc i64 %and56 to i1, !dbg !118
  br i1 %cond57, label %then58, label %else59, !dbg !118

then58:                                           ; preds = %and.merge47
  %j61 = load i64, ptr %j, align 8, !dbg !115
  store i64 %j61, ptr %eff, align 8, !dbg !115
  br label %merge60, !dbg !115

else59:                                           ; preds = %and.merge47
  br label %merge60, !dbg !115

merge60:                                          ; preds = %else59, %then58
  %ifval = phi i64 [ %j61, %then58 ], [ 0, %else59 ], !dbg !115
  br label %merge34, !dbg !115

then75:                                           ; preds = %while.end
  ret i1 false, !dbg !119

else76:                                           ; preds = %while.end
  br label %merge77, !dbg !119

merge77:                                          ; preds = %else76
  %line78 = load ptr, ptr %line, align 8, !dbg !120
  %v.i6479 = ptrtoint ptr %line78 to i64, !dbg !120
  %sub = sub i64 %call71, 1, !dbg !120
  %chr80 = call i64 @byte_at(i64 %v.i6479, i64 %sub), !dbg !120
  %b = alloca i64, align 8, !dbg !120
  store i64 %chr80, ptr %b, align 8, !dbg !120
    #dbg_declare(ptr %b, !102, !DIExpression(), !121)
  %eq81 = icmp eq i64 %chr80, 123, !dbg !120
  %eq.i6482 = zext i1 %eq81 to i64, !dbg !120
  %or.l = trunc i64 %eq.i6482 to i1, !dbg !120
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !120

or.rhs:                                           ; preds = %merge77
  %eq83 = icmp eq i64 %chr80, 40, !dbg !120
  %eq.i6484 = zext i1 %eq83 to i64, !dbg !120
  br label %or.merge, !dbg !120

or.merge:                                         ; preds = %or.rhs, %merge77
  %or = phi i64 [ 1, %merge77 ], [ %eq.i6484, %or.rhs ], !dbg !120
  %cond85 = trunc i64 %or to i1, !dbg !120
  br i1 %cond85, label %then86, label %else87, !dbg !120

then86:                                           ; preds = %or.merge
  ret i1 true, !dbg !122

else87:                                           ; preds = %or.merge
  br label %merge88, !dbg !122

merge88:                                          ; preds = %else87
  ret i1 false, !dbg !123
}

define internal i1 @line_closes_block(ptr %0) !dbg !124 {
entry:
  %line = alloca ptr, align 8, !dbg !123
  store ptr %0, ptr %line, align 8, !dbg !123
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
  %chr = call i64 @byte_at(i64 %v.i646, i64 %call), !dbg !131
  %b = alloca i64, align 8, !dbg !131
  store i64 %chr, ptr %b, align 8, !dbg !131
    #dbg_declare(ptr %b, !127, !DIExpression(), !132)
  %eq = icmp eq i64 %chr, 125, !dbg !131
  %eq.i64 = zext i1 %eq to i64, !dbg !131
  %or.l = trunc i64 %eq.i64 to i1, !dbg !131
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !131

or.rhs:                                           ; preds = %merge
  %eq7 = icmp eq i64 %chr, 41, !dbg !131
  %eq.i648 = zext i1 %eq7 to i64, !dbg !131
  br label %or.merge, !dbg !131

or.merge:                                         ; preds = %or.rhs, %merge
  %or = phi i64 [ 1, %merge ], [ %eq.i648, %or.rhs ], !dbg !131
  %cond9 = trunc i64 %or to i1, !dbg !131
  br i1 %cond9, label %then10, label %else11, !dbg !131

then10:                                           ; preds = %or.merge
  ret i1 true, !dbg !133

else11:                                           ; preds = %or.merge
  br label %merge12, !dbg !133

merge12:                                          ; preds = %else11
  ret i1 false, !dbg !134
}

define internal ptr @strip_leading(ptr %0) !dbg !135 {
entry:
  %line = alloca ptr, align 8, !dbg !134
  store ptr %0, ptr %line, align 8, !dbg !134
  %line1 = load ptr, ptr %line, align 8, !dbg !138
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !138
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !138
  %call = call i64 @skip_ws(ptr %a.ptr), !dbg !138
  %s = alloca i64, align 8, !dbg !138
  store i64 %call, ptr %s, align 8, !dbg !138
    #dbg_declare(ptr %s, !137, !DIExpression(), !139)
  %line2 = load ptr, ptr %line, align 8, !dbg !138
  %v.i643 = ptrtoint ptr %line2 to i64, !dbg !138
  %call4 = call i64 @len(i64 %v.i643), !dbg !138
  %ge = icmp sge i64 %call, %call4, !dbg !138
  %ge.i64 = zext i1 %ge to i64, !dbg !138
  %cond = trunc i64 %ge.i64 to i1, !dbg !138
  br i1 %cond, label %then, label %else, !dbg !138

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr), !dbg !140

else:                                             ; preds = %entry
  br label %merge, !dbg !140

merge:                                            ; preds = %else
  %line5 = load ptr, ptr %line, align 8, !dbg !141
  %v.i646 = ptrtoint ptr %line5 to i64, !dbg !141
  %line7 = load ptr, ptr %line, align 8, !dbg !141
  %v.i648 = ptrtoint ptr %line7 to i64, !dbg !141
  %call9 = call i64 @len(i64 %v.i648), !dbg !141
  %call10 = call ptr @slice(i64 %v.i646, i64 %call, i64 %call9), !dbg !141
  %r.nat = ptrtoint ptr %call10 to i64, !dbg !141
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !141
  ret ptr %ret.ptr, !dbg !141
}

define internal ptr @split_lines(ptr %0) !dbg !142 {
entry:
  %source = alloca ptr, align 8, !dbg !141
  store ptr %0, ptr %source, align 8, !dbg !141
  %lines = alloca i64, align 8, !dbg !147
  %call = call i64 @List.new(), !dbg !147
  store i64 %call, ptr %lines, align 8, !dbg !147
    #dbg_declare(ptr %lines, !144, !DIExpression(), !148)
  %start = alloca i64, align 8, !dbg !149
  store i64 0, ptr %start, align 8, !dbg !149
    #dbg_declare(ptr %start, !145, !DIExpression(), !150)
  %i = alloca i64, align 8, !dbg !151
  store i64 0, ptr %i, align 8, !dbg !151
    #dbg_declare(ptr %i, !146, !DIExpression(), !152)
  br label %while.cond, !dbg !153

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !153
  %source2 = load ptr, ptr %source, align 8, !dbg !153
  %v.i64 = ptrtoint ptr %source2 to i64, !dbg !153
  %call3 = call i64 @len(i64 %v.i64), !dbg !153
  %lt = icmp slt i64 %i1, %call3, !dbg !153
  %lt.i64 = zext i1 %lt to i64, !dbg !153
  %cond = trunc i64 %lt.i64 to i1, !dbg !153
  br i1 %cond, label %while.body, label %while.end, !dbg !153

while.body:                                       ; preds = %while.cond
  %source4 = load ptr, ptr %source, align 8, !dbg !153
  %v.i645 = ptrtoint ptr %source4 to i64, !dbg !153
  %i6 = load i64, ptr %i, align 8, !dbg !153
  %chr = call i64 @byte_at(i64 %v.i645, i64 %i6), !dbg !153
  %eq = icmp eq i64 %chr, 10, !dbg !153
  %eq.i64 = zext i1 %eq to i64, !dbg !153
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !153
  br i1 %cond7, label %then, label %else, !dbg !153

while.end:                                        ; preds = %while.cond
  %start18 = load i64, ptr %start, align 8, !dbg !154
  %source19 = load ptr, ptr %source, align 8, !dbg !154
  %v.i6420 = ptrtoint ptr %source19 to i64, !dbg !154
  %call21 = call i64 @len(i64 %v.i6420), !dbg !154
  %le = icmp sle i64 %start18, %call21, !dbg !154
  %le.i64 = zext i1 %le to i64, !dbg !154
  %cond22 = trunc i64 %le.i64 to i1, !dbg !154
  br i1 %cond22, label %then23, label %else24, !dbg !154

then:                                             ; preds = %while.body
  %lines8 = load i64, ptr %lines, align 8, !dbg !153
  %source9 = load ptr, ptr %source, align 8, !dbg !153
  %v.i6410 = ptrtoint ptr %source9 to i64, !dbg !153
  %start11 = load i64, ptr %start, align 8, !dbg !153
  %i12 = load i64, ptr %i, align 8, !dbg !153
  %call13 = call ptr @slice(i64 %v.i6410, i64 %start11, i64 %i12), !dbg !153
  %r.nat = ptrtoint ptr %call13 to i64, !dbg !153
  %call14 = call i64 @List.push(i64 %lines8, i64 %r.nat), !dbg !153
  %i15 = load i64, ptr %i, align 8, !dbg !155
  %add = add i64 %i15, 1, !dbg !155
  store i64 %add, ptr %start, align 8, !dbg !155
  br label %merge, !dbg !155

else:                                             ; preds = %while.body
  br label %merge, !dbg !155

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !155
  %i16 = load i64, ptr %i, align 8, !dbg !154
  %add17 = add i64 %i16, 1, !dbg !154
  store i64 %add17, ptr %i, align 8, !dbg !154
  br label %while.cond, !dbg !154

then23:                                           ; preds = %while.end
  %lines26 = load i64, ptr %lines, align 8, !dbg !154
  %source27 = load ptr, ptr %source, align 8, !dbg !154
  %v.i6428 = ptrtoint ptr %source27 to i64, !dbg !154
  %start29 = load i64, ptr %start, align 8, !dbg !154
  %source30 = load ptr, ptr %source, align 8, !dbg !154
  %v.i6431 = ptrtoint ptr %source30 to i64, !dbg !154
  %call32 = call i64 @len(i64 %v.i6431), !dbg !154
  %call33 = call ptr @slice(i64 %v.i6428, i64 %start29, i64 %call32), !dbg !154
  %r.nat34 = ptrtoint ptr %call33 to i64, !dbg !154
  %call35 = call i64 @List.push(i64 %lines26, i64 %r.nat34), !dbg !154
  br label %merge25, !dbg !154

else24:                                           ; preds = %while.end
  br label %merge25, !dbg !154

merge25:                                          ; preds = %else24, %then23
  %ifval36 = phi i64 [ %call35, %then23 ], [ 0, %else24 ], !dbg !154
  %lines37 = load i64, ptr %lines, align 8, !dbg !156
  %ret.ptr = inttoptr i64 %lines37 to ptr, !dbg !156
  ret ptr %ret.ptr, !dbg !156
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

define internal ptr @join_lines(ptr %0) !dbg !157 {
entry:
  %lines = alloca i64, align 8, !dbg !156
  store ptr %0, ptr %lines, align 8, !dbg !156
  %lines1 = load i64, ptr %lines, align 8, !dbg !156
  %call = call i64 @List.len(i64 %lines1), !dbg !156
  %eq = icmp eq i64 %call, 0, !dbg !156
  %eq.i64 = zext i1 %eq to i64, !dbg !156
  %cond = trunc i64 %eq.i64 to i1, !dbg !156
  br i1 %cond, label %then, label %else, !dbg !156

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr), !dbg !162

else:                                             ; preds = %entry
  br label %merge, !dbg !162

merge:                                            ; preds = %else
  %call2 = call ptr @fmt_newline_str(), !dbg !163
  %r.nat = ptrtoint ptr %call2 to i64, !dbg !163
  %nl = alloca i64, align 8, !dbg !163
  store i64 %r.nat, ptr %nl, align 8, !dbg !163
    #dbg_declare(ptr %nl, !159, !DIExpression(), !164)
  %result = alloca ptr, align 8, !dbg !165
  %lines3 = load i64, ptr %lines, align 8, !dbg !165
  %idx = call i64 @List.__index(i64 %lines3, i64 0), !dbg !165
  store i64 %idx, ptr %result, align 8, !dbg !165
    #dbg_declare(ptr %result, !160, !DIExpression(), !166)
  %i = alloca i64, align 8, !dbg !167
  store i64 1, ptr %i, align 8, !dbg !167
    #dbg_declare(ptr %i, !161, !DIExpression(), !168)
  br label %while.cond, !dbg !169

while.cond:                                       ; preds = %while.body, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !169
  %lines5 = load i64, ptr %lines, align 8, !dbg !169
  %call6 = call i64 @List.len(i64 %lines5), !dbg !169
  %lt = icmp slt i64 %i4, %call6, !dbg !169
  %lt.i64 = zext i1 %lt to i64, !dbg !169
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !169
  br i1 %cond7, label %while.body, label %while.end, !dbg !169

while.body:                                       ; preds = %while.cond
  %result8 = load ptr, ptr %result, align 8, !dbg !170
  %v.i64 = ptrtoint ptr %result8 to i64, !dbg !170
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !170
  %a.ptr9 = inttoptr i64 %r.nat to ptr, !dbg !170
  %call10 = call ptr @scat(ptr %a.ptr, ptr %a.ptr9), !dbg !170
  %r.nat11 = ptrtoint ptr %call10 to i64, !dbg !170
  %lines12 = load i64, ptr %lines, align 8, !dbg !170
  %i13 = load i64, ptr %i, align 8, !dbg !170
  %idx14 = call i64 @List.__index(i64 %lines12, i64 %i13), !dbg !170
  %a.ptr15 = inttoptr i64 %r.nat11 to ptr, !dbg !170
  %a.ptr16 = inttoptr i64 %idx14 to ptr, !dbg !170
  %call17 = call ptr @scat(ptr %a.ptr15, ptr %a.ptr16), !dbg !170
  %r.nat18 = ptrtoint ptr %call17 to i64, !dbg !170
  store i64 %r.nat18, ptr %result, align 8, !dbg !170
  %i19 = load i64, ptr %i, align 8, !dbg !171
  %add = add i64 %i19, 1, !dbg !171
  store i64 %add, ptr %i, align 8, !dbg !171
  br label %while.cond, !dbg !171

while.end:                                        ; preds = %while.cond
  %result20 = load ptr, ptr %result, align 8, !dbg !172
  %v.i6421 = ptrtoint ptr %result20 to i64, !dbg !172
  %ret.ptr = inttoptr i64 %v.i6421 to ptr, !dbg !172
  ret ptr %ret.ptr, !dbg !172
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define ptr @format_line(ptr %0, ptr %1, ptr %2) !dbg !173 {
entry:
  %state = alloca ptr, align 8, !dbg !172
  store ptr %0, ptr %state, align 8, !dbg !172
  %line = alloca ptr, align 8, !dbg !172
  store ptr %1, ptr %line, align 8, !dbg !172
  %config = alloca ptr, align 8, !dbg !172
  store ptr %2, ptr %config, align 8, !dbg !172
  %state1 = load ptr, ptr %state, align 8, !dbg !172
  %v.i64 = ptrtoint ptr %state1 to i64, !dbg !172
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !172
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !172
  %in_block_comment = load i64, ptr %field, align 8, !dbg !172
  %cond = trunc i64 %in_block_comment to i1, !dbg !172
  br i1 %cond, label %then, label %else, !dbg !172

then:                                             ; preds = %entry
  %state2 = load ptr, ptr %state, align 8, !dbg !172
  %v.i643 = ptrtoint ptr %state2 to i64, !dbg !172
  %line4 = load ptr, ptr %line, align 8, !dbg !172
  %v.i645 = ptrtoint ptr %line4 to i64, !dbg !172
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !172
  %a.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !172
  call void @detect_comment_state(ptr %a.ptr, ptr %a.ptr6), !dbg !172
  %config7 = load i64, ptr %config, align 8, !dbg !172
  %xm.ptr = inttoptr i64 %config7 to ptr, !dbg !172
  %fget = call i64 @FormatConfig.__field_get_trim_trailing_ws(ptr %xm.ptr), !dbg !172
  %cond8 = trunc i64 %fget to i1, !dbg !172
  br i1 %cond8, label %then9, label %else10, !dbg !172

else:                                             ; preds = %entry
  br label %merge, !dbg !179

merge:                                            ; preds = %else
  %state18 = load ptr, ptr %state, align 8, !dbg !179
  %v.i6419 = ptrtoint ptr %state18 to i64, !dbg !179
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !179
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 5, !dbg !179
  %in_triple_string = load i64, ptr %field21, align 8, !dbg !179
  %cond22 = trunc i64 %in_triple_string to i1, !dbg !179
  br i1 %cond22, label %then23, label %else24, !dbg !179

then9:                                            ; preds = %then
  %line12 = load ptr, ptr %line, align 8, !dbg !180
  %v.i6413 = ptrtoint ptr %line12 to i64, !dbg !180
  %a.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !180
  %call = call ptr @trim_trailing(ptr %a.ptr14), !dbg !180
  %r.nat = ptrtoint ptr %call to i64, !dbg !180
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !180
  ret ptr %ret.ptr, !dbg !180

else10:                                           ; preds = %then
  br label %merge11, !dbg !180

merge11:                                          ; preds = %else10
  %line15 = load ptr, ptr %line, align 8, !dbg !179
  %v.i6416 = ptrtoint ptr %line15 to i64, !dbg !179
  %ret.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !179
  ret ptr %ret.ptr17, !dbg !179

then23:                                           ; preds = %merge
  %state26 = load ptr, ptr %state, align 8, !dbg !179
  %v.i6427 = ptrtoint ptr %state26 to i64, !dbg !179
  %line28 = load ptr, ptr %line, align 8, !dbg !179
  %v.i6429 = ptrtoint ptr %line28 to i64, !dbg !179
  %a.ptr30 = inttoptr i64 %v.i6427 to ptr, !dbg !179
  %a.ptr31 = inttoptr i64 %v.i6429 to ptr, !dbg !179
  call void @detect_string_state(ptr %a.ptr30, ptr %a.ptr31), !dbg !179
  %line32 = load ptr, ptr %line, align 8, !dbg !181
  %v.i6433 = ptrtoint ptr %line32 to i64, !dbg !181
  %ret.ptr34 = inttoptr i64 %v.i6433 to ptr, !dbg !181
  ret ptr %ret.ptr34, !dbg !181

else24:                                           ; preds = %merge
  br label %merge25, !dbg !181

merge25:                                          ; preds = %else24
  %state35 = load ptr, ptr %state, align 8, !dbg !181
  %v.i6436 = ptrtoint ptr %state35 to i64, !dbg !181
  %line37 = load ptr, ptr %line, align 8, !dbg !181
  %v.i6438 = ptrtoint ptr %line37 to i64, !dbg !181
  %a.ptr39 = inttoptr i64 %v.i6436 to ptr, !dbg !181
  %a.ptr40 = inttoptr i64 %v.i6438 to ptr, !dbg !181
  call void @detect_string_state(ptr %a.ptr39, ptr %a.ptr40), !dbg !181
  %state41 = load ptr, ptr %state, align 8, !dbg !181
  %v.i6442 = ptrtoint ptr %state41 to i64, !dbg !181
  %line43 = load ptr, ptr %line, align 8, !dbg !181
  %v.i6444 = ptrtoint ptr %line43 to i64, !dbg !181
  %a.ptr45 = inttoptr i64 %v.i6442 to ptr, !dbg !181
  %a.ptr46 = inttoptr i64 %v.i6444 to ptr, !dbg !181
  call void @detect_comment_state(ptr %a.ptr45, ptr %a.ptr46), !dbg !181
  %state47 = load ptr, ptr %state, align 8, !dbg !181
  %v.i6448 = ptrtoint ptr %state47 to i64, !dbg !181
  %s.ptr49 = inttoptr i64 %v.i6448 to ptr, !dbg !181
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 1, !dbg !181
  %in_block_comment51 = load i64, ptr %field50, align 8, !dbg !181
  %or.l = trunc i64 %in_block_comment51 to i1, !dbg !181
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !181

or.rhs:                                           ; preds = %merge25
  %state52 = load ptr, ptr %state, align 8, !dbg !181
  %v.i6453 = ptrtoint ptr %state52 to i64, !dbg !181
  %s.ptr54 = inttoptr i64 %v.i6453 to ptr, !dbg !181
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 5, !dbg !181
  %in_triple_string56 = load i64, ptr %field55, align 8, !dbg !181
  br label %or.merge, !dbg !181

or.merge:                                         ; preds = %or.rhs, %merge25
  %or = phi i64 [ 1, %merge25 ], [ %in_triple_string56, %or.rhs ], !dbg !181
  %cond57 = trunc i64 %or to i1, !dbg !181
  br i1 %cond57, label %then58, label %else59, !dbg !181

then58:                                           ; preds = %or.merge
  %line61 = load ptr, ptr %line, align 8, !dbg !181
  %v.i6462 = ptrtoint ptr %line61 to i64, !dbg !181
  %a.ptr63 = inttoptr i64 %v.i6462 to ptr, !dbg !181
  %call64 = call i1 @is_all_ws(ptr %a.ptr63), !dbg !181
  %p.nat = zext i1 %call64 to i64, !dbg !181
  %cond65 = trunc i64 %p.nat to i1, !dbg !181
  br i1 %cond65, label %then66, label %else67, !dbg !181

else59:                                           ; preds = %or.merge
  br label %merge60, !dbg !182

merge60:                                          ; preds = %else59
  %line102 = load ptr, ptr %line, align 8, !dbg !182
  %v.i64103 = ptrtoint ptr %line102 to i64, !dbg !182
  %a.ptr104 = inttoptr i64 %v.i64103 to ptr, !dbg !182
  %call105 = call i1 @is_all_ws(ptr %a.ptr104), !dbg !182
  %p.nat106 = zext i1 %call105 to i64, !dbg !182
  %cond107 = trunc i64 %p.nat106 to i1, !dbg !182
  br i1 %cond107, label %then108, label %else109, !dbg !182

then66:                                           ; preds = %then58
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr), !dbg !183

else67:                                           ; preds = %then58
  br label %merge68, !dbg !183

merge68:                                          ; preds = %else67
  %r = alloca ptr, align 8, !dbg !184
  %state69 = load ptr, ptr %state, align 8, !dbg !184
  %v.i6470 = ptrtoint ptr %state69 to i64, !dbg !184
  %s.ptr71 = inttoptr i64 %v.i6470 to ptr, !dbg !184
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 0, !dbg !184
  %indent_level = load i64, ptr %field72, align 8, !dbg !184
  %config73 = load i64, ptr %config, align 8, !dbg !184
  %xm.ptr74 = inttoptr i64 %config73 to ptr, !dbg !184
  %fget75 = call i64 @FormatConfig.__field_get_indent_width(ptr %xm.ptr74), !dbg !184
  %call76 = call ptr @build_indent(i64 %indent_level, i64 %fget75), !dbg !184
  %r.nat77 = ptrtoint ptr %call76 to i64, !dbg !184
  %line78 = load ptr, ptr %line, align 8, !dbg !184
  %v.i6479 = ptrtoint ptr %line78 to i64, !dbg !184
  %a.ptr80 = inttoptr i64 %v.i6479 to ptr, !dbg !184
  %call81 = call ptr @strip_leading(ptr %a.ptr80), !dbg !184
  %r.nat82 = ptrtoint ptr %call81 to i64, !dbg !184
  %a.ptr83 = inttoptr i64 %r.nat77 to ptr, !dbg !184
  %a.ptr84 = inttoptr i64 %r.nat82 to ptr, !dbg !184
  %call85 = call ptr @scat(ptr %a.ptr83, ptr %a.ptr84), !dbg !184
  %r.nat86 = ptrtoint ptr %call85 to i64, !dbg !184
  store i64 %r.nat86, ptr %r, align 8, !dbg !184
    #dbg_declare(ptr %r, !175, !DIExpression(), !185)
  %config87 = load i64, ptr %config, align 8, !dbg !184
  %xm.ptr88 = inttoptr i64 %config87 to ptr, !dbg !184
  %fget89 = call i64 @FormatConfig.__field_get_trim_trailing_ws(ptr %xm.ptr88), !dbg !184
  %cond90 = trunc i64 %fget89 to i1, !dbg !184
  br i1 %cond90, label %then91, label %else92, !dbg !184

then91:                                           ; preds = %merge68
  %r94 = load ptr, ptr %r, align 8, !dbg !186
  %v.i6495 = ptrtoint ptr %r94 to i64, !dbg !186
  %a.ptr96 = inttoptr i64 %v.i6495 to ptr, !dbg !186
  %call97 = call ptr @trim_trailing(ptr %a.ptr96), !dbg !186
  %r.nat98 = ptrtoint ptr %call97 to i64, !dbg !186
  store i64 %r.nat98, ptr %r, align 8, !dbg !186
  br label %merge93, !dbg !186

else92:                                           ; preds = %merge68
  br label %merge93, !dbg !186

merge93:                                          ; preds = %else92, %then91
  %ifval = phi i64 [ %r.nat98, %then91 ], [ 0, %else92 ], !dbg !186
  %r99 = load ptr, ptr %r, align 8, !dbg !182
  %v.i64100 = ptrtoint ptr %r99 to i64, !dbg !182
  %ret.ptr101 = inttoptr i64 %v.i64100 to ptr, !dbg !182
  ret ptr %ret.ptr101, !dbg !182

then108:                                          ; preds = %merge60
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr), !dbg !187

else109:                                          ; preds = %merge60
  br label %merge110, !dbg !187

merge110:                                         ; preds = %else109
  %line111 = load ptr, ptr %line, align 8, !dbg !188
  %v.i64112 = ptrtoint ptr %line111 to i64, !dbg !188
  %a.ptr113 = inttoptr i64 %v.i64112 to ptr, !dbg !188
  %call114 = call ptr @strip_leading(ptr %a.ptr113), !dbg !188
  %r.nat115 = ptrtoint ptr %call114 to i64, !dbg !188
  %content = alloca i64, align 8, !dbg !188
  store i64 %r.nat115, ptr %content, align 8, !dbg !188
    #dbg_declare(ptr %content, !176, !DIExpression(), !189)
  %line116 = load ptr, ptr %line, align 8, !dbg !188
  %v.i64117 = ptrtoint ptr %line116 to i64, !dbg !188
  %a.ptr118 = inttoptr i64 %v.i64117 to ptr, !dbg !188
  %call119 = call i1 @line_closes_block(ptr %a.ptr118), !dbg !188
  %p.nat120 = zext i1 %call119 to i64, !dbg !188
  %cond121 = trunc i64 %p.nat120 to i1, !dbg !188
  br i1 %cond121, label %then122, label %else123, !dbg !188

then122:                                          ; preds = %merge110
  %state125 = load ptr, ptr %state, align 8, !dbg !188
  %v.i64126 = ptrtoint ptr %state125 to i64, !dbg !188
  %s.ptr127 = inttoptr i64 %v.i64126 to ptr, !dbg !188
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr127, i32 0, i32 0, !dbg !188
  %indent_level129 = load i64, ptr %field128, align 8, !dbg !188
  %gt = icmp sgt i64 %indent_level129, 0, !dbg !188
  %gt.i64 = zext i1 %gt to i64, !dbg !188
  %cond130 = trunc i64 %gt.i64 to i1, !dbg !188
  br i1 %cond130, label %then131, label %else132, !dbg !188

else123:                                          ; preds = %merge110
  br label %merge124, !dbg !190

merge124:                                         ; preds = %else123, %merge133
  %ifval144 = phi i64 [ %ifval143, %merge133 ], [ 0, %else123 ], !dbg !190
  %state145 = load ptr, ptr %state, align 8, !dbg !191
  %v.i64146 = ptrtoint ptr %state145 to i64, !dbg !191
  %s.ptr147 = inttoptr i64 %v.i64146 to ptr, !dbg !191
  %field148 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr147, i32 0, i32 0, !dbg !191
  %indent_level149 = load i64, ptr %field148, align 8, !dbg !191
  %config150 = load i64, ptr %config, align 8, !dbg !191
  %xm.ptr151 = inttoptr i64 %config150 to ptr, !dbg !191
  %fget152 = call i64 @FormatConfig.__field_get_indent_width(ptr %xm.ptr151), !dbg !191
  %call153 = call ptr @build_indent(i64 %indent_level149, i64 %fget152), !dbg !191
  %r.nat154 = ptrtoint ptr %call153 to i64, !dbg !191
  %indent = alloca i64, align 8, !dbg !191
  store i64 %r.nat154, ptr %indent, align 8, !dbg !191
    #dbg_declare(ptr %indent, !177, !DIExpression(), !192)
  %result = alloca ptr, align 8, !dbg !193
  %a.ptr155 = inttoptr i64 %r.nat154 to ptr, !dbg !193
  %a.ptr156 = inttoptr i64 %r.nat115 to ptr, !dbg !193
  %call157 = call ptr @scat(ptr %a.ptr155, ptr %a.ptr156), !dbg !193
  %r.nat158 = ptrtoint ptr %call157 to i64, !dbg !193
  store i64 %r.nat158, ptr %result, align 8, !dbg !193
    #dbg_declare(ptr %result, !178, !DIExpression(), !194)
  %config159 = load i64, ptr %config, align 8, !dbg !193
  %xm.ptr160 = inttoptr i64 %config159 to ptr, !dbg !193
  %fget161 = call i64 @FormatConfig.__field_get_trim_trailing_ws(ptr %xm.ptr160), !dbg !193
  %cond162 = trunc i64 %fget161 to i1, !dbg !193
  br i1 %cond162, label %then163, label %else164, !dbg !193

then131:                                          ; preds = %then122
  %state134 = load ptr, ptr %state, align 8, !dbg !190
  %v.i64135 = ptrtoint ptr %state134 to i64, !dbg !190
  %s.ptr136 = inttoptr i64 %v.i64135 to ptr, !dbg !190
  %field137 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr136, i32 0, i32 0, !dbg !190
  %indent_level138 = load i64, ptr %field137, align 8, !dbg !190
  %sub = sub i64 %indent_level138, 1, !dbg !190
  %state139 = load ptr, ptr %state, align 8, !dbg !190
  %v.i64140 = ptrtoint ptr %state139 to i64, !dbg !190
  %s.ptr141 = inttoptr i64 %v.i64140 to ptr, !dbg !190
  %field142 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr141, i32 0, i32 0, !dbg !190
  store i64 %sub, ptr %field142, align 8, !dbg !190
  br label %merge133, !dbg !190

else132:                                          ; preds = %then122
  br label %merge133, !dbg !190

merge133:                                         ; preds = %else132, %then131
  %ifval143 = phi i64 [ %sub, %then131 ], [ 0, %else132 ], !dbg !190
  br label %merge124, !dbg !190

then163:                                          ; preds = %merge124
  %result166 = load ptr, ptr %result, align 8, !dbg !195
  %v.i64167 = ptrtoint ptr %result166 to i64, !dbg !195
  %a.ptr168 = inttoptr i64 %v.i64167 to ptr, !dbg !195
  %call169 = call ptr @trim_trailing(ptr %a.ptr168), !dbg !195
  %r.nat170 = ptrtoint ptr %call169 to i64, !dbg !195
  store i64 %r.nat170, ptr %result, align 8, !dbg !195
  br label %merge165, !dbg !195

else164:                                          ; preds = %merge124
  br label %merge165, !dbg !195

merge165:                                         ; preds = %else164, %then163
  %ifval171 = phi i64 [ %r.nat170, %then163 ], [ 0, %else164 ], !dbg !195
  %line172 = load ptr, ptr %line, align 8, !dbg !195
  %v.i64173 = ptrtoint ptr %line172 to i64, !dbg !195
  %a.ptr174 = inttoptr i64 %v.i64173 to ptr, !dbg !195
  %call175 = call i1 @line_opens_block(ptr %a.ptr174), !dbg !195
  %p.nat176 = zext i1 %call175 to i64, !dbg !195
  %cond177 = trunc i64 %p.nat176 to i1, !dbg !195
  br i1 %cond177, label %then178, label %else179, !dbg !195

then178:                                          ; preds = %merge165
  %state181 = load ptr, ptr %state, align 8, !dbg !196
  %v.i64182 = ptrtoint ptr %state181 to i64, !dbg !196
  %s.ptr183 = inttoptr i64 %v.i64182 to ptr, !dbg !196
  %field184 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr183, i32 0, i32 0, !dbg !196
  %indent_level185 = load i64, ptr %field184, align 8, !dbg !196
  %add = add i64 %indent_level185, 1, !dbg !196
  %state186 = load ptr, ptr %state, align 8, !dbg !196
  %v.i64187 = ptrtoint ptr %state186 to i64, !dbg !196
  %s.ptr188 = inttoptr i64 %v.i64187 to ptr, !dbg !196
  %field189 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr188, i32 0, i32 0, !dbg !196
  store i64 %add, ptr %field189, align 8, !dbg !196
  br label %merge180, !dbg !196

else179:                                          ; preds = %merge165
  br label %merge180, !dbg !196

merge180:                                         ; preds = %else179, %then178
  %ifval190 = phi i64 [ %add, %then178 ], [ 0, %else179 ], !dbg !196
  %result191 = load ptr, ptr %result, align 8, !dbg !197
  %v.i64192 = ptrtoint ptr %result191 to i64, !dbg !197
  %ret.ptr193 = inttoptr i64 %v.i64192 to ptr, !dbg !197
  ret ptr %ret.ptr193, !dbg !197
}

define void @detect_comment_state(ptr %0, ptr %1) !dbg !198 {
entry:
  %state = alloca ptr, align 8, !dbg !204
  store ptr %0, ptr %state, align 8, !dbg !204
  %line = alloca ptr, align 8, !dbg !204
  store ptr %1, ptr %line, align 8, !dbg !204
  %state1 = load ptr, ptr %state, align 8, !dbg !204
  %v.i64 = ptrtoint ptr %state1 to i64, !dbg !204
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !204
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !204
  %in_triple_string = load i64, ptr %field, align 8, !dbg !204
  %cond = trunc i64 %in_triple_string to i1, !dbg !204
  br i1 %cond, label %then, label %else, !dbg !204

then:                                             ; preds = %entry
  ret void, !dbg !209

else:                                             ; preds = %entry
  br label %merge, !dbg !209

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !210
  store i64 0, ptr %i, align 8, !dbg !210
    #dbg_declare(ptr %i, !200, !DIExpression(), !211)
  %in_str = alloca i64, align 8, !dbg !212
  %state2 = load ptr, ptr %state, align 8, !dbg !212
  %v.i643 = ptrtoint ptr %state2 to i64, !dbg !212
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !212
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !212
  %in_string = load i64, ptr %field5, align 8, !dbg !212
  store i64 %in_string, ptr %in_str, align 8, !dbg !212
    #dbg_declare(ptr %in_str, !201, !DIExpression(), !213)
  br label %while.cond, !dbg !214

while.cond:                                       ; preds = %merge22, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !214
  %add = add i64 %i6, 1, !dbg !214
  %line7 = load ptr, ptr %line, align 8, !dbg !214
  %v.i648 = ptrtoint ptr %line7 to i64, !dbg !214
  %call = call i64 @len(i64 %v.i648), !dbg !214
  %lt = icmp slt i64 %add, %call, !dbg !214
  %lt.i64 = zext i1 %lt to i64, !dbg !214
  %cond9 = trunc i64 %lt.i64 to i1, !dbg !214
  br i1 %cond9, label %while.body, label %while.end, !dbg !214

while.body:                                       ; preds = %while.cond
  %line10 = load ptr, ptr %line, align 8, !dbg !215
  %v.i6411 = ptrtoint ptr %line10 to i64, !dbg !215
  %i12 = load i64, ptr %i, align 8, !dbg !215
  %chr = call i64 @byte_at(i64 %v.i6411, i64 %i12), !dbg !215
  %b0 = alloca i64, align 8, !dbg !215
  store i64 %chr, ptr %b0, align 8, !dbg !215
    #dbg_declare(ptr %b0, !202, !DIExpression(), !216)
  %line13 = load ptr, ptr %line, align 8, !dbg !217
  %v.i6414 = ptrtoint ptr %line13 to i64, !dbg !217
  %i15 = load i64, ptr %i, align 8, !dbg !217
  %add16 = add i64 %i15, 1, !dbg !217
  %chr17 = call i64 @byte_at(i64 %v.i6414, i64 %add16), !dbg !217
  %b1 = alloca i64, align 8, !dbg !217
  store i64 %chr17, ptr %b1, align 8, !dbg !217
    #dbg_declare(ptr %b1, !203, !DIExpression(), !218)
  %in_str18 = load i64, ptr %in_str, align 8, !dbg !217
  %and.l = trunc i64 %in_str18 to i1, !dbg !217
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !217

while.end:                                        ; preds = %while.cond
  ret void, !dbg !219

and.rhs:                                          ; preds = %while.body
  %eq = icmp eq i64 %chr, 92, !dbg !217
  %eq.i64 = zext i1 %eq to i64, !dbg !217
  %and.r = trunc i64 %eq.i64 to i1, !dbg !217
  br label %and.merge, !dbg !217

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %eq.i64, %and.rhs ], !dbg !217
  %cond19 = trunc i64 %and to i1, !dbg !217
  br i1 %cond19, label %then20, label %else21, !dbg !217

then20:                                           ; preds = %and.merge
  %i23 = load i64, ptr %i, align 8, !dbg !220
  %add24 = add i64 %i23, 1, !dbg !220
  store i64 %add24, ptr %i, align 8, !dbg !220
  br label %merge22, !dbg !220

else21:                                           ; preds = %and.merge
  %in_str25 = load i64, ptr %in_str, align 8, !dbg !220
  %and.l26 = trunc i64 %in_str25 to i1, !dbg !220
  br i1 %and.l26, label %and.rhs27, label %and.merge28, !dbg !220

merge22:                                          ; preds = %merge36, %then20
  %ifval145 = phi i64 [ %add24, %then20 ], [ %ifval144, %merge36 ], !dbg !221
  %i146 = load i64, ptr %i, align 8, !dbg !219
  %add147 = add i64 %i146, 1, !dbg !219
  store i64 %add147, ptr %i, align 8, !dbg !219
  br label %while.cond, !dbg !219

and.rhs27:                                        ; preds = %else21
  %eq29 = icmp eq i64 %chr, 34, !dbg !220
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !220
  %and.r31 = trunc i64 %eq.i6430 to i1, !dbg !220
  br label %and.merge28, !dbg !220

and.merge28:                                      ; preds = %and.rhs27, %else21
  %and32 = phi i64 [ 0, %else21 ], [ %eq.i6430, %and.rhs27 ], !dbg !220
  %cond33 = trunc i64 %and32 to i1, !dbg !220
  br i1 %cond33, label %then34, label %else35, !dbg !220

then34:                                           ; preds = %and.merge28
  store i64 0, ptr %in_str, align 8, !dbg !222
  br label %merge36, !dbg !222

else35:                                           ; preds = %and.merge28
  %in_str37 = load i64, ptr %in_str, align 8, !dbg !222
  %cond38 = trunc i64 %in_str37 to i1, !dbg !222
  br i1 %cond38, label %then39, label %else40, !dbg !222

merge36:                                          ; preds = %merge41, %then34
  %ifval144 = phi i64 [ 0, %then34 ], [ %ifval143, %merge41 ], !dbg !221
  br label %merge22, !dbg !221

then39:                                           ; preds = %else35
  %i42 = load i64, ptr %i, align 8, !dbg !223
  %add43 = add i64 %i42, 0, !dbg !223
  store i64 %add43, ptr %i, align 8, !dbg !223
  br label %merge41, !dbg !223

else40:                                           ; preds = %else35
  %eq44 = icmp eq i64 %chr, 34, !dbg !223
  %eq.i6445 = zext i1 %eq44 to i64, !dbg !223
  %cond46 = trunc i64 %eq.i6445 to i1, !dbg !223
  br i1 %cond46, label %then47, label %else48, !dbg !223

merge41:                                          ; preds = %merge49, %then39
  %ifval143 = phi i64 [ %add43, %then39 ], [ %ifval142, %merge49 ], !dbg !221
  br label %merge36, !dbg !221

then47:                                           ; preds = %else40
  store i64 1, ptr %in_str, align 8, !dbg !224
  br label %merge49, !dbg !224

else48:                                           ; preds = %else40
  %eq50 = icmp eq i64 %chr, 47, !dbg !224
  %eq.i6451 = zext i1 %eq50 to i64, !dbg !224
  %and.l52 = trunc i64 %eq.i6451 to i1, !dbg !224
  br i1 %and.l52, label %and.rhs53, label %and.merge54, !dbg !224

merge49:                                          ; preds = %merge62, %then47
  %ifval142 = phi i64 [ 1, %then47 ], [ %ifval141, %merge62 ], !dbg !221
  br label %merge41, !dbg !221

and.rhs53:                                        ; preds = %else48
  %eq55 = icmp eq i64 %chr17, 42, !dbg !224
  %eq.i6456 = zext i1 %eq55 to i64, !dbg !224
  %and.r57 = trunc i64 %eq.i6456 to i1, !dbg !224
  br label %and.merge54, !dbg !224

and.merge54:                                      ; preds = %and.rhs53, %else48
  %and58 = phi i64 [ 0, %else48 ], [ %eq.i6456, %and.rhs53 ], !dbg !224
  %cond59 = trunc i64 %and58 to i1, !dbg !224
  br i1 %cond59, label %then60, label %else61, !dbg !224

then60:                                           ; preds = %and.merge54
  %state63 = load ptr, ptr %state, align 8, !dbg !225
  %v.i6464 = ptrtoint ptr %state63 to i64, !dbg !225
  %s.ptr65 = inttoptr i64 %v.i6464 to ptr, !dbg !225
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 2, !dbg !225
  %comment_depth = load i64, ptr %field66, align 8, !dbg !225
  %add67 = add i64 %comment_depth, 1, !dbg !225
  %state68 = load ptr, ptr %state, align 8, !dbg !225
  %v.i6469 = ptrtoint ptr %state68 to i64, !dbg !225
  %s.ptr70 = inttoptr i64 %v.i6469 to ptr, !dbg !225
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 2, !dbg !225
  store i64 %add67, ptr %field71, align 8, !dbg !225
  %state72 = load ptr, ptr %state, align 8, !dbg !226
  %v.i6473 = ptrtoint ptr %state72 to i64, !dbg !226
  %s.ptr74 = inttoptr i64 %v.i6473 to ptr, !dbg !226
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 1, !dbg !226
  store i64 1, ptr %field75, align 8, !dbg !226
  %i76 = load i64, ptr %i, align 8, !dbg !227
  %add77 = add i64 %i76, 1, !dbg !227
  store i64 %add77, ptr %i, align 8, !dbg !227
  br label %merge62, !dbg !227

else61:                                           ; preds = %and.merge54
  %eq78 = icmp eq i64 %chr, 42, !dbg !227
  %eq.i6479 = zext i1 %eq78 to i64, !dbg !227
  %and.l80 = trunc i64 %eq.i6479 to i1, !dbg !227
  br i1 %and.l80, label %and.rhs81, label %and.merge82, !dbg !227

merge62:                                          ; preds = %merge90, %then60
  %ifval141 = phi i64 [ %add77, %then60 ], [ %ifval140, %merge90 ], !dbg !221
  br label %merge49, !dbg !221

and.rhs81:                                        ; preds = %else61
  %eq83 = icmp eq i64 %chr17, 47, !dbg !227
  %eq.i6484 = zext i1 %eq83 to i64, !dbg !227
  %and.r85 = trunc i64 %eq.i6484 to i1, !dbg !227
  br label %and.merge82, !dbg !227

and.merge82:                                      ; preds = %and.rhs81, %else61
  %and86 = phi i64 [ 0, %else61 ], [ %eq.i6484, %and.rhs81 ], !dbg !227
  %cond87 = trunc i64 %and86 to i1, !dbg !227
  br i1 %cond87, label %then88, label %else89, !dbg !227

then88:                                           ; preds = %and.merge82
  %state91 = load ptr, ptr %state, align 8, !dbg !227
  %v.i6492 = ptrtoint ptr %state91 to i64, !dbg !227
  %s.ptr93 = inttoptr i64 %v.i6492 to ptr, !dbg !227
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr93, i32 0, i32 2, !dbg !227
  %comment_depth95 = load i64, ptr %field94, align 8, !dbg !227
  %gt = icmp sgt i64 %comment_depth95, 0, !dbg !227
  %gt.i64 = zext i1 %gt to i64, !dbg !227
  %cond96 = trunc i64 %gt.i64 to i1, !dbg !227
  br i1 %cond96, label %then97, label %else98, !dbg !227

else89:                                           ; preds = %and.merge82
  %eq127 = icmp eq i64 %chr, 47, !dbg !228
  %eq.i64128 = zext i1 %eq127 to i64, !dbg !228
  %and.l129 = trunc i64 %eq.i64128 to i1, !dbg !228
  br i1 %and.l129, label %and.rhs130, label %and.merge131, !dbg !228

merge90:                                          ; preds = %merge139, %merge119
  %ifval140 = phi i64 [ %add126, %merge119 ], [ 0, %merge139 ], !dbg !221
  br label %merge62, !dbg !221

then97:                                           ; preds = %then88
  %state100 = load ptr, ptr %state, align 8, !dbg !229
  %v.i64101 = ptrtoint ptr %state100 to i64, !dbg !229
  %s.ptr102 = inttoptr i64 %v.i64101 to ptr, !dbg !229
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr102, i32 0, i32 2, !dbg !229
  %comment_depth104 = load i64, ptr %field103, align 8, !dbg !229
  %sub = sub i64 %comment_depth104, 1, !dbg !229
  %state105 = load ptr, ptr %state, align 8, !dbg !229
  %v.i64106 = ptrtoint ptr %state105 to i64, !dbg !229
  %s.ptr107 = inttoptr i64 %v.i64106 to ptr, !dbg !229
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr107, i32 0, i32 2, !dbg !229
  store i64 %sub, ptr %field108, align 8, !dbg !229
  br label %merge99, !dbg !229

else98:                                           ; preds = %then88
  br label %merge99, !dbg !229

merge99:                                          ; preds = %else98, %then97
  %ifval = phi i64 [ %sub, %then97 ], [ 0, %else98 ], !dbg !229
  %state109 = load ptr, ptr %state, align 8, !dbg !229
  %v.i64110 = ptrtoint ptr %state109 to i64, !dbg !229
  %s.ptr111 = inttoptr i64 %v.i64110 to ptr, !dbg !229
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr111, i32 0, i32 2, !dbg !229
  %comment_depth113 = load i64, ptr %field112, align 8, !dbg !229
  %eq114 = icmp eq i64 %comment_depth113, 0, !dbg !229
  %eq.i64115 = zext i1 %eq114 to i64, !dbg !229
  %cond116 = trunc i64 %eq.i64115 to i1, !dbg !229
  br i1 %cond116, label %then117, label %else118, !dbg !229

then117:                                          ; preds = %merge99
  %state120 = load ptr, ptr %state, align 8, !dbg !230
  %v.i64121 = ptrtoint ptr %state120 to i64, !dbg !230
  %s.ptr122 = inttoptr i64 %v.i64121 to ptr, !dbg !230
  %field123 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr122, i32 0, i32 1, !dbg !230
  store i64 0, ptr %field123, align 8, !dbg !230
  br label %merge119, !dbg !230

else118:                                          ; preds = %merge99
  br label %merge119, !dbg !230

merge119:                                         ; preds = %else118, %then117
  %ifval124 = phi i64 [ 0, %then117 ], [ 0, %else118 ], !dbg !230
  %i125 = load i64, ptr %i, align 8, !dbg !228
  %add126 = add i64 %i125, 1, !dbg !228
  store i64 %add126, ptr %i, align 8, !dbg !228
  br label %merge90, !dbg !228

and.rhs130:                                       ; preds = %else89
  %eq132 = icmp eq i64 %chr17, 47, !dbg !228
  %eq.i64133 = zext i1 %eq132 to i64, !dbg !228
  %and.r134 = trunc i64 %eq.i64133 to i1, !dbg !228
  br label %and.merge131, !dbg !228

and.merge131:                                     ; preds = %and.rhs130, %else89
  %and135 = phi i64 [ 0, %else89 ], [ %eq.i64133, %and.rhs130 ], !dbg !228
  %cond136 = trunc i64 %and135 to i1, !dbg !228
  br i1 %cond136, label %then137, label %else138, !dbg !228

then137:                                          ; preds = %and.merge131
  ret void, !dbg !221

else138:                                          ; preds = %and.merge131
  br label %merge139, !dbg !221

merge139:                                         ; preds = %else138
  br label %merge90, !dbg !221
}

declare i64 @FormatConfig.__field_get_trim_trailing_ws(i64)

define void @detect_string_state(ptr %0, ptr %1) !dbg !205 {
entry:
  %state = alloca ptr, align 8, !dbg !231
  store ptr %0, ptr %state, align 8, !dbg !231
  %line = alloca ptr, align 8, !dbg !231
  store ptr %1, ptr %line, align 8, !dbg !231
  %i = alloca i64, align 8, !dbg !236
  store i64 0, ptr %i, align 8, !dbg !236
    #dbg_declare(ptr %i, !207, !DIExpression(), !237)
  br label %while.cond, !dbg !238

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !238
  %line2 = load ptr, ptr %line, align 8, !dbg !238
  %v.i64 = ptrtoint ptr %line2 to i64, !dbg !238
  %call = call i64 @len(i64 %v.i64), !dbg !238
  %lt = icmp slt i64 %i1, %call, !dbg !238
  %lt.i64 = zext i1 %lt to i64, !dbg !238
  %cond = trunc i64 %lt.i64 to i1, !dbg !238
  br i1 %cond, label %while.body, label %while.end, !dbg !238

while.body:                                       ; preds = %while.cond
  %line3 = load ptr, ptr %line, align 8, !dbg !239
  %v.i644 = ptrtoint ptr %line3 to i64, !dbg !239
  %i5 = load i64, ptr %i, align 8, !dbg !239
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !239
  %b = alloca i64, align 8, !dbg !239
  store i64 %chr, ptr %b, align 8, !dbg !239
    #dbg_declare(ptr %b, !208, !DIExpression(), !240)
  %state6 = load ptr, ptr %state, align 8, !dbg !239
  %v.i647 = ptrtoint ptr %state6 to i64, !dbg !239
  %s.ptr = inttoptr i64 %v.i647 to ptr, !dbg !239
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !239
  %in_triple_string = load i64, ptr %field, align 8, !dbg !239
  %cond8 = trunc i64 %in_triple_string to i1, !dbg !239
  br i1 %cond8, label %then, label %else, !dbg !239

while.end:                                        ; preds = %while.cond
  ret void, !dbg !204

then:                                             ; preds = %while.body
  %eq = icmp eq i64 %chr, 34, !dbg !239
  %eq.i64 = zext i1 %eq to i64, !dbg !239
  %and.l = trunc i64 %eq.i64 to i1, !dbg !239
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !239

else:                                             ; preds = %while.body
  %state61 = load ptr, ptr %state, align 8, !dbg !241
  %v.i6462 = ptrtoint ptr %state61 to i64, !dbg !241
  %s.ptr63 = inttoptr i64 %v.i6462 to ptr, !dbg !241
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 4, !dbg !241
  %in_raw_string = load i64, ptr %field64, align 8, !dbg !241
  %cond65 = trunc i64 %in_raw_string to i1, !dbg !241
  br i1 %cond65, label %then66, label %else67, !dbg !241

merge:                                            ; preds = %merge68, %merge18
  %ifval269 = phi i64 [ %ifval60, %merge18 ], [ %ifval268, %merge68 ], !dbg !204
  br label %while.cond, !dbg !204

and.rhs:                                          ; preds = %then
  %i9 = load i64, ptr %i, align 8, !dbg !239
  %add = add i64 %i9, 2, !dbg !239
  %line10 = load ptr, ptr %line, align 8, !dbg !239
  %v.i6411 = ptrtoint ptr %line10 to i64, !dbg !239
  %call12 = call i64 @len(i64 %v.i6411), !dbg !239
  %lt13 = icmp slt i64 %add, %call12, !dbg !239
  %lt.i6414 = zext i1 %lt13 to i64, !dbg !239
  %and.r = trunc i64 %lt.i6414 to i1, !dbg !239
  br label %and.merge, !dbg !239

and.merge:                                        ; preds = %and.rhs, %then
  %and = phi i64 [ 0, %then ], [ %lt.i6414, %and.rhs ], !dbg !239
  %cond15 = trunc i64 %and to i1, !dbg !239
  br i1 %cond15, label %then16, label %else17, !dbg !239

then16:                                           ; preds = %and.merge
  %line19 = load ptr, ptr %line, align 8, !dbg !239
  %v.i6420 = ptrtoint ptr %line19 to i64, !dbg !239
  %i21 = load i64, ptr %i, align 8, !dbg !239
  %add22 = add i64 %i21, 1, !dbg !239
  %chr23 = call i64 @byte_at(i64 %v.i6420, i64 %add22), !dbg !239
  %eq24 = icmp eq i64 %chr23, 34, !dbg !239
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !239
  %and.l26 = trunc i64 %eq.i6425 to i1, !dbg !239
  br i1 %and.l26, label %and.rhs27, label %and.merge28, !dbg !239

else17:                                           ; preds = %and.merge
  %i58 = load i64, ptr %i, align 8, !dbg !241
  %add59 = add i64 %i58, 1, !dbg !241
  store i64 %add59, ptr %i, align 8, !dbg !241
  br label %merge18, !dbg !241

merge18:                                          ; preds = %else17, %merge41
  %ifval60 = phi i64 [ %ifval, %merge41 ], [ %add59, %else17 ], !dbg !241
  br label %merge, !dbg !241

and.rhs27:                                        ; preds = %then16
  %line29 = load ptr, ptr %line, align 8, !dbg !239
  %v.i6430 = ptrtoint ptr %line29 to i64, !dbg !239
  %i31 = load i64, ptr %i, align 8, !dbg !239
  %add32 = add i64 %i31, 2, !dbg !239
  %chr33 = call i64 @byte_at(i64 %v.i6430, i64 %add32), !dbg !239
  %eq34 = icmp eq i64 %chr33, 34, !dbg !239
  %eq.i6435 = zext i1 %eq34 to i64, !dbg !239
  %and.r36 = trunc i64 %eq.i6435 to i1, !dbg !239
  br label %and.merge28, !dbg !239

and.merge28:                                      ; preds = %and.rhs27, %then16
  %and37 = phi i64 [ 0, %then16 ], [ %eq.i6435, %and.rhs27 ], !dbg !239
  %cond38 = trunc i64 %and37 to i1, !dbg !239
  br i1 %cond38, label %then39, label %else40, !dbg !239

then39:                                           ; preds = %and.merge28
  %state42 = load ptr, ptr %state, align 8, !dbg !242
  %v.i6443 = ptrtoint ptr %state42 to i64, !dbg !242
  %s.ptr44 = inttoptr i64 %v.i6443 to ptr, !dbg !242
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 5, !dbg !242
  store i64 0, ptr %field45, align 8, !dbg !242
  %state46 = load ptr, ptr %state, align 8, !dbg !243
  %v.i6447 = ptrtoint ptr %state46 to i64, !dbg !243
  %s.ptr48 = inttoptr i64 %v.i6447 to ptr, !dbg !243
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 3, !dbg !243
  store i64 0, ptr %field49, align 8, !dbg !243
  %state50 = load ptr, ptr %state, align 8, !dbg !244
  %v.i6451 = ptrtoint ptr %state50 to i64, !dbg !244
  %s.ptr52 = inttoptr i64 %v.i6451 to ptr, !dbg !244
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 4, !dbg !244
  store i64 0, ptr %field53, align 8, !dbg !244
  %i54 = load i64, ptr %i, align 8, !dbg !245
  %add55 = add i64 %i54, 3, !dbg !245
  store i64 %add55, ptr %i, align 8, !dbg !245
  br label %merge41, !dbg !245

else40:                                           ; preds = %and.merge28
  %i56 = load i64, ptr %i, align 8, !dbg !246
  %add57 = add i64 %i56, 1, !dbg !246
  store i64 %add57, ptr %i, align 8, !dbg !246
  br label %merge41, !dbg !246

merge41:                                          ; preds = %else40, %then39
  %ifval = phi i64 [ %add55, %then39 ], [ %add57, %else40 ], !dbg !246
  br label %merge18, !dbg !246

then66:                                           ; preds = %else
  %eq69 = icmp eq i64 %chr, 34, !dbg !241
  %eq.i6470 = zext i1 %eq69 to i64, !dbg !241
  %cond71 = trunc i64 %eq.i6470 to i1, !dbg !241
  br i1 %cond71, label %then72, label %else73, !dbg !241

else67:                                           ; preds = %else
  %state86 = load ptr, ptr %state, align 8, !dbg !247
  %v.i6487 = ptrtoint ptr %state86 to i64, !dbg !247
  %s.ptr88 = inttoptr i64 %v.i6487 to ptr, !dbg !247
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr88, i32 0, i32 3, !dbg !247
  %in_string = load i64, ptr %field89, align 8, !dbg !247
  %cond90 = trunc i64 %in_string to i1, !dbg !247
  br i1 %cond90, label %then91, label %else92, !dbg !247

merge68:                                          ; preds = %merge93, %merge74
  %ifval268 = phi i64 [ %add85, %merge74 ], [ %ifval267, %merge93 ], !dbg !204
  br label %merge, !dbg !204

then72:                                           ; preds = %then66
  %state75 = load ptr, ptr %state, align 8, !dbg !248
  %v.i6476 = ptrtoint ptr %state75 to i64, !dbg !248
  %s.ptr77 = inttoptr i64 %v.i6476 to ptr, !dbg !248
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr77, i32 0, i32 4, !dbg !248
  store i64 0, ptr %field78, align 8, !dbg !248
  %state79 = load ptr, ptr %state, align 8, !dbg !249
  %v.i6480 = ptrtoint ptr %state79 to i64, !dbg !249
  %s.ptr81 = inttoptr i64 %v.i6480 to ptr, !dbg !249
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 3, !dbg !249
  store i64 0, ptr %field82, align 8, !dbg !249
  br label %merge74, !dbg !249

else73:                                           ; preds = %then66
  br label %merge74, !dbg !249

merge74:                                          ; preds = %else73, %then72
  %ifval83 = phi i64 [ 0, %then72 ], [ 0, %else73 ], !dbg !249
  %i84 = load i64, ptr %i, align 8, !dbg !247
  %add85 = add i64 %i84, 1, !dbg !247
  store i64 %add85, ptr %i, align 8, !dbg !247
  br label %merge68, !dbg !247

then91:                                           ; preds = %else67
  %eq94 = icmp eq i64 %chr, 92, !dbg !247
  %eq.i6495 = zext i1 %eq94 to i64, !dbg !247
  %cond96 = trunc i64 %eq.i6495 to i1, !dbg !247
  br i1 %cond96, label %then97, label %else98, !dbg !247

else92:                                           ; preds = %else67
  %eq118 = icmp eq i64 %chr, 114, !dbg !250
  %eq.i64119 = zext i1 %eq118 to i64, !dbg !250
  %and.l120 = trunc i64 %eq.i64119 to i1, !dbg !250
  br i1 %and.l120, label %and.rhs121, label %and.merge122, !dbg !250

merge93:                                          ; preds = %merge147, %merge99
  %ifval267 = phi i64 [ %ifval117, %merge99 ], [ %ifval266, %merge147 ], !dbg !204
  br label %merge68, !dbg !204

then97:                                           ; preds = %then91
  %i100 = load i64, ptr %i, align 8, !dbg !251
  %add101 = add i64 %i100, 2, !dbg !251
  store i64 %add101, ptr %i, align 8, !dbg !251
  br label %merge99, !dbg !251

else98:                                           ; preds = %then91
  %eq102 = icmp eq i64 %chr, 34, !dbg !251
  %eq.i64103 = zext i1 %eq102 to i64, !dbg !251
  %cond104 = trunc i64 %eq.i64103 to i1, !dbg !251
  br i1 %cond104, label %then105, label %else106, !dbg !251

merge99:                                          ; preds = %merge107, %then97
  %ifval117 = phi i64 [ %add101, %then97 ], [ %ifval116, %merge107 ], !dbg !250
  br label %merge93, !dbg !250

then105:                                          ; preds = %else98
  %state108 = load ptr, ptr %state, align 8, !dbg !252
  %v.i64109 = ptrtoint ptr %state108 to i64, !dbg !252
  %s.ptr110 = inttoptr i64 %v.i64109 to ptr, !dbg !252
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr110, i32 0, i32 3, !dbg !252
  store i64 0, ptr %field111, align 8, !dbg !252
  %i112 = load i64, ptr %i, align 8, !dbg !253
  %add113 = add i64 %i112, 1, !dbg !253
  store i64 %add113, ptr %i, align 8, !dbg !253
  br label %merge107, !dbg !253

else106:                                          ; preds = %else98
  %i114 = load i64, ptr %i, align 8, !dbg !250
  %add115 = add i64 %i114, 1, !dbg !250
  store i64 %add115, ptr %i, align 8, !dbg !250
  br label %merge107, !dbg !250

merge107:                                         ; preds = %else106, %then105
  %ifval116 = phi i64 [ %add113, %then105 ], [ %add115, %else106 ], !dbg !250
  br label %merge99, !dbg !250

and.rhs121:                                       ; preds = %else92
  %i123 = load i64, ptr %i, align 8, !dbg !250
  %add124 = add i64 %i123, 1, !dbg !250
  %line125 = load ptr, ptr %line, align 8, !dbg !250
  %v.i64126 = ptrtoint ptr %line125 to i64, !dbg !250
  %call127 = call i64 @len(i64 %v.i64126), !dbg !250
  %lt128 = icmp slt i64 %add124, %call127, !dbg !250
  %lt.i64129 = zext i1 %lt128 to i64, !dbg !250
  %and.r130 = trunc i64 %lt.i64129 to i1, !dbg !250
  br label %and.merge122, !dbg !250

and.merge122:                                     ; preds = %and.rhs121, %else92
  %and131 = phi i64 [ 0, %else92 ], [ %lt.i64129, %and.rhs121 ], !dbg !250
  %and.l132 = trunc i64 %and131 to i1, !dbg !250
  br i1 %and.l132, label %and.rhs133, label %and.merge134, !dbg !250

and.rhs133:                                       ; preds = %and.merge122
  %line135 = load ptr, ptr %line, align 8, !dbg !250
  %v.i64136 = ptrtoint ptr %line135 to i64, !dbg !250
  %i137 = load i64, ptr %i, align 8, !dbg !250
  %add138 = add i64 %i137, 1, !dbg !250
  %chr139 = call i64 @byte_at(i64 %v.i64136, i64 %add138), !dbg !250
  %eq140 = icmp eq i64 %chr139, 34, !dbg !250
  %eq.i64141 = zext i1 %eq140 to i64, !dbg !250
  %and.r142 = trunc i64 %eq.i64141 to i1, !dbg !250
  br label %and.merge134, !dbg !250

and.merge134:                                     ; preds = %and.rhs133, %and.merge122
  %and143 = phi i64 [ 0, %and.merge122 ], [ %eq.i64141, %and.rhs133 ], !dbg !250
  %cond144 = trunc i64 %and143 to i1, !dbg !250
  br i1 %cond144, label %then145, label %else146, !dbg !250

then145:                                          ; preds = %and.merge134
  %state148 = load ptr, ptr %state, align 8, !dbg !254
  %v.i64149 = ptrtoint ptr %state148 to i64, !dbg !254
  %s.ptr150 = inttoptr i64 %v.i64149 to ptr, !dbg !254
  %field151 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr150, i32 0, i32 4, !dbg !254
  store i64 1, ptr %field151, align 8, !dbg !254
  %state152 = load ptr, ptr %state, align 8, !dbg !255
  %v.i64153 = ptrtoint ptr %state152 to i64, !dbg !255
  %s.ptr154 = inttoptr i64 %v.i64153 to ptr, !dbg !255
  %field155 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr154, i32 0, i32 3, !dbg !255
  store i64 1, ptr %field155, align 8, !dbg !255
  %i156 = load i64, ptr %i, align 8, !dbg !256
  %add157 = add i64 %i156, 2, !dbg !256
  store i64 %add157, ptr %i, align 8, !dbg !256
  %i158 = load i64, ptr %i, align 8, !dbg !256
  %add159 = add i64 %i158, 1, !dbg !256
  %line160 = load ptr, ptr %line, align 8, !dbg !256
  %v.i64161 = ptrtoint ptr %line160 to i64, !dbg !256
  %call162 = call i64 @len(i64 %v.i64161), !dbg !256
  %lt163 = icmp slt i64 %add159, %call162, !dbg !256
  %lt.i64164 = zext i1 %lt163 to i64, !dbg !256
  %cond165 = trunc i64 %lt.i64164 to i1, !dbg !256
  br i1 %cond165, label %then166, label %else167, !dbg !256

else146:                                          ; preds = %and.merge134
  %eq199 = icmp eq i64 %chr, 34, !dbg !257
  %eq.i64200 = zext i1 %eq199 to i64, !dbg !257
  %cond201 = trunc i64 %eq.i64200 to i1, !dbg !257
  br i1 %cond201, label %then202, label %else203, !dbg !257

merge147:                                         ; preds = %merge204, %merge168
  %ifval266 = phi i64 [ %ifval198, %merge168 ], [ %ifval265, %merge204 ], !dbg !204
  br label %merge93, !dbg !204

then166:                                          ; preds = %then145
  %line169 = load ptr, ptr %line, align 8, !dbg !256
  %v.i64170 = ptrtoint ptr %line169 to i64, !dbg !256
  %i171 = load i64, ptr %i, align 8, !dbg !256
  %chr172 = call i64 @byte_at(i64 %v.i64170, i64 %i171), !dbg !256
  %eq173 = icmp eq i64 %chr172, 34, !dbg !256
  %eq.i64174 = zext i1 %eq173 to i64, !dbg !256
  %and.l175 = trunc i64 %eq.i64174 to i1, !dbg !256
  br i1 %and.l175, label %and.rhs176, label %and.merge177, !dbg !256

else167:                                          ; preds = %then145
  br label %merge168, !dbg !257

merge168:                                         ; preds = %else167, %merge190
  %ifval198 = phi i64 [ %ifval197, %merge190 ], [ 0, %else167 ], !dbg !257
  br label %merge147, !dbg !257

and.rhs176:                                       ; preds = %then166
  %line178 = load ptr, ptr %line, align 8, !dbg !256
  %v.i64179 = ptrtoint ptr %line178 to i64, !dbg !256
  %i180 = load i64, ptr %i, align 8, !dbg !256
  %add181 = add i64 %i180, 1, !dbg !256
  %chr182 = call i64 @byte_at(i64 %v.i64179, i64 %add181), !dbg !256
  %eq183 = icmp eq i64 %chr182, 34, !dbg !256
  %eq.i64184 = zext i1 %eq183 to i64, !dbg !256
  %and.r185 = trunc i64 %eq.i64184 to i1, !dbg !256
  br label %and.merge177, !dbg !256

and.merge177:                                     ; preds = %and.rhs176, %then166
  %and186 = phi i64 [ 0, %then166 ], [ %eq.i64184, %and.rhs176 ], !dbg !256
  %cond187 = trunc i64 %and186 to i1, !dbg !256
  br i1 %cond187, label %then188, label %else189, !dbg !256

then188:                                          ; preds = %and.merge177
  %state191 = load ptr, ptr %state, align 8, !dbg !258
  %v.i64192 = ptrtoint ptr %state191 to i64, !dbg !258
  %s.ptr193 = inttoptr i64 %v.i64192 to ptr, !dbg !258
  %field194 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr193, i32 0, i32 5, !dbg !258
  store i64 1, ptr %field194, align 8, !dbg !258
  %i195 = load i64, ptr %i, align 8, !dbg !257
  %add196 = add i64 %i195, 2, !dbg !257
  store i64 %add196, ptr %i, align 8, !dbg !257
  br label %merge190, !dbg !257

else189:                                          ; preds = %and.merge177
  br label %merge190, !dbg !257

merge190:                                         ; preds = %else189, %then188
  %ifval197 = phi i64 [ %add196, %then188 ], [ 0, %else189 ], !dbg !257
  br label %merge168, !dbg !257

then202:                                          ; preds = %else146
  %i205 = load i64, ptr %i, align 8, !dbg !257
  %add206 = add i64 %i205, 2, !dbg !257
  %line207 = load ptr, ptr %line, align 8, !dbg !257
  %v.i64208 = ptrtoint ptr %line207 to i64, !dbg !257
  %call209 = call i64 @len(i64 %v.i64208), !dbg !257
  %lt210 = icmp slt i64 %add206, %call209, !dbg !257
  %lt.i64211 = zext i1 %lt210 to i64, !dbg !257
  %cond212 = trunc i64 %lt.i64211 to i1, !dbg !257
  br i1 %cond212, label %then213, label %else214, !dbg !257

else203:                                          ; preds = %else146
  %i263 = load i64, ptr %i, align 8, !dbg !204
  %add264 = add i64 %i263, 1, !dbg !204
  store i64 %add264, ptr %i, align 8, !dbg !204
  br label %merge204, !dbg !204

merge204:                                         ; preds = %else203, %merge215
  %ifval265 = phi i64 [ %ifval262, %merge215 ], [ %add264, %else203 ], !dbg !204
  br label %merge147, !dbg !204

then213:                                          ; preds = %then202
  %line216 = load ptr, ptr %line, align 8, !dbg !257
  %v.i64217 = ptrtoint ptr %line216 to i64, !dbg !257
  %i218 = load i64, ptr %i, align 8, !dbg !257
  %add219 = add i64 %i218, 1, !dbg !257
  %chr220 = call i64 @byte_at(i64 %v.i64217, i64 %add219), !dbg !257
  %eq221 = icmp eq i64 %chr220, 34, !dbg !257
  %eq.i64222 = zext i1 %eq221 to i64, !dbg !257
  %and.l223 = trunc i64 %eq.i64222 to i1, !dbg !257
  br i1 %and.l223, label %and.rhs224, label %and.merge225, !dbg !257

else214:                                          ; preds = %then202
  %state256 = load ptr, ptr %state, align 8, !dbg !259
  %v.i64257 = ptrtoint ptr %state256 to i64, !dbg !259
  %s.ptr258 = inttoptr i64 %v.i64257 to ptr, !dbg !259
  %field259 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr258, i32 0, i32 3, !dbg !259
  store i64 1, ptr %field259, align 8, !dbg !259
  %i260 = load i64, ptr %i, align 8, !dbg !260
  %add261 = add i64 %i260, 1, !dbg !260
  store i64 %add261, ptr %i, align 8, !dbg !260
  br label %merge215, !dbg !260

merge215:                                         ; preds = %else214, %merge238
  %ifval262 = phi i64 [ %ifval255, %merge238 ], [ %add261, %else214 ], !dbg !260
  br label %merge204, !dbg !260

and.rhs224:                                       ; preds = %then213
  %line226 = load ptr, ptr %line, align 8, !dbg !257
  %v.i64227 = ptrtoint ptr %line226 to i64, !dbg !257
  %i228 = load i64, ptr %i, align 8, !dbg !257
  %add229 = add i64 %i228, 2, !dbg !257
  %chr230 = call i64 @byte_at(i64 %v.i64227, i64 %add229), !dbg !257
  %eq231 = icmp eq i64 %chr230, 34, !dbg !257
  %eq.i64232 = zext i1 %eq231 to i64, !dbg !257
  %and.r233 = trunc i64 %eq.i64232 to i1, !dbg !257
  br label %and.merge225, !dbg !257

and.merge225:                                     ; preds = %and.rhs224, %then213
  %and234 = phi i64 [ 0, %then213 ], [ %eq.i64232, %and.rhs224 ], !dbg !257
  %cond235 = trunc i64 %and234 to i1, !dbg !257
  br i1 %cond235, label %then236, label %else237, !dbg !257

then236:                                          ; preds = %and.merge225
  %state239 = load ptr, ptr %state, align 8, !dbg !261
  %v.i64240 = ptrtoint ptr %state239 to i64, !dbg !261
  %s.ptr241 = inttoptr i64 %v.i64240 to ptr, !dbg !261
  %field242 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr241, i32 0, i32 5, !dbg !261
  store i64 1, ptr %field242, align 8, !dbg !261
  %state243 = load ptr, ptr %state, align 8, !dbg !262
  %v.i64244 = ptrtoint ptr %state243 to i64, !dbg !262
  %s.ptr245 = inttoptr i64 %v.i64244 to ptr, !dbg !262
  %field246 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr245, i32 0, i32 3, !dbg !262
  store i64 1, ptr %field246, align 8, !dbg !262
  %i247 = load i64, ptr %i, align 8, !dbg !263
  %add248 = add i64 %i247, 3, !dbg !263
  store i64 %add248, ptr %i, align 8, !dbg !263
  br label %merge238, !dbg !263

else237:                                          ; preds = %and.merge225
  %state249 = load ptr, ptr %state, align 8, !dbg !264
  %v.i64250 = ptrtoint ptr %state249 to i64, !dbg !264
  %s.ptr251 = inttoptr i64 %v.i64250 to ptr, !dbg !264
  %field252 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr251, i32 0, i32 3, !dbg !264
  store i64 1, ptr %field252, align 8, !dbg !264
  %i253 = load i64, ptr %i, align 8, !dbg !265
  %add254 = add i64 %i253, 1, !dbg !265
  store i64 %add254, ptr %i, align 8, !dbg !265
  br label %merge238, !dbg !265

merge238:                                         ; preds = %else237, %then236
  %ifval255 = phi i64 [ %add248, %then236 ], [ %add254, %else237 ], !dbg !265
  br label %merge215, !dbg !265
}

declare i64 @FormatConfig.__field_get_indent_width(i64)

define ptr @process_indent(ptr %0, ptr %1, i64 %2) !dbg !232 {
entry:
  %state = alloca ptr, align 8, !dbg !197
  store ptr %0, ptr %state, align 8, !dbg !197
  %line = alloca ptr, align 8, !dbg !197
  store ptr %1, ptr %line, align 8, !dbg !197
  %width = alloca i64, align 8, !dbg !197
  store i64 %2, ptr %width, align 8, !dbg !197
  %line1 = load ptr, ptr %line, align 8, !dbg !197
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !197
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !197
  %call = call i1 @is_all_ws(ptr %a.ptr), !dbg !197
  %p.nat = zext i1 %call to i64, !dbg !197
  %cond = trunc i64 %p.nat to i1, !dbg !197
  br i1 %cond, label %then, label %else, !dbg !197

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr), !dbg !266

else:                                             ; preds = %entry
  br label %merge, !dbg !266

merge:                                            ; preds = %else
  %line2 = load ptr, ptr %line, align 8, !dbg !267
  %v.i643 = ptrtoint ptr %line2 to i64, !dbg !267
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !267
  %call5 = call ptr @strip_leading(ptr %a.ptr4), !dbg !267
  %r.nat = ptrtoint ptr %call5 to i64, !dbg !267
  %content = alloca i64, align 8, !dbg !267
  store i64 %r.nat, ptr %content, align 8, !dbg !267
    #dbg_declare(ptr %content, !234, !DIExpression(), !268)
  %line6 = load ptr, ptr %line, align 8, !dbg !267
  %v.i647 = ptrtoint ptr %line6 to i64, !dbg !267
  %a.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !267
  %call9 = call i1 @line_closes_block(ptr %a.ptr8), !dbg !267
  %p.nat10 = zext i1 %call9 to i64, !dbg !267
  %cond11 = trunc i64 %p.nat10 to i1, !dbg !267
  br i1 %cond11, label %then12, label %else13, !dbg !267

then12:                                           ; preds = %merge
  %state15 = load ptr, ptr %state, align 8, !dbg !267
  %v.i6416 = ptrtoint ptr %state15 to i64, !dbg !267
  %s.ptr = inttoptr i64 %v.i6416 to ptr, !dbg !267
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !267
  %indent_level = load i64, ptr %field, align 8, !dbg !267
  %gt = icmp sgt i64 %indent_level, 0, !dbg !267
  %gt.i64 = zext i1 %gt to i64, !dbg !267
  %cond17 = trunc i64 %gt.i64 to i1, !dbg !267
  br i1 %cond17, label %then18, label %else19, !dbg !267

else13:                                           ; preds = %merge
  br label %merge14, !dbg !269

merge14:                                          ; preds = %else13, %merge20
  %ifval30 = phi i64 [ %ifval, %merge20 ], [ 0, %else13 ], !dbg !269
  %state31 = load ptr, ptr %state, align 8, !dbg !270
  %v.i6432 = ptrtoint ptr %state31 to i64, !dbg !270
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !270
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 0, !dbg !270
  %indent_level35 = load i64, ptr %field34, align 8, !dbg !270
  %width36 = load i64, ptr %width, align 8, !dbg !270
  %call37 = call ptr @build_indent(i64 %indent_level35, i64 %width36), !dbg !270
  %r.nat38 = ptrtoint ptr %call37 to i64, !dbg !270
  %indent = alloca i64, align 8, !dbg !270
  store i64 %r.nat38, ptr %indent, align 8, !dbg !270
    #dbg_declare(ptr %indent, !235, !DIExpression(), !271)
  %line39 = load ptr, ptr %line, align 8, !dbg !270
  %v.i6440 = ptrtoint ptr %line39 to i64, !dbg !270
  %a.ptr41 = inttoptr i64 %v.i6440 to ptr, !dbg !270
  %call42 = call i1 @line_opens_block(ptr %a.ptr41), !dbg !270
  %p.nat43 = zext i1 %call42 to i64, !dbg !270
  %cond44 = trunc i64 %p.nat43 to i1, !dbg !270
  br i1 %cond44, label %then45, label %else46, !dbg !270

then18:                                           ; preds = %then12
  %state21 = load ptr, ptr %state, align 8, !dbg !269
  %v.i6422 = ptrtoint ptr %state21 to i64, !dbg !269
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !269
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 0, !dbg !269
  %indent_level25 = load i64, ptr %field24, align 8, !dbg !269
  %sub = sub i64 %indent_level25, 1, !dbg !269
  %state26 = load ptr, ptr %state, align 8, !dbg !269
  %v.i6427 = ptrtoint ptr %state26 to i64, !dbg !269
  %s.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !269
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 0, !dbg !269
  store i64 %sub, ptr %field29, align 8, !dbg !269
  br label %merge20, !dbg !269

else19:                                           ; preds = %then12
  br label %merge20, !dbg !269

merge20:                                          ; preds = %else19, %then18
  %ifval = phi i64 [ %sub, %then18 ], [ 0, %else19 ], !dbg !269
  br label %merge14, !dbg !269

then45:                                           ; preds = %merge14
  %state48 = load ptr, ptr %state, align 8, !dbg !272
  %v.i6449 = ptrtoint ptr %state48 to i64, !dbg !272
  %s.ptr50 = inttoptr i64 %v.i6449 to ptr, !dbg !272
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 0, !dbg !272
  %indent_level52 = load i64, ptr %field51, align 8, !dbg !272
  %add = add i64 %indent_level52, 1, !dbg !272
  %state53 = load ptr, ptr %state, align 8, !dbg !272
  %v.i6454 = ptrtoint ptr %state53 to i64, !dbg !272
  %s.ptr55 = inttoptr i64 %v.i6454 to ptr, !dbg !272
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 0, !dbg !272
  store i64 %add, ptr %field56, align 8, !dbg !272
  br label %merge47, !dbg !272

else46:                                           ; preds = %merge14
  br label %merge47, !dbg !272

merge47:                                          ; preds = %else46, %then45
  %ifval57 = phi i64 [ %add, %then45 ], [ 0, %else46 ], !dbg !272
  %a.ptr58 = inttoptr i64 %r.nat38 to ptr, !dbg !231
  %a.ptr59 = inttoptr i64 %r.nat to ptr, !dbg !231
  %call60 = call ptr @scat(ptr %a.ptr58, ptr %a.ptr59), !dbg !231
  %r.nat61 = ptrtoint ptr %call60 to i64, !dbg !231
  %ret.ptr = inttoptr i64 %r.nat61 to ptr, !dbg !231
  ret ptr %ret.ptr, !dbg !231
}

define i1 @collapse_blank_lines(ptr %0, ptr %1) !dbg !273 {
entry:
  %state = alloca ptr, align 8, !dbg !219
  store ptr %0, ptr %state, align 8, !dbg !219
  %line = alloca ptr, align 8, !dbg !219
  store ptr %1, ptr %line, align 8, !dbg !219
  %line1 = load ptr, ptr %line, align 8, !dbg !276
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !276
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !276
  %call = call i1 @is_all_ws(ptr %a.ptr), !dbg !276
  %p.nat = zext i1 %call to i64, !dbg !276
  %blank = alloca i64, align 8, !dbg !276
  store i64 %p.nat, ptr %blank, align 8, !dbg !276
    #dbg_declare(ptr %blank, !275, !DIExpression(), !277)
  %cond = trunc i64 %p.nat to i1, !dbg !276
  br i1 %cond, label %then, label %else, !dbg !276

then:                                             ; preds = %entry
  %state2 = load ptr, ptr %state, align 8, !dbg !276
  %v.i643 = ptrtoint ptr %state2 to i64, !dbg !276
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !276
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !276
  %prev_was_blank = load i64, ptr %field, align 8, !dbg !276
  %cond4 = trunc i64 %prev_was_blank to i1, !dbg !276
  br i1 %cond4, label %then5, label %else6, !dbg !276

else:                                             ; preds = %entry
  br label %merge, !dbg !278

merge:                                            ; preds = %else
  %state12 = load ptr, ptr %state, align 8, !dbg !279
  %v.i6413 = ptrtoint ptr %state12 to i64, !dbg !279
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !279
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 6, !dbg !279
  store i64 0, ptr %field15, align 8, !dbg !279
  ret i1 true, !dbg !280

then5:                                            ; preds = %then
  ret i1 false, !dbg !281

else6:                                            ; preds = %then
  br label %merge7, !dbg !281

merge7:                                           ; preds = %else6
  %state8 = load ptr, ptr %state, align 8, !dbg !282
  %v.i649 = ptrtoint ptr %state8 to i64, !dbg !282
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !282
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 6, !dbg !282
  store i64 1, ptr %field11, align 8, !dbg !282
  ret i1 true, !dbg !278
}

define ptr @ensure_trailing_newline(ptr %0) !dbg !283 {
entry:
  %source = alloca ptr, align 8, !dbg !280
  store ptr %0, ptr %source, align 8, !dbg !280
  %call = call ptr @fmt_newline_str(), !dbg !286
  %r.nat = ptrtoint ptr %call to i64, !dbg !286
  %nl = alloca i64, align 8, !dbg !286
  store i64 %r.nat, ptr %nl, align 8, !dbg !286
    #dbg_declare(ptr %nl, !285, !DIExpression(), !287)
  %source1 = load ptr, ptr %source, align 8, !dbg !286
  %v.i64 = ptrtoint ptr %source1 to i64, !dbg !286
  %call2 = call i64 @len(i64 %v.i64), !dbg !286
  %eq = icmp eq i64 %call2, 0, !dbg !286
  %eq.i64 = zext i1 %eq to i64, !dbg !286
  %cond = trunc i64 %eq.i64 to i1, !dbg !286
  br i1 %cond, label %then, label %else, !dbg !286

then:                                             ; preds = %entry
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !288
  ret ptr %ret.ptr, !dbg !288

else:                                             ; preds = %entry
  br label %merge, !dbg !288

merge:                                            ; preds = %else
  %source3 = load ptr, ptr %source, align 8, !dbg !288
  %v.i644 = ptrtoint ptr %source3 to i64, !dbg !288
  %source5 = load ptr, ptr %source, align 8, !dbg !288
  %v.i646 = ptrtoint ptr %source5 to i64, !dbg !288
  %call7 = call i64 @len(i64 %v.i646), !dbg !288
  %sub = sub i64 %call7, 1, !dbg !288
  %chr = call i64 @byte_at(i64 %v.i644, i64 %sub), !dbg !288
  %eq8 = icmp eq i64 %chr, 10, !dbg !288
  %eq.i649 = zext i1 %eq8 to i64, !dbg !288
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !288
  br i1 %cond10, label %then11, label %else12, !dbg !288

then11:                                           ; preds = %merge
  %source14 = load ptr, ptr %source, align 8, !dbg !289
  %v.i6415 = ptrtoint ptr %source14 to i64, !dbg !289
  %ret.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !289
  ret ptr %ret.ptr16, !dbg !289

else12:                                           ; preds = %merge
  br label %merge13, !dbg !289

merge13:                                          ; preds = %else12
  %source17 = load ptr, ptr %source, align 8, !dbg !290
  %v.i6418 = ptrtoint ptr %source17 to i64, !dbg !290
  %a.ptr = inttoptr i64 %v.i6418 to ptr, !dbg !290
  %a.ptr19 = inttoptr i64 %r.nat to ptr, !dbg !290
  %call20 = call ptr @scat(ptr %a.ptr, ptr %a.ptr19), !dbg !290
  %r.nat21 = ptrtoint ptr %call20 to i64, !dbg !290
  %ret.ptr22 = inttoptr i64 %r.nat21 to ptr, !dbg !290
  ret ptr %ret.ptr22, !dbg !290
}

define ptr @format_mode_name(i64 %0) !dbg !291 {
entry:
  %mode = alloca i64, align 8, !dbg !290
  store i64 %0, ptr %mode, align 8, !dbg !290
  %mode1 = load i64, ptr %mode, align 8, !dbg !290
  %match.res = alloca i64, align 8, !dbg !290
  store i64 0, ptr %match.res, align 8, !dbg !290
  %tag = and i64 %mode1, 255, !dbg !290
  %match.cmp = icmp eq i64 %tag, 0, !dbg !290
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !290

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !292
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr), !dbg !293

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr), !dbg !294

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !294
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !294

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr), !dbg !295

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !295
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !295

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr), !dbg !292
}

define i64 @count_changes(ptr %0, ptr %1) !dbg !296 {
entry:
  %original = alloca ptr, align 8, !dbg !293
  store ptr %0, ptr %original, align 8, !dbg !293
  %formatted = alloca ptr, align 8, !dbg !293
  store ptr %1, ptr %formatted, align 8, !dbg !293
  %original1 = load ptr, ptr %original, align 8, !dbg !303
  %v.i64 = ptrtoint ptr %original1 to i64, !dbg !303
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !303
  %call = call ptr @split_lines(ptr %a.ptr), !dbg !303
  %r.nat = ptrtoint ptr %call to i64, !dbg !303
  %orig_lines = alloca i64, align 8, !dbg !303
  store i64 %r.nat, ptr %orig_lines, align 8, !dbg !303
    #dbg_declare(ptr %orig_lines, !298, !DIExpression(), !304)
  %formatted2 = load ptr, ptr %formatted, align 8, !dbg !305
  %v.i643 = ptrtoint ptr %formatted2 to i64, !dbg !305
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !305
  %call5 = call ptr @split_lines(ptr %a.ptr4), !dbg !305
  %r.nat6 = ptrtoint ptr %call5 to i64, !dbg !305
  %fmt_lines = alloca i64, align 8, !dbg !305
  store i64 %r.nat6, ptr %fmt_lines, align 8, !dbg !305
    #dbg_declare(ptr %fmt_lines, !299, !DIExpression(), !306)
  %changes = alloca i64, align 8, !dbg !307
  store i64 0, ptr %changes, align 8, !dbg !307
    #dbg_declare(ptr %changes, !300, !DIExpression(), !308)
  %max_len = alloca i64, align 8, !dbg !309
  %call7 = call i64 @List.len(i64 %r.nat), !dbg !309
  store i64 %call7, ptr %max_len, align 8, !dbg !309
    #dbg_declare(ptr %max_len, !301, !DIExpression(), !310)
  %call8 = call i64 @List.len(i64 %r.nat6), !dbg !309
  %max_len9 = load i64, ptr %max_len, align 8, !dbg !309
  %gt = icmp sgt i64 %call8, %max_len9, !dbg !309
  %gt.i64 = zext i1 %gt to i64, !dbg !309
  %cond = trunc i64 %gt.i64 to i1, !dbg !309
  br i1 %cond, label %then, label %else, !dbg !309

then:                                             ; preds = %entry
  %call10 = call i64 @List.len(i64 %r.nat6), !dbg !311
  store i64 %call10, ptr %max_len, align 8, !dbg !311
  br label %merge, !dbg !311

else:                                             ; preds = %entry
  br label %merge, !dbg !311

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call10, %then ], [ 0, %else ], !dbg !311
  %i = alloca i64, align 8, !dbg !312
  store i64 0, ptr %i, align 8, !dbg !312
    #dbg_declare(ptr %i, !302, !DIExpression(), !313)
  br label %while.cond, !dbg !314

while.cond:                                       ; preds = %merge19, %merge
  %i11 = load i64, ptr %i, align 8, !dbg !314
  %max_len12 = load i64, ptr %max_len, align 8, !dbg !314
  %lt = icmp slt i64 %i11, %max_len12, !dbg !314
  %lt.i64 = zext i1 %lt to i64, !dbg !314
  %cond13 = trunc i64 %lt.i64 to i1, !dbg !314
  br i1 %cond13, label %while.body, label %while.end, !dbg !314

while.body:                                       ; preds = %while.cond
  %i14 = load i64, ptr %i, align 8, !dbg !314
  %call15 = call i64 @List.len(i64 %r.nat), !dbg !314
  %ge = icmp sge i64 %i14, %call15, !dbg !314
  %ge.i64 = zext i1 %ge to i64, !dbg !314
  %cond16 = trunc i64 %ge.i64 to i1, !dbg !314
  br i1 %cond16, label %then17, label %else18, !dbg !314

while.end:                                        ; preds = %while.cond
  %changes45 = load i64, ptr %changes, align 8, !dbg !315
  ret i64 %changes45, !dbg !315

then17:                                           ; preds = %while.body
  %changes20 = load i64, ptr %changes, align 8, !dbg !316
  %add = add i64 %changes20, 1, !dbg !316
  store i64 %add, ptr %changes, align 8, !dbg !316
  br label %merge19, !dbg !316

else18:                                           ; preds = %while.body
  %i21 = load i64, ptr %i, align 8, !dbg !316
  %call22 = call i64 @List.len(i64 %r.nat6), !dbg !316
  %ge23 = icmp sge i64 %i21, %call22, !dbg !316
  %ge.i6424 = zext i1 %ge23 to i64, !dbg !316
  %cond25 = trunc i64 %ge.i6424 to i1, !dbg !316
  br i1 %cond25, label %then26, label %else27, !dbg !316

merge19:                                          ; preds = %merge28, %then17
  %ifval42 = phi i64 [ %add, %then17 ], [ %ifval41, %merge28 ], !dbg !317
  %i43 = load i64, ptr %i, align 8, !dbg !318
  %add44 = add i64 %i43, 1, !dbg !318
  store i64 %add44, ptr %i, align 8, !dbg !318
  br label %while.cond, !dbg !318

then26:                                           ; preds = %else18
  %changes29 = load i64, ptr %changes, align 8, !dbg !319
  %add30 = add i64 %changes29, 1, !dbg !319
  store i64 %add30, ptr %changes, align 8, !dbg !319
  br label %merge28, !dbg !319

else27:                                           ; preds = %else18
  %i31 = load i64, ptr %i, align 8, !dbg !319
  %idx = call i64 @List.__index(i64 %r.nat, i64 %i31), !dbg !319
  %i32 = load i64, ptr %i, align 8, !dbg !319
  %idx33 = call i64 @List.__index(i64 %r.nat6, i64 %i32), !dbg !319
  %ne = icmp ne i64 %idx, %idx33, !dbg !319
  %ne.i64 = zext i1 %ne to i64, !dbg !319
  %cond34 = trunc i64 %ne.i64 to i1, !dbg !319
  br i1 %cond34, label %then35, label %else36, !dbg !319

merge28:                                          ; preds = %merge37, %then26
  %ifval41 = phi i64 [ %add30, %then26 ], [ %ifval40, %merge37 ], !dbg !317
  br label %merge19, !dbg !317

then35:                                           ; preds = %else27
  %changes38 = load i64, ptr %changes, align 8, !dbg !317
  %add39 = add i64 %changes38, 1, !dbg !317
  store i64 %add39, ptr %changes, align 8, !dbg !317
  br label %merge37, !dbg !317

else36:                                           ; preds = %else27
  br label %merge37, !dbg !317

merge37:                                          ; preds = %else36, %then35
  %ifval40 = phi i64 [ %add39, %then35 ], [ 0, %else36 ], !dbg !317
  br label %merge28, !dbg !317
}

define i1 @validate_format_result(ptr %0) !dbg !320 {
entry:
  %result = alloca ptr, align 8, !dbg !315
  store ptr %0, ptr %result, align 8, !dbg !315
  %result1 = load ptr, ptr %result, align 8, !dbg !315
  %v.i64 = ptrtoint ptr %result1 to i64, !dbg !315
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !315
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !315
  %lines_changed = load i64, ptr %field, align 8, !dbg !315
  %lt = icmp slt i64 %lines_changed, 0, !dbg !315
  %lt.i64 = zext i1 %lt to i64, !dbg !315
  %cond = trunc i64 %lt.i64 to i1, !dbg !315
  br i1 %cond, label %then, label %else, !dbg !315

then:                                             ; preds = %entry
  ret i1 false, !dbg !321

else:                                             ; preds = %entry
  br label %merge, !dbg !321

merge:                                            ; preds = %else
  %result2 = load ptr, ptr %result, align 8, !dbg !321
  %v.i643 = ptrtoint ptr %result2 to i64, !dbg !321
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !321
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !321
  %changed = load i64, ptr %field5, align 8, !dbg !321
  %and.l = trunc i64 %changed to i1, !dbg !321
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !321

and.rhs:                                          ; preds = %merge
  %result6 = load ptr, ptr %result, align 8, !dbg !321
  %v.i647 = ptrtoint ptr %result6 to i64, !dbg !321
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !321
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !321
  %lines_changed10 = load i64, ptr %field9, align 8, !dbg !321
  %eq = icmp eq i64 %lines_changed10, 0, !dbg !321
  %eq.i64 = zext i1 %eq to i64, !dbg !321
  %and.r = trunc i64 %eq.i64 to i1, !dbg !321
  br label %and.merge, !dbg !321

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %eq.i64, %and.rhs ], !dbg !321
  %and.l11 = trunc i64 %and to i1, !dbg !321
  br i1 %and.l11, label %and.rhs12, label %and.merge13, !dbg !321

and.rhs12:                                        ; preds = %and.merge
  %result14 = load ptr, ptr %result, align 8, !dbg !321
  %v.i6415 = ptrtoint ptr %result14 to i64, !dbg !321
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !321
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 3, !dbg !321
  %error_message = load i64, ptr %field17, align 8, !dbg !321
  %streq = call i64 @str_eq(i64 %error_message, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !321
  %and.r18 = trunc i64 %streq to i1, !dbg !321
  br label %and.merge13, !dbg !321

and.merge13:                                      ; preds = %and.rhs12, %and.merge
  %and19 = phi i64 [ 0, %and.merge ], [ %streq, %and.rhs12 ], !dbg !321
  %cond20 = trunc i64 %and19 to i1, !dbg !321
  br i1 %cond20, label %then21, label %else22, !dbg !321

then21:                                           ; preds = %and.merge13
  ret i1 false, !dbg !322

else22:                                           ; preds = %and.merge13
  br label %merge23, !dbg !322

merge23:                                          ; preds = %else22
  ret i1 true, !dbg !323
}

declare i64 @str_eq(ptr, ptr)

define ptr @format_source(ptr %0) !dbg !324 {
entry:
  %source = alloca ptr, align 8, !dbg !323
  store ptr %0, ptr %source, align 8, !dbg !323
  %result = alloca ptr, align 8, !dbg !336
  %call = call ptr @new_format_result(), !dbg !336
  %r.nat = ptrtoint ptr %call to i64, !dbg !336
  store i64 %r.nat, ptr %result, align 8, !dbg !336
    #dbg_declare(ptr %result, !326, !DIExpression(), !337)
  %source1 = load ptr, ptr %source, align 8, !dbg !336
  %v.i64 = ptrtoint ptr %source1 to i64, !dbg !336
  %call2 = call i64 @len(i64 %v.i64), !dbg !336
  %eq = icmp eq i64 %call2, 0, !dbg !336
  %eq.i64 = zext i1 %eq to i64, !dbg !336
  %cond = trunc i64 %eq.i64 to i1, !dbg !336
  br i1 %cond, label %then, label %else, !dbg !336

then:                                             ; preds = %entry
  %result3 = load ptr, ptr %result, align 8, !dbg !338
  %v.i644 = ptrtoint ptr %result3 to i64, !dbg !338
  %s.ptr = inttoptr i64 %v.i644 to ptr, !dbg !338
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !338
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !338
  %result5 = load ptr, ptr %result, align 8, !dbg !339
  %v.i646 = ptrtoint ptr %result5 to i64, !dbg !339
  %s.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !339
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !339
  store i64 1, ptr %field8, align 8, !dbg !339
  %result9 = load ptr, ptr %result, align 8, !dbg !340
  %v.i6410 = ptrtoint ptr %result9 to i64, !dbg !340
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !340
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !340
  store i64 1, ptr %field12, align 8, !dbg !340
  %result13 = load ptr, ptr %result, align 8, !dbg !341
  %v.i6414 = ptrtoint ptr %result13 to i64, !dbg !341
  %ret.ptr = inttoptr i64 %v.i6414 to ptr, !dbg !341
  ret ptr %ret.ptr, !dbg !341

else:                                             ; preds = %entry
  br label %merge, !dbg !341

merge:                                            ; preds = %else
  %state = alloca ptr, align 8, !dbg !342
  %call15 = call ptr @new_formatter_state(), !dbg !342
  %r.nat16 = ptrtoint ptr %call15 to i64, !dbg !342
  store i64 %r.nat16, ptr %state, align 8, !dbg !342
    #dbg_declare(ptr %state, !327, !DIExpression(), !343)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !344
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !344
  store i64 4, ptr %field17, align 8, !dbg !344
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !344
  store i64 100, ptr %field18, align 8, !dbg !344
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !344
  store i64 1, ptr %field19, align 8, !dbg !344
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !344
  store i64 1, ptr %field20, align 8, !dbg !344
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !344
  store i64 0, ptr %field21, align 8, !dbg !344
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !344
  store i64 1, ptr %field22, align 8, !dbg !344
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !344
  %config = alloca i64, align 8, !dbg !344
  store i64 %struct.i64, ptr %config, align 8, !dbg !344
    #dbg_declare(ptr %config, !328, !DIExpression(), !345)
  %source23 = load ptr, ptr %source, align 8, !dbg !346
  %v.i6424 = ptrtoint ptr %source23 to i64, !dbg !346
  %a.ptr = inttoptr i64 %v.i6424 to ptr, !dbg !346
  %call25 = call ptr @split_lines(ptr %a.ptr), !dbg !346
  %r.nat26 = ptrtoint ptr %call25 to i64, !dbg !346
  %lines = alloca i64, align 8, !dbg !346
  store i64 %r.nat26, ptr %lines, align 8, !dbg !346
    #dbg_declare(ptr %lines, !329, !DIExpression(), !347)
  %out_lines = alloca i64, align 8, !dbg !348
  %call27 = call i64 @List.new(), !dbg !348
  store i64 %call27, ptr %out_lines, align 8, !dbg !348
    #dbg_declare(ptr %out_lines, !330, !DIExpression(), !349)
  %i = alloca i64, align 8, !dbg !350
  store i64 0, ptr %i, align 8, !dbg !350
    #dbg_declare(ptr %i, !331, !DIExpression(), !351)
  br label %while.cond, !dbg !352

while.cond:                                       ; preds = %merge43, %merge
  %i28 = load i64, ptr %i, align 8, !dbg !352
  %call29 = call i64 @List.len(i64 %r.nat26), !dbg !352
  %lt = icmp slt i64 %i28, %call29, !dbg !352
  %lt.i64 = zext i1 %lt to i64, !dbg !352
  %cond30 = trunc i64 %lt.i64 to i1, !dbg !352
  br i1 %cond30, label %while.body, label %while.end, !dbg !352

while.body:                                       ; preds = %while.cond
  %i31 = load i64, ptr %i, align 8, !dbg !353
  %idx = call i64 @List.__index(i64 %r.nat26, i64 %i31), !dbg !353
  %line = alloca i64, align 8, !dbg !353
  store i64 %idx, ptr %line, align 8, !dbg !353
    #dbg_declare(ptr %line, !332, !DIExpression(), !354)
  %state32 = load ptr, ptr %state, align 8, !dbg !353
  %v.i6433 = ptrtoint ptr %state32 to i64, !dbg !353
  %s.ptr34 = inttoptr i64 %v.i6433 to ptr, !dbg !353
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 5, !dbg !353
  %in_triple_string = load i64, ptr %field35, align 8, !dbg !353
  %or.l = trunc i64 %in_triple_string to i1, !dbg !353
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !353

while.end:                                        ; preds = %while.cond
  %output = alloca ptr, align 8, !dbg !355
  %out_lines83 = load i64, ptr %out_lines, align 8, !dbg !355
  %a.ptr84 = inttoptr i64 %out_lines83 to ptr, !dbg !355
  %call85 = call ptr @join_lines(ptr %a.ptr84), !dbg !355
  %r.nat86 = ptrtoint ptr %call85 to i64, !dbg !355
  store i64 %r.nat86, ptr %output, align 8, !dbg !355
    #dbg_declare(ptr %output, !334, !DIExpression(), !356)
  %output87 = load ptr, ptr %output, align 8, !dbg !357
  %v.i6488 = ptrtoint ptr %output87 to i64, !dbg !357
  %a.ptr89 = inttoptr i64 %v.i6488 to ptr, !dbg !357
  %call90 = call ptr @ensure_trailing_newline(ptr %a.ptr89), !dbg !357
  %r.nat91 = ptrtoint ptr %call90 to i64, !dbg !357
  store i64 %r.nat91, ptr %output, align 8, !dbg !357
  %source92 = load ptr, ptr %source, align 8, !dbg !358
  %v.i6493 = ptrtoint ptr %source92 to i64, !dbg !358
  %output94 = load ptr, ptr %output, align 8, !dbg !358
  %v.i6495 = ptrtoint ptr %output94 to i64, !dbg !358
  %a.ptr96 = inttoptr i64 %v.i6493 to ptr, !dbg !358
  %a.ptr97 = inttoptr i64 %v.i6495 to ptr, !dbg !358
  %call98 = call i64 @count_changes(ptr %a.ptr96, ptr %a.ptr97), !dbg !358
  %changes = alloca i64, align 8, !dbg !358
  store i64 %call98, ptr %changes, align 8, !dbg !358
    #dbg_declare(ptr %changes, !335, !DIExpression(), !359)
  %output99 = load ptr, ptr %output, align 8, !dbg !360
  %v.i64100 = ptrtoint ptr %output99 to i64, !dbg !360
  %result101 = load ptr, ptr %result, align 8, !dbg !360
  %v.i64102 = ptrtoint ptr %result101 to i64, !dbg !360
  %s.ptr103 = inttoptr i64 %v.i64102 to ptr, !dbg !360
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr103, i32 0, i32 0, !dbg !360
  store i64 %v.i64100, ptr %field104, align 8, !dbg !360
  %result105 = load ptr, ptr %result, align 8, !dbg !361
  %v.i64106 = ptrtoint ptr %result105 to i64, !dbg !361
  %s.ptr107 = inttoptr i64 %v.i64106 to ptr, !dbg !361
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr107, i32 0, i32 2, !dbg !361
  store i64 %call98, ptr %field108, align 8, !dbg !361
  %gt = icmp sgt i64 %call98, 0, !dbg !361
  %gt.i64 = zext i1 %gt to i64, !dbg !361
  %cond109 = trunc i64 %gt.i64 to i1, !dbg !361
  br i1 %cond109, label %then110, label %else111, !dbg !361

or.rhs:                                           ; preds = %while.body
  %state36 = load ptr, ptr %state, align 8, !dbg !353
  %v.i6437 = ptrtoint ptr %state36 to i64, !dbg !353
  %s.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !353
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 1, !dbg !353
  %in_block_comment = load i64, ptr %field39, align 8, !dbg !353
  br label %or.merge, !dbg !353

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %in_block_comment, %or.rhs ], !dbg !353
  %cond40 = trunc i64 %or to i1, !dbg !353
  br i1 %cond40, label %then41, label %else42, !dbg !353

then41:                                           ; preds = %or.merge
  %out_lines44 = load i64, ptr %out_lines, align 8, !dbg !353
  %state45 = load ptr, ptr %state, align 8, !dbg !353
  %v.i6446 = ptrtoint ptr %state45 to i64, !dbg !353
  %a.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !353
  %a.ptr48 = inttoptr i64 %idx to ptr, !dbg !353
  %a.ptr49 = inttoptr i64 %struct.i64 to ptr, !dbg !353
  %call50 = call ptr @format_line(ptr %a.ptr47, ptr %a.ptr48, ptr %a.ptr49), !dbg !353
  %r.nat51 = ptrtoint ptr %call50 to i64, !dbg !353
  %call52 = call i64 @List.push(i64 %out_lines44, i64 %r.nat51), !dbg !353
  br label %merge43, !dbg !353

else42:                                           ; preds = %or.merge
  %state53 = load ptr, ptr %state, align 8, !dbg !362
  %v.i6454 = ptrtoint ptr %state53 to i64, !dbg !362
  %a.ptr55 = inttoptr i64 %v.i6454 to ptr, !dbg !362
  %a.ptr56 = inttoptr i64 %idx to ptr, !dbg !362
  %call57 = call i1 @collapse_blank_lines(ptr %a.ptr55, ptr %a.ptr56), !dbg !362
  %p.nat = zext i1 %call57 to i64, !dbg !362
  %keep = alloca i64, align 8, !dbg !362
  store i64 %p.nat, ptr %keep, align 8, !dbg !362
    #dbg_declare(ptr %keep, !333, !DIExpression(), !363)
  %cond58 = trunc i64 %p.nat to i1, !dbg !362
  br i1 %cond58, label %then59, label %else60, !dbg !362

merge43:                                          ; preds = %merge61, %then41
  %ifval81 = phi i64 [ %call52, %then41 ], [ %ifval80, %merge61 ], !dbg !362
  %i82 = load i64, ptr %i, align 8, !dbg !364
  %add = add i64 %i82, 1, !dbg !364
  store i64 %add, ptr %i, align 8, !dbg !364
  br label %while.cond, !dbg !364

then59:                                           ; preds = %else42
  %a.ptr62 = inttoptr i64 %idx to ptr, !dbg !362
  %call63 = call i1 @is_all_ws(ptr %a.ptr62), !dbg !362
  %p.nat64 = zext i1 %call63 to i64, !dbg !362
  %cond65 = trunc i64 %p.nat64 to i1, !dbg !362
  br i1 %cond65, label %then66, label %else67, !dbg !362

else60:                                           ; preds = %else42
  br label %merge61, !dbg !362

merge61:                                          ; preds = %else60, %merge68
  %ifval80 = phi i64 [ %ifval, %merge68 ], [ 0, %else60 ], !dbg !362
  br label %merge43, !dbg !362

then66:                                           ; preds = %then59
  %out_lines69 = load i64, ptr %out_lines, align 8, !dbg !362
  %call70 = call i64 @List.push(i64 %out_lines69, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !362
  br label %merge68, !dbg !362

else67:                                           ; preds = %then59
  %out_lines71 = load i64, ptr %out_lines, align 8, !dbg !362
  %state72 = load ptr, ptr %state, align 8, !dbg !362
  %v.i6473 = ptrtoint ptr %state72 to i64, !dbg !362
  %a.ptr74 = inttoptr i64 %v.i6473 to ptr, !dbg !362
  %a.ptr75 = inttoptr i64 %idx to ptr, !dbg !362
  %a.ptr76 = inttoptr i64 %struct.i64 to ptr, !dbg !362
  %call77 = call ptr @format_line(ptr %a.ptr74, ptr %a.ptr75, ptr %a.ptr76), !dbg !362
  %r.nat78 = ptrtoint ptr %call77 to i64, !dbg !362
  %call79 = call i64 @List.push(i64 %out_lines71, i64 %r.nat78), !dbg !362
  br label %merge68, !dbg !362

merge68:                                          ; preds = %else67, %then66
  %ifval = phi i64 [ %call70, %then66 ], [ %call79, %else67 ], !dbg !362
  br label %merge61, !dbg !362

then110:                                          ; preds = %while.end
  %result113 = load ptr, ptr %result, align 8, !dbg !365
  %v.i64114 = ptrtoint ptr %result113 to i64, !dbg !365
  %s.ptr115 = inttoptr i64 %v.i64114 to ptr, !dbg !365
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr115, i32 0, i32 1, !dbg !365
  store i64 1, ptr %field116, align 8, !dbg !365
  br label %merge112, !dbg !365

else111:                                          ; preds = %while.end
  br label %merge112, !dbg !365

merge112:                                         ; preds = %else111, %then110
  %ifval117 = phi i64 [ 1, %then110 ], [ 0, %else111 ], !dbg !365
  %result118 = load ptr, ptr %result, align 8, !dbg !366
  %v.i64119 = ptrtoint ptr %result118 to i64, !dbg !366
  %ret.ptr120 = inttoptr i64 %v.i64119 to ptr, !dbg !366
  ret ptr %ret.ptr120, !dbg !366
}

define ptr @fmt_format(ptr %0) !dbg !367 {
entry:
  %source = alloca ptr, align 8, !dbg !366
  store ptr %0, ptr %source, align 8, !dbg !366
  %source1 = load ptr, ptr %source, align 8, !dbg !387
  %v.i64 = ptrtoint ptr %source1 to i64, !dbg !387
  %call = call i64 @len(i64 %v.i64), !dbg !387
  %slen = alloca i64, align 8, !dbg !387
  store i64 %call, ptr %slen, align 8, !dbg !387
    #dbg_declare(ptr %slen, !369, !DIExpression(), !388)
  %call2 = call ptr @fmt_newline_str(), !dbg !389
  %r.nat = ptrtoint ptr %call2 to i64, !dbg !389
  %nl = alloca i64, align 8, !dbg !389
  store i64 %r.nat, ptr %nl, align 8, !dbg !389
    #dbg_declare(ptr %nl, !370, !DIExpression(), !390)
  %eq = icmp eq i64 %call, 0, !dbg !389
  %eq.i64 = zext i1 %eq to i64, !dbg !389
  %cond = trunc i64 %eq.i64 to i1, !dbg !389
  br i1 %cond, label %then, label %else, !dbg !389

then:                                             ; preds = %entry
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !391
  ret ptr %ret.ptr, !dbg !391

else:                                             ; preds = %entry
  br label %merge, !dbg !391

merge:                                            ; preds = %else
  %state = alloca ptr, align 8, !dbg !392
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !392
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !392
  store i64 0, ptr %field, align 8, !dbg !392
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !392
  store i64 0, ptr %field3, align 8, !dbg !392
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !392
  store i64 0, ptr %field4, align 8, !dbg !392
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !392
  store i64 0, ptr %field5, align 8, !dbg !392
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !392
  store i64 0, ptr %field6, align 8, !dbg !392
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !392
  store i64 0, ptr %field7, align 8, !dbg !392
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !392
  store i64 0, ptr %field8, align 8, !dbg !392
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !392
  store i64 -1, ptr %field9, align 8, !dbg !392
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !392
  store i64 %struct.i64, ptr %state, align 8, !dbg !392
    #dbg_declare(ptr %state, !371, !DIExpression(), !393)
  %indent_lvl = alloca i64, align 8, !dbg !394
  store i64 0, ptr %indent_lvl, align 8, !dbg !394
    #dbg_declare(ptr %indent_lvl, !372, !DIExpression(), !395)
  %output = alloca ptr, align 8, !dbg !396
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), ptr %output, align 8, !dbg !396
    #dbg_declare(ptr %output, !373, !DIExpression(), !397)
  %start = alloca i64, align 8, !dbg !398
  store i64 0, ptr %start, align 8, !dbg !398
    #dbg_declare(ptr %start, !374, !DIExpression(), !399)
  %first = alloca i64, align 8, !dbg !400
  store i64 1, ptr %first, align 8, !dbg !400
    #dbg_declare(ptr %first, !375, !DIExpression(), !401)
  %prev_blank = alloca i64, align 8, !dbg !402
  store i64 0, ptr %prev_blank, align 8, !dbg !402
    #dbg_declare(ptr %prev_blank, !376, !DIExpression(), !403)
  %i = alloca i64, align 8, !dbg !404
  store i64 0, ptr %i, align 8, !dbg !404
    #dbg_declare(ptr %i, !377, !DIExpression(), !405)
  br label %while.cond, !dbg !406

while.cond:                                       ; preds = %merge20, %merge
  %i10 = load i64, ptr %i, align 8, !dbg !406
  %lt = icmp slt i64 %i10, %call, !dbg !406
  %lt.i64 = zext i1 %lt to i64, !dbg !406
  %cond11 = trunc i64 %lt.i64 to i1, !dbg !406
  br i1 %cond11, label %while.body, label %while.end, !dbg !406

while.body:                                       ; preds = %while.cond
  %source12 = load ptr, ptr %source, align 8, !dbg !406
  %v.i6413 = ptrtoint ptr %source12 to i64, !dbg !406
  %i14 = load i64, ptr %i, align 8, !dbg !406
  %chr = call i64 @byte_at(i64 %v.i6413, i64 %i14), !dbg !406
  %eq15 = icmp eq i64 %chr, 10, !dbg !406
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !406
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !406
  br i1 %cond17, label %then18, label %else19, !dbg !406

while.end:                                        ; preds = %while.cond
  %start162 = load i64, ptr %start, align 8, !dbg !407
  %lt163 = icmp slt i64 %start162, %call, !dbg !407
  %lt.i64164 = zext i1 %lt163 to i64, !dbg !407
  %cond165 = trunc i64 %lt.i64164 to i1, !dbg !407
  br i1 %cond165, label %then166, label %else167, !dbg !407

then18:                                           ; preds = %while.body
  %source21 = load ptr, ptr %source, align 8, !dbg !408
  %v.i6422 = ptrtoint ptr %source21 to i64, !dbg !408
  %start23 = load i64, ptr %start, align 8, !dbg !408
  %i24 = load i64, ptr %i, align 8, !dbg !408
  %call25 = call ptr @slice(i64 %v.i6422, i64 %start23, i64 %i24), !dbg !408
  %r.nat26 = ptrtoint ptr %call25 to i64, !dbg !408
  %line = alloca i64, align 8, !dbg !408
  store i64 %r.nat26, ptr %line, align 8, !dbg !408
    #dbg_declare(ptr %line, !378, !DIExpression(), !409)
  %state27 = load ptr, ptr %state, align 8, !dbg !410
  %v.i6428 = ptrtoint ptr %state27 to i64, !dbg !410
  %a.ptr = inttoptr i64 %v.i6428 to ptr, !dbg !410
  %a.ptr29 = inttoptr i64 %r.nat26 to ptr, !dbg !410
  %call30 = call ptr @fmt_process_line(ptr %a.ptr, ptr %a.ptr29), !dbg !410
  %r.nat31 = ptrtoint ptr %call30 to i64, !dbg !410
  %content = alloca i64, align 8, !dbg !410
  store i64 %r.nat31, ptr %content, align 8, !dbg !410
    #dbg_declare(ptr %content, !379, !DIExpression(), !411)
  %streq = call i64 @str_eq(i64 %r.nat31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !410
  %cond32 = trunc i64 %streq to i1, !dbg !410
  br i1 %cond32, label %then33, label %else34, !dbg !410

else19:                                           ; preds = %while.body
  %i159 = load i64, ptr %i, align 8, !dbg !407
  %add160 = add i64 %i159, 1, !dbg !407
  store i64 %add160, ptr %i, align 8, !dbg !407
  br label %merge20, !dbg !407

merge20:                                          ; preds = %else19, %merge35
  %ifval161 = phi i64 [ %ifval158, %merge35 ], [ %add160, %else19 ], !dbg !407
  br label %while.cond, !dbg !407

then33:                                           ; preds = %then18
  %prev_blank36 = load i64, ptr %prev_blank, align 8, !dbg !410
  %not.cmp = icmp eq i64 %prev_blank36, 0, !dbg !410
  %not = zext i1 %not.cmp to i64, !dbg !410
  %cond37 = trunc i64 %not to i1, !dbg !410
  br i1 %cond37, label %then38, label %else39, !dbg !410

else34:                                           ; preds = %then18
  store i64 0, ptr %prev_blank, align 8, !dbg !412
  %state58 = load ptr, ptr %state, align 8, !dbg !412
  %v.i6459 = ptrtoint ptr %state58 to i64, !dbg !412
  %s.ptr = inttoptr i64 %v.i6459 to ptr, !dbg !412
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !412
  %in_triple_string = load i64, ptr %field60, align 8, !dbg !412
  %or.l = trunc i64 %in_triple_string to i1, !dbg !412
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !412

merge35:                                          ; preds = %merge68, %merge40
  %ifval158 = phi i64 [ %add57, %merge40 ], [ %ifval157, %merge68 ], !dbg !413
  br label %merge20, !dbg !413

then38:                                           ; preds = %then33
  store i64 1, ptr %prev_blank, align 8, !dbg !414
  %first41 = load i64, ptr %first, align 8, !dbg !414
  %not.cmp42 = icmp eq i64 %first41, 0, !dbg !414
  %not43 = zext i1 %not.cmp42 to i64, !dbg !414
  %cond44 = trunc i64 %not43 to i1, !dbg !414
  br i1 %cond44, label %then45, label %else46, !dbg !414

else39:                                           ; preds = %then33
  br label %merge40, !dbg !415

merge40:                                          ; preds = %else39, %merge47
  %ifval54 = phi i64 [ %ifval, %merge47 ], [ 0, %else39 ], !dbg !415
  %i55 = load i64, ptr %i, align 8, !dbg !416
  %add = add i64 %i55, 1, !dbg !416
  store i64 %add, ptr %start, align 8, !dbg !416
  %i56 = load i64, ptr %i, align 8, !dbg !417
  %add57 = add i64 %i56, 1, !dbg !417
  store i64 %add57, ptr %i, align 8, !dbg !417
  br label %merge35, !dbg !417

then45:                                           ; preds = %then38
  %output48 = load ptr, ptr %output, align 8, !dbg !415
  %v.i6449 = ptrtoint ptr %output48 to i64, !dbg !415
  %a.ptr50 = inttoptr i64 %v.i6449 to ptr, !dbg !415
  %a.ptr51 = inttoptr i64 %r.nat to ptr, !dbg !415
  %call52 = call ptr @scat(ptr %a.ptr50, ptr %a.ptr51), !dbg !415
  %r.nat53 = ptrtoint ptr %call52 to i64, !dbg !415
  store i64 %r.nat53, ptr %output, align 8, !dbg !415
  br label %merge47, !dbg !415

else46:                                           ; preds = %then38
  br label %merge47, !dbg !415

merge47:                                          ; preds = %else46, %then45
  %ifval = phi i64 [ %r.nat53, %then45 ], [ 0, %else46 ], !dbg !415
  br label %merge40, !dbg !415

or.rhs:                                           ; preds = %else34
  %state61 = load ptr, ptr %state, align 8, !dbg !412
  %v.i6462 = ptrtoint ptr %state61 to i64, !dbg !412
  %s.ptr63 = inttoptr i64 %v.i6462 to ptr, !dbg !412
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 1, !dbg !412
  %in_block_comment = load i64, ptr %field64, align 8, !dbg !412
  br label %or.merge, !dbg !412

or.merge:                                         ; preds = %or.rhs, %else34
  %or = phi i64 [ 1, %else34 ], [ %in_block_comment, %or.rhs ], !dbg !412
  %cond65 = trunc i64 %or to i1, !dbg !412
  br i1 %cond65, label %then66, label %else67, !dbg !412

then66:                                           ; preds = %or.merge
  %first69 = load i64, ptr %first, align 8, !dbg !412
  %cond70 = trunc i64 %first69 to i1, !dbg !412
  br i1 %cond70, label %then71, label %else72, !dbg !412

else67:                                           ; preds = %or.merge
  %a.ptr89 = inttoptr i64 %r.nat26 to ptr, !dbg !418
  %call90 = call i1 @line_closes_block(ptr %a.ptr89), !dbg !418
  %p.nat = zext i1 %call90 to i64, !dbg !418
  %cond91 = trunc i64 %p.nat to i1, !dbg !418
  br i1 %cond91, label %then92, label %else93, !dbg !418

merge68:                                          ; preds = %merge137, %merge73
  %ifval157 = phi i64 [ %add88, %merge73 ], [ %add156, %merge137 ], !dbg !413
  br label %merge35, !dbg !413

then71:                                           ; preds = %then66
  store i64 %r.nat31, ptr %output, align 8, !dbg !419
  store i64 0, ptr %first, align 8, !dbg !420
  br label %merge73, !dbg !420

else72:                                           ; preds = %then66
  %output74 = load ptr, ptr %output, align 8, !dbg !421
  %v.i6475 = ptrtoint ptr %output74 to i64, !dbg !421
  %a.ptr76 = inttoptr i64 %v.i6475 to ptr, !dbg !421
  %a.ptr77 = inttoptr i64 %r.nat to ptr, !dbg !421
  %call78 = call ptr @scat(ptr %a.ptr76, ptr %a.ptr77), !dbg !421
  %r.nat79 = ptrtoint ptr %call78 to i64, !dbg !421
  %a.ptr80 = inttoptr i64 %r.nat79 to ptr, !dbg !421
  %a.ptr81 = inttoptr i64 %r.nat31 to ptr, !dbg !421
  %call82 = call ptr @scat(ptr %a.ptr80, ptr %a.ptr81), !dbg !421
  %r.nat83 = ptrtoint ptr %call82 to i64, !dbg !421
  store i64 %r.nat83, ptr %output, align 8, !dbg !421
  br label %merge73, !dbg !421

merge73:                                          ; preds = %else72, %then71
  %ifval84 = phi i64 [ 0, %then71 ], [ %r.nat83, %else72 ], !dbg !421
  %i85 = load i64, ptr %i, align 8, !dbg !422
  %add86 = add i64 %i85, 1, !dbg !422
  store i64 %add86, ptr %start, align 8, !dbg !422
  %i87 = load i64, ptr %i, align 8, !dbg !418
  %add88 = add i64 %i87, 1, !dbg !418
  store i64 %add88, ptr %i, align 8, !dbg !418
  br label %merge68, !dbg !418

then92:                                           ; preds = %else67
  %indent_lvl95 = load i64, ptr %indent_lvl, align 8, !dbg !418
  %gt = icmp sgt i64 %indent_lvl95, 0, !dbg !418
  %gt.i64 = zext i1 %gt to i64, !dbg !418
  %cond96 = trunc i64 %gt.i64 to i1, !dbg !418
  br i1 %cond96, label %then97, label %else98, !dbg !418

else93:                                           ; preds = %else67
  br label %merge94, !dbg !423

merge94:                                          ; preds = %else93, %merge99
  %ifval102 = phi i64 [ %ifval101, %merge99 ], [ 0, %else93 ], !dbg !423
  %indent_lvl103 = load i64, ptr %indent_lvl, align 8, !dbg !424
  %cur_indent = alloca i64, align 8, !dbg !424
  store i64 %indent_lvl103, ptr %cur_indent, align 8, !dbg !424
    #dbg_declare(ptr %cur_indent, !380, !DIExpression(), !425)
  %a.ptr104 = inttoptr i64 %r.nat26 to ptr, !dbg !424
  %call105 = call i1 @line_opens_block(ptr %a.ptr104), !dbg !424
  %p.nat106 = zext i1 %call105 to i64, !dbg !424
  %cond107 = trunc i64 %p.nat106 to i1, !dbg !424
  br i1 %cond107, label %then108, label %else109, !dbg !424

then97:                                           ; preds = %then92
  %indent_lvl100 = load i64, ptr %indent_lvl, align 8, !dbg !423
  %sub = sub i64 %indent_lvl100, 1, !dbg !423
  store i64 %sub, ptr %indent_lvl, align 8, !dbg !423
  br label %merge99, !dbg !423

else98:                                           ; preds = %then92
  br label %merge99, !dbg !423

merge99:                                          ; preds = %else98, %then97
  %ifval101 = phi i64 [ %sub, %then97 ], [ 0, %else98 ], !dbg !423
  br label %merge94, !dbg !423

then108:                                          ; preds = %merge94
  %indent_lvl111 = load i64, ptr %indent_lvl, align 8, !dbg !426
  %add112 = add i64 %indent_lvl111, 1, !dbg !426
  store i64 %add112, ptr %indent_lvl, align 8, !dbg !426
  br label %merge110, !dbg !426

else109:                                          ; preds = %merge94
  br label %merge110, !dbg !426

merge110:                                         ; preds = %else109, %then108
  %ifval113 = phi i64 [ %add112, %then108 ], [ 0, %else109 ], !dbg !426
  %formatted = alloca ptr, align 8, !dbg !427
  store i64 %r.nat31, ptr %formatted, align 8, !dbg !427
    #dbg_declare(ptr %formatted, !381, !DIExpression(), !428)
  %gt114 = icmp sgt i64 %indent_lvl103, 0, !dbg !427
  %gt.i64115 = zext i1 %gt114 to i64, !dbg !427
  %cond116 = trunc i64 %gt.i64115 to i1, !dbg !427
  br i1 %cond116, label %then117, label %else118, !dbg !427

then117:                                          ; preds = %merge110
  %streq120 = call i64 @str_eq(i64 %r.nat31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !427
  %strne.cmp = icmp eq i64 %streq120, 0, !dbg !427
  %strne = zext i1 %strne.cmp to i64, !dbg !427
  %cond121 = trunc i64 %strne to i1, !dbg !427
  br i1 %cond121, label %then122, label %else123, !dbg !427

else118:                                          ; preds = %merge110
  br label %merge119, !dbg !429

merge119:                                         ; preds = %else118, %merge124
  %ifval132 = phi i64 [ %ifval131, %merge124 ], [ 0, %else118 ], !dbg !429
  %first133 = load i64, ptr %first, align 8, !dbg !429
  %cond134 = trunc i64 %first133 to i1, !dbg !429
  br i1 %cond134, label %then135, label %else136, !dbg !429

then122:                                          ; preds = %then117
  %call125 = call ptr @build_indent(i64 %indent_lvl103, i64 4), !dbg !430
  %r.nat126 = ptrtoint ptr %call125 to i64, !dbg !430
  %indent = alloca i64, align 8, !dbg !430
  store i64 %r.nat126, ptr %indent, align 8, !dbg !430
    #dbg_declare(ptr %indent, !382, !DIExpression(), !431)
  %a.ptr127 = inttoptr i64 %r.nat126 to ptr, !dbg !429
  %a.ptr128 = inttoptr i64 %r.nat31 to ptr, !dbg !429
  %call129 = call ptr @scat(ptr %a.ptr127, ptr %a.ptr128), !dbg !429
  %r.nat130 = ptrtoint ptr %call129 to i64, !dbg !429
  store i64 %r.nat130, ptr %formatted, align 8, !dbg !429
  br label %merge124, !dbg !429

else123:                                          ; preds = %then117
  br label %merge124, !dbg !429

merge124:                                         ; preds = %else123, %then122
  %ifval131 = phi i64 [ %r.nat130, %then122 ], [ 0, %else123 ], !dbg !429
  br label %merge119, !dbg !429

then135:                                          ; preds = %merge119
  %formatted138 = load ptr, ptr %formatted, align 8, !dbg !432
  %v.i64139 = ptrtoint ptr %formatted138 to i64, !dbg !432
  store i64 %v.i64139, ptr %output, align 8, !dbg !432
  store i64 0, ptr %first, align 8, !dbg !433
  br label %merge137, !dbg !433

else136:                                          ; preds = %merge119
  %output140 = load ptr, ptr %output, align 8, !dbg !434
  %v.i64141 = ptrtoint ptr %output140 to i64, !dbg !434
  %a.ptr142 = inttoptr i64 %v.i64141 to ptr, !dbg !434
  %a.ptr143 = inttoptr i64 %r.nat to ptr, !dbg !434
  %call144 = call ptr @scat(ptr %a.ptr142, ptr %a.ptr143), !dbg !434
  %r.nat145 = ptrtoint ptr %call144 to i64, !dbg !434
  %formatted146 = load ptr, ptr %formatted, align 8, !dbg !434
  %v.i64147 = ptrtoint ptr %formatted146 to i64, !dbg !434
  %a.ptr148 = inttoptr i64 %r.nat145 to ptr, !dbg !434
  %a.ptr149 = inttoptr i64 %v.i64147 to ptr, !dbg !434
  %call150 = call ptr @scat(ptr %a.ptr148, ptr %a.ptr149), !dbg !434
  %r.nat151 = ptrtoint ptr %call150 to i64, !dbg !434
  store i64 %r.nat151, ptr %output, align 8, !dbg !434
  br label %merge137, !dbg !434

merge137:                                         ; preds = %else136, %then135
  %ifval152 = phi i64 [ 0, %then135 ], [ %r.nat151, %else136 ], !dbg !434
  %i153 = load i64, ptr %i, align 8, !dbg !435
  %add154 = add i64 %i153, 1, !dbg !435
  store i64 %add154, ptr %start, align 8, !dbg !435
  %i155 = load i64, ptr %i, align 8, !dbg !413
  %add156 = add i64 %i155, 1, !dbg !413
  store i64 %add156, ptr %i, align 8, !dbg !413
  br label %merge68, !dbg !413

then166:                                          ; preds = %while.end
  %source169 = load ptr, ptr %source, align 8, !dbg !436
  %v.i64170 = ptrtoint ptr %source169 to i64, !dbg !436
  %start171 = load i64, ptr %start, align 8, !dbg !436
  %call172 = call ptr @slice(i64 %v.i64170, i64 %start171, i64 %call), !dbg !436
  %r.nat173 = ptrtoint ptr %call172 to i64, !dbg !436
  %line174 = alloca i64, align 8, !dbg !436
  store i64 %r.nat173, ptr %line174, align 8, !dbg !436
    #dbg_declare(ptr %line174, !383, !DIExpression(), !437)
  %state175 = load ptr, ptr %state, align 8, !dbg !438
  %v.i64176 = ptrtoint ptr %state175 to i64, !dbg !438
  %a.ptr177 = inttoptr i64 %v.i64176 to ptr, !dbg !438
  %a.ptr178 = inttoptr i64 %r.nat173 to ptr, !dbg !438
  %call179 = call ptr @fmt_process_line(ptr %a.ptr177, ptr %a.ptr178), !dbg !438
  %r.nat180 = ptrtoint ptr %call179 to i64, !dbg !438
  %content181 = alloca i64, align 8, !dbg !438
  store i64 %r.nat180, ptr %content181, align 8, !dbg !438
    #dbg_declare(ptr %content181, !384, !DIExpression(), !439)
  %streq182 = call i64 @str_eq(i64 %r.nat180, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !438
  %strne.cmp183 = icmp eq i64 %streq182, 0, !dbg !438
  %strne184 = zext i1 %strne.cmp183 to i64, !dbg !438
  %cond185 = trunc i64 %strne184 to i1, !dbg !438
  br i1 %cond185, label %then186, label %else187, !dbg !438

else167:                                          ; preds = %while.end
  br label %merge168, !dbg !440

merge168:                                         ; preds = %else167, %merge188
  %ifval280 = phi i64 [ %ifval279, %merge188 ], [ 0, %else167 ], !dbg !440
  %output281 = load ptr, ptr %output, align 8, !dbg !440
  %v.i64282 = ptrtoint ptr %output281 to i64, !dbg !440
  %call283 = call i64 @len(i64 %v.i64282), !dbg !440
  %eq284 = icmp eq i64 %call283, 0, !dbg !440
  %eq.i64285 = zext i1 %eq284 to i64, !dbg !440
  %cond286 = trunc i64 %eq.i64285 to i1, !dbg !440
  br i1 %cond286, label %then287, label %else288, !dbg !440

then186:                                          ; preds = %then166
  %state189 = load ptr, ptr %state, align 8, !dbg !438
  %v.i64190 = ptrtoint ptr %state189 to i64, !dbg !438
  %s.ptr191 = inttoptr i64 %v.i64190 to ptr, !dbg !438
  %field192 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr191, i32 0, i32 5, !dbg !438
  %in_triple_string193 = load i64, ptr %field192, align 8, !dbg !438
  %or.l194 = trunc i64 %in_triple_string193 to i1, !dbg !438
  br i1 %or.l194, label %or.merge196, label %or.rhs195, !dbg !438

else187:                                          ; preds = %then166
  br label %merge188, !dbg !440

merge188:                                         ; preds = %else187, %merge206
  %ifval279 = phi i64 [ %ifval278, %merge206 ], [ 0, %else187 ], !dbg !440
  br label %merge168, !dbg !440

or.rhs195:                                        ; preds = %then186
  %state197 = load ptr, ptr %state, align 8, !dbg !438
  %v.i64198 = ptrtoint ptr %state197 to i64, !dbg !438
  %s.ptr199 = inttoptr i64 %v.i64198 to ptr, !dbg !438
  %field200 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr199, i32 0, i32 1, !dbg !438
  %in_block_comment201 = load i64, ptr %field200, align 8, !dbg !438
  br label %or.merge196, !dbg !438

or.merge196:                                      ; preds = %or.rhs195, %then186
  %or202 = phi i64 [ 1, %then186 ], [ %in_block_comment201, %or.rhs195 ], !dbg !438
  %cond203 = trunc i64 %or202 to i1, !dbg !438
  br i1 %cond203, label %then204, label %else205, !dbg !438

then204:                                          ; preds = %or.merge196
  %first207 = load i64, ptr %first, align 8, !dbg !438
  %cond208 = trunc i64 %first207 to i1, !dbg !438
  br i1 %cond208, label %then209, label %else210, !dbg !438

else205:                                          ; preds = %or.merge196
  %a.ptr223 = inttoptr i64 %r.nat173 to ptr, !dbg !441
  %call224 = call i1 @line_closes_block(ptr %a.ptr223), !dbg !441
  %p.nat225 = zext i1 %call224 to i64, !dbg !441
  %cond226 = trunc i64 %p.nat225 to i1, !dbg !441
  br i1 %cond226, label %then227, label %else228, !dbg !441

merge206:                                         ; preds = %merge262, %merge211
  %ifval278 = phi i64 [ %ifval222, %merge211 ], [ %ifval277, %merge262 ], !dbg !440
  br label %merge188, !dbg !440

then209:                                          ; preds = %then204
  store i64 %r.nat180, ptr %output, align 8, !dbg !442
  br label %merge211, !dbg !442

else210:                                          ; preds = %then204
  %output212 = load ptr, ptr %output, align 8, !dbg !441
  %v.i64213 = ptrtoint ptr %output212 to i64, !dbg !441
  %a.ptr214 = inttoptr i64 %v.i64213 to ptr, !dbg !441
  %a.ptr215 = inttoptr i64 %r.nat to ptr, !dbg !441
  %call216 = call ptr @scat(ptr %a.ptr214, ptr %a.ptr215), !dbg !441
  %r.nat217 = ptrtoint ptr %call216 to i64, !dbg !441
  %a.ptr218 = inttoptr i64 %r.nat217 to ptr, !dbg !441
  %a.ptr219 = inttoptr i64 %r.nat180 to ptr, !dbg !441
  %call220 = call ptr @scat(ptr %a.ptr218, ptr %a.ptr219), !dbg !441
  %r.nat221 = ptrtoint ptr %call220 to i64, !dbg !441
  store i64 %r.nat221, ptr %output, align 8, !dbg !441
  br label %merge211, !dbg !441

merge211:                                         ; preds = %else210, %then209
  %ifval222 = phi i64 [ %r.nat180, %then209 ], [ %r.nat221, %else210 ], !dbg !441
  br label %merge206, !dbg !441

then227:                                          ; preds = %else205
  %indent_lvl230 = load i64, ptr %indent_lvl, align 8, !dbg !441
  %gt231 = icmp sgt i64 %indent_lvl230, 0, !dbg !441
  %gt.i64232 = zext i1 %gt231 to i64, !dbg !441
  %cond233 = trunc i64 %gt.i64232 to i1, !dbg !441
  br i1 %cond233, label %then234, label %else235, !dbg !441

else228:                                          ; preds = %else205
  br label %merge229, !dbg !443

merge229:                                         ; preds = %else228, %merge236
  %ifval240 = phi i64 [ %ifval239, %merge236 ], [ 0, %else228 ], !dbg !443
  %formatted241 = alloca ptr, align 8, !dbg !444
  store i64 %r.nat180, ptr %formatted241, align 8, !dbg !444
    #dbg_declare(ptr %formatted241, !385, !DIExpression(), !445)
  %indent_lvl242 = load i64, ptr %indent_lvl, align 8, !dbg !444
  %gt243 = icmp sgt i64 %indent_lvl242, 0, !dbg !444
  %gt.i64244 = zext i1 %gt243 to i64, !dbg !444
  %cond245 = trunc i64 %gt.i64244 to i1, !dbg !444
  br i1 %cond245, label %then246, label %else247, !dbg !444

then234:                                          ; preds = %then227
  %indent_lvl237 = load i64, ptr %indent_lvl, align 8, !dbg !443
  %sub238 = sub i64 %indent_lvl237, 1, !dbg !443
  store i64 %sub238, ptr %indent_lvl, align 8, !dbg !443
  br label %merge236, !dbg !443

else235:                                          ; preds = %then227
  br label %merge236, !dbg !443

merge236:                                         ; preds = %else235, %then234
  %ifval239 = phi i64 [ %sub238, %then234 ], [ 0, %else235 ], !dbg !443
  br label %merge229, !dbg !443

then246:                                          ; preds = %merge229
  %indent_lvl249 = load i64, ptr %indent_lvl, align 8, !dbg !446
  %call250 = call ptr @build_indent(i64 %indent_lvl249, i64 4), !dbg !446
  %r.nat251 = ptrtoint ptr %call250 to i64, !dbg !446
  %indent252 = alloca i64, align 8, !dbg !446
  store i64 %r.nat251, ptr %indent252, align 8, !dbg !446
    #dbg_declare(ptr %indent252, !386, !DIExpression(), !447)
  %a.ptr253 = inttoptr i64 %r.nat251 to ptr, !dbg !448
  %a.ptr254 = inttoptr i64 %r.nat180 to ptr, !dbg !448
  %call255 = call ptr @scat(ptr %a.ptr253, ptr %a.ptr254), !dbg !448
  %r.nat256 = ptrtoint ptr %call255 to i64, !dbg !448
  store i64 %r.nat256, ptr %formatted241, align 8, !dbg !448
  br label %merge248, !dbg !448

else247:                                          ; preds = %merge229
  br label %merge248, !dbg !448

merge248:                                         ; preds = %else247, %then246
  %ifval257 = phi i64 [ %r.nat256, %then246 ], [ 0, %else247 ], !dbg !448
  %first258 = load i64, ptr %first, align 8, !dbg !448
  %cond259 = trunc i64 %first258 to i1, !dbg !448
  br i1 %cond259, label %then260, label %else261, !dbg !448

then260:                                          ; preds = %merge248
  %formatted263 = load ptr, ptr %formatted241, align 8, !dbg !449
  %v.i64264 = ptrtoint ptr %formatted263 to i64, !dbg !449
  store i64 %v.i64264, ptr %output, align 8, !dbg !449
  br label %merge262, !dbg !449

else261:                                          ; preds = %merge248
  %output265 = load ptr, ptr %output, align 8, !dbg !440
  %v.i64266 = ptrtoint ptr %output265 to i64, !dbg !440
  %a.ptr267 = inttoptr i64 %v.i64266 to ptr, !dbg !440
  %a.ptr268 = inttoptr i64 %r.nat to ptr, !dbg !440
  %call269 = call ptr @scat(ptr %a.ptr267, ptr %a.ptr268), !dbg !440
  %r.nat270 = ptrtoint ptr %call269 to i64, !dbg !440
  %formatted271 = load ptr, ptr %formatted241, align 8, !dbg !440
  %v.i64272 = ptrtoint ptr %formatted271 to i64, !dbg !440
  %a.ptr273 = inttoptr i64 %r.nat270 to ptr, !dbg !440
  %a.ptr274 = inttoptr i64 %v.i64272 to ptr, !dbg !440
  %call275 = call ptr @scat(ptr %a.ptr273, ptr %a.ptr274), !dbg !440
  %r.nat276 = ptrtoint ptr %call275 to i64, !dbg !440
  store i64 %r.nat276, ptr %output, align 8, !dbg !440
  br label %merge262, !dbg !440

merge262:                                         ; preds = %else261, %then260
  %ifval277 = phi i64 [ %v.i64264, %then260 ], [ %r.nat276, %else261 ], !dbg !440
  br label %merge206, !dbg !440

then287:                                          ; preds = %merge168
  %ret.ptr290 = inttoptr i64 %r.nat to ptr, !dbg !450
  ret ptr %ret.ptr290, !dbg !450

else288:                                          ; preds = %merge168
  br label %merge289, !dbg !450

merge289:                                         ; preds = %else288
  %output291 = load ptr, ptr %output, align 8, !dbg !450
  %v.i64292 = ptrtoint ptr %output291 to i64, !dbg !450
  %output293 = load ptr, ptr %output, align 8, !dbg !450
  %v.i64294 = ptrtoint ptr %output293 to i64, !dbg !450
  %call295 = call i64 @len(i64 %v.i64294), !dbg !450
  %sub296 = sub i64 %call295, 1, !dbg !450
  %chr297 = call i64 @byte_at(i64 %v.i64292, i64 %sub296), !dbg !450
  %ne = icmp ne i64 %chr297, 10, !dbg !450
  %ne.i64 = zext i1 %ne to i64, !dbg !450
  %cond298 = trunc i64 %ne.i64 to i1, !dbg !450
  br i1 %cond298, label %then299, label %else300, !dbg !450

then299:                                          ; preds = %merge289
  %output302 = load ptr, ptr %output, align 8, !dbg !451
  %v.i64303 = ptrtoint ptr %output302 to i64, !dbg !451
  %a.ptr304 = inttoptr i64 %v.i64303 to ptr, !dbg !451
  %a.ptr305 = inttoptr i64 %r.nat to ptr, !dbg !451
  %call306 = call ptr @scat(ptr %a.ptr304, ptr %a.ptr305), !dbg !451
  %r.nat307 = ptrtoint ptr %call306 to i64, !dbg !451
  store i64 %r.nat307, ptr %output, align 8, !dbg !451
  br label %merge301, !dbg !451

else300:                                          ; preds = %merge289
  br label %merge301, !dbg !451

merge301:                                         ; preds = %else300, %then299
  %ifval308 = phi i64 [ %r.nat307, %then299 ], [ 0, %else300 ], !dbg !451
  %output309 = load ptr, ptr %output, align 8, !dbg !452
  %v.i64310 = ptrtoint ptr %output309 to i64, !dbg !452
  %ret.ptr311 = inttoptr i64 %v.i64310 to ptr, !dbg !452
  ret ptr %ret.ptr311, !dbg !452
}

define internal ptr @fmt_process_line(ptr %0, ptr %1) !dbg !453 {
entry:
  %state = alloca ptr, align 8, !dbg !452
  store ptr %0, ptr %state, align 8, !dbg !452
  %line = alloca ptr, align 8, !dbg !452
  store ptr %1, ptr %line, align 8, !dbg !452
  %state1 = load ptr, ptr %state, align 8, !dbg !452
  %v.i64 = ptrtoint ptr %state1 to i64, !dbg !452
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !452
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !452
  %in_triple_string = load i64, ptr %field, align 8, !dbg !452
  %or.l = trunc i64 %in_triple_string to i1, !dbg !452
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !452

or.rhs:                                           ; preds = %entry
  %state2 = load ptr, ptr %state, align 8, !dbg !452
  %v.i643 = ptrtoint ptr %state2 to i64, !dbg !452
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !452
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !452
  %in_block_comment = load i64, ptr %field5, align 8, !dbg !452
  br label %or.merge, !dbg !452

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %in_block_comment, %or.rhs ], !dbg !452
  %cond = trunc i64 %or to i1, !dbg !452
  br i1 %cond, label %then, label %else, !dbg !452

then:                                             ; preds = %or.merge
  %state6 = load ptr, ptr %state, align 8, !dbg !452
  %v.i647 = ptrtoint ptr %state6 to i64, !dbg !452
  %line8 = load ptr, ptr %line, align 8, !dbg !452
  %v.i649 = ptrtoint ptr %line8 to i64, !dbg !452
  %a.ptr = inttoptr i64 %v.i647 to ptr, !dbg !452
  %a.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !452
  call void @detect_string_state(ptr %a.ptr, ptr %a.ptr10), !dbg !452
  %state11 = load ptr, ptr %state, align 8, !dbg !452
  %v.i6412 = ptrtoint ptr %state11 to i64, !dbg !452
  %line13 = load ptr, ptr %line, align 8, !dbg !452
  %v.i6414 = ptrtoint ptr %line13 to i64, !dbg !452
  %a.ptr15 = inttoptr i64 %v.i6412 to ptr, !dbg !452
  %a.ptr16 = inttoptr i64 %v.i6414 to ptr, !dbg !452
  call void @detect_comment_state(ptr %a.ptr15, ptr %a.ptr16), !dbg !452
  %state17 = load ptr, ptr %state, align 8, !dbg !454
  %v.i6418 = ptrtoint ptr %state17 to i64, !dbg !454
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !454
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 6, !dbg !454
  store i64 0, ptr %field20, align 8, !dbg !454
  %line21 = load ptr, ptr %line, align 8, !dbg !455
  %v.i6422 = ptrtoint ptr %line21 to i64, !dbg !455
  %ret.ptr = inttoptr i64 %v.i6422 to ptr, !dbg !455
  ret ptr %ret.ptr, !dbg !455

else:                                             ; preds = %or.merge
  br label %merge, !dbg !455

merge:                                            ; preds = %else
  %line23 = load ptr, ptr %line, align 8, !dbg !455
  %v.i6424 = ptrtoint ptr %line23 to i64, !dbg !455
  %a.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !455
  %call = call i1 @is_all_ws(ptr %a.ptr25), !dbg !455
  %p.nat = zext i1 %call to i64, !dbg !455
  %cond26 = trunc i64 %p.nat to i1, !dbg !455
  br i1 %cond26, label %then27, label %else28, !dbg !455

then27:                                           ; preds = %merge
  %state30 = load ptr, ptr %state, align 8, !dbg !455
  %v.i6431 = ptrtoint ptr %state30 to i64, !dbg !455
  %s.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !455
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 6, !dbg !455
  %prev_was_blank = load i64, ptr %field33, align 8, !dbg !455
  %cond34 = trunc i64 %prev_was_blank to i1, !dbg !455
  br i1 %cond34, label %then35, label %else36, !dbg !455

else28:                                           ; preds = %merge
  br label %merge29, !dbg !456

merge29:                                          ; preds = %else28
  %state42 = load ptr, ptr %state, align 8, !dbg !457
  %v.i6443 = ptrtoint ptr %state42 to i64, !dbg !457
  %s.ptr44 = inttoptr i64 %v.i6443 to ptr, !dbg !457
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 6, !dbg !457
  store i64 0, ptr %field45, align 8, !dbg !457
  %state46 = load ptr, ptr %state, align 8, !dbg !457
  %v.i6447 = ptrtoint ptr %state46 to i64, !dbg !457
  %line48 = load ptr, ptr %line, align 8, !dbg !457
  %v.i6449 = ptrtoint ptr %line48 to i64, !dbg !457
  %a.ptr50 = inttoptr i64 %v.i6447 to ptr, !dbg !457
  %a.ptr51 = inttoptr i64 %v.i6449 to ptr, !dbg !457
  call void @detect_string_state(ptr %a.ptr50, ptr %a.ptr51), !dbg !457
  %state52 = load ptr, ptr %state, align 8, !dbg !457
  %v.i6453 = ptrtoint ptr %state52 to i64, !dbg !457
  %line54 = load ptr, ptr %line, align 8, !dbg !457
  %v.i6455 = ptrtoint ptr %line54 to i64, !dbg !457
  %a.ptr56 = inttoptr i64 %v.i6453 to ptr, !dbg !457
  %a.ptr57 = inttoptr i64 %v.i6455 to ptr, !dbg !457
  call void @detect_comment_state(ptr %a.ptr56, ptr %a.ptr57), !dbg !457
  %line58 = load ptr, ptr %line, align 8, !dbg !458
  %v.i6459 = ptrtoint ptr %line58 to i64, !dbg !458
  %a.ptr60 = inttoptr i64 %v.i6459 to ptr, !dbg !458
  %call61 = call ptr @strip_leading(ptr %a.ptr60), !dbg !458
  %r.nat = ptrtoint ptr %call61 to i64, !dbg !458
  %ret.ptr62 = inttoptr i64 %r.nat to ptr, !dbg !458
  ret ptr %ret.ptr62, !dbg !458

then35:                                           ; preds = %then27
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr), !dbg !459

else36:                                           ; preds = %then27
  br label %merge37, !dbg !459

merge37:                                          ; preds = %else36
  %state38 = load ptr, ptr %state, align 8, !dbg !460
  %v.i6439 = ptrtoint ptr %state38 to i64, !dbg !460
  %s.ptr40 = inttoptr i64 %v.i6439 to ptr, !dbg !460
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 6, !dbg !460
  store i64 1, ptr %field41, align 8, !dbg !460
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr), !dbg !456
}

define i1 @fmt_changed(ptr %0, ptr %1) !dbg !461 {
entry:
  %original = alloca ptr, align 8, !dbg !458
  store ptr %0, ptr %original, align 8, !dbg !458
  %formatted = alloca ptr, align 8, !dbg !458
  store ptr %1, ptr %formatted, align 8, !dbg !458
  %original1 = load ptr, ptr %original, align 8, !dbg !458
  %v.i64 = ptrtoint ptr %original1 to i64, !dbg !458
  %call = call i64 @len(i64 %v.i64), !dbg !458
  %formatted2 = load ptr, ptr %formatted, align 8, !dbg !458
  %v.i643 = ptrtoint ptr %formatted2 to i64, !dbg !458
  %call4 = call i64 @len(i64 %v.i643), !dbg !458
  %ne = icmp ne i64 %call, %call4, !dbg !458
  %ne.i64 = zext i1 %ne to i64, !dbg !458
  %cond = trunc i64 %ne.i64 to i1, !dbg !458
  br i1 %cond, label %then, label %else, !dbg !458

then:                                             ; preds = %entry
  ret i1 true, !dbg !462

else:                                             ; preds = %entry
  br label %merge, !dbg !462

merge:                                            ; preds = %else
  %original5 = load ptr, ptr %original, align 8, !dbg !463
  %v.i646 = ptrtoint ptr %original5 to i64, !dbg !463
  %formatted7 = load ptr, ptr %formatted, align 8, !dbg !463
  %v.i648 = ptrtoint ptr %formatted7 to i64, !dbg !463
  %streq = call i64 @str_eq(i64 %v.i646, i64 %v.i648), !dbg !463
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !463
  %strne = zext i1 %strne.cmp to i64, !dbg !463
  %r.i1 = trunc i64 %strne to i1, !dbg !463
  ret i1 %r.i1, !dbg !463
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/fmt/formatter.vl", directory: ".")
!2 = distinct !DISubprogram(name: "scat", linkageName: "scat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 8, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "skip_ws", linkageName: "skip_ws", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8}
!8 = !DILocalVariable(name: "i", scope: !6, file: !1, line: 12, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocation(line: 12, column: 5, scope: !6)
!11 = !DILocation(line: 12, scope: !6)
!12 = !DILocation(line: 13, column: 5, scope: !6)
!13 = !DILocation(line: 17, column: 5, scope: !6)
!14 = !DILocation(line: 14, column: 45, scope: !6)
!15 = !DILocation(line: 15, column: 11, scope: !6)
!16 = distinct !DISubprogram(name: "last_nonws", linkageName: "last_nonws", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !17)
!17 = !{!18, !19}
!18 = !DILocalVariable(name: "end", scope: !16, file: !1, line: 21, type: !9)
!19 = !DILocalVariable(name: "b", scope: !16, file: !1, line: 23, type: !9)
!20 = !DILocation(line: 21, column: 5, scope: !16)
!21 = !DILocation(line: 21, scope: !16)
!22 = !DILocation(line: 22, column: 5, scope: !16)
!23 = !DILocation(line: 23, column: 9, scope: !16)
!24 = !DILocation(line: 23, scope: !16)
!25 = !DILocation(line: 27, column: 5, scope: !16)
!26 = !DILocation(line: 24, column: 45, scope: !16)
!27 = !DILocation(line: 25, column: 13, scope: !16)
!28 = distinct !DISubprogram(name: "is_all_ws", linkageName: "is_all_ws", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !29)
!29 = !{!30}
!30 = !DILocalVariable(name: "b", scope: !28, file: !1, line: 32, type: !9)
!31 = !DILocation(line: 31, column: 5, scope: !28)
!32 = !DILocation(line: 32, column: 9, scope: !28)
!33 = !DILocation(line: 32, scope: !28)
!34 = !DILocation(line: 33, column: 57, scope: !28)
!35 = !DILocation(line: 35, column: 5, scope: !28)
!36 = distinct !DISubprogram(name: "new_formatter_state", linkageName: "new_formatter_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = !DILocation(line: 63, column: 5, scope: !36)
!38 = distinct !DISubprogram(name: "new_format_result", linkageName: "new_format_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = !DILocation(line: 76, column: 5, scope: !38)
!40 = distinct !DISubprogram(name: "build_indent", linkageName: "build_indent", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !41)
!41 = !{!42}
!42 = !DILocalVariable(name: "total", scope: !40, file: !1, line: 88, type: !9)
!43 = !DILocation(line: 88, column: 5, scope: !40)
!44 = !DILocation(line: 88, scope: !40)
!45 = !DILocation(line: 89, column: 21, scope: !40)
!46 = !DILocation(line: 90, column: 21, scope: !40)
!47 = !DILocation(line: 91, column: 21, scope: !40)
!48 = !DILocation(line: 92, column: 21, scope: !40)
!49 = !DILocation(line: 93, column: 21, scope: !40)
!50 = !DILocation(line: 94, column: 21, scope: !40)
!51 = !DILocation(line: 95, column: 21, scope: !40)
!52 = !DILocation(line: 96, column: 21, scope: !40)
!53 = !DILocation(line: 97, column: 21, scope: !40)
!54 = !DILocation(line: 98, column: 21, scope: !40)
!55 = !DILocation(line: 99, column: 22, scope: !40)
!56 = !DILocation(line: 100, column: 22, scope: !40)
!57 = !DILocation(line: 101, column: 22, scope: !40)
!58 = !DILocation(line: 102, column: 22, scope: !40)
!59 = !DILocation(line: 103, column: 22, scope: !40)
!60 = !DILocation(line: 104, column: 22, scope: !40)
!61 = !DILocation(line: 105, column: 22, scope: !40)
!62 = !DILocation(line: 106, column: 22, scope: !40)
!63 = !DILocation(line: 107, column: 22, scope: !40)
!64 = !DILocation(line: 108, column: 22, scope: !40)
!65 = !DILocation(line: 109, column: 22, scope: !40)
!66 = !DILocation(line: 110, column: 22, scope: !40)
!67 = !DILocation(line: 111, column: 22, scope: !40)
!68 = !DILocation(line: 112, column: 22, scope: !40)
!69 = !DILocation(line: 113, column: 22, scope: !40)
!70 = !DILocation(line: 114, column: 22, scope: !40)
!71 = !DILocation(line: 115, column: 22, scope: !40)
!72 = !DILocation(line: 116, column: 22, scope: !40)
!73 = !DILocation(line: 117, column: 22, scope: !40)
!74 = !DILocation(line: 118, column: 22, scope: !40)
!75 = !DILocation(line: 119, column: 22, scope: !40)
!76 = !DILocation(line: 120, column: 22, scope: !40)
!77 = !DILocation(line: 121, column: 22, scope: !40)
!78 = !DILocation(line: 122, column: 22, scope: !40)
!79 = !DILocation(line: 123, column: 22, scope: !40)
!80 = !DILocation(line: 124, column: 22, scope: !40)
!81 = !DILocation(line: 125, column: 22, scope: !40)
!82 = !DILocation(line: 126, column: 22, scope: !40)
!83 = !DILocation(line: 127, column: 22, scope: !40)
!84 = !DILocation(line: 128, column: 22, scope: !40)
!85 = !DILocation(line: 129, column: 22, scope: !40)
!86 = !DILocation(line: 131, column: 5, scope: !40)
!87 = distinct !DISubprogram(name: "trim_trailing", linkageName: "trim_trailing", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !88)
!88 = !{!89}
!89 = !DILocalVariable(name: "end", scope: !87, file: !1, line: 135, type: !9)
!90 = !DILocation(line: 135, column: 5, scope: !87)
!91 = !DILocation(line: 135, scope: !87)
!92 = !DILocation(line: 136, column: 19, scope: !87)
!93 = !DILocation(line: 137, column: 28, scope: !87)
!94 = !DILocation(line: 138, column: 5, scope: !87)
!95 = distinct !DISubprogram(name: "line_opens_block", linkageName: "line_opens_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !96)
!96 = !{!97, !98, !99, !100, !101, !102}
!97 = !DILocalVariable(name: "eff", scope: !95, file: !1, line: 142, type: !9)
!98 = !DILocalVariable(name: "j", scope: !95, file: !1, line: 143, type: !9)
!99 = !DILocalVariable(name: "qs", scope: !95, file: !1, line: 144, type: !9)
!100 = !DILocalVariable(name: "c", scope: !95, file: !1, line: 146, type: !9)
!101 = !DILocalVariable(name: "end", scope: !95, file: !1, line: 153, type: !9)
!102 = !DILocalVariable(name: "b", scope: !95, file: !1, line: 155, type: !9)
!103 = !DILocation(line: 142, column: 5, scope: !95)
!104 = !DILocation(line: 142, scope: !95)
!105 = !DILocation(line: 143, column: 5, scope: !95)
!106 = !DILocation(line: 143, scope: !95)
!107 = !DILocation(line: 144, column: 5, scope: !95)
!108 = !DILocation(line: 144, scope: !95)
!109 = !DILocation(line: 145, column: 5, scope: !95)
!110 = !DILocation(line: 146, column: 9, scope: !95)
!111 = !DILocation(line: 146, scope: !95)
!112 = !DILocation(line: 153, column: 5, scope: !95)
!113 = !DILocation(line: 153, scope: !95)
!114 = !DILocation(line: 147, column: 31, scope: !95)
!115 = !DILocation(line: 150, column: 64, scope: !95)
!116 = !DILocation(line: 151, column: 11, scope: !95)
!117 = !DILocation(line: 148, column: 37, scope: !95)
!118 = !DILocation(line: 149, column: 41, scope: !95)
!119 = !DILocation(line: 154, column: 19, scope: !95)
!120 = !DILocation(line: 155, column: 5, scope: !95)
!121 = !DILocation(line: 155, scope: !95)
!122 = !DILocation(line: 156, column: 30, scope: !95)
!123 = !DILocation(line: 157, column: 5, scope: !95)
!124 = distinct !DISubprogram(name: "line_closes_block", linkageName: "line_closes_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !125)
!125 = !{!126, !127}
!126 = !DILocalVariable(name: "s", scope: !124, file: !1, line: 161, type: !9)
!127 = !DILocalVariable(name: "b", scope: !124, file: !1, line: 163, type: !9)
!128 = !DILocation(line: 161, column: 5, scope: !124)
!129 = !DILocation(line: 161, scope: !124)
!130 = !DILocation(line: 162, column: 26, scope: !124)
!131 = !DILocation(line: 163, column: 5, scope: !124)
!132 = !DILocation(line: 163, scope: !124)
!133 = !DILocation(line: 164, column: 30, scope: !124)
!134 = !DILocation(line: 165, column: 5, scope: !124)
!135 = distinct !DISubprogram(name: "strip_leading", linkageName: "strip_leading", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !136)
!136 = !{!137}
!137 = !DILocalVariable(name: "s", scope: !135, file: !1, line: 169, type: !9)
!138 = !DILocation(line: 169, column: 5, scope: !135)
!139 = !DILocation(line: 169, scope: !135)
!140 = !DILocation(line: 170, column: 26, scope: !135)
!141 = !DILocation(line: 171, column: 5, scope: !135)
!142 = distinct !DISubprogram(name: "split_lines", linkageName: "split_lines", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !143)
!143 = !{!144, !145, !146}
!144 = !DILocalVariable(name: "lines", scope: !142, file: !1, line: 175, type: !9)
!145 = !DILocalVariable(name: "start", scope: !142, file: !1, line: 176, type: !9)
!146 = !DILocalVariable(name: "i", scope: !142, file: !1, line: 177, type: !9)
!147 = !DILocation(line: 175, column: 5, scope: !142)
!148 = !DILocation(line: 175, scope: !142)
!149 = !DILocation(line: 176, column: 5, scope: !142)
!150 = !DILocation(line: 176, scope: !142)
!151 = !DILocation(line: 177, column: 5, scope: !142)
!152 = !DILocation(line: 177, scope: !142)
!153 = !DILocation(line: 178, column: 5, scope: !142)
!154 = !DILocation(line: 183, column: 11, scope: !142)
!155 = !DILocation(line: 181, column: 19, scope: !142)
!156 = !DILocation(line: 186, column: 5, scope: !142)
!157 = distinct !DISubprogram(name: "join_lines", linkageName: "join_lines", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !158)
!158 = !{!159, !160, !161}
!159 = !DILocalVariable(name: "nl", scope: !157, file: !1, line: 191, type: !9)
!160 = !DILocalVariable(name: "result", scope: !157, file: !1, line: 192, type: !9)
!161 = !DILocalVariable(name: "i", scope: !157, file: !1, line: 193, type: !9)
!162 = !DILocation(line: 190, column: 27, scope: !157)
!163 = !DILocation(line: 191, column: 5, scope: !157)
!164 = !DILocation(line: 191, scope: !157)
!165 = !DILocation(line: 192, column: 5, scope: !157)
!166 = !DILocation(line: 192, scope: !157)
!167 = !DILocation(line: 193, column: 5, scope: !157)
!168 = !DILocation(line: 193, scope: !157)
!169 = !DILocation(line: 194, column: 5, scope: !157)
!170 = !DILocation(line: 195, column: 16, scope: !157)
!171 = !DILocation(line: 196, column: 11, scope: !157)
!172 = !DILocation(line: 198, column: 5, scope: !157)
!173 = distinct !DISubprogram(name: "format_line", linkageName: "format_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !174)
!174 = !{!175, !176, !177, !178}
!175 = !DILocalVariable(name: "r", scope: !173, file: !1, line: 215, type: !9)
!176 = !DILocalVariable(name: "content", scope: !173, file: !1, line: 220, type: !9)
!177 = !DILocalVariable(name: "indent", scope: !173, file: !1, line: 224, type: !9)
!178 = !DILocalVariable(name: "result", scope: !173, file: !1, line: 225, type: !9)
!179 = !DILocation(line: 205, column: 9, scope: !173)
!180 = !DILocation(line: 204, column: 38, scope: !173)
!181 = !DILocation(line: 209, column: 9, scope: !173)
!182 = !DILocation(line: 217, column: 9, scope: !173)
!183 = !DILocation(line: 214, column: 30, scope: !173)
!184 = !DILocation(line: 215, column: 9, scope: !173)
!185 = !DILocation(line: 215, scope: !173)
!186 = !DILocation(line: 216, column: 40, scope: !173)
!187 = !DILocation(line: 219, column: 26, scope: !173)
!188 = !DILocation(line: 220, column: 5, scope: !173)
!189 = !DILocation(line: 220, scope: !173)
!190 = !DILocation(line: 222, column: 56, scope: !173)
!191 = !DILocation(line: 224, column: 5, scope: !173)
!192 = !DILocation(line: 224, scope: !173)
!193 = !DILocation(line: 225, column: 5, scope: !173)
!194 = !DILocation(line: 225, scope: !173)
!195 = !DILocation(line: 226, column: 41, scope: !173)
!196 = !DILocation(line: 227, column: 52, scope: !173)
!197 = !DILocation(line: 228, column: 5, scope: !173)
!198 = distinct !DISubprogram(name: "detect_comment_state", linkageName: "detect_comment_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !199)
!199 = !{!200, !201, !202, !203}
!200 = !DILocalVariable(name: "i", scope: !198, file: !1, line: 299, type: !9)
!201 = !DILocalVariable(name: "in_str", scope: !198, file: !1, line: 300, type: !9)
!202 = !DILocalVariable(name: "b0", scope: !198, file: !1, line: 302, type: !9)
!203 = !DILocalVariable(name: "b1", scope: !198, file: !1, line: 303, type: !9)
!204 = !DILocation(line: 292, column: 24, scope: !205)
!205 = distinct !DISubprogram(name: "detect_string_state", linkageName: "detect_string_state", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !206)
!206 = !{!207, !208}
!207 = !DILocalVariable(name: "i", scope: !205, file: !1, line: 243, type: !9)
!208 = !DILocalVariable(name: "b", scope: !205, file: !1, line: 245, type: !9)
!209 = !DILocation(line: 298, column: 33, scope: !198)
!210 = !DILocation(line: 299, column: 5, scope: !198)
!211 = !DILocation(line: 299, scope: !198)
!212 = !DILocation(line: 300, column: 5, scope: !198)
!213 = !DILocation(line: 300, scope: !198)
!214 = !DILocation(line: 301, column: 5, scope: !198)
!215 = !DILocation(line: 302, column: 9, scope: !198)
!216 = !DILocation(line: 302, scope: !198)
!217 = !DILocation(line: 303, column: 9, scope: !198)
!218 = !DILocation(line: 303, scope: !198)
!219 = !DILocation(line: 317, column: 11, scope: !198)
!220 = !DILocation(line: 304, column: 36, scope: !198)
!221 = !DILocation(line: 316, column: 43, scope: !198)
!222 = !DILocation(line: 305, column: 46, scope: !198)
!223 = !DILocation(line: 306, column: 28, scope: !198)
!224 = !DILocation(line: 307, column: 35, scope: !198)
!225 = !DILocation(line: 309, column: 33, scope: !198)
!226 = !DILocation(line: 310, column: 36, scope: !198)
!227 = !DILocation(line: 311, column: 15, scope: !198)
!228 = !DILocation(line: 315, column: 15, scope: !198)
!229 = !DILocation(line: 313, column: 62, scope: !198)
!230 = !DILocation(line: 314, column: 66, scope: !198)
!231 = !DILocation(line: 239, column: 5, scope: !232)
!232 = distinct !DISubprogram(name: "process_indent", linkageName: "process_indent", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !233)
!233 = !{!234, !235}
!234 = !DILocalVariable(name: "content", scope: !232, file: !1, line: 233, type: !9)
!235 = !DILocalVariable(name: "indent", scope: !232, file: !1, line: 237, type: !9)
!236 = !DILocation(line: 243, column: 5, scope: !205)
!237 = !DILocation(line: 243, scope: !205)
!238 = !DILocation(line: 244, column: 5, scope: !205)
!239 = !DILocation(line: 245, column: 9, scope: !205)
!240 = !DILocation(line: 245, scope: !205)
!241 = !DILocation(line: 254, column: 24, scope: !205)
!242 = !DILocation(line: 249, column: 44, scope: !205)
!243 = !DILocation(line: 250, column: 37, scope: !205)
!244 = !DILocation(line: 251, column: 41, scope: !205)
!245 = !DILocation(line: 252, column: 23, scope: !205)
!246 = !DILocation(line: 253, column: 28, scope: !205)
!247 = !DILocation(line: 260, column: 15, scope: !205)
!248 = !DILocation(line: 257, column: 37, scope: !205)
!249 = !DILocation(line: 258, column: 33, scope: !205)
!250 = !DILocation(line: 266, column: 24, scope: !205)
!251 = !DILocation(line: 262, column: 28, scope: !205)
!252 = !DILocation(line: 264, column: 33, scope: !205)
!253 = !DILocation(line: 265, column: 19, scope: !205)
!254 = !DILocation(line: 269, column: 37, scope: !205)
!255 = !DILocation(line: 270, column: 33, scope: !205)
!256 = !DILocation(line: 271, column: 19, scope: !205)
!257 = !DILocation(line: 275, column: 27, scope: !205)
!258 = !DILocation(line: 274, column: 48, scope: !205)
!259 = !DILocation(line: 289, column: 37, scope: !205)
!260 = !DILocation(line: 290, column: 23, scope: !205)
!261 = !DILocation(line: 281, column: 48, scope: !205)
!262 = !DILocation(line: 282, column: 41, scope: !205)
!263 = !DILocation(line: 283, column: 27, scope: !205)
!264 = !DILocation(line: 285, column: 41, scope: !205)
!265 = !DILocation(line: 286, column: 27, scope: !205)
!266 = !DILocation(line: 232, column: 26, scope: !232)
!267 = !DILocation(line: 233, column: 5, scope: !232)
!268 = !DILocation(line: 233, scope: !232)
!269 = !DILocation(line: 235, column: 56, scope: !232)
!270 = !DILocation(line: 237, column: 5, scope: !232)
!271 = !DILocation(line: 237, scope: !232)
!272 = !DILocation(line: 238, column: 52, scope: !232)
!273 = distinct !DISubprogram(name: "collapse_blank_lines", linkageName: "collapse_blank_lines", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !274)
!274 = !{!275}
!275 = !DILocalVariable(name: "blank", scope: !273, file: !1, line: 322, type: !9)
!276 = !DILocation(line: 322, column: 5, scope: !273)
!277 = !DILocation(line: 322, scope: !273)
!278 = !DILocation(line: 326, column: 9, scope: !273)
!279 = !DILocation(line: 328, column: 26, scope: !273)
!280 = !DILocation(line: 329, column: 5, scope: !273)
!281 = !DILocation(line: 324, column: 35, scope: !273)
!282 = !DILocation(line: 325, column: 30, scope: !273)
!283 = distinct !DISubprogram(name: "ensure_trailing_newline", linkageName: "ensure_trailing_newline", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !284)
!284 = !{!285}
!285 = !DILocalVariable(name: "nl", scope: !283, file: !1, line: 333, type: !9)
!286 = !DILocation(line: 333, column: 5, scope: !283)
!287 = !DILocation(line: 333, scope: !283)
!288 = !DILocation(line: 334, column: 28, scope: !283)
!289 = !DILocation(line: 335, column: 41, scope: !283)
!290 = !DILocation(line: 336, column: 5, scope: !283)
!291 = distinct !DISubprogram(name: "format_mode_name", linkageName: "format_mode_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!292 = !DILocation(line: 343, column: 33, scope: !291)
!293 = !DILocation(line: 345, column: 5, scope: !291)
!294 = !DILocation(line: 341, column: 34, scope: !291)
!295 = !DILocation(line: 342, column: 34, scope: !291)
!296 = distinct !DISubprogram(name: "count_changes", linkageName: "count_changes", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !297)
!297 = !{!298, !299, !300, !301, !302}
!298 = !DILocalVariable(name: "orig_lines", scope: !296, file: !1, line: 349, type: !9)
!299 = !DILocalVariable(name: "fmt_lines", scope: !296, file: !1, line: 350, type: !9)
!300 = !DILocalVariable(name: "changes", scope: !296, file: !1, line: 351, type: !9)
!301 = !DILocalVariable(name: "max_len", scope: !296, file: !1, line: 352, type: !9)
!302 = !DILocalVariable(name: "i", scope: !296, file: !1, line: 354, type: !9)
!303 = !DILocation(line: 349, column: 5, scope: !296)
!304 = !DILocation(line: 349, scope: !296)
!305 = !DILocation(line: 350, column: 5, scope: !296)
!306 = !DILocation(line: 350, scope: !296)
!307 = !DILocation(line: 351, column: 5, scope: !296)
!308 = !DILocation(line: 351, scope: !296)
!309 = !DILocation(line: 352, column: 5, scope: !296)
!310 = !DILocation(line: 352, scope: !296)
!311 = !DILocation(line: 353, column: 44, scope: !296)
!312 = !DILocation(line: 354, column: 5, scope: !296)
!313 = !DILocation(line: 354, scope: !296)
!314 = !DILocation(line: 355, column: 5, scope: !296)
!315 = !DILocation(line: 361, column: 5, scope: !296)
!316 = !DILocation(line: 356, column: 44, scope: !296)
!317 = !DILocation(line: 358, column: 57, scope: !296)
!318 = !DILocation(line: 359, column: 11, scope: !296)
!319 = !DILocation(line: 357, column: 48, scope: !296)
!320 = distinct !DISubprogram(name: "validate_format_result", linkageName: "validate_format_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!321 = !DILocation(line: 365, column: 35, scope: !320)
!322 = !DILocation(line: 366, column: 86, scope: !320)
!323 = !DILocation(line: 367, column: 5, scope: !320)
!324 = distinct !DISubprogram(name: "format_source", linkageName: "format_source", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !325)
!325 = !{!326, !327, !328, !329, !330, !331, !332, !333, !334, !335}
!326 = !DILocalVariable(name: "result", scope: !324, file: !1, line: 371, type: !9)
!327 = !DILocalVariable(name: "state", scope: !324, file: !1, line: 378, type: !9)
!328 = !DILocalVariable(name: "config", scope: !324, file: !1, line: 379, type: !9)
!329 = !DILocalVariable(name: "lines", scope: !324, file: !1, line: 387, type: !9)
!330 = !DILocalVariable(name: "out_lines", scope: !324, file: !1, line: 388, type: !9)
!331 = !DILocalVariable(name: "i", scope: !324, file: !1, line: 389, type: !9)
!332 = !DILocalVariable(name: "line", scope: !324, file: !1, line: 391, type: !9)
!333 = !DILocalVariable(name: "keep", scope: !324, file: !1, line: 395, type: !9)
!334 = !DILocalVariable(name: "output", scope: !324, file: !1, line: 403, type: !9)
!335 = !DILocalVariable(name: "changes", scope: !324, file: !1, line: 405, type: !9)
!336 = !DILocation(line: 371, column: 5, scope: !324)
!337 = !DILocation(line: 371, scope: !324)
!338 = !DILocation(line: 373, column: 23, scope: !324)
!339 = !DILocation(line: 374, column: 24, scope: !324)
!340 = !DILocation(line: 375, column: 30, scope: !324)
!341 = !DILocation(line: 376, column: 9, scope: !324)
!342 = !DILocation(line: 378, column: 5, scope: !324)
!343 = !DILocation(line: 378, scope: !324)
!344 = !DILocation(line: 379, column: 5, scope: !324)
!345 = !DILocation(line: 379, scope: !324)
!346 = !DILocation(line: 387, column: 5, scope: !324)
!347 = !DILocation(line: 387, scope: !324)
!348 = !DILocation(line: 388, column: 5, scope: !324)
!349 = !DILocation(line: 388, scope: !324)
!350 = !DILocation(line: 389, column: 5, scope: !324)
!351 = !DILocation(line: 389, scope: !324)
!352 = !DILocation(line: 390, column: 5, scope: !324)
!353 = !DILocation(line: 391, column: 9, scope: !324)
!354 = !DILocation(line: 391, scope: !324)
!355 = !DILocation(line: 403, column: 5, scope: !324)
!356 = !DILocation(line: 403, scope: !324)
!357 = !DILocation(line: 404, column: 12, scope: !324)
!358 = !DILocation(line: 405, column: 5, scope: !324)
!359 = !DILocation(line: 405, scope: !324)
!360 = !DILocation(line: 406, column: 19, scope: !324)
!361 = !DILocation(line: 407, column: 26, scope: !324)
!362 = !DILocation(line: 395, column: 13, scope: !324)
!363 = !DILocation(line: 395, scope: !324)
!364 = !DILocation(line: 401, column: 11, scope: !324)
!365 = !DILocation(line: 408, column: 37, scope: !324)
!366 = !DILocation(line: 409, column: 5, scope: !324)
!367 = distinct !DISubprogram(name: "fmt_format", linkageName: "fmt_format", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !368)
!368 = !{!369, !370, !371, !372, !373, !374, !375, !376, !377, !378, !379, !380, !381, !382, !383, !384, !385, !386}
!369 = !DILocalVariable(name: "slen", scope: !367, file: !1, line: 416, type: !9)
!370 = !DILocalVariable(name: "nl", scope: !367, file: !1, line: 417, type: !9)
!371 = !DILocalVariable(name: "state", scope: !367, file: !1, line: 420, type: !9)
!372 = !DILocalVariable(name: "indent_lvl", scope: !367, file: !1, line: 432, type: !9)
!373 = !DILocalVariable(name: "output", scope: !367, file: !1, line: 433, type: !9)
!374 = !DILocalVariable(name: "start", scope: !367, file: !1, line: 434, type: !9)
!375 = !DILocalVariable(name: "first", scope: !367, file: !1, line: 435, type: !9)
!376 = !DILocalVariable(name: "prev_blank", scope: !367, file: !1, line: 436, type: !9)
!377 = !DILocalVariable(name: "i", scope: !367, file: !1, line: 437, type: !9)
!378 = !DILocalVariable(name: "line", scope: !367, file: !1, line: 440, type: !9)
!379 = !DILocalVariable(name: "content", scope: !367, file: !1, line: 441, type: !9)
!380 = !DILocalVariable(name: "cur_indent", scope: !367, file: !1, line: 472, type: !9)
!381 = !DILocalVariable(name: "formatted", scope: !367, file: !1, line: 476, type: !9)
!382 = !DILocalVariable(name: "indent", scope: !367, file: !1, line: 479, type: !9)
!383 = !DILocalVariable(name: "line", scope: !367, file: !1, line: 499, type: !9)
!384 = !DILocalVariable(name: "content", scope: !367, file: !1, line: 500, type: !9)
!385 = !DILocalVariable(name: "formatted", scope: !367, file: !1, line: 515, type: !9)
!386 = !DILocalVariable(name: "indent", scope: !367, file: !1, line: 517, type: !9)
!387 = !DILocation(line: 416, column: 5, scope: !367)
!388 = !DILocation(line: 416, scope: !367)
!389 = !DILocation(line: 417, column: 5, scope: !367)
!390 = !DILocation(line: 417, scope: !367)
!391 = !DILocation(line: 418, column: 20, scope: !367)
!392 = !DILocation(line: 420, column: 5, scope: !367)
!393 = !DILocation(line: 420, scope: !367)
!394 = !DILocation(line: 432, column: 5, scope: !367)
!395 = !DILocation(line: 432, scope: !367)
!396 = !DILocation(line: 433, column: 5, scope: !367)
!397 = !DILocation(line: 433, scope: !367)
!398 = !DILocation(line: 434, column: 5, scope: !367)
!399 = !DILocation(line: 434, scope: !367)
!400 = !DILocation(line: 435, column: 5, scope: !367)
!401 = !DILocation(line: 435, scope: !367)
!402 = !DILocation(line: 436, column: 5, scope: !367)
!403 = !DILocation(line: 436, scope: !367)
!404 = !DILocation(line: 437, column: 5, scope: !367)
!405 = !DILocation(line: 437, scope: !367)
!406 = !DILocation(line: 438, column: 5, scope: !367)
!407 = !DILocation(line: 494, column: 15, scope: !367)
!408 = !DILocation(line: 440, column: 13, scope: !367)
!409 = !DILocation(line: 440, scope: !367)
!410 = !DILocation(line: 441, column: 13, scope: !367)
!411 = !DILocation(line: 441, scope: !367)
!412 = !DILocation(line: 454, column: 28, scope: !367)
!413 = !DILocation(line: 490, column: 19, scope: !367)
!414 = !DILocation(line: 445, column: 32, scope: !367)
!415 = !DILocation(line: 447, column: 32, scope: !367)
!416 = !DILocation(line: 450, column: 23, scope: !367)
!417 = !DILocation(line: 451, column: 19, scope: !367)
!418 = !DILocation(line: 465, column: 23, scope: !367)
!419 = !DILocation(line: 459, column: 32, scope: !367)
!420 = !DILocation(line: 460, column: 31, scope: !367)
!421 = !DILocation(line: 462, column: 32, scope: !367)
!422 = !DILocation(line: 464, column: 27, scope: !367)
!423 = !DILocation(line: 469, column: 36, scope: !367)
!424 = !DILocation(line: 472, column: 17, scope: !367)
!425 = !DILocation(line: 472, scope: !367)
!426 = !DILocation(line: 474, column: 32, scope: !367)
!427 = !DILocation(line: 476, column: 17, scope: !367)
!428 = !DILocation(line: 476, scope: !367)
!429 = !DILocation(line: 480, column: 35, scope: !367)
!430 = !DILocation(line: 479, column: 25, scope: !367)
!431 = !DILocation(line: 479, scope: !367)
!432 = !DILocation(line: 484, column: 28, scope: !367)
!433 = !DILocation(line: 485, column: 27, scope: !367)
!434 = !DILocation(line: 487, column: 28, scope: !367)
!435 = !DILocation(line: 489, column: 23, scope: !367)
!436 = !DILocation(line: 499, column: 9, scope: !367)
!437 = !DILocation(line: 499, scope: !367)
!438 = !DILocation(line: 500, column: 9, scope: !367)
!439 = !DILocation(line: 500, scope: !367)
!440 = !DILocation(line: 523, column: 24, scope: !367)
!441 = !DILocation(line: 507, column: 28, scope: !367)
!442 = !DILocation(line: 505, column: 28, scope: !367)
!443 = !DILocation(line: 512, column: 32, scope: !367)
!444 = !DILocation(line: 515, column: 13, scope: !367)
!445 = !DILocation(line: 515, scope: !367)
!446 = !DILocation(line: 517, column: 17, scope: !367)
!447 = !DILocation(line: 517, scope: !367)
!448 = !DILocation(line: 518, column: 27, scope: !367)
!449 = !DILocation(line: 521, column: 24, scope: !367)
!450 = !DILocation(line: 531, column: 9, scope: !367)
!451 = !DILocation(line: 534, column: 16, scope: !367)
!452 = !DILocation(line: 536, column: 5, scope: !367)
!453 = distinct !DISubprogram(name: "fmt_process_line", linkageName: "fmt_process_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!454 = !DILocation(line: 543, column: 30, scope: !453)
!455 = !DILocation(line: 544, column: 9, scope: !453)
!456 = !DILocation(line: 549, column: 9, scope: !453)
!457 = !DILocation(line: 551, column: 26, scope: !453)
!458 = !DILocation(line: 554, column: 5, scope: !453)
!459 = !DILocation(line: 547, column: 35, scope: !453)
!460 = !DILocation(line: 548, column: 30, scope: !453)
!461 = distinct !DISubprogram(name: "fmt_changed", linkageName: "fmt_changed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!462 = !DILocation(line: 558, column: 44, scope: !461)
!463 = !DILocation(line: 559, column: 5, scope: !461)
