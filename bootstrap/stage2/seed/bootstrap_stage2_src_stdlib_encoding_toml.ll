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

declare void @println(ptr)

define internal i1 @toml_is_alpha(i64 %0) !dbg !2 {
entry:
  %b = alloca i64, align 8
  store i64 %0, ptr %b, align 8
  %b1 = load i64, ptr %b, align 8
  %ge = icmp sge i64 %b1, 65
  %ge.i64 = zext i1 %ge to i64
  %cond = trunc i64 %ge.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8
  %le = icmp sle i64 %b2, 90
  %le.i64 = zext i1 %le to i64
  %cond3 = trunc i64 %le.i64 to i1
  br i1 %cond3, label %then4, label %else5

else:                                             ; preds = %entry
  br label %merge, !dbg !5

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !5
  %b7 = load i64, ptr %b, align 8, !dbg !5
  %ge8 = icmp sge i64 %b7, 97, !dbg !5
  %ge.i649 = zext i1 %ge8 to i64, !dbg !5
  %cond10 = trunc i64 %ge.i649 to i1, !dbg !5
  br i1 %cond10, label %then11, label %else12, !dbg !5

then4:                                            ; preds = %then
  ret i1 true, !dbg !5

else5:                                            ; preds = %then
  br label %merge6, !dbg !5

merge6:                                           ; preds = %else5
  br label %merge, !dbg !5

then11:                                           ; preds = %merge
  %b14 = load i64, ptr %b, align 8, !dbg !5
  %le15 = icmp sle i64 %b14, 122, !dbg !5
  %le.i6416 = zext i1 %le15 to i64, !dbg !5
  %cond17 = trunc i64 %le.i6416 to i1, !dbg !5
  br i1 %cond17, label %then18, label %else19, !dbg !5

else12:                                           ; preds = %merge
  br label %merge13, !dbg !6

merge13:                                          ; preds = %else12, %merge20
  %ifval21 = phi i64 [ 0, %merge20 ], [ 0, %else12 ], !dbg !6
  ret i1 false, !dbg !7

then18:                                           ; preds = %then11
  ret i1 true, !dbg !6

else19:                                           ; preds = %then11
  br label %merge20, !dbg !6

merge20:                                          ; preds = %else19
  br label %merge13, !dbg !6
}

define internal i1 @toml_is_digit(i64 %0) !dbg !8 {
entry:
  %b = alloca i64, align 8, !dbg !7
  store i64 %0, ptr %b, align 8, !dbg !7
  %b1 = load i64, ptr %b, align 8, !dbg !7
  %ge = icmp sge i64 %b1, 48, !dbg !7
  %ge.i64 = zext i1 %ge to i64, !dbg !7
  %cond = trunc i64 %ge.i64 to i1, !dbg !7
  br i1 %cond, label %then, label %else, !dbg !7

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !7
  %le = icmp sle i64 %b2, 57, !dbg !7
  %le.i64 = zext i1 %le to i64, !dbg !7
  %cond3 = trunc i64 %le.i64 to i1, !dbg !7
  br i1 %cond3, label %then4, label %else5, !dbg !7

else:                                             ; preds = %entry
  br label %merge, !dbg !9

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !9
  ret i1 false, !dbg !10

then4:                                            ; preds = %then
  ret i1 true, !dbg !9

else5:                                            ; preds = %then
  br label %merge6, !dbg !9

merge6:                                           ; preds = %else5
  br label %merge, !dbg !9
}

define internal i1 @toml_is_bare_key_char(i64 %0) !dbg !11 {
entry:
  %b = alloca i64, align 8, !dbg !10
  store i64 %0, ptr %b, align 8, !dbg !10
  %b1 = load i64, ptr %b, align 8, !dbg !10
  %call = call i1 @toml_is_alpha(i64 %b1), !dbg !10
  %p.i64 = zext i1 %call to i64, !dbg !10
  %cond = trunc i64 %p.i64 to i1, !dbg !10
  br i1 %cond, label %then, label %else, !dbg !10

then:                                             ; preds = %entry
  ret i1 true, !dbg !12

else:                                             ; preds = %entry
  br label %merge, !dbg !12

merge:                                            ; preds = %else
  %b2 = load i64, ptr %b, align 8, !dbg !12
  %call3 = call i1 @toml_is_digit(i64 %b2), !dbg !12
  %p.i644 = zext i1 %call3 to i64, !dbg !12
  %cond5 = trunc i64 %p.i644 to i1, !dbg !12
  br i1 %cond5, label %then6, label %else7, !dbg !12

then6:                                            ; preds = %merge
  ret i1 true, !dbg !13

else7:                                            ; preds = %merge
  br label %merge8, !dbg !13

merge8:                                           ; preds = %else7
  %b9 = load i64, ptr %b, align 8, !dbg !13
  %eq = icmp eq i64 %b9, 45, !dbg !13
  %eq.i64 = zext i1 %eq to i64, !dbg !13
  %cond10 = trunc i64 %eq.i64 to i1, !dbg !13
  br i1 %cond10, label %then11, label %else12, !dbg !13

then11:                                           ; preds = %merge8
  ret i1 true, !dbg !14

else12:                                           ; preds = %merge8
  br label %merge13, !dbg !14

merge13:                                          ; preds = %else12
  %b14 = load i64, ptr %b, align 8, !dbg !14
  %eq15 = icmp eq i64 %b14, 95, !dbg !14
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !14
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !14
  br i1 %cond17, label %then18, label %else19, !dbg !14

then18:                                           ; preds = %merge13
  ret i1 true, !dbg !15

else19:                                           ; preds = %merge13
  br label %merge20, !dbg !15

merge20:                                          ; preds = %else19
  ret i1 false, !dbg !16
}

define internal i1 @toml_is_ws(i64 %0) !dbg !17 {
entry:
  %b = alloca i64, align 8, !dbg !16
  store i64 %0, ptr %b, align 8, !dbg !16
  %b1 = load i64, ptr %b, align 8, !dbg !16
  %eq = icmp eq i64 %b1, 32, !dbg !16
  %eq.i64 = zext i1 %eq to i64, !dbg !16
  %cond = trunc i64 %eq.i64 to i1, !dbg !16
  br i1 %cond, label %then, label %else, !dbg !16

then:                                             ; preds = %entry
  ret i1 true, !dbg !18

else:                                             ; preds = %entry
  br label %merge, !dbg !18

merge:                                            ; preds = %else
  %b2 = load i64, ptr %b, align 8, !dbg !18
  %eq3 = icmp eq i64 %b2, 9, !dbg !18
  %eq.i644 = zext i1 %eq3 to i64, !dbg !18
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !18
  br i1 %cond5, label %then6, label %else7, !dbg !18

then6:                                            ; preds = %merge
  ret i1 true, !dbg !19

else7:                                            ; preds = %merge
  br label %merge8, !dbg !19

merge8:                                           ; preds = %else7
  ret i1 false, !dbg !20
}

define internal ptr @toml_byte_chr(i64 %0) !dbg !21 {
entry:
  %val = alloca i64, align 8, !dbg !20
  store i64 %0, ptr %val, align 8, !dbg !20
  %lo = alloca i64, align 8, !dbg !27
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %lo, align 8, !dbg !27
    #dbg_declare(ptr %lo, !23, !DIExpression(), !28)
  %hi = alloca i64, align 8, !dbg !29
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [93 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %hi, align 8, !dbg !29
    #dbg_declare(ptr %hi, !25, !DIExpression(), !30)
  %val1 = load i64, ptr %val, align 8, !dbg !29
  %eq = icmp eq i64 %val1, 0, !dbg !29
  %eq.i64 = zext i1 %eq to i64, !dbg !29
  %cond = trunc i64 %eq.i64 to i1, !dbg !29
  br i1 %cond, label %then, label %else, !dbg !29

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !31

else:                                             ; preds = %entry
  br label %merge, !dbg !31

merge:                                            ; preds = %else
  %val2 = load i64, ptr %val, align 8, !dbg !31
  %eq3 = icmp eq i64 %val2, 9, !dbg !31
  %eq.i644 = zext i1 %eq3 to i64, !dbg !31
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !31
  br i1 %cond5, label %then6, label %else7, !dbg !31

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !32

else7:                                            ; preds = %merge
  br label %merge8, !dbg !32

merge8:                                           ; preds = %else7
  %val9 = load i64, ptr %val, align 8, !dbg !32
  %eq10 = icmp eq i64 %val9, 10, !dbg !32
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !32
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !32
  br i1 %cond12, label %then13, label %else14, !dbg !32

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !33

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !33

merge15:                                          ; preds = %else14
  %val16 = load i64, ptr %val, align 8, !dbg !33
  %eq17 = icmp eq i64 %val16, 13, !dbg !33
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !33
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !33
  br i1 %cond19, label %then20, label %else21, !dbg !33

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !34

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !34

merge22:                                          ; preds = %else21
  %val23 = load i64, ptr %val, align 8, !dbg !34
  %eq24 = icmp eq i64 %val23, 32, !dbg !34
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !34
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !34
  br i1 %cond26, label %then27, label %else28, !dbg !34

then27:                                           ; preds = %merge22
  %call = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !35
  %r.i64 = ptrtoint ptr %call to i64, !dbg !35
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !35
  ret ptr %ret.ptr, !dbg !35

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !35

merge29:                                          ; preds = %else28
  %val30 = load i64, ptr %val, align 8, !dbg !35
  %eq31 = icmp eq i64 %val30, 33, !dbg !35
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !35
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !35
  br i1 %cond33, label %then34, label %else35, !dbg !35

then34:                                           ; preds = %merge29
  %call37 = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 1, i64 2), !dbg !36
  %r.i6438 = ptrtoint ptr %call37 to i64, !dbg !36
  %ret.ptr39 = inttoptr i64 %r.i6438 to ptr, !dbg !36
  ret ptr %ret.ptr39, !dbg !36

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !36

merge36:                                          ; preds = %else35
  %val40 = load i64, ptr %val, align 8, !dbg !36
  %eq41 = icmp eq i64 %val40, 34, !dbg !36
  %eq.i6442 = zext i1 %eq41 to i64, !dbg !36
  %cond43 = trunc i64 %eq.i6442 to i1, !dbg !36
  br i1 %cond43, label %then44, label %else45, !dbg !36

then44:                                           ; preds = %merge36
  %qr = alloca i64, align 8, !dbg !37
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %qr, align 8, !dbg !37
    #dbg_declare(ptr %qr, !26, !DIExpression(), !38)
  %call47 = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 1, i64 2), !dbg !39
  %r.i6448 = ptrtoint ptr %call47 to i64, !dbg !39
  %ret.ptr49 = inttoptr i64 %r.i6448 to ptr, !dbg !39
  ret ptr %ret.ptr49, !dbg !39

else45:                                           ; preds = %merge36
  br label %merge46, !dbg !39

merge46:                                          ; preds = %else45
  %val50 = load i64, ptr %val, align 8, !dbg !39
  %ge = icmp sge i64 %val50, 35, !dbg !39
  %ge.i64 = zext i1 %ge to i64, !dbg !39
  %cond51 = trunc i64 %ge.i64 to i1, !dbg !39
  br i1 %cond51, label %then52, label %else53, !dbg !39

then52:                                           ; preds = %merge46
  %val55 = load i64, ptr %val, align 8, !dbg !39
  %le = icmp sle i64 %val55, 126, !dbg !39
  %le.i64 = zext i1 %le to i64, !dbg !39
  %cond56 = trunc i64 %le.i64 to i1, !dbg !39
  br i1 %cond56, label %then57, label %else58, !dbg !39

else53:                                           ; preds = %merge46
  br label %merge54, !dbg !40

merge54:                                          ; preds = %else53, %merge59
  %ifval = phi i64 [ 0, %merge59 ], [ 0, %else53 ], !dbg !40
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !41

then57:                                           ; preds = %then52
  %val60 = load i64, ptr %val, align 8, !dbg !40
  %sub = sub i64 %val60, 35, !dbg !40
  %val61 = load i64, ptr %val, align 8, !dbg !40
  %sub62 = sub i64 %val61, 35, !dbg !40
  %add = add i64 %sub62, 1, !dbg !40
  %call63 = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [93 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %sub, i64 %add), !dbg !40
  %r.i6464 = ptrtoint ptr %call63 to i64, !dbg !40
  %ret.ptr65 = inttoptr i64 %r.i6464 to ptr, !dbg !40
  ret ptr %ret.ptr65, !dbg !40

else58:                                           ; preds = %then52
  br label %merge59, !dbg !40

merge59:                                          ; preds = %else58
  br label %merge54, !dbg !40
}

declare ptr @slice(ptr, i64, i64)

define internal ptr @toml_i64_to_str(i64 %0) !dbg !42 {
entry:
  %val = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %val, align 8, !dbg !41
  %val1 = load i64, ptr %val, align 8, !dbg !41
  %eq = icmp eq i64 %val1, 0, !dbg !41
  %eq.i64 = zext i1 %eq to i64, !dbg !41
  %cond = trunc i64 %eq.i64 to i1, !dbg !41
  br i1 %cond, label %then, label %else, !dbg !41

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !50

else:                                             ; preds = %entry
  br label %merge, !dbg !50

merge:                                            ; preds = %else
  %digits = alloca i64, align 8, !dbg !51
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %digits, align 8, !dbg !51
    #dbg_declare(ptr %digits, !44, !DIExpression(), !52)
  %result = alloca ptr, align 8, !dbg !53
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !53
    #dbg_declare(ptr %result, !45, !DIExpression(), !54)
  %v = alloca i64, align 8, !dbg !55
  %val2 = load i64, ptr %val, align 8, !dbg !55
  store i64 %val2, ptr %v, align 8, !dbg !55
    #dbg_declare(ptr %v, !46, !DIExpression(), !56)
  %is_neg = alloca i64, align 8, !dbg !57
  store i64 0, ptr %is_neg, align 8, !dbg !57
    #dbg_declare(ptr %is_neg, !47, !DIExpression(), !58)
  %v3 = load i64, ptr %v, align 8, !dbg !57
  %lt = icmp slt i64 %v3, 0, !dbg !57
  %lt.i64 = zext i1 %lt to i64, !dbg !57
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !57
  br i1 %cond4, label %then5, label %else6, !dbg !57

then5:                                            ; preds = %merge
  store i64 1, ptr %is_neg, align 8, !dbg !59
  %v8 = load i64, ptr %v, align 8, !dbg !60
  %sub = sub i64 0, %v8, !dbg !60
  store i64 %sub, ptr %v, align 8, !dbg !60
  br label %merge7, !dbg !60

else6:                                            ; preds = %merge
  br label %merge7, !dbg !60

merge7:                                           ; preds = %else6, %then5
  %ifval = phi i64 [ %sub, %then5 ], [ 0, %else6 ], !dbg !60
  br label %while.cond, !dbg !61

while.cond:                                       ; preds = %while.body, %merge7
  %v9 = load i64, ptr %v, align 8, !dbg !61
  %gt = icmp sgt i64 %v9, 0, !dbg !61
  %gt.i64 = zext i1 %gt to i64, !dbg !61
  %cond10 = trunc i64 %gt.i64 to i1, !dbg !61
  br i1 %cond10, label %while.body, label %while.end, !dbg !61

while.body:                                       ; preds = %while.cond
  %v11 = load i64, ptr %v, align 8, !dbg !62
  %rem = srem i64 %v11, 10, !dbg !62
  %d = alloca i64, align 8, !dbg !62
  store i64 %rem, ptr %d, align 8, !dbg !62
    #dbg_declare(ptr %d, !48, !DIExpression(), !63)
  %add = add i64 %rem, 1, !dbg !64
  %call = call ptr @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %rem, i64 %add), !dbg !64
  %r.i64 = ptrtoint ptr %call to i64, !dbg !64
  %ch = alloca i64, align 8, !dbg !64
  store i64 %r.i64, ptr %ch, align 8, !dbg !64
    #dbg_declare(ptr %ch, !49, !DIExpression(), !65)
  %result12 = load ptr, ptr %result, align 8, !dbg !66
  %concat = call ptr @__vela_string_concat(i64 %r.i64, ptr %result12), !dbg !66
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !66
  store i64 %concat.i64, ptr %result, align 8, !dbg !66
  %v13 = load i64, ptr %v, align 8, !dbg !67
  %div = sdiv i64 %v13, 10, !dbg !67
  store i64 %div, ptr %v, align 8, !dbg !67
  br label %while.cond, !dbg !67

while.end:                                        ; preds = %while.cond
  %is_neg14 = load i64, ptr %is_neg, align 8, !dbg !67
  %cond15 = trunc i64 %is_neg14 to i1, !dbg !67
  br i1 %cond15, label %then16, label %else17, !dbg !67

then16:                                           ; preds = %while.end
  %result19 = load ptr, ptr %result, align 8, !dbg !68
  %concat20 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %result19), !dbg !68
  %concat.i6421 = ptrtoint ptr %concat20 to i64, !dbg !68
  store i64 %concat.i6421, ptr %result, align 8, !dbg !68
  br label %merge18, !dbg !68

else17:                                           ; preds = %while.end
  br label %merge18, !dbg !68

merge18:                                          ; preds = %else17, %then16
  %ifval22 = phi i64 [ %concat.i6421, %then16 ], [ 0, %else17 ], !dbg !68
  %result23 = load ptr, ptr %result, align 8, !dbg !69
  %v.i64 = ptrtoint ptr %result23 to i64, !dbg !69
  %ret.ptr = inttoptr i64 %v.i64 to ptr, !dbg !69
  ret ptr %ret.ptr, !dbg !69
}

declare ptr @__vela_string_concat(ptr, ptr)

define internal i64 @toml_skip_ws(ptr %0, i64 %1) !dbg !70 {
entry:
  %input = alloca ptr, align 8, !dbg !69
  store ptr %0, ptr %input, align 8, !dbg !69
  %start = alloca i64, align 8, !dbg !69
  store i64 %1, ptr %start, align 8, !dbg !69
  %i = alloca i64, align 8, !dbg !73
  %start1 = load i64, ptr %start, align 8, !dbg !73
  store i64 %start1, ptr %i, align 8, !dbg !73
    #dbg_declare(ptr %i, !72, !DIExpression(), !74)
  br label %while.cond, !dbg !75

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !75
  %input3 = load ptr, ptr %input, align 8, !dbg !75
  %v.i64 = ptrtoint ptr %input3 to i64, !dbg !75
  %call = call i64 @len(i64 %v.i64), !dbg !75
  %lt = icmp slt i64 %i2, %call, !dbg !75
  %lt.i64 = zext i1 %lt to i64, !dbg !75
  %cond = trunc i64 %lt.i64 to i1, !dbg !75
  br i1 %cond, label %while.body, label %while.end, !dbg !75

while.body:                                       ; preds = %while.cond
  %input4 = load ptr, ptr %input, align 8, !dbg !75
  %v.i645 = ptrtoint ptr %input4 to i64, !dbg !75
  %i6 = load i64, ptr %i, align 8, !dbg !75
  %chr = call i64 @byte_at(i64 %v.i645, i64 %i6), !dbg !75
  %call7 = call i1 @toml_is_ws(i64 %chr), !dbg !75
  %p.i64 = zext i1 %call7 to i64, !dbg !75
  %not.cmp = icmp eq i64 %p.i64, 0, !dbg !75
  %not = zext i1 %not.cmp to i64, !dbg !75
  %cond8 = trunc i64 %not to i1, !dbg !75
  br i1 %cond8, label %then, label %else, !dbg !75

while.end:                                        ; preds = %while.cond
  %i11 = load i64, ptr %i, align 8, !dbg !76
  ret i64 %i11, !dbg !76

then:                                             ; preds = %while.body
  %i9 = load i64, ptr %i, align 8, !dbg !77
  ret i64 %i9, !dbg !77

else:                                             ; preds = %while.body
  br label %merge, !dbg !77

merge:                                            ; preds = %else
  %i10 = load i64, ptr %i, align 8, !dbg !78
  %add = add i64 %i10, 1, !dbg !78
  store i64 %add, ptr %i, align 8, !dbg !78
  br label %while.cond, !dbg !78
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

define internal ptr @toml_trim(ptr %0) !dbg !79 {
entry:
  %input = alloca ptr, align 8, !dbg !76
  store ptr %0, ptr %input, align 8, !dbg !76
  %input1 = load ptr, ptr %input, align 8, !dbg !84
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !84
  %call = call i64 @len(i64 %v.i64), !dbg !84
  %len = alloca i64, align 8, !dbg !84
  store i64 %call, ptr %len, align 8, !dbg !84
    #dbg_declare(ptr %len, !81, !DIExpression(), !85)
  %eq = icmp eq i64 %call, 0, !dbg !84
  %eq.i64 = zext i1 %eq to i64, !dbg !84
  %cond = trunc i64 %eq.i64 to i1, !dbg !84
  br i1 %cond, label %then, label %else, !dbg !84

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !86

else:                                             ; preds = %entry
  br label %merge, !dbg !86

merge:                                            ; preds = %else
  %start = alloca i64, align 8, !dbg !87
  %input2 = load ptr, ptr %input, align 8, !dbg !87
  %v.i643 = ptrtoint ptr %input2 to i64, !dbg !87
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !87
  %call4 = call i64 @toml_skip_ws(ptr %a.ptr, i64 0), !dbg !87
  store i64 %call4, ptr %start, align 8, !dbg !87
    #dbg_declare(ptr %start, !82, !DIExpression(), !88)
  %start5 = load i64, ptr %start, align 8, !dbg !87
  %ge = icmp sge i64 %start5, %call, !dbg !87
  %ge.i64 = zext i1 %ge to i64, !dbg !87
  %cond6 = trunc i64 %ge.i64 to i1, !dbg !87
  br i1 %cond6, label %then7, label %else8, !dbg !87

then7:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !89

else8:                                            ; preds = %merge
  br label %merge9, !dbg !89

merge9:                                           ; preds = %else8
  %end = alloca i64, align 8, !dbg !90
  %sub = sub i64 %call, 1, !dbg !90
  store i64 %sub, ptr %end, align 8, !dbg !90
    #dbg_declare(ptr %end, !83, !DIExpression(), !91)
  br label %while.cond, !dbg !92

while.cond:                                       ; preds = %merge22, %merge9
  %end10 = load i64, ptr %end, align 8, !dbg !92
  %start11 = load i64, ptr %start, align 8, !dbg !92
  %ge12 = icmp sge i64 %end10, %start11, !dbg !92
  %ge.i6413 = zext i1 %ge12 to i64, !dbg !92
  %cond14 = trunc i64 %ge.i6413 to i1, !dbg !92
  br i1 %cond14, label %while.body, label %while.end, !dbg !92

while.body:                                       ; preds = %while.cond
  %input15 = load ptr, ptr %input, align 8, !dbg !92
  %v.i6416 = ptrtoint ptr %input15 to i64, !dbg !92
  %end17 = load i64, ptr %end, align 8, !dbg !92
  %chr = call i64 @byte_at(i64 %v.i6416, i64 %end17), !dbg !92
  %call18 = call i1 @toml_is_ws(i64 %chr), !dbg !92
  %p.i64 = zext i1 %call18 to i64, !dbg !92
  %not.cmp = icmp eq i64 %p.i64, 0, !dbg !92
  %not = zext i1 %not.cmp to i64, !dbg !92
  %cond19 = trunc i64 %not to i1, !dbg !92
  br i1 %cond19, label %then20, label %else21, !dbg !92

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !93

then20:                                           ; preds = %while.body
  %input23 = load ptr, ptr %input, align 8, !dbg !94
  %v.i6424 = ptrtoint ptr %input23 to i64, !dbg !94
  %start25 = load i64, ptr %start, align 8, !dbg !94
  %end26 = load i64, ptr %end, align 8, !dbg !94
  %add = add i64 %end26, 1, !dbg !94
  %call27 = call ptr @slice(i64 %v.i6424, i64 %start25, i64 %add), !dbg !94
  %r.i64 = ptrtoint ptr %call27 to i64, !dbg !94
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !94
  ret ptr %ret.ptr, !dbg !94

else21:                                           ; preds = %while.body
  br label %merge22, !dbg !94

merge22:                                          ; preds = %else21
  %end28 = load i64, ptr %end, align 8, !dbg !95
  %sub29 = sub i64 %end28, 1, !dbg !95
  store i64 %sub29, ptr %end, align 8, !dbg !95
  br label %while.cond, !dbg !95
}

define ptr @toml_escape_string(ptr %0) !dbg !96 {
entry:
  %input = alloca ptr, align 8, !dbg !93
  store ptr %0, ptr %input, align 8, !dbg !93
  %input1 = load ptr, ptr %input, align 8, !dbg !104
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !104
  %call = call i64 @len(i64 %v.i64), !dbg !104
  %len = alloca i64, align 8, !dbg !104
  store i64 %call, ptr %len, align 8, !dbg !104
    #dbg_declare(ptr %len, !98, !DIExpression(), !105)
  %eq = icmp eq i64 %call, 0, !dbg !104
  %eq.i64 = zext i1 %eq to i64, !dbg !104
  %cond = trunc i64 %eq.i64 to i1, !dbg !104
  br i1 %cond, label %then, label %else, !dbg !104

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !106

else:                                             ; preds = %entry
  br label %merge, !dbg !106

merge:                                            ; preds = %else
  %result = alloca ptr, align 8, !dbg !107
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !107
    #dbg_declare(ptr %result, !99, !DIExpression(), !108)
  %i = alloca i64, align 8, !dbg !109
  store i64 0, ptr %i, align 8, !dbg !109
  br label %for.cond, !dbg !109

for.cond:                                         ; preds = %for.inc, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !109
  %cmp = icmp slt i64 %i2, %call, !dbg !109
  br i1 %cmp, label %for.body, label %for.end, !dbg !109

for.body:                                         ; preds = %for.cond
  %input3 = load ptr, ptr %input, align 8, !dbg !110
  %v.i644 = ptrtoint ptr %input3 to i64, !dbg !110
  %i5 = load i64, ptr %i, align 8, !dbg !110
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !110
  %b = alloca i64, align 8, !dbg !110
  store i64 %chr, ptr %b, align 8, !dbg !110
    #dbg_declare(ptr %b, !100, !DIExpression(), !111)
  %eq6 = icmp eq i64 %chr, 92, !dbg !110
  %eq.i647 = zext i1 %eq6 to i64, !dbg !110
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !110
  br i1 %cond8, label %then9, label %else10, !dbg !110

for.inc:                                          ; preds = %merge11
  %i.cur = load i64, ptr %i, align 8, !dbg !112
  %i.next = add i64 %i.cur, 1, !dbg !112
  store i64 %i.next, ptr %i, align 8, !dbg !112
  br label %for.cond, !dbg !112

for.end:                                          ; preds = %for.cond
  %result83 = load ptr, ptr %result, align 8, !dbg !113
  %v.i6484 = ptrtoint ptr %result83 to i64, !dbg !113
  %ret.ptr = inttoptr i64 %v.i6484 to ptr, !dbg !113
  ret ptr %ret.ptr, !dbg !113

then9:                                            ; preds = %for.body
  %result12 = load ptr, ptr %result, align 8, !dbg !114
  %concat = call ptr @__vela_string_concat(ptr %result12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !114
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !114
  store i64 %concat.i64, ptr %result, align 8, !dbg !114
  br label %merge11, !dbg !114

else10:                                           ; preds = %for.body
  %eq13 = icmp eq i64 %chr, 34, !dbg !114
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !114
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !114
  br i1 %cond15, label %then16, label %else17, !dbg !114

merge11:                                          ; preds = %merge18, %then9
  %ifval82 = phi i64 [ %concat.i64, %then9 ], [ %ifval81, %merge18 ], !dbg !112
  br label %for.inc, !dbg !112

then16:                                           ; preds = %else10
  %call19 = call ptr @toml_byte_chr(i64 92), !dbg !115
  %r.i64 = ptrtoint ptr %call19 to i64, !dbg !115
  %bslash = alloca i64, align 8, !dbg !115
  store i64 %r.i64, ptr %bslash, align 8, !dbg !115
    #dbg_declare(ptr %bslash, !101, !DIExpression(), !116)
  %call20 = call ptr @toml_byte_chr(i64 34), !dbg !117
  %r.i6421 = ptrtoint ptr %call20 to i64, !dbg !117
  %dquote = alloca i64, align 8, !dbg !117
  store i64 %r.i6421, ptr %dquote, align 8, !dbg !117
    #dbg_declare(ptr %dquote, !102, !DIExpression(), !118)
  %result22 = load ptr, ptr %result, align 8, !dbg !119
  %concat23 = call ptr @__vela_string_concat(ptr %result22, i64 %r.i64), !dbg !119
  %concat.i6424 = ptrtoint ptr %concat23 to i64, !dbg !119
  %concat25 = call ptr @__vela_string_concat(i64 %concat.i6424, i64 %r.i6421), !dbg !119
  %concat.i6426 = ptrtoint ptr %concat25 to i64, !dbg !119
  store i64 %concat.i6426, ptr %result, align 8, !dbg !119
  br label %merge18, !dbg !119

else17:                                           ; preds = %else10
  %eq27 = icmp eq i64 %chr, 9, !dbg !119
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !119
  %cond29 = trunc i64 %eq.i6428 to i1, !dbg !119
  br i1 %cond29, label %then30, label %else31, !dbg !119

merge18:                                          ; preds = %merge32, %then16
  %ifval81 = phi i64 [ %concat.i6426, %then16 ], [ %ifval80, %merge32 ], !dbg !112
  br label %merge11, !dbg !112

then30:                                           ; preds = %else17
  %result33 = load ptr, ptr %result, align 8, !dbg !120
  %concat34 = call ptr @__vela_string_concat(ptr %result33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !120
  %concat.i6435 = ptrtoint ptr %concat34 to i64, !dbg !120
  store i64 %concat.i6435, ptr %result, align 8, !dbg !120
  br label %merge32, !dbg !120

else31:                                           ; preds = %else17
  %eq36 = icmp eq i64 %chr, 10, !dbg !120
  %eq.i6437 = zext i1 %eq36 to i64, !dbg !120
  %cond38 = trunc i64 %eq.i6437 to i1, !dbg !120
  br i1 %cond38, label %then39, label %else40, !dbg !120

merge32:                                          ; preds = %merge41, %then30
  %ifval80 = phi i64 [ %concat.i6435, %then30 ], [ %ifval79, %merge41 ], !dbg !112
  br label %merge18, !dbg !112

then39:                                           ; preds = %else31
  %result42 = load ptr, ptr %result, align 8, !dbg !121
  %concat43 = call ptr @__vela_string_concat(ptr %result42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !121
  %concat.i6444 = ptrtoint ptr %concat43 to i64, !dbg !121
  store i64 %concat.i6444, ptr %result, align 8, !dbg !121
  br label %merge41, !dbg !121

else40:                                           ; preds = %else31
  %eq45 = icmp eq i64 %chr, 13, !dbg !121
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !121
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !121
  br i1 %cond47, label %then48, label %else49, !dbg !121

merge41:                                          ; preds = %merge50, %then39
  %ifval79 = phi i64 [ %concat.i6444, %then39 ], [ %ifval78, %merge50 ], !dbg !112
  br label %merge32, !dbg !112

then48:                                           ; preds = %else40
  %result51 = load ptr, ptr %result, align 8, !dbg !122
  %concat52 = call ptr @__vela_string_concat(ptr %result51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !122
  %concat.i6453 = ptrtoint ptr %concat52 to i64, !dbg !122
  store i64 %concat.i6453, ptr %result, align 8, !dbg !122
  br label %merge50, !dbg !122

else49:                                           ; preds = %else40
  %eq54 = icmp eq i64 %chr, 8, !dbg !122
  %eq.i6455 = zext i1 %eq54 to i64, !dbg !122
  %cond56 = trunc i64 %eq.i6455 to i1, !dbg !122
  br i1 %cond56, label %then57, label %else58, !dbg !122

merge50:                                          ; preds = %merge59, %then48
  %ifval78 = phi i64 [ %concat.i6453, %then48 ], [ %ifval77, %merge59 ], !dbg !112
  br label %merge41, !dbg !112

then57:                                           ; preds = %else49
  %result60 = load ptr, ptr %result, align 8, !dbg !123
  %concat61 = call ptr @__vela_string_concat(ptr %result60, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !123
  %concat.i6462 = ptrtoint ptr %concat61 to i64, !dbg !123
  store i64 %concat.i6462, ptr %result, align 8, !dbg !123
  br label %merge59, !dbg !123

else58:                                           ; preds = %else49
  %eq63 = icmp eq i64 %chr, 12, !dbg !123
  %eq.i6464 = zext i1 %eq63 to i64, !dbg !123
  %cond65 = trunc i64 %eq.i6464 to i1, !dbg !123
  br i1 %cond65, label %then66, label %else67, !dbg !123

merge59:                                          ; preds = %merge68, %then57
  %ifval77 = phi i64 [ %concat.i6462, %then57 ], [ %ifval, %merge68 ], !dbg !112
  br label %merge50, !dbg !112

then66:                                           ; preds = %else58
  %result69 = load ptr, ptr %result, align 8, !dbg !124
  %concat70 = call ptr @__vela_string_concat(ptr %result69, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !124
  %concat.i6471 = ptrtoint ptr %concat70 to i64, !dbg !124
  store i64 %concat.i6471, ptr %result, align 8, !dbg !124
  br label %merge68, !dbg !124

else67:                                           ; preds = %else58
  %call72 = call ptr @toml_byte_chr(i64 %chr), !dbg !125
  %r.i6473 = ptrtoint ptr %call72 to i64, !dbg !125
  %ch = alloca i64, align 8, !dbg !125
  store i64 %r.i6473, ptr %ch, align 8, !dbg !125
    #dbg_declare(ptr %ch, !103, !DIExpression(), !126)
  %result74 = load ptr, ptr %result, align 8, !dbg !112
  %concat75 = call ptr @__vela_string_concat(ptr %result74, i64 %r.i6473), !dbg !112
  %concat.i6476 = ptrtoint ptr %concat75 to i64, !dbg !112
  store i64 %concat.i6476, ptr %result, align 8, !dbg !112
  br label %merge68, !dbg !112

merge68:                                          ; preds = %else67, %then66
  %ifval = phi i64 [ %concat.i6471, %then66 ], [ %concat.i6476, %else67 ], !dbg !112
  br label %merge59, !dbg !112
}

define ptr @toml_format_string(ptr %0) !dbg !127 {
entry:
  %val = alloca ptr, align 8, !dbg !113
  store ptr %0, ptr %val, align 8, !dbg !113
  %val1 = load ptr, ptr %val, align 8, !dbg !131
  %v.i64 = ptrtoint ptr %val1 to i64, !dbg !131
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !131
  %call = call ptr @toml_escape_string(ptr %a.ptr), !dbg !131
  %r.i64 = ptrtoint ptr %call to i64, !dbg !131
  %escaped = alloca i64, align 8, !dbg !131
  store i64 %r.i64, ptr %escaped, align 8, !dbg !131
    #dbg_declare(ptr %escaped, !129, !DIExpression(), !132)
  %call2 = call ptr @toml_byte_chr(i64 34), !dbg !133
  %r.i643 = ptrtoint ptr %call2 to i64, !dbg !133
  %dq = alloca i64, align 8, !dbg !133
  store i64 %r.i643, ptr %dq, align 8, !dbg !133
    #dbg_declare(ptr %dq, !130, !DIExpression(), !134)
  %concat = call ptr @__vela_string_concat(i64 %r.i643, i64 %r.i64), !dbg !135
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !135
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %r.i643), !dbg !135
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !135
  %ret.ptr = inttoptr i64 %concat.i645 to ptr, !dbg !135
  ret ptr %ret.ptr, !dbg !135
}

define ptr @toml_format_number(i64 %0) !dbg !136 {
entry:
  %val = alloca i64, align 8, !dbg !135
  store i64 %0, ptr %val, align 8, !dbg !135
  %val1 = load i64, ptr %val, align 8, !dbg !137
  %call = call ptr @toml_i64_to_str(i64 %val1), !dbg !137
  %r.i64 = ptrtoint ptr %call to i64, !dbg !137
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !137
  ret ptr %ret.ptr, !dbg !137
}

define ptr @toml_format_bool(i1 %0) !dbg !138 {
entry:
  %val = alloca i64, align 8, !dbg !137
  %p.i64 = zext i1 %0 to i64, !dbg !137
  store i64 %p.i64, ptr %val, align 8, !dbg !137
  %val1 = load i64, ptr %val, align 8, !dbg !137
  %cond = trunc i64 %val1 to i1, !dbg !137
  br i1 %cond, label %then, label %else, !dbg !137

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !139

else:                                             ; preds = %entry
  br label %merge, !dbg !139

merge:                                            ; preds = %else
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !140
}

define ptr @toml_format_kv(ptr %0, ptr %1) !dbg !141 {
entry:
  %key = alloca ptr, align 8, !dbg !140
  store ptr %0, ptr %key, align 8, !dbg !140
  %val = alloca ptr, align 8, !dbg !140
  store ptr %1, ptr %val, align 8, !dbg !140
  %key1 = load ptr, ptr %key, align 8, !dbg !144
  %v.i64 = ptrtoint ptr %key1 to i64, !dbg !144
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !144
  %call = call ptr @toml_quote_key(ptr %a.ptr), !dbg !144
  %r.i64 = ptrtoint ptr %call to i64, !dbg !144
  %qk = alloca i64, align 8, !dbg !144
  store i64 %r.i64, ptr %qk, align 8, !dbg !144
    #dbg_declare(ptr %qk, !143, !DIExpression(), !145)
  %concat = call ptr @__vela_string_concat(i64 %r.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !146
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !146
  %val2 = load ptr, ptr %val, align 8, !dbg !146
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i64, ptr %val2), !dbg !146
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !146
  %ret.ptr = inttoptr i64 %concat.i644 to ptr, !dbg !146
  ret ptr %ret.ptr, !dbg !146
}

define ptr @toml_quote_key(ptr %0) !dbg !147 {
entry:
  %key = alloca ptr, align 8, !dbg !148
  store ptr %0, ptr %key, align 8, !dbg !148
  %key1 = load ptr, ptr %key, align 8, !dbg !148
  %v.i64 = ptrtoint ptr %key1 to i64, !dbg !148
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !148
  %call = call i1 @toml_is_bare_key(ptr %a.ptr), !dbg !148
  %p.i64 = zext i1 %call to i64, !dbg !148
  %cond = trunc i64 %p.i64 to i1, !dbg !148
  br i1 %cond, label %then, label %else, !dbg !148

then:                                             ; preds = %entry
  %key2 = load ptr, ptr %key, align 8, !dbg !152
  %v.i643 = ptrtoint ptr %key2 to i64, !dbg !152
  %ret.ptr = inttoptr i64 %v.i643 to ptr, !dbg !152
  ret ptr %ret.ptr, !dbg !152

else:                                             ; preds = %entry
  br label %merge, !dbg !152

merge:                                            ; preds = %else
  %key4 = load ptr, ptr %key, align 8, !dbg !153
  %v.i645 = ptrtoint ptr %key4 to i64, !dbg !153
  %a.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !153
  %call7 = call ptr @toml_format_string(ptr %a.ptr6), !dbg !153
  %r.i64 = ptrtoint ptr %call7 to i64, !dbg !153
  %ret.ptr8 = inttoptr i64 %r.i64 to ptr, !dbg !153
  ret ptr %ret.ptr8, !dbg !153
}

define ptr @toml_format_section(ptr %0) !dbg !154 {
entry:
  %name = alloca ptr, align 8, !dbg !146
  store ptr %0, ptr %name, align 8, !dbg !146
  %name1 = load ptr, ptr %name, align 8, !dbg !155
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), ptr %name1), !dbg !155
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !155
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !155
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !155
  %ret.ptr = inttoptr i64 %concat.i643 to ptr, !dbg !155
  ret ptr %ret.ptr, !dbg !155
}

define ptr @toml_format_array_section(ptr %0) !dbg !156 {
entry:
  %name = alloca ptr, align 8, !dbg !155
  store ptr %0, ptr %name, align 8, !dbg !155
  %name1 = load ptr, ptr %name, align 8, !dbg !157
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), ptr %name1), !dbg !157
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !157
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !157
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !157
  %ret.ptr = inttoptr i64 %concat.i643 to ptr, !dbg !157
  ret ptr %ret.ptr, !dbg !157
}

define i1 @toml_is_bare_key(ptr %0) !dbg !149 {
entry:
  %key = alloca ptr, align 8, !dbg !157
  store ptr %0, ptr %key, align 8, !dbg !157
  %key1 = load ptr, ptr %key, align 8, !dbg !158
  %v.i64 = ptrtoint ptr %key1 to i64, !dbg !158
  %call = call i64 @len(i64 %v.i64), !dbg !158
  %len = alloca i64, align 8, !dbg !158
  store i64 %call, ptr %len, align 8, !dbg !158
    #dbg_declare(ptr %len, !151, !DIExpression(), !159)
  %eq = icmp eq i64 %call, 0, !dbg !158
  %eq.i64 = zext i1 %eq to i64, !dbg !158
  %cond = trunc i64 %eq.i64 to i1, !dbg !158
  br i1 %cond, label %then, label %else, !dbg !158

then:                                             ; preds = %entry
  ret i1 false, !dbg !160

else:                                             ; preds = %entry
  br label %merge, !dbg !160

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !161
  store i64 0, ptr %i, align 8, !dbg !161
  br label %for.cond, !dbg !161

for.cond:                                         ; preds = %for.inc, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !161
  %cmp = icmp slt i64 %i2, %call, !dbg !161
  br i1 %cmp, label %for.body, label %for.end, !dbg !161

for.body:                                         ; preds = %for.cond
  %key3 = load ptr, ptr %key, align 8, !dbg !161
  %v.i644 = ptrtoint ptr %key3 to i64, !dbg !161
  %i5 = load i64, ptr %i, align 8, !dbg !161
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !161
  %call6 = call i1 @toml_is_bare_key_char(i64 %chr), !dbg !161
  %p.i64 = zext i1 %call6 to i64, !dbg !161
  %not.cmp = icmp eq i64 %p.i64, 0, !dbg !161
  %not = zext i1 %not.cmp to i64, !dbg !161
  %cond7 = trunc i64 %not to i1, !dbg !161
  br i1 %cond7, label %then8, label %else9, !dbg !161

for.inc:                                          ; preds = %merge10
  %i.cur = load i64, ptr %i, align 8, !dbg !162
  %i.next = add i64 %i.cur, 1, !dbg !162
  store i64 %i.next, ptr %i, align 8, !dbg !162
  br label %for.cond, !dbg !162

for.end:                                          ; preds = %for.cond
  ret i1 true, !dbg !148

then8:                                            ; preds = %for.body
  ret i1 false, !dbg !162

else9:                                            ; preds = %for.body
  br label %merge10, !dbg !162

merge10:                                          ; preds = %else9
  br label %for.inc, !dbg !162
}

define i1 @toml_validate_key(ptr %0) !dbg !163 {
entry:
  %key = alloca ptr, align 8, !dbg !153
  store ptr %0, ptr %key, align 8, !dbg !153
  %key1 = load ptr, ptr %key, align 8, !dbg !166
  %v.i64 = ptrtoint ptr %key1 to i64, !dbg !166
  %call = call i64 @len(i64 %v.i64), !dbg !166
  %len = alloca i64, align 8, !dbg !166
  store i64 %call, ptr %len, align 8, !dbg !166
    #dbg_declare(ptr %len, !165, !DIExpression(), !167)
  %eq = icmp eq i64 %call, 0, !dbg !166
  %eq.i64 = zext i1 %eq to i64, !dbg !166
  %cond = trunc i64 %eq.i64 to i1, !dbg !166
  br i1 %cond, label %then, label %else, !dbg !166

then:                                             ; preds = %entry
  ret i1 false, !dbg !168

else:                                             ; preds = %entry
  br label %merge, !dbg !168

merge:                                            ; preds = %else
  %key2 = load ptr, ptr %key, align 8, !dbg !168
  %v.i643 = ptrtoint ptr %key2 to i64, !dbg !168
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !168
  %call4 = call i1 @toml_is_bare_key(ptr %a.ptr), !dbg !168
  %p.i64 = zext i1 %call4 to i64, !dbg !168
  %cond5 = trunc i64 %p.i64 to i1, !dbg !168
  br i1 %cond5, label %then6, label %else7, !dbg !168

then6:                                            ; preds = %merge
  ret i1 true, !dbg !169

else7:                                            ; preds = %merge
  br label %merge8, !dbg !169

merge8:                                           ; preds = %else7
  %ge = icmp sge i64 %call, 2, !dbg !169
  %ge.i64 = zext i1 %ge to i64, !dbg !169
  %cond9 = trunc i64 %ge.i64 to i1, !dbg !169
  br i1 %cond9, label %then10, label %else11, !dbg !169

then10:                                           ; preds = %merge8
  %key13 = load ptr, ptr %key, align 8, !dbg !169
  %v.i6414 = ptrtoint ptr %key13 to i64, !dbg !169
  %chr = call i64 @byte_at(i64 %v.i6414, i64 0), !dbg !169
  %eq15 = icmp eq i64 %chr, 34, !dbg !169
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !169
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !169
  br i1 %cond17, label %then18, label %else19, !dbg !169

else11:                                           ; preds = %merge8
  br label %merge12, !dbg !170

merge12:                                          ; preds = %else11, %merge20
  %ifval30 = phi i64 [ %ifval, %merge20 ], [ 0, %else11 ], !dbg !170
  ret i1 false, !dbg !171

then18:                                           ; preds = %then10
  %key21 = load ptr, ptr %key, align 8, !dbg !169
  %v.i6422 = ptrtoint ptr %key21 to i64, !dbg !169
  %sub = sub i64 %call, 1, !dbg !169
  %chr23 = call i64 @byte_at(i64 %v.i6422, i64 %sub), !dbg !169
  %eq24 = icmp eq i64 %chr23, 34, !dbg !169
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !169
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !169
  br i1 %cond26, label %then27, label %else28, !dbg !169

else19:                                           ; preds = %then10
  br label %merge20, !dbg !170

merge20:                                          ; preds = %else19, %merge29
  %ifval = phi i64 [ 0, %merge29 ], [ 0, %else19 ], !dbg !170
  br label %merge12, !dbg !170

then27:                                           ; preds = %then18
  ret i1 true, !dbg !170

else28:                                           ; preds = %then18
  br label %merge29, !dbg !170

merge29:                                          ; preds = %else28
  br label %merge20, !dbg !170
}

define i1 @toml_is_comment(ptr %0) !dbg !172 {
entry:
  %line = alloca ptr, align 8, !dbg !171
  store ptr %0, ptr %line, align 8, !dbg !171
  %line1 = load ptr, ptr %line, align 8, !dbg !175
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !175
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !175
  %call = call ptr @toml_trim(ptr %a.ptr), !dbg !175
  %r.i64 = ptrtoint ptr %call to i64, !dbg !175
  %trimmed = alloca i64, align 8, !dbg !175
  store i64 %r.i64, ptr %trimmed, align 8, !dbg !175
    #dbg_declare(ptr %trimmed, !174, !DIExpression(), !176)
  %call2 = call i64 @len(i64 %r.i64), !dbg !175
  %eq = icmp eq i64 %call2, 0, !dbg !175
  %eq.i64 = zext i1 %eq to i64, !dbg !175
  %cond = trunc i64 %eq.i64 to i1, !dbg !175
  br i1 %cond, label %then, label %else, !dbg !175

then:                                             ; preds = %entry
  ret i1 false, !dbg !177

else:                                             ; preds = %entry
  br label %merge, !dbg !177

merge:                                            ; preds = %else
  %chr = call i64 @byte_at(i64 %r.i64, i64 0), !dbg !177
  %eq3 = icmp eq i64 %chr, 35, !dbg !177
  %eq.i644 = zext i1 %eq3 to i64, !dbg !177
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !177
  br i1 %cond5, label %then6, label %else7, !dbg !177

then6:                                            ; preds = %merge
  ret i1 true, !dbg !178

else7:                                            ; preds = %merge
  br label %merge8, !dbg !178

merge8:                                           ; preds = %else7
  ret i1 false, !dbg !179
}

define i1 @toml_is_section(ptr %0) !dbg !180 {
entry:
  %line = alloca ptr, align 8, !dbg !179
  store ptr %0, ptr %line, align 8, !dbg !179
  %line1 = load ptr, ptr %line, align 8, !dbg !183
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !183
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !183
  %call = call ptr @toml_trim(ptr %a.ptr), !dbg !183
  %r.i64 = ptrtoint ptr %call to i64, !dbg !183
  %trimmed = alloca i64, align 8, !dbg !183
  store i64 %r.i64, ptr %trimmed, align 8, !dbg !183
    #dbg_declare(ptr %trimmed, !182, !DIExpression(), !184)
  %call2 = call i64 @len(i64 %r.i64), !dbg !183
  %eq = icmp eq i64 %call2, 0, !dbg !183
  %eq.i64 = zext i1 %eq to i64, !dbg !183
  %cond = trunc i64 %eq.i64 to i1, !dbg !183
  br i1 %cond, label %then, label %else, !dbg !183

then:                                             ; preds = %entry
  ret i1 false, !dbg !185

else:                                             ; preds = %entry
  br label %merge, !dbg !185

merge:                                            ; preds = %else
  %chr = call i64 @byte_at(i64 %r.i64, i64 0), !dbg !185
  %eq3 = icmp eq i64 %chr, 91, !dbg !185
  %eq.i644 = zext i1 %eq3 to i64, !dbg !185
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !185
  br i1 %cond5, label %then6, label %else7, !dbg !185

then6:                                            ; preds = %merge
  ret i1 true, !dbg !186

else7:                                            ; preds = %merge
  br label %merge8, !dbg !186

merge8:                                           ; preds = %else7
  ret i1 false, !dbg !187
}

define ptr @toml_skip_comment(ptr %0) !dbg !188 {
entry:
  %line = alloca ptr, align 8, !dbg !187
  store ptr %0, ptr %line, align 8, !dbg !187
  %line1 = load ptr, ptr %line, align 8, !dbg !195
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !195
  %call = call i64 @len(i64 %v.i64), !dbg !195
  %len = alloca i64, align 8, !dbg !195
  store i64 %call, ptr %len, align 8, !dbg !195
    #dbg_declare(ptr %len, !190, !DIExpression(), !196)
  %eq = icmp eq i64 %call, 0, !dbg !195
  %eq.i64 = zext i1 %eq to i64, !dbg !195
  %cond = trunc i64 %eq.i64 to i1, !dbg !195
  br i1 %cond, label %then, label %else, !dbg !195

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), !dbg !197

else:                                             ; preds = %entry
  br label %merge, !dbg !197

merge:                                            ; preds = %else
  %in_quotes = alloca i64, align 8, !dbg !198
  store i64 0, ptr %in_quotes, align 8, !dbg !198
    #dbg_declare(ptr %in_quotes, !191, !DIExpression(), !199)
  %i = alloca i64, align 8, !dbg !200
  store i64 0, ptr %i, align 8, !dbg !200
    #dbg_declare(ptr %i, !192, !DIExpression(), !201)
  br label %while.cond, !dbg !202

while.cond:                                       ; preds = %merge12, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !202
  %lt = icmp slt i64 %i2, %call, !dbg !202
  %lt.i64 = zext i1 %lt to i64, !dbg !202
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !202
  br i1 %cond3, label %while.body, label %while.end, !dbg !202

while.body:                                       ; preds = %while.cond
  %line4 = load ptr, ptr %line, align 8, !dbg !203
  %v.i645 = ptrtoint ptr %line4 to i64, !dbg !203
  %i6 = load i64, ptr %i, align 8, !dbg !203
  %chr = call i64 @byte_at(i64 %v.i645, i64 %i6), !dbg !203
  %b = alloca i64, align 8, !dbg !203
  store i64 %chr, ptr %b, align 8, !dbg !203
    #dbg_declare(ptr %b, !193, !DIExpression(), !204)
  %eq7 = icmp eq i64 %chr, 34, !dbg !203
  %eq.i648 = zext i1 %eq7 to i64, !dbg !203
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !203
  br i1 %cond9, label %then10, label %else11, !dbg !203

while.end:                                        ; preds = %while.cond
  %line77 = load ptr, ptr %line, align 8, !dbg !205
  %v.i6478 = ptrtoint ptr %line77 to i64, !dbg !205
  %a.ptr79 = inttoptr i64 %v.i6478 to ptr, !dbg !205
  %call80 = call ptr @toml_trim(ptr %a.ptr79), !dbg !205
  %r.i6481 = ptrtoint ptr %call80 to i64, !dbg !205
  %ret.ptr82 = inttoptr i64 %r.i6481 to ptr, !dbg !205
  ret ptr %ret.ptr82, !dbg !205

then10:                                           ; preds = %while.body
  %i13 = load i64, ptr %i, align 8, !dbg !203
  %gt = icmp sgt i64 %i13, 0, !dbg !203
  %gt.i64 = zext i1 %gt to i64, !dbg !203
  %cond14 = trunc i64 %gt.i64 to i1, !dbg !203
  br i1 %cond14, label %then15, label %else16, !dbg !203

else11:                                           ; preds = %while.body
  %eq54 = icmp eq i64 %chr, 35, !dbg !206
  %eq.i6455 = zext i1 %eq54 to i64, !dbg !206
  %cond56 = trunc i64 %eq.i6455 to i1, !dbg !206
  br i1 %cond56, label %then57, label %else58, !dbg !206

merge12:                                          ; preds = %merge59, %merge17
  %ifval76 = phi i64 [ %ifval53, %merge17 ], [ %ifval75, %merge59 ], !dbg !207
  br label %while.cond, !dbg !207

then15:                                           ; preds = %then10
  %line18 = load ptr, ptr %line, align 8, !dbg !203
  %v.i6419 = ptrtoint ptr %line18 to i64, !dbg !203
  %i20 = load i64, ptr %i, align 8, !dbg !203
  %sub = sub i64 %i20, 1, !dbg !203
  %chr21 = call i64 @byte_at(i64 %v.i6419, i64 %sub), !dbg !203
  %eq22 = icmp eq i64 %chr21, 92, !dbg !203
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !203
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !203
  br i1 %cond24, label %then25, label %else26, !dbg !203

else16:                                           ; preds = %then10
  %in_quotes45 = load i64, ptr %in_quotes, align 8, !dbg !208
  %cond46 = trunc i64 %in_quotes45 to i1, !dbg !208
  br i1 %cond46, label %then47, label %else48, !dbg !208

merge17:                                          ; preds = %merge49, %merge27
  %ifval53 = phi i64 [ %ifval44, %merge27 ], [ %add52, %merge49 ], !dbg !206
  br label %merge12, !dbg !206

then25:                                           ; preds = %then15
  %i28 = load i64, ptr %i, align 8, !dbg !209
  %add = add i64 %i28, 1, !dbg !209
  store i64 %add, ptr %i, align 8, !dbg !209
  %i29 = load i64, ptr %i, align 8, !dbg !209
  %lt30 = icmp slt i64 %i29, %call, !dbg !209
  %lt.i6431 = zext i1 %lt30 to i64, !dbg !209
  %cond32 = trunc i64 %lt.i6431 to i1, !dbg !209
  br i1 %cond32, label %then33, label %else34, !dbg !209

else26:                                           ; preds = %then15
  %in_quotes36 = load i64, ptr %in_quotes, align 8, !dbg !209
  %cond37 = trunc i64 %in_quotes36 to i1, !dbg !209
  br i1 %cond37, label %then38, label %else39, !dbg !209

merge27:                                          ; preds = %merge40, %merge35
  %ifval44 = phi i64 [ %ifval, %merge35 ], [ %add43, %merge40 ], !dbg !208
  br label %merge17, !dbg !208

then33:                                           ; preds = %then25
  br label %merge35, !dbg !209

else34:                                           ; preds = %then25
  br label %merge35, !dbg !209

merge35:                                          ; preds = %else34, %then33
  %ifval = phi i64 [ 0, %then33 ], [ 0, %else34 ], !dbg !209
  br label %merge27, !dbg !209

then38:                                           ; preds = %else26
  store i64 0, ptr %in_quotes, align 8, !dbg !210
  br label %merge40, !dbg !210

else39:                                           ; preds = %else26
  store i64 1, ptr %in_quotes, align 8, !dbg !211
  br label %merge40, !dbg !211

merge40:                                          ; preds = %else39, %then38
  %ifval41 = phi i64 [ 0, %then38 ], [ 1, %else39 ], !dbg !211
  %i42 = load i64, ptr %i, align 8, !dbg !208
  %add43 = add i64 %i42, 1, !dbg !208
  store i64 %add43, ptr %i, align 8, !dbg !208
  br label %merge27, !dbg !208

then47:                                           ; preds = %else16
  store i64 0, ptr %in_quotes, align 8, !dbg !212
  br label %merge49, !dbg !212

else48:                                           ; preds = %else16
  store i64 1, ptr %in_quotes, align 8, !dbg !213
  br label %merge49, !dbg !213

merge49:                                          ; preds = %else48, %then47
  %ifval50 = phi i64 [ 0, %then47 ], [ 1, %else48 ], !dbg !213
  %i51 = load i64, ptr %i, align 8, !dbg !206
  %add52 = add i64 %i51, 1, !dbg !206
  store i64 %add52, ptr %i, align 8, !dbg !206
  br label %merge17, !dbg !206

then57:                                           ; preds = %else11
  %in_quotes60 = load i64, ptr %in_quotes, align 8, !dbg !206
  %not.cmp = icmp eq i64 %in_quotes60, 0, !dbg !206
  %not = zext i1 %not.cmp to i64, !dbg !206
  %cond61 = trunc i64 %not to i1, !dbg !206
  br i1 %cond61, label %then62, label %else63, !dbg !206

else58:                                           ; preds = %else11
  %i73 = load i64, ptr %i, align 8, !dbg !207
  %add74 = add i64 %i73, 1, !dbg !207
  store i64 %add74, ptr %i, align 8, !dbg !207
  br label %merge59, !dbg !207

merge59:                                          ; preds = %else58, %merge64
  %ifval75 = phi i64 [ %add72, %merge64 ], [ %add74, %else58 ], !dbg !207
  br label %merge12, !dbg !207

then62:                                           ; preds = %then57
  %line65 = load ptr, ptr %line, align 8, !dbg !214
  %v.i6466 = ptrtoint ptr %line65 to i64, !dbg !214
  %i67 = load i64, ptr %i, align 8, !dbg !214
  %call68 = call ptr @slice(i64 %v.i6466, i64 0, i64 %i67), !dbg !214
  %r.i64 = ptrtoint ptr %call68 to i64, !dbg !214
  %before = alloca i64, align 8, !dbg !214
  store i64 %r.i64, ptr %before, align 8, !dbg !214
    #dbg_declare(ptr %before, !194, !DIExpression(), !215)
  %a.ptr = inttoptr i64 %r.i64 to ptr, !dbg !216
  %call69 = call ptr @toml_trim(ptr %a.ptr), !dbg !216
  %r.i6470 = ptrtoint ptr %call69 to i64, !dbg !216
  %ret.ptr = inttoptr i64 %r.i6470 to ptr, !dbg !216
  ret ptr %ret.ptr, !dbg !216

else63:                                           ; preds = %then57
  br label %merge64, !dbg !216

merge64:                                          ; preds = %else63
  %i71 = load i64, ptr %i, align 8, !dbg !217
  %add72 = add i64 %i71, 1, !dbg !217
  store i64 %add72, ptr %i, align 8, !dbg !217
  br label %merge59, !dbg !217
}

define ptr @toml_parse_line(ptr %0) !dbg !218 {
entry:
  %line = alloca ptr, align 8, !dbg !205
  store ptr %0, ptr %line, align 8, !dbg !205
  %line1 = load ptr, ptr %line, align 8, !dbg !226
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !226
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !226
  %call = call ptr @toml_skip_comment(ptr %a.ptr), !dbg !226
  %r.i64 = ptrtoint ptr %call to i64, !dbg !226
  %stripped = alloca i64, align 8, !dbg !226
  store i64 %r.i64, ptr %stripped, align 8, !dbg !226
    #dbg_declare(ptr %stripped, !220, !DIExpression(), !227)
  %call2 = call i64 @len(i64 %r.i64), !dbg !228
  %len = alloca i64, align 8, !dbg !228
  store i64 %call2, ptr %len, align 8, !dbg !228
    #dbg_declare(ptr %len, !221, !DIExpression(), !229)
  %eq = icmp eq i64 %call2, 0, !dbg !228
  %eq.i64 = zext i1 %eq to i64, !dbg !228
  %cond = trunc i64 %eq.i64 to i1, !dbg !228
  br i1 %cond, label %then, label %else, !dbg !228

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), !dbg !230

else:                                             ; preds = %entry
  br label %merge, !dbg !230

merge:                                            ; preds = %else
  %in_quotes = alloca i64, align 8, !dbg !231
  store i64 0, ptr %in_quotes, align 8, !dbg !231
    #dbg_declare(ptr %in_quotes, !222, !DIExpression(), !232)
  %eq_pos = alloca i64, align 8, !dbg !233
  store i64 -1, ptr %eq_pos, align 8, !dbg !233
    #dbg_declare(ptr %eq_pos, !223, !DIExpression(), !234)
  %i = alloca i64, align 8, !dbg !235
  store i64 0, ptr %i, align 8, !dbg !235
  br label %for.cond, !dbg !235

for.cond:                                         ; preds = %for.inc, %merge
  %i3 = load i64, ptr %i, align 8, !dbg !235
  %cmp = icmp slt i64 %i3, %call2, !dbg !235
  br i1 %cmp, label %for.body, label %for.end, !dbg !235

for.body:                                         ; preds = %for.cond
  %i4 = load i64, ptr %i, align 8, !dbg !236
  %chr = call i64 @byte_at(i64 %r.i64, i64 %i4), !dbg !236
  %b = alloca i64, align 8, !dbg !236
  store i64 %chr, ptr %b, align 8, !dbg !236
    #dbg_declare(ptr %b, !224, !DIExpression(), !237)
  %eq5 = icmp eq i64 %chr, 34, !dbg !236
  %eq.i646 = zext i1 %eq5 to i64, !dbg !236
  %cond7 = trunc i64 %eq.i646 to i1, !dbg !236
  br i1 %cond7, label %then8, label %else9, !dbg !236

for.inc:                                          ; preds = %merge10
  %i.cur = load i64, ptr %i, align 8, !dbg !238
  %i.next = add i64 %i.cur, 1, !dbg !238
  store i64 %i.next, ptr %i, align 8, !dbg !238
  br label %for.cond, !dbg !238

for.end:                                          ; preds = %for.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), !dbg !239

then8:                                            ; preds = %for.body
  %in_quotes11 = load i64, ptr %in_quotes, align 8, !dbg !236
  %cond12 = trunc i64 %in_quotes11 to i1, !dbg !236
  br i1 %cond12, label %then13, label %else14, !dbg !236

else9:                                            ; preds = %for.body
  %eq16 = icmp eq i64 %chr, 61, !dbg !240
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !240
  %cond18 = trunc i64 %eq.i6417 to i1, !dbg !240
  br i1 %cond18, label %then19, label %else20, !dbg !240

merge10:                                          ; preds = %merge21, %merge15
  %ifval41 = phi i64 [ %ifval, %merge15 ], [ %ifval40, %merge21 ], !dbg !238
  br label %for.inc, !dbg !238

then13:                                           ; preds = %then8
  store i64 0, ptr %in_quotes, align 8, !dbg !241
  br label %merge15, !dbg !241

else14:                                           ; preds = %then8
  store i64 1, ptr %in_quotes, align 8, !dbg !240
  br label %merge15, !dbg !240

merge15:                                          ; preds = %else14, %then13
  %ifval = phi i64 [ 0, %then13 ], [ 1, %else14 ], !dbg !240
  br label %merge10, !dbg !240

then19:                                           ; preds = %else9
  %in_quotes22 = load i64, ptr %in_quotes, align 8, !dbg !240
  %not.cmp = icmp eq i64 %in_quotes22, 0, !dbg !240
  %not = zext i1 %not.cmp to i64, !dbg !240
  %cond23 = trunc i64 %not to i1, !dbg !240
  br i1 %cond23, label %then24, label %else25, !dbg !240

else20:                                           ; preds = %else9
  br label %merge21, !dbg !238

merge21:                                          ; preds = %else20, %merge26
  %ifval40 = phi i64 [ %ifval39, %merge26 ], [ 0, %else20 ], !dbg !238
  br label %merge10, !dbg !238

then24:                                           ; preds = %then19
  %i27 = load i64, ptr %i, align 8, !dbg !242
  store i64 %i27, ptr %eq_pos, align 8, !dbg !242
  %eq_pos28 = load i64, ptr %eq_pos, align 8, !dbg !242
  %ge = icmp sge i64 %eq_pos28, 0, !dbg !242
  %ge.i64 = zext i1 %ge to i64, !dbg !242
  %cond29 = trunc i64 %ge.i64 to i1, !dbg !242
  br i1 %cond29, label %then30, label %else31, !dbg !242

else25:                                           ; preds = %then19
  br label %merge26, !dbg !238

merge26:                                          ; preds = %else25, %merge32
  %ifval39 = phi i64 [ 0, %merge32 ], [ 0, %else25 ], !dbg !238
  br label %merge21, !dbg !238

then30:                                           ; preds = %then24
  %eq_pos33 = load i64, ptr %eq_pos, align 8, !dbg !243
  %add = add i64 %eq_pos33, 1, !dbg !243
  %call34 = call ptr @slice(i64 %r.i64, i64 %add, i64 %call2), !dbg !243
  %r.i6435 = ptrtoint ptr %call34 to i64, !dbg !243
  %raw_val = alloca i64, align 8, !dbg !243
  store i64 %r.i6435, ptr %raw_val, align 8, !dbg !243
    #dbg_declare(ptr %raw_val, !225, !DIExpression(), !244)
  %a.ptr36 = inttoptr i64 %r.i6435 to ptr, !dbg !238
  %call37 = call ptr @toml_trim(ptr %a.ptr36), !dbg !238
  %r.i6438 = ptrtoint ptr %call37 to i64, !dbg !238
  %ret.ptr = inttoptr i64 %r.i6438 to ptr, !dbg !238
  ret ptr %ret.ptr, !dbg !238

else31:                                           ; preds = %then24
  br label %merge32, !dbg !238

merge32:                                          ; preds = %else31
  br label %merge26, !dbg !238
}

define ptr @toml_extract_section_name(ptr %0) !dbg !245 {
entry:
  %line = alloca ptr, align 8, !dbg !239
  store ptr %0, ptr %line, align 8, !dbg !239
  %line1 = load ptr, ptr %line, align 8, !dbg !251
  %v.i64 = ptrtoint ptr %line1 to i64, !dbg !251
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !251
  %call = call ptr @toml_trim(ptr %a.ptr), !dbg !251
  %r.i64 = ptrtoint ptr %call to i64, !dbg !251
  %trimmed = alloca i64, align 8, !dbg !251
  store i64 %r.i64, ptr %trimmed, align 8, !dbg !251
    #dbg_declare(ptr %trimmed, !247, !DIExpression(), !252)
  %call2 = call i64 @len(i64 %r.i64), !dbg !253
  %len = alloca i64, align 8, !dbg !253
  store i64 %call2, ptr %len, align 8, !dbg !253
    #dbg_declare(ptr %len, !248, !DIExpression(), !254)
  %lt = icmp slt i64 %call2, 3, !dbg !253
  %lt.i64 = zext i1 %lt to i64, !dbg !253
  %cond = trunc i64 %lt.i64 to i1, !dbg !253
  br i1 %cond, label %then, label %else, !dbg !253

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), !dbg !255

else:                                             ; preds = %entry
  br label %merge, !dbg !255

merge:                                            ; preds = %else
  %chr = call i64 @byte_at(i64 %r.i64, i64 0), !dbg !255
  %eq = icmp eq i64 %chr, 91, !dbg !255
  %eq.i64 = zext i1 %eq to i64, !dbg !255
  %cond3 = trunc i64 %eq.i64 to i1, !dbg !255
  br i1 %cond3, label %then4, label %else5, !dbg !255

then4:                                            ; preds = %merge
  %ge = icmp sge i64 %call2, 4, !dbg !255
  %ge.i64 = zext i1 %ge to i64, !dbg !255
  %cond7 = trunc i64 %ge.i64 to i1, !dbg !255
  br i1 %cond7, label %then8, label %else9, !dbg !255

else5:                                            ; preds = %merge
  br label %merge6, !dbg !256

merge6:                                           ; preds = %else5, %merge47
  %ifval56 = phi i64 [ 0, %merge47 ], [ 0, %else5 ], !dbg !256
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), !dbg !257

then8:                                            ; preds = %then4
  %chr11 = call i64 @byte_at(i64 %r.i64, i64 1), !dbg !255
  %eq12 = icmp eq i64 %chr11, 91, !dbg !255
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !255
  %cond14 = trunc i64 %eq.i6413 to i1, !dbg !255
  br i1 %cond14, label %then15, label %else16, !dbg !255

else9:                                            ; preds = %then4
  br label %merge10, !dbg !258

merge10:                                          ; preds = %else9, %merge17
  %ifval39 = phi i64 [ 0, %merge17 ], [ 0, %else9 ], !dbg !258
  %sub40 = sub i64 %call2, 1, !dbg !258
  %chr41 = call i64 @byte_at(i64 %r.i64, i64 %sub40), !dbg !258
  %eq42 = icmp eq i64 %chr41, 93, !dbg !258
  %eq.i6443 = zext i1 %eq42 to i64, !dbg !258
  %cond44 = trunc i64 %eq.i6443 to i1, !dbg !258
  br i1 %cond44, label %then45, label %else46, !dbg !258

then15:                                           ; preds = %then8
  %sub = sub i64 %call2, 1, !dbg !255
  %chr18 = call i64 @byte_at(i64 %r.i64, i64 %sub), !dbg !255
  %eq19 = icmp eq i64 %chr18, 93, !dbg !255
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !255
  %cond21 = trunc i64 %eq.i6420 to i1, !dbg !255
  br i1 %cond21, label %then22, label %else23, !dbg !255

else16:                                           ; preds = %then8
  br label %merge17, !dbg !258

merge17:                                          ; preds = %else16
  br label %merge10, !dbg !258

then22:                                           ; preds = %then15
  %sub25 = sub i64 %call2, 2, !dbg !255
  %chr26 = call i64 @byte_at(i64 %r.i64, i64 %sub25), !dbg !255
  %eq27 = icmp eq i64 %chr26, 93, !dbg !255
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !255
  %cond29 = trunc i64 %eq.i6428 to i1, !dbg !255
  br i1 %cond29, label %then30, label %else31, !dbg !255

else23:                                           ; preds = %then15
  br label %merge24, !dbg !259

merge24:                                          ; preds = %else23, %merge32
  %ifval = phi i64 [ 0, %merge32 ], [ 0, %else23 ], !dbg !259
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), !dbg !258

then30:                                           ; preds = %then22
  %sub33 = sub i64 %call2, 2, !dbg !260
  %call34 = call ptr @slice(i64 %r.i64, i64 2, i64 %sub33), !dbg !260
  %r.i6435 = ptrtoint ptr %call34 to i64, !dbg !260
  %inner = alloca i64, align 8, !dbg !260
  store i64 %r.i6435, ptr %inner, align 8, !dbg !260
    #dbg_declare(ptr %inner, !249, !DIExpression(), !261)
  %a.ptr36 = inttoptr i64 %r.i6435 to ptr, !dbg !259
  %call37 = call ptr @toml_trim(ptr %a.ptr36), !dbg !259
  %r.i6438 = ptrtoint ptr %call37 to i64, !dbg !259
  %ret.ptr = inttoptr i64 %r.i6438 to ptr, !dbg !259
  ret ptr %ret.ptr, !dbg !259

else31:                                           ; preds = %then22
  br label %merge32, !dbg !259

merge32:                                          ; preds = %else31
  br label %merge24, !dbg !259

then45:                                           ; preds = %merge10
  %sub48 = sub i64 %call2, 1, !dbg !262
  %call49 = call ptr @slice(i64 %r.i64, i64 1, i64 %sub48), !dbg !262
  %r.i6450 = ptrtoint ptr %call49 to i64, !dbg !262
  %inner51 = alloca i64, align 8, !dbg !262
  store i64 %r.i6450, ptr %inner51, align 8, !dbg !262
    #dbg_declare(ptr %inner51, !250, !DIExpression(), !263)
  %a.ptr52 = inttoptr i64 %r.i6450 to ptr, !dbg !256
  %call53 = call ptr @toml_trim(ptr %a.ptr52), !dbg !256
  %r.i6454 = ptrtoint ptr %call53 to i64, !dbg !256
  %ret.ptr55 = inttoptr i64 %r.i6454 to ptr, !dbg !256
  ret ptr %ret.ptr55, !dbg !256

else46:                                           ; preds = %merge10
  br label %merge47, !dbg !256

merge47:                                          ; preds = %else46
  br label %merge6, !dbg !256
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/encoding/toml.vl", directory: ".")
!2 = distinct !DISubprogram(name: "toml_is_alpha", linkageName: "toml_is_alpha", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 11, column: 22, scope: !2)
!6 = !DILocation(line: 14, column: 23, scope: !2)
!7 = !DILocation(line: 16, column: 5, scope: !2)
!8 = distinct !DISubprogram(name: "toml_is_digit", linkageName: "toml_is_digit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!9 = !DILocation(line: 22, column: 22, scope: !8)
!10 = !DILocation(line: 24, column: 5, scope: !8)
!11 = distinct !DISubprogram(name: "toml_is_bare_key_char", linkageName: "toml_is_bare_key_char", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!12 = !DILocation(line: 29, column: 27, scope: !11)
!13 = !DILocation(line: 30, column: 27, scope: !11)
!14 = !DILocation(line: 31, column: 18, scope: !11)
!15 = !DILocation(line: 32, column: 18, scope: !11)
!16 = !DILocation(line: 33, column: 5, scope: !11)
!17 = distinct !DISubprogram(name: "toml_is_ws", linkageName: "toml_is_ws", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!18 = !DILocation(line: 38, column: 18, scope: !17)
!19 = !DILocation(line: 39, column: 17, scope: !17)
!20 = !DILocation(line: 40, column: 5, scope: !17)
!21 = distinct !DISubprogram(name: "toml_byte_chr", linkageName: "toml_byte_chr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !22)
!22 = !{!23, !25, !26}
!23 = !DILocalVariable(name: "lo", scope: !21, file: !1, line: 45, type: !24)
!24 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!25 = !DILocalVariable(name: "hi", scope: !21, file: !1, line: 46, type: !24)
!26 = !DILocalVariable(name: "qr", scope: !21, file: !1, line: 54, type: !24)
!27 = !DILocation(line: 45, column: 5, scope: !21)
!28 = !DILocation(line: 45, scope: !21)
!29 = !DILocation(line: 46, column: 5, scope: !21)
!30 = !DILocation(line: 46, scope: !21)
!31 = !DILocation(line: 47, column: 19, scope: !21)
!32 = !DILocation(line: 48, column: 19, scope: !21)
!33 = !DILocation(line: 49, column: 20, scope: !21)
!34 = !DILocation(line: 50, column: 20, scope: !21)
!35 = !DILocation(line: 51, column: 20, scope: !21)
!36 = !DILocation(line: 52, column: 20, scope: !21)
!37 = !DILocation(line: 54, column: 9, scope: !21)
!38 = !DILocation(line: 54, scope: !21)
!39 = !DILocation(line: 57, column: 9, scope: !21)
!40 = !DILocation(line: 61, column: 13, scope: !21)
!41 = !DILocation(line: 64, column: 5, scope: !21)
!42 = distinct !DISubprogram(name: "toml_i64_to_str", linkageName: "toml_i64_to_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !43)
!43 = !{!44, !45, !46, !47, !48, !49}
!44 = !DILocalVariable(name: "digits", scope: !42, file: !1, line: 70, type: !24)
!45 = !DILocalVariable(name: "result", scope: !42, file: !1, line: 71, type: !24)
!46 = !DILocalVariable(name: "v", scope: !42, file: !1, line: 72, type: !24)
!47 = !DILocalVariable(name: "is_neg", scope: !42, file: !1, line: 73, type: !24)
!48 = !DILocalVariable(name: "d", scope: !42, file: !1, line: 79, type: !24)
!49 = !DILocalVariable(name: "ch", scope: !42, file: !1, line: 80, type: !24)
!50 = !DILocation(line: 69, column: 19, scope: !42)
!51 = !DILocation(line: 70, column: 5, scope: !42)
!52 = !DILocation(line: 70, scope: !42)
!53 = !DILocation(line: 71, column: 5, scope: !42)
!54 = !DILocation(line: 71, scope: !42)
!55 = !DILocation(line: 72, column: 5, scope: !42)
!56 = !DILocation(line: 72, scope: !42)
!57 = !DILocation(line: 73, column: 5, scope: !42)
!58 = !DILocation(line: 73, scope: !42)
!59 = !DILocation(line: 75, column: 16, scope: !42)
!60 = !DILocation(line: 76, column: 11, scope: !42)
!61 = !DILocation(line: 78, column: 5, scope: !42)
!62 = !DILocation(line: 79, column: 9, scope: !42)
!63 = !DILocation(line: 79, scope: !42)
!64 = !DILocation(line: 80, column: 9, scope: !42)
!65 = !DILocation(line: 80, scope: !42)
!66 = !DILocation(line: 81, column: 16, scope: !42)
!67 = !DILocation(line: 82, column: 11, scope: !42)
!68 = !DILocation(line: 85, column: 16, scope: !42)
!69 = !DILocation(line: 87, column: 5, scope: !42)
!70 = distinct !DISubprogram(name: "toml_skip_ws", linkageName: "toml_skip_ws", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !71)
!71 = !{!72}
!72 = !DILocalVariable(name: "i", scope: !70, file: !1, line: 92, type: !24)
!73 = !DILocation(line: 92, column: 5, scope: !70)
!74 = !DILocation(line: 92, scope: !70)
!75 = !DILocation(line: 93, column: 5, scope: !70)
!76 = !DILocation(line: 99, column: 5, scope: !70)
!77 = !DILocation(line: 95, column: 13, scope: !70)
!78 = !DILocation(line: 97, column: 11, scope: !70)
!79 = distinct !DISubprogram(name: "toml_trim", linkageName: "toml_trim", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !80)
!80 = !{!81, !82, !83}
!81 = !DILocalVariable(name: "len", scope: !79, file: !1, line: 104, type: !24)
!82 = !DILocalVariable(name: "start", scope: !79, file: !1, line: 106, type: !24)
!83 = !DILocalVariable(name: "end", scope: !79, file: !1, line: 108, type: !24)
!84 = !DILocation(line: 104, column: 5, scope: !79)
!85 = !DILocation(line: 104, scope: !79)
!86 = !DILocation(line: 105, column: 19, scope: !79)
!87 = !DILocation(line: 106, column: 5, scope: !79)
!88 = !DILocation(line: 106, scope: !79)
!89 = !DILocation(line: 107, column: 23, scope: !79)
!90 = !DILocation(line: 108, column: 5, scope: !79)
!91 = !DILocation(line: 108, scope: !79)
!92 = !DILocation(line: 109, column: 5, scope: !79)
!93 = !DILocation(line: 115, column: 5, scope: !79)
!94 = !DILocation(line: 111, column: 13, scope: !79)
!95 = !DILocation(line: 113, column: 13, scope: !79)
!96 = distinct !DISubprogram(name: "toml_escape_string", linkageName: "toml_escape_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !97)
!97 = !{!98, !99, !100, !101, !102, !103}
!98 = !DILocalVariable(name: "len", scope: !96, file: !1, line: 123, type: !24)
!99 = !DILocalVariable(name: "result", scope: !96, file: !1, line: 125, type: !24)
!100 = !DILocalVariable(name: "b", scope: !96, file: !1, line: 127, type: !24)
!101 = !DILocalVariable(name: "bslash", scope: !96, file: !1, line: 133, type: !24)
!102 = !DILocalVariable(name: "dquote", scope: !96, file: !1, line: 134, type: !24)
!103 = !DILocalVariable(name: "ch", scope: !96, file: !1, line: 152, type: !24)
!104 = !DILocation(line: 123, column: 5, scope: !96)
!105 = !DILocation(line: 123, scope: !96)
!106 = !DILocation(line: 124, column: 19, scope: !96)
!107 = !DILocation(line: 125, column: 5, scope: !96)
!108 = !DILocation(line: 125, scope: !96)
!109 = !DILocation(line: 126, column: 5, scope: !96)
!110 = !DILocation(line: 127, column: 9, scope: !96)
!111 = !DILocation(line: 127, scope: !96)
!112 = !DILocation(line: 153, column: 20, scope: !96)
!113 = !DILocation(line: 156, column: 5, scope: !96)
!114 = !DILocation(line: 130, column: 20, scope: !96)
!115 = !DILocation(line: 133, column: 13, scope: !96)
!116 = !DILocation(line: 133, scope: !96)
!117 = !DILocation(line: 134, column: 13, scope: !96)
!118 = !DILocation(line: 134, scope: !96)
!119 = !DILocation(line: 135, column: 20, scope: !96)
!120 = !DILocation(line: 138, column: 20, scope: !96)
!121 = !DILocation(line: 141, column: 20, scope: !96)
!122 = !DILocation(line: 144, column: 20, scope: !96)
!123 = !DILocation(line: 147, column: 20, scope: !96)
!124 = !DILocation(line: 150, column: 20, scope: !96)
!125 = !DILocation(line: 152, column: 13, scope: !96)
!126 = !DILocation(line: 152, scope: !96)
!127 = distinct !DISubprogram(name: "toml_format_string", linkageName: "toml_format_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !128)
!128 = !{!129, !130}
!129 = !DILocalVariable(name: "escaped", scope: !127, file: !1, line: 161, type: !24)
!130 = !DILocalVariable(name: "dq", scope: !127, file: !1, line: 162, type: !24)
!131 = !DILocation(line: 161, column: 5, scope: !127)
!132 = !DILocation(line: 161, scope: !127)
!133 = !DILocation(line: 162, column: 5, scope: !127)
!134 = !DILocation(line: 162, scope: !127)
!135 = !DILocation(line: 163, column: 5, scope: !127)
!136 = distinct !DISubprogram(name: "toml_format_number", linkageName: "toml_format_number", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!137 = !DILocation(line: 168, column: 5, scope: !136)
!138 = distinct !DISubprogram(name: "toml_format_bool", linkageName: "toml_format_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!139 = !DILocation(line: 173, column: 14, scope: !138)
!140 = !DILocation(line: 174, column: 5, scope: !138)
!141 = distinct !DISubprogram(name: "toml_format_kv", linkageName: "toml_format_kv", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !142)
!142 = !{!143}
!143 = !DILocalVariable(name: "qk", scope: !141, file: !1, line: 179, type: !24)
!144 = !DILocation(line: 179, column: 5, scope: !141)
!145 = !DILocation(line: 179, scope: !141)
!146 = !DILocation(line: 180, column: 5, scope: !141)
!147 = distinct !DISubprogram(name: "toml_quote_key", linkageName: "toml_quote_key", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!148 = !DILocation(line: 205, column: 5, scope: !149)
!149 = distinct !DISubprogram(name: "toml_is_bare_key", linkageName: "toml_is_bare_key", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !150)
!150 = !{!151}
!151 = !DILocalVariable(name: "len", scope: !149, file: !1, line: 198, type: !24)
!152 = !DILocation(line: 211, column: 9, scope: !147)
!153 = !DILocation(line: 213, column: 5, scope: !147)
!154 = distinct !DISubprogram(name: "toml_format_section", linkageName: "toml_format_section", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!155 = !DILocation(line: 185, column: 5, scope: !154)
!156 = distinct !DISubprogram(name: "toml_format_array_section", linkageName: "toml_format_array_section", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!157 = !DILocation(line: 190, column: 5, scope: !156)
!158 = !DILocation(line: 198, column: 5, scope: !149)
!159 = !DILocation(line: 198, scope: !149)
!160 = !DILocation(line: 199, column: 19, scope: !149)
!161 = !DILocation(line: 200, column: 5, scope: !149)
!162 = !DILocation(line: 202, column: 13, scope: !149)
!163 = distinct !DISubprogram(name: "toml_validate_key", linkageName: "toml_validate_key", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !164)
!164 = !{!165}
!165 = !DILocalVariable(name: "len", scope: !163, file: !1, line: 219, type: !24)
!166 = !DILocation(line: 219, column: 5, scope: !163)
!167 = !DILocation(line: 219, scope: !163)
!168 = !DILocation(line: 220, column: 19, scope: !163)
!169 = !DILocation(line: 222, column: 32, scope: !163)
!170 = !DILocation(line: 227, column: 17, scope: !163)
!171 = !DILocation(line: 231, column: 5, scope: !163)
!172 = distinct !DISubprogram(name: "toml_is_comment", linkageName: "toml_is_comment", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !173)
!173 = !{!174}
!174 = !DILocalVariable(name: "trimmed", scope: !172, file: !1, line: 238, type: !24)
!175 = !DILocation(line: 238, column: 5, scope: !172)
!176 = !DILocation(line: 238, scope: !172)
!177 = !DILocation(line: 239, column: 29, scope: !172)
!178 = !DILocation(line: 240, column: 27, scope: !172)
!179 = !DILocation(line: 241, column: 5, scope: !172)
!180 = distinct !DISubprogram(name: "toml_is_section", linkageName: "toml_is_section", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !181)
!181 = !{!182}
!182 = !DILocalVariable(name: "trimmed", scope: !180, file: !1, line: 246, type: !24)
!183 = !DILocation(line: 246, column: 5, scope: !180)
!184 = !DILocation(line: 246, scope: !180)
!185 = !DILocation(line: 247, column: 29, scope: !180)
!186 = !DILocation(line: 248, column: 27, scope: !180)
!187 = !DILocation(line: 249, column: 5, scope: !180)
!188 = distinct !DISubprogram(name: "toml_skip_comment", linkageName: "toml_skip_comment", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !189)
!189 = !{!190, !191, !192, !193, !194}
!190 = !DILocalVariable(name: "len", scope: !188, file: !1, line: 255, type: !24)
!191 = !DILocalVariable(name: "in_quotes", scope: !188, file: !1, line: 257, type: !24)
!192 = !DILocalVariable(name: "i", scope: !188, file: !1, line: 258, type: !24)
!193 = !DILocalVariable(name: "b", scope: !188, file: !1, line: 260, type: !24)
!194 = !DILocalVariable(name: "before", scope: !188, file: !1, line: 290, type: !24)
!195 = !DILocation(line: 255, column: 5, scope: !188)
!196 = !DILocation(line: 255, scope: !188)
!197 = !DILocation(line: 256, column: 19, scope: !188)
!198 = !DILocation(line: 257, column: 5, scope: !188)
!199 = !DILocation(line: 257, scope: !188)
!200 = !DILocation(line: 258, column: 5, scope: !188)
!201 = !DILocation(line: 258, scope: !188)
!202 = !DILocation(line: 259, column: 5, scope: !188)
!203 = !DILocation(line: 260, column: 9, scope: !188)
!204 = !DILocation(line: 260, scope: !188)
!205 = !DILocation(line: 298, column: 5, scope: !188)
!206 = !DILocation(line: 285, column: 19, scope: !188)
!207 = !DILocation(line: 295, column: 15, scope: !188)
!208 = !DILocation(line: 277, column: 23, scope: !188)
!209 = !DILocation(line: 266, column: 23, scope: !188)
!210 = !DILocation(line: 273, column: 35, scope: !188)
!211 = !DILocation(line: 275, column: 35, scope: !188)
!212 = !DILocation(line: 281, column: 31, scope: !188)
!213 = !DILocation(line: 283, column: 31, scope: !188)
!214 = !DILocation(line: 290, column: 17, scope: !188)
!215 = !DILocation(line: 290, scope: !188)
!216 = !DILocation(line: 291, column: 17, scope: !188)
!217 = !DILocation(line: 293, column: 15, scope: !188)
!218 = distinct !DISubprogram(name: "toml_parse_line", linkageName: "toml_parse_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !219)
!219 = !{!220, !221, !222, !223, !224, !225}
!220 = !DILocalVariable(name: "stripped", scope: !218, file: !1, line: 304, type: !24)
!221 = !DILocalVariable(name: "len", scope: !218, file: !1, line: 305, type: !24)
!222 = !DILocalVariable(name: "in_quotes", scope: !218, file: !1, line: 308, type: !24)
!223 = !DILocalVariable(name: "eq_pos", scope: !218, file: !1, line: 309, type: !24)
!224 = !DILocalVariable(name: "b", scope: !218, file: !1, line: 311, type: !24)
!225 = !DILocalVariable(name: "raw_val", scope: !218, file: !1, line: 326, type: !24)
!226 = !DILocation(line: 304, column: 5, scope: !218)
!227 = !DILocation(line: 304, scope: !218)
!228 = !DILocation(line: 305, column: 5, scope: !218)
!229 = !DILocation(line: 305, scope: !218)
!230 = !DILocation(line: 306, column: 19, scope: !218)
!231 = !DILocation(line: 308, column: 5, scope: !218)
!232 = !DILocation(line: 308, scope: !218)
!233 = !DILocation(line: 309, column: 5, scope: !218)
!234 = !DILocation(line: 309, scope: !218)
!235 = !DILocation(line: 310, column: 5, scope: !218)
!236 = !DILocation(line: 311, column: 9, scope: !218)
!237 = !DILocation(line: 311, scope: !218)
!238 = !DILocation(line: 327, column: 21, scope: !218)
!239 = !DILocation(line: 332, column: 5, scope: !218)
!240 = !DILocation(line: 316, column: 27, scope: !218)
!241 = !DILocation(line: 314, column: 27, scope: !218)
!242 = !DILocation(line: 320, column: 24, scope: !218)
!243 = !DILocation(line: 326, column: 21, scope: !218)
!244 = !DILocation(line: 326, scope: !218)
!245 = distinct !DISubprogram(name: "toml_extract_section_name", linkageName: "toml_extract_section_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !246)
!246 = !{!247, !248, !249, !250}
!247 = !DILocalVariable(name: "trimmed", scope: !245, file: !1, line: 338, type: !24)
!248 = !DILocalVariable(name: "len", scope: !245, file: !1, line: 339, type: !24)
!249 = !DILocalVariable(name: "inner", scope: !245, file: !1, line: 348, type: !24)
!250 = !DILocalVariable(name: "inner", scope: !245, file: !1, line: 357, type: !24)
!251 = !DILocation(line: 338, column: 5, scope: !245)
!252 = !DILocation(line: 338, scope: !245)
!253 = !DILocation(line: 339, column: 5, scope: !245)
!254 = !DILocation(line: 339, scope: !245)
!255 = !DILocation(line: 340, column: 18, scope: !245)
!256 = !DILocation(line: 358, column: 13, scope: !245)
!257 = !DILocation(line: 361, column: 5, scope: !245)
!258 = !DILocation(line: 352, column: 17, scope: !245)
!259 = !DILocation(line: 349, column: 25, scope: !245)
!260 = !DILocation(line: 348, column: 25, scope: !245)
!261 = !DILocation(line: 348, scope: !245)
!262 = !DILocation(line: 357, column: 13, scope: !245)
!263 = !DILocation(line: 357, scope: !245)
