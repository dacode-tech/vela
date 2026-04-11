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

declare void @println(ptr)

declare i1 @json_is_whitespace(i64)

declare i64 @json_skip_whitespace(ptr, i64)

declare i1 @json_is_valid_escape(i64)

declare ptr @json_dq_char()

declare ptr @json_bs_char()

declare ptr @fmt_newline_str()

declare ptr @fmt_cr_str()

declare ptr @fmt_tab_str()

declare ptr @fmt_backslash_str()

declare ptr @fmt_fslash_str()

declare i64 @json_skip_string(ptr, i64)

declare i64 @json_skip_number(ptr, i64)

declare i64 @str_eq(ptr, ptr)

declare ptr @json_cat(ptr, ptr)

define i64 @json_skip_value(ptr %0, i64 %1) !dbg !2 {
entry:
  %input = alloca ptr, align 8
  store ptr %0, ptr %input, align 8
  %pos = alloca i64, align 8
  store i64 %1, ptr %pos, align 8
  %input1 = load ptr, ptr %input, align 8, !dbg !10
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !10
  %call = call i64 @len(i64 %v.i64), !dbg !10
  %len = alloca i64, align 8, !dbg !10
  store i64 %call, ptr %len, align 8, !dbg !10
    #dbg_declare(ptr %len, !6, !DIExpression(), !11)
  %p = alloca i64, align 8, !dbg !12
  %input2 = load ptr, ptr %input, align 8, !dbg !12
  %v.i643 = ptrtoint ptr %input2 to i64, !dbg !12
  %pos4 = load i64, ptr %pos, align 8, !dbg !12
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !12
  %call5 = call i64 @json_skip_whitespace(ptr %a.ptr, i64 %pos4), !dbg !12
  store i64 %call5, ptr %p, align 8, !dbg !12
    #dbg_declare(ptr %p, !8, !DIExpression(), !13)
  %p6 = load i64, ptr %p, align 8, !dbg !12
  %ge = icmp sge i64 %p6, %call, !dbg !12
  %ge.i64 = zext i1 %ge to i64, !dbg !12
  %cond = trunc i64 %ge.i64 to i1, !dbg !12
  br i1 %cond, label %then, label %else, !dbg !12

then:                                             ; preds = %entry
  %p7 = load i64, ptr %p, align 8, !dbg !14
  ret i64 %p7, !dbg !14

else:                                             ; preds = %entry
  br label %merge, !dbg !14

merge:                                            ; preds = %else
  %input8 = load ptr, ptr %input, align 8, !dbg !15
  %v.i649 = ptrtoint ptr %input8 to i64, !dbg !15
  %p10 = load i64, ptr %p, align 8, !dbg !15
  %chr = call i64 @byte_at(i64 %v.i649, i64 %p10), !dbg !15
  %ch = alloca i64, align 8, !dbg !15
  store i64 %chr, ptr %ch, align 8, !dbg !15
    #dbg_declare(ptr %ch, !9, !DIExpression(), !16)
  %eq = icmp eq i64 %chr, 34, !dbg !15
  %eq.i64 = zext i1 %eq to i64, !dbg !15
  %cond11 = trunc i64 %eq.i64 to i1, !dbg !15
  br i1 %cond11, label %then12, label %else13, !dbg !15

then12:                                           ; preds = %merge
  %input15 = load ptr, ptr %input, align 8, !dbg !17
  %v.i6416 = ptrtoint ptr %input15 to i64, !dbg !17
  %p17 = load i64, ptr %p, align 8, !dbg !17
  %a.ptr18 = inttoptr i64 %v.i6416 to ptr, !dbg !17
  %call19 = call i64 @json_skip_string(ptr %a.ptr18, i64 %p17), !dbg !17
  ret i64 %call19, !dbg !17

else13:                                           ; preds = %merge
  br label %merge14, !dbg !17

merge14:                                          ; preds = %else13
  %eq20 = icmp eq i64 %chr, 123, !dbg !17
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !17
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !17
  br i1 %cond22, label %then23, label %else24, !dbg !17

then23:                                           ; preds = %merge14
  %input26 = load ptr, ptr %input, align 8, !dbg !18
  %v.i6427 = ptrtoint ptr %input26 to i64, !dbg !18
  %p28 = load i64, ptr %p, align 8, !dbg !18
  %a.ptr29 = inttoptr i64 %v.i6427 to ptr, !dbg !18
  %call30 = call i64 @json_skip_object(ptr %a.ptr29, i64 %p28), !dbg !18
  ret i64 %call30, !dbg !18

else24:                                           ; preds = %merge14
  br label %merge25, !dbg !18

merge25:                                          ; preds = %else24
  %eq31 = icmp eq i64 %chr, 91, !dbg !18
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !18
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !18
  br i1 %cond33, label %then34, label %else35, !dbg !18

then34:                                           ; preds = %merge25
  %input37 = load ptr, ptr %input, align 8, !dbg !19
  %v.i6438 = ptrtoint ptr %input37 to i64, !dbg !19
  %p39 = load i64, ptr %p, align 8, !dbg !19
  %a.ptr40 = inttoptr i64 %v.i6438 to ptr, !dbg !19
  %call41 = call i64 @json_skip_array(ptr %a.ptr40, i64 %p39), !dbg !19
  ret i64 %call41, !dbg !19

else35:                                           ; preds = %merge25
  br label %merge36, !dbg !19

merge36:                                          ; preds = %else35
  %eq42 = icmp eq i64 %chr, 116, !dbg !19
  %eq.i6443 = zext i1 %eq42 to i64, !dbg !19
  %and.l = trunc i64 %eq.i6443 to i1, !dbg !19
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !19

and.rhs:                                          ; preds = %merge36
  %p44 = load i64, ptr %p, align 8, !dbg !19
  %add = add i64 %p44, 4, !dbg !19
  %le = icmp sle i64 %add, %call, !dbg !19
  %le.i64 = zext i1 %le to i64, !dbg !19
  %and.r = trunc i64 %le.i64 to i1, !dbg !19
  br label %and.merge, !dbg !19

and.merge:                                        ; preds = %and.rhs, %merge36
  %and = phi i64 [ 0, %merge36 ], [ %le.i64, %and.rhs ], !dbg !19
  %cond45 = trunc i64 %and to i1, !dbg !19
  br i1 %cond45, label %then46, label %else47, !dbg !19

then46:                                           ; preds = %and.merge
  %p49 = load i64, ptr %p, align 8, !dbg !20
  %add50 = add i64 %p49, 4, !dbg !20
  ret i64 %add50, !dbg !20

else47:                                           ; preds = %and.merge
  br label %merge48, !dbg !20

merge48:                                          ; preds = %else47
  %eq51 = icmp eq i64 %chr, 102, !dbg !20
  %eq.i6452 = zext i1 %eq51 to i64, !dbg !20
  %and.l53 = trunc i64 %eq.i6452 to i1, !dbg !20
  br i1 %and.l53, label %and.rhs54, label %and.merge55, !dbg !20

and.rhs54:                                        ; preds = %merge48
  %p56 = load i64, ptr %p, align 8, !dbg !20
  %add57 = add i64 %p56, 5, !dbg !20
  %le58 = icmp sle i64 %add57, %call, !dbg !20
  %le.i6459 = zext i1 %le58 to i64, !dbg !20
  %and.r60 = trunc i64 %le.i6459 to i1, !dbg !20
  br label %and.merge55, !dbg !20

and.merge55:                                      ; preds = %and.rhs54, %merge48
  %and61 = phi i64 [ 0, %merge48 ], [ %le.i6459, %and.rhs54 ], !dbg !20
  %cond62 = trunc i64 %and61 to i1, !dbg !20
  br i1 %cond62, label %then63, label %else64, !dbg !20

then63:                                           ; preds = %and.merge55
  %p66 = load i64, ptr %p, align 8, !dbg !21
  %add67 = add i64 %p66, 5, !dbg !21
  ret i64 %add67, !dbg !21

else64:                                           ; preds = %and.merge55
  br label %merge65, !dbg !21

merge65:                                          ; preds = %else64
  %eq68 = icmp eq i64 %chr, 110, !dbg !21
  %eq.i6469 = zext i1 %eq68 to i64, !dbg !21
  %and.l70 = trunc i64 %eq.i6469 to i1, !dbg !21
  br i1 %and.l70, label %and.rhs71, label %and.merge72, !dbg !21

and.rhs71:                                        ; preds = %merge65
  %p73 = load i64, ptr %p, align 8, !dbg !21
  %add74 = add i64 %p73, 4, !dbg !21
  %le75 = icmp sle i64 %add74, %call, !dbg !21
  %le.i6476 = zext i1 %le75 to i64, !dbg !21
  %and.r77 = trunc i64 %le.i6476 to i1, !dbg !21
  br label %and.merge72, !dbg !21

and.merge72:                                      ; preds = %and.rhs71, %merge65
  %and78 = phi i64 [ 0, %merge65 ], [ %le.i6476, %and.rhs71 ], !dbg !21
  %cond79 = trunc i64 %and78 to i1, !dbg !21
  br i1 %cond79, label %then80, label %else81, !dbg !21

then80:                                           ; preds = %and.merge72
  %p83 = load i64, ptr %p, align 8, !dbg !22
  %add84 = add i64 %p83, 4, !dbg !22
  ret i64 %add84, !dbg !22

else81:                                           ; preds = %and.merge72
  br label %merge82, !dbg !22

merge82:                                          ; preds = %else81
  %eq85 = icmp eq i64 %chr, 45, !dbg !22
  %eq.i6486 = zext i1 %eq85 to i64, !dbg !22
  %or.l = trunc i64 %eq.i6486 to i1, !dbg !22
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !22

or.rhs:                                           ; preds = %merge82
  %ge87 = icmp sge i64 %chr, 48, !dbg !22
  %ge.i6488 = zext i1 %ge87 to i64, !dbg !22
  %and.l89 = trunc i64 %ge.i6488 to i1, !dbg !22
  br i1 %and.l89, label %and.rhs90, label %and.merge91, !dbg !22

or.merge:                                         ; preds = %and.merge91, %merge82
  %or = phi i64 [ 1, %merge82 ], [ %and95, %and.merge91 ], !dbg !22
  %cond96 = trunc i64 %or to i1, !dbg !22
  br i1 %cond96, label %then97, label %else98, !dbg !22

and.rhs90:                                        ; preds = %or.rhs
  %le92 = icmp sle i64 %chr, 57, !dbg !22
  %le.i6493 = zext i1 %le92 to i64, !dbg !22
  %and.r94 = trunc i64 %le.i6493 to i1, !dbg !22
  br label %and.merge91, !dbg !22

and.merge91:                                      ; preds = %and.rhs90, %or.rhs
  %and95 = phi i64 [ 0, %or.rhs ], [ %le.i6493, %and.rhs90 ], !dbg !22
  br label %or.merge, !dbg !22

then97:                                           ; preds = %or.merge
  %input100 = load ptr, ptr %input, align 8, !dbg !23
  %v.i64101 = ptrtoint ptr %input100 to i64, !dbg !23
  %p102 = load i64, ptr %p, align 8, !dbg !23
  %a.ptr103 = inttoptr i64 %v.i64101 to ptr, !dbg !23
  %call104 = call i64 @json_skip_number(ptr %a.ptr103, i64 %p102), !dbg !23
  ret i64 %call104, !dbg !23

else98:                                           ; preds = %or.merge
  br label %merge99, !dbg !23

merge99:                                          ; preds = %else98
  %p105 = load i64, ptr %p, align 8, !dbg !24
  %add106 = add i64 %p105, 1, !dbg !24
  ret i64 %add106, !dbg !24
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

define i64 @json_skip_object(ptr %0, i64 %1) !dbg !25 {
entry:
  %input = alloca ptr, align 8, !dbg !24
  store ptr %0, ptr %input, align 8, !dbg !24
  %pos = alloca i64, align 8, !dbg !24
  store i64 %1, ptr %pos, align 8, !dbg !24
  %input1 = load ptr, ptr %input, align 8, !dbg !29
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !29
  %call = call i64 @len(i64 %v.i64), !dbg !29
  %len = alloca i64, align 8, !dbg !29
  store i64 %call, ptr %len, align 8, !dbg !29
    #dbg_declare(ptr %len, !27, !DIExpression(), !30)
  %p = alloca i64, align 8, !dbg !31
  %pos2 = load i64, ptr %pos, align 8, !dbg !31
  %add = add i64 %pos2, 1, !dbg !31
  store i64 %add, ptr %p, align 8, !dbg !31
    #dbg_declare(ptr %p, !28, !DIExpression(), !32)
  %input3 = load ptr, ptr %input, align 8, !dbg !33
  %v.i644 = ptrtoint ptr %input3 to i64, !dbg !33
  %p5 = load i64, ptr %p, align 8, !dbg !33
  %a.ptr = inttoptr i64 %v.i644 to ptr, !dbg !33
  %call6 = call i64 @json_skip_whitespace(ptr %a.ptr, i64 %p5), !dbg !33
  store i64 %call6, ptr %p, align 8, !dbg !33
  %p7 = load i64, ptr %p, align 8, !dbg !33
  %lt = icmp slt i64 %p7, %call, !dbg !33
  %lt.i64 = zext i1 %lt to i64, !dbg !33
  %and.l = trunc i64 %lt.i64 to i1, !dbg !33
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !33

and.rhs:                                          ; preds = %entry
  %input8 = load ptr, ptr %input, align 8, !dbg !33
  %v.i649 = ptrtoint ptr %input8 to i64, !dbg !33
  %p10 = load i64, ptr %p, align 8, !dbg !33
  %chr = call i64 @byte_at(i64 %v.i649, i64 %p10), !dbg !33
  %eq = icmp eq i64 %chr, 125, !dbg !33
  %eq.i64 = zext i1 %eq to i64, !dbg !33
  %and.r = trunc i64 %eq.i64 to i1, !dbg !33
  br label %and.merge, !dbg !33

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %eq.i64, %and.rhs ], !dbg !33
  %cond = trunc i64 %and to i1, !dbg !33
  br i1 %cond, label %then, label %else, !dbg !33

then:                                             ; preds = %and.merge
  %p11 = load i64, ptr %p, align 8, !dbg !34
  %add12 = add i64 %p11, 1, !dbg !34
  ret i64 %add12, !dbg !34

else:                                             ; preds = %and.merge
  br label %merge, !dbg !34

merge:                                            ; preds = %else
  br label %while.cond, !dbg !35

while.cond:                                       ; preds = %merge102, %merge
  %p13 = load i64, ptr %p, align 8, !dbg !35
  %lt14 = icmp slt i64 %p13, %call, !dbg !35
  %lt.i6415 = zext i1 %lt14 to i64, !dbg !35
  %cond16 = trunc i64 %lt.i6415 to i1, !dbg !35
  br i1 %cond16, label %while.body, label %while.end, !dbg !35

while.body:                                       ; preds = %while.cond
  %input17 = load ptr, ptr %input, align 8, !dbg !36
  %v.i6418 = ptrtoint ptr %input17 to i64, !dbg !36
  %p19 = load i64, ptr %p, align 8, !dbg !36
  %a.ptr20 = inttoptr i64 %v.i6418 to ptr, !dbg !36
  %call21 = call i64 @json_skip_whitespace(ptr %a.ptr20, i64 %p19), !dbg !36
  store i64 %call21, ptr %p, align 8, !dbg !36
  %p22 = load i64, ptr %p, align 8, !dbg !36
  %ge = icmp sge i64 %p22, %call, !dbg !36
  %ge.i64 = zext i1 %ge to i64, !dbg !36
  %cond23 = trunc i64 %ge.i64 to i1, !dbg !36
  br i1 %cond23, label %then24, label %else25, !dbg !36

while.end:                                        ; preds = %while.cond
  %p105 = load i64, ptr %p, align 8, !dbg !37
  ret i64 %p105, !dbg !37

then24:                                           ; preds = %while.body
  %p27 = load i64, ptr %p, align 8, !dbg !38
  ret i64 %p27, !dbg !38

else25:                                           ; preds = %while.body
  br label %merge26, !dbg !38

merge26:                                          ; preds = %else25
  %input28 = load ptr, ptr %input, align 8, !dbg !38
  %v.i6429 = ptrtoint ptr %input28 to i64, !dbg !38
  %p30 = load i64, ptr %p, align 8, !dbg !38
  %chr31 = call i64 @byte_at(i64 %v.i6429, i64 %p30), !dbg !38
  %eq32 = icmp eq i64 %chr31, 34, !dbg !38
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !38
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !38
  br i1 %cond34, label %then35, label %else36, !dbg !38

then35:                                           ; preds = %merge26
  %input38 = load ptr, ptr %input, align 8, !dbg !39
  %v.i6439 = ptrtoint ptr %input38 to i64, !dbg !39
  %p40 = load i64, ptr %p, align 8, !dbg !39
  %a.ptr41 = inttoptr i64 %v.i6439 to ptr, !dbg !39
  %call42 = call i64 @json_skip_string(ptr %a.ptr41, i64 %p40), !dbg !39
  store i64 %call42, ptr %p, align 8, !dbg !39
  br label %merge37, !dbg !39

else36:                                           ; preds = %merge26
  %p43 = load i64, ptr %p, align 8, !dbg !40
  ret i64 %p43, !dbg !40

merge37:                                          ; preds = %then35
  %input44 = load ptr, ptr %input, align 8, !dbg !41
  %v.i6445 = ptrtoint ptr %input44 to i64, !dbg !41
  %p46 = load i64, ptr %p, align 8, !dbg !41
  %a.ptr47 = inttoptr i64 %v.i6445 to ptr, !dbg !41
  %call48 = call i64 @json_skip_whitespace(ptr %a.ptr47, i64 %p46), !dbg !41
  store i64 %call48, ptr %p, align 8, !dbg !41
  %p49 = load i64, ptr %p, align 8, !dbg !41
  %ge50 = icmp sge i64 %p49, %call, !dbg !41
  %ge.i6451 = zext i1 %ge50 to i64, !dbg !41
  %or.l = trunc i64 %ge.i6451 to i1, !dbg !41
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !41

or.rhs:                                           ; preds = %merge37
  %input52 = load ptr, ptr %input, align 8, !dbg !41
  %v.i6453 = ptrtoint ptr %input52 to i64, !dbg !41
  %p54 = load i64, ptr %p, align 8, !dbg !41
  %chr55 = call i64 @byte_at(i64 %v.i6453, i64 %p54), !dbg !41
  %ne = icmp ne i64 %chr55, 58, !dbg !41
  %ne.i64 = zext i1 %ne to i64, !dbg !41
  br label %or.merge, !dbg !41

or.merge:                                         ; preds = %or.rhs, %merge37
  %or = phi i64 [ 1, %merge37 ], [ %ne.i64, %or.rhs ], !dbg !41
  %cond56 = trunc i64 %or to i1, !dbg !41
  br i1 %cond56, label %then57, label %else58, !dbg !41

then57:                                           ; preds = %or.merge
  %p60 = load i64, ptr %p, align 8, !dbg !42
  ret i64 %p60, !dbg !42

else58:                                           ; preds = %or.merge
  br label %merge59, !dbg !42

merge59:                                          ; preds = %else58
  %p61 = load i64, ptr %p, align 8, !dbg !43
  %add62 = add i64 %p61, 1, !dbg !43
  store i64 %add62, ptr %p, align 8, !dbg !43
  %input63 = load ptr, ptr %input, align 8, !dbg !44
  %v.i6464 = ptrtoint ptr %input63 to i64, !dbg !44
  %p65 = load i64, ptr %p, align 8, !dbg !44
  %a.ptr66 = inttoptr i64 %v.i6464 to ptr, !dbg !44
  %call67 = call i64 @json_skip_value(ptr %a.ptr66, i64 %p65), !dbg !44
  store i64 %call67, ptr %p, align 8, !dbg !44
  %input68 = load ptr, ptr %input, align 8, !dbg !45
  %v.i6469 = ptrtoint ptr %input68 to i64, !dbg !45
  %p70 = load i64, ptr %p, align 8, !dbg !45
  %a.ptr71 = inttoptr i64 %v.i6469 to ptr, !dbg !45
  %call72 = call i64 @json_skip_whitespace(ptr %a.ptr71, i64 %p70), !dbg !45
  store i64 %call72, ptr %p, align 8, !dbg !45
  %p73 = load i64, ptr %p, align 8, !dbg !45
  %ge74 = icmp sge i64 %p73, %call, !dbg !45
  %ge.i6475 = zext i1 %ge74 to i64, !dbg !45
  %cond76 = trunc i64 %ge.i6475 to i1, !dbg !45
  br i1 %cond76, label %then77, label %else78, !dbg !45

then77:                                           ; preds = %merge59
  %p80 = load i64, ptr %p, align 8, !dbg !46
  ret i64 %p80, !dbg !46

else78:                                           ; preds = %merge59
  br label %merge79, !dbg !46

merge79:                                          ; preds = %else78
  %input81 = load ptr, ptr %input, align 8, !dbg !46
  %v.i6482 = ptrtoint ptr %input81 to i64, !dbg !46
  %p83 = load i64, ptr %p, align 8, !dbg !46
  %chr84 = call i64 @byte_at(i64 %v.i6482, i64 %p83), !dbg !46
  %eq85 = icmp eq i64 %chr84, 125, !dbg !46
  %eq.i6486 = zext i1 %eq85 to i64, !dbg !46
  %cond87 = trunc i64 %eq.i6486 to i1, !dbg !46
  br i1 %cond87, label %then88, label %else89, !dbg !46

then88:                                           ; preds = %merge79
  %p91 = load i64, ptr %p, align 8, !dbg !47
  %add92 = add i64 %p91, 1, !dbg !47
  ret i64 %add92, !dbg !47

else89:                                           ; preds = %merge79
  br label %merge90, !dbg !47

merge90:                                          ; preds = %else89
  %input93 = load ptr, ptr %input, align 8, !dbg !47
  %v.i6494 = ptrtoint ptr %input93 to i64, !dbg !47
  %p95 = load i64, ptr %p, align 8, !dbg !47
  %chr96 = call i64 @byte_at(i64 %v.i6494, i64 %p95), !dbg !47
  %eq97 = icmp eq i64 %chr96, 44, !dbg !47
  %eq.i6498 = zext i1 %eq97 to i64, !dbg !47
  %cond99 = trunc i64 %eq.i6498 to i1, !dbg !47
  br i1 %cond99, label %then100, label %else101, !dbg !47

then100:                                          ; preds = %merge90
  %p103 = load i64, ptr %p, align 8, !dbg !48
  %add104 = add i64 %p103, 1, !dbg !48
  store i64 %add104, ptr %p, align 8, !dbg !48
  br label %merge102, !dbg !48

else101:                                          ; preds = %merge90
  br label %merge102, !dbg !48

merge102:                                         ; preds = %else101, %then100
  %ifval = phi i64 [ %add104, %then100 ], [ 0, %else101 ], !dbg !48
  br label %while.cond, !dbg !48
}

define i64 @json_skip_array(ptr %0, i64 %1) !dbg !49 {
entry:
  %input = alloca ptr, align 8, !dbg !37
  store ptr %0, ptr %input, align 8, !dbg !37
  %pos = alloca i64, align 8, !dbg !37
  store i64 %1, ptr %pos, align 8, !dbg !37
  %input1 = load ptr, ptr %input, align 8, !dbg !53
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !53
  %call = call i64 @len(i64 %v.i64), !dbg !53
  %len = alloca i64, align 8, !dbg !53
  store i64 %call, ptr %len, align 8, !dbg !53
    #dbg_declare(ptr %len, !51, !DIExpression(), !54)
  %p = alloca i64, align 8, !dbg !55
  %pos2 = load i64, ptr %pos, align 8, !dbg !55
  %add = add i64 %pos2, 1, !dbg !55
  store i64 %add, ptr %p, align 8, !dbg !55
    #dbg_declare(ptr %p, !52, !DIExpression(), !56)
  %input3 = load ptr, ptr %input, align 8, !dbg !57
  %v.i644 = ptrtoint ptr %input3 to i64, !dbg !57
  %p5 = load i64, ptr %p, align 8, !dbg !57
  %a.ptr = inttoptr i64 %v.i644 to ptr, !dbg !57
  %call6 = call i64 @json_skip_whitespace(ptr %a.ptr, i64 %p5), !dbg !57
  store i64 %call6, ptr %p, align 8, !dbg !57
  %p7 = load i64, ptr %p, align 8, !dbg !57
  %lt = icmp slt i64 %p7, %call, !dbg !57
  %lt.i64 = zext i1 %lt to i64, !dbg !57
  %and.l = trunc i64 %lt.i64 to i1, !dbg !57
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !57

and.rhs:                                          ; preds = %entry
  %input8 = load ptr, ptr %input, align 8, !dbg !57
  %v.i649 = ptrtoint ptr %input8 to i64, !dbg !57
  %p10 = load i64, ptr %p, align 8, !dbg !57
  %chr = call i64 @byte_at(i64 %v.i649, i64 %p10), !dbg !57
  %eq = icmp eq i64 %chr, 93, !dbg !57
  %eq.i64 = zext i1 %eq to i64, !dbg !57
  %and.r = trunc i64 %eq.i64 to i1, !dbg !57
  br label %and.merge, !dbg !57

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %eq.i64, %and.rhs ], !dbg !57
  %cond = trunc i64 %and to i1, !dbg !57
  br i1 %cond, label %then, label %else, !dbg !57

then:                                             ; preds = %and.merge
  %p11 = load i64, ptr %p, align 8, !dbg !58
  %add12 = add i64 %p11, 1, !dbg !58
  ret i64 %add12, !dbg !58

else:                                             ; preds = %and.merge
  br label %merge, !dbg !58

merge:                                            ; preds = %else
  br label %while.cond, !dbg !59

while.cond:                                       ; preds = %merge54, %merge
  %p13 = load i64, ptr %p, align 8, !dbg !59
  %lt14 = icmp slt i64 %p13, %call, !dbg !59
  %lt.i6415 = zext i1 %lt14 to i64, !dbg !59
  %cond16 = trunc i64 %lt.i6415 to i1, !dbg !59
  br i1 %cond16, label %while.body, label %while.end, !dbg !59

while.body:                                       ; preds = %while.cond
  %input17 = load ptr, ptr %input, align 8, !dbg !60
  %v.i6418 = ptrtoint ptr %input17 to i64, !dbg !60
  %p19 = load i64, ptr %p, align 8, !dbg !60
  %a.ptr20 = inttoptr i64 %v.i6418 to ptr, !dbg !60
  %call21 = call i64 @json_skip_value(ptr %a.ptr20, i64 %p19), !dbg !60
  store i64 %call21, ptr %p, align 8, !dbg !60
  %input22 = load ptr, ptr %input, align 8, !dbg !61
  %v.i6423 = ptrtoint ptr %input22 to i64, !dbg !61
  %p24 = load i64, ptr %p, align 8, !dbg !61
  %a.ptr25 = inttoptr i64 %v.i6423 to ptr, !dbg !61
  %call26 = call i64 @json_skip_whitespace(ptr %a.ptr25, i64 %p24), !dbg !61
  store i64 %call26, ptr %p, align 8, !dbg !61
  %p27 = load i64, ptr %p, align 8, !dbg !61
  %ge = icmp sge i64 %p27, %call, !dbg !61
  %ge.i64 = zext i1 %ge to i64, !dbg !61
  %cond28 = trunc i64 %ge.i64 to i1, !dbg !61
  br i1 %cond28, label %then29, label %else30, !dbg !61

while.end:                                        ; preds = %while.cond
  %p57 = load i64, ptr %p, align 8, !dbg !62
  ret i64 %p57, !dbg !62

then29:                                           ; preds = %while.body
  %p32 = load i64, ptr %p, align 8, !dbg !63
  ret i64 %p32, !dbg !63

else30:                                           ; preds = %while.body
  br label %merge31, !dbg !63

merge31:                                          ; preds = %else30
  %input33 = load ptr, ptr %input, align 8, !dbg !63
  %v.i6434 = ptrtoint ptr %input33 to i64, !dbg !63
  %p35 = load i64, ptr %p, align 8, !dbg !63
  %chr36 = call i64 @byte_at(i64 %v.i6434, i64 %p35), !dbg !63
  %eq37 = icmp eq i64 %chr36, 93, !dbg !63
  %eq.i6438 = zext i1 %eq37 to i64, !dbg !63
  %cond39 = trunc i64 %eq.i6438 to i1, !dbg !63
  br i1 %cond39, label %then40, label %else41, !dbg !63

then40:                                           ; preds = %merge31
  %p43 = load i64, ptr %p, align 8, !dbg !64
  %add44 = add i64 %p43, 1, !dbg !64
  ret i64 %add44, !dbg !64

else41:                                           ; preds = %merge31
  br label %merge42, !dbg !64

merge42:                                          ; preds = %else41
  %input45 = load ptr, ptr %input, align 8, !dbg !64
  %v.i6446 = ptrtoint ptr %input45 to i64, !dbg !64
  %p47 = load i64, ptr %p, align 8, !dbg !64
  %chr48 = call i64 @byte_at(i64 %v.i6446, i64 %p47), !dbg !64
  %eq49 = icmp eq i64 %chr48, 44, !dbg !64
  %eq.i6450 = zext i1 %eq49 to i64, !dbg !64
  %cond51 = trunc i64 %eq.i6450 to i1, !dbg !64
  br i1 %cond51, label %then52, label %else53, !dbg !64

then52:                                           ; preds = %merge42
  %p55 = load i64, ptr %p, align 8, !dbg !65
  %add56 = add i64 %p55, 1, !dbg !65
  store i64 %add56, ptr %p, align 8, !dbg !65
  br label %merge54, !dbg !65

else53:                                           ; preds = %merge42
  br label %merge54, !dbg !65

merge54:                                          ; preds = %else53, %then52
  %ifval = phi i64 [ %add56, %then52 ], [ 0, %else53 ], !dbg !65
  br label %while.cond, !dbg !65
}

define ptr @json_parse_string(ptr %0) !dbg !66 {
entry:
  %input = alloca ptr, align 8, !dbg !62
  store ptr %0, ptr %input, align 8, !dbg !62
  %input1 = load ptr, ptr %input, align 8, !dbg !70
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !70
  %call = call i64 @len(i64 %v.i64), !dbg !70
  %len = alloca i64, align 8, !dbg !70
  store i64 %call, ptr %len, align 8, !dbg !70
    #dbg_declare(ptr %len, !68, !DIExpression(), !71)
  %pos = alloca i64, align 8, !dbg !72
  %input2 = load ptr, ptr %input, align 8, !dbg !72
  %v.i643 = ptrtoint ptr %input2 to i64, !dbg !72
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !72
  %call4 = call i64 @json_skip_whitespace(ptr %a.ptr, i64 0), !dbg !72
  store i64 %call4, ptr %pos, align 8, !dbg !72
    #dbg_declare(ptr %pos, !69, !DIExpression(), !73)
  %pos5 = load i64, ptr %pos, align 8, !dbg !72
  %ge = icmp sge i64 %pos5, %call, !dbg !72
  %ge.i64 = zext i1 %ge to i64, !dbg !72
  %cond = trunc i64 %ge.i64 to i1, !dbg !72
  br i1 %cond, label %then, label %else, !dbg !72

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !74

else:                                             ; preds = %entry
  br label %merge, !dbg !74

merge:                                            ; preds = %else
  %input6 = load ptr, ptr %input, align 8, !dbg !74
  %v.i647 = ptrtoint ptr %input6 to i64, !dbg !74
  %pos8 = load i64, ptr %pos, align 8, !dbg !74
  %chr = call i64 @byte_at(i64 %v.i647, i64 %pos8), !dbg !74
  %ne = icmp ne i64 %chr, 34, !dbg !74
  %ne.i64 = zext i1 %ne to i64, !dbg !74
  %cond9 = trunc i64 %ne.i64 to i1, !dbg !74
  br i1 %cond9, label %then10, label %else11, !dbg !74

then10:                                           ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !75

else11:                                           ; preds = %merge
  br label %merge12, !dbg !75

merge12:                                          ; preds = %else11
  %input13 = load ptr, ptr %input, align 8, !dbg !76
  %v.i6414 = ptrtoint ptr %input13 to i64, !dbg !76
  %pos15 = load i64, ptr %pos, align 8, !dbg !76
  %a.ptr16 = inttoptr i64 %v.i6414 to ptr, !dbg !76
  %call17 = call ptr @json_extract_string(ptr %a.ptr16, i64 %pos15), !dbg !76
  %r.i64 = ptrtoint ptr %call17 to i64, !dbg !76
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !76
  ret ptr %ret.ptr, !dbg !76
}

define ptr @json_extract_string(ptr %0, i64 %1) !dbg !77 {
entry:
  %input = alloca ptr, align 8, !dbg !76
  store ptr %0, ptr %input, align 8, !dbg !76
  %pos = alloca i64, align 8, !dbg !76
  store i64 %1, ptr %pos, align 8, !dbg !76
  %input1 = load ptr, ptr %input, align 8, !dbg !92
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !92
  %call = call i64 @len(i64 %v.i64), !dbg !92
  %len = alloca i64, align 8, !dbg !92
  store i64 %call, ptr %len, align 8, !dbg !92
    #dbg_declare(ptr %len, !79, !DIExpression(), !93)
  %p = alloca i64, align 8, !dbg !94
  %pos2 = load i64, ptr %pos, align 8, !dbg !94
  %add = add i64 %pos2, 1, !dbg !94
  store i64 %add, ptr %p, align 8, !dbg !94
    #dbg_declare(ptr %p, !80, !DIExpression(), !95)
  %call3 = call ptr @json_dq_char(), !dbg !96
  %r.i64 = ptrtoint ptr %call3 to i64, !dbg !96
  %dq = alloca i64, align 8, !dbg !96
  store i64 %r.i64, ptr %dq, align 8, !dbg !96
    #dbg_declare(ptr %dq, !81, !DIExpression(), !97)
  %call4 = call ptr @json_bs_char(), !dbg !98
  %r.i645 = ptrtoint ptr %call4 to i64, !dbg !98
  %bs = alloca i64, align 8, !dbg !98
  store i64 %r.i645, ptr %bs, align 8, !dbg !98
    #dbg_declare(ptr %bs, !82, !DIExpression(), !99)
  %result = alloca ptr, align 8, !dbg !100
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !100
    #dbg_declare(ptr %result, !83, !DIExpression(), !101)
  br label %while.cond, !dbg !102

while.cond:                                       ; preds = %merge18, %entry
  %p6 = load i64, ptr %p, align 8, !dbg !102
  %lt = icmp slt i64 %p6, %call, !dbg !102
  %lt.i64 = zext i1 %lt to i64, !dbg !102
  %cond = trunc i64 %lt.i64 to i1, !dbg !102
  br i1 %cond, label %while.body, label %while.end, !dbg !102

while.body:                                       ; preds = %while.cond
  %input7 = load ptr, ptr %input, align 8, !dbg !103
  %v.i648 = ptrtoint ptr %input7 to i64, !dbg !103
  %p9 = load i64, ptr %p, align 8, !dbg !103
  %chr = call i64 @byte_at(i64 %v.i648, i64 %p9), !dbg !103
  %b = alloca i64, align 8, !dbg !103
  store i64 %chr, ptr %b, align 8, !dbg !103
    #dbg_declare(ptr %b, !84, !DIExpression(), !104)
  %eq = icmp eq i64 %chr, 34, !dbg !103
  %eq.i64 = zext i1 %eq to i64, !dbg !103
  %cond10 = trunc i64 %eq.i64 to i1, !dbg !103
  br i1 %cond10, label %then, label %else, !dbg !103

while.end:                                        ; preds = %while.cond
  %result152 = load ptr, ptr %result, align 8, !dbg !105
  %v.i64153 = ptrtoint ptr %result152 to i64, !dbg !105
  %ret.ptr154 = inttoptr i64 %v.i64153 to ptr, !dbg !105
  ret ptr %ret.ptr154, !dbg !105

then:                                             ; preds = %while.body
  %result11 = load ptr, ptr %result, align 8, !dbg !106
  %v.i6412 = ptrtoint ptr %result11 to i64, !dbg !106
  %ret.ptr = inttoptr i64 %v.i6412 to ptr, !dbg !106
  ret ptr %ret.ptr, !dbg !106

else:                                             ; preds = %while.body
  br label %merge, !dbg !106

merge:                                            ; preds = %else
  %eq13 = icmp eq i64 %chr, 92, !dbg !106
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !106
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !106
  br i1 %cond15, label %then16, label %else17, !dbg !106

then16:                                           ; preds = %merge
  %p19 = load i64, ptr %p, align 8, !dbg !107
  %add20 = add i64 %p19, 1, !dbg !107
  store i64 %add20, ptr %p, align 8, !dbg !107
  %p21 = load i64, ptr %p, align 8, !dbg !107
  %ge = icmp sge i64 %p21, %call, !dbg !107
  %ge.i64 = zext i1 %ge to i64, !dbg !107
  %cond22 = trunc i64 %ge.i64 to i1, !dbg !107
  br i1 %cond22, label %then23, label %else24, !dbg !107

else17:                                           ; preds = %merge
  %input139 = load ptr, ptr %input, align 8, !dbg !108
  %v.i64140 = ptrtoint ptr %input139 to i64, !dbg !108
  %p141 = load i64, ptr %p, align 8, !dbg !108
  %p142 = load i64, ptr %p, align 8, !dbg !108
  %add143 = add i64 %p142, 1, !dbg !108
  %call144 = call ptr @slice(i64 %v.i64140, i64 %p141, i64 %add143), !dbg !108
  %r.i64145 = ptrtoint ptr %call144 to i64, !dbg !108
  %ch = alloca i64, align 8, !dbg !108
  store i64 %r.i64145, ptr %ch, align 8, !dbg !108
    #dbg_declare(ptr %ch, !91, !DIExpression(), !109)
  %result146 = load ptr, ptr %result, align 8, !dbg !110
  %concat147 = call ptr @__vela_string_concat(ptr %result146, i64 %r.i64145), !dbg !110
  %concat.i64148 = ptrtoint ptr %concat147 to i64, !dbg !110
  store i64 %concat.i64148, ptr %result, align 8, !dbg !110
  br label %merge18, !dbg !110

merge18:                                          ; preds = %else17, %merge38
  %ifval149 = phi i64 [ %ifval138, %merge38 ], [ %concat.i64148, %else17 ], !dbg !110
  %p150 = load i64, ptr %p, align 8, !dbg !111
  %add151 = add i64 %p150, 1, !dbg !111
  store i64 %add151, ptr %p, align 8, !dbg !111
  br label %while.cond, !dbg !111

then23:                                           ; preds = %then16
  %result26 = load ptr, ptr %result, align 8, !dbg !112
  %v.i6427 = ptrtoint ptr %result26 to i64, !dbg !112
  %ret.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !112
  ret ptr %ret.ptr28, !dbg !112

else24:                                           ; preds = %then16
  br label %merge25, !dbg !112

merge25:                                          ; preds = %else24
  %input29 = load ptr, ptr %input, align 8, !dbg !113
  %v.i6430 = ptrtoint ptr %input29 to i64, !dbg !113
  %p31 = load i64, ptr %p, align 8, !dbg !113
  %chr32 = call i64 @byte_at(i64 %v.i6430, i64 %p31), !dbg !113
  %esc = alloca i64, align 8, !dbg !113
  store i64 %chr32, ptr %esc, align 8, !dbg !113
    #dbg_declare(ptr %esc, !85, !DIExpression(), !114)
  %eq33 = icmp eq i64 %chr32, 34, !dbg !113
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !113
  %cond35 = trunc i64 %eq.i6434 to i1, !dbg !113
  br i1 %cond35, label %then36, label %else37, !dbg !113

then36:                                           ; preds = %merge25
  %result39 = load ptr, ptr %result, align 8, !dbg !115
  %concat = call ptr @__vela_string_concat(ptr %result39, i64 %r.i64), !dbg !115
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !115
  store i64 %concat.i64, ptr %result, align 8, !dbg !115
  br label %merge38, !dbg !115

else37:                                           ; preds = %merge25
  %eq40 = icmp eq i64 %chr32, 92, !dbg !115
  %eq.i6441 = zext i1 %eq40 to i64, !dbg !115
  %cond42 = trunc i64 %eq.i6441 to i1, !dbg !115
  br i1 %cond42, label %then43, label %else44, !dbg !115

merge38:                                          ; preds = %merge45, %then36
  %ifval138 = phi i64 [ %concat.i64, %then36 ], [ %ifval137, %merge45 ], !dbg !116
  br label %merge18, !dbg !116

then43:                                           ; preds = %else37
  %call46 = call ptr @fmt_backslash_str(), !dbg !117
  %r.i6447 = ptrtoint ptr %call46 to i64, !dbg !117
  %bsl = alloca i64, align 8, !dbg !117
  store i64 %r.i6447, ptr %bsl, align 8, !dbg !117
    #dbg_declare(ptr %bsl, !86, !DIExpression(), !118)
  %result48 = load ptr, ptr %result, align 8, !dbg !119
  %concat49 = call ptr @__vela_string_concat(ptr %result48, i64 %r.i6447), !dbg !119
  %concat.i6450 = ptrtoint ptr %concat49 to i64, !dbg !119
  store i64 %concat.i6450, ptr %result, align 8, !dbg !119
  br label %merge45, !dbg !119

else44:                                           ; preds = %else37
  %eq51 = icmp eq i64 %chr32, 47, !dbg !119
  %eq.i6452 = zext i1 %eq51 to i64, !dbg !119
  %cond53 = trunc i64 %eq.i6452 to i1, !dbg !119
  br i1 %cond53, label %then54, label %else55, !dbg !119

merge45:                                          ; preds = %merge56, %then43
  %ifval137 = phi i64 [ %concat.i6450, %then43 ], [ %ifval136, %merge56 ], !dbg !116
  br label %merge38, !dbg !116

then54:                                           ; preds = %else44
  %call57 = call ptr @fmt_fslash_str(), !dbg !120
  %r.i6458 = ptrtoint ptr %call57 to i64, !dbg !120
  %fsl = alloca i64, align 8, !dbg !120
  store i64 %r.i6458, ptr %fsl, align 8, !dbg !120
    #dbg_declare(ptr %fsl, !87, !DIExpression(), !121)
  %result59 = load ptr, ptr %result, align 8, !dbg !122
  %concat60 = call ptr @__vela_string_concat(ptr %result59, i64 %r.i6458), !dbg !122
  %concat.i6461 = ptrtoint ptr %concat60 to i64, !dbg !122
  store i64 %concat.i6461, ptr %result, align 8, !dbg !122
  br label %merge56, !dbg !122

else55:                                           ; preds = %else44
  %eq62 = icmp eq i64 %chr32, 110, !dbg !122
  %eq.i6463 = zext i1 %eq62 to i64, !dbg !122
  %cond64 = trunc i64 %eq.i6463 to i1, !dbg !122
  br i1 %cond64, label %then65, label %else66, !dbg !122

merge56:                                          ; preds = %merge67, %then54
  %ifval136 = phi i64 [ %concat.i6461, %then54 ], [ %ifval135, %merge67 ], !dbg !116
  br label %merge45, !dbg !116

then65:                                           ; preds = %else55
  %call68 = call ptr @fmt_newline_str(), !dbg !123
  %r.i6469 = ptrtoint ptr %call68 to i64, !dbg !123
  %nl = alloca i64, align 8, !dbg !123
  store i64 %r.i6469, ptr %nl, align 8, !dbg !123
    #dbg_declare(ptr %nl, !88, !DIExpression(), !124)
  %result70 = load ptr, ptr %result, align 8, !dbg !125
  %concat71 = call ptr @__vela_string_concat(ptr %result70, i64 %r.i6469), !dbg !125
  %concat.i6472 = ptrtoint ptr %concat71 to i64, !dbg !125
  store i64 %concat.i6472, ptr %result, align 8, !dbg !125
  br label %merge67, !dbg !125

else66:                                           ; preds = %else55
  %eq73 = icmp eq i64 %chr32, 114, !dbg !125
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !125
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !125
  br i1 %cond75, label %then76, label %else77, !dbg !125

merge67:                                          ; preds = %merge78, %then65
  %ifval135 = phi i64 [ %concat.i6472, %then65 ], [ %ifval134, %merge78 ], !dbg !116
  br label %merge56, !dbg !116

then76:                                           ; preds = %else66
  %call79 = call ptr @fmt_cr_str(), !dbg !126
  %r.i6480 = ptrtoint ptr %call79 to i64, !dbg !126
  %cr = alloca i64, align 8, !dbg !126
  store i64 %r.i6480, ptr %cr, align 8, !dbg !126
    #dbg_declare(ptr %cr, !89, !DIExpression(), !127)
  %result81 = load ptr, ptr %result, align 8, !dbg !128
  %concat82 = call ptr @__vela_string_concat(ptr %result81, i64 %r.i6480), !dbg !128
  %concat.i6483 = ptrtoint ptr %concat82 to i64, !dbg !128
  store i64 %concat.i6483, ptr %result, align 8, !dbg !128
  br label %merge78, !dbg !128

else77:                                           ; preds = %else66
  %eq84 = icmp eq i64 %chr32, 116, !dbg !128
  %eq.i6485 = zext i1 %eq84 to i64, !dbg !128
  %cond86 = trunc i64 %eq.i6485 to i1, !dbg !128
  br i1 %cond86, label %then87, label %else88, !dbg !128

merge78:                                          ; preds = %merge89, %then76
  %ifval134 = phi i64 [ %concat.i6483, %then76 ], [ %ifval133, %merge89 ], !dbg !116
  br label %merge67, !dbg !116

then87:                                           ; preds = %else77
  %call90 = call ptr @fmt_tab_str(), !dbg !129
  %r.i6491 = ptrtoint ptr %call90 to i64, !dbg !129
  %tab = alloca i64, align 8, !dbg !129
  store i64 %r.i6491, ptr %tab, align 8, !dbg !129
    #dbg_declare(ptr %tab, !90, !DIExpression(), !130)
  %result92 = load ptr, ptr %result, align 8, !dbg !131
  %concat93 = call ptr @__vela_string_concat(ptr %result92, i64 %r.i6491), !dbg !131
  %concat.i6494 = ptrtoint ptr %concat93 to i64, !dbg !131
  store i64 %concat.i6494, ptr %result, align 8, !dbg !131
  br label %merge89, !dbg !131

else88:                                           ; preds = %else77
  %eq95 = icmp eq i64 %chr32, 98, !dbg !131
  %eq.i6496 = zext i1 %eq95 to i64, !dbg !131
  %cond97 = trunc i64 %eq.i6496 to i1, !dbg !131
  br i1 %cond97, label %then98, label %else99, !dbg !131

merge89:                                          ; preds = %merge100, %then87
  %ifval133 = phi i64 [ %concat.i6494, %then87 ], [ %ifval132, %merge100 ], !dbg !116
  br label %merge78, !dbg !116

then98:                                           ; preds = %else88
  %result101 = load ptr, ptr %result, align 8, !dbg !132
  %concat102 = call ptr @__vela_string_concat(ptr %result101, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !132
  %concat.i64103 = ptrtoint ptr %concat102 to i64, !dbg !132
  store i64 %concat.i64103, ptr %result, align 8, !dbg !132
  br label %merge100, !dbg !132

else99:                                           ; preds = %else88
  %eq104 = icmp eq i64 %chr32, 102, !dbg !132
  %eq.i64105 = zext i1 %eq104 to i64, !dbg !132
  %cond106 = trunc i64 %eq.i64105 to i1, !dbg !132
  br i1 %cond106, label %then107, label %else108, !dbg !132

merge100:                                         ; preds = %merge109, %then98
  %ifval132 = phi i64 [ %concat.i64103, %then98 ], [ %ifval131, %merge109 ], !dbg !116
  br label %merge89, !dbg !116

then107:                                          ; preds = %else99
  %result110 = load ptr, ptr %result, align 8, !dbg !133
  %concat111 = call ptr @__vela_string_concat(ptr %result110, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !133
  %concat.i64112 = ptrtoint ptr %concat111 to i64, !dbg !133
  store i64 %concat.i64112, ptr %result, align 8, !dbg !133
  br label %merge109, !dbg !133

else108:                                          ; preds = %else99
  %eq113 = icmp eq i64 %chr32, 117, !dbg !133
  %eq.i64114 = zext i1 %eq113 to i64, !dbg !133
  %cond115 = trunc i64 %eq.i64114 to i1, !dbg !133
  br i1 %cond115, label %then116, label %else117, !dbg !133

merge109:                                         ; preds = %merge118, %then107
  %ifval131 = phi i64 [ %concat.i64112, %then107 ], [ %ifval130, %merge118 ], !dbg !116
  br label %merge100, !dbg !116

then116:                                          ; preds = %else108
  %p119 = load i64, ptr %p, align 8, !dbg !133
  %add120 = add i64 %p119, 4, !dbg !133
  %le = icmp sle i64 %add120, %call, !dbg !133
  %le.i64 = zext i1 %le to i64, !dbg !133
  %cond121 = trunc i64 %le.i64 to i1, !dbg !133
  br i1 %cond121, label %then122, label %else123, !dbg !133

else117:                                          ; preds = %else108
  br label %merge118, !dbg !116

merge118:                                         ; preds = %else117, %merge124
  %ifval130 = phi i64 [ %concat.i64129, %merge124 ], [ 0, %else117 ], !dbg !116
  br label %merge109, !dbg !116

then122:                                          ; preds = %then116
  %p125 = load i64, ptr %p, align 8, !dbg !134
  %add126 = add i64 %p125, 4, !dbg !134
  store i64 %add126, ptr %p, align 8, !dbg !134
  br label %merge124, !dbg !134

else123:                                          ; preds = %then116
  br label %merge124, !dbg !134

merge124:                                         ; preds = %else123, %then122
  %ifval = phi i64 [ %add126, %then122 ], [ 0, %else123 ], !dbg !134
  %result127 = load ptr, ptr %result, align 8, !dbg !116
  %concat128 = call ptr @__vela_string_concat(ptr %result127, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !116
  %concat.i64129 = ptrtoint ptr %concat128 to i64, !dbg !116
  store i64 %concat.i64129, ptr %result, align 8, !dbg !116
  br label %merge118, !dbg !116
}

declare ptr @__vela_string_concat(ptr, ptr)

declare ptr @slice(ptr, i64, i64)

define i64 @json_parse_number(ptr %0) !dbg !135 {
entry:
  %input = alloca ptr, align 8, !dbg !105
  store ptr %0, ptr %input, align 8, !dbg !105
  %input1 = load ptr, ptr %input, align 8, !dbg !142
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !142
  %call = call i64 @len(i64 %v.i64), !dbg !142
  %len = alloca i64, align 8, !dbg !142
  store i64 %call, ptr %len, align 8, !dbg !142
    #dbg_declare(ptr %len, !137, !DIExpression(), !143)
  %pos = alloca i64, align 8, !dbg !144
  %input2 = load ptr, ptr %input, align 8, !dbg !144
  %v.i643 = ptrtoint ptr %input2 to i64, !dbg !144
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !144
  %call4 = call i64 @json_skip_whitespace(ptr %a.ptr, i64 0), !dbg !144
  store i64 %call4, ptr %pos, align 8, !dbg !144
    #dbg_declare(ptr %pos, !138, !DIExpression(), !145)
  %pos5 = load i64, ptr %pos, align 8, !dbg !144
  %ge = icmp sge i64 %pos5, %call, !dbg !144
  %ge.i64 = zext i1 %ge to i64, !dbg !144
  %cond = trunc i64 %ge.i64 to i1, !dbg !144
  br i1 %cond, label %then, label %else, !dbg !144

then:                                             ; preds = %entry
  ret i64 0, !dbg !146

else:                                             ; preds = %entry
  br label %merge, !dbg !146

merge:                                            ; preds = %else
  %neg = alloca i64, align 8, !dbg !147
  store i64 0, ptr %neg, align 8, !dbg !147
    #dbg_declare(ptr %neg, !139, !DIExpression(), !148)
  %input6 = load ptr, ptr %input, align 8, !dbg !147
  %v.i647 = ptrtoint ptr %input6 to i64, !dbg !147
  %pos8 = load i64, ptr %pos, align 8, !dbg !147
  %chr = call i64 @byte_at(i64 %v.i647, i64 %pos8), !dbg !147
  %eq = icmp eq i64 %chr, 45, !dbg !147
  %eq.i64 = zext i1 %eq to i64, !dbg !147
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !147
  br i1 %cond9, label %then10, label %else11, !dbg !147

then10:                                           ; preds = %merge
  store i64 1, ptr %neg, align 8, !dbg !149
  %pos13 = load i64, ptr %pos, align 8, !dbg !150
  %add = add i64 %pos13, 1, !dbg !150
  store i64 %add, ptr %pos, align 8, !dbg !150
  br label %merge12, !dbg !150

else11:                                           ; preds = %merge
  br label %merge12, !dbg !150

merge12:                                          ; preds = %else11, %then10
  %ifval = phi i64 [ %add, %then10 ], [ 0, %else11 ], !dbg !150
  %result = alloca i64, align 8, !dbg !151
  store i64 0, ptr %result, align 8, !dbg !151
    #dbg_declare(ptr %result, !140, !DIExpression(), !152)
  br label %while.cond, !dbg !153

while.cond:                                       ; preds = %merge25, %merge12
  %pos14 = load i64, ptr %pos, align 8, !dbg !153
  %lt = icmp slt i64 %pos14, %call, !dbg !153
  %lt.i64 = zext i1 %lt to i64, !dbg !153
  %cond15 = trunc i64 %lt.i64 to i1, !dbg !153
  br i1 %cond15, label %while.body, label %while.end, !dbg !153

while.body:                                       ; preds = %while.cond
  %input16 = load ptr, ptr %input, align 8, !dbg !154
  %v.i6417 = ptrtoint ptr %input16 to i64, !dbg !154
  %pos18 = load i64, ptr %pos, align 8, !dbg !154
  %chr19 = call i64 @byte_at(i64 %v.i6417, i64 %pos18), !dbg !154
  %b = alloca i64, align 8, !dbg !154
  store i64 %chr19, ptr %b, align 8, !dbg !154
    #dbg_declare(ptr %b, !141, !DIExpression(), !155)
  %ge20 = icmp sge i64 %chr19, 48, !dbg !154
  %ge.i6421 = zext i1 %ge20 to i64, !dbg !154
  %and.l = trunc i64 %ge.i6421 to i1, !dbg !154
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !154

while.end:                                        ; preds = %while.cond
  %neg38 = load i64, ptr %neg, align 8, !dbg !156
  %cond39 = trunc i64 %neg38 to i1, !dbg !156
  br i1 %cond39, label %then40, label %else41, !dbg !156

and.rhs:                                          ; preds = %while.body
  %le = icmp sle i64 %chr19, 57, !dbg !154
  %le.i64 = zext i1 %le to i64, !dbg !154
  %and.r = trunc i64 %le.i64 to i1, !dbg !154
  br label %and.merge, !dbg !154

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %le.i64, %and.rhs ], !dbg !154
  %cond22 = trunc i64 %and to i1, !dbg !154
  br i1 %cond22, label %then23, label %else24, !dbg !154

then23:                                           ; preds = %and.merge
  %result26 = load i64, ptr %result, align 8, !dbg !157
  %mul = mul i64 %result26, 10, !dbg !157
  %sub = sub i64 %chr19, 48, !dbg !157
  %add27 = add i64 %mul, %sub, !dbg !157
  store i64 %add27, ptr %result, align 8, !dbg !157
  %pos28 = load i64, ptr %pos, align 8, !dbg !158
  %add29 = add i64 %pos28, 1, !dbg !158
  store i64 %add29, ptr %pos, align 8, !dbg !158
  br label %merge25, !dbg !158

else24:                                           ; preds = %and.merge
  %neg30 = load i64, ptr %neg, align 8, !dbg !158
  %cond31 = trunc i64 %neg30 to i1, !dbg !158
  br i1 %cond31, label %then32, label %else33, !dbg !158

merge25:                                          ; preds = %then23
  br label %while.cond, !dbg !156

then32:                                           ; preds = %else24
  %result35 = load i64, ptr %result, align 8, !dbg !159
  %sub36 = sub i64 0, %result35, !dbg !159
  ret i64 %sub36, !dbg !159

else33:                                           ; preds = %else24
  br label %merge34, !dbg !159

merge34:                                          ; preds = %else33
  %result37 = load i64, ptr %result, align 8, !dbg !156
  ret i64 %result37, !dbg !156

then40:                                           ; preds = %while.end
  %result43 = load i64, ptr %result, align 8, !dbg !160
  %sub44 = sub i64 0, %result43, !dbg !160
  ret i64 %sub44, !dbg !160

else41:                                           ; preds = %while.end
  br label %merge42, !dbg !160

merge42:                                          ; preds = %else41
  %result45 = load i64, ptr %result, align 8, !dbg !161
  ret i64 %result45, !dbg !161
}

define i1 @json_parse_bool(ptr %0) !dbg !162 {
entry:
  %input = alloca ptr, align 8, !dbg !161
  store ptr %0, ptr %input, align 8, !dbg !161
  %input1 = load ptr, ptr %input, align 8, !dbg !166
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !166
  %call = call i64 @len(i64 %v.i64), !dbg !166
  %len = alloca i64, align 8, !dbg !166
  store i64 %call, ptr %len, align 8, !dbg !166
    #dbg_declare(ptr %len, !164, !DIExpression(), !167)
  %pos = alloca i64, align 8, !dbg !168
  %input2 = load ptr, ptr %input, align 8, !dbg !168
  %v.i643 = ptrtoint ptr %input2 to i64, !dbg !168
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !168
  %call4 = call i64 @json_skip_whitespace(ptr %a.ptr, i64 0), !dbg !168
  store i64 %call4, ptr %pos, align 8, !dbg !168
    #dbg_declare(ptr %pos, !165, !DIExpression(), !169)
  %pos5 = load i64, ptr %pos, align 8, !dbg !168
  %add = add i64 %pos5, 4, !dbg !168
  %le = icmp sle i64 %add, %call, !dbg !168
  %le.i64 = zext i1 %le to i64, !dbg !168
  %cond = trunc i64 %le.i64 to i1, !dbg !168
  br i1 %cond, label %then, label %else, !dbg !168

then:                                             ; preds = %entry
  %input6 = load ptr, ptr %input, align 8, !dbg !168
  %v.i647 = ptrtoint ptr %input6 to i64, !dbg !168
  %pos8 = load i64, ptr %pos, align 8, !dbg !168
  %pos9 = load i64, ptr %pos, align 8, !dbg !168
  %add10 = add i64 %pos9, 4, !dbg !168
  %call11 = call ptr @slice(i64 %v.i647, i64 %pos8, i64 %add10), !dbg !168
  %r.i64 = ptrtoint ptr %call11 to i64, !dbg !168
  %streq = call i64 @str_eq(i64 %r.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !168
  %cond12 = trunc i64 %streq to i1, !dbg !168
  br i1 %cond12, label %then13, label %else14, !dbg !168

else:                                             ; preds = %entry
  br label %merge, !dbg !170

merge:                                            ; preds = %else, %merge15
  %ifval = phi i64 [ 0, %merge15 ], [ 0, %else ], !dbg !170
  ret i1 false, !dbg !171

then13:                                           ; preds = %then
  ret i1 true, !dbg !170

else14:                                           ; preds = %then
  br label %merge15, !dbg !170

merge15:                                          ; preds = %else14
  br label %merge, !dbg !170
}

define i1 @json_validate_string(ptr %0) !dbg !172 {
entry:
  %input = alloca ptr, align 8, !dbg !171
  store ptr %0, ptr %input, align 8, !dbg !171
  %input1 = load ptr, ptr %input, align 8, !dbg !178
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !178
  %call = call i64 @len(i64 %v.i64), !dbg !178
  %len = alloca i64, align 8, !dbg !178
  store i64 %call, ptr %len, align 8, !dbg !178
    #dbg_declare(ptr %len, !174, !DIExpression(), !179)
  %pos = alloca i64, align 8, !dbg !180
  %input2 = load ptr, ptr %input, align 8, !dbg !180
  %v.i643 = ptrtoint ptr %input2 to i64, !dbg !180
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !180
  %call4 = call i64 @json_skip_whitespace(ptr %a.ptr, i64 0), !dbg !180
  store i64 %call4, ptr %pos, align 8, !dbg !180
    #dbg_declare(ptr %pos, !175, !DIExpression(), !181)
  %pos5 = load i64, ptr %pos, align 8, !dbg !180
  %ge = icmp sge i64 %pos5, %call, !dbg !180
  %ge.i64 = zext i1 %ge to i64, !dbg !180
  %cond = trunc i64 %ge.i64 to i1, !dbg !180
  br i1 %cond, label %then, label %else, !dbg !180

then:                                             ; preds = %entry
  ret i1 false, !dbg !182

else:                                             ; preds = %entry
  br label %merge, !dbg !182

merge:                                            ; preds = %else
  %input6 = load ptr, ptr %input, align 8, !dbg !182
  %v.i647 = ptrtoint ptr %input6 to i64, !dbg !182
  %pos8 = load i64, ptr %pos, align 8, !dbg !182
  %chr = call i64 @byte_at(i64 %v.i647, i64 %pos8), !dbg !182
  %ne = icmp ne i64 %chr, 34, !dbg !182
  %ne.i64 = zext i1 %ne to i64, !dbg !182
  %cond9 = trunc i64 %ne.i64 to i1, !dbg !182
  br i1 %cond9, label %then10, label %else11, !dbg !182

then10:                                           ; preds = %merge
  ret i1 false, !dbg !183

else11:                                           ; preds = %merge
  br label %merge12, !dbg !183

merge12:                                          ; preds = %else11
  %pos13 = load i64, ptr %pos, align 8, !dbg !184
  %add = add i64 %pos13, 1, !dbg !184
  store i64 %add, ptr %pos, align 8, !dbg !184
  br label %while.cond, !dbg !185

while.cond:                                       ; preds = %merge29, %merge12
  %pos14 = load i64, ptr %pos, align 8, !dbg !185
  %lt = icmp slt i64 %pos14, %call, !dbg !185
  %lt.i64 = zext i1 %lt to i64, !dbg !185
  %cond15 = trunc i64 %lt.i64 to i1, !dbg !185
  br i1 %cond15, label %while.body, label %while.end, !dbg !185

while.body:                                       ; preds = %while.cond
  %input16 = load ptr, ptr %input, align 8, !dbg !186
  %v.i6417 = ptrtoint ptr %input16 to i64, !dbg !186
  %pos18 = load i64, ptr %pos, align 8, !dbg !186
  %chr19 = call i64 @byte_at(i64 %v.i6417, i64 %pos18), !dbg !186
  %b = alloca i64, align 8, !dbg !186
  store i64 %chr19, ptr %b, align 8, !dbg !186
    #dbg_declare(ptr %b, !176, !DIExpression(), !187)
  %eq = icmp eq i64 %chr19, 34, !dbg !186
  %eq.i64 = zext i1 %eq to i64, !dbg !186
  %cond20 = trunc i64 %eq.i64 to i1, !dbg !186
  br i1 %cond20, label %then21, label %else22, !dbg !186

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !188

then21:                                           ; preds = %while.body
  ret i1 true, !dbg !189

else22:                                           ; preds = %while.body
  br label %merge23, !dbg !189

merge23:                                          ; preds = %else22
  %eq24 = icmp eq i64 %chr19, 92, !dbg !189
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !189
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !189
  br i1 %cond26, label %then27, label %else28, !dbg !189

then27:                                           ; preds = %merge23
  %pos30 = load i64, ptr %pos, align 8, !dbg !190
  %add31 = add i64 %pos30, 1, !dbg !190
  store i64 %add31, ptr %pos, align 8, !dbg !190
  %pos32 = load i64, ptr %pos, align 8, !dbg !190
  %ge33 = icmp sge i64 %pos32, %call, !dbg !190
  %ge.i6434 = zext i1 %ge33 to i64, !dbg !190
  %cond35 = trunc i64 %ge.i6434 to i1, !dbg !190
  br i1 %cond35, label %then36, label %else37, !dbg !190

else28:                                           ; preds = %merge23
  %lt64 = icmp slt i64 %chr19, 32, !dbg !191
  %lt.i6465 = zext i1 %lt64 to i64, !dbg !191
  %cond66 = trunc i64 %lt.i6465 to i1, !dbg !191
  br i1 %cond66, label %then67, label %else68, !dbg !191

merge29:                                          ; preds = %merge69, %merge48
  %ifval70 = phi i64 [ %ifval, %merge48 ], [ 0, %merge69 ], !dbg !192
  %pos71 = load i64, ptr %pos, align 8, !dbg !193
  %add72 = add i64 %pos71, 1, !dbg !193
  store i64 %add72, ptr %pos, align 8, !dbg !193
  br label %while.cond, !dbg !193

then36:                                           ; preds = %then27
  ret i1 false, !dbg !194

else37:                                           ; preds = %then27
  br label %merge38, !dbg !194

merge38:                                          ; preds = %else37
  %input39 = load ptr, ptr %input, align 8, !dbg !195
  %v.i6440 = ptrtoint ptr %input39 to i64, !dbg !195
  %pos41 = load i64, ptr %pos, align 8, !dbg !195
  %chr42 = call i64 @byte_at(i64 %v.i6440, i64 %pos41), !dbg !195
  %esc = alloca i64, align 8, !dbg !195
  store i64 %chr42, ptr %esc, align 8, !dbg !195
    #dbg_declare(ptr %esc, !177, !DIExpression(), !196)
  %eq43 = icmp eq i64 %chr42, 117, !dbg !195
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !195
  %cond45 = trunc i64 %eq.i6444 to i1, !dbg !195
  br i1 %cond45, label %then46, label %else47, !dbg !195

then46:                                           ; preds = %merge38
  %pos49 = load i64, ptr %pos, align 8, !dbg !195
  %add50 = add i64 %pos49, 4, !dbg !195
  %ge51 = icmp sge i64 %add50, %call, !dbg !195
  %ge.i6452 = zext i1 %ge51 to i64, !dbg !195
  %cond53 = trunc i64 %ge.i6452 to i1, !dbg !195
  br i1 %cond53, label %then54, label %else55, !dbg !195

else47:                                           ; preds = %merge38
  %call59 = call i1 @json_is_valid_escape(i64 %chr42), !dbg !197
  %p.i64 = zext i1 %call59 to i64, !dbg !197
  %not.cmp = icmp eq i64 %p.i64, 0, !dbg !197
  %not = zext i1 %not.cmp to i64, !dbg !197
  %cond60 = trunc i64 %not to i1, !dbg !197
  br i1 %cond60, label %then61, label %else62, !dbg !197

merge48:                                          ; preds = %merge63, %merge56
  %ifval = phi i64 [ %add58, %merge56 ], [ 0, %merge63 ], !dbg !191
  br label %merge29, !dbg !191

then54:                                           ; preds = %then46
  ret i1 false, !dbg !198

else55:                                           ; preds = %then46
  br label %merge56, !dbg !198

merge56:                                          ; preds = %else55
  %pos57 = load i64, ptr %pos, align 8, !dbg !197
  %add58 = add i64 %pos57, 4, !dbg !197
  store i64 %add58, ptr %pos, align 8, !dbg !197
  br label %merge48, !dbg !197

then61:                                           ; preds = %else47
  ret i1 false, !dbg !191

else62:                                           ; preds = %else47
  br label %merge63, !dbg !191

merge63:                                          ; preds = %else62
  br label %merge48, !dbg !191

then67:                                           ; preds = %else28
  ret i1 false, !dbg !192

else68:                                           ; preds = %else28
  br label %merge69, !dbg !192

merge69:                                          ; preds = %else68
  br label %merge29, !dbg !192
}

define ptr @json_detect_type(ptr %0) !dbg !199 {
entry:
  %input = alloca ptr, align 8, !dbg !188
  store ptr %0, ptr %input, align 8, !dbg !188
  %input1 = load ptr, ptr %input, align 8, !dbg !204
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !204
  %call = call i64 @len(i64 %v.i64), !dbg !204
  %len = alloca i64, align 8, !dbg !204
  store i64 %call, ptr %len, align 8, !dbg !204
    #dbg_declare(ptr %len, !201, !DIExpression(), !205)
  %pos = alloca i64, align 8, !dbg !206
  %input2 = load ptr, ptr %input, align 8, !dbg !206
  %v.i643 = ptrtoint ptr %input2 to i64, !dbg !206
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !206
  %call4 = call i64 @json_skip_whitespace(ptr %a.ptr, i64 0), !dbg !206
  store i64 %call4, ptr %pos, align 8, !dbg !206
    #dbg_declare(ptr %pos, !202, !DIExpression(), !207)
  %pos5 = load i64, ptr %pos, align 8, !dbg !206
  %ge = icmp sge i64 %pos5, %call, !dbg !206
  %ge.i64 = zext i1 %ge to i64, !dbg !206
  %cond = trunc i64 %ge.i64 to i1, !dbg !206
  br i1 %cond, label %then, label %else, !dbg !206

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !208

else:                                             ; preds = %entry
  br label %merge, !dbg !208

merge:                                            ; preds = %else
  %input6 = load ptr, ptr %input, align 8, !dbg !209
  %v.i647 = ptrtoint ptr %input6 to i64, !dbg !209
  %pos8 = load i64, ptr %pos, align 8, !dbg !209
  %chr = call i64 @byte_at(i64 %v.i647, i64 %pos8), !dbg !209
  %b = alloca i64, align 8, !dbg !209
  store i64 %chr, ptr %b, align 8, !dbg !209
    #dbg_declare(ptr %b, !203, !DIExpression(), !210)
  %eq = icmp eq i64 %chr, 34, !dbg !209
  %eq.i64 = zext i1 %eq to i64, !dbg !209
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !209
  br i1 %cond9, label %then10, label %else11, !dbg !209

then10:                                           ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !211

else11:                                           ; preds = %merge
  br label %merge12, !dbg !211

merge12:                                          ; preds = %else11
  %eq13 = icmp eq i64 %chr, 123, !dbg !211
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !211
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !211
  br i1 %cond15, label %then16, label %else17, !dbg !211

then16:                                           ; preds = %merge12
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !212

else17:                                           ; preds = %merge12
  br label %merge18, !dbg !212

merge18:                                          ; preds = %else17
  %eq19 = icmp eq i64 %chr, 91, !dbg !212
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !212
  %cond21 = trunc i64 %eq.i6420 to i1, !dbg !212
  br i1 %cond21, label %then22, label %else23, !dbg !212

then22:                                           ; preds = %merge18
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !213

else23:                                           ; preds = %merge18
  br label %merge24, !dbg !213

merge24:                                          ; preds = %else23
  %eq25 = icmp eq i64 %chr, 116, !dbg !213
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !213
  %cond27 = trunc i64 %eq.i6426 to i1, !dbg !213
  br i1 %cond27, label %then28, label %else29, !dbg !213

then28:                                           ; preds = %merge24
  %pos31 = load i64, ptr %pos, align 8, !dbg !213
  %add = add i64 %pos31, 4, !dbg !213
  %le = icmp sle i64 %add, %call, !dbg !213
  %le.i64 = zext i1 %le to i64, !dbg !213
  %cond32 = trunc i64 %le.i64 to i1, !dbg !213
  br i1 %cond32, label %then33, label %else34, !dbg !213

else29:                                           ; preds = %merge24
  br label %merge30, !dbg !214

merge30:                                          ; preds = %else29, %merge35
  %ifval46 = phi i64 [ %ifval, %merge35 ], [ 0, %else29 ], !dbg !214
  %eq47 = icmp eq i64 %chr, 102, !dbg !214
  %eq.i6448 = zext i1 %eq47 to i64, !dbg !214
  %cond49 = trunc i64 %eq.i6448 to i1, !dbg !214
  br i1 %cond49, label %then50, label %else51, !dbg !214

then33:                                           ; preds = %then28
  %input36 = load ptr, ptr %input, align 8, !dbg !213
  %v.i6437 = ptrtoint ptr %input36 to i64, !dbg !213
  %pos38 = load i64, ptr %pos, align 8, !dbg !213
  %pos39 = load i64, ptr %pos, align 8, !dbg !213
  %add40 = add i64 %pos39, 4, !dbg !213
  %call41 = call ptr @slice(i64 %v.i6437, i64 %pos38, i64 %add40), !dbg !213
  %r.i64 = ptrtoint ptr %call41 to i64, !dbg !213
  %streq = call i64 @str_eq(i64 %r.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !213
  %cond42 = trunc i64 %streq to i1, !dbg !213
  br i1 %cond42, label %then43, label %else44, !dbg !213

else34:                                           ; preds = %then28
  br label %merge35, !dbg !214

merge35:                                          ; preds = %else34, %merge45
  %ifval = phi i64 [ 0, %merge45 ], [ 0, %else34 ], !dbg !214
  br label %merge30, !dbg !214

then43:                                           ; preds = %then33
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !214

else44:                                           ; preds = %then33
  br label %merge45, !dbg !214

merge45:                                          ; preds = %else44
  br label %merge35, !dbg !214

then50:                                           ; preds = %merge30
  %pos53 = load i64, ptr %pos, align 8, !dbg !214
  %add54 = add i64 %pos53, 5, !dbg !214
  %le55 = icmp sle i64 %add54, %call, !dbg !214
  %le.i6456 = zext i1 %le55 to i64, !dbg !214
  %cond57 = trunc i64 %le.i6456 to i1, !dbg !214
  br i1 %cond57, label %then58, label %else59, !dbg !214

else51:                                           ; preds = %merge30
  br label %merge52, !dbg !215

merge52:                                          ; preds = %else51, %merge60
  %ifval74 = phi i64 [ %ifval73, %merge60 ], [ 0, %else51 ], !dbg !215
  %eq75 = icmp eq i64 %chr, 110, !dbg !215
  %eq.i6476 = zext i1 %eq75 to i64, !dbg !215
  %cond77 = trunc i64 %eq.i6476 to i1, !dbg !215
  br i1 %cond77, label %then78, label %else79, !dbg !215

then58:                                           ; preds = %then50
  %input61 = load ptr, ptr %input, align 8, !dbg !214
  %v.i6462 = ptrtoint ptr %input61 to i64, !dbg !214
  %pos63 = load i64, ptr %pos, align 8, !dbg !214
  %pos64 = load i64, ptr %pos, align 8, !dbg !214
  %add65 = add i64 %pos64, 5, !dbg !214
  %call66 = call ptr @slice(i64 %v.i6462, i64 %pos63, i64 %add65), !dbg !214
  %r.i6467 = ptrtoint ptr %call66 to i64, !dbg !214
  %streq68 = call i64 @str_eq(i64 %r.i6467, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !214
  %cond69 = trunc i64 %streq68 to i1, !dbg !214
  br i1 %cond69, label %then70, label %else71, !dbg !214

else59:                                           ; preds = %then50
  br label %merge60, !dbg !215

merge60:                                          ; preds = %else59, %merge72
  %ifval73 = phi i64 [ 0, %merge72 ], [ 0, %else59 ], !dbg !215
  br label %merge52, !dbg !215

then70:                                           ; preds = %then58
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !215

else71:                                           ; preds = %then58
  br label %merge72, !dbg !215

merge72:                                          ; preds = %else71
  br label %merge60, !dbg !215

then78:                                           ; preds = %merge52
  %pos81 = load i64, ptr %pos, align 8, !dbg !215
  %add82 = add i64 %pos81, 4, !dbg !215
  %le83 = icmp sle i64 %add82, %call, !dbg !215
  %le.i6484 = zext i1 %le83 to i64, !dbg !215
  %cond85 = trunc i64 %le.i6484 to i1, !dbg !215
  br i1 %cond85, label %then86, label %else87, !dbg !215

else79:                                           ; preds = %merge52
  br label %merge80, !dbg !216

merge80:                                          ; preds = %else79, %merge88
  %ifval102 = phi i64 [ %ifval101, %merge88 ], [ 0, %else79 ], !dbg !216
  %eq103 = icmp eq i64 %chr, 45, !dbg !216
  %eq.i64104 = zext i1 %eq103 to i64, !dbg !216
  %cond105 = trunc i64 %eq.i64104 to i1, !dbg !216
  br i1 %cond105, label %then106, label %else107, !dbg !216

then86:                                           ; preds = %then78
  %input89 = load ptr, ptr %input, align 8, !dbg !215
  %v.i6490 = ptrtoint ptr %input89 to i64, !dbg !215
  %pos91 = load i64, ptr %pos, align 8, !dbg !215
  %pos92 = load i64, ptr %pos, align 8, !dbg !215
  %add93 = add i64 %pos92, 4, !dbg !215
  %call94 = call ptr @slice(i64 %v.i6490, i64 %pos91, i64 %add93), !dbg !215
  %r.i6495 = ptrtoint ptr %call94 to i64, !dbg !215
  %streq96 = call i64 @str_eq(i64 %r.i6495, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !215
  %cond97 = trunc i64 %streq96 to i1, !dbg !215
  br i1 %cond97, label %then98, label %else99, !dbg !215

else87:                                           ; preds = %then78
  br label %merge88, !dbg !216

merge88:                                          ; preds = %else87, %merge100
  %ifval101 = phi i64 [ 0, %merge100 ], [ 0, %else87 ], !dbg !216
  br label %merge80, !dbg !216

then98:                                           ; preds = %then86
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !216

else99:                                           ; preds = %then86
  br label %merge100, !dbg !216

merge100:                                         ; preds = %else99
  br label %merge88, !dbg !216

then106:                                          ; preds = %merge80
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !217

else107:                                          ; preds = %merge80
  br label %merge108, !dbg !217

merge108:                                         ; preds = %else107
  %ge109 = icmp sge i64 %chr, 48, !dbg !217
  %ge.i64110 = zext i1 %ge109 to i64, !dbg !217
  %and.l = trunc i64 %ge.i64110 to i1, !dbg !217
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !217

and.rhs:                                          ; preds = %merge108
  %le111 = icmp sle i64 %chr, 57, !dbg !217
  %le.i64112 = zext i1 %le111 to i64, !dbg !217
  %and.r = trunc i64 %le.i64112 to i1, !dbg !217
  br label %and.merge, !dbg !217

and.merge:                                        ; preds = %and.rhs, %merge108
  %and = phi i64 [ 0, %merge108 ], [ %le.i64112, %and.rhs ], !dbg !217
  %cond113 = trunc i64 %and to i1, !dbg !217
  br i1 %cond113, label %then114, label %else115, !dbg !217

then114:                                          ; preds = %and.merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !218

else115:                                          ; preds = %and.merge
  br label %merge116, !dbg !218

merge116:                                         ; preds = %else115
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !219
}

define ptr @json_object_get(ptr %0, ptr %1) !dbg !220 {
entry:
  %input = alloca ptr, align 8, !dbg !219
  store ptr %0, ptr %input, align 8, !dbg !219
  %key = alloca ptr, align 8, !dbg !219
  store ptr %1, ptr %key, align 8, !dbg !219
  %input1 = load ptr, ptr %input, align 8, !dbg !228
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !228
  %call = call i64 @len(i64 %v.i64), !dbg !228
  %len = alloca i64, align 8, !dbg !228
  store i64 %call, ptr %len, align 8, !dbg !228
    #dbg_declare(ptr %len, !222, !DIExpression(), !229)
  %p = alloca i64, align 8, !dbg !230
  %input2 = load ptr, ptr %input, align 8, !dbg !230
  %v.i643 = ptrtoint ptr %input2 to i64, !dbg !230
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !230
  %call4 = call i64 @json_skip_whitespace(ptr %a.ptr, i64 0), !dbg !230
  store i64 %call4, ptr %p, align 8, !dbg !230
    #dbg_declare(ptr %p, !223, !DIExpression(), !231)
  %p5 = load i64, ptr %p, align 8, !dbg !230
  %ge = icmp sge i64 %p5, %call, !dbg !230
  %ge.i64 = zext i1 %ge to i64, !dbg !230
  %or.l = trunc i64 %ge.i64 to i1, !dbg !230
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !230

or.rhs:                                           ; preds = %entry
  %input6 = load ptr, ptr %input, align 8, !dbg !230
  %v.i647 = ptrtoint ptr %input6 to i64, !dbg !230
  %p8 = load i64, ptr %p, align 8, !dbg !230
  %chr = call i64 @byte_at(i64 %v.i647, i64 %p8), !dbg !230
  %ne = icmp ne i64 %chr, 123, !dbg !230
  %ne.i64 = zext i1 %ne to i64, !dbg !230
  br label %or.merge, !dbg !230

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ne.i64, %or.rhs ], !dbg !230
  %cond = trunc i64 %or to i1, !dbg !230
  br i1 %cond, label %then, label %else, !dbg !230

then:                                             ; preds = %or.merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), !dbg !232

else:                                             ; preds = %or.merge
  br label %merge, !dbg !232

merge:                                            ; preds = %else
  %p9 = load i64, ptr %p, align 8, !dbg !233
  %add = add i64 %p9, 1, !dbg !233
  store i64 %add, ptr %p, align 8, !dbg !233
  br label %while.cond, !dbg !234

while.cond:                                       ; preds = %merge124, %merge
  %p10 = load i64, ptr %p, align 8, !dbg !234
  %lt = icmp slt i64 %p10, %call, !dbg !234
  %lt.i64 = zext i1 %lt to i64, !dbg !234
  %cond11 = trunc i64 %lt.i64 to i1, !dbg !234
  br i1 %cond11, label %while.body, label %while.end, !dbg !234

while.body:                                       ; preds = %while.cond
  %input12 = load ptr, ptr %input, align 8, !dbg !235
  %v.i6413 = ptrtoint ptr %input12 to i64, !dbg !235
  %p14 = load i64, ptr %p, align 8, !dbg !235
  %a.ptr15 = inttoptr i64 %v.i6413 to ptr, !dbg !235
  %call16 = call i64 @json_skip_whitespace(ptr %a.ptr15, i64 %p14), !dbg !235
  store i64 %call16, ptr %p, align 8, !dbg !235
  %p17 = load i64, ptr %p, align 8, !dbg !235
  %ge18 = icmp sge i64 %p17, %call, !dbg !235
  %ge.i6419 = zext i1 %ge18 to i64, !dbg !235
  %cond20 = trunc i64 %ge.i6419 to i1, !dbg !235
  br i1 %cond20, label %then21, label %else22, !dbg !235

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), !dbg !236

then21:                                           ; preds = %while.body
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !237

else22:                                           ; preds = %while.body
  br label %merge23, !dbg !237

merge23:                                          ; preds = %else22
  %input24 = load ptr, ptr %input, align 8, !dbg !237
  %v.i6425 = ptrtoint ptr %input24 to i64, !dbg !237
  %p26 = load i64, ptr %p, align 8, !dbg !237
  %chr27 = call i64 @byte_at(i64 %v.i6425, i64 %p26), !dbg !237
  %eq = icmp eq i64 %chr27, 125, !dbg !237
  %eq.i64 = zext i1 %eq to i64, !dbg !237
  %cond28 = trunc i64 %eq.i64 to i1, !dbg !237
  br i1 %cond28, label %then29, label %else30, !dbg !237

then29:                                           ; preds = %merge23
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !238

else30:                                           ; preds = %merge23
  br label %merge31, !dbg !238

merge31:                                          ; preds = %else30
  %input32 = load ptr, ptr %input, align 8, !dbg !238
  %v.i6433 = ptrtoint ptr %input32 to i64, !dbg !238
  %p34 = load i64, ptr %p, align 8, !dbg !238
  %chr35 = call i64 @byte_at(i64 %v.i6433, i64 %p34), !dbg !238
  %ne36 = icmp ne i64 %chr35, 34, !dbg !238
  %ne.i6437 = zext i1 %ne36 to i64, !dbg !238
  %cond38 = trunc i64 %ne.i6437 to i1, !dbg !238
  br i1 %cond38, label %then39, label %else40, !dbg !238

then39:                                           ; preds = %merge31
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !239

else40:                                           ; preds = %merge31
  br label %merge41, !dbg !239

merge41:                                          ; preds = %else40
  %input42 = load ptr, ptr %input, align 8, !dbg !240
  %v.i6443 = ptrtoint ptr %input42 to i64, !dbg !240
  %p44 = load i64, ptr %p, align 8, !dbg !240
  %a.ptr45 = inttoptr i64 %v.i6443 to ptr, !dbg !240
  %call46 = call i64 @json_skip_string(ptr %a.ptr45, i64 %p44), !dbg !240
  %kend = alloca i64, align 8, !dbg !240
  store i64 %call46, ptr %kend, align 8, !dbg !240
    #dbg_declare(ptr %kend, !224, !DIExpression(), !241)
  %input47 = load ptr, ptr %input, align 8, !dbg !242
  %v.i6448 = ptrtoint ptr %input47 to i64, !dbg !242
  %p49 = load i64, ptr %p, align 8, !dbg !242
  %add50 = add i64 %p49, 1, !dbg !242
  %sub = sub i64 %call46, 1, !dbg !242
  %call51 = call ptr @slice(i64 %v.i6448, i64 %add50, i64 %sub), !dbg !242
  %r.i64 = ptrtoint ptr %call51 to i64, !dbg !242
  %k = alloca i64, align 8, !dbg !242
  store i64 %r.i64, ptr %k, align 8, !dbg !242
    #dbg_declare(ptr %k, !225, !DIExpression(), !243)
  store i64 %call46, ptr %p, align 8, !dbg !244
  %input52 = load ptr, ptr %input, align 8, !dbg !245
  %v.i6453 = ptrtoint ptr %input52 to i64, !dbg !245
  %p54 = load i64, ptr %p, align 8, !dbg !245
  %a.ptr55 = inttoptr i64 %v.i6453 to ptr, !dbg !245
  %call56 = call i64 @json_skip_whitespace(ptr %a.ptr55, i64 %p54), !dbg !245
  store i64 %call56, ptr %p, align 8, !dbg !245
  %p57 = load i64, ptr %p, align 8, !dbg !245
  %ge58 = icmp sge i64 %p57, %call, !dbg !245
  %ge.i6459 = zext i1 %ge58 to i64, !dbg !245
  %or.l60 = trunc i64 %ge.i6459 to i1, !dbg !245
  br i1 %or.l60, label %or.merge62, label %or.rhs61, !dbg !245

or.rhs61:                                         ; preds = %merge41
  %input63 = load ptr, ptr %input, align 8, !dbg !245
  %v.i6464 = ptrtoint ptr %input63 to i64, !dbg !245
  %p65 = load i64, ptr %p, align 8, !dbg !245
  %chr66 = call i64 @byte_at(i64 %v.i6464, i64 %p65), !dbg !245
  %ne67 = icmp ne i64 %chr66, 58, !dbg !245
  %ne.i6468 = zext i1 %ne67 to i64, !dbg !245
  br label %or.merge62, !dbg !245

or.merge62:                                       ; preds = %or.rhs61, %merge41
  %or69 = phi i64 [ 1, %merge41 ], [ %ne.i6468, %or.rhs61 ], !dbg !245
  %cond70 = trunc i64 %or69 to i1, !dbg !245
  br i1 %cond70, label %then71, label %else72, !dbg !245

then71:                                           ; preds = %or.merge62
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !246

else72:                                           ; preds = %or.merge62
  br label %merge73, !dbg !246

merge73:                                          ; preds = %else72
  %p74 = load i64, ptr %p, align 8, !dbg !247
  %add75 = add i64 %p74, 1, !dbg !247
  store i64 %add75, ptr %p, align 8, !dbg !247
  %input76 = load ptr, ptr %input, align 8, !dbg !248
  %v.i6477 = ptrtoint ptr %input76 to i64, !dbg !248
  %p78 = load i64, ptr %p, align 8, !dbg !248
  %a.ptr79 = inttoptr i64 %v.i6477 to ptr, !dbg !248
  %call80 = call i64 @json_skip_whitespace(ptr %a.ptr79, i64 %p78), !dbg !248
  store i64 %call80, ptr %p, align 8, !dbg !248
  %key81 = load ptr, ptr %key, align 8, !dbg !248
  %v.i6482 = ptrtoint ptr %key81 to i64, !dbg !248
  %a.ptr83 = inttoptr i64 %r.i64 to ptr, !dbg !248
  %a.ptr84 = inttoptr i64 %v.i6482 to ptr, !dbg !248
  %call85 = call i64 @str_eq(ptr %a.ptr83, ptr %a.ptr84), !dbg !248
  %eq86 = icmp eq i64 %call85, 1, !dbg !248
  %eq.i6487 = zext i1 %eq86 to i64, !dbg !248
  %cond88 = trunc i64 %eq.i6487 to i1, !dbg !248
  br i1 %cond88, label %then89, label %else90, !dbg !248

then89:                                           ; preds = %merge73
  %p92 = load i64, ptr %p, align 8, !dbg !249
  %val_start = alloca i64, align 8, !dbg !249
  store i64 %p92, ptr %val_start, align 8, !dbg !249
    #dbg_declare(ptr %val_start, !226, !DIExpression(), !250)
  %input93 = load ptr, ptr %input, align 8, !dbg !251
  %v.i6494 = ptrtoint ptr %input93 to i64, !dbg !251
  %p95 = load i64, ptr %p, align 8, !dbg !251
  %a.ptr96 = inttoptr i64 %v.i6494 to ptr, !dbg !251
  %call97 = call i64 @json_skip_value(ptr %a.ptr96, i64 %p95), !dbg !251
  %val_end = alloca i64, align 8, !dbg !251
  store i64 %call97, ptr %val_end, align 8, !dbg !251
    #dbg_declare(ptr %val_end, !227, !DIExpression(), !252)
  %input98 = load ptr, ptr %input, align 8, !dbg !253
  %v.i6499 = ptrtoint ptr %input98 to i64, !dbg !253
  %call100 = call ptr @slice(i64 %v.i6499, i64 %p92, i64 %call97), !dbg !253
  %r.i64101 = ptrtoint ptr %call100 to i64, !dbg !253
  %ret.ptr = inttoptr i64 %r.i64101 to ptr, !dbg !253
  ret ptr %ret.ptr, !dbg !253

else90:                                           ; preds = %merge73
  br label %merge91, !dbg !253

merge91:                                          ; preds = %else90
  %input102 = load ptr, ptr %input, align 8, !dbg !254
  %v.i64103 = ptrtoint ptr %input102 to i64, !dbg !254
  %p104 = load i64, ptr %p, align 8, !dbg !254
  %a.ptr105 = inttoptr i64 %v.i64103 to ptr, !dbg !254
  %call106 = call i64 @json_skip_value(ptr %a.ptr105, i64 %p104), !dbg !254
  store i64 %call106, ptr %p, align 8, !dbg !254
  %input107 = load ptr, ptr %input, align 8, !dbg !255
  %v.i64108 = ptrtoint ptr %input107 to i64, !dbg !255
  %p109 = load i64, ptr %p, align 8, !dbg !255
  %a.ptr110 = inttoptr i64 %v.i64108 to ptr, !dbg !255
  %call111 = call i64 @json_skip_whitespace(ptr %a.ptr110, i64 %p109), !dbg !255
  store i64 %call111, ptr %p, align 8, !dbg !255
  %p112 = load i64, ptr %p, align 8, !dbg !255
  %lt113 = icmp slt i64 %p112, %call, !dbg !255
  %lt.i64114 = zext i1 %lt113 to i64, !dbg !255
  %and.l = trunc i64 %lt.i64114 to i1, !dbg !255
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !255

and.rhs:                                          ; preds = %merge91
  %input115 = load ptr, ptr %input, align 8, !dbg !255
  %v.i64116 = ptrtoint ptr %input115 to i64, !dbg !255
  %p117 = load i64, ptr %p, align 8, !dbg !255
  %chr118 = call i64 @byte_at(i64 %v.i64116, i64 %p117), !dbg !255
  %eq119 = icmp eq i64 %chr118, 44, !dbg !255
  %eq.i64120 = zext i1 %eq119 to i64, !dbg !255
  %and.r = trunc i64 %eq.i64120 to i1, !dbg !255
  br label %and.merge, !dbg !255

and.merge:                                        ; preds = %and.rhs, %merge91
  %and = phi i64 [ 0, %merge91 ], [ %eq.i64120, %and.rhs ], !dbg !255
  %cond121 = trunc i64 %and to i1, !dbg !255
  br i1 %cond121, label %then122, label %else123, !dbg !255

then122:                                          ; preds = %and.merge
  %p125 = load i64, ptr %p, align 8, !dbg !256
  %add126 = add i64 %p125, 1, !dbg !256
  store i64 %add126, ptr %p, align 8, !dbg !256
  br label %merge124, !dbg !256

else123:                                          ; preds = %and.merge
  br label %merge124, !dbg !256

merge124:                                         ; preds = %else123, %then122
  %ifval = phi i64 [ %add126, %then122 ], [ 0, %else123 ], !dbg !256
  br label %while.cond, !dbg !256
}

define i64 @json_object_count(ptr %0) !dbg !257 {
entry:
  %input = alloca ptr, align 8, !dbg !236
  store ptr %0, ptr %input, align 8, !dbg !236
  %input1 = load ptr, ptr %input, align 8, !dbg !262
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !262
  %call = call i64 @len(i64 %v.i64), !dbg !262
  %len = alloca i64, align 8, !dbg !262
  store i64 %call, ptr %len, align 8, !dbg !262
    #dbg_declare(ptr %len, !259, !DIExpression(), !263)
  %p = alloca i64, align 8, !dbg !264
  %input2 = load ptr, ptr %input, align 8, !dbg !264
  %v.i643 = ptrtoint ptr %input2 to i64, !dbg !264
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !264
  %call4 = call i64 @json_skip_whitespace(ptr %a.ptr, i64 0), !dbg !264
  store i64 %call4, ptr %p, align 8, !dbg !264
    #dbg_declare(ptr %p, !260, !DIExpression(), !265)
  %p5 = load i64, ptr %p, align 8, !dbg !264
  %ge = icmp sge i64 %p5, %call, !dbg !264
  %ge.i64 = zext i1 %ge to i64, !dbg !264
  %or.l = trunc i64 %ge.i64 to i1, !dbg !264
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !264

or.rhs:                                           ; preds = %entry
  %input6 = load ptr, ptr %input, align 8, !dbg !264
  %v.i647 = ptrtoint ptr %input6 to i64, !dbg !264
  %p8 = load i64, ptr %p, align 8, !dbg !264
  %chr = call i64 @byte_at(i64 %v.i647, i64 %p8), !dbg !264
  %ne = icmp ne i64 %chr, 123, !dbg !264
  %ne.i64 = zext i1 %ne to i64, !dbg !264
  br label %or.merge, !dbg !264

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ne.i64, %or.rhs ], !dbg !264
  %cond = trunc i64 %or to i1, !dbg !264
  br i1 %cond, label %then, label %else, !dbg !264

then:                                             ; preds = %or.merge
  ret i64 0, !dbg !266

else:                                             ; preds = %or.merge
  br label %merge, !dbg !266

merge:                                            ; preds = %else
  %p9 = load i64, ptr %p, align 8, !dbg !267
  %add = add i64 %p9, 1, !dbg !267
  store i64 %add, ptr %p, align 8, !dbg !267
  %input10 = load ptr, ptr %input, align 8, !dbg !268
  %v.i6411 = ptrtoint ptr %input10 to i64, !dbg !268
  %p12 = load i64, ptr %p, align 8, !dbg !268
  %a.ptr13 = inttoptr i64 %v.i6411 to ptr, !dbg !268
  %call14 = call i64 @json_skip_whitespace(ptr %a.ptr13, i64 %p12), !dbg !268
  store i64 %call14, ptr %p, align 8, !dbg !268
  %p15 = load i64, ptr %p, align 8, !dbg !268
  %lt = icmp slt i64 %p15, %call, !dbg !268
  %lt.i64 = zext i1 %lt to i64, !dbg !268
  %and.l = trunc i64 %lt.i64 to i1, !dbg !268
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !268

and.rhs:                                          ; preds = %merge
  %input16 = load ptr, ptr %input, align 8, !dbg !268
  %v.i6417 = ptrtoint ptr %input16 to i64, !dbg !268
  %p18 = load i64, ptr %p, align 8, !dbg !268
  %chr19 = call i64 @byte_at(i64 %v.i6417, i64 %p18), !dbg !268
  %eq = icmp eq i64 %chr19, 125, !dbg !268
  %eq.i64 = zext i1 %eq to i64, !dbg !268
  %and.r = trunc i64 %eq.i64 to i1, !dbg !268
  br label %and.merge, !dbg !268

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %eq.i64, %and.rhs ], !dbg !268
  %cond20 = trunc i64 %and to i1, !dbg !268
  br i1 %cond20, label %then21, label %else22, !dbg !268

then21:                                           ; preds = %and.merge
  ret i64 0, !dbg !269

else22:                                           ; preds = %and.merge
  br label %merge23, !dbg !269

merge23:                                          ; preds = %else22
  %count = alloca i64, align 8, !dbg !270
  store i64 0, ptr %count, align 8, !dbg !270
    #dbg_declare(ptr %count, !261, !DIExpression(), !271)
  br label %while.cond, !dbg !272

while.cond:                                       ; preds = %merge121, %merge23
  %p24 = load i64, ptr %p, align 8, !dbg !272
  %lt25 = icmp slt i64 %p24, %call, !dbg !272
  %lt.i6426 = zext i1 %lt25 to i64, !dbg !272
  %cond27 = trunc i64 %lt.i6426 to i1, !dbg !272
  br i1 %cond27, label %while.body, label %while.end, !dbg !272

while.body:                                       ; preds = %while.cond
  %input28 = load ptr, ptr %input, align 8, !dbg !273
  %v.i6429 = ptrtoint ptr %input28 to i64, !dbg !273
  %p30 = load i64, ptr %p, align 8, !dbg !273
  %a.ptr31 = inttoptr i64 %v.i6429 to ptr, !dbg !273
  %call32 = call i64 @json_skip_whitespace(ptr %a.ptr31, i64 %p30), !dbg !273
  store i64 %call32, ptr %p, align 8, !dbg !273
  %p33 = load i64, ptr %p, align 8, !dbg !273
  %ge34 = icmp sge i64 %p33, %call, !dbg !273
  %ge.i6435 = zext i1 %ge34 to i64, !dbg !273
  %or.l36 = trunc i64 %ge.i6435 to i1, !dbg !273
  br i1 %or.l36, label %or.merge38, label %or.rhs37, !dbg !273

while.end:                                        ; preds = %while.cond
  %count124 = load i64, ptr %count, align 8, !dbg !274
  ret i64 %count124, !dbg !274

or.rhs37:                                         ; preds = %while.body
  %input39 = load ptr, ptr %input, align 8, !dbg !273
  %v.i6440 = ptrtoint ptr %input39 to i64, !dbg !273
  %p41 = load i64, ptr %p, align 8, !dbg !273
  %chr42 = call i64 @byte_at(i64 %v.i6440, i64 %p41), !dbg !273
  %eq43 = icmp eq i64 %chr42, 125, !dbg !273
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !273
  br label %or.merge38, !dbg !273

or.merge38:                                       ; preds = %or.rhs37, %while.body
  %or45 = phi i64 [ 1, %while.body ], [ %eq.i6444, %or.rhs37 ], !dbg !273
  %cond46 = trunc i64 %or45 to i1, !dbg !273
  br i1 %cond46, label %then47, label %else48, !dbg !273

then47:                                           ; preds = %or.merge38
  %count50 = load i64, ptr %count, align 8, !dbg !275
  ret i64 %count50, !dbg !275

else48:                                           ; preds = %or.merge38
  br label %merge49, !dbg !275

merge49:                                          ; preds = %else48
  %input51 = load ptr, ptr %input, align 8, !dbg !275
  %v.i6452 = ptrtoint ptr %input51 to i64, !dbg !275
  %p53 = load i64, ptr %p, align 8, !dbg !275
  %chr54 = call i64 @byte_at(i64 %v.i6452, i64 %p53), !dbg !275
  %ne55 = icmp ne i64 %chr54, 34, !dbg !275
  %ne.i6456 = zext i1 %ne55 to i64, !dbg !275
  %cond57 = trunc i64 %ne.i6456 to i1, !dbg !275
  br i1 %cond57, label %then58, label %else59, !dbg !275

then58:                                           ; preds = %merge49
  %count61 = load i64, ptr %count, align 8, !dbg !276
  ret i64 %count61, !dbg !276

else59:                                           ; preds = %merge49
  br label %merge60, !dbg !276

merge60:                                          ; preds = %else59
  %input62 = load ptr, ptr %input, align 8, !dbg !277
  %v.i6463 = ptrtoint ptr %input62 to i64, !dbg !277
  %p64 = load i64, ptr %p, align 8, !dbg !277
  %a.ptr65 = inttoptr i64 %v.i6463 to ptr, !dbg !277
  %call66 = call i64 @json_skip_string(ptr %a.ptr65, i64 %p64), !dbg !277
  store i64 %call66, ptr %p, align 8, !dbg !277
  %input67 = load ptr, ptr %input, align 8, !dbg !278
  %v.i6468 = ptrtoint ptr %input67 to i64, !dbg !278
  %p69 = load i64, ptr %p, align 8, !dbg !278
  %a.ptr70 = inttoptr i64 %v.i6468 to ptr, !dbg !278
  %call71 = call i64 @json_skip_whitespace(ptr %a.ptr70, i64 %p69), !dbg !278
  store i64 %call71, ptr %p, align 8, !dbg !278
  %p72 = load i64, ptr %p, align 8, !dbg !278
  %ge73 = icmp sge i64 %p72, %call, !dbg !278
  %ge.i6474 = zext i1 %ge73 to i64, !dbg !278
  %or.l75 = trunc i64 %ge.i6474 to i1, !dbg !278
  br i1 %or.l75, label %or.merge77, label %or.rhs76, !dbg !278

or.rhs76:                                         ; preds = %merge60
  %input78 = load ptr, ptr %input, align 8, !dbg !278
  %v.i6479 = ptrtoint ptr %input78 to i64, !dbg !278
  %p80 = load i64, ptr %p, align 8, !dbg !278
  %chr81 = call i64 @byte_at(i64 %v.i6479, i64 %p80), !dbg !278
  %ne82 = icmp ne i64 %chr81, 58, !dbg !278
  %ne.i6483 = zext i1 %ne82 to i64, !dbg !278
  br label %or.merge77, !dbg !278

or.merge77:                                       ; preds = %or.rhs76, %merge60
  %or84 = phi i64 [ 1, %merge60 ], [ %ne.i6483, %or.rhs76 ], !dbg !278
  %cond85 = trunc i64 %or84 to i1, !dbg !278
  br i1 %cond85, label %then86, label %else87, !dbg !278

then86:                                           ; preds = %or.merge77
  %count89 = load i64, ptr %count, align 8, !dbg !279
  ret i64 %count89, !dbg !279

else87:                                           ; preds = %or.merge77
  br label %merge88, !dbg !279

merge88:                                          ; preds = %else87
  %p90 = load i64, ptr %p, align 8, !dbg !280
  %add91 = add i64 %p90, 1, !dbg !280
  store i64 %add91, ptr %p, align 8, !dbg !280
  %input92 = load ptr, ptr %input, align 8, !dbg !281
  %v.i6493 = ptrtoint ptr %input92 to i64, !dbg !281
  %p94 = load i64, ptr %p, align 8, !dbg !281
  %a.ptr95 = inttoptr i64 %v.i6493 to ptr, !dbg !281
  %call96 = call i64 @json_skip_value(ptr %a.ptr95, i64 %p94), !dbg !281
  store i64 %call96, ptr %p, align 8, !dbg !281
  %count97 = load i64, ptr %count, align 8, !dbg !282
  %add98 = add i64 %count97, 1, !dbg !282
  store i64 %add98, ptr %count, align 8, !dbg !282
  %input99 = load ptr, ptr %input, align 8, !dbg !283
  %v.i64100 = ptrtoint ptr %input99 to i64, !dbg !283
  %p101 = load i64, ptr %p, align 8, !dbg !283
  %a.ptr102 = inttoptr i64 %v.i64100 to ptr, !dbg !283
  %call103 = call i64 @json_skip_whitespace(ptr %a.ptr102, i64 %p101), !dbg !283
  store i64 %call103, ptr %p, align 8, !dbg !283
  %p104 = load i64, ptr %p, align 8, !dbg !283
  %lt105 = icmp slt i64 %p104, %call, !dbg !283
  %lt.i64106 = zext i1 %lt105 to i64, !dbg !283
  %and.l107 = trunc i64 %lt.i64106 to i1, !dbg !283
  br i1 %and.l107, label %and.rhs108, label %and.merge109, !dbg !283

and.rhs108:                                       ; preds = %merge88
  %input110 = load ptr, ptr %input, align 8, !dbg !283
  %v.i64111 = ptrtoint ptr %input110 to i64, !dbg !283
  %p112 = load i64, ptr %p, align 8, !dbg !283
  %chr113 = call i64 @byte_at(i64 %v.i64111, i64 %p112), !dbg !283
  %eq114 = icmp eq i64 %chr113, 44, !dbg !283
  %eq.i64115 = zext i1 %eq114 to i64, !dbg !283
  %and.r116 = trunc i64 %eq.i64115 to i1, !dbg !283
  br label %and.merge109, !dbg !283

and.merge109:                                     ; preds = %and.rhs108, %merge88
  %and117 = phi i64 [ 0, %merge88 ], [ %eq.i64115, %and.rhs108 ], !dbg !283
  %cond118 = trunc i64 %and117 to i1, !dbg !283
  br i1 %cond118, label %then119, label %else120, !dbg !283

then119:                                          ; preds = %and.merge109
  %p122 = load i64, ptr %p, align 8, !dbg !284
  %add123 = add i64 %p122, 1, !dbg !284
  store i64 %add123, ptr %p, align 8, !dbg !284
  br label %merge121, !dbg !284

else120:                                          ; preds = %and.merge109
  br label %merge121, !dbg !284

merge121:                                         ; preds = %else120, %then119
  %ifval = phi i64 [ %add123, %then119 ], [ 0, %else120 ], !dbg !284
  br label %while.cond, !dbg !284
}

define ptr @json_object_keys(ptr %0) !dbg !285 {
entry:
  %input = alloca ptr, align 8, !dbg !274
  store ptr %0, ptr %input, align 8, !dbg !274
  %input1 = load ptr, ptr %input, align 8, !dbg !294
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !294
  %call = call i64 @len(i64 %v.i64), !dbg !294
  %len = alloca i64, align 8, !dbg !294
  store i64 %call, ptr %len, align 8, !dbg !294
    #dbg_declare(ptr %len, !287, !DIExpression(), !295)
  %p = alloca i64, align 8, !dbg !296
  %input2 = load ptr, ptr %input, align 8, !dbg !296
  %v.i643 = ptrtoint ptr %input2 to i64, !dbg !296
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !296
  %call4 = call i64 @json_skip_whitespace(ptr %a.ptr, i64 0), !dbg !296
  store i64 %call4, ptr %p, align 8, !dbg !296
    #dbg_declare(ptr %p, !288, !DIExpression(), !297)
  %p5 = load i64, ptr %p, align 8, !dbg !296
  %ge = icmp sge i64 %p5, %call, !dbg !296
  %ge.i64 = zext i1 %ge to i64, !dbg !296
  %or.l = trunc i64 %ge.i64 to i1, !dbg !296
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !296

or.rhs:                                           ; preds = %entry
  %input6 = load ptr, ptr %input, align 8, !dbg !296
  %v.i647 = ptrtoint ptr %input6 to i64, !dbg !296
  %p8 = load i64, ptr %p, align 8, !dbg !296
  %chr = call i64 @byte_at(i64 %v.i647, i64 %p8), !dbg !296
  %ne = icmp ne i64 %chr, 123, !dbg !296
  %ne.i64 = zext i1 %ne to i64, !dbg !296
  br label %or.merge, !dbg !296

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ne.i64, %or.rhs ], !dbg !296
  %cond = trunc i64 %or to i1, !dbg !296
  br i1 %cond, label %then, label %else, !dbg !296

then:                                             ; preds = %or.merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !298

else:                                             ; preds = %or.merge
  br label %merge, !dbg !298

merge:                                            ; preds = %else
  %p9 = load i64, ptr %p, align 8, !dbg !299
  %add = add i64 %p9, 1, !dbg !299
  store i64 %add, ptr %p, align 8, !dbg !299
  %result = alloca ptr, align 8, !dbg !300
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !300
    #dbg_declare(ptr %result, !289, !DIExpression(), !301)
  %first = alloca i64, align 8, !dbg !302
  store i64 1, ptr %first, align 8, !dbg !302
    #dbg_declare(ptr %first, !290, !DIExpression(), !303)
  br label %while.cond, !dbg !304

while.cond:                                       ; preds = %merge120, %merge
  %p10 = load i64, ptr %p, align 8, !dbg !304
  %lt = icmp slt i64 %p10, %call, !dbg !304
  %lt.i64 = zext i1 %lt to i64, !dbg !304
  %cond11 = trunc i64 %lt.i64 to i1, !dbg !304
  br i1 %cond11, label %while.body, label %while.end, !dbg !304

while.body:                                       ; preds = %while.cond
  %input12 = load ptr, ptr %input, align 8, !dbg !305
  %v.i6413 = ptrtoint ptr %input12 to i64, !dbg !305
  %p14 = load i64, ptr %p, align 8, !dbg !305
  %a.ptr15 = inttoptr i64 %v.i6413 to ptr, !dbg !305
  %call16 = call i64 @json_skip_whitespace(ptr %a.ptr15, i64 %p14), !dbg !305
  store i64 %call16, ptr %p, align 8, !dbg !305
  %p17 = load i64, ptr %p, align 8, !dbg !305
  %ge18 = icmp sge i64 %p17, %call, !dbg !305
  %ge.i6419 = zext i1 %ge18 to i64, !dbg !305
  %or.l20 = trunc i64 %ge.i6419 to i1, !dbg !305
  br i1 %or.l20, label %or.merge22, label %or.rhs21, !dbg !305

while.end:                                        ; preds = %while.cond
  %result124 = load ptr, ptr %result, align 8, !dbg !306
  %v.i64125 = ptrtoint ptr %result124 to i64, !dbg !306
  %ret.ptr126 = inttoptr i64 %v.i64125 to ptr, !dbg !306
  ret ptr %ret.ptr126, !dbg !306

or.rhs21:                                         ; preds = %while.body
  %input23 = load ptr, ptr %input, align 8, !dbg !305
  %v.i6424 = ptrtoint ptr %input23 to i64, !dbg !305
  %p25 = load i64, ptr %p, align 8, !dbg !305
  %chr26 = call i64 @byte_at(i64 %v.i6424, i64 %p25), !dbg !305
  %eq = icmp eq i64 %chr26, 125, !dbg !305
  %eq.i64 = zext i1 %eq to i64, !dbg !305
  br label %or.merge22, !dbg !305

or.merge22:                                       ; preds = %or.rhs21, %while.body
  %or27 = phi i64 [ 1, %while.body ], [ %eq.i64, %or.rhs21 ], !dbg !305
  %cond28 = trunc i64 %or27 to i1, !dbg !305
  br i1 %cond28, label %then29, label %else30, !dbg !305

then29:                                           ; preds = %or.merge22
  %result32 = load ptr, ptr %result, align 8, !dbg !307
  %v.i6433 = ptrtoint ptr %result32 to i64, !dbg !307
  %ret.ptr = inttoptr i64 %v.i6433 to ptr, !dbg !307
  ret ptr %ret.ptr, !dbg !307

else30:                                           ; preds = %or.merge22
  br label %merge31, !dbg !307

merge31:                                          ; preds = %else30
  %input34 = load ptr, ptr %input, align 8, !dbg !307
  %v.i6435 = ptrtoint ptr %input34 to i64, !dbg !307
  %p36 = load i64, ptr %p, align 8, !dbg !307
  %chr37 = call i64 @byte_at(i64 %v.i6435, i64 %p36), !dbg !307
  %ne38 = icmp ne i64 %chr37, 34, !dbg !307
  %ne.i6439 = zext i1 %ne38 to i64, !dbg !307
  %cond40 = trunc i64 %ne.i6439 to i1, !dbg !307
  br i1 %cond40, label %then41, label %else42, !dbg !307

then41:                                           ; preds = %merge31
  %result44 = load ptr, ptr %result, align 8, !dbg !308
  %v.i6445 = ptrtoint ptr %result44 to i64, !dbg !308
  %ret.ptr46 = inttoptr i64 %v.i6445 to ptr, !dbg !308
  ret ptr %ret.ptr46, !dbg !308

else42:                                           ; preds = %merge31
  br label %merge43, !dbg !308

merge43:                                          ; preds = %else42
  %p47 = load i64, ptr %p, align 8, !dbg !309
  %add48 = add i64 %p47, 1, !dbg !309
  %ks = alloca i64, align 8, !dbg !309
  store i64 %add48, ptr %ks, align 8, !dbg !309
    #dbg_declare(ptr %ks, !291, !DIExpression(), !310)
  %input49 = load ptr, ptr %input, align 8, !dbg !311
  %v.i6450 = ptrtoint ptr %input49 to i64, !dbg !311
  %p51 = load i64, ptr %p, align 8, !dbg !311
  %a.ptr52 = inttoptr i64 %v.i6450 to ptr, !dbg !311
  %call53 = call i64 @json_skip_string(ptr %a.ptr52, i64 %p51), !dbg !311
  %kend = alloca i64, align 8, !dbg !311
  store i64 %call53, ptr %kend, align 8, !dbg !311
    #dbg_declare(ptr %kend, !292, !DIExpression(), !312)
  %input54 = load ptr, ptr %input, align 8, !dbg !313
  %v.i6455 = ptrtoint ptr %input54 to i64, !dbg !313
  %sub = sub i64 %call53, 1, !dbg !313
  %call56 = call ptr @slice(i64 %v.i6455, i64 %add48, i64 %sub), !dbg !313
  %r.i64 = ptrtoint ptr %call56 to i64, !dbg !313
  %k = alloca i64, align 8, !dbg !313
  store i64 %r.i64, ptr %k, align 8, !dbg !313
    #dbg_declare(ptr %k, !293, !DIExpression(), !314)
  store i64 %call53, ptr %p, align 8, !dbg !315
  %first57 = load i64, ptr %first, align 8, !dbg !315
  %cond58 = trunc i64 %first57 to i1, !dbg !315
  br i1 %cond58, label %then59, label %else60, !dbg !315

then59:                                           ; preds = %merge43
  store i64 %r.i64, ptr %result, align 8, !dbg !316
  store i64 0, ptr %first, align 8, !dbg !317
  br label %merge61, !dbg !317

else60:                                           ; preds = %merge43
  %result62 = load ptr, ptr %result, align 8, !dbg !318
  %v.i6463 = ptrtoint ptr %result62 to i64, !dbg !318
  %a.ptr64 = inttoptr i64 %v.i6463 to ptr, !dbg !318
  %call65 = call ptr @json_cat(ptr %a.ptr64, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !318
  %r.i6466 = ptrtoint ptr %call65 to i64, !dbg !318
  %a.ptr67 = inttoptr i64 %r.i6466 to ptr, !dbg !318
  %a.ptr68 = inttoptr i64 %r.i64 to ptr, !dbg !318
  %call69 = call ptr @json_cat(ptr %a.ptr67, ptr %a.ptr68), !dbg !318
  %r.i6470 = ptrtoint ptr %call69 to i64, !dbg !318
  store i64 %r.i6470, ptr %result, align 8, !dbg !318
  br label %merge61, !dbg !318

merge61:                                          ; preds = %else60, %then59
  %ifval = phi i64 [ 0, %then59 ], [ %r.i6470, %else60 ], !dbg !318
  %input71 = load ptr, ptr %input, align 8, !dbg !319
  %v.i6472 = ptrtoint ptr %input71 to i64, !dbg !319
  %p73 = load i64, ptr %p, align 8, !dbg !319
  %a.ptr74 = inttoptr i64 %v.i6472 to ptr, !dbg !319
  %call75 = call i64 @json_skip_whitespace(ptr %a.ptr74, i64 %p73), !dbg !319
  store i64 %call75, ptr %p, align 8, !dbg !319
  %p76 = load i64, ptr %p, align 8, !dbg !319
  %ge77 = icmp sge i64 %p76, %call, !dbg !319
  %ge.i6478 = zext i1 %ge77 to i64, !dbg !319
  %or.l79 = trunc i64 %ge.i6478 to i1, !dbg !319
  br i1 %or.l79, label %or.merge81, label %or.rhs80, !dbg !319

or.rhs80:                                         ; preds = %merge61
  %input82 = load ptr, ptr %input, align 8, !dbg !319
  %v.i6483 = ptrtoint ptr %input82 to i64, !dbg !319
  %p84 = load i64, ptr %p, align 8, !dbg !319
  %chr85 = call i64 @byte_at(i64 %v.i6483, i64 %p84), !dbg !319
  %ne86 = icmp ne i64 %chr85, 58, !dbg !319
  %ne.i6487 = zext i1 %ne86 to i64, !dbg !319
  br label %or.merge81, !dbg !319

or.merge81:                                       ; preds = %or.rhs80, %merge61
  %or88 = phi i64 [ 1, %merge61 ], [ %ne.i6487, %or.rhs80 ], !dbg !319
  %cond89 = trunc i64 %or88 to i1, !dbg !319
  br i1 %cond89, label %then90, label %else91, !dbg !319

then90:                                           ; preds = %or.merge81
  %result93 = load ptr, ptr %result, align 8, !dbg !320
  %v.i6494 = ptrtoint ptr %result93 to i64, !dbg !320
  %ret.ptr95 = inttoptr i64 %v.i6494 to ptr, !dbg !320
  ret ptr %ret.ptr95, !dbg !320

else91:                                           ; preds = %or.merge81
  br label %merge92, !dbg !320

merge92:                                          ; preds = %else91
  %p96 = load i64, ptr %p, align 8, !dbg !321
  %add97 = add i64 %p96, 1, !dbg !321
  store i64 %add97, ptr %p, align 8, !dbg !321
  %input98 = load ptr, ptr %input, align 8, !dbg !322
  %v.i6499 = ptrtoint ptr %input98 to i64, !dbg !322
  %p100 = load i64, ptr %p, align 8, !dbg !322
  %a.ptr101 = inttoptr i64 %v.i6499 to ptr, !dbg !322
  %call102 = call i64 @json_skip_value(ptr %a.ptr101, i64 %p100), !dbg !322
  store i64 %call102, ptr %p, align 8, !dbg !322
  %input103 = load ptr, ptr %input, align 8, !dbg !323
  %v.i64104 = ptrtoint ptr %input103 to i64, !dbg !323
  %p105 = load i64, ptr %p, align 8, !dbg !323
  %a.ptr106 = inttoptr i64 %v.i64104 to ptr, !dbg !323
  %call107 = call i64 @json_skip_whitespace(ptr %a.ptr106, i64 %p105), !dbg !323
  store i64 %call107, ptr %p, align 8, !dbg !323
  %p108 = load i64, ptr %p, align 8, !dbg !323
  %lt109 = icmp slt i64 %p108, %call, !dbg !323
  %lt.i64110 = zext i1 %lt109 to i64, !dbg !323
  %and.l = trunc i64 %lt.i64110 to i1, !dbg !323
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !323

and.rhs:                                          ; preds = %merge92
  %input111 = load ptr, ptr %input, align 8, !dbg !323
  %v.i64112 = ptrtoint ptr %input111 to i64, !dbg !323
  %p113 = load i64, ptr %p, align 8, !dbg !323
  %chr114 = call i64 @byte_at(i64 %v.i64112, i64 %p113), !dbg !323
  %eq115 = icmp eq i64 %chr114, 44, !dbg !323
  %eq.i64116 = zext i1 %eq115 to i64, !dbg !323
  %and.r = trunc i64 %eq.i64116 to i1, !dbg !323
  br label %and.merge, !dbg !323

and.merge:                                        ; preds = %and.rhs, %merge92
  %and = phi i64 [ 0, %merge92 ], [ %eq.i64116, %and.rhs ], !dbg !323
  %cond117 = trunc i64 %and to i1, !dbg !323
  br i1 %cond117, label %then118, label %else119, !dbg !323

then118:                                          ; preds = %and.merge
  %p121 = load i64, ptr %p, align 8, !dbg !324
  %add122 = add i64 %p121, 1, !dbg !324
  store i64 %add122, ptr %p, align 8, !dbg !324
  br label %merge120, !dbg !324

else119:                                          ; preds = %and.merge
  br label %merge120, !dbg !324

merge120:                                         ; preds = %else119, %then118
  %ifval123 = phi i64 [ %add122, %then118 ], [ 0, %else119 ], !dbg !324
  br label %while.cond, !dbg !324
}

define ptr @json_array_get(ptr %0, i64 %1) !dbg !325 {
entry:
  %input = alloca ptr, align 8, !dbg !306
  store ptr %0, ptr %input, align 8, !dbg !306
  %idx = alloca i64, align 8, !dbg !306
  store i64 %1, ptr %idx, align 8, !dbg !306
  %input1 = load ptr, ptr %input, align 8, !dbg !332
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !332
  %call = call i64 @len(i64 %v.i64), !dbg !332
  %len = alloca i64, align 8, !dbg !332
  store i64 %call, ptr %len, align 8, !dbg !332
    #dbg_declare(ptr %len, !327, !DIExpression(), !333)
  %p = alloca i64, align 8, !dbg !334
  %input2 = load ptr, ptr %input, align 8, !dbg !334
  %v.i643 = ptrtoint ptr %input2 to i64, !dbg !334
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !334
  %call4 = call i64 @json_skip_whitespace(ptr %a.ptr, i64 0), !dbg !334
  store i64 %call4, ptr %p, align 8, !dbg !334
    #dbg_declare(ptr %p, !328, !DIExpression(), !335)
  %p5 = load i64, ptr %p, align 8, !dbg !334
  %ge = icmp sge i64 %p5, %call, !dbg !334
  %ge.i64 = zext i1 %ge to i64, !dbg !334
  %or.l = trunc i64 %ge.i64 to i1, !dbg !334
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !334

or.rhs:                                           ; preds = %entry
  %input6 = load ptr, ptr %input, align 8, !dbg !334
  %v.i647 = ptrtoint ptr %input6 to i64, !dbg !334
  %p8 = load i64, ptr %p, align 8, !dbg !334
  %chr = call i64 @byte_at(i64 %v.i647, i64 %p8), !dbg !334
  %ne = icmp ne i64 %chr, 91, !dbg !334
  %ne.i64 = zext i1 %ne to i64, !dbg !334
  br label %or.merge, !dbg !334

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ne.i64, %or.rhs ], !dbg !334
  %cond = trunc i64 %or to i1, !dbg !334
  br i1 %cond, label %then, label %else, !dbg !334

then:                                             ; preds = %or.merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), !dbg !336

else:                                             ; preds = %or.merge
  br label %merge, !dbg !336

merge:                                            ; preds = %else
  %p9 = load i64, ptr %p, align 8, !dbg !337
  %add = add i64 %p9, 1, !dbg !337
  store i64 %add, ptr %p, align 8, !dbg !337
  %input10 = load ptr, ptr %input, align 8, !dbg !338
  %v.i6411 = ptrtoint ptr %input10 to i64, !dbg !338
  %p12 = load i64, ptr %p, align 8, !dbg !338
  %a.ptr13 = inttoptr i64 %v.i6411 to ptr, !dbg !338
  %call14 = call i64 @json_skip_whitespace(ptr %a.ptr13, i64 %p12), !dbg !338
  store i64 %call14, ptr %p, align 8, !dbg !338
  %p15 = load i64, ptr %p, align 8, !dbg !338
  %lt = icmp slt i64 %p15, %call, !dbg !338
  %lt.i64 = zext i1 %lt to i64, !dbg !338
  %and.l = trunc i64 %lt.i64 to i1, !dbg !338
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !338

and.rhs:                                          ; preds = %merge
  %input16 = load ptr, ptr %input, align 8, !dbg !338
  %v.i6417 = ptrtoint ptr %input16 to i64, !dbg !338
  %p18 = load i64, ptr %p, align 8, !dbg !338
  %chr19 = call i64 @byte_at(i64 %v.i6417, i64 %p18), !dbg !338
  %eq = icmp eq i64 %chr19, 93, !dbg !338
  %eq.i64 = zext i1 %eq to i64, !dbg !338
  %and.r = trunc i64 %eq.i64 to i1, !dbg !338
  br label %and.merge, !dbg !338

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %eq.i64, %and.rhs ], !dbg !338
  %cond20 = trunc i64 %and to i1, !dbg !338
  br i1 %cond20, label %then21, label %else22, !dbg !338

then21:                                           ; preds = %and.merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), !dbg !339

else22:                                           ; preds = %and.merge
  br label %merge23, !dbg !339

merge23:                                          ; preds = %else22
  %i = alloca i64, align 8, !dbg !340
  store i64 0, ptr %i, align 8, !dbg !340
    #dbg_declare(ptr %i, !329, !DIExpression(), !341)
  br label %while.cond, !dbg !342

while.cond:                                       ; preds = %merge96, %merge23
  %p24 = load i64, ptr %p, align 8, !dbg !342
  %lt25 = icmp slt i64 %p24, %call, !dbg !342
  %lt.i6426 = zext i1 %lt25 to i64, !dbg !342
  %cond27 = trunc i64 %lt.i6426 to i1, !dbg !342
  br i1 %cond27, label %while.body, label %while.end, !dbg !342

while.body:                                       ; preds = %while.cond
  %input28 = load ptr, ptr %input, align 8, !dbg !343
  %v.i6429 = ptrtoint ptr %input28 to i64, !dbg !343
  %p30 = load i64, ptr %p, align 8, !dbg !343
  %a.ptr31 = inttoptr i64 %v.i6429 to ptr, !dbg !343
  %call32 = call i64 @json_skip_whitespace(ptr %a.ptr31, i64 %p30), !dbg !343
  store i64 %call32, ptr %p, align 8, !dbg !343
  %p33 = load i64, ptr %p, align 8, !dbg !343
  %ge34 = icmp sge i64 %p33, %call, !dbg !343
  %ge.i6435 = zext i1 %ge34 to i64, !dbg !343
  %or.l36 = trunc i64 %ge.i6435 to i1, !dbg !343
  br i1 %or.l36, label %or.merge38, label %or.rhs37, !dbg !343

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), !dbg !344

or.rhs37:                                         ; preds = %while.body
  %input39 = load ptr, ptr %input, align 8, !dbg !343
  %v.i6440 = ptrtoint ptr %input39 to i64, !dbg !343
  %p41 = load i64, ptr %p, align 8, !dbg !343
  %chr42 = call i64 @byte_at(i64 %v.i6440, i64 %p41), !dbg !343
  %eq43 = icmp eq i64 %chr42, 93, !dbg !343
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !343
  br label %or.merge38, !dbg !343

or.merge38:                                       ; preds = %or.rhs37, %while.body
  %or45 = phi i64 [ 1, %while.body ], [ %eq.i6444, %or.rhs37 ], !dbg !343
  %cond46 = trunc i64 %or45 to i1, !dbg !343
  br i1 %cond46, label %then47, label %else48, !dbg !343

then47:                                           ; preds = %or.merge38
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), !dbg !345

else48:                                           ; preds = %or.merge38
  br label %merge49, !dbg !345

merge49:                                          ; preds = %else48
  %i50 = load i64, ptr %i, align 8, !dbg !345
  %idx51 = load i64, ptr %idx, align 8, !dbg !345
  %eq52 = icmp eq i64 %i50, %idx51, !dbg !345
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !345
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !345
  br i1 %cond54, label %then55, label %else56, !dbg !345

then55:                                           ; preds = %merge49
  %p58 = load i64, ptr %p, align 8, !dbg !346
  %val_start = alloca i64, align 8, !dbg !346
  store i64 %p58, ptr %val_start, align 8, !dbg !346
    #dbg_declare(ptr %val_start, !330, !DIExpression(), !347)
  %input59 = load ptr, ptr %input, align 8, !dbg !348
  %v.i6460 = ptrtoint ptr %input59 to i64, !dbg !348
  %p61 = load i64, ptr %p, align 8, !dbg !348
  %a.ptr62 = inttoptr i64 %v.i6460 to ptr, !dbg !348
  %call63 = call i64 @json_skip_value(ptr %a.ptr62, i64 %p61), !dbg !348
  %val_end = alloca i64, align 8, !dbg !348
  store i64 %call63, ptr %val_end, align 8, !dbg !348
    #dbg_declare(ptr %val_end, !331, !DIExpression(), !349)
  %input64 = load ptr, ptr %input, align 8, !dbg !350
  %v.i6465 = ptrtoint ptr %input64 to i64, !dbg !350
  %call66 = call ptr @slice(i64 %v.i6465, i64 %p58, i64 %call63), !dbg !350
  %r.i64 = ptrtoint ptr %call66 to i64, !dbg !350
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !350
  ret ptr %ret.ptr, !dbg !350

else56:                                           ; preds = %merge49
  br label %merge57, !dbg !350

merge57:                                          ; preds = %else56
  %input67 = load ptr, ptr %input, align 8, !dbg !351
  %v.i6468 = ptrtoint ptr %input67 to i64, !dbg !351
  %p69 = load i64, ptr %p, align 8, !dbg !351
  %a.ptr70 = inttoptr i64 %v.i6468 to ptr, !dbg !351
  %call71 = call i64 @json_skip_value(ptr %a.ptr70, i64 %p69), !dbg !351
  store i64 %call71, ptr %p, align 8, !dbg !351
  %i72 = load i64, ptr %i, align 8, !dbg !352
  %add73 = add i64 %i72, 1, !dbg !352
  store i64 %add73, ptr %i, align 8, !dbg !352
  %input74 = load ptr, ptr %input, align 8, !dbg !353
  %v.i6475 = ptrtoint ptr %input74 to i64, !dbg !353
  %p76 = load i64, ptr %p, align 8, !dbg !353
  %a.ptr77 = inttoptr i64 %v.i6475 to ptr, !dbg !353
  %call78 = call i64 @json_skip_whitespace(ptr %a.ptr77, i64 %p76), !dbg !353
  store i64 %call78, ptr %p, align 8, !dbg !353
  %p79 = load i64, ptr %p, align 8, !dbg !353
  %lt80 = icmp slt i64 %p79, %call, !dbg !353
  %lt.i6481 = zext i1 %lt80 to i64, !dbg !353
  %and.l82 = trunc i64 %lt.i6481 to i1, !dbg !353
  br i1 %and.l82, label %and.rhs83, label %and.merge84, !dbg !353

and.rhs83:                                        ; preds = %merge57
  %input85 = load ptr, ptr %input, align 8, !dbg !353
  %v.i6486 = ptrtoint ptr %input85 to i64, !dbg !353
  %p87 = load i64, ptr %p, align 8, !dbg !353
  %chr88 = call i64 @byte_at(i64 %v.i6486, i64 %p87), !dbg !353
  %eq89 = icmp eq i64 %chr88, 44, !dbg !353
  %eq.i6490 = zext i1 %eq89 to i64, !dbg !353
  %and.r91 = trunc i64 %eq.i6490 to i1, !dbg !353
  br label %and.merge84, !dbg !353

and.merge84:                                      ; preds = %and.rhs83, %merge57
  %and92 = phi i64 [ 0, %merge57 ], [ %eq.i6490, %and.rhs83 ], !dbg !353
  %cond93 = trunc i64 %and92 to i1, !dbg !353
  br i1 %cond93, label %then94, label %else95, !dbg !353

then94:                                           ; preds = %and.merge84
  %p97 = load i64, ptr %p, align 8, !dbg !354
  %add98 = add i64 %p97, 1, !dbg !354
  store i64 %add98, ptr %p, align 8, !dbg !354
  br label %merge96, !dbg !354

else95:                                           ; preds = %and.merge84
  br label %merge96, !dbg !354

merge96:                                          ; preds = %else95, %then94
  %ifval = phi i64 [ %add98, %then94 ], [ 0, %else95 ], !dbg !354
  br label %while.cond, !dbg !354
}

define i64 @json_array_count(ptr %0) !dbg !355 {
entry:
  %input = alloca ptr, align 8, !dbg !344
  store ptr %0, ptr %input, align 8, !dbg !344
  %input1 = load ptr, ptr %input, align 8, !dbg !360
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !360
  %call = call i64 @len(i64 %v.i64), !dbg !360
  %len = alloca i64, align 8, !dbg !360
  store i64 %call, ptr %len, align 8, !dbg !360
    #dbg_declare(ptr %len, !357, !DIExpression(), !361)
  %p = alloca i64, align 8, !dbg !362
  %input2 = load ptr, ptr %input, align 8, !dbg !362
  %v.i643 = ptrtoint ptr %input2 to i64, !dbg !362
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !362
  %call4 = call i64 @json_skip_whitespace(ptr %a.ptr, i64 0), !dbg !362
  store i64 %call4, ptr %p, align 8, !dbg !362
    #dbg_declare(ptr %p, !358, !DIExpression(), !363)
  %p5 = load i64, ptr %p, align 8, !dbg !362
  %ge = icmp sge i64 %p5, %call, !dbg !362
  %ge.i64 = zext i1 %ge to i64, !dbg !362
  %or.l = trunc i64 %ge.i64 to i1, !dbg !362
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !362

or.rhs:                                           ; preds = %entry
  %input6 = load ptr, ptr %input, align 8, !dbg !362
  %v.i647 = ptrtoint ptr %input6 to i64, !dbg !362
  %p8 = load i64, ptr %p, align 8, !dbg !362
  %chr = call i64 @byte_at(i64 %v.i647, i64 %p8), !dbg !362
  %ne = icmp ne i64 %chr, 91, !dbg !362
  %ne.i64 = zext i1 %ne to i64, !dbg !362
  br label %or.merge, !dbg !362

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %ne.i64, %or.rhs ], !dbg !362
  %cond = trunc i64 %or to i1, !dbg !362
  br i1 %cond, label %then, label %else, !dbg !362

then:                                             ; preds = %or.merge
  ret i64 0, !dbg !364

else:                                             ; preds = %or.merge
  br label %merge, !dbg !364

merge:                                            ; preds = %else
  %p9 = load i64, ptr %p, align 8, !dbg !365
  %add = add i64 %p9, 1, !dbg !365
  store i64 %add, ptr %p, align 8, !dbg !365
  %input10 = load ptr, ptr %input, align 8, !dbg !366
  %v.i6411 = ptrtoint ptr %input10 to i64, !dbg !366
  %p12 = load i64, ptr %p, align 8, !dbg !366
  %a.ptr13 = inttoptr i64 %v.i6411 to ptr, !dbg !366
  %call14 = call i64 @json_skip_whitespace(ptr %a.ptr13, i64 %p12), !dbg !366
  store i64 %call14, ptr %p, align 8, !dbg !366
  %p15 = load i64, ptr %p, align 8, !dbg !366
  %lt = icmp slt i64 %p15, %call, !dbg !366
  %lt.i64 = zext i1 %lt to i64, !dbg !366
  %and.l = trunc i64 %lt.i64 to i1, !dbg !366
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !366

and.rhs:                                          ; preds = %merge
  %input16 = load ptr, ptr %input, align 8, !dbg !366
  %v.i6417 = ptrtoint ptr %input16 to i64, !dbg !366
  %p18 = load i64, ptr %p, align 8, !dbg !366
  %chr19 = call i64 @byte_at(i64 %v.i6417, i64 %p18), !dbg !366
  %eq = icmp eq i64 %chr19, 93, !dbg !366
  %eq.i64 = zext i1 %eq to i64, !dbg !366
  %and.r = trunc i64 %eq.i64 to i1, !dbg !366
  br label %and.merge, !dbg !366

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %eq.i64, %and.rhs ], !dbg !366
  %cond20 = trunc i64 %and to i1, !dbg !366
  br i1 %cond20, label %then21, label %else22, !dbg !366

then21:                                           ; preds = %and.merge
  ret i64 0, !dbg !367

else22:                                           ; preds = %and.merge
  br label %merge23, !dbg !367

merge23:                                          ; preds = %else22
  %count = alloca i64, align 8, !dbg !368
  store i64 0, ptr %count, align 8, !dbg !368
    #dbg_declare(ptr %count, !359, !DIExpression(), !369)
  br label %while.cond, !dbg !370

while.cond:                                       ; preds = %merge80, %merge23
  %p24 = load i64, ptr %p, align 8, !dbg !370
  %lt25 = icmp slt i64 %p24, %call, !dbg !370
  %lt.i6426 = zext i1 %lt25 to i64, !dbg !370
  %cond27 = trunc i64 %lt.i6426 to i1, !dbg !370
  br i1 %cond27, label %while.body, label %while.end, !dbg !370

while.body:                                       ; preds = %while.cond
  %input28 = load ptr, ptr %input, align 8, !dbg !371
  %v.i6429 = ptrtoint ptr %input28 to i64, !dbg !371
  %p30 = load i64, ptr %p, align 8, !dbg !371
  %a.ptr31 = inttoptr i64 %v.i6429 to ptr, !dbg !371
  %call32 = call i64 @json_skip_whitespace(ptr %a.ptr31, i64 %p30), !dbg !371
  store i64 %call32, ptr %p, align 8, !dbg !371
  %p33 = load i64, ptr %p, align 8, !dbg !371
  %ge34 = icmp sge i64 %p33, %call, !dbg !371
  %ge.i6435 = zext i1 %ge34 to i64, !dbg !371
  %or.l36 = trunc i64 %ge.i6435 to i1, !dbg !371
  br i1 %or.l36, label %or.merge38, label %or.rhs37, !dbg !371

while.end:                                        ; preds = %while.cond
  %count83 = load i64, ptr %count, align 8, !dbg !372
  ret i64 %count83, !dbg !372

or.rhs37:                                         ; preds = %while.body
  %input39 = load ptr, ptr %input, align 8, !dbg !371
  %v.i6440 = ptrtoint ptr %input39 to i64, !dbg !371
  %p41 = load i64, ptr %p, align 8, !dbg !371
  %chr42 = call i64 @byte_at(i64 %v.i6440, i64 %p41), !dbg !371
  %eq43 = icmp eq i64 %chr42, 93, !dbg !371
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !371
  br label %or.merge38, !dbg !371

or.merge38:                                       ; preds = %or.rhs37, %while.body
  %or45 = phi i64 [ 1, %while.body ], [ %eq.i6444, %or.rhs37 ], !dbg !371
  %cond46 = trunc i64 %or45 to i1, !dbg !371
  br i1 %cond46, label %then47, label %else48, !dbg !371

then47:                                           ; preds = %or.merge38
  %count50 = load i64, ptr %count, align 8, !dbg !373
  ret i64 %count50, !dbg !373

else48:                                           ; preds = %or.merge38
  br label %merge49, !dbg !373

merge49:                                          ; preds = %else48
  %input51 = load ptr, ptr %input, align 8, !dbg !374
  %v.i6452 = ptrtoint ptr %input51 to i64, !dbg !374
  %p53 = load i64, ptr %p, align 8, !dbg !374
  %a.ptr54 = inttoptr i64 %v.i6452 to ptr, !dbg !374
  %call55 = call i64 @json_skip_value(ptr %a.ptr54, i64 %p53), !dbg !374
  store i64 %call55, ptr %p, align 8, !dbg !374
  %count56 = load i64, ptr %count, align 8, !dbg !375
  %add57 = add i64 %count56, 1, !dbg !375
  store i64 %add57, ptr %count, align 8, !dbg !375
  %input58 = load ptr, ptr %input, align 8, !dbg !376
  %v.i6459 = ptrtoint ptr %input58 to i64, !dbg !376
  %p60 = load i64, ptr %p, align 8, !dbg !376
  %a.ptr61 = inttoptr i64 %v.i6459 to ptr, !dbg !376
  %call62 = call i64 @json_skip_whitespace(ptr %a.ptr61, i64 %p60), !dbg !376
  store i64 %call62, ptr %p, align 8, !dbg !376
  %p63 = load i64, ptr %p, align 8, !dbg !376
  %lt64 = icmp slt i64 %p63, %call, !dbg !376
  %lt.i6465 = zext i1 %lt64 to i64, !dbg !376
  %and.l66 = trunc i64 %lt.i6465 to i1, !dbg !376
  br i1 %and.l66, label %and.rhs67, label %and.merge68, !dbg !376

and.rhs67:                                        ; preds = %merge49
  %input69 = load ptr, ptr %input, align 8, !dbg !376
  %v.i6470 = ptrtoint ptr %input69 to i64, !dbg !376
  %p71 = load i64, ptr %p, align 8, !dbg !376
  %chr72 = call i64 @byte_at(i64 %v.i6470, i64 %p71), !dbg !376
  %eq73 = icmp eq i64 %chr72, 44, !dbg !376
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !376
  %and.r75 = trunc i64 %eq.i6474 to i1, !dbg !376
  br label %and.merge68, !dbg !376

and.merge68:                                      ; preds = %and.rhs67, %merge49
  %and76 = phi i64 [ 0, %merge49 ], [ %eq.i6474, %and.rhs67 ], !dbg !376
  %cond77 = trunc i64 %and76 to i1, !dbg !376
  br i1 %cond77, label %then78, label %else79, !dbg !376

then78:                                           ; preds = %and.merge68
  %p81 = load i64, ptr %p, align 8, !dbg !377
  %add82 = add i64 %p81, 1, !dbg !377
  store i64 %add82, ptr %p, align 8, !dbg !377
  br label %merge80, !dbg !377

else79:                                           ; preds = %and.merge68
  br label %merge80, !dbg !377

merge80:                                          ; preds = %else79, %then78
  %ifval = phi i64 [ %add82, %then78 ], [ 0, %else79 ], !dbg !377
  br label %while.cond, !dbg !377
}

define i1 @json_validate(ptr %0) !dbg !378 {
entry:
  %input = alloca ptr, align 8, !dbg !372
  store ptr %0, ptr %input, align 8, !dbg !372
  %input1 = load ptr, ptr %input, align 8, !dbg !384
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !384
  %call = call i64 @len(i64 %v.i64), !dbg !384
  %len = alloca i64, align 8, !dbg !384
  store i64 %call, ptr %len, align 8, !dbg !384
    #dbg_declare(ptr %len, !380, !DIExpression(), !385)
  %eq = icmp eq i64 %call, 0, !dbg !384
  %eq.i64 = zext i1 %eq to i64, !dbg !384
  %cond = trunc i64 %eq.i64 to i1, !dbg !384
  br i1 %cond, label %then, label %else, !dbg !384

then:                                             ; preds = %entry
  ret i1 false, !dbg !386

else:                                             ; preds = %entry
  br label %merge, !dbg !386

merge:                                            ; preds = %else
  %p = alloca i64, align 8, !dbg !387
  %input2 = load ptr, ptr %input, align 8, !dbg !387
  %v.i643 = ptrtoint ptr %input2 to i64, !dbg !387
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !387
  %call4 = call i64 @json_skip_whitespace(ptr %a.ptr, i64 0), !dbg !387
  store i64 %call4, ptr %p, align 8, !dbg !387
    #dbg_declare(ptr %p, !381, !DIExpression(), !388)
  %p5 = load i64, ptr %p, align 8, !dbg !387
  %ge = icmp sge i64 %p5, %call, !dbg !387
  %ge.i64 = zext i1 %ge to i64, !dbg !387
  %cond6 = trunc i64 %ge.i64 to i1, !dbg !387
  br i1 %cond6, label %then7, label %else8, !dbg !387

then7:                                            ; preds = %merge
  ret i1 false, !dbg !389

else8:                                            ; preds = %merge
  br label %merge9, !dbg !389

merge9:                                           ; preds = %else8
  %input10 = load ptr, ptr %input, align 8, !dbg !390
  %v.i6411 = ptrtoint ptr %input10 to i64, !dbg !390
  %p12 = load i64, ptr %p, align 8, !dbg !390
  %a.ptr13 = inttoptr i64 %v.i6411 to ptr, !dbg !390
  %call14 = call i64 @json_skip_value(ptr %a.ptr13, i64 %p12), !dbg !390
  %end = alloca i64, align 8, !dbg !390
  store i64 %call14, ptr %end, align 8, !dbg !390
    #dbg_declare(ptr %end, !382, !DIExpression(), !391)
  %input15 = load ptr, ptr %input, align 8, !dbg !392
  %v.i6416 = ptrtoint ptr %input15 to i64, !dbg !392
  %a.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !392
  %call18 = call i64 @json_skip_whitespace(ptr %a.ptr17, i64 %call14), !dbg !392
  %final_pos = alloca i64, align 8, !dbg !392
  store i64 %call18, ptr %final_pos, align 8, !dbg !392
    #dbg_declare(ptr %final_pos, !383, !DIExpression(), !393)
  %eq19 = icmp eq i64 %call18, %call, !dbg !394
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !394
  %r.i1 = trunc i64 %eq.i6420 to i1, !dbg !394
  ret i1 %r.i1, !dbg !394
}

define ptr @json_parse_value_at(ptr %0, i64 %1) !dbg !395 {
entry:
  %input = alloca ptr, align 8, !dbg !394
  store ptr %0, ptr %input, align 8, !dbg !394
  %pos = alloca i64, align 8, !dbg !394
  store i64 %1, ptr %pos, align 8, !dbg !394
  %input1 = load ptr, ptr %input, align 8, !dbg !400
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !400
  %call = call i64 @len(i64 %v.i64), !dbg !400
  %len = alloca i64, align 8, !dbg !400
  store i64 %call, ptr %len, align 8, !dbg !400
    #dbg_declare(ptr %len, !397, !DIExpression(), !401)
  %p = alloca i64, align 8, !dbg !402
  %input2 = load ptr, ptr %input, align 8, !dbg !402
  %v.i643 = ptrtoint ptr %input2 to i64, !dbg !402
  %pos4 = load i64, ptr %pos, align 8, !dbg !402
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !402
  %call5 = call i64 @json_skip_whitespace(ptr %a.ptr, i64 %pos4), !dbg !402
  store i64 %call5, ptr %p, align 8, !dbg !402
    #dbg_declare(ptr %p, !398, !DIExpression(), !403)
  %p6 = load i64, ptr %p, align 8, !dbg !402
  %ge = icmp sge i64 %p6, %call, !dbg !402
  %ge.i64 = zext i1 %ge to i64, !dbg !402
  %cond = trunc i64 %ge.i64 to i1, !dbg !402
  br i1 %cond, label %then, label %else, !dbg !402

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), !dbg !404

else:                                             ; preds = %entry
  br label %merge, !dbg !404

merge:                                            ; preds = %else
  %input7 = load ptr, ptr %input, align 8, !dbg !405
  %v.i648 = ptrtoint ptr %input7 to i64, !dbg !405
  %p9 = load i64, ptr %p, align 8, !dbg !405
  %a.ptr10 = inttoptr i64 %v.i648 to ptr, !dbg !405
  %call11 = call i64 @json_skip_value(ptr %a.ptr10, i64 %p9), !dbg !405
  %end = alloca i64, align 8, !dbg !405
  store i64 %call11, ptr %end, align 8, !dbg !405
    #dbg_declare(ptr %end, !399, !DIExpression(), !406)
  %p12 = load i64, ptr %p, align 8, !dbg !405
  %eq = icmp eq i64 %call11, %p12, !dbg !405
  %eq.i64 = zext i1 %eq to i64, !dbg !405
  %cond13 = trunc i64 %eq.i64 to i1, !dbg !405
  br i1 %cond13, label %then14, label %else15, !dbg !405

then14:                                           ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), !dbg !407

else15:                                           ; preds = %merge
  br label %merge16, !dbg !407

merge16:                                          ; preds = %else15
  %input17 = load ptr, ptr %input, align 8, !dbg !408
  %v.i6418 = ptrtoint ptr %input17 to i64, !dbg !408
  %p19 = load i64, ptr %p, align 8, !dbg !408
  %call20 = call ptr @slice(i64 %v.i6418, i64 %p19, i64 %call11), !dbg !408
  %r.i64 = ptrtoint ptr %call20 to i64, !dbg !408
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !408
  ret ptr %ret.ptr, !dbg !408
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
!11 = !DILocation(line: 27, scope: !2)
!12 = !DILocation(line: 28, column: 5, scope: !2)
!13 = !DILocation(line: 28, scope: !2)
!14 = !DILocation(line: 29, column: 19, scope: !2)
!15 = !DILocation(line: 31, column: 5, scope: !2)
!16 = !DILocation(line: 31, scope: !2)
!17 = !DILocation(line: 33, column: 19, scope: !2)
!18 = !DILocation(line: 35, column: 20, scope: !2)
!19 = !DILocation(line: 37, column: 19, scope: !2)
!20 = !DILocation(line: 39, column: 37, scope: !2)
!21 = !DILocation(line: 41, column: 37, scope: !2)
!22 = !DILocation(line: 43, column: 37, scope: !2)
!23 = !DILocation(line: 46, column: 9, scope: !2)
!24 = !DILocation(line: 49, column: 5, scope: !2)
!25 = distinct !DISubprogram(name: "json_skip_object", linkageName: "json_skip_object", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !26)
!26 = !{!27, !28}
!27 = !DILocalVariable(name: "len", scope: !25, file: !1, line: 54, type: !7)
!28 = !DILocalVariable(name: "p", scope: !25, file: !1, line: 55, type: !7)
!29 = !DILocation(line: 54, column: 5, scope: !25)
!30 = !DILocation(line: 54, scope: !25)
!31 = !DILocation(line: 55, column: 5, scope: !25)
!32 = !DILocation(line: 55, scope: !25)
!33 = !DILocation(line: 56, column: 7, scope: !25)
!34 = !DILocation(line: 57, column: 38, scope: !25)
!35 = !DILocation(line: 59, column: 5, scope: !25)
!36 = !DILocation(line: 61, column: 11, scope: !25)
!37 = !DILocation(line: 80, column: 5, scope: !25)
!38 = !DILocation(line: 62, column: 23, scope: !25)
!39 = !DILocation(line: 64, column: 15, scope: !25)
!40 = !DILocation(line: 66, column: 13, scope: !25)
!41 = !DILocation(line: 69, column: 11, scope: !25)
!42 = !DILocation(line: 70, column: 41, scope: !25)
!43 = !DILocation(line: 71, column: 11, scope: !25)
!44 = !DILocation(line: 73, column: 11, scope: !25)
!45 = !DILocation(line: 75, column: 11, scope: !25)
!46 = !DILocation(line: 76, column: 23, scope: !25)
!47 = !DILocation(line: 77, column: 30, scope: !25)
!48 = !DILocation(line: 78, column: 31, scope: !25)
!49 = distinct !DISubprogram(name: "json_skip_array", linkageName: "json_skip_array", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !50)
!50 = !{!51, !52}
!51 = !DILocalVariable(name: "len", scope: !49, file: !1, line: 85, type: !7)
!52 = !DILocalVariable(name: "p", scope: !49, file: !1, line: 86, type: !7)
!53 = !DILocation(line: 85, column: 5, scope: !49)
!54 = !DILocation(line: 85, scope: !49)
!55 = !DILocation(line: 86, column: 5, scope: !49)
!56 = !DILocation(line: 86, scope: !49)
!57 = !DILocation(line: 87, column: 7, scope: !49)
!58 = !DILocation(line: 88, column: 37, scope: !49)
!59 = !DILocation(line: 90, column: 5, scope: !49)
!60 = !DILocation(line: 91, column: 11, scope: !49)
!61 = !DILocation(line: 92, column: 11, scope: !49)
!62 = !DILocation(line: 97, column: 5, scope: !49)
!63 = !DILocation(line: 93, column: 23, scope: !49)
!64 = !DILocation(line: 94, column: 29, scope: !49)
!65 = !DILocation(line: 95, column: 31, scope: !49)
!66 = distinct !DISubprogram(name: "json_parse_string", linkageName: "json_parse_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !67)
!67 = !{!68, !69}
!68 = !DILocalVariable(name: "len", scope: !66, file: !1, line: 103, type: !7)
!69 = !DILocalVariable(name: "pos", scope: !66, file: !1, line: 104, type: !7)
!70 = !DILocation(line: 103, column: 5, scope: !66)
!71 = !DILocation(line: 103, scope: !66)
!72 = !DILocation(line: 104, column: 5, scope: !66)
!73 = !DILocation(line: 104, scope: !66)
!74 = !DILocation(line: 105, column: 21, scope: !66)
!75 = !DILocation(line: 106, column: 27, scope: !66)
!76 = !DILocation(line: 107, column: 5, scope: !66)
!77 = distinct !DISubprogram(name: "json_extract_string", linkageName: "json_extract_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !78)
!78 = !{!79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91}
!79 = !DILocalVariable(name: "len", scope: !77, file: !1, line: 112, type: !7)
!80 = !DILocalVariable(name: "p", scope: !77, file: !1, line: 113, type: !7)
!81 = !DILocalVariable(name: "dq", scope: !77, file: !1, line: 114, type: !7)
!82 = !DILocalVariable(name: "bs", scope: !77, file: !1, line: 115, type: !7)
!83 = !DILocalVariable(name: "result", scope: !77, file: !1, line: 116, type: !7)
!84 = !DILocalVariable(name: "b", scope: !77, file: !1, line: 119, type: !7)
!85 = !DILocalVariable(name: "esc", scope: !77, file: !1, line: 124, type: !7)
!86 = !DILocalVariable(name: "bsl", scope: !77, file: !1, line: 128, type: !7)
!87 = !DILocalVariable(name: "fsl", scope: !77, file: !1, line: 131, type: !7)
!88 = !DILocalVariable(name: "nl", scope: !77, file: !1, line: 134, type: !7)
!89 = !DILocalVariable(name: "cr", scope: !77, file: !1, line: 137, type: !7)
!90 = !DILocalVariable(name: "tab", scope: !77, file: !1, line: 140, type: !7)
!91 = !DILocalVariable(name: "ch", scope: !77, file: !1, line: 151, type: !7)
!92 = !DILocation(line: 112, column: 5, scope: !77)
!93 = !DILocation(line: 112, scope: !77)
!94 = !DILocation(line: 113, column: 5, scope: !77)
!95 = !DILocation(line: 113, scope: !77)
!96 = !DILocation(line: 114, column: 5, scope: !77)
!97 = !DILocation(line: 114, scope: !77)
!98 = !DILocation(line: 115, column: 5, scope: !77)
!99 = !DILocation(line: 115, scope: !77)
!100 = !DILocation(line: 116, column: 5, scope: !77)
!101 = !DILocation(line: 116, scope: !77)
!102 = !DILocation(line: 118, column: 5, scope: !77)
!103 = !DILocation(line: 119, column: 9, scope: !77)
!104 = !DILocation(line: 119, scope: !77)
!105 = !DILocation(line: 156, column: 5, scope: !77)
!106 = !DILocation(line: 120, column: 22, scope: !77)
!107 = !DILocation(line: 122, column: 15, scope: !77)
!108 = !DILocation(line: 151, column: 13, scope: !77)
!109 = !DILocation(line: 151, scope: !77)
!110 = !DILocation(line: 152, column: 20, scope: !77)
!111 = !DILocation(line: 154, column: 11, scope: !77)
!112 = !DILocation(line: 123, column: 27, scope: !77)
!113 = !DILocation(line: 124, column: 13, scope: !77)
!114 = !DILocation(line: 124, scope: !77)
!115 = !DILocation(line: 126, column: 24, scope: !77)
!116 = !DILocation(line: 148, column: 24, scope: !77)
!117 = !DILocation(line: 128, column: 17, scope: !77)
!118 = !DILocation(line: 128, scope: !77)
!119 = !DILocation(line: 129, column: 24, scope: !77)
!120 = !DILocation(line: 131, column: 17, scope: !77)
!121 = !DILocation(line: 131, scope: !77)
!122 = !DILocation(line: 132, column: 24, scope: !77)
!123 = !DILocation(line: 134, column: 17, scope: !77)
!124 = !DILocation(line: 134, scope: !77)
!125 = !DILocation(line: 135, column: 24, scope: !77)
!126 = !DILocation(line: 137, column: 17, scope: !77)
!127 = !DILocation(line: 137, scope: !77)
!128 = !DILocation(line: 138, column: 24, scope: !77)
!129 = !DILocation(line: 140, column: 17, scope: !77)
!130 = !DILocation(line: 140, scope: !77)
!131 = !DILocation(line: 141, column: 24, scope: !77)
!132 = !DILocation(line: 143, column: 24, scope: !77)
!133 = !DILocation(line: 145, column: 24, scope: !77)
!134 = !DILocation(line: 147, column: 37, scope: !77)
!135 = distinct !DISubprogram(name: "json_parse_number", linkageName: "json_parse_number", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !136)
!136 = !{!137, !138, !139, !140, !141}
!137 = !DILocalVariable(name: "len", scope: !135, file: !1, line: 160, type: !7)
!138 = !DILocalVariable(name: "pos", scope: !135, file: !1, line: 161, type: !7)
!139 = !DILocalVariable(name: "neg", scope: !135, file: !1, line: 164, type: !7)
!140 = !DILocalVariable(name: "result", scope: !135, file: !1, line: 170, type: !7)
!141 = !DILocalVariable(name: "b", scope: !135, file: !1, line: 172, type: !7)
!142 = !DILocation(line: 160, column: 5, scope: !135)
!143 = !DILocation(line: 160, scope: !135)
!144 = !DILocation(line: 161, column: 5, scope: !135)
!145 = !DILocation(line: 161, scope: !135)
!146 = !DILocation(line: 162, column: 21, scope: !135)
!147 = !DILocation(line: 164, column: 5, scope: !135)
!148 = !DILocation(line: 164, scope: !135)
!149 = !DILocation(line: 166, column: 13, scope: !135)
!150 = !DILocation(line: 167, column: 13, scope: !135)
!151 = !DILocation(line: 170, column: 5, scope: !135)
!152 = !DILocation(line: 170, scope: !135)
!153 = !DILocation(line: 171, column: 5, scope: !135)
!154 = !DILocation(line: 172, column: 9, scope: !135)
!155 = !DILocation(line: 172, scope: !135)
!156 = !DILocation(line: 178, column: 13, scope: !135)
!157 = !DILocation(line: 174, column: 20, scope: !135)
!158 = !DILocation(line: 175, column: 17, scope: !135)
!159 = !DILocation(line: 177, column: 22, scope: !135)
!160 = !DILocation(line: 181, column: 14, scope: !135)
!161 = !DILocation(line: 182, column: 5, scope: !135)
!162 = distinct !DISubprogram(name: "json_parse_bool", linkageName: "json_parse_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !163)
!163 = !{!164, !165}
!164 = !DILocalVariable(name: "len", scope: !162, file: !1, line: 186, type: !7)
!165 = !DILocalVariable(name: "pos", scope: !162, file: !1, line: 187, type: !7)
!166 = !DILocation(line: 186, column: 5, scope: !162)
!167 = !DILocation(line: 186, scope: !162)
!168 = !DILocation(line: 187, column: 5, scope: !162)
!169 = !DILocation(line: 187, scope: !162)
!170 = !DILocation(line: 189, column: 50, scope: !162)
!171 = !DILocation(line: 191, column: 5, scope: !162)
!172 = distinct !DISubprogram(name: "json_validate_string", linkageName: "json_validate_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !173)
!173 = !{!174, !175, !176, !177}
!174 = !DILocalVariable(name: "len", scope: !172, file: !1, line: 195, type: !7)
!175 = !DILocalVariable(name: "pos", scope: !172, file: !1, line: 196, type: !7)
!176 = !DILocalVariable(name: "b", scope: !172, file: !1, line: 201, type: !7)
!177 = !DILocalVariable(name: "esc", scope: !172, file: !1, line: 206, type: !7)
!178 = !DILocation(line: 195, column: 5, scope: !172)
!179 = !DILocation(line: 195, scope: !172)
!180 = !DILocation(line: 196, column: 5, scope: !172)
!181 = !DILocation(line: 196, scope: !172)
!182 = !DILocation(line: 197, column: 21, scope: !172)
!183 = !DILocation(line: 198, column: 27, scope: !172)
!184 = !DILocation(line: 199, column: 9, scope: !172)
!185 = !DILocation(line: 200, column: 5, scope: !172)
!186 = !DILocation(line: 201, column: 9, scope: !172)
!187 = !DILocation(line: 201, scope: !172)
!188 = !DILocation(line: 218, column: 5, scope: !172)
!189 = !DILocation(line: 202, column: 22, scope: !172)
!190 = !DILocation(line: 204, column: 17, scope: !172)
!191 = !DILocation(line: 211, column: 17, scope: !172)
!192 = !DILocation(line: 214, column: 13, scope: !172)
!193 = !DILocation(line: 216, column: 13, scope: !172)
!194 = !DILocation(line: 205, column: 29, scope: !172)
!195 = !DILocation(line: 206, column: 13, scope: !172)
!196 = !DILocation(line: 206, scope: !172)
!197 = !DILocation(line: 209, column: 21, scope: !172)
!198 = !DILocation(line: 208, column: 37, scope: !172)
!199 = distinct !DISubprogram(name: "json_detect_type", linkageName: "json_detect_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !200)
!200 = !{!201, !202, !203}
!201 = !DILocalVariable(name: "len", scope: !199, file: !1, line: 222, type: !7)
!202 = !DILocalVariable(name: "pos", scope: !199, file: !1, line: 223, type: !7)
!203 = !DILocalVariable(name: "b", scope: !199, file: !1, line: 225, type: !7)
!204 = !DILocation(line: 222, column: 5, scope: !199)
!205 = !DILocation(line: 222, scope: !199)
!206 = !DILocation(line: 223, column: 5, scope: !199)
!207 = !DILocation(line: 223, scope: !199)
!208 = !DILocation(line: 224, column: 21, scope: !199)
!209 = !DILocation(line: 225, column: 5, scope: !199)
!210 = !DILocation(line: 225, scope: !199)
!211 = !DILocation(line: 226, column: 18, scope: !199)
!212 = !DILocation(line: 227, column: 19, scope: !199)
!213 = !DILocation(line: 228, column: 18, scope: !199)
!214 = !DILocation(line: 231, column: 54, scope: !199)
!215 = !DILocation(line: 236, column: 55, scope: !199)
!216 = !DILocation(line: 241, column: 54, scope: !199)
!217 = !DILocation(line: 244, column: 18, scope: !199)
!218 = !DILocation(line: 245, column: 30, scope: !199)
!219 = !DILocation(line: 246, column: 5, scope: !199)
!220 = distinct !DISubprogram(name: "json_object_get", linkageName: "json_object_get", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !221)
!221 = !{!222, !223, !224, !225, !226, !227}
!222 = !DILocalVariable(name: "len", scope: !220, file: !1, line: 254, type: !7)
!223 = !DILocalVariable(name: "p", scope: !220, file: !1, line: 255, type: !7)
!224 = !DILocalVariable(name: "kend", scope: !220, file: !1, line: 265, type: !7)
!225 = !DILocalVariable(name: "k", scope: !220, file: !1, line: 266, type: !7)
!226 = !DILocalVariable(name: "val_start", scope: !220, file: !1, line: 274, type: !7)
!227 = !DILocalVariable(name: "val_end", scope: !220, file: !1, line: 275, type: !7)
!228 = !DILocation(line: 254, column: 5, scope: !220)
!229 = !DILocation(line: 254, scope: !220)
!230 = !DILocation(line: 255, column: 5, scope: !220)
!231 = !DILocation(line: 255, scope: !220)
!232 = !DILocation(line: 256, column: 38, scope: !220)
!233 = !DILocation(line: 257, column: 7, scope: !220)
!234 = !DILocation(line: 259, column: 5, scope: !220)
!235 = !DILocation(line: 260, column: 11, scope: !220)
!236 = !DILocation(line: 283, column: 5, scope: !220)
!237 = !DILocation(line: 261, column: 23, scope: !220)
!238 = !DILocation(line: 262, column: 30, scope: !220)
!239 = !DILocation(line: 263, column: 29, scope: !220)
!240 = !DILocation(line: 265, column: 9, scope: !220)
!241 = !DILocation(line: 265, scope: !220)
!242 = !DILocation(line: 266, column: 9, scope: !220)
!243 = !DILocation(line: 266, scope: !220)
!244 = !DILocation(line: 267, column: 11, scope: !220)
!245 = !DILocation(line: 269, column: 11, scope: !220)
!246 = !DILocation(line: 270, column: 41, scope: !220)
!247 = !DILocation(line: 271, column: 11, scope: !220)
!248 = !DILocation(line: 272, column: 11, scope: !220)
!249 = !DILocation(line: 274, column: 13, scope: !220)
!250 = !DILocation(line: 274, scope: !220)
!251 = !DILocation(line: 275, column: 13, scope: !220)
!252 = !DILocation(line: 275, scope: !220)
!253 = !DILocation(line: 276, column: 13, scope: !220)
!254 = !DILocation(line: 279, column: 11, scope: !220)
!255 = !DILocation(line: 280, column: 11, scope: !220)
!256 = !DILocation(line: 281, column: 43, scope: !220)
!257 = distinct !DISubprogram(name: "json_object_count", linkageName: "json_object_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !258)
!258 = !{!259, !260, !261}
!259 = !DILocalVariable(name: "len", scope: !257, file: !1, line: 288, type: !7)
!260 = !DILocalVariable(name: "p", scope: !257, file: !1, line: 289, type: !7)
!261 = !DILocalVariable(name: "count", scope: !257, file: !1, line: 295, type: !7)
!262 = !DILocation(line: 288, column: 5, scope: !257)
!263 = !DILocation(line: 288, scope: !257)
!264 = !DILocation(line: 289, column: 5, scope: !257)
!265 = !DILocation(line: 289, scope: !257)
!266 = !DILocation(line: 290, column: 38, scope: !257)
!267 = !DILocation(line: 291, column: 7, scope: !257)
!268 = !DILocation(line: 292, column: 7, scope: !257)
!269 = !DILocation(line: 293, column: 38, scope: !257)
!270 = !DILocation(line: 295, column: 5, scope: !257)
!271 = !DILocation(line: 295, scope: !257)
!272 = !DILocation(line: 296, column: 5, scope: !257)
!273 = !DILocation(line: 297, column: 11, scope: !257)
!274 = !DILocation(line: 312, column: 5, scope: !257)
!275 = !DILocation(line: 298, column: 42, scope: !257)
!276 = !DILocation(line: 300, column: 29, scope: !257)
!277 = !DILocation(line: 301, column: 11, scope: !257)
!278 = !DILocation(line: 303, column: 11, scope: !257)
!279 = !DILocation(line: 304, column: 41, scope: !257)
!280 = !DILocation(line: 305, column: 11, scope: !257)
!281 = !DILocation(line: 307, column: 11, scope: !257)
!282 = !DILocation(line: 308, column: 15, scope: !257)
!283 = !DILocation(line: 309, column: 11, scope: !257)
!284 = !DILocation(line: 310, column: 43, scope: !257)
!285 = distinct !DISubprogram(name: "json_object_keys", linkageName: "json_object_keys", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !286)
!286 = !{!287, !288, !289, !290, !291, !292, !293}
!287 = !DILocalVariable(name: "len", scope: !285, file: !1, line: 318, type: !7)
!288 = !DILocalVariable(name: "p", scope: !285, file: !1, line: 319, type: !7)
!289 = !DILocalVariable(name: "result", scope: !285, file: !1, line: 323, type: !7)
!290 = !DILocalVariable(name: "first", scope: !285, file: !1, line: 324, type: !7)
!291 = !DILocalVariable(name: "ks", scope: !285, file: !1, line: 330, type: !7)
!292 = !DILocalVariable(name: "kend", scope: !285, file: !1, line: 331, type: !7)
!293 = !DILocalVariable(name: "k", scope: !285, file: !1, line: 332, type: !7)
!294 = !DILocation(line: 318, column: 5, scope: !285)
!295 = !DILocation(line: 318, scope: !285)
!296 = !DILocation(line: 319, column: 5, scope: !285)
!297 = !DILocation(line: 319, scope: !285)
!298 = !DILocation(line: 320, column: 38, scope: !285)
!299 = !DILocation(line: 321, column: 7, scope: !285)
!300 = !DILocation(line: 323, column: 5, scope: !285)
!301 = !DILocation(line: 323, scope: !285)
!302 = !DILocation(line: 324, column: 5, scope: !285)
!303 = !DILocation(line: 324, scope: !285)
!304 = !DILocation(line: 325, column: 5, scope: !285)
!305 = !DILocation(line: 326, column: 11, scope: !285)
!306 = !DILocation(line: 348, column: 5, scope: !285)
!307 = !DILocation(line: 327, column: 42, scope: !285)
!308 = !DILocation(line: 328, column: 29, scope: !285)
!309 = !DILocation(line: 330, column: 9, scope: !285)
!310 = !DILocation(line: 330, scope: !285)
!311 = !DILocation(line: 331, column: 9, scope: !285)
!312 = !DILocation(line: 331, scope: !285)
!313 = !DILocation(line: 332, column: 9, scope: !285)
!314 = !DILocation(line: 332, scope: !285)
!315 = !DILocation(line: 333, column: 11, scope: !285)
!316 = !DILocation(line: 335, column: 20, scope: !285)
!317 = !DILocation(line: 336, column: 19, scope: !285)
!318 = !DILocation(line: 338, column: 20, scope: !285)
!319 = !DILocation(line: 341, column: 11, scope: !285)
!320 = !DILocation(line: 342, column: 41, scope: !285)
!321 = !DILocation(line: 343, column: 11, scope: !285)
!322 = !DILocation(line: 344, column: 11, scope: !285)
!323 = !DILocation(line: 345, column: 11, scope: !285)
!324 = !DILocation(line: 346, column: 43, scope: !285)
!325 = distinct !DISubprogram(name: "json_array_get", linkageName: "json_array_get", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !326)
!326 = !{!327, !328, !329, !330, !331}
!327 = !DILocalVariable(name: "len", scope: !325, file: !1, line: 356, type: !7)
!328 = !DILocalVariable(name: "p", scope: !325, file: !1, line: 357, type: !7)
!329 = !DILocalVariable(name: "i", scope: !325, file: !1, line: 363, type: !7)
!330 = !DILocalVariable(name: "val_start", scope: !325, file: !1, line: 368, type: !7)
!331 = !DILocalVariable(name: "val_end", scope: !325, file: !1, line: 369, type: !7)
!332 = !DILocation(line: 356, column: 5, scope: !325)
!333 = !DILocation(line: 356, scope: !325)
!334 = !DILocation(line: 357, column: 5, scope: !325)
!335 = !DILocation(line: 357, scope: !325)
!336 = !DILocation(line: 358, column: 37, scope: !325)
!337 = !DILocation(line: 359, column: 7, scope: !325)
!338 = !DILocation(line: 360, column: 7, scope: !325)
!339 = !DILocation(line: 361, column: 37, scope: !325)
!340 = !DILocation(line: 363, column: 5, scope: !325)
!341 = !DILocation(line: 363, scope: !325)
!342 = !DILocation(line: 364, column: 5, scope: !325)
!343 = !DILocation(line: 365, column: 11, scope: !325)
!344 = !DILocation(line: 377, column: 5, scope: !325)
!345 = !DILocation(line: 366, column: 41, scope: !325)
!346 = !DILocation(line: 368, column: 13, scope: !325)
!347 = !DILocation(line: 368, scope: !325)
!348 = !DILocation(line: 369, column: 13, scope: !325)
!349 = !DILocation(line: 369, scope: !325)
!350 = !DILocation(line: 370, column: 13, scope: !325)
!351 = !DILocation(line: 372, column: 11, scope: !325)
!352 = !DILocation(line: 373, column: 11, scope: !325)
!353 = !DILocation(line: 374, column: 11, scope: !325)
!354 = !DILocation(line: 375, column: 43, scope: !325)
!355 = distinct !DISubprogram(name: "json_array_count", linkageName: "json_array_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !356)
!356 = !{!357, !358, !359}
!357 = !DILocalVariable(name: "len", scope: !355, file: !1, line: 382, type: !7)
!358 = !DILocalVariable(name: "p", scope: !355, file: !1, line: 383, type: !7)
!359 = !DILocalVariable(name: "count", scope: !355, file: !1, line: 389, type: !7)
!360 = !DILocation(line: 382, column: 5, scope: !355)
!361 = !DILocation(line: 382, scope: !355)
!362 = !DILocation(line: 383, column: 5, scope: !355)
!363 = !DILocation(line: 383, scope: !355)
!364 = !DILocation(line: 384, column: 37, scope: !355)
!365 = !DILocation(line: 385, column: 7, scope: !355)
!366 = !DILocation(line: 386, column: 7, scope: !355)
!367 = !DILocation(line: 387, column: 37, scope: !355)
!368 = !DILocation(line: 389, column: 5, scope: !355)
!369 = !DILocation(line: 389, scope: !355)
!370 = !DILocation(line: 390, column: 5, scope: !355)
!371 = !DILocation(line: 391, column: 11, scope: !355)
!372 = !DILocation(line: 398, column: 5, scope: !355)
!373 = !DILocation(line: 392, column: 41, scope: !355)
!374 = !DILocation(line: 393, column: 11, scope: !355)
!375 = !DILocation(line: 394, column: 15, scope: !355)
!376 = !DILocation(line: 395, column: 11, scope: !355)
!377 = !DILocation(line: 396, column: 43, scope: !355)
!378 = distinct !DISubprogram(name: "json_validate", linkageName: "json_validate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !379)
!379 = !{!380, !381, !382, !383}
!380 = !DILocalVariable(name: "len", scope: !378, file: !1, line: 405, type: !7)
!381 = !DILocalVariable(name: "p", scope: !378, file: !1, line: 407, type: !7)
!382 = !DILocalVariable(name: "end", scope: !378, file: !1, line: 409, type: !7)
!383 = !DILocalVariable(name: "final_pos", scope: !378, file: !1, line: 411, type: !7)
!384 = !DILocation(line: 405, column: 5, scope: !378)
!385 = !DILocation(line: 405, scope: !378)
!386 = !DILocation(line: 406, column: 19, scope: !378)
!387 = !DILocation(line: 407, column: 5, scope: !378)
!388 = !DILocation(line: 407, scope: !378)
!389 = !DILocation(line: 408, column: 19, scope: !378)
!390 = !DILocation(line: 409, column: 5, scope: !378)
!391 = !DILocation(line: 409, scope: !378)
!392 = !DILocation(line: 411, column: 5, scope: !378)
!393 = !DILocation(line: 411, scope: !378)
!394 = !DILocation(line: 412, column: 5, scope: !378)
!395 = distinct !DISubprogram(name: "json_parse_value_at", linkageName: "json_parse_value_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !396)
!396 = !{!397, !398, !399}
!397 = !DILocalVariable(name: "len", scope: !395, file: !1, line: 419, type: !7)
!398 = !DILocalVariable(name: "p", scope: !395, file: !1, line: 420, type: !7)
!399 = !DILocalVariable(name: "end", scope: !395, file: !1, line: 422, type: !7)
!400 = !DILocation(line: 419, column: 5, scope: !395)
!401 = !DILocation(line: 419, scope: !395)
!402 = !DILocation(line: 420, column: 5, scope: !395)
!403 = !DILocation(line: 420, scope: !395)
!404 = !DILocation(line: 421, column: 19, scope: !395)
!405 = !DILocation(line: 422, column: 5, scope: !395)
!406 = !DILocation(line: 422, scope: !395)
!407 = !DILocation(line: 423, column: 19, scope: !395)
!408 = !DILocation(line: 424, column: 5, scope: !395)
