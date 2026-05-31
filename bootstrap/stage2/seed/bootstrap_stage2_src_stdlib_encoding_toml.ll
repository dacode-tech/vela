; ModuleID = 'bootstrap/stage2/src/stdlib/encoding/toml.vl'
source_filename = "bootstrap/stage2/src/stdlib/encoding/toml.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" !\00" }>
@.vstr.1 = internal constant <{ i64, [93 x i8] }> <{ i64 92, [93 x i8] c"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\\]^_`abcdefghijklmnopqrstuvwxyz{|}~\00" }>
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\09\00" }>
@.vstr.4 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.5 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0D\00" }>
@.vstr.6 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A\22\0A\00" }>
@.vstr.7 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"?\00" }>
@.vstr.8 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.9 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"0123456789\00" }>
@.vstr.10 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.11 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.12 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.13 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.14 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.15 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.16 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.17 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\\\\00" }>
@.vstr.18 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\t\00" }>
@.vstr.19 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\n\00" }>
@.vstr.20 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\r\00" }>
@.vstr.21 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\b\00" }>
@.vstr.22 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\f\00" }>
@.vstr.23 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"true\00" }>
@.vstr.24 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"false\00" }>
@.vstr.25 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c" = \00" }>
@.vstr.26 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"[\00" }>
@.vstr.27 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>
@.vstr.28 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"[[\00" }>
@.vstr.29 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"]]\00" }>
@.vstr.30 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.31 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.32 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.33 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.34 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.35 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @println(i64)

define internal i64 @toml_is_alpha(i64 %0) !dbg !2 {
entry:
  %b = alloca i64, align 8
  store i64 %0, ptr %b, align 8
  %b1 = load i64, ptr %b, align 8, !tbaa !5
  %ge = icmp sge i64 %b1, 65
  %ge.i64 = zext i1 %ge to i64
  %cond = trunc i64 %ge.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !tbaa !5
  %le = icmp sle i64 %b2, 90
  %le.i64 = zext i1 %le to i64
  %cond3 = trunc i64 %le.i64 to i1
  br i1 %cond3, label %then4, label %else5

else:                                             ; preds = %entry
  br label %merge, !dbg !9

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !9
  %b7 = load i64, ptr %b, align 8, !dbg !9, !tbaa !5
  %ge8 = icmp sge i64 %b7, 97, !dbg !9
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
  %b14 = load i64, ptr %b, align 8, !dbg !9, !tbaa !5
  %le15 = icmp sle i64 %b14, 122, !dbg !9
  %le.i6416 = zext i1 %le15 to i64, !dbg !9
  %cond17 = trunc i64 %le.i6416 to i1, !dbg !9
  br i1 %cond17, label %then18, label %else19, !dbg !9

else12:                                           ; preds = %merge
  br label %merge13, !dbg !10

merge13:                                          ; preds = %else12, %merge20
  %ifval21 = phi i64 [ 0, %merge20 ], [ 0, %else12 ], !dbg !10
  ret i64 0, !dbg !11

then18:                                           ; preds = %then11
  ret i64 1, !dbg !10

else19:                                           ; preds = %then11
  br label %merge20, !dbg !10

merge20:                                          ; preds = %else19
  br label %merge13, !dbg !10
}

define internal i64 @toml_is_digit(i64 %0) !dbg !12 {
entry:
  %b = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %b, align 8, !dbg !11
  %b1 = load i64, ptr %b, align 8, !dbg !11, !tbaa !5
  %ge = icmp sge i64 %b1, 48, !dbg !11
  %ge.i64 = zext i1 %ge to i64, !dbg !11
  %cond = trunc i64 %ge.i64 to i1, !dbg !11
  br i1 %cond, label %then, label %else, !dbg !11

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !11, !tbaa !5
  %le = icmp sle i64 %b2, 57, !dbg !11
  %le.i64 = zext i1 %le to i64, !dbg !11
  %cond3 = trunc i64 %le.i64 to i1, !dbg !11
  br i1 %cond3, label %then4, label %else5, !dbg !11

else:                                             ; preds = %entry
  br label %merge, !dbg !13

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !13
  ret i64 0, !dbg !14

then4:                                            ; preds = %then
  ret i64 1, !dbg !13

else5:                                            ; preds = %then
  br label %merge6, !dbg !13

merge6:                                           ; preds = %else5
  br label %merge, !dbg !13
}

define internal i64 @toml_is_bare_key_char(i64 %0) !dbg !15 {
entry:
  %b = alloca i64, align 8, !dbg !14
  store i64 %0, ptr %b, align 8, !dbg !14
  %b1 = load i64, ptr %b, align 8, !dbg !14, !tbaa !5
  %call = call i64 @toml_is_alpha(i64 %b1), !dbg !14
  %cond = trunc i64 %call to i1, !dbg !14
  br i1 %cond, label %then, label %else, !dbg !14

then:                                             ; preds = %entry
  ret i64 1, !dbg !16

else:                                             ; preds = %entry
  br label %merge, !dbg !16

merge:                                            ; preds = %else
  %b2 = load i64, ptr %b, align 8, !dbg !16, !tbaa !5
  %call3 = call i64 @toml_is_digit(i64 %b2), !dbg !16
  %cond4 = trunc i64 %call3 to i1, !dbg !16
  br i1 %cond4, label %then5, label %else6, !dbg !16

then5:                                            ; preds = %merge
  ret i64 1, !dbg !17

else6:                                            ; preds = %merge
  br label %merge7, !dbg !17

merge7:                                           ; preds = %else6
  %b8 = load i64, ptr %b, align 8, !dbg !17, !tbaa !5
  %eq = icmp eq i64 %b8, 45, !dbg !17
  %eq.i64 = zext i1 %eq to i64, !dbg !17
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !17
  br i1 %cond9, label %then10, label %else11, !dbg !17

then10:                                           ; preds = %merge7
  ret i64 1, !dbg !18

else11:                                           ; preds = %merge7
  br label %merge12, !dbg !18

merge12:                                          ; preds = %else11
  %b13 = load i64, ptr %b, align 8, !dbg !18, !tbaa !5
  %eq14 = icmp eq i64 %b13, 95, !dbg !18
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !18
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !18
  br i1 %cond16, label %then17, label %else18, !dbg !18

then17:                                           ; preds = %merge12
  ret i64 1, !dbg !19

else18:                                           ; preds = %merge12
  br label %merge19, !dbg !19

merge19:                                          ; preds = %else18
  ret i64 0, !dbg !20
}

define internal i64 @toml_is_ws(i64 %0) !dbg !21 {
entry:
  %b = alloca i64, align 8, !dbg !20
  store i64 %0, ptr %b, align 8, !dbg !20
  %b1 = load i64, ptr %b, align 8, !dbg !20, !tbaa !5
  %eq = icmp eq i64 %b1, 32, !dbg !20
  %eq.i64 = zext i1 %eq to i64, !dbg !20
  %cond = trunc i64 %eq.i64 to i1, !dbg !20
  br i1 %cond, label %then, label %else, !dbg !20

then:                                             ; preds = %entry
  ret i64 1, !dbg !22

else:                                             ; preds = %entry
  br label %merge, !dbg !22

merge:                                            ; preds = %else
  %b2 = load i64, ptr %b, align 8, !dbg !22, !tbaa !5
  %eq3 = icmp eq i64 %b2, 9, !dbg !22
  %eq.i644 = zext i1 %eq3 to i64, !dbg !22
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !22
  br i1 %cond5, label %then6, label %else7, !dbg !22

then6:                                            ; preds = %merge
  ret i64 1, !dbg !23

else7:                                            ; preds = %merge
  br label %merge8, !dbg !23

merge8:                                           ; preds = %else7
  ret i64 0, !dbg !24
}

define internal i64 @toml_byte_chr(i64 %0) !dbg !25 {
entry:
  %val = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %val, align 8, !dbg !24
  %lo = alloca i64, align 8, !dbg !31
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %lo, align 8, !dbg !31
    #dbg_declare(ptr %lo, !27, !DIExpression(), !32)
  %hi = alloca i64, align 8, !dbg !33
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [93 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %hi, align 8, !dbg !33
    #dbg_declare(ptr %hi, !29, !DIExpression(), !34)
  %val1 = load i64, ptr %val, align 8, !dbg !33, !tbaa !5
  %eq = icmp eq i64 %val1, 0, !dbg !33
  %eq.i64 = zext i1 %eq to i64, !dbg !33
  %cond = trunc i64 %eq.i64 to i1, !dbg !33
  br i1 %cond, label %then, label %else, !dbg !33

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !35

else:                                             ; preds = %entry
  br label %merge, !dbg !35

merge:                                            ; preds = %else
  %val2 = load i64, ptr %val, align 8, !dbg !35, !tbaa !5
  %eq3 = icmp eq i64 %val2, 9, !dbg !35
  %eq.i644 = zext i1 %eq3 to i64, !dbg !35
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !35
  br i1 %cond5, label %then6, label %else7, !dbg !35

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !36

else7:                                            ; preds = %merge
  br label %merge8, !dbg !36

merge8:                                           ; preds = %else7
  %val9 = load i64, ptr %val, align 8, !dbg !36, !tbaa !5
  %eq10 = icmp eq i64 %val9, 10, !dbg !36
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !36
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !36
  br i1 %cond12, label %then13, label %else14, !dbg !36

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !37

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !37

merge15:                                          ; preds = %else14
  %val16 = load i64, ptr %val, align 8, !dbg !37, !tbaa !5
  %eq17 = icmp eq i64 %val16, 13, !dbg !37
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !37
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !37
  br i1 %cond19, label %then20, label %else21, !dbg !37

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !38

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !38

merge22:                                          ; preds = %else21
  %val23 = load i64, ptr %val, align 8, !dbg !38, !tbaa !5
  %eq24 = icmp eq i64 %val23, 32, !dbg !38
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !38
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !38
  br i1 %cond26, label %then27, label %else28, !dbg !38

then27:                                           ; preds = %merge22
  %call = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !39
  ret i64 %call, !dbg !39

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !39

merge29:                                          ; preds = %else28
  %val30 = load i64, ptr %val, align 8, !dbg !39, !tbaa !5
  %eq31 = icmp eq i64 %val30, 33, !dbg !39
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !39
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !39
  br i1 %cond33, label %then34, label %else35, !dbg !39

then34:                                           ; preds = %merge29
  %call37 = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 1, i64 2), !dbg !40
  ret i64 %call37, !dbg !40

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !40

merge36:                                          ; preds = %else35
  %val38 = load i64, ptr %val, align 8, !dbg !40, !tbaa !5
  %eq39 = icmp eq i64 %val38, 34, !dbg !40
  %eq.i6440 = zext i1 %eq39 to i64, !dbg !40
  %cond41 = trunc i64 %eq.i6440 to i1, !dbg !40
  br i1 %cond41, label %then42, label %else43, !dbg !40

then42:                                           ; preds = %merge36
  %qr = alloca i64, align 8, !dbg !41
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %qr, align 8, !dbg !41
    #dbg_declare(ptr %qr, !30, !DIExpression(), !42)
  %call45 = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 1, i64 2), !dbg !43
  ret i64 %call45, !dbg !43

else43:                                           ; preds = %merge36
  br label %merge44, !dbg !43

merge44:                                          ; preds = %else43
  %val46 = load i64, ptr %val, align 8, !dbg !43, !tbaa !5
  %ge = icmp sge i64 %val46, 35, !dbg !43
  %ge.i64 = zext i1 %ge to i64, !dbg !43
  %cond47 = trunc i64 %ge.i64 to i1, !dbg !43
  br i1 %cond47, label %then48, label %else49, !dbg !43

then48:                                           ; preds = %merge44
  %val51 = load i64, ptr %val, align 8, !dbg !43, !tbaa !5
  %le = icmp sle i64 %val51, 126, !dbg !43
  %le.i64 = zext i1 %le to i64, !dbg !43
  %cond52 = trunc i64 %le.i64 to i1, !dbg !43
  br i1 %cond52, label %then53, label %else54, !dbg !43

else49:                                           ; preds = %merge44
  br label %merge50, !dbg !44

merge50:                                          ; preds = %else49, %merge55
  %ifval = phi i64 [ 0, %merge55 ], [ 0, %else49 ], !dbg !44
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !45

then53:                                           ; preds = %then48
  %val56 = load i64, ptr %val, align 8, !dbg !44, !tbaa !5
  %sub = sub i64 %val56, 35, !dbg !44
  %val57 = load i64, ptr %val, align 8, !dbg !44, !tbaa !5
  %sub58 = sub i64 %val57, 35, !dbg !44
  %add = add i64 %sub58, 1, !dbg !44
  %call59 = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [93 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %sub, i64 %add), !dbg !44
  ret i64 %call59, !dbg !44

else54:                                           ; preds = %then48
  br label %merge55, !dbg !44

merge55:                                          ; preds = %else54
  br label %merge50, !dbg !44
}

declare i64 @slice(i64, i64, i64)

define internal i64 @toml_i64_to_str(i64 %0) !dbg !46 {
entry:
  %val = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %val, align 8, !dbg !45
  %val1 = load i64, ptr %val, align 8, !dbg !45, !tbaa !5
  %eq = icmp eq i64 %val1, 0, !dbg !45
  %eq.i64 = zext i1 %eq to i64, !dbg !45
  %cond = trunc i64 %eq.i64 to i1, !dbg !45
  br i1 %cond, label %then, label %else, !dbg !45

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !54

else:                                             ; preds = %entry
  br label %merge, !dbg !54

merge:                                            ; preds = %else
  %digits = alloca i64, align 8, !dbg !55
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %digits, align 8, !dbg !55
    #dbg_declare(ptr %digits, !48, !DIExpression(), !56)
  %result = alloca i64, align 8, !dbg !57
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !57, !tbaa !5
    #dbg_declare(ptr %result, !49, !DIExpression(), !58)
  %v = alloca i64, align 8, !dbg !59
  %val2 = load i64, ptr %val, align 8, !dbg !59, !tbaa !5
  store i64 %val2, ptr %v, align 8, !dbg !59, !tbaa !5
    #dbg_declare(ptr %v, !50, !DIExpression(), !60)
  %is_neg = alloca i64, align 8, !dbg !61
  store i64 0, ptr %is_neg, align 8, !dbg !61, !tbaa !5
    #dbg_declare(ptr %is_neg, !51, !DIExpression(), !62)
  %v3 = load i64, ptr %v, align 8, !dbg !61, !tbaa !5
  %lt = icmp slt i64 %v3, 0, !dbg !61
  %lt.i64 = zext i1 %lt to i64, !dbg !61
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !61
  br i1 %cond4, label %then5, label %else6, !dbg !61

then5:                                            ; preds = %merge
  store i64 1, ptr %is_neg, align 8, !dbg !63, !tbaa !5
  %v8 = load i64, ptr %v, align 8, !dbg !64, !tbaa !5
  %sub = sub i64 0, %v8, !dbg !64
  store i64 %sub, ptr %v, align 8, !dbg !64, !tbaa !5
  br label %merge7, !dbg !64

else6:                                            ; preds = %merge
  br label %merge7, !dbg !64

merge7:                                           ; preds = %else6, %then5
  %ifval = phi i64 [ %sub, %then5 ], [ 0, %else6 ], !dbg !64
  br label %while.cond, !dbg !65

while.cond:                                       ; preds = %while.body, %merge7
  %v9 = load i64, ptr %v, align 8, !dbg !65, !tbaa !5
  %gt = icmp sgt i64 %v9, 0, !dbg !65
  %gt.i64 = zext i1 %gt to i64, !dbg !65
  %cond10 = trunc i64 %gt.i64 to i1, !dbg !65
  br i1 %cond10, label %while.body, label %while.end, !dbg !65

while.body:                                       ; preds = %while.cond
  %v11 = load i64, ptr %v, align 8, !dbg !66, !tbaa !5
  %rem = srem i64 %v11, 10, !dbg !66
  %d = alloca i64, align 8, !dbg !66
  store i64 %rem, ptr %d, align 8, !dbg !66
    #dbg_declare(ptr %d, !52, !DIExpression(), !67)
  %add = add i64 %rem, 1, !dbg !68
  %call = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %rem, i64 %add), !dbg !68
  %ch = alloca i64, align 8, !dbg !68
  store i64 %call, ptr %ch, align 8, !dbg !68
    #dbg_declare(ptr %ch, !53, !DIExpression(), !69)
  %result12 = load i64, ptr %result, align 8, !dbg !70, !tbaa !5
  %concat = call i64 @__vela_string_concat(i64 %call, i64 %result12), !dbg !70
  store i64 %concat, ptr %result, align 8, !dbg !70, !tbaa !5
  %v13 = load i64, ptr %v, align 8, !dbg !71, !tbaa !5
  %div = sdiv i64 %v13, 10, !dbg !71
  store i64 %div, ptr %v, align 8, !dbg !71, !tbaa !5
  br label %while.cond, !dbg !71

while.end:                                        ; preds = %while.cond
  %is_neg14 = load i64, ptr %is_neg, align 8, !dbg !71, !tbaa !5
  %cond15 = trunc i64 %is_neg14 to i1, !dbg !71
  br i1 %cond15, label %then16, label %else17, !dbg !71

then16:                                           ; preds = %while.end
  %result19 = load i64, ptr %result, align 8, !dbg !72, !tbaa !5
  %concat20 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), i64 %result19), !dbg !72
  store i64 %concat20, ptr %result, align 8, !dbg !72, !tbaa !5
  br label %merge18, !dbg !72

else17:                                           ; preds = %while.end
  br label %merge18, !dbg !72

merge18:                                          ; preds = %else17, %then16
  %ifval21 = phi i64 [ %concat20, %then16 ], [ 0, %else17 ], !dbg !72
  %result22 = load i64, ptr %result, align 8, !dbg !73, !tbaa !5
  ret i64 %result22, !dbg !73
}

declare i64 @__vela_string_concat(i64, i64)

define internal i64 @toml_skip_ws(i64 %0, i64 %1) !dbg !74 {
entry:
  %input = alloca i64, align 8, !dbg !73
  store i64 %0, ptr %input, align 8, !dbg !73
  %start = alloca i64, align 8, !dbg !73
  store i64 %1, ptr %start, align 8, !dbg !73
  %i = alloca i64, align 8, !dbg !77
  %start1 = load i64, ptr %start, align 8, !dbg !77, !tbaa !5
  store i64 %start1, ptr %i, align 8, !dbg !77, !tbaa !5
    #dbg_declare(ptr %i, !76, !DIExpression(), !78)
  br label %while.cond, !dbg !79

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !79, !tbaa !5
  %input3 = load i64, ptr %input, align 8, !dbg !79, !tbaa !5
  %call = call i64 @len(i64 %input3), !dbg !79
  %lt = icmp slt i64 %i2, %call, !dbg !79
  %lt.i64 = zext i1 %lt to i64, !dbg !79
  %cond = trunc i64 %lt.i64 to i1, !dbg !79
  br i1 %cond, label %while.body, label %while.end, !dbg !79

while.body:                                       ; preds = %while.cond
  %input4 = load i64, ptr %input, align 8, !dbg !79, !tbaa !5
  %i5 = load i64, ptr %i, align 8, !dbg !79, !tbaa !5
  %chr = call i64 @byte_at(i64 %input4, i64 %i5), !dbg !79
  %call6 = call i64 @toml_is_ws(i64 %chr), !dbg !79
  %not.cmp = icmp eq i64 %call6, 0, !dbg !79
  %not = zext i1 %not.cmp to i64, !dbg !79
  %cond7 = trunc i64 %not to i1, !dbg !79
  br i1 %cond7, label %then, label %else, !dbg !79

while.end:                                        ; preds = %while.cond
  %i10 = load i64, ptr %i, align 8, !dbg !80, !tbaa !5
  ret i64 %i10, !dbg !80

then:                                             ; preds = %while.body
  %i8 = load i64, ptr %i, align 8, !dbg !81, !tbaa !5
  ret i64 %i8, !dbg !81

else:                                             ; preds = %while.body
  br label %merge, !dbg !81

merge:                                            ; preds = %else
  %i9 = load i64, ptr %i, align 8, !dbg !82, !tbaa !5
  %add = add i64 %i9, 1, !dbg !82
  store i64 %add, ptr %i, align 8, !dbg !82, !tbaa !5
  br label %while.cond, !dbg !82
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define internal i64 @toml_trim(i64 %0) !dbg !83 {
entry:
  %input = alloca i64, align 8, !dbg !80
  store i64 %0, ptr %input, align 8, !dbg !80
  %input1 = load i64, ptr %input, align 8, !dbg !88, !tbaa !5
  %call = call i64 @len(i64 %input1), !dbg !88
  %len = alloca i64, align 8, !dbg !88
  store i64 %call, ptr %len, align 8, !dbg !88
    #dbg_declare(ptr %len, !85, !DIExpression(), !89)
  %eq = icmp eq i64 %call, 0, !dbg !88
  %eq.i64 = zext i1 %eq to i64, !dbg !88
  %cond = trunc i64 %eq.i64 to i1, !dbg !88
  br i1 %cond, label %then, label %else, !dbg !88

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !90

else:                                             ; preds = %entry
  br label %merge, !dbg !90

merge:                                            ; preds = %else
  %start = alloca i64, align 8, !dbg !91
  %input2 = load i64, ptr %input, align 8, !dbg !91, !tbaa !5
  %call3 = call i64 @toml_skip_ws(i64 %input2, i64 0), !dbg !91
  store i64 %call3, ptr %start, align 8, !dbg !91, !tbaa !5
    #dbg_declare(ptr %start, !86, !DIExpression(), !92)
  %start4 = load i64, ptr %start, align 8, !dbg !91, !tbaa !5
  %ge = icmp sge i64 %start4, %call, !dbg !91
  %ge.i64 = zext i1 %ge to i64, !dbg !91
  %cond5 = trunc i64 %ge.i64 to i1, !dbg !91
  br i1 %cond5, label %then6, label %else7, !dbg !91

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !93

else7:                                            ; preds = %merge
  br label %merge8, !dbg !93

merge8:                                           ; preds = %else7
  %end = alloca i64, align 8, !dbg !94
  %sub = sub i64 %call, 1, !dbg !94
  store i64 %sub, ptr %end, align 8, !dbg !94, !tbaa !5
    #dbg_declare(ptr %end, !87, !DIExpression(), !95)
  br label %while.cond, !dbg !96

while.cond:                                       ; preds = %merge20, %merge8
  %end9 = load i64, ptr %end, align 8, !dbg !96, !tbaa !5
  %start10 = load i64, ptr %start, align 8, !dbg !96, !tbaa !5
  %ge11 = icmp sge i64 %end9, %start10, !dbg !96
  %ge.i6412 = zext i1 %ge11 to i64, !dbg !96
  %cond13 = trunc i64 %ge.i6412 to i1, !dbg !96
  br i1 %cond13, label %while.body, label %while.end, !dbg !96

while.body:                                       ; preds = %while.cond
  %input14 = load i64, ptr %input, align 8, !dbg !96, !tbaa !5
  %end15 = load i64, ptr %end, align 8, !dbg !96, !tbaa !5
  %chr = call i64 @byte_at(i64 %input14, i64 %end15), !dbg !96
  %call16 = call i64 @toml_is_ws(i64 %chr), !dbg !96
  %not.cmp = icmp eq i64 %call16, 0, !dbg !96
  %not = zext i1 %not.cmp to i64, !dbg !96
  %cond17 = trunc i64 %not to i1, !dbg !96
  br i1 %cond17, label %then18, label %else19, !dbg !96

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !97

then18:                                           ; preds = %while.body
  %input21 = load i64, ptr %input, align 8, !dbg !98, !tbaa !5
  %start22 = load i64, ptr %start, align 8, !dbg !98, !tbaa !5
  %end23 = load i64, ptr %end, align 8, !dbg !98, !tbaa !5
  %add = add i64 %end23, 1, !dbg !98
  %call24 = call i64 @slice(i64 %input21, i64 %start22, i64 %add), !dbg !98
  ret i64 %call24, !dbg !98

else19:                                           ; preds = %while.body
  br label %merge20, !dbg !98

merge20:                                          ; preds = %else19
  %end25 = load i64, ptr %end, align 8, !dbg !99, !tbaa !5
  %sub26 = sub i64 %end25, 1, !dbg !99
  store i64 %sub26, ptr %end, align 8, !dbg !99, !tbaa !5
  br label %while.cond, !dbg !99
}

define i64 @toml_escape_string(i64 %0) !dbg !100 {
entry:
  %input = alloca i64, align 8, !dbg !97
  store i64 %0, ptr %input, align 8, !dbg !97
  %input1 = load i64, ptr %input, align 8, !dbg !108, !tbaa !5
  %call = call i64 @len(i64 %input1), !dbg !108
  %len = alloca i64, align 8, !dbg !108
  store i64 %call, ptr %len, align 8, !dbg !108
    #dbg_declare(ptr %len, !102, !DIExpression(), !109)
  %eq = icmp eq i64 %call, 0, !dbg !108
  %eq.i64 = zext i1 %eq to i64, !dbg !108
  %cond = trunc i64 %eq.i64 to i1, !dbg !108
  br i1 %cond, label %then, label %else, !dbg !108

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !110

else:                                             ; preds = %entry
  br label %merge, !dbg !110

merge:                                            ; preds = %else
  %result = alloca i64, align 8, !dbg !111
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !111, !tbaa !5
    #dbg_declare(ptr %result, !103, !DIExpression(), !112)
  %i = alloca i64, align 8, !dbg !113
  store i64 0, ptr %i, align 8, !dbg !113
  br label %for.cond, !dbg !113

for.cond:                                         ; preds = %for.inc, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !113
  %cmp = icmp slt i64 %i2, %call, !dbg !113
  br i1 %cmp, label %for.body, label %for.end, !dbg !113

for.body:                                         ; preds = %for.cond
  %input3 = load i64, ptr %input, align 8, !dbg !114, !tbaa !5
  %i4 = load i64, ptr %i, align 8, !dbg !114, !tbaa !5
  %chr = call i64 @byte_at(i64 %input3, i64 %i4), !dbg !114
  %b = alloca i64, align 8, !dbg !114
  store i64 %chr, ptr %b, align 8, !dbg !114
    #dbg_declare(ptr %b, !104, !DIExpression(), !115)
  %eq5 = icmp eq i64 %chr, 92, !dbg !114
  %eq.i646 = zext i1 %eq5 to i64, !dbg !114
  %cond7 = trunc i64 %eq.i646 to i1, !dbg !114
  br i1 %cond7, label %then8, label %else9, !dbg !114

for.inc:                                          ; preds = %merge10
  %i.cur = load i64, ptr %i, align 8, !dbg !116
  %i.next = add i64 %i.cur, 1, !dbg !116
  store i64 %i.next, ptr %i, align 8, !dbg !116
  br label %for.cond, !dbg !116

for.end:                                          ; preds = %for.cond
  %result72 = load i64, ptr %result, align 8, !dbg !117, !tbaa !5
  ret i64 %result72, !dbg !117

then8:                                            ; preds = %for.body
  %result11 = load i64, ptr %result, align 8, !dbg !118, !tbaa !5
  %concat = call i64 @__vela_string_concat(i64 %result11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !118
  store i64 %concat, ptr %result, align 8, !dbg !118, !tbaa !5
  br label %merge10, !dbg !118

else9:                                            ; preds = %for.body
  %eq12 = icmp eq i64 %chr, 34, !dbg !118
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !118
  %cond14 = trunc i64 %eq.i6413 to i1, !dbg !118
  br i1 %cond14, label %then15, label %else16, !dbg !118

merge10:                                          ; preds = %merge17, %then8
  %ifval71 = phi i64 [ %concat, %then8 ], [ %ifval70, %merge17 ], !dbg !116
  br label %for.inc, !dbg !116

then15:                                           ; preds = %else9
  %call18 = call i64 @toml_byte_chr(i64 92), !dbg !119
  %bslash = alloca i64, align 8, !dbg !119
  store i64 %call18, ptr %bslash, align 8, !dbg !119
    #dbg_declare(ptr %bslash, !105, !DIExpression(), !120)
  %call19 = call i64 @toml_byte_chr(i64 34), !dbg !121
  %dquote = alloca i64, align 8, !dbg !121
  store i64 %call19, ptr %dquote, align 8, !dbg !121
    #dbg_declare(ptr %dquote, !106, !DIExpression(), !122)
  %result20 = load i64, ptr %result, align 8, !dbg !123, !tbaa !5
  %concat21 = call i64 @__vela_string_concat(i64 %result20, i64 %call18), !dbg !123
  %concat22 = call i64 @__vela_string_concat(i64 %concat21, i64 %call19), !dbg !123
  store i64 %concat22, ptr %result, align 8, !dbg !123, !tbaa !5
  br label %merge17, !dbg !123

else16:                                           ; preds = %else9
  %eq23 = icmp eq i64 %chr, 9, !dbg !123
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !123
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !123
  br i1 %cond25, label %then26, label %else27, !dbg !123

merge17:                                          ; preds = %merge28, %then15
  %ifval70 = phi i64 [ %concat22, %then15 ], [ %ifval69, %merge28 ], !dbg !116
  br label %merge10, !dbg !116

then26:                                           ; preds = %else16
  %result29 = load i64, ptr %result, align 8, !dbg !124, !tbaa !5
  %concat30 = call i64 @__vela_string_concat(i64 %result29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !124
  store i64 %concat30, ptr %result, align 8, !dbg !124, !tbaa !5
  br label %merge28, !dbg !124

else27:                                           ; preds = %else16
  %eq31 = icmp eq i64 %chr, 10, !dbg !124
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !124
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !124
  br i1 %cond33, label %then34, label %else35, !dbg !124

merge28:                                          ; preds = %merge36, %then26
  %ifval69 = phi i64 [ %concat30, %then26 ], [ %ifval68, %merge36 ], !dbg !116
  br label %merge17, !dbg !116

then34:                                           ; preds = %else27
  %result37 = load i64, ptr %result, align 8, !dbg !125, !tbaa !5
  %concat38 = call i64 @__vela_string_concat(i64 %result37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !125
  store i64 %concat38, ptr %result, align 8, !dbg !125, !tbaa !5
  br label %merge36, !dbg !125

else35:                                           ; preds = %else27
  %eq39 = icmp eq i64 %chr, 13, !dbg !125
  %eq.i6440 = zext i1 %eq39 to i64, !dbg !125
  %cond41 = trunc i64 %eq.i6440 to i1, !dbg !125
  br i1 %cond41, label %then42, label %else43, !dbg !125

merge36:                                          ; preds = %merge44, %then34
  %ifval68 = phi i64 [ %concat38, %then34 ], [ %ifval67, %merge44 ], !dbg !116
  br label %merge28, !dbg !116

then42:                                           ; preds = %else35
  %result45 = load i64, ptr %result, align 8, !dbg !126, !tbaa !5
  %concat46 = call i64 @__vela_string_concat(i64 %result45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !126
  store i64 %concat46, ptr %result, align 8, !dbg !126, !tbaa !5
  br label %merge44, !dbg !126

else43:                                           ; preds = %else35
  %eq47 = icmp eq i64 %chr, 8, !dbg !126
  %eq.i6448 = zext i1 %eq47 to i64, !dbg !126
  %cond49 = trunc i64 %eq.i6448 to i1, !dbg !126
  br i1 %cond49, label %then50, label %else51, !dbg !126

merge44:                                          ; preds = %merge52, %then42
  %ifval67 = phi i64 [ %concat46, %then42 ], [ %ifval66, %merge52 ], !dbg !116
  br label %merge36, !dbg !116

then50:                                           ; preds = %else43
  %result53 = load i64, ptr %result, align 8, !dbg !127, !tbaa !5
  %concat54 = call i64 @__vela_string_concat(i64 %result53, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !127
  store i64 %concat54, ptr %result, align 8, !dbg !127, !tbaa !5
  br label %merge52, !dbg !127

else51:                                           ; preds = %else43
  %eq55 = icmp eq i64 %chr, 12, !dbg !127
  %eq.i6456 = zext i1 %eq55 to i64, !dbg !127
  %cond57 = trunc i64 %eq.i6456 to i1, !dbg !127
  br i1 %cond57, label %then58, label %else59, !dbg !127

merge52:                                          ; preds = %merge60, %then50
  %ifval66 = phi i64 [ %concat54, %then50 ], [ %ifval, %merge60 ], !dbg !116
  br label %merge44, !dbg !116

then58:                                           ; preds = %else51
  %result61 = load i64, ptr %result, align 8, !dbg !128, !tbaa !5
  %concat62 = call i64 @__vela_string_concat(i64 %result61, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !128
  store i64 %concat62, ptr %result, align 8, !dbg !128, !tbaa !5
  br label %merge60, !dbg !128

else59:                                           ; preds = %else51
  %call63 = call i64 @toml_byte_chr(i64 %chr), !dbg !129
  %ch = alloca i64, align 8, !dbg !129
  store i64 %call63, ptr %ch, align 8, !dbg !129
    #dbg_declare(ptr %ch, !107, !DIExpression(), !130)
  %result64 = load i64, ptr %result, align 8, !dbg !116, !tbaa !5
  %concat65 = call i64 @__vela_string_concat(i64 %result64, i64 %call63), !dbg !116
  store i64 %concat65, ptr %result, align 8, !dbg !116, !tbaa !5
  br label %merge60, !dbg !116

merge60:                                          ; preds = %else59, %then58
  %ifval = phi i64 [ %concat62, %then58 ], [ %concat65, %else59 ], !dbg !116
  br label %merge52, !dbg !116
}

define i64 @toml_format_string(i64 %0) !dbg !131 {
entry:
  %val = alloca i64, align 8, !dbg !117
  store i64 %0, ptr %val, align 8, !dbg !117
  %val1 = load i64, ptr %val, align 8, !dbg !135, !tbaa !5
  %call = call i64 @toml_escape_string(i64 %val1), !dbg !135
  %escaped = alloca i64, align 8, !dbg !135
  store i64 %call, ptr %escaped, align 8, !dbg !135
    #dbg_declare(ptr %escaped, !133, !DIExpression(), !136)
  %call2 = call i64 @toml_byte_chr(i64 34), !dbg !137
  %dq = alloca i64, align 8, !dbg !137
  store i64 %call2, ptr %dq, align 8, !dbg !137
    #dbg_declare(ptr %dq, !134, !DIExpression(), !138)
  %concat = call i64 @__vela_string_concat(i64 %call2, i64 %call), !dbg !139
  %concat3 = call i64 @__vela_string_concat(i64 %concat, i64 %call2), !dbg !139
  ret i64 %concat3, !dbg !139
}

define i64 @toml_format_number(i64 %0) !dbg !140 {
entry:
  %val = alloca i64, align 8, !dbg !139
  store i64 %0, ptr %val, align 8, !dbg !139
  %val1 = load i64, ptr %val, align 8, !dbg !141, !tbaa !5
  %call = call i64 @toml_i64_to_str(i64 %val1), !dbg !141
  ret i64 %call, !dbg !141
}

define i64 @toml_format_bool(i64 %0) !dbg !142 {
entry:
  %val = alloca i64, align 8, !dbg !141
  store i64 %0, ptr %val, align 8, !dbg !141
  %val1 = load i64, ptr %val, align 8, !dbg !141, !tbaa !5
  %cond = trunc i64 %val1 to i1, !dbg !141
  br i1 %cond, label %then, label %else, !dbg !141

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), !dbg !143

else:                                             ; preds = %entry
  br label %merge, !dbg !143

merge:                                            ; preds = %else
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), !dbg !144
}

define i64 @toml_format_kv(i64 %0, i64 %1) !dbg !145 {
entry:
  %key = alloca i64, align 8, !dbg !144
  store i64 %0, ptr %key, align 8, !dbg !144
  %val = alloca i64, align 8, !dbg !144
  store i64 %1, ptr %val, align 8, !dbg !144
  %key1 = load i64, ptr %key, align 8, !dbg !148, !tbaa !5
  %call = call i64 @toml_quote_key(i64 %key1), !dbg !148
  %qk = alloca i64, align 8, !dbg !148
  store i64 %call, ptr %qk, align 8, !dbg !148
    #dbg_declare(ptr %qk, !147, !DIExpression(), !149)
  %concat = call i64 @__vela_string_concat(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !150
  %val2 = load i64, ptr %val, align 8, !dbg !150, !tbaa !5
  %concat3 = call i64 @__vela_string_concat(i64 %concat, i64 %val2), !dbg !150
  ret i64 %concat3, !dbg !150
}

define i64 @toml_quote_key(i64 %0) !dbg !151 {
entry:
  %key = alloca i64, align 8, !dbg !152
  store i64 %0, ptr %key, align 8, !dbg !152
  %key1 = load i64, ptr %key, align 8, !dbg !152, !tbaa !5
  %call = call i64 @toml_is_bare_key(i64 %key1), !dbg !152
  %cond = trunc i64 %call to i1, !dbg !152
  br i1 %cond, label %then, label %else, !dbg !152

then:                                             ; preds = %entry
  %key2 = load i64, ptr %key, align 8, !dbg !156, !tbaa !5
  ret i64 %key2, !dbg !156

else:                                             ; preds = %entry
  br label %merge, !dbg !156

merge:                                            ; preds = %else
  %key3 = load i64, ptr %key, align 8, !dbg !157, !tbaa !5
  %call4 = call i64 @toml_format_string(i64 %key3), !dbg !157
  ret i64 %call4, !dbg !157
}

define i64 @toml_format_section(i64 %0) !dbg !158 {
entry:
  %name = alloca i64, align 8, !dbg !150
  store i64 %0, ptr %name, align 8, !dbg !150
  %name1 = load i64, ptr %name, align 8, !dbg !159, !tbaa !5
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), i64 %name1), !dbg !159
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !159
  ret i64 %concat2, !dbg !159
}

define i64 @toml_format_array_section(i64 %0) !dbg !160 {
entry:
  %name = alloca i64, align 8, !dbg !159
  store i64 %0, ptr %name, align 8, !dbg !159
  %name1 = load i64, ptr %name, align 8, !dbg !161, !tbaa !5
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), i64 %name1), !dbg !161
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !161
  ret i64 %concat2, !dbg !161
}

define i64 @toml_is_bare_key(i64 %0) !dbg !153 {
entry:
  %key = alloca i64, align 8, !dbg !161
  store i64 %0, ptr %key, align 8, !dbg !161
  %key1 = load i64, ptr %key, align 8, !dbg !162, !tbaa !5
  %call = call i64 @len(i64 %key1), !dbg !162
  %len = alloca i64, align 8, !dbg !162
  store i64 %call, ptr %len, align 8, !dbg !162
    #dbg_declare(ptr %len, !155, !DIExpression(), !163)
  %eq = icmp eq i64 %call, 0, !dbg !162
  %eq.i64 = zext i1 %eq to i64, !dbg !162
  %cond = trunc i64 %eq.i64 to i1, !dbg !162
  br i1 %cond, label %then, label %else, !dbg !162

then:                                             ; preds = %entry
  ret i64 0, !dbg !164

else:                                             ; preds = %entry
  br label %merge, !dbg !164

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !165
  store i64 0, ptr %i, align 8, !dbg !165
  br label %for.cond, !dbg !165

for.cond:                                         ; preds = %for.inc, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !165
  %cmp = icmp slt i64 %i2, %call, !dbg !165
  br i1 %cmp, label %for.body, label %for.end, !dbg !165

for.body:                                         ; preds = %for.cond
  %key3 = load i64, ptr %key, align 8, !dbg !165, !tbaa !5
  %i4 = load i64, ptr %i, align 8, !dbg !165, !tbaa !5
  %chr = call i64 @byte_at(i64 %key3, i64 %i4), !dbg !165
  %call5 = call i64 @toml_is_bare_key_char(i64 %chr), !dbg !165
  %not.cmp = icmp eq i64 %call5, 0, !dbg !165
  %not = zext i1 %not.cmp to i64, !dbg !165
  %cond6 = trunc i64 %not to i1, !dbg !165
  br i1 %cond6, label %then7, label %else8, !dbg !165

for.inc:                                          ; preds = %merge9
  %i.cur = load i64, ptr %i, align 8, !dbg !166
  %i.next = add i64 %i.cur, 1, !dbg !166
  store i64 %i.next, ptr %i, align 8, !dbg !166
  br label %for.cond, !dbg !166

for.end:                                          ; preds = %for.cond
  ret i64 1, !dbg !152

then7:                                            ; preds = %for.body
  ret i64 0, !dbg !166

else8:                                            ; preds = %for.body
  br label %merge9, !dbg !166

merge9:                                           ; preds = %else8
  br label %for.inc, !dbg !166
}

define i64 @toml_validate_key(i64 %0) !dbg !167 {
entry:
  %key = alloca i64, align 8, !dbg !157
  store i64 %0, ptr %key, align 8, !dbg !157
  %key1 = load i64, ptr %key, align 8, !dbg !170, !tbaa !5
  %call = call i64 @len(i64 %key1), !dbg !170
  %len = alloca i64, align 8, !dbg !170
  store i64 %call, ptr %len, align 8, !dbg !170
    #dbg_declare(ptr %len, !169, !DIExpression(), !171)
  %eq = icmp eq i64 %call, 0, !dbg !170
  %eq.i64 = zext i1 %eq to i64, !dbg !170
  %cond = trunc i64 %eq.i64 to i1, !dbg !170
  br i1 %cond, label %then, label %else, !dbg !170

then:                                             ; preds = %entry
  ret i64 0, !dbg !172

else:                                             ; preds = %entry
  br label %merge, !dbg !172

merge:                                            ; preds = %else
  %key2 = load i64, ptr %key, align 8, !dbg !172, !tbaa !5
  %call3 = call i64 @toml_is_bare_key(i64 %key2), !dbg !172
  %cond4 = trunc i64 %call3 to i1, !dbg !172
  br i1 %cond4, label %then5, label %else6, !dbg !172

then5:                                            ; preds = %merge
  ret i64 1, !dbg !173

else6:                                            ; preds = %merge
  br label %merge7, !dbg !173

merge7:                                           ; preds = %else6
  %ge = icmp sge i64 %call, 2, !dbg !173
  %ge.i64 = zext i1 %ge to i64, !dbg !173
  %cond8 = trunc i64 %ge.i64 to i1, !dbg !173
  br i1 %cond8, label %then9, label %else10, !dbg !173

then9:                                            ; preds = %merge7
  %key12 = load i64, ptr %key, align 8, !dbg !173, !tbaa !5
  %chr = call i64 @byte_at(i64 %key12, i64 0), !dbg !173
  %eq13 = icmp eq i64 %chr, 34, !dbg !173
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !173
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !173
  br i1 %cond15, label %then16, label %else17, !dbg !173

else10:                                           ; preds = %merge7
  br label %merge11, !dbg !174

merge11:                                          ; preds = %else10, %merge18
  %ifval27 = phi i64 [ %ifval, %merge18 ], [ 0, %else10 ], !dbg !174
  ret i64 0, !dbg !175

then16:                                           ; preds = %then9
  %key19 = load i64, ptr %key, align 8, !dbg !173, !tbaa !5
  %sub = sub i64 %call, 1, !dbg !173
  %chr20 = call i64 @byte_at(i64 %key19, i64 %sub), !dbg !173
  %eq21 = icmp eq i64 %chr20, 34, !dbg !173
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !173
  %cond23 = trunc i64 %eq.i6422 to i1, !dbg !173
  br i1 %cond23, label %then24, label %else25, !dbg !173

else17:                                           ; preds = %then9
  br label %merge18, !dbg !174

merge18:                                          ; preds = %else17, %merge26
  %ifval = phi i64 [ 0, %merge26 ], [ 0, %else17 ], !dbg !174
  br label %merge11, !dbg !174

then24:                                           ; preds = %then16
  ret i64 1, !dbg !174

else25:                                           ; preds = %then16
  br label %merge26, !dbg !174

merge26:                                          ; preds = %else25
  br label %merge18, !dbg !174
}

define i64 @toml_is_comment(i64 %0) !dbg !176 {
entry:
  %line = alloca i64, align 8, !dbg !175
  store i64 %0, ptr %line, align 8, !dbg !175
  %line1 = load i64, ptr %line, align 8, !dbg !179, !tbaa !5
  %call = call i64 @toml_trim(i64 %line1), !dbg !179
  %trimmed = alloca i64, align 8, !dbg !179
  store i64 %call, ptr %trimmed, align 8, !dbg !179
    #dbg_declare(ptr %trimmed, !178, !DIExpression(), !180)
  %call2 = call i64 @len(i64 %call), !dbg !179
  %eq = icmp eq i64 %call2, 0, !dbg !179
  %eq.i64 = zext i1 %eq to i64, !dbg !179
  %cond = trunc i64 %eq.i64 to i1, !dbg !179
  br i1 %cond, label %then, label %else, !dbg !179

then:                                             ; preds = %entry
  ret i64 0, !dbg !181

else:                                             ; preds = %entry
  br label %merge, !dbg !181

merge:                                            ; preds = %else
  %chr = call i64 @byte_at(i64 %call, i64 0), !dbg !181
  %eq3 = icmp eq i64 %chr, 35, !dbg !181
  %eq.i644 = zext i1 %eq3 to i64, !dbg !181
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !181
  br i1 %cond5, label %then6, label %else7, !dbg !181

then6:                                            ; preds = %merge
  ret i64 1, !dbg !182

else7:                                            ; preds = %merge
  br label %merge8, !dbg !182

merge8:                                           ; preds = %else7
  ret i64 0, !dbg !183
}

define i64 @toml_is_section(i64 %0) !dbg !184 {
entry:
  %line = alloca i64, align 8, !dbg !183
  store i64 %0, ptr %line, align 8, !dbg !183
  %line1 = load i64, ptr %line, align 8, !dbg !187, !tbaa !5
  %call = call i64 @toml_trim(i64 %line1), !dbg !187
  %trimmed = alloca i64, align 8, !dbg !187
  store i64 %call, ptr %trimmed, align 8, !dbg !187
    #dbg_declare(ptr %trimmed, !186, !DIExpression(), !188)
  %call2 = call i64 @len(i64 %call), !dbg !187
  %eq = icmp eq i64 %call2, 0, !dbg !187
  %eq.i64 = zext i1 %eq to i64, !dbg !187
  %cond = trunc i64 %eq.i64 to i1, !dbg !187
  br i1 %cond, label %then, label %else, !dbg !187

then:                                             ; preds = %entry
  ret i64 0, !dbg !189

else:                                             ; preds = %entry
  br label %merge, !dbg !189

merge:                                            ; preds = %else
  %chr = call i64 @byte_at(i64 %call, i64 0), !dbg !189
  %eq3 = icmp eq i64 %chr, 91, !dbg !189
  %eq.i644 = zext i1 %eq3 to i64, !dbg !189
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !189
  br i1 %cond5, label %then6, label %else7, !dbg !189

then6:                                            ; preds = %merge
  ret i64 1, !dbg !190

else7:                                            ; preds = %merge
  br label %merge8, !dbg !190

merge8:                                           ; preds = %else7
  ret i64 0, !dbg !191
}

define i64 @toml_skip_comment(i64 %0) !dbg !192 {
entry:
  %line = alloca i64, align 8, !dbg !191
  store i64 %0, ptr %line, align 8, !dbg !191
  %line1 = load i64, ptr %line, align 8, !dbg !199, !tbaa !5
  %call = call i64 @len(i64 %line1), !dbg !199
  %len = alloca i64, align 8, !dbg !199
  store i64 %call, ptr %len, align 8, !dbg !199
    #dbg_declare(ptr %len, !194, !DIExpression(), !200)
  %eq = icmp eq i64 %call, 0, !dbg !199
  %eq.i64 = zext i1 %eq to i64, !dbg !199
  %cond = trunc i64 %eq.i64 to i1, !dbg !199
  br i1 %cond, label %then, label %else, !dbg !199

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), !dbg !201

else:                                             ; preds = %entry
  br label %merge, !dbg !201

merge:                                            ; preds = %else
  %in_quotes = alloca i64, align 8, !dbg !202
  store i64 0, ptr %in_quotes, align 8, !dbg !202, !tbaa !5
    #dbg_declare(ptr %in_quotes, !195, !DIExpression(), !203)
  %i = alloca i64, align 8, !dbg !204
  store i64 0, ptr %i, align 8, !dbg !204, !tbaa !5
    #dbg_declare(ptr %i, !196, !DIExpression(), !205)
  br label %while.cond, !dbg !206

while.cond:                                       ; preds = %merge11, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !206, !tbaa !5
  %lt = icmp slt i64 %i2, %call, !dbg !206
  %lt.i64 = zext i1 %lt to i64, !dbg !206
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !206
  br i1 %cond3, label %while.body, label %while.end, !dbg !206

while.body:                                       ; preds = %while.cond
  %line4 = load i64, ptr %line, align 8, !dbg !207, !tbaa !5
  %i5 = load i64, ptr %i, align 8, !dbg !207, !tbaa !5
  %chr = call i64 @byte_at(i64 %line4, i64 %i5), !dbg !207
  %b = alloca i64, align 8, !dbg !207
  store i64 %chr, ptr %b, align 8, !dbg !207
    #dbg_declare(ptr %b, !197, !DIExpression(), !208)
  %eq6 = icmp eq i64 %chr, 34, !dbg !207
  %eq.i647 = zext i1 %eq6 to i64, !dbg !207
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !207
  br i1 %cond8, label %then9, label %else10, !dbg !207

while.end:                                        ; preds = %while.cond
  %line73 = load i64, ptr %line, align 8, !dbg !209, !tbaa !5
  %call74 = call i64 @toml_trim(i64 %line73), !dbg !209
  ret i64 %call74, !dbg !209

then9:                                            ; preds = %while.body
  %i12 = load i64, ptr %i, align 8, !dbg !207, !tbaa !5
  %gt = icmp sgt i64 %i12, 0, !dbg !207
  %gt.i64 = zext i1 %gt to i64, !dbg !207
  %cond13 = trunc i64 %gt.i64 to i1, !dbg !207
  br i1 %cond13, label %then14, label %else15, !dbg !207

else10:                                           ; preds = %while.body
  %eq52 = icmp eq i64 %chr, 35, !dbg !210
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !210
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !210
  br i1 %cond54, label %then55, label %else56, !dbg !210

merge11:                                          ; preds = %merge57, %merge16
  %ifval72 = phi i64 [ %ifval51, %merge16 ], [ %ifval71, %merge57 ], !dbg !211
  br label %while.cond, !dbg !211

then14:                                           ; preds = %then9
  %line17 = load i64, ptr %line, align 8, !dbg !207, !tbaa !5
  %i18 = load i64, ptr %i, align 8, !dbg !207, !tbaa !5
  %sub = sub i64 %i18, 1, !dbg !207
  %chr19 = call i64 @byte_at(i64 %line17, i64 %sub), !dbg !207
  %eq20 = icmp eq i64 %chr19, 92, !dbg !207
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !207
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !207
  br i1 %cond22, label %then23, label %else24, !dbg !207

else15:                                           ; preds = %then9
  %in_quotes43 = load i64, ptr %in_quotes, align 8, !dbg !212, !tbaa !5
  %cond44 = trunc i64 %in_quotes43 to i1, !dbg !212
  br i1 %cond44, label %then45, label %else46, !dbg !212

merge16:                                          ; preds = %merge47, %merge25
  %ifval51 = phi i64 [ %ifval42, %merge25 ], [ %add50, %merge47 ], !dbg !210
  br label %merge11, !dbg !210

then23:                                           ; preds = %then14
  %i26 = load i64, ptr %i, align 8, !dbg !213, !tbaa !5
  %add = add i64 %i26, 1, !dbg !213
  store i64 %add, ptr %i, align 8, !dbg !213, !tbaa !5
  %i27 = load i64, ptr %i, align 8, !dbg !213, !tbaa !5
  %lt28 = icmp slt i64 %i27, %call, !dbg !213
  %lt.i6429 = zext i1 %lt28 to i64, !dbg !213
  %cond30 = trunc i64 %lt.i6429 to i1, !dbg !213
  br i1 %cond30, label %then31, label %else32, !dbg !213

else24:                                           ; preds = %then14
  %in_quotes34 = load i64, ptr %in_quotes, align 8, !dbg !213, !tbaa !5
  %cond35 = trunc i64 %in_quotes34 to i1, !dbg !213
  br i1 %cond35, label %then36, label %else37, !dbg !213

merge25:                                          ; preds = %merge38, %merge33
  %ifval42 = phi i64 [ %ifval, %merge33 ], [ %add41, %merge38 ], !dbg !212
  br label %merge16, !dbg !212

then31:                                           ; preds = %then23
  br label %merge33, !dbg !213

else32:                                           ; preds = %then23
  br label %merge33, !dbg !213

merge33:                                          ; preds = %else32, %then31
  %ifval = phi i64 [ 0, %then31 ], [ 0, %else32 ], !dbg !213
  br label %merge25, !dbg !213

then36:                                           ; preds = %else24
  store i64 0, ptr %in_quotes, align 8, !dbg !214, !tbaa !5
  br label %merge38, !dbg !214

else37:                                           ; preds = %else24
  store i64 1, ptr %in_quotes, align 8, !dbg !215, !tbaa !5
  br label %merge38, !dbg !215

merge38:                                          ; preds = %else37, %then36
  %ifval39 = phi i64 [ 0, %then36 ], [ 1, %else37 ], !dbg !215
  %i40 = load i64, ptr %i, align 8, !dbg !212, !tbaa !5
  %add41 = add i64 %i40, 1, !dbg !212
  store i64 %add41, ptr %i, align 8, !dbg !212, !tbaa !5
  br label %merge25, !dbg !212

then45:                                           ; preds = %else15
  store i64 0, ptr %in_quotes, align 8, !dbg !216, !tbaa !5
  br label %merge47, !dbg !216

else46:                                           ; preds = %else15
  store i64 1, ptr %in_quotes, align 8, !dbg !217, !tbaa !5
  br label %merge47, !dbg !217

merge47:                                          ; preds = %else46, %then45
  %ifval48 = phi i64 [ 0, %then45 ], [ 1, %else46 ], !dbg !217
  %i49 = load i64, ptr %i, align 8, !dbg !210, !tbaa !5
  %add50 = add i64 %i49, 1, !dbg !210
  store i64 %add50, ptr %i, align 8, !dbg !210, !tbaa !5
  br label %merge16, !dbg !210

then55:                                           ; preds = %else10
  %in_quotes58 = load i64, ptr %in_quotes, align 8, !dbg !210, !tbaa !5
  %not.cmp = icmp eq i64 %in_quotes58, 0, !dbg !210
  %not = zext i1 %not.cmp to i64, !dbg !210
  %cond59 = trunc i64 %not to i1, !dbg !210
  br i1 %cond59, label %then60, label %else61, !dbg !210

else56:                                           ; preds = %else10
  %i69 = load i64, ptr %i, align 8, !dbg !211, !tbaa !5
  %add70 = add i64 %i69, 1, !dbg !211
  store i64 %add70, ptr %i, align 8, !dbg !211, !tbaa !5
  br label %merge57, !dbg !211

merge57:                                          ; preds = %else56, %merge62
  %ifval71 = phi i64 [ %add68, %merge62 ], [ %add70, %else56 ], !dbg !211
  br label %merge11, !dbg !211

then60:                                           ; preds = %then55
  %line63 = load i64, ptr %line, align 8, !dbg !218, !tbaa !5
  %i64 = load i64, ptr %i, align 8, !dbg !218, !tbaa !5
  %call65 = call i64 @slice(i64 %line63, i64 0, i64 %i64), !dbg !218
  %before = alloca i64, align 8, !dbg !218
  store i64 %call65, ptr %before, align 8, !dbg !218
    #dbg_declare(ptr %before, !198, !DIExpression(), !219)
  %call66 = call i64 @toml_trim(i64 %call65), !dbg !220
  ret i64 %call66, !dbg !220

else61:                                           ; preds = %then55
  br label %merge62, !dbg !220

merge62:                                          ; preds = %else61
  %i67 = load i64, ptr %i, align 8, !dbg !221, !tbaa !5
  %add68 = add i64 %i67, 1, !dbg !221
  store i64 %add68, ptr %i, align 8, !dbg !221, !tbaa !5
  br label %merge57, !dbg !221
}

define i64 @toml_parse_line(i64 %0) !dbg !222 {
entry:
  %line = alloca i64, align 8, !dbg !209
  store i64 %0, ptr %line, align 8, !dbg !209
  %line1 = load i64, ptr %line, align 8, !dbg !230, !tbaa !5
  %call = call i64 @toml_skip_comment(i64 %line1), !dbg !230
  %stripped = alloca i64, align 8, !dbg !230
  store i64 %call, ptr %stripped, align 8, !dbg !230
    #dbg_declare(ptr %stripped, !224, !DIExpression(), !231)
  %call2 = call i64 @len(i64 %call), !dbg !232
  %len = alloca i64, align 8, !dbg !232
  store i64 %call2, ptr %len, align 8, !dbg !232
    #dbg_declare(ptr %len, !225, !DIExpression(), !233)
  %eq = icmp eq i64 %call2, 0, !dbg !232
  %eq.i64 = zext i1 %eq to i64, !dbg !232
  %cond = trunc i64 %eq.i64 to i1, !dbg !232
  br i1 %cond, label %then, label %else, !dbg !232

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), !dbg !234

else:                                             ; preds = %entry
  br label %merge, !dbg !234

merge:                                            ; preds = %else
  %in_quotes = alloca i64, align 8, !dbg !235
  store i64 0, ptr %in_quotes, align 8, !dbg !235, !tbaa !5
    #dbg_declare(ptr %in_quotes, !226, !DIExpression(), !236)
  %eq_pos = alloca i64, align 8, !dbg !237
  store i64 -1, ptr %eq_pos, align 8, !dbg !237, !tbaa !5
    #dbg_declare(ptr %eq_pos, !227, !DIExpression(), !238)
  %i = alloca i64, align 8, !dbg !239
  store i64 0, ptr %i, align 8, !dbg !239
  br label %for.cond, !dbg !239

for.cond:                                         ; preds = %for.inc, %merge
  %i3 = load i64, ptr %i, align 8, !dbg !239
  %cmp = icmp slt i64 %i3, %call2, !dbg !239
  br i1 %cmp, label %for.body, label %for.end, !dbg !239

for.body:                                         ; preds = %for.cond
  %i4 = load i64, ptr %i, align 8, !dbg !240, !tbaa !5
  %chr = call i64 @byte_at(i64 %call, i64 %i4), !dbg !240
  %b = alloca i64, align 8, !dbg !240
  store i64 %chr, ptr %b, align 8, !dbg !240
    #dbg_declare(ptr %b, !228, !DIExpression(), !241)
  %eq5 = icmp eq i64 %chr, 34, !dbg !240
  %eq.i646 = zext i1 %eq5 to i64, !dbg !240
  %cond7 = trunc i64 %eq.i646 to i1, !dbg !240
  br i1 %cond7, label %then8, label %else9, !dbg !240

for.inc:                                          ; preds = %merge10
  %i.cur = load i64, ptr %i, align 8, !dbg !242
  %i.next = add i64 %i.cur, 1, !dbg !242
  store i64 %i.next, ptr %i, align 8, !dbg !242
  br label %for.cond, !dbg !242

for.end:                                          ; preds = %for.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), !dbg !243

then8:                                            ; preds = %for.body
  %in_quotes11 = load i64, ptr %in_quotes, align 8, !dbg !240, !tbaa !5
  %cond12 = trunc i64 %in_quotes11 to i1, !dbg !240
  br i1 %cond12, label %then13, label %else14, !dbg !240

else9:                                            ; preds = %for.body
  %eq16 = icmp eq i64 %chr, 61, !dbg !244
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !244
  %cond18 = trunc i64 %eq.i6417 to i1, !dbg !244
  br i1 %cond18, label %then19, label %else20, !dbg !244

merge10:                                          ; preds = %merge21, %merge15
  %ifval38 = phi i64 [ %ifval, %merge15 ], [ %ifval37, %merge21 ], !dbg !242
  br label %for.inc, !dbg !242

then13:                                           ; preds = %then8
  store i64 0, ptr %in_quotes, align 8, !dbg !245, !tbaa !5
  br label %merge15, !dbg !245

else14:                                           ; preds = %then8
  store i64 1, ptr %in_quotes, align 8, !dbg !244, !tbaa !5
  br label %merge15, !dbg !244

merge15:                                          ; preds = %else14, %then13
  %ifval = phi i64 [ 0, %then13 ], [ 1, %else14 ], !dbg !244
  br label %merge10, !dbg !244

then19:                                           ; preds = %else9
  %in_quotes22 = load i64, ptr %in_quotes, align 8, !dbg !244, !tbaa !5
  %not.cmp = icmp eq i64 %in_quotes22, 0, !dbg !244
  %not = zext i1 %not.cmp to i64, !dbg !244
  %cond23 = trunc i64 %not to i1, !dbg !244
  br i1 %cond23, label %then24, label %else25, !dbg !244

else20:                                           ; preds = %else9
  br label %merge21, !dbg !242

merge21:                                          ; preds = %else20, %merge26
  %ifval37 = phi i64 [ %ifval36, %merge26 ], [ 0, %else20 ], !dbg !242
  br label %merge10, !dbg !242

then24:                                           ; preds = %then19
  %i27 = load i64, ptr %i, align 8, !dbg !246, !tbaa !5
  store i64 %i27, ptr %eq_pos, align 8, !dbg !246, !tbaa !5
  %eq_pos28 = load i64, ptr %eq_pos, align 8, !dbg !246, !tbaa !5
  %ge = icmp sge i64 %eq_pos28, 0, !dbg !246
  %ge.i64 = zext i1 %ge to i64, !dbg !246
  %cond29 = trunc i64 %ge.i64 to i1, !dbg !246
  br i1 %cond29, label %then30, label %else31, !dbg !246

else25:                                           ; preds = %then19
  br label %merge26, !dbg !242

merge26:                                          ; preds = %else25, %merge32
  %ifval36 = phi i64 [ 0, %merge32 ], [ 0, %else25 ], !dbg !242
  br label %merge21, !dbg !242

then30:                                           ; preds = %then24
  %eq_pos33 = load i64, ptr %eq_pos, align 8, !dbg !247, !tbaa !5
  %add = add i64 %eq_pos33, 1, !dbg !247
  %call34 = call i64 @slice(i64 %call, i64 %add, i64 %call2), !dbg !247
  %raw_val = alloca i64, align 8, !dbg !247
  store i64 %call34, ptr %raw_val, align 8, !dbg !247
    #dbg_declare(ptr %raw_val, !229, !DIExpression(), !248)
  %call35 = call i64 @toml_trim(i64 %call34), !dbg !242
  ret i64 %call35, !dbg !242

else31:                                           ; preds = %then24
  br label %merge32, !dbg !242

merge32:                                          ; preds = %else31
  br label %merge26, !dbg !242
}

define i64 @toml_extract_section_name(i64 %0) !dbg !249 {
entry:
  %line = alloca i64, align 8, !dbg !243
  store i64 %0, ptr %line, align 8, !dbg !243
  %line1 = load i64, ptr %line, align 8, !dbg !255, !tbaa !5
  %call = call i64 @toml_trim(i64 %line1), !dbg !255
  %trimmed = alloca i64, align 8, !dbg !255
  store i64 %call, ptr %trimmed, align 8, !dbg !255
    #dbg_declare(ptr %trimmed, !251, !DIExpression(), !256)
  %call2 = call i64 @len(i64 %call), !dbg !257
  %len = alloca i64, align 8, !dbg !257
  store i64 %call2, ptr %len, align 8, !dbg !257
    #dbg_declare(ptr %len, !252, !DIExpression(), !258)
  %lt = icmp slt i64 %call2, 3, !dbg !257
  %lt.i64 = zext i1 %lt to i64, !dbg !257
  %cond = trunc i64 %lt.i64 to i1, !dbg !257
  br i1 %cond, label %then, label %else, !dbg !257

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), !dbg !259

else:                                             ; preds = %entry
  br label %merge, !dbg !259

merge:                                            ; preds = %else
  %chr = call i64 @byte_at(i64 %call, i64 0), !dbg !259
  %eq = icmp eq i64 %chr, 91, !dbg !259
  %eq.i64 = zext i1 %eq to i64, !dbg !259
  %cond3 = trunc i64 %eq.i64 to i1, !dbg !259
  br i1 %cond3, label %then4, label %else5, !dbg !259

then4:                                            ; preds = %merge
  %ge = icmp sge i64 %call2, 4, !dbg !259
  %ge.i64 = zext i1 %ge to i64, !dbg !259
  %cond7 = trunc i64 %ge.i64 to i1, !dbg !259
  br i1 %cond7, label %then8, label %else9, !dbg !259

else5:                                            ; preds = %merge
  br label %merge6, !dbg !260

merge6:                                           ; preds = %else5, %merge44
  %ifval49 = phi i64 [ 0, %merge44 ], [ 0, %else5 ], !dbg !260
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), !dbg !261

then8:                                            ; preds = %then4
  %chr11 = call i64 @byte_at(i64 %call, i64 1), !dbg !259
  %eq12 = icmp eq i64 %chr11, 91, !dbg !259
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !259
  %cond14 = trunc i64 %eq.i6413 to i1, !dbg !259
  br i1 %cond14, label %then15, label %else16, !dbg !259

else9:                                            ; preds = %then4
  br label %merge10, !dbg !262

merge10:                                          ; preds = %else9, %merge17
  %ifval36 = phi i64 [ 0, %merge17 ], [ 0, %else9 ], !dbg !262
  %sub37 = sub i64 %call2, 1, !dbg !262
  %chr38 = call i64 @byte_at(i64 %call, i64 %sub37), !dbg !262
  %eq39 = icmp eq i64 %chr38, 93, !dbg !262
  %eq.i6440 = zext i1 %eq39 to i64, !dbg !262
  %cond41 = trunc i64 %eq.i6440 to i1, !dbg !262
  br i1 %cond41, label %then42, label %else43, !dbg !262

then15:                                           ; preds = %then8
  %sub = sub i64 %call2, 1, !dbg !259
  %chr18 = call i64 @byte_at(i64 %call, i64 %sub), !dbg !259
  %eq19 = icmp eq i64 %chr18, 93, !dbg !259
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !259
  %cond21 = trunc i64 %eq.i6420 to i1, !dbg !259
  br i1 %cond21, label %then22, label %else23, !dbg !259

else16:                                           ; preds = %then8
  br label %merge17, !dbg !262

merge17:                                          ; preds = %else16
  br label %merge10, !dbg !262

then22:                                           ; preds = %then15
  %sub25 = sub i64 %call2, 2, !dbg !259
  %chr26 = call i64 @byte_at(i64 %call, i64 %sub25), !dbg !259
  %eq27 = icmp eq i64 %chr26, 93, !dbg !259
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !259
  %cond29 = trunc i64 %eq.i6428 to i1, !dbg !259
  br i1 %cond29, label %then30, label %else31, !dbg !259

else23:                                           ; preds = %then15
  br label %merge24, !dbg !263

merge24:                                          ; preds = %else23, %merge32
  %ifval = phi i64 [ 0, %merge32 ], [ 0, %else23 ], !dbg !263
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), !dbg !262

then30:                                           ; preds = %then22
  %sub33 = sub i64 %call2, 2, !dbg !264
  %call34 = call i64 @slice(i64 %call, i64 2, i64 %sub33), !dbg !264
  %inner = alloca i64, align 8, !dbg !264
  store i64 %call34, ptr %inner, align 8, !dbg !264
    #dbg_declare(ptr %inner, !253, !DIExpression(), !265)
  %call35 = call i64 @toml_trim(i64 %call34), !dbg !263
  ret i64 %call35, !dbg !263

else31:                                           ; preds = %then22
  br label %merge32, !dbg !263

merge32:                                          ; preds = %else31
  br label %merge24, !dbg !263

then42:                                           ; preds = %merge10
  %sub45 = sub i64 %call2, 1, !dbg !266
  %call46 = call i64 @slice(i64 %call, i64 1, i64 %sub45), !dbg !266
  %inner47 = alloca i64, align 8, !dbg !266
  store i64 %call46, ptr %inner47, align 8, !dbg !266
    #dbg_declare(ptr %inner47, !254, !DIExpression(), !267)
  %call48 = call i64 @toml_trim(i64 %call46), !dbg !260
  ret i64 %call48, !dbg !260

else43:                                           ; preds = %merge10
  br label %merge44, !dbg !260

merge44:                                          ; preds = %else43
  br label %merge6, !dbg !260
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/encoding/toml.vl", directory: ".")
!2 = distinct !DISubprogram(name: "toml_is_alpha", linkageName: "toml_is_alpha", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 11, column: 22, scope: !2)
!10 = !DILocation(line: 14, column: 23, scope: !2)
!11 = !DILocation(line: 16, column: 5, scope: !2)
!12 = distinct !DISubprogram(name: "toml_is_digit", linkageName: "toml_is_digit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 22, column: 22, scope: !12)
!14 = !DILocation(line: 24, column: 5, scope: !12)
!15 = distinct !DISubprogram(name: "toml_is_bare_key_char", linkageName: "toml_is_bare_key_char", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!16 = !DILocation(line: 29, column: 27, scope: !15)
!17 = !DILocation(line: 30, column: 27, scope: !15)
!18 = !DILocation(line: 31, column: 18, scope: !15)
!19 = !DILocation(line: 32, column: 18, scope: !15)
!20 = !DILocation(line: 33, column: 5, scope: !15)
!21 = distinct !DISubprogram(name: "toml_is_ws", linkageName: "toml_is_ws", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!22 = !DILocation(line: 38, column: 18, scope: !21)
!23 = !DILocation(line: 39, column: 17, scope: !21)
!24 = !DILocation(line: 40, column: 5, scope: !21)
!25 = distinct !DISubprogram(name: "toml_byte_chr", linkageName: "toml_byte_chr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !26)
!26 = !{!27, !29, !30}
!27 = !DILocalVariable(name: "lo", scope: !25, file: !1, line: 45, type: !28)
!28 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!29 = !DILocalVariable(name: "hi", scope: !25, file: !1, line: 46, type: !28)
!30 = !DILocalVariable(name: "qr", scope: !25, file: !1, line: 54, type: !28)
!31 = !DILocation(line: 45, column: 5, scope: !25)
!32 = !DILocation(line: 45, scope: !25)
!33 = !DILocation(line: 46, column: 5, scope: !25)
!34 = !DILocation(line: 46, scope: !25)
!35 = !DILocation(line: 47, column: 19, scope: !25)
!36 = !DILocation(line: 48, column: 19, scope: !25)
!37 = !DILocation(line: 49, column: 20, scope: !25)
!38 = !DILocation(line: 50, column: 20, scope: !25)
!39 = !DILocation(line: 51, column: 20, scope: !25)
!40 = !DILocation(line: 52, column: 20, scope: !25)
!41 = !DILocation(line: 54, column: 9, scope: !25)
!42 = !DILocation(line: 54, scope: !25)
!43 = !DILocation(line: 57, column: 9, scope: !25)
!44 = !DILocation(line: 61, column: 13, scope: !25)
!45 = !DILocation(line: 64, column: 5, scope: !25)
!46 = distinct !DISubprogram(name: "toml_i64_to_str", linkageName: "toml_i64_to_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !47)
!47 = !{!48, !49, !50, !51, !52, !53}
!48 = !DILocalVariable(name: "digits", scope: !46, file: !1, line: 70, type: !28)
!49 = !DILocalVariable(name: "result", scope: !46, file: !1, line: 71, type: !28)
!50 = !DILocalVariable(name: "v", scope: !46, file: !1, line: 72, type: !28)
!51 = !DILocalVariable(name: "is_neg", scope: !46, file: !1, line: 73, type: !28)
!52 = !DILocalVariable(name: "d", scope: !46, file: !1, line: 79, type: !28)
!53 = !DILocalVariable(name: "ch", scope: !46, file: !1, line: 80, type: !28)
!54 = !DILocation(line: 69, column: 19, scope: !46)
!55 = !DILocation(line: 70, column: 5, scope: !46)
!56 = !DILocation(line: 70, scope: !46)
!57 = !DILocation(line: 71, column: 5, scope: !46)
!58 = !DILocation(line: 71, scope: !46)
!59 = !DILocation(line: 72, column: 5, scope: !46)
!60 = !DILocation(line: 72, scope: !46)
!61 = !DILocation(line: 73, column: 5, scope: !46)
!62 = !DILocation(line: 73, scope: !46)
!63 = !DILocation(line: 75, column: 16, scope: !46)
!64 = !DILocation(line: 76, column: 11, scope: !46)
!65 = !DILocation(line: 78, column: 5, scope: !46)
!66 = !DILocation(line: 79, column: 9, scope: !46)
!67 = !DILocation(line: 79, scope: !46)
!68 = !DILocation(line: 80, column: 9, scope: !46)
!69 = !DILocation(line: 80, scope: !46)
!70 = !DILocation(line: 81, column: 16, scope: !46)
!71 = !DILocation(line: 82, column: 11, scope: !46)
!72 = !DILocation(line: 85, column: 16, scope: !46)
!73 = !DILocation(line: 87, column: 5, scope: !46)
!74 = distinct !DISubprogram(name: "toml_skip_ws", linkageName: "toml_skip_ws", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !75)
!75 = !{!76}
!76 = !DILocalVariable(name: "i", scope: !74, file: !1, line: 92, type: !28)
!77 = !DILocation(line: 92, column: 5, scope: !74)
!78 = !DILocation(line: 92, scope: !74)
!79 = !DILocation(line: 93, column: 5, scope: !74)
!80 = !DILocation(line: 99, column: 5, scope: !74)
!81 = !DILocation(line: 95, column: 13, scope: !74)
!82 = !DILocation(line: 97, column: 11, scope: !74)
!83 = distinct !DISubprogram(name: "toml_trim", linkageName: "toml_trim", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !84)
!84 = !{!85, !86, !87}
!85 = !DILocalVariable(name: "len", scope: !83, file: !1, line: 104, type: !28)
!86 = !DILocalVariable(name: "start", scope: !83, file: !1, line: 106, type: !28)
!87 = !DILocalVariable(name: "end", scope: !83, file: !1, line: 108, type: !28)
!88 = !DILocation(line: 104, column: 5, scope: !83)
!89 = !DILocation(line: 104, scope: !83)
!90 = !DILocation(line: 105, column: 19, scope: !83)
!91 = !DILocation(line: 106, column: 5, scope: !83)
!92 = !DILocation(line: 106, scope: !83)
!93 = !DILocation(line: 107, column: 23, scope: !83)
!94 = !DILocation(line: 108, column: 5, scope: !83)
!95 = !DILocation(line: 108, scope: !83)
!96 = !DILocation(line: 109, column: 5, scope: !83)
!97 = !DILocation(line: 115, column: 5, scope: !83)
!98 = !DILocation(line: 111, column: 13, scope: !83)
!99 = !DILocation(line: 113, column: 13, scope: !83)
!100 = distinct !DISubprogram(name: "toml_escape_string", linkageName: "toml_escape_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !101)
!101 = !{!102, !103, !104, !105, !106, !107}
!102 = !DILocalVariable(name: "len", scope: !100, file: !1, line: 123, type: !28)
!103 = !DILocalVariable(name: "result", scope: !100, file: !1, line: 125, type: !28)
!104 = !DILocalVariable(name: "b", scope: !100, file: !1, line: 127, type: !28)
!105 = !DILocalVariable(name: "bslash", scope: !100, file: !1, line: 133, type: !28)
!106 = !DILocalVariable(name: "dquote", scope: !100, file: !1, line: 134, type: !28)
!107 = !DILocalVariable(name: "ch", scope: !100, file: !1, line: 152, type: !28)
!108 = !DILocation(line: 123, column: 5, scope: !100)
!109 = !DILocation(line: 123, scope: !100)
!110 = !DILocation(line: 124, column: 19, scope: !100)
!111 = !DILocation(line: 125, column: 5, scope: !100)
!112 = !DILocation(line: 125, scope: !100)
!113 = !DILocation(line: 126, column: 5, scope: !100)
!114 = !DILocation(line: 127, column: 9, scope: !100)
!115 = !DILocation(line: 127, scope: !100)
!116 = !DILocation(line: 153, column: 20, scope: !100)
!117 = !DILocation(line: 156, column: 5, scope: !100)
!118 = !DILocation(line: 130, column: 20, scope: !100)
!119 = !DILocation(line: 133, column: 13, scope: !100)
!120 = !DILocation(line: 133, scope: !100)
!121 = !DILocation(line: 134, column: 13, scope: !100)
!122 = !DILocation(line: 134, scope: !100)
!123 = !DILocation(line: 135, column: 20, scope: !100)
!124 = !DILocation(line: 138, column: 20, scope: !100)
!125 = !DILocation(line: 141, column: 20, scope: !100)
!126 = !DILocation(line: 144, column: 20, scope: !100)
!127 = !DILocation(line: 147, column: 20, scope: !100)
!128 = !DILocation(line: 150, column: 20, scope: !100)
!129 = !DILocation(line: 152, column: 13, scope: !100)
!130 = !DILocation(line: 152, scope: !100)
!131 = distinct !DISubprogram(name: "toml_format_string", linkageName: "toml_format_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !132)
!132 = !{!133, !134}
!133 = !DILocalVariable(name: "escaped", scope: !131, file: !1, line: 161, type: !28)
!134 = !DILocalVariable(name: "dq", scope: !131, file: !1, line: 162, type: !28)
!135 = !DILocation(line: 161, column: 5, scope: !131)
!136 = !DILocation(line: 161, scope: !131)
!137 = !DILocation(line: 162, column: 5, scope: !131)
!138 = !DILocation(line: 162, scope: !131)
!139 = !DILocation(line: 163, column: 5, scope: !131)
!140 = distinct !DISubprogram(name: "toml_format_number", linkageName: "toml_format_number", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!141 = !DILocation(line: 168, column: 5, scope: !140)
!142 = distinct !DISubprogram(name: "toml_format_bool", linkageName: "toml_format_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!143 = !DILocation(line: 173, column: 14, scope: !142)
!144 = !DILocation(line: 174, column: 5, scope: !142)
!145 = distinct !DISubprogram(name: "toml_format_kv", linkageName: "toml_format_kv", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !146)
!146 = !{!147}
!147 = !DILocalVariable(name: "qk", scope: !145, file: !1, line: 179, type: !28)
!148 = !DILocation(line: 179, column: 5, scope: !145)
!149 = !DILocation(line: 179, scope: !145)
!150 = !DILocation(line: 180, column: 5, scope: !145)
!151 = distinct !DISubprogram(name: "toml_quote_key", linkageName: "toml_quote_key", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!152 = !DILocation(line: 205, column: 5, scope: !153)
!153 = distinct !DISubprogram(name: "toml_is_bare_key", linkageName: "toml_is_bare_key", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !154)
!154 = !{!155}
!155 = !DILocalVariable(name: "len", scope: !153, file: !1, line: 198, type: !28)
!156 = !DILocation(line: 211, column: 9, scope: !151)
!157 = !DILocation(line: 213, column: 5, scope: !151)
!158 = distinct !DISubprogram(name: "toml_format_section", linkageName: "toml_format_section", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!159 = !DILocation(line: 185, column: 5, scope: !158)
!160 = distinct !DISubprogram(name: "toml_format_array_section", linkageName: "toml_format_array_section", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!161 = !DILocation(line: 190, column: 5, scope: !160)
!162 = !DILocation(line: 198, column: 5, scope: !153)
!163 = !DILocation(line: 198, scope: !153)
!164 = !DILocation(line: 199, column: 19, scope: !153)
!165 = !DILocation(line: 200, column: 5, scope: !153)
!166 = !DILocation(line: 202, column: 13, scope: !153)
!167 = distinct !DISubprogram(name: "toml_validate_key", linkageName: "toml_validate_key", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !168)
!168 = !{!169}
!169 = !DILocalVariable(name: "len", scope: !167, file: !1, line: 219, type: !28)
!170 = !DILocation(line: 219, column: 5, scope: !167)
!171 = !DILocation(line: 219, scope: !167)
!172 = !DILocation(line: 220, column: 19, scope: !167)
!173 = !DILocation(line: 222, column: 32, scope: !167)
!174 = !DILocation(line: 227, column: 17, scope: !167)
!175 = !DILocation(line: 231, column: 5, scope: !167)
!176 = distinct !DISubprogram(name: "toml_is_comment", linkageName: "toml_is_comment", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !177)
!177 = !{!178}
!178 = !DILocalVariable(name: "trimmed", scope: !176, file: !1, line: 238, type: !28)
!179 = !DILocation(line: 238, column: 5, scope: !176)
!180 = !DILocation(line: 238, scope: !176)
!181 = !DILocation(line: 239, column: 29, scope: !176)
!182 = !DILocation(line: 240, column: 27, scope: !176)
!183 = !DILocation(line: 241, column: 5, scope: !176)
!184 = distinct !DISubprogram(name: "toml_is_section", linkageName: "toml_is_section", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !185)
!185 = !{!186}
!186 = !DILocalVariable(name: "trimmed", scope: !184, file: !1, line: 246, type: !28)
!187 = !DILocation(line: 246, column: 5, scope: !184)
!188 = !DILocation(line: 246, scope: !184)
!189 = !DILocation(line: 247, column: 29, scope: !184)
!190 = !DILocation(line: 248, column: 27, scope: !184)
!191 = !DILocation(line: 249, column: 5, scope: !184)
!192 = distinct !DISubprogram(name: "toml_skip_comment", linkageName: "toml_skip_comment", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !193)
!193 = !{!194, !195, !196, !197, !198}
!194 = !DILocalVariable(name: "len", scope: !192, file: !1, line: 255, type: !28)
!195 = !DILocalVariable(name: "in_quotes", scope: !192, file: !1, line: 257, type: !28)
!196 = !DILocalVariable(name: "i", scope: !192, file: !1, line: 258, type: !28)
!197 = !DILocalVariable(name: "b", scope: !192, file: !1, line: 260, type: !28)
!198 = !DILocalVariable(name: "before", scope: !192, file: !1, line: 290, type: !28)
!199 = !DILocation(line: 255, column: 5, scope: !192)
!200 = !DILocation(line: 255, scope: !192)
!201 = !DILocation(line: 256, column: 19, scope: !192)
!202 = !DILocation(line: 257, column: 5, scope: !192)
!203 = !DILocation(line: 257, scope: !192)
!204 = !DILocation(line: 258, column: 5, scope: !192)
!205 = !DILocation(line: 258, scope: !192)
!206 = !DILocation(line: 259, column: 5, scope: !192)
!207 = !DILocation(line: 260, column: 9, scope: !192)
!208 = !DILocation(line: 260, scope: !192)
!209 = !DILocation(line: 298, column: 5, scope: !192)
!210 = !DILocation(line: 285, column: 19, scope: !192)
!211 = !DILocation(line: 295, column: 15, scope: !192)
!212 = !DILocation(line: 277, column: 23, scope: !192)
!213 = !DILocation(line: 266, column: 23, scope: !192)
!214 = !DILocation(line: 273, column: 35, scope: !192)
!215 = !DILocation(line: 275, column: 35, scope: !192)
!216 = !DILocation(line: 281, column: 31, scope: !192)
!217 = !DILocation(line: 283, column: 31, scope: !192)
!218 = !DILocation(line: 290, column: 17, scope: !192)
!219 = !DILocation(line: 290, scope: !192)
!220 = !DILocation(line: 291, column: 17, scope: !192)
!221 = !DILocation(line: 293, column: 15, scope: !192)
!222 = distinct !DISubprogram(name: "toml_parse_line", linkageName: "toml_parse_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !223)
!223 = !{!224, !225, !226, !227, !228, !229}
!224 = !DILocalVariable(name: "stripped", scope: !222, file: !1, line: 304, type: !28)
!225 = !DILocalVariable(name: "len", scope: !222, file: !1, line: 305, type: !28)
!226 = !DILocalVariable(name: "in_quotes", scope: !222, file: !1, line: 308, type: !28)
!227 = !DILocalVariable(name: "eq_pos", scope: !222, file: !1, line: 309, type: !28)
!228 = !DILocalVariable(name: "b", scope: !222, file: !1, line: 311, type: !28)
!229 = !DILocalVariable(name: "raw_val", scope: !222, file: !1, line: 326, type: !28)
!230 = !DILocation(line: 304, column: 5, scope: !222)
!231 = !DILocation(line: 304, scope: !222)
!232 = !DILocation(line: 305, column: 5, scope: !222)
!233 = !DILocation(line: 305, scope: !222)
!234 = !DILocation(line: 306, column: 19, scope: !222)
!235 = !DILocation(line: 308, column: 5, scope: !222)
!236 = !DILocation(line: 308, scope: !222)
!237 = !DILocation(line: 309, column: 5, scope: !222)
!238 = !DILocation(line: 309, scope: !222)
!239 = !DILocation(line: 310, column: 5, scope: !222)
!240 = !DILocation(line: 311, column: 9, scope: !222)
!241 = !DILocation(line: 311, scope: !222)
!242 = !DILocation(line: 327, column: 21, scope: !222)
!243 = !DILocation(line: 332, column: 5, scope: !222)
!244 = !DILocation(line: 316, column: 27, scope: !222)
!245 = !DILocation(line: 314, column: 27, scope: !222)
!246 = !DILocation(line: 320, column: 24, scope: !222)
!247 = !DILocation(line: 326, column: 21, scope: !222)
!248 = !DILocation(line: 326, scope: !222)
!249 = distinct !DISubprogram(name: "toml_extract_section_name", linkageName: "toml_extract_section_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !250)
!250 = !{!251, !252, !253, !254}
!251 = !DILocalVariable(name: "trimmed", scope: !249, file: !1, line: 338, type: !28)
!252 = !DILocalVariable(name: "len", scope: !249, file: !1, line: 339, type: !28)
!253 = !DILocalVariable(name: "inner", scope: !249, file: !1, line: 348, type: !28)
!254 = !DILocalVariable(name: "inner", scope: !249, file: !1, line: 357, type: !28)
!255 = !DILocation(line: 338, column: 5, scope: !249)
!256 = !DILocation(line: 338, scope: !249)
!257 = !DILocation(line: 339, column: 5, scope: !249)
!258 = !DILocation(line: 339, scope: !249)
!259 = !DILocation(line: 340, column: 18, scope: !249)
!260 = !DILocation(line: 358, column: 13, scope: !249)
!261 = !DILocation(line: 361, column: 5, scope: !249)
!262 = !DILocation(line: 352, column: 17, scope: !249)
!263 = !DILocation(line: 349, column: 25, scope: !249)
!264 = !DILocation(line: 348, column: 25, scope: !249)
!265 = !DILocation(line: 348, scope: !249)
!266 = !DILocation(line: 357, column: 13, scope: !249)
!267 = !DILocation(line: 357, scope: !249)
