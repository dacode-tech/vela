; ModuleID = 'bootstrap/stage2/src/lsp/symbols.vl'
source_filename = "bootstrap/stage2/src/lsp/symbols.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"line\00" }>
@.vstr.3 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"character\00" }>
@.vstr.4 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.5 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"line\00" }>
@.vstr.6 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"character\00" }>
@.vstr.7 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.8 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"start\00" }>
@.vstr.9 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"end\00" }>
@.vstr.10 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.11 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"uri\00" }>
@.vstr.12 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"range\00" }>
@.vstr.13 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.14 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.15 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"pub fn \00" }>
@.vstr.16 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"pub struct \00" }>
@.vstr.17 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"pub enum \00" }>
@.vstr.18 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"pub trait \00" }>
@.vstr.19 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"pub const \00" }>
@.vstr.20 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"pub var \00" }>
@.vstr.21 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"fn \00" }>
@.vstr.22 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"struct \00" }>
@.vstr.23 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"enum \00" }>
@.vstr.24 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"trait \00" }>
@.vstr.25 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"const \00" }>
@.vstr.26 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"var \00" }>
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.29 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.30 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.31 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.32 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"pub fn \00" }>
@.vstr.33 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"pub struct \00" }>
@.vstr.34 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"pub enum \00" }>
@.vstr.35 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"pub trait \00" }>
@.vstr.36 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"pub const \00" }>
@.vstr.37 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"pub var \00" }>
@.vstr.38 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"fn \00" }>
@.vstr.39 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"struct \00" }>
@.vstr.40 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"enum \00" }>
@.vstr.41 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"trait \00" }>
@.vstr.42 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"const \00" }>
@.vstr.43 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"var \00" }>
@.vstr.44 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.45 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.46 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.47 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @byte_at(i64, i64)

declare i64 @str_eq(i64, i64)

declare i64 @println(i64)

declare i64 @eprintln(i64)

declare i64 @fmt_newline_str()

declare i64 @json_format_kv(i64, i64)

declare i64 @json_format_object(i64)

declare i64 @json_format_number(i64)

declare i64 @json_format_string(i64)

declare i64 @json_cat(i64, i64)

define internal i64 @is_alpha(i64 %0) !dbg !2 {
entry:
  %ch = alloca i64, align 8
  store i64 %0, ptr %ch, align 8
  %ch1 = load i64, ptr %ch, align 8, !tbaa !5
  %ge = icmp sge i64 %ch1, 65
  %ge.i64 = zext i1 %ge to i64
  %cond = trunc i64 %ge.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %ch2 = load i64, ptr %ch, align 8, !tbaa !5
  %le = icmp sle i64 %ch2, 90
  %le.i64 = zext i1 %le to i64
  %cond3 = trunc i64 %le.i64 to i1
  br i1 %cond3, label %then4, label %else5

else:                                             ; preds = %entry
  br label %merge, !dbg !9

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !9
  %ch7 = load i64, ptr %ch, align 8, !dbg !9, !tbaa !5
  %ge8 = icmp sge i64 %ch7, 97, !dbg !9
  %ge.i649 = zext i1 %ge8 to i64, !dbg !9
  %cond10 = trunc i64 %ge.i649 to i1, !dbg !9
  br i1 %cond10, label %then11, label %else12, !dbg !9

then4:                                            ; preds = %then
  ret i64 1, !dbg !9

else5:                                            ; preds = %then
  br label %merge6, !dbg !9

merge6:                                           ; preds = %else5
  br label %merge, !dbg !9

then11:                                           ; preds = %merge
  %ch14 = load i64, ptr %ch, align 8, !dbg !9, !tbaa !5
  %le15 = icmp sle i64 %ch14, 122, !dbg !9
  %le.i6416 = zext i1 %le15 to i64, !dbg !9
  %cond17 = trunc i64 %le.i6416 to i1, !dbg !9
  br i1 %cond17, label %then18, label %else19, !dbg !9

else12:                                           ; preds = %merge
  br label %merge13, !dbg !10

merge13:                                          ; preds = %else12, %merge20
  %ifval21 = phi i64 [ 0, %merge20 ], [ 0, %else12 ], !dbg !10
  %ch22 = load i64, ptr %ch, align 8, !dbg !10, !tbaa !5
  %eq = icmp eq i64 %ch22, 95, !dbg !10
  %eq.i64 = zext i1 %eq to i64, !dbg !10
  %cond23 = trunc i64 %eq.i64 to i1, !dbg !10
  br i1 %cond23, label %then24, label %else25, !dbg !10

then18:                                           ; preds = %then11
  ret i64 1, !dbg !10

else19:                                           ; preds = %then11
  br label %merge20, !dbg !10

merge20:                                          ; preds = %else19
  br label %merge13, !dbg !10

then24:                                           ; preds = %merge13
  ret i64 1, !dbg !11

else25:                                           ; preds = %merge13
  br label %merge26, !dbg !11

merge26:                                          ; preds = %else25
  ret i64 0, !dbg !12
}

define internal i64 @is_alnum(i64 %0) !dbg !13 {
entry:
  %ch = alloca i64, align 8, !dbg !12
  store i64 %0, ptr %ch, align 8, !dbg !12
  %ch1 = load i64, ptr %ch, align 8, !dbg !12, !tbaa !5
  %call = call i64 @is_alpha(i64 %ch1), !dbg !12
  %eq = icmp eq i64 %call, 1, !dbg !12
  %eq.i64 = zext i1 %eq to i64, !dbg !12
  %cond = trunc i64 %eq.i64 to i1, !dbg !12
  br i1 %cond, label %then, label %else, !dbg !12

then:                                             ; preds = %entry
  ret i64 1, !dbg !14

else:                                             ; preds = %entry
  br label %merge, !dbg !14

merge:                                            ; preds = %else
  %ch2 = load i64, ptr %ch, align 8, !dbg !14, !tbaa !5
  %ge = icmp sge i64 %ch2, 48, !dbg !14
  %ge.i64 = zext i1 %ge to i64, !dbg !14
  %cond3 = trunc i64 %ge.i64 to i1, !dbg !14
  br i1 %cond3, label %then4, label %else5, !dbg !14

then4:                                            ; preds = %merge
  %ch7 = load i64, ptr %ch, align 8, !dbg !14, !tbaa !5
  %le = icmp sle i64 %ch7, 57, !dbg !14
  %le.i64 = zext i1 %le to i64, !dbg !14
  %cond8 = trunc i64 %le.i64 to i1, !dbg !14
  br i1 %cond8, label %then9, label %else10, !dbg !14

else5:                                            ; preds = %merge
  br label %merge6, !dbg !15

merge6:                                           ; preds = %else5, %merge11
  %ifval = phi i64 [ 0, %merge11 ], [ 0, %else5 ], !dbg !15
  ret i64 0, !dbg !16

then9:                                            ; preds = %then4
  ret i64 1, !dbg !15

else10:                                           ; preds = %then4
  br label %merge11, !dbg !15

merge11:                                          ; preds = %else10
  br label %merge6, !dbg !15
}

define internal i64 @match_keyword_at(i64 %0, i64 %1, i64 %2) !dbg !17 {
entry:
  %content = alloca i64, align 8, !dbg !16
  store i64 %0, ptr %content, align 8, !dbg !16
  %pos = alloca i64, align 8, !dbg !16
  store i64 %1, ptr %pos, align 8, !dbg !16
  %kw = alloca i64, align 8, !dbg !16
  store i64 %2, ptr %kw, align 8, !dbg !16
  %kw1 = load i64, ptr %kw, align 8, !dbg !22, !tbaa !5
  %call = call i64 @len(i64 %kw1), !dbg !22
  %kw_len = alloca i64, align 8, !dbg !22
  store i64 %call, ptr %kw_len, align 8, !dbg !22
    #dbg_declare(ptr %kw_len, !19, !DIExpression(), !23)
  %pos2 = load i64, ptr %pos, align 8, !dbg !22, !tbaa !5
  %add = add i64 %pos2, %call, !dbg !22
  %content3 = load i64, ptr %content, align 8, !dbg !22, !tbaa !5
  %call4 = call i64 @len(i64 %content3), !dbg !22
  %gt = icmp sgt i64 %add, %call4, !dbg !22
  %gt.i64 = zext i1 %gt to i64, !dbg !22
  %cond = trunc i64 %gt.i64 to i1, !dbg !22
  br i1 %cond, label %then, label %else, !dbg !22

then:                                             ; preds = %entry
  ret i64 0, !dbg !24

else:                                             ; preds = %entry
  br label %merge, !dbg !24

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !25
  store i64 0, ptr %i, align 8, !dbg !25, !tbaa !5
    #dbg_declare(ptr %i, !21, !DIExpression(), !26)
  br label %while.cond, !dbg !27

while.cond:                                       ; preds = %merge18, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !27, !tbaa !5
  %lt = icmp slt i64 %i5, %call, !dbg !27
  %lt.i64 = zext i1 %lt to i64, !dbg !27
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !27
  br i1 %cond6, label %while.body, label %while.end, !dbg !27

while.body:                                       ; preds = %while.cond
  %content7 = load i64, ptr %content, align 8, !dbg !27, !tbaa !5
  %pos8 = load i64, ptr %pos, align 8, !dbg !27, !tbaa !5
  %i9 = load i64, ptr %i, align 8, !dbg !27, !tbaa !5
  %add10 = add i64 %pos8, %i9, !dbg !27
  %call11 = call i64 @byte_at(i64 %content7, i64 %add10), !dbg !27
  %kw12 = load i64, ptr %kw, align 8, !dbg !27, !tbaa !5
  %i13 = load i64, ptr %i, align 8, !dbg !27, !tbaa !5
  %call14 = call i64 @byte_at(i64 %kw12, i64 %i13), !dbg !27
  %eq = icmp eq i64 %call11, %call14, !dbg !27
  %eq.i64 = zext i1 %eq to i64, !dbg !27
  %cond15 = trunc i64 %eq.i64 to i1, !dbg !27
  br i1 %cond15, label %then16, label %else17, !dbg !27

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !28

then16:                                           ; preds = %while.body
  %i19 = load i64, ptr %i, align 8, !dbg !29, !tbaa !5
  %add20 = add i64 %i19, 1, !dbg !29
  store i64 %add20, ptr %i, align 8, !dbg !29, !tbaa !5
  br label %merge18, !dbg !29

else17:                                           ; preds = %while.body
  ret i64 0, !dbg !30

merge18:                                          ; preds = %then16
  br label %while.cond, !dbg !30
}

declare i64 @len(i64)

define internal i64 @extract_ident(i64 %0, i64 %1) !dbg !31 {
entry:
  %content = alloca i64, align 8, !dbg !28
  store i64 %0, ptr %content, align 8, !dbg !28
  %pos = alloca i64, align 8, !dbg !28
  store i64 %1, ptr %pos, align 8, !dbg !28
  %content1 = load i64, ptr %content, align 8, !dbg !35, !tbaa !5
  %call = call i64 @len(i64 %content1), !dbg !35
  %total = alloca i64, align 8, !dbg !35
  store i64 %call, ptr %total, align 8, !dbg !35
    #dbg_declare(ptr %total, !33, !DIExpression(), !36)
  %pos2 = load i64, ptr %pos, align 8, !dbg !35, !tbaa !5
  %ge = icmp sge i64 %pos2, %call, !dbg !35
  %ge.i64 = zext i1 %ge to i64, !dbg !35
  %cond = trunc i64 %ge.i64 to i1, !dbg !35
  br i1 %cond, label %then, label %else, !dbg !35

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !37

else:                                             ; preds = %entry
  br label %merge, !dbg !37

merge:                                            ; preds = %else
  %content3 = load i64, ptr %content, align 8, !dbg !37, !tbaa !5
  %pos4 = load i64, ptr %pos, align 8, !dbg !37, !tbaa !5
  %call5 = call i64 @byte_at(i64 %content3, i64 %pos4), !dbg !37
  %call6 = call i64 @is_alpha(i64 %call5), !dbg !37
  %eq = icmp eq i64 %call6, 0, !dbg !37
  %eq.i64 = zext i1 %eq to i64, !dbg !37
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !37
  br i1 %cond7, label %then8, label %else9, !dbg !37

then8:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !38

else9:                                            ; preds = %merge
  br label %merge10, !dbg !38

merge10:                                          ; preds = %else9
  %end_pos = alloca i64, align 8, !dbg !39
  %pos11 = load i64, ptr %pos, align 8, !dbg !39, !tbaa !5
  %add = add i64 %pos11, 1, !dbg !39
  store i64 %add, ptr %end_pos, align 8, !dbg !39, !tbaa !5
    #dbg_declare(ptr %end_pos, !34, !DIExpression(), !40)
  br label %while.cond, !dbg !41

while.cond:                                       ; preds = %merge23, %merge10
  %end_pos12 = load i64, ptr %end_pos, align 8, !dbg !41, !tbaa !5
  %lt = icmp slt i64 %end_pos12, %call, !dbg !41
  %lt.i64 = zext i1 %lt to i64, !dbg !41
  %cond13 = trunc i64 %lt.i64 to i1, !dbg !41
  br i1 %cond13, label %while.body, label %while.end, !dbg !41

while.body:                                       ; preds = %while.cond
  %content14 = load i64, ptr %content, align 8, !dbg !41, !tbaa !5
  %end_pos15 = load i64, ptr %end_pos, align 8, !dbg !41, !tbaa !5
  %call16 = call i64 @byte_at(i64 %content14, i64 %end_pos15), !dbg !41
  %call17 = call i64 @is_alnum(i64 %call16), !dbg !41
  %eq18 = icmp eq i64 %call17, 1, !dbg !41
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !41
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !41
  br i1 %cond20, label %then21, label %else22, !dbg !41

while.end:                                        ; preds = %while.cond
  %content30 = load i64, ptr %content, align 8, !dbg !42, !tbaa !5
  %pos31 = load i64, ptr %pos, align 8, !dbg !42, !tbaa !5
  %end_pos32 = load i64, ptr %end_pos, align 8, !dbg !42, !tbaa !5
  %call33 = call i64 @slice(i64 %content30, i64 %pos31, i64 %end_pos32), !dbg !42
  ret i64 %call33, !dbg !42

then21:                                           ; preds = %while.body
  %end_pos24 = load i64, ptr %end_pos, align 8, !dbg !43, !tbaa !5
  %add25 = add i64 %end_pos24, 1, !dbg !43
  store i64 %add25, ptr %end_pos, align 8, !dbg !43, !tbaa !5
  br label %merge23, !dbg !43

else22:                                           ; preds = %while.body
  %content26 = load i64, ptr %content, align 8, !dbg !44, !tbaa !5
  %pos27 = load i64, ptr %pos, align 8, !dbg !44, !tbaa !5
  %end_pos28 = load i64, ptr %end_pos, align 8, !dbg !44, !tbaa !5
  %call29 = call i64 @slice(i64 %content26, i64 %pos27, i64 %end_pos28), !dbg !44
  ret i64 %call29, !dbg !44

merge23:                                          ; preds = %then21
  br label %while.cond, !dbg !44
}

declare i64 @slice(i64, i64, i64)

define internal i64 @skip_whitespace(i64 %0, i64 %1) !dbg !45 {
entry:
  %content = alloca i64, align 8, !dbg !42
  store i64 %0, ptr %content, align 8, !dbg !42
  %pos = alloca i64, align 8, !dbg !42
  store i64 %1, ptr %pos, align 8, !dbg !42
  %p = alloca i64, align 8, !dbg !50
  %pos1 = load i64, ptr %pos, align 8, !dbg !50, !tbaa !5
  store i64 %pos1, ptr %p, align 8, !dbg !50, !tbaa !5
    #dbg_declare(ptr %p, !47, !DIExpression(), !51)
  %content2 = load i64, ptr %content, align 8, !dbg !52, !tbaa !5
  %call = call i64 @len(i64 %content2), !dbg !52
  %total = alloca i64, align 8, !dbg !52
  store i64 %call, ptr %total, align 8, !dbg !52
    #dbg_declare(ptr %total, !48, !DIExpression(), !53)
  br label %while.cond, !dbg !54

while.cond:                                       ; preds = %merge, %entry
  %p3 = load i64, ptr %p, align 8, !dbg !54, !tbaa !5
  %lt = icmp slt i64 %p3, %call, !dbg !54
  %lt.i64 = zext i1 %lt to i64, !dbg !54
  %cond = trunc i64 %lt.i64 to i1, !dbg !54
  br i1 %cond, label %while.body, label %while.end, !dbg !54

while.body:                                       ; preds = %while.cond
  %content4 = load i64, ptr %content, align 8, !dbg !55, !tbaa !5
  %p5 = load i64, ptr %p, align 8, !dbg !55, !tbaa !5
  %call6 = call i64 @byte_at(i64 %content4, i64 %p5), !dbg !55
  %ch = alloca i64, align 8, !dbg !55
  store i64 %call6, ptr %ch, align 8, !dbg !55
    #dbg_declare(ptr %ch, !49, !DIExpression(), !56)
  %eq = icmp eq i64 %call6, 32, !dbg !55
  %eq.i64 = zext i1 %eq to i64, !dbg !55
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !55
  br i1 %cond7, label %then, label %else, !dbg !55

while.end:                                        ; preds = %while.cond
  %p18 = load i64, ptr %p, align 8, !dbg !57, !tbaa !5
  ret i64 %p18, !dbg !57

then:                                             ; preds = %while.body
  %p8 = load i64, ptr %p, align 8, !dbg !58, !tbaa !5
  %add = add i64 %p8, 1, !dbg !58
  store i64 %add, ptr %p, align 8, !dbg !58, !tbaa !5
  br label %merge, !dbg !58

else:                                             ; preds = %while.body
  %eq9 = icmp eq i64 %call6, 9, !dbg !58
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !58
  %cond11 = trunc i64 %eq.i6410 to i1, !dbg !58
  br i1 %cond11, label %then12, label %else13, !dbg !58

merge:                                            ; preds = %merge14, %then
  %ifval = phi i64 [ %add, %then ], [ %add16, %merge14 ], !dbg !59
  br label %while.cond, !dbg !59

then12:                                           ; preds = %else
  %p15 = load i64, ptr %p, align 8, !dbg !60, !tbaa !5
  %add16 = add i64 %p15, 1, !dbg !60
  store i64 %add16, ptr %p, align 8, !dbg !60, !tbaa !5
  br label %merge14, !dbg !60

else13:                                           ; preds = %else
  %p17 = load i64, ptr %p, align 8, !dbg !59, !tbaa !5
  ret i64 %p17, !dbg !59

merge14:                                          ; preds = %then12
  br label %merge, !dbg !59
}

define internal i64 @find_word_start_pos(i64 %0, i64 %1, i64 %2) !dbg !61 {
entry:
  %content = alloca i64, align 8, !dbg !57
  store i64 %0, ptr %content, align 8, !dbg !57
  %pos = alloca i64, align 8, !dbg !57
  store i64 %1, ptr %pos, align 8, !dbg !57
  %line_start = alloca i64, align 8, !dbg !57
  store i64 %2, ptr %line_start, align 8, !dbg !57
  %p = alloca i64, align 8, !dbg !64
  %pos1 = load i64, ptr %pos, align 8, !dbg !64, !tbaa !5
  store i64 %pos1, ptr %p, align 8, !dbg !64, !tbaa !5
    #dbg_declare(ptr %p, !63, !DIExpression(), !65)
  br label %while.cond, !dbg !66

while.cond:                                       ; preds = %merge, %entry
  %p2 = load i64, ptr %p, align 8, !dbg !66, !tbaa !5
  %line_start3 = load i64, ptr %line_start, align 8, !dbg !66, !tbaa !5
  %gt = icmp sgt i64 %p2, %line_start3, !dbg !66
  %gt.i64 = zext i1 %gt to i64, !dbg !66
  %cond = trunc i64 %gt.i64 to i1, !dbg !66
  br i1 %cond, label %while.body, label %while.end, !dbg !66

while.body:                                       ; preds = %while.cond
  %content4 = load i64, ptr %content, align 8, !dbg !66, !tbaa !5
  %p5 = load i64, ptr %p, align 8, !dbg !66, !tbaa !5
  %sub = sub i64 %p5, 1, !dbg !66
  %call = call i64 @byte_at(i64 %content4, i64 %sub), !dbg !66
  %call6 = call i64 @is_alnum(i64 %call), !dbg !66
  %eq = icmp eq i64 %call6, 1, !dbg !66
  %eq.i64 = zext i1 %eq to i64, !dbg !66
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !66
  br i1 %cond7, label %then, label %else, !dbg !66

while.end:                                        ; preds = %while.cond
  %p11 = load i64, ptr %p, align 8, !dbg !67, !tbaa !5
  ret i64 %p11, !dbg !67

then:                                             ; preds = %while.body
  %p8 = load i64, ptr %p, align 8, !dbg !68, !tbaa !5
  %sub9 = sub i64 %p8, 1, !dbg !68
  store i64 %sub9, ptr %p, align 8, !dbg !68, !tbaa !5
  br label %merge, !dbg !68

else:                                             ; preds = %while.body
  %p10 = load i64, ptr %p, align 8, !dbg !69, !tbaa !5
  ret i64 %p10, !dbg !69

merge:                                            ; preds = %then
  br label %while.cond, !dbg !69
}

define internal i64 @find_word_end_pos(i64 %0, i64 %1) !dbg !70 {
entry:
  %content = alloca i64, align 8, !dbg !67
  store i64 %0, ptr %content, align 8, !dbg !67
  %pos = alloca i64, align 8, !dbg !67
  store i64 %1, ptr %pos, align 8, !dbg !67
  %p = alloca i64, align 8, !dbg !74
  %pos1 = load i64, ptr %pos, align 8, !dbg !74, !tbaa !5
  store i64 %pos1, ptr %p, align 8, !dbg !74, !tbaa !5
    #dbg_declare(ptr %p, !72, !DIExpression(), !75)
  %content2 = load i64, ptr %content, align 8, !dbg !76, !tbaa !5
  %call = call i64 @len(i64 %content2), !dbg !76
  %total = alloca i64, align 8, !dbg !76
  store i64 %call, ptr %total, align 8, !dbg !76
    #dbg_declare(ptr %total, !73, !DIExpression(), !77)
  br label %while.cond, !dbg !78

while.cond:                                       ; preds = %merge, %entry
  %p3 = load i64, ptr %p, align 8, !dbg !78, !tbaa !5
  %lt = icmp slt i64 %p3, %call, !dbg !78
  %lt.i64 = zext i1 %lt to i64, !dbg !78
  %cond = trunc i64 %lt.i64 to i1, !dbg !78
  br i1 %cond, label %while.body, label %while.end, !dbg !78

while.body:                                       ; preds = %while.cond
  %content4 = load i64, ptr %content, align 8, !dbg !78, !tbaa !5
  %p5 = load i64, ptr %p, align 8, !dbg !78, !tbaa !5
  %call6 = call i64 @byte_at(i64 %content4, i64 %p5), !dbg !78
  %call7 = call i64 @is_alnum(i64 %call6), !dbg !78
  %eq = icmp eq i64 %call7, 1, !dbg !78
  %eq.i64 = zext i1 %eq to i64, !dbg !78
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !78
  br i1 %cond8, label %then, label %else, !dbg !78

while.end:                                        ; preds = %while.cond
  %p11 = load i64, ptr %p, align 8, !dbg !79, !tbaa !5
  ret i64 %p11, !dbg !79

then:                                             ; preds = %while.body
  %p9 = load i64, ptr %p, align 8, !dbg !80, !tbaa !5
  %add = add i64 %p9, 1, !dbg !80
  store i64 %add, ptr %p, align 8, !dbg !80, !tbaa !5
  br label %merge, !dbg !80

else:                                             ; preds = %while.body
  %p10 = load i64, ptr %p, align 8, !dbg !81, !tbaa !5
  ret i64 %p10, !dbg !81

merge:                                            ; preds = %then
  br label %while.cond, !dbg !81
}

define internal i64 @format_location(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !82 {
entry:
  %uri = alloca i64, align 8, !dbg !79
  store i64 %0, ptr %uri, align 8, !dbg !79
  %line_num = alloca i64, align 8, !dbg !79
  store i64 %1, ptr %line_num, align 8, !dbg !79
  %col = alloca i64, align 8, !dbg !79
  store i64 %2, ptr %col, align 8, !dbg !79
  %name_len = alloca i64, align 8, !dbg !79
  store i64 %3, ptr %name_len, align 8, !dbg !79
  %col1 = load i64, ptr %col, align 8, !dbg !96, !tbaa !5
  %name_len2 = load i64, ptr %name_len, align 8, !dbg !96, !tbaa !5
  %add = add i64 %col1, %name_len2, !dbg !96
  %end_col = alloca i64, align 8, !dbg !96
  store i64 %add, ptr %end_col, align 8, !dbg !96
    #dbg_declare(ptr %end_col, !84, !DIExpression(), !97)
  %line_num3 = load i64, ptr %line_num, align 8, !dbg !98, !tbaa !5
  %call = call i64 @json_format_number(i64 %line_num3), !dbg !98
  %call4 = call i64 @json_format_kv(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %call), !dbg !98
  %sl_kv = alloca i64, align 8, !dbg !98
  store i64 %call4, ptr %sl_kv, align 8, !dbg !98
    #dbg_declare(ptr %sl_kv, !85, !DIExpression(), !99)
  %col5 = load i64, ptr %col, align 8, !dbg !100, !tbaa !5
  %call6 = call i64 @json_format_number(i64 %col5), !dbg !100
  %call7 = call i64 @json_format_kv(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %call6), !dbg !100
  %sc_kv = alloca i64, align 8, !dbg !100
  store i64 %call7, ptr %sc_kv, align 8, !dbg !100
    #dbg_declare(ptr %sc_kv, !86, !DIExpression(), !101)
  %call8 = call i64 @json_cat(i64 %call4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !102
  %call9 = call i64 @json_cat(i64 %call8, i64 %call7), !dbg !102
  %call10 = call i64 @json_format_object(i64 %call9), !dbg !102
  %start_obj = alloca i64, align 8, !dbg !102
  store i64 %call10, ptr %start_obj, align 8, !dbg !102
    #dbg_declare(ptr %start_obj, !87, !DIExpression(), !103)
  %line_num11 = load i64, ptr %line_num, align 8, !dbg !104, !tbaa !5
  %call12 = call i64 @json_format_number(i64 %line_num11), !dbg !104
  %call13 = call i64 @json_format_kv(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %call12), !dbg !104
  %el_kv = alloca i64, align 8, !dbg !104
  store i64 %call13, ptr %el_kv, align 8, !dbg !104
    #dbg_declare(ptr %el_kv, !88, !DIExpression(), !105)
  %call14 = call i64 @json_format_number(i64 %add), !dbg !106
  %call15 = call i64 @json_format_kv(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %call14), !dbg !106
  %ec_kv = alloca i64, align 8, !dbg !106
  store i64 %call15, ptr %ec_kv, align 8, !dbg !106
    #dbg_declare(ptr %ec_kv, !89, !DIExpression(), !107)
  %call16 = call i64 @json_cat(i64 %call13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !108
  %call17 = call i64 @json_cat(i64 %call16, i64 %call15), !dbg !108
  %call18 = call i64 @json_format_object(i64 %call17), !dbg !108
  %end_obj = alloca i64, align 8, !dbg !108
  store i64 %call18, ptr %end_obj, align 8, !dbg !108
    #dbg_declare(ptr %end_obj, !90, !DIExpression(), !109)
  %call19 = call i64 @json_format_kv(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 %call10), !dbg !110
  %rs_kv = alloca i64, align 8, !dbg !110
  store i64 %call19, ptr %rs_kv, align 8, !dbg !110
    #dbg_declare(ptr %rs_kv, !91, !DIExpression(), !111)
  %call20 = call i64 @json_format_kv(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %call18), !dbg !112
  %re_kv = alloca i64, align 8, !dbg !112
  store i64 %call20, ptr %re_kv, align 8, !dbg !112
    #dbg_declare(ptr %re_kv, !92, !DIExpression(), !113)
  %call21 = call i64 @json_cat(i64 %call19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !114
  %call22 = call i64 @json_cat(i64 %call21, i64 %call20), !dbg !114
  %call23 = call i64 @json_format_object(i64 %call22), !dbg !114
  %range_obj = alloca i64, align 8, !dbg !114
  store i64 %call23, ptr %range_obj, align 8, !dbg !114
    #dbg_declare(ptr %range_obj, !93, !DIExpression(), !115)
  %uri24 = load i64, ptr %uri, align 8, !dbg !116, !tbaa !5
  %call25 = call i64 @json_format_string(i64 %uri24), !dbg !116
  %call26 = call i64 @json_format_kv(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), i64 %call25), !dbg !116
  %uri_kv = alloca i64, align 8, !dbg !116
  store i64 %call26, ptr %uri_kv, align 8, !dbg !116
    #dbg_declare(ptr %uri_kv, !94, !DIExpression(), !117)
  %call27 = call i64 @json_format_kv(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), i64 %call23), !dbg !118
  %range_kv = alloca i64, align 8, !dbg !118
  store i64 %call27, ptr %range_kv, align 8, !dbg !118
    #dbg_declare(ptr %range_kv, !95, !DIExpression(), !119)
  %call28 = call i64 @json_cat(i64 %call26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !120
  %call29 = call i64 @json_cat(i64 %call28, i64 %call27), !dbg !120
  %call30 = call i64 @json_format_object(i64 %call29), !dbg !120
  ret i64 %call30, !dbg !120
}

define internal i64 @try_line_match(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !121 {
entry:
  %content = alloca i64, align 8, !dbg !120
  store i64 %0, ptr %content, align 8, !dbg !120
  %line_start = alloca i64, align 8, !dbg !120
  store i64 %1, ptr %line_start, align 8, !dbg !120
  %line_num = alloca i64, align 8, !dbg !120
  store i64 %2, ptr %line_num, align 8, !dbg !120
  %uri = alloca i64, align 8, !dbg !120
  store i64 %3, ptr %uri, align 8, !dbg !120
  %target = alloca i64, align 8, !dbg !120
  store i64 %4, ptr %target, align 8, !dbg !120
  %content1 = load i64, ptr %content, align 8, !dbg !127, !tbaa !5
  %line_start2 = load i64, ptr %line_start, align 8, !dbg !127, !tbaa !5
  %call = call i64 @skip_whitespace(i64 %content1, i64 %line_start2), !dbg !127
  %ws = alloca i64, align 8, !dbg !127
  store i64 %call, ptr %ws, align 8, !dbg !127
    #dbg_declare(ptr %ws, !123, !DIExpression(), !128)
  %content3 = load i64, ptr %content, align 8, !dbg !127, !tbaa !5
  %call4 = call i64 @len(i64 %content3), !dbg !127
  %ge = icmp sge i64 %call, %call4, !dbg !127
  %ge.i64 = zext i1 %ge to i64, !dbg !127
  %cond = trunc i64 %ge.i64 to i1, !dbg !127
  br i1 %cond, label %then, label %else, !dbg !127

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !129

else:                                             ; preds = %entry
  br label %merge, !dbg !129

merge:                                            ; preds = %else
  %name_pos = alloca i64, align 8, !dbg !130
  store i64 0, ptr %name_pos, align 8, !dbg !130, !tbaa !5
    #dbg_declare(ptr %name_pos, !124, !DIExpression(), !131)
  %content5 = load i64, ptr %content, align 8, !dbg !130, !tbaa !5
  %call6 = call i64 @match_keyword_at(i64 %content5, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !130
  %eq = icmp eq i64 %call6, 1, !dbg !130
  %eq.i64 = zext i1 %eq to i64, !dbg !130
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !130
  br i1 %cond7, label %then8, label %else9, !dbg !130

then8:                                            ; preds = %merge
  %add = add i64 %call, 7, !dbg !132
  store i64 %add, ptr %name_pos, align 8, !dbg !132, !tbaa !5
  br label %merge10, !dbg !132

else9:                                            ; preds = %merge
  %content11 = load i64, ptr %content, align 8, !dbg !132, !tbaa !5
  %call12 = call i64 @match_keyword_at(i64 %content11, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !132
  %eq13 = icmp eq i64 %call12, 1, !dbg !132
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !132
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !132
  br i1 %cond15, label %then16, label %else17, !dbg !132

merge10:                                          ; preds = %merge18, %then8
  %ifval119 = phi i64 [ %add, %then8 ], [ %ifval118, %merge18 ], !dbg !133
  %content120 = load i64, ptr %content, align 8, !dbg !134, !tbaa !5
  %name_pos121 = load i64, ptr %name_pos, align 8, !dbg !134, !tbaa !5
  %call122 = call i64 @extract_ident(i64 %content120, i64 %name_pos121), !dbg !134
  %nm = alloca i64, align 8, !dbg !134
  store i64 %call122, ptr %nm, align 8, !dbg !134
    #dbg_declare(ptr %nm, !125, !DIExpression(), !135)
  %call123 = call i64 @len(i64 %call122), !dbg !134
  %eq124 = icmp eq i64 %call123, 0, !dbg !134
  %eq.i64125 = zext i1 %eq124 to i64, !dbg !134
  %cond126 = trunc i64 %eq.i64125 to i1, !dbg !134
  br i1 %cond126, label %then127, label %else128, !dbg !134

then16:                                           ; preds = %else9
  %add19 = add i64 %call, 11, !dbg !136
  store i64 %add19, ptr %name_pos, align 8, !dbg !136, !tbaa !5
  br label %merge18, !dbg !136

else17:                                           ; preds = %else9
  %content20 = load i64, ptr %content, align 8, !dbg !136, !tbaa !5
  %call21 = call i64 @match_keyword_at(i64 %content20, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !136
  %eq22 = icmp eq i64 %call21, 1, !dbg !136
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !136
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !136
  br i1 %cond24, label %then25, label %else26, !dbg !136

merge18:                                          ; preds = %merge27, %then16
  %ifval118 = phi i64 [ %add19, %then16 ], [ %ifval117, %merge27 ], !dbg !133
  br label %merge10, !dbg !133

then25:                                           ; preds = %else17
  %add28 = add i64 %call, 9, !dbg !137
  store i64 %add28, ptr %name_pos, align 8, !dbg !137, !tbaa !5
  br label %merge27, !dbg !137

else26:                                           ; preds = %else17
  %content29 = load i64, ptr %content, align 8, !dbg !137, !tbaa !5
  %call30 = call i64 @match_keyword_at(i64 %content29, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !137
  %eq31 = icmp eq i64 %call30, 1, !dbg !137
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !137
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !137
  br i1 %cond33, label %then34, label %else35, !dbg !137

merge27:                                          ; preds = %merge36, %then25
  %ifval117 = phi i64 [ %add28, %then25 ], [ %ifval116, %merge36 ], !dbg !133
  br label %merge18, !dbg !133

then34:                                           ; preds = %else26
  %add37 = add i64 %call, 10, !dbg !138
  store i64 %add37, ptr %name_pos, align 8, !dbg !138, !tbaa !5
  br label %merge36, !dbg !138

else35:                                           ; preds = %else26
  %content38 = load i64, ptr %content, align 8, !dbg !138, !tbaa !5
  %call39 = call i64 @match_keyword_at(i64 %content38, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !138
  %eq40 = icmp eq i64 %call39, 1, !dbg !138
  %eq.i6441 = zext i1 %eq40 to i64, !dbg !138
  %cond42 = trunc i64 %eq.i6441 to i1, !dbg !138
  br i1 %cond42, label %then43, label %else44, !dbg !138

merge36:                                          ; preds = %merge45, %then34
  %ifval116 = phi i64 [ %add37, %then34 ], [ %ifval115, %merge45 ], !dbg !133
  br label %merge27, !dbg !133

then43:                                           ; preds = %else35
  %add46 = add i64 %call, 10, !dbg !139
  store i64 %add46, ptr %name_pos, align 8, !dbg !139, !tbaa !5
  br label %merge45, !dbg !139

else44:                                           ; preds = %else35
  %content47 = load i64, ptr %content, align 8, !dbg !139, !tbaa !5
  %call48 = call i64 @match_keyword_at(i64 %content47, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !139
  %eq49 = icmp eq i64 %call48, 1, !dbg !139
  %eq.i6450 = zext i1 %eq49 to i64, !dbg !139
  %cond51 = trunc i64 %eq.i6450 to i1, !dbg !139
  br i1 %cond51, label %then52, label %else53, !dbg !139

merge45:                                          ; preds = %merge54, %then43
  %ifval115 = phi i64 [ %add46, %then43 ], [ %ifval114, %merge54 ], !dbg !133
  br label %merge36, !dbg !133

then52:                                           ; preds = %else44
  %add55 = add i64 %call, 8, !dbg !140
  store i64 %add55, ptr %name_pos, align 8, !dbg !140, !tbaa !5
  br label %merge54, !dbg !140

else53:                                           ; preds = %else44
  %content56 = load i64, ptr %content, align 8, !dbg !140, !tbaa !5
  %call57 = call i64 @match_keyword_at(i64 %content56, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !140
  %eq58 = icmp eq i64 %call57, 1, !dbg !140
  %eq.i6459 = zext i1 %eq58 to i64, !dbg !140
  %cond60 = trunc i64 %eq.i6459 to i1, !dbg !140
  br i1 %cond60, label %then61, label %else62, !dbg !140

merge54:                                          ; preds = %merge63, %then52
  %ifval114 = phi i64 [ %add55, %then52 ], [ %ifval113, %merge63 ], !dbg !133
  br label %merge45, !dbg !133

then61:                                           ; preds = %else53
  %add64 = add i64 %call, 3, !dbg !141
  store i64 %add64, ptr %name_pos, align 8, !dbg !141, !tbaa !5
  br label %merge63, !dbg !141

else62:                                           ; preds = %else53
  %content65 = load i64, ptr %content, align 8, !dbg !141, !tbaa !5
  %call66 = call i64 @match_keyword_at(i64 %content65, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !141
  %eq67 = icmp eq i64 %call66, 1, !dbg !141
  %eq.i6468 = zext i1 %eq67 to i64, !dbg !141
  %cond69 = trunc i64 %eq.i6468 to i1, !dbg !141
  br i1 %cond69, label %then70, label %else71, !dbg !141

merge63:                                          ; preds = %merge72, %then61
  %ifval113 = phi i64 [ %add64, %then61 ], [ %ifval112, %merge72 ], !dbg !133
  br label %merge54, !dbg !133

then70:                                           ; preds = %else62
  %add73 = add i64 %call, 7, !dbg !142
  store i64 %add73, ptr %name_pos, align 8, !dbg !142, !tbaa !5
  br label %merge72, !dbg !142

else71:                                           ; preds = %else62
  %content74 = load i64, ptr %content, align 8, !dbg !142, !tbaa !5
  %call75 = call i64 @match_keyword_at(i64 %content74, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !142
  %eq76 = icmp eq i64 %call75, 1, !dbg !142
  %eq.i6477 = zext i1 %eq76 to i64, !dbg !142
  %cond78 = trunc i64 %eq.i6477 to i1, !dbg !142
  br i1 %cond78, label %then79, label %else80, !dbg !142

merge72:                                          ; preds = %merge81, %then70
  %ifval112 = phi i64 [ %add73, %then70 ], [ %ifval111, %merge81 ], !dbg !133
  br label %merge63, !dbg !133

then79:                                           ; preds = %else71
  %add82 = add i64 %call, 5, !dbg !143
  store i64 %add82, ptr %name_pos, align 8, !dbg !143, !tbaa !5
  br label %merge81, !dbg !143

else80:                                           ; preds = %else71
  %content83 = load i64, ptr %content, align 8, !dbg !143, !tbaa !5
  %call84 = call i64 @match_keyword_at(i64 %content83, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !143
  %eq85 = icmp eq i64 %call84, 1, !dbg !143
  %eq.i6486 = zext i1 %eq85 to i64, !dbg !143
  %cond87 = trunc i64 %eq.i6486 to i1, !dbg !143
  br i1 %cond87, label %then88, label %else89, !dbg !143

merge81:                                          ; preds = %merge90, %then79
  %ifval111 = phi i64 [ %add82, %then79 ], [ %ifval110, %merge90 ], !dbg !133
  br label %merge72, !dbg !133

then88:                                           ; preds = %else80
  %add91 = add i64 %call, 6, !dbg !144
  store i64 %add91, ptr %name_pos, align 8, !dbg !144, !tbaa !5
  br label %merge90, !dbg !144

else89:                                           ; preds = %else80
  %content92 = load i64, ptr %content, align 8, !dbg !144, !tbaa !5
  %call93 = call i64 @match_keyword_at(i64 %content92, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !144
  %eq94 = icmp eq i64 %call93, 1, !dbg !144
  %eq.i6495 = zext i1 %eq94 to i64, !dbg !144
  %cond96 = trunc i64 %eq.i6495 to i1, !dbg !144
  br i1 %cond96, label %then97, label %else98, !dbg !144

merge90:                                          ; preds = %merge99, %then88
  %ifval110 = phi i64 [ %add91, %then88 ], [ %ifval, %merge99 ], !dbg !133
  br label %merge81, !dbg !133

then97:                                           ; preds = %else89
  %add100 = add i64 %call, 6, !dbg !145
  store i64 %add100, ptr %name_pos, align 8, !dbg !145, !tbaa !5
  br label %merge99, !dbg !145

else98:                                           ; preds = %else89
  %content101 = load i64, ptr %content, align 8, !dbg !145, !tbaa !5
  %call102 = call i64 @match_keyword_at(i64 %content101, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !145
  %eq103 = icmp eq i64 %call102, 1, !dbg !145
  %eq.i64104 = zext i1 %eq103 to i64, !dbg !145
  %cond105 = trunc i64 %eq.i64104 to i1, !dbg !145
  br i1 %cond105, label %then106, label %else107, !dbg !145

merge99:                                          ; preds = %merge108, %then97
  %ifval = phi i64 [ %add100, %then97 ], [ %add109, %merge108 ], !dbg !133
  br label %merge90, !dbg !133

then106:                                          ; preds = %else98
  %add109 = add i64 %call, 4, !dbg !146
  store i64 %add109, ptr %name_pos, align 8, !dbg !146, !tbaa !5
  br label %merge108, !dbg !146

else107:                                          ; preds = %else98
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), !dbg !133

merge108:                                         ; preds = %then106
  br label %merge99, !dbg !133

then127:                                          ; preds = %merge10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), !dbg !147

else128:                                          ; preds = %merge10
  br label %merge129, !dbg !147

merge129:                                         ; preds = %else128
  %target130 = load i64, ptr %target, align 8, !dbg !147, !tbaa !5
  %call131 = call i64 @str_eq(i64 %call122, i64 %target130), !dbg !147
  %eq132 = icmp eq i64 %call131, 1, !dbg !147
  %eq.i64133 = zext i1 %eq132 to i64, !dbg !147
  %cond134 = trunc i64 %eq.i64133 to i1, !dbg !147
  br i1 %cond134, label %then135, label %else136, !dbg !147

then135:                                          ; preds = %merge129
  %name_pos138 = load i64, ptr %name_pos, align 8, !dbg !148, !tbaa !5
  %line_start139 = load i64, ptr %line_start, align 8, !dbg !148, !tbaa !5
  %sub = sub i64 %name_pos138, %line_start139, !dbg !148
  %col = alloca i64, align 8, !dbg !148
  store i64 %sub, ptr %col, align 8, !dbg !148
    #dbg_declare(ptr %col, !126, !DIExpression(), !149)
  %uri140 = load i64, ptr %uri, align 8, !dbg !150, !tbaa !5
  %line_num141 = load i64, ptr %line_num, align 8, !dbg !150, !tbaa !5
  %call142 = call i64 @len(i64 %call122), !dbg !150
  %call143 = call i64 @format_location(i64 %uri140, i64 %line_num141, i64 %sub, i64 %call142), !dbg !150
  ret i64 %call143, !dbg !150

else136:                                          ; preds = %merge129
  br label %merge137, !dbg !150

merge137:                                         ; preds = %else136
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), !dbg !151
}

define i64 @scan_and_find(i64 %0, i64 %1, i64 %2) !dbg !152 {
entry:
  %content = alloca i64, align 8, !dbg !151
  store i64 %0, ptr %content, align 8, !dbg !151
  %uri = alloca i64, align 8, !dbg !151
  store i64 %1, ptr %uri, align 8, !dbg !151
  %target = alloca i64, align 8, !dbg !151
  store i64 %2, ptr %target, align 8, !dbg !151
  %content1 = load i64, ptr %content, align 8, !dbg !160, !tbaa !5
  %call = call i64 @len(i64 %content1), !dbg !160
  %total = alloca i64, align 8, !dbg !160
  store i64 %call, ptr %total, align 8, !dbg !160
    #dbg_declare(ptr %total, !154, !DIExpression(), !161)
  %eq = icmp eq i64 %call, 0, !dbg !160
  %eq.i64 = zext i1 %eq to i64, !dbg !160
  %cond = trunc i64 %eq.i64 to i1, !dbg !160
  br i1 %cond, label %then, label %else, !dbg !160

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), !dbg !162

else:                                             ; preds = %entry
  br label %merge, !dbg !162

merge:                                            ; preds = %else
  %content2 = load i64, ptr %content, align 8, !dbg !163, !tbaa !5
  %uri3 = load i64, ptr %uri, align 8, !dbg !163, !tbaa !5
  %target4 = load i64, ptr %target, align 8, !dbg !163, !tbaa !5
  %call5 = call i64 @try_line_match(i64 %content2, i64 0, i64 0, i64 %uri3, i64 %target4), !dbg !163
  %r0 = alloca i64, align 8, !dbg !163
  store i64 %call5, ptr %r0, align 8, !dbg !163
    #dbg_declare(ptr %r0, !155, !DIExpression(), !164)
  %call6 = call i64 @len(i64 %call5), !dbg !163
  %gt = icmp sgt i64 %call6, 0, !dbg !163
  %gt.i64 = zext i1 %gt to i64, !dbg !163
  %cond7 = trunc i64 %gt.i64 to i1, !dbg !163
  br i1 %cond7, label %then8, label %else9, !dbg !163

then8:                                            ; preds = %merge
  ret i64 %call5, !dbg !165

else9:                                            ; preds = %merge
  br label %merge10, !dbg !165

merge10:                                          ; preds = %else9
  %pos = alloca i64, align 8, !dbg !166
  store i64 0, ptr %pos, align 8, !dbg !166, !tbaa !5
    #dbg_declare(ptr %pos, !156, !DIExpression(), !167)
  %line_num = alloca i64, align 8, !dbg !168
  store i64 0, ptr %line_num, align 8, !dbg !168, !tbaa !5
    #dbg_declare(ptr %line_num, !157, !DIExpression(), !169)
  br label %while.cond, !dbg !170

while.cond:                                       ; preds = %merge21, %merge10
  %pos11 = load i64, ptr %pos, align 8, !dbg !170, !tbaa !5
  %lt = icmp slt i64 %pos11, %call, !dbg !170
  %lt.i64 = zext i1 %lt to i64, !dbg !170
  %cond12 = trunc i64 %lt.i64 to i1, !dbg !170
  br i1 %cond12, label %while.body, label %while.end, !dbg !170

while.body:                                       ; preds = %while.cond
  %content13 = load i64, ptr %content, align 8, !dbg !170, !tbaa !5
  %pos14 = load i64, ptr %pos, align 8, !dbg !170, !tbaa !5
  %call15 = call i64 @byte_at(i64 %content13, i64 %pos14), !dbg !170
  %eq16 = icmp eq i64 %call15, 10, !dbg !170
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !170
  %cond18 = trunc i64 %eq.i6417 to i1, !dbg !170
  br i1 %cond18, label %then19, label %else20, !dbg !170

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), !dbg !171

then19:                                           ; preds = %while.body
  %line_num22 = load i64, ptr %line_num, align 8, !dbg !172, !tbaa !5
  %add = add i64 %line_num22, 1, !dbg !172
  store i64 %add, ptr %line_num, align 8, !dbg !172, !tbaa !5
  %pos23 = load i64, ptr %pos, align 8, !dbg !173, !tbaa !5
  %add24 = add i64 %pos23, 1, !dbg !173
  %next = alloca i64, align 8, !dbg !173
  store i64 %add24, ptr %next, align 8, !dbg !173
    #dbg_declare(ptr %next, !158, !DIExpression(), !174)
  %lt25 = icmp slt i64 %add24, %call, !dbg !173
  %lt.i6426 = zext i1 %lt25 to i64, !dbg !173
  %cond27 = trunc i64 %lt.i6426 to i1, !dbg !173
  br i1 %cond27, label %then28, label %else29, !dbg !173

else20:                                           ; preds = %while.body
  br label %merge21, !dbg !175

merge21:                                          ; preds = %else20, %merge30
  %ifval43 = phi i64 [ %ifval, %merge30 ], [ 0, %else20 ], !dbg !175
  %pos44 = load i64, ptr %pos, align 8, !dbg !176, !tbaa !5
  %add45 = add i64 %pos44, 1, !dbg !176
  store i64 %add45, ptr %pos, align 8, !dbg !176, !tbaa !5
  br label %while.cond, !dbg !176

then28:                                           ; preds = %then19
  %content31 = load i64, ptr %content, align 8, !dbg !177, !tbaa !5
  %line_num32 = load i64, ptr %line_num, align 8, !dbg !177, !tbaa !5
  %uri33 = load i64, ptr %uri, align 8, !dbg !177, !tbaa !5
  %target34 = load i64, ptr %target, align 8, !dbg !177, !tbaa !5
  %call35 = call i64 @try_line_match(i64 %content31, i64 %add24, i64 %line_num32, i64 %uri33, i64 %target34), !dbg !177
  %r = alloca i64, align 8, !dbg !177
  store i64 %call35, ptr %r, align 8, !dbg !177
    #dbg_declare(ptr %r, !159, !DIExpression(), !178)
  %call36 = call i64 @len(i64 %call35), !dbg !177
  %gt37 = icmp sgt i64 %call36, 0, !dbg !177
  %gt.i6438 = zext i1 %gt37 to i64, !dbg !177
  %cond39 = trunc i64 %gt.i6438 to i1, !dbg !177
  br i1 %cond39, label %then40, label %else41, !dbg !177

else29:                                           ; preds = %then19
  br label %merge30, !dbg !175

merge30:                                          ; preds = %else29, %merge42
  %ifval = phi i64 [ 0, %merge42 ], [ 0, %else29 ], !dbg !175
  br label %merge21, !dbg !175

then40:                                           ; preds = %then28
  ret i64 %call35, !dbg !175

else41:                                           ; preds = %then28
  br label %merge42, !dbg !175

merge42:                                          ; preds = %else41
  br label %merge30, !dbg !175
}

define internal i64 @is_def_line(i64 %0, i64 %1) !dbg !179 {
entry:
  %content = alloca i64, align 8, !dbg !171
  store i64 %0, ptr %content, align 8, !dbg !171
  %line_start = alloca i64, align 8, !dbg !171
  store i64 %1, ptr %line_start, align 8, !dbg !171
  %content1 = load i64, ptr %content, align 8, !dbg !182, !tbaa !5
  %line_start2 = load i64, ptr %line_start, align 8, !dbg !182, !tbaa !5
  %call = call i64 @skip_whitespace(i64 %content1, i64 %line_start2), !dbg !182
  %ws = alloca i64, align 8, !dbg !182
  store i64 %call, ptr %ws, align 8, !dbg !182
    #dbg_declare(ptr %ws, !181, !DIExpression(), !183)
  %content3 = load i64, ptr %content, align 8, !dbg !182, !tbaa !5
  %call4 = call i64 @len(i64 %content3), !dbg !182
  %ge = icmp sge i64 %call, %call4, !dbg !182
  %ge.i64 = zext i1 %ge to i64, !dbg !182
  %cond = trunc i64 %ge.i64 to i1, !dbg !182
  br i1 %cond, label %then, label %else, !dbg !182

then:                                             ; preds = %entry
  ret i64 0, !dbg !184

else:                                             ; preds = %entry
  br label %merge, !dbg !184

merge:                                            ; preds = %else
  %content5 = load i64, ptr %content, align 8, !dbg !184, !tbaa !5
  %call6 = call i64 @match_keyword_at(i64 %content5, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !184
  %eq = icmp eq i64 %call6, 1, !dbg !184
  %eq.i64 = zext i1 %eq to i64, !dbg !184
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !184
  br i1 %cond7, label %then8, label %else9, !dbg !184

then8:                                            ; preds = %merge
  ret i64 1, !dbg !185

else9:                                            ; preds = %merge
  br label %merge10, !dbg !185

merge10:                                          ; preds = %else9
  %content11 = load i64, ptr %content, align 8, !dbg !185, !tbaa !5
  %call12 = call i64 @match_keyword_at(i64 %content11, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !185
  %eq13 = icmp eq i64 %call12, 1, !dbg !185
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !185
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !185
  br i1 %cond15, label %then16, label %else17, !dbg !185

then16:                                           ; preds = %merge10
  ret i64 1, !dbg !186

else17:                                           ; preds = %merge10
  br label %merge18, !dbg !186

merge18:                                          ; preds = %else17
  %content19 = load i64, ptr %content, align 8, !dbg !186, !tbaa !5
  %call20 = call i64 @match_keyword_at(i64 %content19, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !186
  %eq21 = icmp eq i64 %call20, 1, !dbg !186
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !186
  %cond23 = trunc i64 %eq.i6422 to i1, !dbg !186
  br i1 %cond23, label %then24, label %else25, !dbg !186

then24:                                           ; preds = %merge18
  ret i64 1, !dbg !187

else25:                                           ; preds = %merge18
  br label %merge26, !dbg !187

merge26:                                          ; preds = %else25
  %content27 = load i64, ptr %content, align 8, !dbg !187, !tbaa !5
  %call28 = call i64 @match_keyword_at(i64 %content27, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !187
  %eq29 = icmp eq i64 %call28, 1, !dbg !187
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !187
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !187
  br i1 %cond31, label %then32, label %else33, !dbg !187

then32:                                           ; preds = %merge26
  ret i64 1, !dbg !188

else33:                                           ; preds = %merge26
  br label %merge34, !dbg !188

merge34:                                          ; preds = %else33
  %content35 = load i64, ptr %content, align 8, !dbg !188, !tbaa !5
  %call36 = call i64 @match_keyword_at(i64 %content35, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !188
  %eq37 = icmp eq i64 %call36, 1, !dbg !188
  %eq.i6438 = zext i1 %eq37 to i64, !dbg !188
  %cond39 = trunc i64 %eq.i6438 to i1, !dbg !188
  br i1 %cond39, label %then40, label %else41, !dbg !188

then40:                                           ; preds = %merge34
  ret i64 1, !dbg !189

else41:                                           ; preds = %merge34
  br label %merge42, !dbg !189

merge42:                                          ; preds = %else41
  %content43 = load i64, ptr %content, align 8, !dbg !189, !tbaa !5
  %call44 = call i64 @match_keyword_at(i64 %content43, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !189
  %eq45 = icmp eq i64 %call44, 1, !dbg !189
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !189
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !189
  br i1 %cond47, label %then48, label %else49, !dbg !189

then48:                                           ; preds = %merge42
  ret i64 1, !dbg !190

else49:                                           ; preds = %merge42
  br label %merge50, !dbg !190

merge50:                                          ; preds = %else49
  %content51 = load i64, ptr %content, align 8, !dbg !190, !tbaa !5
  %call52 = call i64 @match_keyword_at(i64 %content51, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !190
  %eq53 = icmp eq i64 %call52, 1, !dbg !190
  %eq.i6454 = zext i1 %eq53 to i64, !dbg !190
  %cond55 = trunc i64 %eq.i6454 to i1, !dbg !190
  br i1 %cond55, label %then56, label %else57, !dbg !190

then56:                                           ; preds = %merge50
  ret i64 1, !dbg !191

else57:                                           ; preds = %merge50
  br label %merge58, !dbg !191

merge58:                                          ; preds = %else57
  %content59 = load i64, ptr %content, align 8, !dbg !191, !tbaa !5
  %call60 = call i64 @match_keyword_at(i64 %content59, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !191
  %eq61 = icmp eq i64 %call60, 1, !dbg !191
  %eq.i6462 = zext i1 %eq61 to i64, !dbg !191
  %cond63 = trunc i64 %eq.i6462 to i1, !dbg !191
  br i1 %cond63, label %then64, label %else65, !dbg !191

then64:                                           ; preds = %merge58
  ret i64 1, !dbg !192

else65:                                           ; preds = %merge58
  br label %merge66, !dbg !192

merge66:                                          ; preds = %else65
  %content67 = load i64, ptr %content, align 8, !dbg !192, !tbaa !5
  %call68 = call i64 @match_keyword_at(i64 %content67, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !192
  %eq69 = icmp eq i64 %call68, 1, !dbg !192
  %eq.i6470 = zext i1 %eq69 to i64, !dbg !192
  %cond71 = trunc i64 %eq.i6470 to i1, !dbg !192
  br i1 %cond71, label %then72, label %else73, !dbg !192

then72:                                           ; preds = %merge66
  ret i64 1, !dbg !193

else73:                                           ; preds = %merge66
  br label %merge74, !dbg !193

merge74:                                          ; preds = %else73
  %content75 = load i64, ptr %content, align 8, !dbg !193, !tbaa !5
  %call76 = call i64 @match_keyword_at(i64 %content75, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !193
  %eq77 = icmp eq i64 %call76, 1, !dbg !193
  %eq.i6478 = zext i1 %eq77 to i64, !dbg !193
  %cond79 = trunc i64 %eq.i6478 to i1, !dbg !193
  br i1 %cond79, label %then80, label %else81, !dbg !193

then80:                                           ; preds = %merge74
  ret i64 1, !dbg !194

else81:                                           ; preds = %merge74
  br label %merge82, !dbg !194

merge82:                                          ; preds = %else81
  %content83 = load i64, ptr %content, align 8, !dbg !194, !tbaa !5
  %call84 = call i64 @match_keyword_at(i64 %content83, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !194
  %eq85 = icmp eq i64 %call84, 1, !dbg !194
  %eq.i6486 = zext i1 %eq85 to i64, !dbg !194
  %cond87 = trunc i64 %eq.i6486 to i1, !dbg !194
  br i1 %cond87, label %then88, label %else89, !dbg !194

then88:                                           ; preds = %merge82
  ret i64 1, !dbg !195

else89:                                           ; preds = %merge82
  br label %merge90, !dbg !195

merge90:                                          ; preds = %else89
  %content91 = load i64, ptr %content, align 8, !dbg !195, !tbaa !5
  %call92 = call i64 @match_keyword_at(i64 %content91, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !195
  %eq93 = icmp eq i64 %call92, 1, !dbg !195
  %eq.i6494 = zext i1 %eq93 to i64, !dbg !195
  %cond95 = trunc i64 %eq.i6494 to i1, !dbg !195
  br i1 %cond95, label %then96, label %else97, !dbg !195

then96:                                           ; preds = %merge90
  ret i64 1, !dbg !196

else97:                                           ; preds = %merge90
  br label %merge98, !dbg !196

merge98:                                          ; preds = %else97
  ret i64 0, !dbg !197
}

define i64 @scan_count(i64 %0) !dbg !198 {
entry:
  %content = alloca i64, align 8, !dbg !197
  store i64 %0, ptr %content, align 8, !dbg !197
  %content1 = load i64, ptr %content, align 8, !dbg !204, !tbaa !5
  %call = call i64 @len(i64 %content1), !dbg !204
  %total = alloca i64, align 8, !dbg !204
  store i64 %call, ptr %total, align 8, !dbg !204
    #dbg_declare(ptr %total, !200, !DIExpression(), !205)
  %eq = icmp eq i64 %call, 0, !dbg !204
  %eq.i64 = zext i1 %eq to i64, !dbg !204
  %cond = trunc i64 %eq.i64 to i1, !dbg !204
  br i1 %cond, label %then, label %else, !dbg !204

then:                                             ; preds = %entry
  ret i64 0, !dbg !206

else:                                             ; preds = %entry
  br label %merge, !dbg !206

merge:                                            ; preds = %else
  %count = alloca i64, align 8, !dbg !207
  store i64 0, ptr %count, align 8, !dbg !207, !tbaa !5
    #dbg_declare(ptr %count, !201, !DIExpression(), !208)
  %pos = alloca i64, align 8, !dbg !209
  store i64 0, ptr %pos, align 8, !dbg !209, !tbaa !5
    #dbg_declare(ptr %pos, !202, !DIExpression(), !210)
  %content2 = load i64, ptr %content, align 8, !dbg !209, !tbaa !5
  %call3 = call i64 @is_def_line(i64 %content2, i64 0), !dbg !209
  %eq4 = icmp eq i64 %call3, 1, !dbg !209
  %eq.i645 = zext i1 %eq4 to i64, !dbg !209
  %cond6 = trunc i64 %eq.i645 to i1, !dbg !209
  br i1 %cond6, label %then7, label %else8, !dbg !209

then7:                                            ; preds = %merge
  %count10 = load i64, ptr %count, align 8, !dbg !211, !tbaa !5
  %add = add i64 %count10, 1, !dbg !211
  store i64 %add, ptr %count, align 8, !dbg !211, !tbaa !5
  br label %merge9, !dbg !211

else8:                                            ; preds = %merge
  br label %merge9, !dbg !211

merge9:                                           ; preds = %else8, %then7
  %ifval = phi i64 [ %add, %then7 ], [ 0, %else8 ], !dbg !211
  br label %while.cond, !dbg !212

while.cond:                                       ; preds = %merge21, %merge9
  %pos11 = load i64, ptr %pos, align 8, !dbg !212, !tbaa !5
  %lt = icmp slt i64 %pos11, %call, !dbg !212
  %lt.i64 = zext i1 %lt to i64, !dbg !212
  %cond12 = trunc i64 %lt.i64 to i1, !dbg !212
  br i1 %cond12, label %while.body, label %while.end, !dbg !212

while.body:                                       ; preds = %while.cond
  %content13 = load i64, ptr %content, align 8, !dbg !212, !tbaa !5
  %pos14 = load i64, ptr %pos, align 8, !dbg !212, !tbaa !5
  %call15 = call i64 @byte_at(i64 %content13, i64 %pos14), !dbg !212
  %eq16 = icmp eq i64 %call15, 10, !dbg !212
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !212
  %cond18 = trunc i64 %eq.i6417 to i1, !dbg !212
  br i1 %cond18, label %then19, label %else20, !dbg !212

while.end:                                        ; preds = %while.cond
  %count45 = load i64, ptr %count, align 8, !dbg !213, !tbaa !5
  ret i64 %count45, !dbg !213

then19:                                           ; preds = %while.body
  %pos22 = load i64, ptr %pos, align 8, !dbg !214, !tbaa !5
  %add23 = add i64 %pos22, 1, !dbg !214
  %next = alloca i64, align 8, !dbg !214
  store i64 %add23, ptr %next, align 8, !dbg !214
    #dbg_declare(ptr %next, !203, !DIExpression(), !215)
  %lt24 = icmp slt i64 %add23, %call, !dbg !214
  %lt.i6425 = zext i1 %lt24 to i64, !dbg !214
  %cond26 = trunc i64 %lt.i6425 to i1, !dbg !214
  br i1 %cond26, label %then27, label %else28, !dbg !214

else20:                                           ; preds = %while.body
  br label %merge21, !dbg !216

merge21:                                          ; preds = %else20, %merge29
  %ifval42 = phi i64 [ %ifval41, %merge29 ], [ 0, %else20 ], !dbg !216
  %pos43 = load i64, ptr %pos, align 8, !dbg !217, !tbaa !5
  %add44 = add i64 %pos43, 1, !dbg !217
  store i64 %add44, ptr %pos, align 8, !dbg !217, !tbaa !5
  br label %while.cond, !dbg !217

then27:                                           ; preds = %then19
  %content30 = load i64, ptr %content, align 8, !dbg !214, !tbaa !5
  %call31 = call i64 @is_def_line(i64 %content30, i64 %add23), !dbg !214
  %eq32 = icmp eq i64 %call31, 1, !dbg !214
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !214
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !214
  br i1 %cond34, label %then35, label %else36, !dbg !214

else28:                                           ; preds = %then19
  br label %merge29, !dbg !216

merge29:                                          ; preds = %else28, %merge37
  %ifval41 = phi i64 [ %ifval40, %merge37 ], [ 0, %else28 ], !dbg !216
  br label %merge21, !dbg !216

then35:                                           ; preds = %then27
  %count38 = load i64, ptr %count, align 8, !dbg !216, !tbaa !5
  %add39 = add i64 %count38, 1, !dbg !216
  store i64 %add39, ptr %count, align 8, !dbg !216, !tbaa !5
  br label %merge37, !dbg !216

else36:                                           ; preds = %then27
  br label %merge37, !dbg !216

merge37:                                          ; preds = %else36, %then35
  %ifval40 = phi i64 [ %add39, %then35 ], [ 0, %else36 ], !dbg !216
  br label %merge29, !dbg !216
}

define i64 @find_word_at(i64 %0, i64 %1, i64 %2) !dbg !218 {
entry:
  %content = alloca i64, align 8, !dbg !213
  store i64 %0, ptr %content, align 8, !dbg !213
  %line = alloca i64, align 8, !dbg !213
  store i64 %1, ptr %line, align 8, !dbg !213
  %col = alloca i64, align 8, !dbg !213
  store i64 %2, ptr %col, align 8, !dbg !213
  %content1 = load i64, ptr %content, align 8, !dbg !227, !tbaa !5
  %call = call i64 @len(i64 %content1), !dbg !227
  %total = alloca i64, align 8, !dbg !227
  store i64 %call, ptr %total, align 8, !dbg !227
    #dbg_declare(ptr %total, !220, !DIExpression(), !228)
  %pos = alloca i64, align 8, !dbg !229
  store i64 0, ptr %pos, align 8, !dbg !229, !tbaa !5
    #dbg_declare(ptr %pos, !221, !DIExpression(), !230)
  %cur_line = alloca i64, align 8, !dbg !231
  store i64 0, ptr %cur_line, align 8, !dbg !231, !tbaa !5
    #dbg_declare(ptr %cur_line, !222, !DIExpression(), !232)
  br label %while.cond, !dbg !233

while.cond:                                       ; preds = %merge12, %entry
  %cur_line2 = load i64, ptr %cur_line, align 8, !dbg !233, !tbaa !5
  %line3 = load i64, ptr %line, align 8, !dbg !233, !tbaa !5
  %lt = icmp slt i64 %cur_line2, %line3, !dbg !233
  %lt.i64 = zext i1 %lt to i64, !dbg !233
  %cond = trunc i64 %lt.i64 to i1, !dbg !233
  br i1 %cond, label %while.body, label %while.end, !dbg !233

while.body:                                       ; preds = %while.cond
  %pos4 = load i64, ptr %pos, align 8, !dbg !233, !tbaa !5
  %ge = icmp sge i64 %pos4, %call, !dbg !233
  %ge.i64 = zext i1 %ge to i64, !dbg !233
  %cond5 = trunc i64 %ge.i64 to i1, !dbg !233
  br i1 %cond5, label %then, label %else, !dbg !233

while.end:                                        ; preds = %while.cond
  %pos16 = load i64, ptr %pos, align 8, !dbg !234, !tbaa !5
  %line_start = alloca i64, align 8, !dbg !234
  store i64 %pos16, ptr %line_start, align 8, !dbg !234
    #dbg_declare(ptr %line_start, !223, !DIExpression(), !235)
  %col17 = load i64, ptr %col, align 8, !dbg !236, !tbaa !5
  %add18 = add i64 %pos16, %col17, !dbg !236
  %target_pos = alloca i64, align 8, !dbg !236
  store i64 %add18, ptr %target_pos, align 8, !dbg !236
    #dbg_declare(ptr %target_pos, !224, !DIExpression(), !237)
  %ge19 = icmp sge i64 %add18, %call, !dbg !236
  %ge.i6420 = zext i1 %ge19 to i64, !dbg !236
  %cond21 = trunc i64 %ge.i6420 to i1, !dbg !236
  br i1 %cond21, label %then22, label %else23, !dbg !236

then:                                             ; preds = %while.body
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), !dbg !238

else:                                             ; preds = %while.body
  br label %merge, !dbg !238

merge:                                            ; preds = %else
  %content6 = load i64, ptr %content, align 8, !dbg !238, !tbaa !5
  %pos7 = load i64, ptr %pos, align 8, !dbg !238, !tbaa !5
  %call8 = call i64 @byte_at(i64 %content6, i64 %pos7), !dbg !238
  %eq = icmp eq i64 %call8, 10, !dbg !238
  %eq.i64 = zext i1 %eq to i64, !dbg !238
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !238
  br i1 %cond9, label %then10, label %else11, !dbg !238

then10:                                           ; preds = %merge
  %cur_line13 = load i64, ptr %cur_line, align 8, !dbg !239, !tbaa !5
  %add = add i64 %cur_line13, 1, !dbg !239
  store i64 %add, ptr %cur_line, align 8, !dbg !239, !tbaa !5
  br label %merge12, !dbg !239

else11:                                           ; preds = %merge
  br label %merge12, !dbg !239

merge12:                                          ; preds = %else11, %then10
  %ifval = phi i64 [ %add, %then10 ], [ 0, %else11 ], !dbg !239
  %pos14 = load i64, ptr %pos, align 8, !dbg !240, !tbaa !5
  %add15 = add i64 %pos14, 1, !dbg !240
  store i64 %add15, ptr %pos, align 8, !dbg !240, !tbaa !5
  br label %while.cond, !dbg !240

then22:                                           ; preds = %while.end
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), !dbg !241

else23:                                           ; preds = %while.end
  br label %merge24, !dbg !241

merge24:                                          ; preds = %else23
  %content25 = load i64, ptr %content, align 8, !dbg !241, !tbaa !5
  %call26 = call i64 @byte_at(i64 %content25, i64 %add18), !dbg !241
  %call27 = call i64 @is_alnum(i64 %call26), !dbg !241
  %eq28 = icmp eq i64 %call27, 0, !dbg !241
  %eq.i6429 = zext i1 %eq28 to i64, !dbg !241
  %cond30 = trunc i64 %eq.i6429 to i1, !dbg !241
  br i1 %cond30, label %then31, label %else32, !dbg !241

then31:                                           ; preds = %merge24
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), !dbg !242

else32:                                           ; preds = %merge24
  br label %merge33, !dbg !242

merge33:                                          ; preds = %else32
  %content34 = load i64, ptr %content, align 8, !dbg !243, !tbaa !5
  %call35 = call i64 @find_word_start_pos(i64 %content34, i64 %add18, i64 %pos16), !dbg !243
  %ws = alloca i64, align 8, !dbg !243
  store i64 %call35, ptr %ws, align 8, !dbg !243
    #dbg_declare(ptr %ws, !225, !DIExpression(), !244)
  %content36 = load i64, ptr %content, align 8, !dbg !245, !tbaa !5
  %call37 = call i64 @find_word_end_pos(i64 %content36, i64 %add18), !dbg !245
  %we = alloca i64, align 8, !dbg !245
  store i64 %call37, ptr %we, align 8, !dbg !245
    #dbg_declare(ptr %we, !226, !DIExpression(), !246)
  %content38 = load i64, ptr %content, align 8, !dbg !245, !tbaa !5
  %call39 = call i64 @byte_at(i64 %content38, i64 %call35), !dbg !245
  %call40 = call i64 @is_alpha(i64 %call39), !dbg !245
  %eq41 = icmp eq i64 %call40, 0, !dbg !245
  %eq.i6442 = zext i1 %eq41 to i64, !dbg !245
  %cond43 = trunc i64 %eq.i6442 to i1, !dbg !245
  br i1 %cond43, label %then44, label %else45, !dbg !245

then44:                                           ; preds = %merge33
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), !dbg !247

else45:                                           ; preds = %merge33
  br label %merge46, !dbg !247

merge46:                                          ; preds = %else45
  %content47 = load i64, ptr %content, align 8, !dbg !248, !tbaa !5
  %call48 = call i64 @slice(i64 %content47, i64 %call35, i64 %call37), !dbg !248
  ret i64 %call48, !dbg !248
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/lsp/symbols.vl", directory: ".")
!2 = distinct !DISubprogram(name: "is_alpha", linkageName: "is_alpha", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 26, column: 33, scope: !2)
!10 = !DILocation(line: 27, column: 34, scope: !2)
!11 = !DILocation(line: 28, column: 19, scope: !2)
!12 = !DILocation(line: 29, column: 5, scope: !2)
!13 = distinct !DISubprogram(name: "is_alnum", linkageName: "is_alnum", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!14 = !DILocation(line: 33, column: 28, scope: !13)
!15 = !DILocation(line: 34, column: 33, scope: !13)
!16 = !DILocation(line: 35, column: 5, scope: !13)
!17 = distinct !DISubprogram(name: "match_keyword_at", linkageName: "match_keyword_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !18)
!18 = !{!19, !21}
!19 = !DILocalVariable(name: "kw_len", scope: !17, file: !1, line: 39, type: !20)
!20 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!21 = !DILocalVariable(name: "i", scope: !17, file: !1, line: 41, type: !20)
!22 = !DILocation(line: 39, column: 5, scope: !17)
!23 = !DILocation(line: 39, scope: !17)
!24 = !DILocation(line: 40, column: 39, scope: !17)
!25 = !DILocation(line: 41, column: 5, scope: !17)
!26 = !DILocation(line: 41, scope: !17)
!27 = !DILocation(line: 42, column: 5, scope: !17)
!28 = !DILocation(line: 49, column: 5, scope: !17)
!29 = !DILocation(line: 44, column: 15, scope: !17)
!30 = !DILocation(line: 46, column: 13, scope: !17)
!31 = distinct !DISubprogram(name: "extract_ident", linkageName: "extract_ident", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !32)
!32 = !{!33, !34}
!33 = !DILocalVariable(name: "total", scope: !31, file: !1, line: 53, type: !20)
!34 = !DILocalVariable(name: "end_pos", scope: !31, file: !1, line: 56, type: !20)
!35 = !DILocation(line: 53, column: 5, scope: !31)
!36 = !DILocation(line: 53, scope: !31)
!37 = !DILocation(line: 54, column: 23, scope: !31)
!38 = !DILocation(line: 55, column: 47, scope: !31)
!39 = !DILocation(line: 56, column: 5, scope: !31)
!40 = !DILocation(line: 56, scope: !31)
!41 = !DILocation(line: 57, column: 5, scope: !31)
!42 = !DILocation(line: 64, column: 5, scope: !31)
!43 = !DILocation(line: 59, column: 21, scope: !31)
!44 = !DILocation(line: 61, column: 13, scope: !31)
!45 = distinct !DISubprogram(name: "skip_whitespace", linkageName: "skip_whitespace", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !46)
!46 = !{!47, !48, !49}
!47 = !DILocalVariable(name: "p", scope: !45, file: !1, line: 68, type: !20)
!48 = !DILocalVariable(name: "total", scope: !45, file: !1, line: 69, type: !20)
!49 = !DILocalVariable(name: "ch", scope: !45, file: !1, line: 71, type: !20)
!50 = !DILocation(line: 68, column: 5, scope: !45)
!51 = !DILocation(line: 68, scope: !45)
!52 = !DILocation(line: 69, column: 5, scope: !45)
!53 = !DILocation(line: 69, scope: !45)
!54 = !DILocation(line: 70, column: 5, scope: !45)
!55 = !DILocation(line: 71, column: 9, scope: !45)
!56 = !DILocation(line: 71, scope: !45)
!57 = !DILocation(line: 82, column: 5, scope: !45)
!58 = !DILocation(line: 73, column: 15, scope: !45)
!59 = !DILocation(line: 78, column: 17, scope: !45)
!60 = !DILocation(line: 76, column: 19, scope: !45)
!61 = distinct !DISubprogram(name: "find_word_start_pos", linkageName: "find_word_start_pos", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !62)
!62 = !{!63}
!63 = !DILocalVariable(name: "p", scope: !61, file: !1, line: 86, type: !20)
!64 = !DILocation(line: 86, column: 5, scope: !61)
!65 = !DILocation(line: 86, scope: !61)
!66 = !DILocation(line: 87, column: 5, scope: !61)
!67 = !DILocation(line: 94, column: 5, scope: !61)
!68 = !DILocation(line: 89, column: 15, scope: !61)
!69 = !DILocation(line: 91, column: 13, scope: !61)
!70 = distinct !DISubprogram(name: "find_word_end_pos", linkageName: "find_word_end_pos", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !71)
!71 = !{!72, !73}
!72 = !DILocalVariable(name: "p", scope: !70, file: !1, line: 98, type: !20)
!73 = !DILocalVariable(name: "total", scope: !70, file: !1, line: 99, type: !20)
!74 = !DILocation(line: 98, column: 5, scope: !70)
!75 = !DILocation(line: 98, scope: !70)
!76 = !DILocation(line: 99, column: 5, scope: !70)
!77 = !DILocation(line: 99, scope: !70)
!78 = !DILocation(line: 100, column: 5, scope: !70)
!79 = !DILocation(line: 107, column: 5, scope: !70)
!80 = !DILocation(line: 102, column: 15, scope: !70)
!81 = !DILocation(line: 104, column: 13, scope: !70)
!82 = distinct !DISubprogram(name: "format_location", linkageName: "format_location", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !83)
!83 = !{!84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95}
!84 = !DILocalVariable(name: "end_col", scope: !82, file: !1, line: 115, type: !20)
!85 = !DILocalVariable(name: "sl_kv", scope: !82, file: !1, line: 116, type: !20)
!86 = !DILocalVariable(name: "sc_kv", scope: !82, file: !1, line: 117, type: !20)
!87 = !DILocalVariable(name: "start_obj", scope: !82, file: !1, line: 118, type: !20)
!88 = !DILocalVariable(name: "el_kv", scope: !82, file: !1, line: 119, type: !20)
!89 = !DILocalVariable(name: "ec_kv", scope: !82, file: !1, line: 120, type: !20)
!90 = !DILocalVariable(name: "end_obj", scope: !82, file: !1, line: 121, type: !20)
!91 = !DILocalVariable(name: "rs_kv", scope: !82, file: !1, line: 122, type: !20)
!92 = !DILocalVariable(name: "re_kv", scope: !82, file: !1, line: 123, type: !20)
!93 = !DILocalVariable(name: "range_obj", scope: !82, file: !1, line: 124, type: !20)
!94 = !DILocalVariable(name: "uri_kv", scope: !82, file: !1, line: 125, type: !20)
!95 = !DILocalVariable(name: "range_kv", scope: !82, file: !1, line: 126, type: !20)
!96 = !DILocation(line: 115, column: 5, scope: !82)
!97 = !DILocation(line: 115, scope: !82)
!98 = !DILocation(line: 116, column: 5, scope: !82)
!99 = !DILocation(line: 116, scope: !82)
!100 = !DILocation(line: 117, column: 5, scope: !82)
!101 = !DILocation(line: 117, scope: !82)
!102 = !DILocation(line: 118, column: 5, scope: !82)
!103 = !DILocation(line: 118, scope: !82)
!104 = !DILocation(line: 119, column: 5, scope: !82)
!105 = !DILocation(line: 119, scope: !82)
!106 = !DILocation(line: 120, column: 5, scope: !82)
!107 = !DILocation(line: 120, scope: !82)
!108 = !DILocation(line: 121, column: 5, scope: !82)
!109 = !DILocation(line: 121, scope: !82)
!110 = !DILocation(line: 122, column: 5, scope: !82)
!111 = !DILocation(line: 122, scope: !82)
!112 = !DILocation(line: 123, column: 5, scope: !82)
!113 = !DILocation(line: 123, scope: !82)
!114 = !DILocation(line: 124, column: 5, scope: !82)
!115 = !DILocation(line: 124, scope: !82)
!116 = !DILocation(line: 125, column: 5, scope: !82)
!117 = !DILocation(line: 125, scope: !82)
!118 = !DILocation(line: 126, column: 5, scope: !82)
!119 = !DILocation(line: 126, scope: !82)
!120 = !DILocation(line: 127, column: 5, scope: !82)
!121 = distinct !DISubprogram(name: "try_line_match", linkageName: "try_line_match", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !122)
!122 = !{!123, !124, !125, !126}
!123 = !DILocalVariable(name: "ws", scope: !121, file: !1, line: 136, type: !20)
!124 = !DILocalVariable(name: "name_pos", scope: !121, file: !1, line: 139, type: !20)
!125 = !DILocalVariable(name: "nm", scope: !121, file: !1, line: 191, type: !20)
!126 = !DILocalVariable(name: "col", scope: !121, file: !1, line: 194, type: !20)
!127 = !DILocation(line: 136, column: 5, scope: !121)
!128 = !DILocation(line: 136, scope: !121)
!129 = !DILocation(line: 137, column: 30, scope: !121)
!130 = !DILocation(line: 139, column: 5, scope: !121)
!131 = !DILocation(line: 139, scope: !121)
!132 = !DILocation(line: 142, column: 18, scope: !121)
!133 = !DILocation(line: 177, column: 53, scope: !121)
!134 = !DILocation(line: 191, column: 5, scope: !121)
!135 = !DILocation(line: 191, scope: !121)
!136 = !DILocation(line: 145, column: 22, scope: !121)
!137 = !DILocation(line: 148, column: 26, scope: !121)
!138 = !DILocation(line: 151, column: 30, scope: !121)
!139 = !DILocation(line: 154, column: 34, scope: !121)
!140 = !DILocation(line: 157, column: 38, scope: !121)
!141 = !DILocation(line: 160, column: 42, scope: !121)
!142 = !DILocation(line: 163, column: 46, scope: !121)
!143 = !DILocation(line: 166, column: 50, scope: !121)
!144 = !DILocation(line: 169, column: 54, scope: !121)
!145 = !DILocation(line: 172, column: 58, scope: !121)
!146 = !DILocation(line: 175, column: 62, scope: !121)
!147 = !DILocation(line: 192, column: 24, scope: !121)
!148 = !DILocation(line: 194, column: 9, scope: !121)
!149 = !DILocation(line: 194, scope: !121)
!150 = !DILocation(line: 195, column: 9, scope: !121)
!151 = !DILocation(line: 197, column: 5, scope: !121)
!152 = distinct !DISubprogram(name: "scan_and_find", linkageName: "scan_and_find", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !153)
!153 = !{!154, !155, !156, !157, !158, !159}
!154 = !DILocalVariable(name: "total", scope: !152, file: !1, line: 208, type: !20)
!155 = !DILocalVariable(name: "r0", scope: !152, file: !1, line: 212, type: !20)
!156 = !DILocalVariable(name: "pos", scope: !152, file: !1, line: 216, type: !20)
!157 = !DILocalVariable(name: "line_num", scope: !152, file: !1, line: 217, type: !20)
!158 = !DILocalVariable(name: "next", scope: !152, file: !1, line: 221, type: !20)
!159 = !DILocalVariable(name: "r", scope: !152, file: !1, line: 223, type: !20)
!160 = !DILocation(line: 208, column: 5, scope: !152)
!161 = !DILocation(line: 208, scope: !152)
!162 = !DILocation(line: 209, column: 21, scope: !152)
!163 = !DILocation(line: 212, column: 5, scope: !152)
!164 = !DILocation(line: 212, scope: !152)
!165 = !DILocation(line: 213, column: 23, scope: !152)
!166 = !DILocation(line: 216, column: 5, scope: !152)
!167 = !DILocation(line: 216, scope: !152)
!168 = !DILocation(line: 217, column: 5, scope: !152)
!169 = !DILocation(line: 217, scope: !152)
!170 = !DILocation(line: 218, column: 5, scope: !152)
!171 = !DILocation(line: 229, column: 5, scope: !152)
!172 = !DILocation(line: 220, column: 22, scope: !152)
!173 = !DILocation(line: 221, column: 13, scope: !152)
!174 = !DILocation(line: 221, scope: !152)
!175 = !DILocation(line: 224, column: 34, scope: !152)
!176 = !DILocation(line: 227, column: 13, scope: !152)
!177 = !DILocation(line: 223, column: 17, scope: !152)
!178 = !DILocation(line: 223, scope: !152)
!179 = distinct !DISubprogram(name: "is_def_line", linkageName: "is_def_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !180)
!180 = !{!181}
!181 = !DILocalVariable(name: "ws", scope: !179, file: !1, line: 233, type: !20)
!182 = !DILocation(line: 233, column: 5, scope: !179)
!183 = !DILocation(line: 233, scope: !179)
!184 = !DILocation(line: 234, column: 30, scope: !179)
!185 = !DILocation(line: 235, column: 56, scope: !179)
!186 = !DILocation(line: 236, column: 60, scope: !179)
!187 = !DILocation(line: 237, column: 58, scope: !179)
!188 = !DILocation(line: 238, column: 59, scope: !179)
!189 = !DILocation(line: 239, column: 59, scope: !179)
!190 = !DILocation(line: 240, column: 57, scope: !179)
!191 = !DILocation(line: 241, column: 52, scope: !179)
!192 = !DILocation(line: 242, column: 56, scope: !179)
!193 = !DILocation(line: 243, column: 54, scope: !179)
!194 = !DILocation(line: 244, column: 55, scope: !179)
!195 = !DILocation(line: 245, column: 55, scope: !179)
!196 = !DILocation(line: 246, column: 53, scope: !179)
!197 = !DILocation(line: 247, column: 5, scope: !179)
!198 = distinct !DISubprogram(name: "scan_count", linkageName: "scan_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !199)
!199 = !{!200, !201, !202, !203}
!200 = !DILocalVariable(name: "total", scope: !198, file: !1, line: 252, type: !20)
!201 = !DILocalVariable(name: "count", scope: !198, file: !1, line: 254, type: !20)
!202 = !DILocalVariable(name: "pos", scope: !198, file: !1, line: 255, type: !20)
!203 = !DILocalVariable(name: "next", scope: !198, file: !1, line: 262, type: !20)
!204 = !DILocation(line: 252, column: 5, scope: !198)
!205 = !DILocation(line: 252, scope: !198)
!206 = !DILocation(line: 253, column: 21, scope: !198)
!207 = !DILocation(line: 254, column: 5, scope: !198)
!208 = !DILocation(line: 254, scope: !198)
!209 = !DILocation(line: 255, column: 5, scope: !198)
!210 = !DILocation(line: 255, scope: !198)
!211 = !DILocation(line: 258, column: 45, scope: !198)
!212 = !DILocation(line: 260, column: 5, scope: !198)
!213 = !DILocation(line: 269, column: 5, scope: !198)
!214 = !DILocation(line: 262, column: 13, scope: !198)
!215 = !DILocation(line: 262, scope: !198)
!216 = !DILocation(line: 264, column: 60, scope: !198)
!217 = !DILocation(line: 267, column: 13, scope: !198)
!218 = distinct !DISubprogram(name: "find_word_at", linkageName: "find_word_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !219)
!219 = !{!220, !221, !222, !223, !224, !225, !226}
!220 = !DILocalVariable(name: "total", scope: !218, file: !1, line: 275, type: !20)
!221 = !DILocalVariable(name: "pos", scope: !218, file: !1, line: 276, type: !20)
!222 = !DILocalVariable(name: "cur_line", scope: !218, file: !1, line: 277, type: !20)
!223 = !DILocalVariable(name: "line_start", scope: !218, file: !1, line: 288, type: !20)
!224 = !DILocalVariable(name: "target_pos", scope: !218, file: !1, line: 289, type: !20)
!225 = !DILocalVariable(name: "ws", scope: !218, file: !1, line: 293, type: !20)
!226 = !DILocalVariable(name: "we", scope: !218, file: !1, line: 294, type: !20)
!227 = !DILocation(line: 275, column: 5, scope: !218)
!228 = !DILocation(line: 275, scope: !218)
!229 = !DILocation(line: 276, column: 5, scope: !218)
!230 = !DILocation(line: 276, scope: !218)
!231 = !DILocation(line: 277, column: 5, scope: !218)
!232 = !DILocation(line: 277, scope: !218)
!233 = !DILocation(line: 280, column: 5, scope: !218)
!234 = !DILocation(line: 288, column: 5, scope: !218)
!235 = !DILocation(line: 288, scope: !218)
!236 = !DILocation(line: 289, column: 5, scope: !218)
!237 = !DILocation(line: 289, scope: !218)
!238 = !DILocation(line: 281, column: 27, scope: !218)
!239 = !DILocation(line: 283, column: 22, scope: !218)
!240 = !DILocation(line: 285, column: 13, scope: !218)
!241 = !DILocation(line: 290, column: 30, scope: !218)
!242 = !DILocation(line: 291, column: 54, scope: !218)
!243 = !DILocation(line: 293, column: 5, scope: !218)
!244 = !DILocation(line: 293, scope: !218)
!245 = !DILocation(line: 294, column: 5, scope: !218)
!246 = !DILocation(line: 294, scope: !218)
!247 = !DILocation(line: 295, column: 46, scope: !218)
!248 = !DILocation(line: 296, column: 5, scope: !218)
