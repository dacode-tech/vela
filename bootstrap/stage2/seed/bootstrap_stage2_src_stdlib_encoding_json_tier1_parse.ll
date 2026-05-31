; ModuleID = 'bootstrap/stage2/src/stdlib/encoding/json/tier1/parse.vl'
source_filename = "bootstrap/stage2/src/stdlib/encoding/json/tier1/parse.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.4 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.5 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"?\00" }>
@.vstr.6 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"true\00" }>
@.vstr.7 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.8 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.9 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"object\00" }>
@.vstr.10 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"array\00" }>
@.vstr.11 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"true\00" }>
@.vstr.12 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.13 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"false\00" }>
@.vstr.14 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.15 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"null\00" }>
@.vstr.16 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"null\00" }>
@.vstr.17 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"number\00" }>
@.vstr.18 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"number\00" }>
@.vstr.19 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.20 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.21 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.22 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.23 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.29 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.30 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.31 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.32 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.33 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.34 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @println(i64)

declare i64 @json_is_whitespace(i64)

declare i64 @json_skip_whitespace(i64, i64)

declare i64 @json_is_valid_escape(i64)

declare i64 @json_dq_char()

declare i64 @json_bs_char()

declare i64 @fmt_newline_str()

declare i64 @fmt_cr_str()

declare i64 @fmt_tab_str()

declare i64 @fmt_backslash_str()

declare i64 @fmt_fslash_str()

declare i64 @json_skip_string(i64, i64)

declare i64 @json_skip_number(i64, i64)

declare i64 @str_eq(i64, i64)

declare i64 @json_cat(i64, i64)

define i64 @json_skip_value(i64 %0, i64 %1) !dbg !2 {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 8
  %pos = alloca i64, align 8
  store i64 %1, ptr %pos, align 8
  %input1 = load i64, ptr %input, align 8, !dbg !10, !tbaa !11
  %call = call i64 @len(i64 %input1), !dbg !10
  %len = alloca i64, align 8, !dbg !10
  store i64 %call, ptr %len, align 8, !dbg !10
    #dbg_declare(ptr %len, !6, !DIExpression(), !15)
  %p = alloca i64, align 8, !dbg !16
  %input2 = load i64, ptr %input, align 8, !dbg !16, !tbaa !11
  %pos3 = load i64, ptr %pos, align 8, !dbg !16, !tbaa !11
  %call4 = call i64 @json_skip_whitespace(i64 %input2, i64 %pos3), !dbg !16
  store i64 %call4, ptr %p, align 8, !dbg !16, !tbaa !11
    #dbg_declare(ptr %p, !8, !DIExpression(), !17)
  %p5 = load i64, ptr %p, align 8, !dbg !16, !tbaa !11
  %ge = icmp sge i64 %p5, %call, !dbg !16
  %ge.i64 = zext i1 %ge to i64, !dbg !16
  %cond = trunc i64 %ge.i64 to i1, !dbg !16
  br i1 %cond, label %then, label %else, !dbg !16

then:                                             ; preds = %entry
  %p6 = load i64, ptr %p, align 8, !dbg !18, !tbaa !11
  ret i64 %p6, !dbg !18

else:                                             ; preds = %entry
  br label %merge, !dbg !18

merge:                                            ; preds = %else
  %input7 = load i64, ptr %input, align 8, !dbg !19, !tbaa !11
  %p8 = load i64, ptr %p, align 8, !dbg !19, !tbaa !11
  %chr = call i64 @byte_at(i64 %input7, i64 %p8), !dbg !19
  %ch = alloca i64, align 8, !dbg !19
  store i64 %chr, ptr %ch, align 8, !dbg !19
    #dbg_declare(ptr %ch, !9, !DIExpression(), !20)
  %eq = icmp eq i64 %chr, 34, !dbg !19
  %eq.i64 = zext i1 %eq to i64, !dbg !19
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !19
  br i1 %cond9, label %then10, label %else11, !dbg !19

then10:                                           ; preds = %merge
  %input13 = load i64, ptr %input, align 8, !dbg !21, !tbaa !11
  %p14 = load i64, ptr %p, align 8, !dbg !21, !tbaa !11
  %call15 = call i64 @json_skip_string(i64 %input13, i64 %p14), !dbg !21
  ret i64 %call15, !dbg !21

else11:                                           ; preds = %merge
  br label %merge12, !dbg !21

merge12:                                          ; preds = %else11
  %eq16 = icmp eq i64 %chr, 123, !dbg !21
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !21
  %cond18 = trunc i64 %eq.i6417 to i1, !dbg !21
  br i1 %cond18, label %then19, label %else20, !dbg !21

then19:                                           ; preds = %merge12
  %input22 = load i64, ptr %input, align 8, !dbg !22, !tbaa !11
  %p23 = load i64, ptr %p, align 8, !dbg !22, !tbaa !11
  %call24 = call i64 @json_skip_object(i64 %input22, i64 %p23), !dbg !22
  ret i64 %call24, !dbg !22

else20:                                           ; preds = %merge12
  br label %merge21, !dbg !22

merge21:                                          ; preds = %else20
  %eq25 = icmp eq i64 %chr, 91, !dbg !22
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !22
  %cond27 = trunc i64 %eq.i6426 to i1, !dbg !22
  br i1 %cond27, label %then28, label %else29, !dbg !22

then28:                                           ; preds = %merge21
  %input31 = load i64, ptr %input, align 8, !dbg !23, !tbaa !11
  %p32 = load i64, ptr %p, align 8, !dbg !23, !tbaa !11
  %call33 = call i64 @json_skip_array(i64 %input31, i64 %p32), !dbg !23
  ret i64 %call33, !dbg !23

else29:                                           ; preds = %merge21
  br label %merge30, !dbg !23

merge30:                                          ; preds = %else29
  %eq34 = icmp eq i64 %chr, 116, !dbg !23
  %eq.i6435 = zext i1 %eq34 to i64, !dbg !23
  %and.l = trunc i64 %eq.i6435 to i1, !dbg !23
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !23

and.rhs:                                          ; preds = %merge30
  %p36 = load i64, ptr %p, align 8, !dbg !23, !tbaa !11
  %add = add i64 %p36, 4, !dbg !23
  %le = icmp sle i64 %add, %call, !dbg !23
  %le.i64 = zext i1 %le to i64, !dbg !23
  %and.r = trunc i64 %le.i64 to i1, !dbg !23
  br label %and.merge, !dbg !23

and.merge:                                        ; preds = %and.rhs, %merge30
  %and = phi i64 [ 0, %merge30 ], [ %le.i64, %and.rhs ], !dbg !23
  %cond37 = trunc i64 %and to i1, !dbg !23
  br i1 %cond37, label %then38, label %else39, !dbg !23

then38:                                           ; preds = %and.merge
  %p41 = load i64, ptr %p, align 8, !dbg !24, !tbaa !11
  %add42 = add i64 %p41, 4, !dbg !24
  ret i64 %add42, !dbg !24

else39:                                           ; preds = %and.merge
  br label %merge40, !dbg !24

merge40:                                          ; preds = %else39
  %eq43 = icmp eq i64 %chr, 102, !dbg !24
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !24
  %and.l45 = trunc i64 %eq.i6444 to i1, !dbg !24
  br i1 %and.l45, label %and.rhs46, label %and.merge47, !dbg !24

and.rhs46:                                        ; preds = %merge40
  %p48 = load i64, ptr %p, align 8, !dbg !24, !tbaa !11
  %add49 = add i64 %p48, 5, !dbg !24
  %le50 = icmp sle i64 %add49, %call, !dbg !24
  %le.i6451 = zext i1 %le50 to i64, !dbg !24
  %and.r52 = trunc i64 %le.i6451 to i1, !dbg !24
  br label %and.merge47, !dbg !24

and.merge47:                                      ; preds = %and.rhs46, %merge40
  %and53 = phi i64 [ 0, %merge40 ], [ %le.i6451, %and.rhs46 ], !dbg !24
  %cond54 = trunc i64 %and53 to i1, !dbg !24
  br i1 %cond54, label %then55, label %else56, !dbg !24

then55:                                           ; preds = %and.merge47
  %p58 = load i64, ptr %p, align 8, !dbg !25, !tbaa !11
  %add59 = add i64 %p58, 5, !dbg !25
  ret i64 %add59, !dbg !25

else56:                                           ; preds = %and.merge47
  br label %merge57, !dbg !25

merge57:                                          ; preds = %else56
  %eq60 = icmp eq i64 %chr, 110, !dbg !25
  %eq.i6461 = zext i1 %eq60 to i64, !dbg !25
  %and.l62 = trunc i64 %eq.i6461 to i1, !dbg !25
  br i1 %and.l62, label %and.rhs63, label %and.merge64, !dbg !25

and.rhs63:                                        ; preds = %merge57
  %p65 = load i64, ptr %p, align 8, !dbg !25, !tbaa !11
  %add66 = add i64 %p65, 4, !dbg !25
  %le67 = icmp sle i64 %add66, %call, !dbg !25
  %le.i6468 = zext i1 %le67 to i64, !dbg !25
  %and.r69 = trunc i64 %le.i6468 to i1, !dbg !25
  br label %and.merge64, !dbg !25

and.merge64:                                      ; preds = %and.rhs63, %merge57
  %and70 = phi i64 [ 0, %merge57 ], [ %le.i6468, %and.rhs63 ], !dbg !25
  %cond71 = trunc i64 %and70 to i1, !dbg !25
  br i1 %cond71, label %then72, label %else73, !dbg !25

then72:                                           ; preds = %and.merge64
  %p75 = load i64, ptr %p, align 8, !dbg !26, !tbaa !11
  %add76 = add i64 %p75, 4, !dbg !26
  ret i64 %add76, !dbg !26

else73:                                           ; preds = %and.merge64
  br label %merge74, !dbg !26

merge74:                                          ; preds = %else73
  %eq77 = icmp eq i64 %chr, 45, !dbg !26
  %eq.i6478 = zext i1 %eq77 to i64, !dbg !26
  %or.l = trunc i64 %eq.i6478 to i1, !dbg !26
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !26

or.rhs:                                           ; preds = %merge74
  %ge79 = icmp sge i64 %chr, 48, !dbg !26
  %ge.i6480 = zext i1 %ge79 to i64, !dbg !26
  %and.l81 = trunc i64 %ge.i6480 to i1, !dbg !26
  br i1 %and.l81, label %and.rhs82, label %and.merge83, !dbg !26

or.merge:                                         ; preds = %and.merge83, %merge74
  %or = phi i64 [ 1, %merge74 ], [ %and87, %and.merge83 ], !dbg !26
  %cond88 = trunc i64 %or to i1, !dbg !26
  br i1 %cond88, label %then89, label %else90, !dbg !26

and.rhs82:                                        ; preds = %or.rhs
  %le84 = icmp sle i64 %chr, 57, !dbg !26
  %le.i6485 = zext i1 %le84 to i64, !dbg !26
  %and.r86 = trunc i64 %le.i6485 to i1, !dbg !26
  br label %and.merge83, !dbg !26

and.merge83:                                      ; preds = %and.rhs82, %or.rhs
  %and87 = phi i64 [ 0, %or.rhs ], [ %le.i6485, %and.rhs82 ], !dbg !26
  br label %or.merge, !dbg !26

then89:                                           ; preds = %or.merge
  %input92 = load i64, ptr %input, align 8, !dbg !27, !tbaa !11
  %p93 = load i64, ptr %p, align 8, !dbg !27, !tbaa !11
  %call94 = call i64 @json_skip_number(i64 %input92, i64 %p93), !dbg !27
  ret i64 %call94, !dbg !27

else90:                                           ; preds = %or.merge
  br label %merge91, !dbg !27

merge91:                                          ; preds = %else90
  %p95 = load i64, ptr %p, align 8, !dbg !28, !tbaa !11
  %add96 = add i64 %p95, 1, !dbg !28
  ret i64 %add96, !dbg !28
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define i64 @json_skip_object(i64 %0, i64 %1) !dbg !29 {
entry:
  %input = alloca i64, align 8, !dbg !28
  store i64 %0, ptr %input, align 8, !dbg !28
  %pos = alloca i64, align 8, !dbg !28
  store i64 %1, ptr %pos, align 8, !dbg !28
  %input1 = load i64, ptr %input, align 8, !dbg !33, !tbaa !11
  %call = call i64 @len(i64 %input1), !dbg !33
  %len = alloca i64, align 8, !dbg !33
  store i64 %call, ptr %len, align 8, !dbg !33
    #dbg_declare(ptr %len, !31, !DIExpression(), !34)
  %p = alloca i64, align 8, !dbg !35
  %pos2 = load i64, ptr %pos, align 8, !dbg !35, !tbaa !11
  %add = add i64 %pos2, 1, !dbg !35
  store i64 %add, ptr %p, align 8, !dbg !35, !tbaa !11
    #dbg_declare(ptr %p, !32, !DIExpression(), !36)
  %input3 = load i64, ptr %input, align 8, !dbg !37, !tbaa !11
  %p4 = load i64, ptr %p, align 8, !dbg !37, !tbaa !11
  %call5 = call i64 @json_skip_whitespace(i64 %input3, i64 %p4), !dbg !37
  store i64 %call5, ptr %p, align 8, !dbg !37, !tbaa !11
  %p6 = load i64, ptr %p, align 8, !dbg !37, !tbaa !11
  %lt = icmp slt i64 %p6, %call, !dbg !37
  %lt.i64 = zext i1 %lt to i64, !dbg !37
  %and.l = trunc i64 %lt.i64 to i1, !dbg !37
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !37

and.rhs:                                          ; preds = %entry
  %input7 = load i64, ptr %input, align 8, !dbg !37, !tbaa !11
  %p8 = load i64, ptr %p, align 8, !dbg !37, !tbaa !11
  %chr = call i64 @byte_at(i64 %input7, i64 %p8), !dbg !37
  %eq = icmp eq i64 %chr, 125, !dbg !37
  %eq.i64 = zext i1 %eq to i64, !dbg !37
  %and.r = trunc i64 %eq.i64 to i1, !dbg !37
  br label %and.merge, !dbg !37

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %eq.i64, %and.rhs ], !dbg !37
  %cond = trunc i64 %and to i1, !dbg !37
  br i1 %cond, label %then, label %else, !dbg !37

then:                                             ; preds = %and.merge
  %p9 = load i64, ptr %p, align 8, !dbg !38, !tbaa !11
  %add10 = add i64 %p9, 1, !dbg !38
  ret i64 %add10, !dbg !38

else:                                             ; preds = %and.merge
  br label %merge, !dbg !38

merge:                                            ; preds = %else
  br label %while.cond, !dbg !39

while.cond:                                       ; preds = %merge86, %merge
  %p11 = load i64, ptr %p, align 8, !dbg !39, !tbaa !11
  %lt12 = icmp slt i64 %p11, %call, !dbg !39
  %lt.i6413 = zext i1 %lt12 to i64, !dbg !39
  %cond14 = trunc i64 %lt.i6413 to i1, !dbg !39
  br i1 %cond14, label %while.body, label %while.end, !dbg !39

while.body:                                       ; preds = %while.cond
  %input15 = load i64, ptr %input, align 8, !dbg !40, !tbaa !11
  %p16 = load i64, ptr %p, align 8, !dbg !40, !tbaa !11
  %call17 = call i64 @json_skip_whitespace(i64 %input15, i64 %p16), !dbg !40
  store i64 %call17, ptr %p, align 8, !dbg !40, !tbaa !11
  %p18 = load i64, ptr %p, align 8, !dbg !40, !tbaa !11
  %ge = icmp sge i64 %p18, %call, !dbg !40
  %ge.i64 = zext i1 %ge to i64, !dbg !40
  %cond19 = trunc i64 %ge.i64 to i1, !dbg !40
  br i1 %cond19, label %then20, label %else21, !dbg !40

while.end:                                        ; preds = %while.cond
  %p89 = load i64, ptr %p, align 8, !dbg !41, !tbaa !11
  ret i64 %p89, !dbg !41

then20:                                           ; preds = %while.body
  %p23 = load i64, ptr %p, align 8, !dbg !42, !tbaa !11
  ret i64 %p23, !dbg !42

else21:                                           ; preds = %while.body
  br label %merge22, !dbg !42

merge22:                                          ; preds = %else21
  %input24 = load i64, ptr %input, align 8, !dbg !42, !tbaa !11
  %p25 = load i64, ptr %p, align 8, !dbg !42, !tbaa !11
  %chr26 = call i64 @byte_at(i64 %input24, i64 %p25), !dbg !42
  %eq27 = icmp eq i64 %chr26, 34, !dbg !42
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !42
  %cond29 = trunc i64 %eq.i6428 to i1, !dbg !42
  br i1 %cond29, label %then30, label %else31, !dbg !42

then30:                                           ; preds = %merge22
  %input33 = load i64, ptr %input, align 8, !dbg !43, !tbaa !11
  %p34 = load i64, ptr %p, align 8, !dbg !43, !tbaa !11
  %call35 = call i64 @json_skip_string(i64 %input33, i64 %p34), !dbg !43
  store i64 %call35, ptr %p, align 8, !dbg !43, !tbaa !11
  br label %merge32, !dbg !43

else31:                                           ; preds = %merge22
  %p36 = load i64, ptr %p, align 8, !dbg !44, !tbaa !11
  ret i64 %p36, !dbg !44

merge32:                                          ; preds = %then30
  %input37 = load i64, ptr %input, align 8, !dbg !45, !tbaa !11
  %p38 = load i64, ptr %p, align 8, !dbg !45, !tbaa !11
  %call39 = call i64 @json_skip_whitespace(i64 %input37, i64 %p38), !dbg !45
  store i64 %call39, ptr %p, align 8, !dbg !45, !tbaa !11
  %p40 = load i64, ptr %p, align 8, !dbg !45, !tbaa !11
  %ge41 = icmp sge i64 %p40, %call, !dbg !45
  %ge.i6442 = zext i1 %ge41 to i64, !dbg !45
  %or.l = trunc i64 %ge.i6442 to i1, !dbg !45
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !45

or.rhs:                                           ; preds = %merge32
  %input43 = load i64, ptr %input, align 8, !dbg !45, !tbaa !11
  %p44 = load i64, ptr %p, align 8, !dbg !45, !tbaa !11
  %chr45 = call i64 @byte_at(i64 %input43, i64 %p44), !dbg !45
  %ne = icmp ne i64 %chr45, 58, !dbg !45
  %ne.i64 = zext i1 %ne to i64, !dbg !45
  br label %or.merge, !dbg !45

or.merge:                                         ; preds = %or.rhs, %merge32
  %or = phi i64 [ 1, %merge32 ], [ %ne.i64, %or.rhs ], !dbg !45
  %cond46 = trunc i64 %or to i1, !dbg !45
  br i1 %cond46, label %then47, label %else48, !dbg !45

then47:                                           ; preds = %or.merge
  %p50 = load i64, ptr %p, align 8, !dbg !46, !tbaa !11
  ret i64 %p50, !dbg !46

else48:                                           ; preds = %or.merge
  br label %merge49, !dbg !46

merge49:                                          ; preds = %else48
  %p51 = load i64, ptr %p, align 8, !dbg !47, !tbaa !11
  %add52 = add i64 %p51, 1, !dbg !47
  store i64 %add52, ptr %p, align 8, !dbg !47, !tbaa !11
  %input53 = load i64, ptr %input, align 8, !dbg !48, !tbaa !11
  %p54 = load i64, ptr %p, align 8, !dbg !48, !tbaa !11
  %call55 = call i64 @json_skip_value(i64 %input53, i64 %p54), !dbg !48
  store i64 %call55, ptr %p, align 8, !dbg !48, !tbaa !11
  %input56 = load i64, ptr %input, align 8, !dbg !49, !tbaa !11
  %p57 = load i64, ptr %p, align 8, !dbg !49, !tbaa !11
  %call58 = call i64 @json_skip_whitespace(i64 %input56, i64 %p57), !dbg !49
  store i64 %call58, ptr %p, align 8, !dbg !49, !tbaa !11
  %p59 = load i64, ptr %p, align 8, !dbg !49, !tbaa !11
  %ge60 = icmp sge i64 %p59, %call, !dbg !49
  %ge.i6461 = zext i1 %ge60 to i64, !dbg !49
  %cond62 = trunc i64 %ge.i6461 to i1, !dbg !49
  br i1 %cond62, label %then63, label %else64, !dbg !49

then63:                                           ; preds = %merge49
  %p66 = load i64, ptr %p, align 8, !dbg !50, !tbaa !11
  ret i64 %p66, !dbg !50

else64:                                           ; preds = %merge49
  br label %merge65, !dbg !50

merge65:                                          ; preds = %else64
  %input67 = load i64, ptr %input, align 8, !dbg !50, !tbaa !11
  %p68 = load i64, ptr %p, align 8, !dbg !50, !tbaa !11
  %chr69 = call i64 @byte_at(i64 %input67, i64 %p68), !dbg !50
  %eq70 = icmp eq i64 %chr69, 125, !dbg !50
  %eq.i6471 = zext i1 %eq70 to i64, !dbg !50
  %cond72 = trunc i64 %eq.i6471 to i1, !dbg !50
  br i1 %cond72, label %then73, label %else74, !dbg !50

then73:                                           ; preds = %merge65
  %p76 = load i64, ptr %p, align 8, !dbg !51, !tbaa !11
  %add77 = add i64 %p76, 1, !dbg !51
  ret i64 %add77, !dbg !51

else74:                                           ; preds = %merge65
  br label %merge75, !dbg !51

merge75:                                          ; preds = %else74
  %input78 = load i64, ptr %input, align 8, !dbg !51, !tbaa !11
  %p79 = load i64, ptr %p, align 8, !dbg !51, !tbaa !11
  %chr80 = call i64 @byte_at(i64 %input78, i64 %p79), !dbg !51
  %eq81 = icmp eq i64 %chr80, 44, !dbg !51
  %eq.i6482 = zext i1 %eq81 to i64, !dbg !51
  %cond83 = trunc i64 %eq.i6482 to i1, !dbg !51
  br i1 %cond83, label %then84, label %else85, !dbg !51

then84:                                           ; preds = %merge75
  %p87 = load i64, ptr %p, align 8, !dbg !52, !tbaa !11
  %add88 = add i64 %p87, 1, !dbg !52
  store i64 %add88, ptr %p, align 8, !dbg !52, !tbaa !11
  br label %merge86, !dbg !52

else85:                                           ; preds = %merge75
  br label %merge86, !dbg !52

merge86:                                          ; preds = %else85, %then84
  %ifval = phi i64 [ %add88, %then84 ], [ 0, %else85 ], !dbg !52
  br label %while.cond, !dbg !52
}

define i64 @json_skip_array(i64 %0, i64 %1) !dbg !53 {
entry:
  %input = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %input, align 8, !dbg !41
  %pos = alloca i64, align 8, !dbg !41
  store i64 %1, ptr %pos, align 8, !dbg !41
  %input1 = load i64, ptr %input, align 8, !dbg !57, !tbaa !11
  %call = call i64 @len(i64 %input1), !dbg !57
  %len = alloca i64, align 8, !dbg !57
  store i64 %call, ptr %len, align 8, !dbg !57
    #dbg_declare(ptr %len, !55, !DIExpression(), !58)
  %p = alloca i64, align 8, !dbg !59
  %pos2 = load i64, ptr %pos, align 8, !dbg !59, !tbaa !11
  %add = add i64 %pos2, 1, !dbg !59
  store i64 %add, ptr %p, align 8, !dbg !59, !tbaa !11
    #dbg_declare(ptr %p, !56, !DIExpression(), !60)
  %input3 = load i64, ptr %input, align 8, !dbg !61, !tbaa !11
  %p4 = load i64, ptr %p, align 8, !dbg !61, !tbaa !11
  %call5 = call i64 @json_skip_whitespace(i64 %input3, i64 %p4), !dbg !61
  store i64 %call5, ptr %p, align 8, !dbg !61, !tbaa !11
  %p6 = load i64, ptr %p, align 8, !dbg !61, !tbaa !11
  %lt = icmp slt i64 %p6, %call, !dbg !61
  %lt.i64 = zext i1 %lt to i64, !dbg !61
  %and.l = trunc i64 %lt.i64 to i1, !dbg !61
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !61

and.rhs:                                          ; preds = %entry
  %input7 = load i64, ptr %input, align 8, !dbg !61, !tbaa !11
  %p8 = load i64, ptr %p, align 8, !dbg !61, !tbaa !11
  %chr = call i64 @byte_at(i64 %input7, i64 %p8), !dbg !61
  %eq = icmp eq i64 %chr, 93, !dbg !61
  %eq.i64 = zext i1 %eq to i64, !dbg !61
  %and.r = trunc i64 %eq.i64 to i1, !dbg !61
  br label %and.merge, !dbg !61

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %eq.i64, %and.rhs ], !dbg !61
  %cond = trunc i64 %and to i1, !dbg !61
  br i1 %cond, label %then, label %else, !dbg !61

then:                                             ; preds = %and.merge
  %p9 = load i64, ptr %p, align 8, !dbg !62, !tbaa !11
  %add10 = add i64 %p9, 1, !dbg !62
  ret i64 %add10, !dbg !62

else:                                             ; preds = %and.merge
  br label %merge, !dbg !62

merge:                                            ; preds = %else
  br label %while.cond, !dbg !63

while.cond:                                       ; preds = %merge46, %merge
  %p11 = load i64, ptr %p, align 8, !dbg !63, !tbaa !11
  %lt12 = icmp slt i64 %p11, %call, !dbg !63
  %lt.i6413 = zext i1 %lt12 to i64, !dbg !63
  %cond14 = trunc i64 %lt.i6413 to i1, !dbg !63
  br i1 %cond14, label %while.body, label %while.end, !dbg !63

while.body:                                       ; preds = %while.cond
  %input15 = load i64, ptr %input, align 8, !dbg !64, !tbaa !11
  %p16 = load i64, ptr %p, align 8, !dbg !64, !tbaa !11
  %call17 = call i64 @json_skip_value(i64 %input15, i64 %p16), !dbg !64
  store i64 %call17, ptr %p, align 8, !dbg !64, !tbaa !11
  %input18 = load i64, ptr %input, align 8, !dbg !65, !tbaa !11
  %p19 = load i64, ptr %p, align 8, !dbg !65, !tbaa !11
  %call20 = call i64 @json_skip_whitespace(i64 %input18, i64 %p19), !dbg !65
  store i64 %call20, ptr %p, align 8, !dbg !65, !tbaa !11
  %p21 = load i64, ptr %p, align 8, !dbg !65, !tbaa !11
  %ge = icmp sge i64 %p21, %call, !dbg !65
  %ge.i64 = zext i1 %ge to i64, !dbg !65
  %cond22 = trunc i64 %ge.i64 to i1, !dbg !65
  br i1 %cond22, label %then23, label %else24, !dbg !65

while.end:                                        ; preds = %while.cond
  %p49 = load i64, ptr %p, align 8, !dbg !66, !tbaa !11
  ret i64 %p49, !dbg !66

then23:                                           ; preds = %while.body
  %p26 = load i64, ptr %p, align 8, !dbg !67, !tbaa !11
  ret i64 %p26, !dbg !67

else24:                                           ; preds = %while.body
  br label %merge25, !dbg !67

merge25:                                          ; preds = %else24
  %input27 = load i64, ptr %input, align 8, !dbg !67, !tbaa !11
  %p28 = load i64, ptr %p, align 8, !dbg !67, !tbaa !11
  %chr29 = call i64 @byte_at(i64 %input27, i64 %p28), !dbg !67
  %eq30 = icmp eq i64 %chr29, 93, !dbg !67
  %eq.i6431 = zext i1 %eq30 to i64, !dbg !67
  %cond32 = trunc i64 %eq.i6431 to i1, !dbg !67
  br i1 %cond32, label %then33, label %else34, !dbg !67

then33:                                           ; preds = %merge25
  %p36 = load i64, ptr %p, align 8, !dbg !68, !tbaa !11
  %add37 = add i64 %p36, 1, !dbg !68
  ret i64 %add37, !dbg !68

else34:                                           ; preds = %merge25
  br label %merge35, !dbg !68

merge35:                                          ; preds = %else34
  %input38 = load i64, ptr %input, align 8, !dbg !68, !tbaa !11
  %p39 = load i64, ptr %p, align 8, !dbg !68, !tbaa !11
  %chr40 = call i64 @byte_at(i64 %input38, i64 %p39), !dbg !68
  %eq41 = icmp eq i64 %chr40, 44, !dbg !68
  %eq.i6442 = zext i1 %eq41 to i64, !dbg !68
  %cond43 = trunc i64 %eq.i6442 to i1, !dbg !68
  br i1 %cond43, label %then44, label %else45, !dbg !68

then44:                                           ; preds = %merge35
  %p47 = load i64, ptr %p, align 8, !dbg !69, !tbaa !11
  %add48 = add i64 %p47, 1, !dbg !69
  store i64 %add48, ptr %p, align 8, !dbg !69, !tbaa !11
  br label %merge46, !dbg !69

else45:                                           ; preds = %merge35
  br label %merge46, !dbg !69

merge46:                                          ; preds = %else45, %then44
  %ifval = phi i64 [ %add48, %then44 ], [ 0, %else45 ], !dbg !69
  br label %while.cond, !dbg !69
}

define i64 @json_parse_string(i64 %0) !dbg !70 {
entry:
  %input = alloca i64, align 8, !dbg !66
  store i64 %0, ptr %input, align 8, !dbg !66
  %input1 = load i64, ptr %input, align 8, !dbg !74, !tbaa !11
  %call = call i64 @len(i64 %input1), !dbg !74
  %len = alloca i64, align 8, !dbg !74
  store i64 %call, ptr %len, align 8, !dbg !74
    #dbg_declare(ptr %len, !72, !DIExpression(), !75)
  %pos = alloca i64, align 8, !dbg !76
  %input2 = load i64, ptr %input, align 8, !dbg !76, !tbaa !11
  %call3 = call i64 @json_skip_whitespace(i64 %input2, i64 0), !dbg !76
  store i64 %call3, ptr %pos, align 8, !dbg !76, !tbaa !11
    #dbg_declare(ptr %pos, !73, !DIExpression(), !77)
  %pos4 = load i64, ptr %pos, align 8, !dbg !76, !tbaa !11
  %ge = icmp sge i64 %pos4, %call, !dbg !76
  %ge.i64 = zext i1 %ge to i64, !dbg !76
  %cond = trunc i64 %ge.i64 to i1, !dbg !76
  br i1 %cond, label %then, label %else, !dbg !76

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !78

else:                                             ; preds = %entry
  br label %merge, !dbg !78

merge:                                            ; preds = %else
  %input5 = load i64, ptr %input, align 8, !dbg !78, !tbaa !11
  %pos6 = load i64, ptr %pos, align 8, !dbg !78, !tbaa !11
  %chr = call i64 @byte_at(i64 %input5, i64 %pos6), !dbg !78
  %ne = icmp ne i64 %chr, 34, !dbg !78
  %ne.i64 = zext i1 %ne to i64, !dbg !78
  %cond7 = trunc i64 %ne.i64 to i1, !dbg !78
  br i1 %cond7, label %then8, label %else9, !dbg !78

then8:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !79

else9:                                            ; preds = %merge
  br label %merge10, !dbg !79

merge10:                                          ; preds = %else9
  %input11 = load i64, ptr %input, align 8, !dbg !80, !tbaa !11
  %pos12 = load i64, ptr %pos, align 8, !dbg !80, !tbaa !11
  %call13 = call i64 @json_extract_string(i64 %input11, i64 %pos12), !dbg !80
  ret i64 %call13, !dbg !80
}

define i64 @json_extract_string(i64 %0, i64 %1) !dbg !81 {
entry:
  %input = alloca i64, align 8, !dbg !80
  store i64 %0, ptr %input, align 8, !dbg !80
  %pos = alloca i64, align 8, !dbg !80
  store i64 %1, ptr %pos, align 8, !dbg !80
  %input1 = load i64, ptr %input, align 8, !dbg !96, !tbaa !11
  %call = call i64 @len(i64 %input1), !dbg !96
  %len = alloca i64, align 8, !dbg !96
  store i64 %call, ptr %len, align 8, !dbg !96
    #dbg_declare(ptr %len, !83, !DIExpression(), !97)
  %p = alloca i64, align 8, !dbg !98
  %pos2 = load i64, ptr %pos, align 8, !dbg !98, !tbaa !11
  %add = add i64 %pos2, 1, !dbg !98
  store i64 %add, ptr %p, align 8, !dbg !98, !tbaa !11
    #dbg_declare(ptr %p, !84, !DIExpression(), !99)
  %call3 = call i64 @json_dq_char(), !dbg !100
  %dq = alloca i64, align 8, !dbg !100
  store i64 %call3, ptr %dq, align 8, !dbg !100
    #dbg_declare(ptr %dq, !85, !DIExpression(), !101)
  %call4 = call i64 @json_bs_char(), !dbg !102
  %bs = alloca i64, align 8, !dbg !102
  store i64 %call4, ptr %bs, align 8, !dbg !102
    #dbg_declare(ptr %bs, !86, !DIExpression(), !103)
  %result = alloca i64, align 8, !dbg !104
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !104, !tbaa !11
    #dbg_declare(ptr %result, !87, !DIExpression(), !105)
  br label %while.cond, !dbg !106

while.cond:                                       ; preds = %merge15, %entry
  %p5 = load i64, ptr %p, align 8, !dbg !106, !tbaa !11
  %lt = icmp slt i64 %p5, %call, !dbg !106
  %lt.i64 = zext i1 %lt to i64, !dbg !106
  %cond = trunc i64 %lt.i64 to i1, !dbg !106
  br i1 %cond, label %while.body, label %while.end, !dbg !106

while.body:                                       ; preds = %while.cond
  %input6 = load i64, ptr %input, align 8, !dbg !107, !tbaa !11
  %p7 = load i64, ptr %p, align 8, !dbg !107, !tbaa !11
  %chr = call i64 @byte_at(i64 %input6, i64 %p7), !dbg !107
  %b = alloca i64, align 8, !dbg !107
  store i64 %chr, ptr %b, align 8, !dbg !107
    #dbg_declare(ptr %b, !88, !DIExpression(), !108)
  %eq = icmp eq i64 %chr, 34, !dbg !107
  %eq.i64 = zext i1 %eq to i64, !dbg !107
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !107
  br i1 %cond8, label %then, label %else, !dbg !107

while.end:                                        ; preds = %while.cond
  %result130 = load i64, ptr %result, align 8, !dbg !109, !tbaa !11
  ret i64 %result130, !dbg !109

then:                                             ; preds = %while.body
  %result9 = load i64, ptr %result, align 8, !dbg !110, !tbaa !11
  ret i64 %result9, !dbg !110

else:                                             ; preds = %while.body
  br label %merge, !dbg !110

merge:                                            ; preds = %else
  %eq10 = icmp eq i64 %chr, 92, !dbg !110
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !110
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !110
  br i1 %cond12, label %then13, label %else14, !dbg !110

then13:                                           ; preds = %merge
  %p16 = load i64, ptr %p, align 8, !dbg !111, !tbaa !11
  %add17 = add i64 %p16, 1, !dbg !111
  store i64 %add17, ptr %p, align 8, !dbg !111, !tbaa !11
  %p18 = load i64, ptr %p, align 8, !dbg !111, !tbaa !11
  %ge = icmp sge i64 %p18, %call, !dbg !111
  %ge.i64 = zext i1 %ge to i64, !dbg !111
  %cond19 = trunc i64 %ge.i64 to i1, !dbg !111
  br i1 %cond19, label %then20, label %else21, !dbg !111

else14:                                           ; preds = %merge
  %input120 = load i64, ptr %input, align 8, !dbg !112, !tbaa !11
  %p121 = load i64, ptr %p, align 8, !dbg !112, !tbaa !11
  %p122 = load i64, ptr %p, align 8, !dbg !112, !tbaa !11
  %add123 = add i64 %p122, 1, !dbg !112
  %call124 = call i64 @slice(i64 %input120, i64 %p121, i64 %add123), !dbg !112
  %ch = alloca i64, align 8, !dbg !112
  store i64 %call124, ptr %ch, align 8, !dbg !112
    #dbg_declare(ptr %ch, !95, !DIExpression(), !113)
  %result125 = load i64, ptr %result, align 8, !dbg !114, !tbaa !11
  %concat126 = call i64 @__vela_string_concat(i64 %result125, i64 %call124), !dbg !114
  store i64 %concat126, ptr %result, align 8, !dbg !114, !tbaa !11
  br label %merge15, !dbg !114

merge15:                                          ; preds = %else14, %merge32
  %ifval127 = phi i64 [ %ifval119, %merge32 ], [ %concat126, %else14 ], !dbg !114
  %p128 = load i64, ptr %p, align 8, !dbg !115, !tbaa !11
  %add129 = add i64 %p128, 1, !dbg !115
  store i64 %add129, ptr %p, align 8, !dbg !115, !tbaa !11
  br label %while.cond, !dbg !115

then20:                                           ; preds = %then13
  %result23 = load i64, ptr %result, align 8, !dbg !116, !tbaa !11
  ret i64 %result23, !dbg !116

else21:                                           ; preds = %then13
  br label %merge22, !dbg !116

merge22:                                          ; preds = %else21
  %input24 = load i64, ptr %input, align 8, !dbg !117, !tbaa !11
  %p25 = load i64, ptr %p, align 8, !dbg !117, !tbaa !11
  %chr26 = call i64 @byte_at(i64 %input24, i64 %p25), !dbg !117
  %esc = alloca i64, align 8, !dbg !117
  store i64 %chr26, ptr %esc, align 8, !dbg !117
    #dbg_declare(ptr %esc, !89, !DIExpression(), !118)
  %eq27 = icmp eq i64 %chr26, 34, !dbg !117
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !117
  %cond29 = trunc i64 %eq.i6428 to i1, !dbg !117
  br i1 %cond29, label %then30, label %else31, !dbg !117

then30:                                           ; preds = %merge22
  %result33 = load i64, ptr %result, align 8, !dbg !119, !tbaa !11
  %concat = call i64 @__vela_string_concat(i64 %result33, i64 %call3), !dbg !119
  store i64 %concat, ptr %result, align 8, !dbg !119, !tbaa !11
  br label %merge32, !dbg !119

else31:                                           ; preds = %merge22
  %eq34 = icmp eq i64 %chr26, 92, !dbg !119
  %eq.i6435 = zext i1 %eq34 to i64, !dbg !119
  %cond36 = trunc i64 %eq.i6435 to i1, !dbg !119
  br i1 %cond36, label %then37, label %else38, !dbg !119

merge32:                                          ; preds = %merge39, %then30
  %ifval119 = phi i64 [ %concat, %then30 ], [ %ifval118, %merge39 ], !dbg !120
  br label %merge15, !dbg !120

then37:                                           ; preds = %else31
  %call40 = call i64 @fmt_backslash_str(), !dbg !121
  %bsl = alloca i64, align 8, !dbg !121
  store i64 %call40, ptr %bsl, align 8, !dbg !121
    #dbg_declare(ptr %bsl, !90, !DIExpression(), !122)
  %result41 = load i64, ptr %result, align 8, !dbg !123, !tbaa !11
  %concat42 = call i64 @__vela_string_concat(i64 %result41, i64 %call40), !dbg !123
  store i64 %concat42, ptr %result, align 8, !dbg !123, !tbaa !11
  br label %merge39, !dbg !123

else38:                                           ; preds = %else31
  %eq43 = icmp eq i64 %chr26, 47, !dbg !123
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !123
  %cond45 = trunc i64 %eq.i6444 to i1, !dbg !123
  br i1 %cond45, label %then46, label %else47, !dbg !123

merge39:                                          ; preds = %merge48, %then37
  %ifval118 = phi i64 [ %concat42, %then37 ], [ %ifval117, %merge48 ], !dbg !120
  br label %merge32, !dbg !120

then46:                                           ; preds = %else38
  %call49 = call i64 @fmt_fslash_str(), !dbg !124
  %fsl = alloca i64, align 8, !dbg !124
  store i64 %call49, ptr %fsl, align 8, !dbg !124
    #dbg_declare(ptr %fsl, !91, !DIExpression(), !125)
  %result50 = load i64, ptr %result, align 8, !dbg !126, !tbaa !11
  %concat51 = call i64 @__vela_string_concat(i64 %result50, i64 %call49), !dbg !126
  store i64 %concat51, ptr %result, align 8, !dbg !126, !tbaa !11
  br label %merge48, !dbg !126

else47:                                           ; preds = %else38
  %eq52 = icmp eq i64 %chr26, 110, !dbg !126
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !126
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !126
  br i1 %cond54, label %then55, label %else56, !dbg !126

merge48:                                          ; preds = %merge57, %then46
  %ifval117 = phi i64 [ %concat51, %then46 ], [ %ifval116, %merge57 ], !dbg !120
  br label %merge39, !dbg !120

then55:                                           ; preds = %else47
  %call58 = call i64 @fmt_newline_str(), !dbg !127
  %nl = alloca i64, align 8, !dbg !127
  store i64 %call58, ptr %nl, align 8, !dbg !127
    #dbg_declare(ptr %nl, !92, !DIExpression(), !128)
  %result59 = load i64, ptr %result, align 8, !dbg !129, !tbaa !11
  %concat60 = call i64 @__vela_string_concat(i64 %result59, i64 %call58), !dbg !129
  store i64 %concat60, ptr %result, align 8, !dbg !129, !tbaa !11
  br label %merge57, !dbg !129

else56:                                           ; preds = %else47
  %eq61 = icmp eq i64 %chr26, 114, !dbg !129
  %eq.i6462 = zext i1 %eq61 to i64, !dbg !129
  %cond63 = trunc i64 %eq.i6462 to i1, !dbg !129
  br i1 %cond63, label %then64, label %else65, !dbg !129

merge57:                                          ; preds = %merge66, %then55
  %ifval116 = phi i64 [ %concat60, %then55 ], [ %ifval115, %merge66 ], !dbg !120
  br label %merge48, !dbg !120

then64:                                           ; preds = %else56
  %call67 = call i64 @fmt_cr_str(), !dbg !130
  %cr = alloca i64, align 8, !dbg !130
  store i64 %call67, ptr %cr, align 8, !dbg !130
    #dbg_declare(ptr %cr, !93, !DIExpression(), !131)
  %result68 = load i64, ptr %result, align 8, !dbg !132, !tbaa !11
  %concat69 = call i64 @__vela_string_concat(i64 %result68, i64 %call67), !dbg !132
  store i64 %concat69, ptr %result, align 8, !dbg !132, !tbaa !11
  br label %merge66, !dbg !132

else65:                                           ; preds = %else56
  %eq70 = icmp eq i64 %chr26, 116, !dbg !132
  %eq.i6471 = zext i1 %eq70 to i64, !dbg !132
  %cond72 = trunc i64 %eq.i6471 to i1, !dbg !132
  br i1 %cond72, label %then73, label %else74, !dbg !132

merge66:                                          ; preds = %merge75, %then64
  %ifval115 = phi i64 [ %concat69, %then64 ], [ %ifval114, %merge75 ], !dbg !120
  br label %merge57, !dbg !120

then73:                                           ; preds = %else65
  %call76 = call i64 @fmt_tab_str(), !dbg !133
  %tab = alloca i64, align 8, !dbg !133
  store i64 %call76, ptr %tab, align 8, !dbg !133
    #dbg_declare(ptr %tab, !94, !DIExpression(), !134)
  %result77 = load i64, ptr %result, align 8, !dbg !135, !tbaa !11
  %concat78 = call i64 @__vela_string_concat(i64 %result77, i64 %call76), !dbg !135
  store i64 %concat78, ptr %result, align 8, !dbg !135, !tbaa !11
  br label %merge75, !dbg !135

else74:                                           ; preds = %else65
  %eq79 = icmp eq i64 %chr26, 98, !dbg !135
  %eq.i6480 = zext i1 %eq79 to i64, !dbg !135
  %cond81 = trunc i64 %eq.i6480 to i1, !dbg !135
  br i1 %cond81, label %then82, label %else83, !dbg !135

merge75:                                          ; preds = %merge84, %then73
  %ifval114 = phi i64 [ %concat78, %then73 ], [ %ifval113, %merge84 ], !dbg !120
  br label %merge66, !dbg !120

then82:                                           ; preds = %else74
  %result85 = load i64, ptr %result, align 8, !dbg !136, !tbaa !11
  %concat86 = call i64 @__vela_string_concat(i64 %result85, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !136
  store i64 %concat86, ptr %result, align 8, !dbg !136, !tbaa !11
  br label %merge84, !dbg !136

else83:                                           ; preds = %else74
  %eq87 = icmp eq i64 %chr26, 102, !dbg !136
  %eq.i6488 = zext i1 %eq87 to i64, !dbg !136
  %cond89 = trunc i64 %eq.i6488 to i1, !dbg !136
  br i1 %cond89, label %then90, label %else91, !dbg !136

merge84:                                          ; preds = %merge92, %then82
  %ifval113 = phi i64 [ %concat86, %then82 ], [ %ifval112, %merge92 ], !dbg !120
  br label %merge75, !dbg !120

then90:                                           ; preds = %else83
  %result93 = load i64, ptr %result, align 8, !dbg !137, !tbaa !11
  %concat94 = call i64 @__vela_string_concat(i64 %result93, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !137
  store i64 %concat94, ptr %result, align 8, !dbg !137, !tbaa !11
  br label %merge92, !dbg !137

else91:                                           ; preds = %else83
  %eq95 = icmp eq i64 %chr26, 117, !dbg !137
  %eq.i6496 = zext i1 %eq95 to i64, !dbg !137
  %cond97 = trunc i64 %eq.i6496 to i1, !dbg !137
  br i1 %cond97, label %then98, label %else99, !dbg !137

merge92:                                          ; preds = %merge100, %then90
  %ifval112 = phi i64 [ %concat94, %then90 ], [ %ifval111, %merge100 ], !dbg !120
  br label %merge84, !dbg !120

then98:                                           ; preds = %else91
  %p101 = load i64, ptr %p, align 8, !dbg !137, !tbaa !11
  %add102 = add i64 %p101, 4, !dbg !137
  %le = icmp sle i64 %add102, %call, !dbg !137
  %le.i64 = zext i1 %le to i64, !dbg !137
  %cond103 = trunc i64 %le.i64 to i1, !dbg !137
  br i1 %cond103, label %then104, label %else105, !dbg !137

else99:                                           ; preds = %else91
  br label %merge100, !dbg !120

merge100:                                         ; preds = %else99, %merge106
  %ifval111 = phi i64 [ %concat110, %merge106 ], [ 0, %else99 ], !dbg !120
  br label %merge92, !dbg !120

then104:                                          ; preds = %then98
  %p107 = load i64, ptr %p, align 8, !dbg !138, !tbaa !11
  %add108 = add i64 %p107, 4, !dbg !138
  store i64 %add108, ptr %p, align 8, !dbg !138, !tbaa !11
  br label %merge106, !dbg !138

else105:                                          ; preds = %then98
  br label %merge106, !dbg !138

merge106:                                         ; preds = %else105, %then104
  %ifval = phi i64 [ %add108, %then104 ], [ 0, %else105 ], !dbg !138
  %result109 = load i64, ptr %result, align 8, !dbg !120, !tbaa !11
  %concat110 = call i64 @__vela_string_concat(i64 %result109, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !120
  store i64 %concat110, ptr %result, align 8, !dbg !120, !tbaa !11
  br label %merge100, !dbg !120
}

declare i64 @__vela_string_concat(i64, i64)

declare i64 @slice(i64, i64, i64)

define i64 @json_parse_number(i64 %0) !dbg !139 {
entry:
  %input = alloca i64, align 8, !dbg !109
  store i64 %0, ptr %input, align 8, !dbg !109
  %input1 = load i64, ptr %input, align 8, !dbg !146, !tbaa !11
  %call = call i64 @len(i64 %input1), !dbg !146
  %len = alloca i64, align 8, !dbg !146
  store i64 %call, ptr %len, align 8, !dbg !146
    #dbg_declare(ptr %len, !141, !DIExpression(), !147)
  %pos = alloca i64, align 8, !dbg !148
  %input2 = load i64, ptr %input, align 8, !dbg !148, !tbaa !11
  %call3 = call i64 @json_skip_whitespace(i64 %input2, i64 0), !dbg !148
  store i64 %call3, ptr %pos, align 8, !dbg !148, !tbaa !11
    #dbg_declare(ptr %pos, !142, !DIExpression(), !149)
  %pos4 = load i64, ptr %pos, align 8, !dbg !148, !tbaa !11
  %ge = icmp sge i64 %pos4, %call, !dbg !148
  %ge.i64 = zext i1 %ge to i64, !dbg !148
  %cond = trunc i64 %ge.i64 to i1, !dbg !148
  br i1 %cond, label %then, label %else, !dbg !148

then:                                             ; preds = %entry
  ret i64 0, !dbg !150

else:                                             ; preds = %entry
  br label %merge, !dbg !150

merge:                                            ; preds = %else
  %neg = alloca i64, align 8, !dbg !151
  store i64 0, ptr %neg, align 8, !dbg !151, !tbaa !11
    #dbg_declare(ptr %neg, !143, !DIExpression(), !152)
  %input5 = load i64, ptr %input, align 8, !dbg !151, !tbaa !11
  %pos6 = load i64, ptr %pos, align 8, !dbg !151, !tbaa !11
  %chr = call i64 @byte_at(i64 %input5, i64 %pos6), !dbg !151
  %eq = icmp eq i64 %chr, 45, !dbg !151
  %eq.i64 = zext i1 %eq to i64, !dbg !151
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !151
  br i1 %cond7, label %then8, label %else9, !dbg !151

then8:                                            ; preds = %merge
  store i64 1, ptr %neg, align 8, !dbg !153, !tbaa !11
  %pos11 = load i64, ptr %pos, align 8, !dbg !154, !tbaa !11
  %add = add i64 %pos11, 1, !dbg !154
  store i64 %add, ptr %pos, align 8, !dbg !154, !tbaa !11
  br label %merge10, !dbg !154

else9:                                            ; preds = %merge
  br label %merge10, !dbg !154

merge10:                                          ; preds = %else9, %then8
  %ifval = phi i64 [ %add, %then8 ], [ 0, %else9 ], !dbg !154
  %result = alloca i64, align 8, !dbg !155
  store i64 0, ptr %result, align 8, !dbg !155, !tbaa !11
    #dbg_declare(ptr %result, !144, !DIExpression(), !156)
  br label %while.cond, !dbg !157

while.cond:                                       ; preds = %merge22, %merge10
  %pos12 = load i64, ptr %pos, align 8, !dbg !157, !tbaa !11
  %lt = icmp slt i64 %pos12, %call, !dbg !157
  %lt.i64 = zext i1 %lt to i64, !dbg !157
  %cond13 = trunc i64 %lt.i64 to i1, !dbg !157
  br i1 %cond13, label %while.body, label %while.end, !dbg !157

while.body:                                       ; preds = %while.cond
  %input14 = load i64, ptr %input, align 8, !dbg !158, !tbaa !11
  %pos15 = load i64, ptr %pos, align 8, !dbg !158, !tbaa !11
  %chr16 = call i64 @byte_at(i64 %input14, i64 %pos15), !dbg !158
  %b = alloca i64, align 8, !dbg !158
  store i64 %chr16, ptr %b, align 8, !dbg !158
    #dbg_declare(ptr %b, !145, !DIExpression(), !159)
  %ge17 = icmp sge i64 %chr16, 48, !dbg !158
  %ge.i6418 = zext i1 %ge17 to i64, !dbg !158
  %and.l = trunc i64 %ge.i6418 to i1, !dbg !158
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !158

while.end:                                        ; preds = %while.cond
  %neg35 = load i64, ptr %neg, align 8, !dbg !160, !tbaa !11
  %cond36 = trunc i64 %neg35 to i1, !dbg !160
  br i1 %cond36, label %then37, label %else38, !dbg !160

and.rhs:                                          ; preds = %while.body
  %le = icmp sle i64 %chr16, 57, !dbg !158
  %le.i64 = zext i1 %le to i64, !dbg !158
  %and.r = trunc i64 %le.i64 to i1, !dbg !158
  br label %and.merge, !dbg !158

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %le.i64, %and.rhs ], !dbg !158
  %cond19 = trunc i64 %and to i1, !dbg !158
  br i1 %cond19, label %then20, label %else21, !dbg !158

then20:                                           ; preds = %and.merge
  %result23 = load i64, ptr %result, align 8, !dbg !161, !tbaa !11
  %mul = mul i64 %result23, 10, !dbg !161
  %sub = sub i64 %chr16, 48, !dbg !161
  %add24 = add i64 %mul, %sub, !dbg !161
  store i64 %add24, ptr %result, align 8, !dbg !161, !tbaa !11
  %pos25 = load i64, ptr %pos, align 8, !dbg !162, !tbaa !11
  %add26 = add i64 %pos25, 1, !dbg !162
  store i64 %add26, ptr %pos, align 8, !dbg !162, !tbaa !11
  br label %merge22, !dbg !162

else21:                                           ; preds = %and.merge
  %neg27 = load i64, ptr %neg, align 8, !dbg !162, !tbaa !11
  %cond28 = trunc i64 %neg27 to i1, !dbg !162
  br i1 %cond28, label %then29, label %else30, !dbg !162

merge22:                                          ; preds = %then20
  br label %while.cond, !dbg !160

then29:                                           ; preds = %else21
  %result32 = load i64, ptr %result, align 8, !dbg !163, !tbaa !11
  %sub33 = sub i64 0, %result32, !dbg !163
  ret i64 %sub33, !dbg !163

else30:                                           ; preds = %else21
  br label %merge31, !dbg !163

merge31:                                          ; preds = %else30
  %result34 = load i64, ptr %result, align 8, !dbg !160, !tbaa !11
  ret i64 %result34, !dbg !160

then37:                                           ; preds = %while.end
  %result40 = load i64, ptr %result, align 8, !dbg !164, !tbaa !11
  %sub41 = sub i64 0, %result40, !dbg !164
  ret i64 %sub41, !dbg !164

else38:                                           ; preds = %while.end
  br label %merge39, !dbg !164

merge39:                                          ; preds = %else38
  %result42 = load i64, ptr %result, align 8, !dbg !165, !tbaa !11
  ret i64 %result42, !dbg !165
}

define i64 @json_parse_bool(i64 %0) !dbg !166 {
entry:
  %input = alloca i64, align 8, !dbg !165
  store i64 %0, ptr %input, align 8, !dbg !165
  %input1 = load i64, ptr %input, align 8, !dbg !170, !tbaa !11
  %call = call i64 @len(i64 %input1), !dbg !170
  %len = alloca i64, align 8, !dbg !170
  store i64 %call, ptr %len, align 8, !dbg !170
    #dbg_declare(ptr %len, !168, !DIExpression(), !171)
  %pos = alloca i64, align 8, !dbg !172
  %input2 = load i64, ptr %input, align 8, !dbg !172, !tbaa !11
  %call3 = call i64 @json_skip_whitespace(i64 %input2, i64 0), !dbg !172
  store i64 %call3, ptr %pos, align 8, !dbg !172, !tbaa !11
    #dbg_declare(ptr %pos, !169, !DIExpression(), !173)
  %pos4 = load i64, ptr %pos, align 8, !dbg !172, !tbaa !11
  %add = add i64 %pos4, 4, !dbg !172
  %le = icmp sle i64 %add, %call, !dbg !172
  %le.i64 = zext i1 %le to i64, !dbg !172
  %cond = trunc i64 %le.i64 to i1, !dbg !172
  br i1 %cond, label %then, label %else, !dbg !172

then:                                             ; preds = %entry
  %input5 = load i64, ptr %input, align 8, !dbg !172, !tbaa !11
  %pos6 = load i64, ptr %pos, align 8, !dbg !172, !tbaa !11
  %pos7 = load i64, ptr %pos, align 8, !dbg !172, !tbaa !11
  %add8 = add i64 %pos7, 4, !dbg !172
  %call9 = call i64 @slice(i64 %input5, i64 %pos6, i64 %add8), !dbg !172
  %streq = call i64 @str_eq(i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !172
  %cond10 = trunc i64 %streq to i1, !dbg !172
  br i1 %cond10, label %then11, label %else12, !dbg !172

else:                                             ; preds = %entry
  br label %merge, !dbg !174

merge:                                            ; preds = %else, %merge13
  %ifval = phi i64 [ 0, %merge13 ], [ 0, %else ], !dbg !174
  ret i64 0, !dbg !175

then11:                                           ; preds = %then
  ret i64 1, !dbg !174

else12:                                           ; preds = %then
  br label %merge13, !dbg !174

merge13:                                          ; preds = %else12
  br label %merge, !dbg !174
}

define i64 @json_validate_string(i64 %0) !dbg !176 {
entry:
  %input = alloca i64, align 8, !dbg !175
  store i64 %0, ptr %input, align 8, !dbg !175
  %input1 = load i64, ptr %input, align 8, !dbg !182, !tbaa !11
  %call = call i64 @len(i64 %input1), !dbg !182
  %len = alloca i64, align 8, !dbg !182
  store i64 %call, ptr %len, align 8, !dbg !182
    #dbg_declare(ptr %len, !178, !DIExpression(), !183)
  %pos = alloca i64, align 8, !dbg !184
  %input2 = load i64, ptr %input, align 8, !dbg !184, !tbaa !11
  %call3 = call i64 @json_skip_whitespace(i64 %input2, i64 0), !dbg !184
  store i64 %call3, ptr %pos, align 8, !dbg !184, !tbaa !11
    #dbg_declare(ptr %pos, !179, !DIExpression(), !185)
  %pos4 = load i64, ptr %pos, align 8, !dbg !184, !tbaa !11
  %ge = icmp sge i64 %pos4, %call, !dbg !184
  %ge.i64 = zext i1 %ge to i64, !dbg !184
  %cond = trunc i64 %ge.i64 to i1, !dbg !184
  br i1 %cond, label %then, label %else, !dbg !184

then:                                             ; preds = %entry
  ret i64 0, !dbg !186

else:                                             ; preds = %entry
  br label %merge, !dbg !186

merge:                                            ; preds = %else
  %input5 = load i64, ptr %input, align 8, !dbg !186, !tbaa !11
  %pos6 = load i64, ptr %pos, align 8, !dbg !186, !tbaa !11
  %chr = call i64 @byte_at(i64 %input5, i64 %pos6), !dbg !186
  %ne = icmp ne i64 %chr, 34, !dbg !186
  %ne.i64 = zext i1 %ne to i64, !dbg !186
  %cond7 = trunc i64 %ne.i64 to i1, !dbg !186
  br i1 %cond7, label %then8, label %else9, !dbg !186

then8:                                            ; preds = %merge
  ret i64 0, !dbg !187

else9:                                            ; preds = %merge
  br label %merge10, !dbg !187

merge10:                                          ; preds = %else9
  %pos11 = load i64, ptr %pos, align 8, !dbg !188, !tbaa !11
  %add = add i64 %pos11, 1, !dbg !188
  store i64 %add, ptr %pos, align 8, !dbg !188, !tbaa !11
  br label %while.cond, !dbg !189

while.cond:                                       ; preds = %merge26, %merge10
  %pos12 = load i64, ptr %pos, align 8, !dbg !189, !tbaa !11
  %lt = icmp slt i64 %pos12, %call, !dbg !189
  %lt.i64 = zext i1 %lt to i64, !dbg !189
  %cond13 = trunc i64 %lt.i64 to i1, !dbg !189
  br i1 %cond13, label %while.body, label %while.end, !dbg !189

while.body:                                       ; preds = %while.cond
  %input14 = load i64, ptr %input, align 8, !dbg !190, !tbaa !11
  %pos15 = load i64, ptr %pos, align 8, !dbg !190, !tbaa !11
  %chr16 = call i64 @byte_at(i64 %input14, i64 %pos15), !dbg !190
  %b = alloca i64, align 8, !dbg !190
  store i64 %chr16, ptr %b, align 8, !dbg !190
    #dbg_declare(ptr %b, !180, !DIExpression(), !191)
  %eq = icmp eq i64 %chr16, 34, !dbg !190
  %eq.i64 = zext i1 %eq to i64, !dbg !190
  %cond17 = trunc i64 %eq.i64 to i1, !dbg !190
  br i1 %cond17, label %then18, label %else19, !dbg !190

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !192

then18:                                           ; preds = %while.body
  ret i64 1, !dbg !193

else19:                                           ; preds = %while.body
  br label %merge20, !dbg !193

merge20:                                          ; preds = %else19
  %eq21 = icmp eq i64 %chr16, 92, !dbg !193
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !193
  %cond23 = trunc i64 %eq.i6422 to i1, !dbg !193
  br i1 %cond23, label %then24, label %else25, !dbg !193

then24:                                           ; preds = %merge20
  %pos27 = load i64, ptr %pos, align 8, !dbg !194, !tbaa !11
  %add28 = add i64 %pos27, 1, !dbg !194
  store i64 %add28, ptr %pos, align 8, !dbg !194, !tbaa !11
  %pos29 = load i64, ptr %pos, align 8, !dbg !194, !tbaa !11
  %ge30 = icmp sge i64 %pos29, %call, !dbg !194
  %ge.i6431 = zext i1 %ge30 to i64, !dbg !194
  %cond32 = trunc i64 %ge.i6431 to i1, !dbg !194
  br i1 %cond32, label %then33, label %else34, !dbg !194

else25:                                           ; preds = %merge20
  %lt60 = icmp slt i64 %chr16, 32, !dbg !195
  %lt.i6461 = zext i1 %lt60 to i64, !dbg !195
  %cond62 = trunc i64 %lt.i6461 to i1, !dbg !195
  br i1 %cond62, label %then63, label %else64, !dbg !195

merge26:                                          ; preds = %merge65, %merge44
  %ifval66 = phi i64 [ %ifval, %merge44 ], [ 0, %merge65 ], !dbg !196
  %pos67 = load i64, ptr %pos, align 8, !dbg !197, !tbaa !11
  %add68 = add i64 %pos67, 1, !dbg !197
  store i64 %add68, ptr %pos, align 8, !dbg !197, !tbaa !11
  br label %while.cond, !dbg !197

then33:                                           ; preds = %then24
  ret i64 0, !dbg !198

else34:                                           ; preds = %then24
  br label %merge35, !dbg !198

merge35:                                          ; preds = %else34
  %input36 = load i64, ptr %input, align 8, !dbg !199, !tbaa !11
  %pos37 = load i64, ptr %pos, align 8, !dbg !199, !tbaa !11
  %chr38 = call i64 @byte_at(i64 %input36, i64 %pos37), !dbg !199
  %esc = alloca i64, align 8, !dbg !199
  store i64 %chr38, ptr %esc, align 8, !dbg !199
    #dbg_declare(ptr %esc, !181, !DIExpression(), !200)
  %eq39 = icmp eq i64 %chr38, 117, !dbg !199
  %eq.i6440 = zext i1 %eq39 to i64, !dbg !199
  %cond41 = trunc i64 %eq.i6440 to i1, !dbg !199
  br i1 %cond41, label %then42, label %else43, !dbg !199

then42:                                           ; preds = %merge35
  %pos45 = load i64, ptr %pos, align 8, !dbg !199, !tbaa !11
  %add46 = add i64 %pos45, 4, !dbg !199
  %ge47 = icmp sge i64 %add46, %call, !dbg !199
  %ge.i6448 = zext i1 %ge47 to i64, !dbg !199
  %cond49 = trunc i64 %ge.i6448 to i1, !dbg !199
  br i1 %cond49, label %then50, label %else51, !dbg !199

else43:                                           ; preds = %merge35
  %call55 = call i64 @json_is_valid_escape(i64 %chr38), !dbg !201
  %not.cmp = icmp eq i64 %call55, 0, !dbg !201
  %not = zext i1 %not.cmp to i64, !dbg !201
  %cond56 = trunc i64 %not to i1, !dbg !201
  br i1 %cond56, label %then57, label %else58, !dbg !201

merge44:                                          ; preds = %merge59, %merge52
  %ifval = phi i64 [ %add54, %merge52 ], [ 0, %merge59 ], !dbg !195
  br label %merge26, !dbg !195

then50:                                           ; preds = %then42
  ret i64 0, !dbg !202

else51:                                           ; preds = %then42
  br label %merge52, !dbg !202

merge52:                                          ; preds = %else51
  %pos53 = load i64, ptr %pos, align 8, !dbg !201, !tbaa !11
  %add54 = add i64 %pos53, 4, !dbg !201
  store i64 %add54, ptr %pos, align 8, !dbg !201, !tbaa !11
  br label %merge44, !dbg !201

then57:                                           ; preds = %else43
  ret i64 0, !dbg !195

else58:                                           ; preds = %else43
  br label %merge59, !dbg !195

merge59:                                          ; preds = %else58
  br label %merge44, !dbg !195

then63:                                           ; preds = %else25
  ret i64 0, !dbg !196

else64:                                           ; preds = %else25
  br label %merge65, !dbg !196

merge65:                                          ; preds = %else64
  br label %merge26, !dbg !196
}

define i64 @json_detect_type(i64 %0) !dbg !203 {
entry:
  %input = alloca i64, align 8, !dbg !192
  store i64 %0, ptr %input, align 8, !dbg !192
  %input1 = load i64, ptr %input, align 8, !dbg !208, !tbaa !11
  %call = call i64 @len(i64 %input1), !dbg !208
  %len = alloca i64, align 8, !dbg !208
  store i64 %call, ptr %len, align 8, !dbg !208
    #dbg_declare(ptr %len, !205, !DIExpression(), !209)
  %pos = alloca i64, align 8, !dbg !210
  %input2 = load i64, ptr %input, align 8, !dbg !210, !tbaa !11
  %call3 = call i64 @json_skip_whitespace(i64 %input2, i64 0), !dbg !210
  store i64 %call3, ptr %pos, align 8, !dbg !210, !tbaa !11
    #dbg_declare(ptr %pos, !206, !DIExpression(), !211)
  %pos4 = load i64, ptr %pos, align 8, !dbg !210, !tbaa !11
  %ge = icmp sge i64 %pos4, %call, !dbg !210
  %ge.i64 = zext i1 %ge to i64, !dbg !210
  %cond = trunc i64 %ge.i64 to i1, !dbg !210
  br i1 %cond, label %then, label %else, !dbg !210

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !212

else:                                             ; preds = %entry
  br label %merge, !dbg !212

merge:                                            ; preds = %else
  %input5 = load i64, ptr %input, align 8, !dbg !213, !tbaa !11
  %pos6 = load i64, ptr %pos, align 8, !dbg !213, !tbaa !11
  %chr = call i64 @byte_at(i64 %input5, i64 %pos6), !dbg !213
  %b = alloca i64, align 8, !dbg !213
  store i64 %chr, ptr %b, align 8, !dbg !213
    #dbg_declare(ptr %b, !207, !DIExpression(), !214)
  %eq = icmp eq i64 %chr, 34, !dbg !213
  %eq.i64 = zext i1 %eq to i64, !dbg !213
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !213
  br i1 %cond7, label %then8, label %else9, !dbg !213

then8:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !215

else9:                                            ; preds = %merge
  br label %merge10, !dbg !215

merge10:                                          ; preds = %else9
  %eq11 = icmp eq i64 %chr, 123, !dbg !215
  %eq.i6412 = zext i1 %eq11 to i64, !dbg !215
  %cond13 = trunc i64 %eq.i6412 to i1, !dbg !215
  br i1 %cond13, label %then14, label %else15, !dbg !215

then14:                                           ; preds = %merge10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !216

else15:                                           ; preds = %merge10
  br label %merge16, !dbg !216

merge16:                                          ; preds = %else15
  %eq17 = icmp eq i64 %chr, 91, !dbg !216
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !216
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !216
  br i1 %cond19, label %then20, label %else21, !dbg !216

then20:                                           ; preds = %merge16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !217

else21:                                           ; preds = %merge16
  br label %merge22, !dbg !217

merge22:                                          ; preds = %else21
  %eq23 = icmp eq i64 %chr, 116, !dbg !217
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !217
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !217
  br i1 %cond25, label %then26, label %else27, !dbg !217

then26:                                           ; preds = %merge22
  %pos29 = load i64, ptr %pos, align 8, !dbg !217, !tbaa !11
  %add = add i64 %pos29, 4, !dbg !217
  %le = icmp sle i64 %add, %call, !dbg !217
  %le.i64 = zext i1 %le to i64, !dbg !217
  %cond30 = trunc i64 %le.i64 to i1, !dbg !217
  br i1 %cond30, label %then31, label %else32, !dbg !217

else27:                                           ; preds = %merge22
  br label %merge28, !dbg !218

merge28:                                          ; preds = %else27, %merge33
  %ifval43 = phi i64 [ %ifval, %merge33 ], [ 0, %else27 ], !dbg !218
  %eq44 = icmp eq i64 %chr, 102, !dbg !218
  %eq.i6445 = zext i1 %eq44 to i64, !dbg !218
  %cond46 = trunc i64 %eq.i6445 to i1, !dbg !218
  br i1 %cond46, label %then47, label %else48, !dbg !218

then31:                                           ; preds = %then26
  %input34 = load i64, ptr %input, align 8, !dbg !217, !tbaa !11
  %pos35 = load i64, ptr %pos, align 8, !dbg !217, !tbaa !11
  %pos36 = load i64, ptr %pos, align 8, !dbg !217, !tbaa !11
  %add37 = add i64 %pos36, 4, !dbg !217
  %call38 = call i64 @slice(i64 %input34, i64 %pos35, i64 %add37), !dbg !217
  %streq = call i64 @str_eq(i64 %call38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !217
  %cond39 = trunc i64 %streq to i1, !dbg !217
  br i1 %cond39, label %then40, label %else41, !dbg !217

else32:                                           ; preds = %then26
  br label %merge33, !dbg !218

merge33:                                          ; preds = %else32, %merge42
  %ifval = phi i64 [ 0, %merge42 ], [ 0, %else32 ], !dbg !218
  br label %merge28, !dbg !218

then40:                                           ; preds = %then31
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !218

else41:                                           ; preds = %then31
  br label %merge42, !dbg !218

merge42:                                          ; preds = %else41
  br label %merge33, !dbg !218

then47:                                           ; preds = %merge28
  %pos50 = load i64, ptr %pos, align 8, !dbg !218, !tbaa !11
  %add51 = add i64 %pos50, 5, !dbg !218
  %le52 = icmp sle i64 %add51, %call, !dbg !218
  %le.i6453 = zext i1 %le52 to i64, !dbg !218
  %cond54 = trunc i64 %le.i6453 to i1, !dbg !218
  br i1 %cond54, label %then55, label %else56, !dbg !218

else48:                                           ; preds = %merge28
  br label %merge49, !dbg !219

merge49:                                          ; preds = %else48, %merge57
  %ifval69 = phi i64 [ %ifval68, %merge57 ], [ 0, %else48 ], !dbg !219
  %eq70 = icmp eq i64 %chr, 110, !dbg !219
  %eq.i6471 = zext i1 %eq70 to i64, !dbg !219
  %cond72 = trunc i64 %eq.i6471 to i1, !dbg !219
  br i1 %cond72, label %then73, label %else74, !dbg !219

then55:                                           ; preds = %then47
  %input58 = load i64, ptr %input, align 8, !dbg !218, !tbaa !11
  %pos59 = load i64, ptr %pos, align 8, !dbg !218, !tbaa !11
  %pos60 = load i64, ptr %pos, align 8, !dbg !218, !tbaa !11
  %add61 = add i64 %pos60, 5, !dbg !218
  %call62 = call i64 @slice(i64 %input58, i64 %pos59, i64 %add61), !dbg !218
  %streq63 = call i64 @str_eq(i64 %call62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !218
  %cond64 = trunc i64 %streq63 to i1, !dbg !218
  br i1 %cond64, label %then65, label %else66, !dbg !218

else56:                                           ; preds = %then47
  br label %merge57, !dbg !219

merge57:                                          ; preds = %else56, %merge67
  %ifval68 = phi i64 [ 0, %merge67 ], [ 0, %else56 ], !dbg !219
  br label %merge49, !dbg !219

then65:                                           ; preds = %then55
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !219

else66:                                           ; preds = %then55
  br label %merge67, !dbg !219

merge67:                                          ; preds = %else66
  br label %merge57, !dbg !219

then73:                                           ; preds = %merge49
  %pos76 = load i64, ptr %pos, align 8, !dbg !219, !tbaa !11
  %add77 = add i64 %pos76, 4, !dbg !219
  %le78 = icmp sle i64 %add77, %call, !dbg !219
  %le.i6479 = zext i1 %le78 to i64, !dbg !219
  %cond80 = trunc i64 %le.i6479 to i1, !dbg !219
  br i1 %cond80, label %then81, label %else82, !dbg !219

else74:                                           ; preds = %merge49
  br label %merge75, !dbg !220

merge75:                                          ; preds = %else74, %merge83
  %ifval95 = phi i64 [ %ifval94, %merge83 ], [ 0, %else74 ], !dbg !220
  %eq96 = icmp eq i64 %chr, 45, !dbg !220
  %eq.i6497 = zext i1 %eq96 to i64, !dbg !220
  %cond98 = trunc i64 %eq.i6497 to i1, !dbg !220
  br i1 %cond98, label %then99, label %else100, !dbg !220

then81:                                           ; preds = %then73
  %input84 = load i64, ptr %input, align 8, !dbg !219, !tbaa !11
  %pos85 = load i64, ptr %pos, align 8, !dbg !219, !tbaa !11
  %pos86 = load i64, ptr %pos, align 8, !dbg !219, !tbaa !11
  %add87 = add i64 %pos86, 4, !dbg !219
  %call88 = call i64 @slice(i64 %input84, i64 %pos85, i64 %add87), !dbg !219
  %streq89 = call i64 @str_eq(i64 %call88, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !219
  %cond90 = trunc i64 %streq89 to i1, !dbg !219
  br i1 %cond90, label %then91, label %else92, !dbg !219

else82:                                           ; preds = %then73
  br label %merge83, !dbg !220

merge83:                                          ; preds = %else82, %merge93
  %ifval94 = phi i64 [ 0, %merge93 ], [ 0, %else82 ], !dbg !220
  br label %merge75, !dbg !220

then91:                                           ; preds = %then81
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !220

else92:                                           ; preds = %then81
  br label %merge93, !dbg !220

merge93:                                          ; preds = %else92
  br label %merge83, !dbg !220

then99:                                           ; preds = %merge75
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !221

else100:                                          ; preds = %merge75
  br label %merge101, !dbg !221

merge101:                                         ; preds = %else100
  %ge102 = icmp sge i64 %chr, 48, !dbg !221
  %ge.i64103 = zext i1 %ge102 to i64, !dbg !221
  %and.l = trunc i64 %ge.i64103 to i1, !dbg !221
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !221

and.rhs:                                          ; preds = %merge101
  %le104 = icmp sle i64 %chr, 57, !dbg !221
  %le.i64105 = zext i1 %le104 to i64, !dbg !221
  %and.r = trunc i64 %le.i64105 to i1, !dbg !221
  br label %and.merge, !dbg !221

and.merge:                                        ; preds = %and.rhs, %merge101
  %and = phi i64 [ 0, %merge101 ], [ %le.i64105, %and.rhs ], !dbg !221
  %cond106 = trunc i64 %and to i1, !dbg !221
  br i1 %cond106, label %then107, label %else108, !dbg !221

then107:                                          ; preds = %and.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !222

else108:                                          ; preds = %and.merge
  br label %merge109, !dbg !222

merge109:                                         ; preds = %else108
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !223
}

define i64 @json_object_get(i64 %0, i64 %1) !dbg !224 {
entry:
  %input = alloca i64, align 8, !dbg !223
  store i64 %0, ptr %input, align 8, !dbg !223
  %key = alloca i64, align 8, !dbg !223
  store i64 %1, ptr %key, align 8, !dbg !223
  %input1 = load i64, ptr %input, align 8, !dbg !232, !tbaa !11
  %call = call i64 @len(i64 %input1), !dbg !232
  %len = alloca i64, align 8, !dbg !232
  store i64 %call, ptr %len, align 8, !dbg !232
    #dbg_declare(ptr %len, !226, !DIExpression(), !233)
  %p = alloca i64, align 8, !dbg !234
  %input2 = load i64, ptr %input, align 8, !dbg !234, !tbaa !11
  %call3 = call i64 @json_skip_whitespace(i64 %input2, i64 0), !dbg !234
  store i64 %call3, ptr %p, align 8, !dbg !234, !tbaa !11
    #dbg_declare(ptr %p, !227, !DIExpression(), !235)
  %p4 = load i64, ptr %p, align 8, !dbg !234, !tbaa !11
  %ge = icmp sge i64 %p4, %call, !dbg !234
  %ge.i64 = zext i1 %ge to i64, !dbg !234
  %or.l = trunc i64 %ge.i64 to i1, !dbg !234
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !234

or.rhs:                                           ; preds = %entry
  %input5 = load i64, ptr %input, align 8, !dbg !234, !tbaa !11
  %p6 = load i64, ptr %p, align 8, !dbg !234, !tbaa !11
  %chr = call i64 @byte_at(i64 %input5, i64 %p6), !dbg !234
  %ne = icmp ne i64 %chr, 123, !dbg !234
  %ne.i64 = zext i1 %ne to i64, !dbg !234
  br label %or.merge, !dbg !234

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ne.i64, %or.rhs ], !dbg !234
  %cond = trunc i64 %or to i1, !dbg !234
  br i1 %cond, label %then, label %else, !dbg !234

then:                                             ; preds = %or.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), !dbg !236

else:                                             ; preds = %or.merge
  br label %merge, !dbg !236

merge:                                            ; preds = %else
  %p7 = load i64, ptr %p, align 8, !dbg !237, !tbaa !11
  %add = add i64 %p7, 1, !dbg !237
  store i64 %add, ptr %p, align 8, !dbg !237, !tbaa !11
  br label %while.cond, !dbg !238

while.cond:                                       ; preds = %merge98, %merge
  %p8 = load i64, ptr %p, align 8, !dbg !238, !tbaa !11
  %lt = icmp slt i64 %p8, %call, !dbg !238
  %lt.i64 = zext i1 %lt to i64, !dbg !238
  %cond9 = trunc i64 %lt.i64 to i1, !dbg !238
  br i1 %cond9, label %while.body, label %while.end, !dbg !238

while.body:                                       ; preds = %while.cond
  %input10 = load i64, ptr %input, align 8, !dbg !239, !tbaa !11
  %p11 = load i64, ptr %p, align 8, !dbg !239, !tbaa !11
  %call12 = call i64 @json_skip_whitespace(i64 %input10, i64 %p11), !dbg !239
  store i64 %call12, ptr %p, align 8, !dbg !239, !tbaa !11
  %p13 = load i64, ptr %p, align 8, !dbg !239, !tbaa !11
  %ge14 = icmp sge i64 %p13, %call, !dbg !239
  %ge.i6415 = zext i1 %ge14 to i64, !dbg !239
  %cond16 = trunc i64 %ge.i6415 to i1, !dbg !239
  br i1 %cond16, label %then17, label %else18, !dbg !239

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), !dbg !240

then17:                                           ; preds = %while.body
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !241

else18:                                           ; preds = %while.body
  br label %merge19, !dbg !241

merge19:                                          ; preds = %else18
  %input20 = load i64, ptr %input, align 8, !dbg !241, !tbaa !11
  %p21 = load i64, ptr %p, align 8, !dbg !241, !tbaa !11
  %chr22 = call i64 @byte_at(i64 %input20, i64 %p21), !dbg !241
  %eq = icmp eq i64 %chr22, 125, !dbg !241
  %eq.i64 = zext i1 %eq to i64, !dbg !241
  %cond23 = trunc i64 %eq.i64 to i1, !dbg !241
  br i1 %cond23, label %then24, label %else25, !dbg !241

then24:                                           ; preds = %merge19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), !dbg !242

else25:                                           ; preds = %merge19
  br label %merge26, !dbg !242

merge26:                                          ; preds = %else25
  %input27 = load i64, ptr %input, align 8, !dbg !242, !tbaa !11
  %p28 = load i64, ptr %p, align 8, !dbg !242, !tbaa !11
  %chr29 = call i64 @byte_at(i64 %input27, i64 %p28), !dbg !242
  %ne30 = icmp ne i64 %chr29, 34, !dbg !242
  %ne.i6431 = zext i1 %ne30 to i64, !dbg !242
  %cond32 = trunc i64 %ne.i6431 to i1, !dbg !242
  br i1 %cond32, label %then33, label %else34, !dbg !242

then33:                                           ; preds = %merge26
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), !dbg !243

else34:                                           ; preds = %merge26
  br label %merge35, !dbg !243

merge35:                                          ; preds = %else34
  %input36 = load i64, ptr %input, align 8, !dbg !244, !tbaa !11
  %p37 = load i64, ptr %p, align 8, !dbg !244, !tbaa !11
  %call38 = call i64 @json_skip_string(i64 %input36, i64 %p37), !dbg !244
  %kend = alloca i64, align 8, !dbg !244
  store i64 %call38, ptr %kend, align 8, !dbg !244
    #dbg_declare(ptr %kend, !228, !DIExpression(), !245)
  %input39 = load i64, ptr %input, align 8, !dbg !246, !tbaa !11
  %p40 = load i64, ptr %p, align 8, !dbg !246, !tbaa !11
  %add41 = add i64 %p40, 1, !dbg !246
  %sub = sub i64 %call38, 1, !dbg !246
  %call42 = call i64 @slice(i64 %input39, i64 %add41, i64 %sub), !dbg !246
  %k = alloca i64, align 8, !dbg !246
  store i64 %call42, ptr %k, align 8, !dbg !246
    #dbg_declare(ptr %k, !229, !DIExpression(), !247)
  store i64 %call38, ptr %p, align 8, !dbg !248, !tbaa !11
  %input43 = load i64, ptr %input, align 8, !dbg !249, !tbaa !11
  %p44 = load i64, ptr %p, align 8, !dbg !249, !tbaa !11
  %call45 = call i64 @json_skip_whitespace(i64 %input43, i64 %p44), !dbg !249
  store i64 %call45, ptr %p, align 8, !dbg !249, !tbaa !11
  %p46 = load i64, ptr %p, align 8, !dbg !249, !tbaa !11
  %ge47 = icmp sge i64 %p46, %call, !dbg !249
  %ge.i6448 = zext i1 %ge47 to i64, !dbg !249
  %or.l49 = trunc i64 %ge.i6448 to i1, !dbg !249
  br i1 %or.l49, label %or.merge51, label %or.rhs50, !dbg !249

or.rhs50:                                         ; preds = %merge35
  %input52 = load i64, ptr %input, align 8, !dbg !249, !tbaa !11
  %p53 = load i64, ptr %p, align 8, !dbg !249, !tbaa !11
  %chr54 = call i64 @byte_at(i64 %input52, i64 %p53), !dbg !249
  %ne55 = icmp ne i64 %chr54, 58, !dbg !249
  %ne.i6456 = zext i1 %ne55 to i64, !dbg !249
  br label %or.merge51, !dbg !249

or.merge51:                                       ; preds = %or.rhs50, %merge35
  %or57 = phi i64 [ 1, %merge35 ], [ %ne.i6456, %or.rhs50 ], !dbg !249
  %cond58 = trunc i64 %or57 to i1, !dbg !249
  br i1 %cond58, label %then59, label %else60, !dbg !249

then59:                                           ; preds = %or.merge51
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), !dbg !250

else60:                                           ; preds = %or.merge51
  br label %merge61, !dbg !250

merge61:                                          ; preds = %else60
  %p62 = load i64, ptr %p, align 8, !dbg !251, !tbaa !11
  %add63 = add i64 %p62, 1, !dbg !251
  store i64 %add63, ptr %p, align 8, !dbg !251, !tbaa !11
  %input64 = load i64, ptr %input, align 8, !dbg !252, !tbaa !11
  %p65 = load i64, ptr %p, align 8, !dbg !252, !tbaa !11
  %call66 = call i64 @json_skip_whitespace(i64 %input64, i64 %p65), !dbg !252
  store i64 %call66, ptr %p, align 8, !dbg !252, !tbaa !11
  %key67 = load i64, ptr %key, align 8, !dbg !252, !tbaa !11
  %call68 = call i64 @str_eq(i64 %call42, i64 %key67), !dbg !252
  %eq69 = icmp eq i64 %call68, 1, !dbg !252
  %eq.i6470 = zext i1 %eq69 to i64, !dbg !252
  %cond71 = trunc i64 %eq.i6470 to i1, !dbg !252
  br i1 %cond71, label %then72, label %else73, !dbg !252

then72:                                           ; preds = %merge61
  %p75 = load i64, ptr %p, align 8, !dbg !253, !tbaa !11
  %val_start = alloca i64, align 8, !dbg !253
  store i64 %p75, ptr %val_start, align 8, !dbg !253
    #dbg_declare(ptr %val_start, !230, !DIExpression(), !254)
  %input76 = load i64, ptr %input, align 8, !dbg !255, !tbaa !11
  %p77 = load i64, ptr %p, align 8, !dbg !255, !tbaa !11
  %call78 = call i64 @json_skip_value(i64 %input76, i64 %p77), !dbg !255
  %val_end = alloca i64, align 8, !dbg !255
  store i64 %call78, ptr %val_end, align 8, !dbg !255
    #dbg_declare(ptr %val_end, !231, !DIExpression(), !256)
  %input79 = load i64, ptr %input, align 8, !dbg !257, !tbaa !11
  %call80 = call i64 @slice(i64 %input79, i64 %p75, i64 %call78), !dbg !257
  ret i64 %call80, !dbg !257

else73:                                           ; preds = %merge61
  br label %merge74, !dbg !257

merge74:                                          ; preds = %else73
  %input81 = load i64, ptr %input, align 8, !dbg !258, !tbaa !11
  %p82 = load i64, ptr %p, align 8, !dbg !258, !tbaa !11
  %call83 = call i64 @json_skip_value(i64 %input81, i64 %p82), !dbg !258
  store i64 %call83, ptr %p, align 8, !dbg !258, !tbaa !11
  %input84 = load i64, ptr %input, align 8, !dbg !259, !tbaa !11
  %p85 = load i64, ptr %p, align 8, !dbg !259, !tbaa !11
  %call86 = call i64 @json_skip_whitespace(i64 %input84, i64 %p85), !dbg !259
  store i64 %call86, ptr %p, align 8, !dbg !259, !tbaa !11
  %p87 = load i64, ptr %p, align 8, !dbg !259, !tbaa !11
  %lt88 = icmp slt i64 %p87, %call, !dbg !259
  %lt.i6489 = zext i1 %lt88 to i64, !dbg !259
  %and.l = trunc i64 %lt.i6489 to i1, !dbg !259
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !259

and.rhs:                                          ; preds = %merge74
  %input90 = load i64, ptr %input, align 8, !dbg !259, !tbaa !11
  %p91 = load i64, ptr %p, align 8, !dbg !259, !tbaa !11
  %chr92 = call i64 @byte_at(i64 %input90, i64 %p91), !dbg !259
  %eq93 = icmp eq i64 %chr92, 44, !dbg !259
  %eq.i6494 = zext i1 %eq93 to i64, !dbg !259
  %and.r = trunc i64 %eq.i6494 to i1, !dbg !259
  br label %and.merge, !dbg !259

and.merge:                                        ; preds = %and.rhs, %merge74
  %and = phi i64 [ 0, %merge74 ], [ %eq.i6494, %and.rhs ], !dbg !259
  %cond95 = trunc i64 %and to i1, !dbg !259
  br i1 %cond95, label %then96, label %else97, !dbg !259

then96:                                           ; preds = %and.merge
  %p99 = load i64, ptr %p, align 8, !dbg !260, !tbaa !11
  %add100 = add i64 %p99, 1, !dbg !260
  store i64 %add100, ptr %p, align 8, !dbg !260, !tbaa !11
  br label %merge98, !dbg !260

else97:                                           ; preds = %and.merge
  br label %merge98, !dbg !260

merge98:                                          ; preds = %else97, %then96
  %ifval = phi i64 [ %add100, %then96 ], [ 0, %else97 ], !dbg !260
  br label %while.cond, !dbg !260
}

define i64 @json_object_count(i64 %0) !dbg !261 {
entry:
  %input = alloca i64, align 8, !dbg !240
  store i64 %0, ptr %input, align 8, !dbg !240
  %input1 = load i64, ptr %input, align 8, !dbg !266, !tbaa !11
  %call = call i64 @len(i64 %input1), !dbg !266
  %len = alloca i64, align 8, !dbg !266
  store i64 %call, ptr %len, align 8, !dbg !266
    #dbg_declare(ptr %len, !263, !DIExpression(), !267)
  %p = alloca i64, align 8, !dbg !268
  %input2 = load i64, ptr %input, align 8, !dbg !268, !tbaa !11
  %call3 = call i64 @json_skip_whitespace(i64 %input2, i64 0), !dbg !268
  store i64 %call3, ptr %p, align 8, !dbg !268, !tbaa !11
    #dbg_declare(ptr %p, !264, !DIExpression(), !269)
  %p4 = load i64, ptr %p, align 8, !dbg !268, !tbaa !11
  %ge = icmp sge i64 %p4, %call, !dbg !268
  %ge.i64 = zext i1 %ge to i64, !dbg !268
  %or.l = trunc i64 %ge.i64 to i1, !dbg !268
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !268

or.rhs:                                           ; preds = %entry
  %input5 = load i64, ptr %input, align 8, !dbg !268, !tbaa !11
  %p6 = load i64, ptr %p, align 8, !dbg !268, !tbaa !11
  %chr = call i64 @byte_at(i64 %input5, i64 %p6), !dbg !268
  %ne = icmp ne i64 %chr, 123, !dbg !268
  %ne.i64 = zext i1 %ne to i64, !dbg !268
  br label %or.merge, !dbg !268

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ne.i64, %or.rhs ], !dbg !268
  %cond = trunc i64 %or to i1, !dbg !268
  br i1 %cond, label %then, label %else, !dbg !268

then:                                             ; preds = %or.merge
  ret i64 0, !dbg !270

else:                                             ; preds = %or.merge
  br label %merge, !dbg !270

merge:                                            ; preds = %else
  %p7 = load i64, ptr %p, align 8, !dbg !271, !tbaa !11
  %add = add i64 %p7, 1, !dbg !271
  store i64 %add, ptr %p, align 8, !dbg !271, !tbaa !11
  %input8 = load i64, ptr %input, align 8, !dbg !272, !tbaa !11
  %p9 = load i64, ptr %p, align 8, !dbg !272, !tbaa !11
  %call10 = call i64 @json_skip_whitespace(i64 %input8, i64 %p9), !dbg !272
  store i64 %call10, ptr %p, align 8, !dbg !272, !tbaa !11
  %p11 = load i64, ptr %p, align 8, !dbg !272, !tbaa !11
  %lt = icmp slt i64 %p11, %call, !dbg !272
  %lt.i64 = zext i1 %lt to i64, !dbg !272
  %and.l = trunc i64 %lt.i64 to i1, !dbg !272
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !272

and.rhs:                                          ; preds = %merge
  %input12 = load i64, ptr %input, align 8, !dbg !272, !tbaa !11
  %p13 = load i64, ptr %p, align 8, !dbg !272, !tbaa !11
  %chr14 = call i64 @byte_at(i64 %input12, i64 %p13), !dbg !272
  %eq = icmp eq i64 %chr14, 125, !dbg !272
  %eq.i64 = zext i1 %eq to i64, !dbg !272
  %and.r = trunc i64 %eq.i64 to i1, !dbg !272
  br label %and.merge, !dbg !272

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %eq.i64, %and.rhs ], !dbg !272
  %cond15 = trunc i64 %and to i1, !dbg !272
  br i1 %cond15, label %then16, label %else17, !dbg !272

then16:                                           ; preds = %and.merge
  ret i64 0, !dbg !273

else17:                                           ; preds = %and.merge
  br label %merge18, !dbg !273

merge18:                                          ; preds = %else17
  %count = alloca i64, align 8, !dbg !274
  store i64 0, ptr %count, align 8, !dbg !274, !tbaa !11
    #dbg_declare(ptr %count, !265, !DIExpression(), !275)
  br label %while.cond, !dbg !276

while.cond:                                       ; preds = %merge102, %merge18
  %p19 = load i64, ptr %p, align 8, !dbg !276, !tbaa !11
  %lt20 = icmp slt i64 %p19, %call, !dbg !276
  %lt.i6421 = zext i1 %lt20 to i64, !dbg !276
  %cond22 = trunc i64 %lt.i6421 to i1, !dbg !276
  br i1 %cond22, label %while.body, label %while.end, !dbg !276

while.body:                                       ; preds = %while.cond
  %input23 = load i64, ptr %input, align 8, !dbg !277, !tbaa !11
  %p24 = load i64, ptr %p, align 8, !dbg !277, !tbaa !11
  %call25 = call i64 @json_skip_whitespace(i64 %input23, i64 %p24), !dbg !277
  store i64 %call25, ptr %p, align 8, !dbg !277, !tbaa !11
  %p26 = load i64, ptr %p, align 8, !dbg !277, !tbaa !11
  %ge27 = icmp sge i64 %p26, %call, !dbg !277
  %ge.i6428 = zext i1 %ge27 to i64, !dbg !277
  %or.l29 = trunc i64 %ge.i6428 to i1, !dbg !277
  br i1 %or.l29, label %or.merge31, label %or.rhs30, !dbg !277

while.end:                                        ; preds = %while.cond
  %count105 = load i64, ptr %count, align 8, !dbg !278, !tbaa !11
  ret i64 %count105, !dbg !278

or.rhs30:                                         ; preds = %while.body
  %input32 = load i64, ptr %input, align 8, !dbg !277, !tbaa !11
  %p33 = load i64, ptr %p, align 8, !dbg !277, !tbaa !11
  %chr34 = call i64 @byte_at(i64 %input32, i64 %p33), !dbg !277
  %eq35 = icmp eq i64 %chr34, 125, !dbg !277
  %eq.i6436 = zext i1 %eq35 to i64, !dbg !277
  br label %or.merge31, !dbg !277

or.merge31:                                       ; preds = %or.rhs30, %while.body
  %or37 = phi i64 [ 1, %while.body ], [ %eq.i6436, %or.rhs30 ], !dbg !277
  %cond38 = trunc i64 %or37 to i1, !dbg !277
  br i1 %cond38, label %then39, label %else40, !dbg !277

then39:                                           ; preds = %or.merge31
  %count42 = load i64, ptr %count, align 8, !dbg !279, !tbaa !11
  ret i64 %count42, !dbg !279

else40:                                           ; preds = %or.merge31
  br label %merge41, !dbg !279

merge41:                                          ; preds = %else40
  %input43 = load i64, ptr %input, align 8, !dbg !279, !tbaa !11
  %p44 = load i64, ptr %p, align 8, !dbg !279, !tbaa !11
  %chr45 = call i64 @byte_at(i64 %input43, i64 %p44), !dbg !279
  %ne46 = icmp ne i64 %chr45, 34, !dbg !279
  %ne.i6447 = zext i1 %ne46 to i64, !dbg !279
  %cond48 = trunc i64 %ne.i6447 to i1, !dbg !279
  br i1 %cond48, label %then49, label %else50, !dbg !279

then49:                                           ; preds = %merge41
  %count52 = load i64, ptr %count, align 8, !dbg !280, !tbaa !11
  ret i64 %count52, !dbg !280

else50:                                           ; preds = %merge41
  br label %merge51, !dbg !280

merge51:                                          ; preds = %else50
  %input53 = load i64, ptr %input, align 8, !dbg !281, !tbaa !11
  %p54 = load i64, ptr %p, align 8, !dbg !281, !tbaa !11
  %call55 = call i64 @json_skip_string(i64 %input53, i64 %p54), !dbg !281
  store i64 %call55, ptr %p, align 8, !dbg !281, !tbaa !11
  %input56 = load i64, ptr %input, align 8, !dbg !282, !tbaa !11
  %p57 = load i64, ptr %p, align 8, !dbg !282, !tbaa !11
  %call58 = call i64 @json_skip_whitespace(i64 %input56, i64 %p57), !dbg !282
  store i64 %call58, ptr %p, align 8, !dbg !282, !tbaa !11
  %p59 = load i64, ptr %p, align 8, !dbg !282, !tbaa !11
  %ge60 = icmp sge i64 %p59, %call, !dbg !282
  %ge.i6461 = zext i1 %ge60 to i64, !dbg !282
  %or.l62 = trunc i64 %ge.i6461 to i1, !dbg !282
  br i1 %or.l62, label %or.merge64, label %or.rhs63, !dbg !282

or.rhs63:                                         ; preds = %merge51
  %input65 = load i64, ptr %input, align 8, !dbg !282, !tbaa !11
  %p66 = load i64, ptr %p, align 8, !dbg !282, !tbaa !11
  %chr67 = call i64 @byte_at(i64 %input65, i64 %p66), !dbg !282
  %ne68 = icmp ne i64 %chr67, 58, !dbg !282
  %ne.i6469 = zext i1 %ne68 to i64, !dbg !282
  br label %or.merge64, !dbg !282

or.merge64:                                       ; preds = %or.rhs63, %merge51
  %or70 = phi i64 [ 1, %merge51 ], [ %ne.i6469, %or.rhs63 ], !dbg !282
  %cond71 = trunc i64 %or70 to i1, !dbg !282
  br i1 %cond71, label %then72, label %else73, !dbg !282

then72:                                           ; preds = %or.merge64
  %count75 = load i64, ptr %count, align 8, !dbg !283, !tbaa !11
  ret i64 %count75, !dbg !283

else73:                                           ; preds = %or.merge64
  br label %merge74, !dbg !283

merge74:                                          ; preds = %else73
  %p76 = load i64, ptr %p, align 8, !dbg !284, !tbaa !11
  %add77 = add i64 %p76, 1, !dbg !284
  store i64 %add77, ptr %p, align 8, !dbg !284, !tbaa !11
  %input78 = load i64, ptr %input, align 8, !dbg !285, !tbaa !11
  %p79 = load i64, ptr %p, align 8, !dbg !285, !tbaa !11
  %call80 = call i64 @json_skip_value(i64 %input78, i64 %p79), !dbg !285
  store i64 %call80, ptr %p, align 8, !dbg !285, !tbaa !11
  %count81 = load i64, ptr %count, align 8, !dbg !286, !tbaa !11
  %add82 = add i64 %count81, 1, !dbg !286
  store i64 %add82, ptr %count, align 8, !dbg !286, !tbaa !11
  %input83 = load i64, ptr %input, align 8, !dbg !287, !tbaa !11
  %p84 = load i64, ptr %p, align 8, !dbg !287, !tbaa !11
  %call85 = call i64 @json_skip_whitespace(i64 %input83, i64 %p84), !dbg !287
  store i64 %call85, ptr %p, align 8, !dbg !287, !tbaa !11
  %p86 = load i64, ptr %p, align 8, !dbg !287, !tbaa !11
  %lt87 = icmp slt i64 %p86, %call, !dbg !287
  %lt.i6488 = zext i1 %lt87 to i64, !dbg !287
  %and.l89 = trunc i64 %lt.i6488 to i1, !dbg !287
  br i1 %and.l89, label %and.rhs90, label %and.merge91, !dbg !287

and.rhs90:                                        ; preds = %merge74
  %input92 = load i64, ptr %input, align 8, !dbg !287, !tbaa !11
  %p93 = load i64, ptr %p, align 8, !dbg !287, !tbaa !11
  %chr94 = call i64 @byte_at(i64 %input92, i64 %p93), !dbg !287
  %eq95 = icmp eq i64 %chr94, 44, !dbg !287
  %eq.i6496 = zext i1 %eq95 to i64, !dbg !287
  %and.r97 = trunc i64 %eq.i6496 to i1, !dbg !287
  br label %and.merge91, !dbg !287

and.merge91:                                      ; preds = %and.rhs90, %merge74
  %and98 = phi i64 [ 0, %merge74 ], [ %eq.i6496, %and.rhs90 ], !dbg !287
  %cond99 = trunc i64 %and98 to i1, !dbg !287
  br i1 %cond99, label %then100, label %else101, !dbg !287

then100:                                          ; preds = %and.merge91
  %p103 = load i64, ptr %p, align 8, !dbg !288, !tbaa !11
  %add104 = add i64 %p103, 1, !dbg !288
  store i64 %add104, ptr %p, align 8, !dbg !288, !tbaa !11
  br label %merge102, !dbg !288

else101:                                          ; preds = %and.merge91
  br label %merge102, !dbg !288

merge102:                                         ; preds = %else101, %then100
  %ifval = phi i64 [ %add104, %then100 ], [ 0, %else101 ], !dbg !288
  br label %while.cond, !dbg !288
}

define i64 @json_object_keys(i64 %0) !dbg !289 {
entry:
  %input = alloca i64, align 8, !dbg !278
  store i64 %0, ptr %input, align 8, !dbg !278
  %input1 = load i64, ptr %input, align 8, !dbg !298, !tbaa !11
  %call = call i64 @len(i64 %input1), !dbg !298
  %len = alloca i64, align 8, !dbg !298
  store i64 %call, ptr %len, align 8, !dbg !298
    #dbg_declare(ptr %len, !291, !DIExpression(), !299)
  %p = alloca i64, align 8, !dbg !300
  %input2 = load i64, ptr %input, align 8, !dbg !300, !tbaa !11
  %call3 = call i64 @json_skip_whitespace(i64 %input2, i64 0), !dbg !300
  store i64 %call3, ptr %p, align 8, !dbg !300, !tbaa !11
    #dbg_declare(ptr %p, !292, !DIExpression(), !301)
  %p4 = load i64, ptr %p, align 8, !dbg !300, !tbaa !11
  %ge = icmp sge i64 %p4, %call, !dbg !300
  %ge.i64 = zext i1 %ge to i64, !dbg !300
  %or.l = trunc i64 %ge.i64 to i1, !dbg !300
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !300

or.rhs:                                           ; preds = %entry
  %input5 = load i64, ptr %input, align 8, !dbg !300, !tbaa !11
  %p6 = load i64, ptr %p, align 8, !dbg !300, !tbaa !11
  %chr = call i64 @byte_at(i64 %input5, i64 %p6), !dbg !300
  %ne = icmp ne i64 %chr, 123, !dbg !300
  %ne.i64 = zext i1 %ne to i64, !dbg !300
  br label %or.merge, !dbg !300

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ne.i64, %or.rhs ], !dbg !300
  %cond = trunc i64 %or to i1, !dbg !300
  br i1 %cond, label %then, label %else, !dbg !300

then:                                             ; preds = %or.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), !dbg !302

else:                                             ; preds = %or.merge
  br label %merge, !dbg !302

merge:                                            ; preds = %else
  %p7 = load i64, ptr %p, align 8, !dbg !303, !tbaa !11
  %add = add i64 %p7, 1, !dbg !303
  store i64 %add, ptr %p, align 8, !dbg !303, !tbaa !11
  %result = alloca i64, align 8, !dbg !304
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !304, !tbaa !11
    #dbg_declare(ptr %result, !293, !DIExpression(), !305)
  %first = alloca i64, align 8, !dbg !306
  store i64 1, ptr %first, align 8, !dbg !306, !tbaa !11
    #dbg_declare(ptr %first, !294, !DIExpression(), !307)
  br label %while.cond, !dbg !308

while.cond:                                       ; preds = %merge92, %merge
  %p8 = load i64, ptr %p, align 8, !dbg !308, !tbaa !11
  %lt = icmp slt i64 %p8, %call, !dbg !308
  %lt.i64 = zext i1 %lt to i64, !dbg !308
  %cond9 = trunc i64 %lt.i64 to i1, !dbg !308
  br i1 %cond9, label %while.body, label %while.end, !dbg !308

while.body:                                       ; preds = %while.cond
  %input10 = load i64, ptr %input, align 8, !dbg !309, !tbaa !11
  %p11 = load i64, ptr %p, align 8, !dbg !309, !tbaa !11
  %call12 = call i64 @json_skip_whitespace(i64 %input10, i64 %p11), !dbg !309
  store i64 %call12, ptr %p, align 8, !dbg !309, !tbaa !11
  %p13 = load i64, ptr %p, align 8, !dbg !309, !tbaa !11
  %ge14 = icmp sge i64 %p13, %call, !dbg !309
  %ge.i6415 = zext i1 %ge14 to i64, !dbg !309
  %or.l16 = trunc i64 %ge.i6415 to i1, !dbg !309
  br i1 %or.l16, label %or.merge18, label %or.rhs17, !dbg !309

while.end:                                        ; preds = %while.cond
  %result96 = load i64, ptr %result, align 8, !dbg !310, !tbaa !11
  ret i64 %result96, !dbg !310

or.rhs17:                                         ; preds = %while.body
  %input19 = load i64, ptr %input, align 8, !dbg !309, !tbaa !11
  %p20 = load i64, ptr %p, align 8, !dbg !309, !tbaa !11
  %chr21 = call i64 @byte_at(i64 %input19, i64 %p20), !dbg !309
  %eq = icmp eq i64 %chr21, 125, !dbg !309
  %eq.i64 = zext i1 %eq to i64, !dbg !309
  br label %or.merge18, !dbg !309

or.merge18:                                       ; preds = %or.rhs17, %while.body
  %or22 = phi i64 [ 1, %while.body ], [ %eq.i64, %or.rhs17 ], !dbg !309
  %cond23 = trunc i64 %or22 to i1, !dbg !309
  br i1 %cond23, label %then24, label %else25, !dbg !309

then24:                                           ; preds = %or.merge18
  %result27 = load i64, ptr %result, align 8, !dbg !311, !tbaa !11
  ret i64 %result27, !dbg !311

else25:                                           ; preds = %or.merge18
  br label %merge26, !dbg !311

merge26:                                          ; preds = %else25
  %input28 = load i64, ptr %input, align 8, !dbg !311, !tbaa !11
  %p29 = load i64, ptr %p, align 8, !dbg !311, !tbaa !11
  %chr30 = call i64 @byte_at(i64 %input28, i64 %p29), !dbg !311
  %ne31 = icmp ne i64 %chr30, 34, !dbg !311
  %ne.i6432 = zext i1 %ne31 to i64, !dbg !311
  %cond33 = trunc i64 %ne.i6432 to i1, !dbg !311
  br i1 %cond33, label %then34, label %else35, !dbg !311

then34:                                           ; preds = %merge26
  %result37 = load i64, ptr %result, align 8, !dbg !312, !tbaa !11
  ret i64 %result37, !dbg !312

else35:                                           ; preds = %merge26
  br label %merge36, !dbg !312

merge36:                                          ; preds = %else35
  %p38 = load i64, ptr %p, align 8, !dbg !313, !tbaa !11
  %add39 = add i64 %p38, 1, !dbg !313
  %ks = alloca i64, align 8, !dbg !313
  store i64 %add39, ptr %ks, align 8, !dbg !313
    #dbg_declare(ptr %ks, !295, !DIExpression(), !314)
  %input40 = load i64, ptr %input, align 8, !dbg !315, !tbaa !11
  %p41 = load i64, ptr %p, align 8, !dbg !315, !tbaa !11
  %call42 = call i64 @json_skip_string(i64 %input40, i64 %p41), !dbg !315
  %kend = alloca i64, align 8, !dbg !315
  store i64 %call42, ptr %kend, align 8, !dbg !315
    #dbg_declare(ptr %kend, !296, !DIExpression(), !316)
  %input43 = load i64, ptr %input, align 8, !dbg !317, !tbaa !11
  %sub = sub i64 %call42, 1, !dbg !317
  %call44 = call i64 @slice(i64 %input43, i64 %add39, i64 %sub), !dbg !317
  %k = alloca i64, align 8, !dbg !317
  store i64 %call44, ptr %k, align 8, !dbg !317
    #dbg_declare(ptr %k, !297, !DIExpression(), !318)
  store i64 %call42, ptr %p, align 8, !dbg !319, !tbaa !11
  %first45 = load i64, ptr %first, align 8, !dbg !319, !tbaa !11
  %cond46 = trunc i64 %first45 to i1, !dbg !319
  br i1 %cond46, label %then47, label %else48, !dbg !319

then47:                                           ; preds = %merge36
  store i64 %call44, ptr %result, align 8, !dbg !320, !tbaa !11
  store i64 0, ptr %first, align 8, !dbg !321, !tbaa !11
  br label %merge49, !dbg !321

else48:                                           ; preds = %merge36
  %result50 = load i64, ptr %result, align 8, !dbg !322, !tbaa !11
  %call51 = call i64 @json_cat(i64 %result50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !322
  %call52 = call i64 @json_cat(i64 %call51, i64 %call44), !dbg !322
  store i64 %call52, ptr %result, align 8, !dbg !322, !tbaa !11
  br label %merge49, !dbg !322

merge49:                                          ; preds = %else48, %then47
  %ifval = phi i64 [ 0, %then47 ], [ %call52, %else48 ], !dbg !322
  %input53 = load i64, ptr %input, align 8, !dbg !323, !tbaa !11
  %p54 = load i64, ptr %p, align 8, !dbg !323, !tbaa !11
  %call55 = call i64 @json_skip_whitespace(i64 %input53, i64 %p54), !dbg !323
  store i64 %call55, ptr %p, align 8, !dbg !323, !tbaa !11
  %p56 = load i64, ptr %p, align 8, !dbg !323, !tbaa !11
  %ge57 = icmp sge i64 %p56, %call, !dbg !323
  %ge.i6458 = zext i1 %ge57 to i64, !dbg !323
  %or.l59 = trunc i64 %ge.i6458 to i1, !dbg !323
  br i1 %or.l59, label %or.merge61, label %or.rhs60, !dbg !323

or.rhs60:                                         ; preds = %merge49
  %input62 = load i64, ptr %input, align 8, !dbg !323, !tbaa !11
  %p63 = load i64, ptr %p, align 8, !dbg !323, !tbaa !11
  %chr64 = call i64 @byte_at(i64 %input62, i64 %p63), !dbg !323
  %ne65 = icmp ne i64 %chr64, 58, !dbg !323
  %ne.i6466 = zext i1 %ne65 to i64, !dbg !323
  br label %or.merge61, !dbg !323

or.merge61:                                       ; preds = %or.rhs60, %merge49
  %or67 = phi i64 [ 1, %merge49 ], [ %ne.i6466, %or.rhs60 ], !dbg !323
  %cond68 = trunc i64 %or67 to i1, !dbg !323
  br i1 %cond68, label %then69, label %else70, !dbg !323

then69:                                           ; preds = %or.merge61
  %result72 = load i64, ptr %result, align 8, !dbg !324, !tbaa !11
  ret i64 %result72, !dbg !324

else70:                                           ; preds = %or.merge61
  br label %merge71, !dbg !324

merge71:                                          ; preds = %else70
  %p73 = load i64, ptr %p, align 8, !dbg !325, !tbaa !11
  %add74 = add i64 %p73, 1, !dbg !325
  store i64 %add74, ptr %p, align 8, !dbg !325, !tbaa !11
  %input75 = load i64, ptr %input, align 8, !dbg !326, !tbaa !11
  %p76 = load i64, ptr %p, align 8, !dbg !326, !tbaa !11
  %call77 = call i64 @json_skip_value(i64 %input75, i64 %p76), !dbg !326
  store i64 %call77, ptr %p, align 8, !dbg !326, !tbaa !11
  %input78 = load i64, ptr %input, align 8, !dbg !327, !tbaa !11
  %p79 = load i64, ptr %p, align 8, !dbg !327, !tbaa !11
  %call80 = call i64 @json_skip_whitespace(i64 %input78, i64 %p79), !dbg !327
  store i64 %call80, ptr %p, align 8, !dbg !327, !tbaa !11
  %p81 = load i64, ptr %p, align 8, !dbg !327, !tbaa !11
  %lt82 = icmp slt i64 %p81, %call, !dbg !327
  %lt.i6483 = zext i1 %lt82 to i64, !dbg !327
  %and.l = trunc i64 %lt.i6483 to i1, !dbg !327
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !327

and.rhs:                                          ; preds = %merge71
  %input84 = load i64, ptr %input, align 8, !dbg !327, !tbaa !11
  %p85 = load i64, ptr %p, align 8, !dbg !327, !tbaa !11
  %chr86 = call i64 @byte_at(i64 %input84, i64 %p85), !dbg !327
  %eq87 = icmp eq i64 %chr86, 44, !dbg !327
  %eq.i6488 = zext i1 %eq87 to i64, !dbg !327
  %and.r = trunc i64 %eq.i6488 to i1, !dbg !327
  br label %and.merge, !dbg !327

and.merge:                                        ; preds = %and.rhs, %merge71
  %and = phi i64 [ 0, %merge71 ], [ %eq.i6488, %and.rhs ], !dbg !327
  %cond89 = trunc i64 %and to i1, !dbg !327
  br i1 %cond89, label %then90, label %else91, !dbg !327

then90:                                           ; preds = %and.merge
  %p93 = load i64, ptr %p, align 8, !dbg !328, !tbaa !11
  %add94 = add i64 %p93, 1, !dbg !328
  store i64 %add94, ptr %p, align 8, !dbg !328, !tbaa !11
  br label %merge92, !dbg !328

else91:                                           ; preds = %and.merge
  br label %merge92, !dbg !328

merge92:                                          ; preds = %else91, %then90
  %ifval95 = phi i64 [ %add94, %then90 ], [ 0, %else91 ], !dbg !328
  br label %while.cond, !dbg !328
}

define i64 @json_array_get(i64 %0, i64 %1) !dbg !329 {
entry:
  %input = alloca i64, align 8, !dbg !310
  store i64 %0, ptr %input, align 8, !dbg !310
  %idx = alloca i64, align 8, !dbg !310
  store i64 %1, ptr %idx, align 8, !dbg !310
  %input1 = load i64, ptr %input, align 8, !dbg !336, !tbaa !11
  %call = call i64 @len(i64 %input1), !dbg !336
  %len = alloca i64, align 8, !dbg !336
  store i64 %call, ptr %len, align 8, !dbg !336
    #dbg_declare(ptr %len, !331, !DIExpression(), !337)
  %p = alloca i64, align 8, !dbg !338
  %input2 = load i64, ptr %input, align 8, !dbg !338, !tbaa !11
  %call3 = call i64 @json_skip_whitespace(i64 %input2, i64 0), !dbg !338
  store i64 %call3, ptr %p, align 8, !dbg !338, !tbaa !11
    #dbg_declare(ptr %p, !332, !DIExpression(), !339)
  %p4 = load i64, ptr %p, align 8, !dbg !338, !tbaa !11
  %ge = icmp sge i64 %p4, %call, !dbg !338
  %ge.i64 = zext i1 %ge to i64, !dbg !338
  %or.l = trunc i64 %ge.i64 to i1, !dbg !338
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !338

or.rhs:                                           ; preds = %entry
  %input5 = load i64, ptr %input, align 8, !dbg !338, !tbaa !11
  %p6 = load i64, ptr %p, align 8, !dbg !338, !tbaa !11
  %chr = call i64 @byte_at(i64 %input5, i64 %p6), !dbg !338
  %ne = icmp ne i64 %chr, 91, !dbg !338
  %ne.i64 = zext i1 %ne to i64, !dbg !338
  br label %or.merge, !dbg !338

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ne.i64, %or.rhs ], !dbg !338
  %cond = trunc i64 %or to i1, !dbg !338
  br i1 %cond, label %then, label %else, !dbg !338

then:                                             ; preds = %or.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), !dbg !340

else:                                             ; preds = %or.merge
  br label %merge, !dbg !340

merge:                                            ; preds = %else
  %p7 = load i64, ptr %p, align 8, !dbg !341, !tbaa !11
  %add = add i64 %p7, 1, !dbg !341
  store i64 %add, ptr %p, align 8, !dbg !341, !tbaa !11
  %input8 = load i64, ptr %input, align 8, !dbg !342, !tbaa !11
  %p9 = load i64, ptr %p, align 8, !dbg !342, !tbaa !11
  %call10 = call i64 @json_skip_whitespace(i64 %input8, i64 %p9), !dbg !342
  store i64 %call10, ptr %p, align 8, !dbg !342, !tbaa !11
  %p11 = load i64, ptr %p, align 8, !dbg !342, !tbaa !11
  %lt = icmp slt i64 %p11, %call, !dbg !342
  %lt.i64 = zext i1 %lt to i64, !dbg !342
  %and.l = trunc i64 %lt.i64 to i1, !dbg !342
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !342

and.rhs:                                          ; preds = %merge
  %input12 = load i64, ptr %input, align 8, !dbg !342, !tbaa !11
  %p13 = load i64, ptr %p, align 8, !dbg !342, !tbaa !11
  %chr14 = call i64 @byte_at(i64 %input12, i64 %p13), !dbg !342
  %eq = icmp eq i64 %chr14, 93, !dbg !342
  %eq.i64 = zext i1 %eq to i64, !dbg !342
  %and.r = trunc i64 %eq.i64 to i1, !dbg !342
  br label %and.merge, !dbg !342

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %eq.i64, %and.rhs ], !dbg !342
  %cond15 = trunc i64 %and to i1, !dbg !342
  br i1 %cond15, label %then16, label %else17, !dbg !342

then16:                                           ; preds = %and.merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), !dbg !343

else17:                                           ; preds = %and.merge
  br label %merge18, !dbg !343

merge18:                                          ; preds = %else17
  %i = alloca i64, align 8, !dbg !344
  store i64 0, ptr %i, align 8, !dbg !344, !tbaa !11
    #dbg_declare(ptr %i, !333, !DIExpression(), !345)
  br label %while.cond, !dbg !346

while.cond:                                       ; preds = %merge80, %merge18
  %p19 = load i64, ptr %p, align 8, !dbg !346, !tbaa !11
  %lt20 = icmp slt i64 %p19, %call, !dbg !346
  %lt.i6421 = zext i1 %lt20 to i64, !dbg !346
  %cond22 = trunc i64 %lt.i6421 to i1, !dbg !346
  br i1 %cond22, label %while.body, label %while.end, !dbg !346

while.body:                                       ; preds = %while.cond
  %input23 = load i64, ptr %input, align 8, !dbg !347, !tbaa !11
  %p24 = load i64, ptr %p, align 8, !dbg !347, !tbaa !11
  %call25 = call i64 @json_skip_whitespace(i64 %input23, i64 %p24), !dbg !347
  store i64 %call25, ptr %p, align 8, !dbg !347, !tbaa !11
  %p26 = load i64, ptr %p, align 8, !dbg !347, !tbaa !11
  %ge27 = icmp sge i64 %p26, %call, !dbg !347
  %ge.i6428 = zext i1 %ge27 to i64, !dbg !347
  %or.l29 = trunc i64 %ge.i6428 to i1, !dbg !347
  br i1 %or.l29, label %or.merge31, label %or.rhs30, !dbg !347

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), !dbg !348

or.rhs30:                                         ; preds = %while.body
  %input32 = load i64, ptr %input, align 8, !dbg !347, !tbaa !11
  %p33 = load i64, ptr %p, align 8, !dbg !347, !tbaa !11
  %chr34 = call i64 @byte_at(i64 %input32, i64 %p33), !dbg !347
  %eq35 = icmp eq i64 %chr34, 93, !dbg !347
  %eq.i6436 = zext i1 %eq35 to i64, !dbg !347
  br label %or.merge31, !dbg !347

or.merge31:                                       ; preds = %or.rhs30, %while.body
  %or37 = phi i64 [ 1, %while.body ], [ %eq.i6436, %or.rhs30 ], !dbg !347
  %cond38 = trunc i64 %or37 to i1, !dbg !347
  br i1 %cond38, label %then39, label %else40, !dbg !347

then39:                                           ; preds = %or.merge31
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), !dbg !349

else40:                                           ; preds = %or.merge31
  br label %merge41, !dbg !349

merge41:                                          ; preds = %else40
  %i42 = load i64, ptr %i, align 8, !dbg !349, !tbaa !11
  %idx43 = load i64, ptr %idx, align 8, !dbg !349, !tbaa !11
  %eq44 = icmp eq i64 %i42, %idx43, !dbg !349
  %eq.i6445 = zext i1 %eq44 to i64, !dbg !349
  %cond46 = trunc i64 %eq.i6445 to i1, !dbg !349
  br i1 %cond46, label %then47, label %else48, !dbg !349

then47:                                           ; preds = %merge41
  %p50 = load i64, ptr %p, align 8, !dbg !350, !tbaa !11
  %val_start = alloca i64, align 8, !dbg !350
  store i64 %p50, ptr %val_start, align 8, !dbg !350
    #dbg_declare(ptr %val_start, !334, !DIExpression(), !351)
  %input51 = load i64, ptr %input, align 8, !dbg !352, !tbaa !11
  %p52 = load i64, ptr %p, align 8, !dbg !352, !tbaa !11
  %call53 = call i64 @json_skip_value(i64 %input51, i64 %p52), !dbg !352
  %val_end = alloca i64, align 8, !dbg !352
  store i64 %call53, ptr %val_end, align 8, !dbg !352
    #dbg_declare(ptr %val_end, !335, !DIExpression(), !353)
  %input54 = load i64, ptr %input, align 8, !dbg !354, !tbaa !11
  %call55 = call i64 @slice(i64 %input54, i64 %p50, i64 %call53), !dbg !354
  ret i64 %call55, !dbg !354

else48:                                           ; preds = %merge41
  br label %merge49, !dbg !354

merge49:                                          ; preds = %else48
  %input56 = load i64, ptr %input, align 8, !dbg !355, !tbaa !11
  %p57 = load i64, ptr %p, align 8, !dbg !355, !tbaa !11
  %call58 = call i64 @json_skip_value(i64 %input56, i64 %p57), !dbg !355
  store i64 %call58, ptr %p, align 8, !dbg !355, !tbaa !11
  %i59 = load i64, ptr %i, align 8, !dbg !356, !tbaa !11
  %add60 = add i64 %i59, 1, !dbg !356
  store i64 %add60, ptr %i, align 8, !dbg !356, !tbaa !11
  %input61 = load i64, ptr %input, align 8, !dbg !357, !tbaa !11
  %p62 = load i64, ptr %p, align 8, !dbg !357, !tbaa !11
  %call63 = call i64 @json_skip_whitespace(i64 %input61, i64 %p62), !dbg !357
  store i64 %call63, ptr %p, align 8, !dbg !357, !tbaa !11
  %p64 = load i64, ptr %p, align 8, !dbg !357, !tbaa !11
  %lt65 = icmp slt i64 %p64, %call, !dbg !357
  %lt.i6466 = zext i1 %lt65 to i64, !dbg !357
  %and.l67 = trunc i64 %lt.i6466 to i1, !dbg !357
  br i1 %and.l67, label %and.rhs68, label %and.merge69, !dbg !357

and.rhs68:                                        ; preds = %merge49
  %input70 = load i64, ptr %input, align 8, !dbg !357, !tbaa !11
  %p71 = load i64, ptr %p, align 8, !dbg !357, !tbaa !11
  %chr72 = call i64 @byte_at(i64 %input70, i64 %p71), !dbg !357
  %eq73 = icmp eq i64 %chr72, 44, !dbg !357
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !357
  %and.r75 = trunc i64 %eq.i6474 to i1, !dbg !357
  br label %and.merge69, !dbg !357

and.merge69:                                      ; preds = %and.rhs68, %merge49
  %and76 = phi i64 [ 0, %merge49 ], [ %eq.i6474, %and.rhs68 ], !dbg !357
  %cond77 = trunc i64 %and76 to i1, !dbg !357
  br i1 %cond77, label %then78, label %else79, !dbg !357

then78:                                           ; preds = %and.merge69
  %p81 = load i64, ptr %p, align 8, !dbg !358, !tbaa !11
  %add82 = add i64 %p81, 1, !dbg !358
  store i64 %add82, ptr %p, align 8, !dbg !358, !tbaa !11
  br label %merge80, !dbg !358

else79:                                           ; preds = %and.merge69
  br label %merge80, !dbg !358

merge80:                                          ; preds = %else79, %then78
  %ifval = phi i64 [ %add82, %then78 ], [ 0, %else79 ], !dbg !358
  br label %while.cond, !dbg !358
}

define i64 @json_array_count(i64 %0) !dbg !359 {
entry:
  %input = alloca i64, align 8, !dbg !348
  store i64 %0, ptr %input, align 8, !dbg !348
  %input1 = load i64, ptr %input, align 8, !dbg !364, !tbaa !11
  %call = call i64 @len(i64 %input1), !dbg !364
  %len = alloca i64, align 8, !dbg !364
  store i64 %call, ptr %len, align 8, !dbg !364
    #dbg_declare(ptr %len, !361, !DIExpression(), !365)
  %p = alloca i64, align 8, !dbg !366
  %input2 = load i64, ptr %input, align 8, !dbg !366, !tbaa !11
  %call3 = call i64 @json_skip_whitespace(i64 %input2, i64 0), !dbg !366
  store i64 %call3, ptr %p, align 8, !dbg !366, !tbaa !11
    #dbg_declare(ptr %p, !362, !DIExpression(), !367)
  %p4 = load i64, ptr %p, align 8, !dbg !366, !tbaa !11
  %ge = icmp sge i64 %p4, %call, !dbg !366
  %ge.i64 = zext i1 %ge to i64, !dbg !366
  %or.l = trunc i64 %ge.i64 to i1, !dbg !366
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !366

or.rhs:                                           ; preds = %entry
  %input5 = load i64, ptr %input, align 8, !dbg !366, !tbaa !11
  %p6 = load i64, ptr %p, align 8, !dbg !366, !tbaa !11
  %chr = call i64 @byte_at(i64 %input5, i64 %p6), !dbg !366
  %ne = icmp ne i64 %chr, 91, !dbg !366
  %ne.i64 = zext i1 %ne to i64, !dbg !366
  br label %or.merge, !dbg !366

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ne.i64, %or.rhs ], !dbg !366
  %cond = trunc i64 %or to i1, !dbg !366
  br i1 %cond, label %then, label %else, !dbg !366

then:                                             ; preds = %or.merge
  ret i64 0, !dbg !368

else:                                             ; preds = %or.merge
  br label %merge, !dbg !368

merge:                                            ; preds = %else
  %p7 = load i64, ptr %p, align 8, !dbg !369, !tbaa !11
  %add = add i64 %p7, 1, !dbg !369
  store i64 %add, ptr %p, align 8, !dbg !369, !tbaa !11
  %input8 = load i64, ptr %input, align 8, !dbg !370, !tbaa !11
  %p9 = load i64, ptr %p, align 8, !dbg !370, !tbaa !11
  %call10 = call i64 @json_skip_whitespace(i64 %input8, i64 %p9), !dbg !370
  store i64 %call10, ptr %p, align 8, !dbg !370, !tbaa !11
  %p11 = load i64, ptr %p, align 8, !dbg !370, !tbaa !11
  %lt = icmp slt i64 %p11, %call, !dbg !370
  %lt.i64 = zext i1 %lt to i64, !dbg !370
  %and.l = trunc i64 %lt.i64 to i1, !dbg !370
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !370

and.rhs:                                          ; preds = %merge
  %input12 = load i64, ptr %input, align 8, !dbg !370, !tbaa !11
  %p13 = load i64, ptr %p, align 8, !dbg !370, !tbaa !11
  %chr14 = call i64 @byte_at(i64 %input12, i64 %p13), !dbg !370
  %eq = icmp eq i64 %chr14, 93, !dbg !370
  %eq.i64 = zext i1 %eq to i64, !dbg !370
  %and.r = trunc i64 %eq.i64 to i1, !dbg !370
  br label %and.merge, !dbg !370

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %eq.i64, %and.rhs ], !dbg !370
  %cond15 = trunc i64 %and to i1, !dbg !370
  br i1 %cond15, label %then16, label %else17, !dbg !370

then16:                                           ; preds = %and.merge
  ret i64 0, !dbg !371

else17:                                           ; preds = %and.merge
  br label %merge18, !dbg !371

merge18:                                          ; preds = %else17
  %count = alloca i64, align 8, !dbg !372
  store i64 0, ptr %count, align 8, !dbg !372, !tbaa !11
    #dbg_declare(ptr %count, !363, !DIExpression(), !373)
  br label %while.cond, !dbg !374

while.cond:                                       ; preds = %merge67, %merge18
  %p19 = load i64, ptr %p, align 8, !dbg !374, !tbaa !11
  %lt20 = icmp slt i64 %p19, %call, !dbg !374
  %lt.i6421 = zext i1 %lt20 to i64, !dbg !374
  %cond22 = trunc i64 %lt.i6421 to i1, !dbg !374
  br i1 %cond22, label %while.body, label %while.end, !dbg !374

while.body:                                       ; preds = %while.cond
  %input23 = load i64, ptr %input, align 8, !dbg !375, !tbaa !11
  %p24 = load i64, ptr %p, align 8, !dbg !375, !tbaa !11
  %call25 = call i64 @json_skip_whitespace(i64 %input23, i64 %p24), !dbg !375
  store i64 %call25, ptr %p, align 8, !dbg !375, !tbaa !11
  %p26 = load i64, ptr %p, align 8, !dbg !375, !tbaa !11
  %ge27 = icmp sge i64 %p26, %call, !dbg !375
  %ge.i6428 = zext i1 %ge27 to i64, !dbg !375
  %or.l29 = trunc i64 %ge.i6428 to i1, !dbg !375
  br i1 %or.l29, label %or.merge31, label %or.rhs30, !dbg !375

while.end:                                        ; preds = %while.cond
  %count70 = load i64, ptr %count, align 8, !dbg !376, !tbaa !11
  ret i64 %count70, !dbg !376

or.rhs30:                                         ; preds = %while.body
  %input32 = load i64, ptr %input, align 8, !dbg !375, !tbaa !11
  %p33 = load i64, ptr %p, align 8, !dbg !375, !tbaa !11
  %chr34 = call i64 @byte_at(i64 %input32, i64 %p33), !dbg !375
  %eq35 = icmp eq i64 %chr34, 93, !dbg !375
  %eq.i6436 = zext i1 %eq35 to i64, !dbg !375
  br label %or.merge31, !dbg !375

or.merge31:                                       ; preds = %or.rhs30, %while.body
  %or37 = phi i64 [ 1, %while.body ], [ %eq.i6436, %or.rhs30 ], !dbg !375
  %cond38 = trunc i64 %or37 to i1, !dbg !375
  br i1 %cond38, label %then39, label %else40, !dbg !375

then39:                                           ; preds = %or.merge31
  %count42 = load i64, ptr %count, align 8, !dbg !377, !tbaa !11
  ret i64 %count42, !dbg !377

else40:                                           ; preds = %or.merge31
  br label %merge41, !dbg !377

merge41:                                          ; preds = %else40
  %input43 = load i64, ptr %input, align 8, !dbg !378, !tbaa !11
  %p44 = load i64, ptr %p, align 8, !dbg !378, !tbaa !11
  %call45 = call i64 @json_skip_value(i64 %input43, i64 %p44), !dbg !378
  store i64 %call45, ptr %p, align 8, !dbg !378, !tbaa !11
  %count46 = load i64, ptr %count, align 8, !dbg !379, !tbaa !11
  %add47 = add i64 %count46, 1, !dbg !379
  store i64 %add47, ptr %count, align 8, !dbg !379, !tbaa !11
  %input48 = load i64, ptr %input, align 8, !dbg !380, !tbaa !11
  %p49 = load i64, ptr %p, align 8, !dbg !380, !tbaa !11
  %call50 = call i64 @json_skip_whitespace(i64 %input48, i64 %p49), !dbg !380
  store i64 %call50, ptr %p, align 8, !dbg !380, !tbaa !11
  %p51 = load i64, ptr %p, align 8, !dbg !380, !tbaa !11
  %lt52 = icmp slt i64 %p51, %call, !dbg !380
  %lt.i6453 = zext i1 %lt52 to i64, !dbg !380
  %and.l54 = trunc i64 %lt.i6453 to i1, !dbg !380
  br i1 %and.l54, label %and.rhs55, label %and.merge56, !dbg !380

and.rhs55:                                        ; preds = %merge41
  %input57 = load i64, ptr %input, align 8, !dbg !380, !tbaa !11
  %p58 = load i64, ptr %p, align 8, !dbg !380, !tbaa !11
  %chr59 = call i64 @byte_at(i64 %input57, i64 %p58), !dbg !380
  %eq60 = icmp eq i64 %chr59, 44, !dbg !380
  %eq.i6461 = zext i1 %eq60 to i64, !dbg !380
  %and.r62 = trunc i64 %eq.i6461 to i1, !dbg !380
  br label %and.merge56, !dbg !380

and.merge56:                                      ; preds = %and.rhs55, %merge41
  %and63 = phi i64 [ 0, %merge41 ], [ %eq.i6461, %and.rhs55 ], !dbg !380
  %cond64 = trunc i64 %and63 to i1, !dbg !380
  br i1 %cond64, label %then65, label %else66, !dbg !380

then65:                                           ; preds = %and.merge56
  %p68 = load i64, ptr %p, align 8, !dbg !381, !tbaa !11
  %add69 = add i64 %p68, 1, !dbg !381
  store i64 %add69, ptr %p, align 8, !dbg !381, !tbaa !11
  br label %merge67, !dbg !381

else66:                                           ; preds = %and.merge56
  br label %merge67, !dbg !381

merge67:                                          ; preds = %else66, %then65
  %ifval = phi i64 [ %add69, %then65 ], [ 0, %else66 ], !dbg !381
  br label %while.cond, !dbg !381
}

define i64 @json_validate(i64 %0) !dbg !382 {
entry:
  %input = alloca i64, align 8, !dbg !376
  store i64 %0, ptr %input, align 8, !dbg !376
  %input1 = load i64, ptr %input, align 8, !dbg !388, !tbaa !11
  %call = call i64 @len(i64 %input1), !dbg !388
  %len = alloca i64, align 8, !dbg !388
  store i64 %call, ptr %len, align 8, !dbg !388
    #dbg_declare(ptr %len, !384, !DIExpression(), !389)
  %eq = icmp eq i64 %call, 0, !dbg !388
  %eq.i64 = zext i1 %eq to i64, !dbg !388
  %cond = trunc i64 %eq.i64 to i1, !dbg !388
  br i1 %cond, label %then, label %else, !dbg !388

then:                                             ; preds = %entry
  ret i64 0, !dbg !390

else:                                             ; preds = %entry
  br label %merge, !dbg !390

merge:                                            ; preds = %else
  %p = alloca i64, align 8, !dbg !391
  %input2 = load i64, ptr %input, align 8, !dbg !391, !tbaa !11
  %call3 = call i64 @json_skip_whitespace(i64 %input2, i64 0), !dbg !391
  store i64 %call3, ptr %p, align 8, !dbg !391, !tbaa !11
    #dbg_declare(ptr %p, !385, !DIExpression(), !392)
  %p4 = load i64, ptr %p, align 8, !dbg !391, !tbaa !11
  %ge = icmp sge i64 %p4, %call, !dbg !391
  %ge.i64 = zext i1 %ge to i64, !dbg !391
  %cond5 = trunc i64 %ge.i64 to i1, !dbg !391
  br i1 %cond5, label %then6, label %else7, !dbg !391

then6:                                            ; preds = %merge
  ret i64 0, !dbg !393

else7:                                            ; preds = %merge
  br label %merge8, !dbg !393

merge8:                                           ; preds = %else7
  %input9 = load i64, ptr %input, align 8, !dbg !394, !tbaa !11
  %p10 = load i64, ptr %p, align 8, !dbg !394, !tbaa !11
  %call11 = call i64 @json_skip_value(i64 %input9, i64 %p10), !dbg !394
  %end = alloca i64, align 8, !dbg !394
  store i64 %call11, ptr %end, align 8, !dbg !394
    #dbg_declare(ptr %end, !386, !DIExpression(), !395)
  %input12 = load i64, ptr %input, align 8, !dbg !396, !tbaa !11
  %call13 = call i64 @json_skip_whitespace(i64 %input12, i64 %call11), !dbg !396
  %final_pos = alloca i64, align 8, !dbg !396
  store i64 %call13, ptr %final_pos, align 8, !dbg !396
    #dbg_declare(ptr %final_pos, !387, !DIExpression(), !397)
  %eq14 = icmp eq i64 %call13, %call, !dbg !398
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !398
  ret i64 %eq.i6415, !dbg !398
}

define i64 @json_parse_value_at(i64 %0, i64 %1) !dbg !399 {
entry:
  %input = alloca i64, align 8, !dbg !398
  store i64 %0, ptr %input, align 8, !dbg !398
  %pos = alloca i64, align 8, !dbg !398
  store i64 %1, ptr %pos, align 8, !dbg !398
  %input1 = load i64, ptr %input, align 8, !dbg !404, !tbaa !11
  %call = call i64 @len(i64 %input1), !dbg !404
  %len = alloca i64, align 8, !dbg !404
  store i64 %call, ptr %len, align 8, !dbg !404
    #dbg_declare(ptr %len, !401, !DIExpression(), !405)
  %p = alloca i64, align 8, !dbg !406
  %input2 = load i64, ptr %input, align 8, !dbg !406, !tbaa !11
  %pos3 = load i64, ptr %pos, align 8, !dbg !406, !tbaa !11
  %call4 = call i64 @json_skip_whitespace(i64 %input2, i64 %pos3), !dbg !406
  store i64 %call4, ptr %p, align 8, !dbg !406, !tbaa !11
    #dbg_declare(ptr %p, !402, !DIExpression(), !407)
  %p5 = load i64, ptr %p, align 8, !dbg !406, !tbaa !11
  %ge = icmp sge i64 %p5, %call, !dbg !406
  %ge.i64 = zext i1 %ge to i64, !dbg !406
  %cond = trunc i64 %ge.i64 to i1, !dbg !406
  br i1 %cond, label %then, label %else, !dbg !406

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), !dbg !408

else:                                             ; preds = %entry
  br label %merge, !dbg !408

merge:                                            ; preds = %else
  %input6 = load i64, ptr %input, align 8, !dbg !409, !tbaa !11
  %p7 = load i64, ptr %p, align 8, !dbg !409, !tbaa !11
  %call8 = call i64 @json_skip_value(i64 %input6, i64 %p7), !dbg !409
  %end = alloca i64, align 8, !dbg !409
  store i64 %call8, ptr %end, align 8, !dbg !409
    #dbg_declare(ptr %end, !403, !DIExpression(), !410)
  %p9 = load i64, ptr %p, align 8, !dbg !409, !tbaa !11
  %eq = icmp eq i64 %call8, %p9, !dbg !409
  %eq.i64 = zext i1 %eq to i64, !dbg !409
  %cond10 = trunc i64 %eq.i64 to i1, !dbg !409
  br i1 %cond10, label %then11, label %else12, !dbg !409

then11:                                           ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), !dbg !411

else12:                                           ; preds = %merge
  br label %merge13, !dbg !411

merge13:                                          ; preds = %else12
  %input14 = load i64, ptr %input, align 8, !dbg !412, !tbaa !11
  %p15 = load i64, ptr %p, align 8, !dbg !412, !tbaa !11
  %call16 = call i64 @slice(i64 %input14, i64 %p15, i64 %call8), !dbg !412
  ret i64 %call16, !dbg !412
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/encoding/json/tier1/parse.vl", directory: ".")
!2 = distinct !DISubprogram(name: "json_skip_value", linkageName: "json_skip_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9}
!6 = !DILocalVariable(name: "len", scope: !2, file: !1, line: 27, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "p", scope: !2, file: !1, line: 28, type: !7)
!9 = !DILocalVariable(name: "ch", scope: !2, file: !1, line: 31, type: !7)
!10 = !DILocation(line: 27, column: 5, scope: !2)
!11 = !{!12, !12, i64 0}
!12 = !{!"vela_i64", !13, i64 0}
!13 = !{!"omnipotent_char", !14, i64 0}
!14 = !{!"Vela TBAA"}
!15 = !DILocation(line: 27, scope: !2)
!16 = !DILocation(line: 28, column: 5, scope: !2)
!17 = !DILocation(line: 28, scope: !2)
!18 = !DILocation(line: 29, column: 19, scope: !2)
!19 = !DILocation(line: 31, column: 5, scope: !2)
!20 = !DILocation(line: 31, scope: !2)
!21 = !DILocation(line: 33, column: 19, scope: !2)
!22 = !DILocation(line: 35, column: 20, scope: !2)
!23 = !DILocation(line: 37, column: 19, scope: !2)
!24 = !DILocation(line: 39, column: 37, scope: !2)
!25 = !DILocation(line: 41, column: 37, scope: !2)
!26 = !DILocation(line: 43, column: 37, scope: !2)
!27 = !DILocation(line: 46, column: 9, scope: !2)
!28 = !DILocation(line: 49, column: 5, scope: !2)
!29 = distinct !DISubprogram(name: "json_skip_object", linkageName: "json_skip_object", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !30)
!30 = !{!31, !32}
!31 = !DILocalVariable(name: "len", scope: !29, file: !1, line: 54, type: !7)
!32 = !DILocalVariable(name: "p", scope: !29, file: !1, line: 55, type: !7)
!33 = !DILocation(line: 54, column: 5, scope: !29)
!34 = !DILocation(line: 54, scope: !29)
!35 = !DILocation(line: 55, column: 5, scope: !29)
!36 = !DILocation(line: 55, scope: !29)
!37 = !DILocation(line: 56, column: 7, scope: !29)
!38 = !DILocation(line: 57, column: 38, scope: !29)
!39 = !DILocation(line: 59, column: 5, scope: !29)
!40 = !DILocation(line: 61, column: 11, scope: !29)
!41 = !DILocation(line: 80, column: 5, scope: !29)
!42 = !DILocation(line: 62, column: 23, scope: !29)
!43 = !DILocation(line: 64, column: 15, scope: !29)
!44 = !DILocation(line: 66, column: 13, scope: !29)
!45 = !DILocation(line: 69, column: 11, scope: !29)
!46 = !DILocation(line: 70, column: 41, scope: !29)
!47 = !DILocation(line: 71, column: 11, scope: !29)
!48 = !DILocation(line: 73, column: 11, scope: !29)
!49 = !DILocation(line: 75, column: 11, scope: !29)
!50 = !DILocation(line: 76, column: 23, scope: !29)
!51 = !DILocation(line: 77, column: 30, scope: !29)
!52 = !DILocation(line: 78, column: 31, scope: !29)
!53 = distinct !DISubprogram(name: "json_skip_array", linkageName: "json_skip_array", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !54)
!54 = !{!55, !56}
!55 = !DILocalVariable(name: "len", scope: !53, file: !1, line: 85, type: !7)
!56 = !DILocalVariable(name: "p", scope: !53, file: !1, line: 86, type: !7)
!57 = !DILocation(line: 85, column: 5, scope: !53)
!58 = !DILocation(line: 85, scope: !53)
!59 = !DILocation(line: 86, column: 5, scope: !53)
!60 = !DILocation(line: 86, scope: !53)
!61 = !DILocation(line: 87, column: 7, scope: !53)
!62 = !DILocation(line: 88, column: 37, scope: !53)
!63 = !DILocation(line: 90, column: 5, scope: !53)
!64 = !DILocation(line: 91, column: 11, scope: !53)
!65 = !DILocation(line: 92, column: 11, scope: !53)
!66 = !DILocation(line: 97, column: 5, scope: !53)
!67 = !DILocation(line: 93, column: 23, scope: !53)
!68 = !DILocation(line: 94, column: 29, scope: !53)
!69 = !DILocation(line: 95, column: 31, scope: !53)
!70 = distinct !DISubprogram(name: "json_parse_string", linkageName: "json_parse_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !71)
!71 = !{!72, !73}
!72 = !DILocalVariable(name: "len", scope: !70, file: !1, line: 103, type: !7)
!73 = !DILocalVariable(name: "pos", scope: !70, file: !1, line: 104, type: !7)
!74 = !DILocation(line: 103, column: 5, scope: !70)
!75 = !DILocation(line: 103, scope: !70)
!76 = !DILocation(line: 104, column: 5, scope: !70)
!77 = !DILocation(line: 104, scope: !70)
!78 = !DILocation(line: 105, column: 21, scope: !70)
!79 = !DILocation(line: 106, column: 27, scope: !70)
!80 = !DILocation(line: 107, column: 5, scope: !70)
!81 = distinct !DISubprogram(name: "json_extract_string", linkageName: "json_extract_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !82)
!82 = !{!83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95}
!83 = !DILocalVariable(name: "len", scope: !81, file: !1, line: 112, type: !7)
!84 = !DILocalVariable(name: "p", scope: !81, file: !1, line: 113, type: !7)
!85 = !DILocalVariable(name: "dq", scope: !81, file: !1, line: 114, type: !7)
!86 = !DILocalVariable(name: "bs", scope: !81, file: !1, line: 115, type: !7)
!87 = !DILocalVariable(name: "result", scope: !81, file: !1, line: 116, type: !7)
!88 = !DILocalVariable(name: "b", scope: !81, file: !1, line: 119, type: !7)
!89 = !DILocalVariable(name: "esc", scope: !81, file: !1, line: 124, type: !7)
!90 = !DILocalVariable(name: "bsl", scope: !81, file: !1, line: 128, type: !7)
!91 = !DILocalVariable(name: "fsl", scope: !81, file: !1, line: 131, type: !7)
!92 = !DILocalVariable(name: "nl", scope: !81, file: !1, line: 134, type: !7)
!93 = !DILocalVariable(name: "cr", scope: !81, file: !1, line: 137, type: !7)
!94 = !DILocalVariable(name: "tab", scope: !81, file: !1, line: 140, type: !7)
!95 = !DILocalVariable(name: "ch", scope: !81, file: !1, line: 151, type: !7)
!96 = !DILocation(line: 112, column: 5, scope: !81)
!97 = !DILocation(line: 112, scope: !81)
!98 = !DILocation(line: 113, column: 5, scope: !81)
!99 = !DILocation(line: 113, scope: !81)
!100 = !DILocation(line: 114, column: 5, scope: !81)
!101 = !DILocation(line: 114, scope: !81)
!102 = !DILocation(line: 115, column: 5, scope: !81)
!103 = !DILocation(line: 115, scope: !81)
!104 = !DILocation(line: 116, column: 5, scope: !81)
!105 = !DILocation(line: 116, scope: !81)
!106 = !DILocation(line: 118, column: 5, scope: !81)
!107 = !DILocation(line: 119, column: 9, scope: !81)
!108 = !DILocation(line: 119, scope: !81)
!109 = !DILocation(line: 156, column: 5, scope: !81)
!110 = !DILocation(line: 120, column: 22, scope: !81)
!111 = !DILocation(line: 122, column: 15, scope: !81)
!112 = !DILocation(line: 151, column: 13, scope: !81)
!113 = !DILocation(line: 151, scope: !81)
!114 = !DILocation(line: 152, column: 20, scope: !81)
!115 = !DILocation(line: 154, column: 11, scope: !81)
!116 = !DILocation(line: 123, column: 27, scope: !81)
!117 = !DILocation(line: 124, column: 13, scope: !81)
!118 = !DILocation(line: 124, scope: !81)
!119 = !DILocation(line: 126, column: 24, scope: !81)
!120 = !DILocation(line: 148, column: 24, scope: !81)
!121 = !DILocation(line: 128, column: 17, scope: !81)
!122 = !DILocation(line: 128, scope: !81)
!123 = !DILocation(line: 129, column: 24, scope: !81)
!124 = !DILocation(line: 131, column: 17, scope: !81)
!125 = !DILocation(line: 131, scope: !81)
!126 = !DILocation(line: 132, column: 24, scope: !81)
!127 = !DILocation(line: 134, column: 17, scope: !81)
!128 = !DILocation(line: 134, scope: !81)
!129 = !DILocation(line: 135, column: 24, scope: !81)
!130 = !DILocation(line: 137, column: 17, scope: !81)
!131 = !DILocation(line: 137, scope: !81)
!132 = !DILocation(line: 138, column: 24, scope: !81)
!133 = !DILocation(line: 140, column: 17, scope: !81)
!134 = !DILocation(line: 140, scope: !81)
!135 = !DILocation(line: 141, column: 24, scope: !81)
!136 = !DILocation(line: 143, column: 24, scope: !81)
!137 = !DILocation(line: 145, column: 24, scope: !81)
!138 = !DILocation(line: 147, column: 37, scope: !81)
!139 = distinct !DISubprogram(name: "json_parse_number", linkageName: "json_parse_number", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !140)
!140 = !{!141, !142, !143, !144, !145}
!141 = !DILocalVariable(name: "len", scope: !139, file: !1, line: 160, type: !7)
!142 = !DILocalVariable(name: "pos", scope: !139, file: !1, line: 161, type: !7)
!143 = !DILocalVariable(name: "neg", scope: !139, file: !1, line: 164, type: !7)
!144 = !DILocalVariable(name: "result", scope: !139, file: !1, line: 170, type: !7)
!145 = !DILocalVariable(name: "b", scope: !139, file: !1, line: 172, type: !7)
!146 = !DILocation(line: 160, column: 5, scope: !139)
!147 = !DILocation(line: 160, scope: !139)
!148 = !DILocation(line: 161, column: 5, scope: !139)
!149 = !DILocation(line: 161, scope: !139)
!150 = !DILocation(line: 162, column: 21, scope: !139)
!151 = !DILocation(line: 164, column: 5, scope: !139)
!152 = !DILocation(line: 164, scope: !139)
!153 = !DILocation(line: 166, column: 13, scope: !139)
!154 = !DILocation(line: 167, column: 13, scope: !139)
!155 = !DILocation(line: 170, column: 5, scope: !139)
!156 = !DILocation(line: 170, scope: !139)
!157 = !DILocation(line: 171, column: 5, scope: !139)
!158 = !DILocation(line: 172, column: 9, scope: !139)
!159 = !DILocation(line: 172, scope: !139)
!160 = !DILocation(line: 178, column: 13, scope: !139)
!161 = !DILocation(line: 174, column: 20, scope: !139)
!162 = !DILocation(line: 175, column: 17, scope: !139)
!163 = !DILocation(line: 177, column: 22, scope: !139)
!164 = !DILocation(line: 181, column: 14, scope: !139)
!165 = !DILocation(line: 182, column: 5, scope: !139)
!166 = distinct !DISubprogram(name: "json_parse_bool", linkageName: "json_parse_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !167)
!167 = !{!168, !169}
!168 = !DILocalVariable(name: "len", scope: !166, file: !1, line: 186, type: !7)
!169 = !DILocalVariable(name: "pos", scope: !166, file: !1, line: 187, type: !7)
!170 = !DILocation(line: 186, column: 5, scope: !166)
!171 = !DILocation(line: 186, scope: !166)
!172 = !DILocation(line: 187, column: 5, scope: !166)
!173 = !DILocation(line: 187, scope: !166)
!174 = !DILocation(line: 189, column: 50, scope: !166)
!175 = !DILocation(line: 191, column: 5, scope: !166)
!176 = distinct !DISubprogram(name: "json_validate_string", linkageName: "json_validate_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !177)
!177 = !{!178, !179, !180, !181}
!178 = !DILocalVariable(name: "len", scope: !176, file: !1, line: 195, type: !7)
!179 = !DILocalVariable(name: "pos", scope: !176, file: !1, line: 196, type: !7)
!180 = !DILocalVariable(name: "b", scope: !176, file: !1, line: 201, type: !7)
!181 = !DILocalVariable(name: "esc", scope: !176, file: !1, line: 206, type: !7)
!182 = !DILocation(line: 195, column: 5, scope: !176)
!183 = !DILocation(line: 195, scope: !176)
!184 = !DILocation(line: 196, column: 5, scope: !176)
!185 = !DILocation(line: 196, scope: !176)
!186 = !DILocation(line: 197, column: 21, scope: !176)
!187 = !DILocation(line: 198, column: 27, scope: !176)
!188 = !DILocation(line: 199, column: 9, scope: !176)
!189 = !DILocation(line: 200, column: 5, scope: !176)
!190 = !DILocation(line: 201, column: 9, scope: !176)
!191 = !DILocation(line: 201, scope: !176)
!192 = !DILocation(line: 218, column: 5, scope: !176)
!193 = !DILocation(line: 202, column: 22, scope: !176)
!194 = !DILocation(line: 204, column: 17, scope: !176)
!195 = !DILocation(line: 211, column: 17, scope: !176)
!196 = !DILocation(line: 214, column: 13, scope: !176)
!197 = !DILocation(line: 216, column: 13, scope: !176)
!198 = !DILocation(line: 205, column: 29, scope: !176)
!199 = !DILocation(line: 206, column: 13, scope: !176)
!200 = !DILocation(line: 206, scope: !176)
!201 = !DILocation(line: 209, column: 21, scope: !176)
!202 = !DILocation(line: 208, column: 37, scope: !176)
!203 = distinct !DISubprogram(name: "json_detect_type", linkageName: "json_detect_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !204)
!204 = !{!205, !206, !207}
!205 = !DILocalVariable(name: "len", scope: !203, file: !1, line: 222, type: !7)
!206 = !DILocalVariable(name: "pos", scope: !203, file: !1, line: 223, type: !7)
!207 = !DILocalVariable(name: "b", scope: !203, file: !1, line: 225, type: !7)
!208 = !DILocation(line: 222, column: 5, scope: !203)
!209 = !DILocation(line: 222, scope: !203)
!210 = !DILocation(line: 223, column: 5, scope: !203)
!211 = !DILocation(line: 223, scope: !203)
!212 = !DILocation(line: 224, column: 21, scope: !203)
!213 = !DILocation(line: 225, column: 5, scope: !203)
!214 = !DILocation(line: 225, scope: !203)
!215 = !DILocation(line: 226, column: 18, scope: !203)
!216 = !DILocation(line: 227, column: 19, scope: !203)
!217 = !DILocation(line: 228, column: 18, scope: !203)
!218 = !DILocation(line: 231, column: 54, scope: !203)
!219 = !DILocation(line: 236, column: 55, scope: !203)
!220 = !DILocation(line: 241, column: 54, scope: !203)
!221 = !DILocation(line: 244, column: 18, scope: !203)
!222 = !DILocation(line: 245, column: 30, scope: !203)
!223 = !DILocation(line: 246, column: 5, scope: !203)
!224 = distinct !DISubprogram(name: "json_object_get", linkageName: "json_object_get", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !225)
!225 = !{!226, !227, !228, !229, !230, !231}
!226 = !DILocalVariable(name: "len", scope: !224, file: !1, line: 254, type: !7)
!227 = !DILocalVariable(name: "p", scope: !224, file: !1, line: 255, type: !7)
!228 = !DILocalVariable(name: "kend", scope: !224, file: !1, line: 265, type: !7)
!229 = !DILocalVariable(name: "k", scope: !224, file: !1, line: 266, type: !7)
!230 = !DILocalVariable(name: "val_start", scope: !224, file: !1, line: 274, type: !7)
!231 = !DILocalVariable(name: "val_end", scope: !224, file: !1, line: 275, type: !7)
!232 = !DILocation(line: 254, column: 5, scope: !224)
!233 = !DILocation(line: 254, scope: !224)
!234 = !DILocation(line: 255, column: 5, scope: !224)
!235 = !DILocation(line: 255, scope: !224)
!236 = !DILocation(line: 256, column: 38, scope: !224)
!237 = !DILocation(line: 257, column: 7, scope: !224)
!238 = !DILocation(line: 259, column: 5, scope: !224)
!239 = !DILocation(line: 260, column: 11, scope: !224)
!240 = !DILocation(line: 283, column: 5, scope: !224)
!241 = !DILocation(line: 261, column: 23, scope: !224)
!242 = !DILocation(line: 262, column: 30, scope: !224)
!243 = !DILocation(line: 263, column: 29, scope: !224)
!244 = !DILocation(line: 265, column: 9, scope: !224)
!245 = !DILocation(line: 265, scope: !224)
!246 = !DILocation(line: 266, column: 9, scope: !224)
!247 = !DILocation(line: 266, scope: !224)
!248 = !DILocation(line: 267, column: 11, scope: !224)
!249 = !DILocation(line: 269, column: 11, scope: !224)
!250 = !DILocation(line: 270, column: 41, scope: !224)
!251 = !DILocation(line: 271, column: 11, scope: !224)
!252 = !DILocation(line: 272, column: 11, scope: !224)
!253 = !DILocation(line: 274, column: 13, scope: !224)
!254 = !DILocation(line: 274, scope: !224)
!255 = !DILocation(line: 275, column: 13, scope: !224)
!256 = !DILocation(line: 275, scope: !224)
!257 = !DILocation(line: 276, column: 13, scope: !224)
!258 = !DILocation(line: 279, column: 11, scope: !224)
!259 = !DILocation(line: 280, column: 11, scope: !224)
!260 = !DILocation(line: 281, column: 43, scope: !224)
!261 = distinct !DISubprogram(name: "json_object_count", linkageName: "json_object_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !262)
!262 = !{!263, !264, !265}
!263 = !DILocalVariable(name: "len", scope: !261, file: !1, line: 288, type: !7)
!264 = !DILocalVariable(name: "p", scope: !261, file: !1, line: 289, type: !7)
!265 = !DILocalVariable(name: "count", scope: !261, file: !1, line: 295, type: !7)
!266 = !DILocation(line: 288, column: 5, scope: !261)
!267 = !DILocation(line: 288, scope: !261)
!268 = !DILocation(line: 289, column: 5, scope: !261)
!269 = !DILocation(line: 289, scope: !261)
!270 = !DILocation(line: 290, column: 38, scope: !261)
!271 = !DILocation(line: 291, column: 7, scope: !261)
!272 = !DILocation(line: 292, column: 7, scope: !261)
!273 = !DILocation(line: 293, column: 38, scope: !261)
!274 = !DILocation(line: 295, column: 5, scope: !261)
!275 = !DILocation(line: 295, scope: !261)
!276 = !DILocation(line: 296, column: 5, scope: !261)
!277 = !DILocation(line: 297, column: 11, scope: !261)
!278 = !DILocation(line: 312, column: 5, scope: !261)
!279 = !DILocation(line: 298, column: 42, scope: !261)
!280 = !DILocation(line: 300, column: 29, scope: !261)
!281 = !DILocation(line: 301, column: 11, scope: !261)
!282 = !DILocation(line: 303, column: 11, scope: !261)
!283 = !DILocation(line: 304, column: 41, scope: !261)
!284 = !DILocation(line: 305, column: 11, scope: !261)
!285 = !DILocation(line: 307, column: 11, scope: !261)
!286 = !DILocation(line: 308, column: 15, scope: !261)
!287 = !DILocation(line: 309, column: 11, scope: !261)
!288 = !DILocation(line: 310, column: 43, scope: !261)
!289 = distinct !DISubprogram(name: "json_object_keys", linkageName: "json_object_keys", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !290)
!290 = !{!291, !292, !293, !294, !295, !296, !297}
!291 = !DILocalVariable(name: "len", scope: !289, file: !1, line: 318, type: !7)
!292 = !DILocalVariable(name: "p", scope: !289, file: !1, line: 319, type: !7)
!293 = !DILocalVariable(name: "result", scope: !289, file: !1, line: 323, type: !7)
!294 = !DILocalVariable(name: "first", scope: !289, file: !1, line: 324, type: !7)
!295 = !DILocalVariable(name: "ks", scope: !289, file: !1, line: 330, type: !7)
!296 = !DILocalVariable(name: "kend", scope: !289, file: !1, line: 331, type: !7)
!297 = !DILocalVariable(name: "k", scope: !289, file: !1, line: 332, type: !7)
!298 = !DILocation(line: 318, column: 5, scope: !289)
!299 = !DILocation(line: 318, scope: !289)
!300 = !DILocation(line: 319, column: 5, scope: !289)
!301 = !DILocation(line: 319, scope: !289)
!302 = !DILocation(line: 320, column: 38, scope: !289)
!303 = !DILocation(line: 321, column: 7, scope: !289)
!304 = !DILocation(line: 323, column: 5, scope: !289)
!305 = !DILocation(line: 323, scope: !289)
!306 = !DILocation(line: 324, column: 5, scope: !289)
!307 = !DILocation(line: 324, scope: !289)
!308 = !DILocation(line: 325, column: 5, scope: !289)
!309 = !DILocation(line: 326, column: 11, scope: !289)
!310 = !DILocation(line: 348, column: 5, scope: !289)
!311 = !DILocation(line: 327, column: 42, scope: !289)
!312 = !DILocation(line: 328, column: 29, scope: !289)
!313 = !DILocation(line: 330, column: 9, scope: !289)
!314 = !DILocation(line: 330, scope: !289)
!315 = !DILocation(line: 331, column: 9, scope: !289)
!316 = !DILocation(line: 331, scope: !289)
!317 = !DILocation(line: 332, column: 9, scope: !289)
!318 = !DILocation(line: 332, scope: !289)
!319 = !DILocation(line: 333, column: 11, scope: !289)
!320 = !DILocation(line: 335, column: 20, scope: !289)
!321 = !DILocation(line: 336, column: 19, scope: !289)
!322 = !DILocation(line: 338, column: 20, scope: !289)
!323 = !DILocation(line: 341, column: 11, scope: !289)
!324 = !DILocation(line: 342, column: 41, scope: !289)
!325 = !DILocation(line: 343, column: 11, scope: !289)
!326 = !DILocation(line: 344, column: 11, scope: !289)
!327 = !DILocation(line: 345, column: 11, scope: !289)
!328 = !DILocation(line: 346, column: 43, scope: !289)
!329 = distinct !DISubprogram(name: "json_array_get", linkageName: "json_array_get", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !330)
!330 = !{!331, !332, !333, !334, !335}
!331 = !DILocalVariable(name: "len", scope: !329, file: !1, line: 356, type: !7)
!332 = !DILocalVariable(name: "p", scope: !329, file: !1, line: 357, type: !7)
!333 = !DILocalVariable(name: "i", scope: !329, file: !1, line: 363, type: !7)
!334 = !DILocalVariable(name: "val_start", scope: !329, file: !1, line: 368, type: !7)
!335 = !DILocalVariable(name: "val_end", scope: !329, file: !1, line: 369, type: !7)
!336 = !DILocation(line: 356, column: 5, scope: !329)
!337 = !DILocation(line: 356, scope: !329)
!338 = !DILocation(line: 357, column: 5, scope: !329)
!339 = !DILocation(line: 357, scope: !329)
!340 = !DILocation(line: 358, column: 37, scope: !329)
!341 = !DILocation(line: 359, column: 7, scope: !329)
!342 = !DILocation(line: 360, column: 7, scope: !329)
!343 = !DILocation(line: 361, column: 37, scope: !329)
!344 = !DILocation(line: 363, column: 5, scope: !329)
!345 = !DILocation(line: 363, scope: !329)
!346 = !DILocation(line: 364, column: 5, scope: !329)
!347 = !DILocation(line: 365, column: 11, scope: !329)
!348 = !DILocation(line: 377, column: 5, scope: !329)
!349 = !DILocation(line: 366, column: 41, scope: !329)
!350 = !DILocation(line: 368, column: 13, scope: !329)
!351 = !DILocation(line: 368, scope: !329)
!352 = !DILocation(line: 369, column: 13, scope: !329)
!353 = !DILocation(line: 369, scope: !329)
!354 = !DILocation(line: 370, column: 13, scope: !329)
!355 = !DILocation(line: 372, column: 11, scope: !329)
!356 = !DILocation(line: 373, column: 11, scope: !329)
!357 = !DILocation(line: 374, column: 11, scope: !329)
!358 = !DILocation(line: 375, column: 43, scope: !329)
!359 = distinct !DISubprogram(name: "json_array_count", linkageName: "json_array_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !360)
!360 = !{!361, !362, !363}
!361 = !DILocalVariable(name: "len", scope: !359, file: !1, line: 382, type: !7)
!362 = !DILocalVariable(name: "p", scope: !359, file: !1, line: 383, type: !7)
!363 = !DILocalVariable(name: "count", scope: !359, file: !1, line: 389, type: !7)
!364 = !DILocation(line: 382, column: 5, scope: !359)
!365 = !DILocation(line: 382, scope: !359)
!366 = !DILocation(line: 383, column: 5, scope: !359)
!367 = !DILocation(line: 383, scope: !359)
!368 = !DILocation(line: 384, column: 37, scope: !359)
!369 = !DILocation(line: 385, column: 7, scope: !359)
!370 = !DILocation(line: 386, column: 7, scope: !359)
!371 = !DILocation(line: 387, column: 37, scope: !359)
!372 = !DILocation(line: 389, column: 5, scope: !359)
!373 = !DILocation(line: 389, scope: !359)
!374 = !DILocation(line: 390, column: 5, scope: !359)
!375 = !DILocation(line: 391, column: 11, scope: !359)
!376 = !DILocation(line: 398, column: 5, scope: !359)
!377 = !DILocation(line: 392, column: 41, scope: !359)
!378 = !DILocation(line: 393, column: 11, scope: !359)
!379 = !DILocation(line: 394, column: 15, scope: !359)
!380 = !DILocation(line: 395, column: 11, scope: !359)
!381 = !DILocation(line: 396, column: 43, scope: !359)
!382 = distinct !DISubprogram(name: "json_validate", linkageName: "json_validate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !383)
!383 = !{!384, !385, !386, !387}
!384 = !DILocalVariable(name: "len", scope: !382, file: !1, line: 405, type: !7)
!385 = !DILocalVariable(name: "p", scope: !382, file: !1, line: 407, type: !7)
!386 = !DILocalVariable(name: "end", scope: !382, file: !1, line: 409, type: !7)
!387 = !DILocalVariable(name: "final_pos", scope: !382, file: !1, line: 411, type: !7)
!388 = !DILocation(line: 405, column: 5, scope: !382)
!389 = !DILocation(line: 405, scope: !382)
!390 = !DILocation(line: 406, column: 19, scope: !382)
!391 = !DILocation(line: 407, column: 5, scope: !382)
!392 = !DILocation(line: 407, scope: !382)
!393 = !DILocation(line: 408, column: 19, scope: !382)
!394 = !DILocation(line: 409, column: 5, scope: !382)
!395 = !DILocation(line: 409, scope: !382)
!396 = !DILocation(line: 411, column: 5, scope: !382)
!397 = !DILocation(line: 411, scope: !382)
!398 = !DILocation(line: 412, column: 5, scope: !382)
!399 = distinct !DISubprogram(name: "json_parse_value_at", linkageName: "json_parse_value_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !400)
!400 = !{!401, !402, !403}
!401 = !DILocalVariable(name: "len", scope: !399, file: !1, line: 419, type: !7)
!402 = !DILocalVariable(name: "p", scope: !399, file: !1, line: 420, type: !7)
!403 = !DILocalVariable(name: "end", scope: !399, file: !1, line: 422, type: !7)
!404 = !DILocation(line: 419, column: 5, scope: !399)
!405 = !DILocation(line: 419, scope: !399)
!406 = !DILocation(line: 420, column: 5, scope: !399)
!407 = !DILocation(line: 420, scope: !399)
!408 = !DILocation(line: 421, column: 19, scope: !399)
!409 = !DILocation(line: 422, column: 5, scope: !399)
!410 = !DILocation(line: 422, scope: !399)
!411 = !DILocation(line: 423, column: 19, scope: !399)
!412 = !DILocation(line: 424, column: 5, scope: !399)
