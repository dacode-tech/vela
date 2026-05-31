; ModuleID = 'bootstrap/stage2/src/stdlib/encoding/hex.vl'
source_filename = "bootstrap/stage2/src/stdlib/encoding/hex.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" !\00" }>
@.vstr.1 = internal constant <{ i64, [93 x i8] }> <{ i64 92, [93 x i8] c"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\\]^_`abcdefghijklmnopqrstuvwxyz{|}~\00" }>
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\09\00" }>
@.vstr.4 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.5 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0D\00" }>
@.vstr.6 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A\22\0A\00" }>
@.vstr.7 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.8 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"0123456789abcdef\00" }>
@.vstr.9 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.10 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.11 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.12 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.13 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"0123456789abcdef\00" }>
@.vstr.14 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.15 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"0123456789ABCDEF\00" }>
@.vstr.16 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.17 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.20 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.21 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.22 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"0123456789abcdef\00" }>
@.vstr.23 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.29 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.30 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"   \00" }>
@.vstr.31 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.32 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.33 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.34 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"  |\00" }>
@.vstr.35 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"|\00" }>
@.vstr.36 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>

declare i64 @println(i64)

define internal i64 @hex_chr(i64 %0) !dbg !2 {
entry:
  %val = alloca i64, align 8
  store i64 %0, ptr %val, align 8
  %lo = alloca i64, align 8, !dbg !10
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %lo, align 8, !dbg !10
    #dbg_declare(ptr %lo, !6, !DIExpression(), !11)
  %hi = alloca i64, align 8, !dbg !12
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [93 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %hi, align 8, !dbg !12
    #dbg_declare(ptr %hi, !8, !DIExpression(), !13)
  %val1 = load i64, ptr %val, align 8, !dbg !12, !tbaa !14
  %eq = icmp eq i64 %val1, 0, !dbg !12
  %eq.i64 = zext i1 %eq to i64, !dbg !12
  %cond = trunc i64 %eq.i64 to i1, !dbg !12
  br i1 %cond, label %then, label %else, !dbg !12

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !18

else:                                             ; preds = %entry
  br label %merge, !dbg !18

merge:                                            ; preds = %else
  %val2 = load i64, ptr %val, align 8, !dbg !18, !tbaa !14
  %eq3 = icmp eq i64 %val2, 9, !dbg !18
  %eq.i644 = zext i1 %eq3 to i64, !dbg !18
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !18
  br i1 %cond5, label %then6, label %else7, !dbg !18

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !19

else7:                                            ; preds = %merge
  br label %merge8, !dbg !19

merge8:                                           ; preds = %else7
  %val9 = load i64, ptr %val, align 8, !dbg !19, !tbaa !14
  %eq10 = icmp eq i64 %val9, 10, !dbg !19
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !19
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !19
  br i1 %cond12, label %then13, label %else14, !dbg !19

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !20

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !20

merge15:                                          ; preds = %else14
  %val16 = load i64, ptr %val, align 8, !dbg !20, !tbaa !14
  %eq17 = icmp eq i64 %val16, 13, !dbg !20
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !20
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !20
  br i1 %cond19, label %then20, label %else21, !dbg !20

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !21

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !21

merge22:                                          ; preds = %else21
  %val23 = load i64, ptr %val, align 8, !dbg !21, !tbaa !14
  %eq24 = icmp eq i64 %val23, 32, !dbg !21
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !21
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !21
  br i1 %cond26, label %then27, label %else28, !dbg !21

then27:                                           ; preds = %merge22
  %call = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 0, i64 1), !dbg !22
  ret i64 %call, !dbg !22

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !22

merge29:                                          ; preds = %else28
  %val30 = load i64, ptr %val, align 8, !dbg !22, !tbaa !14
  %eq31 = icmp eq i64 %val30, 33, !dbg !22
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !22
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !22
  br i1 %cond33, label %then34, label %else35, !dbg !22

then34:                                           ; preds = %merge29
  %call37 = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 1, i64 2), !dbg !23
  ret i64 %call37, !dbg !23

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !23

merge36:                                          ; preds = %else35
  %val38 = load i64, ptr %val, align 8, !dbg !23, !tbaa !14
  %eq39 = icmp eq i64 %val38, 34, !dbg !23
  %eq.i6440 = zext i1 %eq39 to i64, !dbg !23
  %cond41 = trunc i64 %eq.i6440 to i1, !dbg !23
  br i1 %cond41, label %then42, label %else43, !dbg !23

then42:                                           ; preds = %merge36
  %qr = alloca i64, align 8, !dbg !24
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %qr, align 8, !dbg !24
    #dbg_declare(ptr %qr, !9, !DIExpression(), !25)
  %call45 = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 1, i64 2), !dbg !26
  ret i64 %call45, !dbg !26

else43:                                           ; preds = %merge36
  br label %merge44, !dbg !26

merge44:                                          ; preds = %else43
  %val46 = load i64, ptr %val, align 8, !dbg !26, !tbaa !14
  %ge = icmp sge i64 %val46, 35, !dbg !26
  %ge.i64 = zext i1 %ge to i64, !dbg !26
  %cond47 = trunc i64 %ge.i64 to i1, !dbg !26
  br i1 %cond47, label %then48, label %else49, !dbg !26

then48:                                           ; preds = %merge44
  %val51 = load i64, ptr %val, align 8, !dbg !26, !tbaa !14
  %le = icmp sle i64 %val51, 126, !dbg !26
  %le.i64 = zext i1 %le to i64, !dbg !26
  %cond52 = trunc i64 %le.i64 to i1, !dbg !26
  br i1 %cond52, label %then53, label %else54, !dbg !26

else49:                                           ; preds = %merge44
  br label %merge50, !dbg !27

merge50:                                          ; preds = %else49, %merge55
  %ifval = phi i64 [ 0, %merge55 ], [ 0, %else49 ], !dbg !27
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !28

then53:                                           ; preds = %then48
  %val56 = load i64, ptr %val, align 8, !dbg !27, !tbaa !14
  %sub = sub i64 %val56, 35, !dbg !27
  %val57 = load i64, ptr %val, align 8, !dbg !27, !tbaa !14
  %sub58 = sub i64 %val57, 35, !dbg !27
  %add = add i64 %sub58, 1, !dbg !27
  %call59 = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [93 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %sub, i64 %add), !dbg !27
  ret i64 %call59, !dbg !27

else54:                                           ; preds = %then48
  br label %merge55, !dbg !27

merge55:                                          ; preds = %else54
  br label %merge50, !dbg !27
}

declare i64 @slice(i64, i64, i64)

define internal i64 @hex_nibble_val(i64 %0) !dbg !29 {
entry:
  %b = alloca i64, align 8, !dbg !28
  store i64 %0, ptr %b, align 8, !dbg !28
  %b1 = load i64, ptr %b, align 8, !dbg !28, !tbaa !14
  %ge = icmp sge i64 %b1, 48, !dbg !28
  %ge.i64 = zext i1 %ge to i64, !dbg !28
  %cond = trunc i64 %ge.i64 to i1, !dbg !28
  br i1 %cond, label %then, label %else, !dbg !28

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !28, !tbaa !14
  %le = icmp sle i64 %b2, 57, !dbg !28
  %le.i64 = zext i1 %le to i64, !dbg !28
  %cond3 = trunc i64 %le.i64 to i1, !dbg !28
  br i1 %cond3, label %then4, label %else5, !dbg !28

else:                                             ; preds = %entry
  br label %merge, !dbg !30

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !30
  %b8 = load i64, ptr %b, align 8, !dbg !30, !tbaa !14
  %ge9 = icmp sge i64 %b8, 65, !dbg !30
  %ge.i6410 = zext i1 %ge9 to i64, !dbg !30
  %cond11 = trunc i64 %ge.i6410 to i1, !dbg !30
  br i1 %cond11, label %then12, label %else13, !dbg !30

then4:                                            ; preds = %then
  %b7 = load i64, ptr %b, align 8, !dbg !30, !tbaa !14
  %sub = sub i64 %b7, 48, !dbg !30
  ret i64 %sub, !dbg !30

else5:                                            ; preds = %then
  br label %merge6, !dbg !30

merge6:                                           ; preds = %else5
  br label %merge, !dbg !30

then12:                                           ; preds = %merge
  %b15 = load i64, ptr %b, align 8, !dbg !30, !tbaa !14
  %le16 = icmp sle i64 %b15, 70, !dbg !30
  %le.i6417 = zext i1 %le16 to i64, !dbg !30
  %cond18 = trunc i64 %le.i6417 to i1, !dbg !30
  br i1 %cond18, label %then19, label %else20, !dbg !30

else13:                                           ; preds = %merge
  br label %merge14, !dbg !31

merge14:                                          ; preds = %else13, %merge21
  %ifval24 = phi i64 [ 0, %merge21 ], [ 0, %else13 ], !dbg !31
  %b25 = load i64, ptr %b, align 8, !dbg !31, !tbaa !14
  %ge26 = icmp sge i64 %b25, 97, !dbg !31
  %ge.i6427 = zext i1 %ge26 to i64, !dbg !31
  %cond28 = trunc i64 %ge.i6427 to i1, !dbg !31
  br i1 %cond28, label %then29, label %else30, !dbg !31

then19:                                           ; preds = %then12
  %b22 = load i64, ptr %b, align 8, !dbg !31, !tbaa !14
  %sub23 = sub i64 %b22, 65, !dbg !31
  %add = add i64 %sub23, 10, !dbg !31
  ret i64 %add, !dbg !31

else20:                                           ; preds = %then12
  br label %merge21, !dbg !31

merge21:                                          ; preds = %else20
  br label %merge14, !dbg !31

then29:                                           ; preds = %merge14
  %b32 = load i64, ptr %b, align 8, !dbg !31, !tbaa !14
  %le33 = icmp sle i64 %b32, 102, !dbg !31
  %le.i6434 = zext i1 %le33 to i64, !dbg !31
  %cond35 = trunc i64 %le.i6434 to i1, !dbg !31
  br i1 %cond35, label %then36, label %else37, !dbg !31

else30:                                           ; preds = %merge14
  br label %merge31, !dbg !32

merge31:                                          ; preds = %else30, %merge38
  %ifval42 = phi i64 [ 0, %merge38 ], [ 0, %else30 ], !dbg !32
  ret i64 -1, !dbg !33

then36:                                           ; preds = %then29
  %b39 = load i64, ptr %b, align 8, !dbg !32, !tbaa !14
  %sub40 = sub i64 %b39, 97, !dbg !32
  %add41 = add i64 %sub40, 10, !dbg !32
  ret i64 %add41, !dbg !32

else37:                                           ; preds = %then29
  br label %merge38, !dbg !32

merge38:                                          ; preds = %else37
  br label %merge31, !dbg !32
}

define internal i64 @hex_is_print(i64 %0) !dbg !34 {
entry:
  %b = alloca i64, align 8, !dbg !33
  store i64 %0, ptr %b, align 8, !dbg !33
  %b1 = load i64, ptr %b, align 8, !dbg !33, !tbaa !14
  %ge = icmp sge i64 %b1, 32, !dbg !33
  %ge.i64 = zext i1 %ge to i64, !dbg !33
  %cond = trunc i64 %ge.i64 to i1, !dbg !33
  br i1 %cond, label %then, label %else, !dbg !33

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !33, !tbaa !14
  %le = icmp sle i64 %b2, 126, !dbg !33
  %le.i64 = zext i1 %le to i64, !dbg !33
  %cond3 = trunc i64 %le.i64 to i1, !dbg !33
  br i1 %cond3, label %then4, label %else5, !dbg !33

else:                                             ; preds = %entry
  br label %merge, !dbg !35

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !35
  ret i64 0, !dbg !36

then4:                                            ; preds = %then
  ret i64 1, !dbg !35

else5:                                            ; preds = %then
  br label %merge6, !dbg !35

merge6:                                           ; preds = %else5
  br label %merge, !dbg !35
}

define internal i64 @hex_fmt_offset(i64 %0, i64 %1) !dbg !37 {
entry:
  %val = alloca i64, align 8, !dbg !36
  store i64 %0, ptr %val, align 8, !dbg !36
  %width = alloca i64, align 8, !dbg !36
  store i64 %1, ptr %width, align 8, !dbg !36
  %hex_lo = alloca i64, align 8, !dbg !45
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %hex_lo, align 8, !dbg !45
    #dbg_declare(ptr %hex_lo, !39, !DIExpression(), !46)
  %val1 = load i64, ptr %val, align 8, !dbg !45, !tbaa !14
  %eq = icmp eq i64 %val1, 0, !dbg !45
  %eq.i64 = zext i1 %eq to i64, !dbg !45
  %cond = trunc i64 %eq.i64 to i1, !dbg !45
  br i1 %cond, label %then, label %else, !dbg !45

then:                                             ; preds = %entry
  %zeros = alloca i64, align 8, !dbg !47
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %zeros, align 8, !dbg !47, !tbaa !14
    #dbg_declare(ptr %zeros, !40, !DIExpression(), !48)
  %width2 = load i64, ptr %width, align 8, !dbg !49, !tbaa !14
  %i = alloca i64, align 8, !dbg !49
  store i64 0, ptr %i, align 8, !dbg !49
  br label %for.cond, !dbg !49

else:                                             ; preds = %entry
  br label %merge, !dbg !50

merge:                                            ; preds = %else
  %result = alloca i64, align 8, !dbg !51
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !51, !tbaa !14
    #dbg_declare(ptr %result, !41, !DIExpression(), !52)
  %v = alloca i64, align 8, !dbg !53
  %val6 = load i64, ptr %val, align 8, !dbg !53, !tbaa !14
  store i64 %val6, ptr %v, align 8, !dbg !53, !tbaa !14
    #dbg_declare(ptr %v, !42, !DIExpression(), !54)
  br label %while.cond, !dbg !55

for.cond:                                         ; preds = %for.inc, %then
  %i3 = load i64, ptr %i, align 8, !dbg !49
  %cmp = icmp slt i64 %i3, %width2, !dbg !49
  br i1 %cmp, label %for.body, label %for.end, !dbg !49

for.body:                                         ; preds = %for.cond
  %zeros4 = load i64, ptr %zeros, align 8, !dbg !56, !tbaa !14
  %concat = call i64 @__vela_string_concat(i64 %zeros4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !56
  store i64 %concat, ptr %zeros, align 8, !dbg !56, !tbaa !14
  br label %for.inc, !dbg !56

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !56
  %i.next = add i64 %i.cur, 1, !dbg !56
  store i64 %i.next, ptr %i, align 8, !dbg !56
  br label %for.cond, !dbg !56

for.end:                                          ; preds = %for.cond
  %zeros5 = load i64, ptr %zeros, align 8, !dbg !50, !tbaa !14
  ret i64 %zeros5, !dbg !50

while.cond:                                       ; preds = %while.body, %merge
  %v7 = load i64, ptr %v, align 8, !dbg !55, !tbaa !14
  %gt = icmp sgt i64 %v7, 0, !dbg !55
  %gt.i64 = zext i1 %gt to i64, !dbg !55
  %cond8 = trunc i64 %gt.i64 to i1, !dbg !55
  br i1 %cond8, label %while.body, label %while.end, !dbg !55

while.body:                                       ; preds = %while.cond
  %v9 = load i64, ptr %v, align 8, !dbg !57, !tbaa !14
  %and = and i64 %v9, 15, !dbg !57
  %nibble = alloca i64, align 8, !dbg !57
  store i64 %and, ptr %nibble, align 8, !dbg !57
    #dbg_declare(ptr %nibble, !43, !DIExpression(), !58)
  %add = add i64 %and, 1, !dbg !59
  %call = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 %and, i64 %add), !dbg !59
  %ch = alloca i64, align 8, !dbg !59
  store i64 %call, ptr %ch, align 8, !dbg !59
    #dbg_declare(ptr %ch, !44, !DIExpression(), !60)
  %result10 = load i64, ptr %result, align 8, !dbg !61, !tbaa !14
  %concat11 = call i64 @__vela_string_concat(i64 %call, i64 %result10), !dbg !61
  store i64 %concat11, ptr %result, align 8, !dbg !61, !tbaa !14
  %v12 = load i64, ptr %v, align 8, !dbg !62, !tbaa !14
  %shr = ashr i64 %v12, 4, !dbg !62
  store i64 %shr, ptr %v, align 8, !dbg !62, !tbaa !14
  br label %while.cond, !dbg !62

while.end:                                        ; preds = %while.cond
  br label %while.cond13, !dbg !63

while.cond13:                                     ; preds = %while.body14, %while.end
  %result16 = load i64, ptr %result, align 8, !dbg !63, !tbaa !14
  %call17 = call i64 @len(i64 %result16), !dbg !63
  %width18 = load i64, ptr %width, align 8, !dbg !63, !tbaa !14
  %lt = icmp slt i64 %call17, %width18, !dbg !63
  %lt.i64 = zext i1 %lt to i64, !dbg !63
  %cond19 = trunc i64 %lt.i64 to i1, !dbg !63
  br i1 %cond19, label %while.body14, label %while.end15, !dbg !63

while.body14:                                     ; preds = %while.cond13
  %result20 = load i64, ptr %result, align 8, !dbg !64, !tbaa !14
  %concat21 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), i64 %result20), !dbg !64
  store i64 %concat21, ptr %result, align 8, !dbg !64, !tbaa !14
  br label %while.cond13, !dbg !64

while.end15:                                      ; preds = %while.cond13
  %result22 = load i64, ptr %result, align 8, !dbg !65, !tbaa !14
  ret i64 %result22, !dbg !65
}

declare i64 @__vela_string_concat(i64, i64)

declare i64 @len(i64)

define i64 @hex_encode(i64 %0) !dbg !66 {
entry:
  %input = alloca i64, align 8, !dbg !65
  store i64 %0, ptr %input, align 8, !dbg !65
  %hex_chars = alloca i64, align 8, !dbg !75
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %hex_chars, align 8, !dbg !75
    #dbg_declare(ptr %hex_chars, !68, !DIExpression(), !76)
  %result = alloca i64, align 8, !dbg !77
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !77, !tbaa !14
    #dbg_declare(ptr %result, !69, !DIExpression(), !78)
  %input1 = load i64, ptr %input, align 8, !dbg !79, !tbaa !14
  %call = call i64 @len(i64 %input1), !dbg !79
  %i = alloca i64, align 8, !dbg !79
  store i64 0, ptr %i, align 8, !dbg !79
  br label %for.cond, !dbg !79

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !79
  %cmp = icmp slt i64 %i2, %call, !dbg !79
  br i1 %cmp, label %for.body, label %for.end, !dbg !79

for.body:                                         ; preds = %for.cond
  %input3 = load i64, ptr %input, align 8, !dbg !80, !tbaa !14
  %i4 = load i64, ptr %i, align 8, !dbg !80, !tbaa !14
  %chr = call i64 @byte_at(i64 %input3, i64 %i4), !dbg !80
  %b = alloca i64, align 8, !dbg !80
  store i64 %chr, ptr %b, align 8, !dbg !80
    #dbg_declare(ptr %b, !70, !DIExpression(), !81)
  %shr = ashr i64 %chr, 4, !dbg !82
  %hi_nibble = alloca i64, align 8, !dbg !82
  store i64 %shr, ptr %hi_nibble, align 8, !dbg !82
    #dbg_declare(ptr %hi_nibble, !71, !DIExpression(), !83)
  %and = and i64 %chr, 15, !dbg !84
  %lo_nibble = alloca i64, align 8, !dbg !84
  store i64 %and, ptr %lo_nibble, align 8, !dbg !84
    #dbg_declare(ptr %lo_nibble, !72, !DIExpression(), !85)
  %add = add i64 %shr, 1, !dbg !86
  %call5 = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), i64 %shr, i64 %add), !dbg !86
  %hi_ch = alloca i64, align 8, !dbg !86
  store i64 %call5, ptr %hi_ch, align 8, !dbg !86
    #dbg_declare(ptr %hi_ch, !73, !DIExpression(), !87)
  %add6 = add i64 %and, 1, !dbg !88
  %call7 = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), i64 %and, i64 %add6), !dbg !88
  %lo_ch = alloca i64, align 8, !dbg !88
  store i64 %call7, ptr %lo_ch, align 8, !dbg !88
    #dbg_declare(ptr %lo_ch, !74, !DIExpression(), !89)
  %result8 = load i64, ptr %result, align 8, !dbg !90, !tbaa !14
  %concat = call i64 @__vela_string_concat(i64 %result8, i64 %call5), !dbg !90
  %concat9 = call i64 @__vela_string_concat(i64 %concat, i64 %call7), !dbg !90
  store i64 %concat9, ptr %result, align 8, !dbg !90, !tbaa !14
  br label %for.inc, !dbg !90

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !90
  %i.next = add i64 %i.cur, 1, !dbg !90
  store i64 %i.next, ptr %i, align 8, !dbg !90
  br label %for.cond, !dbg !90

for.end:                                          ; preds = %for.cond
  %result10 = load i64, ptr %result, align 8, !dbg !91, !tbaa !14
  ret i64 %result10, !dbg !91
}

declare i64 @byte_at(i64, i64)

define i64 @hex_encode_upper(i64 %0) !dbg !92 {
entry:
  %input = alloca i64, align 8, !dbg !91
  store i64 %0, ptr %input, align 8, !dbg !91
  %hex_chars = alloca i64, align 8, !dbg !101
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %hex_chars, align 8, !dbg !101
    #dbg_declare(ptr %hex_chars, !94, !DIExpression(), !102)
  %result = alloca i64, align 8, !dbg !103
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !103, !tbaa !14
    #dbg_declare(ptr %result, !95, !DIExpression(), !104)
  %input1 = load i64, ptr %input, align 8, !dbg !105, !tbaa !14
  %call = call i64 @len(i64 %input1), !dbg !105
  %i = alloca i64, align 8, !dbg !105
  store i64 0, ptr %i, align 8, !dbg !105
  br label %for.cond, !dbg !105

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !105
  %cmp = icmp slt i64 %i2, %call, !dbg !105
  br i1 %cmp, label %for.body, label %for.end, !dbg !105

for.body:                                         ; preds = %for.cond
  %input3 = load i64, ptr %input, align 8, !dbg !106, !tbaa !14
  %i4 = load i64, ptr %i, align 8, !dbg !106, !tbaa !14
  %chr = call i64 @byte_at(i64 %input3, i64 %i4), !dbg !106
  %b = alloca i64, align 8, !dbg !106
  store i64 %chr, ptr %b, align 8, !dbg !106
    #dbg_declare(ptr %b, !96, !DIExpression(), !107)
  %shr = ashr i64 %chr, 4, !dbg !108
  %hi_nibble = alloca i64, align 8, !dbg !108
  store i64 %shr, ptr %hi_nibble, align 8, !dbg !108
    #dbg_declare(ptr %hi_nibble, !97, !DIExpression(), !109)
  %and = and i64 %chr, 15, !dbg !110
  %lo_nibble = alloca i64, align 8, !dbg !110
  store i64 %and, ptr %lo_nibble, align 8, !dbg !110
    #dbg_declare(ptr %lo_nibble, !98, !DIExpression(), !111)
  %add = add i64 %shr, 1, !dbg !112
  %call5 = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %shr, i64 %add), !dbg !112
  %hi_ch = alloca i64, align 8, !dbg !112
  store i64 %call5, ptr %hi_ch, align 8, !dbg !112
    #dbg_declare(ptr %hi_ch, !99, !DIExpression(), !113)
  %add6 = add i64 %and, 1, !dbg !114
  %call7 = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %and, i64 %add6), !dbg !114
  %lo_ch = alloca i64, align 8, !dbg !114
  store i64 %call7, ptr %lo_ch, align 8, !dbg !114
    #dbg_declare(ptr %lo_ch, !100, !DIExpression(), !115)
  %result8 = load i64, ptr %result, align 8, !dbg !116, !tbaa !14
  %concat = call i64 @__vela_string_concat(i64 %result8, i64 %call5), !dbg !116
  %concat9 = call i64 @__vela_string_concat(i64 %concat, i64 %call7), !dbg !116
  store i64 %concat9, ptr %result, align 8, !dbg !116, !tbaa !14
  br label %for.inc, !dbg !116

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !116
  %i.next = add i64 %i.cur, 1, !dbg !116
  store i64 %i.next, ptr %i, align 8, !dbg !116
  br label %for.cond, !dbg !116

for.end:                                          ; preds = %for.cond
  %result10 = load i64, ptr %result, align 8, !dbg !117, !tbaa !14
  ret i64 %result10, !dbg !117
}

define i64 @hex_decode(i64 %0) !dbg !118 {
entry:
  %input = alloca i64, align 8, !dbg !117
  store i64 %0, ptr %input, align 8, !dbg !117
  %input1 = load i64, ptr %input, align 8, !dbg !128, !tbaa !14
  %call = call i64 @len(i64 %input1), !dbg !128
  %len = alloca i64, align 8, !dbg !128
  store i64 %call, ptr %len, align 8, !dbg !128
    #dbg_declare(ptr %len, !120, !DIExpression(), !129)
  %eq = icmp eq i64 %call, 0, !dbg !128
  %eq.i64 = zext i1 %eq to i64, !dbg !128
  %cond = trunc i64 %eq.i64 to i1, !dbg !128
  br i1 %cond, label %then, label %else, !dbg !128

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !130

else:                                             ; preds = %entry
  br label %merge, !dbg !130

merge:                                            ; preds = %else
  %rem = srem i64 %call, 2, !dbg !130
  %ne = icmp ne i64 %rem, 0, !dbg !130
  %ne.i64 = zext i1 %ne to i64, !dbg !130
  %cond2 = trunc i64 %ne.i64 to i1, !dbg !130
  br i1 %cond2, label %then3, label %else4, !dbg !130

then3:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !131

else4:                                            ; preds = %merge
  br label %merge5, !dbg !131

merge5:                                           ; preds = %else4
  %result = alloca i64, align 8, !dbg !132
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !132, !tbaa !14
    #dbg_declare(ptr %result, !121, !DIExpression(), !133)
  %div = sdiv i64 %call, 2, !dbg !134
  %pairs = alloca i64, align 8, !dbg !134
  store i64 %div, ptr %pairs, align 8, !dbg !134
    #dbg_declare(ptr %pairs, !122, !DIExpression(), !135)
  %p = alloca i64, align 8, !dbg !136
  store i64 0, ptr %p, align 8, !dbg !136
  br label %for.cond, !dbg !136

for.cond:                                         ; preds = %for.inc, %merge5
  %i = load i64, ptr %p, align 8, !dbg !136
  %cmp = icmp slt i64 %i, %div, !dbg !136
  br i1 %cmp, label %for.body, label %for.end, !dbg !136

for.body:                                         ; preds = %for.cond
  %p6 = load i64, ptr %p, align 8, !dbg !137, !tbaa !14
  %mul = mul i64 %p6, 2, !dbg !137
  %i7 = alloca i64, align 8, !dbg !137
  store i64 %mul, ptr %i7, align 8, !dbg !137
    #dbg_declare(ptr %i7, !123, !DIExpression(), !138)
  %input8 = load i64, ptr %input, align 8, !dbg !139, !tbaa !14
  %chr = call i64 @byte_at(i64 %input8, i64 %mul), !dbg !139
  %call9 = call i64 @hex_nibble_val(i64 %chr), !dbg !139
  %hi = alloca i64, align 8, !dbg !139
  store i64 %call9, ptr %hi, align 8, !dbg !139
    #dbg_declare(ptr %hi, !124, !DIExpression(), !140)
  %input10 = load i64, ptr %input, align 8, !dbg !141, !tbaa !14
  %add = add i64 %mul, 1, !dbg !141
  %chr11 = call i64 @byte_at(i64 %input10, i64 %add), !dbg !141
  %call12 = call i64 @hex_nibble_val(i64 %chr11), !dbg !141
  %lo = alloca i64, align 8, !dbg !141
  store i64 %call12, ptr %lo, align 8, !dbg !141
    #dbg_declare(ptr %lo, !125, !DIExpression(), !142)
  %lt = icmp slt i64 %call9, 0, !dbg !141
  %lt.i64 = zext i1 %lt to i64, !dbg !141
  %cond13 = trunc i64 %lt.i64 to i1, !dbg !141
  br i1 %cond13, label %then14, label %else15, !dbg !141

for.inc:                                          ; preds = %merge22
  %i.cur = load i64, ptr %p, align 8, !dbg !143
  %i.next = add i64 %i.cur, 1, !dbg !143
  store i64 %i.next, ptr %p, align 8, !dbg !143
  br label %for.cond, !dbg !143

for.end:                                          ; preds = %for.cond
  %result25 = load i64, ptr %result, align 8, !dbg !144, !tbaa !14
  ret i64 %result25, !dbg !144

then14:                                           ; preds = %for.body
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), !dbg !145

else15:                                           ; preds = %for.body
  br label %merge16, !dbg !145

merge16:                                          ; preds = %else15
  %lt17 = icmp slt i64 %call12, 0, !dbg !145
  %lt.i6418 = zext i1 %lt17 to i64, !dbg !145
  %cond19 = trunc i64 %lt.i6418 to i1, !dbg !145
  br i1 %cond19, label %then20, label %else21, !dbg !145

then20:                                           ; preds = %merge16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !146

else21:                                           ; preds = %merge16
  br label %merge22, !dbg !146

merge22:                                          ; preds = %else21
  %shl = shl i64 %call9, 4, !dbg !147
  %or = or i64 %shl, %call12, !dbg !147
  %byte_val = alloca i64, align 8, !dbg !147
  store i64 %or, ptr %byte_val, align 8, !dbg !147
    #dbg_declare(ptr %byte_val, !126, !DIExpression(), !148)
  %call23 = call i64 @hex_chr(i64 %or), !dbg !149
  %ch = alloca i64, align 8, !dbg !149
  store i64 %call23, ptr %ch, align 8, !dbg !149
    #dbg_declare(ptr %ch, !127, !DIExpression(), !150)
  %result24 = load i64, ptr %result, align 8, !dbg !143, !tbaa !14
  %concat = call i64 @__vela_string_concat(i64 %result24, i64 %call23), !dbg !143
  store i64 %concat, ptr %result, align 8, !dbg !143, !tbaa !14
  br label %for.inc, !dbg !143
}

define i64 @hex_is_valid(i64 %0) !dbg !151 {
entry:
  %input = alloca i64, align 8, !dbg !144
  store i64 %0, ptr %input, align 8, !dbg !144
  %input1 = load i64, ptr %input, align 8, !dbg !154, !tbaa !14
  %call = call i64 @len(i64 %input1), !dbg !154
  %len = alloca i64, align 8, !dbg !154
  store i64 %call, ptr %len, align 8, !dbg !154
    #dbg_declare(ptr %len, !153, !DIExpression(), !155)
  %rem = srem i64 %call, 2, !dbg !154
  %ne = icmp ne i64 %rem, 0, !dbg !154
  %ne.i64 = zext i1 %ne to i64, !dbg !154
  %cond = trunc i64 %ne.i64 to i1, !dbg !154
  br i1 %cond, label %then, label %else, !dbg !154

then:                                             ; preds = %entry
  ret i64 0, !dbg !156

else:                                             ; preds = %entry
  br label %merge, !dbg !156

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !157
  store i64 0, ptr %i, align 8, !dbg !157
  br label %for.cond, !dbg !157

for.cond:                                         ; preds = %for.inc, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !157
  %cmp = icmp slt i64 %i2, %call, !dbg !157
  br i1 %cmp, label %for.body, label %for.end, !dbg !157

for.body:                                         ; preds = %for.cond
  %input3 = load i64, ptr %input, align 8, !dbg !157, !tbaa !14
  %i4 = load i64, ptr %i, align 8, !dbg !157, !tbaa !14
  %chr = call i64 @byte_at(i64 %input3, i64 %i4), !dbg !157
  %call5 = call i64 @hex_nibble_val(i64 %chr), !dbg !157
  %lt = icmp slt i64 %call5, 0, !dbg !157
  %lt.i64 = zext i1 %lt to i64, !dbg !157
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !157
  br i1 %cond6, label %then7, label %else8, !dbg !157

for.inc:                                          ; preds = %merge9
  %i.cur = load i64, ptr %i, align 8, !dbg !158
  %i.next = add i64 %i.cur, 1, !dbg !158
  store i64 %i.next, ptr %i, align 8, !dbg !158
  br label %for.cond, !dbg !158

for.end:                                          ; preds = %for.cond
  ret i64 1, !dbg !159

then7:                                            ; preds = %for.body
  ret i64 0, !dbg !158

else8:                                            ; preds = %for.body
  br label %merge9, !dbg !158

merge9:                                           ; preds = %else8
  br label %for.inc, !dbg !158
}

define i64 @hex_byte_to_hex(i64 %0) !dbg !160 {
entry:
  %b = alloca i64, align 8, !dbg !159
  store i64 %0, ptr %b, align 8, !dbg !159
  %hex_chars = alloca i64, align 8, !dbg !167
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %hex_chars, align 8, !dbg !167
    #dbg_declare(ptr %hex_chars, !162, !DIExpression(), !168)
  %b1 = load i64, ptr %b, align 8, !dbg !169, !tbaa !14
  %shr = ashr i64 %b1, 4, !dbg !169
  %hi_nibble = alloca i64, align 8, !dbg !169
  store i64 %shr, ptr %hi_nibble, align 8, !dbg !169
    #dbg_declare(ptr %hi_nibble, !163, !DIExpression(), !170)
  %b2 = load i64, ptr %b, align 8, !dbg !171, !tbaa !14
  %and = and i64 %b2, 15, !dbg !171
  %lo_nibble = alloca i64, align 8, !dbg !171
  store i64 %and, ptr %lo_nibble, align 8, !dbg !171
    #dbg_declare(ptr %lo_nibble, !164, !DIExpression(), !172)
  %add = add i64 %shr, 1, !dbg !173
  %call = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), i64 %shr, i64 %add), !dbg !173
  %hi_ch = alloca i64, align 8, !dbg !173
  store i64 %call, ptr %hi_ch, align 8, !dbg !173
    #dbg_declare(ptr %hi_ch, !165, !DIExpression(), !174)
  %add3 = add i64 %and, 1, !dbg !175
  %call4 = call i64 @slice(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), i64 %and, i64 %add3), !dbg !175
  %lo_ch = alloca i64, align 8, !dbg !175
  store i64 %call4, ptr %lo_ch, align 8, !dbg !175
    #dbg_declare(ptr %lo_ch, !166, !DIExpression(), !176)
  %concat = call i64 @__vela_string_concat(i64 %call, i64 %call4), !dbg !177
  ret i64 %concat, !dbg !177
}

define i64 @hex_hex_to_byte(i64 %0) !dbg !178 {
entry:
  %h = alloca i64, align 8, !dbg !177
  store i64 %0, ptr %h, align 8, !dbg !177
  %h1 = load i64, ptr %h, align 8, !dbg !177, !tbaa !14
  %call = call i64 @len(i64 %h1), !dbg !177
  %ne = icmp ne i64 %call, 2, !dbg !177
  %ne.i64 = zext i1 %ne to i64, !dbg !177
  %cond = trunc i64 %ne.i64 to i1, !dbg !177
  br i1 %cond, label %then, label %else, !dbg !177

then:                                             ; preds = %entry
  ret i64 -1, !dbg !182

else:                                             ; preds = %entry
  br label %merge, !dbg !182

merge:                                            ; preds = %else
  %h2 = load i64, ptr %h, align 8, !dbg !183, !tbaa !14
  %chr = call i64 @byte_at(i64 %h2, i64 0), !dbg !183
  %call3 = call i64 @hex_nibble_val(i64 %chr), !dbg !183
  %hi = alloca i64, align 8, !dbg !183
  store i64 %call3, ptr %hi, align 8, !dbg !183
    #dbg_declare(ptr %hi, !180, !DIExpression(), !184)
  %h4 = load i64, ptr %h, align 8, !dbg !185, !tbaa !14
  %chr5 = call i64 @byte_at(i64 %h4, i64 1), !dbg !185
  %call6 = call i64 @hex_nibble_val(i64 %chr5), !dbg !185
  %lo = alloca i64, align 8, !dbg !185
  store i64 %call6, ptr %lo, align 8, !dbg !185
    #dbg_declare(ptr %lo, !181, !DIExpression(), !186)
  %lt = icmp slt i64 %call3, 0, !dbg !185
  %lt.i64 = zext i1 %lt to i64, !dbg !185
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !185
  br i1 %cond7, label %then8, label %else9, !dbg !185

then8:                                            ; preds = %merge
  ret i64 -1, !dbg !187

else9:                                            ; preds = %merge
  br label %merge10, !dbg !187

merge10:                                          ; preds = %else9
  %lt11 = icmp slt i64 %call6, 0, !dbg !187
  %lt.i6412 = zext i1 %lt11 to i64, !dbg !187
  %cond13 = trunc i64 %lt.i6412 to i1, !dbg !187
  br i1 %cond13, label %then14, label %else15, !dbg !187

then14:                                           ; preds = %merge10
  ret i64 -1, !dbg !188

else15:                                           ; preds = %merge10
  br label %merge16, !dbg !188

merge16:                                          ; preds = %else15
  %shl = shl i64 %call3, 4, !dbg !189
  %or = or i64 %shl, %call6, !dbg !189
  ret i64 %or, !dbg !189
}

define i64 @hex_encoded_length(i64 %0) !dbg !190 {
entry:
  %input_len = alloca i64, align 8, !dbg !189
  store i64 %0, ptr %input_len, align 8, !dbg !189
  %input_len1 = load i64, ptr %input_len, align 8, !dbg !191, !tbaa !14
  %mul = mul i64 %input_len1, 2, !dbg !191
  ret i64 %mul, !dbg !191
}

define i64 @hex_dump(i64 %0, i64 %1) !dbg !192 {
entry:
  %input = alloca i64, align 8, !dbg !191
  store i64 %0, ptr %input, align 8, !dbg !191
  %bytes_per_line = alloca i64, align 8, !dbg !191
  store i64 %1, ptr %bytes_per_line, align 8, !dbg !191
  %input1 = load i64, ptr %input, align 8, !dbg !205, !tbaa !14
  %call = call i64 @len(i64 %input1), !dbg !205
  %len = alloca i64, align 8, !dbg !205
  store i64 %call, ptr %len, align 8, !dbg !205
    #dbg_declare(ptr %len, !194, !DIExpression(), !206)
  %eq = icmp eq i64 %call, 0, !dbg !205
  %eq.i64 = zext i1 %eq to i64, !dbg !205
  %cond = trunc i64 %eq.i64 to i1, !dbg !205
  br i1 %cond, label %then, label %else, !dbg !205

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), !dbg !207

else:                                             ; preds = %entry
  br label %merge, !dbg !207

merge:                                            ; preds = %else
  %bytes_per_line2 = load i64, ptr %bytes_per_line, align 8, !dbg !207, !tbaa !14
  %le = icmp sle i64 %bytes_per_line2, 0, !dbg !207
  %le.i64 = zext i1 %le to i64, !dbg !207
  %cond3 = trunc i64 %le.i64 to i1, !dbg !207
  br i1 %cond3, label %then4, label %else5, !dbg !207

then4:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), !dbg !208

else5:                                            ; preds = %merge
  br label %merge6, !dbg !208

merge6:                                           ; preds = %else5
  %result = alloca i64, align 8, !dbg !209
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !209, !tbaa !14
    #dbg_declare(ptr %result, !195, !DIExpression(), !210)
  %offset = alloca i64, align 8, !dbg !211
  store i64 0, ptr %offset, align 8, !dbg !211, !tbaa !14
    #dbg_declare(ptr %offset, !196, !DIExpression(), !212)
  br label %while.cond, !dbg !213

while.cond:                                       ; preds = %merge78, %merge6
  %offset7 = load i64, ptr %offset, align 8, !dbg !213, !tbaa !14
  %lt = icmp slt i64 %offset7, %call, !dbg !213
  %lt.i64 = zext i1 %lt to i64, !dbg !213
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !213
  br i1 %cond8, label %while.body, label %while.end, !dbg !213

while.body:                                       ; preds = %while.cond
  %offset9 = load i64, ptr %offset, align 8, !dbg !214, !tbaa !14
  %call10 = call i64 @hex_fmt_offset(i64 %offset9, i64 8), !dbg !214
  %off_str = alloca i64, align 8, !dbg !214
  store i64 %call10, ptr %off_str, align 8, !dbg !214
    #dbg_declare(ptr %off_str, !197, !DIExpression(), !215)
  %hex_part = alloca i64, align 8, !dbg !216
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), ptr %hex_part, align 8, !dbg !216, !tbaa !14
    #dbg_declare(ptr %hex_part, !198, !DIExpression(), !217)
  %ascii_part = alloca i64, align 8, !dbg !218
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %ascii_part, align 8, !dbg !218, !tbaa !14
    #dbg_declare(ptr %ascii_part, !199, !DIExpression(), !219)
  %col = alloca i64, align 8, !dbg !220
  store i64 0, ptr %col, align 8, !dbg !220, !tbaa !14
    #dbg_declare(ptr %col, !200, !DIExpression(), !221)
  br label %while.cond11, !dbg !222

while.end:                                        ; preds = %while.cond
  %result86 = load i64, ptr %result, align 8, !dbg !223, !tbaa !14
  ret i64 %result86, !dbg !223

while.cond11:                                     ; preds = %merge26, %while.body
  %col14 = load i64, ptr %col, align 8, !dbg !222, !tbaa !14
  %bytes_per_line15 = load i64, ptr %bytes_per_line, align 8, !dbg !222, !tbaa !14
  %lt16 = icmp slt i64 %col14, %bytes_per_line15, !dbg !222
  %lt.i6417 = zext i1 %lt16 to i64, !dbg !222
  %cond18 = trunc i64 %lt.i6417 to i1, !dbg !222
  br i1 %cond18, label %while.body12, label %while.end13, !dbg !222

while.body12:                                     ; preds = %while.cond11
  %offset19 = load i64, ptr %offset, align 8, !dbg !222, !tbaa !14
  %col20 = load i64, ptr %col, align 8, !dbg !222, !tbaa !14
  %add = add i64 %offset19, %col20, !dbg !222
  %lt21 = icmp slt i64 %add, %call, !dbg !222
  %lt.i6422 = zext i1 %lt21 to i64, !dbg !222
  %cond23 = trunc i64 %lt.i6422 to i1, !dbg !222
  br i1 %cond23, label %then24, label %else25, !dbg !222

while.end13:                                      ; preds = %while.cond11
  %concat65 = call i64 @__vela_string_concat(i64 %call10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !224
  %hex_part66 = load i64, ptr %hex_part, align 8, !dbg !224, !tbaa !14
  %concat67 = call i64 @__vela_string_concat(i64 %concat65, i64 %hex_part66), !dbg !224
  %concat68 = call i64 @__vela_string_concat(i64 %concat67, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !224
  %ascii_part69 = load i64, ptr %ascii_part, align 8, !dbg !224, !tbaa !14
  %concat70 = call i64 @__vela_string_concat(i64 %concat68, i64 %ascii_part69), !dbg !224
  %concat71 = call i64 @__vela_string_concat(i64 %concat70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !224
  %line = alloca i64, align 8, !dbg !224
  store i64 %concat71, ptr %line, align 8, !dbg !224
    #dbg_declare(ptr %line, !204, !DIExpression(), !225)
  %offset72 = load i64, ptr %offset, align 8, !dbg !224, !tbaa !14
  %gt73 = icmp sgt i64 %offset72, 0, !dbg !224
  %gt.i6474 = zext i1 %gt73 to i64, !dbg !224
  %cond75 = trunc i64 %gt.i6474 to i1, !dbg !224
  br i1 %cond75, label %then76, label %else77, !dbg !224

then24:                                           ; preds = %while.body12
  %input27 = load i64, ptr %input, align 8, !dbg !226, !tbaa !14
  %offset28 = load i64, ptr %offset, align 8, !dbg !226, !tbaa !14
  %col29 = load i64, ptr %col, align 8, !dbg !226, !tbaa !14
  %add30 = add i64 %offset28, %col29, !dbg !226
  %chr = call i64 @byte_at(i64 %input27, i64 %add30), !dbg !226
  %b = alloca i64, align 8, !dbg !226
  store i64 %chr, ptr %b, align 8, !dbg !226
    #dbg_declare(ptr %b, !201, !DIExpression(), !227)
  %call31 = call i64 @hex_byte_to_hex(i64 %chr), !dbg !228
  %hx = alloca i64, align 8, !dbg !228
  store i64 %call31, ptr %hx, align 8, !dbg !228
    #dbg_declare(ptr %hx, !202, !DIExpression(), !229)
  %col32 = load i64, ptr %col, align 8, !dbg !228, !tbaa !14
  %gt = icmp sgt i64 %col32, 0, !dbg !228
  %gt.i64 = zext i1 %gt to i64, !dbg !228
  %cond33 = trunc i64 %gt.i64 to i1, !dbg !228
  br i1 %cond33, label %then34, label %else35, !dbg !228

else25:                                           ; preds = %while.body12
  %col50 = load i64, ptr %col, align 8, !dbg !230, !tbaa !14
  %gt51 = icmp sgt i64 %col50, 0, !dbg !230
  %gt.i6452 = zext i1 %gt51 to i64, !dbg !230
  %cond53 = trunc i64 %gt.i6452 to i1, !dbg !230
  br i1 %cond53, label %then54, label %else55, !dbg !230

merge26:                                          ; preds = %merge56, %merge43
  %ifval62 = phi i64 [ %ifval49, %merge43 ], [ %concat61, %merge56 ], !dbg !231
  %col63 = load i64, ptr %col, align 8, !dbg !232, !tbaa !14
  %add64 = add i64 %col63, 1, !dbg !232
  store i64 %add64, ptr %col, align 8, !dbg !232, !tbaa !14
  br label %while.cond11, !dbg !232

then34:                                           ; preds = %then24
  %hex_part37 = load i64, ptr %hex_part, align 8, !dbg !233, !tbaa !14
  %concat = call i64 @__vela_string_concat(i64 %hex_part37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !233
  %concat38 = call i64 @__vela_string_concat(i64 %concat, i64 %call31), !dbg !233
  store i64 %concat38, ptr %hex_part, align 8, !dbg !233, !tbaa !14
  br label %merge36, !dbg !233

else35:                                           ; preds = %then24
  store i64 %call31, ptr %hex_part, align 8, !dbg !234, !tbaa !14
  br label %merge36, !dbg !234

merge36:                                          ; preds = %else35, %then34
  %ifval = phi i64 [ %concat38, %then34 ], [ %call31, %else35 ], !dbg !234
  %call39 = call i64 @hex_is_print(i64 %chr), !dbg !234
  %cond40 = trunc i64 %call39 to i1, !dbg !234
  br i1 %cond40, label %then41, label %else42, !dbg !234

then41:                                           ; preds = %merge36
  %call44 = call i64 @hex_chr(i64 %chr), !dbg !235
  %ch = alloca i64, align 8, !dbg !235
  store i64 %call44, ptr %ch, align 8, !dbg !235
    #dbg_declare(ptr %ch, !203, !DIExpression(), !236)
  %ascii_part45 = load i64, ptr %ascii_part, align 8, !dbg !237, !tbaa !14
  %concat46 = call i64 @__vela_string_concat(i64 %ascii_part45, i64 %call44), !dbg !237
  store i64 %concat46, ptr %ascii_part, align 8, !dbg !237, !tbaa !14
  br label %merge43, !dbg !237

else42:                                           ; preds = %merge36
  %ascii_part47 = load i64, ptr %ascii_part, align 8, !dbg !230, !tbaa !14
  %concat48 = call i64 @__vela_string_concat(i64 %ascii_part47, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !230
  store i64 %concat48, ptr %ascii_part, align 8, !dbg !230, !tbaa !14
  br label %merge43, !dbg !230

merge43:                                          ; preds = %else42, %then41
  %ifval49 = phi i64 [ %concat46, %then41 ], [ %concat48, %else42 ], !dbg !230
  br label %merge26, !dbg !230

then54:                                           ; preds = %else25
  %hex_part57 = load i64, ptr %hex_part, align 8, !dbg !238, !tbaa !14
  %concat58 = call i64 @__vela_string_concat(i64 %hex_part57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !238
  store i64 %concat58, ptr %hex_part, align 8, !dbg !238, !tbaa !14
  br label %merge56, !dbg !238

else55:                                           ; preds = %else25
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), ptr %hex_part, align 8, !dbg !239, !tbaa !14
  br label %merge56, !dbg !239

merge56:                                          ; preds = %else55, %then54
  %ifval59 = phi i64 [ %concat58, %then54 ], [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), %else55 ], !dbg !239
  %ascii_part60 = load i64, ptr %ascii_part, align 8, !dbg !231, !tbaa !14
  %concat61 = call i64 @__vela_string_concat(i64 %ascii_part60, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !231
  store i64 %concat61, ptr %ascii_part, align 8, !dbg !231, !tbaa !14
  br label %merge26, !dbg !231

then76:                                           ; preds = %while.end13
  %result79 = load i64, ptr %result, align 8, !dbg !240, !tbaa !14
  %concat80 = call i64 @__vela_string_concat(i64 %result79, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !240
  %istr = call i64 @__vela_i64_to_string(i64 %concat71), !dbg !240
  %concat81 = call i64 @__vela_string_concat(i64 %concat80, i64 %istr), !dbg !240
  store i64 %concat81, ptr %result, align 8, !dbg !240, !tbaa !14
  br label %merge78, !dbg !240

else77:                                           ; preds = %while.end13
  store i64 %concat71, ptr %result, align 8, !dbg !241, !tbaa !14
  br label %merge78, !dbg !241

merge78:                                          ; preds = %else77, %then76
  %ifval82 = phi i64 [ %concat81, %then76 ], [ %concat71, %else77 ], !dbg !241
  %offset83 = load i64, ptr %offset, align 8, !dbg !242, !tbaa !14
  %bytes_per_line84 = load i64, ptr %bytes_per_line, align 8, !dbg !242, !tbaa !14
  %add85 = add i64 %offset83, %bytes_per_line84, !dbg !242
  store i64 %add85, ptr %offset, align 8, !dbg !242, !tbaa !14
  br label %while.cond, !dbg !242
}

declare i64 @__vela_i64_to_string(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/encoding/hex.vl", directory: ".")
!2 = distinct !DISubprogram(name: "hex_chr", linkageName: "hex_chr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9}
!6 = !DILocalVariable(name: "lo", scope: !2, file: !1, line: 11, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "hi", scope: !2, file: !1, line: 12, type: !7)
!9 = !DILocalVariable(name: "qr", scope: !2, file: !1, line: 20, type: !7)
!10 = !DILocation(line: 11, column: 5, scope: !2)
!11 = !DILocation(line: 11, scope: !2)
!12 = !DILocation(line: 12, column: 5, scope: !2)
!13 = !DILocation(line: 12, scope: !2)
!14 = !{!15, !15, i64 0}
!15 = !{!"vela_i64", !16, i64 0}
!16 = !{!"omnipotent_char", !17, i64 0}
!17 = !{!"Vela TBAA"}
!18 = !DILocation(line: 13, column: 19, scope: !2)
!19 = !DILocation(line: 14, column: 19, scope: !2)
!20 = !DILocation(line: 15, column: 20, scope: !2)
!21 = !DILocation(line: 16, column: 20, scope: !2)
!22 = !DILocation(line: 17, column: 20, scope: !2)
!23 = !DILocation(line: 18, column: 20, scope: !2)
!24 = !DILocation(line: 20, column: 9, scope: !2)
!25 = !DILocation(line: 20, scope: !2)
!26 = !DILocation(line: 23, column: 9, scope: !2)
!27 = !DILocation(line: 27, column: 13, scope: !2)
!28 = !DILocation(line: 30, column: 5, scope: !2)
!29 = distinct !DISubprogram(name: "hex_nibble_val", linkageName: "hex_nibble_val", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 37, column: 22, scope: !29)
!31 = !DILocation(line: 41, column: 22, scope: !29)
!32 = !DILocation(line: 45, column: 23, scope: !29)
!33 = !DILocation(line: 47, column: 5, scope: !29)
!34 = distinct !DISubprogram(name: "hex_is_print", linkageName: "hex_is_print", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!35 = !DILocation(line: 53, column: 23, scope: !34)
!36 = !DILocation(line: 55, column: 5, scope: !34)
!37 = distinct !DISubprogram(name: "hex_fmt_offset", linkageName: "hex_fmt_offset", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !38)
!38 = !{!39, !40, !41, !42, !43, !44}
!39 = !DILocalVariable(name: "hex_lo", scope: !37, file: !1, line: 60, type: !7)
!40 = !DILocalVariable(name: "zeros", scope: !37, file: !1, line: 62, type: !7)
!41 = !DILocalVariable(name: "result", scope: !37, file: !1, line: 68, type: !7)
!42 = !DILocalVariable(name: "v", scope: !37, file: !1, line: 69, type: !7)
!43 = !DILocalVariable(name: "nibble", scope: !37, file: !1, line: 71, type: !7)
!44 = !DILocalVariable(name: "ch", scope: !37, file: !1, line: 72, type: !7)
!45 = !DILocation(line: 60, column: 5, scope: !37)
!46 = !DILocation(line: 60, scope: !37)
!47 = !DILocation(line: 62, column: 9, scope: !37)
!48 = !DILocation(line: 62, scope: !37)
!49 = !DILocation(line: 63, column: 9, scope: !37)
!50 = !DILocation(line: 66, column: 9, scope: !37)
!51 = !DILocation(line: 68, column: 5, scope: !37)
!52 = !DILocation(line: 68, scope: !37)
!53 = !DILocation(line: 69, column: 5, scope: !37)
!54 = !DILocation(line: 69, scope: !37)
!55 = !DILocation(line: 70, column: 5, scope: !37)
!56 = !DILocation(line: 64, column: 19, scope: !37)
!57 = !DILocation(line: 71, column: 9, scope: !37)
!58 = !DILocation(line: 71, scope: !37)
!59 = !DILocation(line: 72, column: 9, scope: !37)
!60 = !DILocation(line: 72, scope: !37)
!61 = !DILocation(line: 73, column: 16, scope: !37)
!62 = !DILocation(line: 74, column: 11, scope: !37)
!63 = !DILocation(line: 76, column: 5, scope: !37)
!64 = !DILocation(line: 77, column: 16, scope: !37)
!65 = !DILocation(line: 79, column: 5, scope: !37)
!66 = distinct !DISubprogram(name: "hex_encode", linkageName: "hex_encode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !67)
!67 = !{!68, !69, !70, !71, !72, !73, !74}
!68 = !DILocalVariable(name: "hex_chars", scope: !66, file: !1, line: 86, type: !7)
!69 = !DILocalVariable(name: "result", scope: !66, file: !1, line: 87, type: !7)
!70 = !DILocalVariable(name: "b", scope: !66, file: !1, line: 89, type: !7)
!71 = !DILocalVariable(name: "hi_nibble", scope: !66, file: !1, line: 90, type: !7)
!72 = !DILocalVariable(name: "lo_nibble", scope: !66, file: !1, line: 91, type: !7)
!73 = !DILocalVariable(name: "hi_ch", scope: !66, file: !1, line: 92, type: !7)
!74 = !DILocalVariable(name: "lo_ch", scope: !66, file: !1, line: 93, type: !7)
!75 = !DILocation(line: 86, column: 5, scope: !66)
!76 = !DILocation(line: 86, scope: !66)
!77 = !DILocation(line: 87, column: 5, scope: !66)
!78 = !DILocation(line: 87, scope: !66)
!79 = !DILocation(line: 88, column: 5, scope: !66)
!80 = !DILocation(line: 89, column: 9, scope: !66)
!81 = !DILocation(line: 89, scope: !66)
!82 = !DILocation(line: 90, column: 9, scope: !66)
!83 = !DILocation(line: 90, scope: !66)
!84 = !DILocation(line: 91, column: 9, scope: !66)
!85 = !DILocation(line: 91, scope: !66)
!86 = !DILocation(line: 92, column: 9, scope: !66)
!87 = !DILocation(line: 92, scope: !66)
!88 = !DILocation(line: 93, column: 9, scope: !66)
!89 = !DILocation(line: 93, scope: !66)
!90 = !DILocation(line: 94, column: 16, scope: !66)
!91 = !DILocation(line: 96, column: 5, scope: !66)
!92 = distinct !DISubprogram(name: "hex_encode_upper", linkageName: "hex_encode_upper", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !93)
!93 = !{!94, !95, !96, !97, !98, !99, !100}
!94 = !DILocalVariable(name: "hex_chars", scope: !92, file: !1, line: 101, type: !7)
!95 = !DILocalVariable(name: "result", scope: !92, file: !1, line: 102, type: !7)
!96 = !DILocalVariable(name: "b", scope: !92, file: !1, line: 104, type: !7)
!97 = !DILocalVariable(name: "hi_nibble", scope: !92, file: !1, line: 105, type: !7)
!98 = !DILocalVariable(name: "lo_nibble", scope: !92, file: !1, line: 106, type: !7)
!99 = !DILocalVariable(name: "hi_ch", scope: !92, file: !1, line: 107, type: !7)
!100 = !DILocalVariable(name: "lo_ch", scope: !92, file: !1, line: 108, type: !7)
!101 = !DILocation(line: 101, column: 5, scope: !92)
!102 = !DILocation(line: 101, scope: !92)
!103 = !DILocation(line: 102, column: 5, scope: !92)
!104 = !DILocation(line: 102, scope: !92)
!105 = !DILocation(line: 103, column: 5, scope: !92)
!106 = !DILocation(line: 104, column: 9, scope: !92)
!107 = !DILocation(line: 104, scope: !92)
!108 = !DILocation(line: 105, column: 9, scope: !92)
!109 = !DILocation(line: 105, scope: !92)
!110 = !DILocation(line: 106, column: 9, scope: !92)
!111 = !DILocation(line: 106, scope: !92)
!112 = !DILocation(line: 107, column: 9, scope: !92)
!113 = !DILocation(line: 107, scope: !92)
!114 = !DILocation(line: 108, column: 9, scope: !92)
!115 = !DILocation(line: 108, scope: !92)
!116 = !DILocation(line: 109, column: 16, scope: !92)
!117 = !DILocation(line: 111, column: 5, scope: !92)
!118 = distinct !DISubprogram(name: "hex_decode", linkageName: "hex_decode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !119)
!119 = !{!120, !121, !122, !123, !124, !125, !126, !127}
!120 = !DILocalVariable(name: "len", scope: !118, file: !1, line: 117, type: !7)
!121 = !DILocalVariable(name: "result", scope: !118, file: !1, line: 121, type: !7)
!122 = !DILocalVariable(name: "pairs", scope: !118, file: !1, line: 122, type: !7)
!123 = !DILocalVariable(name: "i", scope: !118, file: !1, line: 124, type: !7)
!124 = !DILocalVariable(name: "hi", scope: !118, file: !1, line: 125, type: !7)
!125 = !DILocalVariable(name: "lo", scope: !118, file: !1, line: 126, type: !7)
!126 = !DILocalVariable(name: "byte_val", scope: !118, file: !1, line: 129, type: !7)
!127 = !DILocalVariable(name: "ch", scope: !118, file: !1, line: 130, type: !7)
!128 = !DILocation(line: 117, column: 5, scope: !118)
!129 = !DILocation(line: 117, scope: !118)
!130 = !DILocation(line: 118, column: 19, scope: !118)
!131 = !DILocation(line: 119, column: 23, scope: !118)
!132 = !DILocation(line: 121, column: 5, scope: !118)
!133 = !DILocation(line: 121, scope: !118)
!134 = !DILocation(line: 122, column: 5, scope: !118)
!135 = !DILocation(line: 122, scope: !118)
!136 = !DILocation(line: 123, column: 5, scope: !118)
!137 = !DILocation(line: 124, column: 9, scope: !118)
!138 = !DILocation(line: 124, scope: !118)
!139 = !DILocation(line: 125, column: 9, scope: !118)
!140 = !DILocation(line: 125, scope: !118)
!141 = !DILocation(line: 126, column: 9, scope: !118)
!142 = !DILocation(line: 126, scope: !118)
!143 = !DILocation(line: 131, column: 16, scope: !118)
!144 = !DILocation(line: 133, column: 5, scope: !118)
!145 = !DILocation(line: 127, column: 21, scope: !118)
!146 = !DILocation(line: 128, column: 21, scope: !118)
!147 = !DILocation(line: 129, column: 9, scope: !118)
!148 = !DILocation(line: 129, scope: !118)
!149 = !DILocation(line: 130, column: 9, scope: !118)
!150 = !DILocation(line: 130, scope: !118)
!151 = distinct !DISubprogram(name: "hex_is_valid", linkageName: "hex_is_valid", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !152)
!152 = !{!153}
!153 = !DILocalVariable(name: "len", scope: !151, file: !1, line: 138, type: !7)
!154 = !DILocation(line: 138, column: 5, scope: !151)
!155 = !DILocation(line: 138, scope: !151)
!156 = !DILocation(line: 139, column: 23, scope: !151)
!157 = !DILocation(line: 140, column: 5, scope: !151)
!158 = !DILocation(line: 142, column: 13, scope: !151)
!159 = !DILocation(line: 145, column: 5, scope: !151)
!160 = distinct !DISubprogram(name: "hex_byte_to_hex", linkageName: "hex_byte_to_hex", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !161)
!161 = !{!162, !163, !164, !165, !166}
!162 = !DILocalVariable(name: "hex_chars", scope: !160, file: !1, line: 150, type: !7)
!163 = !DILocalVariable(name: "hi_nibble", scope: !160, file: !1, line: 151, type: !7)
!164 = !DILocalVariable(name: "lo_nibble", scope: !160, file: !1, line: 152, type: !7)
!165 = !DILocalVariable(name: "hi_ch", scope: !160, file: !1, line: 153, type: !7)
!166 = !DILocalVariable(name: "lo_ch", scope: !160, file: !1, line: 154, type: !7)
!167 = !DILocation(line: 150, column: 5, scope: !160)
!168 = !DILocation(line: 150, scope: !160)
!169 = !DILocation(line: 151, column: 5, scope: !160)
!170 = !DILocation(line: 151, scope: !160)
!171 = !DILocation(line: 152, column: 5, scope: !160)
!172 = !DILocation(line: 152, scope: !160)
!173 = !DILocation(line: 153, column: 5, scope: !160)
!174 = !DILocation(line: 153, scope: !160)
!175 = !DILocation(line: 154, column: 5, scope: !160)
!176 = !DILocation(line: 154, scope: !160)
!177 = !DILocation(line: 155, column: 5, scope: !160)
!178 = distinct !DISubprogram(name: "hex_hex_to_byte", linkageName: "hex_hex_to_byte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !179)
!179 = !{!180, !181}
!180 = !DILocalVariable(name: "hi", scope: !178, file: !1, line: 162, type: !7)
!181 = !DILocalVariable(name: "lo", scope: !178, file: !1, line: 163, type: !7)
!182 = !DILocation(line: 161, column: 23, scope: !178)
!183 = !DILocation(line: 162, column: 5, scope: !178)
!184 = !DILocation(line: 162, scope: !178)
!185 = !DILocation(line: 163, column: 5, scope: !178)
!186 = !DILocation(line: 163, scope: !178)
!187 = !DILocation(line: 164, column: 17, scope: !178)
!188 = !DILocation(line: 165, column: 17, scope: !178)
!189 = !DILocation(line: 166, column: 5, scope: !178)
!190 = distinct !DISubprogram(name: "hex_encoded_length", linkageName: "hex_encoded_length", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!191 = !DILocation(line: 171, column: 5, scope: !190)
!192 = distinct !DISubprogram(name: "hex_dump", linkageName: "hex_dump", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !193)
!193 = !{!194, !195, !196, !197, !198, !199, !200, !201, !202, !203, !204}
!194 = !DILocalVariable(name: "len", scope: !192, file: !1, line: 177, type: !7)
!195 = !DILocalVariable(name: "result", scope: !192, file: !1, line: 181, type: !7)
!196 = !DILocalVariable(name: "offset", scope: !192, file: !1, line: 182, type: !7)
!197 = !DILocalVariable(name: "off_str", scope: !192, file: !1, line: 185, type: !7)
!198 = !DILocalVariable(name: "hex_part", scope: !192, file: !1, line: 186, type: !7)
!199 = !DILocalVariable(name: "ascii_part", scope: !192, file: !1, line: 187, type: !7)
!200 = !DILocalVariable(name: "col", scope: !192, file: !1, line: 189, type: !7)
!201 = !DILocalVariable(name: "b", scope: !192, file: !1, line: 192, type: !7)
!202 = !DILocalVariable(name: "hx", scope: !192, file: !1, line: 193, type: !7)
!203 = !DILocalVariable(name: "ch", scope: !192, file: !1, line: 200, type: !7)
!204 = !DILocalVariable(name: "line", scope: !192, file: !1, line: 217, type: !7)
!205 = !DILocation(line: 177, column: 5, scope: !192)
!206 = !DILocation(line: 177, scope: !192)
!207 = !DILocation(line: 178, column: 19, scope: !192)
!208 = !DILocation(line: 179, column: 30, scope: !192)
!209 = !DILocation(line: 181, column: 5, scope: !192)
!210 = !DILocation(line: 181, scope: !192)
!211 = !DILocation(line: 182, column: 5, scope: !192)
!212 = !DILocation(line: 182, scope: !192)
!213 = !DILocation(line: 184, column: 5, scope: !192)
!214 = !DILocation(line: 185, column: 9, scope: !192)
!215 = !DILocation(line: 185, scope: !192)
!216 = !DILocation(line: 186, column: 9, scope: !192)
!217 = !DILocation(line: 186, scope: !192)
!218 = !DILocation(line: 187, column: 9, scope: !192)
!219 = !DILocation(line: 187, scope: !192)
!220 = !DILocation(line: 189, column: 9, scope: !192)
!221 = !DILocation(line: 189, scope: !192)
!222 = !DILocation(line: 190, column: 9, scope: !192)
!223 = !DILocation(line: 226, column: 5, scope: !192)
!224 = !DILocation(line: 217, column: 9, scope: !192)
!225 = !DILocation(line: 217, scope: !192)
!226 = !DILocation(line: 192, column: 17, scope: !192)
!227 = !DILocation(line: 192, scope: !192)
!228 = !DILocation(line: 193, column: 17, scope: !192)
!229 = !DILocation(line: 193, scope: !192)
!230 = !DILocation(line: 203, column: 32, scope: !192)
!231 = !DILocation(line: 212, column: 28, scope: !192)
!232 = !DILocation(line: 214, column: 17, scope: !192)
!233 = !DILocation(line: 195, column: 30, scope: !192)
!234 = !DILocation(line: 197, column: 30, scope: !192)
!235 = !DILocation(line: 200, column: 21, scope: !192)
!236 = !DILocation(line: 200, scope: !192)
!237 = !DILocation(line: 201, column: 32, scope: !192)
!238 = !DILocation(line: 208, column: 30, scope: !192)
!239 = !DILocation(line: 210, column: 30, scope: !192)
!240 = !DILocation(line: 219, column: 20, scope: !192)
!241 = !DILocation(line: 221, column: 20, scope: !192)
!242 = !DILocation(line: 223, column: 16, scope: !192)
